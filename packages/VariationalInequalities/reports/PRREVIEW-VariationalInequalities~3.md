# Review of VariationalInequalities (pull request #4670 at c5bc8da)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding, a single false sentence in Conventions: it says that strong monotonicity with modulus `α ≤ 0` "says nothing", whereas `α = 0` is monotonicity and `α < 0` is still a restriction. The previous finding is repaired: 3.3 now holds on every Hilbert space for hemicontinuous operators and rests on the new 3.2, whose route and counterexample I recomputed; every theorem, Check and source locator was recomputed or read and holds. There is one small correction and two format notes, none blocking, and two points for the human reviewers (the located sources are preprints and lecture slides; the roadmap restates results that exist in public Lean repositories).

## R01 (P2) — Strong monotonicity with modulus `α ≤ 0` is not an empty condition

Conventions (line 56) says of `IsStronglyMonotoneOnWith α K F`: "the modulus `α` is any real number, so that `α ≤ 0` is allowed and says nothing." An implementer who takes this at its word would treat the hypothesis as vacuous for `α ≤ 0` and, for instance, discharge it without proof.

It is not vacuous. At `α = 0` the condition `0 ≤ ⟪x - y, F x - F y⟫` is monotonicity, which `F x = -x` on `[0, 1]` (the first Check of 1.1) fails: `(x - y)(-x + y) = -(x - y)² < 0`. At `α = -1`, `F x = -2x` on `ℝ` fails it: `-(x - y)² ≤ -2 (x - y)²` is false for `x ≠ y`. The roadmap itself uses the `α = 0` case as a real hypothesis in the Check of 3.3 ("`α = 0` fails: `F ≡ 1` on `ℝ` is monotone").

What is true, and probably meant, is that the conclusion of 1.3 is trivial for `α ≤ 0` (`α ‖x₁ - x₂‖ ≤ 0 ≤ ‖f₁ - f₂‖`). The smallest change: replace "and says nothing" by, for example, "(`α = 0` is monotonicity; for `α ≤ 0` the bound of 1.3 holds trivially)".

## C01 — The overview's Lions–Stampacchia bullet does not say that `α > 0`

In the Summary (line 19) the form satisfies "`a(u, u) ≥ α ‖u‖²`" with no condition on `α`; 2.2 and `lionsStampacchia` assume `α > 0`, and without it the statement fails (`a = 0`, `K = E = ℝ`, `ℓ v = v`: no `u` has `0 ≥ v - u` for all `v`). Adding "for some `α > 0`" makes the bullet the statement the layer proves.

## N01 — One sentence still describes Tau Ceti after the pin

In "Scope and ownership" (line 597) the sentence "Tau Ceti at commit `9704c2d8`, after the pin, has `TauCeti.metricProj` …" names three declarations that the pinned library does not have, so a reader who searches the pin finds nothing; it goes out of date with the next pin. The same remark was made on the earlier head for four sentences; three were removed.

## N02 — The Example of Layer 3 credits 3.1 with more than it gives

"3.1 gives the solutions `0` and `1`" (line 328): 3.1 gives that a solution exists; that the solutions are exactly `0` and `1` is the computation of the first Check of 1.1. "3.1 applies; the solutions are `0` and `1`" would say it.

## Earlier findings

