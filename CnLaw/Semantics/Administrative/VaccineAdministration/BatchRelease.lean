import CnLaw.Kernel.LegalModel.Attributes

/-!
# 《中华人民共和国疫苗管理法》批签发制度：销售前审核检验、不予批签发处置与重大质量风险报告

本文件核对 2019-06-29 通过、自 2019-12-01 施行的《中华人民共和国疫苗管理法》（`cn_04_069`）第26条至第30条：国家对疫苗实行批签发制度，每批疫苗销售前或者进口时应当经指定的批签发机构按照相关技术要求审核、检验；不予批签发的疫苗不得销售，并应当监督销毁或者依法进行其他处理；国务院药品监督管理部门、批签发机构应当及时公布上市疫苗批签发结果；申请批签发应当提供资料和样品，急需疫苗经批准免予批签发；批签发应当逐批进行资料审核和抽样检验，检验项目和检验频次应当根据质量风险评估情况动态调整，对存疑的申请资料或者样品应当核实；批签发过程中发现重大质量风险的，应当及时报告两侧药品监督管理部门，接到报告的部门应当立即进行现场检查、通知批签发机构不予批签发或者暂停批签发并责令整改，持有人应当立即整改并及时报告整改情况。

每个模型只覆盖条文的一个义务、禁止结构，三态取值采用强 Kleene 逻辑，具体边界由定理逐格锁定。
-/

open CnLaw CnLaw.Organization

namespace CnLaw.Semantics.Administrative.VaccineAdministration.BatchRelease

/-- 第26条第2款：每批疫苗销售前或者进口时的批签发义务 -/
@[legal_model] structure Art26ReleaseOutcome where
  /-- 每批疫苗销售前或者进口时经批签发机构审核、检验的义务成立 -/
  dutyApplies : FactStatus
  /-- 未经批签发即销售或者进口疫苗 -/
  violated : FactStatus

@[legal_model] def art26BatchRelease :
    LegalModel (FactStatus → FactStatus → Art26ReleaseOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 26 "2"
       "每批疫苗销售前或者进口时，应当经国务院药品监督管理部门指定的批签发机构按照相关技术要求进行审核、检验。符合要求的，发给批签发证明；不符合要求的，发给不予批签发通知书。"
     methods := [.literal]
     conclusion := "每批疫苗销售前或者进口（`sellsOrImportsBatch`）时，经国务院药品监督管理部门指定的批签发机构按照相关技术要求进行审核、检验的义务（`dutyApplies`）成立；该义务成立而未经审核、检验并取得批签发证明（`obtainedBatchRelease` 明确否定）即销售或者进口的，违反（`violated`）成立；义务成立而是否取得批签发证明未定时未定。"
     scopeNote := "只核第26条第2款的销售前或者进口时批签发义务，要求每批疫苗销售前或者进口时经指定的批签发机构按照相关技术要求审核、检验并取得批签发证明。审核、检验是否合格、发给批签发证明还是不予批签发通知书属于批签发机构的决定，不在本模型范围；不予批签发的疫苗不得销售（第3款）另设禁止模型，监督销毁或者依法其他处理另设义务模型，第4款的结果公布另设义务模型。批签发机构是否经指定、相关技术要求的内容以及是否取得批签发证明作为外部事实提供。"
     externalFacts := [
       "每批疫苗销售前或者进口的事实",
       "经国务院药品监督管理部门指定的批签发机构按照相关技术要求审核、检验并取得批签发证明的事实（未取得批签发证明即销售或者进口的，填明确否定）"
     ] },
   fun sellsOrImportsBatch obtainedBatchRelease =>
     { dutyApplies := sellsOrImportsBatch
       violated := sellsOrImportsBatch.and obtainedBatchRelease.not }⟩

-- 参数说明：`sellsOrImportsBatch` = 每批疫苗销售前或者进口；`obtainedBatchRelease` = 经国务院药品监督管理部门指定的批签发机构按照相关技术要求审核、检验，并取得批签发证明。

