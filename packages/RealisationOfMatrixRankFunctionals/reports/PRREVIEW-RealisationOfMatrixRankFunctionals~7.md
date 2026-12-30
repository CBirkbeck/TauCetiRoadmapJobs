# Review of RealisationOfMatrixRankFunctionals (pull request #7014 at a68f833)

**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the previous review of this head, and this round read the pull request's title and description against it: every sentence of the description agrees with the README and `Suggested.lean`, and the one sentence the previous review corrected now names what the Lean file states. There is no small correction and one format note, carried over and not blocking. Two things are left to the human reviewers: other open roadmaps still cite sections on rank functionals that this roadmap no longer has, and the folder name no longer describes the content.

## N01 — Two hypotheses of `GeneratesDensely.map` are wider than its proof uses

The statement assumes both systems measured (`hM`, `hM'`); the route of 3.4 uses of the source system only that it is a submodule system (so that values of lattice words are distinguished) and of the target nothing beyond the morphism. This matches the README ("in a measured system") and is harmless; a clause in the docstring would say so.

## Questions for the author

- The roadmap's headlines are intermediate results for other roadmaps. Which result is it written for, and through which roadmaps is that reached? Neither the README nor its consumers' texts name one in a sentence that could be quoted in the Summary, so none is proposed here, and the description's paragraph on why the library wants it rightly names none.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding (R); its two other remarks:

- C01 — repaired: the description now ends "`Suggested.lean` states the four headline theorems (normal forms 2.3, the rank formula 3.1, the Lipschitz bounds 3.3 for the relative size and dense generation 3.4) and the label-increasing inclusion of 1.3 with its field case."
- N01 — not repaired: the folder did not change; `GeneratesDensely.map` still assumes both systems measured. Written again above as N01.

## Supplier citations

No section changed since the previous review, so no changed section cites another roadmap; the sixteen rows of the previous review, of `a68f833`, stand. The eight supplier sections they name (ContinuousRankLatticesAndFiltrations §§1.2, 9.1–9.4, 10.1–10.3) were found again at the head of that roadmap's open pull request (6aa627a).

Dependency check: `depcheck: 161 roadmaps, 1125 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, the supplier read at the head of its open pull request.

## Verified sound

The change set holds no statement; the rows are for statements the description cites.

| statement | instances tried | computed | other side | result |
|---|---|---|---|---|
| Description: "column spans can only grow under such matrices" (1.3, `colSpan_mul_le_colSpan`) | T = {0 < 1}, U(0) = 0, U(1) = K, q = (1), v = (1) | from a′ = (0) to a = (1): q[U∘a′] = 0 ⊆ 1[U∘a] = K; from (1) to (0), q is not label-increasing and K ⊄ 0 | README 1.3: (vq)[U∘a′] ⊆ v[U∘a] for monotone U | agrees |
| Description: rank(w(U)) = rank([k; p][U∘g]) − rank(k[U∘g]) (3.1) | field system of K, word g ∩ g′, U_g = U_g′ = K; data (g, g′; [1 −1]; [1 0]) | value K, rank 1; [[1, −1], [1, 0]]·K² has rank 2, [1 −1]·K² rank 1; 2 − 1 = 1 | README 3.1 and its first Check | agrees |
| Description: Lipschitz bounds "counting generator occurrences" (3.3) | g ⊕ g, U_g = K, V_g = 0 | rel(K², 0) = 2; list (g, g) gives 1 + 1 = 2; counted once gives 1 < 2 | README 3.3, first Check; `LatticeWord.generators` | agrees |
| Description: "g lists generators or the ambient module" (2.3) | t⁻¹0_1, t = [1 1] | data (∗, ∗; [1 1]; 1₂), U_∗ = W: value ker[1 1] = {(x, −x)} | README 2.3, second Check | agrees |

The rows of the previous review for the untouched statements stand as in that review, of `a68f833`.

- Description against the head: 4 paragraphs of prose and the opening summary block read sentence by sentence against the README's Summary, 1.1, 1.3, 2.3, 3.1–3.4, Downstream consumers and the Lean file's header; no sentence contradicted. The change is stated: a new roadmap folder with three files; the cut to Layers 1–3 and the new title; one supplier, still an open pull request; no file outside the folder (the outside-folder diff is empty).
- Lean header: two imports, both Mathlib modules; no import of another roadmap, as the description says; no `set_option`; 8 sorried theorems and 14 definitions with real bodies.
- End goal: the README's Summary names none and no filed text is held, so nothing is asked of the summary block.
- Consumers named in the description (DimensionModulesAndDefinableSubspaces, its Part II) cite §§2.1, 2.3 and §1.1 at their open heads, as the README's Downstream consumers says.
- Filed text: none found.
- Fingerprints: no unit of this folder changes fingerprint; no record to read.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: eight `sorry` warnings and nothing else.
- Source locators: none re-read (no changed passage); the previous review's 10 of 10 stand.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, DimensionModulesAndDefinableSubspaces, LatticeSystemsWithRealScalingAndPlaces, EntropyProfilesAndGaussianModels, GaussianModelsFromPlanarPricesPartII (no roadmap on main and none by results is listed); label-increasing matrices, column spans, subspace and lattice words, their normal forms and rank formula: owner this roadmap, cited by the others; submodule and measured systems: owner ContinuousRankLatticesAndFiltrations; nothing owned twice.

Source independence: changed passages only: none changed, so no passage compared; the previous review's result stands (15 passages compared with 1 source, none shared; largest share AAC26, 10 of 10 locator lines; contents: independent).

Research link: the layers are the word calculus of the Alpöge–Anonymous–Claude development (2026, readable edition Sutherland), used there in its framework of submodule systems; the supplier compares measured systems with bivariant Sylvester rank functions (Li 2021). Rests on the README's source lines and the supplier's README; this README names no published result.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics and importance for 2.3, 3.1, 3.2, 3.3, 3.4, carried by AAC26 (LatticeSystemsAndDegrees/GeneralPosition.lean, TFR/GenDirectSumSubmodules.lean); two additions are short corollaries (rel bound for subspace words; dense generation under morphisms). Field: algebra. No cited author matches the pull request's.

## Not verifiable

- The description's account of who made and checked the edit of 2026-12-30, and of the earlier review rounds: not something the files show.
- 2.2(c), as in the previous review: the three sums and intersections of values of lattice words were not located as declarations in the two files 2.2 cites.

## Source issues

- none

## For the human reviewers

- Removed sections still cited: at their open heads, EntropyProfilesAndGaussianModelsPartII cites this roadmap's §§9.1–9.5 and GaussianModelsFromPlanarPricesPartII its §§4.1, 4.2, 7.1–7.6, 8.2, 8.3; this README ends at Layer 3 and names no owner for that material.
- Name: the folder and Lean namespace are `RealisationOfMatrixRankFunctionals`; the README title is "labelled matrices, column spans and lattice words", and no rank functional or realisation remains in the text.
- Licence: `GeneratesDensely` and the two normal-form statements have the same clause structure as declarations of AAC26 (LatticeSystemsAndDegrees/GeneralPosition.lean), under other names and binders; the repository is recorded as Apache-2.0 and its licence file was not opened here.
