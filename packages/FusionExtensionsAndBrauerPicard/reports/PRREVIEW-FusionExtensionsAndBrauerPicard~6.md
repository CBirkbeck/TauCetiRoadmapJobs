# Review of FusionExtensionsAndBrauerPicard (pull request #4753 at 0c1ec71)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review of this head, and this round read the pull request's title and description against it. Both remarks of the previous report on the description are repaired, and its claims about suppliers, sections, pins and the Lean file hold at this head. There is no finding and one small correction (the description never says that the pull request adds a new roadmap, and its list of files omits `metadata.toml`); nothing blocks. Two facts are left for the human reviewers, as before.

## C01 — The description does not say that the pull request adds a new roadmap, and its file list omits `metadata.toml`.

A reader of "This revision changes README.md and Suggested.lean only in `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/`" takes the pull request for a revision of an existing roadmap touching two files. The roadmap is not on main: the pull request adds the folder, with three files, `README.md` (353 lines), `Suggested.lean` (23 lines) and `metadata.toml` (1 line, `topic = "math.QA"`). Text that would be right: "This pull request adds the new roadmap folder `TauCetiRoadmap/FusionExtensionsAndBrauerPicard/` (README.md, Suggested.lean, metadata.toml) and changes nothing outside it."

## Previous findings

- C01 — repaired: the description now reads "historical head `283ca4590f4e46d04169fc307fefb3534d478c2e` … passed" and, in the follow-up paragraph, "current-head CI passed" for `0c1ec71`; the two paragraphs agree.
- N01 — repaired: "its Tambara–Yamagami construction 3.1 is used without a reverse dependency"; the doubled word is gone.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.2 with 2.2, 3.1 (the "O3/O4 product/associator classification" of the description; [ENO] Theorem 1.3) | C = Vec with G arbitrary; G = C₂ | BrPic(Vec) = 1, Z_inv = 1, so H³(G,Z_inv) = H²(G,Z_inv) = 0; O₄ = 1 (Vec_G exists); torsor H³(G,k×). C₂: H³ = μ₂, order 2; H⁴ = k×/(k×)² = 1 | agrees with the first two worked examples and ENO line 120–125 | none |
| 4.2, Tambara–Yamagami (description: "construction 3.1 is used without a reverse dependency") | A = C₂, G = C₂ | swap module A⊕A* is induced, H^i = 0 for i > 0; H³(C₂,k×) = {±1} gives two τ with τ² = 1/2; FPdim m = √2, dimension 2 + 2 = 4 | agrees with the worked example; ConcreteFusionCategories 3.1 exists at its open head | none |
| `Suggested.lean` | elaboration | no declaration; no message, no `sorry`, no `set_option`; exit 0; SHA256 `acaa71ed…85d0e` as the description states | passes | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `0c1ec71`.

- Source locators checked against the text: 1 in ENO (Theorem 1.3 at ENO lines 120–125: triples (c, M, α), torsors over H² and H³, obstructions in H³ and H⁴); none in DN.
- Library declarations opened at the pin: none (the file declares nothing; no library name changed).
- Cross-roadmap citations resolved: the four open suppliers the description names exist under those numbers as new roadmaps (TensorMoritaAndCentres, BraidedFusionAndModularData, TensorGroupActionsAndEquivariantization, ConcreteFusionCategories); CohomologyOfGroups is on main; ConcreteFusionCategories §§1.1–1.3 at its head are pointed-module classification and bimodule composition, §3.1 the Tambara–Yamagami construction, as the description says.
- Pins in the description checked: Lean `v4.36.0-rc2`, Tau Ceti `2fd255d`, Mathlib `1b1ccf4` agree with the toolchain file and the manifest.
- Dependency check: `depcheck: 48 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass on the worker's run; rerun here, the only line is that the roadmap is not in the merge order yet (placed after its last supplier; not a defect); `lake env lean` on the file prints nothing.
- No file changed outside the folder; the folder's diff since the previous review is empty.
- Seeded sample: no target falls in a changed passage (there is none); 3.2 and 4.2 were recomputed above because the description cites them.

Overlap check: read ConcreteFusionCategories, TensorGroupActionsAndEquivariantization, BraidedFusionAndModularData, TensorMoritaAndCentres, HopfBraidingAndDoubles, PresentationsOfMonoidalCategories, OcneanuRigidity, PivotalSpherical as in the previous review (no ownership statement changed; ConcreteFusionCategories reread at its head for 1.1–1.3 and 3.1–3.2); the obstruction-theoretic derivation of the Tambara–Yamagami classification is owned here (4.2) and ConcreteFusionCategories 3.2 keeps the direct classification; nothing else shared.

Source independence: changed passages only; none changed, 1 passage (3.2 against ENO Theorem 1.3) compared with 1 source, none shared beyond standard names; largest share ENO, 16 of 17 locator groups in the layers; contents not compared again (no layer added, removed or reordered; independent in the earlier review).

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
