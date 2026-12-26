<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45983#issuecomment-8086932786 -->
Red team round 2 pass b (claude) of 3b6a1cc

Verdict: accepted

**Source independence:** 13 passages compared with 4 sources (Definition 3.25, Theorem 3.26, Lemma 3.27 and the openings of two proofs in OAI26BSD, Definition 7.5 and Theorem 7.6 with its proof in OAI26TSF, and BK22 §1, beside the Relation paragraphs of 1.8, 2.9, 2.10, 2.12, 3.13, 4.17 and 4.21; five Lean docstrings beside the collection's statements), none shared beyond technical terms of at most eight words; largest share OAI26lib, 21 of 49 locators; contents compared with OAI26lib's file list and imports: the 21 sections follow the import order of its 28 files, several files to a section, an order the needs lines force (1.1 → … → 1.8 → 2.12 → 3.13 → 3.14 → 4.19 → 4.20 → 4.21) and the filed text fixes; the four layers are the roadmap's own: independent.

**Research link:** 4.21 proves the readiness that the formal proofs of the OpenAI Math Release (2026) take as an input for zeros and ranks of elliptic L-functions over ℚ and finiteness of Tate–Shafarevich groups (README Summary; OAI26BSD Theorem 3.26, OAI26TSF Theorem 7.6); Layers 1–2 are Helly- and Carathéodory-type selection (Bárány–Kalai 2022, §1).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, `lean/OAI/NumberTheory/EllipticRank/Particle`, all files read at commit 25d68c0), which carries all four headlines; not refereed. Field: mathematics (convex geometry, nonstandard methods). No source author matches the pull request's author. Lowest rung: Mathlib's Helly and Carathéodory.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; one small correction and two format notes, none blocking. The one finding of round 1 (the second Check of 4.20) is repaired and the repaired Check is true, including its new negative control. Every stated result, Check and worked example was recomputed, the three Lean headlines agree with the README and with the collection's declarations, and all 28 files of the collection's Lean development that the README names were opened this round: every declaration name the README lists is in the file it is listed under. No departure from the filed text.

## Round 1, finding by finding

| Round 1 remark | State at this head | Witness |
| --- | --- | --- |
| Pass a F01 and pass b F01 (P2): the second Check of 4.20 said one-point ledgers form a trail once the clause origin ⊆ stage(j) is dropped | repaired | The Check (README line 577) now opens "With the empty ledger in place of origin, both in the clause origin ⊆ stage(j) and as the ledger over which responses are taken", and ends with the negative control "Dropping the clause origin ⊆ stage(j) alone does not admit these ledgers". Both halves recomputed (table below, last two rows); no new error |
| Pass a C01: the citations of the board-only suppliers carry no section sign | partly repaired, the rest cannot be done in the package | `GlobalAndLocalRegisters §1.1` is now signed on the needs line of 4.18 (line 522) and in the Dependencies of Layer 4 (line 607), and resolves at the head of the pull request that adds that roadmap. The citations of HyperfiniteLengthCategories and its Parts II and V stay unsigned. I repeated the test on a copy: with the sign added the section check reports 31 unresolved citations ("no roadmap has that name"), since those three roadmaps are accepted designs on the board with no folder in the roadmap repository. The reason given in the repair holds; the sign is owed when the folders exist |
| Pass a C02, pass b C01 and C02: the needs line of 2.11 cites ConvexAnalysisAndDuality by its layer and the section's title; §1.5 exists only at open heads, and another open pull request gives §1.5 to another section | settled as not actionable in the package; the reason holds | Tested on a copy: `ConvexAnalysisAndDuality §1.5` on the needs line of 2.11 gives one unresolved citation. On main ConvexAnalysisAndDuality ends at §1.4; §1.5 *Alternatives for convex sets* is at the heads that add SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII, and the head that adds ActivationOfProjectedProductsPartII has §1.5 *Fourier–Motzkin elimination* instead. The second to merge renumbers its addition and its citations |
| Pass a C03: the Check of 1.4 claimed that B < 1 "cannot be weakened" | repaired | Title now "The route of (c) needs B < 1" (line 153); the sentence states only that the chain reads R ≤ bill(y, w) ≤ R at B = 1 |
| Pass a C04: the module docstring named two coordinate forms as "the coordinate forms of the README" | repaired | `Suggested.lean` lines 30–31: "The coordinate forms of the two theorems above on desks (README §§2.12(b) and 3.14(b))" |
| Pass a N01: two Mathlib names without a file | repaired | Contracts, lines 643 and 651; `Equiv.prod_comp` is at line 743 of the file named and `Nat.ceil` is `def ceil` in the file named, both opened at the pin |
| Pass a N02: two loosely worded Checks | repaired | Line 402 "not necessarily at higher ones"; line 528 "ℝ 32 (it has every level ≥ 1)", which is GlobalAndLocalRegisters §1.1(a) at its head |
| Pass b C03: the label of the count 160001^100 | repaired | Line 252 "(d), again at T = 1, gives (160001)^(100)"; 100·log₁₀ 160001 ≈ 520.4 against 42·log₁₀ 1600 ≈ 134.6 |
| Pass b N01: needs lines omitting sections used directly | repaired | Lines 147, 196, 218, 245, 522 and the Dependencies paragraphs; each added section is earlier, and the section check reports no cycle |

