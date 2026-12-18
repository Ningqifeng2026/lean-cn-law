import CnLaw.Semantics.Social.UnemploymentInsurance.ContributionRetention

/-!
# 再次失业时核对连续两次待遇记录

《社会保险法》（2018 年修正）第46条、《失业保险条例》（1999 年）第17条、
《失业保险金申领发放办法》（2024 年修订）第15条第（二）项。
沿用 BenefitDuration 和 ContributionRetention 的判断。限已核实前次领金、
重新就业后再次失业且非自愿中断、已登记并有求职要求的普通待遇记录。
金额、支付日期、延长待遇及地方核定依据均不在此核验。数值单位均为月。
-/

namespace CnLaw.Semantics.UnemploymentRepeatClaim

open UnemploymentBenefitDuration UnemploymentContributions

/-- 前次已领金。用重新就业后的缴费独立核验新增期限，再从前次核定和已领
记录求余额。即使合计会封顶，也不能放行超出本轮档位的新增月数。 -/
theorem combined_record_iff (awarded paid credit added total : Nat) (hc : 12 ≤ credit) :
    assess ⟨months .received credit, balanceOnReemployment awarded paid,
      some added, some true, some true, some true, none, none⟩ = .combined added total ↔
      paid ≤ awarded ∧ awarded ≤ 24 ∧ 0 < added ∧ added ≤ nationalCeiling credit ∧
        total = min 24 (awarded - paid + added) := by
  by_cases valid : paid ≤ awarded ∧ awarded ≤ 24
  · have hb : awarded - paid ≤ 24 := by omega
    simp only [months, balanceOnReemployment, ite_eq_left valid]
    change assess (verifiedCase credit (awarded - paid) (some added) none none) = _ ↔ _
    rw [new_award_exact _ _ _ _ hc hb]
    split <;> simp_all [combinedMonths, eq_comm] <;> omega
  · simp [assess, months, balanceOnReemployment, valid] <;> omega

/-- 对同一有效余额，误加前次已用缴费后才通过核验，恰好发生在
新增核定超过真实档位上限、却未超过误算档位上限时。覆盖两个跳档点。 -/
theorem reused_credit_iff (credit reused balance added : Nat)
    (hc : 12 ≤ credit) (hb : balance ≤ 24) :
    (assess (verifiedCase credit balance (some added) none none) = .needsReview ∧
     assess (verifiedCase (credit + reused) balance (some added) none none) =
       .combined added (combinedMonths balance added)) ↔
      nationalCeiling credit < added ∧ added ≤ nationalCeiling (credit + reused) := by
  rw [new_award_exact _ _ _ _ hc hb, new_award_exact _ _ _ _ (by omega) hb]
  split <;> split <;> simp_all <;> omega

/-- 上轮经合并核定的总月数是本轮对账基数。扣除其后已领月数后，
恰好能对上的余额唯一。超领记录不能按自然数截断成零余额。 -/
theorem next_balance_iff (old added paid remaining : Nat) :
    balanceOnReemployment (combinedMonths old added) paid = some remaining ↔
      paid + remaining = min 24 (old + added) := by
  rw [balanceOnReemployment_some_iff]
  unfold combinedMonths
  omega

theorem overpayment_invalid_iff (old added paid : Nat) :
    balanceOnReemployment (combinedMonths old added) paid = none ↔
      24 < paid ∨ old + added < paid := by
  rw [balanceOnReemployment_invalid_iff]
  unfold combinedMonths
  omega

/-- 上轮合并后又在领金期间就业，不满一年再次失业。工作月数与
本轮缴费月数分别核实。没有新增核定时，续领数须与上轮封顶后的记录相符。 -/
theorem short_resume_iff (old added paid credit worked remaining : Nat)
    (hc : credit < 12) (hw : worked < 12) :
    assess ⟨months .received credit, balanceOnReemployment (combinedMonths old added) paid,
      none, some true, some true, some true, some worked, some true⟩ =
        .resumePrior remaining ↔
      0 < remaining ∧ paid + remaining = min 24 (old + added) := by
  cases h : balanceOnReemployment (combinedMonths old added) paid with
  | none =>
    have invalid := (overpayment_invalid_iff ..).mp h
    simp [months, assess] <;> omega
  | some b =>
    have sum := (next_balance_iff ..).mp h
    have hb : b ≤ 24 := by omega
    change assess (verifiedCase credit b none (some worked) (some true)) = _ ↔ _
    rw [short_reemployment_exact _ _ _ hc hb rfl worked hw]
    split <;> simp <;> omega

/-- 若误把上轮封顶截去的月数带回，即便两份余额各自不超过24个月，
下一轮合计仍可能相同。仅凭合计能识别差错，恰在正确合计尚未封顶时。
这里比较的是算术结果，额外月数不是另一种法定待遇。 -/
theorem excess_visible_iff (balance excess nextAward : Nat) (he : 0 < excess) :
    combinedMonths balance nextAward < combinedMonths (balance + excess) nextAward ↔
      balance + nextAward < 24 := by
  unfold combinedMonths
  omega

/-- 用上一轮的原始合计减已领数，与使用核定余额相比，本轮多算多少？
差额恰是上一轮超出上限的部分与本轮剩余空间中的较小值。 -/
theorem carried_excess_exact (old added paid remaining nextAward : Nat)
    (record : balanceOnReemployment (combinedMonths old added) paid = some remaining) :
    combinedMonths (old + added - paid) nextAward =
      combinedMonths remaining nextAward +
        min (old + added - 24) (24 - (remaining + nextAward)) := by
  have sum := (next_balance_iff ..).mp record
  unfold combinedMonths
  omega

-- 前次已用的12个月若误加到59个月，13个月的新增核定会被错误放行。
-- 同时检查缴费满十年的另一处跳档。
example :
    assess (verifiedCase 59 14 (some 13) none none) = .needsReview ∧
    assess (verifiedCase (59 + 12) 14 (some 13) none none) = .combined 13 24 ∧
    assess (verifiedCase 60 14 (some 13) none none) = .combined 13 24 ∧
    assess (verifiedCase 119 2 (some 19) none none) = .needsReview ∧
    assess (verifiedCase 120 2 (some 19) none none) = .combined 19 21 := by decide

-- 上轮14加12封顶，领5后再就业。错记21个月在新增4个月时可见，新增5个月时被掩盖。
example :
    balanceOnReemployment (combinedMonths 14 12) 5 = some 19 ∧
    assess (verifiedCase 11 19 none (some 11) (some true)) = .resumePrior 19 ∧
    assess (verifiedCase 11 19 none (some 12) (some true)) = .needsReview ∧
    combinedMonths 19 4 < combinedMonths 21 4 ∧
    combinedMonths 19 5 = combinedMonths 21 5 ∧
    balanceOnReemployment (combinedMonths 14 12) 24 = some 0 ∧
    balanceOnReemployment (combinedMonths 14 12) 25 = none := by decide

end CnLaw.Semantics.UnemploymentRepeatClaim
