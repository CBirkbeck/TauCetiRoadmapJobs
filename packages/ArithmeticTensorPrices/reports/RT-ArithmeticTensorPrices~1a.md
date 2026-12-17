<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/36756#issuecomment-7791478893 -->
Red team round 1 pass a (claude) of 5745547

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources (ATG, ACT, the one held file of OAI26lib), none shared beyond a run of six words (one sentence shape, C04); largest share OAI26lib, 21 of about 50 locator sentences, all folder-level and context only, then ATG with 13; contents compared with ATG (its Sections 2, 5, 16 feed Layers 3, 4, 2 in another order) and ACT (Section A1 feeds Layers 8–10): independent; the other OAI26lib folders could not be read.

**Research link:** the headline targets restate or isolate statements of two unrefereed 2026 preprints by OpenAI (ATG Theorem 2.1, Lemma 5.2, Lemma 16.3; ACT Section A1 and Theorem A.1), with Banaszczyk's transference (1993) and the adelic Minkowski lemma (Cassels 1967) as classical background; this rests on the README's Sources convention and on both preprints.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The strict form of 2.3 (small scalars, with the constant (2/π)^(r₂)·|d_K|^(1/2)) is already stated in GlobalFields §4.2, while 2.3 and the scope section say that GlobalFields gives no constant and list the statement as owned here

   A reader of 2.3 (the locator sentence, line 176) and of the scope paragraph (line 920: "GlobalFields 3.3 states the adelic Minkowski lemma with an unspecified constant … 2.3 and 2.5 are explicit forms for number fields") concludes that no roadmap states the explicit constant, and the ownership list (line 909) claims "small scalars" for this roadmap. On main, `TauCetiRoadmap/GlobalFields/README.md` §4.2 ("Additive measures"), last item of its list, states: with the set `‖x_v‖_v ≤ 1/2` at real places and `|x_v| ≤ 1/2` at complex places, every idele `a` with `|a| > (2/π)^(r₂)·D_K^(1/2)` has an `x ∈ K^×` with `‖x‖_v ≤ ‖a_v‖_v` at all `v`, and the item before it gives `D_K = |d_K|` for a number field. For the idele with `‖a_v‖_v = 2^(R_v·n_v·[K:ℚ])` its norm is `2^([K:ℚ]·Σ_v n_v R_v)`, so this is 2.3 with `>` in place of `≥`: the same constant, the same conclusion, the value-group hypothesis automatic. The Checks of GlobalFields Layer 4 even compute the same values (1 for ℚ, 4/π for ℚ(i)). So one statement has two owners, and the sentence about GlobalFields is true of §3.3 only.

   What 2.3 adds is the boundary case and the route from Mathlib alone: at `K = ℚ`, `R_2 = −3`, `R_∞ = 3` the idele norm is `1 = (2/π)^0·1`, GlobalFields §4.2 does not apply (it needs `> 1`), and 2.3 gives `a = ±8`. The smallest repair keeps the statement and its route and changes three sentences: in 2.3 say that the strict inequality is GlobalFields §4.2 (its last item, with `D_K = |d_K|`) and that 2.3 adds equality (step 4) and a route through Mathlib's Minkowski bound for ideals; in the scope paragraph replace "with an unspecified constant" by "3.3 with an unspecified constant and §4.2 with the constant (2/π)^(r₂)·|d_K|^(1/2) for the strict inequality"; and in the ownership list narrow "small scalars" to its closed form. GlobalFields §4.2 then goes into the list of sections cited (it is on main, so the direction of supply is unchanged). 2.5 has no such second owner: GlobalFields §3.3 states strong approximation without radii.

One finding (P2), four small corrections, two format notes. The mathematics of all 41 sections and of the 11 theorems of `Suggested.lean` was recomputed and no false statement was found; the finding is about ownership.

## C01 — `IsFlexiblePrice` does not ask the absolute value to be nonarchimedean, though 8.3 defines flexible prices only for such v

