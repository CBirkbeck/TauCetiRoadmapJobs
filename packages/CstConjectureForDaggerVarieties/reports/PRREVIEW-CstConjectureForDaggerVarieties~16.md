# Review of CstConjectureForDaggerVarieties (pull request #5289 at 39804a1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `4afc439`, so this round read the pull request's title and description against the head. The title's count (55) and every sentence of the description about this roadmap agree with the change: six declarations closed here, two more cited to new supplier units, fifteen still declared, one new section §0.10, one new supplier subsection, one docstring line. Accepted, with no finding and no small correction; two format notes are carried, with two carried questions, none blocking, and nothing is left for a human to decide.

## N01 — The label "VB1–VB3" survives outside the *Needs:* lines

Carried, untouched. The *Needs:* lines cite "VectorBundlesAndIsocrystals Layer 2 / Layer 4 / Layer 5", while the Dependencies of Layers 0 and 2 (lines 252 and 561), the scope entries and the contract paragraphs for VectorBundlesAndIsocrystals (for example line 1002) still write "VB1–VB3" for the same three layers. The same substitution there (VB1 → Layer 2, VB2 → Layer 4, VB3 → Layer 5) would leave one name for each.

## N02 — Some locators are still lines of a text extraction

Carried, untouched. Many locator lines end with a line number of a text extraction beside the printed locator, for example "(CN25 Proposition 5.23, pp. 38–39, CN25 line 1913.)" at line 221 and "(CN25 Theorem 8.1(c), p. 51, CN25 line 2501.)" at line 623. A reader of the manuscript cannot follow a line number; the proposition or remark with its printed page suffices.

## Questions for the author

- Carried: what route is intended for the positivity criterion that §5.5 states as its own target? The only argument in the source is the last equality of CN25 Remark 9.9(ii), which the README sets aside because PadicHodgeTheory §0.4 gives only `φ(B′_cris)⊆B_cris⁺⊆B′_cris`. For the trivial line and r=1 the hypothesis yields, for μ=tλ∈B_cris⁺, that θ(φⁿ(μ))=0 for every n≥0; I could not get from there to μ∈tB_cris⁺, nor refute it. What stopped me: no proof or counterexample in the texts I can read.
- Carried: which section gives, for the finite torsion pieces, the vanishing of natural maps to B_st that §5.4's route asserts? VectorBundlesAndIsocrystals, Layer 5, *VS Hom vanishing from torsion period modules* and VectorBundlesAndIsocrystalsPartII §2.15 state it for B_dR⁺ and B_dR only. What stopped me: the natural-period-hom contract does not say whether a natural injection of B_st into B_dR on sympathetic algebras is part of it. The description already records this dependence ("A closure leaves a step with the consumer").

## Deferred findings

- D01 — stands

## Previous findings

- none: the previous report (of `4afc439`) had no finding. Its C01 (the 15 supplier contracts inherited from main) is deferred (D01) and not written again; its N01 and N02 are not repaired (the folder is unchanged) and are carried; its two questions are carried.

## Verified sound

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| §0.10 (cited by the description as "a new §0.10; Theorem 5.8 and Corollaries 5.9–5.10"), on its Check | M a line, φ=1, N=0, Fil¹=M_K, Fil²=0: t_N=0, t_H=1, degree 1, so bundle O(1), not weakly admissible. Fil⁰(M_K⊗B_dR)=t⁻¹B_dR⁺, V=t⁻¹(B_cris⁺)^(φ=p), 0→Q_p→V→C(−1)→0. Fil⁻¹(M_K∨)=(Fil²)⊥=M_K∨, Fil⁰=(Fil¹)⊥=0. | Jump at −1 on both sides; the locators exist (CN25 lines 1730, 1757, 1765) |
| Title, "Close 55 declared supplier gaps" | Slugs at the merge base that the head lacks, per README: 7+2+1+8+6+2+8+4+2+3+3+3+5+1=55 in 14 READMEs; 0 added. Description's bullets: 35+2+4+6+4+1+2+1=55. | Agrees |
| Description: "6 more declarations are closed in their consumer", "Twelve further … stay declared", "Its four declarations against PadicHodgeTheory are closed in the consumer" | This README: base 23 slugs, head 15; removed 8 = 6 closed here + 2 cited to new units (VectorBundlesAndIsocrystals Layer 5; VectorBundlesAndIsocrystalsPartII §2.15). Head 15 = 3 tabled + 12 (4 AdicSpacesPartIV, 6 CohomologyComparisons, 1+1). Base contracts against PadicHodgeTheory: 4, head: 0. | Agrees |
| Description: "24 README files", the six `Suggested.lean` files, "one line of the module docstring … listing its new §0.10" | Diff against the merge base: 30 files, 24 READMEs and 6 Lean files; this folder's Lean diff is one added docstring line naming §0.10. Headings of this README: 0 removed, 2 added (§0.10; From PhiGammaModulesAndIwasawaCohomology), both stated. | Agrees |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `4afc439`.

