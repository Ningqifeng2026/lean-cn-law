import CnLaw.Kernel.LegalModel.Attributes
import CnLaw.Kernel.Organization

/-!
# 《中华人民共和国招标投标法》：招标文件澄清期限、投标截止、开标、串通与弄虚作假、合同订立与报告期限

2017 年 12 月 27 日修正，2017 年 12 月 28 日施行。全国库经济法 `cn_03_015`。

第 23 条招标文件澄清或者修改至少十五日前书面通知所有收受人；
第 24 条依法必须进行招标的项目自招标文件开始发出之日起至投标截止之日止最短不得少于二十日；
第 28 条逾期送达的投标文件应当拒收、投标人少于三个应当重新招标；
第 29 条截止时间前可以补充、修改或者撤回已提交的投标文件并书面通知招标人；
第 32 条禁止投标人相互串通投标报价、与招标人串通投标以及行贿谋取中标；
第 33 条禁止低于成本报价竞标、以他人名义投标或者以其他方式弄虚作假骗取中标；
第 34 条开标应当在提交投标文件截止时间的同一时间公开进行，地点为招标文件预先确定的地点；
第 46 条自中标通知书发出之日起三十日内订立书面合同；
第 47 条依法必须进行招标的项目自确定中标人之日起十五日内向有关行政监督部门提交书面报告；
第 48 条不得转让中标项目、不得将中标项目肢解后分别转让，分包非主体、非关键性工作须符合法定条件且不得再次分包。
-/

namespace CnLaw.Semantics.Economic.MarketDuties.BidDeadlinesAndProcedures
open CnLaw CnLaw.Organization

/-- 第23条：对已发出的招标文件进行必要的澄清或者修改的，应当在投标截止时间至少十五日前，以书面形式通知所有招标文件收受人。 -/
@[legal_model] def art23ClarificationDeadline :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 23 "1"
        "招标人对已发出的招标文件进行必要的澄清或者修改的，应当在招标文件要求提交投标文件截止时间至少十五日前，以书面形式通知所有招标文件收受人。该澄清或者修改的内容为招标文件的组成部分。"
     methods := [.literal]
     conclusion := "招标人对已发出的招标文件进行澄清或者修改（`clarifiedOrModified`）时，澄清或者修改距投标截止时间的天数（`daysBeforeDeadline`）不足十五日的，违反第23条十五日前要件成立；距截止时间十五日以上的，不成立；天数未核定（none）且存在澄清或者修改的，未定；未作澄清或者修改的，不成立。"
     scopeNote := "只核第23条招标文件澄清或者修改距投标截止时间至少十五日的期限要件。以书面形式通知所有招标文件收受人的要件另设模型。`daysBeforeDeadline` 为自澄清或者修改发出之日起至招标文件要求提交投标文件截止之日的日数（自然日）；未核定的填 none。第22条招标文件要求与第24条编制投标文件合理时间不在本模型范围。"
     externalFacts := [
       "招标人是否对已发出的招标文件进行必要的澄清或者修改（`clarifiedOrModified`）",
       "澄清或者修改距投标截止时间的天数（`daysBeforeDeadline`；未核定的填 none）"
     ] },
   fun clarifiedOrModified daysBeforeDeadline =>
     clarifiedOrModified.and (match daysBeforeDeadline with
       | none => .undetermined
       | some n => FactStatus.ofBool (n < 15))⟩

-- `clarifiedOrModified`：招标人对已发出的招标文件进行必要的澄清或者修改
-- `daysBeforeDeadline`：澄清或者修改距投标截止时间的天数

theorem art23_clarification_deadline_spec_none (a : FactStatus) :
    art23ClarificationDeadline.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art23_clarification_deadline_spec_some (a : FactStatus) (n : Nat) :
    art23ClarificationDeadline.expected a (some n) = a.and (FactStatus.ofBool (n < 15)) := by
  cases a <;> rfl

theorem art23_clarification_deadline_spec_some_true (a : FactStatus) (n : Nat) (h : n < 15) :
    art23ClarificationDeadline.expected a (some n) = a := by
  rw [art23_clarification_deadline_spec_some]
  have hb : FactStatus.ofBool (n < 15) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art23_clarification_deadline_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ n < 15) :
    art23ClarificationDeadline.expected a (some n) = .negated := by
  rw [art23_clarification_deadline_spec_some]
  have hb : FactStatus.ofBool (n < 15) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art23_clarification_deadline_iff (a : FactStatus) (d : Option Nat) :
    art23ClarificationDeadline.expected a d = .established ↔
      match d with
      | none => False
      | some n => n < 15 ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : n < 15
      · rw [art23_clarification_deadline_spec_some_true _ _ h]
        simp [h]
      · rw [art23_clarification_deadline_spec_some_false _ _ h]
        simp [h]

theorem art23_clarification_deadline_negated_iff (a : FactStatus) (d : Option Nat) :
    art23ClarificationDeadline.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ n < 15 ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : n < 15
      · rw [art23_clarification_deadline_spec_some_true _ _ h]
        simp [h]
      · rw [art23_clarification_deadline_spec_some_false _ _ h]
        simp [h]

theorem art23_clarification_deadline_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art23ClarificationDeadline.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => n < 15 ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : n < 15
      · rw [art23_clarification_deadline_spec_some_true _ _ h]
        simp [h]
      · rw [art23_clarification_deadline_spec_some_false _ _ h]
        simp [h]

theorem art23_clarification_deadline_boundaries :
    art23ClarificationDeadline.expected .established (some 14) = .established ∧
      art23ClarificationDeadline.expected .undetermined (some 14) = .undetermined ∧
      art23ClarificationDeadline.expected .negated (some 14) = .negated ∧
      art23ClarificationDeadline.expected .established (some 15) = .negated := by
  decide

theorem art23_clarification_deadline_unknown_boundaries :
    art23ClarificationDeadline.expected .established none = .undetermined ∧
      art23ClarificationDeadline.expected .undetermined none = .undetermined ∧
      art23ClarificationDeadline.expected .negated none = .negated ∧
      art23ClarificationDeadline.expected .established (some 15) = .negated := by
  decide

