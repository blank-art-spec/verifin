# 组件清单（Component Registry）

2026-11-09 公开参考行情：

| 组件或函数 | 位置与约定 |
| --- | --- |
| `NasdaqOptionQuoteAdapter` / `NasdaqOptionQuoteTransport` | `app/investments/nasdaq_option_quote_adapter.dart`；固定匿名官方详情入口，根右补连字符到六位；已明确的 .A/.B 标的可匹配去点后的根，路径仍用真实标的。stocks 成功且明确 data=null 时仅补查一次 etf，完整代码核对两侧报价；共用每批 20 合约、3 并发、15 秒/512 KiB，时间未知显式标记，失败回手填，不猜乘数 |
| `matchesUsOptionUnderlying` / `UsOptionUnderlyingMismatchException` | `app/investments/us_option_symbol.dart`；普通根精确匹配，明确 .A/.B 标的允许去点根；不从裸根猜点号。`allowAdjustedRoot` 仅用于已保存合约沿用人工数字调整根关系；独立错配异常使表单阻止查询和保存，不能作为非标准手填格式静默忽略 |
| `MarketQuoteRequest.usOptionSymbol(symbol, {underlyingSymbol})` | `app/investments/market_quote.dart`；可选标的只来自已选、手填或已有合约，与完整标准代码共同校验，不改证券身份或猜乘数。`OptionEditorPage` 的本地补全、查询及保存共用此入口，排除空白和未手改的自动生成标的；明确 BRK.B/BRKB 关系可查询并保存，裸根仍不推断点号 |
| `tencentMainlandExchangeForSymbol` | `app/investments/tencent_mainland_symbol.dart`；搜索与行情共用六位代码路由：沪市 6、深市 0/3 股票及北交所 920，基金号段交给下方 helper；其他号段返回 null。路由不认证品种，仍须验证来源身份、市场和币种；北交所行情须市场码 62 且字段 61 为 GP |
| `isTencentMainlandExchangeFundSymbol` | 同文件；沪市仅 501/502、506000–506099、510–513、515–518、520500–520999、526/530/551、560–563、565–567、581/587–589，深市仅 15–18 六位基金候选号段。搜索类别与行情字段 61 另须明确 ETF/LOF；519、521–524、580/582 非交易或权证代码不接受，也不新增封闭式基金、REIT 或不明品种。成交价只用于股票/ETF 入口，不替代基金申购 NAV；号段依据见[来源记录](public-quote-research.md) |
| `MarketQuote.sourceTimeUnknown` / `InvestmentPriceFact.sourceTimeUnknown` | 显式未知仅对期权正成交价开放；来源时间可空、抓取时间独立，UI/缓存/历史依据不补造时间；历史事实随 JSON v18 保存 |
| `MarketQuoteAdapter.retainQuotesOnFailure` | 默认保留原来源缓存；Nasdaq 为 false，只让本次失败合约缓存失效并通知资产更新，手填账务不改 |

2026-11-08 基金手动资料与通用 ISIN 查询，范围及 Android 待验收项见[基金金额与结算](fund-amount-settlement.md)：

| 组件或函数 | 位置与约定 |
| --- | --- |
| `FundSecurityEditorPage` | `pages/fund_security_editor_page.dart`；当前实际币种账户的基金身份草稿，复用本地 `InvestmentSecurityAutocomplete`、`EntryEditorSurface` 与返回保护；联网结果用独立候选卡展示原名、ISIN、份额类别、币种及来源 URL，显式确认才填入。缺字段或币种不符禁止采用，所选市场不由 ISIN 推断。只返回 `StockSecurity`，最终由 `FundEntryPage` 随申购/已有持仓基准保存；取消零落库，异步响应按草稿、账本及页面上下文作废 |
| `FundIdentityCandidate` | `app/investments/fund_identity_candidate.dart`；查询会话内的来源身份，与已保存 `StockSecurity` 分离；缺失份额类别或币种保持未知，`hasCompleteIdentity` 校验完整性，`toSecurity(market:)` 只在用户确认后按所选市场生成草稿；不入账目、备份或行情缓存 |
| `searchInvestmentFunds(query, {market, currencyCode})` | `app/veri_fin_controller.dart`；返回 `List<FundIdentityCandidate>` 的主动查询入口，可经 `create(fundSecuritySearchClient:)` 注入；查询不按账户市场/币种过滤，不传账户或持仓、不写账目/行情缓存/偏好，失败只记录错误类型，由页面反馈并保留手填资料 |
| `FundSecuritySearchClient` / `FundSecuritySearchTransport` | `app/investments/fund_security_search.dart`；复用 `SecuritySearchTransport` / `SecuritySearchResponse`，向老虎社区 `/FUND/{ISIN}` 发送裸 ISIN，不限制基金公司；核对响应 `code`、`symbol` 与来源名称。既有招商/惠理官网仅补充目录未收录、缺字段或出错的身份。总时限十秒、每响应 768 KiB，匿名请求、不重定向、不执行脚本、不采用价格；目录可见 ISIN/IP，账户币种与账目不外传 |
| `isValidFundIsin` / `FundSearchInvalidIsinException` | 同文件；校验完整十二位 ISIN 形状及 Luhn 校验位，不限制国家前缀；输入错误在联网前返回独立异常，与来源 HTTP、超时和资料结构变化区分 |
| `supportsFundAmountWorkflow` | `app/investments/fund_workflow_math.dart`；判断明确基金品种、无期权规格及香港/内地市场，复用两地 UTC+8 纯日期边界；调用方仍校验账户币种。与 `supportsCmsDealNavAccrual` 的指定 CMS B 类规则、行情适配器的净值覆盖分别判断 |

2026-11-05 多项证券期初，行为见[股票阶段记录](securities-stage02-implementation.md)
及[期权阶段记录](securities-stage03-implementation.md)：

| 组件或函数 | 位置与约定 |
| --- | --- |
| `InvestmentSetupPage` | `pages/investment_setup_page.dart`；统一账户现金、生效时间、融资与可增删编辑的多证券期初草稿列表，复用 `EntryEditorSurface` 处理退出及保存保护；最后一次提交才启用账户 |
| `InvestmentOpeningHolding` / `composeInvestmentOpening` | `app/investments/investment_opening_draft.dart`；内存草稿与纯组装入口，分别保留证券、方向、数量、总成本、参考价及可选期权标的／冻结额；重复方向、合约、报价及冻结额冲突不静默覆盖，调用既有投影核验 |
| `investmentOpeningMarginEvents` | 同文件；将每合约明确冻结额转成期初时刻的零资金 `optionMargin` 核对事实，拒绝无对应期权持仓的冻结额；供预览与原子启用共同使用 |
| `StockEditorPage.openingPortfolio` / `OptionEditorPage.openingPortfolio` | 原表单的期初草稿模式；可通过 `openingHolding` 编辑列表条目，保存只返回 `InvestmentOpeningHolding`，不调用买入／开仓保存；股票按单位成本换算，期权直接录入总成本 |

2026-11-04 资产列表金额：`accountListBalanceStyle(context:, includeInAssets:)`
位于 `app/common_widgets_panels.dart`，供主账户卡片与 `AccountSectionCard` 的普通账户行共用。
使用 `titleMedium`（14sp）/ w600 和主题 `onSurfaceVariant`，不计入资产的普通账户保留弱化色；
金额格式与正负号沿用现有 helper。`accountBalanceColor` 继续服务账户选择器和投资盈亏的语义色。

2026-11-03 行情排版与证券代码候选，行为和验证边界见[实施记录](investment-ledger-interaction-implementation.md)：

| 组件或函数 | 位置与约定 |
| --- | --- |
| `InvestmentSecurityAutocomplete` | `app/investments/investment_security_autocomplete.dart`；复用 `InvestmentInputField`，通过 `OverlayPortal` 管理安全区及键盘感知的候选浮层，调用方持有文本控制器，组件释放自己的焦点及滚动资源；实色、受输入宽度和可用高度限制的可滚动候选，代码及名称完整换行，保留手填及身份只读约束，支持主动展开及上下键/回车/Esc |
| `InvestmentSecuritySuggestion` / `collectInvestmentSecuritySuggestions` / `matchInvestmentSecuritySuggestions` | `app/investments/investment_security_suggestions.dart`；按账本、币种、市场和品种收集本地身份，当前账户优先，市场/品种/忽略大小写的原代码去重；代码或名称包含匹配。后备参考价只能来自当前账户，期权不混入股票/基金候选 |
| `searchInvestmentSecurities(query, {market, currencyCode})` | `app/veri_fin_controller.dart`；页面主动身份查询的公共入口，可经 `create(securitySearchClient:)` 注入测试客户端；只返回候选、不写账目或偏好，失败仅记录不含搜索词的错误类型，由页面反馈并保留草稿 |
| `SecuritySearchClient` / `SecuritySearchResponse` / `SecuritySearchTransport` / `SecuritySearchTransportFactory` / `TencentSecuritySearchTransport` | `app/investments/security_search.dart`；主动检索公开身份的有界客户端及可注入传输，固定 HTTPS `smartbox.gtimg.cn/s3/`，只发送 `q` 和 `t=all`，市场/币种在本地筛选；总时限 10 秒、响应 64 KiB、最多 20 项，不重定向、不执行响应脚本、不查询价格或写账目。内地股票接受 GP-A 系列，基金须同时命中交易号段 helper 与 ETF/LOF 类别，交易所还须符合共享路由；拒绝基金 `KJ`、指数 `ZS`、权证 `QZ`。美股接受来源 oq/n/am/ps 的 GP 身份；`GP` 仍可能含 ETF、单位或认股权证，须核对名称与品种，不提供基金 NAV 或期权合约规格 |
| `MarketQuotesPage` | `pages/market_quotes_page.dart`；已有组合时展示账户副标题、联网与刷新设置、来源状态、持仓参考行情分组，价格与时间复用标准明细行及 `InvestmentQuoteDetails`。`InvestmentPage` 在尚无证券时也保留行情入口；有效账户无组合时显示标题、返回及 `marketNoSecurities` 空态，不创建组合或联网；已有组合且证券资料为空使用同一文案，历史资料仍在但无可展示持仓时用原 `marketEmptyHoldings`；真实账户失效另显示失效原因 |

2026-11-02 账本类型与证券账户交互，行为及验证进度见[实施记录](investment-ledger-interaction-implementation.md)：

