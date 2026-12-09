# Review of StableRegularity (pull request #4820 at e57f114)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the README and of `Suggested.lean` was recomputed by hand, including the counterexample to the published Claim 5.13(3), the bridge lemma, the sampling estimate and the parameter calculation behind the bounds `2(8/ε)^t` and `2(4/ε)^(2t)`, and all of them hold; the locators into the published paper and the published Notes agree with the text. There are three small corrections and one format note, none blocking. Two points are left for the human reviewers: the route and the numerical bounds are this roadmap's own and appear in no refereed source, and the README says that a published claim is false.

## C01 — Seven proved declarations of the Lean file hold by unfolding or mirror a Check, so they ask an implementer for nothing

`IsExcellent.isUniformPair` is the second component of the definition of `IsExcellent` (its proof is `hA.2 B hB`, line 128); `halfGraph_adj_inl_inr`, `mem_disagree_false`, `mem_disagree_true` and `exists_sides_of_not_isGood` unfold one definition each; `HasSpecialTreeIn.hasSpecialTree` forgets one conjunct; and `hasOrderProperty_halfGraph` is the first Check of §0.1, as its docstring says. A reader who takes the file as the list of what the finished roadmap is tested against cannot tell these from the targets.

Those that the proof of §3.1 uses could be marked as its auxiliary steps (a `private` prefix, or one sentence in the module docstring); `IsExcellent.isUniformPair` and `hasOrderProperty_halfGraph` could be marked as sanity checks of the definitions. The statements may stay.

## C02 — Claims 5.6 and 5.17 are stated in the source for two tolerances; the README cites them for the diagonal case without saying so

The README says "with `ε = ζ`" for Definition 5.2(2) in §2.1, but cites Claim 5.6 for `IsUniformPair G ε A B` and Claim 5.17 for §6.1 with no such clause. In the paper Claim 5.6 is about `(ε, ζ)`-uniform pairs and Claim 5.17(1)–(2) bounds the disagreeing pairs by `ε + ζ` and `(ε + ζ)/ξ` for independent `ε, ζ, ξ` (pp. 1576 and 1581); only its "in particular" clause is the statement of §6.1. A reader who opens the locator finds a more general statement than the one cited.

Adding "with `ε = ζ`" at the two citations (and "the final clause of Claim 5.17" in §6.1) would do. The two-tolerance definitions would also be a natural carrier: the route of §2.2 proves, with no change, that an `η`-good set is `(η/(1 − 2ζ), ζ)`-excellent, and `(ε, ζ)`-excellence is monotone in `ε`, which is exactly what fails on the diagonal in the Check of §4.2. That is offered, not asked.

## C03 — The hypothesis `η + γ < 1/2` of the splitting lemma is not used

In §4.2 (and in `exists_isEquipartition_isGood`, line 266) the hypothesis `η + γ < 1/2` enters neither the statement's truth nor the route: the exceptional set of a vertex is determined by its trace once one vote is fixed per trace, so there are at most `2 · #(traces G P)` exceptional sets whatever `η` is, and the estimate of §4.1 has no restriction on `η + γ`. The union bound `r · 2 · Σ_{i ≤ k} C(n, i) · (n + 1) · exp(−2γ²n/r²) → 0` then gives the lemma for every real `η` and every `γ > 0`. The hypothesis could be dropped, or the README could say that it is kept only because tolerances are taken in `(0, 1/2)` throughout.

## N01 — Six declarations of `Suggested.lean` have no docstring

