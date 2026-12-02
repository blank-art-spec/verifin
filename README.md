<div align="center">

<img src="assets/brand/verifin_icon_1024.png" width="112" alt="Veri Fin" />

# Veri Fin

**完全免费 · 数据自主 · 本地优先的 Android 记账应用**

你的权威账本保存在自己的手机里——没有账号、没有自有服务器、没有广告，也不做统计遥测；导出、WebDAV 备份和自配 AI 由你主动启用。可选的每日汇率更新只发送币种，不发送账目。

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Platform](https://img.shields.io/badge/平台-Android-3DDC84?logo=android&logoColor=white)](#)
[![Release](https://img.shields.io/github/v/release/LumiDesk/verifin?label=版本&color=346edb)](https://github.com/LumiDesk/verifin/releases)
[![Downloads](https://img.shields.io/github/downloads/LumiDesk/verifin/total?label=下载&color=3498db)](https://github.com/LumiDesk/verifin/releases)
[![License](https://img.shields.io/badge/许可证-GPL--3.0--or--later-blue)](LICENSE)
[![爱发电](https://img.shields.io/badge/爱发电-赞助支持-946ce6?logo=buymeacoffee&logoColor=white)](https://afdian.com/a/talyra42)

[功能亮点](#-功能亮点) · [界面预览](#-界面预览) · [技术栈](#-技术栈) · [快速开始](#-快速开始) · [文档](#-文档)

</div>

---

## 📱 界面预览

<div align="center">

| 首页 | 资产 | 看板 |
| :---: | :---: | :---: |
| <img src="docs/screenshots/home.jpg" width="240" alt="首页" /> | <img src="docs/screenshots/assets.jpg" width="240" alt="资产" /> | <img src="docs/screenshots/reports.jpg" width="240" alt="看板" /> |

</div>

## ✨ 功能亮点

- 投资账本支持连接老虎证券，在手机授权后按币种查看现金、股票和期权，与已有账目核对差额。可立即刷新或开启前台自动刷新，新账户可确认券商期初。[连接与对账说明](docs/dev/tiger-broker.md)

- 持仓排序：在持仓标题旁选择市值或未实现盈亏金额的升序/降序，也可恢复默认顺序；缺少对应金额的项目始终置后。选择在本次页面内保留，退出后恢复默认，不修改持仓、成本或现金。
- 普通与投资账本：新建时选择类型，旧账本默认普通；普通手动新增保留计算器路径，投资账本直接进入“普通记账 / 投资交易”双页签并默认投资，复用股票、期权和基金表单。证券币种账户直达持仓，基本资料和资金流水并入证券页；详见[实施记录](docs/dev/investment-ledger-interaction-implementation.md)。
- 证券代码选择：股票录入及期权标的字段可按代码或名称下拉选择本账本已录入的同币种股票，也可主动点击联网搜索公开身份，选择后填入代码与名称；期权完整代码可辅助提取标的查询，未命中仍可手填。搜索候选需核对名称和品种，不提供成交价、基金净值或自动确认期权合约条款，也不自动记账，详见[当前范围](docs/dev/investment-ledger-interaction-implementation.md#2026-11-03-行情排版与证券代码选择)。
- 期权合约查询：完整标准美股代码先在本地补齐未手改的标的、到期日、认购／认沽及行权价；开启参考行情联网后，主动查询 Nasdaq 参考价，无需账号或 API Key。来源成交时间未知时明确显示未知和抓取时刻，点击“填入参考价”才改草稿，不填真实成交价或成本。乘数与交割资料保留手填核对，不默认猜 100；已有锁定规格不改。全部已配置且身份一致的美元美股合约（含零持仓）均可尝试刷新，缺价或失败回到原手填价，来源不保证覆盖全部合约。详情见[期权来源说明](docs/dev/us-option-quote-source.md)。
- 股票投资：投资币种账户支持显式期初、买卖/卖空回补、费用股息、拆股和同币种持仓转移，现金与手填参考市值分开，买卖不计消费预算；现支持期权开平仓、保证金核对及确认到期/交割，参考行情缓存与页面刷新机制已接入。手动刷新取消本地五分钟等待；开启自动刷新后，打开软件、回前台或解锁即检查当前账本全部证券账户的已支持持仓，各币种账户独立计时，到期才请求，前台保持默认每五分钟续刷，退后台/锁屏/退出停止，不必打开行情页。主应用可直接使用腾讯股票参考行情，无需诊断包或额外构建参数；联网与自动刷新默认关闭，逐证券选择采用后才影响参考估值。成交参考价覆盖内地 CNY 股票、沪深场内 ETF/LOF 与北交所 920 新代码、港股 HKD，以及来源能识别的美股字母代码、A/B 类股和短横线优先股；美股后缀支持 .OQ/.N、符合类型的 .AM/.PS，仍精确核对完整身份、币种和源时间。内地 ETF/LOF 搜索同步支持，场内成交价不替代基金申购净值；超过 20 项持仓分批刷新，超过 24 小时的报价会提示。美股期权使用免凭证 Nasdaq 详情，显示报价时间未知，不把抓取时刻冒充成交时间；失败保留手填。已移除旧 Alpaca 接口及密钥配置入口；TEST 合约不联网。期权接入及实测边界见[期权来源说明](docs/dev/us-option-quote-source.md)；来源可用不表示已取得供应方正式许可，详见[来源范围与验证记录](docs/dev/public-quote-research.md)。旧 Yahoo/Nasdaq 博通验证页及待核对来源配置已移除。概览显示现金与多头持仓占总资产的比例，各持仓卡显示对应比例，空头义务单列。资产、负债与净值在首页、小组件及只读 AI 中统一汇总，历史页可主动保存当时价格和汇率依据，缺日不回填。详见 [股票阶段](docs/dev/securities-stage02-implementation.md)、[期权阶段](docs/dev/securities-stage03-implementation.md)与[资产历史阶段](docs/dev/securities-stage05-implementation.md)。
- 基金录入：同币种香港或内地基金支持「按金额买入」和「录入已有持仓」，可直接手动新增基金代码、名称及市场；可按完整 ISIN 主动查询跨公司公开基金目录，不限制基金公司或代码国家前缀，显示原名、份额类别、币种及来源，核对确认后才填入草稿。币种不符仍显示查询结果但不能采用，资料缺失或未命中时可继续手填；第三方目录不保证收录全部基金。身份资料先保留为草稿，随最终申购或持仓一起保存。新申购按金额和净值估算参考份额，区分申请、实际扣款、券商确认与收益起算，实际扣款后净款作为在途资产，每笔独立起算，确认不重复扣钱；已有持仓输入实际份额、总成本和对应净值，自动计算市值与未实现盈亏，在实际核对时刻替换持仓，不回填开户历史或当日日初。旧记录保留原有份额和数据。不自动向券商下单或确认，不生成收入流水，资料查询不扩大自动净值范围，详见[金额与结算说明](docs/dev/fund-amount-settlement.md)。
- 基金参考净值：主应用可查询招商官方的美元货币市场基金 B 类（HK0001039582），按实际份额、净在途和各净值日自动计算参考收益、基金市值历史；账户中其他证券缺少当日历史价格时，完整账户历史资产保持未知。联网和采用净值默认关闭，沿用手动/前台自动刷新与手填后备，不生成收入流水，不把万份收益或年利率另算一次收益。该接口仅提供单位净值，来源尚未获正式发布准入，匿名直连验证仅覆盖该基金，详见[基金研究与手动验收](docs/dev/cms-fund-api-research.md)。
- 银行与证券多币种主账户：储蓄卡、投资账户支持一个主账户下的 HKD/USD/CNY 等币种子账户；主币种只用于估值，余额和流水保留原币，普通账户不启用信用卡账单与还款。旧独立账户可在详情显式启用，备份结构保持兼容。
- 多币种信用父子账户：父账户聚合流水和还款，普通记账只选父账户并按交易币种入账；银行跨币种结算时可在「更多信息 → 入账账户」指定子账户，转账仍选具体账户。相容的旧账户自动归并并保留原交易。外币可选填明确折算额，统计与已出账流水待还优先该金额，未填时按计算当天有效汇率换算；部分还款按剩余原币保留折算比例，原币结清后待还归零。正式账单仍以银行保存的金额为准；支持可选的 Frankfurter 每日汇率更新。

### 📒 记账

- **可选入账日期与时间**：支出可分别记录消费时间和银行入账日期/时分，账单计算优先使用入账时间，未填仍按消费时间；手动修改或清除入账信息会解除旧账期标记并重新归期，普通月度统计与账户余额不变；
- 首页记账按钮按账本类型进入**快速记账**：普通账本先打开数字键盘，投资账本直接进入明细页签。普通记账支持支出 / 收入 / 转账三种类型，可选**「无账户」**只记金额、不计入任何账户余额；数字键盘支持**四则运算算式**（如 `500+800`），实时显示结果、算式不完整时提示；
- **默认付款账户**：在「我的 → 设置」或账户详情页把某账户设为默认，记账时（含 AI 未识别到账户时）自动预选它，每个账本各自设置；
- **AI 对话记账**（可选）：把「记一笔」按钮设为 AI 模式，用一句话（如「昨天打车 32」）自动解析出类型 / 金额 / 分类 / 账户 / 备注草稿，确认后落账；也可设为**点击手动、长按 AI**，一个按钮两种入口；自带 API Key + 请求地址（OpenAI 兼容），配置只存本机；
- **自动记账与智能识别**（可选，通知/短信监听默认关闭）：用户授权后可采集支付/银行通知，GitHub 渠道还可选择只接收以后新短信（不读取历史短信）；原文先保存在本机 `CaptureEvent`，经本地规则、账户/金额/类型识别、跨来源去重和置信度分流，高置信度且必需字段完整时才可自动入账（“高置信度自动入账”默认开启），其余集中待确认。复核时可选择目标账本，账户候选和换算随账本更新，交易与识别记录一起保存。另可明确开启 AI 补充识别，仅在本地结果不足时把单条原文发往自配端点，AI 参与的结果不自动新建交易；截图/分享识账仍是独立的主动 AI 草稿流程，图片只在本机 OCR、绝不上传；Tasker 等也可继续使用 [Intent 接口](docs/automation.md)；
- **通知捕获日志**：在「自动记账与智能识别 → 通知捕获日志」查看最近 3 天通知的来源、捕获时间和提取/过滤/入队结果，可刷新、分页、展开选择通知文字及清空日志。允许来源的通知即使未通过金融过滤也保存正文；日志独立合并标准字段、自定义布局中的可见文字与通知操作标题，最多保存 65,536 字符，读取受限或旧记录可能不完整时明确提示，源应用未提供的内容无法还原。未允许或已排除的来源仅记处理状态；日志仅存本机、不上传、不进入账本备份，也不改变自动识别文本、去重和入账规则。过期记录在采集、读取或同步配置时清理，清空日志不删除识别事件或正式交易；
- **多级分类**（任意层级树形结构）+ **维度化标签**（项目、场景、用途、对象、地点及自定义维度；模板、别名、合并、归档）+ **独立项目**（周期、预算、状态与关联交易）；
- 交易可附**图片票据**（拍照或相册，压缩后本地存储，随备份导出）；
- **周期记账**（每天 / 周 / 月 / 年自动补记，如房租、工资）、**批量操作**（多选删除、改分类、同账户币种安全改账户；跨币种或无账户交易需逐笔编辑）；
- **离线多币种记账**：每个账本设置本位币、每个账户设置账户币种；支出/收入保留原币、账户实际扣入账金额和冻结本位币金额，跨币转账保存两端真实金额。汇率按日期完全在本机手工维护，缺率时明确阻止猜测；金额单位可选「100 ¥」或「CNY 100」，单币种账本可隐藏重复单位；
- **报销 / 退款冲抵**：记账时即可标记支出为待报销，回款按净额计入所有统计，交易列表可按报销状态（待报销 / 已报销）筛选与搜索；转账支持**手续费**。

### 💰 资产

- 账户按类型或自定义分组展示，净资产卡片带趋势图、可换背景；账户类型含**信用账户**（花呗 / 白条等有额度、账单日、还款但无实体卡号的信用类账户）；
- 账户余额始终显示账户原币；总资产和历史趋势按本地有效汇率折算为账本本位币，任一账户缺率时明确显示「汇率缺失」，不拿部分资产冒充总额；
- 账户详情：余额趋势（日 / 月）、余额调整（可选是否计入收支）、账户报告；
- **账户记账提醒**：适合饭堂等固定账户消费，可按自定义星期或「中国大陆工作日（含调休）」重复；内置 2026 年离线日历，支持默认关闭的「联网更新节假日日历」，开启后检查并缓存当前及下一年度，跨年重新检查。未知年度默认暂停，也可明确选择按周一至周五降级。预设金额、分类和时间，确认才记账；「1 分钟后测试提醒」可验证后台通知，测试不记账；提供运行条件检查、系统设置入口及最近测试阶段，系统合法重启应用时恢复有效期内的测试，厂商清理或强行停止期间仍无法保证准时送达。[配置与验证步骤](docs/dev/account-entry-reminders.md)；
- **信用卡 / 信用账户**：一张真实卡可挂 CNY/USD 等多个币种子账户，共享额度、卡尾号与账期规则；还款日支持次月固定日或账单日后 N 天。首页分开显示本账期净消费、当前账期欠款、已出账待还、总欠款、出账/还款日和账期预算。缺少正式账单时，到账单日按已记录流水计算待还，正式账单覆盖后优先使用核准金额；日历结转不写入正式账单，也不改动余额和流水。还款页无需选择扣款账户，默认预填已出账待还，只填写实际到账金额、日期与备注；保存时同步记录还款与账单分配，不扣其他账户，未出账欠款继续保留。已核准余额锚点、正式账单与具体账单还款分配继续保留；
- **完整卡号**（信用卡 / 储蓄卡，选填）：可录入完整卡号并在详情页一键复制，后四位可跟随卡号自动填充；列表仍只显示后四位；
- 银行 / 支付平台**品牌图标**自动匹配，支持隐藏账户与多账本隔离。

### 📊 报表

- **预算**：月度总预算、分类预算，以及**按日预算**（每日花销上限 + 今日进度）；预算支持**默认值（每月自动沿用，设一次不必逐月改）+ 单月覆盖**（个别月份可单独调整、一键恢复默认）；支持自定义**预算周期起始日**（如发薪日 22 日～次月 21 日为一期，每账本独立设置，默认自然月）；预算页拆分为「预算」总览（查看状态并管理所选月份/周期的覆盖）与「预算设置」（默认预算/按日上限/周期/分类默认预算集中配置）；
- 看板：本月收支摘要、预算执行、分类环形图、分类明细、标签统计、日趋势、月度趋势，面板可开关排序；
- **统计分析**：支持当前信用账期 / 自然月 / 季度 / 年度 / 自定义范围，固定周期可前后翻期；自然月、季度、年度和自定义范围可选择全部账户、指定账户、主账户合并、单个币种子账户或无账户，汇总、趋势、排行与自然月 **同比 · 环比**使用同一账户范围。支持支出 / 收入趋势、分类/子分类、标签、账户/信用主体和结构化商户排行，以及标签维度与分类交叉筛选；信用账期可按真实账单边界对照本期、上期和去年同期净消费；
- **AI 财务 Agent**（可选，需先配置 AI）：看板页「问 AI」进入聊天页，用自然语言问账目（「这个月花最多的是哪些分类」「最近三个月的大额支出」等）；Agent 自主调用只读工具查询你**当前账本**的真实数据，以柱状图 / 折线 / 可点击交易列表 + Markdown（含表格）流式作答，调用步骤可展开查看；支持原生 Tool Calls 并可自动降级到兼容模式。聊天记录只存本机、可清空，Agent 全程**只读**不改数据；
- 全部图表**自绘且可交互**：点击 / 滑动查看数据气泡，环形图点选分段。

### 🔐 数据与安全

- 账目数据只存本地 **SQLite**，进程被杀数据不丢；
- Android 系统 Auto Backup 已显式关闭，账目和本机凭据不会绕过应用内备份设置进入系统云备份；换机请使用 Veri Fin 的导出/恢复或 WebDAV；
- 备份体系：手动 / 自动备份到本地目录（SAF）、**AES-GCM 加密**、**WebDAV 云备份**、zip 打包附件；
- **账单导入**：平台优先（先选来源再选文件）导入**支付宝**（CSV）、**微信**（xlsx）、**薄荷记账**（CSV）、**一木记账**（.xls，账单与转账还款两个入口；账单还原一级 → 二级分类层级、导入逗号分隔的多标签与备注）、**钱迹**（完整明细 CSV，覆盖支出/收入/转账/还款/退款/报销：退款自动冲抵原支出；债务/借贷类记录不导入——本应用无债务功能）、**Tally 记账**（备份 zip，无损保留精确时间与收支/转账、二级分类，并一并导入各账户当前余额与类型、含无流水的账户）账单，以及本应用 **CSV 模板**；本应用 CSV 可导出/重新导入原币、账户币种、两端实际金额、本位币金额与派生汇率，外币缺率可在预览前手工补齐，导入汇率只有用户明确开启才保存。第三方软件与 CSV 模板各走独立解析入口；预览页可排除/编辑交易，并把待新建账户 / 分类 / 标签改名或映射到现有条目；
- 导入记录保存稳定来源交易号和指纹：重复导入会幂等跳过，与手工流水唯一匹配时只追加来源证据；预览页汇总自动匹配、来源独有、本地独有和金额冲突。
- **应用锁**：6 位 PIN / 3×3 图案 + 生物解锁（密钥仅加盐哈希存本机，不保存任何生物特征数据）；启用后应用内容不可截屏、并从「最近任务」缩略图隐藏；
- GitHub 自分发版支持应用内检查更新；APK 下载遇到锁屏断网、超时或网络切换时会保留进度并断点续传，完整后通过长度、摘要、包名和版本校验才打开系统安装器；
- **备份范围**：当前 JSON v18 备份包含股票、期权和基金投资聚合、手填参考价、历史估值依据及现金核对边界，基金的逐笔申请/付款/确认/起算、收益归属规则与已有持仓基准也随备份保存；包含账本类型 `bookType` 与本位币、信用主体与币种子账户关联、动态账期/账期预算、交易三层金额、消费时间及其精度、可选入账日期/时间及其精度、银行确认的账期归属与来源证据、余额锚点、正式账单、还款分配、周期汇率策略、本地汇率表、标签维度、项目、标签模板及全部既有账目数据与偏好。当前版本继续读取 v1–v17 旧备份，SQLite 为 v30；旧数据缺入账精度按日期处理，缺少账本类型默认普通，详见[技术决策](docs/dev/tech-decisions.md)和[账本实施记录](docs/dev/investment-ledger-interaction-implementation.md)。**不包含**公开行情缓存、联网偏好、机密凭证（应用锁、备份口令、WebDAV 与 AI）和设备本地设置（语言、记账提醒、备份目录）——换机后这些需重设（完整清单见 [`docs/dev/tech-decisions.md`](docs/dev/tech-decisions.md)）；
- 无账号、无自有服务器、无广告或统计遥测 SDK；节假日日历联网更新须主动开启，仅向 GitHub / jsDelivr 请求公共年份文件，不发送账目或设备标识。隐私政策与用户协议应用内可查。
- 证券身份联网搜索只在主动点击时向腾讯公开接口发送搜索词和固定查询类型，服务方可见请求 IP；所选市场、币种和账目均留本地，输入变化不自动联网，搜索词及响应候选不写入账目或备份。
- 基金资料查询仅由主动点击触发，向老虎社区公开基金目录发送完整 ISIN，服务方可见 ISIN 和 IP；目录未收录、缺字段或暂时失败时，既有招商及惠理官网可补充资料。不发送账户、账户币种、成本、持仓或备注，不携带凭证、不执行网页脚本；候选仅留在当前页面，用户确认后才填入身份草稿，不提供成交净值或自动收益。

### 🌍 体验

- **中英双语**：默认简体中文，可选择跟随系统 / 简体中文 / English，即时切换并保留已保存的语言选择；
- 浅色 / 深色 / 跟随系统主题，紧凑型移动端工具风格；
- Android **桌面小组件**提供快速记账、预算进度、收支趋势、净资产四个固定模板，跟随当前账本；应用内预览直接展示桌面原生布局的渲染结果。另有下拉快捷开关「快速记账」，以及每日记账、信用账户账期预算、账单日和还款日提醒；每个信用账户可查看下次日期提醒的日期、时刻和类型，未开启或暂无安排时明确说明；各账户可分别设置还款提醒日期（还款日当天或提前 1–30 天）和时刻，也可逐项继承全局设置；还款默认在还款日当天提醒，账单日提醒默认提前 3 天，两者分别设置。没有待还账单时也能先设置。「我的 → 设置 → 记账提醒」提供即时测试和「1 分钟后测试提醒」，后者用于验证账单与预算通知能否在后台送达；
- **账户记账确认提醒**：所有账户可预设收入/支出金额、分类、重复日期和时刻，自定义确认/取消按钮文字；切换账本仍提醒，确认才记入对应账户和账本，取消或不处理不记账。配置及日历缺失处理选择只存当前设备，换机后重新设置；
- 新用户引导：建首个账户、设本月预算，几步上手。

> 完整功能断言清单见 [`docs/acceptance-checklist.md`](docs/acceptance-checklist.md)。

## 🛠 技术栈

| 领域 | 方案 |
| --- | --- |
| 框架 | Flutter 3 / Dart 3（仅 Android） |
| 状态管理 | 单一 `ChangeNotifier` Controller + `InheritedNotifier` 注入，无第三方状态库 |
| 数据存储 | `sqflite`（账目类，含版本迁移）+ `SharedPreferences`（偏好类） |
| 国际化 | Flutter 官方 gen-l10n（ARB，中文模板 + 英文） |
| 备份加密 | `cryptography`（纯 Dart AES-GCM + PBKDF2-SHA256） |
| 云备份 | `dart:io HttpClient` 手写 WebDAV 客户端（PUT / GET / PROPFIND / MKCOL） |
| 图表 | 全部 `CustomPainter` 自绘（趋势 / 柱状 / 环形，带命中测试与数据气泡） |
| 平台能力 | `local_auth`（指纹解锁）、`flutter_local_notifications`（提醒）、`image_picker`（附件）、原生 `AppWidgetProvider`（桌面小组件）、MethodChannel 桥（SAF / 磁贴 / 更新检查） |
| 测试 | 按领域拆分的 widget / 单元测试（内存仓储）+ ffi 真实 SQLite、迁移矩阵、模型往返与仓储契约测试 |
| CI / 发布 | GitHub Actions：PR / `main` 执行 format + analyze + test 并构建不交付的 debug APK 门禁；推 `vX.Y.Z` 标签构建 release APK/AAB 并创建 GitHub 预发布（真机验收后手动提升为正式版） |

## 🚀 快速开始

**普通用户**：直接到 [Releases](https://github.com/LumiDesk/verifin/releases) 下载最新 APK 安装（Android 手机）。

**开发者**：

```bash
git clone git@github.com:LumiDesk/verifin.git
cd verifin
flutter pub get                      # 安装依赖（自动生成 l10n）
flutter run -d <android-device-id> --flavor github --dart-define=UNIFIED_DESIGN_PREVIEW=true  # Android 模拟器或真机预览
flutter analyze && flutter test      # 静态检查 + 全部测试
```

真机调试、缺失工具自动安装和隔离验收见 [Android 开发说明](docs/dev/android-development.md)。
整体样式评审的显式预览开关与验证方式见 [统一设计候选方案](docs/dev/unified-design-preview.md)；无参数构建保留旧布局用于回归，发布和验收构建显式开启统一排版。

Android 包名 `top.talyra42.verifin`。本地不构建交付 APK——正式安装包由 GitHub CI 生成。

## 📦 构建与发布

- 质量 CI（`.github/workflows/ci.yml`）在每个 PR 和每次 push 到 `main` 时执行格式检查、静态分析、全量测试、统一设计专项测试，并构建一个不交付的 `github` debug APK 作为 Kotlin / Manifest / 原生桥编译门禁。`integration_test/` 需要真实引擎，不在 CI 跑，按 [Android 开发](docs/dev/android-development.md) 在真机或本地模拟器手动执行。
`flutter build apk --release --target-platform android-arm64 --flavor github --dart-define=UNIFIED_DESIGN_PREVIEW=true` + `flutter build appbundle --release --flavor play --dart-define=UNIFIED_DESIGN_PREVIEW=true --dart-define=SELF_UPDATE=false` → 创建 GitHub **预发布**（APK 命名 `verifin-vX.Y.Z-arm64-短提交号.apk`，AAB 命名 `verifin-vX.Y.Z-短提交号.aab`；真机验收通过后由维护者手动提升为正式版与 Latest）。GitHub APK 的 Flutter 引擎面向 arm64，插件原生库仍可能包含其他架构，因此包体并非严格的单架构；极老 32 位设备缺少可运行的 Flutter 引擎。1.19.3 尝试的 `--split-per-abi` 试包收到手机启动白屏反馈，已恢复原打包方式，待真机日志定位后再评估瘦身。Play AAB 由 Google Play 按设备分发。release 开启 R8 代码/资源裁剪，反射依赖点由 `android/app/proguard-rules.pro` 的 keep 规则保护。
- **分发渠道 flavor（`github` / `play`）**：应用内自更新（下载 GitHub Release 安装包自动更新）只用于 GitHub 自分发的 `github` flavor；Google Play 政策禁止应用自下载 APK 更新，故 `play` flavor 移除 `REQUEST_INSTALL_PACKAGES` 权限并隐藏「检查更新」入口。**本地 Android 构建/运行需带 `--flavor github`。**
- 发版前先提升并提交 `CHANGELOG.md` 的 `Unreleased`，确认位于 `main` 且工作树完全干净；随后运行版本发布脚本：

  ```bash
  scripts/publish.sh patch   # macOS/Linux；也支持 minor / major / 显式版本号
  ```

  ```powershell
  ./scripts/publish.ps1 patch  # Windows/PowerShell 等价脚本
  ```

  脚本会更新版本号、提交、打标签并推送。若 fork 首次启用 Actions 时标签推送未产生运行记录，可在 GitHub Actions 的 `Flutter CI` 页面手动运行，并把 ref 选为同一版本标签；手动入口执行完全相同的检查与构建步骤。
- Release APK 使用项目内稳定 keystore（`android/app/verifin-release.jks`）签名，版本间可覆盖安装。

## 📁 项目结构

```text
lib/
├── main.dart            # 应用入口、根组件与生命周期编排
├── pages/               # 页面模块（首页 / 资产 / 看板 / 我的 / 交易 / 预算…）
├── app/                 # 模型、Controller、主题、图表、备份子系统、通用组件
├── l10n/                # ARB 文案（zh 模板 + en）与生成的 AppLocalizations
├── data/                # SQLite 数据层（建表迁移 + 仓储接口/实现）
└── local_storage/       # 偏好类 KV 存储适配（SharedPreferences / 测试 stub）
```

## 📚 文档

| 文档 | 内容 |
| --- | --- |
| [`docs/product.md`](docs/product.md) | 产品定位与数据策略 |
| [`docs/ui-guidelines.md`](docs/ui-guidelines.md) | UI 规范（Header、弹窗、金额展示、图表交互） |
| [`docs/acceptance-checklist.md`](docs/acceptance-checklist.md) | 功能验收清单 |
| [`docs/automation.md`](docs/automation.md) | 自动化接入（Intent 接口，配 Tasker 示例） |
| [`docs/dev/i18n-verification.md`](docs/dev/i18n-verification.md) | 多语言真机验证清单 |
| [`docs/dev/verifin-sample-backup.json`](docs/dev/verifin-sample-backup.json) | 可导入的测试备份：三个证券主账户均有 CNY / USD / HKD；原账户保留中远海能、GOOG / AVGO、腾讯及示例期权，第二账户包含国电电力、独立 GOOG、美元货币基金及空港币账户，第三账户三个币种均为零现金、空持仓、无交易；[固定金额与手动验收](docs/dev/sample-investment-template.md) |
| [`CONTRIBUTING.md`](CONTRIBUTING.md) | 贡献指南（上手路线 + 提交前检查清单） |
| [`AGENTS.md`](AGENTS.md) | 贡献与 Agent 开发规范（含代码规范·组件化） |
| [`docs/dev/components.md`](docs/dev/components.md) | 组件清单（写新组件前先查） |
| [`docs/dev/tech-decisions.md`](docs/dev/tech-decisions.md) | 关键技术决策与选型理由 |
| [`docs/dev/securities-trading-plan.md`](docs/dev/securities-trading-plan.md) | 证券交易与参考行情总体方案（股票/期权/历史依据已实现，参考行情限固定股票与基金来源） |
| [`docs/dev/investment-ledger-interaction-plan.md`](docs/dev/investment-ledger-interaction-plan.md) | 普通/投资账本类型、新增交易页签与证券账户详情整合；[当前实施记录](docs/dev/investment-ledger-interaction-implementation.md)、[开发任务与验收清单](docs/dev/investment-ledger-interaction-acceptance.md) |
| [`docs/dev/public-quote-research.md`](docs/dev/public-quote-research.md) | 主应用公开股票参考行情、默认关闭的启用流程、真实字段/时区依据与历史验证 |
| [`docs/dev/securities-trading-acceptance.md`](docs/dev/securities-trading-acceptance.md) | 博通专项流程 B01–B08、证券全面验收 A01–A23 与金额基准（待开发后执行） |
| [`docs/dev/known-limitations.md`](docs/dev/known-limitations.md) | 已知限制与技术债台账 |
| [`docs/dev/multi-currency-design.md`](docs/dev/multi-currency-design.md) | 多币种与离线汇率设计、实现结果及验收记录 |
| [`docs/dev/feedback-system.md`](docs/dev/feedback-system.md) | 应用内轻提示组件、操作结果、队列与迁移规范 |

## ❤️ 支持项目

Veri Fin 是一款**完全免费、无广告、不商业化你数据**的应用，我不会为了「给赞助者奖励」而做会员特权或数据变现——那会违背这个项目的初衷。所以这里没有专属功能、没有解锁内容、没有实物，你赞助的就是这款干净的软件本身能继续活下去。

如果它帮到了你，也认同「工具该服务用户、而不是收割用户」，欢迎请我喝杯咖啡 ☕，你的每一份支持都会变成 Veri Fin 的下一次更新。当然，继续免费用、点一颗 ⭐、提 Issue 反馈，同样是对我最好的支持。

<a href="https://afdian.com/a/talyra42"><img src="https://img.shields.io/badge/在爱发电支持 Veri Fin-946ce6?style=for-the-badge&logo=buymeacoffee&logoColor=white" alt="在爱发电支持 Veri Fin" /></a>

> 爱发电主页：https://afdian.com/a/talyra42

## 📄 许可证

Veri Fin 是自由软件，基于 **GNU 通用公共许可证 v3.0 或更高版本（GPL-3.0-or-later）** 发布，完整条款见 [`LICENSE`](LICENSE)。

> Copyright (C) 2026 Talyra42
>
> This program is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version.
>
> This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.

---

<div align="center">

如果这个项目对你有帮助，欢迎点一颗 ⭐，或到[爱发电](https://afdian.com/a/talyra42)请我喝杯咖啡 ☕

</div>

开发界面前请阅读 [统一设计与交互规范](docs/design-system.md)。材质自 2026-09-10 起统一为不透明实色：无磨砂玻璃、无方向高光、无背景渐变。

v1.16.0 起发布包包含统一设计。复现手机外观时，Flutter 运行/构建命令附加 `--dart-define=UNIFIED_DESIGN_PREVIEW=true`（该参数只控制布局密度与排版）；Android 同时指定 `--flavor github`。CI 与本地验收统一使用 Flutter **3.47.2**；真机命令见 [Android 开发与环境自动补齐](docs/dev/android-development.md)。正式更新仍须通过 CI 发版。

开发与评审仅使用 Android；Web 工程及浏览器适配已移除。规范入口为 [AGENTS.md](AGENTS.md)，架构导览见 [docs/dev/architecture.md](docs/dev/architecture.md)。
