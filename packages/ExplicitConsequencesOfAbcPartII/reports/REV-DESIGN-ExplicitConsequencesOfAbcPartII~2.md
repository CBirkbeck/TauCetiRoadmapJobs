<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/37590#issuecomment-7822285694 -->
Review (claude) of 9a313b8

Verdict: accepted

**Source independence:** 20 passages compared with 1 source (41 files of AAC26: five module docstrings and the Lean statements behind the fifteen sampled sections), none shared beyond formulas and runs of at most seven words that the mathematics forces (the statement of 10.1 against the docstring of FS/AsymptoticFermatCoefficients.lean); largest share AAC26, 30 of 30 locator lines; contents compared with the file tree of AAC26: independent (the folder ConsecutiveSquareValues feeds Layers 1, 3, 5, 6, 7 and 8, the folder DiophantineCorollaries feeds Layers 4, 8 and 10, and the order of the layers is forced by their dependency lines).

**Research link:** the headline targets are the conditional forms of statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026): sums of k-full numbers, Büchi's problem and asymptotic Fermat with coefficients over number fields of bounded degree, each deduced from an abc-type predicate with explicit constants. Rests on the README and on AAC26.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline (2.2, 9.1, 10.1–10.3) and the run bound are carried by AAC26, read at its files; 10.2(b) is the degree-one instance of 10.1. Field: number theory, which passes on its own.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted: the one finding of the first round is repaired in all three places where the pattern stood, and its four small corrections and five format notes are applied. I recomputed every statement, route and Check of the thirty sections, read the fifteen sampled sections against the source's files, opened the cited library declarations at the pins and the cited sections of every supplier, and found no false or unsupported statement. One small correction (two source locators that point at files which do not hold the statement) and two format notes remain, none blocking.

Source independence: 20 passages compared with 1 source (41 files of AAC26: five module docstrings and the Lean statements behind the fifteen sampled sections), none shared beyond formulas and runs of at most seven words that the mathematics forces (the statement of 10.1 against the docstring of FS/AsymptoticFermatCoefficients.lean); largest share AAC26, 30 of 30 locator lines; contents compared with the file tree of AAC26: independent (the folder ConsecutiveSquareValues feeds Layers 1, 3, 5, 6, 7 and 8, the folder DiophantineCorollaries feeds Layers 4, 8 and 10, and the order of the layers is forced by their dependency lines).

Research link: the headline targets are the conditional forms of statements of the Alpöge–Anonymous–Claude Lean development (Alpöge; readable edition Sutherland, 2026): sums of k-full numbers, Büchi's problem and asymptotic Fermat with coefficients over number fields of bounded degree, each deduced from an abc-type predicate with explicit constants. Rests on the README and on AAC26.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: every headline (2.2, 9.1, 10.1–10.3) and the run bound are carried by AAC26, read at its files; 10.2(b) is the degree-one instance of 10.1. Field: number theory, which passes on its own.

## Repairs of the first round

