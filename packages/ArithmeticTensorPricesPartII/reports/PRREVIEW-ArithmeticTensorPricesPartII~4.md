# Review of ArithmeticTensorPricesPartII (pull request #6991 at 571f6d5)

**Verdict:** accepted

**Summary.** Accepted: no finding. The mathematics raised none: the 15 sampled sections were read against their locators, the 16 Lean statements were compared with the README, with the suppliers' definitions and with the source library's statements, and every Check was recomputed. Since the previous review the folder changed only by section signs on citations of other roadmaps; all 48 supplier citations were resolved again, against ArithmeticTensorPrices on main and SpectralPointsOfPlacedTensors at its present head. Both small corrections of the previous review (two sentences of the description) are repaired. There are three format notes and no small correction; nothing blocks. One licence observation is left to the human reviewers.

## N01 — The dates of two preprints in References differ from their title pages

References gives ATG and ACT as "preprint, 11 December 2026" (lines 1048–1049); the title page of each reads December 9, 2026 (ATG line 7, ACT line 7), and 11 December is the date in the repository's folder names. Either identifies the text; say which is meant, for example "dated 9 December 2026, release of 11 December 2026".

## N02 — Six citations of other roadmaps' sections are still bare numbers, next to this roadmap's own

Every other citation of a supplier's section now carries a section sign, but the two lists of inherited notation in Conventions (line 18), the four lines of "Existing roadmaps that could cite this one" (lines 956–959) and "its 11.2–11.3, 12.2" (line 998) do not. In lines 956–959 a supplier's number and this roadmap's stand side by side with nothing to tell them apart ("CATZeroSpaces after 6.2: 6.2"; "ArithmeticTensorPrices next to 9.3(d) and Layers 11–12: 9.2"). Writing "CATZeroSpaces after §6.2: 6.2 of this roadmap", and likewise for the others, would settle it.

## N03 — The theorem of FritzVS2 cited for 5.2 is the restatement of a theorem of Part I

In 5.2 (line 433) and in References (line 1051) the lead is "FritzVS2 Theorem 2.4 (p. 10)". In the text that theorem is headed "2.4. Theorem (I.7.15)" (FritzVS2 line 385): it restates Theorem 7.15 of Part I, where it is proved, and it runs on to p. 11. Adding "(= Part I, Theorem 7.15)" would give a reader the place of the proof.

## Previous findings

