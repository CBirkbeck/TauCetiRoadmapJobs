# Review of FractionalCoversAndJoinSizeBounds (pull request #3373 at 14704a7)

**Verdict:** accepted

**Summary.** Accepted: no finding. The eight statements, their routes, every Check and every worked example were recomputed on degenerate instances (empty vertex and edge types, empty relations and domains, weight-zero edges, `0 ^ 0`, one-element domains, `N e = 1`, the zero measure) and none fails; the restatement of Layer 1 on the library's `TauCeti.labelEntropy` and the library facts it cites agree with the pinned files, and none of the eight theorems closes in one tactic. One small correction and two format notes remain, none blocking; the correction and the first note are the two remarks of the previous review, which this head leaves as they were. Two sources (Koutris's lecture notes; Abiteboul, Hull and Vianu) could not be read from a legal place, and the humans have three points to decide.

## C01 — The lower bound of 3.2 is attributed to Atserias, Grohe and Marx, but no listed reference that could be read states it

A reader who wants the source of the tightness statement (some family with `∏ e, N e ^ x e ≤ 2 ^ |V| * |join|`) has nowhere to look. The locator paragraph of 3.2 (README line 313) reads "The bound is Atserias, Grohe and Marx's, with the linear program of Ngo, Ré and Rudra, §3.3, and of Koutris, Lecture 6, §6.3, whose dual gives the instance." Ngo, Ré and Rudra §3.3 (NgoReRudra lines 391–406) sets up the minimising linear program and nothing else: no product instance, no factor `2^(−n)`. The papers of Atserias, Grohe and Marx and of Friedgut are not in `## References`, although 2.1, 2.2 and 3.2 carry their names. This is the previous review's C01; the paragraph is unchanged.

The route of 3.2 is complete and correct, so the statement does not rest on the citation. The smallest change: say in that paragraph that the upper bound is theirs and that the lower bound with the constant `2 ^ |V|` is proved here through 3.1; or add the two papers to the references with the locators of the results used.

## N01 — The docstring of `IsJoinTree` says "connected" where the definition says preconnected