/-- 第23条：澄清或者修改应当以书面形式通知所有招标文件收受人。 -/
@[legal_model] def art23ClarificationWrittenNotice :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 23 "1"
        "招标人对已发出的招标文件进行必要的澄清或者修改的，应当在招标文件要求提交投标文件截止时间至少十五日前，以书面形式通知所有招标文件收受人。"
     methods := [.literal]
     conclusion := "对已发出的招标文件进行澄清或者修改（`clarifiedOrModified` 确认）而未以书面形式通知所有招标文件收受人（`writtenNoticeToAllRecipients` 明确否定）的，违反第23条书面通知要件成立；未作澄清或者修改、或者已书面通知所有收受人的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第23条澄清或者修改应当以书面形式通知所有招标文件收受人的要件。至少十五日前的时间要件另设模型。通知是否送达所有收受人、是否采用书面形式由适用者作为外部事实认定。"
     externalFacts := [
       "招标人是否对已发出的招标文件进行必要的澄清或者修改（`clarifiedOrModified`）",
       "是否以书面形式通知所有招标文件收受人（`writtenNoticeToAllRecipients`）"
     ] },
   fun clarifiedOrModified writtenNoticeToAllRecipients =>
     clarifiedOrModified.and writtenNoticeToAllRecipients.not⟩

theorem art23_written_notice_iff (a b : FactStatus) :
    art23ClarificationWrittenNotice.expected a b = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art23_written_notice_negated_iff (a b : FactStatus) :
    art23ClarificationWrittenNotice.expected a b = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art23_written_notice_undetermined_iff (a b : FactStatus) :
    art23ClarificationWrittenNotice.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art23_written_notice_boundaries :
    art23ClarificationWrittenNotice.expected .established .negated = .established ∧
      art23ClarificationWrittenNotice.expected .established .established = .negated ∧
      art23ClarificationWrittenNotice.expected .negated .negated = .negated ∧
      art23ClarificationWrittenNotice.expected .negated .established = .negated := by
  decide

theorem art23_written_notice_unknown_boundaries :
    art23ClarificationWrittenNotice.expected .undetermined .negated = .undetermined ∧
      art23ClarificationWrittenNotice.expected .established .undetermined = .undetermined ∧
      art23ClarificationWrittenNotice.expected .undetermined .established = .negated ∧
      art23ClarificationWrittenNotice.expected .negated .undetermined = .negated := by
  decide

/-- 第24条：招标人应当确定投标人编制投标文件所需要的合理时间；但是，依法必须进行招标的项目，自招标文件开始发出之日起至投标人提交投标文件截止之日止，最短不得少于二十日。 -/
@[legal_model] def art24MinimumBidPeriod :
    LegalModel (FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 24 "1"
        "招标人应当确定投标人编制投标文件所需要的合理时间；但是，依法必须进行招标的项目，自招标文件开始发出之日起至投标人提交投标文件截止之日止，最短不得少于二十日。"
     methods := [.literal]
     conclusion := "属于依法必须进行招标的项目（`mandatoryBiddingProject`）的，自招标文件开始发出之日起至投标截止之日止的天数（`daysFromIssueToDeadline`）少于二十日的，违反第24条最短不得少于二十日要件成立；达到二十日以上的，不成立；天数未核定（none）且属于依法必须招标项目的，未定；不属于依法必须招标项目的，不成立。"
     scopeNote := "只核第24条依法必须进行招标的项目自招标文件开始发出之日起至投标截止之日止最短不得少于二十日的期限要件。前句“招标人应当确定投标人编制投标文件所需要的合理时间”的一般义务与哪些项目属于依法必须进行招标的项目由《必须招标的工程项目规定》等确定，不在本模型范围。`daysFromIssueToDeadline` 为自招标文件开始发出之日起至投标截止之日的日数（自然日）；未核定的填 none。"
     externalFacts := [
       "是否属于依法必须进行招标的项目（`mandatoryBiddingProject`）",
       "自招标文件开始发出之日起至投标截止之日的天数（`daysFromIssueToDeadline`；未核定的填 none）"
     ] },
   fun mandatoryBiddingProject daysFromIssueToDeadline =>
     mandatoryBiddingProject.and (match daysFromIssueToDeadline with
       | none => .undetermined
       | some n => FactStatus.ofBool (n < 20))⟩

-- `mandatoryBiddingProject`：属于依法必须进行招标的项目
-- `daysFromIssueToDeadline`：自招标文件开始发出之日起至投标截止之日的天数

theorem art24_minimum_period_spec_none (a : FactStatus) :
    art24MinimumBidPeriod.expected a none = a.and .undetermined := by
  cases a <;> rfl

theorem art24_minimum_period_spec_some (a : FactStatus) (n : Nat) :
    art24MinimumBidPeriod.expected a (some n) = a.and (FactStatus.ofBool (n < 20)) := by
  cases a <;> rfl

theorem art24_minimum_period_spec_some_true (a : FactStatus) (n : Nat) (h : n < 20) :
    art24MinimumBidPeriod.expected a (some n) = a := by
  rw [art24_minimum_period_spec_some]
  have hb : FactStatus.ofBool (n < 20) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art24_minimum_period_spec_some_false (a : FactStatus) (n : Nat) (h : ¬ n < 20) :
    art24MinimumBidPeriod.expected a (some n) = .negated := by
  rw [art24_minimum_period_spec_some]
  have hb : FactStatus.ofBool (n < 20) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> rfl

theorem art24_minimum_period_iff (a : FactStatus) (d : Option Nat) :
    art24MinimumBidPeriod.expected a d = .established ↔
      match d with
      | none => False
      | some n => n < 20 ∧ a = .established := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : n < 20
      · rw [art24_minimum_period_spec_some_true _ _ h]
        simp [h]
      · rw [art24_minimum_period_spec_some_false _ _ h]
        simp [h]

theorem art24_minimum_period_negated_iff (a : FactStatus) (d : Option Nat) :
    art24MinimumBidPeriod.expected a d = .negated ↔
      match d with
      | none => a = .negated
      | some n => ¬ n < 20 ∨ a = .negated := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : n < 20
      · rw [art24_minimum_period_spec_some_true _ _ h]
        simp [h]
      · rw [art24_minimum_period_spec_some_false _ _ h]
        simp [h]

theorem art24_minimum_period_undetermined_iff (a : FactStatus) (d : Option Nat) :
    art24MinimumBidPeriod.expected a d = .undetermined ↔
      match d with
      | none => a ≠ .negated
      | some n => n < 20 ∧ a = .undetermined := by
  cases d with
  | none => cases a <;> decide
  | some n =>
      by_cases h : n < 20
      · rw [art24_minimum_period_spec_some_true _ _ h]
        simp [h]
      · rw [art24_minimum_period_spec_some_false _ _ h]
        simp [h]

theorem art24_minimum_period_boundaries :
    art24MinimumBidPeriod.expected .established (some 19) = .established ∧
      art24MinimumBidPeriod.expected .undetermined (some 19) = .undetermined ∧
      art24MinimumBidPeriod.expected .negated (some 19) = .negated ∧
      art24MinimumBidPeriod.expected .established (some 20) = .negated := by
  decide

