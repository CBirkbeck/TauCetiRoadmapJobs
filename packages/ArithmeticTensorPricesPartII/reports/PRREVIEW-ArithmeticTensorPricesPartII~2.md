# Review of ArithmeticTensorPricesPartII (pull request #6991 at e66ad7d)

**Verdict:** accepted

**Summary.** Accepted: no finding. The mathematics raised none: the 15 sampled sections were read against their locators, the 16 Lean statements were compared with the README and with the suppliers' definitions, the Checks were recomputed, and the new cost estimate in step 3 of 7.1 was recomputed line by line. The previous round's finding (the wording of that step) and its two small corrections are repaired. There is one small correction, to a sentence of the pull request's description, and no format note; it does not block. The human reviewers still have the scope question: nearly every locator points to a machine-written library or to unrefereed 2026 preprints.

## C01 — The description derives the failure of the crossing rule from the wire geometry, but 8.1 does not use it

A reader of the description would take the wire laws and the metric theorem to be the route to the refutation, and would look for it in Layer 6. The description says, after the sentence on Busemann convexity, the crossing inequality and the tensor-free metric theorem: "From these it refutes the two-error crossing rule." In the README the dependence runs the other way. The needs line of 8.1 (line 708) lists only ArithmeticTensorPrices 3.1, 5.1–5.3 and SpectralPointsOfPlacedTensors 9.1, and its route is the diagonal argument from the inputs (a)–(e); Layer 6 enters only afterwards, in 8.2(b), where 8.1 supplies the non-tree member that 6.2(a) needs.

