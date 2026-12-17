<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37120#issuecomment-7800923640 -->
Review (claude) of c5ce692

Verdict: accepted

**Source independence:** 15 passages compared with 4 sources (OAI26lib module headers and docstrings of Joint/Split, Height/Obstruction, Envelope/Relay, Residue, HeightPrice/Spec, Cost/UpperDefs, Gauss/Lift, WireGeometry/Defs, Robust/BlockSpec, TensorPrice/Basic, ThermalPrice/Height; ATG Definition 5.1 and Lemma 5.2 with its proof; ACT Theorem A.1 and Lemma A.6; OAI26 Theorem 1.1), none shared beyond formulas, hypothesis lists and two-word terms; largest share OAI26lib, 34 of 35 locator lines; contents compared with OAI26lib's folders: independent (a library has no linear contents; its folder ExtendedRiemannHypothesis/Price is spread over Layers 1, 2 and 9, Layer 8 draws on four folders, and the needs lines 1.1 → 1.3 → 2.3, 2.1 → 3.1, 2.4 and 4.2 → 4.3, 5–7 → 8 → 9.0 → 9.1 → 9.2 force the order).

**Research link:** Layers 8 and 9 state, in the form the accompanying formal library proves, the existence results claimed in the OpenAI 2026 preprints (ACT Theorem A.1, OAI26 Theorems 1.1 and 1.2); 5.2 has the shape of Fritz's Vergleichsstellensatz (2021); the setting is Strassen's asymptotic spectrum. Rests on the README's Conventions and the sources read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted. The one finding of the first round (placewise choice missing from the Lean file) is repaired, and the new statement agrees with the formal library's `Menu` in every hypothesis, constant and normalisation; the small correction, both format notes and the author question of that round are settled as well. The Lean file elaborates with `sorry` as its only warning, no sorried theorem closes under the one-tactic probe, the fifteen sampled sections match their sources, and the sections the first round had left without computed values (3.2, 3.3, 4.1–4.3, 5.1, 5.3, 7.1, 7.2) were recomputed here. There are three small corrections and one format note, none blocking.

## Repairs of the first round

- **F01 (placewise choice not stated in Lean): repaired.** `Suggested.lean` now has `IsGeometricPrice.placewise_choice` under "Layer 3: Placewise choice and residue recovery", 3.1 ends "Lean: `IsGeometricPrice.placewise_choice`, with H = H_e/ln 2 in bits and the rates read as β_v = n_v·a_v", and the Conventions and the module docstring now say "whose other clauses are the Lean statements of 2.1, 2.2, 3.1 and 9.2(a)" and "residue recovery is the one clause that is not statable". Compared hypothesis by hypothesis with OAI26lib ABC/HeightPrice/Spec.lean (`Menu`, lines 28–37) and Menu.lean (`menu`, line 91, from `ArchOnly`): see the adversarial table.
- **C01 (descent step placed in Residue.lean): repaired.** 1.3 now reads "OAI26lib also proves the descent of step 3 in Tangent.lean (tangent_congr, with tangent_sum for the soft-maximum bound)"; both are in that module (OAI26lib Tangent.lean lines 197 and 148), and Residue.lean holds only `ProductFormulaAt.exists_reduction` (line 32).
- **N01 (definitions named nowhere in the README): repaired**, with one slip in the added list (C01 below).
- **N02 (process remark): repaired.** The line now reads "*Existing roadmaps that could cite this one*:".
- **Question on `AsymptoticOrder.of_iterates`: answered.** It is in TensorPrice/Composition.lean (OAI26lib Composition.lean line 554; called from Menu.lean line 346), and the locator and the route-detail line of 8.4 now name that module.

## C01 — The label Δ_S(q) is attributed to ArithmeticTensorPrices, but it is a definition of SpectralPointsOfPlacedTensors

The Conventions paragraph "Formal statements" (line 39) and the module docstring of `Suggested.lean` (lines 24–29) both list `label` among the definitions restated from ArithmeticTensorPrices. A reader who looks for it there finds nothing: the Lean file of ArithmeticTensorPrices on main declares no `label`, while that of SpectralPointsOfPlacedTensors does (after `IsNonzero`, before `pad`), with the same body as here, and the package's own docstring of `label` says "SpectralPointsOfPlacedTensors 1.2, restated". Move `label` to the second list in both places.