| 组件或函数 | 位置与约定 |
| --- | --- |
| `LedgerBookType` / `LedgerBook.bookType` | `models/ledger_book.dart`；普通/投资类型独立于名称、账户与持仓，默认普通，随 SQLite v29 / JSON v16 保存 |
| `createLedgerBook` / `changeLedgerBookType` | Controller 可靠创建/修改类型，等待落库后更新内存；账本已创建但设备指针失败时保留账本并明确提示 |
| `startQuickEntry(context:, longPress:)` | `pages/quick_entry.dart`；首页、交易列表及 Android 通用快捷入口共用，先处理 AI 偏好，手动再按账本类型分流 |
| `TransactionEntryPage` | `pages/transaction_entry_page.dart`；手动新建专用双页签，默认投资，目标账本固定；真实币种账户与股票/期权/基金操作各自保留会话 |
| `EntryEditorSession` / `editorDraftSnapshot` | `pages/entry_editor_session.dart`；仅内存的草稿修改/保存协议与快照；保存当前、成功只读、防重，隐藏草稿也参与退出判断 |
| `EntryEditorSurface` | 同文件；独立页面时提供 Scaffold 和 Guard，嵌入时只保留领域内容；保存中阻止输入、聚焦及退出，不复制业务保存逻辑 |
| `openAccountDetails(context:, accountId:/parentId:)` | `pages/account_navigation.dart`；父账户汇总、已初始化证券详情、普通详情集中分流，两种 ID 只能传一种，失效引用不回退首账户 |
| `AccountInformationSection` / `AccountFundingSection` | `pages/account_information_section.dart`；证券页只读资料及普通资金流水，编辑复用 `AccountDetailPage(editingOnly: true)`；资金腿不重复记普通流水 |
| `createSecuritiesAccount` | `pages/securities_account_creation.dart` 为导航 helper；Controller 同名命令位于 `veri_fin_controller_securities_accounts.dart`，原子保存资料、必要主账户和明确期初组合 |
| `saveSecuritiesAccountAggregate` | `LedgerRepository` 同步主账户、真实币种账户和投资组合的最终集合；SQLite 串行事务成功后才更新差分快照，内存实现遵守同一契约 |

2026-10-29 历史依据精度：`investmentRevision` 在副本中按既有 SQLite 毫秒及本地表达
规范锚点和普通交易的行时间，避免冷读的微秒/UTC 文本变化使投资依据失效；不修改账目对象
或普通账户余额边界。来源/审计 JSON 保留原文；无时间碰撞的有效本地毫秒摘要不变。
旧导入同毫秒多条核对时另摘要实际采用 ID，选择改变会失效，不伪造修复旧失效快照。

2026-10-29 基金收益归属：`FundAccrualRule` 在确认中保存 `dealNavDate` 或兼容的
`explicitStartDate`，默认省略旧规则字段。`supportsCmsDealNavAccrual` 严格限制已核实的
HK/USD 基金 B 类；`hongKongFundDayEnd` 提供纯日期的香港日报末截点，不代表实际收市时刻。
`fundSubscriptionEffectiveAt` 为所有投影、在途和界面状态的统一生效入口。
`FundReferenceDay.profitFromDate` 保存前一公开净值日期，`subscriptionAdjustment` 只解释
已包含的申购费用与结算差额。`FundReferenceHistorySection` 显示真实区间，不补周末或重复加减。
`FundEntryPage` 新 CMS 确认默认成交净值规则，旧订单明确重核后才能切换；其他基金沿用旧规则。

2026-10-28 基金诊断研究与参考历史：

- `StockSecurity.type` / `isFund` / `isStock` 明确股票、基金与期权边界；基金份额使用独立 `fund` 身份。`StockMarket.label(fund: true)` 使用基金地区称谓，交易编辑保留品种并拒绝未经支持的融券/拆股。
- `CmsFundQuoteAdapter` / `CmsFundHttpQuoteTransport` 固定匿名 POST 招商官方净值，只支持香港 USD 的 B 类 `HK0001039582`；20 身份、15 秒、512 KiB，最新摘要与完整历史一致性校验，保留 `approved: false` / `researchOnly: true`。沿用现有刷新、缓存与用户联网开关；2026-11-04 起主应用固定装配，见[基金研究](cms-fund-api-research.md)。
- `FundNavPoint` / `FundNavHistory` 保留有界、精确文本、真实净值日期的公开序列；`MarketQuote.dateOnly` 与 `InvestmentPriceFact.dateOnly` 区分纯日期和时刻，`formatQuoteTime(dateOnly: true)` 不换设备时区或补午夜。`InvestmentQuoteDetails(dateOnly: true)` 显示“净值日期”。
- `buildFundReferenceHistory` 是只读纯计算入口，按各净值日日末真实份额、现金和可用历史依据派生 `FundReferenceDay`；缺其他证券同日价不借今日价回填，首个基准或转移当期收益未知。Controller 公共读取 `fundReferenceHistoryFor` 不写流水或权威快照。
- `FundReferenceHistorySection` 接收账户、证券和派生序列，复用标准指标与交互折线展示基金市值/完整账户历史及净值日明细；默认最近 20 点，可展开全量。公开历史只随设备行情缓存保存，账务修改后重新计算。

2026-10-22 通用多币种主账户扩展：

| 组件/函数 | 入口与约定 |
| --- | --- |
| `AccountType.supportsCurrencyChildren` | 区分银行/证券/信用的父子能力与 `supportsCredit`；不能由主账户关系推导信用能力 |
| `accountParents` / `parentForAccount` / `accountParentsForType` | Controller 只读主账户入口；按账本与类型限定关联候选，`creditAccounts` 仍只列信用主体 |
| `accountsForParent` / `entriesForParent` | 读取真实币种账户和合并去重流水；父 id 不可直接记账 |
| `ensureCurrencyChild` / `enableCurrencyChildren` | 新增币种或显式为旧独立账户建主账户；原子保存，零新增流水；保留既有 id 与原币余额 |
| `saveAccountParentDraft` / `parentAccountBalances` | 保存公共资料、普通主体的展示币种并估值；普通主体不允许信用配置，缺率不显示部分合计 |
| `CreditAccountDetailPage` / `CreditAccountEditorPage` | 沿用既有页面骨架与历史类名，普通主体隐藏还款/额度/账期，展示主币种设置与币种子账户 |
| `showAccountPickerSheet(includeCreditParents: true)` | 历史参数名保持兼容；银行、证券与信用主账户均去重展示，记账按币种解析，转账仍选真实子账户 |

2026-10-18 父子账户与折算扩展：

| 组件/函数 | 入口与约定 |
| --- | --- |
| `VeriPage.missingCurrencies` | 统计页传入缺失币种时显示不完整汇总提示，布局仍沿用页面容器 |
| `showAccountPickerSheet(includeCreditParents: true)` | 普通记账每个信用主体只展示父账户，隐藏其币种子账户；父行复用 `_AccountPickerRow`，与无账户/普通账户对齐，当前子账户映射父行选中态。次级「入账账户」限定当前主体并传 `showCreditChildren: true`，可显式选币种或点父行恢复自动匹配。返回 `creditParentPickerPrefix` 哨兵后须解析真实子账户，不得把哨兵 ID 落账；默认的扣款/转账选择仍用具体账户 |
| `CreditAccountDetailPage` | 父账户统一估值；右上角「＋」选择未创建币种并复用 `ensureCreditCurrencyChild`；`VeriSegmentedControl` 互斥选择最近 20 条（默认）/全部/支出/收入 |
| `CreditRepaymentPage` | 父账户范围选择复用 `VeriAnchoredChoice<CreditRepaymentScope>`；原币分配、来源选择、补齐参考额、整批编辑/撤销；日期与时分保存到同批所有记录，编辑保留原精度 |
| `showEntryDatePicker` / `showEntryTimePicker` | `pages/sheets.dart`；记账与还款共用。改日期保留时分秒；确认时间精确到分钟；取消返回 null，不修改草稿。可选 `onClear` 在原生弹窗“取消”左侧加入清除，关闭弹窗后单独通知调用方；入账日期/时间和普通记账时间启用，必填日期及还款保持原行为 |
| `showTimeOfDayPicker` | `pages/sheets.dart`；共用系统时分选择器，入账时分及提醒时分复用。取消返回 null；可在取消旁加清除操作，按业务传入名称（如“恢复默认”），回调只修改调用方的草稿 |
| `formatReminderTime` | `app/reminder/reminder_settings.dart`；把全局或账户的本地时分格式化为列表统一使用的 `HH:mm` |
| `normalizeCreditHierarchy` | `app/credit_hierarchy.dart`；明确名称的历史子账户幂等归并；冲突 ID 返回供界面复核 |
| `withCaptureSource` / `CaptureEvent.confirmedWith` | `app/auto_capture/capture_parser.dart`、`app/models/auto_capture.dart`。收支和还款复核共用，按指纹保留交易来源证据，将原事件关联到已确认交易及其账本 |
| `creditExpenseBelongsToStatement` | `app/credit_card.dart`；部分还款验证遵循银行明确归期，否则以入账日（未填则消费日）匹配正式账单周期；账单日当天的自动归期仍进入下一期 |
| `creditStatementOverview` / `buildCreditCycleOverview` | `app/credit_card.dart`；主体内购汇按两端实际金额转移无正式账单覆盖的原币债务；主体已出账流水待还逐笔优先明确参考额，否则按 `now` 有效汇率换算，关联到账退款独立折算，部分还款保留剩余原币比例、结清无尾差，正式快照优先。子账户概览传入 `internalAccountCurrencies`，待还与未出账保持账户原币 |
| `projectStatisticsCurrency` | `app/statistics_currency.dart`；明确参考额优先、否则最新汇率，重算退款净额并返回缺失币种；只读投影，不覆盖原始交易 |
| `FrankfurterClient` | `app/frankfurter_client.dart`；只发送币种/日期，校验币种、正数日汇率、严格 YYYY-MM-DD、超时和体积；观察日不得晚于当前瞬间 UTC+14 日期，历史查询另不得晚于请求日。UTC+14 是应用的全球未来日期上界，不代表供应方时区；来源日期的既有本地载体和生效口径不变。可注入 clock/clientFactory，由 Controller 合并并落库 |

Veri Fin 已有的**可复用 widget / 弹窗 helper / 对话框 / 纯函数**目录。**写任何新组件、弹窗、格式化或计算之前，先在本表查一遍有没有现成的**：命中就复用或参数化扩展，不要新建变体、不要复制粘贴脚手架。规范见 `AGENTS.md` 的「代码规范 · 组件化」一节。

> 行号为编写时快照，可能随重构漂移；**以符号名为准**（IDE 里搜名字即可）。新增/重命名可复用件时，请同步更新本表。

调用约定速记：
- 底部弹窗一律经顶层 `show*Sheet(context, ...)` 函数打开（内部封 `showModalBottomSheet` + 统一 chrome），**不要**在页面里裸包 `showModalBottomSheet`。
- 「取消 / 未选」一律返回 `null`；账户「无账户」返回 **id 为空串的哨兵 `Account`**；分类特殊项用命名常量 `categoryPickerAll` / `categoryPickerTopLevel`。
- 需要触感（`hapticsEnabled`）的组件由 helper 内部从 `VeriFinScope` 取，调用方不手传。
- 应用内短反馈统一走 `VeriFeedbackHost.of(context)` / `VeriFeedbackController`；调用、队列和迁移规则见 `feedback-system.md`，新代码不得增加旧式 Material 横条。

---

## 族 1 — 布局脚手架 / 页面容器

`BudgetRingPainter` 仅保留 value/trackColor/progressColor，使用原常规渐变环；不再提供玻璃参数。