`halfGraph_adj_inl_inr`, the `DecidableRel` instance for `halfGraph`, `HasSpecialTreeIn.hasSpecialTree`, `exists_sides_of_not_isGood`, `mem_disagree_false` and `mem_disagree_true`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.1 order property, half-graph (Def. 2.3, p. 1555) | `k = 0, 1, 2`; `halfGraph k`; edge `uv` | `k=0` always holds; `k=1` iff `V` nonempty; `k=2` iff an edge; `inl i ~ inr j ⟺ i<j` gives both clauses | true; locator agrees | none |
| §0.2 special trees, tree bound (Def. 2.11; Rem. 2.12; Notes Fact 1.7(1), p. 418) | `k = 0, 1, 2`; heights 0, 1 | `k=0`: hypothesis false. `k=1`: `V` empty, no leaves. `k=2`: edgeless, no height-1 tree; claimed height `14`. Source: `k∗∗ < 2^(k+2) − 2` | true; weaker than source | none |
| §1.1 trace bound (Claim 2.6, p. 1555) | `A = ∅`; `V` empty; shattered `k`-set; power-set graph | `A=∅`: `1 ≤ 1`; `V` empty: `0 ≤ 1`. Shattered `S`: `bⱼ` with trace `{sᵢ : i<j}` gives `k`-order. Power-set graph: `2^n` traces, has `n`-order | true | none |
| §2.1 good, excellent, uniform (Def. 5.2, Rem. 5.3, Claim 5.6, pp. 1574–1576) | `∅`; singleton; `K_{3,3}`; `X = Y` | `∅`: `0 < 0` fails if `V ≠ ∅`. Singleton: `0 < ε`. `K_{3,3}`: 0 disagreements. Vote unique: two votes give `#P < 2η#P` | definitions are the source's at `ε = ζ` | C02 |
| §2.2 bridge | `V` empty; `η ≤ 0`; `δ → 1/2`; no bad vertex | bad `a` disagrees on `> (1−2δ)#B₀`; pairs `< η#A#B₀`; so bad `< η#A/(1−2δ) ≤ δ#A`. Empty `V`: `0<0` fails | true; `Nonempty` needed | none |
| §3.1 extraction (Claim 5.4(II), p. 1575) | `t = 1`; `q = 1`; `s = q` | proved in the file; `t=1`: both sides `≥ s/q ≥ 1`, nonempty, a height-1 tree | elaborates without `sorry` | none |
| §4.1 sampling | `r = 1`; `n = 0`; mode of `Bin(n, 1/r)` | `r=1`: count `0`. `n=0`: hypothesis false. `⌊(n+1)/r⌋ = n/r`; mode mass `≥ 1/(n+1)`; proxy `n/4`, tail `exp(−2γ²n/r²)` at `τ = γn/r` | true | none |
| §4.2 splitting; Check on Claim 5.13(3) (p. 1578) | seven-vertex `A`; `m`-fold twins; all tests `B` by `c = #(B ∩ {bⱼ})` | `A`: 2 `< 7/3`. `c=3`: `B` good only if `#B>6`, then no failure. `c=2`: three failures need `#B≤3`, not good. `2/5`: `3 ≥ 2.8` | Check true; lemma true | C03 |
| §5.1 redistribution | `L = ∅`; `B` nonempty | proved in the file; `η#B + #L = (η + #L/#B)#B ≤ (η + #L/#B)#(B ∪ L)` | elaborates without `sorry` | none |
| §5.2 Theorem 5.18 (p. 1582) | `ε = 1/4`; `t = 0, 1`; `k = 0, 1`; `X = Y`; `#A < N` | `1/q ≤ ε/6`; `R/(#A−R) < 1/(q−1) ≤ 4ε/23`; `1/s ≤ ε/24`; sum `39/92 · ε < ε/2 ≤ ε(1−2ε)` iff `ε ≤ 1/4` | true; quantifiers as published | none |
| §5.3 bound | `t = 0, 1`; `q = ⌈6/ε⌉` | `#A/s < 2q^t` iff `#A > 2q^t`; `q ≤ 6/ε + 1 ≤ 8/ε`; `2 < 3 + ε`. `t=0`: `W` empty, vacuous for `N=1` | true; within Theorem 5.18(4) | none |
| §6.1 uniform implies regular (Claim 5.17, p. 1581) | `B = ∅`; `u ≤ 0`; `σ = 0, 1` | `B=∅` or `u≤0`: hypothesis false. Disagreeing pairs `< 2u#A#B`; on `A′×B′` `< (2u/ε)#A′#B′ ≤ ε#A′#B′`; both densities same side of `σ` | true against Mathlib's `IsUniform` | C02 |
| §6.2 Conclusion 5.19 (pp. 1583–1584) | `ε = 2/5`; `ε → 1/2` | `ε²/2 ≤ ε(1−2ε)` iff `ε ≤ 2/5`; `2(8/u)^t = 2(16/ε²)^t = 2(4/ε)^(2t)`; published `(3+ε²/2)(16/ε²)^(k∗∗)` | true | none |

