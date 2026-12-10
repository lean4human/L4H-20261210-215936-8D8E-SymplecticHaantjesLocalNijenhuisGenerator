import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    let Coordinates := (Fin n → ℝ) × (Fin n → ℝ)
    let Endomorphism := ContinuousLinearMap (RingHom.id ℝ) Coordinates Coordinates
    let OperatorField := Coordinates → Endomorphism
    let symplecticForm (v w : Coordinates) : ℝ :=
      Finset.sum Finset.univ (fun i : Fin n => v.1 i * w.2 i - v.2 i * w.1 i)
    let compatible (U : Set Coordinates) (A : OperatorField) : Prop :=
      ∀ x ∈ U, ∀ v w : Coordinates,
        symplecticForm v (A x w) = symplecticForm (A x v) w
    let nijenhuisTorsion (A : OperatorField) (x v w : Coordinates) : Coordinates :=
      let D := fderiv ℝ A x
      D (A x v) w - D (A x w) v - A x (D v w) + A x (D w v)
    let haantjesTorsion (A : OperatorField) (x v w : Coordinates) : Coordinates :=
      let N := nijenhuisTorsion A x
      A x (A x (N v w)) + N (A x v) (A x w) - A x (N (A x v) w) - A x (N v (A x w))
    let independentPowers (K : OperatorField) (x : Coordinates) : Prop :=
      LinearIndependent ℝ (fun i : Fin n => (K x) ^ (i : ℕ))
    let hasLocalGenerator (U : Set Coordinates) (K : OperatorField) (x : Coordinates) : Prop :=
      ∃ V : Set Coordinates, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
        ∃ L : OperatorField,
          (∀ m : ℕ, ContDiffOn ℝ m L V) ∧ compatible V L ∧
          (∀ y ∈ V, ∀ v w : Coordinates, nijenhuisTorsion L y v w = 0) ∧
          ∃ (d : ℕ) (a : Fin (d + 1) → Coordinates → ℝ),
            (∀ (i : Fin (d + 1)) (m : ℕ), ContDiffOn ℝ m (a i) V) ∧
            (∀ y ∈ V, K y = Finset.sum Finset.univ (fun i : Fin (d + 1) =>
              a i y • (L y) ^ (i : ℕ)))
    ∀ (U : Set Coordinates) (K : OperatorField),
      IsOpen U →
      (∀ m : ℕ, ContDiffOn ℝ m K U) →
      compatible U K →
      (∀ x ∈ U, ∀ v w : Coordinates, haantjesTorsion K x v w = 0) →
      U ⊆ closure {x | x ∈ U ∧ independentPowers K x} →
      U ⊆ closure {x | x ∈ U ∧ hasLocalGenerator U K x}