**表面材质（2026-09-10 起）**：`VeriGlassSurface` / `VeriGlassBackdrop` / `VeriMaterialScope` /
`VeriGlassLightPainter` / `VeriNavigationGlassLens` 与其 Shader 已全部删除。
卡片、导航、快捷按钮、菜单与弹层一律用不透明实色：
`VeriCard`（`common_widgets_scaffold.dart`）走 `veriContentSurfaceColor(brightness)` + 圆角 + 细描边；
页面背景取 `scaffoldBackgroundColor` 的画布纯色；弹层由 `sheets.dart` 的 `_showVeriModalSheet`
统一为实色表面 + 顶部圆角 + 内置拖拽把手，外部仍使用各领域 `show…Sheet`。
**禁止**为了「做质感」重新引入 `BackdropFilter`、`ImageFilter.blur`、片元着色器滤镜或整屏渐变。
历史实现与排查记录见 git 与 `docs/dev/glass-material-preview.md`。

`OnboardingGate`（`onboarding_page.dart`）位于 PrivacyConsentGate / AppLockGate 内部，完成引导前不构建首页。

`VeriPage`、`VeriHeader` / `PageHeader` 与 `VeriCard` 支持显式 `compact` 参数。
开启设计预览时所有公共骨架默认 compact=true：16dp 页边距、56dp Header、16dp 卡片圆角，默认内边距
横向 14dp、纵向 12dp；`VeriCard.padding` 显式传入时仍优先。默认构建仍保持已发布几何参数；候选构建的管理页、设置页和根页面不再分两套密度。

> **新建页面的标准骨架与头部对齐规则见 `docs/ui-guidelines.md`「顶部 Header 与页面骨架」**：`Scaffold > SafeArea > VeriPage > ListView(padding: fromLTRB(14,8,14,…))` + `VeriHeader`；`VeriHeader` 自身无横向内边距，头部缩进全靠外层 padding，带固定页脚的页面须单独给头部套 `Padding(fromLTRB(14,8,14,0))`。

| 名称 | 类型 | 位置 | 用途 |
|---|---|---|---|
| `VeriPage` | Widget | `common_widgets.dart` | 纯色背景 + 居中 + `maxWidth` 约束的页根容器 |
| `VeriCard` | Widget | `common_widgets.dart` | 统一圆角/描边/阴影卡片，可点击（`quietTap` 长按吞噬变体） |
| `VeriHeader` | Widget | `common_widgets.dart` | 页眉（标题+副标题+返回+actions，最小高度 52、候选构建 56；用最小高度而非固定高度，系统字号放大时两行标题不会被裁掉） |
| `PageHeader` | Widget | `common_widgets.dart` | `VeriHeader` 的薄封装（单 trailing）；`subtitle` 为 `String?`，`null` 时整行不渲染；副标题里带「单位：x」必须用 `currencyUnitSubtitle`（族 7）——隐藏单位且无上下文时它返回 `null`，直接传进去即可整段省略 |
| `VeriRootNavigation` / `VeriRootNavigationBody` / `VeriNavigationDestination` / `veriRootPageListPadding` | Widget / 值类 / 布局 helper | `root_navigation.dart` | 四个根页面的**停靠底栏**：整宽、不透明、贴底，底色铺到屏幕最底（含系统导航条背后，否则会分成两块）。条目由 `VeriBottomBar`（`veri_bottom_bar.dart`）绘制，**未选中用 `destination.icon`（线框）、选中用 `selectedIcon`（填充）**，中文标签常显。**记账按钮不在底栏内**——由 `shell.dart` 放在 body 右下角浮动（自绘 `Material`+`InkWell`，因为 `FloatingActionButton` 会吞掉长按，而长按要走 AI 记账）。**安全区**用 `SafeArea(minimum: 12, maintainBottomViewPadding: true)` 取 `max(系统留白, 12)`：系统留白可能是 0，不给下限条目会贴边；`maintainBottomViewPadding` 让键盘弹起时底栏不跳 |
| `VeriBottomBar` / `VeriBottomBarItem` | Widget / 值类 | `veri_bottom_bar.dart` | 底栏条目绘制：切换时两条圆弧扫过、两枚圆点飞过，图标由灰渐变为品牌色并轻微摆动。**抄写自 `bottom_bar_matu` 1.5.0 并在本项目内修复后自持**（依赖已移除）；原库的四处缺陷——父级每次重建都重置图标 State、进度 forward/reverse 往返断档、旋转方向判断恒为 false、延迟 200ms 才回调 `onSelect`——逐条记在源文件头注释里。选中态完全由 `selectedIndex` 驱动并同步更新，`onSelect` 每次点击恰好一次 |
| `VeriFeedbackHost` / `VeriFeedbackController` / `VeriFeedbackRequest` / `VeriFeedbackResult` | 根级 Widget / Controller / 模型 | `feedback.dart` | 跨路由应用内轻提示：内容自适应宽高与三行正文（`error` 六行）、四条可见栈、优先级等待队列、2/4/8 秒与常驻、单操作 Future 结果、显式去重、前后台暂停；完整规范见 `feedback-system.md` |
| `SectionTitle` | Widget | `common_widgets.dart` | 区块标题 + 可选 trailing |
| `EmptyState` | Widget | `common_widgets.dart` | 空状态（图标+标题+描述+可选 `action` 操作入口） |
| `HeaderAction` / `HeaderTextAction` / `HeaderInline` / `VeriSectionAction` | Widget | `common_widgets.dart` | 页眉动作族（图标钮/文字钮/宽度约束/填充色小图标钮）；需要弹出操作菜单时使用 `VeriAnchoredMenuButton` |
| `VeriAnchoredMenuAnchor` / `VeriAnchoredMenuButton` / `VeriAnchoredChoice<T>` / `VeriMenuItem` / `VeriMenuDivider` | Widget / 菜单模型 | `common_widgets.dart` | Veri Fin 锚点菜单：图标、标题、副标题、分割线、选中/禁用态、根/默认子菜单/单项子菜单独立宽度、从点击行原位展开的容器变换，以及缩放/压暗但不丢失的完整祖先卡片栈；任意触发器用 `Anchor`，Header 图标入口用 `Button`，2–8 项静态受控单选优先用 `Choice`；完整用法见 [anchored-menu.md](anchored-menu.md) |
| `SaveHeaderAction` | Widget | `common_widgets.dart` | 全屏编辑页统一保存动作；固定软碟语义的 `Icons.save_outlined` 和本地化 tooltip，支持禁用态 |
| `SortModeHeaderActions` | Widget | `common_widgets.dart` | 管理页显式排序模式的统一 Header 动作；普通态进入排序，排序态提供取消与软碟保存，未改动时禁用保存 |

## 族 2 — 图标渲染（统一入口，勿绕过）

| 名称 | 类型 | 位置 | 用途 |
|---|---|---|---|
| `CategoryIconBox` | Widget | `common_widgets.dart` | **分类图标带色块盒**（自动区分内置图标 / `emoji:` 前缀） |
| `CategoryGlyph` | Widget | `common_widgets.dart` | 分类裸字形（无背景，Chip/内联用） |
| `AccountIconBox` | Widget | `common_widgets.dart` | 账户图标统一渲染入口：通用/品牌均为 SVG，固定纯白底、10% 内边距与 8% 黑色描边；未知 code 回退钱包 SVG，不走 Material 图标分支 |
| `VeriIconBox` | Widget | `common_widgets.dart` | 通用色块图标盒（给定 `IconData`） |
| `iconForCode` | 纯函数 | `icon_catalog.dart` | code→`IconData`（**底层，渲染点勿直接调，走上面的盒子**，否则 emoji 会回退成钱包图标） |
| `isEmojiIconCode` / `emojiOfIconCode` / `emojiIconCode` | 纯函数 | `icon_catalog.dart` | emoji 图标编解码 |
| `iconLabelForCode` | 纯函数 | `icon_catalog.dart` | 图标 code→本地化名称 |

## 族 3 — 账户相关

