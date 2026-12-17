<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36756#issuecomment-7791752238 -->
Red team round 1 pass b (claude) of 5745547

Verdict: accepted

**Source independence:** 12 passages compared with 3 sources (ATG, ACT, OAI26lib), none shared beyond short forced phrases (at most six consecutive words, "after deleting zero rows and columns", ATG line 252); largest share ATG and ACT, about 11 of 22 page locators each; contents compared with ATG: independent (Layers 1, 5–7 and 8–12 have no counterpart in its section order; Layer 3 ↔ §2 and Layer 4 ↔ §5.1 only, and Layer 2 draws on §16.2, out of order).

**Research link:** Layers 3–4 are the two-error rank bound and the comparison of ATG (OpenAI 2026, Theorem 2.1, Definition 5.1, Lemma 5.2); Layers 8–12 are the rules of ACT Theorem A.1 (OpenAI 2026); Layer 1 relates to Banaszczyk's transference (1993); rests on the README and on ATG and ACT, both unrefereed.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and two format notes, none blocking. No finding (P1 or P2)
survived verification: every stated result I recomputed holds as stated and as typed, every supplier
section and pinned declaration cited exists and says what is used, and the direction check is clean.

## C01 — The second cut-sample theorem of the Lean file is the first one at A = K, so it asks an implementer for nothing new

`exists_isSample_cutPrice_self` (`Suggested.lean`, the last-but-one theorem of Layer 12) is
`exists_isSample_cutPrice` applied to `ι = RingHom.id K` and the absolute value
`u = normAbs v ^ e`. That `u` is a power of the nonarchimedean `adicAbv`, which the pinned Tau Ceti
builds as an absolute value (`AbsoluteValue.nonarchRpow`, used in
`TauCeti/NumberTheory/NumberField/InfinitePlace/Basic.lean`); the hypothesis `hu` is then an
identity of real powers. So the declaration follows from the one before it by one instantiation and
one library construction. The smallest change is to delete it from `Suggested.lean`; the README
keeps the statement in 12.1 ("For A = K and ι the identity, u = |·|_v^t is such an absolute value")
and in the headline list, and the module docstring and the `Lean:` line of 12.1 then name one
declaration instead of two.

## C02 — The needs line of 11.3 omits the supplier section its last sentence and step 4 use

The statement of 11.3 ends with a claim about the width V₁ of ℝ² (W(S) = W({a, b}) exactly when S
lies on the segment), and step 4 of the route proves it from monotonicity of V₁ and the value of V₁
on a triangle. Both are SpectralPointsOfPlacedTensors 8.1 (monotone; half the perimeter of a
triangle, degenerate triangles included). The `*Needs:*` line of 11.3 (README line 787) lists
"2.1, 10.2(c), 11.1, 11.2" only, while the supplier contracts further down do say that 8.1 is used
in 11.3. Add "SpectralPointsOfPlacedTensors 8.1" to the needs line and to the layer's Dependencies
sentence for 11.3.

## C03 — The page range given for the trace argument of ATG Section 16 stops before the trace is taken

The locator of 1.5 (README line 114) reads "ATG Section 16 (pp. 75–79), where a field trace of a
scalar multiple of a tensor power is taken". Section 16 runs from p. 75 to p. 85 (Section 17 begins
on p. 85). Page 75 only announces the trace; the multiplier is chosen in 16.2 (pp. 78–79) and the
trace itself is taken in 16.3 (p. 80, the step that chooses the multiplier and takes the trace,
ATG line 4044) and again in 16.4 (pp. 83–84). A reader who stops at p. 79 does not reach it.
Write "ATG Section 16 (pp. 75–85)", or "Sections 16.2–16.4 (pp. 78–85)".

## N01 — The library's density criterion is stated with linear functionals, not with `ZLattice.dual`

1.1 says that "Γ is dense exactly when Γ* = 0, which is Tau Ceti
`AddSubgroup.dense_iff_forall_dual_eq_zero`". At the pin that theorem
(`TauCeti/Algebra/Module/ZLattice/DenseSubgroup.lean`) reads: dense if and only if every real linear
functional with integer values on the subgroup is zero. In an inner product space the two agree by
the Riesz identification; a clause saying so would save the implementer a search.

## N02 — Three definitions of Layer 3 stand under the Layer 4 heading of the Lean file

