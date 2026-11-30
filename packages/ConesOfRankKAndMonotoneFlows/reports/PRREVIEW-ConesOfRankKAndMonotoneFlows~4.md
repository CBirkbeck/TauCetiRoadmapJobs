# Review of ConesOfRankKAndMonotoneFlows (pull request #3295 at 1b51043)

**Verdict:** accepted

**Summary.** Accepted: no finding. The three findings of the previous review are repaired (the corank-one statement now assumes `0 ∈ C`, the summary carries conicity where 5.2 and 5.3 use it, and the quoted passage is replaced by a description), and a full pass over every statement found nothing false. There are two small corrections and one format note, none blocking, and one question on a locator in Sánchez's paper, which could not be read; that paper and the conditional form of the headline of 5.1 are left to the human reviewers.

## C01 — `le_subspaceRank` follows from one library lemma, so as a target it asks an implementer for nothing

In `Suggested.lean` (line 95) the statement that a subspace inside `s` has rank at most `subspaceRank 𝕜 s` is the defining property of the supremum: on a copy of the file the term `le_ciSup Cardinal.bddAbove_of_small ⟨W, h⟩` closes it (Mathlib `le_ciSup`, Order/ConditionallyCompleteLattice/Indexed.lean:120; `Cardinal.bddAbove_of_small`, SetTheory/Cardinal/Basic.lean:166). If it is kept as a sanity check that the supremum in the definition is bounded, its docstring could say so; otherwise the API bullet of 1.2 already carries it. No other declaration of the file closes with one tactic.

## C02 — The opening sentences of the summary describe `K ∪ (−K)` for "a convex cone `K`", but the properties listed need `K` closed and salient

The summary (lines 3–6) says that for a convex cone `K` the set `K ∪ (−K)` "is closed, invariant under multiplication by every real number, and contains lines but no planes". For a closed half plane `K` of `ℝ²` the union is the whole plane, as the second Check of 1.4 itself records ("salience is needed"), and for an open cone the union is not closed. Section 1.4 states the hypotheses correctly: `K` closed, salient and not contained in `{0}`. Writing "a closed salient convex cone `K ≠ {0}`" in the summary makes the sentence agree with 1.4.

## N01 — Theorem D's Lean statement carries `[T2Space G]`, which its route does not use

The docstring of `IsStronglyMonotoneWrt.sub_notMem_of_not_isPseudoOrdered` says that no hypothesis on `C` is needed, and the route of 2.2 uses of the target group only continuity of subtraction; the instance `[T2Space G]` arrives through the `variable` line before it (line 232). Moving that line below the theorem, or leaving it as the layer's standing convention, are both fine.

## Questions for the author

- In 4.2 and in the References the pointwise matrix condition of Sánchez is cited as "condition (8), p. 1989". Feng–Wang–Wu, Remark 6.2(iii) (FengWangWu2017 line 783), refer to it as "(7) in [29, Proposition 7]". Is (8) the number in the published paper? Sánchez's text could not be read here, so this was not checked.

## Verified sound

