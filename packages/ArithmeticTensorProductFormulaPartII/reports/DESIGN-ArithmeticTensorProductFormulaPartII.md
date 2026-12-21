# DESIGN-ArithmeticTensorProductFormulaPartII: design report

## What the design covers

The design is `packages/ArithmeticTensorProductFormulaPartII/design/README.md`, with the same plan as data in `design/plan.json` (36 targets, 3 gap entries). It restates the OAI26lib developments RankCircuits/Momentum, QPrice, PriceGeometry, ScoreSector, Chip and Bose in nine layers, one for each filed section. So a citation "Part II §k(x)" in the later parts and in PressureLawsAndTaggedPacketsPartII/PartIV is Layer k, clause (x), the convention Part I's README sets for the family.

| Layer | Sections | Filed |
| --- | --- | --- |
| 1. The measures ν_t and Λ | 1.1 mixtures, ρ_t, ρ_∞, ν_t, Λ; 1.2 theta defect (a); 1.3 defect and Λ = ν_t + ∂_t (b); 1.4 dilations, tails, densities (c), (d), added (g); 1.5 half-spaces and hinges (e), (f) | §1 |
| 2. The Bose measure in the family ν_t | 2.1 (a)–(e) | §2 |
| 3. Prices and crude prices | 3.1 (a); 3.2 (b); 3.3 (c), (i), (ii); 3.4 (iii), (iv); 3.5 (v), (vi) | §3 |
| 4. The geometry of a price | 4.1 (a); 4.2 (b); 4.3 (e); 4.4 (d); 4.5 added (f), CN for classes; 4.6 (c) | §4 |
| 5. Sector prices | 5.1 definitions; 5.2 (a)–(d); 5.3 (e), (f); 5.4 (g), (h) | §5 |
| 6. Devices | 6.1, 6.2 definitions; 6.3 (a)–(e); 6.4 (f); 6.5 (g), (h); 6.6 (i), (j); 6.7 thermal values | §6 |
| 7. The one-row formula | 7.1 definitions; 7.2 (a); 7.3 (b); 7.4 (c), (d) | §7 |
| 8. Doubling | 8.1 definition; 8.2 the estimate | §8 |
| 9. Width on a Euclidean flat | 9.1 (a); 9.2 (b), added (c) | §9 |

Within Layer 4 the sections run in dependency order (insertion needs limits, and CN for prices needs insertion and the class statement). So the filed letters (c), (d), (e) sit in 4.6, 4.4 and 4.3. Every filed letter is kept, and added clauses take new letters: 1.4(g), 4.5(f), 9.2(c).

The triage decisions D1–D9 in `target.md` are applied as follows.
- D1: 3.2 cites Part I §2.3 at the tariff (v, off, 1) and Part I §2.4(d), and states the equivalence of the filed laws with Part I's as T1.
- D2: 1.1 identifies Λ with PressureLawsAndTaggedPackets §1.2, and the Λ halves of (c) and (e) are cited from there.
- D3: 2.1(a) uses Part I §11.5(6). 7.4 cites the general determination, InfinitelyDivisibleLawsAndTriangularArrays §3.8. That is Part I's addition, listed in Part I's additions.json at its package head 837cbff.
- D4: CN for classes is the own section 4.5.
- D5: PlanarPricesInPositiveCharacteristic §§1.4, 5.1, 5.2.
- D6: two StandardDistributions additions, with full units.
- D7: comparisons as remarks in 5.1, 6.2 and 7.4.
- D8: layouts of any set. The design departs from D8 in one point, explained below under Beyond the filed text.
- D9: numbering kept.

## Adversarial pass

Each row is a statement or check of the design and how it was tested. Numerical values were computed in a scratch script (plain Python, standard library).