- (no R-numbered finding in the previous report)
- C01 of the previous report (curvature consumers) — repaired: the description now reads "Work on price-space curvature can cite the wire laws and metric theorem", which is what Downstream consumers gives (6.1, 6.2, line 954).
- C02 of the previous report (statement of the metric theorem) — repaired: the description now reads "every class of such pseudometrics that is closed and stable under pull-back, positive multiples and insertion of a point on a segment, and has a non-tree member, contains every finite subset of the Euclidean plane", which is 6.2(a) (lines 569–578).
- N01 of the previous report (dates of ATG and ACT) — not repaired; it is N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2(a) translation invariance (Lean `IsLocalPrice.map_addRight`) | y_i = c/t, z = (1 − t)x + c | ‖x − z‖ = t‖x − c/t‖, ‖z − c/t‖ = (1 − t)‖x − c/t‖; library `translation` for plane prices, `real_between` for any W | holds | none |
| 2.1 obstruction ⇒ height inequality | scalar 3 at s = {3}; s = ∅; rates (α/m, γ/m) | β ≥ −1.585 against arch 1.585; arch ≥ 0 by the product formula; failure at T at (α/m, γ/m) gives failure at T^⊗m at (α, γ) | holds; library `archOnly_height` at one nat | none |
| 2.2 height inequality and upper price ⇒ product formula | scalar 30; where the upper-price hypothesis enters | −4.907 + 4.907 = 0; in `relay_le` the hypothesis is applied to the integer kernel only (`R.int`) | integer-tensor hypothesis supported by the library's proof | none |
| 2.3(a) subfields | ℚ ⊂ ℚ(i) at 2, 3, 5 | weights 1, 1, 1/2 + 1/2; library `from_subfield` | holds | none |
| 2.4(a), (b) limits | A = ℚ; universe of A | `ColdPrice.exists_pf` for A algebraic of characteristic 0; σ_F fixes ℚ, so H_A = H on tensors over ℚ | holds | none |
| 3.1 placewise choice | ζ = 1, h = 16; one point | e² = 7.389, so #X ≤ 7; constants 16, 1/8, 10, 1/2, 300 equal those of the library's `Menu` | holds | none |
| 3.3 Checks | p = 101, w = D = 2 | −18.46 + 18.42 < 0; +13.806 at t = 1; 3·ln 4 = 4.159; 2·ln 2 + 1 = 2.386 | holds | none |
| 4.1 minimax lemma | Ω = {1, 2}; Ω = ∅ | M(1) = 1 from M ≤ sup; sup over ∅ is −∞ | holds | none |
| 4.3 mean formula | one point; fields of `Core` | Σ n_v·t·(−ln max) ≤ (t/[K:ℚ])Σ c(σ); `cold_good`, `good`, `dom`, `hom`, `regular`, `pf` match the six clauses | holds | none |
| 5.1 ⪯₂ transitive, compatible | exponents of step 2 | 2^(εn/2)·d_Y^n·2^(∣J∣Cn − c′n) ≤ 2^(−(c+1)n) for ε ≤ 2; ATG Lemma 5.2 on p. 12 | holds | none |
| 5.2 duality (Lean) | φ = 0; X = Y = ⟨1⟩; I₂ against ⟨1⟩ | φ = 0 is a modular functional; both sides true; flattening rank gives 1 > 0 | holds; "if" not vacuous | N03 |
| 5.3(a), (b) | counts of terms | 2^(εm)(k + 1)^m ≤ 2^(km/2D); cm ≥ 2Akm ≥ Aw; height ⌈4C/k⌉ from four denominators 2^(Cm) | holds | none |
| 5.4 Checks | S = {a, b, c}; mixed words | constants 3, 3, 4; Q = 32^(n/2) = 2^(2.5n), N ≥ 2^(1.5n) | holds | none |
| 6.1 wire laws (Lean) | ℓ¹ and Euclidean unit square; 39-value sweep; 4·10⁵ random planar octuples; all 256 cut placements; star trees | ℓ¹: 6 > 5.236; Euclid: 4.243 ≤ 5.236; sweep slack 0.2929; random slack ≥ 0.083; cut slack ≥ 0; tree slack ≥ 0.13 | holds; library `WireLaws` has the same two inequalities | none |
| 6.1, why ℓ¹ is excluded | sum of two cut-rank prices | max(a₁, b₁) + max(a₂, b₂) is not bounded by max(a₁ + a₂, b₁ + b₂) + c: the sum has no sum constant, so it is no price | consistent | none |
| 6.2(a) metric theorem (Lean) | one-point J; library `Family`, `MetricResults.plane` | constant pull-back gives the zero distance; the six hypotheses and the conclusion equal the library's; `¬ IsTreeLike` is `NonTree` | holds | none |
| 7.1 step 3 and Checks | R = 1…6; x, x + ℓe in the disc | 3R² = 3…108; 2R² + 2R − 1 = 3…83; runs sum R·P; ‖x + Me‖ + ‖Me − x − ℓe‖ ≤ 2M − ℓ + r²/M | holds | none |
| 7.2 robust bound | w = 0; u = v = 1, q = 2 | n = 2: rank ≥ 1.910 against ≤ 1; n = 1: 0.639 against 1; library `RobustPrice.obstruction` has the same five clauses | holds | none |
| 8.1 crossing rule fails (Lean) | A = 0; D = 1; nearness | A = 0: every number is 0-close, rule trivial; D = 1 holds with 2^w terms; ∣1 − 2z∣ ≥ 1 > 1/2 | holds | none |
| 8.2(a)–(c) | contrapositive of 5.3(a); step 4 | even subsets of m blocks: 2^(m−1) words; unit square 2.828 > 2 | holds; library `Square.nonTree`, `assemblyStepBlock` | none |
| 8.3(b) | θ = 1.5·10⁻⁶ | 3·10⁻⁶ + 400·0.0012247 = 0.4899 ≤ 0.5 | holds | none |
| 8.4(d) dual-test price | rectangle 3 × 4 | sums 10, 8, 6; 8.875n ≤ 9n; 22·18 = 396 < 400; format bound 7·4n = (10 + 18)n; 22, 400, 18, 413, 1/8 as in Square.lean | holds | none |
| 9.1 height property (Lean) | T = 1 at one point; I₂ at distance 1; K without i | a ≥ 0 and b ≥ 0 forced, so a + b < 0 is impossible; Σ_ρ = [L:K]·Σ_σ; library `Height`, `DyadicNormBound` match | holds | none |
| 9.2(a) existence (Lean) | scalar 1; I₂ at distance 1; W-tensor | E = 1 has norm 1 > 2^(−αk); Z near I has full rank; ‖U_ε‖ ≤ 2.415; ‖U_ε − V‖ ≤ ε(√3 + 1) | holds | none |
| 9.3(a)–(c) (Lean) | unit square; S = ∅, a point, a pair | √2 > 1; V₁ = 1.707 on three corners; sharedBitPrice and V₁ both 0 on ∅ and points, both ‖a − b‖ on a pair | holds | none |
| `firstIntrinsicVolume` | ∅, {0}, {a}, segment, triangle | 0 (empty), 0 (rank 0 < 1), 0 (volume of a point), 2L/ω₁ = L, half perimeter | intended object; `width_singleton` satisfiable | none |
| `localWeight`, `normAbs` | ℚ at p; ℚ(i) above 5 | `normAbs` = adic value to the power 1/[K:ℚ]; −log_p p⁻¹ = 1; −log₅ 5^(−1/2) = 1/2 | matches n_v | none |
| `upperPrice` (sInf) | nonzero tensor at one site and at several | one site: restriction of the unit, value 0; several: format bound, so the set is nonempty | no junk value in 2.2 or 9.2(a) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices §§8.1–8.4, 9.1, 9.2 | yes | yes | soft maxima, local prices, 9.2(a) sum bound, 9.2(c) moving a leg |
| 1.1 | SpectralPointsOfPlacedTensors §§1.2, 1.4 | yes | yes | labels, restriction calculus |
| 1.2 | ArithmeticTensorPrices §§8.5, 9.1, 9.2(c) | yes | yes | entry bound, W({a, b})·log₂ q |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | yes | yes | V₁, with `firstIntrinsicVolume` |
| 1.3 | ArithmeticTensorPrices §§8.1, 8.3–8.5, 9.1, 9.2 | yes | yes | Checks use §10.2(a), listed in the contracts |
| 2.1 | ArithmeticTensorPrices §§2.1, 2.3, 2.5, 8.1, 9.1, 9.2(a), 11.1 | yes | yes | §11.1 has both predicates, "for every n ≥ 0" |
| 2.2 | SpectralPointsOfPlacedTensors §§6.1–6.4 | yes | yes | supplies, UP, (R10) |
| 2.2 | ArithmeticTensorPrices §§8.3–8.5, 9.1, 9.2, 11.1, 12.1 | yes | yes | samples and the product formula |
| 2.3 | ArithmeticTensorPrices §§2.1, 2.2, 12.1 | yes | yes | §2.2: Σ_(w∣v) n_w·log∣x∣_w = n_v·log∣x∣_v |
| 2.3 | SubspaceTheorem §0.1 | yes | yes | absolute values above a place |
| 2.3 | GlobalNumberFields Layer 0 | yes | yes | completed roadmap on main |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5, 9.1, 9.3(a), 12.1 | yes | yes | §9.3(a) rank bound |
| 2.4 | AsymptoticSpectra §3.1 | yes | yes | `tensorRank` |
| 3.1 | ArithmeticTensorPrices §§2.1–2.5, 9.2, 11.1 | yes | yes | §2.5 adelic covering |
| 3.2 | ArithmeticTensorPrices §§8.5, 9.1, 9.2 | yes | yes | |
| 3.2 | SpectralPointsOfPlacedTensors §§1.2, 1.4 | yes | yes | |
| 3.3 | ArithmeticTensorPrices §§8.3, 9.1, 9.2, 12.1, 12.3 | yes | yes | §12.3 counts places without a close sample |
| 4.2 | ArithmeticTensorPrices §§8.1, 8.3, 8.4, 9.2 | yes | yes | |
| 4.3 | ArithmeticTensorPrices §§2.1, 2.2, 8.3, 8.4, 9.1, 9.2, 12.1 | yes | yes | |
| 5.1 | ArithmeticTensorPrices §§3.1, 4.1, 4.2, 5.3(c) | yes | yes | §4.1 leaves transitivity unstated |
| 5.1 | SpectralPointsOfPlacedTensors §1.4 | yes | yes | |
| 5.2 | ArithmeticTensorPrices §§3.1, 4.1, 4.2 | yes | yes | §4.2 flattening ranks are modular prices |
| 5.2 | SpectralPointsOfPlacedTensors §§1.2, 1.4, 4.1 | yes | yes | |
| 5.3 | SpectralPointsOfPlacedTensors §§2.2, 4.3, 9.1, 9.2 | yes | yes | step 2 of §9.2 is F(X_k) ≤ F(Z_k) < F(Z_k ⊕ Z_k) at its present head |
| 5.3 | ArithmeticTensorPrices §§4.1, 4.2, 5.1–5.3 | yes | yes | §5.3(c) exact rational resolutions, C = 3C₀ + A |
| 5.3 | AsymptoticSpectra §§1.2, 3.1 | yes | yes | |
| 5.4 | ArithmeticTensorPrices §§3.1, 4.1, 5.1 | yes | yes | |
| 5.4 | SpectralPointsOfPlacedTensors §§1.2, 1.4, 9.1 | yes | yes | |
| 6.1 | SpectralPointsOfPlacedTensors §§1.2, 1.4, 4.1–4.4, 5.1 | yes | yes | prices, normalisation, sums |
| 6.2 | CATZeroSpaces §§1.1, 2.1, 6.2 | yes | yes | CN inequality, Busemann, normed CAT(0) |
| 7.1 | SpectralPointsOfPlacedTensors §§1.2, 1.4, 6.1–6.5 | yes | yes | §6.5: three points have width half the perimeter |
| 7.1 | ArithmeticTensorPrices §3.1 | yes | yes | |
| 7.2 | SpectralPointsOfPlacedTensors §6.1 | yes | yes | |
| 7.2 | ArithmeticTensorPrices §§3.1, 3.3, 6.1, 6.2, 7.1–7.3 | yes | yes | §3.3(a) rank bound, tables, discounts |
| 8.1 | ArithmeticTensorPrices §§3.1, 5.1–5.3 | yes | yes | §5.2(a) one term of unbounded height |
| 8.1 | SpectralPointsOfPlacedTensors §9.1 | yes | yes | |
| 8.2 | ArithmeticTensorPrices §§7.1–7.3 | yes | yes | |
| 8.2 | SpectralPointsOfPlacedTensors §6.1 | yes | yes | |
| 8.3 | SpectralPointsOfPlacedTensors §§3.1, 6.1 | yes | yes | span lemma |
| 8.3 | ArithmeticTensorPrices §§1.1–1.5 | yes | yes | §1.5 mesh separation |
| 8.4 | ArithmeticTensorPrices §§1.1–1.5, 3.1 | yes | yes | |
| 8.4 | SpectralPointsOfPlacedTensors §§1.2, 1.4, 6.1, 8.1 | yes | yes | |
| 9.0 | ArithmeticTensorPrices §§2.1–2.5, 8.1, 8.3–8.5 | yes | yes | |
| 9.0 | SpectralPointsOfPlacedTensors §§1.2, 1.4, 6.1, 6.5, 8.1 | yes | yes | |
| 9.1 | ArithmeticTensorPrices §§2.1, 8.5 | yes | yes | |
| 9.2 | ArithmeticTensorPrices §§8.5, 9.2, 11.1 | yes | yes | |
| 9.3 | SpectralPointsOfPlacedTensors §§2.2, 4.1–4.4, 5.1, 9.2 | yes | yes | |
| 9.3 | ArithmeticTensorPrices §9.3 | yes | yes | §9.3(b)–(d): price system, no cheap resolutions |

