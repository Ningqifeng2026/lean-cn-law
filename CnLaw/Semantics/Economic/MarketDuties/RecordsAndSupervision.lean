import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国会计法》：实际经济业务核算、虚假会计资料禁止、会计凭证审核与原始凭证、会计账簿登记基础、私设账簿禁止、账簿核对、财务会计报告签章、会计档案保管、账实不符处理、检举处理与保密、监督检查保密与配合

2024 年 6 月 28 日修正，2024 年 7 月 1 日施行。全国库经济法 `cn_05_004`。

第 9 条各单位必须根据实际发生的经济业务事项进行会计核算，任何单位不得以虚假的经济业务事项或者资料进行会计核算；
第 13 条任何单位和个人不得伪造、变造会计凭证、会计账簿及其他会计资料，不得提供虚假的财务会计报告；
第 14 条办理第 10 条所列经济业务事项必须填制或者取得原始凭证并及时送交会计机构，原始凭证记载的各项内容均不得涂改，原始凭证金额有错误的应当由出具单位重开，不得在原始凭证上更正；
第 15 条会计账簿登记必须以经过审核的会计凭证为依据；
第 16 条各单位发生的各项经济业务事项应当在依法设置的会计账簿上统一登记、核算，不得违反本法和国家统一的会计制度的规定私设会计账簿登记、核算；
第 17 条各单位应当定期将会计账簿记录与实物、款项及有关资料相互核对；
第 21 条财务会计报告应当由单位负责人和主管会计工作的负责人、会计机构负责人（会计主管人员）签名并盖章，设置总会计师的单位还须由总会计师签名并盖章；
第 23 条各单位对会计凭证、会计账簿、财务会计报告和其他会计资料应当建立档案，妥善保管；
第 27 条会计机构、会计人员发现会计账簿记录与实物、款项及有关资料不相符的，有权自行处理的应当及时处理，无权处理的应当立即向单位负责人报告；
第 28 条收到检举的部门、负责处理的部门应当为检举人保密；
第 32 条依法实施监督检查的部门及其工作人员对在监督检查中知悉的国家秘密、工作秘密、商业秘密、个人隐私、个人信息负有保密义务；
第 33 条各单位必须接受有关监督检查部门依法实施的监督检查，如实提供会计资料及有关情况，不得拒绝、隐匿、谎报。
-/

namespace CnLaw.Semantics.Economic.MarketDuties.RecordsAndSupervision
open CnLaw CnLaw.Organization

/-- 第9条第1款：各单位必须根据实际发生的经济业务事项进行会计核算，填制会计凭证，登记会计账簿，编制财务会计报告。 -/
@[legal_model] structure Art09AccountingBasisOutcome where
  /-- 发生经济业务事项时，根据实际发生的经济业务事项进行会计核算的义务成立 -/
  dutyApplies : FactStatus
  /-- 发生经济业务事项而未根据实际发生的经济业务事项进行会计核算 -/
  violated : FactStatus

@[legal_model] def art09AccountingBasisDuty :
    LegalModel (FactStatus → FactStatus → Art09AccountingBasisOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 9 "1"
        "各单位必须根据实际发生的经济业务事项进行会计核算，填制会计凭证，登记会计账簿，编制财务会计报告。"
     methods := [.literal]
     conclusion := "发生经济业务事项（`economicTransactionOccurred`）时，根据实际发生的经济业务事项进行会计核算（`accountedBasedOnActualTransaction`）的义务（`dutyApplies`）成立；义务成立而未根据实际发生的经济业务事项进行会计核算的，违反（`violated`）成立；义务成立而核算情况未定的，未定；未发生经济业务事项的，本模型不设该义务。"
     scopeNote := "只核第9条第1款各单位必须根据实际发生的经济业务事项进行会计核算的义务。经济业务事项是否实际发生、是否根据实际发生的经济业务事项进行会计核算作为外部事实提供；第9条第2款不得以虚假的经济业务事项或者资料进行会计核算另设禁止模型。"
     externalFacts := [
       "是否发生经济业务事项（`economicTransactionOccurred`）",
       "是否根据实际发生的经济业务事项进行会计核算（`accountedBasedOnActualTransaction`）"
     ] },
   fun economicTransactionOccurred accountedBasedOnActualTransaction =>
     let duty := economicTransactionOccurred
     { dutyApplies := duty
       violated := duty.and accountedBasedOnActualTransaction.not }⟩

