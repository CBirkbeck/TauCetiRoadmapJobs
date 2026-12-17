<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37120#issuecomment-7799459546 -->
Review (claude) of fb8a477

Verdict: needs_changes

**Source independence:** 12 passages compared with 4 sources (OAI26lib module headers and statements of Height/Obstruction, Tangent, Residue, HeightPrice/Spec, WireGeometry/Defs, Dual/Spec, Cost/UpperDefs, ThermalPrice/Height; ACT Theorem A.1 and Lemma A.6; ATG Lemma 5.2; OAI26 Theorem 1.1), none shared beyond formulas and hypothesis lists; largest share OAI26lib, 35 of 35 locator lines (8 of them also name a manuscript); contents compared with OAI26lib's folders: independent (the library has no linear table of contents; its folder ExtendedRiemannHypothesis/Price is spread over Layers 1, 2 and 9, Layer 8 draws on five folders, and the layer order is forced by the needs lines 2.1 → 3.1, 2.3 and 2.4 → 4.3, 5–7 → 8, 8.4 → 9.0 → 9.1 → 9.2).

**Research link:** Layers 8 and 9 state the existence results claimed in the OpenAI 2026 preprints (ACT Theorem A.1, OAI26 Theorems 1.1 and 1.2) in the form their formal library proves; 5.2 has the shape of Fritz's Vergleichsstellensatz (2021); the setting is Strassen's asymptotic spectrum through AsymptoticSpectra. Rests on the README's Conventions and the sources read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Placewise choice is a clause of the headline existence statement and is statable at the pins, but the Lean file does not state it and the README says the remaining clauses are all covered

   The fourth headline of the Summary gives one geometric price over every number field with seven properties, among them placewise choice (3.1) and residue recovery (3.3). The module docstring of `Suggested.lean` explains why residue recovery cannot be written (the midpoint placement merges legs at one site) and then lists "the statable parts of README 9.2(b)" as the obstruction, the height inequality, the upper-price bound and the product formula. The Conventions paragraph "Formal statements" of the README says the same ("9.2(b) as a whole, whose other clauses are the Lean statements of 2.1, 2.2 and 9.2(a)"). Placewise choice is a further clause, and neither text mentions it. A reader of the Lean file therefore takes the acceptance test of the existence headline to be complete up to residue recovery, while the one quantitative clause with constants (16, 1/8, 10, 1/2, 300) is tested nowhere.

   It is statable. Statement 3.1 speaks of one tensor T with its legs at the points of a finite set S, the tensors Y_v of the same format, absolute values at all places and V₁(S); no placement merges legs. The following elaborates against the package's own definitions and imports, with `sorry` as the only warning, with rates β_v = n_v·a_v as in `HeightInequality` and budgets converted from nats to bits:

   ```lean
   theorem placewise {K : Type*} [Field K] [NumberField K] [DecidableEq K]
       {H : (S : Finset (EuclideanSpace ℝ (Fin 2))) → CoordTensor K S → WithBot ℝ} (hH : IsGeometricPrice H)
       (hobs : ∀ (S : Finset (EuclideanSpace ℝ (Fin 2))) (T : CoordTensor K S), IsNonzero T →
         (∀ x, IsIntegral ℤ (T.coeff x)) →
           HasArchObstruction H S T (Real.logb 2 (Real.exp 1)) (Real.logb 2 (Real.exp 1)))
       (S : Finset (EuclideanSpace ℝ (Fin 2))) (hS : S.Nonempty) (T : CoordTensor K S) (ζ h p : ℝ)
       (β : GlobalNumberFields.Place K → ℝ) (hβ : (Function.support β).Finite) (hζ : 0 < ζ) (hζ' : ζ ≤ 1)
       (hh : 16 ≤ ζ * h) (hX : Real.log (∏ s, T.dim s) ≤ ζ * h / 8) (hmean : ∑ᶠ v, β v ≤ -(ζ * h) / 2)
       (hfin : ∀ (v : HeightOneSpectrum (𝓞 K)) x, GlobalNumberFields.normAbs (Sum.inl v) (T.coeff x) ≤ 1)
       (hinf : ∀ (w : InfinitePlace K) x, w (T.coeff x) ≤ Real.exp (10 * h))
       (hY : ∀ v, ∃ Y : (∀ s, Fin (T.dim s)) → K, H S ⟨T.dim, Y⟩ ≤ ((p / Real.log 2 : ℝ) : WithBot ℝ) ∧
         ∀ x, GlobalNumberFields.normAbs v (T.coeff x - Y x) ≤ Real.exp (β v)) :
       H S T ≤ (((p + 300 * (firstIntrinsicVolume S + 1) / ζ) / Real.log 2 : ℝ) : WithBot ℝ)
   ```

   The smallest change: state 3.1 in `Suggested.lean` in this form (the author will want to check the normalisation of the rates at the infinite places against the library's statement, OAI26lib ABC/HeightPrice/Spec.lean, `Menu`), add its name to the "Lean:" sentence of 3.1 and to the list in the docstring, and correct the two sentences that enumerate the clauses of 9.2(b) so that they name placewise choice as stated and residue recovery as the one clause that is not.

**Summary.** The package needs one change before it is accepted: placewise choice, a clause of the fourth headline of the Summary, can be stated at the pins with the definitions the Lean file already has, and it is neither stated there nor named as not statable. Everything else that was checked holds: the Lean file elaborates with `sorry` as its only warning, no sorried theorem closes under the one-tactic probe, the restated supplier definitions agree with the suppliers' own files, and the fifteen sampled sections match the formal library at their locators. There is one small correction and there are two format notes, none blocking.

## C01 — The route detail of 1.3 places the descent step in the wrong module

The last line of the route of 1.3 says that the formal library "also proves the descent of step 3 in Residue.lean". That module holds a single theorem, the reduction inequality used in 2.3(b) (OAI26lib, ExtendedRiemannHypothesis/Price/Residue.lean line 32, `ProductFormulaAt.exists_reduction`), and its header sends the reader to the tangent module for the construction. The descent, that the limit depends only on the reduction of the tensor, is `tangent_congr` in ExtendedRiemannHypothesis/Price/Tangent.lean (line 197), with `tangent_sum` (line 148) for the soft-maximum bound it passes to the limit. An implementer who opens Residue.lean for step 3 finds nothing. Name Tangent.lean there; the locator of the statement, which cites both modules, is right as it stands.

## N01 — Thirteen definitions of the Lean file are named nowhere in the README

`IsNonzero`, `softMax`, `IsIntegralRestriction`, `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice` (on its own), `IsPClose`, `IsDyadic`, `IsDyadicOfHeight`, `HasExactSupply`, `HasShortSupply`, `archNorm` and `arch` are covered only by the sentence that supplier definitions "are restated in the Lean file under their names there". A list of those names in that sentence would let a reader match the two files.

## N02 — A process remark in the list of downstream consumers

"(nothing is edited there)" under "Existing roadmaps that could cite this one" describes what a change does, not the mathematics; the list reads the same without it.

## Questions for the author

- Step 2 of the route of 8.4 names `AsymptoticOrder.of_iterates` beside `Menu.compare_of_unit`. The second is in Schanuel/TensorPrice/Menu.lean (line 342) and calls the first (line 346), but I did not find the module that declares the first among the texts of the library I could read. Which module is it? If it is Schanuel/TensorPrice/Basic.lean or Labels.lean, the locator line already covers it.

## Supplier citations

Resolved against ArithmeticTensorPrices and SpectralPointsOfPlacedTensors at the heads of their open pull requests (both add a new roadmap folder), AsymptoticSpectra, CATZeroSpaces and SubspaceTheorem on main under `TauCetiRoadmap/`, and GlobalNumberFields on main under `Completed/`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices 8.1–8.4, 9.1, 9.2 | yes | yes | soft maxima, local prices at a width function, sum bound 9.2(a), moving leg 9.2(c) |
| 1.1 | SpectralPointsOfPlacedTensors 1.2, 1.4 | yes | yes | wires, restriction calculus |
| 1.2 | ArithmeticTensorPrices 8.5, 9.1, 9.2(c) | yes | yes | geometric prices, entry bound, moving leg |
| 1.3 | ArithmeticTensorPrices 8.1, 8.3–8.5, 9.1, 9.2 | yes | yes | scaling law of soft_w, entry bound, sum bound |
| 2.1 | ArithmeticTensorPrices 2.1, 2.3, 2.5, 8.1, 9.1, 9.2(a), 11.1 | yes | yes | 2.3 small scalars, 2.5 covering by adelic balls, 11.1 both predicates with "for every n" and "infinitely many n" |
| 2.2 | SpectralPointsOfPlacedTensors 6.1–6.4 | yes | yes | supplies, upper price, (R10) in 6.4 |
| 2.2 | ArithmeticTensorPrices 8.3–8.5, 9.2, 11.1, 12.1 | yes | yes | samples and product formula as in 12.1 |
| 2.3 | ArithmeticTensorPrices 2.1, 2.2, 12.1 | yes | yes | 2.2 independence of arch of the field |
| 2.3 | SubspaceTheorem 0.1 | yes | yes | absolute values above a finite place |
| 2.3 | GlobalNumberFields Layer 0 | yes | yes | functoriality under finite extensions with local degrees |
| 2.4 | ArithmeticTensorPrices 8.3–8.5, 9.1, 9.3(a), 12.1 | yes | yes | 9.3(a) is 0 ≤ F(T) ≤ W(S)·log₂ R_S(T) |
| 2.4 | AsymptoticSpectra 3.1 | yes | yes | tensor rank |
| 3.1 | ArithmeticTensorPrices 2.1–2.5, 9.2, 11.1 | yes | yes | |
| 3.2 | ArithmeticTensorPrices 8.5, 9.2 | yes | yes | |
| 3.2 | SpectralPointsOfPlacedTensors 1.2, 1.4 | yes | yes | |
| 3.3 | ArithmeticTensorPrices 8.3, 9.1, 9.2, 12.1, 12.3 | yes | yes | 12.3 counts places without a close sample, at one tensor |
| 4.2 | ArithmeticTensorPrices 8.1, 8.3, 8.4, 9.2 | yes | yes | |
| 4.3 | ArithmeticTensorPrices 2.1, 2.2, 8.3, 8.4, 9.2, 12.1 | yes | yes | |
| 5.1 | ArithmeticTensorPrices 3.1, 4.1, 4.2 | yes | yes | 4.2 gives the flattening-rank bound used for Y = 0 |
| 5.1 | SpectralPointsOfPlacedTensors 1.4 | yes | yes | |
| 5.2 | ArithmeticTensorPrices 3.1, 4.1, 4.2 | yes | yes | modular prices are prices over ℚ monotone for ⪯₂ on 0/1 tensors |
| 5.2 | SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1 | yes | yes | |
| 5.3 | SpectralPointsOfPlacedTensors 2.2, 4.3, 9.1, 9.2 | yes | yes | 2.2 gives the constant K₀ |
| 5.3 | ArithmeticTensorPrices 4.1, 4.2, 5.1–5.3 | yes | yes | 5.3(c) exact rational resolutions give the rule |
| 5.3 | AsymptoticSpectra 1.2, 3.1 | yes | yes | |
| 5.4 | ArithmeticTensorPrices 3.1, 4.1, 5.1 | yes | yes | |
| 5.4 | SpectralPointsOfPlacedTensors 1.2, 1.4, 9.1 | yes | yes | |
| 6.1 | SpectralPointsOfPlacedTensors 1.2, 1.4, 4.1–4.4, 5.1 | yes | yes | prices are defined for at least two parties (4.1), as the Lean hypothesis says |
| 6.2 | CATZeroSpaces 1.1, 2.1, 6.2 | yes | yes | CN inequality, Busemann convexity, normed CAT(0) spaces |
| 7.1 | SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1–6.5 | yes | yes | 6.5 half-perimeter widths |
| 7.1 | ArithmeticTensorPrices 3.1 | yes | yes | |
| 7.2 | SpectralPointsOfPlacedTensors 6.1 | yes | yes | |
| 7.2 | ArithmeticTensorPrices 3.1, 3.3, 6.1, 6.2, 7.1–7.3 | yes | yes | 3.3(a) is the rank bound of the Check; 7.3 the table criterion |
| 8.1 | ArithmeticTensorPrices 3.1, 5.1–5.3 | yes | yes | 5.1 states the rule with the quantifiers negated here; 5.2(a) is the Check |
| 8.1 | SpectralPointsOfPlacedTensors 9.1 | yes | yes | |
| 8.2 | ArithmeticTensorPrices 7.1–7.3 | yes | yes | |
| 8.2 | SpectralPointsOfPlacedTensors 6.1 | yes | yes | |
| 8.3 | SpectralPointsOfPlacedTensors 3.1, 6.1 | yes | yes | span lemma for symmetric powers |
| 8.3 | ArithmeticTensorPrices 1.1–1.5 | yes | yes | 1.5 mesh separation |
| 8.4 | ArithmeticTensorPrices 1.1–1.5, 3.1 | yes | yes | |
| 8.4 | SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 8.1 | yes | yes | |
| 9.0 | ArithmeticTensorPrices 2.1–2.5, 8.1, 8.3–8.5 | yes | yes | |
| 9.0 | SpectralPointsOfPlacedTensors 1.2, 1.4, 6.1, 8.1 | yes | yes | |
| 9.1 | ArithmeticTensorPrices 2.1, 8.5 | yes | yes | |
| 9.2 | ArithmeticTensorPrices 8.5, 9.2, 11.1 | yes | yes | |
| 9.3 | SpectralPointsOfPlacedTensors 2.2, 4.1–4.4, 5.1, 9.2 | yes | yes | 9.2 is the four-point criterion |
| 9.3 | ArithmeticTensorPrices 9.3 | yes | yes | (b)–(d): price system of a geometric price, no cheap resolutions |

Dependency check, as run: `depcheck: 40 roadmaps, 151 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line. The merge order lists SpectralPointsOfPlacedTensors, ArithmeticTensorPrices and this roadmap consecutively, in that order. No supplier gap, and the package adds nothing to a supplier.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 joint convexity | wire with x_a − x_b = (−1, 0), y_a − y_b = (0, −1), t = 1/2; t = 0 | left ‖(−1/2, −1/2)‖ = 0.707, right 1/2 + 1/2 = 1; at t = 0 the hypothesis gives W({x_i, z_i}) = 0 and the claim is the moving-leg bound at cost 0 | holds | none |
| 1.2(a), Lean `IsLocalPrice.map_addRight` | cut width across p₁ < 0 (not a norm): a = (−1, 0), b = (1, 0), c = (2, 0) | value g before, 0 after: the hypothesis W{a, b} = ‖a − b‖ is what excludes it (cut width gives g ≠ 2) | holds; translation is injective, so the grouped encoding states it | none |
| 1.3 tangent price | A = ℚ, v = 3-adic, T = diag(1, 3), diag(1, 4), scalar 3 with j onto 𝔽₂ | rates log₂(1 + 3^(−1/a)) = 0.415, 0.152, 0.0177 at a = 1, 1/2, 1/4, limit 0 = log₂ rank diag(1, 0); diag(1, 4): rate 1; scalar 3: −1.585/a → −∞ with j(3) ≠ 0 | holds; hypothesis on j needed | none |
| 2.1, Lean `HeightInequality` at bound 0 | K = ℚ, T = 3 at one site, s = {3}; s = ∅; X empty | only Z = 0 qualifies, needs a₃ ≥ −1.585, conclusion a₃ + 1.585 ≥ 0 with equality at threshold; s = ∅: 0 ≤ arch(T) = log₂‖T‖ ≥ log₂|N(x)|/[K:ℚ] ≥ 0 for integral T | holds | none |
| Lean `HasArchObstruction` | k = 0; one site, T = x a nonzero algebraic integer | k = 0: E = 1, Z = 0 always admitted; k ≥ 1: Z = 0 forced, needs ‖x^k‖_w ≤ 2^(−αk) at all w, but Π_w ‖x‖_w^(mult) ≥ ‖N(x)‖ ≥ 1 | obstruction holds at one site; not vacuous | none |
| 2.2 product formula | one point, K = ℚ, T = 30, s = {2, 3, 5}; wire E_ab(4), ‖a − b‖ = 3 | Σ log₂‖30‖_p = −4.907, arch = +4.907, sum 0; UP_ℂ = 3·log₂ 4 = 6 = H | holds with equality | none |
| Lean `localWeight` | ℚ(i) at the places above 2, 3, 5 | normAbs is the [K:ℚ]-th root of the normalised absolute value; −log_p normAbs(p) = e·f/2 = 1, 1, 1/2; sums over each prime 1 | equals n_v | none |
| 2.3 subfields | ℚ ⊂ ℚ(i), v = 5 | two places with n_w = 1/2; keeping the place with larger P_w − H: 1·max ≥ ½·t₁ + ½·t₂ | holds | none |
| 2.4 limits | label Δ_S(q) on three points | tensor rank q, bound V₁(S)·log₂ q attained | compactness bound correct | none |
| 3.1 placewise choice | ζ = 1, h = 16; one point with all Y_v = 0 | #X ≤ e² = 7.39, so ≤ 7; rates sum ≤ −8; product formula gives 0 ≤ Σ n_v·a_v ≤ −8, impossible, so T = 0 | holds; matches the library's `Menu` constants 16, 1/8, 10, 1/2, 300 | R01: state it in Lean |
| 5.2 duality, Lean | J of two parties, X = I₂, Y = ⟨1⟩ and the reverse | flattening rank functional: 1 > 0, so I₂ not below ⟨1⟩; reverse: φ(⟨1⟩) = 0 by additivity, ≤ φ(I₂) by monotonicity | both directions consistent | none |
| 5.4 trajectory functionals | insertion with d = 2, t = 1/4; sum constant on d(a,b) = 1, d(a,c) = d(b,c) = 2 | 1/2 + 3/2 = 2; r on the wire a–∗ is (1 − t)·0 + t·d(a, b); constants 3, 3, 4 | holds | none |
| 6.1 wire laws, Lean | ℓ¹ and Euclidean unit square, t = 1, u = 2, δ = 0; sweep t, u ∈ {1/2, 1, 2}, 39 values of δ, all p, p′, m, m′; a = b | ℓ¹: left 6, both bounds 5.236; Euclidean: left 4.243, bounds 5.236; least Euclidean slack 0.2929 (recomputed); H(label {a} 2) = 0 since it and ⟨1⟩ restrict to each other | holds; ℓ¹ excluded | none |
| 6.2(a), Lean `IsTreeLike`, `IsWireMetricClass` | three coinciding points; rectangle 3 × 4 | with x = y the condition is the triangle inequality; rectangle sums 10, 8, 6 | four-point condition is the standard one; violation needs four distinct points | none |
| 8.1, Lean `CrossingRule` | A = 0; A ≥ 1 with no terms; D = 1 | 0-closeness always holds (distance to ℤ[i] ≤ 0.707 ≤ 1); 1 is not P-close to 0 for P ≥ 1 (‖1 − 2^P g‖ ≥ 1); D = 1 holds with 2^w terms, C = 1 | negation needs A ≥ 1, D ≥ 2: consistent with "there are A, D" | none |
| 8.2 non-tree functional | three points; unit square | tripod on three points; 2.828 > 2 | holds | none |
| 8.3(b) multiplicity | g = d = 1, θ = 1.5·10⁻⁶; B = 100, h = g | 3·10⁻⁶ + 400·0.0012247 = 0.4899 ≤ 0.5; bound 2^(10⁸·n) | matches `Multiplicity.exists_sep` | none |
| 8.4 dual-test prices | rectangle; margins of step 4 | 8n + 7n/8 = 8.875n ≤ 9n; 22·18 = 396 < 400 | holds | none |
| 9.0 profiles | corners (0,0), (1,0), (0,1); wire at 2x + 3y | V₁ = 1.707 between 1.414 and 2; ‖(2, 3)‖ = 3.606 ≤ 5 | holds | none |
| 9.1, Lean `HasHeightProperty` | one point, T = x; b ≥ 0 and b < 0; K ⊂ K(i) | E = x^n forced; b ≥ 0: k = 0, Σ a_τ ≥ log₂‖N(x)‖ ≥ 0; b < 0: 2-adic valuation gives log₂‖N(x)‖ ≥ −b·[K:ℚ]; so Σ(a_τ + b) ≥ 0; over K(i): Σ_ρ = [L:K]·Σ_σ | property non-vacuous and true at one point; the reduction to fields containing i is correct; "odd d" form of 2-integrality correct (norm of the denominator ideal) | none |
| 9.2(a), Lean | failure of the obstruction at (α, γ) fed to 9.1 with a_τ = −α, b = 0, δ = γ; W-tensor | Σ(a_τ + b) = −α·[K:ℚ] < 0; second condition with E = T^⊗n, k = 0; ‖V‖ = 1.732, ‖U_ε‖ ≤ 2.415, error ≤ kn·ε·4^(kn) | holds | none |
| Lean `upperPrice` | T at one site; T on two sites | empty supply gives 0; every nonzero T is a restriction of a star of wires, so the infimum is over a nonempty set | no junk value enters 2.2 or 9.2(a) | none |
| 9.3(b), Lean `firstIntrinsicVolume`, `PriceSystem.sharedBitPrice` | S empty, one point (zero and nonzero), two points | span of dimension 0 or 1: V₁ = 0 (j > d, or constant coefficient of 2X); segment in a plane: Steiner polynomial 2Lε + πε², coefficient 2L over ω₁ = 2 gives L | "for all S" is true including the degenerate sets | none |
| 9.3(c) | D = 1 | exact resolution with 2^w terms: cheap resolutions ask all D | consistent with 8.1 | none |

## Verified sound

- Elaboration: `lake env lean` on `packages/ArithmeticTensorPricesPartII/Suggested.lean` from the content repository gives 14 warnings, all "declaration uses `sorry`", no error. No `set_option`, no `lemma`, no sorried definition, no line over 100 characters, five imports, all of modules that exist at the pins.
- One-tactic probe on all 14 sorried theorems (`rfl`, `trivial`, `infer_instance`, `simp`, `simp_all` after `intros`, `constructor <;> simp_all`, `tauto`, and separately `exact?`): none closes. No padding found.
- `#check` comparison: the elaborated types of all 53 declarations were read against the README. Four definitions elaborate without a section hypothesis they do not need (`pad` and `moveSites` without the field structure, `archNorm` and `HasArchObstruction` without the number-field instance); no statement loses a hypothesis.
- The 16 definitions restated from ArithmeticTensorPrices and the 11 from SpectralPointsOfPlacedTensors (`IsNonzero` and `pad` are in both) have the same bodies as in those roadmaps' own Lean files at their open heads, compared mechanically; only binder lists and one bound-variable name (`IsPrice`) differ; `IsGeometricPrice`, `ProductFormulaAt`, `localWeight` and `CrossingRule`, which those files do not have, agree with ArithmeticTensorPrices 8.5, 12.1, Conventions and 5.1 as read.
- Library declarations opened at the pins: `exists_extension_of_le_sublinear`, `riesz_extension` (`Mathlib/Analysis/Convex/Cone/Extension.lean`), `InnerProductSpace.ofNorm`, `Ultrafilter`, `Polynomial.gaussNorm`, `Polynomial.gaussNorm_mul`, `Polynomial.gaussNorm_isAbsoluteValue` (`Mathlib/RingTheory/Polynomial/GaussNorm.lean`), `LinearEquiv.smulOfNeZero`, `ringChar`, `TauCeti.CoordTensor` with `restrictLE` and `tensorRank`, `Matrix.kroneckerPi`, `TauCeti.GlobalNumberFields.normAbs` (the [K:ℚ]-th root of the normalised absolute value, product formula `finprod_normAbs_eq_one`), `TauCeti.intrinsicVolume` (zero for j above the dimension; a Steiner interpolation otherwise), `TauCeti.softMaximum`, `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`, `TauCeti.asymptoticSpectrum`. The pinned Tau Ceti has no grouping of a coordinate tensor along a map of parties, as the docstring says.
- Sources, the seeded sample (15 sections), each against the formal library at the named module and declaration: 1.1 (`real_between`, hypotheses on the support legs and t ∈ [0, 1]); 1.3 (`exists_residue`, the three hypotheses on the two ring maps; see C01 for the route detail); 2.1 (`archOnly_height`, with gluing, stability and two amplifications as the route says); 2.2 (`thermalize`); 2.3 (`ProductFormulaAt.from_subfield`, `ProductFormulaAt.exists_reduction`); 2.4 (`LocalProductFormula.global`, `price_limit`, `cold_limit`, `ColdPrice.exists_pf`); 3.1 (`Menu`, every constant); 5.4 (`Traj`, `Tx`, `ray`, `IsPrice.extend_strict`, `IsPrice.site_extend`, `Stable.compare`, `stable_ray`, `closed_distOf`, `IsPrice.insert`, `Compatible.isCompact_price`, `extend_image`, `extend_move`); 6.1 (`WireLaws`, the crossing inequality term by term; `PriceGeometry`, `shifted`, `unbalanced`, `crossing`, `Landscape.split`, `couple`, `joint`, `asymptoticFactorizations`); 8.2 (`assemblyStepBlock`, `IsPrice.wireLaws`, `extend_plane`, `val_supply`, `val_tp`, `Basket.stable`, `budget_tx`, `delta_le`); 8.3 (`Multiplicity`, `exists_sep`: 100 ≤ B, 0 < g ≤ d, 1 ≤ d ≤ h, 0 ≤ θ ≤ 1/2, 2dθ + 400√θ ≤ g/2, exponent 10⁶·B·h/g·n); 8.4 (all names of the locator line); 9.0 (`Profile`, `overhead`, `Good`, `Tight`, `direct`, `Profile.Tight.overhead`, `Conic`, `Outline`, `Device`, `Good`, `Square`, `Amplification`, `PriceDefect`, `fence_of_no_discount`, `Finance`, `fence_square`, `fence_plane`, `height_of_fence`, `Height`); 9.1 (`HeightObstruction`, for fields containing i, as the Generality paragraph says; `DyadicNormBound` with an odd multiplier); 9.2 (`exists_of_heightObstruction`, `HeightPrice.exists_price`, `ABC.Cost.prices`).
- Manuscript locators read at their printed pages: ATG Lemma 5.2 (p. 12) and Theorem 8.1 (p. 27); ACT Theorem A.1 (p. 6) and Lemma A.6 (p. 12); OAI26 Theorems 1.1 (p. 2), 1.2 (p. 3), 3.1 and 4.3 as announced in Section 1.3 (pp. 3–4); FritzVS2 Theorem 2.4 (p. 10). All five cited works are in the manifest.
- Checks recomputed in full: all Checks of 1.1–1.3, 2.1–2.3, 3.1, 3.3, 5.3, 6.1, 7.1 (counts 3, 11, 23, 39, 59, 83 and 3R²), 7.2, 8.3, 8.4, 9.0–9.3.
- Headline theorems of the Summary against the Lean file: implications (2.1, 2.2, 2.3(a), 2.4(a)): stated; wire geometry (6.1, 6.2(a)): stated; duality and the crossing rule (5.2, 8.1, 8.2(a)): stated; existence (9.1, 9.2(a) with the consequences through 2.1 and 2.2, 9.3(b), 9.3(c)): stated, except placewise choice (R01) and residue recovery (named in the docstring as not statable, with the reason, which holds: the library's own form composes a layout with a midpoint placement and multiplies by a wire at sites that may carry legs).

Downstream use: one geometric price over a number field with all arithmetic predicates (9.2(b)), 8 clauses: geometric price → ArithmeticTensorPrices 8.5, `IsGeometricPrice`; obstruction at natural rates → ArithmeticTensorPrices 11.1 with Conventions "Rates", `HasArchObstruction`; height inequality → 11.1, 2.1, `HeightInequality`; H ≤ UP_ℂ, H ≤ UP_K → SpectralPointsOfPlacedTensors 6.1, `upperPrice`, Conventions; product formula at the identity → ArithmeticTensorPrices 12.1, 2.2, `ProductFormulaAt`; placewise choice → 3.1, no Lean statement (R01); residue recovery → 3.2, 3.3, not statable.

Downstream use: failure of the two-error crossing rule (8.1), 5 clauses: parties and X_w → SpectralPointsOfPlacedTensors 9.1, `crossingTensor`; square terms and load → ArithmeticTensorPrices 5.1, `squareTensor`; height C → 5.1; (Aw)-closeness → ArithmeticTensorPrices 3.1, `IsPClose`; quantifier order → 5.1, `CrossingRule`.

Downstream use: the tensor-free metric theorem (6.2(a)), 4 clauses: the class and its closure properties → 6.2, `IsWireMetricClass`; the two laws → 6.1, `IsBusemannConvex`, `SatisfiesCrossingInequality`; four-point condition → SpectralPointsOfPlacedTensors 9.2 (Conventions there), `IsTreeLike`; the Euclidean plane → Mathlib `EuclideanSpace`.
- Duplication by object: searches of the roadmaps on main and at the open heads for Kirszbraun extension, Busemann convexity, the four-point condition, Vergleichsstellensätze, crossing inequality, modular functionals, dual-test prices, trajectory functionals, one-sided prices, residue prices and Gauss extensions found no second owner. Busemann convexity of CAT(0) spaces is cited from CATZeroSpaces 2.1; the four-point condition for metric spaces is ContinuumRandomTrees 1.3, named under "Nearby objects"; the pinned Tau Ceti has the four-point inequality only inside statements on Λ-trees (`TauCeti.LambdaMetric.IsTree.four_point`), with no predicate on functions of pairs. SpectralPointsOfPlacedTensors lists convexity along segments, the shifted crossing decomposition and the tensor-free metric theorem as owned by no roadmap, and ArithmeticTensorPrices lists the ten topics it says this roadmap treats; the Scope section here answers each with a section.

Overlap check: read ArithmeticTensorPrices, SpectralPointsOfPlacedTensors, BilinearComplexityAndBorderRank, AsymptoticSpectra, CATZeroSpaces; nothing shared.

Source independence: 12 passages compared with 4 sources (OAI26lib module headers and statements of Height/Obstruction, Tangent, Residue, HeightPrice/Spec, WireGeometry/Defs, Dual/Spec, Cost/UpperDefs, ThermalPrice/Height; ACT Theorem A.1 and Lemma A.6; ATG Lemma 5.2; OAI26 Theorem 1.1), none shared beyond formulas and hypothesis lists; largest share OAI26lib, 35 of 35 locator lines (8 of them also name a manuscript); contents compared with OAI26lib's folders: independent (the library has no linear table of contents; its folder ExtendedRiemannHypothesis/Price is spread over Layers 1, 2 and 9, Layer 8 draws on five folders, and the layer order is forced by the needs lines 2.1 → 3.1, 2.3 and 2.4 → 4.3, 5–7 → 8, 8.4 → 9.0 → 9.1 → 9.2).

Research link: Layers 8 and 9 state the existence results claimed in the OpenAI 2026 preprints (ACT Theorem A.1, OAI26 Theorems 1.1 and 1.2) in the form their formal library proves; 5.2 has the shape of Fritz's Vergleichsstellensatz (2021); the setting is Strassen's asymptotic spectrum through AsymptoticSpectra. Rests on the README's Conventions and the sources read.

## Not verifiable

- The module that declares `AsymptoticOrder.of_iterates` (8.4, step 2) was not among the library texts available; see the question above.
- The proofs inside the formal library were not re-checked: statements and module headers were read, as the README itself says the library is machine-written and unrefereed. The five inputs (a)–(e) of 8.1 were compared with their modules in the design rounds and not again here (8.1 was outside this round's sample apart from its Lean statement).
- Ownership against open work was checked for the 390 roadmap pull requests the search tool indexes and for the roadmaps on main; the list of board packages under review named none besides this one.

Automatic checks set aside as false positives: six names reported as found nowhere are this roadmap's own theorems, declared in `Suggested.lean`; six declarations reported as having lost a section hypothesis do not use it.

## Source issues

- none

## For the human reviewers

- **Scope.** Every main source is unrefereed: OAI26lib (a machine-written Lean library) carries all 35 locator lines, and ATG, ACT and OAI26 are 2026 preprints; no refereed text states the headline theorems. FritzVS2 is only a lead for 5.2.
- **Licence.** `IsBusemannConvex`, `SatisfiesCrossingInequality`, `IsWireMetricClass` and `IsWireMetricClass.dist_mem` in `Suggested.lean` agree in statement and binder names with `WireLaws`, `Family` and `MetricResults.plane` of openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/WireGeometry/Defs.lean; `HasHeightProperty` with Schanuel/ThermalPrice/Height.lean. The README records the library as Apache-2.0.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "fb8a477264a2260b7023c994c3a9c8f13ad996ee", "job": "REV-PKG-ArithmeticTensorPricesPartII", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