`Suggested.lean` line 132 says the edges containing `a` "induce a connected subgraph"; the body and the README use `Preconnected`, which differs for a vertex in no edge (the induced graph is empty: preconnected, not connected). Say "preconnected" in the docstring. (The previous review's N01; unchanged.)

## N02 — The scope's "the case of 1.1 with every weight `1/k`" needs `k ≥ 1`

In `## Scope and ownership` (README lines 421–423) the library's entropy form of Shearer's lemma, `TauCeti.mul_labelEntropy_le_sum_labelEntropy_restrict`, also allows `k = 0`, where it says `0 ≤ ∑ j, H(X_(F j))` and is no case of 1.1; the counting form already assumes `k ≠ 0`. Add "for `k ≥ 1`".

## Verified sound

**Previous review (at 665ef57).** It had no finding. C01 (attribution of the lower bound of 3.2): not repaired, the paragraph at README line 313 is word for word the same; raised again as C01. N01 (`IsJoinTree` docstring): not repaired, `Suggested.lean` line 132 still reads "induce a connected subgraph"; raised again as N01.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 fractional Shearer (sampled) | Even-weight law on 3 bits, `x = 1/2` on pairs; 3 independent bits; `ι` empty; zero measure; uncovered index | `2 log 2 ≤ 3 log 2`; `3 log 2 = 3 log 2`; `0 ≤ 0`; `0 ≤ 0`; `log 2 > 0` without `hcov` | holds; `hcov` needed | none |
| 1.1 route | (S) with `S = F e ∩ (P k ∪ {i_k})`, `T = P k`, `i_k ∈ F e` | `S ∪ T = P k ∪ {i_k}`, `S ∩ T = F e ∩ P k`; term `≥ Δ k`; fibres of `S \ T`, `T \ S` measurable by the library lemma | correct | none |
| 1.2 packing bound (sampled) | One bit, `{1}` twice, `β = (1,1)`; two equal bits; two independent bits; `F e = ∅` | `2 log 2 > log 2` (packing fails); `0 ≤ log 2`; `2 log 2 = 2 log 2`; term `H(X) − H(X) = 0` | holds; packing needed | none |
| 1.2 route | `S = P k ∪ {i_k}`, `T = G ∪ (F e ∩ P k)` | `S ∩ T = P k` (as `G ∪ F e = univ`, `i_k ∉ G`); `S ∪ T = G ∪ (F e ∩ (P k ∪ {i_k}))`; term `≤ Δ k` | correct | none |
| 2.1 Friedgut (sampled) | `E` empty; `V` empty; empty `R e` with `x e = 0`; doubled edge, weights `(1,0)`, `w = (1,0)`; empty domain; uncovered vertex | `1 ≤ 1`; `∏ w e () ^ x e` both sides; `0 ≤ 1`; `1 = 1` by `0 ^ 0 = 1`; `0 ≤ RHS`; `4 > 2` | holds; `hcov` needed | none |
| 2.1 route | Step 3, `σ ≥ 1`, exponents `x e / σ`; Step 4 on `W \ {v}` | Hölder, then `∑ c^σ ≤ (∑ c)^σ`; `E_v ≠ ∅` since sum at `v` is `≥ 1`; `∑ u' = ∑ u` | correct | none |
| 2.2 AGM bound (sampled) | Doubled edge, weights `1/2, 1/2`, sizes 2, 3; empty `R e`; triangle of full binary relations | `2 ≤ √6 ≈ 2.449`; `0 ≤ 0` (`x e > 0`) or `0 ≤ 1·…`; `8 = 4^(3/2)` | holds | none |
| 2.3 characterisation (sampled) | Triangle `x = (1/2,1/2,0)`; empty edge of weight `−1`; one-element domain, `x = 0`; `V` empty | join `2 > 2^(1/2)`; `0^(−1) = 0`, `1^(−1) = 1`, bound holds, not a cover; join `≤ 1 ≤ 1`, not a cover; both sides true | iff holds; both hypotheses needed | none |
| 3.1 product instances (sampled) | `d = ⌊exp y⌋₊`; path, `N = (1,1)`, `y = (3,−3,3)`; `V` empty; vertex in no edge | `d ≥ exp(y)/2` in both cases, `∏_{F e} d ≤ N e`; `exp 3 ≈ 20.09 > 8`; `1 ≤ 1`; `ncard = 0` | holds; `y ≥ 0`, `hcov` needed | none |
| 3.2 worst-case size (sampled) | Triangle `N = 4`; all `N e = 1`; `V` empty; program on `E ⊕ V` against the library statement | `8 = 4^(3/2)`; bound `1`, `y = 0`, one tuple; `x = 0`, `1 ≤ 1`; dual columns give `∑_{F e} y ≤ c e`, `−y a ≤ 0`, `c·x = ∑ y` | holds; hypotheses of duality met (feasible `x = 1`, slack `deg − 1`; bounded below by `0`) | C01 (citation only) |
| Layer 2 and 3 Examples | Loomis–Whitney weights; `K₄`; `ρ*` of triangle, `K₄`, four sets `univ \ {i}`, 5-cycle, 2-edge path | vertex sums `(n−1)/(n−1) = 1`; `3·1/3 = 1`, `N^(6/3)`; `3/2`, `2`, `4/3`, `5/2`, `2` | correct | none |
| `naturalJoin` | `V` empty; vertex in no edge; empty `R e` | `{()}` or `∅`; infinite over `ℕ`, `ncard = 0`; `∅` | intended object; injectivity under `hcov` gives finiteness | none |
| `IsJoinTree` | Triangle; star on the four-edge schema; vertex in no edge; `E` empty | every path has ends sharing a vertex outside the middle; star connected for each of A–G; empty induced graph preconnected; no tree | determines join trees | N01 |
| 4.1 consistency (sampled) | Triangle "equal, equal, different"; one edge plus a vertex with empty domain; `V` empty; some `A a` empty with `hcov`; leaf step | pairwise consistent, join empty, no join tree; join empty without `hcov`; all `R e` nonempty or all empty; all `R e` empty; `F ℓ ∩ U' ⊆ F p` | holds; both hypotheses needed | none |
| Scope: integer Shearer from 1.1 and 2.2 | Every index in `≥ k ≥ 1` sets, weights `1/k`; `k = 0` | sums `≥ 1`; `#T ≤ ∏ #T_j^(1/k)` since `T ⊆` join of its restrictions; `k = 0` not a case of 1.1 | correct for `k ≥ 1` | N02 |

Citations of other roadmaps (none stands in a `*Needs:*` line; all are in `## Scope and ownership`):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | ApproximationGuarantees §1.1 | yes, on main, "1.1 Covers and fractional covers" | yes: `IsFractionalCover` and weak duality | realised at the pin as `TauCeti.IsFractionalCover`, `.sum_le_sum_mul` |
| Scope and ownership | EntropyAndSourceCoding §1.1 | yes, on main, "1.1 Joint labels and submodularity" | yes | realised at the pin in `TauCeti/InformationTheory/LabelEntropy.lean` |
| Scope and ownership | EntropyAndSourceCoding §1.2 | yes, on main, "1.2 Shearer's lemma" | yes: integer multiplicities only | `TauCeti/InformationTheory/LabelEntropy/Shearer.lean` |
| Scope and ownership | ConvexAnalysisAndDuality §5.3 | yes, on main, "5.3 Linear programming" | yes | `Matrix.linearProgramming_duality` at the pin |
| Scope and ownership | EntropyCountingInGraphs | yes, open pull request, new folder | yes: Brégman, Kahn–Lovász, Galvin–Tetali, Kahn–Zhao; no fractional Shearer, no join bound | related roadmap, not a supplier |

- Source locators checked against the text: 10. MadimanTetali Proposition II on printed p. 6 (line 643; covering and packing as in its Definition II, lines 211–215) and Corollary I on printed p. 4 (line 493); Ngo2018 §3.1 (fractional edge cover polytope, line 408), Theorem 4.1 on p. 9 (line 501, induction with Hölder, lines 498–499), the `0^0 = 0` footnote (line 623), Corollary 4.2 on p. 10 (line 709); NgoReRudra §3.1 with (6) (lines 307–324) and §3.3 (lines 391–406).
- Library declarations opened at the pin: 16 Mathlib names of the contracts and `Hypergraph`, all elaborated with `#check` and with the stated content; 9 Tau Ceti names: `IsFractionalCover` and `IsFractionalCover.sum_le_sum_mul` (`TauCeti/Combinatorics/SetFamily/FractionalCover.lean`), `labelEntropy`, `labelEntropy_restrict_empty`, `_univ`, `_mono`, `_union_add_inter_le` (`TauCeti/InformationTheory/LabelEntropy.lean`), `MeasureTheory.measurableSet_preimage_restrict_singleton` (`TauCeti/MeasureTheory/MeasurableSpace/Restrict.lean`), `Matrix.linearProgramming_duality` (`TauCeti/Geometry/Convex/LinearProgramming/Duality.lean`), and the two integer Shearer forms (`TauCeti/InformationTheory/LabelEntropy/Shearer.lean`); the last three files read in source, their object files not being built here. The pinned Tau Ceti has no fractional Shearer inequality, join or join tree.
- Dependency check: `depcheck: 28 roadmaps, 118 edges, 0 problem(s)`; no UPWARD or CYCLE line. The README names no roadmap as a supplier: every `*Needs:*` item is a pinned Mathlib or Tau Ceti declaration or a section of this roadmap.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FractionalCoversAndJoinSizeBounds/Suggested.lean` gives eight `sorry` warnings and nothing else. The elaborated types of all 10 declarations were compared with the README statements: no binder lost, generality equal (1.1 and 1.2 carry `IsZeroOrProbabilityMeasure` and measurable fibres, as the Conventions say). One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`, `trivial`, `positivity`) on a scratch copy: 0 of 8 close.
- Headlines: the eight README targets are the headline theorems and all are stated; none is unstatable; 2 definitions with real bodies, no sorry'd data, no `set_option`, three specific imports. The automatic checks all passed; none set aside. No change outside the folder (README, `Suggested.lean`, `metadata.toml`).
- Pull-request text read against the head: new roadmap, 8 theorems and 2 definitions, one Mathlib and two Tau Ceti modules, suppliers as named; no sentence contradicted.
- Outside Lean developments named in the README, spot-checked in the named files at the named commits: `mul_entropy_le_sum_entropy_map_restrict`, `card_pow_le_prod_card_image_restrict`, `sub_one_mul_entropy_le_sum_entropy_map_restrict_erase`, `card_pow_le_prod_card_image_restrict_erase` (cslib-frontier), `finner_of_compatible` (lean-pool), `globallyConsistent_of_hasFullReducer`, `exists_terminal_earRemoval` (atlas-lean) are there; atlas-lean's `fullJoin` (partial tuples over `ℕ`) and `HasJoinTree` (path form) differ in shape from `naturalJoin` and `IsJoinTree`.
- Overlap check: read EntropyCountingInGraphs, EntropyAndSourceCoding, ApproximationGuarantees, LovaszLocalLemma (and searched DominationInGraphs, CoverTimeBoundsByEffectiveResistance, WeisfeilerLemanAndFractionalIsomorphism and all roadmaps for joins, join trees, Friedgut, fractional Shearer); shared objects: fractional covers, owner ApproximationGuarantees §1.1 (cited, used from Tau Ceti); label entropy, submodularity and integer Shearer, owner EntropyAndSourceCoding §1.1–1.2 (cited, used from Tau Ceti); nothing else shared.

