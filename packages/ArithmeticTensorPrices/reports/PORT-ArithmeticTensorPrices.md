# Port report: PORT-ArithmeticTensorPrices

- **Branch:** `roadmap/arithmetic-tensor-prices`, from main at `aefaf2a`.
- **Head commit:** `01c16099a` "ArithmeticTensorPrices: roadmap (README, Suggested.lean, metadata)". It adds `TauCetiRoadmap/ArithmeticTensorPrices/{README.md,Suggested.lean,metadata.toml}` and touches nothing outside that folder.
- **Build:** `lake build TauCetiRoadmap.ArithmeticTensorPrices.Suggested` ends with `Build completed successfully (7504 jobs).` It gives 10 warnings, all `declaration uses `sorry``, one per theorem. There are no other warnings and no errors.
- **Gate:** `gate ArithmeticTensorPrices: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 OK`
- **Dependency check** (`gate --depcheck … --movable`):

```
depcheck: 38 roadmaps, 136 edges, 0 problem(s)
```

There is no UPWARD, CYCLE or `moved:` line.

## Draft pull request body

This roadmap prices tensors over valued fields and studies these prices over number fields. A flexible price for a nonarchimedean absolute value v is additive under ⊗, moves by log₂ v(c) under scaling by c, and does not increase under restrictions over the valuation ring. A local price at a width function W also has an exact direct-sum law: on families occupying disjoint coordinate blocks at every site of a finite set S, it takes the soft maximum soft_(W(S)) of their values. The roadmap builds on the placed tensors, prices and upper price of SpectralPointsOfPlacedTensors and proves four things. First, a local price is forced on matrices: its value is soft_g of log₂ of the elementary divisors over the valuation ring. Second, cut prices (g·log₂ of a flattening rank) are local prices for the trivial absolute value, and they have samples at every finite place. Third, on integral matrices every choice of samples satisfies a product-formula lower bound. Fourth, on integral matrices every local price for the trivial absolute value has the archimedean obstruction and satisfies a height inequality. Along the way it builds the general tools these results need: quantitative transference for arbitrary additive subgroups of Euclidean spaces, covering by adelic balls with explicit radii, rank bounds for integer matrices under a small and a p-adically divisible error, and the two-error comparison ⪯₂, under which flattening ranks are monotone. No statement rests on an existence hypothesis. The unrefereed 2026 preprints that introduce the notions are used only as locators, and every route is written out from published or library results.

## Roadmaps this one depends on that are still pull requests

- SpectralPointsOfPlacedTensors. It is a new-roadmap pull request and stands directly before this roadmap in the merge order. Its sections 1.1–1.4, 4.1, 4.2, 5.1, 6.1, 6.2, 6.4, 8.1, 9.1 and 9.2 are cited, and I checked each at its head (`4b144f07`).

Every other supplier is on main: AsymptoticSpectra, GlobalNumberFields (under `Completed/`), SubspaceTheorem, DiophantineApproximationAndTranscendence and GeometryOfNumbersAndQuadraticArithmetic. There is also an open pull request touching GlobalNumberFields. It revises an existing roadmap, so it is not a dependency, and GlobalNumberFields is cited as it is on main (Layers 0 and 6).

## What moved from the Lean file to the README

Nothing moved. The package's `Suggested.lean` already met the rule:

- it states the seven headline statements (10 theorems, none through a stand-in) with only the definitions they need;
- it has no sorry'd data, no `set_option` and no `example`;
- it imports individual Mathlib and Tau Ceti modules.

So it is kept as it was, with two docstring changes:

- The module docstring's list of README targets that are not restated now says "among them" and adds 11.2(c) and the 12.2 bullets other than the one on matrices.
- The docstring of `sum_div_add_arch_ge_of_isSample` now says how `p v` and `h` read the `WithBot ℝ` values as reals (REV-PKG N01).

No imports changed and every module exists at the pins: the build is green, and the gate reports `imports=0`.

