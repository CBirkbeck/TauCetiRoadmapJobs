# Review of ConesOfRankKAndMonotoneFlows (pull request #3295 at a5e2772)

**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (Theorems A and B of Feng–Wang–Wu are now stated in `Suggested.lean` with the flow on the ω-limit set as a hypothesis, and the summary's form of Sánchez's theorem assumes a nonempty ω-limit set), and every statement, route and Check survived the recomputation below. There are two small corrections (the summary's quadratic-cone headline omits finite dimension; a few Lean hypotheses are never used) and one format note, none blocking. One point is left for the human reviewers: Sánchez's paper could not be read, so its locators and the claim about its Proposition 3 are unchecked.

## C01 — The summary's quadratic-cone headline does not say that the space is finite-dimensional

In the summary, lines 42–48, `Q` is "a quadratic form that is negative definite on a subspace of dimension `k` and positive definite on a complement", with no restriction on the space, while the opening paragraph and the first headline are set in an arbitrary real normed space. Layer 1.3 (line 220) and `isConeOfRank_setOf_quadraticForm_nonpos` assume `E` finite-dimensional, and the hypothesis is needed for a form that is not continuous: on `ℝ × c₀₀` with the `ℓ²` norm take `Q (a, x) = −a² + ℓ(x)² + ‖x‖²` with `ℓ(x) = Σ n xₙ`. It is negative definite on the first factor and positive definite on the second, but `(1, 0.9 e₁ − 0.9 eₙ/n)` lies in `{Q ≤ 0}` for `n ≥ 3` and converges to `(1, 0.9 e₁)`, where `Q = 0.62 > 0`; so `{Q ≤ 0}` is not closed and is not a cone of rank 1. Write "a quadratic form on a finite-dimensional space".

## C02 — Some hypotheses of the Lean statements are never used

- `IsStronglyMonotoneWrt.isMonotoneWrt` assumes `h0 : 0 ∈ C`, but the hypothesis `x − y ∈ C` already gives `0 ∈ C` when `x = y`. I proved the statement without `h0` on a copy of the file (case `x = y`: the hypothesis itself; case `t = 0`: the hypothesis; otherwise `interior_subset`). The hypothesis can be dropped.
- `sub_notMem_of_not_isPseudoOrdered` (Theorem D) carries the compact set `K`, the closedness of `C` and its symmetry. The route of 2.2 uses only strong monotonicity and that `p, q ∈ ω(x)`: the orbit visits the two neighbourhoods because `p` and `q` are cluster points. They would be harmless to keep as the standing hypotheses of the layer; if kept, a clause in 2.2 saying that the route does not use them would save an implementer from looking for where they enter.
- `isStronglyMonotoneOn_of_polar_neg` and `isCooperativeOn_of_polar_neg` assume `W`, `H` and the definiteness of `Q` on them; the conclusions use only that `{Q < 0}` is open and contained in `{Q ≤ 0}`. The same remark applies.

## N01 — The *Needs* line of 5.1 omits PoincareBendixson 2.1

Steps 3 and 4 of the route use that the periodic orbit `J` of the projected flow is a Jordan curve and that the equilibria of that flow are the zeros of `Ĝ`; both are PoincareBendixson 2.1, which the line (687) does not list.

## Questions for the author

- 4.2 (line 563) calls the condition with `λ(x)` "Sánchez's condition (8), p. 1989". Feng–Wang–Wu, Remark 6.2(iii) (FengWangWu2017 lines 783–786), refer to it as (7) of Sánchez's Proposition 7. Which number is right? Sánchez's text is paywalled and I could not check it.
- 5.2 says that Sánchez's Proposition 3 needs `H ∩ C = {0}`, which solidity of `C` and of its complementary cone does not give. I recomputed the `ℝ⁴` cubic example of 1.2 and it is as stated. Do Sánchez's Definitions 1–2 contain anything that excludes it? Same obstacle.

## Verified sound

Previous review, finding by finding. R01 (Theorems A and B absent): repaired; `isOrderedWrt_closure_orbit` and `omegaLimit_trichotomy` are stated with `ψ : Flow ℝ (omegaLimit atTop φ {x})` and `hψ`, and the docstring now says "Every headline theorem of the README's summary is stated". R02 (nonempty ω-limit set): repaired; the summary reads "a solution with nonempty compact ω-limit set free of equilibria". C01–C04: repaired ("which follows from the first because `Ō(b₁)` is ordered (3.2)"; "the plane `w = 0`"; "R. A. Smith's condition is the stronger, uniform form recorded in 5.2"; "a closed symmetric set `C` containing `0`"). C05: repaired; the description says "bounded pseudo-ordered forward orbit" and its layer bullets match the head. N01: repaired; all 31 Lean names occur in the README.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `IsConeOfRank`, `rank_unique` | `{0}`; axes of ℝ²; half plane; `{x²+y²≥z²}` and `≤` | `{0}` rank 0 (proved in Lean); `(1,0)−(0,1)` off axes; plane ∩ `z=0` has `x²+y²>0=z²` | holds |
| 1.2 solid, complemented, projection | `k=0`; `k=n`; `{x²+y²≥z²}` | `k=0`: `H=⊤`, `W=⊥`; `k=n`: `closure ∅` 0-solid, `H=⊥`; `x²+y² ≥ ‖v‖²/2` | `m=1/√2` ✓ |
| 1.2 ℝ⁴ cubic Check | `(0,0,1,−1)`; hyperplanes; planes | `f=0`, `Q=2`; `x₁³+x₂³+x₃³` is no cube of a linear form; binary cubic has a real zero | rank 2, not complemented ✓ |
| 1.2 complementedness criteria | `k=n−1`; `C=closure(int C)` | line through `v∉C` meets `C` in `0`; neighbourhood in `closure Cᶜ` meets `int C` | both true |
| 1.3 `isConeOfRank_union_neg` | first quadrant; half plane; `E=ℝ` | `-(K : Set E)` is pointwise negation (checked); half plane gives ℝ²; `int ℝ ∋ 0` | salience needed ✓ |
| 1.3 quadratic cones | `Q=xy`; `H=⊥`; `Q(x+tw)` | `Q(t,−t)=−t²`; `H=⊥`: `int=E∋0`; `2tB(x,w)+t²Q(w)<0` gives closure of interior | ✓; signature `(k,n−k)` so nondegenerate |
| 2.1 monotone, strongly monotone | `diag(1,1,−1)`; identity flow; `0∉C` | `e^{2t}(x²+y²)>x²+y²≥z²≥e^{−2t}z²`; `C∖0` clopen in `E∖0`; `x−x∈C` gives `0∈C` | ✓; `h0` unused (C02) |
| 2.2 Theorem D | equal later points; `(0,0,z)` orbit | equal ⇒ period `t₂−t₁`, ω(x) inside the unordered orbit; `0≥dz²` false | ✓; fills source gap |
| 3.1 Proposition 3.1 | periodic case; `(u,iv)`, `x=(0,1)` | `A` clopen off the discrete period set, contains `T`, so `A=[0,∞)`; `0≥‖d‖` false | ✓; `x≠φ T x` needed |
| 3.2 Theorem A | equal-limit case; negative `a` | `ψ a q ∼ ψ b q` for `|a|,|b|≤δ`; limits exist by injectivity and compactness | ✓; closure in `E` = image of closure |
| 3.3 trichotomy, corollary | one equilibrium; `B=∅`; rotation about `x`-axis | alternatives 1, 2 both hold; `α(p)⊆∅` impossible; `¼≥¾` false | ✓; steps 1–6 rechecked against §4 |
| 4.1 `IsStronglyMonotoneOn` | `S={p}`; `int C=∅`; linear `F` | no distinct starts; no distinct related starts survive; `e^{At}(C∖0)⊆int C` | ✓ |
| 4.2 criteria | `diag(1,1,−1)`; `(fz,−μw)`; `(αu,Gv)`; merging solutions | `−(1+λ)(dx²+dy²)−(1−λ)dz²`; `(L−λ)‖dz‖²+(λ−μ)dw²`; `(L+λ)‖dv‖²−(α+λ)‖du‖²`; `e^{2λt}Q` strictly decreasing forbids merging | ✓ |
| 4.2 `isCooperativeOn_of_polar_neg` | `a(0)=0`; `a(0)<0` | `a'<0` at zeros of `a`; first zero would need `a'≥0`; `B(ξ,Aξ)=−‖ξ‖²` | true |
| 4.3 `exists_lipschitzWith_projection_conj` | `L=∅`; `k=n`; `k=1` | `G'=0`; `Θ=id`; flow on a line has no periodic orbit | true |
| 5.1 headline | `dim E=2`, `C=E`; ℝ³, `C=E`; plane `C=W`; constant `η` | planar theorem; rank 3 excluded; hypotheses contradictory; `Ω` a zero, excluded | ✓; step 4: `Θ(γs)=Θw ⇒ γs−w∈H∩C={0}` |
| 5.2 corollaries | `n=2`; `F(γτ)=0`; `γ=(e^t,0,0)`; `diag(1,1,−1)` | `closure ∅` 0-solid; `Ω={γτ}` a zero; `Ω=∅` now excluded; bounded orbits on `z`-axis | ✓ |
| Summary, quadratic cones | `ℝ×c₀₀`, discontinuous `Q` | `Q(1, 0.9e₁−0.9eₙ/n) ≤ 0`, limit has `Q=0.62` | needs finite dimension (C01) |

- Source locators checked against the text: 23, all in FengWangWu2017 (lines 166–169, 179–188, 192–197, 242–255, 262–299, 307–342, 344–367, 384–425, 442–445, 463–468, 523–525, 559–560, 580–582, 662–670, 685–687, 737–786).
- Library declarations opened at the pins (17): `Submodule.projectionOnto` (LinearAlgebra/Projection.lean:125), `convexHull_eq_union` (Analysis/Convex/Caratheodory.lean:106), `geometric_hahn_banach_point_closed` (Analysis/LocallyConvex/Separation.lean:223), `ODE_solution_unique_of_mem_Icc_left` (Analysis/ODE/ExistUnique.lean:209), `LipschitzOnWith.extend_finite_dimension` (Analysis/Normed/Module/FiniteDimension.lean:208), `Submodule.finrank_sup_add_finrank_inf_eq` (LinearAlgebra/FiniteDimensional/Lemmas.lean:53), `Flow.restrict`, `Flow.restrictNonneg`, `Flow.orbit`, `Flow.forwardOrbit` (Dynamics/Flow.lean:178, 241, 214, 244), `ConvexCone.Pointed`, `ConvexCone.Salient` (Geometry/Convex/Cone/Basic.lean:277, 298; salient is `x ≠ 0 → −x ∉ C`), `QuadraticMap.polar` (LinearAlgebra/QuadraticForm/Basic.lean:96), `IsIntegralCurveOn` (Analysis/ODE/Basic.lean:44, a derivative within the set), `omegaLimit` (Dynamics/OmegaLimit.lean:50); Tau Ceti `TauCeti.flowOfLipschitz`, `TauCeti.eq_flowOfLipschitz`, `TauCeti.hasDerivAt_flowOfLipschitz` (Dynamics/Flow/OfLipschitz.lean:59, 106, 96).
- Cross-roadmap citations resolved: PoincareBendixson 1.1, 1.2, 2.1, 2.3, 3.1, 5.3, 5.5 at its open head; each states what is cited (the flow on a compact invariant set with injective time maps and the bounded-curve statement are in 1.1; the dichotomy of 5.3 is as used in step 3 of 5.1).
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`. No change outside the folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 22 `sorry` warnings and nothing else. The elaborated types were compared with the README; the four definitions that drop `[NormedSpace ℝ E]` use only subtraction and interior.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `aesop` after unfolding) on a copy: closes none of the 22 theorems. No declaration of the pinned Mathlib or Tau Ceti states a cone of rank `k`, strong monotonicity with respect to a set, or pseudo-ordered orbits.
- Ownership: searched every open head and main for cones of rank `k`, strongly monotone and cooperative flows, pseudo-ordered orbits and the eight definition names; only PoincareBendixson mentions the subject, and it hands it to this roadmap in its scope section.

Overlap check: read PoincareBendixson, LyapunovStabilityOfODEs, EvolutionaryGameTheory, KreinRutmanAndPositiveOperators. Limit sets and chain transitivity of semiflows, solutions confined to a compact set and the planar theorems are owned by PoincareBendixson and cited here; LyapunovStabilityOfODEs and EvolutionaryGameTheory share nothing; KreinRutmanAndPositiveOperators owns convex cones only, and the Krein–Rutman theory for cones of rank `k` is excluded here.

Source independence: 10 passages compared with 1 source (the definition of the summary and of 1.1, the definitions of 2.2 and of non-wandering points, the statements of 3.2 and 3.3, the routes of 3.1, 3.2, 3.3 and 4.2, the route of 5.1). The longest shared run is 7 words, in a definition (FengWangWu2017 lines 26–27); largest share FengWangWu2017, about 19 of 30 locators; contents compared with FengWangWu2017: independent (Layer 1 is mostly the roadmap's own; Theorem D of its §4 is in Layer 2; Layer 4, from its §6, precedes Layer 5, from its §5; the route of 5.1 is not the source's). Sánchez 2009 (about 11 locators) could not be read.

Research link: Layer 5's headline is Theorem C of Feng–Wang–Wu (SIAM J. Math. Anal. 2017) for vector fields, extending Sánchez's Poincaré–Bendixson theorem for cones of rank 2 (J. Differential Equations 2009) and R. A. Smith's theorem (1980, 1987). Rests on FengWangWu2017 §1 and §6 and the README's references (Feng–Wang–Wu 2019, Niu–Xie 2021 continue the line).

## Not verifiable

- Sánchez 2009, J. Differential Equations 246, 1978–1990: paywalled and recorded as uncertified; Definitions 1–6, Propositions 1, 2, 3, 7, Theorem 1, §3, condition (8) and the example of p. 1989 were not checked against the text.
- Hirsch–Smith, Theorem 3.17: I checked that Feng–Wang–Wu's proof of Theorem B refers to it (FengWangWu2017 line 669); the text itself was not read.
- R. A. Smith 1980, 1987; Krasnosel'skij–Lifshits–Sobolev; Fusco–Oliva; H. L. Smith 1995; Feng–Wang–Wu 2019; Niu–Xie; Weiss–Margaliot: listed in the references; no statement of the README rests on their text, and they were not read.

## Source issues

- **Misprint** in FengWangWu2017 at the proof of Theorem A, p. 9: the source sets the return time to t₁ − t₂, which is negative since t₂ > t₁; it should be t₂ − t₁; affects nothing.
- **Gap** in FengWangWu2017 at the proof of Theorem D, p. 16: the contradiction is drawn from two later orbit points being related without checking that they differ; it should treat the equal case, an eventually periodic orbit, separately; affects the proof.
- **Gap** in FengWangWu2017 at the proof of Lemma 4.6, pp. 13–14: Remark 3.2 is applied to a time-translate of b₁ and to b₂ without showing that they differ; it should note that this follows from Theorem A and the first assertion; affects the proof.
- **Gap** in FengWangWu2017 at the proof of Theorem 5.1, p. 17: equal projections of an orbit point and a point of the periodic orbit are said to make them unordered; it should first exclude that the two points coincide; affects the proof.
- **Misprint** in FengWangWu2017 at Proposition 6.1, p. 18: the strict quadratic inequality is required for all x, y in S, which fails at x = y; it should be required for x ≠ y; affects a stated result.
- **Misprint** in FengWangWu2017 at the proof of Proposition 6.1, p. 19: the displayed derivative is of V plus 2λV; it should be the derivative of V plus 2λ times V; affects nothing.
- **Misprint** in FengWangWu2017 at Remark 5.2, p. 17: says any two points of the limit set have difference interior to C; it should say any two distinct points; affects nothing.
- **Misprint** in FengWangWu2017 at Remark 6.2(iii), p. 19: the matrix condition has coefficient λ on P; it should be 2λ for the inequality of Proposition 6.1; affects nothing.
- **Misprint** in FengWangWu2017 at reference [29], p. 21: gives Sánchez's paper as volume 216, pages 1170–1190, although the text cites its p. 1984; it should be volume 246 (2009), 1978–1990; affects nothing.

## For the human reviewers

- Sánchez 2009 (about 11 of 30 locators, second to Feng–Wang–Wu) could not be read legally. Its locators, and the claim in README 5.2 that its Proposition 3 needs a hypothesis its definitions do not give, are unchecked against the text.
