## 行政许可延续申请迟于三十日、逾期未决定，以及实施许可收费或者对申请书格式文本收费，何时违法？

[《中华人民共和国行政许可法》](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/tzsbs/art/2023/art_3f97055b34d241dbaba5d4a81757901f.html)（cn_04_043）采用 2019-04-23 修正并施行的文本。本专题审查延续申请的三十日前申请义务与逾期未决定的拟制准予，以及实施行政许可收费和申请书格式文本收费的禁止。

模块 `CnLaw.Semantics.Administrative.Licensing.DeadlinesAndFees`，命名空间 `CnLaw.Semantics.Administrative.Licensing.DeadlinesAndFees`。

被许可人于许可证有效期届满前第二十日提交延续申请；某机关在有效期届满前未作出是否准予延续的决定；还有机关在实施许可时收取费用，或者在提供申请书格式文本时收取工本费。各款的起算时点、例外依据与告知义务需要分别核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 50 条第 1 款 · 延续申请三十日前提出 | 提出延续申请时距离有效期届满的天数（`daysBeforeExpiry`）少于三十日时，只有法律、法规、规章另有规定（`otherProvision`）才排除违法；届满三十日以前（含三十日）提出申请违法的否定；`daysBeforeExpiry = none` 时待核。 | `art50_renewal_window_spec_none`, `art50_renewal_window_spec_some`, `art50_renewal_window_iff`, `art50_renewal_window_negated_iff`, `art50_renewal_window_undetermined_iff`, `art50_renewal_window_boundaries`, `art50_renewal_window_unknown_boundaries` |
| 第 50 条第 2 款 · 逾期未决定视为准予延续 | 已提出延续申请（`appliedForRenewal`）、有效期已届满（`expiryPassed`）且届满前未作出是否准予延续决定（`decisionBeforeExpiry` 被否定）的，视为准予延续成立；已申请且届满前作出决定的，不视为准予延续；申请、届满或决定情况待核的，按适用条件待核。 | `art50_deemed_renewal_iff`, `art50_deemed_renewal_negated_iff`, `art50_deemed_renewal_undetermined_iff`, `art50_deemed_renewal_boundaries`, `art50_deemed_renewal_unknown_boundaries` |
| 第 58 条第 1 款 · 实施许可和监督检查不得收费 | 收取费用（`feeCharged`）且没有法律、行政法规依据（`lawOrAdminRegBasis` 被否定）的违法成立；有法律、行政法规另有规定的违法否定；未收费的违法否定；收费或依据待核的按适用条件待核。 | `art58_general_fee_iff`, `art58_general_fee_negated_iff`, `art58_general_fee_undetermined_iff`, `art58_general_fee_boundaries`, `art58_general_fee_unknown_boundaries` |
| 第 58 条第 2 款 · 申请书格式文本不得收费 | 行政机关提供行政许可申请书格式文本（`providesFormatText`）并就该文本收取费用（`formatTextFeeCharged`）的违法成立；未提供格式文本或者提供时不收费的违法否定；两项要件未获明确否定而仍有待核项的待核。本款无法律、行政法规另有规定的例外。 | `art58_format_text_iff`, `art58_format_text_negated_iff`, `art58_format_text_undetermined_iff`, `art58_format_text_boundaries`, `art58_format_text_unknown_boundaries` |

第 59 条费用上缴国库及禁止截留、挪用、私分、变相私分与财政部门返还，不在本专题模型范围。

各项结论区分成立、不成立和待核。例如有效期已届满而是否作出决定待核时，是否视为准予延续待核；收费已确认而法律、行政法规依据待核时，违法性待核。

### 示例

- E1：`daysBeforeExpiry = some 20`，`otherProvision = .negated` ⇒ 第 50 条第 1 款违法成立。
- E2：`appliedForRenewal = .established`，`decisionBeforeExpiry = .negated`，`expiryPassed = .established` ⇒ 第 50 条第 2 款视为准予延续成立。
- E3：`feeCharged = .established`，`lawOrAdminRegBasis = .negated` ⇒ 第 58 条第 1 款违法成立。
- E4：`providesFormatText = .established`，`formatTextFeeCharged = .established` ⇒ 第 58 条第 2 款违法成立。
- E5：`daysBeforeExpiry = some 20`，`otherProvision = .undetermined` ⇒ 第 50 条第 1 款违法性待核。
- E6：`providesFormatText = .established`，`formatTextFeeCharged = .undetermined` ⇒ 第 58 条第 2 款违法性待核。

### 反例

- S1：`daysBeforeExpiry = some 30` ⇒ 第 50 条第 1 款违法否定（已提前三十日）。
- S2：`appliedForRenewal = .established`，`decisionBeforeExpiry = .established`，`expiryPassed = .established` ⇒ 第 50 条第 2 款视为准予延续否定（届满前已作决定）。
- S3：`feeCharged = .established`，`lawOrAdminRegBasis = .established` ⇒ 第 58 条第 1 款违法否定（法律、行政法规另有规定）。
- S4：`providesFormatText = .established`，`formatTextFeeCharged = .negated` ⇒ 第 58 条第 2 款违法否定（提供格式文本时不收费）。
- S5：`providesFormatText = .negated`，其余任取 ⇒ 第 58 条第 2 款违法否定（未提供格式文本）。

三态说明：天数参数为 `none` 或对应事实为待核时，结论按强 Kleene 三值逻辑待核；部分要件已足以确定结论时（如未提出延续申请），即使其他事实待核，结论仍可否定。
