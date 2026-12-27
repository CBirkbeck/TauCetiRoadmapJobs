# PORT-VerticalFluxReductionPartII

- **Branch:** `roadmap/vertical-flux-reduction-part-ii`, head `f08ad70` ("VerticalFluxReductionPartII: roadmap (README, Suggested.lean, metadata)"). Its parent is `0de69e6`, the worker's commit that applies the supplier unit GraphConnectivityAndFlows §4.5.
- **Build:** `lake build TauCetiRoadmap.VerticalFluxReductionPartII.Suggested` printed `✔ [4503/4504] Built TauCetiRoadmap.VerticalFluxReductionPartII.Suggested (5.0s)` and `Build completed successfully (4504 jobs).` There were **0 warnings**. There is not even a `sorry` warning, because the file declares nothing.
- **Gate:** `gate VerticalFluxReductionPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`

The folder `TauCetiRoadmap/VerticalFluxReductionPartII/` holds the package's `README.md`, `Suggested.lean` and `metadata.toml`. The README was already in the upstream order: Summary, How to read the build, Conventions, Layers 1–5, Downstream consumers, Scope and ownership, Exact supplier contracts, References. So no reordering was needed. The edits are listed below.

## Draft pull request body

This roadmap serves three arithmetic results that the formal proofs of the OpenAI Math Release collection reach from named inputs:

- every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions);
- the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing);
- Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness).

Those proofs reach these results through the vertical flux reduction of VerticalFluxReductionPartIII. That reduction derives the flux theorem stated here from two inputs: the strictification theorem of VerticalFluxReduction and the extraction theorem of ExtractionOfGaussianFlags.

This second part does four things:

- It states the flux theorem with every definition it uses: regimes, charge, bare objects and clean maps, requests with their pullbacks, prices and synchronized subobjects, valid requests, setups and answers to a template.
- It proves the flux theorem's first conjunct, the prediction of heights. This needs no regime: one internal predictor, built from three posted bids, predicts the height of every paint of a pool up to the factor 1 + δ.
- It builds the calculus behind the band theorem. This covers scores that are supermodular along moves, tilted potentials and their peaks, and comparator sweeps along signed shift systems that give an exactly symmetric optimum. It also covers saturation and choice on tiny internal types, which give peaks at every tilt of an internal family chosen jointly. Finally, anchored peaks along a mesh of tilts give a page band for every test page, and VerticalFluxReductionPartIII turns that band into a plate.
- It adds one general section to GraphConnectivityAndFlows: §4.5, on tilted maximisers of a supermodular function minus a multiple of a modular monotone one, and on invariant minimisers.

None of the four headlines is statable against the pinned libraries, because the hyperfinite length categories they speak about are not there. So `Suggested.lean` declares nothing, and its docstring names each headline together with the carriers it lacks.

## Roadmaps this one depends on that are still pull requests

ExtractionOfGaussianFlags, GlobalAndLocalRegisters, InterpolationAtRetainedPlaces, SimultaneousFeasibilityOfPrices, ObstructionToMixing, ObstructionToMixingPartII, ObstructionToMixingPartIII, ActivationOfProjectedProductsPartII, SamplingFromExpandingNets, RestrictionSpacesOfStations and SimultaneousNearMinimizers. The section check read each at the open head it names:

- ExtractionOfGaussianFlags at 33b19a5
- GlobalAndLocalRegisters at 6b5bb27
- InterpolationAtRetainedPlaces at 88480e4
- ActivationOfProjectedProductsPartII at 493e61a
- ObstructionToMixing at b5de37a
- ObstructionToMixingPartII at d9348c3
- ObstructionToMixingPartIII at d047899
- SamplingFromExpandingNets at afc263f
- RestrictionSpacesOfStations at cbeab32
- SimultaneousFeasibilityOfPrices at b287ea0
- SimultaneousNearMinimizers at bb345ef

Several suppliers are **not yet pull requests at all**: HyperfiniteLengthCategories and its Parts II, III, V and VI, and VerticalFluxReduction. They are accepted designs on the board, earlier in the merge order, and the Layer Dependencies paragraphs cite their sections.

Some roadmaps are named in prose only and are not dependencies:

