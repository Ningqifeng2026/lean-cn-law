---

## 农业技术推广中未履行职责的处分边界

[《中华人民共和国农业技术推广法》](https://flk.npc.gov.cn/)（2024-04-26 施行，`cn_05_014`；官方来源：国家法律法规数据库，核对日期 2026-12-18）。固定镜像 `lexifina/china-law@8cfb75cf/法律/农业技术推广法` 所载条文与本专题引文一致。本专题只取第34、35条（各条第1款），所引原文均为该镜像中的条文本句。

模块 `CnLaw.Semantics.Economic.AgriculturalTechExtension.Liability`，命名空间 `CnLaw.Semantics.Economic.AgriculturalTechExtension.Liability`，覆盖记录见 [agricultural-extension-liability.json](../../../data/semantic_coverage/agricultural-extension-liability.json)。

| 条款 | 前提、结论与边界 | 定理 |
| --- | --- | --- |
| 34 | 各级人民政府有关部门及其工作人员未依照本法规定履行职责（`failDuty`）确认时，触发对直接负责的主管人员和其他直接责任人员依法给予处分；未履行职责明确否定即否定；未核实时未定。不判断处分种类、幅度以及“未履行职责”所违反的具体条文。 | `department_duty_discipline_iff`, `department_duty_discipline_negated_iff`, `department_duty_discipline_undetermined_iff`, `department_duty_boundaries` |
| 35 | 国家农业技术推广机构及其工作人员未依照本法规定履行职责（`failDuty`）确认时，由主管机关责令限期改正、通报批评（`rectification`）并对直接负责的主管人员和其他直接责任人员依法给予处分（`discipline`）；未履行职责明确否定即否定；未核实时未定。不判断主管机关、改正期限、处分种类与幅度。 | `institution_duty_rectification_iff`, `institution_duty_rectification_negated_iff`, `institution_duty_rectification_undetermined_iff`, `institution_duty_discipline_iff`, `institution_duty_discipline_negated_iff`, `institution_duty_discipline_undetermined_iff`, `institution_duty_boundaries` |

第34条与第35条按未履行职责的主体区分（各级人民政府有关部门及其工作人员 / 国家农业技术推广机构及其工作人员），互不吸收。第35条的责令限期改正、通报批评与处分在同一行为要件下并列，未再区分程序先后。不判断处分种类、幅度与管辖。

三态取值说明：明确确认（是）为 `.established`，明确否定（否）为 `.negated`，未核实为 `.undetermined`。条文中的“任一”“全部”按强三值逻辑处理：合取中出现明确否定即为否定，析取中出现明确确认即为确认；“未定”只保留在没有明确否定（合取）或没有明确确认（析取）而仍有未核实项的格子。上述各条的 `*_negated_iff`、`*_undetermined_iff` 与 `*_boundaries` 定理逐格给出三态分界与具体取值锁定。

条文抽取结果与模型的独立对照、法学复核均待开展。