8.3 (line 564) takes v nonarchimedean, and its first Check shows why. The Lean structure (`Suggested.lean`, line 204) takes any `AbsoluteValue K ℝ`, so `IsFlexiblePrice`, `IsLocalPrice` and `IsSample` are wider than the README's notions. No stated theorem becomes false: `isLocalPrice_cutPrice` is for the trivial absolute value, `IsLocalPrice.apply_ofMatrix` carries `IsNonarchimedean v`, and in the sample statements `u` restricts to a positive power of `normAbs` at a finite place, hence is bounded on ℤ. Either add `IsNonarchimedean v` as a field, or say in the docstring and in the "Formal statements" paragraph that the Lean predicate omits it and where each theorem recovers it.

## C02 — `exists_isSample_cutPrice_self` is the case A = K of `exists_isSample_cutPrice`

With ι the identity, the only extra step is the absolute value `u = normAbs v ^ e` on K, which the pinned Tau Ceti builds (`AbsoluteValue.nonarchRpow` with `AbsoluteValue.nonarchRpow_apply`, in `TauCeti/Analysis/AbsoluteValue/Nonarchimedean.lean`, applied to the `v`-adic absolute value with exponent `e/[K:ℚ]`). So the declaration asks an implementer for nothing beyond the general one. Delete it from `Suggested.lean`; 12.1 keeps the sentence "for A = K … the cut prices have samples at every t > 0 and every finite place".

## C03 — The hypothesis `hN : 1 ≤ N` of `le_rank_of_add_add_eq_one` is not needed

For N = 0 both sides are 0: the left side is `(q·0 − 0·log_p e)/(q + b) = 0` and the rank of the empty matrix is 0. The README's "N ≥ 1" in 3.3 is harmless; the Lean hypothesis can go, or stay with a word that it is for agreement with 3.3.

## C04 — The sentence of 3.5(b) describing the rank-one matrix follows the source's sentence clause by clause

3.5(b) (line 310) says the matrix "agrees with I_N on the diagonal, lies in p^c·ℤ below it and has entries of absolute value at most p^(−c) above it". ATG, in the example after Theorem 6.1 (p. 19; ATG line 901), describes its matrix by the same three clauses in the same order (diagonal, divisibility below, size above), with the shared runs "on the diagonal", "below it and", "above it". The content is forced, the sentence shape is not. A wording of the roadmap's own: "Its entry at (i, j) is p^(c(i−j)): 1 for i = j, a multiple of p^c for i > j, and at most p^(−c) for i < j."

## N01 — In `Suggested.lean` the definitions of 3.1 stand under the heading of Layer 4

`IsPClose`, `IsDyadic` and `IsDyadicOfHeight` (README 3.1) follow the comment `## Layer 4: The two-error comparison` (line 112). A line "definitions of 3.1, used by 4.1" would do.

## N02 — 1.1 identifies "Γ dense iff Γ* = 0" with a library statement about linear functionals

