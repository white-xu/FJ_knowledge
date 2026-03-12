#!/usr/bin/env python3
import argparse
import json
import os
import sys
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path
from typing import Any, Dict, Iterable, List, Optional, Set

API_BASE = "https://api.figma.com/v1"
DEFAULT_CONFIG_PATH = Path(__file__).resolve().parent.parent / "config" / "figma-token.json"


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="获取只读 Figma 文件或节点数据，并同时保存原始 JSON 与摘要 JSON。"
    )
    parser.add_argument("--file-url", help="完整 Figma 文件链接")
    parser.add_argument("--file-key", help="Figma file key")
    parser.add_argument("--node-id", help="可选节点 id，例如 1:2")
    parser.add_argument("--depth", type=int, help="可选的 API 深度限制")
    parser.add_argument("--include-variables", action="store_true", help="同时获取本地 variables")
    parser.add_argument("--token", help="Figma personal access token")
    parser.add_argument("--config", help="本地 JSON 配置文件路径")
    parser.add_argument("--out", help="原始 JSON 输出路径")
    parser.add_argument("--summary-out", help="摘要 JSON 输出路径")
    return parser.parse_args()


def main() -> int:
    args = parse_args()
    config = load_config(args.config)
    token = resolve_token(args, config)
    if not token:
        config_path = Path(args.config).resolve() if args.config else DEFAULT_CONFIG_PATH
        print("未检测到 Figma token。", file=sys.stderr)
        print("请使用以下任一方式完成配置：", file=sys.stderr)
        print("1. 直接通过 --token 传入", file=sys.stderr)
        print("2. 设置环境变量 FIGMA_ACCESS_TOKEN", file=sys.stderr)
        print(f"3. 在配置文件中填写 token 或 token_env：{config_path}", file=sys.stderr)
        return 64

    file_key = args.file_key or parse_file_key(args.file_url)
    if not file_key:
        print("请提供 --file-key，或传入有效的 --file-url。", file=sys.stderr)
        return 64

    node_id = normalize_node_id(args.node_id) or parse_node_id(args.file_url)
    raw_output = Path(args.out or default_raw_output_path(file_key, node_id))
    summary_output = Path(args.summary_out or default_summary_output_path(raw_output))

    try:
        payload = fetch_payload(
            token=token,
            file_key=file_key,
            node_id=node_id,
            depth=args.depth,
            include_variables=args.include_variables,
        )
    except FigmaApiError as error:
        print(f"Figma API 错误（{error.status_code}）：{error.message}", file=sys.stderr)
        return 1

    summary = build_summary(file_key=file_key, requested_node_id=node_id, payload=payload)
    write_json(raw_output, payload)
    write_json(summary_output, summary)

    print(f"Figma 原始数据已保存：{raw_output}")
    print(f"摘要已保存：{summary_output}")
    print(
        f"文件：{summary.get('name') or '(unknown)'} | 节点数：{summary.get('nodeCount')} | 文本节点数：{summary.get('textNodeCount')}"
    )
    return 0


def load_config(config_path: Optional[str]) -> Dict[str, Any]:
    target = Path(config_path).expanduser() if config_path else DEFAULT_CONFIG_PATH
    if not target.exists():
        return {}
    with open(target, "r", encoding="utf-8") as handle:
        data = json.load(handle)
    if not isinstance(data, dict):
        raise ValueError("配置文件必须是一个 JSON 对象。")
    return data


def resolve_token(args: argparse.Namespace, config: Dict[str, Any]) -> Optional[str]:
    if args.token:
        return args.token.strip()

    config_token = str(config.get("token", "")).strip()
    if config_token:
        return config_token

    token_env = str(config.get("token_env", "")).strip()
    if token_env:
        env_value = os.environ.get(token_env, "").strip()
        if env_value:
            return env_value

    return os.environ.get("FIGMA_ACCESS_TOKEN", "").strip() or None


def parse_file_key(file_url: Optional[str]) -> Optional[str]:
    if not file_url:
        return None
    parsed = urllib.parse.urlparse(file_url)
    parts = [part for part in parsed.path.split("/") if part]
    if len(parts) < 2 or parts[0] not in {"design", "file", "proto"}:
        return None
    return parts[1]


def parse_node_id(file_url: Optional[str]) -> Optional[str]:
    if not file_url:
        return None
    parsed = urllib.parse.urlparse(file_url)
    values = urllib.parse.parse_qs(parsed.query).get("node-id")
    if not values:
        return None
    return normalize_node_id(values[0])


