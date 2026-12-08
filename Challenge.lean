/- Original license: Apache 2.0. Note: This file has been modified. -/
/-
EXCERPT, MODIFIED. Excerpts of
https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/ErdosProblems/Erdos55/Core.lean
and
https://github.com/plby/lean-proofs/blob/8822f7ddef30fadbd92e1c6ab4ed897af356af5e/src/latest/ErdosProblems/Erdos55.lean
(Boris Alexeev's lean-proofs repository, Apache 2.0): the definitions used by the statement of
`Erdos55.erdos_55` and that statement, verbatim, with their docstrings. Changes: everything else
is left out; the proof of the theorem is replaced by `sorry`; the `module` header, the import,
this notice and the module docstring below are new.
-/

module

public import Mathlib

/-!
# Erdős Problem 55: the statement

Uniformly in the number of colours `r ≥ 2`, the smallest possible counting function of a
Ramsey `r`-complete set is of order `r (log N)^2` (Conlon, Fox and Pham).
-/

@[expose] public section

open scoped BigOperators

namespace Erdos55

/-- A set of natural numbers all of whose members are positive. -/
def IsPositiveNatSet (A : Set ℕ) : Prop :=
  ∀ ⦃a : ℕ⦄, a ∈ A → 0 < a

/-- The type of sets of positive natural numbers. -/
def PositiveNatSet := {A : Set ℕ // IsPositiveNatSet A}

/-- The set of finite subset sums whose summands all have one color. -/
def monochromaticSums {r : ℕ} (A : Set ℕ) (color : A → Fin r) : Set ℕ :=
  {n | ∃ i : Fin r, ∃ s : Finset A,
    (∀ a ∈ s, color a = i) ∧ (∑ a ∈ s, (a : ℕ)) = n}

/-- Predicate form of membership in `monochromaticSums`. -/
def IsMonochromaticSum {r : ℕ} (A : Set ℕ) (color : A → Fin r) (n : ℕ) : Prop :=
  n ∈ monochromaticSums A color

/-- `A` is Ramsey `r`-complete if every `r`-coloring eventually represents
every integer as a finite distinct subset sum in a single color.

The witness color is intentionally inside the quantifier over represented
integers: different integers may use different colors. -/
def RamseyComplete (r : ℕ) (A : Set ℕ) : Prop :=
  ∀ color : A → Fin r, ∃ N₀ : ℕ, ∀ n : ℕ, N₀ ≤ n →
    IsMonochromaticSum A color n

instance : SetLike PositiveNatSet ℕ where
  coe A := A.1
  coe_injective _ _ h := Subtype.ext h

/-- The number of members of `A` in the positive interval `[1, N]`. -/
noncomputable def countUpTo (A : Set ℕ) (N : ℕ) : ℕ :=
  by
    classical
    exact ((Finset.Icc 1 N).filter (fun a ↦ a ∈ A)).card

/-- The complete sharp-order Conlon--Fox--Pham resolution of Erdős Problem
55, comprising both the uniform construction and the matching obstruction. -/
theorem erdos_55 :
    (∃ C : ℝ, 0 < C ∧ ∀ r : ℕ, 2 ≤ r →
      ∃ A : PositiveNatSet, RamseyComplete r A ∧
        ∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
          (countUpTo A N : ℝ) ≤ C * (r : ℝ) * Real.log (N : ℝ) ^ 2) ∧
      (∃ c : ℝ, 0 < c ∧ ∀ r : ℕ, 2 ≤ r → ∀ A : PositiveNatSet,
      (∃ N₀ : ℕ, ∀ N : ℕ, N₀ ≤ N →
        (countUpTo A N : ℝ) ≤ c * (r : ℝ) * Real.log (N : ℝ) ^ 2) →
      ¬ RamseyComplete r A) := by
  sorry

end Erdos55
