# Review of VariationalInequalities (pull request #4670 at bcf02ea)
**Verdict:** needs changes

**Summary.** One change is needed: the Summary states the Lions–Stampacchia theorem without completeness, and the roadmap's own incomplete-space example in 3.2 refutes it in that form; three words repair it. The thirteen targets, their routes, their Checks and the fourteen Lean statements were recomputed and are sound, the suppliers state what is used, and nothing duplicates Mathlib, Tau Ceti or another roadmap. There are three small corrections and one format note, none blocking, and one licence question for a human.

## R01 (P2) — The Summary states the Lions–Stampacchia theorem in the inner product space of its opening sentence, where it is false; completeness is missing.

The Summary fixes `E` as "a real inner product space" and then says where completeness enters: the projection bullet says "in a Hilbert space", the existence bullet says "In a Hilbert space" for its second half only. The Lions–Stampacchia bullet (lines 19–21) names no space: "For a bounded bilinear form `a` with `a(u, u) ≥ α ‖u‖²` for some `α > 0` and a nonempty closed convex `K`, each bounded linear functional `ℓ` gives exactly one `u ∈ K`". A reader takes it for every inner product space, and an implementer who states it from the overview states a false theorem.

The roadmap's own first Check of 3.2 is the counterexample: on the finitely supported sequences take `a = ⟪·, ·⟫` (so `α = 1`), `K = {x | φ x = 1, ‖x‖ ≤ 2}` and `ℓ = 0`. The inequality `a(u, v - u) ≥ 0` on `K` is the variational inequality of `F x = x`, which that Check shows has no solution (I recomputed it: `φ z = 1` and `‖z‖ = 4√2/3 < 2` for `z = (4/3)(e₀ + e₁)`, and `2ⁱ⁺¹ xᵢ` constant forces `x = 0`). Section 2.2 itself is correct: Layer 2 opens with "Throughout, `E` is complete" and the Lean statement carries `[CompleteSpace E]`.

The smallest change: in the bullet, "a nonempty closed convex `K`" becomes "a nonempty closed convex `K` in a Hilbert space".

## C01 — Seven of the thirteen targets carry "(Proved here.)" and no locator into the literature.

Sections 1.2, 1.3, 3.2, 3.3, 4.1 and 4.2, and the general statement of 3.1, give a complete route and no source, so a reader cannot tell which are classical theorems under their usual names (3.2 is the Hilbert-space case of the existence theorem for monotone hemicontinuous operators on bounded closed convex sets; 4.2 is the positive definite case of linear complementarity) and has nothing to compare the hypotheses with. I checked each route line by line and found them correct, so no statement is in doubt. The References already list Kinderlehrer–Stampacchia as "the standard monograph on Layers 1–3" without a locator. A locator at each of these sections, from a text you have read, would close this; a section that is the roadmap's own variant (the compact sublevel form of 3.1) would say which published statement it extends.

## C02 — `metadata.toml` has the topic and no `core = true`, though most of what the roadmap builds is analysis.

