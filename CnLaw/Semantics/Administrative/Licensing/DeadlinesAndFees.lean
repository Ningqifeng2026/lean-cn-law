import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

namespace CnLaw.Semantics.Administrative.Licensing.DeadlinesAndFees

open CnLaw.Organization

/-!
# 行政许可法：许可期限、延续与收费

《中华人民共和国行政许可法》（cn_04_043）第四十二条至第四十五条、第五十条、第五十八条。
形式化行政机关作出行政许可决定的期限、延长及理由告知、下级审查期限、颁发送达期限、
不计入期限的书面告知、延续申请与逾期未决定的拟制准予，以及实施行政许可收费与格式文本收费的禁止。
-/

/-- 第42条第1款：普通程序作出行政许可决定的期限（二十个工作日，经批准延长十个工作日，法律、法规另有规定除外；工作日按第82条计算，已按第45条扣除不计入期间）。 -/
@[legal_model] def art42OrdinaryDecisionDeadline :
    LegalModel (Option Nat → Option Nat → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_043", "2019-04-23"⟩ 42 "1"
        "除可以当场作出行政许可决定的外，行政机关应当自受理行政许可申请之日起二十日内作出行政许可决定。二十日内不能作出决定的，经本行政机关负责人批准，可以延长十日，并应当将延长期限的理由告知申请人。但是，法律、法规另有规定的，依照其规定。"
     methods := [.literal]
     conclusion := "自受理之日起到作出决定的办理工作日数（`decisionDays`，已按第45条扣除不计入期间，并按第82条以工作日计算、不含法定节假日）不超过二十个工作日时，违反第42条第1款期限禁止否定；超过二十个工作日时，按已批准的实际延长工作日数（`approvedExtensionDays`，最多按十个工作日计；未获批准填 some 0，批准情况或者日数未核定填 none）核算届满点：超过二十个工作日加实际延长工作日数的，违反成立，未超过的违反否定；延长日数未核定时，二十个工作日以上至三十个工作日（法定最晚届满点）之间未定，超过三十个工作日的，在法律、法规另有规定明确否定时违反成立，另有规定未核实时未定；法律、法规另有规定确认时，违反否定（依照其规定）；`decisionDays` 为 none 时未定。"
     scopeNote := "只核第42条第1款普通程序作出决定的期限。可当场作出决定的情形不适用本期限，不在本模型展开；延长期限的理由告知义务另设模型。`decisionDays` 为已按第45条扣除听证、招标、拍卖、检验、检测、检疫、鉴定和专家评审所需时间后，按第82条以工作日计算、不含法定节假日的办理工作日数（未核定的填 none）；`approvedExtensionDays` 为已经本行政机关负责人批准的实际延长工作日数（未获批准填 some 0，批准情况或者日数未核定的填 none），依本条延长不得超过十日，模型按实际延长日数与十日的较小值核算届满点。`otherLawProvision` 为法律、法规另有规定；确认时排除本条期限适用，未核定而办理工作日数超过二十个工作日的保持未定，不超过二十个工作日的直接否定违反。"
     externalFacts := [
       "自受理行政许可申请之日起到作出决定的办理工作日数，已按第45条扣除不计入期间并按第82条以工作日计算（`decisionDays`；未核定的填 none）",
       "经本行政机关负责人批准的实际延长工作日数（`approvedExtensionDays`；未获批准填 some 0，未核定的填 none）",
       "法律、法规是否另有规定（`otherLawProvision`）"
     ] },
   fun decisionDays approvedExtensionDays otherLawProvision =>
     match decisionDays with
     | none => .undetermined
     | some n =>
       match otherLawProvision with
       | .established => .negated
       | .negated =>
         match approvedExtensionDays with
         | some k => FactStatus.ofBool (20 + Nat.min k 10 < n)
         | none =>
           if n ≤ 20 then .negated
           else if 30 < n then .established
           else .undetermined
       | .undetermined =>
         match approvedExtensionDays with
         | some k => if 20 + Nat.min k 10 < n then .undetermined else .negated
         | none => if n ≤ 20 then .negated else .undetermined⟩

-- `decisionDays`：自受理之日起到作出决定的办理工作日数（已按第45条扣除不计入期间，按第82条以工作日计算）
-- `approvedExtensionDays`：经本行政机关负责人批准的实际延长工作日数（未获批准填 some 0，未核定的填 none）
-- `otherLawProvision`：法律、法规另有规定

theorem art42_ordinary_spec_none (e : Option Nat) (o : FactStatus) :
    art42OrdinaryDecisionDeadline.expected none e o = .undetermined := by
  rfl

theorem art42_ordinary_spec_some_other_est (n : Nat) (e : Option Nat) :
    art42OrdinaryDecisionDeadline.expected (some n) e .established = .negated := by
  cases e <;> rfl

theorem art42_ordinary_spec_some_other_neg_ext (n k : Nat) :
    art42OrdinaryDecisionDeadline.expected (some n) (some k) .negated =
      FactStatus.ofBool (20 + Nat.min k 10 < n) := by
  rfl

theorem art42_ordinary_spec_some_other_neg_none (n : Nat) :
    art42OrdinaryDecisionDeadline.expected (some n) none .negated =
      if n ≤ 20 then .negated else if 30 < n then .established else .undetermined := by
  rfl

theorem art42_ordinary_spec_some_other_und_ext (n k : Nat) :
    art42OrdinaryDecisionDeadline.expected (some n) (some k) .undetermined =
      if 20 + Nat.min k 10 < n then .undetermined else .negated := by
  rfl

theorem art42_ordinary_spec_some_other_und_none (n : Nat) :
    art42OrdinaryDecisionDeadline.expected (some n) none .undetermined =
      if n ≤ 20 then .negated else .undetermined := by
  rfl