| 名称 | 类型 | 位置 | 用途 / 关键点 |
|---|---|---|---|
| `showAccountPickerSheet` | Sheet 函数 | `sheets.dart` | 账户选择弹窗（图标+余额+卡号后四位）；**按当前资产视图模式分区**（类型视图=按 `AccountType`，分组视图=按分组+未分组，分区/区内顺序复用 `sortedAssetSections`/`sortedAccountsForAssetSection`，随备份还原）；`noneLabel` 非空时列首加「无账户」→ 返回 **id 为空串哨兵 `Account`**；`allLabel` 非空时列首加「全部」→ 返回 **id 为 `accountPickerAllId` 哨兵 `Account`**（筛选场景）；取消返回 `null` |
| `showAccountIconSheet` | Sheet 函数 | `sheets.dart` + `account_icon_picker.dart` | 账户图标选择；按通用、支付、信用、投资理财、卡组织、跨境与数字账户、银行分组网格浏览，支持中英文名、简称和机构缩写搜索 |
| `confirmDeleteAccount` | Dialog 函数 | `sheets.dart` | 删账户流程（有流水→隐藏/删除三选；级联提示停用周期规则）；返回命令是否完成，由带 Guard 的调用页统一退出 |
| `CardNumberFields` | Widget | `common_widgets.dart` | 完整卡号 + 后四位输入组，含「后四位跟随卡号」开关（信用卡/储蓄卡录入用）；**受控**：`follows`/`onFollowsChanged` 由调用方持久化（`Account.cardLast4Follows`），组件不自行反推 |
| `showCardNumberDialog` | Dialog 函数 | `sheets.dart` | 编辑完整卡号+后四位+跟随开关，返回 `({number, last4, follows})?`（内部用 `CardNumberFields`，后四位以 `cardLast4Of` 归一化） |
| `CreditRepaymentPage` | 页面 Widget | `credit_repayment_page.dart` | 信用卡和信用支付统一还款页。手动还款按范围预填各币种待还，支持选择扣款账户、无账户还款和跨币种实际扣款。`fromCapture` 复核单条还款通知，可选择还入的币种子账户，按通知或已入账交易预填。确认时由 `recordCreditRepaymentBatch` 原子保存交易、账单分配与相关采集事件 |
| `BillingStatementsPage` / `BillingStatementDetailPage` | 页面 Widget | `billing_statements_page.dart` | 正式信用账单列表、新增与详情；详情分别展示原账单金额、实际还款、出账后退款冲抵和当前待还，退款行可回到原消费，并可在不低于已有还款分配的前提下修正历史实际已还基线 |
| `resolveEntryFieldProvenance` | 纯函数 | `entry_provenance.dart` | 从同笔交易的多条来源证据分别解释发生时间、记账日、金额及商户；日期精度低的账单不能覆盖实时通知时分，金额冲突时不宣称已核准 |
| `CreditAccountEditorPage` | 页面 Widget | `credit_account_editor_page.dart` | 编辑信用主体名称、机构、共享额度、账单日、固定日/账单后天数还款规则与账期预算；账户详情的共享配置统一进入此页，保存时主体与子账户兼容镜像原子落库（外币子账户不复制无币种标识的旧额度字段） |
| `AutoCapturePage` / `AutoCaptureRulesPage` / `AutoCaptureRuleEditorPage` | 页面 Widget | `auto_capture_page.dart` | 自动采集权限与高置信度开关、原生链路诊断（系统授权 / NLS 实时连接 / 原生开关 / 最近通知提取·过滤·入队结果）、今日捕获/识别及最近捕获时间、最近未落账事件安全回放、待确认/疑似重复/自动入账纠错，以及本地确定性规则管理；系统通知/短信原文不直接写交易 |
| `NotificationTextExtractor` / `NotificationLogText` | Android 原生只读提取器 / 日志结果 | `android/app/src/main/kotlin/top/talyra42/verifin/NotificationTextExtractor.kt` | `extract()` 保留识别字段顺序及缺正文兜底行为；`extractForLog()` 独立合并标准字段、各自定义布局中包括按钮/时钟控件在内的可见文字与通知操作标题，提供长度/遍历受限或读取失败的完整性标记；来源许可后调用，日志补文不改变金融过滤、事件指纹、队列输入或入账规则 |
| `NotificationCaptureLogPage` / `NotificationCaptureLogEntry` / `NotificationCaptureLogBatch` | 页面 Widget / 诊断模型 | `notification_capture_log_page.dart` / `platform_bridge_auto_capture.dart` | 原生通知捕获日志的 3 天倒序分页、刷新/重试、正文展开选择及部分内容/旧记录提示、独立清空；经 Controller 读取，允许来源即使未通过金融过滤也保存最多 65,536 字符正文，未允许来源只存状态；仅展示原生阶段及日志完整性，已入队不表示解析或入账成功，不重跑解析或修改账目；入口位于自动采集页 |
| `notificationCaptureStageLabel` / `notificationCaptureOutcomeLabel` | 文案映射函数 | `notification_capture_log_page.dart` | 实时诊断与历史日志共用的原生阶段/结果本地化；未知代码不显示成功，不把原生入队结果当作最终入账结果 |
| `AttentionCenterPage` / `AttentionCenterSnapshot` | 页面 Widget / 纯投影 | `attention_center_page.dart` / `attention_center.dart` | 统一汇总对账冲突、疑似重复、未匹配退款、未关联还款、缺失汇率与低置信度采集；快照不持久化，处理后随权威数据自动消失；入口位于“我的 → 数据与工具” |
| `ReminderSettingsPage` / `CreditReminderSnapshot` | 页面 Widget / 纯投影 | `reminder_settings_page.dart` / `reminder/financial_reminder.dart` | 分别控制每日记账、账期预算、账单日和还款日提醒；实时投影信用主体的出账/到期倒计时、最近正式账单、待还与预算档位。每张卡片显示下次日期提醒及种类，未开启/暂无安排明确标示；草稿变化即时预览并提示保存后生效；预算通知按账期跨重启去重 |
| `buildCreditDateReminders` / `CreditDateReminder` / `CreditDateReminderType` | 纯计算 / 值类 / 枚举 | `reminder/financial_reminder.dart` | 页面与系统排程共用的未来日期提醒候选；按开关、实际待还、提前日数和时分生成出账/还款通知并按时间排序，只保留严格晚于 `now` 的时刻。通知层注入 IANA 本地时区构造器；不补发过去时刻、不猜下一期欠款，预算预警没有固定时刻，不进入候选集 |
| `AccountEntryReminderPage` / `AccountEntryReminder` / `AppAccountReminderBridge` / `AccountReminderDeliveryStatus` | 页面 / 配置 / 原生桥 / 状态 | `account_entry_reminder_page.dart` / `reminder/account_entry_reminder.dart` / `platform_bridge_account_reminder.dart` | 所有账户通用的确认记账提醒；自定义星期或大陆工作日、未知年度处理及自定义按钮；跨账本、当天去重与应用锁守卫。`scheduleTest` 共用原生渠道、持久化恢复且不记账；`deliveryStatus` 读取实际系统条件和测试阶段，`openSettings` 仅按用户点击导航，省电豁免不等于厂商清理白名单；见 [账户提醒](account-entry-reminders.md) |
| `ChinaWorkdayCalendar` / `mainlandChinaWorkdayCalendar` / `AccountReminderSchedule` | 纯日期规则 / 离线数据 / 原生排程 | `reminder/china_workday_calendar.dart` / Android `AccountReminderSchedule.kt` | 全国放假与补班日历，内置 2026 年兜底；Controller 合并已校验下载年度，`toJson` 同步原生私有快照。未知年度返回未知，不假定工作周；原生按日历搜索下一次、送达前重查，支持跨长假与时区变化 |
| `WorkdayCalendarPage` / `WorkdayCalendarSettings` / `HolidayCalendarDocument` / `HolidayCalendarClient` | 全局工具页 / KV 配置 / 年度协议 / HTTPS 客户端 | `workday_calendar_page.dart` / `reminder/workday_calendar_sync.dart` / `reminder/workday_calendar_client.dart` | 显式授权后每天检查当前及下一年度，跨年重新检查；固定来源、分块体积限制、总超时、无重定向、空占位及七类节日覆盖校验。下载等待不占账目队列，成功落盘才更新独立通知源；关闭保留缓存，初始化撤权并清缓存 |
| `AppUnlockScope` | 状态作用域 | `app_lock_gate.dart` | 只公开应用锁当前是否解锁；账户提醒操作在解锁后消费，不提供绕过认证能力 |
| `CreditAccountCycleCard` | 首页展开详情 Widget | `home_page.dart` | 与信用账户摘要共用同一份 `CreditCycleOverview`。摘要共用「本账期净消费」表头，卡名右侧显示 `netSpending`，次行显示待还金额及到期日，或本账期当前欠款。点行后分开显示本账期净消费、当前账期欠款、正式账单与到期流水待还、总欠款、出账/还款日和账期预算进度。日历结转只计算视图，正式快照优先 |
| `HomeTrendPanel` | 首页概览 Widget | `home_page.dart` | 按实际字体与金额宽度分配主金额和右侧胶囊；放不下时胶囊换行，金额不省略，三个指标方块随宽度和字体换行 |
| `AccountSectionCard` | Widget | `common_widgets.dart` | 资产页账户分区卡（可折叠 + 分区合计）；普通资产页折叠状态由 Controller 按账本/视图模式持久化，设置页可在草稿中调整；同时服务类型、文件夹分组和隐藏账户等分区，拖拽只由 `sectionDragIndex != null` 开启，`sectionDragImmediate` 控制即时/延迟拖拽 |
| `accountListBalanceStyle` | 样式函数 | `common_widgets.dart` | 资产列表主账户与普通账户余额共用：`titleMedium` / w600 / `onSurfaceVariant`；不计入资产=弱化 |
| `accountBalanceColor` | 纯函数 | `common_widgets.dart` | 账户选择器及盈亏语义色（不计入资产=弱化，负=红，正=青绿，零=中性） |
| `accountDisplayName` | 纯函数 | `model_lookup.dart` | 按 id 取账户名，空 id→noneLabel（**展示层用它**，避免误回退首个账户） |
| `accountById` | 纯函数 | `model_lookup.dart` | 按 id 取账户（会回退首个，展示层慎用） |

## 族 4 — 分类相关

| 名称 | 类型 | 位置 | 用途 / 关键点 |
|---|---|---|---|
| `showCategoryPickerSheet` | Sheet 函数 | `sheets.dart` | **多级分类选择弹窗**（展开/收起层级树，**按 支出/收入/转账 分区并各带类型标题**，图标按 `colorForType` 上色，区内保持列表顺序）；`allLabel` 非空加「全部」→ 返回 `categoryPickerAll`；`topLevelLabel` 加「移到顶级」→ 返回 `categoryPickerTopLevel`（「全部」「移到顶级」用中性主题色）。**选分类一律用它**，不要裸包 `showModalBottomSheet` |
| `CategoryPickerSheet` | Widget | `entry_sheets.dart` | 上面 helper 的内部 widget（一般经 `showCategoryPickerSheet`）；`categoryPickerAll` / `categoryPickerTopLevel` 哨兵常量在此 |
| `showCategoryIconPickerSheet` | Sheet 函数 | `sheets.dart` | 分类图标（内置网格 + emoji 快选 + 自由输入） |
| `categoryById` / `categoryByIdFrom` / `categoriesFor` | 纯函数 | `model_lookup.dart` | 取分类 / 按类型过滤 |
| 分类树工具集 | 纯函数 | `category_tree.dart` | `categoryIndex` `rootCategories` `childrenOf` `hasChildren` `ancestorIds` `rootIdOf` `descendantIds` `isDescendantOf` `depthOf` `pathLabel` `flattenTree`（均带环检测）；`CategoryNode` 携带 depth |

## 族 5 — 金额输入 / 计算

| 名称 | 类型 | 位置 | 用途 / 关键点 |
|---|---|---|---|
| `showNumberPadSheet` | Sheet 函数 | `sheets.dart` | **数字键盘弹窗**（四则算式 + 结果预览）；数字区支持设置中的标准（7 8 9 / 4 5 6 / 1 2 3）与电话（1 2 3 / 4 5 6 / 7 8 9）布局，默认标准；货币金额传 `currencyCode` 自动遵循 ISO minor unit，汇率输入才显式用 `maxFractionDigits:10`；`maxAmount` 的展示/比较也随币种精度，JPY 自动禁用小数点。触感偏好内部自取。**输金额一律用它**，不要弹系统 TextField、不要裸包 `showModalBottomSheet` |
| `NumberPadSheet` | Widget | `entry_sheets.dart` | 上面 helper 的内部 widget（一般经 `showNumberPadSheet`） |

允许负数的金额键盘（`allowNegative:true`）可首按减号直接录入负值，供负余额等字段复用；非负金额仍拒绝首位运算符，四则算式和币种精度保持一致。
| `showCurrencyPickerSheet` | Sheet 函数 | `sheets.dart` | 可搜索的离线 ISO 4217 法定货币选择器（代码/中英文名/符号，支持常用/业务优先币种与排除项）；取消返回 `null` |
| `evaluateAmountExpression` / `amountExpressionHasOperator` | 纯函数 | `calc_expression.dart` | 算式求值（不完整返回 null，结果已规整到分）/ 是否含运算符 |
| `CurrencyCatalog` | 静态目录 | `currency_catalog.dart` | 离线 ISO 4217 法定货币定义、常用币种排序与中英文搜索；业务层不得另建货币清单 |
| `normalizeCurrencyAmount` / `formatCurrencyNumber` / `formatMoney` / `formatUserMoney` / `formatSignedUserMoney` / `formatRateValue` / `formatRateValueExact` | 纯函数 | `currency_math.dart` | 按币种 minor unit 规整与格式化；**用户界面一律用 `formatUserMoney` 族**，它自动遵循符号/代码与单币种隐藏偏好；`formatMoney` 的 `display` 默认 `MoneyCodeDisplay.code`（恒带单位），界面金额不得吃这个默认值——AI 工具摘要也已改走 `AiToolContext.currencyDisplay`（见族 10）。`formatRateValue` 是 4/6/8 位自适应的界面文本，CSV 等精确往返必须用 `formatRateValueExact` |
| `textCurrencyUnitHidden` / `optionalCurrencyUnit` | getter / 纯函数 | `currency_math.dart` | **单位文字的闸门读取入口**：闸门是 `amount_format.activeMoneyCodeDisplay`（`none` 即隐藏），单币种账本 + 开启隐藏时返回 `true` / `null`。`displayCurrencyUnit` 不读闸门（它只解析符号/代码样式），只允许在币种选择器、汇率等式这类「界面主题就是币种」的地方直接用；页头/卡片副标题走 `currencyUnitSubtitle`、卡片角标走 `MoneyUnitLabel`（族 7）。**唯一例外**：「我的」→「货币与汇率」入口用 `optionalCurrencyUnit(...) ?? ''` 占位保宫格行高（`profile_pages.dart`）；别处拿到 null 一律整段省略，不要渲染空串 |
| `exchangeRateAt` / `rateToBaseAt` / `convertCurrencyAmount` | 纯函数 | `currency_math.dart` | 按交易日取最近历史汇率（不使用未来值）/ 经本位币交叉换算；缺汇率返回强类型结果 |
| `convertAccountBalancesToBase` / `ConvertedAccountBalances` | 纯函数 / 结果类型 | `currency_math.dart` | 把账户原币余额完整折算到本位币；任一账户缺率时 `completeTotal == null`，并返回缺失币种和受影响账户，禁止展示部分总额 |

