## 达成横向垄断协议、固定转售价格或者限定最低转售价格、组织帮助达成垄断协议、行业协会组织垄断、滥用市场支配地位、经营者集中初步审查超三十日未决定、进一步审查超一百五十日未决定，何时违反《反垄断法》？

[《中华人民共和国反垄断法》](https://flk.npc.gov.cn/)（cn_05_041）于 2022-06-24 修订，2022-08-01 起施行。本专题审查第 17 条第 1 款禁止具有竞争关系的经营者达成固定或者变更商品价格、限制商品生产数量或者销售数量、分割销售市场或者原材料采购市场、限制购买新技术新设备或者限制开发新技术新产品、联合抵制交易等垄断协议，第 18 条禁止经营者与交易相对人达成固定向第三人转售商品价格或者限定向第三人转售商品最低价格的垄断协议（经营者能够证明其不具有排除、限制竞争效果的除外），第 19 条禁止经营者组织其他经营者达成垄断协议或者为其提供实质性帮助，第 21 条禁止行业协会组织本行业的经营者从事本章禁止的垄断行为，第 22 条第 1 款禁止具有市场支配地位的经营者从事以不公平的高价销售商品或者以不公平的低价购买商品、没有正当理由以低于成本的价格销售商品、没有正当理由拒绝与交易相对人进行交易、没有正当理由限定交易相对人只能与其或者其指定的经营者进行交易等滥用市场支配地位的行为，第 30 条要求国务院反垄断执法机构自收到符合规定的文件、资料之日起三十日内对申报的经营者集中进行初步审查并作出是否实施进一步审查的决定，第 31 条要求国务院反垄断执法机构决定实施进一步审查的应当自决定之日起九十日内审查完毕、经书面通知经营者可以延长但最长不得超过六十日（合计最长一百五十日）。

模块 `CnLaw.Semantics.Economic.MarketRegulation.MonopolyAgreementsAndConcentrationReview`，命名空间 `CnLaw.Semantics.Economic.MarketRegulation.MonopolyAgreementsAndConcentrationReview`。

某竞争关系经营者达成固定商品价格的协议；某经营者与交易相对人约定限定向第三人转售商品最低价格且未能证明不具有排除、限制竞争效果；某经营者组织其他经营者达成垄断协议；某行业协会组织成员联合抵制交易；某具有市场支配地位的经营者没有正当理由以低于成本的价格销售商品；国务院反垄断执法机构收到符合规定的经营者集中申报后第三十一天才作出是否实施进一步审查的决定；该机构决定实施进一步审查后第一百五十一天才作出是否禁止经营者集中的决定。各项禁止要件与期限义务的构成需要逐条核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 17 条第 1 款 | 达成固定或者变更商品价格（`fixedPrice`）、限制商品生产数量或者销售数量（`restrictedOutput`）、分割销售市场或者原材料采购市场（`dividedMarket`）、限制购买新技术新设备或者限制开发新技术新产品（`restrictedTech`）、联合抵制交易（`boycottedTrade`）协议之一的，禁止成立；均不成立的，禁止否定；混合待核的，未定。 | `art17_horizontal_agreement_iff`, `art17_horizontal_agreement_negated_iff`, `art17_horizontal_agreement_undetermined_iff`, `art17_horizontal_agreement_boundaries`, `art17_horizontal_agreement_unknown_boundaries` |
| 第 18 条 | 达成固定向第三人转售商品价格（`fixedResalePrice`）或者限定向第三人转售商品最低价格（`minimumResalePrice`）的协议，且未能证明不具有排除、限制竞争效果（`provedNoAnticompetitiveEffect` 明确否定）的，禁止成立；未达成该类协议或者已证明不具有排除、限制竞争效果的，禁止否定；达成协议已确认而证明情况待核的，未定。 | `art18_resale_price_iff`, `art18_resale_price_negated_iff`, `art18_resale_price_undetermined_iff`, `art18_resale_price_boundaries`, `art18_resale_price_unknown_boundaries` |
| 第 19 条 | 经营者组织其他经营者达成垄断协议（`organizedAgreement`）或者为其提供实质性帮助（`providedSubstantialHelp`）的，禁止成立；两者均不成立的，禁止否定；混合待核的，未定。 | `art19_organizing_help_iff`, `art19_organizing_help_negated_iff`, `art19_organizing_help_undetermined_iff`, `art19_organizing_help_boundaries`, `art19_organizing_help_unknown_boundaries` |
| 第 21 条 | 行业协会组织（`organizedMemberMonopoly`）或者协助（`assistedMemberMonopoly`）本行业的经营者从事本章禁止的垄断行为的，禁止成立；均不成立的，禁止否定；混合待核的，未定。 | `art21_trade_association_iff`, `art21_trade_association_negated_iff`, `art21_trade_association_undetermined_iff`, `art21_trade_association_boundaries`, `art21_trade_association_unknown_boundaries` |
| 第 22 条第 1 款 | 具有市场支配地位（`dominantMarketPosition`）的经营者从事以不公平的高价销售商品或者以不公平的低价购买商品（`unfairHighPrice`）、没有正当理由以低于成本的价格销售商品（`belowCostSale`）、没有正当理由拒绝与交易相对人进行交易（`refusalToDeal`）、没有正当理由限定交易相对人只能与其或者其指定的经营者进行交易（`exclusiveDealing`）之一的，禁止成立；不具有市场支配地位或者未从事所列行为的，禁止否定；混合待核的，未定。 | `art22_abuse_of_dominance_iff`, `art22_abuse_of_dominance_negated_iff`, `art22_abuse_of_dominance_undetermined_iff`, `art22_abuse_of_dominance_boundaries`, `art22_abuse_of_dominance_unknown_boundaries` |
| 第 30 条 | 国务院反垄断执法机构收到符合规定的文件、资料（`notificationReceived`）后，自收到之日起的日数（`daysToInitialDecision`）超过三十日仍未作出是否实施进一步审查的决定的，违反三十日内初步审查并作出决定义务成立；三十日以内作出决定的不成立；日数未核定（none）且已收到申报的，未定；未收到符合规定申报的，不成立。 | `art30_initial_review_spec_none`, `art30_initial_review_spec_some`, `art30_initial_review_spec_some_true`, `art30_initial_review_spec_some_false`, `art30_initial_review_iff`, `art30_initial_review_negated_iff`, `art30_initial_review_undetermined_iff`, `art30_initial_review_boundaries`, `art30_initial_review_unknown_boundaries` |
| 第 31 条 | 国务院反垄断执法机构决定实施进一步审查（`furtherReviewDecided`）后，自决定之日起的日数（`daysToFinalDecision`）超过一百五十日（九十日法定审查期限加上最长六十日延长期限）仍未作出是否禁止经营者集中的决定的，违反审查期限义务成立；一百五十日以内作出决定的不成立；日数未核定（none）且已决定实施进一步审查的，未定；未决定实施进一步审查的，不成立。 | `art31_further_review_spec_none`, `art31_further_review_spec_some`, `art31_further_review_spec_some_true`, `art31_further_review_spec_some_false`, `art31_further_review_iff`, `art31_further_review_negated_iff`, `art31_further_review_undetermined_iff`, `art31_further_review_boundaries`, `art31_further_review_unknown_boundaries` |

第 17 条第 1 款第（六）项国务院反垄断执法机构认定的其他垄断协议与第 17 条第 2 款经营者达成垄断协议的定义、第 18 条第 1 款第（三）项其他纵向垄断协议与第 3 款市场份额低于标准不予禁止、第 22 条第 1 款第（五）项至第（七）项搭售或者附加其他不合理交易条件、差别待遇、其他滥用市场支配地位行为与第 2 款利用数据和算法技术以及平台规则从事滥用行为、第 23 条至第 27 条市场支配地位认定因素与推定、第 28 条与第 29 条经营者集中申报与审查、第 30 条第 2 款逾期未作出决定经营者可以实施集中、第 31 条第 2 款可以延长审查期限的具体情形与第 3 款逾期未作出决定经营者可以实施集中、第 32 条至第 38 条经营者集中审查程序、第 56 条至第 58 条法律责任，不在本专题模型范围。是否具有市场支配地位、是否具有正当理由、是否达成相关协议以及文件资料是否符合规定，由适用者作为外部事实认定。

各项结论区分成立、不成立和待核。例如具有市场支配地位成立而没有正当理由拒绝与交易相对人进行交易待核时，第 22 条禁止待核，但该行为明确成立时禁止成立；已收到符合规定的经营者集中申报而作出初步审查决定所需日数未核定时，第 30 条违反待核，但日数明确为三十一日的违反成立；日数明确为三十日的不成立；决定实施进一步审查后日数明确为一百五十日的，第 31 条违反否定，明确为一百五十一日的违反成立。

### 示例

- E1：`fixedPrice = .established`，其余四项 `= .negated` ⇒ 第 17 条第 1 款禁止成立。
- E2：`fixedResalePrice = .established`，`minimumResalePrice = .negated`，`provedNoAnticompetitiveEffect = .negated` ⇒ 第 18 条禁止成立。
- E3：`organizedAgreement = .established`，`providedSubstantialHelp = .negated` ⇒ 第 19 条禁止成立。
- E4：`organizedMemberMonopoly = .negated`，`assistedMemberMonopoly = .established` ⇒ 第 21 条禁止成立。
- E5：`dominantMarketPosition = .established`，`belowCostSale = .established`，其余三项 `= .negated` ⇒ 第 22 条禁止成立。
- E6：`notificationReceived = .established`，`daysToInitialDecision = some 31` ⇒ 第 30 条违反成立。
- E7：`furtherReviewDecided = .established`，`daysToFinalDecision = some 151` ⇒ 第 31 条违反成立。

### 反例

- S1：`fixedPrice = .negated`，`restrictedOutput = .negated`，`dividedMarket = .negated`，`restrictedTech = .negated`，`boycottedTrade = .negated` ⇒ 第 17 条第 1 款禁止否定。
- S2：`fixedResalePrice = .established`，`minimumResalePrice = .negated`，`provedNoAnticompetitiveEffect = .established` ⇒ 第 18 条禁止否定（已证明不具有排除、限制竞争效果）。
- S3：`organizedAgreement = .negated`，`providedSubstantialHelp = .negated` ⇒ 第 19 条禁止否定。
- S4：`dominantMarketPosition = .negated`，其余任取 ⇒ 第 22 条禁止否定（不具有市场支配地位）。
- S5：`notificationReceived = .established`，`daysToInitialDecision = some 30` ⇒ 第 30 条违反否定（三十日内作出决定）。
- S6：`furtherReviewDecided = .established`，`daysToFinalDecision = some 150` ⇒ 第 31 条违反否定（一百五十日内作出决定）。
- S7：`furtherReviewDecided = .negated`，其余任取 ⇒ 第 31 条违反否定（未决定实施进一步审查）。

三态说明：事实取成立、否定、待核三值。对于垄断协议与滥用市场支配地位禁止，任一要件明确成立即足以成立（如横向协议五类中任一类成立），全部要件明确否定时禁止否定，其余情形待核；第 18 条中协议达成明确成立且经营者未证明不具有排除、限制竞争效果时禁止成立，协议明确否定或者证明明确成立时禁止否定，其余待核。对于期限义务，收到申报或者决定实施进一步审查成立而日数未核定（none）时违反待核，日数明确超过三十日或者一百五十日的违反成立，日数明确在期限以内的违反否定，未收到申报或者未决定实施进一步审查时违反否定。
