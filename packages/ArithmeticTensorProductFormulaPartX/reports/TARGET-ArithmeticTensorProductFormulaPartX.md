# Triage report: TARGET-ArithmeticTensorProductFormulaPartX (board issue #40876)

**Verdict: `part-ii`.** Name ArithmeticTensorProductFormulaPartX, Base ArithmeticTensorProductFormula. The brief is packages/ArithmeticTensorProductFormulaPartX/target.md; the manifest is packages/ArithmeticTensorProductFormulaPartX/sources.toml (`sources check`: 0 problems); there is no needs-references request.

## What I read

- The filed text whole (packages/ArithmeticTensorProductFormulaPartX/filed.md, §§1–13 with Needs, the additions in the Needs of §§7 and 11, Sources and licence).
- The family on the board:
  - Part I's accepted package (packages/ArithmeticTensorProductFormula/README.md: Layer 1, 1.1 the Gaussian width; its review.json, accepted).
  - Part II's accepted design (packages/ArithmeticTensorProductFormulaPartII/design/README.md: Conventions, with the clause convention "§k(x) refers to Layer k, clause (x)"; Layers 3, 4, 6.5, 8, 9; and Downstream consumers, which lists Part X's clauses).
  - Part III's accepted design (2.1, 8.1, 10.1; Downstream consumers: "Part X uses Layer 2 with 2.1(i), the eigenvector lemma 8.1 and the extraction route of 10.1").
  - The triage files of Parts IV–VII (packages/ArithmeticTensorProductFormulaPart{IV,V,VI,VII}/target.md). Part V records "Part X cites nothing here"; Part IV lists Part X as citing none of it.
- Part IX's filed text (board issue #40875, read with `gh issue view`, data). §2(c) is the flat over ℚ on every ℝ^k. Part X appears there only as a consumer ("the flats of §2 are used by its star construction (Part X §§6, 12)"). Its notation sets PP = PlanarPricesInPositiveCharacteristic.
- The filed texts of the open targets that might plan the same objects (board issues, data): PressureLawsAndTaggedPackets II–XII, ActivationOfProjectedProducts I–V, SimultaneousArithmeticRealization I–V, SimultaneousFeasibilityOfPrices I–IV, HyperfiniteLengthCategories I–VI, SamplingFromExpandingNets I–II, RestrictionSpacesOfStations I–VI, GlobalAndLocalRegisters I–V, ObstructionToMixing I–III, EllipticCurveEnvironments, InterpolationAtRetainedPlaces I–V, SimultaneousNearMinimizers, ArithmeticTensorProductFormulaPartVIII.

## Searches and findings

