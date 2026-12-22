## 行政许可超过二十日才决定、延续申请迟于三十日、重复收费，何时违法？

[《中华人民共和国行政许可法》](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/tzsbs/art/2023/art_3f97055b34d241dbaba5d4a81757901f.html)（cn_04_043）采用 2019-04-23 修正并施行的文本。本专题审查普通程序与统一、联合、集中办理行政许可决定的期限及延长理由告知、下级行政机关审查期限、准予决定后的颁发送达期限、不计入期限的所需时间书面告知、延续申请的三十日前申请义务与逾期未决定的拟制准予，以及实施行政许可收费和申请书格式文本收费的禁止。

模块 `CnLaw.Semantics.Administrative.Licensing.DeadlinesAndFees`，命名空间 `CnLaw.Semantics.Administrative.Licensing.DeadlinesAndFees`。

行政机关受理许可申请后第二十五日才作出决定，称经负责人批准延长，却未将延长理由告知申请人；另一案中被许可人于许可证有效期届满前第二十日提交延续申请；还有机关在提供申请书格式文本时收取工本费。各款的起算时点、例外依据与告知义务需要分别核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 42 条第 1 款 · 普通程序决定期限 | 自受理之日起的办理工作日数（`decisionDays`，已按第 45 条扣除不计入期间，并按第 82 条以工作日计算、不含法定节假日）不超过二十个工作日时否定；超过二十个工作日时，按已批准的实际延长工作日数（`approvedExtensionDays`，最多按十个工作日计；未获批准填 `some 0`，未核定填 `none`）核算届满点：超过二十个工作日加实际延长工作日数的违法成立，未超过的否定；延长日数未核定时，二十至三十个工作日（法定最晚届满点）待核，超过三十个工作日的在法律、法规另有规定（`otherLawProvision`）明确否定时违法成立、未核实时待核；法律、法规另有规定确认时违法否定（依照其规定）；`decisionDays = none` 时待核。 | `art42_ordinary_spec_none`, `art42_ordinary_spec_some_other_est`, `art42_ordinary_spec_some_other_neg_ext`, `art42_ordinary_spec_some_other_neg_none`, `art42_ordinary_spec_some_other_und_ext`, `art42_ordinary_spec_some_other_und_none`, `art42_ordinary_iff`, `art42_ordinary_negated_iff`, `art42_ordinary_undetermined_iff`, `art42_ordinary_boundaries`, `art42_ordinary_unknown_boundaries`, `art42_ordinary_beyond_max` |
| 第 42 条第 1 款 · 延长理由告知 | 经本行政机关负责人批准延长（`extensionApproved`）的，将延长理由告知申请人（`reasonNotified`）的义务成立；义务成立而未告知的违反成立；未获批准延长的不设义务。 | `art42_ordinary_extension_reason_duty_iff`, `art42_ordinary_extension_reason_duty_negated_iff`, `art42_ordinary_extension_reason_duty_undetermined_iff`, `art42_ordinary_extension_reason_violation_iff`, `art42_ordinary_extension_reason_violation_negated_iff`, `art42_ordinary_extension_reason_violation_undetermined_iff` |
| 第 42 条第 2 款 · 统一、联合、集中办理期限 | 办理工作日数（`jointDays`，已按第 45 条扣除不计入期间，并按第 82 条以工作日计算）不超过四十五个工作日时否定；超过四十五个工作日时，按已批准的实际延长工作日数（`approvedExtensionDays`，最多按十五个工作日计；未获批准填 `some 0`，未核定填 `none`）核算届满点：超过四十五个工作日加实际延长工作日数的违法成立，未超过的否定；延长日数未核定时，四十五至六十个工作日（法定最晚届满点）待核，超过六十个工作日的违法成立；`jointDays = none` 时待核。本款无其他法律依据的除外。 | `art42_joint_spec_none`, `art42_joint_spec_some_ext`, `art42_joint_spec_some_none`, `art42_joint_iff`, `art42_joint_negated_iff`, `art42_joint_undetermined_iff`, `art42_joint_boundaries`, `art42_joint_unknown_boundaries`, `art42_joint_beyond_max` |
| 第 42 条第 2 款 · 延长理由告知 | 经本级人民政府负责人批准延长（`extensionApproved`）的，将延长理由告知申请人（`reasonNotified`）的义务成立；义务成立而未告知的违反成立；未获批准延长的不设义务。 | `art42_joint_extension_reason_duty_iff`, `art42_joint_extension_reason_duty_negated_iff`, `art42_joint_extension_reason_duty_undetermined_iff`, `art42_joint_extension_reason_violation_iff`, `art42_joint_extension_reason_violation_negated_iff`, `art42_joint_extension_reason_violation_undetermined_iff` |
| 第 43 条 · 下级行政机关先行审查期限 | 审查天数（`reviewDays`）超过二十日时，只有法律、法规另有规定（`otherLawProvision`）才排除违法；二十日以内违法的否定；`reviewDays = none` 时待核。 | `art43_review_spec_none`, `art43_review_spec_some`, `art43_review_iff`, `art43_review_negated_iff`, `art43_review_undetermined_iff`, `art43_review_boundaries`, `art43_review_unknown_boundaries` |
| 第 44 条 · 颁发、送达许可证件期限 | 自作出准予决定之日起的颁发送达天数（`deliveryDays`）超过十日时违反成立；十日以内违法的否定；`deliveryDays = none` 时待核。 | `art44_delivery_spec_none`, `art44_delivery_spec_some`, `art44_delivery_iff`, `art44_delivery_negated_iff`, `art44_delivery_undetermined_iff`, `art44_delivery_boundaries`, `art44_delivery_unknown_boundaries` |
| 第 45 条 · 不计入期限的所需时间书面告知 | 作出决定依法需要听证、招标、拍卖、检验、检测、检疫、鉴定或者专家评审之一（`excludedProcedureNeeded`）的，将所需时间书面告知申请人（`timeNoticeGiven`）的义务成立；义务成立而未书面告知的违反成立；不需要上述程序的不设义务。 | `art45_excluded_period_duty_iff`, `art45_excluded_period_duty_negated_iff`, `art45_excluded_period_duty_undetermined_iff`, `art45_excluded_period_violation_iff`, `art45_excluded_period_violation_negated_iff`, `art45_excluded_period_violation_undetermined_iff` |
| 第 50 条第 1 款 · 延续申请三十日前提出 | 提出延续申请时距离有效期届满的天数（`daysBeforeExpiry`）少于三十日时，只有法律、法规、规章另有规定（`otherProvision`）才排除违法；届满三十日以前（含三十日）提出申请违法的否定；`daysBeforeExpiry = none` 时待核。 | `art50_renewal_window_spec_none`, `art50_renewal_window_spec_some`, `art50_renewal_window_iff`, `art50_renewal_window_negated_iff`, `art50_renewal_window_undetermined_iff`, `art50_renewal_window_boundaries`, `art50_renewal_window_unknown_boundaries` |
| 第 50 条第 2 款 · 逾期未决定视为准予延续 | 已提出延续申请（`appliedForRenewal`）、有效期已届满（`expiryPassed`）且届满前未作出是否准予延续决定（`decisionBeforeExpiry` 被否定）的，视为准予延续成立；已申请且届满前作出决定的，不视为准予延续；申请、届满或决定情况待核的，按适用条件待核。 | `art50_deemed_renewal_iff`, `art50_deemed_renewal_negated_iff`, `art50_deemed_renewal_undetermined_iff`, `art50_deemed_renewal_boundaries`, `art50_deemed_renewal_unknown_boundaries` |
| 第 58 条第 1 款 · 实施许可和监督检查不得收费 | 收取费用（`feeCharged`）且没有法律、行政法规依据（`lawOrAdminRegBasis` 被否定）的违法成立；有法律、行政法规另有规定的违法否定；未收费的违法否定；收费或依据待核的按适用条件待核。 | `art58_general_fee_iff`, `art58_general_fee_negated_iff`, `art58_general_fee_undetermined_iff`, `art58_general_fee_boundaries`, `art58_general_fee_unknown_boundaries` |
| 第 58 条第 2 款 · 申请书格式文本不得收费 | 提供申请书格式文本时收取费用（`formatTextFeeCharged`）的违法成立；未收费的违法否定；是否收费待核的待核。本款无法律、行政法规另有规定的例外。 | `art58_format_text_iff`, `art58_format_text_negated_iff`, `art58_format_text_undetermined_iff`, `art58_format_text_boundaries`, `art58_format_text_unknown_boundaries` |

