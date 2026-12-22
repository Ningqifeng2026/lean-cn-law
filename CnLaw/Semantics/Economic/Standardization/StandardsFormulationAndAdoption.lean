import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国标准化法》：强制性标准免费公开、标准技术要求底线、禁止利用标准排除限制竞争、不符合强制性标准禁止生产销售进口提供、企业标准自我声明公开与符合要求、标准复审周期与限期改正

2017 年 11 月 4 日修订，2018 年 1 月 1 日施行。全国库经济法 `cn_05_007`。

第 17 条强制性标准文本应当免费向社会公开；
第 21 条第 1 款推荐性国家标准、行业标准、地方标准、团体标准、企业标准的技术要求不得低于强制性国家标准的相关技术要求；
第 22 条第 2 款禁止利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为；
第 25 条不符合强制性标准的产品、服务不得生产、销售、进口或者提供；
第 27 条第 1 款企业应当公开其执行标准的编号和名称，执行自行制定的企业标准的还应当公开功能指标和性能指标；
第 27 条第 2 款企业应当按照标准组织生产经营活动，其生产的产品、提供的服务应当符合企业公开标准的技术要求；
第 29 条第 2 款标准复审周期一般不超过五年；
第 34 条国务院有关行政主管部门、设区的市级以上地方人民政府标准化行政主管部门未依照本法规定对标准进行编号、复审或者备案的，国务院标准化行政主管部门应当要求其说明情况并限期改正。
-/

namespace CnLaw.Semantics.Economic.Standardization.StandardsFormulationAndAdoption
open CnLaw CnLaw.Organization

/-- 第17条：强制性标准文本应当免费向社会公开。 -/
@[legal_model] structure Art17PublicationOutcome where
  /-- 制定强制性标准时，免费向社会公开标准文本的义务成立 -/
  dutyApplies : FactStatus
  /-- 强制性标准文本未向社会公开或者未免费公开 -/
  violated : FactStatus

@[legal_model] def art17MandatoryStandardFreePublication :
    LegalModel (FactStatus → FactStatus → FactStatus → Art17PublicationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_007", "2018-01-01"⟩ 17 "1"
        "强制性标准文本应当免费向社会公开。国家推动免费向社会公开推荐性标准文本。"
     methods := [.literal]
     conclusion := "制定强制性标准（`mandatoryStandardAdopted`）时，免费向社会公开强制性标准文本的义务（`dutyApplies`）成立；义务成立而文本未向社会公开（`textPubliclyAvailable` 明确否定）或者未免费公开（`freeOfCharge` 明确否定）的，违反（`violated`）成立；义务成立而两项均未明确否定且至少一项未定的，未定；未制定强制性标准的，本模型不设该义务。"
     scopeNote := "只核第17条前半句强制性标准文本应当免费向社会公开的义务。后半句国家推动免费向社会公开推荐性标准文本属于倡导性规定，不在本模型设为义务。是否属于强制性标准、文本是否向社会公开以及是否免费由适用者作为外部事实认定；公开渠道或者文本获取方式的具体要求不在本模型展开。"
     externalFacts := [
       "是否制定强制性标准（`mandatoryStandardAdopted`）",
       "强制性标准文本是否向社会公开（`textPubliclyAvailable`）",
       "强制性标准文本是否免费公开（`freeOfCharge`）"
     ] },
   fun mandatoryStandardAdopted textPubliclyAvailable freeOfCharge =>
     let duty := mandatoryStandardAdopted
     { dutyApplies := duty
       violated := duty.and (textPubliclyAvailable.and freeOfCharge).not }⟩

-- `mandatoryStandardAdopted`：制定强制性标准
-- `textPubliclyAvailable`：强制性标准文本向社会公开
-- `freeOfCharge`：强制性标准文本免费公开

