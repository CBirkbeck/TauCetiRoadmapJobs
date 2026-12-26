<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45983#issuecomment-8086789979 -->
Red team round 2 pass a (claude) of 3b6a1cc

Verdict: needs_changes

**Source independence:** 14 passages compared with 4 sources (nine Relation paragraphs beside the definitions, theorems and proofs of the two manuscripts; three Lean docstrings beside the collection's docstrings of obstruct, picks and tree; 1.1 and 2.10 beside BK22 §1), none shared beyond forced terms; largest share OAI26lib, 21 of 44 locators; contents compared with OAI26lib's file list: the 21 sections follow its 28 files in import order, several files to a section, an order the *Needs:* chain forces (1.1 → … → 1.8 → 2.12 → 3.13 → 3.14 → 4.19 → 4.20 → 4.21) and the filed text fixes; the four layers are the roadmap's own.

**Research link:** The selection lemma rests on Helly's and Carathéodory's theorems (Bárány and Kalai, 2022) and separation; readiness is one input of the formal proofs accompanying OpenAI's 2026 preprints on the Birch and Swinnerton-Dyer conjecture and on finiteness of Tate–Shafarevich groups. Rests on the README's Summary and on OAI26BSD §3.3.2 and OAI26TSF §7.3.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection's Lean library, which carries all four headlines (obstruct, picks, tree, ready, read in its files). Field: mathematics (convex geometry, nonstandard methods). No source author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The module docstring of the Lean file, and the opening of Layer 3, say that the extended ledgers respond to every query bundle; the theorems give this only for bundles below N, and without that bound the statement is false.

   A reader of `Suggested.lean` takes the list under "Stated below" as what the file proves. Its third bullet (module docstring, lines 26–28) reads: for a good clock, a ledger feasible through reach(r₀ + k) has prefix-monotone extensions, feasible through 3, "that respond at tier `r₀` to every query bundle of every list of length at most `k`". The theorem below it, `exists_responseTree`, and README §3.14(a) conclude this only for the bundles of the list that are below N (`q.Below c.N`), and the README's Summary says so too ("at most N queries and … at most N menus"). The same omission is in the opening paragraph of Layer 3 (README line 375): "a ledger feasible through the next reach can be extended to respond to one query bundle (3.13)", where §3.13(c) assumes (s, m) below N.

   Without the bound the sentence is false. Take the good clock (1, 1, 2, 1, 16) of the Check of 3.13, so N = 1 and reach(1) = 16^49, and put d = 16^49, r₀ = 0, k = 1. In E = ℝ^d let Ω = [0, d]^d and let L consist of the d + 1 closed half-spaces c_i = {x_i ≥ 1} (1 ≤ i ≤ d) and c_0 = {Σ x_i ≤ d − 1}. Any d of them meet in Ω: c_1, …, c_d at (1, …, 1); c_0 and all c_i but c_j at the point with x_j = 0 and the other coordinates 1, of sum d − 1. All d + 1 do not, since the c_i force Σ x_i ≥ d. So L is feasible through d = reach(r₀ + k) and not through d + 1. Let q be the bundle of the d coordinate queries with no menu, and l the list (q). A ledger F ⊇ L responding to q pins all coordinates at some v by one cell c (no cell would do only if Ω were a point), so c ∩ Ω ⊆ {v}; if F is feasible through 2, then c meets each c_i inside Ω, so v lies in all d + 1 cells of L, which is impossible. So no extension of L is feasible through 3 (or 2) and responds to q; q has d > N queries, which is exactly what the theorem excludes.

   Smallest repair: in the module docstring, "to every query bundle of every list of length at most `k`" → "to every query bundle below `N` of every list of length at most `k`"; in the opening of Layer 3, "to respond to one query bundle (3.13)" → "to respond to one query bundle below N (3.13)". On the instance above both sentences then say nothing about q, as the theorems do.

**Summary.** One finding (S01, P2): the module docstring of the Lean file, and one sentence of the opening of Layer 3, state the response theorems without the bound N on the size of a query bundle, and without it they are false (instance below). Every finding, correction and note of round 1 is repaired at this head or settled with a reason that holds, and no repair introduced an error. One format note. The 22 Lean declarations, the 21 sections, the Checks, the supplier sections and, new in this round, all 28 files of the collection's Lean development were read; nothing else was found. No departure from the filed text.

## Round 1, finding by finding

| Round 1 remark | State at this head | Witness |
| --- | --- | --- |
| a/F01 = b/F01 (P2), second Check of 4.20 | repaired | The Check now opens "With the empty ledger in place of origin, both in the clause origin ⊆ stage(j) and as the ledger over which responses are taken", and ends with the negative control "Dropping the clause origin ⊆ stage(j) alone does not admit these ledgers". Recomputed: with Base = ∅ the one-cell ledger {run_ρ(w₀)} is itself a break witness (it contains ∅, is feasible through every n and pins every finite s), a menu with a coordinate outside (1, γ) at the point is broken in it, and a menu with all coordinates in (1, γ) has infimum ≥ 1 > 0, so some member is within the factor 1 + e of it. For the control, f = ρ + 5 at w₀ and 0 elsewhere gives x_f = −5 at the point, −5 > −5·(1 + ρ^(−2)), and x_f = ρ ∈ (1, γ) on holds({a}) for a ∉ w₀ (ρ ≥ 2 and γ ≥ 2ρ are in the Conventions of HyperfiniteLengthCategoriesPartV), so no ledger containing origin and feasible through 2 breaks {f}. Both halves are true. |
| a/C01, unsigned supplier citations | repaired as far as possible | The two citations of GlobalAndLocalRegisters read `GlobalAndLocalRegisters §1.1` (*Needs:* of 4.18 and Layer 4's Dependencies); that roadmap now has an open head and §1.1(a)–(b) there states what 4.18(b) uses. The three roadmaps of the HyperfiniteLengthCategories family are still designs on the board with no folder, and stay unsigned; the reason given holds (the same form is used by HyperfiniteLengthCategoriesPartV for the same suppliers). |
| a/C02, b/C01, b/C02, ConvexAnalysisAndDuality §1.5 | settled, reason holds | The *Needs:* line of 2.11 keeps "ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets)". Main's ConvexAnalysisAndDuality still ends at 1.4, so the id cannot be resolved on a *Needs:* line today. See N01. |
| a/C03, Check of 1.4 | repaired | Title now "The route of (c) needs B < 1"; the sentence (R ≤ bill(y, w) ≤ R at B = 1) is true. |
| a/C04, module docstring | repaired | "The coordinate forms of the two theorems above on desks (README §§2.12(b) and 3.14(b))". |
| a/N01, files of two Mathlib names | repaired | `Equiv.sum_comp` is given with `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean` (the `to_additive` form of `Equiv.prod_comp`, which is in that file at the pin) and `Nat.ceil` with `Mathlib/Algebra/Order/Floor/Defs.lean` (`def ceil` there). |
| a/N02, two Checks | repaired | 3.13: "and not necessarily at higher ones". 4.18: "ℝ 32 (it has every level ≥ 1)", which is GlobalAndLocalRegisters §1.1(a). |
| b/C03, Check of 1.8 | repaired | "(d), again at T = 1, gives (160001)^(100)"; 100·1600 + 1 = 160001 and n·T = 100. |
| b/N01, *Needs:* lines | repaired | 1.4: §§1.1–1.3; 1.6: §§1.2, 1.3 and 1.5; 1.7: §§1.1–1.6; 1.8: §§1.2–1.4 and 1.7; 4.18 adds HyperfiniteLengthCategories 1.1. The four Dependencies paragraphs agree with the lines, and every added section is earlier. |

## N01 — ConvexAnalysisAndDuality §1.5 is still given to two different sections by the open heads

The route of 2.11, the Conventions, the Scope and the contracts cite ConvexAnalysisAndDuality §1.5, *Alternatives for convex sets*. The heads that add SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII define §1.5 with that title and the second statement used (`exists_simplex_dotProduct_pos`: ι finite nonempty, K compact convex with no point having all coordinates ≤ 0); the head that adds ActivationOfProjectedProductsPartII gives §1.5 to Fourier–Motzkin elimination. The second to merge renumbers its addition and its citations; if that is the alternatives section, the four citations of §1.5 here follow it. Nothing to change in this package now.

## Adversarial pass: the record

Lean declarations (context: the section of `ChallengeGame` has `{I C : Type*} [Fintype I]`; the section `Desk` has `{E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]`; `Deduces` and `FeasibleThrough` elaborate with `{E}` only and their bodies use no structure on E).

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `IsBudget` / 1.2(a) | (½, 2, 1, 64); (1, 1, 3, 48); (1, 1, 3, 47); (1, 1, 100, 1600) | 32 ≤ 32; 48 ≤ 48; 48 > 47; 1600 ≤ 1600 | equal to the collection's Budget (Game.lean) | none |
| `ChallengeGame` | I = ∅ (any C); I = Unit, C = ∅ | I = ∅: exactly one row, Σ over ∅ = 0 ≠ 1, no game; C = ∅: no row, fields vacuous, a game exists | I nonempty is forced, as the docstring says; C nonempty is not, and the theorem carries `[Nonempty C]` | none |
| `inc`, `riv`, `Claims`, `InRange` | one task, row c₁ challenged by δ_(c₂), e = ½, M = 2; M = 1 | w = (2, 1): riv 1, inc 2, 1.5 ≤ 2; w = (1, 2): riv 2, inc 1, 3 > 1; M = 1: inc = riv = 1 < 1 + e | direction of the Conventions | none |
| `exists_sparse_obstruction` / 1.8(c) | T = 0; C = ∅; e = M = 1; against obstruct (Round.lean) | 2M < 1 never; C = ∅ would force d = ∅, which every w claims at vacuously; least T = 2, R^42; same bound R^(2+20T) and conclusion as obstruct | true as typed | none |
| `IsLedger`, `Deduces`, `FeasibleThrough` / 2.9 | n = 0; Ω = ∅; Ω = [0, 3] with [0, 1], [1, 2], [2, 3] | through 0 ⇔ Ω ≠ ∅; never; through 1 and not 2 | equal to 2.9(a) | none |
| `comparisonCell` | f = 1, g = 3, e = ½ | 1 ≤ 4.5 in, 3 ≤ 1.5 out; closed and convex for continuous affine f, g | cell of 2.12 | none |
| `exists_selection` / 2.12(a) | I = ∅; C = ∅; cell count; E with a topology unrelated to its vector structure | range empty, L feasible through R ≤ R^(7+20T); no a, `[Nonempty C]` present; R + 2R·2R = R + 4R² ≤ 5R² ≤ R⁵ (R ≥ 2), #d·R⁵ ≤ R^(2+20T)·R⁵; route uses only images under continuous affine maps to ℝ^s | true as typed, equal to picks (Picks.lean) on coordinates | none |
| `Clock`, `Clock.Good`, `Clock.reach` / 3.13(a) | (1, 1, 2, 1, 16); k ≤ N | 16 ≤ 16, 16 ≥ 3, 2 < 4; 16, 16^49, 16^2401; (k + 1)·S^(7+20T) ≤ S²·S^(7+20T) = S^(9+20T) | equal to Clock, OK, span (Clock.lean) | none |
| `QueryBundle`, `Below`, `Pins`, `Answered`, `Broken`, `RespondsAt` / 2.10, 3.13(b) | μ = ∅; s = ∅; M = 1; smaller bundle | no answer in ∅, only nonempty menus asked; every ledger pins ∅; ¬(1 < f < 1) always, every nonempty menu broken; pins and breaks restrict | equal to Answer, Break, Response (Response.lean), with `IsLedger B` added, which the route's B satisfies | none |
| `exists_responseTree` / 3.14(a) | k = 0; step with q :: l; bundle above N (instance of S01) | F ≡ L, reach(r₀) ≥ r ≥ 3; L ⊆ Z_q ⊆ F_q(l), tier r₀ + k persists to r₀; d = 16^49 coordinate queries cannot be pinned | true as typed; the module docstring drops `Below c.N` | S01 |

README targets.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(c) and Checks | K = ∅; P = ½δ_0 + ½δ_2, f = id; x₁ = ½δ_0 + ½δ_1, x₂ = ⅓δ_0 + ⅔δ_1; diagonal coupling | one atom; mean 1 forces Q = P; weight of (1, 1) = ⅓; coupling 1 against ½, product ½ = ½ | hold | none |
| 1.2(c) | f = hit(i, ·); f = hit(i, ·)·w(i, a_i) | resampling at i with x = y gives both identities | holds | none |
| 1.3(a)–(d) | mass of ξ_(t+1,i); W_(t+1) − W_t; constant table | 1 − E[q_t] + E_dense[hit] = 1; E_(D_t)[riv] − Σ_i E[q_t·w]; Σ_t Σ_i E_ξ[q_t] = R | hold | none |
| 1.4(b)–(c) | R = 2, K = ∅; H = 0; B = 1 | 2 ≤ 2; "can (B, 0)" is impossible (supports of probabilities are nonempty), so (c) is vacuous there; R ≤ bill ≤ R | hold | none |
| 1.5(a) and Check | R = 48, b = 1152, b′ = 0, slots 0 and 2 | 1152·2 = 2304 = 48² ≡ 0 mod R², ≢ 0 mod 110592; in general the product has absolute value < R²·R | holds | none |
| 1.5(c)–(e), 1.6 | index sets S × K and K ⊔ (I × S); E[off²] | R²·#K + 1; R²·(#K + n·R²) + 1; (1/R⁴)·Σ_b cross(b, b) ≤ 1/R², then M/R | hold | none |
| 1.7(a)–(c) | chain of (c) at d = R·n·k | vw ≤ (R⁶k + 1)H ≤ R⁷kH; rw ≤ 2R¹⁵kH + 1 ≤ R¹⁷kH; dw ≤ R¹³kH + R¹⁸kH ≤ R²⁰kH; 1 + R²·rw ≤ R²⁰kH | hold | none |
| 1.8(a)–(d) and Checks | (2 + e)nM against eR/2; n = 3, R = 48; n = 100, R = 1600 | (4 + 2e)nM ≤ 6nM ≤ eR; 48^42 ≈ 4.1·10^70, 145³ = 3,048,625; 1600^42 ≈ 3.7·10^134, 160001^100 ≈ 10^520; after n·T moves Φ ≤ n(log M − T·log(1 + e)) < 0 | hold | none |
| 2.9–2.11 and Checks | Ω = [0, 2], L = {[0, 1], [1, 2]}; segment (2, −1)–(−1, 2); I = ∅ | only v = 1; 3a − 1 > 0 and 2 − 3a > 0 ⇔ ⅓ < a < ⅔; excluded by feasibility | hold | none |
| 2.12(c) and Check 3 | #I = 1, R = 16, T = 2, 1; #I = 100, R = 1600, T = 2 | 16⁵·17² = 303,038,464; 16⁵·17 = 17,825,792; 16^47 ≈ 3.9·10^56; ≈ 7·10^1056 against 1600^47 ≈ 3.9·10^150 | hold | none |
| 3.13(c) | not-bad menu; key off the menu | L′ ∪ {f ≤ 1} not feasible through S ⇒ L′ ⊢_S (f > 1); 2S cells for [1, M]; key(μ, f) ∈ μ always | holds | none |
| 3.15(a)–(b) and Check | sched(2, 16); chain of (b) | (¼, e², 64, 256, 16⁶): 16·256·7.389 ≈ 30265 ≤ 4,194,304, 2e² ≈ 14.78 < 1.25^64 ≈ 1.6·10⁶; 29 + 160p³ ≤ 256p³ ≤ p¹¹ (p ≥ 2); 352kt + 112k ≤ 464kt ≤ 1000kt ≤ l | hold | none |
| 4.16(a)–(c) | values on run_p(A); W < N; A = ∅ | −p, p − c·p, p − c, so σ is additive, homogeneous and σ(c) = c; holds(t) empty; empty cell, statement vacuous | hold, with "supported on" as in HyperfiniteLengthCategoriesPartV §1.1(a) | none |
| 4.17(a)–(d) | plane stage 0; f = id; route of (c) | empty tape, queue(0) empty; n ≤ capacity ≤ idx; ask has exactly max(idx, horizonCount(idx)) letters, kept whole | hold, and agree with ShelfQueue.lean (test₂, queue_short, queue_bound, queue_mono, queue_hits) | none |
| 4.18(a)–(b) | parameters of dial; levels | e = precision^(−2), M = exp(precision) = ceiling, N = size², n = horizonN^capacity; 32, 32, 32, 33, 34, 34 | hold, agree with Params.lean (window: span(k + k)·n ≤ w) | none |
| 4.19–4.21 | admissible clock at ν ≥ width; reserves; ρ = 10 | reach·size ≤ width ≤ ν; origin through reach(capacity + capacity), B through reach(0 + capacity); residuals 1 and 5: 1 ≤ 1.01·5, 5 > 1.01·1 | hold, agree with Trail.lean (trail, first) and Ready.lean (witness, Trail.spec) | none |
| Second Check of 4.20 | Base = ∅ throughout; clause dropped alone | as in the table of round 1 above | true in both halves | none |
| Module docstring, third bullet; opening of Layer 3 | clock (1, 1, 2, 1, 16), d = 16^49, d + 1 half-spaces | feasible through d, not d + 1; the bundle of d coordinate queries has no response in a ledger feasible through 2 | false without "below N" | S01 |

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 | yes, accepted design on the board | yes: (a) weights, support, mass, Dirac, bind, images, densities, uniform probabilities, exchange; (e) nonnegative `Finsupp` weights | binary product only there; the finite product is this roadmap's |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes: Cauchy–Schwarz E(fg)² ≤ E(f²)·E(g²) in (a) | |
| 2.11 | ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets) | not on main; §1.5 at the heads adding SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII | yes: second statement, with the hypotheses used | N01 |
| 2.11 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes: (e) | |
| 4.16 | HyperfiniteLengthCategoriesPartV 1.1 | yes, accepted design | yes: (a) worlds, readers, forms, support with bounded readers, monotone | |
| 4.17 | HyperfiniteLengthCategories 1.1 | yes, accepted design | yes: (a) trims and prefix, (c) budget, idx, short tape, capture, (d) preorder | |
| 4.17 | HyperfiniteLengthCategories 1.3 | yes | yes: (a) heads of most worlds, (b) stages and first stages, (d) bound on z_j, (e) upper bounds | |
| 4.17 | HyperfiniteLengthCategories 2.4 | yes | yes: (d) representation | |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes | yes: transfer, ★ | |
| 4.17 | HyperfiniteLengthCategories 3.6 | yes | yes: (e) idx | |
| 4.17 | HyperfiniteLengthCategories 3.7 | yes | yes: order and arithmetic on ℕˢ | |
| 4.17 | HyperfiniteLengthCategories 3.8 | yes | yes: (a) horizonN represented by max(idx, horizonCount(idx)) | |
| 4.18 | HyperfiniteLengthCategories 1.1 | yes | yes: (a) Alphabet_n, letters | |
| 4.18 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 4.18 | HyperfiniteLengthCategories 3.7 | yes | yes: (c) exp, log, ceilings on ℝˢ | |
| 4.18 | HyperfiniteLengthCategories 3.8 | yes | yes: (a) | |
| 4.18 | HyperfiniteLengthCategories 4.13 | yes | yes: (b) std(n) ≤ idx, std(n) < horizonN | |
| 4.18 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes: (a) ≼_g | |
| 4.18 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes: (a) H > 0 and 1 ≺ H | |
| 4.18 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes: (b) fitting as |s| ≤ H^n, (c) width, precision, ceiling | |
| 4.18 | GlobalAndLocalRegisters §1.1 | yes, at the open head of that roadmap | yes: (a) ℝ every level ≥ 1; (b) products, multisets, injections, Set and maps one level up | |
| 4.19 | HyperfiniteLengthCategories 1.1 | yes | yes: plane stages, least stage | |
| 4.19 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 4.19 | HyperfiniteLengthCategories 3.6 | yes | yes: internal maps and lists | |
| 4.19 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes: parameter triples (its Conventions), (c) | |
| 4.20 | HyperfiniteLengthCategories 1.1 | yes | yes: (d) common upper bounds | |
| 4.20 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 4.20 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes: (d) ∅ and singletons fit | |
| 4.20 | HyperfiniteLengthCategoriesPartV 1.2 | yes | yes: (a) observers with a fullness, the three clauses used in 4.20(b) | |
| 4.21 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 4.21 | HyperfiniteLengthCategories 3.6 | yes | yes | |
| 4.21 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes: window and Wins, (c) | |
| 4.21 | HyperfiniteLengthCategoriesPartV 1.2 | yes | yes: (b) nearness, (c) the specification as restated in 4.21(b), (d) ready | |

Comparison citations, opened: MultivariateMomentProblemsAndPositivstellensatze §5.1 and ApproximateNashEquilibria §3.1 (on main); ConvexAnalysisAndDuality §1.4 (on main, naming `exists_forall_dual_pos_iff`, which is in the namespace `TauCeti` of `TauCeti/Geometry/Convex/Cone/Alternative.lean` at the pin); HyperfiniteLengthCategories §4.13(e) and HyperfiniteLengthCategoriesPartV §1.3(d) (designs). The consumers named under Downstream consumers are filed targets on the board; the filed texts of InterpolationAtRetainedPlaces (Parts I–V) and RestrictionToSynchronizedIntervalsPartVIII cite §21 of this roadmap, and that of VerticalFluxReductionPartII cites §17 and §17(d), as the README says.

Dependency check, output:

```
depcheck: 150 roadmaps, 773 edges, 0 problem(s)
```

Section check, output:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 53ac7d2)
sections: 0 finding(s) against bf9de10230f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Headline theorems and padding

