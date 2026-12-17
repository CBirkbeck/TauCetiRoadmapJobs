# Package report: PKG-ArithmeticTensorPrices

Files written:

- `packages/ArithmeticTensorPrices/README.md`
- `packages/ArithmeticTensorPrices/Suggested.lean`
- `packages/ArithmeticTensorPrices/metadata.toml`, with `topic = "math.NT"`. That is the topic of GeometryOfNumbersAndQuadraticArithmetic on main, the nearest number-theory supplier.
- `packages/ArithmeticTensorPrices/additions.json`, which is `{"additions": []}`. The accepted plan has `gaps: []`, the brief declares no supplier statements, and the package found no missing supplier statement.

Unchanged files:

- `design/plan.json`.
- `sources.toml`. The README cites exactly its six works: ATG, ACT, OAI26lib, Ban93, Weil1974 and Cassels1967. A scan of the README by section gives exactly the `cited_for` lists of the manifest. `sources check` reports 0 problems. Ban93, Weil1974 and Cassels1967 stay uncertified and are cited by locator only, as settled.

No `needs-references.toml` was written.

The README is the accepted design in package form. Every layer, every target (41 sections), every Check (41 **Checks.** blocks) and every Example of the design is kept, and the numbering is unchanged. One Check was added (12.2). The list items went from 298 in the design to 302. The edits:

- **Summary.** The product-formula headline is restated with per-place exponents and with the bound (1/2)·log₂ r for the height inequality. A sixth headline, *Cut prices*, states that the cut prices are local prices and have samples.
- **Conventions.** A new bullet, "Formal statements", gives the Lean conventions:
  - the grouped-form encoding;
  - `pad`, `IsNonzero`, `flatRank`, `IsIntegralRestriction`, `ofMatrix`, `archNorm` and `arch`;
  - the degree normalisation of `normAbs` (e = t/n_v, β_v = n_v·a_v);
  - how the radii of 2.5 are read;
  - which targets are not restated in Lean.
- **Lean names.** Each declaration of `Suggested.lean` is named at its section, in a closing "Lean:" sentence: 1.2, 2.5, 3.1, 3.3, 4.1, 4.2, 8.1, 8.2, 8.3, 8.4, 10.1, 10.2, 11.1, 11.2, 12.1 and 12.2.
- **2.5.** The hypothesis is also given with normalised radii (see corrections).
- **10.1.** The review notes C01 and C02 (see below).
- **11.1, 11.2, 11.3.** "The height inequality with the bound c" is defined, and 11.2(b) and 11.3 use the phrase.
- **12.2.** The statement allows exponents that vary with the place (see corrections).
- **Timeless wording.** "a planned continuation" and "planned for ArithmeticTensorPricesPartII" now read "continues this roadmap" and "treated in ArithmeticTensorPricesPartII".
- **Supplier contracts.** These Mathlib names were added:
  - `IsDedekindDomain.HeightOneSpectrum.adicCompletion`;
  - `NumberField.FinitePlace.norm_def`;
  - `NumberField.InfinitePlace.Completion`;
  - `NumberField.InfinitePlace.mult`;
  - `NumberField.discr`;
  - `npowRec`.

  These Tau Ceti names were added: `Matrix.kroneckerPi`, and the three declarations of C01/C02, recorded as compared and not used. In the AsymptoticSpectra contract, the name of the asymptotic-spectrum membership theorem is now written in prose. The gate's identifier rule reads a backticked `flatRank_…` name as this roadmap's own, because `Suggested.lean` declares `flatRank`.

## Headline theorems

Every headline is stated. None is unstatable.