Downstream use: the bound of Atserias, Grohe and Marx (title; 2.2), 5 clauses: hypergraph `F : E → Finset V` with `E` finite → Conventions; every vertex in an edge → `hcov`; fractional cover → `TauCeti.IsFractionalCover`; finite relations and their join → `naturalJoin`; size and real powers → `Set.ncard`, `Real.rpow`.
Downstream use: worst-case join size (3.2), 5 clauses: sizes `N e ≥ 1` → hypothesis; minimising cover → `Matrix.linearProgramming_duality` and `TauCeti.IsFractionalCover.sum_le_sum_mul`; upper bound → 2.2; attaining family → 3.1; constant `2 ^ |V|` → `Fintype.card V`.
Downstream use: fractional Shearer (1.1), 4 clauses: labels with measurable fibres into finite types → hypothesis `hX`; probability or zero measure → `IsZeroOrProbabilityMeasure`; entropy of joint labels → `TauCeti.labelEntropy` with `Finset.restrict`; cover of all indices → `TauCeti.IsFractionalCover` with `hcov`.

Source independence: 15 passages compared with 3 sources (MadimanTetali, Ngo2018, NgoReRudra), none shared; largest share MadimanTetali and NgoReRudra, 4 each of 16 locators; contents compared with both: independent (one layer draws on each, no run of sections matched). Koutris and Abiteboul–Hull–Vianu could not be read.

