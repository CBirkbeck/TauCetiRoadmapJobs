# Review of TensorMoritaAndCentres (pull request #4743 at 777960d)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The converse direction of the centre criterion (3.3) ends, in the cited proof, with a Frobenius–Perron dimension count for nonsemisimple finite tensor categories that no layer, supplier or pinned library provides, and 3.1 needs a tensor-category structure on `C ⊠ C^rev` that no target states; the module 2-equivalence of 2.2 is named by its citation and never stated; and the folder has no `Suggested.lean`. There are six small corrections and two format notes, none blocking. Every statement that is written out agrees with the sources at its locator. Nothing mathematical is left for a human to decide; two factual notes are at the end.

## R01 (P1) — The last step of 3.3, and the centre construction of 3.1, use results that no target, supplier or pinned declaration provides

An implementer who follows 3.3 reaches a surjective tensor functor `Mod_Z(C)(L) → Bimod_C(L_i)` and has nothing with which to show it is an equivalence. In the proof of [EGNO] Theorem 8.12.3 (printed pp. 223–224) that step is a dimension count: the functor is surjective between finite tensor categories of equal Frobenius–Perron dimension, hence an equivalence by Proposition 6.3.4, the equality coming from Theorem 7.16.6 (`FPdim Z(C) = FPdim(C)²`) and Corollary 7.16.7 (`FPdim C = FPdim C*_M`). For a nonsemisimple category this is the regular dimension, summed over simple objects against their projective covers. The README has no target for any of the four: 3.3's *Needs:* line lists "2.2, 3.1–3.2 and exact-module reconstruction", 3.1 cites §7.16 only as a locator, and 2.1 mentions "Morita invariants" without stating one. FiniteTensorAndExactModuleCategories at its open head does not mention Frobenius–Perron dimension, and PivotalSpherical on main has it for fusion categories only (its 6.3, 11.4).

The same kind of gap sits under 3.1, line 116: the centre is built "through the dual of the regular `C ⊠ C^rev` action", so Layer 1 must apply to `C ⊠ C^rev` as a finite tensor category. Layer 2.1 builds the finite Deligne product as a linear category only; no target states that the product of two finite tensor categories is a finite tensor category (monoidal structure, rigidity, simple unit over the algebraically closed field).

Smallest change: add targets, here or as a stated contract on FiniteTensorAndExactModuleCategories, for (a) the Frobenius–Perron dimension of a finite tensor category and of its regular object, with [EGNO] Proposition 6.3.4, Theorem 7.16.6 and Corollary 7.16.7 under their hypotheses, listed in the *Needs:* line of 3.3; and (b) the tensor-category structure on the Deligne product of two finite tensor categories, listed in the *Needs:* line of 3.1. If 3.3 is meant to avoid the count, name the replacement argument and its inputs.

## R02 (P2) — The module 2-equivalence of 2.2 is not stated

In 2.2, line 106, the target is "Prove the module 2-equivalence of [EGNO] Theorem 7.12.16, including functors, transformations and the inverse comparison". A reader cannot tell which 2-categories are compared, under which hypothesis, or on which side the dual category acts, and that side is exactly where the convention of this roadmap matters. At the locator (printed p. 157) the theorem is: for a faithful exact module category `M` over a multitensor `C`, the assignment `N ↦ Fun_C(M,N)` is a 2-equivalence from exact `C`-module categories to exact module categories over the tensor-opposite of `C*_M`. With the README's witness `D^rev ≃ C*_M` the target is therefore exact left `D`-module categories, by precomposition; read with the action on the other side it would be `D^rev`-modules, a different 2-category.

Smallest change: state it in the roadmap's own words with its hypotheses (finite multitensor `C`, `M` exact and faithful), its source and target 2-categories, the action of `C*_M` on `Fun_C(M,N)` by precomposition, and the resulting form for a Morita witness: exact `C`-module categories and exact `D`-module categories are 2-equivalent.

## R03 (P2) — The folder has no `Suggested.lean`

