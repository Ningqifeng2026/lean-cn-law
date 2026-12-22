import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国注册会计师法》：利害关系回避、商业秘密保密、拒绝出具报告的违法报告禁止、执业准则工作程序、报告隐瞒与不予指明禁止、注册会计师七项禁止行为、会计师事务所禁止行为、设立审批与备案重新审查期限

2014 年 8 月 31 日修正，2014 年 8 月 31 日施行。全国库经济法 `cn_05_017`。

第 18 条注册会计师与委托人有利害关系的，应当回避；委托人有权要求其回避。
第 19 条注册会计师对在执行业务中知悉的商业秘密，负有保密义务。
第 20 条注册会计师执行审计业务，遇有委托人示意其作不实或者不当证明、委托人故意不提供有关会计资料和文件、因委托人有其他不合理要求致使注册会计师出具的报告不能对财务会计的重要事项作出正确表述之一的，应当拒绝出具有关报告。
第 21 条注册会计师执行审计业务，必须按照执业准则、规则确定的工作程序出具报告；注册会计师执行审计业务出具报告时，不得有明知委托人对重要事项的财务会计处理与国家有关规定相抵触而不予指明、明知委托人的财务会计处理会直接损害报告使用人或者其他利害关系人的利益而予以隐瞒或者作不实的报告、明知委托人的财务会计处理会导致报告使用人或者其他利害关系人产生重大误解而不予指明、明知委托人的会计报表的重要事项有其他不实的内容而不予指明等行为。
第 22 条注册会计师不得在执行审计业务期间法律、行政法规规定不得买卖被审计单位股票、债券或者不得购买被审计单位或者个人其他财产的期限内买卖被审计单位的股票、债券或者购买被审计单位或者个人所拥有的其他财产，不得索取、收受委托合同约定以外的酬金或者其他财物或者利用执行业务之便谋取其他不正当的利益，不得接受委托催收债款，不得允许他人以本人名义执行业务，不得同时在两个或者两个以上的会计师事务所执行业务，不得对其能力进行广告宣传以招揽业务。
第 26 条审批机关应当自收到申请文件之日起三十日内决定批准或者不批准；省、自治区、直辖市人民政府财政部门批准的会计师事务所应当报国务院财政部门备案，国务院财政部门发现批准不当的应当自收到备案报告之日起三十日内通知原审批机关重新审查。
第 32 条会计师事务所不得有本法第二十二条第（一）项至第（四）项、第（六）项、第（七）项所列的行为。
-/

namespace CnLaw.Semantics.Economic.MarketDuties.CpaPracticeAndReporting
open CnLaw CnLaw.Organization

/-- 第18条：注册会计师与委托人有利害关系的，应当回避。 -/
@[legal_model] structure Art18RecusalOutcome where
  /-- 注册会计师与委托人有利害关系时，回避义务成立 -/
  dutyApplies : FactStatus
  /-- 注册会计师与委托人有利害关系而未回避 -/
  violated : FactStatus

@[legal_model] def art18RecusalDuty :
    LegalModel (FactStatus → FactStatus → Art18RecusalOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_05_017", "2014-08-31"⟩ 18 "1"
        "注册会计师与委托人有利害关系的，应当回避；委托人有权要求其回避。"
     methods := [.literal]
     conclusion := "注册会计师与委托人有利害关系（`interestedPartyRelationship`）时，回避（`recused`）的义务（`dutyApplies`）成立；义务成立而未回避的，违反（`violated`）成立；义务成立而回避情况未定的，未定；不存在利害关系的，本模型不设该义务。"
     scopeNote := "只核第18条注册会计师与委托人有利害关系的应当回避的义务。是否存在利害关系、是否回避作为外部事实提供；委托人要求其回避的权利另不在本模型展开。"
     externalFacts := [
       "注册会计师与委托人是否有利害关系（`interestedPartyRelationship`）",
       "注册会计师是否回避（`recused`）"
     ] },
   fun interestedPartyRelationship recused =>
     let duty := interestedPartyRelationship
     { dutyApplies := duty
       violated := duty.and recused.not }⟩

theorem art18_recusal_duty_iff (a b : FactStatus) :
    (art18RecusalDuty.expected a b).dutyApplies = .established ↔
      a = .established := by
  cases a <;> cases b <;> decide

theorem art18_recusal_duty_negated_iff (a b : FactStatus) :
    (art18RecusalDuty.expected a b).dutyApplies = .negated ↔
      a = .negated := by
  cases a <;> cases b <;> decide

