import Mathlib

open scoped BigOperators Topology

/-- The zero set of a continuous real-valued function. -/
def EstajiProblem61.zeroSet {X : Type*} [TopologicalSpace X] (f : C(X, ℝ)) : Set X :=
  {x | f x = 0}

/-- Membership in a z-ideal is preserved on enlarging the zero set. -/
def EstajiProblem61.IsZIdeal {X : Type*} [TopologicalSpace X] (Q : Ideal C(X, ℝ)) : Prop :=
  ∀ ⦃g f : C(X, ℝ)⦄, g ∈ Q → EstajiProblem61.zeroSet g ⊆ EstajiProblem61.zeroSet f → f ∈ Q

/-- A proper ideal is n-absorbing if one factor can be omitted from each
product of n + 1 factors in the ideal while preserving membership. -/
def EstajiProblem61.IsNAbsorbing {R : Type*} [CommRing R] (I : Ideal R) (n : ℕ) : Prop :=
  I ≠ ⊤ ∧
    ∀ a : Fin (n + 1) → R, (∏ i, a i) ∈ I →
      ∃ j : Fin (n + 1), (∏ i : Fin n, a (j.succAbove i)) ∈ I

/-- The universal representation in Estaji's Problem 6.1, for every positive order. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    ∀ (X : Type) [TopologicalSpace X] [T2Space X] [CompletelyRegularSpace X]
        (I : Ideal C(X, ℝ)),
      EstajiProblem61.IsNAbsorbing I n → ¬ EstajiProblem61.IsZIdeal I →
        ∃ (k : ℕ) (Q : Ideal C(X, ℝ)),
          EstajiProblem61.IsNAbsorbing Q n ∧ EstajiProblem61.IsZIdeal Q ∧
            ∃ f : Fin k → C(X, ℝ), I = Q ⊓ ⨅ i, Ideal.span ({f i} : Set C(X, ℝ))
