# Review of LocalGaloisDeformationRings (pull request #5289 at 82c8fb4)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of the 6 lines changed since `a9e64ea`: the *Needs:* lines of 0.2 and 0.4 and Layer 0's Dependencies now name PadicPeriodRings §§6.1–6.3 and 7.3 and NoncommutativeAndEquivariantIwasawa §§F.6.1 and F.6.4, which repairs the one small correction of the previous review; the cited sections exist on main and at this head, state what 0.2 and 0.4 use, and lie earlier in the merge order. The pull request's title and description agree with this head, including the new sentence on these three lines. No finding, no small correction and no format note; the deferred finding on the global proof of 8.20 stands, and nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `a9e64ea`) had no finding; its one remark was a small correction.

- C01 — repaired: "*Needs:* the finite-flat targets listed above; PadicPeriodRings §§6.1–6.3 and 7.3; NoncommutativeAndEquivariantIwasawa §F.6.4; …" (0.2), "NoncommutativeAndEquivariantIwasawa §F.6.1" (0.4), and both in Layer 0's Dependencies. No new problem introduced.
- The deferred finding on 8.20 that the previous report accounted for — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 0.2, Check on `ℚ_p(1)`, against the newly cited NoncommutativeAndEquivariantIwasawa §F.6.4 and PadicPeriodRings §6.1 | `V=ℚ_p(r)`, `r=1`, covariant and contravariant | §F.6.4: `D_cris(ℚ_p(r))` has `φ=p^(−r)`, jump `−r`; at `r=1`: `p⁻¹`, `−1`. 0.2: `D_cris` reciprocal Frobenius, jump `−1`; `D*=D(V∨)=D(ℚ_p(−1))`: `φ=p`, jump `1`. Agree | Pass |
| 0.2, crystalline criterion `N=0`, against PadicPeriodRings §6.2 | Tate curve; split `ℚ_p⊕ℚ_p(1)` | §6.2: `D_cris=D_st^{N_p=0}`. Tate curve: `N_p≠0`, `N_p²=0`, so `dim D_cris=1<2`, not crystalline; split sum: `N_p=0`, `dim 2`. 0.2's Check says the same | Pass |
| 0.4, tangent dimension of `D_rig(E)`, against the supplier's Euler characteristic and §F.6.1's field realization | trivial rank-one module, `K=ℚ_p` and general finite `K` | `h⁰=1`, `h²=0` (dual is the cyclotomic twist, no invariants), `χ=−[K:ℚ_p]`, so `h¹=[K:ℚ_p]+1`; for `ℚ_p`: 2 = `dim Hom(G_{ℚ_p},E)`. README: `[K:ℚ_p]+1` | Pass |