theorem art17_publication_duty_iff (a b c : FactStatus) :
    (art17MandatoryStandardFreePublication.expected a b c).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art17_publication_duty_negated_iff (a b c : FactStatus) :
    (art17MandatoryStandardFreePublication.expected a b c).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art17_publication_duty_undetermined_iff (a b c : FactStatus) :
    (art17MandatoryStandardFreePublication.expected a b c).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> cases c <;> decide

theorem art17_publication_violation_iff (a b c : FactStatus) :
    (art17MandatoryStandardFreePublication.expected a b c).violated = .established ↔
      a = .established ∧ (b = .negated ∨ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art17_publication_violation_negated_iff (a b c : FactStatus) :
    (art17MandatoryStandardFreePublication.expected a b c).violated = .negated ↔
      a = .negated ∨ (b = .established ∧ c = .established) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art17_publication_violation_undetermined_iff (a b c : FactStatus) :
    (art17MandatoryStandardFreePublication.expected a b c).violated = .undetermined ↔
      (a = .undetermined ∧ ¬ (b = .established ∧ c = .established)) ∨
        (a ≠ .negated ∧ ((b = .undetermined ∧ c ≠ .negated) ∨ (b ≠ .negated ∧ c = .undetermined))) := by
  cases a <;> cases b <;> cases c <;> decide

/-- 第21条第1款：推荐性国家标准、行业标准、地方标准、团体标准、企业标准的技术要求不得低于强制性国家标准的相关技术要求。 -/
@[legal_model] def art21BelowMandatoryRequirement :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_007", "2018-01-01"⟩ 21 "1"
        "推荐性国家标准、行业标准、地方标准、团体标准、企业标准的技术要求不得低于强制性国家标准的相关技术要求。"
     methods := [.literal]
     conclusion := "制定推荐性国家标准、行业标准、地方标准、团体标准或者企业标准（`standardAdopted` 确认）且其技术要求低于强制性国家标准相关技术要求（`belowMandatoryTechnicalRequirement` 确认）的，违反第21条第1款禁止成立；未制定相关标准或者技术要求不低于强制性国家标准的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第21条第1款推荐性国家标准、行业标准、地方标准、团体标准、企业标准的技术要求不得低于强制性国家标准相关技术要求的底线规则。第21条第2款国家鼓励制定高于推荐性标准的团体标准、企业标准属于倡导性规定，不在本模型设为义务。是否存在相应强制性国家标准、技术要求是否低于由适用者作为外部事实认定，不审查具体技术指标比对方法。"
     externalFacts := [
       "是否制定推荐性国家标准、行业标准、地方标准、团体标准或者企业标准（`standardAdopted`）",
       "其技术要求是否低于强制性国家标准的相关技术要求（`belowMandatoryTechnicalRequirement`）"
     ] },
   fun standardAdopted belowMandatoryTechnicalRequirement =>
     standardAdopted.and belowMandatoryTechnicalRequirement⟩

theorem art21_below_mandatory_iff (a b : FactStatus) :
    art21BelowMandatoryRequirement.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art21_below_mandatory_negated_iff (a b : FactStatus) :
    art21BelowMandatoryRequirement.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art21_below_mandatory_undetermined_iff (a b : FactStatus) :
    art21BelowMandatoryRequirement.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art21_below_mandatory_boundaries :
    art21BelowMandatoryRequirement.expected .established .established = .established ∧
      art21BelowMandatoryRequirement.expected .established .negated = .negated ∧
      art21BelowMandatoryRequirement.expected .negated .established = .negated ∧
      art21BelowMandatoryRequirement.expected .negated .negated = .negated := by
  decide

theorem art21_below_mandatory_unknown_boundaries :
    art21BelowMandatoryRequirement.expected .undetermined .established = .undetermined ∧
      art21BelowMandatoryRequirement.expected .established .undetermined = .undetermined ∧
      art21BelowMandatoryRequirement.expected .undetermined .negated = .negated ∧
      art21BelowMandatoryRequirement.expected .negated .undetermined = .negated := by
  decide

