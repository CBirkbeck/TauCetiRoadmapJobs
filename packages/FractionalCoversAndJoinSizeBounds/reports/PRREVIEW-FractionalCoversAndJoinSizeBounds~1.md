# Review of FractionalCoversAndJoinSizeBounds (pull request #3373 at 665ef57)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, route, Check and worked example was recomputed on degenerate instances (empty vertex and edge types, empty relations, weight-zero edges, `0 ^ 0`, one-element domains, `N e = 1`) and none fails; the eight Lean statements agree with the README and none closes in one tactic. There is one small correction (the lower bound of 3.2 is attributed to a paper the references do not list) and one format note, neither blocking. Two locators (Koutris, Lecture 6, §6.3; Abiteboul, Hull and Vianu, Theorem 6.4.5 and Example 6.4.3) could not be checked against a legally readable text, and the humans have two points to decide.

## C01 — The lower bound of 3.2 is attributed to Atserias, Grohe and Marx, but no listed reference that could be read states it

A reader who wants the source of the tightness statement (some family with `∏ e, N e ^ x e ≤ 2 ^ |V| * |join|`) has nowhere to look. The locator paragraph of 3.2 (README line 309) reads "The bound is Atserias, Grohe and Marx's, with the linear program of Ngo, Ré and Rudra, §3.3, and of Koutris, Lecture 6, §6.3, whose dual gives the instance." Ngo, Ré and Rudra §3.3 (NgoReRudra lines 391–406) sets up the minimising linear program and nothing else; it has no product instance and no factor `2^(−n)`. The paper of Atserias, Grohe and Marx is not in `## References`, and neither is Friedgut's, although 2.1 and 2.2 carry their names.

