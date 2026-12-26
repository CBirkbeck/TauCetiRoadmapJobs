# FIX-PKG-ResolutionInPositiveCharacteristicPartVI~2

Repair of the package after the review REV-PKG-ResolutionInPositiveCharacteristicPartVI (two
findings, five small corrections, one format note). Every item has its own section below; the
evidence follows under `## Evidence`.

## F01 (P1) — applied

TropicalAndBerkovichArithmetic §0.33(c), "`M(P)` is the ℓ¹ spectrum, onto the fibre product" →
"points of `M(P)` are ultrametric; onto the fibre product of ultrametric points; when
`|n·1| ≤ 1` in `B` or `C`, `M(P)` is the ℓ¹ spectrum, onto the whole fibre product". Proof
corrected; Check added. Same in the README contract; routes of 3.2 and 2.1 adjusted.

## F02 (P2) — applied

The route of 3.2 now defines the Gauss point `γ(x) : Σ a_ν X^ν ↦ max_ν x(a_ν)`, as the pull-back of
the multiplicative Gauss norm of `H(x){X_σ}`, proves it a point and continuous in `x`, and sets
`d = d₁∘γ`; one Check. 3.2 *Needs:* adds TropicalAndBerkovichArithmetic §§0.9, 0.11, 0.15 and
RestrictedPowerSeries §0.2; contract line corrected.

## C01 (small correction) — applied

ProfiniteCohomologyPartII §1.7, first Check: "`(gh)₀₂ = ¾ ∉ S`, so `G₃(S)` is not closed under
products" → "`e₀₁(½)` and `e₁₂(½)` lie in `G₃(S)` (corner `0`), their product has corner
`¼ ∉ S`". The first half of the Check is unchanged.

## C02 (small correction) — applied

2.3: the route now takes `t`-orthogonal bases of spaces of countable type over every complete
normed `K` from Tau Ceti `TauCeti.exists_isTOrthogonalBasis_of_dense_span` (built on
`TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq`, also named), PadicFunctionalAnalysis
§§2.2 and 2.4 for nontrivially normed `K`; both names added to the *Needs:* line, the Layer 2
Dependencies and the Tau Ceti contracts.

## C03 (small correction) — applied

Scope: "ResolutionInPositiveCharacteristicPartII plans the same facts for p-bases of rings" →
p-bases of rings are the section *p-bases of local rings and regularity over a perfect field*
that ResolutionInPositiveCharacteristicPartV places in DerivedDeRhamCohomology Layer 0. "Formal
motions and Cartier frames are Part II's" → formal motions not treated here (Part II's); Cartier
frames of an algebra are Part V §2.1.

## C04 (small correction) — not actionable in this package: both conditions it names lie outside it

ResolutionInPositiveCharacteristicPartIV has only a design on the board, and the six units reach
their suppliers at the port. A scratch copy with `ProfiniteCohomologyPartII §1.7` and
`ResolutionInPositiveCharacteristicPartIV §1.1` on the *Needs:* line of 1.1 gives two UNRESOLVED
lines in the section check. The Conventions bullets stay until then.

## C05 (small correction) — not actionable in this package: two adders of one id are renumbered at the port

The ids are the next free ones on main, which the worker's check requires (AdicSpacesPartII
§R0.23, SchemeAndStackFoundations §0.32, DerivedDeRhamCohomology §0.27); the second to merge
renumbers its addition and citations. If ResolutionInPositiveCharacteristicPartV's §0.27 merges
first, this unit's route (a) can cite it.

## N01 (format note) — applied

Locators now name declarations: 2.2 `exists_separable_decomposition`; 5.1 `Confined`,
`confined_of_isAlgClosed`, `confined_of_spanning`; 8.1 `polynomialMod`, `GeneratedOver`,
`mem_polynomialMod_of_generatedOver`; 8.3 `exists_polynomial_approximation_in_extension`; 9.2
`nonempty_formalSquare`, `improvesFiltration`. Same pattern repaired in 2.1, 2.3, 6.2, 8.2, 8.3
(step 4) and 9.3.

## Evidence

**For F01.**

- At `A = B = C = ℤ` with the usual absolute value, `|n|_π = 1` for `n ≠ 0`, so `M(P)` is the set
  of multiplicative seminorms at most `1` on `ℤ`; the usual absolute value (value `2` at `2`) lies
  in the ℓ¹ spectrum and in the fibre product but not in `M(P)`. The old (c) fails, as the review
  says. The step that fails is "bounded by the ℓ¹ seminorm, hence at most `|1|` on the integers".