theorem art18_recusal_duty_undetermined_iff (a b : FactStatus) :
    (art18RecusalDuty.expected a b).dutyApplies = .undetermined ↔
      a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art18_recusal_violation_iff (a b : FactStatus) :
    (art18RecusalDuty.expected a b).violated = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art18_recusal_violation_negated_iff (a b : FactStatus) :
    (art18RecusalDuty.expected a b).violated = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art18_recusal_violation_undetermined_iff (a b : FactStatus) :
    (art18RecusalDuty.expected a b).violated = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

/-- 第19条：注册会计师对在执行业务中知悉的商业秘密，负有保密义务。 -/
@[legal_model] def art19ConfidentialityProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_017", "2014-08-31"⟩ 19 "1"
        "注册会计师对在执行业务中知悉的商业秘密，负有保密义务。"
     methods := [.literal]
     conclusion := "注册会计师在执行业务中知悉商业秘密（`learnedTradeSecretsInPractice`）且泄露该商业秘密（`disclosedTradeSecrets`）的，违反第19条保密义务成立；未在执行业务中知悉或者未泄露的，违反否定；混合待核的，未定。"
     scopeNote := "只核第19条注册会计师对在执行业务中知悉的商业秘密负有保密义务。是否在执行业务中知悉、是否属于商业秘密、是否泄露作为外部事实提供；保密义务的其他形式与例外不在本模型展开。"
     externalFacts := [
       "注册会计师是否在执行业务中知悉商业秘密（`learnedTradeSecretsInPractice`）",
       "是否泄露该商业秘密（`disclosedTradeSecrets`）"
     ] },
   fun learnedTradeSecretsInPractice disclosedTradeSecrets =>
     learnedTradeSecretsInPractice.and disclosedTradeSecrets⟩

theorem art19_confidentiality_iff (a b : FactStatus) :
    art19ConfidentialityProhibition.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art19_confidentiality_negated_iff (a b : FactStatus) :
    art19ConfidentialityProhibition.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art19_confidentiality_undetermined_iff (a b : FactStatus) :
    art19ConfidentialityProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .established) ∧ ¬ (a = .negated ∨ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art19_confidentiality_boundaries :
    art19ConfidentialityProhibition.expected .established .established = .established ∧
      art19ConfidentialityProhibition.expected .negated .established = .negated ∧
      art19ConfidentialityProhibition.expected .established .negated = .negated ∧
      art19ConfidentialityProhibition.expected .negated .negated = .negated := by
  decide

theorem art19_confidentiality_unknown_boundaries :
    art19ConfidentialityProhibition.expected .undetermined .established = .undetermined ∧
      art19ConfidentialityProhibition.expected .established .undetermined = .undetermined ∧
      art19ConfidentialityProhibition.expected .negated .undetermined = .negated ∧
      art19ConfidentialityProhibition.expected .undetermined .negated = .negated := by
  decide

/-- 第20条：注册会计师执行审计业务，遇有委托人示意其作不实或者不当证明、委托人故意不提供有关会计资料和文件、因委托人有其他不合理要求致使注册会计师出具的报告不能对财务会计的重要事项作出正确表述情形之一的，应当拒绝出具有关报告。 -/
@[legal_model] def art20RefuseReportProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_017", "2014-08-31"⟩ 20 "1"
        "注册会计师执行审计业务，遇有下列情形之一的，应当拒绝出具有关报告：（一）委托人示意其作不实或者不当证明的；（二）委托人故意不提供有关会计资料和文件的；（三）因委托人有其他不合理要求，致使注册会计师出具的报告不能对财务会计的重要事项作出正确表述的。"
     methods := [.literal]
     conclusion := "注册会计师执行审计业务出具报告（`reportIssued`）且遇有委托人示意其作不实或者不当证明（`clientIndicatedFalseOrImproper`）、委托人故意不提供有关会计资料和文件（`clientDeliberatelyWithheld`）或者因委托人有其他不合理要求致使报告不能对财务会计的重要事项作出正确表述（`otherUnreasonableDemands`）之一而未拒绝出具有关报告的，违反第20条应当拒绝出具报告的禁止成立；未出具报告或者不存在所列情形之一的，违反否定；混合待核的，未定。"
     scopeNote := "只核第20条注册会计师执行审计业务遇有第（一）项至第（三）项情形之一应当拒绝出具有关报告的禁止。是否存在所列情形、是否出具报告作为外部事实提供；出具报告后的其他责任不在本模型展开。"
     externalFacts := [
       "注册会计师是否执行审计业务出具报告（`reportIssued`）",
       "委托人是否示意其作不实或者不当证明（`clientIndicatedFalseOrImproper`）",
       "委托人是否故意不提供有关会计资料和文件（`clientDeliberatelyWithheld`）",
       "是否因委托人有其他不合理要求致使报告不能对财务会计的重要事项作出正确表述（`otherUnreasonableDemands`）"
     ] },
   fun reportIssued clientIndicatedFalseOrImproper clientDeliberatelyWithheld otherUnreasonableDemands =>
     reportIssued.and (clientIndicatedFalseOrImproper.or (clientDeliberatelyWithheld.or otherUnreasonableDemands))⟩

