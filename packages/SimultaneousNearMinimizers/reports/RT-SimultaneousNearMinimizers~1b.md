<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45983#issuecomment-8084660779 -->
Red team round 1 pass b (claude) of 5d10d79

Verdict: needs_changes

**Source independence:** 19 passages compared with 4 sources, none shared; largest share OAI26lib, 21 of 41 section-level locators; contents compared with OAI26lib (its file list as the README's References give it, imports read in 9 files): the 21 sections follow the import order of the 28 files, several files to a section, an order the needs lines force (1.1 → 1.2 → … → 1.8 → 2.12 → 3.13 → 3.14 → 4.19 → 4.20 → 4.21) and the filed text fixes; the four layers are the roadmap's own: independent.

**Research link:** 4.21 proves the readiness that the formal proofs of the OpenAI Math Release (2026) take as an input for zeros and ranks of elliptic L-functions over ℚ and finiteness of Tate–Shafarevich groups (README Summary; OAI26BSD Theorem 3.26, OAI26TSF Theorem 7.6); Layers 1–2 are Helly- and Carathéodory-type selection (Bárány–Kalai 2022, §1).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, `lean/OAI/NumberTheory/EllipticRank/Particle`, read at commit 25d68c0), which carries all four headlines; not refereed. Field: mathematics (convex geometry, nonstandard methods). No source author matches the pull request's author. Lowest rung: Mathlib's Helly and Carathéodory.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second Check of 4.20 says that one-point ledgers "would qualify" as a trail once the clause origin ⊆ stage(j) is dropped; they do not, because the responses of a trail are still taken over origin.

   A reader takes this Check as the reason the holding ledger is in the definition of a trail, and an implementer who tries to realise it as a negative control finds that the control cannot be built: the object it describes fails another clause of the definition, so it shows nothing about the clause it is meant to test.

   The computation, with the definitions of 4.16, 3.13(b) and 4.19 (README line 577 for the Check, line 533 for the trail). Let w₀ be an internal world, a an internal ticket not in w₀, and f the bounded reader equal to ρ + 5 at w₀ and to 0 at every other world, so clamp(f) = f. Let every stage be the ledger whose one cell is the point run_ρ(w₀); it is monotone and feasible through 3, and x_f = ρ − f(w₀) = −5 at its point. Take the reader query q = (∅, {μ}) with μ = {f}, below size.

   - μ is not answered in the stage: the only candidate is f, and x_f ≤ (1 + e)·x_f reads −5 ≤ −5·(1 + e), false for e = ρ^(−2) > 0; a deduction with at most one cell must hold at the point of the stage, which lies in the desk and in that cell.
   - μ is not broken in any B ⊇ origin feasible through reachˢ(r): a break needs a cell c of B (or no cell) on which x_f ∉ (1, γ). The cell holds({a}) belongs to origin (one ticket, at most size), and every world containing a differs from w₀, so x_f = ρ − 0 = ρ on run_ρ of all of them and hence on their closed convex hull. Since ρ ≥ 2 and γ ≥ 2ρ, ρ ∈ (1, γ). Feasibility of B through 2 ≤ reachˢ(r) gives a point of the desk in c ∩ holds({a}), where x_f = ρ lies in the window; with no cell, the point run_ρ of any world other than w₀ does the same. So no such c exists.

   Hence the stage does not respond to q at any tier over origin, and the one-point ledgers are not a trail-without-that-clause.

   The smallest repair is to remove the holding ledger from both places it enters: "With the empty ledger in place of origin, both in the clause origin ⊆ stage(j) and as the ledger over which responses are taken, internal ledgers pinning every reader at the point run_ρ(w₀) …" (the rest of the Check unchanged). Tested on the same instance: with Base = ∅ the stage itself is an admissible B (it contains ∅, is feasible through every n, and pins every s at the values of its point), and it deduces ¬(1 < x_f < γ) from x_f = −5, so μ is broken; a menu all of whose members have values in (1, γ) at the point has infimum ≥ 1 > 0 and so a member within the factor 1 + e of it, and is answered; every other nonempty menu has a member outside (1, γ) and is broken in the stage. So the one-point ledgers then do form a trail, their residual observer is f ↦ clamp(f)(w₀), and the comparison with the Check of HyperfiniteLengthCategoriesPartV §1.2 (which uses a bounded reader) goes through as written.

