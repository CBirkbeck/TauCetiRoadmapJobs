# Review of VariationalInequalities (pull request #4670 at d6e93d4)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the unique-solvability theorem 3.2 is restricted to finite dimension only because its route goes through norm compactness, although it holds on every Hilbert space for hemicontinuous strongly monotone operators, and the reason the scope gives for the restriction is not right. Every other statement, Check and locator was recomputed or read and holds. There are two small corrections and two format notes, none blocking, and two points for the human reviewers (the sources are preprints and lecture slides; hypothesis shapes shared with PaperLib).

## R01 (P2) — Theorem 3.2 is true on every Hilbert space for hemicontinuous strongly monotone operators; the finite-dimensional hypothesis comes from the route, and the scope's reason for it is not correct

A reader takes from 3.2 and from the scope that unique solvability without a Lipschitz bound stops at finite dimension. It does not, and the general statement is the one Layer 1 was built for: hemicontinuity and Minty's lemma (1.1) are otherwise used only for 1.2. The scope says of the infinite-dimensional case "it needs the KKM lemma in the weak topology, which no supplier states" (Scope and ownership, line 460), and the README itself records that another development has the Hilbert-space theorem, "which contains 3.2" (line 510). A hypothesis that exists because the chosen route needs norm-compact sublevel sets is a route-specific narrowing of a headline.

How I know. Let `E` be a Hilbert space, `K` nonempty closed convex, `F` monotone and hemicontinuous on `K`.
(a) Bounded `K`. For a finite-dimensional subspace `M` meeting `K`, the sets `G y = {x ∈ K ∩ M | ⟪F y, y - x⟫ ≥ 0}`, `y ∈ K ∩ M`, are compact, and they have the covering property of 3.1: if `x = ∑ λⱼ yⱼ` lay in no `G yⱼ`, monotonicity gives `⟪F x, yⱼ - x⟫ ≤ ⟪F yⱼ, yⱼ - x⟫ < 0` and the combination gives `0 < 0`. So the supplier's Fan lemma (KakutaniFixedPointAndContinuousGames §4.2, norm topology, no continuity of `F` needed) gives a Minty solution `x_M` on `K ∩ M`. The sets `A_M = {x ∈ K | ⟪F y, y - x⟫ ≥ 0 for y ∈ K ∩ M}` are nonempty, closed, convex, bounded and decrease with `M`; weak compactness of bounded closed convex sets gives a point in all of them, a Minty solution on `K`, and 1.1 makes it a solution.
(b) Strongly monotone, `K` unbounded. Apply (a) on `K ∩ closedBall x₀ R` with `R > ‖F x₀‖ / α`; the bound in the route of 3.2 puts the solution inside the open ball, and then testing `x + t (y - x)` for small `t` shows it solves the inequality on `K`. Uniqueness is 1.3.
So only the norm-topology Fan lemma and weak compactness are used. At the pin Mathlib has `WeakDual.isCompact_closedBall` (`Mathlib/Analysis/Normed/Module/WeakDual.lean`) and `Convex.toWeakSpace_closure` (`Mathlib/Analysis/LocallyConvex/WeakSpace.lean`); I found no packaged statement that bounded closed convex subsets of a Hilbert space are weakly compact, so that step is a target here.

The smallest change: state 3.2 for a Hilbert space `E` with `F` hemicontinuous on `K` (continuous on `K` implies it, as Conventions says, so 4.2 is unaffected), add the bounded monotone hemicontinuous existence theorem (a) as the target it rests on, with the finite-intersection step as its named input, and replace the scope sentence. In `Suggested.lean` the statement of `existsUnique_mem_viSolutionSet_of_stronglyMonotone` then carries `[CompleteSpace E]` and `IsHemicontinuousOn K F` in place of `[FiniteDimensional ℝ E]` and `ContinuousOn F K`. The finite-dimensional continuous case can stay as a Check.

## C01 — The computation of 1.3 is attributed to a proof that does not contain it

