import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国反垄断法》：横向与纵向垄断协议、组织帮助垄断协议、行业协会组织垄断、滥用市场支配地位、经营者集中初步审查与进一步审查期限

2022 年 6 月 24 日修订，2022 年 8 月 1 日施行。全国库经济法 `cn_05_041`。

第 17 条禁止具有竞争关系的经营者达成固定或者变更商品价格、限制商品生产数量或者销售数量、分割销售市场或者原材料采购市场、限制购买新技术新设备或者限制开发新技术新产品、联合抵制交易等垄断协议；
第 18 条禁止经营者与交易相对人达成固定向第三人转售商品价格或者限定向第三人转售商品最低价格的垄断协议，经营者能够证明其不具有排除、限制竞争效果的除外；
第 19 条经营者不得组织其他经营者达成垄断协议或者为其他经营者达成垄断协议提供实质性帮助；
第 21 条行业协会不得组织本行业的经营者从事本章禁止的垄断行为；
第 22 条禁止具有市场支配地位的经营者从事以不公平的高价销售商品或者以不公平的低价购买商品、没有正当理由以低于成本的价格销售商品、没有正当理由拒绝与交易相对人进行交易、没有正当理由限定交易相对人只能与其或者其指定的经营者进行交易等滥用市场支配地位的行为；
第 30 条国务院反垄断执法机构应当自收到经营者提交的符合本法第二十八条规定的文件、资料之日起三十日内对申报的经营者集中进行初步审查并作出是否实施进一步审查的决定；
第 31 条国务院反垄断执法机构决定实施进一步审查的，应当自决定之日起九十日内审查完毕，经书面通知经营者可以延长但最长不得超过六十日。
-/

namespace CnLaw.Semantics.Economic.MarketRegulation.MonopolyAgreementsAndConcentrationReview
open CnLaw CnLaw.Organization

/-- 第17条第1款：禁止具有竞争关系的经营者达成 5 类横向垄断协议之一。 -/
@[legal_model] def art17HorizontalMonopolyAgreement :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_041", "2022-08-01"⟩ 17 "1"
        "禁止具有竞争关系的经营者达成下列垄断协议：（一）固定或者变更商品价格；（二）限制商品的生产数量或者销售数量；（三）分割销售市场或者原材料采购市场；（四）限制购买新技术、新设备或者限制开发新技术、新产品；（五）联合抵制交易。"
     methods := [.literal]
     conclusion := "具有竞争关系的经营者达成第17条第1款第（一）项至第（五）项所列固定或者变更商品价格（`fixedPrice`）、限制商品生产数量或者销售数量（`restrictedOutput`）、分割销售市场或者原材料采购市场（`dividedMarket`）、限制购买新技术新设备或者限制开发新技术新产品（`restrictedTech`）、联合抵制交易（`boycottedTrade`）之一的，违反第17条第1款禁止成立；均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第17条第1款第（一）项至第（五）项所列横向垄断协议禁止。第17条第2款经营者达成垄断协议的定义、第17条第1款第（六）项国务院反垄断执法机构认定的其他垄断协议以及第18条纵向垄断协议、第19条组织帮助、第21条行业协会、第22条滥用市场支配地位另设模型。是否达成相关协议由适用者作为外部事实认定。"
     externalFacts := [
       "是否达成固定或者变更商品价格的协议（`fixedPrice`）",
       "是否达成限制商品的生产数量或者销售数量的协议（`restrictedOutput`）",
       "是否达成分割销售市场或者原材料采购市场的协议（`dividedMarket`）",
       "是否达成限制购买新技术、新设备或者限制开发新技术、新产品的协议（`restrictedTech`）",
       "是否达成联合抵制交易的协议（`boycottedTrade`）"
     ] },
   fun fixedPrice restrictedOutput dividedMarket restrictedTech boycottedTrade =>
     fixedPrice.or (restrictedOutput.or (dividedMarket.or (restrictedTech.or boycottedTrade)))⟩

