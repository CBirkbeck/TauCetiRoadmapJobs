# Review of SimultaneousNearMinimizers (pull request #9204 at 9a67924)
**Verdict:** accepted

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published, personal and importance tests: the obstruction, selection lemma, response tree and readiness are obstruct, picks, tree and Oracle.ready in openai/math, lean/OAI/NumberTheory/EllipticRank/Particle. Field: convex geometry and nonstandard analysis, mathematics. Authors: OpenAI, not the pull request's author.

**Summary.** Accepted with no finding. The head is the one the previous review read, so its three small corrections and two format notes are not repaired; I checked each again and they stand as written below, with nothing added. A second sample of fifteen sections agrees with the cited declarations of the collection's Lean library and with the supplier sections, every inequality of the routes was recomputed, and the three Lean headlines elaborate with `sorry` as the only warning and do not close with one tactic. The human reviewers have the same licence question as before: two declarations of `Suggested.lean` match the openai/math library.

## C01 — The Check "The direction of the answer" in 4.21 uses a member outside the window, where the specification asks for no answer

Raised in the previous review; the text is unchanged. In the Check of 4.21 (line 598), precision = 10 and the member with ω.eval value 9 has residual 10 − 9 = 1, while the window needs 1 < precision − u.eval(f) (HyperfiniteLengthCategoriesPartV §1.1(c): for ρ = 10 the window is (−90, 9), open at 9). A menu with that member fails the hypothesis of the specification, which then asks for no internal map p, so "the answer is the member with value 9" describes a case the theorem does not cover. The two inequalities are right. Values 8 and 5 (residuals 2 and 5) make the same point inside the window: 2 ≤ 1.01·5 holds and 5 ≤ 1.01·2 = 2.02 fails.

## C02 — The Conventions say that the collection proves every statement of the roadmap, which the next sentence and §§1.1, 1.8 and 2.12 qualify

Raised in the previous review; the text is unchanged. The status paragraph of the Conventions (line 42) says that the collection's Lean development "proves every statement of this roadmap in its coordinate form". The explicit product law of §1.1(c), the elementary obstruction §1.8(d) and §2.12(c) have no declaration there: `P/Round.lean` has reduce, step, many_rounds and obstruct, and `P/Picks.lean` has picks and its private lemmas only. The following sentence and the sections say so themselves. "Proves, in its coordinate form, every statement of this roadmap except those the next sentence names" would be exact.

## C03 — The description says that everything not on main or in the listed pull requests is a consumer, but three suppliers are neither

Raised in the previous review; the description is unchanged. It says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." The *Needs:* lines of 1.1, 1.6, 2.11 and 4.16–4.21 cite HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV as suppliers, and none of the three is on main or in an open pull request, so the merge-order paragraph cannot name them and a reader is not told that this roadmap merges after them. Suggested text: "Three suppliers, HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartV, are planned roadmaps not yet on main or in an open pull request, and this roadmap merges after them; the other roadmaps the README names are suppliers listed in the merge order, consumers or comparisons."

## N01 — Supplier citations on the *Needs:* lines carry no section sign, and 2.11 cites a whole layer

Unchanged since the previous review. The *Needs:* lines and Dependencies paragraphs write `HyperfiniteLengthCategories 1.1`, `HyperfiniteLengthCategoriesPartV 1.2` and so on, each id after the roadmap's full name, and 2.11 cites `ConvexAnalysisAndDuality Layer 1` where its route uses §1.5 alone. House style is `HyperfiniteLengthCategories §§1.1 and 1.3` and `ConvexAnalysisAndDuality §1.5`; the signed forms resolve only once those roadmaps, and the revision that adds §1.5, are in the repository, so this can follow them.

