<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35654#issuecomment-7758447506 -->
Red team round 1 pass a (claude) of ade4339

Verdict: needs_changes

**Source independence:** 17 passages compared with 12 sources, none shared beyond formulae and standard names; largest share Lev02, 23 of 163 locators; contents compared with Lev02 (§§1–6): independent (0.1, 0.2, 1.1 and 1.2 meet its §§1, 2, 3 and 5 in the order the needs lines 0.2 → 1.1 → 1.2 force; the other 33 sections have no counterpart there). Two facts are passed to the human reviewers below.

**Research link:** The README's Downstream consumers: Röndigs–Spitzweck–Østvær (2024) on the second motivic stable stems use 7.1–7.3 and Layer 12; Vishik (2024) and Du–Vishik (2025) use Layers 0–2, SH(k) and MGL; Fasel (2025) and Lange–Schreieder (2025) use 5.1–5.2. Rests on the README; of these only Vis24 was read.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The height-ideal theorem of 2.1 (i), the only declaration of `Suggested.lean`, holds for every commutative formal group law over every commutative ring; its two hypotheses (p-typical, primes other than p invertible) are not needed

   The roadmap's one acceptance statement, `heightIdeal_eq_span_arakiCoeff`, and with it the README's
   second headline and target 2.1 (i), is stated "for a commutative p-typical law over a ring in which
   every prime other than p is invertible". With the library's definition of the Araki coefficients the
   statement is true with neither hypothesis, so the roadmap would register a narrowed form of a general
   library fact, and an implementer following the stated route proves less than the pins give for free.

   How I know. At the pin, `FormalGroup.arakiCoeff` is defined for every formal group law
   (`TauCeti/RingTheory/FormalGroup/Araki.lean`), and its defining recursion
   `FormalGroup.arakiCoeff_eq_coeff_sub_sum` needs only `[F.IsComm]` and `hp : p.Prime`: a_n is the
   coefficient of X^(pⁿ) in the curve `[p]T −_F Σ^F_(j<n) a_j X^(pʲ)`. Put J = (a₀, …, a_(n−1)). Modulo J
   every monomial curve a_j X^(pʲ) is the zero curve, so their formal sum S is 0 modulo J (F(X, 0) = X),
   its formal inverse is 0 modulo J, and `[p]T −_F S = F([p]T, ι(S)) ≡ [p]T` coefficientwise. Hence
   a_n − c_n ∈ J, where c_n is the coefficient of X^(pⁿ) in [p]_F. Induction with
   `FormalGroup.heightIdeal_zero` and `FormalGroup.heightIdeal_succ_eq_sup_of_sub_mem` (both need only
   `IsComm` and `hp`) gives I_n = (a₀, …, a_(n−1)). Neither `hunit` nor `hF` was used; they are only
   needed for Araki's expansion `FormalGroup.coeff_nsmulSeries_eq_sum_arakiCoeff`, which the README's
   route goes through but the statement does not need.

   Witness outside the stated hypotheses: the multiplicative law x + y + xy over ℤ at p = 2 (not
   2-typical; 3 is not a unit). [2](x) = 2x + x², so c₀ = 2, c₁ = 1, I₁ = (2), I₂ = ℤ. The recursion
   gives a₀ = 2 and a₁ = coefficient of x² in (1 + 2x + x²)/(1 + 2x) − 1 = x² − 2x³ + ⋯, that is a₁ = 1.
   So (a₀) = (2) = I₁ and (a₀, a₁) = ℤ = I₂: the equality holds where the theorem as stated says nothing.

   Smallest repair. In `Suggested.lean` drop the binders `hunit` and `hF` (the signature becomes
   `{R} [CommRing R] {p} (hp : p.Prime) (F : FormalGroup R) [F.IsComm] (n : ℕ)`), and adjust the
   docstring; in 2.1 (i) and in the second headline state it for every commutative law, say that for a
   p-typical law over a ring with the other primes inverted the a_i are the coefficients of Araki's
   expansion (which is where the two hypotheses belong), and replace the route by the one above
   (`arakiCoeff_eq_coeff_sub_sum`, then `heightIdeal_succ_eq_sup_of_sub_mem`). Tested on the instance
   above. After the repair the theorem is a short induction from three pinned declarations; the author
   would want to consider whether it is still the statement the file should carry, or whether the
   instance for F_BP (2.1 (ii)) says more.