Previous review's findings at this head. R01 (corank-one statement false for `E \ {0}`): repaired, "every conic symmetric set `C ≠ E` that contains `0` is complemented of rank `n − 1`" (README line 327), `h0 : (0 : E) ∈ C` in Lean, and the negative control is a Check (line 351). R02 (summary without conicity): repaired, "when `C` is moreover conic, that hypothesis holds as soon as…" (line 39) and "such a `C`, moreover conic" (line 43); the description says "When the set is moreover conic". R03 (quoted passage): repaired, lines 1107–1110 describe the remark in one sentence; longest run shared with arXiv:1604.05241 lines 391–396 is 4 words. C01: repaired, Theorem D has no `hC`, `hneg`, and 2.2 explains why (lines 487–491). C02: repaired, the two declarations are gone. N01, N02: repaired.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 conic sets; `isInvariantBlock_iff_isConic` | `∅`; `E∖{0}`; `c = 0, −1`; discrete `ℝ`, `(0,∞)` | `0 • s = {0}` forces `0 ∈ s` iff nonempty; `E∖{0}` fails only that clause; discrete: closed, conic, no `0` | holds |
| 1.2 `subspaceRank` | `0 ∉ s`; unit ball; `ℓ²` blocks; surjective `f` | empty sup `0`; only `⊥`; sup of `1,2,3,…` is `ℵ₀`, unattained; `rank V = rank fV + rank (V ∩ ker f)` | holds |
| 1.2 `le_subspaceRank` | one-term proof | `le_ciSup Cardinal.bddAbove_of_small ⟨W, h⟩` elaborates | holds; padding (C01) |
| 1.3 solid, complemented, map form | `k = 0`; `k = n`; `{x²+y² ≥ z²}` | `H = ⊤` gives `C ⊆ {0}`; target `Fin 0`, `Θ = 0`; `m = 1/√2` | holds |
| 1.3 `isSolidOfRank_closure_compl_iff` | `C = E`, `n = 2`; `ℝ⁴` cubic example | `closure Cᶜ = ∅`, solid of rank `0` only; Fermat cubic irreducible, binary cubic has a real zero, `closure (interior C) = {Q ≤ 0}` | holds |
| 1.3 `isComplementedOfRank_of_ne_univ` | `C = E∖{0}`; `C = {0}`; `C` a line in `ℝ²` | excluded by `0 ∈ C`; `v ∉ C`, `t v ∈ C` gives `v ∈ C` for `t ≠ 0`; line through `v` works | holds (R01 repaired) |
| 1.4 `K ∪ −K` | `E = ℝ`, `K = [0,∞)`; half plane; open cone | union `ℝ`, rank 1; union `ℝ²`, rank 2; union not closed | 1.4 holds; summary sentence loose (C02) |
| 1.4 quadratic cones | `k = 0`; `k = n`; `Q = xy` | `{0}`, rank 0, `H = ⊤`; `E`, `W = ⊤`, `H = ⊥`; signature `(n−k, k)` by inertia, so nondegenerate | holds |
| 2.1 monotone, strongly monotone | `diag(1,1,−1)`; identity flow; `C = ∅`; negative times | `e^{2t}(x²+y²) > e^{−2t}z²`; `C∖0` clopen in `E∖0`; vacuous; statement is for semiflows only | holds |
| 2.2 Theorem D without hypotheses on `C` | `C` not closed, not symmetric; equal later points | neighbourhoods need only `interior C` open; `IsPseudoOrdered` symmetric in `s, t`; periodic tail gives `ω(x) ⊆` orbit | holds |
| 3.1 Proposition 3.1 | periodic case; `(u, iv)` at `(0,1)` | `A` clopen off `τℤ`, contains `T`, `A + τ = A`; differences `(0, d)`, `0 ≥ ‖d‖` false | holds |
| 3.2 Theorem A | `φ_L q = q`; `p` an equilibrium; merging `max(x−t,0)` | `φ_r q ∼ q` for `r ≤ δ`; `p ∼ p` gives `0 ∈ C`; points merge at time 1 | holds |
| 3.3 Theorem B, corollary | one equilibrium; rotation about `x`-axis | alternatives 1 and 2 both; `1/4 ≥ 3/4` false, flow not monotone | holds |
| 4.1, 4.2 fields, criteria | `S = {p}`; `Q = 0`; `(fz, −μw)`; `(αu, Gv)`; `u = v` | vacuous; hypothesis unsatisfiable; `(L−λ)‖dz‖² + (λ−μ)dw²`; `(L+λ)‖dv‖² − (α+λ)‖du‖²`; `A(t) = DF(γ t)` | holds |
| 4.3 `exists_lipschitzWith_mkQL_conj` | `L = ∅`; `H = ⊥` | trivial; `Θ` an isomorphism; Lipschitz constant `‖Θ‖ M / m` | holds |
| 5.1 semiflows under (T) | torus, non-injective `e`; `ℝ³`, `C = E`; step 4 | not periodic; codimension 3 fails; `e (φ_s x) − e w ∈ C∖0` so `Θ ≠ j w`, closure of a side is side ∪ curve | holds |
| 5.2 (D) gives (T) | `h < 0`; `C = E` in a plane | quotient in `C` by symmetry and conicity; `Θ = id`, classical case | holds (R02 repaired) |
| 5.3 vector fields | `n < 2`; annulus field | codimension 2 impossible, vacuous; `ṙ = r(1−r)/(1+r²)`, `Ω` unit circle | holds |
| 5.4 Sánchez; flows; quadratic | `C = E`; `C = ∅`; `F(γτ) = 0` | forces `n = 2`, planar theorem; `F(γτ) ∈ C` false; constant tail, `Ω` a zero, excluded | holds |
| Scope, van den Berg–Munaò–Vandervorst Thm 3.1 | `π` injective, `Σ = Δ`, `W` constant | (A3) is injectivity; (A4), (A5) vacuous; dichotomy as described | account correct; passage now paraphrased (R03 repaired) |