Layers 1–3 (Minty's lemma, the Lions–Stampacchia theorem, existence for monotone operators through weak compactness) are nonlinear functional analysis, and the project's rule decides by what a roadmap builds, not by its topic class. The two supplier roadmaps of the same topic class that do analysis of this kind, ConvexAnalysisAndDuality and KakutaniFixedPointAndContinuousGames, carry the key; the latter also ends in a layer on games. Without it, workers that choose a roadmap for themselves pass this one over. If you agree that it is analysis, add the line `core = true` after the topic; Layers 4 and 5 alone (complementarity, concave games) would not need it.

## C03 — The Summary's bullet on Rosen's theorems leaves out the continuity and differentiability that 5.2 assumes.

The bullet (lines 27–31) gives "exactly one equilibrium" under diagonal strict concavity "on nonempty compact strategy sets in finite dimension", with payoffs concave in the player's own strategy. Section 5.2 and its Lean statement also assume the payoffs continuous on the product of the strategy sets (the existence half goes through KakutaniFixedPointAndContinuousGames §5.2, which needs it) and differentiable in the player's own strategy at every profile. I did not look for an instance that separates the two forms, so this is not raised as an error; the bullet would say "continuous payoffs, concave and differentiable in each player's own strategy".

## N01 — The *Needs:* line of 3.2 omits the two Tau Ceti declarations its route rests on.

Step 2 of the route uses `TauCeti.surjective_inclusionInDoubleDual_of_uniformConvexSpace` and `TauCeti.isCompact_toWeakSpace_of_isClosed_of_convex_of_isBounded`; they appear only in the layer's Dependencies. Listing them on the *Needs:* line of 3.2 would let that section be scheduled from its own line.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: strong monotonicity, radicand | `F x = -2x`, modulus `-1`; `α ≤ L`, `α > 0` | `-2d² ≥ -d²` fails; `1-2γα+γ²L² ≥ (1-γα)²` since `γ²L² ≥ γ²α²` | true under 2.1's hypotheses | none |
| 1.1 Minty's lemma | `K=[0,1]`, `F x=-x`; `F 0=-1`, `F=1` on `(0,1]` | solutions `{0,1}`, Minty `{1}`; solutions `∅`, Minty `{0}` | both Checks true; [AN] Lemma 1 and [L] Theorem 3.2 support it | none |
| 1.2 closed and convex | `K=∅`; `F x=-x` on `[0,1]` | `∅` closed convex; `{0,1}` not convex without monotonicity | true | C01 |
| 1.3 uniqueness, stability | `K=[0,∞)`, `F x=2x`, `f=1,-1`; `α ≤ 0`; `x₁=x₂` | `x=1/2, 0`; `2·1/2=1 ≤ 2`; `α‖d‖ ≤ 0`; `0 ≤ ‖f₁-f₂‖` | true, no convexity needed | C01 |
| 2.1 projection method | `K=ℝ`, `F=id`, `γ=1/2, 3/2, 2`; `M=[[2,1],[-1,2]]`, `γ=2/5`; singleton `K` | `q²=1/4, 1/4`; `T x=-x`; `MᵀM=5I`, `q²=1/5`, `F(1,0)=(-1,0)`; radicand `<0` gives `0 ≤ 0` | true; [C] proof of Theorem 2.2 gives the estimate | none |
| 2.2 Lions–Stampacchia | `A=[[2,1],[-1,1]]`, `K={u₂≥1}`, `ℓ=0`, `ℓ v=v₁`; incomplete `E` | `A u=(0,3/2)`, `A u'-(1,0)=(0,1)`, `1/2 ≤ 1`; no solution without completeness | section true; Summary bullet false | R01 |
| 3.1 compact sublevel | `K=ℝ`, `F≡1`; `K=[0,1]`, `F x=-x`; Fan's lemma with `X=K` | sublevel `(-∞,x₀]` not compact; solutions `{0,1}`; `G x₀` is the given set | true in any inner product space; [G] Theorem 2.1 is the case `ℝ^N`, sign reversed | C01 |
| 3.2 bounded sets | finitely supported sequences, `F=id`; `K=ℝ`, `F≡1` | `φ z=1`, `‖z‖=4√2/3<2`, `2ⁱ⁺¹xᵢ` constant, so no solution; no solution | true; KKM step uses monotonicity correctly | C01, N01 |
| 3.3 strongly monotone | `F≡1` (`α=0`); `F x=x³+x-2`; `F x=2x-1` on `[0,∞)` | none; root `1`, `F'≥1`; `1/2`; `‖x-x₀‖ ≤ ‖F x₀‖/α < R` | true | C01 |
| 4.1 cones | `K=[0,∞)`, `F x=x-c`; tests `y=0, 2x, x+z` | `max(0,c)`; `⟪F x,x⟫ ≤ 0` and `≥ 0`, `⟪F x,z⟫ ≥ 0` | true | C01 |
| 4.2 linear complementarity | `M=(2)`; `M=[[1,2],[-2,1]]`, `q=(-1,-1),(-1,3)`; `M=[[1,1],[1,1]]`; `ι=∅` | `3/2`, `0`; `M x+q=(1,0)`, `(0,1)`; segment `x₁+x₂=1`; unique empty vector | true | C01 |
| 5.1 equilibria as solutions | `S=[0,1]`, `u=-(x-2)²`; `S={0,1}`, `u=-(x-4/5)²`; some `S i=∅` | `g 1=2`, `2(t-1) ≤ 0`; `-1/25 > -16/25`, `2/5 > 0`; both sides false | true; [O] slides 6–7 as described | none |
| 5.2 Rosen uniqueness | quadratic game, `c=1/2, 1, 2`; `r=0`; `ι=∅` | form `d₁²+d₂²-2c d₁d₂`; equilibria `{(0,0)}`, diagonal, three points; hypothesis forces one profile | true; supplier's hypotheses met; [O] slide 8 has `r=1` | C03 |
| 5.3 Jacobian condition | same game | `dᵀG'd=-d₁²-d₂²+2c d₁d₂ < 0` iff `|c|<1`; `ψ 0-ψ 1 > 0` | true, no sign on `r` needed; [O] slides 12–14 as described | none |
| Scope: Hartman–Stampacchia from Ky Fan | `f x y=⟪F y, y-x⟫` | `f x x=0`, affine in `x`, continuous in `y`; conclusion `⟪F y, x-y⟫ ≥ 0` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | FirstOrderOptimization §3.1 | yes, on main | yes | firm nonexpansiveness for nonempty closed convex `C`; the inequality characterization is an item of the same section |
| 3.1 | KakutaniFixedPointAndContinuousGames §4.2 | yes, on main | yes | closed values, one compact, finite hulls covered; used with `X = K` |
| 3.2 | KakutaniFixedPointAndContinuousGames §4.2 | yes, on main | yes | used with `X` the convex hull of a finite set |
| 5.2 | KakutaniFixedPointAndContinuousGames §5.2 | yes, on main | yes | quasiconcavity asked at profiles of the product only, as supplied here |
| Layer 1 Dependencies | ConvexAnalysisAndDuality §4.4 | yes, on main | yes | definition identical to the copy |
| Layer 5 Dependencies | KakutaniFixedPointAndContinuousGames §5.1 | yes, on main | yes | definition identical to the copy |

- Downstream use: Lions–Stampacchia (2.2), 5 clauses: Hilbert space → Mathlib; coercive bounded form → `IsCoercive` shape, Mathlib; `K` → hypotheses; existence and uniqueness → 2.1; bound → 1.3.
- Downstream use: unique solvability for strongly monotone hemicontinuous operators (3.3), 4 clauses: hemicontinuity, strong monotonicity → Conventions and `Suggested.lean`; existence → 3.2 (KakutaniFixedPointAndContinuousGames §4.2, two Tau Ceti declarations); uniqueness → 1.3.
- Downstream use: Rosen's uniqueness theorem (5.2), 5 clauses: equilibrium → KakutaniFixedPointAndContinuousGames §5.1; pseudogradient, diagonal strict concavity → `Suggested.lean`; existence → KakutaniFixedPointAndContinuousGames §5.2; uniqueness → 5.1.
- Source locators checked against the text: 9 ([C] Theorems 2.1 and 2.2 with the proof, C lines 2013–2081; [AN] Lemma 1, AN lines 94–118; [L] Theorem 3.2, L lines 228–232; [G] Theorem 2.1 and Remark 4.1, G lines 180–183 and 470–476; [O] slides 6–7, 8–11, 12–14, O lines 72–264).
- Library declarations opened at the pins: 27 Mathlib names of the supplier contracts elaborated with `#check` (all exist; `IsCoercive` printed, it has the shape the Conventions give); the two Tau Ceti theorems read in `TauCeti/Analysis/Convex/Uniform/Basic.lean` and `TauCeti/Analysis/Normed/Module/Dual/Reflexive/WeakCompact.lean`. The pins in the README equal the manifest's.
- Cross-roadmap citations resolved on main: 14 (the six above; VariationalMethods §2.1; ConvexAnalysisAndDuality §§3.7–3.8; DescentSplittingAndPathFollowingMethods Layer 5; KakutaniFixedPointAndContinuousGames §4.3; PotentialGamesAndPriceOfAnarchy §5.1; EigenvalueApproximationAndAdaptiveFiniteElements §7.1; VariationalAnalysisAndMetricRegularity's topics beyond it; MathematicalStatisticsNonparametric 6.5).
- Automatic checks: all passed. Dependency check run again: `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with `sorry` as the only warning (14). One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `tauto`, `infer_instance`): none of the 14 theorems closes. The elaborated types were compared with the README statements: the three copied definitions keep only the binders their bodies use, as in their suppliers; nothing else lost a binder.
- Duplication: the pinned Mathlib and Tau Ceti have no variational inequality, Minty lemma, Lions–Stampacchia theorem, complementarity problem or Nash equilibrium (searched by object; Tau Ceti's `Stampacchia.lean` is the truncation lemma, another result; Mathlib's Lax–Milgram is the case `K = E`, cited). No roadmap on main or open states a target of this one.
- Overlap check: read KakutaniFixedPointAndContinuousGames, ConvexAnalysisAndDuality, PotentialGamesAndPriceOfAnarchy, ApproximateNashEquilibria, RegretMinimizationAndEquilibria, and DescentSplittingAndPathFollowingMethods besides; nothing shared (the forward–backward iteration of DescentSplittingAndPathFollowingMethods assumes cocoercivity and gives weak convergence, another statement than 2.1).
- Pull request text: the title and description agree with the head (a new roadmap, 14 theorems, three copied definitions, the suppliers named); personal mathematics: no author of a cited text or repository matches the pull request's author.
- Filed text: none found.

Source independence: 9 passages compared with 5 sources, none shared; largest share [O], 3 of 8 locators; contents compared with [O]: independent (Layer 5 alone runs beside slides 6–14, in the order its own needs force: 5.2 needs 5.1, and 5.3 supplies 5.2's hypothesis).

Research link: Rosen's theorems (Rosen 1965, named in [O]) and the Stampacchia and Hartman–Stampacchia theorems ([C] §2.1; Hartman–Stampacchia 1966 in [G]) are the base of current work on Minty solutions of non-monotone inequalities (Arefizadeh–Nedić 2025) and on equilibrium existence (Gourdel–Le Van–Pham–Tran Viet 2026); rests on the sources read.

Scope: mainstream mathematics — Rosen, Econometrica 33 (1965), 520 and Lions–Stampacchia, Comm. Pure Appl. Math. 20 (1967), 493–519 (Crossref records); Kinderlehrer–Stampacchia, SIAM 2000 reprint (Crossref; [AN] cites its Lemma 1.5 for Minty). Locators rest on arXiv preprints and lecture slides beside this refereed literature.

## Filed text

Filed text: none found.

## Not verifiable

- Rosen (1965) and Kinderlehrer–Stampacchia (1980) are listed in the References without a locator and were not read (no open copy was looked for; no statement cites them).
- The paragraphs on prior formalization name declarations, files and commits of five public repositories; none was opened, so those credits and the statement that no declaration was copied are unchecked.
- The section check is unavailable in this checkout, so the needs of the sections were read by hand (no cycle: 1.1 → 1.2; 1.3, 2.1 → 2.2; 1.1 → 3.2 → 3.3 → 4.2; 5.1 → 5.2).

## Source issues

- **Error** in C at Theorem 2.2, printed page 46: the source says a closed convex subset of the Hilbert space, with no nonemptiness, admits a unique solution for every functional; it should be a nonempty closed convex subset, as in its Theorem 2.1; affects a stated result.
- **Gap** in G at Theorem 2.1: the source says a compact convex set in `ℝ^N`, with no nonemptiness, carries a solution; it should be a nonempty compact convex set; affects a stated result.
- **Error** in O at the Theorem of slide 8: the source says concave constraint functions with a Slater point and diagonal strict concavity give a unique equilibrium; it should also assume compact strategy sets and continuous payoffs (one player on `ℝ` with payoff `-e^{-x}` has none); affects a stated result.
- **Misprint** in O at the Definition of slide 8: the source says the strict inequality holds for every pair of profiles; it should be for every pair of distinct profiles; affects nothing.
- **Misprint** in O at slide 11: the source says the multipliers are positive; it should be nonnegative, as in its Theorem (4); affects nothing.

## For the human reviewers

- Licence: the README says `IsStrictlyMonotoneOn`, `IsStronglyMonotoneOnWith` and `IsDiagonallyStrictlyConcaveOn` share their names with numlib-auto and PaperLib declarations and that `viSolutionSet`'s condition coincides with PaperLib's predicate (README, "Prior formalization"); those repositories were not opened here.