**Summary.** One finding (R01, P2: a Check of 4.20 asserts something false), three small corrections and one format note. Every stated result I recomputed holds; the three Lean headlines agree with the README and with the collection's declarations I opened; no departure from the filed text.

## C01 — The *Needs:* line of 2.11 and the Dependencies paragraph of Layer 2 cite "ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets)", while the Conventions, the route of 2.11, Scope and the supplier contracts cite §1.5.

A reader who follows the needs line to ConvexAnalysisAndDuality as it is on main finds no such section in its Layer 1 (its last unit there is 1.4, *Linear alternatives*), and cannot tell from the line that one section, not the layer, is used. The section exists, as §1.5 *Alternatives for convex sets*, at the heads of the open pull requests that add SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII (`TauCetiRoadmap/ConvexAnalysisAndDuality/README.md`, heading `### 1.5 Alternatives for convex sets`, second bullet `exists_simplex_dotProduct_pos`), with exactly the hypotheses 2.11 uses. Writing the needs line and the Dependencies sentence as `ConvexAnalysisAndDuality §1.5`, like the four other places (README lines 21, 323, 626 and 655), would make the text cite one thing in one way.

## C02 — Two open pull requests add different sections under the id §1.5 of ConvexAnalysisAndDuality, so the id this roadmap cites four times is not settled.

At the heads that add SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII, §1.5 is *Alternatives for convex sets*; at the head that adds ActivationOfProjectedProductsPartII, §1.5 is *Fourier–Motzkin elimination* and §1.6 *Cuts of a convex body by hyperplanes*, and that head has no section on alternatives for convex sets. The second of these to merge renumbers its addition and its citations; if the alternatives section is the one renumbered, the four citations of §1.5 here (README lines 21, 323, 626, 655) must follow it. Nothing to change in this package today beyond C01.

## C03 — In the second Check of 1.8 the count (160001)^(100) is labelled "with the same e, M, T", but it is the value of (d) at T = 1, not at the T = 2 just used for (c).

With n = 100 and R = 1600, (n·R + 1)^(n·T) is 160001^100 at T = 1 and 160001^200 at T = 2 (README line 252). The comparison stays true either way (both exceed 1600^42 ≈ 3.7·10^134), but a reader recomputing "(d) at the same T" gets another number. Say "(d), again at T = 1, gives (160001)^(100)".

## N01 — Some *Needs:* lines omit a section whose notions the statement uses directly, though each is reached through a listed one.

1.4 uses cost tables in range and claims (1.2) and lists 1.1 and 1.3; 1.6(b) uses the bill (1.3) and lists 1.2 and 1.5; 1.7(b) uses riv, inc, dense_t and "can" (1.2–1.4) and lists 1.1, 1.5 and 1.6; 1.8 uses the budget (1.2); 4.18(b) uses letters and Alphabet_n (HyperfiniteLengthCategories 1.1) and reaches them through 4.17. No order changes.

## Questions for the author

- The Downstream consumers paragraph says that Parts I–V of InterpolationAtRetainedPlaces, RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares cite §21. Their filed texts on the board do name this roadmap (§21, and §17 for VerticalFluxReductionPartII); none has a README yet, so the sentences about how each uses 4.21 could not be checked.

## Adversarial pass: the record

Lean declarations (`packages/SimultaneousNearMinimizers/Suggested.lean`, 22 declarations; context: `ChallengeGame` section has `{I C : Type*} [Fintype I]`; section `Desk` has `{E : Type*} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]`). The elaborated types were read from the worker's list of elaborated signatures, not re-elaborated here (this pass runs no Lean).

