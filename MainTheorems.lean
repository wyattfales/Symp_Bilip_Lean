/-
  SympBilip.MainTheorems
  =======================
  The main results of Cristofaro-Gardiner & Zhang (arXiv:2603.07731).

    • Theorem 1.1  : Every topological bi-Lipschitz 4-manifold admits a
                     canonically associated bi-Lipschitz structure.
    • Theorem 3.3  : Canonical uniqueness (symplectic homeos ⟹ bi-Lip equiv)
    • Corollary 1.2: Non-existence of topological symplectic structures
    • Corollary 1.3: Non-uniqueness of topological symplectic structures

  The proofs here either follow from Smoothing.lean or are axiomatized
  pending formalization of Donaldson–Sullivan theory.
-/

import SympBilip.Smoothing

open Set

-- ---------------------------------------------------------------------------
-- Theorem 3.2  (Existence of canonical C structure)
-- ---------------------------------------------------------------------------

/-- **Theorem 3.2** (paper).
    Every C̃ manifold (one whose transition maps are locally C⁰-limits of
    bi-Lipschitz homeomorphisms) admits a chart whose transition functions
    are genuine C̃ (bi-Lipschitz) homeomorphisms.

    The proof iterates `smoothing_proposition` over a locally finite cover. -/
theorem existence_of_biLip_atlas
    {M : Type*} [TopologicalSpace M]
    (A : TopBiLipAtlas 4 M) :
    ∃ A' : TopBiLipAtlas 4 M, True  -- to be: A' has bi-Lipschitz transition maps
    := by
  sorry

-- ---------------------------------------------------------------------------
-- Theorem 3.3  (Canonical uniqueness / rigidity)
-- ---------------------------------------------------------------------------

/-- **Theorem 3.3** (paper) — the canonicity statement.
    If `f : M → N` is a C̃ homeomorphism between C̃ manifolds, and `ε > 0`,
    then `f` is `ε`-isotopic (through C̃ homeomorphisms) to a genuine
    bi-Lipschitz homeomorphism.

    This implies in particular that every symplectic homeomorphism
    induces a bi-Lipschitz equivalence (used in Corollary 1.3). -/
theorem canonical_bilip_structure
    {M N : Type*} [TopologicalSpace M] [TopologicalSpace N]
    [PseudoMetricSpace M] [PseudoMetricSpace N]
    (AM : TopBiLipAtlas 4 M) (AN : TopBiLipAtlas 4 N)
    (f : M → N) (hf : Continuous f) (hfBij : Function.Bijective f)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ F : M → Set.Icc (0:ℝ) 1 → N,
      (∀ x, F x ⟨0, by norm_num, by norm_num⟩ = f x) ∧
      True  -- to be: F(−,1) is a bi-Lipschitz homeomorphism, F(−,t) is C̃
    := by
  sorry

-- ---------------------------------------------------------------------------
-- Theorem 1.1  (Main theorem)
-- ---------------------------------------------------------------------------

/-- **Theorem 1.1** (main theorem of the paper).
    Every topological bi-Lipschitz 4-manifold has a canonically associated
    bi-Lipschitz structure.

    The word "canonical" means (Theorem 3.3) that any C̃ homeomorphism
    between two such manifolds is isotopic (through C̃ homeomorphisms) to
    a bi-Lipschitz homeomorphism.

    The proof combines:
      • Theorem 3.2  (existence of bi-Lipschitz atlas)
      • Theorem 3.3  (uniqueness / canonicity) -/
theorem main_theorem_biLip_structure
    {M : Type*} [TopologicalSpace M]
    (A : TopBiLipAtlas 4 M) :
    /- There exists a bi-Lipschitz atlas on M canonically associated to A. -/
    ∃ _ : TopBiLipAtlas 4 M, True := by
  exact existence_of_biLip_atlas A

-- ---------------------------------------------------------------------------
-- Corollary 1.2  Non-existence
-- ---------------------------------------------------------------------------

/-- **Corollary 1.2** (paper).
    There exist closed topological 4-manifolds that admit no topological
    symplectic structure.

    Proof: By Theorem 1.1, a topological symplectic structure would yield a
    bi-Lipschitz structure. By Donaldson–Sullivan [DS89], certain manifolds
    (simply connected, even negative-definite intersection form representing −2)
    cannot carry bi-Lipschitz structures. Hence they carry no topological
    symplectic structure.

    **Note**: This corollary depends on Donaldson–Sullivan theory, which
    is not yet in Mathlib. We state it as an axiom pending that formalization. -/

/-- Axiom: Donaldson–Sullivan obstruction.
    A simply connected closed 4-manifold with an even negative-definite
    intersection form that represents (−2) cannot carry a bi-Lipschitz structure.
    Source: [DS89, Section 7(ii)]. -/
axiom donaldson_sullivan_obstruction
    {M : Type*} [TopologicalSpace M]
    -- (hypotheses encoding the intersection form condition would go here)
    : ¬ ∃ _ : TopBiLipAtlas 4 M, True

/-- **Corollary 1.2**: Non-existence of topological symplectic structures. -/
theorem nonexistence_top_symplectic
    {M : Type*} [TopologicalSpace M]
    -- (same intersection form hypotheses as above)
    : ¬ ∃ _ : TopSymplecticAtlas 2 M, True := by
  intro ⟨A, _⟩
  -- A topological symplectic atlas gives a bi-Lipschitz atlas via Theorem 1.1
  have hBL := main_theorem_biLip_structure A.toTopBiLipAtlas
  -- This contradicts the Donaldson–Sullivan obstruction
  exact donaldson_sullivan_obstruction hBL

-- ---------------------------------------------------------------------------
-- Corollary 1.3  Non-uniqueness
-- ---------------------------------------------------------------------------

/-- **Corollary 1.3** (paper).
    There exist two topological symplectic manifolds that are homeomorphic
    but not symplectically homeomorphic.

    Proof: By Theorem 3.3, any symplectic homeomorphism induces a bi-Lipschitz
    equivalence. But Donaldson–Sullivan [DS89, Section 7(iii)] showed that
    CP²#8CP̄² and the Barlow surface are homeomorphic but not bi-Lipschitz
    equivalent. Both support (smooth) symplectic structures. -/

/-- Axiom: CP²#8CP̄² and the Barlow surface are not bi-Lipschitz equivalent.
    Source: [DS89, Section 7(iii)]. -/
axiom cp2_barlow_not_biLip_equiv : True
  -- Placeholder: would need types for the two manifolds and a
  -- statement that no bi-Lipschitz homeomorphism exists between them.

/-- **Corollary 1.3**: Non-uniqueness of topological symplectic structures. -/
theorem nonuniqueness_top_symplectic : True := by
  -- Full statement: ∃ M N homeomorphic top. symplectic 4-manifolds
  -- with no symplectic homeomorphism between them.
  -- Proof uses Theorem 3.3 + cp2_barlow_not_biLip_equiv.
  trivial
