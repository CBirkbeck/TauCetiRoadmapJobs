# Review of CoalgebraFiltrationsAndChevalley (pull request #6418 at b7ef552)

**Verdict:** accepted

**Summary.** Accepted: the one remaining finding is repaired. `Suggested.lean` now states the first-layer injectivity criterion of 1.2 on concrete definitions of `C₀` and `C₁`, and the Lie-algebra form of Chevalley's theorem of 2.3, and its docstring names the injectivity of `U(Prim(H)) → H` of 4.1 as not statable with the carrier it lacks; the two small corrections and three format notes of the previous report are repaired as well. No stated mathematics in the changed passages was found false. There is one format note, not blocking, and one point for the human reviewers.

## N01 — "prototype" is used for what 1.2 calls a target signature

In the Conventions (line 11), in 2.3 (line 91) and in the module docstring of `Suggested.lean` (line 20) the declarations are called "prototypes"; 1.2 (line 61) says "target signature" for the same thing. One word throughout would do ("target signature").

## Previous findings

- R01 — repaired: `Suggested.lean` declares `coradical`, `coradicalOne`, `injective_of_injOn_coradicalOne` and `chevalley_lie`; the docstring says 4.1 "needs the primitive Lie-subalgebra carrier and the canonical Hopf map U(Prim(H)) → H".
- C01 — repaired: "§§6.2–6.4 sub-bialgebras, generated categories and finite generation".
- C02 — repaired: the description has no revision-head line; its last paragraph on this folder ("concrete C₀/C₁ definitions, the first-layer injectivity criterion and Lie-algebra Chevalley signatures") describes this head.
- N01 — repaired: "For H=`k^(S₃)` in characteristic 2".
- N02 — repaired: "Identify the braiding of the Yetter–Drinfeld module R₁ as the infinitesimal braiding of H".
- N03 — repaired: `TauCeti.Subcoalgebra`, `TauCeti.Subcoalgebra.exists_finiteDimensional_subcoalgebra_mem`, `TauCeti.Comodule.matrixCoefficientSubcoalgebra`, `TauCeti.UniversalEnvelopingAlgebra.primitiveEquiv` in 0.2, 4.1 and the contracts.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| `coradical` (Conventions, 0.2) | zero coalgebra; group coalgebra `k[G]`; `k[x]` with `x` primitive | no atoms, `sSup ∅ = ⊥`; atoms are the lines `kg`, sum is `k[G]`; only atom `k·1`. Pinned `sSup` is the sum of submodules, `⊥` the zero subcoalgebra | the sum of simple subcoalgebras | none |
| `coradicalOne` (Conventions) | `k[G]`; `k[x]` in characteristic 0 and p | `Δ⁻¹(C⊗C) = C`; `Δ(x²)` has middle term `2x⊗x`: `C₁ = ⟨1,x⟩` in char 0, also `xᵖ` in char p | equals `C₀∧C₀` of line 11 | none |
| `injective_of_injOn_coradicalOne` (1.2) | `C = 0`; `C = k[G]`; counit `k[x] → k`; one-tactic probes | trivial; hypothesis is injectivity of `f`; `ε(x) = 0` with `x ∈ C₁`, hypothesis fails as it must; `simp`, `aesop`, `rfl` fail | true (EGNO Prop. 1.13.8, no finiteness); not padding | none |
| `chevalley_lie` (2.3) | `L = 0`, `V = W = k`; `sl₂` in characteristic p, `V = W = L(1)`, p = 2; `infer_instance`, `simp` | `k⊗k` one-dimensional, complemented; `V⊗V` has `Λ²V` as trivial submodule with no complement in char 2, so `CharZero` needed; probes fail | true; `LieModule.IsIrreducible` is `IsSimpleOrder` on Lie submodules, so `V, W ≠ 0`; not padding | none |
| docstring: 4.1 not statable | search of both pins for a Lie subalgebra of primitive elements | Mathlib `RingTheory/Bialgebra/Primitive.lean` has `IsPrimitiveElem.commutator` only and lists the Lie subalgebra as a TODO; Tau Ceti has none | the reason given is correct at the pins | none |
| 3.2, braiding of `R₁` | Taft algebra | `R₁ = kx`, braiding `x⊗x ↦ q x⊗x`: a map on `R₁⊗R₁`, not the module | sentence now well typed | none |

