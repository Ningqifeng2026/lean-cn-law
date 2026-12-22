import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国疫苗管理法》：疫苗生产与批签发管理

2019 年 6 月 29 日通过，2019 年 12 月 1 日起施行。全国库行政法 `cn_04_069`。

第 24 条疫苗应当按照经核准的生产工艺和质量控制标准进行生产和检验，生产全过程应当符合药品生产质量管理规范的要求。疫苗上市许可持有人应当按照规定对疫苗生产全过程和疫苗质量进行审核、检验。
第 25 条疫苗上市许可持有人应当建立完整的生产质量管理体系，持续加强偏差管理，采用信息化手段如实记录生产、检验过程中形成的所有数据，确保生产全过程持续符合法定要求。
第 26 条国家实行疫苗批签发制度。每批疫苗销售前或者进口时，应当经国务院药品监督管理部门指定的批签发机构按照相关技术要求进行审核、检验。符合要求的，发给批签发证明；不符合要求的，发给不予批签发通知书。不予批签发的疫苗不得销售，并应当由省、自治区、直辖市人民政府药品监督管理部门监督销毁；不予批签发的进口疫苗应当由口岸所在地药品监督管理部门监督销毁或者依法进行其他处理。国务院药品监督管理部门、批签发机构应当及时公布上市疫苗批签发结果，供公众查询。
第 27 条申请疫苗批签发应当按照规定向批签发机构提供批生产及检验记录摘要等资料和同批号产品等样品。进口疫苗还应当提供原产地证明、批签发证明；在原产地免予批签发的，应当提供免予批签发证明。
第 28 条预防、控制传染病疫情或者应对突发事件急需的疫苗，经国务院药品监督管理部门批准，免予批签发。
第 29 条疫苗批签发应当逐批进行资料审核和抽样检验。疫苗批签发检验项目和检验频次应当根据疫苗质量风险评估情况进行动态调整。对疫苗批签发申请资料或者样品的真实性有疑问，或者存在其他需要进一步核实的情况的，批签发机构应当予以核实，必要时应当采用现场抽样检验等方式组织开展现场核实。
第 30 条批签发机构在批签发过程中发现疫苗存在重大质量风险的，应当及时向国务院药品监督管理部门和省、自治区、直辖市人民政府药品监督管理部门报告。接到报告的部门应当立即对疫苗上市许可持有人进行现场检查，根据检查结果通知批签发机构对疫苗上市许可持有人的相关产品或者所有产品不予批签发或者暂停批签发，并责令疫苗上市许可持有人整改。疫苗上市许可持有人应当立即整改，并及时将整改情况向责令其整改的部门报告。
第 31 条对生产工艺偏差、质量差异、生产过程中的故障和事故以及采取的措施，疫苗上市许可持有人应当如实记录，并在相应批产品申请批签发的文件中载明；可能影响疫苗质量的，疫苗上市许可持有人应当立即采取措施，并向省、自治区、直辖市人民政府药品监督管理部门报告。
-/

namespace CnLaw.Semantics.Administrative.PublicHealth.VaccineProductionAndBatchRelease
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

/-- 每批疫苗销售前或者进口时未经指定批签发机构审核、检验并取得批签发证明的禁止 -/
@[legal_model] def art26SaleOrImportWithoutBatchReleaseProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 26 "2"
        "每批疫苗销售前或者进口时，应当经国务院药品监督管理部门指定的批签发机构按照相关技术要求进行审核、检验。"
     methods := [.literal]
     conclusion := "每批疫苗销售前或者进口时，应当经国务院药品监督管理部门指定的批签发机构按照相关技术要求进行审核、检验；符合要求的，发给批签发证明。"
     scopeNote := "只核第 26 条第 2 款每批疫苗销售前或者进口时须经指定批签发机构审核、检验的禁止。销售或者进口行为与未经审核检验并取得批签发证明作为两个外部要件；是否符合要求由外部认定。"
     externalFacts := [
       "是否属于每批疫苗销售前或者进口（`batchVaccineSoldOrImported`）",
       "是否未经指定批签发机构审核、检验并取得批签发证明（`withoutBatchReleaseReviewOrCertificate`）"
     ] },
   fun batchVaccineSoldOrImported withoutBatchReleaseReviewOrCertificate => batchVaccineSoldOrImported.and withoutBatchReleaseReviewOrCertificate⟩


