import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国农产品质量安全法》：农产品质量安全监督检查、应急处置与案件移送

2022 年 9 月 2 日修订通过，2023 年 1 月 1 日起施行。全国库行政法 `cn_05_038`。

第 52 条县级以上地方人民政府农业农村主管部门应当加强对农产品生产的监督管理，开展日常检查，重点检查农产品产地环境、农业投入品购买和使用、农产品生产记录、承诺达标合格证开具等情况。
第 53 条开展农产品质量安全监督检查，有权采取下列措施：……农产品生产经营者应当协助、配合农产品质量安全监督检查，不得拒绝、阻挠。
第 54 条县级以上人民政府农业农村等部门应当加强农产品质量安全信用体系建设，建立农产品生产经营者信用记录，记载行政处罚等信息，推进农产品质量安全信用信息的应用和管理。
第 55 条农产品生产经营过程中存在质量安全隐患，未及时采取措施消除的，县级以上地方人民政府农业农村主管部门可以对农产品生产经营者的法定代表人或者主要负责人进行责任约谈。农产品生产经营者应当立即采取措施，进行整改，消除隐患。
第 56 条……县级以上人民政府农业农村主管部门应当建立农产品质量安全投诉举报制度，公开投诉举报渠道，收到投诉举报后，应当及时处理。对不属于本部门职责的，应当移交有权处理的部门并书面通知投诉举报人。
第 57 条县级以上地方人民政府农业农村主管部门应当加强对农产品质量安全执法人员的专业技术培训并组织考核。不具备相应知识和能力的，不得从事农产品质量安全执法工作。
第 58 条上级人民政府应当督促下级人民政府履行农产品质量安全职责。对农产品质量安全责任落实不力、问题突出的地方人民政府，上级人民政府可以对其主要负责人进行责任约谈。被约谈的地方人民政府应当立即采取整改措施。
第 59 条国务院农业农村主管部门应当会同国务院有关部门制定国家农产品质量安全突发事件应急预案，并与国家食品安全事故应急预案相衔接。县级以上地方人民政府应当根据有关法律、行政法规的规定和上级人民政府的农产品质量安全突发事件应急预案，制定本行政区域的农产品质量安全突发事件应急预案。发生农产品质量安全事故时，有关单位和个人应当采取控制措施，及时向所在地乡镇人民政府和县级人民政府农业农村等部门报告；收到报告的机关应当按照农产品质量安全突发事件应急预案及时处理并报本级人民政府、上级人民政府有关部门。发生重大农产品质量安全事故时，按照规定上报国务院及其有关部门。任何单位和个人不得隐瞒、谎报、缓报农产品质量安全事故，不得隐匿、伪造、毁灭有关证据。
第 60 条县级以上地方人民政府市场监督管理部门依照本法和《中华人民共和国食品安全法》等法律、法规的规定，对农产品进入批发、零售市场或者生产加工企业后的生产经营活动进行监督检查。
第 61 条县级以上人民政府农业农村、市场监督管理等部门发现农产品质量安全违法行为涉嫌犯罪的，应当及时将案件移送公安机关。对移送的案件，公安机关应当及时审查；认为有犯罪事实需要追究刑事责任的，应当立案侦查。公安机关对依法不需要追究刑事责任但应当给予行政处罚的，应当及时将案件移送农业农村、市场监督管理等部门，有关部门应当依法处理。公安机关商请农业农村、市场监督管理、生态环境等部门提供检验结论、认定意见以及对涉案农产品进行无害化处理等协助的，有关部门应当及时提供、予以协助。
-/

namespace CnLaw.Semantics.Economic.AgriProductQuality.AgriculturalProductQualitySupervision
open CnLaw CnLaw.Organization


/-- 县级以上地方人民政府农业农村主管部门加强农产品生产监督管理并开展日常检查的义务 -/
@[legal_model] structure Art52DailyInspectionOutcome where
  /-- 县级以上地方人民政府农业农村主管部门加强农产品生产监督管理并开展日常检查的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art52DailyProductionInspectionDuty :
    LegalModel (FactStatus → FactStatus → Art52DailyInspectionOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 52 "1"
        "县级以上地方人民政府农业农村主管部门应当加强对农产品生产的监督管理，开展日常检查，重点检查农产品产地环境、农业投入品购买和使用、农产品生产记录、承诺达标合格证开具等情况。"
     methods := [.literal]
     conclusion := "县级以上地方人民政府农业农村主管部门应当加强对农产品生产的监督管理，开展日常检查，重点检查农产品产地环境、农业投入品购买和使用、农产品生产记录、承诺达标合格证开具等情况。"
     scopeNote := "只核第 52 条第 1 款农业农村主管部门开展日常检查并重点检查法定事项的义务。部门身份、是否开展日常检查作为外部事实提供。"
     externalFacts := [
       "是否为县级以上地方人民政府农业农村主管部门（`countyOrAboveLocalAgriRuralDept`）",
       "是否开展日常检查并重点检查产地环境、农业投入品、生产记录、承诺达标合格证等事项（`conductedDailyInspectionOfKeyMatters`）"
     ] },
   fun countyOrAboveLocalAgriRuralDept conductedDailyInspectionOfKeyMatters =>
     let duty := countyOrAboveLocalAgriRuralDept
     { dutyApplies := duty
       violated := countyOrAboveLocalAgriRuralDept.and conductedDailyInspectionOfKeyMatters.not }⟩


