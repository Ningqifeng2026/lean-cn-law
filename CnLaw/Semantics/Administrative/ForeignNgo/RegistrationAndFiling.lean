import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国境外非政府组织境内活动管理法》：变更登记期限、临时活动备案期限与期限延长重新备案、年度活动计划备案期限、境外资金与募捐禁止、资金使用范围、会计制度与境内审计、外汇管理规定、禁止发展会员、以经备案名称开展活动、临时活动结束书面报送期限、未登记未备案组织委托资助与代理禁止

2017 年 11 月 4 日修正，2017 年 11 月 5 日施行。全国库社会法 `cn_06_025`。

第 14 条境外非政府组织代表机构需要变更登记事项的，应当自业务主管单位同意之日起三十日内，向登记管理机关申请变更登记；
第 17 条境外非政府组织开展临时活动，中方合作单位应当按照国家规定办理审批手续，并在开展临时活动十五日前向其所在地的登记管理机关备案；临时活动期限不超过一年，确实需要延长期限的，应当重新备案；
第 19 条境外非政府组织代表机构应当于每年 12 月 31 日前将包含项目实施、资金使用等内容的下一年度活动计划报业务主管单位，业务主管单位同意后十日内报登记管理机关备案；
第 21 条境外非政府组织在中国境内活动资金包括境外合法来源的资金、中国境内的银行存款利息、中国境内合法取得的其他资金，境外非政府组织在中国境内活动不得取得或者使用规定的资金以外的资金，境外非政府组织及其代表机构不得在中国境内进行募捐；
第 23 条境外非政府组织应当按照代表机构登记的业务范围、活动地域或者与中方合作单位协议的约定使用资金；
第 24 条境外非政府组织代表机构应当执行中国统一的会计制度，财务会计报告应当经中国境内会计师事务所审计；
第 25 条境外非政府组织在中国境内开展活动，应当按照中国有关外汇管理的规定办理外汇收支；
第 28 条境外非政府组织代表机构、开展临时活动的境外非政府组织不得在中国境内发展会员，国务院另有规定的除外；
第 30 条开展临时活动的境外非政府组织应当以经备案的名称开展活动，境外非政府组织、中方合作单位应当于临时活动结束后三十日内将活动情况、资金使用情况等书面报送登记管理机关；
第 32 条中国境内任何单位和个人不得接受未登记代表机构、开展临时活动未经备案的境外非政府组织的委托、资助，代理或者变相代理境外非政府组织在中国境内开展活动。
-/

namespace CnLaw.Semantics.Administrative.ForeignNgo.RegistrationAndFiling
open CnLaw CnLaw.Organization

/-- 第14条：境外非政府组织代表机构需要变更登记事项的，应当自业务主管单位同意之日起三十日内向登记管理机关申请变更登记。 -/
@[legal_model] def art14ChangeRegistrationDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_06_025", "2017-11-05"⟩ 14 "1"
        "境外非政府组织代表机构需要变更登记事项的，应当自业务主管单位同意之日起三十日内，向登记管理机关申请变更登记。"
     methods := [.literal]
     conclusion := "境外非政府组织代表机构需要变更登记事项且已获业务主管单位同意（`changeNeededAndSupervisorConsented`）后，自同意之日起的日数（`daysToChangeApplication`）超过三十日仍未向登记管理机关申请变更登记的，违反第14条三十日内申请变更登记的期限义务成立；三十日以内申请的不成立；日数未核定（none）且需要变更并已获同意的，未定；不需要变更或者未获同意的不成立。"
     scopeNote := "只核第14条境外非政府组织代表机构需要变更登记事项的应当自业务主管单位同意之日起三十日内向登记管理机关申请变更登记的期限义务，以需要变更登记事项并获业务主管单位同意作为同一触发事实。业务主管单位同意之日、是否确实需要变更作为外部事实提供；其他变更登记条件与程序不在本模型展开。`daysToChangeApplication` 为自业务主管单位同意之日起至申请变更登记之日止的日历日数；未核定的填 none。"
     externalFacts := [
       "代表机构是否需要变更登记事项并已获业务主管单位同意（`changeNeededAndSupervisorConsented`）",
       "自业务主管单位同意之日起至申请变更登记之日止的日数（`daysToChangeApplication`；未核定的填 none）"
     ] },
   fun changeNeededAndSupervisorConsented daysToChangeApplication =>
     changeNeededAndSupervisorConsented.and (match daysToChangeApplication with
       | none => .undetermined
       | some n => FactStatus.ofBool (30 < n))⟩

theorem art14_change_registration_spec_none (a : FactStatus) :
    art14ChangeRegistrationDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art14_change_registration_spec_some (a : FactStatus) (n : Nat) :
    art14ChangeRegistrationDeadline.expected a (some n) = a.and (FactStatus.ofBool (30 < n)) := by
  cases a <;> rfl

theorem art14_change_registration_spec_some_true (a : FactStatus) (n : Nat) (h : 30 < n) :
    art14ChangeRegistrationDeadline.expected a (some n) = a := by
  rw [art14_change_registration_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art14_change_registration_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 30 < n) :
    art14ChangeRegistrationDeadline.expected a (some n) = .negated := by
  rw [art14_change_registration_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art14_change_registration_iff (a : FactStatus) (d : Option Nat) :
    art14ChangeRegistrationDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => 30 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art14_change_registration_spec_some_true _ _ h]
        simp [h]
      · rw [art14_change_registration_spec_some_false _ _ h]
        simp [h]

