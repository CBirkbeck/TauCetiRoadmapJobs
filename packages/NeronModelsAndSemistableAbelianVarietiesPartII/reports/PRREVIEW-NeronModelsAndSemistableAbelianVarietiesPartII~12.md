# Review of NeronModelsAndSemistableAbelianVarietiesPartII (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 90 lines changed since `70f8b4d`: accepted, with no finding. The change repairs both small corrections of the previous report: `Suggested.lean` no longer restates the affine matrix classification or declares its own `F2Model`, the README names the pinned Tau Ceti declarations on `*In Tau Ceti:*` lines with every statement kept, and the summary no longer says the roadmap follows Schröer's paper. All eighteen declarations named exist at the pin with the statements the README gives. Two format notes on untouched text remain, neither blocking; nothing is left for a human to decide.

## N01 — Untouched text: the *Needs:* lines of §§2.17–2.21 (README lines 4100, 4118, 4136, 4154, 4172) still cite all of EllipticCurves Layer 3

The statements name EllipticCurves §3.3 and the point count they use is §3.2; citing "EllipticCurves §§3.2–3.3" would let these five targets start without §§3.4–3.6. The layer citation is correct as it stands. For a separate pull request.

## N02 — Untouched text: §2.3 (README line 3713) writes "EllipticCurves Layer4", without a space

The reduction-symbol type that §2.3 imports is in EllipticCurves §4.4, so the line could cite that section. For a separate pull request.

## Previous findings

- The previous report (at `70f8b4d`) was an acceptance with no finding (no R01).
- C01 of that report — repaired: §2.5 now reads "*In Tau Ceti:* `Matrix.exists_affineDynkinType_of_mulVec_eq_zero`"; §§2.23–2.24 name the pinned declarations; `Suggested.lean` drops the restatement and its `F2Model`, and states `genusOne_F2_classification` on `TauCeti.F2Model`.
- C02 of that report — repaired: "…rational elliptic surfaces over F₂, the family on which Schröer's proof that there is no Enriques surface over the integers rests."
- N01 and N02 of that report — not repaired; the lines are not the pull request's text, and the notes are repeated above.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §2.5 affine matrix classification, now `*In Tau Ceti:* Matrix.exists_affineDynkinType_of_mulVec_eq_zero` | `M = [[−2,2],[2,−2]]`, `m = (1,1)`; single index; `m = (2,2)` | `M·m = 0`, gcd 1: Ã₁ with marks (1,1). Single index: `−2m ≠ 0`, hypothesis fails. gcd 2 excluded by `hprim`. Pinned hypotheses and conclusion equal the README's | Pass |
| §2.23 five models, `TauCeti.F2Model` | the five tuples against the pinned definition | (0,1,1,0,1), (1,1,0,1,0), (0,0,1,0,0), (1,0,0,1,0), (0,1,1,0,0) on both sides; pinned Δ = 1, count `i + 1` = 1..5, j = (0,1,0,1,0), as the README says | Pass |
| §2.24 count classifier, four names on its `*In Tau Ceti:*` line | cuspidal `y² = x³` (Δ = 0) against `y² + y = x³` | both have 3 points; pinned statements carry `[W.IsElliptic]`, so the cusp is excluded as the README requires; `variableChange_pointCount` has no ellipticity hypothesis, as "invariance of the equation count" needs | Pass |
| `genusOne_F2_classification` (changed: now on `TauCeti.F2Model`) | elaborated type; five models | `∃! i : Fin 5`, iso to `(TauCeti.F2Model i).projModel` over `Spec F₂`; five pairwise non-isomorphic classes by counts 1..5; no rational point assumed | Pass; not proved at the pin (pinned results are equation-level) |

