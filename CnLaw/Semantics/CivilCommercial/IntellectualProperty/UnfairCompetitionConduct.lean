import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国反不正当竞争法》（2025 年修订）：混淆、商业贿赂、虚假宣传、侵犯商业秘密、违法有奖销售、商业诋毁、网络不正当竞争、平台强制低于成本销售与调查措施批准

2025 年 6 月 27 日修订，2025 年 10 月 15 日施行。全国库经济法 `cn_05_016`。

第 7 条禁止实施混淆行为及帮助他人实施混淆行为；
第 8 条禁止商业贿赂，折扣、佣金应当如实入账；
第 9 条禁止虚假或者引人误解的商业宣传以及帮助他人进行虚假宣传；
第 10 条禁止侵犯商业秘密的各类行为；
第 11 条禁止有奖销售信息不明确影响兑奖、无正当理由变更有奖销售信息、欺骗方式有奖销售以及抽奖式有奖销售最高奖金额超过五万元；
第 12 条禁止编造、传播虚假信息或者误导性信息损害商业信誉、商品声誉；
第 13 条禁止利用数据和算法、技术、平台规则等妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行，以及以不正当方式获取、使用其他经营者合法持有的数据；
第 14 条禁止平台经营者强制或者变相强制平台内经营者以低于成本的价格销售商品；
第 16 条监督检查部门采取调查措施应当向主要负责人书面报告并经批准。
-/

namespace CnLaw.Semantics.CivilCommercial.IntellectualProperty.UnfairCompetitionConduct
open CnLaw CnLaw.Organization

/-- 第7条第1款：经营者不得实施混淆行为，引人误认为是他人商品或者与他人存在特定联系。 -/
@[legal_model] def art07Confusion :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 7 "1"
        "经营者不得实施下列混淆行为，引人误认为是他人商品或者与他人存在特定联系：（一）擅自使用与他人有一定影响的商品名称、包装、装潢等相同或者近似的标识；（二）擅自使用他人有一定影响的名称（包括简称、字号等）、姓名（包括笔名、艺名、网名、译名等）；（三）擅自使用他人有一定影响的域名主体部分、网站名称、网页、新媒体账号名称、应用程序名称或者图标等；（四）其他足以引人误认为是他人商品或者与他人存在特定联系的混淆行为。"
     methods := [.literal]
     conclusion := "经营者实施混淆行为（`implementedConfusingConduct` 确认）且引人误认为是他人商品或者与他人存在特定联系（`likelyToMisidentify` 确认）的，违反第7条第1款禁止成立；未实施混淆行为或者不足以引人误认的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第7条第1款禁止经营者实施混淆行为、引人误认为是他人商品或者与他人存在特定联系的规则。混淆行为的具体情形包括擅自使用他人有一定影响的商品名称、包装、装潢等标识，擅自使用他人有一定影响的名称、姓名、域名主体部分、网站名称、网页、新媒体账号名称、应用程序名称或者图标等以及足以引人误认的其他混淆行为；第7条第2款将他人商标作为企业名称字号使用或者设置为搜索关键词以及第7条第3款帮助他人实施混淆行为另设模型。是否属于擅自使用、是否引人误认由适用者作为外部事实认定。"
     externalFacts := [
       "经营者是否实施混淆行为（`implementedConfusingConduct`）",
       "是否引人误认为是他人商品或者与他人存在特定联系（`likelyToMisidentify`）"
     ] },
   fun implementedConfusingConduct likelyToMisidentify =>
     implementedConfusingConduct.and likelyToMisidentify⟩

theorem art07_confusion_iff (a b : FactStatus) :
    art07Confusion.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art07_confusion_negated_iff (a b : FactStatus) :
    art07Confusion.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art07_confusion_undetermined_iff (a b : FactStatus) :
    art07Confusion.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art07_confusion_boundaries :
    art07Confusion.expected .established .established = .established ∧
      art07Confusion.expected .established .negated = .negated ∧
      art07Confusion.expected .negated .established = .negated ∧
      art07Confusion.expected .negated .negated = .negated := by
  decide

theorem art07_confusion_unknown_boundaries :
    art07Confusion.expected .undetermined .established = .undetermined ∧
      art07Confusion.expected .established .undetermined = .undetermined ∧
      art07Confusion.expected .undetermined .negated = .negated ∧
      art07Confusion.expected .negated .undetermined = .negated := by
  decide

/-- 第7条第3款：经营者不得帮助他人实施混淆行为。 -/
@[legal_model] def art07AidingConfusion :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 7 "3"
        "经营者不得帮助他人实施混淆行为。"
     methods := [.literal]
     conclusion := "经营者帮助他人实施混淆行为（`aidedOthersConfusion` 确认）且他人实施混淆行为（`othersCommittedConfusion` 确认）的，违反第7条第3款禁止成立；未实施帮助或者他人未实施混淆行为的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第7条第3款禁止经营者帮助他人实施混淆行为的规则。第7条第1款经营者自身实施混淆行为、第7条第2款将他人商标作为企业名称字号使用或者设置为搜索关键词另设规则不在本模型展开。是否属于帮助行为、他人是否实施混淆行为由适用者作为外部事实认定。"
     externalFacts := [
       "经营者是否帮助他人实施混淆行为（`aidedOthersConfusion`）",
       "他人是否实施混淆行为（`othersCommittedConfusion`）"
     ] },
   fun aidedOthersConfusion othersCommittedConfusion =>
     aidedOthersConfusion.and othersCommittedConfusion⟩

