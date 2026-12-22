import CnLaw.Kernel.LegalModel.Attributes

/-!
# 《农业技术推广法》未履行职责的处分边界

本文件逐条核对 2024-04-26 修正的《中华人民共和国农业技术推广法》第34、35条。

- 第34条：各级人民政府有关部门及其工作人员未依照本法规定履行职责的处分；
- 第35条：国家农业技术推广机构及其工作人员未依照本法规定履行职责的责令限期改正、通报批评与处分。

各模型以 `FactStatus` 三态表示事实要件（已确认、已否定、未定），用强 Kleene ∧/∨ 合成。
-/

namespace CnLaw.Semantics.Economic.AgriculturalTechExtension.Liability

open CnLaw CnLaw.Organization

/-! ## 第34条 各级人民政府有关部门及其工作人员未履行职责的处分 -/

/-- 第34条的后果：对直接负责的主管人员和其他直接责任人员依法给予处分。 -/
@[legal_model] structure DepartmentDutyLiability where
  /-- 对直接负责的主管人员和其他直接责任人员依法给予处分 -/
  discipline : FactStatus

@[legal_model] def departmentDutyLiability :
    LegalModel (FactStatus → DepartmentDutyLiability) :=
  ⟨{ source := ⟨⟨.registered "cn_05_014", "2024-04-26", 34, "1"⟩,
       "各级人民政府有关部门及其工作人员未依照本法规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。"⟩
     methods := [.literal]
     conclusion := "各级人民政府有关部门及其工作人员未依照本法规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。"
     scopeNote := "只核第34条处分的触发（未依照本法规定履行职责），不判断处分种类、幅度以及“未履行职责”所违反的具体条文（须回到本法各条核对）。"
     externalFacts := [
       "各级人民政府有关部门或其工作人员未依照本法规定履行职责的事实"
     ] },
   fun failDuty =>
     { discipline := failDuty }⟩

theorem department_duty_discipline_iff (failDuty : FactStatus) :
    (departmentDutyLiability.expected failDuty).discipline = .established ↔
      failDuty = .established := by
  cases failDuty <;> decide

theorem department_duty_discipline_negated_iff (failDuty : FactStatus) :
    (departmentDutyLiability.expected failDuty).discipline = .negated ↔
      failDuty = .negated := by
  cases failDuty <;> decide

theorem department_duty_discipline_undetermined_iff (failDuty : FactStatus) :
    (departmentDutyLiability.expected failDuty).discipline = .undetermined ↔
      failDuty = .undetermined := by
  cases failDuty <;> decide

theorem department_duty_boundaries :
    (departmentDutyLiability.expected .established).discipline = .established ∧
    (departmentDutyLiability.expected .negated).discipline = .negated ∧
    (departmentDutyLiability.expected .undetermined).discipline = .undetermined := by
  decide

/-! ## 第35条 国家农业技术推广机构及其工作人员未履行职责的责任 -/

/-- 第35条的两项后果：责令限期改正、通报批评；处分。 -/
@[legal_model] structure InstitutionDutyLiability where
  /-- 由主管机关责令限期改正、通报批评 -/
  rectification : FactStatus
  /-- 对直接负责的主管人员和其他直接责任人员依法给予处分 -/
  discipline : FactStatus

@[legal_model] def institutionDutyLiability :
    LegalModel (FactStatus → InstitutionDutyLiability) :=
  ⟨{ source := ⟨⟨.registered "cn_05_014", "2024-04-26", 35, "1"⟩,
       "国家农业技术推广机构及其工作人员未依照本法规定履行职责的，由主管机关责令限期改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。"⟩
     methods := [.literal]
     conclusion := "国家农业技术推广机构及其工作人员未依照本法规定履行职责的，由主管机关责令限期改正、通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。"
     scopeNote := "只核第35条责令改正通报批评与处分的触发（未依照本法规定履行职责），不判断主管机关、改正期限、处分种类与幅度。"
     externalFacts := [
       "国家农业技术推广机构或其工作人员未依照本法规定履行职责的事实"
     ] },
   fun failDuty =>
     { rectification := failDuty
       discipline := failDuty }⟩

theorem institution_duty_rectification_iff (failDuty : FactStatus) :
    (institutionDutyLiability.expected failDuty).rectification = .established ↔
      failDuty = .established := by
  cases failDuty <;> decide

theorem institution_duty_rectification_negated_iff (failDuty : FactStatus) :
    (institutionDutyLiability.expected failDuty).rectification = .negated ↔
      failDuty = .negated := by
  cases failDuty <;> decide

theorem institution_duty_rectification_undetermined_iff (failDuty : FactStatus) :
    (institutionDutyLiability.expected failDuty).rectification = .undetermined ↔
      failDuty = .undetermined := by
  cases failDuty <;> decide

theorem institution_duty_discipline_iff (failDuty : FactStatus) :
    (institutionDutyLiability.expected failDuty).discipline = .established ↔
      failDuty = .established := by
  cases failDuty <;> decide

theorem institution_duty_discipline_negated_iff (failDuty : FactStatus) :
    (institutionDutyLiability.expected failDuty).discipline = .negated ↔
      failDuty = .negated := by
  cases failDuty <;> decide

theorem institution_duty_discipline_undetermined_iff (failDuty : FactStatus) :
    (institutionDutyLiability.expected failDuty).discipline = .undetermined ↔
      failDuty = .undetermined := by
  cases failDuty <;> decide

theorem institution_duty_boundaries :
    (institutionDutyLiability.expected .established).rectification = .established ∧
    (institutionDutyLiability.expected .negated).rectification = .negated ∧
    (institutionDutyLiability.expected .undetermined).discipline = .undetermined ∧
    (institutionDutyLiability.expected .established).discipline = .established := by
  decide

end CnLaw.Semantics.Economic.AgriculturalTechExtension.Liability
