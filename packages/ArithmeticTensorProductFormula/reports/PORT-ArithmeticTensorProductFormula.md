# PORT-ArithmeticTensorProductFormula

## Result

- Branch: `roadmap/arithmetic-tensor-product-formula`.
- Head commit: `901d7f4` ("ArithmeticTensorProductFormula: roadmap (README, Suggested.lean, metadata)"). Its parent is `660b52f`, the worker's commit of the supplier additions (ArithmeticTensorPrices §§8.6, 8.7; MeanWidthAndCauchyFormulas §3.4 with its Lean declaration).
- Files: `TauCetiRoadmap/ArithmeticTensorProductFormula/README.md`, `TauCetiRoadmap/ArithmeticTensorProductFormula/Suggested.lean`, `TauCetiRoadmap/ArithmeticTensorProductFormula/metadata.toml`. Nothing outside the folder changed in this commit.
- Build (`lake build TauCetiRoadmap.ArithmeticTensorProductFormula.Suggested`), exact last line: `Build completed successfully (7192 jobs).` Warnings: 10, all `declaration uses 'sorry'`, at lines 92, 102, 393, 406, 534, 543, 556, 568, 587 and 626, the ten theorems. No other warning, no error.
- Gate summary line (after the commit):

```text
gate ArithmeticTensorProductFormula: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK
  note: section check: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
```

- Dependency check, output:

```text
depcheck: 71 roadmaps, 261 edges, 0 problem(s)
```

- Section check, output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against c3f1592440b9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Draft pull request body

This roadmap is the first part of a family that serves three end goals, reached in the source collection's formal assemblies from named inputs, among them the modular prices that later parts of the family state: every zero of the completed L-function of an elliptic curve over ℚ lies on the line Re s = 1 (ZerosOfEllipticLFunctions), the rank of such a curve equals the order of vanishing of its L-function at s = 1 (RankAndOrderOfVanishing), and Tate–Shafarevich groups of abelian varieties over number fields are finite (TateShafarevichFiniteness). It builds the part of that programme that involves neither flats nor arithmetic: the Gaussian width of finite point sets, identified with the first intrinsic volume of their hull through a Gaussian formula that holds in every real inner product space; prices of placed tensors at a tariff (an absolute value, an archimedean flag and a scale λ > 0) on any set of sites at any width function, with exact dictionaries to the local prices of ArithmeticTensorPrices at a nonarchimedean tariff and to archimedean local prices otherwise; scored prices of views and their rules; generators, the volume per row of a matrix seen from a far hub, comparisons and fees; the Bose measure on ℝ³, its hinge integrals ‖u‖·ln Z_q(a/‖u‖), its homogeneous integrals and its determination by hinge integrals; features, taps, masks and reads; an explicit weighted bound on the Bose density near its Gaussian limit; and the two-wire estimate, which puts the volume per row of a switch within C·r·(‖a‖ + ‖b‖)·ln(2 + ln|R|) of the Gaussian call price ∫ (r·‖a − b‖·√(ln|R|)·z − s)⁺ dγ(z) at every nonarchimedean tariff. `Suggested.lean` states ten headline theorems against the pinned Mathlib and Tau Ceti.

## Dependencies that are still pull requests

- SpectralPointsOfPlacedTensors (placed tensors §§1.1, 1.3; the first intrinsic volume §8.1).
- ArithmeticTensorPricesPartII (joint convexity and translation invariance, §§1.1, 1.2).

Both are earlier than this roadmap in the merge order (517 and 519; this roadmap is 520). The section check read them at the heads above. Mentioned without a supplier edge (no `*Needs:*` line): RadonTransform §6.1 (open, a comparison in the route of 9.4, whose case is derived from Mathlib), PressureLawsAndTaggedPackets §1.2 (open, in Scope and Downstream consumers), ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness (open, the end goals in the Summary), GaussianModelsFromPlanarPrices and GaussianModelsFromPlanarPricesPartII (a comparison in Scope). The dependency check counts none of them.

## What moved from the Lean to the README

