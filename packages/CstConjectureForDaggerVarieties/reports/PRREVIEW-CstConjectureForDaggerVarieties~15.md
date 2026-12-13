# Review of CstConjectureForDaggerVarieties (pull request #5289 at 4afc439)

**Verdict:** accepted

**Summary.** An incremental re-review of the 36 lines changed since `aa3a6a0`, and of the pull request's title and description as they stand now. The change drops the contract `proper-pair-resolution-over-c` in favour of a citation of PadicHodgeTheory §2.7, which is correct: that roadmap's `C` already covers the present one, and the three extra properties the contract asked for follow in one line each. It also rewrites the labels "VB1/VB2/VB3" in sixteen *Needs:* lines as the supplier's Layers 2, 4 and 5, where the cited units stand. Accepted, with one small correction and two format notes carried from the previous review, and two carried questions, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: 15 supplier gaps inherited from main are still declared in `## Exact supplier contracts`

Carried, one fewer. The supplier contracts and the *Needs:* lines that refer to them still declare, as "must provide" contracts, statements no roadmap states:

- AdicSpacesPartIV: dagger-de-rham-finiteness-over-c, dagger-strictness-over-c, dagger-kunneth-over-c, geometric-finiteness-tubes.
- VectorBundlesAndIsocrystalsPartII: natural-period-hom.
- LocallyAnalyticDistributions: strict-countable-derived-limits.
- CohomologyComparisons: dagger-analytic-complexes, stable-range-period-map, stein-affinoid-syntomic-diagram, analytic-exhaustion-descent, overconvergent-crystalline-complex, algebraic-comparison-over-c, analytic-hk-gaga, proper-log-period-sequence.
- ClassicalAdicEtaleCohomology: proper-rigid-integral-etale.

This pull request introduces none and closes eight against main. The repair, for a later change, is the one applied here to the others: state each in its supplier as a new section at the end of the layer the contract names and cite it, or state it in this roadmap where it is special to it.

## N01 — The label "VB1–VB3" survives outside the *Needs:* lines

Partly repaired. The sixteen *Needs:* lines now cite "VectorBundlesAndIsocrystals Layer 2 / Layer 4 / Layer 5", which resolve. The old labels remain in the Dependencies of Layers 0 and 2 (lines 252 and 561, "VB1–VB3"), in the scope entries (lines 947 and 949) and in the contract paragraphs for VectorBundlesAndIsocrystals (lines 998, 1000 and 1002), so the README now names the same three layers in two ways. The same substitution there (VB1 → Layer 2, VB2 → Layer 4, VB3 → Layer 5) would finish it.

## N02 — Some locators are still lines of a text extraction

Carried. §0.4 keeps "(CN25 lines 1913–1919)" for the proof of Proposition 5.23 (line 129; the place is p. 38), §3.4 keeps "CN25 line 2501" beside "Theorem 8.1(c), p. 51" (line 623), and line 1002 keeps "(CN25 Remark 3.15, line 764)"; the same form stands elsewhere in the untouched text. A reader of the manuscript cannot follow a line number; the proposition or remark with its printed page suffices.

## Questions for the author

- Carried: what route is intended for the positivity criterion that §5.5 states as its own target? The only argument in the source is the last equality of CN25 Remark 9.9(ii), which the README sets aside because PadicHodgeTheory §0.4 gives only `φ(B′_cris)⊆B_cris⁺⊆B′_cris`. For the trivial line and r=1 the hypothesis yields, for μ=tλ∈B_cris⁺, that θ(φⁿ(μ))=0 for every n≥0; I could not get from there to μ∈tB_cris⁺, nor refute it. What stopped me: no proof or counterexample in the texts I can read.
- Carried: which section gives, for the finite torsion pieces, the vanishing of natural maps to B_st that §5.4's route asserts? VectorBundlesAndIsocrystals, Layer 5, *VS Hom vanishing from torsion period modules* and VectorBundlesAndIsocrystalsPartII §2.15 state it for B_dR⁺ and B_dR only. What stopped me: the natural-period-hom contract does not say whether a natural injection of B_st into B_dR on sympathetic algebras is part of it.

