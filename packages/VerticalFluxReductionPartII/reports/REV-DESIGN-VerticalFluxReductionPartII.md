<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47347#issuecomment-8108620740 -->
Review (claude) of e009010

Verdict: accepted

**Source independence:** 17 passages compared with 3 sources (12 definitions with OAI26lib, 4 with OAI26TSF, 1 with OAI26BSD), none shared; largest share OAI26lib, 19 of 24 section locators; contents compared with OAI26lib: independent (the source is an unordered folder of Lean files; each section groups one to six of them, and the order of the sections is forced by the needs 2.4 → 3.9 → 3.10 → 3.11 → 4.12 → 5.18 and 4.13 → 4.14 → 4.15 → 4.17 → 5.19).

**Research link:** The headline targets are statements of the OpenAI Math Release formal library (OpenAI, 2026), through which its preprints on Tate–Shafarevich groups and on the Birch and Swinnerton-Dyer conjecture reach their results by the vertical flux reduction; the added lattice section generalises the uncrossing behind Harder–Narasimhan steps (SlopesOfHermitianVectorBundles §3.1). Rests on the README and OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: all three headlines and the central notions are in openai/math, lean/OAI (Flux/Target, Predict, Mesh, Band, read at commit 25d68c0), unrefereed. Field: mathematics. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. Every statement of the nineteen sections and of the planned addition to GraphConnectivityAndFlows was recomputed on instances (table below), the fifteen sampled sections were read against the formal library and the two manuscripts at their locators, every supplier section cited was opened, and the filed text is carried section by section with no departure. There are four small corrections and two format notes, none blocking; the package stage applies them.

## C01 — The Check "Bare objects of the trivial gauge" tests bareness on a gauge that is not the gauge of any mill

A reader takes the Check of 1.1 (third bullet, line 89, repeated in the Examples of Layer 1, line 138) as an instance of the definition, but bareness is defined for the height of a mill, and a mill has δ = res d and lip = res L (GlobalAndLocalRegisters §5.13(i)), where res d is a positive infinitesimal (GlobalAndLocalRegisters §2.5, Check "The discount") and, under a regime, lip ≥ tier_14. The trivial gauge of RestrictionSpacesOfStations §5.17 has δ = 0 and lip = 1, so it is the gauge of no mill. The mathematics of the Check is true (for ht = dim, ht(num X) = ht(den X) = 0 forces X = 0); only its label is off.

The smallest change: say "for a height equal to dim, as in the trivial gauge of RestrictionSpacesOfStations §5.17 (which is not the gauge of a mill)", in the Check and in the Examples line.

## C02 — The witness of (E1) in the Conventions names the index i = 14 for a bound that is (E1) at i = 19

In "Constants" (line 24) the witness reads "(E1) at i = 14, j = 21, k = 17 is the bound Ej_14^n·Ej_19/Ej_21 ≤ Ej_19^(n+1)/Ej_21". (E1) at i = 14 bounds Ej_14^n/Ej_21; the displayed quantity has the extra factor Ej_19, and it is tiny because Ej_14^n·Ej_19 ≤ Ej_19^(n+1) and (E1) holds at i = 19, j = 21. The use in 3.11(b) is correct as computed there. Write "(E1) at i = 19, j = 21, k = 17, after Ej_14 ≤ Ej_19".

## C03 — The locator of 2.7 names a declaration `wirePow` that the cited file does not have

The locator line of 2.7 (line 249) lists wirePow under F/Noise.lean. The file at the cited commit declares `wirePowΩ` (OAI26lib, Flux/Noise.lean, the abbreviation before noiseBudget) and no wirePow, so a reader who searches the name finds nothing. Write wirePowΩ. The other declaration names of the locator lines (more than 400, in the 41 files read) were found in their files.

## C04 — The Lean statements the Conventions plan are auxiliary computations, not the roadmap's headline theorems