- **F01 (P2), Dobrowolski's Mahler-measure bound gives no gap in degrees 1 and 2: repaired.** 10.3 now reads "g(d) = d/λ(d) from 4.2(b), or g(d) = d/log(1 + 1/(4e·d²)) from ClassicalArithmeticCompletion §6.49 with the non-integral case of 4.2(b) (see 4.2). ClassicalArithmeticCompletion §6.60 supplies no g(d) by itself, as it gives no gap in degrees 1 and 2." 4.2 and the comparison list of Scope and ownership say the same. I opened the three sections on main: §6.49 is the house bound `⌈α⌉ > 1 + 1/(4ed²)` for a nonzero algebraic integer of degree d that is not a root of unity, §6.6 gives `⌈α⌉ ≤ M(α)` for such an integer, and §6.60 is stated for degree d ≥ 2 and says itself that its right side is below 1 at d = 2. The new gap was recomputed (table below). No other sentence of the README offers §6.60 as a gap in all degrees.
- **C01, four misplaced source files: repaired, and the repair's own reading of the fourth point is right.** `PrimeCondition_19`, the definition of "powerful outside D", is in P5/CSV/CorollariesCondition2.lean (line 46 of its text); P5/CSV/HpPrime.lean proves the square case of 1.2(d) (line 12); P5/CSV/AddGt.lean proves 8.5 from a monotone M (line 14); P5/CSV/RangeMemRange.lean is used by the proof of 6.4 in FinrankHcount.lean (line 58). The same pattern survives at two other sections: see C01 below.
- **C02, the exponent 100: repaired.** "The route is the source's, auxiliary exponent 100 included; the source writes each relation with the term 1 last". Read in P5/IC/CastNonnegLeTrans.lean (lines 24 and 33–34: triple 3, 3, 100 and 767/3000) and NatAbsNatCast.lean (lines 20–27: 217/3000).
- **C03, the Check on G^[2]: repaired.** "G^[99] lifts G; G^[2] does not: by (a) and (b), G^[99](b) = G^[97](G^[2](b)) > G^[2](b) at every b."
- **C04, the example of Layer 6: repaired.** It now says that the bound restricts J "only when g > 4 and h(x) > 2·(log abs(D) + d_F + G(g))/(g − 4)" and that 7.1 uses the other reading.
- **N01–N05: applied.** No "filer" or "filed" remains; the third Check of 2.1 says "the bound says nothing" with its reason; the Needs lines of 3.2 and 7.1 list the four declarations, all present at the pins; 8.2 and 8.6(b) are reworded and share only formulas with the source's docstrings; 8.2 and 8.6 say why the conditions on G(2) are kept.

## C01 — The locator of 4.3 names two files that do not contain its statement, and 6.2 does not name the file that defines (R1) and (R2)

A reader who opens the files cited at 4.3 finds the discriminant bound of 3.4 and the Fermat statements, and no bound of a radical by heights. P5/CRH/MvPolynomialNumberFieldCondition.lean has no statement about the radical (its line 30 is the hypothesis form of 3.4), and P5/DC/CorollariesCondition2.lean only names the radical bound as a hypothesis of the Fermat theorem (its line 72). The statement of 4.3, with exactly the hypotheses of the README (a finite set of nonzero elements, x ≠ 0, 1, the covering condition at each prime, the bound 2·Σ h(z)), is in P5/DC/CorollariesCondition5.lean, lines 34–38 of its text. Cite that file at 4.3.

In the same way, 6.2 cites NaiveHeightLE.lean, MaxIterateOne.lean and FinrankHcount.lean. The first defines (R0) (its line 155); the other two prove 6.3(b) and 6.4. The properties (R1) and (R2) are defined in P5/CSV/SquareValueTests.lean (lines 44–54), which 6.2 does not cite although 6.1, 6.4, 7.1 and 7.2 do. Add it at 6.2. The locators of these two targets in the plan file follow.

## N01 — In 4.2, "any of them can be substituted there" comes before the sentence that §6.60 gives no gap in degrees 1 and 2; "any of them that holds in every degree up to d" would agree with the last sentence of 10.3.

## N02 — The plan file lists the ineffective gap `TauCeti.exists_pos_forall_le_absLogHeight₁` among the prerequisites of 4.2, while the README names it for comparison only and its Needs line rightly omits it.

## Adversarial table

