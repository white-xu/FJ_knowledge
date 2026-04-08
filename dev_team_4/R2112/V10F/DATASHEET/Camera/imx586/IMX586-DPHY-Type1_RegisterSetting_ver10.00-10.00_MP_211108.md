# IMX586-DPHY-Type1_RegisterSetting_ver10.00-10.00_MP_211108

- 源文件: `IMX586-DPHY-Type1_RegisterSetting_ver10.00-10.00_MP_211108.xlsx`
- 转换方式: `xlsx xml 解析`

## 工作表 1: History

|   | * | * | * | * |
| --- | --- | --- | --- | --- |
|   | * | * | * | * |
| Date | Ver. | Template Ver. | Sheet | Comment |
| 43371 | 1.00 | 3.01<br>(Cut0.91) | - | - First Version<br>  reg_A Full(Raw)<br>  reg_B Full(Remosaic)<br>  reg_C Full(Remosaic)<br>  reg_D Normal_H2V2BIN |
| 43452 | 1.00 | 8.00_MP<br>(MP) | - | - Parameter update(v8.00_MP) |

## 工作表 2: RegisterSetting(Mode)

|   |   |   |   |   | Address | value | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   | 4Lane |   |   |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|   |   |   |   |   | ------ | ------ | reg_A |   |   | reg_B |   |   | reg_B-1 |   |   | reg_B-2 |   |   | reg_C-2 |   |   | reg_C-3 |   |   | reg_C |   |   | reg_C-1 |   |   | reg_D |   |   | reg_D-1 |   |   | reg_D-2 |   |   | reg_E |   |   | reg_E-1 |   |   | reg_E-2 |   |   | reg_E-3 |   |   | reg_F |   |   | reg_G |   |   | reg_H |   |   | reg_J |   |   |
|   |   |   |   |   | ------ | ------ | Full(Raw) |   |   | Full(Remosaic) |   |   | Full(Remosaic)_crop_5600x4200@800Mbps/Lane |   |   | Full(Remosaic)_crop_5000x3752@800Mbps/Lane |   |   | Full(Remosaic)_crop_5600x4200@2500Mbps/Lane |   |   | Full(Remosaic)_crop_5000x3752@2500Mbps/Lane |   |   | Full(Remosaic) |   |   | Full(Remosaic) |   |   | Normal_H2V2BIN |   |   | Normal_H2V2BIN 30fps |   |   | Normal_H2V2BIN 60fps |   |   | Normal_H4V4BIN 30fps |   |   | Normal_H4V4BIN 60fps |   |   | Normal_H4V4BIN 120fps |   |   | Normal_H4V4BIN 240fps |   |   | 3-Exp-HDR @5FPS |   |   | 3-Exp-HDR @6.41FPS |   |   | 3-Exp-HDR @30fps |   |   | 3-Exp-HDR @30fps |   |   |
|   |   |   |   |   | ------ | ------ | H: 8000 |   |   | H: 8000 |   |   | H: 5600 |   |   | H: 5000 |   |   | H: 5600 |   |   | H: 5000 |   |   | H: 8000 |   |   | H: 7680 |   |   | H: 4000 |   |   | H: 3840 |   |   | H: 3840 |   |   | H: 1920 |   |   | H: 1920 |   |   | H: 1920 |   |   | H: 1920 |   |   | H: 4000 |   |   | H: 4000 |   |   | H: 4000 |   |   | H: 4000 |   |   |
|   |   |   |   |   | ------ | ------ | V: 6000 |   |   | V: 6000 |   |   | V: 4200 |   |   | V: 3752 |   |   | V: 4200 |   |   | V: 3752 |   |   | V: 6000 |   |   | V: 4320 |   |   | V: 3000 |   |   | V: 2160 |   |   | V: 2160 |   |   | V: 1080 |   |   | V: 1080 |   |   | V: 1080 |   |   | V: 1080 |   |   | V: 3000 |   |   | V: 3000 |   |   | V: 3000 |   |   | V: 2256 |   |   |
|   |   |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   | MIPI output setting |   |   |
| Register Name | Initial value | Group |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
| CSI_DT_FMT_H | 0x0A |   |   |   | 0x0112 |   |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |   | 0x0112 | 0x0A |
| CSI_DT_FMT_L | 0x0A |   |   |   | 0x0113 |   |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |   | 0x0113 | 0x0A |
| CSI_LANE_MODE | 0x03 |   |   |   | 0x0114 |   |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |   | 0x0114 | 0x03 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   | Line Length PCK Setting |   |   |
| Register Name | Initial value | Group |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
| LINE_LENGTH_PCK[15:8] | 0x24 |   |   |   | 0x0342 |   |   | 0x0342 | 0x39 |   | 0x0342 | 0x39 |   | 0x0342 | 0x39 |   | 0x0342 | 0x39 |   | 0x0342 | 0x39 |   | 0x0342 | 0x39 |   | 0x0342 | 0x39 |   | 0x0342 | 0x37 |   | 0x0342 | 0x1E |   | 0x0342 | 0x1E |   | 0x0342 | 0x1E |   | 0x0342 | 0x1E |   | 0x0342 | 0x1E |   | 0x0342 | 0x10 |   | 0x0342 | 0x10 |   | 0x0342 | 0x24 |   | 0x0342 | 0x24 |   | 0x0342 | 0x24 |   | 0x0342 | 0x24 |
| LINE_LENGTH_PCK[7:0] | 0xE0 |   |   |   | 0x0343 |   |   | 0x0343 | 0x70 |   | 0x0343 | 0x70 |   | 0x0343 | 0x70 |   | 0x0343 | 0x70 |   | 0x0343 | 0x70 |   | 0x0343 | 0x70 |   | 0x0343 | 0x70 |   | 0x0343 | 0xDC |   | 0x0343 | 0xC0 |   | 0x0343 | 0xC0 |   | 0x0343 | 0xC0 |   | 0x0343 | 0xC0 |   | 0x0343 | 0xC0 |   | 0x0343 | 0x68 |   | 0x0343 | 0x68 |   | 0x0343 | 0xE0 |   | 0x0343 | 0xE0 |   | 0x0343 | 0xE0 |   | 0x0343 | 0xE0 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   | Frame Length Lines Setting |   |   |
| Register Name | Initial value | Group |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
| FRM_LENGTH_LINES[15:8] | 0x17 |   |   |   | 0x0340 |   |   | 0x0340 | 0x17 |   | 0x0340 | 0x17 |   | 0x0340 | 0x10 |   | 0x0340 | 0x0F |   | 0x0340 | 0x10 |   | 0x0340 | 0x0F |   | 0x0340 | 0x17 |   | 0x0340 | 0x11 |   | 0x0340 | 0x0B |   | 0x0340 | 0x09 |   | 0x0340 | 0x09 |   | 0x0340 | 0x09 |   | 0x0340 | 0x04 |   | 0x0340 | 0x04 |   | 0x0340 | 0x05 |   | 0x0340 | 0x4B |   | 0x0340 | 0x27 |   | 0x0340 | 0x17 |   | 0x0340 | 0x11 |
| FRM_LENGTH_LINES[7:0] | 0xB0 |   |   |   | 0x0341 |   |   | 0x0341 | 0xAC |   | 0x0341 | 0xAC |   | 0x0341 | 0xCC |   | 0x0341 | 0x00 |   | 0x0341 | 0xCC |   | 0x0341 | 0x00 |   | 0x0341 | 0xAC |   | 0x0341 | 0x30 |   | 0x0341 | 0xF4 |   | 0x0341 | 0xE4 |   | 0x0341 | 0xE4 |   | 0x0341 | 0xE4 |   | 0x0341 | 0xF2 |   | 0x0341 | 0xA4 |   | 0x0341 | 0x10 |   | 0x0341 | 0x14 |   | 0x0341 | 0x0A |   | 0x0341 | 0xB3 |   | 0x0341 | 0xE0 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   | ROI Setting |   |   |
| Register Name | Initial value | Group |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
| X_ADD_STA[12:8] | 0x00 |   |   |   | 0x0344 |   |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |   | 0x0344 | 0x00 |
| X_ADD_STA[7:0] | 0x00 |   |   |   | 0x0345 |   |   | 0x0345 | 0x00 |   | 0x0345 | 0x00 |   | 0x0345 | 0x00 |   | 0x0345 | 0x00 |   | 0x0345 | 0x00 |   | 0x0345 | 0x00 |   | 0x0345 | 0x00 |   | 0x0345 | 0xA0 |   | 0x0345 | 0x00 |   | 0x0345 | 0xA0 |   | 0x0345 | 0xA0 |   | 0x0345 | 0xA0 |   | 0x0345 | 0xA0 |   | 0x0345 | 0xA0 |   | 0x0345 | 0xA0 |   | 0x0345 | 0x00 |   | 0x0345 | 0x00 |   | 0x0345 | 0x00 |   | 0x0345 | 0x00 |
| Y_ADD_STA[12:8] | 0x00 |   |   |   | 0x0346 |   |   | 0x0346 | 0x00 |   | 0x0346 | 0x00 |   | 0x0346 | 0x03 |   | 0x0346 | 0x04 |   | 0x0346 | 0x03 |   | 0x0346 | 0x04 |   | 0x0346 | 0x00 |   | 0x0346 | 0x03 |   | 0x0346 | 0x00 |   | 0x0346 | 0x03 |   | 0x0346 | 0x03 |   | 0x0346 | 0x03 |   | 0x0346 | 0x03 |   | 0x0346 | 0x03 |   | 0x0346 | 0x03 |   | 0x0346 | 0x00 |   | 0x0346 | 0x00 |   | 0x0346 | 0x00 |   | 0x0346 | 0x02 |
| Y_ADD_STA[7:0] | 0x00 |   |   |   | 0x0347 |   |   | 0x0347 | 0x00 |   | 0x0347 | 0x00 |   | 0x0347 | 0x84 |   | 0x0347 | 0x64 |   | 0x0347 | 0x84 |   | 0x0347 | 0x64 |   | 0x0347 | 0x00 |   | 0x0347 | 0x48 |   | 0x0347 | 0x00 |   | 0x0347 | 0x48 |   | 0x0347 | 0x48 |   | 0x0347 | 0x48 |   | 0x0347 | 0x48 |   | 0x0347 | 0x48 |   | 0x0347 | 0x48 |   | 0x0347 | 0x00 |   | 0x0347 | 0x00 |   | 0x0347 | 0x00 |   | 0x0347 | 0xE8 |
| X_ADD_END[12:8] | 0x1F |   |   |   | 0x0348 |   |   | 0x0348 | 0x1F |   | 0x0348 | 0x1F |   | 0x0348 | 0x1F |   | 0x0348 | 0x1F |   | 0x0348 | 0x1F |   | 0x0348 | 0x1F |   | 0x0348 | 0x1F |   | 0x0348 | 0x1E |   | 0x0348 | 0x1F |   | 0x0348 | 0x1E |   | 0x0348 | 0x1E |   | 0x0348 | 0x1E |   | 0x0348 | 0x1E |   | 0x0348 | 0x1E |   | 0x0348 | 0x1E |   | 0x0348 | 0x1F |   | 0x0348 | 0x1F |   | 0x0348 | 0x1F |   | 0x0348 | 0x1F |
| X_ADD_END[7:0] | 0x3F |   |   |   | 0x0349 |   |   | 0x0349 | 0x3F |   | 0x0349 | 0x3F |   | 0x0349 | 0x3F |   | 0x0349 | 0x3F |   | 0x0349 | 0x3F |   | 0x0349 | 0x3F |   | 0x0349 | 0x3F |   | 0x0349 | 0x9F |   | 0x0349 | 0x3F |   | 0x0349 | 0x9F |   | 0x0349 | 0x9F |   | 0x0349 | 0x9F |   | 0x0349 | 0x9F |   | 0x0349 | 0x9F |   | 0x0349 | 0x9F |   | 0x0349 | 0x3F |   | 0x0349 | 0x3F |   | 0x0349 | 0x3F |   | 0x0349 | 0x3F |
| Y_ADD_END[12:8] | 0x17 |   |   |   | 0x034A |   |   | 0x034A | 0x17 |   | 0x034A | 0x17 |   | 0x034A | 0x13 |   | 0x034A | 0x13 |   | 0x034A | 0x13 |   | 0x034A | 0x13 |   | 0x034A | 0x17 |   | 0x034A | 0x14 |   | 0x034A | 0x17 |   | 0x034A | 0x14 |   | 0x034A | 0x14 |   | 0x034A | 0x14 |   | 0x034A | 0x14 |   | 0x034A | 0x14 |   | 0x034A | 0x14 |   | 0x034A | 0x17 |   | 0x034A | 0x17 |   | 0x034A | 0x17 |   | 0x034A | 0x14 |
| Y_ADD_END[7:0] | 0x6F |   |   |   | 0x034B |   |   | 0x034B | 0x6F |   | 0x034B | 0x6F |   | 0x034B | 0xEB |   | 0x034B | 0x0B |   | 0x034B | 0xEB |   | 0x034B | 0x0B |   | 0x034B | 0x6F |   | 0x034B | 0x27 |   | 0x034B | 0x6F |   | 0x034B | 0x27 |   | 0x034B | 0x27 |   | 0x034B | 0x27 |   | 0x034B | 0x27 |   | 0x034B | 0x27 |   | 0x034B | 0x27 |   | 0x034B | 0x6F |   | 0x034B | 0x6F |   | 0x034B | 0x6F |   | 0x034B | 0x87 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   | Mode Setting |   |   |
| Register Name | Initial value | Group |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
| HDR_MODE | 0x00 |   |   |   | 0x0220 |   |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x62 |   | 0x0220 | 0x63 |   | 0x0220 | 0x63 |   | 0x0220 | 0x63 |   | 0x0220 | 0x63 |
| EXPO_RATIO | 0x01 |   |   |   | 0x0222 |   |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |   | 0x0222 | 0x01 |
| BINNING_MODE | 0x00 |   |   |   | 0x0900 |   |   | 0x0900 | 0x00 |   | 0x0900 | 0x00 |   | 0x0900 | 0x00 |   | 0x0900 | 0x00 |   | 0x0900 | 0x00 |   | 0x0900 | 0x00 |   | 0x0900 | 0x00 |   | 0x0900 | 0x00 |   | 0x0900 | 0x01 |   | 0x0900 | 0x01 |   | 0x0900 | 0x01 |   | 0x0900 | 0x01 |   | 0x0900 | 0x01 |   | 0x0900 | 0x01 |   | 0x0900 | 0x01 |   | 0x0900 | 0x00 |   | 0x0900 | 0x00 |   | 0x0900 | 0x00 |   | 0x0900 | 0x00 |
| BINNING_TYPE_H,BINNING_TYPE_V | 0x11 |   |   |   | 0x0901 |   |   | 0x0901 | 0x11 |   | 0x0901 | 0x11 |   | 0x0901 | 0x11 |   | 0x0901 | 0x11 |   | 0x0901 | 0x11 |   | 0x0901 | 0x11 |   | 0x0901 | 0x11 |   | 0x0901 | 0x11 |   | 0x0901 | 0x22 |   | 0x0901 | 0x22 |   | 0x0901 | 0x22 |   | 0x0901 | 0x44 |   | 0x0901 | 0x44 |   | 0x0901 | 0x44 |   | 0x0901 | 0x44 |   | 0x0901 | 0x11 |   | 0x0901 | 0x11 |   | 0x0901 | 0x11 |   | 0x0901 | 0x11 |
| BINNING_WEIGHTING | 0x0A |   |   |   | 0x0902 |   |   | 0x0902 | 0x0A |   | 0x0902 | 0x0A |   | 0x0902 | 0x0A |   | 0x0902 | 0x0A |   | 0x0902 | 0x0A |   | 0x0902 | 0x0A |   | 0x0902 | 0x0A |   | 0x0902 | 0x0A |   | 0x0902 | 0x08 |   | 0x0902 | 0x08 |   | 0x0902 | 0x08 |   | 0x0902 | 0x08 |   | 0x0902 | 0x08 |   | 0x0902 | 0x08 |   | 0x0902 | 0x08 |   | 0x0902 | 0x0A |   | 0x0902 | 0x0A |   | 0x0902 | 0x0A |   | 0x0902 | 0x0A |
|   | 0x00 |   |   |   | 0x3140 |   |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x00 |   | 0x3140 | 0x04 |   | 0x3140 | 0x04 |   | 0x3140 | 0x04 |   | 0x3140 | 0x04 |
|   | 0x01 |   |   |   | 0x3246 |   |   | 0x3246 | 0x01 |   | 0x3246 | 0x01 |   | 0x3246 | 0x01 |   | 0x3246 | 0x01 |   | 0x3246 | 0x01 |   | 0x3246 | 0x01 |   | 0x3246 | 0x01 |   | 0x3246 | 0x01 |   | 0x3246 | 0x81 |   | 0x3246 | 0x81 |   | 0x3246 | 0x81 |   | 0x3246 | 0x89 |   | 0x3246 | 0x89 |   | 0x3246 | 0x89 |   | 0x3246 | 0x89 |   | 0x3246 | 0x01 |   | 0x3246 | 0x01 |   | 0x3246 | 0x01 |   | 0x3246 | 0x01 |
|   | 0x01 |   |   |   | 0x3247 |   |   | 0x3247 | 0x01 |   | 0x3247 | 0x01 |   | 0x3247 | 0x01 |   | 0x3247 | 0x01 |   | 0x3247 | 0x01 |   | 0x3247 | 0x01 |   | 0x3247 | 0x01 |   | 0x3247 | 0x01 |   | 0x3247 | 0x81 |   | 0x3247 | 0x81 |   | 0x3247 | 0x81 |   | 0x3247 | 0x89 |   | 0x3247 | 0x89 |   | 0x3247 | 0x89 |   | 0x3247 | 0x89 |   | 0x3247 | 0x01 |   | 0x3247 | 0x01 |   | 0x3247 | 0x01 |   | 0x3247 | 0x01 |
|   | 0x00 |   |   |   | 0x3F15 |   |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |   | 0x3F15 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   | Digital Crop & Scaling |   |   |
| Register Name | Initial value | Group |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
| SCALE_MODE | 0x00 |   |   |   | 0x0401 |   |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |   | 0x0401 | 0x00 |
| SCALE_M[8] | 0x00 |   |   |   | 0x0404 |   |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |   | 0x0404 | 0x00 |
| SCALE_M[7:0] | 0x10 |   |   |   | 0x0405 |   |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |   | 0x0405 | 0x10 |
| DIG_CROP_X_OFFSET[12:8] | 0x00 |   |   |   | 0x0408 |   |   | 0x0408 | 0x00 |   | 0x0408 | 0x00 |   | 0x0408 | 0x04 |   | 0x0408 | 0x05 |   | 0x0408 | 0x04 |   | 0x0408 | 0x05 |   | 0x0408 | 0x00 |   | 0x0408 | 0x00 |   | 0x0408 | 0x00 |   | 0x0408 | 0x00 |   | 0x0408 | 0x00 |   | 0x0408 | 0x00 |   | 0x0408 | 0x00 |   | 0x0408 | 0x00 |   | 0x0408 | 0x00 |   | 0x0408 | 0x00 |   | 0x0408 | 0x00 |   | 0x0408 | 0x00 |   | 0x0408 | 0x00 |
| DIG_CROP_X_OFFSET[7:0] | 0x00 |   |   |   | 0x0409 |   |   | 0x0409 | 0x00 |   | 0x0409 | 0x00 |   | 0x0409 | 0xB0 |   | 0x0409 | 0xDC |   | 0x0409 | 0xB0 |   | 0x0409 | 0xDC |   | 0x0409 | 0x00 |   | 0x0409 | 0x00 |   | 0x0409 | 0x00 |   | 0x0409 | 0x00 |   | 0x0409 | 0x00 |   | 0x0409 | 0x00 |   | 0x0409 | 0x00 |   | 0x0409 | 0x00 |   | 0x0409 | 0x00 |   | 0x0409 | 0x00 |   | 0x0409 | 0x00 |   | 0x0409 | 0x00 |   | 0x0409 | 0x00 |
| DIG_CROP_Y_OFFSET[12:8] | 0x00 |   |   |   | 0x040A |   |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |   | 0x040A | 0x00 |
| DIG_CROP_Y_OFFSET[7:0] | 0x00 |   |   |   | 0x040B |   |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |   | 0x040B | 0x00 |
| DIG_CROP_IMAGE_WIDTH[12:8] | 0x1F |   |   |   | 0x040C |   |   | 0x040C | 0x1F |   | 0x040C | 0x1F |   | 0x040C | 0x15 |   | 0x040C | 0x13 |   | 0x040C | 0x15 |   | 0x040C | 0x13 |   | 0x040C | 0x1F |   | 0x040C | 0x1E |   | 0x040C | 0x0F |   | 0x040C | 0x0F |   | 0x040C | 0x0F |   | 0x040C | 0x07 |   | 0x040C | 0x07 |   | 0x040C | 0x07 |   | 0x040C | 0x07 |   | 0x040C | 0x0F |   | 0x040C | 0x0F |   | 0x040C | 0x0F |   | 0x040C | 0x0F |
| DIG_CROP_IMAGE_WIDTH[7:0] | 0x40 |   |   |   | 0x040D |   |   | 0x040D | 0x40 |   | 0x040D | 0x40 |   | 0x040D | 0xE0 |   | 0x040D | 0x88 |   | 0x040D | 0xE0 |   | 0x040D | 0x88 |   | 0x040D | 0x40 |   | 0x040D | 0x00 |   | 0x040D | 0xA0 |   | 0x040D | 0x00 |   | 0x040D | 0x00 |   | 0x040D | 0x80 |   | 0x040D | 0x80 |   | 0x040D | 0x80 |   | 0x040D | 0x80 |   | 0x040D | 0xA0 |   | 0x040D | 0xA0 |   | 0x040D | 0xA0 |   | 0x040D | 0xA0 |
| DIG_CROP_IMAGE_HEIGHT[12:8] | 0x17 |   |   |   | 0x040E |   |   | 0x040E | 0x17 |   | 0x040E | 0x17 |   | 0x040E | 0x10 |   | 0x040E | 0x0E |   | 0x040E | 0x10 |   | 0x040E | 0x0E |   | 0x040E | 0x17 |   | 0x040E | 0x10 |   | 0x040E | 0x0B |   | 0x040E | 0x08 |   | 0x040E | 0x08 |   | 0x040E | 0x04 |   | 0x040E | 0x04 |   | 0x040E | 0x04 |   | 0x040E | 0x04 |   | 0x040E | 0x0B |   | 0x040E | 0x0B |   | 0x040E | 0x0B |   | 0x040E | 0x08 |
| DIG_CROP_IMAGE_HEIGHT[7:0] | 0x70 |   |   |   | 0x040F |   |   | 0x040F | 0x70 |   | 0x040F | 0x70 |   | 0x040F | 0x68 |   | 0x040F | 0xA8 |   | 0x040F | 0x68 |   | 0x040F | 0xA8 |   | 0x040F | 0x70 |   | 0x040F | 0xE0 |   | 0x040F | 0xB8 |   | 0x040F | 0x70 |   | 0x040F | 0x70 |   | 0x040F | 0x38 |   | 0x040F | 0x38 |   | 0x040F | 0x38 |   | 0x040F | 0x38 |   | 0x040F | 0xB8 |   | 0x040F | 0xB8 |   | 0x040F | 0xB8 |   | 0x040F | 0xD0 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   | Output Size Setting |   |   |
| Register Name | Initial value | Group |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
| X_OUT_SIZE[12:8] | 0x1F |   |   |   | 0x034C |   |   | 0x034C | 0x1F |   | 0x034C | 0x1F |   | 0x034C | 0x15 |   | 0x034C | 0x13 |   | 0x034C | 0x15 |   | 0x034C | 0x13 |   | 0x034C | 0x1F |   | 0x034C | 0x1E |   | 0x034C | 0x0F |   | 0x034C | 0x0F |   | 0x034C | 0x0F |   | 0x034C | 0x07 |   | 0x034C | 0x07 |   | 0x034C | 0x07 |   | 0x034C | 0x07 |   | 0x034C | 0x0F |   | 0x034C | 0x0F |   | 0x034C | 0x0F |   | 0x034C | 0x0F |
| X_OUT_SIZE[7:0] | 0x40 |   |   |   | 0x034D |   |   | 0x034D | 0x40 |   | 0x034D | 0x40 |   | 0x034D | 0xE0 |   | 0x034D | 0x88 |   | 0x034D | 0xE0 |   | 0x034D | 0x88 |   | 0x034D | 0x40 |   | 0x034D | 0x00 |   | 0x034D | 0xA0 |   | 0x034D | 0x00 |   | 0x034D | 0x00 |   | 0x034D | 0x80 |   | 0x034D | 0x80 |   | 0x034D | 0x80 |   | 0x034D | 0x80 |   | 0x034D | 0xA0 |   | 0x034D | 0xA0 |   | 0x034D | 0xA0 |   | 0x034D | 0xA0 |
| Y_OUT_SIZE[12:8] | 0x17 |   |   |   | 0x034E |   |   | 0x034E | 0x17 |   | 0x034E | 0x17 |   | 0x034E | 0x10 |   | 0x034E | 0x0E |   | 0x034E | 0x10 |   | 0x034E | 0x0E |   | 0x034E | 0x17 |   | 0x034E | 0x10 |   | 0x034E | 0x0B |   | 0x034E | 0x08 |   | 0x034E | 0x08 |   | 0x034E | 0x04 |   | 0x034E | 0x04 |   | 0x034E | 0x04 |   | 0x034E | 0x04 |   | 0x034E | 0x0B |   | 0x034E | 0x0B |   | 0x034E | 0x0B |   | 0x034E | 0x08 |
| Y_OUT_SIZE[7:0] | 0x70 |   |   |   | 0x034F |   |   | 0x034F | 0x70 |   | 0x034F | 0x70 |   | 0x034F | 0x68 |   | 0x034F | 0xA8 |   | 0x034F | 0x68 |   | 0x034F | 0xA8 |   | 0x034F | 0x70 |   | 0x034F | 0xE0 |   | 0x034F | 0xB8 |   | 0x034F | 0x70 |   | 0x034F | 0x70 |   | 0x034F | 0x38 |   | 0x034F | 0x38 |   | 0x034F | 0x38 |   | 0x034F | 0x38 |   | 0x034F | 0xB8 |   | 0x034F | 0xB8 |   | 0x034F | 0xB8 |   | 0x034F | 0xD0 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   | Clock Setting |   |   |
| Register Name | Initial value | Group |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
| IVT_PXCK_DIV | 0x05 |   |   |   | 0x0301 |   |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |   | 0x0301 | 0x05 |
| IVT_SYCK_DIV | 0x02 |   |   |   | 0x0303 |   |   | 0x0303 | 0x04 |   | 0x0303 | 0x04 |   | 0x0303 | 0x04 |   | 0x0303 | 0x04 |   | 0x0303 | 0x02 |   | 0x0303 | 0x02 |   | 0x0303 | 0x02 |   | 0x0303 | 0x02 |   | 0x0303 | 0x04 |   | 0x0303 | 0x04 |   | 0x0303 | 0x02 |   | 0x0303 | 0x04 |   | 0x0303 | 0x04 |   | 0x0303 | 0x04 |   | 0x0303 | 0x02 |   | 0x0303 | 0x02 |   | 0x0303 | 0x04 |   | 0x0303 | 0x02 |   | 0x0303 | 0x02 |
| IVT_PREPLLCK_DIV | 0x02 |   |   |   | 0x0305 |   |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |   | 0x0305 | 0x04 |
| IVT_PLL_MPY[10:8] | 0x01 |   |   |   | 0x0306 |   |   | 0x0306 | 0x00 |   | 0x0306 | 0x00 |   | 0x0306 | 0x00 |   | 0x0306 | 0x00 |   | 0x0306 | 0x01 |   | 0x0306 | 0x01 |   | 0x0306 | 0x01 |   | 0x0306 | 0x01 |   | 0x0306 | 0x00 |   | 0x0306 | 0x00 |   | 0x0306 | 0x00 |   | 0x0306 | 0x00 |   | 0x0306 | 0x00 |   | 0x0306 | 0x00 |   | 0x0306 | 0x01 |   | 0x0306 | 0x00 |   | 0x0306 | 0x00 |   | 0x0306 | 0x01 |   | 0x0306 | 0x01 |
| IVT_PLL_MPY[7:0] | 0x68 |   |   |   | 0x0307 |   |   | 0x0307 | 0xEE |   | 0x0307 | 0xEE |   | 0x0307 | 0xEE |   | 0x0307 | 0xEE |   | 0x0307 | 0x68 |   | 0x0307 | 0x68 |   | 0x0307 | 0x68 |   | 0x0307 | 0x68 |   | 0x0307 | 0xF9 |   | 0x0307 | 0xF9 |   | 0x0307 | 0xF9 |   | 0x0307 | 0xF9 |   | 0x0307 | 0xF9 |   | 0x0307 | 0xF9 |   | 0x0307 | 0x10 |   | 0x0307 | 0xBD |   | 0x0307 | 0xFC |   | 0x0307 | 0x66 |   | 0x0307 | 0x0E |
| IOP_SYCK_DIV | 0x01 |   |   |   | 0x030B |   |   | 0x030B | 0x02 |   | 0x030B | 0x02 |   | 0x030B | 0x02 |   | 0x030B | 0x02 |   | 0x030B | 0x01 |   | 0x030B | 0x01 |   | 0x030B | 0x01 |   | 0x030B | 0x01 |   | 0x030B | 0x02 |   | 0x030B | 0x02 |   | 0x030B | 0x01 |   | 0x030B | 0x02 |   | 0x030B | 0x02 |   | 0x030B | 0x02 |   | 0x030B | 0x01 |   | 0x030B | 0x02 |   | 0x030B | 0x02 |   | 0x030B | 0x01 |   | 0x030B | 0x01 |
| IOP_PREPLLCK_DIV | 0x02 |   |   |   | 0x030D |   |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x06 |   | 0x030D | 0x03 |   | 0x030D | 0x03 |   | 0x030D | 0x0C |   | 0x030D | 0x0C |
| IOP_PLL_MPY[11:8] | 0x01 |   |   |   | 0x030E |   |   | 0x030E | 0x01 |   | 0x030E | 0x01 |   | 0x030E | 0x01 |   | 0x030E | 0x01 |   | 0x030E | 0x02 |   | 0x030E | 0x02 |   | 0x030E | 0x02 |   | 0x030E | 0x02 |   | 0x030E | 0x01 |   | 0x030E | 0x01 |   | 0x030E | 0x01 |   | 0x030E | 0x01 |   | 0x030E | 0x01 |   | 0x030E | 0x01 |   | 0x030E | 0x01 |   | 0x030E | 0x01 |   | 0x030E | 0x00 |   | 0x030E | 0x04 |   | 0x030E | 0x02 |
| IOP_PLL_MPY[7:0] | 0x8C |   |   |   | 0x030F |   |   | 0x030F | 0x90 |   | 0x030F | 0x90 |   | 0x030F | 0x90 |   | 0x030F | 0x90 |   | 0x030F | 0x71 |   | 0x030F | 0x71 |   | 0x030F | 0x71 |   | 0x030F | 0x71 |   | 0x030F | 0x90 |   | 0x030F | 0x90 |   | 0x030F | 0xB0 |   | 0x030F | 0x90 |   | 0x030F | 0x90 |   | 0x030F | 0x90 |   | 0x030F | 0xDC |   | 0x030F | 0x2C |   | 0x030F | 0xC8 |   | 0x030F | 0x12 |   | 0x030F | 0xF7 |
| PLL_MULT_DRIV | 0x00 |   |   |   | 0x0310 |   |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |   | 0x0310 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   | Other Setting |   |   |
| Register Name | Initial value | Group |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
|   | 0x00 |   |   |   | 0x3620 |   |   | 0x3620 | 0x00 |   | 0x3620 | 0x01 |   | 0x3620 | 0x01 |   | 0x3620 | 0x01 |   | 0x3620 | 0x01 |   | 0x3620 | 0x01 |   | 0x3620 | 0x01 |   | 0x3620 | 0x01 |   | 0x3620 | 0x00 |   | 0x3620 | 0x00 |   | 0x3620 | 0x00 |   | 0x3620 | 0x00 |   | 0x3620 | 0x00 |   | 0x3620 | 0x00 |   | 0x3620 | 0x00 |   | 0x3620 | 0x00 |   | 0x3620 | 0x00 |   | 0x3620 | 0x00 |   | 0x3620 | 0x00 |
|   | 0x00 |   |   |   | 0x3621 |   |   | 0x3621 | 0x01 |   | 0x3621 | 0x01 |   | 0x3621 | 0x01 |   | 0x3621 | 0x01 |   | 0x3621 | 0x01 |   | 0x3621 | 0x01 |   | 0x3621 | 0x01 |   | 0x3621 | 0x01 |   | 0x3621 | 0x00 |   | 0x3621 | 0x00 |   | 0x3621 | 0x00 |   | 0x3621 | 0x00 |   | 0x3621 | 0x00 |   | 0x3621 | 0x00 |   | 0x3621 | 0x00 |   | 0x3621 | 0x00 |   | 0x3621 | 0x00 |   | 0x3621 | 0x00 |   | 0x3621 | 0x00 |
|   | 0x00 |   |   |   | 0x3C11 |   |   | 0x3C11 | 0x08 |   | 0x3C11 | 0x08 |   | 0x3C11 | 0x08 |   | 0x3C11 | 0x08 |   | 0x3C11 | 0x08 |   | 0x3C11 | 0x08 |   | 0x3C11 | 0x08 |   | 0x3C11 | 0x08 |   | 0x3C11 | 0x04 |   | 0x3C11 | 0x04 |   | 0x3C11 | 0x04 |   | 0x3C11 | 0x04 |   | 0x3C11 | 0x04 |   | 0x3C11 | 0x04 |   | 0x3C11 | 0x04 |   | 0x3C11 | 0x08 |   | 0x3C11 | 0x08 |   | 0x3C11 | 0x08 |   | 0x3C11 | 0x08 |
|   | 0x00 |   |   |   | 0x3C12 |   |   | 0x3C12 | 0x08 |   | 0x3C12 | 0x08 |   | 0x3C12 | 0x08 |   | 0x3C12 | 0x08 |   | 0x3C12 | 0x08 |   | 0x3C12 | 0x08 |   | 0x3C12 | 0x08 |   | 0x3C12 | 0x08 |   | 0x3C12 | 0x03 |   | 0x3C12 | 0x03 |   | 0x3C12 | 0x03 |   | 0x3C12 | 0x03 |   | 0x3C12 | 0x03 |   | 0x3C12 | 0x03 |   | 0x3C12 | 0x03 |   | 0x3C12 | 0x08 |   | 0x3C12 | 0x08 |   | 0x3C12 | 0x08 |   | 0x3C12 | 0x08 |
|   | 0x00 |   |   |   | 0x3C13 |   |   | 0x3C13 | 0x2A |   | 0x3C13 | 0x2A |   | 0x3C13 | 0x2A |   | 0x3C13 | 0x2A |   | 0x3C13 | 0x2A |   | 0x3C13 | 0x2A |   | 0x3C13 | 0x2A |   | 0x3C13 | 0x2A |   | 0x3C13 | 0x2D |   | 0x3C13 | 0x2D |   | 0x3C13 | 0x2D |   | 0x3C13 | 0x2D |   | 0x3C13 | 0x2D |   | 0x3C13 | 0x2D |   | 0x3C13 | 0x2D |   | 0x3C13 | 0x2A |   | 0x3C13 | 0x2A |   | 0x3C13 | 0x2A |   | 0x3C13 | 0x2A |
|   | 0x00 |   |   |   | 0x3F0C |   |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x01 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |   | 0x3F0C | 0x00 |
|   | 0x01 |   |   |   | 0x3F14 |   |   | 0x3F14 | 0x01 |   | 0x3F14 | 0x01 |   | 0x3F14 | 0x01 |   | 0x3F14 | 0x01 |   | 0x3F14 | 0x01 |   | 0x3F14 | 0x01 |   | 0x3F14 | 0x01 |   | 0x3F14 | 0x01 |   | 0x3F14 | 0x00 |   | 0x3F14 | 0x00 |   | 0x3F14 | 0x00 |   | 0x3F14 | 0x00 |   | 0x3F14 | 0x00 |   | 0x3F14 | 0x00 |   | 0x3F14 | 0x00 |   | 0x3F14 | 0x01 |   | 0x3F14 | 0x01 |   | 0x3F14 | 0x01 |   | 0x3F14 | 0x01 |
|   | 0x00 |   |   |   | 0x3F80 |   |   | 0x3F80 | 0x00 |   | 0x3F80 | 0x00 |   | 0x3F80 | 0x00 |   | 0x3F80 | 0x00 |   | 0x3F80 | 0x00 |   | 0x3F80 | 0x00 |   | 0x3F80 | 0x00 |   | 0x3F80 | 0x00 |   | 0x3F80 | 0x01 |   | 0x3F80 | 0x01 |   | 0x3F80 | 0x01 |   | 0x3F80 | 0x01 |   | 0x3F80 | 0x01 |   | 0x3F80 | 0x01 |   | 0x3F80 | 0x01 |   | 0x3F80 | 0x01 |   | 0x3F80 | 0x01 |   | 0x3F80 | 0x01 |   | 0x3F80 | 0x01 |
|   | 0x00 |   |   |   | 0x3F81 |   |   | 0x3F81 | 0x00 |   | 0x3F81 | 0x14 |   | 0x3F81 | 0x14 |   | 0x3F81 | 0x14 |   | 0x3F81 | 0x14 |   | 0x3F81 | 0x14 |   | 0x3F81 | 0x14 |   | 0x3F81 | 0x14 |   | 0x3F81 | 0x90 |   | 0x3F81 | 0x90 |   | 0x3F81 | 0x90 |   | 0x3F81 | 0x90 |   | 0x3F81 | 0x90 |   | 0x3F81 | 0x90 |   | 0x3F81 | 0x90 |   | 0x3F81 | 0x7C |   | 0x3F81 | 0x7C |   | 0x3F81 | 0x7C |   | 0x3F81 | 0x7C |
|   | 0x00 |   |   |   | 0x3F8C |   |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x00 |   | 0x3F8C | 0x03 |   | 0x3F8C | 0x03 |   | 0x3F8C | 0x03 |   | 0x3F8C | 0x03 |
|   | 0x00 |   |   |   | 0x3F8D |   |   | 0x3F8D | 0x00 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x14 |   | 0x3F8D | 0x84 |   | 0x3F8D | 0x84 |   | 0x3F8D | 0x84 |   | 0x3F8D | 0x84 |
|   | 0x00 |   |   |   | 0x3FF8 |   |   | 0x3FF8 | 0x00 |   | 0x3FF8 | 0x00 |   | 0x3FF8 | 0x00 |   | 0x3FF8 | 0x00 |   | 0x3FF8 | 0x00 |   | 0x3FF8 | 0x00 |   | 0x3FF8 | 0x00 |   | 0x3FF8 | 0x00 |   | 0x3FF8 | 0x01 |   | 0x3FF8 | 0x01 |   | 0x3FF8 | 0x01 |   | 0x3FF8 | 0x01 |   | 0x3FF8 | 0x01 |   | 0x3FF8 | 0x01 |   | 0x3FF8 | 0x01 |   | 0x3FF8 | 0x00 |   | 0x3FF8 | 0x00 |   | 0x3FF8 | 0x00 |   | 0x3FF8 | 0x00 |
|   | 0x00 |   |   |   | 0x3FF9 |   |   | 0x3FF9 | 0x00 |   | 0x3FF9 | 0x00 |   | 0x3FF9 | 0x00 |   | 0x3FF9 | 0x00 |   | 0x3FF9 | 0x00 |   | 0x3FF9 | 0x00 |   | 0x3FF9 | 0x00 |   | 0x3FF9 | 0x00 |   | 0x3FF9 | 0x2A |   | 0x3FF9 | 0x2A |   | 0x3FF9 | 0x2A |   | 0x3FF9 | 0x2A |   | 0x3FF9 | 0x2A |   | 0x3FF9 | 0x2A |   | 0x3FF9 | 0x2A |   | 0x3FF9 | 0x00 |   | 0x3FF9 | 0x00 |   | 0x3FF9 | 0x00 |   | 0x3FF9 | 0x00 |
|   | 0x00 |   |   |   | 0x3FFE |   |   | 0x3FFE | 0x03 |   | 0x3FFE | 0x03 |   | 0x3FFE | 0x03 |   | 0x3FFE | 0x03 |   | 0x3FFE | 0x03 |   | 0x3FFE | 0x03 |   | 0x3FFE | 0x03 |   | 0x3FFE | 0x03 |   | 0x3FFE | 0x00 |   | 0x3FFE | 0x00 |   | 0x3FFE | 0x00 |   | 0x3FFE | 0x00 |   | 0x3FFE | 0x00 |   | 0x3FFE | 0x00 |   | 0x3FFE | 0x00 |   | 0x3FFE | 0x00 |   | 0x3FFE | 0x00 |   | 0x3FFE | 0x00 |   | 0x3FFE | 0x00 |
|   | 0x00 |   |   |   | 0x3FFF |   |   | 0x3FFF | 0x84 |   | 0x3FFF | 0x52 |   | 0x3FFF | 0x52 |   | 0x3FFF | 0x52 |   | 0x3FFF | 0x52 |   | 0x3FFF | 0x52 |   | 0x3FFF | 0x52 |   | 0x3FFF | 0x52 |   | 0x3FFF | 0x6C |   | 0x3FFF | 0x6C |   | 0x3FFF | 0x6C |   | 0x3FFF | 0x6C |   | 0x3FFF | 0x6C |   | 0x3FFF | 0x6C |   | 0x3FFF | 0x6C |   | 0x3FFF | 0xA2 |   | 0x3FFF | 0xA2 |   | 0x3FFF | 0xA2 |   | 0x3FFF | 0xA2 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   | Integration Setting |   |   |
| Register Name | Initial value | Group |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
| COARSE_INTEG_TIME[15:8] | 0x03 |   |   |   | 0x0202 |   |   | 0x0202 | 0x17 |   | 0x0202 | 0x17 |   | 0x0202 | 0x10 |   | 0x0202 | 0x0E |   | 0x0202 | 0x10 |   | 0x0202 | 0x0E |   | 0x0202 | 0x17 |   | 0x0202 | 0x11 |   | 0x0202 | 0x0B |   | 0x0202 | 0x09 |   | 0x0202 | 0x09 |   | 0x0202 | 0x09 |   | 0x0202 | 0x04 |   | 0x0202 | 0x04 |   | 0x0202 | 0x04 |   | 0x0202 | 0x4A |   | 0x0202 | 0x26 |   | 0x0202 | 0x17 |   | 0x0202 | 0x11 |
| COARSE_INTEG_TIME[7:0] | 0xE8 |   |   |   | 0x0203 |   |   | 0x0203 | 0x7C |   | 0x0203 | 0x7C |   | 0x0203 | 0x9C |   | 0x0203 | 0xD0 |   | 0x0203 | 0x9C |   | 0x0203 | 0xD0 |   | 0x0203 | 0x7C |   | 0x0203 | 0x0C |   | 0x0203 | 0xC4 |   | 0x0203 | 0xB4 |   | 0x0203 | 0xB4 |   | 0x0203 | 0xB4 |   | 0x0203 | 0xC2 |   | 0x0203 | 0x74 |   | 0x0203 | 0x74 |   | 0x0203 | 0xE4 |   | 0x0203 | 0xDA |   | 0x0203 | 0x83 |   | 0x0203 | 0xB0 |
| ST_COARSE_INTEG_TIME[15:8] | 0x01 |   |   |   | 0x0224 |   |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x01 |   | 0x0224 | 0x4A |   | 0x0224 | 0x26 |   | 0x0224 | 0x17 |   | 0x0224 | 0x11 |
| ST_COARSE_INTEG_TIME[7:0] | 0xF4 |   |   |   | 0x0225 |   |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xF4 |   | 0x0225 | 0xE4 |   | 0x0225 | 0xDA |   | 0x0225 | 0x83 |   | 0x0225 | 0xB0 |
|   | 0x01 |   |   |   | 0x3FE0 |   |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x01 |   | 0x3FE0 | 0x4A |   | 0x3FE0 | 0x26 |   | 0x3FE0 | 0x17 |   | 0x3FE0 | 0x11 |
|   | 0xF4 |   |   |   | 0x3FE1 |   |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xF4 |   | 0x3FE1 | 0xE4 |   | 0x3FE1 | 0xDA |   | 0x3FE1 | 0x83 |   | 0x3FE1 | 0xB0 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   | Gain Setting |   |   |
| Register Name | Initial value | Group |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
| ANA_GAIN_GLOBAL[9:8] | 0x00 |   |   |   | 0x0204 |   |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |   | 0x0204 | 0x00 |
| ANA_GAIN_GLOBAL[7:0] | 0x00 |   |   |   | 0x0205 |   |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |   | 0x0205 | 0x70 |
| ST_ANA_GAIN_GLOBAL[9:8] | 0x00 |   |   |   | 0x0216 |   |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |   | 0x0216 | 0x00 |
| ST_ANA_GAIN_GLOBAL[7:0] | 0x00 |   |   |   | 0x0217 |   |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |   | 0x0217 | 0x70 |
| ST_DIG_GAIN_GLOBAL[15:8] | 0x01 |   |   |   | 0x0218 |   |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |   | 0x0218 | 0x01 |
| ST_DIG_GAIN_GLOBAL[7:0] | 0x00 |   |   |   | 0x0219 |   |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |   | 0x0219 | 0x00 |
| DIG_GAIN_GLOBAL[15:8] | 0x01 |   |   |   | 0x020E |   |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |   | 0x020E | 0x01 |
| DIG_GAIN_GLOBAL[7:0] | 0x00 |   |   |   | 0x020F |   |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |   | 0x020F | 0x00 |
| DIG_GAIN_R[15:8] | 0x01 |   |   |   | 0x0210 |   |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |   | 0x0210 | 0x01 |
| DIG_GAIN_R[7:0] | 0x00 |   |   |   | 0x0211 |   |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |   | 0x0211 | 0x00 |
| DIG_GAIN_B[15:8] | 0x01 |   |   |   | 0x0212 |   |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |   | 0x0212 | 0x01 |
| DIG_GAIN_B[7:0] | 0x00 |   |   |   | 0x0213 |   |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |   | 0x0213 | 0x00 |
| DIG_GAIN_GB[15:8] | 0x01 |   |   |   | 0x0214 |   |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |   | 0x0214 | 0x01 |
| DIG_GAIN_GB[7:0] | 0x00 |   |   |   | 0x0215 |   |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |   | 0x0215 | 0x00 |
|   | 0x00 |   |   |   | 0x3FE2 |   |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |   | 0x3FE2 | 0x00 |
|   | 0x00 |   |   |   | 0x3FE3 |   |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |   | 0x3FE3 | 0x70 |
|   | 0x01 |   |   |   | 0x3FE4 |   |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |   | 0x3FE4 | 0x01 |
|   | 0x00 |   |   |   | 0x3FE5 |   |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |   | 0x3FE5 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE1 Setting |   |   | PDAF TYPE2 Setting |   |   | PDAF TYPE2 Setting |   |   | PDAF TYPE2 Setting |   |   | PDAF TYPE2 Setting |   |   |
| Register Name | Initial value | Group |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
|   | 0x01 |   |   |   | 0x3E20 |   |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |   | 0x3E20 | 0x01 |
|   | 0x00 |   |   |   | 0x3E37 |   |   | 0x3E37 | 0x01 |   | 0x3E37 | 0x01 |   | 0x3E37 | 0x00 |   | 0x3E37 | 0x00 |   | 0x3E37 | 0x00 |   | 0x3E37 | 0x00 |   | 0x3E37 | 0x01 |   | 0x3E37 | 0x01 |   | 0x3E37 | 0x01 |   | 0x3E37 | 0x01 |   | 0x3E37 | 0x01 |   | 0x3E37 | 0x01 |   | 0x3E37 | 0x01 |   | 0x3E37 | 0x01 |   | 0x3E37 | 0x01 |   | 0x3E37 | 0x00 |   | 0x3E37 | 0x00 |   | 0x3E37 | 0x01 |   | 0x3E37 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | AE-Hist Setting |   |   | AE-Hist Setting |   |   | AE-Hist Setting |   |   | AE-Hist Setting |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x323B | 0x00 |   | 0x323B | 0x00 |   | 0x323B | 0x01 |   | 0x323B | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | Flicker Setting |   |   | Flicker Setting |   |   | Flicker Setting |   |   | Flicker Setting |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | Address | value |   | Address | value |   | Address | value |   | Address | value |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x323C | 0x00 |   | 0x323C | 0x00 |   | 0x323C | 0x01 |   | 0x323C | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | HDR setting |   |   | HDR setting |   |   | HDR setting |   |   | HDR setting |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x0220 | 0x63 |   | 0x0220 | 0x63 |   | 0x0220 | 0x63 |   | 0x0220 | 0x63 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3140 | 0x04 |   | 0x3140 | 0x04 |   | 0x3140 | 0x04 |   | 0x3140 | 0x04 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3620 | 0x00 |   | 0x3620 | 0x00 |   | 0x3620 | 0x00 |   | 0x3620 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x0900 | 0x00 |   | 0x0900 | 0x00 |   | 0x0900 | 0x00 |   | 0x0900 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x0901 | 0x11 |   | 0x0901 | 0x11 |   | 0x0901 | 0x11 |   | 0x0901 | 0x11 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x323A | 0x00 |   | 0x323A | 0x00 |   | 0x323A | 0x00 |   | 0x323A | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x323B | 0x01 |   | 0x323B | 0x01 |   | 0x323B | 0x01 |   | 0x323B | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x323C | 0x00 |   | 0x323C | 0x00 |   | 0x323C | 0x00 |   | 0x323C | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37E0 | 0x00 |   | 0x37E0 | 0x00 |   | 0x37E0 | 0x00 |   | 0x37E0 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37E1 | 0x00 |   | 0x37E1 | 0x00 |   | 0x37E1 | 0x00 |   | 0x37E1 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37E2 | 0x00 |   | 0x37E2 | 0x00 |   | 0x37E2 | 0x00 |   | 0x37E2 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37E3 | 0x00 |   | 0x37E3 | 0x00 |   | 0x37E3 | 0x00 |   | 0x37E3 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37E4 | 0x0F |   | 0x37E4 | 0x0F |   | 0x37E4 | 0x0F |   | 0x37E4 | 0x0F |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37E5 | 0xA0 |   | 0x37E5 | 0xA0 |   | 0x37E5 | 0xA0 |   | 0x37E5 | 0xA0 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37E6 | 0x0B |   | 0x37E6 | 0x0B |   | 0x37E6 | 0x0B |   | 0x37E6 | 0x0B |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37E7 | 0xB8 |   | 0x37E7 | 0xB8 |   | 0x37E7 | 0xB8 |   | 0x37E7 | 0xB8 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37F0 | 0x00 |   | 0x37F0 | 0x00 |   | 0x37F0 | 0x00 |   | 0x37F0 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37F1 | 0x00 |   | 0x37F1 | 0x00 |   | 0x37F1 | 0x00 |   | 0x37F1 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37F2 | 0x00 |   | 0x37F2 | 0x00 |   | 0x37F2 | 0x00 |   | 0x37F2 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37F3 | 0x00 |   | 0x37F3 | 0x00 |   | 0x37F3 | 0x00 |   | 0x37F3 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37F4 | 0x0F |   | 0x37F4 | 0x0F |   | 0x37F4 | 0x0F |   | 0x37F4 | 0x0F |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37F5 | 0xA0 |   | 0x37F5 | 0xA0 |   | 0x37F5 | 0xA0 |   | 0x37F5 | 0xA0 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37F6 | 0x0B |   | 0x37F6 | 0x0B |   | 0x37F6 | 0x0B |   | 0x37F6 | 0x0B |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37F7 | 0xB8 |   | 0x37F7 | 0xB8 |   | 0x37F7 | 0xB8 |   | 0x37F7 | 0xB8 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x37F8 | 0x03 |   | 0x37F8 | 0x03 |   | 0x37F8 | 0x03 |   | 0x37F8 | 0x03 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xAE27 | 0x05 |   | 0xAE27 | 0x05 |   | 0xAE27 | 0x05 |   | 0xAE27 | 0x05 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xAE28 | 0x05 |   | 0xAE28 | 0x05 |   | 0xAE28 | 0x05 |   | 0xAE28 | 0x05 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xAE29 | 0x05 |   | 0xAE29 | 0x05 |   | 0xAE29 | 0x05 |   | 0xAE29 | 0x05 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C00 | 0x10 |   | 0x3C00 | 0x10 |   | 0x3C00 | 0x10 |   | 0x3C00 | 0x10 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C01 | 0x10 |   | 0x3C01 | 0x10 |   | 0x3C01 | 0x10 |   | 0x3C01 | 0x10 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C02 | 0x10 |   | 0x3C02 | 0x10 |   | 0x3C02 | 0x10 |   | 0x3C02 | 0x10 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C03 | 0x10 |   | 0x3C03 | 0x10 |   | 0x3C03 | 0x10 |   | 0x3C03 | 0x10 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C04 | 0x10 |   | 0x3C04 | 0x10 |   | 0x3C04 | 0x10 |   | 0x3C04 | 0x10 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x8943 | 0x00 |   | 0x8943 | 0x00 |   | 0x8943 | 0x00 |   | 0x8943 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C05 | 0x00 |   | 0x3C05 | 0x00 |   | 0x3C05 | 0x00 |   | 0x3C05 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C0A | 0x01 |   | 0x3C0A | 0x01 |   | 0x3C0A | 0x01 |   | 0x3C0A | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C06 | 0x00 |   | 0x3C06 | 0x00 |   | 0x3C06 | 0x00 |   | 0x3C06 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C07 | 0x00 |   | 0x3C07 | 0x00 |   | 0x3C07 | 0x00 |   | 0x3C07 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C08 | 0x03 |   | 0x3C08 | 0x03 |   | 0x3C08 | 0x03 |   | 0x3C08 | 0x03 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C09 | 0xFF |   | 0x3C09 | 0xFF |   | 0x3C09 | 0xFF |   | 0x3C09 | 0xFF |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C0B | 0x00 |   | 0x3C0B | 0x00 |   | 0x3C0B | 0x00 |   | 0x3C0B | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C0C | 0x00 |   | 0x3C0C | 0x00 |   | 0x3C0C | 0x00 |   | 0x3C0C | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C0D | 0x03 |   | 0x3C0D | 0x03 |   | 0x3C0D | 0x03 |   | 0x3C0D | 0x03 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x3C0E | 0xFF |   | 0x3C0E | 0xFF |   | 0x3C0E | 0xFF |   | 0x3C0E | 0xFF |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x0B00 | 0x01 |   | 0x0B00 | 0x01 |   | 0x0B00 | 0x01 |   | 0x0B00 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x380C | 0x00 |   | 0x380C | 0x00 |   | 0x380C | 0x00 |   | 0x380C | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0x380D | 0x80 |   | 0x380D | 0x80 |   | 0x380D | 0x80 |   | 0x380D | 0x80 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF501 | 0x01 |   | 0xF501 | 0x01 |   | 0xF501 | 0x01 |   | 0xF501 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF503 | 0x01 |   | 0xF503 | 0x01 |   | 0xF503 | 0x01 |   | 0xF503 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF505 | 0x01 |   | 0xF505 | 0x01 |   | 0xF505 | 0x01 |   | 0xF505 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF507 | 0x01 |   | 0xF507 | 0x01 |   | 0xF507 | 0x01 |   | 0xF507 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF509 | 0x01 |   | 0xF509 | 0x01 |   | 0xF509 | 0x01 |   | 0xF509 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF50B | 0x01 |   | 0xF50B | 0x01 |   | 0xF50B | 0x01 |   | 0xF50B | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF50D | 0x01 |   | 0xF50D | 0x01 |   | 0xF50D | 0x01 |   | 0xF50D | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF50F | 0x01 |   | 0xF50F | 0x01 |   | 0xF50F | 0x01 |   | 0xF50F | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF511 | 0x01 |   | 0xF511 | 0x01 |   | 0xF511 | 0x01 |   | 0xF511 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF513 | 0x01 |   | 0xF513 | 0x01 |   | 0xF513 | 0x01 |   | 0xF513 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF515 | 0x01 |   | 0xF515 | 0x01 |   | 0xF515 | 0x01 |   | 0xF515 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF517 | 0x01 |   | 0xF517 | 0x01 |   | 0xF517 | 0x01 |   | 0xF517 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF519 | 0x01 |   | 0xF519 | 0x01 |   | 0xF519 | 0x01 |   | 0xF519 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF51B | 0x01 |   | 0xF51B | 0x01 |   | 0xF51B | 0x01 |   | 0xF51B | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF51D | 0x01 |   | 0xF51D | 0x01 |   | 0xF51D | 0x01 |   | 0xF51D | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF006 | 0x00 |   | 0xF006 | 0x00 |   | 0xF006 | 0x00 |   | 0xF006 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF008 | 0x00 |   | 0xF008 | 0x00 |   | 0xF008 | 0x00 |   | 0xF008 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF00A | 0x00 |   | 0xF00A | 0x00 |   | 0xF00A | 0x00 |   | 0xF00A | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF012 | 0x00 |   | 0xF012 | 0x00 |   | 0xF012 | 0x00 |   | 0xF012 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF014 | 0x00 |   | 0xF014 | 0x00 |   | 0xF014 | 0x00 |   | 0xF014 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF016 | 0x00 |   | 0xF016 | 0x00 |   | 0xF016 | 0x00 |   | 0xF016 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF007 | 0x08 |   | 0xF007 | 0x08 |   | 0xF007 | 0x08 |   | 0xF007 | 0x08 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF009 | 0x08 |   | 0xF009 | 0x08 |   | 0xF009 | 0x08 |   | 0xF009 | 0x08 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF00B | 0x08 |   | 0xF00B | 0x08 |   | 0xF00B | 0x08 |   | 0xF00B | 0x08 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF013 | 0x10 |   | 0xF013 | 0x10 |   | 0xF013 | 0x10 |   | 0xF013 | 0x10 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF015 | 0x10 |   | 0xF015 | 0x10 |   | 0xF015 | 0x10 |   | 0xF015 | 0x10 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF017 | 0x10 |   | 0xF017 | 0x10 |   | 0xF017 | 0x10 |   | 0xF017 | 0x10 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF53C | 0x00 |   | 0xF53C | 0x00 |   | 0xF53C | 0x00 |   | 0xF53C | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF53D | 0x20 |   | 0xF53D | 0x20 |   | 0xF53D | 0x20 |   | 0xF53D | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF53E | 0x00 |   | 0xF53E | 0x00 |   | 0xF53E | 0x00 |   | 0xF53E | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF53F | 0x20 |   | 0xF53F | 0x20 |   | 0xF53F | 0x20 |   | 0xF53F | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF540 | 0x00 |   | 0xF540 | 0x00 |   | 0xF540 | 0x00 |   | 0xF540 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF541 | 0x20 |   | 0xF541 | 0x20 |   | 0xF541 | 0x20 |   | 0xF541 | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF542 | 0x00 |   | 0xF542 | 0x00 |   | 0xF542 | 0x00 |   | 0xF542 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF543 | 0x20 |   | 0xF543 | 0x20 |   | 0xF543 | 0x20 |   | 0xF543 | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF544 | 0x00 |   | 0xF544 | 0x00 |   | 0xF544 | 0x00 |   | 0xF544 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF545 | 0x20 |   | 0xF545 | 0x20 |   | 0xF545 | 0x20 |   | 0xF545 | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF546 | 0x00 |   | 0xF546 | 0x00 |   | 0xF546 | 0x00 |   | 0xF546 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF547 | 0x20 |   | 0xF547 | 0x20 |   | 0xF547 | 0x20 |   | 0xF547 | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF548 | 0x00 |   | 0xF548 | 0x00 |   | 0xF548 | 0x00 |   | 0xF548 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF549 | 0x20 |   | 0xF549 | 0x20 |   | 0xF549 | 0x20 |   | 0xF549 | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF54A | 0x00 |   | 0xF54A | 0x00 |   | 0xF54A | 0x00 |   | 0xF54A | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF54B | 0x20 |   | 0xF54B | 0x20 |   | 0xF54B | 0x20 |   | 0xF54B | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF54C | 0x00 |   | 0xF54C | 0x00 |   | 0xF54C | 0x00 |   | 0xF54C | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF54D | 0x20 |   | 0xF54D | 0x20 |   | 0xF54D | 0x20 |   | 0xF54D | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF54E | 0x00 |   | 0xF54E | 0x00 |   | 0xF54E | 0x00 |   | 0xF54E | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF54F | 0x20 |   | 0xF54F | 0x20 |   | 0xF54F | 0x20 |   | 0xF54F | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF550 | 0x00 |   | 0xF550 | 0x00 |   | 0xF550 | 0x00 |   | 0xF550 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF551 | 0x20 |   | 0xF551 | 0x20 |   | 0xF551 | 0x20 |   | 0xF551 | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF552 | 0x00 |   | 0xF552 | 0x00 |   | 0xF552 | 0x00 |   | 0xF552 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF553 | 0x20 |   | 0xF553 | 0x20 |   | 0xF553 | 0x20 |   | 0xF553 | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF554 | 0x00 |   | 0xF554 | 0x00 |   | 0xF554 | 0x00 |   | 0xF554 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF555 | 0x20 |   | 0xF555 | 0x20 |   | 0xF555 | 0x20 |   | 0xF555 | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF556 | 0x00 |   | 0xF556 | 0x00 |   | 0xF556 | 0x00 |   | 0xF556 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF557 | 0x20 |   | 0xF557 | 0x20 |   | 0xF557 | 0x20 |   | 0xF557 | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF558 | 0x00 |   | 0xF558 | 0x00 |   | 0xF558 | 0x00 |   | 0xF558 | 0x00 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xF559 | 0x20 |   | 0xF559 | 0x20 |   | 0xF559 | 0x20 |   | 0xF559 | 0x20 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   | 0xBCB9 | 0x01 |   | 0xBCB9 | 0x01 |   | 0xBCB9 | 0x01 |   | 0xBCB9 | 0x01 |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   | Streaming settings |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   | Address | value |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   |   | 0x0100 | 0x01 |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   |   |   |   | PLL Lock Up Time + Wake-Up Time -> Init. Time |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |

## 工作表 3: RegisterSetting(ImageQuality)

| Register Name | Initial value | Group |   | Address | value |
| --- | --- | --- | --- | --- | --- |
|   | 0x14 | A-2 |   | 0x9852 | 0x00 |
|   | 0x00 | A-2 |   | 0x9954 | 0x0F |
|   | 0x00 | A-2 |   | 0xA7AD | 0x01 |
|   | 0x00 | A-2 |   | 0xA7CB | 0x01 |
|   | 0x04 | A-2 |   | 0xAE09 | 0xFF |
|   | 0x16 | A-2 |   | 0xAE0A | 0xFF |
|   | 0x9B | A-2 |   | 0xAE12 | 0x58 |
|   | 0x9B | A-2 |   | 0xAE13 | 0x58 |
|   | 0x19 | A-2 |   | 0xAE15 | 0x10 |
|   | 0x19 | A-2 |   | 0xAE16 | 0x10 |
|   | 0x18 | A-2 |   | 0xAF05 | 0x48 |
|   | 0x00 | A-2 |   | 0xB07C | 0x02 |

## 工作表 4: Mode List

| reg | mode1 | mode2 | Addition mode |   | RAW SIZE |   | Lane | DT_FMT | INCK<br>[MHz] | OPSYCK system |   |   | VTPXCK system |   |   | OPSYCK system |   | VTPXCK system |   |   | Ana Gain<br>min.<br>(code value) | Ana Gain<br>max.<br>(code value) |   | Vertical direction [unit:line] |   |   |   |   |   |   |   | Horizontal direction [unit:pix] |   |   |   |   |   |   | Sub-sampling |   | Binning |   | Scaler |   | OPSYCK |   | VTPXCK |   |   | ADCK |   | CPCK |   | PCLK/HCLK |   | MDBCK |   | MDBCK2 |   |   |   |   |   |   |   |   |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|   |   |   | Horizontal | Vertical | H | V |   |   |   | preDiv | PLL Multiply | PLL<br>[MHz] | preDiv | PLL Multiply | PLL<br>[MHz] | Pixel rate<br>[Mpps] | Data rate<br>[Mbps/lane] | Pixel rate<br>[Mpps] | FPS | max.<br>FPS |   |   | vblank | Emb | Active <br>Pixels | PD | AE-Hist | Flicker | Visible Interval | Blanking |   | Active <br>Pixels |   | Blanking |   |   | frame_length<br>_lines | line_length_<br>pck | H | V | H | V | H | V | System<br>Div | OPSYCK<br>[MHz] | System<br>Div | Pixel<br>Div | VTPXCK<br>[MHz] | div | [MHz] | div | [MHz] | div | [MHz] | div | [MHz] | div | [MHz] | PLL mode | x_add_sta | x_add_end | y_add_sta | y_add_end | DIG_CROP_IMAGE_WIDTH | DIG_CROP_IMAGE_HEIGHT |
| A | Normal | Full(Raw) | - | - | 8000 | 6000 | 4 | RAW10 | 24 | 6 | 400 | 1600 | 4 | 238 | 1428 | 320 | 800 | 571.20000000000005 | 6.41 | 6.41 | 1dB(112) | 24dB(960) | 60 | 0 | 6000 | 1 |   |   |   | 59 | 1.51 | 8000 |   | 237 | 0.74 |   | 6060 | 14704 | 1 | 1 | 1 | 1 | 1 | 1 | 2 | 800 | 4 | 5 | 71.400000000000006 | 4 | 357 | 4 | 17.850000000000001 | 2 | 35.700000000000003 | 16 | 50 | 16 | 50 | Dual | 0 | 7999 | 0 | 5999 | 8000 | 6000 |
| B | Normal | Full(Remosaic) | - | - | 8000 | 6000 | 4 | RAW10 | 24 | 6 | 400 | 1600 | 4 | 238 | 1428 | 320 | 800 | 571.20000000000005 | 6.41 | 6.41 | 1dB(112) | 24dB(960) | 60 | 0 | 6000 | 1 |   |   |   | 59 | 1.51 | 8000 |   | 237 | 0.74 |   | 6060 | 14704 | 1 | 1 | 1 | 1 | 1 | 1 | 2 | 800 | 4 | 5 | 71.400000000000006 | 4 | 357 | 4 | 17.850000000000001 | 2 | 35.700000000000003 | 16 | 50 | 16 | 50 | Dual | 0 | 7999 | 0 | 5999 | 8000 | 6000 |
| B-1 | Normal | Full(Remosaic)_crop_5600x4200@800Mbps/Lane | - | - | 5600 | 4200 | 4 | RAW10 | 24 | 6 | 400 | 1600 | 4 | 238 | 1428 | 320 | 800 | 571.20000000000005 | 9.0299999999999994 | 9.11 | 1dB(112) | 24dB(960) | 60 | 0 | 4200 | 0 |   |   |   | 100 | 2.57 | 5600 |   | 2637 | 8.24 |   | 4300 | 14704 | 1 | 1 | 1 | 1 | 1 | 1 | 2 | 800 | 4 | 5 | 71.400000000000006 | 4 | 357 | 4 | 17.850000000000001 | 2 | 35.700000000000003 | 16 | 50 | 16 | 50 | Dual | 0 | 7999 | 900 | 5099 | 5600 | 4200 |
| B-2 | Normal | Full(Remosaic)_crop_5000x3752@800Mbps/Lane | - | - | 5000 | 3752 | 4 | RAW10 | 24 | 6 | 400 | 1600 | 4 | 238 | 1428 | 320 | 800 | 571.20000000000005 | 10.11 | 10.19 | 1dB(112) | 24dB(960) | 60 | 0 | 3752 | 0 |   |   |   | 88 | 2.2599999999999998 | 5000 |   | 3237 | 10.11 |   | 3840 | 14704 | 1 | 1 | 1 | 1 | 1 | 1 | 2 | 800 | 4 | 5 | 71.400000000000006 | 4 | 357 | 4 | 17.850000000000001 | 2 | 35.700000000000003 | 16 | 50 | 16 | 50 | Dual | 0 | 7999 | 1124 | 4875 | 5000 | 3752 |
| C-2 | Normal | Full(Remosaic)_crop_5600x4200@2500Mbps/Lane | - | - | 5600 | 4200 | 4 | RAW10 | 24 | 6 | 625 | 2500 | 4 | 360 | 2160 | 1000 | 2500 | 1728 | 27.33 | 27.58 | 1dB(112) | 24dB(960) | 60 | 0 | 4200 | 0 |   |   |   | 100 | 0.85 | 5600 |   | 2909 | 2.9 |   | 4300 | 14704 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 2500 | 2 | 5 | 216 | 2 | 1080 | 10 | 21.6 | 2 | 108 | 16 | 156.25 | 16 | 156.25 | Dual | 0 | 7999 | 900 | 5099 | 5600 | 4200 |
| C-3 | Normal | Full(Remosaic)_crop_5000x3752@800Mbps/Lane | - | - | 5000 | 3752 | 4 | RAW10 | 24 | 6 | 625 | 2500 | 4 | 360 | 2160 | 1000 | 2500 | 1728 | 30.6 | 30.82 | 1dB(112) | 24dB(960) | 60 | 0 | 3752 | 0 |   |   |   | 88 | 0.74 | 5000 |   | 3509 | 3.5 |   | 3840 | 14704 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 2500 | 2 | 5 | 216 | 2 | 1080 | 10 | 21.6 | 2 | 108 | 16 | 156.25 | 16 | 156.25 | Dual | 0 | 7999 | 1124 | 4875 | 5000 | 3752 |
| C | Normal | Full(Remosaic) | - | - | 8000 | 6000 | 4 | RAW10 | 24 | 6 | 625 | 2500 | 4 | 360 | 2160 | 1000 | 2500 | 1728 | 19.39 | 19.39 | 1dB(112) | 24dB(960) | 60 | 0 | 6000 | 1 |   |   |   | 59 | 0.5 | 8000 |   | 509 | 0.5 |   | 6060 | 14704 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 2500 | 2 | 5 | 216 | 2 | 1080 | 10 | 21.6 | 2 | 108 | 16 | 156.25 | 16 | 156.25 | Dual | 0 | 7999 | 0 | 5999 | 8000 | 6000 |
| C-1 | Normal | Full(Remosaic) | - | - | 7680 | 4320 | 4 | RAW10 | 24 | 6 | 625 | 2500 | 4 | 360 | 2160 | 1000 | 2500 | 1728 | 27.46 | 27.58 | 1dB(112) | 24dB(960) | 60 | 0 | 4320 | 1 |   |   |   | 79 | 0.65 | 7680 |   | 595 | 0.59 |   | 4400 | 14300 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 2500 | 2 | 5 | 216 | 2 | 1080 | 10 | 21.6 | 2 | 108 | 16 | 156.25 | 16 | 156.25 | Dual | 160 | 7839 | 840 | 5159 | 7680 | 4320 |
| D | Normal | Normal_H2V2BIN | Analog addition average | Analog addition average | 4000 | 3000 | 4 | RAW10 | 24 | 6 | 400 | 1600 | 4 | 249 | 1494 | 320 | 800 | 597.6 | 24.8 | 24.8 | 1dB(112) | 36dB(1008) | 60 | 0 | 3000 | 1 |   |   |   | 59 | 0.77 | 4000 |   | 215 | 0.67 |   | 3060 | 7872 | 1 | 1 | 2 | 2 | 1 | 1 | 2 | 800 | 4 | 5 | 74.7 | 4 | 373.5 | 4 | 18.675000000000001 | 2 | 37.35 | 16 | 50 | 16 | 50 | Dual | 0 | 7999 | 0 | 5999 | 4000 | 3000 |
| D-1 | Normal | Normal_H2V2BIN 3840*2160 30fps | Analog addition average | Analog addition average | 3840 | 2160 | 4 | RAW10 | 24 | 6 | 400 | 1600 | 4 | 249 | 1494 | 320 | 800 | 597.6 | 29.98 | 34.19 | 1dB(112) | 36dB(1008) | 60 | 0 | 2160 | 0 |   |   |   | 372 | 4.9000000000000004 | 3840 |   | 375 | 1.17 |   | 2532 | 7872 | 1 | 1 | 2 | 2 | 1 | 1 | 2 | 800 | 4 | 5 | 74.7 | 4 | 373.5 | 4 | 18.675000000000001 | 2 | 37.35 | 16 | 50 | 16 | 50 | Dual | 160 | 7839 | 840 | 5159 | 3840 | 2160 |
| D-2 | Normal | Normal_H2V2BIN 3840*2160 60fps | Analog addition average | Analog addition average | 3840 | 2160 | 4 | RAW10 | 24 | 6 | 432 | 1728 | 4 | 249 | 1494 | 691.2 | 1728 | 1195.2 | 59.96 | 68.39 | 1dB(112) | 36dB(1008) | 60 | 0 | 2160 | 0 |   |   |   | 372 | 2.4500000000000002 | 3840 |   | 712 | 1.03 |   | 2532 | 7872 | 1 | 1 | 2 | 2 | 1 | 1 | 1 | 1728 | 2 | 5 | 149.4 | 2 | 747 | 10 | 14.940000000000001 | 2 | 74.7 | 16 | 108 | 16 | 108 | Dual | 160 | 7839 | 840 | 5159 | 3840 | 2160 |
| E | Normal | Normal_H4V4BIN 1920*1080 30fps | Analog addition average | Analog addition average | 1920 | 1080 | 4 | RAW10 | 24 | 6 | 400 | 1600 | 4 | 249 | 1494 | 320 | 800 | 597.6 | 29.98 | 66.59 | 1dB(112) | 36dB(1008) | 60 | 0 | 1080 | 0 |   |   |   | 1452 | 19.12 | 1920 |   | 2295 | 7.17 |   | 2532 | 7872 | 1 | 1 | 4 | 4 | 1 | 1 | 2 | 800 | 4 | 5 | 74.7 | 4 | 373.5 | 4 | 18.675000000000001 | 2 | 37.35 | 16 | 50 | 16 | 50 | Dual | 160 | 7839 | 840 | 5159 | 1920 | 1080 |
| E-1 | Normal | Normal_H4V4BIN 1920*1080 60fps | Analog addition average | Analog addition average | 1920 | 1080 | 4 | RAW10 | 24 | 6 | 400 | 1600 | 4 | 249 | 1494 | 320 | 800 | 597.6 | 59.96 | 66.59 | 1dB(112) | 36dB(1008) | 60 | 0 | 1080 | 0 |   |   |   | 186 | 2.4500000000000002 | 1920 |   | 2295 | 7.17 |   | 1266 | 7872 | 1 | 1 | 4 | 4 | 1 | 1 | 2 | 800 | 4 | 5 | 74.7 | 4 | 373.5 | 4 | 18.675000000000001 | 2 | 37.35 | 16 | 50 | 16 | 50 | Dual | 160 | 7839 | 840 | 5159 | 1920 | 1080 |
| E-2 | Normal | Normal_H4V4BIN 1920*1080 120fps | Analog addition average | Analog addition average | 1920 | 1080 | 4 | RAW10 | 24 | 6 | 400 | 1600 | 4 | 249 | 1494 | 320 | 800 | 597.6 | 119.76 | 124.81 | 1dB(112) | 36dB(1008) | 60 | 0 | 1080 | 0 |   |   |   | 108 | 0.75 | 1920 |   | 328 | 1.02 |   | 1188 | 4200 | 1 | 1 | 4 | 4 | 1 | 1 | 2 | 800 | 4 | 5 | 74.7 | 4 | 373.5 | 4 | 18.675000000000001 | 2 | 37.35 | 16 | 50 | 16 | 50 | Dual | 160 | 7839 | 840 | 5159 | 1920 | 1080 |
| E-3 | Normal | Normal_H4V4BIN 1920*1080 240fps | Analog addition average | Analog addition average | 1920 | 1080 | 4 | RAW10 | 24 | 6 | 476 | 1904 | 4 | 272 | 1632 | 761.6 | 1904 | 1305.5999999999999 | 239.85 | 272.68 | 1dB(112) | 36dB(1008) | 60 | 0 | 1080 | 0 |   |   |   | 216 | 0.69 | 1920 |   | 530 | 0.69 |   | 1296 | 4200 | 1 | 1 | 4 | 4 | 1 | 1 | 1 | 1904 | 2 | 5 | 163.19999999999999 | 2 | 816 | 10 | 16.32 | 2 | 81.599999999999994 | 16 | 119 | 16 | 119 | Dual | 160 | 7839 | 840 | 5159 | 1920 | 1080 |
| F | HDR | 3-Exp-HDR @5FPS | - | - | 4000 | 3000 | 4 | RAW10 | 24 | 3 | 300 | 2400 | 4 | 189 | 1134 | 480 | 1200 | 907.2 | 5 | 15.85 | 1dB(112) | 24dB(960) | 62 | 2 | 3000 | 0 | 0 | 0 |   | 13198 | 137.33000000000001 | 4000 | 992 | 2 | 0 | 20 | 19220 | 9440 | 1 | 1 | 1 | 1 | 1 | 1 | 2 | 1200 | 2 | 5 | 113.4 | 2 | 567 | 6 | 18.900000000000002 | 2 | 56.7 | 16 | 75 | 16 | 75 | Dual | 0 | 7999 | 0 | 5999 | 4000 | 3000 |
| G | HDR | 3-Exp-HDR @6.41FPS | - | - | 4000 | 3000 | 4 | RAW10 | 24 | 3 | 200 | 1600 | 4 | 252 | 1512 | 320 | 800 | 604.79999999999995 | 6.41 | 10.56 | 1dB(112) | 24dB(960) | 62 | 2 | 3000 | 0 | 0 | 0 |   | 3972 | 61.99 | 4000 | 992 | 2 | 0 | 20 | 9994 | 9440 | 1 | 1 | 1 | 1 | 1 | 1 | 2 | 800 | 4 | 5 | 75.599999999999994 | 4 | 378 | 4 | 18.899999999999999 | 2 | 37.799999999999997 | 16 | 50 | 16 | 50 | Dual | 0 | 7999 | 0 | 5999 | 4000 | 3000 |
| H | HDR | 3-Exp-HDR @30fps | - | - | 4000 | 3000 | 4 | RAW10 | 24 | 12 | 1042 | 2084 | 4 | 358 | 2148 | 833.6 | 2084 | 1718.4 | 30 | 30.02 | 1dB(112) | 24dB(960) | 62 | 2 | 3000 | 1 | 1 | 1 |   | 42 | 0.23 | 4000 | 0 | 579 | 0.69 | 20 | 6067 | 9440 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 2084 | 2 | 5 | 214.8 | 2 | 1074 | 10 | 21.48 | 2 | 107.4 | 16 | 130.25 | 16 | 130.25 | Dual | 0 | 7999 | 0 | 5999 | 4000 | 3000 |
| J | HDR | 3-Exp-HDR @30fps | - | - | 4000 | 2256 | 4 | RAW10 | 24 | 12 | 759 | 1518 | 4 | 270 | 1620 | 607.20000000000005 | 1518 | 1296 | 30 | 30.01 | 1dB(112) | 24dB(960) | 62 | 2 | 2256 | 1 | 1 | 1 |   | 39 | 0.28000000000000003 | 4000 | 0 | 422 | 0.69 | 20 | 4576 | 9440 | 1 | 1 | 1 | 1 | 1 | 1 | 1 | 1518 | 2 | 5 | 162 | 2 | 810 | 8 | 20.25 | 2 | 81 | 16 | 94.875 | 16 | 94.875 | Dual | 0 | 7999 | 744 | 5255 | 4000 | 2256 |