theorem art07_aiding_iff (a b : FactStatus) :
    art07AidingConfusion.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art07_aiding_negated_iff (a b : FactStatus) :
    art07AidingConfusion.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art07_aiding_undetermined_iff (a b : FactStatus) :
    art07AidingConfusion.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art07_aiding_boundaries :
    art07AidingConfusion.expected .established .established = .established ∧
      art07AidingConfusion.expected .established .negated = .negated ∧
      art07AidingConfusion.expected .negated .established = .negated ∧
      art07AidingConfusion.expected .negated .negated = .negated := by
  decide

theorem art07_aiding_unknown_boundaries :
    art07AidingConfusion.expected .undetermined .established = .undetermined ∧
      art07AidingConfusion.expected .established .undetermined = .undetermined ∧
      art07AidingConfusion.expected .undetermined .negated = .negated ∧
      art07AidingConfusion.expected .negated .undetermined = .negated := by
  decide

/-- 第8条第1款：经营者不得采用给予财物或者其他手段贿赂交易相对方的工作人员、受交易相对方委托办理相关事务的单位或者个人、利用职权或者影响力影响交易的单位或者个人，以谋取交易机会或者竞争优势。 -/
@[legal_model] def art08Bribery :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 8 "1"
        "经营者不得采用给予财物或者其他手段贿赂下列单位或者个人，以谋取交易机会或者竞争优势：（一）交易相对方的工作人员；（二）受交易相对方委托办理相关事务的单位或者个人；（三）利用职权或者影响力影响交易的单位或者个人。"
     methods := [.literal]
     conclusion := "经营者采用给予财物或者其他手段贿赂有关单位和个人（`gavePropertyOrOtherBribes` 确认）且以谋取交易机会或者竞争优势为目的（`soughtTransactionOrCompetitiveAdvantage` 确认）的，违反第8条第1款禁止成立；未实施贿赂或者未谋取交易机会、竞争优势的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第8条第1款禁止经营者贿赂交易相对方工作人员、受委托办理相关事务的单位或者个人以及利用职权或者影响力影响交易的单位或者个人以谋取交易机会或者竞争优势的规则。第8条第2款相关单位和个人不得收受贿赂、第8条第3款折扣佣金如实入账义务、第8条第4款工作人员贿赂行为归属经营者的认定规则另设模型或者不在本模型范围。贿赂手段与对象是否属于本款范围由适用者作为外部事实认定。"
     externalFacts := [
       "经营者是否采用给予财物或者其他手段贿赂有关单位和个人（`gavePropertyOrOtherBribes`）",
       "是否以谋取交易机会或者竞争优势为目的（`soughtTransactionOrCompetitiveAdvantage`）"
     ] },
   fun gavePropertyOrOtherBribes soughtTransactionOrCompetitiveAdvantage =>
     gavePropertyOrOtherBribes.and soughtTransactionOrCompetitiveAdvantage⟩

theorem art08_bribery_iff (a b : FactStatus) :
    art08Bribery.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art08_bribery_negated_iff (a b : FactStatus) :
    art08Bribery.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art08_bribery_undetermined_iff (a b : FactStatus) :
    art08Bribery.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art08_bribery_boundaries :
    art08Bribery.expected .established .established = .established ∧
      art08Bribery.expected .established .negated = .negated ∧
      art08Bribery.expected .negated .established = .negated ∧
      art08Bribery.expected .negated .negated = .negated := by
  decide

theorem art08_bribery_unknown_boundaries :
    art08Bribery.expected .undetermined .established = .undetermined ∧
      art08Bribery.expected .established .undetermined = .undetermined ∧
      art08Bribery.expected .undetermined .negated = .negated ∧
      art08Bribery.expected .negated .undetermined = .negated := by
  decide

/-- 第8条第3款：经营者向交易相对方支付折扣、向中间人支付佣金的，应当如实入账。接受折扣、佣金的经营者也应当如实入账。 -/
@[legal_model] structure Art08DiscountAccountingOutcome where
  /-- 经营者在交易活动中支付或者接受折扣、佣金时，如实入账的义务成立 -/
  dutyApplies : FactStatus
  /-- 支付或者接受的折扣、佣金未如实入账 -/
  violated : FactStatus

@[legal_model] def art08DiscountAccountingDuty :
    LegalModel (FactStatus → FactStatus → Art08DiscountAccountingOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 8 "3"
        "经营者在交易活动中，可以以明示方式向交易相对方支付折扣，或者向中间人支付佣金。经营者向交易相对方支付折扣、向中间人支付佣金的，应当如实入账。接受折扣、佣金的经营者也应当如实入账。"
     methods := [.literal]
     conclusion := "经营者在交易活动中支付或者接受折扣、佣金（`paidOrReceivedDiscountOrCommission`）时，如实入账（`truthfullyRecorded`）的义务（`dutyApplies`）成立；义务成立而未如实入账的，违反（`violated`）成立；义务成立而入账情况未定的，未定；未支付或者接受折扣、佣金的，本模型不设该义务。"
     scopeNote := "只核第8条第3款经营者支付折扣、佣金以及接受折扣、佣金的经营者应当如实入账的义务。以明示方式支付折扣、佣金的允许性规定不在本模型设为义务；第8条第1款商业贿赂禁止另设模型。是否属于折扣或者佣金、是否如实入账由适用者根据财务记载等作为外部事实认定。"
     externalFacts := [
       "经营者是否在交易活动中支付或者接受折扣、佣金（`paidOrReceivedDiscountOrCommission`）",
       "是否如实入账（`truthfullyRecorded`）"
     ] },
   fun paidOrReceivedDiscountOrCommission truthfullyRecorded =>
     let duty := paidOrReceivedDiscountOrCommission
     { dutyApplies := duty
       violated := duty.and truthfullyRecorded.not }⟩

