# Review of CstConjectureForDaggerVarieties (pull request #5289 at aa3a6a0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `ad44e75`, and of the pull request's title and description as they stand now. The two changed lines make the scope entry and the supplier contract for PadicHodgeTheory name §3.3 (Fontaine's functors), which §0.10 uses; the section exists on main and states what is used. The title ("51") and the description's counts agree with this head. Accepted, with one small correction and two format notes carried from the previous review, and two carried questions, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: 16 supplier gaps inherited from main are still declared in `## Exact supplier contracts`

Carried unchanged. The supplier contracts and the *Needs:* lines that refer to them still declare, as "must provide" contracts, statements no roadmap states:

- AdicSpacesPartIV: dagger-de-rham-finiteness-over-c, dagger-strictness-over-c, dagger-kunneth-over-c, geometric-finiteness-tubes.
- PadicHodgeTheory: proper-pair-resolution-over-c.
- VectorBundlesAndIsocrystalsPartII: natural-period-hom.
- LocallyAnalyticDistributions: strict-countable-derived-limits.
- CohomologyComparisons: dagger-analytic-complexes, stable-range-period-map, stein-affinoid-syntomic-diagram, analytic-exhaustion-descent, overconvergent-crystalline-complex, algebraic-comparison-over-c, analytic-hk-gaga, proper-log-period-sequence.
- ClassicalAdicEtaleCohomology: proper-rigid-integral-etale.

This pull request introduces none and closes seven against main. The repair, for a later change, is the one applied here to the others: state each in its supplier as a new section at the end of the layer the contract names and cite it, or state it in this roadmap where it is special to it.

## N01 — Citations use the label "VB3", which VectorBundlesAndIsocrystals does not carry

Carried. Lines 719, 747, 823 and 1004 write "VectorBundlesAndIsocrystals VB3, Countable inverse systems of BC objects". The supplier numbers its layers 0–6; the unit is in its Layer 5. "VectorBundlesAndIsocrystals, Layer 5, *Countable inverse systems of BC objects*" would resolve directly.

## N02 — Some locators are still lines of a text extraction

Carried. §0.4 keeps "(CN25 lines 1913–1919)" for the proof of Proposition 5.23 (line 129; the place is p. 38), and line 1004 keeps "(CN25 Remark 3.15, line 764)"; the same form stands elsewhere in the untouched text (61 places). A reader of the manuscript cannot follow a line number; the proposition or remark with its printed page suffices.

## Questions for the author

- Carried: what route is intended for the positivity criterion that §5.5 states as its own target? The only argument in the source is the last equality of CN25 Remark 9.9(ii), which the README sets aside because PadicHodgeTheory §0.4 gives only `φ(B′_cris)⊆B_cris⁺⊆B′_cris`. For the trivial line and r=1 the hypothesis yields, for μ=tλ∈B_cris⁺, that θ(φⁿ(μ))=0 for every n≥0; I could not get from there to μ∈tB_cris⁺, nor refute it. What stopped me: no proof or counterexample in the texts I can read.
- Carried: which section gives, for the finite torsion pieces, the vanishing of natural maps to B_st that §5.4's route asserts? VectorBundlesAndIsocrystals *VS Hom vanishing from torsion period modules* and VectorBundlesAndIsocrystalsPartII §2.15 state it for B_dR⁺ and B_dR only. What stopped me: the natural-period-hom contract does not say whether a natural injection of B_st into B_dR on sympathetic algebras is part of it.

## Previous findings

- none: the previous report (of `ad44e75`) had no finding. Its C01 (16 inherited gaps) is not repaired and is carried as C01. Its C02 is repaired: lines 949 and 992 now read "§§0.2–0.5, 3.3–3.7 and 5.2" and "§§3.3–3.7 and 5.2 supplies Fontaine's functors, …", agreeing with §0.10's *Needs:* (line 244) and the Layer 0 Dependencies (line 252). Its N01 and N02 are not repaired and are carried; its two questions are carried.