theorem art17_horizontal_agreement_iff (a b c d e : FactStatus) :
    art17HorizontalMonopolyAgreement.expected a b c d e = .established ↔
      a = .established ∨ b = .established ∨ c = .established ∨ d = .established ∨ e = .established := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

theorem art17_horizontal_agreement_negated_iff (a b c d e : FactStatus) :
    art17HorizontalMonopolyAgreement.expected a b c d e = .negated ↔
      a = .negated ∧ b = .negated ∧ c = .negated ∧ d = .negated ∧ e = .negated := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

theorem art17_horizontal_agreement_undetermined_iff (a b c d e : FactStatus) :
    art17HorizontalMonopolyAgreement.expected a b c d e = .undetermined ↔
      ¬ (a = .established ∨ b = .established ∨ c = .established ∨ d = .established ∨ e = .established) ∧
        ¬ (a = .negated ∧ b = .negated ∧ c = .negated ∧ d = .negated ∧ e = .negated) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

theorem art17_horizontal_agreement_boundaries :
    art17HorizontalMonopolyAgreement.expected .established .negated .negated .negated .negated = .established ∧
      art17HorizontalMonopolyAgreement.expected .negated .negated .negated .negated .established = .established ∧
      art17HorizontalMonopolyAgreement.expected .negated .negated .negated .negated .negated = .negated ∧
      art17HorizontalMonopolyAgreement.expected .established .established .negated .negated .negated = .established := by
  decide

theorem art17_horizontal_agreement_unknown_boundaries :
    art17HorizontalMonopolyAgreement.expected .undetermined .negated .negated .negated .negated = .undetermined ∧
      art17HorizontalMonopolyAgreement.expected .negated .undetermined .negated .negated .negated = .undetermined ∧
      art17HorizontalMonopolyAgreement.expected .established .undetermined .negated .negated .negated = .established ∧
      art17HorizontalMonopolyAgreement.expected .negated .negated .negated .negated .negated = .negated := by
  decide

/-- 第18条：禁止固定向第三人转售商品价格或者限定向第三人转售商品最低价格的纵向垄断协议，经营者能够证明其不具有排除、限制竞争效果的不予禁止。 -/
@[legal_model] def art18ResalePriceMaintenance :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_041", "2022-08-01"⟩ 18 "1"
        "禁止经营者与交易相对人达成下列垄断协议：（一）固定向第三人转售商品的价格；（二）限定向第三人转售商品的最低价。对前款第一项和第二项规定的协议，经营者能够证明其不具有排除、限制竞争效果的，不予禁止。"
     methods := [.literal]
     conclusion := "经营者与交易相对人达成固定向第三人转售商品价格（`fixedResalePrice`）或者限定向第三人转售商品最低价格（`minimumResalePrice`）的协议，且未能证明其不具有排除、限制竞争效果（`provedNoAnticompetitiveEffect` 明确否定）的，违反第18条禁止成立；未达成该类协议或者已证明不具有排除、限制竞争效果的，禁止否定；证明情况待核而达成协议已确认的，未定。"
     scopeNote := "只核第18条第1款第（一）项、第（二）项所列纵向垄断协议禁止与第2款经营者证明不具有排除、限制竞争效果不予禁止的例外。第18条第1款第（三）项国务院反垄断执法机构认定的其他垄断协议、第3款市场份额低于标准不予禁止另作外部事实处理而不在本模型展开。"
     externalFacts := [
       "是否达成固定向第三人转售商品价格的协议（`fixedResalePrice`）",
       "是否达成限定向第三人转售商品最低价格的协议（`minimumResalePrice`）",
       "经营者是否已证明协议不具有排除、限制竞争效果（`provedNoAnticompetitiveEffect`）"
     ] },
   fun fixedResalePrice minimumResalePrice provedNoAnticompetitiveEffect =>
     (fixedResalePrice.or minimumResalePrice).and provedNoAnticompetitiveEffect.not⟩