The route of 3.2 is complete and correct as written, so the statement does not depend on the citation. The smallest change: add the paper of Atserias, Grohe and Marx to the references with the locator of its lower bound (and Friedgut's paper for 2.1), or say in that paragraph that the upper bound is theirs and the lower bound with the constant `2 ^ |V|` is proved here through 3.1.

## N01 — The docstring of `IsJoinTree` says "connected" where the definition says preconnected

`Suggested.lean` line 156 says the edges containing `a` "induce a connected subgraph"; the body and the README use `Preconnected`, which differs for a vertex in no edge (the induced graph is empty: preconnected, not connected). Say "preconnected" in the docstring.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 fractional Shearer | Even-weight law on 3 bits, `x = 1/2` on pairs; 3 independent bits; `ι` empty; uncovered index | `2 log 2 ≤ 3 log 2`; `3 log 2 = 3 log 2`; `0 ≤ 0`; `log 2 > 0` without `hcov` | holds; `hcov` needed | none |
| 1.1 route | Submodularity with `S = F e ∩ (P k ∪ {i_k})`, `T = P k` | `S ∪ T = P k ∪ {i_k}`, `S ∩ T = F e ∩ P k`; term `≥ Δ k`; (M) by `log Σp ≥ log p_c` | correct | none |
| 1.2 packing bound | One bit, `{1}` twice, `β = (1,1)`; two equal bits; two independent bits; empty `F e` | `2 log 2 > log 2` (packing fails); `0 ≤ log 2`; `2 log 2 = 2 log 2`; term `0` | holds; packing needed | none |
| 1.2 route | `S = P k ∪ {i_k}`, `T = G ∪ (F e ∩ P k)` | `S ∩ T = P k` since `P k ⊆ T`, `i_k ∉ T`; `S ∪ T` is the larger set; term `≤ Δ k` | correct | none |
| 2.1 Friedgut | `E` empty; `V` empty; empty `R e` with `x e = 0`; weights `(1,0)` on a doubled edge; uncovered vertex | `1 ≤ 1`; `∏ w e () ^ x e` both sides; `0 ≤ 1`; `1 = 1` via `0 ^ 0 = 1`; `4 > 2` | holds; `hcov` needed | none |
| 2.1 route | Step 3 with `σ ≥ 1`, exponents `x e / σ`; Step 4 with edges `F e \ {v}` | Hölder then `∑ c^σ ≤ (∑ c)^σ` gives the product bound; vertex sums unchanged; `∑ u' = ∑ u` | correct | none |
| 2.2 AGM bound | Doubled edge, weights `1/2, 1/2`, sizes 2, 3; empty `R e`; triangle of full binary relations | `2 ≤ √6 ≈ 2.449`; `0 ≤ 0` or `0 ≤ 1·…`; `8 = 4^(3/2)` | holds | none |
| 2.3 characterisation | Triangle `x = (1/2,1/2,0)`; empty edge of weight `−1`; one-element domain with `x = 0`; `V` empty | join `2 > 2^(1/2)`; `0^(−1) = 0`, bound holds, not a cover; `≤ 1 ≤ 1`, not a cover; both sides true | iff holds; both hypotheses needed | none |
| 3.1 product instances | `d = ⌊exp y⌋₊`; path `N = (1,1)`, `y = (3,−3,3)`; `V` empty; vertex in no edge | `d ≥ exp(y)/2` in both cases; `exp 3 ≈ 20.1 > 8`; `1 ≤ 1`; `ncard = 0 < exp` | holds; `y ≥ 0`, `hcov` needed | none |
| 3.2 worst-case size | Triangle `N = 4`; all `N e = 1`; `V` empty with empty edges; LP in standard form on `E ⊕ V` | `8 = 4^(3/2)`; bound `1`, single tuple; `1 ≤ 1`; dual rows give `∑_{a∈F e} y ≤ c e`, `y ≥ 0`, values equal | holds; matches `linearProgramming_duality` | C01 (citation only) |
| Layer 3 Examples | `ρ*` of triangle, `K₄`, four sets `univ \ {i}`, 5-cycle, 2-edge path | `3/2`, `2`, `4/3`, `5/2`, `2` | correct | none |
| `IsJoinTree` | Triangle paths; star on the four-edge schema; vertex in no edge | every path leaves two ends sharing a vertex outside the middle; star connected for A–G; empty graph preconnected | determines join trees | N01 |
| 4.1 consistency | Triangle "equal, equal, different"; one edge plus a vertex with empty domain; repeated edges; leaf-removal step | pairwise consistent, join empty, no join tree; join empty without `hcov`; forces `R e = R f`; `F ℓ ∩ U' ⊆ F p` | holds; both hypotheses needed | none |
| Scope: integer Shearer from 1.1 and 2.2 | Every index in `≥ k ≥ 1` sets, weights `1/k` | cover sums `≥ 1`; `|T| ≤ ∏ |T_F|^(1/k)` as `T ⊆` join of its restrictions | correct | none |

- Source locators checked against the text: 9 (MadimanTetali Proposition II, p. 6, line 643, and Corollary I, p. 4, line 493; Ngo2018 Theorem 4.1, p. 9, line 501, the `0^0` footnote line 623, Corollary 4.2, p. 10, line 709, §3.1 line 408; NgoReRudra §3.1 with (6), lines 313–324, §3.3 lines 391–406).
- Library declarations opened at the pin: 18 Mathlib names of the contracts, all present with the stated content (for example `ENNReal.lintegral_prod_norm_pow_le`, `Mathlib/MeasureTheory/Integral/MeanInequalities.lean` line 241; `finsum_one`, `Mathlib/Data/Set/Card/Arithmetic.lean` line 47; `SimpleGraph.IsTree.exists_vert_degree_one_of_nontrivial`, `Mathlib/Combinatorics/SimpleGraph/Acyclic.lean` line 532; `Hypergraph`, `Mathlib/Combinatorics/Hypergraph/Basic.lean` line 73). Tau Ceti at the pin has no entropy of labels, Shearer inequality, join or join tree.
- Cross-roadmap citations resolved: 5 (ApproximationGuarantees §1.1 `IsFractionalCover`, `Suggested.lean` line 30, identical body; ConvexAnalysisAndDuality §5.3 `linearProgramming_duality`, `Suggested.lean` line 622; EntropyAndSourceCoding §1.1 `labelEntropy`, `subLabel`, `labelEntropy_subLabel_union_add_inter_le` and §1.2 at its open head, identical bodies; ProbabilisticAndMetricNumberTheory §5.1a; EntropyCountingInGraphs scope).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The one supplier not on main, EntropyAndSourceCoding, is an open pull request adding a new folder, and the description names it.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FractionalCoversAndJoinSizeBounds/Suggested.lean` gives eight `sorry` warnings and nothing else. `#check`-level signatures compared with the README for all 13 declarations: no hypothesis lost (`subLabel` does not use `[MeasurableSpace Ω]`, as at its owner). One-tactic probe (`rfl`, `simp` with the definitions unfolded, `infer_instance`, `positivity`, `trivial`) on a scratch copy: 0 of 8 close.
- Headlines: all eight README targets are stated in `Suggested.lean`; none is unstatable; no sorry'd data, no `set_option`, single `import Mathlib`. The automatic checks all passed. No change outside the folder.
- Pull-request text read against the head: title and description agree with it (new roadmap, 8 theorems, 5 definitions, suppliers as named).
- Overlap check: read EntropyCountingInGraphs, EntropyAndSourceCoding, InformationTheoreticCryptography, RateDistortionTheory, WeisfeilerLemanAndFractionalIsomorphism, LovaszLocalLemma, AsymptoticSpectra, ApproximationGuarantees (and ClassicalErgodicTheory §4.6); shared objects: `IsFractionalCover`, owner ApproximationGuarantees §1.1 (copied, cited); `labelEntropy`, `subLabel`, submodularity and integer Shearer, owner EntropyAndSourceCoding §1.1–1.2 (copied or cited); nothing else shared.

Source independence: 10 passages compared with 3 sources (MadimanTetali, Ngo2018, NgoReRudra), none shared; largest share MadimanTetali and NgoReRudra, 4 each of 15 locators; contents compared with both: independent (one layer draws on each, no run of sections matched). Koutris and AHV could not be read.

Research link: Layers 2 and 3 are the join size bound of Atserias, Grohe and Marx and Friedgut's inequality, the basis of worst-case optimal join algorithms (Ngo 2018; Ngo, Ré and Rudra); Layer 1 is the weak fractional form of Madiman and Tetali (2010). Rests on the README's sources, read.

## Not verifiable

- 3.1 and 3.2, Koutris, Lecture 6, §6.3: the lecture notes could not be obtained from a place classified as legal (the notes' address was not accepted as an author's page); the locator and the description "with domains of size `2^(w_i)`" were not checked.
- 4.1 and the Layer 4 Examples, Abiteboul, Hull and Vianu, Theorem 6.4.5, p. 132, Example 6.4.3 and Exercise 6.30: the chapter could not be obtained from a place classified as legal; the numbering of the four conditions, the page and the account of the book's proof were not checked. The mathematics of 4.1 and of the example was verified independently.

## Source issues

- none

## For the human reviewers

- **Scope.** The README's references are two arXiv surveys, one arXiv article (IEEE Trans. Inform. Theory 2010), lecture notes and a textbook; the papers of Friedgut and of Atserias, Grohe and Marx are named but not listed (README lines 161, 212, 309).
- **Licence.** The lecture notes of Koutris and the chapter of Abiteboul, Hull and Vianu are cited by web address (README lines 511–515); neither host could be classified, and neither text was read.
- **Licence.** README lines 432–462 describe five public Lean developments, one under a notice restricting machine-learning use (line 439), and say nothing is taken; those repositories were not opened, so `Suggested.lean` was not compared with them.
