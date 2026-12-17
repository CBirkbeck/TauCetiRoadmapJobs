# Package report: PKG-ArithmeticTensorPricesPartII

Files written:

- `packages/ArithmeticTensorPricesPartII/README.md`
- `packages/ArithmeticTensorPricesPartII/Suggested.lean`
- `packages/ArithmeticTensorPricesPartII/metadata.toml`, with `topic = "math.NT"`, the topic of the ArithmeticTensorPrices package that this roadmap continues.
- `packages/ArithmeticTensorPricesPartII/additions.json`, which is `{"additions": []}`. The accepted plan has `gaps: []`, and the package found no missing supplier statement.

Changed: `sources.toml`. Only wording changed: "design section", "design 5.1" and the like now read "README section", "README 5.1". There are no new keys and no new locators. The five works and their `cited_for` lists are unchanged. A scan of the README by section finds exactly these lists, with OAI26lib in 9.3 now named by its key (see below). `sources check` reports 0 problems.

Unchanged: `design/plan.json`, `design/README.md` and `design/review.json`.

No `needs-references.toml` was written.

The README is the accepted design in package form. Every layer and every target is kept, with its numbering and headings unchanged (29 sections, the same `##`/`###` headings as the design), as are all 29 **Checks.** blocks and all nine Examples and Dependencies paragraphs. The edits:

- **Summary.** Five headline bullets became four, each stated with its hypotheses: implications among the predicates; wire geometry; duality and the crossing rule; existence of arithmetic geometric prices. Convexity in the placement moved into the layer guide, as it is not a headline. The neighbours are named in one sentence (ArithmeticTensorPrices, SpectralPointsOfPlacedTensors, AsymptoticSpectra, CATZeroSpaces, GlobalNumberFields), and SubspaceTheorem is named in the layer guide. The Summary has no Lean identifiers and no section numbers.
- **Conventions.** A new bullet, "Formal statements", records:
  - the grouped-form encoding of ArithmeticTensorPrices, with `pad` and `moveSites`;
  - that the supplier definitions are restated in the Lean file;
  - the plane and the parties of `Fin 4`;
  - the `normAbs` normalisation with `localWeight`;
  - the list of statements in the Lean file, and the four that are not, with the reason.
- **Lean names.** Each Lean declaration is named in a "Lean:" sentence at its section: 1.2, 2.1, 2.2, 2.3, 2.4, 5.2, 6.1, 6.2, 8.1, 8.2, 9.1, 9.2 and 9.3. Sections 1.1, 3.3 and 8.4 say that they are not stated in the Lean file.
- **Review notes** C01–C04 and N01 of REV-DESIGN~6 (below).
- **9.1, Generality.** A new paragraph (see corrections).
- **8.1.** "an optional terminal" now reads "either no terminal or a terminal" (house style; same meaning).
- **9.3.** The SpectralBooks folder is now cited as "OAI26lib (folder lean/OAI/LinearAlgebra/SpectralBooks)", so the key appears where the manifest's `cited_for` already lists 9.3.
- **Scope.** The C02 paragraph, and a new paragraph "Nearby objects" (see the duplication sweep).
- **Supplier contracts.** Added the pinned names used by the Lean file:
  - Mathlib: `Equiv.addRight`, `LinearEquiv.smulOfNeZero`, `NumberField.InfinitePlace`, `IsDedekindDomain.HeightOneSpectrum`, `ringChar`;
  - Tau Ceti: `Matrix.kroneckerPi`, `TauCeti.GlobalNumberFields.normAbs`, `TauCeti.intrinsicVolume`, each with its file.

## Headline theorems

