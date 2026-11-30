# Review of ConesOfRankKAndMonotoneFlows (pull request #3295 at 36556fe)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. One statement of 1.3, declared in `Suggested.lean`, is false (the complement of the origin is a conic symmetric proper subset that no line complements); the summary states the vector-field theorem, and the passage from differentiable orbits to transversals, without the conicity that 5.2 and 5.3 use; and the Scope section reproduces about 75 consecutive words of a source. There are two small corrections and two format notes, none blocking. Sánchez's paper could not be read, which is left to the human reviewers.

## R01 (P1) — A conic symmetric proper subset need not be complemented of rank `n − 1`: the complement of `{0}` is a counterexample

The statement in 1.3 (README lines 333–336, "every conic symmetric set `C ≠ E` is complemented of rank `n − 1`") and its Lean form `IsConic.isComplementedOfRank_of_ne_univ` are false as written, so an implementer cannot prove the declaration.

Take `C = E \ {0}` with `n = dim E ≥ 1`. It is conic and symmetric (the third Check of 1.1 says so) and `C ≠ E`. Complementedness of rank `n − 1` asks for a subspace `H` of dimension 1 with `H ∩ C ⊆ {0}`; every line contains nonzero vectors, all of which lie in `C`. The route ("the line through any `v ∉ C`") fails because the only `v ∉ C` is `0`. On a copy of `Suggested.lean` I proved, for `E = ℝ`, `k = 0`, `C = {0}ᶜ`, that `IsConic ℝ C`, symmetry, `C ≠ univ` and `finrank ℝ ℝ = 0 + 1` all hold and `¬ IsComplementedOfRank C 0` (the only `H` with `H ∩ C ⊆ {0}` is `⊥`, and `finrank (ℝ ⧸ ⊥) = 1`).

Smallest change: add the hypothesis `0 ∈ C` (README and Lean); then `v ∉ C` gives `v ≠ 0` and the route is correct. The set `E \ {0}` would make a negative-control Check.

## R02 (P2) — The summary states the vector-field theorem, and "(D) gives (T)", for sets that are not assumed conic

A reader of the summary takes away two statements the layers do not make. Lines 39–44: the hypothesis on transversals "holds when the orbits in the ω-limit set are differentiable with a velocity that depends continuously on the point and never vanishes", and the vector-field headline is "for a locally Lipschitz vector field that is strongly monotone with respect to such a `C`", where "such a `C`" is the closed symmetric set of the previous bullet. Sections 5.2 and 5.3 assume in addition that `C` is conic ("with `C` moreover conic"; "`C` closed, conic and symmetric"), and both Lean statements carry `hcone`.

Conicity is used: the route of 5.2 puts the velocity in `C` as a limit of difference quotients, and then `Θ (v p) ≠ 0`. Without it the step fails. In `ℝ² × ℝ` let `C = {(a, b) | ‖a‖ ≥ b²}` and `H = {a = 0}`: `C` is closed and symmetric and `H ∩ C = {0}`. The curve `t ↦ ((t², 0), t)`, `t ≥ 0`, is ordered (`|t² − s²| ≥ (t − s)²` exactly when `ts ≥ 0`), and its velocity at `0` is `((0, 0), 1)`, which lies in `H` and not in `C`. So an ordered differentiable curve can be tangent to `H`, and the projected velocity can vanish.

Smallest change: in the second and third bullets of the summary write "closed, conic and symmetric" where (D) and vector fields are meant ("that hypothesis holds, for conic `C`, when …"; "with respect to such a `C` that is moreover conic"). The same two sentences of the pull-request description ("Transversals exist when the orbits …; so for a locally Lipschitz vector field …") need the word as well.

## R03 (P2) — The Scope section reproduces four consecutive sentences of van den Berg–Munaò–Vandervorst

A roadmap is published under the project's licence and carries no passage of a source. Lines 1110–1114 of the README, introduced by "They write (p. 10):", are the source's text word for word: about 75 consecutive words (arXiv:1604.05241, p. 10, the four sentences from "Transversals do exist" to "version"; lines 391–396 of the fetched text). Quotation marks and the page number do not change that.

