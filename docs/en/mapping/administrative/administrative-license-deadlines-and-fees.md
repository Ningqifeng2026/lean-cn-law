## When is a renewal application filed later than thirty days before expiry, no decision made before expiry, or a fee charged for licensing or for application form texts unlawful?

The [Administrative Licensing Law of the PRC](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/tzsbs/art/2023/art_3f97055b34d241dbaba5d4a81757901f.html) (cn_04_043) is modeled in the text amended and effective on 2019-04-23. This topic examines the thirty-day advance application window and deemed approval for renewals, and the prohibition on charging fees for administrative licensing and for application form texts.

Module `CnLaw.Semantics.Administrative.Licensing.DeadlinesAndFees`, namespace `CnLaw.Semantics.Administrative.Licensing.DeadlinesAndFees`.

A licensee files for renewal twenty days before expiry. An agency makes no decision on renewal before the licence expires. Another agency charges a fee when conducting licensing or charges a fee for providing application form texts. The starting points, exceptions and notice duties of each provision need to be checked separately.

| Provision | Facts and result | Theorem |
|---|---|---|
| Article 50(1) · renewal application thirty days in advance | If the days between the renewal application and expiry (`daysBeforeExpiry`) are fewer than thirty, only another provision of law, regulation or rule (`otherProvision`) excludes unlawfulness; an application at least thirty days before expiry is lawful; `daysBeforeExpiry = none` is unresolved. | `art50_renewal_window_spec_none`, `art50_renewal_window_spec_some`, `art50_renewal_window_iff`, `art50_renewal_window_negated_iff`, `art50_renewal_window_undetermined_iff`, `art50_renewal_window_boundaries`, `art50_renewal_window_unknown_boundaries` |
| Article 50(2) · deemed approval on delay | Where a renewal application has been made (`appliedForRenewal`), expiry has passed (`expiryPassed`), and no decision was made before expiry (`decisionBeforeExpiry` negated), deemed approval is established; where a decision was made before expiry, deemed approval is negated; unresolved inputs follow the applicable conditions. | `art50_deemed_renewal_iff`, `art50_deemed_renewal_negated_iff`, `art50_deemed_renewal_undetermined_iff`, `art50_deemed_renewal_boundaries`, `art50_deemed_renewal_unknown_boundaries` |
| Article 58(1) · no fees for licensing and supervision | Charging a fee (`feeCharged`) without a provision of law or administrative regulation (`lawOrAdminRegBasis` negated) establishes a violation; a lawful basis negates it; no fee negates it; unresolved inputs follow the applicable conditions. | `art58_general_fee_iff`, `art58_general_fee_negated_iff`, `art58_general_fee_undetermined_iff`, `art58_general_fee_boundaries`, `art58_general_fee_unknown_boundaries` |
| Article 58(2) · no fee for application form texts | Providing an application form text (`providesFormatText`) and charging a fee for it (`formatTextFeeCharged`) establishes a violation; not providing the text or not charging for it negates it; where neither element is definitely negated and some element is unresolved, the result is unresolved. This paragraph has no other-law exception. | `art58_format_text_iff`, `art58_format_text_negated_iff`, `art58_format_text_undetermined_iff`, `art58_format_text_boundaries`, `art58_format_text_unknown_boundaries` |

Article 59 on turning fees over to the State treasury, the prohibition on withholding, misappropriating, privately dividing or covertly dividing fees, and treasury refunds is outside this topic's models.

Each conclusion distinguishes established, negated and unresolved. For example, where expiry has passed and whether a decision was made is unresolved, whether renewal is deemed approved is unresolved; where a fee is confirmed and the statutory basis is unresolved, unlawfulness is unresolved.

### Examples

- E1: `daysBeforeExpiry = some 20`, `otherProvision = .negated` ⇒ Article 50(1) violation established.
- E2: `appliedForRenewal = .established`, `decisionBeforeExpiry = .negated`, `expiryPassed = .established` ⇒ Article 50(2) deemed approval established.
- E3: `feeCharged = .established`, `lawOrAdminRegBasis = .negated` ⇒ Article 58(1) violation established.
- E4: `providesFormatText = .established`, `formatTextFeeCharged = .established` ⇒ Article 58(2) violation established.
- E5: `daysBeforeExpiry = some 20`, `otherProvision = .undetermined` ⇒ Article 50(1) unlawfulness unresolved.
- E6: `providesFormatText = .established`, `formatTextFeeCharged = .undetermined` ⇒ Article 58(2) unlawfulness unresolved.

### Counterexamples

- S1: `daysBeforeExpiry = some 30` ⇒ Article 50(1) violation negated (applied thirty days in advance).
- S2: `appliedForRenewal = .established`, `decisionBeforeExpiry = .established`, `expiryPassed = .established` ⇒ Article 50(2) deemed approval negated (decision made before expiry).
- S3: `feeCharged = .established`, `lawOrAdminRegBasis = .established` ⇒ Article 58(1) violation negated (another provision of law or administrative regulation applies).
- S4: `providesFormatText = .established`, `formatTextFeeCharged = .negated` ⇒ Article 58(2) violation negated (no fee charged when providing the text).
- S5: `providesFormatText = .negated`, others arbitrary ⇒ Article 58(2) violation negated (no application form text provided).

Three-valued explanation: where a day count is `none` or a corresponding fact is unresolved, the conclusion is unresolved under strong Kleene three-valued logic; where some requirement already determines the result (for example, no renewal application was made), the conclusion can be negated even if other facts are unresolved.
