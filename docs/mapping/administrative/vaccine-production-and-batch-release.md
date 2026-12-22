## 疫苗上市许可持有人在疫苗生产、全过程审核检验、质量管理体系、批签发申请、销毁与偏差处理中负有哪些义务，每批疫苗销售前或者进口时不得违反哪些批签发要求？

本专题覆盖《中华人民共和国疫苗管理法》（2019 年 6 月 29 日通过，2019 年 12 月 1 日起施行；全国库 `cn_04_069`）第 24 条至第 31 条。该章规定疫苗应当按照经核准的生产工艺和质量控制标准生产、检验，生产全过程符合药品生产质量管理规范；上市许可持有人对生产全过程和疫苗质量进行审核、检验，建立完整的生产质量管理体系并持续加强偏差管理；国家实行疫苗批签发制度，每批疫苗销售前或者进口时应当经指定的批签发机构审核、检验，符合要求的发给批签发证明，不符合要求的发给不予批签发通知书；不予批签发的疫苗不得销售并监督销毁；批签发结果及时公布；申请批签发应提供生产、检验记录摘要、样品及原产地证明、免予批签发证明；批签发应当逐批进行资料审核和抽样检验，真实性有疑问时核实；发现重大质量风险及时报告，接到报告的部门立即现场检查、通知不予或暂停批签发并责令整改，持有人立即整改并报告；生产工艺偏差、质量差异、故障事故如实记录并在批签发申请文件中载明，可能影响质量时立即采取措施并报告省级药品监督管理部门。

模块 `CnLaw.Semantics.Administrative.PublicHealth.VaccineProductionAndBatchRelease`，命名空间 `CnLaw.Semantics.Administrative.PublicHealth.VaccineProductionAndBatchRelease`。

疫苗未按照经核准的生产工艺和质量控制标准生产、检验或者生产全过程不符合药品生产质量管理规范；疫苗上市许可持有人未对生产全过程和疫苗质量进行审核、检验；未建立完整的生产质量管理体系或者未持续加强偏差管理、未如实记录生产和检验数据；每批疫苗销售前或者进口时未经指定批签发机构审核、检验；未取得批签发证明即销售或者进口；不予批签发的境内疫苗未由省级药品监督管理部门监督销毁，或者不予批签发的进口疫苗未由口岸所在地药品监督管理部门监督销毁或者依法作其他处理；未及时公布上市疫苗批签发结果；申请批签发未提供批生产及检验记录摘要等资料、同批号样品，进口疫苗未提供原产地证明、批签发证明或者免予批签发证明；批签发机构未逐批进行资料审核和抽样检验；对申请资料或者样品真实性有疑问时不核实；发现重大质量风险不及时报告；接到报告的部门未立即现场检查、未通知不予或者暂停批签发、未责令整改；持有人收到整改责令后未立即整改或者未及时报告整改情况；对生产工艺偏差、质量差异、故障事故未如实记录或者在批签发申请文件中未载明；可能影响疫苗质量时未立即采取措施或者未报告省级药品监督管理部门。