theorem art42_ordinary_iff (n : Nat) (e : Option Nat) (o : FactStatus) :
    art42OrdinaryDecisionDeadline.expected (some n) e o = .established ↔
      o = .negated ∧
        (match e with
         | some k => 20 + Nat.min k 10 < n
         | none => 30 < n) := by
  cases e with
  | none =>
      cases o with
      | established => simp [art42_ordinary_spec_some_other_est]
      | negated =>
          rw [art42_ordinary_spec_some_other_neg_none]
          by_cases h1 : n ≤ 20
          · have h2 : ¬ 30 < n := by omega
            simp [h1, h2]
          · by_cases h2 : 30 < n <;> simp [h1, h2]
      | undetermined =>
          rw [art42_ordinary_spec_some_other_und_none]
          by_cases h1 : n ≤ 20 <;> simp [h1]
  | some k =>
      cases o with
      | established => simp [art42_ordinary_spec_some_other_est]
      | negated =>
          rw [art42_ordinary_spec_some_other_neg_ext, FactStatus.ofBool_eq_established_iff]
          simp
      | undetermined =>
          rw [art42_ordinary_spec_some_other_und_ext]
          by_cases hp : 20 + Nat.min k 10 < n <;> simp [hp]

theorem art42_ordinary_negated_iff (n : Nat) (e : Option Nat) (o : FactStatus) :
    art42OrdinaryDecisionDeadline.expected (some n) e o = .negated ↔
      o = .established ∨
        (match e with
         | some k => n ≤ 20 + Nat.min k 10
         | none => n ≤ 20) := by
  cases e with
  | none =>
      cases o with
      | established => simp [art42_ordinary_spec_some_other_est]
      | negated =>
          rw [art42_ordinary_spec_some_other_neg_none]
          by_cases h1 : n ≤ 20
          · simp [h1]
          · by_cases h2 : 30 < n <;> simp [h1, h2]
      | undetermined =>
          rw [art42_ordinary_spec_some_other_und_none]
          by_cases h1 : n ≤ 20 <;> simp [h1]
  | some k =>
      cases o with
      | established => simp [art42_ordinary_spec_some_other_est]
      | negated =>
          rw [art42_ordinary_spec_some_other_neg_ext, FactStatus.ofBool_eq_negated_iff]
          simp [Nat.not_lt]
      | undetermined =>
          rw [art42_ordinary_spec_some_other_und_ext]
          by_cases hp : 20 + Nat.min k 10 < n <;> simp [hp] <;> omega

theorem art42_ordinary_undetermined_iff (n : Nat) (e : Option Nat) (o : FactStatus) :
    art42OrdinaryDecisionDeadline.expected (some n) e o = .undetermined ↔
      o ≠ .established ∧
        (match e with
         | some k => 20 + Nat.min k 10 < n ∧ o = .undetermined
         | none => 20 < n ∧ (o = .undetermined ∨ (o = .negated ∧ n ≤ 30))) := by
  cases e with
  | none =>
      cases o with
      | established => simp [art42_ordinary_spec_some_other_est]
      | negated =>
          rw [art42_ordinary_spec_some_other_neg_none]
          by_cases h1 : n ≤ 20
          · simp [h1] <;> omega
          · by_cases h2 : 30 < n <;> simp [h1, h2] <;> omega
      | undetermined =>
          rw [art42_ordinary_spec_some_other_und_none]
          by_cases h1 : n ≤ 20 <;> simp [h1] <;> omega
  | some k =>
      cases o with
      | established => simp [art42_ordinary_spec_some_other_est]
      | negated =>
          rw [art42_ordinary_spec_some_other_neg_ext]
          simp [FactStatus.ofBool_ne_undetermined]
      | undetermined =>
          rw [art42_ordinary_spec_some_other_und_ext]
          by_cases hp : 20 + Nat.min k 10 < n <;> simp [hp]

theorem art42_ordinary_boundaries :
    art42OrdinaryDecisionDeadline.expected (some 20) none .negated = .negated ∧
      art42OrdinaryDecisionDeadline.expected (some 21) none .negated = .undetermined ∧
      art42OrdinaryDecisionDeadline.expected (some 30) none .negated = .undetermined ∧
      art42OrdinaryDecisionDeadline.expected (some 31) none .negated = .established ∧
      art42OrdinaryDecisionDeadline.expected (some 30) (some 10) .negated = .negated ∧
      art42OrdinaryDecisionDeadline.expected (some 31) (some 10) .negated = .established ∧
      art42OrdinaryDecisionDeadline.expected (some 21) (some 1) .negated = .negated ∧
      art42OrdinaryDecisionDeadline.expected (some 22) (some 1) .negated = .established ∧
      art42OrdinaryDecisionDeadline.expected (some 21) (some 0) .negated = .established ∧
      art42OrdinaryDecisionDeadline.expected (some 31) none .established = .negated := by
  decide

theorem art42_ordinary_unknown_boundaries :
    art42OrdinaryDecisionDeadline.expected none (some 10) .negated = .undetermined ∧
      art42OrdinaryDecisionDeadline.expected (some 21) none .undetermined = .undetermined ∧
      art42OrdinaryDecisionDeadline.expected (some 25) none .undetermined = .undetermined ∧
      art42OrdinaryDecisionDeadline.expected (some 25) (some 5) .undetermined = .negated ∧
      art42OrdinaryDecisionDeadline.expected (some 30) (some 10) .undetermined = .negated ∧
      art42OrdinaryDecisionDeadline.expected (some 31) (some 10) .undetermined = .undetermined ∧
      art42OrdinaryDecisionDeadline.expected (some 31) none .undetermined = .undetermined ∧
      art42OrdinaryDecisionDeadline.expected (some 21) (some 1) .established = .negated := by
  decide

