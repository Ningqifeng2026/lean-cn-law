import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国户口登记条例》：常住人口登记、一个公民只能在一个地方登记常住人口、出生一个月内申报出生登记、死亡申报注销与意外死亡立即报告、出生前死亡同时申报出生死亡两项登记、迁出前申报迁出登记、农村迁往城市证明要求、迁往边防地区批准要求、应征入伍前申报迁出登记、逮捕机关通知注销户口、迁入城市三日以内与农村十日以内申报迁入登记、被假释缓刑管制剥夺政治权利人员迁移批准与到达立即申报迁入、暂住三日以上三日以内申报暂住登记、离开常住地超过三个月申请延长或者办理迁移

1958 年 1 月 9 日通过并施行。全国库行政法 `cn_04_001`。

第 6 条公民应当在经常居住的地方登记为常住人口，一个公民只能在一个地方登记为常住人口。
第 7 条婴儿出生后一个月以内，由户主、亲属、抚养人或者邻居向婴儿常住地户口登记机关申报出生登记。
第 8 条公民死亡，城市在葬前，农村在一个月以内，由户主、亲属、抚养人或者邻居向户口登记机关申报死亡登记，注销户口；公民因意外事故致死或者死因不明，户主、发现人应当立即报告当地公安派出所或者乡、镇人民委员会。
第 9 条婴儿出生后，在申报出生登记前死亡的，应当同时申报出生、死亡两项登记。
第 10 条公民迁出本户口管辖区，由本人或者户主在迁出前向户口登记机关申报迁出登记，领取迁移证件，注销户口；公民由农村迁往城市，必须持有城市劳动部门的录用证明、学校的录取证明或者城市户口登记机关的准予迁入的证明；公民迁往边防地区，必须经过常住地县、市、市辖区公安机关批准。
第 11 条被征集服现役的公民，在入伍前，由本人或者户主持应征公民入伍通知书向常住地户口登记机关申报迁出登记，注销户口，不发迁移证件。
第 12 条被逮捕的人犯，由逮捕机关在通知人犯家属的同时，通知人犯常住地户口登记机关注销户口。
第 13 条公民迁移，从到达迁入地的时候起，城市在三日以内，农村在十日以内，由本人或者户主持迁移证件向户口登记机关申报迁入登记，缴销迁移证件。
第 14 条被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人，在迁移的时候，必须经过户口登记机关转报县、市、市辖区人民法院或者公安机关批准，才可以办理迁出登记；到达迁入地后，应当立即向户口登记机关申报迁入登记。
第 15 条公民在常住地市、县范围以外的城市暂住三日以上的，由暂住地的户主或者本人在三日以内向户口登记机关申报暂住登记，离开前申报注销。
第 16 条公民因私事离开常住地外出、暂住的时间超过三个月的，应当向户口登记机关申请延长时间或者办理迁移手续。
-/

namespace CnLaw.Semantics.Administrative.HouseholdRegistration.DeclarationDeadlines
open CnLaw CnLaw.Organization

/-- 第6条第1款：公民应当在经常居住的地方登记为常住人口。 -/
@[legal_model] structure Art06ResidenceOutcome where
  /-- 公民有经常居住地时，在经常居住的地方登记为常住人口的义务成立 -/
  dutyApplies : FactStatus
  /-- 公民有经常居住地而未在经常居住的地方登记为常住人口 -/
  violated : FactStatus

@[legal_model] def art06ResidenceRegistrationDuty :
    LegalModel (FactStatus → FactStatus → Art06ResidenceOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 6 "1"
        "公民应当在经常居住的地方登记为常住人口，一个公民只能在一个地方登记为常住人口。"
     methods := [.literal]
     conclusion := "公民有经常居住地（`hasHabitualResidence`）时，在经常居住的地方登记为常住人口（`registeredAtHabitualResidence`）的义务（`dutyApplies`）成立；义务成立而未在经常居住的地方登记为常住人口的，违反（`violated`）成立；义务成立而登记情况未定的，未定；没有经常居住地的，本模型不设该义务。"
     scopeNote := "只核第6条前半段公民应当在经常居住的地方登记为常住人口的义务。是否有经常居住地、是否在经常居住的地方登记作为外部事实提供；第6条后半段一个公民只能在一个地方登记为常住人口另设禁止模型。"
     externalFacts := [
       "公民是否有经常居住地（`hasHabitualResidence`）",
       "公民是否在经常居住的地方登记为常住人口（`registeredAtHabitualResidence`）"
     ] },
   fun hasHabitualResidence registeredAtHabitualResidence =>
     let duty := hasHabitualResidence
     { dutyApplies := duty
       violated := duty.and registeredAtHabitualResidence.not }⟩