Headlines of the README: the selection lemma (2.12(a)), the sparse obstruction (1.8(c)), local responses (3.14(a)), readiness (4.21). The first three are stated (`exists_selection`, `ChallengeGame.exists_sparse_obstruction`, `exists_responseTree`). Readiness is named in the module docstring as not statable, with what is missing; the pinned Tau Ceti has no stage system, internal types or observers (searched by object). No padding: three theorems, none a one-step consequence of the library or of a definition, and nineteen definitions with real bodies, each used by a headline. No `set_option`, `lemma`, example, sorry'd data, process word or machine path.

## Verified sound

- Declarations read: 22 of 22, each beside its README statement and its elaborated type.
- Targets read: 21 sections with every clause, route, Check and Example; the Summary, Conventions, Scope, contracts and References.
- Checks tested: 44 Checks, the 4 witnesses of the Conventions and 8 Examples; every one with a number or an instance recomputed; none false at this head.
- Locators verified: 16 into OAI26BSD and OAI26TSF (Definition 3.25, Theorem 3.26 with (3.9), Lemma 3.27 on printed p. 46, `OAI26BSD line 2203`–`2248`; Brouwer and AP = BP on p. 47, `OAI26BSD line 2285`; random measures with second-moment bounds and moves along linear dependences, pp. 47–49, `OAI26BSD line 2294`–`2353`; the proof of Theorem 3.26, pp. 49–50; Definition 7.5 and Theorem 7.6 on p. 130, `OAI26TSF line 6434`–`6451`; R_(j+1) = ⌊√R_j⌋ and Helly on p. 131, `OAI26TSF line 6466`–`6476`); BK22 §1 (`BK22 line 18`–`22`). New in this round: every declaration the README names in the 27 files of `EllipticRank/Particle` and in `RankCircuits/NSA/ShelfQueue.lean` exists in its file (207 names, including the private lemma orthant of Separate.lean and its use of `geometric_hahn_banach_closed_compact`), and none of the 28 files contains sorry, axiom, admit or native_decide.
- Library names: the 21 Mathlib names of the contracts, each in the file the contracts give, and `TauCeti.exists_forall_dual_pos_iff`; `Convex.helly_theorem_compact'` takes an arbitrary family in a Hausdorff space of finite dimension, as 2.10 uses it.
- Sibling citations checked: 33 rows above and 6 comparison citations.
- Ownership: "feasible through", "selection lemma", "near minimizer" and the Lean names searched on main, at the open heads and on the board. The first selection lemma of HellyTypeTheoremsAndPiercing §3.1 is another statement (points in simplices). No second owner, no shared fully qualified name, no library near-match.
- The pull request changes only the package's folder; `additions.json` is empty and the README has no gap.
- Filed text: 21 sections and the preamble compared; departures: none. Three places follow the filed text in another form and are carried: the separation statement filed as the addition written in SimultaneousFeasibilityOfPrices §16 is cited where that text now stands, ConvexAnalysisAndDuality §1.5; the filed remark that ConvexAnalysisAndDuality's opening names Carathéodory's and Helly's theorems as Mathlib's is carried by citing the Mathlib declarations themselves; the filed `LinearMap.leftInverse` is the declaration `LinearMap.exists_leftInverse_of_injective`. The general forms of Layers 2 and 3, 1.8(d), 2.12(c) and the admissible clocks of 4.19–4.21 are additions beside the filed statements, each of which stays a clause (2.9(d), 2.10(b), 2.11(b), 2.12(b), 3.13(d), 3.14(b), 4.19(c), 4.20(c), 4.21(b)).

