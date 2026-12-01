# Review of HellyTypeTheoremsAndPiercing (pull request #3400 at 02d0115)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine stated theorems survive the degenerate-case pass (dimension 0, empty families and colour classes, `r = 1`, `α ≤ 0`, `ε > 1`, fewer than `p` members, natural-number subtraction), every proof route was read as a proof and closes, every source locator was read at its place in the two arXiv texts, and every cited Mathlib declaration exists at the pin. There are no small corrections and two format notes, neither blocking. One licence question (an outside Lean development the README itself names) is left for the human reviewers.

## N01 — The example "1.2 with `r = 2` is Radon's theorem (Mathlib's `Convex.radon_partition`)" attaches a Mathlib name whose hypothesis is different

In the Examples of Layer 1 (README line 150). Mathlib's `Convex.radon_partition` (`Mathlib/Analysis/Convex/Radon.lean`, line 48) is stated for an affinely dependent family, not for `d + 2` points; the `d + 2` form is its corollary through `finrank_vectorSpan_le_iff_not_affineIndependent`. A clause saying so ("for `d + 2` points, which are affinely dependent") would let a reader match the two.

## N02 — `Submodule.finrank_orthogonal_span_singleton` takes the dimension as a `Fact` instance

In the route of 1.1, step 2 (README line 86), and in the Mathlib contract. At the pin (`Mathlib/Analysis/InnerProductSpace/Projection/FiniteDimensional.lean`, line 125) the lemma asks for `Fact (finrank 𝕜 E = n + 1)`; the route has `u ≠ 0`, so `d ≥ 1` and the instance is available, but the contract line would be exact if it said so.

## Verified sound

