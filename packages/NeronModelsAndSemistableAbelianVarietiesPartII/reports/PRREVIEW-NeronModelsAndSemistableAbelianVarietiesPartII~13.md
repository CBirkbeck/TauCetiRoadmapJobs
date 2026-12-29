# Review of NeronModelsAndSemistableAbelianVarietiesPartII (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: the folder has no changes since the accepted review at `ff00df2`, and the present title and description accurately account for its changes against the base. There are no findings or small corrections; two format notes remain on untouched text and do not block acceptance. No new question requires a human decision; fingerprint classifications remain unverified because the head conflicts with the branch it merges into.

## N01 — Untouched text: the Needs lines of §§2.17–2.21 still cite all of EllipticCurves Layer 3

In `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarietiesPartII/README.md`, lines 4100, 4118, 4136, 4154 and 4172, the layer citation remains correct. Citing EllipticCurves §§3.2–3.3 would identify the point-count and ordinary/supersingular inputs more precisely. This is for a separate pull request.

## N02 — Untouched text: §2.3 writes “EllipticCurves Layer4” without a space

In `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarietiesPartII/README.md`, line 3713, the symbol type is supplied by EllipticCurves §4.4, which the sentence could cite. This is for a separate pull request.

## Previous findings

- The report at `ff00df2` had no R findings or small corrections.
- N01 — not repaired: §§2.17–2.21 retain “EllipticCurves Layer 3” in their Needs lines; these lines are unchanged from the merge base.
- N02 — not repaired: §2.3 retains “EllipticCurves Layer4”; this sentence is unchanged from the merge base.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result; change |
| --- | --- | --- | --- | --- |
| §2.5 affine matrix classification, named in the PR description | Diagonal −2, off-diagonal 1; m=(1,1,1), then (2,1,1) | M(1,1,1)=0; M(2,1,1)=(−2,1,1) | Negative affine A₂ Cartan matrix; marks (1,1,1), gcd 1 | Agrees; second vector fails nullity; none |
| §§2.22–2.23 native five models, named in the PR description | All four affine pairs over F₂, for each model | Affine counts (0,1,2,3,4), plus one infinity point | Projective counts (1,2,3,4,5) = i+1; distinct class indices | Agrees; none |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

- Incremental diff: 0 changed lines; library pins unchanged. Base diff: 58 README lines and 43 Lean lines; 0 headings changed, 2 Lean declarations removed, all 7 layers retained. Metadata retains `core = true`.
- PR text: its entry names the removal of `canonicalFiber_affineMatrixClassification`, replacement of the local `F2Model` by `TauCeti.F2Model`, and revised summary; all agree with the head. Its totals, 91 READMEs and 15 Lean files, agree with the base diff. Outside changes belong to the folders and fingerprint record assigned to this PR.
- Library declarations reopened: 5, in `TauCeti/LinearAlgebra/RootSystem/AffineDynkinType/Classification.lean`, line 223, and `TauCeti/AlgebraicGeometry/EllipticCurve/BinaryModels.lean`, lines 165, 190, 215 and 271. The two removals match these supplied objects.
- Source locators newly checked: 0; no changed passage intersects the seeded sample. Supplier sections reopened for the prior notes: EllipticCurves §§3.2, 3.3 and 4.4; all supply the stated inputs. No changed section requires a new supplier-citation table.
- Automatic checks at this head: all passed, including the targeted build, dependency, section and supplier-gap checks; none set aside. Independent dependency output: `depcheck: 168 roadmaps, 1155 edges, 0 problem(s)`.
- Independent section output: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Independent Lean elaboration succeeded with only 4 expected sorry warnings; the 4 supplied elaborated signatures retain the hypotheses of their unchanged README statements. No new statement requires a padding probe.
- Filed text: none found.

Overlap check: read the main scopes of FunctionFieldArithmeticPartII, EllipticSurfacesAndUniruledness and SchemeAndStackFoundations; no new ownership overlap. The genus-one and degree-one surface constructions remain this roadmap's, consumed by EllipticSurfacesAndUniruledness; scheme foundations belong to SchemeAndStackFoundations, root-stack arithmetic to FunctionFieldArithmeticPartII, and the two replaced Lean objects to pinned Tau Ceti. No overlap item changes this folder's citations or targets since `ff00df2`.

Source independence: changed passages only; 0 changed roadmap passages and 0 new sources to compare. The largest locator share remains schroer; the prior wording assessment stands. No layer was added, removed or reordered, so the contents comparison was not repeated.

Research link: the roadmap supplies the genus-one fibration theory and the classification over F₂ used in Schröer, *There is no Enriques surface over the integers* (Annals of Mathematics 197, 2023; read as arXiv:2004.07025v3); §§2.17–2.21 are that paper's Proposition 3.3. Rests on the README's summary and the source read.

Scope: mainstream mathematics — algebraic geometry; headline targets from Schröer, Annals of Mathematics 197 (2023), 1–63 (venue verified in Crossref, DOI 10.4007/annals.2023.197.1.1), and Ferrand, Bulletin de la SMF 131 (2003), as the README's reference list gives it; no source is the pull request author's; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made because the head conflicts with the branch it merges into; the classifications in the PR's fingerprint-change record were not assessed.

## Source issues

- none

## For the human reviewers

- none
