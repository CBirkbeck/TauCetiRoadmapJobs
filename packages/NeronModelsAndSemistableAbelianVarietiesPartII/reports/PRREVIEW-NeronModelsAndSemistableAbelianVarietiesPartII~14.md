# Review of NeronModelsAndSemistableAbelianVarietiesPartII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: the README and Lean statements are unchanged since the previous accepted review. The 76 changed lines belong to generated progress files inherited from main, and the checks at the new pin pass. There are no findings or small corrections; two previous format notes remain on untouched text. No new question requires a human decision; fingerprint classifications remain unverified.

## N01 — Untouched text: the Needs lines of §§2.17–2.21 cite all of EllipticCurves Layer 3

In `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarietiesPartII/README.md`, lines 4100, 4118, 4136, 4154 and 4172, the layer citation remains correct. EllipticCurves §§3.2–3.3, as numbered in this PR, would identify the point-count and ordinary/supersingular inputs more precisely. These unchanged Needs lines are for a separate pull request.

## N02 — Untouched text: §2.3 writes “EllipticCurves Layer4” without a space

In `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarietiesPartII/README.md`, line 3713, the symbol type is supplied by EllipticCurves §4.4, which the sentence could cite. This unchanged sentence is for a separate pull request.

## Previous findings

- The report at `5ec944d` had no R findings or small corrections.
- N01 — not repaired: §§2.17–2.21 retain “EllipticCurves Layer 3”; these Needs lines remain unchanged from the merge base.
- N02 — not repaired: §2.3 retains “EllipticCurves Layer4”; the sentence remains unchanged from the merge base.

## Verified sound

| Statement | Instances tried | Computed left side | Computed right side | Result; change |
| --- | --- | --- | --- | --- |
| §2.5 affine matrix classification, cited by the PR description | Diagonal −2, off-diagonal 1; m=(1,1,1), then (2,1,1) | M(1,1,1)=(0,0,0); M(2,1,1)=(−2,1,1) | Negative affine A₂ Cartan matrix; marks (1,1,1), gcd 1 | Agrees; second vector fails nullity; none |
| §§2.22–2.23 five binary models, cited by the PR description | All four pairs (x,y) over F₂ for each coefficient tuple | Affine counts (0,1,2,3,4); one point at infinity each | Projective counts (1,2,3,4,5)=i+1 | Agrees; distinct counts separate models; none |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

- Incremental diff: 76 lines in STATUS.md and PROGRESS.md only; both equal main. README and Suggested.lean are unchanged. Tau Ceti's pin advanced from `f98bd9c` to `9843f4f`; Mathlib's pin is unchanged.
- Base diff and PR text: 58 README lines and 43 Lean lines; seven layers retained, no heading removed, two Lean declarations removed in favour of pinned objects. The description states those removals and the summary revision. Its totals of 91 READMEs and 15 Lean files agree; all outside changes belong to the assigned folders or fingerprint record. Metadata retains `core = true`.
- Library declarations reopened: five, in `TauCeti/LinearAlgebra/RootSystem/AffineDynkinType/Classification.lean`, line 223, and `TauCeti/AlgebraicGeometry/EllipticCurve/BinaryModels.lean`, lines 165, 190, 215 and 271; the two removed declarations remain supplied at the new pin.
- Source locators newly checked: zero; no changed README passage intersects the seeded sample. Three supplier sections reopened for the notes: EllipticCurves §§3.2, 3.3 and 4.4 at this PR's head. No changed section requires a supplier-citation table.
- Automatic checks: all passed, including the targeted build, dependency, section and supplier-gap checks; none set aside. Independent dependency output: `depcheck: 167 roadmaps, 1170 edges, 0 problem(s)`.
- Independent section output: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Independent Lean elaboration succeeded with only four expected sorry warnings; the four supplied elaborated signatures retain the explicit hypotheses of the unchanged statements. No changed statement requires a padding probe.
- Filed text: none found.

Overlap check: read the main scopes of FunctionFieldArithmeticPartII, EllipticSurfacesAndUniruledness and SchemeAndStackFoundations; no new ownership overlap. The genus-one and degree-one surface constructions belong here and are consumed by EllipticSurfacesAndUniruledness; scheme foundations belong to SchemeAndStackFoundations and root-stack arithmetic to FunctionFieldArithmeticPartII. The replaced Lean objects belong to pinned Tau Ceti. No reported dropped id affects this folder; #6810 merges cleanly. The AdicSpacesPartII and ReductiveGroups id collisions belong to those folders' reviews and are already described in the PR.

Source independence: changed passages only; zero changed passages in the reviewed README and Lean file and zero new sources to compare. The largest locator share remains schroer; the previous wording assessment stands. No layer was added, removed or reordered, so the contents comparison was not repeated.

Research link: the roadmap supplies the genus-one fibration theory and the classification over F₂ used in Schröer, *There is no Enriques surface over the integers* (Annals of Mathematics 197, 2023; read as arXiv:2004.07025v3); §§2.17–2.21 are that paper's Proposition 3.3. Rests on the README's summary and the source read.

Scope: mainstream mathematics — algebraic geometry; headline targets from Schröer, Annals of Mathematics 197 (2023), 1–63 (venue verified in Crossref, DOI 10.4007/annals.2023.197.1.1), and Ferrand, Bulletin de la SMF 131 (2003), as the README's reference list gives it; no source is the pull request author's; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made; the classifications in the PR's fingerprint-change record were not assessed.

## Source issues

- none

## For the human reviewers

- none