Nothing. The package's `Suggested.lean` already had the acceptance-test form: the ten headline theorems (1.2(c) in two theorems, 2.4(d), 2.5(e), 9.5(f) and (h), 11.5(6) and (7), 12.1, 13.1) and the definitions they need, all with real bodies, no API lemmas, no examples, no `set_option`, imports of individual Mathlib and Tau Ceti modules. The file is byte-identical to the package's.

## Supplier replacements and duplication removals

- *Supplier sections now cited by id.* The supplier additions are on the branch's base, so the Needs lines and Dependencies paragraphs of 2.5, 7.4 and 9.2 now cite ArithmeticTensorPrices §8.6, ArithmeticTensorPrices §8.7 and MeanWidthAndCauchyFormulas §3.4, where the package wrote "ArithmeticTensorPrices Layer 8 (its section on …)" and "MeanWidthAndCauchyFormulas Layer 3 (its section on …)". I read the three sections at the base commit: §8.6 is "Archimedean local prices", §8.7 "Soft maxima at large width and countable families", §3.4 "Integrals of positively homogeneous functions against invariant measures", each stating what the citing section uses.
- *Restatements kept in the Lean.* `firstIntrinsicVolume` (SpectralPointsOfPlacedTensors §8.1), `groupAlong` (§1.1 there), `pad`, `IsNonzero`, `softMaxBits`, `IsIntegralRestriction`, `IsCoordBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice` (ArithmeticTensorPrices §§8.1–8.4), `l2OpNorm` and `IsArchLocalPrice` (§8.6) stay. The headline statements 1.2(c), 2.4(d) and 2.5(e) need them, and a roadmap file cannot import another roadmap's file. I compared the local-price definitions with `TauCetiRoadmap/ArithmeticTensorPrices/Suggested.lean` (`softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice`): same bodies, renamed. The README says each is a restatement. No declaration here has the fully qualified name of a declaration of a roadmap I can read; all live in `TauCetiRoadmap.ArithmeticTensorProductFormula`.
- *Duplication sweep, by object.* I searched main and the open roadmap pull requests with the roadmap grep tool for scored prices, tariffs, the volume per row, two wires, test profiles, root extraction, hinge integrals and determination by them, the Bose density (sinh³, "Bose"), the Gaussian width and the Gaussian formula of the first intrinsic volume (also "Tsirelson", "intrinsic volume … Gaussian"). I also read the closest roadmaps of the overlap list: ArithmeticTensorPrices on main, and ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors and PressureLawsAndTaggedPackets at their heads. No second owner. The "Bose" hits are Bose–Mesner algebras and Bose–Ray-Chaudhuri codes; "Gaussian width" is LowRankRandomizedAndTensorApproximation §3.1, which 1.1 cites; the Gaussian formula of W occurs only in this roadmap (SpectralPointsOfPlacedTensors §8.1 says its source defines W that way and does not use it). Removals: none.
- *Ownership correction.* PressureLawsAndTaggedPackets §1.2 (open, earlier in the merge order) defines the measure Λ_E, and the design of ArithmeticTensorProductFormulaPartII cites it there. The package's Scope said Part II "is planned to own the measures ν_t and Λ". It now says Part II owns ν_t and relates ν_t and the Λ of PressureLawsAndTaggedPackets §1.2 to B_0. The Downstream consumers entry says the same.

## Fixes from the upstream reading

1. *Scope, Λ.* As above: Λ is PressureLawsAndTaggedPackets §1.2's, not Part II's (Scope and Downstream consumers).
2. *Scope, the Gaussian width.* "the Gaussian width of LowRankRandomizedAndTensorApproximation §3.1, the chi law, … to StandardDistributions §§10.4 and 12.1" read as if StandardDistributions owned the Gaussian width, and the ownership list said "the Gaussian width" bare, though 1.1 says it is √(2π) times LowRankRandomizedAndTensorApproximation's. Now: this roadmap owns "the Gaussian width of finite point sets, normalised by the factor √(2π), and its laws". It leaves "the unnormalised Gaussian width of sets in coordinates" to LowRankRandomizedAndTensorApproximation §3.1, in a bullet of its own.
3. *11.3, Checks.* The Check "Every x reads 0 to every f, and so, by the scaling rule with a = 0, every x reads 0·y to every f + c" misapplied the scaling rule, which needs a read of y to start from. Since 0·y = 0, it also tested nothing beyond the rule "0 is read to every f". I replaced it with a computed witness for the sign of ω, which the layer had none of. At the 3-adic tariff with λ = 1, ω(3) = ln 3 ≈ 1.098612, so a read of y to f gives one of 3y to f + ln 3. The bullet shows this matches taps: tap(3y, (p₀, b)) = tap(y, (p₀, b − ln 3)), by routes of fee 0 both ways with c = 3^(∓n) and by 10.3(2), and then 11.6(3) applies. The opposite sign would give f − ln 3.
4. *Needs citations by id* (above).

