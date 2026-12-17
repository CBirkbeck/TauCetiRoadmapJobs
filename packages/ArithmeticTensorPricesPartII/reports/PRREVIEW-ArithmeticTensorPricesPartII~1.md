# Review of ArithmeticTensorPricesPartII (pull request #6991 at 0d0faeb)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding, about wording rather than mathematics: step 3 of the route of 7.1 follows a passage of the OAI26lib source comments clause by clause and shares a ten-word run with it. The mathematics raised no finding: the 15 sampled sections were checked against their locators, all 16 Lean statements were compared with the README, and the Checks were recomputed. There are two small corrections (6.1 cites the wrong OAI26 theorems, and one sentence of the pull request's description overclaims) and no format notes. The human reviewers have a scope question to settle: nearly every locator points to a machine-written library or to unrefereed 2026 preprints.

## R01 (P2) — Step 3 of the route of 7.1 repeats the wording of an OAI26lib comment, clause by clause

The roadmap is published under the project's licence, so none of its text may be a source's expression, cited or not. Step 3 of the route of 7.1 (line 635) is a close paraphrase of the module comment of OAI26lib Transcendence/Tensor/Robust/Final.lean (lines 34–41 of that file). One of its sentences, "Per output copy, the connectors save twice the triangle cost and the auxiliary triangles cost it once", shares ten consecutive words with the comment. The sentences on either side follow the comment's other two clauses in order: the output wires leave the patch in both directions, and the output wire price pays for everything up to a small error. No other passage of the README or the Lean file shares a run like this with the sources. The other matches are titles and short technical phrases.

The smallest repair is to write the step again in the roadmap's own words, for instance: "3. *Prices.* The grid occupies a bounded region of the plane, and the output wires run far beyond it on both sides. Let c be the nominal price of the triangle label. For each output copy, the connector wires gain 2c and the auxiliary triangles spend c. So, by the half-perimeter widths of SpectralPointsOfPlacedTensors 6.5, the price of the output wires covers the connectors, the auxiliary triangles and the tile, up to ε."

## C01 — The manuscript form named for the wire laws of 6.1 is the wrong pair of OAI26 theorems

A reader who opens OAI26 at the cited results will not find either law there. The locator of 6.1 (line 544), and the OAI26 entry of References (line 1050), say that OAI26 Theorems 3.1 and 4.3 are the manuscript form of 6.1. In OAI26, however, Theorem 3.1 (p. 11) is exact extension, the insertion of a site on a segment. Theorem 4.3 (p. 21) is the CAT(0) property of complete geodesic spectral spaces. Busemann convexity is inequality (3.4) of Corollary 3.4 (p. 15). The shifted crossing decomposition behind the crossing inequality is Theorem 4.1 (p. 16), which is applied at placed centres in the proof of Lemma 4.2 (pp. 19–20). Section 1.3 announces Theorems 3.1 and 4.3 as the endpoints of Part I, which is likely where the pair came from.

Repair: change the sentence to "OAI26 inequality (3.4) of Corollary 3.4 (p. 15) and Theorem 4.1 (p. 16), applied as in the proof of Lemma 4.2 (pp. 19–20), are the manuscript form; they are not used." In References, change "3.1 and 4.3 (Section 1.3, pp. 3–4)" to "Corollary 3.4 (p. 15), Theorem 4.1 (p. 16)".

## C02 — The description extends the implications to every width function, but the README does so only for the first

