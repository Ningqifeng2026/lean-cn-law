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

/-- 第31条第2款、第3款：按当前有效届满日判断逾期，无正当理由逾期不补正视为申请人放弃行政复议申请。 -/
@[legal_model] def art31DeemedAbandonment :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_036", "2024-01-01"⟩ 31 "2"
        "申请人应当自收到补正通知之日起十日内提交补正材料。有正当理由不能按期补正的，行政复议机关可以延长合理的补正期限。无正当理由逾期不补正的，视为申请人放弃行政复议申请，并记录在案。"
     methods := [.literal]
     conclusion := "申请人收到补正通知（`correctionNoticeReceived`）、按当前有效届满日已经届满（`currentDeadlineExpired`，原十个工作日或者行政复议机关延长的合理期限届满）、未在有效届满前提交补正材料（`correctionSubmittedBeforeDeadline` 被否定）且对本次逾期无正当理由（`justifiedReasonForThisDelay` 被否定）的，视为申请人放弃行政复议申请成立；未收到补正通知、尚未届满、届满前已补正，或者对本次逾期有正当理由的，视为放弃否定；无明确否定而仍有未核实项时未定。"
     scopeNote := "只核第31条第2款、第3款按当前有效届满日判断的无正当理由逾期不补正视为放弃行政复议申请的效果。第31条第1款五日内书面通知补正、一次性载明需要补正的事项以及第31条第3款收到补正材料后依照第30条处理不在本模型展开。`currentDeadlineExpired` 指按原十个工作日（第31条第2款，按第88条十日以内期限为工作日，不含法定休假日）或者行政复议机关有正当理由时延长的合理补正期限计算出的当前有效届满日是否已经届满，已包含历史延长；`justifiedReasonForThisDelay` 只针对本次逾期是否有正当理由，已获历史延长不再作为本次逾期的正当理由。`correctionSubmittedBeforeDeadline` 指是否在有效届满日届满前提交补正材料。"
     externalFacts := [
       "申请人是否收到补正通知（`correctionNoticeReceived`）",
       "按原十个工作日或者行政复议机关延长的合理补正期限计算的当前有效届满日是否已经届满（`currentDeadlineExpired`）",
       "申请人是否在有效届满日前提交补正材料（`correctionSubmittedBeforeDeadline`）",
       "申请人对本次逾期是否仍有正当理由（`justifiedReasonForThisDelay`）"
     ] },
   fun correctionNoticeReceived currentDeadlineExpired correctionSubmittedBeforeDeadline justifiedReasonForThisDelay =>
     correctionNoticeReceived.and
       (currentDeadlineExpired.and
         (correctionSubmittedBeforeDeadline.not.and justifiedReasonForThisDelay.not))⟩

theorem art31_deemed_abandonment_iff (a b c d : FactStatus) :
    art31DeemedAbandonment.expected a b c d = .established ↔
      a = .established ∧ b = .established ∧ c = .negated ∧ d = .negated := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art31_deemed_abandonment_negated_iff (a b c d : FactStatus) :
    art31DeemedAbandonment.expected a b c d = .negated ↔
      a = .negated ∨ b = .negated ∨ c = .established ∨ d = .established := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art31_deemed_abandonment_undetermined_iff (a b c d : FactStatus) :
    art31DeemedAbandonment.expected a b c d = .undetermined ↔
      a ≠ .negated ∧ b ≠ .negated ∧ c ≠ .established ∧ d ≠ .established ∧
        (a = .undetermined ∨ b = .undetermined ∨ c = .undetermined ∨ d = .undetermined) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art31_deemed_abandonment_boundaries :
    art31DeemedAbandonment.expected .established .negated .negated .negated = .negated ∧
      art31DeemedAbandonment.expected .established .established .established .negated = .negated ∧
      art31DeemedAbandonment.expected .established .established .negated .negated = .established ∧
      art31DeemedAbandonment.expected .established .established .negated .undetermined = .undetermined ∧
      art31DeemedAbandonment.expected .negated .established .negated .negated = .negated := by
  decide

