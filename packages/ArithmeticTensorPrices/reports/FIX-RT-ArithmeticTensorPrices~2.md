# Repair report: FIX-RT-ArithmeticTensorPrices~2

There were two red-team reviews. `RT-ArithmeticTensorPrices~2a` asks for changes: F01, C01 and C02. `RT-ArithmeticTensorPrices~2b` accepts: C01, N01 and N02. The two reviews do not overlap, and I dispute nothing. Each item has its own section.

## RT-ArithmeticTensorPrices~2a/F01 (P2) — applied

3.5, second Check: "(cN − ε₁·log_p e)/(cN) < 1" → "≤ 1", below 1 exactly when N ≥ 2 (≈ 0.639 at p = 2, c = 1, N = 2), equal to 1 at N = 1. Pattern: 3.5(b) "every c ≥ 1 and N" → "N ≥ 1" (the 0 × 0 matrix is not rank one).

## RT-ArithmeticTensorPrices~2a/C01 (small correction) — applied

2.3 step 2 now says the fundamental domain of 𝔞 has N(𝔞) times the volume of O_K's (`volume_fundamentalDomain_fractionalIdealLatticeBasis`), and that volume is 2^(−r₂)·|d_K|^(1/2) (`volume_fundamentalDomain_latticeBasis`). The 2.3 *Needs:* line and the Mathlib contracts (ConvexBody.lean line) add `NumberField.mixedEmbedding.volume_fundamentalDomain_fractionalIdealLatticeBasis`.

## RT-ArithmeticTensorPrices~2a/C02 (small correction) — applied

Scope and ownership: "both are proved from Mathlib and GlobalNumberFields without GlobalFields" → "both are proved from Mathlib, GlobalNumberFields and, for 2.5, GeometryOfNumbersAndQuadraticArithmetic 4.4, without GlobalFields". This matches the *Needs:* line of 2.5 (4.4.2 and 4.4.14).

## RT-ArithmeticTensorPrices~2b/C01 (small correction) — applied

10.2(c): "F(M) = g·log₂ rank M" → "… for M ≠ 0"; "when all c_j are nonzero" → "when q ≥ 1 and all c_j are nonzero". 3.2(c): "r × r complex matrix B" → "… with r ≥ 1". Pattern: q ≥ 1 in 11.3 and 12.2's diagonal bullet; Summary cut prices "with the value −∞ at zero tensors".

## RT-ArithmeticTensorPrices~2b/N01 (format note) — applied

Docstring of `exists_isSample_cutPrice`: "…carries a sample; its price is `soft_g` of …" → "…carries a sample. The README's witness `P` is `soft_g` of `log₂ u` of the elementary divisors of the flattening across `Y`." The statement is unchanged.

## RT-ArithmeticTensorPrices~2b/N02 (format note) — applied

The 129-character signature line of `IsLocalPrice.apply_ofMatrix` is split over three lines. The binders are unchanged. No line of `Suggested.lean` now has more than 100 characters, counted in characters.

## Evidence

- **F01.** In 3.5(b), q = c and b = c(N − 1), so q + b = cN. The bound of 3.3(a) is 1 − ε₁·log_p e/(cN), with ε₁ = Σ_(k=1)^(N−1) (N − k)·p^(−ck). At N = 1 the sum is empty, so the bound is exactly 1 = rank (1). Hence "≤ 1" is the true form of the Check.
- **C01.** At the pinned Mathlib, `NumberTheory/NumberField/CanonicalEmbedding/ConvexBody.lean` line 449 states `volume (fundamentalDomain (fractionalIdealLatticeBasis K I)) = ofReal (absNorm I) * volume (fundamentalDomain (latticeBasis K))`. `Discriminant/Basic.lean` line 92 states that the second factor is `2⁻¹ ^ nrComplexPlaces K * sqrt ‖discr K‖₊`, and `minkowskiBound` (ConvexBody.lean, before line 449) is defined through `fractionalIdealLatticeBasis`.
- **C02.** 2.5's *Needs:* line lists GeometryOfNumbersAndQuadraticArithmetic 4.4.2 and 4.4.14, and its step 5 uses 4.4.14. On main, 4.4.14 is `covering_dual_transference`, 1/2 ≤ μ(L)·λ₁(L*) ≤ n.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (2.3, 2.5 sentence) | GeometryOfNumbersAndQuadraticArithmetic 4.4 (4.4.2, 4.4.14) | yes (main) | yes | `latticeCoveringRadius`; 1/2 ≤ μ(L)·λ₁(L*) ≤ n for a full lattice, n ≥ 1 |
| Scope and ownership (same sentence) | GlobalFields 3.3, 4.2 | yes (main) | n/a | neighbours named for ownership, not used |
| Scope and ownership (same sentence) | GlobalNumberFields Layers 0, 6 | yes (main, completed) | yes | product formula; `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` |

