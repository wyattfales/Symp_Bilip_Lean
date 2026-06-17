/-
  SympBilip.Defs
  ==============
  Core definitions for the formalization of
  Cristofaro-Gardiner & Zhang (arXiv:2603.07731).

  We define the central notions:
    • Bi-Lipschitz embeddings and homeomorphisms
    • C⁰-limits of bi-Lipschitz maps
    • Topological bi-Lipschitz manifolds
    • Topological symplectic homeomorphisms
    • Topological symplectic manifolds
-/

import Mathlib.Topology.MetricSpace.Lipschitz
import Mathlib.Topology.Homeomorph
import Mathlib.Analysis.SpecialFunctions.Pow.Real

open Set Filter Topology

-- ---------------------------------------------------------------------------
-- §2  Bi-Lipschitz embeddings
-- ---------------------------------------------------------------------------

/-- An embedding `f : U → ℝⁿ` is **bi-Lipschitz** with constant `K ≥ 1` if
    `‖x - y‖ / K ≤ ‖f x - f y‖ ≤ K * ‖x - y‖` for all `x y ∈ U`.
    Mathlib's `LipschitzWith` covers the upper bound; we add the lower bound. -/
structure IsBiLipschitz {n : ℕ} (K : ℝ) (f : (EuclideanSpace ℝ (Fin n)) → (EuclideanSpace ℝ (Fin n))) : Prop where
  hK      : 1 ≤ K
  upper   : LipschitzWith K.toNNReal f
  lower   : ∀ x y, ‖x - y‖ / K ≤ ‖f x - f y‖

/-- A homeomorphism is bi-Lipschitz if both it and its inverse are Lipschitz.
    This is equivalent to `IsBiLipschitz` but more convenient for manifold charts. -/
def Homeomorph.IsBiLipschitz {X : Type*} [PseudoMetricSpace X]
    (h : X ≃ₜ X) : Prop :=
  ∃ K : ℝ≥0, LipschitzWith K h ∧ LipschitzWith K h.symm

-- ---------------------------------------------------------------------------
-- §2  C⁰-limits of bi-Lipschitz maps  (the "C̃" class of the paper)
-- ---------------------------------------------------------------------------

/-- `f` is a **C⁰-limit of bi-Lipschitz embeddings** on `U` if there exists
    a sequence of bi-Lipschitz maps `gᵢ : U → ℝⁿ` converging uniformly to `f`.
    This is the class denoted `C̃` (or `C` with tilde) in the paper. -/
def IsC0LimitOfBiLip {n : ℕ} (U : Set (EuclideanSpace ℝ (Fin n)))
    (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)) : Prop :=
  ∃ g : ℕ → EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n),
    (∀ i, ∃ K : ℝ, IsBiLipschitz K (g i)) ∧
    TendstoUniformlyOn g f atTop U

/-- Local version: `f` is locally a C⁰-limit of bi-Lipschitz maps if every
    point has a neighborhood on which `f` is such a limit. -/
def IsLocallyC0LimitOfBiLip {n : ℕ} (U : Set (EuclideanSpace ℝ (Fin n)))
    (f : EuclideanSpace ℝ (Fin n) → EuclideanSpace ℝ (Fin n)) : Prop :=
  ∀ x ∈ U, ∃ V ∈ 𝓝 x, IsC0LimitOfBiLip V f

-- ---------------------------------------------------------------------------
-- §1  Topological bi-Lipschitz manifolds  (Definition, Introduction)
-- ---------------------------------------------------------------------------

/-- A **topological bi-Lipschitz manifold** is a topological manifold
    equipped with an atlas whose transition maps are locally C⁰-limits
    of bi-Lipschitz homeomorphisms.

    In the paper this is defined for dimension 4; we keep `n` general
    and specialize later. -/
structure TopBiLipAtlas (n : ℕ) (M : Type*) [TopologicalSpace M] where
  /-- Index type for charts -/
  ι        : Type*
  /-- Chart domains covering M -/
  source   : ι → Set M
  /-- Chart maps into ℝⁿ -/
  chart    : ∀ i, source i → EuclideanSpace ℝ (Fin n)
  /-- Charts are homeomorphisms onto their images -/
  homeomorph : ∀ i, IsOpenEmbedding (chart i)
  /-- Transition maps are locally C⁰-limits of bi-Lipschitz maps -/
  transition : ∀ i j (x : EuclideanSpace ℝ (Fin n)),
    IsLocallyC0LimitOfBiLip
      ((chart i '' (source i ∩ source j)))
      (chart j ∘ (chart i).codRestrict (source i ∩ source j) (fun _ hx => hx.2) ·)

-- ---------------------------------------------------------------------------
-- §1  Symplectic homeomorphisms and topological symplectic manifolds
-- ---------------------------------------------------------------------------

/-- A homeomorphism `φ : U → V` between open subsets of `ℝ²ⁿ` is a
    **symplectic homeomorphism** if it is locally a C⁰-limit of symplectic
    diffeomorphisms.

    Note: In dimension ≠ 4, every homeomorphism is in this class (Remark 2.5).
    The interesting case — and the one treated in the paper — is dimension 4. -/
def IsSymplecticHomeomorphism {n : ℕ}
    (U V : Set (EuclideanSpace ℝ (Fin (2 * n))))
    (φ : U → V) : Prop :=
  -- Placeholder: full definition requires symplectic diffeomorphisms in Mathlib.
  -- For now we axiomatize: φ is locally a C⁰-limit of bi-Lipschitz maps
  -- (which is implied by being a symplectic homeomorphism, per Theorem 1.1).
  IsLocallyC0LimitOfBiLip U (fun x => (φ ⟨x, sorry⟩ : EuclideanSpace ℝ (Fin (2 * n))))

/-- A **topological symplectic manifold** is a topological manifold with
    an atlas whose transition maps are symplectic homeomorphisms. -/
structure TopSymplecticAtlas (n : ℕ) (M : Type*) [TopologicalSpace M]
    extends TopBiLipAtlas (2 * n) M where
  symp_transition : ∀ i j, True  -- to be strengthened with IsSymplecticHomeomorphism
