# Review of DeterminantsOfThetaLiftChains (pull request #3533 at 2580282)
Folder: `TauCetiRoadmap/ShortGRH/DeterminantsOfThetaLiftChains/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 27 lines added since `a182f34`, and of the pull request's description against this head. Accepted, with no findings. The added lines are supplier contracts only (a paragraph for three roadmaps of the family and a `### From Mathlib` subsection); each section and declaration they name exists with the subject they give and is used where the README cites it, and the description now states this folder's change correctly. One small correction (two family suppliers are still absent from the contracts, as on `main`) and one format note remain, neither blocking. One fact about the main source is left for the human reviewers.

## C01 — The supplier contracts still omit two roadmaps of the family that the layers consume

"From other roadmaps of the family" (from line 1814) now names eight roadmaps, but two that *Needs:* lines rest on are absent, so the contracts are not yet the list of what the roadmap consumes:

- SiegelWeilAndRallisFormulasOnUnitaryGroups §2.7 (in 3.5, line 651), §§4.4, 4.5 (in 2.2 and 4.2, lines 429 and 1146), §§5.1, 5.3 (in 3.4, line 602), §§6.8, 6.9 (in 3.6, line 698);
- IntegralRepresentationsOfGeneralLinearGroups §2.4 (in 3.10, line 871), §§3.1, 3.4 (in 5.10, line 1590).

All nine sections exist under those numbers at this head. The omission is already on `main`; one further sentence in the family paragraph, in the style of the one just added, would close it.

## N01 — The target "Prove the presentation by bases" in the Conventions sits outside every layer

The sentence (Determinants, lines 142–144) is a statement to prove with no *Needs:* line and no layer, so a reader of the layers does not meet it. It would fit as a Check of the convention or as a clause of 4.4, where `Z` and `Z_j` are used.

## Previous findings

The previous report had no findings; its remarks were two small corrections and one format note.

- C01 — repaired: the description has a paragraph "DeterminantsOfThetaLiftChains 3.12 has a *Proof route*: …" naming the route of 3.12, the four character conditions, `vol(u)`, the remarks of 3.6, 3.9, 3.10, 5.5 and the supplier contracts.
- C02 — partly repaired: `### From Mathlib` and the sections of the three roadmaps consumed by 3.12 are now in the contracts; SiegelWeilAndRallisFormulasOnUnitaryGroups and IntegralRepresentationsOfGeneralLinearGroups are still absent (C01 above).
- N01 — not repaired: "Prove the presentation by bases: for every basis `y` of the source, …" still stands in the Conventions (N01 above).

## Verified sound

| Statement | Instances tried | Roadmap side | Library or supplier side | Result |
|---|---|---|---|---|
| Contract: `LinearMap.normDet u ^ 2 = LinearMap.det (adjoint u ∘ₗ u)`, and it is the Gram determinant of the images of an orthonormal basis | `u: ℂ→ℂ²`, `1↦(1,1)`; `u: ℂ²→ℂ`, `(x,y)↦x`; source `0` | `u*u=(2)`, det `2`; Gram of `(1,1)` is `(2)`; `u*u=diag(1,0)`, det `0`, Gram `(1,0;0,0)` det `0`; empty det `1` | `normDet_sq [FiniteDimensional 𝕜 V]`: `↑(normDet²)=(adjoint∘ₗf).det`; `normDet_sq_eq_det_gram (b : OrthonormalBasis)`: `=(Matrix.gram 𝕜 (f <| b ·)).det` | agrees: `2=2=2`, `0=0=0`, `1=1` |
| Contract: `MeasureTheory.integral_integral_swap` for an integrable function on a product of s-finite spaces | `f=(x²−y²)/(x²+y²)²` on `(0,1)²` (not integrable); `f=xy` on `(0,1)²` | integrability is stated in the contract; without it the iterated integrals are `π/4` and `−π/4`; with it `1/4=1/4` | hypothesis `Integrable (uncurry f) (μ.prod ν)`, `[SFinite μ] [SFinite ν]` | agrees; the hypothesis stated is the one needed |
| Contract paragraph for the three family roadmaps (25 sections), against the cited READMEs and against the *Needs:* lines here | each section number opened; each searched in this README | every section is cited in a layer (for example §8.9 in 3.2, §9.3 in 2.1, §5.4 in 5.5, §6.6 in 5.11, §8.5 in 1.2) | titles agree with the glosses: WRBSD §6.7 (a) twist, (b) stabiliser, (c) sums; AUGAMF §4.2 defines rapid decay; IRCCCG §7.6 reduction `K₀ → GL_n(𝒪_E/𝔪)` onto | agrees, 25 of 25 |
| 3.12 (statement the changed text cites, step 5) | the contract's "step 5 of the proof route of 3.12" | step 5 is "Exchange of integrals" (line 969), its *Needs* names the same declaration (line 1052) | as above | agrees |