The rows for the untouched statements stand as in the previous review, of `70f8b4d`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.17–2.21 (statement) | EllipticCurves §3.3 | yes, at this head | yes | unchanged since `70f8b4d` |
| 2.17–2.21 (*Needs:*) | EllipticCurves Layer 3 | yes | yes | contains §§3.2–3.3 (N01) |
| scope paragraph | EllipticCurves §3.2 | yes, at this head | yes | values 1, −1, 0 |
| 2.5 | SchemeAndStackFoundations Layer 5 | yes, at this head | yes | §5.10 has adjunction on surfaces, §5.9 the intersection pairing; *Needs:* line unchanged since `70f8b4d` |
| 2.5 | StableReduction Layer 1 | yes, on main | yes | §§1.3–1.4: normalization of nodal curves and dual graphs |
| 2.5 | StableReduction Layer 4 | yes, on main | yes | §4.3 states the negative semidefiniteness of the intersection form |
| 2.18 | EllipticCurves Layer 3 | yes, at this head | yes | the ordinary/supersingular comparison is its §3.3 (N01) |
| 2.19 | EllipticCurves Layer 3 | yes, at this head | yes | as 2.18 |
| 2.20 | EllipticCurves Layer 3 | yes, at this head | yes | as 2.18 |

- Change since `70f8b4d`: README 46 lines, `Suggested.lean` 43 lines, `metadata.toml` one line (`core = true`, brought in by the merge of `main`; correct for a `math.AG` roadmap). No heading, layer or item removed; 7 layers at the merge base and at the head.
- Library declarations opened at the pin: 18. `Matrix.exists_affineDynkinType_of_mulVec_eq_zero` (`TauCeti/LinearAlgebra/RootSystem/AffineDynkinType/Classification.lean`); `WeierstrassCurve.variableChange_pointCount` (`TauCeti/AlgebraicGeometry/EllipticCurve/PointCount.lean`); the other sixteen in `TauCeti/AlgebraicGeometry/EllipticCurve/BinaryModels.lean`, each under the namespace the README writes.
- Source locators checked against the text: 0 new; no seeded target lies in a changed passage and the README flags no locator as unverified.
- Elaboration of `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarietiesPartII/Suggested.lean`: four `declaration uses sorry` warnings (lines 47, 57, 68, 80), nothing else. The four elaborated types keep every binder their README statements need.
- Dependency check: `depcheck: 119 roadmaps, 541 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed; the one note, a bare `import Mathlib`, is about form and is not raised.
- The pull request's text: the description's entry for this roadmap ("`Suggested.lean` drops the affine matrix classification, which the pin proves, and its own `F2Model` for `TauCeti.F2Model`. The summary says that Schröer's proof rests on the family classified…") matches the head; "91 READMEs and 15 `Suggested.lean` files" matches the diff against `main`. The other open pull request touching this folder merges cleanly.
- Filed text: none found.

Overlap check: read FunctionFieldArithmeticPartII, EllipticSurfacesAndUniruledness, SchemeAndStackFoundations; nothing shared with the changed passages. The five binary models and the affine matrix classification are the pinned Tau Ceti's and are named, not restated.

Source independence: changed passages only; 3 passages compared (the summary sentence, the two `*In Tau Ceti:*` lines and the module docstring) with 1 source (schroer), none shared; largest share of the README's locators schroer; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap supplies the genus-one fibration theory and the classification over F₂ used in Schröer, *There is no Enriques surface over the integers* (Annals of Mathematics 197, 2023; read as arXiv:2004.07025v3); §§2.17–2.21 are that paper's Proposition 3.3. Rests on the README's summary and the source read.

Scope: mainstream mathematics — algebraic geometry; headline targets from Schröer, Annals of Mathematics 197 (2023), 1–63 (venue verified in Crossref, DOI 10.4007/annals.2023.197.1.1), and Ferrand, Bulletin de la SMF 131 (2003), as the README's reference list gives it; no source is the pull request author's; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made, so the kinds in the pull request's record file are not assessed here. Run by hand, the repository's own check reports 2468 sections of 86 roadmaps, 0 unclassified and 0 problems with the record files.

## Source issues

- none

## For the human reviewers

- none