In 1.3 (line 125) the README says "the computation is that of [C], proof of Theorem 2.2". That proof ([C], pp. 46–48) reduces the problem to a fixed point of `v ↦ P_K(θf − θAv + v)`, estimates the contraction factor and treats the symmetric case; uniqueness comes from Banach's theorem. It never tests two solutions against each other and adds the inequalities, and it has no Lipschitz bound in the data. A reader who opens the locator finds nothing to compare. "(Proved here.)" alone is accurate.

## C02 — The hypothesis `0 < α` of 2.1 follows from the step condition

In `projectionIteration` (and in the prose of 2.1) `hα : 0 < α` is implied by `hγ : 0 < γ` and `hγL : γ * L ^ 2 < 2 * α`, since `γ L² ≥ 0`. It is harmless and reads naturally; if it is kept for readability, a clause saying it is redundant would spare an implementer the search for where it is used.

## N01 — Four sentences describe "current Tau Ceti main" rather than the pin

Conventions (line 64), the Examples of Layer 1 (line 146), "Relation to PaperLib" (line 549) and "From Tau Ceti" (line 584) say what the library's main branch has today (a metric projection and a first-order minimality criterion, neither at the pin). These go out of date with the next pin; the contract "nothing at the pin is used" is the timeless part.

## N02 — Three `*Needs:*` lines do not name what they need

2.1 and 3.1 say "the suppliers" (they mean FirstOrderOptimization §3.1 and KakutaniFixedPointAndContinuousGames §4.2), and 5.2 lists only 5.1 although its existence half is KakutaniFixedPointAndContinuousGames §5.2. The layer's Dependencies has them; the lines could too.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 Minty's lemma | `K=[0,1]`, `F x=-x`; `F 0=-1`, `F=1` on `(0,1]`; `K=∅` | VI `{0,1}`, Minty `{1}`; VI `∅`, Minty `{0}` (at `x>0`, `y∈(0,x)` gives `y-x<0`); both sets empty | holds; both Checks true, each hypothesis needed |
| 1.2 closed and convex | first Check of 1.1 | solution set `{0,1}` not convex without monotonicity | holds |
| 1.3 uniqueness, Lipschitz bound | `K=[0,∞)`, `F=2x`, `f=1,-1`; `α≤0`; `x₁=x₂` | solutions `1/2`, `0`; `2·1/2=1≤2`; `α‖d‖≤0≤‖f₁-f₂‖`; `0≤‖f₁-f₂‖` | holds for every real `α` |
| 2.1 projection method | `K=ℝ`, `F=x`, `γ=1/2, 3/2, 2`; `M=[[2,1],[-1,2]]`, `γ=2/5`; `K` a point with `α` large | `q²=1/4, 1/4`; `T x=-x` at `γ=2`; `MᵀM=5I`, `q²=1/5`, `F(1,0)=(-1,0)`; radicand `<0`, `√=0`, `0⁰=1` | holds, including negative radicand |
| 2.2 Lions–Stampacchia | `A=[[2,1],[-1,1]]`, `K={u₂≥1}`, `ℓ=0`, `ℓ=v₁` | `uᵀAu=2u₁²+u₂²`; `u=(-1/2,1)`, `Au=(0,3/2)`; `u'=(0,1)`; `1/2≤1` | holds; `[C]` Thm 2.2 omits `K≠∅`, the README has it |
| 3.1 compact sublevel | `K=ℝ`, `F≡1`; discontinuous `F` of 1.1 on `[0,1]`; incomplete `E` | sublevel `(-∞,x₀]`, no solution; no solution; route uses only closed sets and one compact set | holds; supplier `fan_kkm` has exactly these hypotheses |
| 3.2 strongly monotone, finite dimension | `F≡1` (`α=0`); `K=[0,∞)`, `F=2x-1`; Hilbert space, hemicontinuous `F` | no solution; `1/2`; general case proved in R01 | true as stated; narrower than the theorem (R01) |
| 4.1 cones | `K=[0,∞)`, `F=x-c`; tests `y=0, 2x, x+z` | `max(0,c)`; `⟪Fx,x⟫≤0` and `≥0`, `⟪Fx,z⟫≥0` | holds |
| 4.2 linear complementarity | `M=(2)`, `q=∓3`; `M=[[1,2],[-2,1]]`; `M=[[1,1],[1,1]]`; `ι=∅` | `3/2`, `0`; `x=(0,1)`, `w=(1,0)` and `x=(1,0)`, `w=(0,1)`; segment `x₁+x₂=1`; unique empty vector | holds |
| 5.1 equilibria and the inequality | `S=[0,1]`, `u=-(x-2)²`; `S={0,1}`, `u=-(x-4/5)²` | `g 1=2`, `2(t-1)≤0`; `u(1)=-1/25>-16/25`, `g 1·(0-1)=2/5>0` | holds; convexity needed |
| 5.2 Rosen uniqueness | two players on `[-1,1]`, `c=1/2, 1, 2`; `r=0`; `ι=∅` | form `d₁²+d₂²-2cd₁d₂`; equilibria `{(0,0)}`, diagonal, `{(±1,±1),(0,0)}`; `r=0` forces a one-point product | holds for `r≥0` |
| 5.3 Rosen's condition | game of 5.2 | `G'=[[-1,c],[c,-1]]`, `dᵀG'd<0` iff `\|c\|<1`; `ψ0-ψ1` equals the defining sum | holds |
| Conventions: radicand `≥(1-γα)²` | two points in `K` | `α‖d‖²≤L‖d‖²` gives `α≤L` | holds |
| Scope: Hartman–Stampacchia from Ky Fan | `f x y=⟪F y,y-x⟫` | continuous in `y`, affine in `x`, `f x x=0`; conclusion `⟪F y,x-y⟫≥0` | holds |

