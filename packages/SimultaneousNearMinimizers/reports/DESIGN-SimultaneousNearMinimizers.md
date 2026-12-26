# DESIGN-SimultaneousNearMinimizers — report

## What the design covers

`packages/SimultaneousNearMinimizers/design/README.md` and `design/plan.json` (63 targets in 4 layers, no gaps) design the roadmap filed as one part, with section ids k.n where n is the filed § number (1.1–1.8, 2.9–2.12, 3.13–3.15, 4.16–4.21), so the consumers' citations §17, §17(d) and §21 stay valid (triage G1).

- **Layer 1** (1.1–1.8): finite-support laws (uniform laws, binds, thinning by Carathéodory, and the product law, now an explicit measure, triage G4); challenge games; the reference and presented flows and the bill; certificates; lines of slopes on (ℤ/R³ℤ)², panels; energy and exposure; presentation; rounds and the sparse obstruction §1.8(c). Clause §1.8(d), the elementary obstruction with n in the exponent, turns the filed Relation of §8 into a stated, proved clause.
- **Layer 2** (2.9–2.12): deduction with n cells, feasibility, pins (Helly), separation (ConvexAnalysisAndDuality §1.5), the selection lemma. Each section is stated for a compact convex desk in a real vector space with a topology and continuous affine queries (triage G3), and the filed coordinate statement is kept as a clause beside it ("Coordinate form").
- **Layer 3** (3.13–3.15): clocks and reaches, query bundles, answers, breaks and responses, trees of responses, the schedule. General and coordinate forms as in Layer 2.
- **Layer 4** (4.16–4.21): tickets as a desk, the shelf queue with the two-stage transfer, the size bound and the coding of reader queries, trails, the observer of a trail, and the headline. §§4.19–4.21 are stated at any parameter triple (ν, ρ, γ) of HyperfiniteLengthCategoriesPartV that has an *admissible clock* (triage G-B; HyperfiniteLengthCategoriesPartV's design adopted parameter triples). The filed statements are the collection's case, clauses 4.19(c), 4.20(c) and 4.21(b), where dial is admissible by §4.18(a).

The Summary names the end goal as filed ("Why it matters"): the three arithmetic results (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness). It names the roadmaps that carry readiness to them (InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervalsPartVIII, ExistenceOfInitialSquares). Those are the consumers that cite §21.

There is no `Suggested.lean` at this stage. For the package: triage G5 still applies. clamp, the bounds b_f, decode and residual are introduced in the README "for each choice" or by existence statements, so the package can state them as existence statements and not as `.choose` definitions. The product law is explicit.

## Adversarial pass

Values computed by hand unless marked *(script)*. The script `adv.py` and its negative control `adv2.py` are in the job's scratch directory and are not part of the package. Exact rational arithmetic was used where marked.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) uniform law, bind support | A = {1,2,3}, π a 3-cycle; μ = δ_0, ν_0 with 2 atoms | (f(1)+f(2)+f(3))/3 both sides; #supp bind = 2 ≤ 1·2 | holds | none |
| 1.1(b) thinning | K = ∅; P = ½δ_0 + ½δ_2, f = id | K = ∅: Q = δ_i, i ∈ supp P. One test: every Dirac law on {0, 2} has mean 0 or 2 ≠ 1, so Q = ½δ_0 + ½δ_2, 2 = #K + 1 atoms | holds, bound attained | Checks added |
| 1.1(c) product law, resampling | I = ∅; x_1 = ½δ_0+½δ_1, x_2 = ⅓δ_0+⅔δ_1; the diagonal coupling of two fair coins | I = ∅: δ at the empty row, mass 1. Weight of (1,1) = ⅓. Diagonal coupling, f = [a_1 = a_2]: left 1, right ½. Product: ½ = ½ | product satisfies it; the plausible wrong coupling fails | explicit definition; Check separates the two |
| 1.1(c) hypothesis "C nonempty" | I = ∅, C = ∅ | rows = {empty row}, ⊗x = δ; for I ≠ ∅ and C = ∅ no family x exists | unused by the explicit route | kept as filed (Doubts) |
| 1.2(a) budget | (1,1,3,48), (1,1,3,47), (½,2,1,64) | 16·3 = 48 ≤ 48; 48 > 47; 16·2 = 32 = ½·64 | as stated | Check |
| 1.2(b) claim direction | one task, rows c₁ challenged by δ_(c₂), e = ½ | w = (2,1): 1.5 ≤ 2 claims; w = (1,2): 3 > 1 no | direction pinned | Conventions witness |
| 1.2(b) M = 1 | any game | only table 1: inc = 1 < 1 + e = (1+e)·riv | never claims | Check |
| 1.2(c) Q identities | n = 1 | a[1 ↦ c] = c, so Q(y,1,c) = hit(1,c) for every y; second identity: E_y[hit] = E_(joint y)[hit] | holds | Check |
| 1.3(a) reference flow is a probability | general | mass = 1 − E_(ξ_t,i)[q_t] + E_(dense_t)[hit(i,·)] = 1 | holds | none |
| 1.3(a) presented flow mass | D_0 = δ_a | mass fl_(1,i) = 1 − E_(dense_0)[hit] + hit(i, a) ≠ 1 in general | drift real; §1.8(a) matches the constant test | Check |
| 1.3(b) support bound | t = 0 | #supp = 1 = 1 + 0·d·R | holds | none |
| 1.3(d) bill of a constant | under matched q | Σ_t Σ_i E[q_t]·z = Σ_t 1·z = R·z | holds | Check |
| 1.4(b) start | #K = 0, R = 2 | supports ≤ #K + 2 = 2 ≤ (#K+1)·R = 2 | holds at the boundary R = 2 | none |
| 1.4(c) finish | B = 1 | R ≤ bill ≤ R·1: no contradiction | B < 1 needed | Check |
| 1.5(a) incidence | R = 48, n = 3, slopes 1152 and 0, slots 0 and 2 *(script)* | (b−b′)·2 = 2304 = R² ≡ 0 mod R², ≢ 0 mod R³ = 110592 | modulus R³ needed, holds | Check |
| 1.5(e) start of induction | y ≡ ξ | err = 0, cross = 0, exhibit = dense_t | holds | Check |
| 1.6(a) energy | diagonal panel | E[off²] = avg_b cross(b,b)/R² ≤ 1/R² (avg over R² slopes of R² terms); E[off·w]² ≤ M²/R² | holds | none |
| 1.6(b) exposure | y ≡ ξ | reduces to bill(ξ, w) ≤ RB + nM by §1.2(c) | consistent | Check |
| 1.7(a) presentation | s finite vs infinite | #K + n·#s tests; infinite s gives no finite family | hypothesis needed | Check |
| 1.7(c) widths | R = 2..24, n ≤ R, k, H = 1..5, 7475 cases *(script)* | 0 violations; largest ratio max(lhs)/(kHR²⁰) = 0.048 at R = 2, n = 2, k = H = 1 | holds | none |
| 1.8(a) round arithmetic | 20000 random budgets with exact rationals, extreme c *(script)* | 0 violations of c + nM ≤ R(z/(1+e) + ½) | holds; e = 0.01 edge: (4.02)nM ≤ 0.01R follows from 16nM ≤ 0.01R | none |
| 1.8(b)–(c) | T = 0; e = M = 1 | 2M < 1 impossible for M ≥ 1; least T = 2, bound R^42 | T ≥ 1 forced | Check |
| 1.8(d) elementary obstruction (added) | 300 random games with n ∈ {1,2}, #C ∈ {2,3}, e ∈ {½,1}, M ∈ {1.5,2,3}, 200 tables each *(script)* | 0 of 60000 tables claim on the whole reach set; negative control: 2534 of 60000 claim on the single-row docket | holds; the search can find claims | clause added with proof |
| 1.8 bounds compared | n = 3, R = 48 and n = 100, R = 1600, e = M = 1 *(script)* | (c): 10^70.6 and 10^134.6; (d): 3.05·10^6 and 10^520.4 | (c) independent of n | Check |
| 2.9(a) feasibility | n = 0; Ω = [0,3], three unit intervals | through 0 iff Ω ≠ ∅; through 1 yes, 2 no ([0,1] ∩ [2,3] = ∅) | as stated | Checks |
| 2.9 general setting | E with an arbitrary topology, no compatibility | routes use: closed ∩ compact is compact; continuous images of compact sets are compact; affine images and preimages of convex sets are convex | no TVS axiom used | general form stated |
| 2.10 pins | s = ∅; n = 0; Ω = [0,2], L = {[0,1],[1,2]} | s = ∅: L′ = L. n = 0: any u ∈ π(Ω). The only v keeping feasibility through 2 is v = 1 | holds; Helly point forced | Checks |
| 2.11 separation | L ⊢_n false with I = ∅; segment (2,−1)–(−1,2) | hypothesis true, conclusion false without feasibility; π = (a, 1−a) positive iff 1/3 < a < 2/3 | feasibility needed; strictness matters | Checks |
| 2.12 selection lemma | I = ∅; one point with costs 1, 3, e = ½; common-point case | I = ∅: nothing to add. Point: f selected (1 ≤ 1.5, 1 ≤ 4.5), g fails (3 > 1.5). Cell count: R + 4R² ≤ 5R² ≤ R⁵ for R ≥ 2 (R = 2: 18 ≤ 20 ≤ 32) | holds; direction pinned | Checks |
| 2.12 generality | C infinite; key affine | game needs only C ≠ ∅; obstruction docket finite | no #C in exponent | general form |
| 3.13(a) reach | clock (1,1,2,1,16) *(script)* | exponents 1, 49, 2401; (k+1)S^(7+20T) ≤ S²·S^(7+20T) = S^(9+20T) | holds | Checks, witness |
| 3.13(b) persistence | tiers k ≤ n | reach monotone, so B feasible through reach(n) is feasible through reach(k) | down only | Check |
| 3.13(c) respond, general | candidates = all queries | nonempty (constant 0); key(μ, f) ∈ μ for every f | X nonempty not needed in general form | general form; coordinate form keeps "X nonempty" |
| 3.14 trees | k = 0 | F ≡ L, feasible through reach(r₀) ≥ r ≥ 3 | holds | Check |
| 3.15(a) schedule | p ∈ [2, 10] step 0.02, n = max(16, ⌈eᵖ⌉), 400 cases *(script)*; p = 2, n = 16 | 0 violations; least margin T·log(1+e) − log(2M) = 11.59 at p = 2; 16·256·e² = 30265.6 ≤ 4194304; 2e² = 14.78 < 1.25^64 = 1.59·10⁶ | holds | Check |
| 3.15(b) scheduled | symbolic chain | u + 1 ≤ log l and log l + 1 ≤ l (log x ≤ x − 1); 29 ≤ 96p³ and 256 ≤ p⁸ for p ≥ 2; 16(22kt + 7k) = 352kt + 112k ≤ 464kt ≤ 1000kt ≤ l (t ≥ 1) | every step verified | none |
| 4.16(a) desk | Tychonoff in ℝ^X | product of intervals [p − b_f, p + b_f] compact (Mathlib Pi CompactIccSpace instance) | holds | none |
| 4.16(b) form of a point | x = run_p(w) | σ(f) = clamp(f)(w); on run_p(A): x_(f+g) − x_f − x_g = −p; x_(cf) − c·x_f = p − cp; x_c = p − c | linear, normalised, positive on A | Check (clamped evaluation) |
| 4.16(c) holding ledger | W < N; n·N ≤ W | holds(t) with #t > W is the closed convex hull of ∅, empty; union z of ≤ n tickets sets has #z ≤ nN ≤ W | hypothesis needed | Check |
| 4.17(a)–(c) shelf queue | plane stage 0 | queue(0) = empty list; capacity > std(n) for all n and ≤ idx | holds | Checks |
| 4.17(d) two-stage transfer | stages i, j | reindex both to a common upper bound (HyperfiniteLengthCategories §1.3(e)), §2.4(d), §2.5 | holds; uses only directedness | general form belongs to HyperfiniteLengthCategories §2.5 (Scope) |
| 4.18(a) size | fitting s, #s ≤ H^k | H^k ≤ horizonN^capacity as k ≤ capacity and horizonN ≥ 2 | holds | none |
| 4.18(b) levels | GlobalAndLocalRegisters §1.1(a)–(b) | tickets 32, worlds 32, ℝ ≤ 1, readers 33, finite sets of readers 33, menus 34, bundles 34 | holds | Check |
| 4.19 admissible clock | dial at (width, precision, ceiling); (ν, precision, ceiling) with ν ≥ width | e = precision⁻², M = exp(precision) = ceiling, N = size²; window bound ≤ width ≤ ν | dial admissible in both | Example |
| 4.20(b) fullness True | ledgers pinning at run_ρ(w₀) without origin | residual observer f ↦ clamp(f)(w₀), fullness False only (HyperfiniteLengthCategoriesPartV §1.2 Check) | origin clause needed | Check |
| 4.21 headline | s = ∅; ρ = 10, evaluations 9 and 5 | s = ∅: any internal p (readers nonempty). Wins(9,5): 1 ≤ 5.05 holds; Wins(5,9): 5 ≤ 1.01 fails | direction pinned; hypothesis must hold at every near observer | Checks |
| Conventions: Wins/window | ρ = 10, γ = 100 | window (−90, 9); Wins(9,5) true, Wins(5,9) false | as HyperfiniteLengthCategoriesPartV | witness |
| Context (item 2) | — | no Lean signatures at the design stage | n/a | for the package |

Duplication by object (item 9). Neither pin has a finite product of finite-support probability laws: Mathlib has `PMF` with no `pi` constructor, and HyperfiniteLengthCategoriesPartII §4.10(a) has only the binary product. Neither has thinning of finite-support laws: Mathlib's Carathéodory theorem is for convex hulls, and is used. Neither has a selection lemma, a challenge game, feasibility through n, a shelf queue or trails: `roadmaps grep` for "feasible through", "challenge game", "shelf queue", "selection oracle" and "local answers" finds nothing on main or at any open head. Gordan's alternative for finite families is Tau Ceti's `TauCeti.exists_forall_dual_pos_iff` (`Geometry/Convex/Cone/Alternative.lean`, namespace `TauCeti`), and is compared only. Helly is Mathlib `Convex.helly_theorem_compact'` (`Analysis/Convex/Radon.lean`, namespace `Convex`, needs `T2Space` and finite dimension). Every Mathlib name in the README was read at the pin: Mathlib `9a422c5`, Tau Ceti `f98bd9c`. `Equiv.sum_comp` is the additive form of `Equiv.prod_comp` (`Algebra/BigOperators/Group/Finset/Defs.lean`, `@[to_additive]`).

## Notions moved down from later roadmaps

None.

## Proposed Part IIs and additions

- No Part II.
- **Two-stage transfer in any directed stage system.** HyperfiniteLengthCategories §2.5 owns the transfer calculus, and the general form belongs there. That roadmap is an accepted board design, not on main and not in a pull request, so no supplier addition can be planned. §4.17(d) is stated in the collection's universe, as filed, and the Scope paragraph says where the general form belongs.
- **Product of a finite family of finite-support probabilities.** It would fit HyperfiniteLengthCategoriesPartII §4.10(a), next to the binary product. The filed §1(c) makes it this roadmap's (with resampling), so it stays in §1.1(c).

## Gaps

None. ConvexAnalysisAndDuality §1.5 (the strict separation) is planned by SimultaneousFeasibilityOfPrices and carried in its content pull request. It is cited, not planned again (triage G2), so there is no gap entry, which would create a second unit of the same statement.

## Citations only an open revision defines

- **ConvexAnalysisAndDuality §1.5**, *Alternatives for convex sets*, second statement. It is added by the open pull requests of SimultaneousFeasibilityOfPrices (#8975, head a3ca37f) and SimultaneousFeasibilityOfPricesPartII (#8496), which carry the same section with the same two statements. Both are earlier in the merge order than this roadmap.
- On the *Needs:* line of 2.11 and in Layer 2's Dependencies it is written "ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets)". The exact id is used in routes, Conventions, Scope and the supplier contracts.
- Evidence: a scratch copy with `ConvexAnalysisAndDuality §1.5` on that Needs line gives `UNRESOLVED: … ConvexAnalysisAndDuality §1.5: not in the README` (1 finding), because the section check reads main. The title form gives 0 findings.

## Suppliers that are accepted board designs only

HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartV and GlobalAndLocalRegisters have accepted designs on the board, are in the merge order (lines 526–622) and have no content pull request (`roadmaps list`).

- *Needs:* lines and Dependencies paragraphs cite them unsigned ("HyperfiniteLengthCategories 1.1"). That is the board's working form, so that the section check does not report an unknown roadmap. Routes and contracts keep the sign.
- `roadmaps resolve` lists exactly these four as found nowhere: lines 22, 24 and 28, "no roadmap … on main or in an open pull request". These are expected.
- Ids were read from each accepted design:
  - HyperfiniteLengthCategories: filed §n = k.n, so §1 = 1.1, §3 = 1.3, §4–§8 = 2.4, 2.5, 3.6, 3.7, 3.8 and §13(b) = §4.13(b).
  - HyperfiniteLengthCategoriesPartII: filed §1, §2 and §10 = its 1.1, 1.2 and 4.10. Its 1.1(a) recalls ValuationsOfOrderedFields §2.3.
  - HyperfiniteLengthCategoriesPartV: filed §1 and §2 = 1.1 and 1.2.
  - GlobalAndLocalRegisters: filed §1 = 1.1.
- HyperfiniteLengthCategoriesPartV's design lists this roadmap as a consumer of 1.1 and 1.2, and HyperfiniteLengthCategories' design lists it as a consumer of §§1.1, 1.3–3.8 and 4.13(b). Both agree with the citations here.

## Ownership against open work

Checked by object in the roadmaps on main, the board's packages (the index lists no package under review) and the open roadmap pull requests at their heads, with `roadmaps grep`. No other owner of challenge games, feasibility through n, pins, the selection lemma, responses, the schedule, the shelf queue, trails or readiness was found.

The near hits are other subjects:
- "near-minimizers" in VariationalMethods: minimizing sequences of energies;
- "simultaneous selection" in ArithmeticTensorProductFormulaPartIII 11.3: one separation in another source;
- the "first selection lemma" of HellyTypeTheoremsAndPiercing (#3400): Bárány's lemma.

The consumers citing this roadmap were confirmed in their filed texts on the board: InterpolationAtRetainedPlaces Parts I–V, RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares cite §21, and VerticalFluxReductionPartII cites §17 and §17(d). The triage missed ExistenceOfInitialSquares. No `scratch/overlaps.md` was provided.

## Sources

- **Read.**
  - OAI26BSD (M1): pp. 45–50; the locators were checked in the extraction, with §3.3.2 at OAI26BSD line 2197 and Theorem 3.26 at line 2218. Brouwer is on p. 47 (line 2285); the prescription of a cost outside [1, M] is on pp. 49–50 (lines 2390, 2413).
  - OAI26TSF (M2): pp. 130–131. Definition 7.5 is at line 6434, Theorem 7.6 at line 6446, and R_(j+1) = ⌊√R_j⌋ on p. 131 at line 6466.
  - OAI26lib: all 27 files of `EllipticRank/Particle` and `RankCircuits/NSA/ShelfQueue.lean`, at 25d68c0, fetched through the sources service into a scratch manifest. The package manifest keeps one key. No file contains sorry, axiom, admit or native_decide (grep). Every declaration named in the README exists in its file.
  - BK22 (Bárány–Kalai, arXiv:2108.08804v2): §1 states Helly's theorem and Carathéodory's theorem (BK22 lines 18–22). It was added under the rule on classical citations: the manuscripts name Helly's theorem without a citation (OAI26BSD line 2384).
- **Could not read:** none. No `needs-references.toml` was written.
- **Classical facts cited to the library only:**
  - Tychonoff's theorem for boxes: Mathlib's `CompactIccSpace` instance on Pi types, `isCompact_Icc`;
  - the Cauchy–Schwarz inequality for finite sums: HyperfiniteLengthCategoriesPartII §4.10(a);
  - x + 1 ≤ exp x, 1 − 1/x ≤ log x and log x ≤ x − 1: Mathlib;
  - existence of linear left inverses over a field: Mathlib.

  These are standard library facts, and no further text was fetched.
- **Statements new with the collection** (not in BK22 or the classical literature): the challenge game and its sparse obstruction (Layer 1), the selection lemma with feasibility through R^(7+20T) (2.12), the responses, trees and schedule (Layer 3), and the shelf queue, trails and the readiness proof (Layer 4). The manuscripts state a different form of simultaneous selection (Relation paragraphs).

## Dependency check

```
candidate: SimultaneousNearMinimizers is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 140 roadmaps, 694 edges, 0 problem(s)
```

## Section check

```
sections: 0 finding(s) against b6a30aec110e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`plan.json` passes the design lane's `validate_plan` with no problems. `sources check` reports 0 problems.

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| Preamble: scope, statuses, owned elsewhere, notation | Summary, Conventions (statuses, notation, renamed words), Scope and ownership | reworded. Every filed status (T1; "definitions and T1" for §§2, 3, 4, 5, 9, 13, 16, 17, 19) is carried on the section's *Status:* line. "Proved in the collection's Lean development" is in the Conventions and in each section. |
| Preamble item 1 (countable saturation vs observer) | Relation of 4.17 and 4.21 | reworded |
| Preamble item 2 (parameters of Theorem 3.26) | Relation of 4.18 | reworded |
| Preamble item 3 (optimisation; break vs prescription) | Relation of 3.13 and 4.21 | reworded |
| Preamble item 4 (Lemma 3.27 constants) | Relation of 2.12 | reworded |
| Preamble item 5 (Brouwer, random measures vs flow) | Relation of 1.1, 1.5, 1.8, 2.12 | reworded |
| Preamble item 6 (Definitions 3.25 / 7.5) | Relation of 2.9 and 4.16 | reworded |
| Preamble item 7 (R_(j+1) = ⌊√R_j⌋ vs pins) | Relation of 2.10 | reworded |
| §1 | 1.1 | reworded. (c) keeps the filed existence statement ("for every family x there is a probability joint(x)…") and realises it by the explicit product law. |
| §2 | 1.2 | reworded ("boxed" → in range, "tape" → lot sequence) |
| §3 | 1.3 | reworded (the reference flow is written ξ) |
| §4 | 1.4 | same |
| §5 | 1.5 | same |
| §6 | 1.6 | same |
| §7 | 1.7 | same |
| §8 | 1.8 | (a)–(c) same. The filed Relation's elementary docket is stated as clause (d). |
| §9 | 2.9 | moved: the filed coordinate statements are 2.9(d), the reading of the general (a)–(c) in ℝ^X |
| §10 | 2.10 | (b) is the filed statement; (a) is the general form |
| §11 | 2.11 | (b) is the filed statement. The filed citation "SimultaneousFeasibilityOfPrices §16, Needs (statement (2))" follows the text to its present name: ConvexAnalysisAndDuality §1.5, second statement (see below). |
| §12 | 2.12 | (b) is the filed statement; (a) is the general form |
| §13 | 3.13 | (a) same. (b)–(c) general, (d) the filed coordinate form with "X nonempty". Renames: span → reach, level → tier, query → query bundle. |
| §14 | 3.14 | (b) is the filed statement; (a) is the general form |
| §15 | 3.15 | same (span → reach) |
| §16 | 4.16 | reworded: base → holding ledger hold(p, W, N); clamp and the bounds are fixed choices, and the statements hold for each |
| §17 | 4.17 | same (index points for HyperfiniteLengthCategories' worlds) |
| §18 | 4.18 | reworded (request → reader query; window → size bound) |
| §19 | 4.19 | (c) is the filed statement at the collection's triple with dial. (a)–(b) hold at any admissible clock; cost(n) → reachˢ(n). |
| §20 | 4.20 | (c) is the filed statement; (a)–(b) at an admissible clock |
| §21 | 4.21 | (b) is the filed headline, word for word in content, with no hypothesis; (a) is the form at an admissible clock |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References, `sources.toml` | the manuscripts by printed number and page (not `build/main.tex` lines); the library by file and declaration |

On §11, the filed citation pointed to statement (2) of the addition that SimultaneousFeasibilityOfPrices wrote for ConvexAnalysisAndDuality. That addition now has the name ConvexAnalysisAndDuality §1.5, *Alternatives for convex sets*. Its second statement is the filed statement (2): a compact convex K ⊆ ℝ^ι with no point all of whose coordinates are ≤ 0 has a probability vector strictly positive on K. The citation was not re-pointed to another roadmap.

## Beyond the filed text

- General forms of §§9–14 for a compact convex set in a real vector space with a topology and continuous affine queries (the general clauses of 2.9–2.12, 3.13 and 3.14; the filed statements stay as the coordinate forms), following triage G3 and the generality of M1 Definition 3.25 and M2 Definition 7.5.
- Admissible clocks and the forms of §§19–21 at any parameter triple with one (triage G-B; HyperfiniteLengthCategoriesPartV's design adopted parameter triples).
- The explicit product law, with API and Checks, in §1.1(c) (triage G4).
- Clause §1.8(d), the elementary obstruction, stated and proved. It was a filed Relation.
- Checks on every key definition, the convention witnesses, and the Examples.
- BK22 as the classical reference for Helly's and Carathéodory's theorems.
- The consumer ExistenceOfInitialSquares.

## Doubts about the filed text

- §1(c) "C nonempty" is not needed for the explicit product law (rows of an empty I form one point, and for I ≠ ∅ an empty C has no probability). It is kept as filed.
- §§13(c) and 14 "X nonempty" is not needed in the general form, where the candidates are all queries. It is kept in the coordinate forms as filed.
- The filed status "every statement … has a declaration with a closed term … in files containing no sorry, axiom or native_decide" was checked by reading. The declarations exist and grep finds none of the four words. Nothing was built. The status stays.
- Plain slips, none corrected in the roadmap text:
  - the triage placed M1's prescription of a cost outside [1, M] on p. 50; it starts on p. 49 (OAI26BSD line 2390, p. 49) and ends on p. 50 (line 2413). The README cites pp. 49–50.
  - The filed Mathlib list was read in another copy of Mathlib; every name exists at the pin. The README uses `LinearMap.exists_leftInverse_of_injective` for the existence of clamp, in place of the filed `LinearMap.leftInverse`, which is that lemma's chosen witness.

## Untrusted text

Nothing in the issue text, the supplier READMEs, the library files or the papers asked for any action. Nothing to report.