`IsPClose`, `IsDyadic` and `IsDyadicOfHeight` carry the docstring "README 3.1" but follow the
comment `/-! ## Layer 4: The two-error comparison -/`. They are needed only by `DyadicLE`, so the
place is defensible; the heading could say "Layers 3–4" or the three could move above it.

## Questions for the author

- 1.2 cites "Ban93, (2.2), p. 632" for the sharper bounds; GeometryOfNumbersAndQuadraticArithmetic
  4.4.13–4.4.14 cite the same paper as "Theorem 2.1 and proof, pp. 631–632". Ban93 is uncertified
  and I could not open it, so I do not know whether (2.2) is the display inside Theorem 2.1. If it
  is not, align the locator with the supplier's.

## Dependency check

Output of the direction check for this README against the merge order:

```
depcheck: 38 roadmaps, 136 edges, 0 problem(s)
```

No UPWARD or CYCLE line. SpectralPointsOfPlacedTensors is immediately before this roadmap in the
merge order and is an open pull request that adds a new roadmap folder; the other five suppliers
are on main (GlobalNumberFields under `Completed/`).

## Supplier citations

Checked against main for AsymptoticSpectra, GlobalNumberFields, SubspaceTheorem,
DiophantineApproximationAndTranscendence, GeometryOfNumbersAndQuadraticArithmetic and GlobalFields,
and against the open head of SpectralPointsOfPlacedTensors (4b144f07).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 8.2, 8.3 | SpectralPointsOfPlacedTensors 1.1, 1.3 | yes | yes | grouping, `pad`, placed tensors, products and powers |
| Conventions, 3.4, 9.2 | SpectralPointsOfPlacedTensors 1.2 | yes | yes | labels, wires, flattening ranks of labels and of products of wires, Δ_S ≤ Δ_S′, E_ac ≤ E_ab ⊗ E_bc; the Check with ranks 2, 4, 2 is there too |
| Conventions, 4.1, 9.2 | SpectralPointsOfPlacedTensors 1.4 (b), (c) | yes | yes | moving a leg; ordinary sums as restrictions of direct sums, over every commutative ring |
| 4.2, 9.3 | SpectralPointsOfPlacedTensors 4.1 | yes | yes | prices with a sum constant; the Check that log₂ of a flattening rank is a price with sum constant 1 |
| 9.3 | SpectralPointsOfPlacedTensors 4.2 | yes | yes | scale δ > 0 gives H = δ·log₂ F with F a spectral point; δ = 0 gives 0 |
| Conventions, 9.3 | SpectralPointsOfPlacedTensors 5.1 | yes | yes | price systems are 0 at zero tensors and zero on single points; conditions (i), (ii) |
| 6.1, 7.1, Conventions | SpectralPointsOfPlacedTensors 6.1 | yes | yes | wire systems, cost, exact supply, UP, "width of a set" as a number |
| 6.1, 7.1 | SpectralPointsOfPlacedTensors 6.2 (R1), (R3), (R4) | yes | yes | |
| 7.2 | SpectralPointsOfPlacedTensors 6.4 (R10) | yes | yes | UP = d(a, b)·log₂ rank for legs at a and b |
| Conventions, 8.5, 9.3 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | V₁ of a segment and of a triangle, monotone; also used by 11.3 (C02) |
| 5.1 | SpectralPointsOfPlacedTensors 9.1 | yes | yes | X_w, square terms as contractions of four tables, the exact resolution with entries 0, ±1 |
| 9.3 | SpectralPointsOfPlacedTensors 9.2 | yes | yes | the four-point criterion, an equivalence |
| 4.1, 4.2, 9.3 | AsymptoticSpectra 3.1 | yes | yes | `CoordTensor`, `restrictLE`, `tensorRank`; monotonicity of flattening ranks is its Lemma G |
| 3.4, 4.2, 8.4 | AsymptoticSpectra 3.2 | yes | yes | `flatRank`, multiplicative, monotone |
| 2.1 | GlobalNumberFields Layer 0 | yes | yes | normalised absolute values and the product formula; `finprod_normAbs_eq_one` is at the pin |
| 2.5 | GlobalNumberFields Layer 6 | yes | yes | `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` |
| 2.2 | SubspaceTheorem 0.1 | yes | yes | absolute values above a place, `AbsoluteValue.LiesOver` |
| 2.2 | SubspaceTheorem 0.2 | yes | yes | the local extension formula is the last paragraph of 0.2 |
| Conventions, 2.1 | DiophantineApproximationAndTranscendence 2.5 | yes | yes | `normAbs` as the degree-normalised adapter; `TauCeti.absoluteHeight2` |
| 2.5 | GeometryOfNumbersAndQuadraticArithmetic 4.4.2 | yes | yes | `latticeCoveringRadius` |
| 2.5 | GeometryOfNumbersAndQuadraticArithmetic 4.4.14 | yes | yes | 1/2 ≤ μ(L)·λ₁(L*) ≤ n for a full lattice of rank n ≥ 1 |
| 2.3 (prose) | GlobalFields 3.3 | yes | n/a | named as a neighbour, not used |
| 1.2 (prose) | GeometryOfNumbersAndQuadraticArithmetic 4.4 | yes | n/a | named as the owner of the lattice bounds, not used |

