import Mathlib

open scoped BigOperators

def HypercubeInequalityTarget.augmentedCube (d : ℕ) :
    Matrix (Fin d ⊕ Unit) (Fin d → Bool) ℤ
  | Sum.inl i, v => v i |>.toNat
  | Sum.inr _, _ => 1

noncomputable def HypercubeInequalityTarget.hypercubeWeight
    (d : ℕ) (x : (Fin d → Bool) → ℝ) : ℝ :=
  ∑ S : {s : Finset (Fin d → Bool) // s.card = d + 1},
    (Int.natAbs
      (((HypercubeInequalityTarget.augmentedCube d).submatrix
        id (Subtype.val : S.1 → (Fin d → Bool))).submatrix
        (Fintype.equivOfCardEq (by simpa using S.property.symm)).symm id).det : ℝ) *
      ∏ v : S.1, x v

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 1 ≤ d → ∀ (x : (Fin d → Bool) → ℝ), (∀ v, 0 ≤ x v) →
    HypercubeInequalityTarget.hypercubeWeight d x * (∑ v, x v) ^ (d - 1) ≤
      ∏ i, (∑ v, if v i = false then x v else 0) *
        (∑ v, if v i = true then x v else 0)
