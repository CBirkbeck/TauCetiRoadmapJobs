# FIX-DESIGN-ArithmeticTensorPricesPartII~2

This repairs the review REV-DESIGN-ArithmeticTensorPricesPartII (round 2, head ff28a62). The review has 5 findings, 7 small corrections, 3 notes and 3 questions for the author.

Files changed:
- `packages/ArithmeticTensorPricesPartII/design/README.md`
- `packages/ArithmeticTensorPricesPartII/design/plan.json`
- `packages/ArithmeticTensorPricesPartII/sources.toml`

This is the design stage. There is no `Suggested.lean`, and nothing was elaborated or `#check`ed. Library names were settled by reading the pinned Mathlib and Tau Ceti sources and the cached OAI26lib module texts.

## F01 (P1) — applied differently

- Old: 9.1, step 1, said "the library builds a tight conic profile"; Scope called dual-test prices unowned.
- New: 8.4 *Dual-test prices* (definition, laws, separation, compactness, insertion, change of field, plane) and 9.0 *Profiles and the height property* (definitions, square devices; (a)–(c)). 9.1 cites 9.0; Scope owns both.
- Differently: dual-test prices sit in Layer 8, needing 8.3(a).

## Evidence F01

The review asked for four things; this is where each now lives:
- (i) the profile with tight and conic: 9.0 Define;
- (ii) the laws from 8.3, 6.1 and ArithmeticTensorPrices 1.1–1.5: 8.4(a) and (d), with exactly those Needs;
- (iii) the amplification: 9.0(c);
- (iv) log₂ of a tight conic profile is a geometric price at most UP_ℂ: 9.0(a).

The new definitions follow the library:
- The square devices of 9.0 follow OAI26lib Cube/Basic.lean, lines 27–108 of the module: `Outline`, `Device`, `Good` (sparse, lower, upper, rough), `Square` and `Amplification`.
- The height property follows ThermalPrice/Height.lean lines 26–42, and its form for a price follows TensorHeight/Defect.lean lines 92–98 (`FiniteObstruction`).
- Profiles, overhead, good and tight follow Flat/Profile.lean lines 37–50, 117–119 and 470–473. Conic follows PeriodRelations/Score/Sectors.lean lines 217–221.
- The overhead identity is `Profile.Tight.overhead` (Flat/Upgrade.lean line 2256). The direct-sum law is `direct` (Flat/Profile.lean line 360).
- The 8.4 laws are the fields of the class `Laws` (TensorPrice/Basic.lean lines 336–422), which `of_estimates` discharges (TensorPrice/Square.lean lines 350–358).

`HeightObstruction` asks for i ∈ K (TensorHeight/Obstruction.lean line 18), but its proof `cube K K.subtype` (TensorHeight/Existence.lean lines 23–27) does not use that hypothesis. So 9.0 is stated for every number field, and the old step 3 of 9.1 (passing to K(i)) is dropped.

The validator accepts a section numbered 9.0.

## F02 (P2) — applied

- Old: the 8.1 route named four undefined inputs and constants of size 10^5000.
- New: 8.1 defines scales, hosts, soups, nearness, the patch rule and compression, with locators. It states inputs (a)–(e) and derives 8.1 in three steps; the constants are parameters of the definitions.
- Plan: api entries and test `near_composition`.

## Evidence F02

The five inputs are the five arguments of `NoCrossing.assemblyStep`, as combined in Price/TensorHeight.lean lines 41–48: `Host.assemblyStep`, `CrossingImpliesPatch.assemblyStep`, the compression step, the phase-A step and `Recut.assemblyStep`.

Each name exists in its cached module:
- `HostDiagonal` in Diagonal/Host.lean;
- `CrossingRule` in Diagonal/PatchCrossing.lean;
- `CrossingImpliesPatch` and `PatchRule` in Diagonal/PatchSpec.lean;
- `PatchImpliesCompression` and `Compression` in Diagonal/GrammarSpec.lean;
- `PhaseA`, `CompressionImpliesPhaseA` and `NoCrossing` in Diagonal/Final.lean;
- `PhaseB` in Diagonal/SoupFast.lean.

The soup, host and fast definitions follow Diagonal/Soup.lean, Host.lean and SoupFast.lean.