/-- 第22条第2款：禁止利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为。 -/
@[legal_model] def art22AntiCompetitionStandard :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_007", "2018-01-01"⟩ 22 "2"
        "禁止利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为。"
     methods := [.literal]
     conclusion := "利用标准（`usedStandard` 确认）实施妨碍商品、服务自由流通（`hinderedFreeCirculation` 确认）或者排除、限制市场竞争（`excludedOrRestrictedCompetition` 确认）行为的，违反第22条第2款禁止成立；未利用标准、或者既未妨碍自由流通也未排除限制竞争的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第22条第2款禁止利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争行为的规则。第22条第1款制定标准应当有利于科学合理利用资源、推广科学技术成果等属于制定原则，不在本模型设为义务；反垄断法关于滥用知识产权排除限制竞争等规则不在本模型范围。是否利用标准、是否妨碍自由流通或排除限制竞争由适用者作为外部事实认定。"
     externalFacts := [
       "是否利用标准实施相关行为（`usedStandard`）",
       "是否妨碍商品、服务自由流通（`hinderedFreeCirculation`）",
       "是否排除、限制市场竞争（`excludedOrRestrictedCompetition`）"
     ] },
   fun usedStandard hinderedFreeCirculation excludedOrRestrictedCompetition =>
     usedStandard.and (hinderedFreeCirculation.or excludedOrRestrictedCompetition)⟩

theorem art22_anti_competition_iff (a b c : FactStatus) :
    art22AntiCompetitionStandard.expected a b c = .established ↔
      a = .established ∧ (b = .established ∨ c = .established) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art22_anti_competition_negated_iff (a b c : FactStatus) :
    art22AntiCompetitionStandard.expected a b c = .negated ↔
      a = .negated ∨ (b = .negated ∧ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art22_anti_competition_undetermined_iff (a b c : FactStatus) :
    art22AntiCompetitionStandard.expected a b c = .undetermined ↔
      ¬ (a = .established ∧ (b = .established ∨ c = .established)) ∧
        ¬ (a = .negated ∨ (b = .negated ∧ c = .negated)) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art22_anti_competition_boundaries :
    art22AntiCompetitionStandard.expected .established .established .negated = .established ∧
      art22AntiCompetitionStandard.expected .established .negated .established = .established ∧
      art22AntiCompetitionStandard.expected .established .negated .negated = .negated ∧
      art22AntiCompetitionStandard.expected .negated .established .established = .negated := by
  decide

theorem art22_anti_competition_unknown_boundaries :
    art22AntiCompetitionStandard.expected .undetermined .established .negated = .undetermined ∧
      art22AntiCompetitionStandard.expected .established .undetermined .negated = .undetermined ∧
      art22AntiCompetitionStandard.expected .undetermined .negated .negated = .negated ∧
      art22AntiCompetitionStandard.expected .established .negated .undetermined = .undetermined := by
  decide

/-- 第25条：不符合强制性标准的产品、服务，不得生产、销售、进口或者提供。 -/
@[legal_model] def art25NonconformingMandatoryStandard :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_007", "2018-01-01"⟩ 25 "1"
        "不符合强制性标准的产品、服务，不得生产、销售、进口或者提供。"
     methods := [.literal]
     conclusion := "生产、销售、进口或者提供产品、服务（`producedSoldImportedOrProvided` 确认）且该产品、服务不符合强制性标准（`conformsToMandatoryStandard` 明确否定）的，违反第25条禁止成立；不存在相关生产经营行为或者产品、服务符合强制性标准的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第25条不符合强制性标准的产品、服务不得生产、销售、进口或者提供的禁止。第25条前条与后条关于推荐性标准采用、团体标准和企业标准自我声明公开等规则不在本模型范围。产品、服务是否存在不符合强制性标准的情形由适用者依据检验检测等作为外部事实认定。"
     externalFacts := [
       "是否生产、销售、进口或者提供相关产品、服务（`producedSoldImportedOrProvided`）",
       "该产品、服务是否符合强制性标准（`conformsToMandatoryStandard`）"
     ] },
   fun producedSoldImportedOrProvided conformsToMandatoryStandard =>
     producedSoldImportedOrProvided.and conformsToMandatoryStandard.not⟩

