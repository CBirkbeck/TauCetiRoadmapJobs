# Review of CstConjectureForDaggerVarieties (pull request #5289 at 70e695e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `e8a2a56` (0 lines), so this round reads the pull request's title and description against the head. The title's count (32 closures), the counts of units, suppliers, consumers and files, and every sentence about this roadmap hold at this head; the two supplier units this roadmap now cites are unchanged and still state what §§4.1, 4.3 and 5.4 use. Accepted, with two small corrections (the description leaves twelve of this roadmap's still-declared contracts unmentioned; the 21 gaps inherited from main, in untouched text), two format notes and one question carried from the previous review, none blocking; nothing is left for a human to decide.

## C01 — The description accounts for 9 of this roadmap's 21 remaining declarations and is silent on the other 12

The section "Declarations that are not closed" reads as the complete account of what the pull request leaves open: "These 19 stay declared, with token, uses and contract untouched", followed by "Further requests against PadicHodgeTheory … are left for a later pass". For this roadmap it lists five (two rows against CohomologyComparisons with three slugs, one against VectorBundlesAndIsocrystals, one against VectorBundlesAndIsocrystalsPartII), and the PadicHodgeTheory sentence covers four more. The README at this head still declares 21 (23 at the merge base, two closed here). The twelve the description does not mention are: the four against AdicSpacesPartIV (dagger-de-rham-finiteness-over-c, dagger-strictness-over-c, dagger-kunneth-over-c, geometric-finiteness-tubes); six against CohomologyComparisons (dagger-analytic-complexes, stable-range-period-map, stein-affinoid-syntomic-diagram, analytic-exhaustion-descent, overconvergent-crystalline-complex, proper-log-period-sequence); strict-countable-derived-limits against LocallyAnalyticDistributions, a roadmap this pull request does add units to; and proper-rigid-integral-etale against ClassicalAdicEtaleCohomology. A reader who takes the table as complete concludes these were closed or never existed.

One sentence after the table repairs it, for example: "Twelve further declarations of CstConjectureForDaggerVarieties stay declared and have no unit here: four against AdicSpacesPartIV, six more against CohomologyComparisons, strict-countable-derived-limits against LocallyAnalyticDistributions and proper-rigid-integral-etale against ClassicalAdicEtaleCohomology."

## C02 — Untouched text: 21 supplier gaps inherited from main are still declared in `## Exact supplier contracts`

Carried from the previous review; the folder has not changed. The supplier contracts and the *Needs:* lines that refer to them still declare, as "must provide" contracts, statements no roadmap states:

- AdicSpacesPartIV: dagger-de-rham-finiteness-over-c, dagger-strictness-over-c, dagger-kunneth-over-c, geometric-finiteness-tubes.
- PadicHodgeTheory: proper-pair-resolution-over-c, acyclic-arithmetic-period-hom, bounded-arithmetic-subfiltration, positive-crystalline-hom.
- VectorBundlesAndIsocrystals: period-lattice-gluing.
- VectorBundlesAndIsocrystalsPartII: natural-period-hom.
- LocallyAnalyticDistributions: strict-countable-derived-limits.
- CohomologyComparisons: dagger-analytic-complexes, stable-range-period-map, stein-affinoid-syntomic-diagram, analytic-exhaustion-descent, de-rham-quotient-splitting, overconvergent-crystalline-complex, algebraic-comparison-over-c, analytic-hk-gaga, proper-log-period-sequence.
- ClassicalAdicEtaleCohomology: proper-rigid-integral-etale.

This change introduces none of them and closes two. The repair, for a separate pull request, is the one applied here to those two: state each in its supplier as a new section at the end of the layer the contract names and cite it, or state it in this roadmap where it is special to it.

## N01 — The four new citations use the label "VB3", which VectorBundlesAndIsocrystals does not carry

Carried. Lines 705, 733, 809 and 998 write "VectorBundlesAndIsocrystals VB3, Countable inverse systems of BC objects", following the README's older lines. The supplier numbers its layers 0–6; the unit is in its Layer 5, group *Countable limits and bounded period targets*. "VectorBundlesAndIsocrystals, Layer 5, *Countable inverse systems of BC objects*" would resolve directly.

