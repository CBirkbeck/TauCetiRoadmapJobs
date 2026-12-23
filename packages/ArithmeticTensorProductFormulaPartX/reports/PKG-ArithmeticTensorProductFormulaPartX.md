# PKG-ArithmeticTensorProductFormulaPartX

The accepted design is written out as `packages/ArithmeticTensorProductFormulaPartX/README.md`, `Suggested.lean` and `metadata.toml`. The three planned supplier additions are written as units of CATZeroSpaces under `additions/`, each with its declarations, and recorded in `additions.json`. `design/plan.json` is unchanged: no `gaps` entry turned out to be stated already. `sources.toml` is unchanged: no source was added or dropped.

## Headline theorems

| Headline | README | Lean | Status |
| --- | --- | --- | --- |
| Duality: on a finite nonempty set of sites, (L, t) ⪯ (M, u) iff P(L, t) ≤ P(M, u) for every price respecting ⪯ | 1.6(ii) | `modularLE_iff_forall_respectsComparison` | stated |
| Transitivity of ⪯ (the key step of the calculus, T2) | 1.3(ii) | `ModularLE.trans` | stated |
| Euclidean base: every finite-dimensional real inner product space carries a modular price with Euclidean pair distance | 2.8 | `hasModularPrice_of_finiteDimensional` | stated |
| The Gaussian inequality for cubes with an apex | 3.6 | `pow_card_add_one_le_sum_of_apexGain_le` | stated |
| The step: P rich with Euclidean charts through o ⟹ P × T rich | 3.11 | `IsRichSpace.withLp_prod_tripod` | stated |
| Products of lines and tripods are rich, and their finite subsets carry respecting prices with the product distances | 4.1 | `isRichSpace_of_isometry`, `exists_isPrice_respectsComparison_of_isometry` | stated |
| The star scene over every set of axes has modular prices; 4.2(a) is the case I = ℕ | 4.2(a′) | `exists_isPrice_respectsComparison_starSceneSite` | stated |
| ln 2 times a dual-test price preserves ⪯ | 2.6 | none | not statable: dual-test prices (ArithmeticTensorPricesPartII §8.4) quantify over asymptotic spans and dual tests, which neither Mathlib, Tau Ceti nor that roadmap's Lean file defines (as the Lean file of ArithmeticTensorProductFormulaPartIX also records) |

Definitions in `Suggested.lean`. Restated from ArithmeticTensorProductFormulaPartII §§3.1–3.3, with the same bodies as that roadmap's Lean file and under this roadmap's namespace: `IsLayout`, `prodData`, `IsSupportedIn`, `IsPureKernel`, `IsBlockFamily`, `mapData`, `powData`, `PriceFn`, `softMax`, `logCharge` and `IsPrice`. `gaussianWidth` restates ArithmeticTensorProductFormula §1.1. Owned here:
- `HasHeight`, `IsPureOfHeight`, `IsMixture`, `IsCloseToMultiple`, `IsApproximatedBy`, `tensorPow` and `ModularLE`;
- `RespectsComparison`, `PreservesComparison`, `HasModularPrice`, `IsRichSpace` and `HasEuclideanCharts`;
- the tripod `tripodSet` / `TripodSpace`, the union of the three coordinate half-axes of ℓ¹ on `Fin 3`, with a `Zero` instance (its origin);
- `cubeCorners` and `apexGain`;
- `GroveSpace I`, which is Mathlib's ℓ² space `WithLp 2 (I →₀ TripodSpace)`, and `StarSceneSite I`.

There are also two small instances, `Zero TripodSpace` and `Fact (1 ≤ (2 : ℝ≥0))`, the second needed by Mathlib's finitely supported ℓ² metric. Every body is real; there is no sorry'd data.

Names: none of the short names reuses an OAI26lib declaration name (that library has `Tripod`, `Grove`, `Rich`, `Respects`, `Preserves`, `gain`, `corners` and others).

## What the README could not support

Nothing of the design was left out. The one statement not formalised is 2.6 (above). The design said that 4.2(a) is "the star scene has modular prices" in its Step form. The Lean states the equivalent D form of 4.2(a′), which the filed §12(a) itself gives ("by §7(iii) this says W({x, y}) = D(x, y)"). Stating the Step form would need the scene structure, its apartments and Step as further definitions, none of which a headline needs.

## Review notes applied (REV-DESIGN~2)

