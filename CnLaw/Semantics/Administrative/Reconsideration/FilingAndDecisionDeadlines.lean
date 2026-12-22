import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

namespace CnLaw.Semantics.Administrative.Reconsideration.FilingAndDecisionDeadlines

open CnLaw.Organization

/-!
# 行政复议法：申请期限、受理拟制、补正失权与审理期限

《中华人民共和国行政复议法》（cn_04_036）第二十条、第三十条、第三十一条、第六十二条。
形式化行政复议申请的六十日申请期限、审查期限届满未作不予受理决定视为受理、
无正当理由逾期不补正视为放弃申请，以及普通程序和简易程序的审理期限。
-/

/-- 第20条第1款：自知道或者应当知道行政行为之日起六十日内提出行政复议申请（法律规定的申请期限超过六十日的除外）。 -/
@[legal_model] def art20FilingPeriod :
    LegalModel (Option Nat → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_036", "2024-01-01"⟩ 20 "1"
        "公民、法人或者其他组织认为行政行为侵犯其合法权益的，可以自知道或者应当知道该行政行为之日起六十日内提出行政复议申请；但是法律规定的申请期限超过六十日的除外。"
     methods := [.literal]
     conclusion := "自知道或者应当知道行政行为之日起到申请行政复议的天数（`filingDays`）不超过六十日的，申请在法定申请期限内提出成立；超过六十日的，只有法律规定的申请期限超过六十日且申请在该法定期限内提出（`longerStatutoryPeriodAndTimely`）才成立，该事实被否定的否定，该事实待核的待核；天数未核定为 `none` 时待核。"
     scopeNote := "只核第20条第1款六十日申请期限。因不可抗力或者其他正当理由耽误法定申请期限的自障碍消除之日起继续计算由第20条第2款规定，未告知申请行政复议权利、行政复议机关和申请期限的一年上限由第20条第3款规定，均不在本模型展开；`longerStatutoryPeriodAndTimely` 为复合外部事实，须同时包含法律规定的申请期限超过六十日且申请人已在该更长期限内提出申请。"
     externalFacts := [
       "自知道或者应当知道行政行为之日起到申请行政复议的天数（`filingDays`）",
       "法律规定的申请期限是否超过六十日且申请已在该法定期限内提出（`longerStatutoryPeriodAndTimely`）"
     ] },
   fun filingDays longerStatutoryPeriodAndTimely =>
     match filingDays with
     | none => .undetermined
     | some n => if 60 < n then longerStatutoryPeriodAndTimely else .established⟩

theorem art20_filing_spec_none (a : FactStatus) :
    art20FilingPeriod.expected none a = .undetermined := rfl

theorem art20_filing_spec_some (n : Nat) (a : FactStatus) :
    art20FilingPeriod.expected (some n) a =
      if 60 < n then a else .established := rfl

theorem art20_filing_iff (d : Option Nat) (a : FactStatus) :
    art20FilingPeriod.expected d a = .established ↔
      match d with
      | none => False
      | some n => ¬ 60 < n ∨ a = .established := by
  cases d with
  | none => simp [art20_filing_spec_none]
  | some n =>
      rw [art20_filing_spec_some]
      by_cases h : 60 < n <;> simp [h]

theorem art20_filing_negated_iff (d : Option Nat) (a : FactStatus) :
    art20FilingPeriod.expected d a = .negated ↔
      match d with
      | none => False
      | some n => 60 < n ∧ a = .negated := by
  cases d with
  | none => simp [art20_filing_spec_none]
  | some n =>
      rw [art20_filing_spec_some]
      by_cases h : 60 < n <;> simp [h]

theorem art20_filing_undetermined_iff (d : Option Nat) (a : FactStatus) :
    art20FilingPeriod.expected d a = .undetermined ↔
      match d with
      | none => True
      | some n => 60 < n ∧ a = .undetermined := by
  cases d with
  | none => simp [art20_filing_spec_none]
  | some n =>
      rw [art20_filing_spec_some]
      by_cases h : 60 < n <;> simp [h]

theorem art20_filing_boundaries :
    art20FilingPeriod.expected (some 60) .negated = .established ∧
      art20FilingPeriod.expected (some 0) .negated = .established ∧
      art20FilingPeriod.expected (some 61) .established = .established ∧
      art20FilingPeriod.expected (some 61) .negated = .negated := by
  decide

theorem art20_filing_unknown_boundaries :
    art20FilingPeriod.expected none .established = .undetermined ∧
      art20FilingPeriod.expected (some 61) .undetermined = .undetermined ∧
      art20FilingPeriod.expected (some 60) .undetermined = .established := by
  decide

