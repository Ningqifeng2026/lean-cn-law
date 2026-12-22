## 混淆行为、帮助混淆、商业贿赂、折扣佣金未如实入账、虚假宣传、侵犯商业秘密、违法有奖销售、商业诋毁、网络不正当竞争、平台强制低于成本销售、调查措施未经批准，何时违反《反不正当竞争法》？

[《中华人民共和国反不正当竞争法》](https://flk.npc.gov.cn/)（cn_05_016）于 2025-06-27 修订，2025-10-15 起施行。本专题审查第7条混淆行为与帮助他人实施混淆行为，第8条商业贿赂与折扣、佣金如实入账义务，第9条虚假或者引人误解的商业宣传与帮助他人虚假宣传，第10条侵犯商业秘密，第11条违法有奖销售与抽奖式有奖销售最高奖金额超过五万元，第12条商业诋毁，第13条网络不正当竞争中的妨碍破坏行为与不正当获取使用他人数据，第14条平台经营者强制或者变相强制平台内经营者低于成本销售，以及第16条监督检查部门采取调查措施应当向主要负责人书面报告并经批准。

模块 `CnLaw.Semantics.CivilCommercial.IntellectualProperty.UnfairCompetitionConduct`，命名空间 `CnLaw.Semantics.CivilCommercial.IntellectualProperty.UnfairCompetitionConduct`。

某经营者擅自使用他人有一定影响的商品包装并足以引人误认；某经营者帮助他人实施混淆行为；某经营者贿赂交易相对方工作人员以谋取交易机会；某经营者支付折扣但未如实入账；某经营者对其商品销售状况作虚假宣传并通过组织虚假交易帮助他人进行虚假宣传；某经营者以电子侵入手段获取权利人商业秘密后披露使用；某经营者抽奖式有奖销售最高奖金额为六万元；某平台经营者强制平台内商家低于成本销售并扰乱市场竞争秩序；某监督检查部门采取调查措施前仅口头请示而未书面报告主要负责人并未获批准。各项禁止与义务的构成要件需要逐条核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 7 条第 1 款 | 实施混淆行为（`implementedConfusingConduct`）且引人误认为他人商品或者与他人存在特定联系（`likelyToMisidentify`）的，违反成立；任一否定的，不成立。 | `art07_confusion_iff`, `art07_confusion_negated_iff`, `art07_confusion_undetermined_iff`, `art07_confusion_boundaries`, `art07_confusion_unknown_boundaries` |
| 第 7 条第 3 款 | 帮助他人实施混淆行为（`aidedOthersConfusion`）且他人实施混淆行为（`othersCommittedConfusion`）的，违反成立；任一否定的，不成立。 | `art07_aiding_iff`, `art07_aiding_negated_iff`, `art07_aiding_undetermined_iff`, `art07_aiding_boundaries`, `art07_aiding_unknown_boundaries` |
| 第 8 条第 1 款 | 采用给予财物或者其他手段贿赂（`gavePropertyOrOtherBribes`）且以谋取交易机会或者竞争优势为目的（`soughtTransactionOrCompetitiveAdvantage`）的，违反成立；任一否定的，不成立。 | `art08_bribery_iff`, `art08_bribery_negated_iff`, `art08_bribery_undetermined_iff`, `art08_bribery_boundaries`, `art08_bribery_unknown_boundaries` |
| 第 8 条第 3 款 | 支付或者接受折扣、佣金（`paidOrReceivedDiscountOrCommission`）时，如实入账（`truthfullyRecorded`）的义务成立；义务成立而未如实入账的，违反成立；如实入账的否定；未支付或者接受的，不设义务。 | `art08_discount_duty_iff`, `art08_discount_duty_negated_iff`, `art08_discount_duty_undetermined_iff`, `art08_discount_violation_iff`, `art08_discount_violation_negated_iff`, `art08_discount_violation_undetermined_iff` |
| 第 9 条第 1 款 | 实施商业宣传（`madeCommercialPublicity`）且内容虚假或者引人误解（`falseOrMisleading`）的，违反成立；任一否定的，不成立。 | `art09_false_publicity_iff`, `art09_false_publicity_negated_iff`, `art09_false_publicity_undetermined_iff`, `art09_false_publicity_boundaries`, `art09_false_publicity_unknown_boundaries` |
| 第 9 条第 2 款 | 通过组织虚假交易、虚假评价等方式帮助其他经营者（`helpedOthersViaFalseTransactionsOrReviews`）且其他经营者据此进行虚假或者引人误解的商业宣传（`othersFalsePublicity`）的，违反成立；任一否定的，不成立。 | `art09_aiding_publicity_iff`, `art09_aiding_publicity_negated_iff`, `art09_aiding_publicity_undetermined_iff`, `art09_aiding_publicity_boundaries`, `art09_aiding_publicity_unknown_boundaries` |
| 第 10 条第 1 款 | 以不正当手段获取商业秘密（`obtainedByImproperMeans`）、披露使用或者允许他人使用以不正当手段获取的商业秘密（`disclosedOrUsedImproperlyObtained`）、违反保密义务或者要求披露使用允许他人使用或者教唆引诱帮助他人实施（`breachedConfidentialityOrAidedInfringement`）任一项成立的，违反成立；三项均否定的，不成立。 | `art10_trade_secret_iff`, `art10_trade_secret_negated_iff`, `art10_trade_secret_undetermined_iff`, `art10_trade_secret_boundaries`, `art10_trade_secret_unknown_boundaries` |
| 第 11 条第 1 项至第 3 项 | 有奖销售信息不明确影响兑奖（`unclearPrizeInfoAffectingRedemption`）、活动开始后无正当理由变更信息（`changedPrizeInfoWithoutReason`）、欺骗方式有奖销售（`fraudulentPrizeSales`）任一项成立的，违反成立；三项均否定的，不成立。 | `art11_prize_violation_iff`, `art11_prize_violation_negated_iff`, `art11_prize_violation_undetermined_iff`, `art11_prize_violation_boundaries`, `art11_prize_violation_unknown_boundaries` |
| 第 11 条第 4 项 | 进行抽奖式有奖销售（`prizeSalesConducted`）且最高奖金额（`maxPrizeAmount`）超过五万元的，违反成立；五万元以下的不成立；金额未核定（none）的未定；未进行抽奖式有奖销售的不成立。 | `art11_prize_cap_spec_none`, `art11_prize_cap_spec_some`, `art11_prize_cap_spec_some_true`, `art11_prize_cap_spec_some_false`, `art11_prize_cap_iff`, `art11_prize_cap_negated_iff`, `art11_prize_cap_undetermined_iff`, `art11_prize_cap_boundaries`, `art11_prize_cap_unknown_boundaries` |
| 第 12 条 | 编造、传播或者指使他人编造、传播虚假信息或者误导性信息（`fabricatedOrSpreadFalseInfo`）且损害其他经营者商业信誉、商品声誉（`harmedBusinessReputation`）的，违反成立；任一否定的，不成立。 | `art12_defamation_iff`, `art12_defamation_negated_iff`, `art12_defamation_undetermined_iff`, `art12_defamation_boundaries`, `art12_defamation_unknown_boundaries` |
| 第 13 条第 2 款 | 利用数据和算法、技术、平台规则等（`usedDataAlgorithmTechOrPlatformRules`）且妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行（`obstructedOthersNetworkProductOrService`）的，违反成立；任一否定的，不成立。 | `art13_obstruction_iff`, `art13_obstruction_negated_iff`, `art13_obstruction_undetermined_iff`, `art13_obstruction_boundaries`, `art13_obstruction_unknown_boundaries` |
| 第 13 条第 3 款 | 以不正当方式获取、使用其他经营者合法持有的数据（`obtainedOrUsedOthersDataByImproperMeans`）且损害其他经营者合法权益（`damagedOthersLawfulRights`）的，违反成立；任一否定的，不成立。 | `art13_data_iff`, `art13_data_negated_iff`, `art13_data_undetermined_iff`, `art13_data_boundaries`, `art13_data_unknown_boundaries` |
| 第 14 条 | 平台经营者强制或者变相强制平台内经营者低于成本销售商品（`forcedBelowCostSale`）且扰乱市场竞争秩序（`disruptedCompetitiveOrder`）的，违反成立；任一否定的，不成立。 | `art14_platform_below_cost_iff`, `art14_platform_below_cost_negated_iff`, `art14_platform_below_cost_undetermined_iff`, `art14_platform_below_cost_boundaries`, `art14_platform_below_cost_unknown_boundaries` |
| 第 16 条第 2 款 | 采取调查措施（`measureTaken`）时，向主要负责人书面报告（`writtenReportToHead`）并经批准（`approved`）的义务成立；义务成立而任一项未履行的，违反成立；两项均履行时否定；未采取措施时不设义务。 | `art16_approval_duty_iff`, `art16_approval_duty_negated_iff`, `art16_approval_duty_undetermined_iff`, `art16_approval_violation_iff`, `art16_approval_violation_negated_iff`, `art16_approval_violation_undetermined_iff` |

第 2 条不正当竞争行为定义、第 4 条监督检查部门职责、第 7 条第 2 款将他人商标作为企业名称字号使用或者设置为搜索关键词、第 8 条第 2 款收受贿赂禁止与第 8 条第 4 款工作人员贿赂行为归属、第 10 条第 2 款至第 4 款视为侵犯商业秘密与商业秘密定义、第 13 条第 1 款与第 4 款、第 15 条至第 20 条监督检查程序与措施细目、第 21 条至第 39 条法律责任与附则，不在本专题模型范围。各项行为的认定与行政处罚裁量依照本法及配套规定执行，不在本模型展开。

各项结论区分成立、不成立和待核。例如混淆行为成立而是否引人误认待核时，第 7 条第 1 款违反待核，但引人误认明确否定时违反否定；商业宣传成立而内容是否虚假待核时，第 9 条第 1 款违反待核；有奖销售最高奖金额未核定且存在抽奖式有奖销售时，第 11 条第 4 项违反待核，但金额明确超过五万元的违反成立；采取调查措施成立而书面报告或者批准任一明确否定的，第 16 条第 2 款违反成立。

### 示例

- E1：`implementedConfusingConduct = .established`，`likelyToMisidentify = .established` ⇒ 第 7 条第 1 款违反成立。
- E2：`gavePropertyOrOtherBribes = .established`，`soughtTransactionOrCompetitiveAdvantage = .established` ⇒ 第 8 条第 1 款违反成立。
- E3：`madeCommercialPublicity = .established`，`falseOrMisleading = .established` ⇒ 第 9 条第 1 款违反成立。
- E4：`obtainedByImproperMeans = .negated`，`disclosedOrUsedImproperlyObtained = .negated`，`breachedConfidentialityOrAidedInfringement = .established` ⇒ 第 10 条第 1 款违反成立。
- E5：`prizeSalesConducted = .established`，`maxPrizeAmount = some 60000` ⇒ 第 11 条第 4 项违反成立。
- E6：`forcedBelowCostSale = .established`，`disruptedCompetitiveOrder = .established` ⇒ 第 14 条违反成立。
- E7：`measureTaken = .established`，`writtenReportToHead = .negated`，`approved = .established` ⇒ 第 16 条第 2 款违反成立。

### 反例

- S1：`madeCommercialPublicity = .established`，`falseOrMisleading = .negated` ⇒ 第 9 条第 1 款违反否定（宣传内容不虚假、不引人误解）。
- S2：`paidOrReceivedDiscountOrCommission = .negated`，其余任取 ⇒ 第 8 条第 3 款义务与违反均否定（未支付或者接受折扣、佣金）。
- S3：`prizeSalesConducted = .established`，`maxPrizeAmount = some 50000` ⇒ 第 11 条第 4 项违反否定（未超过五万元）。
- S4：`obtainedOrUsedOthersDataByImproperMeans = .established`，`damagedOthersLawfulRights = .negated` ⇒ 第 13 条第 3 款违反否定（未损害其他经营者合法权益）。
- S5：`measureTaken = .established`，`writtenReportToHead = .established`，`approved = .established` ⇒ 第 16 条第 2 款违反否定（已书面报告并经批准）。
- S6：`measureTaken = .negated`，其余任取 ⇒ 第 16 条第 2 款义务与违反均否定（未采取调查措施）。

三态说明：事实取成立、否定、待核三值。当禁止构成要件或者义务触发事实被明确否定时，违反直接否定；当适用前提成立而部分要件待核且其余要件未被明确否定时，违反结论待核；当任一构成要件被明确确认（如最高奖金额超过五万元、实施贿赂）或者履行要件被明确否定时，即使其他要件待核，违反也已经成立。
