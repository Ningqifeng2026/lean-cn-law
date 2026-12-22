## 查封、扣押和冻结超过三十日、加处罚款超过本金、未催告满十日即申请法院执行，何时违法？

[《中华人民共和国行政强制法》](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/bgt/art/2025/art_c5b6bfc45a5e45ca91b4a1ad2a1d2d93.html)（cn_04_057）于 2011-06-30 通过，2012-01-01 起施行。本专题审查行政机关在查封、扣押、冻结中的期限、书面告知义务、加处罚款上限以及申请人民法院强制执行前的催告要件。

模块 `CnLaw.Semantics.Administrative.Enforcement.SeizureFreezeDeadlines`，命名空间 `CnLaw.Semantics.Administrative.Enforcement.SeizureFreezeDeadlines`。

行政机关查封涉案物品已超过三十日，称经负责人批准延长，但延长决定仅口头告知且未说明理由；另一案中冻结存款满三十日后既未作出处理决定也未解除冻结；还有行政机关在催告书送达第九日即向人民法院申请执行。各款的期限起算、告知义务与程序要件需要分别核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 25 条第 1 款 | `seizureDays` 未核定为 `none` 时违法性待核；不超过三十日直接不违法；超过三十日时，只有已依法批准延长且延长期限不超过三十日（`lawfulExtension`）或者法律、行政法规另有规定（`lawfulOtherProvision`）才排除违法，否则违法成立。 | `art25_seizure_spec_none`, `art25_seizure_spec_some`, `art25_seizure_iff`, `art25_seizure_negated_iff`, `art25_seizure_undetermined_iff`, `art25_seizure_boundaries`, `art25_seizure_unknown_boundaries` |
| 第 25 条第 2 款 | 作出延长查封、扣押决定的，及时书面告知并说明理由的义务成立；未及时告知、未书面告知或未说明理由任一明确的，违反成立；未作出延长决定的，不设该义务。 | `art25_extension_notice_duty_iff`, `art25_extension_notice_duty_negated_iff`, `art25_extension_notice_duty_undetermined_iff`, `art25_extension_notice_violation_iff`, `art25_extension_notice_violation_negated_iff`, `art25_extension_notice_violation_undetermined_iff` |
| 第 29 条第 2 款 | 冻结数额与违法行为涉及金额不相当（`amountProportionate` 被否定）的，违法成立；已被其他国家机关依法冻结（`alreadyFrozenByOther`）又重复冻结（`frozeAgain`）的，违法成立；两项均被排除时违法不成立。 | `art29_freeze_iff`, `art29_freeze_negated_iff`, `art29_freeze_undetermined_iff`, `art29_freeze_boundaries`, `art29_freeze_unknown_boundaries` |
| 第 32 条第 1 款 | 自冻结之日起三十日内应作出处理决定或者解除冻结决定；超过三十日时，只有已依法批准延长且延长期限不超过三十日（`lawfulExtension`）或者法律另有规定（`otherLawProvision`）才排除违法；`freezeDays` 未核定为 `none` 时待核。 | `art32_freeze_spec_none`, `art32_freeze_spec_some`, `art32_freeze_iff`, `art32_freeze_negated_iff`, `art32_freeze_undetermined_iff`, `art32_freeze_boundaries`, `art32_freeze_unknown_boundaries` |
| 第 32 条第 2 款 | 作出延长冻结决定的，及时书面告知当事人并说明理由的义务成立；未及时告知、未书面告知或未说明理由任一明确的，违反成立；未作出延长决定的，不设该义务。 | `art32_extension_notice_duty_iff`, `art32_extension_notice_duty_negated_iff`, `art32_extension_notice_duty_undetermined_iff`, `art32_extension_notice_violation_iff`, `art32_extension_notice_violation_negated_iff`, `art32_extension_notice_violation_undetermined_iff` |
| 第 45 条第 1 款 | 依法加处罚款或者滞纳金的，加处罚款或者滞纳金的标准应当告知当事人；未告知的，违反告知义务成立；未加处罚款的，不设该义务。 | `art45_notice_duty_iff`, `art45_notice_duty_negated_iff`, `art45_notice_duty_undetermined_iff`, `art45_notice_violation_iff`, `art45_notice_violation_negated_iff`, `art45_notice_violation_undetermined_iff` |
| 第 45 条第 2 款 | 加处罚款或者滞纳金的数额（`surchargeAmount`）超出金钱给付义务的数额（`principalAmount`）的，违法成立；未超出则不成立；任一数额未核定的，待核。 | `art45_surcharge_spec`, `art45_surcharge_none_left`, `art45_surcharge_none_right`, `art45_surcharge_iff`, `art45_surcharge_negated_iff`, `art45_surcharge_undetermined_iff`, `art45_surcharge_boundaries`, `art45_surcharge_unknown_boundaries` |
| 第 54 条 | 申请人民法院强制执行前应当催告并送达催告书（`demandServed`），自送达之日起满十日（`daysAfterDemand` 至少十日），且当事人仍未履行（`stillNotPerformed`）；申请时三项要件有任一明确否定的，违反成立；三项均确认的，申请符合程序要件，违反否定；未申请强制执行的，违反否定。 | `art54_spec_none`, `art54_spec_some`, `art54_boundaries`, `art54_unknown_boundaries`, `art54_spec_some_lt`, `art54_spec_some_ge`, `art54_iff`, `art54_negated_iff`, `art54_undetermined_iff` |