theorem art18_resale_price_iff (a b c : FactStatus) :
    art18ResalePriceMaintenance.expected a b c = .established ↔
      (a = .established ∨ b = .established) ∧ c = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art18_resale_price_negated_iff (a b c : FactStatus) :
    art18ResalePriceMaintenance.expected a b c = .negated ↔
      (a = .negated ∧ b = .negated) ∨ c = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art18_resale_price_undetermined_iff (a b c : FactStatus) :
    art18ResalePriceMaintenance.expected a b c = .undetermined ↔
      ¬ ((a = .established ∨ b = .established) ∧ c = .negated) ∧
        ¬ ((a = .negated ∧ b = .negated) ∨ c = .established) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art18_resale_price_boundaries :
    art18ResalePriceMaintenance.expected .established .negated .negated = .established ∧
      art18ResalePriceMaintenance.expected .negated .established .negated = .established ∧
      art18ResalePriceMaintenance.expected .established .negated .established = .negated ∧
      art18ResalePriceMaintenance.expected .negated .negated .negated = .negated := by
  decide

theorem art18_resale_price_unknown_boundaries :
    art18ResalePriceMaintenance.expected .established .negated .undetermined = .undetermined ∧
      art18ResalePriceMaintenance.expected .negated .negated .undetermined = .negated ∧
      art18ResalePriceMaintenance.expected .negated .undetermined .negated = .undetermined ∧
      art18ResalePriceMaintenance.expected .negated .negated .established = .negated := by
  decide

/-- 第19条：经营者不得组织其他经营者达成垄断协议或者为其他经营者达成垄断协议提供实质性帮助。 -/
@[legal_model] def art19OrganizingOrSubstantialHelp :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_041", "2022-08-01"⟩ 19 "1"
        "经营者不得组织其他经营者达成垄断协议或者为其他经营者达成垄断协议提供实质性帮助。"
     methods := [.literal]
     conclusion := "经营者组织其他经营者达成垄断协议（`organizedAgreement`）或者为其他经营者达成垄断协议提供实质性帮助（`providedSubstantialHelp`）的，违反第19条禁止成立；两者均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第19条经营者不得组织其他经营者达成垄断协议或者为其提供实质性帮助的禁止。组织行为与实质性帮助的认定标准由适用者作为外部事实认定。"
     externalFacts := [
       "是否组织其他经营者达成垄断协议（`organizedAgreement`）",
       "是否为其他经营者达成垄断协议提供实质性帮助（`providedSubstantialHelp`）"
     ] },
   fun organizedAgreement providedSubstantialHelp =>
     organizedAgreement.or providedSubstantialHelp⟩

theorem art19_organizing_help_iff (a b : FactStatus) :
    art19OrganizingOrSubstantialHelp.expected a b = .established ↔
      a = .established ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art19_organizing_help_negated_iff (a b : FactStatus) :
    art19OrganizingOrSubstantialHelp.expected a b = .negated ↔
      a = .negated ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art19_organizing_help_undetermined_iff (a b : FactStatus) :
    art19OrganizingOrSubstantialHelp.expected a b = .undetermined ↔
      ¬ (a = .established ∨ b = .established) ∧ ¬ (a = .negated ∧ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art19_organizing_help_boundaries :
    art19OrganizingOrSubstantialHelp.expected .established .negated = .established ∧
      art19OrganizingOrSubstantialHelp.expected .negated .established = .established ∧
      art19OrganizingOrSubstantialHelp.expected .negated .negated = .negated ∧
      art19OrganizingOrSubstantialHelp.expected .established .established = .established := by
  decide

theorem art19_organizing_help_unknown_boundaries :
    art19OrganizingOrSubstantialHelp.expected .undetermined .negated = .undetermined ∧
      art19OrganizingOrSubstantialHelp.expected .negated .undetermined = .undetermined ∧
      art19OrganizingOrSubstantialHelp.expected .established .undetermined = .established ∧
      art19OrganizingOrSubstantialHelp.expected .negated .negated = .negated := by
  decide

/-- 第21条：行业协会不得组织本行业的经营者从事本章禁止的垄断行为。 -/
@[legal_model] def art21TradeAssociationMonopoly :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_041", "2022-08-01"⟩ 21 "1"
        "行业协会不得组织本行业的经营者从事本章禁止的垄断行为。"
     methods := [.literal]
     conclusion := "行业协会组织本行业的经营者从事本章禁止的垄断行为（`organizedMemberMonopoly`）或者协助本行业的经营者从事本章禁止的垄断行为（`assistedMemberMonopoly`）的，违反第21条禁止成立；均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第21条行业协会不得组织本行业经营者从事本章禁止的垄断行为的禁止。行业协会是否组织或者协助、成员行为是否属于本章禁止的垄断行为由适用者作为外部事实认定；行业协会自身作为经营者的行为不在本模型展开。"
     externalFacts := [
       "行业协会是否组织本行业的经营者从事本章禁止的垄断行为（`organizedMemberMonopoly`）",
       "行业协会是否协助本行业的经营者从事本章禁止的垄断行为（`assistedMemberMonopoly`）"
     ] },
   fun organizedMemberMonopoly assistedMemberMonopoly =>
     organizedMemberMonopoly.or assistedMemberMonopoly⟩

