# Review of NeronModelsAndSemistableAbelianVarietiesPartII (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 71 lines changed since `e08abbd`: accepted, with no finding. The whole change is the generated `STATUS.md` and `PROGRESS.md` that the merge of `main` brought in; both are identical to `main`'s, and the README and `Suggested.lean` are as last reviewed (the pull request's own change to this folder is still the six citations of EllipticCurves §§3.2–3.3, which exist at this head and are unchanged). There are two small corrections and two format notes, all on untouched text and none blocking; one correction is new: the pinned Tau Ceti already proves the affine matrix classification that `Suggested.lean` states with `sorry`. Nothing is left for a human to decide.

## C01 — Untouched text: `Suggested.lean` states with `sorry` a theorem the pinned Tau Ceti proves, and declares a second copy of the library's `F2Model`

An implementer who takes `canonicalFiber_affineMatrixClassification` as a target has nothing to do: it is `Matrix.exists_affineDynkinType_of_mulVec_eq_zero` (`TauCeti/LinearAlgebra/RootSystem/AffineDynkinType/Classification.lean`), with the same hypotheses in the same order and the same conclusion. On a scratch copy the statement closes with `exact Matrix.exists_affineDynkinType_of_mulVec_eq_zero hsymm hdiag hoff hconn hpos hprim hnull`. Likewise the file's `F2Model` equals `TauCeti.F2Model` (`TauCeti/AlgebraicGeometry/EllipticCurve/BinaryModels.lean`) by `rfl`, and that file proves the equation-level classification of §§2.23–2.24 (`WeierstrassCurve.existsUnique_variableChange_smul_eq_F2Model`). The README still says, in §2.5 (line 3802), "This statement is `canonicalFiber_affineMatrixClassification` in `Suggested.lean`", and that the classification "is local work" (line 3805).

The smallest repair keeps every statement in the README: after the affine matrix classification of §2.5 add a line `*In Tau Ceti:* Matrix.exists_affineDynkinType_of_mulVec_eq_zero` (in code font) in place of the sentence at line 3802, and do the same for the model list and the orbit classification of §§2.23–2.24; drop the sorried restatement from `Suggested.lean` and state `genusOne_F2_classification` on `TauCeti.F2Model`. The scheme-level headline `genusOne_F2_classification` is not proved at the pin and stays. This can be a separate pull request: the change here does not touch these lines.

## C02 — Untouched text: the opening summary (README line 6) says the roadmap is built "following" Schröer's paper

The first paragraph of the summary says the roadmap classifies one family of rational elliptic surfaces over F₂ "following Schröer's paper *There is no Enriques surface over the integers*". A roadmap's organisation comes from what its final targets need; read literally, the sentence tells a reader that the plan is the paper's. It would read correctly as "…to classify one explicit family of rational elliptic surfaces over F₂, the family on which Schröer's proof that there is no Enriques surface over the integers rests." For a separate pull request: the change does not touch the sentence.

## N01 — Untouched text: the *Needs:* lines of §§2.17–2.21 (README lines 4101, 4119, 4137, 4155, 4173) still cite all of EllipticCurves Layer 3

The statements name EllipticCurves §3.3 and the point count they use is §3.2; citing "EllipticCurves §§3.2–3.3" would let these five targets start without §§3.4–3.6. The layer citation is correct as it stands.

## N02 — Untouched text: §2.3 (README line 3714) writes "EllipticCurves Layer4", without a space

The reduction-symbol type that §2.3 imports is in EllipticCurves §4.4, so the line could cite that section.

## Previous findings