The sentence "The implications hold for every local price at any width function" (in "Approach and generality") overclaims. Only 2.1, obstruction implies the height inequality, is stated at any width. 2.2 and 2.4 are stated for geometric prices, and 3.1 says "Not claimed: the general form for local prices at any width function" (line 248). Would read: "The obstruction implies the height inequality for every local price at any width function; the product formula follows for geometric prices, and the crossing inequality holds over any field, since the crossing factorisations have integer entries."

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2(a) translation invariance | cut width on ℝ²; unit diagonal | cut check g against 0; √2 ≈ 1.414 ≤ 2 | holds | none |
| 1.3 tangent and residue prices | diag(1, 3), diag(1, 4) at the 3-adic place; reduction onto 𝔽₂ | rates log₂(4/3) = 0.415, log₂(10/9) = 0.152, log₂(82/81) = 0.0177; rate 1; −1.585/a → −∞ | holds; locators match | none |
| 2.1 obstruction ⇒ height inequality | scalar 3 over ℚ, any width | a₃ ≥ −log₂ 3 = −1.585 against arch 1.585 | holds | none |
| 2.2 height inequality + UP_ℂ ⇒ product formula | scalar 30 over ℚ; Lean hypothesis on ℤ-tensors | −4.907 + 4.907 = 0 ≥ 0; library uses UP only on integral relay kernels | holds | none |
| 2.3(a) subfields | ℚ ⊂ ℚ(i), places 2 and 5 | weights 1/2 + 1/2 = 1 at 5, 1 at 2; Σ_(w∣v) n_w = n_v | holds | none |
| 2.4(a) limits | directed union of number fields in A; Lean hypothesis over subfields of ℂ containing i | ultralimit of samples keeps the bounds; matches Descent/Limit locators | holds | none |
| 3.1 placewise choice | one-point tensor; constants against Menu | 16, 1/8, 10h, −ζh/2, 300 match; ζh ≥ 16 contradicts one-point bound | holds | none |
| 3.3 residue recovery | p = 101, t = 1 | 2 + 0.386 = 2.386; −18.461 + 18.421 < 0; +13.806 | holds | none |
| 4.1 minimax lemma | sublinear Hahn–Banach route | extension dominated by sup gives mean ≥ inf of the convex family | holds | none |
| 4.3 mean formula | one point; ACT A.1 averaged form | Σ_v n_v·0 + t·arch ≥ 0 at one point | holds | none |
| 5.1 ⪯₂ transitive, compatible | unit tensors ⟨2⟩, ⟨3⟩ | ⟨2⟩⊗⟨3⟩ = ⟨6⟩; ATG Lemma 5.2 p. 12 states it | holds | none |
| 5.2 duality | ℕ instance; cut functional | d(1, 3) = 1, d(1, 2) = 0 | holds | none |
| 5.4 trajectory functionals | sum constant on d = (1, 2, 2); mixed words, 32 indices | constants 3, 3, 4; Q = 2^(2.5n), N ≥ 2^(1.5n) > 2^⌊n/d⌋ | holds | none |
| 6.1 wire laws | ℓ¹ and Euclidean square; 9 (t, u) × 39 δ × 256 corner choices | ℓ¹ 6 > 5.236; Euclid 4.243 ≤ 5.236; least slack 0.2929 at t = 1/2, u = 1, δ = −1.1875 | holds | C01 |
| 6.2(a) metric theorem | cut class; Kirszbraun in ℝ¹ | cut class tree-like, not insertion-stable; d(a, c) = d(c, b) = 1/2, sum 1 ≥ 1 | holds | none |
| 7.1 grid routing | R = 1, …, 6 | unknowns 3, 11, 23, 39, 59, 83 = 2R² + 2R − 1; equations 3R²; 4R − 1 lines, lengths sum 3R² | holds | R01 |
| 7.2 robust bound | w = 0; n = 1, 2 | rank ≥ 0.64 against ≤ 1; rank ≥ 1.91 against ≤ 1, contradiction | holds | none |
| 8.1 crossing rule fails | w = 7, D = 2; Lean against PatchCrossing tables | 2^(7/2) = 2^3 = 8 = 2^⌊3.5⌋; four tables, ∣e∣ ≤ Cw, entries ≤ 2^(Cw) match | holds | none |
| 8.3 multiplicity | θ = 1.5·10⁻⁶ | 400·√θ = 0.4899 ≤ 0.5 | holds | none |
| 9.1 height obstruction | one point; K → K(i) | Σ_σ (a_σ + b) ≥ 0; restriction from K(i) keeps the profile | holds | none |
| 9.2(a) existence | W-tensor bounds; I₂ | ‖U_ε‖ ≤ 2.415; (√3 + 1)·2.42^(m−1) ≤ 4^m; UP(I₂) = 1 | holds | none |
| 9.2(c) composition in Lean | 9.2(a) + 2.1 + 2.2 into hypothesis of 2.4(a) | σ fixes integer casts, so the UP_ℂ bound on ℤ-tensors follows | types match | none |
| 9.3(a)–(c) | unit square; right triangle with legs 1 | 2√2 = 2.828 > 2; V₁ = (2 + √2)/2 = 1.707 | holds | none |

