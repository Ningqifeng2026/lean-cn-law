## 行政复议申请超过六十日、审查期限届满未作不予受理决定、逾期不补正，何时视为受理或者放弃？

[《中华人民共和国行政复议法》](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/fgs/art/2023/art_70518816df484be18f6b38fa295750bb.html)（cn_04_036，2023-09-01 修订，2024-01-01 施行）第二十条第一款、第三十条第三款、第三十一条第二款至第三款、第六十二条。本专题审查行政复议申请的六十日申请期限、审查期限届满未作不予受理决定视为受理、无正当理由逾期不补正视为放弃申请，以及普通程序六十日（经批准延长最多三十日）与简易程序三十日的审理期限。

模块 `CnLaw.Semantics.Administrative.Reconsideration.FilingAndDecisionDeadlines`，命名空间 `CnLaw.Semantics.Administrative.Reconsideration.FilingAndDecisionDeadlines`。

申请人自知道行政行为之日起第六十一日才提交行政复议申请，但主张另有法律规定更长申请期限；行政复议机关收到申请后审查期限届满仍未作出不予受理决定；另一案申请人收到补正通知后超过十日未补正且无正当理由。上述申请期限、受理拟制与补正失权需要分别核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 20 条第 1 款 · 六十日申请期限 | 自知道或者应当知道行政行为之日起到申请的天数（`filingDays`）不超过六十日的，在法定申请期限内提出成立；超过六十日的，只有法律规定的申请期限超过六十日且申请在该更长期限内提出（`longerStatutoryPeriodAndTimely`）才成立，该事实被否定的否定，待核的待核；天数未核定为 `none` 时待核。 | `art20_filing_spec_none`, `art20_filing_spec_some`, `art20_filing_iff`, `art20_filing_negated_iff`, `art20_filing_undetermined_iff`, `art20_filing_boundaries`, `art20_filing_unknown_boundaries` |
| 第 30 条第 3 款 · 审查期限届满视为受理 | 审查期限已届满（`reviewPeriodExpired`）且未作出不予受理决定（`nonAcceptanceDecisionMade` 被否定）的，视为受理成立；届满前不成立；已作出不予受理决定的否定；待核的按适用条件待核。 | `art30_deemed_acceptance_iff`, `art30_deemed_acceptance_negated_iff`, `art30_deemed_acceptance_undetermined_iff`, `art30_deemed_acceptance_boundaries`, `art30_deemed_acceptance_unknown_boundaries` |
| 第 31 条第 2 款、第 3 款 · 逾期不补正视为放弃申请 | 收到补正通知（`correctionNoticeReceived`）、未在十日内提交补正材料（`correctionSubmittedInTime` 被否定）且无正当理由或者未获延长合理补正期限（`extendedOrJustifiedReason` 被否定）的，视为放弃申请成立；未收到补正通知、已在十日内提交或者有正当理由/已延长的否定。 | `art31_deemed_abandonment_iff`, `art31_deemed_abandonment_negated_iff`, `art31_deemed_abandonment_undetermined_iff`, `art31_deemed_abandonment_boundaries`, `art31_deemed_abandonment_unknown_boundaries` |
| 第 62 条第 1 款 · 普通程序审理期限 | 自受理之日起的审理天数（`decisionDays`）超过法定基准期限（`shorterStatutoryLimitDays = none` 时六十日，`some m` 时按法律规定的较短期限 `m` 日）的，只有存在经行政复议机构负责人批准、延长不超过三十日并书面告知当事人的延长（`lawfulExtension`）才排除违法；基准期限内违法的否定；天数未核定为 `none` 时待核。 | `art62_ordinary_spec_none`, `art62_ordinary_spec_some`, `art62_ordinary_iff`, `art62_ordinary_negated_iff`, `art62_ordinary_undetermined_iff`, `art62_ordinary_boundaries`, `art62_ordinary_unknown_boundaries` |
| 第 62 条第 2 款 · 简易程序审理期限 | 自受理之日起的审理天数（`decisionDays`）超过三十日的违反成立；三十日以内违法的否定；天数未核定为 `none` 时待核。本款无延长规定。 | `art62_simplified_spec_none`, `art62_simplified_spec_some`, `art62_simplified_iff`, `art62_simplified_negated_iff`, `art62_simplified_undetermined_iff`, `art62_simplified_boundaries`, `art62_simplified_unknown_boundaries` |

第 20 条第 2 款因不可抗力或者其他正当理由耽误法定申请期限的自障碍消除之日起继续计算、第 20 条第 3 款未告知申请行政复议权利、行政复议机关和申请期限的一年上限，不在本模型展开。第 30 条第 1 款五日内审查、第 30 条第 2 款不予受理决定说明理由及告知有管辖权机关的义务，以及第 31 条第 1 款五日内书面通知补正并一次性载明补正事项、第 31 条第 3 款收到补正材料后依照第 30 条处理，不在本模型展开。第 62 条第 1 款 `shorterStatutoryLimitDays` 仅在法律规定的复议期限少于六十日时提供该较短期限（按日计），否则提供 `none` 按六十日。

各项结论区分成立、不成立和待核。例如超过六十日而更长期限事实待核时，是否在期限内待核；审查期限届满已成立而是否作出不予受理决定待核时，是否视为受理待核。

### 示例

- E1：`filingDays = some 60`，其余任取 ⇒ 第 20 条第 1 款在法定申请期限内提出成立。
- E2：`filingDays = some 61`，`longerStatutoryPeriodAndTimely = .established` ⇒ 第 20 条第 1 款成立。
- E3：`filingDays = some 61`，`longerStatutoryPeriodAndTimely = .negated` ⇒ 第 20 条第 1 款否定。
- E4：`reviewPeriodExpired = .established`，`nonAcceptanceDecisionMade = .negated` ⇒ 第 30 条第 3 款视为受理成立。
- E5：`correctionNoticeReceived = .established`，`correctionSubmittedInTime = .negated`，`extendedOrJustifiedReason = .negated` ⇒ 第 31 条第 2 款、第 3 款视为放弃申请成立。
- E6：`decisionDays = some 61`，`shorterStatutoryLimitDays = none`，`lawfulExtension = .negated` ⇒ 第 62 条第 1 款违法成立。
- E7：`decisionDays = some 30`，`shorterStatutoryLimitDays = some 30`，`lawfulExtension = .negated` ⇒ 第 62 条第 1 款违法否定。
- E8：`decisionDays = some 31` ⇒ 第 62 条第 2 款违法成立。

### 反例

- S1：`reviewPeriodExpired = .established`，`nonAcceptanceDecisionMade = .established` ⇒ 第 30 条第 3 款视为受理否定（已作出不予受理决定）。
- S2：`correctionNoticeReceived = .established`，`correctionSubmittedInTime = .established`，`extendedOrJustifiedReason = .negated` ⇒ 第 31 条视为放弃否定（已在十日内提交补正材料）。
- S3：`correctionNoticeReceived = .negated`，其余任取 ⇒ 第 31 条视为放弃否定（未收到补正通知）。
- S4：`decisionDays = some 90`，`shorterStatutoryLimitDays = none`，`lawfulExtension = .established` ⇒ 第 62 条第 1 款违法否定（经批准延长不超过三十日并书面告知）。
- S5：`decisionDays = some 30` ⇒ 第 62 条第 2 款违法否定（未超过三十日）。

三态说明：天数参数为 `none` 或对应事实为待核时，结论按强 Kleene 三值逻辑待核；部分要件已足以确定结论时（如审查期限尚未届满），即使其他事实待核，视为受理仍否定。