No statement changed.

## Signatures

I put `#check @name` for all 60 declarations after the file, elaborated it once through the module build, and restored the file (byte-identical, rebuilt green afterwards). The elaborated types are those of the worker's signature listing. I compared each theorem with its README statement: hypotheses, quantifier order and generality agree:
- 1.2(c): any real inner product space, a finite-dimensional subspace with Borel structure;
- 2.4(d) and 2.5(e): any field, sites in `Type`, any `W`;
- 9.5(f): the disjunction a > 0 or (q ≥ 1 and a ≥ 0);
- 9.5(h): q ≥ 1, f measurable, homogeneous and bounded on the sphere;
- 11.5(6): μ s-finite and null at 0;
- 11.5(7): `CompleteSpace`, `SecondCountableTopology` and `BorelSpace`, the hypotheses of Mathlib's `MeasureTheory.Measure.ext_of_charFun`, which its route uses;
- 12.1: d ≥ 1 and p₁ ≥ 0;
- 13.1: the constant before all parameters, R nonempty, `C.arch = false`, `IsPrice C width P` and r > 0.

The three declarations flagged as losing a section binder (`pad`, `groupAlong`, `toBits`) lose `[Field K]`. None needs it: they move coefficients or evaluate P. Nothing changed.

I also elaborated, at the pin, the 37 Mathlib and Tau Ceti declarations the README names, among them `MeasureTheory.Measure.ext_of_charFun`, `ProbabilityTheory.stdGaussian_map`, `LinearIsometryEquiv.measurePreserving`, `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm`, `TauCeti.Probability.integral_id_chiMeasure`, `Subadditive.tendsto_lim`, `integrable_one_add_norm`, `Real.pow_div_factorial_le_exp` and `RealRMK.rieszMeasure`. All exist, with the hypotheses the README states.

## Citation check

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | main | yes | `gaussianWidth K = E sup ⟪g, u⟫` |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | #6836 head | yes | W(S) = c_d·∫ h_S dσ with c_d = d·κ_d/κ_(d−1) |
| 1.2 | StandardDistributions §§10.4, 12.1 | main | yes | chi law and mean; direction of a Gaussian, independent of its chi radius |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | #6836 head | yes | monotone, nonnegative, invariant under affine isometric embeddings, homogeneous, pair and triangle values |
| 1.4 | StandardDistributions §10.4 | main | yes | the chi mean in dimension 3 |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | #6836 head | yes | placed tensors, products, grouping bijection |
| 2.3 | ArithmeticTensorPrices §§8.1, 8.4 | main | yes | soft maxima; width functions |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5, 9.2 | main | yes | flexible, local, geometric prices; moving a leg 9.2(c) |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | #6991 head | yes | (a) translation invariance at W({a, b}) = ‖a − b‖ |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | #6836 head | yes | |
| 2.5 | ArithmeticTensorPrices §§8.1, 8.4, 8.6 | base commit | yes | §8.6 defines archimedean local prices at (|·|, λ, W) |
| 2.5 | SpectralPointsOfPlacedTensors §§1.1, 1.3 | #6836 head | yes | grouping along maps, padding |
| 4.1 | ArithmeticTensorPrices §9.1 | main | yes | simple tensors and the entry bound |
| 4.3 | ArithmeticTensorPrices §§8.4, 9.2 | main | yes | 9.2(a) sum bound, 9.2(b) labels |
| 4.3 | LargeDeviations §6.1 | main | yes | method of types on a finite alphabet |
| 4.4 | ArithmeticTensorPrices §9.2 | main | yes | 9.2(c) |
| 4.4 | ArithmeticTensorPricesPartII §§1.1, 1.2 | #6991 head | yes | joint convexity under the pair identities; translation |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | main | yes | Fekete's lemma |
| 7.4 | ArithmeticTensorPrices §§8.1, 8.7 | base commit | yes | §8.7(a), (b) in bits; read in nats |
| 7.4, 7.5 | OnlineConvexOptimization §3.2 | main | yes | entropic objective; at η = 0 the minimum is −log n |
| 9.1 | StandardDistributions §1.3 | main | yes | geometric law, mean, variance, mgf and cgf |
| 9.2 | MeanWidthAndCauchyFormulas §3.4 | base commit | yes | invariant μ with finite first moment, f measurable, homogeneous, bounded on the sphere |
| 9.2 | StandardDistributions §12.1 | main | yes | the uniform law on the sphere |
| 9.5 | StandardDistributions §§1.3, 10.4 | main | yes | |