The rows for the untouched statements stand as in the previous review, of `0ea6730`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | NonsymmetricTannakaReconstruction §0.3 | yes (main) | yes: coefficient subcoalgebras from matrix coefficients | Needs line reworded only |
| 2.2 | NonsymmetricTannakaReconstruction §§0.2–0.3, 2.1–2.4 | yes (main) | yes: §0.2 left duals from a bijective antipode, §0.3 coefficient subcoalgebras with `Coeff(M)·Coeff(N) ⊆ Coeff(M ⊗ N)`, §2.1 bialgebra on the coend, §2.2 bialgebra reconstruction, §2.3 antipode from duals, §2.4 bijective antipode and both duals | covers the comparison of a category with a fibre functor with its comodule model |
| 3.2 | NonsymmetricTannakaReconstruction §5.4 | yes (main) | yes: Radford's projection, Yetter–Drinfeld category | body reworded only |
| contracts | NonsymmetricTannakaReconstruction §§6.2–6.4 | yes (main) | yes: §6.2 tensor subcategories and sub-bialgebras, §6.3 quotient Hopf algebras and generated categories, §6.4 finite generation | label now matches |

Dependency check output: `depcheck: 36 roadmaps, 138 edges, 0 problem(s)`.

Overlap check: read HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, GenericQuantumGroupTensorCategories; nothing shared beyond what the previous review records (Yetter–Drinfeld modules and Radford's projection: NonsymmetricTannakaReconstruction §5.4, cited; the finite double: HopfBraidingAndDoubles, cited); no coradical or wedge declaration exists in either pinned library.

Source independence: changed passages only: 6 changed README passages and 4 new docstrings read; they add declaration names, namespaces and one reworded clause, no source-derived prose and no new locator, so no source was reopened; largest share EGNO, 13 of 17 source citations (as before); contents not compared again (no layer added, removed or reordered).

Research link: Layers 1–3 are the framework of the Andruskiewitsch–Schneider classification of pointed Hopf algebras (2002: diagram, bosonization, Nichols algebra, generation conjecture, EGNO Conjecture 5.11.7); Layer 4 is the Cartier–Gabriel–Kostant theorem. Rests on the README's references and on EGNO §§5.11, 8.25 and the Andruskiewitsch–Schneider text as read in the previous review.

- Source locators checked against the text: 0 new (the diff adds none; the seeded sections 0.2, 1.2, 2.2, 2.3, 3.2, 4.1 changed only in names and wording, their locators stand as verified before).
- Library declarations opened at the pins: `TauCeti.Subcoalgebra` (structure, `Subcoalgebra/Basic.lean`), its `OrderBot` and `sSup` with `sSup_toSubmodule` (`Subcoalgebra/Lattice.lean`); `LieModule.IsIrreducible` (Mathlib `Algebra/Lie/Semisimple/Defs.lean`); `Bialgebra.IsPrimitiveElem.commutator` and the TODO beside it (Mathlib `RingTheory/Bialgebra/Primitive.lean`); `TauCeti.UniversalEnvelopingAlgebra.primitiveEquiv` and `isPrimitiveElem_iff_mem_range_ι`.
- Cross-roadmap citations resolved: 4 rows above, all found on main.
- Automatic checks: all passed, the targeted build included; dependency check clean; no change outside the pull request's own roadmap folders.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (4 theorems, 2 definitions with real bodies); the six elaborated types were compared with the README (Conventions, 1.2, 2.3, 3.3): same generality, no binder lost.
- Pull request text: 59 numbered sections holds (11+13+11+14+10); five new `Suggested.lean` modules holds; the pins named (Lean v4.37.0-rc1, Tau Ceti f98bd9c, Mathlib 9a422c5) are those of the manifest; the paragraph on this folder's change matches the head.

## Not verifiable

- Montgomery, *Hopf Algebras and Their Actions on Rings*, Theorems 5.3.1 and 5.4.1: the book was not read; EGNO attributes Proposition 1.13.8 and Corollary 1.13.6 to exactly these numbers.
- The published pagination of Andruskiewitsch–Schneider: the arXiv version was read in the previous review; the README cites it by definition and proposition number only.

## Source issues

- **Gap** in EGNO at Proposition 4.12.6, p. 81: the source says the Loewy bound holds for all objects of a tensor category with the Chevalley property; it should be for nonzero objects, since for two zero objects it reads 0 ≤ −1; affects nothing.
- **Misprint** in EGNO at Theorem 8.25.3, p. 257: the source says the projection `p` is defined by a formula whose left side is written with `π`; it should be `p(a) = a₁S(π(a₂))`, as in the proof of Proposition 8.25.5; affects nothing.

## For the human reviewers

- Source checking: the description says its checks are "source/interface checks, not human mathematical approval or full subject coverage". The EGNO and Andruskiewitsch–Schneider locators were found correct in the earlier reviews; EGNO was read in the authors' final version on an author's page.
