import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国疫苗管理法》：疫苗生产质量管理与偏差控制

2019 年 6 月 29 日通过，2019 年 12 月 1 日起施行。全国库行政法 `cn_04_069`。

第 24 条疫苗应当按照经核准的生产工艺和质量控制标准进行生产和检验，生产全过程应当符合药品生产质量管理规范的要求。疫苗上市许可持有人应当按照规定对疫苗生产全过程和疫苗质量进行审核、检验。
第 25 条疫苗上市许可持有人应当建立完整的生产质量管理体系，持续加强偏差管理，采用信息化手段如实记录生产、检验过程中形成的所有数据，确保生产全过程持续符合法定要求。
第 31 条对生产工艺偏差、质量差异、生产过程中的故障和事故以及采取的措施，疫苗上市许可持有人应当如实记录，并在相应批产品申请批签发的文件中载明；可能影响疫苗质量的，疫苗上市许可持有人应当立即采取措施，并向省、自治区、直辖市人民政府药品监督管理部门报告。
-/

namespace CnLaw.Semantics.Administrative.VaccineAdministration.VaccineProductionQualityAndDeviationControl
open CnLaw CnLaw.Organization


/-- 疫苗按照经核准的生产工艺和质量控制标准进行生产和检验，生产全过程符合药品生产质量管理规范的义务 -/
@[legal_model] structure Art24ApprovedProcessAndGmpOutcome where
  /-- 疫苗按照经核准的生产工艺和质量控制标准进行生产和检验，生产全过程符合药品生产质量管理规范的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art24ApprovedProcessAndGmpDuty :
    LegalModel (FactStatus → FactStatus → Art24ApprovedProcessAndGmpOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 24 "1"
        "疫苗应当按照经核准的生产工艺和质量控制标准进行生产和检验，生产全过程应当符合药品生产质量管理规范的要求。"
     methods := [.literal]
     conclusion := "疫苗应当按照经核准的生产工艺和质量控制标准进行生产和检验，生产全过程应当符合药品生产质量管理规范的要求。"
     scopeNote := "只核第 24 条第 1 款疫苗生产、检验符合经核准工艺和质量控制标准及药品生产质量管理规范的义务。是否从事疫苗生产、是否符合要求作为外部事实提供。"
     externalFacts := [
       "是否从事疫苗生产和检验（`vaccineProductionConducted`）",
       "是否按照经核准的生产工艺和质量控制标准生产检验并符合药品生产质量管理规范（`followedApprovedProcessAndGmp`）"
     ] },
   fun vaccineProductionConducted followedApprovedProcessAndGmp =>
     let duty := vaccineProductionConducted
     { dutyApplies := duty
       violated := vaccineProductionConducted.and followedApprovedProcessAndGmp.not }⟩