-- `paidOrReceivedDiscountOrCommission`：经营者在交易活动中支付或者接受折扣、佣金
-- `truthfullyRecorded`：如实入账

theorem art08_discount_duty_iff (a b : FactStatus) :
    (art08DiscountAccountingDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art08_discount_duty_negated_iff (a b : FactStatus) :
    (art08DiscountAccountingDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art08_discount_duty_undetermined_iff (a b : FactStatus) :
    (art08DiscountAccountingDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art08_discount_violation_iff (a b : FactStatus) :
    (art08DiscountAccountingDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art08_discount_violation_negated_iff (a b : FactStatus) :
    (art08DiscountAccountingDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art08_discount_violation_undetermined_iff (a b : FactStatus) :
    (art08DiscountAccountingDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第9条第1款：经营者不得对其商品的性能、功能、质量、销售状况、用户评价、曾获荣誉等作虚假或者引人误解的商业宣传，欺骗、误导消费者和其他经营者。 -/
@[legal_model] def art09FalsePublicity :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 9 "1"
        "经营者不得对其商品的性能、功能、质量、销售状况、用户评价、曾获荣誉等作虚假或者引人误解的商业宣传，欺骗、误导消费者和其他经营者。"
     methods := [.literal]
     conclusion := "经营者实施商业宣传（`madeCommercialPublicity` 确认）且宣传内容虚假或者引人误解（`falseOrMisleading` 确认）的，违反第9条第1款禁止成立；未实施商业宣传或者宣传内容不虚假、不引人误解的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第9条第1款禁止经营者对商品性能、功能、质量、销售状况、用户评价、曾获荣誉等作虚假或者引人误解的商业宣传欺骗、误导消费者和其他经营者的规则。第9条第2款通过组织虚假交易、虚假评价等方式帮助其他经营者进行虚假宣传另设模型。宣传内容是否虚假或者引人误解由适用者作为外部事实认定。"
     externalFacts := [
       "经营者是否实施商业宣传（`madeCommercialPublicity`）",
       "宣传内容是否虚假或者引人误解（`falseOrMisleading`）"
     ] },
   fun madeCommercialPublicity falseOrMisleading =>
     madeCommercialPublicity.and falseOrMisleading⟩

theorem art09_false_publicity_iff (a b : FactStatus) :
    art09FalsePublicity.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art09_false_publicity_negated_iff (a b : FactStatus) :
    art09FalsePublicity.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art09_false_publicity_undetermined_iff (a b : FactStatus) :
    art09FalsePublicity.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art09_false_publicity_boundaries :
    art09FalsePublicity.expected .established .established = .established ∧
      art09FalsePublicity.expected .established .negated = .negated ∧
      art09FalsePublicity.expected .negated .established = .negated ∧
      art09FalsePublicity.expected .negated .negated = .negated := by
  decide

theorem art09_false_publicity_unknown_boundaries :
    art09FalsePublicity.expected .undetermined .established = .undetermined ∧
      art09FalsePublicity.expected .established .undetermined = .undetermined ∧
      art09FalsePublicity.expected .undetermined .negated = .negated ∧
      art09FalsePublicity.expected .negated .undetermined = .negated := by
  decide

/-- 第9条第2款：经营者不得通过组织虚假交易、虚假评价等方式，帮助其他经营者进行虚假或者引人误解的商业宣传。 -/
@[legal_model] def art09AidingFalsePublicity :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 9 "2"
        "经营者不得通过组织虚假交易、虚假评价等方式，帮助其他经营者进行虚假或者引人误解的商业宣传。"
     methods := [.literal]
     conclusion := "经营者通过组织虚假交易、虚假评价等方式帮助其他经营者（`helpedOthersViaFalseTransactionsOrReviews` 确认）且其他经营者据此进行虚假或者引人误解的商业宣传（`othersFalsePublicity` 确认）的，违反第9条第2款禁止成立；未实施帮助或者他人未实施虚假宣传的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第9条第2款禁止经营者通过组织虚假交易、虚假评价等方式帮助其他经营者进行虚假或者引人误解的商业宣传的规则。第9条第1款经营者自身虚假宣传另设模型。帮助方式与是否属于虚假交易、虚假评价由适用者作为外部事实认定。"
     externalFacts := [
       "经营者是否通过组织虚假交易、虚假评价等方式帮助其他经营者（`helpedOthersViaFalseTransactionsOrReviews`）",
       "其他经营者是否据此进行虚假或者引人误解的商业宣传（`othersFalsePublicity`）"
     ] },
   fun helpedOthersViaFalseTransactionsOrReviews othersFalsePublicity =>
     helpedOthersViaFalseTransactionsOrReviews.and othersFalsePublicity⟩

theorem art09_aiding_publicity_iff (a b : FactStatus) :
    art09AidingFalsePublicity.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art09_aiding_publicity_negated_iff (a b : FactStatus) :
    art09AidingFalsePublicity.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art09_aiding_publicity_undetermined_iff (a b : FactStatus) :
    art09AidingFalsePublicity.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art09_aiding_publicity_boundaries :
    art09AidingFalsePublicity.expected .established .established = .established ∧
      art09AidingFalsePublicity.expected .established .negated = .negated ∧
      art09AidingFalsePublicity.expected .negated .established = .negated ∧
      art09AidingFalsePublicity.expected .negated .negated = .negated := by
  decide

theorem art09_aiding_publicity_unknown_boundaries :
    art09AidingFalsePublicity.expected .undetermined .established = .undetermined ∧
      art09AidingFalsePublicity.expected .established .undetermined = .undetermined ∧
      art09AidingFalsePublicity.expected .undetermined .negated = .negated ∧
      art09AidingFalsePublicity.expected .negated .undetermined = .negated := by
  decide

/-- 第10条第1款：经营者不得实施侵犯商业秘密的行为：以不正当手段获取、披露使用或者允许他人使用、违反保密义务披露使用或者允许他人使用、教唆引诱帮助他人违反保密义务或者要求等。 -/
@[legal_model] def art10TradeSecretInfringement :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 10 "1"
        "经营者不得实施下列侵犯商业秘密的行为：（一）以盗窃、贿赂、欺诈、胁迫、电子侵入或者其他不正当手段获取权利人的商业秘密；（二）披露、使用或者允许他人使用以前项手段获取的权利人的商业秘密；（三）违反保密义务或者违反权利人有关保守商业秘密的要求，披露、使用或者允许他人使用其所掌握的商业秘密；（四）教唆、引诱、帮助他人违反保密义务或者违反权利人有关保守商业秘密的要求，获取、披露、使用或者允许他人使用权利人的商业秘密。"
     methods := [.literal]
     conclusion := "经营者以盗窃、贿赂、欺诈、胁迫、电子侵入或者其他不正当手段获取权利人商业秘密（`obtainedByImproperMeans` 确认）、披露、使用或者允许他人使用以不正当手段获取的商业秘密（`disclosedOrUsedImproperlyObtained` 确认），或者违反保密义务或者权利人有关保守商业秘密的要求披露、使用或者允许他人使用其所掌握的商业秘密（`breachedConfidentialityOrAidedInfringement` 确认）任一项成立的，违反第10条第1款禁止成立；三项均明确否定的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第10条第1款经营者侵犯商业秘密的四项行为，模型将其中教唆、引诱、帮助他人违反保密义务或者要求的情形并入第三项合并判断。第10条第2款经营者以外的其他自然人、法人和非法人组织实施前款行为视为侵犯商业秘密、第10条第3款第三人明知或者应知他人实施违法行为仍获取、披露、使用或者允许他人使用视为侵犯商业秘密，以及第10条第4款商业秘密定义不在本模型展开。是否属于商业秘密、是否属于不正当手段或者违反保密义务由适用者作为外部事实认定。"
     externalFacts := [
       "是否以盗窃、贿赂、欺诈、胁迫、电子侵入或者其他不正当手段获取权利人的商业秘密（`obtainedByImproperMeans`）",
       "是否披露、使用或者允许他人使用以不正当手段获取的权利人的商业秘密（`disclosedOrUsedImproperlyObtained`）",
       "是否违反保密义务或者权利人保守商业秘密的要求，披露、使用或者允许他人使用所掌握的商业秘密，或者教唆、引诱、帮助他人实施上述行为（`breachedConfidentialityOrAidedInfringement`）"
     ] },
   fun obtainedByImproperMeans disclosedOrUsedImproperlyObtained breachedConfidentialityOrAidedInfringement =>
     obtainedByImproperMeans.or (disclosedOrUsedImproperlyObtained.or breachedConfidentialityOrAidedInfringement)⟩

theorem art10_trade_secret_iff (a b c : FactStatus) :
    art10TradeSecretInfringement.expected a b c = .established ↔
      a = .established ∨ b = .established ∨ c = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art10_trade_secret_negated_iff (a b c : FactStatus) :
    art10TradeSecretInfringement.expected a b c = .negated ↔
      a = .negated ∧ b = .negated ∧ c = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art10_trade_secret_undetermined_iff (a b c : FactStatus) :
    art10TradeSecretInfringement.expected a b c = .undetermined ↔
      ¬ (a = .established ∨ b = .established ∨ c = .established) ∧
        ¬ (a = .negated ∧ b = .negated ∧ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art10_trade_secret_boundaries :
    art10TradeSecretInfringement.expected .established .negated .negated = .established ∧
      art10TradeSecretInfringement.expected .negated .established .negated = .established ∧
      art10TradeSecretInfringement.expected .negated .negated .established = .established ∧
      art10TradeSecretInfringement.expected .negated .negated .negated = .negated := by
  decide

theorem art10_trade_secret_unknown_boundaries :
    art10TradeSecretInfringement.expected .undetermined .negated .negated = .undetermined ∧
      art10TradeSecretInfringement.expected .negated .undetermined .negated = .undetermined ∧
      art10TradeSecretInfringement.expected .negated .negated .undetermined = .undetermined ∧
      art10TradeSecretInfringement.expected .undetermined .established .negated = .established := by
  decide

/-- 第11条第1项至第3项：有奖销售信息不明确影响兑奖、无正当理由变更有奖销售信息、采用谎称有奖或者故意让内定人员中奖等欺骗方式进行有奖销售。 -/
@[legal_model] def art11PrizeSalesViolation :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 11 "1"
        "经营者进行有奖销售不得存在下列情形：（一）所设奖的种类、兑奖条件、奖金金额或者奖品等有奖销售信息不明确，影响兑奖；（二）有奖销售活动开始后，无正当理由变更所设奖的种类、兑奖条件、奖金金额或者奖品等有奖销售信息；（三）采用谎称有奖或者故意让内定人员中奖等欺骗方式进行有奖销售；（四）抽奖式的有奖销售，最高奖的金额超过五万元。"
     methods := [.literal]
     conclusion := "经营者有奖销售信息不明确影响兑奖（`unclearPrizeInfoAffectingRedemption` 确认）、有奖销售活动开始后无正当理由变更奖的种类、兑奖条件、奖金金额或者奖品等信息（`changedPrizeInfoWithoutReason` 确认），或者采用谎称有奖、故意让内定人员中奖等欺骗方式进行有奖销售（`fraudulentPrizeSales` 确认）任一项成立的，违反第11条禁止成立；三项均明确否定的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第11条第1项至第3项有奖销售信息不明确影响兑奖、无正当理由变更有奖销售信息以及欺骗方式有奖销售的禁止。第11条第4项抽奖式有奖销售最高奖金额超过五万元的禁止另设模型。有奖销售信息是否明确、变更是否有正当理由、是否属于欺骗方式由适用者作为外部事实认定。"
     externalFacts := [
       "有奖销售信息是否不明确并影响兑奖（`unclearPrizeInfoAffectingRedemption`）",
       "有奖销售活动开始后是否无正当理由变更奖的种类、兑奖条件、奖金金额或者奖品等信息（`changedPrizeInfoWithoutReason`）",
       "是否采用谎称有奖或者故意让内定人员中奖等欺骗方式进行有奖销售（`fraudulentPrizeSales`）"
     ] },
   fun unclearPrizeInfoAffectingRedemption changedPrizeInfoWithoutReason fraudulentPrizeSales =>
     unclearPrizeInfoAffectingRedemption.or (changedPrizeInfoWithoutReason.or fraudulentPrizeSales)⟩

theorem art11_prize_violation_iff (a b c : FactStatus) :
    art11PrizeSalesViolation.expected a b c = .established ↔
      a = .established ∨ b = .established ∨ c = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art11_prize_violation_negated_iff (a b c : FactStatus) :
    art11PrizeSalesViolation.expected a b c = .negated ↔
      a = .negated ∧ b = .negated ∧ c = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art11_prize_violation_undetermined_iff (a b c : FactStatus) :
    art11PrizeSalesViolation.expected a b c = .undetermined ↔
      ¬ (a = .established ∨ b = .established ∨ c = .established) ∧
        ¬ (a = .negated ∧ b = .negated ∧ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art11_prize_violation_boundaries :
    art11PrizeSalesViolation.expected .established .negated .negated = .established ∧
      art11PrizeSalesViolation.expected .negated .established .negated = .established ∧
      art11PrizeSalesViolation.expected .negated .negated .established = .established ∧
      art11PrizeSalesViolation.expected .negated .negated .negated = .negated := by
  decide

theorem art11_prize_violation_unknown_boundaries :
    art11PrizeSalesViolation.expected .undetermined .negated .negated = .undetermined ∧
      art11PrizeSalesViolation.expected .negated .undetermined .negated = .undetermined ∧
      art11PrizeSalesViolation.expected .negated .negated .undetermined = .undetermined ∧
      art11PrizeSalesViolation.expected .undetermined .established .negated = .established := by
  decide

/-- 第11条第4项：抽奖式的有奖销售，最高奖的金额超过五万元。 -/
@[legal_model] def art11PrizeCap :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 11 "1"
        "（四）抽奖式的有奖销售，最高奖的金额超过五万元。"
     methods := [.literal]
     conclusion := "经营者进行抽奖式有奖销售（`prizeSalesConducted`）的，最高奖的金额（`maxPrizeAmount`）超过五万元的，违反第11条第4项禁止成立；五万元以下的，不成立；金额未核定（none）且存在抽奖式有奖销售的，未定；未进行抽奖式有奖销售的，不成立。"
     scopeNote := "只核第11条第4项抽奖式有奖销售最高奖金额超过五万元的禁止。最高奖金额是否超过五万元按人民币金额判断，具体计算口径依照有关规定，不在本模型展开；非抽奖式的有奖销售不适用最高奖金额限制。`maxPrizeAmount` 为最高奖金额（元）；未核定的填 none。"
     externalFacts := [
       "经营者是否进行抽奖式有奖销售（`prizeSalesConducted`）",
       "最高奖的金额（`maxPrizeAmount`；未核定的填 none）"
     ] },
   fun prizeSalesConducted maxPrizeAmount =>
     prizeSalesConducted.and (match maxPrizeAmount with
       | none => .undetermined
       | some m => FactStatus.ofBool (50000 < m))⟩

-- `prizeSalesConducted`：经营者进行抽奖式有奖销售
-- `maxPrizeAmount`：最高奖的金额

theorem art11_prize_cap_spec_none (a : FactStatus) :
    art11PrizeCap.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art11_prize_cap_spec_some (a : FactStatus) (m : Nat) :
    art11PrizeCap.expected a (some m) = a.and (FactStatus.ofBool (50000 < m)) := by
  cases a <;> rfl

theorem art11_prize_cap_spec_some_true (a : FactStatus) (m : Nat) (h : 50000 < m) :
    art11PrizeCap.expected a (some m) = a := by
  rw [art11_prize_cap_spec_some]
  have hb : FactStatus.ofBool (50000 < m) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art11_prize_cap_spec_some_false (a : FactStatus) (m : Nat) (h : ¬ 50000 < m) :
    art11PrizeCap.expected a (some m) = .negated := by
  rw [art11_prize_cap_spec_some]
  have hb : FactStatus.ofBool (50000 < m) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art11_prize_cap_iff (a : FactStatus) (d : Option Nat) :
    art11PrizeCap.expected a d = .established ↔
      match d with
      | none => False
      | some m => 50000 < m ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some m =>
      by_cases h : 50000 < m
      · rw [art11_prize_cap_spec_some_true _ _ h]
        simp [h]
      · rw [art11_prize_cap_spec_some_false _ _ h]
        simp [h]

theorem art11_prize_cap_negated_iff (a : FactStatus) (d : Option Nat) :
    art11PrizeCap.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some m => ¬ 50000 < m ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some m =>
      by_cases h : 50000 < m
      · rw [art11_prize_cap_spec_some_true _ _ h]
        simp [h]
      · rw [art11_prize_cap_spec_some_false _ _ h]
        simp [h]

theorem art11_prize_cap_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art11PrizeCap.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some m => 50000 < m ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some m =>
      by_cases h : 50000 < m
      · rw [art11_prize_cap_spec_some_true _ _ h]
        simp [h]
      · rw [art11_prize_cap_spec_some_false _ _ h]
        simp [h]

theorem art11_prize_cap_boundaries :
    art11PrizeCap.expected .established (some 50001) = .established ∧
      art11PrizeCap.expected .undetermined (some 50001) = .undetermined ∧
      art11PrizeCap.expected .negated (some 50001) = .negated ∧
      art11PrizeCap.expected .established (some 50000) = .negated := by
  decide

theorem art11_prize_cap_unknown_boundaries :
    art11PrizeCap.expected .established none = .undetermined ∧
      art11PrizeCap.expected .undetermined none = .undetermined ∧
      art11PrizeCap.expected .negated none = .negated ∧
      art11PrizeCap.expected .established (some 50000) = .negated := by
  decide

/-- 第12条：经营者不得编造、传播或者指使他人编造、传播虚假信息或者误导性信息，损害其他经营者的商业信誉、商品声誉。 -/
@[legal_model] def art12CommercialDefamation :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 12 "1"
        "经营者不得编造、传播或者指使他人编造、传播虚假信息或者误导性信息，损害其他经营者的商业信誉、商品声誉。"
     methods := [.literal]
     conclusion := "经营者编造、传播或者指使他人编造、传播虚假信息或者误导性信息（`fabricatedOrSpreadFalseInfo` 确认）且损害其他经营者的商业信誉、商品声誉（`harmedBusinessReputation` 确认）的，违反第12条禁止成立；未实施相关行为或者未损害商业信誉、商品声誉的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第12条禁止经营者编造、传播或者指使他人编造、传播虚假信息或者误导性信息损害其他经营者商业信誉、商品声誉的规则。信息是否虚假或者误导、是否损害商业信誉或者商品声誉由适用者作为外部事实认定；与第九条虚假宣传的区分不在本模型展开。"
     externalFacts := [
       "经营者是否编造、传播或者指使他人编造、传播虚假信息或者误导性信息（`fabricatedOrSpreadFalseInfo`）",
       "是否损害其他经营者的商业信誉、商品声誉（`harmedBusinessReputation`）"
     ] },
   fun fabricatedOrSpreadFalseInfo harmedBusinessReputation =>
     fabricatedOrSpreadFalseInfo.and harmedBusinessReputation⟩

theorem art12_defamation_iff (a b : FactStatus) :
    art12CommercialDefamation.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art12_defamation_negated_iff (a b : FactStatus) :
    art12CommercialDefamation.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art12_defamation_undetermined_iff (a b : FactStatus) :
    art12CommercialDefamation.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art12_defamation_boundaries :
    art12CommercialDefamation.expected .established .established = .established ∧
      art12CommercialDefamation.expected .established .negated = .negated ∧
      art12CommercialDefamation.expected .negated .established = .negated ∧
      art12CommercialDefamation.expected .negated .negated = .negated := by
  decide

theorem art12_defamation_unknown_boundaries :
    art12CommercialDefamation.expected .undetermined .established = .undetermined ∧
      art12CommercialDefamation.expected .established .undetermined = .undetermined ∧
      art12CommercialDefamation.expected .undetermined .negated = .negated ∧
      art12CommercialDefamation.expected .negated .undetermined = .negated := by
  decide

/-- 第13条第2款：经营者不得利用数据和算法、技术、平台规则等，通过影响用户选择或者其他方式，实施妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行的行为。 -/
@[legal_model] def art13NetworkObstruction :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 13 "2"
        "经营者不得利用数据和算法、技术、平台规则等，通过影响用户选择或者其他方式，实施下列妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行的行为：（一）未经其他经营者同意，在其合法提供的网络产品或者服务中，插入链接、强制进行目标跳转；（二）误导、欺骗、强迫用户修改、关闭、卸载其他经营者合法提供的网络产品或者服务；（三）恶意对其他经营者合法提供的网络产品或者服务实施不兼容；（四）其他妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行的行为。"
     methods := [.literal]
     conclusion := "经营者利用数据和算法、技术、平台规则等，通过影响用户选择或者其他方式（`usedDataAlgorithmTechOrPlatformRules` 确认）实施妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行的行为（`obstructedOthersNetworkProductOrService` 确认）的，违反第13条第2款禁止成立；未实施相关利用行为或者未妨碍、破坏其他经营者网络产品或者服务正常运行的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第13条第2款禁止利用数据和算法、技术、平台规则等通过影响用户选择或者其他方式妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行的规则，模型将插入链接强制跳转、误导欺骗强迫用户修改关闭卸载、恶意不兼容以及其他妨碍破坏行为合并为妨碍破坏要件判断。第13条第1款利用网络从事生产经营活动应当遵守本法各项规定、第13条第3款以欺诈胁迫避开或者破坏技术管理措施等不正当方式获取、使用其他经营者合法持有数据、第13条第4款滥用平台规则实施虚假交易、虚假评价或者恶意退货等行为另设模型或者不在本模型展开。"
     externalFacts := [
       "经营者是否利用数据和算法、技术、平台规则等，通过影响用户选择或者其他方式实施相关行为（`usedDataAlgorithmTechOrPlatformRules`）",
       "是否妨碍、破坏其他经营者合法提供的网络产品或者服务正常运行（`obstructedOthersNetworkProductOrService`）"
     ] },
   fun usedDataAlgorithmTechOrPlatformRules obstructedOthersNetworkProductOrService =>
     usedDataAlgorithmTechOrPlatformRules.and obstructedOthersNetworkProductOrService⟩

theorem art13_obstruction_iff (a b : FactStatus) :
    art13NetworkObstruction.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art13_obstruction_negated_iff (a b : FactStatus) :
    art13NetworkObstruction.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art13_obstruction_undetermined_iff (a b : FactStatus) :
    art13NetworkObstruction.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art13_obstruction_boundaries :
    art13NetworkObstruction.expected .established .established = .established ∧
      art13NetworkObstruction.expected .established .negated = .negated ∧
      art13NetworkObstruction.expected .negated .established = .negated ∧
      art13NetworkObstruction.expected .negated .negated = .negated := by
  decide

theorem art13_obstruction_unknown_boundaries :
    art13NetworkObstruction.expected .undetermined .established = .undetermined ∧
      art13NetworkObstruction.expected .established .undetermined = .undetermined ∧
      art13NetworkObstruction.expected .undetermined .negated = .negated ∧
      art13NetworkObstruction.expected .negated .undetermined = .negated := by
  decide

/-- 第13条第3款：经营者不得以欺诈、胁迫、避开或者破坏技术管理措施等不正当方式，获取、使用其他经营者合法持有的数据，损害其他经营者的合法权益，扰乱市场竞争秩序。 -/
@[legal_model] def art13DataMisappropriation :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 13 "3"
        "经营者不得以欺诈、胁迫、避开或者破坏技术管理措施等不正当方式，获取、使用其他经营者合法持有的数据，损害其他经营者的合法权益，扰乱市场竞争秩序。"
     methods := [.literal]
     conclusion := "经营者以欺诈、胁迫、避开或者破坏技术管理措施等不正当方式获取、使用其他经营者合法持有的数据（`obtainedOrUsedOthersDataByImproperMeans` 确认）且损害其他经营者合法权益（`damagedOthersLawfulRights` 确认）的，违反第13条第3款禁止成立；未实施不正当获取使用数据行为或者未损害其他经营者合法权益的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第13条第3款禁止以不正当方式获取、使用其他经营者合法持有的数据损害其他经营者合法权益的规则；“扰乱市场竞争秩序”作为该行为的背景后果未在本模型另设独立要件。数据是否属于其他经营者合法持有、获取使用方式是否属于欺诈、胁迫、避开或者破坏技术管理措施等不正当方式由适用者作为外部事实认定。"
     externalFacts := [
       "经营者是否以欺诈、胁迫、避开或者破坏技术管理措施等不正当方式获取、使用其他经营者合法持有的数据（`obtainedOrUsedOthersDataByImproperMeans`）",
       "是否损害其他经营者的合法权益（`damagedOthersLawfulRights`）"
     ] },
   fun obtainedOrUsedOthersDataByImproperMeans damagedOthersLawfulRights =>
     obtainedOrUsedOthersDataByImproperMeans.and damagedOthersLawfulRights⟩

