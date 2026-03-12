# SceneKit 物理系统详解

## 目录
1. [概述](#概述)
2. [核心架构](#核心架构)
3. [物理体（SCNPhysicsBody）](#物理体scnphysicsbody)
4. [物理形状（SCNPhysicsShape）](#物理形状scnphysicsshape)
5. [物理世界（SCNPhysicsWorld）](#物理世界scnphysicsworld)
6. [碰撞检测机制](#碰撞检测机制)
7. [力和约束](#力和约束)
8. [实际应用示例](#实际应用示例)
9. [性能优化](#性能优化)
10. [常见问题与最佳实践](#常见问题与最佳实践)

---

## 概述

SceneKit的物理系统是一个**内置的3D物理引擎**，基于Bullet Physics。它提供了完整的物理模拟功能，包括：

- ✅ **碰撞检测**：自动检测物体之间的碰撞
- ✅ **物理模拟**：重力、速度、加速度等物理效果
- ✅ **碰撞响应**：反弹、摩擦、阻尼等
- ✅ **力和约束**：施加力、力矩、关节约束等
- ✅ **性能优化**：针对移动设备优化

### 核心优势

1. **集成度高**：与SceneKit无缝集成，无需额外库
2. **性能优秀**：针对iOS/macOS优化，性能出色
3. **易于使用**：API简洁，上手快
4. **功能完整**：支持大部分常见的物理模拟需求

---

## 核心架构

```
SCNScene (场景)
    └── SCNPhysicsWorld (物理世界)
            ├── gravity (重力)
            ├── timeStep (时间步长)
            └── contactDelegate (碰撞代理)

SCNNode (节点)
    └── physicsBody (物理体)
            ├── type (类型)
            ├── shape (形状)
            ├── mass (质量)
            ├── velocity (速度)
            ├── angularVelocity (角速度)
            └── ... (其他属性)

SCNPhysicsShape (物理形状)
    ├── geometry (几何体)
    └── options (选项)
```

---

## 物理体（SCNPhysicsBody）

`SCNPhysicsBody`是物理系统的核心，它定义了节点如何参与物理模拟。

### 创建物理体

```objective-c
// 方法1：从几何体创建
SCNPhysicsShape *shape = [SCNPhysicsShape shapeWithGeometry:geometry options:nil];
SCNPhysicsBody *body = [SCNPhysicsBody bodyWithType:SCNPhysicsBodyTypeDynamic shape:shape];

// 方法2：从多个形状创建（复合形状）
NSArray<SCNPhysicsShape *> *shapes = @[shape1, shape2];
SCNPhysicsShape *compoundShape = [SCNPhysicsShape shapeWithShapes:shapes 
                                                          transforms:transforms];
SCNPhysicsBody *body = [SCNPhysicsBody bodyWithType:SCNPhysicsBodyTypeDynamic 
                                               shape:compoundShape];

// 方法3：从节点树创建
SCNPhysicsShape *shape = [SCNPhysicsShape shapeWithNode:node options:nil];
```

### 物理体类型（SCNPhysicsBodyType）

#### 1. SCNPhysicsBodyTypeStatic（静态）

**特点**：
- ❌ 不会移动
- ❌ 不受力影响
- ✅ 可以与其他物体碰撞
- ✅ 性能最好

**适用场景**：
- 地面、墙壁、建筑物等固定物体
- 障碍物、平台等

**示例**：
```objective-c
SCNPhysicsBody *staticBody = [SCNPhysicsBody bodyWithType:SCNPhysicsBodyTypeStatic 
                                                     shape:shape];
// 静态物体不需要设置质量
node.physicsBody = staticBody;
```

#### 2. SCNPhysicsBodyTypeDynamic（动态）

**特点**：
- ✅ 会移动
- ✅ 受力和重力影响
- ✅ 可以与其他物体碰撞
- ⚠️ 性能消耗较大

**适用场景**：
- 球体、角色、可移动物体
- 需要物理效果的对象

**示例**：
```objective-c
SCNPhysicsBody *dynamicBody = [SCNPhysicsBody bodyWithType:SCNPhysicsBodyTypeDynamic 
                                                      shape:shape];
dynamicBody.mass = 1.0;  // 必须设置质量
dynamicBody.velocity = SCNVector3Make(0, -5, 0);  // 初始速度
node.physicsBody = dynamicBody;
```

#### 3. SCNPhysicsBodyTypeKinematic（运动学）

**特点**：
- ✅ 通过代码控制移动（不受物理力影响）
- ✅ 可以推动其他物体
- ✅ 可以与其他物体碰撞
- ⚠️ 性能介于静态和动态之间

**适用场景**：
- 玩家控制的角色
- 移动平台
- 需要精确控制的物体

**示例**：
```objective-c
SCNPhysicsBody *kinematicBody = [SCNPhysicsBody bodyWithType:SCNPhysicsBodyTypeKinematic 
                                                        shape:shape];
node.physicsBody = kinematicBody;

// 通过代码控制移动
- (void)updatePosition {
    node.position = SCNVector3Make(x, y, z);
    // 物理引擎会自动处理与其他物体的碰撞
}
```

### 物理属性详解

#### 基础属性

```objective-c
// 质量（仅对Dynamic类型有效）
physicsBody.mass = 1.0;  // 单位：千克

// 速度（m/s）
physicsBody.velocity = SCNVector3Make(0, -5, 0);  // 向下5m/s

// 角速度（弧度/秒）
physicsBody.angularVelocity = SCNVector3Make(0, 1, 0);  // 绕Y轴旋转

// 阻尼（0-1，值越大运动衰减越快）
physicsBody.damping = 0.1;  // 线性阻尼
physicsBody.angularDamping = 0.1;  // 角阻尼
```

#### 碰撞属性

```objective-c
// 弹性系数（0-1，1表示完全弹性碰撞）
physicsBody.restitution = 0.5;  // 50%弹性

// 摩擦系数（0-1，1表示完全摩擦）
physicsBody.friction = 0.8;  // 80%摩擦

// 滚动摩擦（用于球体等圆形物体）
physicsBody.rollingFriction = 0.1;
```

#### 碰撞类别（Bit Masks）

SceneKit使用位掩码（Bit Masks）来管理碰撞类别：

```objective-c
// 定义碰撞类别
static const NSInteger CategoryPlayer = 1 << 0;      // 0001
static const NSInteger CategoryEnemy = 1 << 1;      // 0010
static const NSInteger CategoryGround = 1 << 2;     // 0100
static const NSInteger CategoryWall = 1 << 3;       // 1000

// 设置类别
physicsBody.categoryBitMask = CategoryPlayer;  // 当前物体的类别

// 设置与哪些类别碰撞
physicsBody.collisionBitMask = CategoryGround | CategoryWall;  // 只与地面和墙壁碰撞

// 设置与哪些类别触发接触事件（用于回调）
physicsBody.contactTestBitMask = CategoryEnemy | CategoryGround;  // 与敌人和地面接触时触发回调
```

**位掩码逻辑**：
- `categoryBitMask`：定义物体属于哪个类别
- `collisionBitMask`：定义与哪些类别发生物理碰撞
- `contactTestBitMask`：定义与哪些类别触发接触回调（即使不发生物理碰撞）

#### 其他属性

```objective-c
// 是否受重力影响
physicsBody.affectedByGravity = YES;

// 是否允许旋转
physicsBody.allowsResting = YES;  // 允许物体进入静止状态

// 锁定轴（防止在某个轴上移动/旋转）
physicsBody.lockRotation = NO;  // 是否锁定旋转
// 注意：SceneKit没有直接的lockPosition属性，需要通过约束实现

// 连续碰撞检测（防止快速移动的物体穿过其他物体）
physicsBody.continuousCollisionDetectionThreshold = 1.0;
```

---

## 物理形状（SCNPhysicsShape）

`SCNPhysicsShape`定义了物理体的碰撞形状。**重要**：物理形状可以与视觉几何体不同！

### 创建物理形状

```objective-c
// 方法1：从几何体创建
SCNPhysicsShape *shape = [SCNPhysicsShape shapeWithGeometry:geometry options:nil];

// 方法2：从节点创建（包含所有子节点）
SCNPhysicsShape *shape = [SCNPhysicsShape shapeWithNode:node options:nil];

// 方法3：从多个形状创建复合形状
NSArray<SCNPhysicsShape *> *shapes = @[shape1, shape2];
NSArray<NSValue *> *transforms = @[
    [NSValue valueWithSCNMatrix4:SCNMatrix4Identity],
    [NSValue valueWithSCNMatrix4:SCNMatrix4MakeTranslation(1, 0, 0)]
];
SCNPhysicsShape *compoundShape = [SCNPhysicsShape shapeWithShapes:shapes 
                                                          transforms:transforms];
```

### 形状类型（SCNPhysicsShapeType）

#### 1. SCNPhysicsShapeTypeBoundingBox（包围盒）

**特点**：
- ✅ 性能最好
- ❌ 精度最低
- 使用轴对齐包围盒（AABB）

**适用场景**：
- 性能要求高的场景
- 粗略碰撞检测

```objective-c
NSDictionary *options = @{
    SCNPhysicsShapeTypeKey: SCNPhysicsShapeTypeBoundingBox
};
SCNPhysicsShape *shape = [SCNPhysicsShape shapeWithGeometry:geometry options:options];
```

#### 2. SCNPhysicsShapeTypeConvexHull（凸包）

**特点**：
- ✅ 性能良好
- ✅ 精度较高
- ⚠️ 只支持凸形状

**适用场景**：
- 大多数情况下的最佳选择
- 需要较好性能的场景

```objective-c
NSDictionary *options = @{
    SCNPhysicsShapeTypeKey: SCNPhysicsShapeTypeConvexHull
};
SCNPhysicsShape *shape = [SCNPhysicsShape shapeWithGeometry:geometry options:options];
```

#### 3. SCNPhysicsShapeTypeConcavePolyhedron（凹多面体）

**特点**：
- ✅ 精度最高
- ❌ 性能消耗最大
- ✅ 支持凹形状

**适用场景**：
- 复杂网格（如.obj文件）
- 需要精确碰撞检测

```objective-c
NSDictionary *options = @{
    SCNPhysicsShapeTypeKey: SCNPhysicsShapeTypeConcavePolyhedron
};
SCNPhysicsShape *shape = [SCNPhysicsShape shapeWithGeometry:geometry options:options];
```

### 形状选项

```objective-c
NSDictionary *options = @{
    // 形状类型
    SCNPhysicsShapeTypeKey: SCNPhysicsShapeTypeConvexHull,
    
    // 缩放（相对于几何体）
    SCNPhysicsShapeScaleKey: [NSValue valueWithSCNVector3:SCNVector3Make(1.1, 1.1, 1.1)],
    
    // 保持原始形状（不进行优化）
    SCNPhysicsShapeKeepAsCompoundKey: @NO,
    
    // 从文件加载（用于复杂形状）
    // SCNPhysicsShapeFileKey: @"path/to/shape.scn"
};
```

### 性能优化技巧

1. **使用简单形状代替复杂网格**：
```objective-c
// ❌ 不好：使用复杂网格作为物理形状
SCNPhysicsShape *badShape = [SCNPhysicsShape shapeWithGeometry:complexMesh options:nil];

// ✅ 好：使用简单形状
SCNBox *simpleBox = [SCNBox boxWithWidth:1 height:1 length:1 chamferRadius:0];
SCNPhysicsShape *goodShape = [SCNPhysicsShape shapeWithGeometry:simpleBox options:nil];
```

2. **使用缩放增加安全边距**：
```objective-c
// 增加10%的边距，避免视觉穿透
NSDictionary *options = @{
    SCNPhysicsShapeScaleKey: [NSValue valueWithSCNVector3:SCNVector3Make(1.1, 1.1, 1.1)]
};
```

---

## 物理世界（SCNPhysicsWorld）

`SCNPhysicsWorld`管理整个场景的物理模拟。

### 获取物理世界

```objective-c
SCNPhysicsWorld *physicsWorld = scene.physicsWorld;
```

### 配置属性

```objective-c
// 重力（m/s²）
physicsWorld.gravity = SCNVector3Make(0, -9.8, 0);  // 标准重力向下
physicsWorld.gravity = SCNVector3Make(0, 0, 0);      // 无重力

// 时间步长（秒）
physicsWorld.timeStep = 1.0/60.0;  // 60 FPS（默认值）
physicsWorld.timeStep = 1.0/120.0; // 120 FPS（更精确，但更耗性能）

// 速度阈值（低于此速度的物体被视为静止）
physicsWorld.speed = 1.0;  // 默认值

// 碰撞检测代理
physicsWorld.contactDelegate = self;  // 实现SCNPhysicsContactDelegate协议
```

### 物理世界方法

```objective-c
// 更新物理模拟（通常不需要手动调用，SceneKit会自动更新）
[physicsWorld updateAtTime:currentTime];

// 移除所有物理体（清理场景）
// 注意：没有直接的方法，需要遍历节点移除physicsBody

// 射线检测
SCNVector3 origin = SCNVector3Make(0, 10, 0);
SCNVector3 direction = SCNVector3Make(0, -1, 0);
NSArray<SCNPhysicsHitTestResult *> *results = [physicsWorld rayTestWithOrigin:origin 
                                                                      direction:direction 
                                                                      options:nil];
```

---

## 碰撞检测机制

### 碰撞检测流程

```
1. 物理世界每帧更新
   ↓
2. 检测所有物理体之间的碰撞
   ↓
3. 根据collisionBitMask过滤
   ↓
4. 计算碰撞响应（速度、位置调整）
   ↓
5. 如果设置了contactTestBitMask，触发回调
```

### 碰撞回调（SCNPhysicsContactDelegate）

实现`SCNPhysicsContactDelegate`协议来接收碰撞事件：

```objective-c
@interface YourViewController : NSObject <SCNPhysicsContactDelegate>
@end

@implementation YourViewController

// 碰撞开始
- (void)physicsWorld:(SCNPhysicsWorld *)world didBeginContact:(SCNPhysicsContact *)contact {
    SCNNode *nodeA = contact.nodeA;
    SCNNode *nodeB = contact.nodeB;
    
    // 获取碰撞信息
    SCNVector3 contactPoint = contact.contactPoint;      // 碰撞点
    SCNVector3 contactNormal = contact.contactNormal;    // 碰撞法向量
    CGFloat penetrationDistance = contact.penetrationDistance;  // 穿透距离
    
    // 处理碰撞逻辑
    if ([nodeA.name isEqualToString:@"player"] && 
        [nodeB.name isEqualToString:@"enemy"]) {
        NSLog(@"玩家撞到敌人！");
        // 处理伤害、音效等
    }
}

// 碰撞结束
- (void)physicsWorld:(SCNPhysicsWorld *)world didEndContact:(SCNPhysicsContact *)contact {
    SCNNode *nodeA = contact.nodeA;
    SCNNode *nodeB = contact.nodeB;
    
    NSLog(@"碰撞结束：%@ 和 %@", nodeA.name, nodeB.name);
}

// 碰撞更新（持续碰撞时每帧调用）
- (void)physicsWorld:(SCNPhysicsWorld *)world didUpdateContact:(SCNPhysicsContact *)contact {
    // 处理持续碰撞的逻辑
}

@end

// 设置代理
scene.physicsWorld.contactDelegate = self;
```

### 碰撞信息（SCNPhysicsContact）

```objective-c
SCNPhysicsContact *contact = ...;

// 碰撞的两个节点
SCNNode *nodeA = contact.nodeA;
SCNNode *nodeB = contact.nodeB;

// 碰撞点（世界坐标）
SCNVector3 point = contact.contactPoint;

// 碰撞法向量（从nodeA指向nodeB）
SCNVector3 normal = contact.contactNormal;

// 穿透距离（负数表示已穿透）
CGFloat penetration = contact.penetrationDistance;

// 碰撞冲量（碰撞时的力）
SCNVector3 impulse = contact.collisionImpulse;
```

---

## 力和约束

### 施加力

```objective-c
// 施加力（牛顿）
SCNVector3 force = SCNVector3Make(10, 0, 0);  // 向右10N
[physicsBody applyForce:force atPosition:SCNVector3Zero impulse:NO];

// 施加冲量（瞬间力）
SCNVector3 impulse = SCNVector3Make(0, 10, 0);  // 向上10N·s
[physicsBody applyForce:impulse atPosition:SCNVector3Zero impulse:YES];

// 施加力矩（旋转力）
SCNVector3 torque = SCNVector3Make(0, 5, 0);  // 绕Y轴旋转
[physicsBody applyTorque:torque impulse:NO];
```

### 力的类型

```objective-c
// 1. 持续力（每帧都会施加）
- (void)applyContinuousForce {
    SCNVector3 force = SCNVector3Make(0, 10, 0);  // 持续向上推
    [physicsBody applyForce:force impulse:NO];
}

// 2. 瞬间力（只施加一次）
- (void)applyImpulse {
    SCNVector3 impulse = SCNVector3Make(0, 10, 0);  // 瞬间向上推
    [physicsBody applyForce:impulse impulse:YES];
}

// 3. 在特定位置施加力（会产生旋转）
- (void)applyForceAtPosition {
    SCNVector3 force = SCNVector3Make(10, 0, 0);
    SCNVector3 position = SCNVector3Make(0, 1, 0);  // 在物体上方1米处
    [physicsBody applyForce:force atPosition:position impulse:NO];
}
```

### 清除力

```objective-c
// 清除所有力
[physicsBody clearAllForces];

// 清除所有力矩
[physicsBody resetTransform];
```

### 约束（SCNPhysicsConstraint）

约束用于限制物理体的行为：

```objective-c
// 1. 滑动约束（限制在一个轴上移动）
SCNPhysicsSliderJointConstraint *slider = [SCNPhysicsSliderJointConstraint 
    constraintWithBodyA:bodyA axisA:SCNVector3Make(1, 0, 0) anchorA:SCNVector3Zero
                 bodyB:bodyB axisB:SCNVector3Make(1, 0, 0) anchorB:SCNVector3Zero];
slider.minimumLinearLimit = 0;
slider.maximumLinearLimit = 10;
scene.physicsWorld.addBehavior(slider);

// 2. 球窝约束（类似球关节）
SCNPhysicsBallSocketJointConstraint *ballSocket = [SCNPhysicsBallSocketJointConstraint 
    constraintWithBodyA:bodyA anchorA:SCNVector3Zero
                 bodyB:bodyB anchorB:SCNVector3Zero];
scene.physicsWorld.addBehavior(ballSocket);

// 3. 铰链约束（限制绕轴旋转）
SCNPhysicsHingeJointConstraint *hinge = [SCNPhysicsHingeJointConstraint 
    constraintWithBodyA:bodyA axisA:SCNVector3Make(0, 1, 0) anchorA:SCNVector3Zero
                 bodyB:bodyB axisB:SCNVector3Make(0, 1, 0) anchorB:SCNVector3Zero];
hinge.minimumAngle = -M_PI_2;
hinge.maximumAngle = M_PI_2;
scene.physicsWorld.addBehavior(hinge);
```

---

## 实际应用示例

### 示例1：球体掉落并反弹

```objective-c
- (void)setupBouncingBall {
    // 创建场景
    SCNScene *scene = [SCNScene scene];
    
    // 创建地面
    SCNFloor *floor = [SCNFloor floor];
    floor.firstMaterial.diffuse.contents = [UIColor grayColor];
    SCNNode *floorNode = [SCNNode nodeWithGeometry:floor];
    [scene.rootNode addChildNode:floorNode];
    
    // 为地面添加静态物理体
    SCNPhysicsShape *floorShape = [SCNPhysicsShape shapeWithGeometry:floor options:nil];
    SCNPhysicsBody *floorBody = [SCNPhysicsBody bodyWithType:SCNPhysicsBodyTypeStatic 
                                                        shape:floorShape];
    floorNode.physicsBody = floorBody;
    
    // 创建球体
    SCNSphere *sphere = [SCNSphere sphereWithRadius:0.5];
    sphere.firstMaterial.diffuse.contents = [UIColor redColor];
    SCNNode *sphereNode = [SCNNode nodeWithGeometry:sphere];
    sphereNode.position = SCNVector3Make(0, 5, 0);
    [scene.rootNode addChildNode:sphereNode];
    
    // 为球体添加动态物理体
    SCNPhysicsShape *sphereShape = [SCNPhysicsShape shapeWithGeometry:sphere options:nil];
    SCNPhysicsBody *sphereBody = [SCNPhysicsBody bodyWithType:SCNPhysicsBodyTypeDynamic 
                                                        shape:sphereShape];
    sphereBody.mass = 1.0;
    sphereBody.restitution = 0.8;  // 80%弹性，会反弹
    sphereBody.friction = 0.5;
    sphereNode.physicsBody = sphereBody;
    
    // 设置重力
    scene.physicsWorld.gravity = SCNVector3Make(0, -9.8, 0);
}
```

### 示例2：玩家角色移动

```objective-c
- (void)setupPlayer {
    // 创建角色节点
    SCNNode *playerNode = [SCNNode node];
    playerNode.name = @"player";
    
    // 添加视觉模型
    SCNBox *body = [SCNBox boxWithWidth:1 height:2 length:1 chamferRadius:0.1];
    body.firstMaterial.diffuse.contents = [UIColor blueColor];
    playerNode.geometry = body;
    
    // 添加运动学物理体（通过代码控制）
    SCNPhysicsShape *shape = [SCNPhysicsShape shapeWithGeometry:body options:nil];
    SCNPhysicsBody *physicsBody = [SCNPhysicsBody bodyWithType:SCNPhysicsBodyTypeKinematic 
                                                          shape:shape];
    physicsBody.categoryBitMask = CategoryPlayer;
    physicsBody.collisionBitMask = CategoryGround | CategoryWall;
    playerNode.physicsBody = physicsBody;
    
    // 移动控制
    - (void)movePlayer:(SCNVector3)direction {
        SCNVector3 currentPos = playerNode.position;
        SCNVector3 newPos = SCNVector3Make(
            currentPos.x + direction.x,
            currentPos.y + direction.y,
            currentPos.z + direction.z
        );
        playerNode.position = newPos;
        // 物理引擎会自动处理碰撞
    }
}
```

### 示例3：复杂网格碰撞检测

```objective-c
- (void)setupMeshCollision {
    // 加载.obj文件
    [FJDMeshParser loadObjFile:objPath complete:^(SCNNode *meshNode) {
        // 使用凹多面体形状以获得精确碰撞
        NSDictionary *options = @{
            SCNPhysicsShapeTypeKey: SCNPhysicsShapeTypeConcavePolyhedron
        };
        SCNPhysicsShape *shape = [SCNPhysicsShape shapeWithGeometry:meshNode.geometry 
                                                             options:options];
        SCNPhysicsBody *body = [SCNPhysicsBody bodyWithType:SCNPhysicsBodyTypeStatic 
                                                       shape:shape];
        meshNode.physicsBody = body;
    }];
}
```

---

## 性能优化

### 1. 选择合适的物理体类型

```
性能排序：Static > Kinematic > Dynamic
```

### 2. 使用简单的物理形状

```objective-c
// ❌ 不好：使用复杂网格
SCNPhysicsShape *bad = [SCNPhysicsShape shapeWithGeometry:complexMesh options:nil];

// ✅ 好：使用简单形状
SCNBox *simpleBox = [SCNBox boxWithWidth:w height:h length:l chamferRadius:0];
SCNPhysicsShape *good = [SCNPhysicsShape shapeWithGeometry:simpleBox options:nil];
```

### 3. 合理设置碰撞类别

```objective-c
// 只检测需要的碰撞，减少不必要的计算
physicsBody.collisionBitMask = CategoryGround;  // 只与地面碰撞
```

### 4. 调整时间步长

```objective-c
// 性能优先
scene.physicsWorld.timeStep = 1.0/30.0;  // 30 FPS

// 精度优先
scene.physicsWorld.timeStep = 1.0/120.0;  // 120 FPS
```

### 5. 限制动态物体数量

- 尽量使用Static类型
- 只在必要时使用Dynamic类型
- 考虑使用对象池复用物理体

### 6. 使用连续碰撞检测

```objective-c
// 防止快速移动的物体穿过其他物体
physicsBody.continuousCollisionDetectionThreshold = 1.0;
```

---

## 常见问题与最佳实践

### Q1: 物体穿过其他物体？

**原因**：
- 物体移动太快
- 时间步长太大
- 物理形状不匹配

**解决方案**：
```objective-c
// 1. 启用连续碰撞检测
physicsBody.continuousCollisionDetectionThreshold = 1.0;

// 2. 减小时间步长
scene.physicsWorld.timeStep = 1.0/120.0;

// 3. 限制最大速度
if (SCNVector3Length(physicsBody.velocity) > maxSpeed) {
    SCNVector3 normalized = SCNVector3Normalize(physicsBody.velocity);
    physicsBody.velocity = SCNVector3MultiplyScalar(normalized, maxSpeed);
}
```

### Q2: 碰撞检测不准确？

**解决方案**：
```objective-c
// 使用更精确的形状类型
NSDictionary *options = @{
    SCNPhysicsShapeTypeKey: SCNPhysicsShapeTypeConcavePolyhedron
};

// 增加物理形状的缩放（增加安全边距）
NSDictionary *options = @{
    SCNPhysicsShapeScaleKey: [NSValue valueWithSCNVector3:SCNVector3Make(1.1, 1.1, 1.1)]
};
```

### Q3: 性能问题？

**优化建议**：
1. 减少Dynamic物体数量
2. 使用简单形状代替复杂网格
3. 合理设置碰撞类别
4. 调整时间步长
5. 使用对象池

### Q4: 如何禁用某个轴的移动？

**解决方案**：
```objective-c
// SceneKit没有直接的API，需要通过约束或手动控制
// 方法1：使用约束
SCNPhysicsSliderJointConstraint *constraint = ...;

// 方法2：在更新时手动限制
- (void)updatePosition {
    SCNVector3 pos = node.position;
    pos.y = fixedY;  // 固定Y轴
    node.position = pos;
}
```

### Q5: 如何实现跳跃？

```objective-c
- (void)jump {
    if (isOnGround) {  // 检查是否在地面上
        SCNVector3 jumpForce = SCNVector3Make(0, 10, 0);
        [physicsBody applyForce:jumpForce impulse:YES];
    }
}
```

### 最佳实践总结

1. ✅ **优先使用Static类型**：性能最好
2. ✅ **使用简单形状**：提高性能
3. ✅ **合理设置碰撞类别**：减少不必要的检测
4. ✅ **启用连续碰撞检测**：防止穿透
5. ✅ **定期清理**：移除不需要的物理体
6. ✅ **测试不同设备**：确保性能达标
7. ✅ **使用代理回调**：处理碰撞逻辑，而不是在渲染循环中检测

---

## 总结

SceneKit的物理系统功能强大且易于使用：

- ✅ **完整的物理模拟**：重力、碰撞、力、约束等
- ✅ **优秀的性能**：针对移动设备优化
- ✅ **易于集成**：与SceneKit无缝集成
- ✅ **灵活配置**：支持多种物理体类型和形状

通过合理使用物理系统，可以轻松实现：
- 碰撞检测
- 物理模拟
- 游戏机制（跳跃、推动等）
- 交互效果

希望这份文档能帮助你更好地理解和使用SceneKit的物理系统！

