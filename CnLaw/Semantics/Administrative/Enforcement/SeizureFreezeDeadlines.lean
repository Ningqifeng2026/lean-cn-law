import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国行政强制法》：查封扣押与冻结期限、加处罚款上限及申请法院强制执行

2011 年 6 月 30 日通过，2012 年 1 月 1 日施行。全国库行政法 `cn_04_057`。

第 25 条第 1 款查封、扣押期限与延长；第 25 条第 2 款延长决定的书面告知及理由说明义务；
第 29 条第 2 款冻结数额相当与禁止重复冻结；第 32 条第 1 款冻结后三十日内作出处理决定或者解除冻结决定的期限；
第 45 条第 1 款加处罚款、滞纳金标准的告知义务；第 45 条第 2 款加处罚款、滞纳金不得超出金钱给付义务数额；
第 54 条申请人民法院强制执行前的催告及催告书送达十日后要件。
-/

namespace CnLaw.Semantics.Administrative.Enforcement.SeizureFreezeDeadlines
open CnLaw CnLaw.Organization

/-- 第25条第1款：查封、扣押期限不超过三十日；情况复杂经负责人批准可以延长且延长期限不超过三十日；法律、行政法规另有规定的除外。 -/
@[legal_model] def art25SeizureTimeLimit :
    LegalModel (Option Nat → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_057", "2012-01-01"⟩ 25 "1"
        "查封、扣押的期限不得超过三十日；情况复杂的，经行政机关负责人批准，可以延长，但是延长期限不得超过三十日。法律、行政法规另有规定的除外。"
     methods := [.literal]
     conclusion := "查封、扣押的期限（`seizureDays`，自实施查封、扣押之日起至解除之日的日数，已扣除第25条第3款不计入的检测、检验、检疫或者技术鉴定期间）超过三十日，且合法延长与法律、行政法规另有规定两项均明确否定时，违反第25条第1款期限禁止成立；期限不超过三十日，或者合法延长、法律、行政法规另有规定任一项明确确认时，违反否定；期限超过三十日而合法延长与法律、行政法规另有规定均未核实且均非明确否定时未定；`seizureDays` 为 none（期限未核实）时未定。"
     scopeNote := "只核第25条第1款查封、扣押期限不得超过三十日、情况复杂经行政机关负责人批准可以延长且延长期限不得超过三十日、法律、行政法规另有规定的除外。第25条第2款延长决定的书面告知与说明理由义务另设模型；第25条第3款检测、检验、检疫或者技术鉴定期间不计入期限的规则已在 `seizureDays` 口径中体现，该款关于检测、检验、检疫或者技术鉴定期间应当明确并书面告知当事人以及费用由行政机关承担的义务不在本专题模型范围。`lawfulExtension` 为复合外部事实：情况复杂、经行政机关负责人批准、延长期限不超过三十日三项同时满足填确认，任一项明确不满足填否定，无否定项而仍有未核实项填未定。法律责任条款不在本模型展开。"
     externalFacts := [
       "自实施查封、扣押之日起至解除查封、扣押之日的计期日数，已扣除第25条第3款不计入的检测、检验、检疫或者技术鉴定期间（`seizureDays`；未核定的填 none）",
       "情况复杂、经行政机关负责人批准延长且延长期限不超过三十日三者的复合事实（`lawfulExtension`）",
       "是否属于法律、行政法规对查封、扣押期限另有规定的情形（`legalOtherProvision`）"
     ] },
   fun seizureDays lawfulExtension legalOtherProvision =>
     match seizureDays with
     | none => .undetermined
     | some n => if 30 < n then (lawfulExtension.or legalOtherProvision).not else .negated⟩

-- `seizureDays`：自实施查封、扣押之日起至解除查封、扣押之日的计期日数（已扣除不计入的检测、检验、检疫或者技术鉴定期间）
-- `lawfulExtension`：情况复杂、经行政机关负责人批准延长且延长期限不超过三十日
-- `legalOtherProvision`：法律、行政法规另有规定

theorem art25_seizure_spec_none (e o : FactStatus) :
    art25SeizureTimeLimit.expected none e o = .undetermined := by
  rfl

theorem art25_seizure_spec_some (n : Nat) (e o : FactStatus) :
    art25SeizureTimeLimit.expected (some n) e o =
      if 30 < n then (e.or o).not else .negated := by
  rfl

theorem art25_seizure_iff (n : Nat) (e o : FactStatus) :
    art25SeizureTimeLimit.expected (some n) e o = .established ↔
      30 < n ∧ e = .negated ∧ o = .negated := by
  rw [art25_seizure_spec_some]
  by_cases h : 30 < n <;> simp [h, FactStatus.not_eq_established_iff, FactStatus.or_eq_negated_iff]