| headline (README) | section | status | Lean name |
| --- | --- | --- | --- |
| Transference for subgroups | 1.2 | stated | `exists_mem_norm_sub_le_of_forall_dual` |
| Adelic covering | 2.5 | stated, with normalised radii | `exists_mem_closedBalls` |
| Ranks under two errors | 3.3(a) | stated | `le_rank_of_add_add_eq_one` |
| Modularity of flattening ranks | 4.2 | stated | `flatRank_le_of_dyadicLE` |
| Cut prices are local prices | 8.4 | stated | `isLocalPrice_cutPrice` |
| Forced values | 10.2(a) | stated | `IsLocalPrice.apply_ofMatrix` |
| Archimedean obstruction on matrices | 11.2(b) | stated | `IsLocalPrice.hasArchObstruction_ofMatrix` |
| Height inequality on matrices, bound (1/2)·log₂ r | 11.2(b) | stated | `IsLocalPrice.heightInequality_ofMatrix` |
| Cut samples | 12.1 | stated | `exists_isSample_cutPrice`, `exists_isSample_cutPrice_self` |
| Lower bound for every choice of samples, matrices | 12.2 | stated, per-place exponents | `sum_div_add_arch_ge_of_isSample` |

The definitions these need, all sorry-free:

- `IsPClose`, `IsDyadic`, `IsDyadicOfHeight` (3.1);
- `flatRank` (AsymptoticSpectra 3.2, restated, since a roadmap file cannot import another roadmap);
- `DyadicLE` (4.1);
- `IsNonzero` and `pad` (SpectralPointsOfPlacedTensors, restated);
- `softMax` (8.1), `IsIntegralRestriction` (Conventions), `IsBlockFamily` (8.2);
- `IsFlexiblePrice` (8.3), `IsLocalPrice`, `cutWidth`, `cutPrice` (8.4);
- `ofMatrix` (Conventions), `rectDiagonal` (10.1);
- `archNorm`, `arch` (Conventions), `HasArchObstruction`, `HeightInequality` (11.1);
- `IsSample` (12.1).

How the Lean hypotheses match the README:

- **1.2.** Γ is a `Submodule ℤ E`, that is, an additive subgroup with no discreteness or spanning hypothesis. Its dual is Tau Ceti `ZLattice.dual`, and dim E ≥ 1.
- **2.5.**
  - Finite places are `HeightOneSpectrum (𝓞 K)` with Mathlib's `adicCompletion`, whose norm is the normalised one: `FinitePlace.norm_def` gives N(𝔭)^(−ord), that is, abs(·)_v^(n_v·[K : ℚ]). Infinite places use `InfinitePlace.Completion` with its usual absolute value.
  - "2^(ρ_v) a value of abs(·)_v" is `∃ y ≠ 0, ‖y‖ = R v`, and "B_v = O_(K_v) at almost all v" is `∀ᶠ v in cofinite, R v = 1 ∧ ‖c v‖ ≤ 1`.
  - The hypothesis is r^r·abs(d_K) ≤ Π_v R_v·Π_w R'_w^(mult w), which is equivalent to Σ_v n_v ρ_v ≥ log₂(r·abs(d_K)^(1/r)) (README 2.5, new paragraph).
- **3.3(a).**
  - Real N × N matrices, with integers p ≥ 2, N ≥ 1, b ≥ 0 and q ≥ 1.
  - Z ∈ p^(−b)·M_N(ℤ) is entrywise k/p^b, and G ∈ p^q·M_N(ℤ) is entrywise p^q·k.
  - R is `Z.rank`. The README's "or of any matrix containing Z as a submatrix" follows because rank does not decrease under taking a supermatrix.
- **4.2.** Dyadic X and Y, with A nonempty and A ≠ univ, as the README's "nonempty proper A ⊂ J".
- **8.4.** g ≥ 0, with `[DecidableEq K]` for the trivial absolute value. `cutPrice` is −∞ at zero tensors.
- **10.2(a).**
  - v is nonarchimedean. U ∈ GL_m(O_v) is written as "entries ≤ 1 and v(det U) = 1", which makes U⁻¹ integral by the adjugate, and the same for V.
  - The factorisation M = U·D·V with nonzero d_i is a hypothesis. The ordering of 10.1 is not needed, because soft_g is symmetric.