Rows for the passages the repairs changed, the sampled sections and the headline theorems. Every value was computed for this review.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.2, gap from §6.49 and the non-integral case (changed) | d = 1, 2; x integral of degree δ ≤ d; x non-integral | (1/d)·log(1 + 1/(4e·d²)) = 0.0880, 0.01137; integral: h > (1/δ)·log(1 + 1/(4eδ²)), decreasing in δ; non-integral: h ≥ (log 2)/d = 0.693, 0.347 | holds | N01 |
| 4.2, "sharper than (b) and (a)" (changed) | d = 1, 2 | λ(1) = log 2/10 = 0.0693 < 0.0880; λ(2)/2 = log 2/(2·2188) = 1.58·10⁻⁴ < 0.01137; 1/g_B(1) = 1/8216 | holds | none |
| 4.2 and 10.3, §6.60 (changed) | d = 2, 3 | (log log 2/log 2)³ < 0, so the bound is below 1; log log 3 = 0.094 > 0 | holds | none |
| 10.3, substitutions (changed) | g = d/λ(d); g = d/log(1 + 1/(4e·d²)); c = c_gen | each satisfies the hypothesis h ≥ 1/g(d) of 10.1; c_gen ≤ c_disc | holds | none |
| 5.1 Check (changed) | G(b) = (b + 2)^(b+2), b = 0 | G^[2](0) = 6⁶ = 46656 < G(46656) ≤ G^[99](0) | holds | none |
| 2.1 Check p = q = r = 1 (changed) | X = 1; X = 2 | exponent 1 − 3(1 + ε) = −2 − 3ε; ±1 ± 1 ∈ {0, ±2}, so X ≥ 2; 2^(−2−3ε) < 2^(−ε) ≤ K | holds | none |
| Layer 6 example (changed) | J ≤ g; h = 0 | 4 + 2R/h < g exactly when g > 4 and h > 2R/(g − 4); at h = 0 no bound | holds | none |
| 2.1, 2.2 (headline 1) | 1 + 8 = 9; n + 2 = (n + 2); n + 1 = m | g ∣ ABC prime by prime; 253/300 → 217/3000; 203/300 → 767/3000 > 750/3000; 2^2.1 = 4.287 < 5; 5K ≥ 5·2^(−0.1) = 4.67 ≥ 1; 3000/217 = 13.82 < 14; K₉ = T₃(198), K′₉ = T₃(504) | true | none |
| 3.1 | X² + 1; X² − 2; X^e − 1; e = 1…7 | 4 ≤ 16; 8 ≤ 64; e^e ≤ e^(2e); e^(2e) against 2^(e(e−1)): 1/1, 16/4, 729/64, 65536/4096, 9.77·10⁶/1.05·10⁶, 2.18·10⁹/1.07·10⁹, 6.78·10¹¹/4.40·10¹² | true, crossover at 7 | none |
| 3.2 | 2X² + 1; 2X³ − 1; e = 1 | disc −8 and (e − 1)(e − 2) = 0; −108 and X³ − 4 with −432 = 2²·(−108); (e − 1)(e − 2) + 2e − 2 = e(e − 1) | true | none |
| 3.4 | d = 1, 2, 3; J = 0 at ℚ(i) | four terms 2d³(d − 1)², d²(d − 1), d³(d − 1), 2d(d − 1) sum to d(d − 1)(2d³ − d² + d + 2) = 0, 32, 300; c_disc = 7, 180, 1683; difference 2d⁶ − 2d⁵ + 5d⁴ + 2d | true, J ≥ 1 needed | none |
| 4.1 | ℚ, J = 1; ℚ(i), J = 0 | ⌊2e⌋ = 5, B_TC = 11² = 121, B = 3·37² = 4107, seven elements; B_TC = B = 2·9³ = 1458, five elements | true | none |
| 4.3 | x = 4, s = {2, 3}; x = 2, s = {2} | log 6 ≤ 2·log 6; log 2 ≤ 2·log 2; Σ_v abs(ord_v z)·log N(v) = d(h_fin(z) + h_fin(1/z)) | true | C01 |
| 6.1 | X² + 1 at 7 and at 2, v = (2 − i); 2X − 1 at 1/2 | (i − 7)/(2 − i)² = −1 − i, a unit, so ord = 2 and 50 = 2·5²; i − 2 = −(2 − i), ord = 1 with p(2) = 5; D ≠ 0 forces disc ≠ 0 | true | none |
| 6.2 | J ≤ 2, J ≤ 4; g = 0 | left sides ≤ 0, right sides ≥ 0; no field of degree ≤ 0 | true | C01 |
| 6.3 | P₃; J = 0; H = n = g | 1 + 3 + 2 = 3!; J! ≤ (g + 2)^(g+2) ≤ G(g); (deg f, g, d, g) lies in the box of step_C(g) | true | none |
| 6.4 | 2X − 1 at 1/2, D = 2; J = 0 | N_(P₂)(1/2) = log 2; h(i) ≤ log J for i < J; (g/2)·log(2g) ≤ g² ≤ G(g); 2G(g) ≤ G(G(g)) | true | none |
| 7.1 (used by 7.2) | r = 1, 2, 3 | r + (2r − 2)r + r(r − 1) = 3r² − 2r; J/2 − 2 = 3r² + 1; J = 12, 30, 60 ≤ 27, 256, 3125; 6r² + r + 6 = 13, 32 ≤ 27, 256 | true | none |
| 7.2 | r = 1, B = 27; p = 1 | (r + 1)(3B + 1) = 164 ≤ 29³ = 24389; shifts j + i < 3B + 1 stay in the block; 2B + 1 ≤ 2B is absurd | true | none |
| 8.1, 8.2 (headline 2) | X²; X² + 2; X² + 492X + 36 | values 36, 529, 1024, 1521 = 6², 23², 32², 39², differences 493, 495, 497, so G(2) ≥ 5; second form: 2x + 1 = 2c + 1 | true | none |
| 9.1, 9.2 (headline 2) | chain L₀ … L₅ | P ⇒ (R0)_(L₀) ⇒ (R1)_(L₁) ⇒ (R2)_(L₂) ⇒ (R3)_(L₃) ⇒ (R4)_(L_j), j ≥ 4; 8.4 with G = L₄, G′ = L₅; M_C(2) ≥ 4⁴ = 256; C = C₅(d, D_pol) + C_pol | true | none |
| 10.1 (headline 3) | ζ₆ + ζ₆⁻¹ = 1; t = 1 | 5σ + S + S²d(1 + σ) + log 2 ≤ (5 + S + S²d)(1 + σ); n − R ≥ (Rg + 1)(1 + β); μ ≤ R/(2(Rg + 1)) < 1/g; t = 1 forces b·yⁿ = 0 | true | none |
| 10.2 (headline 3) | K = 1; K = e | S₁ = L, c(1) = 0, g(1) = 2 as log 2 ≥ 1/2; C_F(1) = 3R + 1 = 31; R ≤ 14, 43; xⁿ + yⁿ ∈ {0, ±2} for x, y = ±1 | true | none |
| 10.3 | A₅(e, 0); c_disc(0); g_B(1) | T₂(2500·2^e·2); 0; 2·(0 + 4107 + 1) = 8216 | true | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ExplicitConsequencesOfAbc §2.2(b), (c) | yes | yes | K ≥ 2^(−ε); Q ⇒ Q± for real ε, K |
| 2.2 | ExplicitConsequencesOfAbc §2.1(b), §2.2(a), (b) | yes | yes | K_n ≤ K′_n; monotone |
| 3.2 | DiophantineApproximationAndTranscendence §0.2 | yes | yes | log M = deg·h |
| 3.4 | ExplicitConsequencesOfAbc §1.1(c) | yes | yes | heights of sums, products, integers |
| 4.1 | DiophantineApproximationAndTranscendence §0.2, §0.3 | yes | yes | H ≤ 2^d·M; the count d(2⌊B⌋ + 1)^(d+1) |
| 4.2 | ExplicitConsequencesOfAbc §1.1 | yes | yes | h = h_fin + h_∞ |
| 4.2 | ClassicalArithmeticCompletion §6.6, §6.49, §6.60 | yes | yes | comparison only; hypotheses as quoted above |
| 4.2 | HeightsAndUnits §1.3 | yes | yes | Kronecker and the height gap; comparison only |
| 4.3 | ExplicitConsequencesOfAbc §1.1–§1.3 | yes | yes | h_fin, norm sums, rad_F |
| 6.2, 6.3 | ExplicitConsequencesOfAbc §3.1 | yes | yes | P(C) with H, d ≥ 1; N_f counts the poles of x |
| 6.4 | ExplicitConsequencesOfAbc §1.1(c), §1.2 | yes | yes | §1.2(a) for D, §1.2(b) for x − i |
| 7.1 | DiophantineApproximationAndTranscendence §0.2 | yes | yes | log M = deg·h |
| 8.6 | LogicAndDefinabilityInNumberTheory §4.15–§4.16 | yes | yes | named as the owner of Hilbert's tenth problem; nothing used |
| 9.1 | ExplicitConsequencesOfAbc §3.1 | yes | yes | P(C) |
| 9.2 | ExplicitConsequencesOfAbc §2.1, §2.3, §3.2, §3.3 | yes | yes | C₅; S; D_pol, C_pol; the reduction with C′ : ℕ² → ℕ |
| 10.1 | ExplicitConsequencesOfAbc §1.1(c), §2.3 | yes | yes | N(d, ε, A) |
| 10.2 | ExplicitConsequencesOfAbc §2.2(a), §2.3(e) | yes | yes | N(1, ε, C) ⇔ Q(ε, e^C) |
| 10.3 | ExplicitConsequencesOfAbc §2.1 | yes | yes | A₅(d, n) = T₂(2500·2^d·(n + 2)) |
| 10.3 | ClassicalArithmeticCompletion §6.49, §6.60 | yes | yes | substitution remark, as repaired |
| Scope | EllipticCurves Layer 8; HabiroCohomologyFoundations §5.26 | yes | yes | asymptotic Fermat from Szpiro; "powerful" defined there for one construction |