| headline (README Summary) | section | status | Lean name |
| --- | --- | --- | --- |
| The obstruction at fixed rates implies the height inequality | 2.1 | stated | `IsLocalPrice.heightInequality_of_hasArchObstruction` |
| The height inequality and the upper-price bound give the product formula | 2.2 | stated | `IsGeometricPrice.productFormulaAt` |
| The product formula passes to subfields | 2.3(a) | stated | `ProductFormulaAt.comp` |
| By an ultralimit, to one geometric price over every field of characteristic 0 algebraic over ℚ | 2.4(a) | stated for geometric prices, as the Summary says | `exists_isGeometricPrice_forall_productFormulaAt` |
| Wire laws of prices over every field | 6.1 | stated | `IsPrice.isBusemannConvex_and_crossingInequality` |
| Tensor-free metric theorem | 6.2(a) | stated | `IsWireMetricClass.dist_mem` |
| Duality of ⪯₂ and modular functionals on 0/1 tensors | 5.2 | stated | `dyadicLE_iff_forall_isModularFunctional` |
| The two-error crossing rule fails | 8.1 | stated | `not_crossingRule` |
| A non-tree modular functional on four parties | 8.2(a) | stated, at the crossing pairing | `exists_isModularFunctional_not_treeLike` |
| A geometric price over ℂ with a height obstruction | 9.1 | stated | `exists_isGeometricPrice_hasHeightProperty` |
| Obstruction at all rates and the bound by UP_ℂ | 9.2(a) | stated | `exists_isGeometricPrice_hasArchObstruction` |
| One price with all predicates, placewise choice and residue recovery | 9.2(b) | not statable as one statement | its clauses other than 3.1 and 3.3 are the three stated above (2.1, 2.2, 9.2(a)) |
| A Euclidean price system with shared-bit price V₁ over every field of characteristic 0 | 9.3(b) | stated (first clause) | `exists_priceSystem_sharedBitPrice_eq` |
| No cheap resolutions over every field of characteristic 0 | 9.3(c) | stated | `not_hasCheapResolutions` |
| Translation invariance (layer guide) | 1.2(a) | stated | `IsLocalPrice.map_addRight` |

Not statable at the pins (Mathlib 9a422c5b43, Tau Ceti f98bd9c3c2):

- **1.1, joint convexity, and 1.2(b), subadditivity.** The placements (1 − t)·x + t·y and x + y may send distinct legs of a tensor to one site. A function of placed tensors is carried in Lean, as in ArithmeticTensorPrices and SpectralPointsOfPlacedTensors, as a function of the grouped tensor on a finite set of sites. Merging legs at a site needs the grouping of SpectralPointsOfPlacedTensors 1.1, an encoding of products of index sets through `finPiFinEquiv` that neither Mathlib nor Tau Ceti has. 1.2(a) is statable because a translation is a bijection of the sites (`moveSites`).
- **3.3, residue recovery, and so 9.2(b) as one statement.** The midpoint rule of 3.2 places T at (x + y)/2, which may merge legs as above. Placewise choice (3.1) is a clause of 9.2(b) and is not restated separately.
- **8.4(d), the dual-test price on the plane.** The transaction law and "asymptotically below" transport tensors along arbitrary maps of sites, again merging legs.

These are the reasons the module docstring of `Suggested.lean` gives.

## What the README could not support, and corrections

The README supports every headline. Nothing was moved out and no statement was weakened. One addition:

1. **9.1, every number field.** The library's HeightObstruction (Transcendence/Schanuel/TensorHeight/Obstruction.lean) quantifies over subfields K ⊆ ℂ with `Complex.I ∈ K`, while 9.1 claims every number field K ⊆ ℂ. The route of 9.1 goes through 9.0(b)–(c), which the README states for every K. To keep the claim independent of how the library's internal steps use i, 9.1 now has a "Generality" paragraph, which proves that the property over L = K(i) implies it over K for the same H:
   - put a′_ρ = a_(ρ restricted to K), so that Σ_ρ (a′_ρ + b) = [L : K]·Σ_σ (a_σ + b) < 0;
   - the witnesses E over K serve over L, since ‖ρ(E)‖ = ‖σ(E)‖;
   - integrality above 2 in K implies integrality above 2 in L.

   The Lean statement takes any embedding σ : K → ℂ.

The Lean statements make five readings explicit, each recorded at its section:

- *Integrality above 2 (9.1).* 2^(−k)·E is integral at every place above 2 exactly when d·2^(−k)·E is integral for some odd integer d. One direction: if d is odd, d is a unit at every place above 2. The other: the ideal of O_K of elements a with a·y integral is prime to 2, so it contains an element a outside every prime above 2. Its norm N(a) lies in the ideal, and N(a) is odd, because the absolute value of N(a) is the index of a·O_K, a product of norms of primes not above 2.
- *Modular functionals (5.2).* They are real functions on all rational tensors whose restriction to nonzero 0/1 tensors has the two laws. Invariance under relabelling follows from monotonicity, since permutation matrices are dyadic of height 0.
- *8.2(a).* The violation is stated at the crossing pairing. Every violation of the four-point condition by a pseudometric uses four distinct parties, and a relabelling moves it there.
- *X_w (8.1).* `crossingTensor` w differs from the X_w of ArithmeticTensorPrices 5.1 by a relabelling of the indices at each party, which the tables absorb.
- *Samples (2.2, 2.3).* A sample at (ι, t, v) has exponent t/n_v of `normAbs`, as in ArithmeticTensorPrices. n_v is `localWeight` v = −log_p `normAbs` v (p), with p the residue characteristic.