- Change since the previous review: 121 lines of the README, each a section sign added before a supplier's section number; no statement, no Lean line and no metadata changed; nothing changes outside the folder.
- Source locators checked against the text: the 15 sampled sections (OAI26lib declarations `translation`, `continuous_real_map`, `real_between`, `ArchOnly`, `archOnly_height`, `ColdPrice.height`, `tpUpper`, `thermalize`, `relay_le`, `Sample`, `ProductFormulaAt`, `from_subfield`, `LocalProductFormula.global`, `price_limit`, `cold_limit`, `exists_pf`, `Menu`, `menu`, `Core`, `exists_core`, `core_of_prices`, `WireLaws`, `Family`, `Constraint`, `MetricResults`, `shifted`, `unbalanced`, `PriceGeometry`, `asymptoticFactorizations`, `BlockObstruction`, `RobustPrice`, `assemblyStepBlock`, `Square.nonTree`, `ShortEntry`, `Tests`, `AsymptoticSpan`, `AsymptoticOrder`, `IsPrice`, `HeightObstruction`, `Height`, `DyadicNormBound`, `heightObstruction` read in full); every module and each of the 156 declaration names of the Locator lines located in the cached files; ATG Lemma 5.2 (p. 12), Theorem 8.1 (p. 27); ACT Theorem A.1 (p. 6), Lemma A.6 (p. 12); OAI26 Theorems 1.1 (p. 2), 1.2 (p. 3), Corollary 3.4 with (3.4) (p. 15), Theorem 4.1 (p. 16), Lemma 4.2 (pp. 19–20); FritzVS2 Theorem 2.4 (pp. 10–11).
- Library declarations opened at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c), 19: `exists_extension_of_le_sublinear`, `riesz_extension`, `LinearPMap`, `InnerProductSpace.ofNorm`, `Ultrafilter`, `Polynomial.gaussNorm`, `gaussNorm_mul`, `gaussNorm_isAbsoluteValue`, `LinearEquiv.smulOfNeZero`; `TauCeti.CoordTensor`, `restrictLE`, `tensorRank`, `asymptoticSpectrum`, `softMaximum`, `Matrix.kroneckerPi`, `GlobalNumberFields.Place`, `normalizedAbsValue`, `normAbs`, `intrinsicVolume` (with `intrinsicVolume_def`, `intrinsicVolume_empty`), `IsCATZeroSpace`, `IsGeodesicSegment.dist_le_of_isCATZeroSpace`; each in the file the contracts name. No pinned declaration states a target of this roadmap.
- Cross-roadmap citations resolved: the 48 rows above, against ArithmeticTensorPrices, AsymptoticSpectra, CATZeroSpaces, SubspaceTheorem on main, Completed/GlobalNumberFields on main and SpectralPointsOfPlacedTensors at the present head of its open pull request; ContinuumRandomTrees §1.3 and AmenableGroups §§1.3, 2.1 (Nearby objects) exist on main. The 25 restated definitions equal the two suppliers' Lean definitions apart from binder placement (16 of ArithmeticTensorPrices, 9 of SpectralPointsOfPlacedTensors).
- Elaboration: no error, 16 `declaration uses sorry` warnings and nothing else. Signatures of all 55 declarations compared with the README: no binder a statement needs is lost. One-tactic probe (rfl, trivial, simp, simp_all, infer_instance, constructor then simp_all) on a copy of the file: none of the 16 theorems closes.
- Dependency check: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line. All automatic checks passed. No machine path, pull-request number, `set_option`, gap or sorry'd data in the folder.
- Headline theorems (README Summary) and their Lean statements: 2.1, 2.2, 2.3(a), 2.4(a); 6.1, 6.2(a); 5.2, 8.1, 8.2(a), 9.3(a); 9.1, 9.2(a), 9.3(b), 9.3(c), with 3.1 and 1.2(a). Not statable and named in the docstring: 1.1, 1.2(b), 3.3 (with 9.2(b) as a whole), 8.4(d); the carrier they lack, the grouping of legs along a map of sites, is declared neither in the pinned libraries nor in either supplier's Lean file.
- Description read against the head: title and 21 sentences; none contradicts the head, and the outside-folder count (0), the build and the dependency statement were recomputed.

