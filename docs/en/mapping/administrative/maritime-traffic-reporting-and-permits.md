## When does a failure to immediately report a distress at sea to the maritime search and rescue centre, or concealment or false reporting of the distress, violate the Maritime Traffic Safety Law?

The [Maritime Traffic Safety Law of the PRC](https://flk.npc.gov.cn/) (cn_04_005) was revised on 2021-04-29 and took effect on 2021-09-01. This topic examines Article 72(1): where a ship, offshore facility, aircraft or person is in distress at sea, it shall immediately report to the maritime search and rescue centre and shall not conceal or falsely report the distress.

Module `CnLaw.Semantics.Administrative.MaritimeTraffic.ReportingAndPermits`, namespace `CnLaw.Semantics.Administrative.MaritimeTraffic.ReportingAndPermits`.

A ship in distress at sea fails to immediately report to the maritime search and rescue centre, or later conceals or falsely reports the distress; in another case a ship was definitely not in distress but another person reported a distress. The combinations of the distress fact, immediate reporting and concealment or false reporting need to be checked one by one.

| Provision | Facts and result | Theorem |
|---|---|---|
| Article 72(1) | Where a ship, offshore facility, aircraft or person is in distress at sea (`inDistress`) and fails to immediately report to the maritime search and rescue centre (`immediatelyReported` negated), or where the distress is concealed or falsely reported (`concealedOrMisreported`), a violation is established; where immediate reporting is made and there is no concealment or false reporting, it is negated; where there is no definite negation but items remain unverified, the result is undetermined. | `art72_distress_reporting_iff`, `art72_distress_reporting_negated_iff`, `art72_distress_reporting_undetermined_iff`, `art72_distress_reporting_boundaries`, `art72_distress_reporting_unknown_boundaries` |

Article 72(2) on mistaken distress alerts and removing their effect, and Article 72(3) on reports of distress by other units or individuals, are outside this topic's models. The detailed reporting methods and receiving platforms are not developed here.

Each conclusion distinguishes established, negated and undetermined. For example, where being in distress is definitely negated, concealment of distress is undetermined and failure to immediately report is definitely negated, the Article 72(1) violation is negated; where being in distress and failure to immediately report are definitely established, or concealment or false reporting is definitely established, the violation is established even if other facts remain undetermined.

### Examples

- E1: `inDistress = .established`, `immediatelyReported = .negated`, `concealedOrMisreported = .negated` ⇒ Article 72(1) violation established.
- E2: `inDistress = .negated`, `immediatelyReported = .negated`, `concealedOrMisreported = .established` ⇒ Article 72(1) violation established (concealment or false reporting of the distress).
- E3: `inDistress = .established`, `immediatelyReported = .undetermined`, `concealedOrMisreported = .undetermined` ⇒ Article 72(1) violation undetermined.

### Counterexamples

- S1: `inDistress = .established`, `immediatelyReported = .established`, `concealedOrMisreported = .negated` ⇒ Article 72(1) violation negated (immediate report made and no concealment or false reporting).
- S2: `inDistress = .negated`, `immediatelyReported = .negated`, `concealedOrMisreported = .negated` ⇒ Article 72(1) violation negated (no distress and no concealment or false reporting).

Three-valued explanation: each fact takes one of three values: established, negated or undetermined. Under Article 72(1), where being in distress and failure to immediately report is definitely established, or concealment or false reporting is definitely established, the violation is established even if other facts remain undetermined; where immediate reporting is definitely negated, being in distress is definitely negated and concealment or false reporting is definitely negated, the violation is negated; in other cases the result is undetermined.
