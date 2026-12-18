# Review of EquivariantIntersectionTheory (pull request #6706 at 11ff040)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `9dacfd1`, and this round read the pull request's title and description against the head. Accepted: no finding; one small correction and no format note, not blocking. The correction is to the description: two roadmaps that reached main after this branch was cut, WeightedBlowUps and WeakFactorizationOfBirationalMaps, cite this roadmap and are not in its list of downstream consumers, so the sentence that the list names the roadmaps on main that cite it no longer holds. Nothing is left for a human to decide.

## C01 — The list of downstream consumers no longer names every roadmap on main that cites this one, as the description says it does

The description says of this roadmap: "its list of downstream consumers names the roadmaps on main that cite it". A reader takes the list in `TauCetiRoadmap/EquivariantIntersectionTheory/README.md` (under `## Downstream consumers`, line 562) as complete at the merge. It names seven roadmaps. On main, nine READMEs cite this roadmap: the seven, and two that were merged after this branch's merge base and that the branch does not contain. WeightedBlowUps has a supplier contract `### From TauCetiRoadmap.EquivariantIntersectionTheory` listing Conventions items 2–3 and §§0.3, 1.1 and 1.4, and its Layer 2 Examples cite §3.2 for `M_{1,1}`; WeakFactorizationOfBirationalMaps has a contract of the same heading listing Conventions item 2.

The smallest change is either of two. Add to the consumers sentence "WeightedBlowUps, Conventions 2–3 and §§0.3, 1.1, 1.4 and 3.2; WeakFactorizationOfBirationalMaps, Convention 2", which makes the description true as it stands. Or leave the README and let the description say that the list names the seven roadmaps that cited it when the branch was cut.

## Previous findings

- R01 — repaired: no §1.5 at this head; the consumers sentence reads "ProjectiveModelsAndPeriodBoundsOnShimuraVarieties, §1.1". Unchanged since the previous review, which had already recorded the repair.

The previous report raised no other finding, no small correction and no format note against `9dacfd1`.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Record line of 0.5, `TauCeti.homogeneousUnitDegrees_awayGrading_depressedDiscr`, which the description cites | pinned statement; `m = 2`; `m = 3`; char 3 | pin: domain, `2 ≠ 0`, `m` a unit, `2 ≤ m`, group `zmultiples (m(m−1))`. `m = 2`: `Δ = −4a₂`, units `c a₂ⁿ`, degrees `2ℤ`. `m = 3`: weight `6 = 3·2`. Char 3, `m = 3`: excluded | description and README agree with the pin | none |
| Description: "its list … names the roadmaps on main that cite it" | READMEs on main containing the roadmap's name | 9 on main; 7 in the list; missing WeightedBlowUps (14 mentions) and WeakFactorizationOfBirationalMaps (2), both absent at the merge base | sentence out of date | C01 |
| Description: "`Suggested.lean` states no theorem any more" | head file | namespace body empty; 15 declarations of the merge base removed; elaborates with no message | holds | none |
| Description: "Each item of its Layer 0 names the Tau Ceti declarations that prove it" | 0.1–0.5 at head | five `*In Tau Ceti:*` lines, one per item, 7 + 3 + 4 + 3 + 8 names | holds | none |
| Description: §1.5 left out "with the lines that go with it"; ProjectiveModels… "cites only §1.1" | head README; that roadmap on main | no §1.5, Alper or Drezet–Narasimhan at head; on main §9.1 cites §1.1, and its ownership paragraph names Layer 1 for linearised sheaves | holds | none |
| Description: "The text of the 19 files"; "45 sections"; "eight roadmaps"; "seven `Suggested.lean` files" | diff against main | 19 files changed; 31+3+3+2+2+2+1+1 = 45 over 8 roadmaps; 7 Lean files changed | holds | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `9dacfd1`.

No section changed since `9dacfd1`, so no changed section cites another roadmap and the table of supplier citations has no row.

- Source locators checked against the text: 0. No passage changed; the fifteen targets of the seeded sample all lie in untouched text.
- Library declarations opened at the pin: 1, `TauCeti.homogeneousUnitDegrees_awayGrading_depressedDiscr` in `TauCeti/RingTheory/Polynomial/Resultant/GenericDepressed/Units.lean`. The pins did not change since `9dacfd1`.
- Cross-roadmap citations resolved: the nine roadmaps on main that cite this one, each read at its citing sentences; seven match the consumers list entry by entry.
- Dependency check, verbatim: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`.
- Automatic checks at this head: all pass. Elaboration of `Suggested.lean`: no error and no warning (it declares nothing). One-tactic probe: nothing to probe.
- Record check against the merge base: no heading removed or added, no layer removed, retitled or added.
- Changes outside the pull request's own folders: none.

Overlap check: read VirtualFundamentalClassPartII, VirtualFundamentalClass and WeightedBlowUps on main, and MotivicStructuresInModuliOfCurves and SchemeAndStackFoundations; nothing shared. WeightedBlowUps cites this roadmap's Conventions and §§0.3, 1.1, 1.4 and 3.2 and owns none of them. The other open pull request that conflicts with this one in both files of the folder is the one this part is split from, and the description states that whichever merges second is rebased on the first.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared with 0 sources. Largest share: Edidin–Graham 1998, 9 of about 29 source mentions in the layers, as in the previous review. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layers 2–3 build the equivariant Chow groups of Edidin–Graham 1998, which Arsie–Vistoli 2004 and Edidin–Hu use for stacks of hyperelliptic curves, and recover `Pic M_{1,1} = ℤ/12` (Mumford 1965; Fulton–Olsson 2010). This rests on the README and its sources.

Scope: mainstream mathematics — the revision adds no section, target or source. Headlines: Edidin–Graham, Invent. Math. 131 (1998); Fulton–Olsson, Algebra Number Theory 4 (2010), verified on the publisher's page; the others from the README's references and the arXiv texts. §3.4 for odd `n`, on main, is the roadmap's own computation.

## Not verifiable

- The journal data of Edidin–Graham 1998, Totaro 1999 and Arsie–Vistoli 2004 were not read on a publisher's page: the arXiv records give no journal reference (Arsie–Vistoli's says "to appear in Compositio Mathematica", Totaro's text carries the series title), and the publisher's page for Edidin–Graham asks for a login.

## Source issues

- none

## For the human reviewers

- none