One finding (P2), seven small corrections, three format notes. The README (2114 lines), `Suggested.lean`
(63 lines) and the four supplier additions were read in full.

## C01 — 9.1 (ii) cites SchemeKTheoryOperations §4.12 for "the nonconnective spectrum has Nisnevich descent", but §4.12 states the criterion, not the descent of K

In 9.1 (ii) (line 1200) and in the supplier contract for §4.12 (line 1972). §4.12 of
SchemeKTheoryOperations says that the empty-value condition and excision on elementary distinguished
squares characterise Čech descent of a spectrum presheaf; that K-theory satisfies Nisnevich excision
and descent is its §4.2 and §4.4 ("For finite-dimensional Noetherian X, Nisnevich excision gives the
analogous descent equivalence"). Cite §§4.2 and 4.4 for the descent of K (9.1's needs line lists
neither) and keep §4.12 for the criterion.

## C02 — The module docstring says that for P(m), P{m} and K(p, m) "only their coefficient rings are stated here", and the file states no coefficient ring

`Suggested.lean`, second bullet of "Not statable at the pins" (lines 27–29). The file declares one
theorem about height ideals of an arbitrary law; BP_*, BP_*/I(m) and K(p, m)_* are not declared.
Say that only the height-ideal statement behind I(m) is stated.

## C03 — 2.1 has no source locator, and the docstring's "Vishik, §3.2" does not state the theorem

Target 2.1 cites Tau Ceti declarations and BordismFormalGroups but no source. The docstring of
`heightIdeal_eq_span_arakiCoeff` cites Vis24 §3.2, which only recalls Landweber's ideals
I(m) = (v₀, …, v_(m−1)) "for some choice of generators" (Vis24 lines 297–300) and says nothing of
Araki's generators or of a general p-typical law. Cite Vis24 §3.2 (pp. 6–7) in 2.1 (ii) for the
ideals I(m), and in the docstring say that the general statement is the roadmap's own, with the
Brown–Peterson case recalled there.

## C04 — The comparison of 3.3's H•(S) with SchemeKTheoryOperations §6.9 is called "a cited comparison of models" and cites nothing

Third Check of 3.2 (lines 615–617). §6.9 defines H•(S) as pointed simplicial
Nisnevich sheaves with A¹-equivalences inverted; that its homotopy category is that of the
∞-category of 3.3 is a theorem neither roadmap proves. A locator is at hand: Rob15, Theorem 5.2 and
the paragraph after its proof (p. 98), which identifies H(S) with the ∞-category underlying the
Morel–Voevodsky model category; 11.1 already cites that theorem. Add it here.

## C05 — "For f smooth" in 3.2, 6.3 and 12.1 (iv) should be "for f in Sm_S"

Lines 583–584, 937, 1568. Sm_S consists of separated S-schemes of finite type (Conventions), so the
forgetful functor Sm_(S′) → Sm_S, along which f* is said to be restriction, exists only when S′ → S
is itself separated and of finite type; for a smooth non-separated f (the line with doubled origin
over S) the composite of a separated X → S′ with f is not an object of Sm_S. One word fixes the
three places.

## C06 — The three ids the package adds to EnhancedDerivedSheaves are also added, for other sections, by the open pull request of PresentableNCategories

§E0.9, §E5:presentability.7 and §E5:presentability.8 are, at the head of that pull request,
"Compact objects and the complete Segal presentation of Cat∞", "The internal Hom of PrL" and
"Spectra as an idempotent algebra of PrL". The statements differ from this package's (no
duplication); the second to merge renumbers its addition and its citations.