The sentence would be right as: "Separately it refutes the two-error crossing rule, and with the metric theorem this gives modular functionals whose wire pseudometric is the Euclidean distance on every finite planar set."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.1 step 3, cost estimate (rewritten) | R lines per family, 4 families; R² + 2R down-triangles | runs sum R·P; connectors ≤ R(cost − 2w) + 4R(r²/M)log₂q; total ≤ R(cost − w) + 2w + …; ≤ (cost − w + ε)R | holds; own wording | none |
| 7.1 step 3, distance bound | x, x + ℓe in disc of radius r, M ≥ r | √(M² + A) ≤ M + A/2M gives ‖x + Me‖ + ‖Me − x − ℓe‖ ≤ 2M − ℓ + r²/M | holds | none |
| 7.1 Checks | R = 1…6 | 3R² = 3, 12, 27, 48, 75, 108; 2R² + 2R − 1 = 3, 11, 23, 39, 59, 83; lines 4R − 1, lengths 3R² | holds | none |
| 6.1 wire laws, crossing inequality | ℓ¹ and Euclidean square; random and descent search over 8 planar points; all 256 cut placements | ℓ¹: 6 > 5.236; Euclid: 4.243 ≤ 5.236; sweep slack 0.2929; planar minimum slack found 7·10⁻⁶ ≥ 0; cut metric ≥ 0 | holds | none |
| 6.1 step 3 (rewritten) | library `unbalanced` | bits R ≤ bits Y + (c + ε)n and ≤ bits Y + (ε − c)n, for the n-th power of X | matches | none |
| 6.1 locator (repaired) | OAI26 printed pages | (3.4) in Corollary 3.4 on p. 15; Theorem 4.1 on p. 16; Lemma 4.2 on pp. 19–20 | matches | none |
| 1.2(a) translation invariance | Δ_S(2) under F; cut width | forces W((1 − t)S + c) ≤ (1 − t)W(S), consistent; cut check g against 0 | holds; `real_between` is for any W | none |
| 1.3 residue prices | diag(1, 3), diag(1, 4) at 3 | rates 0.415, 0.152, 0.0177 → 0; rate 1; −1.585/a → −∞ | holds | none |
| 2.1 obstruction ⇒ height inequality | scalar 3; s = ∅; rates (α/m, γ/m) | a₃ ≥ −1.585 against arch 1.585; arch ≥ 0; failure at T at (α/m, γ/m) gives failure at T^⊗m at (α, γ) | holds | none |
| 2.2 and its API | scalar 30; wire E_ab(4) at distance 3 | −4.907 + 4.907 = 0; UP = H = 6; H(T) ≤ p + ε(1 + V₁(S)) | holds | none |
| 2.3(a) subfields | ℚ ⊂ ℚ(i) at 2, 3, 5 | weights 1, 1, 1/2 + 1/2; best w gives n_v·max ≥ Σ n_w·(P_w − H) | holds | none |
| 2.4(a), (b) limits | A = ℚ; T over ℚ | one stage, H_ℚ from ℚ(i); σ_F fixes ℚ so H_A(T) = H(T) | holds | none |
| 3.1 placewise choice | ζ = 1, h = 16; one point | e² = 7.389 so #X ≤ 7; all Y_v = 0 forces T = 0 | holds; constants match Spec | none |
| 3.2 one-sided prices | pairs with T = 0 or b ≥ 0; b ≥ 1 | every axiom holds; scalar 1 not affordable at 0 | holds | none |
| 3.3 residue recovery | p = 101, w = 2, D = 2 | t/e ≥ wD; −18.461 + 18.421 < 0; at t = 1, +13.806 | holds | none |
| 4.1 minimax lemma | Ω = {1, 2}; Ω = ∅ | p(f) ≥ inf f finite; M(1) = 1; M(c) ≥ 0; sup over ∅ is −∞ | holds | none |
| 4.3 mean formula | one point | Σ n_v·t·(−ln max) ≤ (t/[K:ℚ])Σ c(σ); matches Core.pf | holds | none |
| 5.1 ⪯₂ transitive, compatible | exponent bookkeeping | 2^(εn/2)·d_Y^n·2^(∣J∣Cn − c′n) ≤ 2^(−(c+1)n) with ε ≤ 2 | holds | none |
| 5.2 duality (Lean) | ∣J∣ = 1; X = ⟨1⟩ | both sides true; φ(⟨1⟩) = 0 ≤ φ(Y) | holds | none |
| 5.3(a), (b) | counts of terms | ((k + 1)2^ε)^m ≤ 2^(km/2D); K₀^r(2(k + 1))^(mr) ≤ 2^(kmr/D); cm ≥ Aw | holds | none |
| 5.4 trajectory functionals | S = {a, b, c}; mixed words | constants 3, 3, 4; Q = 2^(2.5n), N ≥ 2^(1.5n) | holds | none |
| 6.2(a) metric theorem (Lean) | cut class; Euclidean class | cut class closed, tree-like, no midpoint (values 0 or s); Kirszbraun 1/2 + 1/2 ≥ 1 | holds | none |
| 7.2 robust bound | w = 0; u = v = 1, q = 2 | n = 2: rank ≥ 1.91 against ≤ 1; n = 1: 0.64 against 1 | holds | none |
| 8.1 crossing rule fails (Lean) | A = 0; D = 1; integer against Gaussian errors | A = 0 rule trivial; D = 1 holds with 2^w terms; real parts give ¬integer ⇒ ¬Gaussian | holds | C01 |
| 8.2(a) modular functional | contrapositive of 5.3(a) | tree-like for all φ gives X_k ⪯₂ Z_k, the rule, against 8.1 | holds | none |
| 8.3(b) multiplicity | θ = 1.5·10⁻⁶ | 3·10⁻⁶ + 400·0.0012247 = 0.4899 ≤ 0.5; hypotheses match Dual/Spec | holds | none |
| 8.4(d) dual-test price | rectangle 3 × 4 | sums 10, 8, 6; 8n + 7n/8 = 8.875n ≤ 9n; 22·18 = 396 < 400; 413 as in Square.lean | holds | none |
| 9.1 height property (Lean) | one point, T = x | Σ_σ(a_σ + b) ≥ log₂∣N x∣ + b[K:ℚ] ≥ 0 | holds | none |
| 9.2(a) existence (Lean) | a_τ = −α, b = 0, δ = γ; W-tensor | Σ = −α[K:ℚ] < 0; ‖U_ε − V‖ ≤ ε(√3 + 1); 1.129·2.42^m ≤ 4^m | holds | none |
| 9.2(c) composition | probe proof in Lean | hypothesis of 2.4(a) derived from the statements of 9.2(a), 2.1, 2.2; elaborates with no error | types match | none |
| 9.3(a)–(c) | unit square; D ≥ 3 | √2 > 1; 2.828 ≤ 2 + 2/D fails for D ≥ 3; V₁ = 1.707 on three corners | holds | none |
| `firstIntrinsicVolume` | ∅, point, segment, triangle | 0 (j > d), 0, L (2L/ω₁), half perimeter | intended object | none |
| `localWeight`, `normAbs` | ℚ at p; ℚ(i) above 5 | −log_p(1/p) = 1; −log₅ 5^(−1/2) = 1/2 | matches n_v | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices 8.1–8.4, 9.1, 9.2 | yes | yes | soft maxima, local prices, sum bound, moving a leg |
| 1.1 | SpectralPointsOfPlacedTensors 1.2, 1.4 | yes | yes | labels, restriction calculus |
| 1.2 | ArithmeticTensorPrices 8.5, 9.1, 9.2(c) | yes | yes | 9.2(c) bound W({a, b})·log₂ q |
| 1.2 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | V₁ of a pair is the distance |
| 1.3 | ArithmeticTensorPrices 8.1, 8.3–8.5, 9.1, 9.2 | yes | yes | Checks also use 10.2, listed in the contracts |
| 2.1 | ArithmeticTensorPrices 2.1, 2.3, 2.5, 8.1, 9.1, 9.2(a), 11.1 | yes | yes | 11.1 has the predicates with "for every n ≥ 0" |
| 2.2 | SpectralPointsOfPlacedTensors 6.1–6.4 | yes | yes | supplies, UP, (R10) |
| 2.2 | ArithmeticTensorPrices 8.3–8.5, 9.1, 9.2, 11.1, 12.1 | yes | yes | samples and the product formula |
| 2.3 | ArithmeticTensorPrices 2.1, 2.2, 12.1 | yes | yes | 2.2: Σ_(w∣v) n_w·log∣x∣_w = n_v·log∣x∣_v |
| 2.3 | SubspaceTheorem 0.1 | yes | yes | absolute values above a place |
| 2.3 | GlobalNumberFields Layer 0 | yes | yes | completed roadmap on main |
| 2.4 | ArithmeticTensorPrices 8.3–8.5, 9.1, 9.3(a), 12.1 | yes | yes | 9.3(a) rank bound |
| 2.4 | AsymptoticSpectra 3.1 | yes | yes | tensor rank |
| 3.1 | ArithmeticTensorPrices 2.1–2.5, 9.2, 11.1 | yes | yes | |
| 3.2 | ArithmeticTensorPrices 8.5, 9.1, 9.2 | yes | yes | |
| 3.2 | SpectralPointsOfPlacedTensors 1.2, 1.4 | yes | yes | |
| 3.3 | ArithmeticTensorPrices 8.3, 9.1, 9.2, 12.1, 12.3 | yes | yes | 12.3 counts places without a close sample |
| 4.2 | ArithmeticTensorPrices 8.1, 8.3, 8.4, 9.2 | yes | yes | |
| 4.3 | ArithmeticTensorPrices 2.1, 2.2, 8.3, 8.4, 9.1, 9.2, 12.1 | yes | yes | |
| 5.1 | ArithmeticTensorPrices 3.1, 4.1, 4.2, 5.3(c) | yes | yes | 4.2 leaves transitivity to this roadmap |
| 5.1 | SpectralPointsOfPlacedTensors 1.4 | yes | yes | |
| 5.2 | ArithmeticTensorPrices 3.1, 4.1, 4.2 | yes | yes | |
| 5.2 | SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1 | yes | yes | |
| 5.3 | SpectralPointsOfPlacedTensors 2.2, 4.3, 9.1, 9.2 | yes | yes | strict comparison, criterion |
| 5.3 | ArithmeticTensorPrices 4.1, 4.2, 5.1–5.3 | yes | yes | 5.3(c) exact rational resolutions |
| 5.3 | AsymptoticSpectra 1.2, 3.1 | yes | yes | |
| 5.4 | ArithmeticTensorPrices 3.1, 4.1, 5.1 | yes | yes | |
| 5.4 | SpectralPointsOfPlacedTensors 1.2, 1.4, 9.1 | yes | yes | |
| 6.1 | SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1–4.4, 5.1 | yes | yes | prices, normalisation, sums |
| 6.2 | CATZeroSpaces 1.1, 2.1, 6.2 | yes | yes | CN inequality, Busemann, normed CAT(0) |
| 7.1 | SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1–6.5 | yes | yes | 6.5: three points have width half the perimeter |
| 7.1 | ArithmeticTensorPrices 3.1 | yes | yes | |
| 7.2 | SpectralPointsOfPlacedTensors 6.1 | yes | yes | |
| 7.2 | ArithmeticTensorPrices 3.1, 3.3, 6.1, 6.2, 7.1–7.3 | yes | yes | rank bound, tables, discounts |
| 8.1 | ArithmeticTensorPrices 3.1, 5.1–5.3 | yes | yes | |
| 8.1 | SpectralPointsOfPlacedTensors 9.1 | yes | yes | |
| 8.2 | ArithmeticTensorPrices 7.1–7.3 | yes | yes | |
| 8.2 | SpectralPointsOfPlacedTensors 6.1 | yes | yes | |
| 8.3 | SpectralPointsOfPlacedTensors 3.1, 6.1 | yes | yes | span lemma |
| 8.3 | ArithmeticTensorPrices 1.1–1.5 | yes | yes | mesh separation |
| 8.4 | ArithmeticTensorPrices 1.1–1.5, 3.1 | yes | yes | |
| 8.4 | SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 8.1 | yes | yes | |
| 9.0 | ArithmeticTensorPrices 2.1–2.5, 8.1, 8.3–8.5 | yes | yes | |
| 9.0 | SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 6.5, 8.1 | yes | yes | |
| 9.1 | ArithmeticTensorPrices 2.1, 8.5 | yes | yes | |
| 9.2 | ArithmeticTensorPrices 8.5, 9.2, 11.1 | yes | yes | |
| 9.3 | SpectralPointsOfPlacedTensors 2.2, 4.1–4.4, 5.1, 9.2 | yes | yes | |
| 9.3 | ArithmeticTensorPrices 9.3 | yes | yes | 9.3(b)–(d) price system, no cheap resolutions |