def normalize_node_id(node_id: Optional[str]) -> Optional[str]:
    if not node_id:
        return None
    return node_id.replace("-", ":").strip() or None


def default_raw_output_path(file_key: str, node_id: Optional[str]) -> str:
    suffix = "file" if not node_id else f"node_{safe_path_part(node_id)}"
    return f"build/figma/{safe_path_part(file_key)}_{suffix}.raw.json"


def default_summary_output_path(raw_output: Path) -> str:
    text = str(raw_output)
    if text.endswith(".raw.json"):
        return text[:-9] + ".summary.json"
    if text.endswith(".json"):
        return text[:-5] + ".summary.json"
    return text + ".summary.json"


def safe_path_part(value: str) -> str:
    return "".join(ch if ch.isalnum() or ch in {"_", "-"} else "_" for ch in value)


def fetch_payload(
    *, token: str, file_key: str, node_id: Optional[str], depth: Optional[int], include_variables: bool
) -> Dict[str, Any]:
    if node_id:
        query = {"ids": node_id}
        if depth is not None:
            query["depth"] = str(depth)
        nodes_url = f"{API_BASE}/files/{file_key}/nodes?{urllib.parse.urlencode(query)}"
        nodes_response = get_json(nodes_url, token)
        file_response = None
    else:
        file_url = f"{API_BASE}/files/{file_key}"
        if depth is not None:
            file_url += f"?depth={depth}"
        file_response = get_json(file_url, token)
        nodes_response = None

    variables_response = None
    if include_variables:
        try:
            variables_response = get_json(f"{API_BASE}/files/{file_key}/variables/local", token)
        except FigmaApiError as error:
            variables_response = {
                "error": True,
                "status": error.status_code,
                "message": error.message,
            }

    return {
        "fileKey": file_key,
        "requestedNodeId": node_id,
        "file": file_response,
        "nodes": nodes_response,
        "variables": variables_response,
    }


def get_json(url: str, token: str) -> Dict[str, Any]:
    request = urllib.request.Request(
        url,
        headers={
            "X-Figma-Token": token,
            "Accept": "application/json",
            "User-Agent": "codex-figma-readonly-fetcher/1.0",
        },
    )
    try:
        with urllib.request.urlopen(request) as response:
            body = response.read().decode("utf-8")
    except urllib.error.HTTPError as error:
        body = error.read().decode("utf-8", errors="replace")
        message = body
        try:
            payload = json.loads(body)
            if isinstance(payload, dict):
                message = str(payload.get("message") or payload.get("err") or body)
        except json.JSONDecodeError:
            pass
        raise FigmaApiError(error.code, message) from error
    except urllib.error.URLError as error:
        raise FigmaApiError(0, str(error.reason)) from error

    payload = json.loads(body)
    if not isinstance(payload, dict):
        raise FigmaApiError(0, "Figma response is not a JSON object.")
    return payload


def build_summary(*, file_key: str, requested_node_id: Optional[str], payload: Dict[str, Any]) -> Dict[str, Any]:
    file_response = payload.get("file") if isinstance(payload.get("file"), dict) else None
    nodes_response = payload.get("nodes") if isinstance(payload.get("nodes"), dict) else None
    variables_response = payload.get("variables") if isinstance(payload.get("variables"), dict) else None

    document = select_document(file_response, nodes_response, requested_node_id)
    collector = SummaryCollector()
    if document:
        collector.visit(document)

    source = nodes_response or file_response or {}
    return {
        "fileKey": file_key,
        "requestedNodeId": requested_node_id,
        "name": source.get("name"),
        "lastModified": source.get("lastModified"),
        "version": source.get("version"),
        "role": source.get("role"),
        "linkAccess": source.get("linkAccess"),
        "nodeCount": collector.node_count,
        "textNodeCount": collector.text_node_count,
        "componentCount": len(source.get("components") or {}),
        "componentSetCount": len(source.get("componentSets") or {}),
        "pageNames": collector.page_names,
        "colors": sorted(collector.colors),
        "textStyles": collector.text_styles,
        "layoutNodes": collector.layout_nodes,
        "variables": summarize_variables(variables_response),
    }