## C07 — The reference entry for Lev02 copies the placeholder "Vol. III" from the preprint's header

References (line 2042) and `sources.toml` (`venue`). The arXiv header line reads "ICM 2002 · Vol. III ·
1–3" (Lev02 line 6) while the running heads of the same text number the pages 58–65 (Lev02 lines 35,
76, 119): the header is the proceedings' template line, not the bibliographic data. The page numbers
the README uses (57–64) are the right ones; the volume should be taken from the published
proceedings (Vol. II in the usual record, which I did not open) or left out.

## N01 — "Assumed of §E0.9 …", "Assumed of §E5:presentability.7 …", "Assumed of §4.21 …"

Supplier contracts, lines 1905, 1915, 1926, 2013. These paragraphs describe sections the package
itself adds, so nothing is assumed: "Used from" reads correctly and cannot be taken for a request.

## N02 — 9.2 writes "§6.10.1" and "§6.10.2" for items that GeometryOfNumbersAndQuadraticArithmetic numbers "6.10.1." and "6.10.2." inside §6.10

They exist (items of §6.10, not headings); the needs line cites §6.10 only. Fine as it is; "§6.10,
items 6.10.1–6.10.2" would match the supplier's form.

## N03 — A Check that would pin R01's generality

After the repair of R01, the instance above (x + y + xy over ℤ, p = 2: a₀ = 2, a₁ = 1, I₂ = ℤ) is a
Check of 2.1 (i) that the p-typical route cannot reach.

## Dependency check

    depcheck: 36 roadmaps, 141 edges, 0 problem(s)