## F03 (P2) — applied

- Old: 8.2 applied 6.1 and 6.2 to undefined library functionals.
- New:
  - 5.2 defines trajectories, rays and the transaction preorder.
  - New 5.4 *Trajectory functionals* proves restriction to rays, strict extension with its F-laws, compactness and insertion.
  - 6.1 gains the API "wire-law functions". 8.2 needs 5.4 and applies 6.1 through that API.

## Evidence F03

5.4 cannot cite 6.1: that would be an upward Layer 5 → 6 edge. So 5.4(b) states the properties of F explicitly (monotone, ⊗-additive, wire values, sum penalty Σ_b d_w(a, b)). The new 6.1 API proves the two laws for every such function; this is the form of `PriceGeometry` in WireGeometry/LogPrice.lean. 8.2 then combines the two.

The names cited in 5.4 all occur in the cached modules:
- Trajectory.lean: `Traj`, `Tx`, `ray`, `extend_strict`, `site_extend`;
- Laws.lean: `distOf`, `logPrice`, `closed_distOf`, `insert`;
- Separation.lean: `isCompact_price`, `extend_image`.

## F04 (P2) — applied

- Old: step 1 of 4.3 took H's Gauss extension for the trivial absolute value.
- New: P₀ is a common zero of the losses (directed, closed, nonempty zero sets) on the compact space of Gauss extensions (4.2) of samples at one finite place, t ≤ 1. So P₀ = H on algebraic-integer tensors.
- Needs adds 2.4.

## F05 (P2) — applied

- Old: the 3.2 Check called {T = 0 or b ≥ 0} "the most generous" one-sided price.
- New: that set is a one-sided price, and so is the set of all pairs, since each axiom only asserts affordability. So the axioms bound no budget from below; (recover) of 3.3 does.
- Plan test `most_generous` → `degenerate_prices`.

## C01 (small correction) — applied

5.1 has a new step 4, *Sums*. (X ⊕ X′)^⊗n splits into blocks by words. Middle words are handled by products. Extreme words go through entries, using θ, the inverse u of m^k modulo 2^N, and N = cn + kb. Step 3 is now "Products".

## C02 (small correction) — applied

5.3(a), step 3, no longer ends with ArithmeticTensorPrices 5.3(c). Instead:
- choose k and ε with (k + 1)·2^ε ≤ 2^(k/(2D)), and c = max(Ak, 1);
- count the (k + 1)^m blocks;
- clear denominators, giving height ⌈4C/k⌉;
- conclude with ArithmeticTensorPrices 5.1.

## C03 (small correction) — applied

8.2, step 4: integer errors now come from blocks of r letters, replaced by their real parts, imaginary parts and negated imaginary parts. This gives at most 2^(m−1) words and an alphabet growing by a factor 3 per block. All losses are O(1/r).

## C04 (small correction) — applied

3.2: the midpoint rule now constrains only the placement y (V₁(S) ≤ w). The README adds "The placement x is not restricted", and the plan statement 3.2 follows.

## C05 (small correction) — applied differently

- `AddMonoidAlgebra.gaussNorm` and `AddMonoidAlgebra.gaussNorm_mul` are dropped from the 4.2 Needs, the contracts and the plan.
- 4.2, step 1, now adjoins the variables one at a time, using Mathlib `Polynomial.gaussNorm_mul` and `Polynomial.gaussNorm_isAbsoluteValue` (pin 9a422c5, Mathlib/RingTheory/Polynomial/GaussNorm.lean lines 281 and 288, for a ring, a nonarchimedean absolute value and radius c > 0).

## C06 (small correction) — applied

2.2 gains the API "*Upper price*": every geometric price over ℂ is at most UP_ℂ, proved via short supplies, the wire law and the sum bound.
- 9.2, step 3, and 9.0(a) now cite that API.
- The old Check is replaced by "the upper-price bound on a wire".

## C07 (small correction) — applied

Scope now says:
- SpectralPointsOfPlacedTensors leaves the Layer 6 material for its own continuation, and it is owned here;
- of the three topics ArithmeticTensorPrices plans for this roadmap, dual-test prices are owned here (8.4), and tree decompositions and point counts stay unowned.

