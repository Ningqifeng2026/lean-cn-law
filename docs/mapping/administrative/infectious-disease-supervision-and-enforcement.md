## 县级以上人民政府及其疾病预防控制部门在传染病防治监督检查、临时控制措施、执法程序、社会监督与案件移送中负有哪些义务，被检查单位和有关机关不得有哪些行为？

本专题覆盖《中华人民共和国传染病防治法》（2025 年 4 月 30 日修订通过，2025 年 9 月 1 日起施行；全国库 `cn_04_015`）第 92 条至第 99 条。该章规定县级以上人民政府定期研究部署、发布并报告传染病防治工作，地方政府被约谈后立即整改；疾病预防控制部门对下级部门、疾控机构、医疗机构、采供血机构、消毒产品、饮用水供水单位、公共场所、学校、托育机构等的监督检查职责；被检查单位配合检查、不得拒绝阻挠；发现可能污染时采取封闭、封存、暂停销售等临时控制措施并对污染食品销毁、对未污染或消毒后可用的及时解除控制；执法人员不少于两人、出示执法证件、填写执法文书，文书经核对无误后签名、当事人拒绝签名时注明情况；内部监督与上级责令纠正、直接处理；举报的受理、调查、奖励与举报人信息保密；以及涉嫌犯罪案件向公安机关移送、反向移送和司法协助。

模块 `CnLaw.Semantics.Administrative.InfectiousDisease.InfectiousDiseaseSupervision`，命名空间 `CnLaw.Semantics.Administrative.InfectiousDisease.InfectiousDiseaseSupervision`。

县级以上人民政府未定期研究部署、发布报告或者向本级人大常委会报告传染病防治工作；地方人民政府因未履行传染病防治职责被上级约谈后未立即整改；疾病预防控制部门未履行对下级部门、疾控机构、医疗机构、采供血机构、消毒产品生产企业、饮用水供水单位、公共场所、学校、托育机构的监督检查职责；被检查单位拒绝、阻挠监督检查；发现可能被传染病病原体污染的公共饮用水源、食品及相关物品而不及时采取临时控制措施；经检验被污染的食品未予销毁；对未被污染的食品或者经消毒处理后可以使用的物品未及时解除控制措施；执法人员少于两人、未出示执法证件或者未填写执法文书；执法文书经核对无误后未签名，当事人拒绝签名而执法人员未注明情况；上级部门发现下级部门不及时处理事项或者不履行职责而不责令纠正或者直接处理；接到举报的机关不及时调查、处理；对查证属实的举报不给予奖励；接到举报的机关不保密举报人信息；发现涉嫌传染病防治相关犯罪而不及时移送公安机关；依法应当追究行政责任而公安机关、人民检察院、人民法院不及时移送有关部门；商请提供检验检测结论、认定意见或者无害化处置等协助而不及时协助。各义务与禁止的要件须分别核对。