- Earlier findings: the wording finding on step 3 of 7.1 is repaired (the step is now the roadmap's own estimate, "Let the label have q values, take G of order q, …", and shares no run of seven words with OAI26lib Robust/Final.lean lines 34–41); the locators of 6.1 and of the OAI26 entry of References are repaired; the description now reads "The first implication holds for every local price at any width function, the second for geometric prices", repaired.
- Source locators checked against the text: the 15 sampled sections (about 100 OAI26lib declarations located in 45 module files, with the statements of `real_between`, `translation`, `archOnly_height`, `ColdPrice.height`, `ProductFormulaAt`, `from_subfield`, `exists_reduction`, `UpperPrice`, `HasMid`, `Recovers`, `Recovery`, `solve`, `Core`, `WireLaws`, `Family`, `shifted`, `unbalanced`, `crossing`, `connector_budget`, `sum_run`, `Multiplicity`, `CrossingRule` and the constants of Square.lean read in full); ATG Lemma 5.2 (p. 12), Theorem 8.1 (p. 27); ACT Theorem A.1 (p. 6), Lemma A.6 (p. 12); OAI26 Theorems 1.1 (p. 2), 1.2 (p. 3), 4.1 (p. 16), Corollary 3.4 (p. 15), Lemma 4.2 (pp. 19–20); FritzVS2 Theorem 2.4 (p. 10). Printed page numbers were read from the running heads.
- Library declarations opened at the pins, 17: Mathlib `exists_extension_of_le_sublinear`, `riesz_extension` (Analysis/Convex/Cone/Extension.lean), `Polynomial.gaussNorm`, `gaussNorm_mul`, `gaussNorm_isAbsoluteValue` (RingTheory/Polynomial/GaussNorm.lean), `InnerProductSpace.ofNorm`; Tau Ceti `CoordTensor`, `restrictLE`, `tensorRank`, `Matrix.kroneckerPi`, `asymptoticSpectrum`, `softMaximum`, `GlobalNumberFields.Place`, `normalizedAbsValue`, `normAbs`, `intrinsicVolume`, `IsCATZeroSpace`, `IsGeodesicSegment.dist_le_of_isCATZeroSpace`. No pinned declaration states a target of this roadmap.
- Cross-roadmap citations resolved: the 48 rows above, against ArithmeticTensorPrices, AsymptoticSpectra, CATZeroSpaces and SubspaceTheorem on main, Completed/GlobalNumberFields on main, and SpectralPointsOfPlacedTensors at the head of its open pull request. The 25 restated definitions agree with the two suppliers' Lean files token for token apart from binder placement.
- Elaboration: exit 0, the only warnings are 16 `declaration uses sorry`. `#check` of all 55 declarations: no binder a statement needs is lost. One-tactic probe (rfl, trivial, infer_instance, simp, simp_all, intros then simp_all, constructor then simp_all): none of the 16 theorems closes.
- Dependency check: `depcheck: 41 roadmaps, 149 edges, 0 problem(s)`. Nothing changes outside the folder. No machine path, pull-request number, `set_option`, gap, HTML comment or hidden character in the README, the Lean file or the metadata.
- Headline theorems (README Summary) and their Lean statements: implications 2.1, 2.2, 2.3(a), 2.4(a); wire geometry 6.1, 6.2(a); duality 5.2, failure of the rule 8.1, non-tree functional 8.2(a) and spectral point 9.3(a); existence 9.1, 9.2(a), 9.3(b), 9.3(c), with 3.1 and 1.2(a). Not statable and named in the docstring: 1.1, 1.2(b), 3.3 (with 9.2(b) as a whole), 8.4(d).
- Ownership against open work: the open roadmap heads and main were searched by object for modular, trajectory and dual-test functionals, Busemann convexity and the crossing inequality of wire pseudometrics, the tensor-free metric theorem, placewise choice, residue recovery, geometric prices and means on a set. Only ArithmeticTensorPrices and SpectralPointsOfPlacedTensors name them, and both leave them to this roadmap; AmenableGroups 1.3 has means on topological groups, a different carrier.

Downstream use: 9.2(a), a geometric price over every number field with the obstruction at all rates and H ≤ UP_ℂ∘σ, 5 clauses: number field K with σ : K →+* ℂ → Mathlib `NumberField`, `RingHom`; geometric price → ArithmeticTensorPrices 8.5 (`IsGeometricPrice`), V₁ through SpectralPointsOfPlacedTensors 8.1 and Tau Ceti `TauCeti.intrinsicVolume`; obstruction at nonzero integral tensors → ArithmeticTensorPrices 11.1 (`HasArchObstruction`) with Mathlib `IsIntegral`; upper price over ℂ → SpectralPointsOfPlacedTensors 6.1 (`upperPrice`); tensors → Tau Ceti `TauCeti.CoordTensor`. The probe composition with 2.1 and 2.2 into the hypothesis of 2.4(a) elaborates.

Downstream use: 9.3(c), no cheap resolutions over a field of characteristic 0, 4 clauses: field of characteristic 0 → Mathlib `CharZero`; crossing tensor and square terms → SpectralPointsOfPlacedTensors 1.2, 9.1 (`label`, `npowRec`); restriction → Tau Ceti `TauCeti.CoordTensor.restrictLE`; cheap resolutions → SpectralPointsOfPlacedTensors 9.2 (`HasCheapResolutions`).

Downstream use: 6.1 with 6.2(a), the wire laws of every price and the Euclidean plane in every non-tree class, 5 clauses: price on a finite J over a field → SpectralPointsOfPlacedTensors 4.1 (`IsPrice`); wire E_ab(2) → SpectralPointsOfPlacedTensors 1.2 (`label`); the two laws → 6.1 (`IsBusemannConvex`, `SatisfiesCrossingInequality`); class of pseudometrics → 6.2 (`IsWireMetricClass`); four-point condition → `IsTreeLike`.

Overlap check: read ArithmeticTensorPrices, SpectralPointsOfPlacedTensors, BilinearComplexityAndBorderRank and ContinuousRankLatticesAndFiltrationsPartII; nothing shared. ArithmeticTensorPrices names Layers 1, 2, 5, 7 and 8.3–8.4 as treated here (its Scope and ownership); SpectralPointsOfPlacedTensors lists convexity along segments, the shifted crossing and the tensor-free metric theorem as owned by no roadmap, and they are owned here (6.1, 6.2); the other two own border rank and Busemann functions of Hadamard spaces, which this roadmap does not state.

Source independence: README and Suggested.lean compared, by shared runs of seven words, with 136 cached texts of 5 sources (132 OAI26lib files, ATG, ACT, OAI26, FritzVS2), and the 15 sampled passages read beside their locators; none shared beyond formulas, titles and declaration headers; largest share OAI26lib, 33 of 35 Locator lines; contents compared with OAI26lib's module tree: independent (the layers draw on its ExtendedRiemannHypothesis, ABC, Beal, Transcendence/Tensor and Transcendence/Schanuel folders in the order the needs lines set).

Research link: the roadmap adds arithmetic prices to Strassen's asymptotic spectrum of tensors (Strassen 1988, as SpectralPointsOfPlacedTensors cites it); 5.2 has the shape of Fritz's Vergleichsstellensatz (FritzVS2, Theorem 2.4). The existence theorems appear only in OpenAI's unrefereed 2026 preprints ATG, ACT, OAI26 and in OAI26lib. Rests on the README and the sources read.

## Not verifiable

- The proofs of the inputs (a)–(e) of 8.1 (the assembly steps of the OAI26lib Diagonal modules): the statements and locators were matched, the machine proofs were not checked.
- The route steps that the "Route detail" lines assign to OAI26lib theorems (for example the amplification steps of 2.1, the relay steps of 2.2, steps 5–8 of 9.0) were matched to declarations by name and statement, not re-derived.
- Whether OAI26lib builds at the cited commit was not tested; its files were read as text.

Automatic checks set aside as false positives: seven Lean names reported as found nowhere are this roadmap's own declarations in Suggested.lean; the binders reported as dropped (the field instance of `pad` and `moveSites`, the number-field instance of `archNorm` and `HasArchObstruction`, the finiteness of `IsZeroOne`, and the section variable that `IsWireMetricClass.dist_mem` rebinds) are not needed by those types.

## Source issues

- none

## For the human reviewers

- Scope: 33 of 35 Locator lines point to OAI26lib, which the README calls machine-written and unrefereed (References, line 1047); ATG, ACT and OAI26 are unrefereed 2026 OpenAI preprints. No refereed source states the headline theorems.
- 8.1 gives its inputs (a)–(e) with locators and no route (Conventions, line 38), so the failure of the two-error crossing rule, and everything in Layers 8 and 9 that uses it, rests on OAI26lib's machine proofs.
- Licence: References gives OAI26lib as Apache-2.0. `CrossingRule` in Suggested.lean has the name, the binder names A, D, C, w and the shape of the definition in openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchCrossing.lean; `ProductFormulaAt` shares its name with ExtendedRiemannHypothesis/Price/ProductFormula.lean.