第 82 条规定本法规定的行政机关实施行政许可的期限以工作日计算，不含法定节假日；第 45 条规定的听证、招标、拍卖、检验、检测、检疫、鉴定和专家评审所需时间不计算在本节规定期限内，故 `decisionDays` 与 `jointDays` 均以扣除该期间后的工作日数计。第 42 条第 1 款和第 2 款的延长分别不得超过十日和十五日；模型按实际批准延长工作日数与法定上限的较小值核算届满点，超过上限的延长不产生合法延期效果。延长批准情况未核定时，超过基准但未超过法定最晚届满点（三十、六十个工作日）的待核，超过法定最晚届满点的违法成立。第 42 条第 1 款可当场作出决定的情形不适用二十日期限；该款延长理由告知与第 42 条第 2 款的延长理由告知分别建模。第 45 条所需时间不计算在本节规定期限内属于期限口径，已体现在扣除后的工作日数中，第 45 条模型只核书面告知义务。第 59 条费用上缴国库及禁止截留、挪用、私分、变相私分与财政部门返还，不在本专题模型范围。

各项结论区分成立、不成立和待核。例如延长决定已作出而是否告知理由待核时，违反义务仍可能成立；办理工作日数待核时，期限违法性待核。

### 示例

- E1：`decisionDays = some 30`，`approvedExtensionDays = some 10`，`otherLawProvision = .negated` ⇒ 第 42 条第 1 款违法否定（第 30 个工作日未超）。
- E2：`decisionDays = some 31`，`approvedExtensionDays = some 10`，`otherLawProvision = .negated` ⇒ 第 42 条第 1 款违法成立（第 31 个工作日已超）。
- E3：`extensionApproved = .established`，`reasonNotified = .negated` ⇒ 第 42 条第 1 款延长理由告知违反成立。
- E4：`jointDays = some 60`，`approvedExtensionDays = some 15` ⇒ 第 42 条第 2 款违法否定；`jointDays = some 61`，`approvedExtensionDays = some 15` ⇒ 第 42 条第 2 款违法成立。
- E5：`daysBeforeExpiry = some 20`，`otherProvision = .negated` ⇒ 第 50 条第 1 款违法成立。
- E6：`appliedForRenewal = .established`，`decisionBeforeExpiry = .negated`，`expiryPassed = .established` ⇒ 第 50 条第 2 款视为准予延续成立。
- E7：`deliveryDays = some 11` ⇒ 第 44 条违法成立。
- E8：`feeCharged = .established`，`lawOrAdminRegBasis = .negated` ⇒ 第 58 条第 1 款违法成立。
- E9：`decisionDays = some 25`，`approvedExtensionDays = none`，`otherLawProvision = .negated` ⇒ 第 42 条第 1 款违法性待核（尚在可能延长期内但批准情况未核）。
- E10：`decisionDays = some 31`，`approvedExtensionDays = none`，`otherLawProvision = .negated` ⇒ 第 42 条第 1 款违法成立（已知超出最晚三十个工作日，延期未核不遮蔽超期）。
- E11：`decisionDays = some 26`，`approvedExtensionDays = some 5`，`otherLawProvision = .negated` ⇒ 第 42 条第 1 款违法成立（仅获较短延长五个工作日，届满点二十五日，第二十六日已超）。
- E12：`jointDays = some 61`，`approvedExtensionDays = none` ⇒ 第 42 条第 2 款违法成立（超过六十个工作日法定最晚届满点，延期未核不遮蔽超期）。

