import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国海上交通安全法》：碍航情形报告、船舶报告区报告、特殊拖带航行计划报告、国际航行许可与国内航行报告期限、水上水下活动提前报告、载运危险货物许可期限、海上遇险报告与海上交通事故报告

2021 年 4 月 29 日修订，2021 年 9 月 1 日施行。全国库行政法 `cn_04_005`。

第 27 条发现助航标志位移损坏灭失、碍航物或者其他妨碍海上交通安全异常情况应当立即向海事管理机构报告；
第 44 条第 2 款船舶进出船舶报告区应当向海事管理机构报告船位和动态信息；
第 45 条船舶载运或者拖带超长、超高、超宽、半潜的船舶、海上设施或者其他物体航行应当开航前向海事管理机构报告航行计划；
第 46 条第 1 款海事管理机构应当自受理国际航行船舶进出口岸申请之日起五个工作日内作出许可或者不予许可的决定；
第 46 条第 3 款国内航行船舶进出港口、港外装卸站应当向海事管理机构报告航次计划、适航状态、船员配备和客货载运等情况；
第 49 条可能影响海上交通安全的水上水下活动应当提前十个工作日将活动涉及的海域范围报告海事管理机构；
第 64 条海事管理机构应当自收到载运危险货物进出港口申请之时起二十四小时内作出许可或者不予许可的决定；
第 72 条船舶、海上设施、航空器及人员在海上遇险的应当立即报告海上搜救中心，不得瞒报、谎报海上险情；
第 80 条船舶、海上设施发生海上交通事故应当及时向海事管理机构报告并接受调查。
-/

namespace CnLaw.Semantics.Administrative.MaritimeTraffic.ReportingAndPermits
open CnLaw CnLaw.Organization

/-- 第27条：任何单位、个人发现助航标志或者导航设施位移、损坏、灭失，有妨碍海上交通安全的沉没物、漂浮物、搁浅物或者其他碍航物，或者其他妨碍海上交通安全的异常情况的，应当立即向海事管理机构报告。 -/
@[legal_model] structure Art27HazardReportOutcome where
  /-- 发现第27条所列碍航情形时，立即向海事管理机构报告的义务成立 -/
  dutyApplies : FactStatus
  /-- 发现碍航情形而未立即向海事管理机构报告 -/
  violated : FactStatus

@[legal_model] def art27HazardReportDuty :
    LegalModel (FactStatus → FactStatus → Art27HazardReportOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_005", "2021-09-01"⟩ 27 "1"
        "任何单位、个人发现下列情形之一的，应当立即向海事管理机构报告；涉及航道管理机构职责或者专用航标的，海事管理机构应当及时通报航道管理机构或者专用航标的所有人：（一）助航标志或者导航设施位移、损坏、灭失；（二）有妨碍海上交通安全的沉没物、漂浮物、搁浅物或者其他碍航物；（三）其他妨碍海上交通安全的异常情况。"
     methods := [.literal]
     conclusion := "任何单位、个人发现第27条所列碍航情形（`discoveredObstructionOrRisk`）时，立即向海事管理机构报告（`immediatelyReportedToMsa`）的义务（`dutyApplies`）成立；义务成立而未立即报告的，违反（`violated`）成立；义务成立而报告情况未定的，未定；未发现碍航情形的，本模型不设该义务。"
     scopeNote := "只核第27条任何单位、个人发现助航标志或者导航设施位移、损坏、灭失，妨碍海上交通安全的沉没物、漂浮物、搁浅物或者其他碍航物，以及其他妨碍海上交通安全的异常情况时应当立即向海事管理机构报告的义务。海事管理机构涉及航道管理机构职责或者专用航标时向航道管理机构或者专用航标所有人通报的义务不在本模型设为义务。发现情形是否属于第27条范围、是否立即报告作为外部事实提供。"
     externalFacts := [
       "是否发现第27条所列碍航情形（`discoveredObstructionOrRisk`）",
       "是否立即向海事管理机构报告（`immediatelyReportedToMsa`）"
     ] },
   fun discoveredObstructionOrRisk immediatelyReportedToMsa =>
     let duty := discoveredObstructionOrRisk
     { dutyApplies := duty
       violated := duty.and immediatelyReportedToMsa.not }⟩