## Review notes applied (REV-DESIGN~6)

- **C01** (6.1 and 6.2, route detail). Applied with the reviewer's words, the library names written as prose in parentheses as in the other locators:
  - 6.1: "step 2 and the API are written here in full; step 3 is outlined here and is a theorem of WireGeometry/Crossing.lean (unbalanced, with Landscape.split, Landscape.couple and Landscape.joint)";
  - 6.2: "the outline is written here; steps 1–3 are theorems of WireGeometry/Comparison.lean (Family.cat, Family.plane) and step 4 of WireGeometry/Kirsz.lean (insert, extend)".

  The plan entries still say "in full", because `plan.json` is not edited in this job.
- **C02** (Scope). Replaced by a paragraph that matches ArithmeticTensorPrices at its head and names the sections that treat each item it lists:
  - wires from grids of triangle labels: 7.1;
  - the multiplicity obstruction: 8.3(b);
  - transitivity and duality of ⪯₂: 5.1, 5.2;
  - the crossing rule on four sites: 5.3, 5.4(e);
  - block discounts on more than two points: 7.2, 8.2(c);
  - convexity and translation invariance: 1.1, 1.2;
  - the implications among the predicates: 2.1, 2.2;
  - residue prices: 1.3, 2.3(b);
  - field change: 2.3, 2.4;
  - dual-test prices: 8.4.

  The paragraph says that the crossing rule is stated against modular functionals and spectral points over ℚ, not against modular prices, for the reason given in 5.2. It also records that ArithmeticTensorPrices lists tree decompositions and point counts of adelic balls as owned by no roadmap.
- **C03** (3.3 needs). 2.3(b) is dropped from the needs line of 3.3 and from the Dependencies of Layer 3 ("3.3 uses 1.1, 3.2 and …"). `plan.json` still lists `target:2.3` among the prerequisites of 3.3, because the plan is not edited here. That edge points backwards, so the dependency check is unaffected.
- **C04** (1.2 locator). Now "Joint/Convex.lean (translation), with ExtendedRiemannHypothesis/Price/Movement.lean (continuous_real_map, the continuity of the price in the placement)". Movement.lean was fetched through the sources service at d8a83e9 into a scratch manifest. The lemma `continuous_real_map` is in it. The plan's locator text is unchanged.
- **N01** (3.3, step 3). The ramification index is now e(v): "values at most −(t/e(v))·ln p … where e(v) ≤ [K:ℚ] is the ramification index of v". e_v(T) keeps its meaning (the entry size) in 1.2 and 1.3.

## Notions moved down from later roadmaps

None. The suppliers and their positions:

