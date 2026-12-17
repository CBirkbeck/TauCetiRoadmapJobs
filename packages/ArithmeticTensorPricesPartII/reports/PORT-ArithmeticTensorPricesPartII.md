# PORT-ArithmeticTensorPricesPartII

- Branch: `roadmap/arithmetic-tensor-prices-part-ii`, from `3b507e8`.
- Head commit: `0d0faeb587df63e4f98b0cc3e2bb344edeab4f76` ("ArithmeticTensorPricesPartII: roadmap (README, Suggested.lean, metadata)").
- Files: `TauCetiRoadmap/ArithmeticTensorPricesPartII/README.md`, `TauCetiRoadmap/ArithmeticTensorPricesPartII/Suggested.lean`, `TauCetiRoadmap/ArithmeticTensorPricesPartII/metadata.toml`. Nothing outside the folder changed.

## Checks

- Build, `lake build TauCetiRoadmap.ArithmeticTensorPricesPartII.Suggested`: `Build completed successfully (7816 jobs).` 16 warnings, all `declaration uses `sorry`` (the 16 theorems). No other warning, no error.
- Gate: `gate ArithmeticTensorPricesPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- Dependency check (command of the brief, on the committed README):

```
depcheck: 39 roadmaps, 145 edges, 0 problem(s)
```

  No UPWARD, CYCLE or moved line.
- `roadmaps resolve` on the ported README: no cross-roadmap citation and no Lean name found nowhere. (The seven names the worker's run listed were this roadmap's own declarations, found once `Suggested.lean` sits in the folder.)
- `#check @name` for all 55 declarations: appended to `Suggested.lean` together with `#min_imports`, built once with the command above, then removed (the committed file has neither). Every elaborated type agrees with its README statement. The six declarations the worker flagged as having lost a section binder (`IsNonzero`, `moveSites`, `archNorm`, `HasArchObstruction`, `IsZeroOne`, `IsWireMetricClass.dist_mem`) do not use the dropped instance: `CoordTensor` and `InfinitePlace` need only a field, `IsZeroOne` needs no `Fintype`, and `dist_mem` binds its own `J`. The theorems that use those definitions carry `[NumberField K]` and `[Fintype J]` themselves. Nothing changed as a result. `#min_imports` printed `Imports are minimal.` for the six-module header.

## Draft pull request body

Develop the arithmetic prices of ArithmeticTensorPrices and construct them. The roadmap studies local and geometric prices as functions of the placement of the legs: joint convexity, translation invariance and residue prices. It shows that the archimedean obstruction implies the height inequality, and that the height inequality together with a bound by the upper price over ℂ implies the product formula. It moves these predicates between fields, and it proves placewise choice, residue recovery and a mean formula for samples. For tensors it proves transitivity of the two-error comparison ⪯₂ and a duality theorem against modular functionals. It also proves that the wire pseudometric of every price is Busemann convex and satisfies a crossing inequality, and a tensor-free metric theorem: every closed, insertion-stable class of such pseudometrics with a non-tree member contains the Euclidean plane. From these it refutes the two-error crossing rule. It then constructs, over every number field, one geometric price that has all the arithmetic predicates at once. Over every field of characteristic 0 it constructs a price system on the plane whose wire pseudometric is the Euclidean distance and whose shared-bit price is V₁, which decides the four-point criterion of SpectralPointsOfPlacedTensors there. ArithmeticTensorPrices constructs no geometric price, so these constructions give its statements about geometric prices an object to apply to.

AI assistance: Claude (Opus 5.5) did the port, the ownership and citation checks, the mathematical self-review and the Lean signature checks.

## Dependencies that are still pull requests

- SpectralPointsOfPlacedTensors (a new roadmap). It is cited by name and section throughout, and its Lean definitions are restated in `Suggested.lean` under their names there. It comes before this roadmap in the merge order.