theorem art14_change_registration_negated_iff (a : FactStatus) (d : Option Nat) :
    art14ChangeRegistrationDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 30 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art14_change_registration_spec_some_true _ _ h]
        simp [h]
      · rw [art14_change_registration_spec_some_false _ _ h]
        simp [h]

theorem art14_change_registration_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art14ChangeRegistrationDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 30 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art14_change_registration_spec_some_true _ _ h]
        simp [h]
      · rw [art14_change_registration_spec_some_false _ _ h]
        simp [h]

theorem art14_change_registration_boundaries :
    art14ChangeRegistrationDeadline.expected .established (some 31) = .established ∧
      art14ChangeRegistrationDeadline.expected .undetermined (some 31) = .undetermined ∧
      art14ChangeRegistrationDeadline.expected .negated (some 31) = .negated ∧
      art14ChangeRegistrationDeadline.expected .established (some 30) = .negated := by
  decide

theorem art14_change_registration_unknown_boundaries :
    art14ChangeRegistrationDeadline.expected .established none = .undetermined ∧
      art14ChangeRegistrationDeadline.expected .undetermined none = .undetermined ∧
      art14ChangeRegistrationDeadline.expected .negated none = .negated ∧
      art14ChangeRegistrationDeadline.expected .established (some 30) = .negated := by
  decide

/-- 第17条第1款、第2款：境外非政府组织开展临时活动，中方合作单位应当按照国家规定办理审批手续，并在开展临时活动十五日前向其所在地的登记管理机关备案。 -/
@[legal_model] def art17TemporaryActivityFilingDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_06_025", "2017-11-05"⟩ 17 "1"
        "境外非政府组织开展临时活动，中方合作单位应当按照国家规定办理审批手续，并在开展临时活动十五日前向其所在地的登记管理机关备案。"
     methods := [.literal]
     conclusion := "境外非政府组织拟开展临时活动（`temporaryActivityPlanned`）的，备案之日距临时活动开展之日的工作日数或者日数（`daysBeforeActivity`）不足十五日的，违反第17条第1款开展临时活动十五日前备案的期限义务成立；十五日以前备案的不成立；提前日数未核定（none）且拟开展临时活动的，未定；未拟开展临时活动的不成立。"
     scopeNote := "只核第17条第1款境外非政府组织开展临时活动的中方合作单位应当在开展临时活动十五日前向其所在地的登记管理机关备案的期限义务，以拟开展临时活动作为触发事实。中方合作单位是否办理审批手续、备案材料是否符合第1款第（一）项至第（六）项、第2款赈灾救援等紧急情况下备案时间不受限制、第3款临时活动期限不超过一年与延长重新备案另设模型或者不在本模型展开。`daysBeforeActivity` 为备案之日距临时活动开展之日的日数；未核定的填 none。"
     externalFacts := [
       "境外非政府组织是否拟开展临时活动（`temporaryActivityPlanned`）",
       "备案之日距临时活动开展之日的日数（`daysBeforeActivity`；未核定的填 none）"
     ] },
   fun temporaryActivityPlanned daysBeforeActivity =>
     temporaryActivityPlanned.and (match daysBeforeActivity with
       | none => .undetermined
       | some n => FactStatus.ofBool (n < 15))⟩

theorem art17_temporary_filing_spec_none (a : FactStatus) :
    art17TemporaryActivityFilingDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art17_temporary_filing_spec_some (a : FactStatus) (n : Nat) :
    art17TemporaryActivityFilingDeadline.expected a (some n) = a.and (FactStatus.ofBool (n < 15)) := by
  cases a <;> rfl

theorem art17_temporary_filing_spec_some_true (a : FactStatus) (n : Nat) (h : n < 15) :
    art17TemporaryActivityFilingDeadline.expected a (some n) = a := by
  rw [art17_temporary_filing_spec_some]
  have hb : FactStatus.ofBool (n < 15) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art17_temporary_filing_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ n < 15) :
    art17TemporaryActivityFilingDeadline.expected a (some n) = .negated := by
  rw [art17_temporary_filing_spec_some]
  have hb : FactStatus.ofBool (n < 15) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art17_temporary_filing_iff (a : FactStatus) (d : Option Nat) :
    art17TemporaryActivityFilingDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => n < 15 ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : n < 15
      · rw [art17_temporary_filing_spec_some_true _ _ h]
        simp [h]
      · rw [art17_temporary_filing_spec_some_false _ _ h]
        simp [h]

theorem art17_temporary_filing_negated_iff (a : FactStatus) (d : Option Nat) :
    art17TemporaryActivityFilingDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ n < 15 ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : n < 15
      · rw [art17_temporary_filing_spec_some_true _ _ h]
        simp [h]
      · rw [art17_temporary_filing_spec_some_false _ _ h]
        simp [h]

theorem art17_temporary_filing_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art17TemporaryActivityFilingDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => n < 15 ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : n < 15
      · rw [art17_temporary_filing_spec_some_true _ _ h]
        simp [h]
      · rw [art17_temporary_filing_spec_some_false _ _ h]
        simp [h]

theorem art17_temporary_filing_boundaries :
    art17TemporaryActivityFilingDeadline.expected .established (some 14) = .established ∧
      art17TemporaryActivityFilingDeadline.expected .undetermined (some 14) = .undetermined ∧
      art17TemporaryActivityFilingDeadline.expected .negated (some 14) = .negated ∧
      art17TemporaryActivityFilingDeadline.expected .established (some 15) = .negated := by
  decide