theorem art25_seizure_negated_iff (n : Nat) (e o : FactStatus) :
    art25SeizureTimeLimit.expected (some n) e o = .negated ↔
      ¬ 30 < n ∨ e = .established ∨ o = .established := by
  rw [art25_seizure_spec_some]
  by_cases h : 30 < n <;> simp [h, FactStatus.not_eq_negated_iff, FactStatus.or_eq_established_iff]

theorem art25_seizure_undetermined_iff (n : Nat) (e o : FactStatus) :
    art25SeizureTimeLimit.expected (some n) e o = .undetermined ↔
      30 < n ∧ ((e = .undetermined ∧ o ≠ .established) ∨ (e ≠ .established ∧ o = .undetermined)) := by
  rw [art25_seizure_spec_some]
  by_cases h : 30 < n <;> simp [h, FactStatus.not_eq_undetermined_iff, FactStatus.or_eq_undetermined_iff]

theorem art25_seizure_boundaries :
    art25SeizureTimeLimit.expected (some 30) .negated .negated = .negated ∧
      art25SeizureTimeLimit.expected (some 31) .negated .negated = .established ∧
      art25SeizureTimeLimit.expected (some 31) .established .negated = .negated ∧
      art25SeizureTimeLimit.expected (some 31) .negated .established = .negated := by
  decide

theorem art25_seizure_unknown_boundaries :
    art25SeizureTimeLimit.expected (some 31) .undetermined .negated = .undetermined ∧
      art25SeizureTimeLimit.expected (some 31) .negated .undetermined = .undetermined ∧
      art25SeizureTimeLimit.expected (some 31) .undetermined .established = .negated ∧
      art25SeizureTimeLimit.expected none .established .negated = .undetermined := by
  decide

/-- 第25条第2款：延长查封、扣押的决定应当及时书面告知当事人，并说明理由。 -/
@[legal_model] structure Art25ExtensionNoticeOutcome where
  /-- 作出延长查封、扣押的决定时，应当及时书面告知当事人并说明理由的义务成立 -/
  dutyApplies : FactStatus
  /-- 延长决定未及时书面告知当事人或者未说明理由 -/
  violated : FactStatus

@[legal_model] def art25ExtensionNoticeDuty :
    LegalModel (FactStatus → FactStatus → FactStatus → Art25ExtensionNoticeOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_057", "2012-01-01"⟩ 25 "2"
        "延长查封、扣押的决定应当及时书面告知当事人，并说明理由。"
     methods := [.literal]
     conclusion := "作出延长查封、扣押的决定（`extensionDecisionMade`）时，及时书面告知当事人（`timelyWrittenNotice`）并说明理由（`reasonsStated`）的义务（`dutyApplies`）成立；义务成立而未及时书面告知当事人或者未说明理由的，违反（`violated`）成立；义务成立而告知或者理由情况未定的，未定；未作出延长决定的，本模型不设该义务。"
     scopeNote := "只核第25条第2款延长查封、扣押决定应当及时书面告知当事人并说明理由的义务。第25条第1款查封、扣押期限的禁止另设模型；第25条第3款检测、检验、检疫或者技术鉴定期间明确及书面告知和义务费用承担不在本专题模型范围。`extensionDecisionMade` 记录是否作出延长查封、扣押的决定；未作出延长决定时本模型义务不成立。是否及时、是否书面、是否说明理由均作为外部事实提供，不审查理由的实体正确性。"
     externalFacts := [
       "行政机关是否作出延长查封、扣押的决定（`extensionDecisionMade`）",
       "延长决定是否及时书面告知当事人（`timelyWrittenNotice`）",
       "延长决定是否说明理由（`reasonsStated`）"
     ] },
   fun extensionDecisionMade timelyWrittenNotice reasonsStated =>
     let duty := extensionDecisionMade
     { dutyApplies := duty
       violated := duty.and (timelyWrittenNotice.and reasonsStated).not }⟩

-- `extensionDecisionMade`：行政机关作出延长查封、扣押的决定
-- `timelyWrittenNotice`：延长决定及时书面告知当事人
-- `reasonsStated`：延长决定说明理由

theorem art25_extension_notice_duty_iff (a b c : FactStatus) :
    (art25ExtensionNoticeDuty.expected a b c).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art25_extension_notice_duty_negated_iff (a b c : FactStatus) :
    (art25ExtensionNoticeDuty.expected a b c).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art25_extension_notice_duty_undetermined_iff (a b c : FactStatus) :
    (art25ExtensionNoticeDuty.expected a b c).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> cases c <;> decide