The citations tool, run on the README, still lists ArithmeticTensorPrices §§8.6, 8.7 and MeanWidthAndCauchyFormulas §3.4 as found nowhere, because it reads main without the base commit. The three sections are in this branch (README lines 608, 630 and 315 of the suppliers).

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 width normalisation | S = {0, e}, ‖e‖ = 1; S = {x}; S = ∅ | ∫ max(0, ⟨g, e⟩) dγ = 0.398942 = 1/√(2π), so w = 1; w({x}) = 0; w(∅) = 0 | holds | none |
| 1.2(c) Gaussian formula | d = 1, 2, 3; V = 0 | √(2π)·chi means = 2, π (3.141593), 4 = d·κ_d/κ_(d−1); V = 0: S = {0}, `intrinsicVolume 1` in dimension 0 is 0 (Tau Ceti definition, j > d), integral 0 | holds | none |
| 1.2(c) far point | S = {(0,0), (1,0)}, J = 10 | (1 + 10 + √101)/2 = 10.524938; W − J → 1/2 = W(S)/2 | holds | none |
| 1.3 laws | triangle (0,0), (3,0), (0,4); {x, −x} | w = 6 ≤ 7; w = 2‖x‖ = sum bound | holds | none |
| 1.4 ball bounds | S = ∅; sphere-filling S | 0 ≤ 10R; limit c₃·R = 4R (V₁ of the ball of radius R in ℝ³ is 3·(4π/3)/π·R = 4R) | holds | none |
| 2.1 c_C forced | ℂ, one site, e₁ + e₂ | soft_c(p, p) = p + c·ln 2 against p + λ·ln √2 = p + 0.346574·λ, so c = λ/2 | holds | none |
| 2.1 cold tariff | trivial |·|, A ≠ 0 | entries of Ax in {0, 1}: ‖A‖_op = 1 | holds | none |
| 2.2 layouts | X = {00, 01, 10}; X = ∅; X = {0, 1} on ℕ | not glued; empty layout allowed, tensor 0, price −∞; alternating family not glued | holds | none |
| 2.3 entry size, cut price | diagonal Σ_(j<q) ⊗ e_j; wire on q letters | entry size 0 against W(u)·ln q > 0; cut price g·ln q = W_A·ln q | holds | none |
| 2.4(d) dictionary | |·|₃, A = 3·diag(1, 3); usual |·| on ℚ, covector (1, 1); 𝔽₂ with flag on | ‖A‖_op = 1/3; max-norm 2 > 1; P(e₁ + e₂) = ½·ln 2 at width ½, while a local price gives 0 | holds; the flag decides | none |
| 2.5(e) ℓ² size | T = (3, 4) | soft_(λ/2)(λ ln 3, λ ln 4) = (λ/2)·ln 25 = λ ln 5; at width 0: λ ln 4 | holds | none |
| 3.2 boxes, scores | {00, 01, 10}; x₁·x₂ on {0,1}² | {01, 10} not a box (00); second difference 1 ≠ 0 | holds | none |
| 3.3 entry-size scored price | X = {1, 2}, s = (0, 3), T = (1, 1) and (1, 0) | 3 and 0 | holds | none |
| 4.1(b) atom, flag on | copies at one site, width c_C = λ/2 | soft_(λ/2)(λ ln|T_x| + s_x) = λ·ln(Σ e^(2s/λ)|T_x|²)^(1/2) = charge‖T‖_(C,s) | holds | none |
| 4.3(f) copies | cut price W(u) = 1, T = (1, 1) | soft_1(0, 0) = ln 2 = 0.693147 = ln rank 2 | holds | none |
| 4.5(l) at a = 0 | T ≠ 0; T = 0 | 0 = 0·H; −∞ stays −∞ | holds | none |
| 4.6 limit | copies, s = (0, 1), T = (1, 1) | a₁ = 1, a₂ = 2, a₃ = 3.098612, a₁₀/10 = 1.180666, a₁₀₀₀/1000 = 1.309702 → ln(1 + e) = 1.313262 | holds | none |
| 5.3 identity wire | J = 100, r‖a‖ = 1, |R| = 2; |R| = 1; R = ∅ | (√10001 − 100)·ln 2 = 0.003466 → 0; 0; v = 0 by convention | holds | none |
| 5.4 unit | r = 1, s₀ = {(1, 0)} | 1 + 3c_C | holds | none |
| 6.2(1) premise | g = wire_a (a ≠ 0), h = wire_0, s₀ = ∅ | confinement fails, so g ← h (c) fails for all c | the premise is needed | none |
| 7.1(b) determinant | 3-adic, λ = 1, A = diag(1, 3) | ln|3|₃ = −1.098612 | holds | none |
| 7.3(j) collapse | wire_0, flag off and on | 0 ≤ 0; λ ln √|R| − (λ/2) ln|R| = 0 | holds, equality | none |
| 7.4(m) large width | q = (½, ½), c = (0, 2), w = 100, 1000 | 1.005000, 1.000500 → 1 | holds | none |
| 7.4(m) countable | c_i = −i, w = 1; I = ∅ | ln(1/(1 − e^(−1))) = 0.458675; {0..9}: 0.458630; −∞ | holds | none |
| 7.5(k) tagged sum | two one-row wires, s₀ = {a} | (|r|‖a‖/2)·2 ln 2 = |r|‖a‖ ln 2 both ways | holds | none |
| 8.1 J > 0 | g = wire_0 + 1, one row, J = 1 and 0 | 1 ≤ 1; at J = 0, x/0 = 0 gives 1 ≤ 0 | J > 0 needed | none |
| 8.2 one class | |I| = 1 | fee = hub° − (J + c_C) ln|R|, M = v_P | reduces to 7.1(a) | none |
| 9.1 β | r = 1; r = 0.01, q = 2 | 0.317084 = series 0.317084; β₂(0.01) = 0.0198937 against (q⁴ − 1)/(240π) = 0.0198944 | holds | none |
| 9.3(a) β_q ≥ 0, β ≤ β* | r ∈ [0.001, 400], q = 2, 3 (60-digit arithmetic) | r⁴β(r) nonincreasing; min β_q > 0; β(1) = 0.317084 ≤ 1/π = 0.318310 | holds (a double-precision run shows a spurious −0.018 from cancellation near 0) | none |
| 9.3(b), (c) | densities | image of s⁴β_q(s‖x‖) under x ↦ sx has density s·β_q; β − q⁴β(q·) + q⁴β(q·) = β | holds | none |
| 9.4 lens, spectrum | q = s = 0, τ; q = 0, s = 1, τ = 1; f(x) = x at s = 0 | 1/τ² both ways; v₀(1) = 0.920674 = 1/(4 sinh²(½)); asinh M − M/√(1 + M²) = 0.174267 (M = 1), 4.298392 (M = 100) | holds; boundedness needed | none |
| 9.5(f) hinge | q = 0 (projection Σ n e^(−n|t|)); q ≥ 1 by scaling; a = 1 | Σ e^(−na)/n = ln Z₀(a); capped: −ln(1 − e^(−a)) + ln(1 − e^(−qa)) = ln Σ_(n<q) e^(−na); a = 1: 0.458675 | holds | none |
| 9.5(h) homogeneous | f = ⟨e, x⟩⁺; f = x₁²/‖x‖, q = 2; q = 1 | ln q = √(2π)·(1/√(2π))·ln q; 0.924196 both ways; B₁ = 0, both sides 0 | holds | none |
| 9.5(g) | a = −ln 2, ln 2 | tsum 0 against −1; 2 = 2 | a > 0 needed | none |
| 10.4 tag | F = G = pure(1), u = {0, e} | e^(ln 2) = 2 = 1 + 1; tagged at ∅: 1 ≠ 2 | holds | none |
| 11.3 sign of ω | 3-adic, λ = 1 | ω(3) = ln 3 = 1.098612; tap(3y, (p₀, b)) = tap(y, (p₀, b − ln 3)) by routes with c = 3^(∓n) and fee 0 | holds | Check added |
| 11.5(6), (7) | B₀; the line with ν = e^(−k)k^(−1)dk; ν = k^(−5/2)dk on (1, ∞) | ∫₀^∞ ln Z₀ = π²/6 = 1.644934; f(1, 1) = e^(−1) − E₁(1) = 0.148496; ∫ f(1, a) da = ∞ | holds; route steps 1–5 checked (second differences give the characteristic function of (1 − cos⟨z, ·⟩)μ; the sets {1 − cos⟨z, ·⟩ > 0} cover H ∖ {0}) | none |
| 12.1 bound | d = 1, 10³, 10³⁰, grid p₁, ‖p₂‖ ∈ {0, 0.1, …, 20}; p = (−δ, 0) | bound 189666.05; d = 1, p = 0: 0.651011; grid maxima 8.62, 28.10, 39.10; negative control 3.98·10¹⁰ at d = 10³, 68.3 at d = 1; steps 2–6 of the route rechecked algebraically | holds | none |
| 13.1 two wires | a = b = 0; |R| = 1; constants | (−s)⁺ both sides; 7.1(a) and 4.1(b) give max(0, −s); ρ = 16e²·7! = 595853.48, C = 2383470.95 | holds | none |