theorem art31_deemed_abandonment_unknown_boundaries :
    art31DeemedAbandonment.expected .undetermined .established .negated .negated = .undetermined ∧
      art31DeemedAbandonment.expected .established .undetermined .negated .negated = .undetermined ∧
      art31DeemedAbandonment.expected .established .established .undetermined .negated = .undetermined ∧
      art31DeemedAbandonment.expected .established .undetermined .established .negated = .negated ∧
      art31DeemedAbandonment.expected .established .undetermined .negated .established = .negated := by
  decide

/-- 第62条第1款：普通程序审理的行政复议案件应当自受理申请之日起六十日内作出决定（法律规定少于六十日的除外），情况复杂不能按期决定的经行政复议机构负责人批准并书面告知当事人可以适当延长，最多不超过三十日。 -/
@[legal_model] def art62OrdinaryDecisionDeadline :
    LegalModel (Option Nat → Option Nat → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_036", "2024-01-01"⟩ 62 "1"
        "适用普通程序审理的行政复议案件，行政复议机关应当自受理申请之日起六十日内作出行政复议决定；但是法律规定的行政复议期限少于六十日的除外。情况复杂，不能在规定期限内作出行政复议决定的，经行政复议机构的负责人批准，可以适当延长，并书面告知当事人；但是延长期限最多不得超过三十日。"
     methods := [.literal]
     conclusion := "适用普通程序审理的行政复议案件，自受理申请之日起的审理天数（`decisionDays`）超过法定基准期限（`shorterStatutoryLimitDays` 为 `none` 时按六十日，为 `some m` 时按该较短的法律规定期限）时，按已获批准并书面告知当事人的实际延长日数（`approvedExtensionDays`，最多按三十日计；未获批准或者未书面告知填 some 0，批准与告知情况或者日数未核定填 none）核算届满点：超过基准期限加实际延长日数的，违法成立，未超过的违法否定；延长日数未核定时，基准期限以上至基准期限加三十日（法定最晚届满点）之间未定，超过基准期限加三十日的违法成立；`decisionDays` 为 none 时未定。"
     scopeNote := "只核第62条第1款普通程序审理期限。`shorterStatutoryLimitDays` 仅在法律规定的行政复议期限少于六十日时提供该较短期限（按日计），否则提供 none 按六十日；`approvedExtensionDays` 为经行政复议机构负责人批准并书面告知当事人的实际延长日数（未获批准或者未书面告知填 some 0，未核定的填 none）；延长以情况复杂、不能在规定期限内作出行政复议决定为条件，该条件由批准事实体现；依本条延长最多不得超过三十日，模型按实际延长日数与三十日的较小值核算届满点，超过三十日的延长不产生合法延期效果。简易程序审理期限由第62条第2款另设模型。"
     externalFacts := [
       "自受理申请之日起到作出行政复议决定的天数（`decisionDays`；未核定的填 none）",
       "法律规定的行政复议期限少于六十日时的该较短期限天数（`shorterStatutoryLimitDays`；无较短期限的填 none）",
       "经行政复议机构负责人批准并书面告知当事人的实际延长日数（`approvedExtensionDays`；未获批准或者未书面告知填 some 0，未核定的填 none）"
     ] },
   fun decisionDays shorterStatutoryLimitDays approvedExtensionDays =>
     match decisionDays with
     | none => .undetermined
     | some n =>
       let base : Nat := match shorterStatutoryLimitDays with
         | some m => m
         | none => 60
       match approvedExtensionDays with
       | some k => FactStatus.ofBool (base + Nat.min k 30 < n)
       | none =>
         if n ≤ base then .negated
         else if base + 30 < n then .established
         else .undetermined⟩

-- `decisionDays`：自受理申请之日起到作出行政复议决定的天数
-- `shorterStatutoryLimitDays`：法律规定的行政复议期限少于六十日时的该较短期限（按日计）；无则 none 按六十日
-- `approvedExtensionDays`：经行政复议机构负责人批准并书面告知当事人的实际延长日数（未获批准或者未书面告知填 some 0，未核定的填 none）