## C02 — Statement 4.2 drops the uniform bound on the extended absolute values that the compactness steps of 4.3 use

Steps 1 and 2 of the route of 4.3 take closures of sets of Gauss extensions and call them compact "by the bounds of 2.4". Those bounds control u(x) for x in A only, while the points of Ω and Ω_(v,t) are prices of tensors over B, whose coordinates are bounded only once the extended absolute values are bounded on B. The formal library carries exactly this as part of the extension property: for every bound f on A there is a bound g on B that holds for all extensions of absolute values below f (OAI26lib Beal/Gauss/Lift.lean, `Extending`, lines 50–59, the clause `p.av y ≤ g y`). Statement 4.2 as written is true but omits that clause, so an implementer who proves 4.2 as stated cannot run step 1 of 4.3 from it. Add to 4.2 "and for every function f on A there is a function g on B such that the extension's absolute value is at most g whenever v ≤ f", and cite it in steps 1 and 2 of 4.3 next to the bounds of 2.4.

## C03 — The locator of 5.3(a) describes the library's step as "this implication", which is that of 5.4(e)

The locator of 5.3(a) says that the first step of `assemblyStepBlock` "is this implication". That step (OAI26lib Tropical/Crossing.lean, `Square.nonTree`, lines 261–264) assumes tree-like wire pseudometrics for the family of trajectory functionals of the modular mode, which is the last implication of 5.4(e), as the locator of 5.4 already says. Statement 5.3(a), about modular functionals, follows from it through 5.4(a) and is proved in full in its own route, so nothing is unsupported; the sentence should say "whose first step is the form for trajectory functionals (5.4(e)), of which this is a consequence by 5.4(a)".

## N01 — Step 2 of the route of 3.3 does not say which place above p is meant

"At such a place v above p" should name v as the kernel of red, which step 3 uses when it says that a lift of 0 has entries in the prime of v.

## Supplier citations

