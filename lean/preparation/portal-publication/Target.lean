import Mathlib

open Matrix
open scoped ComplexOrder MatrixOrder

/-- Lin's trace reflection from Example 3.6. -/
def LinPsiExample36.psi {n : ℕ} (T : Matrix (Fin n) (Fin n) ℂ) :
    Matrix (Fin n) (Fin n) ℂ :=
  (2 * T.trace) • 1 - T

/-- The singular values in nonincreasing order, counted with multiplicity. -/
noncomputable def LinPsiExample36.singularValue {n : ℕ}
    (T : Matrix (Fin n) (Fin n) ℂ) (j : Fin (Fintype.card (Fin n))) : ℝ :=
  let values : Multiset ℝ := (Finset.univ : Finset (Fin n)).val.map fun i =>
    Real.sqrt ((isHermitian_mul_conjTranspose_self T.conjTranspose).eigenvalues i)
  let sorted := values.sort (· ≥ ·)
  sorted.get ⟨j.val, by
    rw [Multiset.length_sort]
    simpa [values] using j.isLt⟩

/-- The geometric mean on the transformed diagonal pairs in Example 3.6.
The formula uses the inverse of the first input as its base and gives zero if either input is zero. -/
noncomputable def LinPsiExample36.geometricMean {n : ℕ}
    (P Q : Matrix (Fin n) (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  let inverse := P⁻¹
  cfc (fun x : ℝ => x ^ (-(1 / 2 : ℝ))) inverse *
    cfc (fun x : ℝ => x ^ (1 / 2 : ℝ))
      (cfc (fun x : ℝ => x ^ (1 / 2 : ℝ)) inverse * Q *
        cfc (fun x : ℝ => x ^ (1 / 2 : ℝ)) inverse) *
    cfc (fun x : ℝ => x ^ (-(1 / 2 : ℝ))) inverse

/-- Both spectral inequalities in Lin's Example 3.6, using zero-based indices.
The Hermitian proofs are witnesses for the two eigenvalue expressions. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (A X B : Matrix (Fin n) (Fin n) ℂ),
    (fromBlocks A X Xᴴ B).PosSemidef →
    ∀ j : Fin n,
      let P := LinPsiExample36.psi A
      let Q := LinPsiExample36.psi B
      let index : Fin (Fintype.card (Fin n)) := ⟨j.val, by simpa using j.isLt⟩
      ∀ (hSum : (P + Q).IsHermitian)
        (hMean : (LinPsiExample36.geometricMean P Q).IsHermitian),
        (2 * LinPsiExample36.singularValue (LinPsiExample36.psi X) index ≤
          hSum.eigenvalues₀ index) ∧
        (LinPsiExample36.singularValue (LinPsiExample36.psi X) index ≤
          hMean.eigenvalues₀ index)