theorem art09_accounting_basis_duty_iff (a b : FactStatus) :
    (art09AccountingBasisDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art09_accounting_basis_duty_negated_iff (a b : FactStatus) :
    (art09AccountingBasisDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art09_accounting_basis_duty_undetermined_iff (a b : FactStatus) :
    (art09AccountingBasisDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art09_accounting_basis_violation_iff (a b : FactStatus) :
    (art09AccountingBasisDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art09_accounting_basis_violation_negated_iff (a b : FactStatus) :
    (art09AccountingBasisDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art09_accounting_basis_violation_undetermined_iff (a b : FactStatus) :
    (art09AccountingBasisDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第9条第2款：任何单位不得以虚假的经济业务事项或者资料进行会计核算。 -/
@[legal_model] def art09FalseAccountingProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 9 "2"
        "任何单位不得以虚假的经济业务事项或者资料进行会计核算。"
     methods := [.literal]
     conclusion := "以虚假的经济业务事项（`falseTransaction`）或者虚假资料（`falseMaterials`）进行会计核算的，违反第9条第2款禁止成立；两者均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第9条第2款任何单位不得以虚假的经济业务事项或者资料进行会计核算的禁止。经济业务事项或者资料是否虚假作为外部事实提供；伪造、变造会计凭证、会计账簿或者提供虚假财务会计报告另设第13条模型。"
     externalFacts := [
       "是否以虚假的经济业务事项进行会计核算（`falseTransaction`）",
       "是否以虚假资料进行会计核算（`falseMaterials`）"
     ] },
   fun falseTransaction falseMaterials =>
     falseTransaction.or falseMaterials⟩

theorem art09_false_accounting_iff (a b : FactStatus) :
    art09FalseAccountingProhibition.expected a b = .established ↔
      a = .established ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art09_false_accounting_negated_iff (a b : FactStatus) :
    art09FalseAccountingProhibition.expected a b = .negated ↔
      a = .negated ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art09_false_accounting_undetermined_iff (a b : FactStatus) :
    art09FalseAccountingProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∨ b = .established) ∧ ¬ (a = .negated ∧ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art09_false_accounting_boundaries :
    art09FalseAccountingProhibition.expected .established .negated = .established ∧
      art09FalseAccountingProhibition.expected .negated .established = .established ∧
      art09FalseAccountingProhibition.expected .negated .negated = .negated ∧
      art09FalseAccountingProhibition.expected .established .established = .established := by
  decide

theorem art09_false_accounting_unknown_boundaries :
    art09FalseAccountingProhibition.expected .undetermined .negated = .undetermined ∧
      art09FalseAccountingProhibition.expected .negated .undetermined = .undetermined ∧
      art09FalseAccountingProhibition.expected .established .undetermined = .established ∧
      art09FalseAccountingProhibition.expected .negated .negated = .negated := by
  decide

/-- 第13条第3款：任何单位和个人不得伪造、变造会计凭证、会计账簿及其他会计资料，不得提供虚假的财务会计报告。 -/
@[legal_model] def art13ForgeryProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 13 "3"
        "任何单位和个人不得伪造、变造会计凭证、会计账簿及其他会计资料，不得提供虚假的财务会计报告。"
     methods := [.literal]
     conclusion := "伪造会计凭证、会计账簿及其他会计资料（`forgedAccountingMaterials`）、变造会计凭证、会计账簿及其他会计资料（`alteredAccountingMaterials`）或者提供虚假的财务会计报告（`providedFalseFinancialReport`）之一的，违反第13条第3款禁止成立；均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第13条第3款任何单位和个人不得伪造、变造会计凭证、会计账簿及其他会计资料，不得提供虚假的财务会计报告的禁止。是否属于伪造、变造或者虚假财务会计报告作为外部事实提供；第13条第1款与第2款会计资料应当符合国家统一的会计制度的规定另不在本模型展开。"
     externalFacts := [
       "是否伪造会计凭证、会计账簿及其他会计资料（`forgedAccountingMaterials`）",
       "是否变造会计凭证、会计账簿及其他会计资料（`alteredAccountingMaterials`）",
       "是否提供虚假的财务会计报告（`providedFalseFinancialReport`）"
     ] },
   fun forgedAccountingMaterials alteredAccountingMaterials providedFalseFinancialReport =>
     forgedAccountingMaterials.or (alteredAccountingMaterials.or providedFalseFinancialReport)⟩

theorem art13_forgery_iff (a b c : FactStatus) :
    art13ForgeryProhibition.expected a b c = .established ↔
      a = .established ∨ b = .established ∨ c = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art13_forgery_negated_iff (a b c : FactStatus) :
    art13ForgeryProhibition.expected a b c = .negated ↔
      a = .negated ∧ b = .negated ∧ c = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art13_forgery_undetermined_iff (a b c : FactStatus) :
    art13ForgeryProhibition.expected a b c = .undetermined ↔
      ¬ (a = .established ∨ b = .established ∨ c = .established) ∧
        ¬ (a = .negated ∧ b = .negated ∧ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art13_forgery_boundaries :
    art13ForgeryProhibition.expected .established .negated .negated = .established ∧
      art13ForgeryProhibition.expected .negated .negated .established = .established ∧
      art13ForgeryProhibition.expected .negated .negated .negated = .negated ∧
      art13ForgeryProhibition.expected .established .established .negated = .established := by
  decide

theorem art13_forgery_unknown_boundaries :
    art13ForgeryProhibition.expected .undetermined .negated .negated = .undetermined ∧
      art13ForgeryProhibition.expected .negated .undetermined .negated = .undetermined ∧
      art13ForgeryProhibition.expected .established .undetermined .negated = .established ∧
      art13ForgeryProhibition.expected .negated .negated .negated = .negated := by
  decide

/-- 第14条第2款：办理本法第十条所列的经济业务事项，必须填制或者取得原始凭证并及时送交会计机构。 -/
@[legal_model] structure Art14OriginalVoucherOutcome where
  /-- 办理第10条所列经济业务事项时，填制或者取得原始凭证并及时送交会计机构的义务成立 -/
  dutyApplies : FactStatus
  /-- 办理第10条所列经济业务事项而未填制或者取得原始凭证并及时送交会计机构 -/
  violated : FactStatus

@[legal_model] def art14OriginalVoucherDuty :
    LegalModel (FactStatus → FactStatus → Art14OriginalVoucherOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 14 "2"
        "办理本法第十条所列的经济业务事项，必须填制或者取得原始凭证并及时送交会计机构。"
     methods := [.literal]
     conclusion := "办理第10条所列经济业务事项（`handledMattersListedInArt10`）时，填制或者取得原始凭证并及时送交会计机构（`obtainedVoucherAndTimelySubmitted`）的义务（`dutyApplies`）成立；义务成立而未填制或者取得原始凭证并及时送交会计机构的，违反（`violated`）成立；义务成立而履行情况未定的，未定；未办理第10条所列事项的，本模型不设该义务。"
     scopeNote := "只核第14条第2款办理第10条所列经济业务事项必须填制或者取得原始凭证并及时送交会计机构的义务。办理事项是否属于第10条范围、是否及时送交作为外部事实提供；第14条第3款原始凭证审核与第14条第4款、第5款原始凭证错误更正及记账凭证编制另设模型或者不在本模型展开。"
     externalFacts := [
       "是否办理第10条所列经济业务事项（`handledMattersListedInArt10`）",
       "是否填制或者取得原始凭证并及时送交会计机构（`obtainedVoucherAndTimelySubmitted`）"
     ] },
   fun handledMattersListedInArt10 obtainedVoucherAndTimelySubmitted =>
     let duty := handledMattersListedInArt10
     { dutyApplies := duty
       violated := duty.and obtainedVoucherAndTimelySubmitted.not }⟩

theorem art14_original_voucher_duty_iff (a b : FactStatus) :
    (art14OriginalVoucherDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art14_original_voucher_duty_negated_iff (a b : FactStatus) :
    (art14OriginalVoucherDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art14_original_voucher_duty_undetermined_iff (a b : FactStatus) :
    (art14OriginalVoucherDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art14_original_voucher_violation_iff (a b : FactStatus) :
    (art14OriginalVoucherDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art14_original_voucher_violation_negated_iff (a b : FactStatus) :
    (art14OriginalVoucherDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art14_original_voucher_violation_undetermined_iff (a b : FactStatus) :
    (art14OriginalVoucherDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第14条第4款：原始凭证记载的各项内容均不得涂改；原始凭证金额有错误的，应当由出具单位重开，不得在原始凭证上更正。 -/
@[legal_model] def art14VoucherAlterationProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 14 "4"
        "原始凭证记载的各项内容均不得涂改；原始凭证有错误的，应当由出具单位重开或者更正，更正处应当加盖出具单位印章。原始凭证金额有错误的，应当由出具单位重开，不得在原始凭证上更正。"
     methods := [.literal]
     conclusion := "涂改原始凭证记载的各项内容（`alteredRecordedContent`）或者在原始凭证金额有错误时在原始凭证上更正而非由出具单位重开（`correctedAmountOnOriginalVoucher`）的，违反第14条第4款禁止成立；两者均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第14条第4款原始凭证记载的各项内容均不得涂改、原始凭证金额有错误的应当由出具单位重开而不得在原始凭证上更正两项禁止。是否属于涂改、是否在原始凭证上更正金额作为外部事实提供；原始凭证其他错误由出具单位重开或者更正以及更正处加盖出具单位印章另不在本模型设为义务。"
     externalFacts := [
       "是否涂改原始凭证记载的各项内容（`alteredRecordedContent`）",
       "是否在原凭证金额有错误时在原始凭证上更正（`correctedAmountOnOriginalVoucher`）"
     ] },
   fun alteredRecordedContent correctedAmountOnOriginalVoucher =>
     alteredRecordedContent.or correctedAmountOnOriginalVoucher⟩

theorem art14_voucher_alteration_iff (a b : FactStatus) :
    art14VoucherAlterationProhibition.expected a b = .established ↔
      a = .established ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art14_voucher_alteration_negated_iff (a b : FactStatus) :
    art14VoucherAlterationProhibition.expected a b = .negated ↔
      a = .negated ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art14_voucher_alteration_undetermined_iff (a b : FactStatus) :
    art14VoucherAlterationProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∨ b = .established) ∧ ¬ (a = .negated ∧ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art14_voucher_alteration_boundaries :
    art14VoucherAlterationProhibition.expected .established .negated = .established ∧
      art14VoucherAlterationProhibition.expected .negated .established = .established ∧
      art14VoucherAlterationProhibition.expected .negated .negated = .negated ∧
      art14VoucherAlterationProhibition.expected .established .established = .established := by
  decide

theorem art14_voucher_alteration_unknown_boundaries :
    art14VoucherAlterationProhibition.expected .undetermined .negated = .undetermined ∧
      art14VoucherAlterationProhibition.expected .negated .undetermined = .undetermined ∧
      art14VoucherAlterationProhibition.expected .established .undetermined = .established ∧
      art14VoucherAlterationProhibition.expected .negated .negated = .negated := by
  decide

/-- 第15条第1款：会计账簿登记，必须以经过审核的会计凭证为依据。 -/
@[legal_model] structure Art15BookRegistrationOutcome where
  /-- 登记会计账簿时，以经过审核的会计凭证为依据的义务成立 -/
  dutyApplies : FactStatus
  /-- 登记会计账簿而未以经过审核的会计凭证为依据 -/
  violated : FactStatus

@[legal_model] def art15BookRegistrationBasisDuty :
    LegalModel (FactStatus → FactStatus → Art15BookRegistrationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 15 "1"
        "会计账簿登记，必须以经过审核的会计凭证为依据，并符合有关法律、行政法规和国家统一的会计制度的规定。"
     methods := [.literal]
     conclusion := "登记会计账簿（`enteredBookRegistration`）时，以经过审核的会计凭证为依据（`basedOnVerifiedVouchers`）的义务（`dutyApplies`）成立；义务成立而未以经过审核的会计凭证为依据的，违反（`violated`）成立；义务成立而登记依据情况未定的，未定；未登记会计账簿的，本模型不设该义务。"
     scopeNote := "只核第15条第1款会计账簿登记必须以经过审核的会计凭证为依据的义务。会计凭证是否经过审核、是否以经过审核的会计凭证为依据作为外部事实提供；第15条第2款、第3款会计账簿连续编号与更正盖章以及电子计算机核算下登记更正另不在本模型展开。"
     externalFacts := [
       "是否登记会计账簿（`enteredBookRegistration`）",
       "是否以经过审核的会计凭证为依据（`basedOnVerifiedVouchers`）"
     ] },
   fun enteredBookRegistration basedOnVerifiedVouchers =>
     let duty := enteredBookRegistration
     { dutyApplies := duty
       violated := duty.and basedOnVerifiedVouchers.not }⟩

theorem art15_book_basis_duty_iff (a b : FactStatus) :
    (art15BookRegistrationBasisDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art15_book_basis_duty_negated_iff (a b : FactStatus) :
    (art15BookRegistrationBasisDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art15_book_basis_duty_undetermined_iff (a b : FactStatus) :
    (art15BookRegistrationBasisDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art15_book_basis_violation_iff (a b : FactStatus) :
    (art15BookRegistrationBasisDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art15_book_basis_violation_negated_iff (a b : FactStatus) :
    (art15BookRegistrationBasisDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art15_book_basis_violation_undetermined_iff (a b : FactStatus) :
    (art15BookRegistrationBasisDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第16条：各单位发生的各项经济业务事项应当在依法设置的会计账簿上统一登记、核算，不得违反本法和国家统一的会计制度的规定私设会计账簿登记、核算。 -/
@[legal_model] def art16PrivateBooksProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 16 "1"
        "各单位发生的各项经济业务事项应当在依法设置的会计账簿上统一登记、核算，不得违反本法和国家统一的会计制度的规定私设会计账簿登记、核算。"
     methods := [.literal]
     conclusion := "违反本法和国家统一的会计制度的规定私设会计账簿（`maintainedPrivateBooks`）或者在依法设置的会计账簿之外私设会计账簿登记、核算（`registeredOutsideStatutoryBooks`）的，违反第16条禁止成立；两者均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第16条任何单位不得违反本法和国家统一的会计制度的规定私设会计账簿登记、核算的禁止。会计账簿是否属于依法设置、是否属于私设作为外部事实提供。"
     externalFacts := [
       "是否违反规定私设会计账簿（`maintainedPrivateBooks`）",
       "是否在依法设置的会计账簿之外私设会计账簿登记、核算（`registeredOutsideStatutoryBooks`）"
     ] },
   fun maintainedPrivateBooks registeredOutsideStatutoryBooks =>
     maintainedPrivateBooks.or registeredOutsideStatutoryBooks⟩

theorem art16_private_books_iff (a b : FactStatus) :
    art16PrivateBooksProhibition.expected a b = .established ↔
      a = .established ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art16_private_books_negated_iff (a b : FactStatus) :
    art16PrivateBooksProhibition.expected a b = .negated ↔
      a = .negated ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art16_private_books_undetermined_iff (a b : FactStatus) :
    art16PrivateBooksProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∨ b = .established) ∧ ¬ (a = .negated ∧ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art16_private_books_boundaries :
    art16PrivateBooksProhibition.expected .established .negated = .established ∧
      art16PrivateBooksProhibition.expected .negated .established = .established ∧
      art16PrivateBooksProhibition.expected .negated .negated = .negated ∧
      art16PrivateBooksProhibition.expected .established .established = .established := by
  decide

theorem art16_private_books_unknown_boundaries :
    art16PrivateBooksProhibition.expected .undetermined .negated = .undetermined ∧
      art16PrivateBooksProhibition.expected .negated .undetermined = .undetermined ∧
      art16PrivateBooksProhibition.expected .established .undetermined = .established ∧
      art16PrivateBooksProhibition.expected .negated .negated = .negated := by
  decide

/-- 第17条：各单位应当定期将会计账簿记录与实物、款项及有关资料相互核对。 -/
@[legal_model] structure Art17ReconciliationOutcome where
  /-- 会计账簿记录存在时，定期将会计账簿记录与实物、款项及有关资料相互核对的义务成立 -/
  dutyApplies : FactStatus
  /-- 会计账簿记录存在而未定期将会计账簿记录与实物、款项及有关资料相互核对 -/
  violated : FactStatus

@[legal_model] def art17ReconciliationDuty :
    LegalModel (FactStatus → FactStatus → Art17ReconciliationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 17 "1"
        "各单位应当定期将会计账簿记录与实物、款项及有关资料相互核对，保证会计账簿记录与实物及款项的实有数额相符、会计账簿记录与会计凭证的有关内容相符、会计账簿之间相对应的记录相符、会计账簿记录与会计报表的有关内容相符。"
     methods := [.literal]
     conclusion := "存在会计账簿记录（`accountingRecordsExist`）时，定期将会计账簿记录与实物、款项及有关资料相互核对（`reconciledPeriodically`）的义务（`dutyApplies`）成立；义务成立而未定期核对的，违反（`violated`）成立；义务成立而核对情况未定的，未定；不存在会计账簿记录的，本模型不设该义务。"
     scopeNote := "只核第17条各单位应当定期将会计账簿记录与实物、款项及有关资料相互核对并保证各项相符的义务。是否定期核对以及各项相符结果作为外部事实提供；核对的具体期限与方式不在本模型展开。"
     externalFacts := [
       "是否存在会计账簿记录（`accountingRecordsExist`）",
       "是否定期将会计账簿记录与实物、款项及有关资料相互核对（`reconciledPeriodically`）"
     ] },
   fun accountingRecordsExist reconciledPeriodically =>
     let duty := accountingRecordsExist
     { dutyApplies := duty
       violated := duty.and reconciledPeriodically.not }⟩

theorem art17_reconciliation_duty_iff (a b : FactStatus) :
    (art17ReconciliationDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art17_reconciliation_duty_negated_iff (a b : FactStatus) :
    (art17ReconciliationDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art17_reconciliation_duty_undetermined_iff (a b : FactStatus) :
    (art17ReconciliationDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art17_reconciliation_violation_iff (a b : FactStatus) :
    (art17ReconciliationDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art17_reconciliation_violation_negated_iff (a b : FactStatus) :
    (art17ReconciliationDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art17_reconciliation_violation_undetermined_iff (a b : FactStatus) :
    (art17ReconciliationDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第21条：财务会计报告应当由单位负责人和主管会计工作的负责人、会计机构负责人（会计主管人员）签名并盖章。 -/
@[legal_model] structure Art21ReportSignatureOutcome where
  /-- 编制财务会计报告时，由单位负责人和主管会计工作的负责人、会计机构负责人签名并盖章的义务成立 -/
  dutyApplies : FactStatus
  /-- 编制财务会计报告而未由单位负责人和主管会计工作的负责人、会计机构负责人签名并盖章 -/
  violated : FactStatus

@[legal_model] def art21ReportSignatureDuty :
    LegalModel (FactStatus → FactStatus → Art21ReportSignatureOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 21 "1"
        "财务会计报告应当由单位负责人和主管会计工作的负责人、会计机构负责人（会计主管人员）签名并盖章；设置总会计师的单位，还须由总会计师签名并盖章。"
     methods := [.literal]
     conclusion := "编制财务会计报告（`financialReportPrepared`）时，由单位负责人和主管会计工作的负责人、会计机构负责人（会计主管人员）签名并盖章（`signedAndSealedByResponsiblePersons`）的义务（`dutyApplies`）成立；义务成立而未签名并盖章的，违反（`violated`）成立；义务成立而签章情况未定的，未定；未编制财务会计报告的，本模型不设该义务。"
     scopeNote := "只核第21条第1款财务会计报告应当由单位负责人和主管会计工作的负责人、会计机构负责人（会计主管人员）签名并盖章的义务。设置总会计师的单位还须由总会计师签名并盖章以及第21条第2款单位负责人保证财务会计报告真实完整另不在本模型设为义务。是否编制财务会计报告、是否签名并盖章作为外部事实提供。"
     externalFacts := [
       "是否编制财务会计报告（`financialReportPrepared`）",
       "是否由单位负责人和主管会计工作的负责人、会计机构负责人签名并盖章（`signedAndSealedByResponsiblePersons`）"
     ] },
   fun financialReportPrepared signedAndSealedByResponsiblePersons =>
     let duty := financialReportPrepared
     { dutyApplies := duty
       violated := duty.and signedAndSealedByResponsiblePersons.not }⟩

theorem art21_report_signature_duty_iff (a b : FactStatus) :
    (art21ReportSignatureDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art21_report_signature_duty_negated_iff (a b : FactStatus) :
    (art21ReportSignatureDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art21_report_signature_duty_undetermined_iff (a b : FactStatus) :
    (art21ReportSignatureDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art21_report_signature_violation_iff (a b : FactStatus) :
    (art21ReportSignatureDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art21_report_signature_violation_negated_iff (a b : FactStatus) :
    (art21ReportSignatureDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art21_report_signature_violation_undetermined_iff (a b : FactStatus) :
    (art21ReportSignatureDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第23条：各单位对会计凭证、会计账簿、财务会计报告和其他会计资料应当建立档案，妥善保管。 -/
@[legal_model] structure Art23ArchiveOutcome where
  /-- 形成会计凭证、会计账簿、财务会计报告和其他会计资料时，建立档案并妥善保管的义务成立 -/
  dutyApplies : FactStatus
  /-- 形成会计资料而未建立档案并妥善保管 -/
  violated : FactStatus

@[legal_model] def art23ArchiveDuty :
    LegalModel (FactStatus → FactStatus → Art23ArchiveOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 23 "1"
        "各单位对会计凭证、会计账簿、财务会计报告和其他会计资料应当建立档案，妥善保管。"
     methods := [.literal]
     conclusion := "形成会计凭证、会计账簿、财务会计报告和其他会计资料（`accountingDocumentsCreated`）时，建立档案并妥善保管（`archivedAndProperlyKept`）的义务（`dutyApplies`）成立；义务成立而未建立档案并妥善保管的，违反（`violated`）成立；义务成立而档案情况未定的，未定；未形成会计资料的，本模型不设该义务。"
     scopeNote := "只核第23条各单位对会计凭证、会计账簿、财务会计报告和其他会计资料应当建立档案、妥善保管的义务。会计档案的保管期限、销毁、安全保护等具体管理办法不在本模型展开。"
     externalFacts := [
       "是否形成会计凭证、会计账簿、财务会计报告和其他会计资料（`accountingDocumentsCreated`）",
       "是否建立档案并妥善保管（`archivedAndProperlyKept`）"
     ] },
   fun accountingDocumentsCreated archivedAndProperlyKept =>
     let duty := accountingDocumentsCreated
     { dutyApplies := duty
       violated := duty.and archivedAndProperlyKept.not }⟩

theorem art23_archive_duty_iff (a b : FactStatus) :
    (art23ArchiveDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art23_archive_duty_negated_iff (a b : FactStatus) :
    (art23ArchiveDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art23_archive_duty_undetermined_iff (a b : FactStatus) :
    (art23ArchiveDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art23_archive_violation_iff (a b : FactStatus) :
    (art23ArchiveDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art23_archive_violation_negated_iff (a b : FactStatus) :
    (art23ArchiveDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art23_archive_violation_undetermined_iff (a b : FactStatus) :
    (art23ArchiveDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第27条：会计机构、会计人员发现会计账簿记录与实物、款项及有关资料不相符的，按照国家统一的会计制度的规定有权自行处理的，应当及时处理；无权处理的，应当立即向单位负责人报告，请求查明原因，作出处理。 -/
@[legal_model] structure Art27DiscrepancyOutcome where
  /-- 发现会计账簿记录与实物、款项及有关资料不相符时，及时处理或者立即向单位负责人报告的义务成立 -/
  dutyApplies : FactStatus
  /-- 发现账实不符而未及时处理或者未立即向单位负责人报告 -/
  violated : FactStatus

@[legal_model] def art27DiscrepancyDuty :
    LegalModel (FactStatus → FactStatus → Art27DiscrepancyOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 27 "1"
        "会计机构、会计人员发现会计账簿记录与实物、款项及有关资料不相符的，按照国家统一的会计制度的规定有权自行处理的，应当及时处理；无权处理的，应当立即向单位负责人报告，请求查明原因，作出处理。"
     methods := [.literal]
     conclusion := "会计机构、会计人员发现会计账簿记录与实物、款项及有关资料不相符（`discrepancyFound`）时，按照国家统一的会计制度的规定及时处理或者立即向单位负责人报告（`timelyHandledOrReportedToHead`）的义务（`dutyApplies`）成立；义务成立而未及时处理或者未立即报告的，违反（`violated`）成立；义务成立而处理或者报告情况未定的，未定；未发现账实不符的，本模型不设该义务。"
     scopeNote := "只核第27条会计机构、会计人员发现会计账簿记录与实物、款项及有关资料不相符时及时处理或者立即向单位负责人报告的义务。有权自行处理与无权处理的区分、是否及时、是否立即报告作为外部事实提供。"
     externalFacts := [
       "是否发现会计账簿记录与实物、款项及有关资料不相符（`discrepancyFound`）",
       "是否及时处理或者立即向单位负责人报告（`timelyHandledOrReportedToHead`）"
     ] },
   fun discrepancyFound timelyHandledOrReportedToHead =>
     let duty := discrepancyFound
     { dutyApplies := duty
       violated := duty.and timelyHandledOrReportedToHead.not }⟩

theorem art27_discrepancy_duty_iff (a b : FactStatus) :
    (art27DiscrepancyDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art27_discrepancy_duty_negated_iff (a b : FactStatus) :
    (art27DiscrepancyDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art27_discrepancy_duty_undetermined_iff (a b : FactStatus) :
    (art27DiscrepancyDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art27_discrepancy_violation_iff (a b : FactStatus) :
    (art27DiscrepancyDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art27_discrepancy_violation_negated_iff (a b : FactStatus) :
    (art27DiscrepancyDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art27_discrepancy_violation_undetermined_iff (a b : FactStatus) :
    (art27DiscrepancyDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第28条第1款、第2款：收到检举的部门有权处理的应当依法按照职责分工及时处理，无权处理的应当及时移送有权处理的部门处理。 -/
@[legal_model] structure Art28WhistleblowerHandlingOutcome where
  /-- 收到检举时，依法按照职责分工及时处理或者及时移送有权处理的部门的义务成立 -/
  dutyApplies : FactStatus
  /-- 收到检举而未及时处理或者未及时移送有权处理的部门 -/
  violated : FactStatus

@[legal_model] def art28WhistleblowerHandlingDuty :
    LegalModel (FactStatus → FactStatus → Art28WhistleblowerHandlingOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 28 "1"
        "任何单位和个人对违反本法和国家统一的会计制度规定的行为，有权检举。收到检举的部门有权处理的，应当依法按照职责分工及时处理；无权处理的，应当及时移送有权处理的部门处理。"
     methods := [.literal]
     conclusion := "收到检举（`whistleblowerReportReceived`）时，依法按照职责分工及时处理或者及时移送有权处理的部门（`handledOrTransferredTimely`）的义务（`dutyApplies`）成立；义务成立而未及时处理或者未及时移送的，违反（`violated`）成立；义务成立而处理情况未定的，未定；未收到检举的，本模型不设该义务。"
     scopeNote := "只核第28条第1款、第2款收到检举的部门有权处理的应当依法按照职责分工及时处理、无权处理的应当及时移送有权处理的部门处理的义务。收到检举的部门是否有权处理、是否及时作为外部事实提供；第28条第3款为检举人保密另设禁止模型。"
     externalFacts := [
       "是否收到检举（`whistleblowerReportReceived`）",
       "是否依法按照职责分工及时处理或者及时移送有权处理的部门（`handledOrTransferredTimely`）"
     ] },
   fun whistleblowerReportReceived handledOrTransferredTimely =>
     let duty := whistleblowerReportReceived
     { dutyApplies := duty
       violated := duty.and handledOrTransferredTimely.not }⟩

theorem art28_whistleblower_handling_duty_iff (a b : FactStatus) :
    (art28WhistleblowerHandlingDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art28_whistleblower_handling_duty_negated_iff (a b : FactStatus) :
    (art28WhistleblowerHandlingDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art28_whistleblower_handling_duty_undetermined_iff (a b : FactStatus) :
    (art28WhistleblowerHandlingDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art28_whistleblower_handling_violation_iff (a b : FactStatus) :
    (art28WhistleblowerHandlingDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art28_whistleblower_handling_violation_negated_iff (a b : FactStatus) :
    (art28WhistleblowerHandlingDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art28_whistleblower_handling_violation_undetermined_iff (a b : FactStatus) :
    (art28WhistleblowerHandlingDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第28条第3款：收到检举的部门、负责处理的部门应当为检举人保密，不得将检举人姓名和检举材料转给被检举单位和被检举人个人。 -/
@[legal_model] def art28WhistleblowerConfidentiality :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 28 "3"
        "收到检举的部门、负责处理的部门应当为检举人保密，不得将检举人姓名和检举材料转给被检举单位和被检举人个人。"
     methods := [.literal]
     conclusion := "收到检举的部门、负责处理的部门将检举人姓名转给被检举单位和被检举人个人（`transferredInformantName`）或者将检举材料转给被检举单位和被检举人个人（`transferredReportMaterials`）的，违反第28条第3款禁止成立；两者均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第28条第3款收到检举的部门、负责处理的部门应当为检举人保密，不得将检举人姓名和检举材料转给被检举单位和被检举人个人的禁止。是否转给被检举单位和被检举人个人作为外部事实提供；其他保密形式不在本模型展开。"
     externalFacts := [
       "是否将检举人姓名转给被检举单位和被检举人个人（`transferredInformantName`）",
       "是否将检举材料转给被检举单位和被检举人个人（`transferredReportMaterials`）"
     ] },
   fun transferredInformantName transferredReportMaterials =>
     transferredInformantName.or transferredReportMaterials⟩

theorem art28_whistleblower_confidentiality_iff (a b : FactStatus) :
    art28WhistleblowerConfidentiality.expected a b = .established ↔
      a = .established ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art28_whistleblower_confidentiality_negated_iff (a b : FactStatus) :
    art28WhistleblowerConfidentiality.expected a b = .negated ↔
      a = .negated ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art28_whistleblower_confidentiality_undetermined_iff (a b : FactStatus) :
    art28WhistleblowerConfidentiality.expected a b = .undetermined ↔
      ¬ (a = .established ∨ b = .established) ∧ ¬ (a = .negated ∧ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art28_whistleblower_confidentiality_boundaries :
    art28WhistleblowerConfidentiality.expected .established .negated = .established ∧
      art28WhistleblowerConfidentiality.expected .negated .established = .established ∧
      art28WhistleblowerConfidentiality.expected .negated .negated = .negated ∧
      art28WhistleblowerConfidentiality.expected .established .established = .established := by
  decide

theorem art28_whistleblower_confidentiality_unknown_boundaries :
    art28WhistleblowerConfidentiality.expected .undetermined .negated = .undetermined ∧
      art28WhistleblowerConfidentiality.expected .negated .undetermined = .undetermined ∧
      art28WhistleblowerConfidentiality.expected .established .undetermined = .established ∧
      art28WhistleblowerConfidentiality.expected .negated .negated = .negated := by
  decide

/-- 第32条：依法对有关单位的会计资料实施监督检查的部门及其工作人员对在监督检查中知悉的国家秘密、工作秘密、商业秘密、个人隐私、个人信息负有保密义务。 -/
@[legal_model] def art32InspectorConfidentiality :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 32 "1"
        "依法对有关单位的会计资料实施监督检查的部门及其工作人员对在监督检查中知悉的国家秘密、工作秘密、商业秘密、个人隐私、个人信息负有保密义务。"
     methods := [.literal]
     conclusion := "依法实施监督检查的部门及其工作人员在监督检查中知悉国家秘密、工作秘密、商业秘密、个人隐私、个人信息（`learnedSecretsInSupervision`）且泄露或者不当使用该等秘密、隐私、信息（`disclosedOrMisusedSecrets`）的，违反第32条保密义务成立；未在监督检查中知悉或者未泄露、未不当使用的，违反否定；混合待核的，未定。"
     scopeNote := "只核第32条依法对有关单位的会计资料实施监督检查的部门及其工作人员对在监督检查中知悉的国家秘密、工作秘密、商业秘密、个人隐私、个人信息的保密义务。是否知悉、是否泄露或者不当使用作为外部事实提供；保密的具体范围与形式不在本模型展开。"
     externalFacts := [
       "是否在监督检查中知悉国家秘密、工作秘密、商业秘密、个人隐私、个人信息（`learnedSecretsInSupervision`）",
       "是否泄露或者不当使用该等秘密、隐私、信息（`disclosedOrMisusedSecrets`）"
     ] },
   fun learnedSecretsInSupervision disclosedOrMisusedSecrets =>
     learnedSecretsInSupervision.and disclosedOrMisusedSecrets⟩

theorem art32_inspector_confidentiality_iff (a b : FactStatus) :
    art32InspectorConfidentiality.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art32_inspector_confidentiality_negated_iff (a b : FactStatus) :
    art32InspectorConfidentiality.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art32_inspector_confidentiality_undetermined_iff (a b : FactStatus) :
    art32InspectorConfidentiality.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧ ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art32_inspector_confidentiality_boundaries :
    art32InspectorConfidentiality.expected .established .established = .established ∧
      art32InspectorConfidentiality.expected .negated .established = .negated ∧
      art32InspectorConfidentiality.expected .established .negated = .negated ∧
      art32InspectorConfidentiality.expected .negated .negated = .negated := by
  decide

theorem art32_inspector_confidentiality_unknown_boundaries :
    art32InspectorConfidentiality.expected .undetermined .established = .undetermined ∧
      art32InspectorConfidentiality.expected .established .undetermined = .undetermined ∧
      art32InspectorConfidentiality.expected .negated .undetermined = .negated ∧
      art32InspectorConfidentiality.expected .undetermined .negated = .negated := by
  decide

/-- 第33条：各单位必须依照有关法律、行政法规的规定，接受有关监督检查部门依法实施的监督检查，如实提供会计凭证、会计账簿、财务会计报告和其他会计资料以及有关情况，不得拒绝、隐匿、谎报。 -/
@[legal_model] def art33InspectionCooperationProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_004", "2024-07-01"⟩ 33 "1"
        "各单位必须依照有关法律、行政法规的规定，接受有关监督检查部门依法实施的监督检查，如实提供会计凭证、会计账簿、财务会计报告和其他会计资料以及有关情况，不得拒绝、隐匿、谎报。"
     methods := [.literal]
     conclusion := "拒绝监督检查部门依法实施的监督检查（`refusedSupervision`）、隐匿会计凭证、会计账簿、财务会计报告和其他会计资料以及有关情况（`concealedMaterials`）或者谎报情况（`madeFalseReport`）之一的，违反第33条禁止成立；均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第33条各单位不得拒绝、隐匿、谎报的禁止。是否属于依法实施的监督检查、是否如实提供作为外部事实提供；如实提供会计资料以及有关情况的具体要求不在本模型设为义务。"
     externalFacts := [
       "是否拒绝监督检查部门依法实施的监督检查（`refusedSupervision`）",
       "是否隐匿会计凭证、会计账簿、财务会计报告和其他会计资料以及有关情况（`concealedMaterials`）",
       "是否谎报情况（`madeFalseReport`）"
     ] },
   fun refusedSupervision concealedMaterials madeFalseReport =>
     refusedSupervision.or (concealedMaterials.or madeFalseReport)⟩

theorem art33_inspection_cooperation_iff (a b c : FactStatus) :
    art33InspectionCooperationProhibition.expected a b c = .established ↔
      a = .established ∨ b = .established ∨ c = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art33_inspection_cooperation_negated_iff (a b c : FactStatus) :
    art33InspectionCooperationProhibition.expected a b c = .negated ↔
      a = .negated ∧ b = .negated ∧ c = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art33_inspection_cooperation_undetermined_iff (a b c : FactStatus) :
    art33InspectionCooperationProhibition.expected a b c = .undetermined ↔
      ¬ (a = .established ∨ b = .established ∨ c = .established) ∧
        ¬ (a = .negated ∧ b = .negated ∧ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art33_inspection_cooperation_boundaries :
    art33InspectionCooperationProhibition.expected .established .negated .negated = .established ∧
      art33InspectionCooperationProhibition.expected .negated .negated .established = .established ∧
      art33InspectionCooperationProhibition.expected .negated .negated .negated = .negated ∧
      art33InspectionCooperationProhibition.expected .established .established .negated = .established := by
  decide

theorem art33_inspection_cooperation_unknown_boundaries :
    art33InspectionCooperationProhibition.expected .undetermined .negated .negated = .undetermined ∧
      art33InspectionCooperationProhibition.expected .negated .undetermined .negated = .undetermined ∧
      art33InspectionCooperationProhibition.expected .established .undetermined .negated = .established ∧
      art33InspectionCooperationProhibition.expected .negated .negated .negated = .negated := by
  decide