theorem art26_without_batch_release_iff (a b : FactStatus) :
    art26SaleOrImportWithoutBatchReleaseProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art26_without_batch_release_negated_iff (a b : FactStatus) :
    art26SaleOrImportWithoutBatchReleaseProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art26_without_batch_release_undetermined_iff (a b : FactStatus) :
    art26SaleOrImportWithoutBatchReleaseProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art26_without_batch_release_boundaries :
    art26SaleOrImportWithoutBatchReleaseProhibition.expected .established .established = .established ∧
      art26SaleOrImportWithoutBatchReleaseProhibition.expected .negated .established = .negated ∧
      art26SaleOrImportWithoutBatchReleaseProhibition.expected .established .negated = .negated ∧
      art26SaleOrImportWithoutBatchReleaseProhibition.expected .negated .negated = .negated := by
  decide

theorem art26_without_batch_release_unknown_boundaries :
    art26SaleOrImportWithoutBatchReleaseProhibition.expected .undetermined .established = .undetermined ∧
      art26SaleOrImportWithoutBatchReleaseProhibition.expected .established .undetermined = .undetermined ∧
      art26SaleOrImportWithoutBatchReleaseProhibition.expected .negated .undetermined = .negated ∧
      art26SaleOrImportWithoutBatchReleaseProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 不予批签发的疫苗不得销售的禁止 -/
@[legal_model] def art26SaleOfDeniedVaccineProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 26 "3"
        "不予批签发的疫苗不得销售，并应当由省、自治区、直辖市人民政府药品监督管理部门监督销毁；"
     methods := [.literal]
     conclusion := "不予批签发的疫苗不得销售，并应当由省、自治区、直辖市人民政府药品监督管理部门监督销毁；不予批签发的进口疫苗应当由口岸所在地药品监督管理部门监督销毁或者依法进行其他处理。"
     scopeNote := "只核第 26 条第 3 款不予批签发的疫苗不得销售的禁止。是否被不予批签发、是否销售作为外部事实提供；监督销毁义务另设模型。"
     externalFacts := [
       "疫苗是否被不予批签发（`vaccineDeniedBatchRelease`）",
       "是否销售了不予批签发的疫苗（`soldDeniedVaccine`）"
     ] },
   fun vaccineDeniedBatchRelease soldDeniedVaccine => vaccineDeniedBatchRelease.and soldDeniedVaccine⟩


theorem art26_denied_vaccine_sale_iff (a b : FactStatus) :
    art26SaleOfDeniedVaccineProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art26_denied_vaccine_sale_negated_iff (a b : FactStatus) :
    art26SaleOfDeniedVaccineProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art26_denied_vaccine_sale_undetermined_iff (a b : FactStatus) :
    art26SaleOfDeniedVaccineProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art26_denied_vaccine_sale_boundaries :
    art26SaleOfDeniedVaccineProhibition.expected .established .established = .established ∧
      art26SaleOfDeniedVaccineProhibition.expected .negated .established = .negated ∧
      art26SaleOfDeniedVaccineProhibition.expected .established .negated = .negated ∧
      art26SaleOfDeniedVaccineProhibition.expected .negated .negated = .negated := by
  decide

theorem art26_denied_vaccine_sale_unknown_boundaries :
    art26SaleOfDeniedVaccineProhibition.expected .undetermined .established = .undetermined ∧
      art26SaleOfDeniedVaccineProhibition.expected .established .undetermined = .undetermined ∧
      art26SaleOfDeniedVaccineProhibition.expected .negated .undetermined = .negated ∧
      art26SaleOfDeniedVaccineProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 省、自治区、直辖市人民政府药品监督管理部门对不予批签发的境内疫苗监督销毁，口岸所在地药品监督管理部门对不予批签发的进口疫苗监督销毁或者依法作其他处理的义务 -/