theorem art24_minimum_period_unknown_boundaries :
    art24MinimumBidPeriod.expected .established none = .undetermined ∧
      art24MinimumBidPeriod.expected .undetermined none = .undetermined ∧
      art24MinimumBidPeriod.expected .negated none = .negated ∧
      art24MinimumBidPeriod.expected .established (some 20) = .negated := by
  decide

/-- 第28条第2款：在招标文件要求提交投标文件的截止时间后送达的投标文件，招标人应当拒收。 -/
@[legal_model] def art28LateBidAcceptance :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 28 "2"
        "在招标文件要求提交投标文件的截止时间后送达的投标文件，招标人应当拒收。"
     methods := [.literal]
     conclusion := "在投标截止时间后送达投标文件（`lateBidReceived` 确认）而招标人予以接受（`acceptedByTenderer` 确认）的，违反第28条第2款应当拒收义务成立；不存在逾期送达或者招标人拒收的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第28条第2款截止时间后送达的投标文件招标人应当拒收的义务。第28条第1款投标人应当在截止时间前送达、招标人签收保存不得开启以及投标人少于三个应当重新招标另设模型。投标文件是否逾期送达、招标人是否接受作为外部事实提供。"
     externalFacts := [
       "是否在投标截止时间后收到投标文件（`lateBidReceived`）",
       "招标人是否接受该逾期送达的投标文件（`acceptedByTenderer`）"
     ] },
   fun lateBidReceived acceptedByTenderer =>
     lateBidReceived.and acceptedByTenderer⟩

theorem art28_late_bid_iff (a b : FactStatus) :
    art28LateBidAcceptance.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art28_late_bid_negated_iff (a b : FactStatus) :
    art28LateBidAcceptance.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art28_late_bid_undetermined_iff (a b : FactStatus) :
    art28LateBidAcceptance.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art28_late_bid_boundaries :
    art28LateBidAcceptance.expected .established .established = .established ∧
      art28LateBidAcceptance.expected .established .negated = .negated ∧
      art28LateBidAcceptance.expected .negated .established = .negated ∧
      art28LateBidAcceptance.expected .negated .negated = .negated := by
  decide

theorem art28_late_bid_unknown_boundaries :
    art28LateBidAcceptance.expected .undetermined .established = .undetermined ∧
      art28LateBidAcceptance.expected .established .undetermined = .undetermined ∧
      art28LateBidAcceptance.expected .undetermined .negated = .negated ∧
      art28LateBidAcceptance.expected .negated .undetermined = .negated := by
  decide

/-- 第28条第1款：投标人少于三个的，招标人应当依照本法重新招标。 -/
@[legal_model] def art28RetenderAfterFewBidders :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 28 "1"
        "投标人应当在招标文件要求提交投标文件的截止时间前，将投标文件送达投标地点。招标人收到投标文件后，应当签收保存，不得开启。投标人少于三个的，招标人应当依照本法重新招标。"
     methods := [.literal]
     conclusion := "投标人少于三个（`fewerThanThreeBidders` 确认）而未依照本法重新招标（`retenderedAsRequired` 明确否定）的，违反第28条第1款重新招标义务成立；投标人达到三个以上或者已经重新招标的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第28条第1款投标人少于三个时招标人应当依照本法重新招标的义务。投标人送达、签收保存、不得开启等规则不在本模型展开；重新招标的具体程序依照本法及实施条例的规定，不在本模型范围。投标人人数与是否重新招标作为外部事实提供。"
     externalFacts := [
       "投标人是否少于三个（`fewerThanThreeBidders`）",
       "招标人是否依照本法重新招标（`retenderedAsRequired`）"
     ] },
   fun fewerThanThreeBidders retenderedAsRequired =>
     fewerThanThreeBidders.and retenderedAsRequired.not⟩

theorem art28_retender_iff (a b : FactStatus) :
    art28RetenderAfterFewBidders.expected a b = .established ↔
      a = .established ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art28_retender_negated_iff (a b : FactStatus) :
    art28RetenderAfterFewBidders.expected a b = .negated ↔
      a = .negated ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art28_retender_undetermined_iff (a b : FactStatus) :
    art28RetenderAfterFewBidders.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art28_retender_boundaries :
    art28RetenderAfterFewBidders.expected .established .negated = .established ∧
      art28RetenderAfterFewBidders.expected .established .established = .negated ∧
      art28RetenderAfterFewBidders.expected .negated .negated = .negated ∧
      art28RetenderAfterFewBidders.expected .negated .established = .negated := by
  decide

theorem art28_retender_unknown_boundaries :
    art28RetenderAfterFewBidders.expected .undetermined .negated = .undetermined ∧
      art28RetenderAfterFewBidders.expected .established .undetermined = .undetermined ∧
      art28RetenderAfterFewBidders.expected .undetermined .established = .negated ∧
      art28RetenderAfterFewBidders.expected .negated .undetermined = .negated := by
  decide

/-- 第29条：投标人在招标文件要求提交投标文件的截止时间前，可以补充、修改或者撤回已提交的投标文件，并书面通知招标人。 -/
@[legal_model] def art29ModificationRequisites :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 29 "1"
        "投标人在招标文件要求提交投标文件的截止时间前，可以补充、修改或者撤回已提交的投标文件，并书面通知招标人。补充、修改的内容为投标文件的组成部分。"
     methods := [.literal]
     conclusion := "投标人对已提交的投标文件进行补充、修改或者撤回（`modifiedOrWithdrawn` 确认）的，在投标截止时间前（`beforeDeadline` 确认）且书面通知招标人（`writtenNoticeToTenderer` 确认）的，不构成违反；补充、修改或者撤回发生在截止时间后（`beforeDeadline` 明确否定）或者未书面通知招标人（`writtenNoticeToTenderer` 明确否定）的，违反第29条要件成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第29条投标人补充、修改或者撤回已提交投标文件应当在投标截止时间前并书面通知招标人的要件。第29条关于补充、修改内容为投标文件组成部分的规则不在本模型范围。补充、修改、撤回是否发生在截止时间前以及是否书面通知作为外部事实提供；公开招标以外的邀请招标等不改变本条要件。"
     externalFacts := [
       "投标人是否对已提交的投标文件进行补充、修改或者撤回（`modifiedOrWithdrawn`）",
       "补充、修改或者撤回是否发生在投标截止时间前（`beforeDeadline`）",
       "是否书面通知招标人（`writtenNoticeToTenderer`）"
     ] },
   fun modifiedOrWithdrawn beforeDeadline writtenNoticeToTenderer =>
     modifiedOrWithdrawn.and (beforeDeadline.not.or writtenNoticeToTenderer.not)⟩

