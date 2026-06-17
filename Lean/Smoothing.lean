/-
  SympBilip.Smoothing
  ====================
  The smoothing theorem: locally C̃ implies globally C̃ on compact subsets.
  This is the heart of the paper (§4, especially Theorem 4.3).

  Proof outline (paper §4):
    1. Proposition 4.2  : Local smoothing via Sullivan's local contractibility
    2. Theorem 4.3      : Local C̃ ⟹ globally C̃ on V ⋐ U  (induction on cover)
    3. Proposition 3.1  : C̃ embeddings can be C̃-smoothed (follows from 4.2 + 4.3)

  The key new idea is the notion of universal C̃ isotopy (Def 4.1),
  which allows the induction to go through in the problematic dimension 4.
-/

import SympBilip.TopologicalSymplectic
import Mathlib.Topology.MetricSpace.Basic

open Set Filter Topology

variable {n : ℕ}

-- ---------------------------------------------------------------------------
-- Sullivan's Local Contractibility  (Theorem 3.4 of the paper)
-- ---------------------------------------------------------------------------

/-- **Theorem 3.4** (Sullivan's local contractibility).
    For open sets `A' ⋐ A` and `B' ⋐ B` in `U ⊆ ℝⁿ`, there exists `δ > 0`
    such that any embedding `f : U → ℝⁿ` that is C̃ on `B` and `δ`-close to
    the identity on `A` can be isotoped (by an `ε`-isotopy supported in `A`)
    to the identity on `A'`, while preserving the C̃ property on `B'`.

    This is the main tool imported from Sullivan [Sul79]. -/
theorem sullivan_local_contractibility
    (U A A' B B' : Set (EuclideanSpace ℝ (Fin n)))
    (hAA' : closure A' ⊆ interior A) (hBB' : closure B' ⊆ interior B)
    (hA : A ⊆ U) (hB : B ⊆ U) (ε : ℝ) (hε : 0 < ε) :
    ∃ δ > 0, ∀ f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n),
      (∀ x ∈ A, ‖f x - x‖ < δ) →
      IsLocallyC0LimitOfBiLip B f →
      ∃ F : EuclideanSpace ℝ (Fin n) → Set.Icc (0:ℝ) 1 → EuclideanSpace ℝ (Fin n),
        (∀ x, F x ⟨0, by norm_num, by norm_num⟩ = f x) ∧
        (∀ x ∈ A', F x ⟨1, by norm_num, by norm_num⟩ = x) ∧
        (∀ t, IsLocallyC0LimitOfBiLip B' (F · t)) ∧
        IsUniversalBiLipIsotopy U F := by
  sorry

-- ---------------------------------------------------------------------------
-- Proposition 4.2  Local smoothing step
-- ---------------------------------------------------------------------------

/-- **Proposition 4.2** (paper).
    If `f|_B` is C̃ and `f|_A` is *globally* C̃, then for any `ε > 0` there
    is an `ε`-isotopy `F` supported in `A` such that:
      (1) `F(−,0) = f`
      (2) `F(−,1)` is C̃ on `A' ∪ B'`
      (3) `F` is a universal C̃ isotopy

    This is the single smoothing step; Theorem 4.3 iterates it. -/
theorem local_smoothing_step
    (U A A' B B' : Set (EuclideanSpace ℝ (Fin n)))
    (hAA' : closure A' ⊆ interior A) (hBB' : closure B' ⊆ interior B)
    (hAU : closure A ⊆ U)
    (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (hfB : IsLocallyC0LimitOfBiLip B f)
    (hfA : IsGloballyC0LimitOfBiLip A f)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ F : EuclideanSpace ℝ (Fin n) → Set.Icc (0:ℝ) 1 → EuclideanSpace ℝ (Fin n),
      (∀ x, F x ⟨0, by norm_num, by norm_num⟩ = f x) ∧
      IsLocallyC0LimitOfBiLip (A' ∪ B') (F · ⟨1, by norm_num, by norm_num⟩) ∧
      IsUniversalBiLipIsotopy U F := by
  sorry

-- ---------------------------------------------------------------------------
-- Theorem 4.3  Local C̃ implies globally C̃ on compact subsets
-- ---------------------------------------------------------------------------

/-- **Theorem 4.3** (paper) — the central technical theorem.
    If `f : U → ℝⁿ` is locally C̃ (a C⁰-limit of bi-Lipschitz maps
    on each patch of an open cover), and `V ⋐ U`, then `f` is
    **globally** C̃ on `V` (approximable by a single uniform sequence). -/
theorem locally_implies_globally_on_compact
    (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (hf : IsLocallyC0LimitOfBiLip U f)
    (V : Set (EuclideanSpace ℝ (Fin n)))
    (hVU : closure V ⊆ interior U) :
    IsGloballyC0LimitOfBiLip V f := by
  -- Proof strategy (paper §4.3):
  --   • Extract a finite subcover {U₁,...,Uₚ} of V from the local cover
  --   • Induction on q = 1,...,p applying Proposition 4.2 at each step
  --   • At each step use universal C̃ isotopy to maintain global C̃ on earlier patches
  --   • Concatenate isotopies via Lemma 4.9; take ε → 0
  sorry

-- ---------------------------------------------------------------------------
-- Proposition 3.1  The smoothing proposition
-- (Deduced from Theorem 4.3 + Proposition 4.2)
-- ---------------------------------------------------------------------------

/-- **Proposition 3.1** (paper).
    If `f : U → ℝⁿ` is a C̃ embedding and `f|_B` is already C̃ (bi-Lipschitz),
    then for any `ε > 0` there is an `ε`-isotopy `F` supported in `A` such that:
      (1) `F(−,0) = f`
      (2) `F(−,1)` is C̃ on `A' ∪ B'`
      (3) `F(−,t)` is C̃ for all `t`

    This proposition drives both Theorem 3.2 (existence) and Theorem 3.3
    (uniqueness / canonicity). -/
theorem smoothing_proposition
    (U A A' B B' : Set (EuclideanSpace ℝ (Fin n)))
    (hAA' : closure A' ⊆ interior A) (hBB' : closure B' ⊆ interior B)
    (hAU : closure A ⊆ U)
    (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n))
    (hfU : IsLocallyC0LimitOfBiLip U f)
    (hfB : IsLocallyC0LimitOfBiLip B f)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ F : EuclideanSpace ℝ (Fin n) → Set.Icc (0:ℝ) 1 → EuclideanSpace ℝ (Fin n),
      (∀ x, F x ⟨0, by norm_num, by norm_num⟩ = f x) ∧
      IsLocallyC0LimitOfBiLip (A' ∪ B') (F · ⟨1, by norm_num, by norm_num⟩) ∧
      (∀ t, IsLocallyC0LimitOfBiLip U (F · t)) := by
  -- Step 1: By Theorem 4.3, since f is locally C̃ on U and A ⋐ U,
  --         f is globally C̃ on A.
  have hfA : IsGloballyC0LimitOfBiLip A f :=
    locally_implies_globally_on_compact f hfU A hAU
  -- Step 2: Apply Proposition 4.2 to get the desired isotopy.
  obtain ⟨F, hF0, hF1, hFuniv⟩ :=
    local_smoothing_step U A A' B B' hAA' hBB' hAU f hfB hfA ε hε
  exact ⟨F, hF0, hF1, fun t => sorry⟩