The diff changes no statement. The rows of the previous review, of `a9e64ea`, stand for the untouched statements (6.36, 6.37, 8.20, the description's counts and the three headline declarations).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | PadicPeriodRings §§6.1–6.3 | yes, on main and at this head (headings 6.1, 6.2, 6.3) | yes: invariant functors `D_cris`, `D_st`, `D_dR` and comparison maps over a general base, tensor and dual maps, `D_cris=D_st^{N_p=0}`, topological coefficients | on main; this pull request's additions to that roadmap are §§5.7 and 7.5 only |
| 0.2 | PadicPeriodRings §7.3 | yes | yes: comparison-isomorphism predicates and coefficient independence | — |
| 0.2 | NoncommutativeAndEquivariantIwasawa §F.6.4 | yes, on main and at this head | yes: `D_pst`, filtered descent along a finite Galois semistabilizing extension, tensor and dual compatibilities, every `p` | folder untouched by this pull request |
| 0.4 | NoncommutativeAndEquivariantIwasawa §F.6.1 | yes | yes: field Robba rings and the étale realization for a `p`-adic field with a finite coefficient field | 0.4 uses it for `A=E` only, as its text says |
| Layer 0 Dependencies | the same four citations | yes | yes | agrees with the two *Needs:* lines |

- **The changed passages.** Three lines (the *Needs:* line of 0.2, that of 0.4, Layer 0's Dependencies); each new item repeats a citation the section's text already makes (0.2's opening paragraph; 0.4's first sentence). No statement, Check, source locator or Lean declaration changed.
- **The pull request's text against this head (step 8).** Read: the title; the whole first bullet, in particular its sentence on LocalGaloisDeformationRings §§0.2 and 0.4 and Layer 0's Dependencies; the row "LocalGaloisDeformationRings | §§6.36, 6.37, §8.20 | LocalGaloisDeformationRingsPartII" of the table of new units; the sentence on non-consecutive identifiers; the note on LocalGaloisDeformationRingsPartII (§1.1 with §6.36, §5.6 with the hypothesis of §8.20); the count of files. At this head: the folder's change against the base is 58 insertions and 3 deletions in `README.md`; the three deleted lines are exactly the three lines the description names, each replaced by itself with the two suppliers added; three headings added (6.36, 6.37, 8.20), none removed; no Lean declaration changed. The pull request changes 24 `README.md` and 4 `Suggested.lean`, as the description says, and nothing outside `TauCetiRoadmap/`. No sentence is contradicted and no change of this folder is left unstated. The quoted description is cut inside its "Notes for review"; what follows the cut was not read.
- **Seeded sample.** None of the sampled targets lies in a changed passage; source locators checked against the text this round: 0.
- **Cross-roadmap citations resolved (6):** PadicPeriodRings §§6.1, 6.2, 6.3, 7.3; NoncommutativeAndEquivariantIwasawa §§F.6.1, F.6.4. Both roadmaps are on main and earlier in the merge order; neither README cites LocalGaloisDeformationRings, so the new edges close no cycle.
- **Record.** No layer or item of the README at the merge base is removed, retitled or renumbered.
- **Dependency check:** `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Automatic checks and elaboration:** the worker's checks all passed (one note on `import Mathlib`, not a remark); `lake env lean` on the unchanged `Suggested.lean` gives three `sorry` warnings (lines 64, 103, 124) and nothing else. The one-tactic probe, the signature comparison and the downstream-use check were not repeated: no declaration changed.
- **Library declarations opened this round: 0** (no statement changed).

Overlap check: read PotentialAutomorphyInfrastructurePartII, LocalGaloisDeformationRingsPartII, GlobalGaloisDeformations, GL2ModularityLifting, PotentialModularityAndCompatibleSystems as the previous review did; Kisin modules with tame descent and the monodromy criterion are owned here (6.9, 6.36, 6.37) and consumed by LocalGaloisDeformationRingsPartII; the global inputs of 8.20 are PotentialAutomorphyInfrastructurePartII's (D01); the period functors and `D_pst` newly named in the dependency lines are owned by PadicPeriodRings and NoncommutativeAndEquivariantIwasawa and only cited here. No open pull request drops an id cited here; the open pull requests that touch this folder merge cleanly with this one or conflict only in other folders.

Source independence: changed passages only; the three changed lines are dependency lines with no source wording, so 0 passages compared this round (the review of `463f53a` compared 4 passages with 3 sources, none shared); largest share of the added locators LLHLM23, 10 of 21; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap builds the local deformation rings used in modularity lifting and patching, after Kisin (2008) and Le–Le Hung–Levin–Morra (2023); the added sections feed Breuil–Herzig–Hu–Morra–Schraen's (2023) Gelfand–Kirillov dimension work through LocalGaloisDeformationRingsPartII. Rests on the README's summary and its source lines.

## Not verifiable

- none

Automatic checks set aside as false positives: run by hand for this one roadmap, the check on changes outside the folder lists the pull request's other roadmap folders (for example an existing line of AdicCoefficientsAndComparisonsPartII changed); those folders are the pull request's own and each has a review of its own.

## Source issues

- none

## For the human reviewers

- none
