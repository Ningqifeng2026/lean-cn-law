## 与委托人有利害关系未回避、泄露执行业务中知悉的商业秘密、遇委托人示意作不实或者不当证明等情形未拒绝出具报告、未按照执业准则规则确定的工作程序出具报告、出具报告时对委托人财务会计处理与国家规定相抵触等情形不予指明、买卖被审计单位股票债券或者索取额外酬金等禁止行为、同时在两个以上会计师事务所执业或者广告宣传招揽业务、审批机关超三十日未决定批准、国务院财政部门超三十日未通知重新审查、会计师事务所实施第二十二条所列行为，何时违反《注册会计师法》？

[《中华人民共和国注册会计师法》](https://flk.npc.gov.cn/)（cn_05_017）于 2014-08-31 修正，2014-08-31 起施行。本专题审查第 18 条注册会计师与委托人有利害关系的应当回避，第 19 条注册会计师对在执行业务中知悉的商业秘密负有保密义务，第 20 条注册会计师执行审计业务遇有委托人示意其作不实或者不当证明、委托人故意不提供有关会计资料和文件、因委托人有其他不合理要求致使报告不能对财务会计的重要事项作出正确表述情形之一应当拒绝出具有关报告，第 21 条第 1 款注册会计师执行审计业务必须按照执业准则、规则确定的工作程序出具报告，第 21 条第 2 款注册会计师执行审计业务出具报告时不得有明知委托人财务会计处理与国家有关规定相抵触而不予指明、明知财务会计处理会直接损害报告使用人或者其他利害关系人的利益而予以隐瞒或者作不实的报告、明知财务会计处理会导致报告使用人或者其他利害关系人产生重大误解而不予指明、明知会计报表的重要事项有其他不实内容而不予指明等行为，第 22 条注册会计师不得买卖被审计单位股票债券或者购买被审计单位或者个人其他财产、不得索取收受委托合同约定以外的酬金或者其他财物或者利用执行业务之便谋取其他不正当利益、不得接受委托催收债款、不得允许他人以本人名义执行业务、不得同时在两个或者两个以上的会计师事务所执行业务、不得对其能力进行广告宣传以招揽业务，第 26 条审批机关应当自收到申请文件之日起三十日内决定批准或者不批准以及国务院财政部门发现批准不当的应当自收到备案报告之日起三十日内通知原审批机关重新审查，以及第 32 条会计师事务所不得有本法第 22 条第（一）项至第（四）项、第（六）项、第（七）项所列行为。

模块 `CnLaw.Semantics.Economic.MarketDuties.CpaPracticeAndReporting`，命名空间 `CnLaw.Semantics.Economic.MarketDuties.CpaPracticeAndReporting`。

某注册会计师与委托人有利害关系但未回避；某注册会计师泄露在执行业务中知悉的商业秘密；某注册会计师遇委托人故意不提供有关会计资料和文件仍出具报告；某注册会计师未按照执业准则确定的工作程序出具报告；某注册会计师明知委托人财务会计处理与国家有关规定相抵触而不予指明；某注册会计师接受委托催收债款；某注册会计师同时在两家会计师事务所执行业务；某审批机关收到设立会计师事务所的申请文件后第三十一天才决定批准或者不批准；某国务院财政部门收到备案报告并发现批准不当后第三十一天才通知原审批机关重新审查；某会计师事务所允许本所注册会计师索取委托合同约定以外的酬金。各项义务、禁止与期限的构成需要逐条核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 18 条 | 注册会计师与委托人有利害关系（`interestedPartyRelationship`）时，回避（`recused`）义务成立；义务成立而未回避的，违反成立；义务成立而回避情况未定的，未定；不存在利害关系的不设义务。 | `art18_recusal_duty_iff`, `art18_recusal_duty_negated_iff`, `art18_recusal_duty_undetermined_iff`, `art18_recusal_violation_iff`, `art18_recusal_violation_negated_iff`, `art18_recusal_violation_undetermined_iff` |
| 第 19 条 | 在执行业务中知悉商业秘密（`learnedTradeSecretsInPractice`）且泄露该商业秘密（`disclosedTradeSecrets`）的，违反保密义务成立；未在执行业务中知悉或者未泄露的，违反否定；混合待核的，未定。 | `art19_confidentiality_iff`, `art19_confidentiality_negated_iff`, `art19_confidentiality_undetermined_iff`, `art19_confidentiality_boundaries`, `art19_confidentiality_unknown_boundaries` |
| 第 20 条 | 执行审计业务出具报告（`reportIssued`）且遇有委托人示意其作不实或者不当证明（`clientIndicatedFalseOrImproper`）、委托人故意不提供有关会计资料和文件（`clientDeliberatelyWithheld`）或者因委托人有其他不合理要求致使报告不能对财务会计的重要事项作出正确表述（`otherUnreasonableDemands`）之一而未拒绝出具的，违反应当拒绝出具报告的禁止成立；未出具报告或者不存在所列情形之一的，违反否定；混合待核的，未定。 | `art20_refuse_report_iff`, `art20_refuse_report_negated_iff`, `art20_refuse_report_undetermined_iff`, `art20_refuse_report_boundaries`, `art20_refuse_report_unknown_boundaries` |
| 第 21 条第 1 款 | 执行审计业务出具报告（`reportIssued`）而未按照执业准则、规则确定的工作程序出具报告（`followedRequiredProcedures` 否定）的，违反成立；按工作程序出具报告的，违反否定；混合待核的，未定。 | `art21_report_procedure_iff`, `art21_report_procedure_negated_iff`, `art21_report_procedure_undetermined_iff`, `art21_report_procedure_boundaries`, `art21_report_procedure_unknown_boundaries` |
| 第 21 条第 2 款 | 出具报告时明知委托人财务会计处理与国家有关规定相抵触而不予指明（`failedToIndicateConflict`）、明知财务会计处理会直接损害报告使用人或者其他利害关系人利益而予以隐瞒或者作不实报告（`concealedKnownHarm`）、明知财务会计处理会导致报告使用人或者其他利害关系人产生重大误解而不予指明（`failedToIndicateMisunderstanding`）或者明知会计报表的重要事项有其他不实内容而不予指明（`failedToIndicateOtherUntruth`）之一的，禁止成立；均不成立的，禁止否定；混合待核的，未定。 | `art21_omission_iff`, `art21_omission_negated_iff`, `art21_omission_undetermined_iff`, `art21_omission_boundaries`, `art21_omission_unknown_boundaries` |
| 第 22 条第（一）项至第（四）项 | 买卖被审计单位的股票、债券或者购买被审计单位或者个人所拥有的其他财产（`tradedClientSecurities`）、索取收受委托合同约定以外的酬金或者其他财物或者利用执行业务之便谋取其他不正当利益（`solicitedExtraRemuneration`）、接受委托催收债款（`acceptedDebtCollection`）或者允许他人以本人名义执行业务（`lentOwnName`）之一的，禁止成立；均不成立的，禁止否定；混合待核的，未定。 | `art22_prohibited_conduct_iff`, `art22_prohibited_conduct_negated_iff`, `art22_prohibited_conduct_undetermined_iff`, `art22_prohibited_conduct_boundaries`, `art22_prohibited_conduct_unknown_boundaries` |
| 第 22 条第（五）项、第（六）项 | 同时在两个或者两个以上的会计师事务所执行业务（`practicedAtMultipleFirms`）或者对其能力进行广告宣传以招揽业务（`advertisedAbilityToSolicit`）的，禁止成立；两者均不成立的，禁止否定；混合待核的，未定。 | `art22_practice_restrictions_iff`, `art22_practice_restrictions_negated_iff`, `art22_practice_restrictions_undetermined_iff`, `art22_practice_restrictions_boundaries`, `art22_practice_restrictions_unknown_boundaries` |
| 第 26 条第 1 款 | 审批机关收到设立会计师事务所的申请文件（`applicationDocumentsReceived`）后，自收到申请文件之日起的日数（`daysToApprovalDecision`）超过三十日仍未决定批准或者不批准的，违反三十日内作出决定的期限义务成立；三十日以内作出决定的不成立；日数未核定（none）且已收到申请文件的，未定；未收到申请文件的不成立。 | `art26_approval_spec_none`, `art26_approval_spec_some`, `art26_approval_spec_some_true`, `art26_approval_spec_some_false`, `art26_approval_iff`, `art26_approval_negated_iff`, `art26_approval_undetermined_iff`, `art26_approval_boundaries`, `art26_approval_unknown_boundaries` |
| 第 26 条第 2 款 | 国务院财政部门收到备案报告并发现批准不当（`improperApprovalFoundAndReportReceived`）后，自收到备案报告之日起的日数（`daysToReexaminationNotice`）超过三十日仍未通知原审批机关重新审查的，违反三十日内通知重新审查的期限义务成立；三十日以内通知的不成立；日数未核定（none）且已收到备案报告并发现批准不当的，未定；未收到备案报告或者未发现批准不当的不成立。 | `art26_filing_review_spec_none`, `art26_filing_review_spec_some`, `art26_filing_review_spec_some_true`, `art26_filing_review_spec_some_false`, `art26_filing_review_iff`, `art26_filing_review_negated_iff`, `art26_filing_review_undetermined_iff`, `art26_filing_review_boundaries`, `art26_filing_review_unknown_boundaries` |
| 第 32 条 | 会计师事务所实施本法第 22 条第（一）项至第（四）项、第（六）项、第（七）项所列行为（`firmCommittedListedActs`）或者允许本所注册会计师实施该等行为（`firmPermittedListedActs`）的，禁止成立；两者均不成立的，禁止否定；混合待核的，未定。 | `art32_firm_prohibited_iff`, `art32_firm_prohibited_negated_iff`, `art32_firm_prohibited_undetermined_iff`, `art32_firm_prohibited_boundaries`, `art32_firm_prohibited_unknown_boundaries` |

第 14 条至第 17 条注册会计师考试与注册、第 23 条至第 25 条会计师事务所设立与申请文件、第 27 条分支机构审批、第 28 条至第 31 条注册会计师协会、第 33 条至第 42 条法律责任，以及第 21 条第 3 款按照执业准则、规则应当知道的适用前款规定、第 22 条第（七）项违反法律行政法规的其他行为，不在本专题模型范围。是否存在利害关系、是否在执行业务中知悉商业秘密、是否属于所列禁止行为、申请文件是否齐备等均由适用者作为外部事实认定。

各项结论区分成立、不成立和待核。例如与委托人有利害关系成立而未回避待核时，第 18 条违反待核，确认未回避的违反成立；在执行业务中知悉商业秘密成立而是否泄露待核时，第 19 条违反待核，确认泄露的违反成立；执行审计业务出具报告成立而未按照执业准则确定的工作程序出具报告待核时，第 21 条第 1 款违反待核，确认未按程序的违反成立；已收到设立申请文件而决定所需日数未核定时，第 26 条第 1 款违反待核，日数明确为三十一日的违反成立，明确为三十日的不成立。

### 示例

- E1：`interestedPartyRelationship = .established`，`recused = .negated` ⇒ 第 18 条违反成立。
- E2：`learnedTradeSecretsInPractice = .established`，`disclosedTradeSecrets = .established` ⇒ 第 19 条违反成立。
- E3：`reportIssued = .established`，`clientDeliberatelyWithheld = .established`，其余两项 `= .negated` ⇒ 第 20 条违反成立。
- E4：`reportIssued = .established`，`followedRequiredProcedures = .negated` ⇒ 第 21 条第 1 款违反成立。
- E5：`failedToIndicateConflict = .negated`，`concealedKnownHarm = .negated`，`failedToIndicateMisunderstanding = .negated`，`failedToIndicateOtherUntruth = .established` ⇒ 第 21 条第 2 款禁止成立。
- E6：`tradedClientSecurities = .negated`，`solicitedExtraRemuneration = .negated`，`acceptedDebtCollection = .established`，`lentOwnName = .negated` ⇒ 第 22 条第（一）项至第（四）项禁止成立。
- E7：`practicedAtMultipleFirms = .established`，`advertisedAbilityToSolicit = .negated` ⇒ 第 22 条第（五）项、第（六）项禁止成立。
- E8：`applicationDocumentsReceived = .established`，`daysToApprovalDecision = some 31` ⇒ 第 26 条第 1 款违反成立。
- E9：`improperApprovalFoundAndReportReceived = .established`，`daysToReexaminationNotice = some 31` ⇒ 第 26 条第 2 款违反成立。
- E10：`firmCommittedListedActs = .negated`，`firmPermittedListedActs = .established` ⇒ 第 32 条禁止成立。

### 反例

- S1：`interestedPartyRelationship = .negated`，其余任取 ⇒ 第 18 条义务与违反均否定（不存在利害关系）。
- S2：`learnedTradeSecretsInPractice = .negated`，其余任取 ⇒ 第 19 条违反否定（未在执行业务中知悉商业秘密）。
- S3：`reportIssued = .negated`，其余任取 ⇒ 第 20 条违反否定（未出具报告）。
- S4：`reportIssued = .established`，`followedRequiredProcedures = .established` ⇒ 第 21 条第 1 款违反否定。
- S5：`failedToIndicateConflict = .negated`，`concealedKnownHarm = .negated`，`failedToIndicateMisunderstanding = .negated`，`failedToIndicateOtherUntruth = .negated` ⇒ 第 21 条第 2 款禁止否定。
- S6：`applicationDocumentsReceived = .established`，`daysToApprovalDecision = some 30` ⇒ 第 26 条第 1 款违反否定（三十日内作出决定）。
- S7：`improperApprovalFoundAndReportReceived = .established`，`daysToReexaminationNotice = some 30` ⇒ 第 26 条第 2 款违反否定（三十日内通知）。
- S8：`firmCommittedListedActs = .negated`，`firmPermittedListedActs = .negated` ⇒ 第 32 条禁止否定。

三态说明：事实取成立、否定、待核三值。对于义务结构模型，义务触发事实明确否定时义务不成立且违反直接否定，义务触发事实成立而履行要件待核时违反待核，履行要件明确否定时违反成立；对于多项择一禁止行为，任一行为明确成立即禁止成立，全部明确否定时禁止否定，其余情形待核；对于第 19 条保密义务这类合取型违反，需同时具备知悉与泄露两项要件才成立，任一要件明确否定即不成立，其余待核；对于期限义务，收到申请文件或者备案报告并发现批准不当成立而日数未核定（none）时违反待核，日数明确超过三十日的违反成立，明确在三十日以内的违反否定，未收到申请文件或者未发现批准不当的违反否定。
