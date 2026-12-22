import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

namespace CnLaw.Semantics.Administrative.Licensing.DeadlinesAndFees

open CnLaw.Organization

/-!
# 行政许可法：延续申请、拟制准予与收费禁止

《中华人民共和国行政许可法》（cn_04_043）第五十条、第五十八条。
形式化延续申请的三十日前提出、有效期届满前未决定视为准予延续，
以及实施行政许可收费与申请书格式文本收费的禁止。
-/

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

/-- 第58条第2款：行政机关提供行政许可申请书格式文本，不得收费。 -/
@[legal_model] def art58FormatTextNoFee :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_043", "2019-04-23"⟩ 58 "2"
        "行政机关提供行政许可申请书格式文本，不得收费。"
     methods := [.literal]
     conclusion := "行政机关提供行政许可申请书格式文本（`providesFormatText`）并就该格式文本收取费用（`formatTextFeeCharged`）的，违法成立；未提供格式文本或者提供时不收费的，违法否定；两项要件未获明确否定而仍有待核项的，按强三值合取保持待核。"
     scopeNote := "只核第58条第2款提供行政许可申请书格式文本不得收费的禁止，本款无法律、行政法规另有规定的例外。是否属于提供申请书格式文本属于背景事实，不在模型内判定。"
     externalFacts := [
       "行政机关是否提供行政许可申请书格式文本（`providesFormatText`）",
       "行政机关提供申请书格式文本时是否收取费用（`formatTextFeeCharged`）"
     ] },
   fun providesFormatText formatTextFeeCharged =>
     providesFormatText.and formatTextFeeCharged⟩

theorem art58_format_text_iff (a b : FactStatus) :
    art58FormatTextNoFee.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art58_format_text_negated_iff (a b : FactStatus) :
    art58FormatTextNoFee.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art58_format_text_undetermined_iff (a b : FactStatus) :
    art58FormatTextNoFee.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art58_format_text_boundaries :
    art58FormatTextNoFee.expected .established .established = .established ∧
      art58FormatTextNoFee.expected .established .negated = .negated ∧
      art58FormatTextNoFee.expected .negated .established = .negated := by
  decide

theorem art58_format_text_unknown_boundaries :
    art58FormatTextNoFee.expected .undetermined .established = .undetermined ∧
      art58FormatTextNoFee.expected .established .undetermined = .undetermined ∧
      art58FormatTextNoFee.expected .undetermined .negated = .negated := by
  decide