Adversarial table (values computed on each side).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `colorful_caratheodory` | `d = 0`; `d = 1`, `S 0 = S 1 = {−1, 1}`, `x = 0`; one class only | `d = 0`: `S 0 ∋ 0`, `y 0 = 0`. `d = 1`: choice `(−1, 1)` hull `[−1, 1] ∋ 0`; choice `(1, 1)` hull `{1} ∌ 0`. One class: never `0` | true; Checks true | none |
| 1.1 route | step 2 count; step 3 expansion | `v_k` in hyperplane of direction dimension `d − 1`, so at most `d` points; `‖u − t(s − z)‖² = ‖u‖² − 2t⟪u, s − z⟫ + t²‖s − z‖² < ‖u‖²` for small `t` | closes | none |
| 1.2 `tverberg` | `r = 1`; `r = 0`; `d = 0`; `d = 1, r = 2` with 2 and 3 points | `r = 1`: `card ≥ 1`, one nonempty hull. `r = 0`: `(0 − 1)·(d+1) + 1 = 1 ≤ card`, no `f`. `d = 0`: `≥ r` points, `r` nonempty classes. `{0,1}` no split; `{1},{0,2}` share `1` | true; `hr` needed | none |
| 1.2 route (Sarkaria) | dimension of `W`; class average; component `b` | `dim W = (r−1)(d+1) = N`, `N + 1` classes; average `(1/r)∑_j w_j(b)(X i, 1) = 0`; component `= V_b − V_{r−1}`, so `Λ_j = 1/r` | closes | none |
| 2.1 `colorful_helly` | empty `κ i`; `d = 0`; `F₀ = {[0,1],[2,3]}`, `F₁ = {[0,3]}`; infinite rays | empty `κ i`: `⋂ = univ`. `d = 0`: every member `∋ 0`. Both choices meet, `⋂F₁ = [0,3]`, `⋂F₀ = ∅`. Rays `[n, ∞)`: pairs meet, `⋂ = ∅` | true; finiteness needed | none |
| 2.1 route, (L1)–(L3) | step 3 chain; (L3) with `d = 0` | `p ⪯ q`, `p(T') = q` (each not below the other, total order), `q ⪯ p`; `d = 0`: `H_p = ∅`, `A = ∅` | closes | none |
| 2.2 `doignon_bell_scarf` | `d = 0`; `ι` empty; four triangles in `ℝ²`; `[k, ∞)` | `d = 0`: `2⁰ = 1`, each member is the point. Triangles: any three share the fourth's missing vertex, all four share no lattice point (4 = `2²` sets) | true; `2^d` sharp | none |
| 2.2 route, half-space lemma | tightening; midpoint | `c'_k ≥ c_k`; `z_k ∉ G_k`, `z_k ∈ G_l`; `φ_a(w) = (c'_a + φ_a(z_b))/2 < c'_a`; `> 2^d` points give equal parity pair | closes | none |
| 2.3 `fractional_helly` | `α ≤ 0`; `α > 1`; `d = 0`; `d = 1`, three intervals; `n = 1 < d + 1` | `α > 1`: `Z ≤ C(n,d+1) < αC`, vacuous. `d = 0`: `αn ≤ #nonempty` both sides. Intervals: `α = 2/3`, bound `1`, point `1` in 2. `n = 1`: `0 ≤ 0` yet `1/2 ≤ 0` false | true; `hn` needed | none |
| 2.3 route | counting | fibre `≥ α(n−d)/(d+1)`; depth `≥ d + α(n−d)/(d+1)`; minus `αn/(d+1)` is `d(1 − α/(d+1)) ≥ 0` for `α ≤ 1` | closes | none |
| 3.1 `first_selection_lemma` | `d = 0`; `d = 1`, points `0,1,2,3`; repeated points | `d = 0`: count `n = C(n,1)`, `c = 1`. `3/2` in `[0,2],[0,3],[1,2],[1,3]`: 4 of 6. Factor bound `d(n−k) ≥ k(n−r)`; `n ≥ 2d(d+1)` gives `r − d ≥ n/(2(d+1))` | true | none |
| 3.2 `weak_epsilon_net` | `n = 0`; `ε > 1`; `d = 1`, `1,2,3,4`, `ε = 1/2`; `d = 0` | `n = 0`: `K = ∅` qualifies (`0 ≥ 0`), unmeetable. `ε > 1`: no `K`, `N = ∅`. `{2,3}` meets every interval with two points; no single point does | true; `0 < n` needed | none |
| 3.2 route | both cases | case 1: `|N| ≤ n < 2(d+1)/ε`; case 2: `εn − d ≥ εn/2`, additions `≤ 1/(c(ε/2)^{d+1})` | closes | none |
| 4.1 `hadwiger_debrunner_line` | `p = q = 2`; `p = q = 1`; `p − 1` points, `q ≥ 3`; `{∅, ℝ, ℝ}`; sharp family | `(1,1)`: two points need `2 > 1`. `p − 1 > p − q + 1`. `(3,2)` holds, unpierceable. Sharp: `p − q + 1` distinct points plus `q − 1` copies = `p` members | true; each hypothesis needed | none |
| 4.1 route | step 3 | `p − q + 2` disjoint `I_k` plus `q − 2` others = `p`; meeting `q`-set has `≤ 1` of the `I_k`, needs `q − 1` from `q − 2` | closes | none |
| 4.2 `alon_kleitman` | `d = 0`; fewer than `p` members; repeated members; `{∅}`; lines in `ℝ²` with `(2,2)` | `d = 0`: `M = 1`. `< p` members: `≤ p − 1` points. `{∅}`, `p ≥ 2`: vacuous property, unpierceable. Lines: `⌈n/2⌉` points | true; `hne`, `hq` needed | none |
| 4.2 route | `p' = d(p−1)+1`; double count; minimax direction; net | `p'` members with each index `≤ d` times give `≥ p` indices; meeting `≥ C(N,d+1)/C(p',d+1)`; `f(a,w) ≤ f(y,b)` matches `IsSaddlePointOn`; `βn − |P| ≥ (β/2)n` for `n ≥ 2|P|/β` | closes | none |
| `HasPQProperty` | family with `< p` members; `{∅, ℝ, ℝ}` at `(3,2)`; two disjoint points at `(2,2)` | vacuous; holds (`t = {ℝ, ℝ}`); fails | determines the property | none |