- **11.2(b).** M is a nonzero matrix over a number field with entries integral over ℤ. The obstruction holds at all rates α, γ > 0. The height inequality uses `normAbs` with β_v = n_v·a_v, and its bound is `1/2 * Real.logb 2 M.rank`.
- **12.1.** e > 0, and u is an absolute value on the field A with u ∘ ι = `normAbs` v ^ e. The README's exponent is t = n_v·e.
- **12.2.** A sample at exponent e_v > 0 at each v ∈ s. The values of the price and of the samples at ι(M) are passed as reals p_v and h, which they are because M ≠ 0. The conclusion is (1/2)·log₂ r ≤ Σ_(v∈s) (p_v − h)/e_v + arch(M), which is README 12.2 with t_v = n_v·e_v.

The Lean file does not restate these README targets: the forms 1.3–1.5 and 2.1–2.4, the crossing rule of Layer 5, the tables and block discounts of Layers 6–7, the laws of Layer 9, the statements on geometric prices, and the cases 11.2(a), 11.3 and 12.3. The README says this in its "Formal statements" bullet.

## What the README could not support, and corrections

The README supports every headline. Nothing was moved out and nothing was weakened. The corrections:

1. **12.2, exponents varying with the place.** The design required one exponent t for all samples. The statement and its route hold verbatim with t_v at each v:
   - step 2 gives P_v − H ≥ (t_v/r)·log₂ abs(m)_v;
   - dividing by t_v and summing gives Σ n_v·(P_v − H)/t_v ≥ −(1/r)·Σ_w n_w·log₂ abs(m)_w;
   - this is added to arch(M) ≥ (1/2)·log₂ r + (1/r)·Σ_w n_w·log₂ abs(m)_w.

   The one-site and diagonal cases go the same way. The README now states the general form and derives the single-t form by multiplying by t, and steps 1–5 use t_v. A new Check is computed below. The Lean statement takes this general form, because in `normAbs` normalisation one README exponent t gives the exponents e_v = t/n_v, which vary with v anyway.
2. **11.1, "the height inequality with the bound c".** The design's 11.2(b) and 11.3 used "the height inequality in the stronger form … ≥ (1/2)·log₂ r" without naming the predicate. 11.1 now defines the bound c, with the height inequality as the bound 0, and `HeightInequality` takes c as a parameter. The mathematical content is unchanged.
3. **2.5, normalised radii.** On Mathlib's completions the finite norms are abs(·)_v^(n_v·r). A paragraph now gives the equivalent hypothesis r^r·abs(d_K) ≤ Π R_v·Π R_w^(m_w), checked by taking log₂: r·log₂(r·abs(d_K)^(1/r)) on the left and r·Σ n_v ρ_v on the right.
4. **Conventions, normalisation for the Lean statements.** These are written out once: `normAbs` v = abs(·)_v^(n_v), a sample at exponent t is e = t/n_v, and a bound abs(y)_v ≤ 2^(n·a_v) is `normAbs` v y ≤ 2^(n·β_v) with β_v = n_v·a_v.

## Review notes applied

- **REV-DESIGN~3 C01** (10.1): applied. 10.1 now says that Tau Ceti `ValuationSubring.exists_eq_mul_diagonal_mul` writes every square matrix over K as B·diag(d)·B′ with B, B′ ∈ GL_n(O_v), but does not order the diagonal. For diag(3, 1) over ℚ with abs(·)₃ it may return d = (3, 1), with v(d₁) < v(d₂), so it is not used. I checked the declaration in the pinned source (namespace `ValuationSubring`, file `TauCeti/LinearAlgebra/Matrix/SmithNormalForm/ValuationPair.lean`): its conclusion is `∃ (k k' : GL n O) (d : n → F), y = … * diagonal d * …`, with no divisibility or order condition on d.
- **REV-DESIGN~3 C02** (10.1): applied. 10.1 now names `Matrix.prefixSum_le_valuation_det_submatrix_of_mul_mul_eq_diagonal` and `Matrix.exists_valuation_det_submatrix_eq_prefixSum_of_mul_mul_eq_diagonal`. It describes them as the additive-valuation form of the two divisibilities: the least valuation of a k × k minor is v(s₁) + ⋯ + v(s_k). Route 3 goes through the divisibilities, because the absolute value v of 10.1 is not an `AddValuation`. `#check @` confirms both names: each takes `{v : AddValuation R Γ₀}` with `∀ x, 0 ≤ v x`.