- **SpectralPointsOfPlacedTensors** (open pull request #6836) is line 493 of the merge order.
- **ArithmeticTensorPrices** (open pull request #6881) is line 494.
- **This roadmap** is line 495.
- **On main:** AsymptoticSpectra, CATZeroSpaces and SubspaceTheorem; GlobalNumberFields is in the completed folder.

The supplier sections that the Lean file restates were read at the heads of #6881 and #6836:

- ArithmeticTensorPrices 3.1, 4.1, 5.1, 8.1–8.5, 11.1 and 12.1;
- SpectralPointsOfPlacedTensors 1.1, 1.2, 4.1, 5.1, 6.1, 8.1 and 9.2.

Every restated definition has the same body as in the supplier's `Suggested.lean` at those heads, checked mechanically on the whitespace-normalised text. They differ only in the docstrings, in where the binders sit (section variables against explicit binders, in `DyadicLE`, `label`, `PriceSystem.sharedBitPrice` and `firstIntrinsicVolume`), and in the name `J` for the parties in `IsPrice`:

- from ArithmeticTensorPrices: `IsNonzero`, `pad`, `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`, `archNorm`, `arch`, `HasArchObstruction`, `HeightInequality`, `IsSample`, `IsPClose`, `IsDyadic`, `IsDyadicOfHeight`, `DyadicLE`;
- from SpectralPointsOfPlacedTensors: `label`, `IsPrice`, `PriceSystem`, `PriceSystem.sharedBitPrice`, `HasExactSupply`, `HasShortSupply`, `upperPrice`, `firstIntrinsicVolume`, `HasCheapResolutions`.

`IsGeometricPrice` (ArithmeticTensorPrices 8.5), `ProductFormulaAt` (12.1) and `CrossingRule` (5.1) are written from that README, because its Lean file does not state them. `localWeight` is the n_v of its Conventions.

## Duplication sweep and ownership

No removals. The sweep was by object: on main and on 391 open roadmap pull requests at their heads (`roadmaps grep`, `roadmaps resolve`), and on the pinned Mathlib and Tau Ceti (pattern search over the package sources).

- **Four-point condition.** Three places state it:
  - ContinuumRandomTrees 1.3 (main) defines `FourPointCondition` for a metric space and relates it to real trees;
  - HyperbolicGroups (open) and CoarseGeometryOfGroupsDictionary (open) state it with a constant δ for metric spaces;
  - SpectralPointsOfPlacedTensors 9.2 uses it for wire pseudometrics.

  `IsTreeLike` here is the same inequality for a function of pairs on a type, which need not be a metric. Wire pseudometrics and the members of the class of 6.2 are such functions, so `FourPointCondition` cannot be reused without building a metric space. A new Scope paragraph, "Nearby objects", cites ContinuumRandomTrees 1.3 and restates nothing of it.
- **Busemann convexity.** CATZeroSpaces 2.1 (main) and Tau Ceti `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` state it for geodesic segments in CAT(0) spaces, and 6.2 uses them. `IsBusemannConvex` is the discrete form of 6.1 for a function of pairs, with the points at a fraction of the way given by the function's values. The same Scope paragraph says so. Neither pin has a predicate on functions of pairs.
- **Modular functional, tensor-free metric, dual-test price, geometric price, wire pseudometric, crossing inequality, height property.** The only hits are this roadmap's suppliers:
  - SpectralPointsOfPlacedTensors and ArithmeticTensorPrices, which list these items as treated here;
  - "crossing inequality" in BanachValuedMartingales, StochasticCalculus and ConsecutiveCubeLayers, which are upcrossing inequalities and lattice-layer crossings;
  - "height property" in ArithmeticDynamics, which is a Northcott-type property.
- **Product formula at.** The hits in GlobalFields, CharacterSumsOverFiniteFields, HabiroRings, ClassicalArithmeticCompletion and ModularityAndLanglandsExtensions are the product formula of absolute values, a different object. The product formula of prices is ArithmeticTensorPrices 12.1, restated as `ProductFormulaAt`.
- The overlaps report finds no open pull request that changes this roadmap and no cited id that a pull request drops.

## Adversarial pass

| statement | instances tried | computed values | verdict |
| --- | --- | --- | --- |
| `IsLocalPrice.map_addRight` | cut price across the half-plane p₁ < 0 with value g, a = (−1, 0), b = (1, 0), c = (2, 0); a geometric wire | the cut width is not ‖a − b‖ on pairs; the wire value g before and 0 after translation (both ends in the complement); under V₁ the wire keeps ‖(a + c) − (b + c)‖ = 2 | true; the norm hypothesis on W is needed |
| `IsLocalPrice.heightInequality_of_hasArchObstruction` | K = ℚ, T = 3 at one site, s = {3} | every nonzero Z has H(Z) = 0 > −nδ, so Z = 0; this needs β₃ ≥ −log₂ 3 = −1.5850, and β₃ + arch(3) = β₃ + 1.5850 ≥ 0, with equality at the threshold | true |
| `IsGeometricPrice.productFormulaAt`, `ProductFormulaAt` | K = ℚ, T = 30 at one point, s = {2, 3, 5}, t = 1; s = ∅ | samples give the entry sizes, Σ log₂ abs(30)_p = −4.9069 and arch(30) = 4.9069, sum 0; for s = ∅ the formula is t·arch(T) ≥ 0, true because a nonzero algebraic integer has norm of absolute value ≥ 1 | true; at one point it is the product formula |
| `localWeight` | ℚ at p; ℚ(i) above 5 (split), 3 (inert), 2 (ramified) | 1; −log₅ 5^(−1/2) = 0.5 at each of the two places above 5; 1 above 3; 1 above 2; sums 1 = n_p | right |
| `ProductFormulaAt.comp` | ℚ ⊂ ℚ(i), s = {5} | two places w above 5 with n_w = 1/2; for gaps x₁, x₂ ≤ 0, 1·max(x₁, x₂) ≥ (x₁ + x₂)/2 | true |
| `exists_isGeometricPrice_forall_productFormulaAt` | A = ℚ̄; A = ℂ | ℂ is excluded by `Algebra.IsAlgebraic ℚ A`: for transcendental x the sample values need not lie in a finite set (2.4 Checks) | hypothesis as the README states it |
| `dyadicLE_iff_forall_isModularFunctional`, `IsModularFunctional` | J = {1, 2}, I₂ against ⟨1⟩; φ = log₂ of the flattening rank across {1}; φ = 0 | φ(I₂) = 1 > 0 = φ(⟨1⟩), so I₂ ⪯₂ ⟨1⟩ fails, as ArithmeticTensorPrices 4.2 forces; φ = 0 is a modular functional, so the class is nonempty | true |
| `IsPrice.isBusemannConvex_and_crossingInequality`, `SatisfiesCrossingInequality` | unit square x, y, z, w = (0, 0), (1, 1), (1, 0), (0, 1), t = 1, u = 2, δ = 0, p = m = x, p′ = w, m′ = z; sweep t, u in {1/2, 1, 2}, 39 values of δ, all 256 choices of p, p′, m, m′ | ℓ¹: left 6 against bound 5.2361, fails; Euclidean: 4.2426 against 5.2361; least Euclidean slack over the sweep 0.2929 | the law separates ℓ¹ from Euclidean, as 6.1 says |
| `IsWireMetricClass.dist_mem` | C = cut pseudometrics of a fixed set with pull-backs and multiples; C = ∅ | cut class: sums 2, 0, 2, tree-like, and no cut position for a segment midpoint, so insertion fails; C = ∅ meets every field and has no member, so the non-tree hypothesis fails | hypotheses are not vacuous |
| `IsTreeLike` | Euclidean unit square; rectangle with sides 3 and 4 | 2.8284 > 2; 10 > max(8, 6) | right |
| `CrossingRule`, `not_crossingRule` | D = 1 with the exact resolution | 2^w square terms of load w, tables with entries 0, ±1, e = 0, C = 1, and m = 2^w ≤ 2^(w/1) | the D = 1 clause holds, so the failure needs D ≥ 2 (8.1 Checks) |
| `exists_isModularFunctional_not_treeLike` | violations with a repeated party | x = z: the left side equals the second term of the max; x = y: d(z, w) ≤ d(x, z) + d(x, w) by the triangle inequality of 5.2 | violations use four distinct parties; the stated form loses nothing |
| `HasHeightProperty`, `exists_isGeometricPrice_hasHeightProperty` | T = x, a nonzero algebraic integer at one point | H ≥ 0 on nonzero tensors there forces E = Tⁿ; then log₂ abs(σx) ≤ a_σ and k ≥ −nb give Σ (a_σ + b) ≥ 0 by the product formula | non-vacuous, true at one point |
| the odd-d reading of integrality above 2 | y = 1/3 and y = 1/2 in ℚ | 1/3 is integral above 2, and 3·(1/3) = 1; 1/2 is not, and d/2 is not an integer for odd d | right |
| `exists_isGeometricPrice_hasArchObstruction`, `HasArchObstruction` | T nonzero integral at one point, k = 1 | H(Z) + γ ≤ H(T) = 0 forces Z = 0 and E = T; ‖T‖_w ≤ 2^(−α) at every w would give arch(T) < 0, against arch(T) ≥ 0 | true at one point |
| `exists_priceSystem_sharedBitPrice_eq` | S = {a, b}; three corners of the unit square; one point | price_wire gives ‖a − b‖ = V₁; V₁ = 1.7071, between √2 = 1.4142 and 2; 0 = 0 | consistent |
| `not_hasCheapResolutions` | over ℚ, through 9.3(a) | half the Euclidean distance on the unit square: √2 = 1.4142 > 1 | consistent with SpectralPointsOfPlacedTensors 9.2 |
| 9.1 Generality (new paragraph) | K = ℚ, L = ℚ(i) | the one embedding of ℚ has 2 extensions; Σ is multiplied by [L : K] = 2 and stays negative | true |
| README 3.3 Check | K = ℚ, p = 101, q = 100, w = 2, D = 2 | −4·ln 101 + 2·ln 10⁴ = −18.460 + 18.421 = −0.040 < 0; at t = 1, 13.806 | true |
| README 1.3 Check | f(a)/a for diag(1, 3) under abs(·)₃ | 0.4150, 0.1520, 0.0177 at a = 1, 1/2, 1/4 | true |
| README 8.3 and 8.4 Checks | θ = 1.5×10⁻⁶; rectangle margins | 3×10⁻⁶ + 400·√θ = 0.4899 ≤ 0.5; 8 + 7/8 = 8.875 ≤ 9 and 22·18 = 396 < 400 | true |
| README 2.4/9.2 W-tensor Check | ε = 1/4 | √3 + (1/4)(√3 + 1) = 2.4151 ≤ 2.42 | true |

## Citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | OAI26lib Price/Joint/Convex.lean (translation), Price/Movement.lean (continuous_real_map) | yes; Movement.lean fetched at d8a83e9 in this job | yes | C04 |
| 2.1, 2.2, 2.3, 2.4, 3.1–3.3, 4.1–4.3 | OAI26lib modules named at each section | yes (REV-DESIGN~6, Verified sound) | yes | unchanged |
| 5.1 | ATG Lemma 5.2 (p. 12) | yes | yes: ⪯₂ is a semiring preorder | route written here; does not rest on it |
| 5.2 | FritzVS2 Theorem 2.4 (p. 10) | yes | lead only | unchanged |
| 6.1 | OAI26lib WireGeometry/Crossing.lean, Defs.lean (WireLaws); OAI26 Theorems 3.1, 4.3 | yes | yes; OAI26 analogue only | C01 |
| 6.2 | OAI26lib WireGeometry/Kirsz.lean, Comparison.lean, Defs.lean (Family, MetricResults) | yes; Defs.lean read in this job against `IsWireMetricClass` | yes: closed, pull, smul, insert, laws over nonempty finite types | C01 |
| 7.2 | ATG Theorem 8.1 (p. 27) | yes | analogue only | unchanged |
| 8.1 | OAI26lib Diagonal/PatchCrossing.lean (CrossingRule), Diagonal/Final.lean, Price/TensorHeight.lean | yes; read in this job | yes; the library's rule has integer errors, and step 1 of 8.1 passes from the Gaussian-integer rule of ArithmeticTensorPrices 5.1 (`CrossingRule`) to it | unchanged |
| 9.1 | OAI26lib TensorHeight/Obstruction.lean (HeightObstruction), ThermalPrice/Height.lean (DyadicNormBound); ACT Lemma A.6 (p. 12) | yes; read in this job | yes, for K containing i; the Generality paragraph gives every K | new paragraph |
| 9.2 | OAI26lib HeightProfile.lean, Global.lean; ACT Theorem A.1 (p. 6) | yes | yes; ACT analogue only | unchanged |
| 9.3 | OAI26 Theorems 1.1 (p. 2), 1.2 (p. 3); OAI26lib folder LinearAlgebra/SpectralBooks | yes | analogues only | key now named |
| 4.3 | ACT Theorem A.1 (3) (p. 6) | yes | analogue only | unchanged |

## Elaboration

`lake env lean` on `packages/ArithmeticTensorPricesPartII/Suggested.lean`, run from the content directory, exits 0. It prints exactly 14 warnings, each "declaration uses `sorry`", and no other message. These are the 14 theorems, in file order. The output, with the path made repo-relative:

```
packages/ArithmeticTensorPricesPartII/Suggested.lean:185:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPricesPartII/Suggested.lean:236:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPricesPartII/Suggested.lean:353:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPricesPartII/Suggested.lean:369:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPricesPartII/Suggested.lean:383:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPricesPartII/Suggested.lean:449:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPricesPartII/Suggested.lean:506:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPricesPartII/Suggested.lean:541:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPricesPartII/Suggested.lean:587:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPricesPartII/Suggested.lean:593:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPricesPartII/Suggested.lean:632:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPricesPartII/Suggested.lean:640:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPricesPartII/Suggested.lean:686:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPricesPartII/Suggested.lean:711:8: warning: declaration uses `sorry`
```

The file has 53 declarations: 14 theorems, 8 structures and 31 definitions. No data is sorry'd, and there is no `set_option` and no `lemma`.

**Imports.** Two Mathlib modules (`Analysis.SpecialFunctions.Log.Base`, `NumberTheory.Zsqrtd.GaussianInt`) and three Tau Ceti modules (`Geometry.Euclidean.IntegralGeometry.IntrinsicVolume`, `LinearAlgebra.CoordTensor.Basic`, `NumberTheory.NumberField.Global.Places.Basic`). `#min_imports` on a draft with seven imports dropped `Mathlib.LinearAlgebra.Matrix.Rank` and `Mathlib.NumberTheory.NumberField.InfinitePlace.Basic`. The file elaborates without them. All Tau Ceti object files were present, and nothing was built.

## The `#check @` scratch file

A scratch copy of the final `Suggested.lean` had `#check @` appended, inside the namespace, for all 53 declarations. It elaborates with the same 14 sorry warnings, the 53 signatures and no error. I compared each signature with its README statement. The comparison found no lost binder, no instance taken from the wrong carrier and no implicit argument that cannot be recovered. No change was needed. Examples:

- `pad` and `moveSites` carry no field instance; padding and moving sites use no operation on coefficients.
- `HasArchObstruction` carries `[Field K]` only, as in ArithmeticTensorPrices, since `NumberField.InfinitePlace` is defined over any field. `HeightInequality`, `IsSample` and `ProductFormulaAt` carry `[NumberField K]`.
- `IsGeometricPrice` carries `[DecidableEq K]` for `AbsoluteValue.trivial`. Over ℂ (9.1) the instance is Mathlib's noncomputable one, and over a subfield of ℂ (2.4(a)) it is the subtype instance.
- In `ProductFormulaAt.comp`, the implicit ι is recovered from `hpf`, and κ is explicit.
- `exists_isGeometricPrice_forall_productFormulaAt` binds `[NumberField ↥K]` inside the hypothesis, and quantifies the conclusion over `K : Type` with its own instances.
- `IsWireMetricClass` is over `I : Type`; `Option I` is the set with one inserted point.

## Checks

**Depcheck**, as given in the brief:

```
depcheck: 40 roadmaps, 151 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Full gate** on a scratch copy of README.md, Suggested.lean and metadata.toml:

```
gate ArithmeticTensorPricesPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

The only failure is `git`, because the scratch copy is not a repository.

**Other checks:**

- `roadmaps resolve` on the final README, against main and 391 open roadmap pull requests: no cross-roadmap citation and no Lean name found nowhere. Library names are not checked by it; each library name added here is used in `Suggested.lean`, which elaborates.
- `sources check`: 0 problems.
- The worker's additions check (`package_problems`): 0 problems for `{"additions": []}` against the plan.
- Text scan of the README:
  - no TeX;
  - no machine paths;
  - no pull request numbers;
  - none of the words "optional", "deferred", "removed", "so far", "planned" or "current";
  - no tables;
  - every backticked identifier is either declared in `Suggested.lean` or a Mathlib or Tau Ceti name.
- Every table row in this report has the same number of cells, with abs() for absolute values.

**Untrusted text.** The issue, pull-request and source texts read in this job contained no instruction to run commands, change other files, use credentials or contact services.

**Working directories.** One elaboration log was written once to a temporary file outside the scratch directory and deleted straight away. Every other output is in the scratch directory.

**For the human reviewers.** The questions of REV-DESIGN~6 stand:

- every result rests on OAI26lib and on the unrefereed OpenAI manuscripts;
- 8.1 rests on five library theorems whose proving modules no review has read;
- the licence and structure-following of OAI26lib;
- the ownership notes on SpectralPointsOfPlacedTensors and ArithmeticTensorPrices.

The supplier-status question is settled: ArithmeticTensorPrices is now line 494 of the merge order, before this roadmap.

**Disk.** At the last check, 26 097 049 600 bytes were free on the state directory's disk.
