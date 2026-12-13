# Review of LocalGaloisDeformationRings (pull request #5289 at b9c2d6d)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review: the folder has not changed since `82c8fb4` (0 lines), and the round read the pull request's title and description against this head. What they say of this folder (the *Needs:* lines of §§0.2 and 0.4 and Layer 0's Dependencies, the new units §§6.36, 6.37 and 8.20 for LocalGaloisDeformationRingsPartII, no unit moved or renumbered) agrees with the head, and so do the counts in the title, the unit table and the list of files. No finding, no small correction and no format note; the deferred finding on the global proof of 8.20 stands, and nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `82c8fb4`) had no finding, no small correction and no format note.

- The deferred finding on 8.20 that the previous report accounted for — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 6.36 (named in the description's table of new units), minor criterion for `Y^{≤λ,τ}` | `n=1`, `λ=(1)`, Frobenius `(v+p)²`; `n=2`, `λ_j=(1,0)`, `diag(v+p,1)` and `(v+p)·1₂` | `(v+p)²/(v+p)=v+p`, constant term `p`, not a unit of `𝒪[[v]]`: fails `≤(1)`, passes `≤(2)`. `det diag=(v+p)·1` passes; `det=(v+p)²` fails. As the Checks say | Pass |
| 6.37 (same table), Check at `h≤1` | `h=1`, `h=0` | `h=1`: `λ^{1−h}=1`, matrices in `M_n(𝒪^rig_Λ)`. `h=0`: `λ·M_n⊆M_n`. So `N_𝔐` preserves `𝔐^rig` in both; agrees with the Check | Pass |
| Description: "35 new units in 12 supplier roadmaps"; title "52" | headings and bold unit labels added per supplier against the base | 11+6+3+3+2+1+2+1+1+3+1+1 = 35 units in 12 folders; 35+2+4+6+4+1 = 52 declarations settled, as the bullets sum | Pass |

The diff changes no statement. The rows of the previous review, of `82c8fb4`, stand for the untouched statements.

- **The pull request's text against this head (step 8).** Read: the title; the first bullet, in particular its sentence on LocalGaloisDeformationRings §§0.2 and 0.4 and Layer 0's Dependencies; the row "LocalGaloisDeformationRings | §§6.36, 6.37, §8.20 | LocalGaloisDeformationRingsPartII" of the table of new units; the sentence on non-consecutive identifiers; the count of files. At this head the folder's change against the base is 58 insertions and 3 deletions in `README.md`: the three deleted lines are the three lines the description names, each written again with the two suppliers added; three headings added (6.36, 6.37, 8.20), none removed; no Lean declaration changed. LocalGaloisDeformationRingsPartII cites §6.36 (its Layer 1 and Layer 4 dependencies), §6.37 (Layer 2 dependencies) and §8.20 (Layer 4 dependencies), and lists all three in its supplier contracts. The pull request changes 24 `README.md` files and 5 `Suggested.lean` files, the five the description names, and nothing outside `TauCetiRoadmap/`. No sentence is contradicted and no change of this folder is left unstated. The quoted description is cut inside "Declarations that are not closed"; what follows the cut was not read.
- **Changed passages.** None in the folder. The 11 files changed outside it since `82c8fb4` lie in other roadmap folders of the pull request, each with a review of its own; none is cited by a section of this README that those changes touch (this README cites, of them, PadicPeriodRings §§6.1–6.3 and 7.3, whose headings stand).
- **Seeded sample.** None of the sampled targets lies in a changed passage; source locators checked against the text this round: 0.
- **Cross-roadmap citations resolved (9):** the FiniteFlatGroupsAndIntegralPadicHodgeTheory sections that 6.36 and 6.37 need (§§R07.4.1, R07.4.2, R07.4.5, R07.4.6, R07.4.10, R07.4.14, R07.4.28, R07.4.36, R07.4.39) each have their heading at this head; that roadmap, PadicPeriodRings and NoncommutativeAndEquivariantIwasawa are earlier in the merge order.
- **Record.** No layer or item of the README at the merge base is removed, retitled or renumbered.
- **Dependency check:** `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Automatic checks and elaboration:** the worker's checks all passed (one note on `import Mathlib`, not a remark); `lake env lean` on the unchanged `Suggested.lean` gives three `sorry` warnings (lines 64, 103, 124) and nothing else. The one-tactic probe, the signature comparison and the downstream-use check were not repeated: no declaration changed.
- **Library declarations opened this round: 0** (no statement changed).

Overlap check: read PotentialAutomorphyInfrastructurePartII, LocalGaloisDeformationRingsPartII, GlobalGaloisDeformations, GL2ModularityLifting, PotentialModularityAndCompatibleSystems as the previous review did; Kisin modules with tame descent and the monodromy criterion are owned here (6.9, 6.36, 6.37) and consumed by LocalGaloisDeformationRingsPartII; the global inputs of 8.20 are PotentialAutomorphyInfrastructurePartII's (D01). No open pull request drops an id cited here; the open pull requests that touch this pull request's folders merge cleanly or conflict only in other folders (the description states the one with DeformationAndDerivedPatchingAlgebra); the id AlgebraicModuliForArithmeticGeometry §7.10.3, which two other open pull requests also add, belongs to that folder's review and is not cited here.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared this round (the review of `463f53a` compared 4 passages with 3 sources, none shared); largest share of the added locators LLHLM23, 10 of 21; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap builds the local deformation rings used in modularity lifting and patching, after Kisin (2008) and Le–Le Hung–Levin–Morra (2023); the added sections feed Breuil–Herzig–Hu–Morra–Schraen's (2023) Gelfand–Kirillov dimension work through LocalGaloisDeformationRingsPartII. Rests on the README's summary and its source lines.

## Not verifiable

- The part of the pull request's description after the cut of the quoted copy: not read, outside this check.

## Source issues

- none

## For the human reviewers

- none
