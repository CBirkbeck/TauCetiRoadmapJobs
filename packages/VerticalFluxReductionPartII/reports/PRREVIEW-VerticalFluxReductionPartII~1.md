# Review of VerticalFluxReductionPartII (pull request #9487 at f08ad70)
**Verdict:** accepted

**Summary.** Accepted, with no finding. I checked the four headline statements (the flux theorem 1.3(b), the prediction of heights 2.8, the joint choice of peaks 4.17(c) and the band theorem 5.19(e)) and the fifteen sampled sections against the formal library at its locators, and I recomputed every Check I met. Every supplier section the *Needs:* lines cite exists and states what is used. The GraphConnectivityAndFlows §4.5 addition is correct clause by clause. There are three small corrections: the description, an id that #9486 also adds to GraphConnectivityAndFlows, and a missing dependency of 4.16. There is one format note. The human reviewers have two facts to weigh: how GraphConnectivityAndFlows §4.5 is sourced, and the suppliers that have no pull request yet.

## C01 — Three sentences of the description do not describe this head

A reader of the description loses the list of end goals and is told the wrong thing about the suppliers and about the Lean file. Three places are affected:

- **The list of end goals is missing.** The sentence "This roadmap serves three arithmetic results that the formal proofs of the OpenAI Math Release collection reach from named inputs:" ends in a colon, and the next paragraph begins "Roadmap folder …". Would "…from named inputs: every zero of the completed L-function of an elliptic curve over ℚ lies on Re s = 1 (ZerosOfEllipticLFunctions); its rank equals its order of vanishing at s = 1 (RankAndOrderOfVanishing); Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness)" do?
- **"Everything else named in the README is a consumer, not a prerequisite" is false.** HyperfiniteLengthCategories and its Parts II, III, V and VI, and VerticalFluxReduction, supply nearly every section (each layer's Dependencies paragraph). They are accepted designs earlier in the merge order, with no pull request, so they appear neither on main nor in the merge-order list. A replacement could read: "Besides the open pull requests below, the README cites HyperfiniteLengthCategories and its Parts II, III, V and VI and VerticalFluxReduction, accepted designs earlier in the merge order that have no pull request yet; this pull request cannot merge before them. VerticalFluxReductionPartIII, ExtractionOfGaussianFlagsPartVI, SimultaneousArithmeticRealization, NonstandardExtensionsAndTransfer, ComparisonSortingAndSelection and SlopesOfHermitianVectorBundles are named in status lines, attributions or comparisons only."
- **The Lean sentences describe declarations that do not exist.** The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and "the targeted Lake build succeeds with `sorry` as the only warning". `Suggested.lean` declares nothing, and elaborating it prints no message at all. A replacement could read: "`Suggested.lean` declares nothing: no headline is statable at the pins, and its docstring names each headline with the carriers it lacks; the targeted build reports no warning."

## C02 — GraphConnectivityAndFlows §4.5 is also added by #9486

RestrictionToSynchronizedIntervals (#9486) adds its own `### 4.5 Monotone minimizers` at the same place, `TauCetiRoadmap/GraphConnectivityAndFlows/README.md` line 1171 at its head. This pull request adds *Tilted maximisers of a supermodular function; invariant minimisers* under the same id. Whichever of the two merges second renumbers its addition and its citations.

## C03 — The dependencies of 4.16 omit the sectors it uses

4.16(c) (line 497) states that "the sectors of X" are browsable, and sectors are HyperfiniteLengthCategoriesPartVI §4.14. The 4.16 sentence of the Layer 4 Dependencies (line 554) does not list that section, and the closing clause of 4.16's *Needs:* line (line 507) does not name that roadmap. No other prerequisite of 4.16 (GlobalAndLocalRegisters §5.13, SimultaneousNearMinimizers §4.17, the listed HyperfiniteLengthCategories sections) reaches it, so the edge is lost. Add "HyperfiniteLengthCategoriesPartVI §4.14" to that sentence and name HyperfiniteLengthCategoriesPartVI in the closing clause.

## N01 — GraphConnectivityAndFlows does not name its new consumer

The Downstream consumers section of `TauCetiRoadmap/GraphConnectivityAndFlows/README.md` (line 2198) does not mention VerticalFluxReductionPartII. A line such as "VerticalFluxReductionPartII uses §4.5 (clauses (i) and (ii′)) in its 4.12" would show a reader of that roadmap who uses the new section.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1 regimes, charge, requests, prices | price at ⊥; exchange at K = I = {0,1}; ht = dim | price_j(⊥) = c − c − rate·0 = 0; pull_j(Y) = {x : ∀k, (tube_j(x_i)_k)_i ∈ Y}; ht = dim: bare iff num = den = ⊥ | holds; Request.lean fields agree | none |
| 1.2 validity, setups | V = 0; ends of total for bare V | dim 0 is EjS_5-tiny, so invalid; charge((den V)^Big) = tier_12·0 = 0, spill at ⊥, ⊤ = 0, so 0 ≤ₐ price_j(⊤) | holds; Valid's 24 fields, Setup's 9 agree | none |
| 1.3 answers; flux theorem 1.3(b) (headline) | s = (⊥, ⊥); library Answer, Theorem | gains 0 ≤ 10·target·0, up_s(⊥) = ⊥; only 1 ≤ dim obj(s) = 0 fails; (P) ∧ (Regime → Valid → Setup → Answer) | matches Target.lean | none |
| 2.4 charge calculus; (d) every weight | w = 0; w = dim with c = 1, c = 0; zero map | dim: charge = dim U + dim den X; c = 0 at (⊤, ⊥) needs dim X ≤ 0; 0(U) = ⊥ gives 0 ≤ charge U | holds; Charge/Clean.lean agree | none |
| 2.5 posted bids, sandwich | U = ⊥; ρ = 1 + δ against 1 | bscore(⊥, ρ) = −2·lip·mean dim test_t(⊥ × zone y); bscore(U, 1+δ) − bscore(U, 1) = −δ·ht U ≤ 0 | holds; Cert, Posted, Sandwich agree | none |
| 2.6(a), (c) sheared image | (U, N, f, g) = (0, K, id, 0), (0, K, id, id), (K, K, id, 0) | left 2·1; right 1+0+0+1, 0+0+1+1, 0+1+0+1 = 2; general: both 2·dim(U ⊔ f(ker)) + 2·dim g(N) | holds | none |
| 2.7 paints, coatings, approval | blank family on bare X | upper clause at ⊥: v ≤ 0 + δ·0; lower: v ≥ expense(W) ≥ 0; so v = 0 | holds; Approve.lean agrees | none |
| 2.8 prediction of heights (headline) | ht(yield d) = 0; lip = 0 | 0 ≤ res a ≤ (1+δ)·0 gives 0; lip = 0 bounds res a below by min ht only | matches Predict.lean, InterpolationAtRetainedPlaces §6.21 | none |
| 3.10 scores | ρ·dim, ρ of each sign; −(dim)² on two lines | splice equality times ρ; −1 − 1 = −2 against −0 − 4 = −4, and −2 ≤ −4 fails | holds; Score.lean agrees | none |
| 3.11 prices, security, test pages | keep = 0 on K; swap on K²; constant page; n = 0 | leak 0 and 1; denom = tier_19·target_j, pr = price_j/target_j; charge ≤ Ej_19/Ej_21, EjS_20-tiny | holds | none |
| 4.12 tilted potentials, peaks | chain μ = 0,1,2, w = 0,3/2,2; x ≤ y; ⊤ at t = 1/10 | maximisers 2, 1, 0 at t = 0, 1, 2; tl = 0 gives equality; (1/5)·dim ≤ₐ dim/1000 fails | holds; Peak.lean cross_lattice agrees | none |
| 4.13 graph travel, Tariff | K, f = id at (K,K), (0,K); swap on K²; f = 0 | 1 = 1+1−2+1; 2 = 0+1−0+1; 4 = 2·1+2; 1 against 2 without surjectivity | holds; Layout.lean layout agrees | none |
| 4.14 comparator sweeps, Orbit | one comparator on lines ℓ₁, ℓ₂; travel to ℓ₃ | (ℓ₁, ℓ₂) ↦ (0, ℓ₁ ⊔ ℓ₂); 1 + 1 < 2 + 2 | holds | none |
| 4.15 signed shift systems | q = 2, n = 0; q = 4, n = 1 example; 𝔽₂-object | braid = (1,1,1,1), muted only at i = 0, as the law asks; without correction i = 1; diagonal fixed, not a product | holds; all laws of (b) checked algebraically | none |
| 4.16 saturation, choice | rootCount(0), rootCount(1); n = 1 | horizonCount = 3 at n = 0, 1; rootCount 3 and 1; 1^(idx+1) ≤ horizonN gives 1 ≤ tinyHorizon | holds; StrongSat.lean agrees | C03 |
| 4.17 free energy, invoices; quiver 4.17(c) (headline) | U ≤ V; exact numbers; tolerance 1 against tier_19 | free = left_τ(U) + right_τ(V); sorted defect = sf supermodularity ≥ 0; 1/denom ≤ Ej_5^k/Ej_19 tiny; tier_19/denom ≥ 1/max target | holds; Quiver.lean quiver matches | none |
| 5.18 anchors, credit, page bands | credit_0(⊤); u = 1/10, 1/5; ⊤ and (ℓ, ℓ) | (3/4)·dim V; 0.20775, 0.403375, uniform 0.40875 < 0.75; tl(f(⊤), ⊤) = 0; tl = 2 | holds; Band.lean agrees | none |
| 5.19 mesh; band theorem 5.19(e) (headline) | N = M = 1; no clip; equal drops | ticks 0, 1/20, 1/10, 3/20; j-steps 1/10, 1/20, 3/20, 1/10 in [1/20, 1]; tick(3,0) = 3/10 > 1/5 | holds; Mesh.lean band matches | none |
| GraphConnectivityAndFlows §4.5 | chain, s = 0, t = 1; μ constant; J = ℤ in ℚ; swap on subsets of {1,2} | (t − s)·Δ = 1 = ε + ε′; 2 ≰ 1; 1/2 ∉ ℤ though 0 ≤ 1/2 ≤ 1; join {1,2} fixed | holds; routes of (i)–(v) recomputed | C02, N01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | GlobalAndLocalRegisters §§2.5, 3.7 and 5.13 | yes, head 6b5bb27 | yes: inputs; registers; mill with δ = res d, lip = res L (i) | |
| 1.1 | InterpolationAtRetainedPlaces §6.21 | yes, head 88480e4 | yes: pools, paints, yield | |
| 1.1 | ExtractionOfGaussianFlags §1.1 | yes, head 33b19a5 | yes: X^I, U^I, f^I (a); exchange (d) | |
| 1.2 | InterpolationAtRetainedPlaces §6.21 | yes | yes: paints reading zones | |
| 1.2 | ObstructionToMixing §0.28 | yes, head b5de37a | yes: environments (a) | |
| 1.2 | ObstructionToMixingPartII §§0.23, 0.24 and 1.1 | yes, head d9348c3 | yes: stocks (0.23(d)); tables, scalars (0.24(a)); Ready (0.24(e)); actions with scalar, gate | each says it belongs with SimultaneousArithmeticRealization Layer 1 |
| 1.2 | ObstructionToMixingPartIII §6.21 | yes, head d047899 | yes: Veto(L, e, S) (b), scales ≥ EjS_2, ports | its e, S are read through SimultaneousArithmeticRealization §1.1(e) |
| 1.2 | ActivationOfProjectedProductsPartII §4.14 | yes, head 493e61a | yes: activation problems and certificates | |
| 1.2 | SamplingFromExpandingNets §1.6 | yes, head afc263f | yes: nets, expansion, ports | |
| 1.3 | InterpolationAtRetainedPlaces §6.21 | yes | yes: Prediction(m, r), as in (P) | |
| 1.3 | ExtractionOfGaussianFlags §2.9 | yes | yes: template N, emit, penalty (a) | |
| 2.4 | RestrictionSpacesOfStations §5.17 | yes, head cbeab32 | yes: ht a weight, Lipschitz bound (b) | |
| 2.5 | SimultaneousFeasibilityOfPrices §§1.1, 1.4, 1.5, 1.6 and 1.7 | yes, head b287ea0 | yes: shapes, bundles, scale with L, M, G, dust, coupons and accept, blanket (b), convex hull (c) | |
| 2.5 | GlobalAndLocalRegisters §§1.3, 2.5, 3.7, 3.9 and 5.13 | yes | yes: honours menus, M^20 bound, frames; ready, width ≤ M; cap, cost, e; (v), (vi) | |
| 2.5 | InterpolationAtRetainedPlaces §§6.20 and 6.21 | yes | yes: RichAt; books of pools | §6.20 itself cites SimultaneousArithmeticRealization |
| 2.6 | GlobalAndLocalRegisters §5.13 | yes | yes: zones of ores (v), cash (vi) | |
| 2.7 | GlobalAndLocalRegisters §§3.7, 3.8, 3.9 and 5.13 | yes | yes: registers, signature, ores, zones of products | |
| 2.7 | InterpolationAtRetainedPlaces §6.21 | yes | yes: paints; orePi (a) | |
| 2.8 | InterpolationAtRetainedPlaces §6.21 | yes | yes: Prediction, batch, out, lock | |
| 2.8 | RestrictionSpacesOfStations §5.17 | yes | yes: Lipschitz bound (b) | |
| 3.9 | ExtractionOfGaussianFlags §1.1 | yes | yes: powers, exchange | |
| 3.11 | ExtractionOfGaussianFlags §1.1 | yes | yes: powers of tubes | |
| 4.12 | GraphConnectivityAndFlows §4.5 | yes, added here | yes: (i) and (ii′) at K = R_G, w = pot_0, μ = mass | |
| 4.13 | ExtractionOfGaussianFlags §1.1 | yes | yes: isomorphisms of powers (c)–(d) | |
| 4.14 | GlobalAndLocalRegisters §§4.11 and 5.13 | yes | yes: depth completeness; (ii) | |
| 4.14 | InterpolationAtRetainedPlaces §6.21 | yes | yes: Ω small for a pool | |
| 4.16 | GlobalAndLocalRegisters §5.13 | yes | yes: enumeration browse (iii) | |
| 4.16 | SimultaneousNearMinimizers §4.17 | yes, head bb345ef | yes: shelf queue, capacity, two-stage transfer (d) | |

Downstream use: the flux theorem (A) (1.3(b); VerticalFluxReductionPartIII's goal), 9 clauses: input → GlobalAndLocalRegisters §2.5; regime → 1.1(a); mill → GlobalAndLocalRegisters §5.13; pool → InterpolationAtRetainedPlaces §6.21; request → 1.1(c); valid → 1.2(a); setup → 1.2(b) (ObstructionToMixing §0.28, ObstructionToMixingPartII §§0.23, 0.24, 1.1, ObstructionToMixingPartIII §6.21); template → ExtractionOfGaussianFlags §2.9(a); answer → 1.3(a) (sectors HyperfiniteLengthCategoriesPartVI §4.14, Sync and price 1.1(d)).

Downstream use: the prediction of heights (P) and 2.8, 5 clauses: z, m, r → GlobalAndLocalRegisters §§2.5, 5.13, InterpolationAtRetainedPlaces §6.21; Prediction and yield → InterpolationAtRetainedPlaces §6.21; ht, δ, lip → GlobalAndLocalRegisters §5.13(i), RestrictionSpacesOfStations §5.17(b); ★ → HyperfiniteLengthCategories §2.5; moderate, res → HyperfiniteLengthCategoriesPartII §§1.2, 2.6.

Downstream use: the band theorem 5.19(e) (VerticalFluxReductionPartIII builds the plate of a page band), 7 clauses: job → 3.9(a); test page → 3.11(c); pot_t, left_t, peak → 4.12(a)–(b); mass, tl → VerticalFluxReduction §2.5(a); tier_6 → HyperfiniteLengthCategoriesPartII §5.14 with the Conventions; guarded and moves → 5.18(a), 3.9(c); sectors → HyperfiniteLengthCategoriesPartVI §4.14. In Lean none of the three is statable: the pinned Tau Ceti has no length category or internal universe, and no roadmap on main declares one, as the docstring says.

- Source locators: all 16 manuscript locators checked at their printed pages (OAI26TSF 15, OAI26BSD 1; page markers equal the printed pages). All 484 library names of the Locator lines are present in the 48 cached OAI26lib files at 25d68c0. I read the declarations of the 15 sampled sections and the 4 headlines; none of those files contains sorry or axiom.
- Library declarations opened at the pins: `convexHull_min` (Mathlib/Analysis/Convex/Hull.lean); `Submodule.finrank_sup_add_finrank_inf_eq`, `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean); `LinearMap.graph` (Mathlib/LinearAlgebra/Prod.lean); `TauCeti.IsSubmodular` with `isMinOn_sup_inf` and `isSublattice_minimizers` (TauCeti/Order/Lattice/Submodular.lean); `TauCeti.RankDegree` (TauCeti/Order/HarderNarasimhan/Basic.lean).
- Cross-roadmap citations: 28 *Needs:* items in 14 sections, across 12 roadmaps, read at their heads. The ids that the Dependencies paragraphs give for HyperfiniteLengthCategories I, II, III, V and VI and for VerticalFluxReduction were read in their accepted board designs: every heading exists, and the clauses of HyperfiniteLengthCategoriesPartII §5.14(b), (d)–(f), VerticalFluxReduction §§1.1(d), 2.4–2.6 and HyperfiniteLengthCategories §1.3(c) were checked. The comparisons were opened as well: SlopesOfHermitianVectorBundles §3.1 on main, NonstandardExtensionsAndTransfer §4.8 and ComparisonSortingAndSelection §4.1.
- Automatic checks: every check passed at this head. Dependency check: 172 roadmaps, 1000 edges, 0 problems, no UPWARD, CYCLE or moved line. Section check: 0 findings, reading the 11 open suppliers at their heads. The outside-folder diff is empty apart from the GraphConnectivityAndFlows addition.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 with no message. The file declares nothing, so there is no `#check` comparison and no padding probe to run. The module docstring names the four headlines with the carriers each lacks.
- Supplier addition: GraphConnectivityAndFlows §4.5 sits at the end of Layer 4 after §4.4, with the next free id; no old line is changed. Its derivations from §4.1 and the Tau Ceti lemmas are visible in its route. It carries no record line and states no gap. Neither Mathlib (no supermodular file) nor the Tau Ceti Harder–Narasimhan files nor any other roadmap states it; #9486's §4.5 is the Topkis form for exact minimisers.
- Filed text: 19 sections compared (§§1–19 of board issue 42192, with the addition planned in §12). Departures: none. The citations in §2(b) are carried as corrected after finding F01 of the first red-team round, which I checked against ObstructionToMixing §0.28(a) and ObstructionToMixingPartII §§0.23(d), 0.24(a), 0.24(e) and 1.1. The additions beyond the filed text (2.4(d), 2.6(c), 4.13(f), 5.19(f), clauses (ii′) and (v) of §4.5) are in the table above.

Overlap check: read GlobalAndLocalRegisters, ExtractionOfGaussianFlagsPartII, RestrictionToSynchronizedIntervals, ObstructionToMixingPartIII and InterpolationAtRetainedPlaces (the open vocabulary list; the other two lists are empty). Shared objects and their owners:
- Prediction(m, r) is stated by InterpolationAtRetainedPlaces §6.21 and proved here in 2.8, which that roadmap's own consumer line records.
- Of the two rotors, ObstructionToMixingPartIII §1.3 owns its own; the signed shift systems here are a different object, set apart in the Conventions table.
- The "clean" lists of ExtractionOfGaussianFlagsPartII are another object.
- GraphConnectivityAndFlows §4.5 is taken by two additions (C02).

Source independence: the whole README was compared, by shared 8-word runs, with 82 texts (OAI26TSF, OAI26BSD and the 80 cached OAI26lib Flux and StrongSat files), and the 16 manuscript locators were read by hand. Only titles and formula fragments are shared, the longest a 15-word title. Largest share: OAI26lib, 50 of 66 locators. Contents compared with OAI26TSF (§§10.1, 12.1–12.2, 18) and with the Flux folder: independent; the order of the layers is forced by the *Needs:* lines (Layer 2 on 1.1–1.3, Layer 3 on 2.4, Layer 4 on 3.10–3.11, Layer 5 on 4.12–4.17).

Research link: the flux theorem, the prediction of heights and the band theorem are steps of the formal proofs toward finiteness of Tate–Shafarevich groups in OAI26TSF (OpenAI, 2026; compared with Theorems 12.3 and 18.5 and §§10.1, 12.1–12.2) and toward rank equal to order of vanishing in OAI26BSD Theorem 3.65. This rests on the README's Summary and on those sources at those locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection …") meets the tests of published mathematics, personal mathematics and importance and fit. Its four headlines are OAI26lib Flux Target.lean Theorem (proved by Main.lean reduction), Predict.lean prediction, Quiver.lean quiver and Mesh.lean band, and every central notion is in a Flux file. Field: mathematics. No cited work is CBirkbeck's.

## Not verifiable

- The OAI26lib proofs were read as text at 25d68c0 and not built; that each statement is "proved in the collection's Lean development" rests on those files.
- HyperfiniteLengthCategories I, II, III, V and VI and VerticalFluxReduction have no content pull request. Their ids were checked against their accepted board designs, which may still change when they are ported.

## Source issues

- none

## For the human reviewers

- GraphConnectivityAndFlows §4.5, added to a roadmap on main, has no source line. OAI26lib Flux/Peak.lean (cross_lattice, adjust, drop) carries clauses (i) and (ii′) for sectors only, and I opened no refereed source for the general lattice form of (ii)–(iv).
- Six suppliers (HyperfiniteLengthCategories I, II, III, V, VI and VerticalFluxReduction) are board designs with no pull request. Two open suppliers, InterpolationAtRetainedPlaces §6.20 and ObstructionToMixingPartIII §6.21, cite SimultaneousArithmeticRealization, which has no text, no pull request and no merge-order line.
