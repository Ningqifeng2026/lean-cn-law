## 行政复议申请超过六十日、审查期限届满未作不予受理决定、逾期不补正，何时视为受理或者放弃？

[《中华人民共和国行政复议法》](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/fgs/art/2023/art_70518816df484be18f6b38fa295750bb.html)（cn_04_036，2023-09-01 修订，2024-01-01 施行）第二十条第一款、第三十条第三款、第三十一条第二款至第三款、第六十二条。本专题审查行政复议申请的六十日申请期限、审查期限届满未作不予受理决定视为受理、无正当理由逾期不补正视为放弃申请，以及普通程序六十日（经批准延长最多三十日）与简易程序三十日的审理期限。

模块 `CnLaw.Semantics.Administrative.Reconsideration.FilingAndDecisionDeadlines`，命名空间 `CnLaw.Semantics.Administrative.Reconsideration.FilingAndDecisionDeadlines`。

申请人自知道行政行为之日起第六十一日才提交行政复议申请，但主张另有法律规定更长申请期限；行政复议机关收到申请后审查期限届满仍未作出不予受理决定；另一案申请人收到补正通知后超过十日未补正且无正当理由。上述申请期限、受理拟制与补正失权需要分别核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 20 条第 1 款 · 六十日申请期限 | 自知道或者应当知道行政行为之日起到申请的天数（`filingDays`）不超过六十日的，在法定申请期限内提出成立；超过六十日的，只有法律规定的申请期限超过六十日且申请在该更长期限内提出（`longerStatutoryPeriodAndTimely`）才成立，该事实被否定的否定，待核的待核；天数未核定为 `none` 时待核。 | `art20_filing_spec_none`, `art20_filing_spec_some`, `art20_filing_iff`, `art20_filing_negated_iff`, `art20_filing_undetermined_iff`, `art20_filing_boundaries`, `art20_filing_unknown_boundaries` |
| 第 30 条第 3 款 · 审查期限届满视为受理 | 审查期限已届满（`reviewPeriodExpired`）且未作出不予受理决定（`nonAcceptanceDecisionMade` 被否定）的，视为受理成立；届满前不成立；已作出不予受理决定的否定；待核的按适用条件待核。 | `art30_deemed_acceptance_iff`, `art30_deemed_acceptance_negated_iff`, `art30_deemed_acceptance_undetermined_iff`, `art30_deemed_acceptance_boundaries`, `art30_deemed_acceptance_unknown_boundaries` |
| 第 31 条第 2 款、第 3 款 · 逾期不补正视为放弃申请 | 收到补正通知（`correctionNoticeReceived`）、按当前有效届满日已经届满（`currentDeadlineExpired`，即原十个工作日或者行政复议机关依正当理由延长的合理补正期限届满）、未在有效届满前提交补正材料（`correctionSubmittedBeforeDeadline` 被否定）且对本次逾期无正当理由（`justifiedReasonForThisDelay` 被否定）的，视为放弃申请成立；未收到通知、尚未届满、届满前已补正或者对本次逾期有正当理由的否定；无明确否定而仍有未核实项的待核。历史延长只改变当前有效届满日，不永久免除后续逾期判断。 | `art31_deemed_abandonment_iff`, `art31_deemed_abandonment_negated_iff`, `art31_deemed_abandonment_undetermined_iff`, `art31_deemed_abandonment_boundaries`, `art31_deemed_abandonment_unknown_boundaries` |
| 第 62 条第 1 款 · 普通程序审理期限 | 自受理之日起的审理天数（`decisionDays`）超过法定基准期限（`shorterStatutoryLimitDays = none` 时六十日，`some m` 时按法律规定的较短期限 `m` 日）时，按已获批准并书面告知当事人的实际延长日数（`approvedExtensionDays`，最多按三十日计；未获批准或者未书面告知填 `some 0`，批准与告知情况或者日数未核定填 `none`）核算届满点：超过基准期限加实际延长日数的违法成立，未超过的否定；延长日数未核定时，基准期限以上至基准期限加三十日（法定最晚届满点）待核，超过基准期限加三十日的违法成立；`decisionDays = none` 待核。 | `art62_ordinary_spec_none`, `art62_ordinary_spec_some_ext`, `art62_ordinary_spec_some_noext`, `art62_ordinary_iff`, `art62_ordinary_negated_iff`, `art62_ordinary_undetermined_iff`, `art62_ordinary_boundaries`, `art62_ordinary_unknown_boundaries`, `art62_ordinary_beyond_max` |
| 第 62 条第 2 款 · 简易程序审理期限 | 自受理之日起的审理天数（`decisionDays`）超过三十日的违反成立；三十日以内违法的否定；天数未核定为 `none` 时待核。本款无延长规定。 | `art62_simplified_spec_none`, `art62_simplified_spec_some`, `art62_simplified_iff`, `art62_simplified_negated_iff`, `art62_simplified_undetermined_iff`, `art62_simplified_boundaries`, `art62_simplified_unknown_boundaries` |

