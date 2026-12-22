import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国海上交通安全法》：海上遇险报告

2021 年 4 月 29 日修订，2021 年 9 月 1 日施行。全国库行政法 `cn_04_005`。

第 72 条船舶、海上设施、航空器及人员在海上遇险的应当立即报告海上搜救中心，不得瞒报、谎报海上险情。
-/

namespace CnLaw.Semantics.Administrative.MaritimeTraffic.ReportingAndPermits
open CnLaw CnLaw.Organization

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

end CnLaw.Semantics.Administrative.MaritimeTraffic.ReportingAndPermits