| # | Claim | Test | Computed value | Verdict |
| --- | --- | --- | --- | --- |
| 1 | 1.2(a) functional equation | both sides at the fixed point x = 1, via Mathlib's `Real.tsum_exp_neg_mul_int_sq` at a = x² | D(1) = 1 − 2Θ(1) ≈ 0.913565 both ways | holds |
| 2 | 1.2(a) antitone, 0 ≤ D ≤ 1 | values | D(1/2) ≈ 0.999986, D(1) ≈ 0.913565, D(2) ≈ 0.499993, D(5) ≈ 0.200000 | holds |
| 3 | 1.2(a) bound for x ≤ 1/2 | at x = 1/2 | 1 − D(1/2) ≈ 1.39·10^(−5) ≤ e^(−2) ≈ 0.135335 | holds |
| 4 | route step A/2 ≥ 2x + n + 1 for x ≥ 2, n ≥ 1 | tightest case n = 1, x = 2 | 2π ≈ 6.283 ≥ 6 | holds (tight) |
| 5 | 1.3(b) tails add to √(2π)/x | t = x = 1 | 1.506628 + 1.000000 = 2.506628 = √(2π) | holds |
| 6 | 1.3(b) mass of ∂_t | dim E ≥ 1: r·g ≠ 0 a.s.; dim 0: E ∖ {0} = ∅ | exactly 1/t, resp. 0 | bound is the right form |
| 7 | 1.4(c) dilation of ν_t | tails of the image of ρ_t | (2/t)·Θ(x/(at√(2π))) = a·ρ_(at)((x, ∞)) | holds |
| 8 | 1.4(d) and added (g) on Site | ∫_(‖x‖>s) dx/(π‖x‖⁴) against (√(2π)/s)·E‖g‖ | 4/s both; E‖g‖ = 2√(2/π) ≈ 1.595769 | consistent |
| 9 | added (g), constant Γ((n+1)/2)·π^(−(n−1)/2) | n = 1, 2, 3, and half-space masses | 1, 0.5, 0.318310 = 1/π; Λ{x₁ > a} = 1/a on ℝ and ℝ² | consistent with PressureLawsAndTaggedPackets §1.2 |
| 10 | 1.5(e) | t = a = ‖x‖ = 1 | ν_1 mass 1/(e − 1) ≈ 0.581977; Λ mass 1 | holds |
| 11 | 1.5(e) against 1.3(b) | Λ − ν_t on a half-space must lie in [0, 1/t] | 1 − 0.581977 = 0.418023 at y = t = 1 | consistent |
| 12 | 1.5(f) hinge formula | derivative of −‖x‖·ln(1 − q(u)) is −q/(t(1 − q)); value | −ln(1 − e^(−1)) ≈ 0.458675 | holds |
| 13 | manuscript's density (2t·sinh(|r|/(2t)))^(−2) | minus the a-derivative of (e) | equal identically | holds; and ≤ 1/r² (ν_t ≤ Λ on ℝ) |
| 14 | 2.1(a) half-space | ν_1{⟨e, z⟩ > 1} against m_0(1) = Z_0(1) − 1 | 0.581977 both | holds |
| 15 | 2.1(b) density below β* | t = 2, ‖x‖ = 1 | 2^(−4)·β(1/2) ≈ 0.318229 ≤ 1/π ≈ 0.318310 | holds |
| 16 | integrability in a (determination) | ∫_0^∞ −ln(1 − e^(−y)) dy | π²/6 ≈ 1.644934 | holds |
| 17 | 3.2(b) needs nonarchimedean v | kernel (1, 1) from two points to one, usual |·| | entries 1, operator norm 2 | the restriction is needed |
| 18 | 3.3(c) law (3′) at c = 0 under the filed convention 0·(−∞) = 0 | k = 0, T ≠ 0 | −∞ = 0 + P(L, T), impossible | read k·ln v(0) as −∞, as the library does (Doubts 1) |
| 19 | 3.3(ii) "with the flag on" | ℓ¹ crude price ln Σ|T(x)| (flag off, k = 1) | w_P({a}) = 1 ≠ 0; c_s = ln 2; (i) holds with c = 1 < 2 | the hypothesis is needed |
| 20 | charge of a crude price | diagonal kernel c·Id with 0 < v(c) < 1 | k·ln v(c) ≤ 0 | forces k ≥ 0 |
| 21 | 3.5(v) last clause needs v nonarchimedean | c ↦ |c|² on ℚ | |1 + 1|² = 4 > 2 | needed |
| 22 | D8 against the library's Layout | Transcendence/Tensor/Layout.lean (Layout: rel, equivalence, separate, glue) | no finite-support field | design follows the library (Beyond the filed text) |
| 23 | 4.2(b) Busemann convexity | ℓ¹ unit square, midpoints of (0,0), (1,1) | (1,0), (0,1) at distance 2 > 0 | the ℓ¹ square is no price's table |
| 24 | 4.5(f), 4.6(c) CN | Euclidean, tripod, ℓ∞ | 1 = 1; 1 ≤ 3; 4 ≤ 0 false | ℓ∞ excluded, others hold |
| 25 | 4.3(e) needs the distance bound | i·(cut price) at the trivial absolute value | d_i(a, b) = i | no limit without the bound |
| 26 | 5.1 scores | x₁·x₂ on {0,1}² dense at two sites | 1 ≠ 0 | not a score, as it should be |
| 27 | 5.2(a) one letter | all-ones tensor on a trial costs 0 | payoff ln v(c) + w(x) | holds |
| 28 | 5.4(g) | D = 1, w = (0, 3); D = c = 1 series | ln(1 + e³) ≈ 3.048587; 0.458675 | holds; matches 1.5(f) |
| 29 | 6.2, 6.4(f) one wire | hc(2, 1) | 1.865504 | holds |
| 30 | 7.4(c) one tap | ∫ gain dν_T against U_r({p}) of 7.2(a) | 0.458675 both at unit data | consistent |
| 31 | G1, 7.3(b) on normed spaces | an air forces CN at midpoints for the norm, the one-sided parallelogram inequality; substituting x ± y gives the reverse | norm is Euclidean | (b) adds nothing beyond inner product spaces; remark in 7.3 |
| 32 | 8.2 one tap | D = c₀ = t = 1 | f(2) − f(1) − ln 2 ≈ −0.219070, |·| ≤ c/t = 0.5; in general ≤ c₀/(4t) | holds |
| 33 | 8.2 degenerate F = {r} | constant from the formula | c = (score r − b)/2, not 0 | first draft's check corrected |
| 34 | 9.1 route | ∫ κ(ρ) dΛ = ∫_0^1 w/(1 + y) dy | w(s)·ln 2 | holds; probe constant c = |s| |
| 35 | 9.2 line | w({0, 1, 2}) = √(2π)·2·E g⁺ | 2 | holds |
| 36 | SD §3.11 unit check | P(Laplace(1) > 1) against ∫_0^∞ (1 − Φ(1/√(2v)))e^(−v) dv | 0.18393972 both (numerical quadrature) | holds |
| 37 | SD §11.6 unit check | (d) with Lebesgue mixing | ∞; with ρ_∞ it is 1/a | first draft's check corrected |
| 38 | 9.2 at nontrivial v from SpectralPointsOfPlacedTensors §8.3 | are submodularity and the triangle bound available for prices at nontrivial v? | no (ArithmeticTensorPricesPartII §1.1 gives joint convexity only) | the route through Layers 7–8 is needed |

