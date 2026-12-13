# Review of LocalGaloisDeformationRings (pull request #5289 at 4afc439)

**Verdict:** accepted

**Summary.** Accepted. This is an incremental re-review of 16 changed lines since `b9c2d6d`: eight lines of the README now cite AdelicAlgebraicGroups, IntegralHeckeAndGaloisDeterminants and FiniteFlatGroupsAndIntegralPadicHodgeTheory by the ids their headings carry (`§3.4`, `§4.4`, `Layers 0–1`, `§R07.P7.3`, `§R07.5.10` with its roadmap named); the change arrived with the merge of main and alters no statement. Each rewritten citation resolves to a section that states what is used, and the title and description agree with this head. No finding, no small correction and no format note; the deferred finding on the global proof of 8.20 stands, and nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## Previous findings

The previous report (of `b9c2d6d`) had no finding, no small correction and no format note.

- The deferred finding on 8.20 that the previous report accounted for — not repaired: deferred (D01).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 6.30, finite-level modules: finiteness and exact coefficient functors from AdelicAlgebraicGroups §§3.4, 4.4 (citation rewritten) | `G=U(1)` for `ℚ(i)/ℚ`, `K∞=G(ℝ)` compact, `U` maximal; `p=2`, `p=3` | `G(ℚ)∩U={±1,±i}`, order 4: finite as §4.4 says; prime to 3, not to 2, so "sufficiently small `U`" is needed, as 6.30 writes | Pass |
| 2.27 Needs, class-number finiteness (AdelicAlgebraicGroups §3.4) | `G=G_m/ℚ`, `U=Ẑ^×` | `ℚ^×\𝔸_f^×/Ẑ^×` has 1 class (`h_ℚ=1`); §3.4 states finiteness for every linear `G` and compact open `U` | Pass |
| 3.5 Check citing FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.3 | `κ_T` at `s=1/2`, `s=(p−1)p^m` | Sen weight `1/2` not an integer: not Hodge–Tate by §R07.P7.3's criterion (integer exponents `m_τ`); `s_m` integral: locally algebraic, de Rham | Pass |

The diff changes no statement. The rows of the previous reviews stand for the untouched statements as in the previous review, of `b9c2d6d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.27 | AdelicAlgebraicGroups §3.4 | yes, `### 3.4 Adelic reduction and arithmetic quotients` | yes: class-number finiteness, `Reduction.finite_classes` | formerly written `AA.3.4` |
| 2.27 | AdelicAlgebraicGroups §4.4 | yes, `### 4.4 Double cosets and level topology` | yes: level quotients, finite full rational stabilizers | formerly `AA.4.4` |
| 2.27 | DeformationAndDerivedPatchingAlgebra Layer 5, §6.7 | yes | yes (unchanged text of the line) | |
| 2.27 | SmoothRepresentationsOfLocalGroups SR.0, SR.1.2, SR.5 | yes | yes (unchanged text of the line) | |
| 3.5 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P7.3 | yes, `### R07.P7.3 Local character criterion and global weights` | yes: Hodge–Tate ⇔ de Rham ⇔ locally algebraic for characters | code marks around `P7` removed |
| 3.5 | PadicLocalLanglandsForGL2Qp §0.4 | yes | yes (unchanged text of the line) | |
| 3.7.2 | IntegralHeckeAndGaloisDeterminants Layers 0–1 | yes, `## Layer 0: polynomial laws, determinants …`, `## Layer 1: Cayley–Hamilton algebras and reconstruction` | yes: determinants and Cayley–Hamilton algebras | formerly `IHG.0–IHG.1` |
| 3.7.2 | PadicLocalLanglandsForGL2Qp §§3.1–3.3, 5.2 | yes | yes (unchanged text of the line) | |
| 4.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.5.10 | yes, `### R07.5.10 Residual types of potentially Barsotti–Tate representations of tame type` | yes: it proves `savittResidualTypes` | roadmap name now written before the id |
| 4.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.4 | yes | yes (unchanged text of the line) | |
| 6.30 | AdelicAlgebraicGroups §§3.4, 4.4 | yes | yes, as for 2.27 | two places in 6.30 |
| supplier contracts | AdelicAlgebraicGroups §§3.4, 4.4 | yes | yes, with the compactness hypothesis of §4.4 that the line names | two lines |