ArithmeticTensorPrices has reached main since the first round, so its sections were resolved again there; SpectralPointsOfPlacedTensors is still an open pull request that adds a new roadmap and was read at its head; AsymptoticSpectra, CATZeroSpaces, SubspaceTheorem and ContinuumRandomTrees on main, GlobalNumberFields on main among the completed roadmaps. Every section cited anywhere in the README exists (ArithmeticTensorPrices 1.1–1.5, 2.1–2.5, 3.1, 3.3, 4.1, 4.2, 5.1–5.3, 6.1, 6.2, 7.1–7.3, 8.1–8.5, 9.1–9.3, 10.2, 11.1, 12.1, 12.3; SpectralPointsOfPlacedTensors 1.1–1.4, 2.2, 3.1, 4.1–4.4, 5.1, 6.1–6.5, 8.1, 9.1–9.3; AsymptoticSpectra 1.2, 3.1; CATZeroSpaces 1.1, 2.1, 6.2; SubspaceTheorem 0.1; GlobalNumberFields Layer 0; ContinuumRandomTrees 1.3). The table has the sections the repairs changed and the sampled ones.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | ArithmeticTensorPrices, its Lean definitions | yes (main) | yes, except `label` | 16 of the 17 names have the same body as in its file on main; `label` is not there (C01) |
| Conventions | SpectralPointsOfPlacedTensors 1.1, 1.3, its Lean definitions | yes (open head) | yes | 11 bodies identical, `label` included |
| 1.1 | ArithmeticTensorPrices 8.1–8.4, 9.1, 9.2 | yes | yes | 9.2(a) sum bound, 9.2(c) moving a leg |
| 1.3 | ArithmeticTensorPrices 8.1, 8.3–8.5, 9.1, 9.2 | yes | yes | entry bound of 9.1, shift law of 8.1 |
| 2.1 | ArithmeticTensorPrices 2.1, 2.3, 2.5, 8.1, 9.1, 9.2(a), 11.1 | yes | yes | 11.1 has "for every n ≥ 0" and "for infinitely many n" as used |
| 2.2 | SpectralPointsOfPlacedTensors 6.1–6.4; ArithmeticTensorPrices 8.3–8.5, 9.2, 11.1, 12.1 | yes | yes | (R10) in 6.4 |
| 2.3 | ArithmeticTensorPrices 2.1, 2.2, 12.1; SubspaceTheorem 0.1; GlobalNumberFields Layer 0 | yes | yes | Layer 0 lists functoriality under finite extensions with local degrees |
| 3.1 | ArithmeticTensorPrices 2.1–2.5, 9.2, 11.1 | yes | yes | |
| 3.2 | ArithmeticTensorPrices 8.5, 9.2; SpectralPointsOfPlacedTensors 1.2, 1.4 | yes | yes | |
| 3.3 | ArithmeticTensorPrices 8.3, 9.1, 9.2, 12.1, 12.3 | yes | yes | 12.3 counts places without a close sample at one tensor |
| 4.2, 4.3 | ArithmeticTensorPrices 2.1, 2.2, 8.1, 8.3, 8.4, 9.2, 12.1 | yes | yes | |
| 5.1 | ArithmeticTensorPrices 3.1, 4.1, 4.2; SpectralPointsOfPlacedTensors 1.4 | yes | yes | 4.1 says transitivity is not stated there |
| 5.3 | SpectralPointsOfPlacedTensors 2.2, 4.3, 9.1, 9.2; ArithmeticTensorPrices 4.1, 4.2, 5.1–5.3; AsymptoticSpectra 1.2, 3.1 | yes | yes | 5.3(c) gives the rule with C = 3C₀ + A |
| 6.2 | CATZeroSpaces 1.1, 2.1, 6.2 | yes | yes | |
| 7.2 | SpectralPointsOfPlacedTensors 6.1; ArithmeticTensorPrices 3.1, 3.3, 6.1, 6.2, 7.1–7.3 | yes | yes | 3.3(a) is the bound of the Check |
| 8.4 | ArithmeticTensorPrices 1.1–1.5, 3.1; SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 8.1 | yes | yes | |
| 9.1 | ArithmeticTensorPrices 2.1, 8.5 | yes | yes | |
| 9.2 | ArithmeticTensorPrices 8.5, 9.2, 11.1 | yes | yes | |
| 9.3 | SpectralPointsOfPlacedTensors 2.2, 4.1–4.4, 5.1, 9.2; ArithmeticTensorPrices 9.3 | yes | yes | 9.3(b)–(d) on main as used |

Dependency check, as run: `depcheck: 38 roadmaps, 144 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line; the merge order has SpectralPointsOfPlacedTensors, ArithmeticTensorPrices and this roadmap consecutively. No supplier gap; the package adds nothing to a supplier.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.1, Lean `placewise_choice` against the library's `Menu` | normalisation at ℚ(i): places above 5, 3, 2; a real place of ℚ(√2) | library weight = e·f/[K:ℚ] = 1/2, 1, 1 and its finite absolute value is p^(−ord/e); `normAbs` = p^(−f·ord/[K:ℚ]) = that value to the power n_v; real place: n = 1/2, `normAbs`(1+√2) = 2.414^(1/2) = 1.554 ≤ e^(1/2) = 1.649 iff 2.414 ≤ e | β_v = n_v·a_v is the library's rate; Σᶠ β is its mean | none |
| 3.1 constants and units | ζ = 1, h = 16; S one point, all Y_v = 0 | ln #X ≤ 2 so #X ≤ 7 (e² = 7.389); Σβ ≤ −8; product formula would give 0 ≤ −8, so T = 0 and H = −∞; bits: 3·ln 4 = 4.159 nats = 6 bits | 16, 1/8, 10, 1/2, 300 as in `Menu`; conclusion (p + 300(V₁+1)/ζ)/ln 2 | none |
| 1.1 joint convexity | wire, x_a − x_b = (1, 0), y_a − y_b = (0, 1), t = 1/2; t = 0 | 0.707 ≤ 1; at t = 0, W({x_i, z_i}) = 0 and the claim is F(z) ≤ F(x) | matches `real_between` (hypothesis on the support legs, t ∈ [0, 1]) | none |
| 2.1 | T = 3 over ℚ, s = {3}; rates (α′, γ′) below (α, γ) | a₃ ≥ −1.585 and a₃ + 1.585 ≥ 0; a failure at T at rates (α′, γ′) is one at T^⊗m at rates (mα′, mγ′), so any fixed positive rates are equivalent over all T | holds; the library's proof uses only nonnegativity of the width (no homogeneity, no plane) | none |
| 2.2 | 30 over ℚ; wire of length 3, q = 4 | −4.907 + 4.907 = 0; UP_ℂ = 6 = H | the library applies its upper-price hypothesis only to integer relay kernels (Envelope/Relay.lean, `relay_le`), so the weaker hypothesis on integer tensors suffices | none |
| 2.3 | ℚ ⊂ ℚ(i) above 5, 3, 2 | Σ n_w = 1/2 + 1/2, 1, 1; n_v·max ≥ Σ n_w·(P_w − H) | holds | none |
| 3.2 one-sided prices | {T = 0 or b ≥ 0}; {T = 0 or b ≥ 1}; the price of a geometric H | first: all six axioms hold (sum: b + V₁·ln m ≥ 0); second: scalar 1 not affordable at 0, wire with a = b needs 0; H: midpoint from 1.1 at t = 1/2 | the axioms equal `UpperPrice` (its finite products follow from binary ones and the unit); `HasMid` as stated | none |
| 3.3 residue recovery | w = 2, D = 2, p = 101, q = 100; t = 4 and t = 1; D = 0 | −4·ln 101 + 2·ln 10⁴ = −18.461 + 18.421 < 0; at t = 1: +13.806; D = 0, #X ≥ 2: size condition never holds; constants: c + 2·ln 2 + 1 = c + 2.386 | (mid), (reduce), (recover) are the three fields of `Recovers` | N01 |
| 4.1 minimax lemma | Ω = {1, 2}, 𝒮 = ℕ·(1, −1); with (−1, −1) added; Ω = ∅ | point mass at 1 gives n ≥ 0, at 2 gives −n; sup(−1, −1) = −1 < 0; sup over ∅ is −∞; route: p(0) = 0, M(1) ≤ 1 and M(−1) ≤ −1 | holds | none |
| 4.2 Gauss extension | T = X^d·U; T = U + X·U′ | P(T) = P(U) − d·w, equality in the bound with N = 1; N = 2 gives P(U) ≤ P(T) + V₁·ln 2 | matches `Good.lower`; value group dense forces A infinite | C02 |
| 4.3 mean formula | one point, K = ℚ, T = 30, V = {2, 3, 5} | left side t·ln 30, right side t·c with c ≥ ln 30 | the product formula; matches `Core.pf` with the mean of M over embeddings | C02 |
| 5.1 transitivity | orders of magnitude in step 2 | error 2^(εn/2)·d_Y^n·2^(|J|Cn)·2^(−c′n) ≤ 2^(−(c+1)n) for ε ≤ 2; two errors sum to 2^(−cn); Gaussian part in 2^((c′−|J|C)n)·ℤ[i] ⊆ 2^(cn)·ℤ[i]; 2^(εn) terms; step 4: z·u·m^k = z + (2^(kb)z)·2^(cn)·t | holds; ATG Lemma 5.2 (p. 12) states the semiring preorder | none |
| 5.3 crossing rule | cut functional A = {1, 2}; counts in (a) and (b) | sums 2, 0, 2; (a): 2^(εm)(k+1)^m ≤ 2^(km/(2D)), heights 4Cm ≤ ⌈4C/k⌉·km, cm ≥ 2Akm ≥ Aw; (b): K₀^r·(2(k+1))^(mr) ≤ 2^(kmr/D) | holds | C03 |
| 5.2 duality, Lean | I₂ against ⟨1⟩; ℕ with + and max | flattening rank 1 > 0; tropical prices λx, x = 3, y = 2: no c with 3 + c ≤ 2 + c and λ = 1 gives 2 ≤ 3 | consistent in both directions | none |
| 6.1, 6.2(a), Lean | ℓ¹ and Euclidean unit square, t = 1, u = 2, δ = 0; negation of `IsTreeLike` | ℓ¹: 6 > 5.236; Euclidean: 4.243 ≤ 5.236; the sweep of the Check (t, u ∈ {1/2, 1, 2}, 39 values of δ, all p, p′, m, m′) gives least slack 0.2929 for the Euclidean square and −1.1716 for ℓ¹; `¬ IsTreeLike d` is the library's `NonTree d` after renaming | `IsWireMetricClass` has the six fields of `Family`; (b) holds for every finite-dimensional E as the library's inner `extend` is stated | none |
| 7.1 grid | R = 1, …, 6 | unknowns 2R² + 2R − 1 = 3, 11, 23, 39, 59, 83; equations 3R² = 3, …, 108; difference equations on the connected adjacency graph of the triangles have rank (number of triangles) − 1, the number of unknowns | full column rank over every field | none |
| 7.2 robust bound | w = 0; u = v = 1, g = ℓ = 1, q = 2, n = 1, 2 | v ≥ 1 forced, 1 not within 2^(−n) of {0} ∪ {|x| ≥ 2}; n = 2: rank ≥ (8 − 0.361)/4 = 1.91 against ≤ 1; n = 1: 0.64 against ≤ 1 | matches `RobustPrice` (the library's upper-price predicate holds at the zero tensor for every budget, hence "or Z = 0") | none |
| 8.1, Lean `CrossingRule` | D = 1; nearness | 2^w exact terms; two 1/4-nearnesses give 1/2, and min over z of the distance from 1 to 2z is 1 | consistent | none |
| 8.4 dual-test prices | rectangle 3 × 4 | sums 10, 8, 6; 8n + 7n/8 = 8.875n ≤ 9n; 22·18 = 396 < 400 | definitions equal `ShortEntry`, `Tests`, `AsymptoticSpan`, `AsymptoticOrder`, `IsPrice` | none |
| 9.1, Lean `HasHeightProperty` | one point, T = x; K ⊂ K(i) | Σ a_σ ≥ log₂ of the norm ≥ −b·[K:ℚ]; Σ_ρ = [L:K]·Σ_σ | matches `Height` with `DyadicNormBound` (odd multiplier) | none |
| 9.2 | failure of the obstruction fed to 9.1; W-tensor | a_τ = −α, b = 0, δ = γ: sum −α·[K:ℚ] < 0, second condition with E = T^⊗n, k = 0; norms 1.732, ≤ 2.415, error ≤ kn·ε·4^(kn) | holds; the library's `exists_price` and `prices` give (b) | none |
| 9.3 | unit square; three corners | V₁ = 2, d_Φ = half the distance, 1.414 > 1; V₁ = 1.707 | holds | none |

## Verified sound

- Elaboration: `lake env lean` on `packages/ArithmeticTensorPricesPartII/Suggested.lean`, run from the content repository, exits 0 with 15 warnings, all "declaration uses `sorry`". No `set_option`, no `lemma`, no sorried definition, no line over 100 characters, 756 lines, five imports of modules that exist at the pins.
- One-tactic probe on all 15 sorried theorems (`rfl`, `trivial`, `infer_instance`, `simp`, `simp_all` after `intros`, `constructor <;> simp_all`, `tauto`, `exact?`), on a scratch copy: none closes. No padding.
- `#check @name` for all 54 declarations on a scratch copy, elaborated once: the new theorem carries `[Field K] [NumberField K] [DecidableEq K]` and every hypothesis of 3.1; the six declarations that elaborate without a section hypothesis (`pad`, `moveSites`, `archNorm`, `HasArchObstruction` among them) do not use it.
- Headline theorems of the Summary against the Lean file: implications (2.1, 2.2, 2.3(a), 2.4(a)); wire geometry (6.1, 6.2(a)); duality and the crossing rule (5.2, 8.1, 8.2(a)); existence (9.1, 9.2(a) with 2.1, 2.2 and 3.1 for the clauses of 9.2(b), 9.3(b), 9.3(c)): all stated. Residue recovery, with joint convexity, subadditivity and the dual-test price on the plane, is named in the module docstring as not statable, for the reason that each needs tensors regrouped along a non-injective placement, which the pinned libraries lack.
- Library declarations opened at the pins: `TauCeti.GlobalNumberFields.Place`, `normAbs`, `normAbs_inl`, `normAbs_inr`, `finprod_normAbs_eq_one` (`TauCeti/NumberTheory/NumberField/Global/Places/Basic.lean`); `exists_extension_of_le_sublinear`, `riesz_extension`; `Polynomial.gaussNorm`, `gaussNorm_mul`, `gaussNorm_isAbsoluteValue`; `InnerProductSpace.ofNorm`; `TauCeti.CoordTensor.restrictLE`, `tensorRank`; `Matrix.kroneckerPi`; `TauCeti.intrinsicVolume`; `TauCeti.softMaximum`; `TauCeti.IsCATZeroSpace`; `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`; `TauCeti.asymptoticSpectrum`. Tau Ceti's `AddMonoidAlgebra.gaussNorm` (`TauCeti/Algebra/MonoidAlgebra/GaussNorm.lean`) is the Gauss norm of radius one only, so it does not replace the weighted norm of step 1 of 4.2.
- Sources, the seeded sample, each read at its locator: 1.1 (`Price.real_between`); 2.1 (`archOnly_height`, `ArchOnly`, `ColdPrice.height`); 2.2 (`Envelope.thermalize`, with `relay_le`); 2.3 (`ProductFormulaAt.from_subfield`, `ProductFormulaAt.exists_reduction`); 3.2 (`UpperPrice`, `HasMid`); 4.2 (`Good`, `Extending`, `exists_extending`); 4.3 (`Core`, `exists_core`, `core_of_prices`; ACT Theorem A.1 (3), p. 6); 5.1 (ATG Definition 5.1 and Lemma 5.2, p. 12); 5.3 (`assemblyStepBlock`, `Square.nonTree`); 6.2 (`Family`, `Constraint`, `MetricResults`, `MetricResults.assemblyStep`, `extend`); 7.2 (`BlockDiscount`, `BlockObstruction`, `RobustPrice`; ATG Theorem 8.1, p. 27); 8.4 (TensorPrice/Basic.lean definitions; `AsymptoticOrder.of_iterates`; FritzVS2 Theorem 2.4, p. 10); 9.1 (`HeightObstruction`, `Height`, `DyadicNormBound`; ACT Lemma A.6, p. 12); 9.2 (`exists_of_heightObstruction`, `HeightPrice.exists_price`, `ABC.Cost.prices`, `recovery_of_productFormulaAt`); 9.3 (OAI26 Theorems 1.1, p. 2, and 1.2, p. 3). Also 1.3 (`exists_residue`) and 3.1, 3.3 for the repairs. No section rests on a locator the author flagged as unverified.
- Checks recomputed: all Checks of 1.1–1.3, 2.1–2.3, 3.1–3.3, 4.1–4.3, 5.1–5.4, 6.1, 7.1, 7.2, 8.1, 8.3, 8.4, 9.0–9.3; each is true and each separates a wrong variant (values in the table).
- Process residue: no pull-request number, date, hand-off note or machine path in the README or the Lean file.
- Duplication by object: searches of the roadmaps on main and at the open heads for Kirszbraun extension, Busemann convexity, the four-point condition, Vergleichsstellensätze, crossing inequality, dual-test, one-sided, tangent and residue prices, Gauss extensions, means, trajectory and modular functionals, placewise choice and hypergraph tensors found no second owner. SpectralPointsOfPlacedTensors lists convexity along segments, the shifted crossing decomposition and the tensor-free metric theorem as owned by no roadmap; ArithmeticTensorPrices on main lists ten topics as treated here, and the Scope section answers each with a section.