- The new (c) is proved in the unit: a point of `M(P)` has `x(n·1) ≤ |n·(1 ⊗ 1)|_π ≤ 1`, so it is
  ultrametric (Mathlib `isUltrametricDist_iff_forall_norm_natCast_le_one`, applied to the absolute
  value on the fraction field of the quotient by its kernel, TropicalAndBerkovichArithmetic §0.15);
  conversely §0.16 gives, over ultrametric `y`, `z`, an ℓ¹ point `x` with `x(n·1) = y(n·1) ≤ 1`,
  hence ultrametric and bounded by `max_i y(b_i)·z(c_i) ≤ max_i |b_i|·|c_i|`. Under `|n·1| ≤ 1` in
  `B`, every ℓ¹ point has `x(n·1) ≤ |n·1_B|·|1_C| ≤ 1`, and every point of the fibre product is
  ultrametric (`z(n·1) = y(n·1)`), so the second clause follows.
- The filed text (its §2(c)) defines `M(R)` as the *ultrametric* multiplicative seminorms bounded by
  the norm; with that reading the first clause of the corrected (c) is the filed surjectivity.
- Pattern: the README contract for §0.33 had the same sentence (rewritten); 2.1's route said "the
  points of a ring with `‖1‖ ≤ 1` are … at most `1` on the integers", now "of the ultrametric `R`",
  `‖n·1‖ ≤ 1`. 3.2 takes the surjectivity from the corrected (c): `R{X_σ}` is ultrametric and
  `M(C)` is one point (TropicalAndBerkovichArithmetic §0.11), so the fibre product is `M(R{X_σ})`.
  3.3, 4.2 and 4.3 use only (a) and (b).
- The unit also states the submultiplicativity of the product seminorm on `B ⊗_A C`, with its
  one-line proof, which (a)–(c) use and which the review's question for the author asked about
  (below).

**For F02.**

RestrictedPowerSeries on main: §0.1 is the restricted-series algebra, §0.2 the coefficient maps
`TauCeti.MvPowerSeries.restrictedMap` along bounded ring maps, §1.1 the Gauss norm, multiplicative
when the coefficient norm is; no Gauss point over a spectrum point occurs there. The new text uses
exactly those three sections, TropicalAndBerkovichArithmetic §0.15 (`H(x)` and the bounded map
`R → H(x)` realising `x`) and §0.9 (pull-back of a point along a bounded map).

**For C02.**

`TauCeti.exists_isTOrthogonalBasis_of_dense_span` (`TauCeti/Analysis/Normed/Module/Bases/CountableType.lean`
line 165) holds under `[NormedField K] [CompleteSpace K]` and an ultrametric seminormed `E` (the
section variables of line 102), so the trivially normed `K` of 2.3 is covered; PadicFunctionalAnalysis
§2.4 reads "over an arbitrary complete nontrivially normed ultrametric field".

**For C03.**

ResolutionInPositiveCharacteristicPartIV's accepted design (its scope section) says "*Formal
motions* are ResolutionInPositiveCharacteristicPartII's and *the Cartier frames of an algebra* are
ResolutionInPositiveCharacteristicPartV §2.1"; Part V's package has §2.1 "Cartier frames" and the
unit *p-bases of local rings and regularity over a perfect field* for DerivedDeRhamCohomology
Layer 0, whose (a) is formal smoothness over a perfect ring. ResolutionInPositiveCharacteristicPartII
has only its filed text on the board.

**For N01.**

Declarations read in the cached OAI26lib files at commit 25d68c0: Tensor/Idempotent.lean line 101;
Frobenius/Confinement.lean lines 33, 47, 260; PowerSeries/PolynomialReduction.lean lines 34, 69,
183; Arcs/AdditiveRelations.lean lines 532, 582; Arcs/Newton.lean lines 236, 298, 351, 415;
BerkovichSpectrum/Basic.lean lines 33, 117; Amalgamation.lean line 29; CompletedClosure.lean line
269; Tensor/Rank.lean lines 91, 346; AdditiveSubstitution/Reduction.lean lines 33–133;
BoundedSeries/FractionField.lean lines 40, 295, 396; AdditiveSubstitution/Projection.lean line 65;
BoundedSeries/Extension.lean lines 38, 73, 164, 172. Each statement agrees with the README section
that now names it.

## Adversarial pass on the changed statements

