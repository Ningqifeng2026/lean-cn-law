import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国传染病防治法》：传染病防治监督管理与执法程序

2025 年 4 月 30 日修订通过，2025 年 9 月 1 日起施行。全国库行政法 `cn_04_015`。

第 92 条县级以上人民政府应当定期研究部署重大传染病疫情防控等疾病预防控制工作，定期向社会发布传染病防治工作报告，向本级人民代表大会常务委员会报告传染病防治工作，依法接受监督。地方人民政府未履行传染病防治职责的，上级人民政府可以对其主要负责人进行约谈；被约谈的地方人民政府应当立即采取措施进行整改。
第 93 条县级以上人民政府疾病预防控制部门对传染病防治工作履行监督检查职责。
第 94 条县级以上人民政府卫生健康主管部门、疾病预防控制部门在履行监督检查职责时，有权进入传染病疫情发生现场及相关单位，开展查阅或者复制有关资料、采集样本、制作现场笔录等调查取证工作。被检查单位应当予以配合，不得拒绝、阻挠。
第 95 条县级以上地方人民政府疾病预防控制部门在履行监督检查职责时，发现可能被传染病病原体污染的公共饮用水源、食品以及相关物品，如不及时采取控制措施可能导致传染病传播、暴发、流行的，应当采取封闭公共饮用水源、封存食品以及相关物品或者暂停销售的临时控制措施，并予以检验或者进行消毒处理。经检验，对被污染的食品，应当予以销毁；对未被污染的食品或者经消毒处理后可以使用的物品，应当及时解除控制措施。
第 96 条县级以上人民政府卫生健康主管部门、疾病预防控制部门工作人员依法执行职务时，应当不少于两人，并出示执法证件，填写执法文书。执法文书经核对无误后，应当由执法人员和当事人签名。当事人拒绝签名的，执法人员应当注明情况。
第 97 条县级以上人民政府卫生健康主管部门、疾病预防控制部门应当依法建立健全内部监督制度；上级部门发现下级部门不及时处理职责范围内的事项或者不履行职责的，应当责令纠正或者直接予以处理。
第 98 条任何单位和个人对违反本法规定的行为，有权向县级以上人民政府及其卫生健康主管部门、疾病预防控制部门和有关机关举报。接到举报的机关应当及时调查、处理。对查证属实的举报，按照规定给予举报人奖励。县级以上人民政府及其卫生健康主管部门、疾病预防控制部门和有关机关应当对举报人的信息予以保密，保护举报人的合法权益。
第 99 条卫生健康、疾病预防控制等部门发现涉嫌传染病防治相关犯罪的，应当按照有关规定及时将案件移送公安机关。对依法不需要追究刑事责任或者免予刑事处罚，但依法应当追究行政责任的，公安机关、人民检察院、人民法院应当及时将案件移送卫生健康、疾病预防控制等部门。公安机关、人民检察院、人民法院商请卫生健康、疾病预防控制等部门提供检验检测结论、认定意见以及对涉案物品进行无害化处置等协助的，有关部门应当及时予以协助。
-/

namespace CnLaw.Semantics.Administrative.InfectiousDisease.InfectiousDiseaseSupervision
open CnLaw CnLaw.Organization


/-- 县级以上人民政府定期研究部署、发布工作报告、向本级人大常委会报告传染病防治工作并依法接受监督的义务 -/
@[legal_model] structure Art92GovernmentReportOutcome where
  /-- 县级以上人民政府定期研究部署、发布工作报告、向本级人大常委会报告传染病防治工作并依法接受监督的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art92GovernmentReportAndPublishDuty :
    LegalModel (FactStatus → FactStatus → Art92GovernmentReportOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 92 "1"
        "县级以上人民政府应当定期研究部署重大传染病疫情防控等疾病预防控制工作，定期向社会发布传染病防治工作报告，向本级人民代表大会常务委员会报告传染病防治工作，依法接受监督。"
     methods := [.literal]
     conclusion := "县级以上人民政府应当定期研究部署重大传染病疫情防控等疾病预防控制工作，定期向社会发布传染病防治工作报告，向本级人民代表大会常务委员会报告传染病防治工作，依法接受监督。"
     scopeNote := "只核第 92 条第 1 款县级以上人民政府的定期研究部署、发布工作报告、向本级人大常委会报告并接受监督义务。是否属于县级以上人民政府、是否履行该等义务作为外部事实提供。"
     externalFacts := [
       "是否为县级以上人民政府（`countyOrAboveGovernment`）",
       "是否已定期研究部署、发布工作报告、向本级人大常委会报告并接受监督（`performedReportAndPublishObligations`）"
     ] },
   fun countyOrAboveGovernment performedReportAndPublishObligations =>
     let duty := countyOrAboveGovernment
     { dutyApplies := duty
       violated := countyOrAboveGovernment.and performedReportAndPublishObligations.not }⟩