/-- 第30条第3款：行政复议申请审查期限届满未作出不予受理决定的，审查期限届满之日起视为受理。 -/
@[legal_model] def art30DeemedAcceptance :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_036", "2024-01-01"⟩ 30 "3"
        "行政复议申请的审查期限届满，行政复议机关未作出不予受理决定的，审查期限届满之日起视为受理。"
     methods := [.literal]
     conclusion := "行政复议申请的审查期限届满（`reviewPeriodExpired`）且行政复议机关未作出不予受理决定（`nonAcceptanceDecisionMade` 被否定）的，视为受理成立；审查期限届满前不成立；已作出不予受理决定的，不视为受理；届满或者是否作出不予受理决定待核的，按照适用条件得待核。"
     scopeNote := "只核第30条第3款审查期限届满未作不予受理决定视为受理的拟制效果。第30条第1款五日内审查、第30条第2款不予受理决定说明理由及告知有管辖权机关的义务不在本模型展开；第30条所称审查期限的具体天数见该条第1款。`reviewPeriodExpired`、`nonAcceptanceDecisionMade` 均由外部事实提供。"
     externalFacts := [
       "行政复议申请的审查期限是否已经届满（`reviewPeriodExpired`）",
       "行政复议机关是否作出不予受理决定（`nonAcceptanceDecisionMade`）"
     ] },
   fun reviewPeriodExpired nonAcceptanceDecisionMade =>
     reviewPeriodExpired.and nonAcceptanceDecisionMade.not⟩

theorem art30_deemed_acceptance_iff (a b : FactStatus) :
    art30DeemedAcceptance.expected a b = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art30_deemed_acceptance_negated_iff (a b : FactStatus) :
    art30DeemedAcceptance.expected a b = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art30_deemed_acceptance_undetermined_iff (a b : FactStatus) :
    art30DeemedAcceptance.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art30_deemed_acceptance_boundaries :
    art30DeemedAcceptance.expected .established .negated = .established ∧
      art30DeemedAcceptance.expected .established .established = .negated ∧
      art30DeemedAcceptance.expected .negated .negated = .negated := by
  decide

theorem art30_deemed_acceptance_unknown_boundaries :
    art30DeemedAcceptance.expected .undetermined .negated = .undetermined ∧
      art30DeemedAcceptance.expected .established .undetermined = .undetermined ∧
      art30DeemedAcceptance.expected .undetermined .established = .negated := by
  decide

/-- 第31条第2款、第3款：无正当理由逾期不补正视为申请人放弃行政复议申请。 -/
@[legal_model] def art31DeemedAbandonment :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_036", "2024-01-01"⟩ 31 "2"
        "申请人应当自收到补正通知之日起十日内提交补正材料。有正当理由不能按期补正的，行政复议机关可以延长合理的补正期限。无正当理由逾期不补正的，视为申请人放弃行政复议申请，并记录在案。"
     methods := [.literal]
     conclusion := "申请人收到补正通知（`correctionNoticeReceived`）、未在十日内提交补正材料（`correctionSubmittedInTime` 被否定）且无正当理由或者行政复议机关未延长合理补正期限（`extendedOrJustifiedReason` 被否定）的，视为申请人放弃行政复议申请成立；未收到补正通知、已在十日内提交补正材料或者有正当理由/已延长补正期限的，视为放弃否定。"
     scopeNote := "只核第31条第2款、第3款无正当理由逾期不补正视为放弃行政复议申请的效果。第31条第1款五日内书面通知补正、一次性载明需要补正的事项以及第31条第3款收到补正材料后依照第30条处理不在本模型展开。`extendedOrJustifiedReason` 为复合外部事实，同时涵盖有正当理由不能按期补正以及行政复议机关延长合理补正期限。"
     externalFacts := [
       "申请人是否收到补正通知（`correctionNoticeReceived`）",
       "申请人是否在收到补正通知之日起十日内提交补正材料（`correctionSubmittedInTime`）",
       "申请人是否有正当理由不能按期补正或者行政复议机关是否延长合理补正期限（`extendedOrJustifiedReason`）"
     ] },
   fun correctionNoticeReceived correctionSubmittedInTime extendedOrJustifiedReason =>
     correctionNoticeReceived.and (correctionSubmittedInTime.not.and extendedOrJustifiedReason.not)⟩

theorem art31_deemed_abandonment_iff (a b c : FactStatus) :
    art31DeemedAbandonment.expected a b c = .established ↔
      a = .established ∧ b = .negated ∧ c = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art31_deemed_abandonment_negated_iff (a b c : FactStatus) :
    art31DeemedAbandonment.expected a b c = .negated ↔
      a = .negated ∨ b = .established ∨ c = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art31_deemed_abandonment_undetermined_iff (a b c : FactStatus) :
    art31DeemedAbandonment.expected a b c = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established ∧ c ≠ .established) ∨
        (a ≠ .negated ∧ ((b = .undetermined ∧ c ≠ .established) ∨
          (b ≠ .established ∧ c = .undetermined))) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art31_deemed_abandonment_boundaries :
    art31DeemedAbandonment.expected .established .negated .negated = .established ∧
      art31DeemedAbandonment.expected .established .established .negated = .negated ∧
      art31DeemedAbandonment.expected .negated .negated .negated = .negated ∧
      art31DeemedAbandonment.expected .established .negated .established = .negated := by
  decide

