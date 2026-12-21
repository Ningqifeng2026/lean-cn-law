---

## 行政许可法中的审查决定、期限与送达：准予与不予许可决定、证件颁发、公开、全国效力及法定期限

[《中华人民共和国行政许可法》](https://flk.npc.gov.cn/)（2003-08-27 通过，2019-04-23 修正施行，`cn_04_043`；官方来源：国家法律法规数据库，核对日期 2026-12-18）。固定镜像 `lexifina/china-law@8cfb75cf/法律/行政许可法` 所载条文与本专题引文一致。本专题涵盖第37条（审查后依法定期限和程序作出决定）、第38条第1款（符合条件、标准的应当作出准予许可的书面决定）、第38条第2款（不予许可书面决定的说明理由与权利告知）、第39条第1款（颁发加盖印章的行政许可证件）、第40条（准予行政许可决定的公开）、第41条（法律、行政法规设定且无地域限制的许可在全国范围内有效）、第42条第1款（一般决定期限二十日、三十日）、第42条第2款（统一办理、联合办理、集中办理期限四十五日、六十日）、第43条（下级行政机关二十日内审查完毕）、第44条（作出准予决定后十日内颁发、送达许可证件）与第45条（不计入期限的所需时间的书面告知）。第29条至第31条申请与格式文本、第32条受理、第33条电子政务、第34条至第36条审查方式与陈述申辩、第39条第2款检验检测检疫标签、第46条至第48条听证、第49条至第51条变更与延续、第52条至第68条特别程序、监督检查与收费、第69条至第81条撤销、注销与法律责任不在本专题范围；第32条、第69条、第82条等已有专题登记，本专题不重复。

模块与命名空间均为 `CnLaw.Semantics.Administrative.Licensing.DecisionAndTimeLimits`，覆盖记录见 [administrative-license-decision-and-time-limits.json](../../../data/semantic_coverage/administrative-license-decision-and-time-limits.json)。

| 条款 | 前提、结论与边界 | 定理 |
| --- | --- | --- |
| 37 | 审查完毕且不属于可以当场作出行政许可决定的情形（`reviewCompletedNonOnTheSpot`）时，在法定期限内按照规定程序作出行政许可决定（`decisionMadeWithinTimeAndProcedure`）的义务成立；义务成立而未在法定期限内或者未按照规定程序作出决定的违反成立；义务成立而决定情况未定时未定。 | `art37_duty_iff`, `art37_duty_negated_iff`, `art37_duty_undetermined_iff`, `art37_violation_iff`, `art37_violation_negated_iff`, `art37_violation_undetermined_iff`, `art37_boundaries`, `art37_unknown_boundaries` |
| 38（第1款） | 申请人的申请符合法定条件、标准（`applicationMeetsConditionsStandards`）时，依法作出准予行政许可书面决定（`writtenApprovalDecisionMade`）的义务成立；义务成立而未作出书面准予决定的违反成立；义务成立而决定情况未定时未定。 | `art38_approval_duty_iff`, `art38_approval_duty_negated_iff`, `art38_approval_duty_undetermined_iff`, `art38_approval_violation_iff`, `art38_approval_violation_negated_iff`, `art38_approval_violation_undetermined_iff`, `art38_approval_boundaries`, `art38_approval_unknown_boundaries` |
| 38（第2款） | 依法作出不予行政许可的书面决定（`writtenRejectionDecisionMade`）时，说明理由并告知申请人享有依法申请行政复议或者提起行政诉讼权利（`reasonAndRightsInformed`）的义务成立；义务成立而未说明理由或者未告知权利的违反成立；义务成立而说明、告知情况未定时未定。 | `art38_rejection_duty_iff`, `art38_rejection_duty_negated_iff`, `art38_rejection_duty_undetermined_iff`, `art38_rejection_violation_iff`, `art38_rejection_violation_negated_iff`, `art38_rejection_violation_undetermined_iff`, `art38_rejection_boundaries`, `art38_rejection_unknown_boundaries` |
| 39（第1款） | 作出准予行政许可的决定且需要颁发行政许可证件（`approvalDecisionRequiresCertificate`）时，向申请人颁发加盖本行政机关印章的行政许可证件（`certificateIssuedWithSeal`）的义务成立；义务成立而未颁发的违反成立；义务成立而颁发情况未定时未定。 | `art39_certificate_duty_iff`, `art39_certificate_duty_negated_iff`, `art39_certificate_duty_undetermined_iff`, `art39_certificate_violation_iff`, `art39_certificate_violation_negated_iff`, `art39_certificate_violation_undetermined_iff`, `art39_certificate_boundaries`, `art39_certificate_unknown_boundaries` |
| 40 | 行政机关作出准予行政许可决定（`approvalDecisionMade`）时，将准予行政许可决定予以公开、供公众查阅（`approvalDecisionPublished`）的义务成立；义务成立而未公开的违反成立；义务成立而公开情况未定时未定。 | `art40_duty_iff`, `art40_duty_negated_iff`, `art40_duty_undetermined_iff`, `art40_violation_iff`, `art40_violation_negated_iff`, `art40_violation_undetermined_iff`, `art40_boundaries`, `art40_unknown_boundaries` |
| 41 | 行政许可由法律、行政法规设定（`establishedByLawOrAdminReg`），且其适用范围没有地域限制（`noTerritorialRestriction`）的，申请人的行政许可在全国范围内有效成立；任一条件明确否定时否定；任一条件未定时未定。 | `art41_iff`, `art41_negated_iff`, `art41_undetermined_iff`, `art41_boundaries`, `art41_unknown_boundaries` |
| 42（第1款） | 自受理之日起作出行政许可决定实际经过的天数（`decisionDays`）未延长（`extensionApproved` 明确否定）时不得超过二十日，经本行政机关负责人批准延长十日并告知理由时不得超过三十日；超过相应期限的违反成立，未超过的违反否定，天数未提供或者延长情况未定时按各阈值格给出未定或相应结果。 | `art42_general_boundaries`, `art42_general_unknown_boundaries` |
| 42（第2款） | 统一办理、联合办理或者集中办理实际经过的天数（`processingDays`）未延长（`extensionApprovedByGovernmentHead` 明确否定）时不得超过四十五日，经本级人民政府负责人批准延长十五日并告知理由时不得超过六十日；超过相应期限的违反成立，未超过的违反否定，天数未提供或者延长情况未定时按各阈值格给出未定或相应结果。 | `art42_joint_boundaries`, `art42_joint_unknown_boundaries` |
| 43 | 下级行政机关自受理之日起审查完毕实际经过的天数（`reviewDays`）超过二十日的违反成立；未超过二十日的违反否定；天数未提供（`none`）时未定。 | `art43_none`, `art43_boundaries` |
| 44 | 作出准予行政许可决定（`approvalDecisionMade`）后，自作出决定之日起至颁发、送达许可证件或者加贴标签、加盖印章实际经过的天数（`deliveryDays`）超过十日的违反成立；未超过十日或者未作出准予决定的违反否定；天数未提供（`none`）时未定。 | `art44_none`, `art44_boundaries`, `art44_unknown_boundaries` |
| 45 | 作出行政许可决定依法需要听证、招标、拍卖、检验、检测、检疫、鉴定和专家评审（`excludedProcedureRequired`）时，将所需时间书面告知申请人（`noticeInWritingGiven`）的义务成立；义务成立而未书面告知的违反成立；义务成立而告知情况未定时未定。 | `art45_duty_iff`, `art45_duty_negated_iff`, `art45_duty_undetermined_iff`, `art45_violation_iff`, `art45_violation_negated_iff`, `art45_violation_undetermined_iff`, `art45_boundaries`, `art45_unknown_boundaries` |

第37条的作出决定义务与第42条的一般期限、第42条第2款的联合办理期限分别针对一般决定程序与特定办理方式；第38条第1款的准予书面决定义务与第2款的不予决定说明理由、权利告知义务分别建模；第39条第1款的颁发许可证件与第44条的十日内颁发、送达期限分别建模；第41条的全国效力仅核“法律、行政法规设定”和“适用范围没有地域限制”两项条件；第45条只核书面告知义务，前句所需时间不计入期限的规则未单列模型。

三态取值说明：明确确认（是）为 `.established`，明确否定（否）为 `.negated`，未核实为 `.undetermined`。义务与禁止模型按强 Kleene 逻辑取三态，合取中出现明确否定即为否定，“未定”只保留在没有明确否定而仍有未核实项的格子。期限模型以 `Option Nat` 天数（`none` 表示未核实）加阈值判定：未延长时超过基准期限为违反、未超过为否定；延长情况未定时，介于基准期限和延长期限之间的为未定、超过延长期限的为违反、未超过基准期限的为否定。

条文抽取结果与模型的独立对照、法学复核均待开展。