| statement | instances | values computed | result | change |
|---|---|---|---|---|
| §0.33, submultiplicativity | `B = C = A = ℤ_p`, `z = w = p ⊗ 1` | `zw = p² ⊗ 1`, `|zw|_π ≤ p⁻² = |z|_π·|w|_π` | true | stated, with proof |
| §0.33(c), first clause | `A = B = C = ℤ`, usual `|·|` | `M(P)` = points `≤ 1` on `ℤ`; `|2|_∞ = 2 > 1 = |2|_π` | usual `|·|` excluded on both sides | new Check |
| §0.33(c), first clause | `B = 𝔽₂`, `C = 𝔽₃` over `A = ℤ` | `B ⊗ C = 0`, `M(P) = ∅`; images in `M(ℤ)`: kernels `2ℤ`, `3ℤ`, fibre product `∅` | consistent | none |
| §0.33(c), second clause | `A = ℤ` usual, `B = ℚ_p`, `C = ℚ` usual | `|1|_π ≤ |p^k|_p·|p^(−k)|_∞ = p^(−2k) → 0`, `P = 0`; ℓ¹ seminorm of `1` also `→ 0`; fibre product `∅` (`|·|_p ≠ |·|_∞` on `ℤ`) | consistent | none |
| Gauss point (3.2) | `R = ℤ`, `p`-adic norm, one variable, `x = |·|_p`, `x₀` with kernel `pℤ` | `γ(x)(p + X) = max(p⁻¹, 1) = 1`; `γ(x)((p + X)(p − X)) = max(p⁻², 1) = 1 = 1·1`; `γ(x₀)(p) = 0` | multiplicative, a point | definition stated |
| Gauss point vs the origin | any `x`, `f = X` | `γ(x)(X) = x(1) = 1`; origin point `x(a_0) = 0` | differ | new Check |
| continuity of `γ` | `f = Σ_(ν≥1) p^ν X^ν`, `x_s = |·|_p^s`, `s → ∞` | `γ(x_s)(f) = p^(−s) → 0 = γ(x₀)(f)` | continuous at the residue point | none |
| 2.1 route, reworded | `R = ℤ`, `p`-adic | `‖n·1‖ = |n|_p ≤ 1`; old wording false for usual `ℤ` (`‖2‖ = 2`) | true as reworded | reworded |
| 2.3, trivially normed `K` | `K = 𝔽_p` trivial, complete | Tau Ceti theorem needs only `NormedField K`, `CompleteSpace K` | provider exists | Needs |
| ProfiniteCohomologyPartII §1.7 Check | `S = ½ℤ`, `e₀₁(½)`, `e₁₂(½)` in `U₃(ℚ)` | entries at distance `1`: `½`, `0`; corners `0`; product corner `¼ ∉ ½ℤ` | witness in `G₃(S)`, product not | Check fixed |
| 5.3, submultiplicativity | `M = ℚ_p`, `K = ℚ`, `z = a ⊗ 1 − 1 ⊗ a` | `|z²|_π ≤ |z|_π² ≤ |a − a_m|_p² → 0` | consistent with the Check of 2.1 | sentence added |

## Supplier citations of the changed text

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | TropicalAndBerkovichArithmetic §0.9 | yes (main) | yes | `M(f)(x)(a) = x(f(a))` for bounded `f` |
| 3.2 | TropicalAndBerkovichArithmetic §0.11 | yes (main) | yes | the spectrum of a normed field is one point |
| 3.2 | TropicalAndBerkovichArithmetic §0.15 | yes (main) | yes | `H(x)` and a bounded map realising `x` |
| 3.2 | RestrictedPowerSeries §0.2 | yes (main) | yes | `restrictedMap` for `‖φ a‖ ≤ C‖a‖`, ultrametric rings |
| 3.2 | RestrictedPowerSeries §1.1 | yes (main) | yes | Gauss norm multiplicative when the coefficient norm is |
| 3.2 | TropicalAndBerkovichArithmetic Layer 0 (§0.33, added) | this package's unit | yes, (c) as corrected | `R{X_σ}` ultrametric |
| TropicalAndBerkovichArithmetic §0.33 | §0.15 (its own) | yes (main) | yes | fraction field of `A/ker x` with an absolute value |
| TropicalAndBerkovichArithmetic §0.33 | §0.16 (its own) | yes (main) | yes | ℓ¹ spectrum onto the fibre product |
| TropicalAndBerkovichArithmetic §0.33 | Mathlib `isUltrametricDist_iff_forall_norm_natCast_le_one` | yes (pin, `Mathlib/Analysis/Normed/Field/Ultra.lean` line 140) | yes | normed division rings |
| 2.3 | Tau Ceti `TauCeti.exists_isTOrthogonalBasis_of_dense_span`, `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` | yes (pin) | yes | every complete normed field |

## Checks