## C01 — "The size bound of 4.18(a) is what the collection's Lean calls window" names the wrong one of two declarations

A reader who matches the declaration list of 4.18 to its claims is sent to the wrong theorem. The Conventions (line 35) say that the size bound of 4.18(a) is the collection's `window`, and the heading of 4.18 is "The size bound and the coding of reader queries". In `EllipticRank/Particle/Params.lean` the declaration size_bound is the first claim of 4.18(a) (a fitting internal finite set has at most size elements), horizon is the second (horizonN ≤ size), and window is the conjunction of the last two (dial is good, and reach(2·capacity)·size ≤ width). So the collection's own "size bound" is a different statement from its "window", and both are in the list at line 518. Would the bullet read: "the *fit of the reach*, reach(2·capacity)·size ≤ width with the goodness of dial (4.18(a)), is what the collection's Lean calls window; its size_bound is the bound #s ≤ size of the same clause"? Any wording that keeps the two apart will do.

## N01 — Two docstrings of the Lean file use the README's abbreviation P for a folder

`Suggested.lean` lines 104, 141 and 221 cite `P/Round.lean`, `P/Picks.lean` and `P/Tree.lean`; P is defined only in the README's Conventions. Writing `EllipticRank/Particle/Round.lean` (and likewise) lets the file be read alone.

## N02 — "The selection lemma" is also the name of another theorem in an open roadmap

HellyTypeTheoremsAndPiercing §3.1 is the "First selection lemma" of convex geometry (a point in many simplices), a different statement. A clause in the Summary ("not the first selection lemma of Bárány") would spare a reader of both the confusion. No ownership question arises: the objects differ.

## Questions for the author

- The Downstream consumers paragraph says how RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares use 4.21. The filed texts of InterpolationAtRetainedPlacesPartIII and VerticalFluxReductionPartII on the board do cite this roadmap's §21 and §17; in the filed texts of the other two I found this roadmap's name only among the abbreviations, and none of the four has a README yet. Is the sentence about those two taken from their filed routes?

## Declarations of the Lean file, with context

`packages/SimultaneousNearMinimizers/Suggested.lean`, namespace `TauCetiRoadmap.SimultaneousNearMinimizers`, 22 declarations. Context of the block of `ChallengeGame`: `{I C : Type*} [Fintype I]`. Context of the section `Desk`: `{E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]`. Elaborated types read as recorded at this head (unchanged since round 1 but for a docstring); no Lean was run in this pass.