theorem art92_report_publish_duty_iff (a b : FactStatus) :
    (art92GovernmentReportAndPublishDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art92_report_publish_duty_negated_iff (a b : FactStatus) :
    (art92GovernmentReportAndPublishDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art92_report_publish_duty_undetermined_iff (a b : FactStatus) :
    (art92GovernmentReportAndPublishDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art92_report_publish_violation_iff (a b : FactStatus) :
    (art92GovernmentReportAndPublishDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art92_report_publish_violation_negated_iff (a b : FactStatus) :
    (art92GovernmentReportAndPublishDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art92_report_publish_violation_undetermined_iff (a b : FactStatus) :
    (art92GovernmentReportAndPublishDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 被约谈的地方人民政府应当立即采取措施进行整改的义务 -/
@[legal_model] structure Art92RectificationOutcome where
  /-- 被约谈的地方人民政府应当立即采取措施进行整改的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art92RectificationDuty :
    LegalModel (FactStatus → FactStatus → Art92RectificationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 92 "2"
        "被约谈的地方人民政府应当立即采取措施进行整改，约谈和整改情况应当纳入地方人民政府工作评议、考核记录。"
     methods := [.literal]
     conclusion := "地方人民政府未履行传染病防治职责的，上级人民政府可以对其主要负责人进行约谈；被约谈的地方人民政府应当立即采取措施进行整改，约谈和整改情况应当纳入工作评议、考核记录。"
     scopeNote := "只核第 92 条第 2 款被约谈的地方人民政府立即采取措施整改的义务。约谈本身属上级人民政府的裁量措施，未单设义务；纳入工作评议、考核记录并入整改履行要件一并核对。"
     externalFacts := [
       "地方人民政府是否被上级人民政府约谈（`localGovernmentSummonedForTalk`）",
       "是否立即采取措施进行整改并纳入评议考核记录（`immediatelyTookRectificationMeasures`）"
     ] },
   fun localGovernmentSummonedForTalk immediatelyTookRectificationMeasures =>
     let duty := localGovernmentSummonedForTalk
     { dutyApplies := duty
       violated := localGovernmentSummonedForTalk.and immediatelyTookRectificationMeasures.not }⟩


theorem art92_rectification_duty_iff (a b : FactStatus) :
    (art92RectificationDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art92_rectification_duty_negated_iff (a b : FactStatus) :
    (art92RectificationDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art92_rectification_duty_undetermined_iff (a b : FactStatus) :
    (art92RectificationDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art92_rectification_violation_iff (a b : FactStatus) :
    (art92RectificationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art92_rectification_violation_negated_iff (a b : FactStatus) :
    (art92RectificationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art92_rectification_violation_undetermined_iff (a b : FactStatus) :
    (art92RectificationDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 县级以上人民政府疾病预防控制部门对传染病防治工作履行监督检查职责的义务 -/
@[legal_model] structure Art93SupervisionOutcome where
  /-- 县级以上人民政府疾病预防控制部门对传染病防治工作履行监督检查职责的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art93SupervisionDuty :
    LegalModel (FactStatus → FactStatus → Art93SupervisionOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 93 "1"
        "县级以上人民政府疾病预防控制部门对传染病防治工作履行下列监督检查职责："
     methods := [.literal]
     conclusion := "县级以上人民政府疾病预防控制部门对下级人民政府疾病预防控制部门、疾病预防控制机构、医疗机构、采供血机构、消毒产品及其生产企业、饮用水供水单位、涉及饮用水卫生安全的产品、公共场所、学校、托育机构的传染病预防、控制工作履行监督检查职责。"
     scopeNote := "只核第 93 条第 1 款县级以上人民政府疾病预防控制部门对所列对象履行监督检查职责的义务。第 93 条第 2 款卫生健康、疾病预防控制等部门对病原微生物菌（毒）种和传染病检测样本的采集、保藏、提供、携带、运输、使用进行监督检查另属一款，未单独建模，事实未细分由外部判断。"
     externalFacts := [
       "是否为县级以上人民政府疾病预防控制部门（`countyOrAboveDiseaseControlDept`）",
       "是否对所列对象履行了监督检查职责（`performedListedSupervisionDuties`）"
     ] },
   fun countyOrAboveDiseaseControlDept performedListedSupervisionDuties =>
     let duty := countyOrAboveDiseaseControlDept
     { dutyApplies := duty
       violated := countyOrAboveDiseaseControlDept.and performedListedSupervisionDuties.not }⟩


theorem art93_supervision_duty_iff (a b : FactStatus) :
    (art93SupervisionDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art93_supervision_duty_negated_iff (a b : FactStatus) :
    (art93SupervisionDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art93_supervision_duty_undetermined_iff (a b : FactStatus) :
    (art93SupervisionDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art93_supervision_violation_iff (a b : FactStatus) :
    (art93SupervisionDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art93_supervision_violation_negated_iff (a b : FactStatus) :
    (art93SupervisionDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art93_supervision_violation_undetermined_iff (a b : FactStatus) :
    (art93SupervisionDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 被检查单位不得拒绝、阻挠卫生健康、疾病预防控制部门依法监督检查的禁止 -/
@[legal_model] def art94RefusalObstructionProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 94 "1"
        "被检查单位应当予以配合，不得拒绝、阻挠。"
     methods := [.literal]
     conclusion := "卫生健康主管部门、疾病预防控制部门依法履行监督检查职责时，被检查单位应当予以配合，不得拒绝、阻挠。"
     scopeNote := "只核第 94 条第 1 款被检查单位不得拒绝、阻挠监督检查的禁止。进入现场、查阅复制资料、采集样本、制作现场笔录等调查取证权限属授权性规定，未单设模型。"
     externalFacts := [
       "卫生健康主管部门、疾病预防控制部门是否在履行监督检查职责（`inspectionByCompetentDepartment`）",
       "被检查单位是否拒绝、阻挠监督检查（`refusedOrObstructedInspection`）"
     ] },
   fun inspectionByCompetentDepartment refusedOrObstructedInspection => inspectionByCompetentDepartment.and refusedOrObstructedInspection⟩


theorem art94_refusal_obstruction_iff (a b : FactStatus) :
    art94RefusalObstructionProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art94_refusal_obstruction_negated_iff (a b : FactStatus) :
    art94RefusalObstructionProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art94_refusal_obstruction_undetermined_iff (a b : FactStatus) :
    art94RefusalObstructionProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧
        ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art94_refusal_obstruction_boundaries :
    art94RefusalObstructionProhibition.expected .established .established = .established ∧
      art94RefusalObstructionProhibition.expected .negated .established = .negated ∧
      art94RefusalObstructionProhibition.expected .established .negated = .negated ∧
      art94RefusalObstructionProhibition.expected .negated .negated = .negated := by
  decide

theorem art94_refusal_obstruction_unknown_boundaries :
    art94RefusalObstructionProhibition.expected .undetermined .established = .undetermined ∧
      art94RefusalObstructionProhibition.expected .established .undetermined = .undetermined ∧
      art94RefusalObstructionProhibition.expected .negated .undetermined = .negated ∧
      art94RefusalObstructionProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 发现可能被传染病病原体污染的公共饮用水源、食品及相关物品时采取临时控制措施并予以检验或消毒的义务 -/
@[legal_model] structure Art95TemporaryControlOutcome where
  /-- 发现可能被传染病病原体污染的公共饮用水源、食品及相关物品时采取临时控制措施并予以检验或消毒的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art95TemporaryControlDuty :
    LegalModel (FactStatus → FactStatus → Art95TemporaryControlOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 95 "1"
        "县级以上地方人民政府疾病预防控制部门在履行监督检查职责时，发现可能被传染病病原体污染的公共饮用水源、食品以及相关物品，如不及时采取控制措施可能导致传染病传播、暴发、流行的，应当采取封闭公共饮用水源、封存食品以及相关物品或者暂停销售的临时控制措施，并予以检验或者进行消毒处理。"
     methods := [.literal]
     conclusion := "县级以上地方人民政府疾病预防控制部门在履行监督检查职责时，发现可能被传染病病原体污染的公共饮用水源、食品以及相关物品，如不及时采取控制措施可能导致传染病传播、暴发、流行的，应当采取封闭公共饮用水源、封存食品以及相关物品或者暂停销售的临时控制措施，并予以检验或者进行消毒处理。"
     scopeNote := "只核第 95 条第 1 款发现可能污染且不及时控制可能导致传播、暴发、流行时的临时控制与检验消毒义务。是否发现可能污染、是否可能导致流行、是否采取控制措施作为外部事实提供。"
     externalFacts := [
       "是否发现可能被传染病病原体污染且不及时控制可能导致传播、暴发、流行的公共饮用水源、食品及相关物品（`possibleContaminationRequiringControlFound`）",
       "是否采取封闭、封存、暂停销售等临时控制措施并予以检验或消毒处理（`tookTemporaryControlAndTesting`）"
     ] },
   fun possibleContaminationRequiringControlFound tookTemporaryControlAndTesting =>
     let duty := possibleContaminationRequiringControlFound
     { dutyApplies := duty
       violated := possibleContaminationRequiringControlFound.and tookTemporaryControlAndTesting.not }⟩


theorem art95_temporary_control_duty_iff (a b : FactStatus) :
    (art95TemporaryControlDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art95_temporary_control_duty_negated_iff (a b : FactStatus) :
    (art95TemporaryControlDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art95_temporary_control_duty_undetermined_iff (a b : FactStatus) :
    (art95TemporaryControlDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art95_temporary_control_violation_iff (a b : FactStatus) :
    (art95TemporaryControlDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art95_temporary_control_violation_negated_iff (a b : FactStatus) :
    (art95TemporaryControlDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art95_temporary_control_violation_undetermined_iff (a b : FactStatus) :
    (art95TemporaryControlDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 经检验对被污染的食品予以销毁的义务 -/
@[legal_model] structure Art95DestroyContaminatedFoodOutcome where
  /-- 经检验对被污染的食品予以销毁的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art95DestroyContaminatedFoodDuty :
    LegalModel (FactStatus → FactStatus → Art95DestroyContaminatedFoodOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 95 "1"
        "经检验，对被污染的食品，应当予以销毁；对未被污染的食品或者经消毒处理后可以使用的物品，应当及时解除控制措施。"
     methods := [.literal]
     conclusion := "经检验，对被污染的食品，应当予以销毁。"
     scopeNote := "只核第 95 条第 1 款经检验被污染食品的销毁义务。检验结论、销毁行为均作为外部事实提供。"
     externalFacts := [
       "经检验食品是否被污染（`foodTestedContaminated`）",
       "是否对被污染的食品予以销毁（`destroyedContaminatedFood`）"
     ] },
   fun foodTestedContaminated destroyedContaminatedFood =>
     let duty := foodTestedContaminated
     { dutyApplies := duty
       violated := foodTestedContaminated.and destroyedContaminatedFood.not }⟩


theorem art95_destroy_contaminated_duty_iff (a b : FactStatus) :
    (art95DestroyContaminatedFoodDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art95_destroy_contaminated_duty_negated_iff (a b : FactStatus) :
    (art95DestroyContaminatedFoodDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art95_destroy_contaminated_duty_undetermined_iff (a b : FactStatus) :
    (art95DestroyContaminatedFoodDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art95_destroy_contaminated_violation_iff (a b : FactStatus) :
    (art95DestroyContaminatedFoodDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art95_destroy_contaminated_violation_negated_iff (a b : FactStatus) :
    (art95DestroyContaminatedFoodDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art95_destroy_contaminated_violation_undetermined_iff (a b : FactStatus) :
    (art95DestroyContaminatedFoodDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 对未被污染的食品或者经消毒处理后可以使用的物品及时解除控制措施的义务 -/
@[legal_model] structure Art95ReleaseControlOutcome where
  /-- 对未被污染的食品或者经消毒处理后可以使用的物品及时解除控制措施的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art95ReleaseControlDuty :
    LegalModel (FactStatus → FactStatus → Art95ReleaseControlOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 95 "1"
        "经检验，对被污染的食品，应当予以销毁；对未被污染的食品或者经消毒处理后可以使用的物品，应当及时解除控制措施。"
     methods := [.literal]
     conclusion := "对未被污染的食品或者经消毒处理后可以使用的物品，应当及时解除控制措施。"
     scopeNote := "只核第 95 条第 1 款对未被污染食品或者经消毒处理后可以使用物品及时解除控制措施的义务。是否属于应当解除的情形、是否及时解除作为外部事实提供。"
     externalFacts := [
       "经检验食品未被污染或者物品经消毒处理后可以使用（`foodNotContaminatedOrDisinfectedUsable`）",
       "是否及时解除控制措施（`releasedControlMeasuresTimely`）"
     ] },
   fun foodNotContaminatedOrDisinfectedUsable releasedControlMeasuresTimely =>
     let duty := foodNotContaminatedOrDisinfectedUsable
     { dutyApplies := duty
       violated := foodNotContaminatedOrDisinfectedUsable.and releasedControlMeasuresTimely.not }⟩


theorem art95_release_control_duty_iff (a b : FactStatus) :
    (art95ReleaseControlDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art95_release_control_duty_negated_iff (a b : FactStatus) :
    (art95ReleaseControlDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art95_release_control_duty_undetermined_iff (a b : FactStatus) :
    (art95ReleaseControlDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art95_release_control_violation_iff (a b : FactStatus) :
    (art95ReleaseControlDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art95_release_control_violation_negated_iff (a b : FactStatus) :
    (art95ReleaseControlDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art95_release_control_violation_undetermined_iff (a b : FactStatus) :
    (art95ReleaseControlDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 卫生健康、疾病预防控制部门工作人员依法执行职务时不少于两人、出示执法证件、填写执法文书的义务 -/
@[legal_model] structure Art96EnforcementFormalitiesOutcome where
  /-- 卫生健康、疾病预防控制部门工作人员依法执行职务时不少于两人、出示执法证件、填写执法文书的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art96EnforcementFormalitiesDuty :
    LegalModel (FactStatus → FactStatus → Art96EnforcementFormalitiesOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 96 "1"
        "县级以上人民政府卫生健康主管部门、疾病预防控制部门工作人员依法执行职务时，应当不少于两人，并出示执法证件，填写执法文书。"
     methods := [.literal]
     conclusion := "县级以上人民政府卫生健康主管部门、疾病预防控制部门工作人员依法执行职务时，应当不少于两人，并出示执法证件，填写执法文书。"
     scopeNote := "只核第 96 条第 1 款执法人员依法执行职务时不少于两人、出示执法证件、填写执法文书的义务，三项要求合并为一个履行要件。执法人员是否依法执行职务、是否满足三项形式要求作为外部事实提供。"
     externalFacts := [
       "是否为卫生健康主管部门、疾病预防控制部门工作人员依法执行职务（`staffExecutingOfficialDuties`）",
       "是否不少于两人且出示执法证件并填写执法文书（`atLeastTwoOfficersWithCredentialsAndDocuments`）"
     ] },
   fun staffExecutingOfficialDuties atLeastTwoOfficersWithCredentialsAndDocuments =>
     let duty := staffExecutingOfficialDuties
     { dutyApplies := duty
       violated := staffExecutingOfficialDuties.and atLeastTwoOfficersWithCredentialsAndDocuments.not }⟩


theorem art96_enforcement_formalities_duty_iff (a b : FactStatus) :
    (art96EnforcementFormalitiesDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art96_enforcement_formalities_duty_negated_iff (a b : FactStatus) :
    (art96EnforcementFormalitiesDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art96_enforcement_formalities_duty_undetermined_iff (a b : FactStatus) :
    (art96EnforcementFormalitiesDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art96_enforcement_formalities_violation_iff (a b : FactStatus) :
    (art96EnforcementFormalitiesDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art96_enforcement_formalities_violation_negated_iff (a b : FactStatus) :
    (art96EnforcementFormalitiesDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art96_enforcement_formalities_violation_undetermined_iff (a b : FactStatus) :
    (art96EnforcementFormalitiesDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 执法文书经核对无误后由执法人员和当事人签名，当事人拒绝签名时执法人员注明情况的义务 -/
@[legal_model] structure Art96SignatureRefusalOutcome where
  /-- 执法文书经核对无误后由执法人员和当事人签名，当事人拒绝签名时执法人员注明情况的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art96SignatureRefusalDuty :
    LegalModel (FactStatus → FactStatus → FactStatus → Art96SignatureRefusalOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 96 "2"
        "执法文书经核对无误后，应当由执法人员和当事人签名。当事人拒绝签名的，执法人员应当注明情况。"
     methods := [.literal]
     conclusion := "执法文书经核对无误后，应当由执法人员和当事人签名。当事人拒绝签名的，执法人员应当注明情况。"
     scopeNote := "只核第 96 条第 2 款执法文书经核对无误后的签名与拒绝签名注明义务。文书是否经核对无误、是否签名、当事人是否拒绝签名且执法人员是否注明情况作为外部事实提供；当事人拒绝签名且注明情况时视为义务已履行。"
     externalFacts := [
       "执法文书是否经核对无误（`enforcementDocumentsVerified`）",
       "是否由执法人员和当事人签名（`documentsSignedByOfficersAndParty`）",
       "当事人是否拒绝签名且执法人员是否注明情况（`partyRefusedAndOfficersNotedRefusal`）"
     ] },
   fun enforcementDocumentsVerified documentsSignedByOfficersAndParty partyRefusedAndOfficersNotedRefusal =>
     let duty := enforcementDocumentsVerified
     { dutyApplies := duty
       violated := enforcementDocumentsVerified.and (documentsSignedByOfficersAndParty.not.and partyRefusedAndOfficersNotedRefusal.not) }⟩


theorem art96_signature_refusal_duty_iff (a b c : FactStatus) :
    (art96SignatureRefusalDuty.expected a b c).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art96_signature_refusal_duty_negated_iff (a b c : FactStatus) :
    (art96SignatureRefusalDuty.expected a b c).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art96_signature_refusal_duty_undetermined_iff (a b c : FactStatus) :
    (art96SignatureRefusalDuty.expected a b c).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> cases c <;> decide

theorem art96_signature_refusal_violation_iff (a b c : FactStatus) :
    (art96SignatureRefusalDuty.expected a b c).violated = .established ↔
      a = .established ∧ b = .negated ∧ c = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art96_signature_refusal_violation_negated_iff (a b c : FactStatus) :
    (art96SignatureRefusalDuty.expected a b c).violated = .negated ↔
      a = .negated ∨ b = .established ∨ c = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art96_signature_refusal_violation_undetermined_iff (a b c : FactStatus) :
    (art96SignatureRefusalDuty.expected a b c).violated = .undetermined ↔
      ¬ (a = .established ∧ b = .negated ∧ c = .negated) ∧
        ¬ (a = .negated ∨ b = .established ∨ c = .established) := by
  cases a <;> cases b <;> cases c <;> decide

/-- 县级以上人民政府卫生健康、疾病预防控制部门依法建立健全内部监督制度并监督工作人员履职的义务 -/
@[legal_model] structure Art97InternalSupervisionOutcome where
  /-- 县级以上人民政府卫生健康、疾病预防控制部门依法建立健全内部监督制度并监督工作人员履职的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art97InternalSupervisionDuty :
    LegalModel (FactStatus → FactStatus → Art97InternalSupervisionOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 97 "1"
        "县级以上人民政府卫生健康主管部门、疾病预防控制部门应当依法建立健全内部监督制度，对其工作人员依据法定职权和程序履行职责的情况进行监督。"
     methods := [.literal]
     conclusion := "县级以上人民政府卫生健康主管部门、疾病预防控制部门应当依法建立健全内部监督制度，对其工作人员依据法定职权和程序履行职责的情况进行监督。"
     scopeNote := "只核第 97 条第 1 款建立健全内部监督制度的义务，对工作人员履职情况的监督并入履行要件。部门身份与是否建立制度作为外部事实提供。"
     externalFacts := [
       "是否为县级以上人民政府卫生健康主管部门、疾病预防控制部门（`healthOrDiseaseControlDepartment`）",
       "是否依法建立健全内部监督制度并监督工作人员履职（`establishedInternalSupervisionSystem`）"
     ] },
   fun healthOrDiseaseControlDepartment establishedInternalSupervisionSystem =>
     let duty := healthOrDiseaseControlDepartment
     { dutyApplies := duty
       violated := healthOrDiseaseControlDepartment.and establishedInternalSupervisionSystem.not }⟩


theorem art97_internal_supervision_duty_iff (a b : FactStatus) :
    (art97InternalSupervisionDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art97_internal_supervision_duty_negated_iff (a b : FactStatus) :
    (art97InternalSupervisionDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art97_internal_supervision_duty_undetermined_iff (a b : FactStatus) :
    (art97InternalSupervisionDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art97_internal_supervision_violation_iff (a b : FactStatus) :
    (art97InternalSupervisionDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art97_internal_supervision_violation_negated_iff (a b : FactStatus) :
    (art97InternalSupervisionDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art97_internal_supervision_violation_undetermined_iff (a b : FactStatus) :
    (art97InternalSupervisionDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 上级卫生健康、疾病预防控制部门发现下级部门不及时处理事项或者不履行职责时责令纠正或者直接处理的义务 -/
@[legal_model] structure Art97SuperiorCorrectionOutcome where
  /-- 上级卫生健康、疾病预防控制部门发现下级部门不及时处理事项或者不履行职责时责令纠正或者直接处理的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art97SuperiorCorrectionDuty :
    LegalModel (FactStatus → FactStatus → Art97SuperiorCorrectionOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 97 "2"
        "上级人民政府卫生健康主管部门、疾病预防控制部门发现下级人民政府卫生健康主管部门、疾病预防控制部门不及时处理职责范围内的事项或者不履行职责的，应当责令纠正或者直接予以处理。"
     methods := [.literal]
     conclusion := "上级人民政府卫生健康主管部门、疾病预防控制部门发现下级人民政府卫生健康主管部门、疾病预防控制部门不及时处理职责范围内的事项或者不履行职责的，应当责令纠正或者直接予以处理。"
     scopeNote := "只核第 97 条第 2 款上级部门发现下级部门不及时处理事项或者不履行职责时的责令纠正或者直接处理义务。发现与否、是否责令纠正或者直接处理作为外部事实提供。"
     externalFacts := [
       "上级部门是否发现下级部门不及时处理职责范围内的事项或者不履行职责（`superiorFoundSubordinateDelayOrOmission`）",
       "是否责令纠正或者直接予以处理（`orderedCorrectionOrHandledDirectly`）"
     ] },
   fun superiorFoundSubordinateDelayOrOmission orderedCorrectionOrHandledDirectly =>
     let duty := superiorFoundSubordinateDelayOrOmission
     { dutyApplies := duty
       violated := superiorFoundSubordinateDelayOrOmission.and orderedCorrectionOrHandledDirectly.not }⟩


theorem art97_superior_correction_duty_iff (a b : FactStatus) :
    (art97SuperiorCorrectionDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art97_superior_correction_duty_negated_iff (a b : FactStatus) :
    (art97SuperiorCorrectionDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art97_superior_correction_duty_undetermined_iff (a b : FactStatus) :
    (art97SuperiorCorrectionDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art97_superior_correction_violation_iff (a b : FactStatus) :
    (art97SuperiorCorrectionDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art97_superior_correction_violation_negated_iff (a b : FactStatus) :
    (art97SuperiorCorrectionDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art97_superior_correction_violation_undetermined_iff (a b : FactStatus) :
    (art97SuperiorCorrectionDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 接到违反本法行为举报的机关及时调查、处理的义务 -/
@[legal_model] structure Art98ReportHandlingOutcome where
  /-- 接到违反本法行为举报的机关及时调查、处理的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art98ReportHandlingDuty :
    LegalModel (FactStatus → FactStatus → Art98ReportHandlingOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 98 "2"
        "接到举报的机关应当及时调查、处理。"
     methods := [.literal]
     conclusion := "任何单位和个人对违反本法规定的行为，有权向县级以上人民政府及其卫生健康主管部门、疾病预防控制部门和有关机关举报。接到举报的机关应当及时调查、处理。"
     scopeNote := "只核第 98 条第 2 款接到举报的机关及时调查、处理义务。举报是否收到、是否及时调查处理作为外部事实提供。"
     externalFacts := [
       "有关机关是否接到违反本法行为的举报（`reportOfViolationReceived`）",
       "是否及时调查、处理（`investigatedAndHandledTimely`）"
     ] },
   fun reportOfViolationReceived investigatedAndHandledTimely =>
     let duty := reportOfViolationReceived
     { dutyApplies := duty
       violated := reportOfViolationReceived.and investigatedAndHandledTimely.not }⟩


theorem art98_report_handling_duty_iff (a b : FactStatus) :
    (art98ReportHandlingDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art98_report_handling_duty_negated_iff (a b : FactStatus) :
    (art98ReportHandlingDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art98_report_handling_duty_undetermined_iff (a b : FactStatus) :
    (art98ReportHandlingDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art98_report_handling_violation_iff (a b : FactStatus) :
    (art98ReportHandlingDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art98_report_handling_violation_negated_iff (a b : FactStatus) :
    (art98ReportHandlingDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art98_report_handling_violation_undetermined_iff (a b : FactStatus) :
    (art98ReportHandlingDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 对查证属实的举报按照规定给予举报人奖励的义务 -/
@[legal_model] structure Art98RewardOutcome where
  /-- 对查证属实的举报按照规定给予举报人奖励的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art98RewardDuty :
    LegalModel (FactStatus → FactStatus → Art98RewardOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 98 "2"
        "对查证属实的举报，按照规定给予举报人奖励。"
     methods := [.literal]
     conclusion := "对查证属实的举报，按照规定给予举报人奖励。"
     scopeNote := "只核第 98 条第 2 款对查证属实举报给予奖励的义务。举报是否查证属实、是否按规定给予奖励作为外部事实提供。"
     externalFacts := [
       "举报是否查证属实（`reportVerifiedTrue`）",
       "是否按照规定给予举报人奖励（`grantedRewardAsPrescribed`）"
     ] },
   fun reportVerifiedTrue grantedRewardAsPrescribed =>
     let duty := reportVerifiedTrue
     { dutyApplies := duty
       violated := reportVerifiedTrue.and grantedRewardAsPrescribed.not }⟩


theorem art98_reward_duty_iff (a b : FactStatus) :
    (art98RewardDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art98_reward_duty_negated_iff (a b : FactStatus) :
    (art98RewardDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art98_reward_duty_undetermined_iff (a b : FactStatus) :
    (art98RewardDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art98_reward_violation_iff (a b : FactStatus) :
    (art98RewardDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art98_reward_violation_negated_iff (a b : FactStatus) :
    (art98RewardDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art98_reward_violation_undetermined_iff (a b : FactStatus) :
    (art98RewardDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 县级以上人民政府及其卫生健康、疾病预防控制部门和有关机关对举报人信息予以保密、保护举报人合法权益的义务 -/
@[legal_model] structure Art98ConfidentialityOutcome where
  /-- 县级以上人民政府及其卫生健康、疾病预防控制部门和有关机关对举报人信息予以保密、保护举报人合法权益的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art98ConfidentialityDuty :
    LegalModel (FactStatus → FactStatus → Art98ConfidentialityOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 98 "2"
        "县级以上人民政府及其卫生健康主管部门、疾病预防控制部门和有关机关应当对举报人的信息予以保密，保护举报人的合法权益。"
     methods := [.literal]
     conclusion := "县级以上人民政府及其卫生健康主管部门、疾病预防控制部门和有关机关应当对举报人的信息予以保密，保护举报人的合法权益。"
     scopeNote := "只核第 98 条第 2 款对举报人信息予以保密的义务，保护举报人合法权益并入履行要件。机关是否接到举报、是否保密作为外部事实提供。"
     externalFacts := [
       "有关机关是否接到举报（`reportReceivedByAuthority`）",
       "是否对举报人信息予以保密并保护举报人合法权益（`keptInformantInformationConfidential`）"
     ] },
   fun reportReceivedByAuthority keptInformantInformationConfidential =>
     let duty := reportReceivedByAuthority
     { dutyApplies := duty
       violated := reportReceivedByAuthority.and keptInformantInformationConfidential.not }⟩


theorem art98_confidentiality_duty_iff (a b : FactStatus) :
    (art98ConfidentialityDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art98_confidentiality_duty_negated_iff (a b : FactStatus) :
    (art98ConfidentialityDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art98_confidentiality_duty_undetermined_iff (a b : FactStatus) :
    (art98ConfidentialityDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art98_confidentiality_violation_iff (a b : FactStatus) :
    (art98ConfidentialityDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art98_confidentiality_violation_negated_iff (a b : FactStatus) :
    (art98ConfidentialityDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art98_confidentiality_violation_undetermined_iff (a b : FactStatus) :
    (art98ConfidentialityDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 卫生健康、疾病预防控制等部门发现涉嫌传染病防治相关犯罪时及时移送公安机关的义务 -/
@[legal_model] structure Art99CriminalCaseTransferOutcome where
  /-- 卫生健康、疾病预防控制等部门发现涉嫌传染病防治相关犯罪时及时移送公安机关的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art99CriminalCaseTransferDuty :
    LegalModel (FactStatus → FactStatus → Art99CriminalCaseTransferOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 99 "1"
        "卫生健康、疾病预防控制等部门发现涉嫌传染病防治相关犯罪的，应当按照有关规定及时将案件移送公安机关。"
     methods := [.literal]
     conclusion := "卫生健康、疾病预防控制等部门发现涉嫌传染病防治相关犯罪的，应当按照有关规定及时将案件移送公安机关。"
     scopeNote := "只核第 99 条第 1 款卫生健康、疾病预防控制等部门发现涉嫌犯罪时及时移送公安机关的义务。是否发现涉嫌犯罪、是否及时移送作为外部事实提供；公安机关审查处理未单列。"
     externalFacts := [
       "是否发现涉嫌传染病防治相关犯罪（`suspectedCrimeDiscovered`）",
       "是否按照有关规定及时将案件移送公安机关（`transferredCaseToPublicSecurityTimely`）"
     ] },
   fun suspectedCrimeDiscovered transferredCaseToPublicSecurityTimely =>
     let duty := suspectedCrimeDiscovered
     { dutyApplies := duty
       violated := suspectedCrimeDiscovered.and transferredCaseToPublicSecurityTimely.not }⟩


theorem art99_criminal_case_transfer_duty_iff (a b : FactStatus) :
    (art99CriminalCaseTransferDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art99_criminal_case_transfer_duty_negated_iff (a b : FactStatus) :
    (art99CriminalCaseTransferDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art99_criminal_case_transfer_duty_undetermined_iff (a b : FactStatus) :
    (art99CriminalCaseTransferDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art99_criminal_case_transfer_violation_iff (a b : FactStatus) :
    (art99CriminalCaseTransferDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art99_criminal_case_transfer_violation_negated_iff (a b : FactStatus) :
    (art99CriminalCaseTransferDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art99_criminal_case_transfer_violation_undetermined_iff (a b : FactStatus) :
    (art99CriminalCaseTransferDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 依法不需要追究刑事责任或者免予刑事处罚但应当追究行政责任时，公安机关、人民检察院、人民法院及时移送卫生健康、疾病预防控制等部门的义务 -/
@[legal_model] structure Art99ReverseTransferOutcome where
  /-- 依法不需要追究刑事责任或者免予刑事处罚但应当追究行政责任时，公安机关、人民检察院、人民法院及时移送卫生健康、疾病预防控制等部门的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art99ReverseTransferDuty :
    LegalModel (FactStatus → FactStatus → Art99ReverseTransferOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 99 "2"
        "对依法不需要追究刑事责任或者免予刑事处罚，但依法应当追究行政责任的，公安机关、人民检察院、人民法院应当及时将案件移送卫生健康、疾病预防控制等部门，有关部门应当依法处理。"
     methods := [.literal]
     conclusion := "对依法不需要追究刑事责任或者免予刑事处罚，但依法应当追究行政责任的，公安机关、人民检察院、人民法院应当及时将案件移送卫生健康、疾病预防控制等部门，有关部门应当依法处理。"
     scopeNote := "只核第 99 条第 2 款公安机关、人民检察院、人民法院及时移送卫生健康、疾病预防控制等部门的义务，有关部门依法处理并入履行要件。是否符合不移送追究刑事责任但应追究行政责任的情形、是否及时移送作为外部事实提供。"
     externalFacts := [
       "是否属于依法不需要追究刑事责任或者免予刑事处罚但应当追究行政责任的情形（`noCriminalLiabilityButAdministrativeResponsibility`）",
       "公安机关、人民检察院、人民法院是否及时将案件移送卫生健康、疾病预防控制等部门（`transferredCaseToHealthDeptTimely`）"
     ] },
   fun noCriminalLiabilityButAdministrativeResponsibility transferredCaseToHealthDeptTimely =>
     let duty := noCriminalLiabilityButAdministrativeResponsibility
     { dutyApplies := duty
       violated := noCriminalLiabilityButAdministrativeResponsibility.and transferredCaseToHealthDeptTimely.not }⟩


theorem art99_reverse_transfer_duty_iff (a b : FactStatus) :
    (art99ReverseTransferDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art99_reverse_transfer_duty_negated_iff (a b : FactStatus) :
    (art99ReverseTransferDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art99_reverse_transfer_duty_undetermined_iff (a b : FactStatus) :
    (art99ReverseTransferDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art99_reverse_transfer_violation_iff (a b : FactStatus) :
    (art99ReverseTransferDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art99_reverse_transfer_violation_negated_iff (a b : FactStatus) :
    (art99ReverseTransferDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art99_reverse_transfer_violation_undetermined_iff (a b : FactStatus) :
    (art99ReverseTransferDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 公安机关、人民检察院、人民法院商请提供检验检测结论、认定意见以及对涉案物品进行无害化处置等协助时，有关部门及时予以协助的义务 -/
@[legal_model] structure Art99AssistanceOutcome where
  /-- 公安机关、人民检察院、人民法院商请提供检验检测结论、认定意见以及对涉案物品进行无害化处置等协助时，有关部门及时予以协助的义务：义务成立 -/
  dutyApplies : FactStatus
  /-- 义务触发事实成立而履行要件否定 -/
  violated : FactStatus

@[legal_model] def art99AssistanceDuty :
    LegalModel (FactStatus → FactStatus → Art99AssistanceOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_015", "2025-09-01"⟩ 99 "3"
        "公安机关、人民检察院、人民法院商请卫生健康、疾病预防控制等部门提供检验检测结论、认定意见以及对涉案物品进行无害化处置等协助的，有关部门应当及时予以协助。"
     methods := [.literal]
     conclusion := "公安机关、人民检察院、人民法院商请卫生健康、疾病预防控制等部门提供检验检测结论、认定意见以及对涉案物品进行无害化处置等协助的，有关部门应当及时予以协助。"
     scopeNote := "只核第 99 条第 3 款有关部门对司法机关商请协助及时予以协助的义务。是否商请、是否及时协助作为外部事实提供。"
     externalFacts := [
       "公安机关、人民检察院、人民法院是否商请卫生健康、疾病预防控制等部门提供检验检测结论、认定意见或者无害化处置等协助（`assistanceRequestedByJudicialOrgan`）",
       "有关部门是否及时予以协助（`providedAssistanceTimely`）"
     ] },
   fun assistanceRequestedByJudicialOrgan providedAssistanceTimely =>
     let duty := assistanceRequestedByJudicialOrgan
     { dutyApplies := duty
       violated := assistanceRequestedByJudicialOrgan.and providedAssistanceTimely.not }⟩


theorem art99_assistance_duty_iff (a b : FactStatus) :
    (art99AssistanceDuty.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art99_assistance_duty_negated_iff (a b : FactStatus) :
    (art99AssistanceDuty.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art99_assistance_duty_undetermined_iff (a b : FactStatus) :
    (art99AssistanceDuty.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art99_assistance_violation_iff (a b : FactStatus) :
    (art99AssistanceDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art99_assistance_violation_negated_iff (a b : FactStatus) :
    (art99AssistanceDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art99_assistance_violation_undetermined_iff (a b : FactStatus) :
    (art99AssistanceDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨
        (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

end CnLaw.Semantics.Administrative.InfectiousDisease.InfectiousDiseaseSupervision