## Notions moved down from later roadmaps

None. The suppliers:

- **SpectralPointsOfPlacedTensors** is the open pull request #6836 (new folder). It is line 492 of the merge order, directly before this roadmap at line 493. At its head the numbering cited here is unchanged: 1.1–1.4, 4.1, 4.2, 5.1, 6.1, 6.2 (R1, R3, R4), 6.4 (R10), 8.1 (V₁, which it writes W) and 9.1, 9.2.
- **AsymptoticSpectra** 3.1 and 3.2 are on main.
- **GlobalNumberFields** Layers 0 and 6 are on main, in the completed folder. The open revisions #1339 and #5417 keep both layers and `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`.
- **SubspaceTheorem** 0.1 and 0.2 are on main.
- **DiophantineApproximationAndTranscendence** 2.5 is on main. The open revisions #6706 and #5417 keep 2.5 with `normAbs` and `TauCeti.absoluteHeight2`.
- **GeometryOfNumbersAndQuadraticArithmetic** 4.4.2 and 4.4.14 are on main. The open pull requests #6701, #2772, #3027 and #4629 keep both items with their names `latticeCoveringRadius` and `covering_dual_transference`.

The overlaps report finds no open pull request that changes this roadmap and no cited id that a pull request drops.

## Duplication sweep and ownership

No removals. The sweep was by object, on main and on the open roadmap pull requests at their heads (`roadmaps grep --readme-only`, with and without `-i`):

- *transference* (dual transference, transference theorem). Owners found:
  - GeometryOfNumbersAndQuadraticArithmetic 4.4: Banaszczyk's theorem for lattices, cited here, with 1.2 the weaker bound for subgroups;
  - ThetaChainsAndFrobeniusPrimeSums and ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties: both cite GoNQA 4.4;
  - ShortGRH/AdelicUnitaryGroupsAndAlgebraicModularForms 4.2: a hermitian-lattice short-basis lemma that cites GoNQA 4.4.

  None owns transference for non-discrete subgroups.
- *adelic ball / box, covering*. One hit only, HeightsRationalPointsAndObstructions, which is about adelic points of varieties. AdelicHeightsAndSuccessiveMinima has Minkowski's second theorem for balanced bodies and no inhomogeneous covering. ShortGRH/AdelicUnitaryGroups 4.1 is a homogeneous adelic Minkowski bound over CM fields. GlobalNumberFields Layer 3 (lattice-point counting, congruence lattices) and Layer 6 (strong approximation without constants) own no explicit covering. Neither Mathlib nor Tau Ceti has an adelic covering or a covering-radius transference: Mathlib's only covering radius is for Delone sets.
- *soft maximum*. SoftmaxCrossEntropyAndAttention, PolicyGradientMethods, ReinforcementLearningConvergence, HopfieldNetworks and StructuredBlockOperators use the softmax map on vectors, a different object. SpectralPointsOfPlacedTensors (R8) uses a Kraft-type sum bound. The README already cites Tau Ceti `TauCeti.softMaximum` with its two bounds and the shift law.
- *elementary divisors*. The hits are for PIDs, DVRs, symplectic lattices and Iwahori decompositions (ClassicalArithmeticCompletion, PELModuli, ReductiveGroupsPartII, LocalGainOfThetaChains, PhiGammaModules…). None owns the passage to rectangular matrices over a field with a nonarchimedean absolute value, or the perturbation clause. Tau Ceti owns the square case over a valuation ring, which is cited.
- *two-error / P-close / block family / flat rank / local price / arithmetic price / height inequality*. No hit with this meaning:
  - "P-close" hits are p-adic closeness;
  - "block family" hits are families of blocks in representation theory;
  - "height inequality" hits are Weil-height inequalities;
  - "local price" and "arithmetic price" have no hit.