| 条款 | 事实与结论 | 定理 |
|---|---|---|
| 第 24 条第 1 款 · 按经核准的生产工艺和质量控制标准生产检验并符合药品生产质量管理规范的义务 | 从事疫苗生产和检验（`vaccineProductionConducted`）时，按照经核准的生产工艺和质量控制标准进行生产和检验并符合药品生产质量管理规范（`followedApprovedProcessAndGmp`）的义务成立；义务成立而不符合的，违反成立；义务成立而符合情况未定的，违反未定；不从事疫苗生产的，义务与违反均否定。 | `art24_approved_process_duty_iff`, `art24_approved_process_duty_negated_iff`, `art24_approved_process_duty_undetermined_iff`, `art24_approved_process_violation_iff`, `art24_approved_process_violation_negated_iff`, `art24_approved_process_violation_undetermined_iff` |
| 第 24 条第 2 款 · 上市许可持有人对生产全过程和疫苗质量审核、检验的义务 | 疫苗上市许可持有人（`isVaccineMarketingAuthorizationHolder`）时，按照规定对生产全过程和疫苗质量进行审核、检验（`reviewedAndTestedProductionAndQuality`）的义务成立；义务成立而未审核检验的，违反成立；义务成立而审核检验情况未定的，违反未定；不是持有人的，义务与违反均否定。 | `art24_holder_review_duty_iff`, `art24_holder_review_duty_negated_iff`, `art24_holder_review_duty_undetermined_iff`, `art24_holder_review_violation_iff`, `art24_holder_review_violation_negated_iff`, `art24_holder_review_violation_undetermined_iff` |
| 第 25 条第 1 款 · 建立生产质量管理体系、加强偏差管理并如实记录数据的义务 | 疫苗上市许可持有人（`isVaccineMarketingAuthorizationHolder`）时，建立完整的生产质量管理体系、持续加强偏差管理并如实记录生产检验数据（`establishedQualitySystemAndDeviationRecords`）的义务成立；义务成立而未建立的，违反成立；义务成立而建立情况未定的，违反未定；不是持有人的，义务与违反均否定。 | `art25_quality_system_duty_iff`, `art25_quality_system_duty_negated_iff`, `art25_quality_system_duty_undetermined_iff`, `art25_quality_system_violation_iff`, `art25_quality_system_violation_negated_iff`, `art25_quality_system_violation_undetermined_iff` |
| 第 26 条第 2 款 · 每批疫苗销售前或者进口时须经指定批签发机构审核检验 | 每批疫苗销售前或者进口（`batchVaccineSoldOrImported`）且未经指定批签发机构审核、检验并取得批签发证明（`withoutBatchReleaseReviewOrCertificate`）的，禁止成立；未销售或者进口，或者已经批签发机构审核、检验并取得批签发证明的，禁止否定；混合待核的，未定。 | `art26_without_batch_release_iff`, `art26_without_batch_release_negated_iff`, `art26_without_batch_release_undetermined_iff`, `art26_without_batch_release_boundaries`, `art26_without_batch_release_unknown_boundaries` |
| 第 26 条第 3 款 · 不得销售不予批签发的疫苗 | 疫苗被不予批签发（`vaccineDeniedBatchRelease`）且被销售（`soldDeniedVaccine`）的，禁止成立；疫苗未被不予批签发或者未销售的，禁止否定；混合待核的，未定。 | `art26_denied_vaccine_sale_iff`, `art26_denied_vaccine_sale_negated_iff`, `art26_denied_vaccine_sale_undetermined_iff`, `art26_denied_vaccine_sale_boundaries`, `art26_denied_vaccine_sale_unknown_boundaries` |
| 第 26 条第 3 款 · 对不予批签发疫苗监督销毁或者依法处理的义务 | 疫苗被不予批签发（`vaccineDeniedBatchRelease`）时，由省、自治区、直辖市人民政府药品监督管理部门监督销毁或者由口岸所在地药品监督管理部门监督销毁、依法作其他处理（`supervisedDestructionOrLawfulHandling`）的义务成立；义务成立而未监督销毁或者依法处理的，违反成立；义务成立而处理情况未定的，违反未定；疫苗未被不予批签发的，义务与违反均否定。 | `art26_destruction_duty_iff`, `art26_destruction_duty_negated_iff`, `art26_destruction_duty_undetermined_iff`, `art26_destruction_violation_iff`, `art26_destruction_violation_negated_iff`, `art26_destruction_violation_undetermined_iff` |
| 第 26 条第 4 款 · 及时公布上市疫苗批签发结果的义务 | 国务院药品监督管理部门或者批签发机构（`isNmpaOrBatchReleaseAgency`）时，及时公布上市疫苗批签发结果供公众查询（`publishedBatchReleaseResultsTimely`）的义务成立；义务成立而未公布或者未及时公布的，违反成立；义务成立而公布情况未定的，违反未定；不是该主体或者不是批签发机构的，义务与违反均否定。 | `art26_publish_results_duty_iff`, `art26_publish_results_duty_negated_iff`, `art26_publish_results_duty_undetermined_iff`, `art26_publish_results_violation_iff`, `art26_publish_results_violation_negated_iff`, `art26_publish_results_violation_undetermined_iff` |
| 第 27 条第 1 款 · 申请批签发时提供资料、样品及原产地证明等文件的义务 | 申请疫苗批签发（`appliedForVaccineBatchRelease`）时，按规定提供批生产及检验记录摘要等资料、同批号样品以及进口疫苗原产地证明、批签发证明或者免予批签发证明（`providedRequiredMaterialsSamplesAndCertificates`）的义务成立；义务成立而未提供的，违反成立；义务成立而提供情况未定的，违反未定；未申请批签发的，义务与违反均否定。 | `art27_application_materials_duty_iff`, `art27_application_materials_duty_negated_iff`, `art27_application_materials_duty_undetermined_iff`, `art27_application_materials_violation_iff`, `art27_application_materials_violation_negated_iff`, `art27_application_materials_violation_undetermined_iff` |
| 第 29 条第 1 款 · 逐批进行资料审核和抽样检验的义务 | 收到疫苗批签发申请（`batchReleaseApplicationReceived`）时，逐批进行资料审核和抽样检验（`conductedBatchByBatchReviewAndSampling`）的义务成立；义务成立而未逐批审核检验的，违反成立；义务成立而审核检验情况未定的，违反未定；未收到申请的，义务与违反均否定。 | `art29_batch_review_duty_iff`, `art29_batch_review_duty_negated_iff`, `art29_batch_review_duty_undetermined_iff`, `art29_batch_review_violation_iff`, `art29_batch_review_violation_negated_iff`, `art29_batch_review_violation_undetermined_iff` |
| 第 29 条第 2 款 · 对申请资料、样品真实性有疑问时予以核实的义务 | 对疫苗批签发申请资料或者样品的真实性有疑问或者存在其他需要进一步核实的情况（`doubtsOnAuthenticityOrNeedForFurtherVerification`）时，予以核实并在必要时现场抽样检验核实（`verifiedAndConductedOnSiteSamplingWhenNecessary`）的义务成立；义务成立而未核实的，违反成立；义务成立而核实情况未定的，违反未定；不存在疑问或者需要核实情况的，义务与违反均否定。 | `art29_verification_duty_iff`, `art29_verification_duty_negated_iff`, `art29_verification_duty_undetermined_iff`, `art29_verification_violation_iff`, `art29_verification_violation_negated_iff`, `art29_verification_violation_undetermined_iff` |
| 第 30 条第 1 款 · 发现重大质量风险及时报告的义务 | 批签发过程中发现疫苗存在重大质量风险（`majorQualityRiskFoundDuringBatchRelease`）时，及时向国务院药品监督管理部门和省级药品监督管理部门报告（`reportedToNmpaAndProvincialDrugAdminTimely`）的义务成立；义务成立而未及时报告的，违反成立；义务成立而报告情况未定的，违反未定；未发现重大质量风险的，义务与违反均否定。 | `art30_major_risk_report_duty_iff`, `art30_major_risk_report_duty_negated_iff`, `art30_major_risk_report_duty_undetermined_iff`, `art30_major_risk_report_violation_iff`, `art30_major_risk_report_violation_negated_iff`, `art30_major_risk_report_violation_undetermined_iff` |
| 第 30 条第 2 款 · 接到报告后立即现场检查、通知不予或暂停批签发并责令整改的义务 | 接到重大质量风险报告（`majorRiskReportReceivedByCompetentDepartment`）时，立即对持有人现场检查、根据检查结果通知批签发机构不予或者暂停批签发并责令整改（`conductedImmediateInspectionAndNotifiedReleaseSuspensionAndOrderedRectification`）的义务成立；义务成立而未履行的，违反成立；义务成立而履行情况未定的，违反未定；未接到报告的，义务与违反均否定。 | `art30_inspection_suspension_duty_iff`, `art30_inspection_suspension_duty_negated_iff`, `art30_inspection_suspension_duty_undetermined_iff`, `art30_inspection_suspension_violation_iff`, `art30_inspection_suspension_violation_negated_iff`, `art30_inspection_suspension_violation_undetermined_iff` |
| 第 30 条第 2 款 · 被责令整改后立即整改并及时报告的义务 | 疫苗上市许可持有人被责令整改（`orderedToRectifyByCompetentDepartment`）时，立即整改并及时报告整改情况（`rectifiedImmediatelyAndReportedTimely`）的义务成立；义务成立而未整改或者未及时报告的，违反成立；义务成立而整改报告情况未定的，违反未定；未被责令整改的，义务与违反均否定。 | `art30_rectification_duty_iff`, `art30_rectification_duty_negated_iff`, `art30_rectification_duty_undetermined_iff`, `art30_rectification_violation_iff`, `art30_rectification_violation_negated_iff`, `art30_rectification_violation_undetermined_iff` |
| 第 31 条第 1 款 · 对工艺偏差、质量差异、故障事故如实记录并在批签发申请文件中载明的义务 | 发生生产工艺偏差、质量差异、生产过程中的故障或者事故（`deviationDifferenceFaultOrAccidentOccurred`）时，如实记录并在相应批产品申请批签发的文件中载明（`recordedTruthfullyAndStatedInBatchReleaseApplication`）的义务成立；义务成立而未如实记录或者未载明的，违反成立；义务成立而记录载明情况未定的，违反未定；未发生偏差、差异、故障或者事故的，义务与违反均否定。 | `art31_deviation_record_duty_iff`, `art31_deviation_record_duty_negated_iff`, `art31_deviation_record_duty_undetermined_iff`, `art31_deviation_record_violation_iff`, `art31_deviation_record_violation_negated_iff`, `art31_deviation_record_violation_undetermined_iff` |
| 第 31 条第 1 款 · 可能影响疫苗质量时立即采取措施并报告省级药品监督管理部门的义务 | 偏差、差异、故障或者事故可能影响疫苗质量（`deviationMayAffectVaccineQuality`）时，立即采取措施并向省、自治区、直辖市人民政府药品监督管理部门报告（`tookImmediateMeasuresAndReportedToProvincialDrugAdmin`）的义务成立；义务成立而未采取措施或者未报告的，违反成立；义务成立而措施报告情况未定的，违反未定；不可能影响疫苗质量的，义务与违反均否定。 | `art31_quality_impact_duty_iff`, `art31_quality_impact_duty_negated_iff`, `art31_quality_impact_duty_undetermined_iff`, `art31_quality_impact_violation_iff`, `art31_quality_impact_violation_negated_iff`, `art31_quality_impact_violation_undetermined_iff` |