| Declaration | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| `IsBudget` | (½, 2, 1, 64); (1, 1, 3, 48); (1, 1, 3, 47) | 16·1·2 = 32 ≤ ½·64 = 32; 48 ≤ 48; 48 > 47 | = README 1.2(a) = collection's Budget (Game.lean) | none |
| `ChallengeGame` | I = ∅; C = ∅ with I = Unit | Σ over ∅ = 0 ≠ 1: no game; no rows, all fields vacuous: a game exists | I nonempty forced, C nonempty not | none (theorem carries `[Nonempty C]`) |
| `ChallengeGame.inc`, `.riv`, `.Claims` | one task, row c₁ challenged by δ_(c₂), e = ½; w = (2, 1) and (1, 2) | riv 1, inc 2: 1.5 ≤ 2 claims; riv 2, inc 1: 3 > 1 no claim | direction as Conventions witness | none |
| `ChallengeGame.InRange` | M = 1 | only w ≡ 1; inc = riv = 1; 1 + e > 1 | never claims | none |
| `ChallengeGame.exists_sparse_obstruction` | C = ∅; T = 0; M = 1; statement against the collection's obstruct | C = ∅: d = ∅, any w claims vacuously, false without `[Nonempty C]`; T = 0: 2M < 1 impossible; M = 1: any one row, 1 ≤ R^(2+20T); obstruct has the same bound R^(2+20T) and conclusion | true as typed | none |
| `IsLedger`, `Deduces`, `FeasibleThrough` | n = 0; Ω = ∅; Ω = [0, 3] with three unit intervals | feasible through 0 ⇔ Ω ≠ ∅; Ω = ∅ never feasible; [0,1] ∩ [2,3] = ∅: through 1, not 2 | = README 2.9(a); the two flagged "dropped binders" are instances the bodies do not use | none |
| `comparisonCell` | f = 1, g = 3, e = ½ | 1 ≤ 4.5 in; 3 ≤ 1.5 out; closed and convex for continuous affine f, g with no vector-topology axiom | cell of 2.12 | none |
| `exists_selection` | I = ∅; C = ∅; T = 0; non-Hausdorff E | I = ∅: range empty, L feasible through R ≤ R^(7+20T); C = ∅, I ≠ ∅: no a, so `[Nonempty C]` needed and present; route recounted: R + R·4R = R + 4R² ≤ 5R² ≤ R⁵ (R ≥ 2), #d·R⁵ ≤ R^(2+20T)·R⁵ = R^(7+20T); images in ℝ^s compact convex without separation axioms on E | true as typed, at README generality | none |
| `Clock`, `Clock.Good`, `Clock.reach` | (1, 1, 2, 1, 16) | budget 16 ≤ 16, 16 ≥ 3, 2 < 4; reach 16, 16^49, 16^2401; (k+1)·S^(7+20T) ≤ S²·S^(7+20T) = S^(9+20T) | = README 3.13(a) = collection's Clock, OK, span | none |
| `QueryBundle`, `.Below`, `Pins`, `Answered`, `Broken`, `RespondsAt` | empty menu; s = ∅; M = 1; B must be a ledger | no answer for ∅ (excluded by `μ.Nonempty`); every ledger pins ∅; with M = 1 every nonempty menu is broken; `IsLedger B` holds for the B of the route (L′ ∪ {f ≤ 1}) | = README 2.10, 3.13(b) | none |
| `exists_responseTree` | k = 0; step k → k + 1 with list q :: l; empty list at k + 1; candidates in the general setting | F ≡ L, reach(r₀) ≥ r ≥ 3; F(q :: l) = F_q(l), L ⊆ Z_q ⊆ F_q(l), tier r₀ + k persists to r₀; [] ↦ L; candidates = all queries, nonempty (constants) | true as typed; `IsLedger (F l)` is extra and true | none |