"Formal statements" (line 58) plans to state in the Lean file the sheared-image identity 2.6(c), graph travel 4.13(f) and the tick mesh 5.19(f), beside the signed shift system of 4.15. The three headline theorems are rightly named as not statable at the pins (no length category, mill or pool is in the pinned Mathlib or Tau Ceti). But 5.19(f) is arithmetic on two natural numbers and real scalars, and 2.6(c) and 4.13(f) follow from `Submodule.finrank_sup_add_finrank_inf_eq` and `LinearMap.finrank_range_add_finrank_ker` in a few lines; statements of this kind are what the review of a package reports as padding (a theorem on free variables whose conclusion is algebra on its hypotheses is not a headline). The README keeps all three clauses as targets, which is right.

The smallest change at the package stage: keep in the Lean file at most the signed shift system of 4.15(a)–(b) (a structure with real data on `ZMod 2` and the theorem that the laws hold), let the module docstring name the three headlines as not statable, and adjust this sentence of the Conventions to match.

## N01 — A second planned addition to the same layer of GraphConnectivityAndFlows expects the same free id

The target of RestrictionToSynchronizedIntervals plans its own section ("Monotone minimisers") at the end of Layer 4 of GraphConnectivityAndFlows, where §4.5 is the next free id for both. The second to merge renumbers its addition and its citations; nothing else follows.

## N02 — The title of the Check of 1.3 says the opposite of what the Check shows

"Answers are not empty" (line 130) shows that the degenerate sector (⊥, ⊥) satisfies every clause but 1 ≤ dim obj(s), that is, which clause keeps an answer from being trivial. A title such as "The degenerate sector is excluded by the dimension clause" would match the Examples line of the layer.

## Questions for the author

- none

## Verified sound

**Automatic checks.** The dependency check, with the roadmap placed after InterpolationAtRetainedPlaces: `depcheck: 169 roadmaps, 968 edges, 0 problem(s)`; no UPWARD or CYCLE line. The section check prints no CYCLE, HELD, NO-NEEDS or UNSECTIONED line; its 130 lines are all `UNRESOLVED: … no roadmap has that name`, for HyperfiniteLengthCategories (21), its Parts II (44), III (37), V (3), VI (1), VerticalFluxReduction (22) and SimultaneousArithmeticRealization (2). See "Not verifiable" for why they are set aside.

**Sources (step 2).** OAI26TSF: Definitions 10.2, 10.3, 10.4 and §10.1.2 on printed p. 273 (OAI26TSF lines 13603–13636), "Estimating height by optimization" and Theorem 10.7 on p. 274 (lines 13639, 13687), §10.1.3 on p. 275 (line 13694), §§12.1, 12.1.1 on p. 328 (lines 16323, 16329), Theorem 12.3 on p. 329 (line 16396), §12.2 on p. 330 (line 16454), the two named paragraphs on p. 331 (lines 16476, 16505), Definition 12.5 on p. 333 (line 16565), Proposition 18.3 on p. 477 (line 23822, with the bound 3000 at line 23850), Theorem 18.5 on p. 484 (line 24156); running heads read on each page. OAI26BSD: Theorem 3.65 on p. 88 (line 4317), its proof citing Theorem 18.5 (line 4341). The differences the README states were checked where sampled: δ = 1/E_15 (line 13623), the tolerance 1/E_34 (line 13690), the functor of Theorem 12.3 (lines 16398–16402). OAI26lib, read at commit 25d68c0 file by file: Request (Regime with its five fields, Bare, Clean, charge, tubePow, probe, fee, Request, Sync, Good, total, and the 24 fields of Valid, each matched to a clause of 1.2(a)), Target (Setup with nine fields, Answer, Theorem: OAI26lib lines 26–61), Master (score, Sandwich), Quote (Cert, Posted), Stamp (dim_throw, ink, Aware), Paint, Noise, Shade, Approve, Seat (Job, Seat, Moves), Moves, Score, Split, Packing, Embed, Slots, Price, Security (deficit = tier 21·charge + 2·lip·tier 20·leaks, security, Safe), Bounds, Menu (B, D), Rated, Cap, Potential (left, right, Peak), Peak (cross, mass_tilt), Fold, Offer, Fill, Board (Solo), Layout (tariff, layout), Sweep (the structure, orbit, board), StrongSat (tinyHorizon, strong_sat), Tiny (tiny_of_cloud), Atlas (Browsable, choose), Band (Guarded, Band, Anchored, Peak.anchor, credit, select, chain), Mesh (tick, with EjN 6 and EjN 9 clips). Every declaration name the sampled locator lines give was found in its file except the one of C03. The design flagged no locator as unverified.