Downstream use: one geometric price over a number field with all arithmetic predicates (9.2(b)), 8 clauses: geometric price → ArithmeticTensorPrices 8.5, `IsGeometricPrice`; obstruction → ArithmeticTensorPrices 11.1, `HasArchObstruction`, 9.2(a); height inequality → 2.1, `HeightInequality`; H ≤ UP_ℂ and H ≤ UP_K → SpectralPointsOfPlacedTensors 6.1, `upperPrice`, 9.2(a); product formula → ArithmeticTensorPrices 12.1, 2.2, `ProductFormulaAt`; placewise choice → 3.1, `IsGeometricPrice.placewise_choice`; residue recovery → 3.2, 3.3, not statable (docstring).

Downstream use: failure of the two-error crossing rule (8.1), 5 clauses: X_w → SpectralPointsOfPlacedTensors 9.1, `crossingTensor`; square terms and load → ArithmeticTensorPrices 5.1, `squareTensor`; height C → 5.1; (Aw)-closeness → ArithmeticTensorPrices 3.1, `IsPClose`; quantifier order → `CrossingRule`.

Downstream use: the tensor-free metric theorem (6.2(a)), 4 clauses: the class → `IsWireMetricClass`; the two laws → 6.1, `IsBusemannConvex`, `SatisfiesCrossingInequality`; four-point condition → SpectralPointsOfPlacedTensors 9.2, `IsTreeLike`; the plane → Mathlib `EuclideanSpace`.