## Unresolved

- *Summary length.* The opening overview runs to about 630 words with its four headline bullets, above the brief's "about 500" for a long roadmap. I left it as accepted; a later revision can shorten the third bullet.
- *The maintainers' scope question* raised by the accepted review stays open. It concerns the Borel homogeneous integral, 9.2 with MeanWidthAndCauchyFormulas §3.4, and the separable-Hilbert hinge determination 11.5(7): both are more general than the opened source.
- *GaussianModelsFromPlanarPrices* is named in a comparison paragraph of Scope. It is a board package at the design stage, not on main and not an open pull request, and it comes later in the merge order (531). It is no supplier, and the dependency check counts no edge.
- *Ownership against open pull requests* was checked for the 72 listed checkouts and, with the grep tool, for all 425 open roadmap pull requests. I found nothing.
- *Suspicious text.* None of the material I read asks for any action outside the job.

## Filed text

| filed section | where in the roadmap | disposition |
|---|---|---|
| Scope, notation and conventions | Summary, Conventions, Scope and ownership | reworded. "first of nine parts" reads "first of ten parts", by the ten filed targets of the family (triage). T1/T2 statuses carried; the library's instances are named as the closed terms of their classes in the Conventions and at each Locators line |
| §1 Gaussian width | §§1.1–1.4 | reworded and split. (a) in 1.3, (b) in 1.4 with the constant-10 bounds as filed and the constant-4 bounds of the filed route beside them. The filed addition to SpectralPointsOfPlacedTensors §8.1 is moved: 1.2, stated here because that roadmap is still a pull request, with a sentence saying it belongs after §8.3 there |
| §2 Tariffs and Euclidean prices | §§2.1–2.5 | (a), (c) reworded; Euclidean prices are the case S = E, W = w of prices on any (S, W). (b) corrected: REV-DESIGN-ArithmeticTensorProductFormula/F01 (filed: "every choice of data is realised (X = ∅ allowed)"; now gluing for nonempty X, the empty layout allowed). (d) and (e) reworded. The filed addition to ArithmeticTensorPrices §8.4 is cited: ArithmeticTensorPrices §8.6 |
| §3 Views, scores, scored prices | §§3.1–3.3 | reworded |
| §4 Rules of scored prices | §§4.1–4.5 | reworded, stated at every (S, W) with the filed Euclidean case named. (h), translation: corrected: RT-ArithmeticTensorProductFormula~1b/C03 (filed "P((· + e)_*V, s; T) = P(V, s; T)"; now P((f + e)_*V, s; T) = P(f_*V, s; T), which reads as filed for V on E′ and f the identity). 4.6 is added |
| §5 Generators, volume per row, laws | §§5.1–5.4 | reworded |
| §6 Comparison | §§6.1–6.2 | (1) corrected: F01 of REV-PKG-ArithmeticTensorProductFormula (filed "g + a ← h + b (c + a − b); g ⊗ g′ ← h ⊗ h′ (c + d) if g′ ← h′ (d)"; now with the premise g ← h (c)). Others reworded |
| §7 Volume rules | §§7.1–7.5 | reworded; (a) "for g full" as filed. The filed addition to ArithmeticTensorPrices §8.1 is cited: ArithmeticTensorPrices §8.7, whose countable clause is corrected: REV-DESIGN-ArithmeticTensorProductFormula/F02 (filed "a countable family"; now nonempty, with −∞ for I = ∅) |
| §8 Fees | §§8.1–8.2 | reworded. (2), concatenation: corrected: REV-DESIGN-ArithmeticTensorProductFormula/F03 (filed "for nonempty I, …"; now "for J > 0, nonempty I, …") |
| §9 Bose measure | §§9.1–9.5 | reworded. (a): corrected: REV-DESIGN-ArithmeticTensorProductFormula/F04 (filed "σ_0(s, ·) is antitone"; now antitone on (0, ∞)). (h) is stated for Borel f, the filed PL case named in it. The filed addition to MeanWidthAndCauchyFormulas §3.1 is cited: MeanWidthAndCauchyFormulas §3.4, appended at the end of its Layer 3. RadonTransform §6.1 is cited in the route of 9.4. "Other copies": moved, the relation of the library's other copies to B_0 being ArithmeticTensorProductFormulaPartII's (9.1, Scope) |
| §10 Features and their prices | §§10.1–10.4 | reworded. The derived GHZ clause: corrected: REV-DESIGN-ArithmeticTensorProductFormula/F02 (countable I nonempty, −∞ for I = ∅). The multiplexed sum: corrected: REV-DESIGN-ArithmeticTensorProductFormula~2/F01 (filed "e^(P̂(F ⊕ G)/w(u)) = …"; now with the sum tagged at u) |
| §11 Test profiles, taps, masks, reads | §§11.1–11.7 | reworded; the route's top pair made precise (REV-DESIGN-ArithmeticTensorProductFormula/F06, route only). The determination of a measure by its hinge integrals, named in the filed route, is the target 11.5 |
| §12 The limit of the Bose density | §12.1 | same |
| §13 The two-wire estimate | §13.1 | same; the manuscript's sharper statement is a comparison, as filed |
| Why it matters (end goal) | Summary, first two sentences | reworded; the three end goals and their roadmaps as filed |