仅覆盖第 24 条至第 31 条疫苗生产与批签发义务和禁止；第 26 条第 1 款“国家实行疫苗批签发制度”为制度宣示，未单设模型；第 26 条第 3 款进口疫苗由口岸所在地药品监督管理部门监督销毁或者依法进行其他处理并入销毁义务的范围说明，未单独建模；第 28 条疫情或者突发事件急需疫苗经批准免予批签发属例外授权，未单设义务模型；第 29 条第 1 款检验项目和频次动态调整属于技术裁量，未单独建模；第 26 条第 2 款批签发机构审核、检验、发证、发不予批签发通知的职责由批签发机构的监督检查职责概括；所有事实均由外部提供。

三态说明：对于义务结构模型，义务触发事实明确否定时义务不成立且违反直接否定；义务触发事实成立而履行要件待核时违反待核；履行要件明确否定时违反成立；履行要件明确成立时违反否定。对于禁止模型，两要件均成立时禁止成立，任一要件否定时禁止否定，其余为待核。

### 示例

- E1：`vaccineProductionConducted = .established`，`followedApprovedProcessAndGmp = .negated` ⇒ 第 24 条第 1 款按经核准的生产工艺和质量控制标准生产检验并符合药品生产质量管理规范的义务义务成立、违反成立。
- E2：`isVaccineMarketingAuthorizationHolder = .established`，`reviewedAndTestedProductionAndQuality = .negated` ⇒ 第 24 条第 2 款上市许可持有人对生产全过程和疫苗质量审核、检验的义务义务成立、违反成立。
- E3：`isVaccineMarketingAuthorizationHolder = .established`，`establishedQualitySystemAndDeviationRecords = .negated` ⇒ 第 25 条第 1 款建立生产质量管理体系、加强偏差管理并如实记录数据的义务义务成立、违反成立。
- E4：`batchVaccineSoldOrImported = .established`，`withoutBatchReleaseReviewOrCertificate = .established` ⇒ 第 26 条第 2 款每批疫苗销售前或者进口时须经指定批签发机构审核检验禁止成立。
- E5：`vaccineDeniedBatchRelease = .established`，`soldDeniedVaccine = .established` ⇒ 第 26 条第 3 款不得销售不予批签发的疫苗禁止成立。
- E6：`vaccineDeniedBatchRelease = .established`，`supervisedDestructionOrLawfulHandling = .negated` ⇒ 第 26 条第 3 款对不予批签发疫苗监督销毁或者依法处理的义务义务成立、违反成立。
- E7：`isNmpaOrBatchReleaseAgency = .established`，`publishedBatchReleaseResultsTimely = .negated` ⇒ 第 26 条第 4 款及时公布上市疫苗批签发结果的义务义务成立、违反成立。
- E8：`appliedForVaccineBatchRelease = .established`，`providedRequiredMaterialsSamplesAndCertificates = .negated` ⇒ 第 27 条第 1 款申请批签发时提供资料、样品及原产地证明等文件的义务义务成立、违反成立。
- E9：`batchReleaseApplicationReceived = .established`，`conductedBatchByBatchReviewAndSampling = .negated` ⇒ 第 29 条第 1 款逐批进行资料审核和抽样检验的义务义务成立、违反成立。
- E10：`doubtsOnAuthenticityOrNeedForFurtherVerification = .established`，`verifiedAndConductedOnSiteSamplingWhenNecessary = .negated` ⇒ 第 29 条第 2 款对申请资料、样品真实性有疑问时予以核实的义务义务成立、违反成立。
- E11：`majorQualityRiskFoundDuringBatchRelease = .established`，`reportedToNmpaAndProvincialDrugAdminTimely = .negated` ⇒ 第 30 条第 1 款发现重大质量风险及时报告的义务义务成立、违反成立。
- E12：`majorRiskReportReceivedByCompetentDepartment = .established`，`conductedImmediateInspectionAndNotifiedReleaseSuspensionAndOrderedRectification = .negated` ⇒ 第 30 条第 2 款接到报告后立即现场检查、通知不予或暂停批签发并责令整改的义务义务成立、违反成立。
- E13：`orderedToRectifyByCompetentDepartment = .established`，`rectifiedImmediatelyAndReportedTimely = .negated` ⇒ 第 30 条第 2 款被责令整改后立即整改并及时报告的义务义务成立、违反成立。
- E14：`deviationDifferenceFaultOrAccidentOccurred = .established`，`recordedTruthfullyAndStatedInBatchReleaseApplication = .negated` ⇒ 第 31 条第 1 款对工艺偏差、质量差异、故障事故如实记录并在批签发申请文件中载明的义务义务成立、违反成立。
- E15：`deviationMayAffectVaccineQuality = .established`，`tookImmediateMeasuresAndReportedToProvincialDrugAdmin = .negated` ⇒ 第 31 条第 1 款可能影响疫苗质量时立即采取措施并报告省级药品监督管理部门的义务义务成立、违反成立。

