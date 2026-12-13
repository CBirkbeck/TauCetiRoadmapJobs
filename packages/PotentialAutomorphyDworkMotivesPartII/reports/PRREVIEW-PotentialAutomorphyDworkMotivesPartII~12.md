# Review of PotentialAutomorphyDworkMotivesPartII (pull request #5289 at 59bc19d)

**Verdict:** accepted

**Summary.** An incremental re-review of the two lines changed since `95512ee`, with the pull request's title and description read against this head. The one changed sentence of §7.12 now says which form of PadicDifferentialEquationsAndRigidCohomology §RD.3.55 the target uses and that the step after it derives the coefficient form; it agrees with §RD.3.55 as this pull request states it and with the description, so the previous small correction is repaired. No finding; two small corrections (three gaps inherited from `main` in untouched text, and the description's lists of declarations that stay do not name them) and no format note. Nothing is left for a human to decide.

## C01 — Untouched text: three supplier contracts are still declared as gaps (README lines 388, 1233 and 1266; contracts at lines 1685, 1707 and 1721)

These were on `main` and this pull request does not alter them: Griffiths' residue description of the Hodge filtration (ComplexComparisonPartII), used in §2.1; the specialization of the tame character at a local point (LefschetzPencilsAndVanishingCycles), used in step (2) of §7.10; crystalline companions on curves (PadicDifferentialEquationsAndRigidCohomology), used in §7.12. The repair, for a separate pull request, is the one made here for the slope bound: state each in its supplier as a new section at the end of the layer whose subject it is, and cite it; a statement special to this roadmap would be stated here instead.

## C02 — The description lists the declarations that stay declared, consumer by consumer, and does not name the three this roadmap keeps

A reader of the section "Declarations that are not closed" takes its table and the two paragraphs after it as the account of what the consumers touched here still declare. This roadmap is one of those consumers (the table of new units names it for §RD.3.55), and it keeps three declarations, one of them against PadicDifferentialEquationsAndRigidCohomology, a supplier this pull request edits. The description mentions that one only in passing, as "the companions theorem for curves, a separately declared gap", without its consumer; the other two are not mentioned.

Nothing the description says is false. One sentence after the paragraph on KloostermanSheavesAndBesselIsocrystals would complete it: "PotentialAutomorphyDworkMotivesPartII keeps three other declarations, with their contracts unchanged and no unit written for them: `griffiths-residue-hodge-filtration` against ComplexComparisonPartII, `tame-point-specialization` against LefschetzPencilsAndVanishingCycles and `curve-crystalline-companions` against PadicDifferentialEquationsAndRigidCohomology."

## Previous findings

- C01 — repaired: line 1266 now reads "§RD.3.55 (…) in its form without coefficients; §RD.3.55 also states the form with coefficients, and the following step derives it"; the description now says §7.12 "derives" the coefficient form "from the form without coefficients".
- C02 — not repaired (inherited from `main`, not blocking): the three declared gaps stand at lines 388, 1233, 1266 with contracts at 1685, 1707, 1721; written again as C01.

<details><summary>What was checked</summary>

The diff since `95512ee` is one sentence of §7.12 (line 1266). It was read with what depends on it: the *Needs:* line and the derivation paragraph of §7.12, the contract sentence at line 1723, and §RD.3.55 of PadicDifferentialEquationsAndRigidCohomology at this head, whose statement has both forms (without coefficients; with an action of a finite `L/ℚ_p`, and so with `ℚ̄_p`-coefficients). The supplier's README changed elsewhere since `95512ee`; none of its changed passages lies in §§RD.1.32, RD.2.3, RD.3.33, RD.3.34, RD.3.37, RD.3.43, RD.3.55, RD.5.8 or RD.7.7. No target of the seeded sample falls in the changed sentence.

Title and description against this head: the count in the title was recomputed from the bullets (32 + 2 + 2 + 5 + 4 + 1 = 46); the table of new units names this roadmap for §RD.3.55; the note on the hypotheses of the PadicDifferentialEquationsAndRigidCohomology units describes §7.12 as the head has it. The folder's change against `main` is 14 lines of the README: no heading, layer or Lean declaration removed, added or renamed, and no supplier added or dropped (the same supplier, three more of its sections). The pull request changes no file outside the roadmap folders it names.