theorem art21_trade_association_iff (a b : FactStatus) :
    art21TradeAssociationMonopoly.expected a b = .established ↔
      a = .established ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art21_trade_association_negated_iff (a b : FactStatus) :
    art21TradeAssociationMonopoly.expected a b = .negated ↔
      a = .negated ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art21_trade_association_undetermined_iff (a b : FactStatus) :
    art21TradeAssociationMonopoly.expected a b = .undetermined ↔
      ¬ (a = .established ∨ b = .established) ∧ ¬ (a = .negated ∧ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art21_trade_association_boundaries :
    art21TradeAssociationMonopoly.expected .established .negated = .established ∧
      art21TradeAssociationMonopoly.expected .negated .established = .established ∧
      art21TradeAssociationMonopoly.expected .negated .negated = .negated ∧
      art21TradeAssociationMonopoly.expected .established .established = .established := by
  decide

theorem art21_trade_association_unknown_boundaries :
    art21TradeAssociationMonopoly.expected .undetermined .negated = .undetermined ∧
      art21TradeAssociationMonopoly.expected .negated .undetermined = .undetermined ∧
      art21TradeAssociationMonopoly.expected .established .undetermined = .established ∧
      art21TradeAssociationMonopoly.expected .negated .negated = .negated := by
  decide

/-- 第22条第1款：禁止具有市场支配地位的经营者从事 4 类代表性滥用市场支配地位行为之一。 -/
@[legal_model] def art22AbuseOfDominance :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_041", "2022-08-01"⟩ 22 "1"
        "禁止具有市场支配地位的经营者从事下列滥用市场支配地位的行为：（一）以不公平的高价销售商品或者以不公平的低价购买商品；（二）没有正当理由，以低于成本的价格销售商品；（三）没有正当理由，拒绝与交易相对人进行交易；（四）没有正当理由，限定交易相对人只能与其进行交易或者只能与其指定的经营者进行交易。"
     methods := [.literal]
     conclusion := "具有市场支配地位（`dominantMarketPosition`）的经营者从事以不公平的高价销售商品或者以不公平的低价购买商品（`unfairHighPrice`）、没有正当理由以低于成本的价格销售商品（`belowCostSale`）、没有正当理由拒绝与交易相对人进行交易（`refusalToDeal`）、没有正当理由限定交易相对人只能与其或者其指定的经营者进行交易（`exclusiveDealing`）之一的，违反第22条第1款禁止成立；不具有市场支配地位或者未从事所列行为的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第22条第1款第（一）项至第（四）项所列滥用市场支配地位行为禁止。第22条第1款第（五）项搭售或者附加其他不合理交易条件、第（六）项差别待遇、第（七）项国务院反垄断执法机构认定的其他滥用市场支配地位行为、第2款利用数据和算法技术以及平台规则从事滥用行为、第3款市场支配地位定义另不在本模型展开。是否具有市场支配地位、是否具有正当理由由适用者作为外部事实认定。"
     externalFacts := [
       "经营者是否具有市场支配地位（`dominantMarketPosition`）",
       "是否以不公平的高价销售商品或者以不公平的低价购买商品（`unfairHighPrice`）",
       "是否没有正当理由以低于成本的价格销售商品（`belowCostSale`）",
       "是否没有正当理由拒绝与交易相对人进行交易（`refusalToDeal`）",
       "是否没有正当理由限定交易相对人只能与其或者其指定的经营者进行交易（`exclusiveDealing`）"
     ] },
   fun dominantMarketPosition unfairHighPrice belowCostSale refusalToDeal exclusiveDealing =>
     dominantMarketPosition.and (unfairHighPrice.or (belowCostSale.or (refusalToDeal.or exclusiveDealing)))⟩