theorem art26_release_duty_iff (a b : FactStatus) :
    (art26BatchRelease.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art26_release_duty_negated_iff (a b : FactStatus) :
    (art26BatchRelease.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art26_release_duty_undetermined_iff (a b : FactStatus) :
    (art26BatchRelease.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art26_release_violation_iff (a b : FactStatus) :
    (art26BatchRelease.expected a b).violated = .established ↔ a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art26_release_violation_negated_iff (a b : FactStatus) :
    (art26BatchRelease.expected a b).violated = .negated ↔ a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art26_release_violation_undetermined_iff (a b : FactStatus) :
    (art26BatchRelease.expected a b).violated = .undetermined ↔
      a ≠ .negated ∧ b ≠ .established ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art26_release_boundaries :
    (art26BatchRelease.expected .established .negated).violated = .established ∧
      (art26BatchRelease.expected .established .established).violated = .negated ∧
      (art26BatchRelease.expected .negated .negated).violated = .negated ∧
      (art26BatchRelease.expected .established .negated).dutyApplies = .established := by
  decide

theorem art26_release_unknown_boundaries :
    (art26BatchRelease.expected .established .undetermined).violated = .undetermined ∧
      (art26BatchRelease.expected .undetermined .negated).violated = .undetermined ∧
      (art26BatchRelease.expected .undetermined .established).violated = .negated ∧
      (art26BatchRelease.expected .undetermined .undetermined).dutyApplies = .undetermined := by
  decide

/-- 第26条第3款：不予批签发的疫苗不得销售 -/
@[legal_model] def art26UnreleasedSale :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 26 "3"
       "不予批签发的疫苗不得销售，并应当由省、自治区、直辖市人民政府药品监督管理部门监督销毁；不予批签发的进口疫苗应当由口岸所在地药品监督管理部门监督销毁或者依法进行其他处理。"
     methods := [.literal]
     conclusion := "不予批签发（`notReleased`）的疫苗被销售（`sold`）的，违反第26条第3款“不予批签发的疫苗不得销售”的禁止性规定（输出）成立；不予批签发明确否定或者未销售的，违反不成立；任一事实未定时未定。"
     scopeNote := "只核第26条第3款前半句的销售禁止：覆盖不予批签发的疫苗不得销售，不区分国产疫苗与进口疫苗。监督销毁或者依法其他处理的义务另设义务模型（第26条第3款后半句）；批签发机构是否作出不予批签发决定、是否实际发生销售作为外部事实提供。"
     externalFacts := [
       "批签发机构对涉案批次疫苗作出不予批签发决定的事实",
       "涉案批次疫苗已经销售的事实"
     ] },
   fun notReleased sold =>
     notReleased.and sold⟩

-- 参数说明：`notReleased` = 不予批签发；`sold` = 销售。

theorem art26_sale_iff (a b : FactStatus) :
    art26UnreleasedSale.expected a b = .established ↔ a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art26_sale_negated_iff (a b : FactStatus) :
    art26UnreleasedSale.expected a b = .negated ↔ a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art26_sale_undetermined_iff (a b : FactStatus) :
    art26UnreleasedSale.expected a b = .undetermined ↔
      a ≠ .negated ∧ b ≠ .negated ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art26_sale_boundaries :
    art26UnreleasedSale.expected .established .established = .established ∧
      art26UnreleasedSale.expected .established .negated = .negated ∧
      art26UnreleasedSale.expected .negated .established = .negated ∧
      art26UnreleasedSale.expected .undetermined .established = .undetermined := by
  decide

theorem art26_sale_unknown_boundaries :
    art26UnreleasedSale.expected .established .undetermined = .undetermined ∧
      art26UnreleasedSale.expected .undetermined .negated = .negated ∧
      art26UnreleasedSale.expected .negated .undetermined = .negated ∧
      art26UnreleasedSale.expected .undetermined .undetermined = .undetermined := by
  decide

/-- 第26条第3款：不予批签发疫苗的监督销毁或者其他处理 -/
@[legal_model] structure Art26DisposalOutcome where
  /-- 对不予批签发疫苗监督销毁或者依法进行其他处理的义务成立 -/
  dutyApplies : FactStatus
  /-- 未监督销毁或者依法进行其他处理 -/
  violated : FactStatus

@[legal_model] def art26ReleaseDisposal :
    LegalModel (FactStatus → FactStatus → Art26DisposalOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 26 "3"
       "不予批签发的疫苗不得销售，并应当由省、自治区、直辖市人民政府药品监督管理部门监督销毁；不予批签发的进口疫苗应当由口岸所在地药品监督管理部门监督销毁或者依法进行其他处理。"
     methods := [.literal]
     conclusion := "不予批签发（`notReleased`）成立时，由省、自治区、直辖市人民政府药品监督管理部门对国产疫苗监督销毁，或者由口岸所在地药品监督管理部门对进口疫苗监督销毁或者依法进行其他处理（`disposed`）的义务（`dutyApplies`）成立；义务成立而未监督销毁或者未依法进行其他处理的，违反（`violated`）成立；义务成立而处置情况未定时未定。"
     scopeNote := "只核第26条第3款后半句的处置义务，区分国产疫苗由省级药品监督管理部门监督销毁、进口疫苗由口岸所在地药品监督管理部门监督销毁或者依法进行其他处理。采取“监督销毁”还是“依法进行其他处理”、处理程序是否合法不在本模型范围；销售禁止另设禁止模型。疫苗是否属于不予批签发的国产疫苗或者进口疫苗、以及是否完成处置作为外部事实提供。"
     externalFacts := [
       "涉案批次疫苗属于不予批签发的国产疫苗或者进口疫苗的事实",
       "省级药品监督管理部门或者口岸所在地药品监督管理部门已经监督销毁或者依法进行其他处理的事实"
     ] },
   fun notReleased disposed =>
     { dutyApplies := notReleased
       violated := notReleased.and disposed.not }⟩

-- 参数说明：`notReleased` = 不予批签发；`disposed` = 不予批签发的国产疫苗由省、自治区、直辖市人民政府药品监督管理部门监督销毁，进口疫苗由口岸所在地药品监督管理部门监督销毁或者依法进行其他处理。

theorem art26_disposal_duty_iff (a b : FactStatus) :
    (art26ReleaseDisposal.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art26_disposal_duty_negated_iff (a b : FactStatus) :
    (art26ReleaseDisposal.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art26_disposal_duty_undetermined_iff (a b : FactStatus) :
    (art26ReleaseDisposal.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art26_disposal_violation_iff (a b : FactStatus) :
    (art26ReleaseDisposal.expected a b).violated = .established ↔ a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art26_disposal_violation_negated_iff (a b : FactStatus) :
    (art26ReleaseDisposal.expected a b).violated = .negated ↔ a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art26_disposal_violation_undetermined_iff (a b : FactStatus) :
    (art26ReleaseDisposal.expected a b).violated = .undetermined ↔
      a ≠ .negated ∧ b ≠ .established ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art26_disposal_boundaries :
    (art26ReleaseDisposal.expected .established .negated).violated = .established ∧
      (art26ReleaseDisposal.expected .established .established).violated = .negated ∧
      (art26ReleaseDisposal.expected .negated .negated).violated = .negated ∧
      (art26ReleaseDisposal.expected .established .negated).dutyApplies = .established := by
  decide

theorem art26_disposal_unknown_boundaries :
    (art26ReleaseDisposal.expected .established .undetermined).violated = .undetermined ∧
      (art26ReleaseDisposal.expected .undetermined .negated).violated = .undetermined ∧
      (art26ReleaseDisposal.expected .undetermined .established).violated = .negated ∧
      (art26ReleaseDisposal.expected .undetermined .undetermined).dutyApplies = .undetermined := by
  decide

/-- 第26条第4款：上市疫苗批签发结果的公布义务 -/
@[legal_model] structure Art26PublicationOutcome where
  /-- 及时公布上市疫苗批签发结果的义务成立 -/
  dutyApplies : FactStatus
  /-- 未及时公布上市疫苗批签发结果 -/
  violated : FactStatus

@[legal_model] def art26Publication :
    LegalModel (FactStatus → FactStatus → Art26PublicationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 26 "4"
       "国务院药品监督管理部门、批签发机构应当及时公布上市疫苗批签发结果，供公众查询。"
     methods := [.literal]
     conclusion := "上市疫苗批签发结果已经作出（`resultsIssued`）时，国务院药品监督管理部门、批签发机构及时公布上市疫苗批签发结果、供公众查询（`publishedTimely`）的义务（`dutyApplies`）成立；义务成立而未及时公布的，违反（`violated`）成立；义务成立而公布情况未定时未定。"
     scopeNote := "只核第26条第4款的结果公布义务：义务主体为国务院药品监督管理部门和批签发机构，义务内容为及时公布上市疫苗批签发结果、供公众查询。“及时”的时限和公布渠道的具体要求不在本模型范围；批签发结果是否已经作出、是否及时公布作为外部事实提供。"
     externalFacts := [
       "上市疫苗批签发结果已经作出的事实",
       "国务院药品监督管理部门、批签发机构及时公布上市疫苗批签发结果供公众查询的事实"
     ] },
   fun resultsIssued publishedTimely =>
     { dutyApplies := resultsIssued
       violated := resultsIssued.and publishedTimely.not }⟩

-- 参数说明：`resultsIssued` = 上市疫苗批签发结果已经作出；`publishedTimely` = 国务院药品监督管理部门、批签发机构及时公布上市疫苗批签发结果，供公众查询。

theorem art26_publication_duty_iff (a b : FactStatus) :
    (art26Publication.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art26_publication_duty_negated_iff (a b : FactStatus) :
    (art26Publication.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art26_publication_duty_undetermined_iff (a b : FactStatus) :
    (art26Publication.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art26_publication_violation_iff (a b : FactStatus) :
    (art26Publication.expected a b).violated = .established ↔ a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art26_publication_violation_negated_iff (a b : FactStatus) :
    (art26Publication.expected a b).violated = .negated ↔ a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art26_publication_violation_undetermined_iff (a b : FactStatus) :
    (art26Publication.expected a b).violated = .undetermined ↔
      a ≠ .negated ∧ b ≠ .established ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art26_publication_boundaries :
    (art26Publication.expected .established .negated).violated = .established ∧
      (art26Publication.expected .established .established).violated = .negated ∧
      (art26Publication.expected .negated .negated).violated = .negated ∧
      (art26Publication.expected .established .negated).dutyApplies = .established := by
  decide

theorem art26_publication_unknown_boundaries :
    (art26Publication.expected .established .undetermined).violated = .undetermined ∧
      (art26Publication.expected .undetermined .negated).violated = .undetermined ∧
      (art26Publication.expected .undetermined .established).violated = .negated ∧
      (art26Publication.expected .undetermined .undetermined).dutyApplies = .undetermined := by
  decide

/-- 第27条：申请疫苗批签发时提供资料和样品的义务 -/
@[legal_model] structure Art27ApplicationOutcome where
  /-- 申请疫苗批签发时提供资料和样品的义务成立 -/
  dutyApplies : FactStatus
  /-- 未按照规定提供资料、样品或者进口疫苗未提供相应证明 -/
  violated : FactStatus

@[legal_model] def art27Application :
    LegalModel (FactStatus → FactStatus → Art27ApplicationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 27 "1"
       "申请疫苗批签发应当按照规定向批签发机构提供批生产及检验记录摘要等资料和同批号产品等样品。进口疫苗还应当提供原产地证明、批签发证明；在原产地免予批签发的，应当提供免予批签发证明。"
     methods := [.literal]
     conclusion := "申请疫苗批签发（`appliesForBatchRelease`）时，按照规定向批签发机构提供批生产及检验记录摘要等资料和同批号产品等样品，进口疫苗还应当提供原产地证明、批签发证明，在原产地免予批签发的应当提供免予批签发证明（`materialsAndSamplesProvided`）的义务（`dutyApplies`）成立；义务成立而未按照规定提供的，违反（`violated`）成立；义务成立而提供情况未定时未定。"
     scopeNote := "只核第27条的申请材料提供义务，覆盖国产疫苗的批生产及检验记录摘要等资料和同批号产品等样品，以及进口疫苗另行提供原产地证明、批签发证明或者原产地免予批签发证明。所提供资料、样品的真实性核实另设第29条第2款义务模型；材料是否符合受理标准不在本模型范围。是否申请批签发、属于进口疫苗还是国产疫苗、原产地是否免予批签发以及是否按规定提供作为外部事实提供。"
     externalFacts := [
       "申请人向批签发机构申请疫苗批签发的事实",
       "按规定提供批生产及检验记录摘要等资料、同批号产品等样品以及进口疫苗所需证明的事实"
     ] },
   fun appliesForBatchRelease materialsAndSamplesProvided =>
     { dutyApplies := appliesForBatchRelease
       violated := appliesForBatchRelease.and materialsAndSamplesProvided.not }⟩

-- 参数说明：`appliesForBatchRelease` = 申请疫苗批签发；`materialsAndSamplesProvided` = 按照规定向批签发机构提供批生产及检验记录摘要等资料和同批号产品等样品，进口疫苗还提供原产地证明、批签发证明，在原产地免予批签发的提供免予批签发证明。

theorem art27_duty_iff (a b : FactStatus) :
    (art27Application.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art27_duty_negated_iff (a b : FactStatus) :
    (art27Application.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art27_duty_undetermined_iff (a b : FactStatus) :
    (art27Application.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art27_violation_iff (a b : FactStatus) :
    (art27Application.expected a b).violated = .established ↔ a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art27_violation_negated_iff (a b : FactStatus) :
    (art27Application.expected a b).violated = .negated ↔ a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art27_violation_undetermined_iff (a b : FactStatus) :
    (art27Application.expected a b).violated = .undetermined ↔
      a ≠ .negated ∧ b ≠ .established ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art27_boundaries :
    (art27Application.expected .established .negated).violated = .established ∧
      (art27Application.expected .established .established).violated = .negated ∧
      (art27Application.expected .negated .negated).violated = .negated ∧
      (art27Application.expected .established .negated).dutyApplies = .established := by
  decide

theorem art27_unknown_boundaries :
    (art27Application.expected .established .undetermined).violated = .undetermined ∧
      (art27Application.expected .undetermined .negated).violated = .undetermined ∧
      (art27Application.expected .undetermined .established).violated = .negated ∧
      (art27Application.expected .undetermined .undetermined).dutyApplies = .undetermined := by
  decide

/-- 第28条：急需疫苗经批准免予批签发的条件 -/
@[legal_model] def art28Exemption :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 28 "1"
       "预防、控制传染病疫情或者应对突发事件急需的疫苗，经国务院药品监督管理部门批准，免予批签发。"
     methods := [.literal]
     conclusion := "预防、控制传染病疫情或者应对突发事件急需的疫苗（`urgentVaccine`），经国务院药品监督管理部门批准（`approvedByStateRegulator`）的，免予批签发（输出）成立；急需疫苗明确否定或者未经批准的，免予批签发不成立；任一事实未定时未定。"
     scopeNote := "只核第28条免予批签发的两项条件：疫苗属于预防、控制传染病疫情或者应对突发事件急需，且经国务院药品监督管理部门批准。批准的程序和形式、免予批签发后的质量监管不在本模型范围；疫情或者突发事件的认定、疫苗是否属于急需以及是否经批准作为外部事实提供。"
     externalFacts := [
       "涉案疫苗属于预防、控制传染病疫情或者应对突发事件急需疫苗的事实",
       "该疫苗经国务院药品监督管理部门批准的事实"
     ] },
   fun urgentVaccine approvedByStateRegulator =>
     urgentVaccine.and approvedByStateRegulator⟩

-- 参数说明：`urgentVaccine` = 预防、控制传染病疫情或者应对突发事件急需的疫苗；`approvedByStateRegulator` = 经国务院药品监督管理部门批准。

theorem art28_exemption_iff (a b : FactStatus) :
    art28Exemption.expected a b = .established ↔ a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art28_exemption_negated_iff (a b : FactStatus) :
    art28Exemption.expected a b = .negated ↔ a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art28_exemption_undetermined_iff (a b : FactStatus) :
    art28Exemption.expected a b = .undetermined ↔
      a ≠ .negated ∧ b ≠ .negated ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art28_exemption_boundaries :
    art28Exemption.expected .established .established = .established ∧
      art28Exemption.expected .established .negated = .negated ∧
      art28Exemption.expected .negated .established = .negated ∧
      art28Exemption.expected .undetermined .established = .undetermined := by
  decide

theorem art28_exemption_unknown_boundaries :
    art28Exemption.expected .established .undetermined = .undetermined ∧
      art28Exemption.expected .undetermined .negated = .negated ∧
      art28Exemption.expected .negated .undetermined = .negated ∧
      art28Exemption.expected .undetermined .undetermined = .undetermined := by
  decide

/-- 第29条第1款前句：疫苗批签发逐批进行资料审核和抽样检验 -/
@[legal_model] structure Art29BatchByBatchOutcome where
  /-- 疫苗批签发逐批进行资料审核和抽样检验的义务成立 -/
  dutyApplies : FactStatus
  /-- 未逐批进行资料审核或者抽样检验 -/
  violated : FactStatus

@[legal_model] def art29BatchByBatch :
    LegalModel (FactStatus → FactStatus → Art29BatchByBatchOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 29 "1"
       "疫苗批签发应当逐批进行资料审核和抽样检验。疫苗批签发检验项目和检验频次应当根据疫苗质量风险评估情况进行动态调整。"
     methods := [.literal]
     conclusion := "开展疫苗批签发（`batchReleaseConducted`）时，逐批进行资料审核和抽样检验（`batchByBatchCompleted`）的义务（`dutyApplies`）成立；义务成立而未逐批进行的，违反（`violated`）成立；义务成立而是否逐批进行未定时未定。"
     scopeNote := "只核第29条第1款前句“疫苗批签发应当逐批进行资料审核和抽样检验”，对象是批签发机构。资料审核、抽样检验的具体技术标准以及单批审核检验结论是否正确不在本模型范围；本款后句检验项目和检验频次的动态调整另设义务模型。是否开展批签发、是否逐批进行作为外部事实提供。"
     externalFacts := [
       "批签发机构开展涉案疫苗批签发的事实",
       "批签发机构逐批进行资料审核和抽样检验的事实"
     ] },
   fun batchReleaseConducted batchByBatchCompleted =>
     { dutyApplies := batchReleaseConducted
       violated := batchReleaseConducted.and batchByBatchCompleted.not }⟩

-- 参数说明：`batchReleaseConducted` = 开展疫苗批签发；`batchByBatchCompleted` = 逐批进行资料审核和抽样检验。

theorem art29_batch_duty_iff (a b : FactStatus) :
    (art29BatchByBatch.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art29_batch_duty_negated_iff (a b : FactStatus) :
    (art29BatchByBatch.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art29_batch_duty_undetermined_iff (a b : FactStatus) :
    (art29BatchByBatch.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art29_batch_violation_iff (a b : FactStatus) :
    (art29BatchByBatch.expected a b).violated = .established ↔ a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art29_batch_violation_negated_iff (a b : FactStatus) :
    (art29BatchByBatch.expected a b).violated = .negated ↔ a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art29_batch_violation_undetermined_iff (a b : FactStatus) :
    (art29BatchByBatch.expected a b).violated = .undetermined ↔
      a ≠ .negated ∧ b ≠ .established ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art29_batch_boundaries :
    (art29BatchByBatch.expected .established .negated).violated = .established ∧
      (art29BatchByBatch.expected .established .established).violated = .negated ∧
      (art29BatchByBatch.expected .negated .negated).violated = .negated ∧
      (art29BatchByBatch.expected .established .negated).dutyApplies = .established := by
  decide

theorem art29_batch_unknown_boundaries :
    (art29BatchByBatch.expected .established .undetermined).violated = .undetermined ∧
      (art29BatchByBatch.expected .undetermined .negated).violated = .undetermined ∧
      (art29BatchByBatch.expected .undetermined .established).violated = .negated ∧
      (art29BatchByBatch.expected .undetermined .undetermined).dutyApplies = .undetermined := by
  decide

/-- 第29条第1款后句：检验项目和检验频次根据风险评估动态调整 -/
@[legal_model] structure Art29DynamicAdjustmentOutcome where
  /-- 疫苗批签发检验项目和检验频次动态调整的义务成立 -/
  dutyApplies : FactStatus
  /-- 未根据疫苗质量风险评估情况进行动态调整 -/
  violated : FactStatus

@[legal_model] def art29DynamicAdjustment :
    LegalModel (FactStatus → FactStatus → Art29DynamicAdjustmentOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 29 "1"
       "疫苗批签发应当逐批进行资料审核和抽样检验。疫苗批签发检验项目和检验频次应当根据疫苗质量风险评估情况进行动态调整。"
     methods := [.literal]
     conclusion := "对疫苗批签发检验项目和检验频次是否适应质量风险进行审查（`testingProgramReviewed`）时，根据疫苗质量风险评估情况动态调整检验项目和检验频次（`adjustedByRiskAssessment`）的义务（`dutyApplies`）成立；义务成立而未动态调整的，违反（`violated`）成立；义务成立而调整情况未定时未定。"
     scopeNote := "只核第29条第1款后句“疫苗批签发检验项目和检验频次应当根据疫苗质量风险评估情况进行动态调整”，对象为批签发机构。风险评估的具体方法、调整的幅度和周期不在本模型范围；是否已经进行风险评估以及是否据以调整作为外部事实提供。"
     externalFacts := [
       "对疫苗批签发检验项目和检验频次进行风险评估审查的事实",
       "根据疫苗质量风险评估情况对检验项目和检验频次进行动态调整的事实"
     ] },
   fun testingProgramReviewed adjustedByRiskAssessment =>
     { dutyApplies := testingProgramReviewed
       violated := testingProgramReviewed.and adjustedByRiskAssessment.not }⟩

-- 参数说明：`testingProgramReviewed` = 对疫苗批签发检验项目和检验频次是否适应质量风险进行审查；`adjustedByRiskAssessment` = 根据疫苗质量风险评估情况对检验项目和检验频次进行动态调整。

theorem art29_adjust_duty_iff (a b : FactStatus) :
    (art29DynamicAdjustment.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art29_adjust_duty_negated_iff (a b : FactStatus) :
    (art29DynamicAdjustment.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art29_adjust_duty_undetermined_iff (a b : FactStatus) :
    (art29DynamicAdjustment.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art29_adjust_violation_iff (a b : FactStatus) :
    (art29DynamicAdjustment.expected a b).violated = .established ↔ a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art29_adjust_violation_negated_iff (a b : FactStatus) :
    (art29DynamicAdjustment.expected a b).violated = .negated ↔ a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art29_adjust_violation_undetermined_iff (a b : FactStatus) :
    (art29DynamicAdjustment.expected a b).violated = .undetermined ↔
      a ≠ .negated ∧ b ≠ .established ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art29_adjust_boundaries :
    (art29DynamicAdjustment.expected .established .negated).violated = .established ∧
      (art29DynamicAdjustment.expected .established .established).violated = .negated ∧
      (art29DynamicAdjustment.expected .negated .negated).violated = .negated ∧
      (art29DynamicAdjustment.expected .established .negated).dutyApplies = .established := by
  decide

theorem art29_adjust_unknown_boundaries :
    (art29DynamicAdjustment.expected .established .undetermined).violated = .undetermined ∧
      (art29DynamicAdjustment.expected .undetermined .negated).violated = .undetermined ∧
      (art29DynamicAdjustment.expected .undetermined .established).violated = .negated ∧
      (art29DynamicAdjustment.expected .undetermined .undetermined).dutyApplies = .undetermined := by
  decide

/-- 第29条第2款：对存疑申请资料或者样品的核实义务 -/
@[legal_model] structure Art29VerificationOutcome where
  /-- 对存疑的批签发申请资料或者样品予以核实的义务成立 -/
  dutyApplies : FactStatus
  /-- 未予以核实 -/
  violated : FactStatus

@[legal_model] def art29Verification :
    LegalModel (FactStatus → FactStatus → Art29VerificationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 29 "2"
       "对疫苗批签发申请资料或者样品的真实性有疑问，或者存在其他需要进一步核实的情况的，批签发机构应当予以核实，必要时应当采用现场抽样检验等方式组织开展现场核实。"
     methods := [.literal]
     conclusion := "对疫苗批签发申请资料或者样品的真实性有疑问，或者存在其他需要进一步核实的情况（`doubtOrVerificationNeeded`）时，批签发机构予以核实，必要时采用现场抽样检验等方式组织开展现场核实（`verificationCarriedOut`）的义务（`dutyApplies`）成立；义务成立而未核实的，违反（`violated`）成立；义务成立而核实情况未定时未定。"
     scopeNote := "只核第29条第2款批签发机构的核实义务，覆盖对申请资料或者样品真实性有疑问或者其他需要进一步核实的情况。是否采用现场抽样检验等现场核实方式属于核实的必要手段，核实结论是否正确不在本模型范围；启动核实的具体事由和核实方式的选择作为外部事实提供。"
     externalFacts := [
       "对涉案疫苗批签发申请资料或者样品的真实性有疑问，或者存在其他需要进一步核实情况的事实",
       "批签发机构已经予以核实，必要时已采用现场抽样检验等方式组织开展现场核实的事实"
     ] },
   fun doubtOrVerificationNeeded verificationCarriedOut =>
     { dutyApplies := doubtOrVerificationNeeded
       violated := doubtOrVerificationNeeded.and verificationCarriedOut.not }⟩

-- 参数说明：`doubtOrVerificationNeeded` = 对疫苗批签发申请资料或者样品的真实性有疑问，或者存在其他需要进一步核实的情况；`verificationCarriedOut` = 批签发机构予以核实，必要时采用现场抽样检验等方式组织开展现场核实。

theorem art29_verify_duty_iff (a b : FactStatus) :
    (art29Verification.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art29_verify_duty_negated_iff (a b : FactStatus) :
    (art29Verification.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art29_verify_duty_undetermined_iff (a b : FactStatus) :
    (art29Verification.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art29_verify_violation_iff (a b : FactStatus) :
    (art29Verification.expected a b).violated = .established ↔ a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art29_verify_violation_negated_iff (a b : FactStatus) :
    (art29Verification.expected a b).violated = .negated ↔ a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art29_verify_violation_undetermined_iff (a b : FactStatus) :
    (art29Verification.expected a b).violated = .undetermined ↔
      a ≠ .negated ∧ b ≠ .established ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art29_verify_boundaries :
    (art29Verification.expected .established .negated).violated = .established ∧
      (art29Verification.expected .established .established).violated = .negated ∧
      (art29Verification.expected .negated .negated).violated = .negated ∧
      (art29Verification.expected .established .negated).dutyApplies = .established := by
  decide

theorem art29_verify_unknown_boundaries :
    (art29Verification.expected .established .undetermined).violated = .undetermined ∧
      (art29Verification.expected .undetermined .negated).violated = .undetermined ∧
      (art29Verification.expected .undetermined .established).violated = .negated ∧
      (art29Verification.expected .undetermined .undetermined).dutyApplies = .undetermined := by
  decide

/-- 第30条第1款：重大质量风险的报告义务 -/
@[legal_model] structure Art30MajorRiskReportOutcome where
  /-- 发现重大质量风险时向两侧药品监督管理部门报告的义务成立 -/
  dutyApplies : FactStatus
  /-- 未及时向国务院药品监督管理部门和省级药品监督管理部门报告 -/
  violated : FactStatus

@[legal_model] def art30MajorRiskReport :
    LegalModel (FactStatus → FactStatus → Art30MajorRiskReportOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 30 "1"
       "批签发机构在批签发过程中发现疫苗存在重大质量风险的，应当及时向国务院药品监督管理部门和省、自治区、直辖市人民政府药品监督管理部门报告。"
     methods := [.literal]
     conclusion := "批签发机构在批签发过程中发现疫苗存在重大质量风险（`majorQualityRiskFound`）时，及时向国务院药品监督管理部门和省、自治区、直辖市人民政府药品监督管理部门报告（`reportedTimelyToBoth`）的义务（`dutyApplies`）成立；义务成立而未及时向两侧报告的，违反（`violated`）成立；义务成立而报告情况未定时未定。"
     scopeNote := "只核第30条第1款批签发机构的报告义务，覆盖向国务院药品监督管理部门和省级药品监督管理部门两侧及时报告。“及时”的具体时限、报告的具体形式和内容不在本模型范围；是否属于重大质量风险以及是否及时报告作为外部事实提供。"
     externalFacts := [
       "批签发机构在批签发过程中发现涉案疫苗存在重大质量风险的事实",
       "批签发机构及时向国务院药品监督管理部门和省级人民政府药品监督管理部门报告的事实"
     ] },
   fun majorQualityRiskFound reportedTimelyToBoth =>
     { dutyApplies := majorQualityRiskFound
       violated := majorQualityRiskFound.and reportedTimelyToBoth.not }⟩

-- 参数说明：`majorQualityRiskFound` = 批签发机构在批签发过程中发现疫苗存在重大质量风险；`reportedTimelyToBoth` = 及时向国务院药品监督管理部门和省、自治区、直辖市人民政府药品监督管理部门报告。

theorem art30_report_duty_iff (a b : FactStatus) :
    (art30MajorRiskReport.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art30_report_duty_negated_iff (a b : FactStatus) :
    (art30MajorRiskReport.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art30_report_duty_undetermined_iff (a b : FactStatus) :
    (art30MajorRiskReport.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art30_report_violation_iff (a b : FactStatus) :
    (art30MajorRiskReport.expected a b).violated = .established ↔ a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art30_report_violation_negated_iff (a b : FactStatus) :
    (art30MajorRiskReport.expected a b).violated = .negated ↔ a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art30_report_violation_undetermined_iff (a b : FactStatus) :
    (art30MajorRiskReport.expected a b).violated = .undetermined ↔
      a ≠ .negated ∧ b ≠ .established ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art30_report_boundaries :
    (art30MajorRiskReport.expected .established .negated).violated = .established ∧
      (art30MajorRiskReport.expected .established .established).violated = .negated ∧
      (art30MajorRiskReport.expected .negated .negated).violated = .negated ∧
      (art30MajorRiskReport.expected .established .negated).dutyApplies = .established := by
  decide

theorem art30_report_unknown_boundaries :
    (art30MajorRiskReport.expected .established .undetermined).violated = .undetermined ∧
      (art30MajorRiskReport.expected .undetermined .negated).violated = .undetermined ∧
      (art30MajorRiskReport.expected .undetermined .established).violated = .negated ∧
      (art30MajorRiskReport.expected .undetermined .undetermined).dutyApplies = .undetermined := by
  decide

/-- 第30条第2款前句：接到报告后立即进行现场检查 -/
@[legal_model] structure Art30InspectionOutcome where
  /-- 接到报告后立即进行现场检查的义务成立 -/
  dutyApplies : FactStatus
  /-- 未立即进行现场检查 -/
  violated : FactStatus

@[legal_model] def art30Inspection :
    LegalModel (FactStatus → FactStatus → Art30InspectionOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 30 "2"
       "接到报告的部门应当立即对疫苗上市许可持有人进行现场检查，根据检查结果通知批签发机构对疫苗上市许可持有人的相关产品或者所有产品不予批签发或者暂停批签发，并责令疫苗上市许可持有人整改。疫苗上市许可持有人应当立即整改，并及时将整改情况向责令其整改的部门报告。"
     methods := [.literal]
     conclusion := "接到批签发机构关于重大质量风险的报告（`reportReceived`）时，立即对疫苗上市许可持有人进行现场检查（`onSiteInspectionConducted`）的义务（`dutyApplies`）成立；义务成立而未立即进行现场检查的，违反（`violated`）成立；义务成立而检查情况未定时未定。"
     scopeNote := "只核第30条第2款前句接到报告部门（国务院药品监督管理部门或者省级药品监督管理部门）立即进行现场检查的义务。根据检查结果通知批签发机构不予批签发或者暂停批签发另设义务模型，责令整改以及持有人整改另设义务模型；现场检查的程序和结论不在本模型范围。是否接到报告以及是否立即进行检查作为外部事实提供。"
     externalFacts := [
       "接到报告的药品监督管理部门收到批签发机构关于重大质量风险报告的事实",
       "该部门立即对疫苗上市许可持有人进行现场检查的事实"
     ] },
   fun reportReceived onSiteInspectionConducted =>
     { dutyApplies := reportReceived
       violated := reportReceived.and onSiteInspectionConducted.not }⟩

-- 参数说明：`reportReceived` = 接到批签发机构关于重大质量风险的报告；`onSiteInspectionConducted` = 立即对疫苗上市许可持有人进行现场检查。

theorem art30_inspect_duty_iff (a b : FactStatus) :
    (art30Inspection.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art30_inspect_duty_negated_iff (a b : FactStatus) :
    (art30Inspection.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art30_inspect_duty_undetermined_iff (a b : FactStatus) :
    (art30Inspection.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art30_inspect_violation_iff (a b : FactStatus) :
    (art30Inspection.expected a b).violated = .established ↔ a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art30_inspect_violation_negated_iff (a b : FactStatus) :
    (art30Inspection.expected a b).violated = .negated ↔ a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art30_inspect_violation_undetermined_iff (a b : FactStatus) :
    (art30Inspection.expected a b).violated = .undetermined ↔
      a ≠ .negated ∧ b ≠ .established ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art30_inspect_boundaries :
    (art30Inspection.expected .established .negated).violated = .established ∧
      (art30Inspection.expected .established .established).violated = .negated ∧
      (art30Inspection.expected .negated .negated).violated = .negated ∧
      (art30Inspection.expected .established .negated).dutyApplies = .established := by
  decide

theorem art30_inspect_unknown_boundaries :
    (art30Inspection.expected .established .undetermined).violated = .undetermined ∧
      (art30Inspection.expected .undetermined .negated).violated = .undetermined ∧
      (art30Inspection.expected .undetermined .established).violated = .negated ∧
      (art30Inspection.expected .undetermined .undetermined).dutyApplies = .undetermined := by
  decide

/-- 第30条第2款：根据检查结果通知批签发机构不予批签发或者暂停批签发 -/
@[legal_model] structure Art30SuspensionNoticeOutcome where
  /-- 根据检查结果通知批签发机构不予批签发或者暂停批签发的义务成立 -/
  dutyApplies : FactStatus
  /-- 未通知批签发机构不予批签发或者暂停批签发 -/
  violated : FactStatus

@[legal_model] def art30SuspensionNotice :
    LegalModel (FactStatus → FactStatus → Art30SuspensionNoticeOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 30 "2"
       "接到报告的部门应当立即对疫苗上市许可持有人进行现场检查，根据检查结果通知批签发机构对疫苗上市许可持有人的相关产品或者所有产品不予批签发或者暂停批签发，并责令疫苗上市许可持有人整改。疫苗上市许可持有人应当立即整改，并及时将整改情况向责令其整改的部门报告。"
     methods := [.literal]
     conclusion := "根据现场检查结果应当对疫苗上市许可持有人的相关产品或者所有产品不予批签发或者暂停批签发（`suspensionRequiredByInspection`）时，通知批签发机构对相关产品或者所有产品不予批签发或者暂停批签发（`suspensionNotified`）的义务（`dutyApplies`）成立；义务成立而未通知的，违反（`violated`）成立；义务成立而通知情况未定时未定。"
     scopeNote := "只核第30条第2款接到报告部门根据检查结果通知批签发机构不予批签发或者暂停批签发的义务。“相关产品”与“所有产品”的范围由检查结果确定，不属于本模型判断范围；批签发机构收到通知后如何处理不在本模型范围。责令整改以及持有人的整改义务另设义务模型。检查结果的具体内容和是否已经通知作为外部事实提供。"
     externalFacts := [
       "现场检查结果要求对疫苗上市许可持有人的相关产品或者所有产品不予批签发或者暂停批签发的事实",
       "接到报告的部门已经通知批签发机构对相关产品或者所有产品不予批签发或者暂停批签发的事实"
     ] },
   fun suspensionRequiredByInspection suspensionNotified =>
     { dutyApplies := suspensionRequiredByInspection
       violated := suspensionRequiredByInspection.and suspensionNotified.not }⟩

-- 参数说明：`suspensionRequiredByInspection` = 根据现场检查结果应当对疫苗上市许可持有人的相关产品或者所有产品不予批签发或者暂停批签发；`suspensionNotified` = 通知批签发机构对相关产品或者所有产品不予批签发或者暂停批签发。

theorem art30_suspend_duty_iff (a b : FactStatus) :
    (art30SuspensionNotice.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art30_suspend_duty_negated_iff (a b : FactStatus) :
    (art30SuspensionNotice.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art30_suspend_duty_undetermined_iff (a b : FactStatus) :
    (art30SuspensionNotice.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art30_suspend_violation_iff (a b : FactStatus) :
    (art30SuspensionNotice.expected a b).violated = .established ↔ a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art30_suspend_violation_negated_iff (a b : FactStatus) :
    (art30SuspensionNotice.expected a b).violated = .negated ↔ a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art30_suspend_violation_undetermined_iff (a b : FactStatus) :
    (art30SuspensionNotice.expected a b).violated = .undetermined ↔
      a ≠ .negated ∧ b ≠ .established ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art30_suspend_boundaries :
    (art30SuspensionNotice.expected .established .negated).violated = .established ∧
      (art30SuspensionNotice.expected .established .established).violated = .negated ∧
      (art30SuspensionNotice.expected .negated .negated).violated = .negated ∧
      (art30SuspensionNotice.expected .established .negated).dutyApplies = .established := by
  decide

theorem art30_suspend_unknown_boundaries :
    (art30SuspensionNotice.expected .established .undetermined).violated = .undetermined ∧
      (art30SuspensionNotice.expected .undetermined .negated).violated = .undetermined ∧
      (art30SuspensionNotice.expected .undetermined .established).violated = .negated ∧
      (art30SuspensionNotice.expected .undetermined .undetermined).dutyApplies = .undetermined := by
  decide

/-- 第30条第2款后句：被责令整改的疫苗上市许可持有人立即整改并报告 -/
@[legal_model] structure Art30RectificationOutcome where
  /-- 被责令整改的疫苗上市许可持有人立即整改并报告的义务成立 -/
  dutyApplies : FactStatus
  /-- 未立即整改或者未及时报告整改情况 -/
  violated : FactStatus

@[legal_model] def art30Rectification :
    LegalModel (FactStatus → FactStatus → Art30RectificationOutcome) :=
  ⟨{ source := .inEdition ⟨"cn_04_069", "2019-12-01"⟩ 30 "2"
       "接到报告的部门应当立即对疫苗上市许可持有人进行现场检查，根据检查结果通知批签发机构对疫苗上市许可持有人的相关产品或者所有产品不予批签发或者暂停批签发，并责令疫苗上市许可持有人整改。疫苗上市许可持有人应当立即整改，并及时将整改情况向责令其整改的部门报告。"
     methods := [.literal]
     conclusion := "疫苗上市许可持有人被责令整改（`rectificationOrdered`）时，立即整改并及时将整改情况向责令其整改的部门报告（`rectifiedAndReported`）的义务（`dutyApplies`）成立；义务成立而未立即整改或者未及时报告的，违反（`violated`）成立；义务成立而整改、报告情况未定时未定。"
     scopeNote := "只核第30条第2款后句疫苗上市许可持有人立即整改并及时报告整改情况的义务，报告对象为责令其整改的部门。“立即”“及时”的具体时限、整改是否达到要求不在本模型范围；是否被责令整改、是否立即整改并报告作为外部事实提供。"
     externalFacts := [
       "疫苗上市许可持有人被药品监督管理部门责令整改的事实",
       "持有人立即整改并及时将整改情况向责令其整改的部门报告的事实"
     ] },
   fun rectificationOrdered rectifiedAndReported =>
     { dutyApplies := rectificationOrdered
       violated := rectificationOrdered.and rectifiedAndReported.not }⟩

-- 参数说明：`rectificationOrdered` = 疫苗上市许可持有人被责令整改；`rectifiedAndReported` = 立即整改，并及时将整改情况向责令其整改的部门报告。

theorem art30_rectify_duty_iff (a b : FactStatus) :
    (art30Rectification.expected a b).dutyApplies = .established ↔ a = .established := by
  cases a <;> cases b <;> decide

theorem art30_rectify_duty_negated_iff (a b : FactStatus) :
    (art30Rectification.expected a b).dutyApplies = .negated ↔ a = .negated := by
  cases a <;> cases b <;> decide

theorem art30_rectify_duty_undetermined_iff (a b : FactStatus) :
    (art30Rectification.expected a b).dutyApplies = .undetermined ↔ a = .undetermined := by
  cases a <;> cases b <;> decide

theorem art30_rectify_violation_iff (a b : FactStatus) :
    (art30Rectification.expected a b).violated = .established ↔ a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art30_rectify_violation_negated_iff (a b : FactStatus) :
    (art30Rectification.expected a b).violated = .negated ↔ a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art30_rectify_violation_undetermined_iff (a b : FactStatus) :
    (art30Rectification.expected a b).violated = .undetermined ↔
      a ≠ .negated ∧ b ≠ .established ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art30_rectify_boundaries :
    (art30Rectification.expected .established .negated).violated = .established ∧
      (art30Rectification.expected .established .established).violated = .negated ∧
      (art30Rectification.expected .negated .negated).violated = .negated ∧
      (art30Rectification.expected .established .negated).dutyApplies = .established := by
  decide

theorem art30_rectify_unknown_boundaries :
    (art30Rectification.expected .established .undetermined).violated = .undetermined ∧
      (art30Rectification.expected .undetermined .negated).violated = .undetermined ∧
      (art30Rectification.expected .undetermined .established).violated = .negated ∧
      (art30Rectification.expected .undetermined .undetermined).dutyApplies = .undetermined := by
  decide

end CnLaw.Semantics.Administrative.VaccineAdministration.BatchRelease