Research link: Layers 2 and 3 are Friedgut's inequality and the join size bound of Atserias, Grohe and Marx with its tightness, the basis of worst-case optimal join algorithms (Ngo 2018; Ngo, Ré and Rudra 2013); Layer 1 is the weak fractional form of Madiman and Tetali (arXiv 2009). Rests on the README's sources, read.

## Not verifiable

- 3.1 and 3.2, Koutris, Lecture 6, §6.3: the notes' address is not accepted as an author's page and no other legal copy is known; the locator and "with domains of size `2^(w_i)`" were not checked.
- 4.1 and the Layer 4 Examples, Abiteboul, Hull and Vianu, Theorem 6.4.5, p. 132, Example 6.4.3 and Exercise 6.30: the chapter's address is not classified as a legal place; the numbering of the conditions, the page and the account of the book's proof were not checked. The mathematics of 4.1 and of the example was verified independently.
- The README's negative claims about outside Lean developments ("none of them proves …", repositories "searched without a hit" in the description) were not checked beyond the named files.

## Source issues

- none

## For the human reviewers

- **Scope.** The references are two arXiv surveys, one arXiv article, lecture notes and a textbook; the papers of Friedgut and of Atserias, Grohe and Marx are named (README lines 164, 216, 313) but not listed.
- **Licence.** Koutris's lecture notes and the chapter of Abiteboul, Hull and Vianu are cited by web address (README lines 529–533); neither host could be classified and neither text was read.
- **Licence.** README lines 451–466 describe facebookresearch/atlas-lean, under a notice restricting machine-learning use; its `fullJoin` and `HasJoinTree` (`CSLibExt/Databases/AcyclicSchema.lean`) were compared with `naturalJoin` and `IsJoinTree` and differ in shape.
