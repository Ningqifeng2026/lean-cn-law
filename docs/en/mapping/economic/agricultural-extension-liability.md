---

## Sanction boundaries for failure to perform duties in agricultural technology extension

[Agricultural Technology Extension Law of the People's Republic of China](https://flk.npc.gov.cn/) (effective 2024-04-26, `cn_05_014`; official source: National Database of Laws and Regulations, checked 2026-12-18). The articles carried by the pinned mirror `lexifina/china-law@8cfb75cf/法律/农业技术推广法` agree with the quotations of this topic. The topic covers only Articles 34 and 35 (paragraph 1 of each); all quotations are the article text of that mirror.

Module `CnLaw.Semantics.Economic.AgriculturalTechExtension.Liability`, namespace `CnLaw.Semantics.Economic.AgriculturalTechExtension.Liability`; coverage records: [agricultural-extension-liability.json](../../../../data/semantic_coverage/agricultural-extension-liability.json).

| Provision | Test, conclusion and boundaries | Theorems |
| --- | --- | --- |
| 34 | A relevant department of a people's government at any level or its staff fails to perform duties under this Law (`failDuty`): a confirmation triggers a sanction for the directly responsible person in charge and other directly responsible persons; a definite negation of the failure negates it; an unresolved failure leaves it unresolved. The type and severity of the sanction and the specific provision breached are not judged. | `department_duty_discipline_iff`, `department_duty_discipline_negated_iff`, `department_duty_discipline_undetermined_iff`, `department_duty_boundaries` |
| 35 | A State agricultural technology extension institution or its staff fails to perform duties under this Law (`failDuty`): a confirmation triggers an order by the competent authority to rectify within a time limit and a public criticism (`rectification`), and a sanction for the directly responsible person in charge and other directly responsible persons (`discipline`); a definite negation of the failure negates it; an unresolved failure leaves it unresolved. The competent authority, the rectification period and the type and severity of the sanction are not judged. | `institution_duty_rectification_iff`, `institution_duty_rectification_negated_iff`, `institution_duty_rectification_undetermined_iff`, `institution_duty_discipline_iff`, `institution_duty_discipline_negated_iff`, `institution_duty_discipline_undetermined_iff`, `institution_duty_boundaries` |

Articles 34 and 35 split by the subject that failed to perform duties (relevant departments of people's governments and their staff / State agricultural technology extension institutions and their staff) and do not absorb each other. Under Article 35 the order to rectify, the public criticism and the sanction stand side by side on the same conduct element without a further procedural sequence. The type, severity and jurisdiction of sanctions are not judged.

Three-valued reading: definite confirmation (yes) is `.established`, definite negation (no) is `.negated`, and unresolved is `.undetermined`. “Any” and “all” in the provisions follow strong Kleene logic: a definite negation in a conjunction negates it, a definite confirmation in a disjunction confirms it, and the unresolved cell exists only when there is no definite negation (conjunction) or no definite confirmation (disjunction) but still an unresolved item. For each article the `*_negated_iff`, `*_undetermined_iff` and `*_boundaries` theorems lock the three-valued boundary and the concrete values cell by cell.

Independent comparison with extracted rules and legal review remain pending.