theorem art29_modification_iff (a b c : FactStatus) :
    art29ModificationRequisites.expected a b c = .established ↔
      a = .established ∧ (b = .negated ∨ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art29_modification_negated_iff (a b c : FactStatus) :
    art29ModificationRequisites.expected a b c = .negated ↔
      a = .negated ∨ (b = .established ∧ c = .established) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art29_modification_undetermined_iff (a b c : FactStatus) :
    art29ModificationRequisites.expected a b c = .undetermined ↔
      (a = .undetermined ∧ ¬ (b = .established ∧ c = .established)) ∨
        (a ≠ .negated ∧ b ≠ .negated ∧ c ≠ .negated ∧ (b = .undetermined ∨ c = .undetermined)) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art29_modification_boundaries :
    art29ModificationRequisites.expected .established .negated .established = .established ∧
      art29ModificationRequisites.expected .established .established .negated = .established ∧
      art29ModificationRequisites.expected .established .established .established = .negated ∧
      art29ModificationRequisites.expected .negated .negated .negated = .negated := by
  decide

theorem art29_modification_unknown_boundaries :
    art29ModificationRequisites.expected .established .undetermined .established = .undetermined ∧
      art29ModificationRequisites.expected .established .negated .undetermined = .established ∧
      art29ModificationRequisites.expected .undetermined .established .established = .negated ∧
      art29ModificationRequisites.expected .negated .established .established = .negated := by
  decide

/-- 第32条第1款：投标人不得相互串通投标报价，不得排挤其他投标人的公平竞争，损害招标人或者其他投标人的合法权益。 -/
@[legal_model] def art32BiddersCollusion :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 32 "1"
        "投标人不得相互串通投标报价，不得排挤其他投标人的公平竞争，损害招标人或者其他投标人的合法权益。"
     methods := [.literal]
     conclusion := "投标人相互串通投标报价（`colludedOnBidPrice` 确认）或者排挤其他投标人的公平竞争（`squeezedFairCompetition` 确认）的，违反第32条第1款禁止成立；两项均明确否定的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第32条第1款禁止投标人相互串通投标报价与排挤其他投标人公平竞争的规则。第32条第2款投标人与招标人串通投标、第32条第3款行贿谋取中标另设模型。串通投标的具体情形与认定依照本法实施条例等规定，不在本模型展开；串通行为是否损害招标人或者其他投标人合法权益作为事实背景，不在本模型另设要件。"
     externalFacts := [
       "投标人是否相互串通投标报价（`colludedOnBidPrice`）",
       "投标人是否排挤其他投标人的公平竞争（`squeezedFairCompetition`）"
     ] },
   fun colludedOnBidPrice squeezedFairCompetition =>
     colludedOnBidPrice.or squeezedFairCompetition⟩

theorem art32_bidders_collusion_iff (a b : FactStatus) :
    art32BiddersCollusion.expected a b = .established ↔
      a = .established ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art32_bidders_collusion_negated_iff (a b : FactStatus) :
    art32BiddersCollusion.expected a b = .negated ↔
      a = .negated ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art32_bidders_collusion_undetermined_iff (a b : FactStatus) :
    art32BiddersCollusion.expected a b = .undetermined ↔
      ¬ (a = .established ∨ b = .established) ∧ ¬ (a = .negated ∧ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art32_bidders_collusion_boundaries :
    art32BiddersCollusion.expected .established .negated = .established ∧
      art32BiddersCollusion.expected .negated .established = .established ∧
      art32BiddersCollusion.expected .negated .negated = .negated ∧
      art32BiddersCollusion.expected .established .established = .established := by
  decide

theorem art32_bidders_collusion_unknown_boundaries :
    art32BiddersCollusion.expected .undetermined .negated = .undetermined ∧
      art32BiddersCollusion.expected .negated .undetermined = .undetermined ∧
      art32BiddersCollusion.expected .undetermined .established = .established ∧
      art32BiddersCollusion.expected .established .undetermined = .established := by
  decide

/-- 第32条第2款：投标人不得与招标人串通投标，损害国家利益、社会公共利益或者他人的合法权益。 -/
@[legal_model] def art32TendererCollusion :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 32 "2"
        "投标人不得与招标人串通投标，损害国家利益、社会公共利益或者他人的合法权益。"
     methods := [.literal]
     conclusion := "投标人与招标人串通投标（`colludedWithTenderer` 确认）并损害国家利益、社会公共利益或者他人合法权益（`harmedPublicOrOthersInterests` 确认）的，违反第32条第2款禁止成立；串通或者损害任一明确否定的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第32条第2款投标人不得与招标人串通投标损害国家利益、社会公共利益或者他人合法权益的禁止。第32条第1款投标人相互串通、第32条第3款行贿谋取中标另设模型。串通投标的具体认定依照本法实施条例等规定，不在本模型展开。"
     externalFacts := [
       "投标人是否与招标人串通投标（`colludedWithTenderer`）",
       "是否损害国家利益、社会公共利益或者他人的合法权益（`harmedPublicOrOthersInterests`）"
     ] },
   fun colludedWithTenderer harmedPublicOrOthersInterests =>
     colludedWithTenderer.and harmedPublicOrOthersInterests⟩

theorem art32_tenderer_collusion_iff (a b : FactStatus) :
    art32TendererCollusion.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art32_tenderer_collusion_negated_iff (a b : FactStatus) :
    art32TendererCollusion.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art32_tenderer_collusion_undetermined_iff (a b : FactStatus) :
    art32TendererCollusion.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art32_tenderer_collusion_boundaries :
    art32TendererCollusion.expected .established .established = .established ∧
      art32TendererCollusion.expected .established .negated = .negated ∧
      art32TendererCollusion.expected .negated .established = .negated ∧
      art32TendererCollusion.expected .negated .negated = .negated := by
  decide

theorem art32_tenderer_collusion_unknown_boundaries :
    art32TendererCollusion.expected .undetermined .established = .undetermined ∧
      art32TendererCollusion.expected .established .undetermined = .undetermined ∧
      art32TendererCollusion.expected .undetermined .negated = .negated ∧
      art32TendererCollusion.expected .negated .undetermined = .negated := by
  decide