The unowned bullet on dual-test prices is deleted.

## N01 (note) — applied

The working vocabulary is now defined where it is used:
- 2.2 defines admissible prices, tight on wires and relays, and states the shared-bit law.
- 5.2 defines trajectories, rays and the transaction preorder.
- 8.2 defines baskets. 5.3 no longer uses the word.

## N02 (note) — applied

- References: "Theorem A.1 (p. 6)".
- 6.2(b) reads d(x, y) ≤ s·‖p(f(x)) − p(f(y))‖.
- 2.4 Needs Tau Ceti `TauCeti.CoordTensor.tensorRank` (TauCeti/LinearAlgebra/CoordTensor/Basic.lean line 428, pin f98bd9c).
- In 5.1, c′ = ⌈c + 2 + |J|C + log₂ d_Y⌉, and ε ≤ 2.
- 2.4, step 1, also restricts the samples.

## N03 (note) — applied

- The Summary says every route is written here and names the proving modules.
- Every "Depth" line is now a timeless "Route detail" line, explained in Conventions. 3.2 gains one too.
- Plan locators and the sources.toml version note follow.

## Questions for the author (answered; not findings)

- *2.1 widths.* Height/Amp.lean and Price/Sum.lean are now in the sources cache. Neither uses homogeneity:
  - Amp.lean prices the sum penalty as `toll s = Flat.width s * log 2` (line 33);
  - Sum.lean bounds sums at the price's own width (lines 47–48, 129–141).
  
  So 2.1 at any width function replaces V₁(s) by W(s). No text change.
- *4.2 injections m_J.* They belong to the library's arena: `label w j = (w j, Arena.num ν j)`, and `label_inj` uses the injectivity of `Arena.num` (Beal/Gauss/Extend.lean lines 136–140). So they are fixed before the price, as 4.2 states. No text change.
- *8.3(b) width 100.* It is the width of SpectralPointsOfPlacedTensors 6.1, which the statement already cites. No text change.

## Checks

The gate, run on the edited README:

```
candidate: ArithmeticTensorPricesPartII is not in the merge order yet; checked as if placed after SpectralPointsOfPlacedTensors (the intake inserts it when its design is accepted)
depcheck: 38 roadmaps, 135 edges, 0 problem(s)
```

- No UPWARD or CYCLE line. The review saw 37 roadmaps and 131 edges. A scratch copy of the unedited README now gates to the same 38 and 135, so the drift comes from the board.
- Plan validation (`design.validate_plan`): `[]`. Summary: "9 layers, 29 targets, 66 tests, 0 gaps". plan.json round-trips with indent 1 and no trailing newline.
- Every section's *Needs* line matches its layer's Dependencies line (script comparison).
- Sweeps:
  - "Depth", "head level", "followed", "were read" and "basket" outside 8.2: none.
  - No LaTeX.
  - Backticked names are library names only.
  - Layer headings are unchanged.

## Adversarial pass on the changed statements