-- `discoveredObstructionOrRisk`：发现第27条所列碍航情形
-- `immediatelyReportedToMsa`：立即向海事管理机构报告

theorem art27_hazard_report_duty_iff (a b : FactStatus) :
    (art27HazardReportDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art27_hazard_report_duty_negated_iff (a b : FactStatus) :
    (art27HazardReportDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art27_hazard_report_duty_undetermined_iff (a b : FactStatus) :
    (art27HazardReportDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art27_hazard_report_violation_iff (a b : FactStatus) :
    (art27HazardReportDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art27_hazard_report_violation_negated_iff (a b : FactStatus) :
    (art27HazardReportDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art27_hazard_report_violation_undetermined_iff (a b : FactStatus) :
    (art27HazardReportDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第44条第2款：船舶进出船舶报告区，应当向海事管理机构报告船位和动态信息。 -/
@[legal_model] structure Art44ReportingAreaOutcome where
  /-- 船舶进出船舶报告区时，向海事管理机构报告船位和动态信息的义务成立 -/
  dutyApplies : FactStatus
  /-- 船舶进出船舶报告区而未向海事管理机构报告船位和动态信息 -/
  violated : FactStatus

@[legal_model] def art44ReportingAreaDuty :
    LegalModel (FactStatus → FactStatus → Art44ReportingAreaOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_005", "2021-09-01"⟩ 44 "2"
        "船舶进出船舶报告区，应当向海事管理机构报告船位和动态信息。"
     methods := [.literal]
     conclusion := "船舶进出船舶报告区（`enteredOrExitedReportingArea`）时，向海事管理机构报告船位和动态信息（`reportedPositionAndDynamics`）的义务（`dutyApplies`）成立；义务成立而未报告的，违反（`violated`）成立；义务成立而报告情况未定的，未定；未进出船舶报告区的，本模型不设该义务。"
     scopeNote := "只核第44条第2款船舶进出船舶报告区应当向海事管理机构报告船位和动态信息的义务。第44条第1款船舶不得违反规定进入或者穿越禁航区、第44条第3款安全作业区、港外锚地范围内禁止从事养殖、种植、捕捞以及其他影响海上交通安全的作业或者活动不在本模型展开。船舶报告区的范围、报告的具体方式与时限依照有关规定，不在本模型展开；是否进出报告区、是否报告作为外部事实提供。"
     externalFacts := [
       "船舶是否进出船舶报告区（`enteredOrExitedReportingArea`）",
       "是否向海事管理机构报告船位和动态信息（`reportedPositionAndDynamics`）"
     ] },
   fun enteredOrExitedReportingArea reportedPositionAndDynamics =>
     let duty := enteredOrExitedReportingArea
     { dutyApplies := duty
       violated := duty.and reportedPositionAndDynamics.not }⟩

-- `enteredOrExitedReportingArea`：船舶进出船舶报告区
-- `reportedPositionAndDynamics`：向海事管理机构报告船位和动态信息

theorem art44_reporting_area_duty_iff (a b : FactStatus) :
    (art44ReportingAreaDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art44_reporting_area_duty_negated_iff (a b : FactStatus) :
    (art44ReportingAreaDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art44_reporting_area_duty_undetermined_iff (a b : FactStatus) :
    (art44ReportingAreaDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art44_reporting_area_violation_iff (a b : FactStatus) :
    (art44ReportingAreaDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art44_reporting_area_violation_negated_iff (a b : FactStatus) :
    (art44ReportingAreaDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art44_reporting_area_violation_undetermined_iff (a b : FactStatus) :
    (art44ReportingAreaDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第45条：船舶载运或者拖带超长、超高、超宽、半潜的船舶、海上设施或者其他物体航行，应当在开航前向海事管理机构报告航行计划。 -/
@[legal_model] structure Art45VoyagePlanReportOutcome where
  /-- 载运或者拖带超长、超高、超宽、半潜对象航行时，开航前向海事管理机构报告航行计划的义务成立 -/
  dutyApplies : FactStatus
  /-- 未在开航前向海事管理机构报告航行计划 -/
  violated : FactStatus

@[legal_model] def art45VoyagePlanReportDuty :
    LegalModel (FactStatus → FactStatus → Art45VoyagePlanReportOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_005", "2021-09-01"⟩ 45 "1"
        "船舶载运或者拖带超长、超高、超宽、半潜的船舶、海上设施或者其他物体航行，应当采取拖拽部位加强、护航等特殊的安全保障措施，在开航前向海事管理机构报告航行计划，并按有关规定显示信号、悬挂标志；拖带移动式平台、浮船坞等大型海上设施的，还应当依法交验船舶检验机构出具的拖航检验证书。"
     methods := [.literal]
     conclusion := "船舶载运或者拖带超长、超高、超宽、半潜的船舶、海上设施或者其他物体航行（`specialDimensionVoyage`）时，在开航前向海事管理机构报告航行计划（`reportedVoyagePlanBeforeDeparture`）的义务（`dutyApplies`）成立；义务成立而未在开航前报告的，违反（`violated`）成立；义务成立而报告情况未定的，未定；不存在特殊尺度或者半潜航行情形的，本模型不设该义务。"
     scopeNote := "只核第45条船舶载运或者拖带超长、超高、超宽、半潜的船舶、海上设施或者其他物体航行应当在开航前向海事管理机构报告航行计划的义务。采取拖拽部位加强、护航等特殊安全保障措施，按有关规定显示信号、悬挂标志，以及拖带移动式平台、浮船坞等大型海上设施应当依法交验拖航检验证书的要求不在本模型展开。是否属于特殊尺度或者半潜航行、是否在开航前报告作为外部事实提供。"
     externalFacts := [
       "是否载运或者拖带超长、超高、超宽、半潜的船舶、海上设施或者其他物体航行（`specialDimensionVoyage`）",
       "是否在开航前向海事管理机构报告航行计划（`reportedVoyagePlanBeforeDeparture`）"
     ] },
   fun specialDimensionVoyage reportedVoyagePlanBeforeDeparture =>
     let duty := specialDimensionVoyage
     { dutyApplies := duty
       violated := duty.and reportedVoyagePlanBeforeDeparture.not }⟩

-- `specialDimensionVoyage`：载运或者拖带超长、超高、超宽、半潜的船舶、海上设施或者其他物体航行
-- `reportedVoyagePlanBeforeDeparture`：在开航前向海事管理机构报告航行计划

theorem art45_voyage_plan_duty_iff (a b : FactStatus) :
    (art45VoyagePlanReportDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art45_voyage_plan_duty_negated_iff (a b : FactStatus) :
    (art45VoyagePlanReportDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art45_voyage_plan_duty_undetermined_iff (a b : FactStatus) :
    (art45VoyagePlanReportDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art45_voyage_plan_violation_iff (a b : FactStatus) :
    (art45VoyagePlanReportDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art45_voyage_plan_violation_negated_iff (a b : FactStatus) :
    (art45VoyagePlanReportDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art45_voyage_plan_violation_undetermined_iff (a b : FactStatus) :
    (art45VoyagePlanReportDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第46条第1款：国际航行船舶进出口岸，应当依法向海事管理机构申请许可；海事管理机构应当自受理申请之日起五个工作日内作出许可或者不予许可的决定。 -/
@[legal_model] def art46InternationalPortPermitDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_005", "2021-09-01"⟩ 46 "1"
        "国际航行船舶进出口岸，应当依法向海事管理机构申请许可并接受海事管理机构及其他口岸查验机构的监督检查。海事管理机构应当自受理申请之日起五个工作日内作出许可或者不予许可的决定。"
     methods := [.literal]
     conclusion := "海事管理机构受理国际航行船舶进出口岸许可申请（`applicationAccepted`）后，自受理申请之日起的工作日数（`workdaysToDecision`）超过五个工作日仍未作出决定（即超过五个工作日）的，违反第46条第1款五个工作日内作出许可或者不予许可决定的期限义务成立；五个工作日以内作出决定的不成立；工作日数未核定（none）且已受理申请的，未定；未受理申请的，不成立。"
     scopeNote := "只核第46条第1款海事管理机构自受理国际航行船舶进出口岸许可申请之日起五个工作日内作出许可或者不予许可决定的期限义务。国际航行船舶依法申请许可并接受监督检查、外国籍船舶临时进入非对外开放水域依照国务院规定取得许可，以及第46条第3款国内航行船舶进出港口报告另设模型或者不在本模型展开。`workdaysToDecision` 为自受理申请之日起至作出决定之日止的工作日数；未核定的填 none。"
     externalFacts := [
       "海事管理机构是否受理国际航行船舶进出口岸许可申请（`applicationAccepted`）",
       "自受理申请之日起至作出决定之日止的工作日数（`workdaysToDecision`；未核定的填 none）"
     ] },
   fun applicationAccepted workdaysToDecision =>
     applicationAccepted.and (match workdaysToDecision with
       | none => .undetermined
       | some n => FactStatus.ofBool (5 < n))⟩

-- `applicationAccepted`：海事管理机构受理国际航行船舶进出口岸许可申请
-- `workdaysToDecision`：自受理申请之日起至作出决定之日止的工作日数

theorem art46_international_permit_spec_none (a : FactStatus) :
    art46InternationalPortPermitDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art46_international_permit_spec_some (a : FactStatus) (n : Nat) :
    art46InternationalPortPermitDeadline.expected a (some n) = a.and (FactStatus.ofBool (5 < n)) := by
  cases a <;> rfl

theorem art46_international_permit_spec_some_true (a : FactStatus) (n : Nat) (h : 5 < n) :
    art46InternationalPortPermitDeadline.expected a (some n) = a := by
  rw [art46_international_permit_spec_some]
  have hb : FactStatus.ofBool (5 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art46_international_permit_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 5 < n) :
    art46InternationalPortPermitDeadline.expected a (some n) = .negated := by
  rw [art46_international_permit_spec_some]
  have hb : FactStatus.ofBool (5 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art46_international_permit_iff (a : FactStatus) (d : Option Nat) :
    art46InternationalPortPermitDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => 5 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 5 < n
      · rw [art46_international_permit_spec_some_true _ _ h]
        simp [h]
      · rw [art46_international_permit_spec_some_false _ _ h]
        simp [h]

theorem art46_international_permit_negated_iff (a : FactStatus) (d : Option Nat) :
    art46InternationalPortPermitDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 5 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 5 < n
      · rw [art46_international_permit_spec_some_true _ _ h]
        simp [h]
      · rw [art46_international_permit_spec_some_false _ _ h]
        simp [h]

theorem art46_international_permit_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art46InternationalPortPermitDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 5 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 5 < n
      · rw [art46_international_permit_spec_some_true _ _ h]
        simp [h]
      · rw [art46_international_permit_spec_some_false _ _ h]
        simp [h]

theorem art46_international_permit_boundaries :
    art46InternationalPortPermitDeadline.expected .established (some 6) = .established ∧
      art46InternationalPortPermitDeadline.expected .undetermined (some 6) = .undetermined ∧
      art46InternationalPortPermitDeadline.expected .negated (some 6) = .negated ∧
      art46InternationalPortPermitDeadline.expected .established (some 5) = .negated := by
  decide

theorem art46_international_permit_unknown_boundaries :
    art46InternationalPortPermitDeadline.expected .established none = .undetermined ∧
      art46InternationalPortPermitDeadline.expected .undetermined none = .undetermined ∧
      art46InternationalPortPermitDeadline.expected .negated none = .negated ∧
      art46InternationalPortPermitDeadline.expected .established (some 5) = .negated := by
  decide

/-- 第46条第3款：国内航行船舶进出港口、港外装卸站，应当向海事管理机构报告船舶的航次计划、适航状态、船员配备和客货载运等情况。 -/
@[legal_model] structure Art46DomesticReportOutcome where
  /-- 国内航行船舶进出港口、港外装卸站时，向海事管理机构报告相关情况的义务成立 -/
  dutyApplies : FactStatus
  /-- 未向海事管理机构报告航次计划、适航状态、船员配备和客货载运等情况 -/
  violated : FactStatus

@[legal_model] def art46DomesticVoyageReportDuty :
    LegalModel (FactStatus → FactStatus → Art46DomesticReportOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_005", "2021-09-01"⟩ 46 "3"
        "国内航行船舶进出港口、港外装卸站，应当向海事管理机构报告船舶的航次计划、适航状态、船员配备和客货载运等情况。"
     methods := [.literal]
     conclusion := "国内航行船舶进出港口、港外装卸站（`domesticVoyageEnteredOrExitedPort`）时，向海事管理机构报告船舶航次计划、适航状态、船员配备和客货载运等情况（`reportedRequiredParticulars`）的义务（`dutyApplies`）成立；义务成立而未报告的，违反（`violated`）成立；义务成立而报告情况未定的，未定；未进出港口、港外装卸站的，本模型不设该义务。"
     scopeNote := "只核第46条第3款国内航行船舶进出港口、港外装卸站应当向海事管理机构报告船舶航次计划、适航状态、船员配备和客货载运等情况的义务。第46条第1款国际航行船舶进出口岸许可及海事管理机构五个工作日内决定期限、第46条第2款外国籍船舶临时进入非对外开放水域取得许可另设模型或者不在本模型展开。报告方式与报告平台依照有关规定，不在本模型展开；是否进出港口或者港外装卸站、是否报告作为外部事实提供。"
     externalFacts := [
       "国内航行船舶是否进出港口、港外装卸站（`domesticVoyageEnteredOrExitedPort`）",
       "是否向海事管理机构报告航次计划、适航状态、船员配备和客货载运等情况（`reportedRequiredParticulars`）"
     ] },
   fun domesticVoyageEnteredOrExitedPort reportedRequiredParticulars =>
     let duty := domesticVoyageEnteredOrExitedPort
     { dutyApplies := duty
       violated := duty.and reportedRequiredParticulars.not }⟩

-- `domesticVoyageEnteredOrExitedPort`：国内航行船舶进出港口、港外装卸站
-- `reportedRequiredParticulars`：向海事管理机构报告航次计划、适航状态、船员配备和客货载运等情况

theorem art46_domestic_report_duty_iff (a b : FactStatus) :
    (art46DomesticVoyageReportDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art46_domestic_report_duty_negated_iff (a b : FactStatus) :
    (art46DomesticVoyageReportDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art46_domestic_report_duty_undetermined_iff (a b : FactStatus) :
    (art46DomesticVoyageReportDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art46_domestic_report_violation_iff (a b : FactStatus) :
    (art46DomesticVoyageReportDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art46_domestic_report_violation_negated_iff (a b : FactStatus) :
    (art46DomesticVoyageReportDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art46_domestic_report_violation_undetermined_iff (a b : FactStatus) :
    (art46DomesticVoyageReportDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第49条：从事体育、娱乐、演练、试航、科学观测等水上水下活动，可能影响海上交通安全的，应当提前十个工作日将活动涉及的海域范围报告海事管理机构。 -/
@[legal_model] def art49AdvanceReportDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_005", "2021-09-01"⟩ 49 "1"
        "从事体育、娱乐、演练、试航、科学观测等水上水下活动，应当遵守海上交通安全管理规定；可能影响海上交通安全的，应当提前十个工作日将活动涉及的海域范围报告海事管理机构。"
     methods := [.literal]
     conclusion := "从事体育、娱乐、演练、试航、科学观测等水上水下活动可能影响海上交通安全（`activityMightAffectSafety`）的，提前的工作日数（`workdaysInAdvance`）不足十个工作日的，违反第49条提前十个工作日报告海域范围的义务成立；十个工作日以上的不成立；提前工作日数未核定（none）且活动可能影响海上交通安全的，未定；活动不可能影响海上交通安全的，不成立。"
     scopeNote := "只核第49条可能影响海上交通安全的水上水下活动应当提前十个工作日将活动涉及的海域范围报告海事管理机构的期限义务。遵守海上交通安全管理规定的一般义务、活动许可与航行通告等其他要求不在本模型展开。`workdaysInAdvance` 为自报告之日距活动开始之日的工作日数；未核定的填 none。"
     externalFacts := [
       "水上水下活动是否可能影响海上交通安全（`activityMightAffectSafety`）",
       "报告之日距活动开始之日的工作日数（`workdaysInAdvance`；未核定的填 none）"
     ] },
   fun activityMightAffectSafety workdaysInAdvance =>
     activityMightAffectSafety.and (match workdaysInAdvance with
       | none => .undetermined
       | some n => FactStatus.ofBool (n < 10))⟩

-- `activityMightAffectSafety`：水上水下活动可能影响海上交通安全
-- `workdaysInAdvance`：报告之日距活动开始之日的工作日数

theorem art49_advance_report_spec_none (a : FactStatus) :
    art49AdvanceReportDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art49_advance_report_spec_some (a : FactStatus) (n : Nat) :
    art49AdvanceReportDeadline.expected a (some n) = a.and (FactStatus.ofBool (n < 10)) := by
  cases a <;> rfl

theorem art49_advance_report_spec_some_true (a : FactStatus) (n : Nat) (h : n < 10) :
    art49AdvanceReportDeadline.expected a (some n) = a := by
  rw [art49_advance_report_spec_some]
  have hb : FactStatus.ofBool (n < 10) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art49_advance_report_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ n < 10) :
    art49AdvanceReportDeadline.expected a (some n) = .negated := by
  rw [art49_advance_report_spec_some]
  have hb : FactStatus.ofBool (n < 10) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art49_advance_report_iff (a : FactStatus) (d : Option Nat) :
    art49AdvanceReportDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => n < 10 ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : n < 10
      · rw [art49_advance_report_spec_some_true _ _ h]
        simp [h]
      · rw [art49_advance_report_spec_some_false _ _ h]
        simp [h]

theorem art49_advance_report_negated_iff (a : FactStatus) (d : Option Nat) :
    art49AdvanceReportDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ n < 10 ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : n < 10
      · rw [art49_advance_report_spec_some_true _ _ h]
        simp [h]
      · rw [art49_advance_report_spec_some_false _ _ h]
        simp [h]

theorem art49_advance_report_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art49AdvanceReportDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => n < 10 ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : n < 10
      · rw [art49_advance_report_spec_some_true _ _ h]
        simp [h]
      · rw [art49_advance_report_spec_some_false _ _ h]
        simp [h]

theorem art49_advance_report_boundaries :
    art49AdvanceReportDeadline.expected .established (some 9) = .established ∧
      art49AdvanceReportDeadline.expected .undetermined (some 9) = .undetermined ∧
      art49AdvanceReportDeadline.expected .negated (some 9) = .negated ∧
      art49AdvanceReportDeadline.expected .established (some 10) = .negated := by
  decide

theorem art49_advance_report_unknown_boundaries :
    art49AdvanceReportDeadline.expected .established none = .undetermined ∧
      art49AdvanceReportDeadline.expected .undetermined none = .undetermined ∧
      art49AdvanceReportDeadline.expected .negated none = .negated ∧
      art49AdvanceReportDeadline.expected .established (some 10) = .negated := by
  decide

/-- 第64条第2款：海事管理机构应当自收到载运危险货物进出港口申请之时起二十四小时内作出许可或者不予许可的决定。 -/
@[legal_model] def art64DangerousCargoPermitDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_005", "2021-09-01"⟩ 64 "2"
        "海事管理机构应当自收到申请之时起二十四小时内作出许可或者不予许可的决定。"
     methods := [.literal]
     conclusion := "海事管理机构收到载运危险货物进出港口申请（`applicationReceived`）后，自收到申请之时起的小时数（`hoursToDecision`）超过二十四小时仍未作出决定的，违反第64条第2款二十四小时内作出许可或者不予许可决定的期限义务成立；二十四小时以内作出决定的不成立；小时数未核定（none）且已收到申请的，未定；未收到申请的，不成立。"
     scopeNote := "只核第64条第2款海事管理机构自收到载运危险货物进出港口申请之时起二十四小时内作出许可或者不予许可决定的期限义务。第64条第1款载运危险货物进出港口应当符合的条件与经许可并报告进出港口和停留时间等事项、第64条第3款定船舶定航线定货种多次进出港口许可及五个工作日决定期限、第64条第4款许可通报港口行政管理部门不在本模型展开。`hoursToDecision` 为自收到申请之时起至作出决定之时止的小时数；未核定的填 none。"
     externalFacts := [
       "海事管理机构是否收到载运危险货物进出港口申请（`applicationReceived`）",
       "自收到申请之时起至作出决定之时止的小时数（`hoursToDecision`；未核定的填 none）"
     ] },
   fun applicationReceived hoursToDecision =>
     applicationReceived.and (match hoursToDecision with
       | none => .undetermined
       | some n => FactStatus.ofBool (24 < n))⟩

-- `applicationReceived`：海事管理机构收到载运危险货物进出港口申请
-- `hoursToDecision`：自收到申请之时起至作出决定之时止的小时数

theorem art64_dangerous_cargo_spec_none (a : FactStatus) :
    art64DangerousCargoPermitDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art64_dangerous_cargo_spec_some (a : FactStatus) (n : Nat) :
    art64DangerousCargoPermitDeadline.expected a (some n) = a.and (FactStatus.ofBool (24 < n)) := by
  cases a <;> rfl

theorem art64_dangerous_cargo_spec_some_true (a : FactStatus) (n : Nat) (h : 24 < n) :
    art64DangerousCargoPermitDeadline.expected a (some n) = a := by
  rw [art64_dangerous_cargo_spec_some]
  have hb : FactStatus.ofBool (24 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art64_dangerous_cargo_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 24 < n) :
    art64DangerousCargoPermitDeadline.expected a (some n) = .negated := by
  rw [art64_dangerous_cargo_spec_some]
  have hb : FactStatus.ofBool (24 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art64_dangerous_cargo_iff (a : FactStatus) (d : Option Nat) :
    art64DangerousCargoPermitDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => 24 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 24 < n
      · rw [art64_dangerous_cargo_spec_some_true _ _ h]
        simp [h]
      · rw [art64_dangerous_cargo_spec_some_false _ _ h]
        simp [h]

theorem art64_dangerous_cargo_negated_iff (a : FactStatus) (d : Option Nat) :
    art64DangerousCargoPermitDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 24 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 24 < n
      · rw [art64_dangerous_cargo_spec_some_true _ _ h]
        simp [h]
      · rw [art64_dangerous_cargo_spec_some_false _ _ h]
        simp [h]

theorem art64_dangerous_cargo_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art64DangerousCargoPermitDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 24 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 24 < n
      · rw [art64_dangerous_cargo_spec_some_true _ _ h]
        simp [h]
      · rw [art64_dangerous_cargo_spec_some_false _ _ h]
        simp [h]

theorem art64_dangerous_cargo_boundaries :
    art64DangerousCargoPermitDeadline.expected .established (some 25) = .established ∧
      art64DangerousCargoPermitDeadline.expected .undetermined (some 25) = .undetermined ∧
      art64DangerousCargoPermitDeadline.expected .negated (some 25) = .negated ∧
      art64DangerousCargoPermitDeadline.expected .established (some 24) = .negated := by
  decide

theorem art64_dangerous_cargo_unknown_boundaries :
    art64DangerousCargoPermitDeadline.expected .established none = .undetermined ∧
      art64DangerousCargoPermitDeadline.expected .undetermined none = .undetermined ∧
      art64DangerousCargoPermitDeadline.expected .negated none = .negated ∧
      art64DangerousCargoPermitDeadline.expected .established (some 24) = .negated := by
  decide

/-- 第72条第1款：船舶、海上设施、航空器及人员在海上遇险的，应当立即报告海上搜救中心，不得瞒报、谎报海上险情。 -/
@[legal_model] def art72DistressReporting :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_005", "2021-09-01"⟩ 72 "1"
        "船舶、海上设施、航空器及人员在海上遇险的，应当立即报告海上搜救中心，不得瞒报、谎报海上险情。"
     methods := [.literal]
     conclusion := "船舶、海上设施、航空器及人员在海上遇险（`inDistress` 确认）而未立即报告海上搜救中心（`immediatelyReported` 明确否定）的，或者瞒报、谎报海上险情（`concealedOrMisreported` 确认）的，违反第72条第1款义务和禁止成立；立即报告且不存在瞒报、谎报的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第72条第1款船舶、海上设施、航空器及人员在海上遇险时应当立即报告海上搜救中心、不得瞒报谎报海上险情的规则。第72条第2款误发遇险报警信号应当报告并采取必要措施消除影响、第72条第3款其他单位、个人发现或者获悉海上险情应当立即报告海上搜救中心另设规则不在本模型展开。是否属于海上遇险、是否立即报告、是否瞒报谎报由适用者作为外部事实认定。"
     externalFacts := [
       "船舶、海上设施、航空器及人员是否在海上遇险（`inDistress`）",
       "是否立即报告海上搜救中心（`immediatelyReported`）",
       "是否瞒报、谎报海上险情（`concealedOrMisreported`）"
     ] },
   fun inDistress immediatelyReported concealedOrMisreported =>
     (inDistress.and immediatelyReported.not).or concealedOrMisreported⟩

theorem art72_distress_reporting_iff (a b c : FactStatus) :
    art72DistressReporting.expected a b c = .established ↔
      (a = .established ∧ b = .negated) ∨ c = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art72_distress_reporting_negated_iff (a b c : FactStatus) :
    art72DistressReporting.expected a b c = .negated ↔
      (a = .negated ∨ b = .established) ∧ c = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art72_distress_reporting_undetermined_iff (a b c : FactStatus) :
    art72DistressReporting.expected a b c = .undetermined ↔
      ¬ ((a = .established ∧ b = .negated) ∨ c = .established) ∧
        ¬ ((a = .negated ∨ b = .established) ∧ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art72_distress_reporting_boundaries :
    art72DistressReporting.expected .established .negated .negated = .established ∧
      art72DistressReporting.expected .negated .negated .established = .established ∧
      art72DistressReporting.expected .established .established .negated = .negated ∧
      art72DistressReporting.expected .negated .established .negated = .negated := by
  decide

theorem art72_distress_reporting_unknown_boundaries :
    art72DistressReporting.expected .established .undetermined .negated = .undetermined ∧
      art72DistressReporting.expected .negated .undetermined .negated = .negated ∧
      art72DistressReporting.expected .undetermined .established .negated = .negated ∧
      art72DistressReporting.expected .established .established .undetermined = .undetermined := by
  decide

/-- 第80条：船舶、海上设施发生海上交通事故，应当及时向海事管理机构报告，并接受调查。 -/
@[legal_model] structure Art80AccidentReportOutcome where
  /-- 船舶、海上设施发生海上交通事故时，及时向海事管理机构报告的义务成立 -/
  dutyApplies : FactStatus
  /-- 发生海上交通事故而未及时向海事管理机构报告 -/
  violated : FactStatus

@[legal_model] def art80AccidentReportDuty :
    LegalModel (FactStatus → FactStatus → Art80AccidentReportOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_005", "2021-09-01"⟩ 80 "1"
        "船舶、海上设施发生海上交通事故，应当及时向海事管理机构报告，并接受调查。"
     methods := [.literal]
     conclusion := "船舶、海上设施发生海上交通事故（`accidentOccurred`）时，及时向海事管理机构报告（`timelyReportedToMsa`）的义务（`dutyApplies`）成立；义务成立而未及时报告的，违反（`violated`）成立；义务成立而报告情况未定的，未定；未发生海上交通事故的，本模型不设该义务。"
     scopeNote := "只核第80条船舶、海上设施发生海上交通事故时及时向海事管理机构报告的义务。接受调查以及第81条至第84条海上交通事故调查处理、事故责任认定等要求不在本模型展开。是否发生海上交通事故、是否及时报告由适用者作为外部事实认定。"
     externalFacts := [
       "船舶、海上设施是否发生海上交通事故（`accidentOccurred`）",
       "是否及时向海事管理机构报告（`timelyReportedToMsa`）"
     ] },
   fun accidentOccurred timelyReportedToMsa =>
     let duty := accidentOccurred
     { dutyApplies := duty
       violated := duty.and timelyReportedToMsa.not }⟩

-- `accidentOccurred`：船舶、海上设施发生海上交通事故
-- `timelyReportedToMsa`：及时向海事管理机构报告

theorem art80_accident_report_duty_iff (a b : FactStatus) :
    (art80AccidentReportDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art80_accident_report_duty_negated_iff (a b : FactStatus) :
    (art80AccidentReportDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art80_accident_report_duty_undetermined_iff (a b : FactStatus) :
    (art80AccidentReportDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art80_accident_report_violation_iff (a b : FactStatus) :
    (art80AccidentReportDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art80_accident_report_violation_negated_iff (a b : FactStatus) :
    (art80AccidentReportDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art80_accident_report_violation_undetermined_iff (a b : FactStatus) :
    (art80AccidentReportDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

end CnLaw.Semantics.Administrative.MaritimeTraffic.ReportingAndPermits
