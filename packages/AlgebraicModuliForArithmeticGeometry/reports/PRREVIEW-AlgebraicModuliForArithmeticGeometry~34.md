# Review of AlgebraicModuliForArithmeticGeometry (pull request #5289 at 96926fa)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `06d96a8` (0 lines), so this round read the pull request's title and description against the head. Everything they say about this roadmap holds: one new unit, §7.10.3, its hypothesis and route as described, its three new supplier sections of DeformationAndDerivedPatchingAlgebra now named, and no section removed or renumbered. The folder is accepted, with one small correction on the description (a second open pull request that adds its own §7.10.3 is not named) and one format note carried from the previous review, neither blocking; nothing is left for a human to decide.

## C01 — The description names one other pull request that adds a §7.10.3 to this roadmap; there are two

Whoever merges second has to renumber a unit and its citations, and the description tells them about one of the two collisions only. Its bullet on other open pull requests says "#4856 also adds a §7.10.3 and a §7.10.4 at the end of the same layer of AlgebraicModuliForArithmeticGeometry; whichever of the two merges second renumbers its unit and its citations." That is right for #4856 (at its head: §7.10.3 "Smooth charts through rational points" and §7.10.4 "Étale neighbourhoods of points of decent algebraic spaces"). But #3027 at its head also adds, after §7.10.2, a §7.10.3 "Relative representability of Picard sheaves along surjective proper morphisms", and its head conflicts with this one in this README. The description's list of shared folders does name #3027 for this folder, so the order is stated; what is missing is that the id collides. The sentence would be right as: "#4856 adds a §7.10.3 and a §7.10.4, and #3027 a §7.10.3, at the end of the same layer of AlgebraicModuliForArithmeticGeometry; each one that merges after another renumbers its unit and its citations" (here: EnriquesSurfacesAndIntegralNonexistence §§2.3 and 8.2 and the three list sentences of this README).

## N01 — Untouched text: in the *Needs:* line of §7.6a (README.md line 9333), Mathlib `AlgebraicGeometry.Scheme.Pullback` is a namespace (`Mathlib/AlgebraicGeometry/PullbackCarrier.lean`), not a declaration; "Mathlib's fibre products of schemes" would say what is used.

## Previous findings

The previous report (of `06d96a8`) had no finding R01, R02, …; its small correction and format notes are accounted for here.

- C01 there (the new supplier unstated in the description) — repaired: "Roadmaps cited for the first time by a supplier: … DeformationAndDerivedPatchingAlgebra §§1.10, 2.5 and 3.3 by AlgebraicModuliForArithmeticGeometry §7.10.3; none of them cites its supplier back."
- N01 there (another adder of §7.10.3 unstated) — partly repaired: "#4856 also adds a §7.10.3 and a §7.10.4 at the end of the same layer"; #3027, which adds a third §7.10.3, is not named. Written again as C01.
- N02 there (untouched text, a namespace cited as a declaration) — not repaired: carried as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| Description: §7.10.3 hypothesis is `dim Pic = h¹(O) − h²(O)`, EHS's `b₁/2` being `dim Pic` | curve of genus g; classical and supersingular Enriques; K3; abelian surface | g=g−0; 0=0−0 and 0=1−1; 0≠−1 (excluded, README Check agrees); 2≠2−1 (condition sufficient only); b₁=2·dim Pic in each | Description agrees with README §7.10.3; none |
| Description: route by a hull with h¹(O) variables and at most h²(O) relations, flat by DeformationAndDerivedPatchingAlgebra §3.3 | README route and *Needs:* of §7.10.3 | README: "power series ring … in h¹(O) variables modulo at most h²(O) relations", cites §§2.5, 3.3, and §7.3 for obstructions | Agrees; none |
| Description: Enriques consumer applies it with `b₁ = 0`, `h¹ = h²` | EnriquesSurfacesAndIntegralNonexistence §2.3 at this head | "apply … §7.10.3 with b₁=2(h¹(O)−h²(O))=0" | Agrees; none |
| Description: 35 new units in 12 suppliers, this roadmap one of them | sum of the table's rows | 11+6+3+3+2+1+2+1+1+3+1+1 = 35 over 12 rows; this folder: 1 heading added, 0 removed | Agrees; none |
| Description: files changed | diff against the merge base | 24 README files and 3 `Suggested.lean` (BreuilKisinModules, Enriques…, Modp…); this folder: README only, 18 insertions, 3 deletions | Agrees; none |
| Description: other adders of §7.10.3 | heads of #4856 and #3027 | #4856: §§7.10.3, 7.10.4; #3027: §7.10.3; `main`: ends at §7.10.2 | Short by #3027; C01 |