theorem art62_ordinary_spec_none (s e : Option Nat) :
    art62OrdinaryDecisionDeadline.expected none s e = .undetermined := by
  rfl

theorem art62_ordinary_spec_some_ext (n : Nat) (s : Option Nat) (k : Nat) :
    art62OrdinaryDecisionDeadline.expected (some n) s (some k) =
      FactStatus.ofBool
        ((match s with | some m => m | none => 60) + Nat.min k 30 < n) := by
  rfl

theorem art62_ordinary_spec_some_noext (n : Nat) (s : Option Nat) :
    art62OrdinaryDecisionDeadline.expected (some n) s none =
      if n ≤ (match s with | some m => m | none => 60) then .negated
      else if (match s with | some m => m | none => 60) + 30 < n then .established
      else .undetermined := by
  rfl

theorem art62_ordinary_iff (n : Nat) (s : Option Nat) (e : Option Nat) :
    art62OrdinaryDecisionDeadline.expected (some n) s e = .established ↔
      match e with
      | some k => (match s with | some m => m | none => 60) + Nat.min k 30 < n
      | none => (match s with | some m => m | none => 60) + 30 < n := by
  cases s with
  | none =>
      cases e with
      | none =>
          rw [art62_ordinary_spec_some_noext]
          by_cases h1 : n ≤ 60
          · have h2 : ¬ 60 + 30 < n := by omega
            simp [h1, h2]
          · by_cases h2 : 60 + 30 < n <;> simp [h1, h2]
      | some k =>
          rw [art62_ordinary_spec_some_ext, FactStatus.ofBool_eq_established_iff]
          simp
  | some m =>
      cases e with
      | none =>
          rw [art62_ordinary_spec_some_noext]
          by_cases h1 : n ≤ m
          · have h2 : ¬ m + 30 < n := by omega
            simp [h1, h2]
          · by_cases h2 : m + 30 < n <;> simp [h1, h2]
      | some k =>
          rw [art62_ordinary_spec_some_ext, FactStatus.ofBool_eq_established_iff]
          simp

theorem art62_ordinary_negated_iff (n : Nat) (s : Option Nat) (e : Option Nat) :
    art62OrdinaryDecisionDeadline.expected (some n) s e = .negated ↔
      match e with
      | some k => n ≤ (match s with | some m => m | none => 60) + Nat.min k 30
      | none => n ≤ (match s with | some m => m | none => 60) := by
  cases s with
  | none =>
      cases e with
      | none =>
          rw [art62_ordinary_spec_some_noext]
          by_cases h1 : n ≤ 60
          · simp [h1]
          · by_cases h2 : 60 + 30 < n <;> simp [h1, h2]
      | some k =>
          rw [art62_ordinary_spec_some_ext, FactStatus.ofBool_eq_negated_iff]
          simp [Nat.not_lt]
  | some m =>
      cases e with
      | none =>
          rw [art62_ordinary_spec_some_noext]
          by_cases h1 : n ≤ m
          · simp [h1]
          · by_cases h2 : m + 30 < n <;> simp [h1, h2]
      | some k =>
          rw [art62_ordinary_spec_some_ext, FactStatus.ofBool_eq_negated_iff]
          simp [Nat.not_lt]

theorem art62_ordinary_undetermined_iff (n : Nat) (s : Option Nat) (e : Option Nat) :
    art62OrdinaryDecisionDeadline.expected (some n) s e = .undetermined ↔
      match e with
      | some _k => False
      | none => (match s with | some m => m | none => 60) < n ∧
          ¬ (match s with | some m => m | none => 60) + 30 < n := by
  cases s with
  | none =>
      cases e with
      | none =>
          rw [art62_ordinary_spec_some_noext]
          by_cases h1 : n ≤ 60
          · simp [h1] <;> omega
          · by_cases h2 : 60 + 30 < n <;> simp [h1, h2] <;> omega
      | some k =>
          rw [art62_ordinary_spec_some_ext]
          simp [FactStatus.ofBool_ne_undetermined]
  | some m =>
      cases e with
      | none =>
          rw [art62_ordinary_spec_some_noext]
          by_cases h1 : n ≤ m
          · simp [h1] <;> omega
          · by_cases h2 : m + 30 < n <;> simp [h1, h2] <;> omega
      | some k =>
          rw [art62_ordinary_spec_some_ext]
          simp [FactStatus.ofBool_ne_undetermined]