## N02 — Line 105 of `Suggested.lean` has 109 characters, over the 100-character limit.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2 games, claims | M = 1; budgets (1,1,3,48), (1,1,3,47); one task, M = 2, e = ½, R = 64; C empty | inc 1 < 1 + e; 48 ≤ 48, 48 > 47; 1.5 ≤ 2 claims, 3 > 1 not; C empty: obstruction fails | holds; matches Budget, Game, Claim, Q | none |
| 1.3 flow, bill | D₀ = δ_a; constant table z; telescoping W_t | mass fl₁ = 1 − E[hit] + hit(i,a); bill(y,z) = R·z; bill = Σriv − W_R + W₀ ≤ Σriv + nM | holds; matches rise, float, due, bill_flat, bill_float | none |
| 1.4 certificates | K = ∅ with test q; B = 1 | supports #K+2 ≤ (#K+1)R at R ≥ 2; bill ≤ R·M ≤ R(M+½); B = 1: R ≤ bill ≤ R, no contradiction | holds; matches Cert, Can, can_zero, finish | none |
| 1.5 lines, panels | R = 48, b = 1152, b′ = 0, slots 0, 2; index set K ⊔ (I×S) | 1152·2 = 2304 = R² ≡ 0 mod R², ≢ 0 mod 110592; \|b−b′\|·\|slot diff\| < R³; width (R²(#K+nR²)+1)H = vw | holds; matches incident, install, panel | none |
| 1.6 energy | diagonal panel; constant panel | E off² = R⁻⁴·Σ_b cross(b,b) ≤ R⁻²; E(off·w) ≤ M/R; total R·n·M/R = nM; constant: off = 0 | holds; matches variance, error, exposure | none |
| 1.7 presentation | (c) at n ≤ R, R ≥ 2, k, H ≥ 1; one task, P = ½δ₀ + ½δ₂ | vw ≤ R⁷kH, rw ≤ R¹⁷kH, dw ≤ R¹⁹kH, 1 + R²rw ≤ R²⁰kH; docket R⁶vw + R·rw = dw; tests force D = P | holds; matches scatter, present, widths | none |
| 1.8 rounds, (d) | e = M = 1; n = 3, R = 48; n = 100, R = 1600 | (2+e)nM ≤ eR/2 from 6nM ≤ 16nM; T = 2; 48⁴² ≈ 4.1·10⁷⁰, 145³ = 3,048,625; 1600⁴² ≈ 3.7·10¹³⁴; Φ < 0 after nT moves | holds | none |
| 1.8(c) headline, `exists_sparse_obstruction` | I empty; C empty; `simp`, `rfl`, empty docket | I empty: mass 0 ≠ 1, no game; empty docket fails (table 1 claims vacuously); tactics leave the goal | holds; not padding | none |
| 2.10 pins | Ω = [0,2], cells [0,1], [1,2]; s = ∅ | feasible through 4 = (1+1)·2; pin needs v ∈ [0,1] ∩ [1,2], v = 1; s = ∅: L′ = L | holds; matches Pins, pin; Helly applies to infinite families | none |
| 2.12(a) headline, `exists_selection` | I empty; Ω empty; cell count; coordinate instance; `simp` | range empty; Ω empty: hypothesis false; 2R keys·2R + R ≤ 5R² ≤ R⁵; #d·R⁵ ≤ R^(7+20T); (b) elaborates as instance; `simp` no progress | holds | none |
| 2.12 Checks, (c) | #I = 1, R = 16, T = 2, 1; #I = 100, R = 1600 | 16⁵·17² = 303,038,464; 16⁴⁷ ≈ 3.9·10⁵⁶; 16⁵·17 = 17,825,792; ≈ 7·10¹⁰⁵⁶ vs 1600⁴⁷ ≈ 3.9·10¹⁵⁰ | holds | none |
| 3.14(a) headline, `exists_responseTree` | k = 0; constant F ≡ L by `exact`; step | reach(r₀) ≥ r ≥ 3; constant tree fails for k ≥ 1 (goal left open); step uses (N+1)·S^(7+20T) ≤ S^(9+20T) | holds; matches tree | none |
| 3.15 schedule | sched(2,16); (b) chain | 30,265 ≤ 4,194,304; 2e² ≈ 14.78 < 1.25⁶⁴ ≈ 1.59·10⁶; 256 ≤ p⁸ at p ≥ 2; 352kt + 112k ≤ 464kt ≤ l | holds; matches schedule_ok, scheduled | none |
| 4.16 tickets | x = run_p(w); W < N; n cells | maps take −p, p − cp, p − c on run_p(A); holds(t) empty for #t = N > W; #z ≤ nN ≤ W | holds; matches realizes, honored, feasible; support as in the supplier | none |
| 4.17 shelf queue | plane stage 0; bare stage; f = id and constants | trim to 0 rows, queue(0) empty; z = 0 < rootCount⁰ = 1; std(n) ≤ capacity ≤ idx | holds; matches test₂, capacity_large, capacity_small, queue_hits | none |
| 4.19 trails | dial at (width, precision, ceiling); ν ≥ width | e = precision⁻², M = exp(precision) = ceiling, N = size²; reach·size ≤ width ≤ ν; bundle below size² ≤ N | holds; matches Trail, trail, first | none |
| 4.20 observer | one-point ledger; f = ρ + 5 at w₀ | x_f = −5; −5 ≤ −5(1+ρ⁻²) fails; on holds({a}) x_f = ρ ∈ (1, γ) as ρ ≥ 2, γ ≥ 2ρ | holds; matches residual, at_pin, observer | none |
| 4.21 readiness | break excluded by second trail of reserve 0; Check ρ = 10, values 9, 5 | u.eval = ρ − v_f = ω.eval on s′; 1 ≤ 5.05 holds, 5 ≤ 1.01 fails; residual 1 is not > 1 | route holds; Check's instance outside the hypothesis | C01 |
| Conventions, statuses | §1.1(c) product law, §1.8(d), §2.12(c) | Round.lean: reduce, step, many_rounds, obstruct; Picks.lean: compares, split, clip, contest, picks | sentence overclaims | C02 |

- Source locators checked against the text: OAI26BSD §3.3.2 (p. 45, line 2197), Definition 3.25, Theorem 3.26 with (3.9) and Lemma 3.27 (p. 46, lines 2203–2248), Brouwer and AP = BP (p. 47, line 2285), proof of Theorem 3.26 (pp. 49–50, lines 2363–2419); OAI26TSF Definition 7.5 and Theorem 7.6 (p. 130, lines 6434–6449), R_(j+1) = ⌊√R_j⌋ (p. 131, line 6466); BK22 §7.4, Theorem 7.1 (line 1098). All agree.
- OAI26lib at 25d68c0: 18 files read for the sample (Game, Flow, Bill, Certificate, Design, Panel, Energy, Scatter, Widths, Round, Pin, Picks, Tree, Schedule, Tickets, Trail, Observe of `EllipticRank/Particle`, and `RankCircuits/NSA/ShelfQueue.lean`); every declaration the fifteen sampled sections name is present and states what is claimed; none of the files has `sorry`, `axiom` or `native_decide`.
- Library declarations opened at the pins, 20, each in the file the README names: `Convex.helly_theorem_compact'` (Analysis/Convex/Radon.lean; needs `T2Space`, any index type), `eq_pos_convex_span_of_mem_convexHull`, `AffineIndependent.card_le_finrank_succ`, `Finset.prod_univ_sum`, `Fintype.piFinset`, `Equiv.prod_comp`, `ZMod`, `IsCompact.inter_right`, `IsCompact.image`, `isCompact_Icc` with the `Pi` instance, `ContinuousAffineMap`, `Finsupp`, `closedConvexHull`, `isClosed_closedConvexHull`, `convex_closedConvexHull`, `LinearMap.exists_leftInverse_of_injective`, `Real.add_one_le_exp`, `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`, `Nat.ceil`; Tau Ceti `TauCeti.exists_forall_dual_pos_iff` (Geometry/Convex/Cone/Alternative.lean). Neither library declares feasibility through n, a challenge game or a selection lemma.
- Cross-roadmap citations resolved: 33 supplier citations (table below), and the comparisons and consumers the README names; ConvexAnalysisAndDuality §1.5 is *Alternatives for convex sets* at the heads of the pull requests of SimultaneousFeasibilityOfPrices and its Part II, and Fourier–Motzkin elimination at the head of that of ActivationOfProjectedProductsPartII, which merges later and renumbers its addition.
- Automatic checks: all passed. Dependency check, rerun: `depcheck: 152 roadmaps, 793 edges, 0 problem(s)`. Section check, rerun: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 7c69287)` and `sections: 0 finding(s) against f69b32ec39c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. No change outside the folder. `metadata.toml`: `math.MG`, `core = true`.
- Elaboration: `lake env lean` on `Suggested.lean` gives three `sorry` warnings (lines 108, 149 and 229) and nothing else. Each `#check @` type was compared with its README statement, with no difference; `Deduces` and `FeasibleThrough` drop the instance binders, which their bodies do not use. Probes: one tactic closes none of the three theorems; 2.12(b) elaborates as an instance of `exists_selection` through the coordinate projections; "feasible through 0 iff Ω nonempty" is proved by `simp`.
- Filed text: 21 sections compared (board issue 41572, with its preamble and its paragraph on why it matters); departures: none. Filed §§9–14 and §§19–21 are carried as the coordinate forms and the collection's case, beside the general forms the roadmap adds; the filed citation of statement (2) of SimultaneousFeasibilityOfPrices's addition to ConvexAnalysisAndDuality follows that addition to its present id, ConvexAnalysisAndDuality §1.5, second statement.
- Duplication by object: "feasible through", "challenge game", "sparse obstruction", "shelf queue", "selection oracle", "product law" and "near-minimal" searched on main and at the open heads: no second owner (the selection oracle is cited by GlobalAndLocalRegisters as a consumer; the other hits are homonyms).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.10 | §4.10, accepted design | yes: (a) measures, bind, images, uniform laws; (e) the `Finsupp` reading | not on main, no open pull request |
| 1.6 | HyperfiniteLengthCategoriesPartII 4.10 | §4.10, design | yes: Cauchy–Schwarz E(fg)² ≤ E(f²)·E(g²) in (a) | as above |
| 2.11 | ConvexAnalysisAndDuality Layer 1 (alternatives for convex sets) | §1.5 at the heads of SimultaneousFeasibilityOfPrices and its Part II; main ends at §1.4 | yes: second statement, ι finite nonempty, K compact convex, no point with all coordinates ≤ 0 | ActivationOfProjectedProductsPartII's head gives §1.5 to another addition |
| 2.11 | HyperfiniteLengthCategoriesPartII 4.10 | §4.10, design | yes: (e) | |
| 4.16 | HyperfiniteLengthCategoriesPartV 1.1 | §1.1, design | yes: (a) worlds, readers, forms, support (normalised, positive on bounded readers) and its monotonicity | |
| 4.17 | HyperfiniteLengthCategories 1.1 | §1.1, design | yes: (a) trims, prefix; (c) budget, idx, tape bound, capture; (d) preorder | |
| 4.17 | HyperfiniteLengthCategories 1.3 | §1.3, design | yes: (a) most worlds, (b) stages, (c) rootCount, (d) bound on z, (e) upper bounds | |
| 4.17 | HyperfiniteLengthCategories 2.4 | §2.4, design | yes: (d) representation at a stage | |
| 4.17 | HyperfiniteLengthCategories 2.5 | §2.5, design | yes: transfer and ★ | |
| 4.17 | HyperfiniteLengthCategories 3.6 | §3.6, design | yes: (e) idx | |
| 4.17 | HyperfiniteLengthCategories 3.7 | §3.7, design | yes: (c) exp, log, ceilings | |
| 4.17 | HyperfiniteLengthCategories 3.8 | §3.8, design | yes: (a) horizonN | |
| 4.18 | HyperfiniteLengthCategories 1.1 | design | yes: alphabets, letters | |
| 4.18 | HyperfiniteLengthCategories 2.5 | design | yes | |
| 4.18 | HyperfiniteLengthCategories 3.7 | design | yes: (c) | |
| 4.18 | HyperfiniteLengthCategories 3.8 | design | yes: (a) | |
| 4.18 | HyperfiniteLengthCategories 4.13 | §4.13, design | yes: (b) std(n) ≤ idx, std(n) < horizonN | |
| 4.18 | HyperfiniteLengthCategoriesPartII 1.1 | §1.1, design | yes: (a) ≼_g | |
| 4.18 | HyperfiniteLengthCategoriesPartII 1.2 | §1.2, design | yes: (a) H > 0, 1 ≺ H | |
| 4.18 | HyperfiniteLengthCategoriesPartV 1.1 | design | yes: (b) fitting sets, (c) triple | |
| 4.18 | GlobalAndLocalRegisters §1.1 | open head | yes: (a) ℝ has every level ≥ 1; (b) multisets keep the level, sets and maps raise it by one | |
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

Downstream use: readiness 4.21(b) (cited as §21 by InterpolationAtRetainedPlaces Parts I–V, RestrictionToSynchronizedIntervalsPartVIII and ExistenceOfInitialSquares; GlobalAndLocalRegisters carries it as a field of an input), 8 clauses: internal types, ★, internal maps → HyperfiniteLengthCategories §§2.4, 2.5, 3.6(a); Read, menus, fitting → HyperfiniteLengthCategoriesPartV §1.1(b); triple, window, Wins → §1.1(c); observer with fullness True → §1.2(a); nearness → §1.2(b); specification, ready → §1.2(c)–(d); the observer → 4.20(c) from the trail of 4.19(c); answers → 3.14(b) transferred, 2.12(b). Not statable at the pins, as the docstring says: the universe exists only in designs.

Downstream use: selection lemma 2.12(a) (used by 3.13(c)), 7 clauses: desk → Mathlib `IsCompact`, `Convex`; ledger → `IsLedger` (2.9(a)); deduction, feasibility → `Deduces`, `FeasibleThrough`; queries → Mathlib `ContinuousAffineMap`; budget → `IsBudget` (1.2(a)); comparison cells → `comparisonCell`; conclusion → `exists_selection`. The coordinate form was written as an instance and elaborates with no further hypothesis.

Downstream use: two-stage transfer 4.17(d) (cited as §17(d) by VerticalFluxReductionPartII), 4 clauses: αˢ and representation → HyperfiniteLengthCategories §2.4(d); trims → §1.3(b); most index points → §1.3(a); transfer at a common upper bound → §§2.5, 1.3(e). Not statable at the pins.

Overlap check: read GlobalAndLocalRegisters, SamplingFromExpandingNets, PressureLawsAndTaggedPacketsPartII, SimultaneousFeasibilityOfPricesPartII, SamplingFromExpandingNetsPartII, FiniteLinearConstraintCertificates; nothing shared. GlobalAndLocalRegisters takes ready as a field of its inputs and assigns its proof to this roadmap.

Source independence: 11 passages compared with 4 sources, none shared beyond formulas and standard names. The largest share is OAI26lib, 24 of 54 locators. Contents compared with OAI26lib's Particle files: the sections follow the files in import order, which the *Needs:* lines force (1.1→…→1.8→2.12→3.13→3.14; 4.16–4.18→4.19→4.20→4.21) and the filed text prescribes; each layer's scope is the roadmap's own, with the general forms, §1.8(d) and §2.12(c) added: independent.

Research link: 2.12 is a quantitative form of the cost-comparison lemma behind the simultaneous selection theorems of OpenAI's 2026 manuscripts (OAI26BSD Lemma 3.27 and Theorem 3.26; OAI26TSF Theorem 7.6); its tools are Helly's and Carathéodory's theorems (Bárány–Kalai 2022, §1). Rests on the README and the sources read.

## Not verifiable

- OAI26lib was read as text at commit 25d68c0 and not built; that its declarations are closed terms rests on the absence of `sorry`, `axiom` and `native_decide` in the files read.
- The supplier sections of HyperfiniteLengthCategories and its Parts II and V were read in their accepted designs, as those roadmaps are neither on main nor in a pull request; their text may change before they merge.

## Source issues

- none

## For the human reviewers

- Licence: `Clock` (fields e, M, T, N, r) and `Pins` of `Suggested.lean` agree in name, binders and statement with `Clock` and `Pins` (over ℝ^X) of openai/math, lean/OAI/NumberTheory/EllipticRank/Particle/Clock.lean and Pin.lean; Apache-2.0 by the README's references.
- Licence: the README's sections follow those Particle files in import order (1.1 Basic, Thin, Joint … 4.21 Ready); the *Needs:* lines force this order and the filed text prescribes it.
