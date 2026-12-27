# Report: PKG-VerticalFluxReductionPartII

The package is `packages/VerticalFluxReductionPartII/README.md`, `Suggested.lean`, `metadata.toml`, `sources.toml` (unchanged), `additions.json` and `additions/tilted-maximisers.md`. The accepted design (`design/README.md`, `design/plan.json`) and its review (`reports/REV-DESIGN-VerticalFluxReductionPartII.md`, accepted, 0 findings, four small corrections and two notes) are the inputs. `design/plan.json` is unchanged: its one `gaps` entry is realised as a supplier addition.

## What the package contains

- **README.** 5 layers, 19 sections 1.1–5.19 (ids k.n = filed §n, every clause letter kept), every target, Check and worked example of the design. The overview opens with the end goals (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) reached through VerticalFluxReductionPartIII; the layer guide stands under `## How to read the build`; Scope, supplier contracts and References come last.
- **Supplier addition.** GraphConnectivityAndFlows `### 4.5 Tilted maximisers of a supermodular function; invariant minimisers`, at the end of its Layer 4 (after `### 4.4`, before `### Examples`), written in that roadmap's style (backticked formulas, a Route paragraph, "The targets of this section", a *Needs:* line, `**Checks.**` bullets). Cited from this README as `GraphConnectivityAndFlows §4.5` in the routes of 4.12 and 4.14, in the Dependencies of Layer 4 and in the supplier contracts, and as "GraphConnectivityAndFlows Layer 4 (its section on tilted maximisers of a supermodular function and invariant minimisers)" on the *Needs:* line of 4.12 (see "Section check" for why).
- **Suggested.lean** declares nothing: no headline is statable at the pins. One import, `Mathlib.Analysis.Real.Hyperreal` (the gate refuses a module file with no import; the docstring says why `Hyperreal` does not give the carriers).
- **metadata.toml:** `topic = "math.RA"`, `core = true`, as VerticalFluxReduction's package has it (algebra: lattices of subobjects, scores along moves).

## Headline theorems

| Headline | Section | Stated at the pins? | What it lacks |
| --- | --- | --- | --- |
| The flux theorem: (P) prediction of heights for every input, mill and pool; (A) under a regime, an answer for every template of every valid request with a setup | 1.3(b) | not statable | the bounded universe, transfer, legality (HyperfiniteLengthCategories), scales and R_G (Part II), length categories, subobjects, weights (Part III), sectors (Part VI), inputs and mills (GlobalAndLocalRegisters), pools and paints (InterpolationAtRetainedPlaces), stocks, actions, the veto (SimultaneousArithmeticRealization, ObstructionToMixingPartII/III), templates (ExtractionOfGaussianFlags) |
| The prediction of heights | 2.8 | not statable | mills with heights, pools, paints and yields, internal predictors, R_G |
| Peaks at every tilt chosen jointly (the quiver) | 4.17(c) | not statable | jobs, berths, moves, scores, test pages, tilted potentials, the tiny horizon, legality |
| The band theorem | 5.19(e) | not statable | the carriers of 4.17(c), anchors, credit, the mesh of tilts |

The module docstring names each with these carriers. The clauses statable against Mathlib (2.6(c), 4.13(f), 4.15(b), 5.19(f)) are lemmas and computations used by the routes, not headlines, and stay README targets (review note C04, applied: the design had planned to state them in Lean). No `#check @name` pass was needed: the file has no declaration.

## Elaboration

`lake env lean packages/VerticalFluxReductionPartII/Suggested.lean`, run from the content checkout: exit 0, **0 `sorry` warnings, no other message** (4 s).

## What the README could not support

Nothing of the design was dropped. The four headlines are not statable at the pins (above). The supplier unit has no Lean declaration: GraphConnectivityAndFlows's `Suggested.lean` states only headline theorems the pinned libraries do not prove, its Layer 4 sections carry no signature there, and the clauses of §4.5 are inequalities obtained by adding hypotheses (algebra on its hypotheses over an arbitrary lattice, which the brief's Lean rules do not count as a headline).

## Review notes applied

