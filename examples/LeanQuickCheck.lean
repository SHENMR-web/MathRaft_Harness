import Mathlib

-- A small installation check; not a research result.
theorem add_comm_demo (a b : Nat) : a + b = b + a := by
  exact Nat.add_comm a b
