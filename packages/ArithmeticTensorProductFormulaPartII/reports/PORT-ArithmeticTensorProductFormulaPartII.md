# PORT-ArithmeticTensorProductFormulaPartII

- Branch: `roadmap/arithmetic-tensor-product-formula-part-ii`, from main at ac66e1f (the worker's supplier-additions commit, which adds StandardDistributions §§3.11 and 11.6).
- Head commit: b5ce270 "ArithmeticTensorProductFormulaPartII: roadmap (README, Suggested.lean, metadata)".
- Files: `TauCetiRoadmap/ArithmeticTensorProductFormulaPartII/README.md`, `Suggested.lean`, `metadata.toml` (`topic = "math.PR"`, `core = true`, as StandardDistributions and LargeDeviations on main; the roadmap builds probability and convex geometry, a core area). Nothing outside the folder was edited.

## Build

`lake build TauCetiRoadmap.ArithmeticTensorProductFormulaPartII.Suggested`:

```text
Build completed successfully (6516 jobs).
```

10 warnings, all `declaration uses 'sorry'` (the ten theorems); no other warning, no error.

## Gate

```text
gate ArithmeticTensorProductFormulaPartII: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
```

The first run, before the commit, failed only on `dirty` (the uncommitted folder). Running `.github/scripts/check_fingerprint_changes.py` had left a `.github/scripts/__pycache__/` directory; I deleted that generated cache before the final run.

## Draft pull request body

This roadmap serves three end goals of the source collection: for elliptic curves over ℚ, all zeros of the completed L-function lie on Re s = 1 (TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions), and the rank equals the order of the L-function at s = 1 (RankAndOrderOfVanishingForRationalEllipticCurves); for abelian varieties over number fields, Ш is finite (TorsorPointsAndPairingIncrementsForTateShafarevichClasses). The collection's formal assemblies reach all three from named inputs, among them modular prices that the planned later parts of the ArithmeticTensorProductFormula family are to state. This second part, after ArithmeticTensorProductFormula, holds the tensor geometry that needs neither a flat nor arithmetic, and it proves none of the three results itself. It defines a family of Gaussian scale mixtures ν_t on every finite-dimensional real inner product space, decomposes the measure Λ as ν_t plus a defect of mass at most 1/t, computes their half-space masses and hinge integrals, and identifies ν_1 on the site space with the Bose measure of Part I. It defines prices on any set of sites at any width function for every nonarchimedean absolute value, and crude prices, which ask only a binary sum bound, at every absolute value, and proves folding and the exact direct-sum law for crude prices. For prices it proves the wire laws, limits along ultrafilters, insertion of points and the CN inequality for the pair distance. On sector prices of scored tensors and a calculus of devices in one row variable it builds thermal values and proves the one-row formula: on a Euclidean flat, a thermal value at temperature T is the ν_T-integral of the gain of the profile. With a doubling estimate for thermal values, this gives the width of a price on a Euclidean flat: W(σ(s)) equals the Gaussian width of s, at every nonarchimedean absolute value, from the pair distances alone. The same pull request adds two sections to StandardDistributions: §11.6, Gaussian scale mixtures with an s-finite mixing measure, and §3.11, the Laplace law as a Gaussian variance mixture.

## Suppliers still in pull requests

ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, PressureLawsAndTaggedPackets, PlanarPricesInPositiveCharacteristic, SpectralPointsOfPlacedTensors and ArithmeticTensorProductFormulaPartIII. All six are earlier in the merge order (ArithmeticTensorProductFormulaPartIII at line 525, this roadmap at 527). ArithmeticTensorProductFormulaPartIII has advanced to a new head (0bce930) since the package's last round. I re-read its §6.1(a), §3.2(i) and §3.3(ii) there: they state what 4.5(f) cites and what the comparison in 3.4 says, with the same class hypotheses and the same fraction convention. It cites no section of this roadmap on a Needs line. The other five heads are the ones the package's last round read (4300cfd, d367250, 571f6d5, 36ed10d, ccb2323).

Only an open revision defines: none (the overlaps report lists none, and no citation uses a revision's numbering).

## What moved from the Lean to the README

Nothing. `Suggested.lean` is the package's file unchanged:
- one import, `Mathlib.Probability.Distributions.Gaussian.Multivariate`; `#min_imports` reports "Imports are minimal";
- ten headline theorems, each with `sorry`: 1.3(b), 1.4(g), 1.5(f), 2.1(a), 3.4(iii), 3.4(iv), 4.6(c), 7.4(d) for one price, 8.2 and 9.2(b);
- the 34 definitions they need, all with real bodies on native carriers;
- no sorry'd data, no `set_option`, no `example`, no `variable` block.

The module docstring says that every headline is statable. It also explains why 1.3(b) is stated as "Λ − ν_t is a finite measure of mass at most 1/t", the headline as the Summary gives it: the explicit defect needs the theorem 1.2(a) before its defining distribution function is a `StieltjesFunction`.

The README's "Lean statements" paragraph under Scope and ownership was a catalogue of the Lean names. It is replaced by one sentence per section ("In Suggested.lean, … is `…`") at 1.1, 1.3, 1.4, 1.5, 2.1, 3.1, 3.2, 3.3, 3.4, 4.6, 5.1, 6.2, 6.7, 7.1, 7.4, 8.1, 8.2 and 9.2. This applies the review's note REV-PKG~5/N01, and it is the form ArithmeticTensorProductFormula uses. All 44 Lean names now appear in the README at their sections, and every backticked name of this roadmap's own is declared.

**Binder check.** I appended `#check @TauCetiRoadmap.ArithmeticTensorProductFormulaPartII.<name>` for all 44 declarations to the file, elaborated it once with the build command and then restored the file (byte-identical, checked with `cmp`). Every declaration carries its binders in its own signature, since the file has no section variables. Each elaborated type agrees with its README statement:
- `integral_hinge_nuMeasure`, `exists_lambdaMeasure_eq_nuMeasure_add` and `lambdaMeasure_eq_withDensity` keep `[BorelSpace E]` and `[FiniteDimensional ℝ E]`;
- the price theorems keep `IsPrice v W P`, which carries `IsNonarchimedean v`;
- `crudePrice_fold` and `crudePrice_direct` keep `IsLayout L`, `IsSupportedIn L s`, `s.Nonempty` and `[Fintype X]`;
- `isDoubling_thermalValue` keeps `IsGood r F` and the lower bound `b`.

Nothing changed.

## Supplier replacements and duplication removals

- **StandardDistributions §§11.6 and 3.11.** The worker's commit ac66e1f placed them under the ids the package planned. Every Needs line, Dependencies paragraph and route that cited "StandardDistributions Layer 11 (its section on Gaussian scale mixtures …, which this roadmap adds)" or the Layer 3 equivalent now cites `StandardDistributions §11.6`, `§3.11` or `§§3.1, 3.11 and 11.6`.
- **Restated units removed.** Under `### From TauCetiRoadmap.StandardDistributions` the README restated the two supplier units whole (statements, routes, Checks and Needs). Each is now a contract entry: what is used, with its clause letters and the sections that use it. Cite, do not restate.
- The Tau Ceti contract entry for `TauCeti.Probability.laplaceMeasure` now reads "through StandardDistributions §§3.1 and 3.11".
- **Duplication sweep** by object, against main and the open roadmap pull requests (`roadmaps grep`, plus the sibling checkouts of the six suppliers above):
  - crude prices and their folding, sector prices, thermal values, the one-row formula, the theta defect, the hinge cost, doubling, and the Gaussian variance mixture of the Laplace law: no other owner;
  - "scale mixture" hits elsewhere (KernelsAndSpectralMethods §8.2, IdentifiabilityOfFiniteMixtures §5.2, StandardDistributions §11.1) are kernels, identifiability of finite mixtures, or mixtures with a probability mixing law, not M_E(ρ) for an s-finite ρ;
  - "CN inequality" and "Busemann" hits (ContinuousRankLatticesAndFiltrationsPartII, LatticeSystemsWithRealScalingAndPlaces, CATZeroSpacesPartII and others) are about CAT(0) spaces in general, not price distances;
  - ArithmeticTensorProductFormula's scored prices, devices and one-row formula for features are parallel objects, recorded as remarks (5.1, 6.2, 7.4), as the package had them;
  - ArithmeticTensorProductFormulaPartIII's recognition law is compared in 3.4, and its §6.1(a) is cited in 4.5.

  No removal was needed.
- **Pinned libraries.**
  - Mathlib (9a422c5) and Tau Ceti (f98bd9c) have every declaration the README names. I opened each of `Real.tsum_exp_neg_mul_int_sq`, `integral_rpow_mul_exp_neg_mul_rpow`, `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`, `ProbabilityTheory.stdGaussian_map`, `ProbabilityTheory.stdGaussian_eq_map_pi_orthonormalBasis`, `ProbabilityTheory.gaussianReal_of_var_ne_zero`, `MeasureTheory.Measure.integral_comp_smul`, `RealRMK.rieszMeasure`, `riesz_extension`, `geometric_hahn_banach_compact_closed`, `InnerProductSpace.ofNorm`, `MeasureTheory.Measure.ext_of_charFun`, `ProbabilityTheory.expMeasure`, `MeasureTheory.Measure.prod_sum_right`, `MeasureTheory.Measure.addHaar_smul`, `StieltjesFunction.measure`, `Polynomial.taylor`, `TauCeti.softMaximum`, `TauCeti.IsGeodesicSegment.dist_sq_le`, `TauCeti.Probability.laplaceMeasure`, `TauCeti.Probability.charFun_laplaceMeasure` and `TauCeti.Probability.laplaceMeasure_of_nonpos`.
  - Neither library has a price, a crude price, a sector price, the measures ν_t, a Gaussian width or a hinge determination. `TauCeti.softMaximum` is a real soft maximum at a scale β on `EuclideanSpace ℝ ι`, not the `WithBot ℝ`-valued soft maximum with width 0 that `softMax` needs, so `softMax` stays.

## Fixes from the read-through as an upstream reviewer

1. **Summary.**
   - It ran to 739 words with every supplier listed. It is now about 460 words of prose plus formulas.
   - The neighbours are cut to the five nearest (ArithmeticTensorProductFormula, PressureLawsAndTaggedPackets, StandardDistributions, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormulaPartIII); the complete list stays in the contracts.
   - The ownership bookkeeping ("this roadmap adds to it …") is gone.
   - The one-row headline now has its hypothesis T > 0, which 7.4(d) carries.
   - ρ_∞ is described by its tails on (0, ∞).
   - The end-goal sentence and the chain are kept, in the README's own words. No claim was added.
2. **Notation clash in Layer 9.** In 9.2(c) both the width function and the first intrinsic volume were W, so the clause read "W(σ(s)) = W(s)". The first intrinsic volume is now V₁, in the Layer 9 opening, 9.2(c) and its route, the comparison with SpectralPointsOfPlacedTensors §8.3, and the contract line for SpectralPointsOfPlacedTensors §8.1. The statement is unchanged.
3. **Jargon.** "The tree" (3.4, a heading under Scope and ownership, and a 9.2 comparison) is now "other roadmaps" or "those roadmaps". The tripod "tree" in the 4.5 Check is a metric tree and stays.
4. **Layer 3 opening.** "This layer restates the prices of ArithmeticTensorProductFormula" read as a duplication. It is now "states the prices of ArithmeticTensorProductFormula at a nonarchimedean absolute value, on any set of sites, by five laws", which is what 3.2(b) does, citing ArithmeticTensorProductFormula §2.3(c).
5. **Timeless text.** These phrases are gone or reworded: "which this roadmap adds" (twelve places), "which is on main", "is not an addition" and "the library was not built" (now "is cited as text, not as a build"). Scope and ownership now says that StandardDistributions states the two facts in its own generality.
6. **Downstream consumers.** The line "Roadmaps on Lévy-type measures or Gaussian mixtures may cite the two additions to StandardDistributions" is about another roadmap's consumers and was dropped.
7. **REV-PKG~5/C01.** In 4.6, the insertion step passes to the closure by bounded distance tables, not by 4.3(e). The package's red-team repairs had already made this change, and I confirmed it is in the text: the bound e_n(∗, x) ≤ t·d_n(a, b) + d_n(a, x) and the limit of the tables.

## Checks

Dependency direction:

```text
depcheck: 77 roadmaps, 276 edges, 0 problem(s)
```

Sections:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at d367250); ArithmeticTensorPricesPartII (#6991 at 571f6d5); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorProductFormulaPartIII (#7833 at 0bce930); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against 84f9f722394b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citations (`roadmaps resolve`): no Lean name is found nowhere. Two cross-roadmap citations are listed as found nowhere: StandardDistributions §11.6 (README line 71) and §3.11 (line 224). The resolver reads main and #5447, not this branch. Both sections are on this branch, at `TauCetiRoadmap/StandardDistributions/README.md`, headings "### 3.11 The Laplace law as a Gaussian variance mixture" and "### 11.6 Gaussian scale mixtures with an s-finite mixing measure" (commit ac66e1f). They are false positives until the branch merges.

Fingerprints: `check_fingerprint_changes.py --base origin/main` reports "0 sections of 0 roadmaps change fingerprint". The additions are new sections, and the roadmap is new, so no record file is needed.

Overlaps: none listed. No open pull request changes this roadmap or drops an id it cites, and no other pull request or package adds 3.11 or 11.6 to StandardDistributions.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.3, 1.4, 1.5, 9.1 | StandardDistributions §11.6 | yes, this branch (ac66e1f) | yes | (a) countable additivity, (b) dilations with \|a\|, (c) absolute continuity, (d) tails of positively homogeneous f ≥ 0 |
| 1.5 | StandardDistributions §3.11 | yes, this branch | yes | (b) at b = t/n ≠ 0, x ≠ 0: Laplace of scale (t/n)·‖x‖ |
| 1.5 | StandardDistributions §3.1 | yes, main | yes | Laplace law, mass above a > 0 is e^(−a/b)/2 |
| 1.1, 1.4, 1.5 | PressureLawsAndTaggedPackets §1.2 | yes, 4300cfd | yes | Λ_E: σ-finite, isometry-invariant, Λ(t·U) = Λ(U)/t, unit half-space mass 1/c |
| 2.1 | ArithmeticTensorProductFormula §§9.1, 9.3, 9.5, 11.5 | yes, d367250 | yes | β, F_(q,s), scaling and splitting, hinge integrals and Z_0, determination of B_0 (11.5(6)) |
| 3.1, 3.2 | ArithmeticTensorProductFormula §§2.1–2.4, 3.1 | yes, d367250 | yes | tariffs, layouts, prices at a tariff on any (S, W), the dictionary, views |
| 5.4 | ArithmeticTensorProductFormula §7.4 | yes, d367250 | yes | (m) countable soft maxima in nats |
| 7.4 | ArithmeticTensorProductFormula §11.5 | yes, d367250 | yes | (7) on a separable real Hilbert space, s-finite, no mass at 0, hinges integrable in a |
| 9.1, 9.2 | ArithmeticTensorProductFormula §§1.1, 1.2, 1.3 | yes, d367250 | yes | the Gaussian width; 1.2(c) for every finite-dimensional V ⊇ S; w = W |
| 3.2, 3.5, 4.1, 4.4, 5.3, 5.4 | ArithmeticTensorPrices §§8.1–8.4, 9.2 | yes, main | yes | soft maxima, block families, flexible and local prices, sum bound, wires, moving legs |
| 3.5 | ArithmeticTensorPricesPartII §8.4 | yes, 571f6d5 | yes | dual-test prices |
| 4.2 | ArithmeticTensorPricesPartII §§1.1, 6.1 | yes, 571f6d5 | yes | exterior decomposition of a doubled wire (step 3 of 1.1); the two wire laws |
| 4.5 | ArithmeticTensorPricesPartII §§6.1, 6.2 | yes, 571f6d5 | yes | the class hypotheses; step 2 of the route of 6.2 |
| 4.5 | ArithmeticTensorProductFormulaPartIII §6.1 | yes, 0bce930 | yes | (a): same four class properties, d(o, x) = t·d(x, y), d(o, y) = (1 − t)·d(x, y), the same inequality for every z |
| 4.5 | CATZeroSpaces §§1.1, 6.2 | yes, main | yes | CN at midpoints; normed CAT(0) spaces are inner product spaces |
| 6.6 | ArithmeticTensorPricesPartII §1.1 | yes, 571f6d5 | yes | joint convexity in the placement |
| 3.5 | PlanarPricesInPositiveCharacteristic §1.4 | yes, 36ed10d | yes | dual-test prices as local prices for the trivial absolute value at w_p |
| 3.4, 5.2, 5.4 | LargeDeviations §6.1 | yes, main | yes | types on finite alphabets |
| 8.2 | ArithmeticInterpolationDeterminants §§1.1, 1.3 | yes, main | yes | Hermite jet map; confluent Vandermonde determinant over every commutative ring |
| 9.2 | SpectralPointsOfPlacedTensors §8.1 | yes, ccb2323 | yes | W (here V₁) of a finite point set |

## Adversarial pass (recomputed in this port)

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.2(a), the functional equation | x = 1/2 | D(1/2) = 0.9999860506 by the series; 1 − 4Θ(2) = 0.9999860506 | holds | none |
| 1.2(a), the small-x bound | x = 1/2 | 1 − D(1/2) = 1.3949·10^(−5) ≤ e^(−2) = 0.135335 | holds | none |
| 1.2 Checks | x = 1/2, 1, 2 | D = 0.999986, 0.913565, 0.499993, decreasing | as stated | none |
| 1.2 route, antitone on [2, ∞) | n = 1, x = 2 | A/2 = 2π = 6.283 ≥ 2x + n + 1 = 6; 4x = 8 ≤ e³ = 20.09; the minimum of e^(A/2) − A is 0.61 > 0 | the three bounds hold | none |
| 1.3(b), tails add | t = x = 1 | ρ_1((1, ∞)) = 2Θ(1/√(2π)) = 1.5066283; D(1/√(2π)) = 0.99999999; sum 2.5066283 = √(2π) | holds | none |
| 1.3(b), degenerate | dim E = 0 | E ∖ {0} empty: Λ = ν_t = 0, δ = 0, mass 0 ≤ 1/t | the bound (not equality) is right | none |
| 1.4(g) | n = 1, 2, 3 | constant Γ((n+1)/2)·π^(−(n−1)/2) = 1, 0.5, 0.3183099; (2π)^(−n)·(1/2)Γ((n+1)/2)·(4π)^((n+1)/2) = 1, 0.5, 0.3183099 | holds; 1/x², 1/(2‖x‖³), 1/(π‖x‖⁴) | none |
| 1.4(d) on ℝ³ | s = 1 | √(2π)·E‖g‖ = √(2π)·1.5957691 = 4.0; ∫_(‖x‖>1) dx/(π‖x‖⁴) = 4 | agree | none |
| 1.5(e) | t = 2, a = ‖x‖ = 1 | (2/t)·Σ q^n/2 = 0.7707470; q/(t(1 − q)) = 0.7707470 | agree | none |
| 1.5(e) against 1.3(b) | y = 0.01, 1, 10 | 1/y − 1/(e^y − 1) = 0.49917, 0.41802, 0.09995, all in [0, 1] | consistent | none |
| 1.5(f) | t = a = ‖x‖ = 1; x = 0 | −ln(1 − e^(−1)) = 0.4586751; at x = 0 both sides are 0 (in Lean a/(t·0) = 0, log 0 = 0) | holds | none |
| StandardDistributions §3.11, Check | b = a = 1 | ∫_0^∞ (1 − Φ(1/√(2v)))e^(−v) dv = 0.1839397; e^(−1)/2 = 0.1839397 | agree | none |
| 2.1, the constant of β | a = 0.5, 1, 2 | m″(a) = 15.995915, 1.992295, 0.237680; 2π·a·β(a) the same | holds; 4π would double it | none |
| 2.1 Check below the limit density | t = 2, ‖x‖ = 1 | 2^(−4)·β(1/2) = 0.3182286 < 1/π = 0.3183099 | holds | none |
| 3.3 ℓ¹ crude price | flag off, charge 1, usual \|·\| on ℚ | w_P(s) = ln 2/ln 2 = 1, also at singletons; (5′) with c_s = ln 2 | the flag-on hypothesis of w_P({a}) = 0 is needed | none |
| 3.3 the charge is forced | 0 < v(c) < 1 | the kernel c·identity meets both bounds; k·ln v(c) ≤ 0 gives k ≥ 0 | holds | none |
| 3.4(iii), empty family | I = ∅ | P(0) = −∞ (law (1)); softMax of the empty family is ⊥ for w > 0 and w ≤ 0 | equality | none |
| 3.5(v), powers | 3-adic, k = 2; usual, k = 2 | \|1 + 1\|² = 4 > 1 + 1 = 2 for the usual one | nonarchimedean needed | none |
| 4.2 Check, not closed | d_n with diagonals 2 − 1/n | strict triangles 1 + 1 > 2 − 1/n; limit ℓ¹ square with two midpoints at distance 2 | Check right | none |
| 4.5(f) Checks | Euclidean, tripod, ℓ∞ | 1 = 1; 1 ≤ 3; 4 ≤ 0 fails | as stated | none |
| 4.6(c), degenerate | a = b | W({a, m}) = W({m, a}) = 0, inequality d(m, z)² ≤ d(a, z)², by the triangle inequality | holds | none |
| 5.3/5.4 Check | D = 1, w = (0, 3) | ln(1 + e³) = 3.0485874 | as stated | none |
| 6.2/6.4/6.8 Checks | hc(2, 1); two taps | 1.8655043; 2·1.8655043 = 3.7310085 | as stated | none |
| 7.4 identification, integrability in a | T = ‖x‖ = 1 | ∫_0^∞ hc(1, a) da = π²/6 = 1.6449341 | finite | none |
| 7.5 Checks | r = (0, 0), t = 1/2 | hc(2, 2) = 0.9173503 = (1/2)·0.4586751 + (1/2)·1.3760254; strict case 0 ≤ 0.4586751; score condition broken: 1.8655043 > 0.9173503 | as stated | none |
| 8.2 one tap | D = c₀ = t = 1 | f(2) − f(1) − ln 2 = −0.2190702 = ln((1 + e^(−1/2))/2); \|·\| ≤ c₀/(4t) = 0.25 ≤ c/t = 0.5 | holds | none |
| 8.2 degenerate | F = ∅, F = {r} | thermal value 0, sites {σ(site r)}, W of a singleton 0; c = 0, and c = (score r − b)/2 | holds | none |
| 9.1 uniform constant | F_2, b = −2 | Σ(score p − b) = 0, Σ(score r − score p) = 2\|s\|, c = \|s\| | uniform in i | none |
| 9.1 the value | ρ ≥ 0 since o ∈ s | Λ({ρ > a}) = (√(2π)/a)·∫ρ dγ = w(s)/a; ∫_0^1 w(s)/(1 + y) dy = 0.693147·w(s) | holds | none |
| 9.2(b) on a line | s = {0, 1, 2} | √(2π)·2·∫g⁺ dγ = √(2π)·2/√(2π) = 2 | holds | none |
| 9.2(b) hypothesis | σ not injective | W({σ(x)}) = 0 ≠ ‖x − y‖ for x ≠ y, so σ is injective | the hypothesis is consistent | none |
| 9.2(c) | notation | W(σ(s)) = W(s) mixed the width function and the first intrinsic volume | statement right, notation ambiguous | V₁ for the intrinsic volume |
| Summary, one-row headline | T ≤ 0 | ν_T = 0 for T ≤ 0, and 7.4(d) assumes T > 0 | hypothesis missing in the Summary only | T > 0 added |

## Ownership against open pull requests

Checked: the sibling checkouts of ArithmeticTensorProductFormula, ArithmeticTensorPricesPartII, ArithmeticTensorProductFormulaPartIII, PlanarPricesInPositiveCharacteristic, PressureLawsAndTaggedPackets and SpectralPointsOfPlacedTensors, and `roadmaps grep` over every open roadmap pull request for the objects listed above.
- This roadmap owns crude prices, the geometry of the pair distance at nonarchimedean absolute values, sector prices, devices, thermal values, the one-row formula, doubling and the width on a flat. No other roadmap does.
- It cites the measure Λ (PressureLawsAndTaggedPackets §1.2), the Bose measure and the hinge determination (ArithmeticTensorProductFormula), and the CN inequality for classes (ArithmeticTensorProductFormulaPartIII §6.1(a)).
- No declaration of `Suggested.lean` shares a fully qualified name with another roadmap's: the namespace is `TauCetiRoadmap.ArithmeticTensorProductFormulaPartII`.

## Unresolved

- **Licence (for the human reviewers, from REV-PKG~5).** The mixture definitions of `Suggested.lean` (`gaussianScaleMixture`, `radialMixing`, `inverseMixing`) adapt the construction in OAI26lib RankCircuits/Momentum/Defs.lean, which is Apache-2.0. Attribution and compatibility are for a human to decide.
- **Planned consumers.** The consumers under Downstream consumers (ArithmeticTensorProductFormulaPartIV–X, PressureLawsAndTaggedPacketsPartII and PartIV) are planned roadmaps that do not exist yet; the README says so.
- **Resolver leads.** The two "found nowhere" leads, StandardDistributions §§3.11 and 11.6, resolve once this branch merges (see Checks).

## Suspicious text

None found in the package, the reports, the filed text or the sources read.

## Filed text

| Filed section (board issue 40700) | Where in the roadmap | Result |
| --- | --- | --- |
| §1 The measures ν_t and Λ | Layer 1, 1.1–1.5, (a)–(f) | reworded, split into five sections; statements and status T1 as filed. The filed addition to StandardDistributions Layer 11 is `cited: StandardDistributions §11.6`, and the addition to its §3.1 is `cited: StandardDistributions §3.11`. Both stand in the supplier on this branch, in that roadmap's generality and in the filed words of mathematics. §3.11 states (a) at b ≠ 0, (b) at x ≠ 0 and (c) at b = 0 or x = 0, as filed. The filed Needs "ThetaSeries Layer 1 (Poisson summation)" is carried by Mathlib `Real.tsum_exp_neg_mul_int_sq`, with ThetaSeries named in a remark of 1.2. The Λ half of (e) is routed through PressureLawsAndTaggedPackets §1.2; the filed squeeze route is kept as a Check. |
| §2 The Bose measure of Part I in this family | Layer 2, 2.1(a)–(e) | same statements, status T1. The filed addition to "IDL §3.2" (hinge determination) is `cited: ArithmeticTensorProductFormula §11.5(7)`, where the board placed that text. It is the same statement (separable real Hilbert space, s-finite, no mass at 0, common hinge integrals integrable in a). The filed count "four statements" was corrected by the package to three, a plain slip. |
| §3 Prices; crude prices; folding and direct sums | Layer 3, 3.1–3.5, (a)–(c), (i)–(vi) | reworded; statements and statuses as filed. "PP §4(a)(iii)" follows the text to PlanarPricesInPositiveCharacteristic §1.4. The filed remark "stated here and nowhere else" is `corrected: RT-ArithmeticTensorProductFormulaPartII~2b/C02`: filed, "they are stated here and nowhere else"; now, ArithmeticTensorProductFormulaPartIII §§3.2(i), 3.3(ii) are named, with where the two agree. |
| §4 The geometry of a price | Layer 4, 4.1(a), 4.2(b), 4.3(e), 4.4(d), 4.6(c) | reworded, ordered by dependency; status T2. The filed addition to ArithmeticTensorPricesPartII §6.2 is `cited: ArithmeticTensorProductFormulaPartIII §6.1(a)` (4.5(f)). The statement is the same; Part III adds a sentence on dual-test prices. |
| §5 Sector prices | Layer 5, 5.1–5.4, (a)–(h) | reworded; status T2 |
| §6 Devices | Layer 6, 6.1–6.8, (a)–(j), thermal values in 6.7 | reworded. Clause (f) is split between 6.4 and 6.8 by its dependence on 6.5(g). 6.3(c) is `corrected: F02`: filed, "for a multiplicative map f of A into a commutative K-algebra"; now, "for a multiplicative map f with f(1) = 1 of A into a commutative K-algebra". |
| §7 The one-row formula | Layer 7, 7.1–7.5, (a)–(e) | reworded; status T2. The filed finite-dimensional forms stand as "In particular" beside the library's general forms (7.2(a) on pseudometric spaces, 7.3(b) on real normed spaces). The convexity of U is its own clause, 7.5(e). |
| §8 Doubling | Layer 8, 8.1–8.2 | same; status T2. The filed "absolute value v" reads "nonarchimedean absolute value v", since prices exist only there (filed §3(b)). The Hermite-interpolation text of the filed Needs is moved into the route. |
| §9 The width of a price on a Euclidean flat | Layer 9, 9.1–9.2, (a), (b) | same statements; status T1 from Layers 1, 7 and 8. "PP §4(b)(ii)" follows the text to PlanarPricesInPositiveCharacteristic §5.2. In this port the first intrinsic volume is written V₁, an editorial change that separates it from the width function W. |

The end goal, from "Why it matters for the library", opens the Summary in the README's own words: the three results and the three roadmaps that state them. The draft pull request body opens with it too.

## Beyond the filed text

Carried from the package:
- 1.4(g), the density of Λ in every dimension n ≥ 1;
- 9.2(c), every real inner product space;
- 7.5(e) as a clause of its own;
- the second sentence of 4.2(b), limits of pair distances;
- the Checks (the constant of β in 2.1, Busemann convexity not closed in 4.2, and the others);
- the comparison of 3.4 with ArithmeticTensorProductFormulaPartIII §§3.2(i), 3.3(ii);
- the ten Lean acceptance signatures;
- the supplier contracts.

Added in this port:
- the per-section "In Suggested.lean" sentences;
- the notation V₁;
- the shortened Summary with its five neighbours.

None of these adds a statement.

## Doubts about the filed text

None. The remark of §3 corrected in an earlier round was true when filed. Its correction stands.


Pull request: #7877 (roadmap/arithmetic-tensor-product-formula-part-ii at b5ce270)