theorem art25_extension_notice_violation_iff (a b c : FactStatus) :
    (art25ExtensionNoticeDuty.expected a b c).violated = .established ↔
      a = .established ∧ (b = .negated ∨ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art25_extension_notice_violation_negated_iff (a b c : FactStatus) :
    (art25ExtensionNoticeDuty.expected a b c).violated = .negated ↔
      a = .negated ∨ (b = .established ∧ c = .established) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art25_extension_notice_violation_undetermined_iff (a b c : FactStatus) :
    (art25ExtensionNoticeDuty.expected a b c).violated = .undetermined ↔
      (a = .undetermined ∧ ¬(b = .established ∧ c = .established)) ∨
        (a ≠ .negated ∧ ((b = .undetermined ∧ c ≠ .negated) ∨ (b ≠ .negated ∧ c = .undetermined))) := by
  cases a <;> cases b <;> cases c <;> decide

/-- 第29条第2款：冻结存款、汇款的数额应当与违法行为涉及的金额相当；已被其他国家机关依法冻结的，不得重复冻结。 -/
@[legal_model] def art29FreezeAmountAndRepeat :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_057", "2012-01-01"⟩ 29 "2"
        "冻结存款、汇款的数额应当与违法行为涉及的金额相当；已被其他国家机关依法冻结的，不得重复冻结。"
     methods := [.literal]
     conclusion := "冻结存款、汇款的数额与违法行为涉及的金额不相当（`amountProportionate` 明确否定），或者存款、汇款已被其他国家机关依法冻结（`alreadyFrozenByOther` 确认）而行政机关仍实施冻结（`frozeAgain` 确认）时，违反第29条第2款禁止成立；数额相当且不存在重复冻结（已被依法冻结与仍实施冻结任一项明确否定）时，违反否定；无明确否定而仍有未核实项时未定。"
     scopeNote := "只核第29条第2款冻结存款、汇款的数额应当与违法行为涉及的金额相当，以及已被其他国家机关依法冻结的不得重复冻结。`amountProportionate` 为冻结数额与违法行为涉及金额是否相当的判断事实；“已被其他国家机关依法冻结”要求该冻结依法作出，其他国家机关的冻结是否依法由适用者认定。`frozeAgain` 为行政机关针对同一存款、汇款再次实施冻结的事实。第29条第1款冻结主体权限及不得委托义务不在本专题模型范围；第32条冻结期限另设模型。"
     externalFacts := [
       "冻结存款、汇款的数额与违法行为涉及的金额相当的事实（`amountProportionate`）",
       "存款、汇款已被其他国家机关依法冻结的事实（`alreadyFrozenByOther`）",
       "行政机关仍实施冻结即重复冻结的事实（`frozeAgain`）"
     ] },
   fun amountProportionate alreadyFrozenByOther frozeAgain =>
     amountProportionate.not.or (alreadyFrozenByOther.and frozeAgain)⟩

-- `amountProportionate`：冻结数额与违法行为涉及金额相当
-- `alreadyFrozenByOther`：存款、汇款已被其他国家机关依法冻结
-- `frozeAgain`：行政机关仍实施冻结