## 工作表 5: <reference>Gain_Table

| ana_gain_global<br> | Normalized <br>Gain[dB] | Normalized<br> Gain[x] |
| --- | --- | --- |
| 0 | 0 | 1 |
| 1 | 8.4864585530358815E-3 | 1.0009775171065494 |
| 2 | 1.6981216822360021E-2 | 1.0019569471624266 |
| 3 | 2.5484291058034372E-2 | 1.0029382957884427 |
| 4 | 3.39956975578877E-2 | 1.003921568627451 |
| 5 | 4.2515452667710507E-2 | 1.0049067713444553 |
| 6 | 5.1043572781439589E-2 | 1.005893909626719 |
| 7 | 5.9580074341347614E-2 | 1.0068829891838742 |
| 8 | 6.8124973838229921E-2 | 1.0078740157480315 |
| 9 | 7.6678287811603921E-2 | 1.0088669950738915 |
| 10 | 8.524003284989605E-2 | 1.0098619329388561 |
| 11 | 9.3810225590629903E-2 | 1.0108588351431391 |
| 12 | 0.10238888272063226 | 1.0118577075098814 |
| 13 | 0.11097602097621745 | 1.0128585558852621 |
| 14 | 0.11957165714338766 | 1.0138613861386139 |
| 15 | 0.12817580805802842 | 1.0148662041625371 |
| 16 | 0.13678849060610884 | 1.0158730158730158 |
| 17 | 0.14540972172387867 | 1.0168818272095332 |
| 18 | 0.15403951839806629 | 1.0178926441351888 |
| 19 | 0.16267789766608498 | 1.0189054726368159 |
| 20 | 0.17132487661622831 | 1.0199203187250996 |
| 21 | 0.17998047238787596 | 1.0209371884346958 |
| 22 | 0.18864470217170004 | 1.0219560878243512 |
| 23 | 0.1973175832098662 | 1.022977022977023 |
| 24 | 0.20599913279623921 | 1.024 |
| 25 | 0.2146893682765928 | 1.025025025025025 |
| 26 | 0.22338830704881613 | 1.0260521042084167 |
| 27 | 0.23209596656312464 | 1.0270812437311936 |
| 28 | 0.24081236432226361 | 1.0281124497991967 |
| 29 | 0.24953751788173081 | 1.0291457286432162 |
| 30 | 0.25827144484997355 | 1.0301810865191148 |
| 31 | 0.26701416288861551 | 1.0312185297079557 |
| 32 | 0.27576568971266568 | 1.032258064516129 |
| 33 | 0.28452604309073254 | 1.0332996972754793 |
| 34 | 0.29329524084524072 | 1.0343434343434343 |
| 35 | 0.30207330085265127 | 1.0353892821031345 |
| 36 | 0.31086024104367671 | 1.0364372469635628 |
| 37 | 0.31965607940350499 | 1.0374873353596759 |
| 38 | 0.3284608339720147 | 1.0385395537525355 |
| 39 | 0.33727452284400483 | 1.0395939086294417 |
| 40 | 0.34609716416940961 | 1.0406504065040652 |
| 41 | 0.35492877615352636 | 1.0417090539165819 |
| 42 | 0.36376937705724482 | 1.0427698574338085 |
| 43 | 0.37261898519726949 | 1.0438328236493375 |
| 44 | 0.38147761894634269 | 1.0448979591836736 |
| 45 | 0.39034529673348278 | 1.0459652706843718 |
| 46 | 0.39922203704421111 | 1.047034764826176 |
| 47 | 0.40810785842077779 | 1.0481064483111566 |
| 48 | 0.41700277946240322 | 1.0491803278688525 |
| 49 | 0.42590681882550274 | 1.0502564102564103 |
| 50 | 0.43481999522392878 | 1.0513347022587269 |
| 51 | 0.443742327429201 | 1.052415210688592 |
| 52 | 0.4526738342707482 | 1.0534979423868314 |
| 53 | 0.46161453463614155 | 1.054582904222451 |
| 54 | 0.47056444747134218 | 1.0556701030927835 |
| 55 | 0.47952359178093179 | 1.0567595459236325 |
| 56 | 0.48849198662836596 | 1.0578512396694215 |
| 57 | 0.49746965113620623 | 1.0589451913133403 |
| 58 | 0.50645660448637286 | 1.0600414078674949 |
| 59 | 0.5154528659203873 | 1.0611398963730569 |
| 60 | 0.52445845473962349 | 1.0622406639004149 |
| 61 | 0.53347339030554852 | 1.063343717549325 |
| 62 | 0.54249769203998033 | 1.0644490644490645 |
| 63 | 0.5515313794253327 | 1.0655567117585849 |
| 64 | 0.56057447200487065 | 1.0666666666666667 |
| 65 | 0.5696269893829673 | 1.0677789363920751 |
| 66 | 0.57868895122534991 | 1.068893528183716 |
| 67 | 0.58776037725936858 | 1.0700104493207943 |
| 68 | 0.5968412872742368 | 1.0711297071129706 |
| 69 | 0.605931701121313 | 1.0722513089005237 |
| 70 | 0.61503163871433719 | 1.0733752620545074 |
| 71 | 0.62414112002971112 | 1.074501573976915 |
| 72 | 0.63326016510675176 | 1.0756302521008403 |
| 73 | 0.64238879404796012 | 1.0767613038906414 |
| 74 | 0.65152702701928356 | 1.0778947368421052 |
| 75 | 0.66067488425038501 | 1.0790305584826132 |
| 76 | 0.66983238603491313 | 1.0801687763713079 |
| 77 | 0.67899955273077006 | 1.0813093980992607 |
| 78 | 0.68817640476038422 | 1.0824524312896406 |
| 79 | 0.69736296261098063 | 1.0835978835978837 |
| 80 | 0.7065592468348596 | 1.0847457627118644 |
| 81 | 0.71576527804967249 | 1.085896076352068 |
| 82 | 0.72498107693869152 | 1.0870488322717622 |
| 83 | 0.73420666425110037 | 1.0882040382571732 |
| 84 | 0.74344206080226605 | 1.0893617021276596 |
| 85 | 0.75268728747402147 | 1.0905218317358893 |
| 86 | 0.76194236521494974 | 1.091684434968017 |
| 87 | 0.77120731504067441 | 1.0928495197438635 |
| 88 | 0.78048215803413534 | 1.0940170940170941 |
| 89 | 0.78976691534588372 | 1.0951871657754011 |
| 90 | 0.79906160819437233 | 1.0963597430406853 |
| 91 | 0.80836625786624006 | 1.097534833869239 |
| 92 | 0.81768088571661179 | 1.0987124463519313 |
| 93 | 0.82700551316938642 | 1.0998925886143931 |
| 94 | 0.83634016171753678 | 1.1010752688172043 |
| 95 | 0.84568485292340301 | 1.1022604951560817 |
| 96 | 0.85503960841899762 | 1.103448275862069 |
| 97 | 0.86440444990629661 | 1.1046386192017259 |
| 98 | 0.87377939915755287 | 1.1058315334773219 |
| 99 | 0.88316447801558695 | 1.107027027027027 |
| 100 | 0.89255970839410503 | 1.1082251082251082 |
| 101 | 0.90196511227799747 | 1.1094257854821234 |
| 102 | 0.91138071172365254 | 1.1106290672451193 |
| 103 | 0.92080652885926095 | 1.1118349619978285 |
| 104 | 0.93024258588513375 | 1.1130434782608696 |
| 105 | 0.93968890507401404 | 1.1142546245919478 |
| 106 | 0.94914550877139114 | 1.1154684095860568 |
| 107 | 0.95861241939581765 | 1.1166848418756816 |
| 108 | 0.96808965943923087 | 1.1179039301310043 |
| 109 | 0.97757725146727359 | 1.1191256830601093 |
| 110 | 0.9870752181196103 | 1.1203501094091903 |
| 111 | 0.99658358211025999 | 1.1215772179627601 |
| 112 | 1.0061023662279149 | 1.1228070175438596 |
| 113 | 1.0156315933362745 | 1.1240395170142701 |
| 114 | 1.0251712863743669 | 1.1252747252747253 |
| 115 | 1.0347214683568897 | 1.1265126512651265 |
| 116 | 1.0442821623745377 | 1.1277533039647578 |
| 117 | 1.053853391594334 | 1.1289966923925028 |
| 118 | 1.0634351792599777 | 1.130242825607064 |
| 119 | 1.0730275486921734 | 1.1314917127071824 |
| 120 | 1.0826305232889726 | 1.1327433628318584 |
| 121 | 1.0922441265261227 | 1.1339977851605758 |
| 122 | 1.1018683819574044 | 1.1352549889135255 |
| 123 | 1.1115033132149796 | 1.1365149833518313 |
| 124 | 1.1211489440097415 | 1.1377777777777778 |
| 125 | 1.1308052981316636 | 1.1390433815350389 |
| 126 | 1.1404723994501513 | 1.1403118040089086 |
| 127 | 1.1501502719143972 | 1.1415830546265329 |
| 128 | 1.1598389395537347 | 1.1428571428571428 |
| 129 | 1.1695384264779989 | 1.1441340782122904 |
| 130 | 1.1792487568778856 | 1.145413870246085 |
| 131 | 1.1889699550253106 | 1.1466965285554311 |
| 132 | 1.1987020452737775 | 1.147982062780269 |
| 133 | 1.208445052058744 | 1.149270482603816 |
| 134 | 1.2181989998979841 | 1.1505617977528091 |
| 135 | 1.227963913391966 | 1.1518560179977504 |
| 136 | 1.2377398172242187 | 1.1531531531531531 |
| 137 | 1.2475267361617108 | 1.1544532130777903 |
| 138 | 1.2573246950552233 | 1.1557562076749435 |
| 139 | 1.2671337188397307 | 1.1570621468926554 |
| 140 | 1.2769538325347782 | 1.158371040723982 |
| 141 | 1.2867850612448679 | 1.1596828992072481 |
| 142 | 1.2966274301598446 | 1.1609977324263039 |
| 143 | 1.3064809645552806 | 1.1623155505107832 |
| 144 | 1.316345689792866 | 1.1636363636363636 |
| 145 | 1.3262216313208008 | 1.1649601820250284 |
| 146 | 1.3361088146741873 | 1.1662870159453302 |
| 147 | 1.3460072654754289 | 1.1676168757126568 |
| 148 | 1.355917009434624 | 1.1689497716894977 |
| 149 | 1.3658380723499746 | 1.1702857142857144 |
| 150 | 1.3757704801081783 | 1.1716247139588101 |
| 151 | 1.3857142586848448 | 1.1729667812142039 |
| 152 | 1.395669434144895 | 1.1743119266055047 |
| 153 | 1.4056360326429751 | 1.1756601607347876 |
| 154 | 1.4156140804238684 | 1.1770114942528735 |
| 155 | 1.4256036038229096 | 1.1783659378596087 |
| 156 | 1.4356046292664009 | 1.1797235023041475 |
| 157 | 1.4456171832720335 | 1.1810841983852365 |
| 158 | 1.4556412924493061 | 1.1824480369515011 |
| 159 | 1.4656769834999552 | 1.1838150289017342 |
| 160 | 1.4757242832183728 | 1.1851851851851851 |
| 161 | 1.485783218492047 | 1.186558516801854 |
| 162 | 1.4958538163019828 | 1.1879350348027842 |
| 163 | 1.505936103723144 | 1.18931475029036 |
| 164 | 1.5160301079248844 | 1.1906976744186046 |
| 165 | 1.5261358561713929 | 1.1920838183934808 |
| 166 | 1.5362533758221302 | 1.1934731934731935 |
| 167 | 1.5463826943322752 | 1.1948658109684946 |
| 168 | 1.5565238392531739 | 1.1962616822429906 |
| 169 | 1.5666768382327865 | 1.1976608187134503 |
| 170 | 1.5768417190161379 | 1.1990632318501171 |
| 171 | 1.5870185094457778 | 1.2004689331770222 |
| 172 | 1.597207237462237 | 1.2018779342723005 |
| 173 | 1.6074079311044811 | 1.2032902467685076 |
| 174 | 1.6176206185103836 | 1.2047058823529411 |
| 175 | 1.6278453279171852 | 1.2061248527679622 |
| 176 | 1.6380820876619624 | 1.2075471698113207 |
| 177 | 1.6483309261821002 | 1.2089728453364816 |
| 178 | 1.658591872015768 | 1.2104018912529551 |
| 179 | 1.6688649538023923 | 1.2118343195266272 |
| 180 | 1.6791502002831384 | 1.2132701421800949 |
| 181 | 1.6894476403013932 | 1.2147093712930013 |
| 182 | 1.6997573028032495 | 1.2161520190023754 |
| 183 | 1.7100792168379946 | 1.2175980975029725 |
| 184 | 1.7204134115586067 | 1.2190476190476192 |
| 185 | 1.7307599162222331 | 1.2205005959475566 |
| 186 | 1.7411187601907094 | 1.2219570405727924 |
| 187 | 1.7514899729310387 | 1.2234169653524491 |
| 188 | 1.7618735840159108 | 1.2248803827751196 |
| 189 | 1.7722696231241972 | 1.2263473053892215 |
| 190 | 1.7826781200414643 | 1.2278177458033572 |
| 191 | 1.7930991046604867 | 1.2292917166866746 |
| 192 | 1.8035326069817605 | 1.2307692307692308 |
| 193 | 1.8139786571140195 | 1.2322503008423586 |
| 194 | 1.8244372852747617 | 1.2337349397590363 |
| 195 | 1.8349085217907675 | 1.2352231604342581 |
| 196 | 1.8453923970986357 | 1.2367149758454106 |
| 197 | 1.8558889417453053 | 1.2382103990326481 |
| 198 | 1.866398186388595 | 1.2397094430992737 |
| 199 | 1.8769201617977374 | 1.2412121212121212 |
| 200 | 1.8874548988539224 | 1.2427184466019416 |
| 201 | 1.8980024285508414 | 1.2442284325637909 |
| 202 | 1.9085627819952313 | 1.245742092457421 |
| 203 | 1.9191359904074232 | 1.2472594397076735 |
| 204 | 1.9297220851219052 | 1.248780487804878 |
| 205 | 1.9403210975878695 | 1.2503052503052503 |
| 206 | 1.9509330593697791 | 1.2518337408312958 |
| 207 | 1.9615580021479284 | 1.2533659730722153 |
| 208 | 1.972195957719016 | 1.2549019607843137 |
| 209 | 1.9828469579967072 | 1.2564417177914111 |
| 210 | 1.9935110350122143 | 1.257985257985258 |
| 211 | 2.0041882209148758 | 1.2595325953259533 |
| 212 | 2.0148785479727329 | 1.2610837438423645 |
| 213 | 2.0255820485731184 | 1.2626387176325524 |
| 214 | 2.0362987552232439 | 1.2641975308641975 |
| 215 | 2.0470287005507921 | 1.2657601977750308 |
| 216 | 2.0577719173045157 | 1.2673267326732673 |
| 217 | 2.0685284383548308 | 1.2688971499380421 |
| 218 | 2.079298296694426 | 1.2704714640198511 |
| 219 | 2.0900815254388689 | 1.2720496894409938 |
| 220 | 2.1008781578272138 | 1.2736318407960199 |
| 221 | 2.1116882272226203 | 1.2752179327521793 |
| 222 | 2.1225117671129685 | 1.2768079800498753 |
| 223 | 2.1333488111114858 | 1.2784019975031211 |
| 224 | 2.1441993929573675 | 1.28 |
| 225 | 2.1550635465164114 | 1.2816020025031289 |
| 226 | 2.1659413057816499 | 1.2832080200501252 |
| 227 | 2.1768327048739913 | 1.2848180677540777 |
| 228 | 2.1877377780428584 | 1.2864321608040201 |
| 229 | 2.1986565596668326 | 1.2880503144654087 |
| 230 | 2.2095890842543136 | 1.2896725440806045 |
| 231 | 2.2205353864441628 | 1.2912988650693569 |
| 232 | 2.2314955010063695 | 1.292929292929293 |
| 233 | 2.2424694628427084 | 1.2945638432364097 |
| 234 | 2.2534573069874106 | 1.2962025316455696 |
| 235 | 2.2644590686078323 | 1.2978453738910012 |
| 236 | 2.2754747830051318 | 1.2994923857868019 |
| 237 | 2.2865044856149481 | 1.3011435832274461 |
| 238 | 2.2975482120080817 | 1.3027989821882953 |
| 239 | 2.3086059978911875 | 1.3044585987261146 |
| 240 | 2.3196778791074695 | 1.3061224489795917 |
| 241 | 2.3307638916373716 | 1.3077905491698596 |
| 242 | 2.3418640715992796 | 1.3094629156010231 |
| 243 | 2.3529784552502324 | 1.3111395646606914 |
| 244 | 2.3641070789866312 | 1.3128205128205128 |
| 245 | 2.3752499793449493 | 1.3145057766367136 |
| 246 | 2.3864071930024595 | 1.3161953727506426 |
| 247 | 2.3975787567779534 | 1.3178893178893178 |
| 248 | 2.4087647076324701 | 1.3195876288659794 |
| 249 | 2.4199650826700334 | 1.3212903225806452 |
| 250 | 2.4311799191383878 | 1.3229974160206719 |
| 251 | 2.4424092544297418 | 1.3247089262613196 |
| 252 | 2.4536531260815164 | 1.3264248704663213 |
| 253 | 2.4649115717770993 | 1.3281452658884565 |
| 254 | 2.4761846293466014 | 1.3298701298701299 |
| 255 | 2.4874723367676186 | 1.3315994798439532 |
| 256 | 2.4987747321659985 | 1.3333333333333333 |
| 257 | 2.5100918538166193 | 1.3350717079530638 |
| 258 | 2.5214237401441602 | 1.3368146214099217 |
| 259 | 2.532770429723886 | 1.3385620915032679 |
| 260 | 2.5441319612824409 | 1.3403141361256545 |
| 261 | 2.5555083736986299 | 1.3420707732634338 |
| 262 | 2.5668997060042291 | 1.3438320209973753 |
| 263 | 2.5783059973847826 | 1.3455978975032852 |
| 264 | 2.5897272871804118 | 1.3473684210526315 |
| 265 | 2.6011636148866324 | 1.3491436100131753 |
| 266 | 2.6126150201551681 | 1.3509234828496042 |
| 267 | 2.6240815427947837 | 1.3527080581241744 |
| 268 | 2.6355632227721077 | 1.3544973544973544 |
| 269 | 2.6470601002124745 | 1.3562913907284768 |
| 270 | 2.6585722154007572 | 1.3580901856763925 |
| 271 | 2.6700996087822269 | 1.3598937583001327 |
| 272 | 2.6816423209633937 | 1.3617021276595744 |
| 273 | 2.6932003927128716 | 1.3635153129161119 |
| 274 | 2.7047738649622377 | 1.3653333333333333 |
| 275 | 2.7163627788069094 | 1.3671562082777036 |
| 276 | 2.7279671755070112 | 1.3689839572192513 |
| 277 | 2.7395870964882629 | 1.3708165997322623 |
| 278 | 2.7512225833428632 | 1.3726541554959786 |
| 279 | 2.762873677830382 | 1.3744966442953019 |
| 280 | 2.7745404218786658 | 1.3763440860215055 |
| 281 | 2.786222857584733 | 1.3781965006729475 |
| 282 | 2.7979210272156978 | 1.3800539083557952 |
| 283 | 2.8096349732096755 | 1.3819163292847503 |
| 284 | 2.8213647381767162 | 1.3837837837837839 |
| 285 | 2.8331103648997251 | 1.3856562922868743 |
| 286 | 2.8448718963354076 | 1.3875338753387534 |
| 287 | 2.8566493756152092 | 1.389416553595658 |
| 288 | 2.8684428460462619 | 1.3913043478260869 |
| 289 | 2.8802523511123401 | 1.3931972789115645 |
| 290 | 2.8920779344748282 | 1.3950953678474114 |
| 291 | 2.90391963997368 | 1.3969986357435198 |
| 292 | 2.9157775116284017 | 1.3989071038251366 |
| 293 | 2.9276515936390295 | 1.4008207934336525 |
| 294 | 2.9395419303871213 | 1.4027397260273973 |
| 295 | 2.9514485664367456 | 1.4046639231824416 |
| 296 | 2.9633715465354959 | 1.4065934065934067 |
| 297 | 2.9753109156154824 | 1.4085281980742779 |
| 298 | 2.9872667187943653 | 1.4104683195592287 |
| 299 | 2.9992390013763641 | 1.4124137931034482 |
| 300 | 3.0112278088533007 | 1.4143646408839778 |
| 301 | 3.0232331869056228 | 1.4163208852005533 |
| 302 | 3.035255181403457 | 1.4182825484764543 |
| 303 | 3.0472938384076587 | 1.420249653259362 |
| 304 | 3.0593492041708705 | 1.4222222222222223 |
| 305 | 3.0714213251385862 | 1.4242002781641168 |
| 306 | 3.0835102479502323 | 1.4261838440111421 |
| 307 | 3.0956160194402367 | 1.4281729428172942 |
| 308 | 3.1077386866391281 | 1.4301675977653632 |
| 309 | 3.119878296774627 | 1.4321678321678322 |
| 310 | 3.1320348972727512 | 1.4341736694677871 |
| 311 | 3.1442085357589278 | 1.4361851332398317 |
| 312 | 3.1563992600591111 | 1.4382022471910112 |
| 313 | 3.1686071182009128 | 1.440225035161744 |
| 314 | 3.1808321584147334 | 1.4422535211267606 |
| 315 | 3.1930744291349078 | 1.4442877291960508 |
| 316 | 3.205333979000859 | 1.4463276836158192 |
| 317 | 3.2176108568582511 | 1.4483734087694484 |
| 318 | 3.2299051117601643 | 1.4504249291784703 |
| 319 | 3.2422167929682653 | 1.4524822695035462 |
| 320 | 3.2545459499539953 | 1.4545454545454546 |
| 321 | 3.2668926323997605 | 1.4566145092460883 |
| 322 | 3.2792568902001342 | 1.4586894586894588 |
| 323 | 3.2916387734630663 | 1.4607703281027105 |
| 324 | 3.3040383325111025 | 1.4628571428571429 |
| 325 | 3.3164556178826112 | 1.4649499284692418 |
| 326 | 3.3288906803330169 | 1.4670487106017192 |
| 327 | 3.341343570836051 | 1.4691535150645625 |
| 328 | 3.3538143405849969 | 1.4712643678160919 |
| 329 | 3.3663030409939614 | 1.4733812949640288 |
| 330 | 3.3788097236991406 | 1.4755043227665705 |
| 331 | 3.3913344405601045 | 1.4776334776334776 |
| 332 | 3.4038772436610825 | 1.4797687861271676 |
| 333 | 3.4164381853122707 | 1.4819102749638204 |
| 334 | 3.429017318051133 | 1.4840579710144928 |
| 335 | 3.4416146946437225 | 1.4862119013062409 |
| 336 | 3.4542303680860127 | 1.4883720930232558 |
| 337 | 3.4668643916052311 | 1.4905385735080059 |
| 338 | 3.4795168186612053 | 1.4927113702623906 |
| 339 | 3.4921877029477271 | 1.494890510948905 |
| 340 | 3.5048770983939144 | 1.4970760233918128 |
| 341 | 3.5175850591655884 | 1.4992679355783309 |
| 342 | 3.5303116396666607 | 1.501466275659824 |
| 343 | 3.5430568945405354 | 1.5036710719530102 |
| 344 | 3.5558208786715122 | 1.5058823529411764 |
| 345 | 3.5686036471862055 | 1.508100147275405 |
| 346 | 3.581405255454972 | 1.5103244837758112 |
| 347 | 3.5942257590933533 | 1.5125553914327918 |
| 348 | 3.6070652139635202 | 1.514792899408284 |
| 349 | 3.6199236761757403 | 1.517037037037037 |
| 350 | 3.6328012020898433 | 1.5192878338278932 |
| 351 | 3.645697848316702 | 1.5215453194650816 |
| 352 | 3.658613671719734 | 1.5238095238095237 |
| 353 | 3.6715487294163971 | 1.526080476900149 |
| 354 | 3.6845030787797106 | 1.5283582089552239 |
| 355 | 3.697476777439777 | 1.5306427503736921 |
| 356 | 3.710469883285326 | 1.532934131736527 |
| 357 | 3.7234824544652594 | 1.5352323838080959 |
| 358 | 3.7365145493902174 | 1.5375375375375375 |
| 359 | 3.7495662267341476 | 1.5398496240601505 |
| 360 | 3.7626375454358896 | 1.5421686746987953 |
| 361 | 3.7757285647007768 | 1.5444947209653093 |
| 362 | 3.7888393440022403 | 1.5468277945619335 |
| 363 | 3.8019699430834346 | 1.5491679273827534 |
| 364 | 3.8151204219588659 | 1.5515151515151515 |
| 365 | 3.8282908409160421 | 1.5538694992412747 |
| 366 | 3.8414812605171296 | 1.5562310030395137 |
| 367 | 3.8546917416006234 | 1.5585996955859969 |
| 368 | 3.8679223452830334 | 1.5609756097560976 |
| 369 | 3.8811731329605776 | 1.5633587786259542 |
| 370 | 3.8944441663108935 | 1.5657492354740061 |
| 371 | 3.907735507294761 | 1.5681470137825422 |
| 372 | 3.9210472181578355 | 1.5705521472392638 |
| 373 | 3.9343793614324003 | 1.5729646697388633 |
| 374 | 3.9477319999391276 | 1.5753846153846154 |
| 375 | 3.9611051967888549 | 1.5778120184899846 |
| 376 | 3.9744990153843718 | 1.5802469135802468 |
| 377 | 3.9879135194222308 | 1.5826893353941267 |
| 378 | 4.0013487728945583 | 1.585139318885449 |
| 379 | 4.0148048400908838 | 1.5875968992248062 |
| 380 | 4.0282817855999964 | 1.5900621118012421 |
| 381 | 4.0417796743117975 | 1.5925349922239502 |
| 382 | 4.0552985714191738 | 1.5950155763239875 |
| 383 | 4.0688385424198907 | 1.5975039001560063 |
| 384 | 4.0823996531184958 | 1.6 |
| 385 | 4.0959819696282365 | 1.6025039123630673 |
| 386 | 4.1095855583729923 | 1.6050156739811912 |
| 387 | 4.1232104860892314 | 1.6075353218210362 |
| 388 | 4.1368568198279618 | 1.6100628930817611 |
| 389 | 4.1505246269567255 | 1.6125984251968504 |
| 390 | 4.1642139751615845 | 1.6151419558359621 |
| 391 | 4.1779249324491365 | 1.617693522906793 |
| 392 | 4.1916575671485381 | 1.620253164556962 |
| 393 | 4.2054119479135537 | 1.6228209191759113 |
| 394 | 4.2191881437246046 | 1.6253968253968254 |
| 395 | 4.2329862238908609 | 1.6279809220985693 |
| 396 | 4.2468062580523167 | 1.6305732484076434 |
| 397 | 4.2606483161819106 | 1.6331738437001595 |
| 398 | 4.2745124685876448 | 1.6357827476038338 |
| 399 | 4.288398785914735 | 1.6384000000000001 |
| 400 | 4.3023073391477586 | 1.641025641025641 |
| 401 | 4.3162381996128465 | 1.6436597110754414 |
| 402 | 4.330191438979865 | 1.6463022508038585 |
| 403 | 4.3441671292646351 | 1.6489533011272142 |
| 404 | 4.3581653428311622 | 1.6516129032258065 |
| 405 | 4.3721861523938799 | 1.6542810985460421 |
| 406 | 4.3862296310199227 | 1.6569579288025891 |
| 407 | 4.4002958521314053 | 1.659643435980551 |
| 408 | 4.4143848895077307 | 1.6623376623376624 |
| 409 | 4.428496817287904 | 1.6650406504065041 |
| 410 | 4.4426317099728854 | 1.6677524429967427 |
| 411 | 4.456789642427939 | 1.67047308319739 |
| 412 | 4.4709706898850152 | 1.673202614379085 |
| 413 | 4.4851749279451543 | 1.6759410801963994 |
| 414 | 4.4994024325808981 | 1.6786885245901639 |
| 415 | 4.5136532801387315 | 1.6814449917898193 |
| 416 | 4.5279275473415401 | 1.6842105263157894 |
| 417 | 4.5422253112910873 | 1.6869851729818781 |
| 418 | 4.5565466494705147 | 1.6897689768976898 |
| 419 | 4.5708916397468613 | 1.6925619834710743 |
| 420 | 4.5852603603736029 | 1.695364238410596 |
| 421 | 4.5996528899932132 | 1.6981757877280266 |
| 422 | 4.6140693076397481 | 1.7009966777408638 |
| 423 | 4.6285096927414484 | 1.7038269550748752 |
| 424 | 4.6429741251233665 | 1.7066666666666668 |
| 425 | 4.6574626850100111 | 1.7095158597662772 |
| 426 | 4.671975453028022 | 1.7123745819397993 |
| 427 | 4.686512510208857 | 1.7152428810720268 |
| 428 | 4.7010739379915103 | 1.7181208053691275 |
| 429 | 4.715659818225248 | 1.7210084033613446 |
| 430 | 4.7302702331723676 | 1.7239057239057238 |
| 431 | 4.7449052655109867 | 1.7268128161888701 |
| 432 | 4.7595649983378436 | 1.7297297297297298 |
| 433 | 4.7742495151711317 | 1.7326565143824026 |
| 434 | 4.7889588999533554 | 1.735593220338983 |
| 435 | 4.8036932370542065 | 1.7385398981324278 |
| 436 | 4.8184526112734689 | 1.7414965986394557 |
| 437 | 4.8332371078439493 | 1.7444633730834753 |
| 438 | 4.8480468124344265 | 1.7474402730375427 |
| 439 | 4.8628818111526302 | 1.7504273504273504 |
| 440 | 4.8777421905482488 | 1.7534246575342465 |
| 441 | 4.8926280376159568 | 1.7564322469982847 |
| 442 | 4.9075394397984686 | 1.7594501718213058 |
| 443 | 4.922476484989625 | 1.7624784853700517 |
| 444 | 4.9374392615374934 | 1.7655172413793103 |
| 445 | 4.9524278582475141 | 1.7685664939550949 |
| 446 | 4.9674423643856578 | 1.7716262975778547 |
| 447 | 4.9824828696816095 | 1.7746967071057191 |
| 448 | 4.997549464331998 | 1.7777777777777777 |
| 449 | 5.0126422390036298 | 1.7808695652173914 |
| 450 | 5.0277612848367683 | 1.7839721254355401 |
| 451 | 5.0429066934484403 | 1.787085514834206 |
| 452 | 5.0580785569357545 | 1.7902097902097902 |
| 453 | 5.073276967879278 | 1.7933450087565674 |
| 454 | 5.0885020193464117 | 1.7964912280701755 |
| 455 | 5.103753804894815 | 1.7996485061511422 |
| 456 | 5.1190324185758618 | 1.8028169014084507 |
| 457 | 5.1343379549381076 | 1.8059964726631392 |
| 458 | 5.1496705090308108 | 1.8091872791519434 |
| 459 | 5.165030176407468 | 1.8123893805309734 |
| 460 | 5.1804170531293927 | 1.8156028368794326 |
| 461 | 5.1958312357693153 | 1.8188277087033748 |
| 462 | 5.211272821415017 | 1.8220640569395017 |
| 463 | 5.2267419076730102 | 1.8253119429590017 |
| 464 | 5.2422385926722299 | 1.8285714285714285 |
| 465 | 5.2577629750677737 | 1.8318425760286225 |
| 466 | 5.2733151540446643 | 1.8351254480286738 |
| 467 | 5.2888952293216622 | 1.8384201077199283 |
| 468 | 5.3045033011550906 | 1.8417266187050361 |
| 469 | 5.3201394703427143 | 1.8450450450450451 |
| 470 | 5.335803838227644 | 1.848375451263538 |
| 471 | 5.3514965067022739 | 1.8517179023508137 |
| 472 | 5.3672175782122613 | 1.855072463768116 |
| 473 | 5.3829671557605376 | 1.8584392014519056 |
| 474 | 5.3987453429113614 | 1.8618181818181818 |
| 475 | 5.4145522437944003 | 1.8652094717668488 |
| 476 | 5.4303879631088563 | 1.8686131386861313 |
| 477 | 5.446252606127624 | 1.8720292504570384 |
| 478 | 5.4621462787014945 | 1.8754578754578755 |
| 479 | 5.4780690872633908 | 1.8788990825688074 |
| 480 | 5.4940211388326414 | 1.8823529411764706 |
| 481 | 5.5100025410192996 | 1.8858195211786373 |
| 482 | 5.5260134020285001 | 1.8892988929889298 |
| 483 | 5.5420538306648499 | 1.8927911275415896 |
| 484 | 5.5581239363368695 | 1.8962962962962964 |
| 485 | 5.5742238290614656 | 1.8998144712430427 |
| 486 | 5.5903536194684555 | 1.9033457249070631 |
| 487 | 5.6065134188051271 | 1.9068901303538175 |
| 488 | 5.6227033389408385 | 1.9104477611940298 |
| 489 | 5.6389234923716707 | 1.9140186915887851 |
| 490 | 5.6551739922251105 | 1.9176029962546817 |
| 491 | 5.6714549522647939 | 1.9212007504690432 |
| 492 | 5.6877664868952751 | 1.9248120300751879 |
| 493 | 5.7041087111668576 | 1.9284369114877589 |
| 494 | 5.7204817407804587 | 1.9320754716981132 |
| 495 | 5.7368856920925237 | 1.9357277882797732 |
| 496 | 5.7533206821199947 | 1.9393939393939394 |
| 497 | 5.7697868285453069 | 1.9430740037950665 |
| 498 | 5.7862842497214571 | 1.9467680608365019 |
| 499 | 5.8028130646771015 | 1.9504761904761905 |
| 500 | 5.8193733931217064 | 1.9541984732824427 |
| 501 | 5.835965355450754 | 1.9579349904397705 |
| 502 | 5.8525890727509955 | 1.9616858237547892 |
| 503 | 5.8692446668057494 | 1.965451055662188 |
| 504 | 5.8859322601002564 | 1.9692307692307693 |
| 505 | 5.9026519758270819 | 1.9730250481695568 |
| 506 | 5.9194039378915786 | 1.9768339768339769 |
| 507 | 5.9361882709173885 | 1.9806576402321083 |
| 508 | 5.9530051002520121 | 1.9844961240310077 |
| 509 | 5.9698545519724187 | 1.9883495145631067 |
| 510 | 5.9867367528907245 | 1.9922178988326849 |
| 511 | 6.0036518305599129 | 1.996101364522417 |
| 512 | 6.0205999132796242 | 2 |
| 513 | 6.0375811301019846 | 2.0039138943248531 |
| 514 | 6.0545956108375121 | 2.0078431372549019 |
| 515 | 6.0716434860610633 | 2.011787819253438 |
| 516 | 6.0887248871178539 | 2.015748031496063 |
| 517 | 6.1058399461295201 | 2.0197238658777121 |
| 518 | 6.1229887960002563 | 2.0237154150197627 |
| 519 | 6.1401715704230124 | 2.0277227722772277 |
| 520 | 6.1573884038857329 | 2.0317460317460316 |
| 521 | 6.17463943167769 | 2.0357852882703775 |
| 522 | 6.191924789895852 | 2.0398406374501992 |
| 523 | 6.2092446154513237 | 2.0439121756487024 |
| 524 | 6.2265990460758633 | 2.048 |
| 525 | 6.2439882203284398 | 2.0521042084168335 |
| 526 | 6.2614122776018881 | 2.0562248995983934 |
| 527 | 6.2788713581295976 | 2.0603621730382295 |
| 528 | 6.2963656029922896 | 2.064516129032258 |
| 529 | 6.3138951541248645 | 2.0686868686868687 |
| 530 | 6.3314601543233007 | 2.0728744939271255 |
| 531 | 6.3490607472516389 | 2.077079107505071 |
| 532 | 6.3666970774490341 | 2.0813008130081303 |
| 533 | 6.3843692903368687 | 2.0855397148676169 |
| 534 | 6.4020775322259666 | 2.0897959183673471 |
| 535 | 6.4198219503238354 | 2.0940695296523519 |
| 536 | 6.4376026927420273 | 2.098360655737705 |
| 537 | 6.4554199085035524 | 2.1026694045174539 |
| 538 | 6.4732737475503725 | 2.1069958847736627 |
| 539 | 6.4911643607509664 | 2.1113402061855671 |
| 540 | 6.5090918999079896 | 2.115702479338843 |
| 541 | 6.5270565177659972 | 2.1200828157349898 |
| 542 | 6.545058368019248 | 2.1244813278008299 |
| 543 | 6.5630976053196042 | 2.128898128898129 |
| 544 | 6.5811743852844948 | 2.1333333333333333 |
| 545 | 6.5992888645049739 | 2.1377870563674319 |
| 546 | 6.617441200553861 | 2.1422594142259412 |
| 547 | 6.6356315519939617 | 2.1467505241090148 |
| 548 | 6.6538600783863755 | 2.1512605042016806 |
| 549 | 6.6721269402989067 | 2.1557894736842105 |
| 550 | 6.6904322993145371 | 2.1603375527426159 |
| 551 | 6.7087763180400088 | 2.1649048625792813 |
| 552 | 6.7271591601144829 | 2.1694915254237288 |
| 553 | 6.7455809902183148 | 2.1740976645435244 |
| 554 | 6.7640419740818905 | 2.1787234042553192 |
| 555 | 6.7825422784945735 | 2.1833688699360341 |
| 556 | 6.8010820713137585 | 2.1880341880341883 |
| 557 | 6.8196615214739964 | 2.1927194860813706 |
| 558 | 6.8382807989962355 | 2.1974248927038627 |
| 559 | 6.8569400749971612 | 2.2021505376344086 |
| 560 | 6.8756395216986208 | 2.2068965517241379 |
| 561 | 6.8943793124371764 | 2.2116630669546438 |
| 562 | 6.9131596216737288 | 2.2164502164502164 |
| 563 | 6.9319806250032769 | 2.2212581344902387 |
| 564 | 6.9508424991647573 | 2.2260869565217392 |
| 565 | 6.9697454220510142 | 2.2309368191721135 |
| 566 | 6.9886895727188545 | 2.2358078602620086 |
| 567 | 7.0076751313992345 | 2.2407002188183807 |
| 568 | 7.0267022795075382 | 2.2456140350877192 |
| 569 | 7.0457711996539905 | 2.2505494505494505 |
| 570 | 7.0648820756541619 | 2.2555066079295156 |
| 571 | 7.084035092539601 | 2.260485651214128 |
| 572 | 7.1032304365685972 | 2.2654867256637168 |
| 573 | 7.1224682952370291 | 2.270509977827051 |
| 574 | 7.1417488572893646 | 2.2755555555555556 |
| 575 | 7.1610723127297753 | 2.2806236080178173 |
| 576 | 7.1804388528333583 | 2.2857142857142856 |
| 577 | 7.1998486701575093 | 2.29082774049217 |
| 578 | 7.2193019585534017 | 2.2959641255605381 |
| 579 | 7.2387989131776074 | 2.3011235955056182 |
| 580 | 7.2583397305038417 | 2.3063063063063063 |
| 581 | 7.277924608334847 | 2.3115124153498869 |
| 582 | 7.2975537458144029 | 2.316742081447964 |
| 583 | 7.3172273434394688 | 2.3219954648526078 |
| 584 | 7.3369456030724898 | 2.3272727272727272 |
| 585 | 7.3567087279538113 | 2.3325740318906605 |
| 586 | 7.3765169227142477 | 2.3378995433789953 |
| 587 | 7.3963703933878024 | 2.3432494279176201 |
| 588 | 7.4162693474245192 | 2.3486238532110093 |
| 589 | 7.4362139937034923 | 2.3540229885057471 |
| 590 | 7.4562045425460246 | 2.3594470046082949 |
| 591 | 7.4762412057289298 | 2.3648960739030023 |
| 592 | 7.4963241964979961 | 2.3703703703703702 |
| 593 | 7.516453729581607 | 2.3758700696055683 |
| 594 | 7.5366300212045081 | 2.3813953488372093 |
| 595 | 7.5568532891017535 | 2.3869463869463869 |
| 596 | 7.5771237525327972 | 2.3925233644859811 |
| 597 | 7.5974416322957614 | 2.3981264637002342 |
| 598 | 7.6178071507418608 | 2.403755868544601 |
| 599 | 7.638220531790008 | 2.4094117647058821 |
| 600 | 7.6586820009415852 | 2.4150943396226414 |
| 601 | 7.6791917852953917 | 2.4208037825059101 |
| 602 | 7.6997501135627626 | 2.4265402843601898 |
| 603 | 7.7203572160828742 | 2.4323040380047507 |
| 604 | 7.7410133248382307 | 2.4380952380952383 |
| 605 | 7.7617186734703338 | 2.4439140811455848 |
| 606 | 7.7824734972955341 | 2.4497607655502391 |
| 607 | 7.8032780333210887 | 2.4556354916067145 |
| 608 | 7.8241325202613847 | 2.4615384615384617 |
| 609 | 7.845037198554385 | 2.4674698795180725 |
| 610 | 7.8659923103782594 | 2.4734299516908211 |
| 611 | 7.8869980996682187 | 2.4794188861985473 |
| 612 | 7.9080548121335461 | 2.4854368932038833 |
| 613 | 7.9291626952748553 | 2.4914841849148419 |
| 614 | 7.9503219984015292 | 2.4975609756097561 |
| 615 | 7.9715329726494035 | 2.5036674816625917 |
| 616 | 7.9927958709986404 | 2.5098039215686274 |
| 617 | 8.0141109482918385 | 2.5159705159705159 |
| 618 | 8.0354784612523567 | 2.5221674876847291 |
| 619 | 8.0568986685028676 | 2.528395061728395 |
| 620 | 8.0783718305841408 | 2.5346534653465347 |
| 621 | 8.0998982099740502 | 2.5409429280397022 |
| 622 | 8.1214780711068375 | 2.5472636815920398 |
| 623 | 8.1431116803925931 | 2.5536159600997506 |
| 624 | 8.1647993062369917 | 2.56 |
| 625 | 8.1865412190612741 | 2.5664160401002505 |
| 626 | 8.2083376913224821 | 2.5728643216080402 |
| 627 | 8.2301889975339364 | 2.579345088161209 |
| 628 | 8.2520954142859928 | 2.5858585858585861 |
| 629 | 8.2740572202670357 | 2.5924050632911393 |
| 630 | 8.2960746962847569 | 2.5989847715736039 |
| 631 | 8.3181481252877063 | 2.6055979643765905 |
| 632 | 8.3402777923870932 | 2.6122448979591835 |
| 633 | 8.3624639848789037 | 2.6189258312020463 |
| 634 | 8.3847069922662563 | 2.6256410256410256 |
| 635 | 8.4070071062820837 | 2.6323907455012852 |
| 636 | 8.4293646209120947 | 2.6391752577319587 |
| 637 | 8.451779832418012 | 2.6459948320413438 |
| 638 | 8.474253039361141 | 2.6528497409326426 |
| 639 | 8.4967845426262265 | 2.6597402597402597 |
| 640 | 8.5193746454456214 | 2.6666666666666665 |
| 641 | 8.5420236534237848 | 2.6736292428198434 |
| 642 | 8.5647318745620655 | 2.6806282722513091 |
| 643 | 8.587499619283852 | 2.6876640419947506 |
| 644 | 8.610327200460036 | 2.6947368421052631 |
| 645 | 8.6332149334347914 | 2.7018469656992083 |
| 646 | 8.6561631360517328 | 2.7089947089947088 |
| 647 | 8.6791721286803813 | 2.716180371352785 |
| 648 | 8.7022422342430179 | 2.7234042553191489 |
| 649 | 8.7253737782418614 | 2.7306666666666666 |
| 650 | 8.7485670887866345 | 2.7379679144385025 |
| 651 | 8.7718224966224874 | 2.7453083109919572 |
| 652 | 8.7951403351582886 | 2.752688172043011 |
| 653 | 8.818520940495322 | 2.7601078167115904 |
| 654 | 8.8419646514563404 | 2.7675675675675677 |
| 655 | 8.8654718096150322 | 2.7750677506775068 |
| 656 | 8.8890427593258856 | 2.7826086956521738 |
| 657 | 8.9126778477544519 | 2.7901907356948228 |
| 658 | 8.9363774249080254 | 2.7978142076502732 |
| 659 | 8.9601418436667437 | 2.8054794520547945 |
| 660 | 8.9839714598151197 | 2.8131868131868134 |
| 661 | 9.0078666320739877 | 2.8209366391184574 |
| 662 | 9.031827722132924 | 2.8287292817679557 |
| 663 | 9.0558550946830803 | 2.8365650969529086 |
| 664 | 9.0799491174504947 | 2.8444444444444446 |
| 665 | 9.1041101612298565 | 2.8523676880222841 |
| 666 | 9.1283385999187523 | 2.8603351955307263 |
| 667 | 9.1526348105523745 | 2.8683473389355743 |
| 668 | 9.1769991733387357 | 2.8764044943820224 |
| 669 | 9.2014320716943576 | 2.8845070422535213 |
| 670 | 9.2259338922804819 | 2.8926553672316384 |
| 671 | 9.2505050250397876 | 2.9008498583569406 |
| 672 | 9.2751458632336199 | 2.9090909090909092 |
| 673 | 9.2998568034797575 | 2.9173789173789175 |
| 674 | 9.3246382457907266 | 2.9257142857142857 |
| 675 | 9.3494905936126411 | 2.9340974212034383 |
| 676 | 9.3744142538646198 | 2.9425287356321839 |
| 677 | 9.3994096369787634 | 2.951008645533141 |
| 678 | 9.4244771569407053 | 2.9595375722543351 |
| 679 | 9.4496172313307571 | 2.9681159420289855 |
| 680 | 9.4748302813656373 | 2.9767441860465116 |
| 681 | 9.5001167319408282 | 2.9854227405247813 |
| 682 | 9.5254770116735372 | 2.9941520467836256 |
| 683 | 9.5509115529462854 | 3.0029325513196481 |
| 684 | 9.5764207919511364 | 3.0117647058823529 |
| 685 | 9.6020051687345962 | 3.0206489675516224 |
| 686 | 9.6276651272431444 | 3.029585798816568 |
| 687 | 9.6534011153694657 | 3.0385756676557865 |
| 688 | 9.6792135849993581 | 3.0476190476190474 |
| 689 | 9.7051029920593344 | 3.0567164179104478 |
| 690 | 9.7310697965649489 | 3.0658682634730541 |
| 691 | 9.7571144626698416 | 3.075075075075075 |
| 692 | 9.7832374587155133 | 3.0843373493975905 |
| 693 | 9.8094392572818645 | 3.0936555891238671 |
| 694 | 9.8357203352384897 | 3.103030303030303 |
| 695 | 9.8620811737967529 | 3.1124620060790273 |
| 696 | 9.8885222585626575 | 3.1219512195121952 |
| 697 | 9.915044079590519 | 3.1314984709480123 |
| 698 | 9.9416471314374597 | 3.1411042944785277 |
| 699 | 9.9683319132187513 | 3.1507692307692308 |
| 700 | 9.995098928663996 | 3.1604938271604937 |
| 701 | 10.021948686174182 | 3.170278637770898 |
| 702 | 10.048881698879622 | 3.1801242236024843 |
| 703 | 10.075898484698797 | 3.190031152647975 |
| 704 | 10.102999566398122 | 3.2 |
| 705 | 10.130185471652615 | 3.2100313479623823 |
| 706 | 10.157456733107587 | 3.2201257861635222 |
| 707 | 10.184813888441209 | 3.2302839116719242 |
| 708 | 10.212257480428162 | 3.240506329113924 |
| 709 | 10.23978805700423 | 3.2507936507936508 |
| 710 | 10.267406171331942 | 3.2611464968152868 |
| 711 | 10.295112381867268 | 3.2715654952076676 |
| 712 | 10.322907252427383 | 3.2820512820512819 |
| 713 | 10.35079135225949 | 3.292604501607717 |
| 714 | 10.378765256110785 | 3.3032258064516129 |
| 715 | 10.406829544299548 | 3.3139158576051782 |
| 716 | 10.434984802787355 | 3.3246753246753249 |
| 717 | 10.46323162325251 | 3.3355048859934855 |
| 718 | 10.491570603164639 | 3.34640522875817 |
| 719 | 10.520002345860522 | 3.3573770491803279 |
| 720 | 10.548527460621164 | 3.3684210526315788 |
| 721 | 10.577146562750139 | 3.3795379537953796 |
| 722 | 10.605860273653228 | 3.3907284768211921 |
| 723 | 10.634669220919372 | 3.4019933554817277 |
| 724 | 10.66357403840299 | 3.4133333333333336 |
| 725 | 10.692575366307647 | 3.4247491638795986 |
| 726 | 10.721673851271134 | 3.436241610738255 |
| 727 | 10.750870146451991 | 3.4478114478114477 |
| 728 | 10.780164911617467 | 3.4594594594594597 |
| 729 | 10.809558813232979 | 3.471186440677966 |
| 730 | 10.839052524553093 | 3.4829931972789114 |
| 731 | 10.868646725714051 | 3.4948805460750854 |
| 732 | 10.898342103827874 | 3.506849315068493 |
| 733 | 10.928139353078093 | 3.5189003436426116 |
| 734 | 10.958039174817118 | 3.5310344827586206 |
| 735 | 10.988042277665283 | 3.5432525951557095 |
| 736 | 11.018149377611621 | 3.5555555555555554 |
| 737 | 11.048361198116393 | 3.5679442508710801 |
| 738 | 11.07867847021538 | 3.5804195804195804 |
| 739 | 11.109101932626036 | 3.5929824561403509 |
| 740 | 11.139632331855484 | 3.6056338028169015 |
| 741 | 11.170270422310434 | 3.6183745583038869 |
| 742 | 11.201016966409016 | 3.6312056737588652 |
| 743 | 11.23187273469464 | 3.6441281138790034 |
| 744 | 11.262838505951855 | 3.657142857142857 |
| 745 | 11.293915067324287 | 3.6702508960573477 |
| 746 | 11.325103214434712 | 3.6834532374100721 |
| 747 | 11.356403751507269 | 3.6967509025270759 |
| 748 | 11.387817491491885 | 3.7101449275362319 |
| 749 | 11.419345256190987 | 3.7236363636363636 |
| 750 | 11.450987876388478 | 3.7372262773722627 |
| 751 | 11.48274619198112 | 3.7509157509157509 |
| 752 | 11.514621052112265 | 3.7647058823529411 |
| 753 | 11.546613315308125 | 3.7785977859778597 |
| 754 | 11.578723849616493 | 3.7925925925925927 |
| 755 | 11.610953532748079 | 3.8066914498141262 |
| 756 | 11.643303252220463 | 3.8208955223880596 |
| 757 | 11.675773905504734 | 3.8352059925093633 |
| 758 | 11.708366400174899 | 3.8496240601503757 |
| 759 | 11.741081654060082 | 3.8641509433962264 |
| 760 | 11.773920595399618 | 3.8787878787878789 |
| 761 | 11.806884163001081 | 3.8935361216730038 |
| 762 | 11.83997330640133 | 3.9083969465648853 |
| 763 | 11.873188986030618 | 3.9233716475095783 |
| 764 | 11.90653217337988 | 3.9384615384615387 |
| 765 | 11.940003851171204 | 3.9536679536679538 |
| 766 | 11.973605013531635 | 3.9689922480620154 |
| 767 | 12.007336666170348 | 3.9844357976653697 |
| 768 | 12.041199826559248 | 4 |
| 769 | 12.075195524117134 | 4.0156862745098039 |
| 770 | 12.109324800397479 | 4.0314960629921259 |
| 771 | 12.14358870927988 | 4.0474308300395254 |
| 772 | 12.177988317165356 | 4.0634920634920633 |
| 773 | 12.212524703175475 | 4.0796812749003983 |
| 774 | 12.247198959355487 | 4.0960000000000001 |
| 775 | 12.28201219088151 | 4.1124497991967868 |
| 776 | 12.316965516271914 | 4.129032258064516 |
| 777 | 12.352060067602924 | 4.1457489878542511 |
| 778 | 12.387296990728657 | 4.1626016260162606 |
| 779 | 12.42267744550559 | 4.1795918367346943 |
| 780 | 12.458202606021651 | 4.1967213114754101 |
| 781 | 12.493873660829994 | 4.2139917695473255 |
| 782 | 12.529691813187613 | 4.2314049586776861 |
| 783 | 12.56565828129887 | 4.2489626556016598 |
| 784 | 12.60177429856412 | 4.2666666666666666 |
| 785 | 12.638041113833484 | 4.2845188284518825 |
| 786 | 12.674459991666001 | 4.3025210084033612 |
| 787 | 12.71103221259416 | 4.3206751054852317 |
| 788 | 12.747759073394107 | 4.3389830508474576 |
| 789 | 12.784641887361515 | 4.3574468085106384 |
| 790 | 12.821681984593383 | 4.3760683760683765 |
| 791 | 12.858880712275859 | 4.3948497854077253 |
| 792 | 12.896239434978245 | 4.4137931034482758 |
| 793 | 12.933759534953353 | 4.4329004329004329 |
| 794 | 12.971442412444381 | 4.4521739130434783 |
| 795 | 13.00928948599848 | 4.4716157205240172 |
| 796 | 13.047302192787162 | 4.4912280701754383 |
| 797 | 13.085481988933784 | 4.5110132158590313 |
| 798 | 13.12383034984822 | 4.5309734513274336 |
| 799 | 13.16234877056899 | 4.5511111111111111 |
| 800 | 13.201038766112983 | 4.5714285714285712 |
| 801 | 13.239901871833027 | 4.5919282511210762 |
| 802 | 13.278939643783467 | 4.6126126126126126 |
| 803 | 13.318153659094026 | 4.633484162895928 |
| 804 | 13.357545516352115 | 4.6545454545454543 |
| 805 | 13.397116835993872 | 4.6757990867579906 |
| 806 | 13.436869260704142 | 4.6972477064220186 |
| 807 | 13.476804455825649 | 4.7188940092165899 |
| 808 | 13.516924109777621 | 4.7407407407407405 |
| 809 | 13.557229934484132 | 4.7627906976744185 |
| 810 | 13.597723665812422 | 4.7850467289719623 |
| 811 | 13.638407064021486 | 4.807511737089202 |
| 812 | 13.67928191422121 | 4.8301886792452828 |
| 813 | 13.720350026842388 | 4.8530805687203795 |
| 814 | 13.761613238117853 | 4.8761904761904766 |
| 815 | 13.803073410575159 | 4.8995215311004783 |
| 816 | 13.84473243354101 | 4.9230769230769234 |
| 817 | 13.886592223657884 | 4.9468599033816423 |
| 818 | 13.928654725413169 | 4.9708737864077666 |
| 819 | 13.970921911681152 | 4.9951219512195122 |
| 820 | 14.013395784278265 | 5.0196078431372548 |
| 821 | 14.056078374531982 | 5.0443349753694582 |
| 822 | 14.098971743863764 | 5.0693069306930694 |
| 823 | 14.142077984386461 | 5.0945273631840795 |
| 824 | 14.185399219516615 | 5.12 |
| 825 | 14.228937604602105 | 5.1457286432160805 |
| 826 | 14.272695327565616 | 5.1717171717171722 |
| 827 | 14.31667460956438 | 5.1979695431472077 |
| 828 | 14.360877705666717 | 5.2244897959183669 |
| 829 | 14.405306905545878 | 5.2512820512820513 |
| 830 | 14.449964534191718 | 5.2783505154639174 |
| 831 | 14.494852952640764 | 5.3056994818652852 |
| 832 | 14.539974558725246 | 5.333333333333333 |
| 833 | 14.585331787841689 | 5.3612565445026181 |
| 834 | 14.630927113739659 | 5.3894736842105262 |
| 835 | 14.676763049331356 | 5.4179894179894177 |
| 836 | 14.722842147522641 | 5.4468085106382977 |
| 837 | 14.76916700206626 | 5.475935828877005 |
| 838 | 14.815740248437914 | 5.5053763440860219 |
| 839 | 14.862564564735962 | 5.5351351351351354 |
| 840 | 14.909642672605511 | 5.5652173913043477 |
| 841 | 14.956977338187649 | 5.5956284153005464 |
| 842 | 15.004571373094745 | 5.6263736263736268 |
| 843 | 15.052427635412549 | 5.6574585635359114 |
| 844 | 15.100549030730118 | 5.6888888888888891 |
| 845 | 15.148938513198376 | 5.7206703910614527 |
| 846 | 15.197599086618359 | 5.7528089887640448 |
| 847 | 15.246533805560107 | 5.7853107344632768 |
| 848 | 15.295745776513243 | 5.8181818181818183 |
| 849 | 15.345238159070352 | 5.8514285714285714 |
| 850 | 15.395014167144245 | 5.8850574712643677 |
| 851 | 15.44507707022033 | 5.9190751445086702 |
| 852 | 15.495430194645261 | 5.9534883720930232 |
| 853 | 15.546076924953162 | 5.9883040935672511 |
| 854 | 15.59702070523076 | 6.0235294117647058 |
| 855 | 15.648265040522769 | 6.059171597633136 |
| 856 | 15.699813498278981 | 6.0952380952380949 |
| 857 | 15.751669709844574 | 6.1317365269461082 |
| 858 | 15.803837371995137 | 6.168674698795181 |
| 859 | 15.856320248518115 | 6.2060606060606061 |
| 860 | 15.909122171842283 | 6.2439024390243905 |
| 861 | 15.962247044717085 | 6.2822085889570554 |
| 862 | 16.015698841943621 | 6.3209876543209873 |
| 863 | 16.069481612159244 | 6.3602484472049685 |
| 864 | 16.123599479677743 | 6.4 |
| 865 | 16.178056646387208 | 6.4402515723270444 |
| 866 | 16.232857393707786 | 6.481012658227848 |
| 867 | 16.288006084611563 | 6.5222929936305736 |
| 868 | 16.343507165707006 | 6.5641025641025639 |
| 869 | 16.399365169390411 | 6.6064516129032258 |
| 870 | 16.455584716066976 | 6.6493506493506498 |
| 871 | 16.512170516444261 | 6.6928104575163401 |
| 872 | 16.569127373900788 | 6.7368421052631575 |
| 873 | 16.626460186932849 | 6.7814569536423841 |
| 874 | 16.684173951682617 | 6.8266666666666671 |
| 875 | 16.74227376455076 | 6.8724832214765099 |
| 876 | 16.800764824897094 | 6.9189189189189193 |
| 877 | 16.859652437832718 | 6.9659863945578229 |
| 878 | 16.918942017107497 | 7.0136986301369859 |
| 879 | 16.978639088096742 | 7.0620689655172413 |
| 880 | 17.038749290891246 | 7.1111111111111107 |
| 881 | 17.099278383495001 | 7.1608391608391608 |
| 882 | 17.160232245135109 | 7.211267605633803 |
| 883 | 17.221616879688643 | 7.2624113475177303 |
| 884 | 17.28343841923148 | 7.3142857142857141 |
| 885 | 17.345703127714337 | 7.3669064748201443 |
| 886 | 17.408417404771509 | 7.4202898550724639 |
| 887 | 17.471587789668103 | 7.4744525547445253 |
| 888 | 17.53522096539189 | 7.5294117647058822 |
| 889 | 17.599323762896116 | 7.5851851851851855 |
| 890 | 17.663903165500084 | 7.6417910447761193 |
| 891 | 17.728966313454521 | 7.6992481203007515 |
| 892 | 17.794520508679241 | 7.7575757575757578 |
| 893 | 17.860573219680951 | 7.8167938931297707 |
| 894 | 17.927132086659505 | 7.8769230769230774 |
| 895 | 17.99420492681126 | 7.9379844961240309 |
| 896 | 18.061799739838872 | 8 |
| 897 | 18.129924713677102 | 8.0629921259842519 |
| 898 | 18.19858823044498 | 8.1269841269841265 |
| 899 | 18.267798872635112 | 8.1920000000000002 |
| 900 | 18.337565429551535 | 8.258064516129032 |
| 901 | 18.407896904008282 | 8.3252032520325212 |
| 902 | 18.478802519301276 | 8.3934426229508201 |
| 903 | 18.55029172646724 | 8.4628099173553721 |
| 904 | 18.622374211843741 | 8.5333333333333332 |
| 905 | 18.695059904945623 | 8.6050420168067223 |
| 906 | 18.768358986673732 | 8.6779661016949152 |
| 907 | 18.842281897873008 | 8.752136752136753 |
| 908 | 18.91683934825787 | 8.8275862068965516 |
| 909 | 18.992042325724007 | 8.9043478260869566 |
| 910 | 19.067902106066789 | 8.9824561403508767 |
| 911 | 19.144430263127845 | 9.0619469026548671 |
| 912 | 19.221638679392605 | 9.1428571428571423 |
| 913 | 19.299539557063092 | 9.2252252252252251 |
| 914 | 19.378145429631736 | 9.3090909090909086 |
| 915 | 19.457469173983768 | 9.3944954128440372 |
| 916 | 19.537524023057244 | 9.481481481481481 |
| 917 | 19.618323579092046 | 9.5700934579439245 |
| 918 | 19.699881827500832 | 9.6603773584905657 |
| 919 | 19.782213151397478 | 9.7523809523809533 |
| 920 | 19.865332346820633 | 9.8461538461538467 |
| 921 | 19.949254638692796 | 9.9417475728155331 |
| 922 | 20.033995697557888 | 10.03921568627451 |
| 923 | 20.119571657143389 | 10.138613861386139 |
| 924 | 20.205999132796236 | 10.24 |
| 925 | 20.293295240845239 | 10.343434343434344 |
| 926 | 20.381477618946342 | 10.448979591836734 |
| 927 | 20.470564447471343 | 10.556701030927835 |
| 928 | 20.56057447200487 | 10.666666666666666 |
| 929 | 20.651527027019284 | 10.778947368421052 |
| 930 | 20.743442060802266 | 10.893617021276595 |
| 931 | 20.836340161717537 | 11.010752688172044 |
| 932 | 20.930242585885136 | 11.130434782608695 |
| 933 | 21.02517128637437 | 11.252747252747254 |
| 934 | 21.121148944009743 | 11.377777777777778 |
| 935 | 21.218198999897982 | 11.50561797752809 |
| 936 | 21.316345689792868 | 11.636363636363637 |
| 937 | 21.415614080423868 | 11.770114942528735 |
| 938 | 21.516030107924884 | 11.906976744186046 |
| 939 | 21.617620618510387 | 12.047058823529412 |
| 940 | 21.720413411558606 | 12.19047619047619 |
| 941 | 21.824437285274762 | 12.337349397590362 |
| 942 | 21.929722085121909 | 12.487804878048781 |
| 943 | 22.036298755223243 | 12.641975308641975 |
| 944 | 22.144199392957368 | 12.8 |
| 945 | 22.253457306987411 | 12.962025316455696 |
| 946 | 22.364107078986631 | 13.128205128205128 |
| 947 | 22.476184629346601 | 13.2987012987013 |
| 948 | 22.589727287180409 | 13.473684210526315 |
| 949 | 22.704773864962242 | 13.653333333333334 |
| 950 | 22.821364738176719 | 13.837837837837839 |
| 951 | 22.939541930387119 | 14.027397260273972 |
| 952 | 23.059349204170871 | 14.222222222222221 |
| 953 | 23.180832158414731 | 14.422535211267606 |
| 954 | 23.304038332511105 | 14.628571428571428 |
| 955 | 23.429017318051134 | 14.840579710144928 |
| 956 | 23.555820878671515 | 15.058823529411764 |
| 957 | 23.684503078779709 | 15.283582089552239 |
| 958 | 23.815120421958866 | 15.515151515151516 |
| 959 | 23.94773199993913 | 15.753846153846155 |
| 960 | 24.082399653118497 | 16 |
| 961 | 24.219188143724605 | 16.253968253968253 |
| 962 | 24.35816534283116 | 16.516129032258064 |
| 963 | 24.499402432580901 | 16.78688524590164 |
| 964 | 24.642974125123366 | 17.066666666666666 |
| 965 | 24.788958899953357 | 17.35593220338983 |
| 966 | 24.937439261537495 | 17.655172413793103 |
| 967 | 25.088502019346414 | 17.964912280701753 |
| 968 | 25.24223859267223 | 18.285714285714285 |
| 969 | 25.398745342911361 | 18.618181818181817 |
| 970 | 25.55812393633687 | 18.962962962962962 |
| 971 | 25.720481740780457 | 19.320754716981131 |
| 972 | 25.885932260100258 | 19.692307692307693 |
| 973 | 26.054595610837513 | 20.078431372549019 |
| 974 | 26.226599046075862 | 20.48 |
| 975 | 26.402077532225967 | 20.897959183673468 |
| 976 | 26.581174385284495 | 21.333333333333332 |
| 977 | 26.764041974081891 | 21.787234042553191 |
| 978 | 26.950842499164757 | 22.260869565217391 |
| 979 | 27.141748857289368 | 22.755555555555556 |
| 980 | 27.33694560307249 | 23.272727272727273 |
| 981 | 27.536630021204509 | 23.813953488372093 |
| 982 | 27.741013324838232 | 24.38095238095238 |
| 983 | 27.950321998401527 | 24.975609756097562 |
| 984 | 28.164799306236993 | 25.6 |
| 985 | 28.384706992266256 | 26.256410256410255 |
| 986 | 28.610327200460034 | 26.94736842105263 |
| 987 | 28.841964651456337 | 27.675675675675677 |
| 988 | 29.079949117450493 | 28.444444444444443 |
| 989 | 29.324638245790723 | 29.257142857142856 |
| 990 | 29.576420791951136 | 30.117647058823529 |
| 991 | 29.835720335238491 | 31.030303030303031 |
| 992 | 30.102999566398122 | 32 |
| 993 | 30.378765256110785 | 33.032258064516128 |
| 994 | 30.663574038402992 | 34.133333333333333 |
| 995 | 30.958039174817117 | 35.310344827586206 |
| 996 | 31.262838505951855 | 36.571428571428569 |
| 997 | 31.578723849616491 | 37.925925925925924 |
| 998 | 31.906532173379883 | 39.384615384615387 |
| 999 | 32.247198959355487 | 40.96 |
| 1000 | 32.601774298564116 | 42.666666666666664 |
| 1001 | 32.971442412444382 | 44.521739130434781 |
| 1002 | 33.357545516352111 | 46.545454545454547 |
| 1003 | 33.761613238117853 | 48.761904761904759 |
| 1004 | 34.185399219516619 | 51.2 |
| 1005 | 34.630927113739659 | 53.89473684210526 |
| 1006 | 35.100549030730114 | 56.888888888888886 |
| 1007 | 35.597020705230761 | 60.235294117647058 |
| 1008 | 36.123599479677743 | 64 |