| 条款 | 事实与结论 | 定理 |
|---|---|---|
| 第 92 条第 1 款 · 人民政府定期研究部署、发布工作报告并报告人大常委会的义务 | 县级以上人民政府（`countyOrAboveGovernment`）时，定期研究部署、向社会发布传染病防治工作报告、向本级人大常委会报告并依法接受监督（`performedReportAndPublishObligations`）的义务（`dutyApplies`）成立；义务成立而未履行的，违反（`violated`）成立；义务成立而履行情况未定的，违反未定；不属于县级以上人民政府的，义务与违反均否定。 | `art92_report_publish_duty_iff`, `art92_report_publish_duty_negated_iff`, `art92_report_publish_duty_undetermined_iff`, `art92_report_publish_violation_iff`, `art92_report_publish_violation_negated_iff`, `art92_report_publish_violation_undetermined_iff` |
| 第 92 条第 2 款 · 被约谈地方人民政府立即整改的义务 | 地方人民政府被约谈（`localGovernmentSummonedForTalk`）时，立即采取措施进行整改（`immediatelyTookRectificationMeasures`）的义务成立；义务成立而未立即整改的，违反成立；义务成立而整改情况未定的，违反未定；未被约谈的，义务与违反均否定。 | `art92_rectification_duty_iff`, `art92_rectification_duty_negated_iff`, `art92_rectification_duty_undetermined_iff`, `art92_rectification_violation_iff`, `art92_rectification_violation_negated_iff`, `art92_rectification_violation_undetermined_iff` |
| 第 93 条第 1 款 · 疾病预防控制部门履行监督检查职责的义务 | 县级以上人民政府疾病预防控制部门（`countyOrAboveDiseaseControlDept`）时，对下级部门、疾控机构、医疗机构、采供血机构、消毒产品及饮用水供水单位、公共场所、学校、托育机构等履行监督检查职责（`performedListedSupervisionDuties`）的义务成立；义务成立而未履行的，违反成立；义务成立而履行情况未定的，违反未定；不属于该部门的，义务与违反均否定。 | `art93_supervision_duty_iff`, `art93_supervision_duty_negated_iff`, `art93_supervision_duty_undetermined_iff`, `art93_supervision_violation_iff`, `art93_supervision_violation_negated_iff`, `art93_supervision_violation_undetermined_iff` |
| 第 94 条第 1 款 · 被检查单位不得拒绝、阻挠监督检查 | 卫生健康主管部门、疾病预防控制部门在履行监督检查职责（`inspectionByCompetentDepartment`）且被检查单位拒绝、阻挠（`refusedOrObstructedInspection`）时，禁止成立；部门未依法检查或者被检查单位未拒绝阻挠的，禁止否定；混合待核的，未定。 | `art94_refusal_obstruction_iff`, `art94_refusal_obstruction_negated_iff`, `art94_refusal_obstruction_undetermined_iff`, `art94_refusal_obstruction_boundaries`, `art94_refusal_obstruction_unknown_boundaries` |
| 第 95 条第 1 款 · 发现可能污染时采取临时控制措施并检验消毒的义务 | 发现可能被传染病病原体污染且不及时采取控制措施可能导致传染病传播、暴发、流行的公共饮用水源、食品及相关物品（`possibleContaminationRequiringControlFound`）时，采取封闭饮用水源、封存食品及相关物品或者暂停销售的临时控制措施并予以检验或者进行消毒处理（`tookTemporaryControlAndTesting`）的义务成立；义务成立而未采取的，违反成立；义务成立而采取情况未定的，违反未定；未发现可能污染的，义务与违反均否定。 | `art95_temporary_control_duty_iff`, `art95_temporary_control_duty_negated_iff`, `art95_temporary_control_duty_undetermined_iff`, `art95_temporary_control_violation_iff`, `art95_temporary_control_violation_negated_iff`, `art95_temporary_control_violation_undetermined_iff` |
| 第 95 条第 1 款 · 对被污染食品予以销毁的义务 | 经检验食品被污染（`foodTestedContaminated`）时，予以销毁（`destroyedContaminatedFood`）的义务成立；义务成立而未销毁的，违反成立；义务成立而销毁情况未定的，违反未定；食品未被污染的，义务与违反均否定。 | `art95_destroy_contaminated_duty_iff`, `art95_destroy_contaminated_duty_negated_iff`, `art95_destroy_contaminated_duty_undetermined_iff`, `art95_destroy_contaminated_violation_iff`, `art95_destroy_contaminated_violation_negated_iff`, `art95_destroy_contaminated_violation_undetermined_iff` |
| 第 95 条第 1 款 · 对未污染食品或者消毒后可用物品及时解除控制措施的义务 | 经检验食品未被污染或者物品经消毒处理后可以使用（`foodNotContaminatedOrDisinfectedUsable`）时，及时解除控制措施（`releasedControlMeasuresTimely`）的义务成立；义务成立而未及时解除的，违反成立；义务成立而解除情况未定的，违反未定；不属于应当解除情形的，义务与违反均否定。 | `art95_release_control_duty_iff`, `art95_release_control_duty_negated_iff`, `art95_release_control_duty_undetermined_iff`, `art95_release_control_violation_iff`, `art95_release_control_violation_negated_iff`, `art95_release_control_violation_undetermined_iff` |
| 第 96 条第 1 款 · 执法人员不少于两人、出示执法证件并填写执法文书的义务 | 工作人员依法执行职务（`staffExecutingOfficialDuties`）时，不少于两人并出示执法证件、填写执法文书（`atLeastTwoOfficersWithCredentialsAndDocuments`）的义务成立；义务成立而未满足形式要求的，违反成立；义务成立而形式情况未定的，违反未定；不属于依法执行职务的，义务与违反均否定。 | `art96_enforcement_formalities_duty_iff`, `art96_enforcement_formalities_duty_negated_iff`, `art96_enforcement_formalities_duty_undetermined_iff`, `art96_enforcement_formalities_violation_iff`, `art96_enforcement_formalities_violation_negated_iff`, `art96_enforcement_formalities_violation_undetermined_iff` |
| 第 96 条第 2 款 · 执法文书签名及当事人拒绝签名时注明情况的义务 | 执法文书经核对无误（`enforcementDocumentsVerified`）时，由执法人员和当事人签名（`documentsSignedByOfficersAndParty`）或者当事人拒绝签名时执法人员注明情况（`partyRefusedAndOfficersNotedRefusal`）的义务成立；义务成立而既未签名又未注明拒绝签名情况的，违反成立；签名情况未定且未注明拒绝签名情况的，违反未定；文书未经核对无误的，义务与违反均否定。 | `art96_signature_refusal_duty_iff`, `art96_signature_refusal_duty_negated_iff`, `art96_signature_refusal_duty_undetermined_iff`, `art96_signature_refusal_violation_iff`, `art96_signature_refusal_violation_negated_iff`, `art96_signature_refusal_violation_undetermined_iff` |
| 第 97 条第 1 款 · 建立健全内部监督制度的义务 | 县级以上人民政府卫生健康主管部门、疾病预防控制部门（`healthOrDiseaseControlDepartment`）时，依法建立健全内部监督制度（`establishedInternalSupervisionSystem`）的义务成立；义务成立而未建立的，违反成立；义务成立而建立情况未定的，违反未定；不属于该部门的，义务与违反均否定。 | `art97_internal_supervision_duty_iff`, `art97_internal_supervision_duty_negated_iff`, `art97_internal_supervision_duty_undetermined_iff`, `art97_internal_supervision_violation_iff`, `art97_internal_supervision_violation_negated_iff`, `art97_internal_supervision_violation_undetermined_iff` |
| 第 97 条第 2 款 · 上级部门责令纠正或者直接处理的义务 | 上级部门发现下级部门不及时处理职责范围内的事项或者不履行职责（`superiorFoundSubordinateDelayOrOmission`）时，责令纠正或者直接予以处理（`orderedCorrectionOrHandledDirectly`）的义务成立；义务成立而未责令纠正或者直接处理的，违反成立；义务成立而处理情况未定的，违反未定；未发现下级部门问题的，义务与违反均否定。 | `art97_superior_correction_duty_iff`, `art97_superior_correction_duty_negated_iff`, `art97_superior_correction_duty_undetermined_iff`, `art97_superior_correction_violation_iff`, `art97_superior_correction_violation_negated_iff`, `art97_superior_correction_violation_undetermined_iff` |
| 第 98 条第 2 款 · 接到举报的机关及时调查、处理的义务 | 接到违反本法行为的举报（`reportOfViolationReceived`）时，及时调查、处理（`investigatedAndHandledTimely`）的义务成立；义务成立而未及时调查处理的，违反成立；义务成立而调查处理情况未定的，违反未定；未接到举报的，义务与违反均否定。 | `art98_report_handling_duty_iff`, `art98_report_handling_duty_negated_iff`, `art98_report_handling_duty_undetermined_iff`, `art98_report_handling_violation_iff`, `art98_report_handling_violation_negated_iff`, `art98_report_handling_violation_undetermined_iff` |
| 第 98 条第 2 款 · 对查证属实举报给予奖励的义务 | 举报查证属实（`reportVerifiedTrue`）时，按照规定给予举报人奖励（`grantedRewardAsPrescribed`）的义务成立；义务成立而未给予奖励的，违反成立；义务成立而奖励情况未定的，违反未定；举报未查证属实的，义务与违反均否定。 | `art98_reward_duty_iff`, `art98_reward_duty_negated_iff`, `art98_reward_duty_undetermined_iff`, `art98_reward_violation_iff`, `art98_reward_violation_negated_iff`, `art98_reward_violation_undetermined_iff` |
| 第 98 条第 2 款 · 对举报人信息予以保密并保护其合法权益的义务 | 有关机关接到举报（`reportReceivedByAuthority`）时，对举报人信息予以保密（`keptInformantInformationConfidential`）的义务成立；义务成立而未保密的，违反成立；义务成立而保密情况未定的，违反未定；未接到举报的，义务与违反均否定。 | `art98_confidentiality_duty_iff`, `art98_confidentiality_duty_negated_iff`, `art98_confidentiality_duty_undetermined_iff`, `art98_confidentiality_violation_iff`, `art98_confidentiality_violation_negated_iff`, `art98_confidentiality_violation_undetermined_iff` |
| 第 99 条第 1 款 · 发现涉嫌犯罪案件及时移送公安机关的义务 | 发现涉嫌传染病防治相关犯罪（`suspectedCrimeDiscovered`）时，按照有关规定及时将案件移送公安机关（`transferredCaseToPublicSecurityTimely`）的义务成立；义务成立而未及时移送的，违反成立；义务成立而移送情况未定的，违反未定；未发现涉嫌犯罪的，义务与违反均否定。 | `art99_criminal_case_transfer_duty_iff`, `art99_criminal_case_transfer_duty_negated_iff`, `art99_criminal_case_transfer_duty_undetermined_iff`, `art99_criminal_case_transfer_violation_iff`, `art99_criminal_case_transfer_violation_negated_iff`, `art99_criminal_case_transfer_violation_undetermined_iff` |
| 第 99 条第 2 款 · 不需要追究刑事责任但应追究行政责任时及时移送的义务 | 依法不需要追究刑事责任或者免予刑事处罚但应当追究行政责任（`noCriminalLiabilityButAdministrativeResponsibility`）时，公安机关、人民检察院、人民法院及时将案件移送卫生健康、疾病预防控制等部门（`transferredCaseToHealthDeptTimely`）的义务成立；义务成立而未及时移送的，违反成立；义务成立而移送情况未定的，违反未定；不属于该情形的，义务与违反均否定。 | `art99_reverse_transfer_duty_iff`, `art99_reverse_transfer_duty_negated_iff`, `art99_reverse_transfer_duty_undetermined_iff`, `art99_reverse_transfer_violation_iff`, `art99_reverse_transfer_violation_negated_iff`, `art99_reverse_transfer_violation_undetermined_iff` |
| 第 99 条第 3 款 · 对司法机关商请协助及时予以协助的义务 | 公安机关、人民检察院、人民法院商请提供检验检测结论、认定意见或者对涉案物品进行无害化处置等协助（`assistanceRequestedByJudicialOrgan`）时，有关部门及时予以协助（`providedAssistanceTimely`）的义务成立；义务成立而未及时协助的，违反成立；义务成立而协助情况未定的，违反未定；未商请协助的，义务与违反均否定。 | `art99_assistance_duty_iff`, `art99_assistance_duty_negated_iff`, `art99_assistance_duty_undetermined_iff`, `art99_assistance_violation_iff`, `art99_assistance_violation_negated_iff`, `art99_assistance_violation_undetermined_iff` |