README targets (21 sections; every clause, Check and Example read).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(b) thinning | K = ∅; P = ½δ₀ + ½δ₂, f = id | one atom; mean 1 forces Q = P, 2 = #K + 1 atoms | holds | none |
| 1.1(c) product law, resampling | x₁ = ½δ₀+½δ₁, x₂ = ⅓δ₀+⅔δ₁; diagonal coupling, f = [a₁ = a₂]; I = ∅ | weight of (1,1) = ⅓; coupling: 1 against ½, product: ½ = ½; I = ∅: one row of weight 1 | holds; Check separates | none |
| 1.2(c) | n = 1; M = 1; (1,1,3,47) | Q = hit = 1; inc = 1 < 1 + e; 48 > 47 | holds | none |
| 1.3(a)–(d) | mass of ξ_(t+1,i); D₀ = δ_a; constant table z; W_(t+1) − W_t | 1 − E[q_t] + E_dense[hit] = 1; 1 − E_dense₀[hit] + hit(i, a); Σ_t Σ_i E_ξ[q_t] = R; = E_(D_t)[riv] − Σ_i E[q_t·w] | holds | none |
| 1.4(b)–(c) | #K + 2 ≤ (#K + 1)·R at R = 2, K = ∅; B = 1 | 2 ≤ 2; R ≤ bill ≤ R, no contradiction | holds; B < 1 needed | none |
| 1.5(a) incidence | R = 48, b = 1152, b′ = 0, slots 0 and 2 | 1152·2 = 2304 = 48²; ≡ 0 mod R², ≢ 0 mod R³ = 110592; in general |b − b′|·|Δslot| < R²·R | holds; modulus R³ needed | none |
| 1.5(c)–(e) widths | index sets S × K, K ⊔ (I × S) | R²·#K + 1; R²·(#K + n·R²) + 1 = vw/H | as stated | none |
| 1.6(a)–(b) | Σ_(b,d) cross / R⁴; Cauchy–Schwarz | Σ_b cross(b, b)/R⁴ ≤ R²/R⁴ = 1/R²; (1/R)·M; R·n·M/R = n·M | holds | none |
| 1.7(a)–(c) | one task, P = ½δ₀+½δ₂; chain of (c) | tests force D = P; d + n·R² ≤ R⁴k, vw ≤ R⁷kH, rw ≤ 3R¹⁵kH ≤ R¹⁷kH, dw ≤ 2R¹⁸kH ≤ R²⁰kH, 1 + R²·rw ≤ R²⁰kH | holds | none |
| 1.8(a)–(c) | (2 + e)·n·M against e·R/2; e = M = 1 | (4 + 2e)·n·M ≤ 6nM ≤ 16nM ≤ eR; least T = 2, R^42 | holds | none |
| 1.8(d) | T = 0; n = 3, R = 48, T = 1; n = 100, R = 1600 | M < 1 impossible; 145³ = 3,048,625; 160001^100 (T = 1), 160001^200 (T = 2); after n·T moves Φ ≤ n(log M − T·log(1+e)) < 0 | holds; label of the Check: C03 | C03 |
| 2.9 | n = 0; three intervals | Ω ≠ ∅; through 1, not 2 | holds | none |
| 2.10 | s = ∅; n = 0; Ω = [0, 2], L = {[0,1],[1,2]} | L′ = L; (#s+1)·0 = 0, u ∈ π(Ω); v = 1 only | holds | none |
| 2.11 | I = ∅ with L ⊢ false; segment (2,−1)–(−1,2) | no probability on ∅; 3a − 1 > 0 and 2 − 3a > 0 ⇔ ⅓ < a < ⅔ | holds; supplier statement read (C01) | none |
| 2.12(a)–(c) | Ω a point, key = 1, 3; #I = 1, R = 16, T = 2 and 1; #I = 100, R = 1600 | 1 ≤ 1.5, 1 ≤ 4.5, 3 ≰ 1.5; 16⁵·17² = 303,038,464, 16⁵·17 = 17,825,792, 16^47 ≈ 3.9·10^56; ≈ 7·10^1056 against ≈ 3.9·10^150 | holds | none |
| 3.13(a)–(d) | route of (c): bad and not-bad menus; key off the menu | L′ ∪ {f ≤ 1} not feasible through S ⇒ L′ ⊢_S f > 1; 2S cells for [1, M]; key(μ, f) ∈ μ always | holds | none |
| 3.14 | as `exists_responseTree` | as above | holds | none |
| 3.15(a)–(b) | sched(2, 16); chain of (b) | (¼, e², 64, 256, 16⁶): 16·256·7.389 ≈ 30265 ≤ 4,194,304; 2e² ≈ 14.78 < 1.25^64 ≈ 1.6·10⁶; 29 + 160p³ ≤ 256p³ ≤ p¹¹ (p ≥ 2); 16·(22kt + 7k) ≤ 464kt ≤ l | holds | none |
| 4.16(a)–(c) | values on run_p(A); W < N | x_(f+g) − x_f − x_g = −p, x_(cf) − c·x_f = p − cp, x_c = p − c; σ additive, homogeneous, σ(c) = c; holds(t) empty | holds, with the support notion of HyperfiniteLengthCategoriesPartV §1.1(a) (bounded readers) | none |
| 4.17(a)–(d) | plane stage 0; route of (c) | empty tape; z_j < max(idx, horizonCount(idx)), scroll ask of exactly that length kept whole by the cut; stage s_j + 1 | holds against HyperfiniteLengthCategories §§1.1(c), 1.3(d) | none |
| 4.18(a)–(b) | levels; parameters of dial | 32, 32, ≥ 1, 33, 34, 34; e = precision^(−2), M = exp(precision) = ceiling, N = size², n = H^k = size, bound = width | holds | none |
| 4.19–4.21 | reserves; ρ = 10, values 9 and 5; admissible clock at ν ≥ width | 0 + capacity, capacity + capacity = 2·capacity; residuals 1 and 5: 1 ≤ 1.01·5, 5 ≰ 1.01·1; reach·size ≤ width ≤ ν | holds | none |
| Check 2 of 4.20 | one-point ledger at run_ρ(w₀), f = ρ + 5 at w₀ and 0 elsewhere | x_f = −5: not answered; x_f = ρ ∈ (1, γ) on holds({a}): not broken over origin | false as written | R01 |
| Conventions witnesses | r = 16, T = 2; ρ = 10, γ = 100 | 16, 16^49, 16^2401 (not 16^98); window (−90, 9), Wins(9, 5), not Wins(5, 9) | hold | none |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 | yes, accepted design on the board | yes: (a) weights, support, mass, Dirac, bind, images, densities, uniform probabilities, exchange; (e) weights as nonnegative `I →₀ ℝ` | binary product only there; the finite product is stated here |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes: Cauchy–Schwarz E(fg)² ≤ E(f²)·E(g²) in (a) | |
| 2.11 | ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets) | not on main; §1.5 at the heads adding SimultaneousFeasibilityOfPrices and SimultaneousFeasibilityOfPricesPartII | yes: second statement, ι finite nonempty, K compact convex with no point ≤ 0 | C01, C02 |
| 2.11 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes: (e) | |
| 4.16 | HyperfiniteLengthCategoriesPartV 1.1 | yes, accepted design | yes: (a) worlds, readers, forms, support on bounded readers, monotone | |
| 4.17 | HyperfiniteLengthCategories 1.1 | yes, accepted design | yes: letters, scrolls, samples, trims, prefix, plane-most properties, capture, preorder | |
| 4.17 | HyperfiniteLengthCategories 1.3 | yes | yes: (a) head of most worlds, (b) stages, (c) counts, (d) bound on z_j, (e) upper bounds | |
| 4.17 | HyperfiniteLengthCategories 2.4 | yes | yes: (d) representation at a stage | |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes | yes: transfer | |
| 4.17 | HyperfiniteLengthCategories 3.6 | yes | yes: (e) idx | |
| 4.17 | HyperfiniteLengthCategories 3.7 | yes | yes: order on ℕˢ | |
| 4.17 | HyperfiniteLengthCategories 3.8 | yes | yes: (a) horizonN represented by max(idx, horizonCount(idx)) | |
| 4.18 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 4.18 | HyperfiniteLengthCategories 3.7 | yes | yes: (c) exp, log, ceilings on ℝˢ | |
| 4.18 | HyperfiniteLengthCategories 3.8 | yes | yes: (a) | |
| 4.18 | HyperfiniteLengthCategories 4.13 | yes | yes: (b) std(n) ≤ idx, std(n) < horizonN | |
| 4.18 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes: (a) ≼_g | |
| 4.18 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes: (a) H > 0 and 1 ≺ H, so H > 2 | |
| 4.18 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes: (b) fitting, (c) width, precision, ceiling | |
| 4.18 | GlobalAndLocalRegisters 1.1 | yes, accepted design | yes: (a) ℝ every level ≥ 1, larger levels; (b) products, multisets, subtypes, injections, Set and maps one level up | |
| 4.19 | HyperfiniteLengthCategories 1.1 | yes | yes: plane stages | |
| 4.19 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 4.19 | HyperfiniteLengthCategories 3.6 | yes | yes: internal maps and lists | |
| 4.19 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes: parameter triple (Conventions there), (c) | |
| 4.20 | HyperfiniteLengthCategories 1.1 | yes | yes: (d) common upper bounds of plane stages | |
| 4.20 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 4.20 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes: (d) empty set and singletons fit | |
| 4.20 | HyperfiniteLengthCategoriesPartV 1.2 | yes | yes: (a) observers with a fullness | |
| 4.21 | HyperfiniteLengthCategories 2.5 | yes | yes | |
| 4.21 | HyperfiniteLengthCategories 3.6 | yes | yes | |
| 4.21 | HyperfiniteLengthCategoriesPartV 1.1 | yes | yes: window and Wins, (c) | |
| 4.21 | HyperfiniteLengthCategoriesPartV 1.2 | yes | yes: (b) nearness, (c) specification, (d) ready | |