theorem art13_data_iff (a b : FactStatus) :
    art13DataMisappropriation.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art13_data_negated_iff (a b : FactStatus) :
    art13DataMisappropriation.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art13_data_undetermined_iff (a b : FactStatus) :
    art13DataMisappropriation.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art13_data_boundaries :
    art13DataMisappropriation.expected .established .established = .established ∧
      art13DataMisappropriation.expected .established .negated = .negated ∧
      art13DataMisappropriation.expected .negated .established = .negated ∧
      art13DataMisappropriation.expected .negated .negated = .negated := by
  decide

theorem art13_data_unknown_boundaries :
    art13DataMisappropriation.expected .undetermined .established = .undetermined ∧
      art13DataMisappropriation.expected .established .undetermined = .undetermined ∧
      art13DataMisappropriation.expected .undetermined .negated = .negated ∧
      art13DataMisappropriation.expected .negated .undetermined = .negated := by
  decide

/-- 第14条：平台经营者不得强制或者变相强制平台内经营者按照其定价规则，以低于成本的价格销售商品，扰乱市场竞争秩序。 -/
@[legal_model] def art14PlatformBelowCost :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 14 "1"
        "平台经营者不得强制或者变相强制平台内经营者按照其定价规则，以低于成本的价格销售商品，扰乱市场竞争秩序。"
     methods := [.literal]
     conclusion := "平台经营者强制或者变相强制平台内经营者按照其定价规则以低于成本的价格销售商品（`forcedBelowCostSale` 确认）且扰乱市场竞争秩序（`disruptedCompetitiveOrder` 确认）的，违反第14条禁止成立；不存在强制低价销售或者未扰乱竞争秩序的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第14条禁止平台经营者强制或者变相强制平台内经营者以低于成本的价格销售商品扰乱市场竞争秩序的规则。平台内经营者是否自愿降价、是否低于成本、是否属于变相强制由适用者作为外部事实认定。"
     externalFacts := [
       "平台经营者是否强制或者变相强制平台内经营者按照其定价规则以低于成本的价格销售商品（`forcedBelowCostSale`）",
       "是否扰乱市场竞争秩序（`disruptedCompetitiveOrder`）"
     ] },
   fun forcedBelowCostSale disruptedCompetitiveOrder =>
     forcedBelowCostSale.and disruptedCompetitiveOrder⟩

