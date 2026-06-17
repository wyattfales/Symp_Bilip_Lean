/-
  SympBilip.TopologicalSymplectic
  =================================
  Definitions and basic properties connecting topological symplectic
  structures to bi-Lipschitz structures.
  Corresponds to §1 (Introduction) and §2 of the paper.

  The key conceptual link:
    symplectic homeomorphism ⟹ C̃ embedding ⟹ (after Thm 1.1) bi-Lipschitz
-/

import SympBilip.Defs
import SympBilip.BiLipschitz

open Set

variable {n : ℕ}

-- ---------------------------------------------------------------------------
-- The key inclusion:
--   TopSymplecticAtlas ⟹ TopBiLipAtlas
-- ---------------------------------------------------------------------------

/-- Every topological symplectic atlas gives rise to a topological
    bi-Lipschitz atlas. This is the conceptual first step:
    symplectic homeomorphisms are C̃ embeddings. -/
def TopSymplecticAtlas.toTopBiLipAtlas {M : Type*} [TopologicalSpace M]
    (A : TopSymplecticAtlas n M) : TopBiLipAtlas (2 * n) M :=
  A.toTopBiLipAtlas

-- ---------------------------------------------------------------------------
-- Universal C-isotopies  (Definition 4.1 of the paper)
-- ---------------------------------------------------------------------------

/-- A compactly supported isotopy `F : U × [0,1] → ℝⁿ` is a
    **universal C̃ isotopy** if for all `t`, the map
    `F(−,t) ∘ F(−,0)⁻¹` is a globally C̃ homeomorphism.

    This is Definition 4.1 of the paper, and is the key technical
    device for propagating C̃ properties through the smoothing argument. -/
structure IsUniversalBiLipIsotopy
    (U : Set (EuclideanSpace ℝ (Fin n)))
    (F : EuclideanSpace ℝ (Fin n) → Set.Icc (0:ℝ) 1 → EuclideanSpace ℝ (Fin n)) :
    Prop where
  /-- At each time `t`, the time-`t` map is a homeomorphism -/
  homeo : ∀ t, Function.Bijective (F · t)
  /-- The transition map `F(−,t) ∘ F(−,0)⁻¹` is globally C̃ -/
  globalC : ∀ t,
    IsC0LimitOfBiLip (F '' U (⟨0, by norm_num, by norm_num⟩))
      (fun x => F (Function.invFunOn (F · ⟨0, by norm_num, by norm_num⟩) U x) t)

-- ---------------------------------------------------------------------------
-- Globally C̃ embeddings  (Definition 2.6 of the paper)
-- ---------------------------------------------------------------------------

/-- `f : U → ℝⁿ` is **globally C̃** if it is the C⁰-limit of a *single*
    sequence of C̃ (bi-Lipschitz) embeddings of all of `U`.

    Compare with `IsLocallyC0LimitOfBiLip` which only requires local
    approximations patch-by-patch. Theorem 4.3 shows these coincide
    on compact subsets. -/
def IsGloballyC0LimitOfBiLip
    (U : Set (EuclideanSpace ℝ (Fin n)))
    (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)) : Prop :=
  ∃ g : ℕ → EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n),
    (∀ i, ∃ K : ℝ, IsBiLipschitz K (g i)) ∧
    TendstoUniformlyOn g f atTop U

/-- Every globally C̃ embedding on `U` is locally C̃. -/
theorem globalC0_implies_local
    {f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)}
    (hf : IsGloballyC0LimitOfBiLip U f) :
    IsLocallyC0LimitOfBiLip U f := by
  intro x hx
  obtain ⟨g, hg_biLip, hg_conv⟩ := hf
  exact ⟨U, mem_nhds_iff.mpr ⟨_, Subset.rfl, sorry, hx⟩,
         g, hg_biLip, hg_conv⟩