### 反例

- S1：`vaccineProductionConducted = .established`，`followedApprovedProcessAndGmp = .established` ⇒ 第 24 条第 1 款按经核准的生产工艺和质量控制标准生产检验并符合药品生产质量管理规范的义务义务成立、违反否定（已履行）。
- S2：`isVaccineMarketingAuthorizationHolder = .established`，`reviewedAndTestedProductionAndQuality = .established` ⇒ 第 24 条第 2 款上市许可持有人对生产全过程和疫苗质量审核、检验的义务义务成立、违反否定（已履行）。
- S3：`isVaccineMarketingAuthorizationHolder = .established`，`establishedQualitySystemAndDeviationRecords = .established` ⇒ 第 25 条第 1 款建立生产质量管理体系、加强偏差管理并如实记录数据的义务义务成立、违反否定（已履行）。
- S4：`batchVaccineSoldOrImported = .established`，`withoutBatchReleaseReviewOrCertificate = .negated` ⇒ 第 26 条第 2 款每批疫苗销售前或者进口时须经指定批签发机构审核检验禁止否定。
- S5：`vaccineDeniedBatchRelease = .established`，`soldDeniedVaccine = .negated` ⇒ 第 26 条第 3 款不得销售不予批签发的疫苗禁止否定。
- S6：`vaccineDeniedBatchRelease = .established`，`supervisedDestructionOrLawfulHandling = .established` ⇒ 第 26 条第 3 款对不予批签发疫苗监督销毁或者依法处理的义务义务成立、违反否定（已履行）。
- S7：`isNmpaOrBatchReleaseAgency = .established`，`publishedBatchReleaseResultsTimely = .established` ⇒ 第 26 条第 4 款及时公布上市疫苗批签发结果的义务义务成立、违反否定（已履行）。
- S8：`appliedForVaccineBatchRelease = .established`，`providedRequiredMaterialsSamplesAndCertificates = .established` ⇒ 第 27 条第 1 款申请批签发时提供资料、样品及原产地证明等文件的义务义务成立、违反否定（已履行）。
- S9：`batchReleaseApplicationReceived = .established`，`conductedBatchByBatchReviewAndSampling = .established` ⇒ 第 29 条第 1 款逐批进行资料审核和抽样检验的义务义务成立、违反否定（已履行）。
- S10：`doubtsOnAuthenticityOrNeedForFurtherVerification = .established`，`verifiedAndConductedOnSiteSamplingWhenNecessary = .established` ⇒ 第 29 条第 2 款对申请资料、样品真实性有疑问时予以核实的义务义务成立、违反否定（已履行）。
- S11：`majorQualityRiskFoundDuringBatchRelease = .established`，`reportedToNmpaAndProvincialDrugAdminTimely = .established` ⇒ 第 30 条第 1 款发现重大质量风险及时报告的义务义务成立、违反否定（已履行）。
- S12：`majorRiskReportReceivedByCompetentDepartment = .established`，`conductedImmediateInspectionAndNotifiedReleaseSuspensionAndOrderedRectification = .established` ⇒ 第 30 条第 2 款接到报告后立即现场检查、通知不予或暂停批签发并责令整改的义务义务成立、违反否定（已履行）。
- S13：`orderedToRectifyByCompetentDepartment = .established`，`rectifiedImmediatelyAndReportedTimely = .established` ⇒ 第 30 条第 2 款被责令整改后立即整改并及时报告的义务义务成立、违反否定（已履行）。
- S14：`deviationDifferenceFaultOrAccidentOccurred = .established`，`recordedTruthfullyAndStatedInBatchReleaseApplication = .established` ⇒ 第 31 条第 1 款对工艺偏差、质量差异、故障事故如实记录并在批签发申请文件中载明的义务义务成立、违反否定（已履行）。
- S15：`deviationMayAffectVaccineQuality = .established`，`tookImmediateMeasuresAndReportedToProvincialDrugAdmin = .established` ⇒ 第 31 条第 1 款可能影响疫苗质量时立即采取措施并报告省级药品监督管理部门的义务义务成立、违反否定（已履行）。

