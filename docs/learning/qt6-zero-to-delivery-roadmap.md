# Qt 6 零基础全栈学习路线：从零开发到打包交付（目录大纲）

> **适用读者**：具备基础 C++ 语法知识（类、指针/智能指针、STL 基础），**零 Qt 基础**的开发者。
> **学习目标**：从搭建第一个 Qt 6 工程开始，系统掌握 Qt Core 核心机制、QML 声明式界面、C++ 与 QML 深度架构融合，直到完成自动化测试与跨平台打包交付。

---

## 第一篇：环境搭建与 Qt 6 核心基石

### 第 1 章：Qt 6 全景认知与开发环境搭建
- **1.1 Qt 技术版图与选型**
  - Qt Core（核心非 UI 基础设施）vs Qt Quick / QML（现代 GPU 声明式 UI）vs Qt Widgets（传统桌面控件）
  - 为什么新项目首选 **Qt 6 + QML + 现代 CMake**
- **1.2 开发环境搭建**
  - Qt Online Installer 安装指南（选组件：Qt 6 LTS、Qt Quick、Shader Tools、Multimedia 等）
  - 编译器与构建工具链配置：GCC / Clang / MSVC、CMake、Ninja
  - IDE 配置：Qt Creator 与 VS Code（`clangd` + `CMake Tools` + `qmlls`）
- **1.3 第一个 Qt 6 CMake 工程**
  - `CMakeLists.txt` 与 `CMakePresets.json` 基础结构
  - `qt_standard_project_setup()` 的作用与 Debug / Release 构建目录隔离
- **1.4 开源协议与商业合规入门（交付前必知）**
  - LGPL v3 vs GPL v3 vs 商业许可的核心区别
  - 动态链接部署与开源合规注意事项

### 第 2 章：Qt C++ 核心机制（Qt 世界的地基）
- **2.1 `QObject` 与对象树内存模型**
  - 父子对象树（Parent-Child Ownership）自动释放机制
  - `QPointer` 弱引用守卫，以及与 C++ 标准智能指针（`std::unique_ptr` / `std::shared_ptr`）的边界
- **2.2 元对象系统（Meta-Object System）**
  - `Q_OBJECT` 宏与 `moc`（Meta-Object Compiler）的工作原理
  - 属性反射、动态类型信息与 `Q_ENUM`
- **2.3 信号与槽（Signals & Slots）**
  - 声明 `signals:` 与触发 `emit`
  - Qt 6 现代函数指针 `connect()` 写法与 Lambda 表达式槽函数
  - 连接类型与跨线程安全：`AutoConnection`、`DirectConnection`、`QueuedConnection`
- **2.4 Qt 常用基础类型与工具类**
  - 字符串与编码：`QString`、`QStringView`、UTF-8 转换
  - 路径与 URL：`QUrl`（本地路径与 `file://` URI 的互相转换）
  - 通用容器与变体：`QList`、`QHash`、`QVariant`、`QDateTime`
  - 分类日志系统：`qDebug()`、`qWarning()`、`QLoggingCategory` 与日志重定向到文件
- **2.5 事件循环与本地文件 IO**
  - `QCoreApplication::exec()` 事件循环机制与 `QTimer` 定时器
  - 文件与目录操作：`QFile`、`QDir`、`QFileInfo`、`QStandardPaths`（跨平台获取配置/缓存/文档目录）

---

## 第二篇：QML 语言基础与声明式 UI 思维

### 第 3 章：QML 工程结构与模块系统
- **3.1 QML 应用启动流程**
  - `QGuiApplication` + `QQmlApplicationEngine` 加载主界面
  - 资源管理与路径规范（告别老式手动维护 `.qrc`）
- **3.2 `qt_add_qml_module()` 深度解析**
  - 模块 URI、版本号与目标绑定
  - 自动生成 `qmldir` 与 `.qmltypes`（IDE 智能提示与静态检查的基础）
  - 合理拆分业务模块与 UI 组件模块
- **3.3 现代 Qt 6 QML 工具链**
  - `qmllint`：编译期检查未定义属性、类型不匹配、性能隐患
  - `qmlformat`：代码自动格式化
  - `qmlls`（QML Language Server）配置与实时诊断