第 31 条第 2 款的“十日”和第十日以内期限按第 88 条为工作日，不含法定休假日；`currentDeadlineExpired` 以原十个工作日或者行政复议机关依正当理由延长的合理补正期限计算当前有效届满日，已包含历史延长，`justifiedReasonForThisDelay` 只针对本次逾期。第 20 条第 2 款因不可抗力或者其他正当理由耽误法定申请期限的自障碍消除之日起继续计算、第 20 条第 3 款未告知申请行政复议权利、行政复议机关和申请期限的一年上限，不在本模型展开。第 30 条第 1 款五日内审查、第 30 条第 2 款不予受理决定说明理由及告知有管辖权机关的义务，以及第 31 条第 1 款五日内书面通知补正并一次性载明补正事项、第 31 条第 3 款收到补正材料后依照第 30 条处理，不在本模型展开。第 62 条第 1 款 `shorterStatutoryLimitDays` 仅在法律规定的复议期限少于六十日时提供该较短期限（按日计），否则提供 `none` 按六十日；延长以情况复杂、不能在规定期限内作出行政复议决定为条件，由批准事实体现；经批准延长并书面告知当事人的延长最多不得超过三十日，模型按实际延长日数与三十日的较小值核算届满点，超过三十日的延长不产生合法延期效果。模型证明：对全部较短期限 `m` 及默认六十日两支，超过基准期限加三十日时即使批准情况未核也违法成立（`art62_ordinary_beyond_max`）。

各项结论区分成立、不成立和待核。例如超过六十日而更长期限事实待核时，是否在期限内待核；审查期限届满已成立而是否作出不予受理决定待核时，是否视为受理待核；普通程序审理第 61 日而延长批准情况未核时，违法性待核，超过第 90 日（六十日加三十日）则违法成立。

### 示例