theorem art20_refuse_report_iff (a b c d : FactStatus) :
    art20RefuseReportProhibition.expected a b c d = .established ↔
      a = .established ∧ (b = .established ∨ c = .established ∨ d = .established) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art20_refuse_report_negated_iff (a b c d : FactStatus) :
    art20RefuseReportProhibition.expected a b c d = .negated ↔
      a = .negated ∨ (b = .negated ∧ c = .negated ∧ d = .negated) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art20_refuse_report_undetermined_iff (a b c d : FactStatus) :
    art20RefuseReportProhibition.expected a b c d = .undetermined ↔
      ¬ (a = .established ∧ (b = .established ∨ c = .established ∨ d = .established)) ∧
        ¬ (a = .negated ∨ (b = .negated ∧ c = .negated ∧ d = .negated)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art20_refuse_report_boundaries :
    art20RefuseReportProhibition.expected .established .established .negated .negated = .established ∧
      art20RefuseReportProhibition.expected .established .negated .negated .established = .established ∧
      art20RefuseReportProhibition.expected .negated .established .negated .negated = .negated ∧
      art20RefuseReportProhibition.expected .established .negated .negated .negated = .negated := by
  decide

theorem art20_refuse_report_unknown_boundaries :
    art20RefuseReportProhibition.expected .established .undetermined .negated .negated = .undetermined ∧
      art20RefuseReportProhibition.expected .undetermined .established .negated .negated = .undetermined ∧
      art20RefuseReportProhibition.expected .negated .undetermined .negated .negated = .negated ∧
      art20RefuseReportProhibition.expected .established .negated .negated .undetermined = .undetermined := by
  decide

/-- 第21条第1款：注册会计师执行审计业务，必须按照执业准则、规则确定的工作程序出具报告。 -/
@[legal_model] def art21ReportProcedureViolation :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_017", "2014-08-31"⟩ 21 "1"
        "注册会计师执行审计业务，必须按照执业准则、规则确定的工作程序出具报告。"
     methods := [.literal]
     conclusion := "注册会计师执行审计业务出具报告（`reportIssued`）而未按照执业准则、规则确定的工作程序出具报告（`followedRequiredProcedures` 否定）的，违反第21条第1款成立；按工作程序出具报告的，违反否定；混合待核的，未定。"
     scopeNote := "只核第21条第1款注册会计师执行审计业务必须按照执业准则、规则确定的工作程序出具报告的禁止性义务。工作程序是否符合执业准则、规则作为外部事实提供；执业准则、规则的具体内容不在本模型展开。"
     externalFacts := [
       "注册会计师是否执行审计业务出具报告（`reportIssued`）",
       "是否按照执业准则、规则确定的工作程序出具报告（`followedRequiredProcedures`）"
     ] },
   fun reportIssued followedRequiredProcedures =>
     reportIssued.and followedRequiredProcedures.not⟩

theorem art21_report_procedure_iff (a b : FactStatus) :
    art21ReportProcedureViolation.expected a b = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art21_report_procedure_negated_iff (a b : FactStatus) :
    art21ReportProcedureViolation.expected a b = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art21_report_procedure_undetermined_iff (a b : FactStatus) :
    art21ReportProcedureViolation.expected a b = .undetermined ↔
      ¬ (a = .established ∧ b = .negated) ∧ ¬ (a = .negated ∨ b = .established) := by
  cases a <;> cases b <;> decide

theorem art21_report_procedure_boundaries :
    art21ReportProcedureViolation.expected .established .negated = .established ∧
      art21ReportProcedureViolation.expected .negated .negated = .negated ∧
      art21ReportProcedureViolation.expected .established .established = .negated ∧
      art21ReportProcedureViolation.expected .negated .established = .negated := by
  decide