theorem art25_nonconforming_iff (a b : FactStatus) :
    art25NonconformingMandatoryStandard.expected a b = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art25_nonconforming_negated_iff (a b : FactStatus) :
    art25NonconformingMandatoryStandard.expected a b = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art25_nonconforming_undetermined_iff (a b : FactStatus) :
    art25NonconformingMandatoryStandard.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art25_nonconforming_boundaries :
    art25NonconformingMandatoryStandard.expected .established .negated = .established ∧
      art25NonconformingMandatoryStandard.expected .established .established = .negated ∧
      art25NonconformingMandatoryStandard.expected .negated .negated = .negated ∧
      art25NonconformingMandatoryStandard.expected .negated .established = .negated := by
  decide

theorem art25_nonconforming_unknown_boundaries :
    art25NonconformingMandatoryStandard.expected .undetermined .negated = .undetermined ∧
      art25NonconformingMandatoryStandard.expected .established .undetermined = .undetermined ∧
      art25NonconformingMandatoryStandard.expected .undetermined .established = .negated ∧
      art25NonconformingMandatoryStandard.expected .negated .undetermined = .negated := by
  decide

/-- 第27条第1款：企业应当公开其执行的强制性标准、推荐性标准、团体标准或者企业标准的编号和名称。 -/
@[legal_model] structure Art27DisclosureOutcome where
  /-- 企业执行标准时，公开该标准编号和名称的义务成立 -/
  dutyApplies : FactStatus
  /-- 企业未公开其执行的强制性标准、推荐性标准、团体标准或者企业标准的编号和名称 -/
  violated : FactStatus

@[legal_model] def art27StandardDisclosureDuty :
    LegalModel (FactStatus → FactStatus → Art27DisclosureOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_007", "2018-01-01"⟩ 27 "1"
        "国家实行团体标准、企业标准自我声明公开和监督制度。企业应当公开其执行的强制性标准、推荐性标准、团体标准或者企业标准的编号和名称；企业执行自行制定的企业标准的，还应当公开产品、服务的功能指标和产品的性能指标。"
     methods := [.literal]
     conclusion := "企业执行强制性标准、推荐性标准、团体标准或者企业标准（`executesStandard`）时，公开该标准编号和名称（`numberAndNamePublic`）的义务（`dutyApplies`）成立；义务成立而未公开编号和名称的，违反（`violated`）成立；义务成立而公开情况未定的，未定；企业不执行相关标准的，本模型不设该义务。"
     scopeNote := "只核第27条第1款企业应当公开其执行的强制性标准、推荐性标准、团体标准或者企业标准的编号和名称的义务。企业执行自行制定的企业标准时还应当公开产品、服务的功能指标和产品的性能指标的义务另设模型；通过标准信息公共服务平台公开的鼓励性规定不在本模型设为义务。企业是否执行相关标准、是否公开编号和名称由适用者作为外部事实认定。"
     externalFacts := [
       "企业是否执行强制性标准、推荐性标准、团体标准或者企业标准（`executesStandard`）",
       "企业是否公开其执行标准的编号和名称（`numberAndNamePublic`）"
     ] },
   fun executesStandard numberAndNamePublic =>
     let duty := executesStandard
     { dutyApplies := duty
       violated := duty.and numberAndNamePublic.not }⟩

-- `executesStandard`：企业执行强制性标准、推荐性标准、团体标准或者企业标准
-- `numberAndNamePublic`：企业公开其执行标准的编号和名称

