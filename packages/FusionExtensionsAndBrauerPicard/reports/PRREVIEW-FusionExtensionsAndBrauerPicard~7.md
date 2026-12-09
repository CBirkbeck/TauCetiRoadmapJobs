# Review of FusionExtensionsAndBrauerPicard (pull request #4753 at 0c1ec71)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review of this head, and this round read the pull request's title and description, as they now stand, against it. The one remark of the previous report is repaired, and every statement of the description that can be checked against the head (new roadmap, three files, suppliers and their sections, pins, file hash, an empty Lean namespace) holds. There is no finding, no small correction and no format note; two facts are left for the human reviewers, as before.

## Previous findings

- C01 — repaired: the description now reads "This pull request adds the new roadmap folder `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/` (README.md, Suggested.lean, metadata.toml) and changes nothing outside it."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.2, `BrPic(Vec_A)≅O(A⊕A*,q)` (the description's "hyperbolic Lagrangian correspondence"; [ENO] Corollary 1.2) | A = C₂ | q(a,χ)=χ(a) on C₂²: values 1, 1, 1, −1; isometries fix (1,1), may swap the other two: order 2. Lagrangians: 2 = number of indecomposable Vec_{C₂}-modules | agrees; bicharacter of q is alternating here, so q is needed, as the README says | none |
| 4.2, Tambara–Yamagami (description: "construction 3.1 is used without a reverse dependency") | A = C₂, G = C₂ | swap module A⊕A* induced, so H^i = 0 for i > 0; H³(C₂,k×) = {±1}: two τ with τ² = 1/2; dimension 2 + (√2)² = 4 | agrees with the worked example; ConcreteFusionCategories 3.1 exists at its open head | none |
| `Suggested.lean` | elaboration | no declaration; no message, no `sorry`, no `set_option`; exit 0; SHA256 `acaa71ed…85d0e` as the description states | passes | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `0c1ec71`.

- Source locators checked against the text: 1 in ENO (Corollary 1.2 at ENO line 99–102: BrPic of Vec_A is the group of automorphisms of A⊕A* preserving the hyperbolic form); none in DN.
- Library declarations opened at the pin: none (the file declares nothing).
- Cross-roadmap citations resolved: the four open suppliers named in the description exist under those numbers as new roadmaps, and the sections the README and description cite exist at their heads (TensorMoritaAndCentres 0.1–0.2, 1.1–1.2, 2.1–2.2, 3.1–3.2; BraidedFusionAndModularData 0.1–0.2, 1.2; TensorGroupActionsAndEquivariantization 0.1, 1.3, 3.1–3.2; ConcreteFusionCategories 0.1–0.2, 1.1–1.3, 2.1–2.2, 3.1–3.2); CohomologyOfGroups 1.4 and 6.1 are on main.
- Description against the head: adds a new folder with README.md, Suggested.lean and metadata.toml, nothing outside it (confirmed by the diff against main); pins Lean `v4.36.0-rc2`, Tau Ceti `2fd255d`, Mathlib `1b1ccf4` agree with the toolchain file and the manifest; "categorical 2-group" and "categorical 1-group truncation" are the README's terms (title, 0.2, 1.1).
- Dependency check: `depcheck: 48 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on the worker's run; rerun here against the default order, the only line is that the roadmap is not in that order yet (not a defect; the candidate order lists it after its suppliers); `lake env lean` on the file prints nothing.
- No file changed outside the folder; the folder's diff since the previous review is empty.
- Seeded sample: no target falls in a changed passage (there is none); 1.2 and 4.2 were recomputed above because the description cites them.

Overlap check: read ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, BraidedFusionAndModularData, TensorMoritaAndCentres, HopfBraidingAndDoubles, PresentationsOfMonoidalCategories, OcneanuRigidity, PivotalSpherical as in the previous reviews (no ownership statement changed; the section lists of the four suppliers reread at their heads); the obstruction-theoretic derivation of the Tambara–Yamagami classification is owned here (4.2) and ConcreteFusionCategories 3.2 keeps the direct classification; nothing else shared.

Source independence: changed passages only; none changed, 1 passage (1.2 against ENO Corollary 1.2) compared with 1 source, none shared beyond the formula and standard names; largest share ENO, 16 of 17 locator groups in the layers; contents not compared again (no layer added, removed or reordered; independent in the earlier review).

Research link: The headline targets are Theorems 1.1 and 1.3 of Etingof–Nikshych–Ostrik (2010), with the Picard case proved by Davydov–Nikshych (2012 preprint); [ENO] Example 9.4 uses them to rederive the Tambara–Yamagami classification. Rests on the README's sources and the two texts read.

## Not verifiable

- The numbering of the published versions (Quantum Topol. 1 (2010) for [ENO]; Algebra Number Theory 7 (2013) for [DN]): only the arXiv versions were read.
- The original Tambara–Yamagami paper: not read.
- The description's statements about hosted CI runs and the remote validation: no network check was made; they change nothing in the folder.
- Ownership against open pull requests was checked through the closest open roadmaps only; other open roadmaps were not read in full.

## Source issues

- none

## For the human reviewers

- Scope and sources: all but one locator group in the layers is to one article, [ENO] (Quantum Topol. 2010), whose two main theorems are the headlines; the other is to Davydov–Nikshych, cited as an arXiv preprint.
- Dependencies and authorship: four suppliers (TensorMoritaAndCentres, BraidedFusionAndModularData, TensorGroupActionsAndEquivariantization, ConcreteFusionCategories) are open pull requests by the same author; README lines 26–29 say the draft was developed with an AI system.