- VerticalFluxReductionPartIII §4.18 and ExtractionOfGaussianFlagsPartVI §5.17, in status lines;
- NonstandardExtensionsAndTransfer §4.8, ComparisonSortingAndSelection §4.1 and RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §3.1, as comparisons;
- SimultaneousArithmeticRealization Layer 1, as the filed attribution.

GraphConnectivityAndFlows is on main. Its §4.5 is the unit applied in `0de69e6`.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already met the Lean form:

- one module docstring, "Vertical flux reduction, part II: target signatures";
- `namespace TauCetiRoadmap.VerticalFluxReductionPartII`;
- no declaration, no data, no `set_option`;
- one Mathlib import (`Mathlib.Analysis.Real.Hyperreal`), which exists at the pin;
- a docstring naming the four headlines and what each lacks: the flux theorem 1.3(b), the prediction of heights 2.8, peaks at every tilt chosen jointly 4.17(c), and the band theorem 5.19(e).

The four clauses that are statable against Mathlib are 2.6(c), 4.13(f), 4.15(b) and 5.19(f). They are lemmas and computations used by the routes, not headlines, so they stay README targets. The file is unchanged byte for byte.

**Signature check:** the file declares nothing, so there was no `#check @name` file to elaborate and nothing changed.

## Supplier replacements and duplication removals

- **None removed.** The duplication sweep by object found nothing that another roadmap or a pinned library already states. It used `roadmaps grep` over main and all 545 open heads, with these search terms: flux theorem, prediction of heights / Prediction(m, r), page band, tilted potential / pot_t, signed shift / rotor, browsable, tinyHorizon, comparator sweep / step, a supermodular function minus a tilt, free energy / free_τ, tray tariff / `tariff(`, tenders, sheared image / `throw(u, n)`. What the matches were:
  - The "flux theorem" on main (SymplecticGeometry/HamiltonianReduction) is the Calabi flux of symplectomorphisms, an unrelated object.
  - The `tariff(` matches in ExtractionOfGaussianFlagsPartII, SimultaneousArithmeticRealizationPartIII and NoPatchRuleByDiagonalizationPartVIII are other objects.
  - The rotor of ObstructionToMixingPartIII §1.3 is already set apart in the Conventions table.
- **Prediction(m, r)** is stated by InterpolationAtRetainedPlaces §6.21 and proved here in 2.8. That roadmap's own consumer list says so (its line "VerticalFluxReductionPartII … use … pools, paints and Prediction (6.21)").
- **Library names checked at the pins.** Mathlib (commit 9a422c5):
  - `convexHull_min` (`Mathlib/Analysis/Convex/Hull.lean`);
  - `Submodule.finrank_sup_add_finrank_inf_eq` and `LinearMap.finrank_range_add_finrank_ker` (`Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean`, namespaces `Submodule` and `LinearMap`);
  - `LinearMap.graph` (`Mathlib/LinearAlgebra/Prod.lean`);
  - `Hyperreal` (`Mathlib/Analysis/Real/Hyperreal.lean`).

  Tau Ceti (commit f98bd9c):
  - `TauCeti.IsSubmodular`, `TauCeti.IsSubmodular.isMinOn_sup_inf` and `TauCeti.IsSubmodular.isSublattice_minimizers` (`TauCeti/Order/Lattice/Submodular.lean`);
  - `TauCeti.RankDegree` (`TauCeti/Order/HarderNarasimhan/Basic.lean`).

  The pinned Tau Ceti has no length category, mill or internal universe. Its only Łoś mention is in `TauCeti/ModelTheory/Order.lean`, on ultrapowers of ordered structures.

## Review remarks applied at the port

These are the accepted review REV-PKG-VerticalFluxReductionPartII and the later red-team reports.