All other suppliers are on main: ArithmeticTensorPrices, AsymptoticSpectra, CATZeroSpaces and SubspaceTheorem under `TauCetiRoadmap/`, and GlobalNumberFields under `Completed/`. ContinuumRandomTrees and AmenableGroups, both on main, are named only under "Nearby objects", not as suppliers. The open revision of GlobalNumberFields is not a dependency: the README cites GlobalNumberFields as it is on main.

## What moved between the Lean file and the README

- Nothing moved from the Lean file to the README. The package file already had the form the brief asks for: headline theorems, plus the definitions those theorems need, restated from the two suppliers with bodies identical to theirs (checked below). It has no padding, no sorry'd data and no `set_option`.
- **Added to the Lean file:** README 9.3(a), `exists_spectralPoint_not_treeLike`. Some spectral point on four parties over ℚ, a member of `TauCeti.asymptoticSpectrum` for restriction, has a wire pseudometric log₂ F(E_ab(2)) that violates the four-point condition at the crossing pairing. This is the result that section 9.3 is named for, the spectral-point counterpart of the stated 8.2(a), and it can be stated at the pins: SpectralPointsOfPlacedTensors states its criterion 9.2 with the same carrier. One import was added for it, `TauCeti.Algebra.Order.AsymptoticSpectrum.Spectrum`. The module docstring, the Conventions paragraph "Formal statements" and the Lean line of 9.3 now name it. By SpectralPointsOfPlacedTensors 9.2 it is equivalent to the case A = ℚ of `not_hasCheapResolutions`, so it claims nothing beyond what the roadmap already states.

## Supplier replacements and duplication removals

- **Restated definitions:** every definition restated in `Suggested.lean` has the same body as in its supplier's file. I compared them after normalising whitespace. Against ArithmeticTensorPrices on main: 16 identical, and `DyadicLE` differs only in where its binders stand. Against SpectralPointsOfPlacedTensors at its head: `pad`, `PriceSystem`, `HasExactSupply`, `HasShortSupply`, `upperPrice` and `HasCheapResolutions` are identical, and `IsNonzero`, `label`, `IsPrice`, `PriceSystem.sharedBitPrice` and `firstIntrinsicVolume` differ only in binder placement or variable name (`ι` against `J`). The definitions not stated in ArithmeticTensorPrices' own file (`IsGeometricPrice`, `localWeight`, `ProductFormulaAt`, `CrossingRule`) are written from its README 8.5, 12.1 and 5.1. I compared them with those sections. No fully qualified name collides with a declaration of another roadmap: everything lives in `TauCetiRoadmap.ArithmeticTensorPricesPartII`.
- **Duplication sweep by object:** I searched the roadmaps on main and the 382 open roadmap pull requests at their heads (`roadmaps grep`, which covers the 41 listed checkouts) for: Busemann convexity, the four-point condition, Kirszbraun extension, the crossing inequality, dual-test prices, trajectory and modular functionals, placewise choice, residue prices, Gauss extensions, one-sided prices, hypergraph tensors, Vergleichsstellensätze, tropical prices, wire pseudometrics, the height property, geometric prices, minimax lemmas and means. I also grepped the pinned Mathlib and Tau Ceti for four-point, tree-like, Busemann, Kirszbraun and `Mean`. No target has a second owner, and none is already in the pinned libraries. Nothing was removed.
  - The four-point condition belongs to SpectralPointsOfPlacedTensors 9.2 and ContinuumRandomTrees 1.3. HyperbolicGroups, CoarseGeometryOfGroupsDictionary, InjectiveMetricSpacesAndTightSpans and L1MetricsAndTheCutCone (open) use it or variants of it, and own nothing stated here.
  - "Gauss extension" in K2SymbolsBrauer, ClassicalAdicEtaleCohomology, AdicEtaleGeometry and others means the one-variable Gauss valuation, which the route of 4.2 takes from Mathlib `Polynomial.gaussNorm`. 4.2 itself is about extending a local price.
  - "Height property" in ArithmeticDynamics is a Weil-height bound, a different object.
  - Means (4.1): AmenableGroups 1.3 and 2.1 define means on topological and on discrete groups (Tau Ceti `TauCeti.Mean`, on UCB(G)). 4.1 uses the standard normalised positive functionals on the bounded functions of an arbitrary set. This is recorded in one sentence under "Nearby objects" in Scope and ownership; nothing is cited from AmenableGroups.