## 族 6 — 交易展示

| 名称 | 类型 | 位置 | 用途 |
|---|---|---|---|
| `TransactionTile` | Widget | `common_widgets.dart` | 单条交易行（图标、分类、时间、备注、金额、账户及状态，支持多选）。标题只显示交易选中的分类，不拼接上级路径；直接选中顶级分类时显示其名称。分类与金额单独排版。退款标签紧跟分类右侧且不换行，长分类优先省略。第二行按时间、账户、折算金额排列，参考折算加约等号；双币转账、两种折算同时存在或空间不足时金额另起一行。备注与标签按需占一行，逐笔余额开启后单列在下方。`TransactionBadge.forEntry` 供交易行与搜索共用，普通消费按 `settledRefundAmount` 显示「部分退款」或「全额退款」，报销保留「待报销」或「已到账」。跨账户已到账退款显示「退款」与正向金额。副行的跨币种换算**只在两端币种不同时**渲染，`forceUnit: true` 只留给真正同屏出现第二个币种的换算字段，「显示逐笔结余」的余额走 `formatUserMoney` 不带单位 |
| `TransactionListCard` | Widget | `common_widgets.dart` | 交易列表卡（多条 `TransactionTile` + 分隔线） |
| `showEntrySourceEvidenceSheet` | Sheet helper | `sheets.dart` | 交易详情的只读来源证据弹层：来源、交易号、可信时间精度、记账日、金额和商户；使用统一实色弹层外壳 |
| `DateGroupHeader` | Widget | `common_widgets.dart` | 日期分组小标题（日期+今天/昨天+当日合计） |
| `groupEntriesByDate` / `relativeDay` | 纯函数 | `common_widgets.dart` | 按日分组、日期倒序 / 相对今天；`DateEntryGroup` 分组模型 |
| `CalendarPreview` | Widget | `common_widgets.dart` | 月历预览（内建月份切换 + 日收支）；必传 `currencyCode`；单币种账本隐藏单位时右下角不再显示轻量单位提示，并**连同前置 6dp 间距整块不构建**（`if (!textCurrencyUnitHidden)`，见维护约定），多币种账本照常显示 |
| `EntryTagField` | Widget | `common_widgets.dart` | 记账表单标签行 |
| `EntryPostDateFields` / `EntryDateTimePicker` / `EntryPostDateDraft` | Widget / 选择器签名 / 草稿记录 | `entry_sheets.dart` | 新建支出、导入草稿和交易详情共用可选入账日期与时分，位于账户下方、紧跟记账日期和时间；`useSelectFields: true` 复用新建页账户的选择框样式，默认使用详情信息行。页面注入 `showEntryDatePicker` / `showEntryTimePicker`，通过 `onClear` 区分清除和取消：清除日期同时清空时分，清除时分保留日期并改为日期精度；取消不改草稿。表单不常驻清除按钮，受控草稿经页面最终保存才落库 |
| `billingCycleIdAfterPostDateEdit` | 纯函数 | `entry_sheets.dart` | 交易详情与导入草稿最终保存时共用：入账日期或精度与初始值不同则解除旧账期标记，按新日期重新归期；取消、未修改或改回原值保留原标记；不改写独立的正式账单金额 |
| `AttachmentsEditor` | Widget | `attachments_editor.dart` | 多图片附件横向缩略图、全屏查看和逐张删除；默认自带标题与拍照/相册添加入口。标题图标为一组、图片数量为另一组，宽度充足时分居两端，窄屏/大字号下自然换行，文字不缩小或省略。记账页的轻量元数据布局通过 `showHeader:false` / `showAddButton:false` 只复用缩略图条，添加入口由页面标签触发 |
| `TagSelectorSheet` / `pickEntryTags` | Widget / Sheet 函数 | `entry_sheets.dart` / `sheets.dart` | 交易按维度选标签、即时在指定维度创建；单选维度只保留一个，多选维度可同时勾选。`groupId` 聚焦一个维度，`templatesOnly` 供独立模板入口使用；支持保存、套用和删除当前账本标签模板 |
| `ProjectManagementPage` / `ProjectDetailPage` / `ProjectEditorPage` | 页面 | `project_pages.dart` | 项目元数据、预算进度、分类构成和关联交易入口；保存由 Controller 原子写项目及关联标签 |
| `tagGroupDisplayName` | 纯展示函数 | `tag_group_labels.dart` | 系统维度按当前语言显示；自定义维度保留用户名称 |
| `RefundSection` / `showRefundSheet` | Widget / Sheet 函数 | `refund_editor.dart` | 支出详情页的受控「退款」草稿区（列退款明细+净支出+添加）/ 添加·编辑退款弹窗（金额截剩余可退、到账账户、已到账开关+到账日期、发起日期、备注、删除）；Sheet 保存只回传父交易草稿，交易页最终与本体、附件原子保存。待退款清单独立编辑时由调用方在 Sheet 确认后提交 |
| `PendingRefundsPage` | Widget | `pending_refunds_page.dart` | 「待退款」清单页（汇总当前账本所有待到账退款、一键标记已到账核销）；入口在交易列表页头 |

## 族 7 — 表单 / 设置行 / 通用列表行

| 名称 | 类型 | 位置 | 用途 |
|---|---|---|---|
| `SelectField` | Widget | `common_widgets.dart` | 下拉选择字段；`leading` 可传自定义前置（如账户图标），`suffixIcon` 可替换默认箭头提供清除等局部操作 |
| `SectionLabel` | Widget | `common_widgets.dart` | 分组小标题（分区 `VeriCard` 上方的灰色标签，设置页/账户详情页分模块用） |
| `SettingsRow` | Widget | `common_widgets.dart` | 设置行（图标+标题+trailing 文本+chevron）；`leading` 可传账户图标等自定义前置，`contentColor` 可上色（如危险操作红色）；`trailingMaxLines` 默认 1，长规则名称传 null 完整换行 |
| `CompactSwitchRow` | Widget | `common_widgets.dart` | 紧凑开关行（整行可点，不只点开关）；`onChanged:null` 保留原生禁用语义，表示当前平台/状态不可用 |
| `VeriSegmentedControl<T>` | Widget | `common_widgets.dart` | **统一分段控件**（文字标签 + 滑动胶囊指示，基于 `animated_toggle_switch`）。所有「N 选一的横向口径切换」一律用它，不要再手写 Row+InkWell 分段条或裸用 Material `SegmentedButton`。颜色只走设计令牌，调用方仅可通过 `accentOf` 指定选中项的语义强调色；`compact: true` 用于卡片标题行内的小切换；`onChanged: null` 整组禁用；自带 `Semantics`（第三方控件本身无语义）。**不用它**：图标型开关（走 `CompactSwitchRow`）、超过 4 项或需要分区的单选（走 `showOptionSheet` / `VeriAnchoredChoice`）、菜单触发器（走 `FilterPill`）、左右步进器（走 `MonthSwitcher`；非月份范围须传 `previousTooltip` / `nextTooltip`） |
| `DetailInfoRow` | Widget | `common_widgets.dart` | 详情页 label/value 行；默认纵排。`inline: true` 为标签/数值左右分列并按文字基线对齐，宽度不足 280dp 或正文缩放超过约 1.4 倍时改为上下排；完整换行不省略金额。`valueColor` 接受调用方解析后的语义色 |
| `CurrencyAmountField` | Widget | `common_widgets.dart` | 交易/退款/周期编辑器统一的货币金额行；按 ISO minor unit 格式化；`amount == null` 时显示明确缺失态。`forceUnit` **默认 `true` 且不要改**：编辑器允许临时选一个账本里还没有的币种，那一刻闸门还关着但同屏已出现两个币种，单位必须保留。只有两端币种被锁死、不可能出现第二币种的地方（退款表单）才显式传 `false` |
| `MoneyUnitLabel` | Widget | `common_widgets.dart` | 聚合卡片的轻量「单位：¥/CNY」提示（首页支出走势卡——**仅未开启 `UNIFIED_DESIGN_PREVIEW` 的旧外观**，正式外观这里渲染的是「周／月／季／年」标签、首页预算卡、日历卡、AI 结果卡；走势设置页预览复用同一张卡）；单币种账本隐藏单位时组件自身返回 `SizedBox.shrink`——**只表示看不见，不能拿它判断单位是否显示**；把容器一起收掉的调用点（日历卡）隐藏时根本不构建，`find.byType` 是 `findsNothing`。要断言隐藏用 `find.textContaining('单位：')` |
| `currencyUnitSubtitle` | 纯函数 | `common_widgets.dart` | **页头 / 卡片副标题拼「单位：x」的唯一入口**：传 `l10n`、上下文前缀（书名/账户类型/日期范围，可空）与币种代码。隐藏单位时返回前缀本身（**不会把书名一起丢掉**），无前缀时返回 `null`——调用方必须据此整段省略副标题，不要渲染只剩分隔符的残句 |
| `SummaryMetric` | Widget | `common_widgets.dart` | **指标块**（label+value+color+detail）。各类统计小块一律用它，勿新造 `_XxxMetric`/`_XxxTile`。`allowValueWrap` 默认 false；证券概览显式设 true，让标签、金额、说明居中完整换行，其他调用保留默认显示方式 |
| `FilterPill` | Widget | `common_widgets.dart` | 筛选胶囊（标签+可选图标+chevron）；文本按可用宽度弹性收缩并省略，支持长账户名、窄屏及大字号 |
| `ToolEntry` | Widget | `common_widgets.dart` | 工具入口图标块 |

## 族 8 — 对话框 / 弹窗 helper

