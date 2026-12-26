# Review of SimultaneousNearMinimizers (pull request #9204 at 9a67924)
**Verdict:** accepted

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and importance tests: the obstruction, selection lemma, response tree and readiness are obstruct, picks, tree and Oracle.ready in openai/math, lean/OAI/NumberTheory/EllipticRank/Particle. Field: convex geometry and nonstandard analysis, mathematics. Authors: OpenAI, not the pull request's author.

**Summary.** Accepted with no finding. Every sampled section matches the cited declarations of the collection's Lean library. The generalisations this roadmap adds have complete routes: Layers 2–3 over any real vector space with a topology, admissible clocks in Layer 4, and 1.8(d) and 2.12(c). The three Lean headlines elaborate with `sorry` as the only warning, and none closes with one tactic. There are three small corrections: a Check of 4.21 whose instance lies outside the window, a status sentence in the Conventions that claims too much, and a sentence of the description that hides three suppliers not yet on main. There are also two format notes; none of these blocks. The human reviewers have a licence question: two declarations of `Suggested.lean` match the openai/math library.

## C01 — The Check "The direction of the answer" in 4.21 uses a member outside the window, where the specification asks for no answer

In the Check of 4.21 (line 598), precision = 10 and the member with ω.eval value 9 has residual 10 − 9 = 1. The window needs 1 < precision − u.eval(f) (HyperfiniteLengthCategoriesPartV §1.1(c)). So a menu containing that member fails the hypothesis of the specification, which then asks for no internal map p. In a trail, such a menu may be broken instead of answered. The inequalities computed are right. Values 8 and 5 (residuals 2 and 5) would make the same point inside the window: 2 ≤ 1.01·5 holds, while 5 ≤ 1.01·2 = 2.02 fails.

## C02 — The Conventions say that the collection proves every statement of the roadmap, which the next sentence and §§1.1, 1.8 and 2.12 contradict

The status paragraph of the Conventions (line 42) says that the collection's Lean development "proves every statement of this roadmap in its coordinate form". The explicit product law of 1.1(c), the elementary obstruction 1.8(d) and 2.12(c) have no counterpart there: `P/Round.lean` has step, many_rounds and obstruct, and `P/Picks.lean` has only picks. The sentence that follows the claim, and the sections themselves, say these are this roadmap's own. Would "proves, in its coordinate form, every statement of this roadmap except those named in the next sentence" do?

## C03 — The description says that nothing outside main and the listed pull requests is a prerequisite, but three suppliers are neither

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." Several *Needs:* lines cite HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV as suppliers: those of 1.1, 1.6, 2.11 and 4.16–4.21. None of the three is on main or in an open pull request. So the merge-order paragraph cannot list them, and a reader is not told that this roadmap cannot merge before they do. Suggested text: "Three suppliers, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV, are planned roadmaps not yet on main or in an open pull request, and this roadmap merges after them; the other roadmaps the README names are suppliers listed in the merge order, consumers or comparisons."

## N01 — Some supplier citations on the *Needs:* lines have no section sign, and one cites a whole layer

The *Needs:* lines and Dependencies paragraphs write `HyperfiniteLengthCategories 1.1`, `HyperfiniteLengthCategoriesPartV 1.2` and so on. 2.11 cites `ConvexAnalysisAndDuality Layer 1`, but it uses only §1.5. House style would be `HyperfiniteLengthCategories §§1.1, 1.3` and `ConvexAnalysisAndDuality §1.5`. The signed form passes the section check only once those roadmaps are in the repository, so this can wait until they are.