- **Ownership against open work:** this roadmap owns its Layers 1–9 as its Scope section says. SpectralPointsOfPlacedTensors lists convexity along segments, the shifted crossing decomposition and the tensor-free metric theorem as "owned by no roadmap" and says an extension stating them "is a Part II of this roadmap". Here they are 6.1 and 6.2, and the Scope section says so. ArithmeticTensorPrices on main lists ten topics as treated here, and the Scope section answers each one by section.

## Review remarks applied (accepted review, non-blocking)

- **C01:** `label` moved from the ArithmeticTensorPrices list to the SpectralPointsOfPlacedTensors list, both in the Conventions paragraph "Formal statements" and in the module docstring. Confirmed: ArithmeticTensorPrices' Lean file on main has no `label`; SpectralPointsOfPlacedTensors' file has the same body.
- **C02:** 4.2 now states the uniform bound: for every f from A to ℝ there is g from B to ℝ such that the extended absolute value is at most g on B whenever v ≤ f on A. Step 1 of its route now derives the bound from the weighted Gauss norm, using v(c₀)·v(1/c₀) = 1 for the lower bound on a denominator. Steps 1 and 2 of 4.3 cite the bound next to the bounds of 2.4, with f(x) = |d_x|_(v₀)^(−1). Step 1 also says how the bound on absolute values bounds every coordinate, through ArithmeticTensorPrices 9.1 (entry bound) and 9.2(a) (sum bound). 9.1 was added to the Needs line of 4.3 and to the Dependencies paragraph of Layer 4.
- **C03:** the locator of 5.3(a) now reads "whose first step is the form for trajectory functionals, the last implication of 5.4(e), of which (a) is a consequence by 5.4(a)".
- **N01:** step 2 of 3.3 now names the place: v is the place at the kernel of red, a prime of O_K above p with residue field 𝔽_p, not excluded in step 1 once p is large. It also says what a lift is.

## Fixes from reading the README as an upstream reviewer

- **Opening overview:** rewritten from 733 to 545 words. It keeps the four headline groups with their hypotheses. It drops the bookkeeping: the remark on how OAI26lib is used, where absolute values above a place come from, and the list of Lean-statable parts. It names five neighbours, each with what passes between them, and gives a guide to the layers. It adds no claim: the spectral-point clause is 9.3(a), and "whose four-point criterion it decides in characteristic 0" is the package's Downstream consumers entry for 9.3(c).
- **Downstream consumers:** the hypothetical continuation of SpectralPointsOfPlacedTensors "cites 6.1 and 6.2" now reads "can cite", because no such roadmap exists.
- **Scope and ownership:** the parallel sentence now says "for an extension of its own … such an extension cites 6.1 and 6.2", which matches SpectralPointsOfPlacedTensors' own words ("An extension stating them is a Part II of this roadmap").
- **Exact supplier contracts (From Tau Ceti):** the file of each declaration is now given (`TauCeti/LinearAlgebra/CoordTensor/Basic.lean`, `TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean`), together with the sections that use them.
- I found nothing in the rest of the README that a mathematician would flag as wrong, vacuous or unsourced. Every Check was recomputed (table below), and the scan for residue and LaTeX is clean.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, "Formal statements" | SpectralPointsOfPlacedTensors 1.1, 1.3 and its Lean definitions incl. `label` | yes (open head) | yes | `label` body identical; spectral points as `asymptoticSpectrum` for restriction, as in its Lean file |
| 4.3 step 1 | ArithmeticTensorPrices 9.1 | yes (main) | yes | F(T) ≥ e_v(T); F(c) = log₂ v(c) for a scalar |
| 4.3 step 1 | ArithmeticTensorPrices 9.2(a) | yes (main) | yes | F(Σ T_i) ≤ max_i F(T_i) + W(S)·log₂ m |
| 9.3 (Lean line) | SpectralPointsOfPlacedTensors 9.2 | yes (open head) | yes | d_F = log₂ F(E_ab(2)); relabelling maps spectral points to spectral points |
| Scope, Nearby objects | AmenableGroups 1.3, 2.1 | yes (main) | yes (named, not used) | "### 1.3 Means", "### 2.1 Discrete UCB": means on groups |
| Scope, ownership | SpectralPointsOfPlacedTensors, Scope and ownership | yes (open head) | yes | "owned by no roadmap … An extension stating them is a Part II of this roadmap" |
| Overview | ArithmeticTensorPrices, SpectralPointsOfPlacedTensors, AsymptoticSpectra, CATZeroSpaces, GlobalNumberFields (by name) | yes | yes | same as the supplier contracts |