Replace the quotation by a description, for instance: "They remark (p. 10) that a continuous flow on the whole plane has transversals, but that their flow lives only on a closed invariant planar set, possibly with empty interior, where a section that is also a curve need not exist; their proof replaces the transversal by Jordan curves built less locally." The rest of the paragraph already describes their argument in the roadmap's own words and can stay.

## C01 — The route of Theorem D uses neither closedness nor symmetry of `C`

In 2.2 (line 492) the text says "the proof uses of `C` only that it is closed and symmetric". The route above it uses neither: the neighbourhoods come from openness of `interior C`, the orbit visits them because `p` and `q` are cluster points, and `IsPseudoOrdered` is existential in both times, so the order of the pair does not matter. `sub_notMem_of_not_isPseudoOrdered` carries `hC` and `hneg`; an implementer will look for where they enter. Either say "the route uses neither; they are kept as the standing hypotheses of the layer", or drop them from the Lean statement.

## C02 — Two declarations of `Suggested.lean` ask an implementer for nothing

`ConvexCone.isConic` is `K.smul_mem` with the arguments renamed (the term `fun _ hc _ hx => K.smul_mem hc hx` closes it), and `IsComplementedOfRank.mono` holds by unfolding the definition and composing with the inclusion (one `Exists.imp` term closes it; both checked on a copy). If they are kept as sanity checks of the two definitions, say so in their docstrings; otherwise they belong with the API bullets of 1.1 and 1.3. More generally the file's first twenty theorems are the API of Layer 1, which its own docstring calls "a few representative lemmas"; the headline statements start at Theorem D.

## N01 — Four names in code font are declared nowhere

`IsConic.toConvexCone` and `IsConic.smul_mem_iff` (1.1), `IsStronglyMonotoneWrt.comp_semiconj` (2.1) and `IsStronglyMonotoneWrt.exists_minimalPeriod_pos_orbit_eq_univ_of_hasTransversal` (5.1) look like declarations of `Suggested.lean` and are not there. Say that they are proposed names, or write the facts in prose.

## N02 — Two passages describe a state of the repositories at the time of writing

The module docstring of `Suggested.lean` says that the theorem of 5.1 "is stated here … by importing `TauCetiRoadmap.PoincareBendixson.Suggested` … as soon as that module is present"; a `Suggested.lean` imports only Mathlib and Tau Ceti modules, so the sentence promises something the file may not do. "Not statable at the pins: `HasTransversal` is a target of PoincareBendixson 5.1" says what is needed. Similarly 1.1 (lines 193–204) speaks of "Tau Ceti's main branch" and of declarations "not at the revision this repository pins"; a timeless form would name the declarations as the ones to be restated once the library has them.

## Verified sound