## Beyond the filed text

- Prices, scored prices and the laws of Layers 2 and 4 and of 10.3(1)–(3) are stated on any set of sites at any width function. The filed Euclidean statements are the case S = E, W = w.
- 4.6: the scored price as a limit of a superadditive sequence. The filed text says the manuscript states this and the Lean does not.
- 9.5(h) and 9.2 for Borel functions, bounded on the sphere, beyond PL.
- 11.5(6) and (7): the determination of B₀, and of every s-finite measure null at 0 on a separable real Hilbert space, by hinge integrals.
- The Lean acceptance test, the Checks, the worked examples and the downstream consumers. Among the Checks is the new witness for the sign of ω in 11.3.

## Doubts about the filed text

- I did not reopen the collection's Lean development (repository openai/math, folder lean/OAI, commit 25d68c0) in this port; the package's lanes read it as text. The filed statuses stay as filed: T1, T2 and "proved in the collection's Lean development" at the instances named.
- "first of nine parts": the roadmap says ten, by the ten filed targets of the family. This is a count of parts, not a statement.
- §9(e) takes (q, s, τ) in scope for q > 1. At q = 1 the statements hold trivially (B₁ = 0, v₁ = 0), so the scope is narrower than the truth. It stays as filed.


Pull request: #7719 (roadmap/arithmetic-tensor-product-formula at 901d7f4)
