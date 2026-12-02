# 截图目录

根 README「界面预览」引用的三张 Android 模拟器截图（1180×2556，使用 diagnostic flavor 的虚拟账目）：

- `home.jpg` — 首页
- `assets.jpg` — 资产
- `reports.jpg` — 看板

[首页信用账户摘要](home-credit-summary.png) 截自 393×852dp 的 Flutter Widget 测试页面，使用正式首页、隔离的内存示例账目和统一排版，以三倍分辨率截取卡片。示例中，招商信用卡有上期已出账待还，中国银行信用卡有本期提前还款。

资产页截图更新于 2026-11-04，来自提交 `7363264`（构建 161）的 Android API 35 x64 diagnostic 版本，使用独立新建模拟器和仓库中的[公开示例账目](../dev/verifin-sample-backup.json)。截图用示例移除了资产封面图片，并将示例美元现金账户隐藏且排除出资产统计，以避免无关的汇率提示；未使用真实账目。首页和看板截图沿用原版本。

更新界面后记得同步替换。