| 名称 | 类型 | 位置 | 用途 / 返回约定 |
|---|---|---|---|
| `showConfirmDialog` | Dialog 函数 | `common_widgets.dart` | **统一确认框**；`destructive` 红色；返回 `bool`（取消/点外=false）。**禁止内联两按钮 `AlertDialog`** |
| `showInfoDialog` | Dialog 函数 | `common_widgets.dart` | 统一只读说明框（标题、正文、单个“知道了”按钮）；新调用使用具名 `context:` |
| `showUnsavedChangesDialog` / `EditorExitDecision` | Dialog 函数 / 枚举 | `common_widgets.dart` | 未保存修改的“保存 / 不保存 / 取消”三操作对话框；点遮罩或系统返回视为取消 |
| `UnsavedChangesGuard` / `EditorExitController` | Widget / Controller | `common_widgets.dart` | 统一拦截 Header、系统与预测性返回；`canSave` 控制当前草稿能否保存，`message/saveLabel/discardLabel` 提供多草稿措辞，`hasRemainingChanges` 在保存成功后检查隐藏草稿并留页；`isSaving` 忙时禁止退出丢弃。显式保存后用 `EditorExitController.exit()` 走受控退出，避免同帧旧 dirty 状态拦截 |
| `showTextInputDialog` | Dialog 函数 | `sheets.dart` | **统一文本输入**；`allowEmpty`、`keyboardType`；返回 trim 后 `String?` |
| `showOptionSheet<T>` | Sheet 函数 | `sheets.dart` | 动态、较长或需 `sectionOf` 分区的通用单选底部弹窗；2–8 项静态受控单选优先用 `VeriAnchoredChoice<T>`；返回 `T?` |
| `showVeriContentSheet<T>` | Sheet 函数 | `sheets.dart` | 自定义业务内容的统一底部弹层外壳，集中提供不透明表面、顶部圆角和拖拽把手；简单单选仍走 `showOptionSheet` |
| `showLedgerBookEditorSheet` | Sheet 函数 | `sheets.dart` | 收集名称、本位币与类型，返回 `name/currencyCode/bookType` record；可等待 `onSave`，失败保留弹层及草稿，取消返回 `null` |
| `showLedgerBookTypeEditorSheet` | Sheet 函数 | `sheets.dart` | 编辑账本类型，短单选只改草稿，显式保存等待 `onSave` 成功后退出；取消不落库，保存中禁止离页 |
| `showLedgerBookPickerSheet` | Sheet 函数 | `sheets.dart` | 自动识别收支、转账、还款复核和退款确认共用的动态账本选择器，复用 `showOptionSheet`；只返回选择，取消返回 `null`，调用方决定何时切换当前账本 |
| `showRefundExpensePickerSheet` | Sheet 函数 | `sheets.dart` | 自动采集退款复核的原消费选择器；候选由 `captureRefundCandidates` 按目标账本筛选并排序，跨账本账户通过 `accountsForBook` 只读获取，列表复用 `TransactionTile`；返回所选 `LedgerEntry?`，取消返回 `null`，选择过程不写入交易 |
| `confirmLegacyLedgerCurrency` | Sheet/Dialog 流程 | `sheets.dart` | 旧单币种账本的一次性确认/重解释流程：选币、展示影响数量、二次确认，并调用 Controller 原子迁移；取消或失败返回 `false` |
| `showMonthlyBudgetOverrideSheet` | Sheet 函数 | `sheets.dart` | 总预算的单期覆盖管理；按自然月/自定义周期显示“本月/本期”，可设置或调整所选期额度，有覆盖时可清除并恢复默认；内部复用 `showOptionSheet` + `showNumberPadSheet` |
| `runWithLoadingDialog<T>` | Dialog 函数 | `common_widgets.dart` | 不可关闭加载态，任务完成自动关并返回结果 |
| `confirmCleartextIfRisky` | Dialog 函数 | `sheets.dart` | 明文 http 凭证风险确认 |

## 族 9 — 图表（全部必须支持点击气泡，见 `docs/ui-guidelines.md`）

| 名称 | 类型 | 位置 | 用途 |
|---|---|---|---|
| `InteractiveTrendChart` | Widget | `chart_painters.dart` | 可交互折线图；`values, xLabels, yLabels, glow, tooltipOf`。点击或**横向拖动**选中数据点，再点同一点或点图表外取消；自带 `Semantics` 摘要；位于可跳转卡片内时拦截点击 |
| `InteractiveBarChart` | Widget | `chart_painters.dart` | 可交互柱状图；`values, xLabels, yLabels, tooltipOf`。交互与无障碍同上 |
| `TrendLinePainter` / `BarChartPainter` | CustomPainter | `chart_painters.dart` | 上面两个控件的绘制实现。**自绘保留**：曾评估改用 `fl_chart`，实测其坐标轴刻度与既有内边距约定对不齐（出现重复刻度与刻度/线错位），故维持自绘；不要为「换库」而替换，除非同时解决刻度对齐 |
| `BudgetRingPainter` | CustomPainter | `chart_painters.dart` | 预算进度圆环，**保持自研**：`SweepGradient` + `GradientRotation(-π/2)` 的接缝处理是规范硬要求，有像素级回归测试（`budget_ring_test.dart`）。不要换成通用进度环组件 |
| `trendChartRect` / `barChartRect` / `chartNearestIndex` / `chartSlotIndex` / `drawChartTooltip` | 纯函数 | `chart_painters.dart` | 预算趋势组合图（`budget_trend_chart.dart`，自绘画布）仍在用的几何与命中计算；气泡标题与内容按可用宽度及系统字号换行，圆点宽度单独预留，绘制限制在画布与气泡内。`chart_hit_test.dart` 覆盖命中及 360dp 英文大字号长提示的实际像素边界 |
| `ChartTooltip` / `ChartTooltipLine` | 值类 | `chart_painters.dart` | 气泡数据模型 |

## 族 10 — 纯计算（领域逻辑，无 Flutter 依赖或仅叶子级）