/-- 第32条第3款：禁止投标人以向招标人或者评标委员会成员行贿的手段谋取中标。 -/
@[legal_model] def art32BriberyToWin :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 32 "3"
        "禁止投标人以向招标人或者评标委员会成员行贿的手段谋取中标。"
     methods := [.literal]
     conclusion := "投标人向招标人或者评标委员会成员行贿（`bribedTendererOrCommitteeMember` 确认）并以此谋取中标（`soughtWinThroughBribery` 确认）的，违反第32条第3款禁止成立；行贿或者谋取中标任一明确否定的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第32条第3款禁止投标人以向招标人或者评标委员会成员行贿的手段谋取中标的规则。行贿罪等刑事责任与其他法律的调整不在本模型范围。是否行贿、是否以此谋取中标由适用者作为外部事实认定。"
     externalFacts := [
       "投标人是否向招标人或者评标委员会成员行贿（`bribedTendererOrCommitteeMember`）",
       "是否以行贿手段谋取中标（`soughtWinThroughBribery`）"
     ] },
   fun bribedTendererOrCommitteeMember soughtWinThroughBribery =>
     bribedTendererOrCommitteeMember.and soughtWinThroughBribery⟩

theorem art32_bribery_iff (a b : FactStatus) :
    art32BriberyToWin.expected a b = .established ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art32_bribery_negated_iff (a b : FactStatus) :
    art32BriberyToWin.expected a b = .negated ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art32_bribery_undetermined_iff (a b : FactStatus) :
    art32BriberyToWin.expected a b = .undetermined ↔
      (a = .undetermined ∧ b ≠ .negated) ∨ (a ≠ .negated ∧ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art32_bribery_boundaries :
    art32BriberyToWin.expected .established .established = .established ∧
      art32BriberyToWin.expected .established .negated = .negated ∧
      art32BriberyToWin.expected .negated .established = .negated ∧
      art32BriberyToWin.expected .negated .negated = .negated := by
  decide

theorem art32_bribery_unknown_boundaries :
    art32BriberyToWin.expected .undetermined .established = .undetermined ∧
      art32BriberyToWin.expected .established .undetermined = .undetermined ∧
      art32BriberyToWin.expected .undetermined .negated = .negated ∧
      art32BriberyToWin.expected .negated .undetermined = .negated := by
  decide

/-- 第33条：投标人不得以低于成本的报价竞标，也不得以他人名义投标或者以其他方式弄虚作假，骗取中标。 -/
@[legal_model] def art33BelowCostOrFraud :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 33 "1"
        "投标人不得以低于成本的报价竞标，也不得以他人名义投标或者以其他方式弄虚作假，骗取中标。"
     methods := [.literal]
     conclusion := "投标人以低于成本的报价竞标（`belowCostBid` 确认）、以他人名义投标（`bidInAnothersName` 确认）或者以其他方式弄虚作假骗取中标（`otherFraudToWin` 确认）任一项成立的，违反第33条禁止成立；三项均明确否定的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第33条禁止低于成本报价竞标、以他人名义投标以及以其他方式弄虚作假骗取中标的规则。报价是否低于成本、是否属于以他人名义投标或者弄虚作假由适用者作为外部事实认定，不审查成本核算方法或者资质审查程序。"
     externalFacts := [
       "投标人是否以低于成本的报价竞标（`belowCostBid`）",
       "投标人是否以他人名义投标（`bidInAnothersName`）",
       "投标人是否以其他方式弄虚作假骗取中标（`otherFraudToWin`）"
     ] },
   fun belowCostBid bidInAnothersName otherFraudToWin =>
     belowCostBid.or (bidInAnothersName.or otherFraudToWin)⟩

theorem art33_below_cost_iff (a b c : FactStatus) :
    art33BelowCostOrFraud.expected a b c = .established ↔
      a = .established ∨ b = .established ∨ c = .established := by
  cases a <;> cases b <;> cases c <;> decide

theorem art33_below_cost_negated_iff (a b c : FactStatus) :
    art33BelowCostOrFraud.expected a b c = .negated ↔
      a = .negated ∧ b = .negated ∧ c = .negated := by
  cases a <;> cases b <;> cases c <;> decide

theorem art33_below_cost_undetermined_iff (a b c : FactStatus) :
    art33BelowCostOrFraud.expected a b c = .undetermined ↔
      ¬ (a = .established ∨ b = .established ∨ c = .established) ∧
        ¬ (a = .negated ∧ b = .negated ∧ c = .negated) := by
  cases a <;> cases b <;> cases c <;> decide

theorem art33_below_cost_boundaries :
    art33BelowCostOrFraud.expected .established .negated .negated = .established ∧
      art33BelowCostOrFraud.expected .negated .established .negated = .established ∧
      art33BelowCostOrFraud.expected .negated .negated .established = .established ∧
      art33BelowCostOrFraud.expected .negated .negated .negated = .negated := by
  decide

theorem art33_below_cost_unknown_boundaries :
    art33BelowCostOrFraud.expected .undetermined .negated .negated = .undetermined ∧
      art33BelowCostOrFraud.expected .negated .undetermined .negated = .undetermined ∧
      art33BelowCostOrFraud.expected .negated .negated .undetermined = .undetermined ∧
      art33BelowCostOrFraud.expected .undetermined .established .negated = .established := by
  decide

/-- 第34条：开标应当在招标文件确定的提交投标文件截止时间的同一时间公开进行；开标地点应当为招标文件中预先确定的地点。 -/
@[legal_model] def art34OpeningRequisites :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 34 "1"
        "开标应当在招标文件确定的提交投标文件截止时间的同一时间公开进行；开标地点应当为招标文件中预先确定的地点。"
     methods := [.literal]
     conclusion := "开标未在招标文件确定的提交投标文件截止时间的同一时间公开进行（`openedAtDeadlineTime` 明确否定），或者开标地点不是招标文件中预先确定的地点（`openedAtPredeterminedPlace` 明确否定）的，违反第34条要件成立；两项均明确确认的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第34条开标时间应当与提交投标文件截止时间同一时间公开进行、开标地点应当为招标文件预先确定地点的要件。开标是否公开、是否邀请投标人代表参加、开标程序与唱标规则依照本法及实施条例规定，不在本模型展开。开标时间与地点是否符合作为外部事实提供。"
     externalFacts := [
       "开标是否在提交投标文件截止时间的同一时间公开进行（`openedAtDeadlineTime`）",
       "开标地点是否为招标文件中预先确定的地点（`openedAtPredeterminedPlace`）"
     ] },
   fun openedAtDeadlineTime openedAtPredeterminedPlace =>
     openedAtDeadlineTime.not.or openedAtPredeterminedPlace.not⟩

theorem art34_opening_iff (a b : FactStatus) :
    art34OpeningRequisites.expected a b = .established ↔
      a = .negated ∨ b = .negated := by
  cases a <;> cases b <;> decide

theorem art34_opening_negated_iff (a b : FactStatus) :
    art34OpeningRequisites.expected a b = .negated ↔
      a = .established ∧ b = .established := by
  cases a <;> cases b <;> decide

