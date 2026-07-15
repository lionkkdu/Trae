# Unity 面试准备

## 话题说明
- 开始日期：2026-06-24
- 目标：系统掌握 Unity 高级程序员面试关键技能
- 面试级别：高级程序员

---

## 阶段 1：核心攻坚（权重 60-80%）

> 目标：拿下面试必考的四大硬核领域，每个领域掌握 10+ 道高频题

### 1.1 性能优化（权重 80%）
| 知识点 | 面试高频度 | 典型问题 |
|--------|-----------|---------|
| Profiler 使用与定位 | 极高 | "如何定位一帧从60fps降到30fps的原因？" |
| GC 机制与规避 | 极高 | "为什么不能在Update里频繁new？如何零GC分配？" |
| 内存优化 | 高 | "Mono堆 vs Native内存的区别？如何排查内存泄漏？" |
| 合批渲染（SRP Batcher） | 高 | "SRP Batcher 的原理？为什么能降低 Draw Call？" |
| 对象池 | 中高 | "对象池的设计？和 instantiate/destroy 的性能差异？" |
| LOD 与遮挡剔除 | 中 | "LOD 切换的触发时机？Occlusion Culling 的局限？" |

### 1.2 Unity 引擎架构（权重 75%）
| 知识点 | 面试高频度 | 典型问题 |
|--------|-----------|---------|
| MonoBehaviour 生命周期 | 极高 | "Awake/Start/OnEnable 的执行顺序？多个物体时怎么排？" |
| 协程原理 | 极高 | "协程本质是什么？和线程有什么区别？IEnumerator 怎么被引擎驱动？" |
| GameObject/Component 模式 | 高 | "为什么 Unity 用 Component 模式？和继承模式对比？" |
| ECS / DOTS | 中高 | "ECS 的核心思想？为什么 Data-Oriented 比 Object-Oriented 性能好？" |
| ScriptableObject | 中 | "SO 和 MonoBehaviour 的区别？什么时候用 SO？" |
| Transform 层级 | 中 | "Transform 改变对性能的影响？deep hierarchy 的问题？" |

### 1.3 渲染与图形学（权重 70%）
| 知识点 | 面试高频度 | 典型问题 |
|--------|-----------|---------|
| Shader 编写基础 | 极高 | "写一个简单的 diffuse shader？vertex/fragment shader 的区别？" |
| URP 渲染管线 | 高 | "URP 和 Built-in 的核心区别？为什么 URP 更快？" |
| Draw Call 与合批 | 高 | "什么是 Draw Call？Static batching vs Dynamic batching vs SRP Batcher？" |
| 光照模型 | 中高 | "Lambert / Phong / PBR 的区别？Unity 默认用哪个？" |
| 后处理 | 中 | "后处理的执行时机？Volume 的优先级？" |
| 渲染路径 | 中 | "Forward vs Deferred 的优缺点？移动端为什么偏好 Forward？" |

### 1.4 C# 语言深度（权重 60%）
| 知识点 | 面试高频度 | 典型问题 |
|--------|-----------|---------|
| 值类型 vs 引用类型 | 极高 | "struct 和 class 在内存上的区别？什么时候用 struct？" |
| GC 机制 | 极高 | "Unity 的 Boehm GC 什么时候触发？如何减少 GC 压力？" |
| async/await | 高 | "async 在 Unity 中的陷阱？和协程怎么配合？" |
| 委托与事件 | 高 | "Action vs delegate vs UnityEvent？各有什么场景？" |
| 反射 | 中 | "反射的性能代价？什么时候不可避免？" |
| LINQ | 中 | "LINQ 在 Unity 中的性能问题？替代方案？" |

---

## 阶段 2：横向拓展（权重 30-60%）

### 2.1 架构设计与模式（权重 60%）
- MVC / MVP / MVVM 在 Unity 中的适用场景
- 状态机（FSM）的设计与实现
- 观察者模式 vs UnityEvent 的取舍
- 依赖注入框架（VContainer）的原理
- 模块解耦的实战经验

### 2.2 网络与多人同步（权重 50%）
- Netcode for GameObjects 的架构
- 状态同步 vs 帧同步的区别与选择
- 客户端预测与服务器回滚
- 延迟补偿原理
- 网络层的优化策略

### 2.3 资源管理（权重 40%）
- Addressables 体系详解
- AssetBundle 的加载/卸载/依赖管理
- Resources.Load 的局限与淘汰原因
- 热更新方案（HybridCLR vs xLua）
- 内存中的资源生命周期

### 2.4 Editor 扩展（权重 30%）
- Custom EditorWindow 开发
- PropertyDrawer 和 CustomEditor
- 构建管线脚本（BuildPipeline）
- CI/CD 集成
- AssetPostprocessor

---

## 阶段 3：实战输出

- 写 3-5 篇技术博客（覆盖核心领域）
- 做一个性能优化 Demo（含 Profiler 数据对比）
- 整理过往项目经验，提炼"解决了什么问题"
- 打磨简历：量化成果（如"优化后帧率提升40%"）

## 阶段 4：冲刺模拟

- 全流程模拟面试（我扮演面试官）
- 压力追问训练（连续追问直到你答不出）
- 盲区扫描：检查哪些知识点还模糊
- 心态与表达：如何把"我知道"变成"我能讲清楚"

---

## 学习策略
- 每个知识点三步走：原理理解 → 高频考点 → 延伸追问
- 每次对话你来决定练什么，我出题、点评、追问
- 所有学习进度记录在此目录下

---
## 学习进度追踪

### 阶段 1 进度
- 1.1 性能优化：约 70%（GC/对象池/DrawCall/图集/LOD/遮挡剔除已完成；Profiler 实战、内存优化待补）
- 1.2 Unity 引擎架构：进行中（生命周期已讲；协程/Component/ECS/SO/Transform 待讲）
- 1.3 渲染与图形学：未开始
- 1.4 C# 深度：约 20%（值类型/引用类型/装箱已讲）

---

*由 WorkBuddy 小奇记录*