- The previous report (at `e08abbd`) was an acceptance with no finding (no R01). Its small correction on "following Schröer's paper" (README line 6) and its two format notes (lines 4101–4173 and 3714) are on text this head leaves unchanged; they are repeated above as C02, N01 and N02.

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| Affine matrix classification of §2.5 (`canonicalFiber_affineMatrixClassification`), named in the changed status text as proved | `M = [[−2,2],[2,−2]]`, `m = (1,1)`; `ι` a single index; `m = (2,2)` | `M·m = (0,0)`, gcd 1: type Ã₁, marks (1,1). Single index: `−2·m ≠ 0`, hypothesis fails. `(2,2)`: gcd 2, excluded, as marks (1,1) require | Pass; closes by one `exact` with the pinned theorem (C01) |
| `F2Model` against `TauCeti.F2Model`, named in the changed status text | the five coefficient tuples | equal by `rfl` on a scratch copy; point counts 1, 2, 3, 4, 5 as computed in the previous review | Pass; duplicate definition (C01) |
| Changed citations of the pull request in this folder: EllipticCurves §3.3 (§§2.17–2.21) and §3.2 (scope paragraph) | headings at this head; diff of EllipticCurves README since `e08abbd` | §3.2 "The Frobenius trace" and §3.3 "The ordinary/supersingular dichotomy" present; the eleven changed hunks lie outside §§3.2–3.3 | Pass |

The rows for the untouched statements stand as in the previous review, of `e08abbd`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.17–2.21 (statement) | EllipticCurves §3.3 | yes, at this head | yes | unchanged since `e08abbd`; trace criterion for supersingularity |
| 2.17–2.21 (*Needs:*) | EllipticCurves Layer 3 | yes | yes | contains §§3.2–3.3 |
| scope paragraph | EllipticCurves §3.2 | yes, at this head | yes | values 1, −1, 0 at split node, nonsplit node, cusp |

- Change since `e08abbd`: `STATUS.md` and `PROGRESS.md` only (53 insertions, 18 deletions); both identical to the merge base `05dde72` and to `main`. Against `main` the folder differs by the same 12 README lines as before; `Suggested.lean`, `metadata.toml` and the pins are unchanged.
- Source locators checked against the text: 0 new. None of the 15 seeded targets lies in a changed passage (no README line changed); the README flags no locator as unverified.
- Library declarations opened at the pin: `Matrix.exists_affineDynkinType_of_mulVec_eq_zero` (`TauCeti/LinearAlgebra/RootSystem/AffineDynkinType/Classification.lean`), `TauCeti.F2Model` and `WeierstrassCurve.existsUnique_variableChange_smul_eq_F2Model` (`TauCeti/AlgebraicGeometry/EllipticCurve/BinaryModels.lean`); the last is the equation-level statement, not the scheme-level headline.
- Cross-roadmap citations resolved: the rows above; no citation found nowhere.
- Dependency check: `depcheck: 37 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarietiesPartII/Suggested.lean`: five `declaration uses sorry` warnings (lines 43, 53, 67, 83, 95), nothing else. One-tactic probe on a scratch copy: the statement at line 53 closes (C01).
- Automatic checks: all passed; the one note, a bare `import Mathlib`, is about form and is not raised.
- Record and the pull request's text: 7 layers at the merge base and at the head, no heading, item or declaration removed; the pull request's 104 changed files are README and `Suggested.lean` files under `TauCetiRoadmap/`. The description's sentence that citations naming a single section's object now name that section still covers this folder's change, and "EllipticCurves: 3 → 6" matches §§3.1–3.6. The other open pull request touching this folder changes only `metadata.toml` and merges cleanly.

Overlap check: read FunctionFieldArithmeticPartII, EllipticSurfacesAndUniruledness, SchemeAndStackFoundations; nothing shared with the changed passages. The Frobenius trace and the supersingular dichotomy are owned by EllipticCurves §§3.2–3.3 and are cited here.

Source independence: changed passages only; the 71 changed lines are generated status text citing no source, 0 passages to compare; largest share of the README's locators schroer; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap supplies the genus-one fibration theory and the classification over F₂ used in Schröer, *There is no Enriques surface over the integers* (arXiv:2004.07025v3, 2020); §§2.17–2.21 are that paper's Proposition 3.3. Rests on the README's summary and the source read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
