# Review of EnriquesSurfacesAndIntegralNonexistence (pull request #5289 at aa3a6a0)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines. The folder has not changed since `ad44e75`; the eleven commits since then change ten other folders of the pull request, and none of them changes a section this roadmap cites. This round read the title and the description as they stand now (the title counts 51 closures, where the text read last time counted 41) against this head: the counts recompute, and every sentence about this roadmap agrees with the head. There is no finding and no small correction; two format notes are carried over, neither blocking. One question of scope, on unchanged text, stays with the human reviewers.

## N01 — Carried over, untouched text: §8.2a attributes `χ(L)=χ(L⊗ω_Y)` to the curve H

In the route of §8.2a (line 1764), "H makes h²(L) and h²(L⊗ω_Y) vanish and χ(L)=χ(L⊗ω_Y)" reads as if H gave the equality of Euler characteristics. H gives the two vanishings; the equality is Riemann–Roch with ω_Y numerically trivial (`χ(L⊗ω_Y) − χ(L) = L·K_Y = 0`). Splitting the sentence would make this clear.

## N02 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by three open pull requests

This pull request, #4856 and #3027 each add a §7.10.3 at the end of the same layer; each that merges after another renumbers its addition and its citations (here: §§2.3, 8.2, the Layer 8 Dependencies and two list entries). The description says so.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding and no small correction; its two format notes are accounted for.

- N01 — not repaired: line 1764 is unchanged. Written again as N01.
- N02 — stands as a note: the addition of §7.10.3 is still shared with #4856 and #3027. Written again as N02.

## Verified sound

### Adversarial table

The folder's diff since `ad44e75` is empty, so it changes no statement; the rows are for statements of this roadmap that the description's sentences cite, and for the description's own counts, all recomputed at this head.

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| Title: 51 closures | the description's bullets; the `gap:` tokens of the 14 consumer READMEs on `main` and at this head | bullets: 35 + 2 + 4 + 5 + 4 + 1 = 51; tokens on `main` absent at the head: 7 + 7 + 5 + 1 + 4 + 2 + 2 + 3 + 6 + 8 + 1 + 3 + 1 + 1 = 51 | Agree; none |
| Description: "26 of the new units and 9 of statements that `main` already had" | its parenthesis | 3 (AdicCoefficientsAndComparisonsPartII) + 1 (LocalGaloisDeformationRingsPartII) + 2 (this roadmap) + 1 (SmallRamification…PartII) + 2 (PotentialAutomorphyDworkMotivesPartII) = 9; 26 + 9 = 35 | Agrees; none |
| Description: this roadmap's six declarations | tokens of its README on `main`; none at the head | 2 cite `main` (Fontaine; numerical descent), 2 cite new units (§7.10.3; §R07.6.12), 2 stated here (§8.2a; inside §8.4): 6 | Agrees; none |
| Description: "35 new units in 12 supplier roadmaps" | sum of its table | 11 + 6 + 3 + 3 + 2 + 1 + 2 + 1 + 1 + 3 + 1 + 1 = 35, in 12 rows | Agrees; none |
| Description: "These 19 stay declared" | rows of its table; tokens at the head | 3 + 1 + 1 + 1 + 1 + 2 + 7 + 1 + 1 + 1 = 19; PadicDifferentialEquationsAndRigidCohomologyPartII has 8 tokens = 7 + the one kept with a sentence | Agrees; none |
| Description: AdicCoefficientsAndComparisonsPartII, 3 cited and 4 settled | its tokens | 7 on `main`, 0 at the head; 3 + 4 = 7 | Agrees; none |
| Description: CstConjectureForDaggerVarieties | its tokens | 16 at the head = 3 (table) + 12 (listed) + 1 (`proper-pair-resolution-over-c`); 7 gone since `main` = 5 closed in the consumer + 2 cited | Agrees; none |
| Description: files changed | the pull request's diff against `main` | 24 README files; five `Suggested.lean` files, the five it names; nothing outside `TauCetiRoadmap/` | Agrees; none |
| §8.4, which the description says derives one-relation regularity and Witt flatness | A = W[[T₁,…,T₁₂]]/(f), f = 2u + g, g with no linear term in the T_j modulo 2 | u a unit: f ∉ m², so A is regular of dimension 13 − 1 = 12; u ∈ m: f ∈ m², A not regular | The unit coefficient is what the text asserts; none |
| §8.2a route (N01) | Riemann–Roch on Y with K_Y ≡ 0 | χ(L⊗ω_Y) − χ(L) = ½(L+K)·L − ½L·(L−K) = L·K = 0 | The equality needs no curve H; N01 |