## N02 — Line 105 of `Suggested.lean` is 109 characters, over the 100-character limit.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 thinning, product law | P = ½δ₀+½δ₂, f = id; x₁ = ½δ₀+½δ₁, x₂ = ⅓δ₀+⅔δ₁; diagonal coupling | mean 2(1−a) = 1 forces a = ½; weight of (1,1) = ⅓; diagonal coupling: 1 vs resampled ½; product: ½ = ½ | holds; matches thin, joint, resample | none |
| 1.2 games, claims | M = 1, w ≡ 1; budgets (1,1,3,48), (1,1,3,47); M = 2, e = ½, R = 64 | inc = 1 < 1.5 = (1+e)riv; 48 ≤ 48, 48 > 47; claim 1.5 ≤ 2, exchanged 3 > 1 | holds; matches Budget, Game, Claim | none |
| 1.4 certificates | thin with #K+1 tests; B = 1 | supports ≤ #K+2 ≤ (#K+1)R for R ≥ 2; at B = 1: R ≤ bill ≤ R, no contradiction | holds; matches Cert, Can, can_zero, finish | none |
| 1.5 lines, panels | R = 48, b = 1152, b′ = 0, slots 0, 2 | (b−b′)·2 = 2304 = R² ≡ 0 mod R², ≢ 0 mod R³ = 110592; install width (R²#K+1)H = library's | holds | none |
| 1.6 energy | diagonal panel, w in range | E off² = R⁻⁴Σ_b cross(b,b) ≤ R⁻⁴·R² = R⁻²; Cauchy–Schwarz: E(off·w) ≤ M/R | holds; matches variance, error, exposure | none |
| 1.7 presentation | (c) with n ≤ R, R ≥ 2; one task, P = ½δ₀+½δ₂ | vw ≤ R⁷kH, rw ≤ R¹⁷kH, dw ≤ R¹⁹kH ≤ R²⁰kH; tests [a=0], [a=2] force D = P | holds; matches scatter, present, widths | none |
| 1.8 rounds, (d) | e = M = 1; n = 3, R = 48; n = 100, R = 1600 | least T = 2; 48⁴² ≈ 4.1·10⁷⁰; 145³ = 3,048,625; 1600⁴² ≈ 3.7·10¹³⁴ vs 160001¹⁰⁰ ≈ 10⁵²⁰; (d): Φ < 0 after nT moves | holds | none |
| 1.8(c) headline, `exists_sparse_obstruction` | C a singleton; I empty; simp, aesop | single row: (1+e)X ≤ X false for X ≥ 1, docket {a}; I empty: no game (mass 1); both tactics fail | holds; not padding | none |
| 2.9 feasibility | Ω = [0,3], cells [0,1], [1,2], [2,3]; Lean probe | feasible through 1, not 2; `FeasibleThrough Ω L 0 ↔ Ω.Nonempty` proved in a probe file | holds | none |
| 2.11 separation | segment (2,−1)–(−1,2), π = (a, 1−a) | pairing (3a−1)+3t(1−2a) > 0 on [0,1] iff ⅓ < a < ⅔; a = ⅓ gives 0 at t = 0 | holds; matches separate | none |
| 2.12(a) headline, `exists_selection` | I empty; cell count; coordinate instance | range empty, R ≤ R^(7+20T); R+4R² ≤ 5R² ≤ R⁵; #d·R⁵ ≤ R^(7+20T); 2.12(b) elaborates as instance | holds | none |
| 2.12 Check, lengths | #I = 1, R = 16, T = 2, 1; #I = 100, R = 1600 | 16⁵·17² = 303,038,464; 16⁴⁷ ≈ 3.9·10⁵⁶; 16⁵·17 = 17,825,792; 1600⁵·160001²⁰⁰ ≈ 7·10¹⁰⁵⁶ | holds | none |
| 3.13 clocks, responses | clock (1,1,2,1,16); S ≥ 2 | 16·1·1 ≤ 16, 2 < 4; reaches 16, 16⁴⁹, 16²⁴⁰¹; (k+1)S^(7+20T) ≤ S^(9+20T) = reach(n+1) | holds; matches OK, span, Response, respond | none |
| 3.14(a) headline, `exists_responseTree` | k = 0; step; general E | F ≡ L, reach(r₀) ≥ 3; step uses reach(r₀+k+1); comparison and pin cells closed (ℝ^s Hausdorff); queries nonempty (constants) | holds; matches tree | none |
| 3.15 schedule | sched(2,16); (b) chain | 30,265 ≤ 4,194,304; 2e² ≈ 14.78 < 1.25⁶⁴ ≈ 1.59·10⁶; 16(22kt+7k) ≤ 464kt ≤ l | holds | none |
| 4.16 tickets | x = run_p(w); W < N; n cells | σ(f) = clamp(f)(w); holds(t) empty for #t = N > W; union of worlds #z ≤ nN ≤ W | holds; matches Tickets | none |
| 4.19 trails | dial at (width, precision, ceiling); ν ≥ width | e = precision⁻², M = exp(precision) = ceiling, N = size²; fit reach·size ≤ width ≤ ν | holds; matches trail, first | none |
| 4.20 observer | Check: one-point stage, f = −1 at w₀; f = ρ+5 at w₀ | σ(f) = −1 < 0 against support; x_f = −5, −5 > −5.05; on holds({a}) x_f = ρ ∈ (1, γ) | holds; matches observer | none |
| 4.21 readiness | Check: ρ = 10, values 9 and 5 | 1 ≤ 5.05 holds, 5 ≤ 1.01 fails; but 10 − 9 = 1 is not > 1, outside window | route holds; Check's instance outside hypothesis | C01 |
| Conventions, statuses | 1.1(c) product law, 1.8(d), 2.12(c) | Round.lean: step, many_rounds, obstruct; Picks.lean: picks; no elementary obstruction, no explicit product | sentence overclaims | C02 |

- Source locators checked against the text: OAI26BSD §3.3.2 (p. 45), Definition 3.25, Theorem 3.26 with (3.9) and Lemma 3.27 (p. 46), Brouwer with AP = BP (p. 47), proof of Theorem 3.26 (pp. 49–50); OAI26TSF Definition 7.5 and Theorem 7.6 (p. 130), R_(j+1) = ⌊√R_j⌋ (p. 131); BK22 §1 and §7.4, Theorem 7.1 (p. 32). All agree.
- OAI26lib: the 28 cited files (27 of `EllipticRank/Particle` and `RankCircuits/NSA/ShelfQueue.lean`) read at 25d68c0. Every declaration named in the 15 sampled sections is present and states what is claimed. None of the 28 files contains `sorry`, `axiom` or `native_decide`.
- Library declarations opened at the pins: `Convex.helly_theorem_compact'` (Analysis/Convex/Radon.lean), `eq_pos_convex_span_of_mem_convexHull`, `AffineIndependent.card_le_finrank_succ`, `LinearMap.exists_leftInverse_of_injective`, `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`, `Finset.prod_univ_sum`, `Equiv.prod_comp`, `Fintype.piFinset`, `CompactIccSpace.isCompact_Icc`, `closedConvexHull`, `ContinuousAffineMap`; Tau Ceti `TauCeti.exists_forall_dual_pos_iff` (Geometry/Convex/Cone/Alternative.lean). Neither library has a product of a family of finite-support laws, feasibility through n or a selection lemma.
- Cross-roadmap citations resolved: 33 supplier citations (table below); comparisons MultivariateMomentProblemsAndPositivstellensatze §5.1, ApproximateNashEquilibria §3.1, ConvexAnalysisAndDuality §1.4 (main), NonstandardExtensionsAndTransfer §4.7(a), HellyTypeTheoremsAndPiercing §3.1 (open heads), HyperfiniteLengthCategories §4.13(e), HyperfiniteLengthCategoriesPartV §§1.1–1.3 Checks (designs); consumers in the filed texts of InterpolationAtRetainedPlaces Parts I–V, RestrictionToSynchronizedIntervalsPartVIII, ExistenceOfInitialSquares, VerticalFluxReductionPartII.
- Automatic checks: all passed. Dependency check, rerun: `depcheck: 152 roadmaps, 788 edges, 0 problem(s)`. Section check, rerun: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 7c69287)` and `sections: 0 finding(s) against f69b32ec39c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings (lines 108, 149 and 229) and nothing else. I compared each elaborated `#check @` type with its README statement and found no difference; `Deduces` and `FeasibleThrough` drop the instance binders, which their bodies do not use. Probe: `simp` and `aesop` fail on the obstruction, 2.12(b) elaborates as an instance of `exists_selection`, and the Check of 2.9 (feasible through 0 iff Ω is nonempty) is proved.
- Filed text: 21 sections compared (board issue 41572, with its preamble and its paragraph on why it matters); departures: none. The filed citation of statement (2) of SimultaneousFeasibilityOfPrices's addition to ConvexAnalysisAndDuality now points to that addition's present id, ConvexAnalysisAndDuality §1.5, second statement. NonstandardExtensionsAndTransfer §7(a) and HyperfiniteLengthCategories §13(e) are cited at their present ids, §4.7(a) and §4.13(e).
- Duplication by object: "feasible through", "challenge game", "selection lemma", "negative orthant", "resampling", "near-minim" searched on main and the open heads; only homonyms, plus the first selection lemma (a different theorem, which Scope and ownership names).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 | §4.10, accepted design | yes: (a) bind, images, uniform laws; (e) the `Finsupp` reading | not on main, no open pull request |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.10 | §4.10, design | yes: Cauchy–Schwarz E(fg)² ≤ E(f²)E(g²) in (a) | as above |
| 2.11 | ConvexAnalysisAndDuality Layer 1 (alternatives for convex sets) | §1.5 at the heads of SimultaneousFeasibilityOfPrices and its Part II; main ends at §1.4 | yes: second statement, ι finite nonempty, K compact convex, no point ≤ 0 | ActivationOfProjectedProductsPartII's head gives §1.5 to Fourier–Motzkin |
| 2.11 | HyperfiniteLengthCategoriesPartII 4.10 | §4.10, design | yes: (e) probability vector as finite-support probability | |
| 4.16 | HyperfiniteLengthCategoriesPartV 1.1 | §1.1, design | yes: (a) worlds, readers, forms, support and its monotonicity | |
| 4.17 | HyperfiniteLengthCategories 1.1 | §1.1, design | yes: (a) trims, prefix; (c) budget, idx, tape bound, capture; (d) preorder | |
| 4.17 | HyperfiniteLengthCategories 1.3 | §1.3, design | yes: (a) ultrafilter, (b) stages, (c) rootCount, (d) bound on z, (e) upper bounds | |
| 4.17 | HyperfiniteLengthCategories 2.4 | §2.4, design | yes: (d) representation at a stage | |
| 4.17 | HyperfiniteLengthCategories 2.5 | §2.5, design | yes: transfer and ★ | |
| 4.17 | HyperfiniteLengthCategories 3.6 | §3.6, design | yes: (e) idx | |
| 4.17 | HyperfiniteLengthCategories 3.7 | §3.7, design | yes: (c) exp, log, ceilings | |
| 4.17 | HyperfiniteLengthCategories 3.8 | §3.8, design | yes: (a) horizonN | |
| 4.18 | HyperfiniteLengthCategories 1.1 | design | yes: alphabets, letters | |
| 4.18 | HyperfiniteLengthCategories 2.5 | design | yes: transfer | |
| 4.18 | HyperfiniteLengthCategories 3.7 | design | yes: (c) | |
| 4.18 | HyperfiniteLengthCategories 3.8 | design | yes: (a) | |
| 4.18 | HyperfiniteLengthCategories 4.13 | §4.13, design | yes: (b) std(n) ≤ idx, std(n) < horizonN | |
| 4.18 | HyperfiniteLengthCategoriesPartII 1.1 | §1.1, design | yes: (a) ≼_g | |
| 4.18 | HyperfiniteLengthCategoriesPartII 1.2 | §1.2, design | yes: (a) H > 0, 1 ≺ H | |
| 4.18 | HyperfiniteLengthCategoriesPartV 1.1 | design | yes: (b) fitting sets, (c) triple | |
| 4.18 | GlobalAndLocalRegisters §1.1 | open head | yes: (a) ℝ has every level ≥ 1; (b) sets and maps raise the level by one, multisets | |
| 4.19 | HyperfiniteLengthCategories 1.1 | design | yes: (d) least stage, upper bounds | |
| 4.19 | HyperfiniteLengthCategories 2.5 | design | yes | |
| 4.19 | HyperfiniteLengthCategories 3.6 | design | yes: (a) internal maps | |
| 4.19 | HyperfiniteLengthCategoriesPartV 1.1 | design | yes: (c) parameter triple | |
| 4.20 | HyperfiniteLengthCategories 1.1 | design | yes: (d) | |
| 4.20 | HyperfiniteLengthCategories 2.5 | design | yes | |
| 4.20 | HyperfiniteLengthCategoriesPartV 1.1 | design | yes: (a) support monotone, (d) closure of fitting sets | |
| 4.20 | HyperfiniteLengthCategoriesPartV 1.2 | §1.2, design | yes: (a) observers with a fullness | |
| 4.21 | HyperfiniteLengthCategories 2.5 | design | yes: transfer of choice | |
| 4.21 | HyperfiniteLengthCategories 3.6 | design | yes: (a) | |
| 4.21 | HyperfiniteLengthCategoriesPartV 1.1 | design | yes: (c) window, Wins | |
| 4.21 | HyperfiniteLengthCategoriesPartV 1.2 | design | yes: (b) nearness, (c) specification, (d) ready | |