- *Pinned libraries*: Tau Ceti has no adelic Minkowski lemma with constant and no common-denominator lemma. 2.3 cites Mathlib's `exists_ne_zero_mem_ideal_lt`.

## Adversarial pass

| statement | instances tried | computed values | verdict |
| --- | --- | --- | --- |
| `exists_mem_norm_sub_le_of_forall_dual` | Γ = ℤⁿ, x = (1/2, …, 1/2); Γ = ℤ + √2·ℤ; threshold 1/2 instead of 1/8 | the test e₁ gives 1/2 from ℤ, so H < 1 is forced, and the distance √n/2 ≤ n² < n²/H; Γ* = 0, so every H applies and the subgroup is dense; with 1/2 every test passes and Γ = ℤ, x = 1/2, H = 4 would give distance ≤ 1/4, which is false | true; 1/8 is needed |
| `exists_mem_closedBalls` | K = ℚ; K = ℚ(i) with only ρ_∞ ≠ 0; place above 2 in ℚ(i) | threshold 1^1·1 = 1, so R_∞ ≥ Π R_p = m and an interval of half-length m meets each class mod m; r^r·abs(d_K) = 4·4 = 16 ≤ R′², so R′ ≥ 4 = 2², matching ρ_∞ ≥ log₂(2·4^(1/2)) = 2; ramified (e = 2, f = 1), normalised abs(1 + i) = 2^(−1/2·2) = 1/2 = N(𝔭)^(−1) | true |
| `le_rank_of_add_add_eq_one` | p = 2, N = 2, q = b = 1, Z = ((1, −1/2), (−2, 1)), G = ((0, 0), (2, 0)), E = ((0, 1/2), (0, 0)); E = 0, b = 0 | ε₁ = 1/2, bound (2 − 0.5·1.4427)/2 = 0.6393 ≤ rank 1; Z ≡ I mod p, so bound N = rank N | true, sharp in the second |
| `IsPClose` | P ≥ 1: 1.5·2^(−P) vs 0; 2^P + 2^(−P) vs 0 | g = 0 leaves error 1.5·2^(−P) > 2^(−P), and g ≠ 0 leaves error ≥ 2^P − 1.5·2^(−P), so not close; g = 1, e = 2^(−P), so close | right |
| `DyadicLE` / `flatRank_le_of_dyadicLE` | J = {1, 2}, X = I_N (N ≥ 2), Y = ⟨1⟩; the rank-one (2^(cn(i−j))) | flattening ranks N > 1, so I_N ⪯₂ ⟨1⟩ must fail; the rank-one approximation has heights about cn·N^n, not O(n), so the height bound excludes it | true; heights needed |
| `softMax` | w = 1, (0, 0); w = 2, (2, 0); (c, ⊥); all ⊥; w = 0 | log₂ 2 = 1; 2·log₂ 3 = 3.1699, while the variant without 1/w gives 2·log₂ 5 = 4.6439; c; ⊥ (sum 0); max | right |
| `IsFlexiblePrice` | entry size e_v for abs(·)₃; usual abs on ℚ | e_v(diag(1, 3)) = 0 and e_v((3, 9)) = log₂(1/3); archimedean: (1, 1) contracted with (1, 1) goes from 0 to log₂ 2 = 1, which breaks `mono` | right; nonarchimedean v needed |
| `isLocalPrice_cutPrice` | X = {a, b}, A = {a}, g; S = {a, b, c}, A = {a}; S on one side; g = 0 | g·log₂ rank, wires E_ab(q) ↦ g·log₂ q = W·log₂ q; label Δ_S(q) has flattening rank q, value g·log₂ q = W(S)·log₂ q; ranks ≤ 1, law max = soft₀; constant 0 on nonzero tensors, soft₀ = max | true |
| `IsLocalPrice.apply_ofMatrix` | v = abs(·)₃^0.7, M = diag(1, 3), W = 1; W({a, b}) = 0; diag(1, p^m), v = abs(·)_p^t | log₂(1 + 3^(−0.7)) = 0.5494; log₂ v(d₁); log₂(1 + p^(−mt)), decreasing in m | true |
| `HasArchObstruction` / `IsLocalPrice.hasArchObstruction_ofMatrix` | M = ((5, 2), (2, 1)), det 1 | singular values 5.8284 and 0.1716; M^⊗n is within 0.1716^n of rank 2^n − 1, saving log₂(2^n/(2^n − 1)) → 0, which is no positive rate γ | true |
| `HeightInequality` / `IsLocalPrice.heightInequality_ofMatrix` | I_r with s = ∅; 3·I₂; W({a, b}) = 0 | arch(I_r) = log₂ √r = (1/2)·log₂ r, equality; a_3 ≥ log₂(1/3) and arch = log₂(3√2), sum ≥ 1/2, equality; k_n = 0 and the bound is h₂-type | true, sharp |
| `IsSample` / `exists_isSample_cutPrice` | K = ℚ, Y = {a}, g = 1, t = 1, u = abs(·)₃, diag(1, 3); entries instead of divisors | P_u = log₂(4/3) = 0.4150 ≤ H = 1; ((1, 1), (1, 1)) would get soft₁(0, 0, 0, 0) = 2 > H = 0, so divisors are needed | right |
| `exists_isSample_cutPrice_self` | ℚ(i), split place above 5, t = 1 | n_v = 1/2, so e = 2 and `normAbs`² = abs(·)_v, an absolute value since abs(·)_v is nonarchimedean | true |
| `sum_div_add_arch_ge_of_isSample` | diag(1, 3), s = {3}, t = 1; diag(1, 15), s = {3, 5}, t₃ = 1, t₅ = 2; I_r | −0.5850 + 1.6610 = 1.0760 ≥ 0.5; −0.5850/1 − 0.9434/2 + log₂ √226 = −1.0567 + 3.9101 = 2.8534 ≥ 0.5; equality (1/2)·log₂ r | true |
| README 12.3 (not in Lean) | K = ℚ, T = 30, t = ε = 1, cut price | places with log₂ abs(30)_p < −1: 3 (−1.5850) and 5 (−2.3219); 2 < log₂ 30 = 4.9069 | true |
| README 3.5 Check | p = 2, m = 2, N = 8, q = 40 | bound of 3.3(b) = 3.99999999999991, rank 4 | true |
| README 11.3 Check | {(0, 0), (1/2, 0), (1, 0)} plus (1/2, 1/2) | V₁ = 1, then (1 + 2·√(1/2))/2 = 1.2071 | true |