Overlap check: read ArithmeticTensorPrices (main), SpectralPointsOfPlacedTensors (open), BilinearComplexityAndBorderRank, AsymptoticSpectra, CATZeroSpaces; nothing shared.

Source independence: 15 passages compared with 4 sources (OAI26lib module headers and docstrings of Joint/Split, Height/Obstruction, Envelope/Relay, Residue, HeightPrice/Spec, Cost/UpperDefs, Gauss/Lift, WireGeometry/Defs, Robust/BlockSpec, TensorPrice/Basic, ThermalPrice/Height; ATG Definition 5.1 and Lemma 5.2 with its proof; ACT Theorem A.1 and Lemma A.6; OAI26 Theorem 1.1), none shared beyond formulas, hypothesis lists and two-word terms; largest share OAI26lib, 34 of 35 locator lines; contents compared with OAI26lib's folders: independent (a library has no linear contents; its folder ExtendedRiemannHypothesis/Price is spread over Layers 1, 2 and 9, Layer 8 draws on four folders, and the needs lines 1.1 → 1.3 → 2.3, 2.1 → 3.1, 2.4 and 4.2 → 4.3, 5–7 → 8 → 9.0 → 9.1 → 9.2 force the order).

Research link: Layers 8 and 9 state, in the form the accompanying formal library proves, the existence results claimed in the OpenAI 2026 preprints (ACT Theorem A.1, OAI26 Theorems 1.1 and 1.2); 5.2 has the shape of Fritz's Vergleichsstellensatz (2021); the setting is Strassen's asymptotic spectrum. Rests on the README's Conventions and the sources read.

