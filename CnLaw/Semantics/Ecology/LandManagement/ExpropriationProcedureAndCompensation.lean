import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国土地管理法》：征收土地程序与补偿安置

2019 年 8 月 26 日修正，2020 年 1 月 1 日起施行。全国库行政法 `cn_07_006`。

第 44 条建设占用土地，涉及农用地转为建设用地的，应当办理农用地转用审批手续。永久基本农田转为建设用地的，由国务院批准。在土地利用总体规划确定的城市和村庄、集镇建设用地规模范围内，为实施该规划而将永久基本农田以外的农用地转为建设用地的，按土地利用年度计划分批次按照国务院规定由原批准土地利用总体规划的机关或者其授权的机关批准。在已批准的农用地转用范围内，具体建设项目用地可以由市、县人民政府批准。在土地利用总体规划确定的城市和村庄、集镇建设用地规模范围外，将永久基本农田以外的农用地转为建设用地的，由国务院或者国务院授权的省、自治区、直辖市人民政府批准。
第 45 条为了公共利益的需要，有下列情形之一，确需征收农民集体所有的土地的，可以依法实施征收：……前款规定的建设活动，应当符合国民经济和社会发展规划、土地利用总体规划、城乡规划和专项规划；第（四）项、第（五）项规定的建设活动，还应当纳入国民经济和社会发展年度计划；第（五）项规定的成片开发并应当符合国务院自然资源主管部门规定的标准。
第 46 条征收下列土地的，由国务院批准：……征收前款规定以外的土地的，由省、自治区、直辖市人民政府批准。征收农用地的，应当依照本法第四十四条的规定先行办理农用地转用审批。……
第 47 条国家征收土地的，依照法定程序批准后，由县级以上地方人民政府予以公告并组织实施。县级以上地方人民政府拟申请征收土地的，应当开展拟征收土地现状调查和社会稳定风险评估，并将征收范围、土地现状、征收目的、补偿标准、安置方式和社会保障等在拟征收土地所在的乡（镇）和村、村民小组范围内公告至少三十日，听取被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人的意见。多数被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定的，县级以上地方人民政府应当组织召开听证会，并根据法律、法规的规定和听证会情况修改方案。拟征收土地的所有权人、使用权人应当在公告规定期限内，持不动产权属证明材料办理补偿登记。县级以上地方人民政府应当组织有关部门测算并落实有关费用，保证足额到位，与拟征收土地的所有权人、使用权人就补偿、安置等签订协议；个别确实难以达成协议的，应当在申请征收土地时如实说明。相关前期工作完成后，县级以上地方人民政府方可申请征收土地。
第 48 条征收土地应当给予公平、合理的补偿，保障被征地农民原有生活水平不降低、长远生计有保障。征收土地应当依法及时足额支付土地补偿费、安置补助费以及农村村民住宅、其他地上附着物和青苗等的补偿费用，并安排被征地农民的社会保障费用。征收农用地的土地补偿费、安置补助费标准由省、自治区、直辖市通过制定公布区片综合地价确定。……对其中的农村村民住宅，应当按照先补偿后搬迁、居住条件有改善的原则，尊重农村村民意愿，采取重新安排宅基地建房、提供安置房或者货币补偿等方式给予公平、合理的补偿，并对因征收造成的搬迁、临时安置等费用予以补偿，保障农村村民居住的权利和合法的住房财产权益。县级以上地方人民政府应当将被征地农民纳入相应的养老等社会保障体系。……
第 49 条被征地的农村集体经济组织应当将征收土地的补偿费用的收支状况向本集体经济组织的成员公布，接受监督。禁止侵占、挪用被征收土地单位的征地补偿费用和其他有关费用。
第 50 条地方各级人民政府应当支持被征地的农村集体经济组织和农民从事开发经营，兴办企业。
-/

namespace CnLaw.Semantics.Ecology.LandManagement.ExpropriationProcedureAndCompensation
open CnLaw CnLaw.Organization


/-- 建设占用土地涉及农用地转为建设用地时办理农用地转用审批手续的义务 -/
@[legal_model] structure Art44ConversionApprovalOutcome where
  /-- 建设占用土地涉及农用地转为建设用地时办理农用地转用审批手续的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art44ConversionApprovalDuty :
    LegalModel (FactStatus → FactStatus → Art44ConversionApprovalOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 44 "1"
        "建设占用土地，涉及农用地转为建设用地的，应当办理农用地转用审批手续。"
     methods := [.literal]
     conclusion := "建设占用土地，涉及农用地转为建设用地的，应当办理农用地转用审批手续。"
     scopeNote := "只核第 44 条第 1 款农用地转用审批手续义务。建设项目是否占用土地并涉及农用地转建设用地、是否办理审批作为外部事实提供。"
     externalFacts := [
       "建设占用土地是否涉及农用地转为建设用地（`constructionInvolvesAgriculturalLandConversion`）",
       "是否办理农用地转用审批手续（`completedAgriculturalLandConversionApproval`）"
     ] },
   fun constructionInvolvesAgriculturalLandConversion completedAgriculturalLandConversionApproval =>
     let duty := constructionInvolvesAgriculturalLandConversion
     { dutyApplies := duty
       violated := constructionInvolvesAgriculturalLandConversion.and completedAgriculturalLandConversionApproval.not }⟩


