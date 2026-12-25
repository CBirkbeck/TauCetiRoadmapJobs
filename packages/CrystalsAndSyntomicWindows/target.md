Verdict: design
Name: CrystalsAndSyntomicWindows
Base: none
Owner: none

## Scope

CrystalsAndSyntomicWindows is Part I of a seven-part roadmap. Parts II–VII are the open board
targets TARGET-CrystalsAndSyntomicWindowsPartII to TARGET-CrystalsAndSyntomicWindowsPartVII
(#45402–#45407). Each of them states other mathematics (logarithmic derivatives and the Cartier
sequence; weak universality and the weak logarithm; the crystal; traces on the crystal; Selmer
complexes and windows; deep tails) and cites this part by filed `§N(x)`, so none is merged into it.
The family serves DivisorClassesOnSurfacesOverFiniteFields (DIV, roadmap PR #8015) through
FunctionFieldLeadingTerms and AbelianDualityOnTori (board targets #45408–#45413): the formal library
behind DIV §10.7 (the joints; filed "top §12(a)") proves the step at the characteristic through the
crystal of a universal vector extension, and this part holds the rings and maps that crystal is
built from. As in AbelianDualityAndLifting and DIV-II, the statements are restated in the shape the
formal library OAI26lib gives them, each with a route.

The roadmap owns the four filed sections:

- **Rings of the punctured line (filed §1).** Returning elements and the geometric rings `k`,
  `k[T, T⁻¹]`, `ℓ ⊂ k((T))` with the arithmetic and geometric Frobenius (`k` Mathlib's algebraic
  closure of `𝔽_p`); the dagger ring `GW` of `ℤ[T, T⁻¹]` with its reduction, Frobenius lift `σ`,
  derivation `δ`, `δσ = pσδ`, Laurent coefficients `c_i : GW → ℤ_p` and Teichmüller evaluations
  into `W(R)`; Witt vectors of `k` (the filed §1(f), mostly cited from Tau Ceti, see Suppliers);
  the Lang property and periodic elements; the completed global ring `G_c` (the `p`-adic completion
  of `W[T, T⁻¹]`), the ends `L_f` (the `p`-adic completion of `W((T))`) and the periodic subring
  `L_c`; the order bound for weak completions and supports; windows, their projections and the
  multiplication rule; Frobenius lifts and the two scalar matrices `D`, `E`.
- **Weakly complete test rings (filed §2).** Finite projective algebras, propagation of congruences
  out of a dagger ring, interpolation, testers with their universal property, jets of formally smooth
  algebras, fibrewise injectivity over a Noetherian ring, Taylor coefficients, descent to
  dagger-finite rings, and lifting of points of smooth quasi-projective schemes along a surjection
  with kernel in the radical of `pR`.
- **Homomorphisms of fibres, universal lifts, coordinates and the two maps (filed §3).** Tangent
  maps; Frobenius and Verschiebung on fibres; the universal infinitesimal lifting problem for a
  universal vector extension and its unique solution; lifts of homomorphisms of fibres to universal
  vector extensions; dimensions; tangent bases and coordinates; the map `pc` with its totality, and
  the lift `ṽ` of Verschiebung with `pc ∘ ṽ = 0`.
- **The Artin–Schreier sequence (filed §4, headline)** with its steps: the fibrewise criterion for a
  kernel of a smooth homomorphism, kernel algebras, the box basis of
  `R[x_i]/(x_i^p − Σ_j a_ij x_j)`, primitive elements, independence by descent, the kernel as the
  solution scheme, field fibres, and the assembly.

Boundaries (each imported by name and section, never planned again):

- AbelianDualityAndLifting (ADL, board design #45481): commutative groups over a base and abelian
  schemes (§1), tangent modules (§1(g) with its Addition 8), isogenies and their degrees over a
  field (§3), Frobenius and Verschiebung (§5(a)), the degree class of Verschiebung (§5(c)). The ADL
  triage renumbers filed `§N` as minor id `N` with clause letters kept (`§1(g)` = 1.1(g), `§3` = 2.3,
  `§5(c)` = 3.5(c)); cite whatever its design fixes.
- AbelianDualityAndLiftingPartII (ADL II, #45397): weak completions relative to a subring, weakly
  complete, test and dagger-finite rings with the extension property (§1(a), its Addition 5),
  reductions (§1(b)), homomorphisms over two bases (§1(c)), additive cocycles, vector extensions with
  coordinates and universality (§2(a)–(c)), the lifting of maps from smooth algebras along a
  surjection with kernel in the radical of `pR` (§5(d), second statement, with Addition 6).
- NeronModelsAndHeights (NMH, #45398) §1(a): `𝔽_p[T, T⁻¹]`, `𝔽_p((T))`, coefficientwise maps and the
  end maps `ι_0`, `ι_∞`; its addition (A3) (Lie algebras of smooth groups are locally free and commute
  with base change), used by filed §3(g).
- DivisorClassesOnSurfacesOverFiniteFieldsPartII (DIV-II, PR #8589) §1.1 (filed "§1(a)"): points,
  commutative groups over a field, Lie algebras.
- TransferToTheTorus (TTT, #45400): Jouanolou's device, its Addition (4)(ii) to
  SchemeAndStackFoundations §4.1, used by filed §2(i). TTT itself names this part's §2(i) as a user.
- SchemeAndStackFoundations §2.9 (the vector groups `𝔾_aⁿ`), §0.14 (henselian pairs, Elkik's
  lifting); the quotients `R/pⁿ` and adic completions of Mathlib.
- Not in this part: logarithmic derivatives and the Cartier sequence (Part II §§1(e), 4), weak
  universality (Part III §1), the crystal (Part IV §§2–4).

Comparisons the filing makes stay comparisons and create no supplier edge: AdicSpacesPartIV §F1.5
(weak completions over a complete discrete valuation ring), PadicDifferentialEquationsAndRigidCohomology
§§RD.0.1, RD.0.4, RD.0.5 (the integral Amice ring `O_E` and Frobenius lifts on it: `L_f` is `O_E`
for `K = W(k)[1/p]`, and `σ` is a Frobenius lift in the sense of §RD.0.5 with `q = p`, `σ_K = a_W`),
ReductiveGroupsPartII §RG2.3.7 and ReductiveGroups §7a.2 (Lang's theorem), AbelianSchemesAndArithmeticModuli
§A4.2 (the universal vector extension `E(A)` among extensions with linear kernel maps; filed
§3(e) Comparison), Milne's sequence for height-one groups (Sources). The filed claim that `GW` "is
not an instance of `S†`" is right for §F1.5, which asks for a complete discrete valuation ring, but
Tau Ceti's weak completion has no such hypothesis and is `GW` itself (Suppliers).

Organisation and numbering. The filed order is forced by the dependencies (rings, then group
functors over those rings, then the sequence). Recommended layers: Layer 1 (rings of the punctured
line and weakly complete test rings): 1.1, 1.2; Layer 2 (maps on universal vector extensions): 2.3;
Layer 3 (the Artin–Schreier sequence): 3.4. Filed `§N` becomes the section with minor id `N`, and
clause letters and sub-numerals are kept (`§1(f)(ii)` = 1.1(f)(ii), `§3(h)` = 2.3(h), `§4(a)` =
3.4(a)). Parts II–VII cite filed §§1, 1(a), 1(c), 1(e), 1(f), 1(f)(i), 1(f)(ii), 1(g), 1(h), 1(i),
1(j), 1(k), 1(k)(i)–(iii), 1(l), 2, 2(a), 2(d), 2(h)(i), 2(h)(ii), 2(i), 3(a), 3(b), 3(d)–3(i), 4,
4(a), 4(b), and AbelianDualityOnTori cites §§1(a), 1(b), 1(f)(ii), 3(h), 3(i), 4, so this mapping
must survive the design.

Statuses as filed: T1 (route complete from Mathlib, Tau Ceti, the cited roadmaps and earlier
sections) and T2 (exact statement, the Lean's route outlined). As in ADL and ADL II, T1 routes
prove the statements for the tree's objects and reach the library's own objects only through the
identifications of DIV-II §1.1, which nothing proves; the library works in universe 0, so "proved in
the collection's Lean development" refers to the universe-0 case.

## Final targets

Locators are files and declarations of OAI26lib at commit 25d68c0, folder
lean/OAI/AlgebraicGeometry/FunctionFieldBSD (FF; LS = FF/LaurentSeries, WK = FF/WeakCompletion,
IL = FF/InfinitesimalLifting, CR = FF/CrystallineCohomology), closed terms in
FF/Assembly/BirchSwinnertonDyer.lean (ASM). The filed locators checked at that commit (report) are
exact.

**As filed (the library's shape).**

1. *The Artin–Schreier sequence (3.4, headline; CR/ASSpec.lean, class AS, lines 18–43; instance
   CR/ASProof.lean:133 given the class VerschDegree; closed term Crystal.AS.functionBSD, ASM
   lines 225–228, taking VerschDegree.functionBSD).* For all commutative rings `k` and `R`, every
   abelian scheme `A` over `Spec k` (ADL §1) with a universal vector extension `U` of rank `n`
   (ADL II §2(c): `q : E → A`, `i : Rⁿ → E(s)` onto the kernel of `q`), every prime `p` with `p = 0`
   in `R`, every `s : k → R` and `t = Frob_R ∘ s`: (1) `ṽ : A(t) → E(s)` is injective; (2) the image
   of `ṽ` is the kernel of `pc : E(s) → Rⁿ`; (3) if `R` is a strictly henselian local ring, `pc` is
   onto; (4) if `v ∈ Rⁿ` satisfies `w · φ(v) = 0` for every ring map `φ` from `R` to a local ring `S`
   and every `w ∈ Sⁿ` with `pc(i w) = 0`, then `v = 0`. Given: the degree class of ADL §5(c)
   (`V` along the `m`-th power of absolute Frobenius of a field of characteristic `p` is an isogeny of
   degree `(p^m)^dim B`), whose closed term takes ADL's RigidTheory, the class of the dual (ADL §4)
   and FVAdjunction (ADL §5(b)), and so passes through (R₀) of DIV §10.6 as ADL says.
2. *Rings of the punctured line (1.1; LS/Defs, Basic, GWDefs, GW, Ops, Weak, WDefs, Witt, Lang,
   Periodic, Completion, Local, Bound, Window; CR/Scalar).* The clauses (a)–(l) as filed, in
   particular: (c) `GW` is weakly complete, a test ring and dagger-finite, `p` is regular on it,
   `σ` is a Frobenius lift, `δ` reduces to `T d/dT` and `δσ = pσδ`; (d) `c_i` is the unique additive
   map extending the `i`-th coefficient; (e) the laws of `ev_u : GW → W(R)`; (h), (i) the identities
   of `σ`, `δ_v`, `a`, `φ`, `ι_v` on `G_c`, `L_f`, `L_c`, the Lang property, regularity of `p`, and
   `L_c/pⁿ ↪ W_n((T))`, `G_c/pⁿ ≅ W_n[T, T⁻¹]`; (j) the order bound for every weak completion
   `Weak_S(A)` and every ring map `A → R((T))` with `S` landing in order `≥ 0`, stated for every
   natural number in place of `p`, and the existence of common supports for finite families in
   `GW`; (k)(i)–(iii) `proj_j` is additive, onto and `φ`-equivariant, its kernel is the
   global-plus-tail subgroup, and for `b ∈ GW` with support `c` and `c·n ≤ j` the multiplication
   rule `proj_j(ι_v(b) σ(x_v))_i = Σ_k c_(i−pk)(b) a_W(proj_j(x)_k)` over the window.
3. *Weakly complete test rings (1.2; WK/Interpolation, Tester, JetProjective, Fiberwise, Taylor,
   Descend, LiftPoint).* The clauses (a)–(i) as filed: congruence propagates out of `A†` into any
   weakly complete ring; interpolation over every test ring; testers and the universal property of
   their test rings; jets `A/(ker ε)^m` projective (finite when `A` is of finite type); fibrewise
   injectivity for a linear map of flat modules over a Noetherian ring (T1, route written); Taylor
   coefficients and injectivity under `R ↪ S`; descent (i), (ii); lifting of points of a smooth
   quasi-projective `X` over `Spec k` along `φ : R ↠ S` with `R` weakly complete and `ker φ` in the
   radical of `pR`, with the consequences for abelian schemes and for the total space of a universal
   vector extension.
4. *Maps on universal vector extensions (2.3; WK/Fro, HomTan, HomFrob, HomVersch; IL/UniversalLift,
   MapOver; CR/VerschCart, Here, UVDim, TanI, Coord, TanBasis, TanBasisLift, PC, VectorPC, Vtil).*
   The clauses (a)–(i) as filed, in particular: (d) every universal lifting problem over a universal
   vector extension has exactly one solution, linear along vectors; (e) every homomorphism of fibres
   lifts uniquely to the universal vector extensions, additively and functorially; (h) `pc` is
   additive and natural, `pc(i v) = v^(p) − M v`, and totality; (i) `ṽ` is the unique additive map
   with `ṽ ∘ q = Ṽ(R)`, `q ∘ ṽ = V(R)`, `ṽ(A(Frob)(q x)) = p·x`, `ṽ` natural, `pc ∘ ṽ = 0`.
5. *The steps of the headline (3.4(a)–(h); CR/ExactCriterion, KernelAlgebra, KernelRank, Box,
   Primitive, LinearInd, FullSolution, ASField, ASProof).* In particular (a) the fibrewise criterion
   for smooth commutative groups over a scheme with `dim Lie C + dim Lie A = dim Lie B`; (c) for every
   ring `R`, finite set `I`, integer `p > 1` and `a : I × I → R`, the algebra
   `R[x_i : i ∈ I]/(x_i^p − Σ_j a_ij x_j)` is free with basis the `p^|I|` box monomials and represents
   the solutions of `y_i^p = Σ_j a_ij y_j`; (d) for a commutative algebra `R` over a field `K` of characteristic `p`
   with maps `Δ : R → R ⊗_K R`, `e : R → K` and linearly independent primitive `w_i`, the box monomials
   in the `w_i` are independent, and `K(a) ≅ R` when `dim_K R = p^|I|` and `w_i^p = Σ_j a_ij w_j`; (f) the kernel of a
   homomorphism of fibres of kernel rank `pⁿ` is the solution scheme.

**General forms (final targets beside the filed ones).**

- *G1, the sequence for the tree's universal vector extension, over every base of characteristic
  `p`.* Let `S` be a scheme with `p = 0`, `A → S` an abelian scheme and
  `0 → V(ω_{A^∨}) → E(A) → A → 0` its universal vector extension (AbelianSchemesAndArithmeticModuli
  §A4.2, with its base change, so `E(A)^{(p)} = E(A^{(p)})`). The relative Frobenius
  `F_{E(A)/S}` and the map `E(F_{A/S})` that §A4.2's universal property induces from `F_{A/S}` both
  lie over `F_{A/S}`, so their difference `pc` is a homomorphism `E(A) → V(F_S^* ω_{A^∨})`. The map
  `E(V_{A/S}) : E(A^{(p)}) → E(A)` induced by Verschiebung kills the vector kernel (its kernel map is
  induced by the pullback of invariant differentials along `V^∨ = F_{A^∨/S}`, which is zero), so it
  factors through `ṽ : A^{(p)} → E(A)`. Then `pc` is smooth and surjective and `ṽ` is a closed
  immersion onto its kernel: `0 → A^{(p)} → E(A) → V(F_S^* ω_{A^∨}) → 0` is an exact sequence of
  commutative group schemes over `S`, exact on points over every `S`-scheme at the first two places
  and onto on points over every strictly henselian local `S`-scheme. Filed §4 is the library's
  coordinate form over affine bases for its own universal vector extension. Route: filed §4(a)–(h)
  with §A4.2's functoriality in place of filed §3(e) and ADL §5 for `V`. Nothing in the tree
  identifies the library's universal vector extension with `E(A)` (ADL II §2(c), Comparison), so
  the filed headline does not give G1 and G1 does not give the filed headline. The filed headline
  stays a final target as filed.
- *G2, lifting of points over henselian pairs.* For every henselian pair `(R, I)`, ring map
  `s : k → R` and `X` smooth and quasi-projective over `Spec k`, every point of `X` over the
  composite `k → R → R/I` lifts to a point over `s`. Hence the filed consequences for abelian
  schemes and for universal vector extensions hold along every henselian pair. Route: Jouanolou's
  device (TTT Addition (4)(ii) at SchemeAndStackFoundations §4.1) reduces to a smooth affine
  `k`-scheme, and SchemeAndStackFoundations §0.14 (*henselian_smooth_lifting*) lifts there. Filed
  §2(i) is the case `R` weakly complete with `I` in the radical of `pR`, a henselian pair by ADL II
  §5(d) (Addition 6). It stays a final target as filed.

No other filed statement is a special case. §1 is stated for `k = 𝔽̄_p` because returning and
periodic elements, `ℓ` and `L_c` need every element of `k` to lie in a finite field. The Lang
clauses need `k` perfect and separably closed, that is, algebraically closed.

## Suppliers

Family roadmaps not yet on main; each must precede this part in the merge order:

- AbelianDualityAndLifting (board design #45481): §§1, 1(g) with Addition 8, 3, 5(a), 5(c), and the
  instance arguments (RigidTheory, the class of the dual, FVAdjunction) of the headline's class
  argument.
- AbelianDualityAndLiftingPartII (target #45397, submitted): §1(a) with Addition 5 (weak
  completions, weakly complete, test, dagger-finite rings; the integral clause of Addition 5(a)
  gives filed §2(a) for finite projective algebras and the subring `D` of §2(b)); §1(b); §1(c);
  §2(a)–(c); §5(d) with Addition 6.
- NeronModelsAndHeights (target #45398, claimed): §1(a); addition (A3) of its §1.
- TransferToTheTorus (target #45400, claimed): Addition (4)(ii) in the Needs of its §2, home
  SchemeAndStackFoundations §4.1 (Jouanolou's device). TTT needs DIV, DIV-II, DIV-III, ADL and NMH
  I–II and no part of this family, so the edge makes no cycle.
- DivisorClassesOnSurfacesOverFiniteFieldsPartII (PR #8589, merge order 538): §1.1 (filed "§1(a)").
- DivisorClassesOnSurfacesOverFiniteFields (PR #8015, order 536): §10.6 ((R₀)) and §10.7 (joints),
  prose only, through ADL.

On main:

- SchemeAndStackFoundations §2.9 (`𝔾_a` and vector groups), §0.14 (henselian pairs, Elkik's
  lifting; G2), §4.1 (home of TTT's addition).
- AbelianSchemesAndArithmeticModuli §A4.2 (G1; filed §3(e) Comparison).
- FunctorOfPoints §5.1 (tangent spaces by dual numbers; through ADL Addition 8).
- Comparisons only (no Needs edge): AdicSpacesPartIV §F1.5; PadicDifferentialEquationsAndRigidCohomology
  §§RD.0.1, RD.0.4, RD.0.5; ReductiveGroupsPartII §RG2.3.7; ReductiveGroups §7a.2.

Pinned libraries (each read at the pin). The design must cite these and not plan them again:

- Tau Ceti, weak completions: `TauCeti.Dagger.weakCompletion` over any ring `O` with any parameter
  (no valuation hypothesis). With `O = ℤ`, parameter `p` and `S = ℤ[T, T⁻¹]` it is the ring `GW` of
  filed §1(c) (the Lean's `GW := DaggerRing p (LaurentPolynomial ℤ)`, LS/GWDefs.lean:21). With it
  come `TauCeti.Dagger.weakCompletion.quotientPowEquiv` (`S†/πⁿ ≅ S/πⁿ`, the isomorphism
  `GW_n ≅ (ℤ/pⁿ)[T, T⁻¹]`), `TauCeti.Dagger.weakCompletion.map` (functoriality, which gives `σ`),
  `TauCeti.Dagger.weakCompletion.algHom_ext` (maps into a `π`-adically separated algebra are
  determined on `S`), `TauCeti.Dagger.weakCompletion_eq_top_of_finite`. The extension property into
  arbitrary weakly complete rings is ADL II's Addition 5(a), not Tau Ceti's
  `TauCeti.Dagger.weakCompletion.existsUnique_lift`, which needs a Noetherian unit ball and a weakly
  complete finitely generated target.
- Tau Ceti, Laurent polynomials: `LaurentPolynomial.instIsPrincipalIdealRing` (filed §1(b);
  AbelianDualityOnTori already cites it).
- Tau Ceti and Mathlib, Witt vectors of `k` (filed §1(f)). (i): `WittVector.p_mem_nonZeroDivisors_iff_isReduced`
  and `WittVector.prime_p_iff_isDomain`. (ii): `TauCeti.WittVector.surjective_sum_mul_iterate_frobenius`,
  `WittVector.surjective_frobenius_sub_mul`, and `WittVector.surjective_frobeniusMod_sub_mul` modulo `pⁿ`.
  (iv): `TauCeti.WittVector.padicConstants` with `padicConstants_injective`,
  `frobenius_eq_self_iff` and `range_padicConstants` (fixed elements = `ℤ_p`), and `constantsMod`
  with `constantsMod_injective` and `frobeniusMod_eq_self_iff` (finite level). (v):
  `TauCeti.WittVector.exact_constantsMod_artinSchreierMod` and `artinSchreierMod_surjective`; the
  filed map `x ↦ x − φ_W(x)` is `φ_W ∘ (a_W − 1)`. (vi) and its general form, every unit
  `λ` of `W(k)` is `a_W(x)/x` for a unit `x`: Mathlib `WittVector.frobenius_frobeniusRotation` with
  `WittVector.RecursionBase.solution_ne_zero` (or `TauCeti.WittVector.exists_isUnit_mul_frobeniusTensor_eq`). The
  lifting along `p`-adic completeness in (g): Mathlib `surjective_of_mkQ_comp_surjective`
  (RingTheory/AdicCompletion/Functoriality.lean, the lemma the Lean applies) and
  `TauCeti.WittVector.surjective_of_surjective_constantCoeff_comp`. Mathlib's `WittVector.frobenius`
  is the filed `a_W`, not `φ_W`.
- Tau Ceti, Lang: `TauCeti.GroupScheme.surjective_langMap` and
  `TauCeti.GroupScheme.surjective_qPowerFrobeniusCommGrpHom_comp_sub_id` (a second route to (f)(ii)
  on `W_n`, with the Witt group scheme of Algebra/AlgebraicGroup/WittGroup).
- Tau Ceti, the integral Amice ring `TauCeti.AmiceRing` (comparison for `L_f`).
- Mathlib: `Ideal.mem_iInf_smul_pow_eq_bot_iff` (Krull's intersection theorem in filed §2(g));
  `LaurentPolynomial`, `LaurentSeries`, `AdicCompletion`, `WittVector.teichmuller`,
  `WittVector.frobenius_bijective`, `WittVector.equiv` (`W(𝔽_p) ≅ ℤ_p`), `Algebra.FormallySmooth`.
- Tau Ceti, schemes: `AlgebraicGeometry.isIso_of_etale_of_universallyInjective_of_surjective`
  and `AlgebraicGeometry.isOpenImmersion_iff_etale_and_universallyInjective` (the ingredient of
  filed §4(a)); `AlgebraicGeometry.Scheme.Hom.relativeFrobenius`,
  `AlgebraicGeometry.Scheme.relativeFrobeniusCommGrpHom`; `TauCeti.AlgebraicGeometry.AbelianScheme`;
  `TauCeti.AlphaP.powerBasis` (the one-variable box basis with `a = 0`);
  `TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection`.

Additions. The filing asks no supplier for a new statement of its own: §1 says "no addition", and
the additions §§2–3 use belong to their suppliers (ADL II Additions 5, 6; TTT Addition (4)(ii); ADL
Addition 8; NMH (A3)). The design writes no addition. It cites those by layer and title in Needs
lines until they land.

## Consumers

- CrystalsAndSyntomicWindowsPartII (#45402): §§1(a), 1(c), 1(h), 3(a), 3(b), 3(d)–3(i), 4.
- CrystalsAndSyntomicWindowsPartIII (#45403): §§1, 1(e), 1(f)(i), 2(a), 2(d), 2(h)(i), 2(h)(ii),
  2(i), 3(a), 3(e), 3(f), 3(g), 4.
- CrystalsAndSyntomicWindowsPartIV (#45404): §§1(l), 2(a), 2(i), 3(a), 3(b), 3(d), 3(e), 3(g),
  3(h), 3(i), 4.
- CrystalsAndSyntomicWindowsPartV (#45405): §§1(c), 1(e), 1(f), 3(b), 3(e)–3(i), 4, 4(a), 4(b).
- CrystalsAndSyntomicWindowsPartVI (#45406): §§1, 1(a), 1(c), 1(f), 1(h), 1(i), 1(j), 1(k)(i)–(iii),
  3(h), 3(i), 4.
- CrystalsAndSyntomicWindowsPartVII (#45407): §§1, 1(a), 1(c), 1(f), 1(f)(ii), 1(g), 1(h), 1(j),
  1(l), 3(g), 4.
- AbelianDualityOnTori (#45408): §§1(a), 1(b); AbelianDualityOnToriPartII (#45409): §§1(f)(ii),
  3(h), 3(i), 4 (the Verschiebung step under the Artin–Schreier class).
- FunctionFieldLeadingTerms (#45410): §§1, 1(a); FunctionFieldLeadingTermsPartIII (#45412) and
  FunctionFieldLeadingTermsPartIV (#45413) name this roadmap without a section.

Through these the family reaches DIV §10.7 (prose there). NeronModelsAndHeights §1(a) points to
CrystalsAndSyntomicWindowsPartVII §1(c) as "not used". That is a pointer to a consumer, not an edge.

## Sources

- **OAI26lib** (certified, author page): OpenAI, the formal library of github.com/openai/math,
  folder lean/OAI at commit 25d68c0, Apache-2.0, machine-written and unrefereed, read as text. Cited
  by file and declaration (unbackticked names), as the filed Source lines do. The headline's
  class, instance and closed term were read at that commit, and so were the GW and window
  definitions and the Verschiebung class (report).
- **OAI26TCD** (certified, author page): OpenAI, *The Tate conjecture for divisors in positive
  characteristic*, preprint, December 19, 2026 edition, same repository and commit. Provenance only.
  The filed "manuscript contacts" cite lines of the PDF's text, and the README must cite printed
  pages instead: §1.2 (p. 2, point counts at good reduction), Definition 13.3 (p. 63, the trace),
  §13.2.2 in the proof of Lemma 13.7 (p. 67, Lang's theorem, its reference [45, Theorem 1], for
  coinvariants on the trace and on a connected unipotent group), §13.3.1 (p. 68, `FV = VF = p`).
  The manuscript has no universal vector extension, no weakly complete rings and no Artin–Schreier
  sequence of this kind.
- **MilneADT** (certified, author's posted copy): J. S. Milne, *Arithmetic Duality Theorems*, 2nd
  ed., 2006, III, Theorem 5.1 and Lemma 5.3 (printed p. 267). For a finite flat group scheme `N` of
  height one it gives an exact sequence from the Cartier dual `N^D` through the cotangent vector
  group `ω_N` to its Frobenius twist, the last map being the map from Verschiebung minus relative
  Frobenius. Lemma 5.3 is a criterion by geometric fibres for complexes of flat group schemes of
  finite type over a Noetherian base. This is the nearest text to filed §4, and the vector part of
  filed §4 is the case `N = ker V` (comparison only).
- The suppliers' own sources carry the cited theorems (Monsky–Washnitzer and van der Put for weak
  completions through ADL II and Tau Ceti; Elkik through SchemeAndStackFoundations §0.14; Kedlaya
  for the Amice ring through PadicDifferentialEquationsAndRigidCohomology; Milne's *Algebraic
  Groups* for Lang through ReductiveGroupsPartII). The routes marked T1 are written in the filing.
- Nothing is missing: no `needs-references.toml` entry was needed.

## Risks

- **Suppliers not yet designed.** ADL (design open), ADL II (target submitted), NMH and TTT (targets
  claimed) carry every foundation this part uses (weak completions, universal vector extensions,
  homomorphisms over two bases, Verschiebung and its degree, Jouanolou's device, NMH (A3)). This part
  cannot be packaged before them. Their numbering may move (the ADL triage already proposes
  `§N` → `N` ids). The design must cite each by filed section, re-read each supplier's design when
  it lands, and keep TTT's Addition (4)(ii) as TTT's. If TTT's design drops that addition, the
  statement moves here as an addition to SchemeAndStackFoundations §4.1. It is not written twice.
- **Additions by layer.** At the package stage the section check applies no addition, so Needs lines
  citing ADL II Additions 5, 6, ADL Addition 8, NMH (A3) and TTT Addition (4)(ii) must name the home
  layer and title (for example "SchemeAndStackFoundations Layer 4 (its section on thickenings,
  formally smooth and étale morphisms)") and keep the exact ids in prose.
- **Library coverage of §1(f).** Most of filed §1(f) is already in Tau Ceti and Mathlib (Suppliers).
  The design must cite those declarations and write only what is missing: returning elements (iii),
  and the Lang property along a reduction and coefficientwise in (g). Mind the sign conventions
  (`a_W` is Mathlib's `WittVector.frobenius`; the filed (f)(v) uses `φ_W = a_W⁻¹`).
- **GW.** The design should take `TauCeti.Dagger.weakCompletion (p : ℤ) ℤ[T;T⁻¹]` as the carrier of
  `GW` in `Suggested.lean`. The extension of the derivation `δ` to `GW` and the extension property
  into non-finitely-generated weakly complete targets (`W(R)` in (e)) are not in Tau Ceti. They come
  from ADL II's Addition 5(a) and this part's own route.
- **Identification gap.** The library's universal vector extension (cocycle form, ADL II §2(c)) is
  not identified with ASAM's `E(A)`. The filed headline speaks of the former and G1 of the latter,
  so neither gives the other. The statuses must say that T1 routes reach the library's objects only
  through DIV-II §1.1.
- **Class arguments and universes.** The headline is proved in the collection given VerschDegree,
  whose term takes RigidTheory, the class of the dual and FVAdjunction (ADL), and through them (R₀)
  of DIV §10.6. The README must name the class argument where it states the headline. "Proved in the
  collection's Lean development" refers to universe 0.
- **Acceptance test.** Neither Mathlib nor Tau Ceti has a universal vector extension (in either
  form), a Verschiebung of abelian schemes, or homomorphisms of fibres. `Suggested.lean` must
  state the headline with only simple definitions and no sorry'd data. Options: a vector extension
  with coordinates and its universality as a Prop-valued structure over Tau Ceti carriers
  (`TauCeti.AlgebraicGeometry.AbelianScheme`, `AlgebraicGeometry.Scheme.Hom.relativeFrobenius`), with
  `pc` and `ṽ` given through their characterising properties; or state G1 and the ring-theoretic
  targets of 1.1–1.2 (`GW`, windows and the multiplication rule, the box basis of 3.4(c)) directly.
  The design must choose and say why.
- **Manuscript locators.** The filed contacts cite lines of the PDF's text. A README may not cite
  `line N`, so they must become the printed pages given under Sources.
- **Size.** Four sections with about forty clauses, about half T2 with the Lean's route outlined, and
  routes that are long in §§1(h)–(k), 2(d)–(h) and 4(c)–(f). The size is large, but no foundation
  sits far above the library: the rings, Witt vectors, Lang's theorem and weak completions are in
  Tau Ceti and Mathlib, and every scheme-theoretic input has a home on main or in a family supplier.