## N02 — The two rewritten contracts keep locators by line of a text extraction

Carried. Line 998 ends "(CN25 Remark 3.15, line 764)" and line 1012 "(CN25 Theorem 9.8 proof, p.57, CN25 lines 2829–2835)". A reader of the manuscript cannot follow a line number; "Remark 3.15, p. 16" and "Theorem 9.8, proof, p. 57" already give the places. The same form stands in the untouched text throughout.

## Questions for the author

- Carried: which section gives, for the finite torsion pieces, the vanishing of natural maps to B_st that §5.4's route asserts? VectorBundlesAndIsocrystals *VS Hom vanishing from torsion period modules* and VectorBundlesAndIsocrystalsPartII §2.15 state it for B_dR⁺ and B_dR only; CN25 (proof of Theorem 9.8, p. 57) reaches B_st through Proposition 5.20. Is a natural injection of B_st into B_dR on sympathetic algebras meant to be part of the natural-period-hom contract? What stopped me: the contract does not say; the description records only that the B_st case depends on it.

## Previous findings

- none: the previous report (of `e8a2a56`) had no finding. Its small correction on the inherited gaps is C02 here, its two format notes are N01 and N02, and its question is carried; the folder is unchanged, so none is repaired.

## Verified sound

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| Contract, line 998 = VectorBundlesAndIsocrystals Layer 5, *Countable inverse systems of BC objects* (cited by §§4.1, 4.3) | Constant tower ℚ_p: δ(a)_n=a_n−a_(n+1); a₀=0, a_(n+1)=a_n−b_n solves δa=b; ker δ=constants: (lim,R¹lim)=(ℚ_p,0). Tower ⊕_(j≥n)ℚ_p: b_n=e_n forces a₀=Σe_k, infinite: R¹lim≠0. | Holds; BC hypothesis needed and present in the unit, unchanged since `e8a2a56` |
| Title, "Close 32 declared supplier gaps" | Gap slugs in the 24 READMEs, merge base against head: removed 1+1+1+2+6+2+8+1+1+1+3+4+1=32 in 13 consumers; added 0. Description: 30 citations + 2 stated in consumer = 32. | Agree |
| Description, "35 new units in 12 supplier roadmaps" | Table rows: 11+6+3+3+2+1+2+1+1+3+1+1=35, 12 rows. | Agree |
| Description, "Files changed: 24 README files" and two `Suggested.lean` | Diff against main: 26 files, 24 READMEs, 2 Lean files; nothing outside the pull request's 24 roadmap folders. | Agree |
| Description, "These 19 stay declared" | Rows by slug: 5+1+1+1+1+2+5+1+1+1=19; this roadmap's five are all among its 21 at head. This roadmap: 23 at base, 21 at head; 5 listed + 4 (PadicHodgeTheory sentence) = 9; 12 unmentioned. | Count true; C01 |
| Description, "#4628 and #4629 … edit twelve and fifteen of them" | READMEs in common with this pull request's 24: #4628 12, #4629 15 (both include this roadmap's). | Agree |

The rows of the previous review for the untouched statements stand as in the previous review, of `e8a2a56`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 *Needs:* (line 705) | VectorBundlesAndIsocrystals, *Countable inverse systems of BC objects* | yes, Layer 5, README line 1600 | yes: R¹lim=0 for countable BC towers, VS and left heart | label "VB3" (N01) |
| §4.3 *Needs:* (line 733) | VectorBundlesAndIsocrystals, *Countable inverse systems of BC objects* | yes, line 1600 | yes | label "VB3" (N01) |
| Layer 4 Dependencies (line 809) | VectorBundlesAndIsocrystals, *Countable inverse systems of BC objects* | yes | list entry | — |
| §5.4 *Needs:* (line 870) | VectorBundlesAndIsocrystalsPartII §2.15 | yes, README line 498 | yes for Hausdorff targets, B_dR⁺ and B_dR | B_st: question above |
| §5.4 *Needs:* (line 870) | VectorBundlesAndIsocrystalsPartII §§2.7–2.8 | yes, lines 452 and 476 | yes | unchanged from main |
| §5.4 *Needs:* (line 870) | VectorBundlesAndIsocrystals, *VS Hom vanishing from torsion period modules* | yes, line 1526 | yes for B_dR⁺, B_dR | unchanged from main |
| Layer 5 Dependencies (line 910), Scope (line 940), Contract (line 1012) | VectorBundlesAndIsocrystalsPartII §2.15 | yes | yes | — |
| Contract (line 998) | VectorBundlesAndIsocrystals, *Countable limits and bounded period targets* / *Countable inverse systems of BC objects* | yes, lines 1596 and 1600 | yes | — |