theorem art34_opening_undetermined_iff (a b : FactStatus) :
    art34OpeningRequisites.expected a b = .undetermined ↔
      a ≠ .negated ∧ b ≠ .negated ∧ (a = .undetermined ∨ b = .undetermined) := by
  cases a <;> cases b <;> decide

theorem art34_opening_boundaries :
    art34OpeningRequisites.expected .negated .established = .established ∧
      art34OpeningRequisites.expected .established .negated = .established ∧
      art34OpeningRequisites.expected .established .established = .negated ∧
      art34OpeningRequisites.expected .negated .negated = .established := by
  decide

theorem art34_opening_unknown_boundaries :
    art34OpeningRequisites.expected .undetermined .established = .undetermined ∧
      art34OpeningRequisites.expected .established .undetermined = .undetermined ∧
      art34OpeningRequisites.expected .undetermined .negated = .established ∧
      art34OpeningRequisites.expected .negated .undetermined = .established := by
  decide

/-- 第46条第1款：招标人和中标人应当自中标通知书发出之日起三十日内，按照招标文件和中标人的投标文件订立书面合同。 -/
@[legal_model] def art46ContractDeadline :
    LegalModel (FactStatus → FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 46 "1"
        "招标人和中标人应当自中标通知书发出之日起三十日内，按照招标文件和中标人的投标文件订立书面合同。招标人和中标人不得再行订立背离合同实质性内容的其他协议。"
     methods := [.literal]
     conclusion := "中标通知书已发出（`awardNoticeIssued`）而自中标通知书发出之日起超过三十日仍未订立书面合同（`contractSigned` 明确否定、`daysSinceAwardNotice` 超过三十日）的，违反第46条第1款三十日内订立书面合同义务成立；已订立书面合同或者三十日内尚未届满的，不成立；天数未核定（none）且未订立书面合同的，未定；未发出中标通知书的，不成立。"
     scopeNote := "只核第46条第1款自中标通知书发出之日起三十日内按照招标文件和中标人的投标文件订立书面合同的期限要件。不得再行订立背离合同实质性内容的其他协议另设规则不在本模型范围；第46条第2款履约保证金不在本模型范围；第45条中标通知书与第48条履行义务、转让与分包另设模型。`daysSinceAwardNotice` 为自中标通知书发出之日起至审查之日止的日数（自然日）；未核定的填 none。"
     externalFacts := [
       "招标人是否已发出中标通知书（`awardNoticeIssued`）",
       "招标人和中标人是否已订立书面合同（`contractSigned`）",
       "自中标通知书发出之日起的天数（`daysSinceAwardNotice`；未核定的填 none）"
     ] },
   fun awardNoticeIssued contractSigned daysSinceAwardNotice =>
     awardNoticeIssued.and (contractSigned.not.and (match daysSinceAwardNotice with
       | none => .undetermined
       | some n => FactStatus.ofBool (30 < n)))⟩

-- `awardNoticeIssued`：招标人已发出中标通知书
-- `contractSigned`：招标人和中标人已订立书面合同
-- `daysSinceAwardNotice`：自中标通知书发出之日起的天数

theorem art46_contract_deadline_spec_none (a b : FactStatus) :
    art46ContractDeadline.expected a b none = a.and (b.not.and .undetermined) := by
  cases a <;> cases b <;> rfl

theorem art46_contract_deadline_spec_some (a b : FactStatus) (n : Nat) :
    art46ContractDeadline.expected a b (some n) = a.and (b.not.and (FactStatus.ofBool (30 < n))) := by
  cases a <;> cases b <;> rfl

theorem art46_contract_deadline_spec_some_true (a b : FactStatus) (n : Nat) (h : 30 < n) :
    art46ContractDeadline.expected a b (some n) = a.and b.not := by
  rw [art46_contract_deadline_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases b <;> rfl

theorem art46_contract_deadline_spec_some_false (a b : FactStatus) (n : Nat) (h : ¬ 30 < n) :
    art46ContractDeadline.expected a b (some n) = .negated := by
  rw [art46_contract_deadline_spec_some]
  have hb : FactStatus.ofBool (30 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> cases b <;> rfl

theorem art46_contract_deadline_iff (a b : FactStatus) (d : Option Nat) :
    art46ContractDeadline.expected a b d = .established ↔
      match d with
      | none => False
      | some n => 30 < n ∧ a = .established ∧ b = .negated := by
  cases d with
  | none => cases a <;> cases b <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art46_contract_deadline_spec_some_true _ _ _ h]
        simp [h, FactStatus.and_eq_established_iff, FactStatus.not_eq_established_iff]
      · rw [art46_contract_deadline_spec_some_false _ _ _ h]
        simp [h]

theorem art46_contract_deadline_negated_iff (a b : FactStatus) (d : Option Nat) :
    art46ContractDeadline.expected a b d = .negated ↔
      match d with
      | none => a = .negated ∨ b = .established
      | some n => a = .negated ∨ b = .established ∨ ¬ 30 < n := by
  cases d with
  | none => cases a <;> cases b <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art46_contract_deadline_spec_some_true _ _ _ h]
        simp [h, FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff]
      · rw [art46_contract_deadline_spec_some_false _ _ _ h]
        simp [h]

theorem art46_contract_deadline_undetermined_iff (a b : FactStatus) (d : Option Nat) :
    art46ContractDeadline.expected a b d = .undetermined ↔
      match d with
      | none => a ≠ .negated ∧ b ≠ .established
      | some n =>
          30 < n ∧
            ((a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined)) := by
  cases d with
  | none => cases a <;> cases b <;> decide
  | some n =>
      by_cases h : 30 < n
      · rw [art46_contract_deadline_spec_some_true _ _ _ h]
        simp [h, FactStatus.and_eq_undetermined_iff, FactStatus.not_eq_negated_iff,
          FactStatus.not_eq_undetermined_iff]
      · rw [art46_contract_deadline_spec_some_false _ _ _ h]
        simp [h]

theorem art46_contract_deadline_boundaries :
    art46ContractDeadline.expected .established .negated (some 31) = .established ∧
      art46ContractDeadline.expected .established .established (some 31) = .negated ∧
      art46ContractDeadline.expected .negated .negated (some 31) = .negated ∧
      art46ContractDeadline.expected .undetermined .negated (some 31) = .undetermined ∧
      art46ContractDeadline.expected .established .negated (some 30) = .negated := by
  decide

theorem art46_contract_deadline_unknown_boundaries :
    art46ContractDeadline.expected .established .negated none = .undetermined ∧
      art46ContractDeadline.expected .undetermined .negated none = .undetermined ∧
      art46ContractDeadline.expected .negated .negated none = .negated ∧
      art46ContractDeadline.expected .established .established none = .negated ∧
      art46ContractDeadline.expected .established .negated (some 30) = .negated := by
  decide