theorem art21_report_procedure_unknown_boundaries :
    art21ReportProcedureViolation.expected .undetermined .negated = .undetermined ∧
      art21ReportProcedureViolation.expected .established .undetermined = .undetermined ∧
      art21ReportProcedureViolation.expected .negated .undetermined = .negated ∧
      art21ReportProcedureViolation.expected .undetermined .established = .negated := by
  decide

/-- 第21条第2款：注册会计师执行审计业务出具报告时，不得有明知委托人对重要事项的财务会计处理与国家有关规定相抵触而不予指明、明知委托人的财务会计处理会直接损害报告使用人或者其他利害关系人的利益而予以隐瞒或者作不实的报告、明知委托人的财务会计处理会导致报告使用人或者其他利害关系人产生重大误解而不予指明、明知委托人的会计报表的重要事项有其他不实的内容而不予指明等行为。 -/
@[legal_model] def art21OmissionProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_017", "2014-08-31"⟩ 21 "2"
        "注册会计师执行审计业务出具报告时，不得有下列行为：（一）明知委托人对重要事项的财务会计处理与国家有关规定相抵触，而不予指明；（二）明知委托人的财务会计处理会直接损害报告使用人或者其他利害关系人的利益，而予以隐瞒或者作不实的报告；（三）明知委托人的财务会计处理会导致报告使用人或者其他利害关系人产生重大误解，而不予指明；（四）明知委托人的会计报表的重要事项有其他不实的内容，而不予指明。"
     methods := [.literal]
     conclusion := "注册会计师执行审计业务出具报告时，明知委托人对重要事项的财务会计处理与国家有关规定相抵触而不予指明（`failedToIndicateConflict`）、明知财务会计处理会直接损害报告使用人或者其他利害关系人的利益而予以隐瞒或者作不实报告（`concealedKnownHarm`）、明知财务会计处理会导致报告使用人或者其他利害关系人产生重大误解而不予指明（`failedToIndicateMisunderstanding`）或者明知会计报表的重要事项有其他不实内容而不予指明（`failedToIndicateOtherUntruth`）之一的，违反第21条第2款禁止成立；均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第21条第2款第（一）项至第（四）项注册会计师执行审计业务出具报告时的禁止行为。是否明知、是否属于重要事项、是否不实内容作为外部事实提供；第21条第3款按照执业准则、规则应当知道的适用前款规定、第21条第4款法律责任另不在本模型展开。"
     externalFacts := [
       "是否明知委托人对重要事项的财务会计处理与国家有关规定相抵触而不予指明（`failedToIndicateConflict`）",
       "是否明知委托人的财务会计处理会直接损害报告使用人或者其他利害关系人的利益而予以隐瞒或者作不实的报告（`concealedKnownHarm`）",
       "是否明知委托人的财务会计处理会导致报告使用人或者其他利害关系人产生重大误解而不予指明（`failedToIndicateMisunderstanding`）",
       "是否明知委托人的会计报表的重要事项有其他不实的内容而不予指明（`failedToIndicateOtherUntruth`）"
     ] },
   fun failedToIndicateConflict concealedKnownHarm failedToIndicateMisunderstanding failedToIndicateOtherUntruth =>
     failedToIndicateConflict.or (concealedKnownHarm.or (failedToIndicateMisunderstanding.or failedToIndicateOtherUntruth))⟩

theorem art21_omission_iff (a b c d : FactStatus) :
    art21OmissionProhibition.expected a b c d = .established ↔
      a = .established ∨ b = .established ∨ c = .established ∨ d = .established := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art21_omission_negated_iff (a b c d : FactStatus) :
    art21OmissionProhibition.expected a b c d = .negated ↔
      a = .negated ∧ b = .negated ∧ c = .negated ∧ d = .negated := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art21_omission_undetermined_iff (a b c d : FactStatus) :
    art21OmissionProhibition.expected a b c d = .undetermined ↔
      ¬ (a = .established ∨ b = .established ∨ c = .established ∨ d = .established) ∧
        ¬ (a = .negated ∧ b = .negated ∧ c = .negated ∧ d = .negated) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art21_omission_boundaries :
    art21OmissionProhibition.expected .established .negated .negated .negated = .established ∧
      art21OmissionProhibition.expected .negated .negated .negated .established = .established ∧
      art21OmissionProhibition.expected .negated .negated .negated .negated = .negated ∧
      art21OmissionProhibition.expected .established .established .negated .negated = .established := by
  decide

