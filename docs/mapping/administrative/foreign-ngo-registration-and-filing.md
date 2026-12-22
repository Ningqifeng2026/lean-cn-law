## 代表机构变更登记超三十日未申请、临时活动未在开展十五日前备案、临时活动期限超过一年未重新备案、年度活动计划同意后超十日未备案、取得或者使用规定以外资金或者进行募捐、未按登记业务范围活动地域或者协议约定使用资金、代表机构未执行中国统一的会计制度或者财务会计报告未经中国境内会计师事务所审计、未按外汇管理规定办理外汇收支、在中国境内发展会员、未以经备案的名称开展临时活动、临时活动结束后超三十日未书面报送、接受未登记未备案境外非政府组织委托资助或者代理其活动，何时违反《境外非政府组织境内活动管理法》？

[《中华人民共和国境外非政府组织境内活动管理法》](https://flk.npc.gov.cn/)（cn_06_025）于 2017-11-04 修正，2017-11-05 起施行。本专题审查第 14 条代表机构需要变更登记事项应当自业务主管单位同意之日起三十日内向登记管理机关申请变更登记，第 17 条第 1 款中方合作单位应当在开展临时活动十五日前向其所在地的登记管理机关备案、第 17 条第 3 款临时活动期限不超过一年确实需要延长期限的应当重新备案，第 19 条业务主管单位同意后十日内报登记管理机关备案，第 21 条第 2 款不得取得或者使用第 1 款规定以外的资金、第 3 款不得在中国境内进行募捐，第 23 条应当按照代表机构登记的业务范围、活动地域或者与中方合作单位协议的约定使用资金，第 24 条代表机构应当执行中国统一的会计制度且财务会计报告应当经中国境内会计师事务所审计，第 25 条应当按照中国有关外汇管理的规定办理外汇收支，第 28 条不得在中国境内发展会员（国务院另有规定的除外），第 30 条第 1 款应当以经备案的名称开展临时活动、第 2 款应当于临时活动结束后三十日内将活动情况、资金使用情况等书面报送登记管理机关，以及第 32 条中国境内任何单位和个人不得接受未登记代表机构、开展临时活动未经备案的境外非政府组织的委托、资助，代理或者变相代理境外非政府组织在中国境内开展活动。

模块 `CnLaw.Semantics.Administrative.ForeignNgo.RegistrationAndFiling`，命名空间 `CnLaw.Semantics.Administrative.ForeignNgo.RegistrationAndFiling`。

某代表机构在业务主管单位同意变更登记事项后第三十一天才向登记管理机关申请变更登记；某境外非政府组织拟开展临时活动但仅提前十天备案；某临时活动期限超过一年而未重新备案；某代表机构的年度活动计划获业务主管单位同意后第十一天才报登记管理机关备案；某境外非政府组织取得规定范围以外的资金并在境内进行募捐；某境外非政府组织超出代表机构登记的业务范围使用资金；某代表机构未执行中国统一的会计制度且其财务会计报告未经中国境内会计师事务所审计；某境外非政府组织未按外汇管理规定办理外汇收支；某代表机构在中国境内发展会员且不属于国务院另有规定；某境外非政府组织开展临时活动未以经备案的名称开展；某临时活动结束后第三十一天才书面报送活动情况和资金使用情况；某境内单位接受临时活动未经备案的境外非政府组织的资助并代理其开展活动。各项期限义务与禁止的构成需要逐条核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 14 条 | 代表机构需要变更登记事项并已获业务主管单位同意（`changeNeededAndSupervisorConsented`）后，自同意之日起的日数（`daysToChangeApplication`）超过三十日仍未申请变更登记的，违反成立；三十日以内申请的不成立；日数未核定（none）且需要变更并已获同意的，未定；不需要变更或者未获同意的不成立。 | `art14_change_registration_spec_none`, `art14_change_registration_spec_some`, `art14_change_registration_spec_some_true`, `art14_change_registration_spec_some_false`, `art14_change_registration_iff`, `art14_change_registration_negated_iff`, `art14_change_registration_undetermined_iff`, `art14_change_registration_boundaries`, `art14_change_registration_unknown_boundaries` |
| 第 17 条第 1 款 | 拟开展临时活动（`temporaryActivityPlanned`）的，备案之日距活动开展之日的日数（`daysBeforeActivity`）不足十五日的，违反十五日前备案义务成立；十五日以前备案的不成立；提前日数未核定（none）且拟开展临时活动的，未定；未拟开展临时活动的不成立。 | `art17_temporary_filing_spec_none`, `art17_temporary_filing_spec_some`, `art17_temporary_filing_spec_some_true`, `art17_temporary_filing_spec_some_false`, `art17_temporary_filing_iff`, `art17_temporary_filing_negated_iff`, `art17_temporary_filing_undetermined_iff`, `art17_temporary_filing_boundaries`, `art17_temporary_filing_unknown_boundaries` |
| 第 17 条第 3 款 | 临时活动期限超过一年（`durationExceedsOneYear`）且确实需要延长期限而重新备案（`refiledForExtension` 否定）的，违反成立；期限一年以内的否定；期限超过一年而重新备案待核的未定；期限超过一年但已重新备案的否定。 | `art17_extension_iff`, `art17_extension_negated_iff`, `art17_extension_undetermined_iff`, `art17_extension_boundaries`, `art17_extension_unknown_boundaries` |
| 第 19 条 | 年度活动计划已获业务主管单位同意（`annualPlanAgreedBySupervisor`）后，自同意之日起的日数（`daysToPlanFiling`）超过十日仍未报登记管理机关备案的，违反成立；十日以内备案的不成立；日数未核定（none）且已获同意的，未定；未获同意的，不成立。 | `art19_plan_filing_spec_none`, `art19_plan_filing_spec_some`, `art19_plan_filing_spec_some_true`, `art19_plan_filing_spec_some_false`, `art19_plan_filing_iff`, `art19_plan_filing_negated_iff`, `art19_plan_filing_undetermined_iff`, `art19_plan_filing_boundaries`, `art19_plan_filing_unknown_boundaries` |
| 第 21 条第 2 款、第 3 款 | 取得或者使用第 21 条第 1 款规定以外的资金（`obtainedOrUsedFundsOutsideListedSources`）或者在中国境内进行募捐（`conductedDomesticFundraising`）的，禁止成立；两者均不成立的，禁止否定；混合待核的，未定。 | `art21_funds_fundraising_iff`, `art21_funds_fundraising_negated_iff`, `art21_funds_fundraising_undetermined_iff`, `art21_funds_fundraising_boundaries`, `art21_funds_fundraising_unknown_boundaries` |
| 第 23 条 | 使用在境内活动资金（`fundsUsedInChina`）时，按照代表机构登记的业务范围、活动地域或者与中方合作单位协议的约定使用资金（`usedWithinRegisteredScopeOrAgreement`）的义务成立；义务成立而未按照上述范围、地域或者约定使用的，违反成立；义务成立而使用情况未定的，未定；未使用资金的不设义务。 | `art23_fund_use_scope_duty_iff`, `art23_fund_use_scope_duty_negated_iff`, `art23_fund_use_scope_duty_undetermined_iff`, `art23_fund_use_scope_violation_iff`, `art23_fund_use_scope_violation_negated_iff`, `art23_fund_use_scope_violation_undetermined_iff` |
| 第 24 条（会计制度） | 代表机构设立并开展活动（`representativeOfficeEstablished`）时，执行中国统一的会计制度（`appliedUnifiedAccountingSystem`）的义务成立；义务成立而未执行的，违反成立；义务成立而执行情况未定的，未定；未设立代表机构的不设义务。 | `art24_accounting_system_duty_iff`, `art24_accounting_system_duty_negated_iff`, `art24_accounting_system_duty_undetermined_iff`, `art24_accounting_system_violation_iff`, `art24_accounting_system_violation_negated_iff`, `art24_accounting_system_violation_undetermined_iff` |
| 第 24 条（审计） | 代表机构编制财务会计报告（`financialReportPrepared`）时，经中国境内会计师事务所审计（`auditedByDomesticAccountingFirm`）的义务成立；义务成立而未经审计的，违反成立；义务成立而审计情况未定的，未定；未编制财务会计报告的不设义务。 | `art24_audit_duty_iff`, `art24_audit_duty_negated_iff`, `art24_audit_duty_undetermined_iff`, `art24_audit_violation_iff`, `art24_audit_violation_negated_iff`, `art24_audit_violation_undetermined_iff` |
| 第 25 条 | 在中国境内办理外汇收支（`conductedForeignExchangeReceiptsAndPayments`）时，按照中国有关外汇管理的规定办理（`followedForeignExchangeRules`）的义务成立；义务成立而未按照规定的，违反成立；义务成立而办理情况未定的，未定；未办理外汇收支的不设义务。 | `art25_foreign_exchange_duty_iff`, `art25_foreign_exchange_duty_negated_iff`, `art25_foreign_exchange_duty_undetermined_iff`, `art25_foreign_exchange_violation_iff`, `art25_foreign_exchange_violation_negated_iff`, `art25_foreign_exchange_violation_undetermined_iff` |
| 第 28 条 | 在中国境内发展会员（`developedMembersInChina`）且不属于国务院另有规定（`stateCouncilException` 否定）的，禁止成立；未发展会员或者属于国务院另有规定的，禁止否定；混合待核的，未定。 | `art28_no_membership_iff`, `art28_no_membership_negated_iff`, `art28_no_membership_undetermined_iff`, `art28_no_membership_boundaries`, `art28_no_membership_unknown_boundaries` |
| 第 30 条第 1 款 | 开展临时活动（`conductedTemporaryActivity`）时，以经备案的名称开展活动（`usedFiledName`）的义务成立；义务成立而未以经备案的名称开展活动的，违反成立；义务成立而名称使用情况未定的，未定；未开展临时活动的不设义务。 | `art30_use_filed_name_duty_iff`, `art30_use_filed_name_duty_negated_iff`, `art30_use_filed_name_duty_undetermined_iff`, `art30_use_filed_name_violation_iff`, `art30_use_filed_name_violation_negated_iff`, `art30_use_filed_name_violation_undetermined_iff` |
| 第 30 条第 2 款 | 临时活动结束（`temporaryActivityEnded`）后，自活动结束之日起的日数（`daysToWrittenReport`）超过三十日仍未书面报送活动情况、资金使用情况等的，违反成立；三十日以内报送的不成立；日数未核定（none）且活动已结束的，未定；未开展或者未结束临时活动的不成立。 | `art30_activity_report_spec_none`, `art30_activity_report_spec_some`, `art30_activity_report_spec_some_true`, `art30_activity_report_spec_some_false`, `art30_activity_report_iff`, `art30_activity_report_negated_iff`, `art30_activity_report_undetermined_iff`, `art30_activity_report_boundaries`, `art30_activity_report_unknown_boundaries` |
| 第 32 条 | 接受未登记代表机构、开展临时活动未经备案的境外非政府组织的委托、资助（`acceptedEntrustmentOrFunding`）或者代理、变相代理境外非政府组织在中国境内开展活动（`actedAsAgentOrDisguisedAgent`）的，禁止成立；两者均不成立的，禁止否定；混合待核的，未定。 | `art32_unlawful_representation_iff`, `art32_unlawful_representation_negated_iff`, `art32_unlawful_representation_undetermined_iff`, `art32_unlawful_representation_boundaries`, `art32_unlawful_representation_unknown_boundaries` |

第 5 条至第 9 条管理机关登记与指导、第 10 条至第 13 条代表机构设立条件与登记、第 15 条注销登记、第 16 条名称与活动范围、第 17 条第 1 款备案材料与第 2 款紧急情况备案时间例外、第 18 条年度检查、第 20 条临时活动备案材料变更、第 22 条资助资金管理、第 26 条至第 27 条促进措施、第 29 条首席代表与代表任职、第 31 条（已有 Findings 覆盖）、第 33 条至第 54 条法律责任，不在本专题模型范围。是否属于规定范围、是否及时、是否知情等均由适用者作为外部事实认定。

各项结论区分成立、不成立和待核。例如代表机构需要变更登记事项并已获同意成立而申请变更登记的日数未核定时，第 14 条违反待核，日数明确为三十一日的违反成立，明确为三十日的不成立；拟开展临时活动成立而提前备案日数未核定时，第 17 条第 1 款违反待核，日数明确为十四日的违反成立，明确为十五日的不成立；年度计划已获同意成立而备案日数明确为十一日的，第 19 条违反成立，明确为十日的不成立；临时活动结束成立而书面报送日数明确为三十一日的，第 30 条第 2 款违反成立，明确为三十日的不成立。

### 示例

- E1：`changeNeededAndSupervisorConsented = .established`，`daysToChangeApplication = some 31` ⇒ 第 14 条违反成立。
- E2：`temporaryActivityPlanned = .established`，`daysBeforeActivity = some 14` ⇒ 第 17 条第 1 款违反成立。
- E3：`durationExceedsOneYear = .established`，`refiledForExtension = .negated` ⇒ 第 17 条第 3 款违反成立。
- E4：`annualPlanAgreedBySupervisor = .established`，`daysToPlanFiling = some 11` ⇒ 第 19 条违反成立。
- E5：`obtainedOrUsedFundsOutsideListedSources = .negated`，`conductedDomesticFundraising = .established` ⇒ 第 21 条第 2 款、第 3 款禁止成立。
- E6：`fundsUsedInChina = .established`，`usedWithinRegisteredScopeOrAgreement = .negated` ⇒ 第 23 条违反成立。
- E7：`representativeOfficeEstablished = .established`，`appliedUnifiedAccountingSystem = .negated` ⇒ 第 24 条会计制度违反成立。
- E8：`financialReportPrepared = .established`，`auditedByDomesticAccountingFirm = .negated` ⇒ 第 24 条审计违反成立。
- E9：`developedMembersInChina = .established`，`stateCouncilException = .negated` ⇒ 第 28 条禁止成立。
- E10：`temporaryActivityEnded = .established`，`daysToWrittenReport = some 31` ⇒ 第 30 条第 2 款违反成立。
- E11：`acceptedEntrustmentOrFunding = .negated`，`actedAsAgentOrDisguisedAgent = .established` ⇒ 第 32 条禁止成立。

### 反例

- S1：`changeNeededAndSupervisorConsented = .established`，`daysToChangeApplication = some 30` ⇒ 第 14 条违反否定（三十日内申请）。
- S2：`temporaryActivityPlanned = .established`，`daysBeforeActivity = some 15` ⇒ 第 17 条第 1 款违反否定（十五日以前备案）。
- S3：`durationExceedsOneYear = .negated`，其余任取 ⇒ 第 17 条第 3 款违反否定（期限一年以内）。
- S4：`annualPlanAgreedBySupervisor = .established`，`daysToPlanFiling = some 10` ⇒ 第 19 条违反否定（十日内备案）。
- S5：`obtainedOrUsedFundsOutsideListedSources = .negated`，`conductedDomesticFundraising = .negated` ⇒ 第 21 条第 2 款、第 3 款禁止否定。
- S6：`developedMembersInChina = .established`，`stateCouncilException = .established` ⇒ 第 28 条禁止否定（国务院另有规定）。
- S7：`representativeOfficeEstablished = .negated`，其余任取 ⇒ 第 24 条会计制度义务与违反均否定（未设立代表机构）。
- S8：`temporaryActivityEnded = .established`，`daysToWrittenReport = some 30` ⇒ 第 30 条第 2 款违反否定（三十日内书面报送）。
- S9：`acceptedEntrustmentOrFunding = .negated`，`actedAsAgentOrDisguisedAgent = .negated` ⇒ 第 32 条禁止否定。

三态说明：事实取成立、否定、待核三值。对于义务结构模型，义务触发事实明确否定时义务不成立且违反直接否定；义务触发事实成立而履行要件待核时违反待核；履行要件明确否定时违反成立。对于期限义务，触发事实成立而日数未核定（none）时违反待核，日数明确超过或者不足法定期限的违反成立，明确在期限以内的违反否定，未触发的不成立；第 17 条第 1 款的期限方向为提前日数不足十五日构成违反，故日数明确为十四日的违反成立、十五日的违反否定。对于多项择一禁止，任一明确成立即禁止成立，全部明确否定时禁止否定，其余情形待核。
