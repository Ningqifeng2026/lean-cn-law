## 疫苗上市许可持有人在疫苗生产、检验、生产质量管理体系与偏差管理、生产工艺偏差和质量差异记录以及可能影响疫苗质量时的处置中负有哪些义务？

本专题覆盖《中华人民共和国疫苗管理法》（2019 年 6 月 29 日通过，2019 年 12 月 1 日起施行；全国库 `cn_04_069`）第 24 条、第 25 条和第 31 条。该部分规定疫苗应当按照经核准的生产工艺和质量控制标准进行生产和检验，生产全过程应当符合药品生产质量管理规范；疫苗上市许可持有人应当按照规定对疫苗生产全过程和疫苗质量进行审核、检验；应当建立完整的生产质量管理体系，持续加强偏差管理，采用信息化手段如实记录生产、检验过程中形成的所有数据，确保生产全过程持续符合法定要求；对生产工艺偏差、质量差异、生产过程中的故障和事故以及采取的措施，应当如实记录并在相应批产品申请批签发的文件中载明，可能影响疫苗质量的，应当立即采取措施并向省、自治区、直辖市人民政府药品监督管理部门报告。

模块 `CnLaw.Semantics.Administrative.VaccineAdministration.VaccineProductionQualityAndDeviationControl`，命名空间 `CnLaw.Semantics.Administrative.VaccineAdministration.VaccineProductionQualityAndDeviationControl`。

疫苗未按照经核准的生产工艺和质量控制标准生产、检验或者生产全过程不符合药品生产质量管理规范；疫苗上市许可持有人未按规定对生产全过程和疫苗质量进行审核、检验；未建立完整的生产质量管理体系、未持续加强偏差管理或者未采用信息化手段如实记录生产、检验数据；对生产工艺偏差、质量差异、故障和事故以及采取的措施未如实记录或者在批签发申请文件中未载明；可能影响疫苗质量时未立即采取措施或者未向省级药品监督管理部门报告。

| 条款 | 事实与结论 | 定理 |
|---|---|---|
| 第 24 条第 1 款 · 按经核准的生产工艺和质量控制标准生产检验并符合药品生产质量管理规范的义务 | 从事疫苗生产和检验（`vaccineProductionConducted`）时，按照经核准的生产工艺和质量控制标准进行生产和检验并符合药品生产质量管理规范（`followedApprovedProcessAndGmp`）的义务成立；义务成立而不符合的，违反成立；义务成立而符合情况未定的，违反未定；不从事疫苗生产的，义务与违反均否定。 | `art24_approved_process_duty_iff`, `art24_approved_process_duty_negated_iff`, `art24_approved_process_duty_undetermined_iff`, `art24_approved_process_violation_iff`, `art24_approved_process_violation_negated_iff`, `art24_approved_process_violation_undetermined_iff` |
| 第 24 条第 2 款 · 上市许可持有人对生产全过程和疫苗质量审核、检验的义务 | 疫苗上市许可持有人（`isVaccineMarketingAuthorizationHolder`）时，按照规定对生产全过程和疫苗质量进行审核、检验（`reviewedAndTestedProductionAndQuality`）的义务成立；义务成立而未审核检验的，违反成立；义务成立而审核检验情况未定的，违反未定；不是持有人的，义务与违反均否定。 | `art24_holder_review_duty_iff`, `art24_holder_review_duty_negated_iff`, `art24_holder_review_duty_undetermined_iff`, `art24_holder_review_violation_iff`, `art24_holder_review_violation_negated_iff`, `art24_holder_review_violation_undetermined_iff` |
| 第 25 条第 1 款 · 建立生产质量管理体系、加强偏差管理并如实记录数据的义务 | 疫苗上市许可持有人（`isVaccineMarketingAuthorizationHolder`）时，建立完整的生产质量管理体系、持续加强偏差管理并如实记录生产检验数据（`establishedQualitySystemAndDeviationRecords`）的义务成立；义务成立而未建立的，违反成立；义务成立而建立情况未定的，违反未定；不是持有人的，义务与违反均否定。 | `art25_quality_system_duty_iff`, `art25_quality_system_duty_negated_iff`, `art25_quality_system_duty_undetermined_iff`, `art25_quality_system_violation_iff`, `art25_quality_system_violation_negated_iff`, `art25_quality_system_violation_undetermined_iff` |
| 第 31 条第 1 款 · 对工艺偏差、质量差异、故障事故如实记录并在批签发申请文件中载明的义务 | 发生生产工艺偏差、质量差异、生产过程中的故障或者事故（`deviationDifferenceFaultOrAccidentOccurred`）时，如实记录并在相应批产品申请批签发的文件中载明（`recordedTruthfullyAndStatedInBatchReleaseApplication`）的义务成立；义务成立而未如实记录或者未载明的，违反成立；义务成立而记录载明情况未定的，违反未定；未发生偏差、差异、故障或者事故的，义务与违反均否定。 | `art31_deviation_record_duty_iff`, `art31_deviation_record_duty_negated_iff`, `art31_deviation_record_duty_undetermined_iff`, `art31_deviation_record_violation_iff`, `art31_deviation_record_violation_negated_iff`, `art31_deviation_record_violation_undetermined_iff` |
| 第 31 条第 1 款 · 可能影响疫苗质量时立即采取措施并报告省级药品监督管理部门的义务 | 偏差、差异、故障或者事故可能影响疫苗质量（`deviationMayAffectVaccineQuality`）时，立即采取措施并向省、自治区、直辖市人民政府药品监督管理部门报告（`tookImmediateMeasuresAndReportedToProvincialDrugAdmin`）的义务成立；义务成立而未采取措施或者未报告的，违反成立；义务成立而措施报告情况未定的，违反未定；不可能影响疫苗质量的，义务与违反均否定。 | `art31_quality_impact_duty_iff`, `art31_quality_impact_duty_negated_iff`, `art31_quality_impact_duty_undetermined_iff`, `art31_quality_impact_violation_iff`, `art31_quality_impact_violation_negated_iff`, `art31_quality_impact_violation_undetermined_iff` |