Downstream use: readiness 4.21(b) (cited as §21 by InterpolationAtRetainedPlaces Parts I–V, RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares), 8 clauses: internal types, ★, internal maps → HyperfiniteLengthCategories §§2.4, 2.5, 3.6(a); Read, menus, fitting → HyperfiniteLengthCategoriesPartV §1.1(b); triple, window, Wins → §1.1(c); observer with fullness True → §1.2(a); nearness → §1.2(b); specification, ready → §1.2(c)–(d); the observer → 4.20(c) from the trail of 4.19(c); answers → 3.14(b) transferred, 2.12(b). Not statable at the pins, as the docstring says: the universe exists only in designs.

Downstream use: selection lemma 2.12(a) (used by 3.13(c)), 7 clauses: desk → Mathlib `IsCompact`, `Convex`; ledger → `IsLedger` (2.9(a)); deduction, feasibility → `Deduces`, `FeasibleThrough`; queries → Mathlib `ContinuousAffineMap`; budget → `IsBudget` (1.2(a)); comparison cells → `comparisonCell`; conclusion → `exists_selection`. The coordinate form elaborates as an instance.

Downstream use: two-stage transfer 4.17(d) (cited as §17(d) by VerticalFluxReductionPartII), 4 clauses: αˢ and representation → HyperfiniteLengthCategories §2.4(d); trims → §1.3(b); most index points → §1.3(a); transfer at a common upper bound → §§2.5, 1.3(e). Not statable at the pins.

