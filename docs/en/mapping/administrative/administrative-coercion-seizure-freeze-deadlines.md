## When do seizure, detention and freeze exceed thirty days, does a surcharge exceeding the principal violate the law, and when is a court enforcement application unlawful without a ten-day demand?

The [Administrative Compulsion Law of the PRC](https://www.samr.gov.cn/zw/zfxxgk/fdzdgknr/bgt/art/2025/art_c5b6bfc45a5e45ca91b4a1ad2a1d2d93.html) (cn_04_057) was adopted on 2011-06-30 and took effect on 2012-01-01. This topic examines the time limits for seizure, detention and freeze, the written-notice duties, the cap on additional fines and late fees, and the demand prerequisite for applying to a people's court for enforcement.

Module `CnLaw.Semantics.Administrative.Enforcement.SeizureFreezeDeadlines`, namespace `CnLaw.Semantics.Administrative.Enforcement.SeizureFreezeDeadlines`.

An agency has seized property for more than thirty days and claims approval to extend, but the extension was given only orally and without reasons. In another case, deposits were frozen for thirty days without either a disposition decision or a decision to lift the freeze. In a third case, the agency applied to the court on the ninth day after the demand notice was served. The time limits, notice duties and procedural requirements of each paragraph need to be checked separately.

| Provision | Facts and result | Theorem |
|---|---|---|
| Article 25(1) | If `seizureDays` is `none` (unverified), legality is unresolved; up to thirty days is directly lawful; beyond thirty days, only a lawfully approved extension not exceeding thirty days (`lawfulExtension`) or a provision of law or administrative regulation otherwise providing (`lawfulOtherProvision`) excludes unlawfulness, otherwise a violation is established. | `art25_seizure_iff` |
| Article 25(2) | Where a decision to extend seizure or detention is made, the duty to give timely written notice with reasons arises; a definite failure of timeliness, written form or reasons establishes a violation; with no extension decision, no such duty arises. | `art25_extension_notice_violation_iff` |
| Article 29(2) | Where the frozen amount is not proportionate to the amount involved in the unlawful act (`amountProportionate` negated), a violation is established; where assets already lawfully frozen by another state organ (`alreadyFrozenByOther`) are frozen again (`frozeAgain`), a violation is established; ruling out both excludes violation. | `art29_freeze_iff` |
| Article 32(1) | A disposition decision or a decision to lift the freeze must be made within thirty days of the freeze; beyond thirty days, only a lawfully approved extension not exceeding thirty days (`lawfulExtension`) or another provision of law (`otherLawProvision`) excludes unlawfulness; `freezeDays = none` leaves legality unresolved. | `art32_freeze_iff` |
| Article 32(2) | Where a decision to extend the freeze is made, the duty to give the party timely written notice with reasons arises; a definite failure of timeliness, written form or reasons establishes a violation; with no extension decision, no such duty arises. | `art32_extension_notice_violation_iff` |
| Article 45(1) | Where an additional fine or late fee is imposed according to law, its standard must be notified to the party; failure to notify establishes a violation of the notice duty; where no additional fine or late fee is imposed, no such duty arises. | `art45_notice_violation_iff` |
| Article 45(2) | Where the amount of the additional fine or late fee (`surchargeAmount`) exceeds the amount of the monetary payment obligation (`principalAmount`), a violation is established; if not exceeded, no violation; if either amount is unverified, unresolved. | `art45_surcharge_iff` |
| Article 54 | Before applying to the court, the agency must demand performance and serve the demand notice (`demandServed`), at least ten days must have passed since service (`daysAfterDemand`), and the party must still not have performed (`stillNotPerformed`); a definite failure of any requirement establishes a violation; all three confirmed means the application meets the procedural requirements, so no violation; no application means no violation. | `art54_iff` |

The rule in Article 25(3) that the period for testing, inspection, quarantine or technical appraisal is excluded from the seizure/detention period is reflected by computing `seizureDays` after that deduction; the duties in that paragraph to make the period definite, to notify the party in writing, and to bear the costs are outside this topic's models. Article 29(1) on who may freeze and the prohibition on delegation is outside these models. Article 53 on agencies without enforcement power and the three-month application period, the choice of competent court, and enforcement agreements or settlement are not covered here.

Each conclusion distinguishes established, negated and unresolved. For example, where failure to give written notice of an extension is established while timeliness is unresolved, a violation can still be established; where the thirty-day limit is exceeded while approval of the extension is unresolved, legality is unresolved. Ruling out both conditions only excludes the corresponding ground of unlawfulness; other unlawful circumstances are not examined.

### Examples

- E1: `seizureDays = some 45`, `lawfulExtension = .established` (a lawful extension not exceeding thirty days), `legalOtherProvision = .negated` ⇒ Article 25(1) violation negated.
- E2: `seizureDays = some 31`, `lawfulExtension = .negated`, `legalOtherProvision = .negated` ⇒ Article 25(1) violation established.
- E3: `extensionDecisionMade = .established`, `timelyWrittenNotice = .negated`, `reasonsStated = .negated` ⇒ Article 25(2) violation established.
- E4: `appliedToCourt = .established`, `demandServed = .established`, `daysAfterDemand = some 9`, `stillNotPerformed = .established` ⇒ Article 54 violation established.
- E5: `principalAmount = some 10000`, `surchargeAmount = some 12000` ⇒ Article 45(2) violation established.

### Counterexamples

- S1: `seizureDays = some 30` ⇒ Article 25(1) violation negated (not exceeding thirty days, no extension needed).
- S2: `appliedToCourt = .established`, `demandServed = .established`, `daysAfterDemand = some 10`, `stillNotPerformed = .established` ⇒ Article 54 violation negated (notice served at least ten days ago and still unperformed, procedural requirements met).
- S3: `appliedToCourt = .negated`, with the others arbitrary ⇒ Article 54 violation negated (no application to the court, so the procedural requirement is not triggered).
- S4: `amountProportionate = .established`, `alreadyFrozenByOther = .negated`, `frozeAgain = .negated` ⇒ Article 29(2) violation negated.
- S5: `extensionDecisionMade = .negated` ⇒ Article 25(2) duty and violation both negated.

Three-valued explanation: each fact is established, negated or unresolved. Where `seizureDays = none`, `freezeDays = none`, `daysAfterDemand = none`, or either amount is `none`, the corresponding conclusion is unresolved; where some requirement already determines the result (for example, no extension decision was made), the duty is negated even if other facts are unresolved.