The rows of the earlier reviews for statements this change does not touch stand as in the previous review, of `ad44e75`.

### Supplier citations of the changed sections

No section of this folder changed. The rows are the citations the description's sentences about this roadmap name, resolved again at this head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.13 (line 1053) | SmallRamificationAndAbelianVarietyBaseCasesPartII §§3.3, 4.2 | yes, headings at lines 485 and 528 of that README at this head | yes: the ℤ_p-model specialization and the K3 form | unchanged since the previous review |
| §§2.3, 8.2 | AlgebraicModuliForArithmeticGeometry §7.10.3 | yes, line 9457 at this head | yes: flatness when dim Pic = h¹(O) − h²(O) | added by this pull request; N02 |
| §8.2 (line 1754) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.12 | yes, line 8925 at this head | yes: a direct factor α_{pⁿ} obstructs lifting to W₂(k) | added by this pull request |
| supplier contracts (lines 1864, 1904) | AlgebraicModuliForArithmeticGeometryPartII §§0.3, 1.1, 1.3, 2.5, 3.7, 4.8–4.10 | yes, all eight headings on `main` | yes | on `main` |
| §§4.5, 4.7, 5.2 | NeronModelsAndSemistableAbelianVarietiesPartII §2.9 | yes, on `main` | yes: descent of components under constant numerical Picard | on `main` |

### Counts

- Title and description against this head, read in the live text (42,133 characters, in full): the sentences about this roadmap one by one, as in the table above; §8.2a is the one heading added and *Supplier extension contracts* the one removed; pins Mathlib `9a422c5` and Tau Ceti `f98bd9c` in the README (lines 1872, 1880) and the module docstring; the two supplier paragraphs the description calls stale are as it says (D01: SmallRamificationAndAbelianVarietyBaseCasesPartII lines 569 and 592, AlgebraicModuliForArithmeticGeometryPartII line 1127).
- The description's sentences on what changed since `ad44e75`, spot-checked where they could bear on this roadmap: RamificationOfCompleteDiscretelyValuedFields §4a.3, ComplexComparisonPartII §C5.8 and LefschetzPencilsAndVanishingCycles §1.13 are headings on `main`; AdicCoefficientsAndComparisonsPartII has no `gap:` token left.
- Record: against the merge base, 9 layers kept, none retitled; `Suggested.lean`: two docstring lines changed, no declaration.
- Elaboration of `Suggested.lean`: 4 `declaration uses sorry` warnings (lines 51, 69, 117, 123), 0 errors, exit 0.
- Automatic checks, run again on this head: text checks all zero; the one note is the bare `import Mathlib`. Dependency check: `depcheck: 36 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. No `gap:` token and no "must provide" in the README.
- Overlap check: read EnriquesSurfaces, K3Surfaces, K3SurfacesAndSymplecticBoundedness; nothing shared with the changed passages (there are none). No open pull request drops an id this README cites; the description's merge-order block names the other pull requests that change this folder (#4628, #5417).
- Source locators: none checked; no locator lies in a changed passage, and no target of the seeded sample does.

Source independence: changed passages only; 0 passages compared (the folder is unchanged since `ad44e75`); largest share SCH23, as in the earlier reviews; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 8 and the integral endpoint carry Schröer's theorem that there is no Enriques surface over ℤ (SCH23, 2020) and the W₂ nonlifting of supersingular and exceptional Enriques surfaces (Schröer, DI21, 2019, §§3–7; Ekedahl–Shepherd-Barron, ESB21). Rests on the README's summary and on DI21 §§1–6, read in an earlier review.

## Not verifiable

- CDL2021, BM1977 and Fontaine are waived, CD89 and LLR04 uncertified; no locator into them is changed.
- The seeded sample was not read: none of its fifteen targets lies in a changed passage.
- The description's sentences about the mathematics of the other 23 folders were not checked beyond the counts and headings above; each of those folders has a review of its own. Its counts of the READMEs that #4628 and #4629 edit (twelve and fifteen) were not recomputed.

Automatic checks set aside as false positives: the targeted build was reported as failing with missing compiled Mathlib files, because the shared compiled Mathlib was being rebuilt by another job at that moment, and the file elaborates once it is back (four `sorry` warnings, no error); run by hand, the check for changes outside the folder lists the pull request's 23 other roadmap folders, which are its own, and the diff against `main` touches nothing else.

## Source issues

- none

## For the human reviewers

- Scope, unchanged text: README line 5 says both nonexistence theorems rest on two classification results beyond SCH23; the Layer 5 exclusions are called "a new proof target", with no source cited that proves them.