theorem art21_omission_unknown_boundaries :
    art21OmissionProhibition.expected .undetermined .negated .negated .negated = .undetermined ∧
      art21OmissionProhibition.expected .negated .undetermined .negated .negated = .undetermined ∧
      art21OmissionProhibition.expected .established .undetermined .negated .negated = .established ∧
      art21OmissionProhibition.expected .negated .negated .negated .negated = .negated := by
  decide

/-- 第22条：注册会计师不得在执行审计业务期间法律、行政法规规定不得买卖被审计单位的股票、债券或者不得购买被审计单位或者个人的其他财产的期限内买卖被审计单位的股票、债券或者购买被审计单位或者个人所拥有的其他财产，不得索取、收受委托合同约定以外的酬金或者其他财物或者利用执行业务之便谋取其他不正当的利益，不得接受委托催收债款，不得允许他人以本人名义执行业务。 -/
@[legal_model] def art22ProhibitedConduct :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_017", "2014-08-31"⟩ 22 "1"
        "注册会计师不得有下列行为：（一）在执行审计业务期间，在法律、行政法规规定不得买卖被审计单位的股票、债券或者不得购买被审计单位或者个人的其他财产的期限内，买卖被审计单位的股票、债券或者购买被审计单位或者个人所拥有的其他财产；（二）索取、收受委托合同约定以外的酬金或者其他财物，或者利用执行业务之便，谋取其他不正当的利益；（三）接受委托催收债款；（四）允许他人以本人名义执行业务。"
     methods := [.literal]
     conclusion := "注册会计师买卖被审计单位的股票、债券或者购买被审计单位或者个人所拥有的其他财产（`tradedClientSecurities`）、索取、收受委托合同约定以外的酬金或者其他财物或者利用执行业务之便谋取其他不正当的利益（`solicitedExtraRemuneration`）、接受委托催收债款（`acceptedDebtCollection`）或者允许他人以本人名义执行业务（`lentOwnName`）之一的，违反第22条禁止成立；均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第22条第（一）项至第（四）项所列注册会计师禁止行为。是否在被禁止的期限内买卖或者购买、是否属于合同约定以外的酬金或者其他财物、是否不正当利益作为外部事实提供；第22条第（五）项至第（七）项同时在两个或者两个以上会计师事务所执行业务、对其能力进行广告宣传以招揽业务、违反法律行政法规的其他行为另设第22条另一模型或者不在本模型展开。"
     externalFacts := [
       "是否买卖被审计单位的股票、债券或者购买被审计单位或者个人所拥有的其他财产（`tradedClientSecurities`）",
       "是否索取、收受委托合同约定以外的酬金或者其他财物或者利用执行业务之便谋取其他不正当的利益（`solicitedExtraRemuneration`）",
       "是否接受委托催收债款（`acceptedDebtCollection`）",
       "是否允许他人以本人名义执行业务（`lentOwnName`）"
     ] },
   fun tradedClientSecurities solicitedExtraRemuneration acceptedDebtCollection lentOwnName =>
     tradedClientSecurities.or (solicitedExtraRemuneration.or (acceptedDebtCollection.or lentOwnName))⟩

theorem art22_prohibited_conduct_iff (a b c d : FactStatus) :
    art22ProhibitedConduct.expected a b c d = .established ↔
      a = .established ∨ b = .established ∨ c = .established ∨ d = .established := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art22_prohibited_conduct_negated_iff (a b c d : FactStatus) :
    art22ProhibitedConduct.expected a b c d = .negated ↔
      a = .negated ∧ b = .negated ∧ c = .negated ∧ d = .negated := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art22_prohibited_conduct_undetermined_iff (a b c d : FactStatus) :
    art22ProhibitedConduct.expected a b c d = .undetermined ↔
      ¬ (a = .established ∨ b = .established ∨ c = .established ∨ d = .established) ∧
        ¬ (a = .negated ∧ b = .negated ∧ c = .negated ∧ d = .negated) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art22_prohibited_conduct_boundaries :
    art22ProhibitedConduct.expected .established .negated .negated .negated = .established ∧
      art22ProhibitedConduct.expected .negated .negated .negated .established = .established ∧
      art22ProhibitedConduct.expected .negated .negated .negated .negated = .negated ∧
      art22ProhibitedConduct.expected .established .established .negated .negated = .established := by
  decide

theorem art22_prohibited_conduct_unknown_boundaries :
    art22ProhibitedConduct.expected .undetermined .negated .negated .negated = .undetermined ∧
      art22ProhibitedConduct.expected .negated .undetermined .negated .negated = .undetermined ∧
      art22ProhibitedConduct.expected .established .undetermined .negated .negated = .established ∧
      art22ProhibitedConduct.expected .negated .negated .negated .negated = .negated := by
  decide