@[legal_model] structure Art26SupervisedDestructionOutcome where
  /-- 省、自治区、直辖市人民政府药品监督管理部门对不予批签发的境内疫苗监督销毁，口岸所在地药品监督管理部门对不予批签发的进口疫苗监督销毁或者依法作其他处理的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art26SupervisedDestructionDuty :
    LegalModel (FactStatus → FactStatus → Art26SupervisedDestructionOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 26 "3"
        "不予批签发的疫苗不得销售，并应当由省、自治区、直辖市人民政府药品监督管理部门监督销毁；不予批签发的进口疫苗应当由口岸所在地药品监督管理部门监督销毁或者依法进行其他处理。"
     methods := [.literal]
     conclusion := "不予批签发的疫苗不得销售，并应当由省、自治区、直辖市人民政府药品监督管理部门监督销毁；不予批签发的进口疫苗应当由口岸所在地药品监督管理部门监督销毁或者依法进行其他处理。"
     scopeNote := "只核第 26 条第 3 款对不予批签发疫苗由省级药品监督管理部门监督销毁、由口岸所在地药品监督管理部门监督销毁或者依法作其他处理的义务，境内与进口两种情形合并为一个履行要件。"
     externalFacts := [
       "疫苗是否被不予批签发（`vaccineDeniedBatchRelease`）",
       "是否由法定药品监督管理部门监督销毁或者依法作其他处理（`supervisedDestructionOrLawfulHandling`）"
     ] },
   fun vaccineDeniedBatchRelease supervisedDestructionOrLawfulHandling =>
     let duty := vaccineDeniedBatchRelease
     { dutyApplies := duty
       violated := vaccineDeniedBatchRelease.and supervisedDestructionOrLawfulHandling.not }⟩