## Supplier replacements and duplication removals

There were none.

- **Supplier names.** Every supplier declaration the README names exists at the pins. I confirmed 69 library names in one `#check` file elaborated with `lake env lean`, with 0 errors. Nine more live in Tau Ceti modules that are not built in this checkout (`ValuationPair`, `AbsoluteValue/ValuationSubring`, `EckartYoung`, `SoftMaximum`, `SumExp`), and I read those at the pinned source. `latticeCoveringRadius` and `covering_dual_transference` are GeometryOfNumbersAndQuadraticArithmetic 4.4.2 and 4.4.14 on main, in that roadmap's README and `Suggested.lean`.
- **Restated definitions.** `flatRank`, `IsNonzero` and `pad` restate definitions of AsymptoticSpectra 3.2 and SpectralPointsOfPlacedTensors 1.1. They stay, because a roadmap file cannot import another roadmap's module and the pinned Tau Ceti has no flattening rank for `TauCeti.CoordTensor`. Their fully qualified names are in this roadmap's namespace and clash with no other roadmap's.
- **Duplication sweep, by object.** I ran `roadmaps grep` over main and the 387 open roadmap pull requests for flexible and local prices, block discounts, P-closeness, block families of tensors, width functions, the archimedean obstruction, the height inequality, the two-error comparison, soft maxima, elementary divisors over a valuation ring, mesh separation, transference for subgroups, adelic covering, common denominators and flattening ranks. No other roadmap owns any of them. The hits were different objects:
  - P-closed fields;
  - the adelic covering of fundamental sets in AdelicAlgebraicGroups;
  - elementary divisors over a DVR used as a tool;
  - the Yuan–Zhang height inequality;
  - common denominators in localisations;
  - Banach-space block families.
- **Closest roadmaps.** I read the scope of the closest ones from the overlaps list:
  - SpectralPointsOfPlacedTensors names this roadmap as the owner of prices over valued and number fields.
  - GlobalFields 3.3 and 4.2 are named in Scope and ownership as the owners of the strict adelic Minkowski bound and of strong approximation without radii.
  - BilinearComplexityAndBorderRank and LowRankRandomizedAndTensorApproximation own border rank and low-rank approximation, which this roadmap does not state.

## Changes made in the port, each a fix an upstream reviewer would flag

1. **11.2 (REV-PKG C02).** The sentence "In both cases decompositions as in 11.1 exist for only finitely many n" claimed more than the predicate filed under it. The predicate of 11.1 is the negation of "for every n", so it holds once one power fails. The stronger fact is now a named target, 11.2(c): for all rates there is n₀ such that no power beyond n₀ decomposes, and n₀ = 1 for one-site tensors. 11.1 now says that the obstruction holds as soon as one power has no decomposition.
   - Check of (a): H(T) = 0, so H(Z) ≤ −nγ < 0 forces Z = 0 for n ≥ 1. Then ‖T‖_w ≤ 2^(−α) at every w, so arch(T) ≤ −α < 0, which contradicts arch(T) ≥ 0 (2.1).
   - Check of (b): step 3 of the route, with c₀ = 1, gives (N/k_n − 1)(αn) ≤ n·arch(B) with N/k_n = 2^(nγ/g), or 0 ≤ −αn when g = 0; both fail for large n.
2. **1.5 locator (REV-PKG C04).** The clause shared eleven words with ATG p. 75. It is reworded as "where a tensor power is multiplied by an element of the field and traced down to ℚ".
3. **2.2 locator (REV-PKG C05).** ATG Section 16.2 does not state the independence of the field. The locator now says that the source lets the field vary and fixes the weights accordingly, and that the independence is proved here.
4. **Conventions, "Formal statements".** The list of README targets not restated in Lean was presented as complete but missed several. It now reads "among them …" and includes 11.2(c) and the 12.2 bullets other than the one on matrices.
5. **Conventions, V₁.** SpectralPointsOfPlacedTensors 8.1 writes the first intrinsic volume as W(S), while this README uses W for width functions. The convention now says so.
6. **Overview.** The overview had seven headline bullets and about 620 words. It is now four bullets (geometry of numbers; ranks under two errors; forced values and cut prices; product-formula bounds) with the same hypotheses. The neighbours paragraph and the guide to the layers ("Below, …") are shorter, and there are short glosses of ⪯₂, samples, arch and the two Layer 11 predicates. No claim was added; every statement is one the layers make.

