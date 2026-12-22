## 发现碍航情形未立即报告、进出船舶报告区未报告、特殊拖带未在开航前报告航行计划、国际航行许可超五个工作日未决定、国内航行进出港口未报告、水上水下活动未提前十个工作日报告、载运危险货物许可超二十四小时未决定、海上遇险未立即报告或者瞒报谎报、海上交通事故未及时报告，何时违反《海上交通安全法》？

[《中华人民共和国海上交通安全法》](https://flk.npc.gov.cn/)（cn_04_005）于 2021-04-29 修订，2021-09-01 起施行。本专题审查第 27 条发现助航标志或者导航设施位移、损坏、灭失，妨碍海上交通安全的沉没物、漂浮物、搁浅物或者其他碍航物以及其他妨碍海上交通安全的异常情况应当立即向海事管理机构报告，第 44 条第 2 款船舶进出船舶报告区应当向海事管理机构报告船位和动态信息，第 45 条船舶载运或者拖带超长、超高、超宽、半潜的船舶、海上设施或者其他物体航行应当在开航前向海事管理机构报告航行计划，第 46 条第 1 款海事管理机构应当自受理国际航行船舶进出口岸许可申请之日起五个工作日内作出许可或者不予许可的决定，第 46 条第 3 款国内航行船舶进出港口、港外装卸站应当向海事管理机构报告航次计划、适航状态、船员配备和客货载运等情况，第 49 条可能影响海上交通安全的水上水下活动应当提前十个工作日将活动涉及的海域范围报告海事管理机构，第 64 条第 2 款海事管理机构应当自收到载运危险货物进出港口申请之时起二十四小时内作出许可或者不予许可的决定，第 72 条第 1 款船舶、海上设施、航空器及人员在海上遇险的应当立即报告海上搜救中心、不得瞒报、谎报海上险情，以及第 80 条船舶、海上设施发生海上交通事故应当及时向海事管理机构报告。

模块 `CnLaw.Semantics.Administrative.MaritimeTraffic.ReportingAndPermits`，命名空间 `CnLaw.Semantics.Administrative.MaritimeTraffic.ReportingAndPermits`。

某单位发现航标位移后未立即向海事管理机构报告；某船舶进出船舶报告区未报告船位和动态信息；某船舶拖带超宽物体航行未在开航前报告航行计划；海事管理机构受理国际航行船舶进出口岸许可申请后第六个工作日才作出决定；国内航行船舶进出港口未报告航次计划、适航状态、船员配备和客货载运情况；某水上水下活动可能影响海上交通安全但仅提前五个工作日报告海域范围；海事管理机构收到载运危险货物进出港口申请后超过二十四小时仍未作出决定；某船舶在海上遇险未立即报告海上搜救中心并瞒报险情；某船舶发生海上交通事故未及时向海事管理机构报告。各项报告义务与期限义务的构成要件需要逐条核对。

| 条款 | 事实如何影响结论 | 定理 |
|---|---|---|
| 第 27 条第 1 款 | 发现第 27 条所列碍航情形（`discoveredObstructionOrRisk`）时，立即向海事管理机构报告（`immediatelyReportedToMsa`）的义务成立；义务成立而未立即报告的，违反成立；义务成立而报告情况未定的，未定；未发现碍航情形的不设义务。 | `art27_hazard_report_duty_iff`, `art27_hazard_report_duty_negated_iff`, `art27_hazard_report_duty_undetermined_iff`, `art27_hazard_report_violation_iff`, `art27_hazard_report_violation_negated_iff`, `art27_hazard_report_violation_undetermined_iff` |
| 第 44 条第 2 款 | 船舶进出船舶报告区（`enteredOrExitedReportingArea`）时，向海事管理机构报告船位和动态信息（`reportedPositionAndDynamics`）的义务成立；义务成立而未报告的，违反成立；义务成立而报告情况未定的，未定；未进出船舶报告区的不设义务。 | `art44_reporting_area_duty_iff`, `art44_reporting_area_duty_negated_iff`, `art44_reporting_area_duty_undetermined_iff`, `art44_reporting_area_violation_iff`, `art44_reporting_area_violation_negated_iff`, `art44_reporting_area_violation_undetermined_iff` |
| 第 45 条第 1 款 | 船舶载运或者拖带超长、超高、超宽、半潜的船舶、海上设施或者其他物体航行（`specialDimensionVoyage`）时，在开航前向海事管理机构报告航行计划（`reportedVoyagePlanBeforeDeparture`）的义务成立；义务成立而未在开航前报告的，违反成立；义务成立而报告情况未定的，未定；不存在特殊尺度或者半潜航行情形的，不设义务。 | `art45_voyage_plan_duty_iff`, `art45_voyage_plan_duty_negated_iff`, `art45_voyage_plan_duty_undetermined_iff`, `art45_voyage_plan_violation_iff`, `art45_voyage_plan_violation_negated_iff`, `art45_voyage_plan_violation_undetermined_iff` |
| 第 46 条第 1 款 | 海事管理机构受理国际航行船舶进出口岸许可申请（`applicationAccepted`）后，自受理申请之日起的工作日数（`workdaysToDecision`）超过五个工作日仍未作出决定的，违反成立；五个工作日以内作出决定的不成立；工作日数未核定（none）且已受理申请的，未定；未受理申请的，不成立。 | `art46_international_permit_spec_none`, `art46_international_permit_spec_some`, `art46_international_permit_spec_some_true`, `art46_international_permit_spec_some_false`, `art46_international_permit_iff`, `art46_international_permit_negated_iff`, `art46_international_permit_undetermined_iff`, `art46_international_permit_boundaries`, `art46_international_permit_unknown_boundaries` |
| 第 46 条第 3 款 | 国内航行船舶进出港口、港外装卸站（`domesticVoyageEnteredOrExitedPort`）时，向海事管理机构报告航次计划、适航状态、船员配备和客货载运等情况（`reportedRequiredParticulars`）的义务成立；义务成立而未报告的，违反成立；义务成立而报告情况未定的，未定；未进出港口、港外装卸站的不设义务。 | `art46_domestic_report_duty_iff`, `art46_domestic_report_duty_negated_iff`, `art46_domestic_report_duty_undetermined_iff`, `art46_domestic_report_violation_iff`, `art46_domestic_report_violation_negated_iff`, `art46_domestic_report_violation_undetermined_iff` |
| 第 49 条第 1 款 | 水上水下活动可能影响海上交通安全（`activityMightAffectSafety`）的，报告之日距活动开始之日的工作日数（`workdaysInAdvance`）不足十个工作日的，违反提前十个工作日报告海域范围的义务成立；十个工作日以上的不成立；提前工作日数未核定（none）且活动可能影响海上交通安全的，未定；活动不可能影响海上交通安全的，不成立。 | `art49_advance_report_spec_none`, `art49_advance_report_spec_some`, `art49_advance_report_spec_some_true`, `art49_advance_report_spec_some_false`, `art49_advance_report_iff`, `art49_advance_report_negated_iff`, `art49_advance_report_undetermined_iff`, `art49_advance_report_boundaries`, `art49_advance_report_unknown_boundaries` |
| 第 64 条第 2 款 | 海事管理机构收到载运危险货物进出港口申请（`applicationReceived`）后，自收到申请之时起的小时数（`hoursToDecision`）超过二十四小时仍未作出决定的，违反成立；二十四小时以内作出决定的不成立；小时数未核定（none）且已收到申请的，未定；未收到申请的，不成立。 | `art64_dangerous_cargo_spec_none`, `art64_dangerous_cargo_spec_some`, `art64_dangerous_cargo_spec_some_true`, `art64_dangerous_cargo_spec_some_false`, `art64_dangerous_cargo_iff`, `art64_dangerous_cargo_negated_iff`, `art64_dangerous_cargo_undetermined_iff`, `art64_dangerous_cargo_boundaries`, `art64_dangerous_cargo_unknown_boundaries` |
| 第 72 条第 1 款 | 在海上遇险（`inDistress`）且未立即报告海上搜救中心（`immediatelyReported` 否定）的，或者瞒报、谎报海上险情（`concealedOrMisreported`）的，违反成立；立即报告且不存在瞒报、谎报的，不成立；无明确否定而仍有未核实项的，未定。 | `art72_distress_reporting_iff`, `art72_distress_reporting_negated_iff`, `art72_distress_reporting_undetermined_iff`, `art72_distress_reporting_boundaries`, `art72_distress_reporting_unknown_boundaries` |
| 第 80 条 | 船舶、海上设施发生海上交通事故（`accidentOccurred`）时，及时向海事管理机构报告（`timelyReportedToMsa`）的义务成立；义务成立而未及时报告的，违反成立；义务成立而报告情况未定的，未定；未发生海上交通事故的不设义务。 | `art80_accident_report_duty_iff`, `art80_accident_report_duty_negated_iff`, `art80_accident_report_duty_undetermined_iff`, `art80_accident_report_violation_iff`, `art80_accident_report_violation_negated_iff`, `art80_accident_report_violation_undetermined_iff` |

第 27 条向航道管理机构或者专用航标所有人通报、第 44 条第 1 款禁航区与第 3 款安全作业区等禁止作业、第 45 条特殊安全保障措施与显示信号悬挂标志及拖航检验证书、第 46 条第 2 款外国籍船舶临时进入非对外开放水域许可、第 64 条第 1 款载运危险货物条件与报告进出港和停留时间、第 64 条第 3 款定船舶定航线定货种许可及五个工作日决定期限与第 64 条第 4 款许可通报港口行政管理部门、第 72 条第 2 款误发遇险报警信号报告与消除影响及第 72 条第 3 款其他单位个人报告海上险情、第 80 条接受调查以及第 81 条至第 84 条海上交通事故调查处理与事故责任认定，不在本专题模型范围。各项报告的具体方式、报告平台与时限细化依照本法及配套规定执行，不在本模型展开。

各项结论区分成立、不成立和待核。例如发现碍航情形成立而是否立即报告待核时，第 27 条违反待核，但未立即报告明确否定时违反成立；已受理国际航行船舶进出口岸许可申请而决定所需工作日数未核定时，第 46 条第 1 款违反待核，但工作日数明确为六个工作日的违反成立；报告之日距活动开始之日明确为十个工作日的，第 49 条违反否定；在海上遇险明确否定而瞒报险情待核且未立即报告明确否定的，第 72 条第 1 款违反否定；发生海上交通事故成立而是否及时报告明确否定的，第 80 条违反成立。

### 示例

- E1：`discoveredObstructionOrRisk = .established`，`immediatelyReportedToMsa = .negated` ⇒ 第 27 条违反成立。
- E2：`enteredOrExitedReportingArea = .established`，`reportedPositionAndDynamics = .negated` ⇒ 第 44 条第 2 款违反成立。
- E3：`specialDimensionVoyage = .established`，`reportedVoyagePlanBeforeDeparture = .negated` ⇒ 第 45 条违反成立。
- E4：`applicationAccepted = .established`，`workdaysToDecision = some 6` ⇒ 第 46 条第 1 款违反成立。
- E5：`activityMightAffectSafety = .established`，`workdaysInAdvance = some 5` ⇒ 第 49 条违反成立。
- E6：`applicationReceived = .established`，`hoursToDecision = some 25` ⇒ 第 64 条第 2 款违反成立。
- E7：`inDistress = .established`，`immediatelyReported = .negated`，`concealedOrMisreported = .negated` ⇒ 第 72 条第 1 款违反成立。
- E8：`inDistress = .negated`，`immediatelyReported = .negated`，`concealedOrMisreported = .established` ⇒ 第 72 条第 1 款违反成立（瞒报、谎报海上险情）。
- E9：`accidentOccurred = .established`，`timelyReportedToMsa = .negated` ⇒ 第 80 条违反成立。

### 反例

- S1：`discoveredObstructionOrRisk = .negated`，其余任取 ⇒ 第 27 条义务与违反均否定（未发现碍航情形）。
- S2：`enteredOrExitedReportingArea = .negated`，其余任取 ⇒ 第 44 条第 2 款义务与违反均否定（未进出船舶报告区）。
- S3：`applicationAccepted = .established`，`workdaysToDecision = some 5` ⇒ 第 46 条第 1 款违反否定（五个工作日内作出决定）。
- S4：`activityMightAffectSafety = .established`，`workdaysInAdvance = some 10` ⇒ 第 49 条违反否定（提前十个工作日报告）。
- S5：`applicationReceived = .established`，`hoursToDecision = some 24` ⇒ 第 64 条第 2 款违反否定（二十四小时内作出决定）。
- S6：`inDistress = .established`，`immediatelyReported = .established`，`concealedOrMisreported = .negated` ⇒ 第 72 条第 1 款违反否定（已立即报告且无瞒报、谎报）。
- S7：`accidentOccurred = .negated`，其余任取 ⇒ 第 80 条义务与违反均否定（未发生海上交通事故）。

三态说明：事实取成立、否定、待核三值。当义务触发事实被明确否定时，义务不成立且违反直接否定；当义务触发事实成立而履行要件待核时，违反待核；当义务触发事实成立且履行要件被明确否定时，违反成立；对于期限义务，受理或者收到申请成立而期限未核定（none）时违反待核，期限明确超过法定工作日数或者小时的违反成立，期限明确在法定工作日数或者小时以内的违反否定。第 72 条第 1 款中，遇险且未立即报告明确成立或者瞒报、谎报明确成立的，即使其余事实待核，违反也已成立；立即报告明确否定且遇险明确否定、瞒报谎报明确否定的，违反否定；其余情形待核。