theorem art17_temporary_filing_unknown_boundaries :
    art17TemporaryActivityFilingDeadline.expected .established none = .undetermined ∧
      art17TemporaryActivityFilingDeadline.expected .undetermined none = .undetermined ∧
      art17TemporaryActivityFilingDeadline.expected .negated none = .negated ∧
      art17TemporaryActivityFilingDeadline.expected .established (some 15) = .negated := by
  decide

/-- 第17条第3款：临时活动期限不超过一年，确实需要延长期限的，应当重新备案。 -/
@[legal_model] def art17TemporaryActivityExtension :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_06_025", "2017-11-05"⟩ 17 "3"
        "临时活动期限不超过一年，确实需要延长期限的，应当重新备案。"
     methods := [.literal]
     conclusion := "临时活动期限超过一年（`durationExceedsOneYear`）且确实需要延长期限而重新备案（`refiledForExtension` 否定）的，违反第17条第3款应当重新备案的要求成立；期限一年以内的，禁止否定；期限超过一年而重新备案情况待核的，未定；期限超过一年但重新备案明确的，否定。"
     scopeNote := "只核第17条第3款临时活动期限不超过一年、确实需要延长期限的应当重新备案的要求。临时活动期限是否超过一年、是否重新备案作为外部事实提供；重新备案的程序与材料不在本模型展开。"
     externalFacts := [
       "临时活动期限是否超过一年（`durationExceedsOneYear`）",
       "确实需要延长期限的是否重新备案（`refiledForExtension`）"
     ] },
   fun durationExceedsOneYear refiledForExtension =>
     durationExceedsOneYear.and refiledForExtension.not⟩

theorem art17_extension_iff (a b : FactStatus) :
    art17TemporaryActivityExtension.expected a b = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art17_extension_negated_iff (a b : FactStatus) :
    art17TemporaryActivityExtension.expected a b = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art17_extension_undetermined_iff (a b : FactStatus) :
    art17TemporaryActivityExtension.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .negated) ∧ ¬ (a = .negated ∨ b = .established) := by
  cases a <;> cases b <;> decide

theorem art17_extension_boundaries :
    art17TemporaryActivityExtension.expected .established .negated = .established ∧
      art17TemporaryActivityExtension.expected .negated .negated = .negated ∧
      art17TemporaryActivityExtension.expected .established .established = .negated ∧
      art17TemporaryActivityExtension.expected .negated .established = .negated := by
  decide

theorem art17_extension_unknown_boundaries :
    art17TemporaryActivityExtension.expected .undetermined .negated = .undetermined ∧
      art17TemporaryActivityExtension.expected .established .undetermined = .undetermined ∧
      art17TemporaryActivityExtension.expected .negated .undetermined = .negated ∧
      art17TemporaryActivityExtension.expected .undetermined .established = .negated := by
  decide

/-- 第19条：境外非政府组织代表机构应当于每年12月31日前将下一年度活动计划报业务主管单位，业务主管单位同意后十日内报登记管理机关备案。 -/
@[legal_model] def art19AnnualPlanFilingDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_06_025", "2017-11-05"⟩ 19 "1"
        "境外非政府组织代表机构应当于每年12月31日前将包含项目实施、资金使用等内容的下一年度活动计划报业务主管单位，业务主管单位同意后十日内报登记管理机关备案。特殊情况下需要调整活动计划的，应当及时向登记管理机关备案。"
     methods := [.literal]
     conclusion := "境外非政府组织代表机构的年度活动计划已获业务主管单位同意（`annualPlanAgreedBySupervisor`）后，自同意之日起的日数（`daysToPlanFiling`）超过十日仍未报登记管理机关备案的，违反第19条业务主管单位同意后十日内报登记管理机关备案的期限义务成立；十日以内备案的不成立；日数未核定（none）且已获同意的，未定；未获同意的，不成立。"
     scopeNote := "只核第19条境外非政府组织代表机构的年度活动计划经业务主管单位同意后十日内报登记管理机关备案的期限义务。年度计划是否于每年12月31日前将包含项目实施、资金使用等内容的下一年度活动计划报业务主管单位属于报送业务主管单位的期限，作为外部事实处理而不在本模型展开；特殊情况下调整活动计划的备案亦不在本模型展开。`daysToPlanFiling` 为自业务主管单位同意之日起至报登记管理机关备案之日止的日历日数；未核定的填 none。"
     externalFacts := [
       "代表机构的年度活动计划是否已获业务主管单位同意（`annualPlanAgreedBySupervisor`）",
       "自业务主管单位同意之日起至报登记管理机关备案之日止的日数（`daysToPlanFiling`；未核定的填 none）"
     ] },
   fun annualPlanAgreedBySupervisor daysToPlanFiling =>
     annualPlanAgreedBySupervisor.and (match daysToPlanFiling with
       | none => .undetermined
       | some n => FactStatus.ofBool (10 < n))⟩

theorem art19_plan_filing_spec_none (a : FactStatus) :
    art19AnnualPlanFilingDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art19_plan_filing_spec_some (a : FactStatus) (n : Nat) :
    art19AnnualPlanFilingDeadline.expected a (some n) = a.and (FactStatus.ofBool (10 < n)) := by
  cases a <;> rfl