第 25 条第 3 款关于检测、检验、检疫或者技术鉴定期间不计入查封、扣押期间的规则，已按扣除后的 `seizureDays` 计期体现；该款关于检测、检验、检疫或者技术鉴定期间应当明确、书面告知当事人以及费用由行政机关承担的义务不在本专题模型范围。第 29 条第 1 款关于冻结主体权限及不得委托的义务不在本专题模型范围。第 53 条关于行政机关无行政强制执行权及期限届满之日起三个月内申请的规定、有管辖权法院的选择以及执行协议、执行和解，不在本模型展开。

各项结论区分成立、不成立和待核。例如延长决定未书面告知成立而是否及时待核时，违反义务仍可能成立；超过三十日而延期批准情况待核时，违法性待核。两项均否只排除对应的违法事由，不审查其他违法情形。

### 示例

- E1：`seizureDays = some 45`，`lawfulExtension = .established`（已依法批准延长且延长期限不超过三十日），`legalOtherProvision = .negated` ⇒ 第 25 条第 1 款违法性否定。
- E2：`seizureDays = some 31`，`lawfulExtension = .negated`，`legalOtherProvision = .negated` ⇒ 第 25 条第 1 款违法成立。
- E3：`extensionDecisionMade = .established`，`timelyWrittenNotice = .negated`，`reasonsStated = .negated` ⇒ 第 25 条第 2 款违反义务成立。
- E4：`appliedToCourt = .established`，`demandServed = .established`，`daysAfterDemand = some 9`，`stillNotPerformed = .established` ⇒ 第 54 条违反成立。
- E5：`principalAmount = some 10000`，`surchargeAmount = some 12000` ⇒ 第 45 条第 2 款违法成立。

### 反例

- S1：`seizureDays = some 30` ⇒ 第 25 条第 1 款违法性否定（未超过三十日，无需延长）。
- S2：`appliedToCourt = .established`，`demandServed = .established`，`daysAfterDemand = some 10`，`stillNotPerformed = .established` ⇒ 第 54 条违反否定（催告书送达满十日且仍未履行，程序要件满足）。
- S3：`appliedToCourt = .negated`，其余任取 ⇒ 第 54 条违反否定（未申请人民法院强制执行，不触发该程序要件）。
- S4：`amountProportionate = .established`，`alreadyFrozenByOther = .negated`，`frozeAgain = .negated` ⇒ 第 29 条第 2 款违法否定。
- S5：`extensionDecisionMade = .negated` ⇒ 第 25 条第 2 款义务与违反均否定。

三态说明：模型对每项事实取成立、否定、待核三值。`seizureDays = none`、`freezeDays = none`、`daysAfterDemand = none`、`principalAmount` 或 `surchargeAmount` 为 `none` 时对应结论待核；部分要件已足以确定结论时（如延长决定未作出），即使其他事实待核，义务仍否定。