`AddSubgroup.dense_iff_forall_dual_eq_zero` is stated for continuous linear functionals that are integral on the subgroup, not for `ZLattice.dual`; in an inner product space the two agree through the Riesz map. "which is, through the inner product," would be exact.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GlobalNumberFields Layer 0 | yes (Completed) | yes | product formula; `finprod_normAbs_eq_one` at the pin |
| 2.1 | DiophantineApproximationAndTranscendence 2.5 | yes | yes | `normAbs` = normalised value to the power 1/[K:ℚ]; `absoluteHeight2` Euclidean at infinity, max at finite places |
| 2.2 | SubspaceTheorem 0.1 | yes | yes | absolute values above a place, `AbsoluteValue.LiesOver` |
| 2.2 | SubspaceTheorem 0.2 | yes | yes | the local extension formula is stated there, with the two cited declarations |
| 2.5 | GlobalNumberFields Layer 6 | yes | yes | `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap` |
| 2.5 | GeometryOfNumbersAndQuadraticArithmetic 4.4.2 | yes | yes | `latticeCoveringRadius` |
| 2.5 | GeometryOfNumbersAndQuadraticArithmetic 4.4.14 | yes | yes | 1/2 ≤ μ(L)·λ₁(L*) ≤ n, full lattice, n ≥ 1 |
| 3.4 | SpectralPointsOfPlacedTensors 1.2 | yes (open head) | yes | flattening ranks of labels and of products of wires; the Check value 2, 4, 2 is there |
| 3.4, 4.2, 8.4 | AsymptoticSpectra 3.2 | yes | yes | `flatRank`, a point of the asymptotic spectrum |
| 4.1, 4.2, 9.3 | AsymptoticSpectra 3.1 | yes | yes | `restrictLE`, `tensorRank`, flattening ranks monotone under restriction |
| 4.1 | SpectralPointsOfPlacedTensors 1.4 | yes | yes | (c) ordinary sums are restrictions of direct sums |
| 4.2, 9.3 | SpectralPointsOfPlacedTensors 4.1 | yes | yes | prices; the Check that log₂ of a flattening rank is a price with sum constant 1 |
| 5.1 | SpectralPointsOfPlacedTensors 9.1 | yes | yes | X_w, square terms as contractions of four tables, 2^w terms with entries 0, ±1 |
| 6.1, 7.1 | SpectralPointsOfPlacedTensors 6.1 | yes | yes | wire systems, cost, supplies, UP |
| 6.1, 7.1 | SpectralPointsOfPlacedTensors 6.2 | yes | yes | (R1), (R3); (R4) for the Check of 7.1 |
| 7.2 | SpectralPointsOfPlacedTensors 6.4 | yes | yes | (R10) for nonzero tensors with legs at a and b, any field |
| 8.2, 8.3 | SpectralPointsOfPlacedTensors 1.3 | yes | yes | placed tensors, grouped tensors, products |
| 8.5, 9.3 | SpectralPointsOfPlacedTensors 8.1 | yes | yes | W = V₁ of the hull; segment, triangle, unit square |
| 9.2 | SpectralPointsOfPlacedTensors 1.2 | yes | yes | Δ_S(q) ≤ Δ_S′(q), E_ac ≤ E_ab ⊗ E_bc |
| 9.2 | SpectralPointsOfPlacedTensors 1.4(b) | yes | yes | moving a leg, both directions |
| 9.3 | SpectralPointsOfPlacedTensors 4.2 | yes | yes | normalisation lemma, cases δ = 0 and δ > 0 |
| 9.3 | SpectralPointsOfPlacedTensors 5.1 | yes | yes | price systems: conditions (i) and (ii), value 0 at zero tensors |
| 9.3 | SpectralPointsOfPlacedTensors 9.2 | yes | yes | four-point criterion, an equivalence |
| 12.1 | SpectralPointsOfPlacedTensors 1.1 | yes | yes | grouping and flattening ranks of grouped tensors |