## 工作表 6: <reference>GlobalTiming

|   | bit rate / lane<br>(=Rate) | 312.5 [Mbps/lane] <= Rate < 332 [Mbps/lane] | 332 [Mbps/lane] <= Rate < 404 [Mbps/lane] | 404 [Mbps/lane] <= Rate < 464 [Mbps/lane] | 464 [Mbps/lane] <= Rate < 532 [Mbps/lane] | 532 [Mbps/lane] <= Rate < 600 [Mbps/lane] | 600 [Mbps/lane] <= Rate < 732 [Mbps/lane] | 732 [Mbps/lane] <= Rate < 864 [Mbps/lane] | 864 [Mbps/lane] <= Rate < 1000 [Mbps/lane] | 1000 [Mbps/lane] <= Rate < 1132 [Mbps/lane] | 1132 [Mbps/lane] <= Rate < 1264 [Mbps/lane] | 1264 [Mbps/lane] <= Rate < 1400 [Mbps/lane] | 1400 [Mbps/lane] <= Rate < 1532 [Mbps/lane] | 1532 [Mbps/lane] <= Rate < 1664 [Mbps/lane] | 1664 [Mbps/lane] <= Rate < 1800 [Mbps/lane] | 1800 [Mbps/lane] <= Rate < 1932 [Mbps/lane] | 1932 [Mbps/lane] <= Rate < 2064 [Mbps/lane] | 2064 [Mbps/lane] <= Rate < 2200 [Mbps/lane] | 2200 [Mbps/lane] <= Rate < 2332 [Mbps/lane] | 2332 [Mbps/lane] <= Rate < 2464 [Mbps/lane] | 2464 [Mbps/lane] <= Rate <= 2500 [Mbps/lane] |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |   |
|   | Table No | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 |
| TCLK_POST_EX | 0x080A, 0x080B | 79 | 87 | 87 | 95 | 103 | 111 | 119 | 127 | 135 | 151 | 159 | 167 | 175 | 183 | 199 | 207 | 215 | 223 | 239 | 247 |
| THS_PREPARE_EX | 0x080C, 0x080D | 23 | 31 | 31 | 39 | 47 | 47 | 55 | 63 | 71 | 79 | 87 | 95 | 103 | 111 | 119 | 127 | 135 | 143 | 151 | 159 |
| THS_ZERO_MIN_EX | 0x080E, 0x080F | 47 | 55 | 63 | 63 | 63 | 87 | 103 | 119 | 135 | 151 | 159 | 175 | 191 | 207 | 223 | 239 | 247 | 263 | 279 | 295 |
| THS_TRAIL_EX | 0x0810, 0x0811 | 23 | 31 | 31 | 39 | 39 | 47 | 55 | 63 | 71 | 79 | 87 | 95 | 103 | 111 | 119 | 127 | 135 | 143 | 151 | 159 |
| TCLK_TRAIL_MIN_EX | 0x0812, 0x0813 | 23 | 23 | 31 | 31 | 39 | 47 | 55 | 63 | 71 | 79 | 87 | 95 | 103 | 111 | 119 | 127 | 135 | 143 | 151 | 159 |
| TCLK_PREPARE_EX | 0x0814, 0x0815 | 23 | 23 | 31 | 39 | 47 | 47 | 55 | 63 | 71 | 79 | 87 | 95 | 103 | 111 | 119 | 127 | 135 | 143 | 151 | 159 |
| TCLK_ZERO_EX | 0x0816, 0x0817 | 87 | 111 | 119 | 135 | 151 | 191 | 231 | 263 | 295 | 335 | 367 | 407 | 439 | 479 | 511 | 543 | 583 | 615 | 655 | 687 |
| TLPX_EX | 0x0818, 0x0819 | 23 | 23 | 23 | 31 | 31 | 39 | 47 | 55 | 63 | 63 | 71 | 79 | 87 | 95 | 103 | 103 | 111 | 119 | 127 | 135 |
| THS_EXIT_EX | 0x0824, 0x0825 | 39 | 47 | 47 | 55 | 63 | 79 | 87 | 103 | 119 | 127 | 143 | 159 | 167 | 183 | 199 | 207 | 223 | 239 | 247 | 263 |
| TCLK_PRE_EX | 0x0826, 0x0827 | 15 | 15 | 15 | 15 | 15 | 15 | 15 | 15 | 15 | 15 | 15 | 15 | 15 | 15 | 15 | 15 | 15 | 15 | 15 | 15 |