Source independence: 14 passages compared with 4 sources (nine Relation paragraphs beside the definitions, theorems and proofs of the two manuscripts; three Lean docstrings beside the collection's docstrings of obstruct, picks and tree; 1.1 and 2.10 beside BK22 §1), none shared beyond forced terms; largest share OAI26lib, 21 of 44 locators; contents compared with OAI26lib's file list: the 21 sections follow its 28 files in import order, several files to a section, an order the *Needs:* chain forces (1.1 → … → 1.8 → 2.12 → 3.13 → 3.14 → 4.19 → 4.20 → 4.21) and the filed text fixes; the four layers are the roadmap's own.

Research link: The selection lemma rests on Helly's and Carathéodory's theorems (Bárány and Kalai, 2022) and separation; readiness is one input of the formal proofs accompanying OpenAI's 2026 preprints on the Birch and Swinnerton-Dyer conjecture and on finiteness of Tate–Shafarevich groups. Rests on the README's Summary and on OAI26BSD §3.3.2 and OAI26TSF §7.3.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection's Lean library, which carries all four headlines (obstruct, picks, tree, ready, read in its files). Field: mathematics (convex geometry, nonstandard methods). No source author matches the pull request's author.

## Not verifiable

- The three suppliers of the HyperfiniteLengthCategories family exist only as accepted designs on the board; their sections were read there and may be renumbered or reworded when they are packaged.
- The consumers named under Downstream consumers have no README yet; only their filed texts were read.
- No Lean was elaborated in this pass; the elaborated types of the 22 declarations were read as recorded at this head.
- The venue of BK22 (Bull. Amer. Math. Soc. 59, 2022) was read from the arXiv record, not from the publisher.
- The collection's files were read as text; nothing was built, so "proves" rests on the absence of sorry and axiom in the 28 files and on the statements read.

## Source issues

- none

## For the human reviewers

- Licence: the three theorems of `Suggested.lean` have the hypotheses and conclusions of obstruct, picks and tree in openai/math, `lean/OAI/NumberTheory/EllipticRank/Particle` (Round, Picks, Tree; Apache-2.0), generalised, with other names and binders.
- Licence: the headline sources (OAI26BSD, OAI26TSF, OAI26lib) are machine-written, unrefereed texts of the repository openai/math, whose licence file leaves the copyright line unfilled.
- Arrangement: the 21 sections follow the files of that Lean folder in import order; the dependencies and the filed text force the order, so it is reported here and not as a finding.
- Merge order: the roadmap cannot reach the repository before its three board-only suppliers, GlobalAndLocalRegisters, and one of the two pull requests that add ConvexAnalysisAndDuality §1.5.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3b6a1cc847715d8738994aa142dbf325a8df4e40", "job": "RT-SimultaneousNearMinimizers~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