No other changed section cites another roadmap anew. 11.3 still cites SpectralPointsOfPlacedTensors 8.1, and that citation is unchanged.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.5(b) and its Check | N = 0; N = 1; p = 2, c = 1, N = 2; p = 3, c = 1, N = 3; p = 2, c = 1, N = 3 | N = 0: empty matrix, rank 0 (not rank one) and b = −c; N = 1: ε₁ = 0, bound 1 = rank; (2 − 0.5·1.4427)/2 = 0.639; ε₁ = 2/3 + 1/9 = 0.778, (3 − 0.778·0.9102)/3 = 0.764; ε₁ = 1.25 ≥ 1, so 3.3(a) does not apply | "≤ 1", strict exactly for N ≥ 2 | N ≥ 1; Check |
| 2.3 step 2 | K = ℚ, 𝔞 = 8ℤ; K = ℚ(i), 𝔞 = ℤ[i] | 8 = 8·2⁰·1; 1 = 1·2^(−1)·√4; minkowskiBound 4 < π·4^R exactly when 4/π < 4^R = 2^(2R), which is the threshold (2/π)·√4 | volumes agree | citation |
| 3.2(c) with r ≥ 1 | r = 0; r = 1; B = I_r; B = diag(2, 0) | r = 0: exponent 1/0 is undefined; r = 1: \|b\| ≥ \|b\|; √r = √r; ‖B‖_F = 2 ≥ √2·0 | holds for r ≥ 1 | r ≥ 1 |
| 10.2(c) | M = 0 with g = 0; M = I₂, g = 1; M = diag(1, 3), g = 0; D_S() (q = 0); D_S(1, 1, 1) | F(0) = −∞ while 0·log₂ 0 is not defined; soft₁(0, 0) = 1 = log₂ 2; max(0, 0) = 0 = 0·log₂ 2; D_S() = 0 has value −∞; W(S)·log₂ 3 = soft_(W(S))(0, 0, 0) | holds for M ≠ 0 and q ≥ 1 | hypotheses |
| 11.3, 12.2 (diagonal bullet) | q = 0; q = 1, c = (1); q = 2, c = (1, 3) over ℚ, s = {3}, t = 1, W(S) = 1 | q = 0: T = 0, the predicates of 11.1 are defined only for nonzero T, and P(0) − H(0) = −∞ − (−∞); q = 1: (1/2)·log₂ 1 = 0 ≤ arch = 0; log₂(2/3) + log₂ √10 = −0.585 + 1.661 = 1.076 ≥ 0.5 | holds for q ≥ 1 | q ≥ 1 |
| Summary, cut prices | zero tensor, g = 0 and g = 1; I₂ across {a}, g = 1 | value −∞ as in 8.4 and `cutPrice` (⊥ when not `IsNonzero`); 1·log₂ 2 = 1 | agrees with 8.4 and the Lean | wording |
| `exists_isSample_cutPrice` docstring | cut sample of 12.1, diag(1, 3), u = \|·\|₃, g = 1 | P = log₂(1 + 1/3) = 0.415 ≤ H = 1 | the docstring describes the README's witness and claims nothing more | wording |

## Checks run

- **Elaboration.** I ran `lake env lean packages/ArithmeticTensorPrices/Suggested.lean` from the content checkout. It gave no errors, only 10 "declaration uses `sorry`" warnings, one per theorem. No `TauCeti.*` object file was missing.
- **Signatures.** I made one scratch copy of the file with `#check @name` for all 31 declarations and for the field `IsFlexiblePrice.nonarchimedean`, and elaborated it once. It gave 0 errors. Each type matches its README statement. No type changed this round: `IsLocalPrice.apply_ofMatrix` has the same binders, only on different lines. The five definitions that drop a section instance (`pad`, `ofMatrix`, `archNorm`, `HasArchObstruction`, `cutWidth`) do not use that instance.
- **Dependency check.** Output:

```
depcheck: 38 roadmaps, 136 edges, 0 problem(s)
```

  It shows no UPWARD and no CYCLE line.
- **Scratch gate.** I put README, Suggested.lean and metadata.toml in a scratch repository and ran `gate . ArithmeticTensorPrices --base HEAD~1`. Every counter is 0, and the result is `OK`.
- **Citations.** `roadmaps resolve` on the edited README finds no cross-roadmap citation and no Lean name that is missing. The worker's list named `IsLocalPrice.apply_ofMatrix`, `IsLocalPrice.hasArchObstruction_ofMatrix` and `IsLocalPrice.heightInequality_ofMatrix`. All three are declared in this roadmap's `Suggested.lean`.

## For the maintainer

- No name that another roadmap cites has changed, and no section id has changed. `additions.json` is still empty, and there is no gap.
- Ownership: no construction was added this round. The new Mathlib citation is a pinned declaration.
- Neither review's "For the human reviewers" section is acted on: scope of unrefereed sources, the licence parallel with openai/math `Price/Defs.lean`, and the OAI26lib folders that are not held.