仅覆盖第 92 条至第 99 条的监督检查职责、临时控制措施、执法程序、社会监督与案件移送义务；第 92 条第 1 款中研究部署、发布工作报告、报告本级人大常委会并接受监督合并为一个履行要件，第 2 款中约谈后整改与纳入评议考核记录、依法问责分别处理，约谈本身属“可以”由上级裁量的措施，未单独设义务；第 95 条第 2 款市场监督管理部门可以采取的封存、暂停销售措施为裁量性授权，未单列模型；第 96 条当事人拒绝签名时注明情况并入第 2 款义务模型；第 98 条第 1 款自觉接受社会监督的宣示性内容与第 2 款举报人信息保密义务分别处理；第 99 条第 1 款公安机关及时审查处理属公安机关内部程序，未单列。所有事实均由外部提供，模型不推断主观过错。

三态说明：对于义务结构模型，义务触发事实明确否定时义务不成立且违反直接否定；义务触发事实成立而履行要件待核时违反待核；履行要件明确否定时违反成立；履行要件明确成立时违反否定。对于禁止模型，两要件均成立时禁止成立，任一要件否定时禁止否定，其余为待核。

### 示例

- E1：`countyOrAboveGovernment = .established`，`performedReportAndPublishObligations = .negated` ⇒ 第 92 条第 1 款人民政府定期研究部署、发布工作报告并报告人大常委会的义务义务成立、违反成立。
- E2：`localGovernmentSummonedForTalk = .established`，`immediatelyTookRectificationMeasures = .negated` ⇒ 第 92 条第 2 款被约谈地方人民政府立即整改的义务义务成立、违反成立。
- E3：`countyOrAboveDiseaseControlDept = .established`，`performedListedSupervisionDuties = .negated` ⇒ 第 93 条第 1 款疾病预防控制部门履行监督检查职责的义务义务成立、违反成立。
- E4：`inspectionByCompetentDepartment = .established`，`refusedOrObstructedInspection = .established` ⇒ 第 94 条第 1 款被检查单位不得拒绝、阻挠监督检查禁止成立。
- E5：`possibleContaminationRequiringControlFound = .established`，`tookTemporaryControlAndTesting = .negated` ⇒ 第 95 条第 1 款发现可能污染时采取临时控制措施并检验消毒的义务义务成立、违反成立。
- E6：`foodTestedContaminated = .established`，`destroyedContaminatedFood = .negated` ⇒ 第 95 条第 1 款对被污染食品予以销毁的义务义务成立、违反成立。
- E7：`foodNotContaminatedOrDisinfectedUsable = .established`，`releasedControlMeasuresTimely = .negated` ⇒ 第 95 条第 1 款对未污染食品或者消毒后可用物品及时解除控制措施的义务义务成立、违反成立。
- E8：`staffExecutingOfficialDuties = .established`，`atLeastTwoOfficersWithCredentialsAndDocuments = .negated` ⇒ 第 96 条第 1 款执法人员不少于两人、出示执法证件并填写执法文书的义务义务成立、违反成立。
- E9：`enforcementDocumentsVerified = .established`，`documentsSignedByOfficersAndParty = .negated`，`partyRefusedAndOfficersNotedRefusal = .negated` ⇒ 第 96 条第 2 款执法文书签名及当事人拒绝签名时注明情况的义务义务成立、违反成立。
- E10：`healthOrDiseaseControlDepartment = .established`，`establishedInternalSupervisionSystem = .negated` ⇒ 第 97 条第 1 款建立健全内部监督制度的义务义务成立、违反成立。
- E11：`superiorFoundSubordinateDelayOrOmission = .established`，`orderedCorrectionOrHandledDirectly = .negated` ⇒ 第 97 条第 2 款上级部门责令纠正或者直接处理的义务义务成立、违反成立。
- E12：`reportOfViolationReceived = .established`，`investigatedAndHandledTimely = .negated` ⇒ 第 98 条第 2 款接到举报的机关及时调查、处理的义务义务成立、违反成立。
- E13：`reportVerifiedTrue = .established`，`grantedRewardAsPrescribed = .negated` ⇒ 第 98 条第 2 款对查证属实举报给予奖励的义务义务成立、违反成立。
- E14：`reportReceivedByAuthority = .established`，`keptInformantInformationConfidential = .negated` ⇒ 第 98 条第 2 款对举报人信息予以保密并保护其合法权益的义务义务成立、违反成立。
- E15：`suspectedCrimeDiscovered = .established`，`transferredCaseToPublicSecurityTimely = .negated` ⇒ 第 99 条第 1 款发现涉嫌犯罪案件及时移送公安机关的义务义务成立、违反成立。
- E16：`noCriminalLiabilityButAdministrativeResponsibility = .established`，`transferredCaseToHealthDeptTimely = .negated` ⇒ 第 99 条第 2 款不需要追究刑事责任但应追究行政责任时及时移送的义务义务成立、违反成立。
- E17：`assistanceRequestedByJudicialOrgan = .established`，`providedAssistanceTimely = .negated` ⇒ 第 99 条第 3 款对司法机关商请协助及时予以协助的义务义务成立、违反成立。