/-- 第22条第（五）项、第（六）项：注册会计师不得同时在两个或者两个以上的会计师事务所执行业务，不得对其能力进行广告宣传以招揽业务。 -/
@[legal_model] def art22PracticeRestrictions :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_017", "2014-08-31"⟩ 22 "1"
        "注册会计师不得有下列行为：（五）同时在两个或者两个以上的会计师事务所执行业务；（六）对其能力进行广告宣传以招揽业务。"
     methods := [.literal]
     conclusion := "注册会计师同时在两个或者两个以上的会计师事务所执行业务（`practicedAtMultipleFirms`）或者对其能力进行广告宣传以招揽业务（`advertisedAbilityToSolicit`）的，违反第22条禁止成立；两者均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第22条第（五）项、第（六）项所列注册会计师同时在两个或者两个以上会计师事务所执行业务以及对其能力进行广告宣传以招揽业务的禁止。是否同时在两个或者两个以上事务所执业、是否属于对其能力进行广告宣传以招揽业务作为外部事实提供。"
     externalFacts := [
       "是否同时在两个或者两个以上的会计师事务所执行业务（`practicedAtMultipleFirms`）",
       "是否对其能力进行广告宣传以招揽业务（`advertisedAbilityToSolicit`）"
     ] },
   fun practicedAtMultipleFirms advertisedAbilityToSolicit =>
     practicedAtMultipleFirms.or advertisedAbilityToSolicit⟩

theorem art22_practice_restrictions_iff (a b : FactStatus) :
    art22PracticeRestrictions.expected a b = .established ↔
      a = .established ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art22_practice_restrictions_negated_iff (a b : FactStatus) :
    art22PracticeRestrictions.expected a b = .negated ↔
      a = .negated ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art22_practice_restrictions_undetermined_iff (a b : FactStatus) :
    art22PracticeRestrictions.expected a b = .undetermined ↔
      ¬ (a = .established ∨ b = .established) ∧ ¬ (a = .negated ∧ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art22_practice_restrictions_boundaries :
    art22PracticeRestrictions.expected .established .negated = .established ∧
      art22PracticeRestrictions.expected .negated .established = .established ∧
      art22PracticeRestrictions.expected .negated .negated = .negated ∧
      art22PracticeRestrictions.expected .established .established = .established := by
  decide

theorem art22_practice_restrictions_unknown_boundaries :
    art22PracticeRestrictions.expected .undetermined .negated = .undetermined ∧
      art22PracticeRestrictions.expected .negated .undetermined = .undetermined ∧
      art22PracticeRestrictions.expected .established .undetermined = .established ∧
      art22PracticeRestrictions.expected .negated .negated = .negated := by
  decide

/-- 第26条第1款：审批机关应当自收到申请文件之日起三十日内决定批准或者不批准。 -/
@[legal_model] def art26ApprovalDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_017", "2014-08-31"⟩ 26 "1"
        "审批机关应当自收到申请文件之日起三十日内决定批准或者不批准。"
     methods := [.literal]
     conclusion := "审批机关收到设立会计师事务所的申请文件（`applicationDocumentsReceived`）后，自收到申请文件之日起的日数（`daysToApprovalDecision`）超过三十日仍未决定批准或者不批准的，违反第26条第1款三十日内作出决定的期限义务成立；三十日以内作出决定的不成立；日数未核定（none）且已收到申请文件的，未定；未收到申请文件的，不成立。"
     scopeNote := "只核第26条第1款审批机关应当自收到申请文件之日起三十日内决定批准或者不批准的期限义务。申请文件是否齐备、是否受理以及第25条申请文件报送范围和第27条分支机构审批另不在本模型展开。`daysToApprovalDecision` 为自收到申请文件之日起至决定批准或者不批准之日止的日历日数；未核定的填 none。"
     externalFacts := [
       "审批机关是否收到设立会计师事务所的申请文件（`applicationDocumentsReceived`）",
       "自收到申请文件之日起至决定批准或者不批准之日止的日数（`daysToApprovalDecision`；未核定的填 none）"
     ] },
   fun applicationDocumentsReceived daysToApprovalDecision =>
     applicationDocumentsReceived.and (match daysToApprovalDecision with
       | none => .undetermined
       | some n => FactStatus.ofBool (30 < n))⟩

