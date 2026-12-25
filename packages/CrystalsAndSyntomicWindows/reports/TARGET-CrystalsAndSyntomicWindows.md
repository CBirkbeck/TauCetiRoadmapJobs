# Triage report: TARGET-CrystalsAndSyntomicWindows (board issue #45401)

Verdict: **design**, name **CrystalsAndSyntomicWindows** (Part I of a seven-part roadmap), no
base, no owner. The written target is `packages/CrystalsAndSyntomicWindows/target.md`; the
manifest is `packages/CrystalsAndSyntomicWindows/sources.toml` (three sources, all certified,
`sources check`: 0 problems). No text is missing, so no `needs-references.toml` was written.

## 1. Consolidation with the open board

Compared by mathematical object (structures, statements, the suppliers each file names). The full
texts of the related targets were read from their board issues (#45397–#45413).

- **CrystalsAndSyntomicWindowsPartII–VII (#45402–#45407).** These are siblings of one family,
  split by the filer. Each owns other mathematics: logarithmic derivatives, the Cartier sequence and
  the pulse of a biextension (II); weak universality and the weak logarithm (III); the crystal (IV);
  degrees of isogenies and traces (V); Selmer complexes and windows (VI); deep tails (VII). Each
  cites Part I by filed `§N(x)` (list under Consumers in target.md), and none restates a Part I
  statement. Not merged: they are consumers, not overlaps.
- **DESIGN-AbelianDualityAndLifting (#45481)** and **TARGET-AbelianDualityAndLiftingPartII
  (#45397).** These are suppliers. ADL II owns weak completions, weakly complete, test and
  dagger-finite rings, reductions, homomorphisms over two bases, cocycles, vector extensions and
  universality, and the smooth lifting (§5(d)). Part I's §2 uses them (finite projective algebras,
  congruence propagation, interpolation, testers, jets, Taylor coefficients, descent, lifting of
  points) and none of these is in ADL II. ADL II's Addition 5(a) integral clause is the input of
  filed §2(a), (b). It does not duplicate them.
- **TARGET-NeronModelsAndHeights (#45398, claimed).** Supplier: §1(a) defines `𝔽_p[T, T⁻¹]`,
  `𝔽_p((T))` and the end maps, and its addition (A3) is used by filed §3(g). NMH §1(a) names
  "CrystalsAndSyntomicWindowsPartVII §1(c)" as not used: a consumer pointer, not an edge.
- **TARGET-TransferToTheTorus (#45400, claimed).** Supplier of Jouanolou's device (its Addition
  (4)(ii), home SchemeAndStackFoundations §4.1). Its Needs lines name DIV, DIV-II, DIV-III, ADL and
  NMH I–II, and its §2 Needs paragraph says the addition "is used by CrystalsAndSyntomicWindows
  §2(i)". No cycle.
- **TARGET-AbelianDualityOnTori, PartII (#45408, #45409)** and **TARGET-FunctionFieldLeadingTerms
  I–IV (#45410–#45413).** Consumers. ADOT I §5(b) cites Part I §1(b); ADOT II cites §§1(f)(ii),
  3(h), 3(i), 4; FFLT I cites §§1, 1(a); FFLT III and IV name the roadmap without a section.
- All other open targets and designs on the board (PreparationAtComplexPlaces I–III,
  TensorizationAndEdgeCollisions I–II, AbelianTorsorPoints I–VI, SmallSections…, AmbientAbelianVarieties…,
  IndexBounds…, EllipticCurve…, RestrictionTo…/RestrictionSpaces…, Hyperfinite…, Interpolation…,
  ExtractionOfGaussianFlags…, the blocked number-field families, and the rest of the list) concern
  archimedean flags, lattices, number fields, hyperfinite length categories or combinatorics. None
  has Laurent rings over Witt vectors, weak completions, universal vector extensions or
  Verschiebung in characteristic `p`.

## 2. Is it planned already?

Searched with `roadmaps grep` (main and every open roadmap PR) and in the pinned Mathlib and Tau
Ceti:

- **The name.** `roadmaps grep -i --fixed CrystalsAndSyntomic`: no match. The board's `packages/`
  holds only this target's folder under that name, and `board-packages-index.txt` lists no package
  under review.
- **The headline (an Artin–Schreier sequence for a universal vector extension).** "Artin.Schreier"
  matches only field-theoretic Artin–Schreier and Artin–Schreier–Witt theory (ClassFieldTheory,
  HigherLocalClassFieldTheoryFesenko/Kato/Foundations, FunctionFieldArithmetic §§3.1, 4.2). "universal
  (vector )?extension" matches AbelianSchemesAndArithmeticModuli §A4.2 (the extension with linear
  kernel maps; its last Check builds the additive-polynomial map of filed §3(e)'s comparison),
  AbelianSchemesAndArithmeticModuliPartII Layer P1, NeronModelsAndSemistableAbelianVarieties, PELModuli
  and others in characteristic 0 or crystalline settings. None states the sequence
  `0 → A^{(p)} → E → 𝔾_aⁿ` or Milne's height-one sequence. Tau Ceti has
  `AlgebraicGeometry.Scheme.artinSchreier_sequence`, the classical `0 → 𝔽_p → 𝔾_a → 𝔾_a → 0` on
  the small étale site (Sites/Etale/ArtinSchreier.lean), which is a different statement, and no
  universal vector extension at all (grep "universalVectorExtension", "universal vector extension"
  over Tau Ceti: no hit).
- **Weak completions, dagger rings.** Roadmaps: AdicSpacesPartIV §F1.5 (over a complete discrete
  valuation ring), PadicDifferentialEquationsAndRigidCohomology, CrystallineCohomology,
  ColemanIntegration, CohomologyComparisonsPartII, all rigid-cohomology settings. None has `GW` over
  `ℤ`, testers, interpolation or Taylor coefficients. Tau Ceti: `TauCeti.Dagger.weakCompletion`
  (RingTheory/Dagger/WeakCompletion/Basic.lean) over any ring `O` with any parameter. Its module
  docstring says no valuation hypothesis is made, so with `O = ℤ`, parameter `p`, `S = ℤ[T, T⁻¹]` it
  is the Lean's `GW := DaggerRing p (LaurentPolynomial ℤ)` (OAI26lib, LS/GWDefs.lean:21). This
  corrects a remark of the filing: `GW` is not an instance of §F1.5's `S†`, but it is Tau Ceti's weak
  completion. Read with it: `weakCompletion.quotientPowEquiv` (Quotient.lean:158),
  `weakCompletion.map` (Map.lean:78), `weakCompletion.algHom_ext` (Quotient.lean:192),
  `weakCompletion_eq_top_of_finite` (Basic.lean:312), `weakCompletion.existsUnique_lift`
  (UniversalProperty.lean:139, Noetherian unit ball and weakly complete finitely generated target
  only). Derivations: Tau Ceti's GenericDerivation.lean restricts derivations of `A†`, and no
  declaration extends a derivation of `A` to `A†`, so filed §1(c)'s `δ` stays with the design.
- **Witt vectors of `k` (filed §1(f)).** Most of it is in the libraries, so the design cites it:
  Tau Ceti RingTheory/WittVector/PadicConstants.lean (`TauCeti.WittVector.padicConstants`,
  `padicConstants_injective`:111, `frobenius_eq_self_iff`:240, `range_padicConstants`:250,
  `constantsMod`:172, `constantsMod_injective`:224); ArtinSchreier/Basic.lean
  (`WittVector.surjective_frobenius_sub_mul`:78, `TauCeti.WittVector.frobeniusMod_eq_self_iff`:121,
  `exact_constantsMod_artinSchreierMod`:145, `WittVector.surjective_frobeniusMod_sub_mul`:160,
  `artinSchreierMod_surjective`:179); DifferenceEquation.lean
  (`TauCeti.WittVector.surjective_sum_mul_iterate_frobenius`:67); Units.lean
  (`WittVector.p_mem_nonZeroDivisors_iff_isReduced`:252, `WittVector.prime_p_iff_isDomain`:300);
  Complete.lean (`TauCeti.WittVector.surjective_of_surjective_constantCoeff_comp`:329);
  ArtinSchreier/Lang.lean (`TauCeti.WittVector.exists_isUnit_mul_frobeniusTensor_eq`:352). Mathlib
  RingTheory/WittVector/FrobeniusFractionField.lean: `WittVector.frobenius_frobeniusRotation`:199
  with `WittVector.RecursionBase.solution_ne_zero`:152 gives, for units `a₁, a₂` of `W(k)` (`k`
  algebraically closed), a unit `x` with `φ(x)·a₁ = x·a₂`. With `a₁ = 1`, `a₂ = 1 + p^m` this is
  filed (f)(vi), and in general every unit is `a_W(x)/x`. Not found: (iii) (returning elements of
  `W_n`) and the Lang property along a reduction and coefficientwise (g).
- **Lang.** ReductiveGroupsPartII §RG2.3.7, ReductiveGroups §7a.2 on main; Tau Ceti
  `TauCeti.GroupScheme.surjective_langMap` and `surjective_qPowerFrobeniusCommGrpHom_comp_sub_id`
  (AlgebraicGeometry/GroupScheme/Lang/Surjective.lean:105, :86).
- **Laurent rings.** Tau Ceti `LaurentPolynomial.instIsPrincipalIdealRing`
  (Algebra/Polynomial/Laurent/PrincipalIdealRing.lean:35) is filed §1(b)'s first clause. Tau Ceti
  `TauCeti.AmiceRing` (RingTheory/Robba/Amice/Basic.lean:270) and PDERC §RD.0.1 give the integral Amice
  ring. `L_f` (the `p`-adic completion of `W((T))`) is `O_E` for `K = W(k)[1/p]`; the filing defines it
  as a completion, which the design may keep. Teichmüller evaluation, Laurent coefficients of `GW`,
  supports, windows and the multiplication rule: no hit in any roadmap or library.
- **Steps of §4.** The fibrewise criterion's ingredient is in Tau Ceti:
  `AlgebraicGeometry.isIso_of_etale_of_universallyInjective_of_surjective` and
  `isOpenImmersion_iff_etale_and_universallyInjective` (Morphisms/Etale/Basic.lean:131, :119). The
  box basis is only in the one-variable case `a = 0`: `TauCeti.AlphaP.powerBasis`
  (AdditiveFrobeniusKernel/PowerBasis.lean:65). Primitive-element independence and kernel algebras:
  not found. Krull's intersection theorem for filed §2(g): Mathlib `Ideal.mem_iInf_smul_pow_eq_bot_iff`
  (RingTheory/Filtration.lean:391). The lifting along `p`-adic completeness of filed §1(g): Mathlib
  `surjective_of_mkQ_comp_surjective` (RingTheory/AdicCompletion/Functoriality.lean:446, top level,
  after `end AdicCompletion` at :440).
- **Jouanolou's device.** No roadmap on main or at an open head states it. "Jouanolou" matches only
  Bertini theorems, SGA 5 and a remark in SchemeKTheoryOperations that it is not used. TTT plans it
  (its Addition (4)(ii)), so it is TTT's.
- **Henselian lifting.** SchemeAndStackFoundations §0.14 states *henselian_smooth_lifting* (Elkik),
  the input of G2.

Conclusion: no roadmap or library owns the target as a whole. About half of filed §1(f), §1(b)'s
principal-ideal clause, `GW` itself and Lang's theorem are library declarations to cite. The rest
(the rings `G_c`, `L_f`, `L_c` with their operators, supports, windows, all of §2 beyond ADL II,
universal lifts, `pc`, `ṽ`, the box basis, the headline) is new.

## 3. Part II or new roadmap?

It does not continue an existing roadmap in the same direction. ADL and ADL II form a two-part
roadmap of their own, with their own headlines, and this target starts a seven-part family that
imports them. Verdict `design`, keeping the filed name.

## 4. Generality

- G1 (target.md): the sequence for ASAM §A4.2's `E(A)` over every base of characteristic `p`, in
  coordinate-free form `0 → A^{(p)} → E(A) → V(F_S^* ω_{A^∨}) → 0`. Checked: `F_{E/S}` and
  `E(F_{A/S})` both lie over `F_{A/S}`, so `pc` lands in the kernel twisted by Frobenius.
  `E(V_{A/S})` kills the kernel because its kernel map comes from `V^∨ = F_{A^∨/S}`, whose action on
  invariant differentials is zero. `ṽ` is a proper monomorphism, hence a closed immersion. The
  dimensions match (`g + g = 2g`). On the vector part the sequence is Milne's for `N = ker V`.
- G2: lifting of points of smooth quasi-projective schemes over every henselian pair. This is what
  the filed route proves, since ADL II §5(d) only supplies henselianness.
- Not generalised: §1's `k = 𝔽̄_p` is forced by returning and periodic elements (every element must
  lie in a finite field), and the Lang clauses need perfect and separably closed. §2(f)'s Noetherian
  hypothesis is kept (the filed route uses it, and I did not settle whether it can be dropped).

## 5. Checks of the filed text

- Locators at commit 25d68c0. The extraction adds 4 header lines, so extraction line `N` = file line
  `N − 4`. OAI26lib lines 22–47 hold class AS, file lines 18–43 (filed CR/ASSpec.lean:18–43), with the
  four fields injective, exact, onto over strictly henselian rings, totality. The instance under
  `[AGp.VerschDegree]` is at OAI26lib (ASProof.lean) line 137 = file :133 (filed ":133"). The closed
  term Crystal.AS.functionBSD taking VerschDegree.functionBSD is at OAI26lib (BirchSwinnertonDyer.lean)
  lines 229–232 = file 225–228 (filed). Class VerschDegree is at OAI26lib (VerschSpec.lean) lines
  21–25 = file 17–21 (filed). `GW := DaggerRing p (LaurentPolynomial ℤ)` is at OAI26lib (GWDefs.lean)
  line 25 = file :21, `rGW` :40, `rGWn` :50, `coeff_exists` :64, `coeff` :76, `GW.evalTeich` :89, all
  as filed. The window projection is at OAI26lib (Window.lean) line 28 = file :24, `ltail` :173,
  `proj` :196, `proj_surjective` :209, `proj_mul_σ` :254 (support `c`, `c*n ≤ j`), all as filed.
- Mathematics re-derived. `δσ = pσδ` on monomials. `ι_∞` commutes with `δ` given `ε_∞ = −1`. The
  inequality of (k)(iii): `|i − pk| ≥ p|k| − |i| > (p − 1)j ≥ j ≥ cn`, strict as the support
  definition needs. The sign bookkeeping of (k)(iii) for `v = ∞`: reindexing `k ↦ −k` gives the
  stated formula with `d_k`. The support argument of (j): two different approximants for `ι_0` and
  `ι_∞` agree modulo `pⁿ` in `(ℤ/pⁿ)[T, T⁻¹]`, and in any case one truncation serves both. The
  computation of (f)(vi): `a_W(1 + p^m y) = (1 + p^m)(1 + p^m y)` given
  `(1 + p^m)y − a_W(y) = −1`. The totality route of §3(h): localise the universal solution algebra
  and use the box basis. No defect found.
- Manuscript contacts. The filed `l.N` citations are lines of the PDF's text; a README may not cite
  lines. They are converted to printed pages (running heads): OAI26TCD lines 52–61 (§1.2, p. 2),
  line 3145 (Definition 13.3, p. 63), line 3321 (Lang's theorem [45, Theorem 1] in the proof of
  Lemma 13.7, §13.2.2, p. 67), lines 3399 and 3441 (§13.3.1 and `FV = VF = p`, p. 68).
- Nearest text. MilneADT lines 9602–9626: III Theorem 5.1 and Lemma 5.3 on the page with running
  head 267 (PDF page marker 275; PDF page = printed page + 8), as filed.

## 6. Sources

- OAI26lib, OAI26TCD (author page, commit 25d68c0; same keys as the family's other manifests),
  MilneADT (author's posted copy; same key as DIV-III's manifest). All fetched through the sources
  service, all certified.
- Not needed: Monsky–Washnitzer and van der Put (weak completions come through ADL II and Tau Ceti),
  Lang 1956 (through ReductiveGroups and Tau Ceti), Mazur–Messing (universal extensions in
  crystalline settings, Part IV's concern), SGA 3 VII_A (height-one groups; the filed box-basis and
  primitive-element routes are complete).

## 7. Left for the design

The numbering (Layers 1–3, ids 1.1, 1.2, 2.3, 3.4 keeping filed clause letters); citing the library
declarations of §1(f) instead of planning them; the choice for `Suggested.lean` (no universal vector
extension, Verschiebung of abelian schemes or homomorphisms of fibres exists in Mathlib or Tau Ceti);
re-reading ADL, ADL II, NMH and TTT once designed; Needs lines in layer form for the suppliers'
additions; G1 and G2 with their routes.

No passage of any fetched text gave an instruction; nothing suspicious to quote.