theorem art31_deemed_abandonment_unknown_boundaries :
    art31DeemedAbandonment.expected .undetermined .negated .negated = .undetermined ∧
      art31DeemedAbandonment.expected .established .undetermined .negated = .undetermined ∧
      art31DeemedAbandonment.expected .established .negated .undetermined = .undetermined := by
  decide

/-- 第62条第1款：普通程序审理的行政复议案件应当自受理申请之日起六十日内作出决定，经批准可以延长，最多不超过三十日。 -/
@[legal_model] def art62OrdinaryDecisionDeadline :
    LegalModel (Option Nat → Option Nat → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_036", "2024-01-01"⟩ 62 "1"
        "适用普通程序审理的行政复议案件，行政复议机关应当自受理申请之日起六十日内作出行政复议决定；但是法律规定的行政复议期限少于六十日的除外。情况复杂，不能在规定期限内作出行政复议决定的，经行政复议机构的负责人批准，可以适当延长，并书面告知当事人；但是延长期限最多不得超过三十日。"
     methods := [.literal]
     conclusion := "适用普通程序审理的行政复议案件，自受理申请之日起的审理天数（`decisionDays`）超过法定基准期限（`shorterStatutoryLimitDays` 为 `none` 时按六十日，为 `some m` 时按该较短的法律规定期限）的，只有存在经行政复议机构负责人批准、延长不超过三十日且已书面告知当事人的延长（`lawfulExtension`）才排除违法，否则违法成立；法定基准期限内违法的否定；审理天数未核定为 `none` 时待核。"
     scopeNote := "只核第62条第1款普通程序审理期限。`shorterStatutoryLimitDays` 仅在法律规定的行政复议期限少于六十日时提供该较短期限（按日计），否则提供 `none` 按六十日；`lawfulExtension` 为复合外部事实，须同时包含经行政复议机构负责人批准、延长不超过三十日并书面告知当事人。简易程序审理期限由第62条第2款另设模型。"
     externalFacts := [
       "自受理申请之日起到作出行政复议决定的天数（`decisionDays`）",
       "法律规定的行政复议期限少于六十日时的该较短期限天数（`shorterStatutoryLimitDays`）",
       "是否经行政复议机构负责人批准延长不超过三十日并书面告知当事人（`lawfulExtension`）"
     ] },
   fun decisionDays shorterStatutoryLimitDays lawfulExtension =>
     match decisionDays with
     | none => .undetermined
     | some n =>
         match shorterStatutoryLimitDays with
         | some m => if m < n then lawfulExtension.not else .negated
         | none => if 60 < n then lawfulExtension.not else .negated⟩

theorem art62_ordinary_spec_none (s : Option Nat) (a : FactStatus) :
    art62OrdinaryDecisionDeadline.expected none s a = .undetermined := rfl

theorem art62_ordinary_spec_some (n : Nat) (s : Option Nat) (a : FactStatus) :
    art62OrdinaryDecisionDeadline.expected (some n) s a =
      match s with
      | some m => if m < n then a.not else .negated
      | none => if 60 < n then a.not else .negated := rfl

theorem art62_ordinary_iff (d : Option Nat) (s : Option Nat) (a : FactStatus) :
    art62OrdinaryDecisionDeadline.expected d s a = .established ↔
      match d with
      | none => False
      | some n =>
          match s with
          | some m => m < n ∧ a = .negated
          | none => 60 < n ∧ a = .negated := by
  cases d with
  | none => simp [art62_ordinary_spec_none]
  | some n =>
      rw [art62_ordinary_spec_some]
      cases s with
      | none =>
          by_cases h : 60 < n
          · simp [h, FactStatus.not_eq_established_iff]
          · simp [h]
      | some m =>
          by_cases h : m < n
          · simp [h, FactStatus.not_eq_established_iff]
          · simp [h]

theorem art62_ordinary_negated_iff (d : Option Nat) (s : Option Nat) (a : FactStatus) :
    art62OrdinaryDecisionDeadline.expected d s a = .negated ↔
      match d with
      | none => False
      | some n =>
          match s with
          | some m => ¬ m < n ∨ a = .established
          | none => ¬ 60 < n ∨ a = .established := by
  cases d with
  | none => simp [art62_ordinary_spec_none]
  | some n =>
      rw [art62_ordinary_spec_some]
      cases s with
      | none =>
          by_cases h : 60 < n
          · simp [h, FactStatus.not_eq_negated_iff]
          · simp [h]
      | some m =>
          by_cases h : m < n
          · simp [h, FactStatus.not_eq_negated_iff]
          · simp [h]