- Source locators checked: the 15 sampled sections; over 60 OAI26lib declarations in about 35 module files; ATG Lemma 5.2, Definition 5.1, Theorem 8.1; ACT Theorem A.1, Lemma A.6; OAI26 Theorems 1.1, 1.2, 3.1, 4.1, 4.3, Corollary 3.4, Lemma 4.2; FritzVS2 Theorem 2.4 (p. 10).
- Library declarations opened at the pins, 18: Mathlib Convex/Cone/Extension.lean 144 and 158, LinearPMap.lean 40, InnerProductSpace/OfNorm.lean 206, Filter/Ultrafilter/Defs.lean 44, RingTheory/Polynomial/GaussNorm.lean 59, 281, 288; Tau Ceti SoftMaximum.lean 51, CoordTensor/Basic.lean 251, 428, Kronecker/Pi.lean 87, Global/Places/Basic.lean 89, 259, IntrinsicVolume.lean 109, CATZero.lean 70, CATZero/Geodesic.lean 62, AsymptoticSpectrum/Spectrum.lean 32.
- Cross-roadmap citations resolved: 48 rows below, against ArithmeticTensorPrices, AsymptoticSpectra, CATZeroSpaces, SubspaceTheorem on main, Completed/GlobalNumberFields on main, and SpectralPointsOfPlacedTensors at the head of its open pull request; all found.
- The 25 restated definitions match ArithmeticTensorPrices' and SpectralPointsOfPlacedTensors' Lean files, apart from binder placement.
- Elaboration: exit 0. The only warnings are 16 `declaration uses 'sorry'`. The one-tactic probe (rfl, trivial, infer_instance, simp, simp_all) closes none of the 16 theorems.
- Dependency check: `depcheck: 39 roadmaps, 145 edges, 0 problem(s)`. The diff outside the folder is empty. The README, Lean file and metadata contain no machine paths, pull-request numbers, `set_option`, gaps or hidden characters.
- Overlap automatic check: no other open pull request changes this roadmap, drops a cited id, or adds a shared id.
- Ownership against open work: the 41 open roadmap heads and the board packages were searched for modular functionals, Busemann convexity of wire pseudometrics, geometric prices, trajectory and dual-test prices. Only SpectralPointsOfPlacedTensors and ArithmeticTensorPrices name them, and both hand them here.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices 8.1–8.4, 9.1, 9.2 | yes | yes | soft maxima, local prices, sum bound, moving a leg |
| 1.1 | SpectralPointsOfPlacedTensors 1.2, 1.4 | yes | yes | labels; 1.4(b) moving a leg |
| 1.2 | ArithmeticTensorPrices 8.5, 9.1, 9.2(c) | yes | yes | 9.2(c) leg-move bound W({a, b})·log₂ q |
| 1.2 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | V₁, W({a, b}) = ‖a − b‖ |
| 1.3 | ArithmeticTensorPrices 8.1, 8.3–8.5, 9.1, 9.2 | yes | yes | Checks also use 10.2, listed in contracts |
| 2.1 | ArithmeticTensorPrices 2.1, 2.3, 2.5, 8.1, 9.1, 9.2(a), 11.1 | yes | yes | n_v, small scalars, adelic covering, predicates |
| 2.2 | SpectralPointsOfPlacedTensors 6.1–6.4 | yes | yes | UP, (R1)–(R10); (R10) in the Check |
| 2.2 | ArithmeticTensorPrices 8.3–8.5, 9.1, 9.2, 11.1, 12.1 | yes | yes | samples, product formula |
| 2.3 | ArithmeticTensorPrices 2.1, 2.2, 12.1 | yes | yes | 2.2: Σ_(w∣v) n_w = n_v |
| 2.3 | SubspaceTheorem 0.1 | yes | yes | absolute values above a place |
| 2.3 | GlobalNumberFields Layer 0 | yes | yes | functoriality with local degrees |
| 2.4 | ArithmeticTensorPrices 8.3–8.5, 9.1, 9.3(a), 12.1 | yes | yes | 9.3(a) rank bound |
| 2.4 | AsymptoticSpectra 3.1 | yes | yes | tensor rank |
| 3.1 | ArithmeticTensorPrices 2.1–2.5, 9.2, 11.1 | yes | yes | |
| 3.2 | ArithmeticTensorPrices 8.5, 9.1, 9.2 | yes | yes | |
| 3.2 | SpectralPointsOfPlacedTensors 1.2, 1.4 | yes | yes | |
| 3.3 | ArithmeticTensorPrices 8.3, 9.1, 9.2, 12.1, 12.3 | yes | yes | 12.3 places without a close sample |
| 4.2 | ArithmeticTensorPrices 8.1, 8.3, 8.4, 9.2 | yes | yes | |
| 4.3 | ArithmeticTensorPrices 2.1, 2.2, 8.3, 8.4, 9.1, 9.2, 12.1 | yes | yes | |
| 5.1 | ArithmeticTensorPrices 3.1, 4.1, 4.2, 5.3(c) | yes | yes | |
| 5.1 | SpectralPointsOfPlacedTensors 1.4 | yes | yes | |
| 5.2 | ArithmeticTensorPrices 3.1, 4.1, 4.2 | yes | yes | |
| 5.2 | SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1 | yes | yes | |
| 5.3 | SpectralPointsOfPlacedTensors 2.2, 4.3, 9.1, 9.2 | yes | yes | strict comparison, wire values, criterion |
| 5.3 | ArithmeticTensorPrices 4.1, 4.2, 5.1–5.3 | yes | yes | |
| 5.3 | AsymptoticSpectra 1.2, 3.1 | yes | yes | duality theorem; restriction |
| 5.4 | ArithmeticTensorPrices 3.1, 4.1, 5.1 | yes | yes | |
| 5.4 | SpectralPointsOfPlacedTensors 1.2, 1.4, 9.1 | yes | yes | |
| 6.1 | SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1–4.4, 5.1 | yes | yes | 4.4 sum bound gives the sum constant |
| 6.2 | CATZeroSpaces 1.1, 2.1, 6.2 | yes | yes | CN inequality, Busemann, normed CAT(0) |
| 7.1 | SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1–6.5 | yes | yes | 6.5 half-perimeter width |
| 7.1 | ArithmeticTensorPrices 3.1 | yes | yes | |
| 7.2 | SpectralPointsOfPlacedTensors 6.1 | yes | yes | |
| 7.2 | ArithmeticTensorPrices 3.1, 3.3, 6.1, 6.2, 7.1–7.3 | yes | yes | rank under two errors, tables, trimming |
| 8.1 | ArithmeticTensorPrices 3.1, 5.1–5.3 | yes | yes | |
| 8.1 | SpectralPointsOfPlacedTensors 9.1 | yes | yes | |
| 8.2 | ArithmeticTensorPrices 7.1–7.3 | yes | yes | |
| 8.2 | SpectralPointsOfPlacedTensors 6.1 | yes | yes | |
| 8.3 | SpectralPointsOfPlacedTensors 3.1, 6.1 | yes | yes | span lemma |
| 8.3 | ArithmeticTensorPrices 1.1–1.5 | yes | yes | transference, mesh separation |
| 8.4 | ArithmeticTensorPrices 1.1–1.5, 3.1 | yes | yes | |
| 8.4 | SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 8.1 | yes | yes | |
| 9.0 | ArithmeticTensorPrices 2.1–2.5, 8.1, 8.3–8.5 | yes | yes | |
| 9.0 | SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 6.5, 8.1 | yes | yes | |
| 9.1 | ArithmeticTensorPrices 2.1, 8.5 | yes | yes | |
| 9.2 | ArithmeticTensorPrices 8.5, 9.2, 11.1 | yes | yes | |
| 9.3 | SpectralPointsOfPlacedTensors 2.2, 4.1–4.4, 5.1, 9.2 | yes | yes | 9.2 four-point criterion |
| 9.3 | ArithmeticTensorPrices 9.3 | yes | yes | 9.3(b)–(c) price system of a geometric price |