theorem art14_platform_below_cost_iff (a b : FactStatus) :
    art14PlatformBelowCost.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art14_platform_below_cost_negated_iff (a b : FactStatus) :
    art14PlatformBelowCost.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art14_platform_below_cost_undetermined_iff (a b : FactStatus) :
    art14PlatformBelowCost.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art14_platform_below_cost_boundaries :
    art14PlatformBelowCost.expected .established .established = .established ∧
      art14PlatformBelowCost.expected .established .negated = .negated ∧
      art14PlatformBelowCost.expected .negated .established = .negated ∧
      art14PlatformBelowCost.expected .negated .negated = .negated := by
  decide

theorem art14_platform_below_cost_unknown_boundaries :
    art14PlatformBelowCost.expected .undetermined .established = .undetermined ∧
      art14PlatformBelowCost.expected .established .undetermined = .undetermined ∧
      art14PlatformBelowCost.expected .undetermined .negated = .negated ∧
      art14PlatformBelowCost.expected .negated .undetermined = .negated := by
  decide

/-- 第16条第2款：监督检查部门采取调查措施，应当向监督检查部门主要负责人书面报告，并经批准。 -/
@[legal_model] structure Art16InvestigationApprovalOutcome where
  /-- 监督检查部门采取调查措施时，向主要负责人书面报告并经批准的义务成立 -/
  dutyApplies : FactStatus
  /-- 未向主要负责人书面报告或者未经批准 -/
  violated : FactStatus