- Source locators checked against the text: 10 in 5 sources ([C] Thms 2.1, 2.2 and proof; [AN] Lemma 1; [L] Thm 3.2; [G] Thm 2.1, Remark 4.1; [O] slides 3–14).
- Library declarations opened at the pin: 21 (among them `IsCoercive`, `Set.graphOn`, `ContractingWith.exists_fixedPoint'`, `ProperCone.innerDual`, `strictAntiOn_of_deriv_neg`); all exist with the cited content. Neither pinned library has a variational inequality, Minty's lemma, Lions–Stampacchia or a complementarity problem (Tau Ceti's `Stampacchia.lean` is the iteration lemma for level sets).
- Cross-roadmap citations resolved on main: 13 (FirstOrderOptimization §3.1; ConvexAnalysisAndDuality §§3.7, 3.8, 4.4; KakutaniFixedPointAndContinuousGames §§4.2, 4.3, 5.1, 5.2; VariationalMethods §2.1; DescentSplittingAndPathFollowingMethods Layer 5; PotentialGamesAndPriceOfAnarchy §5.1; EigenvalueApproximationAndAdaptiveFiniteElements §7.1; VariationalAnalysisAndMetricRegularity). The three copied definitions agree with their originals character for character.
- Dependency check: `depcheck: 45 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 13 `sorry` warnings, nothing else. One-tactic probe (`rfl`, `simp` with the definitions unfolded) on a copy: none of the 13 theorems closes. Elaborated types compared with the README: equal; the binders dropped from `convexProjection`, `IsPureNashEquilibrium` and `pseudogradient` are unused by their bodies, as in the suppliers.
- Automatic checks: all passed.
- Pull request text read against the head: 13 theorems, three copied definitions, suppliers and boundaries agree; no correction.
- Downstream use: Lions–Stampacchia, 5 clauses: Hilbert space → Mathlib; nonempty closed convex `K` → Mathlib; coercive bounded form → Mathlib `IsCoercive` shape; existence and uniqueness → 2.1; Lipschitz bound → 1.3.
- Downstream use: existence for continuous `F`, 4 clauses: closed convex `K` → Mathlib; `ContinuousOn` → Mathlib; compact sublevel at `x₀` → stated in 3.1; conclusion → `viSolutionSet` with KakutaniFixedPointAndContinuousGames §4.2.
- Downstream use: Rosen's uniqueness, 6 clauses: equilibrium → KakutaniFixedPointAndContinuousGames §5.1; compact nonempty `S i` → Mathlib; concavity, differentiability → Mathlib; diagonal strict concavity → Conventions; existence → KakutaniFixedPointAndContinuousGames §5.2; uniqueness → 5.1.
- Downstream use: unique solvability of a strongly monotone problem on a Hilbert space without a Lipschitz bound: no provider (R01).

Overlap check: read KakutaniFixedPointAndContinuousGames, PotentialGamesAndPriceOfAnarchy, RegretMinimizationAndEquilibria, ApproximateNashEquilibria, EvolutionaryGameTheory, ExtensiveFormGames, HypergradientsAndBilevelOptimization, FictitiousPlay; nothing shared (the fan lemma, pure equilibria and their existence are KakutaniFixedPointAndContinuousGames' and are cited; the Wardrop inequality is PotentialGamesAndPriceOfAnarchy's and is cited).

Source independence: 11 passages compared with 5 sources, none shared; largest share [C] and [O], 3 of 10 locators each; contents compared with [C] (a text on elliptic equations, only its §2.1 is used) and [O] (5.1–5.3 follow slides 6–14 in the order 5.2 *Needs* 5.1 forces, with different statements and different proofs in 5.2 and 5.3): independent.

Research link: Lions–Stampacchia and Hartman–Stampacchia are the existence theory behind obstacle problems ([C] §2.1) and behind Arefizadeh–Nedić 2025 on Minty solutions and Gourdel–Le Van–Pham–Tran Viet 2026 on fixed-point equivalences; Layer 5 is Rosen 1965. Rests on the sources read.

## Not verifiable

- Rosen 1965 and Kinderlehrer–Stampacchia 1980: not read; the README gives them no locator.
- The credits to `math-convex-analysis`, `numlib-auto`, `atlas-lean` and `lean-CKMA`: repositories not opened. Of PaperLib, two of the seven named files were opened (the variational inequality file and the concave game file); the declarations credited from those two exist with the hypotheses the README describes.
- What "current Tau Ceti main" contains: only the pin was read; the pin has neither declaration named.

## Source issues

- **Gap** in [C] at Theorem 2.2, p. 46: the source says a unique solution exists for every closed convex set; it should be every nonempty closed convex set, as in its Theorem 2.1; affects a stated result.
- **Gap** in [G] at Theorem 2.1 (§2.2): the source says a solution exists for a compact convex set; it should be a nonempty compact convex set; affects a stated result.
- **Error** in [O] at the Theorem on slide 8: the source says a game with strategy sets `{hᵢ ≥ 0}` and diagonally strictly concave payoffs has a unique equilibrium; it should be at most one, or add compactness and continuity (one player on `ℝ` with payoff `-eˣ` has none); affects a stated result.
- **Misprint** in [O] at the Definition on slide 8: the source says the strict inequality holds for every pair of profiles; it should be every pair of distinct profiles, since the expression is zero on equal ones; affects nothing.

## For the human reviewers

- Scope: all ten locators point to arXiv preprints or lecture material ([C] lecture notes, [AN] 2025, [L] 2013, [G] 2026, [O] course slides); the two refereed references, Rosen 1965 and Kinderlehrer–Stampacchia 1980, carry no locator and the description says the monograph was not read.
- Licence: in `Suggested.lean`, 5.1 and 5.2 share hypothesis names and shapes (`hr`, `hne`, `hconc`, `hdiff`, `hdsc`) with PaperLib's `ConcaveGame.lean` at the credited commit; conclusions differ. The two files opened carry no licence header; the repository licence was not read.