theorem art42_ordinary_beyond_max (n : Nat) (h : 30 < n) (e : Option Nat) :
    art42OrdinaryDecisionDeadline.expected (some n) e .negated = .established := by
  cases e with
  | none =>
      rw [art42_ordinary_spec_some_other_neg_none]
      have h1 : ¬ n ≤ 20 := by omega
      simp [h1, h]
  | some k =>
      rw [art42_ordinary_spec_some_other_neg_ext, FactStatus.ofBool_eq_established_iff]
      have hmin : Nat.min k 10 ≤ 10 := by
        by_cases hk : k ≤ 10 <;> simp [Nat.min_def, hk]
      simp [show 20 + Nat.min k 10 < n by omega]

/-- 第42条第1款：延长普通程序许可期限的理由告知义务。 -/
@[legal_model] structure Art42OrdinaryExtensionReasonOutcome where
  /-- 经本行政机关负责人批准延长许可决定期限时，将延长期限的理由告知申请人的义务成立 -/
  dutyApplies : FactStatus
  /-- 延长许可决定期限未将延长期限的理由告知申请人 -/
  violated : FactStatus

@[legal_model] def art42OrdinaryExtensionReasonNoticeDuty :
    LegalModel (FactStatus → FactStatus → Art42OrdinaryExtensionReasonOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_043", "2019-04-23"⟩ 42 "1"
        "二十日内不能作出决定的，经本行政机关负责人批准，可以延长十日，并应当将延长期限的理由告知申请人。"
     methods := [.literal]
     conclusion := "经本行政机关负责人批准延长许可决定期限（`extensionApproved`）时，将延长期限的理由告知申请人（`reasonNotified`）的义务（`dutyApplies`）成立；义务成立而未告知理由的，违反（`violated`）成立；义务成立而是否告知未定的，待核；未经批准延长的，不设该义务。"
     scopeNote := "只核第42条第1款延长许可决定期限的理由告知义务。延长期限的批准条件与工作日数由 `art42OrdinaryDecisionDeadline` 的 `approvedExtensionDays` 参数承载。是否告知理由作为外部事实提供，不审查理由的实体内容。"
     externalFacts := [
       "是否经本行政机关负责人批准延长许可决定期限（`extensionApproved`）",
       "是否将延长期限的理由告知申请人（`reasonNotified`）"
     ] },
   fun extensionApproved reasonNotified =>
     let duty := extensionApproved
     { dutyApplies := duty
       violated := duty.and reasonNotified.not }⟩