Overlap check: read GlobalAndLocalRegisters, SamplingFromExpandingNets, PressureLawsAndTaggedPacketsPartII, SamplingFromExpandingNetsPartII, SimultaneousFeasibilityOfPricesPartII, FiniteLinearConstraintCertificates; nothing shared. GlobalAndLocalRegisters takes ready as an input field and assigns its proof to this roadmap. The resampling of SimultaneousFeasibilityOfPricesPartII is of uniform averages over finite products, not of finite-support laws on an arbitrary type.

Source independence: 12 passages compared with 4 sources, none shared beyond formulas and standard names. The largest share is OAI26lib, 24 of 54 locators. Contents compared with OAI26lib's Particle files: the sections follow the files in import order. The *Needs:* lines force that order (1.1→…→1.8→2.12→3.13→3.14, 4.16–4.18→4.19→4.20→4.21) and the filed text prescribes it. Each layer's scope is the roadmap's own, with the general forms, 1.8(d) and 2.12(c) added; independent.

Research link: 2.12 is a quantitative form of the cost-comparison lemma (OAI26BSD Lemma 3.27, p. 46). That lemma lies behind the simultaneous selection theorems of OpenAI's 2026 manuscripts on BSD and on Tate–Shafarevich groups (OAI26BSD Theorem 3.26; OAI26TSF Theorem 7.6). Its tools are Helly's and Carathéodory's theorems (Bárány–Kalai 2022, §1). This rests on the README and the sources read.

## Not verifiable

- OAI26lib was read as text at commit 25d68c0 and not built. That its declarations are closed terms rests on the absence of `sorry`, `axiom` and `native_decide` in the 28 files.
- The supplier sections of HyperfiniteLengthCategories and its Parts II and V were read in their accepted designs, as those roadmaps are not on main or in a pull request. Their text may change before they merge.

## Source issues

- none

## For the human reviewers

- Licence: `Clock` (fields e, M, T, N, r) and `Pins` of `Suggested.lean` agree in name, binders and statement with `Clock` and `Desk.Pins` (over ℝ^X) of openai/math, lean/OAI/NumberTheory/EllipticRank/Particle/Clock.lean and Pin.lean; Apache-2.0 by the filed text.
- Licence: the README's sections follow those Particle files in import order (1.1 Basic, Thin, Joint … 4.21 Ready). The *Needs:* lines force this order and the filed text prescribes it.
