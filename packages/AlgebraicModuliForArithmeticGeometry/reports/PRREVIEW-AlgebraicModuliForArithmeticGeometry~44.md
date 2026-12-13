# Review of AlgebraicModuliForArithmeticGeometry (pull request #5289 at faf2a9e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4afc439` (0 lines), so this round reads the pull request's title and description against this head. Every sentence of the description about this folder agrees with the head: the folder still differs from `main` only by §7.10.3 and its three list lines, the counts of the title and the table hold, and the consumer's citations of §7.10.3 survive the changes made to EnriquesSurfacesAndIntegralNonexistence since. The folder is accepted, with one small correction to a sentence of the description and one format note carried from the previous review, neither blocking; nothing is left for a human to decide.

## C01 — In the description, "the new §7.10.3" reads as a section of AlgebraicModuliForArithmeticGeometryPartII, which has none

The bullet on citations in the consumer roadmaps says that EnriquesSurfacesAndIntegralNonexistence cites "AlgebraicModuliForArithmeticGeometryPartII §§0.3, 1.1, 1.3, 2.5, 3.7 and 4.8–4.10, with the new §7.10.3 for families, for numerical descent". A reader takes §7.10.3 for a section of the roadmap just named, and that README has no such section; the unit is §7.10.3 of AlgebraicModuliForArithmeticGeometry, as the table of new units and the consumer's own text (its §§2.3 and 8.2) say. The sentence also lists it among the nine statements "that `main` already had", which it is not.

Writing "with the new AlgebraicModuliForArithmeticGeometry §7.10.3 for families" would make the sentence say what the head shows.

## N01 — Untouched text: in the *Needs:* line of §7.6a (README.md line 9333), Mathlib `AlgebraicGeometry.Scheme.Pullback` is a namespace (`Mathlib/AlgebraicGeometry/PullbackCarrier.lean`), not a declaration; "Mathlib's fibre products of schemes" would say what is used.

## Previous findings

The previous report (of `4afc439`) had no finding R01, R02, … and no small correction; its format note is accounted for here.

- N01 there (untouched text, a namespace cited as a declaration) — not repaired: carried as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.3 (the statement the description cites): flatness of Pic when `dim Pic = h¹(O) − h²(O)` on geometric fibres | genus-g curve; K3; abelian surface; Enriques surfaces in characteristic 2 (classical, singular, supersingular) | curve: g = g − 0, holds. K3: 0 ≠ 0 − 1, excluded, and Pic not flat over ℂ[ε] at a non-extending L. Abelian surface: 2 ≠ 2 − 1, excluded (condition sufficient, not necessary). Enriques: 0 = 0 − 0, 0 = 1 − 1, 0 = 1 − 1 | True as stated; description's account (`b₁ = 0`, `h¹ = h²`, `dim Pic = 0`) agrees; none |
| §7.10.3 route: h¹ variables, at most h² relations, fibre dimension h¹ − h² | h¹ = h² = 1 (α₂ case); h² = 0 | `k[[t]]/(f)` of dimension 0 forces f ≠ 0, a nonzerodivisor: one relation, flat; h² = 0: power series ring, smooth | Regular-sequence step holds; none |
| Title: 54 declarations closed | sum of the description's bullets | 35 + 2 + 4 + 6 + 4 + 1 + 2 = 54 | Agrees; none |
| Description: 35 new units in 12 suppliers | rows of the table of new units | 11 + 6 + 3 + 3 + 2 + 1 + 2 + 1 + 1 + 3 + 1 + 1 = 35 over 12 rows; this folder's row: §7.10.3 for EnriquesSurfacesAndIntegralNonexistence | Agrees; none |
| Description: files changed | diff of the head against the merge base `66d1f26` | 24 `README.md`, 5 `Suggested.lean` (BreuilKisinModules, CstConjectureForDaggerVarieties, EnriquesSurfacesAndIntegralNonexistence, ModpRepresentationsOfGL2OverLocalFields, ProetaleCohomologyOfPAdicCurvesAndTowers); nothing outside `TauCetiRoadmap/` | Agrees; none |
| Description: this folder's change | diff of the folder against the merge base | README only, 18 insertions, 3 deletions: heading §7.10.3, one sentence each appended to Layer 7 Dependencies, Downstream consumers and the supplier contracts, one reference entry; 0 headings removed, 9 layers kept, no Lean declaration changed | Agrees; none |
| Description: DeformationAndDerivedPatchingAlgebra §§1.10, 2.5, 3.3 cited for the first time, not cited back | README at the merge base; supplier's README at this head | 0 occurrences of the supplier's name at the merge base; 0 occurrences of this roadmap's name in the supplier | Agrees; none |
| Description: other adders of §7.10.3 | heads of #4856 and #3027 | #4856: §7.10.3 "Smooth charts through rational points" and §7.10.4; #3027: §7.10.3 "Relative representability of Picard sheaves along surjective proper morphisms" | Agrees; none |
| Description: consumer cites "AlgebraicModuliForArithmeticGeometryPartII §§… with the new §7.10.3" | PartII README; consumer README | no §7.10.3 in PartII; consumer §§2.3 and 8.2 cite AlgebraicModuliForArithmeticGeometry §7.10.3 | Ambiguous sentence: C01 |