/-- 第47条：依法必须进行招标的项目，招标人应当自确定中标人之日起十五日内，向有关行政监督部门提交招标投标情况的书面报告。 -/
@[legal_model] def art47WrittenReportDeadline :
    LegalModel (FactStatus → FactStatus → Option Nat → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 47 "1"
        "依法必须进行招标的项目，招标人应当自确定中标人之日起十五日内，向有关行政监督部门提交招标投标情况的书面报告。"
     methods := [.literal]
     conclusion := "属于依法必须进行招标的项目且已确定中标人（`mandatoryProjectAwardDetermined`）的，自确定中标人之日起超过十五日仍未提交招标投标情况书面报告（`reportSubmitted` 明确否定、`daysSinceAwardDetermined` 超过十五日）的，违反第47条十五日内提交书面报告义务成立；已提交书面报告或者十五日内尚未届满的，不成立；天数未核定（none）且未提交的，未定；不属于依法必须招标项目或者尚未确定中标人的，不成立。"
     scopeNote := "只核第47条依法必须进行招标的项目自确定中标人之日起十五日内向有关行政监督部门提交招标投标情况书面报告的期限要件。书面报告的具体内容、受理的行政监督部门与报告格式依照本法实施条例等规定，不在本模型展开。`daysSinceAwardDetermined` 为自确定中标人之日起至审查之日止的日数（自然日）；未核定的填 none。"
     externalFacts := [
       "是否属于依法必须进行招标的项目且已确定中标人（`mandatoryProjectAwardDetermined`）",
       "招标人是否向有关行政监督部门提交招标投标情况书面报告（`reportSubmitted`）",
       "自确定中标人之日起的天数（`daysSinceAwardDetermined`；未核定的填 none）"
     ] },
   fun mandatoryProjectAwardDetermined reportSubmitted daysSinceAwardDetermined =>
     mandatoryProjectAwardDetermined.and (reportSubmitted.not.and (match daysSinceAwardDetermined with
       | none => .undetermined
       | some n => FactStatus.ofBool (15 < n)))⟩

-- `mandatoryProjectAwardDetermined`：属于依法必须进行招标的项目且已确定中标人
-- `reportSubmitted`：向有关行政监督部门提交招标投标情况书面报告
-- `daysSinceAwardDetermined`：自确定中标人之日起的天数

theorem art47_report_deadline_spec_none (a b : FactStatus) :
    art47WrittenReportDeadline.expected a b none = a.and (b.not.and .undetermined) := by
  cases a <;> cases b <;> rfl

theorem art47_report_deadline_spec_some (a b : FactStatus) (n : Nat) :
    art47WrittenReportDeadline.expected a b (some n) = a.and (b.not.and (FactStatus.ofBool (15 < n))) := by
  cases a <;> cases b <;> rfl

theorem art47_report_deadline_spec_some_true (a b : FactStatus) (n : Nat) (h : 15 < n) :
    art47WrittenReportDeadline.expected a b (some n) = a.and b.not := by
  rw [art47_report_deadline_spec_some]
  have hb : FactStatus.ofBool (15 < n) = .established := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases b <;> rfl

theorem art47_report_deadline_spec_some_false (a b : FactStatus) (n : Nat) (h : ¬ 15 < n) :
    art47WrittenReportDeadline.expected a b (some n) = .negated := by
  rw [art47_report_deadline_spec_some]
  have hb : FactStatus.ofBool (15 < n) = .negated := by simp [FactStatus.ofBool, h]
  rw [hb]
  cases a <;> cases b <;> rfl

theorem art47_report_deadline_iff (a b : FactStatus) (d : Option Nat) :
    art47WrittenReportDeadline.expected a b d = .established ↔
      match d with
      | none => False
      | some n => 15 < n ∧ a = .established ∧ b = .negated := by
  cases d with
  | none => cases a <;> cases b <;> decide
  | some n =>
      by_cases h : 15 < n
      · rw [art47_report_deadline_spec_some_true _ _ _ h]
        simp [h, FactStatus.and_eq_established_iff, FactStatus.not_eq_established_iff]
      · rw [art47_report_deadline_spec_some_false _ _ _ h]
        simp [h]

theorem art47_report_deadline_negated_iff (a b : FactStatus) (d : Option Nat) :
    art47WrittenReportDeadline.expected a b d = .negated ↔
      match d with
      | none => a = .negated ∨ b = .established
      | some n => a = .negated ∨ b = .established ∨ ¬ 15 < n := by
  cases d with
  | none => cases a <;> cases b <;> decide
  | some n =>
      by_cases h : 15 < n
      · rw [art47_report_deadline_spec_some_true _ _ _ h]
        simp [h, FactStatus.and_eq_negated_iff, FactStatus.not_eq_negated_iff]
      · rw [art47_report_deadline_spec_some_false _ _ _ h]
        simp [h]

theorem art47_report_deadline_undetermined_iff (a b : FactStatus) (d : Option Nat) :
    art47WrittenReportDeadline.expected a b d = .undetermined ↔
      match d with
      | none => a ≠ .negated ∧ b ≠ .established
      | some n =>
          15 < n ∧
            ((a = .undetermined ∧ b ≠ .established) ∨ (a ≠ .negated ∧ b = .undetermined)) := by
  cases d with
  | none => cases a <;> cases b <;> decide
  | some n =>
      by_cases h : 15 < n
      · rw [art47_report_deadline_spec_some_true _ _ _ h]
        simp [h, FactStatus.and_eq_undetermined_iff, FactStatus.not_eq_negated_iff,
          FactStatus.not_eq_undetermined_iff]
      · rw [art47_report_deadline_spec_some_false _ _ _ h]
        simp [h]

theorem art47_report_deadline_boundaries :
    art47WrittenReportDeadline.expected .established .negated (some 16) = .established ∧
      art47WrittenReportDeadline.expected .established .established (some 16) = .negated ∧
      art47WrittenReportDeadline.expected .negated .negated (some 16) = .negated ∧
      art47WrittenReportDeadline.expected .undetermined .negated (some 16) = .undetermined ∧
      art47WrittenReportDeadline.expected .established .negated (some 15) = .negated := by
  decide

theorem art47_report_deadline_unknown_boundaries :
    art47WrittenReportDeadline.expected .established .negated none = .undetermined ∧
      art47WrittenReportDeadline.expected .undetermined .negated none = .undetermined ∧
      art47WrittenReportDeadline.expected .negated .negated none = .negated ∧
      art47WrittenReportDeadline.expected .established .established none = .negated ∧
      art47WrittenReportDeadline.expected .established .negated (some 15) = .negated := by
  decide