theorem art26_approval_spec_none (a : FactStatus) :
    art26ApprovalDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art26_approval_spec_some (a : FactStatus) (n : Nat) :
    art26ApprovalDeadline.expected a (some n) = a.and (FactStatus.ofBool (30 < n)) := by
  cases a <;> rfl

theorem art26_approval_spec_some_true (a : FactStatus) (n : Nat) (h : 30 < n) :
    art26ApprovalDeadline.expected a (some n) = a := by
  rw [art26_approval_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art26_approval_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 30 < n) :
    art26ApprovalDeadline.expected a (some n) = .negated := by
  rw [art26_approval_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art26_approval_iff (a : FactStatus) (d : Option Nat) :
    art26ApprovalDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => 30 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art26_approval_spec_some_true _ _ h]
        simp [h]
      · rw [art26_approval_spec_some_false _ _ h]
        simp [h]

theorem art26_approval_negated_iff (a : FactStatus) (d : Option Nat) :
    art26ApprovalDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 30 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art26_approval_spec_some_true _ _ h]
        simp [h]
      · rw [art26_approval_spec_some_false _ _ h]
        simp [h]

theorem art26_approval_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art26ApprovalDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 30 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art26_approval_spec_some_true _ _ h]
        simp [h]
      · rw [art26_approval_spec_some_false _ _ h]
        simp [h]

theorem art26_approval_boundaries :
    art26ApprovalDeadline.expected .established (some 31) = .established ∧
      art26ApprovalDeadline.expected .undetermined (some 31) = .undetermined ∧
      art26ApprovalDeadline.expected .negated (some 31) = .negated ∧
      art26ApprovalDeadline.expected .established (some 30) = .negated := by
  decide

theorem art26_approval_unknown_boundaries :
    art26ApprovalDeadline.expected .established none = .undetermined ∧
      art26ApprovalDeadline.expected .undetermined none = .undetermined ∧
      art26ApprovalDeadline.expected .negated none = .negated ∧
      art26ApprovalDeadline.expected .established (some 30) = .negated := by
  decide

/-- 第26条第2款：国务院财政部门发现批准不当的，应当自收到备案报告之日起三十日内通知原审批机关重新审查。 -/
@[legal_model] def art26FilingReviewDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_017", "2014-08-31"⟩ 26 "2"
        "省、自治区、直辖市人民政府财政部门批准的会计师事务所，应当报国务院财政部门备案。国务院财政部门发现批准不当的，应当自收到备案报告之日起三十日内通知原审批机关重新审查。"
     methods := [.literal]
     conclusion := "国务院财政部门收到备案报告并发现批准不当（`improperApprovalFoundAndReportReceived`）后，自收到备案报告之日起的日数（`daysToReexaminationNotice`）超过三十日仍未通知原审批机关重新审查的，违反第26条第2款三十日内通知重新审查的期限义务成立；三十日以内通知的不成立；日数未核定（none）且已收到备案报告并发现批准不当的，未定；未收到备案报告或者未发现批准不当的，不成立。"
     scopeNote := "只核第26条第2款国务院财政部门发现批准不当的应当自收到备案报告之日起三十日内通知原审批机关重新审查的期限义务，以收到备案报告并发现批准不当作为同一触发事实。备案报告是否收到、是否发现批准不当作为外部事实提供；批准机关报送备案的义务另行处理而不在本模型展开。`daysToReexaminationNotice` 为自收到备案报告之日起至通知原审批机关重新审查之日止的日历日数；未核定的填 none。"
     externalFacts := [
       "国务院财政部门是否收到备案报告并发现批准不当（`improperApprovalFoundAndReportReceived`）",
       "自收到备案报告之日起至通知原审批机关重新审查之日止的日数（`daysToReexaminationNotice`；未核定的填 none）"
     ] },
   fun improperApprovalFoundAndReportReceived daysToReexaminationNotice =>
     improperApprovalFoundAndReportReceived.and (match daysToReexaminationNotice with
       | none => .undetermined
       | some n => FactStatus.ofBool (30 < n))⟩

theorem art26_filing_review_spec_none (a : FactStatus) :
    art26FilingReviewDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art26_filing_review_spec_some (a : FactStatus) (n : Nat) :
    art26FilingReviewDeadline.expected a (some n) = a.and (FactStatus.ofBool (30 < n)) := by
  cases a <;> rfl