### 第 4 章：QML 核心语法与响应式属性系统
- **4.1 声明式思维入门**
  - 从“手动修改控件状态”转向“描述界面与数据之间的绑定关系”
- **4.2 对象树与 `id` 作用域**
  - QML 视觉父子层级与 `parent` 引用
  - `id` 的编译期局部作用域规则与跨文件通信边界
- **4.3 属性类型与修饰符**
  - 基本类型（`int`、`real`、`bool`、`string`）与值类型（`color`、`rect`、`vector2d`、`font`）
  - 强类型原则：优先使用具体类型与 `list<T>`，谨慎使用 `var`
  - 属性修饰符：`property`、`readonly property`、`required property`（强制传参）、`property alias`（属性别名）
- **4.4 属性绑定（Property Binding）核心机制**
  - `:`（响应式绑定，依赖变化自动重算）vs `=`（JS 一次性赋值，会**破坏绑定**）
  - `Qt.binding(...)` 动态恢复绑定
  - 绑定循环（Binding Loop）的成因与定位方法
- **4.5 分组属性、附加属性与信号通信**
  - 分组属性（如 `font.pixelSize`）与附加属性（如 `Component.onCompleted`、`Layout.fillWidth`）
  - 自定义 `signal`、属性变更槽 `on<Prop>Changed` 与 `Connections` 组件

### 第 5 章：基础视觉元素、JavaScript 与交互输入
- **5.1 基础视觉图元**
  - `Item`（透明容器基类）、`Rectangle`（圆角、边框、渐变）
  - `Text`（文本排版、省略号、富文本）、`Image`（异步加载 `asynchronous`、填充模式、SVG 矢量缩放）
- **5.2 可见性、层级与裁剪**
  - `visible` vs `opacity: 0` vs `enabled` 的差异
  - `z` 轴层级、`clip` 裁剪与 `layer.enabled` 离屏缓存
- **5.3 Qt 6 现代输入处理器（Input Handlers）**
  - `TapHandler`（点击/双击/长按）、`HoverHandler`（悬停）
  - `DragHandler`（拖拽）、`WheelHandler`（滚轮缩放）、`PinchHandler`（双指缩放）
- **5.4 传统交互、焦点与拖放**
  - `MouseArea` 的适用场景与事件穿透
  - 键盘焦点管理：`focus`、`activeFocus`、`FocusScope`、`Keys`、`KeyNavigation`
  - 拖放系统：`Drag` 附加属性与 `DropArea`
- **5.5 JavaScript 在 QML 中的定位与边界**
  - 内联表达式、`.js` / `.mjs` 模块与 `.pragma library` 无状态共享库
  - **工程原则**：JS 只写轻量的界面交互逻辑，数据处理、算法与 IO 一律放在 C++

---

## 第三篇：桌面级布局、控件体系与组件化设计

### 第 6 章：布局与自适应窗口设计
- **6.1 绝对坐标与定位器**
  - 坐标定位与 `Row`、`Column`、`Grid`、`Flow`
- **6.2 锚点布局（Anchors）**
  - `anchors.fill`、`centerIn`、四边对齐与边距控制
  - 适用场景：叠加悬浮层、贴边工具条、图标徽章
- **6.3 自适应布局引擎（`QtQuick.Layouts`）**
  - `RowLayout`、`ColumnLayout`、`GridLayout`、`StackLayout`
  - 理解核心尺寸协商：`implicitWidth` / `implicitHeight` 与 `Layout.fillWidth`、`preferredWidth`、`minimumWidth`、`alignment`
- **6.4 桌面分栏容器**
  - `SplitView`：可自由拖拽调整宽度的多栏布局（工程树 / 主视口 / 属性栏）

### 第 7 章：Qt Quick Controls 桌面端开发精要
- **7.1 桌面应用主框架**
  - `ApplicationWindow`：`menuBar`、`header`（`ToolBar`）、`footer`（状态栏）、内容区
  - `Action` 与 `Shortcut`：统一管理菜单项、工具栏按钮与全局快捷键的启用状态和触发逻辑