- Change since `e8a2a56`: 0 lines in the folder. In the two suppliers this roadmap's change cites, the cited units are unchanged; VectorBundlesAndIsocrystals gained one sentence in its Layer 5 Dependencies (the cited unit also needs LocallyAnalyticDistributions §§0.0 and 0.2, earlier in the merge order) and a longer proof note in *Bounded period targets of BC maps*, which this roadmap does not cite; VectorBundlesAndIsocrystalsPartII changed one summary sentence.
- Source locators: none falls in a changed passage this round; the seeded sample's §4.1 (its *Needs:* line, changed against main) was read against CN25 Remark 8.9 and Remark 3.15 in the previous review and is unchanged.
- Cross-roadmap citations resolved at this head: 8 rows above; also PhiGammaModulesAndIwasawaCohomology §1.0c (README line 521) and this roadmap's §0.5 (line 144), which the description's row for period-lattice-gluing names.
- Record: against the merge base no heading, layer, item or Lean declaration is removed, retitled or added; 16 lines change (8 in, 8 out); no trace of the two closed slugs remains.
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed at this head (a note on the bare `import Mathlib`, never a remark). `lake env lean` on `TauCetiRoadmap/CstConjectureForDaggerVarieties/Suggested.lean`: exit 0, no output; 58 lines, no declaration, so the signature and one-tactic probes have no case.
- Description against the head for this folder: the table rows for VectorBundlesAndIsocrystals (two units at the end of Layer 5) and VectorBundlesAndIsocrystalsPartII (§2.15), the five rows of declarations not closed, the note that §5.4's use for B_st depends on natural-period-hom, and "whichever merges second gets `main` merged in" for #4628 and #4629 hold. No supplier is added or dropped, no section or declaration removed.
- Other open pull requests changing this README: #4628 and #4629 (conflicting heads; the description states the rule) and #5417 (merges cleanly).

Overlap check: read VectorBundlesAndIsocrystalsPartII, ProetaleCohomologyOfPAdicCurvesAndTowers, VectorBundlesAndIsocrystals; R¹lim vanishing for BC towers: owner VectorBundlesAndIsocrystals Layer 5; dense finite-length exhaustion of period Pairs: owner VectorBundlesAndIsocrystalsPartII §2.15; both cited here, nothing shared.

Source independence: changed passages only; no passage changed since `e8a2a56`, and the four passages changed against main (the two contracts, the §5.4 *Needs:* line, the scope sentence) stand as compared then with 1 source (CN25), none shared; largest share CN25, 161 of 174 source mentions; no layer added, removed or reordered, so the contents were not compared again.

Research link: The roadmap plans the C_st-conjecture for smooth dagger varieties of Colmez and Nizioł (CN25, 2025): the bicartesian comparison for geometric classes and recovery of Hyodo–Kato and de Rham cohomology from pro-étale cohomology. The changed lines concern the R¹lim step of CN25 Lemma 8.10 and the dense-presentation step of Theorem 9.8. Rests on the README and CN25.

## Not verifiable

- The journal pagination of CN25 was not compared: the README cites the author manuscript, and pages were read from that text's running heads.
- The description's reasons for leaving this roadmap's five listed contracts declared ("no roadmap constructs it") are negative claims over every roadmap; they were not searched exhaustively.

Automatic checks set aside as false positives: a run of the checks by hand on this one folder reports the pull request's other roadmap folders as changes outside the folder; they are the pull request's own folders, and nothing outside them changes.

## Source issues

- none

## For the human reviewers

- none