The section order was already the target order, so nothing was reordered. The REV-PKG remarks C01, C03 and N02 had been applied in the repair rounds, and so had every remark of both red-team rounds; I checked each at the package head. `metadata.toml` is `topic = "math.NT"`, which matches main's folders (SubspaceTheorem, GlobalFields and GeometryOfNumbersAndQuadraticArithmetic carry the same line).

## Signatures checked with `#check`

I put `#check @name` for all 31 declarations and the field `IsFlexiblePrice.nonarchimedean` in one scratch file. I elaborated it once with `lake env lean` after the final build, and it gave 0 errors. Each elaborated type matches its README statement:

- `Submodule ℤ E` for the additive subgroup in 1.2.
- The normalised radii and the cofinite condition in 2.5; the finprod is over a finite support because `R v = 1` cofinitely.
- `Real.logb p (Real.exp 1)` for log_p e in 3.3(a).
- `normAbs = |·|_v^(n_v)` in `HeightInequality` and `IsSample`, with β_v = n_v·a_v and e = t/n_v.

Five definitions drop a section instance that they do not use: `pad` and `ofMatrix` drop `[Field K]`, `cutWidth` drops `[DecidableEq X]`, and `archNorm` and `HasArchObstruction` drop `[NumberField K]`. No statement loses a hypothesis. No type changed in the port; only two docstrings did.

## Supplier citations (checked at main, and at the open head for SpectralPointsOfPlacedTensors)

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.4, 12.1 | SpectralPointsOfPlacedTensors 1.1 | yes (open head) | yes | grouping, padding, flattenings |
| 3.4, 9.2, 9.3 | SpectralPointsOfPlacedTensors 1.2 | yes | yes | labels, wires, Δ_S(q) ≤ Δ_S′(q), E_ac ≤ E_ab ⊗ E_bc |
| Conventions, 8.2, 8.3 | SpectralPointsOfPlacedTensors 1.3 | yes | yes | placed tensors, products, powers |
| 4.1, 9.2 | SpectralPointsOfPlacedTensors 1.4 | yes | yes | moving a leg (b), ordinary sums (c) |
| 4.2, 9.3 | SpectralPointsOfPlacedTensors 4.1, 4.2, 5.1 | yes | yes | prices, normalisation lemma, price systems |
| 6.1, Layer 7 | SpectralPointsOfPlacedTensors 6.1, 6.2, 6.4 | yes | yes | upper price, (R1), (R3), (R4), (R10) |
| Conventions, 8.5, 9.3, 11.3 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | W(S) = V₁(conv S); segment and triangle values; monotone |
| Layer 5, 9.3 | SpectralPointsOfPlacedTensors 9.1, 9.2 | yes | yes | crossing tensor, square terms; four-point criterion |
| 4.1, 4.2, 9.3; 3.4, 8.4 | AsymptoticSpectra 3.1, 3.2 | yes (main) | yes | restriction, tensor rank; flattening ranks |
| 2.1; 2.5 | GlobalNumberFields Layer 0; Layer 6 | yes (main, completed) | yes | `finprod_normAbs_eq_one`; `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` |
| 2.2 | SubspaceTheorem 0.1, 0.2 | yes (main) | yes | absolute values above a place; the local extension formula inside 0.2 |
| Conventions, 2.1 | DiophantineApproximationAndTranscendence 2.5 | yes (main) | yes | `normAbs`, `TauCeti.absoluteHeight2` |
| 2.5 | GeometryOfNumbersAndQuadraticArithmetic 4.4.2, 4.4.14 | yes (main) | yes | `latticeCoveringRadius`; 1/2 ≤ μ(L)·λ₁(L*) ≤ n |

