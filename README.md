# Topological Symplectic Manifolds and Bi-Lipschitz Structures — Lean Formalization

A Lean 4 / Mathlib formalization of the key theorems from:

> **Cristofaro-Gardiner, D. and Zhang, B.**  
> *Topological Symplectic Manifolds and Bi-Lipschitz Structures*  
> arXiv:2603.07731 [math.SG], March 2026.

---

## What is being formalized?

The paper proves that topological symplectic manifolds carry a surprising amount of rigid structure. The key results targeted here are:

| Result | Paper ref | Lean file | Status |
|---|---|---|---|
| Every topological bi-Lipschitz 4-manifold has a canonical bi-Lipschitz structure | Theorem 1.1 | `MainTheorems.lean` | 🔲 `sorry` |
| Non-existence of topological symplectic structures | Corollary 1.2 | `MainTheorems.lean` | 🔲 `sorry` + axiom |
| Non-uniqueness of topological symplectic structures | Corollary 1.3 | `MainTheorems.lean` | 🔲 `sorry` + axiom |
| Local C̃ implies globally C̃ on compact subsets | Theorem 4.3 | `Smoothing.lean` | 🔲 `sorry` |
| Smoothing proposition | Prop 3.1 | `Smoothing.lean` | 🔲 `sorry` |
| Sullivan local contractibility | Theorem 3.4 | `Smoothing.lean` | 🔲 `sorry` |
| Lemma 2.1 (local → global bi-Lipschitz) | Lemma 2.1 | `BiLipschitz.lean` | 🔲 `sorry` |
| Lemmas 2.2–2.4 (pseudogroup properties) | Lemmas 2.2–2.4 | `BiLipschitz.lean` | 🔲 `sorry` |

**Legend:** ✅ complete · 🔧 in progress · 🔲 `sorry` placeholder

---

## Proof dependency graph

```
IsBiLipschitz
      │
IsC0LimitOfBiLip ──── IsGloballyC0LimitOfBiLip
      │                         │
 Lemmas 2.1–2.4                 │
      │                         │
Sullivan Thm 3.4 ─────── Prop 4.2
      │                         │
IsUniversalBiLipIsotopy ─────────┤
                                 │
                          Theorem 4.3
                                 │
                          Prop 3.1 (smoothing)
                               /  \
                        Thm 3.2    Thm 3.3
                              \   /
                           Theorem 1.1
                             /       \
                     Cor 1.2          Cor 1.3
                  (+ DS axiom)     (+ DS axiom)
```

The full interactive blueprint is in `blueprint/src/content.tex`.

---

## Repository structure

```
.
├── SympBilip.lean                  # Root: imports all modules
├── SympBilip/
│   ├── Defs.lean                   # §2: Core definitions
│   ├── BiLipschitz.lean            # §2: Lemmas 2.1–2.4
│   ├── TopologicalSymplectic.lean  # §1–2: Symplectic ↔ bi-Lipschitz link
│   ├── Smoothing.lean              # §3–4: Theorem 4.3, Prop 3.1
│   └── MainTheorems.lean           # §1: Theorems 1.1, Cor 1.2, 1.3
├── blueprint/
│   └── src/content.tex             # Human-readable proof blueprint
├── lakefile.toml                   # Lake build configuration
├── lean-toolchain                  # Pinned Lean version
└── README.md
```

---

## Getting started

### Prerequisites

- [Lean 4 and Lake](https://leanprover.github.io/lean4/doc/setup.html)
- Git

### Build

```bash
git clone https://github.com/<you>/symp-bilip-lean
cd symp-bilip-lean
lake exe cache get   # download pre-built Mathlib (saves ~1 hour)
lake build
```

The build will succeed with many `sorry`s — that's expected for a
work-in-progress formalization.

### Explore interactively

Open the project in VS Code with the
[Lean 4 extension](https://marketplace.visualstudio.com/items?itemName=leanprover.lean4).
Click any `sorry` to see the proof goal you'd need to close.

---

## How to contribute

The most productive entry points for a beginner are:

1. **`BiLipschitz.lean` — Lemma 2.1**: Prove that locally bi-Lipschitz
   implies bi-Lipschitz on a compact subset. This is a clean metric space
   argument and is largely covered by Mathlib's existing Lipschitz lemmas.

2. **`Defs.lean` — Tidy the definitions**: The definition of
   `IsSymplecticHomeomorphism` currently has a `sorry`; filling it in
   requires connecting to symplectic geometry in Mathlib.

3. **`Smoothing.lean` — Lemma 2.3**: The uniform convergence of inverses.
   Mathlib has `Filter.Tendsto` infrastructure that can help.

For each `sorry`, the corresponding paper lemma/theorem is cited in a
comment directly above it.

---

## Axioms used

Two results are currently **axiomatized** (not proved) because they
depend on Donaldson–Sullivan gauge theory, which is not yet in Mathlib:

- `donaldson_sullivan_obstruction` — used in Corollary 1.2
- `cp2_barlow_not_biLip_equiv` — used in Corollary 1.3

Everything else is `sorry`-gated work in progress, not an intentional axiom.

---

## References

- Cristofaro-Gardiner, D. and Zhang, B., *Topological Symplectic Manifolds
  and Bi-Lipschitz Structures*, arXiv:2603.07731, 2026.
- Sullivan, D., *Hyperbolic geometry and homeomorphisms*, 1979.
- Donaldson, S. and Sullivan, D., *Quasiconformal 4-manifolds*,
  Acta Math., 1989.
- [Mathlib4](https://leanprover-community.github.io/mathlib4_docs/)

---

## License

Apache 2.0 (same as Mathlib).
