# Review of CstConjectureForDaggerVarieties (pull request #5289 at cc53cfa)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `70e695e` (0 lines), so this round reads the pull request's title and description, which changed since, against the head. The title's count (36 closures), the counts of units, suppliers, consumers and files, and every sentence about this roadmap hold at this head, and the description now accounts for all 21 of this roadmap's remaining declarations. Accepted, with one small correction (the 21 gaps inherited from main, in untouched text), two format notes and one question carried from the previous review, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: 21 supplier gaps inherited from main are still declared in `## Exact supplier contracts`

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

- none: the previous report (of `70e695e`) had no finding. Its C01 (the description was silent on twelve of this roadmap's declarations) is repaired: the description now has "Twelve further declarations of CstConjectureForDaggerVarieties also stay declared", naming all twelve. Its C02 is C01 here, its format notes N01 and N02 and its question are carried; the folder is unchanged, so none of those is repaired.

## Verified sound

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| Contract, line 998 = VectorBundlesAndIsocrystals Layer 5, *Countable inverse systems of BC objects* (cited by §§4.1, 4.3) | Constant tower ℚ_p: δ(a)_n=a_n−a_(n+1); a₀=0, a_(n+1)=a_n−b_n solves δa=b; ker δ=constants: (lim,R¹lim)=(ℚ_p,0). Tower ⊕_(j≥n)ℚ_p, b_n=e_n: a₀ has every coefficient 1, infinite support: R¹lim≠0. | Holds; BC hypothesis needed and present in the unit, unchanged since `70e695e` |
| Title, "Close 36 declared supplier gaps" | Gap slugs in the 24 READMEs, merge base against head: removed 5+1+1+2+6+2+8+1+1+1+3+4+1=36 in 13 consumers; added 0. Description: 32 citations + 2 stated + 2 settled in consumer = 36. | Agree |
| Description, "32 gap declarations become ordinary citations: 26 of the new units and 6 of statements that `main` already had" | 36 removed − 2 (Enriques §8.2a, §8.4) − 2 (AdicCoefficientsAndComparisonsPartII) = 32; the six: 3+1+2 by the parenthesis. This roadmap: 2 of the 26. | Agree |
| Description, "35 new units in 12 supplier roadmaps" | Table rows: 11+6+3+3+2+1+2+1+1+3+1+1=35, 12 rows. | Agree |
| Description, "Files changed: 24 README files" and three `Suggested.lean` | Diff against the merge base: 27 files, 24 READMEs, 3 Lean files (2, 22 and 4 changed lines); nothing outside the pull request's 24 roadmap folders. | Agree |
| Description, "These 19 stay declared" and "Twelve further declarations of CstConjectureForDaggerVarieties" | Rows by slug: 5+1+1+1+1+2+5+1+1+1=19. This roadmap: 23 at base, 21 at head; 5 in the table + 12 (4+6+1+1) + 4 against PadicHodgeTheory = 21; the named slugs are those at README lines 968–1054. | Agree; previous C01 repaired |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `70e695e`.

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

- Change since `70e695e`: 0 lines in the folder, and 0 lines in the folders of VectorBundlesAndIsocrystals and VectorBundlesAndIsocrystalsPartII, the two suppliers this roadmap's change cites.
- Source locators: none falls in a changed passage this round; the seeded sample's §4.1 (its *Needs:* line, changed against main) was read against CN25 Remark 8.9 and Remark 3.15 in an earlier review and is unchanged.
- Cross-roadmap citations resolved at this head: the 8 rows above.
- Record: against the merge base no heading, layer, item or Lean declaration is removed, retitled or added; 16 lines change (8 in, 8 out); no trace of the two closed slugs remains (23 slugs at the base, 21 at the head, none added).
- Dependency check: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed at this head (a note on the bare `import Mathlib`, never a remark). `lake env lean` on `TauCetiRoadmap/CstConjectureForDaggerVarieties/Suggested.lean`: exit 0, no output; 58 lines, no declaration, so the signature and one-tactic probes have no case.
- Description against the head for this folder: the table rows for VectorBundlesAndIsocrystals (two units at the end of Layer 5) and VectorBundlesAndIsocrystalsPartII (§2.15), the four rows (five slugs) of declarations not closed, the sentence on the twelve further declarations and the four against PadicHodgeTheory, the note that §5.4's use for B_st depends on natural-period-hom, and "whichever merges second gets `main` merged in" for #4628 and #4629 hold. No supplier is added or dropped, no section or declaration removed.
- Other open pull requests: #4628 and #4629 are reported as conflicting in this README (the description states the rule) and #5417 merges cleanly. The id §7.10.3 that #3027, #4856 and this pull request each add to AlgebraicModuliForArithmeticGeometry is not cited by this roadmap; the description states that the later ones renumber.

Overlap check: read VectorBundlesAndIsocrystalsPartII, ProetaleCohomologyOfPAdicCurvesAndTowers, VectorBundlesAndIsocrystals; R¹lim vanishing for BC towers: owner VectorBundlesAndIsocrystals Layer 5; dense finite-length exhaustion of period Pairs: owner VectorBundlesAndIsocrystalsPartII §2.15; both cited here, nothing shared.

Source independence: changed passages only; no passage changed since `70e695e`, and the four passages changed against main (the two contracts, the §5.4 *Needs:* line, the scope sentence) stand as compared earlier with 1 source (CN25), none shared; largest share CN25, 161 of 174 source mentions; no layer added, removed or reordered, so the contents were not compared again.

Research link: The roadmap plans the C_st-conjecture for smooth dagger varieties of Colmez and Nizioł (CN25, 2025): the bicartesian comparison for geometric classes and recovery of Hyodo–Kato and de Rham cohomology from pro-étale cohomology. The changed lines concern the R¹lim step of CN25 Lemma 8.10 and the dense-presentation step of Theorem 9.8. Rests on the README and CN25.

## Not verifiable

- The journal pagination of CN25 was not compared: the README cites the author manuscript, and pages were read from that text's running heads.
- The description's reasons for leaving this roadmap's five listed contracts declared ("no roadmap constructs it") are negative claims over every roadmap; they were not searched exhaustively.
- The description's counts and sentences about the other 23 folders beyond the totals computed above (for example which six declarations keep their token) were not checked here; each folder has its own review.

## Source issues

- none

## For the human reviewers

- none