- Source locators checked against the text: 13 (Definition 2.3, Definition 2.11 with Remark 2.12, Claim 2.6, Definition 5.2, Remark 5.3, Claim 5.4, Claim 5.6, Claim 5.13, Claim 5.17, Theorem 5.18, Conclusion 5.19 and p. 1552 of the published paper; Fact 1.7(1) and the definition of `k`-edge stability in the published Notes). The arXiv version of the Notes numbers the fact 1.6; the README cites the published numbering, which is right.
- Library declarations opened at the pins: `Finset.Shatters`, `Finset.shatterer`, `Finset.vcDim`, `Finset.card_le_card_shatterer`, `Finset.card_shatterer_le_sum_vcDim` (it does require `[Fintype α]`) in `Mathlib/Combinatorics/SetFamily/Shatter.lean`; `SimpleGraph.IsUniform` in `Mathlib/Combinatorics/SimpleGraph/Regularity/Uniform.lean`; `SimpleGraph.edgeDensity` in `Mathlib/Combinatorics/SimpleGraph/Density.lean`; `ProbabilityTheory.HasSubgaussianMGF.measure_ge_le` in `Mathlib/Probability/Moments/SubGaussian.lean`; `TauCeti.Probability.hasSubgaussianMGF_of_bounded_differences` in `TauCeti/Probability/McDiarmid.lean` (variance proxy `Σ cᵢ²/4`, one measure on every coordinate, as the contract says).
- Duplication by object: no half-graph, order property, special tree, good or excellent set in the pinned Mathlib or Tau Ceti, in a roadmap on main or in an open roadmap pull request.
- Cross-roadmap citations: none to resolve (the README consumes no roadmap; Regularity is named as related, not consumed).
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with ten `declaration uses sorry` warnings and nothing else; no `set_option`, no sorried data. The elaborated types were compared with the README statements; the two binders reported as dropped are `[DecidableRel G.Adj]` under an explicit `omit`, on statements that do not use it. One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on a copy: none of the ten closes.
- Pull request text: the layer list, the ten admitted targets, the four proved items and the pins (Lean v4.36.0-rc2, Mathlib 1b1ccf4b0, Tau Ceti 2fd255d99) agree with the head.
- Downstream use: Theorem 5.18, 7 clauses: graph → Mathlib `SimpleGraph`; no `k`-order property → §0.1; finite `A` → `Finset`; equipartition → Mathlib `Finpartition.IsEquipartition`; at most `m` parts, `m, N` before the graph → §5.2; excellent parts → §2.1; uniform pairs → §2.1. Downstream use: Conclusion 5.19, 3 further clauses: regular pairs → Mathlib `SimpleGraph.IsUniform`; density dichotomy → Mathlib `SimpleGraph.edgeDensity`; bound → §5.3 with §0.2. Both are stated in `Suggested.lean` and elaborate.

Overlap check: read Regularity, OnlineLearningAndLittlestoneDimension, StatisticalLearningTheory; nothing shared (shattering and the VC dimension are Mathlib's in all of them, and this roadmap cites Mathlib for them).

Source independence: 13 passages compared with 2 sources, none shared; largest share MalliarisShelah2014, 11 of 13 locators; contents compared with MalliarisShelah2014: independent (the roadmap covers two definitions and one claim of its §2 and its §5; Layers 2.2, 4 and the route of Layer 5 are the roadmap's own, and the order of the rest is forced by the `*Needs:*` lines of §§3.1, 4.2, 5.2 and 6.2).

Research link: The headline targets are Theorem 5.18 and Conclusion 5.19 of Malliaris–Shelah (2014); their Notes (2021) name the later work that builds on it, by Terry–Wolf in the arithmetic setting and by Ackerman et al. for hypergraphs. Rests on the README's sources, as read.

## Not verifiable

- Hodges, *Model Theory*, Lemma 6.7.9: no legal copy was read. The paper (Remark 2.12) and the Notes (Fact 1.7) both cite it at p. 313 for the tree bound, and the README's own statement rests on the Notes' Fact 1.7(1), which was read.

## Source issues

- **Error** in MalliarisShelah2014 at Claim 5.13(3), p. 1578: the source says a large `ε`-excellent set splits into `r` equal pieces that are `ε′`-excellent, for every `ε′ > ε` and `r ≥ 1`; it should be that the pieces are `ε′`-good, or excellent with the test tolerance kept at `ε`: already for `r = 1` a `1/3`-excellent set need not be `2/5`-excellent; affects the proof.
- **Error** in MalliarisShelahNotes2021 at Corollary 1.16, p. 421: the source says the same splitting of an `ε`-excellent set into `ζ`-excellent pieces for every `ζ > ε`; it should be as in the previous item (the same seven-type example, which is `8`-edge stable, refutes it); affects the proof.

## For the human reviewers

- Scope: §2.2, §§4.1–4.2, the parameter calculation of §5.2 and the bounds `2(8/ε)^t`, `2(4/ε)^(2t)` of §§5.3, 6.2 are the roadmap's own and stated in no refereed source; this review recomputed them by hand and found them correct.
- Scope: the README (§4.2 Checks, References) says that the published Claim 5.13(3) is false. The counterexample was recomputed here over every test set and holds; the Notes' Corollary 1.16 repeats the claim.
- Licence: `Suggested.lean` carries about 120 lines of finished proofs (§§3.1, 5.1); it was not compared with public formalisations outside the pinned libraries.