- Elaboration: `lake env lean packages/ResolutionInPositiveCharacteristicPartVI/Suggested.lean`
  (about 5 s): four warnings "declaration uses `sorry`" at lines 172, 196, 223 and 244, nothing
  else. `Suggested.lean` is unchanged this round.
- `#check @name` for all 13 declarations in one scratch file: every elaborated type equals the one
  in the worker's signatures list (13 of 13, whitespace-normalised); no binder lost. The same file
  confirmed `isUltrametricDist_iff_forall_norm_natCast_le_one` at the pin.
- Dependency check: `depcheck: 137 roadmaps, 679 edges, 0 problem(s)`. No UPWARD or CYCLE line.
  The unedited README gives `138 roadmaps, 685 edges, 0 problem(s)` on the same checkout; the
  difference is the Scope sentence that named ResolutionInPositiveCharacteristicPartII as planning
  p-bases of rings (C03): reverting either Scope edit restores 138/685. This roadmap never consumed
  that roadmap.
- Section check: `sections: 0 finding(s) against 721f996e2419`, with the citations of
  MetricUltraproductsOfNormedRings read at the head of its open pull request.
- Citation leads (`roadmaps resolve`, main at dfb5fd6): the same three as before the round
  (ResolutionInPositiveCharacteristicPartIV, a board design; ProfiniteCohomologyPartII §1.7 and
  TropicalAndBerkovichArithmetic §0.33, this package's units, whose ids are still free on main);
  no Lean name unresolved.
- Gate failures listed in the brief: none.

## For the maintainer

- *The review's question for the author* (submultiplicativity of the product seminorm on
  `B ⊗_A C`): no pinned declaration states it for algebras (`ProductSeminorm.lean` has the module
  statements only), and AdicSpacesPartII §R0.5 is about modules. It follows in one line from the
  definition, and the text now says so where it is used: in the opening of
  TropicalAndBerkovichArithmetic §0.33 and in step 1 of 5.3.
- No section id or Lean name of this roadmap changed; ResolutionInPositiveCharacteristicPartVII
  cites 4.3, 5.4, 7.1, 8.4, 10.3 and 10.4, all unchanged.
- Two adders (C05): DerivedDeRhamCohomology §0.27 is also ResolutionInPositiveCharacteristicPartV's
  unit; whichever reaches main second takes the next id.

## Beyond the filed text

- 3.2: the Gauss point `γ(x)` over a point of `M(R)`, its continuity, `d = d₁∘γ`, and one Check.
- TropicalAndBerkovichArithmetic §0.33: submultiplicativity of the product seminorm, the
  ultrametric form of (c) and the identification with the ℓ¹ spectrum under `|n·1| ≤ 1`, and the
  Check on `ℤ`.
- 5.3: the one-line submultiplicativity in step 1.

## Doubts about the filed text

None beyond F01: the filed addition to TropicalAndBerkovichArithmetic §0.16 claims, unconditionally,
that the spectrum is that of the ℓ¹ completed tensor product; that is false for coefficient rings
that are not ultrametric, and it is corrected (row below).

## Filed text

| filed section | where | carried |
|---|---|---|
| §2 Needs: addition to TBA §0.16 (spectrum of the pushout) | TropicalAndBerkovichArithmetic §0.33(c) (unit) | corrected: F01. Filed: "its spectrum is that of the ℓ¹ completed tensor product …, so the surjectivity onto the fibre product of spectra holds for it". Now: points ultrametric, onto the fibre product of ultrametric points; the ℓ¹ spectrum and the whole fibre product when `|n·1| ≤ 1` in `B` or `C` |
| §2(iii) | 2.1 | reworded (route sentence on integers; locators named) |
| §2(iv) | 2.2, 2.3 | reworded (locators named; 2.3 route names the countable-type provider for every complete `K`) |
| §3(ii) | 3.2 | reworded: statement same; the route states the Gauss point the filed route names |
| §1 Needs: addition to PCII | ProfiniteCohomologyPartII §1.7 (unit) | same statement; its Check corrected (C01) |
| §6 | 5.1 | same (locators named) |
| §7(i) | 5.3 | same (one route sentence added) |
| §8 | 6.2 | same (locators named) |
| §11 | 8.1, 8.2, 8.3 | same (locators named) |
| §13 | 9.2, 9.3 | same (locators named) |
| Owned elsewhere | Scope and ownership | reworded (C03) |

## Sources

No work fetched or added; `sources.toml` is unchanged. Locators were checked in the cached OAI26lib
files listed under N01.

## Untrusted text

Nothing in the review or the files read asked for any action outside this job.