Downstream use: 9.2(a), a geometric price over every number field with the obstruction at all rates and H ≤ UP_ℂ∘σ, 5 clauses: number field K, σ : K →+* ℂ → Mathlib `NumberField`, `RingHom`; geometric price → ArithmeticTensorPrices 8.5 as `IsGeometricPrice`, V₁ through SpectralPointsOfPlacedTensors 8.1 and Tau Ceti `TauCeti.intrinsicVolume`; obstruction on nonzero integral tensors → ArithmeticTensorPrices 11.1 `HasArchObstruction` with Mathlib `IsIntegral`; UP over ℂ → SpectralPointsOfPlacedTensors 6.1 `upperPrice`; tensors → Tau Ceti `TauCeti.CoordTensor`.

Downstream use: 9.3(c), no cheap resolutions over a field of characteristic 0, 4 clauses: field of characteristic 0 → Mathlib `CharZero`; crossing tensor and square terms → SpectralPointsOfPlacedTensors 1.2, 9.1 (`label`, `npowRec`); restriction → Tau Ceti `TauCeti.CoordTensor.restrictLE`; cheap resolutions → SpectralPointsOfPlacedTensors 9.2 `HasCheapResolutions`.

Downstream use: 6.1, the wire laws for every price, 4 clauses: price on a finite J over a field → SpectralPointsOfPlacedTensors 4.1 `IsPrice`; wire E_ab(2) → SpectralPointsOfPlacedTensors 1.2 `label`; Busemann convexity → 6.1 `IsBusemannConvex`; crossing inequality → 6.1 `SatisfiesCrossingInequality`.