theorem art44_conversion_approval_duty_iff (a b : FactStatus) :
    (art44ConversionApprovalDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art44_conversion_approval_duty_negated_iff (a b : FactStatus) :
    (art44ConversionApprovalDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art44_conversion_approval_duty_undetermined_iff (a b : FactStatus) :
    (art44ConversionApprovalDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art44_conversion_approval_violation_iff (a b : FactStatus) :
    (art44ConversionApprovalDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art44_conversion_approval_violation_negated_iff (a b : FactStatus) :
    (art44ConversionApprovalDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art44_conversion_approval_violation_undetermined_iff (a b : FactStatus) :
    (art44ConversionApprovalDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 永久基本农田转为建设用地由国务院批准的要求 -/
@[legal_model] structure Art44PermanentFarmlandApprovalOutcome where
  /-- 永久基本农田转为建设用地由国务院批准的要求：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art44PermanentFarmlandStateCouncilApprovalDuty :
    LegalModel (FactStatus → FactStatus → Art44PermanentFarmlandApprovalOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 44 "2"
        "永久基本农田转为建设用地的，由国务院批准。"
     methods := [.literal]
     conclusion := "永久基本农田转为建设用地的，由国务院批准。"
     scopeNote := "只核第 44 条第 2 款永久基本农田转为建设用地由国务院批准的要求。是否涉及永久基本农田转用、是否经国务院批准作为外部事实提供。"
     externalFacts := [
       "是否将永久基本农田转为建设用地（`permanentBasicFarmlandConvertedToConstructionLand`）",
       "是否由国务院批准（`approvedByStateCouncil`）"
     ] },
   fun permanentBasicFarmlandConvertedToConstructionLand approvedByStateCouncil =>
     let duty := permanentBasicFarmlandConvertedToConstructionLand
     { dutyApplies := duty
       violated := permanentBasicFarmlandConvertedToConstructionLand.and approvedByStateCouncil.not }⟩


theorem art44_permanent_farmland_duty_iff (a b : FactStatus) :
    (art44PermanentFarmlandStateCouncilApprovalDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art44_permanent_farmland_duty_negated_iff (a b : FactStatus) :
    (art44PermanentFarmlandStateCouncilApprovalDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art44_permanent_farmland_duty_undetermined_iff (a b : FactStatus) :
    (art44PermanentFarmlandStateCouncilApprovalDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art44_permanent_farmland_violation_iff (a b : FactStatus) :
    (art44PermanentFarmlandStateCouncilApprovalDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art44_permanent_farmland_violation_negated_iff (a b : FactStatus) :
    (art44PermanentFarmlandStateCouncilApprovalDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art44_permanent_farmland_violation_undetermined_iff (a b : FactStatus) :
    (art44PermanentFarmlandStateCouncilApprovalDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 在土地利用总体规划确定的城市和村庄、集镇建设用地规模范围内，为实施该规划将永久基本农田以外的农用地转为建设用地，按年度计划分批次由原规划批准机关或者其授权机关批准的要求 -/
@[legal_model] structure Art44InPlanBatchApprovalOutcome where
  /-- 在土地利用总体规划确定的城市和村庄、集镇建设用地规模范围内，为实施该规划将永久基本农田以外的农用地转为建设用地，按年度计划分批次由原规划批准机关或者其授权机关批准的要求：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art44InPlanBatchApprovalDuty :
    LegalModel (FactStatus → FactStatus → Art44InPlanBatchApprovalOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 44 "3"
        "在土地利用总体规划确定的城市和村庄、集镇建设用地规模范围内，为实施该规划而将永久基本农田以外的农用地转为建设用地的，按土地利用年度计划分批次按照国务院规定由原批准土地利用总体规划的机关或者其授权的机关批准。"
     methods := [.literal]
     conclusion := "在土地利用总体规划确定的城市和村庄、集镇建设用地规模范围内，为实施该规划而将永久基本农田以外的农用地转为建设用地的，按土地利用年度计划分批次按照国务院规定由原批准土地利用总体规划的机关或者其授权的机关批准。"
     scopeNote := "只核第 44 条第 3 款前半句规划范围内农用地转用分批次批准的要求，已批准转用范围内具体建设项目用地由市县政府批准并入范围说明，未单设模型。"
     externalFacts := [
       "是否属于在规划确定的城市和村庄、集镇建设用地规模范围内为实施规划将永久基本农田以外农用地转为建设用地（`conversionWithinPlanScopeForPlanImplementation`）",
       "是否按年度计划分批次由原批准土地利用总体规划的机关或者其授权机关批准（`approvedBatchwiseByPlanApproverOrAuthorizedAgency`）"
     ] },
   fun conversionWithinPlanScopeForPlanImplementation approvedBatchwiseByPlanApproverOrAuthorizedAgency =>
     let duty := conversionWithinPlanScopeForPlanImplementation
     { dutyApplies := duty
       violated := conversionWithinPlanScopeForPlanImplementation.and approvedBatchwiseByPlanApproverOrAuthorizedAgency.not }⟩


theorem art44_in_plan_batch_duty_iff (a b : FactStatus) :
    (art44InPlanBatchApprovalDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art44_in_plan_batch_duty_negated_iff (a b : FactStatus) :
    (art44InPlanBatchApprovalDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art44_in_plan_batch_duty_undetermined_iff (a b : FactStatus) :
    (art44InPlanBatchApprovalDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art44_in_plan_batch_violation_iff (a b : FactStatus) :
    (art44InPlanBatchApprovalDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art44_in_plan_batch_violation_negated_iff (a b : FactStatus) :
    (art44InPlanBatchApprovalDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art44_in_plan_batch_violation_undetermined_iff (a b : FactStatus) :
    (art44InPlanBatchApprovalDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 在规划确定的建设用地规模范围外将永久基本农田以外的农用地转为建设用地，由国务院或者国务院授权的省级人民政府批准的要求 -/
@[legal_model] structure Art44OutsidePlanApprovalOutcome where
  /-- 在规划确定的建设用地规模范围外将永久基本农田以外的农用地转为建设用地，由国务院或者国务院授权的省级人民政府批准的要求：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art44OutsidePlanApprovalDuty :
    LegalModel (FactStatus → FactStatus → Art44OutsidePlanApprovalOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 44 "4"
        "在土地利用总体规划确定的城市和村庄、集镇建设用地规模范围外，将永久基本农田以外的农用地转为建设用地的，由国务院或者国务院授权的省、自治区、直辖市人民政府批准。"
     methods := [.literal]
     conclusion := "在土地利用总体规划确定的城市和村庄、集镇建设用地规模范围外，将永久基本农田以外的农用地转为建设用地的，由国务院或者国务院授权的省、自治区、直辖市人民政府批准。"
     scopeNote := "只核第 44 条第 4 款规划规模范围外农用地转用由国务院或者其授权的省级政府批准的要求。是否属于该范围、是否经法定机关批准作为外部事实提供。"
     externalFacts := [
       "是否属于规划确定的建设用地规模范围外将永久基本农田以外农用地转为建设用地（`conversionOutsidePlanScope`）",
       "是否由国务院或者国务院授权的省、自治区、直辖市人民政府批准（`approvedByStateCouncilOrAuthorizedProvincialGovernment`）"
     ] },
   fun conversionOutsidePlanScope approvedByStateCouncilOrAuthorizedProvincialGovernment =>
     let duty := conversionOutsidePlanScope
     { dutyApplies := duty
       violated := conversionOutsidePlanScope.and approvedByStateCouncilOrAuthorizedProvincialGovernment.not }⟩


theorem art44_outside_plan_duty_iff (a b : FactStatus) :
    (art44OutsidePlanApprovalDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art44_outside_plan_duty_negated_iff (a b : FactStatus) :
    (art44OutsidePlanApprovalDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art44_outside_plan_duty_undetermined_iff (a b : FactStatus) :
    (art44OutsidePlanApprovalDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art44_outside_plan_violation_iff (a b : FactStatus) :
    (art44OutsidePlanApprovalDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art44_outside_plan_violation_negated_iff (a b : FactStatus) :
    (art44OutsidePlanApprovalDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art44_outside_plan_violation_undetermined_iff (a b : FactStatus) :
    (art44OutsidePlanApprovalDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 不具有公共利益需要、不属于法定征收情形或者不符合规划、年度计划和成片开发标准而征收农民集体所有土地的禁止 -/
@[legal_model] def art45PublicInterestExpropriationProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 45 "1"
        "为了公共利益的需要，有下列情形之一，确需征收农民集体所有的土地的，可以依法实施征收："
     methods := [.literal]
     conclusion := "为了公共利益的需要，有法定情形之一，确需征收农民集体所有的土地的，可以依法实施征收；前款规定的建设活动，应当符合国民经济和社会发展规划、土地利用总体规划、城乡规划和专项规划；第（四）项、第（五）项规定的建设活动，还应当纳入国民经济和社会发展年度计划；第（五）项规定的成片开发并应当符合国务院自然资源主管部门规定的标准。"
     scopeNote := "只核第 45 条为了公共利益需要、具有法定情形并符合规划、年度计划和成片开发标准方可征收农民集体所有土地的禁止。六项具体情形与规划合规作为第二个要件由外部判断，未逐项建模。"
     externalFacts := [
       "是否征收农民集体所有的土地（`farmerCollectiveLandExpropriated`）",
       "是否不具备公共利益需要、不属于法定征收情形或者不符合规划、年度计划和成片开发标准（`lacksStatutoryPublicInterestOrPlanningCompliance`）"
     ] },
   fun farmerCollectiveLandExpropriated lacksStatutoryPublicInterestOrPlanningCompliance => farmerCollectiveLandExpropriated.and lacksStatutoryPublicInterestOrPlanningCompliance⟩


theorem art45_public_interest_iff (a b : FactStatus) :
    art45PublicInterestExpropriationProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art45_public_interest_negated_iff (a b : FactStatus) :
    art45PublicInterestExpropriationProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art45_public_interest_undetermined_iff (a b : FactStatus) :
    art45PublicInterestExpropriationProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art45_public_interest_boundaries :
    art45PublicInterestExpropriationProhibition.expected .established .established = .established ∧
      art45PublicInterestExpropriationProhibition.expected .negated .established = .negated ∧
      art45PublicInterestExpropriationProhibition.expected .established .negated = .negated ∧
      art45PublicInterestExpropriationProhibition.expected .negated .negated = .negated := by
  decide

theorem art45_public_interest_unknown_boundaries :
    art45PublicInterestExpropriationProhibition.expected .undetermined .established = .undetermined ∧
      art45PublicInterestExpropriationProhibition.expected .established .undetermined = .undetermined ∧
      art45PublicInterestExpropriationProhibition.expected .negated .undetermined = .negated ∧
      art45PublicInterestExpropriationProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 征收永久基本农田、永久基本农田以外的耕地超过三十五公顷或者其他土地超过七十公顷的，由国务院批准的要求 -/
@[legal_model] structure Art46StateCouncilApprovalOutcome where
  /-- 征收永久基本农田、永久基本农田以外的耕地超过三十五公顷或者其他土地超过七十公顷的，由国务院批准的要求：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art46StateCouncilApprovalDuty :
    LegalModel (FactStatus → FactStatus → Art46StateCouncilApprovalOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 46 "1"
        "征收下列土地的，由国务院批准："
     methods := [.literal]
     conclusion := "征收下列土地的，由国务院批准：（一）永久基本农田；（二）永久基本农田以外的耕地超过三十五公顷的；（三）其他土地超过七十公顷的。"
     scopeNote := "只核第 46 条第 1 款属于所列情形之一的征收土地由国务院批准的要求。三类情形是否达到由外部事实统一判断。"
     externalFacts := [
       "是否属于征收永久基本农田、超过三十五公顷耕地或者超过七十公顷其他土地的情形（`expropriationReachesStateCouncilThreshold`）",
       "是否由国务院批准（`approvedByStateCouncil`）"
     ] },
   fun expropriationReachesStateCouncilThreshold approvedByStateCouncil =>
     let duty := expropriationReachesStateCouncilThreshold
     { dutyApplies := duty
       violated := expropriationReachesStateCouncilThreshold.and approvedByStateCouncil.not }⟩


theorem art46_state_council_duty_iff (a b : FactStatus) :
    (art46StateCouncilApprovalDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art46_state_council_duty_negated_iff (a b : FactStatus) :
    (art46StateCouncilApprovalDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art46_state_council_duty_undetermined_iff (a b : FactStatus) :
    (art46StateCouncilApprovalDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art46_state_council_violation_iff (a b : FactStatus) :
    (art46StateCouncilApprovalDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art46_state_council_violation_negated_iff (a b : FactStatus) :
    (art46StateCouncilApprovalDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art46_state_council_violation_undetermined_iff (a b : FactStatus) :
    (art46StateCouncilApprovalDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 征收第 46 条第 1 款规定以外土地的，由省、自治区、直辖市人民政府批准的要求 -/
@[legal_model] structure Art46ProvincialApprovalOutcome where
  /-- 征收第 46 条第 1 款规定以外土地的，由省、自治区、直辖市人民政府批准的要求：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art46ProvincialApprovalDuty :
    LegalModel (FactStatus → FactStatus → Art46ProvincialApprovalOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 46 "2"
        "征收前款规定以外的土地的，由省、自治区、直辖市人民政府批准。"
     methods := [.literal]
     conclusion := "征收前款规定以外的土地的，由省、自治区、直辖市人民政府批准。"
     scopeNote := "只核第 46 条第 2 款不属于第 1 款三类情形的土地征收由省级政府批准的要求。是否属于该情形、是否经省级政府批准作为外部事实提供。"
     externalFacts := [
       "是否属于征收第 46 条第 1 款规定以外土地的情形（`expropriationBelowStateCouncilThreshold`）",
       "是否由省、自治区、直辖市人民政府批准（`approvedByProvincialGovernment`）"
     ] },
   fun expropriationBelowStateCouncilThreshold approvedByProvincialGovernment =>
     let duty := expropriationBelowStateCouncilThreshold
     { dutyApplies := duty
       violated := expropriationBelowStateCouncilThreshold.and approvedByProvincialGovernment.not }⟩


theorem art46_provincial_duty_iff (a b : FactStatus) :
    (art46ProvincialApprovalDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art46_provincial_duty_negated_iff (a b : FactStatus) :
    (art46ProvincialApprovalDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art46_provincial_duty_undetermined_iff (a b : FactStatus) :
    (art46ProvincialApprovalDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art46_provincial_violation_iff (a b : FactStatus) :
    (art46ProvincialApprovalDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art46_provincial_violation_negated_iff (a b : FactStatus) :
    (art46ProvincialApprovalDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art46_provincial_violation_undetermined_iff (a b : FactStatus) :
    (art46ProvincialApprovalDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 征收农用地的，依照第 44 条先行办理农用地转用审批，并在权限内同时办理征地审批或者另行办理征地审批的义务 -/
@[legal_model] structure Art46ConversionFirstOutcome where
  /-- 征收农用地的，依照第 44 条先行办理农用地转用审批，并在权限内同时办理征地审批或者另行办理征地审批的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art46ConversionApprovalFirstOrSimultaneousDuty :
    LegalModel (FactStatus → FactStatus → Art46ConversionFirstOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 46 "3"
        "征收农用地的，应当依照本法第四十四条的规定先行办理农用地转用审批。其中，经国务院批准农用地转用的，同时办理征地审批手续，不再另行办理征地审批；经省、自治区、直辖市人民政府在征地批准权限内批准农用地转用的，同时办理征地审批手续，不再另行办理征地审批，超过征地批准权限的，应当依照本条第一款的规定另行办理征地审批。"
     methods := [.literal]
     conclusion := "征收农用地的，应当依照本法第四十四条的规定先行办理农用地转用审批。其中，经国务院批准农用地转用的，同时办理征地审批手续，不再另行办理征地审批；经省、自治区、直辖市人民政府在征地批准权限内批准农用地转用的，同时办理征地审批手续，不再另行办理征地审批，超过征地批准权限的，应当依照本条第一款的规定另行办理征地审批。"
     scopeNote := "只核第 46 条第 3 款征收农用地先行办理农用地转用审批并与征地审批衔接的义务，先行或者同时办理的各类情形合并为一个履行要件。"
     externalFacts := [
       "征收土地是否涉及农用地（`expropriationInvolvesAgriculturalLand`）",
       "是否依照第 44 条先行办理农用地转用审批并同时或者另行办理征地审批（`handledConversionApprovalFirstOrSimultaneously`）"
     ] },
   fun expropriationInvolvesAgriculturalLand handledConversionApprovalFirstOrSimultaneously =>
     let duty := expropriationInvolvesAgriculturalLand
     { dutyApplies := duty
       violated := expropriationInvolvesAgriculturalLand.and handledConversionApprovalFirstOrSimultaneously.not }⟩


theorem art46_conversion_first_duty_iff (a b : FactStatus) :
    (art46ConversionApprovalFirstOrSimultaneousDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art46_conversion_first_duty_negated_iff (a b : FactStatus) :
    (art46ConversionApprovalFirstOrSimultaneousDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art46_conversion_first_duty_undetermined_iff (a b : FactStatus) :
    (art46ConversionApprovalFirstOrSimultaneousDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art46_conversion_first_violation_iff (a b : FactStatus) :
    (art46ConversionApprovalFirstOrSimultaneousDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art46_conversion_first_violation_negated_iff (a b : FactStatus) :
    (art46ConversionApprovalFirstOrSimultaneousDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art46_conversion_first_violation_undetermined_iff (a b : FactStatus) :
    (art46ConversionApprovalFirstOrSimultaneousDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 国家征收土地依照法定程序批准后，由县级以上地方人民政府予以公告并组织实施的义务 -/
@[legal_model] structure Art47AnnouncementOutcome where
  /-- 国家征收土地依照法定程序批准后，由县级以上地方人民政府予以公告并组织实施的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art47AnnouncementAndImplementationDuty :
    LegalModel (FactStatus → FactStatus → Art47AnnouncementOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 47 "1"
        "国家征收土地的，依照法定程序批准后，由县级以上地方人民政府予以公告并组织实施。"
     methods := [.literal]
     conclusion := "国家征收土地的，依照法定程序批准后，由县级以上地方人民政府予以公告并组织实施。"
     scopeNote := "只核第 47 条第 1 款征收土地经法定程序批准后由县级以上地方政府公告并组织实施的义务。是否经批准、是否公告并组织实施作为外部事实提供。"
     externalFacts := [
       "征收土地是否依照法定程序批准（`expropriationApprovedByStatutoryProcedure`）",
       "是否由县级以上地方人民政府公告并组织实施（`announcedAndOrganizedImplementation`）"
     ] },
   fun expropriationApprovedByStatutoryProcedure announcedAndOrganizedImplementation =>
     let duty := expropriationApprovedByStatutoryProcedure
     { dutyApplies := duty
       violated := expropriationApprovedByStatutoryProcedure.and announcedAndOrganizedImplementation.not }⟩


theorem art47_announcement_implementation_duty_iff (a b : FactStatus) :
    (art47AnnouncementAndImplementationDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art47_announcement_implementation_duty_negated_iff (a b : FactStatus) :
    (art47AnnouncementAndImplementationDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art47_announcement_implementation_duty_undetermined_iff (a b : FactStatus) :
    (art47AnnouncementAndImplementationDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art47_announcement_implementation_violation_iff (a b : FactStatus) :
    (art47AnnouncementAndImplementationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art47_announcement_implementation_violation_negated_iff (a b : FactStatus) :
    (art47AnnouncementAndImplementationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art47_announcement_implementation_violation_undetermined_iff (a b : FactStatus) :
    (art47AnnouncementAndImplementationDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 县级以上地方人民政府拟申请征收土地时，开展现状调查和社会稳定风险评估，在乡（镇）和村、村民小组范围内公告至少三十日并听取意见的义务 -/
@[legal_model] structure Art47SurveyAnnouncementOutcome where
  /-- 县级以上地方人民政府拟申请征收土地时，开展现状调查和社会稳定风险评估，在乡（镇）和村、村民小组范围内公告至少三十日并听取意见的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art47SurveyAssessmentAnnouncementDuty :
    LegalModel (FactStatus → FactStatus → Art47SurveyAnnouncementOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 47 "2"
        "县级以上地方人民政府拟申请征收土地的，应当开展拟征收土地现状调查和社会稳定风险评估，并将征收范围、土地现状、征收目的、补偿标准、安置方式和社会保障等在拟征收土地所在的乡（镇）和村、村民小组范围内公告至少三十日，听取被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人的意见。"
     methods := [.literal]
     conclusion := "县级以上地方人民政府拟申请征收土地的，应当开展拟征收土地现状调查和社会稳定风险评估，并将征收范围、土地现状、征收目的、补偿标准、安置方式和社会保障等在拟征收土地所在的乡（镇）和村、村民小组范围内公告至少三十日，听取被征地的农村集体经济组织及其成员、村民委员会和其他利害关系人的意见。"
     scopeNote := "只核第 47 条第 2 款现状调查、社会稳定风险评估、公告至少三十日并听取意见的义务，公告事项和范围并入履行要件。公告起止日期及听取意见情况作为外部事实提供。"
     externalFacts := [
       "是否属于县级以上地方人民政府拟申请征收土地（`countyOrAboveGovernmentProposesExpropriation`）",
       "是否开展现状调查和社会稳定风险评估、公告至少三十日并听取意见（`conductedSurveyAssessmentAndAnnouncedAtLeast30DaysAndHeardOpinions`）"
     ] },
   fun countyOrAboveGovernmentProposesExpropriation conductedSurveyAssessmentAndAnnouncedAtLeast30DaysAndHeardOpinions =>
     let duty := countyOrAboveGovernmentProposesExpropriation
     { dutyApplies := duty
       violated := countyOrAboveGovernmentProposesExpropriation.and conductedSurveyAssessmentAndAnnouncedAtLeast30DaysAndHeardOpinions.not }⟩


theorem art47_survey_announcement_duty_iff (a b : FactStatus) :
    (art47SurveyAssessmentAnnouncementDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art47_survey_announcement_duty_negated_iff (a b : FactStatus) :
    (art47SurveyAssessmentAnnouncementDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art47_survey_announcement_duty_undetermined_iff (a b : FactStatus) :
    (art47SurveyAssessmentAnnouncementDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art47_survey_announcement_violation_iff (a b : FactStatus) :
    (art47SurveyAssessmentAnnouncementDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art47_survey_announcement_violation_negated_iff (a b : FactStatus) :
    (art47SurveyAssessmentAnnouncementDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art47_survey_announcement_violation_undetermined_iff (a b : FactStatus) :
    (art47SurveyAssessmentAnnouncementDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 多数被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律法规规定时，县级以上地方人民政府组织召开听证会并修改方案的义务 -/
@[legal_model] structure Art47HearingOutcome where
  /-- 多数被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律法规规定时，县级以上地方人民政府组织召开听证会并修改方案的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art47HearingAndPlanRevisionDuty :
    LegalModel (FactStatus → FactStatus → Art47HearingOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 47 "3"
        "多数被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定的，县级以上地方人民政府应当组织召开听证会，并根据法律、法规的规定和听证会情况修改方案。"
     methods := [.literal]
     conclusion := "多数被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定的，县级以上地方人民政府应当组织召开听证会，并根据法律、法规的规定和听证会情况修改方案。"
     scopeNote := "只核第 47 条第 3 款多数成员认为方案违法时组织听证并修改方案的义务，听证与修改方案合并为一个履行要件。"
     externalFacts := [
       "是否多数被征地农村集体经济组织成员认为征地补偿安置方案不符合法律法规规定（`majorityMembersBelievePlanUnlawful`）",
       "是否组织召开听证会并根据法律法规和听证情况修改方案（`heldHearingAndRevisedPlan`）"
     ] },
   fun majorityMembersBelievePlanUnlawful heldHearingAndRevisedPlan =>
     let duty := majorityMembersBelievePlanUnlawful
     { dutyApplies := duty
       violated := majorityMembersBelievePlanUnlawful.and heldHearingAndRevisedPlan.not }⟩


theorem art47_hearing_duty_iff (a b : FactStatus) :
    (art47HearingAndPlanRevisionDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art47_hearing_duty_negated_iff (a b : FactStatus) :
    (art47HearingAndPlanRevisionDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art47_hearing_duty_undetermined_iff (a b : FactStatus) :
    (art47HearingAndPlanRevisionDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art47_hearing_violation_iff (a b : FactStatus) :
    (art47HearingAndPlanRevisionDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art47_hearing_violation_negated_iff (a b : FactStatus) :
    (art47HearingAndPlanRevisionDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art47_hearing_violation_undetermined_iff (a b : FactStatus) :
    (art47HearingAndPlanRevisionDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 县级以上地方人民政府组织有关部门测算并落实有关费用保证足额到位，与所有权人、使用权人签订补偿安置协议，个别难以达成协议时在申请征收土地时如实说明的义务 -/
@[legal_model] structure Art47FundsAgreementOutcome where
  /-- 县级以上地方人民政府组织有关部门测算并落实有关费用保证足额到位，与所有权人、使用权人签订补偿安置协议，个别难以达成协议时在申请征收土地时如实说明的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art47FundsAndAgreementDuty :
    LegalModel (FactStatus → FactStatus → Art47FundsAgreementOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 47 "4"
        "县级以上地方人民政府应当组织有关部门测算并落实有关费用，保证足额到位，与拟征收土地的所有权人、使用权人就补偿、安置等签订协议；个别确实难以达成协议的，应当在申请征收土地时如实说明。"
     methods := [.literal]
     conclusion := "县级以上地方人民政府应当组织有关部门测算并落实有关费用，保证足额到位，与拟征收土地的所有权人、使用权人就补偿、安置等签订协议；个别确实难以达成协议的，应当在申请征收土地时如实说明。"
     scopeNote := "只核第 47 条第 4 款测算落实费用、保证足额到位、签订补偿安置协议以及个别难以达成协议时如实说明的义务，各项合并为一个履行要件；补偿登记未单设模型。"
     externalFacts := [
       "是否属于拟征收土地程序推进中（`proposedExpropriationProceeding`）",
       "是否组织测算落实费用保证足额到位、签订补偿安置协议或者对难以达成协议情形如实说明（`computedAndSecuredFundsAndSignedAgreementsOrStatedDifficulties`）"
     ] },
   fun proposedExpropriationProceeding computedAndSecuredFundsAndSignedAgreementsOrStatedDifficulties =>
     let duty := proposedExpropriationProceeding
     { dutyApplies := duty
       violated := proposedExpropriationProceeding.and computedAndSecuredFundsAndSignedAgreementsOrStatedDifficulties.not }⟩


theorem art47_funds_agreement_duty_iff (a b : FactStatus) :
    (art47FundsAndAgreementDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art47_funds_agreement_duty_negated_iff (a b : FactStatus) :
    (art47FundsAndAgreementDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art47_funds_agreement_duty_undetermined_iff (a b : FactStatus) :
    (art47FundsAndAgreementDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art47_funds_agreement_violation_iff (a b : FactStatus) :
    (art47FundsAndAgreementDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art47_funds_agreement_violation_negated_iff (a b : FactStatus) :
    (art47FundsAndAgreementDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art47_funds_agreement_violation_undetermined_iff (a b : FactStatus) :
    (art47FundsAndAgreementDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 相关前期工作完成后县级以上地方人民政府方可申请征收土地，前期工作未完成不得申请的禁止 -/
@[legal_model] def art47ApplicationBeforePreliminaryWorkProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 47 "5"
        "相关前期工作完成后，县级以上地方人民政府方可申请征收土地。"
     methods := [.literal]
     conclusion := "相关前期工作完成后，县级以上地方人民政府方可申请征收土地。"
     scopeNote := "只核第 47 条第 5 款前期工作完成后方可申请征收土地的禁止。是否提出征收申请、前期工作是否完成作为外部事实提供。"
     externalFacts := [
       "县级以上地方人民政府是否提出征收土地申请（`applicationForExpropriationMade`）",
       "相关前期工作是否尚未完成（`preliminaryWorkIncomplete`）"
     ] },
   fun applicationForExpropriationMade preliminaryWorkIncomplete => applicationForExpropriationMade.and preliminaryWorkIncomplete⟩


theorem art47_application_before_work_iff (a b : FactStatus) :
    art47ApplicationBeforePreliminaryWorkProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art47_application_before_work_negated_iff (a b : FactStatus) :
    art47ApplicationBeforePreliminaryWorkProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art47_application_before_work_undetermined_iff (a b : FactStatus) :
    art47ApplicationBeforePreliminaryWorkProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art47_application_before_work_boundaries :
    art47ApplicationBeforePreliminaryWorkProhibition.expected .established .established = .established ∧
      art47ApplicationBeforePreliminaryWorkProhibition.expected .negated .established = .negated ∧
      art47ApplicationBeforePreliminaryWorkProhibition.expected .established .negated = .negated ∧
      art47ApplicationBeforePreliminaryWorkProhibition.expected .negated .negated = .negated := by
  decide

theorem art47_application_before_work_unknown_boundaries :
    art47ApplicationBeforePreliminaryWorkProhibition.expected .undetermined .established = .undetermined ∧
      art47ApplicationBeforePreliminaryWorkProhibition.expected .established .undetermined = .undetermined ∧
      art47ApplicationBeforePreliminaryWorkProhibition.expected .negated .undetermined = .negated ∧
      art47ApplicationBeforePreliminaryWorkProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 征收土地依法及时足额支付土地补偿费、安置补助费以及农村村民住宅、其他地上附着物和青苗等补偿费用，并安排被征地农民社会保障费用的义务 -/
@[legal_model] structure Art48TimelyCompensationOutcome where
  /-- 征收土地依法及时足额支付土地补偿费、安置补助费以及农村村民住宅、其他地上附着物和青苗等补偿费用，并安排被征地农民社会保障费用的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art48TimelyFullCompensationDuty :
    LegalModel (FactStatus → FactStatus → Art48TimelyCompensationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 48 "2"
        "征收土地应当依法及时足额支付土地补偿费、安置补助费以及农村村民住宅、其他地上附着物和青苗等的补偿费用，并安排被征地农民的社会保障费用。"
     methods := [.literal]
     conclusion := "征收土地应当依法及时足额支付土地补偿费、安置补助费以及农村村民住宅、其他地上附着物和青苗等的补偿费用，并安排被征地农民的社会保障费用。"
     scopeNote := "只核第 48 条第 2 款及时足额支付各类补偿费用并安排社会保障费用的义务，各类费用合并为一个履行要件。"
     externalFacts := [
       "是否征收农民集体所有的土地（`farmerCollectiveLandExpropriated`）",
       "是否依法及时足额支付土地补偿费、安置补助费、住宅及其他地上附着物和青苗补偿费用并安排社会保障费用（`paidCompensationTimelyInFullAndArrangedSocialSecurityFunds`）"
     ] },
   fun farmerCollectiveLandExpropriated paidCompensationTimelyInFullAndArrangedSocialSecurityFunds =>
     let duty := farmerCollectiveLandExpropriated
     { dutyApplies := duty
       violated := farmerCollectiveLandExpropriated.and paidCompensationTimelyInFullAndArrangedSocialSecurityFunds.not }⟩


theorem art48_timely_compensation_duty_iff (a b : FactStatus) :
    (art48TimelyFullCompensationDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art48_timely_compensation_duty_negated_iff (a b : FactStatus) :
    (art48TimelyFullCompensationDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art48_timely_compensation_duty_undetermined_iff (a b : FactStatus) :
    (art48TimelyFullCompensationDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art48_timely_compensation_violation_iff (a b : FactStatus) :
    (art48TimelyFullCompensationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art48_timely_compensation_violation_negated_iff (a b : FactStatus) :
    (art48TimelyFullCompensationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art48_timely_compensation_violation_undetermined_iff (a b : FactStatus) :
    (art48TimelyFullCompensationDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 征收农村村民住宅按照先补偿后搬迁、居住条件有改善原则尊重村民意愿给予公平合理补偿，并补偿搬迁、临时安置等费用的义务 -/
@[legal_model] structure Art48RuralHousingOutcome where
  /-- 征收农村村民住宅按照先补偿后搬迁、居住条件有改善原则尊重村民意愿给予公平合理补偿，并补偿搬迁、临时安置等费用的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art48RuralHousingCompensationDuty :
    LegalModel (FactStatus → FactStatus → Art48RuralHousingOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 48 "4"
        "对其中的农村村民住宅，应当按照先补偿后搬迁、居住条件有改善的原则，尊重农村村民意愿，采取重新安排宅基地建房、提供安置房或者货币补偿等方式给予公平、合理的补偿，并对因征收造成的搬迁、临时安置等费用予以补偿，保障农村村民居住的权利和合法的住房财产权益。"
     methods := [.literal]
     conclusion := "对其中的农村村民住宅，应当按照先补偿后搬迁、居住条件有改善的原则，尊重农村村民意愿，采取重新安排宅基地建房、提供安置房或者货币补偿等方式给予公平、合理的补偿，并对因征收造成的搬迁、临时安置等费用予以补偿，保障农村村民居住的权利和合法的住房财产权益。"
     scopeNote := "只核第 48 条第 4 款农村村民住宅补偿义务，先补偿后搬迁、居住条件有改善、尊重意愿、补偿方式及搬迁临时安置费用并入履行要件。"
     externalFacts := [
       "是否因征收影响农村村民住宅（`ruralResidentialHousingAffectedByExpropriation`）",
       "是否按先补偿后搬迁、居住条件有改善原则给予公平合理补偿并补偿搬迁、临时安置等费用（`compensatedRuralHousingAndRelocationCostsFairly`）"
     ] },
   fun ruralResidentialHousingAffectedByExpropriation compensatedRuralHousingAndRelocationCostsFairly =>
     let duty := ruralResidentialHousingAffectedByExpropriation
     { dutyApplies := duty
       violated := ruralResidentialHousingAffectedByExpropriation.and compensatedRuralHousingAndRelocationCostsFairly.not }⟩


theorem art48_rural_housing_duty_iff (a b : FactStatus) :
    (art48RuralHousingCompensationDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art48_rural_housing_duty_negated_iff (a b : FactStatus) :
    (art48RuralHousingCompensationDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art48_rural_housing_duty_undetermined_iff (a b : FactStatus) :
    (art48RuralHousingCompensationDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art48_rural_housing_violation_iff (a b : FactStatus) :
    (art48RuralHousingCompensationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art48_rural_housing_violation_negated_iff (a b : FactStatus) :
    (art48RuralHousingCompensationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art48_rural_housing_violation_undetermined_iff (a b : FactStatus) :
    (art48RuralHousingCompensationDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 县级以上地方人民政府将被征地农民纳入相应养老等社会保障体系的义务 -/
@[legal_model] structure Art48SocialSecurityInclusionOutcome where
  /-- 县级以上地方人民政府将被征地农民纳入相应养老等社会保障体系的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art48SocialSecurityInclusionDuty :
    LegalModel (FactStatus → FactStatus → Art48SocialSecurityInclusionOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 48 "5"
        "县级以上地方人民政府应当将被征地农民纳入相应的养老等社会保障体系。"
     methods := [.literal]
     conclusion := "县级以上地方人民政府应当将被征地农民纳入相应的养老等社会保障体系。"
     scopeNote := "只核第 48 条第 5 款将被征地农民纳入养老等社会保障体系的义务。社会保障费用筹集管理使用办法属省级制定，未单设模型。"
     externalFacts := [
       "是否征收农民集体所有土地（`farmerCollectiveLandExpropriated`）",
       "是否将被征地农民纳入相应的养老等社会保障体系（`includedAffectedFarmersInSocialSecuritySystem`）"
     ] },
   fun farmerCollectiveLandExpropriated includedAffectedFarmersInSocialSecuritySystem =>
     let duty := farmerCollectiveLandExpropriated
     { dutyApplies := duty
       violated := farmerCollectiveLandExpropriated.and includedAffectedFarmersInSocialSecuritySystem.not }⟩


theorem art48_social_security_duty_iff (a b : FactStatus) :
    (art48SocialSecurityInclusionDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art48_social_security_duty_negated_iff (a b : FactStatus) :
    (art48SocialSecurityInclusionDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art48_social_security_duty_undetermined_iff (a b : FactStatus) :
    (art48SocialSecurityInclusionDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art48_social_security_violation_iff (a b : FactStatus) :
    (art48SocialSecurityInclusionDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art48_social_security_violation_negated_iff (a b : FactStatus) :
    (art48SocialSecurityInclusionDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art48_social_security_violation_undetermined_iff (a b : FactStatus) :
    (art48SocialSecurityInclusionDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 被征地的农村集体经济组织将征收土地补偿费用收支状况向本集体经济组织成员公布并接受监督的义务 -/
@[legal_model] structure Art49FundsPublicationOutcome where
  /-- 被征地的农村集体经济组织将征收土地补偿费用收支状况向本集体经济组织成员公布并接受监督的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art49FundsPublicationDuty :
    LegalModel (FactStatus → FactStatus → Art49FundsPublicationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 49 "1"
        "被征地的农村集体经济组织应当将征收土地的补偿费用的收支状况向本集体经济组织的成员公布，接受监督。"
     methods := [.literal]
     conclusion := "被征地的农村集体经济组织应当将征收土地的补偿费用的收支状况向本集体经济组织的成员公布，接受监督。"
     scopeNote := "只核第 49 条第 1 款被征地农村集体经济组织公布补偿费用收支状况并接受监督的义务。是否收到补偿费用、是否公布并接受监督作为外部事实提供。"
     externalFacts := [
       "农村集体经济组织是否收到征收土地补偿费用（`compensationFundsReceivedByCollective`）",
       "是否将补偿费用收支状况向本集体经济组织成员公布并接受监督（`publishedFundsAccountToMembersAndAcceptedSupervision`）"
     ] },
   fun compensationFundsReceivedByCollective publishedFundsAccountToMembersAndAcceptedSupervision =>
     let duty := compensationFundsReceivedByCollective
     { dutyApplies := duty
       violated := compensationFundsReceivedByCollective.and publishedFundsAccountToMembersAndAcceptedSupervision.not }⟩


theorem art49_funds_publication_duty_iff (a b : FactStatus) :
    (art49FundsPublicationDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art49_funds_publication_duty_negated_iff (a b : FactStatus) :
    (art49FundsPublicationDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art49_funds_publication_duty_undetermined_iff (a b : FactStatus) :
    (art49FundsPublicationDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art49_funds_publication_violation_iff (a b : FactStatus) :
    (art49FundsPublicationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art49_funds_publication_violation_negated_iff (a b : FactStatus) :
    (art49FundsPublicationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art49_funds_publication_violation_undetermined_iff (a b : FactStatus) :
    (art49FundsPublicationDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 禁止侵占、挪用被征收土地单位的征地补偿费用和其他有关费用的禁止 -/
@[legal_model] def art49EmbezzlementMisappropriationProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 49 "2"
        "禁止侵占、挪用被征收土地单位的征地补偿费用和其他有关费用。"
     methods := [.literal]
     conclusion := "禁止侵占、挪用被征收土地单位的征地补偿费用和其他有关费用。"
     scopeNote := "只核第 49 条第 2 款禁止侵占、挪用征地补偿费用和其他有关费用的禁止。费用是否存在、是否发生侵占挪用作为外部事实提供。"
     externalFacts := [
       "是否存在被征收土地单位的征地补偿费用和其他有关费用（`expropriationCompensationFundsHeld`）",
       "是否发生侵占、挪用（`embezzledOrMisappropriatedFunds`）"
     ] },
   fun expropriationCompensationFundsHeld embezzledOrMisappropriatedFunds => expropriationCompensationFundsHeld.and embezzledOrMisappropriatedFunds⟩


theorem art49_embezzlement_iff (a b : FactStatus) :
    art49EmbezzlementMisappropriationProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art49_embezzlement_negated_iff (a b : FactStatus) :
    art49EmbezzlementMisappropriationProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art49_embezzlement_undetermined_iff (a b : FactStatus) :
    art49EmbezzlementMisappropriationProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art49_embezzlement_boundaries :
    art49EmbezzlementMisappropriationProhibition.expected .established .established = .established ∧
      art49EmbezzlementMisappropriationProhibition.expected .negated .established = .negated ∧
      art49EmbezzlementMisappropriationProhibition.expected .established .negated = .negated ∧
      art49EmbezzlementMisappropriationProhibition.expected .negated .negated = .negated := by
  decide

theorem art49_embezzlement_unknown_boundaries :
    art49EmbezzlementMisappropriationProhibition.expected .undetermined .established = .undetermined ∧
      art49EmbezzlementMisappropriationProhibition.expected .established .undetermined = .undetermined ∧
      art49EmbezzlementMisappropriationProhibition.expected .negated .undetermined = .negated ∧
      art49EmbezzlementMisappropriationProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 地方各级人民政府支持被征地的农村集体经济组织和农民从事开发经营、兴办企业的义务 -/
@[legal_model] structure Art50SupportDevelopmentOutcome where
  /-- 地方各级人民政府支持被征地的农村集体经济组织和农民从事开发经营、兴办企业的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art50SupportDevelopmentDuty :
    LegalModel (FactStatus → FactStatus → Art50SupportDevelopmentOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_07_006", "2020-01-01"⟩ 50 "1"
        "地方各级人民政府应当支持被征地的农村集体经济组织和农民从事开发经营，兴办企业。"
     methods := [.literal]
     conclusion := "地方各级人民政府应当支持被征地的农村集体经济组织和农民从事开发经营，兴办企业。"
     scopeNote := "只核第 50 条地方各级人民政府支持被征地的农村集体经济组织和农民从事开发经营、兴办企业的义务，支持内容合并为一个履行要件。"
     externalFacts := [
       "是否为地方各级人民政府（`localGovernmentAtAnyLevel`）",
       "是否支持被征地的农村集体经济组织和农民从事开发经营、兴办企业（`supportedAffectedCollectiveAndFarmersInDevelopmentAndEnterprises`）"
     ] },
   fun localGovernmentAtAnyLevel supportedAffectedCollectiveAndFarmersInDevelopmentAndEnterprises =>
     let duty := localGovernmentAtAnyLevel
     { dutyApplies := duty
       violated := localGovernmentAtAnyLevel.and supportedAffectedCollectiveAndFarmersInDevelopmentAndEnterprises.not }⟩


theorem art50_support_development_duty_iff (a b : FactStatus) :
    (art50SupportDevelopmentDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art50_support_development_duty_negated_iff (a b : FactStatus) :
    (art50SupportDevelopmentDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art50_support_development_duty_undetermined_iff (a b : FactStatus) :
    (art50SupportDevelopmentDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art50_support_development_violation_iff (a b : FactStatus) :
    (art50SupportDevelopmentDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art50_support_development_violation_negated_iff (a b : FactStatus) :
    (art50SupportDevelopmentDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art50_support_development_violation_undetermined_iff (a b : FactStatus) :
    (art50SupportDevelopmentDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

end CnLaw.Semantics.Ecology.LandManagement.ExpropriationProcedureAndCompensation