## Elaboration

`lake env lean` on `packages/ArithmeticTensorPrices/Suggested.lean`, run from the content directory, exits 0. It prints exactly 11 warnings, each "declaration uses `sorry`", at lines 71, 87, 104, 153, 249, 272, 325, 336, 364, 372 and 384, and no other message. These are the eleven theorems, in the order of the headline table.

The output, with the path made repo-relative:

```
packages/ArithmeticTensorPrices/Suggested.lean:71:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPrices/Suggested.lean:87:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPrices/Suggested.lean:104:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPrices/Suggested.lean:153:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPrices/Suggested.lean:249:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPrices/Suggested.lean:272:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPrices/Suggested.lean:325:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPrices/Suggested.lean:336:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPrices/Suggested.lean:364:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPrices/Suggested.lean:372:8: warning: declaration uses `sorry`
packages/ArithmeticTensorPrices/Suggested.lean:384:8: warning: declaration uses `sorry`
```

**Imports.** The header has six Mathlib modules and three Tau Ceti modules: `ZLattice.Dual`, `CoordTensor.Basic` and `Global.Places.Basic`. They were chosen with `#min_imports` on a draft that imported all of Mathlib. Its suggestions `Std.Internal.Order.Automation`, `Std.Tactic.BVDecide.Normalize.Prop` and `Mathlib.Tactic.Basify` were not taken: the first two are another package, and none is needed. `Mathlib.RingTheory.SimpleRing.Principal` was dropped, and the file elaborates without it. All three Tau Ceti modules have object files, and nothing was built. Mathlib is at its pin `9a422c5b43` and Tau Ceti at `f98bd9c3c2`.