Downstream use: 9.2(a), a geometric price over every number field with the obstruction at all rates and H ≤ UP_ℂ∘σ, 5 clauses: number field K with σ : K →+* ℂ → Mathlib `NumberField`, `RingHom`; geometric price → ArithmeticTensorPrices §8.5 (`IsGeometricPrice`), V₁ through SpectralPointsOfPlacedTensors §8.1 and `TauCeti.intrinsicVolume`; obstruction at nonzero integral tensors → ArithmeticTensorPrices §11.1 (`HasArchObstruction`), Mathlib `IsIntegral`; upper price over ℂ → SpectralPointsOfPlacedTensors §6.1 (`upperPrice`); tensors → `TauCeti.CoordTensor`.

Downstream use: 9.3(c), no cheap resolutions over a field of characteristic 0, 4 clauses: field of characteristic 0 → Mathlib `CharZero`; crossing tensor and square terms → SpectralPointsOfPlacedTensors §§1.2, 9.1 (`label`, `npowRec`); restriction → `TauCeti.CoordTensor.restrictLE`; cheap resolutions → SpectralPointsOfPlacedTensors §9.2 (`HasCheapResolutions`).

Downstream use: 6.1 with 6.2(a), the wire laws of every price and the Euclidean plane in every non-tree class, 5 clauses: price on a finite J over a field → SpectralPointsOfPlacedTensors §4.1 (`IsPrice`); wire E_ab(2) → SpectralPointsOfPlacedTensors §1.2 (`label`); the two laws → 6.1 (`IsBusemannConvex`, `SatisfiesCrossingInequality`); class of pseudometrics → 6.2 (`IsWireMetricClass`); four-point condition → `IsTreeLike`.