theorem art29_freeze_iff (a b c : FactStatus) :
    art29FreezeAmountAndRepeat.expected a b c = .established ↔
      a = .negated ∨ (b = .established ∧ c = .established) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art29_freeze_negated_iff (a b c : FactStatus) :
    art29FreezeAmountAndRepeat.expected a b c = .negated ↔
      a = .established ∧ (b = .negated ∨ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art29_freeze_undetermined_iff (a b c : FactStatus) :
    art29FreezeAmountAndRepeat.expected a b c = .undetermined ↔
      (a = .undetermined ∧ (b ≠ .established ∨ c ≠ .established)) ∨
        (a ≠ .negated ∧ ((b = .undetermined ∧ c ≠ .negated) ∨ (b ≠ .negated ∧ c = .undetermined))) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art29_freeze_boundaries :
    art29FreezeAmountAndRepeat.expected .negated .negated .negated = .established ∧
      art29FreezeAmountAndRepeat.expected .established .established .established = .established ∧
      art29FreezeAmountAndRepeat.expected .established .established .negated = .negated ∧
      art29FreezeAmountAndRepeat.expected .established .negated .established = .negated ∧
      art29FreezeAmountAndRepeat.expected .undetermined .negated .negated = .undetermined := by
  decide

theorem art29_freeze_unknown_boundaries :
    art29FreezeAmountAndRepeat.expected .undetermined .negated .negated = .undetermined ∧
      art29FreezeAmountAndRepeat.expected .established .undetermined .negated = .negated ∧
      art29FreezeAmountAndRepeat.expected .established .established .undetermined = .undetermined ∧
      art29FreezeAmountAndRepeat.expected .established .negated .undetermined = .negated := by
  decide

/-- 第32条第1款：自冻结存款、汇款之日起三十日内作出处理决定或者解除冻结决定；情况复杂经负责人批准可以延长且延长期限不超过三十日；法律另有规定的除外。 -/
@[legal_model] def art32FreezeTimeLimit :
    LegalModel (Option Nat → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_057", "2012-01-01"⟩ 32 "1"
        "自冻结存款、汇款之日起三十日内，行政机关应当作出处理决定或者作出解除冻结决定；情况复杂的，经行政机关负责人批准，可以延长，但是延长期限不得超过三十日。法律另有规定的除外。"
     methods := [.literal]
     conclusion := "自冻结存款、汇款之日起至作出处理决定或者解除冻结决定之日的日数（`freezeDays`）超过三十日，且合法延长与法律另有规定两项均明确否定时，违反第32条第1款期限禁止成立；日数不超过三十日，或者合法延长、法律另有规定任一项明确确认时，违反否定；日数超过三十日而合法延长与法律另有规定均未核实且均非明确否定时未定；`freezeDays` 为 none（日数未核实）时未定。"
     scopeNote := "只核第32条第1款自冻结存款、汇款之日起三十日内行政机关应当作出处理决定或者解除冻结决定、情况复杂经行政机关负责人批准可以延长且延长期限不得超过三十日、法律另有规定的除外。`freezeDays` 为自冻结之日起至作出处理决定或者解除冻结决定之日的日数，未核定的填 none。`lawfulExtension` 为复合外部事实：情况复杂、经行政机关负责人批准、延长期限不超过三十日三项同时满足填确认，任一项明确不满足填否定，无否定项而仍有未核实项填未定。`otherLawProvision` 限于法律另有规定（不含行政法规）。第32条第2款延长冻结决定的及时书面告知及说明理由义务另设模型；第29条第2款冻结数额相当与禁止重复冻结另设模型，第29条第1款冻结主体权限不在本模型展开。"
     externalFacts := [
       "自冻结存款、汇款之日起至作出处理决定或者解除冻结决定之日的日数（`freezeDays`；未核定的填 none）",
       "情况复杂、经行政机关负责人批准延长且延长期限不超过三十日三者的复合事实（`lawfulExtension`）",
       "是否存在法律对冻结期限另有规定的情形（`otherLawProvision`）"
     ] },
   fun freezeDays lawfulExtension otherLawProvision =>
     match freezeDays with
     | none => .undetermined
     | some n => if 30 < n then (lawfulExtension.or otherLawProvision).not else .negated⟩

-- `freezeDays`：自冻结存款、汇款之日起至作出处理决定或者解除冻结决定之日的日数
-- `lawfulExtension`：情况复杂、经行政机关负责人批准延长且延长期限不超过三十日
-- `otherLawProvision`：法律另有规定

theorem art32_freeze_spec_none (e o : FactStatus) :
    art32FreezeTimeLimit.expected none e o = .undetermined := by
  rfl

theorem art32_freeze_spec_some (n : Nat) (e o : FactStatus) :
    art32FreezeTimeLimit.expected (some n) e o =
      if 30 < n then (e.or o).not else .negated := by
  rfl

theorem art32_freeze_iff (n : Nat) (e o : FactStatus) :
    art32FreezeTimeLimit.expected (some n) e o = .established ↔
      30 < n ∧ e = .negated ∧ o = .negated := by
  rw [art32_freeze_spec_some]
  by_cases h : 30 < n <;> simp [h, FactStatus.not_eq_established_iff, FactStatus.or_eq_negated_iff]

theorem art32_freeze_negated_iff (n : Nat) (e o : FactStatus) :
    art32FreezeTimeLimit.expected (some n) e o = .negated ↔
      ¬ 30 < n ∨ e = .established ∨ o = .established := by
  rw [art32_freeze_spec_some]
  by_cases h : 30 < n <;> simp [h, FactStatus.not_eq_negated_iff, FactStatus.or_eq_established_iff]

theorem art32_freeze_undetermined_iff (n : Nat) (e o : FactStatus) :
    art32FreezeTimeLimit.expected (some n) e o = .undetermined ↔
      30 < n ∧ ((e = .undetermined ∧ o ≠ .established) ∨ (e ≠ .established ∧ o = .undetermined)) := by
  rw [art32_freeze_spec_some]
  by_cases h : 30 < n <;> simp [h, FactStatus.not_eq_undetermined_iff, FactStatus.or_eq_undetermined_iff]

theorem art32_freeze_boundaries :
    art32FreezeTimeLimit.expected (some 30) .negated .negated = .negated ∧
      art32FreezeTimeLimit.expected (some 31) .negated .negated = .established ∧
      art32FreezeTimeLimit.expected (some 31) .established .negated = .negated ∧
      art32FreezeTimeLimit.expected (some 31) .negated .established = .negated := by
  decide

theorem art32_freeze_unknown_boundaries :
    art32FreezeTimeLimit.expected (some 31) .undetermined .negated = .undetermined ∧
      art32FreezeTimeLimit.expected (some 31) .negated .undetermined = .undetermined ∧
      art32FreezeTimeLimit.expected (some 31) .undetermined .established = .negated ∧
      art32FreezeTimeLimit.expected none .established .negated = .undetermined := by
  decide

/-- 第32条第2款：延长冻结的决定应当及时书面告知当事人，并说明理由。 -/
@[legal_model] structure Art32ExtensionNoticeOutcome where
  /-- 作出延长冻结的决定时，应当及时书面告知当事人并说明理由的义务成立 -/
  dutyApplies : FactStatus
  /-- 延长冻结决定未及时书面告知当事人或者未说明理由 -/
  violated : FactStatus

@[legal_model] def art32ExtensionNoticeDuty :
    LegalModel (FactStatus → FactStatus → FactStatus → Art32ExtensionNoticeOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_057", "2012-01-01"⟩ 32 "2"
        "延长冻结的决定应当及时书面告知当事人，并说明理由。"
     methods := [.literal]
     conclusion := "作出延长冻结的决定（`extensionDecisionMade`）时，及时书面告知当事人（`timelyWrittenNotice`）并说明理由（`reasonsStated`）的义务（`dutyApplies`）成立；义务成立而未及时书面告知当事人或者未说明理由的，违反（`violated`）成立；义务成立而告知或者理由情况未定的，未定；未作出延长冻结决定的，本模型不设该义务。"
     scopeNote := "只核第32条第2款延长冻结决定应当及时书面告知当事人并说明理由的义务。第32条第1款冻结期限另设模型，其中法律另有规定的情形由该模型 `otherLawProvision` 外部事实承载。`extensionDecisionMade` 记录是否作出延长冻结的决定；未作出延长冻结决定时本模型义务不成立。是否及时、是否书面、是否说明理由均作为外部事实提供，不审查理由的实体正确性。"
     externalFacts := [
       "行政机关是否作出延长冻结的决定（`extensionDecisionMade`）",
       "延长冻结决定是否及时书面告知当事人（`timelyWrittenNotice`）",
       "延长冻结决定是否说明理由（`reasonsStated`）"
     ] },
   fun extensionDecisionMade timelyWrittenNotice reasonsStated =>
     let duty := extensionDecisionMade
     { dutyApplies := duty
       violated := duty.and (timelyWrittenNotice.and reasonsStated).not }⟩

-- `extensionDecisionMade`：行政机关作出延长冻结的决定
-- `timelyWrittenNotice`：延长冻结决定及时书面告知当事人
-- `reasonsStated`：延长冻结决定说明理由

theorem art32_extension_notice_duty_iff (a b c : FactStatus) :
    (art32ExtensionNoticeDuty.expected a b c).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art32_extension_notice_duty_negated_iff (a b c : FactStatus) :
    (art32ExtensionNoticeDuty.expected a b c).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art32_extension_notice_duty_undetermined_iff (a b c : FactStatus) :
    (art32ExtensionNoticeDuty.expected a b c).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> cases c <;> decide

theorem art32_extension_notice_violation_iff (a b c : FactStatus) :
    (art32ExtensionNoticeDuty.expected a b c).violated = .established ↔
      a = .established ∧ (b = .negated ∨ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art32_extension_notice_violation_negated_iff (a b c : FactStatus) :
    (art32ExtensionNoticeDuty.expected a b c).violated = .negated ↔
      a = .negated ∨ (b = .established ∧ c = .established) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art32_extension_notice_violation_undetermined_iff (a b c : FactStatus) :
    (art32ExtensionNoticeDuty.expected a b c).violated = .undetermined ↔
      (a = .undetermined ∧ ¬(b = .established ∧ c = .established)) ∨
        (a ≠ .negated ∧ ((b = .undetermined ∧ c ≠ .negated) ∨ (b ≠ .negated ∧ c = .undetermined))) := by
  cases a <;> cases b <;> cases c <;> decide

/-- 第45条第2款：加处罚款或者滞纳金的数额不得超出金钱给付义务的数额。 -/
@[legal_model] def art45SurchargeCap :
    LegalModel (Option Nat → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_057", "2012-01-01"⟩ 45 "2"
        "加处罚款或者滞纳金的数额不得超出金钱给付义务的数额。"
     methods := [.literal]
     conclusion := "金钱给付义务的数额（`principalAmount`）与加处罚款或者滞纳金的数额（`surchargeAmount`）均已确定的，加处罚款或者滞纳金的数额超出金钱给付义务的数额时违反第45条第2款禁止成立，未超出时违反否定；任一数额未提供（none）时未定。"
     scopeNote := "只核第45条第2款加处罚款或者滞纳金的数额不得超出金钱给付义务的数额。`principalAmount` 为金钱给付义务的数额，`surchargeAmount` 为加处罚款或者滞纳金的数额（不含原金钱给付义务本身）；数额以同一币种同一时点的正整数计量，均未核定时填 none。第45条第1款加处罚款、滞纳金的条件及标准告知义务另设模型；执行协议、分期履行等第42条事项不在本模型展开。"
     externalFacts := [
       "金钱给付义务的数额（`principalAmount`；未确定的填 none）",
       "加处罚款或者滞纳金的数额（`surchargeAmount`；未确定的填 none）"
     ] },
   fun principalAmount surchargeAmount =>
     match principalAmount, surchargeAmount with
     | some p, some s => FactStatus.ofBool (p < s)
     | _, _ => .undetermined⟩

-- `principalAmount`：金钱给付义务的数额
-- `surchargeAmount`：加处罚款或者滞纳金的数额

theorem art45_surcharge_spec (p s : Nat) :
    art45SurchargeCap.expected (some p) (some s) = FactStatus.ofBool (p < s) := by
  rfl

theorem art45_surcharge_none_left (s : Option Nat) :
    art45SurchargeCap.expected none s = .undetermined := by
  cases s <;> rfl

theorem art45_surcharge_none_right (p : Option Nat) :
    art45SurchargeCap.expected p none = .undetermined := by
  cases p <;> rfl

theorem art45_surcharge_iff (p s : Nat) :
    art45SurchargeCap.expected (some p) (some s) = .established ↔ p < s := by
  rw [art45_surcharge_spec, FactStatus.ofBool_eq_established_iff]
  simp

theorem art45_surcharge_negated_iff (p s : Nat) :
    art45SurchargeCap.expected (some p) (some s) = .negated ↔ ¬ p < s := by
  rw [art45_surcharge_spec, FactStatus.ofBool_eq_negated_iff]
  simp

theorem art45_surcharge_undetermined_iff (p s : Option Nat) :
    art45SurchargeCap.expected p s = .undetermined ↔ p = none ∨ s = none := by
  cases p with
  | none =>
      rw [art45_surcharge_none_left]
      simp
  | some p =>
      cases s with
      | none =>
          rw [art45_surcharge_none_right]
          simp
      | some s =>
          rw [art45_surcharge_spec]
          cases h : decide (p < s) <;> simp [FactStatus.ofBool]

theorem art45_surcharge_boundaries :
    art45SurchargeCap.expected (some 100) (some 100) = .negated ∧
      art45SurchargeCap.expected (some 100) (some 101) = .established ∧
      art45SurchargeCap.expected (some 100) (some 99) = .negated := by
  decide

theorem art45_surcharge_unknown_boundaries :
    art45SurchargeCap.expected none (some 101) = .undetermined ∧
      art45SurchargeCap.expected (some 100) none = .undetermined := by
  decide

/-- 第45条第1款：行政机关依法作出金钱给付义务的行政决定，当事人逾期不履行的，行政机关可以依法加处罚款或者滞纳金。加处罚款或者滞纳金的标准应当告知当事人。 -/
@[legal_model] structure Art45StandardNoticeOutcome where
  /-- 行政机关加处罚款或者滞纳金时，应当将标准告知当事人的义务成立 -/
  dutyApplies : FactStatus
  /-- 未将加处罚款或者滞纳金的标准告知当事人 -/
  violated : FactStatus

@[legal_model] def art45StandardNoticeDuty :
    LegalModel (FactStatus → FactStatus → Art45StandardNoticeOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_057", "2012-01-01"⟩ 45 "1"
        "行政机关依法作出金钱给付义务的行政决定，当事人逾期不履行的，行政机关可以依法加处罚款或者滞纳金。加处罚款或者滞纳金的标准应当告知当事人。"
     methods := [.literal]
     conclusion := "行政机关加处罚款或者滞纳金（`surchargeImposed`）时，将加处罚款或者滞纳金的标准告知当事人（`standardInformed`）的义务（`dutyApplies`）成立；义务成立而未告知标准的，违反（`violated`）成立；义务成立而是否告知未定的，未定；未加处罚款或者滞纳金的，本模型不设该义务。"
     scopeNote := "只核第45条第1款后句加处罚款或者滞纳金的标准应当告知当事人。前句“当事人逾期不履行的，行政机关可以依法加处罚款或者滞纳金”的法定条件不在本模型展开；`surchargeImposed` 记录行政机关是否已加处罚款或者滞纳金。第45条第2款加处罚款、滞纳金不得超出金钱给付义务数额另设模型；第46条超过三十日经催告仍不履行可将查封、扣押的财物拍卖变卖抵缴不在本模型展开。"
     externalFacts := [
       "行政机关是否加处罚款或者滞纳金（`surchargeImposed`）",
       "行政机关是否将加处罚款或者滞纳金的标准告知当事人（`standardInformed`）"
     ] },
   fun surchargeImposed standardInformed =>
     let duty := surchargeImposed
     { dutyApplies := duty
       violated := duty.and standardInformed.not }⟩

-- `surchargeImposed`：行政机关加处罚款或者滞纳金
-- `standardInformed`：行政机关将加处罚款或者滞纳金的标准告知当事人

theorem art45_notice_duty_iff (a b : FactStatus) :
    (art45StandardNoticeDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art45_notice_duty_negated_iff (a b : FactStatus) :
    (art45StandardNoticeDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art45_notice_duty_undetermined_iff (a b : FactStatus) :
    (art45StandardNoticeDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art45_notice_violation_iff (a b : FactStatus) :
    (art45StandardNoticeDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art45_notice_violation_negated_iff (a b : FactStatus) :
    (art45StandardNoticeDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art45_notice_violation_undetermined_iff (a b : FactStatus) :
    (art45StandardNoticeDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第54条：行政机关申请人民法院强制执行前，应当催告当事人履行义务。催告书送达十日后当事人仍未履行义务的，行政机关可以向所在地有管辖权的人民法院申请强制执行。 -/
@[legal_model] def art54CourtApplication :
    LegalModel (FactStatus → FactStatus → Option Nat → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_057", "2012-01-01"⟩ 54 "1"
        "行政机关申请人民法院强制执行前，应当催告当事人履行义务。催告书送达十日后当事人仍未履行义务的，行政机关可以向所在地有管辖权的人民法院申请强制执行；执行对象是不动产的，向不动产所在地有管辖权的人民法院申请强制执行。"
     methods := [.literal]
     conclusion := "行政机关向人民法院申请强制执行（`appliedToCourt`）时，申请前已催告并送达催告书（`demandServed`）、自催告书送达之日起已满十日（`daysAfterDemand` 不满足即未满十日）、且当事人仍未履行义务（`stillNotPerformed`）三项有任一明确否定时，违反第54条程序要件成立；三项均明确确认时，申请符合程序要件，违反否定；无明确否定而仍有未核实项时未定；未申请强制执行的，违反否定。"
     scopeNote := "只核第54条申请人民法院强制执行前的催告程序与催告书送达十日要件。`daysAfterDemand` 为自催告书送达之日起至申请人民法院强制执行之日的日数（自然日，按送达之日起算至申请之日满十日）；未核定的填 none。`demandServed` 只记录申请前是否催告并送达催告书，`stillNotPerformed` 记录催告书送达十日后当事人是否仍未履行义务。第53条行政机关无行政强制执行权及期限届满之日起三个月内申请不在本模型范围；第53条至第59条的其他程序事项与有管辖权法院的选择不在本模型展开；执行协议、执行和解不在本模型展开。"
     externalFacts := [
       "行政机关是否向人民法院申请强制执行（`appliedToCourt`）",
       "行政机关申请前是否催告当事人履行义务并送达催告书（`demandServed`）",
       "自催告书送达之日起至申请人民法院强制执行之日的日数（`daysAfterDemand`；未核定的填 none）",
       "催告书送达十日后当事人是否仍未履行义务（`stillNotPerformed`）"
     ] },
   fun appliedToCourt demandServed daysAfterDemand stillNotPerformed =>
     let daysOk := match daysAfterDemand with
       | none => .undetermined
       | some n => FactStatus.ofBool (10 ≤ n)
     appliedToCourt.and (demandServed.and (stillNotPerformed.and daysOk)).not⟩

-- `appliedToCourt`：行政机关向人民法院申请强制执行
-- `demandServed`：申请前催告当事人履行义务并送达催告书
-- `daysAfterDemand`：自催告书送达之日起至申请之日的日数
-- `stillNotPerformed`：催告书送达十日后当事人仍未履行义务

theorem art54_spec_none (a b c : FactStatus) :
    art54CourtApplication.expected a b none c =
      a.and (b.and (c.and .undetermined)).not := by
  cases a <;> cases b <;> cases c <;> rfl

theorem art54_spec_some (a b c : FactStatus) (n : Nat) :
    art54CourtApplication.expected a b (some n) c =
      a.and (b.and (c.and (FactStatus.ofBool (10 ≤ n)))).not := by
  cases a <;> cases b <;> cases c <;> rfl

theorem art54_boundaries :
    art54CourtApplication.expected .established .established (some 10) .established = .negated ∧
      art54CourtApplication.expected .established .established (some 9) .established = .established ∧
      art54CourtApplication.expected .established .negated (some 10) .established = .established ∧
      art54CourtApplication.expected .established .established (some 10) .negated = .established ∧
      art54CourtApplication.expected .negated .negated (some 1) .negated = .negated := by
  decide

theorem art54_unknown_boundaries :
    art54CourtApplication.expected .established .established none .established = .undetermined ∧
      art54CourtApplication.expected .established .undetermined (some 10) .established = .undetermined ∧
      art54CourtApplication.expected .established .undetermined (some 10) .undetermined = .undetermined ∧
      art54CourtApplication.expected .established .undetermined (some 1) .established = .established := by
  decide

theorem art54_spec_some_lt (a b c : FactStatus) (n : Nat) (h : ¬ 10 ≤ n) :
    art54CourtApplication.expected a b (some n) c = a := by
  rw [art54_spec_some]
  have hb : FactStatus.ofBool (10 ≤ n) = .negated := by
    simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> cases b <;> cases c <;> rfl

theorem art54_spec_some_ge (a b c : FactStatus) (n : Nat) (h : 10 ≤ n) :
    art54CourtApplication.expected a b (some n) c = a.and (b.and c).not := by
  rw [art54_spec_some]
  have hb : FactStatus.ofBool (10 ≤ n) = .established := by
    simp [FactStatus.ofBool, h]
  rw [hb]
  cases b <;> cases c <;> rfl

theorem art54_iff (a b c : FactStatus) (d : Option Nat) :
    art54CourtApplication.expected a b d c = .established ↔
      a = .established ∧
        (match d with
         | none => b = .negated ∨ c = .negated
         | some n => ¬ 10 ≤ n ∨ b = .negated ∨ c = .negated) := by
  cases d with
  | none =>
      cases a <;> cases b <;> cases c <;> decide
  | some n =>
      by_cases h : 10 ≤ n
      · rw [art54_spec_some_ge _ _ _ _ h]
        simp [h, FactStatus.and_eq_established_iff, FactStatus.not_eq_established_iff,
          FactStatus.and_eq_negated_iff]
      · rw [art54_spec_some_lt _ _ _ _ h]
        simp [h]

theorem art54_negated_iff (a b c : FactStatus) (d : Option Nat) :
    art54CourtApplication.expected a b d c = .negated ↔
      match d with
      | none => a = .negated
      | some n => a = .negated ∨ (10 ≤ n ∧ b = .established ∧ c = .established) := by
  cases d with
  | none =>
      cases a <;> cases b <;> cases c <;> decide
  | some n =>
      by_cases h : 10 ≤ n
      · rw [art54_spec_some_ge _ _ _ _ h]
        simp [h, FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff,
          FactStatus.and_eq_established_iff]
      · rw [art54_spec_some_lt _ _ _ _ h]
        simp [h]

theorem art54_undetermined_iff (a b c : FactStatus) (d : Option Nat) :
    art54CourtApplication.expected a b d c = .undetermined ↔
      match d with
      | none => a = .undetermined ∨ (a = .established ∧ b ≠ .negated ∧ c ≠ .negated)
      | some n =>
          if 10 ≤ n then
            (a = .undetermined ∧ ¬(b = .established ∧ c = .established)) ∨
              (a = .established ∧ b ≠ .negated ∧ c ≠ .negated ∧ ¬(b = .established ∧ c = .established))
          else a = .undetermined := by
  cases d with
  | none =>
      cases a <;> cases b <;> cases c <;> decide
  | some n =>
      by_cases h : 10 ≤ n
      · rw [art54_spec_some_ge _ _ _ _ h]
        simp only [h]
        cases a <;> cases b <;> cases c <;> decide
      · rw [art54_spec_some_lt _ _ _ _ h]
        simp [h]

end CnLaw.Semantics.Administrative.Enforcement.SeizureFreezeDeadlines
