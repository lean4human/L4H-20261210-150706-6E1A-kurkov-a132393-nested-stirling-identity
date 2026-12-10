import Mathlib

open Finset BigOperators

/-- Weakly decreasing summation indices between zero and n. -/
def KurkovA132393Chain (n m : ℕ) := {j : Fin m → Fin (n + 1) // Antitone j}

noncomputable instance (n m : ℕ) : Fintype (KurkovA132393Chain n m) := by
  classical
  unfold KurkovA132393Chain
  infer_instance

/-- The original rational summand, with source positions t = i+1. -/
def kurkovA132393SourceTerm {n m : ℕ} (j : KurkovA132393Chain n m) : ℚ :=
  (-1 : ℚ) ^ (n * m + ∑ i, (j.val i).val) *
    (∏ q : Fin m, ∏ p ∈ Ioi q,
      (((j.val q).val : ℚ) - (j.val p).val + p.val - q.val) ^ 2) *
    ∏ t : Fin m,
      ((n + t.val).descFactorial (j.val t).val : ℚ) /
        (((n - (j.val t).val + (t.val + 1) : ℕ) : ℚ) ^ (m + 1) *
          ((j.val t).val + m - (t.val + 1)).factorial)

/-- The literal Kurkov right-hand side (no determinant hypothesis). -/
noncomputable def kurkovA132393SourceRHS (n m : ℕ) : ℚ :=
  ((n + m).factorial : ℚ) *
    (∏ i : Fin m, ((n + (i.val + 1) : ℕ) : ℚ) ^ (i.val + 1)) *
    ∑ j : KurkovA132393Chain n m, kurkovA132393SourceTerm j

/-- Kurkov's conjecture for all natural n and positive m, in the rationals. -/
def wishpool_target_prop : Prop :=
  ∀ (n m : ℕ), 1 ≤ m →
    (Nat.stirlingFirst (n + m + 1) (m + 1) : ℚ) = kurkovA132393SourceRHS n m