Automatic checks: all pass. The check that every supplier this roadmap cites comes before it in the merge order read 36 roadmaps and 171 edges and found no problem: no upward citation and no cycle. `Suggested.lean` is unchanged and elaborates with nine `sorry` warnings and nothing else.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.12 (changed sentence) | PadicDifferentialEquationsAndRigidCohomology §RD.3.55 | yes, last unit of Layer RD.3, added by this pull request | yes | first sentence of its Theorem is the form without coefficients; the sentences after it state the form with coefficients, as line 1266 now says |
| §7.12 (changed sentence) | PadicDifferentialEquationsAndRigidCohomology, companions contract | declared gap, inherited from `main` | — | C01 |
| §7.12 (step the sentence introduces) | PadicDifferentialEquationsAndRigidCohomology §§RD.1.32, RD.3.33, RD.3.34 | yes, unchanged since `95512ee` | yes | as in the review of `95512ee` |

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Line 1266: "§RD.3.55 also states the form with coefficients" | §RD.3.55 Theorem at this head | sentence 1: `K = W(k)[1/p]`, no action; sentences 2–3: `L → End(M)`, `n = rk(M)/[L:ℚ_p]`, then `ℚ̄_p` | true | none |
| Line 1266: "the following step derives it" | `[L:ℚ_p] = 3`, `L`-slopes `(5/2, 1, 0)` | underlying slopes `5/2,5/2,5/2,1,1,1,0,0,0`; gap `3/2 > 1` splits ranks `3 + 6`, `L`-stable; §RD.3.55 coefficient form: `n = 9/3 = 3`, gap `3/2` excluded | both exclude it; step gives the coefficient form | none |
| Same, control | `[L:ℚ_p] = 3`, `L`-slopes `(2, 1, 0)` | underlying gaps `0,0,1,0,0,1,0,0`, all `≤ 1`; no grouping forced; coefficient form: gaps `1, 1` allowed | consistent | none |
| Contract sentence, line 1723 (cited by the change) | `n = 1`; constants `1 ⊕ p²` | no index `i`; slopes `2, 0` and decomposable | agrees with §RD.3.55 sentence 1 and its second Check | none |
| Title: "46" | bullets of the description | `32 + 2 + 2 + 5 + 4 + 1 = 46`; one contract kept, two tokens kept | consistent | none |

The rows for the untouched statements stand as in the previous review, of `95512ee`.

- Source locators checked against the text: 0 new; the changed sentence carries none, and those of §7.12 were read in the review of `95512ee`.
- Cross-roadmap citations resolved: 3 rows above; the supplier's consumer list names this roadmap for §RD.3.55 (its line 14045).
- Library declarations opened: none; no Lean declaration changed.
- Dependency check: `depcheck: 36 roadmaps, 171 edges, 0 problem(s)`.
- Elaboration with `lake env lean`: nine `sorry` warnings (lines 83, 116, 172, 191, 211, 230, 265, 276, 286), nothing else; the file is identical to `main`'s, so the one-tactic probe and the `#check @name` comparison were not rerun.
- Record: 10 layers at the merge base, 10 at the head; no heading removed, added or retitled.
- Overlaps: no id this README cites is dropped by an open pull request and this change drops none; the other open pull requests that share files with this one do so in other folders. AlgebraicModuliForArithmeticGeometry §7.10.3, which three open pull requests add, is not cited by this roadmap: the second to merge renumbers its addition and its citations.

Overlap check: read PotentialAutomorphyInfrastructurePartII, EllipticCurveModularityImaginaryQuadratic, ModularityAndLanglandsExtensionsPartII; nothing shared. The first consumes this roadmap's §§1.1, 6.8, 7.8, 7.10 and 9.4 and owns none of its objects; the slope bound for convergent `F`-isocrystals is owned by PadicDifferentialEquationsAndRigidCohomology §RD.3.55, the bound for lisse sheaves by §7.12 here.

Source independence: changed passages only; 1 passage (the changed sentence of §7.12) compared with 1 source (DK17 Theorem 1.1.5 and §4.2), none shared: the sentence is a pointer to a roadmap section; largest share Qian (named 120 times in the README, against 59 for Barnet-Lamb et al.); contents not compared again, since no layer is added, removed or reordered.

Research link: §§7.12–7.13 obtain generic crystalline ordinarity of Dwork motives from Drinfeld–Kedlaya's slope theorem (2017), as Boxer–Calegari–Gee–Newton–Thorne (2023, Proposition 4.2.6) do toward Ramanujan and Sato–Tate for Bianchi modular forms; Layer 9 builds Qian's switching argument for potential automorphy. Rests on the README's summary, BCGNT25 §4.2 and DK17 §5.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