Comparison citations (no route uses them): MultivariateMomentProblemsAndPositivstellensatze §5.1 (on main, the Richter–Tchakaloff theorem), ApproximateNashEquilibria §3.1 (on main, the sampling theorem), NonstandardExtensionsAndTransfer §4.7(a) (open head, countable saturation), HyperfiniteLengthCategories §4.13(e), HyperfiniteLengthCategoriesPartV §1.3(d) (master oracle with fullness ready), ConvexAnalysisAndDuality §1.4 naming `exists_forall_dual_pos_iff` (on main), `TauCeti.exists_forall_dual_pos_iff` (`TauCeti/Geometry/Convex/Cone/Alternative.lean`): all found and saying what is said of them.

## Mechanical checks

```
depcheck: 145 roadmaps, 728 edges, 0 problem(s)
sections: 0 finding(s) against 460b49d75a02 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The pull request changes only `packages/SimultaneousNearMinimizers/` (README.md, Suggested.lean, additions.json, metadata.toml and a report). `additions.json` is empty and the README has no gap. No `set_option`, no `lemma`, no pull-request number, process word or machine path in the README or the Lean file.

## Headline theorems and padding

Headlines of the README: the selection lemma (2.12(a)), the sparse obstruction (1.8(c)), local responses (3.14(a)), readiness (4.21). The first three are stated (`exists_selection`, `ChallengeGame.exists_sparse_obstruction`, `exists_responseTree`); readiness is named in the module docstring as not statable, and it is not: the pinned Tau Ceti has no stage system, internal types or observers (grep of the pin). No padding: the file has three theorems, none following by one tactic or one library lemma, and nineteen definitions, each used by a headline statement and each with a real body.

## Ownership

Searched by object, on main and at the open heads: "feasible through", "product law", "resampling identity", and in Lean files `IsBudget`, `FeasibleThrough`, `ChallengeGame`, `Deduces`, `Pins`, `QueryBundle`, `RespondsAt`, `IsLedger`. The only hit is a predicate `IsBudget` on functions ℕ → ℕ in NoPatchRuleByDiagonalizationPartIX, in that roadmap's namespace: another object, no shared fully qualified name. This roadmap is the first owner of the challenge game, feasibility through n, the selection lemma and trails. No library near-match for any of the 22 declarations.

## Filed text

| Filed section (board issue 41572) | In the roadmap | Status |
| --- | --- | --- |
| Preamble (scope, statuses, owned elsewhere, notation, manuscript differences 1–7) | Summary, Conventions, Relation paragraphs, Scope and ownership | reworded; statuses carried |
| §1 | 1.1 | reworded; (c) stated precisely by the explicit product law, the filed existence statement kept |
| §2 | 1.2 | reworded (boxed → in range, tape → lot sequence) |
| §§3–7 | 1.3–1.7 | same |
| §8 | 1.8 | (a)–(c) same; the filed Relation's elementary docket is (d) |
| §9 | 2.9 | (d) is the filed coordinate form, beside the general (a)–(c) |
| §10 | 2.10 | (b) filed, (a) general |
| §11 | 2.11 | (b) filed; the filed citation of statement (2) of the addition written in SimultaneousFeasibilityOfPrices §16 follows that text to the name it has at that roadmap's open head, ConvexAnalysisAndDuality §1.5, second statement (C01, C02) |
| §12 | 2.12 | (b) filed, (a) general, (c) from the filed Relation |
| §13 | 3.13 | (d) filed, with X nonempty; (a) same; (b)–(c) general |
| §14 | 3.14 | (b) filed, (a) general |
| §15 | 3.15 | same |
| §16 | 4.16 | reworded (base → holding ledger) |
| §17 | 4.17 | same |
| §18 | 4.18 | reworded (request → reader query, window → size bound) |
| §19 | 4.19 | (c) filed, (a)–(b) at an admissible clock |
| §20 | 4.20 | (c) filed, (a)–(b) at an admissible clock |
| §21 | 4.21 | (b) filed, with no hypothesis and status T1; (a) at an admissible clock |
| Why it matters (end goal) | Summary, first paragraph | carried in the README's words |

## Beyond the filed text

The general forms of §§9–14 on a compact convex set of a real vector space with a topology; admissible clocks and 4.19–4.21(a)–(b) at any parameter triple that has one; the explicit product law; 1.8(d) and 2.12(c) as clauses; the Checks, witnesses and Examples; `Suggested.lean`. Each was recomputed above; the one untrue addition is the Check of R01.

## Doubts about the filed text

- The filed status "every statement has a declaration with a closed term, in files with no sorry, axiom or native_decide" was checked in 9 of the 28 files (below); in those it holds. The other 19 were not opened; the status stays.

## Verified sound

- Declarations read: 22 of 22, each against its README statement and the worker's elaborated type. Targets read: 21 sections, all clauses, 43 Checks and 8 Examples; every arithmetic witness recomputed (table above).
- Locators verified: OAI26BSD §3.3.2 (p. 45), Definition 3.25, Theorem 3.26, (3.9), Lemma 3.27 (p. 46), Brouwer and AP = BP (p. 47), random measures and moves along dependences (pp. 47–49), proof of Theorem 3.26 with Löwenheim–Skolem and the ultrapower (pp. 49–50): OAI26BSD lines 2197–2420. OAI26TSF §7.3.2, Definition 7.5, Theorem 7.6 (p. 130), R_(j+1) = ⌊√R_j⌋, Helly, ultrapower (p. 131): OAI26TSF lines 6433–6490. BK22 §1 (Helly and Carathéodory): BK22 lines 14–29. OAI26lib: `Particle/Ready.lean` from the worker's text (lines 19–94: lost, won, loses, wins, Won, Escape, reply, witness, Trail.spec, ready), and `Game.lean`, `Round.lean`, `Picks.lean`, `Tree.lean`, `Response.lean`, `Clock.lean`, `Separate.lean`, `Trail.lean` read at the same commit from the authors' repository: every declaration name the README lists for 1.2, 1.8, 2.11, 2.12, 3.13, 3.14, 4.19 and 4.21 is there, with the statements the README gives (obstruct: R^(2+20T); picks: R^(7+20T), 2R cells; tree; Trail with its four clauses; separate through orthant and `geometric_hahn_banach_closed_compact`).
- Pinned declarations: all 20 Mathlib names of the supplier contracts exist at the pin in the files named, and `TauCeti.exists_forall_dual_pos_iff` in the pinned Tau Ceti.
- Checks tested: 43; one false (R01), one mislabelled (C03), none vacuous.
- Sibling citations checked: 32 needs-line citations (table) and 7 comparison citations.
- Filed text: 21 sections compared; departures: none.

Source independence: 19 passages compared with 4 sources, none shared; largest share OAI26lib, 21 of 41 section-level locators; contents compared with OAI26lib (its file list as the README's References give it, imports read in 9 files): the 21 sections follow the import order of the 28 files, several files to a section, an order the needs lines force (1.1 → 1.2 → … → 1.8 → 2.12 → 3.13 → 3.14 → 4.19 → 4.20 → 4.21) and the filed text fixes; the four layers are the roadmap's own: independent.

Research link: 4.21 proves the readiness that the formal proofs of the OpenAI Math Release (2026) take as an input for zeros and ranks of elliptic L-functions over ℚ and finiteness of Tate–Shafarevich groups (README Summary; OAI26BSD Theorem 3.26, OAI26TSF Theorem 7.6); Layers 1–2 are Helly- and Carathéodory-type selection (Bárány–Kalai 2022, §1).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance for the OpenAI collection (openai/math, `lean/OAI/NumberTheory/EllipticRank/Particle`, read at commit 25d68c0), which carries all four headlines; not refereed. Field: mathematics (convex geometry, nonstandard methods). No source author matches the pull request's author. Lowest rung: Mathlib's Helly and Carathéodory.

## Not verifiable

- The 19 files of OAI26lib not opened (Basic, Thin, Joint, Flow, Bill, Certificate, Design, Panel, Energy, Scatter, Widths, Ledger, Pin, Schedule, Tickets, Params, Scroll, Observe, `NSA/ShelfQueue.lean`): their declaration lists in 1.1, 1.3–1.7, 2.9, 2.10, 3.15, 4.16–4.18 and 4.20 were not compared with the files. The mathematics of those sections was recomputed from the README's routes instead.
- The suppliers HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, HyperfiniteLengthCategoriesPartV and GlobalAndLocalRegisters exist only as accepted designs on the board (no package, no pull request of the roadmap repository); the citations were checked against those designs, whose ids may still move when they are packaged.
- Elaboration of `Suggested.lean` was not repeated; the worker's elaborated signatures were used.
- The uses claimed for the downstream consumers (see Questions).

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` restates definitions and statements of openai/math (`Particle/Game.lean` Budget, `Clock.lean` Clock, OK, span, `Round.lean` obstruct, `Picks.lean` picks, `Tree.lean` tree, `Response.lean`) with near-identical bodies and renamed binders; that repository is Apache-2.0.
- Licence: the three OpenAI sources are recorded as `author-page` copies on raw.githubusercontent.com of the repository openai/math; the manuscripts and the library are machine-written and not refereed (`sources.toml`).
- Scope: every headline rests on openai/math alone; decision 1 of the maintainers is the ground on which the roadmap is in scope, and BK22 (Bull. Amer. Math. Soc. 59, 2022, read as arXiv:2108.08804v2) is cited for background only.
- Arrangement: the 21 sections follow the file order of `lean/OAI/NumberTheory/EllipticRank/Particle`, as the filed text does; I judged the order forced by the dependencies and raised no finding.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5d10d7934d44e8e20501d9fa31f69a88224d1364", "job": "RT-SimultaneousNearMinimizers~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