No section of this folder changed, so no changed section cites another roadmap; the citations the description names were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2, supplier contracts (line 1006) | PhiGammaModulesAndIwasawaCohomology §1.0c | yes, on main, its line 524 | yes, as before | unchanged |
| §3.4, supplier contracts | PadicHodgeTheory §2.7, Analytic log resolution | yes, on main, its line 524 | yes, as before | unchanged |
| §4.3 (line 747), contracts (line 1002) | VectorBundlesAndIsocrystals Layer 5, Countable inverse systems of BC objects | yes, this head, its line 1600 | yes, as before | supplier folder unchanged since `4afc439` |
| §5.4 (line 884), contracts (line 1020) | VectorBundlesAndIsocrystalsPartII §2.15 | yes, this head, its line 498 | for B_dR⁺ and B_dR; the B_st use is the carried question | unchanged |
| §0.10 | VectorBundlesAndIsocrystalsPartII §0.9; PadicHodgeTheory §0.5 | yes, this head line 172; main line 176 | yes, as before | unchanged |

- Source locators read against the text this round, 3: CN25 Theorem 5.8, Corollaries 5.9 and 5.10 (CN25 lines 1730–1765), for the sampled §0.10 that the description cites; no sampled target falls in a changed passage, since none changed.
- Cross-roadmap citations resolved on main or at this head: the 6 above.
- Record: against the merge base no heading, layer or item is removed or retitled; two headings added; no Lean declaration added or removed.
- Dependency check: `depcheck: 29 roadmaps, 130 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed at this head (a note on the bare `import Mathlib`, never a remark). `lake env lean` on `TauCetiRoadmap/CstConjectureForDaggerVarieties/Suggested.lean`: exit 0, no output; the file declares nothing, so the signature and one-tactic probes have no case.
- Changes outside the pull request's own 24 folders against main: none. The six files changed outside this folder since `4afc439` lie in four of those folders, none of which this README cites.
- Other open pull requests: one tree-wide revision is reported as merging cleanly with this README, and the description's merge-order list names it; no id this README cites is dropped by an open pull request. The id §7.10.3 that three open pull requests, this one included, add to AlgebraicModuliForArithmeticGeometry is not cited by this roadmap; the second to merge renumbers its addition and its citations.

Overlap check: read VectorBundlesAndIsocrystalsPartII, ProetaleCohomologyOfPAdicCurvesAndTowers, PadicHodgeTheory; nothing shared beyond what is cited (analytic log resolution: owner PadicHodgeTheory §2.7; period-Pair presentations: owner VectorBundlesAndIsocrystalsPartII §2.15).

Source independence: changed passages only; none changed, so 0 passages compared this round; largest share CN25, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: The roadmap plans the C_st-conjecture for smooth dagger varieties of Colmez and Nizioł (CN25, 2025): the bicartesian comparison for geometric classes and recovery of Hyodo–Kato and de Rham cohomology from pro-étale cohomology. Rests on the README and CN25.

## Not verifiable

- The positivity criterion of §5.5 in general (first question): neither proved nor refuted here.
- The description's sentences about the other 23 folders, beyond the totals computed above, were not checked here; each folder has its own review.

## Source issues

- **Misprint** in CN25 at §5.1.2, p. 32: the source says the degree of a filtered module is t_N minus t_H; it should be t_H minus t_N, as Remark 5.5(ii) and the proofs of Lemmas 5.3–5.4 use; affects nothing.
- **Misprint** in CN25 at Lemma 5.3, proof, p. 33: the source says the degree of every subobject of the positive-slope quotient drops by at most one and so stays nonnegative; it should be every quotient object, which is what nonnegative slopes test; affects nothing.
- **Gap** in CN25 at Lemma 5.4, proof, p. 33: the source says to shrink the top nonzero filtration step of M itself by one dimension; it should be done on the positive-slope quotient and pulled back, since a slope-zero summand can carry the top step; affects the proof.
- **Gap** in CN25 at Remark 9.9(ii), p. 58: the source says the elements of M*⊗B_cris all of whose Frobenius iterates lie in M*⊗B_dR⁺ are exactly M*⊗B_cris⁺, without argument; it should be proved, only two inclusions around that set being standard; affects a stated result.

## For the human reviewers

- none