theorem art22_abuse_of_dominance_iff (a b c d e : FactStatus) :
    art22AbuseOfDominance.expected a b c d e = .established ↔
      a = .established ∧
        (b = .established ∨ c = .established ∨ d = .established ∨ e = .established) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

theorem art22_abuse_of_dominance_negated_iff (a b c d e : FactStatus) :
    art22AbuseOfDominance.expected a b c d e = .negated ↔
      a = .negated ∨ (b = .negated ∧ c = .negated ∧ d = .negated ∧ e = .negated) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

theorem art22_abuse_of_dominance_undetermined_iff (a b c d e : FactStatus) :
    art22AbuseOfDominance.expected a b c d e = .undetermined ↔
      ¬ (a = .established ∧
        (b = .established ∨ c = .established ∨ d = .established ∨ e = .established)) ∧
        ¬ (a = .negated ∨ (b = .negated ∧ c = .negated ∧ d = .negated ∧ e = .negated)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide

theorem art22_abuse_of_dominance_boundaries :
    art22AbuseOfDominance.expected .established .established .negated .negated .negated = .established ∧
      art22AbuseOfDominance.expected .established .negated .negated .negated .established = .established ∧
      art22AbuseOfDominance.expected .negated .established .negated .negated .negated = .negated ∧
      art22AbuseOfDominance.expected .established .negated .negated .negated .negated = .negated := by
  decide

theorem art22_abuse_of_dominance_unknown_boundaries :
    art22AbuseOfDominance.expected .established .undetermined .negated .negated .negated = .undetermined ∧
      art22AbuseOfDominance.expected .undetermined .established .negated .negated .negated = .undetermined ∧
      art22AbuseOfDominance.expected .negated .undetermined .negated .negated .negated = .negated ∧
      art22AbuseOfDominance.expected .established .negated .negated .negated .undetermined = .undetermined := by
  decide

/-- 第30条：国务院反垄断执法机构应当自收到符合规定的文件、资料之日起三十日内对申报的经营者集中进行初步审查，作出是否实施进一步审查的决定并书面通知经营者。 -/
@[legal_model] def art30InitialReviewDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_041", "2022-08-01"⟩ 30 "1"
        "国务院反垄断执法机构应当自收到经营者提交的符合本法第二十八条规定的文件、资料之日起三十日内，对申报的经营者集中进行初步审查，作出是否实施进一步审查的决定，并书面通知经营者。国务院反垄断执法机构作出决定前，经营者不得实施集中。国务院反垄断执法机构作出不实施进一步审查的决定或者逾期未作出决定的，经营者可以实施集中。"
     methods := [.literal]
     conclusion := "国务院反垄断执法机构收到经营者提交的符合规定的文件、资料（`notificationReceived`）后，自收到之日起的日数（`daysToInitialDecision`）超过三十日仍未作出是否实施进一步审查的决定的，违反第30条第1款三十日内初步审查并作出决定的期限义务成立；三十日以内作出决定的不成立；日数未核定（none）且已收到申报的，未定；未收到符合规定申报的，不成立。"
     scopeNote := "只核第30条第1款国务院反垄断执法机构自收到经营者提交的符合本法第二十八条规定的文件、资料之日起三十日内对申报的经营者集中进行初步审查、作出是否实施进一步审查的决定并书面通知经营者的期限义务。文件资料是否符合第28条规定、第30条第2款逾期未作出决定经营者可以实施集中、第29条与第31条进一步审查及其延长期限另设模型或者不在本模型展开。`daysToInitialDecision` 为自收到文件、资料之日起至作出决定之日止的日历日数；未核定的填 none。"
     externalFacts := [
       "国务院反垄断执法机构是否收到经营者提交的符合规定的文件、资料（`notificationReceived`）",
       "自收到文件、资料之日起至作出是否实施进一步审查决定之日止的日数（`daysToInitialDecision`；未核定的填 none）"
     ] },
   fun notificationReceived daysToInitialDecision =>
     notificationReceived.and (match daysToInitialDecision with
       | none => .undetermined
       | some n => FactStatus.ofBool (30 < n))⟩

