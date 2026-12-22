## 行政许可超过二十日才决定、延续申请迟于三十日、重复收费，何时违法？

[《中华人民共和国行政许可法》](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/tzsbs/art/2023/art_3f97055b34d241dbaba5d4a81757901f.html)（cn_04_043）采用 2019-04-23 修正并施行的文本。本专题审查普通程序与统一、联合、集中办理行政许可决定的期限及延长理由告知、下级行政机关审查期限、准予决定后的颁发送达期限、不计入期限的所需时间书面告知、延续申请的三十日前申请义务与逾期未决定的拟制准予，以及实施行政许可收费和申请书格式文本收费的禁止。

模块 `CnLaw.Semantics.Administrative.Licensing.DeadlinesAndFees`，命名空间 `CnLaw.Semantics.Administrative.Licensing.DeadlinesAndFees`。

行政机关受理许可申请后第二十五日才作出决定，称经负责人批准延长，却未将延长理由告知申请人；另一案中被许可人于许可证有效期届满前第二十日提交延续申请；还有机关在提供申请书格式文本时收取工本费。各款的起算时点、例外依据与告知义务需要分别核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 42 条第 1 款 · 普通程序决定期限 | 自受理之日起的办理天数（`decisionDays`）超过二十日时，只有经本行政机关负责人批准延长且延长不超过十日（`lawfulExtension`）或者法律、法规另有规定（`otherLawProvision`）才排除违法，否则违法成立；二十日以内违法的否定；`decisionDays = none` 时待核。 | `art42_ordinary_spec_none`, `art42_ordinary_spec_some`, `art42_ordinary_iff`, `art42_ordinary_negated_iff`, `art42_ordinary_undetermined_iff`, `art42_ordinary_boundaries`, `art42_ordinary_unknown_boundaries` |
| 第 42 条第 1 款 · 延长理由告知 | 经本行政机关负责人批准延长（`extensionApproved`）的，将延长理由告知申请人（`reasonNotified`）的义务成立；义务成立而未告知的违反成立；未获批准延长的不设义务。 | `art42_ordinary_extension_reason_duty_iff`, `art42_ordinary_extension_reason_duty_negated_iff`, `art42_ordinary_extension_reason_duty_undetermined_iff`, `art42_ordinary_extension_reason_violation_iff`, `art42_ordinary_extension_reason_violation_negated_iff`, `art42_ordinary_extension_reason_violation_undetermined_iff` |
| 第 42 条第 2 款 · 统一、联合、集中办理期限 | 办理天数（`jointDays`）超过四十五日时，只有经本级人民政府负责人批准且在十五日内延长（`lawfulExtension`）才排除违法；四十五日以内违法的否定；`jointDays = none` 时待核。本款无其他法律依据的除外。 | `art42_joint_spec_none`, `art42_joint_spec_some`, `art42_joint_iff`, `art42_joint_negated_iff`, `art42_joint_undetermined_iff`, `art42_joint_boundaries`, `art42_joint_unknown_boundaries` |
| 第 42 条第 2 款 · 延长理由告知 | 经本级人民政府负责人批准延长（`extensionApproved`）的，将延长理由告知申请人（`reasonNotified`）的义务成立；义务成立而未告知的违反成立；未获批准延长的不设义务。 | `art42_joint_extension_reason_duty_iff`, `art42_joint_extension_reason_duty_negated_iff`, `art42_joint_extension_reason_duty_undetermined_iff`, `art42_joint_extension_reason_violation_iff`, `art42_joint_extension_reason_violation_negated_iff`, `art42_joint_extension_reason_violation_undetermined_iff` |
| 第 43 条 · 下级行政机关先行审查期限 | 审查天数（`reviewDays`）超过二十日时，只有法律、法规另有规定（`otherLawProvision`）才排除违法；二十日以内违法的否定；`reviewDays = none` 时待核。 | `art43_review_spec_none`, `art43_review_spec_some`, `art43_review_iff`, `art43_review_negated_iff`, `art43_review_undetermined_iff`, `art43_review_boundaries`, `art43_review_unknown_boundaries` |
| 第 44 条 · 颁发、送达许可证件期限 | 自作出准予决定之日起的颁发送达天数（`deliveryDays`）超过十日时违反成立；十日以内违法的否定；`deliveryDays = none` 时待核。 | `art44_delivery_spec_none`, `art44_delivery_spec_some`, `art44_delivery_iff`, `art44_delivery_negated_iff`, `art44_delivery_undetermined_iff`, `art44_delivery_boundaries`, `art44_delivery_unknown_boundaries` |
| 第 45 条 · 不计入期限的所需时间书面告知 | 作出决定依法需要听证、招标、拍卖、检验、检测、检疫、鉴定或者专家评审之一（`excludedProcedureNeeded`）的，将所需时间书面告知申请人（`timeNoticeGiven`）的义务成立；义务成立而未书面告知的违反成立；不需要上述程序的不设义务。 | `art45_excluded_period_duty_iff`, `art45_excluded_period_duty_negated_iff`, `art45_excluded_period_duty_undetermined_iff`, `art45_excluded_period_violation_iff`, `art45_excluded_period_violation_negated_iff`, `art45_excluded_period_violation_undetermined_iff` |
| 第 50 条第 1 款 · 延续申请三十日前提出 | 提出延续申请时距离有效期届满的天数（`daysBeforeExpiry`）少于三十日时，只有法律、法规、规章另有规定（`otherProvision`）才排除违法；届满三十日以前（含三十日）提出申请违法的否定；`daysBeforeExpiry = none` 时待核。 | `art50_renewal_window_spec_none`, `art50_renewal_window_spec_some`, `art50_renewal_window_iff`, `art50_renewal_window_negated_iff`, `art50_renewal_window_undetermined_iff`, `art50_renewal_window_boundaries`, `art50_renewal_window_unknown_boundaries` |
| 第 50 条第 2 款 · 逾期未决定视为准予延续 | 已提出延续申请（`appliedForRenewal`）、有效期已届满（`expiryPassed`）且届满前未作出是否准予延续决定（`decisionBeforeExpiry` 被否定）的，视为准予延续成立；已申请且届满前作出决定的，不视为准予延续；申请、届满或决定情况待核的，按适用条件待核。 | `art50_deemed_renewal_iff`, `art50_deemed_renewal_negated_iff`, `art50_deemed_renewal_undetermined_iff`, `art50_deemed_renewal_boundaries`, `art50_deemed_renewal_unknown_boundaries` |
| 第 58 条第 1 款 · 实施许可和监督检查不得收费 | 收取费用（`feeCharged`）且没有法律、行政法规依据（`lawOrAdminRegBasis` 被否定）的违法成立；有法律、行政法规另有规定的违法否定；未收费的违法否定；收费或依据待核的按适用条件待核。 | `art58_general_fee_iff`, `art58_general_fee_negated_iff`, `art58_general_fee_undetermined_iff`, `art58_general_fee_boundaries`, `art58_general_fee_unknown_boundaries` |
| 第 58 条第 2 款 · 申请书格式文本不得收费 | 提供申请书格式文本时收取费用（`formatTextFeeCharged`）的违法成立；未收费的违法否定；是否收费待核的待核。本款无法律、行政法规另有规定的例外。 | `art58_format_text_iff`, `art58_format_text_negated_iff`, `art58_format_text_undetermined_iff`, `art58_format_text_boundaries`, `art58_format_text_unknown_boundaries` |

