## 强制性标准文本未免费公开、推荐性标准技术要求低于强制性国家标准、利用标准排除限制竞争、不符合强制性标准仍生产销售、标准超过五年未复审、未要求说明情况并限期改正，何时违反《标准化法》？

[《中华人民共和国标准化法》](https://www.gov.cn/xinwen/2017-11/05/content_5237326.htm)（cn_05_007）于 2017-11-04 修订，2018-01-01 起施行。本专题审查强制性标准文本免费向社会公开义务、推荐性等标准技术要求不得低于强制性国家标准相关技术要求的底线、禁止利用标准实施妨碍商品服务自由流通等排除限制竞争行为、不符合强制性标准的产品服务禁止生产销售进口提供、标准复审周期一般不超过五年，以及国务院标准化行政主管部门对未编号、未复审或者未备案部门要求说明情况并限期改正的义务。

模块 `CnLaw.Semantics.Economic.MarketDuties.StandardsFormulationAndAdoption`，命名空间 `CnLaw.Semantics.Economic.MarketDuties.StandardsFormulationAndAdoption`。

某国务院有关部门制定的强制性标准文本仅向内部发行；某团体标准的技术要求低于相应强制性国家标准；某行业协会利用标准限制外地商品进入本地市场；某企业生产不符合强制性标准的产品并对外销售；某部门制定的标准发布六年后仍未复审；某地方标准化行政主管部门未依法备案标准而国务院标准化行政主管部门未要求其说明情况或未限期改正。各条义务的适用前提、履行要件与期限需要逐条核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 17 条 | 制定强制性标准（`mandatoryStandardAdopted`）时，免费向社会公开标准文本的义务成立；义务成立而文本未向社会公开（`textPubliclyAvailable` 被否定）或者未免费公开（`freeOfCharge` 被否定）的，违反成立；两项均履行时否定；未制定强制性标准时不设义务。 | `art17_publication_duty_iff`, `art17_publication_duty_negated_iff`, `art17_publication_duty_undetermined_iff`, `art17_publication_violation_iff`, `art17_publication_violation_negated_iff`, `art17_publication_violation_undetermined_iff` |
| 第 21 条第 1 款 | 制定推荐性国家标准、行业标准、地方标准、团体标准或者企业标准（`standardAdopted`）且技术要求低于强制性国家标准相关技术要求（`belowMandatoryTechnicalRequirement`）的，违反成立；未制定相关标准或者不低于的，否定。 | `art21_below_mandatory_iff`, `art21_below_mandatory_negated_iff`, `art21_below_mandatory_undetermined_iff`, `art21_below_mandatory_boundaries`, `art21_below_mandatory_unknown_boundaries` |
| 第 22 条第 2 款 | 利用标准（`usedStandard`）妨碍商品、服务自由流通（`hinderedFreeCirculation`）或者排除、限制市场竞争（`excludedOrRestrictedCompetition`）的，违反禁止成立；未利用标准、或者两者均否定的，否定。 | `art22_anti_competition_iff`, `art22_anti_competition_negated_iff`, `art22_anti_competition_undetermined_iff`, `art22_anti_competition_boundaries`, `art22_anti_competition_unknown_boundaries` |
| 第 25 条 | 生产、销售、进口或者提供产品、服务（`producedSoldImportedOrProvided`）且不符合强制性标准（`conformsToMandatoryStandard` 被否定）的，违反禁止成立；不存在相关生产经营行为或者符合强制性标准的，否定。 | `art25_nonconforming_iff`, `art25_nonconforming_negated_iff`, `art25_nonconforming_undetermined_iff`, `art25_nonconforming_boundaries`, `art25_nonconforming_unknown_boundaries` |
| 第 29 条第 2 款 | 标准制定部门对已制定标准（`standardAdopted`）超过五年未复审（`yearsSinceReview` 大于 5）的，违反复审周期要求成立；五年以内的不成立；年数未核定（none）且已制定标准的未定；未制定标准的不成立。 | `art29_review_overdue_spec_none`, `art29_review_overdue_spec_some`, `art29_review_overdue_spec_some_true`, `art29_review_overdue_spec_some_false`, `art29_review_overdue_iff`, `art29_review_overdue_negated_iff`, `art29_review_overdue_undetermined_iff`, `art29_review_overdue_boundaries`, `art29_review_overdue_unknown_boundaries` |
| 第 34 条 | 国务院有关行政主管部门、设区的市级以上地方人民政府标准化行政主管部门未依法编号、复审或者备案（`failedToNumberReviewOrFile`）时，国务院标准化行政主管部门要求说明情况（`requiredExplanation`）并限期改正（`setCorrectionDeadline`）的义务成立；义务成立而任一项未履行的，违反成立；两项均履行时否定；不存在相关情形的不设义务。 | `art34_correction_duty_iff`, `art34_correction_duty_negated_iff`, `art34_correction_duty_undetermined_iff`, `art34_correction_violation_iff`, `art34_correction_violation_negated_iff`, `art34_correction_violation_undetermined_iff` |

第 2 条标准的定义与分类、第 10 条强制性国家标准的制定与国家标准的立项审查、第 12 条行业标准制定与备案、第 17 条后半句推荐性标准文本免费公开的推动性规定、第 21 条第 2 款鼓励制定高于推荐性标准的团体标准和企业标准、第 22 条第 1 款制定标准的原则、第 29 条第 1 款强制性标准实施情况统计分析报告制度、第 29 条第 2 款建立信息反馈评估机制以及复审后修订或者废止、第 35 条至第 38 条监督检查与法律责任，不在本专题模型范围。标准编号、复审与备案的具体程序依照配套法规、规章执行，不在本模型展开。

各项结论区分成立、不成立和待核。例如强制性标准文本未向社会公开成立而是否免费待核，第 17 条违反已经成立；产品是否符合强制性标准待核且存在生产销售行为时，第 25 条违反待核；标准发布六年成立而是否已复审待核时，第 29 条复审周期违反待核；未编号、未复审或者未备案成立而是否要求说明情况待核时，第 34 条违反待核。

### 示例

- E1：`mandatoryStandardAdopted = .established`，`textPubliclyAvailable = .negated`，`freeOfCharge = .established` ⇒ 第 17 条违反成立。
- E2：`standardAdopted = .established`，`belowMandatoryTechnicalRequirement = .established` ⇒ 第 21 条第 1 款违反成立。
- E3：`usedStandard = .established`，`hinderedFreeCirculation = .established`，`excludedOrRestrictedCompetition = .negated` ⇒ 第 22 条第 2 款违反成立。
- E4：`producedSoldImportedOrProvided = .established`，`conformsToMandatoryStandard = .negated` ⇒ 第 25 条违反成立。
- E5：`standardAdopted = .established`，`yearsSinceReview = some 6` ⇒ 第 29 条第 2 款复审周期违反成立。
- E6：`failedToNumberReviewOrFile = .established`，`requiredExplanation = .negated`，`setCorrectionDeadline = .established` ⇒ 第 34 条违反成立。

### 反例

- S1：`mandatoryStandardAdopted = .negated`，其余任取 ⇒ 第 17 条义务与违反均否定（未制定强制性标准）。
- S2：`producedSoldImportedOrProvided = .established`，`conformsToMandatoryStandard = .established` ⇒ 第 25 条违反否定（产品、服务符合强制性标准）。
- S3：`standardAdopted = .established`，`yearsSinceReview = some 5` ⇒ 第 29 条第 2 款违反否定（五年以内已复审或者尚未超过五年）。
- S4：`failedToNumberReviewOrFile = .negated`，其余任取 ⇒ 第 34 条义务与违反均否定（不存在未编号、未复审或者未备案情形）。

三态说明：事实取成立、否定、待核三值。当义务触发事实被明确否定时（未制定强制性标准、未开展生产经营活动、不存在未编号复审备案情形），义务与违反均直接否定；触发事实成立而部分履行要件待核且其余要件未被明确否定时，违反结论待核；任一行使要件被明确否定且触发事实成立时，违反已经成立；期限超过五年成立而是否已复审待核时，结论待核。