theorem art26_destruction_duty_iff (a b : FactStatus) :
    (art26SupervisedDestructionDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art26_destruction_duty_negated_iff (a b : FactStatus) :
    (art26SupervisedDestructionDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art26_destruction_duty_undetermined_iff (a b : FactStatus) :
    (art26SupervisedDestructionDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art26_destruction_violation_iff (a b : FactStatus) :
    (art26SupervisedDestructionDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art26_destruction_violation_negated_iff (a b : FactStatus) :
    (art26SupervisedDestructionDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art26_destruction_violation_undetermined_iff (a b : FactStatus) :
    (art26SupervisedDestructionDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 国务院药品监督管理部门、批签发机构及时公布上市疫苗批签发结果供公众查询的义务 -/
@[legal_model] structure Art26PublishResultsOutcome where
  /-- 国务院药品监督管理部门、批签发机构及时公布上市疫苗批签发结果供公众查询的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art26PublishBatchReleaseResultsDuty :
    LegalModel (FactStatus → FactStatus → Art26PublishResultsOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 26 "4"
        "国务院药品监督管理部门、批签发机构应当及时公布上市疫苗批签发结果，供公众查询。"
     methods := [.literal]
     conclusion := "国务院药品监督管理部门、批签发机构应当及时公布上市疫苗批签发结果，供公众查询。"
     scopeNote := "只核第 26 条第 4 款国务院药品监督管理部门、批签发机构及时公布上市疫苗批签发结果的义务。主体身份、是否及时公布作为外部事实提供。"
     externalFacts := [
       "是否为国务院药品监督管理部门或者批签发机构（`isNmpaOrBatchReleaseAgency`）",
       "是否及时公布上市疫苗批签发结果供公众查询（`publishedBatchReleaseResultsTimely`）"
     ] },
   fun isNmpaOrBatchReleaseAgency publishedBatchReleaseResultsTimely =>
     let duty := isNmpaOrBatchReleaseAgency
     { dutyApplies := duty
       violated := isNmpaOrBatchReleaseAgency.and publishedBatchReleaseResultsTimely.not }⟩


theorem art26_publish_results_duty_iff (a b : FactStatus) :
    (art26PublishBatchReleaseResultsDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art26_publish_results_duty_negated_iff (a b : FactStatus) :
    (art26PublishBatchReleaseResultsDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art26_publish_results_duty_undetermined_iff (a b : FactStatus) :
    (art26PublishBatchReleaseResultsDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art26_publish_results_violation_iff (a b : FactStatus) :
    (art26PublishBatchReleaseResultsDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art26_publish_results_violation_negated_iff (a b : FactStatus) :
    (art26PublishBatchReleaseResultsDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art26_publish_results_violation_undetermined_iff (a b : FactStatus) :
    (art26PublishBatchReleaseResultsDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 申请疫苗批签发时提供批生产及检验记录摘要等资料、同批号样品以及进口疫苗原产地证明、批签发证明或者免予批签发证明的义务 -/
@[legal_model] structure Art27ApplicationMaterialsOutcome where
  /-- 申请疫苗批签发时提供批生产及检验记录摘要等资料、同批号样品以及进口疫苗原产地证明、批签发证明或者免予批签发证明的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art27BatchReleaseApplicationMaterialsDuty :
    LegalModel (FactStatus → FactStatus → Art27ApplicationMaterialsOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 27 "1"
        "申请疫苗批签发应当按照规定向批签发机构提供批生产及检验记录摘要等资料和同批号产品等样品。进口疫苗还应当提供原产地证明、批签发证明；在原产地免予批签发的，应当提供免予批签发证明。"
     methods := [.literal]
     conclusion := "申请疫苗批签发应当按照规定向批签发机构提供批生产及检验记录摘要等资料和同批号产品等样品。进口疫苗还应当提供原产地证明、批签发证明；在原产地免予批签发的，应当提供免予批签发证明。"
     scopeNote := "只核第 27 条第 1 款申请疫苗批签发时提供资料、样品和进口疫苗原产地证明、批签发证明或者免予批签发证明的义务，各类材料合并为一个履行要件。"
     externalFacts := [
       "是否申请疫苗批签发（`appliedForVaccineBatchRelease`）",
       "是否按规定提供记录摘要等资料、同批号样品以及进口疫苗原产地证明、批签发证明或者免予批签发证明（`providedRequiredMaterialsSamplesAndCertificates`）"
     ] },
   fun appliedForVaccineBatchRelease providedRequiredMaterialsSamplesAndCertificates =>
     let duty := appliedForVaccineBatchRelease
     { dutyApplies := duty
       violated := appliedForVaccineBatchRelease.and providedRequiredMaterialsSamplesAndCertificates.not }⟩


theorem art27_application_materials_duty_iff (a b : FactStatus) :
    (art27BatchReleaseApplicationMaterialsDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art27_application_materials_duty_negated_iff (a b : FactStatus) :
    (art27BatchReleaseApplicationMaterialsDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art27_application_materials_duty_undetermined_iff (a b : FactStatus) :
    (art27BatchReleaseApplicationMaterialsDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art27_application_materials_violation_iff (a b : FactStatus) :
    (art27BatchReleaseApplicationMaterialsDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art27_application_materials_violation_negated_iff (a b : FactStatus) :
    (art27BatchReleaseApplicationMaterialsDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art27_application_materials_violation_undetermined_iff (a b : FactStatus) :
    (art27BatchReleaseApplicationMaterialsDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 批签发机构对疫苗批签发逐批进行资料审核和抽样检验的义务 -/
@[legal_model] structure Art29BatchReviewOutcome where
  /-- 批签发机构对疫苗批签发逐批进行资料审核和抽样检验的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art29BatchByBatchReviewAndSamplingDuty :
    LegalModel (FactStatus → FactStatus → Art29BatchReviewOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 29 "1"
        "疫苗批签发应当逐批进行资料审核和抽样检验。"
     methods := [.literal]
     conclusion := "疫苗批签发应当逐批进行资料审核和抽样检验。"
     scopeNote := "只核第 29 条第 1 款逐批进行资料审核和抽样检验的义务。检验项目和频次动态调整属于技术裁量，未单设模型。"
     externalFacts := [
       "是否收到疫苗批签发申请（`batchReleaseApplicationReceived`）",
       "是否逐批进行资料审核和抽样检验（`conductedBatchByBatchReviewAndSampling`）"
     ] },
   fun batchReleaseApplicationReceived conductedBatchByBatchReviewAndSampling =>
     let duty := batchReleaseApplicationReceived
     { dutyApplies := duty
       violated := batchReleaseApplicationReceived.and conductedBatchByBatchReviewAndSampling.not }⟩


theorem art29_batch_review_duty_iff (a b : FactStatus) :
    (art29BatchByBatchReviewAndSamplingDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art29_batch_review_duty_negated_iff (a b : FactStatus) :
    (art29BatchByBatchReviewAndSamplingDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art29_batch_review_duty_undetermined_iff (a b : FactStatus) :
    (art29BatchByBatchReviewAndSamplingDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art29_batch_review_violation_iff (a b : FactStatus) :
    (art29BatchByBatchReviewAndSamplingDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art29_batch_review_violation_negated_iff (a b : FactStatus) :
    (art29BatchByBatchReviewAndSamplingDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art29_batch_review_violation_undetermined_iff (a b : FactStatus) :
    (art29BatchByBatchReviewAndSamplingDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 对疫苗批签发申请资料或者样品真实性有疑问或者存在其他需要进一步核实情况时，批签发机构予以核实并在必要时现场抽样检验的义务 -/
@[legal_model] structure Art29VerificationOutcome where
  /-- 对疫苗批签发申请资料或者样品真实性有疑问或者存在其他需要进一步核实情况时，批签发机构予以核实并在必要时现场抽样检验的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art29VerificationOfAuthenticityDuty :
    LegalModel (FactStatus → FactStatus → Art29VerificationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 29 "2"
        "对疫苗批签发申请资料或者样品的真实性有疑问，或者存在其他需要进一步核实的情况的，批签发机构应当予以核实，必要时应当采用现场抽样检验等方式组织开展现场核实。"
     methods := [.literal]
     conclusion := "对疫苗批签发申请资料或者样品的真实性有疑问，或者存在其他需要进一步核实的情况的，批签发机构应当予以核实，必要时应当采用现场抽样检验等方式组织开展现场核实。"
     scopeNote := "只核第 29 条第 2 款批签发机构对申请资料或者样品真实性疑问予以核实并在必要时现场抽样检验的义务。是否存在疑问、是否需要现场核实、是否核实作为外部事实提供。"
     externalFacts := [
       "对申请资料或者样品的真实性是否有疑问或者是否存在需要进一步核实的情况（`doubtsOnAuthenticityOrNeedForFurtherVerification`）",
       "是否予以核实并在必要时采用现场抽样检验等方式开展现场核实（`verifiedAndConductedOnSiteSamplingWhenNecessary`）"
     ] },
   fun doubtsOnAuthenticityOrNeedForFurtherVerification verifiedAndConductedOnSiteSamplingWhenNecessary =>
     let duty := doubtsOnAuthenticityOrNeedForFurtherVerification
     { dutyApplies := duty
       violated := doubtsOnAuthenticityOrNeedForFurtherVerification.and verifiedAndConductedOnSiteSamplingWhenNecessary.not }⟩


theorem art29_verification_duty_iff (a b : FactStatus) :
    (art29VerificationOfAuthenticityDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art29_verification_duty_negated_iff (a b : FactStatus) :
    (art29VerificationOfAuthenticityDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art29_verification_duty_undetermined_iff (a b : FactStatus) :
    (art29VerificationOfAuthenticityDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art29_verification_violation_iff (a b : FactStatus) :
    (art29VerificationOfAuthenticityDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art29_verification_violation_negated_iff (a b : FactStatus) :
    (art29VerificationOfAuthenticityDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art29_verification_violation_undetermined_iff (a b : FactStatus) :
    (art29VerificationOfAuthenticityDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 批签发机构在批签发过程中发现疫苗存在重大质量风险时及时向国务院药品监督管理部门和省级药品监督管理部门报告的义务 -/
@[legal_model] structure Art30MajorRiskReportOutcome where
  /-- 批签发机构在批签发过程中发现疫苗存在重大质量风险时及时向国务院药品监督管理部门和省级药品监督管理部门报告的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art30MajorQualityRiskReportDuty :
    LegalModel (FactStatus → FactStatus → Art30MajorRiskReportOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 30 "1"
        "批签发机构在批签发过程中发现疫苗存在重大质量风险的，应当及时向国务院药品监督管理部门和省、自治区、直辖市人民政府药品监督管理部门报告。"
     methods := [.literal]
     conclusion := "批签发机构在批签发过程中发现疫苗存在重大质量风险的，应当及时向国务院药品监督管理部门和省、自治区、直辖市人民政府药品监督管理部门报告。"
     scopeNote := "只核第 30 条第 1 款批签发机构发现重大质量风险时及时向国务院药品监督管理部门和省级药品监督管理部门报告的义务。是否发现重大质量风险、是否及时报告作为外部事实提供。"
     externalFacts := [
       "批签发过程中是否发现疫苗存在重大质量风险（`majorQualityRiskFoundDuringBatchRelease`）",
       "是否及时向国务院药品监督管理部门和省级药品监督管理部门报告（`reportedToNmpaAndProvincialDrugAdminTimely`）"
     ] },
   fun majorQualityRiskFoundDuringBatchRelease reportedToNmpaAndProvincialDrugAdminTimely =>
     let duty := majorQualityRiskFoundDuringBatchRelease
     { dutyApplies := duty
       violated := majorQualityRiskFoundDuringBatchRelease.and reportedToNmpaAndProvincialDrugAdminTimely.not }⟩


theorem art30_major_risk_report_duty_iff (a b : FactStatus) :
    (art30MajorQualityRiskReportDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art30_major_risk_report_duty_negated_iff (a b : FactStatus) :
    (art30MajorQualityRiskReportDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art30_major_risk_report_duty_undetermined_iff (a b : FactStatus) :
    (art30MajorQualityRiskReportDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art30_major_risk_report_violation_iff (a b : FactStatus) :
    (art30MajorQualityRiskReportDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art30_major_risk_report_violation_negated_iff (a b : FactStatus) :
    (art30MajorQualityRiskReportDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art30_major_risk_report_violation_undetermined_iff (a b : FactStatus) :
    (art30MajorQualityRiskReportDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 接到重大质量风险报告的部门立即对疫苗上市许可持有人现场检查，根据检查结果通知批签发机构不予或者暂停批签发，并责令持有人整改的义务 -/
@[legal_model] structure Art30InspectionAndSuspensionOutcome where
  /-- 接到重大质量风险报告的部门立即对疫苗上市许可持有人现场检查，根据检查结果通知批签发机构不予或者暂停批签发，并责令持有人整改的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art30OnSiteInspectionAndSuspensionDuty :
    LegalModel (FactStatus → FactStatus → Art30InspectionAndSuspensionOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 30 "2"
        "接到报告的部门应当立即对疫苗上市许可持有人进行现场检查，根据检查结果通知批签发机构对疫苗上市许可持有人的相关产品或者所有产品不予批签发或者暂停批签发，并责令疫苗上市许可持有人整改。"
     methods := [.literal]
     conclusion := "接到报告的部门应当立即对疫苗上市许可持有人进行现场检查，根据检查结果通知批签发机构对疫苗上市许可持有人的相关产品或者所有产品不予批签发或者暂停批签发，并责令疫苗上市许可持有人整改。"
     scopeNote := "只核第 30 条第 2 款接到报告的部门立即现场检查、通知不予或者暂停批签发并责令整改的义务，三项要求合并为一个履行要件；检查结果作为通知内容的依据，具体处理由外部判断。"
     externalFacts := [
       "是否接到第 30 条第 1 款规定的重大质量风险报告（`majorRiskReportReceivedByCompetentDepartment`）",
       "是否立即现场检查、根据检查结果通知批签发机构不予或者暂停批签发并责令持有人整改（`conductedImmediateInspectionAndNotifiedReleaseSuspensionAndOrderedRectification`）"
     ] },
   fun majorRiskReportReceivedByCompetentDepartment conductedImmediateInspectionAndNotifiedReleaseSuspensionAndOrderedRectification =>
     let duty := majorRiskReportReceivedByCompetentDepartment
     { dutyApplies := duty
       violated := majorRiskReportReceivedByCompetentDepartment.and conductedImmediateInspectionAndNotifiedReleaseSuspensionAndOrderedRectification.not }⟩


theorem art30_inspection_suspension_duty_iff (a b : FactStatus) :
    (art30OnSiteInspectionAndSuspensionDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art30_inspection_suspension_duty_negated_iff (a b : FactStatus) :
    (art30OnSiteInspectionAndSuspensionDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art30_inspection_suspension_duty_undetermined_iff (a b : FactStatus) :
    (art30OnSiteInspectionAndSuspensionDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art30_inspection_suspension_violation_iff (a b : FactStatus) :
    (art30OnSiteInspectionAndSuspensionDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art30_inspection_suspension_violation_negated_iff (a b : FactStatus) :
    (art30OnSiteInspectionAndSuspensionDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art30_inspection_suspension_violation_undetermined_iff (a b : FactStatus) :
    (art30OnSiteInspectionAndSuspensionDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 疫苗上市许可持有人被责令整改后立即整改并及时将整改情况向责令其整改的部门报告的义务 -/
@[legal_model] structure Art30RectificationOutcome where
  /-- 疫苗上市许可持有人被责令整改后立即整改并及时将整改情况向责令其整改的部门报告的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art30HolderRectificationDuty :
    LegalModel (FactStatus → FactStatus → Art30RectificationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 30 "2"
        "疫苗上市许可持有人应当立即整改，并及时将整改情况向责令其整改的部门报告。"
     methods := [.literal]
     conclusion := "疫苗上市许可持有人应当立即整改，并及时将整改情况向责令其整改的部门报告。"
     scopeNote := "只核第 30 条第 2 款疫苗上市许可持有人被责令整改后立即整改并及时报告整改情况的义务，整改与报告合并为一个履行要件。"
     externalFacts := [
       "持有人是否被责令整改（`orderedToRectifyByCompetentDepartment`）",
       "是否立即整改并及时将整改情况向责令其整改的部门报告（`rectifiedImmediatelyAndReportedTimely`）"
     ] },
   fun orderedToRectifyByCompetentDepartment rectifiedImmediatelyAndReportedTimely =>
     let duty := orderedToRectifyByCompetentDepartment
     { dutyApplies := duty
       violated := orderedToRectifyByCompetentDepartment.and rectifiedImmediatelyAndReportedTimely.not }⟩


theorem art30_rectification_duty_iff (a b : FactStatus) :
    (art30HolderRectificationDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art30_rectification_duty_negated_iff (a b : FactStatus) :
    (art30HolderRectificationDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art30_rectification_duty_undetermined_iff (a b : FactStatus) :
    (art30HolderRectificationDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art30_rectification_violation_iff (a b : FactStatus) :
    (art30HolderRectificationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art30_rectification_violation_negated_iff (a b : FactStatus) :
    (art30HolderRectificationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art30_rectification_violation_undetermined_iff (a b : FactStatus) :
    (art30HolderRectificationDuty.expected a b).violated = .undetermined ↔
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

end CnLaw.Semantics.Administrative.PublicHealth.VaccineProductionAndBatchRelease