## Verified sound

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| PadicHodgeTheory §3.3, `V_st(D)=Fil⁰(B_st⊗D)^(φ=1,N=0)`, as now cited in the scope and contract entries for §0.10 | Unit line φ(e)=e, Fil⁰ only: B_cris^(φ=1)∩B_dR⁺=Q_p. Line φ(e)=pe, Fil⁰ only (t_N=1, t_H=0): x with φ(x)=p⁻¹x in B_dR⁺ gives tx∈B_e∩tB_dR⁺=0, so V=0. | Agrees with §0.10's examples (weakly admissible line: Q_p; non-acyclic control: 0≠M∨). §3.3 states the functor on arbitrary objects, which §0.10 needs |
| Scope entry (line 949) against §0.10 *Needs:* (line 244) and Layer 0 Dependencies (line 252) | Sections of PadicHodgeTheory named: 244 has §0.5, §§3.3–3.5; 252 has §§0.2–0.5, 3.3–3.7, 5.2; 949 and 992 now the same range. | The three lists agree |
| Title, "Close 51 declared supplier gaps" | Gap slugs, merge base against head, per README: 7+1+1+7+6+2+8+4+2+1+3+3+5+1=51 removed in 14 READMEs, 0 added. Description: 35+2+4+5+4+1=51. | Agree |
| Description, "These 19 stay declared" | Table rows by slug: 3+1+1+1+1+2+7+1+1+1=19. | Agree |
| Description, this roadmap: five closed in the consumer, twelve further kept | Base 23 slugs, head 16; removed 7 = 5 closed here (period-lattice-gluing, bounded-arithmetic-subfiltration, acyclic-arithmetic-period-hom, de-rham-quotient-splitting, positive-crystalline-hom) + 2 cited to new units. Head 16 = 3 in the table + 12 + proper-pair-resolution-over-c. Base contracts against PadicHodgeTheory: 4 = 1 kept + 3 closed. | Agree |
| Description, files changed | 29 files: 24 READMEs and the five `Suggested.lean` named; all inside the pull request's 24 folders. | Agree |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `ad44e75`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope entry (line 949) | PadicHodgeTheory §§0.2–0.5 | yes, on main, lines 47–176 | yes: θ and the de Rham filtration, t, crystalline and semistable periods | — |
| Scope entry; contract paragraph (line 992) | PadicHodgeTheory §§3.3–3.7 | yes, lines 609, 632, 659, 681, 706 | yes: §3.3 Fontaine's functors with V_st on arbitrary objects; §3.4 filtered (φ,N)-modules; §3.5 classification; §3.7 fundamental complex | the changed citation |
| Scope entry; contract paragraph | PadicHodgeTheory §5.2 | yes, line 944 | yes, as before | unchanged |
| Scope entry | PadicHodgeTheory §2.7 | yes, line 524, *Analytic log resolution* at line 538 | yes; over its own C, the extension is the kept contract (C01) | unchanged |
| Scope entry | CrystallineCohomology §CR.4.7 | yes, line 6547 | yes, as before | unchanged |
| Scope entry | VectorBundlesAndIsocrystals VB1–VB3 | units exist; the labels are not the supplier's (N01) | yes, as before | unchanged |
| Scope entry | VectorBundlesAndIsocrystalsPartII §§0.9, 2.3, 2.7–2.8, 4.2–4.3, 5.1–5.3, 6.6–6.7 | yes, at this pull request's head, lines 172, 378, 452, 476, 698, 720, 943–982, 1115, 1129 | yes, as before | unchanged |

- Source locators read against the text, 5: the changed contract paragraph's CN25 Lemmas 5.3–5.4, Theorem 5.8 and Corollaries 5.9–5.10 (CN25 lines 1650, 1670, 1730, 1757, 1765; pp. 32–35). No target of the seeded sample falls in the changed lines.
- Cross-roadmap citations resolved on main or at this head: the 7 rows above.
- Record: against the merge base no heading, layer or item is removed or retitled; two headings added (§0.10, the PhiGammaModulesAndIwasawaCohomology contract); no Lean declaration added or removed.
- Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed at this head (a note on the bare `import Mathlib`, never a remark). `lake env lean` on `TauCetiRoadmap/CstConjectureForDaggerVarieties/Suggested.lean`: exit 0, no output; the file declares nothing, so the signature and one-tactic probes have no case.
- Description against the head for this folder: the bullet on the five declarations closed here (§1.0c; §0.4; new §0.10; §2.9; §5.5), the three table rows, the sentence on the twelve further declarations and on PadicHodgeTheory, and the line on this roadmap's module docstring (its line 19 names §0.10) all hold. The new supplier and the new section are stated; nothing is removed or renumbered.
- Other open pull requests: two tree-wide revisions (citation ids; division of large layers) are reported as conflicting in this README and one as merging cleanly; no id this README cites is dropped by an open pull request. The id §7.10.3 that three open pull requests, this one included, add to AlgebraicModuliForArithmeticGeometry is not cited by this roadmap; the second to merge renumbers its addition and its citations.

Overlap check: read VectorBundlesAndIsocrystalsPartII, ProetaleCohomologyOfPAdicCurvesAndTowers, PadicHodgeTheory; Fontaine's functors, weak admissibility and the semistable fundamental complex: owner PadicHodgeTheory §§3.3–3.7, cited here; period Hom from an acyclic module (§0.10): stated only here; nothing else shared by the changed lines.

Source independence: changed passages only; 2 passages compared with 1 source (CN25), none shared (both are lists of section numbers and names of objects); largest share CN25, 158 of 171 source mentions; no layer added, removed or reordered, so the contents were not compared again.

Research link: The roadmap plans the C_st-conjecture for smooth dagger varieties of Colmez and Nizioł (CN25, 2025): the bicartesian comparison for geometric classes and recovery of Hyodo–Kato and de Rham cohomology from pro-étale cohomology. Rests on the README and CN25.

## Not verifiable

- The positivity criterion of §5.5 in general (first question): neither proved nor refuted here.
- The description beyond the part quoted to this review, and its sentences about the other 23 folders beyond the totals computed above, were not checked here; each folder has its own review.

## Source issues

- **Misprint** in CN25 at §5.1.2, p. 32: the source says the degree of a filtered module is t_N minus t_H; it should be t_H minus t_N, as Remark 5.5(ii) and the proofs of Lemmas 5.3–5.4 use; affects nothing.
- **Misprint** in CN25 at Lemma 5.3, proof, p. 33: the source says the degree of every subobject of the positive-slope quotient drops by at most one and so stays nonnegative; it should be every quotient object, which is what nonnegative slopes test; affects nothing.
- **Gap** in CN25 at Lemma 5.4, proof, p. 33: the source says to shrink the top nonzero filtration step of M itself by one dimension; it should be done on the positive-slope quotient and pulled back, since a slope-zero summand can carry the top step; affects the proof.
- **Gap** in CN25 at Remark 9.9(ii), p. 58: the source says the elements of M*⊗B_cris all of whose Frobenius iterates lie in M*⊗B_dR⁺ are exactly M*⊗B_cris⁺, without argument; it should be proved, only two inclusions around that set being standard; affects a stated result.

## For the human reviewers

- none