Overlap check: I read ArithmeticTensorPrices, SpectralPointsOfPlacedTensors and BilinearComplexityAndBorderRank, and they share nothing with this roadmap. ArithmeticTensorPrices hands Layers 1–2, 5, 7 and 8.3–8.4 here (its Scope, line 914). SpectralPointsOfPlacedTensors lists convexity along segments, the shifted crossing and the tensor-free metric theorem as owned by no roadmap (line 834), and this roadmap owns them. BilinearComplexityAndBorderRank owns border rank only.

Source independence: I compared the README and Suggested.lean, by shared runs of six to eight words, with 124 cached source texts (120 OAI26lib files, ATG, ACT, OAI26, FritzVS2), and read the 15 sampled locators beside their sections. One passage is shared: 7.1 step 3 (R01). The largest share of locators is OAI26lib's, 33 of 35 Locator lines. Against OAI26lib's module tree the contents are independent: the layers draw on its ABC, Beal, ExtendedRiemannHypothesis, Schanuel and Transcendence folders, in the order the dependencies set.

Research link: the roadmap adds arithmetic prices to Strassen's asymptotic spectrum of tensors (Strassen 1988 and 1991, as SpectralPointsOfPlacedTensors cites them). 5.2 has the shape of Fritz's abstract Vergleichsstellensatz (FritzVS2 Theorem 2.4). The headline existence results appear only in OpenAI's unrefereed 2026 preprints ATG, ACT and OAI26 and in OAI26lib. This rests on the README and the sources I read.

## Not verifiable

- The proofs of the inputs (a)–(e) of 8.1, the assembly steps of 11 OAI26lib Diagonal modules: I matched their statements and locators but did not check the machine proofs.
- The locators of the unsampled sections (1.1, 1.2, 3.2, 3.3, 4.1, 4.2, 5.3, 8.2–8.4, 9.0) were opened only where they coincide with sampled ones.

Automatic checks set aside as false positives: seven Lean names reported as declared nowhere are this roadmap's own declarations in Suggested.lean. Binders reported as dropped (the field instance of `pad` and `moveSites`, the number-field instance of `archNorm` and `HasArchObstruction`, `Fintype` in `IsZeroOne`, and the section `J` that `IsWireMetricClass.dist_mem` shadows) are not needed by those types.

## Source issues

- none

## For the human reviewers

- Scope: 33 of 35 Locator lines point to OAI26lib, which the README describes as machine-written and unrefereed (References, line 1047). The other sources, ATG, ACT and OAI26, are unrefereed 2026 OpenAI preprints. No refereed source states the headline theorems.
- 8.1's inputs (a)–(e) have locators but no route (Conventions, line 38). The failure of the two-error crossing rule rests on OAI26lib's machine proofs.
- Licence: References gives OAI26lib as Apache-2.0 (line 1047). The passage of R01 paraphrases a comment in its Robust/Final.lean.