仅覆盖第 24 条、第 25 条和第 31 条疫苗生产、检验与质量管理义务；第 26 条至第 30 条的批签发制度及相关义务由其他专题另行覆盖，不在本模块范围内；所有事实均由外部提供。

三态说明：对于义务结构模型，义务触发事实明确否定时义务不成立且违反直接否定；义务触发事实成立而履行要件待核时违反待核；履行要件明确否定时违反成立；履行要件明确成立时违反否定。对于禁止模型，两要件均成立时禁止成立，任一要件否定时禁止否定，其余为待核。

### 示例

- E1：`vaccineProductionConducted = .established`，`followedApprovedProcessAndGmp = .negated` ⇒ 第 24 条第 1 款按经核准的生产工艺和质量控制标准生产检验并符合药品生产质量管理规范的义务义务成立、违反成立。
- E2：`isVaccineMarketingAuthorizationHolder = .established`，`reviewedAndTestedProductionAndQuality = .negated` ⇒ 第 24 条第 2 款上市许可持有人对生产全过程和疫苗质量审核、检验的义务义务成立、违反成立。
- E3：`isVaccineMarketingAuthorizationHolder = .established`，`establishedQualitySystemAndDeviationRecords = .negated` ⇒ 第 25 条第 1 款建立生产质量管理体系、加强偏差管理并如实记录数据的义务义务成立、违反成立。
- E4：`deviationDifferenceFaultOrAccidentOccurred = .established`，`recordedTruthfullyAndStatedInBatchReleaseApplication = .negated` ⇒ 第 31 条第 1 款对工艺偏差、质量差异、故障事故如实记录并在批签发申请文件中载明的义务义务成立、违反成立。
- E5：`deviationMayAffectVaccineQuality = .established`，`tookImmediateMeasuresAndReportedToProvincialDrugAdmin = .negated` ⇒ 第 31 条第 1 款可能影响疫苗质量时立即采取措施并报告省级药品监督管理部门的义务义务成立、违反成立。

### 反例

- S1：`vaccineProductionConducted = .established`，`followedApprovedProcessAndGmp = .established` ⇒ 第 24 条第 1 款按经核准的生产工艺和质量控制标准生产检验并符合药品生产质量管理规范的义务义务成立、违反否定（已履行）。
- S2：`isVaccineMarketingAuthorizationHolder = .established`，`reviewedAndTestedProductionAndQuality = .established` ⇒ 第 24 条第 2 款上市许可持有人对生产全过程和疫苗质量审核、检验的义务义务成立、违反否定（已履行）。
- S3：`isVaccineMarketingAuthorizationHolder = .established`，`establishedQualitySystemAndDeviationRecords = .established` ⇒ 第 25 条第 1 款建立生产质量管理体系、加强偏差管理并如实记录数据的义务义务成立、违反否定（已履行）。
- S4：`deviationDifferenceFaultOrAccidentOccurred = .established`，`recordedTruthfullyAndStatedInBatchReleaseApplication = .established` ⇒ 第 31 条第 1 款对工艺偏差、质量差异、故障事故如实记录并在批签发申请文件中载明的义务义务成立、违反否定（已履行）。
- S5：`deviationMayAffectVaccineQuality = .established`，`tookImmediateMeasuresAndReportedToProvincialDrugAdmin = .established` ⇒ 第 31 条第 1 款可能影响疫苗质量时立即采取措施并报告省级药品监督管理部门的义务义务成立、违反否定（已履行）。

### 未定示例

- C1：`vaccineProductionConducted = .established`，`followedApprovedProcessAndGmp = .undetermined` ⇒ 第 24 条第 1 款按经核准的生产工艺和质量控制标准生产检验并符合药品生产质量管理规范的义务义务成立、违反未定。
- C2：`isVaccineMarketingAuthorizationHolder = .established`，`reviewedAndTestedProductionAndQuality = .undetermined` ⇒ 第 24 条第 2 款上市许可持有人对生产全过程和疫苗质量审核、检验的义务义务成立、违反未定。
- C3：`isVaccineMarketingAuthorizationHolder = .established`，`establishedQualitySystemAndDeviationRecords = .undetermined` ⇒ 第 25 条第 1 款建立生产质量管理体系、加强偏差管理并如实记录数据的义务义务成立、违反未定。
- C4：`deviationDifferenceFaultOrAccidentOccurred = .established`，`recordedTruthfullyAndStatedInBatchReleaseApplication = .undetermined` ⇒ 第 31 条第 1 款对工艺偏差、质量差异、故障事故如实记录并在批签发申请文件中载明的义务义务成立、违反未定。
- C5：`deviationMayAffectVaccineQuality = .established`，`tookImmediateMeasuresAndReportedToProvincialDrugAdmin = .undetermined` ⇒ 第 31 条第 1 款可能影响疫苗质量时立即采取措施并报告省级药品监督管理部门的义务义务成立、违反未定。