## Not verifiable

- The proofs inside the formal library were not re-checked: statements, module headers and, for 2.1, 2.2 and 5.3, the places where a hypothesis is used were read. The inputs (a)–(e) of 8.1 and their definitions were not compared with the Diagonal modules again in this round.
- OAI26lib Beal/Gauss/System.lean (the carrier of 4.3: the spaces Ω, the means and the absolute values) was not among the texts available, so the clauses "trivial on A" and "equal the t-th power of the v-adic absolute value on K" of 4.3 were read against the route only.
- The exponent 413 of step 4 of 8.4 and the constant 10⁶ of 8.3(b) were compared with the library's statements in the first round and not recomputed.
- Ownership against open work was checked through the search over the open roadmap pull requests and the roadmaps on main; the list of board packages under review named none besides this one.

Automatic checks set aside as false positives: seven names reported as found nowhere are this roadmap's own theorems and definitions, declared in `Suggested.lean`; six declarations reported as having lost a section hypothesis do not use it.

## Source issues

- none

## For the human reviewers

- **Scope.** Every main source is unrefereed: OAI26lib, a machine-written Lean library, carries 34 of 35 locator lines; ATG, ACT and OAI26 are 2026 preprints; no refereed text states the headline theorems. FritzVS2 is a lead for 5.2 only.
- **Scope.** SpectralPointsOfPlacedTensors (Scope and ownership) says an extension stating the wire laws and the tensor-free metric theorem "is a Part II of this roadmap"; here they are Layer 6 of this roadmap, which says so in its own Scope section.
- **Licence.** `IsBusemannConvex`, `SatisfiesCrossingInequality`, `IsWireMetricClass`, `IsWireMetricClass.dist_mem` and `HasHeightProperty` agree in statement with `WireLaws`, `Family`, `MetricResults.plane` (openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/WireGeometry/Defs.lean) and `Height` (Schanuel/ThermalPrice/Height.lean); the README records the library as Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c5ce69239af36543ea5a372144a002b84b77a1cf", "job": "REV-PKG-ArithmeticTensorPricesPartII~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