Overlap check: read ArithmeticTensorPrices (main, and the two open pull requests that revise it), SpectralPointsOfPlacedTensors, BilinearComplexityAndBorderRank, ContinuousRankLatticesAndFiltrationsPartII and LatticeSystemsWithRealScalingAndPlaces; nothing shared. ArithmeticTensorPrices names ten subjects as treated here (its Scope and ownership) and SpectralPointsOfPlacedTensors lists convexity along segments, the shifted crossing and the tensor-free metric theorem as owned by no roadmap; all are owned here (Layers 1, 2, 5–8). A search of every roadmap, open and on main, for modular, trajectory and dual-test functionals, placewise choice, residue recovery and the tensor-free metric theorem finds them in these three roadmaps only.

Source independence: README and Suggested.lean compared, by shared runs of seven words, with 125 cached texts of 5 sources (121 OAI26lib modules, ATG, ACT, OAI26, FritzVS2), and the 15 sampled passages read beside their locators; none shared beyond formulas, titles and declaration headers; largest share OAI26lib, named on all 35 Locator lines; contents compared with OAI26lib's module tree: independent (Layers 2 and 9 both draw on its ExtendedRiemannHypothesis folder, Layer 8 on four folders, in the order the needs lines set). One cited module could not be read (below).

Research link: the roadmap adds arithmetic prices to Strassen's asymptotic spectrum of tensors (Strassen 1988, as SpectralPointsOfPlacedTensors cites it); 5.2 has the shape of Fritz's Vergleichsstellensatz (FritzVS2, Theorem 2.4). The existence theorems are those of OpenAI's 2026 preprints ATG, ACT, OAI26 and of OAI26lib. Rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics and importance-and-fit tests for the OpenAI mathematics collection, whose library OAI26lib and preprints ATG, ACT, OAI26 (unrefereed, read from that repository) carry every headline target. Field: mathematics (tensors, number fields, metric geometry). Personal mathematics: no cited author is the pull request's author.