- **C01, applied.** The contract for ArithmeticTensorPrices now reads "§9.3, clauses (a) and (b)". Clause (a) is the bound 0 ≤ F ≤ W(S)·log₂ of the tensor rank used in step 2 of 1.6; clause (b) is the price system used in 1.7 and 3.5(v).
- **C02, applied beside the existing clause.** 2.2 gains (iii′), the library's form of "extensions pull back": for b : S → U and a : U → T, if Q extends P along a∘b, then Q∘a extends P along b. Its route is the identity (a∘b)_* = a_*∘b_*. The clause of (iii) stays.
- **N01, applied.** Difference 8 of 4.4 now opens "A tensor placed at the corners of a cube".
- **N02, not applied to the plan.** The brief makes `design/plan.json` an input, edited only to drop a gap that is stated already, so its prerequisite list and locator for 1.7 stay as they are. The README keeps its sense: ArithmeticTensorPricesPartII §5.2 is compared in 1.7 and is not on its *Needs:* line, and the Locators line says "none in OAI26lib; written here".
- **N03, applied.** A paragraph after the list of 1.4 says that the hypothesis of (v) on u serves the route only. If u ≠ 0, (vii), 1.3(ii) and 1.3(iv) give the conclusion for every u. If u = 0, (vi) forces t = t′ = 0. The filed (v) is unchanged.

## Supplier additions

The three `gaps` entries of the plan are written as new sections of CATZeroSpaces (on main), with declarations, because CATZeroSpaces' sections carry signatures in its `Suggested.lean`:

| slug | unit | id | Lean |
| --- | --- | --- | --- |
| `cat-rigidity-half-spaces` | Layer 5: flatness, after 5.2 | 5.3 | `TauCetiRoadmap.CATZeroSpaces.dist_eq_norm_of_halfSpaces` |
| `cat-wedge-of-rays` | Layer 6: examples, after 6.3 | 6.4 | `TauCetiRoadmap.CATZeroSpaces.wedgeOfRays` (the half-axes of ℓ¹(ρ)), `TauCetiRoadmap.CATZeroSpaces.wedgeOfRays_properties` |
| `cat-finite-support-products` | Layer 6: examples, after 6.4 | 6.5 | `TauCetiRoadmap.CATZeroSpaces.exists_pseudoMetricSpace_withLp_dfinsupp` |

- **Ids.** `additions.accepted_ids` on main gives `['5.3']` for Layer 5 and `['6.4']` for Layer 6. `apply_package` places 6.5 after 6.4 and maps the three ids to themselves. No roadmap on main or at an open head cites `CATZeroSpaces §5.3`, `§6.4` or `§6.5`, and no open pull request changes CATZeroSpaces.
- **`additions.package_problems`:** `[]`. `lean_addition_problems` and `lean_gate_problems` on the composed CATZeroSpaces `Suggested.lean`: `[]`. `gates.scan_folder` on the composed CATZeroSpaces README and Lean: all counts 0, as on main.
- **Section check of the composed CATZeroSpaces README:** `sections: 0 finding(s) against 1dc72a03b2d8`.
- **Elaboration of the composed CATZeroSpaces `Suggested.lean`** (main's file with the three declaration blocks appended by `apply_package`): 23 warnings "declaration uses `sorry`" (main's 20 and the 3 new) and no other message. `#check` of the three declarations confirms that the CAT(0) and charts clauses of §6.5 use the asserted structure `m`.
- **Deviations from the plan's unit texts.**
  - §6.5 adds one sentence. Mathlib already has the ℓ² metric on finitely supported functions into one pointed space, `WithLp p (I →₀ X)` with `Finsupp.dist_def` (`Mathlib/Analysis/Normed/Lp/Finsupp.lean`), and the unit now names it as the case of copies of one space. The family version, the metric clause, CAT(0) and the charts stay, since no library states them.
  - In Lean the base points of §6.5 are the zeros of `Zero` instances, and the carrier is `WithLp 2 (Π₀ i, X i)` with an asserted pseudometric structure, in the manner of CATZeroSpaces 6.3.
  - §6.4 is stated in Lean on the ℓ¹ model of the wedge. Its "real tree" clause is stated as complete, geodesic and the four-point condition, which ContinuumRandomTrees §1.3 identifies with a real tree.
  - The units cite no source. The two Sturm locators of the plan's text were dropped: they repeated what 6.1 and the remark in the Examples of Layer 1 already source.