## The `#check @` scratch file

A scratch copy of the final `Suggested.lean` had `#check @` appended for all 32 declarations, fully qualified. It elaborates with the same 11 sorry warnings and 32 signatures, and no error. I compared each signature with its README statement. The comparison found:

- no lost binder;
- no instance captured by the wrong carrier;
- no unrecoverable implicit argument.

Examples of what was confirmed:

- `exists_mem_closedBalls` coerces y into `adicCompletion K v` through `WithVal` and into `w.Completion` through `WithAbs`, as intended.
- `IsFlexiblePrice` and `IsLocalPrice` carry `[Field K]` and `[DecidableEq X]`, and take v (and W) explicitly.
- `pad` and `ofMatrix` carry no field instance, which is right, because padding and reindexing use no operation on coefficients.
- `isLocalPrice_cutPrice` takes `[DecidableEq K]` and `0 ≤ g`.
- `le_rank_of_add_add_eq_one` takes the naturals p, N, b, q implicitly, all recoverable from `hsum`, `hZ`, `hG`.

No change was needed.

**Library names in the README.** A pattern search over the pinned Mathlib and Tau Ceti checked every backticked dotted or snake-case name of the README. Those it did not find are this roadmap's own declarations, or the GoNQA names `covering_dual_transference` and `latticeCoveringRadius`. Names added in this package were checked by `#check @`:

- `NumberField.FinitePlace.norm_def`;
- `IsDedekindDomain.HeightOneSpectrum.adicCompletion`;
- `NumberField.InfinitePlace.Completion`;
- `NumberField.InfinitePlace.mult`;
- `NumberField.discr`;
- `Matrix.kroneckerPi`;
- the two C02 names;
- `AddValuation`.

`ValuationSubring.exists_eq_mul_diagonal_mul` (C01) was confirmed in the pinned source instead. Its module has no object file, and none was built, since nothing in the package imports it.

## Checks

**Depcheck**, as given in the brief:

```
depcheck: 37 roadmaps, 132 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Full gate** on a scratch copy of the three files (README.md, Suggested.lean, metadata.toml):

```
gate ArithmeticTensorPrices: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 metadata=0 stray-files=0 git=1 source-material=0 FAIL
  git: git status --short: fatal: not a git repository (or any of the parent directories): .git
```

The only failure is `git`, because the scratch copy is not a repository. The first run had `readme-ids-missing=1` for the AsymptoticSpectra theorem name in the supplier contracts. It is now prose (see the edits above).

**Other checks:**

- `roadmaps resolve` on the final README (against main and 375 open roadmap pull requests): no cross-roadmap citation and no Lean name found nowhere. It does not check library names here, which were checked as above.
- `sources check`: 0 problems.
- The worker's additions check (`package_problems`): 0 problems for `{"additions": []}` against the plan.
- A text scan of the README found:
  - no TeX;
  - no machine paths;
  - no pull request numbers;
  - none of the words "current", "removed", "so far", "planned", "optional", "deferred" or "for later";
  - no wrapped code spans;
  - no tables.
- The Summary has no Lean identifiers and no section locators.
- Every table row in this report has the same number of cells, with abs() for absolute values.

**Disk.** At the last check, `df -B1` showed 30 350 188 544 bytes free on the state directory's disk.
