import Mathlib

def wishpool_target_prop : Prop :=
  let qInteger : ℕ → Polynomial ℤ := fun i =>
    (Finset.range i).sum fun t => (Polynomial.X : Polynomial ℤ) ^ t
  let stirling : ℕ → ℕ → Polynomial ℤ := fun m r =>
    if r ≤ m then
      MvPolynomial.eval (fun i : Fin r => qInteger (i.val + 1))
        (MvPolynomial.hsymm (Fin r) (Polynomial ℤ) (m - r))
    else 0
  ∀ n p j : ℕ, 1 ≤ j → j ≤ p → p ≤ n →
    let difference : Polynomial ℤ :=
      stirling p j * stirling n p * stirling (n + 1) (j + 1) -
        stirling (p + 1) (j + 1) * stirling (n + 1) (p + 1) * stirling n j
    ∀ t : ℕ, 1 ≤ t → t < difference.natDegree →
      difference.coeff t ^ 2 ≥ difference.coeff (t - 1) * difference.coeff (t + 1)