theorem art62_ordinary_undetermined_iff (d : Option Nat) (s : Option Nat) (a : FactStatus) :
    art62OrdinaryDecisionDeadline.expected d s a = .undetermined ↔
      match d with
      | none => True
      | some n =>
          match s with
          | some m => m < n ∧ a = .undetermined
          | none => 60 < n ∧ a = .undetermined := by
  cases d with
  | none => simp [art62_ordinary_spec_none]
  | some n =>
      rw [art62_ordinary_spec_some]
      cases s with
      | none =>
          by_cases h : 60 < n
          · simp [h, FactStatus.not_eq_undetermined_iff]
          · simp [h]
      | some m =>
          by_cases h : m < n
          · simp [h, FactStatus.not_eq_undetermined_iff]
          · simp [h]

theorem art62_ordinary_boundaries :
    art62OrdinaryDecisionDeadline.expected (some 60) none .negated = .negated ∧
      art62OrdinaryDecisionDeadline.expected (some 61) none .established = .negated ∧
      art62OrdinaryDecisionDeadline.expected (some 61) none .negated = .established ∧
      art62OrdinaryDecisionDeadline.expected (some 90) none .established = .negated ∧
      art62OrdinaryDecisionDeadline.expected (some 30) (some 30) .negated = .negated ∧
      art62OrdinaryDecisionDeadline.expected (some 31) (some 30) .negated = .established := by
  decide

theorem art62_ordinary_unknown_boundaries :
    art62OrdinaryDecisionDeadline.expected none none .negated = .undetermined ∧
      art62OrdinaryDecisionDeadline.expected (some 61) none .undetermined = .undetermined ∧
      art62OrdinaryDecisionDeadline.expected (some 60) none .undetermined = .negated := by
  decide

/-- 第62条第2款：适用简易程序审理的行政复议案件应当自受理申请之日起三十日内作出行政复议决定。 -/
@[legal_model] def art62SimplifiedDecisionDeadline :
    LegalModel (Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_036", "2024-01-01"⟩ 62 "2"
        "适用简易程序审理的行政复议案件，行政复议机关应当自受理申请之日起三十日内作出行政复议决定。"
     methods := [.literal]
     conclusion := "适用简易程序审理的行政复议案件，自受理申请之日起的审理天数（`decisionDays`）超过三十日的，违反成立；三十日以内违法的否定；审理天数未核定为 `none` 时待核。"
     scopeNote := "只核第62条第2款简易程序三十日审理期限。本款没有延长规定，故不设延长参数；案件是否适用简易程序属于背景事实，不在模型内判定。"
     externalFacts := [
       "自受理申请之日起到作出行政复议决定的天数（`decisionDays`）"
     ] },
   fun decisionDays =>
     match decisionDays with
     | none => .undetermined
     | some n => if 30 < n then .established else .negated⟩

theorem art62_simplified_spec_none :
    art62SimplifiedDecisionDeadline.expected none = .undetermined := rfl

theorem art62_simplified_spec_some (n : Nat) :
    art62SimplifiedDecisionDeadline.expected (some n) =
      if 30 < n then .established else .negated := rfl

theorem art62_simplified_iff (d : Option Nat) :
    art62SimplifiedDecisionDeadline.expected d = .established ↔
      match d with
      | none => False
      | some n => 30 < n := by
  cases d with
  | none => simp [art62_simplified_spec_none]
  | some n =>
      rw [art62_simplified_spec_some]
      by_cases h : 30 < n <;> simp [h]

theorem art62_simplified_negated_iff (d : Option Nat) :
    art62SimplifiedDecisionDeadline.expected d = .negated ↔
      match d with
      | none => False
      | some n => ¬ 30 < n := by
  cases d with
  | none => simp [art62_simplified_spec_none]
  | some n =>
      rw [art62_simplified_spec_some]
      by_cases h : 30 < n <;> simp [h]

theorem art62_simplified_undetermined_iff (d : Option Nat) :
    art62SimplifiedDecisionDeadline.expected d = .undetermined ↔ d = none := by
  cases d with
  | none => simp [art62_simplified_spec_none]
  | some n =>
      rw [art62_simplified_spec_some]
      by_cases h : 30 < n <;> simp [h]

theorem art62_simplified_boundaries :
    art62SimplifiedDecisionDeadline.expected (some 30) = .negated ∧
      art62SimplifiedDecisionDeadline.expected (some 31) = .established := by
  decide

theorem art62_simplified_unknown_boundaries :
    art62SimplifiedDecisionDeadline.expected none = .undetermined := rfl

end CnLaw.Semantics.Administrative.Reconsideration.FilingAndDecisionDeadlines