theorem art26_filing_review_spec_some_true (a : FactStatus) (n : Nat) (h : 30 < n) :
    art26FilingReviewDeadline.expected a (some n) = a := by
  rw [art26_filing_review_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art26_filing_review_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ 30 < n) :
    art26FilingReviewDeadline.expected a (some n) = .negated := by
  rw [art26_filing_review_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art26_filing_review_iff (a : FactStatus) (d : Option Nat) :
    art26FilingReviewDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => 30 < n ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art26_filing_review_spec_some_true _ _ h]
        simp [h]
      · rw [art26_filing_review_spec_some_false _ _ h]
        simp [h]

theorem art26_filing_review_negated_iff (a : FactStatus) (d : Option Nat) :
    art26FilingReviewDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ 30 < n ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art26_filing_review_spec_some_true _ _ h]
        simp [h]
      · rw [art26_filing_review_spec_some_false _ _ h]
        simp [h]

theorem art26_filing_review_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art26FilingReviewDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => 30 < n ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art26_filing_review_spec_some_true _ _ h]
        simp [h]
      · rw [art26_filing_review_spec_some_false _ _ h]
        simp [h]

theorem art26_filing_review_boundaries :
    art26FilingReviewDeadline.expected .established (some 31) = .established ∧
      art26FilingReviewDeadline.expected .undetermined (some 31) = .undetermined ∧
      art26FilingReviewDeadline.expected .negated (some 31) = .negated ∧
      art26FilingReviewDeadline.expected .established (some 30) = .negated := by
  decide

theorem art26_filing_review_unknown_boundaries :
    art26FilingReviewDeadline.expected .established none = .undetermined ∧
      art26FilingReviewDeadline.expected .undetermined none = .undetermined ∧
      art26FilingReviewDeadline.expected .negated none = .negated ∧
      art26FilingReviewDeadline.expected .established (some 30) = .negated := by
  decide

/-- 第32条：会计师事务所不得有本法第二十二条第（一）项至第（四）项、第（六）项、第（七）项所列的行为。 -/
@[legal_model] def art32FirmProhibitedConduct :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_05_017", "2014-08-31"⟩ 32 "1"
        "会计师事务所不得有本法第二十二条第（一）项至第（四）项、第（六）项、第（七）项所列的行为。"
     methods := [.literal]
     conclusion := "会计师事务所实施本法第二十二条第（一）项至第（四）项、第（六）项、第（七）项所列行为（`firmCommittedListedActs`）或者允许本所注册会计师实施该等行为（`firmPermittedListedActs`）的，违反第32条禁止成立；两者均不成立的，禁止否定；混合待核的，未定。"
     scopeNote := "只核第32条会计师事务所不得有本法第二十二条第（一）项至第（四）项、第（六）项、第（七）项所列行为的禁止，以事务所自身实施或者允许本所注册会计师实施该等行为作为两款外部事实。第22条第（五）项同时在两个或者两个以上事务所执行业务不属于第32条列举范围而不在本模型展开；第22条各具体项的行为要件见第22条模型。"
     externalFacts := [
       "会计师事务所是否实施本法第二十二条第（一）项至第（四）项、第（六）项、第（七）项所列行为（`firmCommittedListedActs`）",
       "会计师事务所是否允许本所注册会计师实施该等行为（`firmPermittedListedActs`）"
     ] },
   fun firmCommittedListedActs firmPermittedListedActs =>
     firmCommittedListedActs.or firmPermittedListedActs⟩

theorem art32_firm_prohibited_iff (a b : FactStatus) :
    art32FirmProhibitedConduct.expected a b = .established ↔
      a = .established ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art32_firm_prohibited_negated_iff (a b : FactStatus) :
    art32FirmProhibitedConduct.expected a b = .negated ↔
      a = .negated ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art32_firm_prohibited_undetermined_iff (a b : FactStatus) :
    art32FirmProhibitedConduct.expected a b = .undetermined ↔
      ¬ (a = .established ∨ b = .established) ∧ ¬ (a = .negated ∧ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art32_firm_prohibited_boundaries :
    art32FirmProhibitedConduct.expected .established .negated = .established ∧
      art32FirmProhibitedConduct.expected .negated .established = .established ∧
      art32FirmProhibitedConduct.expected .negated .negated = .negated ∧
      art32FirmProhibitedConduct.expected .established .established = .established := by
  decide

theorem art32_firm_prohibited_unknown_boundaries :
    art32FirmProhibitedConduct.expected .undetermined .negated = .undetermined ∧
      art32FirmProhibitedConduct.expected .negated .undetermined = .undetermined ∧
      art32FirmProhibitedConduct.expected .established .undetermined = .established ∧
      art32FirmProhibitedConduct.expected .negated .negated = .negated := by
  decide