The rows for the other statements of the folder stand as in the previous review, of `4afc439`: no statement changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 (unchanged; resolved again) | SchemeAndStackFoundations §§1.14a, 4.1, 4.4 | yes: "Artin's bootstrap and fppf descent of algebraic spaces"; "Thickenings, formally smooth and étale morphisms, the lifting criterion…"; "Versality, hulls and Schlessinger's theorem" | yes: the bootstrap for the quotient, lifting a point through a smooth morphism, hulls | headings unchanged since `4afc439` |
| §7.10.3 | DeformationAndDerivedPatchingAlgebra §§1.10, 2.5, 3.3 | yes: "Coefficient choices and residue extension"; "Bounding equations of a hull"; "Finite actions and flat fibres" | yes, as in the previous review | supplier changed elsewhere in this pull request; these headings stand |
| §7.10.3 | AdicSpacesPartIII R2.1 (*adic-local-flatness-criterion*) | yes: labelled statement "Flatness from flatness modulo powers of an ideal" under R2.1 | yes | — |
| Downstream consumers (sentence on §7.10.3) | EnriquesSurfacesAndIntegralNonexistence §§2.3, 8.2 | yes: "Relative numerical invariants"; "Supersingular Enriques surfaces do not lift to W₂" | yes: §2.3 applies the quotient part to the open `Pic^τ`; §8.2 lists §7.10.3 in its *Needs:* | consumer README changed since `4afc439`; both citations remain |

- **Changed passages:** none in the folder (0 lines since `4afc439`); outside it, three READMEs and one `Suggested.lean` of other roadmaps of this pull request changed, of which only EnriquesSurfacesAndIntegralNonexistence bears on this folder (its citations of §7.10.3, checked above).
- **Seeded sample and locators:** no sampled target lies in a changed passage, and no source locator changed; none read again. The README flags no locator as unverified.
- **Library at the pins:** 1 declaration name opened, `AlgebraicGeometry.Scheme.Pullback`, a namespace in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean` (N01).
- **Cross-roadmap citations resolved at this head:** 7 sections of the 3 suppliers of §7.10.3 and 2 sections of its consumer.
- **Automatic checks and elaboration:** every automatic check of the worker passed (one note of form on `import Mathlib`, never a finding). The dependency check prints `depcheck: 35 roadmaps, 150 edges, 0 problem(s)`, with no UPWARD or CYCLE line. `Suggested.lean`, unchanged, elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else; it has no `set_option`.
- **Record:** against the merge base no heading is removed and one is added (§7.10.3); all 9 layers keep their ids and titles.
- **Pull request text:** title and full description read at the live body: the citations bullet (C01), the line on files changed, the table row, the note "§7.10.3 against its source", the bullet on first-time suppliers, the bullet on other open pull requests and the list of pull requests that change this folder (#4856, #3027, #5417) were each set against this head. Statements about the other folders were not checked here.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII, ResolutionOfSingularitiesCharacteristicZero and DeformationAndDerivedPatchingAlgebra as in the previous review; nothing shared beyond what is cited (Artin's bootstrap and smooth lifting owned by SchemeAndStackFoundations §§1.14a, 4.1; the bound on the relations of a hull owned by DeformationAndDerivedPatchingAlgebra §2.5). No open pull request drops an id this roadmap cites. #4856 and #3027 each add another §7.10.3, with subjects different from this one's, and their heads conflict with this one in the README: the second to merge renumbers its addition and its citations, as the description says.

Source independence: changed passages only; no passage of the folder changed, so 0 passages compared. As in the previous review: largest share of the change's locators EHS12, 1 of 1, none shared. Arrangement not compared: no layer is added, removed or reordered.

Research link: §7.10.3 is Proposition 4.2 of Ekedahl–Hyland–Shepherd-Barron (arXiv 1210.0342, 2012), which they apply in Corollary 4.3 to families of Enriques surfaces; EnriquesSurfacesAndIntegralNonexistence §§2.3 and 8.2 use it toward non-liftability of supersingular Enriques surfaces to W₂. Rests on the README and the EHS12 text.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