No UPWARD or CYCLE line. All ten suppliers (EnhancedDerivedSheaves, GeneralizedCohomology,
SchemeAndStackFoundations, AlgebraicVectorBundles, BordismFormalGroups, SchemeKTheoryOperations,
GeometryOfNumbersAndQuadraticArithmetic, HermitianKTheoryOfPoincareCategories,
QuadraticFormInvariants, MotivesAndAlgebraicCycles) are on main. The package's own additions give
MotivesAndAlgebraicCycles §4.21 a new edge to EnhancedDerivedSheaves (§§E1.3, E3.2, E5:abstract.3,
E5:presentability.1); EnhancedDerivedSheaves names MotivesAndAlgebraicCycles nowhere as a supplier
(only MotivesAndAlgebraicCyclesPartII as a consumer), so no cycle arises.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | EnhancedDerivedSheaves §E0.5, §E0.8, §E3.2, §E5:presentability.2 | yes | yes | Spaces; *presentable_universe*; *accessibleLocalization*; *spectra*, *presentableTensor*, *tensorInversion* read |
| Conventions | GeneralizedCohomology §2.11 | yes | yes | Day convolution on space-valued presheaves with its universal property, in the body of §2.11 |
| 0.1 | AlgebraicVectorBundles §4.2 | yes | title matches | body not opened beyond its first lines |
| 0.2 | BordismFormalGroups §1.2, §1.3 | yes | title matches | Lazard ring; invariant differential and logarithm |
| 0.3 | SchemeAndStackFoundations §5.1–§5.7, §5.13 | yes | title matches | §5.7 (K₀, G₀, K-theoretic push-forward) and §5.13 (`chow_affine_bundle`) opened at their first lines |
| 0.3 | SchemeKTheoryOperations §5.2, §5.5 | yes | yes | regular K-theory; projective bundle equivalence on the classes O(−i) |
| 0.5 (Check) | MotivesAndAlgebraicCycles §0.5 | yes | yes | `NumTrivial` on CH*(X)_F as the kernel of all complementary degree pairings |
| 1.1 | SchemeAndStackFoundations §5.2, §5.3 | yes | title matches | |
| 2.1 | BordismFormalGroups §1.5, §5.1 | yes | yes | §5.1: I_n = (p, v₁, …, v_(n−1)), I_∞, and the non-homogeneous (p, v₁ − 1); §1.5 holds the p-typical material |
| 3.1 | SchemeAndStackFoundations §2.12, §2.13 | yes | yes | §2.13's square: p⁻¹(Z)_red → Z an isomorphism |
| 3.1 | EnhancedDerivedSheaves §E2.7 | yes | yes | *spaceSheaves* |
| 3.1 (statement) | SchemeKTheoryOperations §4.12 | yes | yes | the criterion for spectra; not consumed |
| 3.2 | GeneralizedCohomology §2.11 | yes | yes | |
| 3.2 | EnhancedDerivedSheaves §E0.3, §E0.8, §E2.7, §E3.2, §E5:abstract.3, §E5:presentability.1 | yes | yes | all names in italics found in the cited sections |
| 3.2 (Check) | SchemeKTheoryOperations §6.9 | yes | yes | regular-base H•(S); see C04 |
| 3.3 | EnhancedDerivedSheaves §E5:presentability.7 | addition | yes | the unit under `additions/`; id free on main |
| 3.3 | EnhancedDerivedSheaves §E5:presentability.2, §E3.2 | yes | yes | |
| 4.1 | SchemeAndStackFoundations §2.13 | yes | yes | |
| 4.2 | AlgebraicVectorBundles §4.2 | yes | title matches | |
| 4.3 | SchemeAndStackFoundations §4.14 | yes | title matches | Quot schemes over Noetherian S |
| 4.3 (Check) | SchemeKTheoryOperations §6.9 | yes | yes | infinite Grassmannian over a regular base |
| 5.1 | EnhancedDerivedSheaves §E2.7 | yes | yes | truncations |
| 6.1 | EnhancedDerivedSheaves §E5:presentability.2, §E3.2, §E0.3 | yes | yes | *presentable_limit_right* is in §E5:presentability.2 |
| 6.2 | EnhancedDerivedSheaves §E3.2, §E5:presentability.2 | yes | yes | *localization_mapEquiv*, *spectra* |
| 6.3 | EnhancedDerivedSheaves §E5:presentability.2, §E0.4 | yes | yes | *tensorInversion*, *tensorInversionUniversal* |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | the telescope formula is asserted there exactly under the cyclic-permutation hypothesis 6.4 (i) supplies |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.1, §E3.3, §E5:abstract.4 | yes | yes | *exact_preservesColimits_iff_coproducts*, *stableMonoidal_homotopyCategory* |
| 6.4 | EnhancedDerivedSheaves §E0.9 | addition | yes | |
| 7.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | |
| 8.1 | EnhancedDerivedSheaves §E5:abstract.2, §E5:abstract.4 | yes | yes | *operadicAlgebras*, *commutativeAlgebras* |
| 9.1 | SchemeKTheoryOperations §1.6, §2.1, §5.2, §5.5 | yes | yes | |
| 9.1 | SchemeKTheoryOperations §4.12 | yes | no | states the criterion, not the descent of K: C01 |
| 9.1 | EnhancedDerivedSheaves §E0.5 | yes | yes | |
| 9.2 | GeometryOfNumbersAndQuadraticArithmetic §6.4, §6.8a, §6.10 | yes | yes | 6.10.1 (triangle GW^[r] → K → GW^[r+1], 2 invertible), 6.10.2 (GW^[r+4] ≃ GW^[r]) read; §6.8a's localization (`stableGWVerdierLocalization`) located |
| 9.2 | SchemeKTheoryOperations §1.6, §4.2, §5.2, §5.5 | yes | yes | |
| 9.2 | HermitianKTheoryOfPoincareCategories §0.2, §0.5 | yes | title and first lines match | the affine comparison Check itself not verified |
| 9.2, 10.3 (Checks) | QuadraticFormInvariants §4A | yes | yes | names Tau Ceti's ring file |
| 10.2 | SchemeKTheoryOperations §5.5 | yes | yes | |
| 10.3 | GeometryOfNumbersAndQuadraticArithmetic §6.10 | yes | yes | |
| 11.1 | MotivesAndAlgebraicCycles §4.6, §4.9, §4.11, §4.12 | yes | yes | unbounded DM_eff with compact generation; cancellation; cyclic condition and DM_gm; M(𝔾_m), M(ℙⁿ) |
| 11.1, 11.2 | MotivesAndAlgebraicCycles §4.21 | addition | yes | id free on main (last unit is §4.20) |
| 11.1 | GeneralizedCohomology §2.11 | yes | yes | |
| 11.1 | EnhancedDerivedSheaves §E3.2, §E5:presentability.1, .2, .7, §E5:abstract.3 | yes / addition | yes | |
| 11.2 | MotivesAndAlgebraicCycles §4.4, §4.6, §4.9, §4.12 | yes | yes | §4.4 opened at its first lines only |
| 11.2 (Check) | MotivesAndAlgebraicCycles §4.18 | yes | yes | its Check states CH^b(X) ⊗ R ≃ Hom(M(X), R(b)[2b]) |
| 11.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| 12.1 | EnhancedDerivedSheaves §E0.9, §E5:presentability.8 | additions | yes | |
| 12.2 | EnhancedDerivedSheaves §E5:presentability.8, §E5:presentability.1 | addition / yes | yes | |
| 12.3 | EnhancedDerivedSheaves §E5:presentability.8, §E3.2 | addition / yes | yes | *presentableCoreflector* |
| addition §E0.9 | EnhancedDerivedSheaves E0.2, E0.4, E0.6 | yes | yes | *stable_suspension_loop*, *stable_fibre_cofibre*, *stable_exact_iff* in E0.4; *dgNerve_shift_cone_comparison* in E0.6 |
| addition §E5:presentability.7 | EnhancedDerivedSheaves §E0.3, §E0.4, §E3.2, §E5:abstract.2, .3, §E5:presentability.2 | yes | yes | |
| addition §E5:presentability.8 | EnhancedDerivedSheaves §E0.4, §E0.9, §E3.2, §E5:presentability.2 | yes / addition | yes | |
| addition §4.21 | MotivesAndAlgebraicCycles §4.2, §4.3, §4.6, §4.9, §4.12 | yes | yes | |
| addition §4.21 | EnhancedDerivedSheaves §E1.3, §E3.2, §E5:abstract.3, §E5:presentability.1 | yes | yes | §E1.3 covers Grothendieck abelian categories, which ShNisTr(k, R) needs |

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `heightIdeal_eq_span_arakiCoeff` (2.1 (i)) | n = 0; n = 1; zero ring; 𝔾_m over ℤ, p = 2 (outside the hypotheses) | n = 0: ⊥ = span ∅; n = 1: (p) = (a₀); 𝔾_m: a₀ = 2, a₁ = 1, I₂ = ℤ = (2, 1) | true, and true without `hunit`, `hF` | R01 |
| 2.1 Check, p = 2 | F_BP to degree 3; x⁴-coefficient of [2] | log = x − (v₁/2)x² + ⋯; F = x + y + v₁xy + v₁²(x²y + xy²); F(2x, v₁x²) contributes v₁²·4x²·v₁x² = 4v₁³x⁴; total v₂ + 4v₁³ | agrees | none |
| 2.1 Check, Araki recursion | all v_i = 0, i ≥ 1 | pℓ_n = p^(pⁿ)ℓ_n, so ℓ_n = 0 for n ≥ 1 | agrees | none |
| 2.1 (iii) | p-series over K(p, m)_* | Σ^F v_i x^(pⁱ) with v_i = 0, i ≠ m: v_m x^(p^m); I_m = 0, I_(m+1) = (v_m) = ⊤ | agrees | none |
| 0.2 (vi), [ℙ¹] = −a₁₁ | CH*, K₀[β, β⁻¹] | CH: 0; K: π_*(1) = χ(O)β^(0−(−1)) = β and a₁₁ = −β | agrees | none |
| 0.3, F_K | L, M line bundles | (1 − L^∨M^∨) = (1 − L^∨) + (1 − M^∨) − (1 − L^∨)(1 − M^∨), so u + v − βuv | agrees | none |
| 0.3 Check | π_*(c₁^K(O(1))) on ℙ¹ | (χ(O) − χ(O(−1)))β⁻¹β = 1 − 0 = 1 | agrees | none |
| 0.1 Check, zero theory | (PB) over the zero ring | 0 is free of every rank over the zero ring | agrees | none |
| 0.2 (i)–(ii) | section 1 of O_X; n + 1 coordinate hyperplanes in ℙⁿ over a finite field | zero scheme ∅, so c₁(O) = 0; coordinate hyperplanes exist over every field and meet in ∅ | agrees | none |
| 0.3, (EH) from (PB) | torsor of rank r in ℙ of rank r + 1 | i_*(ξ_D^j) = ξ^(j+1), image the span of ξ, …, ξ^r, quotient free on 1 | agrees | none |
| 0.5 (ii)–(iii) | f_* y, f* x numerically trivial | ⟨f_*y, x⟩ = ⟨y, f*x⟩ = 0 both ways; θ needs θ_X onto | agrees | none |
| Orientation sign (Conventions, 8.2 (iii)) | F = x + y − βxy; c attached to O(1) here, to O(−1) in PPR08 | −F(−x, −y) = x + y + βxy; with c^here(L) = −c^PPR(L^∨) the same conjugation results | agrees | none |
| 1.1 (ii)–(iii), 1.2 Check | r = dim Y + 1, W = Y; ℙ¹ × ℙ¹ | cycle dies in step 2; [ℙ¹] = 2[ℙ¹] + a₁₁ | agrees | none |
| 3.1 Check, square over ℚ | p(s) = s² + 2s on V = 𝔸¹ ∖ {−1, −2} | p′ = 2s + 2 vanishes only at −1 (removed); p⁻¹(0) = {0, −2}, −2 removed; fibre over 0 is one ℚ-point | agrees | none |
| 3.2 (i), Day convolution | index category of X → X₀ × X₁ | (X, X, Δ) is terminal: the map to it is forced to be (a, b) | agrees | none |
| 4.3 Checks (conventions forced) | Gr(0,0) → Gr(1,2); Gr(1,1)² → Gr(2,3); runs r = 1 → 2 | new coordinate last: kernels e₂ and e₁; first: e₂ twice; blocks: ⟨e₃⟩ and ⟨e₂⟩; runs: ⟨e₃, e₄⟩ twice | agrees | none |
| 4.1 (ii), 7.2 bidegrees | join; Hopf construction for m = 1, 2, 4 | S^(2n−3,n−1) ∗ 𝔾_m = S^(2n−1,n); (2m − 1, m) = (1,1), (3,2), (7,4) | agrees | none |
| 6.2 Check, truncated suspension | F_m(A^∧m ∧ X) → F₀X | Map(A^∧m ∧ X, E_m) = Map(X, Ω^m E_m) = Map(X, E₀) | agrees | none |
| 7.2 Check, real points | θ ↦ [cos θ : sin θ] | double cover of ℝℙ¹, degree ±2; swap reverses orientation | agrees | none |
| 10.2 Check, sign of Bott class | levels (−1)ⁿ | (−1)^(n+1) b = (−b)(−1)ⁿ; PPR09K Definition 2.1 uses [O(−1)] − [O] | agrees | none |
| 10.3, th = uβ | 9.2 (iii) at X = S, n = 1 | reduced GW^[1]_0(ℙ¹, ∞) free of rank one on β; u^(n+1)β = th·uⁿ | agrees | none |
| 11.2 (iv) | Hom(R(i)[2i], R(1)[2 + s]), i ≥ 2 | by cancellation a summand of reduced H^(s−i+1)_Nis(𝔾_m^∧(i−1), R) = 0 | agrees | none |
| 12.1 (i), Mathlib indexing | `le_shift (n a n')`, a + n′ = n | Σ^a(le n) ⊆ le (n − a); SH_(≥n) = le (−n), SH_(≤n) = ge (−n) | agrees | none |
| 12.2 (i) | Σ^(2,1)Σ^∞X₊ | Σ^(1,0) of a summand of Σ^∞(𝔾_m × X)₊ | agrees | none |
| 12.3 Check, Bachmann | f̃₀E versus f₀(τ_(≥0)E) | Bac17 Proposition 4 (3): r is t-exact; ARO20 Remark 2.2 | agrees | none |
| addition §E0.9, Check 2 | cone of 3 on ℤ | Hom(C(3), ℤ[1]) = ℤ/3; an isomorphism of triangles forces εδ = −εδ, 2δ ≠ 0 | agrees | none |
| addition §E5:presentability.7, Checks | finite sets, a = 2, b = 3; S⁰ | ab + 1 = 7; S⁰ ∧ S⁰ two points, S⁰ × S⁰ four | agrees | none |
| addition §E5:presentability.8, indexing Check | `ge_shift`, `ge_one_le` at the pin | Σ⁻¹C′ ⊆ ge 1 ⊆ ge 0 would make Σ⁻¹S connective | agrees | none |
| addition §4.21, Checks | ℤ → ℤ/2; zero map R_tr(X × 𝔸¹) → R_tr X | ℤ/2 ⊗^L ℤ/2 in degrees 0, −1; M(X) ≠ 0 for X ≠ ∅, R ≠ 0 | agrees | none |

