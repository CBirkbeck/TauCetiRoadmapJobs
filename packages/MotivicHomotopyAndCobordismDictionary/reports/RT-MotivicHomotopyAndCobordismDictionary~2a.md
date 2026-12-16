<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35654#issuecomment-7759996608 -->
Red team round 2 pass a (claude) of 2a11498

Verdict: needs_changes

**Source independence:** 12 passages compared with 8 sources (Lev02 §1 and §3, Vis19 Definition 2.1, (EXCI), §2.1 and §7, Vis24 §2 and §3.2, Sch17 §9, DI13 Example 2.12, Fas25 §2, ARO20 §2), none shared beyond formulae and standard names; largest share Lev02, 23 of 186 locators; contents compared with Lev02 (§§1–6): independent (0.1, 0.2, 1.1 and 1.2 meet its §§1, 2, 3 and 5 in the order the needs lines 0.2 → 1.1 → 1.2 force; its §4 and §6 are absent and the other 33 sections have no counterpart there).

**Research link:** The README's Downstream consumers: Röndigs–Spitzweck–Østvær (2024) use 7.1–7.3 and Layer 12; Vishik (2024) and Du–Vishik (2025) use Layers 0–2, SH(k) and MGL; Fasel (2025) and Lange–Schreieder (2025) use 5.1–5.2. Rests on the README; of these Vis24, Fas25 (§§1–2) and RSO24 (§1) were opened.