The rows for the statements of the folder stand as in the previous review, of `06d96a8`: no statement changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 (unchanged; resolved again at this head) | SchemeAndStackFoundations §§1.14a, 4.1, 4.4 | yes: "Artin's bootstrap and fppf descent of algebraic spaces", "Thickenings, formally smooth … the lifting criterion", "Versality, hulls and Schlessinger's theorem" | yes, as in the previous review | |
| §7.10.3 | DeformationAndDerivedPatchingAlgebra §§1.10, 2.5, 3.3 | yes: "Coefficient choices and residue extension", "Bounding equations of a hull", "Finite actions and flat fibres" | yes, as in the previous review; that README does not cite this roadmap | |
| §7.10.3 | AdicSpacesPartIII R2.1 (*adic-local-flatness-criterion*) | yes, under the R2.1 heading | yes | |

- **Changed passages:** none in the folder since `06d96a8`; the only file changed since then is the README of PadicDifferentialEquationsAndRigidCohomology, one of the pull request's own folders, and its diff does not mention this roadmap.
- **Seeded sample and locators:** no sampled target lies in a changed passage; no source locator needed checking again. The README flags no locator as unverified.
- **Library at the pins:** 1 declaration name opened, `AlgebraicGeometry.Scheme.Pullback`, a namespace in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean` (N01).
- **Cross-roadmap citations resolved at this head:** 7 sections of 3 suppliers (table above), and the 4 citations of §7.10.3 in EnriquesSurfacesAndIntegralNonexistence (§§2.3, 8.2 and its two lists).
- **Automatic checks and elaboration:** every automatic check of the worker passed (one note of form on `import Mathlib`). A run of the checks that is not told which folders are the pull request's own counts their 21 files as changes outside the folder; they are the pull request's own roadmaps, not a defect. The dependency check prints `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.
- **Record:** against the merge base no heading is removed and one is added (§7.10.3, after §7.10.2); all 9 layers keep their ids and titles; no Lean declaration changes.
- **Pull request text:** title and full description read at the live body (the quoted copy is cut); the table row, the bullet "§7.10.3 against its source", the first-time-supplier bullet and the counts above agree with this head. The count of 13 consumer roadmaps and the statements about the other folders were not checked here; each folder has its own review.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII, ResolutionOfSingularitiesCharacteristicZero and DeformationAndDerivedPatchingAlgebra as in the previous review; nothing shared beyond what is cited (Artin's bootstrap and smooth lifting owned by SchemeAndStackFoundations §§1.14a, 4.1; the bound on the relations of a hull owned by DeformationAndDerivedPatchingAlgebra §2.5). No open pull request drops an id this roadmap cites; #4856 and #3027 each add another §7.10.3 (C01), with subjects different from this one's.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared. As in the previous review: largest share of the change's locators EHS12, 1 of 1, none shared. Arrangement not compared: no layer is added, removed or reordered.

Research link: §7.10.3 is Proposition 4.2 of Ekedahl–Hyland–Shepherd-Barron (arXiv 1210.0342, 2012), which they apply in Corollary 4.3 to families of Enriques surfaces; EnriquesSurfacesAndIntegralNonexistence §§2.3 and 8.2 use it toward non-liftability of supersingular Enriques surfaces to W₂. Rests on the README and the EHS12 text.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