- **7.2 导航与多视图容器**
  - `StackView`（页面栈推入/弹出与过渡动画）、`TabBar` + `StackLayout`、`ScrollView` + `ScrollBar`
- **7.3 常用表单与交互控件**
  - `Button`、`ToolButton`、`CheckBox`、`RadioButton`、`Switch`
  - `ComboBox`、`SpinBox`、`Slider`、`RangeSlider`、`TextField`、`TextArea`、`ProgressBar`
- **7.4 弹出层与原生系统对话框**
  - `Popup`、`Dialog`、`Menu`、`ToolTip`、`Drawer`
  - `QtQuick.Dialogs` 原生对话框：`FileDialog`、`FolderDialog`、`ColorDialog`、`MessageDialog`
- **7.5 样式体系与暗黑模式**
  - 内置样式选型：`Basic`、`Fusion`（桌面传统风）、`Material`、`Universal`、原生系统样式
  - 通过 `QQuickStyle::setStyle()` 全局切换，重写 `background` / `contentItem` 定制控件外观
  - 全局 `Palette` 与动态亮/暗主题切换

### 第 8 章：组件化封装、状态与动画
- **8.1 自定义可复用组件设计规范**
  - 一个 `.qml` 文件即一个独立组件
  - **组件通信准则**：属性向下传递（`required property` / `property`），信号向上通知（`signal`），禁止子组件反向硬编码引用外部 `id`
- **8.2 动态加载与懒加载**
  - `Component` 模板与 `Loader`（按需加载重型面板，控制内存占用）
  - `Qt.createComponent()` / `createObject()` / `destroy()` 动态生命周期管理
- **8.3 状态与动画系统**
  - `State`、`when` 条件与 `PropertyChanges`
  - `Transition`、`NumberAnimation`、`ColorAnimation`、`SequentialAnimation`、`ParallelAnimation`
  - `Behavior on <property>` 实现属性平滑过渡

---

## 第四篇：数据驱动架构与 C++ / QML 深度融合

### 第 9 章：QML Model-View 数据视图
- **9.1 Model / View / Delegate 核心架构**
  - 数据与展示彻底解耦，理解长列表的**虚拟化渲染**与 Delegate 复用池（`reuseItems: true`）
- **9.2 `Repeater` 与 `ListView`**
  - 小规模固定项使用 `Repeater` + `Layout`
  - 大规模滚动列表使用 `ListView`：`highlight`、`section` 分组、`header`/`footer`
- **9.3 `GridView` 与 Qt 6 增强型 `TableView`**
  - `GridView` 缩略图网格
  - Qt 6 `TableView` 多列高性能表格 + `HorizontalHeaderView` / `VerticalHeaderView`
- **9.4 Qt 6 原生 `TreeView` 与复杂视图**
  - `TreeView` 展开/折叠与缩进控制
  - `ItemSelectionModel` 管理多选与高亮同步
  - `DelegateChooser` / `DelegateChoice`：同一列表根据数据类型渲染不同控件（如属性检查器）

### 第 10 章：Qt 6 现代 C++ 与 QML 深度交互
- **10.1 声明式类型注册（Qt 6 标准写法）**
  - `QML_ELEMENT`、`QML_NAMED_ELEMENT`（暴露可实例化的 C++ 类）
  - `QML_SINGLETON`（全局状态或服务单例）
  - `QML_UNCREATABLE`（禁止 QML 直接创建、仅由 C++ 返回的接口对象）
  - `QML_VALUE_TYPE`（配合 `Q_GADGET` 暴露轻量结构体）与 `QML_FOREIGN`（包装第三方类型）
- **10.2 属性、方法与信号暴露**
  - `Q_PROPERTY`（`READ`/`WRITE`/`NOTIFY`/`CONSTANT`/`FINAL`）
  - `Q_INVOKABLE` 与 `public slots` 供 QML 调用
  - C++ 信号直接驱动 QML 响应
- **10.3 Qt 6 新特性：C++ 端绑定属性**
  - `QProperty<T>` 与 `Q_OBJECT_BINDABLE_PROPERTY`（C++ 内部自动响应依赖更新）