**For the human reviewers:** this review raises 5 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route for homotopy invariance of GW^[n] in 9.2 (ii) rests on the homotopy invariance of triangular Witt groups of regular schemes, which no section, supplier or library declaration provides

   9.2 lists (ii) under "Prove (owned here)" and gives the route (lines 1266–1269): "the statement for
   K-theory (SchemeKTheoryOperations §5.2) and for the triangular Witt groups of regular schemes,
   combined by Karoubi's fundamental theorem". The first input has an owner; the second has none, so an
   implementer reaches the Witt groups and has nothing to cite. It is not a formality: Schlichting's
   proof of Theorem 9.8 takes exactly this input from outside (Sch17 line 4095, printed p. 82: the
   K-theory statement from Quillen and the Witt statement from a theorem of Balmer), and Balmer's
   theorem is a result of the size of the others in this section. The needs line of 9.2 lists
   GeometryOfNumbersAndQuadraticArithmetic §§6.4, 6.8a, 6.10, SchemeKTheoryOperations §§1.6, 4.2, 5.2,
   5.5 and HermitianKTheoryOfPoincareCategories §§0.2, 0.5; I opened §6.8a and §6.10 and neither states
   it (6.10.1 only says that the negative groups of GW are triangular Witt groups). A search of the
   roadmaps on main and at the open heads for triangular Witt groups and for homotopy invariance of
   Witt groups finds that definition and one Check for a field in QuadraticFormInvariantsPartII
   (W(𝔸¹_k) = W(k)), nothing for regular schemes. Everything downstream of (ii) depends on it: that
   KO^[n] lies in H•(S), hence KQ (10.3), kq (12.4) and the fourth headline.

   The smallest repair is to make the input a named statement of 9.2: "for X regular, Noetherian and
   separated with 1/2 ∈ Γ(X, O_X), n ∈ ℤ and i < 0, π_i GW^[n](X) → π_i GW^[n](X × 𝔸¹) is an
   isomorphism", either as a target owned here with its own route, or, as the roadmap does for the ring
   structures, as a cited theorem (the locator the README can give is Sch17, proof of Theorem 9.8,
   p. 82, which names Balmer's theorem), with (ii) then said to hold relative to it. With that
   statement in place the route of (ii) closes: the Bott sequence of (iv) and induction on the degree
   give all π_i from K-theory and the negative groups.

One finding (P2), two small corrections, one format note. The README (2152 lines), `Suggested.lean`
(66 lines) and the four supplier additions were read in full. Both findings of round 1 are repaired
and the repairs introduced no error.

## Round 1: verification of the repairs

- **1a/F01 (P2), the height-ideal theorem carried two unneeded hypotheses: repaired.** 2.1 (i) now
  reads "Let R be a commutative ring and F a commutative formal group law over R … For every n ≥ 0
  the n-th height ideal of F is (a₀, …, a_(n−1))", the overview headline reads "Let p be a prime and
  F a commutative formal group law over a commutative ring", and the Lean signature is
  `{R} [CommRing R] {p} (hp : p.Prime) (F : FormalGroup R) [F.IsComm] (n : ℕ)`. At the pin,
  `FormalGroup.arakiCoeff` is defined for every law, `FormalGroup.arakiCoeff_eq_coeff_sub_sum` needs
  only `[F.IsComm]`, and only `FormalGroup.coeff_nsmulSeries_eq_sum_arakiCoeff` takes `hF` and
  `hunit` (`TauCeti/RingTheory/FormalGroup/Araki.lean`); `FormalGroup.heightIdeal_succ_eq_sup_of_sub_mem`
  takes `hp` and the congruence only (`TauCeti/RingTheory/FormalGroup/Height/Ideal.lean`). The new
  route (reduce modulo J, then induct) uses declarations that all exist with the stated content.
  The new Check was recomputed: for x + y + xy over ℤ and p = 2, (1 + x)²/(1 + 2x) − 1 =
  x² − 2x³ + ⋯, so a₁ = 1; F(2x, x²) = 2x + x² + 2x³, while [2](x) = 2x + x².
- **1b/F01 (P2), f_♯ for smooth non-separated f: repaired** in all six places (3.2 definition and
  (iii), 3.3 (iii), 6.3 definition and (iii), 12.1 (iv)): "For f smooth and separated, S′ is an object
  of Sm_S (it is Noetherian, so f is of finite type)". The argument is right: smooth is locally of
  finite presentation and a morphism from a Noetherian scheme is quasi-compact. The new Check (the
  line with doubled origin over 𝔸¹_k) is a correct counterexample.
- **1a/C01: repaired.** 9.1 (ii) cites SchemeKTheoryOperations §4.2 and §4.4; §4.2 states "Supported
  𝕂 sends every qcqs elementary Nisnevich square to a homotopy pullback" and §4.4 the Nisnevich
  descent equivalence for finite-dimensional Noetherian X.
- **1a/C02: repaired** (docstring: "Their coefficient rings `BP_*/I(m)` and `K(p, m)_*` are not
  declared either; only the height-ideal theorem behind `I(m)` is stated here").
- **1a/C03 and 1b/C01: repaired.** 2.1 (ii) cites Vis24 §3.2 (p. 7), which is where the ideals
  I(m) = (v₀, …, v_(m−1)) are recalled (Vis24 lines 297–300, printed p. 7), and the docstring says
  the general statement is the roadmap's own.
- **1a/C04: repaired** (the comparison Check of 3.2 cites Rob15 Theorem 5.2; the remark that affine
  opens of a smooth S-scheme lie in Sm_S is right, a morphism from an affine scheme being separated).
- **1a/C07, 1b/C02, 1b/N02, 1a/N01 and 1b/N03: repaired** as the repair report says (no volume number
  for Lev02; "the invariant differential" for BordismFormalGroups §1.3; the Remark after Bac17
  Proposition 4; "Used from §…").
- **1a/C06 and 1b/N01** (ids shared with another package): unchanged, as it must be; see N01.
- **1a/N02**: not applied, with a reason that holds (the supplier writes "§6.10.1" itself).

## C01 — 9.2 (i) and (iii) cite, for GW^[n], theorems that Schlichting states for the Karoubi–Grothendieck–Witt spectrum

9.2 defines GW^[n](X) as the spectrum whose negative groups are triangular Witt groups, and cites
Sch17 Theorems 9.6 and 9.7 for its Nisnevich descent (line 1262). In the source, Theorems 9.5–9.7
are about the Karoubi form (Sch17 lines 4042–4084, "homotopy cartesian diagram of
Karoubi-Grothendieck-Witt spectra"), whose negative groups also see negative K-theory. The statement
of (i) is nevertheless true in Layer 9: on a regular Noetherian separated scheme with 1/2 the two
spectra agree (Sch17 Proposition 9.3 (2), p. 78), and every corner of a square in Sm_S is such a
scheme. The README never names that proposition, and the route "localization for Grothendieck–Witt
spectra of dg categories (GeometryOfNumbersAndQuadraticArithmetic §6.8a)" meets the same point from
the supplier's side: §6.8a proves localization for Verdier sequences and says that a Karoubi quotient
needs its own K₀ comparison, while restriction to an open subscheme is in general only a quotient up
to direct factors.

Would suggest one sentence in (i): Sch17 states 9.5–9.7 for the Karoubi form, which agrees with
GW^[n] on regular Noetherian separated schemes with 1/2 by Proposition 9.3 (2); and in the route,
that K₀(X) → K₀(U) is onto for regular X, so the sequence of perfect complexes with support is a
Verdier sequence and §6.8a applies.

## C02 — "Fas25 (Introduction) uses these sheaves" follows a bigraded definition that Fasel indexes differently

In 5.1 (line 827) π_(a,b)^(A¹)(Y) is the sheaf of U ↦ [S^(a,b) ∧ U₊, Y] with S^(a,b) = (S¹)^∧(a−b) ∧
𝔾_m^∧b, and the next sentence sends the reader to Fas25. Fasel's π_(i,j)^(A¹)(F) is the sheaf of
U ↦ [S^i ∧ 𝔾_m^∧j ∧ U₊, F] (Fas25 lines 164–170, in §2, Preliminaries), which is π_(i+j, j) here;
his Introduction uses only the single-indexed π_d^(A¹)(𝔸^d ∖ 0). A reader who carries indices across
is off by the weight. The Conventions already record the same kind of difference for Hoyois; one
clause would do it here: "Fas25 §2 writes π_(i,j) for π_(i+j, j) in this indexing".

## N01 — The ids E0.9, E5:presentability.7 and E5:presentability.8 are also added to EnhancedDerivedSheaves by the PresentableNCategories package and its open pull request

The contents differ (no duplication). The second to merge renumbers its addition and its citations.

## Dependency check

    depcheck: 36 roadmaps, 141 edges, 0 problem(s)

No UPWARD or CYCLE line. The ten roadmap suppliers are all on main. The addition §4.21 gives
MotivesAndAlgebraicCycles an edge to EnhancedDerivedSheaves (§§E1.3, E3.2, E5:abstract.3,
E5:presentability.1); EnhancedDerivedSheaves names MotivesAndAlgebraicCycles nowhere as a supplier,
so no cycle arises.

## Supplier citations

Resolved again this round against the suppliers as they are on main. "Read" means the body of the
section was opened this round; "heading and names" means the heading and every italic name the
README attributes to the section were found there.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | EnhancedDerivedSheaves §E0.5, §E0.8, §E3.2, §E5:presentability.2 | yes | yes | heading and names (*presentable_universe* in §E0.8; *spectra*, *presentableTensor*, *tensorInversion* in §E5:presentability.2) |
| Conventions, 3.2, 11.1 | GeneralizedCohomology §2.11 | yes | yes | heading; body as in round 1 |
| 0.1, 4.2 | AlgebraicVectorBundles §4.2 | yes | title matches | relative Spec as a right adjoint |
| 0.2 | BordismFormalGroups §1.2, §1.3 | yes | yes | headings (Lazard ring; invariant differential, logarithm and exponential) |
| 0.3, 1.1 | SchemeAndStackFoundations §5.1–§5.7, §5.13 | yes | titles match | eight headings found |
| 0.3 | SchemeKTheoryOperations §5.2, §5.5 | yes | yes | read: regular K-theory and NK = 0; the basis O(−i), 0 ≤ i < r |
| 0.5 (Check) | MotivesAndAlgebraicCycles §0.5 | yes | yes | heading |
| 2.1 | BordismFormalGroups §1.5, §5.1 | yes | yes | §5.1 read: I_n = (p, v₁, …, v_(n−1)), I_∞, and the non-homogeneous (p, v₁ − 1) |
| 3.1 | SchemeAndStackFoundations §2.12, §2.13 | yes | yes | headings |
| 3.1, 3.2, 5.1 | EnhancedDerivedSheaves §E2.7 | yes | yes | read: sheaves of spaces as the localization at covering sieves, with truncations |
| 3.2 | EnhancedDerivedSheaves §E0.3, §E0.8, §E3.2, §E5:abstract.3, §E5:presentability.1 | yes | yes | §E3.2 and §E5:abstract.3 read |
| 3.2, 4.3 (Checks) | SchemeKTheoryOperations §6.9 | yes | yes | read: H•(S), the infinite Grassmannian and [Sⁿ ∧ X₊, ℤ × Gr] ≅ K_n(X) for regular Noetherian separated S |
| 3.3 | EnhancedDerivedSheaves §E5:presentability.7 | addition | yes | the unit read in full; id free on main (last unit there is .6) |
| 3.3 | EnhancedDerivedSheaves §E5:presentability.2, §E3.2 | yes | yes | |
| 4.1 | SchemeAndStackFoundations §2.13 | yes | yes | |
| 4.3 | SchemeAndStackFoundations §4.14 | yes | title matches | |
| 6.1, 6.2 | EnhancedDerivedSheaves §E5:presentability.2, §E3.2, §E0.3 | yes | yes | *presentable_limit_right* and *spectra* read |
| 6.3 | EnhancedDerivedSheaves §E5:presentability.2, §E0.4 | yes | yes | *tensorInversion* read: the telescope formula under the cyclic-permutation hypothesis only |
| 6.4 | EnhancedDerivedSheaves §E5:presentability.1, .2, §E3.3, §E5:abstract.4 | yes | yes | *exact_preservesColimits_iff_coproducts* and *stableMonoidal_homotopyCategory* read |
| 6.4, 12.1 | EnhancedDerivedSheaves §E0.9 | addition | yes | the unit read in full; id free on main (last unit there is E0.8) |
| 7.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | |
| 8.1 | EnhancedDerivedSheaves §E5:abstract.2, §E5:abstract.4 | yes | yes | *operadicAlgebras*, *commutativeAlgebras* found |
| 9.1 | SchemeKTheoryOperations §1.6, §2.1, §4.2, §4.4, §4.12, §5.2, §5.5 | yes | yes | §4.2, §4.4, §5.2, §5.5 read |
| 9.1 | EnhancedDerivedSheaves §E0.5 | yes | yes | |
| 9.2 | GeometryOfNumbersAndQuadraticArithmetic §6.4, §6.8a, §6.10 | yes | yes, except for 9.2 (ii) | §6.8a and §6.10 read; neither states homotopy invariance of Witt groups (S01); §6.8a's localization is for Verdier sequences (C01) |
| 9.2 | SchemeKTheoryOperations §1.6, §4.2, §5.2, §5.5 | yes | yes | |
| 9.2 | HermitianKTheoryOfPoincareCategories §0.2, §0.5 | yes | titles match | |
| 9.2, 10.3 (Checks) | QuadraticFormInvariants §4A | yes | yes | |
| 10.2 | SchemeKTheoryOperations §5.5 | yes | yes | |
| 10.3 | GeometryOfNumbersAndQuadraticArithmetic §6.10 | yes | yes | 6.10.1 (the triangle, K connective) and 6.10.2 (GW^[r+4] ≃ GW^[r]) read |
| 11.1 | MotivesAndAlgebraicCycles §4.6, §4.9, §4.11, §4.12 | yes | yes | all four read: unbounded DM_eff with compact generation; cancellation, also on the unbounded compact subcategory; the cyclic condition for the Tate object over a perfect field; M(𝔾_m), M(ℙⁿ) |
| 11.1, 11.2 | MotivesAndAlgebraicCycles §4.21 | addition | yes | the unit read in full; id free on main (last unit there is §4.20) |
| 11.1 | EnhancedDerivedSheaves §E3.2, §E5:presentability.1, .2, .7, §E5:abstract.3 | yes / addition | yes | |
| 11.2 | MotivesAndAlgebraicCycles §4.4, §4.6, §4.9, §4.12 | yes | yes | §4.6 read: Hom(M(X), L[n]) as Nisnevich hypercohomology of local L |
| 11.2 (Check) | MotivesAndAlgebraicCycles §4.18 | yes | title matches | |
| 11.2 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | |
| 12.1, 12.2, 12.3 | EnhancedDerivedSheaves §E5:presentability.8 | addition | yes | the unit read in full |
| 12.2, 12.3 | EnhancedDerivedSheaves §E5:presentability.1, §E3.2 | yes | yes | *presentableCoreflector* read: a presentable full subcategory closed under colimits has a coreflector |
| addition §E0.9 | EnhancedDerivedSheaves E0.2, E0.4, E0.6 | yes | yes | *stable_suspension_loop*, *stable_fibre_cofibre*, *stable_exact_iff* in E0.4; *dgNerve_shift_cone_comparison* in E0.6 |
| addition §E5:presentability.7 | EnhancedDerivedSheaves §E0.3, §E0.4, §E3.2, §E5:abstract.2, .3, §E5:presentability.2 | yes | yes | |
| addition §E5:presentability.8 | EnhancedDerivedSheaves §E0.4, §E0.9, §E3.2, §E5:presentability.2 | yes / addition | yes | |
| addition §4.21 | MotivesAndAlgebraicCycles §4.2, §4.3, §4.6, §4.9, §4.12 | yes | yes | the unit writes "upper distinguished squares", the supplier's own term (its §4.3) |
| addition §4.21 | EnhancedDerivedSheaves §E1.3, §E3.2, §E5:abstract.3, §E5:presentability.1 | yes | yes | |

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `heightIdeal_eq_span_arakiCoeff` (2.1 (i)) | n = 0; n = 1; x + y + xy over ℤ at p = 2 | span ∅ = ⊥ = I₀; I₁ = (p) = (a₀); a₁ = 1 from x²/(1 + 2x), so (2, 1) = ℤ = I₂ | true as typed | none |
| 2.1 Check, p = 2 | F_BP to degree 3; x⁴ in [2] | ℓ₁ = −v₁/2; F₃ = v₁²(x²y + xy²); only x²y contributes to x⁴ in F(2x, v₁x²): 4v₁³; total v₂ + 4v₁³ | agrees | none |
| 2.1 Check, expansion fails for 𝔾_m | F(2x, x²) | 2x + x² + 2x³ against [2](x) = 2x + x² | agrees | none |
| 2.1 (iii) | K(p, m)_* | only v_m survives: [p](x) = v_m x^(p^m); I_m = 0, I_(m+1) = (v_m) = ⊤ | agrees | none |
| 0.2 (iv), Jouanolou step | J ⊂ ℙ^N × ℙ^N | the incidence section trivialises O(1, 1) on J, so O(1, 0) ≅ O(0, −1) there | agrees | none |
| 0.2 (vi) and Mishchenko | ℙ¹ × ℙ¹; r = 1 | [ℙ¹] = 2[ℙ¹] + a₁₁; (1 + a₁₁x)⁻¹ = 1 + [ℙ¹]x + ⋯; Vis19 Proposition 7.2 with f = 1: the coefficient of t^r in ω | agrees | none |
| 0.2 first Check | K₀[β, β⁻¹] on ℙ¹ × ℙ¹ | c₁(O(1, 0)) = [O_(pt × ℙ¹)]β⁻¹; product [O_pt]β⁻²; defect −[O_pt]β⁻¹ ≠ 0 | agrees | none |
| 0.3, degrees and law | f of codimension d; L, M | xβⁱ in degree −i goes to degree d − i; (1 − L^∨M^∨)β⁻¹ = u + v − βuv | agrees | none |
| 0.4 (i), (EXCI) at Z = ∅ | smooth Z; Z = ∅ | id_Z is terminal among projective V → Z; A_*(∅) = 0 so j* is bijective | agrees | none |
| 0.5 (ii)–(iii) and CH Check | torsion class in CH* | ⟨y, f*x⟩ = ⟨f_*y, x⟩; pairing in ℤ, so x ⊗ 1 trivial iff x trivial | agrees | none |
| 1.2 Check over any field | step 4 on ℙ¹ × ℙ¹ | terms of degree ≥ 3 contain two bundles from one factor and die in step 2 (r = 2 > 1); u, v give [ℙ¹], uv gives 1 | agrees | none |
| 3.1 (i), finite subfamilies | Noetherian X | a residually trivial lift of a generic point is an isomorphism near it; Noetherian induction on the complement | agrees | none |
| 3.1 Check over ℚ | s² + 2s on 𝔸¹ ∖ {−1, −2} | derivative vanishes only at −1; fibre over 0 in V is {0} | agrees | none |
| 3.2 (i) | comma category of X → X₀ × X₁ | (X, X, Δ) terminal: the map to it is the pair of components | agrees | none |
| 3.2 new Check | doubled-origin line over 𝔸¹_k | smooth, Noetherian, not separated: S′ ∉ Sm_S | agrees | none |
| 4.1 (ii), (iv) | n = 2; the 3-cycle | 𝔾_m ∗ 𝔾_m = S¹ ∧ S^(2,2) = S^(3,2); a 3-cycle matrix has determinant 1 and SL₃(ℤ) is generated by elementary matrices | agrees | none |
| 4.3 Checks | Gr(1,1)² → Gr(2,3) and → Gr(2,4) | blocks: kernels ⟨e₃⟩ and ⟨e₂⟩; runs: e₁ ↦ (e₁, 0), e₂ ↦ (0, e₁), e₃ ↦ (e₂, 0), e₄ ↦ (0, e₂), both composites kill e₃, e₄ | agrees | none |
| 4.3 base point | Gr(0,0) → Gr(1,1) → Gr(1,2) | e₁ ↦ 1, e₂ ↦ 0, the point [1 : 0] = ∞ of 4.1 | agrees | none |
| 6.1 (i), 6.2 (ii) | left adjoint of (source, target); locality | Hom((X → X ⊔ Y), (E → F)) = Hom(X, E) × Hom(Y, F); Map(F_(n+1)(A ∧ X), E) = Map(X, Ω_A E_(n+1)) | agrees | none |
| 6.3 (i) | T = S¹ ∧ 𝔾_m invertible | a tensor factor of an invertible object is invertible | agrees | none |
| 7.2 bidegrees | m = 1, 2, 4 | Hopf construction S^(4m−1,2m) → S^(2m,m): (1,1), (3,2), (7,4); 𝔾_m, SL₂ ≃ 𝔸² ∖ 0 | agrees | none |
| 7.3 (i) | m_i = μ₁ ⋯ μ_i | μ_k divides m_j for j ≥ k; the colimit of ℤ is {a/(m₁ ⋯ m_j)} = Λ | agrees | none |
| 8.2 (iii), Conventions | x + y − βxy | c′ = −c gives F′(x, y) = −F(−x, −y) = x + y + βxy | agrees | none |
| 9.1 (iii), Check | X × ℙ¹; b | restriction to ∞ sends (a, b) to a + b, fibre on 1 − [O(−1)]; b = [O_0], push-forward [O_S] | agrees | none |
| 9.2 (i), GW against Karoubi GW | regular X; Sch17 9.5–9.7, 9.3 (2) | the cited theorems are for the Karoubi form; equal to GW when K_i = 0 for i < 0 | true in Layer 9, citation incomplete | C01 |
| 9.2 (ii), inputs of the route | Sch17 proof of 9.8 | K-theory: SchemeKTheoryOperations §5.2; Witt groups: no owner | unowned input | S01 |
| 10.1 (i) | level m of the zigzag | T^∧(m−n) ∧ E_n for n ≤ m with identities backward, ∗ beyond: colimit E_m | agrees | none |
| 10.2 (i), (iii) | n ≥ 0; (2,1) and (1,1) | level n of T^∧n ∧ KGL is K: [S^i ∧ X₊, K]; K₁ restrictions onto, no lim¹ | agrees | none |
| 10.3 (i) | q ≥ 0, p ≤ 2q | [S^(2q−p) ∧ X₊, KO^[q]] = GW^[q]_(2q−p)(X) | agrees | none |
| 11.2 (iv) | i ≥ 2, every s | Hom(R(i)[2i], R(1)[2+s]) = reduced H^(s−i+1) of 𝔾_m^∧(i−1) with constant R = 0 (H⁰ reduced is 0, higher vanish on irreducible smooth schemes) | agrees | none |
| 12.1 (i) | `le_shift (n a n')`, a + n′ = n | Σ^a(le n) ⊆ le (n − a): SH_(≥n) = le (−n), SH_(≤n) = ge (−n); `zero'` is Hom(le 0, ge 1) = 0 | agrees | none |
| 12.2 (i), 12.3 (i) | Σ^(2,1)Σ^∞X₊ | Σ^(1,0) of the cofibre of X₊ → (𝔾_m × X)₊ | agrees | none |
| 12.3 last Check | f̃₀ against f₀τ_(≥0) | f₀ t-exact (Bac17 Proposition 4 (3)) puts f₀τ_(≥0)E in SH^eff ∩ SH_(≥0) = SH^veff, with the right mapping spaces | agrees | none |
| 12.4 Check | 𝟙 very effective | [𝟙, kq] = [𝟙, KQ] = GW^[0]_0(k) | agrees | none |
| addition §E0.9, Check 2 | C(3) | Hom(ℤ/3, ℤ[1]) = ℤ/3; a = b = c = ε forced; εδ = −εδ fails | agrees | none |
| addition §E5:presentability.7 | a = 2, b = 3; objects under S⁰ | 7 points; initial id_(S⁰) and terminal S⁰ → ∗ differ | agrees | none |
| addition §E5:presentability.8 | `ge_shift` at n = 0, a = −1; Σ⁻¹Hℤ | Σ⁻¹C′ ⊆ ge 1 ⊆ ge 0; π_n = 0 for n ≥ 0, π₋₁ = ℤ | agrees | none |
| addition §4.21 (iv) and Check | unit at M(X); R not in the image | the unit is an equivalence at M(X) by cancellation on compacts; Hom(L(1), R[n]) = 0, Hom(R, R) = R | agrees | none |

## Suggested.lean

| declaration | section and context | README | result |
|---|---|---|---|
| `heightIdeal_eq_span_arakiCoeff` | Layer 2; no `variable` block; binders `{R} [CommRing R] {p} (hp : p.Prime) (F : FormalGroup R) [F.IsComm] (n : ℕ)` | 2.1 (i): every commutative law over every commutative ring, every n ≥ 0 | the elaborated type (`F.heightIdeal p n = Ideal.span (F.arakiCoeff hp '' Set.Iio n)`) equals the README's statement; no binder lost |

The elaborated signature supplied with the review was compared with 2.1 (i); no Lean was run in this
pass. Headline theorems of the README: four. One is stated; three are named in the module docstring
with the missing carriers, which I confirmed absent at the pins (no quasi-projective morphisms or
vector-bundle torsors in either library; `SSet.IsStable` and `SSet.Quasicategory` exist, presentable
∞-categories do not). No statable headline is absent. The one theorem is not padding by the
one-tactic probe: no pinned declaration relates `arakiCoeff` to `heightIdeal`, and the proof needs
the reduction modulo J and an induction.

## Verified sound

- Declarations read: 1 of 1. Targets read: all 37 sections of Layers 0–12, with the Conventions,
  scope, contracts and references; the four supplier additions.
- Pinned declarations: every dotted library name in the README (64) was matched to a
  declaration at the pins and every cited file exists. Opened and read: `FormalGroup.arakiCoeff`,
  `arakiCoeff_zero`, `map_arakiCoeff`, `arakiCoeff_eq_coeff_sub_sum`,
  `coeff_nsmulSeries_eq_sum_arakiCoeff`, `FormalGroup.heightIdeal` and its `_zero`, `_one`, `_mono`,
  `_eq_span`, `_succ_eq_sup_of_sub_mem`, `_𝔾ₘ_eq_top`, `TauCeti.hazewinkelIntegralFormalGroup`,
  `TauCeti.hazewinkelLift`, `TauCeti.heightIdeal_hazewinkelIntegralFormalGroup`,
  `TauCeti.adjoin_range_arakiCoeff_eq_top`, `TauCeti.algebraicIndependent_arakiCoeff`, Mathlib's
  `TStructure` (fields `le_shift`, `ge_shift`, `zero'`, `ge_one_le`), and the quotient convention of
  Tau Ceti's projective bundle.
- Locators verified against the texts this round: 41, in Lev02 (12), Vis19 (8), Vis24 (6), Sch17
  (7), DI13 (4), ARO20 (3) and Fas25 (1). No wrong page or number.
- Checks tested: 37 rows above; all agree.
- Sibling citations checked: 43 rows above; every section exists; one route input has no owner
  (S01).
- Supplier additions: four units, each at the next free id of its layer on main, in the supplier's
  heading form, with needs lines, no record line and no gap wording; sources cited only by locators
  the README's References give. None is stated already on main.
- Ownership against open pull requests: searched by object (motivic spaces, SH, MGL, KGL, KQ,
  oriented cohomology theories, triangular Witt groups); no other owner. The regular-base H•(S) and
  ℤ × Gr of SchemeKTheoryOperations §6.9 are cited as the narrower owner.
- Policy: no pull-request number, process word, machine path, `lemma`, `set_option` or gap wording
  in the README, the Lean file or the additions.

## Not verifiable

- CD19 locators (Proposition 5.1.12, Definition 5.2.16, §11.1, 11.2.16, Definition 11.2.17): the
  numbers could not be matched in the extraction, as in round 1.
- LM07 (Definition 1.1.2, Chapter 2): cited by locator only.
- 10.1 (iii), that PPR08's identification (ℙ¹, ∞) ≃ T is the zigzag of 4.1: not traced beyond what
  round 1 read.
- The locators of MV99, PPR08, PPR09K, Hoy15, AM11, Rob15, HA, BH21, PW18, SO12, NSO09, Bac17,
  Voe02 and LP09 were verified in round 1 and not opened again; RSO24 was opened only for
  Λ = ℤ[1/c] (line 61); DV25, LS25 and AHI25 were not opened.
- Elaboration of the Lean file: not run here.

## Questions for the author

- 7.2 (ii) cites DI13 Proposition 4.10, which holds for the orientations of DI13 Example 2.12 (ℙ¹
  from the standard cover with coordinate y/x on the first chart, 𝔸² ∖ 0 as a join). 4.1 identifies
  (ℙ¹, ∞) with T through the other chart, so the two differ at most by the inversion of 𝔾_m. Is the
  intended argument that this changes the class by a unit that fixes η? I did not compute it; a
  sentence in 7.2 would settle it.

## Source issues

- **Misprint** in ARO20 at Remark 2.2, p. 4: the source says the very effective cover with index q equals the effective cover f₀ of the connective cover; it should be the very effective cover with index 0; affects nothing.
- **Misprint** in Lev02 at the header of p. 57: the source says the paper is in "Vol. III", pages 1–3; it should be the pages 57–66 that its own running heads show; affects nothing.

Source independence: 12 passages compared with 8 sources (Lev02 §1 and §3, Vis19 Definition 2.1, (EXCI), §2.1 and §7, Vis24 §2 and §3.2, Sch17 §9, DI13 Example 2.12, Fas25 §2, ARO20 §2), none shared beyond formulae and standard names; largest share Lev02, 23 of 186 locators; contents compared with Lev02 (§§1–6): independent (0.1, 0.2, 1.1 and 1.2 meet its §§1, 2, 3 and 5 in the order the needs lines 0.2 → 1.1 → 1.2 force; its §4 and §6 are absent and the other 33 sections have no counterpart there).

Research link: The README's Downstream consumers: Röndigs–Spitzweck–Østvær (2024) use 7.1–7.3 and Layer 12; Vishik (2024) and Du–Vishik (2025) use Layers 0–2, SH(k) and MGL; Fasel (2025) and Lange–Schreieder (2025) use 5.1–5.2. Rests on the README; of these Vis24, Fas25 (§§1–2) and RSO24 (§1) were opened.

## For the human reviewers

- **Licence.** The axiom list of 0.1 keeps the labels (D1), (D2), (A1), (A2), (PB), (EH) and the order of Vis19 Definition 2.1 (p. 5); the longest shared run is about 11 words in (D2). It is the hypothesis list of a standard definition.
- **Licence.** The four construction steps of 1.1 follow the four steps of Lev02 §3 (pp. 59–60) in order, in other words; the longest shared run is 7 words.
- **Not tested.** LM07, the primary source for 0.1 and 1.1, is cited by locator only; Lev02, read in its place, is a survey. CD19's locators could not be matched in its text.
- **Scope.** The only Lean statement is a fact about formal group laws, a short induction from pinned declarations; every motivic headline is declared not statable at the pins (`packages/MotivicHomotopyAndCobordismDictionary/Suggested.lean`, module docstring).
- **Scope.** 3.2 and 4.3 state general-base forms of H•(S) and ℤ × Gr that SchemeKTheoryOperations §6.9 on main builds over a regular base; the README cites §6.9 as the narrower owner.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2a11498581b0b635ac5075c912ea357db62ac772", "job": "RT-MotivicHomotopyAndCobordismDictionary~2a", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
