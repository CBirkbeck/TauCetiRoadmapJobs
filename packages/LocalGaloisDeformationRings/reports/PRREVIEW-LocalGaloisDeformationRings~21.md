# Review of LocalGaloisDeformationRings (pull request #5289 at 39804a1)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of 0 changed lines since `4afc439`: the folder is unchanged, and this round read the pull request's title and description against this head. The title's count of 55, the counts of new units and of files, and every sentence about this folder agree with the change against the base. No finding, no small correction and no format note; the deferred finding on the global proof of 8.20 stands, and nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `4afc439`) had no finding, no small correction and no format note.

- The deferred finding on 8.20 that the previous report accounted for — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 6.36, first Check (cited by the description's table of new units) | `n=1`, `τ` trivial, `h=2`, Frobenius `(v+p)²`; `λ=(2)` and `λ=(1)` | elementary divisor exponent 2: equals `λ=(2)`, differs from `λ=(1)`; divisibility by `(v+p)` holds for both, so only the exact criterion separates them | Pass |
| 6.36, second Check | `n=2`, `λ_j=(1,0)`; `diag(v+p,1)`, `(v+p)·1₂` | determinants `(v+p)` and `(v+p)²`; Hodge types `(1,0)` and `(1,1)`; the first passes, the second fails | Pass |
| 6.37, Check | `h=1`, `h=0` | `λ^{1−h}` is `1` and `λ`; both give matrices in `M_n(𝒪^rig_Λ)`, so the condition is automatic | Pass |
| 8.20, the two weight normalisations | `n=2`, `λ_κ=(0,0)` | weights `1>0` with `HT(ε)=−1`; `−1<0` with `HT(ε)=+1`, as the section writes | Pass |

The diff since `4afc439` changes no statement. The rows of the previous reviews stand for the untouched statements as in the previous review, of `4afc439`.

No section of the folder changed, so no changed section cites another roadmap. The citations that the description's sentence on this folder names were resolved again:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | PadicPeriodRings §§6.1–6.3, 7.3 | yes, `### 6.1`, `### 6.2`, `### 6.3`, `### 7.3` at this head | yes: invariant modules and comparison maps, functoriality, coefficients, comparison predicates | folder is in this pull request |
| 0.2 | NoncommutativeAndEquivariantIwasawa §F.6.4 | yes, `#### F.6.4 Potentially semistable periods and Weil realization`, on main | yes | |
| 0.4 | NoncommutativeAndEquivariantIwasawa §F.6.1 | yes, `#### F.6.1 Field Robba and étale realization`, on main | yes | |

- **The pull request's text against this head.** Title "Close 55": the bullets sum to 35+2+4+6+4+1+2+1 = 55 (the new bullet is the one on AutomorphicCongruences). "35 new units in 12 supplier roadmaps": the table sums to 11+6+3+3+2+1+2+1+1+3+1+1 = 35 in 12 rows. "24 README files": the change against the base has 24. `Suggested.lean` files: six changed, and the description names six (ModpRepresentationsOfGL2OverLocalFields, BreuilKisinModules, EnriquesSurfacesAndIntegralNonexistence, CstConjectureForDaggerVarieties, ProetaleCohomologyOfPAdicCurvesAndTowers, AutomorphicCongruences); the four it says declare nothing declare nothing, and the AutomorphicCongruences change is one docstring sentence.
- **This folder in the description.** The sentence on the *Needs:* lines of §§0.2 and 0.4 and the Dependencies of Layer 0 matches the three rewritten lines of the change against the base; the row "§§6.36, 6.37, §8.20 for LocalGaloisDeformationRingsPartII" matches the three added headings, and that roadmap's README cites §§6.36, 6.37 and 8.20 at this head. The remaining added lines (a Dependencies sentence, a downstream-consumers sentence, four reference entries) are covered by the description's sentence on entries added to suppliers' own lists. No heading is removed, no Lean declaration changes, and nothing outside the pull request's own roadmap folders changes against the base.
- **Record.** No layer or item of the README at the merge base is removed, retitled or renumbered.
- **Cross-roadmap citations resolved this round: 3** (the table above), and the three citations of this folder's new sections from LocalGaloisDeformationRingsPartII. Source locators checked against the text: 0 (no source line changed; none of the sampled targets lies in a changed passage).
- **Dependency check:** `depcheck: 29 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Automatic checks and elaboration:** the worker's checks all passed (one note on `import Mathlib`, not a remark); `lake env lean` on the unchanged `Suggested.lean` gives three `sorry` warnings (lines 64, 103, 124) and nothing else. The one-tactic probe, the signature comparison and the downstream-use check were not repeated: no declaration changed.
- **Library declarations opened this round: 0** (no statement changed). The two names a search of the pinned libraries does not find, `GaloisRep.carayol_conj_of_trace_eq` and `Reduction.finite_classes`, are targets of ArithmeticGaloisRepresentations §5.10 and AdelicAlgebraicGroups §3.4, declared in those roadmaps' `Suggested.lean` on main.

Overlap check: read PotentialAutomorphyInfrastructurePartII, LocalGaloisDeformationRingsPartII, GlobalGaloisDeformations, GL2ModularityLifting, PotentialModularityAndCompatibleSystems as the previous review did; Kisin modules with tame descent and the monodromy criterion are owned here (6.9, 6.36, 6.37) and consumed by LocalGaloisDeformationRingsPartII; the global inputs of 8.20 are PotentialAutomorphyInfrastructurePartII's (D01). No open pull request drops an id cited here, and none conflicts in this folder; the conflict with another open pull request lies in DeformationAndDerivedPatchingAlgebra's README, for which the description states what the second to merge keeps, and the id AlgebraicModuliForArithmeticGeometry §7.10.3, which two other open pull requests also add, belongs to that folder's review and is not cited here.

Source independence: changed passages only; the folder has no changed passage since `4afc439`, so 0 passages compared this round (the review of `463f53a` compared 4 passages with 3 sources, none shared); largest share of the added locators LLHLM23, 10 of 21; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap builds the local deformation rings used in modularity lifting and patching, after Kisin (2008) and Le–Le Hung–Levin–Morra (2023); the added sections feed Breuil–Herzig–Hu–Morra–Schraen's (2023) Gelfand–Kirillov dimension work through LocalGaloisDeformationRingsPartII. Rests on the README's summary and its source lines.

## Not verifiable

- The part of the pull request's description after the cut of the quoted copy (inside the table of declarations that are not closed): not read, outside this check.
- The description's count "13 consumer roadmaps" and its split "26 of the new units and 9 of statements main already had": not recounted; they concern the other folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- none