theorem art19_plan_filing_spec_some_true (a : FactStatus) (n : Nat) (h : 10 < n) :
    art19AnnualPlanFilingDeadline.expected a (some n) = a := by
  rw [art19_plan_filing_spec_some]
  have hb : FactStatus.ofBool (10 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art19_plan_filing_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 10 < n) :
    art19AnnualPlanFilingDeadline.expected a (some n) = .negated := by
  rw [art19_plan_filing_spec_some]
  have hb : FactStatus.ofBool (10 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art19_plan_filing_iff (a : FactStatus) (d : Option Nat) :
    art19AnnualPlanFilingDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => 10 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 10 < n
      · rw [art19_plan_filing_spec_some_true _ _ h]
        simp [h]
      · rw [art19_plan_filing_spec_some_false _ _ h]
        simp [h]

theorem art19_plan_filing_negated_iff (a : FactStatus) (d : Option Nat) :
    art19AnnualPlanFilingDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 10 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 10 < n
      · rw [art19_plan_filing_spec_some_true _ _ h]
        simp [h]
      · rw [art19_plan_filing_spec_some_false _ _ h]
        simp [h]

theorem art19_plan_filing_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art19AnnualPlanFilingDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 10 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 10 < n
      · rw [art19_plan_filing_spec_some_true _ _ h]
        simp [h]
      · rw [art19_plan_filing_spec_some_false _ _ h]
        simp [h]

theorem art19_plan_filing_boundaries :
    art19AnnualPlanFilingDeadline.expected .established (some 11) = .established ∧
      art19AnnualPlanFilingDeadline.expected .undetermined (some 11) = .undetermined ∧
      art19AnnualPlanFilingDeadline.expected .negated (some 11) = .negated ∧
      art19AnnualPlanFilingDeadline.expected .established (some 10) = .negated := by
  decide

theorem art19_plan_filing_unknown_boundaries :
    art19AnnualPlanFilingDeadline.expected .established none = .undetermined ∧
      art19AnnualPlanFilingDeadline.expected .undetermined none = .undetermined ∧
      art19AnnualPlanFilingDeadline.expected .negated none = .negated ∧
      art19AnnualPlanFilingDeadline.expected .established (some 10) = .negated := by
  decide

/-- 第21条第2款、第3款：境外非政府组织在中国境内活动不得取得或者使用第21条第1款规定以外的资金；境外非政府组织及其代表机构不得在中国境内进行募捐。 -/
@[legal_model] def art21UnlawfulFundsAndFundraising :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_06_025", "2017-11-05"⟩ 21 "2"
        "境外非政府组织在中国境内活动不得取得或者使用前款规定以外的资金。境外非政府组织及其代表机构不得在中国境内进行募捐。"
     methods := [.literal]
     conclusion := "境外非政府组织取得或者使用第21条第1款规定的境外合法来源资金、中国境内银行存款利息、中国境内合法取得的其他资金以外的资金（`obtainedOrUsedFundsOutsideListedSources`）或者在中国境内进行募捐（`conductedDomesticFundraising`）的，违反第21条第2款、第3款禁止成立；两者均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第21条第2款境外非政府组织在中国境内活动不得取得或者使用第1款规定以外的资金的禁止与第3款境外非政府组织及其代表机构不得在中国境内进行募捐的禁止。资金是否属于第1款第（一）项至第（三）项范围、是否构成募捐作为外部事实提供。"
     externalFacts := [
       "是否取得或者使用第21条第1款规定以外的资金（`obtainedOrUsedFundsOutsideListedSources`）",
       "是否在中国境内进行募捐（`conductedDomesticFundraising`）"
     ] },
   fun obtainedOrUsedFundsOutsideListedSources conductedDomesticFundraising =>
     obtainedOrUsedFundsOutsideListedSources.or conductedDomesticFundraising⟩