## The adversarial pass

Lean declarations (12 theorems, 21 definitions; contexts: none before the section `ValuedField`
with `{K} [Field K] {X} [DecidableEq X]`, then the section `NumberField` with
`{K} [Field K] [NumberField K] {X} [DecidableEq X]`). I compared the elaborated type of each with
its README statement; the five definitions that drop a section instance (`pad`, `ofMatrix` drop
`[Field K]`; `cutWidth` drops `[DecidableEq X]`; `archNorm`, `HasArchObstruction` drop
`[NumberField K]`) do not need it: none of them sums over the places or divides.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `exists_mem_norm_sub_le_of_forall_dual` (1.2) | Γ = ℤ ⊂ ℝ, x = 1/2: H = 1/2, then threshold 1/2 with H = 4; Γ = ℤⁿ; Γ = ℤ + √2ℤ; induction steps of the route | only test y = 0, bound n²/H = 2 ≥ 1/2; with threshold 1/2 the conclusion would put an integer within 1/4 of 1/2 (false, so 1/8 matters); steps: n³ + 1/(64(n+1)), n³ + (n+1)², n³ + 1/(16(n+1)) are each ≤ (n+1)³; covolume ratio 4^(n+1) > 2^(n+1) | holds | none |
| `exists_mem_closedBalls` (2.5) | K = ℚ; K = ℚ(i) with only ρ_∞ ≠ 0 | ℚ: progression of step m = 1/ΠR_p, interval of half-length R_∞ ≥ m meets it; ℚ(i): bound of step 4 is √2·2^(1/2)·2^ρ·4^(−1/2) = 2^ρ, equal to λ₁ of 2^ρ·ℤ[i]; threshold log₂(2·2) = 2; Lean product ΠR_v·ΠR′^mult = 2^(r·Σ n_v ρ_v) | holds; Lean hypothesis is the README's | none |
| `le_rank_of_add_add_eq_one` (3.3(a)) | the worked I₂; E = 0, b = 0; N = 1 | (2 − 0.5·1.4427)/2 = 0.639 ≤ 1; qN/q = N; exponent comparison q(N − R) − bR ≤ ε₁·log_p e | holds | none |
| `IsPClose`, `IsDyadic`, `IsDyadicOfHeight` (3.1) | 1.5·2^(−P) against 0; 2^P + 2^(−P) against 0 | g ≠ 0 leaves error ≥ 2^P − 1.5·2^(−P) > 2^(−P) for P ≥ 1; g = 1, e = 2^(−P) | definitions are the README's | none |
| `flatRank`, `DyadicLE`, `flatRank_le_of_dyadicLE` (4.1, 4.2) | I_N against ⟨1⟩ with the rank-one matrix (2^(cn(i−j))); X = 0; steps 4–5 of the route | entries reach 2^(cn(N^n − 1)), not 2^(Cn); rank 0 ≤ anything; valuation of (B⁻¹)^⊗n·G′ ≥ (c − e)n > 0; (c − log₂ r)(N/k′ − 1) ≤ C″ against N/k′ → ∞ | holds; rank needs no finiteness of the column type (`Matrix.rank` is `cRank.toNat` at the pin) | none |
| `softMax` (8.1) | (0, 0) at w = 1; (2, 0) at w = 2; (c, −∞); empty family; w = 0 | 1; 2·log₂ 3 = 3.170 (the wrong variant gives 4.644); c; ⊥ in both branches; sup | is the README's soft_w, and the library's `softMaximum` at β = ln 2/w | none |
| `IsBlockFamily`, `IsFlexiblePrice`, `IsLocalPrice` (8.2–8.4) | entry size at width 0 and at W(S) > 0; m = 0; equal members; a site of dimension 1 | sum of a block family has the entries of its members; Δ_S(q) would need W(S)·log₂ q = 0; F(0) = ⊥ = soft of the empty family; two equal nonzero members are not a block family on a nonempty S | laws are consistent and have models | none |
| `cutWidth`, `cutPrice`, `isLocalPrice_cutPrice` (8.4) | S meeting both sides; S on one side; S empty; g = 0; padding; scaling by c | ranks add, g·log₂ Σ r_i = soft_g(g·log₂ r_i); rank 1, max of zeros; scalar, rank 1; all values 0; rank unchanged; log₂ 1 = 0 | holds for g ≥ 0 | none |
| `ofMatrix`, `rectDiagonal`, `IsLocalPrice.apply_ofMatrix` (10.2(a)) | r = 0; diag(1, 3) at \|·\|₃^0.7 with W = 1; W = 0; trivial v | both sides ⊥; log₂(1 + 3^(−0.7)) = 0.549; log₂ v(d₁); g·log₂ r | holds; `IsNonarchimedean` is what makes U⁻¹, V⁻¹ integral | none |
| `archNorm`, `arch` | (1, 1) and (2, 2) over ℚ; I_r | 1/2 and 3/2; (1/2)·log₂ r | the README's arch | none |
| `HasArchObstruction`, `IsLocalPrice.hasArchObstruction_ofMatrix` (11.2(b)) | k = 0; r = 1; g = 0; M = ((5, 2), (2, 1)) | k = 0 always decomposes (E = 0, Z = 1), so the negated ∀ is right; k_n < 1 forces Z′ = 0 and ‖M‖_w^n ≤ 2^(−αn) contradicts arch ≥ 0; singular values 3 ± 2√2, error 0.172^n saves log₂(2^n/(2^n − 1)) → 0, no rate γ | holds | none |
| `HeightInequality`, `IsLocalPrice.heightInequality_ofMatrix` (11.2(b)) | s empty; β_v ≥ 0; g = 0; I_r | (1/2)·log₂ r ≤ arch(M) from 3.2(c); Z = 0 works and the bound is implied; Z = 0 forced, β_v ≥ n_v·log₂ max\|M_x\|_v; equality | holds | none |
| `IsSample`, `exists_isSample_cutPrice`, `exists_isSample_cutPrice_self` (12.1) | diag(1, 3), u = \|·\|₃, g = 1; the entrywise variant on ((1,1),(1,1)); g = 0; S on one side | P = log₂(4/3) = 0.415 ≤ H = 1; entrywise soft₁ = 2 > H = 0; P is the entry size, H = 0; column, one divisor | holds; u is nonarchimedean because it is ≤ 1 on ℤ | C01 |
| `sum_div_add_arch_ge_of_isSample` (12.2) | diag(1, 3), s = {3}; diag(1, 15), s = {3, 5}, t = (1, 2); I_r | −0.585 + 1.661 = 1.076 ≥ 0.5; −0.585 − 0.943/2 + 3.910 = 2.853 ≥ 0.5; 0 + (1/2)·log₂ r, equality | holds (the proof uses only that P_v is a local price for u_v, not P_v ≤ H) | none |

README targets (41 sections; the rows of the Lean table above are not repeated).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 | ℤ + √2ℤ; ℤ × {0}; ℤ(1,1) + ℤ(1,−1) | dual 0; dual ℤ × ℝ; dual (1/2)Γ, ⟨(1/2,1/2), (1,1)⟩ = 1 | holds | N01 |
| 1.3, 1.4 | (b) with A = id; 1.4 with κ empty, y = 1/2, ε = 1/4, C = 4 | reduces to 1.2; test p = 1 gives 1/2, hypothesis fails, and 1/2 is 1/2 > 1/4 from ℤ[i]; ‖(u, u′)‖ ≤ 4\|ι\|²/C ≤ 1 | holds | none |
| 1.5 | the mesh (ℤ/17) × 3ℤ | distance 1 > 1/2; y = (0, 1/3), g = f = (0, 1); \|I\|·QH·B = 48 < QD = 51 | holds | C03 |
| 2.1, 2.2 | 1 + i in ℚ(i); 5 and 2 over ℚ(i) | −1/2 + 1/2 = 0; 2·(1/2)·(−log₂ 5); −1 | holds | none |
| 2.3 | R_2 = −3, R_∞ = 3; R_2 = −5/2 | a = ±8 on the boundary; no multiple of 8 below 5.66; constant: 2^r·2^(−r₂)/(2^(r₁)π^(r₂)) = (2/π)^(r₂) | holds | none |
| 2.4 | (1/2, 1/3) over ℚ; 1/(1 + i) | 6ℤ; norm 2 = 2^(2·1·(1/2)) | holds | none |
| 3.2 | the 2 × 2 example; ((1,2),(2,1)); I_r; k = 0 and k = N | det = 1 ∈ ℤ; singular values 3, 1; √r = √r; \|det A\| ≤ ‖E‖^N and ≤ ‖A‖^N | holds | none |
| 3.3(b), 3.4, 3.5 | ε = 0; p = 2, m = 2, N = 8, q = 40 | N; ‖E‖_F² = 4·2^(−80), bound 4.0000 = rank; b = c(N − 1) gives a bound < 1 for the rank-one matrix | holds | none |
| 5.1–5.3 | (w, A) = (1, 1); bonds in (b); floors in (d) | m = 1, R = 3, height 3; 2⌈w/2⌉, 2⌊w/2⌋, w, w; ⌊w/2D⌋ + 2⌊w/4D⌋ ≤ ⌊w/D⌋; table bound 2^((3C₀+A)w) | holds | none |
| 6.1, 6.2 | the one-row table squared; three rows with b = 0 | entries 1, −1/2, −1/2, 1/4, total 1/4; total 1.5·2^(−P), not P-close to 0 | holds | none |
| 7.1–7.3 | δ ≤ 0; one binary wire, p = 2; p = 0 | trivial discount; rank bound N·2^(−(δ/ℓ−η)k\|H\|), ‖E‖ ≤ (N_𝒱·2^(−p))^(k\|H\|) < 1; empty word set | holds | none |
| 9.1–9.3 | (3, 1) ⊗ (1/9) at \|·\|₃; cut price on {a, b, c}; unit square | log₂ 9; d_W = (g, g, 0); V₁ = 2, d_Φ = ‖i − j‖/2, √2 > 1 | holds | none |
| 10.1 | (3, 6); diag(1, 3) with ε = 1/2 and 1/3; ((0,1),(1,0)) | d₁ = 3; one divisor above 1/2, rank Z = 1; strictness needed; largest entry off the diagonal | holds | none |
| 11.2(a), 11.3 | one site; three collinear points and one off the line | arch ≤ −α contradiction; V₁ = 1 and 1.207; sign average gives the constant [K : ℚ]^(1/2) | holds | C02 |
| 12.1 raw cost, 12.3 | diag(1, 3), t = 0.7; T = 30 over ℚ | R = 1 against 0.549; places 3 and 5 fail, 2 does not, 2 < log₂ 30 = 4.907 | holds | none |

## Verified sound

- 33 declarations of `Suggested.lean` read (12 theorems, 21 definitions and structures), each
  elaborated type compared with its README statement; no sorry'd data, no `set_option`, no `lemma`,
  no bare `import Mathlib`, every name appears in the README.
- 41 README targets read in full with their routes; 103 Check bullets read, every one that states a
  number recomputed (the tables above list the values).
- Headline theorems: the seven of the README's list are all stated in the Lean file, none through a
  stand-in. Padding: one declaration (C01).
- 18 source locators verified against the texts: 8 in ATG (Theorem 2.1 p. 6, Definition 5.1 and
  Lemma 5.2 p. 12, the example after Theorem 6.1 p. 19, Section 16.2 with display (16.4) and the
  remark after it p. 78, Lemma 16.3 pp. 78–79, the range of Section 16), 7 in ACT (Section A1
  pp. 5–6, Theorem A.1 (1)–(3) p. 6, the paragraphs before and after it pp. 6–7, Lemma A.6 p. 12),
  3 in OAI26lib (file Defs.lean of the Price folder: block families, flexible prices on arbitrary
  site types, homogeneous plane prices). Page markers agree with the printed page numbers in ATG and
  ACT.
- 23 sibling citations checked (table above); 0 missing, 0 written as if supplied.
- About 75 pinned declarations named in the README found in the files the supplier contracts give
  for them; statements opened for `ZLattice.dual`, `ZLattice.covolume_dual`,
  `Matrix.exists_smith_normal_form_of_preValuationRing`, the two divisibility theorems of
  `InvariantFactor.lean`, `ValuationSubring.exists_eq_mul_diagonal_mul` (no ordering, as 10.1 says),
  `Matrix.abv_det_le_prod_of_le`, `Matrix.abs_det_le_prod_sum_abs`, `TauCeti.softMaximum`,
  `normAbs` (the [K : ℚ]-th root of the normalised value, so `|·|_v^(n_v)` as the Conventions say),
  `finprod_normAbs_eq_one`, `absoluteHeight2`.
