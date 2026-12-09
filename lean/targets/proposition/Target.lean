import Mathlib

/-- The four-index condition in Definition 4.1. -/
def StronglyComplementaryTarget.IsComplementary {α : Type*} (p q : Matrix α α ℕ) : Prop :=
  ∀ i j h k, p i j = 1 → p h k = 1 → q i k = 1 → q h j = 1

/-- Complementarity and disjoint support as in Definition 4.3. -/
def StronglyComplementaryTarget.IsStronglyComplementary {α : Type*}
    (p q : Matrix α α ℕ) : Prop :=
  StronglyComplementaryTarget.IsComplementary p q ∧ ∀ i j, p i j = 1 → q i j = 0

/-- A matrix arising from a permutation of its indices. -/
def StronglyComplementaryTarget.IsPermutationMatrix {α : Type*} [DecidableEq α]
    (p : Matrix α α ℕ) : Prop :=
  ∃ σ : Equiv.Perm α, p = σ.permMatrix ℕ

/-- The supremum of the cardinalities attained by finite pairwise strongly
complementary sets of permutation matrices. -/
noncomputable def StronglyComplementaryTarget.maxStronglyComplementary (n : ℕ) : ℕ :=
  sSup {k | ∃ s : Finset (Matrix (Fin n) (Fin n) ℕ),
    (∀ p ∈ s, StronglyComplementaryTarget.IsPermutationMatrix p) ∧
      (s : Set (Matrix (Fin n) (Fin n) ℕ)).Pairwise
        StronglyComplementaryTarget.IsStronglyComplementary ∧ s.card = k}

/-- The maximum cardinality in §4 of arXiv:1804.10715v2. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → StronglyComplementaryTarget.maxStronglyComplementary n = 2 ^ padicValNat 2 n
