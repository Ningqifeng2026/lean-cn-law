## 发生经济业务事项未根据实际发生的经济业务事项进行会计核算、以虚假的经济业务事项或者资料进行会计核算、伪造变造会计资料或者提供虚假财务会计报告、办理经济业务事项未填制或者取得原始凭证并及时送交会计机构、涂改原始凭证或者金额错误在原始凭证上更正、会计账簿登记未以经过审核的会计凭证为依据、私设会计账簿登记核算、未定期核对会计账簿记录、财务会计报告未签名并盖章、会计资料未建立档案妥善保管、发现账实不符未及时处理或者未立即报告、收到检举未及时处理或者移送或者泄露检举人信息、监督检查人员泄密、拒绝隐匿谎报监督检查，何时违反《会计法》？

[《中华人民共和国会计法》](https://flk.npc.gov.cn/)（cn_05_004）于 2024-06-28 修正，2024-07-01 起施行。本专题审查第 9 条第 1 款各单位必须根据实际发生的经济业务事项进行会计核算、第 9 条第 2 款任何单位不得以虚假的经济业务事项或者资料进行会计核算、第 13 条第 3 款任何单位和个人不得伪造、变造会计凭证、会计账簿及其他会计资料，不得提供虚假的财务会计报告、第 14 条第 2 款办理第 10 条所列经济业务事项必须填制或者取得原始凭证并及时送交会计机构、第 14 条第 4 款原始凭证记载的各项内容均不得涂改且原始凭证金额有错误的应当由出具单位重开而不得在原始凭证上更正、第 15 条第 1 款会计账簿登记必须以经过审核的会计凭证为依据、第 16 条不得违反规定私设会计账簿登记核算、第 17 条各单位应当定期将会计账簿记录与实物、款项及有关资料相互核对、第 21 条第 1 款财务会计报告应当由单位负责人和主管会计工作的负责人、会计机构负责人（会计主管人员）签名并盖章、第 23 条各单位对会计凭证、会计账簿、财务会计报告和其他会计资料应当建立档案并妥善保管、第 27 条会计机构、会计人员发现会计账簿记录与实物、款项及有关资料不相符的应当及时处理或者立即向单位负责人报告、第 28 条第 1 款与第 2 款收到检举的部门应当及时处理或者移送有权处理的部门、第 28 条第 3 款收到检举的部门、负责处理的部门应当为检举人保密且不得将检举人姓名和检举材料转给被检举单位和被检举人个人、第 32 条依法实施监督检查的部门及其工作人员对在监督检查中知悉的国家秘密、工作秘密、商业秘密、个人隐私、个人信息负有保密义务，以及第 33 条各单位不得拒绝、隐匿、谎报监督检查。

模块 `CnLaw.Semantics.Economic.MarketDuties.RecordsAndSupervision`，命名空间 `CnLaw.Semantics.Economic.MarketDuties.RecordsAndSupervision`。

某单位发生销售业务但未根据实际发生的经济业务事项进行会计核算，并以虚假资料进行会计核算；某单位伪造会计凭证并提供虚假财务会计报告；某单位办理款项收付事项未取得原始凭证及时送交会计机构，并涂改原始凭证内容；某单位登记会计账簿未以经过审核的会计凭证为依据，且在依法设置的会计账簿之外私设账簿核算；某单位未定期将会计账簿记录与实物、款项相互核对；某单位编制的财务会计报告未经单位负责人等签名并盖章；某单位对会计凭证未建立档案妥善保管；某会计人员发现账实不符未及时处理也未立即向单位负责人报告；某部门收到检举后未及时处理也未移送，并将检举人姓名转给被检举人；某监督检查人员将监督检查中知悉的商业秘密泄露；某单位拒绝并对监督检查谎报情况。各项义务与禁止的构成需要逐条核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 9 条第 1 款 | 发生经济业务事项（`economicTransactionOccurred`）时，根据实际发生的经济业务事项进行会计核算（`accountedBasedOnActualTransaction`）的义务成立；义务成立而未根据实际发生的经济业务事项进行会计核算的，违反成立；义务成立而核算情况未定的，未定；未发生经济业务事项的不设义务。 | `art09_accounting_basis_duty_iff`, `art09_accounting_basis_duty_negated_iff`, `art09_accounting_basis_duty_undetermined_iff`, `art09_accounting_basis_violation_iff`, `art09_accounting_basis_violation_negated_iff`, `art09_accounting_basis_violation_undetermined_iff` |
| 第 9 条第 2 款 | 以虚假的经济业务事项（`falseTransaction`）或者虚假资料（`falseMaterials`）进行会计核算的，禁止成立；均不成立的，禁止否定；混合待核的，未定。 | `art09_false_accounting_iff`, `art09_false_accounting_negated_iff`, `art09_false_accounting_undetermined_iff`, `art09_false_accounting_boundaries`, `art09_false_accounting_unknown_boundaries` |
| 第 13 条第 3 款 | 伪造会计资料（`forgedAccountingMaterials`）、变造会计资料（`alteredAccountingMaterials`）或者提供虚假财务会计报告（`providedFalseFinancialReport`）之一的，禁止成立；均不成立的，禁止否定；混合待核的，未定。 | `art13_forgery_iff`, `art13_forgery_negated_iff`, `art13_forgery_undetermined_iff`, `art13_forgery_boundaries`, `art13_forgery_unknown_boundaries` |
| 第 14 条第 2 款 | 办理第 10 条所列经济业务事项（`handledMattersListedInArt10`）时，填制或者取得原始凭证并及时送交会计机构（`obtainedVoucherAndTimelySubmitted`）的义务成立；义务成立而未履行的，违反成立；义务成立而履行情况未定的，未定；未办理第 10 条所列事项的不设义务。 | `art14_original_voucher_duty_iff`, `art14_original_voucher_duty_negated_iff`, `art14_original_voucher_duty_undetermined_iff`, `art14_original_voucher_violation_iff`, `art14_original_voucher_violation_negated_iff`, `art14_original_voucher_violation_undetermined_iff` |
| 第 14 条第 4 款 | 涂改原始凭证记载的各项内容（`alteredRecordedContent`）或者在原始凭证金额有错误时在原始凭证上更正（`correctedAmountOnOriginalVoucher`）的，禁止成立；均不成立的，禁止否定；混合待核的，未定。 | `art14_voucher_alteration_iff`, `art14_voucher_alteration_negated_iff`, `art14_voucher_alteration_undetermined_iff`, `art14_voucher_alteration_boundaries`, `art14_voucher_alteration_unknown_boundaries` |
| 第 15 条第 1 款 | 登记会计账簿（`enteredBookRegistration`）时，以经过审核的会计凭证为依据（`basedOnVerifiedVouchers`）的义务成立；义务成立而未以经过审核的会计凭证为依据的，违反成立；义务成立而依据情况未定的，未定；未登记会计账簿的不设义务。 | `art15_book_basis_duty_iff`, `art15_book_basis_duty_negated_iff`, `art15_book_basis_duty_undetermined_iff`, `art15_book_basis_violation_iff`, `art15_book_basis_violation_negated_iff`, `art15_book_basis_violation_undetermined_iff` |
| 第 16 条 | 违反规定私设会计账簿（`maintainedPrivateBooks`）或者在依法设置的会计账簿之外私设会计账簿登记、核算（`registeredOutsideStatutoryBooks`）的，禁止成立；均不成立的，禁止否定；混合待核的，未定。 | `art16_private_books_iff`, `art16_private_books_negated_iff`, `art16_private_books_undetermined_iff`, `art16_private_books_boundaries`, `art16_private_books_unknown_boundaries` |
| 第 17 条 | 存在会计账簿记录（`accountingRecordsExist`）时，定期将会计账簿记录与实物、款项及有关资料相互核对（`reconciledPeriodically`）的义务成立；义务成立而未定期核对的，违反成立；义务成立而核对情况未定的，未定；不存在会计账簿记录的不设义务。 | `art17_reconciliation_duty_iff`, `art17_reconciliation_duty_negated_iff`, `art17_reconciliation_duty_undetermined_iff`, `art17_reconciliation_violation_iff`, `art17_reconciliation_violation_negated_iff`, `art17_reconciliation_violation_undetermined_iff` |
| 第 21 条第 1 款 | 编制财务会计报告（`financialReportPrepared`）时，由单位负责人和主管会计工作的负责人、会计机构负责人（会计主管人员）签名并盖章（`signedAndSealedByResponsiblePersons`）的义务成立；义务成立而未签名并盖章的，违反成立；义务成立而签章情况未定的，未定；未编制财务会计报告的不设义务。 | `art21_report_signature_duty_iff`, `art21_report_signature_duty_negated_iff`, `art21_report_signature_duty_undetermined_iff`, `art21_report_signature_violation_iff`, `art21_report_signature_violation_negated_iff`, `art21_report_signature_violation_undetermined_iff` |
| 第 23 条 | 形成会计凭证、会计账簿、财务会计报告和其他会计资料（`accountingDocumentsCreated`）时，建立档案并妥善保管（`archivedAndProperlyKept`）的义务成立；义务成立而未建立档案并妥善保管的，违反成立；义务成立而档案情况未定的，未定；未形成会计资料的不设义务。 | `art23_archive_duty_iff`, `art23_archive_duty_negated_iff`, `art23_archive_duty_undetermined_iff`, `art23_archive_violation_iff`, `art23_archive_violation_negated_iff`, `art23_archive_violation_undetermined_iff` |
| 第 27 条 | 发现会计账簿记录与实物、款项及有关资料不相符（`discrepancyFound`）时，及时处理或者立即向单位负责人报告（`timelyHandledOrReportedToHead`）的义务成立；义务成立而未及时处理或者未立即报告的，违反成立；义务成立而处理或者报告情况未定的，未定；未发现账实不符的不设义务。 | `art27_discrepancy_duty_iff`, `art27_discrepancy_duty_negated_iff`, `art27_discrepancy_duty_undetermined_iff`, `art27_discrepancy_violation_iff`, `art27_discrepancy_violation_negated_iff`, `art27_discrepancy_violation_undetermined_iff` |
| 第 28 条第 1 款、第 2 款 | 收到检举（`whistleblowerReportReceived`）时，依法按照职责分工及时处理或者及时移送有权处理的部门（`handledOrTransferredTimely`）的义务成立；义务成立而未及时处理或者未及时移送的，违反成立；义务成立而处理情况未定的，未定；未收到检举的不设义务。 | `art28_whistleblower_handling_duty_iff`, `art28_whistleblower_handling_duty_negated_iff`, `art28_whistleblower_handling_duty_undetermined_iff`, `art28_whistleblower_handling_violation_iff`, `art28_whistleblower_handling_violation_negated_iff`, `art28_whistleblower_handling_violation_undetermined_iff` |
| 第 28 条第 3 款 | 将检举人姓名（`transferredInformantName`）或者检举材料（`transferredReportMaterials`）转给被检举单位和被检举人个人的，禁止成立；均不成立的，禁止否定；混合待核的，未定。 | `art28_whistleblower_confidentiality_iff`, `art28_whistleblower_confidentiality_negated_iff`, `art28_whistleblower_confidentiality_undetermined_iff`, `art28_whistleblower_confidentiality_boundaries`, `art28_whistleblower_confidentiality_unknown_boundaries` |
| 第 32 条 | 在监督检查中知悉国家秘密、工作秘密、商业秘密、个人隐私、个人信息（`learnedSecretsInSupervision`）且泄露或者不当使用该等秘密、隐私、信息（`disclosedOrMisusedSecrets`）的，违反保密义务成立；未在监督检查中知悉或者未泄露、未不当使用的，违反否定；混合待核的，未定。 | `art32_inspector_confidentiality_iff`, `art32_inspector_confidentiality_negated_iff`, `art32_inspector_confidentiality_undetermined_iff`, `art32_inspector_confidentiality_boundaries`, `art32_inspector_confidentiality_unknown_boundaries` |
| 第 33 条 | 拒绝监督检查（`refusedSupervision`）、隐匿会计资料以及有关情况（`concealedMaterials`）或者谎报情况（`madeFalseReport`）之一的，禁止成立；均不成立的，禁止否定；混合待核的，未定。 | `art33_inspection_cooperation_iff`, `art33_inspection_cooperation_negated_iff`, `art33_inspection_cooperation_undetermined_iff`, `art33_inspection_cooperation_boundaries`, `art33_inspection_cooperation_unknown_boundaries` |

第 10 条经济业务事项的范围、第 13 条第 1 款与第 2 款会计资料应当符合国家统一的会计制度的规定、第 14 条第 3 款原始凭证审核、第 14 条第 5 款记账凭证编制、第 15 条第 2 款与第 3 款会计账簿连续编号与更正盖章、第 21 条第 2 款单位负责人保证财务会计报告真实完整与设置总会计师的单位还须由总会计师签名并盖章、第 23 条会计档案保管期限与销毁及安全保护具体办法、第 28 条其他保密要求、第 29 条至第 31 条会计监督、第 35 条至第 49 条法律责任，不在本专题模型范围。是否属于规定情形、是否及时或者立即、是否知悉或者泄露、是否属于虚假等均由适用者作为外部事实认定。

各项结论区分成立、不成立和待核。例如发生经济业务事项成立而是否根据实际发生的经济业务事项进行会计核算待核时，第 9 条第 1 款违反待核，但未根据实际发生的经济业务事项进行会计核算明确否定的违反成立；伪造会计资料待核而变造明确否定的，第 13 条第 3 款禁止待核，但提供虚假财务会计报告明确成立的禁止成立；监督检查中虽然知悉商业秘密但其是否泄露待核的，第 32 条违反待核，明确泄露的违反成立，未在监督检查中知悉的违反否定。

### 示例

- E1：`economicTransactionOccurred = .established`，`accountedBasedOnActualTransaction = .negated` ⇒ 第 9 条第 1 款违反成立。
- E2：`falseTransaction = .negated`，`falseMaterials = .established` ⇒ 第 9 条第 2 款禁止成立。
- E3：`forgedAccountingMaterials = .established`，`alteredAccountingMaterials = .negated`，`providedFalseFinancialReport = .negated` ⇒ 第 13 条第 3 款禁止成立。
- E4：`handledMattersListedInArt10 = .established`，`obtainedVoucherAndTimelySubmitted = .negated` ⇒ 第 14 条第 2 款违反成立。
- E5：`alteredRecordedContent = .negated`，`correctedAmountOnOriginalVoucher = .established` ⇒ 第 14 条第 4 款禁止成立。
- E6：`enteredBookRegistration = .established`，`basedOnVerifiedVouchers = .negated` ⇒ 第 15 条第 1 款违反成立。
- E7：`maintainedPrivateBooks = .established`，`registeredOutsideStatutoryBooks = .negated` ⇒ 第 16 条禁止成立。
- E8：`discrepancyFound = .established`，`timelyHandledOrReportedToHead = .negated` ⇒ 第 27 条违反成立。
- E9：`learnedSecretsInSupervision = .established`，`disclosedOrMisusedSecrets = .established` ⇒ 第 32 条违反成立。
- E10：`refusedSupervision = .negated`，`concealedMaterials = .negated`，`madeFalseReport = .established` ⇒ 第 33 条禁止成立。

### 反例

- S1：`economicTransactionOccurred = .negated`，其余任取 ⇒ 第 9 条第 1 款义务与违反均否定（未发生经济业务事项）。
- S2：`falseTransaction = .negated`，`falseMaterials = .negated` ⇒ 第 9 条第 2 款禁止否定。
- S3：`forgedAccountingMaterials = .negated`，`alteredAccountingMaterials = .negated`，`providedFalseFinancialReport = .negated` ⇒ 第 13 条第 3 款禁止否定。
- S4：`enteredBookRegistration = .established`，`basedOnVerifiedVouchers = .established` ⇒ 第 15 条第 1 款违反否定。
- S5：`financialReportPrepared = .established`，`signedAndSealedByResponsiblePersons = .established` ⇒ 第 21 条第 1 款违反否定。
- S6：`accountingDocumentsCreated = .established`，`archivedAndProperlyKept = .established` ⇒ 第 23 条违反否定。
- S7：`learnedSecretsInSupervision = .negated`，其余任取 ⇒ 第 32 条违反否定（未在监督检查中知悉）。
- S8：`refusedSupervision = .negated`，`concealedMaterials = .negated`，`madeFalseReport = .negated` ⇒ 第 33 条禁止否定。

三态说明：事实取成立、否定、待核三值。对于义务结构模型，义务触发事实明确否定时义务不成立且违反直接否定；义务触发事实成立而履行要件待核时违反待核；义务触发事实成立且履行要件明确否定时违反成立；对于禁止模型，任一禁止行为明确成立即禁止成立，全部禁止行为明确否定时禁止否定，其余情形待核；对于第 32 条保密义务这类合取型违反，需同时具备知悉与泄露或者不当使用两项要件才成立，任一要件明确否定即不成立，其余待核。