## Previous findings

- none: the previous report (of `aa3a6a0`) had no finding. Its C01 (16 inherited gaps) is partly repaired: `proper-pair-resolution-over-c` is closed by the citation of PadicHodgeTheory §2.7 (lines 631, 691, 994); 15 remain, carried as C01. Its N01 is partly repaired (carried as N01); its N02 is not repaired (carried); its two questions are carried.

## Verified sound

| Statement | Instances and values computed on each side | Result / change |
|---|---|---|
| Contract paragraph (line 994): "Its C is the completion of an algebraic closure of a complete discretely valued field of mixed characteristic with perfect residue field, which includes the present C" | PadicHodgeTheory Conventions (its line 19): K complete discretely valued, mixed characteristic, perfect residue field, `C=(K̄)^∧`. Here (line 27): K the same with k also countable. | True; the sentence it replaces ("a finite extension of Q_p") was not what the supplier says |
| Same paragraph: §2.7 applied to smooth proper X, U=X∖Z, Z nowhere dense closed analytic | Supplier needs X reduced proper, U dense smooth Zariski open: X smooth ⇒ reduced; U open in smooth X ⇒ smooth; Z nowhere dense ⇒ U dense. Output: Y∖π⁻¹(U)=π⁻¹(Z), reduced, a strict normal crossings divisor. Surjectivity: π(Y) closed ⊇ U dense ⇒ π(Y)=X. | The three properties the dropped contract asked for (surjective, isomorphic over U, π⁻¹(Z)_red SNC) all follow |
| §3.4 (sampled; *Needs:* line 631 changed), nonnegative de Rham slopes of X∖Z | Z=∅: U=X, Y=X, empty divisor, proper case. Z=X: route first discards components inside Z, U=∅, all groups 0. Z a component-free proper closed subset of connected smooth X: nowhere dense, as §2.7 needs. CN25 Theorem 8.1(c) proof (CN25 line 2501, p. 51): proper π with π⁻¹(Z)_red SNC, then U=X′∖D. | README route agrees with the source and with the supplier's hypotheses; the reduction to nowhere dense Z is in the route, as the citation needs |
| Label change VB1 → Layer 2, VB2 → Layer 4, VB3 → Layer 5 in the *Needs:* of §§0.2–0.6, 0.8, 0.9, 2.1, 2.5, 4.1, 5.4 and the Layer 4 Dependencies | Supplier at this head: Layer 2 spans its lines 337–715, Layer 4 920–1017, Layer 5 1018–1641. Units: Slope-sensitive cohomology 506, Untilts 568, HN filtration 659 (Layer 2); classification 966, Hom/Ext calculus 974 (Layer 4); fundamental untilt sequence 1062, Le Bras 1402, Euler–Poincaré 1474, curvature-zero modules 1518, VS Hom vanishing 1526, countable inverse systems 1600 (Layer 5). | Every unit lies in the layer now named |
| Layer 3 Dependencies (line 691), list of contracts | Slugs listed: 7, none of them the dropped one; `gap:` tokens at head: 15, each once. | Consistent with line 994 |
| Title, "Close 54 declared supplier gaps" | Gap slugs, merge base against head, per README: 7+1+1+8+6+2+8+4+2+3+3+3+5+1=54 removed in 14 READMEs, 0 added. | Agrees |
| Description, this roadmap: "6 more declarations are closed in their consumer", "Twelve further … stay declared" | Base 23 slugs, head 15; removed 8 = 6 closed here (two citations: period-lattice-gluing, proper-pair-resolution-over-c; four own targets) + 2 cited to new units. Head 15 = 3 in the table + 12. | Agrees |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `aa3a6a0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.2 (line 97) | VectorBundlesAndIsocrystals Layer 2, Untilts and completed local rings | yes, this head, line 568 | yes | label changed |
| §0.2 | PhiGammaModulesAndIwasawaCohomology §1.0c | yes, line 524 | yes, as before | unchanged |
| §0.3 (line 121) | VectorBundlesAndIsocrystals Layer 2, Harder–Narasimhan filtration of geometric bundles | yes, line 659 | yes | label changed |
| §0.3 | PadicHodgeTheory §5.2 | yes, line 944 | yes, as before | unchanged |
| §0.4 (line 142) | VectorBundlesAndIsocrystals Layer 2, Slope-sensitive cohomology; Layer 4, Geometric classification and Hom/Ext calculus | yes, lines 506, 966, 974 | yes | label changed |
| §0.4 | PadicHodgeTheory §§3.4–3.5 | yes, lines 632, 659 | yes, as before | unchanged |
| §0.5 (line 169) | VectorBundlesAndIsocrystals Layer 2, Slope-sensitive cohomology; Layer 5, Le Bras equivalence and Euler–Poincaré height formula | yes, lines 506, 1402, 1474 | yes | label changed |
| §0.5 | PadicHodgeTheory §§0.4–0.5; PhiGammaModulesAndIwasawaCohomology §1.0c | yes, lines 105, 176; 524 | yes, as before | unchanged |
| §0.6 (line 184) | VectorBundlesAndIsocrystals Layer 5, The fundamental untilt sequence and degree-one divisors | yes, line 1062 | yes | label changed |
| §0.6 | CrystallineCohomology §CR.4.7; PadicHodgeTheory §0.5 | yes, lines 6547; 176 | yes, as before | unchanged |
| §0.8 (line 215), §0.9 (line 230) | VectorBundlesAndIsocrystals Layer 5, Curvature-zero finite-length modules; VS Hom vanishing from torsion period modules | yes, lines 1518, 1526 | yes | label changed |
| §2.1 (line 407) | VectorBundlesAndIsocrystals Layer 5, finite BC realization of coherent cohomology | yes: Le Bras equivalence, line 1402, in Layer 5 | yes, as before | label changed; described, not titled |
| §2.5 (line 477) | VectorBundlesAndIsocrystals Layer 5, Euler–Poincaré height formula; Layer 2, Slope-sensitive cohomology | yes, lines 1474, 506 | yes | label changed |
| §3.4 (line 631) | PadicHodgeTheory §2.7, Analytic log resolution | yes, on main, line 524, target at line 538 | yes: reduced proper X/C, dense smooth Zariski open U, over the Conventions' C (line 19), which covers this roadmap's | the contract removed; see the table above |
| §4.1 (line 719); Layer 4 Dependencies (line 823) | VectorBundlesAndIsocrystals Layer 5, Countable inverse systems of BC objects | yes, line 1600 | yes, as before | label changed |
| §5.4 (line 884) | VectorBundlesAndIsocrystals Layer 5, VS Hom vanishing from torsion period modules | yes, line 1526 | for B_dR⁺ and B_dR; the B_st use is the carried question | label changed |
| §5.4 (line 884) | VectorBundlesAndIsocrystalsPartII §§2.7–2.8, 2.15 | yes, lines 452, 476, 498 | yes, as before | unchanged |
| §0.8 (line 215) | VectorBundlesAndIsocrystalsPartII §6.6, Vanishing and exactness in nonpositive curvature | yes, this head, line 1115 | yes: `Ext¹_VS(W, B_dR) = 0` for a classical BC of curvature ≤0, which covers the finite-length quotient | unchanged |
| §2.5 (line 477) | VectorBundlesAndIsocrystalsPartII §5.1, Filtered quasi-Banach–Colmez spaces | yes, this head, line 943 | yes: height is the sum of the two outer BC heights and agrees with the BC height on classical BCs | unchanged |
| §4.3 (line 747) | VectorBundlesAndIsocrystals Layer 5, Countable inverse systems of BC objects | yes, this head, line 1600 | yes: a countable tower of BC objects is Mittag–Leffler, as the R¹lim vanishing of the finite BC quotients uses | label changed |
| §5.5 (line 900) | VectorBundlesAndIsocrystals Layer 5, VS Hom vanishing from torsion period modules | yes, this head, line 1526 | yes: stated for maps to B_dR⁺ and B_dR, and §5.5 maps into B_cris⁺ ⊆ B_dR⁺ | label changed |
| §5.5 (line 900) | PadicHodgeTheory §0.4, Crystalline periods and divided Frobenius | yes, on main, line 105 | yes: B_cris⁺ with its Frobenius and its embedding into the de Rham ring | unchanged |

- Source locators read against the text, 1: CN25 Theorem 8.1(c), proof (CN25 lines 2501–2506, p. 51), for the sampled §3.4. The other sampled targets that fall in the changed lines (0.4, 0.5, 0.6, 0.8, 2.1, 2.5) change only a supplier label; their locators stand as previously read.
- Cross-roadmap citations resolved on main or at this head: the 22 rows above (24 sections opened).
- Record: against the merge base no heading, layer or item is removed or retitled; two headings added; no Lean declaration added or removed.
- Dependency check: `depcheck: 35 roadmaps, 154 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed at this head (a note on the bare `import Mathlib`, never a remark). `lake env lean` on `TauCetiRoadmap/CstConjectureForDaggerVarieties/Suggested.lean`: exit 0, no output; the file declares nothing and is unchanged, so the signature and one-tactic probes have no case.
- Changes outside the pull request's own 24 folders against main: none.
- Description against the head for this folder: the bullet on the six declarations closed here (the two citations, §1.0c and §2.7, with the sentence on how §3.4 applies §2.7; §0.4; §0.10; §2.9; §5.5), the three table rows and the sentence on the twelve further declarations all hold. Nothing is removed or renumbered.
- Other open pull requests: one tree-wide revision is reported as merging cleanly with this README; no id this README cites is dropped by an open pull request. The id §7.10.3 that three open pull requests, this one included, add to AlgebraicModuliForArithmeticGeometry is not cited by this roadmap; the second to merge renumbers its addition and its citations.