第 42 条第 1 款可当场作出决定的情形不适用二十日期限；该款延长理由告知与第 42 条第 2 款的延长理由告知分别建模。第 45 条所需时间不计算在本节规定期限内属于期限口径，由查询方在对照本节期限模型时扣除，本模型只核书面告知义务。第 59 条费用上缴国库及禁止截留、挪用、私分、变相私分与财政部门返还，不在本专题模型范围。

各项结论区分成立、不成立和待核。例如延长决定已作出而是否告知理由待核时，违反义务仍可能成立；办理天数待核时，期限违法性待核。

### 示例

- E1：`decisionDays = some 25`，`lawfulExtension = .established`，`otherLawProvision = .negated` ⇒ 第 42 条第 1 款违法否定。
- E2：`decisionDays = some 21`，`lawfulExtension = .negated`，`otherLawProvision = .negated` ⇒ 第 42 条第 1 款违法成立。
- E3：`extensionApproved = .established`，`reasonNotified = .negated` ⇒ 第 42 条第 1 款延长理由告知违反成立。
- E4：`jointDays = some 46`，`lawfulExtension = .negated` ⇒ 第 42 条第 2 款违法成立。
- E5：`daysBeforeExpiry = some 20`，`otherProvision = .negated` ⇒ 第 50 条第 1 款违法成立。
- E6：`appliedForRenewal = .established`，`decisionBeforeExpiry = .negated`，`expiryPassed = .established` ⇒ 第 50 条第 2 款视为准予延续成立。
- E7：`deliveryDays = some 11` ⇒ 第 44 条违法成立。
- E8：`feeCharged = .established`，`lawOrAdminRegBasis = .negated` ⇒ 第 58 条第 1 款违法成立。

### 反例

- S1：`decisionDays = some 20` ⇒ 第 42 条第 1 款违法否定（未超过二十日）。
- S2：`jointDays = some 45` ⇒ 第 42 条第 2 款违法否定（未超过四十五日）。
- S3：`daysBeforeExpiry = some 30` ⇒ 第 50 条第 1 款违法否定（已提前三十日）。
- S4：`deliveryDays = some 10` ⇒ 第 44 条违法否定（未超过十日）。
- S5：`appliedForRenewal = .established`，`decisionBeforeExpiry = .established`，`expiryPassed = .established` ⇒ 第 50 条第 2 款视为准予延续否定（届满前已作决定）。
- S6：`feeCharged = .established`，`lawOrAdminRegBasis = .established` ⇒ 第 58 条第 1 款违法否定（法律、行政法规另有规定）。
- S7：`formatTextFeeCharged = .negated` ⇒ 第 58 条第 2 款违法否定（未收费）。

三态说明：天数参数为 `none` 或对应事实为待核时，结论按强 Kleene 三值逻辑待核；部分要件已足以确定结论时（如未提出延续申请），即使其他事实待核，结论仍可否定。