Dependency check: `depcheck: 38 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line. SpectralPointsOfPlacedTensors is the line before this roadmap in the merge order; the other suppliers are on main.

## The pass, statement by statement

Lean declarations (context: `ValuedField` section `{K} [Field K] {X} [DecidableEq X]`; `NumberField` section adds `[NumberField K]`; every theorem carries its own hypotheses, and the definitions whose elaborated types drop `[Field K]`, `[DecidableEq X]` or `[NumberField K]` do not need them for their meaning).

| statement | instances tried | values on each side | result |
|---|---|---|---|
| `exists_mem_norm_sub_le_of_forall_dual` (1.2) | Γ = ℤ, x = 1/2, H = 1/2; Γ = 0 in dim 1; Γ = ℤ + √2ℤ; threshold 1/2 instead of 1/8 | only test y = 0, distance 1/2 ≤ 2; Γ = 0 forces ‖x‖ ≤ 1/(8H) ≤ 1/H; dense case: distance ≤ 1/H for all H; with 1/2 and H = 4 it would need a point of ℤ within 1/4 of 1/2 | true; route steps 1–5 recomputed (n³ + (n+1)² ≤ (n+1)³; volume ratio 4^(n+1) > 2^(n+1); |s| ≤ 1/(4J)) |
| `exists_mem_closedBalls` (2.5) | K = ℚ; K = ℚ(i) with all finite radii 1 | ℚ: 1 ≤ R_∞·ΠR_p is "half-length ≥ modulus"; ℚ(i): dual of L is 2^ρ·ℤ[i], bound of step 4 is √2·2^(1/2)·2^ρ/2 = 2^ρ, exact; hypothesis reads 4·4 ≤ R_∞², ρ ≥ 2 | true; normalised norm at finite places is N𝔭^(−ord) = \|·\|_v^(n_v r) (`NumberField.FinitePlace.norm_def`) |
| `le_rank_of_add_add_eq_one` (3.3(a)) | the worked I₂; b = 0; N = 1; N = 0 | (2 − 0.5·1.4427)/2 = 0.639 ≤ 1; b = 0 forces E = 0 and rank N; N = 1 forces Z ≠ 0; N = 0 gives 0 ≤ 0 | true; `hN` unused (C03) |
| `IsPClose`, `IsDyadic`, `IsDyadicOfHeight` (3.1) | 1.5·2^(−P) against 0; 2^P + 2^(−P) against 0 | g = 0: error 1.5·2^(−P) > 2^(−P); g ≠ 0: ≥ 2^P − 1.5·2^(−P) > 2^(−P) for P ≥ 1; second: g = 1, e = 2^(−P) | as README |
| `flatRank` | same body as AsymptoticSpectra's; `Matrix.rank` at the pin is `cRank.toNat`, no finiteness needed | – | agrees |
| `DyadicLE` (4.1) | X = Y; X = (4), Y = 0, c = 1 against c = 3; m = 0 | identity restriction; 4^n ≡ 0 mod 2^n but not mod 2^(3n); empty sum is 0 | quantifiers ∀ε ∀c ∃C ∀ᶠn as README |
| `flatRank_le_of_dyadicLE` (4.2) | I_N against ⟨1⟩ with the rank-one matrix (2^(cn(i−j))); Y = 0 | heights cn·(N^n − 1), not linear in n; X ⪯₂ 0 forces X = 0 | true; steps 4–5 recomputed: det ≡ 1 mod 2 in ℤ_(2) needs c > e, and (c − log₂ r)(N/k′ − 1) ≤ C″ fails |
| `IsNonzero`, `pad` | bodies equal to those of SpectralPointsOfPlacedTensors | – | agree |
| `softMax` (8.1) | (0,0) at w = 1; (2,0) at w = 2; (c, ⊥); empty; w = 0 | 1; 2·log₂3 = 3.170 (variant without /w: 4.644); c; ⊥ in both branches; max | as README |
| `IsIntegralRestriction`, `IsBlockFamily` | e₀⊗e₀, e₀⊗e₁; a site of dimension 1 | share index 0 at a: not a block family; at most one nonzero member | as README 8.2 |
| `IsFlexiblePrice` (8.3) | F(1) from `map_mul`; entry size; usual \|·\| on ℚ | F(1) = 2F(1), finite, so 0; entry size satisfies all five laws for nonarchimedean v; (1,1) ↦ 2 raises it from 0 to 1 | wider than README (C01) |
| `IsLocalPrice`, `cutWidth`, `cutPrice`, `isLocalPrice_cutPrice` (8.4) | block family across the cut; on one side; m = 0; g = 0; zero members | g·log₂Σr_i = soft_g(g·log₂r_i); rank 1, value 0 = max; ⊥ = ⊥; 0 = max of 0; zero members contribute 2^(−∞) = 0 | true |
| `ofMatrix`, `rectDiagonal` | (3,6) = (1)·(3,0)·((1,2),(0,1)) | product recomputed | as README 10.1 |
| `IsLocalPrice.apply_ofMatrix` (10.2(a)) | r = 0; diag(1,3), v = \|·\|₃^0.7, W = 1; W = 0; v trivial | ⊥ = ⊥; log₂(1 + 3^(−0.7)) = log₂1.4635 = 0.549; log₂v(d₁); g·log₂r | true; `hrm`, `hrn`, `hv` each needed |
| `archNorm`, `arch` | (1,1), (2,2) over ℚ; 1+i in ℚ(i) | 1/2; 3/2 with finite term −1; weights 1 and 1, −1/2 + 1/2 = 0 | as Conventions |
| `HasArchObstruction`, `hasArchObstruction_ofMatrix` (11.2(b)) | M = (2); ((1,1),(0,1)); ((5,2),(2,1)); k = 0 | Z must be 0 and ‖E‖ = 2^k; dropped singular values have geometric mean → 1; one dropped value saves log₂(2^n/(2^n − 1)) → 0; k = 0 always decomposes, large k does not | true |
| `HeightInequality`, `heightInequality_ofMatrix` (11.2(b)) | s = ∅; M = (p), s = {p}; diag(1,p), s = {p}; I_r | arch(M) ≥ ½log₂r; β = −log₂p, sum 0 = ½log₂1; β → −½log₂p, sum ½log₂((1+p²)/p) ≥ ½; β_v ≥ 0 forced, equality | true; β_v = n_v a_v matches `normAbs` |
| `IsSample`, `exists_isSample_cutPrice` (12.1) | diag(1,3), u = \|·\|₃, g = 1; entries instead of divisors on ((1,1),(1,1)) | P = log₂(4/3) = 0.415 ≤ H = 1; soft₁(0,0,0,0) = 2 > 0 | true; u is nonarchimedean because bounded on ℤ |
| `exists_isSample_cutPrice_self` | – | – | corollary (C02) |
| `sum_div_add_arch_ge_of_isSample` (12.2) | I_r; diag(1,3), s = {3}; diag(1,15), s = {3,5}, t = (1,2); scalar n; g → ∞ on diag(1,p); g = 0 | ½log₂r, equality; −0.585 + 1.661 = 1.076 ≥ 0.5; −0.585 − 0.943/2 + 3.910 = 2.853; product formula, 0; ½log₂((1+p²)/p) ≥ ½; AM–GM on r entries | true; e = t/n_v |

README targets not in Lean (values recomputed): 1.1 (dual of ℤ(1,1) + ℤ(1,−1) is ½Γ, w = (½,½), ⟨w,(1,1)⟩ = 1); 1.3 (sup ≤ Euclid; pull-back by B); 1.4 (‖f∘A‖² = ε²Σ|p_i|² + B²Σ_j|Σ_i p_iX_ij|², m² = 4|ι|²); 1.5 (mesh (ℤ/17) × 3ℤ, dual 17ℤ × ⅓ℤ, g = f = (0,1); conjugates < QD); 2.1; 2.2 (5 in ℚ(i): ½ + ½ of −log₂5); 2.3 (2^n·2^(−r₂)/(2^(r₁)π^(r₂)) = (2/π)^(r₂); ±8; 2^(5/2) ≈ 5.66); 2.4 (6ℤ; (1+i), 2·1·½ = 1); 3.2 (det = 1 ∈ 2^0ℤ; singular values 3, 1); 3.3(b) (s ≥ (1 − ε²)N, minor ≤ (1 + ε√(N/s))^s); 3.4 (J ⊗ I_N, one block carries ≤ ε²N); 3.5 (ε = 2^(−40)/√2, bound 4.0000; b = c(N−1)); 5.1–5.3 (bonds 2⌈w/2⌉, w, 2⌊w/2⌋, w; C = 3C₀ + A; ⌊w/2D⌋ + 2⌊w/4D⌋ ≤ ⌊w/D⌋; (1,1): tables ≤ 8, e = −3); 6.1 (square of the one-row table: 1, −½, −½, ¼); 6.2 (3·2^(−P−1) not P-close to 0); 7.1–7.3 (rank ≤ N·2^(−(δ/ℓ−η)k|H|); trivial table iff δ ≤ 0); 8.5; 9.1 (log₂9 = 3.170); 9.2 (cut pseudometric g, g, 0); 9.3 (V₁ of the unit square 2, √2 > 1); 10.1 (four Checks; perturbation at ε = 1/3 against 1/2); 11.2(a); 11.3 (sign average: mean of Σ_w‖E″‖²/‖E‖² is r₁ + r₂; V₁ = 1.207); 12.2 diagonal and one-site cases; 12.3 (places 3 and 5, 2 < log₂30 = 4.907). All agree with the README.

## Verified sound

- Declarations read: 32 of 32 in `Suggested.lean` (11 theorems, 21 definitions and structures), each compared with its elaborated type and its README statement. No `sorry` in a definition, no `set_option`, no `lemma`, no `True`, imports by module.
- Targets read: 41 of 41 sections, every route recomputed; headline statements: 7 in the Summary, all stated in Lean (1.2, 2.5, 3.3(a), 4.2, 8.4, 10.2(a), 11.2(b), 12.1, 12.2).
- Checks tested: all 103, none false, none vacuous; the non-examples each fail for the stated reason.
- Pinned declarations: all 86 library names in code font exist at the pins in the files named; about 30 were opened and say what the README uses (among them `Matrix.exists_smith_normal_form_of_preValuationRing` with the chain s_i ∣ s_j for i ≤ j, `Matrix.isLeast_rankApproximation_l2`, `ZLattice.covolume_dual` for discrete full lattices, `TauCeti.GlobalNumberFields.normAbs`, `ValuationSubring.exists_eq_mul_diagonal_mul` without ordering). The pins have no flattening rank, so restating `flatRank` is right.
- Sibling citations checked: 24 rows above, all exist and state what is used.
- Locators verified: 13 in ATG (Theorem 2.1 p. 6, Definition 5.1 and Lemma 5.2 p. 12, the example on p. 19, Section 16 pp. 75–79, display (16.4) and the remark after it p. 78, Lemma 16.3 pp. 78–79) and 12 in ACT (Section A1 pp. 5–6, Theorem A.1 (1)–(3) p. 6, the paragraphs before and after it, Lemma A.6 p. 12); printed page numbers agree.
- Ownership: searched the roadmaps on main and the open heads for flexible and local prices, P-closeness, block discounts, the archimedean obstruction, transference for non-lattices, elementary divisors over valuation rings, adelic covering; one second owner found (R01). No declaration shares a fully qualified name with a sibling's.
- The pull request changes only the package folder; `additions.json` is empty and nothing is asked of a supplier.

## Not verifiable

- The 21 sentences "OAI26lib (folder …) treats the topic, as context only": only one file of that library (`…/Price/Defs.lean`) is held; the folders `Transcendence/Arith`, `Tensor/Robust`, `Tensor/Dual`, `Tensor/Diagonal` and `ABC/Cost` were not read by the package either (its manifest says so).
- Ban93, Weil1974, Cassels1967: paywalled, cited as background by locator only; no statement rests on them.
- Elaboration was not rerun in this pass; types were read from the elaborated signatures.

## Questions for the author

- Do the unread OAI26lib folders contain the statements of Layers 1, 3, 5–7, 11 and 12 in the same decomposition (for example the four lemmas of Layer 5 as (a)–(d))? If so the arrangement of those layers should be compared with them before the port.

Source independence: 12 passages compared with 3 sources (ATG, ACT, the one held file of OAI26lib), none shared beyond a run of six words (one sentence shape, C04); largest share OAI26lib, 21 of about 50 locator sentences, all folder-level and context only, then ATG with 13; contents compared with ATG (its Sections 2, 5, 16 feed Layers 3, 4, 2 in another order) and ACT (Section A1 feeds Layers 8–10): independent; the other OAI26lib folders could not be read.

Research link: the headline targets restate or isolate statements of two unrefereed 2026 preprints by OpenAI (ATG Theorem 2.1, Lemma 5.2, Lemma 16.3; ACT Section A1 and Theorem A.1), with Banaszczyk's transference (1993) and the adelic Minkowski lemma (Cassels 1967) as classical background; this rests on the README's Sources convention and on both preprints.

## Source issues

- none

## For the human reviewers

- Scope: the main sources (ATG, ACT) are unrefereed 2026 preprints by OpenAI and OAI26lib is machine-written; 21 of 41 sections cite no published source; the three refereed references are background only (README Conventions, "Sources").
- Licence: `IsFlexiblePrice` and `IsLocalPrice` parallel `FlexPrice` and `Price` of openai/math, `lean/OAI/NumberTheory/ExtendedRiemannHypothesis/Price/Defs.lean` (same laws in the same order, fields `width_nonneg`, `width_singleton`); the manifest records Apache-2.0.
- Not tested: OAI26lib has the largest share of locators; only one of its files was readable, so wording and arrangement of Layers 1, 3, 5–7, 11, 12 were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5745547f685b82244cdc896df91d3001bf48d0f4", "job": "RT-ArithmeticTensorPrices~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