| section | changed statement | test | computed | verdict |
|---|---|---|---|---|
| 2.2 API | H ≤ UP_ℂ for geometric H over ℂ | E_ab(4), ‖a − b‖ = 3 | supply cost 3·log₂ 4 = 6 = H(E_ab(4)) | holds, equality |
| 3.2 | midpoint rule, x unrestricted | E_ab(2): x legs 4 apart, y legs 2 apart (V₁ = 2), collinear midpoint 3 apart | budget (4 + 2 + 2)/2 · ln 2 = 4 ln 2 ≥ 3 ln 2 | consistent with the API |
| 3.2 Check | all pairs form a one-sided price | the six axioms | each only asserts affordability | holds |
| 4.2 step 1 | one variable at a time | Mathlib hypotheses | ring, nonarchimedean v, radius e^(−s) > 0 | applies |
| 4.3 step 1 | loss H(T) − P(T) ≥ 0 on algebraic-integer T | one point, scalar x | 0 − t·ln\|x\|_(v₀) ≥ 0, as \|x\|_(v₀) ≤ 1 | holds |
| 5.1 step 2 | c′ = ⌈c + 2 + \|J\|C + log₂ d_Y⌉, ε ≤ 2 | c = 1, \|J\| = 2, C = 3, d_Y = 5 | c′ = 12; error exponent εn/2 + n·log₂ d_Y + \|J\|Cn − c′n ≤ −(c + 1)n | holds |
| 5.1 step 4 | θ·log₂(d_X·d_X′) ≤ ε/4 | d_X = d_X′ = 4, ε = 1 | θ ≤ 1/16 | admissible |
| 5.3(a) | (k + 1)·2^ε ≤ 2^(k/(2D)) | D = 2, k = 40, ε = 1 | 82 ≤ 1024, so (k + 1)^m·2^(εm) ≤ 2^(km/(2D)) | holds |
| 5.4(d) | insertion | d_v(a, b) = 2, t = 1/4 | 1/2 + 3/2 = 2 | equality |
| 5.4(b) | sum constant Σ_b d_w(a, b) | distances 1, 2, 2 | 3, 3, 4 | smallest usable |
| 6.1 API | wire-law functions satisfy both laws | Euclidean square (6.1 Check) | least slack 0.293 | holds |
| 6.2(b) | domination d(x, y) ≤ s·‖p(f(x)) − p(f(y))‖ | d(a, b) = 1, p = 0, 2, s = 1 | inserted point at 1 gets 1/2, 1/2 ≤ 1 | holds |
| 8.1 | nearness composes | two 1/4-nearnesses | 1/2 < 1 ≤ \|1 − 2z\| for all z ∈ ℤ | contradiction valid |
| 8.2 step 3 | P = cost − δ/2 | basket bound | cost ≤ v(W) ≤ P < cost | contradiction valid |
| 8.2 step 4 | ≤ 2^(m−1) words | m = 3 blocks | even subsets 1 + 3 = 4 = 2² | matches |
| 8.4(d) | rectangle is not tree-like | sides 3, 4 | sums 10, 8, 6; V₁ = 7; 8n + 7n/8 = 8.875n ≤ 9n; 22·18 = 396 < 400 | holds |
| 8.4 Define | c-short elements | ℚ, c = 0 | {−1, 0, 1}; 1/2 never short | holds |
| 9.0(a) | log₂ ρ finite on nonzero tensors | tight ρ, unit pair | ρ(E) = 2 = ρ(E)·ρ(1), so ρ(1) = 1 | holds |
| 9.0 Check | overhead on three corners | (0, 0), (1, 0), (0, 1) | V₁ = 1.7071 ∈ [√2 = 1.4142, 2] | matches 8.4(a) bounds |
| 9.0 Check | conic inequality | leg differences (1, 0), (0, 1), a = 2, b = 3 | √13 = 3.6056 ≤ 5 | holds |
| 9.0 Check | base of logarithms | factor log₂ e = 1.4427 | hypotheses invariant under positive scaling | holds |
| 9.1 | route through 9.0 | K = ℚ(i), x = 1 + i at one point | Σ_σ log₂\|σ(x)\| = 1; v₂(x^n) = n/2 gives b ≥ −1/2; Σ_σ(a_σ + b) ≥ 2(1/2 − 1/2) = 0 | strict hypothesis fails, as it must |

## Citation table