| Declaration | Binders kept | Instances tried | Values computed | Result |
| --- | --- | --- | --- | --- |
| `IsBudget` | e, M, n, R | (½, 2, 1, 64); (1, 1, 3, 48); (1, 1, 3, 47); (1, 1, 100, 1600) | 32 ≤ 32; 48 ≤ 48; 48 > 47; 1600 ≤ 1600 | README 1.2(a); same six fields as the collection's Budget |
| `ChallengeGame` | I, C, `[Fintype I]` | I empty; C empty with I a point | Σ over ∅ = 0 ≠ 1, no game; no rows, a game exists | I nonempty forced, C nonempty not; the theorem carries `[Nonempty C]` |
| `ChallengeGame.inc`, `.riv`, `.Claims`, `.InRange` | I, C, `[Fintype I]`, G | one task, row c₁ challenged by δ at c₂, e = ½; M = 1 | w = (2, 1): riv 1, inc 2, 1.5 ≤ 2; w = (1, 2): riv 2, inc 1, 3 > 1; M = 1: inc = riv = 1 < 1 + e | direction as the Conventions say |
| `ChallengeGame.exists_sparse_obstruction` | I, C, `[Fintype I]`, `[Nonempty C]`, G, T | C empty; T = 0; M = 1; against the collection's obstruct | d = ∅ and every w claims vacuously, so false without `[Nonempty C]`; 2M < 1 impossible; one row suffices; same bound R^(2+20T) and same conclusion | true as typed |
| `IsLedger` | E with the three instances | — | closed and convex cells | README 2.9(a) |
| `Deduces`, `FeasibleThrough` | E only | n = 0; Ω = ∅; Ω = [0, 3] with [0,1], [1,2], [2,3] | feasible through 0 ⇔ Ω ≠ ∅; Ω = ∅ never feasible; through 1, not 2 | the dropped instances are not used by the bodies |
| `comparisonCell` | E with instances, e, f, g | f = 1, g = 3, e = ½ | 1 ≤ 4.5 in; 3 ≤ 1.5 out | closed (continuity) and convex (affine difference) with no compatibility of topology and addition |
| `exists_selection` | E with instances, Ω compact convex, `IsLedger L`, `[Fintype I]`, `[Nonempty C]`, budget, 2M < (1+e)^T, feasibility, box deductions | I empty; C empty; cell count | range empty, L feasible through R ≤ R^(7+20T); no a, hypothesis present; R + 4R² ≤ 5R² ≤ R⁵ at R ≥ 2, and R^(2+20T)·R⁵ = R^(7+20T) | true as typed, README 2.12(a); hypotheses and conclusion of the collection's picks |
| `Clock`, `Clock.Good`, `Clock.reach` | — | (1, 1, 2, 1, 16) | 16 ≤ 16, 16 ≥ 3, 2 < 4; 16, 16^49, 16^2401 | README 3.13(a); the collection's Clock, OK, span |
| `QueryBundle`, `.Below`, `Pins`, `Answered`, `Broken`, `RespondsAt` | E with instances | empty menu; s = ∅; M = 1 | no answer in ∅, excluded by `μ.Nonempty`; every ledger pins ∅; every nonempty menu broken | README 2.10 and 3.13(b); `IsLedger B` is needed since B is a bare set of sets, and holds for the B of the route |
| `exists_responseTree` | E with instances, Ω compact convex, good clock, `IsLedger L`, Base ⊆ L, r₀, k | k = 0; list q :: l; q not below N | F ≡ L with reach(r₀) ≥ r ≥ 3; F(q :: l) = F_q(l) ⊇ Z_q ⊇ L; Z_q = L | true as typed, README 3.14(a); the collection's tree has the same three clauses |