@[legal_model] def art16InvestigationApprovalDuty :
    LegalModel (FactStatus → FactStatus → FactStatus → Art16InvestigationApprovalOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_016", "2025-10-15"⟩ 16 "2"
        "采取前款规定的措施，应当向监督检查部门主要负责人书面报告，并经批准。采取前款第四项、第五项规定的措施，应当向设区的市级以上人民政府监督检查部门主要负责人书面报告，并经批准。"
     methods := [.literal]
     conclusion := "监督检查部门调查涉嫌不正当竞争行为采取第16条第1款规定的措施（`measureTaken`）时，向监督检查部门主要负责人书面报告（`writtenReportToHead`）并经批准（`approved`）的义务（`dutyApplies`）成立；义务成立而两项中任一项未履行的，违反（`violated`）成立；义务成立而两项均未明确否定且至少一项未定的，未定；未采取调查措施的，本模型不设该义务。"
     scopeNote := "只核第16条第2款监督检查部门采取第16条第1款规定的调查措施应当向主要负责人书面报告并经批准的一般要求。采取查封、扣押财物或者查询银行账户等第16条第1款第四项、第五项措施应当向设区的市级以上人民政府监督检查部门主要负责人书面报告并经批准以及遵守行政强制法等规定和查处结果公开，不在本模型展开。是否采取调查措施、是否书面报告并经批准作为外部事实提供。"
     externalFacts := [
       "监督检查部门是否采取第16条第1款规定的调查措施（`measureTaken`）",
       "是否向监督检查部门主要负责人书面报告（`writtenReportToHead`）",
       "是否经批准（`approved`）"
     ] },
   fun measureTaken writtenReportToHead approved =>
     let duty := measureTaken
     { dutyApplies := duty
       violated := duty.and (writtenReportToHead.and approved).not }⟩