Previous review (accepted, no findings): its C01 is repaired ("a quadratic form on a finite-dimensional real normed space", line 50); C02 is repaired for `isMonotoneWrt` (no `h0`) and for the quadratic criteria (no `W`, `H`), and partly for Theorem D (see C01 above); N01 is moot, the route of 5.1 having changed and its *Needs* line listing every section the route cites.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 conic sets, `isInvariantBlock_iff_isConic` | `∅`; `E∖{0}`; `(0,∞)` in discrete `ℝ`; `c = 0, −1` | `0•s = {0}` forces `0 ∈ s` when nonempty; `E∖{0}` fails only that clause; discrete: closed, no `0` | holds |
| 1.2 `subspaceRank` | `0 ∉ s`; ball; `ℓ²` union of `span` blocks; injective and surjective maps | empty supremum `0`; `⊥` only; sup of `1,2,3,…` is `ℵ₀`, not attained; `rank V = rank fV + rank (V ∩ ker f)` | holds |
| 1.3 solid, complemented, map form | `k = 0`; `k = n`; `{x²+y² ≥ z²}` | `H = ⊤` gives `C ⊆ {0}`; `Fin 0` target; `x²+y² ≥ ‖v‖²/2`, `m = 1/√2` | holds |
| 1.3 `isSolidOfRank_closure_compl_iff` | `C` closed; `ℝ⁴` cubic example | `interior (closure Cᶜ) = (closure (interior C))ᶜ`; binary cubic has a real zero; `closure (interior C) = {Q ≤ 0}` | holds |
| 1.3 `isComplementedOfRank_of_ne_univ` | `C = E∖{0}`, `E = ℝ`, `k = 0` | only `H = ⊥` works, `finrank (ℝ⧸⊥) = 1 ≠ 0`; negation proved in Lean | false (R01) |
| 1.3 `isCompl_of_subset_of_forall_mem_eq_zero` | infinite-dimensional quotient | excluded by the two `FiniteDimensional` instances; `W → V⧸H` injective, equal `finrank`, onto | holds |
| 1.4 `K ∪ −K`; quadratic cones | `E = ℝ`, `K = [0,∞)`; half plane; `Q = xy`; `H = ⊥` | union `ℝ`, rank 1; half plane gives `ℝ²`; `Q(t,−t) = −t²`; signature `(k, n−k)` by Sylvester | holds |
| 2.1 monotone, strongly monotone | `diag(1,1,−1)`; identity flow; `x = y`; `t = 0` | `e^{2t}(x²+y²) > z² e^{−2t}`; `C∖0` clopen in `E∖0`; `x ∼ x` gives `0 ∈ C` | holds |
| 2.2 Theorem D | equal later points; non-injective `e` | eventual period `|t₂−t₁|`, `ω(x)` in the unordered orbit; argument runs in `X`, not `E` | holds; hypotheses unused (C01) |
| 3.1 Proposition 3.1 | periodic case; `(u, iv)` at `(0,1)` | `A` clopen off the discrete periods, contains `T`; `0 ≥ ‖d‖` false | holds |
| 3.2 Theorem A | `q = φ_L q`; equilibrium `p`; merging `max(x−t,0)` | `φ_r q ∼ q` for `r ≤ δ`; `0 ∈ C` as a limit of `e φ_τ a − e φ_τ b`; points merge at time 1 | holds |
| 3.3 Theorem B, corollary | single equilibrium; rotation about `x`-axis | alternatives 1 and 2 both; `¼ ≥ ¾` false, flow not monotone | holds |
| 4.1, 4.2 fields and criteria | `S = {p}`; `(fz, −μw)`; `(αu, Gv)`; `diag(1,1,−1)` | vacuous; `(L−λ)‖dz‖² + (λ−μ)dw²`; `(L+λ)‖dv‖² − (α+λ)‖du‖²`; `−(1+λ)(dx²+dy²) − (1−λ)dz²` | holds |
| 4.3 `exists_lipschitzWith_mkQL_conj` | `L = ∅`; `H = ⊥` | trivial; `Θ` an isomorphism; `m‖a−b‖ ≤ ‖Θa − Θb‖` makes `Θ(G ·)` Lipschitz in `Θ a` | holds |
| 5.1 semiflows under (T) | torus with non-injective `e`; `ℝ³`, `C = E`; step 4 | torus not periodic; rank 3 excluded; `Θ(e φ_s x) ≠ j w` as `e φ_s x − e w ∈ C∖0` | holds |
| 5.2 (D) gives (T) | conic `C`; `C = {‖a‖ ≥ b²}` | conic: quotients in `C`, `Θ(v p) ≠ 0`; non-conic: ordered curve `((t²,0),t)` with velocity in `H` | holds with conicity; summary omits it (R02) |
| 5.3 vector fields | `n = 1` (`n − 2 = 0` in `ℕ`); planar annulus field | bounded solution on a line converges to a zero, vacuous; `Ω` the unit circle | holds |
| 5.4 Sánchez; flows; quadratic | `C = {0}`; `n = 2`, `C = E`; `F(γτ) = 0` | velocity `0`, `Ω` a zero, excluded; planar theorem; constant solution excluded | holds |
| Scope, van den Berg–Munaò–Vandervorst Thm 3.1 | `π` injective, `Σ = Δ`, `W` constant | (A3) is injectivity; (A4), (A5) vacuous on `Σ∖Δ = ∅`; dichotomy as described | account correct; quotation copied (R03) |