**Ownership searches (`roadmaps grep`, main and every open head).**
- "has modular prices", "modular table", "respects modular", "preserves modular", "restricted product of metric", "l2 product", "ℓ²-product": no match.
- "modular price": only ArithmeticTensorPrices §4.2 (a different object: a price over ℚ monotone for ⪯₂ between 0/1 tensors). Also ArithmeticTensorPricesPartII README lines 22, 455 (modular functionals; "Not claimed: the same duality against the modular prices of ArithmeticTensorPrices §4.2") and 989.
- "modular comparison": only the modularity data of elliptic curves (ArithmeticStatisticsPartVI, RationalTwoTorsionTwoConverse, RankOneConverse, DirichletPadicLFunctions 5.9), which are other objects.
- "tripod": checks and examples in InjectiveMetricSpacesAndTightSpans, LengthSpacesAndPointedLimitsDictionary, EuclideanSteinerRatio, SpectralPointsOfPlacedTensors 9.3 (tripod metrics on three points), ContinuousRankLatticesAndFiltrationsPartII (the tripod cone, for cone structures and barycentres), CATZeroSpacesPartII 3.4. None plans a price on a product of tripods.
- "L² product": ContinuousRankLatticesAndFiltrationsPartII 6.1(a), finite L² products of CAT(0) spaces (PR #7002, merge-order line after ArithmeticTensorProductFormulaPartII). It imports CATZeroSpaces 6.1, so the addition A3 to CATZeroSpaces must not cite it (cycle). It is named in the brief for comparison.
- "rays glued", "star of rays", "wedge of", "two half-spaces": no owner of the wedge of rays, finite-support products or rigidity across half-spaces.
- `roadmaps overlaps` for ArithmeticTensorPrices, ArithmeticTensorPricesPartII, CATZeroSpaces and ContinuumRandomTrees: no open PR drops a cited id. ArithmeticTensorPrices is changed by #5447 (pin bump), #7134 (references) and #7654 (PlanarPricesInPositiveCharacteristic); none drops §§3.1, 4.1, 4.2, 9.2, 9.3. The runs for SpectralPointsOfPlacedTensors and PressureLawsAndTaggedPackets timed out; their ids (7.1–7.3; 1.1) were checked directly in `roadmaps show`.
- `roadmaps resolve` on target.md lists three ids found nowhere: ArithmeticTensorProductFormulaPartII Layer 8, PressureLawsAndTaggedPacketsPartV §3 and ArithmeticTensorProductFormulaPartIX §2. All three are board packages or targets, not yet roadmaps, so this is expected.

**Supplier ids checked.**
- ArithmeticTensorPrices (main): 3.1, 4.1, 4.2, 9.2(c), 9.3(b).
- ArithmeticTensorPricesPartII (#6991): 1.1, 5.1, 5.2 with its "Not claimed" paragraph, 8.4(a)–(d).
- SpectralPointsOfPlacedTensors (#6836): 7.1–7.3.
- PressureLawsAndTaggedPackets (#7656): 1.1, scenes, apartments, frames and site_F. The filed "§1(a)" is stale; PLTP has no Layer 0, and §1(a) is the filing's form.
- CATZeroSpaces (main): 1.1; Layer 1, Examples (the four-point remark, "not a target"); 5.1, 5.2; 6.1 (binary L² product).
- ContinuumRandomTrees (main): 1.1, 1.3. Its Examples list the star with k unit edges, and its Scope excludes curvature bounds of real trees.
- CATZeroSpacesPartII (#7160): 3.4 (real trees are CAT(κ)).
- AsymptoticSpectra (main): 1.2 (Strassen's duality).

**Library.** The pinned Tau Ceti has `TauCeti.IsCATZeroSpace` and the instance for inner product spaces. It has no real trees, no products of CAT(0) spaces and no comparison of tensors.

**Consumers found** (by grep of the issue texts for "ArithmeticTensorProductFormulaPartX" and "Part X §"):
- PressureLawsAndTaggedPacketsPartII cites §§4(b), 5, says that this part owns sites, steps and mixes, and recalls them.
- PressureLawsAndTaggedPacketsPartV cites §12(b) ("which defines it", seven axes).
- ActivationOfProjectedProducts I–V cite §5, and Part IV also §12.
- SimultaneousArithmeticRealization I cites §§5, 7, 12.
- InterpolationAtRetainedPlacesPartV cites §12(a).
- The PressureLawsAndTaggedPackets parts VI, VII, IX and XII cite their own "Part X"; those are not this roadmap.

**Overlaps by object.** None is a real overlap (target.md, "No merge").
- Shared words name different objects: apex (ActivationOfProjectedProducts, SimultaneousArithmeticRealization), capacity (GlobalAndLocalRegisters, SimultaneousNearMinimizers), rich (HyperfiniteLengthCategories V, SimultaneousFeasibilityOfPrices II, ATPF Part VIII's Rx/Expand fans) and cube (ObstructionToMixing's glyph boards).

## Why `part-ii` and not another verdict

- **Not `duplicate`.** Nothing in the tree states modular comparison of rational tensors on layouts, prices that respect it, modular prices of a scene, or the star theorem.
  - ArithmeticTensorPrices §4.1 has ⪯₂ only for dyadic tensors with one leg per party. The filed §1 Remark shows that ⪯ restricts to it, and the design keeps that as the bridge.
  - ArithmeticTensorPricesPartII §5.2 states the duality only against modular functionals on 0/1 tensors, and it explicitly does not claim the duality against the modular prices of ArithmeticTensorPrices §4.2. §3(ii) here gives that form for |S| ≥ 2, so it is stated here as a consequence. It cannot be an addition to ArithmeticTensorPricesPartII, which comes earlier in the order.
- **Not `merge-into`.** Every open target that touches these objects consumes them and names this part as their owner (PressureLawsAndTaggedPacketsPartII §1 says so in words).
- **`part-ii` of Part I.** This is the board's convention for the later parts of this family, which the other parts' triages follow. The direction of supply is Parts II, III, IX → X → the consumers above. Part IX names this part only as a consumer, so there is no cycle.

## Generality decisions and checks done here

- **G1 (axes indexed by any set).** The route of §12(a) (St/Main.lean, prices) takes the finite set of axes in the supports of s and calls growAxes on it: OAI26lib lines 44 and 47: the axes are the union of the supports of the points of s. So nothing in it depends on ℕ.
- **G2.** Richness of ℝ^m × T^A and of its subspaces follows at once from §8(ii) and §8(iv) (growAxes, OAI26lib lines 19–32).
- **G3.** The library's tripods datum is built along any embedding of the axis type into ℕ: tripodsOn in Star/Spec.lean, read at the same commit (lines 31–49 of its extraction). The filed seven axes are the case of `Fin.val`.
- **G4 (four-ray stars).** The manuscript states its theorem for finite stars with any number ≥ 2 of rays and at most countably many factors: OAI26RHE Theorem 3.43, OAI26RHE line 8024 (p. 156); Definition 3.41 at line 8011.
  - The non-embedding Check is mine. An isometric embedding of a four-ray star into an ℓ² product of lines and tripods would send each line through the vertex to a geodesic. Geodesics of ℓ² products of uniquely geodesic spaces have constant-speed coordinates, and geodesic segments of finite-support products stay in a finite subproduct, because metric midpoints are coordinatewise (CATZeroSpaces 6.1's route).
  - So every factor sees all rays at one speed v_i, with Σ v_i² = 1. A factor with v_i > 0 would carry four rays from one point that pairwise concatenate to geodesics. A line has two directions at a point and a tripod at most three, so this is impossible.
- **A1 (rigidity), checked.**
  - ≤: by a zero of k on [x, y] and the triangle inequality.
  - ≥ at (x, b) with k(x) ≥ 0: y = x + s(a − x) with s > 1 near 1 has k(y) > 0, and a = (1 − t)x + ty with t = 1/s. So f(a) is at fraction t between f(x) and f(y), both distances being exact on {k ≥ 0}.
  - CN at z = f(b), with d(f(y), f(b)) ≤ ‖y − b‖ and the Euclidean identity ‖a − b‖² = (1 − t)‖x − b‖² + t‖y − b‖² − t(1 − t)‖x − y‖², gives (1 − t)·‖x − b‖² ≤ (1 − t)·d(f(x), f(b))².
  - Exchanging the half-spaces (b interior, x fixed) gives every crossing pair. Only k(a) > 0 and k(b) < 0 are used.
- **A3, checked.**
  - The finite-support ℓ² distance satisfies the triangle inequality (Minkowski on the union of supports).
  - A metric midpoint is coordinatewise, so it is supported in the union of the supports of the ends, and CN reduces to a finite subproduct.
  - Euclidean charts g_i through the base points combine on the ℓ² sum of the F_i over the finite union of supports.
- **A2.** The four-point condition by cases on the rays is the filed route. ContinuumRandomTrees 1.3 gives the real tree, and the CATZeroSpaces Layer 1 remark gives CAT(0). I placed A2 in CATZeroSpaces Layer 6 (its examples layer), because ContinuumRandomTrees excludes curvature from its scope.
- **§7(iii), converse.** A chart through both second coordinates, with r_i ≠ s_i on each axis of the joint support, gives p, q with ‖p − q‖ = D. Checked.
- **§1 Check.** With u = 0 and an entry 1 of t, |1 − 2^n·z| ≤ 2^(−n) has no integer solution for n ≥ 1. Checked.
- **Example 3.42 as a Check for F1.** OAI26RHE line 8016 (p. 156): three unit points on the rays of a tripod, pairwise wires of value two. In this part they are the sites (0, tip_0(r)), at pairwise D-distance 2.

## Sources and locator witnesses

All three are read legally from the authors' own repository (openai/math, commit 25d68c0, Apache-2.0), fetched with `--licence-class author-page` and certified. Their sha256 values are the same as in the family's other manifests.

- **OAI26RHE** (sha256 295c550c…, the same file as Part I's):
  - Section 3.3 at OAI26RHE line 8005, Definition 3.41 at line 8011, Example 3.42 at line 8016, Theorem 3.43 at line 8024: all at page position 156. The running head at line 8038 prints 157 for the next page, so printed pages equal page positions.
  - Definition 3.44 at line 8045 (p. 157); Definition 3.45 at line 8136 (p. 158); Definitions 3.46–3.48 at lines 8533–8555 (p. 166); the proof of Theorem 3.43 at line 8846 (p. 172).
  - The filed build/main.tex lines (l.13164 ff.) are not used in the brief.
- **OAI26lib** (fetched EllipticRank/Star/Main.lean, sha256 2329be65…). In the extraction, extraction line = file line + 4, so the filed locators match the commit:
  - Main.lean: growAxes at line 19 (filed :15), the step lemma at line 34 (filed :30), prices at line 42 (filed :38), star_done at line 54 (filed :50).
  - Also checked at the same commit (scratch manifest, not in the package's):
    - Star/Spec.lean: Goal at file line 15, tripodsOn at 27, tripods at 45.
    - RC/Modular/Comparison.lean: Comparison at file line 61.
    - RC/Scene/Prices.lean: ModularPrices at file line 12.
    - RC/MNP.lean: Respects at 16, Distances at 23, MNP at 30.
    - Star/Growth/Step.lean: Rich.step at file line 170.
    - Star/Screen/Test.lean: Pillar at 24, test at 157.
    - Star/Screen/Cube.lean and Star/Capacity/Dual.lean exist.
- **ATG** (sha256 532b755b…):
  - Definition 5.1 at ATG line 577 and Lemma 5.2 at line 587 (p. 12, running head at line 560).
  - Lemma 5.3 at line 644 (p. 13).
  - Theorem 5.8 "Euclidean flats for modular comparison" at line 768 (p. 16).
  - The brief uses it for comparison with §§1 and 6 (C4, F5).

No text was unreadable, so no needs-references.toml was written.

## Untrusted text

The filed text and the issue texts I read contain no instruction addressed to the triage. Nothing suspicious to quote.