`#check` comparison: the worker's elaborated signature of the one declaration was compared with
2.1 (i); binders and generality agree with the README as it stands (and both change under R01). No
Lean was run in this pass.

## Verified sound

- Declarations read: 1 of 1. Headline theorems: four in the README; one stated, three named in the
  docstring as not statable with the missing carriers (oriented theories; SH(S); KGL, KQ, MR, slices).
  No statable headline is absent; nothing is padding by the one-tactic probe (the theorem needs an
  induction), though see R01.
- Targets read: all 37 sections of Layers 0–12, the Conventions, scope, contracts and references.
- Pinned declarations checked at the pins: the 60 distinct library names the README writes in code
  font were all found; opened and read among them: `FormalGroup.heightIdeal_eq_span`, `heightIdeal_succ_eq_sup_of_sub_mem`,
  `coeff_nsmulSeries_eq_sum_arakiCoeff` (its hypotheses `hF`, `hunit` confirmed), `TauCeti.hazewinkelLift`
  (ring maps out of `MvPolynomial ℕ+ ℤ`), `TauCeti.LazardRing.grading` (a_ij in degree 2(i + j − 1)),
  `SSet.IsStable`, Mathlib's `TStructure` fields `le_shift`, `ge_shift`, `ge_one_le`.
- Locators verified against the texts: about 110, in Lev02 (12), Vis19 (7), Vis24 (4), MV99 (10,
  printed page = file page + 43), PPR08 (5), PPR09K (9), Hoy15 (6), DI13 (5), AM11 (10), SO12 (3),
  ARO20 (3), Bac17 (1), NSO09 (1), Voe02 (1), Rob15 (8), HA (12), BH21 (6), Sch17 (6), PW18 (5), LP09
  (1). No wrong page or number found.