Overlap check: read VectorBundlesAndIsocrystalsPartII, ProetaleCohomologyOfPAdicCurvesAndTowers, PadicHodgeTheory; analytic log resolution of proper rigid pairs: owner PadicHodgeTheory §2.7, now cited here without a contract of this roadmap's own; nothing else shared by the changed lines.

Source independence: changed passages only; 2 passages compared with 1 source (CN25), none shared (the label changes are names of sections; the new sentence of the contract paragraph is a derivation the source does not write out); largest share CN25, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.

Research link: The roadmap plans the C_st-conjecture for smooth dagger varieties of Colmez and Nizioł (CN25, 2025): the bicartesian comparison for geometric classes and recovery of Hyodo–Kato and de Rham cohomology from pro-étale cohomology. Rests on the README and CN25.

## Not verifiable

- The positivity criterion of §5.5 in general (first question): neither proved nor refuted here.
- The description's sentences about the other 23 folders, beyond the total computed above, were not checked here; each folder has its own review.

## Source issues

- **Misprint** in CN25 at §5.1.2, p. 32: the source says the degree of a filtered module is t_N minus t_H; it should be t_H minus t_N, as Remark 5.5(ii) and the proofs of Lemmas 5.3–5.4 use; affects nothing.
- **Misprint** in CN25 at Lemma 5.3, proof, p. 33: the source says the degree of every subobject of the positive-slope quotient drops by at most one and so stays nonnegative; it should be every quotient object, which is what nonnegative slopes test; affects nothing.
- **Gap** in CN25 at Lemma 5.4, proof, p. 33: the source says to shrink the top nonzero filtration step of M itself by one dimension; it should be done on the positive-slope quotient and pulled back, since a slope-zero summand can carry the top step; affects the proof.
- **Gap** in CN25 at Remark 9.9(ii), p. 58: the source says the elements of M*⊗B_cris all of whose Frobenius iterates lie in M*⊗B_dR⁺ are exactly M*⊗B_cris⁺, without argument; it should be proved, only two inclusions around that set being standard; affects a stated result.

## For the human reviewers

- none