- E1：`filingDays = some 60`，其余任取 ⇒ 第 20 条第 1 款在法定申请期限内提出成立。
- E2：`filingDays = some 61`，`longerStatutoryPeriodAndTimely = .established` ⇒ 第 20 条第 1 款成立。
- E3：`filingDays = some 61`，`longerStatutoryPeriodAndTimely = .negated` ⇒ 第 20 条第 1 款否定。
- E4：`reviewPeriodExpired = .established`，`nonAcceptanceDecisionMade = .negated` ⇒ 第 30 条第 3 款视为受理成立。
- E5：`correctionNoticeReceived = .established`，`currentDeadlineExpired = .established`，`correctionSubmittedBeforeDeadline = .negated`，`justifiedReasonForThisDelay = .negated` ⇒ 第 31 条第 2 款、第 3 款视为放弃申请成立（延长期届满无正当理由仍未补正）。
- E6：`decisionDays = some 91`，`shorterStatutoryLimitDays = none`，`approvedExtensionDays = none` ⇒ 第 62 条第 1 款违法成立（超过六十日加三十日的最晚届满点，批准情况未核不免责）。
- E7：`decisionDays = some 60`，`shorterStatutoryLimitDays = none`，`approvedExtensionDays = some 30` ⇒ 第 62 条第 1 款违法否定（获准并书面告知最长三十日延长，第 60 日未超）。
- E8：`decisionDays = some 31` ⇒ 第 62 条第 2 款违法成立。
- E9：`decisionDays = some 70`，`shorterStatutoryLimitDays = some 40`，`approvedExtensionDays = some 30` ⇒ 第 62 条第 1 款违法否定；`decisionDays = some 71`，`shorterStatutoryLimitDays = some 40`，`approvedExtensionDays = some 30` ⇒ 违法成立（较短期限参数回归：40 日加 30 日的届满日与后一日）。
- E10：`decisionDays = some 41`，`shorterStatutoryLimitDays = some 40`，`approvedExtensionDays = some 0` ⇒ 第 62 条第 1 款违法成立（基准 40 日届满后一日，未获延长）。
- E11：`correctionNoticeReceived = .established`，`currentDeadlineExpired = .established`，`correctionSubmittedBeforeDeadline = .negated`，`justifiedReasonForThisDelay = .undetermined` ⇒ 第 31 条视为放弃申请待核（理由未明）。
- E12：`decisionDays = some 61`，`shorterStatutoryLimitDays = none`，`approvedExtensionDays = none` ⇒ 第 62 条第 1 款违法性待核（尚在可能延长期内但批准情况未核）。

### 反例

- S1：`reviewPeriodExpired = .established`，`nonAcceptanceDecisionMade = .established` ⇒ 第 30 条第 3 款视为受理否定（已作出不予受理决定）。
- S2：`correctionNoticeReceived = .established`，`currentDeadlineExpired = .established`，`correctionSubmittedBeforeDeadline = .established`，`justifiedReasonForThisDelay = .negated` ⇒ 第 31 条视为放弃否定（届满前已补正）。
- S3：`correctionNoticeReceived = .negated`，其余任取 ⇒ 第 31 条视为放弃否定（未收到补正通知）。
- S4：`decisionDays = some 90`，`shorterStatutoryLimitDays = none`，`approvedExtensionDays = some 30` ⇒ 第 62 条第 1 款违法否定（经批准延长三十日并书面告知，第 90 日未超过届满日）。
- S5：`decisionDays = some 30` ⇒ 第 62 条第 2 款违法否定（未超过三十日）。
- S6：`correctionNoticeReceived = .established`，`currentDeadlineExpired = .negated`，`correctionSubmittedBeforeDeadline = .negated`，`justifiedReasonForThisDelay = .negated` ⇒ 第 31 条视为放弃否定（原十个工作日或者延长的合理期限尚未届满）。
- S7：`decisionDays = some 75`，`shorterStatutoryLimitDays = none`，`approvedExtensionDays = some 15` ⇒ 第 62 条第 1 款违法否定（仅获较短延长十五日，届满日七十五日）。
- S8：`decisionDays = some 40`，`shorterStatutoryLimitDays = some 40`，`approvedExtensionDays = some 0` ⇒ 第 62 条第 1 款违法否定（基准四十日当日）。
- S9：`decisionDays = some 61`，`shorterStatutoryLimitDays = none`，`approvedExtensionDays = some 0` ⇒ 第 62 条第 1 款违法成立（未获批准延长，超过六十日）。
- S10：`correctionNoticeReceived = .established`，`currentDeadlineExpired = .established`，`correctionSubmittedBeforeDeadline = .negated`，`justifiedReasonForThisDelay = .established` ⇒ 第 31 条视为放弃否定（对本次逾期有正当理由）。

三态说明：天数参数为 `none` 或对应事实为待核时，结论按强 Kleene 三值逻辑待核；部分要件已足以确定结论时（如审查期限尚未届满），即使其他事实待核，视为受理仍否定。