theorem art21_funds_fundraising_iff (a b : FactStatus) :
    art21UnlawfulFundsAndFundraising.expected a b = .established ↔
      a = .established ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art21_funds_fundraising_negated_iff (a b : FactStatus) :
    art21UnlawfulFundsAndFundraising.expected a b = .negated ↔
      a = .negated ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art21_funds_fundraising_undetermined_iff (a b : FactStatus) :
    art21UnlawfulFundsAndFundraising.expected a b = .undetermined ↔
      ¬ (a = .established ∨ b = .established) ∧ ¬ (a = .negated ∧ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art21_funds_fundraising_boundaries :
    art21UnlawfulFundsAndFundraising.expected .established .negated = .established ∧
      art21UnlawfulFundsAndFundraising.expected .negated .established = .established ∧
      art21UnlawfulFundsAndFundraising.expected .negated .negated = .negated ∧
      art21UnlawfulFundsAndFundraising.expected .established .established = .established := by
  decide

theorem art21_funds_fundraising_unknown_boundaries :
    art21UnlawfulFundsAndFundraising.expected .undetermined .negated = .undetermined ∧
      art21UnlawfulFundsAndFundraising.expected .negated .undetermined = .undetermined ∧
      art21UnlawfulFundsAndFundraising.expected .established .undetermined = .established ∧
      art21UnlawfulFundsAndFundraising.expected .negated .negated = .negated := by
  decide

/-- 第23条：境外非政府组织应当按照代表机构登记的业务范围、活动地域或者与中方合作单位协议的约定使用资金。 -/
@[legal_model] structure Art23FundUseScopeOutcome where
  /-- 使用在境内活动资金时，按照代表机构登记的业务范围、活动地域或者与中方合作单位协议的约定使用资金的义务成立 -/
  dutyApplies : FactStatus
  /-- 使用资金而未按照代表机构登记的业务范围、活动地域或者与中方合作单位协议的约定使用 -/
  violated : FactStatus

@[legal_model] def art23FundUseScopeDuty :
    LegalModel (FactStatus → FactStatus → Art23FundUseScopeOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_06_025", "2017-11-05"⟩ 23 "1"
        "境外非政府组织应当按照代表机构登记的业务范围、活动地域或者与中方合作单位协议的约定使用资金。"
     methods := [.literal]
     conclusion := "境外非政府组织使用在境内活动资金（`fundsUsedInChina`）时，按照代表机构登记的业务范围、活动地域或者与中方合作单位协议的约定使用资金（`usedWithinRegisteredScopeOrAgreement`）的义务（`dutyApplies`）成立；义务成立而未按照上述范围、地域或者约定使用的，违反（`violated`）成立；义务成立而资金使用情况未定的，未定；未使用资金的，本模型不设该义务。"
     scopeNote := "只核第23条境外非政府组织应当按照代表机构登记的业务范围、活动地域或者与中方合作单位协议的约定使用资金的义务。登记的业务范围、活动地域、协议约定以及实际使用是否超出作为外部事实提供。"
     externalFacts := [
       "境外非政府组织是否使用在境内活动资金（`fundsUsedInChina`）",
       "是否按照代表机构登记的业务范围、活动地域或者与中方合作单位协议的约定使用资金（`usedWithinRegisteredScopeOrAgreement`）"
     ] },
   fun fundsUsedInChina usedWithinRegisteredScopeOrAgreement =>
     let duty := fundsUsedInChina
     { dutyApplies := duty
       violated := duty.and usedWithinRegisteredScopeOrAgreement.not }⟩

theorem art23_fund_use_scope_duty_iff (a b : FactStatus) :
    (art23FundUseScopeDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art23_fund_use_scope_duty_negated_iff (a b : FactStatus) :
    (art23FundUseScopeDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art23_fund_use_scope_duty_undetermined_iff (a b : FactStatus) :
    (art23FundUseScopeDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art23_fund_use_scope_violation_iff (a b : FactStatus) :
    (art23FundUseScopeDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art23_fund_use_scope_violation_negated_iff (a b : FactStatus) :
    (art23FundUseScopeDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art23_fund_use_scope_violation_undetermined_iff (a b : FactStatus) :
    (art23FundUseScopeDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第24条第1款：境外非政府组织代表机构应当执行中国统一的会计制度。 -/
@[legal_model] structure Art24AccountingSystemOutcome where
  /-- 境外非政府组织代表机构设立后，执行中国统一的会计制度的义务成立 -/
  dutyApplies : FactStatus
  /-- 代表机构设立而未执行中国统一的会计制度 -/
  violated : FactStatus

@[legal_model] def art24AccountingSystemDuty :
    LegalModel (FactStatus → FactStatus → Art24AccountingSystemOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_06_025", "2017-11-05"⟩ 24 "1"
        "境外非政府组织代表机构应当执行中国统一的会计制度，财务会计报告应当经中国境内会计师事务所审计。"
     methods := [.literal]
     conclusion := "境外非政府组织代表机构设立并开展活动（`representativeOfficeEstablished`）时，执行中国统一的会计制度（`appliedUnifiedAccountingSystem`）的义务（`dutyApplies`）成立；义务成立而未执行中国统一的会计制度的，违反（`violated`）成立；义务成立而执行情况未定的，未定；未设立代表机构的，本模型不设该义务。"
     scopeNote := "只核第24条境外非政府组织代表机构应当执行中国统一的会计制度的义务。是否设立代表机构、是否执行中国统一的会计制度作为外部事实提供；财务会计报告应当经中国境内会计师事务所审计另设第24条另一模型。"
     externalFacts := [
       "境外非政府组织代表机构是否设立并开展活动（`representativeOfficeEstablished`）",
       "是否执行中国统一的会计制度（`appliedUnifiedAccountingSystem`）"
     ] },
   fun representativeOfficeEstablished appliedUnifiedAccountingSystem =>
     let duty := representativeOfficeEstablished
     { dutyApplies := duty
       violated := duty.and appliedUnifiedAccountingSystem.not }⟩

theorem art24_accounting_system_duty_iff (a b : FactStatus) :
    (art24AccountingSystemDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art24_accounting_system_duty_negated_iff (a b : FactStatus) :
    (art24AccountingSystemDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art24_accounting_system_duty_undetermined_iff (a b : FactStatus) :
    (art24AccountingSystemDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art24_accounting_system_violation_iff (a b : FactStatus) :
    (art24AccountingSystemDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art24_accounting_system_violation_negated_iff (a b : FactStatus) :
    (art24AccountingSystemDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art24_accounting_system_violation_undetermined_iff (a b : FactStatus) :
    (art24AccountingSystemDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第24条：财务会计报告应当经中国境内会计师事务所审计。 -/
@[legal_model] structure Art24AuditOutcome where
  /-- 代表机构编制财务会计报告时，经中国境内会计师事务所审计的义务成立 -/
  dutyApplies : FactStatus
  /-- 编制财务会计报告而未经中国境内会计师事务所审计 -/
  violated : FactStatus

@[legal_model] def art24AuditDuty :
    LegalModel (FactStatus → FactStatus → Art24AuditOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_06_025", "2017-11-05"⟩ 24 "1"
        "境外非政府组织代表机构应当执行中国统一的会计制度，财务会计报告应当经中国境内会计师事务所审计。"
     methods := [.literal]
     conclusion := "境外非政府组织代表机构编制财务会计报告（`financialReportPrepared`）时，经中国境内会计师事务所审计（`auditedByDomesticAccountingFirm`）的义务（`dutyApplies`）成立；义务成立而未经中国境内会计师事务所审计的，违反（`violated`）成立；义务成立而审计情况未定的，未定；未编制财务会计报告的，本模型不设该义务。"
     scopeNote := "只核第24条境外非政府组织代表机构财务会计报告应当经中国境内会计师事务所审计的义务。是否编制财务会计报告、是否经中国境内会计师事务所审计作为外部事实提供；会计师事务所审计的具体程序与报告要求不在本模型展开。"
     externalFacts := [
       "代表机构是否编制财务会计报告（`financialReportPrepared`）",
       "财务会计报告是否经中国境内会计师事务所审计（`auditedByDomesticAccountingFirm`）"
     ] },
   fun financialReportPrepared auditedByDomesticAccountingFirm =>
     let duty := financialReportPrepared
     { dutyApplies := duty
       violated := duty.and auditedByDomesticAccountingFirm.not }⟩

theorem art24_audit_duty_iff (a b : FactStatus) :
    (art24AuditDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art24_audit_duty_negated_iff (a b : FactStatus) :
    (art24AuditDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art24_audit_duty_undetermined_iff (a b : FactStatus) :
    (art24AuditDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art24_audit_violation_iff (a b : FactStatus) :
    (art24AuditDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art24_audit_violation_negated_iff (a b : FactStatus) :
    (art24AuditDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art24_audit_violation_undetermined_iff (a b : FactStatus) :
    (art24AuditDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第25条：境外非政府组织在中国境内开展活动，应当按照中国有关外汇管理的规定办理外汇收支。 -/
@[legal_model] structure Art25ForeignExchangeOutcome where
  /-- 开展涉外外汇收支时，按照中国有关外汇管理的规定办理的义务成立 -/
  dutyApplies : FactStatus
  /-- 开展外汇收支而未按照中国有关外汇管理的规定办理 -/
  violated : FactStatus

@[legal_model] def art25ForeignExchangeDuty :
    LegalModel (FactStatus → FactStatus → Art25ForeignExchangeOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_06_025", "2017-11-05"⟩ 25 "1"
        "境外非政府组织在中国境内开展活动，应当按照中国有关外汇管理的规定办理外汇收支。"
     methods := [.literal]
     conclusion := "境外非政府组织在中国境内开展活动办理外汇收支（`conductedForeignExchangeReceiptsAndPayments`）时，按照中国有关外汇管理的规定办理（`followedForeignExchangeRules`）的义务（`dutyApplies`）成立；义务成立而未按照中国有关外汇管理的规定办理的，违反（`violated`）成立；义务成立而外汇收支办理情况未定的，未定；未办理外汇收支的，本模型不设该义务。"
     scopeNote := "只核第25条境外非政府组织在中国境内开展活动应当按照中国有关外汇管理的规定办理外汇收支的义务。是否办理外汇收支、是否符合中国有关外汇管理规定作为外部事实提供；外汇管理具体规定与程序不在本模型展开。"
     externalFacts := [
       "是否在中国境内办理外汇收支（`conductedForeignExchangeReceiptsAndPayments`）",
       "是否按照中国有关外汇管理的规定办理（`followedForeignExchangeRules`）"
     ] },
   fun conductedForeignExchangeReceiptsAndPayments followedForeignExchangeRules =>
     let duty := conductedForeignExchangeReceiptsAndPayments
     { dutyApplies := duty
       violated := duty.and followedForeignExchangeRules.not }⟩

theorem art25_foreign_exchange_duty_iff (a b : FactStatus) :
    (art25ForeignExchangeDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art25_foreign_exchange_duty_negated_iff (a b : FactStatus) :
    (art25ForeignExchangeDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art25_foreign_exchange_duty_undetermined_iff (a b : FactStatus) :
    (art25ForeignExchangeDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art25_foreign_exchange_violation_iff (a b : FactStatus) :
    (art25ForeignExchangeDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art25_foreign_exchange_violation_negated_iff (a b : FactStatus) :
    (art25ForeignExchangeDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art25_foreign_exchange_violation_undetermined_iff (a b : FactStatus) :
    (art25ForeignExchangeDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第28条：境外非政府组织代表机构、开展临时活动的境外非政府组织不得在中国境内发展会员，国务院另有规定的除外。 -/
@[legal_model] def art28NoMembershipProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_06_025", "2017-11-05"⟩ 28 "1"
        "境外非政府组织代表机构、开展临时活动的境外非政府组织不得在中国境内发展会员，国务院另有规定的除外。"
     methods := [.literal]
     conclusion := "境外非政府组织代表机构、开展临时活动的境外非政府组织在中国境内发展会员（`developedMembersInChina`）且不属于国务院另有规定（`stateCouncilException` 否定）的，违反第28条禁止成立；未发展会员或者属于国务院另有规定的，禁止否定；发展会员待核而例外情况明确的，未定。"
     scopeNote := "只核第28条境外非政府组织代表机构、开展临时活动的境外非政府组织不得在中国境内发展会员、国务院另有规定的除外的禁止。是否属于国务院另有规定作为外部事实提供。"
     externalFacts := [
       "是否在中国境内发展会员（`developedMembersInChina`）",
       "是否属于国务院另有规定（`stateCouncilException`）"
     ] },
   fun developedMembersInChina stateCouncilException =>
     developedMembersInChina.and stateCouncilException.not⟩

theorem art28_no_membership_iff (a b : FactStatus) :
    art28NoMembershipProhibition.expected a b = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art28_no_membership_negated_iff (a b : FactStatus) :
    art28NoMembershipProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art28_no_membership_undetermined_iff (a b : FactStatus) :
    art28NoMembershipProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .negated) ∧ ¬ (a = .negated ∨ b = .established) := by
  cases a <;> cases b <;> decide

theorem art28_no_membership_boundaries :
    art28NoMembershipProhibition.expected .established .negated = .established ∧
      art28NoMembershipProhibition.expected .negated .negated = .negated ∧
      art28NoMembershipProhibition.expected .established .established = .negated ∧
      art28NoMembershipProhibition.expected .negated .established = .negated := by
  decide

theorem art28_no_membership_unknown_boundaries :
    art28NoMembershipProhibition.expected .undetermined .negated = .undetermined ∧
      art28NoMembershipProhibition.expected .established .undetermined = .undetermined ∧
      art28NoMembershipProhibition.expected .negated .undetermined = .negated ∧
      art28NoMembershipProhibition.expected .undetermined .established = .negated := by
  decide

/-- 第30条第1款：开展临时活动的境外非政府组织，应当以经备案的名称开展活动。 -/
@[legal_model] structure Art30FiledNameOutcome where
  /-- 开展临时活动时，以经备案的名称开展活动的义务成立 -/
  dutyApplies : FactStatus
  /-- 开展临时活动而未以经备案的名称开展活动 -/
  violated : FactStatus

@[legal_model] def art30UseFiledNameDuty :
    LegalModel (FactStatus → FactStatus → Art30FiledNameOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_06_025", "2017-11-05"⟩ 30 "1"
        "开展临时活动的境外非政府组织，应当以经备案的名称开展活动。"
     methods := [.literal]
     conclusion := "境外非政府组织开展临时活动（`conductedTemporaryActivity`）时，以经备案的名称开展活动（`usedFiledName`）的义务（`dutyApplies`）成立；义务成立而未以经备案的名称开展活动的，违反（`violated`）成立；义务成立而名称使用情况未定的，未定；未开展临时活动的，本模型不设该义务。"
     scopeNote := "只核第30条第1款开展临时活动的境外非政府组织应当以经备案的名称开展活动的义务。备案名称与实际使用名称是否一致作为外部事实提供。"
     externalFacts := [
       "是否开展临时活动（`conductedTemporaryActivity`）",
       "是否以经备案的名称开展活动（`usedFiledName`）"
     ] },
   fun conductedTemporaryActivity usedFiledName =>
     let duty := conductedTemporaryActivity
     { dutyApplies := duty
       violated := duty.and usedFiledName.not }⟩

theorem art30_use_filed_name_duty_iff (a b : FactStatus) :
    (art30UseFiledNameDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art30_use_filed_name_duty_negated_iff (a b : FactStatus) :
    (art30UseFiledNameDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art30_use_filed_name_duty_undetermined_iff (a b : FactStatus) :
    (art30UseFiledNameDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art30_use_filed_name_violation_iff (a b : FactStatus) :
    (art30UseFiledNameDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art30_use_filed_name_violation_negated_iff (a b : FactStatus) :
    (art30UseFiledNameDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art30_use_filed_name_violation_undetermined_iff (a b : FactStatus) :
    (art30UseFiledNameDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第30条第2款：境外非政府组织、中方合作单位应当于临时活动结束后三十日内将活动情况、资金使用情况等书面报送登记管理机关。 -/
@[legal_model] def art30ActivityReportDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_06_025", "2017-11-05"⟩ 30 "2"
        "境外非政府组织、中方合作单位应当于临时活动结束后三十日内将活动情况、资金使用情况等书面报送登记管理机关。"
     methods := [.literal]
     conclusion := "临时活动结束（`temporaryActivityEnded`）后，自活动结束之日起的日数（`daysToWrittenReport`）超过三十日仍未将活动情况、资金使用情况等书面报送登记管理机关的，违反第30条第2款三十日内书面报送的期限义务成立；三十日以内报送的不成立；日数未核定（none）且活动已结束的，未定；未开展或者未结束临时活动的不成立。"
     scopeNote := "只核第30条第2款境外非政府组织、中方合作单位应当于临时活动结束后三十日内将活动情况、资金使用情况等书面报送登记管理机关的期限义务。书面报送的具体格式与内容、境外非政府组织与中方合作单位之间何方报送的分配作为外部事实处理。`daysToWrittenReport` 为自临时活动结束之日起至书面报送登记管理机关之日止的日历日数；未核定的填 none。"
     externalFacts := [
       "临时活动是否结束（`temporaryActivityEnded`）",
       "自临时活动结束之日起至书面报送登记管理机关之日止的日数（`daysToWrittenReport`；未核定的填 none）"
     ] },
   fun temporaryActivityEnded daysToWrittenReport =>
     temporaryActivityEnded.and (match daysToWrittenReport with
       | none => .undetermined
       | some n => FactStatus.ofBool (30 < n))⟩

theorem art30_activity_report_spec_none (a : FactStatus) :
    art30ActivityReportDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art30_activity_report_spec_some (a : FactStatus) (n : Nat) :
    art30ActivityReportDeadline.expected a (some n) = a.and (FactStatus.ofBool (30 < n)) := by
  cases a <;> rfl

theorem art30_activity_report_spec_some_true (a : FactStatus) (n : Nat) (h : 30 < n) :
    art30ActivityReportDeadline.expected a (some n) = a := by
  rw [art30_activity_report_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art30_activity_report_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 30 < n) :
    art30ActivityReportDeadline.expected a (some n) = .negated := by
  rw [art30_activity_report_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art30_activity_report_iff (a : FactStatus) (d : Option Nat) :
    art30ActivityReportDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => 30 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art30_activity_report_spec_some_true _ _ h]
        simp [h]
      · rw [art30_activity_report_spec_some_false _ _ h]
        simp [h]

theorem art30_activity_report_negated_iff (a : FactStatus) (d : Option Nat) :
    art30ActivityReportDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 30 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art30_activity_report_spec_some_true _ _ h]
        simp [h]
      · rw [art30_activity_report_spec_some_false _ _ h]
        simp [h]

theorem art30_activity_report_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art30ActivityReportDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 30 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art30_activity_report_spec_some_true _ _ h]
        simp [h]
      · rw [art30_activity_report_spec_some_false _ _ h]
        simp [h]

theorem art30_activity_report_boundaries :
    art30ActivityReportDeadline.expected .established (some 31) = .established ∧
      art30ActivityReportDeadline.expected .undetermined (some 31) = .undetermined ∧
      art30ActivityReportDeadline.expected .negated (some 31) = .negated ∧
      art30ActivityReportDeadline.expected .established (some 30) = .negated := by
  decide

theorem art30_activity_report_unknown_boundaries :
    art30ActivityReportDeadline.expected .established none = .undetermined ∧
      art30ActivityReportDeadline.expected .undetermined none = .undetermined ∧
      art30ActivityReportDeadline.expected .negated none = .negated ∧
      art30ActivityReportDeadline.expected .established (some 30) = .negated := by
  decide

/-- 第32条：中国境内任何单位和个人不得接受未登记代表机构、开展临时活动未经备案的境外非政府组织的委托、资助，代理或者变相代理境外非政府组织在中国境内开展活动。 -/
@[legal_model] def art32UnlawfulRepresentationProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_06_025", "2017-11-05"⟩ 32 "1"
        "中国境内任何单位和个人不得接受未登记代表机构、开展临时活动未经备案的境外非政府组织的委托、资助，代理或者变相代理境外非政府组织在中国境内开展活动。"
     methods := [.literal]
     conclusion := "中国境内单位或者个人接受未登记代表机构、开展临时活动未经备案的境外非政府组织的委托、资助（`acceptedEntrustmentOrFunding`）或者代理、变相代理境外非政府组织在中国境内开展活动（`actedAsAgentOrDisguisedAgent`）的，违反第32条禁止成立；两者均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第32条中国境内任何单位和个人不得接受未登记代表机构、开展临时活动未经备案的境外非政府组织的委托、资助，代理或者变相代理境外非政府组织在中国境内开展活动的禁止。境外非政府组织是否未登记代表机构或者开展临时活动未经备案、是否构成代理或者变相代理作为外部事实提供。"
     externalFacts := [
       "是否接受未登记代表机构、开展临时活动未经备案的境外非政府组织的委托、资助（`acceptedEntrustmentOrFunding`）",
       "是否代理或者变相代理境外非政府组织在中国境内开展活动（`actedAsAgentOrDisguisedAgent`）"
     ] },
   fun acceptedEntrustmentOrFunding actedAsAgentOrDisguisedAgent =>
     acceptedEntrustmentOrFunding.or actedAsAgentOrDisguisedAgent⟩

theorem art32_unlawful_representation_iff (a b : FactStatus) :
    art32UnlawfulRepresentationProhibition.expected a b = .established ↔
      a = .established ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art32_unlawful_representation_negated_iff (a b : FactStatus) :
    art32UnlawfulRepresentationProhibition.expected a b = .negated ↔
      a = .negated ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art32_unlawful_representation_undetermined_iff (a b : FactStatus) :
    art32UnlawfulRepresentationProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∨ b = .established) ∧ ¬ (a = .negated ∧ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art32_unlawful_representation_boundaries :
    art32UnlawfulRepresentationProhibition.expected .established .negated = .established ∧
      art32UnlawfulRepresentationProhibition.expected .negated .established = .established ∧
      art32UnlawfulRepresentationProhibition.expected .negated .negated = .negated ∧
      art32UnlawfulRepresentationProhibition.expected .established .established = .established := by
  decide

theorem art32_unlawful_representation_unknown_boundaries :
    art32UnlawfulRepresentationProhibition.expected .undetermined .negated = .undetermined ∧
      art32UnlawfulRepresentationProhibition.expected .negated .undetermined = .undetermined ∧
      art32UnlawfulRepresentationProhibition.expected .established .undetermined = .established ∧
      art32UnlawfulRepresentationProhibition.expected .negated .negated = .negated := by
  decide