### 反例

- S1：`countyOrAboveGovernment = .established`，`performedReportAndPublishObligations = .established` ⇒ 第 92 条第 1 款人民政府定期研究部署、发布工作报告并报告人大常委会的义务义务成立、违反否定（已履行）。
- S2：`localGovernmentSummonedForTalk = .established`，`immediatelyTookRectificationMeasures = .established` ⇒ 第 92 条第 2 款被约谈地方人民政府立即整改的义务义务成立、违反否定（已履行）。
- S3：`countyOrAboveDiseaseControlDept = .established`，`performedListedSupervisionDuties = .established` ⇒ 第 93 条第 1 款疾病预防控制部门履行监督检查职责的义务义务成立、违反否定（已履行）。
- S4：`inspectionByCompetentDepartment = .established`，`refusedOrObstructedInspection = .negated` ⇒ 第 94 条第 1 款被检查单位不得拒绝、阻挠监督检查禁止否定。
- S5：`possibleContaminationRequiringControlFound = .established`，`tookTemporaryControlAndTesting = .established` ⇒ 第 95 条第 1 款发现可能污染时采取临时控制措施并检验消毒的义务义务成立、违反否定（已履行）。
- S6：`foodTestedContaminated = .established`，`destroyedContaminatedFood = .established` ⇒ 第 95 条第 1 款对被污染食品予以销毁的义务义务成立、违反否定（已履行）。
- S7：`foodNotContaminatedOrDisinfectedUsable = .established`，`releasedControlMeasuresTimely = .established` ⇒ 第 95 条第 1 款对未污染食品或者消毒后可用物品及时解除控制措施的义务义务成立、违反否定（已履行）。
- S8：`staffExecutingOfficialDuties = .established`，`atLeastTwoOfficersWithCredentialsAndDocuments = .established` ⇒ 第 96 条第 1 款执法人员不少于两人、出示执法证件并填写执法文书的义务义务成立、违反否定（已履行）。
- S9：`enforcementDocumentsVerified = .established`，`documentsSignedByOfficersAndParty = .established`，`partyRefusedAndOfficersNotedRefusal = .negated` ⇒ 第 96 条第 2 款执法文书签名及当事人拒绝签名时注明情况的义务义务成立、违反否定（已履行）。
- S10：`healthOrDiseaseControlDepartment = .established`，`establishedInternalSupervisionSystem = .established` ⇒ 第 97 条第 1 款建立健全内部监督制度的义务义务成立、违反否定（已履行）。
- S11：`superiorFoundSubordinateDelayOrOmission = .established`，`orderedCorrectionOrHandledDirectly = .established` ⇒ 第 97 条第 2 款上级部门责令纠正或者直接处理的义务义务成立、违反否定（已履行）。
- S12：`reportOfViolationReceived = .established`，`investigatedAndHandledTimely = .established` ⇒ 第 98 条第 2 款接到举报的机关及时调查、处理的义务义务成立、违反否定（已履行）。
- S13：`reportVerifiedTrue = .established`，`grantedRewardAsPrescribed = .established` ⇒ 第 98 条第 2 款对查证属实举报给予奖励的义务义务成立、违反否定（已履行）。
- S14：`reportReceivedByAuthority = .established`，`keptInformantInformationConfidential = .established` ⇒ 第 98 条第 2 款对举报人信息予以保密并保护其合法权益的义务义务成立、违反否定（已履行）。
- S15：`suspectedCrimeDiscovered = .established`，`transferredCaseToPublicSecurityTimely = .established` ⇒ 第 99 条第 1 款发现涉嫌犯罪案件及时移送公安机关的义务义务成立、违反否定（已履行）。
- S16：`noCriminalLiabilityButAdministrativeResponsibility = .established`，`transferredCaseToHealthDeptTimely = .established` ⇒ 第 99 条第 2 款不需要追究刑事责任但应追究行政责任时及时移送的义务义务成立、违反否定（已履行）。
- S17：`assistanceRequestedByJudicialOrgan = .established`，`providedAssistanceTimely = .established` ⇒ 第 99 条第 3 款对司法机关商请协助及时予以协助的义务义务成立、违反否定（已履行）。