- Source locators checked against the text: 22 in FengWangWu2017 (lines 166–169, 180–182, 192–197, 227–228, 242–248, 255, 262–263, 276–289, 298–299, 307–342, 384–407, 442–445, 463–468, 523–525, 559–560, 580–582, 662–675, 685–715, 742–745, 752–756, 769–775, 779–786) and 4 in vandenBergMunaoVandervorst2016 (lines 241–267, 277–281, 391–396, 405).
- Library declarations opened at the pins: 24 (Mathlib `MulAction.IsInvariantBlock` GroupTheory/GroupAction/Blocks.lean:106, `IsIntegralCurveOn` Analysis/ODE/Basic.lean:44, `le_ciSup`, `Cardinal.bddAbove_of_small`, `Cardinal.ciSup_add` SetTheory/Cardinal/Arithmetic.lean:395, `interior_compl`, `closure_compl` Topology/Closure.lean:342, 346, `ConvexCone.Salient` Geometry/Convex/Cone/Basic.lean:298, `Submodule.mkQL`, `LipschitzOnWith.extend_finite_dimension`, `geometric_hahn_banach_point_closed`, `convexHull_eq_union`, `IsCompact.elim_finite_subcover`, `Submodule.finrank_mono`, `Submodule.finrank_sup_add_finrank_inf_eq`, `Flow.forwardOrbit`, `Flow.restrictNonneg`, `IsInvariant`, `QuadraticMap.polar`; Tau Ceti `flowOfLipschitz`, `hasDerivAt_flowOfLipschitz`, `eq_flowOfLipschitz` Dynamics/Flow/OfLipschitz.lean:59, 96, 106, `Flow.minimalPeriod` Dynamics/Flow/ClosedOrbit.lean:140, `ContinuousLinearMap.flow` Analysis/ODE/Linear.lean:57).
- Cross-roadmap citations resolved: 13 sections of PoincareBendixson at its open head (1.1, 1.2, 1.3, 2.2, 2.3, 3.1, 4.1, 5.1, 6.1, 6.3, 8.1, 8.2, 8.3); each says what the supplier contract here assumes, and `Transversal`, `HasTransversal` are declared in its `Suggested.lean`.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Elaboration of `Suggested.lean`: 37 `sorry` warnings and nothing else; imports are `Mathlib` and two Tau Ceti modules; no `set_option`, no sorried data. The 47 elaborated signatures were compared with the README statements: no hypothesis lost.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all` with the definitions unfolded, `aesop`) on a copy: closes none of the 37; one targeted one-term proof closes `le_subspaceRank` (C01).
- Headline theorems (Theorems A, B and its corollary, D; 5.2; 5.3; Sánchez's theorem; the flow form; quadratic cones) are all stated; 5.1 is named in the module docstring as not statable, for lack of `HasTransversal`.
- Duplication: no predicate for conic sets, rank of a set, strong monotonicity with respect to a set or pseudo-ordered orbits in the pinned Mathlib or Tau Ceti; the same objects were searched at every open head and on main.

Overlap check: read PoincareBendixson, LyapunovStabilityOfODEs, EvolutionaryGameTheory; limit sets, chain transitivity, transversals and the planar theorems are owned by PoincareBendixson and cited here, and that roadmap names this one as the owner of monotone flows in higher dimension; nothing else is shared. PoincareBendixson is an open new roadmap, named in the description as the supplier that merges first.

Source independence: 11 passages compared with 2 sources (definitions of 2.2 and 3.1; statements of 3.1, 3.3 and 4.2; routes of 2.2, 3.1 and 3.3; the two Scope passages on van den Berg–Munaò–Vandervorst), none shared (longest common run 6 words, in a definition); largest share FengWangWu2017, about 23 of 40 locators; contents compared with FengWangWu2017: independent (its §3 and §4 are one layer here, its Theorem D is in Layer 2, its §6 precedes its §5, Layer 1 is the roadmap's own). Sánchez 2009 (about 13 locators) could not be read.

Research link: Layers 3 and 5 are Theorems A, B, D and, under a transversal hypothesis, Theorem C of Feng–Wang–Wu (SIAM J. Math. Anal. 2017), which extend Sánchez's Poincaré–Bendixson theorem for cones of rank 2 (J. Differential Equations 2009) and R. A. Smith's (1980, 1987). Rests on FengWangWu2017 §1, §5, §6 and the README's references.

## Not verifiable

- Sánchez 2009 (paywalled, recorded as uncertified): Definitions 1–6, Propositions 1, 2, 3, 7, Theorem 1, §3, condition (8) and the example of p. 1989 were not checked against the text; nor was the claim of 5.4 that he assumes rank 2 and 2-solidity in addition.
- Hirsch–Smith, Theorem 3.17: only that Feng–Wang–Wu refer to it (FengWangWu2017 line 669) was checked.
- R. A. Smith 1980, 1987; Krasnosel'skij–Lifshits–Sobolev; Fusco–Oliva; H. L. Smith 1995; Feng–Wang–Wu 2019; Niu–Xie; Weiss–Margaliot: listed in the references, not read; no statement rests on their text.

## Source issues

- **Gap** in FengWangWu2017 at Theorem C and the proof of Theorem 5.1, p. 17: the source applies planar ODE theory to the projected limit set of a continuous semiflow; it should supply a vector field or transversals for that planar flow; affects a stated result.
- **Gap** in FengWangWu2017 at the proof of Theorem D, p. 16: the contradiction is drawn from two later orbit points being related without checking that they differ; it should treat the equal case, an eventually periodic orbit, separately; affects the proof.
- **Gap** in FengWangWu2017 at the proof of Theorem 5.1, p. 17: equal projections of an orbit point and a point of the periodic orbit are said to make them unordered; it should first exclude that the two points coincide; affects the proof.
- **Misprint** in FengWangWu2017 at Proposition 6.1, p. 18: the strict quadratic inequality is required for all x, y in S, which fails at x = y; it should be required for x ≠ y; affects a stated result.
- **Misprint** in FengWangWu2017 at the proof of Proposition 6.1, p. 19: the displayed derivative is of V plus 2λV; it should be the derivative of V plus 2λ times V; affects nothing.
- **Misprint** in FengWangWu2017 at Remark 6.2(iii), p. 19: the matrix condition has coefficient λ on P; it should be 2λ for the inequality of Proposition 6.1; affects nothing.
- **Misprint** in FengWangWu2017 at the proof of Theorem B, p. 16: says "if C is completed"; it should say complemented; affects nothing.

## For the human reviewers

- Sánchez 2009 (about 13 of 40 locators, second to Feng–Wang–Wu) could not be read legally; its locators and the README's account of its Proposition 3 and hypotheses (5.4) are unchecked against the text.
- The headline of 5.1 is Theorem C of Feng–Wang–Wu with an added hypothesis (T); the README (Scope) holds that the published proof does not cover continuous semiflows. Whether to plan the theorem in this conditional form is a scope decision.