## Notions moved down, proposed Part IIs, gaps

- **Notions moved down from later roadmaps:** none.
- **Proposed Part IIs:** none. Nine layers carry the filing; the long T2 developments (Layers 4–7) name their steps and files and need no split.
- **Gaps (plan.json `gaps`), each written as a section the package adds:**
  - `gaussian-scale-mixtures-sfinite`: StandardDistributions, at the end of Layer 11, "multivariate t and Gaussian transformations" (proposed §11.6). The full unit, with route, Checks and Needs, is under "From TauCetiRoadmap.StandardDistributions". Needed by 1.1, 1.3, 1.4, 1.5 and 9.1.
  - `laplace-gaussian-variance-mixture`: StandardDistributions, at the end of Layer 3, "new scalar families" (proposed §3.11). Full unit as above. Needed by 1.5.
  - `cn-inequality-wire-metric-classes`: supplier this roadmap, section "4.5 (a section of its own; belongs with ArithmeticTensorPricesPartII Layer 6: Wire geometry of prices)". ArithmeticTensorPricesPartII is in a pull request (#6991), so it cannot receive an addition.
- **Reserved ids.** No other board plan or package reserves StandardDistributions §11.6 or §3.11 (checked by `roadmaps grep` and over the board's packages); no open pull request adds them.
- **Needs lines.** They cite the two additions in the layer form, for example "StandardDistributions Layer 11 (its section on Gaussian scale mixtures with an s-finite mixing measure, which this roadmap adds)". They cite Part I's addition as "InfinitelyDivisibleLawsAndTriangularArrays Layer 3 (its section on the determination of a measure by its hinge integrals, which ArithmeticTensorProductFormula adds)". Both forms resolve in the section check.
- **Part I's additions.** Part I's addition ArithmeticTensorPrices §8.7 (countable soft maxima) is reached through Part I §7.4(m), as filed. plan.json cites InfinitelyDivisibleLawsAndTriangularArrays §3.8 by its planned id under `roadmap:`. It is Part I's addition, cited and not planned again here.

## Sources that could not be read

None could not be read. Both manifest keys are certified, and nothing was requested.

- **OAI26RHE** (paper.pdf at 25d68c0). Cited by printed number and page, as in the triage; the printed page equals the page position.
- **OAI26lib, opened in this design.** Files read as text (sources cache, through the sources service; "line N" in the cache is the file line plus 4):
  - RankCircuits/Momentum: Defs, Theta, Defect, Tails;
  - RankCircuits/QPrice: Defs, Crude, Direct, Nonarch;
  - RankCircuits/PriceGeometry: Interface, Assembly;
  - RankCircuits/ScoreSector/Defs;
  - RankCircuits/Bose: Basic, Device, Model, Flat, Formula, Doubling, Width, and Assembly (the manifest's fetched file);
  - ExtendedRiemannHypothesis/Price/Defs;
  - Transcendence/Tensor/Layout;
  - HeckeWeil/Prism/KernelAPI. There, bose_hinge and partition_full are fields of the KernelAPI class at OAI26lib line 57 and line 60 of that file's extraction, which matches the filed :53 and :56.
- **OAI26lib, not opened.** Cited at the declarations the filing names: Momentum/Homogeneous, Absolute, Laplace; QPrice/Width, Bounds, Block; the other PriceGeometry files; Transcendence/Tensor/WireGeometry; the other ScoreSector files; Chip/Book; the other Bose files; GWidth; HeckeWeil/Prism/Pupil/Kernel and Root/Unique; BSD/RADCOM/C02/Flight/Landing (a comparison, not used). Each T2 section's "Route detail" line says which of its files were read. Their statuses stay as filed.

## Dependency checks

`T` is the tauceti-roadmap command with the worker's configuration and overlay.

**Direction check:** `T gate --candidate …/design/README.md --only ArithmeticTensorProductFormulaPartII --order merge-order/ORDER.txt --content …/content`. Exit 0.

```
candidate: ArithmeticTensorProductFormulaPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 238 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Insert this roadmap after PlanarPricesInPositiveCharacteristic (merge order 520), its last supplier. ArithmeticTensorProductFormula (518), ArithmeticTensorPricesPartII (517), SpectralPointsOfPlacedTensors (515) and PressureLawsAndTaggedPackets (61) are earlier. The remaining suppliers are on main.

**Section check:** `T gate --sections …/design/README.md --name ArithmeticTensorProductFormulaPartII --content …/content`. Exit 1.

```
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:289: ArithmeticTensorProductFormula §11.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:289: ArithmeticTensorProductFormula §9.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:289: ArithmeticTensorProductFormula §9.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:289: ArithmeticTensorProductFormula §9.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:331: ArithmeticTensorProductFormula §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:331: ArithmeticTensorProductFormula §3.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:363: ArithmeticTensorProductFormula §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:363: ArithmeticTensorProductFormula §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:363: ArithmeticTensorProductFormula §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:773: ArithmeticTensorProductFormula §7.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1181: ArithmeticTensorProductFormula §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1181: ArithmeticTensorProductFormula §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1204: ArithmeticTensorProductFormula §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md:1204: ArithmeticTensorProductFormula §1.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 14 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**False positives: all 14 lines.** Each is a citation of the base roadmap ArithmeticTensorProductFormula (Part I), which is at merge order 518, before this roadmap. Part I is a board package in review, neither on main nor in an open content pull request (`roadmaps list` shows no pull request for it). So the checker finds no roadmap of that name.

Every cited id exists as a section heading in Part I's package README at its current head (branch fork/chris-x23/PKG-ArithmeticTensorProductFormula at 837cbff; checked heading by heading):
- §§1.1, 1.2, 1.3;
- §§2.1, 2.2, 2.3, 2.4;
- §3.1;
- §7.4;
- §§9.1, 9.3, 9.5;
- §11.5, and §11.7, which is cited for comparison only.

The lines clear when Part I's pull request opens. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The citations of PressureLawsAndTaggedPackets, ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and SpectralPointsOfPlacedTensors resolve against their open pull requests. The layer-form citations of the StandardDistributions additions and of Part I's InfinitelyDivisibleLawsAndTriangularArrays addition also resolve.

**Further checks.**
- `T roadmaps resolve` on the README lists only "ArithmeticTensorProductFormula §2.3: no roadmap … on main or in an open pull request", the same timing issue, and "Lean names found nowhere: None".
- The tool does not check names outside TauCetiRoadmap. Every backticked Mathlib and Tau Ceti name was checked by hand in the content checkout's pinned packages (mathlib 9a422c5, TauCeti f98bd9c), namespaces included.
- `T signs` on the README: 0 problems.
- `T sources check` on sources.toml: 0 problems.
- `T roadmaps overlaps` on the README:
  - no other open pull request changes this roadmap;
  - no cited id is dropped or only defined in an open revision;
  - the closest roadmaps in vocabulary are ArithmeticTensorPricesPartII (0.31), PlanarPricesInPositiveCharacteristic (0.28), RankTestsAndBlockApproximation (0.23) and ArithmeticTensorPrices (0.20);
  - no roadmap is close in results and headings.

## Filed text

Each row is one filed section or part of one. Where the filing writes "Part I §n", the design uses Part I's package ids. Part I's README reads §k(x) as Layer k, clause (x) (its Clause labels and Downstream consumers).

| Filed | In the design | Mark |
| --- | --- | --- |
| Scope paragraph | Summary; Layers 1–9 | reworded: the filed Layers 1–3 (§§1–2, 3–5, 6–9) become Layers 1–9, one per filed §, so that "§k(x)" is Layer k clause (x) |
| What the statuses mean | Conventions, Sources and status | same |
| Owned elsewhere and not restated | Scope and ownership; Exact supplier contracts | reworded; Part I §§1, 2(b), (d), 7, 9 → §§1.1–1.3, 2.2, 2.4, 7.4, 9.1–9.5; PP §4(a), (b) → PlanarPricesInPositiveCharacteristic §§1.4, 5.1, 5.2 (renumbered at #7654) |
| Notation and conventions | Conventions | reworded; the reading of (3′) at c = 0 made explicit (Doubts 1) |
| §1 definitions | 1.1; Θ, D in 1.2; δ_t, ∂_t in 1.3 | reworded |
| §1(a) | 1.2(a) | same |
| §1(b) | 1.3(b) | same |
| §1(c) | 1.4(c) | same; the Λ half cited: PressureLawsAndTaggedPackets §1.2 (Λ(tU) = Λ(U)/t); no difference |
| §1(d) | 1.4(d) | same; σ-finiteness of Λ also in PressureLawsAndTaggedPackets §1.2 |
| §1(e) | 1.5(e) | same; the Λ half cited: PressureLawsAndTaggedPackets §1.2, which states it for unit x; general x ≠ 0 by scaling, x = 0 trivially; the filed squeeze route is kept as a Check |
| §1(f) | 1.5(f) | same |
| §1 Check | 1.1, 1.3, 1.5 Checks | same |
| §1 Route | routes of 1.2–1.5 | reworded |
| §1 manuscript remarks | remarks in 1.1, 1.3, 1.5 | reworded; MS line numbers replaced by printed numbers and pages |
| §1 Needs: SD §3.1, Layer 11 | 1.5 Needs (§3.1); 1.1, 1.3–1.5 Needs (the Layer 11 addition) | same |
| §1 Needs: ThetaSeries Layer 1 | remark in 1.2 | moved: the route uses Mathlib's `Real.tsum_exp_neg_mul_int_sq` only, so ThetaSeries is no prerequisite; it stays cited as the general Poisson summation |
| §1 Needs: Mathlib `Real.tsum_exp_neg_mul_int_sq`, `Measure.ext_of_charFun` | 1.2 Needs; Needs of the StandardDistributions §3.11 unit | moved: ext_of_charFun is used only in the Laplace addition's route |
| §1 addition to SD Layer 11 | StandardDistributions §11.6 (planned), full unit in the contracts; gap gaussian-scale-mixtures-sfinite | same |
| §1 addition to SD §3.1 | StandardDistributions §3.11 (planned, end of Layer 3), full unit; gap laplace-gaussian-variance-mixture | moved: an addition is a new section at the end of a layer, so it follows §3.10 rather than amending §3.1; content same |
| §1 Source, Status | Locators of 1.1–1.5; T1 | same (file lines dropped in the README, as its rules require) |
| §2(a)–(e) | 2.1(a)–(e) | same |
| §2 "No single Lean statement says this …" | 2.1 | same |
| §2 Route | 2.1 Route | reworded: (a) applies Part I §11.5(6) directly (its route checks integrability in a); (c) from 1.4(g), the filed dominated-convergence route kept as an alternative |
| §2 Check | 2.1 Checks | same |
| §2 Needs: §1; Part I §9(a)–(d), (f), (g) | §§1.4, 1.5; ArithmeticTensorProductFormula §§9.1, 9.3, 9.5 | same |
| §2 Needs: addition to IDL §3.2 | 7.4 Needs; contracts | cited: InfinitelyDivisibleLawsAndTriangularArrays §3.8, the same statement added by ArithmeticTensorProductFormula; its case μ′ = B_0, ArithmeticTensorProductFormula §11.5(6), serves 2.1; no difference |
| §2 Source, Status | 2.1 Locators; T1 | same |
| §3(a) | 3.1(a) | same; the filing's "layouts of a finite set X" extended to layouts of any set, which filed §5 uses ("a set X (finite or not)"); for finite X it is the filed definition |
| §3(b) | 3.2(b) | cited: ArithmeticTensorProductFormula §2.3(c) at the tariff (v, off, 1) and §2.4(d); the filed laws and the dictionary are stated, the equivalence with T1 route |
| §3(c) | 3.3(c) | same; (3′) at c = 0 read as the library reads it (Doubts 1) |
| §3(i), (ii) | 3.3 | same |
| §3(iii), (iv) | 3.4 | same |
| §3(v), (vi) | 3.5 | same; (vi) through PlanarPricesInPositiveCharacteristic §1.4 (filed PP §4(a)(iii), renumbered) |
| §3 Route, tree cases, MS remark | 3.3–3.5 routes and remarks | reworded |
| §3 Needs | Needs of 3.1–3.5 | same; PP §4(a) → PlanarPricesInPositiveCharacteristic §1.4 |
| §3 Source, Status | Locators; statuses | same |
| §4 definitions | Layer 4 opening | reworded; in "(L, X) ↦ P(f_*L, X)" and "Q(f_*L, X) = P(L, X)" the tensor is written T (Doubts 2) |
| §4(a) | 4.1(a) | same |
| §4(b) | 4.2(b) | same |
| §4(c) | 4.6(c) | same |
| §4(d) | 4.4(d) | same |
| §4(e) | 4.3(e) | same |
| §4 "one proposition … own term" | 4.6 | same |
| §4 Route | routes of 4.1–4.6 | reworded |
| §4 comparisons (AP2 §8.4(c); MS §3.3.3) | remarks in 4.3, 4.4, 4.6 | same |
| §4 Needs | Needs of 4.1–4.6 | same, except AP2 §8.4(c), moved to the comparison remarks: (d), (e) do not use it |
| §4 Needs: addition to AP2 §6.2 | 4.5(f) | moved: an own section that says it belongs with ArithmeticTensorPricesPartII Layer 6, after §6.2, since that roadmap is in a pull request |
| §4 Source, Status | Locators; T2 | same |
| §5 definitions | 5.1 | same |
| §5(a)–(d) | 5.2 | same |
| §5(e), (f) | 5.3 | same |
| §5(g), (h) | 5.4 | same |
| §5 Route, MS remark | routes; remark in 5.1 | reworded |
| §5 Needs, Source, Status | 5.1–5.4 | same; Part I §7 (Needs) → ArithmeticTensorProductFormula §7.4 |
| §6(a)–(c) definitions | 6.1, 6.2 | reworded: the labels (a)–(c) of the definitions are dropped, since they clash with the labels (a)–(c) of the statement (Doubts 3) |
| §6 Statement (a)–(j) | 6.3(a)–(e), 6.4(f), 6.5(g), (h), 6.6(i), (j) | same |
| §6 Thermal values | 6.7 | same |
| §6 Route, MS remark | routes; remark in 6.2 | reworded |
| §6 Needs, Source, Status | 6.1–6.7 | same |
| §7 definitions | 7.1 | same |
| §7(a) | 7.2(a) | same, stated on every pseudometric space (the generality the filing records for the library), with the filed finite-dimensional form stated as its case |
| §7(b) | 7.3(b) | same, stated on every real normed space, with the filed form stated as its case |
| §7(c), (d) | 7.4 | same |
| §7 comparisons (Part I §11(5); the BSD comparison files) | remarks in 7.4 and 5.1 | reworded; Part I §11(5) → §11.7(5) |
| §7 Route, MS remark | routes of 7.2–7.4 | reworded |
| §7 Needs | 7.1–7.4 Needs | same; "§2 (the addition)" → cited: InfinitelyDivisibleLawsAndTriangularArrays §3.8 (ArithmeticTensorProductFormula's addition) |
| §8 definition | 8.1 | same; the iterate bound now has its one-line route, and two consequences are added (c ≥ 0; differences double). Its status reads "definition, with T1 consequences". The filed T2 is kept for the statement, 8.2 |
| §8 Statement | 8.2 | reworded: "absolute value v" written "nonarchimedean absolute value v", since a price exists only for such v (Doubts 4) |
| §8 Route, MS remark, Needs, Source, Status | 8.2 | same |
| §9(a), (b) | 9.1(a), 9.2(b) | same |
| §9 Route, Check | 9.1 Route; 9.2 Checks | same |
| §9 comparisons | 9.2 | reworded; PP §4(b)(ii) → PlanarPricesInPositiveCharacteristic §5.2. SpectralPointsOfPlacedTensors §8.3 assumes monotonicity, intersecting submodularity, joint convexity, the pair values and a triangle bound. The filing names joint convexity and the triangle bound. The design names the two laws not established for prices at nontrivial v, intersecting submodularity and the triangle bound, since ArithmeticTensorPricesPartII §1.1 gives joint convexity. The conclusion is the filing's |
| §9 Needs, Source, Status | 9.1, 9.2 | same |
| Why it matters: end goal | Summary, first sentence | reworded |
| Why it matters: the rest | Summary; Scope and ownership | reworded; additions: IDL §3.2 → InfinitelyDivisibleLawsAndTriangularArrays §3.8 (Part I's), AP2 §6.2 → own 4.5 |
| Known sources | References; sources.toml | same; MS line numbers replaced by printed numbers and pages |
| Suggested name | the roadmap's name | same |
| Licence class | sources.toml | same: Apache-2.0, recorded in both version notes; the manifest's licence_class is the triage's |

## Beyond the filed text

- **G3, 1.4(g).** The density Γ((n+1)/2)·π^(−(n−1)/2)·‖x‖^(−(n+1)) of Λ when dim E = n ≥ 1, with a complete route from Mathlib (Gaussian density, Tonelli, linear substitution, `integral_rpow_mul_exp_neg_mul_rpow`). PressureLawsAndTaggedPacketsPartIV uses it.
- **G2, 9.2(c).** 9.1(a) and 9.2(b) on every real inner product space, through the span of s and Part I §1.2(c).
- **G1, 7.2(a) and 7.3(b).** Stated at the generality the filing records for the library (pseudometric and normed spaces). The filed finite-dimensional forms are stated as their cases. There is also a remark, derived here, that an air on a normed space forces an inner-product norm, so (b) adds nothing beyond inner product spaces of any dimension.
- **Routes changed.**
  - 2.1(a) uses Part I §11.5(6) instead of the general determination.
  - 2.1(c) comes from 1.4(g).
  - The Λ halves of 1.4(c) and 1.5(e) come from PressureLawsAndTaggedPackets §1.2.
- **Checks.** All Checks not in the filing, listed in the adversarial table:
  - the ℓ¹ crude price and the charge sign;
  - the ℓ¹ square and the ℓ∞ configuration;
  - unbounded limits;
  - histogram scores;
  - hc values;
  - the one-tap doubling bound;
  - the degenerate doubling cases;
  - the probe constant;
  - the plane example through ArithmeticTensorPricesPartII §8.4(d) and 3.5(vi).
- **The two StandardDistributions units.** Written in full, with routes, Checks and Needs.
- **8.1.** c ≥ 0, and differences of doubling functions double; the iterate bound has its route written out.
- **Layouts of any set (3.1(a)).** The triage's D8 proposed adding finite support to the definition. The library's Layout (Transcendence/Tensor/Layout.lean) asks only separation and gluing, and the filing itself adds "with finite support" where needed (§5(h), §6(a)). So the design follows the library: support of any size, with an example of infinite support. Layouts of finite support are Part I's separating views.
- **Comparisons (D7).** Sector prices against Part I's scored prices (5.1); devices against Part I's features, taps and masks (6.2); the one-row formula against Part I §11.7(5) (7.4). All are remarks.
- **The plan for the package's Lean file**, in prose (Scope and ownership).
- **Worked examples.** One tap through Layers 5–8, the Bose measure, and a segment.

## Doubts about the filed text

1. **Law (3′) at c = 0.** The filing's conventions multiply as in EReal, with 0·(±∞) = 0. Read so, (3′) at c = 0 and k = 0 says −∞ = P(L, T) for T ≠ 0, which contradicts law (1). Then no crude price of charge 0 would exist, against §3(v), which uses k = 0. The library's law sends −∞ to −∞ for every charge (scaleBot in ExtendedRiemannHypothesis/Price/Defs.lean, used by val_smul in RankCircuits/QPrice/Defs.lean). The design keeps (3′) for every c and states that k·ln v(0) is read as −∞, which is a plain slip of convention.
2. **§4 pull-back and extension.** "(L, X) ↦ P(f_*L, X)" and "Q(f_*L, X) = P(L, X)" use X, the filing's letter for the index set, in the tensor's place. They are read with T: a plain slip.
3. **§6 labels.** The filing labels its definitions (a)–(c) and its statements (a)–(j) in one section. The design drops the definition labels; consumers cite the statement labels (Part X cites §6(g)).
4. **§8.** The statement says "absolute value v". A price at W for v is defined only for nonarchimedean v (§3(b); the library's Price carries IsNonarchimedean), so the design writes "nonarchimedean". No content changes.
5. **Not opened.** The library files listed under "Sources that could not be read" as not opened were not opened in this design. Their statuses stay as filed, and each section's Route detail says what was read.
6. **Needs entries that are not prerequisites.** ThetaSeries Layer 1 (§1), Mathlib `Measure.ext_of_charFun` (§1) and AP2 §8.4(c) (§4) are not prerequisites of the routes the sections write. They are kept as citations in remarks and in the addition's Needs (Filed text rows).

## Ownership against open pull requests

`T roadmaps overlaps` against main (c1c913c) and the heads of 414 open roadmap pull requests finds nothing that changes this roadmap, nothing dropped and nothing close in results or headings. RankTestsAndBlockApproximation (#7661), close in vocabulary, was read: it treats rank tests, block approximation of tuples and costs of matrices under Euclidean planar price systems, and owns none of the objects here.

Earlier `roadmaps grep` searches over main, the open heads and the board's packages found no other owner of these subjects:
- crude prices, folding at nontrivial absolute values, sector prices, devices or thermal values;
- the one-row formula, the theta defect, hinge integrals of ν_t, or doubling;
- a Gaussian scale mixture with an infinite mixing measure, or the Laplace law as a variance mixture.

Scale mixtures appear only with probability mixing laws (StandardDistributions §11.1, KernelsAndSpectralMethods §8.2, IdentifiabilityOfFiniteMixtures #4769). The CN clause for classes appears only as step 2 of the route of ArithmeticTensorPricesPartII §6.2.

The shared objects are cited, not restated:
- Λ_E is PressureLawsAndTaggedPackets §1.2's (#7656);
- prices, the Bose measure and B_0's determination are Part I's;
- the class theorem is ArithmeticTensorPricesPartII §6.2's (#6991);
- dual-test prices as local prices are PlanarPricesInPositiveCharacteristic §1.4's (#7654).

So the design owns no subject that an open pull request owns.