## Not verifiable

- Transcendence/Shared/SpectralBooks/Rigidity.lean, named in step 1 of 6.2 for the norm rigidity: the sources service does not classify its host, and no copy is in the cache. The statement of 6.2(a) was checked against WireGeometry/Defs.lean and Kirsz.lean instead.
- The proofs of the inputs (a)–(e) of 8.1 and the route steps that the "Route detail" lines assign to OAI26lib theorems: statements and locators were matched, the machine proofs were not re-derived, and whether OAI26lib builds at the cited commit was not tested.
- The sentence of 9.3 that no module of lean/OAI/LinearAlgebra/SpectralBooks gives the existence of flats over every field: checked on the five cached modules of that folder only (they take a flat as input).
- Whether FritzVS2 has appeared in a journal ("a published duality", line 433): References gives the arXiv version, which is the text read.

Automatic checks set aside as false positives: seven Lean names reported as found nowhere are this roadmap's own declarations in Suggested.lean; the six declarations reported as having dropped a binder (the field instance of `IsNonzero` and `moveSites`, the number-field instance of `archNorm` and `arch`, the finiteness of `IsZeroOne` and of the definitions after it) do not need it in their types.

## Source issues

- none

## For the human reviewers

- Licence: References gives OAI26lib as Apache-2.0. `CrossingRule` in Suggested.lean has the name, the binder names A, D, C, w and the shape of the definition in openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchCrossing.lean; `ProductFormulaAt` shares its name with ExtendedRiemannHypothesis/Price/ProductFormula.lean.