- **C01, applied.** The *Needs:* line of 4.12 now reads `GraphConnectivityAndFlows §4.5` instead of the layer and a description. In the package this had been disputed, because the unit was not on main and the section check refused the id. The unit is now on this branch (`0de69e6`), and the section check run from this worktree resolves it: 0 findings.
- **C02, applied.** In "From TauCetiRoadmap.SimultaneousNearMinimizers", "with capture (§4.17(d))" now reads "with the two-stage transfer (§4.17(d))". Verified at that roadmap's open head bb345ef: §4.17(d) is headed *Two-stage transfer*. Capture is HyperfiniteLengthCategories §1.1(c), which the route of 4.16(b) cites beside it.
- **C03.** Already settled by the red-team round 1 fix (RT~1b/F01): 1.2(b) cites ObstructionToMixing §0.28 and ObstructionToMixingPartII §§0.23, 0.24 and 1.1. Unchanged.
- **N01 (format note), not applied.** I tested putting the board-only suppliers' ids on the *Needs:* lines, on a scratch copy with one line changed (1.3, "HyperfiniteLengthCategoriesPartVI §4.14"). The section check then reports `UNRESOLVED: …README.md:127: HyperfiniteLengthCategoriesPartVI §4.14: no roadmap has that name`. The ids therefore stay, signed, in each layer's Dependencies paragraph, as the Conventions say. The note itself defers the move until those roadmaps have texts in the content repository.
- **N02.** Already applied by the red-team round 2 fix ("§12.1.1 (pp. 328–329)").

## Fixes from the upstream read

- **The overview was too long and named six neighbours.** It ran to 620 words. I tightened it to about 565 word-tokens, most of them formulas, with no claim added or dropped. It now names five neighbours: HyperfiniteLengthCategories and its Parts, VerticalFluxReduction, GlobalAndLocalRegisters, InterpolationAtRetainedPlaces and GraphConnectivityAndFlows. VerticalFluxReductionPartIII and ExtractionOfGaussianFlags stay in the end-goal sentence.
  - I removed the clause "VerticalFluxReductionPartIII builds the plate of a page band and proves the flux theorem". It repeated the first paragraph, and Downstream consumers carries it.
  - The description of the GraphConnectivityAndFlows addition is shortened to its first clause.
  - The order of the end-goal sentence and the three headline statements is unchanged.
- **Scope and ownership.** "listed under that roadmap at the end of this README" now reads "listed under that roadmap in the supplier contracts below". The contracts come before the References, not at the end.
- **Downstream consumers.** The third bullet said that ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness have "formal proofs" applying the reduction. Those roadmaps do not mention the reduction (grep: 0 hits in each). It now says "the end goals stated in …, whose proofs in the collection's Lean development apply the vertical flux reduction", which is the claim the filed "Why it matters" makes.
- **Nothing found false or vacuous.** Every Check and route computation I re-ran agrees with its section (table below).

## Dependency check

