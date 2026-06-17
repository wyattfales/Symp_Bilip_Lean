/-
  SympBilip.BiLipschitz
  =====================
  Lemmas about bi-Lipschitz and C⁰-limit embeddings.
  Corresponds to §2 (Preliminaries) of the paper.

  Key results formalized here:
    • Lemma 2.1 : Local ⟹ global bi-Lipschitz on compact subsets
    • Lemma 2.2 : Inverses of C embeddings are C embeddings
    • Lemma 2.3 : C⁰-convergence of inverses
    • Lemma 2.4 : C̃ embeddings form a pseudogroup
-/



import SympBilip.Defs
import Mathlib.Topology.UniformSpace.UniformConvergence
import Mathlib.Topology.MetricSpace.Basic

open Set Filter Topology

variable {n : ℕ}
variable {U V : Set (EuclideanSpace ℝ (Fin n))}

-- ---------------------------------------------------------------------------
-- Lemma 2.1  Local bi-Lipschitz ⟹ bi-Lipschitz on compact subsets
-- ---------------------------------------------------------------------------

/-- **Lemma 2.1** (paper).
    If `f : U → ℝⁿ` is locally bi-Lipschitz and `V ⋐ U` (compactly contained),
    then `f` is bi-Lipschitz on `V`.

    Proof idea: Cover `cl(V)` by finitely many bi-Lipschitz patches;
    use compactness to extract a uniform constant. -/
theorem locally_biLip_of_compactlyContained
    (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (hU : IsOpen U) (hV : IsOpen V) (hVU : closure V ⊆ U)
    (hloc : ∀ x ∈ U, ∃ W ∈ 𝓝 x, ∃ K : ℝ, IsBiLipschitz K (f ·)) :
    ∃ K : ℝ, ∀ x y ∈ V, ‖x - y‖ / K ≤ ‖f x - f y‖ ∧ ‖f x - f y‖ ≤ K * ‖x - y‖ := by
  sorry

-- ---------------------------------------------------------------------------
-- Lemma 2.2  Inverses of C embeddings
-- ---------------------------------------------------------------------------

/-- **Lemma 2.2** (paper).
    If `f` is an open C̃ embedding, then `f⁻¹` is also a C̃ embedding.

    For bi-Lipschitz maps this is immediate from the definition.
    For quasi-conformal maps it uses that qc maps are locally quasi-symmetric. -/
theorem c0LimitBiLip_inverse
    (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (hf : IsLocallyC0LimitOfBiLip U f) (hOpen : IsOpen U) :
    IsLocallyC0LimitOfBiLip (f '' U) (Function.invFunOn f U) := by
  sorry

-- ---------------------------------------------------------------------------
-- Lemma 2.3  C⁰-convergence of inverses
-- ---------------------------------------------------------------------------

/-- **Lemma 2.3** (paper), Part 1.
    If `fᵢ → f` uniformly on `U` and `V ⋐ f(U)`,
    then `V ⊆ fᵢ(U)` for `i` sufficiently large. -/
theorem eventually_subset_of_uniform_conv
    (f : ℕ → EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (f₀ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (hf : TendstoUniformlyOn f f₀ atTop U)
    (V : Set (EuclideanSpace ℝ (Fin n))) (hV : closure V ⊆ interior (f₀ '' U)) :
    ∀ᶠ i in atTop, V ⊆ f i '' U := by
  sorry

/-- **Lemma 2.3** (paper), Part 2.
    Under the same hypotheses, `fᵢ⁻¹ → f₀⁻¹` uniformly on `V`. -/
theorem uniform_conv_inverses
    (f : ℕ → EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (f₀ : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (hf : TendstoUniformlyOn f f₀ atTop U)
    (hInj : ∀ i, Function.Injective (f i)) (hInj₀ : Function.Injective f₀)
    (V : Set (EuclideanSpace ℝ (Fin n))) (hV : closure V ⊆ interior (f₀ '' U)) :
    TendstoUniformlyOn
      (fun i => Function.invFunOn (f i) U)
      (Function.invFunOn f₀ U)
      atTop V := by
  sorry

-- ---------------------------------------------------------------------------
-- Lemma 2.4  C̃ embeddings form a pseudogroup
-- ---------------------------------------------------------------------------

/-- **Lemma 2.4** (paper).
    If `f` is a C̃ embedding (locally C⁰-limit of bi-Lipschitz maps),
    then so is its inverse. -/
theorem c0LimitBiLip_inv_pseudogroup
    (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (hf : IsLocallyC0LimitOfBiLip U f) :
    IsLocallyC0LimitOfBiLip (f '' U) (Function.invFunOn f U) := by
  -- Follows from Lemma 2.3 applied locally
  sorry