- Source locators checked against the text: 21 in FengWangWu2017 (lines 166–169, 179–188, 192–197, 227–228, 242–255, 262–263, 276–289, 298–299, 307–342, 344–367, 384–401, 442–445, 463–468, 662–675, 685–715, 752–786) and 4 in arXiv:1604.05241 (Theorem 3.1 and axioms, p. 7; the passage of p. 10; Lemma 4.5 and Remark 4.7; proof of Proposition 3.4).
- Library declarations opened at the pins (20): `MulAction.IsInvariantBlock` (GroupTheory/GroupAction/Blocks.lean:106), `interior_compl`, `closure_compl` (Topology/Closure.lean:342, 346), `Submodule.IsCompl.isTopCompl_of_finiteDimensional_quotient` (Topology/Algebra/Module/FiniteDimension.lean:743), `Cardinal.ciSup_add` (SetTheory/Cardinal/Arithmetic.lean:395), `LinearEquiv.lift_rank_eq` (LinearAlgebra/Dimension/Basic.lean:416), `Continuous.isClosedEmbedding` (Topology/Separation/Hausdorff.lean:685), `IsCompact.exists_isMinOn` (Topology/Order/Compact.lean:255), `Submodule.mkQL` (Topology/Algebra/Module/ContinuousLinearMap/Quotient.lean:45), `Submodule.Quotient.normedAddCommGroup` (Analysis/Normed/Group/Quotient.lean:433), `LipschitzOnWith.extend_finite_dimension` (Analysis/Normed/Module/FiniteDimension.lean:208), `geometric_hahn_banach_point_closed` (Analysis/LocallyConvex/Separation.lean:223), `convexHull_eq_union` (Analysis/Convex/Caratheodory.lean:106), `ConvexCone.Salient` (Geometry/Convex/Cone/Basic.lean:298), `QuadraticMap.map_smul` (LinearAlgebra/QuadraticForm/Basic.lean:220), `Flow.forwardOrbit` (Dynamics/Flow.lean:244); Tau Ceti `flowOfLipschitz`, `hasDerivAt_flowOfLipschitz`, `eq_flowOfLipschitz` (Dynamics/Flow/OfLipschitz.lean:59, 96, 106), `Flow.minimalPeriod` (Dynamics/Flow/ClosedOrbit.lean:140), `ContinuousLinearMap.flow` (Analysis/ODE/Linear.lean:57).
- Cross-roadmap citations resolved: PoincareBendixson 1.1, 1.2, 1.3, 2.2, 2.3, 3.1, 4.1, 5.1, 6.3, 8.1, 8.2, 8.3 at its open head; each states what the supplier contract here says, and `HasTransversal` is declared in its `Suggested.lean`. That roadmap names this one as a consumer only.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration of `Suggested.lean`: 39 `sorry` warnings and nothing else; no `set_option`, no sorried data; the 49 elaborated signatures were compared with the README (no hypothesis lost).
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all` with the definitions unfolded, `aesop`) on a copy: closes none of the 39; two targeted one-term proofs close `ConvexCone.isConic` and `IsComplementedOfRank.mono` (C02).
- Duplication: no predicate for conic sets, rank of a set, strong monotonicity with respect to a set or pseudo-ordered orbits in the pinned Mathlib or Tau Ceti (Mathlib writes conicity by hand at Topology/Algebra/AsymptoticCone.lean:268); searched every open head and main for the same objects.

Overlap check: read PoincareBendixson, LyapunovStabilityOfODEs, EvolutionaryGameTheory (and BoundedConicHulls, Hyperfunctions for conic sets); limit sets, chain transitivity, transversals and the planar theorems are owned by PoincareBendixson and cited here; nothing else is shared (BoundedConicHulls uses Mathlib's convex `PointedCone` and no conic predicate).

Source independence: 12 passages compared with 2 sources (the definitions of the summary, 1.3, 2.1, 2.2 and 3.1; the statements of 3.2, 3.3 and 4.2; the routes of 3.1, 3.2 and 4.2; the Scope paragraph on Theorem C); one shared, about 75 consecutive words of arXiv:1604.05241 p. 10 (R03); otherwise the longest shared run is 7 words, in a definition; largest share FengWangWu2017, 17 of 27 locators; contents compared with FengWangWu2017: independent (its §4 is split between Layers 2 and 3, its §6 precedes its §5 here, Layer 1 is the roadmap's own). Sánchez 2009 (9 locators) could not be read.

Research link: Layers 3 and 5 are Theorems A, B, D and, under a transversal hypothesis, Theorem C of Feng–Wang–Wu (SIAM J. Math. Anal. 2017), which extend Sánchez's Poincaré–Bendixson theorem for cones of rank 2 (J. Differential Equations 2009) and R. A. Smith's (1980, 1987). Rests on FengWangWu2017 §1, §6 and the README's references.

## Not verifiable

- Sánchez 2009 (paywalled, recorded as uncertified): Definitions 1–6, Propositions 1, 2, 3, 7, Theorem 1, §3, "condition (8), p. 1989" (Feng–Wang–Wu, Remark 6.2(iii), call it (7)) and the example of p. 1989 were not checked against the text.
- Hirsch–Smith, Theorem 3.17: only that Feng–Wang–Wu refer to it (FengWangWu2017 line 669) was checked.
- The Tau Ceti declarations that 1.1 asks to restate (`TauCeti.forall_smul_mem_neg` and the others): not at the pinned revision, as the README says; their existence elsewhere was not checked.
- R. A. Smith 1980, 1987; Krasnosel'skij–Lifshits–Sobolev; Fusco–Oliva; H. L. Smith 1995; Feng–Wang–Wu 2019; Niu–Xie; Weiss–Margaliot: listed in the references, not read; no statement rests on their text.

Automatic checks set aside as false positives: the scan for names in code font that `Suggested.lean` does not declare listed `closure_compl` and `interior_compl`, which are Mathlib lemmas named on the *Needs* line of 1.3.

## Source issues

- **Gap** in FengWangWu2017 at Theorem C and the proof of Theorem 5.1, p. 17: the source applies planar ODE theory to the projected limit set of a continuous semiflow; it should supply a vector field or transversals for that planar flow; affects a stated result.
- **Misprint** in FengWangWu2017 at the proof of Theorem A, p. 9: the source sets the return time to t₁ − t₂, which is negative since t₂ > t₁; it should be t₂ − t₁; affects nothing.
- **Gap** in FengWangWu2017 at the proof of Theorem D, p. 16: the contradiction is drawn from two later orbit points being related without checking that they differ; it should treat the equal case, an eventually periodic orbit, separately; affects the proof.
- **Gap** in FengWangWu2017 at the proof of Theorem 5.1, p. 17: equal projections of an orbit point and a point of the periodic orbit are said to make them unordered; it should first exclude that the two points coincide; affects the proof.
- **Misprint** in FengWangWu2017 at Proposition 6.1, p. 18: the strict quadratic inequality is required for all x, y in S, which fails at x = y; it should be required for x ≠ y; affects a stated result.
- **Misprint** in FengWangWu2017 at the proof of Proposition 6.1, p. 19: the displayed derivative is of V plus 2λV; it should be the derivative of V plus 2λ times V; affects nothing.
- **Misprint** in FengWangWu2017 at Remark 5.2, p. 17: says any two points of the limit set have difference interior to C; it should say any two distinct points; affects nothing.
- **Misprint** in FengWangWu2017 at Remark 6.2(iii), p. 19: the matrix condition has coefficient λ on P; it should be 2λ for the inequality of Proposition 6.1; affects nothing.
- **Misprint** in FengWangWu2017 at reference [29], p. 21: gives Sánchez's paper as volume 216, pages 1170–1190; it should be volume 246 (2009), 1978–1990; affects nothing.

## For the human reviewers

- Sánchez 2009 (9 of 27 locators, second to Feng–Wang–Wu) could not be read legally; its locators and the README's account of its Proposition 3 (5.4) are unchecked against the text.
- The headline of 5.1 is Theorem C of Feng–Wang–Wu with an added hypothesis (T); the README (Scope) holds that the published proof does not cover continuous semiflows. Whether to plan the theorem in this conditional form is a scope decision.