**Adversarial pass (step 3).** Values computed by me.

| statement | instance | computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(d) price | Y = ⊥ | charge(pull ⊥) − charge(pull ⊥) − rate·0 = 0 | holds | none |
| 1.2 Check, ends | V bare | charge(⊥) = tier_12·ht(den V) = 0; spill(f, ⊤) = D(f⊤, ⊤) = 0 | holds | none |
| 1.3(a) Answer | s = (⊥, ⊥) | gains 0 ≤ 0, dim obj(s) = 0 < 1 | excluded by one clause | N02 |
| 1.1 Check, trivial gauge | ht = dim, δ = 0, lip = 1 | bare ⇒ X = 0; but a mill has δ = res d > 0 | true, not a mill | C01 |
| 2.4(b) injective clean f | U = ⊤, V = f(U′) | charge(U′) + charge(f⊤) ≤ 0 + charge(fU′) | equality holds | none |
| 2.4(d) | w = 0; w = dim, c = 1; c = 0 | all clauses trivial; dim U − dim V ≤ D(U, V); fails at (⊤, ⊥) | holds | none |
| 2.6(a) sheared image | general, F = f(ker(N, g)) | both sides 2·dim(U ⊔ F) + 2·dim g(N) | holds | none |
| 2.6(a) | U = 0, N = K, f = id, g = 0 / g = id | 2·1 = 1 + 0 + 0 + 1; 2·1 = 0 + 0 + 1 + 1 | holds | none |
| 2.6(b) ink | blank g | bscore = −lip·dim U − 2·lip·echo − ρ·ht U; at ⊥: −2·lip·echo | res ink formula holds | none |
| 2.7(c) | N = ⊥, bare X | v ≥ 0 and v ≤ charge ⊥ = 0 | v = 0 | none |
| 2.8 | U = yield d; lower W | res a ≤ (1 + δ)·ht + 0; ht(yield) ≤ ht W + lip·travel ≤ res a | holds | none |
| 3.9 act | F = [[0, 1], [0, 0]] | (x₁, 0); VerticalFluxReduction §1.1(d): eval_i(act F x) = Σ_j F(i, j) x_j | orientation agrees | none |
| 3.10 score | v = ρ·dim; v = −dim² | equality by splice; −2 ≤ −4 false | as stated | none |
| 3.11(a) test cut | tube_a surjective | tc_b(fU ⊔ V) = g(tc_a U) ⊔ tc_b V, by lifting u = tube_a(y) | holds | none |
| 3.11(b) security | security ≤ Ej_14^n | charge ≤ Ej_14^n·Ej_19/Ej_21; leak ≤ Ej_14^n·Ej_19/(2·Ej_14·Ej_20) | EjS_17-tiny by (E1) at 19 | C02 |
| 3.11(c) | constant page | denom = tier_19·target_j, pr = price_j/target_j | holds | none |
| 4.12(c) two-tilt splice | general | bracket mass y + tl(fx, y) − mass(fx ⊔ y) = 0 | reduces to splice at t | none |
| 4.12 chain Check | μ = 0, 1, 2; w = 0, 3/2, 2 | t = 0: 0, 3/2, 2; t = 1: 0, 1/2, 0; t = 2: 0, −1/2, −2 | maximisers x₂, x₁, x₀ | none |
| 4.12(e) | x = ⊤, t = 1/10 | (1/10)·2·dim = dim/5 against dim/1000 | ⊤ not a peak | none |
| 4.13(c) | f = id on K; swap on K²; g = 0; f = 0 | 1 = 1, 2 = 2; 4 = 2·1 + 2; 1 = 0 + 1; 1 ≠ 2 without surjectivity | holds | none |
| 4.14(b) | three lines in a plane | 1 + 1 < 2 + 2 | submodular, not modular | none |
| 4.15(b) braid law | general; a = (0,0,1,0), g = (0,0,0,1) | value at i: [g_b + σ(g)·i] + [a_b + σ(a)·(i + π(g))]; braid = (1,1,1,1), mute at i = 0 | law holds; without the term i = 1 | none |
| 4.15(c) | 2x = 0 on V, I a point | swings are identities, diagonal fixed | doubling needed | none |
| 4.17(a) | U ≤ V; general | free = left + right; defect = sf(U⊓V) + sf(U⊔V) − sf U − sf V ≥ 0 | holds | none |
| 4.17(b) expansion | general | coefficients (lip·ρ/denom − 1), (lip·σ/denom − τ), (lip·ω/denom − τ − rate/denom) | identity holds | none |
| 4.17(c) constants | HyperfiniteLengthCategoriesPartII §5.14 | Ejbits_30 = Qbits_K^31 < Q_0; 1 ≺_(Q_(K−1)) Slack_i; Slack_0 = Ej_0 = Q_K | as used | none |
| 5.18(c) credit | ⊤ at 0; u = 1/10; u = 1/5; uniform | 0.75; 0.20775; 0.403375; 0.40875 (× dim V) | holds | none |
| 5.18(d) gain | credit drop | left_t(x.lo) − left_t(s.lo) > (mass x − mass s)/8 + (u − t)(2·dim V − dim s.lo) | margin dim V/(20·tier_6) | none |
| 5.18(b) anchor | w ≥ x | tl(y, w) = tl(w, y) + mass y − mass w | holds | none |
| 5.19(f) mesh | N = M = 1; no clip | 0, 1/20, 1/10, 3/20; j-steps 1/10, 1/20, 3/20, 1/10; tick(3, 0) = 3/10 | holds | none |
| 5.19(c) quiet | N = EjN_9 | N·drop ≤ mass x_0 − mass x_N ≤ 2·dim V | EjS_8-tiny | none |
| 4.16 Check | rootCount | horizonCount(0) = horizonCount(1) = 3; rootCount(0) = 3, rootCount(1) = 1 (HyperfiniteLengthCategories §1.3, Checks) | agrees | none |
| Addition (i) | general | LHS = w_t(a) + w_t(b) + (t − s)μ(a ⊔ b) ≤ RHS by supermodularity of w_t | holds | none |
| Addition (ii), Check 1 | chain, s = 0, t = 1, ε = ε′ = 1/2 | (t − s)(μ(2) − μ(1)) = 1 = ε + ε′ | attained | none |
| Addition (ii′), Check 3 | K = ℚ, J = ℤ, t = 1/2 | w_(1/2) = 0, 1, 1; product 1/2 ∉ ℤ | convexity needed | none |
| Addition (iii) | ε = ε′ = 0, μ strict | μ(a ⊔ b) = μ(b) ⇒ a ≤ b; constant μ fails | holds | none |

