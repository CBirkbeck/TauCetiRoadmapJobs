# Review of AlgebraicModuliForArithmeticGeometry (pull request #5289 at 1e7b061)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `26362ff` (0 lines), so this round read the pull request's title and description, as they stand now, against the head. Everything they say about this roadmap holds: the new §7.10.3, its hypothesis and route, its suppliers, its consumer, and the two other pull requests that add a §7.10.3. The folder is accepted, with no small correction and one format note carried from the previous review, which does not block; nothing is left for a human to decide.

## N01 — Untouched text: in the *Needs:* line of §7.6a (README.md line 9333), Mathlib `AlgebraicGeometry.Scheme.Pullback` is a namespace (`Mathlib/AlgebraicGeometry/PullbackCarrier.lean`), not a declaration; "Mathlib's fibre products of schemes" would say what is used.

## Previous findings

The previous report (of `26362ff`) had no finding R01, R02, … and no small correction; its format note is accounted for here.

- N01 there (untouched text, a namespace cited as a declaration) — not repaired: carried as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| Description: §7.10.3 hypothesis is `dim Pic = h¹(O) − h²(O)`, EHS's `b₁/2` being `dim Pic` | curve of genus g; classical and supersingular Enriques; K3; abelian surface | g=g−0; 0=0−0 and 0=1−1; 0≠−1 (excluded, README Check agrees); 2≠2−1 (condition sufficient only) | Description agrees with README §7.10.3; none |
| Description: hull with h¹(O) variables, at most h²(O) relations, flat by DeformationAndDerivedPatchingAlgebra §3.3 | README route and *Needs:* of §7.10.3 at this head | README cites §7.3 for obstructions, §§2.5 and 3.3 of the supplier; headings "Bounding equations of a hull", "Finite actions and flat fibres" present | Agrees; none |
| Description: Enriques consumer applies it with `b₁ = 0`, `h¹ = h²` | EnriquesSurfacesAndIntegralNonexistence §§2.3, 8.2 at this head | §8.2: "Use b₁=0 and h¹(O_Y)=h²(O_Y)"; §2.3 applies the quotient part of §7.10.3 | Agrees; none |
| Title: 47 declarations closed | sum of the description's bullets | 33 citations + 2 stated in consumer + 2 settled + 5 (CstConjectureForDaggerVarieties) + 4 (ModpRepresentationsOfGL2OverLocalFields) + 1 (ModularityAndLanglandsExtensionsPartII) = 47 | Agrees; none |
| Description: 35 new units in 12 suppliers, this roadmap one of them | sum of the table's rows | 11+6+3+3+2+1+2+1+1+3+1+1 = 35 over 12 rows; this folder: 1 heading added, 0 removed | Agrees; none |
| Description: files changed | diff against the merge base | 29 files: 24 README and 5 `Suggested.lean` (BreuilKisinModules, CstConjecture…, Enriques…, Modp…, ProetaleCohomology…), all five named; this folder: README only, 18 insertions, 3 deletions | Agrees; none |
| Description: other adders of §7.10.3 | heads of #4856 (`6844336`) and #3027 (`a4a420e`), both open | #4856: §7.10.3 "Smooth charts through rational points", §7.10.4; #3027: §7.10.3 "Relative representability of Picard sheaves…"; both named, renumbering stated | Agrees; none |
| Description: DeformationAndDerivedPatchingAlgebra cited for the first time, not citing back | README at the merge base and the supplier at this head | 0 mentions of the supplier at the merge base; 0 mentions of this roadmap in the supplier's README | Agrees; none |

The rows for the statements of the folder stand as in the previous review, of `26362ff`: no statement changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 (unchanged; resolved again at this head) | SchemeAndStackFoundations §§1.14a, 4.1, 4.4 | yes: "Artin's bootstrap and fppf descent of algebraic spaces", "Thickenings, formally smooth … the lifting criterion", "Versality, hulls and Schlessinger's theorem" | yes, as in the previous review | |
| §7.10.3 | DeformationAndDerivedPatchingAlgebra §§1.10, 2.5, 3.3 | yes: "Coefficient choices and residue extension", "Bounding equations of a hull", "Finite actions and flat fibres" | yes, as in the previous review | that folder did not change since `26362ff` |
| §7.10.3 | AdicSpacesPartIII R2.1 (*adic-local-flatness-criterion*) | yes: "Flatness from flatness modulo powers of an ideal" | yes | |

- **Changed passages:** none in the folder since `26362ff`. Eleven files of ten other folders of the pull request changed since then; the only lines of their diff that name this roadmap's family cite AlgebraicModuliForArithmeticGeometryPartII §4.6, not this roadmap.
- **Seeded sample and locators:** no sampled target lies in a changed passage; no source locator needed checking again. The README flags no locator as unverified.
- **Library at the pins:** 1 declaration name, `AlgebraicGeometry.Scheme.Pullback`, a namespace in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean` (N01).
- **Cross-roadmap citations resolved at this head:** 7 sections of 3 suppliers (table above), and the citations of §7.10.3 in EnriquesSurfacesAndIntegralNonexistence (§§2.3, 8.2 and its lists).
- **Automatic checks and elaboration:** every automatic check of the worker passed (one note of form on `import Mathlib`). The dependency check prints `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.
- **Record:** against the merge base no heading is removed and one is added (§7.10.3, after §7.10.2); all 9 layers keep their ids and titles; no Lean declaration changes. Nothing outside `TauCetiRoadmap/` changes.
- **Pull request text:** title and full description read at the live body (the quoted copy is cut): the table row, the bullet "§7.10.3 against its source", the first-time-supplier bullet, the bullet on other open pull requests, the shared-folder line and the counts above agree with this head. The statements about the other folders were not checked here; each folder has its own review.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII, ResolutionOfSingularitiesCharacteristicZero and DeformationAndDerivedPatchingAlgebra as in the previous review; nothing shared beyond what is cited (Artin's bootstrap and smooth lifting owned by SchemeAndStackFoundations §§1.14a, 4.1; the bound on the relations of a hull owned by DeformationAndDerivedPatchingAlgebra §2.5). No open pull request drops an id this roadmap cites; #4856 and #3027 each add another §7.10.3, with subjects different from this one's, and the description says that whichever merges after another renumbers its unit and its citations.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared. As in the previous review: largest share of the change's locators EHS12, 1 of 1, none shared. Arrangement not compared: no layer is added, removed or reordered.

Research link: §7.10.3 is Proposition 4.2 of Ekedahl–Hyland–Shepherd-Barron (arXiv 1210.0342, 2012), which they apply in Corollary 4.3 to families of Enriques surfaces; EnriquesSurfacesAndIntegralNonexistence §§2.3 and 8.2 use it toward non-liftability of supersingular Enriques surfaces to W₂. Rests on the README and the EHS12 text.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