The rows of the previous review, of `a182f34`, stand for every untouched statement.

- Change since `a182f34`: 27 inserted lines in `README.md`, all inside `## Exact supplier contracts`; no statement, layer, heading of a layer or Lean declaration changed. Against the merge base: one heading added (`### From Mathlib`), none removed, 6 layers kept.
- Library declarations opened at the pin (5): `LinearMap.normDet`, `LinearMap.normDet_sq`, `LinearMap.normDet_sq_eq_det_gram` (Mathlib/Analysis/InnerProductSpace/NormDet.lean), `Matrix.gram` (Mathlib/Analysis/InnerProductSpace/GramMatrix.lean), `MeasureTheory.integral_integral_swap` (Mathlib/MeasureTheory/Integral/Prod.lean).
- Cross-roadmap citations resolved at this head (34): WeilRepresentationsOnBanachSpacesOfData §§2.3, 3.1, 5.1, 5.2, 5.5, 6.1, 6.4, 6.6, 6.7, 6.8, 7.2, 7.3, 7.4, 8.9, 9.3; AdelicUnitaryGroupsAndAlgebraicModularForms §§3.5, 4.2, 4.3, 5.1, 5.2, 5.4, 6.6; IdelicReciprocityCountsAndCyclotomicClassGroups §§7.1, 7.6, 8.5; SiegelWeilAndRallisFormulasOnUnitaryGroups §§2.7, 4.4, 4.5, 5.1, 5.3, 6.8, 6.9; IntegralRepresentationsOfGeneralLinearGroups §§2.4, 3.1, 3.4 (counted by roadmap and section; two of the last group share a line).
- Source locators checked: none fall in the changed passages (the diff cites no source); the seeded sample's sections are untouched and stand as in the previous review.
- The description against this head: the paragraph on this roadmap was checked sentence by sentence (the route of 3.12 from 3.9; `κ` a limit that may be `0`, lines 926–992; four conditions on eight characters; `LinearMap.normDet u ^ 2`; 3.6, 3.9, 3.10, 5.5; the contracts naming Mathlib and the three roadmaps); "What does not change" holds for this folder (no section or lettered statement removed, no Lean declaration changed). No sentence is contradicted.
- Changes outside the folder: none outside the pull request's own ShortGRH folders. The family index changed since `a182f34` in one paragraph, which still says correctly that this roadmap has no comparison layer.
- Automatic checks: all passed. Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, no output. The file declares nothing (every headline is named in the docstring as not statable), so there is no signature to compare and no one-tactic probe to run.

Overlap check: read NormsOfThetaLiftsAndExchangeIdentities, ThetaLiftChainsAndTheSeesawIdentity, WeilRepresentationsOnBanachSpacesOfData, SiegelWeilAndRallisFormulasOnUnitaryGroups (this pull request) and ThetaLiftsForDefiniteUnitaryGroups (main); the change adds contracts only and shares no new object; the Gram determinant is Mathlib's `LinearMap.normDet`, cited. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 2 passages compared (the family paragraph and the Mathlib subsection of the contracts) with 2 texts (the docstrings of Mathlib's `NormDet.lean`; the headings of the three cited READMEs); none shared beyond section titles and "the determinant of the Gram matrix", which the mathematics forces. Largest share: ShortProof, 54 of about 75 source citations. The arrangement was not compared: the change adds, removes or reorders no layer.

Research link: Theorem C is the lower bound in the route of [ShortProof] (grh-lean, proof credited to Alpöge, 2026) to the Riemann hypothesis for Dirichlet L-functions; Layers 2 and 3 build on the Rallis inner product formula (Rallis 1984), the regularised Siegel–Weil formula (Kudla and Rallis 1994; Ichino 2004; Gan, Qiu and Takeda 2014) and Kudla's seesaw (1984). Rests on the README's Summary and References.

## Not verifiable

- The [ShortProof] declarations `New.Space.height_sum_le` and `New.Rows.inf_le_firstMinimum_sum`, named in the *Needs* of 3.12: the text of [ShortProof] held here is its repository README only (as in the previous review; untouched).
- Kudla (1984), Kudla and Rallis (1994) and Ichino (2004), named in the origin of 3.12 without locators: not among the texts held (untouched).
- The description beyond the point where the quoted copy is cut ("How it was checked") was not read.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof] (README References), an unpublished 2026 formal Lean proof (grh-lean, commit 72fead1), with 54 of about 75 source citations; the proof route of 3.12 is the roadmap's own derivation, with no refereed source.