def select_document(
    file_response: Optional[Dict[str, Any]],
    nodes_response: Optional[Dict[str, Any]],
    requested_node_id: Optional[str],
) -> Optional[Dict[str, Any]]:
    if requested_node_id and nodes_response:
        nodes = nodes_response.get("nodes")
        if isinstance(nodes, dict):
            match = nodes.get(requested_node_id)
            if isinstance(match, dict):
                document = match.get("document")
                if isinstance(document, dict):
                    return document
    if file_response:
        document = file_response.get("document")
        if isinstance(document, dict):
            return document
    return None


def summarize_variables(variables_response: Optional[Dict[str, Any]]) -> Optional[Dict[str, Any]]:
    if not variables_response:
        return None
    meta = variables_response.get("meta")
    if not isinstance(meta, dict):
        if variables_response.get("error"):
            return {
                "available": False,
                "status": variables_response.get("status"),
                "message": variables_response.get("message"),
            }
        return {"available": False}
    variables = meta.get("variables")
    collections = meta.get("variableCollections")
    return {
        "available": True,
        "variableCount": len(variables) if isinstance(variables, dict) else 0,
        "collectionCount": len(collections) if isinstance(collections, dict) else 0,
    }


class SummaryCollector:
    def __init__(self) -> None:
        self.node_count = 0
        self.text_node_count = 0
        self.page_names: List[str] = []
        self.colors: Set[str] = set()
        self.text_styles: List[Dict[str, Any]] = []
        self.layout_nodes: List[Dict[str, Any]] = []

    def visit(self, node: Dict[str, Any]) -> None:
        self.node_count += 1
        node_type = str(node.get("type") or "")
        node_name = node.get("name")
        if node_type == "CANVAS" and isinstance(node_name, str):
            self.page_names.append(node_name)

        self.collect_paints(node.get("fills"))
        self.collect_paints(node.get("strokes"))

        if node_type == "TEXT":
            self.text_node_count += 1
            style = node.get("style") if isinstance(node.get("style"), dict) else {}
            self.text_styles.append(
                {
                    "id": node.get("id"),
                    "name": node.get("name"),
                    "characters": shorten(node.get("characters")),
                    "fontFamily": style.get("fontFamily"),
                    "fontWeight": style.get("fontWeight"),
                    "fontSize": style.get("fontSize"),
                    "lineHeightPx": style.get("lineHeightPx"),
                }
            )

        layout_mode = node.get("layoutMode")
        if isinstance(layout_mode, str) and layout_mode and layout_mode != "NONE":
            self.layout_nodes.append(
                {
                    "id": node.get("id"),
                    "name": node.get("name"),
                    "type": node_type,
                    "layoutMode": layout_mode,
                    "itemSpacing": node.get("itemSpacing"),
                    "primaryAxisSizingMode": node.get("primaryAxisSizingMode"),
                    "counterAxisSizingMode": node.get("counterAxisSizingMode"),
                }
            )

        children = node.get("children")
        if isinstance(children, list):
            for child in children:
                if isinstance(child, dict):
                    self.visit(child)

    def collect_paints(self, paints: Any) -> None:
        if not isinstance(paints, list):
            return
        for paint in paints:
            if not isinstance(paint, dict):
                continue
            if paint.get("type") != "SOLID":
                continue
            color = paint.get("color")
            if not isinstance(color, dict):
                continue
            opacity = paint.get("opacity")
            opacity_value = float(opacity) if isinstance(opacity, (int, float)) else 1.0
            self.colors.add(rgba_to_hex(color, opacity_value))


def shorten(value: Any, max_length: int = 80) -> Any:
    if not isinstance(value, str):
        return value
    if len(value) <= max_length:
        return value
    return value[: max_length - 3] + "..."


def rgba_to_hex(color: Dict[str, Any], opacity: float) -> str:
    def channel(name: str) -> int:
        value = color.get(name)
        if not isinstance(value, (int, float)):
            value = 0
        return max(0, min(255, round(float(value) * 255)))

    r = channel("r")
    g = channel("g")
    b = channel("b")
    a = max(0, min(255, round(opacity * 255)))
    rgb = f"#{r:02X}{g:02X}{b:02X}"
    return rgb if a == 255 else f"{rgb}{a:02X}"


def write_json(path: Path, payload: Dict[str, Any]) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(payload, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


class FigmaApiError(Exception):
    def __init__(self, status_code: int, message: str) -> None:
        super().__init__(message)
        self.status_code = status_code
        self.message = message


if __name__ == "__main__":
    sys.exit(main())
