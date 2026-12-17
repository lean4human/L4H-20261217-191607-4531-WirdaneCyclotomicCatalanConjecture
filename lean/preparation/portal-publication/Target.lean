import Mathlib.Data.Fintype.Perm
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Tactic.NormNum

open scoped BigOperators

/-- A 312 occurrence has an increasing pair of values after its largest value. -/
def wirdaneAvoids312 {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  ∀ i j k : Fin n, i < j → j < k → ¬ (π j < π k ∧ π k < π i)

instance {n : ℕ} (π : Equiv.Perm (Fin n)) : Decidable (wirdaneAvoids312 π) := by
  unfold wirdaneAvoids312
  infer_instance

private def wirdaneInversionPairs {n : ℕ} (π : Equiv.Perm (Fin n)) : Finset (Fin n × Fin n) :=
  Finset.univ.filter fun ij => ij.1 < ij.2 ∧ π ij.2 < π ij.1

/-- The larger value is given its one-based label. Residue zero represents index μ. -/
private def wirdaneInversionResidue {n : ℕ} (π : Equiv.Perm (Fin n)) (μ : ℕ)
    (ij : Fin n × Fin n) : ℕ :=
  ((π ij.1).val + 1) % μ

private noncomputable def wirdaneSpecializedWeight {n : ℕ} (π : Equiv.Perm (Fin n))
    (μ : ℕ) (ω : ℂ) : ℂ :=
  ∏ r ∈ Finset.range μ, ω ^ ((wirdaneInversionPairs π).filter
    fun ij => wirdaneInversionResidue π μ ij = r).card

/-- In the diagonal, Definition 3.1 includes all 312-avoiding permutations. -/
noncomputable def wirdaneCyclotomicDiagonal (n μ : ℕ) (ω : ℂ) : ℂ :=
  ∑ π ∈ Finset.univ.filter (wirdaneAvoids312 (n := n)), wirdaneSpecializedWeight π μ ω

noncomputable def wirdaneCyclotomicRoot (μ : ℕ) : ℂ :=
  Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (μ : ℂ))

/-- Conjecture 6.6 of arXiv:2605.14682v1. -/
def wishpool_target_prop : Prop :=
  ∀ n μ : ℕ, μ ∣ n + 1 →
    wirdaneCyclotomicDiagonal n μ (wirdaneCyclotomicRoot μ) =
      (μ : ℂ)⁻¹ * ((n + 1).choose ((n + 1) / μ) : ℂ)