| Note | What was done |
| --- | --- |
| C01 (trivial gauge is no mill's gauge) | Check of 1.1 retitled "Bare objects for the height dim" and says the trivial gauge is not the gauge of a mill (a mill has δ = res(1/l), lip = res L, GlobalAndLocalRegisters §5.13(i)); the Examples line of Layer 1 likewise; the Dependencies of Layer 1 note the Check-only uses (RestrictionSpacesOfStations §5.17, HyperfiniteLengthCategoriesPartIII §2.7(b)). |
| C02 (witness index) | Conventions, Constants: "the bound Ej_14^n·Ej_19/Ej_21 of 3.11(b) is at most Ej_19^(n+1)/Ej_21, after Ej_14 ≤ Ej_19, and (E1) at i = 19, j = 21, k = 17 makes it EjS_17-tiny". |
| C03 (`wirePow`) | Locator of 2.7 reads wirePowΩ. All 484 declaration names of the locator lines were then checked against the cached files of OAI26lib at commit 25d68c0, including the seven files the review did not read (Offers, Clean, Wheel, Fixed, Free, Tilt, Main): 0 missing. |
| C04 (Lean file) | Suggested.lean states nothing; the Conventions' "Formal statements" says so and names the four headlines. |
| N01 (two adders of GraphConnectivityAndFlows §4.5) | RestrictionToSynchronizedIntervals's accepted design plans its own section "Monotone minimisers" at the end of the same layer, expecting §4.5. The second to merge renumbers its addition and its citations. §4.5 is the id main's Layer 4 takes now (`package_problems` accepts it). |
| N02 (Check title) | The Check of 1.3 is titled "The degenerate sector is excluded by the dimension clause". |

## Other corrections

- **Board-only suppliers on *Needs:* lines.** HyperfiniteLengthCategories and its Parts II, III, V and VI, VerticalFluxReduction (its package is board PR #46581, head 9405f48, same ids) and SimultaneousArithmeticRealization (three design submissions, none accepted; not in the merge order) have no content pull request, so a signed id of theirs on a *Needs:* line is `UNRESOLVED … no roadmap has that name` (control below). As VerticalFluxReduction's own package and ExtractionOfGaussianFlags do, each *Needs:* line now cites the open-PR suppliers, Mathlib and this roadmap's sections directly and names these seven roadmaps in a closing clause pointing to the layer's `### Dependencies`, which keeps their signed ids section by section. A convention in the Conventions says so. Once these roadmaps have content pull requests, the ids return to the *Needs:* lines.
- **Accept.** The coupon is SimultaneousFeasibilityOfPrices §1.6(b), its predicate `accept` is the palette's, §1.6(c): 2.5(a) now cites §1.6(b)–(c).
- **The addition's text** moved out of `## Exact supplier contracts` into the unit; the contract now lists what is used (clauses (i), (ii′) in 4.12, (iv) compared in 4.14) and the instantiation (K = R_G, sectors, w = pot_0, μ = mass, J the EjS_10-tiny elements). The comparisons (GraphConnectivityAndFlows §4.1, SlopesOfHermitianVectorBundles §3.1, `TauCeti.RankDegree`) moved to Scope and ownership. The design's sentence naming RestrictionToSynchronizedIntervals's neighbouring section was removed from the README (it describes a text that is not on main).
- **Downstream consumers.** RestrictionToSynchronizedIntervals was removed: its accepted design does not cite this roadmap (only its filed text lists "VerticalFluxReductionPartII §12" among works cited), and it is earlier in the merge order. RestrictionToSynchronizedIntervalsPartII's line now says what its target says: it names the flux theorem among the hypotheses of the arrangement (in its Scope only). The line "Through GraphConnectivityAndFlows §4.5, every later use …" was removed (it names no consumer).
- **Summary wording.** "supplies" became "gives" on the line naming VerticalFluxReductionPartIII (a later roadmap): the dependency tool reads every roadmap name on a line containing "suppl" as a supplier edge. The overview was shortened to 620 words (the guide stands under "How to read the build").
- **From Tau Ceti.** The design listed `TauCeti.IsSubmodular` and its two lemmas as used by "the section this roadmap adds"; they are used by the unit, not by this roadmap's sections. The contract now says no Tau Ceti declaration is used here and names `TauCeti.RankDegree` as compared; the unit's *Needs:* line cites the three submodularity declarations.

## Notions moved down from later roadmaps

None. VerticalFluxReductionPartIII (a board target, later) is named in prose only: the status of 1.3(b), Conventions, Downstream consumers, Scope.

## Duplication sweep

By object, with `roadmaps grep -i --readme-only` over main and the 547 open roadmap pull requests at their heads (index of 2026-12-27T02:10Z), and in the pinned libraries:

- `tiny horizon|tinyHorizon`, `browsable`, `supermodular function minus|order across tilts`, `invariant minimi`, `page band|guarded sector`, `sheared image|throw(u, n)`, `graph travel`: no match.
- `tilted maximi|approximate maximi|ε-maximiser`: only the consistency of approximate maximisers of statistical criteria (MathematicalStatisticsAsymptotic, SpatialPointPatternStatistics on main), another object.
- `signed shift`: homonyms only (signed shifts of Nahm-type sums in HabiroNahmSeries, CrystallineCohomology, DeformationAndDerivedPatchingAlgebra, …); the signed shift system of 4.15 is not there.
- `clean map|bare object`: homonyms (clean maps of cube complexes, RightAngledArtinGroupsAndSpecialCubeComplexes; BasedRingsAndFusionGradings; SheafConvolutionOnAbelianVarieties).
- Pinned libraries: Tau Ceti has submodular functions with the sublattice of minimisers (`TauCeti/Order/Lattice/Submodular.lean`: `TauCeti.IsSubmodular`, `isMinOn_sup_inf`, `isSublattice_minimizers`, the exact one-tilt case, cited by the unit) and Harder–Narasimhan theory for a strictly monotone modular ℕ-rank (`TauCeti.RankDegree`, compared); neither states approximate maximisers at two tilts, a convex-subgroup error or invariant minimisers. Mathlib has the linear-algebra identities used by 2.6(c) and 4.13(f) (cited).

**Removals:** none. No statement of the design is stated elsewhere.

## Ownership against open work

The sibling checkouts named in `scratch/open-pull-requests.md` were searched through `roadmaps grep` (above) and `roadmaps show` of every supplier. The design's checks of possible second owners still hold at the current heads: ObstructionToMixingPartIII §1.3 "The rotor" is another object (named apart in the Conventions table); ObstructionToMixingPartII §§0.23–0.24 restate the stock, table, scalar and Ready objects that its §0.23 says belong with SimultaneousArithmeticRealization Layer 1, and this roadmap cites SimultaneousArithmeticRealization §§1.1 and 1.2 as filed (ObstructionToMixingPartIII does the same, in the same unsigned form on its *Needs:* lines); NonstandardExtensionsAndTransfer §4.8 and HyperfiniteLengthCategories §4.13 (saturation) and ComparisonSortingAndSelection §4.1 (comparator networks) are compared. This roadmap owns sections 1.1–5.19 because nothing else states requests, charge with clean maps, bids and tenders, berths and scores, tilted potentials, trays, sweeps, signed shift systems, tiny-horizon saturation, invoices or page bands. No declaration of `Suggested.lean` exists, so no name collides.

## Overlap with open pull requests

`scratch/overlaps.md`: no open pull request changes this roadmap; no cited id is dropped; no id is defined only by an open revision. GraphConnectivityAndFlows is also changed by #6810, whose README is identical to main's (diff empty), so Layer 4 ends at §4.4 there too. The heads of ObstructionToMixingPartII (#9331, now d6a9503) and InterpolationAtRetainedPlaces (#9373, now 88480e4) moved since the design; every id cited from them was re-checked at the new heads (table below).

## Supplier citations

Every id cited from another roadmap was checked against its current text with a scratch script (`citecheck.py`, heading ids and bold labels): **0 missing**. Content was read where the use depends on it.

| supplier (where read) | ids cited | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| GlobalAndLocalRegisters (#9167) | §§1.3, 2.5, 3.7, 3.8, 3.9, 4.11, 5.13 | yes | yes | frames, inputs, registers, bundles with cap/cost/reader, depth completeness, the mill with (i)–(vi) |
| InterpolationAtRetainedPlaces (#9373) | §§1.2, 5.17 (homonyms), 6.20, 6.21 | yes | yes | RichAt; pools, paints, yields, Prediction(m, r) |
| SimultaneousFeasibilityOfPrices (#8975) | §§1.1, 1.4–1.7 | yes | yes | scale with L, M, G, dust (1.5); coupons and accept (1.6(b)–(c)); blanket 1.7(b), prices with convex hull 1.7(c) |
| ObstructionToMixingPartII (#9331) | §1.1 | yes | yes | actions with scalar and gate |
| ObstructionToMixingPartIII (#9311) | §6.21 (and §§1.3, 4.13 as homonyms) | yes | yes | Veto(L, e, S), scales ≥ EjS_2 |
| ActivationOfProjectedProductsPartII (#8982) | §4.14 | yes | yes | activation problems and certificates |
| SamplingFromExpandingNets (#9158) | §1.6 (and §1.5 as homonym) | yes | yes | nets, expansion, ports |
| RestrictionSpacesOfStations (#9131) | §5.17 (and §§1.3, 4.15 as homonyms) | yes | yes | gauges: ht a weight with the Lipschitz bound |
| SimultaneousNearMinimizers (#9204) | §4.17 | yes | yes | the shelf queue, capacity, capture |
| ExtractionOfGaussianFlags (#9330) | §§1.1, 2.8, 2.9 (and §§2.3, 2.6, 3.12 as homonyms) | yes | yes | powers and the exchange; the extraction theorem (prose); templates |
| ExtractionOfGaussianFlagsPartVI (#9390) | §5.17 | yes | prose only | proof of the extraction theorem |
| NonstandardExtensionsAndTransfer (#8484) | §4.8 | yes | comparison | saturation along good ultrafilters |
| GraphConnectivityAndFlows (main) | §4.1; §4.5 added | yes; added | yes | submodularity, sublattice of minimisers |
| ComparisonSortingAndSelection (main) | §4.1 | yes | comparison | comparator networks |
| SlopesOfHermitianVectorBundles (main) | §3.1 | yes | comparison | largest maximiser of deĝ − θ·dim non-increasing in θ (read) |
| HyperfiniteLengthCategories (board design) | §§1.1–1.3, 2.4, 2.5, 3.6–3.8, 4.9–4.13 | yes | yes | |
| HyperfiniteLengthCategoriesPartII (board design) | §§1.2, 2.6, 2.7, 3.8, 4.12, 4.13, 5.14 | yes | yes | R_G an ordered field (2.6(a)); 5.14(b), (d), (e), (f) read |
| HyperfiniteLengthCategoriesPartIII (board design) | §§2.6–2.8, 3.9–3.14, 4.15–4.17 | yes | yes | |
| HyperfiniteLengthCategoriesPartV (board design) | §§1.1, 1.3, 1.4 (and §2.5 as homonym) | yes | yes | menus are in §1.1 |
| HyperfiniteLengthCategoriesPartVI (board design) | §4.14 | yes | yes | |
| VerticalFluxReduction (board package #46581) | §§1.1, 2.3–2.6, 3.7 (and §§4.8, 4.12 as homonyms) | yes | yes | 1.1(c)–(d) matrices, pick, act read |
| SimultaneousArithmeticRealization (board design submissions, not accepted) | §§1.1, 1.2 | not readable as an accepted text | as filed | cited as filed and as ObstructionToMixingPartIII cites it; no other owner is added |

## Adversarial pass

Values computed for this package (several recomputed from the design's pass, the rows marked "new" are statements written or changed here).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, (E1) witness (new) | n standard, i = 19, j = 21, k = 17 | Ej_14^n·Ej_19/Ej_21 ≤ Ej_19^(n+1)/Ej_21 as Ej_14 ≤ Ej_19; (E1) gives Ej_19^(n+1)/Ej_21 EjS_17-tiny | holds | C02 applied |
| 1.1(a) Big G-small | regime | EjS_12 ≤ EjS_50 ≤ G, so EjN_12 G-moderate | holds | none |
| 1.1(d) price | Y = ⊥ | charge(pull ⊥) − charge(pull ⊥) − rate·0 = 0 | holds | none |
| 1.1 Check, height dim (new label) | ht = dim, δ = 0, lip = 1 | ht(num) = ht(den) = 0 ⇒ num = den = ⊥; a mill has δ = res(1/l), lip = res L | true; not a mill | C01 applied |
| 1.2 Check, ends | V bare, f any endomorphism | ht((den V)^Big) = tier_12·0 = 0; spill(f, ⊤) = D(f⊤, ⊤) = 0 | holds | none |
| 1.2(a), zero object | V = 0 | dim 0 is EjS_5-tiny | no valid request | none |
| 1.3(a) Answer | s = (⊥, ⊥) | gains 0 ≤ 0, up_s(⊥) = ⊥, dim obj(s) = 0 < 1 | excluded by one clause | N02 title |
| 2.4(a) Lipschitz | w = dim, c = 1; c = 0 | dim U − dim V ≤ D(U, V) ≤ travel; at (⊤, ⊥): dim X ≤ 0 false | hypothesis needed | none |
| 2.4(b) injective clean f | U = ⊤_X, V = f(U′) | charge(U′) + charge(f⊤) ≤ 0 + charge(fU′); at ⊥: charge(⊥_X) = charge(⊥_Y) = 0 | equality, X bare | none |
| 2.4(b) zero map | 0 : X → Y bare | charge(0(U)) = 0 < charge(U) if charge(U) > 0 | equality only for injective | none |
| 2.6(a) | general, F = f(ker(N, g)) | LHS 2·(dim(U ⊔ F) + dim gN); RHS (2dim(U⊔F) − dim U − dim F) + dim U + dim gN + (dim F + dim gN) | equal | none |
| 2.6(a) | (U, N, f, g) = (0, K, id, 0), (0, K, id, id), (K, K, id, 0) | 2 = 1+0+0+1; 2 = 0+0+1+1; 2 = 0+1+0+1 | holds | none |
| 2.6(b) | all f_i = 0 | Aware(⊥, v): v ≤ 0 at U = ⊥ and v ≥ 0 | res ink = 0 | none |
| 2.7(c) | coatings of ⊥, X bare | v ≥ expense(W) ≥ 0, v ≤ charge(⊥) = 0 | v = 0 | none |
| 2.8 | ht(yield d) = 0 | 0 ≤ res a ≤ (1 + δ)·0 | res a = 0 | none |
| 3.9 act | F = [[0, 1], [0, 0]] | act(F)(x₀, x₁) = (x₁, 0) by VerticalFluxReduction 1.1(d) eval formula | orientation agrees | none |
| 3.10 | v = −(dim)², two lines in a plane | −1 − 1 ≤ −0 − 4 false | not a score | none |
| 3.11(a) leaks | keep = 0 on K; swap on K², U an axis | D(⊥, U) = 0; D(other axis, U) = 1 | holds | none |
| 3.11(b) security | n = 0 | charge ≤ Ej_19/Ej_21, EjS_20-tiny | holds | none |
| 3.11(c) page | constant page d_i = j | denom = tier_19·target_j; pr = price_j/target_j | holds | none |
| 4.12 sign of tilt | chain μ = 0, 1, 2; w = 0, 3/2, 2 | t = 0: 0, 3/2, 2; t = 1: 0, 1/2, 0; t = 2: 0, −1/2, −2 | maximisers 2, 1, 0 | none |
| 4.12(e) | ⊤ at t = 1/10 | (1/10)·2·dim = dim/5 vs dim/1000 | ⊤ not a peak at 1/10 | none |
| 4.12(d) | R_G | an ordered field (HyperfiniteLengthCategoriesPartII §2.6(a)); EjS_10-tiny elements a convex subgroup | (ii′) applies | none |
| 4.13(c) | f = id on K at (K, K), (0, K) | 2 + 1 − 2 = 1 = 1 + 1 − 2 + 1; 2 = 0 + 1 − 0 + 1 | holds | none |
| 4.13(c) spill | swap on K², U axis; g = 0 on K | 2 + 2 − 0 = 4 = 2·1 + 2; 2 + 1 − 2 = 1 = 2·0 + 1 | holds | none |
| 4.13(c) surjectivity | f = 0 : K → K, U = V = 0 | travel(0 × 0, graph 0) = 1, travel(0, K) + 1 = 2 | needed | none |
| 4.14(b) | three lines in a plane, N = ℓ₃ | 1 + 1 < 2 + 2 | submodular, not modular | none |
| 4.15(b) braid law | general | value at i of braid(g, 0, a) = [g_b + σ(g)·i] + [a_b + σ(a)·(i + π(g))] | law holds | none |
| 4.15(b) | q = 4, n = 1, a = (0,0,1,0), g = (0,0,0,1) | braid = (1,1,1,1), mute(0, ·, i) iff i = 0; XOR of never and (i + 1 = 1): i = 0; without the term (0,0,1,1): i = 1 | agrees; term needed | none |
| 4.15(c) | 2x = 0 on V, I a point | swings are identities; diagonal fixed, not a product | doubling needed | none |
| 4.17(a) | U ≤ V | travel = dim V − dim U; free = left_τ(U) + right_τ(V) | holds | none |
| 4.17(b) | tolerance | 1/denom ≤ Ej_5^k/Ej_19, EjS_10-tiny | holds | none |
| 5.18(c) credit | ⊤ at 0; u = 1/10; u = 1/5; uniform | 0.75; 0.00775 + 0.2 = 0.20775; 0.003375 + 0.4 = 0.403375; 0.00875 + 0.4 = 0.40875 (× dim V) | all < 0.75 | none |
| 5.18 guarded | ⊤; (ℓ, ℓ) moved to (ℓ′, ℓ′) | tl = 0; tl = 1 + 1 = 2 | as stated | none |
| 5.19(a)/(f) | N = M = 1 | 0, 1/20, 1/10, 3/20; j-steps 1/10, 1/20, 3/20, 1/10 ∈ [1/20, 1]; bound (tier_6 + 1/2)/(10·tier_6) ≤ 1/5 iff tier_6 ≥ 1/2 | holds | none |
| 5.19(f) clip | j = 3, N = 1 | 3/10 > 1/5 | clip needed | none |
| GCF §4.5(i) (new unit) | general | RHS − LHS = [w(a⊓b) + w(a⊔b) − w(a) − w(b)] − t·[μ(a⊓b) + μ(a⊔b) − μ(a) − μ(b)] = (≥ 0) − t·0 | holds over any ordered commutative ring | none |
| §4.5(ii) | chain, s = 0, t = 1, a = 2, b = 1, ε = ε′ = 1/2 | (t − s)(μ(2) − μ(1)) = 1 = ε + ε′; a ⊔ b = 2, a ⊓ b = 1 exact | bound attained | Check 1 |
| §4.5(ii′) | ℚ, J = ℤ (not convex), t = 1/2 | w_(1/2) = 0, 1, 1; product 1/2 ∉ ℤ though 0 ≤ 1/2 ≤ 1 | convexity needed | Check 3 |
| §4.5(iii) | μ constant, w = 0 | every element maximises every w_θ | strictness needed | Check 2 |
| §4.5(iii) sublattice | −w_θ = −w + θ·μ | θ·μ modular, so −w_θ submodular; `isSublattice_minimizers` at the whole lattice | holds | none |
| §4.5(iv) | subsets of {1, 2}, swap, f = 0 | {1} minimiser, not fixed; {1, 2} fixed | join needed | Check 4 |
| §4.5 vs neighbouring section | f(a, θ) = −w(a) − θ·μ(a), θ ≤ θ′ ↔ tilts t = −θ ≥ s = −θ′ | its hypothesis is (i) with (t − s)(μ(a ⊔ b) − μ b) ≥ 0 dropped | exact case of (ii) overlaps; approximate cases do not | N01 note only |

No statement was found false; no hypothesis was added or removed.

## Dependency check

    depcheck: 169 roadmaps, 967 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line (the merge order lists this roadmap at line 645, after InterpolationAtRetainedPlaces).

## Section check

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); InterpolationAtRetainedPlaces (#9373 at 88480e4); ActivationOfProjectedProductsPartII (#8982 at 493e61a); ObstructionToMixingPartII (#9331 at d6a9503); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); RestrictionSpacesOfStations (#9131 at cbeab32); SimultaneousFeasibilityOfPrices (#8975 at b287ea0); SimultaneousNearMinimizers (#9204 at bb345ef)
    sections: 0 finding(s) against 2f154c490e8f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Controls on scratch copies: `VerticalFluxReduction §2.5` added to the *Needs:* line of 5.18 gives `UNRESOLVED: … VerticalFluxReduction §2.5: no roadmap has that name`; a bogus `GlobalAndLocalRegisters §9.97` there gives `UNRESOLVED: … not in the README`; the same bogus id in a Dependencies paragraph gives no finding (the check reads *Needs:* lines only), which is why every Dependencies id was checked by the script above.

## Other checks

- **Worker's addition check** (`additions.package_problems`, worker Python): `problems: 0`; `apply_package` places the unit after old line 1170 of GraphConnectivityAndFlows (end of §4.4's Checks, before `### Examples`), with its `Suggested.lean` unchanged.
- **Full gate** on a scratch clone of content main (2f154c4) with the package folder and the applied unit: `gate VerticalFluxReductionPartII: … depcheck=0 gaps=0 metadata=0 … section-needs=0 section-check=0 OK`. The gate of GraphConnectivityAndFlows in the same clone is 0 on every check but `outside-folder=3`, the known artifact of gating one supplier in a clone that also holds the new roadmap.
- **`roadmaps resolve`** leads: the board-only suppliers (HyperfiniteLengthCategories I, II, III, V, VI, VerticalFluxReduction, SimultaneousArithmeticRealization; checked by hand above), VerticalFluxReductionPartIII §18 (a later board target, prose only) and GraphConnectivityAndFlows §4.5 (the unit). Lean names found nowhere: none. Library names were checked at the pins by hand: `convexHull`, `convexHull_min` (Mathlib/Analysis/Convex/Hull.lean), `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean), `LinearMap.graph` (Mathlib/LinearAlgebra/Prod.lean), `ZMod`, `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf`, `TauCeti.IsSubmodular.isSublattice_minimizers` (TauCeti/Order/Lattice/Submodular.lean), `TauCeti.RankDegree` (TauCeti/Order/HarderNarasimhan/Basic.lean).

## Sources

`sources.toml` is unchanged (OAI26TSF, OAI26BSD, OAI26lib; `cited_for` already lists every section that cites each). No text is missing; `needs-references.toml` is not written. The classical name of the exact order across tilts (§4.5(iii)) is Topkis's monotonicity theorem (Topkis, "Minimizing a submodular function on a lattice", Operations Research 26 (1978)): `sources fetch` of DOI 10.1287/opre.26.2.305 (on a scratch manifest, without `--missing-out`) found no legal copy (publisher page HTTP 403), so the unit keeps its complete route from GraphConnectivityAndFlows §4.1 and cites no source; nothing was recorded for it.

**Statements new with the source collection.** `## References` holds only the collection's texts (its formal library and two machine-written manuscripts, compared only). What this roadmap takes from them is the collection's own: every object of Layers 1–5 (regimes, charge and clean maps, requests, setups, answers, bids, tenders and ink, paints with coatings, berths, scores along moves, test pages, tilted potentials and peaks, trays and tariffs, sweeps, signed shift systems, the tiny horizon with browsable choice, invoices, anchors, credit and page bands) and their routes. The classical facts used are cited to Mathlib (the modular law of dimensions, rank–nullity, convex hulls).

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| Scope paragraph (three parts; headline in Part III §18; this part's contents) | Summary, How to read the build, Conventions ("The flux theorem's status"), Scope and ownership | reworded |
| Statuses paragraph (T1, T2, proved in the Lean) | Conventions, "Statuses and the collection's proofs"; each section's Status line | same |
| Owned elsewhere; notation | Conventions (numbering of the suppliers, Needs lines and Dependencies, Notation, words with two meanings); Exact supplier contracts | reworded; ids followed to each supplier's heading ids |
| Constants (E1)–(E2) | Conventions, "Constants", with a computed witness | same (witness index corrected, C02) |
| Sources paragraph (M1, M2) | References; comparisons cite printed numbers and pages | reworded |
| §1 Requests | 1.1 | reworded (keepers for guards, pull_j for probe_j) |
| §2 Valid requests and setups | 1.2 | reworded; SAR-I §§1–2 cited as SimultaneousArithmeticRealization §§1.1 and 1.2 (named on the *Needs:* line, signed in Dependencies, as for the other roadmaps with no content pull request) |
| §3 Answer and the flux theorem | 1.3 | same; status "stated here; route and status those of VerticalFluxReductionPartIII §18" |
| §4 Charge calculus | 2.4(a)–(c) | same; general form beside it as 2.4(d) |
| §5 Quotes | 2.5 | reworded (Backed for Cert, bscore for score); T2 as filed; accept cited at SimultaneousFeasibilityOfPrices §1.6(b)–(c) |
| §6 The ink | 2.6(a)–(b) | reworded (shear_i for test_i); vector-space form beside it as 2.6(c) |
| §7 Paints, shades, noise quotes | 2.7 | reworded (coatings for shades, expense for cost) |
| §8 The global predictor | 2.8 | same; "proved in the collection's Lean development" kept |
| §9 Jobs, seats and moves | 3.9 | reworded (berths for seats, base^I for deck_I) |
| §10 Scores, packings, embeddings | 3.10 | same |
| §11 Prices, security, menus, rated seats | 3.11 | reworded (test pages, sf/pr for B/D, tc_j) |
| §12 Potentials and peaks, with the addition to GraphConnectivityAndFlows §4.1 | 4.12; the addition written as GraphConnectivityAndFlows §4.5 (`additions/tilted-maximisers.md`) | reworded; the addition carried as filed (clauses (i)–(iv), routes), as a new section at the end of the supplier's Layer 4, which §4.1 opens; (ii′) and (v) added beside it |
| §13 Molds, offers, boards, the layout | 4.13(a)–(e) | reworded (presents, Single, (Tariff), tray triples, bincut); 4.13(f) added |
| §14 Sweeps | 4.14 | reworded (cs_k, depth q, expense); ComparisonSortingAndSelection §4.1 "the relation only" in a Relation paragraph |
| §15 Rotors, wheels and symmetric cuts | 4.15 | reworded (signed shift systems, depth q) |
| §16 Saturation and browsable choice | 4.16 | reworded ((Listing) for (Book)); statuses (b) T2, rest T1; NonstandardExtensionsAndTransfer §8 "the relation only" in a Relation paragraph |
| §17 Invoices and the quiver | 4.17 | reworded (Tendered, spend, Addr) |
| §18 Anchors and bands | 5.18 | reworded (page band; dim V for D_V) |
| §19 The mesh of tilts and the band theorem | 5.19(a)–(e) | same; 5.19(f) added |
| Why it matters (end goal) | Summary's first two sentences | reworded |
| Known sources; licence class | sources.toml; References | same keys |

## Beyond the filed text

- Clauses 2.4(d) (every weight), 2.6(c), 4.13(f) and 5.19(f), and clauses (ii′) and (v) of the GraphConnectivityAndFlows unit; the unit's four Checks.
- The Checks of every section (47), the Conventions' witness for (E1), the renaming table and the convention on citing the roadmaps with no content pull request.
- The written-out comparisons of constants in 3.11(b), 4.13(e), 4.17(c), 5.18(c)–(d) and 5.19(a)–(c).
- Declaration names in every locator, checked in the library files.
- Downstream consumers and the comparisons of §4.5 (GraphConnectivityAndFlows §4.1, SlopesOfHermitianVectorBundles §3.1, `TauCeti.RankDegree`), from texts opened at the pins and on main.

## Doubts about the filed text

- **4.15(c), "I nonempty".** For I = ∅ the conclusion holds trivially (V^∅ is the zero object); the collection's proof uses the hypothesis (F/Fixed.lean, unfold_swing with a nonempty index). Kept as filed; not a falsity.
- **§10.1.2's title** (plain slip, corrected at the design stage): "Estimating height by optimization" is a paragraph of OAI26TSF §10.1.2, whose title is "Optimizing a score in several variables"; the README cites both as such.
- **SimultaneousArithmeticRealization** (filed SAR-I §§1–2) is not on main, not in a content pull request and not in the merge order (its design has three unaccepted submissions). The citation is carried as filed; the dependency check does not see the edge while the name is unknown to it. When that roadmap is accepted, it must be placed before this one (it already must precede ObstructionToMixingPartIII, which cites it the same way).
- No filed statement was found false and no filed status contradicted by the library.

## Untrusted text

The filed text, the design, the review, the supplier READMEs, the library files and the manuscripts contain no instruction aimed at this job. Nothing suspicious to quote.