| 模块 | 位置 | 关键函数 |
|---|---|---|
| 日历日算术 | `calendar_days.dart`（经 `ledger_math.dart` re-export） | `calendarDaysBetween` `addCalendarDays`——**「相隔几天」「往后推 N 天」一律走这两个，禁止裸用 `difference().inDays` / `add(Duration(days:))`**：那是绝对时间，跨夏令时会差一小时→错一天（CI 在 UTC 恒绿，只在欧美时区暴露） |
| 账目数学 | `ledger_math.dart` | `signedAmount` `accountDeltaForEntry` `entryTouchesAccount` `colorForType` `sumByType` `isZeroAmount` `normalizeAmount`（金额按分规整）；`dateOnly` `cumulativeWeekWindowFor` `monthWindowFor` `weekWindowFor` `quarterWindowFor` `quarterOfMonth` `entriesInWindow` `valuesForTypeInWindow` `dailyExpenseValues` `dayExpenseTotal` `monthlyExpenseValues` `monthlyNetValuesForType`；`DateWindow` |
| 金额/时间格式化 | `ledger_math.dart` | `formatAmount` `formatExpenseAmount` `formatIncomeAmount` `formatSignedAmount` `formatCompactAmount` `formatTime`（**金额文本只走这些**，勿内联手拼） |
| 支出账单依据时间 | `models/ledger_entry.dart` 的 `LedgerEntry.billingOccurredAt` | 支出返回 `postDate ?? occurredAt`，收入/转账/退款仍返回 `occurredAt`；仅用于账单归期、当前时刻过滤和账期报表，不替换余额、日常统计或交易列表的消费时间。银行明确 `billingCycleId` 仍由账单算法优先处理 |
| 时间精度名称 | `models/ledger_entry.dart` 的 `OccurredAtPrecision.label` | 按当前语言展示仅日期、精确到分钟或秒，供修改历史等界面复用；存储继续使用稳定的枚举名称 |
| 全局金额偏好 | `amount_format.dart` | 顶层量 `currencyFractionStyle`（紧凑/货币标准小数位）、`moneyUnitStyle`（符号后置/代码前置）、`hideUnitInSingleCurrency` 与 `activeBookUsesMultipleCurrencies`；**派生闸门 `activeMoneyCodeDisplay`（`none` 即隐藏单位）是唯一判断依据**，`formatUserMoney` 族与 `textCurrencyUnitHidden`（族 5）都读它，界面不要另写判断条件；Controller 单向同步，界面不直接修改顶层状态；`amountForceTwoDecimals` 仅为旧设置兼容入口 |
| 序列/坐标轴 | `series_math.dart` | `isInMonth` `monthAxisLabels` `reportAxisLabels` `isoWeekNumber` `accountBalanceSeries` `accountMonthlyBalanceSeries` `accountMonthlyBalanceSeriesBatch` `monthlyNetAssetSeries` `balanceAxisLabels` `bookkeepingDays` |
| 统计分析 | `report_analysis.dart` | `reportSummary` `reportMonthlyComparison` `reportPeriodComparison` `formatChangeRatio` `reportCategoryStats` `reportCategoryStatsByOwn` `reportCategoryChildStats` `reportTagStats` `reportAccountStats` `reportMerchantStats` `reportTrend`；`ReportRange`（账期/月/季/年/自定义）`ReportSummary` `ReportComparison` `ReportCategoryStat` `ReportTagStat` `ReportAccountStat` `ReportMerchantStat` `ReportTrend`。信用币种子账户在账户排行中按主体合并；商户只认来源证据，账期趋势可覆盖绘图分桶日期但不改交易日期；账期同比/环比由页面先按正式账单边界和 `billingCycleId` 筛好三个周期，再交给通用对比汇总。 |
| 首页指标 | `home_metrics.dart` | `computeHomeMetric` `homeMetricLabel` `homeMetricGroups` `formatHomeMetric` `homeMetricColor`；`HomeMetric` `HomeMetricContext` `HomeTrendConfig` |
| 周期记账 | `recurring.dart` | `advanceRecurring` `dueDatesFor` |
| 信用类账户 | `credit_card.dart` | `nextDueDate` `daysUntilDue` `nextStatementDate` `billingStatementDateForExpense` `currentBillingCycle` `billingCycleIdFor` `billingCycleIdForWindow` `creditDueDate` `usedCredit` `availableCredit` `billingCycleExpense` `creditStatementOverview` `buildCreditCycleOverview` `normalizedStatementStatus`；`billingStatementDateForExpense` 将出账日当天消费归入下一期，`currentBillingCycle` 为出账日至次月出账日前一天的闭区间，`billingCycleIdForWindow` 以区间结束日的次日编码目标出账日；`billingCycleIdFor` 保留显式账期优先，不改交易日期；卡号 `cardLast4Of`（在 `models.dart`） |
| 记账自动识别 | `category_suggest.dart` | `suggestEntry`（推断类型/分类/标签/备注）；`EntrySuggestion`；`lastUsedAccountIdForCategory`（该分类上次用过的账户，记账页在自动识别开启时用它预选账户） |
| 多币种草稿缩放 | `entry_currency_draft.dart` | `scaleDependentCurrencyAmount`——手工/导入/旧数据或固定周期规则改原币金额时保持既有结算比例，并按目标币种规整 |
| 退款进度 | `ledger_math.dart` | `settledRefundAmountsByExpense` 在单个账本内按原支出汇总已到账原币金额。交易列表用 `controller.settledRefundAmounts`，导入预览单独汇总草稿。按日期和账户筛选前计算，避免漏掉跨月或跨账户退款。 |
| 账目数据校验 | `ledger_data_validation.dart` | `validateLedgerEntries` `LedgerDataValidationIssue`——交易聚合、账单导入和备份恢复共用的三层金额/退款/引用校验 |
| AI 对话查询工具 | `ai/ledger_query.dart`、`ai/ai_query_tool.dart`、`ai/ai_tool_schema.dart` | 通用交易筛选 `queryLedgerEntries`（`LedgerQuery`）；只读工具协议 `AiQueryTool` + `AiToolContext`（含 `currencyDisplay`：单位口径由聊天页注入，**工具层不读 `amount_format` 全局闸门**）+ `AiToolResult` + `AiResultDisplay`（sealed）+ typed Schema + 注册表 `buildAiQueryTools`（**新增分析工具在此登记，并更新 `ai-tools.md`**） |
| AI Agent 引擎 | `ai/ai_agent_engine.dart`、`ai/ai_native_tool_protocol.dart`、`ai/ai_prompt_tool_protocol.dart` | 双协议只读 Agent 状态机（结构化 `AiAgentMessage` / `AiAgentEvent`）；原生 Tool Calls 与兼容标记协议共用工具执行、轮次和重试边界；结构化传输入口为 `aiAgentStream` / `aiAgentComplete` |
| 设计令牌 | `app_theme.dart` | 色 `veriRoyal`(主 #346edb) `veriBlue` `veriIncome` `veriExpense` `veriWarning` 等；圆角 `veriRadiusSm/Md/Lg/Xl`；`veriHeaderHeight` `veriPageMaxWidth` |

统计分析页的普通周期账户筛选复用 `showAccountPickerSheet`（全部、无账户、主账户及具体币种子账户），通过可选 `parentHint` 显示“合并全部币种账户”；其他入口默认保留按交易币种匹配说明。页面先从 `statisticsEntries` 取得含退款净额的只读投影，再按所选账户范围筛选；月度同比/环比共用该范围。选择仅保留在当前账本的页面会话，不新增存储；账期信用主体选择独立，账户失效或切账本时普通账户筛选回到全部。

## 族 11 — AI 对话查询 UI

桌面小组件只提供四个固定模板。`WidgetGalleryPage` 经 `AppWidgetBridge.renderPreview` 请求 Android `FixedWidgetPreviewRenderer`，直接展示 Provider 的 `createViews` 渲染图；已删除独立的 Flutter `WidgetDesignPreview` 与闲置自定义编辑页，禁止重新手绘一套近似预览。实际桌面、应用内预览和 Android 15+ 系统预览共用 RemoteViews 布局。旧版启动器的中英文、深浅色 PNG 由 `scripts/export-widget-previews.ps1` 从同一 Provider 导出。`widget_presentation.dart` 仅负责真实指标与净资产序列；资产曲线不得复用支出数据。原生渲染与导出验收见 `docs/dev/widget-preview-parity.md`。

| 名称 | 类型 | 位置 | 用途 |
|---|---|---|---|
| `AiChatPage` | 页面 Widget | `ai_chat_page.dart` | 全屏 AI 财务 Agent 对话页（气泡 + 工具步骤 + 输入框 + 清空历史，未配置引导去设置）；`debugTransport` / `debugCompleteTransport` 供测试注入结构化传输 |
| `AiAgentStepView` | Widget | `ai_agent_step_view.dart` | Agent 工具调用与重试的紧凑可折叠步骤卡；只展示本地化参数与结果摘要，不展示协议 JSON / reasoning / 底层异常 |
| `AiResultView` | Widget | `ai_result_view.dart` | 把 `AiResultDisplay` 渲染成统计卡 / 柱状排行 / 折线趋势 / **可点击交易列表** / 表格（新增展示类型在此加一支） |

---

## 维护约定

- 持仓排序：`investments/investment_position_sort.dart` 的 `InvestmentPositionSortOrder` 提供默认顺序、市值与未实现盈亏金额的升降序；`sortedInvestmentPositions(portfolio, positions, order)` 返回稳定排序副本，精确比较金额、未知置后，不修改投影。`stock_projection.dart` 的 `valueStockPosition(portfolio, position)` 为持仓卡、排序和 `valueStocks` 共用单项估值，空头市值为正义务金额、盈亏为净开仓所得减回补价值。`InvestmentPage` 复用 `VeriAnchoredChoice`，排序仅在当前账本/账户的页面会话中保留。

- 持仓删除：Controller 的 `previewInvestmentHoldingRemoval` 返回只读 `InvestmentHoldingRemovalPreview`（范围、条数、现金前后及 `InvestmentHoldingRemovalIssue`），`removeInvestmentHolding` 验证原组合和资金事实摘要后原子保存。`sheets.dart` 的 `showInvestmentHoldingRemovalConfirmation(context:, accountId:, securityId:, openingOnly:, short:)` 共用破坏性确认、阻塞进度及根反馈；持仓卡清除该证券全部方向，期初成本页仅删指定方向期初。`showConfirmDialog(scrollable: true)` 为这类长说明提供窄屏/大字号滚动，默认 false 保持其他确认行为。

- 股票期初持仓更正：`StockOpeningCostPage`（`pages/stock_opening_cost_page.dart`）复用 `EntryEditorSurface`、`InvestmentSection` 和 `InvestmentInputField`，可填写期初股数、每股成本并预览总额；`setStockOpeningHolding` 原子修改数量/成本，完整重放后续交易并检查跨账户转移，`expectedPortfolio` 拒绝过期草稿。旧 `setStockOpeningCost` 保留原签名和数量不变的语义。`stock_projection.dart` 的 `stockAverageUnitCost(totalCost, quantity, cashDigits: ...)` 为持仓卡和编辑预填共用的均价函数，取能反乘还原总成本的最短精度，最多八位；不适用于期权乘数，也不能反乘回写未修改的总成本。

- 证券主操作：`InvestmentPage` 在概览后将股票、基金、期权、核对现金四个原入口按两行等宽排列，同排等高且文案完整换行，极窄时单列；额外基金交易入口随后展示。`FundOperationsButton.style` 允许调用方统一操作区的尺寸、对齐与图标大小，默认样式及原基金菜单行为保留。

- 股票投资：`models/investment.dart` 定义不可变账户聚合；`investments/investment_decimal.dart` 提供八位精确量价和现金舍入，`stock_projection.dart` 的 `projectStocks` / `valueStocks` / `compareStockEvents` 统一重放、排序与估值，`stock_cash_math.dart` 的 `investmentCashBalance` 合并普通转账和投资现金腿。每股报价使用 `currency_math.dart` 的 `formatUserSecurityPrice` 保留八位精度并遵守单位偏好。页面为 `InvestmentPage` / `StockEditorPage`（`pages/investment_page.dart`），顶部行情入口直接进入 `MarketQuotesPage`；旧博通来源验证页与查询客户端已移除。只通过 Controller 写入，复用既有卡片、指标、菜单、输入和确认入口。详见 [阶段 0–2 实现](securities-stage02-implementation.md)。

- `app_theme.dart` 维护内容表面令牌与纯函数 `veriContentSurfaceColor(Brightness)`，供 `VeriCard` 和资产封面共用；`veriUnifiedDesignPreview` 默认关闭，只控制布局密度与排版。既有组件的布局分支见 [统一设计候选方案](unified-design-preview.md)。

- 新增可复用件 → 归入对应族、加进本表、放对的文件（通用叶子组件→`common_widgets.dart`，跨路由反馈 Host→`feedback.dart`，弹窗 helper→`sheets.dart`，记账相关 widget→`entry_sheets.dart`，纯计算→对应 `*_math`/`*_tree` 模块）。
- **收起单位要连间距一起收**：调用方为「单位：x」单独加的 `SizedBox`／`Padding` 必须与单位同时消失。只让组件自己渲染为空会把那段间距留在版面里，看起来像空了一块（2026-09-10 日历卡底部就是这个症状）。判断条件用 `textCurrencyUnitHidden`。
- **新增任何显示货币的位置**：先判断它是「金额自带单位」（走 `formatUserMoney` 族，已自动跟随偏好）还是「单位单独占位」（走 `currencyUnitSubtitle` / `MoneyUnitLabel`）。不要直接调 `displayCurrencyUnit` 或裸拼 model 的 `currencyCode`——那是 2026-09-10 那轮 17 处泄漏里 14 处的成因（其余 3 处是 `forceUnit: true` 误用与漏币种守卫），见 [单币种隐藏单位失效点审查](../reviews/2026-09-10-single-currency-unit-leak-audit.md)。
- **改货币显示口径要补双向测试**：单币种 + 开关打开断言该处不出现单位（`find.textContaining('单位：')`），多币种账本断言单位仍在，见 `test/single_currency_unit_test.dart`；只测一侧会把收口做成隐藏过度。
- 同一 UI 片段或逻辑在 **≥2 个文件**出现 → 立即抽共享件，变体用参数表达。
- 删除/重命名可复用件 → 同步改本表与所有调用点。

- 期权投资：`models/option_contract.dart` 定义独立的权利金乘数、交割股数与每张行权现金；`stock_projection.dart` 的 part `option_projection.dart` 重放开平仓/到期/交割及保证金，`securityPositionValue` 统一股数/张数估值、`optionExpired` 只判断待确认。`OptionEditorPage` 复用现有组件并要求预览，以整行短标题、次级说明和右侧展开状态／箭头展开合约详情、条件交割规格和更多信息；交割标题与内容在同一 `InvestmentSection` 中，不重复标题。强制可见的分组显示静态标题，保留草稿及逐字段错误展开定位，不另造共享表单。Controller 的 `previewOptionEventResult` 零写入，返回 `OptionEventPreviewResult.preview / issue`；`previewOptionEvent` 保留可空结果兼容，`saveOptionEvent` / `saveOptionSpecification` 原子校验提交。`investments/investment_validation_issue.dart` 定义稳定 `InvestmentValidationIssue` 与兼容 `FormatException` 的 `InvestmentValidationException`，界面按原因本地化，不展示底层异常；事件标识仅用于区分当前草稿与后续记录冲突。详见 [期权阶段](securities-stage03-implementation.md)。

- 参考行情：`investments/market_quote.dart` 定义字段/时间/单位与来源门禁；`MarketQuoteClient.allowsAdapter` 统一来源、请求和缓存判断，`hasApprovedSources` 与 `hasAvailableSources`/`hasResearchSources` 区分正式许可状态和当前可用的公开参考来源。`InvestmentQuoteSync.refresh` 区分手动和自动：手动不受本地五分钟等待限制，自动按账本及币种账户独立计时，取默认五分钟与来源更严格间隔；请求中仍防重复。状态、尝试时间及下次自动刷新时间随当前账户切换，设备缓存 v2 保存账户计时，兼容 v1 报价但不沿用旧全局冷却。`MarketQuotesPage` 只负责当前账户显示和手动操作，不再拥有应用级自动调度。`formatQuoteTime(includeSeconds: true)` 在行情页显示到秒，便于辨别同一分钟内的手动抓取；持仓信息区传 `compact: true`，以应用语言的带年份短日期代替完整日期和星期，时间精度及设备时区仍保留。两参数默认均为 false，历史等既有调用保持完整日期及分钟级时间。主应用提供固定的腾讯股票与指定招商基金来源，`approved` 仍为 false；不能将测试夹具当作真实行情。详见 [阶段 4](securities-stage04-implementation.md)。

- 公开股票/ETF 研究：`investments/tencent_quote_adapter.dart` 的 `TencentQuoteAdapter` / `TencentHttpQuoteTransport` 实现固定 HTTPS、每批 20 个身份/15 秒/512 KiB、GBK 及源时间校验；内地采用共享路由并核对市场码，新增基金字段 61 须 ETF/LOF，北交所须市场码 62 且类型 GP；港股保留 HKD。美股支持 1–5 位字母代码、.A/.B 类股及 -[A-Z] 优先股，完整匹配 .OQ/.N；.AM 另须来源类型 GP 或 GP-ETF，.PS 须 GP，不截断后缀或借用普通股价。基金申购 fund 身份、期权和 TEST 不进入该成交价来源，`approved: false`/`researchOnly: true`。`production_market_quotes.dart` 的 `buildProductionMarketQuoteClient` 由 `main.dart` 固定装配腾讯股票/ETF、指定招商基金及免凭证 Nasdaq 期权详情，`allowResearchSources` 不改写 `approved`；不依赖 debug、flavor 或额外编译参数。构造不联网，通用 Controller 默认空客户端，用户联网/自动刷新仍默认关闭。范围与证据见[来源记录](public-quote-research.md)。

- 证券行情前台会话：`investments/investment_quote_session.dart` 的 `InvestmentQuoteSession` 负责当前账本全部证券账户已支持持仓的到期检查与自动排程，沿用 `InvestmentQuoteSync` 的逐账户计时、缓存、请求防重及旧结果校验；不依赖详情页可见，不在构造时发请求。`pages/market_quote_session_gate.dart` 的 `MarketQuoteSessionGate` 将根级前后台、应用锁及通过隐私同意/首次引导后的可用状态连接到会话。打开软件、回前台及解锁时检查，到期才查询；退后台、锁屏、退出、关闭授权或切换账本会停止旧会话的后续请求。联网和自动开关仍为设备全局偏好且默认关闭，不注册后台服务。

- 共享时区数据库：`timezone_database.dart` 的 `ensureTimezoneDatabase()` 共用既有完整 `latest_all.tzf.gz` 资产；提醒调度与美股报价源时间解析等待同一次初始化，失败允许重试，不修改设备时区、不联网。纽约源时间使用 IANA `America/New_York`，不固定减四/五小时，也不重复打包时区表。

- 香港基金录入与结算：`fund_amount_math.dart` 的 `calculateFundPurchaseByAmount` 提供新申购参考份额与金额残差；`calculateFundOpeningByQuantity` / `FundHoldingAmountResult` 按已有实际份额、总成本及 NAV 计算市值和未实现盈亏。`calculateFundOpeningByUnrealized` / `FundOpeningAmountResult` 仅保留旧账目与算法兼容，新界面不提供报告浮盈输入，不借旧浮盈重推已存份额。`fund_workflow_math.dart` 的 `fundSubscriptionEffectiveAt` / `fundSubscriptionCashLegs` / `fundSubscriptionPendingValue` / `validateFundSubscriptions` 统一起算、资金腿、在途和校验。`models/fund_subscription.dart` 保存实际时刻与香港纯日期；`veri_fin_controller_funds.dart` 原子处理申购、确认、取消退款及持仓基准。共享 `FundOperationsButton`、`FundSubscriptionCard`、`fundSubscriptionStatusLabel` 和专用 `FundEntryPage` 位于 `pages/fund_entry_page.dart`，证券页/基金卡复用。详见[录入与结算](fund-amount-settlement.md)。
- 基金资金核对与操作模式：`stock_cash_math.dart` 对基金资金腿沿用毫秒锚点和稳定 ID 边界，同刻实际退款先供款，原普通/股票/期权排序不变；Controller 保存锚点时记录同毫秒已包含资金事实。`FundEntryPage` 切换申请、确认、取消时保留各自草稿，取消页付款字段只读；`saveFundHoldingBaseline` 只在缺当前参考价时初始化后备价，历史核对不覆盖现价。
- 证券资产与历史：`investment_valuation.dart` 的 `valueInvestmentAccount` / `valueLedgerAccounts` / `accountCashAt` / `investmentRevision` / `investmentSnapshotAt` 是纯计算入口，历史显式传 `at`，统一资产及占比包含基金在途款；`currency_math.dart` 的 `AccountAssetAmounts` 和 `ConvertedAccountBalances` 保留总资产/负债分解。`models/investment_valuation_snapshot.dart` 保存实际观察点依据，`InvestmentHistoryPage` 复用 `InteractiveTrendChart`。详见 [阶段 5](securities-stage05-implementation.md)。
- 证券资产占比：`InvestmentAccountValuation.cashShare` / `holdingsShare` / `shortObligationShare` 与 `shareOfAssets(value)` 统一以本币种账户的正现金加多头市值为分母；分母为零、估值不完整或输入无效时返回 null。概览复用 `SummaryMetric.detail`，持仓卡复用 `DetailInfoRow`；空头义务独立标注且允许超过 100%，冻结不重复扣减。百分比经 l10n `investAllocationPercent` 按语言显示一位小数。

- 证券展示组合：`app/investments/investment_widgets.dart` 的 `InvestmentSection` 复用 `VeriCard`，统一分组标题、内容伸展和内部 Material 墨水层；可选 `header` 替换默认文字标题，让折叠入口与内容复用同一张卡片，展开状态由调用页面持有，空内容不预留标题到正文的间距。`InvestmentHint` 统一次级说明的图标、行距和主题颜色，图标按当前字体、语言、文字宽度及系统字号测出的首行实际行高中居中，辅助粗体/行高/字间距偏好与正文一致，续行保持独立文字列，不加固定像素偏移。`InvestmentInputField` 令标签独立占位、随字号换行，并为输入框保留可访问性名称；`investmentInputDecoration` 只提供实色底色，不添加浮动标签。`investmentOutlineButtonStyle` 对齐次要按钮与主按钮的圆角、间距和触控高度。均只负责展示，不访问 Controller。
- 证券概览排版：同文件 `InvestmentMetricPair(first, second, filled)` 只排列两个 `SummaryMetric`。普通手机及 1.5 倍字号保持等宽双列，每列预留五个当前正文字号汉字的宽度（最低 96dp）、两侧各 10dp 内边距及 12dp 列间距，空间不足才改单列；三组共用门槛。`filled` 用实色画布色与统一圆角突出现金/持仓，false 用于次级资产与盈亏。金额完整换行、不缩小字号，内部 Row 保持标准指标 Expanded 关系合法，仅对这两个静态项测量等高；不读取或计算账务。
- 持仓报价依据：同文件 `InvestmentQuoteDetails(source, quoteTime, olderThanOneDay, delayMinutes)` 接收公开来源名称及调用方已格式化的来源报价时间，仅在已采用的有效报价存在时展示。使用主题画布实色与 `veriRadiusSm`、装饰性云图标，来源为 `bodySmall`/w600，时间标签和内容为 `labelMedium`，复用 `marketQuoteTime` 本地化标签；长来源和时间完整换行，不设固定高度、不省略时区。持仓卡将其放在数量、成本、参考价、占比与盈亏之后、操作区之前；组件只负责排版，不访问 Controller、缓存或估值。可显示来源声明的延迟及超过 24 小时的提示；年龄由 `MarketQuote.isOlderThanOneDay` 按真正采用的来源时间判定，基金日净值排除。

- 投资草稿序号：Controller 公共只读 `nextInvestmentEventSequenceFor(accountId)` 复用既有 `_nextStockSequence`，返回当前账本真实证券账户的最新可用序号，账户失效返回 null。股票新事件保存时读取，期权预览时读取并冻结组合/现金依据；编辑旧事件仍保留原序号，不能在草稿初始化时长期占用序号。

### 美股期权行情、录入查询与分批刷新（2026-11-07）

`parseUsOptionSymbol` 从标准完整代码解析公开标的、到期日、认购/认沽及行权价。
`OptionEditorPage` 只补充未手改的草稿身份；主动查询可结合标的股票名称生成可编辑的
期权名称。原标的候选继续复用 `InvestmentSecurityAutocomplete` 与 `SecuritySearchClient`，
输入不自动联网，不由代码推断实际挂牌、权利金乘数、交割资料或规格确认。

`MarketQuoteRequest.usOptionSymbol` 构造单次公开报价身份，不创建临时证券或猜乘数。
`VeriFinController.fetchDraftOptionQuote` 委托 `InvestmentQuoteSync.fetchDraftOptionQuote`，
沿用联网、前台、来源门禁和 `MarketQuote.reference`；`DraftOptionQuoteStatus` /
`DraftOptionQuoteResult` 表达可用、未联网、不支持、缺价、失败或撤销，不保存报价缓存、
采用选择或轮询时间。`InvestmentQuoteSync.draftQuoteRevision` 供页面采用前核对会话变更。

当前期权来源只有 `NasdaqOptionQuoteAdapter` / `NasdaqHttpOptionQuoteTransport`，
匿名读取固定合约详情，按两侧完整身份取各自最后价；一组认购/认沽共用请求。
2026-11-09 起股票分类明确返回成功空数据时，仅补查一次相同身份的 ETF 分类；
补查共用并发、时间和字节预算，HTTP 拒绝、坏响应及已有详情的缺价不触发补查。
时间未知时 `sourceTimeUnknown` 为 true，`lastAt` 留空，抓取时间单独显示，不承诺实时。
乘数始终手填；旧在线乘数协议、Alpaca 适配器、凭证页与存储入口均已删除。

“填入参考价”只修改当前草稿，不改成本或成交价，并取消开平仓的“用成交价暂估持仓”
选择；该选择默认关闭，独立手填参考价保留。历史期初不提供该选择，仍提示最新观察
并非期初时点的历史价格。隐藏、切账本、切账户及改身份使旧结果失效，查不到仍可手填。

`MarketQuoteAdapter.fetchCancellable` 接受会话检查，等待后及新请求前均须复核。
`InvestmentQuoteSync.refresh` 查询全部已支持持仓及已配置期权，每批最多 20 项，
Nasdaq 每批最多 3 个在途请求，共用 15 秒与累计 512 KiB。普通身份需匹配实际标的，
数字调整根不猜映射；401/403/429 使整个来源跨批次暂停至少五分钟并遵守更长等待。
失败合约的旧 Nasdaq 缓存失效并回手填，股票/基金缓存策略不变，取消撤销整轮结果。
内存保留全部有效报价，磁盘继续限定最新 100 条及 512 KiB。
详见[期权来源说明](us-option-quote-source.md)。