- Checks tested: 29 rows above, all agree.
- Sibling citations checked: 54 rows above; 1 does not state what is used (C01).
- Supplier additions: four units, each at the next free id of its layer on main (E0.9 after E0.8;
  E5:presentability.7 and .8 after .6; 4.21 after 4.20), in the suppliers' heading form, with needs
  lines, no record line, no gap wording, sources cited only by locators the README's References give.
  None is already stated on main: EnhancedDerivedSheaves uses "the distinguished triangles of cofibre
  sequences" in *stableMonoidal_homotopyCategory* without a target for them; no roadmap on main or
  open states the smash product of pointed objects, HA 1.4.4.11 as a target, or an ∞-categorical
  DM_eff.
- Ownership: no roadmap on main states SH(S), MGL, KGL, KQ, oriented cohomology theories on Sm_k,
  A¹-connectedness or the slice filtration for schemes (searched by object). The narrower regular-base
  H•(S) and ℤ × Gr of SchemeKTheoryOperations §6.9 are cited as such.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option` or gap token in
  the README, the Lean file or the additions.

## Not verifiable

- CD19 locators (Proposition 5.1.12, Definition 5.2.16, §11.1, 11.2.16, Definition 11.2.17): the
  extraction renders the book's figures as glyph names and none of the numbers could be matched.
- LM07 (Definition 1.1.2, Chapter 2): cited by locator only; text not available.
- RSO24, DV25, Fas25, LS25, AHI25 (Downstream consumers) and the Voe02 §1 locator: not opened.
- The Check of 9.2 that GW^[n](Spec A) agrees with HermitianKTheoryOfPoincareCategories §0.5 in
  nonnegative degrees: neither side was computed.
- 10.1 (iii), that PPR08's identification (ℙ¹, ∞) ≃ T is the zigzag of 4.1: read in PPR08 §1.2 only
  as far as the sign condition c|ℙ¹ = −Σ(1) (PPR08 line 125); the identification itself was not traced.
- Elaboration of the Lean file: not run here.

## Questions for the author

- 2.1 fixes K(p, m)_* with Araki's v_i, while Vis24 §3.2 says "for some choice of generators". The
  kernels (p, v_i : i ≠ m) agree for Araki's and Hazewinkel's generators modulo p; is that the
  comparison intended, and would a Check say so?

## Source issues

- **Misprint** in Lev02 at the header of p. 57: the source says the paper is in "Vol. III", pages 1–3; it should be the pages 57–66 that its own running heads show, in the volume of the published proceedings; affects nothing.
- **Misprint** in ARO20 at Remark 2.2, p. 4: the source says the very effective cover with index q equals the effective cover f₀ of the connective cover; it should be the very effective cover with index 0; affects nothing.

Source independence: 17 passages compared with 12 sources, none shared beyond formulae and standard names; largest share Lev02, 23 of 163 locators; contents compared with Lev02 (§§1–6): independent (0.1, 0.2, 1.1 and 1.2 meet its §§1, 2, 3 and 5 in the order the needs lines 0.2 → 1.1 → 1.2 force; the other 33 sections have no counterpart there). Two facts are passed to the human reviewers below.

Research link: The README's Downstream consumers: Röndigs–Spitzweck–Østvær (2024) on the second motivic stable stems use 7.1–7.3 and Layer 12; Vishik (2024) and Du–Vishik (2025) use Layers 0–2, SH(k) and MGL; Fasel (2025) and Lange–Schreieder (2025) use 5.1–5.2. Rests on the README; of these only Vis24 was read.

## For the human reviewers

- **Licence.** The axiom list of 0.1 keeps Vis19 Definition 2.1's labels (D1), (D2), (A1), (A2), (PB), (EH) and order; the longest shared run is about 11 words in (D2) (Vis19 lines 185–209). It is the hypothesis list of a standard definition.
- **Licence.** The four construction steps of 1.1 follow the four steps of Lev02 §3 (lines 112–138) in order, in other words; the construction has that order.
- **Not tested.** LM07, the primary source for 0.1 and 1.1, is cited by locator only; Lev02, read in its place, is a survey whose definition opens "roughly speaking". CD19's locators could not be matched in its extraction.
- **Scope.** The only Lean statement is a formal-group fact; every motivic headline is declared not statable at the pins (`Suggested.lean`, lines 19–42).
- **Scope.** 3.2 and 4.3 state general-base forms of H•(S) and ℤ × Gr that SchemeKTheoryOperations §6.9 on main builds over a regular base; the README cites §6.9 as the narrower owner (lines 1729–1730).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ade433930997e79ad647cb4deba4d7edc10fcb5d", "job": "RT-MotivicHomotopyAndCobordismDictionary~1a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