theorem art06_residence_duty_iff (a b : FactStatus) :
    (art06ResidenceRegistrationDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art06_residence_duty_negated_iff (a b : FactStatus) :
    (art06ResidenceRegistrationDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art06_residence_duty_undetermined_iff (a b : FactStatus) :
    (art06ResidenceRegistrationDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art06_residence_violation_iff (a b : FactStatus) :
    (art06ResidenceRegistrationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art06_residence_violation_negated_iff (a b : FactStatus) :
    (art06ResidenceRegistrationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art06_residence_violation_undetermined_iff (a b : FactStatus) :
    (art06ResidenceRegistrationDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第6条：一个公民只能在一个地方登记为常住人口。 -/
@[legal_model] def art06DuplicateResidenceProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 6 "1"
        "公民应当在经常居住的地方登记为常住人口，一个公民只能在一个地方登记为常住人口。"
     methods := [.literal]
     conclusion := "公民在第一个地方登记为常住人口（`registeredAtOnePlace`）且在另一地方也登记为常住人口（`registeredAtAnotherPlace`）的，违反第6条一个公民只能在一个地方登记为常住人口的禁止成立；未在两地以上登记的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第6条后半段一个公民只能在一个地方登记为常住人口的禁止，以在两个地方分别登记为常住人口作为两项外部事实。登记地是否同一、是否存在重复户口以及重复户口的注销程序作为外部事实或者不在本模型展开。"
     externalFacts := [
       "是否在一个地方登记为常住人口（`registeredAtOnePlace`）",
       "是否在另一地方也登记为常住人口（`registeredAtAnotherPlace`）"
     ] },
   fun registeredAtOnePlace registeredAtAnotherPlace =>
     registeredAtOnePlace.and registeredAtAnotherPlace⟩

theorem art06_duplicate_residence_iff (a b : FactStatus) :
    art06DuplicateResidenceProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art06_duplicate_residence_negated_iff (a b : FactStatus) :
    art06DuplicateResidenceProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art06_duplicate_residence_undetermined_iff (a b : FactStatus) :
    art06DuplicateResidenceProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧ ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art06_duplicate_residence_boundaries :
    art06DuplicateResidenceProhibition.expected .established .established = .established ∧
      art06DuplicateResidenceProhibition.expected .negated .established = .negated ∧
      art06DuplicateResidenceProhibition.expected .established .negated = .negated ∧
      art06DuplicateResidenceProhibition.expected .negated .negated = .negated := by
  decide

theorem art06_duplicate_residence_unknown_boundaries :
    art06DuplicateResidenceProhibition.expected .undetermined .established = .undetermined ∧
      art06DuplicateResidenceProhibition.expected .established .undetermined = .undetermined ∧
      art06DuplicateResidenceProhibition.expected .negated .undetermined = .negated ∧
      art06DuplicateResidenceProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 第7条：婴儿出生后一个月以内，由户主、亲属、抚养人或者邻居向婴儿常住地户口登记机关申报出生登记，以三十日为一个月。 -/
@[legal_model] def art07BirthRegistrationDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 7 "1"
        "婴儿出生后一个月以内，由户主、亲属、抚养人或者邻居向婴儿常住地户口登记机关申报出生登记。"
     methods := [.literal]
     conclusion := "婴儿出生（`birthOccurred`）后，自出生之日起的日数（`daysSinceBirth`）超过三十日（以三十日为一个月）仍未申报出生登记的，违反第7条一个月以内申报出生登记的期限义务成立；三十日以内申报的不成立；日数未核定（none）且婴儿已出生的，未定；未出生的，不成立。"
     scopeNote := "只核第7条婴儿出生后一个月以内申报出生登记的期限义务，以三十日折算一个月。申报人范围与婴儿常住地户口登记机关、弃婴由收养人或者育婴机关申报另不在本模型展开。`daysSinceBirth` 为自婴儿出生之日起至申报出生登记之日止的日历日数；未核定的填 none。"
     externalFacts := [
       "婴儿是否已出生（`birthOccurred`）",
       "自婴儿出生之日起至申报出生登记之日止的日数（`daysSinceBirth`；未核定的填 none）"
     ] },
   fun birthOccurred daysSinceBirth =>
     birthOccurred.and (match daysSinceBirth with
       | none => .undetermined
       | some n => FactStatus.ofBool (30 < n))⟩

theorem art07_birth_registration_spec_none (a : FactStatus) :
    art07BirthRegistrationDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art07_birth_registration_spec_some (a : FactStatus) (n : Nat) :
    art07BirthRegistrationDeadline.expected a (some n) = a.and (FactStatus.ofBool (30 < n)) := by
  cases a <;> rfl

theorem art07_birth_registration_spec_some_true (a : FactStatus) (n : Nat) (h : 30 < n) :
    art07BirthRegistrationDeadline.expected a (some n) = a := by
  rw [art07_birth_registration_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art07_birth_registration_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 30 < n) :
    art07BirthRegistrationDeadline.expected a (some n) = .negated := by
  rw [art07_birth_registration_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art07_birth_registration_iff (a : FactStatus) (d : Option Nat) :
    art07BirthRegistrationDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => 30 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art07_birth_registration_spec_some_true _ _ h]
        simp [h]
      · rw [art07_birth_registration_spec_some_false _ _ h]
        simp [h]

theorem art07_birth_registration_negated_iff (a : FactStatus) (d : Option Nat) :
    art07BirthRegistrationDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 30 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art07_birth_registration_spec_some_true _ _ h]
        simp [h]
      · rw [art07_birth_registration_spec_some_false _ _ h]
        simp [h]

theorem art07_birth_registration_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art07BirthRegistrationDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 30 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art07_birth_registration_spec_some_true _ _ h]
        simp [h]
      · rw [art07_birth_registration_spec_some_false _ _ h]
        simp [h]

theorem art07_birth_registration_boundaries :
    art07BirthRegistrationDeadline.expected .established (some 31) = .established ∧
      art07BirthRegistrationDeadline.expected .undetermined (some 31) = .undetermined ∧
      art07BirthRegistrationDeadline.expected .negated (some 31) = .negated ∧
      art07BirthRegistrationDeadline.expected .established (some 30) = .negated := by
  decide

theorem art07_birth_registration_unknown_boundaries :
    art07BirthRegistrationDeadline.expected .established none = .undetermined ∧
      art07BirthRegistrationDeadline.expected .undetermined none = .undetermined ∧
      art07BirthRegistrationDeadline.expected .negated none = .negated ∧
      art07BirthRegistrationDeadline.expected .established (some 30) = .negated := by
  decide

/-- 第8条第1款：公民死亡，城市在葬前，农村在一个月以内，由户主、亲属、抚养人或者邻居向户口登记机关申报死亡登记，注销户口。 -/
@[legal_model] structure Art08DeathRegistrationOutcome where
  /-- 公民死亡时，申报死亡登记并注销户口的义务成立 -/
  dutyApplies : FactStatus
  /-- 公民死亡而未申报死亡登记并注销户口 -/
  violated : FactStatus

@[legal_model] def art08DeathRegistrationDuty :
    LegalModel (FactStatus → FactStatus → Art08DeathRegistrationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 8 "1"
        "公民死亡，城市在葬前，农村在一个月以内，由户主、亲属、抚养人或者邻居向户口登记机关申报死亡登记，注销户口。"
     methods := [.literal]
     conclusion := "公民死亡（`deathOccurred`）时，向户口登记机关申报死亡登记并注销户口（`reportedDeathAndCancelledRegistration`）的义务（`dutyApplies`）成立；义务成立而未申报死亡登记并注销户口的，违反（`violated`）成立；义务成立而申报情况未定的，未定；未死亡的，本模型不设该义务。"
     scopeNote := "只核第8条第1款公民死亡时由户主、亲属、抚养人或者邻居向户口登记机关申报死亡登记、注销户口的义务。城市在葬前、农村在一个月以内的具体期限以及申报人范围、在暂住地死亡的由暂住地户口登记机关通知常住地户口登记机关注销户口另不在本模型作为期限或者分配义务展开。申报是否在期限内由适用者结合申报义务的履行情况一并作为外部事实认定。"
     externalFacts := [
       "公民是否死亡（`deathOccurred`）",
       "是否向户口登记机关申报死亡登记并注销户口（`reportedDeathAndCancelledRegistration`）"
     ] },
   fun deathOccurred reportedDeathAndCancelledRegistration =>
     let duty := deathOccurred
     { dutyApplies := duty
       violated := duty.and reportedDeathAndCancelledRegistration.not }⟩

theorem art08_death_registration_duty_iff (a b : FactStatus) :
    (art08DeathRegistrationDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art08_death_registration_duty_negated_iff (a b : FactStatus) :
    (art08DeathRegistrationDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art08_death_registration_duty_undetermined_iff (a b : FactStatus) :
    (art08DeathRegistrationDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art08_death_registration_violation_iff (a b : FactStatus) :
    (art08DeathRegistrationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art08_death_registration_violation_negated_iff (a b : FactStatus) :
    (art08DeathRegistrationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art08_death_registration_violation_undetermined_iff (a b : FactStatus) :
    (art08DeathRegistrationDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第8条第2款：公民因意外事故致死或者死因不明，户主、发现人应当立即报告当地公安派出所或者乡、镇人民委员会。 -/
@[legal_model] def art08UnexpectedDeathReportDuty :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 8 "2"
        "公民因意外事故致死或者死因不明，户主、发现人应当立即报告当地公安派出所或者乡、镇人民委员会。"
     methods := [.literal]
     conclusion := "公民因意外事故致死或者死因不明（`accidentalOrUnknownDeath`）且户主、发现人未立即报告当地公安派出所或者乡、镇人民委员会（`immediatelyReportedToPoliceOrTownship` 否定）的，违反第8条第2款立即报告的义务成立；不属于意外事故致死或者死因不明，或者已立即报告的，违反否定；混合待核的，未定。"
     scopeNote := "只核第8条第2款公民因意外事故致死或者死因不明时户主、发现人应当立即报告当地公安派出所或者乡、镇人民委员会的立即报告义务。是否属于意外事故致死或者死因不明、是否立即报告作为外部事实提供。"
     externalFacts := [
       "公民是否因意外事故致死或者死因不明（`accidentalOrUnknownDeath`）",
       "户主、发现人是否立即报告当地公安派出所或者乡、镇人民委员会（`immediatelyReportedToPoliceOrTownship`）"
     ] },
   fun accidentalOrUnknownDeath immediatelyReportedToPoliceOrTownship =>
     accidentalOrUnknownDeath.and immediatelyReportedToPoliceOrTownship.not⟩

theorem art08_unexpected_death_report_iff (a b : FactStatus) :
    art08UnexpectedDeathReportDuty.expected a b = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art08_unexpected_death_report_negated_iff (a b : FactStatus) :
    art08UnexpectedDeathReportDuty.expected a b = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art08_unexpected_death_report_undetermined_iff (a b : FactStatus) :
    art08UnexpectedDeathReportDuty.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .negated) ∧ ¬ (a = .negated ∨ b = .established) := by
  cases a <;> cases b <;> decide

theorem art08_unexpected_death_report_boundaries :
    art08UnexpectedDeathReportDuty.expected .established .negated = .established ∧
      art08UnexpectedDeathReportDuty.expected .negated .negated = .negated ∧
      art08UnexpectedDeathReportDuty.expected .established .established = .negated ∧
      art08UnexpectedDeathReportDuty.expected .negated .established = .negated := by
  decide

theorem art08_unexpected_death_report_unknown_boundaries :
    art08UnexpectedDeathReportDuty.expected .undetermined .negated = .undetermined ∧
      art08UnexpectedDeathReportDuty.expected .established .undetermined = .undetermined ∧
      art08UnexpectedDeathReportDuty.expected .negated .undetermined = .negated ∧
      art08UnexpectedDeathReportDuty.expected .undetermined .established = .negated := by
  decide

/-- 第9条：婴儿出生后，在申报出生登记前死亡的，应当同时申报出生、死亡两项登记。 -/
@[legal_model] structure Art09BirthDeathOutcome where
  /-- 婴儿出生后在申报出生登记前死亡时，同时申报出生、死亡两项登记的义务成立 -/
  dutyApplies : FactStatus
  /-- 婴儿出生后在申报出生登记前死亡而未同时申报出生、死亡两项登记 -/
  violated : FactStatus

@[legal_model] def art09BirthDeathRegistrationDuty :
    LegalModel (FactStatus → FactStatus → Art09BirthDeathOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 9 "1"
        "婴儿出生后，在申报出生登记前死亡的，应当同时申报出生、死亡两项登记。"
     methods := [.literal]
     conclusion := "婴儿出生后在申报出生登记前死亡（`diedBeforeBirthRegistration`）时，同时申报出生、死亡两项登记（`reportedBothBirthAndDeath`）的义务（`dutyApplies`）成立；义务成立而未同时申报两项登记的，违反（`violated`）成立；义务成立而申报情况未定的，未定；不存在出生后申报出生登记前死亡情形的，本模型不设该义务。"
     scopeNote := "只核第9条婴儿出生后在申报出生登记前死亡时应当同时申报出生、死亡两项登记的义务。是否在申报出生登记前死亡、是否同时申报两项登记作为外部事实提供。"
     externalFacts := [
       "婴儿是否出生后在申报出生登记前死亡（`diedBeforeBirthRegistration`）",
       "是否同时申报出生、死亡两项登记（`reportedBothBirthAndDeath`）"
     ] },
   fun diedBeforeBirthRegistration reportedBothBirthAndDeath =>
     let duty := diedBeforeBirthRegistration
     { dutyApplies := duty
       violated := duty.and reportedBothBirthAndDeath.not }⟩

theorem art09_birth_death_duty_iff (a b : FactStatus) :
    (art09BirthDeathRegistrationDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art09_birth_death_duty_negated_iff (a b : FactStatus) :
    (art09BirthDeathRegistrationDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art09_birth_death_duty_undetermined_iff (a b : FactStatus) :
    (art09BirthDeathRegistrationDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art09_birth_death_violation_iff (a b : FactStatus) :
    (art09BirthDeathRegistrationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art09_birth_death_violation_negated_iff (a b : FactStatus) :
    (art09BirthDeathRegistrationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art09_birth_death_violation_undetermined_iff (a b : FactStatus) :
    (art09BirthDeathRegistrationDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第10条第1款：公民迁出本户口管辖区，由本人或者户主在迁出前向户口登记机关申报迁出登记，领取迁移证件，注销户口。 -/
@[legal_model] structure Art10MoveOutOutcome where
  /-- 公民迁出本户口管辖区时，迁出前申报迁出登记、领取迁移证件、注销户口的义务成立 -/
  dutyApplies : FactStatus
  /-- 公民迁出本户口管辖区而未在迁出前申报迁出登记、领取迁移证件、注销户口 -/
  violated : FactStatus

@[legal_model] def art10MoveOutRegistrationDuty :
    LegalModel (FactStatus → FactStatus → Art10MoveOutOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 10 "1"
        "公民迁出本户口管辖区，由本人或者户主在迁出前向户口登记机关申报迁出登记，领取迁移证件，注销户口。"
     methods := [.literal]
     conclusion := "公民迁出本户口管辖区（`movingOutOfJurisdiction`）时，由本人或者户主在迁出前向户口登记机关申报迁出登记、领取迁移证件、注销户口（`reportedMoveOutAndCancelledBeforeMoving`）的义务（`dutyApplies`）成立；义务成立而未在迁出前履行的，违反（`violated`）成立；义务成立而履行情况未定的，未定；未迁出本户口管辖区的不设义务。"
     scopeNote := "只核第10条第1款公民迁出本户口管辖区由本人或者户主在迁出前向户口登记机关申报迁出登记、领取迁移证件、注销户口的义务。是否在迁出前申报、是否领取迁移证件、是否注销户口合并为履行事实。第10条第2款农村迁往城市证明要求与第3款迁往边防地区批准要求另设模型。"
     externalFacts := [
       "公民是否迁出本户口管辖区（`movingOutOfJurisdiction`）",
       "是否由本人或者户主在迁出前向户口登记机关申报迁出登记、领取迁移证件、注销户口（`reportedMoveOutAndCancelledBeforeMoving`）"
     ] },
   fun movingOutOfJurisdiction reportedMoveOutAndCancelledBeforeMoving =>
     let duty := movingOutOfJurisdiction
     { dutyApplies := duty
       violated := duty.and reportedMoveOutAndCancelledBeforeMoving.not }⟩

theorem art10_move_out_duty_iff (a b : FactStatus) :
    (art10MoveOutRegistrationDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art10_move_out_duty_negated_iff (a b : FactStatus) :
    (art10MoveOutRegistrationDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art10_move_out_duty_undetermined_iff (a b : FactStatus) :
    (art10MoveOutRegistrationDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art10_move_out_violation_iff (a b : FactStatus) :
    (art10MoveOutRegistrationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art10_move_out_violation_negated_iff (a b : FactStatus) :
    (art10MoveOutRegistrationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art10_move_out_violation_undetermined_iff (a b : FactStatus) :
    (art10MoveOutRegistrationDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第10条第2款：公民由农村迁往城市，必须持有城市劳动部门的录用证明、学校的录取证明或者城市户口登记机关的准予迁入的证明，向常住地户口登记机关申请办理迁出手续。 -/
@[legal_model] def art10RuralToCityProofRequirement :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 10 "2"
        "公民由农村迁往城市，必须持有城市劳动部门的录用证明，学校的录取证明，或者城市户口登记机关的准予迁入的证明，向常住地户口登记机关申请办理迁出手续。"
     methods := [.literal]
     conclusion := "公民由农村迁往城市（`ruralToCityMove`）而未持有城市劳动部门的录用证明、学校的录取证明或者城市户口登记机关的准予迁入的证明（`heldAdmissionProof` 否定）的，违反第10条第2款证明要求成立；不属于农村迁往城市或者已持有证明的，违反否定；混合待核的，未定。"
     scopeNote := "只核第10条第2款公民由农村迁往城市必须持有城市劳动部门的录用证明、学校的录取证明或者城市户口登记机关的准予迁入的证明的要求。是否属于农村迁往城市、是否持有任一证明作为外部事实提供；是否向常住地户口登记机关申请办理迁出手续并入第10条第1款迁出登记义务。"
     externalFacts := [
       "公民是否由农村迁往城市（`ruralToCityMove`）",
       "是否持有城市劳动部门的录用证明、学校的录取证明或者城市户口登记机关的准予迁入的证明（`heldAdmissionProof`）"
     ] },
   fun ruralToCityMove heldAdmissionProof =>
     ruralToCityMove.and heldAdmissionProof.not⟩

theorem art10_rural_to_city_proof_iff (a b : FactStatus) :
    art10RuralToCityProofRequirement.expected a b = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art10_rural_to_city_proof_negated_iff (a b : FactStatus) :
    art10RuralToCityProofRequirement.expected a b = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art10_rural_to_city_proof_undetermined_iff (a b : FactStatus) :
    art10RuralToCityProofRequirement.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .negated) ∧ ¬ (a = .negated ∨ b = .established) := by
  cases a <;> cases b <;> decide

theorem art10_rural_to_city_proof_boundaries :
    art10RuralToCityProofRequirement.expected .established .negated = .established ∧
      art10RuralToCityProofRequirement.expected .negated .negated = .negated ∧
      art10RuralToCityProofRequirement.expected .established .established = .negated ∧
      art10RuralToCityProofRequirement.expected .negated .established = .negated := by
  decide

theorem art10_rural_to_city_proof_unknown_boundaries :
    art10RuralToCityProofRequirement.expected .undetermined .negated = .undetermined ∧
      art10RuralToCityProofRequirement.expected .established .undetermined = .undetermined ∧
      art10RuralToCityProofRequirement.expected .negated .undetermined = .negated ∧
      art10RuralToCityProofRequirement.expected .undetermined .established = .negated := by
  decide

/-- 第10条第3款：公民迁往边防地区，必须经过常住地县、市、市辖区公安机关批准。 -/
@[legal_model] def art10BorderAreaApprovalRequirement :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 10 "3"
        "公民迁往边防地区，必须经过常住地县、市、市辖区公安机关批准。"
     methods := [.literal]
     conclusion := "公民迁往边防地区（`movedToBorderArea`）而未经过常住地县、市、市辖区公安机关批准（`approvedByPublicSecurity` 否定）的，违反第10条第3款批准要求成立；未迁往边防地区或者已经批准的，违反否定；混合待核的，未定。"
     scopeNote := "只核第10条第3款公民迁往边防地区必须经过常住地县、市、市辖区公安机关批准的要求。是否属于迁往边防地区、是否经过批准作为外部事实提供。"
     externalFacts := [
       "公民是否迁往边防地区（`movedToBorderArea`）",
       "是否经过常住地县、市、市辖区公安机关批准（`approvedByPublicSecurity`）"
     ] },
   fun movedToBorderArea approvedByPublicSecurity =>
     movedToBorderArea.and approvedByPublicSecurity.not⟩

theorem art10_border_approval_iff (a b : FactStatus) :
    art10BorderAreaApprovalRequirement.expected a b = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art10_border_approval_negated_iff (a b : FactStatus) :
    art10BorderAreaApprovalRequirement.expected a b = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art10_border_approval_undetermined_iff (a b : FactStatus) :
    art10BorderAreaApprovalRequirement.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .negated) ∧ ¬ (a = .negated ∨ b = .established) := by
  cases a <;> cases b <;> decide

theorem art10_border_approval_boundaries :
    art10BorderAreaApprovalRequirement.expected .established .negated = .established ∧
      art10BorderAreaApprovalRequirement.expected .negated .negated = .negated ∧
      art10BorderAreaApprovalRequirement.expected .established .established = .negated ∧
      art10BorderAreaApprovalRequirement.expected .negated .established = .negated := by
  decide

theorem art10_border_approval_unknown_boundaries :
    art10BorderAreaApprovalRequirement.expected .undetermined .negated = .undetermined ∧
      art10BorderAreaApprovalRequirement.expected .established .undetermined = .undetermined ∧
      art10BorderAreaApprovalRequirement.expected .negated .undetermined = .negated ∧
      art10BorderAreaApprovalRequirement.expected .undetermined .established = .negated := by
  decide

/-- 第11条：被征集服现役的公民，在入伍前，由本人或者户主持应征公民入伍通知书向常住地户口登记机关申报迁出登记，注销户口，不发迁移证件。 -/
@[legal_model] structure Art11EnlistmentOutcome where
  /-- 被征集服现役的公民入伍前，持应征公民入伍通知书申报迁出登记、注销户口的义务成立 -/
  dutyApplies : FactStatus
  /-- 被征集服现役的公民入伍前未持应征公民入伍通知书申报迁出登记、注销户口 -/
  violated : FactStatus

@[legal_model] def art11EnlistmentMoveOutDuty :
    LegalModel (FactStatus → FactStatus → Art11EnlistmentOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 11 "1"
        "被征集服现役的公民，在入伍前，由本人或者户主持应征公民入伍通知书向常住地户口登记机关申报迁出登记，注销户口，不发迁移证件。"
     methods := [.literal]
     conclusion := "公民被征集服现役（`enlistedForActiveService`）时，在入伍前由本人或者户主持应征公民入伍通知书向常住地户口登记机关申报迁出登记、注销户口（`reportedMoveOutWithEnlistmentNotice`）的义务（`dutyApplies`）成立；义务成立而未在入伍前履行的，违反（`violated`）成立；义务成立而履行情况未定的，未定；未被征集服现役的不设义务。"
     scopeNote := "只核第11条被征集服现役的公民在入伍前由本人或者户主持应征公民入伍通知书向常住地户口登记机关申报迁出登记、注销户口的义务。是否被征集服现役、是否在入伍前持入伍通知书申报作为外部事实提供；不发迁移证件属法律后果而不在本模型展开。"
     externalFacts := [
       "公民是否被征集服现役（`enlistedForActiveService`）",
       "是否在入伍前由本人或者户主持应征公民入伍通知书向常住地户口登记机关申报迁出登记、注销户口（`reportedMoveOutWithEnlistmentNotice`）"
     ] },
   fun enlistedForActiveService reportedMoveOutWithEnlistmentNotice =>
     let duty := enlistedForActiveService
     { dutyApplies := duty
       violated := duty.and reportedMoveOutWithEnlistmentNotice.not }⟩

theorem art11_enlistment_move_out_duty_iff (a b : FactStatus) :
    (art11EnlistmentMoveOutDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art11_enlistment_move_out_duty_negated_iff (a b : FactStatus) :
    (art11EnlistmentMoveOutDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art11_enlistment_move_out_duty_undetermined_iff (a b : FactStatus) :
    (art11EnlistmentMoveOutDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art11_enlistment_move_out_violation_iff (a b : FactStatus) :
    (art11EnlistmentMoveOutDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art11_enlistment_move_out_violation_negated_iff (a b : FactStatus) :
    (art11EnlistmentMoveOutDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art11_enlistment_move_out_violation_undetermined_iff (a b : FactStatus) :
    (art11EnlistmentMoveOutDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第12条：被逮捕的人犯，由逮捕机关在通知人犯家属的同时，通知人犯常住地户口登记机关注销户口。 -/
@[legal_model] structure Art12ArrestCancellationOutcome where
  /-- 逮捕机关逮捕人犯并通知家属时，同时通知人犯常住地户口登记机关注销户口的义务成立 -/
  dutyApplies : FactStatus
  /-- 逮捕机关逮捕人犯并通知家属而未同时通知常住地户口登记机关注销户口 -/
  violated : FactStatus

@[legal_model] def art12ArrestCancellationDuty :
    LegalModel (FactStatus → FactStatus → Art12ArrestCancellationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 12 "1"
        "被逮捕的人犯，由逮捕机关在通知人犯家属的同时，通知人犯常住地户口登记机关注销户口。"
     methods := [.literal]
     conclusion := "逮捕机关逮捕人犯（`arrestedAndFamilyNotified`）时，在通知人犯家属的同时通知人犯常住地户口登记机关注销户口（`notifiedHabitualResidenceRegistryToCancel`）的义务（`dutyApplies`）成立；义务成立而未通知的，违反（`violated`）成立；义务成立而通知情况未定的，未定；未逮捕人犯的不设义务。"
     scopeNote := "只核第12条被逮捕的人犯由逮捕机关在通知人犯家属的同时通知人犯常住地户口登记机关注销户口的义务。是否逮捕、是否同时通知家属与常住地户口登记机关作为外部事实提供。"
     externalFacts := [
       "逮捕机关是否逮捕人犯并通知人犯家属（`arrestedAndFamilyNotified`）",
       "是否通知人犯常住地户口登记机关注销户口（`notifiedHabitualResidenceRegistryToCancel`）"
     ] },
   fun arrestedAndFamilyNotified notifiedHabitualResidenceRegistryToCancel =>
     let duty := arrestedAndFamilyNotified
     { dutyApplies := duty
       violated := duty.and notifiedHabitualResidenceRegistryToCancel.not }⟩

theorem art12_arrest_cancellation_duty_iff (a b : FactStatus) :
    (art12ArrestCancellationDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art12_arrest_cancellation_duty_negated_iff (a b : FactStatus) :
    (art12ArrestCancellationDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art12_arrest_cancellation_duty_undetermined_iff (a b : FactStatus) :
    (art12ArrestCancellationDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art12_arrest_cancellation_violation_iff (a b : FactStatus) :
    (art12ArrestCancellationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art12_arrest_cancellation_violation_negated_iff (a b : FactStatus) :
    (art12ArrestCancellationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art12_arrest_cancellation_violation_undetermined_iff (a b : FactStatus) :
    (art12ArrestCancellationDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第13条第1款：公民迁移，从到达迁入地的时候起，城市在三日以内，由本人或者户主持迁移证件向户口登记机关申报迁入登记。 -/
@[legal_model] def art13UrbanMoveInDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 13 "1"
        "公民迁移，从到达迁入地的时候起，城市在三日以内，农村在十日以内，由本人或者户主持迁移证件向户口登记机关申报迁入登记，缴销迁移证件。"
     methods := [.literal]
     conclusion := "公民迁移到达城市迁入地（`arrivedAtUrbanDestination`）后，自到达迁入地的时候起的日数（`daysSinceArrival`）超过三日仍未申报迁入登记的，违反第13条第1款城市三日以内申报迁入登记的期限义务成立；三日以内申报的不成立；日数未核定（none）且已到达城市迁入地的，未定；未到达城市迁入地的不成立。"
     scopeNote := "只核第13条第1款公民迁移从到达迁入地的时候起城市在三日以内申报迁入登记的期限义务。农村在十日以内申报迁入登记另设模型；是否持迁移证件、缴销迁移证件以及第13条第2款没有迁移证件公民凭证件申报迁入登记另不在本模型展开。`daysSinceArrival` 为自到达迁入地的时候起至申报迁入登记之日止的日历日数；未核定的填 none。"
     externalFacts := [
       "公民是否迁移到达城市迁入地（`arrivedAtUrbanDestination`）",
       "自到达迁入地的时候起至申报迁入登记之日止的日数（`daysSinceArrival`；未核定的填 none）"
     ] },
   fun arrivedAtUrbanDestination daysSinceArrival =>
     arrivedAtUrbanDestination.and (match daysSinceArrival with
       | none => .undetermined
       | some n => FactStatus.ofBool (3 < n))⟩

theorem art13_urban_move_in_spec_none (a : FactStatus) :
    art13UrbanMoveInDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art13_urban_move_in_spec_some (a : FactStatus) (n : Nat) :
    art13UrbanMoveInDeadline.expected a (some n) = a.and (FactStatus.ofBool (3 < n)) := by
  cases a <;> rfl

theorem art13_urban_move_in_spec_some_true (a : FactStatus) (n : Nat) (h : 3 < n) :
    art13UrbanMoveInDeadline.expected a (some n) = a := by
  rw [art13_urban_move_in_spec_some]
  have hb : FactStatus.ofBool (3 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art13_urban_move_in_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 3 < n) :
    art13UrbanMoveInDeadline.expected a (some n) = .negated := by
  rw [art13_urban_move_in_spec_some]
  have hb : FactStatus.ofBool (3 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art13_urban_move_in_iff (a : FactStatus) (d : Option Nat) :
    art13UrbanMoveInDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => 3 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 3 < n
      · rw [art13_urban_move_in_spec_some_true _ _ h]
        simp [h]
      · rw [art13_urban_move_in_spec_some_false _ _ h]
        simp [h]

theorem art13_urban_move_in_negated_iff (a : FactStatus) (d : Option Nat) :
    art13UrbanMoveInDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 3 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 3 < n
      · rw [art13_urban_move_in_spec_some_true _ _ h]
        simp [h]
      · rw [art13_urban_move_in_spec_some_false _ _ h]
        simp [h]

theorem art13_urban_move_in_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art13UrbanMoveInDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 3 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 3 < n
      · rw [art13_urban_move_in_spec_some_true _ _ h]
        simp [h]
      · rw [art13_urban_move_in_spec_some_false _ _ h]
        simp [h]

theorem art13_urban_move_in_boundaries :
    art13UrbanMoveInDeadline.expected .established (some 4) = .established ∧
      art13UrbanMoveInDeadline.expected .undetermined (some 4) = .undetermined ∧
      art13UrbanMoveInDeadline.expected .negated (some 4) = .negated ∧
      art13UrbanMoveInDeadline.expected .established (some 3) = .negated := by
  decide

theorem art13_urban_move_in_unknown_boundaries :
    art13UrbanMoveInDeadline.expected .established none = .undetermined ∧
      art13UrbanMoveInDeadline.expected .undetermined none = .undetermined ∧
      art13UrbanMoveInDeadline.expected .negated none = .negated ∧
      art13UrbanMoveInDeadline.expected .established (some 3) = .negated := by
  decide

/-- 第13条第1款：公民迁移，从到达迁入地的时候起，农村在十日以内，由本人或者户主持迁移证件向户口登记机关申报迁入登记。 -/
@[legal_model] def art13RuralMoveInDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 13 "1"
        "公民迁移，从到达迁入地的时候起，城市在三日以内，农村在十日以内，由本人或者户主持迁移证件向户口登记机关申报迁入登记，缴销迁移证件。"
     methods := [.literal]
     conclusion := "公民迁移到达农村迁入地（`arrivedAtRuralDestination`）后，自到达迁入地的时候起的日数（`daysSinceArrival`）超过十日仍未申报迁入登记的，违反第13条第1款农村十日以内申报迁入登记的期限义务成立；十日以内申报的不成立；日数未核定（none）且已到达农村迁入地的，未定；未到达农村迁入地的不成立。"
     scopeNote := "只核第13条第1款公民迁移从到达迁入地的时候起农村在十日以内申报迁入登记的期限义务。城市在三日以内申报迁入登记另设模型；是否持迁移证件、缴销迁移证件以及第13条第2款没有迁移证件公民凭证件申报迁入登记另不在本模型展开。`daysSinceArrival` 为自到达迁入地的时候起至申报迁入登记之日止的日历日数；未核定的填 none。"
     externalFacts := [
       "公民是否迁移到达农村迁入地（`arrivedAtRuralDestination`）",
       "自到达迁入地的时候起至申报迁入登记之日止的日数（`daysSinceArrival`；未核定的填 none）"
     ] },
   fun arrivedAtRuralDestination daysSinceArrival =>
     arrivedAtRuralDestination.and (match daysSinceArrival with
       | none => .undetermined
       | some n => FactStatus.ofBool (10 < n))⟩

theorem art13_rural_move_in_spec_none (a : FactStatus) :
    art13RuralMoveInDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art13_rural_move_in_spec_some (a : FactStatus) (n : Nat) :
    art13RuralMoveInDeadline.expected a (some n) = a.and (FactStatus.ofBool (10 < n)) := by
  cases a <;> rfl

theorem art13_rural_move_in_spec_some_true (a : FactStatus) (n : Nat) (h : 10 < n) :
    art13RuralMoveInDeadline.expected a (some n) = a := by
  rw [art13_rural_move_in_spec_some]
  have hb : FactStatus.ofBool (10 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art13_rural_move_in_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 10 < n) :
    art13RuralMoveInDeadline.expected a (some n) = .negated := by
  rw [art13_rural_move_in_spec_some]
  have hb : FactStatus.ofBool (10 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art13_rural_move_in_iff (a : FactStatus) (d : Option Nat) :
    art13RuralMoveInDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => 10 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 10 < n
      · rw [art13_rural_move_in_spec_some_true _ _ h]
        simp [h]
      · rw [art13_rural_move_in_spec_some_false _ _ h]
        simp [h]

theorem art13_rural_move_in_negated_iff (a : FactStatus) (d : Option Nat) :
    art13RuralMoveInDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 10 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 10 < n
      · rw [art13_rural_move_in_spec_some_true _ _ h]
        simp [h]
      · rw [art13_rural_move_in_spec_some_false _ _ h]
        simp [h]

theorem art13_rural_move_in_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art13RuralMoveInDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 10 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 10 < n
      · rw [art13_rural_move_in_spec_some_true _ _ h]
        simp [h]
      · rw [art13_rural_move_in_spec_some_false _ _ h]
        simp [h]

theorem art13_rural_move_in_boundaries :
    art13RuralMoveInDeadline.expected .established (some 11) = .established ∧
      art13RuralMoveInDeadline.expected .undetermined (some 11) = .undetermined ∧
      art13RuralMoveInDeadline.expected .negated (some 11) = .negated ∧
      art13RuralMoveInDeadline.expected .established (some 10) = .negated := by
  decide

theorem art13_rural_move_in_unknown_boundaries :
    art13RuralMoveInDeadline.expected .established none = .undetermined ∧
      art13RuralMoveInDeadline.expected .undetermined none = .undetermined ∧
      art13RuralMoveInDeadline.expected .negated none = .negated ∧
      art13RuralMoveInDeadline.expected .established (some 10) = .negated := by
  decide

/-- 第14条：被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人，在迁移的时候，必须经过户口登记机关转报县、市、市辖区人民法院或者公安机关批准，才可以办理迁出登记。 -/
@[legal_model] structure Art14SpecialMoveApprovalOutcome where
  /-- 被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人迁移时，经批准办理迁出登记的义务成立 -/
  dutyApplies : FactStatus
  /-- 被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人迁移时未经批准办理迁出登记 -/
  violated : FactStatus

@[legal_model] def art14SpecialMoveApprovalDuty :
    LegalModel (FactStatus → FactStatus → Art14SpecialMoveApprovalOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 14 "1"
        "被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人，在迁移的时候，必须经过户口登记机关转报县、市、市辖区人民法院或者公安机关批准，才可以办理迁出登记。"
     methods := [.literal]
     conclusion := "被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人迁移（`specialStatusPersonMoved`）时，经户口登记机关转报县、市、市辖区人民法院或者公安机关批准办理迁出登记（`approvedForMoveOutByCourtOrPublicSecurity`）的义务（`dutyApplies`）成立；义务成立而未经批准办理迁出登记的，违反（`violated`）成立；义务成立而批准情况未定的，未定；不存在该等身份人员迁移的，本模型不设该义务。"
     scopeNote := "只核第14条被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人在迁移时须经户口登记机关转报县、市、市辖区人民法院或者公安机关批准办理迁出登记的义务。是否属于该等人员、是否经批准作为外部事实提供；到达迁入地后应当立即向户口登记机关申报迁入登记另设模型。"
     externalFacts := [
       "被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人是否迁移（`specialStatusPersonMoved`）",
       "是否经户口登记机关转报县、市、市辖区人民法院或者公安机关批准办理迁出登记（`approvedForMoveOutByCourtOrPublicSecurity`）"
     ] },
   fun specialStatusPersonMoved approvedForMoveOutByCourtOrPublicSecurity =>
     let duty := specialStatusPersonMoved
     { dutyApplies := duty
       violated := duty.and approvedForMoveOutByCourtOrPublicSecurity.not }⟩

theorem art14_special_move_approval_duty_iff (a b : FactStatus) :
    (art14SpecialMoveApprovalDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art14_special_move_approval_duty_negated_iff (a b : FactStatus) :
    (art14SpecialMoveApprovalDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art14_special_move_approval_duty_undetermined_iff (a b : FactStatus) :
    (art14SpecialMoveApprovalDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art14_special_move_approval_violation_iff (a b : FactStatus) :
    (art14SpecialMoveApprovalDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art14_special_move_approval_violation_negated_iff (a b : FactStatus) :
    (art14SpecialMoveApprovalDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art14_special_move_approval_violation_undetermined_iff (a b : FactStatus) :
    (art14SpecialMoveApprovalDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第14条：被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人，到达迁入地后，应当立即向户口登记机关申报迁入登记。 -/
@[legal_model] structure Art14ImmediateMoveInOutcome where
  /-- 该等人员到达迁入地后，立即向户口登记机关申报迁入登记的义务成立 -/
  dutyApplies : FactStatus
  /-- 该等人员到达迁入地后未立即向户口登记机关申报迁入登记 -/
  violated : FactStatus

@[legal_model] def art14ImmediateMoveInReportDuty :
    LegalModel (FactStatus → FactStatus → Art14ImmediateMoveInOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 14 "1"
        "被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人，在迁移的时候，必须经过户口登记机关转报县、市、市辖区人民法院或者公安机关批准，才可以办理迁出登记；到达迁入地后，应当立即向户口登记机关申报迁入登记。"
     methods := [.literal]
     conclusion := "被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人到达迁入地（`specialStatusPersonArrivedAtDestination`）后，立即向户口登记机关申报迁入登记（`immediatelyReportedMoveIn`）的义务（`dutyApplies`）成立；义务成立而未立即申报迁入登记的，违反（`violated`）成立；义务成立而申报情况未定的，未定；未到达迁入地的，本模型不设该义务。"
     scopeNote := "只核第14条被假释、缓刑的犯人，被管制分子和其他依法被剥夺政治权利的人到达迁入地后应当立即向户口登记机关申报迁入登记的义务。是否立即申报作为外部事实提供；迁移前的批准与迁出登记另设模型。"
     externalFacts := [
       "该等人员是否到达迁入地（`specialStatusPersonArrivedAtDestination`）",
       "是否立即向户口登记机关申报迁入登记（`immediatelyReportedMoveIn`）"
     ] },
   fun specialStatusPersonArrivedAtDestination immediatelyReportedMoveIn =>
     let duty := specialStatusPersonArrivedAtDestination
     { dutyApplies := duty
       violated := duty.and immediatelyReportedMoveIn.not }⟩

theorem art14_immediate_move_in_duty_iff (a b : FactStatus) :
    (art14ImmediateMoveInReportDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art14_immediate_move_in_duty_negated_iff (a b : FactStatus) :
    (art14ImmediateMoveInReportDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art14_immediate_move_in_duty_undetermined_iff (a b : FactStatus) :
    (art14ImmediateMoveInReportDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art14_immediate_move_in_violation_iff (a b : FactStatus) :
    (art14ImmediateMoveInReportDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art14_immediate_move_in_violation_negated_iff (a b : FactStatus) :
    (art14ImmediateMoveInReportDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art14_immediate_move_in_violation_undetermined_iff (a b : FactStatus) :
    (art14ImmediateMoveInReportDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第15条第1款：公民在常住地市、县范围以外的城市暂住三日以上的，由暂住地的户主或者本人在三日以内向户口登记机关申报暂住登记。 -/
@[legal_model] def art15TemporaryResidenceDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 15 "1"
        "公民在常住地市、县范围以外的城市暂住三日以上的，由暂住地的户主或者本人在三日以内向户口登记机关申报暂住登记，离开前申报注销。"
     methods := [.literal]
     conclusion := "公民在常住地市、县范围以外的城市暂住三日以上（`temporarilyResidingInOtherCityOverThreeDays`）的，自暂住之日起的日数（`daysToTemporaryRegistration`）超过三日仍未向户口登记机关申报暂住登记的，违反第15条第1款三日以内申报暂住登记的期限义务成立；三日以内申报的不成立；日数未核定（none）且符合暂住三日以上情形的，未定；不符合暂住三日以上情形的不成立。"
     scopeNote := "只核第15条第1款公民在常住地市、县范围以外的城市暂住三日以上的由暂住地的户主或者本人在三日以内向户口登记机关申报暂住登记的期限义务。离开前申报注销、暂住在旅店的由旅店设置旅客登记簿随时登记、第15条第2款暂住登记范围例外另不在本模型展开。`daysToTemporaryRegistration` 为自暂住之日起至申报暂住登记之日止的日历日数；未核定的填 none。"
     externalFacts := [
       "公民是否在常住地市、县范围以外的城市暂住三日以上（`temporarilyResidingInOtherCityOverThreeDays`）",
       "自暂住之日起至申报暂住登记之日止的日数（`daysToTemporaryRegistration`；未核定的填 none）"
     ] },
   fun temporarilyResidingInOtherCityOverThreeDays daysToTemporaryRegistration =>
     temporarilyResidingInOtherCityOverThreeDays.and (match daysToTemporaryRegistration with
       | none => .undetermined
       | some n => FactStatus.ofBool (3 < n))⟩

theorem art15_temporary_residence_spec_none (a : FactStatus) :
    art15TemporaryResidenceDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art15_temporary_residence_spec_some (a : FactStatus) (n : Nat) :
    art15TemporaryResidenceDeadline.expected a (some n) = a.and (FactStatus.ofBool (3 < n)) := by
  cases a <;> rfl

theorem art15_temporary_residence_spec_some_true (a : FactStatus) (n : Nat) (h : 3 < n) :
    art15TemporaryResidenceDeadline.expected a (some n) = a := by
  rw [art15_temporary_residence_spec_some]
  have hb : FactStatus.ofBool (3 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art15_temporary_residence_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 3 < n) :
    art15TemporaryResidenceDeadline.expected a (some n) = .negated := by
  rw [art15_temporary_residence_spec_some]
  have hb : FactStatus.ofBool (3 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art15_temporary_residence_iff (a : FactStatus) (d : Option Nat) :
    art15TemporaryResidenceDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => 3 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 3 < n
      · rw [art15_temporary_residence_spec_some_true _ _ h]
        simp [h]
      · rw [art15_temporary_residence_spec_some_false _ _ h]
        simp [h]

theorem art15_temporary_residence_negated_iff (a : FactStatus) (d : Option Nat) :
    art15TemporaryResidenceDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 3 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 3 < n
      · rw [art15_temporary_residence_spec_some_true _ _ h]
        simp [h]
      · rw [art15_temporary_residence_spec_some_false _ _ h]
        simp [h]

theorem art15_temporary_residence_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art15TemporaryResidenceDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 3 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 3 < n
      · rw [art15_temporary_residence_spec_some_true _ _ h]
        simp [h]
      · rw [art15_temporary_residence_spec_some_false _ _ h]
        simp [h]

theorem art15_temporary_residence_boundaries :
    art15TemporaryResidenceDeadline.expected .established (some 4) = .established ∧
      art15TemporaryResidenceDeadline.expected .undetermined (some 4) = .undetermined ∧
      art15TemporaryResidenceDeadline.expected .negated (some 4) = .negated ∧
      art15TemporaryResidenceDeadline.expected .established (some 3) = .negated := by
  decide

theorem art15_temporary_residence_unknown_boundaries :
    art15TemporaryResidenceDeadline.expected .established none = .undetermined ∧
      art15TemporaryResidenceDeadline.expected .undetermined none = .undetermined ∧
      art15TemporaryResidenceDeadline.expected .negated none = .negated ∧
      art15TemporaryResidenceDeadline.expected .established (some 3) = .negated := by
  decide

/-- 第16条：公民因私事离开常住地外出、暂住的时间超过三个月的，应当向户口登记机关申请延长时间或者办理迁移手续。 -/
@[legal_model] structure Art16ExtendedStayOutcome where
  /-- 公民因私事离开常住地外出、暂住的时间超过三个月时，申请延长时间或者办理迁移手续的义务成立 -/
  dutyApplies : FactStatus
  /-- 公民因私事离开常住地外出、暂住的时间超过三个月而未申请延长时间或者办理迁移手续 -/
  violated : FactStatus

@[legal_model] def art16ExtendedStayReportingDuty :
    LegalModel (FactStatus → FactStatus → Art16ExtendedStayOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_001", "1958-01-09"⟩ 16 "1"
        "公民因私事离开常住地外出、暂住的时间超过三个月的，应当向户口登记机关申请延长时间或者办理迁移手续；既无理由延长时间又无迁移条件的，应当返回常住地。"
     methods := [.literal]
     conclusion := "公民因私事离开常住地外出、暂住的时间超过三个月（`leftForPrivateReasonsOverThreeMonths`）时，向户口登记机关申请延长时间或者办理迁移手续（`appliedForExtensionOrTransfer`）的义务（`dutyApplies`）成立；义务成立而未申请延长时间或者办理迁移手续的，违反（`violated`）成立；义务成立而申请情况未定的，未定；未超过三个月的不设义务。"
     scopeNote := "只核第16条公民因私事离开常住地外出、暂住的时间超过三个月的应当向户口登记机关申请延长时间或者办理迁移手续的义务。既无理由延长时间又无迁移条件的应当返回常住地的义务不在本模型展开；是否因私事、是否超过三个月作为外部事实提供。"
     externalFacts := [
       "公民是否因私事离开常住地外出、暂住的时间超过三个月（`leftForPrivateReasonsOverThreeMonths`）",
       "是否向户口登记机关申请延长时间或者办理迁移手续（`appliedForExtensionOrTransfer`）"
     ] },
   fun leftForPrivateReasonsOverThreeMonths appliedForExtensionOrTransfer =>
     let duty := leftForPrivateReasonsOverThreeMonths
     { dutyApplies := duty
       violated := duty.and appliedForExtensionOrTransfer.not }⟩

theorem art16_extended_stay_duty_iff (a b : FactStatus) :
    (art16ExtendedStayReportingDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art16_extended_stay_duty_negated_iff (a b : FactStatus) :
    (art16ExtendedStayReportingDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art16_extended_stay_duty_undetermined_iff (a b : FactStatus) :
    (art16ExtendedStayReportingDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art16_extended_stay_violation_iff (a b : FactStatus) :
    (art16ExtendedStayReportingDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art16_extended_stay_violation_negated_iff (a b : FactStatus) :
    (art16ExtendedStayReportingDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art16_extended_stay_violation_undetermined_iff (a b : FactStatus) :
    (art16ExtendedStayReportingDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide
