<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36756#issuecomment-7792854375 -->
Red team round 2 pass a (claude) of 605b018

Verdict: needs_changes

**Source independence:** 12 passages compared with 2 sources (ATG, ACT), none shared beyond runs of at most six words in statements whose hypotheses can be listed in one way only (2.5 beside ATG Lemma 16.3, ATG line 3945; 9.2(c) beside ACT line 295); largest share OAI26lib, 21 of 46 locator sentences, all folder-level and context only, then ATG with 11 and ACT with 10; contents compared with ATG (its Sections 2, 5, 16 feed Layers 3, 4, 2, in another order) and ACT (Section A1 feeds Layers 8–10): independent; the OAI26lib folders could not be read.

**Research link:** the headline targets isolate statements of two unrefereed 2026 preprints by OpenAI (ATG Theorem 2.1, Lemma 5.2, Lemma 16.3; ACT Section A1, Theorem A.1), with Banaszczyk's transference (1993) and the adelic Minkowski lemma (Cassels 1967) as classical background; rests on the README's Sources convention and on both preprints.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The second Check of 3.5 asserts that the bound of 3.3(a) is below 1 for the rank-one matrix, which fails for N = 1

   A reader who tests the Check at the smallest size finds it false, and 3.5(b) is stated "for every
   c ≥ 1 and N". The Check (README line 321) says: when ε₁ = Σ_(k=1)^(N−1) (N − k)·p^(−ck) < 1, the
   bound of 3.3(a) is (cN − ε₁·log_p e)/(cN) < 1. For N = 1 the sum is empty, ε₁ = 0 < 1, the matrix
   is (1), and the bound is c/c = 1, not below 1; the strict inequality holds exactly when ε₁ > 0,
   that is for N ≥ 2 (for p = 2, c = 1, N = 2: ε₁ = 1/2 and the bound is (2 − 0.7213)/2 ≈ 0.639).
   The conclusion "consistent with rank 1" is unaffected. The smallest change: write "≤ 1, with
   equality only for N = 1", or begin the Check with "For N ≥ 2". Tested on the refuting instance:
   1 ≤ 1 holds.

One finding (P2), two small corrections, no format note. Every finding and correction of the first
round is repaired at this head and no repair introduced an error. The whole README (41 sections)
and the whole Lean file (31 declarations) were read and recomputed again; the one finding is a
strict inequality in a Check that fails in the smallest case.

## The first round, finding by finding

| first-round remark | state at this head | witness |
|---|---|---|
| pass a, F01 (P2): the strict form of 2.3 is GlobalFields 4.2 | repaired | 2.3 now reads "With > in place of ≥ this is the last item of GlobalFields 4.2, applied to the idele whose normalised absolute value at v is 2^(R_v·n_v·[K:ℚ]) and read with D_K = \|d_K\| … 2.3 adds the case of equality (step 4)"; the scope paragraph and the ownership list ("small scalars with the closed bound") agree. On main, the last item of GlobalFields 4.2 is the bound `\|a\| > (2/π)^(r₂) D_K^(1/2)` and a preceding item gives `D_K = \|d_K\|`. Recomputed: the idele has norm 2^([K:ℚ]·Σ n_v R_v), so the two thresholds agree; at K = ℚ, R_2 = −3, R_∞ = 3 the norm is 1, 4.2 does not apply and 2.3 gives ±8. |
| pass a, C01: `IsFlexiblePrice` wider than 8.3 | repaired | the structure has the field `nonarchimedean : IsNonarchimedean v`; `IsLocalPrice.apply_ofMatrix` no longer carries `hv`. No theorem became false: the trivial absolute value is nonarchimedean (if x + y ≠ 0 one of x, y is nonzero, so 1 ≤ max), so `isLocalPrice_cutPrice` still holds, and in `exists_isSample_cutPrice` the hypothesis `hu` with e > 0 bounds u on the integers. |
| pass a, C02 and pass b, C01: the corollary at A = K | repaired | `exists_isSample_cutPrice_self` is gone; the module docstring and the Lean line of 12.1 name one declaration; 12.1 keeps its sentence for A = K. |
| pass a, C03: `hN` unused | repaired | `le_rank_of_add_add_eq_one` has no `1 ≤ N`; the Summary, 3.3 and the docstring say N ≥ 0. At N = 0: left side (q·0 − 0)/(q + b) = 0, rank of the empty matrix 0. |
| pass a, C04: wording of 3.5(b) | repaired | "has the entry 1 at (i, i), a multiple of p^c at (i, j) for i > j, and an entry of absolute value at most p^(−c) at (i, j) for i < j"; no run shared with ATG line 901 beyond single words. |
| pass a, N01 and pass b, N02: 3.1 definitions under the Layer 4 comment | repaired | `IsPClose`, `IsDyadic`, `IsDyadicOfHeight` follow the Layer 3 comment. |
| pass a, N02 and pass b, N01: the density criterion | repaired | 1.1: "read through the inner product: that theorem says that Γ is dense exactly when every real linear functional with integer values on Γ is zero"; the pinned statement of `AddSubgroup.dense_iff_forall_dual_eq_zero` is that one. |
| pass b, C02: needs line of 11.3 | repaired | "SpectralPointsOfPlacedTensors 8.1 (V₁ is monotone, and its value on a triangle)" is in the needs line and in the Dependencies of Layer 11; 8.1 at the supplier's head states both. |
| pass b, C03: page range of ATG Section 16 | repaired | "ATG Section 16 (pp. 75–85) … (Section 16.3, p. 80)". Section 16 opens on p. 75 (ATG line 3739), the trace is taken on p. 80 (ATG line 4044), and the section ends on p. 85. |

## C01 — Step 2 of the route of 2.3 names the library theorem for the ring of integers where the fundamental domain of the ideal 𝔞 is meant

Step 2 (README line 183) gives the volume 2^(−r₂)·|d_K|^(1/2)·N(𝔞) of the fundamental domain of 𝔞
and cites `volume_fundamentalDomain_latticeBasis`. At the pin that theorem
(`Mathlib/NumberTheory/NumberField/Discriminant/Basic.lean`) is the case of O_K, without the factor
N(𝔞); the factor comes from
`NumberField.mixedEmbedding.volume_fundamentalDomain_fractionalIdealLatticeBasis`
(`Mathlib/NumberTheory/NumberField/CanonicalEmbedding/ConvexBody.lean`), which the needs line and
the supplier contracts do not name, and `minkowskiBound` is defined through the ideal's basis. The
computation is right. Add that name to step 2, to the needs line of 2.3 and to the Mathlib
contracts.

## C02 — The scope paragraph says that 2.5 is proved from Mathlib and GlobalNumberFields, and omits the supplier of its main step

The sentence "both are proved from Mathlib and GlobalNumberFields without GlobalFields" (README
line 920) is about 2.3 and 2.5. Step 5 of 2.5 is the covering bound of
GeometryOfNumbersAndQuadraticArithmetic 4.4.14, as the needs line of 2.5 says. The point of the
sentence, that GlobalFields is not used, stands. Write "from Mathlib, GlobalNumberFields and, for
2.5, GeometryOfNumbersAndQuadraticArithmetic 4.4".

## Supplier citations

SpectralPointsOfPlacedTensors was read at the head of its open pull request (4b144f07, unchanged
since the first round); the other suppliers on main (GlobalNumberFields under `Completed/`).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.4, 12.1 | SpectralPointsOfPlacedTensors 1.1 | yes | yes | grouping, padding (`pad`), flattenings of grouped tensors |
| Conventions, 3.4, 9.2, 9.3 | SpectralPointsOfPlacedTensors 1.2 | yes | yes | labels Δ_S(q), wires, products of wires |
| Conventions, 8.2, 8.3 | SpectralPointsOfPlacedTensors 1.3 | yes | yes | placed tensors, one format, products and powers |
| Conventions, 4.1, 9.2 | SpectralPointsOfPlacedTensors 1.4 | yes | yes | (b) both directions of moving a leg; (c) ordinary sums on a nonempty party type, every commutative ring |
| 4.2, 9.3 | SpectralPointsOfPlacedTensors 4.1 | yes | yes | prices (monotone, additive, sum constant on nonzero tensors); the Check on log₂ of a flattening rank |
| 9.3 | SpectralPointsOfPlacedTensors 4.2 | yes | yes | scale 0 gives 0, scale δ > 0 gives δ·log₂ of a spectral point |
| Conventions, 9.3 | SpectralPointsOfPlacedTensors 5.1 | yes | yes | value 0 at zero tensors, conditions (i) and (ii), shared-bit price |
| 6.1, 7.1 | SpectralPointsOfPlacedTensors 6.1 | yes | yes | wire systems, cost, exact supplies, UP |
| 6.1, 7.1 | SpectralPointsOfPlacedTensors 6.2 | yes | yes | (R1), (R3); (R4) rank one has upper price 0 |
| 7.2 | SpectralPointsOfPlacedTensors 6.4 | yes | yes | (R10) for a nonzero tensor with legs at a and b |
| Conventions, 8.5, 9.3, 11.3 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | monotone; segment; triangle, degenerate included |
| 5.1 | SpectralPointsOfPlacedTensors 9.1 | yes | yes | X_w, square terms of widths (u, v) as contractions of four tables, 2^w terms with entries 0, ±1 |
| 9.3 | SpectralPointsOfPlacedTensors 9.2 | yes | yes | cheap resolutions if and only if the four-point inequality at every spectral point |
| 4.1, 4.2, 9.3 | AsymptoticSpectra 3.1 | yes | yes | restriction, tensor rank, flattening ranks monotone |
| 3.4, 4.2, 8.4 | AsymptoticSpectra 3.2 | yes | yes | `flatRank`, a point of the asymptotic spectrum |
| 2.1 | GlobalNumberFields Layer 0 | yes | yes | `normAbs`, `finprod_normAbs_eq_one` at the pin |
| 2.5 | GlobalNumberFields Layer 6 | yes | yes | `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` |
| 2.2 | SubspaceTheorem 0.1, 0.2 | yes | yes | absolute values above a place; the local extension formula |
| Conventions, 2.1 | DiophantineApproximationAndTranscendence 2.5 | yes | yes | `TauCeti.absoluteHeight2`: Euclidean at infinite places, maximum at finite ones, degree-normalised |
| 2.5 | GeometryOfNumbersAndQuadraticArithmetic 4.4.2, 4.4.14 | yes | yes | `latticeCoveringRadius`; 1/2 ≤ μ(L)·λ₁(L*) ≤ n, full lattice, n ≥ 1 |
| 2.3 (locator), scope | GlobalFields 3.3, 4.2 | yes | yes | named as the owner of the strict form; not used by the route |
| 1.2 (prose) | GeometryOfNumbersAndQuadraticArithmetic 4.4 | yes | n/a | neighbour, not used |

## Dependency check

```
depcheck: 38 roadmaps, 136 edges, 0 problem(s)
```

No UPWARD or CYCLE line. SpectralPointsOfPlacedTensors is the line before this roadmap in the merge
order and is an open pull request that adds a new roadmap folder; the other suppliers are on main.

## The adversarial pass

Lean declarations. Contexts: none before the section `ValuedField`
(`{K} [Field K] {X} [DecidableEq X]`); then the section `NumberField`
(`{K} [Field K] [NumberField K] {X} [DecidableEq X]`). The elaborated type of each of the 31
declarations was compared with its README statement; the five definitions whose types drop a
section instance (`pad`, `ofMatrix`: `[Field K]`; `cutWidth`: `[DecidableEq X]`; `archNorm`,
`HasArchObstruction`: `[NumberField K]`) do not use it. In the pinned `TauCeti.CoordTensor`, `+` is
the direct sum; every ordinary sum in the file (`map_sum`, `DyadicLE`, `HasArchObstruction`) is a
sum of coefficient functions, as the Conventions say.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `exists_mem_norm_sub_le_of_forall_dual` (1.2) | route steps for dimension n + 1; Γ = ℤ, x = 1/2, H = 1/2; threshold 1/2 at H = 4 | covolume ratio 4^(n+1) > 2^(n+1); \|s\| ≤ 1/(8⌊J⌋) ≤ 1/(4J); n³ + 1/(64(n+1)), n³ + (n+1)², n³ + 1/(16(n+1)) all ≤ (n+1)³; distance 1/2 ≤ 2; with 1/2 an integer would lie within 1/4 of 1/2 | holds | none |
| `exists_mem_closedBalls` (2.5) | step 4 for general r; K = ℚ(i) | ‖ψβ‖² ≥ r·4^(r₂/r)·2^(2Σ_∞ n_vρ_v)·\|Nβ\|^(2/r), so norm ≥ √r·2^(r₂/r)·r ≥ r^(3/2) and μ(L) ≤ r^(−1/2) ≤ 1; ℚ(i): bound √2·√2·2^ρ/2 = 2^ρ = λ₁(2^ρ·ℤ[i]), threshold log₂ 4 = 2; log₂ of the Lean product is r·Σ n_vρ_v | holds; the Lean hypothesis is the README's | none |
| `IsPClose`, `IsDyadic`, `IsDyadicOfHeight` (3.1) | 1.5·2^(−P) and 2^P + 2^(−P) against 0; sum of two P-close pairs | g ≠ 0 leaves ≥ 2^P − 1.5·2^(−P) > 2^(−P); g = 1, e = 2^(−P); 2^P(g + g′) ∈ 2^(P−1)ℤ[i], error ≤ 2^(−(P−1)) | as README | none |
| `le_rank_of_add_add_eq_one` (3.3(a)) | N = 0; worked I₂; E = 0, b = 0 | 0 ≤ 0; (2 − 0.7213)/2 = 0.639 ≤ 1; qN/q = N | holds | none |
| `flatRank`, `DyadicLE`, `flatRank_le_of_dyadicLE` (4.1, 4.2) | X = (1/2), Y = 0; A = ∅; steps 4–5 | 2^(−n) is n-close to 0 but not 2n-close, so X ⪯₂ 0 fails; a nonzero dyadic x has x^n (cn)-close to 0 only for c ≤ \|v₂(x)\|; valuation of (B⁻¹)^⊗n·G′ ≥ (c − e)n > 0; (c − log₂ r)(N/k′ − 1) ≤ C″ against N/k′ ≥ (r/(2^ε s))^n | holds | none |
| `softMax` (8.1) | (0, 0) at w = 1; (2, 0) at w = 2; (c, −∞); empty; w = 0 | 1; 2·log₂ 3 = 3.170 (variant 4.644); c; ⊥ in both branches; sup | as README | none |
| `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice` | a site of dimension 1; m = 0; F(1) | two nonzero members impossible; ⟨d, 0⟩ has ⊥ = softMax of the empty family; F(1) = 2F(1) finite, so 0 | laws consistent; the entry size is a model at width 0 for every nonarchimedean v | none |
| `cutWidth`, `cutPrice`, `isLocalPrice_cutPrice` (8.4) | each of the nine laws; S across the cut, g > 0 and g = 0; S on one side; zero members; T·0 | rows and columns of members disjoint, ranks add, g·log₂ Σ r_i = soft_g(g·log₂ r_i); g = 0: 0 = sup of zeros; rank 1, 0 = sup; ⊥ contributes 0; ⊥ + x = ⊥ | holds for g ≥ 0 | none |
| `ofMatrix`, `rectDiagonal`, `IsLocalPrice.apply_ofMatrix` (10.2(a)) | r = 0; diag(1, 3) at \|·\|₃^0.7, W = 1; W = 0 | ⊥ = ⊥; log₂(1 + 3^(−0.7)) = 0.549; log₂ v(d₁); needs no ordering of d and no padding law | holds | none |
| `archNorm`, `arch` | (1, 1), (2, 2) over ℚ | 1/2, 3/2 | the README's arch | none |
| `HasArchObstruction`, `IsLocalPrice.hasArchObstruction_ofMatrix` (11.2(b)) | k = 0; g = 0; M = ((5, 2), (2, 1)) | 0 • H(T) = 0 and Z = 0, E = 1 decompose, so the negated ∀ is right; Z = 0 forces 0 ≤ log₂ c₀ − αn; singular values 3 ± 2√2, 0.1716^n < 2^(−2n), saving log₂(2^n/(2^n − 1)) → 0 | holds | none |
| `HeightInequality`, `IsLocalPrice.heightInequality_ofMatrix` (11.2(b)) | s empty; a_v ≥ 0; a_v < 0 | arch(M) ≥ (1/2)·log₂ r by 3.2(c) and Σ_w n_w log₂\|m\|_w ≥ 0; Z = 0 allowed, bound implied; log₂\|m\|_v ≤ r·a_v·(1 − k_n/N) with k_n/N → 0; β_v = n_v·a_v matches `normAbs` = \|·\|_v^(n_v) | holds | none |
| `IsSample`, `exists_isSample_cutPrice` (12.1) | the five flexible laws and the sum law for P_u; diag(1, 3), u = \|·\|₃, g = 1; entries instead of divisors | divisors of a Kronecker product are the products; under B·M·C the partial products of divisors do not grow, and Σ 2^(x_i/g) is monotone for that order; P = log₂(4/3) = 0.415 ≤ H = 1; soft₁(0, 0, 0, 0) = 2 > 0 | holds | none |
| `sum_div_add_arch_ge_of_isSample` (12.2) | diag(1, 3), s = {3}; diag(1, 15), s = {3, 5}, t = (1, 2); I_r | −0.585 + 1.661 = 1.076 ≥ 0.5; −0.585 − 0.943/2 + 3.910 = 2.853 ≥ 0.5; equality; (P − H)/e_v = n_v(P − H)/t_v | holds | none |

README targets (the rows above are not repeated).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 | ℤ + √2ℤ; ℤ × {0}; ℤ(1, 1) + ℤ(1, −1) | dual 0; ℤ × ℝ; (1/2)Γ and ⟨(1/2, 1/2), (1, 1)⟩ = 1 | holds | none |
| 1.3, 1.4 | (b) with A = id; κ empty, y = 1/2, ε = 1/4, C = 4 | 1.2; m² = 4\|ι\|², ‖(u, u′)‖ ≤ 1; test p = 1 gives 1/2, and 1/2 is 1/2 > 1/4 from ℤ[i] | holds | none |
| 1.5 | the mesh (ℤ/17) × 3ℤ | distance 1 > 1/2; dual 17ℤ × (1/3)ℤ; g = f = (0, 1); 16 < 17; conjugates < QD | holds | none |
| 2.1, 2.2 | 1 + i in ℚ(i); (2, 2); 5 over ℚ(i) | −1/2 + 1/2 = 0; 3/2 − 1 = 1/2; 2·(1/2)·(−log₂ 5) | holds | none |
| 2.3 | constant; R_2 = −3, R_∞ = 3; R_2 = −5/2 | 2^(n − r₁ − r₂)/π^(r₂) = (2/π)^(r₂); ±8; no multiple of 8 below 5.66 | holds | C01 |
| 2.4 | (1/2, 1/3); 1/(1 + i) | 6ℤ; 2·1·(1/2) = 1 = log₂ 2, 2 = −i(1 + i)² | holds | none |
| 3.2 | the 2 × 2 example; ((1, 2), (2, 1)); I_r | det 1 ∈ 2⁰ℤ; singular values 3, 1; √r | holds | none |
| 3.3(b), 3.4 | N = 0; J ⊗ I_N | s ≥ (1 − ε²)N, minor ≤ (1 + ε√(N/s))^s; one of aa′ blocks carries ≤ ε²N | holds | none |
| 3.5 | (a) m = 1; p = 2, m = 2, N = 8, q = 40; (b) N = 1 and N = 2 | bound N; ε = 2^(−40.5), bound 4.0000; N = 1: ε₁ = 0, bound 1, not < 1; N = 2: 0.639 | Check of (b) false at N = 1 | S01 |
| 5.1–5.3 | (w, A) = (1, 1); bonds of (b); (c); (d) | m = 1, R = 3, tables ≤ 8, e = −3; 2⌈w/2⌉, w, 2⌊w/2⌋, w, two bits pinned for odd w; table bound 2^((3C₀+A)w), valuation ≥ M + min(0, min e_l) = Aw; ⌊w/2D⌋ + 2⌊w/4D⌋ ≤ ⌊w/D⌋ | holds | none |
| 6.1, 6.2 | square of the one-row table; three rows, b = 0 | 1, −1/2, −1/2, 1/4, total 1/4; 3 ≤ 2⁰ fails and 1.5·2^(−P) is not P-close to 0 | holds | none |
| 7.1–7.3 | δ ≤ 0; binary wire, p = 2; p = 0; N_𝒱 = 1; trivial table | k·cost ≤ (cost − δ)k; rank ≤ N·2^(−(δ/ℓ−η)k\|H\|), ‖E‖ ≤ (N_𝒱·2^(−p))^(k\|H\|) < 1; empty word set; r < 1 forces r′ = 0 against r′ ≥ 1; criterion exactly for δ ≤ 0 | holds | none |
| 9.1–9.3 | (3, 1) ⊗ (1/9) at \|·\|₃; cut price on {a, b, c}; unit square | log₂ 9; d_W = (g, g, 0); sum constant W(S)·log₂ 2, scale F(Δ_S(2)) = W(S); V₁ = 2, d_Φ = ‖i − j‖/2, √2 > 1 | holds | none |
| 10.1 | (3, 6); diag(1, 3) at ε = 1/2 and 1/3; ((0, 1), (1, 0)); route 2 | d₁ = 3; one divisor above 1/2, rank Z = 1; strictness needed; largest entry off the diagonal; zero padding rows force zero entries of L⁻¹ in the first r columns | holds | none |
| 11.2(a), 11.3 | one site; sign average; three collinear points and one off the line | arch ≤ −α < 0 impossible; mean of Σ_w ‖E″‖²/‖E‖² is r₁ + r₂; V₁ = 1 and 1.207 | holds | none |
| 12.1 raw cost, 12.2 one site and diagonal, 12.3 | diag(1, π); D_S(c); T = 30 | g against g·log₂(1 + \|π\|^(t/g)) < g; ‖T‖_w² ≥ q·\|m\|_w^(2/q); places 3, 5 fail, 2 gives exactly −1, 2 < 4.907 | holds | none |

## Verified sound

- 31 declarations of `Suggested.lean` read (10 theorems, 21 definitions and structures); no sorry'd
  data, no `set_option`, no `lemma`, imports by module; every name appears in the README.
- 41 README sections read in full with their routes; every Check that states a number recomputed.
- Headline theorems: the seven of the Summary are all stated in the Lean file, none through a
  stand-in. No padding remains after the first round: each of the ten theorems needs its route.
- 16 source locators verified: in ATG, Theorem 2.1, Definition 5.1, Lemma 5.2, the example after
  Theorem 6.1, Section 16 (p. 75 to p. 85), Section 16.2 with display (16.4) and the remark after
  it (p. 78), Lemma 16.3 (p. 78), the trace in Section 16.3 (p. 80); in ACT, Section A1 (pp. 5–6),
  the soft maximum (p. 6), Theorem A.1 (1), (2), (3) (p. 6), the paragraph before it (p. 6), the
  values after it (p. 7), Lemma A.6 (p. 12).
- 22 rows of supplier citations checked (table above); none missing, none written as if supplied.
- Pinned declarations opened in this pass: `TauCeti.CoordTensor` with its operations,
  `Matrix.kroneckerPi`, `ZLattice.dual`, `ZLattice.mem_dual`, `ZLattice.covolume_dual`,
  `AddSubgroup.dense_iff_forall_dual_eq_zero`, `TauCeti.GlobalNumberFields.Place`,
  `normalizedAbsValue`, `normAbs` (the [K : ℚ]-th root of the normalised value),
  `finprod_normAbs_eq_one`, `TauCeti.absoluteHeight2`, `TauCeti.softMaximum`, the normed field on
  the adic completion with `NumberField.FinitePlace.norm_def`,
  `NumberField.mixedEmbedding.minkowskiBound`, `exists_ne_zero_mem_ideal_lt`,
  `convexBodyLT_volume`, `volume_fundamentalDomain_latticeBasis`. The pinned Tau Ceti has no
  flattening rank, `IsNonzero` or `pad` for coordinate tensors.
- Ownership: no roadmap on main or open states flexible or local prices, block discounts,
  P-closeness, transference for subgroups, or elementary divisors over a valuation ring in absolute
  values; no declaration of the Lean file has a fully qualified name used by another roadmap.
- Policy: the pull request changes only the package folder; `additions.json` is empty; the README
  and the Lean file have no gap, no pull-request number and no machine path.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are uncertified and were not opened; all three are background and
  no route uses them.
- OAI26lib: the 21 sentences "OAI26lib (folder …) treats the topic, as context only" could not be
  checked, since only one file of that library is held (the definitions of the Price folder, opened in this pass for the licence remark below).
- No Lean was run; types were read from the elaborated signatures at this head.
- Ownership against the other packages on the board was checked by a search of their READMEs for
  the price vocabulary only.

Source independence: 12 passages compared with 2 sources (ATG, ACT), none shared beyond runs of at most six words in statements whose hypotheses can be listed in one way only (2.5 beside ATG Lemma 16.3, ATG line 3945; 9.2(c) beside ACT line 295); largest share OAI26lib, 21 of 46 locator sentences, all folder-level and context only, then ATG with 11 and ACT with 10; contents compared with ATG (its Sections 2, 5, 16 feed Layers 3, 4, 2, in another order) and ACT (Section A1 feeds Layers 8–10): independent; the OAI26lib folders could not be read.

Research link: the headline targets isolate statements of two unrefereed 2026 preprints by OpenAI (ATG Theorem 2.1, Lemma 5.2, Lemma 16.3; ACT Section A1, Theorem A.1), with Banaszczyk's transference (1993) and the adelic Minkowski lemma (Cassels 1967) as classical background; rests on the README's Sources convention and on both preprints.

## Source issues

- none

## For the human reviewers

- **Scope.** The sources that locate the roadmap's notions, ATG and ACT, are unrefereed preprints of December 2026 with a corporate author; 21 of 41 sections cite no published source (README Conventions, "Sources").
- **Licence.** `IsFlexiblePrice` and `IsLocalPrice` have the shape of the price structures of openai/math, `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Defs.lean` (`FlexPrice`, `Price`; same fields `width_nonneg`, `width_singleton`, OAI26lib lines 41–61); the manifest records the repository as an author page, and Apache-2.0 in the note on ATG.
- **Not tested.** OAI26lib has the largest share of locator sentences; its folders could not be read, so wording and arrangement of Layers 1, 3, 5–7, 11 and 12 were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "605b01848a73ffde1bdb56d7ae38fd9a19af0e40", "job": "RT-ArithmeticTensorPrices~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
