import Std

set_option warningAsError true

def nextAttempt (attempt cap : Nat) : Nat :=
  min (attempt + 1) cap

theorem nextAttempt_within_cap (attempt cap : Nat) : nextAttempt attempt cap ≤ cap := by
  exact Nat.min_le_right (attempt + 1) cap

theorem nextAttempt_increments_below_cap (attempt cap : Nat) (h : attempt < cap) :
    nextAttempt attempt cap = attempt + 1 := by
  exact Nat.min_eq_left (Nat.succ_le_of_lt h)

theorem nextAttempt_stays_at_cap (cap : Nat) : nextAttempt cap cap = cap := by
  exact Nat.min_eq_right (Nat.le_succ cap)