## Adversarial pass on the README

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) thinning and Checks | K = ∅; P = ½δ₀ + ½δ₂ on ℝ, f = id | one atom; no Dirac law has mean 1, so two atoms = #K + 1 | holds | none |
| 1.1(c) product law, resampling | I = ∅; x₁ uniform, x₂ = ⅓δ₀ + ⅔δ₁; diagonal coupling with f = [a₁ = a₂] | one row of weight 1; weight ⅓ at (1, 1); coupling 1 against ½, product ½ = ½. Resampling at y = x applied over all i forces the product, so "joint fixed by choice" and ⊗x agree | holds | none |
| 1.2(c) and Checks | n = 1; M = 1; (1, 1, 3, 47) | Q = hit = 1; inc = 1 < 1 + e; 48 > 47 | holds | none |
| 1.3(a)–(d) | mass of ξ_(t+1,i); D₀ = δ_a; constant table; W_(t+1) − W_t | 1 − E[q_t] + E_dense[hit] = 1; 1 − E_dense₀[hit] + hit(i, a); Σ_t Σ_i E_ξ[q_t] = R; E_(D_t)[riv] − Σ_i E[q_t·w], W₀ ≤ nM, W_R ≥ 0 | holds | none |
| 1.4(b), (c) | K = ∅, R = 2; B = 1 | #K + 2 = 2 ≤ (#K + 1)·R = 2; R ≤ bill ≤ R, no contradiction | holds; the Check now says only this | none |
| 1.5(a) and Check | R = 48, b = 1152 < R² = 2304, b′ = 0, slots 0 and 2 | 1152·2 = 2304 ≡ 0 mod R², ≢ 0 mod R³ = 110592; in general the product is below R²·R in absolute value | holds | none |
| 1.5(c)–(e) widths | index sets S × K and K ⊔ (I × S) | R²·#K + 1; R²·(#K + n·R²) + 1 = vw/H | as stated | none |
| 1.6(a), (b) | E[off²]; Cauchy–Schwarz; y ≡ ξ | Σ_b cross(b, b)/R⁴ ≤ R²/R⁴; (1/R)·M; pool = dense_t and the bound reads bill(ξ, w) ≤ RB + nM | holds | none |
| 1.7(a)–(c) | one task, C = ℕ, P = ½δ₀ + ½δ₂; d = Rnk | tests [a = 0], [a = 2] force D = P, 2 ≤ 0 + 2 + 1 atoms; vw ≤ (R⁶k + 1)H ≤ R⁷kH; rw ≤ R¹⁶kH + 1 ≤ R¹⁷kH; dw ≤ R¹³kH + R¹⁸kH ≤ R²⁰kH; 1 + R²·rw ≤ R²⁰kH | holds | none |
| 1.8(a)–(c) | (2 + e)nM against eR/2; T = 0; e = M = 1 | (4 + 2e)nM ≤ 6nM ≤ 16nM ≤ eR; R(z + ½) + eR/2 = (1 + e)R(z/(1+e) + ½); 2M < 1 impossible; least T = 2, 2·R^(41) ≤ R^(42) | holds | none |
| 1.8(d) and Check | n = 3, R = 48, T = 1; n = 100, R = 1600, T = 1 | 145³ = 3,048,625; 48^42 ≈ 4.1·10^70; 160001^100 ≈ 10^520.4; 1600^42 ≈ 3.7·10^134; a move to c = a_i is excluded since (1 + e)w ≤ w fails for w ≥ 1 | holds | none |
| 2.9 and Checks | n = 0; three intervals | Ω ≠ ∅; [0,1] ∩ [2,3] = ∅ | holds | none |
| 2.10 and Checks | s = ∅; n = 0; Ω = [0, 2], L = {[0,1], [1,2]} | L′ = L; the family is {π(Ω)}; only v = 1. The pinned Helly statement asks every subfamily of at most finrank + 1 members to meet, as the route uses it | holds | none |
| 2.11 and Checks | I = ∅ with L ⊢ false; segment (2, −1)–(−1, 2) | no probability on ∅; 3a − 1 > 0 and 2 − 3a > 0 ⇔ ⅓ < a < ⅔; no point of the segment has both coordinates ≤ 0 | holds | none |
| 2.12(a)–(c) and Checks | Ω a point with keys 1 and 3; #I = 1, R = 16, T = 2, 1; #I = 100, R = 1600 | 1 ≤ 1.5, 1 ≤ 4.5, 3 > 1.5; 16⁵·17² = 303,038,464; 16⁵·17 = 17,825,792; 16^47 ≈ 3.9·10^56; 10^1056.8 against 1600^47 ≈ 3.9·10^150 | holds | none |
| 3.13(a)–(d) | S = reach(n), k ≤ N; route of (c) | k + 1 ≤ S² and S²·S^(7+20T) = reach(n + 1); 16kM ≤ 16NM ≤ er ≤ eS; cells {f ≤ 1}, {f ≥ M} give 2S cells for [1, M]; candidates all queries, nonempty | holds | none |
| 3.14 | k = 0; step | as `exists_responseTree` above | holds | none |
| 3.15(a), (b) and Check | p = 2, n = 16; chain of (b) | (¼, e², 64, 256, 16⁶): 16·256·7.389 ≈ 30,265 ≤ 4,194,304; 14.78 < 1.25^64 ≈ 1.6·10⁶; 29 + 160p³ ≤ 256p³ ≤ p¹¹; 16(22kt + 7k) ≤ 464kt ≤ l | holds; same statement as the collection's scheduled | none |
| 4.16(a)–(c) and Checks | values on run_p(A); W < N; n = 0 | −p, p − cp, p − c, so σ is additive, homogeneous, σ(c) = c; holds(t) empty for #t > W; run_p(∅) lies in the desk | holds, with "supported on" as in HyperfiniteLengthCategoriesPartV §1.1(a) (bounded readers) | none |
| 4.17(a)–(d) and Checks | plane stage 0; f = id; route of (c) | empty tape, queue(0) empty; n ≤ capacity ≤ idx; z_j < max(idx, horizonCount(idx)), and the scroll ask has exactly that length, so the cut keeps it | holds against HyperfiniteLengthCategories §§1.1(c), 1.3(b), (d); capacity and queue are the germs the collection defines | none |
| 4.18(a), (b) and Checks | parameters of dial; levels | e = precision^(−2), M = exp(precision) = ceiling, N = size², l, p and the bound of 3.15(b) are those of precision and width in HyperfiniteLengthCategoriesPartV §1.1(c); 32, 32, 32, 33, 34, 34 by GlobalAndLocalRegisters §1.1(a)–(b) | holds | C01 on a name |
| 4.19–4.21 | reserves; ρ = 10 with values 9 and 5; ν ≥ width | capacity + capacity for origin, 0 + capacity for B; 1 ≤ 1.01·5 and 5 > 1.01·1; reach·size ≤ width ≤ ν | holds; the trail has the four clauses of the collection's Trail, and 4.21(b) is the specification of HyperfiniteLengthCategoriesPartV §1.2(c) | none |
| Check 2 of 4.20, first half (empty ledger in place of origin) | stage ≡ the one cell {run_ρ(w₀)}; menus with a value outside (1, γ) at the point; menus with all values inside | the stage contains ∅, is feasible through every n and pins every finite s, so it is its own break witness in the first case; in the second the infimum m of the values is ≥ 1 > 0 and some member has value < (1 + e)·m; residual observer f ↦ clamp(f)(w₀), which the Check of HyperfiniteLengthCategoriesPartV §1.2 shows has fullness False only (reader −1 at w₀, 0 elsewhere, ticket a ∉ w₀) | true | none |
| Check 2 of 4.20, negative control (only the clause dropped) | f = ρ + 5 at w₀ and 0 elsewhere, bounded; a ∉ w₀; query (∅, {{f}}) | x_f = −5 and −5 > −5(1 + ρ^(−2)), not answered; on holds({a}) every world differs from w₀, so x_f = ρ ∈ (1, γ) as ρ ≥ 2 and γ ≥ 2ρ, and a ledger containing origin and feasible through 2 has a point of its deducing cell there, so no break | true | none |
| Witnesses of the Conventions | r = 16, T = 2; ρ = 10, γ = 100 | 16, 16^49, 16^2401 (16^98 under the other reading); window (−90, 9); Wins(9, 5), not Wins(5, 9) | hold | none |

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 | yes, accepted design on the board | yes: (a) weights, support, mass, Dirac laws, bind, images, densities, uniform probabilities, exchange; (e) the bijection with nonnegative `I →₀ ℝ` | only the binary product is there; the finite product is stated here |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes: the Cauchy–Schwarz inequality in (a) | |
| 2.11 | ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets) | not on main; §1.5 at the heads adding SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII | yes: its second statement, ι finite nonempty, K compact convex with no point ≤ 0, a probability vector positive on K | settled in round 1; the id is contested by a third open head |
| 2.11 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes: (e) | |
| 4.16 | HyperfiniteLengthCategoriesPartV 1.1 | yes, accepted design | yes: (a) worlds, readers, forms, support and its monotonicity | |
| 4.17 | HyperfiniteLengthCategories 1.1, 1.3, 2.4, 2.5, 3.6, 3.7, 3.8 | yes, accepted design | yes: 1.1(a) trims and prefixes, (c) plane-most properties and capture, (d) preorder; 1.3(a), (b), (d), (e); 2.4(d); 3.6(e) idx; 3.8(a) horizonN at a first stage | |
| 4.18 | HyperfiniteLengthCategories 1.1, 2.5, 3.7, 3.8, 4.13 | yes | yes: Alphabet_n and letters; 4.13(b) std(n) ≤ idx and std(n) < horizonN | |
| 4.18 | HyperfiniteLengthCategoriesPartII 1.1, 1.2 | yes | yes: 1.1(a) the relation; 1.2(a) H > 0 and 1 ≺ H, which gives the route's H > 2 | |
| 4.18 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes: (b) fitting, (c) width, precision, ceiling | |
| 4.18 | GlobalAndLocalRegisters §1.1 | yes, at the head of the open pull request that adds it | yes: (a) larger levels, ℝ; (b) products, multisets, subtypes, injections, Set and maps one level up | signed since round 1 |
| 4.19 | HyperfiniteLengthCategories 1.1, 2.5, 3.6; HyperfiniteLengthCategoriesPartV 1.1 | yes | yes: plane stages and the least one; the parameter triple with ρ ≥ 2, γ ≥ 2ρ (its Conventions) | |
| 4.20 | HyperfiniteLengthCategories 1.1, 2.5; HyperfiniteLengthCategoriesPartV 1.1, 1.2 | yes | yes: 1.1(d) of each; 1.2(a) observers with a fullness, whose two support clauses are what the route of (b) produces | |
| 4.21 | HyperfiniteLengthCategories 2.5, 3.6; HyperfiniteLengthCategoriesPartV 1.1, 1.2 | yes | yes: 1.2(b) nearness, (c) the specification, (d) ready | |