The roadmap's acceptance test is missing: the change adds `README.md` and `metadata.toml` only, so nothing records which headline theorems are statable at the pinned libraries and which are not. The headlines are the criterion of 3.2–3.3 ([EGNO] Theorem 8.12.3), the double-dual equivalence of 1.2 (Theorem 7.12.11) and the balanced product of 2.1 ([DSPS] Theorem 3.3). At the pin, Mathlib has `CategoryTheory.Center` with its braiding and `Functor.LeftLinear`, and Tau Ceti has `NatTrans.IsLeftLinear`; I found no category of module functors with composition as tensor product, no exact-module-category predicate and no balanced product.

Smallest change: add `TauCetiRoadmap/TensorMoritaAndCentres/Suggested.lean` with the single `import Mathlib`, the namespace `TauCetiRoadmap.TensorMoritaAndCentres` and a module docstring that names each headline and the carrier it lacks; state with `sorry` any headline that is statable with a few simple definitions on native carriers. A file that states nothing and says why is acceptable when nothing is statable.

## C01 — Three library files the README cites are not in the pinned Tau Ceti

The supplier contracts cite `Preadditive/ModCat/Morita.lean` (line 184) and `Center/Induction/Adjunction.lean` with `Center.forgetInductionAdjunction` (line 191), and 2.1 refers to "the existing split semisimple construction" of the Deligne product (line 87). At the pinned Tau Ceti the centre directory holds `Abelian`, `Basic`, `Limits`, `Pivotal`, `Preadditive`, `Rigid` and `Simple` only, there is no file named `Morita.lean` under `CategoryTheory`, and the name `forgetInductionAdjunction` and a Deligne product occur nowhere. A reader at the pin finds nothing. Cite these as the roadmap sections that own them (PivotalSpherical 6.4 for the split semisimple Deligne product, 11.1 for induction and its adjunctions), or drop the file names.

## C02 — 2.1 states the balanced product for exact bimodule categories; the cited theorem needs only finite ones

Line 80 begins "For compatible finite exact bimodule categories, construct `M ⊠_C N`". [DSPS] Theorem 3.3 constructs it for finite right and left module categories whose actions are right exact in the `C` variable, with no exactness of the module categories, and FiniteTensorAndExactModuleCategories 3.2 supplies the algebra models at that generality. State existence, the universal property and the bimodule model for finite module categories, and keep exactness as the hypothesis of the statements that need it.

## C03 — 3.2 cites Proposition 8.5.3 alone for `Z(C) ≃ Z(D)`

At its locator the proposition gives a braided equivalence between `Z(C*_M)` and `Z(C)` with the reversed braiding. The README's statement is correct for the witness `D^rev ≃ C*_M`, but only after [EGNO] Exercise 8.5.2, equation (8.16): the centre of the tensor-opposite category is the centre with reversed braiding. Add that locator. The direction is not pinned by any Check, and the wrong variant `Z(C) ≃ Z(D)` with reversed braiding is not equivalent in general: for `Vec` of `ℤ/3` with a generating 3-cocycle, by the standard twist formula `exp(2πi(ab/3 + a²/9))`, the centre has twists with exponents `{0,0,0,1,1,4,4,7,7}/9` and its reverse `{0,0,0,2,2,5,5,8,8}/9`. That would make a Check.

## C04 — The second Check does not say what it tests

"Finite-dimensional `Vec_k` gives the ordinary balanced tensor product; relative tensor over `k[ε]/(ε²)` must not be replaced by tensor over `k`" (line 156) could be about 0.1 or about 2.1, and it gives no value. For 0.1 a value that separates the two: with `A = k[ε]/(ε²)` in `Vec_k`, `A ⊗_A A ≅ A` has dimension 2 and `A ⊗_k A` has dimension 4 (whereas `k ⊗_A k` and `k ⊗_k k` both have dimension 1, so the simple module does not separate them).

## C05 — Supplier citations of FiniteTensorAndExactModuleCategories give no section

