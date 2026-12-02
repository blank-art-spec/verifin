# 截图目录

根 README「界面预览」引用的三张 Android 模拟器截图（1180×2556，使用 diagnostic flavor 的虚拟账目）：

- `home.jpg` — 首页
- `assets.jpg` — 资产
- `reports.jpg` — 看板

资产页截图更新于 2026-11-04，来自提交 `7363264`（构建 161）的 Android API 35 x64 diagnostic 版本，使用独立新建模拟器和仓库中的[公开示例账目](../dev/verifin-sample-backup.json)。截图用示例移除了资产封面图片，并将示例美元现金账户隐藏且排除出资产统计，以避免无关的汇率提示；未使用真实账目。首页和看板截图沿用原版本。

更新界面后记得同步替换。

## 投资账本的老虎证券连接

以下截图取自正式 Flutter 页面，用合成的资金账号和持仓走通交互。逻辑尺寸为 393×852，按两倍像素导出，开启统一排版预览。

- [投资账户选择列表](tiger-picker.png)
- [新增账户的类型列表](tiger-type.png)
- [授权入口](tiger-connect.png)
- [账户资产与刷新](tiger-account.png)
- [核对持仓差额](tiger-positions.png)
- [按币种预览期初](tiger-opening.png)