- R01 of the review of d6e93d4 (3.2 restricted to finite dimension by its route): repaired. 3.3 now reads "Let `E` be complete, `K` nonempty, closed and convex, and `F` hemicontinuous and strongly monotone on `K` with modulus `α > 0`", rests on the new target 3.2, and `existsUnique_mem_viSolutionSet_of_stronglyMonotone` carries `[CompleteSpace E]` and `IsHemicontinuousOn K F`. The scope sentence about a weak-topology KKM lemma is gone.
- C01 (computation of 1.3 attributed to [C]): repaired; 1.3 now says "(Proved here.)" only.
- C02 (redundant `0 < α` in 2.1): repaired; "these force `α > 0`, as `γ L² ≥ 0`", and `projectionIteration` has no `hα`.
- N01 (sentences about Tau Ceti's main branch): partly; one sentence remains (N01 above).
- N02 (`*Needs:*` lines of 2.1, 3.1, 5.2): repaired; each names its supplier section and declaration.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 Minty's lemma | `K=[0,1]`, `F x=-x`; `F 0=-1`, `F=1` on `(0,1]`; `K=∅` | solutions `{0,1}`, Minty `{1}`; solutions `∅`, Minty `{0}`; both empty | holds; each hypothesis needed |
| 1.2 closed and convex | `F x=-x` on `[0,1]` | solution set `{0,1}`, not convex | holds |
| 1.3 uniqueness, Lipschitz bound | `K=[0,∞)`, `F=2x`, `f=1,-1`; `α≤0`; `x₁=x₂` | solutions `1/2`, `0`; `2·1/2=1≤2`; `α‖d‖≤0≤‖f₁-f₂‖` | holds for every real `α` |
| Conventions: strong monotonicity, `α≤0` | `α=0`, `F=-x`; `α=-1`, `F=-2x` | `-(x-y)²<0`; `-d²≤-2d²` false | sentence false (R01) |
| Conventions: radicand `≥(1-γα)²` | two points in `K`, `α>0` | `α‖d‖²≤L‖d‖²`, so `0<α≤L`, `γ²L²≥γ²α²` | holds under 2.1's hypotheses |
| 2.1 projection method | `K=ℝ`, `F=x`, `γ=1/2, 3/2, 2`; `M=[[2,1],[-1,2]]`, `γ=2/5`; one-point `K` | `q²=1/4, 1/4`; `T x=-x`; `MᵀM=5I`, `q²=1/5`, `F(1,0)=(-1,0)`; radicand may be `<0`, `√=0`, both sides `0` | holds |
| 2.2 Lions–Stampacchia | `A=[[2,1],[-1,1]]`, `K={u₂≥1}`, `ℓ=0`, `ℓ=v₁`; `α≤0` with `a=0` | `uᵀAu=2u₁²+u₂²`; `Au=(0,3/2)`; `Au'-(1,0)=(0,1)`; `1/2≤1`; no solution for `a=0`, `ℓ=id` | holds with `α>0` (C01 for the overview) |
| 3.1 compact sublevel | `K=ℝ`, `F≡1`; discontinuous `F` of 1.1 | sublevel `(-∞,x₀]`; no solution; `G x₀` equals the given compact set; covering gives `0<0` | holds; supplier's Fan lemma has exactly these hypotheses |
| 3.2 bounded sets, Hilbert space | finitely supported sequences, `φ x=∑2⁻ⁱ⁻¹xᵢ`, `F=id`; step 1 without continuity | `‖φ‖²=1/3`; `φ z=1`, `‖z‖=4√2/3<2`; `φ v=0`; `2ⁱ⁺¹xᵢ` constant, so `x=0`; covering uses monotonicity only | holds; completeness needed |
| 3.3 strongly monotone | `F≡1`; `F=2x-1` on `[0,∞)`; `F=x³+x-2` | none; `1/2`; `1`, modulus `1`; `‖x-x₀‖≤‖F x₀‖/α<R` | holds |
| 4.1 cones | `K=[0,∞)`, `F=x-c`; tests `y=0, 2x, x+z` | `max(0,c)`; `⟪Fx,x⟫≤0` and `≥0`; `⟪Fx,z⟫≥0` | holds |
| 4.2 linear complementarity | `M=(2)`, `q=∓3`; `M=[[1,2],[-2,1]]`; `M=[[1,1],[1,1]]`; `ι=∅` | `3/2`, `0`; `x=(0,1)`, `w=(1,0)`; `x=(1,0)`, `w=(0,1)`; segment `x₁+x₂=1`; empty vector unique | holds |
| 5.1 equilibria and the inequality | `S=[0,1]`, `u=-(x-2)²`; `S={0,1}`, `u=-(x-4/5)²` | `g 1=2`, `2(t-1)≤0`; `-1/25>-16/25`, `g 1·(0-1)=2/5>0` | holds; convexity needed |
| 5.2 Rosen uniqueness | two players on `[-1,1]`, `c=1/2, 1, 2`; `r=0`; `ι=∅` | form `d₁²+d₂²-2cd₁d₂`; `{(0,0)}`; diagonal; `{(-1,-1),(0,0),(1,1)}`; `r=0` forces one profile | holds for `r≥0` |
| 5.3 Rosen's condition | game of 5.2 | `G'=[[-1,c],[c,-1]]`; `dᵀG'd<0` iff `\|c\|<1`; `ψ0-ψ1` is the defining sum | holds |
| Scope: Hartman–Stampacchia from Ky Fan | `f x y=⟪F y,y-x⟫` | continuous in `y`, affine in `x`, `f x x=0`; conclusion `⟪F y,x-y⟫≥0` | holds |
| Scope: positive definite implies P-matrix | principal submatrices | each inherits `xᵀMx>0`, real eigenvalues positive, determinant positive | holds |

- Source locators checked against the text: 10 in 5 sources ([C] Thms 2.1, 2.2 and proof, printed pp. 45–48, Cho19 lines 2013–2100; [AN] Lemma 1, AN25 lines 94–112; [L] Thm 3.2, Lás13 lines 228–232; [G] Thm 2.1 and Remark 4.1, GVP+26 lines 180–183, 470; [O] slides 6–7, 8–11, 12–14).
- Library declarations opened at the pin: 29, all present with the cited content (among them `TauCeti.isCompact_toWeakSpace_of_isClosed_of_convex_of_isBounded`, `TauCeti.surjective_inclusionInDoubleDual_of_uniformConvexSpace`, `Convex.toWeakSpace_closure`, `IsCompact.inter_iInter_nonempty`, `ContractingWith.exists_fixedPoint'`, `IsCoercive`, `ProperCone.innerDual`). Neither pinned library states a variational inequality, Minty's lemma, Lions–Stampacchia or a complementarity problem.
- Cross-roadmap citations resolved on main: 13 (FirstOrderOptimization §3.1; ConvexAnalysisAndDuality §§3.7, 3.8, 4.4; KakutaniFixedPointAndContinuousGames §§4.2, 4.3, 5.1, 5.2; VariationalMethods §2.1; DescentSplittingAndPathFollowingMethods Layer 5; PotentialGamesAndPriceOfAnarchy §5.1; EigenvalueApproximationAndAdaptiveFiniteElements §7.1; VariationalAnalysisAndMetricRegularity). The three copied definitions agree with their originals.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: 14 `sorry` warnings, nothing else. One-tactic probe on a copy (`rfl`, `simp` with the definitions unfolded, `infer_instance`): none of the 14 theorems closes. Elaborated types compared with the README: equal; the binders dropped from `convexProjection`, `IsPureNashEquilibrium` and `pseudogradient` are unused by their bodies, as in the suppliers.
- Automatic checks: all passed.
- Pull request text read against the head: 14 theorems, three copied definitions, suppliers, boundaries and the account of the repair agree; no correction.
- Downstream use: Lions–Stampacchia, 5 clauses: Hilbert space → Mathlib; nonempty closed convex `K` → Mathlib; coercive bounded form → Mathlib `IsCoercive` shape; existence and uniqueness → 2.1; Lipschitz bound → 1.3. Stated in `Suggested.lean`.
- Downstream use: unique solvability of a hemicontinuous strongly monotone problem, 5 clauses: Hilbert space → Mathlib; nonempty closed convex `K` → Mathlib; hemicontinuity, strong monotonicity → Conventions; existence → 3.2 (KakutaniFixedPointAndContinuousGames §4.2, the two pinned Tau Ceti theorems); uniqueness → 1.3. Stated in `Suggested.lean`.
- Downstream use: Rosen's uniqueness, 6 clauses: equilibrium → KakutaniFixedPointAndContinuousGames §5.1; compact nonempty `S i` → Mathlib; concavity, differentiability → Mathlib; diagonal strict concavity → Conventions; existence → KakutaniFixedPointAndContinuousGames §5.2 (convexity from `ConcaveOn`); uniqueness → 5.1. Stated in `Suggested.lean`.

Overlap check: read KakutaniFixedPointAndContinuousGames, PotentialGamesAndPriceOfAnarchy, RegretMinimizationAndEquilibria, ApproximateNashEquilibria, GeneralEquilibriumTheory, EvolutionaryGameTheory; nothing shared (Fan's lemma, pure equilibria and their existence are KakutaniFixedPointAndContinuousGames' and are cited; the Wardrop inequality is PotentialGamesAndPriceOfAnarchy's and is cited). Ownership was also searched by object over main and the open heads: no other roadmap states Minty's lemma, Lions–Stampacchia, Hartman–Stampacchia, linear complementarity or diagonal strict concavity.

Source independence: 12 passages compared with 5 sources, none shared; largest share [C] and [O], 3 of 10 locators each; contents compared with [C] (a text on elliptic equations, only its §2.1 is used) and [O] (5.1–5.3 follow slides 6–14 in the order that 5.2 *Needs* 5.1 forces, with different statements and different proofs in 5.2 and 5.3): independent.

Research link: Lions–Stampacchia and Hartman–Stampacchia are the existence theory behind obstacle problems ([C] §2.1) and behind Arefizadeh–Nedić 2025 on Minty solutions and Gourdel–Le Van–Pham–Tran Viet 2026 on fixed-point equivalences; Layer 5 is Rosen 1965. Rests on the sources read.

## Not verifiable

- Rosen 1965 and Kinderlehrer–Stampacchia 1980: not read; the README gives them no locator.
- The credits to PaperLib, `math-convex-analysis`, `numlib-auto`, `atlas-lean` and `lean-CKMA` (declaration names, what each proves): the repositories were not opened in this review.
- What Tau Ceti has at commit `9704c2d8`: only the pin was read; the pin has none of the three declarations named.

## Source issues

- **Gap** in [C] at Theorem 2.2, p. 46: the source says a unique solution exists for every closed convex set; it should be every nonempty closed convex set, as in its Theorem 2.1; affects a stated result.
- **Gap** in [G] at Theorem 2.1 (§2.2): the source says a solution exists for a compact convex set; it should be a nonempty compact convex set; affects a stated result.
- **Error** in [O] at the Theorem on slide 8: the source says a game with strategy sets `{hᵢ ≥ 0}` and diagonally strictly concave payoffs has a unique equilibrium; it should be at most one, or add compactness and continuity (one player on `ℝ` with payoff `-eˣ` has none); affects a stated result.
- **Misprint** in [O] at the Definition on slide 8: the source says the strict inequality holds for every pair of profiles; it should be every pair of distinct profiles, since the expression is zero on equal ones; affects nothing.

## For the human reviewers

- Scope: all ten locators point to arXiv preprints or lecture material ([C] lecture notes, [AN] 2025, [L] 2013, [G] 2026, [O] course slides); the two refereed references, Rosen 1965 and Kinderlehrer–Stampacchia 1980, carry no locator.
- Licence: the README ("Prior formalization", lines 516–600) says most targets exist in five public Lean repositories, four stated as Apache-2.0, and that no declaration was copied; the repositories were not opened in this review.