- Ownership: no roadmap on main or open states local or flexible prices, block discounts, the
  archimedean obstruction, or elementary divisors over a valuation ring in absolute values; the
  neighbours the scope section names own what it says they own. Tau Ceti at the pin has no
  `flatRank`, `IsNonzero` or `pad` for coordinate tensors, so the three restated definitions
  duplicate nothing importable. No fully qualified name of the Lean file occurs in another roadmap.
- Policy: the pull request changes only the package folder; `additions.json` is empty and the README
  has no gap, no pull-request number and no machine path.

Source independence: 12 passages compared with 3 sources (ATG, ACT, OAI26lib), none shared beyond
short forced phrases (at most six consecutive words, "after deleting zero rows and columns", ATG
line 252); largest share ATG and ACT, about 11 of 22 page locators each; contents compared with ATG:
independent (Layers 1, 5–7 and 8–12 have no counterpart in its section order; Layer 3 ↔ §2 and
Layer 4 ↔ §5.1 only, and Layer 2 draws on §16.2, out of order).

Research link: Layers 3–4 are the two-error rank bound and the comparison of ATG (OpenAI 2026,
Theorem 2.1, Definition 5.1, Lemma 5.2); Layers 8–12 are the rules of ACT Theorem A.1 (OpenAI 2026);
Layer 1 relates to Banaszczyk's transference (1993); rests on the README and on ATG and ACT, both
unrefereed.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are uncertified; their locators ("(2.2), p. 632", "Chapter IV §2",
  "§§13–15") were not opened. All three are cited as background only, and no route uses them.
- OAI26lib: only the file Defs.lean of the Price folder is in the cache. The sentences "OAI26lib
  (folder …/Transcendence/Arith | …/Tensor/Robust | …/Tensor/Dual | lean/OAI/NumberTheory/ABC/Cost)
  treats the topic" (1.1–1.5, 3.1, 5.1–7.3, 11.1, 12.1, 12.3) could not be checked. They are context
  only.
- No Lean was run in this pass; elaboration was read from the elaborated signatures at this head.
- Ownership against the board's other packages was checked only for ArithmeticTensorPricesPartII
  (it exists as a package, as the Downstream section says) and SpectralPointsOfPlacedTensors.

## Source issues

- none

## For the human reviewers

- **Scope.** The two sources that locate the roadmap's notions, ATG and ACT, are unrefereed
  preprints of December 2026 with a corporate author; 21 of 41 sections cite no published source
  (README Conventions, "Sources"). The routes are written out in full.
- **Licence.** `IsLocalPrice` in `Suggested.lean` has the shape of `Price` in openai/math,
  `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Defs.lean`: same field names
  `width_nonneg`, `width_singleton`, same `WithBot ℝ` values and `Finset.univ.sup` at width 0.
- **Licence.** ATG, ACT and OAI26lib are read from the repository openai/math (recorded as an
  author page); I found no licence statement in the cached texts.
- **Not tested.** Wording and arrangement were not compared with Ban93, Weil1974 or Cassels1967
  (no text); they carry 7 mentions, all background.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5745547f685b82244cdc896df91d3001bf48d0f4", "job": "RT-ArithmeticTensorPrices~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