theorem art30_initial_review_spec_none (a : FactStatus) :
    art30InitialReviewDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art30_initial_review_spec_some (a : FactStatus) (n : Nat) :
    art30InitialReviewDeadline.expected a (some n) = a.and (FactStatus.ofBool (30 < n)) := by
  cases a <;> rfl

theorem art30_initial_review_spec_some_true (a : FactStatus) (n : Nat) (h : 30 < n) :
    art30InitialReviewDeadline.expected a (some n) = a := by
  rw [art30_initial_review_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art30_initial_review_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 30 < n) :
    art30InitialReviewDeadline.expected a (some n) = .negated := by
  rw [art30_initial_review_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art30_initial_review_iff (a : FactStatus) (d : Option Nat) :
    art30InitialReviewDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => 30 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art30_initial_review_spec_some_true _ _ h]
        simp [h]
      · rw [art30_initial_review_spec_some_false _ _ h]
        simp [h]

theorem art30_initial_review_negated_iff (a : FactStatus) (d : Option Nat) :
    art30InitialReviewDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 30 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art30_initial_review_spec_some_true _ _ h]
        simp [h]
      · rw [art30_initial_review_spec_some_false _ _ h]
        simp [h]

theorem art30_initial_review_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art30InitialReviewDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 30 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art30_initial_review_spec_some_true _ _ h]
        simp [h]
      · rw [art30_initial_review_spec_some_false _ _ h]
        simp [h]

theorem art30_initial_review_boundaries :
    art30InitialReviewDeadline.expected .established (some 31) = .established ∧
      art30InitialReviewDeadline.expected .undetermined (some 31) = .undetermined ∧
      art30InitialReviewDeadline.expected .negated (some 31) = .negated ∧
      art30InitialReviewDeadline.expected .established (some 30) = .negated := by
  decide

theorem art30_initial_review_unknown_boundaries :
    art30InitialReviewDeadline.expected .established none = .undetermined ∧
      art30InitialReviewDeadline.expected .undetermined none = .undetermined ∧
      art30InitialReviewDeadline.expected .negated none = .negated ∧
      art30InitialReviewDeadline.expected .established (some 30) = .negated := by
  decide