**Library declarations opened at the pins.** `convexHull_min` (Mathlib/Analysis/Convex/Hull.lean); `Submodule.finrank_sup_add_finrank_inf_eq` and `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean); `LinearMap.graph` (Mathlib/LinearAlgebra/Prod.lean); `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`, `TauCeti.IsSubmodular.isSublattice_minimizers` (TauCeti/Order/Lattice/Submodular.lean; the last with order-preserving and order-reflecting addition, as the contract says); `TauCeti.RankDegree` (TauCeti/Order/HarderNarasimhan/Basic.lean: natural-number rank, strictly monotone and modular). The pinned Tau Ceti has no length category, mill, pool or hyperfinite index type, so the three headlines are not statable. Elaboration: not available in this lane; nothing was elaborated.

**Suppliers (steps 4 and 5).** Every supplier section cited (some 85 distinct ids) was found under the cited id: in the open texts of ExtractionOfGaussianFlags (§§1.1, 2.3, 2.6, 2.8, 2.9, 3.12), its Part VI (§5.17), GlobalAndLocalRegisters (§§1.3, 2.5, 3.7–3.9, 4.11, 5.13), InterpolationAtRetainedPlaces (§§1.2, 5.17, 6.20, 6.21), SimultaneousFeasibilityOfPrices (§§1.1, 1.4–1.7), RestrictionSpacesOfStations (§§1.3, 4.15, 5.17), SimultaneousNearMinimizers (§4.17), ObstructionToMixingPartII (§1.1), ObstructionToMixingPartIII (§§1.3, 4.13, 6.21), ActivationOfProjectedProductsPartII (§4.14), SamplingFromExpandingNets (§§1.5, 1.6), NonstandardExtensionsAndTransfer (§4.8); in the board designs of HyperfiniteLengthCategories (13 sections), Part II (7), Part III (12), Part V (4), Part VI (1) and VerticalFluxReduction (§§1.1, 2.3–2.6, 3.7, 4.8, 4.12); and on main in GraphConnectivityAndFlows §4.1, ComparisonSortingAndSelection §4.1 and SlopesOfHermitianVectorBundles §3.1. Read for content: VerticalFluxReduction §§1.1(c)–(d), 2.4(a)–(c), 2.5(a), 2.6(a) (the weight inequality is stated for every weight, as 2.4(d) needs); HyperfiniteLengthCategoriesPartII §5.14(b), (d), (e), (f); HyperfiniteLengthCategoriesPartIII §4.17(a)–(c); GlobalAndLocalRegisters §§2.5 and 5.13(i)–(vi) (zone(x) is what the library calls the ingot; the cash clause carries 1 + δ); InterpolationAtRetainedPlaces §6.21 (yield, Prediction, Ω small for a pool); RestrictionSpacesOfStations §5.17(b) and its trivial gauge; SlopesOfHermitianVectorBundles §3.1 (the largest maximiser is non-increasing in θ). No citation is upward, none is to a roadmap on the list of roadmaps never cited as suppliers, and no `*Needs:*` line uses a shorthand or an unsigned list.

**The planned addition.** `tilted-maximisers` is declared in the plan, needed by 4.12 alone, with supplier GraphConnectivityAndFlows (on main, not completed) and the layer "Layer 4: the structure of minimum cuts", which main has with sections 4.1–4.4; §4.5 is free and the supplier's README cites no §4.5. The statement is at the generality of a lattice and an ordered field or ring, not of sectors; nothing on main, in the open roadmaps or in the pinned libraries states maximisers up to an error at two tilts or invariant minimisers (searched by object: supermodular with a parameter, ε-maximiser, tilt). The README lists it under its supplier as a section the roadmap adds, with route, needs and four Checks, all recomputed above.

Overlap check: read GlobalAndLocalRegisters, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, InterpolationAtRetainedPlaces, ExtractionOfGaussianFlagsPartVI; nothing shared (requests, regimes, charge, berths, scores, sweeps, signed shift systems, tinyHorizon, browsable types and page bands occur in no other roadmap; Prediction(m, r) is defined by InterpolationAtRetainedPlaces §6.21 and proved here, as both texts say).

**Downstream use (step 7).**

- Downstream use: the flux theorem 1.3(b), 11 clauses: input → GlobalAndLocalRegisters §2.5; mill → GlobalAndLocalRegisters §5.13; pool, Prediction → InterpolationAtRetainedPlaces §6.21; regime → 1.1(a); request, price, synchronized → 1.1(c)–(d); valid → 1.2(a); setup → 1.2(b) with SimultaneousArithmeticRealization §§1.1–1.2, ObstructionToMixingPartII §1.1, ObstructionToMixingPartIII §6.21; template → ExtractionOfGaussianFlags §2.9(a); sector, obj, up → HyperfiniteLengthCategoriesPartVI §4.14; Answer → 1.3(a).
- Downstream use: the band theorem 5.19(e), 7 clauses: job → 3.9(a); test page → 3.11(c); peak and pot_t → 4.12(a)–(b); mass, tl → VerticalFluxReduction §2.5(a); move → 3.9(c); tier_6, EjS_8, EjS_10 → HyperfiniteLengthCategoriesPartII §5.14; page band → 5.18(a).
- Downstream use: the prediction of heights 2.8, 4 clauses: input, mill, pool as above; yield and Prediction → InterpolationAtRetainedPlaces §6.21.

None is statable at the pins; the README says so and names the carriers.

**Copyright (step 8).** The definitions and statements are in the README's own words; the library's docstrings are one-line labels and none is reproduced; the manuscript comparisons paraphrase.

Source independence: 17 passages compared with 3 sources (12 definitions with OAI26lib, 4 with OAI26TSF, 1 with OAI26BSD), none shared; largest share OAI26lib, 19 of 24 section locators; contents compared with OAI26lib: independent (the source is an unordered folder of Lean files; each section groups one to six of them, and the order of the sections is forced by the needs 2.4 → 3.9 → 3.10 → 3.11 → 4.12 → 5.18 and 4.13 → 4.14 → 4.15 → 4.17 → 5.19).

Research link: The headline targets are statements of the OpenAI Math Release formal library (OpenAI, 2026), through which its preprints on Tate–Shafarevich groups and on the Birch and Swinnerton-Dyer conjecture reach their results by the vertical flux reduction; the added lattice section generalises the uncrossing behind Harder–Narasimhan steps (SlopesOfHermitianVectorBundles §3.1). Rests on the README and OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: all three headlines and the central notions are in openai/math, lean/OAI (Flux/Target, Predict, Mesh, Band, read at commit 25d68c0), unrefereed. Field: mathematics. No cited author matches the pull request's author.

**Fidelity (step 9).** Each of the filed §§1–19 of board issue 42192 was set beside sections 1.1–5.19: every clause, constant and quantifier is carried; the renamings (keepers for guards, test pages for menus, berths for seats, page bands for bands, signed shift systems for rotors, and the others of the table in the Conventions) each give the library's name once; the statuses T1, T2, "stated here" and "proved in the collection's Lean development" are as filed; the citations follow the family's §N to the id k.N of each supplier; the filed addition to GraphConnectivityAndFlows §4.1 is carried as the planned §4.5 with clauses (i)–(iv) as filed, (ii′) and (v) added beside them; the end goal of the filed "Why it matters" opens the Summary.

Filed text: 19 sections compared; departures: none

## Not verifiable

- SimultaneousArithmeticRealization §§1.1 and 1.2 (cited in 1.2(b), as the filed text cites its §§1–2): the roadmap is a board package with a target and no design, absent from the merge order, so no heading could be opened. Its filed text puts §§1 and 2 (environments and stocks; signed cell tables, scalars, readiness) in its Layer 1, which is what the ids 1.1 and 1.2 expect. The package stage should resolve the two ids once that design exists.
- VerticalFluxReductionPartIII §18, RestrictionToSynchronizedIntervals and its Part II (consumers only): board packages with targets and no design; their targets name this roadmap's §3(b), §12 and the addition, as the README says.
- OAI26lib files not read: Flux/Offers (network error on fetch; cited in the sampled 4.13), and Clean, Wheel, Fixed, Free, Tilt, Main (sections outside the sample or named only). Their declaration names were not checked.
- The claim that the formal proofs of the three end goals apply the reduction was not checked against the formal library; it is carried from the filed text.
- Automatic checks set aside as false positives: the 130 `UNRESOLVED: … no roadmap has that name` lines of the section check. The seven roadmaps named are board packages (six with designs, read above; six in the merge order before this roadmap), which that check does not read; every cited id of the six was found in its design by hand.

## Source issues

- none

## For the human reviewers

- Licence: all three sources are files of the GitHub repository openai/math (Apache-2.0, per the manifest's version notes), recorded with licence class author-page for the corporate author OpenAI; `packages/VerticalFluxReductionPartII/sources.toml`.
- Licence: the Lean file the Conventions plan for 4.15(a)–(b) would restate the signed shift system that Flux/Rotor.lean of openai/math declares (Rotor, BitRotor); no Lean file exists yet; `packages/VerticalFluxReductionPartII/design/README.md` line 58.
- Not tested: OAI26lib, the source with the largest share of the locators, was read for 41 of its 48 cited files; the seven listed under "Not verifiable" were not compared for wording.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e009010ac3ee4a2f484668d08b42e237dd21ab33", "job": "REV-DESIGN-VerticalFluxReductionPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