theorem art24_approved_process_duty_iff (a b : FactStatus) :
    (art24ApprovedProcessAndGmpDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art24_approved_process_duty_negated_iff (a b : FactStatus) :
    (art24ApprovedProcessAndGmpDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art24_approved_process_duty_undetermined_iff (a b : FactStatus) :
    (art24ApprovedProcessAndGmpDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art24_approved_process_violation_iff (a b : FactStatus) :
    (art24ApprovedProcessAndGmpDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art24_approved_process_violation_negated_iff (a b : FactStatus) :
    (art24ApprovedProcessAndGmpDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art24_approved_process_violation_undetermined_iff (a b : FactStatus) :
    (art24ApprovedProcessAndGmpDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 疫苗上市许可持有人按照规定对疫苗生产全过程和疫苗质量进行审核、检验的义务 -/
@[legal_model] structure Art24HolderReviewAndTestOutcome where
  /-- 疫苗上市许可持有人按照规定对疫苗生产全过程和疫苗质量进行审核、检验的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art24HolderReviewAndTestDuty :
    LegalModel (FactStatus → FactStatus → Art24HolderReviewAndTestOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 24 "2"
        "疫苗上市许可持有人应当按照规定对疫苗生产全过程和疫苗质量进行审核、检验。"
     methods := [.literal]
     conclusion := "疫苗上市许可持有人应当按照规定对疫苗生产全过程和疫苗质量进行审核、检验。"
     scopeNote := "只核第 24 条第 2 款疫苗上市许可持有人对生产全过程和疫苗质量审核、检验的义务。持有人身份、是否按规定审核检验作为外部事实提供。"
     externalFacts := [
       "是否为疫苗上市许可持有人（`isVaccineMarketingAuthorizationHolder`）",
       "是否按照规定对生产全过程和疫苗质量进行审核、检验（`reviewedAndTestedProductionAndQuality`）"
     ] },
   fun isVaccineMarketingAuthorizationHolder reviewedAndTestedProductionAndQuality =>
     let duty := isVaccineMarketingAuthorizationHolder
     { dutyApplies := duty
       violated := isVaccineMarketingAuthorizationHolder.and reviewedAndTestedProductionAndQuality.not }⟩


theorem art24_holder_review_duty_iff (a b : FactStatus) :
    (art24HolderReviewAndTestDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art24_holder_review_duty_negated_iff (a b : FactStatus) :
    (art24HolderReviewAndTestDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art24_holder_review_duty_undetermined_iff (a b : FactStatus) :
    (art24HolderReviewAndTestDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art24_holder_review_violation_iff (a b : FactStatus) :
    (art24HolderReviewAndTestDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art24_holder_review_violation_negated_iff (a b : FactStatus) :
    (art24HolderReviewAndTestDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art24_holder_review_violation_undetermined_iff (a b : FactStatus) :
    (art24HolderReviewAndTestDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 疫苗上市许可持有人建立完整的生产质量管理体系、持续加强偏差管理、采用信息化手段如实记录生产和检验数据的义务 -/
@[legal_model] structure Art25QualitySystemOutcome where
  /-- 疫苗上市许可持有人建立完整的生产质量管理体系、持续加强偏差管理、采用信息化手段如实记录生产和检验数据的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art25QualitySystemAndDeviationDuty :
    LegalModel (FactStatus → FactStatus → Art25QualitySystemOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 25 "1"
        "疫苗上市许可持有人应当建立完整的生产质量管理体系，持续加强偏差管理，采用信息化手段如实记录生产、检验过程中形成的所有数据，确保生产全过程持续符合法定要求。"
     methods := [.literal]
     conclusion := "疫苗上市许可持有人应当建立完整的生产质量管理体系，持续加强偏差管理，采用信息化手段如实记录生产、检验过程中形成的所有数据，确保生产全过程持续符合法定要求。"
     scopeNote := "只核第 25 条第 1 款疫苗上市许可持有人建立生产质量管理体系、持续加强偏差管理并如实记录数据的义务，三项要求合并为一个履行要件。"
     externalFacts := [
       "是否为疫苗上市许可持有人（`isVaccineMarketingAuthorizationHolder`）",
       "是否建立完整的生产质量管理体系、持续加强偏差管理并如实记录生产检验数据（`establishedQualitySystemAndDeviationRecords`）"
     ] },
   fun isVaccineMarketingAuthorizationHolder establishedQualitySystemAndDeviationRecords =>
     let duty := isVaccineMarketingAuthorizationHolder
     { dutyApplies := duty
       violated := isVaccineMarketingAuthorizationHolder.and establishedQualitySystemAndDeviationRecords.not }⟩


theorem art25_quality_system_duty_iff (a b : FactStatus) :
    (art25QualitySystemAndDeviationDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art25_quality_system_duty_negated_iff (a b : FactStatus) :
    (art25QualitySystemAndDeviationDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art25_quality_system_duty_undetermined_iff (a b : FactStatus) :
    (art25QualitySystemAndDeviationDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art25_quality_system_violation_iff (a b : FactStatus) :
    (art25QualitySystemAndDeviationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art25_quality_system_violation_negated_iff (a b : FactStatus) :
    (art25QualitySystemAndDeviationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art25_quality_system_violation_undetermined_iff (a b : FactStatus) :
    (art25QualitySystemAndDeviationDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 对生产工艺偏差、质量差异、生产过程中的故障和事故以及采取的措施，疫苗上市许可持有人如实记录并在相应批产品申请批签发的文件中载明的义务 -/
@[legal_model] structure Art31DeviationRecordOutcome where
  /-- 对生产工艺偏差、质量差异、生产过程中的故障和事故以及采取的措施，疫苗上市许可持有人如实记录并在相应批产品申请批签发的文件中载明的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art31DeviationRecordDuty :
    LegalModel (FactStatus → FactStatus → Art31DeviationRecordOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 31 "1"
        "对生产工艺偏差、质量差异、生产过程中的故障和事故以及采取的措施，疫苗上市许可持有人应当如实记录，并在相应批产品申请批签发的文件中载明；"
     methods := [.literal]
     conclusion := "对生产工艺偏差、质量差异、生产过程中的故障和事故以及采取的措施，疫苗上市许可持有人应当如实记录，并在相应批产品申请批签发的文件中载明。"
     scopeNote := "只核第 31 条第 1 款前半句对工艺偏差、质量差异、故障和事故以及所采取措施如实记录并在批签发申请文件中载明的义务。是否发生偏差等、是否如实记录并载明作为外部事实提供。"
     externalFacts := [
       "是否发生生产工艺偏差、质量差异、生产过程中的故障或者事故（`deviationDifferenceFaultOrAccidentOccurred`）",
       "是否如实记录并在相应批产品申请批签发的文件中载明（`recordedTruthfullyAndStatedInBatchReleaseApplication`）"
     ] },
   fun deviationDifferenceFaultOrAccidentOccurred recordedTruthfullyAndStatedInBatchReleaseApplication =>
     let duty := deviationDifferenceFaultOrAccidentOccurred
     { dutyApplies := duty
       violated := deviationDifferenceFaultOrAccidentOccurred.and recordedTruthfullyAndStatedInBatchReleaseApplication.not }⟩


theorem art31_deviation_record_duty_iff (a b : FactStatus) :
    (art31DeviationRecordDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art31_deviation_record_duty_negated_iff (a b : FactStatus) :
    (art31DeviationRecordDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art31_deviation_record_duty_undetermined_iff (a b : FactStatus) :
    (art31DeviationRecordDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art31_deviation_record_violation_iff (a b : FactStatus) :
    (art31DeviationRecordDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art31_deviation_record_violation_negated_iff (a b : FactStatus) :
    (art31DeviationRecordDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art31_deviation_record_violation_undetermined_iff (a b : FactStatus) :
    (art31DeviationRecordDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 生产工艺偏差、质量差异、故障和事故可能影响疫苗质量时，疫苗上市许可持有人立即采取措施并向省级药品监督管理部门报告的义务 -/
@[legal_model] structure Art31QualityImpactOutcome where
  /-- 生产工艺偏差、质量差异、故障和事故可能影响疫苗质量时，疫苗上市许可持有人立即采取措施并向省级药品监督管理部门报告的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art31PotentialQualityImpactMeasuresDuty :
    LegalModel (FactStatus → FactStatus → Art31QualityImpactOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 31 "1"
        "可能影响疫苗质量的，疫苗上市许可持有人应当立即采取措施，并向省、自治区、直辖市人民政府药品监督管理部门报告。"
     methods := [.literal]
     conclusion := "可能影响疫苗质量的，疫苗上市许可持有人应当立即采取措施，并向省、自治区、直辖市人民政府药品监督管理部门报告。"
     scopeNote := "只核第 31 条第 1 款后半句可能影响疫苗质量时立即采取措施并向省级药品监督管理部门报告的义务，采取措施与报告合并为一个履行要件。"
     externalFacts := [
       "生产工艺偏差、质量差异、故障或者事故是否可能影响疫苗质量（`deviationMayAffectVaccineQuality`）",
       "是否立即采取措施并向省、自治区、直辖市人民政府药品监督管理部门报告（`tookImmediateMeasuresAndReportedToProvincialDrugAdmin`）"
     ] },
   fun deviationMayAffectVaccineQuality tookImmediateMeasuresAndReportedToProvincialDrugAdmin =>
     let duty := deviationMayAffectVaccineQuality
     { dutyApplies := duty
       violated := deviationMayAffectVaccineQuality.and tookImmediateMeasuresAndReportedToProvincialDrugAdmin.not }⟩


theorem art31_quality_impact_duty_iff (a b : FactStatus) :
    (art31PotentialQualityImpactMeasuresDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art31_quality_impact_duty_negated_iff (a b : FactStatus) :
    (art31PotentialQualityImpactMeasuresDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art31_quality_impact_duty_undetermined_iff (a b : FactStatus) :
    (art31PotentialQualityImpactMeasuresDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art31_quality_impact_violation_iff (a b : FactStatus) :
    (art31PotentialQualityImpactMeasuresDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art31_quality_impact_violation_negated_iff (a b : FactStatus) :
    (art31PotentialQualityImpactMeasuresDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art31_quality_impact_violation_undetermined_iff (a b : FactStatus) :
    (art31PotentialQualityImpactMeasuresDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

end CnLaw.Semantics.Administrative.VaccineAdministration.VaccineProductionQualityAndDeviationControl