- **10.4 跨语言类型映射与内存所有权**
  - `QVariantMap`/`QVariantList`、`QStringList`、`QUrl`、`Q_ENUM`
  - **内存安全红线**：`QJSEngine::CppOwnership` vs `JavaScriptOwnership`，防止指针被 QML GC 提前回收
- **10.5 架构反模式避坑**
  - 严禁 C++ 通过 `findChild` 查找并修改 QML 控件属性，保持单向清晰的数据绑定边界

### 第 11 章：工业级 C++ 数据模型与桌面端架构
- **11.1 `QAbstractListModel` 实战**
  - 实现 `rowCount()`、`data()`、`roleNames()`（将 C++ 枚举角色映射到 QML 属性名）
  - 规范刷新通知：`beginInsertRows`/`endInsertRows`、`beginRemoveRows`/`endRemoveRows`、`dataChanged()`
  - 双向编辑：`setData()` 与 `flags()`
- **11.2 `QAbstractTableModel`、代理模型与树模型**
  - `QAbstractTableModel` 对接 `TableView`
  - `QSortFilterProxyModel` 实现实时搜索过滤与排序
  - 树形 `QAbstractItemModel` 对接 Qt 6 `TreeView`
- **11.3 MVVM 分层架构实战**
  - Model（纯 C++ 领域数据与业务引擎）— ViewModel（`Q_OBJECT` 状态与命令控制器）— View（纯 QML 视图）
- **11.4 多线程与异步编程**
  - `QThread`（Worker-Object 模式）、`QtConcurrent::run`、`QFutureWatcher`
  - 后台计算/网络/仿真不阻塞 UI 主线程，安全回传结果到 QML

---

## 第五篇：桌面应用基础设施与工程完整闭环

### 第 12 章：持久化、文件格式与撤销重做
- **12.1 应用配置持久化**
  - QML `Settings` 与 C++ `QSettings`：保存窗口位置大小、`SplitView` 比例、最近打开文件、用户偏好
- **12.2 工程文件读写与序列化**
  - JSON（`QJsonDocument`）/ XML / 二进制文件读写与版本迁移兼容性设计
  - `FileDialog` 返回 `QUrl` 到 C++ `std::filesystem::path` / `QFile` 的安全路径转换
- **12.3 撤销与重做系统（Undo / Redo）**
  - `QUndoStack` 与 `QUndoCommand` 实现命令模式
  - 将 `canUndo`、`canRedo`、`undoText` 暴露给 QML 菜单栏与工具栏 `Action`

### 第 13 章：国际化、高 DPI 与无障碍规范
- **13.1 多语言国际化（i18n / l10n）**
  - QML `qsTr()` / C++ `tr()` 文本标记规范
  - CMake `qt_add_translations()` 自动提取 `.ts` 与编译 `.qm`
  - 运行时动态切换语言（`QTranslator` + `QQmlEngine::retranslate()`）
- **13.2 高 DPI 与多显示器适配**
  - Qt 6 默认 HiDPI 缩放机制与 `Screen` 附加属性
  - 矢量图标（SVG）、多倍图与图标字体工程实践
- **13.3 无障碍与键盘全操作**
  - `Accessible` 附加属性、焦点流（Tab 顺序）与全局快捷键冲突处理

### 第 14 章：自定义绘图、多媒体与 3D 视口（按领域选学）
- **14.1 2D 矢量与高性能自定义渲染**
  - `Canvas`（低频 2D 绘图）与 `QtQuick.Shapes`（GPU 加速矢量路径）
  - `QQuickPaintedItem`（基于 `QPainter` 的传统 2D 绘制）
  - 高性能 `QQuickItem` + Scene Graph（`updatePaintNode()`、`QSGGeometryNode`、`QSGTexture`）
- **14.2 Qt 6 RHI 与自定义着色器**
  - `ShaderEffect` 与 `.qsb`（Qt Shader Baker）跨平台着色器编译管线
- **14.3 常用官方扩展模块**
  - `QtGraphs`（新一代 GPU 图表）、`QtMultimedia`（音视频播放与采集）、`QtNetwork`（HTTP/REST/WebSocket）、`QtQuick3D`（`View3D` 3D 场景视口与 2D 界面融合）