theorem art27_disclosure_duty_iff (a b : FactStatus) :
    (art27StandardDisclosureDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art27_disclosure_duty_negated_iff (a b : FactStatus) :
    (art27StandardDisclosureDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art27_disclosure_duty_undetermined_iff (a b : FactStatus) :
    (art27StandardDisclosureDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art27_disclosure_violation_iff (a b : FactStatus) :
    (art27StandardDisclosureDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art27_disclosure_violation_negated_iff (a b : FactStatus) :
    (art27StandardDisclosureDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art27_disclosure_violation_undetermined_iff (a b : FactStatus) :
    (art27StandardDisclosureDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第27条第1款：企业执行自行制定的企业标准的，还应当公开产品、服务的功能指标和产品的性能指标。 -/
@[legal_model] structure Art27SelfStandardIndicatorsOutcome where
  /-- 企业执行自行制定的企业标准时，公开功能指标和性能指标的义务成立 -/
  dutyApplies : FactStatus
  /-- 未公开编号和名称、或者未公开功能指标和性能指标 -/
  violated : FactStatus

@[legal_model] def art27SelfStandardIndicatorsDuty :
    LegalModel (FactStatus → FactStatus → FactStatus → Art27SelfStandardIndicatorsOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_007", "2018-01-01"⟩ 27 "1"
        "企业执行自行制定的企业标准的，还应当公开产品、服务的功能指标和产品的性能指标。"
     methods := [.literal]
     conclusion := "企业执行自行制定的企业标准（`executesSelfDevelopedStandard`）时，公开该标准编号和名称（`numberAndNamePublic`）并公开产品、服务的功能指标和产品的性能指标（`indicatorsPublic`）的义务（`dutyApplies`）成立；义务成立而两项中任一项未履行的，违反（`violated`）成立；义务成立而两项均未明确否定且至少一项未定的，未定；不执行自行制定的企业标准的，本模型不设该义务。"
     scopeNote := "只核第27条第1款企业执行自行制定的企业标准时除公开编号和名称外还应当公开产品、服务的功能指标和产品的性能指标的义务。企业执行其他标准时公开编号和名称的义务另设模型。功能指标和性能指标的具体内容、公开方式和平台要求不在本模型展开；是否执行自行制定的企业标准、是否公开指标作为外部事实提供。"
     externalFacts := [
       "企业是否执行自行制定的企业标准（`executesSelfDevelopedStandard`）",
       "企业是否公开该标准的编号和名称（`numberAndNamePublic`）",
       "企业是否公开产品、服务的功能指标和产品的性能指标（`indicatorsPublic`）"
     ] },
   fun executesSelfDevelopedStandard numberAndNamePublic indicatorsPublic =>
     let duty := executesSelfDevelopedStandard
     { dutyApplies := duty
       violated := duty.and (numberAndNamePublic.and indicatorsPublic).not }⟩

-- `executesSelfDevelopedStandard`：企业执行自行制定的企业标准
-- `numberAndNamePublic`：企业公开该标准编号和名称
-- `indicatorsPublic`：企业公开产品、服务的功能指标和产品的性能指标

theorem art27_self_indicators_duty_iff (a b c : FactStatus) :
    (art27SelfStandardIndicatorsDuty.expected a b c).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art27_self_indicators_duty_negated_iff (a b c : FactStatus) :
    (art27SelfStandardIndicatorsDuty.expected a b c).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art27_self_indicators_duty_undetermined_iff (a b c : FactStatus) :
    (art27SelfStandardIndicatorsDuty.expected a b c).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> cases c <;> decide

theorem art27_self_indicators_violation_iff (a b c : FactStatus) :
    (art27SelfStandardIndicatorsDuty.expected a b c).violated = .established ↔
      a = .established ∧ (b = .negated ∨ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art27_self_indicators_violation_negated_iff (a b c : FactStatus) :
    (art27SelfStandardIndicatorsDuty.expected a b c).violated = .negated ↔
      a = .negated ∨ (b = .established ∧ c = .established) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art27_self_indicators_violation_undetermined_iff (a b c : FactStatus) :
    (art27SelfStandardIndicatorsDuty.expected a b c).violated = .undetermined ↔
      (a = .undetermined ∧ ¬ (b = .established ∧ c = .established)) ∨
        (a ≠ .negated ∧ ((b = .undetermined ∧ c ≠ .negated) ∨ (b ≠ .negated ∧ c = .undetermined))) := by
  cases a <;> cases b <;> cases c <;> decide

/-- 第27条第2款：企业应当按照标准组织生产经营活动，其生产的产品、提供的服务应当符合企业公开标准的技术要求。 -/
@[legal_model] structure Art27ConformityOutcome where
  /-- 企业按照标准组织生产经营活动时，产品、服务应当符合企业公开标准技术要求的义务成立 -/
  dutyApplies : FactStatus
  /-- 企业生产的产品、提供的服务不符合企业公开标准的技术要求 -/
  violated : FactStatus

@[legal_model] def art27StandardConformityDuty :
    LegalModel (FactStatus → FactStatus → Art27ConformityOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_007", "2018-01-01"⟩ 27 "2"
        "企业应当按照标准组织生产经营活动，其生产的产品、提供的服务应当符合企业公开标准的技术要求。"
     methods := [.literal]
     conclusion := "企业按照标准组织生产经营活动（`conductsProductionOrServiceActivities`）时，其生产的产品、提供的服务符合企业公开标准的技术要求（`conformsToPublicStandard`）的义务（`dutyApplies`）成立；义务成立而产品、服务不符合公开标准技术要求的，违反（`violated`）成立；义务成立而符合情况未定的，未定；未开展相关生产经营活动的，本模型不设该义务。"
     scopeNote := "只核第27条第2款企业按照标准组织生产经营活动时其产品、服务应当符合企业公开标准技术要求的义务。第27条第1款企业标准自我声明公开义务另设模型。企业公开标准是否存在、产品服务是否符合其技术要求由适用者作为外部事实认定，不审查检验检测方法与判定规则。"
     externalFacts := [
       "企业是否按照标准组织生产经营活动（`conductsProductionOrServiceActivities`）",
       "其生产的产品、提供的服务是否符合企业公开标准的技术要求（`conformsToPublicStandard`）"
     ] },
   fun conductsProductionOrServiceActivities conformsToPublicStandard =>
     let duty := conductsProductionOrServiceActivities
     { dutyApplies := duty
       violated := duty.and conformsToPublicStandard.not }⟩

-- `conductsProductionOrServiceActivities`：企业按照标准组织生产经营活动
-- `conformsToPublicStandard`：产品、服务符合企业公开标准的技术要求

theorem art27_conformity_duty_iff (a b : FactStatus) :
    (art27StandardConformityDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art27_conformity_duty_negated_iff (a b : FactStatus) :
    (art27StandardConformityDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art27_conformity_duty_undetermined_iff (a b : FactStatus) :
    (art27StandardConformityDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art27_conformity_violation_iff (a b : FactStatus) :
    (art27StandardConformityDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art27_conformity_violation_negated_iff (a b : FactStatus) :
    (art27StandardConformityDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art27_conformity_violation_undetermined_iff (a b : FactStatus) :
    (art27StandardConformityDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第29条第2款：国务院标准化行政主管部门和国务院有关行政主管部门、设区的市级以上地方人民政府标准化行政主管部门应当建立标准实施信息反馈和评估机制，根据反馈和评估情况对其制定的标准进行复审。标准的复审周期一般不超过五年。 -/
@[legal_model] def art29StandardReviewCycle :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_007", "2018-01-01"⟩ 29 "2"
        "国务院标准化行政主管部门和国务院有关行政主管部门、设区的市级以上地方人民政府标准化行政主管部门应当建立标准实施信息反馈和评估机制，根据反馈和评估情况对其制定的标准进行复审。标准的复审周期一般不超过五年。"
     methods := [.literal]
     conclusion := "标准制定部门对已制定的标准（`standardAdopted` 确认）超过五年未进行复审（`yearsSinceReview` 大于 5）的，违反第29条第2款标准复审周期一般不超过五年的要求成立；复审周期为五年以内的，不成立；复审年数未核定（none）且已制定标准的，未定；未制定标准的，不成立。"
     scopeNote := "只核第29条第2款标准复审周期一般不超过五年的期限要求。建立标准实施信息反馈和评估机制、根据反馈和评估情况复审以及复审后修订或者废止等要求不在本模型展开；复审周期“一般”不超过五年的例外情形由适用者说明。`yearsSinceReview` 为自上次复审（未曾复审的自标准发布）之日起至审查之日止的年数；未核定的填 none。第29条第1款强制性标准实施情况统计分析报告制度不在本模型展开。"
     externalFacts := [
       "标准制定部门是否已制定相关标准（`standardAdopted`）",
       "距上次复审或者标准发布的年数（`yearsSinceReview`；未核定的填 none）"
     ] },
   fun standardAdopted yearsSinceReview =>
     standardAdopted.and (match yearsSinceReview with
       | none => .undetermined
       | some n => FactStatus.ofBool (5 < n))⟩

-- `standardAdopted`：标准制定部门已制定相关标准
-- `yearsSinceReview`：距上次复审或者标准发布的年数

theorem art29_review_overdue_spec_none (a : FactStatus) :
    art29StandardReviewCycle.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art29_review_overdue_spec_some (a : FactStatus) (n : Nat) :
    art29StandardReviewCycle.expected a (some n) = a.and (FactStatus.ofBool (5 < n)) := by
  cases a <;> rfl

theorem art29_review_overdue_spec_some_true (a : FactStatus) (n : Nat) (h : 5 < n) :
    art29StandardReviewCycle.expected a (some n) = a := by
  rw [art29_review_overdue_spec_some]
  have hb : FactStatus.ofBool (5 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art29_review_overdue_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 5 < n) :
    art29StandardReviewCycle.expected a (some n) = .negated := by
  rw [art29_review_overdue_spec_some]
  have hb : FactStatus.ofBool (5 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art29_review_overdue_iff (a : FactStatus) (d : Option Nat) :
    art29StandardReviewCycle.expected a d = .established ↔
      match d with
      | none => False
      | some n => 5 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 5 < n
      · rw [art29_review_overdue_spec_some_true _ _ h]
        simp [h]
      · rw [art29_review_overdue_spec_some_false _ _ h]
        simp [h]

theorem art29_review_overdue_negated_iff (a : FactStatus) (d : Option Nat) :
    art29StandardReviewCycle.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 5 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 5 < n
      · rw [art29_review_overdue_spec_some_true _ _ h]
        simp [h]
      · rw [art29_review_overdue_spec_some_false _ _ h]
        simp [h]

theorem art29_review_overdue_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art29StandardReviewCycle.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 5 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 5 < n
      · rw [art29_review_overdue_spec_some_true _ _ h]
        simp [h]
      · rw [art29_review_overdue_spec_some_false _ _ h]
        simp [h]

theorem art29_review_overdue_boundaries :
    art29StandardReviewCycle.expected .established (some 6) = .established ∧
      art29StandardReviewCycle.expected .undetermined (some 6) = .undetermined ∧
      art29StandardReviewCycle.expected .negated (some 6) = .negated ∧
      art29StandardReviewCycle.expected .established (some 5) = .negated := by
  decide

theorem art29_review_overdue_unknown_boundaries :
    art29StandardReviewCycle.expected .established none = .undetermined ∧
      art29StandardReviewCycle.expected .undetermined none = .undetermined ∧
      art29StandardReviewCycle.expected .negated none = .negated ∧
      art29StandardReviewCycle.expected .established (some 5) = .negated := by
  decide

/-- 第34条：国务院有关行政主管部门、设区的市级以上地方人民政府标准化行政主管部门未依照本法规定对标准进行编号、复审或者备案的，国务院标准化行政主管部门应当要求其说明情况，并限期改正。 -/
@[legal_model] structure Art34CorrectionNoticeOutcome where
  /-- 有关部门未依照本法规定对标准进行编号、复审或者备案时，国务院标准化行政主管部门要求说明情况并限期改正的义务成立 -/
  dutyApplies : FactStatus
  /-- 未要求说明情况或者未限期改正 -/
  violated : FactStatus

@[legal_model] def art34CorrectionNoticeDuty :
    LegalModel (FactStatus → FactStatus → FactStatus → Art34CorrectionNoticeOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_007", "2018-01-01"⟩ 34 "1"
        "国务院有关行政主管部门、设区的市级以上地方人民政府标准化行政主管部门未依照本法规定对标准进行编号、复审或者备案的，国务院标准化行政主管部门应当要求其说明情况，并限期改正。"
     methods := [.literal]
     conclusion := "国务院有关行政主管部门、设区的市级以上地方人民政府标准化行政主管部门未依照本法规定对标准进行编号、复审或者备案（`failedToNumberReviewOrFile`）时，国务院标准化行政主管部门要求其说明情况（`requiredExplanation`）并限期改正（`setCorrectionDeadline`）的义务（`dutyApplies`）成立；义务成立而两项中任一项未履行的，违反（`violated`）成立；义务成立而两项均未明确否定且至少一项未定的，未定；不存在未编号、未复审或者未备案情形的，本模型不设该义务。"
     scopeNote := "只核第34条国务院标准化行政主管部门对未依照本法规定对标准进行编号、复审或者备案的部门要求其说明情况并限期改正的义务。未编号、未复审、未备案的具体认定与期限长短由适用者作为外部事实或者配套规定处理，不在本模型展开。作出要求的国务院标准化行政主管部门是否已经要求说明情况、是否已经限期改正作为外部事实提供。"
     externalFacts := [
       "有关部门是否未依照本法规定对标准进行编号、复审或者备案（`failedToNumberReviewOrFile`）",
       "国务院标准化行政主管部门是否要求其说明情况（`requiredExplanation`）",
       "国务院标准化行政主管部门是否限期改正（`setCorrectionDeadline`）"
     ] },
   fun failedToNumberReviewOrFile requiredExplanation setCorrectionDeadline =>
     let duty := failedToNumberReviewOrFile
     { dutyApplies := duty
       violated := duty.and (requiredExplanation.and setCorrectionDeadline).not }⟩

-- `failedToNumberReviewOrFile`：未依照本法规定对标准进行编号、复审或者备案
-- `requiredExplanation`：要求其说明情况
-- `setCorrectionDeadline`：限期改正

theorem art34_correction_duty_iff (a b c : FactStatus) :
    (art34CorrectionNoticeDuty.expected a b c).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art34_correction_duty_negated_iff (a b c : FactStatus) :
    (art34CorrectionNoticeDuty.expected a b c).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art34_correction_duty_undetermined_iff (a b c : FactStatus) :
    (art34CorrectionNoticeDuty.expected a b c).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> cases c <;> decide

theorem art34_correction_violation_iff (a b c : FactStatus) :
    (art34CorrectionNoticeDuty.expected a b c).violated = .established ↔
      a = .established ∧ (b = .negated ∨ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art34_correction_violation_negated_iff (a b c : FactStatus) :
    (art34CorrectionNoticeDuty.expected a b c).violated = .negated ↔
      a = .negated ∨ (b = .established ∧ c = .established) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art34_correction_violation_undetermined_iff (a b c : FactStatus) :
    (art34CorrectionNoticeDuty.expected a b c).violated = .undetermined ↔
      (a = .undetermined ∧ ¬ (b = .established ∧ c = .established)) ∨
        (a ≠ .negated ∧ ((b = .undetermined ∧ c ≠ .negated) ∨ (b ≠ .negated ∧ c = .undetermined))) := by
  cases a <;> cases b <;> cases c <;> decide

end CnLaw.Semantics.Economic.Standardization.StandardsFormulationAndAdoption