Library names were found by name in the cached texts; module line numbers are given where they were read.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | SpectralPointsOfPlacedTensors 6.1; ArithmeticTensorPrices 9.2(a) | yes | yes: short supplies; sum bound | API route |
| 2.4 | Tau Ceti `TauCeti.CoordTensor.tensorRank` | yes, CoordTensor/Basic.lean line 428 | yes: tensor rank | N02 |
| 4.2 | Mathlib `Polynomial.gaussNorm_mul`, `Polynomial.gaussNorm_isAbsoluteValue` | yes, GaussNorm.lean lines 281, 288 | yes | section, not namespace, `AbsoluteValue` |
| 4.3 | OAI26lib Beal/Gauss/MeanFormula.lean | yes, lines 173–214 | yes: P₀ by compactness | F04 |
| 5.3 | ArithmeticTensorPrices 5.1 | yes (board design) | yes: the rule | C02 |
| 5.4 | Tropical/Trajectory.lean, Laws.lean, Separation.lean | yes, all ten names | yes | F03 |
| 6.1 | WireGeometry/LogPrice.lean (`PriceGeometry`) | yes | yes: laws for wire-law functions | API |
| 8.1 | Diagonal/Host, PatchCrossing, PatchSpec, PatchLocal, GrammarSpec, Final, SoupFast, DSL; Price/TensorHeight.lean | yes | yes: inputs (a)–(e) | F02 |
| 8.2 | Tropical/Block.lean (`budget_tx`, `Discount`, `Basket`, `price_le`), Laws.lean (`wireFamily`); SpectralPointsOfPlacedTensors 6.1 | yes | yes | F03, C03 |
| 8.4 | TensorPrice/Basic.lean (`Laws` fields), Extension.lean (`stretch`), Mask.lean (`extend_field`, `wirelaws`), Square.lean (`buy`, `nonTree`, `plane`, `of_estimates`), Cube/Geodesic.lean | yes | yes | `AsymptoticOrder.of_prices` is used at Square.lean line 353; its own module is not cached |
| 9.0 | Flat/Profile, Flat/Upgrade, Score/Sectors, Cube/Basic, Cube/Plane (`reduction`, line 1456), Cube/Scaffold, Cube/Amplification (`wins`, `of_estimates`), TensorHeight/Defect, Comparison, Amplification (`coupons`, `grid_finance`, `fence_square`), Plane, Existence, ThermalPrice/Height, HeightProfile | yes | yes | `coupons` and `Price.pay_tx` are used in TensorHeight/Amplification.lean lines 234–237 and defined in modules it imports; ArithmeticTensorPrices 2.1–2.5 are matched to `LocalBound`, `fits_shift` and `tax` of Defect.lean by name only |
| 9.1 | 9.0(a)–(c), 8.4; ArithmeticTensorPrices 2.1, 8.5 | yes | yes | old step 3 dropped |
| 9.2 | 2.2 API | yes | yes | C06 |

## Ownership

- This roadmap now owns:
  - trajectory functionals (5.4);
  - dual-test prices (8.4);
  - profiles, square devices and the height property (9.0).
- Search for "dual-test price", "trajectory functional", "square devices" and "conic profile" in board/packages and the content checkout: no other text states them.
  - ArithmeticTensorPrices target.md lists dual-test prices as planned for this roadmap; this is now settled in Scope.
  - The only other hit is an unrelated phrase in RelativisticQuantumFieldTheory.
- Layer 6 is named by SpectralPointsOfPlacedTensors as unowned there. Scope records that it is owned here.
- No supplier edge was added beyond the sections already in plan.json's suppliers.

## For the maintainer

- *Unreadable modules:* none among the modules the README cites.
  - These were fetched through the sources service as repository pages, because their raw files were refused: Diagonal/SoupFast.lean, Diagonal/PatchLocal.lean, Diagonal/DSL.lean, Flat/Upgrade.lean, TensorPrice/Mask.lean, Cube/Scaffold.lean and Cube/Plane.lean.
  - These were fetched raw: TensorPrice/Extension.lean, Cube/Geodesic.lean, TensorHeight/Defect.lean, TensorHeight/Comparison.lean, Price/Height/Amp.lean, Price/Sum.lean and Beal/Gauss/Extend.lean.
  - WireGeometry/Realize.lean is not cited.
  - The OAI26lib manifest entry stays one key. Its version note is now timeless, and its locator adds the folder PeriodRelations/Score.
- *Names changed in plan.json:*
  - new targets 5.4 `TrajectoryFunctional.laws`, 8.4 `DualTestPrice.exists_euclidean` and 9.0 `Profile.heightProperty_of_squareDevices`;
  - tests `upper_bound_satisfied` → `upper_bound_on_wire` (2.2) and `most_generous` → `degenerate_prices` (3.2);
  - prerequisites `tauceti:AddMonoidAlgebra.gaussNorm` and `tauceti:AddMonoidAlgebra.gaussNorm_mul` removed (4.2);
  - 9.1 now needs 8.4, 9.0 and ArithmeticTensorPrices 2.1, 8.5;
  - 8.2 adds 5.4 and SpectralPointsOfPlacedTensors 6.1.
- *Supplier status:* ArithmeticTensorPrices is still a board design outside the merge order, so this roadmap must follow it.