---

## 第六篇：质量保障、性能优化与打包交付

### 第 15 章：编译优化、调试与性能剖析
- **15.1 Qt 6 编译期优化机制**
  - `qmlcachegen`（预编译 QML 字节码与绑定表达式）
  - `qmltc`（QML Type Compiler：将 QML 直接编译为 C++ 代码）
- **15.2 性能分析与渲染诊断**
  - Qt Creator **QML Profiler**：定位绑定风暴、JS 耗时热点、组件创建时间
  - `QSG_VISUALIZE=batches` / `overdraw` 检查渲染合批与过度绘制
- **15.3 常见稳定性与内存排查**
  - AddressSanitizer (ASan) / Valgrind 检测 C++ 内存越界与泄漏
  - 排查跨线程操作 `QObject` 导致的隐蔽崩溃

### 第 16 章：自动化测试与质量门禁
- **16.1 C++ 单元测试**
  - 使用 `Qt Test` 或 `GoogleTest` 测试业务引擎、序列化、模型（Model）与撤销栈
- **16.2 QML UI 自动化测试**
  - `QtQuickTest`（`TestCase` + `SignalSpy` + 模拟点击/键盘输入）
- **16.3 代码质量与 CI 门禁**
  - 集成 `qmllint`、`clang-format`、`clang-tidy` 到 CMake / Git Hooks / CI 流水线

### 第 17 章：跨平台打包、签名与交付发布（最后一公里）
- **17.1 发布版（Release）规范与系统元信息**
  - 编译选项：Release 优化、剥离调试符号（`strip`）与 Crash Dump / Breakpad 符号保留思路
  - 平台应用信息：Windows `.rc`（图标与版本号）、Linux `.desktop` 与图标规范、macOS `Info.plist`
- **17.2 Qt 6 现代 CMake 部署脚本**
  - `qt_generate_deploy_qml_app_script()` 与 `cmake --install` 标准化收集依赖（自动追踪 QML 导入模块与插件）
- **17.3 Windows 平台打包交付**
  - `windeployqt --qmldir` 手动排坑指南（防止漏掉 QML 运行时模块或 SVG/图片插件）
  - 制作专业安装包：Inno Setup / NSIS / CPack
  - 代码签名基础（消除 SmartScreen 未知发布者警告）
- **17.4 Linux 平台打包交付**
  - RPATH（`$ORIGIN`）原理与 `ldd` 依赖检查（避开系统库版本冲突）
  - 分发格式制作：**AppImage**（单文件便携运行）、**`.deb` / `.rpm`**（结合 `CPack`）
- **17.5 macOS 平台打包交付（选学）**
  - `macdeployqt` 生成独立 `.app` Bundle、`.dmg` 镜像制作与公证（Notarization）流程
- **17.6 交付验证与持续集成（CI/CD）**
  - **洁净环境测试**（在未安装 Qt 的虚拟机/Docker/纯净系统中验证安装与启动，抓出所有缺失 DLL/SO/QML 插件）
  - GitHub Actions / GitLab CI 自动编译、跑测试并产出安装包制品
  - 应用内版本检查与增量/全量更新设计思路

---

## 第七篇：从零到打包的阶段性实战里程碑

| 阶段 | 实战目标 | 核心检验标准 |
| :--- | :--- | :--- |
| **里程碑 1：Qt Core 起步** | 命令行日志与 JSON 配置读写工具 | 理解 `QObject` 树、信号槽、`QFile`/`QJsonDocument`、CMake 构建 |
| **里程碑 2：纯 QML 桌面骨架** | 三栏可拖拽 Studio 主界面原型 | 掌握 `ApplicationWindow`、`SplitView`、`Layouts`、主题切换、`qmllint` 零警告 |
| **里程碑 3：C++ + QML 全栈** | 带搜索/过滤/撤销重做的数据编辑器 | 落地 `QML_ELEMENT`、`QAbstractListModel`、`QUndoStack`、`Settings`、多语言切换 |
| **里程碑 4：打包交付上线** | Release 安装包 / AppImage 交付物 | 通过单元测试，能在**未安装 Qt 的纯净机器**上直接安装并正常启动运行 |