- **Changed passages.** Eight lines: the *Needs:* lines of 2.27, 3.5, 3.7.2, 4.2 and 6.30, the finite-level paragraph of 6.30, and two lines of the supplier contracts. Each changes only the written form of a supplier id. No old-form id (`AA.n`, `IHG.n`) remains in the README. They are not part of the pull request's change against its base, which is still 58 insertions and 3 deletions in `README.md`.
- **Cross-roadmap citations resolved (17):** the 12 rows above, and the headings of PadicPeriodRings §§6.1–6.3 and 7.3, NoncommutativeAndEquivariantIwasawa §§F.6.1 and F.6.4 and the nine FiniteFlatGroupsAndIntegralPadicHodgeTheory sections that 6.36 and 6.37 need, read again after the merge of main. All four rewritten suppliers are earlier in the merge order.
- **Seeded sample.** Of the sampled targets, 6.30 lies in a changed passage; the change there is the supplier citation only, checked above. Source locators checked against the text this round: 0 (no source line changed).
- **The pull request's text against this head.** Title "Close 54": the bullets sum to 35+2+4+6+4+1+2 = 54. "35 new units in 12 supplier roadmaps": the table sums to 11+6+3+3+2+1+2+1+1+3+1+1 = 35 in 12 rows. "24 README files" and five `Suggested.lean` files: the change against the base has 24 and 5, the five named. The sentence on this folder (the *Needs:* lines of §§0.2 and 0.4, Layer 0's Dependencies) and the row "§§6.36, 6.37, §8.20" agree with the head: three lines rewritten, three headings added, none removed, no Lean declaration changed. LocalGaloisDeformationRingsPartII cites §§6.36, 6.37 and 8.20. Nothing outside the pull request's own roadmap folders is changed against the base. The quoted description is cut inside its last table; what follows the cut was not read.
- **Record.** No layer or item of the README at the merge base is removed, retitled or renumbered.
- **Dependency check:** `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- **Automatic checks and elaboration:** the worker's checks all passed (one note on `import Mathlib`, not a remark); `lake env lean` on the unchanged `Suggested.lean` gives three `sorry` warnings (lines 64, 103, 124) and nothing else. The one-tactic probe, the signature comparison and the downstream-use check were not repeated: no declaration changed.
- **Library declarations opened this round: 0** (no statement changed).

Overlap check: read PotentialAutomorphyInfrastructurePartII, LocalGaloisDeformationRingsPartII, GlobalGaloisDeformations, GL2ModularityLifting, PotentialModularityAndCompatibleSystems as the previous review did; Kisin modules with tame descent and the monodromy criterion are owned here (6.9, 6.36, 6.37) and consumed by LocalGaloisDeformationRingsPartII; the global inputs of 8.20 are PotentialAutomorphyInfrastructurePartII's (D01). No open pull request drops an id cited here, and none conflicts in this folder; the id AlgebraicModuliForArithmeticGeometry §7.10.3, which two other open pull requests also add, belongs to that folder's review and is not cited here.

Source independence: changed passages only; the eight changed lines hold supplier ids and no prose taken from a source, so 0 passages compared this round (the review of `463f53a` compared 4 passages with 3 sources, none shared); largest share of the added locators LLHLM23, 10 of 21; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap builds the local deformation rings used in modularity lifting and patching, after Kisin (2008) and Le–Le Hung–Levin–Morra (2023); the added sections feed Breuil–Herzig–Hu–Morra–Schraen's (2023) Gelfand–Kirillov dimension work through LocalGaloisDeformationRingsPartII. Rests on the README's summary and its source lines.

## Not verifiable

- The part of the pull request's description after the cut of the quoted copy: not read, outside this check.

## Source issues

- none

## For the human reviewers

- none