Every *Needs:* line and the contract name that roadmap without a section. At its open head (pull request #4742) the content is: tensor exactness in its 0.2, finite algebra models in 0.1, algebra-object modules and presentations in 1.2, exact module categories in 2.1, exactness and adjoints of module functors in 2.2, internal Homs in 3.1, reconstruction in 3.2. Cite these.

## C06 — The description speaks of a change this pull request does not make

"Three new directories pass the repository metadata topic checker; each is math.QA. The centre amendment changes only its existing README." The head adds one directory, `TauCetiRoadmap/TensorMoritaAndCentres/`, and amends nothing. Text that would be right: "Adds one new roadmap folder (README and metadata, no `Suggested.lean`); its supplier FiniteTensorAndExactModuleCategories is a companion pull request."

## N01 — Item numbers written as sections

"§§7.11.3–7.11.6" in 0.2 are Lemma 7.11.3 to Proposition 7.11.6 of [EGNO], not sections.

## N02 — File names without their library

`Monoidal/Bimod.lean` exists in both pinned libraries: Mathlib's has `Bimod.tensorBimod` and `Bimod.monBicategory`, Tau Ceti's has `Bimod.monoidalCategory`. Give the library with each path (also for `Mod/Bimodule.lean`).

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `C*_C ≃ C^rev`, witness `D^rev ≃ C*_M` | regular module; EGNO Ex. 7.12.3, Def. 2.1.5, Def. 7.12.17 | `X ↦ (−⊗X)`; composing `−⊗X` then `−⊗Y` gives `−⊗(X⊗Y)` reversed; source: tensor-opposite ≅ `C*_C` | agrees | none |
| 0.1 relative algebra tensor product | `A = k[ε]/ε²` in `Vec_k`; rigid `C` | `dim A⊗_A A = 2`, `dim A⊗_k A = 4`; `tensorLeft X` is a left adjoint so preserves colimits | agrees; EGNO Def. 7.8.21 | C04 |
| 0.2 functors ↔ bimodules | EGNO Prop. 7.11.1; composition | `(−⊗_A W)` then `(−⊗_B V)` is `−⊗_A (W⊗_B V)`; so `C*_M ≅ Bimod(A)` with opposite product | agrees with Remark 7.12.5 | N01 |
| 1.1 dual tensor category | `M = 0`; `M = M₁ ⊕ M₂` | `M=0`: zero category, unit not simple; two components: unit is a sum of 2 projectors (Lemma 7.12.6) | agrees, with nonzero in "indecomposable" | none |
| 1.2 double dual | `C` tensor, `M` nonzero exact; `M=0` | faithful by remark after Def. 7.12.9; `M=0`: `(C*_M)*_M = 0 ≠ C` | agrees with Thm 7.12.11 | none |
| 2.1 balanced product | `C = Vec_k`; DSPS Thm 3.3(1)–(4), Rem. 3.5, 3.7 | `Vec ⊠_Vec N ≃ N`; model `A-Mod-B(C)`; functor model uses dual-twisted `M*` | agrees; source has no exactness hypothesis | C02 |
| 2.2 Morita witness | zero module; EGNO Def. 7.12.17, Prop. 7.12.18 | `C*_0 = 0`, not `D^rev` for `D ≠ 0`; source: exact `M`, tensor-opposite of `D` | agrees | none |
| 2.2 module 2-equivalence | EGNO Thm 7.12.16 | source target: modules over tensor-opposite of `C*_M`, i.e. `D`-modules; README: not stated | unstated | R02 |
| 3.1 central algebra | `C = Vec_G`; `Rep(G)`; EGNO Lemma 8.12.2, Prop. 8.8.8, Cor. 7.13.11 | `FPdim R(1) = |G|`; `R(1)⊗R(1)` has `|G|²`, `R(1)` has `|G|`: lax map not iso | agrees | R01 (b) |
| 3.2 centre transport | `Vec_{ℤ/3}^ω`; EGNO Prop. 8.5.3, Ex. 8.5.2 | `Z(C*_M) ≃ Z(C)` reversed; `Z(D^rev)` ≃ `Z(D)` reversed; so `Z(C) ≃ Z(D)`; twists differ from reverse | agrees | C03 |
| 3.3 converse / headline iff | `C = Vec`; `Rep(G)`; EGNO Thm 8.12.3 proof | `Vec`: `FPdim(D)² = 1`, `D = Vec`; `Rep(G)`: `L = Fun(G)`, components = conjugacy classes | statement agrees; route needs FPdim | R01 (a) |
| Checks 1, 3, 4 | as above | reversed order; zero dual; `Fun(G)` splits over conjugacy classes | true | none |

- Downstream use: Theorem 8.12.3 (Summary), 5 clauses: finite tensor categories → FiniteTensorAndExactModuleCategories Conventions; Morita equivalent → 2.2; centres → Mathlib `CategoryTheory.Center`; braided equivalence → Mathlib; converse's final equivalence → no provider (R01).
- Downstream use: double-dual equivalence (1.2), 3 clauses: exact faithful `M` → supplier 2.1 and 1.2 here; `C*_M` → 1.1; canonical functor → 1.2.
- Downstream use: balanced product (2.1), 3 clauses: finite module categories → supplier 3.2 (README narrows to exact, C02); balanced functors → 2.1; bimodule model → 0.1.
- Source locators checked against the text: 16 in [EGNO] (author's final version, printed pages 141–224), 4 in [DSPS] v3; all resolve; none flagged unverified by the README.
- Library declarations opened at the pin: Mathlib `Bimod.tensorBimod`, `Bimod.monBicategory` (`Mathlib/CategoryTheory/Monoidal/Bimod.lean`), `Center.forget`, `braidedCategoryCenter`, `Functor.LeftLinear`; Tau Ceti `Bimod.monoidalCategory` (`TauCeti/CategoryTheory/Monoidal/Bimod.lean`), `Monoidal/Mod/Bimodule.lean`, `Monoidal/Center/*`. Three cited files absent (C01).
- Cross-roadmap citations resolved: FiniteTensorAndExactModuleCategories (open, #4742, new folder), PivotalSpherical and OcneanuRigidity (main).
- Dependency check output: `depcheck: 46 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: one hit, the missing `Suggested.lean`, which is real (R03). No elaboration and no one-tactic probe: there is no Lean file. The `#check` comparison was not run for the same reason.
- Overlap check: read FiniteTensorAndExactModuleCategories, BraidedFusionAndModularData, CategoricalOperatorAlgebras, OcneanuRigidity, PivotalSpherical; nothing shared (the first disclaims relative products and tensor Morita; PivotalSpherical owns the split semisimple Deligne product and fusion induction, cited here as special cases).
- Source independence: 13 passages compared with 2 sources, none shared; largest share EGNO, 16 of 20 locators; contents compared with EGNO: independent (Layer 2 rests on DSPS, Layer 3 merges §§7.13, 7.16, 8.5, 8.8, 8.12; the layer order is forced by the *Needs:* lines of 1.1, 2.2 and 3.1).
- Research link: Layer 3 is the centre criterion that [EGNO] §8.12 attributes to Etingof–Nikshych–Ostrik and Davydov–Nikshych; Layer 2.1 is the balanced product of Douglas–Schommer-Pries–Snyder (arXiv 1406.4204). BraidedFusionAndModularData (open) names this roadmap for centre comparisons. Rests on the sources read; the README gives no motivation.

## Not verifiable

- Whether any headline is statable at the pins with a few simple definitions: not probed by elaboration; decided only by searching the pinned libraries for the carriers.
- The twist formula used in C03 is the standard one, computed here and not read in a source.

## Source issues

- **Misprint** in EGNO at the proof of Theorem 8.12.3, printed p. 224: the source says the final functor is between fusion categories; it should be finite tensor categories, as in the theorem and in Proposition 6.3.4; affects nothing.
- **Misprint** in EGNO at the proof of Theorem 7.16.6, printed p. 168: the source says Lemma 7.13.11; it should be Corollary 7.13.11; affects nothing.

## For the human reviewers

- [DSPS] is cited in its arXiv version 3 only; the README gives no published reference for it.
- The description states that no Lean was run and that drafting was assisted by another tool; the folder has no `Suggested.lean` (R03).