### 反例

- S1：`decisionDays = some 20` ⇒ 第 42 条第 1 款违法否定（未超过二十个工作日）。
- S2：`jointDays = some 45` ⇒ 第 42 条第 2 款违法否定（未超过四十五个工作日）。
- S3：`daysBeforeExpiry = some 30` ⇒ 第 50 条第 1 款违法否定（已提前三十日）。
- S4：`deliveryDays = some 10` ⇒ 第 44 条违法否定（未超过十日）。
- S5：`appliedForRenewal = .established`，`decisionBeforeExpiry = .established`，`expiryPassed = .established` ⇒ 第 50 条第 2 款视为准予延续否定（届满前已作决定）。
- S6：`feeCharged = .established`，`lawOrAdminRegBasis = .established` ⇒ 第 58 条第 1 款违法否定（法律、行政法规另有规定）。
- S7：`formatTextFeeCharged = .negated` ⇒ 第 58 条第 2 款违法否定（未收费）。
- S8：`decisionDays = some 25`，`approvedExtensionDays = some 5`，`otherLawProvision = .negated` ⇒ 第 42 条第 1 款违法否定（较短延长届满点二十五日届满前作出决定）。
- S9：`decisionDays = some 21`，`approvedExtensionDays = none`，`otherLawProvision = .negated` ⇒ 第 42 条第 1 款违法性待核（超过二十个工作日但尚在可能延长期内且批准情况未核）。

三态说明：天数参数为 `none` 或对应事实为待核时，结论按强 Kleene 三值逻辑待核；部分要件已足以确定结论时（如未提出延续申请），即使其他事实待核，结论仍可否定。