/-- 第31条：国务院反垄断执法机构决定实施进一步审查的，应当自决定之日起九十日内审查完毕，经书面通知经营者可以延长但最长不得超过六十日（合计最长一百五十日）。 -/
@[legal_model] def art31FurtherReviewDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_041", "2022-08-01"⟩ 31 "1"
        "国务院反垄断执法机构决定实施进一步审查的，应当自决定之日起九十日内审查完毕，作出是否禁止经营者集中的决定，并书面通知经营者。作出禁止经营者集中的决定，应当说明理由。审查期间，经营者不得实施集中。有下列情形之一的，国务院反垄断执法机构经书面通知经营者，可以延长前款规定的审查期限，但最长不得超过六十日：（一）经营者同意延长审查期限的；（二）经营者提交的文件、资料不准确，需要进一步核实的；（三）经营者申报后有关情况发生重大变化的。国务院反垄断执法机构逾期未作出决定的，经营者可以实施集中。"
     methods := [.literal]
     conclusion := "国务院反垄断执法机构决定实施进一步审查（`furtherReviewDecided`）后，自决定实施进一步审查之日起的日数（`daysToFinalDecision`）超过一百五十日（九十日法定审查期限加上最长六十日延长期限）仍未作出是否禁止经营者集中的决定的，违反第31条审查期限义务成立；一百五十日以内作出决定的不成立；日数未核定（none）且已决定实施进一步审查的，未定；未决定实施进一步审查的，不成立。"
     scopeNote := "只核第31条第1款与第2款国务院反垄断执法机构实施进一步审查应当自决定之日起九十日内审查完毕、经书面通知经营者可以延长但最长不得超过六十日的期限义务，以最长一百五十日作为期限上限。是否属于第31条第2款第（一）项至第（三）项可以延长情形、是否经书面通知经营者延长、第31条第3款逾期未作出决定经营者可以实施集中以及第32条在审查过程中撤销申报另不在本模型展开。`daysToFinalDecision` 为自决定实施进一步审查之日起至作出是否禁止集中决定之日止的日历日数；未核定的填 none。"
     externalFacts := [
       "国务院反垄断执法机构是否决定实施进一步审查（`furtherReviewDecided`）",
       "自决定实施进一步审查之日起至作出是否禁止经营者集中决定之日止的日数（`daysToFinalDecision`；未核定的填 none）"
     ] },
   fun furtherReviewDecided daysToFinalDecision =>
     furtherReviewDecided.and (match daysToFinalDecision with
       | none => .undetermined
       | some n => FactStatus.ofBool (150 < n))⟩

theorem art31_further_review_spec_none (a : FactStatus) :
    art31FurtherReviewDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art31_further_review_spec_some (a : FactStatus) (n : Nat) :
    art31FurtherReviewDeadline.expected a (some n) = a.and (FactStatus.ofBool (150 < n)) := by
  cases a <;> rfl

theorem art31_further_review_spec_some_true (a : FactStatus) (n : Nat) (h : 150 < n) :
    art31FurtherReviewDeadline.expected a (some n) = a := by
  rw [art31_further_review_spec_some]
  have hb : FactStatus.ofBool (150 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art31_further_review_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 150 < n) :
    art31FurtherReviewDeadline.expected a (some n) = .negated := by
  rw [art31_further_review_spec_some]
  have hb : FactStatus.ofBool (150 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art31_further_review_iff (a : FactStatus) (d : Option Nat) :
    art31FurtherReviewDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => 150 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 150 < n
      · rw [art31_further_review_spec_some_true _ _ h]
        simp [h]
      · rw [art31_further_review_spec_some_false _ _ h]
        simp [h]

theorem art31_further_review_negated_iff (a : FactStatus) (d : Option Nat) :
    art31FurtherReviewDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 150 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 150 < n
      · rw [art31_further_review_spec_some_true _ _ h]
        simp [h]
      · rw [art31_further_review_spec_some_false _ _ h]
        simp [h]

theorem art31_further_review_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art31FurtherReviewDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 150 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 150 < n
      · rw [art31_further_review_spec_some_true _ _ h]
        simp [h]
      · rw [art31_further_review_spec_some_false _ _ h]
        simp [h]

theorem art31_further_review_boundaries :
    art31FurtherReviewDeadline.expected .established (some 151) = .established ∧
      art31FurtherReviewDeadline.expected .undetermined (some 151) = .undetermined ∧
      art31FurtherReviewDeadline.expected .negated (some 151) = .negated ∧
      art31FurtherReviewDeadline.expected .established (some 150) = .negated := by
  decide

theorem art31_further_review_unknown_boundaries :
    art31FurtherReviewDeadline.expected .established none = .undetermined ∧
      art31FurtherReviewDeadline.expected .undetermined none = .undetermined ∧
      art31FurtherReviewDeadline.expected .negated none = .negated ∧
      art31FurtherReviewDeadline.expected .established (some 150) = .negated := by
  decide