### 未定示例

- C1：`vaccineProductionConducted = .established`，`followedApprovedProcessAndGmp = .undetermined` ⇒ 第 24 条第 1 款按经核准的生产工艺和质量控制标准生产检验并符合药品生产质量管理规范的义务义务成立、违反未定。
- C2：`isVaccineMarketingAuthorizationHolder = .established`，`reviewedAndTestedProductionAndQuality = .undetermined` ⇒ 第 24 条第 2 款上市许可持有人对生产全过程和疫苗质量审核、检验的义务义务成立、违反未定。
- C3：`isVaccineMarketingAuthorizationHolder = .established`，`establishedQualitySystemAndDeviationRecords = .undetermined` ⇒ 第 25 条第 1 款建立生产质量管理体系、加强偏差管理并如实记录数据的义务义务成立、违反未定。
- C4：`batchVaccineSoldOrImported = .established`，`withoutBatchReleaseReviewOrCertificate = .undetermined` ⇒ 第 26 条第 2 款每批疫苗销售前或者进口时须经指定批签发机构审核检验未定。
- C5：`vaccineDeniedBatchRelease = .established`，`soldDeniedVaccine = .undetermined` ⇒ 第 26 条第 3 款不得销售不予批签发的疫苗未定。
- C6：`vaccineDeniedBatchRelease = .established`，`supervisedDestructionOrLawfulHandling = .undetermined` ⇒ 第 26 条第 3 款对不予批签发疫苗监督销毁或者依法处理的义务义务成立、违反未定。
- C7：`isNmpaOrBatchReleaseAgency = .established`，`publishedBatchReleaseResultsTimely = .undetermined` ⇒ 第 26 条第 4 款及时公布上市疫苗批签发结果的义务义务成立、违反未定。
- C8：`appliedForVaccineBatchRelease = .established`，`providedRequiredMaterialsSamplesAndCertificates = .undetermined` ⇒ 第 27 条第 1 款申请批签发时提供资料、样品及原产地证明等文件的义务义务成立、违反未定。
- C9：`batchReleaseApplicationReceived = .established`，`conductedBatchByBatchReviewAndSampling = .undetermined` ⇒ 第 29 条第 1 款逐批进行资料审核和抽样检验的义务义务成立、违反未定。
- C10：`doubtsOnAuthenticityOrNeedForFurtherVerification = .established`，`verifiedAndConductedOnSiteSamplingWhenNecessary = .undetermined` ⇒ 第 29 条第 2 款对申请资料、样品真实性有疑问时予以核实的义务义务成立、违反未定。
- C11：`majorQualityRiskFoundDuringBatchRelease = .established`，`reportedToNmpaAndProvincialDrugAdminTimely = .undetermined` ⇒ 第 30 条第 1 款发现重大质量风险及时报告的义务义务成立、违反未定。
- C12：`majorRiskReportReceivedByCompetentDepartment = .established`，`conductedImmediateInspectionAndNotifiedReleaseSuspensionAndOrderedRectification = .undetermined` ⇒ 第 30 条第 2 款接到报告后立即现场检查、通知不予或暂停批签发并责令整改的义务义务成立、违反未定。
- C13：`orderedToRectifyByCompetentDepartment = .established`，`rectifiedImmediatelyAndReportedTimely = .undetermined` ⇒ 第 30 条第 2 款被责令整改后立即整改并及时报告的义务义务成立、违反未定。
- C14：`deviationDifferenceFaultOrAccidentOccurred = .established`，`recordedTruthfullyAndStatedInBatchReleaseApplication = .undetermined` ⇒ 第 31 条第 1 款对工艺偏差、质量差异、故障事故如实记录并在批签发申请文件中载明的义务义务成立、违反未定。
- C15：`deviationMayAffectVaccineQuality = .established`，`tookImmediateMeasuresAndReportedToProvincialDrugAdmin = .undetermined` ⇒ 第 31 条第 1 款可能影响疫苗质量时立即采取措施并报告省级药品监督管理部门的义务义务成立、违反未定。