/-- 第48条第1款：中标人不得向他人转让中标项目，也不得将中标项目肢解后分别向他人转让。 -/
@[legal_model] def art48TransferProhibition :
    LegalModel (FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 48 "1"
        "中标人应当按照合同约定履行义务，完成中标项目。中标人不得向他人转让中标项目，也不得将中标项目肢解后分别向他人转让。"
     methods := [.literal]
     conclusion := "中标人向他人转让中标项目（`transferredAwardProject` 确认）或者将中标项目肢解后分别向他人转让（`dividedAndTransferred` 确认）的，违反第48条第1款禁止成立；两项均明确否定的，不成立；无明确否定而仍有未核实项的，未定。"
     scopeNote := "只核第48条第1款中标人不得向他人转让中标项目、不得将中标项目肢解后分别向他人转让的禁止。中标人应当按照合同约定履行义务、完成中标项目的一般义务与第48条第2款、第3款分包规则另设模型。是否属于转让或者肢解转让由适用者作为外部事实认定。"
     externalFacts := [
       "中标人是否向他人转让中标项目（`transferredAwardProject`）",
       "中标人是否将中标项目肢解后分别向他人转让（`dividedAndTransferred`）"
     ] },
   fun transferredAwardProject dividedAndTransferred =>
     transferredAwardProject.or dividedAndTransferred⟩

theorem art48_transfer_iff (a b : FactStatus) :
    art48TransferProhibition.expected a b = .established ↔
      a = .established ∨ b = .established := by
  cases a <;> cases b <;> decide

theorem art48_transfer_negated_iff (a b : FactStatus) :
    art48TransferProhibition.expected a b = .negated ↔
      a = .negated ∧ b = .negated := by
  cases a <;> cases b <;> decide

theorem art48_transfer_undetermined_iff (a b : FactStatus) :
    art48TransferProhibition.expected a b = .undetermined ↔
      ¬ (a = .established ∨ b = .established) ∧ ¬ (a = .negated ∧ b = .negated) := by
  cases a <;> cases b <;> decide

theorem art48_transfer_boundaries :
    art48TransferProhibition.expected .established .negated = .established ∧
      art48TransferProhibition.expected .negated .established = .established ∧
      art48TransferProhibition.expected .negated .negated = .negated ∧
      art48TransferProhibition.expected .established .established = .established := by
  decide

theorem art48_transfer_unknown_boundaries :
    art48TransferProhibition.expected .undetermined .negated = .undetermined ∧
      art48TransferProhibition.expected .negated .undetermined = .undetermined ∧
      art48TransferProhibition.expected .undetermined .established = .established ∧
      art48TransferProhibition.expected .established .undetermined = .established := by
  decide

/-- 第48条第2款：中标人按照合同约定或者经招标人同意，可以将中标项目的部分非主体、非关键性工作分包给他人完成。接受分包的人应当具备相应的资格条件，并不得再次分包。 -/
@[legal_model] def art48UnlawfulSubcontract :
    LegalModel (FactStatus → FactStatus → FactStatus → FactStatus → FactStatus) :=
  ⟨{ source := .inEdition ⟨"cn_03_015", "2017-12-28"⟩ 48 "2"
        "中标人按照合同约定或者经招标人同意，可以将中标项目的部分非主体、非关键性工作分包给他人完成。接受分包的人应当具备相应的资格条件，并不得再次分包。"
     methods := [.literal]
     conclusion := "中标人将中标项目的部分工作分包给他人（`subcontractedWork` 确认）的，分包未按照合同约定且未经招标人同意或者分包的是主体、关键性工作（`lawfulSubcontractCondition` 明确否定）、接受分包的人不具备相应资格条件（`subcontractorQualified` 明确否定）或者接受分包的人再次分包（`resubcontracted` 确认）任一项成立的，违反第48条第2款要件成立；分包条件均符合且未再次分包的，不成立；无明确否定而仍有未核实项的，未定；未分包的，不成立。"
     scopeNote := "只核第48条第2款分包非主体、非关键性工作应当按照合同约定或者经招标人同意、接受分包的人应当具备相应资格条件并不得再次分包的要件。第48条第3款中标人应当就分包项目向招标人负责、接受分包的人承担连带责任不在本模型范围。分包是否按照合同约定或者经招标人同意、是否主体或者关键性工作、分包人资格条件作为外部事实提供。"
     externalFacts := [
       "中标人是否将中标项目的部分工作分包给他人（`subcontractedWork`）",
       "分包是否按照合同约定或者经招标人同意且属于非主体、非关键性工作（`lawfulSubcontractCondition`）",
       "接受分包的人是否具备相应的资格条件（`subcontractorQualified`）",
       "接受分包的人是否再次分包（`resubcontracted`）"
     ] },
   fun subcontractedWork lawfulSubcontractCondition subcontractorQualified resubcontracted =>
     subcontractedWork.and (lawfulSubcontractCondition.not.or (subcontractorQualified.not.or resubcontracted))⟩

theorem art48_subcontract_iff (a b c d : FactStatus) :
    art48UnlawfulSubcontract.expected a b c d = .established ↔
      a = .established ∧ (b = .negated ∨ c = .negated ∨ d = .established) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art48_subcontract_negated_iff (a b c d : FactStatus) :
    art48UnlawfulSubcontract.expected a b c d = .negated ↔
      a = .negated ∨ (b = .established ∧ c = .established ∧ d = .negated) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art48_subcontract_undetermined_iff (a b c d : FactStatus) :
    art48UnlawfulSubcontract.expected a b c d = .undetermined ↔
      ¬ (a = .established ∧ (b = .negated ∨ c = .negated ∨ d = .established)) ∧
        ¬ (a = .negated ∨ (b = .established ∧ c = .established ∧ d = .negated)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem art48_subcontract_boundaries :
    art48UnlawfulSubcontract.expected .established .negated .established .negated = .established ∧
      art48UnlawfulSubcontract.expected .established .established .negated .negated = .established ∧
      art48UnlawfulSubcontract.expected .established .established .established .established = .established ∧
      art48UnlawfulSubcontract.expected .established .established .established .negated = .negated := by
  decide

theorem art48_subcontract_unknown_boundaries :
    art48UnlawfulSubcontract.expected .undetermined .negated .established .negated = .undetermined ∧
      art48UnlawfulSubcontract.expected .established .undetermined .established .negated = .undetermined ∧
      art48UnlawfulSubcontract.expected .established .negated .undetermined .negated = .established ∧
      art48UnlawfulSubcontract.expected .negated .negated .negated .established = .negated := by
  decide

end CnLaw.Semantics.Economic.MarketDuties.BidDeadlinesAndProcedures