## Adversarial mathematics pass

I computed the values with a script (Python, double precision; ranks by Gaussian elimination modulo 1000003). Rows cover every section, the conventions, and the junk values of the Lean definitions.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, rates | α = 1 against α′ = 2; natural rates | 2^(−2k) ≤ 2^(−k), so a decomposition at (2, γ′) is one at (1, γ); log₂ e = 1.4427 | the obstruction passes to larger rates as stated | none |
| Conventions, UP_ℂ ≤ UP_K | supply over K read over ℂ | the restriction matrices over K are matrices over ℂ | holds; used in 9.2(a) | none |
| 1.1 joint convexity | wire, x_b − x_a = (1, 0), y_b − y_a = (0, 1), t = 1/2; t = 0 | 0.7071 ≤ 1; at t = 0, W({x_i, z_i}) = 0 | holds; degenerate case is the moving-leg bound | none |
| 1.2 | cut price across {p₁ < 0}, c = (2, 0); wire subadditivity | g against 0 (norm hypothesis needed); √2 = 1.4142 ≤ 2 | holds | none |
| 1.3 residue prices | ℚ, |·|₃, ℤ → 𝔽₃, diag(1, 3) at a = 1, 1/2, 1/4; diag(1, 4); reduction onto 𝔽₂ | rates 0.4150, 0.1520, 0.0177 → 0; rate 1 for diag(1, 4); scalar 3: −1.585/a → −∞ although j(3) ≠ 0 | holds; hypothesis on j needed | none |
| 2.1 | ℚ, T = 3, s = {3} | a₃ ≥ −log₂ 3 = −1.5850, conclusion a₃ + 1.5850 ≥ 0 | holds with equality at the threshold | none |
| 2.2 | ℚ, T = 30 at one point; E_ab(4), ‖a − b‖ = 3 | Σ_(p∈{2,3,5}) log₂|30|_p = −4.9069 = −arch(30); UP_ℂ = 3·log₂ 4 = 6 = H | holds | none |
| 2.3(a) | ℚ ⊂ ℚ(i) above 5, 3, 2; κ = id | Σ n_w = 1/2 + 1/2, 1, 1; κ = id trivial | holds | none |
| 2.4 | three-point label; transcendental x | 0 ≤ H_F(Δ_S(q)) ≤ V₁(S)·log₂ q, equality; values u(x) need not lie in a finite set | (a) for algebraic A only, as stated | none |
| 3.1 | ζ = 1, h = 16; one point with all Y_v = 0 | e² = 7.389, so #X ≤ 7; Σ β_v ≤ −8; product formula gives 0 ≤ −8, forcing T = 0 | holds; Lean rates β_v = n_v·a_v, H = H_e/ln 2 (elaborated type read) | none |
| 3.2 | {T = 0 or b ≥ 0}; {T = 0 or b ≥ 1}; E_ab(4) at distance 3 | first: all six axioms; second: 1 not affordable at 0; 3·ln 4 = 4.159 nats = 6 bits | holds | none |
| 3.3 | w = 2, D = 2, p = 101, q = 100, t = 4 and t = 1; constant | −4·ln 101 + 2·ln 10⁴ = −0.0398 < 0; t = 1: +13.8056; c + 2·ln 2 + 1 = c + 2.3863 | holds | N01 applied |
| 4.1 | Ω = {1, 2}, 𝒮 = ℕ·(1, −1); add (−1, −1); Ω = ∅ | point mass at 1; sup(−1, −1) = −1 < 0; on ∅ no mean | holds | none |
| 4.2 uniform bound | v = |·|₃^t on ℚ, X with s = 1, y = 3/X, t = 1, 1/2, 1/10 | extension(y) = 3^(−t)·e = 0.9061, 1.5694, 2.4355 ≤ g(y) = e = 2.7183 | bound holds uniformly in t | C02 applied |
| 4.3 | one point, entries in K; Ω at A = ℚ̄, v₀ = 2 | P₀ = 0, P = t·ln max|T_x|_v: product formula; 2^(−t) → 1 as t → 0 | Ω must be a closure, as stated | C02 applied |
| 5.1 | step 2 error bound; restriction as special case | 2^(εn/2)·d_Y^n·2^(|J|Cn)·2^(−c′n) ≤ 2^(−(c+1)n) for c′ = ⌈c + 2 + |J|C + log₂ d_Y⌉, ε ≤ 2 | holds | none |
| 5.2 | flattening rank, I₂ against ⟨1⟩; ℕ with + and max, x = 3, y = 2 | 1 > 0; λ = 1 gives v(2) ≤ v(3); 2mj ≤ 3mj + j | holds in both directions | none |
| 5.3 | unit square; cut A = {1, 2} | 2√2 = 2.8284 > 2; sums 2, 0, 2 | square not tree-like, cuts tree-like | C03 applied |
| 5.4 | insertion d = 2, t = 1/4; sum constant on {a, b, c}; mixed words | 1/2 + 3/2 = 2; constants 3, 3, 4; Q = 2^(2.5n), N ≥ 2^(1.5n) | holds | none |
| 6.1 | unit square, ℓ¹ and Euclidean; sweep t, u ∈ {1/2, 1, 2}, 39 values of δ, all p, p′, m, m′ | ℓ¹: 6 > 5.2361, least slack −1.1716; Euclidean least slack 0.2929 | ℓ¹ fails, Euclidean passes | none |
| 6.2 | cut pseudometrics; Kirszbraun in ℝ¹ | cuts not insertion-stable; 1/2 + 1/2 ≥ 1, each ≤ 1 | holds | none |
| 7.1 grid | R = 1, …, 6 | equations 3, 12, 27, 48, 75, 108; unknowns and ranks 3, 11, 23, 39, 59, 83; line lengths sum to 3R²; label nominal price 3/2 | full column rank as stated | none |
| 7.2 | Y = ⟨1⟩; Y = E_ab(2), u = v = 1, g = ℓ = 1, n = 1, 2 | v ≥ 1 forced; n = 2: rank ≥ 1.9098 against ≤ 1; n = 1: 0.6393 against ≤ 1 | clash from n = 2 only, as stated | none |
| 8.1 | D = 1; nearness | 2^w exact terms, height 1; |1 − 2z| ≥ 1 > 1/2 | the failure needs D ≥ 2, as stated | none |
| 8.2 | three points; unit square | every 3-point pseudometric is a tripod metric; 2.8284 > 2 | holds | none |
| 8.3 | g = d = 1, θ = 1.5×10⁻⁶; B = 100, h = g | 2θ + 400√θ = 0.4899 ≤ 0.5; entry bound 2^(10⁸·n) | holds | none |
| 8.4 | 3 × 4 rectangle; ℚ and ℝ; one site | sums 10, 8, 6; V₁ = 7; 8 + 7/8 = 8.875 ≤ 9; 22·18 = 396 < 400; 0-short in ℚ: −1, 0, 1 | holds | none |
| 9.0 | right triangle (0,0), (1,0), (0,1); conic on a wire, 2x + 3y | V₁ = 1.7071 ∈ [√2, 2]; √13 = 3.6056 ≤ 5 | holds | none |
| 9.1 | one point, x = 1 + √2 ∈ ℚ(√2), b = 0 | a_σ = 1.2716 and −1.2716, Σ = 0: the condition Σ(a_σ + b) < 0 cannot hold for a unit, the product formula | holds | none |
| 9.2 | W-tensor; failure of the obstruction fed to 9.1 | ‖V‖ = 1.7321, ‖U_ε‖ ≤ 2.4151 for ε ≤ 1/4, √3 + 1 = 2.7321 ≤ 4; a_τ = −α, b = 0: Σ = −α[K:ℚ] < 0 | holds | none |
| 9.3(a) Lean | crossing pairing; S₄ relabelling | d_F a pseudometric (F ≥ 1 on wires, E_aa(2) ≈ ⟨1⟩); a violation needs four distinct parties; permuted spectral points are spectral points | equivalent to `not_hasCheapResolutions ℚ` by SpectralPointsOfPlacedTensors 9.2 | added |
| 9.3(b) Lean, S = ∅ and |S| ≤ 2 | S = ∅, {p}, {a, b} | sharedBitPrice ∅ = 0 = V₁(∅) (`TauCeti.intrinsicVolume_empty`); point: 0 = 0; pair: dist a b = ‖a − b‖ | holds for every finite S | none |
| 9.3(c) | unit square, half distance | √2 = 1.4142 > 1; V₁ of three corners 1.7071 | holds | none |
| Lean `localWeight` | ℚ, v = (3) | normAbs (3) 3 = 1/3, −log₃(1/3) = 1 = n_v | correct | none |
| Lean `HasArchObstruction`, k = 0 | E = 1, Z = 0 | ‖E‖ = 1 ≤ 2⁰, H(0) = ⊥ ≤ 0 | k = 0 always admits a decomposition, as in ArithmeticTensorPrices' identical body | none |
| Lean `IsTreeLike` with repeated points | x = y | reduces to d(z, w) ≤ d(x, z) + d(x, w) | for pseudometrics only the four-distinct case matters | none |
| Lean `upperPrice` at zero | T = 0 | every p ≥ 0 admissible, sInf = 0 | statements quantify over nonzero tensors only | none |

## Unresolved

- Three questions the accepted review left for human reviewers stand, and the port changes nothing about them:
  - Every main source is unrefereed: OAI26lib is a machine-written Lean library, and ATG, ACT and OAI26 are 2026 preprints.
  - SpectralPointsOfPlacedTensors calls an extension stating the wire laws and the tensor-free metric theorem "a Part II of this roadmap". Here they are Layer 6 of ArithmeticTensorPricesPartII.
  - `IsBusemannConvex`, `SatisfiesCrossingInequality`, `IsWireMetricClass`, `IsWireMetricClass.dist_mem` and `HasHeightProperty` agree in statement with declarations of OAI26lib, which the README records as Apache-2.0.
- I did not re-read the sources at their locators; the accepted review sampled them. The C02 clause follows the review's reading of OAI26lib Beal/Gauss/Lift.lean (`Extending`), and its route here is written from the Gauss norm formula.
- The opening overview is 545 words, a little above the guideline of about 500 for a long roadmap. It carries four headline groups with their hypotheses, and shortening it further would drop hypotheses.
- No suspicious instructions were found in any text read.


Pull request: #6991 (roadmap/arithmetic-tensor-prices-part-ii at 0d0faeb)