- **Not deliverable as units.** §6.4 names ContinuumRandomTrees §§1.1 and 1.3, a roadmap CATZeroSpaces' supplier list and Layer 6 Dependencies do not name. A package carries the unit alone, so those list lines (a `### From TauCetiRoadmap.ContinuumRandomTrees` entry and a sentence in Layer 6's Dependencies) are for the port. ContinuumRandomTrees mentions CATZeroSpaces only in prose (its Scope, line 1315), so the new edge makes no cycle.
- **Citations in this README.** On *Needs:* and Dependencies lines the sections are cited in layer form ("CATZeroSpaces Layer 6 (its section on wedges of rays)"), because the section check reads main without the additions. In prose, Scope and the contracts they are cited as `CATZeroSpaces §5.3`, `§6.4` and `§6.5`.

## Duplication sweep

Searched by object in Mathlib and Tau Ceti at the pins, on main and at the open heads (`roadmaps grep`: modular comparison, star scene, tripods datum, rich spaces, groves, wedges, finitely supported families, Euclidean charts, rigidity across half-spaces, ℓ² products of families):

- **Removed from this roadmap:** nothing. "Star scene", "tripods datum", richness, groves and modular comparison of placed rational tensors occur in no other roadmap. The hits for "modular comparison" are "unimodular comparison" in GeometricTopology, and the hits for "groves" are the author D. Groves.
- **Cited instead of restated.** The groves use Mathlib's ℓ² space of finitely supported functions (`Finsupp.dist_def`, cited in 3.2, Scope and the contracts) rather than a metric of their own. The tripod's metric is Mathlib's ℓ¹ metric on a subset.
- **Overlap left for the maintainers, as the design review noted.** ContinuousRankLatticesAndFiltrationsPartII §6.1(a) (open, #7002) states finite ℓ² products of CAT(0) spaces, the finite case of CATZeroSpaces §6.5. Scope says so, and §6.5 cannot cite it, since that roadmap consumes CATZeroSpaces.
- **Ownership against open pull requests** was checked through `roadmaps grep` over all 462 open heads, which include the 98 listed in the scratch list. CATZeroSpacesPartII (#7160) has products of trees as cube complexes and no wedge, half-space or finite-support product statement.

## Notions moved down from later roadmaps

None.

## Adversarial pass (statements written or changed in this package)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.4, remark on (v) (N03) | t = e₀⊗e₀, t′ = e₁⊗e₁, u = ⟨1⟩ on two sites; u = 0 | t + t′ = I₂ (checked); u ⊗ β = Δ_({a,b})(2) = I₂; for u = 0, (vi) gives t = t′ = 0 and (L, 0) ⪯ anything by 1.3(i) | true for every u | added |
| 2.2(iii′) (C02) | S = {0, 1, 2}, U = {u, v}, T = {t}, b = (u, u, v), a constant; layout of {0,1}³ seeing one coordinate per site | the relation of (a∘b)_*L at t equals that of a_*(b_*L): True (computed) | true; agrees with the library's Extends.pull | added |
| 1.6, step 2, through §9.3(a) (C01) | W(S) = 0; W(S) = 1 | 0 ≤ F ≤ 0·log₂ R = 0; P(β) = soft₁(0, 0) = ln 2 | as in the route | contract line only |
| `HasHeight`, `IsCloseToMultiple` | 3/4, 5, 1/3; 2^b + 2^(−b) and 1.5·2^(−b) at b = 1, 2, 3 | 3/4 height 2: True, height 1: False; 5 height 3: True, height 2: False; 1/3 no height ≤ 29; closeness [True, True, True] and [False, False, False] | agree with the 1.1 Checks | none |
| `ModularLE` (rate ⌊n/c⌋ as `n / c`) | (n, c) = (7, 3), (6, 3), (2, 5) | `n / c` = 2, 2, 0 = ⌊n/c⌋ | natural division is the floor | none |
| `ModularLE.trans` | one site; layouts required | on one site ⪯ is "t = 0 or u ≠ 0" (1.4, Checks), transitive; without `IsLayout` the identity kernel need not be the identity, so the hypotheses stay | true | none |
| `modularLE_iff_forall_respectsComparison` | t = 0; \|S\| = 1 | −∞ ≤ anything and (L, 0) ⪯ (M, u); both sides "t = 0 or u ≠ 0" on one site | agree | none |
| `RespectsComparison` | context of the README's 1.5(a) ("for finite S") | the Lean definition had no finiteness | README generality restored | `[Finite ι]` added |
| `hasModularPrice_of_finiteDimensional` | E = 0 | the price of 1.5(i′) at width 0 on one point, W({0, 0}) = 0 = dist | true | none |
| `TripodSpace` | 10000 random pairs on 4 rays; the origin | ℓ¹ distance of r·e_δ, r′·e_δ′ = tree distance: 0 violations; the origin is r = 0 on any ray | the ℓ¹ model is isometric to the star | none |
| `apexGain`, 3.6 (Lean) | n = 0; n = 1 at c = 0, 0.5, 1, 2, 4, 8, 16, 32; homogeneity at (c, a) = (1, 2), (3, 0.5) | n = 0: gain = √(2π)·a·E[ξ⁺] = a (a = 1.7 gives 1.7); n = 1: gain(c, 1) = 1, 0.618, 0.414, 0.236, 0.123, 0.0622, 0.0312, 0.0156 (= √(1 + c²) − c), c·gain → 0.4988–0.4992, so M = 1/2; c·gain(c, a) = a²(c/a)·gain(c/a, 1): 1.236067 = 1.236067, 0.124134 = 0.124134 | the route's M is positive and finite | none |
| 3.6 Check "one value of c" against the theorem | n = 1, D = 1.9, a = (1, 1) | c = 0: 1.9 ≤ 2; c = 1: 1.147 > 0.828; c = 20: 0.0900 > 0.0499 | the hypothesis fails for c > 0, consistent with D² = 3.61 > 2 | none |
| `HasEuclideanCharts` | tripod at its origin and at (1, 1); F in the lowest universe | at (1, 1): ‖v‖ = ‖w‖ = ‖v − w‖ = 2 but both midpoints go to the origin, against ‖v/2 − w/2‖ = 1; a chart restricted to the span of two preimages has dimension ≤ 2 | the Check holds; nothing is lost by `F : Type` | README sentence added |
| `IsRichSpace.withLp_prod_tripod` | P a point | P × T is the tripod, rich (3.11, Checks) | true | none |
| `isRichSpace_of_isometry`, `exists_isPrice_respectsComparison_of_isometry` | m = 0, A = ∅; Q empty; s = ∅; the four-ray star | a point; empty sites: the zero-width price, W vacuous; four rays are not reached (4.1, Checks) | true | none |
| `StarSceneSite`, `exists_isPrice_respectsComparison_starSceneSite` | three tips; I = ∅; s = ∅; `dist` unfolded | D = 2, 2, 2; I = ∅ gives D = \|x₁ − y₁\|; Lean `example`: `dist x y = √(dist x.1 y.1² + dist x.2 y.2²)` elaborates by `WithLp.prod_dist_eq_add` | the Lean distance is the README's D | none |
| CATZeroSpaces §5.3 (unit and Lean) | the ℓ¹ map of the Check; the tripod fold; random x, y, b, t for the identity; the CAT(0) remark at t = 0, 0.25, 0.5, 0.9, 1 | pieces isometric on both half-lines: True, True; pair (1, −1): 2; cross pair (2, −3): 1 against 5; identity holds (3 random cases); (1 − t)t² + t(1 − t)² − t(1 − t) = 0 at each t | true; both hypotheses needed | third step of the route spelled out |
| CATZeroSpaces §6.4 (unit and Lean) | four points at radius 1 on four rays; 20000 random quadruples on three rays; tripod CN; one ray | pairing sums 4, 4, 4; two largest equal in every case (0 violations); 1 ≤ 3; [0, ∞) has no line | true | Lean on the ℓ¹ model; Sturm locator dropped |
| CATZeroSpaces §6.5 (unit and Lean) | X_i = ℝ, I = ℕ; ℓ¹ sum; one factor | ‖S_n − S_2n‖ = 0.0361, 0.00113, 1e−6 at n = 5, 10, 20: Cauchy, limit not finitely supported; ℓ¹ fails CN (6.1, Checks); I = {1} gives X_1 | true; not complete | Mathlib's `Finsupp.dist_def` named as the case of one space |

## Elaboration

`lake env lean` on `packages/ArithmeticTensorProductFormulaPartX/Suggested.lean`, run from the content checkout: **8 warnings "declaration uses `sorry`"**, at the eight theorems, and no other message.

The header is `module` followed by `public import Mathlib.Analysis.InnerProductSpace.PiL2`, `public import Mathlib.Analysis.Normed.Lp.Finsupp` and `public import Mathlib.Probability.Distributions.Gaussian.Multivariate`. `#min_imports` suggested the last two and `Std.Internal.Order.Automation`, which belongs to another package and was left out; the file elaborates with this header. It imports no Tau Ceti module and uses none.

I put `#check @name` for every declaration in one scratch file and compared each elaborated type with its README statement. The one change was `[Finite ι]` on `RespectsComparison` (row above). The scratch file also proved two `example`s: the site distance unfolds to the ℓ² formula D, and the tripod's distance is the ℓ¹ distance.

## Dependency check

```
depcheck: 96 roadmaps, 422 edges, 0 problem(s)
```

(An earlier run in this session read 95 roadmaps and 419 edges, also with 0 problems; the count follows the open pull request index.) No UPWARD, CYCLE or `moved:` line. The merge order lists this roadmap right after ArithmeticTensorProductFormulaPartIX, its last supplier.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9); ArithmeticTensorPricesPartII (#6991 at 571f6d5); ArithmeticTensorProductFormulaPartIII (#7833 at 23a8442); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorProductFormulaPartIX (#8262 at 8c735ef); SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorProductFormula (#7719 at f8019b2)
sections: 0 finding(s) against 1dc72a03b2d8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Other checks

- **Gate text scans** (`gates.scan_folder`, with the dropped-names list and the pinned sources): every count is 0. These include readme-ids-missing, residue, private paths, imports, statement hygiene, sorry data and dropped names. The first run found two TeX subscripts `Δ_{a,b}(2)`; they now read `Δ_({a,b})(2)`, as ArithmeticTensorProductFormulaPartII writes them.
- **`roadmaps resolve`.** The only leads are `CATZeroSpaces §5.3`, `§6.4` and `§6.5`, which are this package's additions. On this host the resolver does not check library names, so every Mathlib and Tau Ceti name in the README and the units was elaborated with `#check` at the pins. All resolve; the only misses were mathematical symbols in code spans (`X_i`, `F_i`, …).
- CATZeroSpaces at the newer main (5bfe60e) is identical to the content checkout (1dc72a0) the additions were composed against.
- **`metadata.toml`:** `topic = "math.NT"`, `core = true`. Like ArithmeticTensorPrices, the roadmap builds number-theoretic tensor mathematics with metric geometry; core areas.

## Sources

- **Manifest.** No source fetched or added, and `sources.toml` is unchanged: OAI26RHE (cited for 3.3, 4.2, 4.4), OAI26lib (Layers 1–3, 4.1–4.3) and ATG (1.2), all certified. The additions cite no source.
- **The collection is the only entry of References.** OAI26lib, OAI26RHE and ATG are three texts of one machine-written collection.
- **Statements I take to be new with it:**
  - modular comparison of placed rational tensors and its calculus (1.1–1.4);
  - prices that respect it and the duality against them (1.5–1.6), with the duality on 0/1 tensors against the modular prices of ArithmeticTensorPrices §4.2 that it yields (1.7);
  - modular prices of site sets and scenes and their construction from dual-test prices and flats (2.1–2.8);
  - the star scene, richness, capacity, pillars, the Gaussian cube inequality, clones, the step and the induction (3.1–3.12);
  - 4.1–4.3.
- **Standard facts** are cited to roadmaps that source them: real trees and the four-point condition (ContinuumRandomTrees), CAT(0) products (CATZeroSpaces), Strassen's duality (AsymptoticSpectra), the Gaussian width (ArithmeticTensorProductFormula). No standard fact is cited to the collection alone.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| Scope, statuses, notation, "owned elsewhere" | Summary, Conventions, Scope and ownership | reworded, as in the design; the 732-file import count and file bookkeeping are left out |
| §1 (a), (b), Remark, Check | 1.1, 1.2 | reworded; Lean `HasHeight`, `IsPureOfHeight`, `IsMixture`, `IsCloseToMultiple`, `IsApproximatedBy`, `ModularLE` |
| §2 (i)–(viii) | 1.3 (i)–(iv), 1.4 (v)–(viii) | reworded; (v) as filed, with the remark (N03) that its hypothesis on u is not needed for the truth; (ii) is `ModularLE.trans` |
| §3 (a), (i), (ii), Remark | 1.5 (a), (i), (i′); 1.6 (ii); 1.7 | moved and reworded, as in the design; (ii) is `modularLE_iff_forall_respectsComparison` |
| §4 (a), (b), (i)–(v) | 2.1–2.3 | reworded; "extensions compose and pull back" carried as (iii) with the library's form added as (iii′) (C02) |
| §5 | 2.4, 2.5 | reworded; "PressureLawsAndTaggedPackets §1(a)" follows to that roadmap's §1.1 |
| §6 (a), (b) | 2.6 (a), 2.7, 2.8 (b) | reworded; (b) is `hasModularPrice_of_finiteDimensional`; "Part IX §2(c)" is ArithmeticTensorProductFormulaPartIX §2.2, clause (c), now readable at its open head and resolved by the section check |
| §7 (a), (b), (i)–(iii), Needs and additions (a), (b) | 3.1–3.3; CATZeroSpaces §6.4 and §6.5 written as units | reworded; groves on any set of axes, ℕ being the filed case; the two filed additions are written as units of CATZeroSpaces (filed "(b) in §6.1" is a new §6.5, since an addition is a new section); CATZeroSpacesPartII §3.4 in prose as a comparison |
| §8 definitions, (i)–(iv) | 3.4, 3.11, 3.12 | moved, as in the design; "flats through o" is "Euclidean charts through o"; (iii) is `IsRichSpace.withLp_prod_tripod` |
| §9 | 3.5–3.8 | moved and reworded; the cube inequality is 3.6, `pow_card_add_one_le_sum_of_apexGain_le` |
| §10 | 3.9 | reworded |
| §11 (a), (b), Needs and addition | 3.10, 3.11; CATZeroSpaces §5.3 written as a unit | reworded; the filed addition to CATZeroSpaces Layer 5 is the unit `cat-rigidity-half-spaces` |
| §12 (a), (b) | 4.2 (a), (a′); 4.3 (b), (b′) | same statements; (a′) is `exists_isPrice_respectsComparison_starSceneSite`, in the D form the filed (a) gives |
| §13 (a), (b), (c) | 4.4 (a), (b); (c) in Scope | reworded; difference 8 reworded (N01) |

"Why it matters for the library": its end goal (the three results and the roadmaps ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness) opens the Summary in the roadmap's own words, as in the design. No filed section was corrected after a finding, so no row reads `corrected:`.

## Beyond the filed text

- As in the design: sections 1.7, 2.7, 3.6 and 4.1; the generalisations to any set of axes (3.2, 3.3, 4.2(a′), 4.3(b′)); clause 1.5(i′); the Checks; and the comparisons with ATG and AsymptoticSpectra.
- New in the package:
  - clause 2.2(iii′) (C02);
  - the remark on 1.4(v) (N03);
  - the Lean file, with its definitions and eight theorems;
  - the ℓ¹ realisation of the tripod and the groves built on Mathlib's finitely supported ℓ² metric, named in 3.1 and 3.2;
  - in the units: the Lean statements, §6.5's identification of the one-space case with `WithLp 2 (I →₀ Y)`, and a third Check in §5.3 (the identity map).

## Doubts about the filed text

Carried from the design, the statuses unchanged:
- Filed §3, route step (1): that some m has x ⪯ w^m, so that κ is defined, is the library's (RC/Modular/Cost.lean), not checked here. The status stays T2.
- Filed §9, Source line: "Margin.lean" is EllipticRank/Star/Screen/Margin.lean, a path slip corrected in the Locators of 3.5.

The design's doubt about ArithmeticTensorProductFormulaPartIX §2.2(c) being unreadable is resolved: that roadmap is open (#8262) and the section check reads the citation there.

## For the human reviewers

- **Overlap.** CATZeroSpaces §6.5 and ContinuousRankLatticesAndFiltrationsPartII §6.1(a) both state that finite ℓ² products of CAT(0) spaces are CAT(0). Scope and ownership names it.
- **List lines for the port.** At the port, CATZeroSpaces' supplier list and its Layer 6 Dependencies need an entry for ContinuumRandomTrees §§1.1 and 1.3, which §6.4 cites. A package cannot carry those lines.
- **Licence.** The three sources are Apache-2.0 texts of the openai/math repository, classed `author-page` in the manifest.
