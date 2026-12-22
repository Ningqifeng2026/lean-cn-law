## When is a reconsideration application filed after sixty days, deemed accepted because the review period expired without a non-acceptance decision, or deemed abandoned for failing to supplement?

The [Administrative Reconsideration Law of the PRC](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/fgs/art/2023/art_70518816df484be18f6b38fa295750bb.html) (cn_04_036, revised on 2023-09-01 and effective on 2024-01-01), Articles 20(1), 30(3), 31(2)-(3) and 62. This topic examines the sixty-day filing period, deemed acceptance where the review period expires without a non-acceptance decision, deemed abandonment where a correction is not submitted without justified reason, and the sixty-day ordinary procedure time limit (extendable by at most thirty days upon approval) and thirty-day simplified procedure time limit.

Module `CnLaw.Semantics.Administrative.Reconsideration.FilingAndDecisionDeadlines`, namespace `CnLaw.Semantics.Administrative.Reconsideration.FilingAndDecisionDeadlines`.

An applicant files on the sixty-first day after learning of the administrative act, claiming another law sets a longer filing period. The reconsideration organ's review period expires without a non-acceptance decision. In another case, an applicant receives a correction notice but does not submit within ten days and offers no justified reason. The filing period, deemed acceptance and loss of the application need to be checked separately.

| Provision | Facts and result | Theorem |
|---|---|---|
| Article 20(1) · sixty-day filing period | If the days from learning of the act to filing (`filingDays`) do not exceed sixty, filing within the statutory period is established; beyond sixty days, it is established only where the statutory filing period exceeds sixty days and the application was filed within that longer period (`longerStatutoryPeriodAndTimely`); negated if that fact is negated, unresolved if unresolved; `filingDays = none` is unresolved. | `art20_filing_spec_none`, `art20_filing_spec_some`, `art20_filing_iff`, `art20_filing_negated_iff`, `art20_filing_undetermined_iff`, `art20_filing_boundaries`, `art20_filing_unknown_boundaries` |
| Article 30(3) · deemed acceptance after review period | Where the review period has expired (`reviewPeriodExpired`) and no non-acceptance decision was made (`nonAcceptanceDecisionMade` negated), deemed acceptance is established; before expiry it is not; a non-acceptance decision negates it; unresolved inputs follow the applicable conditions. | `art30_deemed_acceptance_iff`, `art30_deemed_acceptance_negated_iff`, `art30_deemed_acceptance_undetermined_iff`, `art30_deemed_acceptance_boundaries`, `art30_deemed_acceptance_unknown_boundaries` |
| Article 31(2)-(3) · deemed abandonment for failure to supplement | Where a correction notice was received (`correctionNoticeReceived`), no supplement was submitted within ten days (`correctionSubmittedInTime` negated), and there is no justified reason or extended period (`extendedOrJustifiedReason` negated), abandonment is established; absence of notice, timely submission, or justified reason/extension negates it. | `art31_deemed_abandonment_iff`, `art31_deemed_abandonment_negated_iff`, `art31_deemed_abandonment_undetermined_iff`, `art31_deemed_abandonment_boundaries`, `art31_deemed_abandonment_unknown_boundaries` |
| Article 62(1) · ordinary procedure time limit | If the days from acceptance to decision (`decisionDays`) exceed the statutory baseline (`shorterStatutoryLimitDays = none` means sixty days; `some m` means a statutory period of `m` days shorter than sixty), only an extension approved by the head of the reconsideration organ, not exceeding thirty days, and notified to the parties in writing (`lawfulExtension`) excludes unlawfulness; within the baseline is lawful; `decisionDays = none` is unresolved. | `art62_ordinary_spec_none`, `art62_ordinary_spec_some`, `art62_ordinary_iff`, `art62_ordinary_negated_iff`, `art62_ordinary_undetermined_iff`, `art62_ordinary_boundaries`, `art62_ordinary_unknown_boundaries` |
| Article 62(2) · simplified procedure time limit | If the days from acceptance to decision (`decisionDays`) exceed thirty, a violation is established; within thirty days it is negated; `decisionDays = none` is unresolved. This paragraph has no extension. | `art62_simplified_spec_none`, `art62_simplified_spec_some`, `art62_simplified_iff`, `art62_simplified_negated_iff`, `art62_simplified_undetermined_iff`, `art62_simplified_boundaries`, `art62_simplified_unknown_boundaries` |

Article 20(2) on the continuation of the period after an obstacle is removed for force majeure or other justified reasons, and Article 20(3) on the one-year cap where the right to reconsideration, the reconsideration organ and the filing period were not notified, are outside these models. Article 30(1) on review within five days, Article 30(2) on stating reasons for non-acceptance and notifying the competent organ, Article 31(1) on written correction notice within five days listing items at once, and Article 31(3) on processing supplemented materials under Article 30 are outside these models. `shorterStatutoryLimitDays` in Article 62(1) is provided only where a law sets a reconsideration period shorter than sixty days (counted in days); otherwise `none` applies sixty days.

Each conclusion distinguishes established, negated and unresolved. For example, where more than sixty days passed and the longer-period fact is unresolved, whether the application was timely is unresolved; where the review period has expired but whether a non-acceptance decision was made is unresolved, deemed acceptance is unresolved.

### Examples

- E1: `filingDays = some 60`, others arbitrary ⇒ Article 20(1) timely filing established.
- E2: `filingDays = some 61`, `longerStatutoryPeriodAndTimely = .established` ⇒ Article 20(1) established.
- E3: `filingDays = some 61`, `longerStatutoryPeriodAndTimely = .negated` ⇒ Article 20(1) negated.
- E4: `reviewPeriodExpired = .established`, `nonAcceptanceDecisionMade = .negated` ⇒ Article 30(3) deemed acceptance established.
- E5: `correctionNoticeReceived = .established`, `correctionSubmittedInTime = .negated`, `extendedOrJustifiedReason = .negated` ⇒ Article 31(2)-(3) deemed abandonment established.
- E6: `decisionDays = some 61`, `shorterStatutoryLimitDays = none`, `lawfulExtension = .negated` ⇒ Article 62(1) violation established.
- E7: `decisionDays = some 30`, `shorterStatutoryLimitDays = some 30`, `lawfulExtension = .negated` ⇒ Article 62(1) violation negated.
- E8: `decisionDays = some 31` ⇒ Article 62(2) violation established.

### Counterexamples

- S1: `reviewPeriodExpired = .established`, `nonAcceptanceDecisionMade = .established` ⇒ Article 30(3) deemed acceptance negated (non-acceptance decision made).
- S2: `correctionNoticeReceived = .established`, `correctionSubmittedInTime = .established`, `extendedOrJustifiedReason = .negated` ⇒ Article 31 deemed abandonment negated (supplement submitted within ten days).
- S3: `correctionNoticeReceived = .negated`, others arbitrary ⇒ Article 31 deemed abandonment negated (no correction notice received).
- S4: `decisionDays = some 90`, `shorterStatutoryLimitDays = none`, `lawfulExtension = .established` ⇒ Article 62(1) violation negated (extension approved, not exceeding thirty days and notified in writing).
- S5: `decisionDays = some 30` ⇒ Article 62(2) violation negated (not exceeding thirty days).

Three-valued explanation: where a day count is `none` or a corresponding fact is unresolved, the conclusion is unresolved under strong Kleene three-valued logic; where some requirement already determines the result (for example, the review period has not expired), deemed acceptance is negated even if other facts are unresolved.