```
depcheck: 169 roadmaps, 969 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); InterpolationAtRetainedPlaces (#9373 at 88480e4); ActivationOfProjectedProductsPartII (#8982 at 493e61a); ObstructionToMixing (#9253 at b5de37a); ObstructionToMixingPartII (#9331 at d9348c3); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); RestrictionSpacesOfStations (#9131 at cbeab32); SimultaneousFeasibilityOfPrices (#8975 at b287ea0); SimultaneousNearMinimizers (#9204 at bb345ef)
sections: 0 finding(s) against 2995feba00c0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Citations

`roadmaps resolve` on the ported README gives the same 9 leads the worker found. None is a defect:

- **Accepted board designs, earlier in the merge order, read there:**
  - HyperfiniteLengthCategories §3.8
  - HyperfiniteLengthCategoriesPartII §5.14
  - HyperfiniteLengthCategoriesPartIII §3.9
  - HyperfiniteLengthCategoriesPartV §1.1
  - HyperfiniteLengthCategoriesPartVI §4.14
  - VerticalFluxReduction §2.4
- **VerticalFluxReductionPartIII §4.18:** an accepted board design. It is the consumer, named in status prose.
- **SimultaneousArithmeticRealization Layer 1:** a filed attribution in prose. That roadmap has no text yet (see Doubts).
- **GraphConnectivityAndFlows §4.5:** on this branch. The tool checks origin main.

Every cited supplier section was opened and its heading checked against the subject the README uses. All ids exist; the full list of headings is in the job's scratch notes. Spot checks at clause level:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.12 | GraphConnectivityAndFlows §4.5 | yes (this branch) | yes | (i) two-tilt inequality and (ii′) J-maximisers for a convex subgroup J, for a lattice and a linearly ordered field; R_G is a field, the sectors form a lattice, pot_0 is supermodular, mass is modular and monotone |
| 4.16, contracts | SimultaneousNearMinimizers §4.17 | yes (open head bb345ef) | yes | shelf queue, capacity (a)–(c), two-stage transfer (d) |
| 4.17(c), 5.19(b), Conventions | HyperfiniteLengthCategoriesPartII §5.14(b), (d), (e), (f) | yes (board design) | yes | Qbits_i = 2^(idx^(i+1)); Slack_0 = Q_K; Ej_j = 2^(Qbits_K^(j+1)), 1 ≺_(Ej_i) Ej_j; 1 ≺_(Q_j) Cloud_i; internal bijections |
| 1.2(b) | ObstructionToMixingPartII §§0.23, 0.24, 1.1 | yes (open head d9348c3) | yes | "Cells, bricks and stocks"; "Tables, scalars, the square law and readiness"; "Actions of a stock on an object" |
| 2.8 | InterpolationAtRetainedPlaces §6.21 | yes (open head 88480e4) | yes | pools, paints, yields and Prediction (its locator names `Prediction`) |
| status of 1.3(b) | VerticalFluxReductionPartIII §4.18 | yes (board design) | yes | "The vertical flux reduction" |

## Adversarial pass

I recomputed one row per section and convention. "L" and "R" are the two sides of the statement.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions (E1), (E2) and witness | i = 19, j = 21, k = 17; n standard | Ej_14^n·Ej_19/Ej_21 ≤ Ej_19^(n+1)/Ej_21, EjS_17-tiny by (E1); δ ≤ 1/Ej_15 is EjS_14-tiny; lip = res L ≥ Ej_14 | holds | none |
| 1.1 price at ⊥; exchange order | Y = ⊥; K = I = {0, 1} | price_j(⊥) = c − c − rate·0 = 0; pull_j(Y) = {x : ∀k, (tube_j(x_i)_k)_i ∈ Y} | holds; the variant without the first term gives −charge(pull_j ⊥) ≠ 0 | none |
| 1.1 bare objects for ht = dim | X with dim num = dim den = 0 | num = den = 0, so X = 0 | only 0 is bare | none |
| 1.2 Checks | V bare; V = 0 | ht((den V)^Big) = tier_12·0 = 0; spill(f, ⊥) = D(⊥, ⊥) = 0, spill(f, ⊤) = 0; dim 0 is EjS_5-tiny | ⊥, ⊤ synchronized; zero object never valid | none |
| 1.3 degenerate sector | s = (⊥, ⊥) | dim obj(s) = 0 < 1; gains 0 ≤ 0; up_s(⊥) = ⊥ | only the clause 1 ≤ dim obj(s) fails | none |
| 2.4 calculus; (d) | w = 0; w = dim, c = 1 and c = 0; zero map | charge_dim(U) = dim U + dim den X; for c = 0, U = ⊤, V = ⊥: dim X ≤ 0 fails; 0(U) = ⊥_Y has charge 0 ≤ charge U | holds; equality needs injectivity | none |
| 2.5 bscore at ⊥; two boosts | U = ⊥; ρ = 1 + δ against 1 | bscore(⊥) = −2·lip·mean dim test_t(⊥ × zone y); bscore(U, 1 + δ) ≤ bscore(U, 1), as ht, δ ≥ 0 | holds | none |
| 2.6(a) and (c) | K: (U, N, f, g) = (0, K, id, 0), (0, K, id, id), (K, K, id, 0) | L = 2·1, R = 1 + 0 + 0 + 1; L = 2·1, R = 0 + 0 + 1 + 1; L = 2·1, R = 0 + 1 + 0 + 1. In general both sides are 2·dim(U ⊔ f ker) + 2·dim g(N) | holds | none |
| 2.6(b) ink | bscore(blank g) = −lip·dim U − 2·lip·echo − ρ·ht U; f_i = 0 | Sandwich at ⊥ and W gives res tender(blank g) = −2·lip·echo; res ink = −lip(echo g + echo joint) − res tender(shear); with f = 0, v ≤ 0 ≤ v | holds | none |
| 2.7 blank approval | constant coatings of ⊥ on bare X | upper clause at ⊥: v ≤ 0; lower clause: v ≥ expense ≥ 0 | v = 0 | none |
| 2.8 prediction | ht(yield d) = 0; lip = 0 | 0 ≤ res a ≤ 0; with lip = 0 the lower clause gives only res a ≥ ht W | holds; Lipschitz clause needed | none |
| 3.9 act orientation; K = ∅ | F = [[0, 1], [0, 0]] | act(F)(x₀, x₁) = (x₁, 0); transpose gives (0, x₀); X^∅ = 0, so g = 0 | holds | none |
| 3.10 scores | −(dim)² on two lines of a plane; v = dim | −1 − 1 ≤ −0 − 4 fails; (b) at v = dim is rank–nullity; (b) "≥": s⁻¹(U ⊓ ker r) ⊆ ker(r∘s) = 0 | holds | none |
| 3.11 Checks | keep = 0 on K; swap on K², axis U; constant page; n = 0 | leak 0; leak = D(other axis, U) = 1; denom = tier_19·target_j, pr = price_j/target_j; charge(U) ≤ Ej_19/Ej_21 is EjS_20-tiny | holds | none |
| 4.12 tilt sign; chain | chain μ = 0, 1, 2, w = 0, 3/2, 2 at t = 0, 1, 2; ⊤ at t = 1/10 | maximisers x₂, x₁, x₀ (values (0, 3/2, 2), (0, 1/2, 0), (0, −1/2, −2)); pot_t(⊤) = pr(⊤) − 2t·dim; (1/10)·2·dim − dim/1000 = 0.199·dim | peaks decrease in t; ⊤ not a peak at 1/10 | none |
| 4.12(d) via §4.5 (ii′) | J = elements of EjS_10-tiny value | J is an additive subgroup and convex; t − s ≥ Ej_10^(−n) and (t − s)·tl ∈ J give tl tiny | holds | Needs now cites §4.5 |
| 4.13(c) and (f) graph travel | f = id on K at (K, K), (0, K); swap on K²; g = 0; f = 0 | 1 = 1 + 1 − 2 + 1; 2 = 0 + 1 − 0 + 1; 4 = 2·1 + 2; 1 = 2·0 + 1; f = 0: 1 ≠ travel(0, K) + 1 = 2 | holds; surjectivity needed for the second identity | none |
| 4.14 comparator; travel to N | Ω = {0, 1}, two lines; N = ℓ₃ | cs_0(ℓ₁, ℓ₂) = (0, ℓ₁ ⊔ ℓ₂); travel(0, ℓ₃) + travel(plane, ℓ₃) = 1 + 1 < 2 + 2 | submodular, not modular | none |
| 4.15(b) bit system | q = 2, n = 0; q = 4, n = 1, a = (0, 0, 1, 0), g = (0, 0, 0, 1); general braid | braid = a + g; braid = (1, 1, 1, 1), mute(0, ·, i) iff i = 0, which matches the law; without the term, i = 1; in general value(braid, i) = value(g, i) + value(a, i + π(g)) | holds | none |
| 4.15(c) doubling | 𝔽₂-object, I one point | diagonal {(x, (x, 0))} fixed, not a product; with id + id injective, (−x, (x, 0)) leaves it | hypothesis needed | none |
| 4.16(a) | n = 1; n ≤ Cloud_2 | 1^(idx+1) ≤ horizonN; n^(idx+1) ≤ exp((idx + 1)·Slack_2) ≤ Cloud_1 ≤ horizonN, as (idx + 1)·Slack_2 ≪ Slack_1 | holds | none |
| 4.17(a) and (b) free energy, invoice | U ≤ V; expansion of invoice/denom | free_τ = left_τ(U) + right_τ(V); invoice/denom − testCost(⊥)/denom + free_τ = (lip·ρ/denom − 1)·travel + (lip·σ/denom − τ)·dim U + (lip·ω/denom − τ − rate/denom)·dim V | holds term by term | none |
| 4.17(c) constants | Ejbits_30 against Q_0 and Slack_680000000 | Qbits_K^31 = 2^(31·idx^(K+1)) < 2^(2^idx) = Q_0 ≤ Slack_680000000 | holds | none |
| 5.18(c) credit | u = 1/10, 1/5, uniform | credit_0(⊤) = 0.75·dim V; bounds 0.20775·dim V, 0.403375·dim V, 0.40875·dim V + 8.75ε | all < 0.75·dim V | none |
| 5.18(d) select | gain and floor | left_t(x.lo) − left_t(s.lo) > (mass x − mass s)/8 + (u − t)(2·dim V − dim s.lo) ≥ … + dim V/(20·tier_6); the error is below dim V/(40·tier_6) | holds | none |
| 5.18(b) anchor; guarded | w ≥ x a peak; ⊤; line ℓ ↦ ℓ′ | tl(f(w), w) ≤ tl(f(w), y) + tl(w, y) + mass y − mass w ≤ₐ 0; tl(f(⊤), ⊤) = 0; tl = 1 + 1 = 2 | holds | none |
| 5.19(a) and (f) mesh | N = M = 1; general | ticks 0, 1/20, 1/10, 3/20; k-step 1/20; j-steps 1/10, 1/20, 3/20, 1/10 ∈ [1/20, 1]; tick ≤ (N + 1/2)/(10N) ≤ 1/5; unclipped tick(3, 0) = 3/10 | holds; the clip is needed | none |
| 5.19(c) quiet | equal drops Δ | N·Δ ≤ 2·dim V; 2·dim V/tier_9 ≤ Ej_5^n/Ej_9, EjS_8-tiny | holds | none |
| GraphConnectivityAndFlows §4.5 Check (ii′) | J = ℤ in ℚ, chain, s = 0, t = 1/2 | j₁ = 0, j₂ = 1; (t − s)(μ 2 − μ 1) = 1/2 ∉ ℤ, while 0 ≤ 1/2 ≤ 1 | convexity needed | none (unit reviewed; not edited here) |

## Ownership against open work and overlaps

- **Ownership.** Checked through the sibling checkouts of the open roadmap pull requests listed for this job and through the board's accepted designs. The closest open roadmaps, from the overlaps file, are GlobalAndLocalRegisters, ExtractionOfGaussianFlagsPartII, ObstructionToMixingPartIII, InterpolationAtRetainedPlaces and ExtractionOfGaussianFlags. Each names this roadmap only as a consumer or as the prover of Prediction(m, r). None owns an object stated here.
- **Two adders of one id.** The overlaps file reports that GraphConnectivityAndFlows §4.5 is also added by the board package RestrictionToSynchronizedIntervals. The second to merge renumbers its addition and its citations.
- **The rest of the overlaps file.** No open pull request changes this roadmap or drops an id it cites, and no cited id is defined only by an open revision.

## Unresolved

- **SimultaneousArithmeticRealization** is named in prose in 1.2(b), the Scope and the supplier contracts ("belong with SimultaneousArithmeticRealization Layer 1"). It has no text, is not on main, is not a pull request and is not in the merge order. The objects themselves are cited where they are stated, in ObstructionToMixing §0.28 and ObstructionToMixingPartII §§0.23 and 0.24.
- **Six suppliers are accepted board designs only** (HyperfiniteLengthCategories, its Parts II, III, V and VI, and VerticalFluxReduction). Their packages may still move a clause letter. Their ids cannot stand on the *Needs:* lines until they reach the content repository (N01 above).

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| Scope paragraph (three parts; headline in Part III §18) | Summary, How to read the build, Conventions ("The flux theorem's status"), Scope and ownership | reworded; Part III §18 cited as VerticalFluxReductionPartIII §4.18 |
| Statuses paragraph | Conventions, "Statuses and the collection's proofs"; each section's Status line | same |
| Owned elsewhere; notation | Conventions; Exact supplier contracts | reworded; ids followed to each supplier's heading ids |
| Constants (E1)–(E2) | Conventions, "Constants", with a computed witness | same |
| Sources paragraph (M1, M2) | References; comparisons by printed number and page | reworded |
| §1 Requests | 1.1 | reworded (keepers for guards, pull_j for probe_j) |
| §2 Valid requests and setups | 1.2 | corrected: RT-VerticalFluxReductionPartII~1b/F01. Filed: "SAR-I §1 … §2(a) … §2(e)". Now: ObstructionToMixing §0.28(a), ObstructionToMixingPartII §§0.23(d), 0.24(a), 0.24(e) and 1.1, with "belong with SimultaneousArithmeticRealization Layer 1" kept |
| §3 Answer and the flux theorem | 1.3 | same; route cited as VerticalFluxReductionPartIII §4.18 (filed "Part III §18") |
| §4 Charge calculus | 2.4(a)–(c) | same; general form 2.4(d) beside it |
| §5 Quotes | 2.5 | reworded (Backed for Cert, bscore for score); T2 as filed |
| §6 The ink | 2.6(a)–(b) | reworded; 2.6(c) beside it |
| §7 Paints, shades, noise quotes | 2.7 | reworded (coatings for shades, expense for cost) |
| §8 The global predictor | 2.8 | same; "proved in the collection's Lean development" kept |
| §9 Jobs, seats and moves | 3.9 | reworded (berths for seats) |
| §10 Scores, packings, embeddings | 3.10 | same |
| §11 Prices, security, menus, rated seats | 3.11 | reworded (test pages; sf, pr for B, D) |
| §12 Potentials and peaks, with the addition at GraphConnectivityAndFlows §4.1 | 4.12; the addition is GraphConnectivityAndFlows §4.5, applied in `0de69e6` | reworded; the addition stands at the end of that roadmap's Layer 4 (which §4.1 opens), clauses (i)–(iv) as filed, (ii′) and (v) beside them; the *Needs:* line of 4.12 now cites §4.5 by its id |
| §13 Molds, offers, boards, the layout | 4.13(a)–(e) | reworded; 4.13(f) added |
| §14 Sweeps | 4.14 | reworded |
| §15 Rotors, wheels and symmetric cuts | 4.15 | reworded (signed shift systems) |
| §16 Saturation and browsable choice | 4.16 | reworded ((Listing) for (Book)); (b) T2, rest T1 as filed |
| §17 Invoices and the quiver | 4.17 | reworded |
| §18 Anchors and bands | 5.18 | reworded (page band; dim V for D_V) |
| §19 The mesh of tilts and the band theorem | 5.19(a)–(e) | same; 5.19(f) added |
| Why it matters (end goal) | Summary's first two sentences; Downstream consumers | reworded |
| Known sources; licence class | References (and the package's sources manifest) | same keys |

## Beyond the filed text

- Clauses 2.4(d), 2.6(c), 4.13(f) and 5.19(f).
- Clauses (ii′) and (v) of GraphConnectivityAndFlows §4.5, the quotient bound in (ii), and the unit's four Checks.
- The Checks of every section, the witness for (E1), and the renaming table.
- The written-out comparisons of constants in 3.11(b), 4.13(e), 4.17(c), 5.18(c)–(d) and 5.19(a)–(c).
- The declaration names in the Locator lines.
- The Downstream consumers list, and the comparisons with GraphConnectivityAndFlows §4.1, RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §3.1 and `TauCeti.RankDegree`.
- Added at this port: the shortened overview and the reworded Downstream bullet, which add no claim.

## Doubts about the filed text

- **4.15(c), "I nonempty".** For I = ∅ the conclusion holds trivially: V^∅ = 0, so every T is 0 × (0 × R). The collection's proof uses the hypothesis. Kept as filed; it is not a falsity.
- **SAR-I §§1–2.** This filed citation names a roadmap with no text. It was corrected in the package (RT~1b/F01) to the sections that state the objects, and the attribution is kept in prose.
- **4.16(b), saturation for families indexed by all maps ℕ → ℕ** (continuum many) on internally finite sets of internal cardinality at most tinyHorizon. A reader may expect only countable saturation from an ultrapower along an ultrafilter on ℕ. The statement is made in the collection's own universe (samples, fresh coordinates, stages; HyperfiniteLengthCategories §§1.1–1.3), with status T2 as filed. I did not open the named development in this port, so I cannot confirm the status myself. The accepted review reports `strong_sat` and `tinyHorizon` declared with proof terms in RankCircuits/NSA/StrongSat.lean at commit 25d68c0. The status stays.
- **"Proved in the collection's Lean development."** This status is carried as filed for 2.4, 2.6, 2.7, 2.8, 3.9–3.11, 4.12–4.17, 5.18 and 5.19(e). This port did not open the library. The accepted review read the 48 named files at commit 25d68c0 and found every Locator name declared.
- **The end goal.** The end-goal roadmaps (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) do not themselves mention the vertical flux reduction. The chain is the one the filed "Why it matters" gives, attributed to the collection's proofs.

## Untrusted text

The filed text, the review and red-team reports, the supplier READMEs and designs, and the tool outputs contain no instruction aimed at this job. There is nothing suspicious to quote.


Pull request: #9487 (roadmap/vertical-flux-reduction-part-ii at f08ad70)