theorem art62_ordinary_boundaries :
    art62OrdinaryDecisionDeadline.expected (some 60) none none = .negated ∧
      art62OrdinaryDecisionDeadline.expected (some 61) none none = .undetermined ∧
      art62OrdinaryDecisionDeadline.expected (some 90) none none = .undetermined ∧
      art62OrdinaryDecisionDeadline.expected (some 91) none none = .established ∧
      art62OrdinaryDecisionDeadline.expected (some 60) none (some 0) = .negated ∧
      art62OrdinaryDecisionDeadline.expected (some 61) none (some 0) = .established ∧
      art62OrdinaryDecisionDeadline.expected (some 90) none (some 30) = .negated ∧
      art62OrdinaryDecisionDeadline.expected (some 91) none (some 30) = .established ∧
      art62OrdinaryDecisionDeadline.expected (some 75) none (some 15) = .negated ∧
      art62OrdinaryDecisionDeadline.expected (some 76) none (some 15) = .established ∧
      art62OrdinaryDecisionDeadline.expected (some 40) (some 40) none = .negated ∧
      art62OrdinaryDecisionDeadline.expected (some 41) (some 40) (some 0) = .established ∧
      art62OrdinaryDecisionDeadline.expected (some 70) (some 40) (some 30) = .negated ∧
      art62OrdinaryDecisionDeadline.expected (some 71) (some 40) (some 30) = .established := by
  decide

theorem art62_ordinary_unknown_boundaries :
    art62OrdinaryDecisionDeadline.expected none none none = .undetermined ∧
      art62OrdinaryDecisionDeadline.expected (some 61) none none = .undetermined ∧
      art62OrdinaryDecisionDeadline.expected (some 41) (some 40) none = .undetermined ∧
      art62OrdinaryDecisionDeadline.expected (some 70) (some 40) none = .undetermined ∧
      art62OrdinaryDecisionDeadline.expected (some 71) (some 40) none = .established ∧
      art62OrdinaryDecisionDeadline.expected (some 71) (some 40) (some 30) = .established := by
  decide

theorem art62_ordinary_beyond_max (n : Nat) (s : Option Nat) (e : Option Nat)
    (h : (match s with | some m => m | none => 60) + 30 < n) :
    art62OrdinaryDecisionDeadline.expected (some n) s e = .established := by
  cases s with
  | none =>
      dsimp only at h
      cases e with
      | none =>
          rw [art62_ordinary_spec_some_noext]
          dsimp only
          have h1 : ¬ n ≤ 60 := by omega
          simp [h1, h]
      | some k =>
          rw [art62_ordinary_spec_some_ext, FactStatus.ofBool_eq_established_iff]
          dsimp only
          have hmin : Nat.min k 30 ≤ 30 := by
            by_cases hk : k ≤ 30 <;> simp [Nat.min_def, hk]
          simp [show 60 + Nat.min k 30 < n by omega]
  | some m =>
      dsimp only at h
      cases e with
      | none =>
          rw [art62_ordinary_spec_some_noext]
          dsimp only
          have h1 : ¬ n ≤ m := by omega
          simp [h1, h]
      | some k =>
          rw [art62_ordinary_spec_some_ext, FactStatus.ofBool_eq_established_iff]
          dsimp only
          have hmin : Nat.min k 30 ≤ 30 := by
            by_cases hk : k ≤ 30 <;> simp [Nat.min_def, hk]
          simp [show m + Nat.min k 30 < n by omega]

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