- Source locators checked against the text: 15 of 15 (11 in Bárány–Kalai arXiv:2108.08804v2, 4 in Amenta–De Loera–Soberón arXiv:1508.07606v2), all at the stated theorem and page.
- Library declarations opened at the pin: 41 cited Mathlib names located; statements read for `Convex.helly_theorem'` (`Analysis/Convex/Radon.lean:89`), `Convex.radon_partition` (`:48`), `Sion.exists_isSaddlePointOn` (`Topology/Sion.lean:545`), `IsSaddlePointOn` (`Order/SaddlePoint.lean:48`), `eq_pos_convex_span_of_mem_convexHull` (`Analysis/Convex/Caratheodory.lean:123`), `norm_eq_iInf_iff_real_inner_le_zero` (`Analysis/InnerProductSpace/Projection/Minimal.lean:145`), `geometric_hahn_banach_point_closed` (`Analysis/LocallyConvex/Separation.lean:223`), `Submodule.finrank_orthogonal_span_singleton` (`Analysis/InnerProductSpace/Projection/FiniteDimensional.lean:125`), `WithLp.linearEquiv` (`Analysis/Normed/Lp/WithLp.lean:236`).
- Duplication by object: no Tverberg, colourful, fractional Helly, weak net, Doignon or Hadwiger–Debrunner statement in the pinned Mathlib or Tau Ceti; none in any roadmap on main or at an open head other than this one.
- Cross-roadmap citations resolved: 1 (ConvexAnalysisAndDuality on main: cites Mathlib's Carathéodory, Radon and Helly at README lines 33, 1141, 1186–1187, states none of the nine theorems).
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. No supplier roadmap and no declared gap.
- Automatic checks: all passed at this head; no change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (9 warnings); the 10 elaborated signatures were compared with the README statements and agree, no binder lost.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `decide`) on a scratch copy: none of the 9 theorems closes; no padding. All 9 README headlines are stated.

Overlap check: read ConvexAnalysisAndDuality, KakutaniFixedPointAndContinuousGames, IlluminationAndCoveringByHomothets, ConnectedLayerFamilies; nothing shared (each cites Mathlib's Helly or Sion theorem where it uses one, as this roadmap does).

Source independence: 14 passages compared with 2 sources, none shared; largest share BaranyKalai2022, 11 of 15 locators; contents compared with BaranyKalai2022: independent (Layer 1 ↔ §1, Layer 2 ↔ §2.8, §2.5, §2.2, Layer 3 ↔ §7.4–7.5, Layer 4 ↔ §2.6: neither the order nor the scope of its sections).

Research link: The `(p, q)` theorem (Alon–Kleitman 1992) and weak `ε`-nets (Alon–Bárány–Füredi–Kleitman 1992) are the base of current work on piercing numbers surveyed by Bárány–Kalai 2022, e.g. the bounds for `f(2, 4, 3)` (McGinnis 2020) and Keller–Smorodinsky–Tardos 2018; rests on BaranyKalai2022 lines 392–400.

## Not verifiable

- The README's and the description's account of outside Lean repositories (facebookresearch/atlas-lean, math-proof/lemma, LeanPool/lean-pool: file names, declaration names, generality, licence): the repositories were not read in this review.
- Original papers (Bárány 1982, Tverberg 1966, Sarkaria 1992, Katchalski–Liu 1979, Doignon 1973, Hadwiger–Debrunner 1957, Alon–Kleitman 1992, Alon–Bárány–Füredi–Kleitman 1992) are named by author and year only, with no locator into them; they were not opened. The statements were checked against the two surveys the README gives locators for.

## Source issues

- **Gap** in BaranyKalai2022 at Theorem 2.4, printed page 11: the source says a finite family of convex sets with the `(p, q)`-property and `(d − 1)p < (q − 1)d` is `(p − q + 1)`-pierceable; it should also ask for at least `p` nonempty members (`p − 1` disjoint points with `q ≥ 3` need `p − 1` points); affects nothing.

## For the human reviewers

- **Licence.** The README (Scope and ownership, "Prior formalization") says facebookresearch/atlas-lean proves the colorful Carathéodory and Tverberg theorems under a licence restricting machine-learning use; `Suggested.lean` uses the same names `colorful_caratheodory` and `tverberg`. The repository was not read here.