-- `measureTaken`：监督检查部门采取第16条第1款规定的调查措施
-- `writtenReportToHead`：向监督检查部门主要负责人书面报告
-- `approved`：经批准

theorem art16_approval_duty_iff (a b c : FactStatus) :
    (art16InvestigationApprovalDuty.expected a b c).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art16_approval_duty_negated_iff (a b c : FactStatus) :
    (art16InvestigationApprovalDuty.expected a b c).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art16_approval_duty_undetermined_iff (a b c : FactStatus) :
    (art16InvestigationApprovalDuty.expected a b c).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> cases c <;> decide

theorem art16_approval_violation_iff (a b c : FactStatus) :
    (art16InvestigationApprovalDuty.expected a b c).violated = .established ↔
      a = .established ∧ (b = .negated ∨ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art16_approval_violation_negated_iff (a b c : FactStatus) :
    (art16InvestigationApprovalDuty.expected a b c).violated = .negated ↔
      a = .negated ∨ (b = .established ∧ c = .established) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art16_approval_violation_undetermined_iff (a b c : FactStatus) :
    (art16InvestigationApprovalDuty.expected a b c).violated = .undetermined ↔
      (a = .undetermined ∧ ¬ (b = .established ∧ c = .established)) ∨
        (a ≠ .negated ∧ ((b = .undetermined ∧ c ≠ .negated) ∨ (b ≠ .negated ∧ c = .undetermined))) := by
  cases a <;> cases b <;> cases c <;> decide

end CnLaw.Semantics.CivilCommercial.IntellectualProperty.UnfairCompetitionConduct