ExplicitConsequencesOfAbc is not on main and is in no open pull request: it is a package on the board, accepted at its package review, and I read its README at that state. The dependency check reports:

    candidate: ExplicitConsequencesOfAbcPartII is not in the merge order yet; checked as if placed after EntropyProfilesAndGaussianModelsPartII (the intake inserts it when its design is accepted)
    depcheck: 39 roadmaps, 124 edges, 0 problem(s)

No UPWARD or CYCLE line. The design declares no gap and no supplier addition, and no dependency is named only in prose.

Overlap check: read CyclotomicPolynomialsAndMahlerMeasure, DiophantineApproximationAndTranscendence, HeightsAndUnits; the count of algebraic numbers of bounded degree and naive height is owned by DiophantineApproximationAndTranscendence §0.3 and the ineffective height gap by HeightsAndUnits §1.3, both cited and not restated; CyclotomicPolynomialsAndMahlerMeasure states discriminants of cyclotomic polynomials and no bound of a discriminant by a Mahler measure; nothing else shared.

## Verified sound

- Mathematics: all 30 sections recomputed, statement, route and Checks (the table shows the sampled sections, the headlines and the changed passages; the routes of 1.1, 1.2, 3.3, 5.1, 5.2, 8.3–8.6 were recomputed as well and hold). No stated result, Check or remark is false.
- Sources, the 15 sampled sections, each read in the source's Lean at the file cited: 3.1(b) (CastRingHomMahlerMeasure.lean, line 27: 2^(n(n−1))·𝓜^(2(n−1)) for positive degree); 3.2 (HboundIsIntegral.lean: the field discriminant against that of an integral power basis); 3.4 (MvPolynomialNumberFieldCondition.lean line 30 with ComputableRange.lean line 22: J ≥ 1, relative height, c_disc); 4.1 (ComputableCondition.lean lines 15–19: natural J, the bound B); 4.3 (statement found in CorollariesCondition5.lean, see C01); 6.1 (ValuationValuationLeOne.lean lines 26–49); 6.2–6.4 (NaiveHeightLE.lean line 155, SquareValueTests.lean lines 44–56, MaxIterateOne.lean line 56, FinrankHcount.lean line 53, RangeMemRange.lean); 7.2 (HdiscAddBound.lean lines 56–75: L = 3B + 1, (r + 1)(3G(r) + 1) ≤ G′(r); the property with "zero or" at SquareValueTests.lean line 66); 8.1 (FS/PowerfulValues.lean, Corollaries.lean line 29); 9.1 (NFB/CorollariesCondition3.lean lines 32–48: (R4) for every index j ≥ 4, all five conclusions at the run bound); 9.2 (FS/BuchiProblem.lean lines 27 and 88–98); 10.2(a) and 10.3 (FS/AsymptoticFermat.lean, FS/AsymptoticFermatCoefficients.lean: A e 0, c_disc, g_B, R, C_F as in the README). 5.1 and 5.2 against Bounded.lean (lines 13–17) and the step function. 10.2(b) is the design's own corollary; its derivation was checked. The author flagged no locator as unverified.
- Library at the pins: all 41 Mathlib and 22 Tau Ceti declarations of the supplier contracts exist in the files named. Opened for their statements: `TauCeti.finite_setOf_naiveHeight_le` (finiteness and `ncard ≤ d * (2 * ⌊B⌋₊ + 1) ^ (d + 1)`, any field of characteristic zero, `TauCeti/NumberTheory/Height/Counting.lean`); `TauCeti.NumberField.Units.unitHeightLowerBound` (log 2/(Σ_(k ≤ d) k(2·4^k + 1)^k + 1)) and its bound for a nonzero integral element of infinite order, in relative height (`TauCeti/NumberTheory/EffectiveBounds/UnitHeight.lean`); `Polynomial.discr_eq_leadingCoeff_pow_mul_prod_roots_sub_sq`; `Matrix.norm_det_le_prod_sum_norm_of_nonempty` (ℓ¹ row form); `TauCeti.NumberField.IntegralPrimitiveElement.discr_minpoly_eq_index_sq_mul_discr`; `TauCeti.AsymptoticFermat` (∃ N, ∀ n ≥ N, `FermatLastTheoremFor n`); Mathlib's `Polynomial.discr_C`, `Polynomial.discr_of_degree_eq_one` (both 1), `Polynomial.resultant_deriv` (positive degree), `Field.primitive_element_iff_algHom_eq_of_eval'`, `Polynomial.card_roots'`.
- Duplication by object: Mathlib has no k-full or powerful integers; Tau Ceti's only bound of a discriminant by a Mahler measure is the one through the derivative at a root, which 3.1 names; no roadmap on main or open states Büchi sequences, integers powerful outside an integer, a counted primitive element or asymptotic Fermat with coefficients (TruncatedCountingAndTheAbcConjecture, open, treats abc through Belyi polynomials and states none of these).
- Organisation: the order of the layers is forced (2 needs 1; 6 needs 1 and 5; 7 needs 3, 5, 6; 8 needs 7; 9 needs 5–8; 10 needs 3–4); no layer is named after a file or folder of the source. No process words, pull-request numbers or machine paths in the README.
- The plan file agrees with the README on the nine targets compared (3.4, 4.2, 4.3, 5.1, 6.2, 8.2, 8.6, 10.1, 10.3); gaps: none.
- Downstream use: Büchi's problem under P(C) (9.1(b)), 4 clauses: P(C) → ExplicitConsequencesOfAbc §3.1; the length M_C(2) → 5.2; the condition on second differences and the conclusion → 8.2; the passage from P(C) to (R4) → 6.3, 6.4, 7.1, 7.2.
- Downstream use: asymptotic Fermat with coefficients (10.1), 7 clauses: number field of degree at most d → Mathlib `NumberField`; N(e, 1, A(e)) → ExplicitConsequencesOfAbc §2.3; discriminant bound c(e) → 3.4; gap g(d) → 4.2; h → Mathlib `NumberField.absLogHeight₁`; C_F(d) → 10.1; root of unity → Mathlib `IsOfFinOrder`.
- Downstream use: 3-full numbers two apart (2.2(a)), 3 clauses: Q(1/10, K) → ExplicitConsequencesOfAbc §2.2; 3-full → 1.1; the bound → 2.1.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and a design has no `Suggested.lean`; the headline and padding probes do not apply at this stage.
- Source files cited only at sections outside the sample and not touched by the repairs (FS/MonicPowerValues.lean, CubicSquareProgressions.lean, BuchiSquaringDefinable.lean, BuchiMultiplicationDefinable.lean, the remaining files of P5/DC, P5/IC and P5/NFB) were not opened.
- The licence of AAC26 is taken from the manifest; I did not read the repository's licence file.
- Automatic checks set aside as false positives: the lead that ExplicitConsequencesOfAbc exists nowhere (it is the accepted package on the board described above).

## Source issues

- none

## For the human reviewers

- Licence: AAC26 is recorded as Apache-2.0, class author-page (`packages/ExplicitConsequencesOfAbcPartII/sources.toml`); the licence file of the repository was not read for this review.
- Order: the parent ExplicitConsequencesOfAbc is an accepted package on the board, not on main and not in the merge order; this roadmap can merge only after it.
- Source status: the source's statement files assert these results without hypothesis (FS/BuchiProblem.lean, its last definition); the design states them only as implications from the predicates.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9a313b8f24024ff3eac97e8ae56bf8f20d2d29fb", "job": "REV-DESIGN-ExplicitConsequencesOfAbcPartII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