theorem art42_ordinary_extension_reason_duty_iff (a b : FactStatus) :
    (art42OrdinaryExtensionReasonNoticeDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art42_ordinary_extension_reason_duty_negated_iff (a b : FactStatus) :
    (art42OrdinaryExtensionReasonNoticeDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art42_ordinary_extension_reason_duty_undetermined_iff (a b : FactStatus) :
    (art42OrdinaryExtensionReasonNoticeDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art42_ordinary_extension_reason_violation_iff (a b : FactStatus) :
    (art42OrdinaryExtensionReasonNoticeDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art42_ordinary_extension_reason_violation_negated_iff (a b : FactStatus) :
    (art42OrdinaryExtensionReasonNoticeDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art42_ordinary_extension_reason_violation_undetermined_iff (a b : FactStatus) :
    (art42OrdinaryExtensionReasonNoticeDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第42条第2款：统一办理、联合办理、集中办理的许可期限（四十五个工作日，经批准延长十五个工作日；按第82条以工作日计算）。 -/
@[legal_model] def art42JointDecisionDeadline :
    LegalModel (Option Nat → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_043", "2019-04-23"⟩ 42 "2"
        "依照本法第二十六条的规定，行政许可采取统一办理或者联合办理、集中办理的，办理的时间不得超过四十五日；四十五日内不能办结的，经本级人民政府负责人批准，可以延长十五日，并应当将延长期限的理由告知申请人。"
     methods := [.literal]
     conclusion := "统一办理、联合办理、集中办理的办理工作日数（`jointDays`，已按第45条扣除不计入期间，并按第82条以工作日计算、不含法定节假日）不超过四十五个工作日时，违反第42条第2款期限禁止否定；超过四十五个工作日时，按已批准的实际延长工作日数（`approvedExtensionDays`，最多按十五个工作日计；未获批准填 some 0，批准情况或者日数未核定填 none）核算届满点：超过四十五个工作日加实际延长工作日数的，违反成立，未超过的违反否定；延长日数未核定时，四十五个工作日以上至六十个工作日（法定最晚届满点）之间未定，超过六十个工作日的违反成立；`jointDays` 为 none 时未定。"
     scopeNote := "只核第42条第2款统一办理、联合办理、集中办理的期限。本款没有法律、法规另有规定的除外文字，故不设其他法律依据参数；延长期限的理由告知义务另设模型。`jointDays` 为已按第45条扣除听证、招标、拍卖、检验、检测、检疫、鉴定和专家评审所需时间后，按第82条以工作日计算、不含法定节假日的办理工作日数（未核定的填 none）；`approvedExtensionDays` 为已经本级人民政府负责人批准的实际延长工作日数（未获批准填 some 0，批准情况或者日数未核定的填 none），依本条延长不得超过十五日，模型按实际延长日数与十五日的较小值核算届满点。"
     externalFacts := [
       "统一办理、联合办理、集中办理的办理工作日数，已按第45条扣除不计入期间并按第82条以工作日计算（`jointDays`；未核定的填 none）",
       "经本级人民政府负责人批准的实际延长工作日数（`approvedExtensionDays`；未获批准填 some 0，未核定的填 none）"
     ] },
   fun jointDays approvedExtensionDays =>
     match jointDays with
     | none => .undetermined
     | some n =>
       match approvedExtensionDays with
       | some k => FactStatus.ofBool (45 + Nat.min k 15 < n)
       | none =>
         if n ≤ 45 then .negated
         else if 60 < n then .established
         else .undetermined⟩

-- `jointDays`：统一办理、联合办理、集中办理的办理工作日数（已按第45条扣除不计入期间，按第82条以工作日计算）
-- `approvedExtensionDays`：经本级人民政府负责人批准的实际延长工作日数（未获批准填 some 0，未核定的填 none）

theorem art42_joint_spec_none (e : Option Nat) :
    art42JointDecisionDeadline.expected none e = .undetermined := by
  rfl

theorem art42_joint_spec_some_ext (n k : Nat) :
    art42JointDecisionDeadline.expected (some n) (some k) =
      FactStatus.ofBool (45 + Nat.min k 15 < n) := by
  rfl

theorem art42_joint_spec_some_none (n : Nat) :
    art42JointDecisionDeadline.expected (some n) none =
      if n ≤ 45 then .negated else if 60 < n then .established else .undetermined := by
  rfl

theorem art42_joint_iff (n : Nat) (e : Option Nat) :
    art42JointDecisionDeadline.expected (some n) e = .established ↔
      match e with
      | some k => 45 + Nat.min k 15 < n
      | none => 60 < n := by
  cases e with
  | none =>
      rw [art42_joint_spec_some_none]
      by_cases h1 : n ≤ 45
      · have h2 : ¬ 60 < n := by omega
        simp [h1, h2]
      · by_cases h2 : 60 < n <;> simp [h1, h2]
  | some k =>
      rw [art42_joint_spec_some_ext, FactStatus.ofBool_eq_established_iff]
      simp

theorem art42_joint_negated_iff (n : Nat) (e : Option Nat) :
    art42JointDecisionDeadline.expected (some n) e = .negated ↔
      match e with
      | some k => n ≤ 45 + Nat.min k 15
      | none => n ≤ 45 := by
  cases e with
  | none =>
      rw [art42_joint_spec_some_none]
      by_cases h1 : n ≤ 45
      · simp [h1]
      · by_cases h2 : 60 < n <;> simp [h1, h2]
  | some k =>
      rw [art42_joint_spec_some_ext, FactStatus.ofBool_eq_negated_iff]
      simp [Nat.not_lt]

theorem art42_joint_undetermined_iff (n : Nat) (e : Option Nat) :
    art42JointDecisionDeadline.expected (some n) e = .undetermined ↔
      match e with
      | some _k => False
      | none => 45 < n ∧ ¬ 60 < n := by
  cases e with
  | none =>
      rw [art42_joint_spec_some_none]
      by_cases h1 : n ≤ 45
      · simp [h1] <;> omega
      · by_cases h2 : 60 < n <;> simp [h1, h2] <;> omega
  | some k =>
      rw [art42_joint_spec_some_ext]
      simp [FactStatus.ofBool_ne_undetermined]

theorem art42_joint_boundaries :
    art42JointDecisionDeadline.expected (some 45) none = .negated ∧
      art42JointDecisionDeadline.expected (some 46) none = .undetermined ∧
      art42JointDecisionDeadline.expected (some 60) none = .undetermined ∧
      art42JointDecisionDeadline.expected (some 61) none = .established ∧
      art42JointDecisionDeadline.expected (some 60) (some 15) = .negated ∧
      art42JointDecisionDeadline.expected (some 61) (some 15) = .established ∧
      art42JointDecisionDeadline.expected (some 50) (some 5) = .negated ∧
      art42JointDecisionDeadline.expected (some 51) (some 5) = .established ∧
      art42JointDecisionDeadline.expected (some 46) (some 0) = .established := by
  decide

theorem art42_joint_unknown_boundaries :
    art42JointDecisionDeadline.expected none (some 5) = .undetermined ∧
      art42JointDecisionDeadline.expected (some 46) none = .undetermined ∧
      art42JointDecisionDeadline.expected (some 60) none = .undetermined ∧
      art42JointDecisionDeadline.expected (some 50) (some 5) = .negated ∧
      art42JointDecisionDeadline.expected (some 51) (some 5) = .established ∧
      art42JointDecisionDeadline.expected (some 61) (some 15) = .established := by
  decide

theorem art42_joint_beyond_max (n : Nat) (h : 60 < n) (e : Option Nat) :
    art42JointDecisionDeadline.expected (some n) e = .established := by
  cases e with
  | none =>
      rw [art42_joint_spec_some_none]
      have h1 : ¬ n ≤ 45 := by omega
      simp [h1, h]
  | some k =>
      rw [art42_joint_spec_some_ext, FactStatus.ofBool_eq_established_iff]
      have hmin : Nat.min k 15 ≤ 15 := by
        by_cases hk : k ≤ 15 <;> simp [Nat.min_def, hk]
      simp [show 45 + Nat.min k 15 < n by omega]

/-- 第42条第2款：延长统一办理、联合办理、集中办理期限的理由告知义务。 -/
@[legal_model] structure Art42JointExtensionReasonOutcome where
  /-- 经本级人民政府负责人批准延长统一、联合、集中办理期限时，将延长期限的理由告知申请人的义务成立 -/
  dutyApplies : FactStatus
  /-- 延长办理期限未将延长期限的理由告知申请人 -/
  violated : FactStatus

@[legal_model] def art42JointExtensionReasonNoticeDuty :
    LegalModel (FactStatus → FactStatus → Art42JointExtensionReasonOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_043", "2019-04-23"⟩ 42 "2"
        "四十五日内不能办结的，经本级人民政府负责人批准，可以延长十五日，并应当将延长期限的理由告知申请人。"
     methods := [.literal]
     conclusion := "经本级人民政府负责人批准延长统一办理、联合办理、集中办理期限（`extensionApproved`）时，将延长期限的理由告知申请人（`reasonNotified`）的义务（`dutyApplies`）成立；义务成立而未告知理由的，违反（`violated`）成立；义务成立而是否告知未定的，待核；未经批准延长的，不设该义务。"
     scopeNote := "只核第42条第2款延长办理期限的理由告知义务。延长期限的批准条件与工作日数由 `art42JointDecisionDeadline` 的 `approvedExtensionDays` 参数承载。是否告知理由作为外部事实提供，不审查理由的实体内容。"
     externalFacts := [
       "是否经本级人民政府负责人批准延长统一办理、联合办理、集中办理期限（`extensionApproved`）",
       "是否将延长期限的理由告知申请人（`reasonNotified`）"
     ] },
   fun extensionApproved reasonNotified =>
     let duty := extensionApproved
     { dutyApplies := duty
       violated := duty.and reasonNotified.not }⟩

theorem art42_joint_extension_reason_duty_iff (a b : FactStatus) :
    (art42JointExtensionReasonNoticeDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art42_joint_extension_reason_duty_negated_iff (a b : FactStatus) :
    (art42JointExtensionReasonNoticeDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art42_joint_extension_reason_duty_undetermined_iff (a b : FactStatus) :
    (art42JointExtensionReasonNoticeDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art42_joint_extension_reason_violation_iff (a b : FactStatus) :
    (art42JointExtensionReasonNoticeDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art42_joint_extension_reason_violation_negated_iff (a b : FactStatus) :
    (art42JointExtensionReasonNoticeDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art42_joint_extension_reason_violation_undetermined_iff (a b : FactStatus) :
    (art42JointExtensionReasonNoticeDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第43条：下级行政机关先行审查期限（二十日，法律法规另有规定除外）。 -/
@[legal_model] def art43LowerLevelReviewDeadline :
    LegalModel (Option Nat → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_043", "2019-04-23"⟩ 43 "1"
        "依法应当先经下级行政机关审查后报上级行政机关决定的行政许可，下级行政机关应当自其受理行政许可申请之日起二十日内审查完毕。但是，法律、法规另有规定的，依照其规定。"
     methods := [.literal]
     conclusion := "下级行政机关自受理之日起的审查天数（`reviewDays`）超过二十日时，只有法律、法规另有规定（`otherLawProvision`）才排除违法，否则违法成立；二十日以内违法的否定；审查天数未核定为 `none` 时待核。"
     scopeNote := "只核第43条下级行政机关先行审查完毕的期限。适用前提是依法应当先经下级行政机关审查后报上级行政机关决定，是否属于该情形作为背景事实，不在模型内判定；法律、法规另有规定由 `otherLawProvision` 承载。按第82条，本法规定的实施行政许可期限以工作日计算，不含法定节假日，`reviewDays` 为工作日数。"
     externalFacts := [
       "下级行政机关自受理之日起审查完毕的天数（`reviewDays`）",
       "法律、法规是否另有规定（`otherLawProvision`）"
     ] },
   fun reviewDays otherLawProvision =>
     match reviewDays with
     | none => .undetermined
     | some n => if 20 < n then otherLawProvision.not else .negated⟩

theorem art43_review_spec_none (a : FactStatus) :
    art43LowerLevelReviewDeadline.expected none a = .undetermined := rfl

theorem art43_review_spec_some (n : Nat) (a : FactStatus) :
    art43LowerLevelReviewDeadline.expected (some n) a =
      if 20 < n then a.not else .negated := rfl

theorem art43_review_iff (d : Option Nat) (a : FactStatus) :
    art43LowerLevelReviewDeadline.expected d a = .established ↔
      match d with
      | none => False
      | some n => 20 < n ∧ a = .negated := by
  cases d with
  | none => simp [art43_review_spec_none]
  | some n =>
      rw [art43_review_spec_some]
      by_cases h : 20 < n
      · simp [h, FactStatus.not_eq_established_iff]
      · simp [h]

theorem art43_review_negated_iff (d : Option Nat) (a : FactStatus) :
    art43LowerLevelReviewDeadline.expected d a = .negated ↔
      match d with
      | none => False
      | some n => ¬ 20 < n ∨ a = .established := by
  cases d with
  | none => simp [art43_review_spec_none]
  | some n =>
      rw [art43_review_spec_some]
      by_cases h : 20 < n
      · simp [h, FactStatus.not_eq_negated_iff]
      · simp [h]

theorem art43_review_undetermined_iff (d : Option Nat) (a : FactStatus) :
    art43LowerLevelReviewDeadline.expected d a = .undetermined ↔
      match d with
      | none => True
      | some n => 20 < n ∧ a = .undetermined := by
  cases d with
  | none => simp [art43_review_spec_none]
  | some n =>
      rw [art43_review_spec_some]
      by_cases h : 20 < n
      · simp [h, FactStatus.not_eq_undetermined_iff]
      · simp [h]

theorem art43_review_boundaries :
    art43LowerLevelReviewDeadline.expected (some 20) .negated = .negated ∧
      art43LowerLevelReviewDeadline.expected (some 21) .established = .negated ∧
      art43LowerLevelReviewDeadline.expected (some 21) .negated = .established := by
  decide

theorem art43_review_unknown_boundaries :
    art43LowerLevelReviewDeadline.expected none .negated = .undetermined ∧
      art43LowerLevelReviewDeadline.expected (some 21) .undetermined = .undetermined ∧
      art43LowerLevelReviewDeadline.expected (some 20) .undetermined = .negated := by
  decide

/-- 第44条：作出准予决定后颁发、送达行政许可证件的期限（十日）。 -/
@[legal_model] def art44CertificateDeliveryDeadline :
    LegalModel (Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_043", "2019-04-23"⟩ 44 "1"
        "行政机关作出准予行政许可的决定，应当自作出决定之日起十日内向申请人颁发、送达行政许可证件，或者加贴标签、加盖检验、检测、检疫印章。"
     methods := [.literal]
     conclusion := "自作出准予行政许可决定之日起的颁发、送达天数（`deliveryDays`）超过十日时，违反成立；十日以内违法的否定；天数未核定为 `none` 时待核。"
     scopeNote := "只核第44条作出准予行政许可决定后的颁发、送达、加贴标签、加盖印章期限，适用于作出准予决定的情形；不予许可的情形不适用本期限，不在本模型展开。是否作出准予决定作为背景事实，不在模型内判定。按第82条，本法规定的实施行政许可期限以工作日计算，不含法定节假日，`deliveryDays` 为工作日数。"
     externalFacts := [
       "自作出准予行政许可决定之日起颁发、送达证件或者加贴标签、加盖印章的天数（`deliveryDays`）"
     ] },
   fun deliveryDays =>
     match deliveryDays with
     | none => .undetermined
     | some n => if 10 < n then .established else .negated⟩

theorem art44_delivery_spec_none :
    art44CertificateDeliveryDeadline.expected none = .undetermined := rfl

theorem art44_delivery_spec_some (n : Nat) :
    art44CertificateDeliveryDeadline.expected (some n) =
      if 10 < n then .established else .negated := rfl

theorem art44_delivery_iff (d : Option Nat) :
    art44CertificateDeliveryDeadline.expected d = .established ↔
      match d with
      | none => False
      | some n => 10 < n := by
  cases d with
  | none => simp [art44_delivery_spec_none]
  | some n =>
      rw [art44_delivery_spec_some]
      by_cases h : 10 < n <;> simp [h]

theorem art44_delivery_negated_iff (d : Option Nat) :
    art44CertificateDeliveryDeadline.expected d = .negated ↔
      match d with
      | none => False
      | some n => ¬ 10 < n := by
  cases d with
  | none => simp [art44_delivery_spec_none]
  | some n =>
      rw [art44_delivery_spec_some]
      by_cases h : 10 < n <;> simp [h]

theorem art44_delivery_undetermined_iff (d : Option Nat) :
    art44CertificateDeliveryDeadline.expected d = .undetermined ↔ d = none := by
  cases d with
  | none => simp [art44_delivery_spec_none]
  | some n =>
      rw [art44_delivery_spec_some]
      by_cases h : 10 < n <;> simp [h]

theorem art44_delivery_boundaries :
    art44CertificateDeliveryDeadline.expected (some 10) = .negated ∧
      art44CertificateDeliveryDeadline.expected (some 11) = .established := by
  decide

theorem art44_delivery_unknown_boundaries :
    art44CertificateDeliveryDeadline.expected none = .undetermined := rfl

/-- 第45条：不计入期限的听证、招标、检验等所需时间的书面告知义务。 -/
@[legal_model] structure Art45ExcludedTimeNoticeOutcome where
  /-- 作出许可决定依法需要听证、招标、拍卖、检验、检测、检疫、鉴定和专家评审之一时，将所需时间书面告知申请人的义务成立 -/
  dutyApplies : FactStatus
  /-- 未将所需时间书面告知申请人 -/
  violated : FactStatus

@[legal_model] def art45ExcludedPeriodNoticeDuty :
    LegalModel (FactStatus → FactStatus → Art45ExcludedTimeNoticeOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_043", "2019-04-23"⟩ 45 "1"
        "行政机关作出行政许可决定，依法需要听证、招标、拍卖、检验、检测、检疫、鉴定和专家评审的，所需时间不计算在本节规定的期限内。行政机关应当将所需时间书面告知申请人。"
     methods := [.literal]
     conclusion := "作出许可决定依法需要听证、招标、拍卖、检验、检测、检疫、鉴定或者专家评审之一（`excludedProcedureNeeded`）时，将所需时间书面告知申请人（`timeNoticeGiven`）的义务（`dutyApplies`）成立；义务成立而未书面告知所需时间的，违反（`violated`）成立；是否书面告知未定的待核；不需要上述程序的，不设该义务。"
     scopeNote := "只核第45条将不计入期限的所需时间书面告知申请人的义务；所需时间不计算在本节规定期限内属于期限口径，由 query 方在对照本节期限模型时扣除，不在本模型另设期限结论。`excludedProcedureNeeded` 为复合外部事实，涵盖依法需要听证、招标、拍卖、检验、检测、检疫、鉴定和专家评审之一。"
     externalFacts := [
       "作出许可决定是否依法需要听证、招标、拍卖、检验、检测、检疫、鉴定或者专家评审之一（`excludedProcedureNeeded`）",
       "是否将所需时间书面告知申请人（`timeNoticeGiven`）"
     ] },
   fun excludedProcedureNeeded timeNoticeGiven =>
     let duty := excludedProcedureNeeded
     { dutyApplies := duty
       violated := duty.and timeNoticeGiven.not }⟩

theorem art45_excluded_period_duty_iff (a b : FactStatus) :
    (art45ExcludedPeriodNoticeDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art45_excluded_period_duty_negated_iff (a b : FactStatus) :
    (art45ExcludedPeriodNoticeDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art45_excluded_period_duty_undetermined_iff (a b : FactStatus) :
    (art45ExcludedPeriodNoticeDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art45_excluded_period_violation_iff (a b : FactStatus) :
    (art45ExcludedPeriodNoticeDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art45_excluded_period_violation_negated_iff (a b : FactStatus) :
    (art45ExcludedPeriodNoticeDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art45_excluded_period_violation_undetermined_iff (a b : FactStatus) :
    (art45ExcludedPeriodNoticeDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第50条第1款：延续行政许可申请应当在有效期届满三十日前提出（法律法规规章另有规定除外）。 -/
@[legal_model] def art50RenewalApplicationWindow :
    LegalModel (Option Nat → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_043", "2019-04-23"⟩ 50 "1"
        "被许可人需要延续依法取得的行政许可的有效期的，应当在该行政许可有效期届满三十日前向作出行政许可决定的行政机关提出申请。但是，法律、法规、规章另有规定的，依照其规定。"
     methods := [.literal]
     conclusion := "提出延续申请时距离行政许可有效期届满的天数（`daysBeforeExpiry`）少于三十日时，只有法律、法规、规章另有规定（`otherProvision`）才排除违法，否则违法成立；届满三十日以前（含三十日）提出申请违法的否定；天数未核定为 `none` 时待核。"
     scopeNote := "只核第50条第1款延续申请提出期限。被许可人是否需要延续以及向作出决定的行政机关提出属于背景事实；法律、法规、规章另有规定由 `otherProvision` 承载。按第82条，本法规定的实施行政许可期限以工作日计算，不含法定节假日，`daysBeforeExpiry` 为工作日数。"
     externalFacts := [
       "提出延续申请时距离有效期届满的天数（`daysBeforeExpiry`）",
       "法律、法规、规章是否另有规定（`otherProvision`）"
     ] },
   fun daysBeforeExpiry otherProvision =>
     match daysBeforeExpiry with
     | none => .undetermined
     | some n => if n < 30 then otherProvision.not else .negated⟩

theorem art50_renewal_window_spec_none (a : FactStatus) :
    art50RenewalApplicationWindow.expected none a = .undetermined := rfl

theorem art50_renewal_window_spec_some (n : Nat) (a : FactStatus) :
    art50RenewalApplicationWindow.expected (some n) a =
      if n < 30 then a.not else .negated := rfl

theorem art50_renewal_window_iff (d : Option Nat) (a : FactStatus) :
    art50RenewalApplicationWindow.expected d a = .established ↔
      match d with
      | none => False
      | some n => n < 30 ∧ a = .negated := by
  cases d with
  | none => simp [art50_renewal_window_spec_none]
  | some n =>
      rw [art50_renewal_window_spec_some]
      by_cases h : n < 30
      · simp [h, FactStatus.not_eq_established_iff]
      · simp [h]

theorem art50_renewal_window_negated_iff (d : Option Nat) (a : FactStatus) :
    art50RenewalApplicationWindow.expected d a = .negated ↔
      match d with
      | none => False
      | some n => ¬ n < 30 ∨ a = .established := by
  cases d with
  | none => simp [art50_renewal_window_spec_none]
  | some n =>
      rw [art50_renewal_window_spec_some]
      by_cases h : n < 30
      · simp [h, FactStatus.not_eq_negated_iff]
      · simp [h]

theorem art50_renewal_window_undetermined_iff (d : Option Nat) (a : FactStatus) :
    art50RenewalApplicationWindow.expected d a = .undetermined ↔
      match d with
      | none => True
      | some n => n < 30 ∧ a = .undetermined := by
  cases d with
  | none => simp [art50_renewal_window_spec_none]
  | some n =>
      rw [art50_renewal_window_spec_some]
      by_cases h : n < 30
      · simp [h, FactStatus.not_eq_undetermined_iff]
      · simp [h]

theorem art50_renewal_window_boundaries :
    art50RenewalApplicationWindow.expected (some 30) .negated = .negated ∧
      art50RenewalApplicationWindow.expected (some 29) .established = .negated ∧
      art50RenewalApplicationWindow.expected (some 29) .negated = .established ∧
      art50RenewalApplicationWindow.expected (some 0) .negated = .established := by
  decide

theorem art50_renewal_window_unknown_boundaries :
    art50RenewalApplicationWindow.expected none .established = .undetermined ∧
      art50RenewalApplicationWindow.expected (some 29) .undetermined = .undetermined ∧
      art50RenewalApplicationWindow.expected (some 30) .undetermined = .negated := by
  decide

/-- 第50条第2款：有效期届满前未作决定的，视为准予延续。 -/
@[legal_model] def art50DeemedRenewal :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_043", "2019-04-23"⟩ 50 "2"
        "行政机关应当根据被许可人的申请，在该行政许可有效期届满前作出是否准予延续的决定；逾期未作决定的，视为准予延续。"
     methods := [.literal]
     conclusion := "被许可人已提出延续申请（`appliedForRenewal`）、有效期届满（`expiryPassed`）且行政机关在届满前未作出是否准予延续的决定（`decisionBeforeExpiry` 被否定）时，视为准予延续成立；已申请且届满前作出决定的，不视为准予延续；申请、届满或者决定情况待核时，按照适用条件得待核。"
     scopeNote := "只核第50条第2款逾期未作决定视为准予延续的拟制效果，不直接判断行政机关未按期作出决定的违法性；行政机关应当在有效期届满前作出决定的义务体现在 `decisionBeforeExpiry` 的事实口径中。`appliedForRenewal`、`expiryPassed`、`decisionBeforeExpiry` 均由外部事实提供。"
     externalFacts := [
       "被许可人是否已提出延续申请（`appliedForRenewal`）",
       "行政机关是否在有效期届满前作出是否准予延续的决定（`decisionBeforeExpiry`）",
       "行政许可有效期是否已经届满（`expiryPassed`）"
     ] },
   fun appliedForRenewal decisionBeforeExpiry expiryPassed =>
     appliedForRenewal.and (expiryPassed.and decisionBeforeExpiry.not)⟩

theorem art50_deemed_renewal_iff (a b c : FactStatus) :
    art50DeemedRenewal.expected a b c = .established ↔
      a = .established ∧ c = .established ∧ b = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art50_deemed_renewal_negated_iff (a b c : FactStatus) :
    art50DeemedRenewal.expected a b c = .negated ↔
      a = .negated ∨ c = .negated ∨ b = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art50_deemed_renewal_undetermined_iff (a b c : FactStatus) :
    art50DeemedRenewal.expected a b c = .undetermined ↔
      (a = .undetermined ∧ ¬(c = .negated ∨ b = .established)) ∨
        (a ≠ .negated ∧ ((c = .undetermined ∧ b ≠ .established) ∨
          (c ≠ .negated ∧ b = .undetermined))) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art50_deemed_renewal_boundaries :
    art50DeemedRenewal.expected .established .negated .established = .established ∧
      art50DeemedRenewal.expected .established .established .established = .negated ∧
      art50DeemedRenewal.expected .negated .negated .established = .negated ∧
      art50DeemedRenewal.expected .established .negated .negated = .negated := by
  decide

theorem art50_deemed_renewal_unknown_boundaries :
    art50DeemedRenewal.expected .undetermined .negated .established = .undetermined ∧
      art50DeemedRenewal.expected .established .undetermined .established = .undetermined ∧
      art50DeemedRenewal.expected .established .negated .undetermined = .undetermined := by
  decide

/-- 第58条第1款：实施行政许可不得收取任何费用（法律、行政法规另有规定除外）。 -/
@[legal_model] def art58GeneralFeeProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_043", "2019-04-23"⟩ 58 "1"
        "行政机关实施行政许可和对行政许可事项进行监督检查，不得收取任何费用。但是，法律、行政法规另有规定的，依照其规定。"
     methods := [.literal]
     conclusion := "行政机关实施行政许可或者对行政许可事项进行监督检查收取费用（`feeCharged`）且没有法律、行政法规依据（`lawOrAdminRegBasis` 被否定）的，违法成立；收取费用但有法律、行政法规另有规定的，违法否定；未收取费用的，违法否定；收费或者依据待核的，按照适用条件得待核。"
     scopeNote := "只核第58条第1款实施行政许可及监督检查不得收取费用的禁止，例外限于法律、行政法规另有规定。行政机关提供申请书格式文本不得收费由第58条第2款另设模型；第58条第3款经费列入预算、财政保障不在本模型展开。"
     externalFacts := [
       "行政机关实施行政许可或者对行政许可事项进行监督检查是否收取费用（`feeCharged`）",
       "法律、行政法规是否另有规定（`lawOrAdminRegBasis`）"
     ] },
   fun feeCharged lawOrAdminRegBasis =>
     feeCharged.and lawOrAdminRegBasis.not⟩

theorem art58_general_fee_iff (a b : FactStatus) :
    art58GeneralFeeProhibition.expected a b = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art58_general_fee_negated_iff (a b : FactStatus) :
    art58GeneralFeeProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art58_general_fee_undetermined_iff (a b : FactStatus) :
    art58GeneralFeeProhibition.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art58_general_fee_boundaries :
    art58GeneralFeeProhibition.expected .established .negated = .established ∧
      art58GeneralFeeProhibition.expected .established .established = .negated ∧
      art58GeneralFeeProhibition.expected .negated .negated = .negated := by
  decide

theorem art58_general_fee_unknown_boundaries :
    art58GeneralFeeProhibition.expected .established .undetermined = .undetermined ∧
      art58GeneralFeeProhibition.expected .undetermined .negated = .undetermined ∧
      art58GeneralFeeProhibition.expected .undetermined .established = .negated := by
  decide

/-- 第58条第2款：提供行政许可申请书格式文本不得收费。 -/
@[legal_model] def art58FormatTextNoFee :
    LegalModel (FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_043", "2019-04-23"⟩ 58 "2"
        "行政机关提供行政许可申请书格式文本，不得收费。"
     methods := [.literal]
     conclusion := "行政机关提供行政许可申请书格式文本时收取费用（`formatTextFeeCharged`）的，违法成立；未收取费用的，违法否定；是否收费待核的，待核。"
     scopeNote := "只核第58条第2款提供行政许可申请书格式文本不得收费的禁止，本款无法律、行政法规另有规定的例外。是否属于提供申请书格式文本属于背景事实，不在模型内判定。"
     externalFacts := [
       "行政机关提供行政许可申请书格式文本是否收取费用（`formatTextFeeCharged`）"
     ] },
   fun formatTextFeeCharged => formatTextFeeCharged⟩

theorem art58_format_text_iff (a : FactStatus) :
    art58FormatTextNoFee.expected a = .established ↔ a = .established := by
  cases a <;> decide

theorem art58_format_text_negated_iff (a : FactStatus) :
    art58FormatTextNoFee.expected a = .negated ↔ a = .negated := by
  cases a <;> decide

theorem art58_format_text_undetermined_iff (a : FactStatus) :
    art58FormatTextNoFee.expected a = .undetermined ↔ a = .undetermined := by
  cases a <;> decide

theorem art58_format_text_boundaries :
    art58FormatTextNoFee.expected .established = .established ∧
      art58FormatTextNoFee.expected .negated = .negated := by
  decide

theorem art58_format_text_unknown_boundaries :
    art58FormatTextNoFee.expected .undetermined = .undetermined := rfl

end CnLaw.Semantics.Administrative.Licensing.DeadlinesAndFees
