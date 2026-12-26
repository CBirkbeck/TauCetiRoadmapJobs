<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45983#issuecomment-8084611813 -->
Red team round 1 pass a (claude) of 5d10d79

Verdict: needs_changes

**Source independence:** 14 passages compared with 4 sources (the definitions, the two theorems, the lemma and the three proofs of the manuscripts beside the Relation paragraphs; three Lean docstrings beside the collection's statements), none shared beyond forced terms; largest share OAI26lib, 21 of 44 locators; contents compared with OAI26lib's file list: the 21 sections correspond to its 28 files in import order (six sections join two or three files), an order the *Needs:* chain forces (1.1 → … → 1.8 → 2.12 → 3.13 → 3.14 → 4.19 → 4.20 → 4.21) and the filed text fixes; the four layers are the roadmap's own.

**Research link:** The selection lemma rests on Helly's and Carathéodory's theorems (Bárány and Kalai, 2022) and separation; readiness is one input of the formal proofs accompanying OpenAI's 2026 preprints on the Birch and Swinnerton-Dyer conjecture and on finiteness of Tate–Shafarevich groups. Rests on the README's Summary and on OAI26BSD §3.3.2 and OAI26TSF §7.3.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection's Lean library, which carries all four headlines (obstruct, picks, tree, ready, read in its files). Field: mathematics (convex geometry, nonstandard methods). No source author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second Check of 4.20 says that one-point ledgers would be a trail once the clause origin ⊆ stage(j) is dropped; they are not, because the response clause is still taken over origin

   A reader takes this Check as the reason the clause origin ⊆ stage(j) is in the definition of a trail (4.19), and an implementer who formalises it as a negative control cannot prove it. The Check (README line 577, "Fullness True needs the holding ledger") says that, without that clause, the internal ledgers pinning every reader at the point run_ρ(w₀) "would qualify". The remaining clauses of 4.19 still ask, for every internal reader query q below size, a stage that responds at tier r to q *over origin*, and that fails for the constant family stage(j) = {{run_ρ(w₀)}}.

   The computation, in standard terms (it transfers): let x₀ = run_p(w₀), L = {{x₀}}, Base = hold(p, W, N) with N ≥ 1, W ≥ 1, and a clock with M > 2 (in the application M = γ ≥ 2ρ ≥ 4). Let f_n (n ≥ 1) be the bounded reader with f_n(w₀) = p + n and f_n(w) = p − 2 for w ≠ w₀, and μ = {f_n : n ≥ 1}. As f_n is bounded, clamp fixes it, so x₀ has coordinates x_(f_n) = −n. *Not answered in L:* an answer a = f_k needs −k ≤ (1 + e)·(−n) for every n, which fails at n = k since e > 0. *Not broken over Base:* let t = {a} for a ticket a ∉ w₀; holds(t) is a cell of Base, nonempty (it contains run_p(t)), and every world w ⊇ t differs from w₀, so x_(f_n) = 2 on run_p of those worlds and hence on all of holds(t). A ledger B ⊇ Base feasible through 2 with B ⊢_1 ¬(1 < x_(f_n) < M) would give, by feasibility, a point of the desk in the deducing cell and in holds(t), where x_(f_n) = 2 ∈ (1, M). So L does not respond at any tier to the bundle (∅, {μ}), which is below every n ≥ 1, and the constant family is no trail with or without the clause.

   The point of the Check survives with the holding ledger removed from the whole definition. Smallest repair: replace "Without the clause origin ⊆ stage(j)" by "With the empty ledger in place of origin throughout the definition of a trail". Tested on the same instance: with Base = ∅ the ledger L itself is a break witness for μ (x₀ has x_(f_1) = −1 ∉ (1, M), and L is feasible through every n), and in general at a one-point ledger a nonempty menu either has a member with value outside (1, M) at x₀, and is broken in L, or has all values in (1, M), so its infimum is at least 1 > 0 and a member within the factor 1 + e of it answers. The rest of the Check (the residual observer f ↦ clamp(f)(w₀), and fullness False only) then stands as written.

**Summary.** One finding (P2): a Check of 4.20 asserts something false about the definition of a trail. Four small corrections and two format notes, none blocking. The 22 Lean declarations, the 21 sections, every Check and worked example, the arithmetic of the widths, rounds and schedule, and all locators into the two manuscripts were recomputed or opened and are otherwise sound. No departure from the filed text.

## C01 — The citations of the four HyperfiniteLengthCategories-family suppliers on the *Needs:* lines and in the Dependencies paragraphs carry no section sign

On the *Needs:* lines of 1.1, 1.6, 2.11, 4.16–4.21 and in the four Dependencies paragraphs, the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartV and GlobalAndLocalRegisters are written "HyperfiniteLengthCategories 1.1", with the sign only in the routes, Conventions and contracts. The section check therefore reads none of these supplier edges (31 on the *Needs:* lines). I tested both directions on a copy: an unsigned "HyperfiniteLengthCategoriesPartII 4.18" on the *Needs:* line of 1.1 is not read as this roadmap's own 4.18 (no cycle is reported), so no false edge arises today; with the sign added everywhere, the check reports 31 unresolved citations, because none of the four suppliers has a folder in the roadmap repository yet (they are accepted designs on the board, earlier in the merge order, and their sections 1.1, 1.3, 2.4, 2.5, 3.6, 3.7, 3.8, 4.13; 1.1, 1.2, 4.10; 1.1, 1.2; 1.1 exist there). So the unsigned form cannot be repaired before those roadmaps are in the repository; when they are, each citation should take the form `HyperfiniteLengthCategories §§1.1, 1.3, 2.4, 2.5, 3.6, 3.7 and 3.8`, since this roadmap has its own 1.1–1.3 and the unsigned ids are the ones a tool is likeliest to misread.

## C02 — ConvexAnalysisAndDuality §1.5 is defined only at open heads, and two open pull requests give that id to different sections

The route of 2.11, the Conventions, the Scope and the supplier contracts cite ConvexAnalysisAndDuality §1.5 "Alternatives for convex sets"; main's ConvexAnalysisAndDuality stops at §1.4. §1.5 with exactly the statement used (ι finite nonempty, K compact convex with no point having all coordinates ≤ 0, a probability vector positive on K) is added by the pull requests of SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII, both earlier in the merge order, so one of them must merge first. The pull request of ActivationOfProjectedProductsPartII adds a different §1.5 (Fourier–Motzkin elimination) to the same layer: the second to merge renumbers its addition and its citations, and if that is the section used here, the four signed citations of §1.5 in this README must follow it. The *Needs:* line of 2.11 and Layer 2's Dependencies cite the layer and the section's title instead; writing `ConvexAnalysisAndDuality §1.5` there today makes the section check report it as not in the README (tested), so that line can take the id only after the adder has merged.

## C03 — The Check of 1.4 shows that the route gives nothing at B = 1, not that the hypothesis B < 1 "cannot be weakened"

The Check (line 153) exhibits the chain R ≤ bill(y, w) ≤ R at B = 1, which is the failure of the argument of (c), and offers no game that can (1, H) while every docket of at most 2H rows is claimed by some table in range. For M = 1 the conclusion of (c) holds at B = 1 as well (the game can (1, 2) by the empty docket and thinning, and any single row is a docket where the constant table does not claim), so no counterexample is in sight from the text. Would the title read "The route needs B < 1", or the Check give a game separating the two?

## C04 — The module docstring of the Lean file names two coordinate forms as README targets; the README has six

The module docstring of `Suggested.lean` (lines 30–31) names 2.12(b) and 3.14(b) as the coordinate forms that stay README targets. That is right for the two stated theorems; a reader comparing with the README finds coordinate forms also at 2.9(d), 2.10(b), 2.11(b) and 3.13(d). Nothing is false; "of the two theorems above" after "The coordinate forms" would make the sentence say what it means.

## N01 — Two Mathlib names in the supplier contracts have no file

`Equiv.sum_comp` stands after the file of `Fintype.piFinset` and reads as if it were there; it is the additive form of `Equiv.prod_comp` in `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`. `Nat.ceil` (for 3.15) has no file.

## N02 — Two Checks are worded more loosely than the statements beside them

The Check of 3.13 "Tiers go down, not up" ends "and not at higher ones", where "not necessarily" is meant. The Check of 4.18 lists "ℝ at most 1" where the route says "ℝ has level 32"; both hold, levels being upper bounds (GlobalAndLocalRegisters §1.1(a)), but the two read as different claims.

## Adversarial pass

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| `IsBudget`, 1.2(a) | (1, 1, 3, 48); (1, 1, 3, 47); (½, 2, 1, 64); (1, 1, 100, 1600) | 48 ≤ 48; 48 > 47; 32 ≤ 32; 1600 ≤ 1600 | as stated | none |
| `ChallengeGame` | I = ∅; C = ∅ with I = Unit | I = ∅: one row, Σ over ∅ = 0 ≠ 1, no game; C = ∅: no row, all fields vacuous, a game exists | I nonempty forced; C nonempty must be a hypothesis, and is | none |
| `inc`, `riv`, `Claims`, witness of the Conventions | one task, row c₁ challenged by δ_(c₂), e = ½, M = 2 | w = (2, 1): riv = 1, inc = 2, 1.5 ≤ 2; w = (1, 2): riv = 2, inc = 1, 3 > 1 | direction as stated | none |
| 1.1(b) thinning, Checks | K = ∅; P = ½δ_0 + ½δ_2, f = id | one atom; mean 1 forces Q = P, 2 = #K + 1 atoms | sound | none |
| 1.1(c) resampling Check | x₁ = x₂ uniform on {0, 1}, diagonal coupling | left 1, right ½; product law ½ = ½ | sound | none |
| 1.2(c), 1.3(a) | mass of ξ_(t+1,i); mass of fl_(1,i) at D₀ = δ_a | 1 − E[q_t] + E_dense[hit] = 1; 1 − E_(dense₀)[hit] + hit(i, a) | sound | none |
| 1.3(d) bill | constant table z; W_t telescoping | Σ_t Σ_i E_ξ[q_t] = R, so bill = R·z; bill = ΣE[riv] − (W_R − W₀), W₀ ≤ nM | sound | none |
| 1.4(b), (c) | supports #K + 2 vs (#K + 1)·R at R = 2; B < 1 | 2#K + 2 ≥ #K + 2; R = bill(y, 1) ≤ R·B < R | sound | C03 on the Check |
| 1.5(a) incidence and Check | R = 48, b = 1152, b′ = 0, slots 0 and 2 | 1152·2 = 2304 = 48²; ≡ 0 mod R², ≢ 0 mod R³ = 110592; general: abs. value of product < R²·R | sound | none |
| 1.5(d) vw | index set K ⊔ (I × S) | R²·(#K + n·R²) + 1 | matches | none |
| 1.6(a) | E[off²] | (1/R⁴)·Σ_b cross(b, b) ≤ R²/R⁴ = 1/R²; Cauchy–Schwarz gives M/R | sound | none |
| 1.7(c) widths | d = Rnk, n ≤ R, R ≥ 2 | vw ≤ R⁷kH; rw ≤ R¹⁶kH + 1 ≤ R¹⁷kH; dw ≤ R¹³kH + R¹⁸kH ≤ R¹⁹kH; 1 + R²·rw ≤ R²⁰kH | sound | none |
| 1.7 Check 2 | one task, P = ½δ_0 + ½δ_2 | tests [a = 0], [a = 2] force D = P; bound 0 + 2 + 1 = 3 atoms | sound | none |
| 1.8(a) | (2 + e)nM ≤ eR/2 | (4 + 2e)nM ≤ 6nM ≤ 16nM ≤ eR; R(z + ½) + eR/2 = (1 + e)R(z/(1 + e) + ½) | sound | none |
| 1.8(c), `exists_sparse_obstruction` | T = 0; M = 1, e = 1; C = {c} | 2M < 1 false; T = 2, R^42; one row, inc = riv ≥ 1 so no claim | sound; `[Nonempty C]` needed and present | none |
| 1.8(d) and Checks | n = 3, R = 48, T = 1; n = 100, R = 1600 | 145³ = 3,048,625; 48^42 ≈ 4.1·10^70; 1600^42 ≈ 3.7·10^134; Σ_(m<nT)(nR)^m ≤ (nR + 1)^(nT) | sound | none |
| `Deduces`, `FeasibleThrough`, 2.9 Checks | n = 0; Ω = [0, 3] with three unit intervals; Ω = ∅ | feasible through 0 ⇔ Ω ≠ ∅; through 1, not 2; Ω = ∅ never feasible | sound | none |
| 2.10 and `Pins` | s = ∅; Ω = [0, 2], L = {[0, 1], [1, 2]} | pinned by no cell; only v = 1 keeps feasibility through 2 | sound; route needs no compatibility of topology and vector structure (images under continuous affine maps to ℝ^s) | none |
| 2.11 and Check | segment (2, −1)–(−1, 2); I = ∅ | 3a − 1 > 0 and 2 − 3a > 0 ⇔ ⅓ < a < ⅔; I = ∅ excluded by feasibility | sound; supplier statement has the hypotheses used | C02 |
| 2.12(a), `exists_selection` | I = ∅; C = ∅; cell count; Ω = ∅ | conclusion is feasibility through R ≤ R^(7+20T); no a exists, `[Nonempty C]` present; R + 4R² ≤ 5R² ≤ R⁵ at R ≥ 2 (5 ≤ 8); hypothesis false | sound | none |
| `comparisonCell` | f = 1, g = 3, e = ½ | 1 ≤ 4.5 holds, 3 ≤ 1.5 fails | cheaper candidate selected | none |
| 2.12(c) and Check 3 | #I = 1, R = 16, T = 2 and 1; #I = 100, R = 1600 | 16⁵·17² = 303,038,464; 16⁵·17 = 17,825,792; 16^47 ≈ 3.9·10^56; ≈ 7·10^1056 against 1600^47 ≈ 3.9·10^150 | sound | none |
| `Clock.Good`, `Clock.reach`, 3.13(a) | (1, 1, 2, 1, 16); k ≤ N | 16, 16^49, 16^2401; (k + 1)·S^(7+20T) ≤ S²·S^(7+20T) = reach(n + 1) | sound | none |
| `Answered`, `Broken`, `RespondsAt`, 3.13(c) | μ = ∅; M = 1; not-bad menu | ∃ a ∈ ∅ fails, so only nonempty menus are asked; every menu broken; cells {f ≤ 1}, {f ≥ M} give L′ ⊢_(2S) f ∈ [1, M] | sound | none |
| `exists_responseTree`, 3.14 | k = 0; q not below N; prefix [] <+: q :: l | F ≡ L, reach(r₀) ≥ r ≥ 3; Z_q = L; L ⊆ Z_q ⊆ F_q(l) | sound | none |
| 3.15(a) and Check | p = 2, n = 16 | ⌈64⌉ = 64; 16·256·e² ≈ 30265 ≤ 16⁶/4 = 4,194,304; 2e² ≈ 14.8 < 1.25^64 ≈ 1.6·10⁶; log(1 + 1/p²) ≥ 1/(p² + 1) ≥ 1/(2p²) | sound | none |
| 3.15(b) | k ≥ 1, t = l/u ≥ 1 | 29 + 160p³ ≤ 256p³ ≤ p¹¹ at p ≥ 2; 16·(22kt + 7k) ≤ 464kt ≤ 1000kt ≤ l | sound | none |
| 4.16(b), (c) | linearity, constants, positivity; W < N | values −p, p − cp, p − c on run_p(A); σ(cf) = c·σ(f); empty cell at #t = N > W | sound; matches "supported on" of HyperfiniteLengthCategoriesPartV §1.1(a) | none |
| 4.17 | plane stage 0; f = id | empty tape, queue(0) empty; n ≤ capacity ≤ idx | sound against HyperfiniteLengthCategories §§1.1(c), 1.3(b) | none |
| 4.18(b) levels | tickets, worlds, ℝ, readers, menus, reader queries | 32, 32, ≥ 1, 33, 34, 34 | sound against GlobalAndLocalRegisters §1.1(a)–(b) | N02 |
| 4.19–4.21 | reserve r = capacity, second trail of reserve 0; ρ = 10, values 9 and 5 | reach(capacity + capacity) for origin, reach(0 + capacity) for B; 1 ≤ 1.01·5, 5 > 1.01·1 | sound; agrees with the collection's `Trail.spec`, `witness` | none |
| 4.20 Check 2 | stage ≡ {{run_ρ(w₀)}}, menu {f_n} with f_n(w₀) = ρ + n, ρ − 2 elsewhere | not answered (−k > −(1 + e)k); not broken over origin (x_(f_n) = 2 on holds({a}), a ∉ w₀) | **false as written** | R01 |

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 | yes, in the accepted board design | yes: (a) measures, bind, images, densities, uniform laws, exchange; (e) the `Finsupp` reading | no folder in the roadmap repository yet (C01) |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.10 | yes, board design | yes: Cauchy–Schwarz in (a) | C01 |
| 2.11 | ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets) | not on main; §1.5 at the heads of SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII | yes: its second statement, with the hypotheses used | C02 |
| 2.11 | HyperfiniteLengthCategoriesPartII 4.10 | yes, board design | yes: (e) | C01 |
| 4.16 | HyperfiniteLengthCategoriesPartV 1.1 | yes, board design | yes: (a) worlds, readers, forms, support | C01 |
| 4.17 | HyperfiniteLengthCategories 1.1, 1.3, 2.4, 2.5, 3.6, 3.7, 3.8 | yes, board design | yes: capture and plane-most properties 1.1(c), stages 1.3(b), bound on z 1.3(d), upper bounds 1.3(e), representation 2.4(d), horizonN 3.8(a) | C01 |
| 4.18 | HyperfiniteLengthCategories 2.5, 3.7, 3.8, 4.13 | yes, board design | yes: 4.13(b) std(n) ≤ idx, std(n) < horizonN | C01 |
| 4.18 | HyperfiniteLengthCategoriesPartII 1.1, 1.2 | yes, board design | yes: ≼_g; 1.2(a) states H > 0 and 1 ≺ H, from which the route's "H > 2" follows | C01 |
| 4.18 | HyperfiniteLengthCategoriesPartV 1.1 | yes, board design | yes: (b) fitting, (c) width, precision, ceiling | C01 |
| 4.18 | GlobalAndLocalRegisters 1.1 | yes, board design | yes: (a)–(b) | C01 |
| 4.19 | HyperfiniteLengthCategories 1.1, 2.5, 3.6; HyperfiniteLengthCategoriesPartV 1.1 | yes, board design | yes | C01 |
| 4.20 | HyperfiniteLengthCategories 1.1, 2.5; HyperfiniteLengthCategoriesPartV 1.1, 1.2 | yes, board design | yes: 1.2(a) observers, 1.1(d) fitting singletons and ∅ | C01 |
| 4.21 | HyperfiniteLengthCategories 2.5, 3.6; HyperfiniteLengthCategoriesPartV 1.1, 1.2 | yes, board design | yes: 1.2(c) is the specification restated in 4.21(b), 1.2(d) ready | C01 |

Comparison-only citations, opened: MultivariateMomentProblemsAndPositivstellensatze §5.1 (Richter–Tchakaloff, on main), ApproximateNashEquilibria §3.1 (the sampling theorem, on main), NonstandardExtensionsAndTransfer §4.7(a) (countable saturation, at its open head), HyperfiniteLengthCategories §4.13(e) (board design), ConvexAnalysisAndDuality §1.4 naming `TauCeti.exists_forall_dual_pos_iff` (on main; the declaration is in `TauCeti/Geometry/Convex/Cone/Alternative.lean` at the pin), HyperfiniteLengthCategoriesPartV §1.3(d) (the master oracle, board design).

Dependency check, output: `depcheck: 144 roadmaps, 720 edges, 0 problem(s)`.

Section check, output: `sections: 0 finding(s) against c125b0d73bef (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

## Headline theorems and padding

Headlines of the README: the sparse obstruction (1.8(c)), the selection lemma (2.12(a)), trees of local responses (3.14(a)), readiness (4.21). The first three are stated (`ChallengeGame.exists_sparse_obstruction`, `exists_selection`, `exists_responseTree`); the fourth is named in the module docstring as not statable, with the missing carriers (the bounded universe, observers and the specification), which neither pin has. All 19 definitions are used by one of the three theorems and have real bodies; no declaration follows by one tactic, restates a definition or mirrors a Check. No `set_option`, no `lemma`, no sorry'd data, no example. `Deduces` and `FeasibleThrough` elaborate with `{E}` only; their bodies use no structure on E, and the three theorems carry every instance and hypothesis the README states (compared one by one with the elaborated types).

## Verified sound

- Declarations read: 22 of 22, each compared with its README statement and its elaborated type.
- Targets read: 21 sections (every clause, route, Check and Example), the Summary, Conventions, Scope and contracts.
- Checks tested: 43 Checks, the 4 witnesses of the Conventions and 8 Examples read, and every one that carries a number or an instance recomputed; one false (R01), one overstated (C03).
- Locators verified: 16 into OAI26BSD and OAI26TSF (§3.3.2 p. 45; Definition 3.25, Theorem 3.26, (3.9), Lemma 3.27 p. 46; proof of Lemma 3.27 pp. 47–49 with Brouwer on p. 47; proof of Theorem 3.26 pp. 49–50; §7.3.2, Definition 7.5, Theorem 7.6 p. 130; its proof pp. 130–131 with R_(j+1) = ⌊√R_j⌋ on p. 131), printed pages read from the running heads; BK22 §1; the declaration names of seven files of OAI26lib (Game, Round, Ledger, Picks, Response, Tree, Ready), none of which contains sorry, axiom or native_decide.
- Library names: 21 Mathlib and Tau Ceti names opened at the pins; all exist, in the files the contracts give where one is given (N01).
- Sibling citations checked: 13 rows above and 6 comparison citations.
- Ownership: "feasible through", "challenge game", the selection lemma of this roadmap and the Lean names of the file searched on main, at the open heads and in the board's packages; no other owner. `IsBudget` also occurs in NoPatchRuleByDiagonalizationPartIX, in another namespace and for another notion; no fully qualified name is shared.
- The pull request changes only the package's folder; `additions.json` is empty and the README has no gap.
- Filed text: 21 sections and the preamble compared; departures: none. The filed citation of the addition written in SimultaneousFeasibilityOfPrices §16 is carried as ConvexAnalysisAndDuality §1.5, the name that text has at that roadmap's head (same statement (2), not another roadmap); the filed `LinearMap.leftInverse` is carried as the declaration that exists, `LinearMap.exists_leftInverse_of_injective`.

Source independence: 14 passages compared with 4 sources (the definitions, the two theorems, the lemma and the three proofs of the manuscripts beside the Relation paragraphs; three Lean docstrings beside the collection's statements), none shared beyond forced terms; largest share OAI26lib, 21 of 44 locators; contents compared with OAI26lib's file list: the 21 sections correspond to its 28 files in import order (six sections join two or three files), an order the *Needs:* chain forces (1.1 → … → 1.8 → 2.12 → 3.13 → 3.14 → 4.19 → 4.20 → 4.21) and the filed text fixes; the four layers are the roadmap's own.

Research link: The selection lemma rests on Helly's and Carathéodory's theorems (Bárány and Kalai, 2022) and separation; readiness is one input of the formal proofs accompanying OpenAI's 2026 preprints on the Birch and Swinnerton-Dyer conjecture and on finiteness of Tate–Shafarevich groups. Rests on the README's Summary and on OAI26BSD §3.3.2 and OAI26TSF §7.3.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection's Lean library, which carries all four headlines (obstruct, picks, tree, ready, read in its files). Field: mathematics (convex geometry, nonstandard methods). No source author matches the pull request's author.

## Not verifiable

- The four suppliers of Layer 4 and of the finite-support measures exist only as accepted designs on the board: their sections were read there, and may be renumbered or reworded when they are packaged.
- The declaration names of the other 21 files of OAI26lib (Basic, Thin, Joint, Flow, Bill, Certificate, Design, Panel, Energy, Scatter, Widths, Pin, Separate, Clock, Schedule, Tickets, Params, Scroll, Trail, Observe, ShelfQueue) were not opened; the statement that no file contains sorry, axiom or native_decide was checked for seven files only, and nothing was built.
- No Lean was elaborated in this pass; the elaborated types of the 22 declarations were read as recorded at this head, not recomputed.
- The venue of BK22 (Bull. Amer. Math. Soc. 59, 2022) was not read from the publisher; the arXiv version was.

## Source issues

- none

## For the human reviewers

- Licence: the three theorems of `Suggested.lean` have the hypotheses and conclusions of `obstruct`, `picks` and `tree` in openai/math, `lean/OAI/NumberTheory/EllipticRank/Particle` (Round, Picks, Tree; Apache-2.0), generalised and with other names and binders.
- Licence: the headline sources are machine-written, unrefereed texts of the repository openai/math (OAI26BSD, OAI26TSF, OAI26lib), whose licence file leaves the copyright line unfilled.
- Arrangement: the 21 sections follow the files of that Lean folder in import order; the order is forced by the dependencies and by the filed text, so it is reported here and not as a finding.
- Merge order: the roadmap cannot reach the repository before its four board-only suppliers and before one of the two pull requests that add ConvexAnalysisAndDuality §1.5.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d10d7934d44e8e20501d9fa31f69a88224d1364", "job": "RT-SimultaneousNearMinimizers~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