### 未定示例

- C1：`countyOrAboveGovernment = .established`，`performedReportAndPublishObligations = .undetermined` ⇒ 第 92 条第 1 款人民政府定期研究部署、发布工作报告并报告人大常委会的义务义务成立、违反未定。
- C2：`localGovernmentSummonedForTalk = .established`，`immediatelyTookRectificationMeasures = .undetermined` ⇒ 第 92 条第 2 款被约谈地方人民政府立即整改的义务义务成立、违反未定。
- C3：`countyOrAboveDiseaseControlDept = .established`，`performedListedSupervisionDuties = .undetermined` ⇒ 第 93 条第 1 款疾病预防控制部门履行监督检查职责的义务义务成立、违反未定。
- C4：`inspectionByCompetentDepartment = .established`，`refusedOrObstructedInspection = .undetermined` ⇒ 第 94 条第 1 款被检查单位不得拒绝、阻挠监督检查未定。
- C5：`possibleContaminationRequiringControlFound = .established`，`tookTemporaryControlAndTesting = .undetermined` ⇒ 第 95 条第 1 款发现可能污染时采取临时控制措施并检验消毒的义务义务成立、违反未定。
- C6：`foodTestedContaminated = .established`，`destroyedContaminatedFood = .undetermined` ⇒ 第 95 条第 1 款对被污染食品予以销毁的义务义务成立、违反未定。
- C7：`foodNotContaminatedOrDisinfectedUsable = .established`，`releasedControlMeasuresTimely = .undetermined` ⇒ 第 95 条第 1 款对未污染食品或者消毒后可用物品及时解除控制措施的义务义务成立、违反未定。
- C8：`staffExecutingOfficialDuties = .established`，`atLeastTwoOfficersWithCredentialsAndDocuments = .undetermined` ⇒ 第 96 条第 1 款执法人员不少于两人、出示执法证件并填写执法文书的义务义务成立、违反未定。
- C9：`enforcementDocumentsVerified = .established`，`documentsSignedByOfficersAndParty = .negated`，`partyRefusedAndOfficersNotedRefusal = .undetermined` ⇒ 第 96 条第 2 款执法文书签名及当事人拒绝签名时注明情况的义务义务成立、违反未定。
- C10：`healthOrDiseaseControlDepartment = .established`，`establishedInternalSupervisionSystem = .undetermined` ⇒ 第 97 条第 1 款建立健全内部监督制度的义务义务成立、违反未定。
- C11：`superiorFoundSubordinateDelayOrOmission = .established`，`orderedCorrectionOrHandledDirectly = .undetermined` ⇒ 第 97 条第 2 款上级部门责令纠正或者直接处理的义务义务成立、违反未定。
- C12：`reportOfViolationReceived = .established`，`investigatedAndHandledTimely = .undetermined` ⇒ 第 98 条第 2 款接到举报的机关及时调查、处理的义务义务成立、违反未定。
- C13：`reportVerifiedTrue = .established`，`grantedRewardAsPrescribed = .undetermined` ⇒ 第 98 条第 2 款对查证属实举报给予奖励的义务义务成立、违反未定。
- C14：`reportReceivedByAuthority = .established`，`keptInformantInformationConfidential = .undetermined` ⇒ 第 98 条第 2 款对举报人信息予以保密并保护其合法权益的义务义务成立、违反未定。
- C15：`suspectedCrimeDiscovered = .established`，`transferredCaseToPublicSecurityTimely = .undetermined` ⇒ 第 99 条第 1 款发现涉嫌犯罪案件及时移送公安机关的义务义务成立、违反未定。
- C16：`noCriminalLiabilityButAdministrativeResponsibility = .established`，`transferredCaseToHealthDeptTimely = .undetermined` ⇒ 第 99 条第 2 款不需要追究刑事责任但应追究行政责任时及时移送的义务义务成立、违反未定。
- C17：`assistanceRequestedByJudicialOrgan = .established`，`providedAssistanceTimely = .undetermined` ⇒ 第 99 条第 3 款对司法机关商请协助及时予以协助的义务义务成立、违反未定。