## Adversarial mathematics pass

All values below were recomputed in this port; the decimals come from a scratch computation.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 dual groups | ℤ + √2ℤ; ℤ × {0}; ℤ(1,1) + ℤ(1,−1) | Γ* = 0; ℤ × ℝ; Γ* = (1/2)Γ, ⟨(1/2,1/2),(1,1)⟩ = 1 | holds | none |
| 1.2 / `exists_mem_norm_sub_le_of_forall_dual` | route bounds for n = 0..4; Γ = ℤ, x = 1/2, H = 1/2; threshold 1/2 | n³ + 1/(64(n+1)), n³ + (n+1)², n³ + 1/(16(n+1)) are all ≤ (n+1)³ (true for n = 0..4, and 0 ≤ 2n² + n in general); \|s\| ≤ 1/(8⌊J⌋) ≤ 1/(4J); covolume ratio (2h/√(n+1))^(n+1) / (h/(2√(n+1)))^(n+1) = 4^(n+1) > 2^(n+1); distance 1/2 ≤ 2; with 1/2, x = 1/2, H = 4 would need a point of ℤ within 1/4 | holds | none |
| 1.3, 1.4 | A = id; κ empty, y = 1/2, ε = 1/4, C = 4 | (b) reduces to 1.2; m = 2\|ι\|, so ‖(u,u′)‖ ≤ 4\|ι\|²/C ≤ 1; test p = 1 gives 1/2, and 1/2 is 1/2 > 1/4 from ℤ[i] | holds | none |
| 1.5 | mesh (ℤ/17) × 3ℤ | \|I\|·H·B = 16 < 17; distance 1 > 4/8 = 0.5; dual 17ℤ × (1/3)ℤ; g = f = (0,1) | holds | locator reworded |
| 2.1 | 1 + i in ℚ(i); (1,1), (2,2), (1/2) over ℚ | −1/2 + 1/2 = 0; h₂ = 1/2 and 3/2 − 1 = 1/2; arch(1/2) = −1 | holds | none |
| 2.2 | 5 over ℚ(i); 2 over ℚ(i) | 2·(1/2)·(−log₂ 5) = −log₂ 5; 1·(−1) = −1 | holds | locator corrected |
| 2.3 | ℚ, R₂ = −3, R_∞ = 3; R₂ = −5/2 | threshold 0 attained, a = ±8; 2^2.5 = 5.657 < 8 | holds; closed box and value group both needed | none |
| 2.4 | (1/2, 1/3); 1/(1+i) | 𝔟 = 6ℤ, log₂ 6 = 1 + log₂ 3; 2·1·(1/2) = 1 = log₂ 2 | holds | none |
| 2.5 / `exists_mem_closedBalls` | ℚ; ℚ(i) with only ρ_∞ | μ(L) = m·2^(−ρ_∞)/2 ≤ 1/2; step 4 bound √2·2^(1/2)·2^ρ·4^(−1/2) = 1.000·2^ρ = λ₁(2^ρ ℤ[i]); threshold log₂(2·√4) = 2.0 | holds; the Lean hypothesis is r·Σ n_vρ_v in log form | none |
| 3.1 / `IsPClose`, `IsDyadic`, `IsDyadicOfHeight` | 1.5·2^(−P) vs 0; 2^P + 2^(−P) vs 0 | g ≠ 0 leaves ≥ 2^P − 1.5·2^(−P) > 2^(−P); g = 1, e = 2^(−P) | as stated | none |
| 3.2 | worked 2 × 2 matrix; ((1,2),(2,1)); B = I_r; r = 0 | det = 1 ∈ 2⁰ℤ; singular values 3, 1; √r = √r; r = 0 excluded (exponent 1/0) | holds for r ≥ 1 | none |
| 3.3 / `le_rank_of_add_add_eq_one` | N = 0; N = 1, p = 2, q = 1, b ∈ {0, 1}; worked I₂ | 0 ≤ 0; Z = 0 would force \|1 − 2k\| < 1, impossible, so rank 1 ≥ bound; (2 − 0.5·log₂ e)/2 = 0.6393 ≤ 1 | holds | none |
| 3.4 | single wire; E₁₂(2) ⊗ E₂₃(2) | 3.4 reduces to 3.3(b); flattening ranks 2, 4, 2 | holds | none |
| 3.5 | p = 2, m = 2, N = 8, q = 40; (b) at N = 1, 2 | bound 3.99999999999999 → rank 4; N = 1: bound 1; N = 2: 0.6393 < 1 | holds | none |
| 4.1 / `DyadicLE`, 4.2 / `flatRank_le_of_dyadicLE` | X = (1/2) vs 0; X = (4) vs 0; I_N vs ⟨1⟩ | 2^(−n) is not (cn)-close to 0 for c ≥ 2; 4^n is not (cn)-close to 0 for c ≥ 3, so the "every c" quantifier excludes both; rank-one approximants have height ≈ cn·N^n, not linear in n | holds; A nonempty and proper forces \|J\| ≥ 2 | none |
| 5.1–5.3 | (w, A) = (1, 1); routing for w = 1, 2; (c) with all c_l = 1 | m = 1, R = 3, tables ≤ 8, e = −3, height 3; two pinned bits for odd w; M = Aw, q′ = 1 | holds | none |
| 6.1, 6.2 | square of the one-row table; three rows with b = 0 | entries 1, −1/2, −1/2, 1/4, total 1/4 = (1/2)²; 3·2^(−P−1) = 1.5·2^(−P) is not P-close to 0 | holds; b needed | none |
| 7.1–7.3 | δ ≤ 0; one binary wire, p = 2, δ = 1/2, η = 1/4; p = 0 | k·cost ≤ (cost − δ)k; (N_𝒱·2^(−p))^(k\|H\|) = 2^(−k\|H\|) < 1; 0-closeness admits the empty word set | holds | none |
| 8.1 / `softMax` | (2, 0) at w = 2; (c, −∞); empty family; w = 0 | 2·log₂ 3 = 3.1699 (variant 2·log₂ 5 = 4.6439); c; ⊥ in both branches; sup | as stated | none |
| 8.2 / `IsBlockFamily` | site of dimension 1; e₀ ⊗ e₀, e₀ ⊗ e₁ | at most one nonzero member; index 0 shared at a, so not a block family | as stated | none |
| 8.3 / `IsFlexiblePrice` | entry size for \|·\|₃; usual \|·\| on ℚ; F(1) | e(diag(1,3)) = 0, e((3,9)) = log₂(1/3); (1,1) contracted with all-ones rises from 0 to 1 under the usual \|·\|; F(1) = 2F(1) is finite, so F(1) = 0 | the nonarchimedean field is needed | none |
| 8.4 / `cutWidth`, `cutPrice`, `isLocalPrice_cutPrice` | S across the cut, g > 0 and g = 0; S on one side; padding; zero members | ranks add, g·log₂ Σ r_i = soft_g(g·log₂ r_i); 0 = max of zeros; rank ≤ 1, law max; padding adds size-1 factors; ⊥ contributes 0 | holds for g ≥ 0 | none |
| 8.5 | V₁ of two points; entry size | ‖a − b‖ > 0, so the entry size is not geometric | as stated | V₁/W note |
| 9.1 | (3,1) ⊗ (1/9) at \|·\|₃ | 0 + log₂ 9 = 3.1699 | holds | none |
| 9.2 | S = {a}; cut price on {a, b, c} | Δ_{a}(q) has value 0; d_W = (g, g, 0) | holds | none |
| 9.3 | cut price across {a} on {a, b, c}; unit square | label value g·log₂ q; V₁ = 2, d_Φ(1,3) + d_Φ(2,4) = √2 = 1.4142 > 1 | holds | none |
| 10.1 / `rectDiagonal` | (3, 6) at \|·\|₃; diag(1,3) at ε = 1/2 and 1/3; ((0,1),(1,0)) | d₁ = 3, v = 1/3; one divisor > 1/2 and rank Z = 1; at ε = 1/3 strictness is needed; principal minors would give 0 | holds | none |
| 10.2 / `ofMatrix`, `IsLocalPrice.apply_ofMatrix` | diag(1,3), v = \|·\|₃^0.7, W = 1; r = 0; W = 0 | log₂(1 + 3^(−0.7)) = 0.5494; ⊥ = softMax of the empty family; log₂ v(d₁) | holds | none |
| 11.1 / `archNorm`, `arch`, `HasArchObstruction`, `HeightInequality` | k = 0; s empty; a_v ≥ 0 | k = 0: 1 = 0 + 1 with 0•H = 0 decomposes, so "¬∀" is the right form; s empty gives arch(T) ≥ 0; Z_v = 0 makes the conclusion implied | as stated | sentence added |
| 11.2(b) / `IsLocalPrice.hasArchObstruction_ofMatrix`, `IsLocalPrice.heightInequality_ofMatrix` | ((5,2),(2,1)); I_r; W = 0 | singular values 5.8284 and 0.1716 < 0.25, saving log₂(2^n/(2^n − 1)) → 0; arch(I_r) = (1/2)·log₂ r; k_n = 0 | holds | none |
| 11.2(c) (new) | one site, n ≥ 1; matrices, large n | H(Z) ≤ −nγ < 0 forces Z = 0, then arch(T) ≤ −α < 0 contradicts 2.1; (N/k_n − 1)·αn ≤ n·arch(B) fails since N/k_n = 2^(nγ/g); for g = 0, 0 ≤ −αn fails | holds | new target |
| 11.3 | three collinear points; (1/2, 1/2) added | V₁ = 1; V₁ = (1 + 2√(1/2))/2 = 1.2071 | holds | none |
| 12.1 / `IsSample`, `exists_isSample_cutPrice` | diag(1,3), u = \|·\|₃, g = 1; raw cost; entries instead of divisors | P = log₂(4/3) = 0.4150 ≤ H = 1; R = 1 vs local value 0.5494; soft₁(0,0,0,0) = 2 > 0 | holds | none |
| 12.2 / `sum_div_add_arch_ge_of_isSample` | diag(1,3), s = {3}; diag(1,15), s = {3,5}, t = (1, 2); I_r | −0.5850 + 1.6610 = 1.0760 ≥ 0.5; −0.5850 − 0.9434/2 + 3.9101 = 2.8534 ≥ 0.5; equality for I_r | holds | docstring |
| 12.3 | T = 30 over ℚ, t = ε = 1 | log₂\|30\|_p = −1, −1.5850, −2.3219 at 2, 3, 5; 2 places < log₂ 30 = 4.9069 | holds | none |
| Conventions (units, n_v, normAbs) | ℚ(i) at 2; normAbs = \|·\|_v^(n_v) | n_v = 2/2 = 1; β_v = n_v·a_v | consistent | none |

## Unresolved

- Nothing blocks. I made no supplier addition, and `additions.json` stays `{"additions": []}`; there is no gap.
- The questions the reviews left to humans are not mine to settle, and I did not act on them:
  - the scope of unrefereed sources;
  - the licence parallel between `IsFlexiblePrice` and `IsLocalPrice` and the price structures of the openai/math library;
  - the OAI26lib folders that could not be read.
- Ownership against open pull requests: checked with `roadmaps grep` over the 387 open roadmap pull requests and main. No suspicious passage appeared in any text I read.


Pull request: #6881 (roadmap/arithmetic-tensor-prices at 01c1609)