Comparison citations opened, none used in a route: MultivariateMomentProblemsAndPositivstellensatze §5.1 (on main, the Richter–Tchakaloff theorem), ApproximateNashEquilibria §3.1 (on main, the sampling theorem), NonstandardExtensionsAndTransfer §4.7(a) (open head, countable saturation), HyperfiniteLengthCategories §4.13(e), HyperfiniteLengthCategoriesPartV §1.3(d) (the master oracle has fullness ready), ConvexAnalysisAndDuality §1.4 on main naming `exists_forall_dual_pos_iff`, which is in `TauCeti/Geometry/Convex/Cone/Alternative.lean` at the pin.

## Mechanical checks

```
depcheck: 152 roadmaps, 787 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 53ac7d2)
sections: 0 finding(s) against bf9de10230f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. The pull request changes only `packages/SimultaneousNearMinimizers/` (README.md, Suggested.lean, additions.json, metadata.toml and two reports). `additions.json` is empty and the README has no gap. No `set_option`, no `lemma` declaration, no pull-request number, process word or machine path in the README or the Lean file.

## Headline theorems and padding

Headlines of the README: the selection lemma (2.12(a)), the sparse obstruction (1.8(c)), local responses (3.14(a)), readiness (4.21). The first three are stated (`exists_selection`, `ChallengeGame.exists_sparse_obstruction`, `exists_responseTree`). Readiness is named in the module docstring as not statable, with the missing carriers (the bounded universe, observers, the specification); the pinned Tau Ceti has none of them. One-tactic probe: none of the three theorems follows from a library lemma (the pinned libraries have Helly and Carathéodory, not a game or a ledger), and each of the nineteen definitions has a real body and is used by a headline statement. No padding, no sorry'd data, no example.

## Ownership

Searched by object on main, at the open heads and among the board's packages: "feasible through", "challenge game", "selection lemma", and the Lean names of the file. The only neighbour is the first selection lemma of HellyTypeTheoremsAndPiercing §3.1, another theorem (N02). No library near-match for any of the 22 declarations; no fully qualified name is shared with a roadmap I can read.

## Filed text

Board issue 41572, 21 numbered sections and a preamble, compared section by section with the head. Nothing a filed statement says changed in the repair round (Checks, needs lines, file names in the contracts and one docstring sentence), and the rows of round 1 stand: §§1–8 are 1.1–1.8 (reworded where a word was renamed; the filed joint law is kept beside the explicit product law, and the filed elementary docket is 1.8(d)); §§9–14 are the coordinate forms 2.9(d), 2.10(b), 2.11(b), 2.12(b), 3.13(d), 3.14(b) beside the general forms; §15 is 3.15; §§16–18 are 4.16–4.18; §§19–21 are 4.19(c), 4.20(c), 4.21(b) beside the forms at an admissible clock; every status is T1 or "definitions and T1" as filed, and the headline has no hypothesis. The filed citation in §11 of the addition written in SimultaneousFeasibilityOfPrices §16 follows that text to the name it has at that roadmap's head, ConvexAnalysisAndDuality §1.5 (that roadmap's own §16 cites it under this name).

## Beyond the filed text

The general forms of §§9–14; admissible clocks and 4.19–4.21(a)–(b); the explicit product law; 1.8(d) and 2.12(c) as clauses; the Checks, witnesses and Examples; `Suggested.lean`. All recomputed above and true.

## Doubts about the filed text

- none. The filed status "every statement has a declaration in files with no sorry, axiom or native_decide" was checked this round in all 28 files.

## Verified sound

- Declarations read: 22 of 22, each against its README statement and its elaborated type. Targets read: 21 sections with every clause, route, Check (43) and Example (8), the Summary, Conventions, Scope and contracts; every one that carries a number or an instance recomputed.
- Locators verified: 16 into the manuscripts. OAI26BSD: §3.3.2 (p. 45, line 2197), Definition 3.25, Theorem 3.26, (3.9), Lemma 3.27 (p. 46, lines 2203–2248), the proof of Lemma 3.27 with Brouwer and AP = BP (p. 47, lines 2285–2286), the proof of Theorem 3.26 with the elementary diagram, Löwenheim–Skolem, the prescription of a cost outside [1, M] and the ultrapower (pp. 49–50, lines 2363–2418). OAI26TSF: §7.3.2, Definition 7.5, Theorem 7.6 (p. 130, lines 6433–6449), R_(j+1) = ⌊√R_j⌋ and Helly (p. 131, lines 6464–6476). BK22 §1 (lines 14–22).
- OAI26lib: all 27 files of `EllipticRank/Particle` and `RankCircuits/NSA/ShelfQueue.lean` opened at the cited commit. All 208 declaration names the README lists are declared in the files it lists them under; no file contains sorry, axiom or native_decide. Statements read and compared: Budget, Game, Can, finish, step, many_rounds, obstruct, pin, separate with orthant, picks with contest (R⁵ cells), Clock, OK, span, budget, split, Query, Answer, Break, Response, respond, tree, schedule, schedule_ok, scheduled, size, dial, size_bound, horizon, window, scrolls, queue, capacity, capacity_large, capacity_small, queue_short, the two-stage transfer, origin, Trail, trail, and the headline ready.
- Pinned declarations: the 21 Mathlib names of the contracts opened in the files named, and the Tau Ceti name of 2.11.
- Checks tested: 43; none false, none vacuous. Sibling citations checked: 13 rows above (33 needs-line citations) and 6 comparison citations.
- Filed text: 21 sections compared; departures: none

Source independence: 13 passages compared with 4 sources (Definition 3.25, Theorem 3.26, Lemma 3.27 and the openings of two proofs in OAI26BSD, Definition 7.5 and Theorem 7.6 with its proof in OAI26TSF, and BK22 §1, beside the Relation paragraphs of 1.8, 2.9, 2.10, 2.12, 3.13, 4.17 and 4.21; five Lean docstrings beside the collection's statements), none shared beyond technical terms of at most eight words; largest share OAI26lib, 21 of 49 locators; contents compared with OAI26lib's file list and imports: the 21 sections follow the import order of its 28 files, several files to a section, an order the needs lines force (1.1 → … → 1.8 → 2.12 → 3.13 → 3.14 → 4.19 → 4.20 → 4.21) and the filed text fixes; the four layers are the roadmap's own: independent.

Research link: 4.21 proves the readiness that the formal proofs of the OpenAI Math Release (2026) take as an input for zeros and ranks of elliptic L-functions over ℚ and finiteness of Tate–Shafarevich groups (README Summary; OAI26BSD Theorem 3.26, OAI26TSF Theorem 7.6); Layers 1–2 are Helly- and Carathéodory-type selection (Bárány–Kalai 2022, §1).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, `lean/OAI/NumberTheory/EllipticRank/Particle`, all files read at commit 25d68c0), which carries all four headlines; not refereed. Field: mathematics (convex geometry, nonstandard methods). No source author matches the pull request's author. Lowest rung: Mathlib's Helly and Carathéodory.

## Not verifiable

- HyperfiniteLengthCategories and its Parts II and V exist only as accepted designs on the board; their sections were read there and may be renumbered or reworded when they are packaged.
- How RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares use 4.21 (see the question above).
- Nothing was built: neither this file nor the collection's library was elaborated in this pass.
- The venue of BK22 (Bull. Amer. Math. Soc. 59, 2022) was read from the arXiv record, not from the publisher.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` restates definitions and statements of openai/math (`Particle/Game.lean` Budget, `Clock.lean`, `Response.lean`, `Round.lean` obstruct, `Picks.lean` picks, `Tree.lean` tree) with near-identical bodies, other names and wider generality; that repository is Apache-2.0 with the copyright line unfilled.
- Licence: the three OpenAI sources are machine-written, unrefereed texts read from the raw files of the repository openai/math and recorded as author-page copies (`packages/SimultaneousNearMinimizers/sources.toml`).
- Arrangement: the 21 sections follow the import order of the files of `lean/OAI/NumberTheory/EllipticRank/Particle`, as the filed text does; I judged the order forced by the dependencies and raised no finding.
- Merge order: the roadmap cannot reach the repository before its three board-only suppliers, GlobalAndLocalRegisters, and one of the two pull requests that add ConvexAnalysisAndDuality §1.5.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3b6a1cc847715d8738994aa142dbf325a8df4e40", "job": "RT-SimultaneousNearMinimizers~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