theorem art52_daily_inspection_duty_iff (a b : FactStatus) :
    (art52DailyProductionInspectionDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art52_daily_inspection_duty_negated_iff (a b : FactStatus) :
    (art52DailyProductionInspectionDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art52_daily_inspection_duty_undetermined_iff (a b : FactStatus) :
    (art52DailyProductionInspectionDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art52_daily_inspection_violation_iff (a b : FactStatus) :
    (art52DailyProductionInspectionDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art52_daily_inspection_violation_negated_iff (a b : FactStatus) :
    (art52DailyProductionInspectionDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art52_daily_inspection_violation_undetermined_iff (a b : FactStatus) :
    (art52DailyProductionInspectionDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 农产品生产经营者不得拒绝、阻挠农产品质量安全监督检查的禁止 -/
@[legal_model] def art53RefusalObstructionProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 53 "2"
        "农产品生产经营者应当协助、配合农产品质量安全监督检查，不得拒绝、阻挠。"
     methods := [.literal]
     conclusion := "农产品生产经营者应当协助、配合农产品质量安全监督检查，不得拒绝、阻挠。"
     scopeNote := "只核第 53 条第 2 款农产品生产经营者不得拒绝、阻挠监督检查的禁止；第 1 款七项监督检查措施为授权性规定，未单设模型。"
     externalFacts := [
       "是否开展农产品质量安全监督检查（`supervisionInspectionConducted`）",
       "农产品生产经营者是否拒绝、阻挠监督检查（`refusedOrObstructedInspection`）"
     ] },
   fun supervisionInspectionConducted refusedOrObstructedInspection => supervisionInspectionConducted.and refusedOrObstructedInspection⟩


theorem art53_refusal_obstruction_iff (a b : FactStatus) :
    art53RefusalObstructionProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art53_refusal_obstruction_negated_iff (a b : FactStatus) :
    art53RefusalObstructionProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art53_refusal_obstruction_undetermined_iff (a b : FactStatus) :
    art53RefusalObstructionProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art53_refusal_obstruction_boundaries :
    art53RefusalObstructionProhibition.expected .established .established = .established ∧
      art53RefusalObstructionProhibition.expected .negated .established = .negated ∧
      art53RefusalObstructionProhibition.expected .established .negated = .negated ∧
      art53RefusalObstructionProhibition.expected .negated .negated = .negated := by
  decide

theorem art53_refusal_obstruction_unknown_boundaries :
    art53RefusalObstructionProhibition.expected .undetermined .established = .undetermined ∧
      art53RefusalObstructionProhibition.expected .established .undetermined = .undetermined ∧
      art53RefusalObstructionProhibition.expected .negated .undetermined = .negated ∧
      art53RefusalObstructionProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 县级以上人民政府农业农村等部门加强农产品质量安全信用体系建设、建立生产经营者信用记录并推进信用信息应用管理的义务 -/
@[legal_model] structure Art54CreditSystemOutcome where
  /-- 县级以上人民政府农业农村等部门加强农产品质量安全信用体系建设、建立生产经营者信用记录并推进信用信息应用管理的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art54CreditSystemDuty :
    LegalModel (FactStatus → FactStatus → Art54CreditSystemOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 54 "1"
        "县级以上人民政府农业农村等部门应当加强农产品质量安全信用体系建设，建立农产品生产经营者信用记录，记载行政处罚等信息，推进农产品质量安全信用信息的应用和管理。"
     methods := [.literal]
     conclusion := "县级以上人民政府农业农村等部门应当加强农产品质量安全信用体系建设，建立农产品生产经营者信用记录，记载行政处罚等信息，推进农产品质量安全信用信息的应用和管理。"
     scopeNote := "只核第 54 条农业农村等部门信用体系建设、信用记录建立与信用信息应用管理的义务，各项合并为一个履行要件。"
     externalFacts := [
       "是否为县级以上人民政府农业农村等部门（`countyOrAboveAgriRuralOrRelatedDept`）",
       "是否加强信用体系建设、建立信用记录并推进信用信息应用和管理（`builtCreditSystemRecordsAndAppliedCreditInfo`）"
     ] },
   fun countyOrAboveAgriRuralOrRelatedDept builtCreditSystemRecordsAndAppliedCreditInfo =>
     let duty := countyOrAboveAgriRuralOrRelatedDept
     { dutyApplies := duty
       violated := countyOrAboveAgriRuralOrRelatedDept.and builtCreditSystemRecordsAndAppliedCreditInfo.not }⟩


theorem art54_credit_system_duty_iff (a b : FactStatus) :
    (art54CreditSystemDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art54_credit_system_duty_negated_iff (a b : FactStatus) :
    (art54CreditSystemDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art54_credit_system_duty_undetermined_iff (a b : FactStatus) :
    (art54CreditSystemDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art54_credit_system_violation_iff (a b : FactStatus) :
    (art54CreditSystemDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art54_credit_system_violation_negated_iff (a b : FactStatus) :
    (art54CreditSystemDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art54_credit_system_violation_undetermined_iff (a b : FactStatus) :
    (art54CreditSystemDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 农产品生产经营过程中存在质量安全隐患未及时消除，生产经营者被责任约谈后立即采取措施整改消除隐患的义务 -/
@[legal_model] structure Art55RectificationOutcome where
  /-- 农产品生产经营过程中存在质量安全隐患未及时消除，生产经营者被责任约谈后立即采取措施整改消除隐患的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art55ProducerRectificationDuty :
    LegalModel (FactStatus → FactStatus → Art55RectificationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 55 "1"
        "农产品生产经营者应当立即采取措施，进行整改，消除隐患。"
     methods := [.literal]
     conclusion := "农产品生产经营过程中存在质量安全隐患，未及时采取措施消除的，县级以上地方人民政府农业农村主管部门可以对农产品生产经营者的法定代表人或者主要负责人进行责任约谈。农产品生产经营者应当立即采取措施，进行整改，消除隐患。"
     scopeNote := "只核第 55 条被责任约谈后生产经营者立即采取措施整改消除隐患的义务；是否进行责任约谈属主管部门裁量，未单设义务。"
     externalFacts := [
       "农产品生产经营者是否被责任约谈（`producerSubjectedToResponsibleTalk`）",
       "是否立即采取措施、进行整改、消除隐患（`immediatelyTookRectificationMeasuresToEliminateHazard`）"
     ] },
   fun producerSubjectedToResponsibleTalk immediatelyTookRectificationMeasuresToEliminateHazard =>
     let duty := producerSubjectedToResponsibleTalk
     { dutyApplies := duty
       violated := producerSubjectedToResponsibleTalk.and immediatelyTookRectificationMeasuresToEliminateHazard.not }⟩


theorem art55_producer_rectification_duty_iff (a b : FactStatus) :
    (art55ProducerRectificationDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art55_producer_rectification_duty_negated_iff (a b : FactStatus) :
    (art55ProducerRectificationDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art55_producer_rectification_duty_undetermined_iff (a b : FactStatus) :
    (art55ProducerRectificationDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art55_producer_rectification_violation_iff (a b : FactStatus) :
    (art55ProducerRectificationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art55_producer_rectification_violation_negated_iff (a b : FactStatus) :
    (art55ProducerRectificationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art55_producer_rectification_violation_undetermined_iff (a b : FactStatus) :
    (art55ProducerRectificationDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 县级以上人民政府农业农村主管部门建立农产品质量安全投诉举报制度、公开投诉举报渠道并及时处理投诉举报的义务 -/
@[legal_model] structure Art56ComplaintHandlingOutcome where
  /-- 县级以上人民政府农业农村主管部门建立农产品质量安全投诉举报制度、公开投诉举报渠道并及时处理投诉举报的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art56ComplaintHandlingDuty :
    LegalModel (FactStatus → FactStatus → Art56ComplaintHandlingOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 56 "2"
        "县级以上人民政府农业农村主管部门应当建立农产品质量安全投诉举报制度，公开投诉举报渠道，收到投诉举报后，应当及时处理。"
     methods := [.literal]
     conclusion := "县级以上人民政府农业农村主管部门应当建立农产品质量安全投诉举报制度，公开投诉举报渠道，收到投诉举报后，应当及时处理。"
     scopeNote := "只核第 56 条第 2 款建立投诉举报制度、公开渠道、及时处理投诉举报的义务，三项合并为一个履行要件；第 1 款社会监督与检举控告权利为宣示性内容，未单设模型。"
     externalFacts := [
       "县级以上人民政府农业农村主管部门是否收到投诉举报（`complaintReceivedByAgriRuralDept`）",
       "是否建立投诉举报制度、公开投诉举报渠道并及时处理（`establishedComplaintSystemDisclosedChannelsAndHandledTimely`）"
     ] },
   fun complaintReceivedByAgriRuralDept establishedComplaintSystemDisclosedChannelsAndHandledTimely =>
     let duty := complaintReceivedByAgriRuralDept
     { dutyApplies := duty
       violated := complaintReceivedByAgriRuralDept.and establishedComplaintSystemDisclosedChannelsAndHandledTimely.not }⟩


theorem art56_complaint_handling_duty_iff (a b : FactStatus) :
    (art56ComplaintHandlingDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art56_complaint_handling_duty_negated_iff (a b : FactStatus) :
    (art56ComplaintHandlingDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art56_complaint_handling_duty_undetermined_iff (a b : FactStatus) :
    (art56ComplaintHandlingDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art56_complaint_handling_violation_iff (a b : FactStatus) :
    (art56ComplaintHandlingDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art56_complaint_handling_violation_negated_iff (a b : FactStatus) :
    (art56ComplaintHandlingDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art56_complaint_handling_violation_undetermined_iff (a b : FactStatus) :
    (art56ComplaintHandlingDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 收到不属于本部门职责的投诉举报时，移交有权处理的部门并书面通知投诉举报人的义务 -/
@[legal_model] structure Art56ReferralOutcome where
  /-- 收到不属于本部门职责的投诉举报时，移交有权处理的部门并书面通知投诉举报人的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art56ReferralDuty :
    LegalModel (FactStatus → FactStatus → Art56ReferralOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 56 "2"
        "对不属于本部门职责的，应当移交有权处理的部门并书面通知投诉举报人。"
     methods := [.literal]
     conclusion := "对不属于本部门职责的，应当移交有权处理的部门并书面通知投诉举报人。"
     scopeNote := "只核第 56 条第 2 款对不属于本部门职责的投诉举报移交有权部门并书面通知投诉举报人的义务。是否属于本部门职责、是否移交并书面通知作为外部事实提供。"
     externalFacts := [
       "投诉举报是否不属于收到部门职责范围（`complaintOutsideDepartmentJurisdiction`）",
       "是否移交有权处理的部门并书面通知投诉举报人（`referredToCompetentDeptAndNotifiedInWriting`）"
     ] },
   fun complaintOutsideDepartmentJurisdiction referredToCompetentDeptAndNotifiedInWriting =>
     let duty := complaintOutsideDepartmentJurisdiction
     { dutyApplies := duty
       violated := complaintOutsideDepartmentJurisdiction.and referredToCompetentDeptAndNotifiedInWriting.not }⟩


theorem art56_referral_duty_iff (a b : FactStatus) :
    (art56ReferralDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art56_referral_duty_negated_iff (a b : FactStatus) :
    (art56ReferralDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art56_referral_duty_undetermined_iff (a b : FactStatus) :
    (art56ReferralDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art56_referral_violation_iff (a b : FactStatus) :
    (art56ReferralDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art56_referral_violation_negated_iff (a b : FactStatus) :
    (art56ReferralDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art56_referral_violation_undetermined_iff (a b : FactStatus) :
    (art56ReferralDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 县级以上地方人民政府农业农村主管部门加强农产品质量安全执法人员专业技术培训并组织考核的义务 -/
@[legal_model] structure Art57TrainingOutcome where
  /-- 县级以上地方人民政府农业农村主管部门加强农产品质量安全执法人员专业技术培训并组织考核的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art57TrainingAndAssessmentDuty :
    LegalModel (FactStatus → FactStatus → Art57TrainingOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 57 "1"
        "县级以上地方人民政府农业农村主管部门应当加强对农产品质量安全执法人员的专业技术培训并组织考核。"
     methods := [.literal]
     conclusion := "县级以上地方人民政府农业农村主管部门应当加强对农产品质量安全执法人员的专业技术培训并组织考核。"
     scopeNote := "只核第 57 条前半句农业农村主管部门加强执法人员专业技术培训并组织考核的义务；不具备知识能力不得从事执法见禁止模型。"
     externalFacts := [
       "是否为县级以上地方人民政府农业农村主管部门（`countyOrAboveLocalAgriRuralDept`）",
       "是否加强执法人员专业技术培训并组织考核（`strengthenedTrainingAndOrganizedAssessment`）"
     ] },
   fun countyOrAboveLocalAgriRuralDept strengthenedTrainingAndOrganizedAssessment =>
     let duty := countyOrAboveLocalAgriRuralDept
     { dutyApplies := duty
       violated := countyOrAboveLocalAgriRuralDept.and strengthenedTrainingAndOrganizedAssessment.not }⟩


theorem art57_training_duty_iff (a b : FactStatus) :
    (art57TrainingAndAssessmentDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art57_training_duty_negated_iff (a b : FactStatus) :
    (art57TrainingAndAssessmentDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art57_training_duty_undetermined_iff (a b : FactStatus) :
    (art57TrainingAndAssessmentDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art57_training_violation_iff (a b : FactStatus) :
    (art57TrainingAndAssessmentDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art57_training_violation_negated_iff (a b : FactStatus) :
    (art57TrainingAndAssessmentDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art57_training_violation_undetermined_iff (a b : FactStatus) :
    (art57TrainingAndAssessmentDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 不具备相应知识和能力的人员不得从事农产品质量安全执法工作的禁止 -/
@[legal_model] def art57UnqualifiedEnforcementProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 57 "1"
        "不具备相应知识和能力的，不得从事农产品质量安全执法工作。"
     methods := [.literal]
     conclusion := "不具备相应知识和能力的，不得从事农产品质量安全执法工作。"
     scopeNote := "只核第 57 条后半句不具备相应知识能力不得从事农产品质量安全执法工作的禁止。是否从事执法工作、是否具备知识能力作为外部事实提供。"
     externalFacts := [
       "有关人员是否从事农产品质量安全执法工作（`personEngagedInQualitySafetyEnforcement`）",
       "是否不具备相应知识和能力（`lacksRelevantKnowledgeAndAbility`）"
     ] },
   fun personEngagedInQualitySafetyEnforcement lacksRelevantKnowledgeAndAbility => personEngagedInQualitySafetyEnforcement.and lacksRelevantKnowledgeAndAbility⟩


theorem art57_unqualified_enforcement_iff (a b : FactStatus) :
    art57UnqualifiedEnforcementProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art57_unqualified_enforcement_negated_iff (a b : FactStatus) :
    art57UnqualifiedEnforcementProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art57_unqualified_enforcement_undetermined_iff (a b : FactStatus) :
    art57UnqualifiedEnforcementProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art57_unqualified_enforcement_boundaries :
    art57UnqualifiedEnforcementProhibition.expected .established .established = .established ∧
      art57UnqualifiedEnforcementProhibition.expected .negated .established = .negated ∧
      art57UnqualifiedEnforcementProhibition.expected .established .negated = .negated ∧
      art57UnqualifiedEnforcementProhibition.expected .negated .negated = .negated := by
  decide

theorem art57_unqualified_enforcement_unknown_boundaries :
    art57UnqualifiedEnforcementProhibition.expected .undetermined .established = .undetermined ∧
      art57UnqualifiedEnforcementProhibition.expected .established .undetermined = .undetermined ∧
      art57UnqualifiedEnforcementProhibition.expected .negated .undetermined = .negated ∧
      art57UnqualifiedEnforcementProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 上级人民政府督促下级人民政府履行农产品质量安全职责的义务 -/
@[legal_model] structure Art58SuperiorUrgingOutcome where
  /-- 上级人民政府督促下级人民政府履行农产品质量安全职责的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art58SuperiorUrgingDuty :
    LegalModel (FactStatus → FactStatus → Art58SuperiorUrgingOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 58 "1"
        "上级人民政府应当督促下级人民政府履行农产品质量安全职责。"
     methods := [.literal]
     conclusion := "上级人民政府应当督促下级人民政府履行农产品质量安全职责。"
     scopeNote := "只核第 58 条前半句上级人民政府督促下级人民政府履行农产品质量安全职责的义务；对责任落实不力、问题突出地方政府的责任约谈属裁量，未单设义务。"
     externalFacts := [
       "是否属于上级人民政府对下级人民政府的关系（`superiorToSubordinateGovernment`）",
       "是否督促下级人民政府履行农产品质量安全职责（`urgedSubordinateToPerformQualitySafetyDuties`）"
     ] },
   fun superiorToSubordinateGovernment urgedSubordinateToPerformQualitySafetyDuties =>
     let duty := superiorToSubordinateGovernment
     { dutyApplies := duty
       violated := superiorToSubordinateGovernment.and urgedSubordinateToPerformQualitySafetyDuties.not }⟩


theorem art58_superior_urging_duty_iff (a b : FactStatus) :
    (art58SuperiorUrgingDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art58_superior_urging_duty_negated_iff (a b : FactStatus) :
    (art58SuperiorUrgingDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art58_superior_urging_duty_undetermined_iff (a b : FactStatus) :
    (art58SuperiorUrgingDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art58_superior_urging_violation_iff (a b : FactStatus) :
    (art58SuperiorUrgingDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art58_superior_urging_violation_negated_iff (a b : FactStatus) :
    (art58SuperiorUrgingDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art58_superior_urging_violation_undetermined_iff (a b : FactStatus) :
    (art58SuperiorUrgingDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 被约谈的地方人民政府立即采取整改措施的义务 -/
@[legal_model] structure Art58RectificationOutcome where
  /-- 被约谈的地方人民政府立即采取整改措施的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art58RectificationAfterTalkDuty :
    LegalModel (FactStatus → FactStatus → Art58RectificationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 58 "1"
        "被约谈的地方人民政府应当立即采取整改措施。"
     methods := [.literal]
     conclusion := "对农产品质量安全责任落实不力、问题突出的地方人民政府，上级人民政府可以对其主要负责人进行责任约谈。被约谈的地方人民政府应当立即采取整改措施。"
     scopeNote := "只核第 58 条被约谈地方人民政府立即采取整改措施的义务。是否约谈属上级政府裁量；整改措施是否落实作为外部事实提供。"
     externalFacts := [
       "地方人民政府是否被责任约谈（`localGovernmentSubjectedToResponsibleTalk`）",
       "是否立即采取整改措施（`immediatelyTookRectificationMeasures`）"
     ] },
   fun localGovernmentSubjectedToResponsibleTalk immediatelyTookRectificationMeasures =>
     let duty := localGovernmentSubjectedToResponsibleTalk
     { dutyApplies := duty
       violated := localGovernmentSubjectedToResponsibleTalk.and immediatelyTookRectificationMeasures.not }⟩


theorem art58_rectification_duty_iff (a b : FactStatus) :
    (art58RectificationAfterTalkDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art58_rectification_duty_negated_iff (a b : FactStatus) :
    (art58RectificationAfterTalkDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art58_rectification_duty_undetermined_iff (a b : FactStatus) :
    (art58RectificationAfterTalkDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art58_rectification_violation_iff (a b : FactStatus) :
    (art58RectificationAfterTalkDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art58_rectification_violation_negated_iff (a b : FactStatus) :
    (art58RectificationAfterTalkDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art58_rectification_violation_undetermined_iff (a b : FactStatus) :
    (art58RectificationAfterTalkDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 国务院农业农村主管部门会同国务院有关部门制定国家农产品质量安全突发事件应急预案并与国家食品安全事故应急预案相衔接的义务 -/
@[legal_model] structure Art59NationalPlanOutcome where
  /-- 国务院农业农村主管部门会同国务院有关部门制定国家农产品质量安全突发事件应急预案并与国家食品安全事故应急预案相衔接的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art59NationalEmergencyPlanDuty :
    LegalModel (FactStatus → FactStatus → Art59NationalPlanOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 59 "1"
        "国务院农业农村主管部门应当会同国务院有关部门制定国家农产品质量安全突发事件应急预案，并与国家食品安全事故应急预案相衔接。"
     methods := [.literal]
     conclusion := "国务院农业农村主管部门应当会同国务院有关部门制定国家农产品质量安全突发事件应急预案，并与国家食品安全事故应急预案相衔接。"
     scopeNote := "只核第 59 条第 1 款国务院农业农村主管部门会同有关部门制定国家应急预案并做好衔接的义务。主体身份、是否制定并衔接作为外部事实提供。"
     externalFacts := [
       "是否为国务院农业农村主管部门（`isStateCouncilAgriRuralDept`）",
       "是否会同国务院有关部门制定国家应急预案并与国家食品安全事故应急预案相衔接（`formulatedNationalPlanLinkedWithFoodSafetyPlan`）"
     ] },
   fun isStateCouncilAgriRuralDept formulatedNationalPlanLinkedWithFoodSafetyPlan =>
     let duty := isStateCouncilAgriRuralDept
     { dutyApplies := duty
       violated := isStateCouncilAgriRuralDept.and formulatedNationalPlanLinkedWithFoodSafetyPlan.not }⟩


theorem art59_national_plan_duty_iff (a b : FactStatus) :
    (art59NationalEmergencyPlanDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art59_national_plan_duty_negated_iff (a b : FactStatus) :
    (art59NationalEmergencyPlanDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art59_national_plan_duty_undetermined_iff (a b : FactStatus) :
    (art59NationalEmergencyPlanDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art59_national_plan_violation_iff (a b : FactStatus) :
    (art59NationalEmergencyPlanDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art59_national_plan_violation_negated_iff (a b : FactStatus) :
    (art59NationalEmergencyPlanDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art59_national_plan_violation_undetermined_iff (a b : FactStatus) :
    (art59NationalEmergencyPlanDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 县级以上地方人民政府根据法律、行政法规和上级人民政府应急预案制定本行政区域农产品质量安全突发事件应急预案的义务 -/
@[legal_model] structure Art59LocalPlanOutcome where
  /-- 县级以上地方人民政府根据法律、行政法规和上级人民政府应急预案制定本行政区域农产品质量安全突发事件应急预案的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art59LocalEmergencyPlanDuty :
    LegalModel (FactStatus → FactStatus → Art59LocalPlanOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 59 "2"
        "县级以上地方人民政府应当根据有关法律、行政法规的规定和上级人民政府的农产品质量安全突发事件应急预案，制定本行政区域的农产品质量安全突发事件应急预案。"
     methods := [.literal]
     conclusion := "县级以上地方人民政府应当根据有关法律、行政法规的规定和上级人民政府的农产品质量安全突发事件应急预案，制定本行政区域的农产品质量安全突发事件应急预案。"
     scopeNote := "只核第 59 条第 2 款县级以上地方人民政府制定本行政区域应急预案的义务。政府身份、是否依法并根据上级预案制定作为外部事实提供。"
     externalFacts := [
       "是否为县级以上地方人民政府（`countyOrAboveLocalGovernment`）",
       "是否根据法律、行政法规和上级人民政府应急预案制定本行政区域应急预案（`formulatedRegionalEmergencyPlanUnderLawAndUpperPlan`）"
     ] },
   fun countyOrAboveLocalGovernment formulatedRegionalEmergencyPlanUnderLawAndUpperPlan =>
     let duty := countyOrAboveLocalGovernment
     { dutyApplies := duty
       violated := countyOrAboveLocalGovernment.and formulatedRegionalEmergencyPlanUnderLawAndUpperPlan.not }⟩


theorem art59_local_plan_duty_iff (a b : FactStatus) :
    (art59LocalEmergencyPlanDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art59_local_plan_duty_negated_iff (a b : FactStatus) :
    (art59LocalEmergencyPlanDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art59_local_plan_duty_undetermined_iff (a b : FactStatus) :
    (art59LocalEmergencyPlanDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art59_local_plan_violation_iff (a b : FactStatus) :
    (art59LocalEmergencyPlanDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art59_local_plan_violation_negated_iff (a b : FactStatus) :
    (art59LocalEmergencyPlanDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art59_local_plan_violation_undetermined_iff (a b : FactStatus) :
    (art59LocalEmergencyPlanDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 发生农产品质量安全事故时，有关单位和个人采取控制措施并及时向所在地乡镇人民政府和县级人民政府农业农村等部门报告的义务 -/
@[legal_model] structure Art59AccidentControlOutcome where
  /-- 发生农产品质量安全事故时，有关单位和个人采取控制措施并及时向所在地乡镇人民政府和县级人民政府农业农村等部门报告的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art59AccidentControlAndReportDuty :
    LegalModel (FactStatus → FactStatus → Art59AccidentControlOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 59 "3"
        "发生农产品质量安全事故时，有关单位和个人应当采取控制措施，及时向所在地乡镇人民政府和县级人民政府农业农村等部门报告；"
     methods := [.literal]
     conclusion := "发生农产品质量安全事故时，有关单位和个人应当采取控制措施，及时向所在地乡镇人民政府和县级人民政府农业农村等部门报告。"
     scopeNote := "只核第 59 条第 3 款有关单位和个人在事故发生时采取控制措施并及时向乡镇人民政府和县级人民政府农业农村等部门报告的义务。事故是否发生、是否采取控制措施并报告作为外部事实提供。"
     externalFacts := [
       "是否发生农产品质量安全事故（`agriculturalProductQualityAccidentOccurred`）",
       "是否采取控制措施并及时向所在地乡镇人民政府和县级人民政府农业农村等部门报告（`tookControlMeasuresAndReportedTimelyToTownshipAndCounty`）"
     ] },
   fun agriculturalProductQualityAccidentOccurred tookControlMeasuresAndReportedTimelyToTownshipAndCounty =>
     let duty := agriculturalProductQualityAccidentOccurred
     { dutyApplies := duty
       violated := agriculturalProductQualityAccidentOccurred.and tookControlMeasuresAndReportedTimelyToTownshipAndCounty.not }⟩


theorem art59_accident_control_duty_iff (a b : FactStatus) :
    (art59AccidentControlAndReportDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art59_accident_control_duty_negated_iff (a b : FactStatus) :
    (art59AccidentControlAndReportDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art59_accident_control_duty_undetermined_iff (a b : FactStatus) :
    (art59AccidentControlAndReportDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art59_accident_control_violation_iff (a b : FactStatus) :
    (art59AccidentControlAndReportDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art59_accident_control_violation_negated_iff (a b : FactStatus) :
    (art59AccidentControlAndReportDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art59_accident_control_violation_undetermined_iff (a b : FactStatus) :
    (art59AccidentControlAndReportDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 收到事故报告的机关按照应急预案及时处理并报本级人民政府、上级人民政府有关部门，发生重大事故时按照规定上报国务院及其有关部门的义务 -/
@[legal_model] structure Art59ReceivingAuthorityOutcome where
  /-- 收到事故报告的机关按照应急预案及时处理并报本级人民政府、上级人民政府有关部门，发生重大事故时按照规定上报国务院及其有关部门的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art59ReceivingAuthorityHandlingDuty :
    LegalModel (FactStatus → FactStatus → Art59ReceivingAuthorityOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 59 "3"
        "收到报告的机关应当按照农产品质量安全突发事件应急预案及时处理并报本级人民政府、上级人民政府有关部门。发生重大农产品质量安全事故时，按照规定上报国务院及其有关部门。"
     methods := [.literal]
     conclusion := "收到报告的机关应当按照农产品质量安全突发事件应急预案及时处理并报本级人民政府、上级人民政府有关部门。发生重大农产品质量安全事故时，按照规定上报国务院及其有关部门。"
     scopeNote := "只核第 59 条第 3 款收到报告的机关按应急预案及时处理并逐级报告，以及重大事故上报国务院及其有关部门的义务，合并为一个履行要件。"
     externalFacts := [
       "有关机关是否收到农产品质量安全事故报告（`accidentReportReceivedByAuthority`）",
       "是否按应急预案及时处理并报本级人民政府、上级人民政府有关部门，重大事故是否按规定上报国务院及其有关部门（`handledPerPlanAndReportedToSameLevelAndUpperOrStateCouncil`）"
     ] },
   fun accidentReportReceivedByAuthority handledPerPlanAndReportedToSameLevelAndUpperOrStateCouncil =>
     let duty := accidentReportReceivedByAuthority
     { dutyApplies := duty
       violated := accidentReportReceivedByAuthority.and handledPerPlanAndReportedToSameLevelAndUpperOrStateCouncil.not }⟩


theorem art59_receiving_authority_duty_iff (a b : FactStatus) :
    (art59ReceivingAuthorityHandlingDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art59_receiving_authority_duty_negated_iff (a b : FactStatus) :
    (art59ReceivingAuthorityHandlingDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art59_receiving_authority_duty_undetermined_iff (a b : FactStatus) :
    (art59ReceivingAuthorityHandlingDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art59_receiving_authority_violation_iff (a b : FactStatus) :
    (art59ReceivingAuthorityHandlingDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art59_receiving_authority_violation_negated_iff (a b : FactStatus) :
    (art59ReceivingAuthorityHandlingDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art59_receiving_authority_violation_undetermined_iff (a b : FactStatus) :
    (art59ReceivingAuthorityHandlingDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 任何单位和个人不得隐瞒、谎报、缓报农产品质量安全事故，不得隐匿、伪造、毁灭有关证据的禁止 -/
@[legal_model] def art59ConcealmentOrEvidenceDestructionProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 59 "4"
        "任何单位和个人不得隐瞒、谎报、缓报农产品质量安全事故，不得隐匿、伪造、毁灭有关证据。"
     methods := [.literal]
     conclusion := "任何单位和个人不得隐瞒、谎报、缓报农产品质量安全事故，不得隐匿、伪造、毁灭有关证据。"
     scopeNote := "只核第 59 条第 4 款禁止隐瞒、谎报、缓报事故以及隐匿、伪造、毁灭有关证据的禁止。两项禁止合并为一个违反要件，具体方式由外部判断。"
     externalFacts := [
       "是否发生农产品质量安全事故（`agriculturalProductQualityAccidentOccurred`）",
       "是否隐瞒、谎报、缓报事故或者隐匿、伪造、毁灭有关证据（`concealedDelayedMisreportedOrTamperedEvidence`）"
     ] },
   fun agriculturalProductQualityAccidentOccurred concealedDelayedMisreportedOrTamperedEvidence => agriculturalProductQualityAccidentOccurred.and concealedDelayedMisreportedOrTamperedEvidence⟩


theorem art59_concealment_evidence_iff (a b : FactStatus) :
    art59ConcealmentOrEvidenceDestructionProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art59_concealment_evidence_negated_iff (a b : FactStatus) :
    art59ConcealmentOrEvidenceDestructionProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art59_concealment_evidence_undetermined_iff (a b : FactStatus) :
    art59ConcealmentOrEvidenceDestructionProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art59_concealment_evidence_boundaries :
    art59ConcealmentOrEvidenceDestructionProhibition.expected .established .established = .established ∧
      art59ConcealmentOrEvidenceDestructionProhibition.expected .negated .established = .negated ∧
      art59ConcealmentOrEvidenceDestructionProhibition.expected .established .negated = .negated ∧
      art59ConcealmentOrEvidenceDestructionProhibition.expected .negated .negated = .negated := by
  decide

theorem art59_concealment_evidence_unknown_boundaries :
    art59ConcealmentOrEvidenceDestructionProhibition.expected .undetermined .established = .undetermined ∧
      art59ConcealmentOrEvidenceDestructionProhibition.expected .established .undetermined = .undetermined ∧
      art59ConcealmentOrEvidenceDestructionProhibition.expected .negated .undetermined = .negated ∧
      art59ConcealmentOrEvidenceDestructionProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 县级以上地方人民政府市场监督管理部门对农产品进入批发、零售市场或者生产加工企业后的生产经营活动进行监督检查的义务 -/
@[legal_model] structure Art60MarketSupervisionOutcome where
  /-- 县级以上地方人民政府市场监督管理部门对农产品进入批发、零售市场或者生产加工企业后的生产经营活动进行监督检查的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art60MarketSupervisionInspectionDuty :
    LegalModel (FactStatus → FactStatus → Art60MarketSupervisionOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 60 "1"
        "县级以上地方人民政府市场监督管理部门依照本法和《中华人民共和国食品安全法》等法律、法规的规定，对农产品进入批发、零售市场或者生产加工企业后的生产经营活动进行监督检查。"
     methods := [.literal]
     conclusion := "县级以上地方人民政府市场监督管理部门依照本法和《中华人民共和国食品安全法》等法律、法规的规定，对农产品进入批发、零售市场或者生产加工企业后的生产经营活动进行监督检查。"
     scopeNote := "只核第 60 条市场监督管理部门对农产品进入批发、零售市场或者生产加工企业后生产经营活动的监督检查义务。产品是否进入市场或者加工企业、是否开展监督检查作为外部事实提供。"
     externalFacts := [
       "农产品是否进入批发、零售市场或者生产加工企业（`agriculturalProductEnteredWholesaleRetailMarketOrProcessingEnterprise`）",
       "县级以上地方人民政府市场监督管理部门是否进行监督检查（`conductedPostMarketSupervisionInspection`）"
     ] },
   fun agriculturalProductEnteredWholesaleRetailMarketOrProcessingEnterprise conductedPostMarketSupervisionInspection =>
     let duty := agriculturalProductEnteredWholesaleRetailMarketOrProcessingEnterprise
     { dutyApplies := duty
       violated := agriculturalProductEnteredWholesaleRetailMarketOrProcessingEnterprise.and conductedPostMarketSupervisionInspection.not }⟩


theorem art60_market_inspection_duty_iff (a b : FactStatus) :
    (art60MarketSupervisionInspectionDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art60_market_inspection_duty_negated_iff (a b : FactStatus) :
    (art60MarketSupervisionInspectionDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art60_market_inspection_duty_undetermined_iff (a b : FactStatus) :
    (art60MarketSupervisionInspectionDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art60_market_inspection_violation_iff (a b : FactStatus) :
    (art60MarketSupervisionInspectionDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art60_market_inspection_violation_negated_iff (a b : FactStatus) :
    (art60MarketSupervisionInspectionDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art60_market_inspection_violation_undetermined_iff (a b : FactStatus) :
    (art60MarketSupervisionInspectionDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 县级以上人民政府农业农村、市场监督管理等部门发现农产品质量安全违法行为涉嫌犯罪时及时将案件移送公安机关的义务 -/
@[legal_model] structure Art61CriminalTransferOutcome where
  /-- 县级以上人民政府农业农村、市场监督管理等部门发现农产品质量安全违法行为涉嫌犯罪时及时将案件移送公安机关的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art61CriminalCaseTransferDuty :
    LegalModel (FactStatus → FactStatus → Art61CriminalTransferOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 61 "1"
        "县级以上人民政府农业农村、市场监督管理等部门发现农产品质量安全违法行为涉嫌犯罪的，应当及时将案件移送公安机关。"
     methods := [.literal]
     conclusion := "县级以上人民政府农业农村、市场监督管理等部门发现农产品质量安全违法行为涉嫌犯罪的，应当及时将案件移送公安机关。"
     scopeNote := "只核第 61 条第 1 款农业农村、市场监督管理等部门发现涉嫌犯罪时及时移送公安机关的义务；公安机关审查立案属内部程序，未单设模型。"
     externalFacts := [
       "是否发现农产品质量安全违法行为涉嫌犯罪（`suspectedCrimeDiscoveredInAgriculturalProductQuality`）",
       "是否及时将案件移送公安机关（`transferredCaseToPublicSecurityTimely`）"
     ] },
   fun suspectedCrimeDiscoveredInAgriculturalProductQuality transferredCaseToPublicSecurityTimely =>
     let duty := suspectedCrimeDiscoveredInAgriculturalProductQuality
     { dutyApplies := duty
       violated := suspectedCrimeDiscoveredInAgriculturalProductQuality.and transferredCaseToPublicSecurityTimely.not }⟩


theorem art61_criminal_transfer_duty_iff (a b : FactStatus) :
    (art61CriminalCaseTransferDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art61_criminal_transfer_duty_negated_iff (a b : FactStatus) :
    (art61CriminalCaseTransferDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art61_criminal_transfer_duty_undetermined_iff (a b : FactStatus) :
    (art61CriminalCaseTransferDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art61_criminal_transfer_violation_iff (a b : FactStatus) :
    (art61CriminalCaseTransferDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art61_criminal_transfer_violation_negated_iff (a b : FactStatus) :
    (art61CriminalCaseTransferDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art61_criminal_transfer_violation_undetermined_iff (a b : FactStatus) :
    (art61CriminalCaseTransferDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 公安机关对依法不需要追究刑事责任但应当给予行政处罚的案件及时移送农业农村、市场监督管理等部门的义务 -/
@[legal_model] structure Art61ReverseTransferOutcome where
  /-- 公安机关对依法不需要追究刑事责任但应当给予行政处罚的案件及时移送农业农村、市场监督管理等部门的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art61ReverseTransferDuty :
    LegalModel (FactStatus → FactStatus → Art61ReverseTransferOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 61 "2"
        "公安机关对依法不需要追究刑事责任但应当给予行政处罚的，应当及时将案件移送农业农村、市场监督管理等部门，有关部门应当依法处理。"
     methods := [.literal]
     conclusion := "公安机关对依法不需要追究刑事责任但应当给予行政处罚的，应当及时将案件移送农业农村、市场监督管理等部门，有关部门应当依法处理。"
     scopeNote := "只核第 61 条第 2 款公安机关及时移送农业农村、市场监督管理等部门的义务，有关部门依法处理并入履行要件。"
     externalFacts := [
       "是否属于依法不需要追究刑事责任但应当给予行政处罚的情形（`noCriminalLiabilityButAdministrativePenaltyRequired`）",
       "公安机关是否及时将案件移送农业农村、市场监督管理等部门（`transferredToAgriRuralOrMarketRegDeptTimely`）"
     ] },
   fun noCriminalLiabilityButAdministrativePenaltyRequired transferredToAgriRuralOrMarketRegDeptTimely =>
     let duty := noCriminalLiabilityButAdministrativePenaltyRequired
     { dutyApplies := duty
       violated := noCriminalLiabilityButAdministrativePenaltyRequired.and transferredToAgriRuralOrMarketRegDeptTimely.not }⟩


theorem art61_reverse_transfer_duty_iff (a b : FactStatus) :
    (art61ReverseTransferDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art61_reverse_transfer_duty_negated_iff (a b : FactStatus) :
    (art61ReverseTransferDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art61_reverse_transfer_duty_undetermined_iff (a b : FactStatus) :
    (art61ReverseTransferDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art61_reverse_transfer_violation_iff (a b : FactStatus) :
    (art61ReverseTransferDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art61_reverse_transfer_violation_negated_iff (a b : FactStatus) :
    (art61ReverseTransferDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art61_reverse_transfer_violation_undetermined_iff (a b : FactStatus) :
    (art61ReverseTransferDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 公安机关商请提供检验结论、认定意见以及对涉案农产品进行无害化处理等协助时，有关部门及时提供、予以协助的义务 -/
@[legal_model] structure Art61AssistanceOutcome where
  /-- 公安机关商请提供检验结论、认定意见以及对涉案农产品进行无害化处理等协助时，有关部门及时提供、予以协助的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art61AssistanceDuty :
    LegalModel (FactStatus → FactStatus → Art61AssistanceOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_038", "2023-01-01"⟩ 61 "3"
        "公安机关商请农业农村、市场监督管理、生态环境等部门提供检验结论、认定意见以及对涉案农产品进行无害化处理等协助的，有关部门应当及时提供、予以协助。"
     methods := [.literal]
     conclusion := "公安机关商请农业农村、市场监督管理、生态环境等部门提供检验结论、认定意见以及对涉案农产品进行无害化处理等协助的，有关部门应当及时提供、予以协助。"
     scopeNote := "只核第 61 条第 3 款公安机关商请协助时有关部门及时提供、予以协助的义务。是否商请、是否及时协助作为外部事实提供。"
     externalFacts := [
       "公安机关是否商请提供检验结论、认定意见或者无害化处理等协助（`publicSecurityRequestedAssistance`）",
       "有关部门是否及时提供、予以协助（`providedAssistanceTimely`）"
     ] },
   fun publicSecurityRequestedAssistance providedAssistanceTimely =>
     let duty := publicSecurityRequestedAssistance
     { dutyApplies := duty
       violated := publicSecurityRequestedAssistance.and providedAssistanceTimely.not }⟩


theorem art61_assistance_duty_iff (a b : FactStatus) :
    (art61AssistanceDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art61_assistance_duty_negated_iff (a b : FactStatus) :
    (art61AssistanceDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art61_assistance_duty_undetermined_iff (a b : FactStatus) :
    (art61AssistanceDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art61_assistance_violation_iff (a b : FactStatus) :
    (art61AssistanceDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art61_assistance_violation_negated_iff (a b : FactStatus) :
    (art61AssistanceDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art61_assistance_violation_undetermined_iff (a b : FactStatus) :
    (art61AssistanceDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

end CnLaw.Semantics.Economic.AgriProductQuality.AgriculturalProductQualitySupervision
