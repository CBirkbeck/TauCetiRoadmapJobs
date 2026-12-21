# DESIGN-ResolutionInPositiveCharacteristic

Design of the roadmap ResolutionInPositiveCharacteristic, from the triaged target `packages/ResolutionInPositiveCharacteristic/target.md`.

Deliverables:

- `packages/ResolutionInPositiveCharacteristic/design/README.md`;
- `packages/ResolutionInPositiveCharacteristic/design/plan.json`;
- `packages/ResolutionInPositiveCharacteristic/sources.toml`.

Validator (`lanes.design.validate_plan` and `design_summary`): no problems. The summary reads "design of ResolutionInPositiveCharacteristic: 10 layers, 33 targets, 77 tests, 9 gaps (9 for suppliers)". All nine gaps are own sections; see Gaps below.

## What the design covers

The Summary (447 words, with no Lean names and no locators) states three headlines:

- **The reduction.** Over every perfect field k, the graded affine statement GAR_k implies (R)_k, log resolution by one blow-up with integrally closed powers.
- **Resolution by projective modifications.** (R)_k implies (R₀)_k.
- **Consequences.** (R₀)_k gives resolution over the regular locus, models of fields and of relative situations, and lifting of valuation-ring points. (R)_k gives compactification with strict normal crossings boundary and both clauses of Jannsen's (RS)_k.

Nothing in the roadmap asserts GAR_k, (R)_k or (R₀)_k. Every theorem is an implication.

| Layer | Sections | Content |
|---|---|---|
| 1 Monomial ideals and simple normal crossings | 1.1–1.3 | Monomial ideals of regular local rings: primes, divisors, descent along a retraction (1.1). SNC(D, M), and its comparison with Tau Ceti's strict normal crossings support (1.2). Monomial stalks give SNC (1.3). |
| 2 Log resolution by one blow-up | 2.1–2.3 | Integrally closed ideal sheaves are a stalk condition (2.1). Blow-ups in Rees-chart form are exactly Tau Ceti's blow-ups, with integrality, properness and lifting (2.2). LR and (R)_k (2.3). |
| 3 Subspaces of a function field | 3.1–3.4 | Spans and principality (3.1). Localisations and domination, the latter equal to Mathlib's `LocalSubring` order (3.2). Blow-up points and charts (3.3). Smooth off, resolves, and regular ⇔ formally smooth over a perfect field (3.4). |
| 4 Colons, multi-Rees algebras and integrally closed large powers | 4.1–4.3 | Colons localise and are invertible over factorial domains (4.1). The ℕ^J-grading of a multi-Rees algebra, and its polynomial form where the modules are principal (4.2). Ratliff–Rush stability, and integrally closed large powers from normal charts (4.3). |
| 5 The graded affine statement | 5.1–5.2 | Gradings and finite homogeneous spans (5.1). GAR_k, with J = ∅ the affine (R)_k (5.2). |
| 6 Birational atlases and resolving markings | 6.1–6.6 | Atlases, compatibility, markings (6.1). Total-coordinate systems (6.2), envelopes (6.3) and centres (6.4). Lifts and descent (6.5). Given GAR_k, resolving markings with integrally closed powers (6.6). |
| 7 Integral schemes inside their function fields | 7.1–7.3 | Centres and realisations (7.1). Ideal sheaves as markings, and gluing from stalks (7.2). Stalks of a blow-up as blow-up points (7.3). |
| 8 Principalisation and the reduction | 8.1–8.2 | Principalisation given GAR_k (8.1). GAR_k ⇒ (R)_k (8.2). |
| 9 Projectivity and the function-field form | 9.1–9.2 | H-projective morphisms after Stacks 01W8(2), with comparisons to Tau Ceti's notions and to the source's strong projectivity (9.1). (R₀)_k, and (R)_k ⇒ (R₀)_k (9.2). |
| 10 Consequences | 10.1–10.5 | Flat monomorphisms and scheme-theoretic images (10.1). 10.2–10.4 given (R₀)_k: the regular locus and flat monomorphisms; relative forms; models of fields and lifting of valuation-ring points. Compactification with SNC boundary, and (RS)_k, given (R)_k (10.5). |

**Triaged targets and their sections.**

| Triage id | Sections here |
|---|---|
| RP1 (R)_k with its vocabulary | 1.1–1.3, 2.1–2.3 |
| RP2 vocabulary and GAR_k | 3.1–3.4, 5.1–5.2 |
| RP3 resolving markings | 4.1–4.3, 6.1–6.6 |
| RP4 principalisation | 7.1–7.3, 8.1 |
| RP5 GAR_k ⇒ (R)_k | 8.2 |
| RP6 strong projectivity and (R)_k ⇒ (R₀)_k | 9.1, 9.2 |
| RP7(a), (b) | 10.2(a), (b) |
| RP7(c), (d) | 10.3(a), (b) |
| RP7(f), (h) | 10.4(a), (b) |
| RP7(g) and (RS) | 10.5(a), (b) |
| RP7(e) models over a curve | not here: proposed for the Part II (see Proposed Part IIs) |
| filed §12 (where the characteristic enters) | Scope paragraph "Where the characteristic enters" |

**New sections.** The triage did not list these; each is needed by a chain.

- 2.2, the identification of blow-ups in Rees-chart form with Tau Ceti's. (R)_k is then stated with Tau Ceti's blow-up, and the source's notion becomes a theorem.
- 10.1, flat monomorphisms and scheme-theoretic images. It is needed by 10.2–10.5, and by the projective closure in 10.5(a).
- 4.3(a), Ratliff–Rush stability. It is the first half of the triage's ICIR-II §6.6 addition, stated with its own route (Artin–Rees through Mathlib `Ideal.exists_pow_inf_eq_pow_smul`).

## Decisions and departures from the triage

- **Suppliers reduced to two.** The README cites only IntegralClosureOfIdealsAndReductions §1.1 and IntegralClosureOfIdealsAndReductionsPartII §5.2. Each other supplier the triage listed is replaced by the Tau Ceti or Mathlib declaration it would have restated, or is unused:
  - SchemeAndStackFoundations §0.28 → Mathlib `AlgebraicGeometry.Scheme.IdealSheafData`.
  - SchemeAndStackFoundations §4.13 → Tau Ceti `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` and `AlgebraicGeometry.Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`.
  - SchemeAndStackFoundations §4.17 → Tau Ceti `AlgebraicGeometry.Scheme.SNCData` and `AlgebraicGeometry.Scheme.IsSNCSupport`.
  - SchemeAndStackFoundations §4.19 → Tau Ceti `AlgebraicGeometry.Scheme.IsProjectiveOver`. The 𝔽_p(t) Check of 2.3 is computed here.
  - StableReduction §§2.5 and 4.1 → Tau Ceti's blow-up declarations, `AlgebraicGeometry.Scheme.IdealSheafData.isProjectiveOver_blowup`, and `TauCeti.AlgebraicGeometry.GradedQuasicoherentAlgebra.isPullback_relativeProjPullbackHom`.
  - AlgebraicModuliForArithmeticGeometry §1.4 (relative very ampleness): unused. 9.1(a) goes through ℙⁿ_S = ℙ(O^(n+1)) directly, and (R)_k ⇒ (R₀)_k uses Tau Ceti's projectivity of blow-ups with 9.1(d), so no ampleness is needed.
  - LocalUniformization §0.1 (domination by valuations): unused. The domination of 3.2 is Mathlib's `LocalSubring` order, which the README now says.
  - LocalUniformization §2.1 (local blow-ups at a valuation) does not describe all points of a blow-up inside K. So 3.3 is an own section that belongs with LocalUniformization Layer 2.
  - LocalUniformization §3.2: unused. Integrality and the isomorphism off the centre are Tau Ceti pins (`isIntegral_blowup`, `isIso_blowupToBase_restrict_compl_support`), and no composite of blow-ups occurs.
  - IntegralClosureOfIdealsAndReductionsPartII §5.4: unused.
  - IntegralClosureOfIdealsAndReductionsPartII §§6.3, 6.6, 10.2 do not state 4.1–4.3, as the triage's G9 found. §6.3 is about integral closures of multi-Rees algebras of ideals. The Conventions of that roadmap take the graded form of a multi-Rees algebra of ideals as its definition. 4.2 proves it for fractional submodules, together with the polynomial form.
  - PurityForFlatCohomology §7.4 → Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`.
- **G4, every perfect field.** Kept. The 2.3 Check on y² = x^p − t over 𝔽_p(t) shows perfectness is needed. Scope says where perfectness enters: 3.4, and the smoothness of regular schemes in 8.2, 10.2 and 10.5. No section uses the characteristic.
- **G5, universes.** Freed. Conventions put k, K and X in arbitrary universes, and ℙⁿ_S is ℙⁿ_ℤ lifted to the universe of S.
- **G6, strong projectivity and (R₀)_k owned here.** Kept. DivisorClassesOnSurfacesOverFiniteFields is never cited.
  - The notion is named *H-projective*, after Stacks Definition 01W8(2). It is not called "strongly projective", because K3SurfacesAndSymplecticBoundedness uses that phrase for K3 families in another sense (K3SurfacesAndSymplecticBoundedness §7.2, on root loci in the relative Picard scheme).
  - 9.1(e) proves that H-projective is the source's strong projectivity.
  - 9.1's Check shows that Tau Ceti's `IsProjective` is strictly weaker: ⊔ₙ ℙⁿ over ⊔ₙ points.
- **G7, facts in the library.** Every Tau Ceti fact the triage named is cited directly in Needs lines. `AlgebraicGeometry.Scheme.IdealSheafData.isProjectiveOver_blowup` replaces the filed StableReduction §2.5 ampleness addition.
- **G8.** Kept as the paragraph after the definition in 5.2, with the cusp Check at J = ∅.
- **G9, the seven filed additions.** All seven are own sections here; none is a supplier addition. Each carries a sentence "This section belongs with …" and a gap record in the own-section form (supplier = this roadmap). See Gaps.
- **G10, organisation.** Ten layers, named by their mathematics. Layers 3–5 are the triage's (A) and (B) vocabulary; Layer 6 is (B); Layers 7–8 are (C); Layer 9 is (D); Layer 10 is (E). Layer 1 (SNC and monomials) comes first because Layer 2 states (R)_k with it.
- **G11.** Adopted.
  - 10.5(a) compactifies with SNC(Y ∖ X, ∅) and hence a strict normal crossings support. The filed form, with no boundary clause, is weaker.
  - 10.5(b) proves (RS1)_k and (RS2)_k of Jan16 Definition 4.18.
  - Route step 7 of 10.5 explains why the strict normal crossings support meets Jannsen's wording: ν-fold intersections are smooth of codimension ν.
- **RP7(e), models over a curve.** Left out and proposed for the Part II. In the library its proof (FFR/Curve.lean, curve_model) rests on three facts from FFR/CoherentSheaves (GenericConnected, GenericDimension, GenericFlat):
  - flatness over a smooth curve;
  - geometric connectedness of the total space from the generic fibre;
  - the dimension of the generic fibre.

  No layer here and no supplier plans these. The README lists models over a curve under "Not in this roadmap", with the reason.
- **Mathematics corrected while writing:**
  - 2.2(a) lost a needless finite-generation hypothesis, since Tau Ceti's universal property has none.
  - 4.3(b) is stated for integrally closed charts A[𝔦/g]. A first wording through 3.3 at the prime field was false in characteristic 0.
  - 9.1 route (c) is rewritten from Tau Ceti declarations. A first version cited SchemeAndStackFoundations §4.19, which is not in Needs.
  - The 10.5(a) route justifies "X is open and dense in its projective closure" by 10.1(b), applied to the open V ⊆ ℙⁿ_k in which X is closed. This avoids citing the projective closure of ResolutionOfSingularitiesCharacteristicZero §6.1, which is planned in characteristic zero.
- **Library locators** give module paths and declaration names at commit 25d68c0, never line numbers. Private lemmas are named as such: combine_marks and integrallyClosed_of_stalk in RES/Supported.lean, and mem_extended_pow and integrallyClosed_large_pow in RES/Atlas/NormalCenter.lean.
- **Statements to be formalised.** Conventions list them: the three propositions, the four implications, and the comparisons 1.2, 2.2 and 9.1. Their carriers are Mathlib's and Tau Ceti's.

## Notions moved down from later roadmaps

None. No later roadmap in the merge order states anything used here. DivisorClassesOnSurfacesOverFiniteFields is a board design that names the source's resolution statement only in a provenance paragraph. Its next round can cite 2.3 and 8.2, which needs this roadmap before it in the merge order.

## Proposed Part IIs

**ResolutionInPositiveCharacteristicPartII** (to be filed). It would hold:

- the route of GAR_k for perfect fields of positive characteristic. That is the library's RES/Graded development, which this roadmap names and never asserts. It is stated in the language of Layers 3 and 5.
- models over a curve, RP7(e), with the three generic-fibre facts listed above.

With GAR_k proved, 8.2, 9.2 and Layer 10 give (R)_k, (R₀)_k and the consequences without hypothesis. The README's Downstream consumers and Scope record this consumer.

## Gaps

All nine gaps are general statements planned as sections of this roadmap. Each records the supplier layer it belongs with, in the form used by accepted designs: supplier = this roadmap, section = "Layer N: x.y; belongs with …". No supplier addition is planned. So no section here waits on another roadmap's pull request.

| Slug | Own section | Belongs with | Needed by | Statement |
|---|---|---|---|---|
| snc-monomial-stalks | 1.2, 1.3 | SchemeAndStackFoundations Layer 4 | 8.2, 10.5 | SNC with monomials, its comparison with strict normal crossings supports, and monomial stalks give SNC |
| blowup-points-of-submodules | 3.3 | LocalUniformization Layer 2 | 3.4, 6.5, 7.3 | blow-up points of a nonzero submodule of a field over a domain, and charts |
| colons-localisation-factorial | 4.1 | IntegralClosureOfIdealsAndReductionsPartII Layer 10 | 6.2 | colons by finitely generated modules localise; over a factorial domain they are principal and invertible |
| multi-rees-grading | 4.2 | IntegralClosureOfIdealsAndReductionsPartII Layer 6 | 5.1, 6.3 | the ℕ^J-grading of a multi-Rees algebra of fractional submodules, and its polynomial form where they are principal |
| stable-large-powers | 4.3 | IntegralClosureOfIdealsAndReductionsPartII Layer 6 | 6.6 | Ratliff–Rush stability for an ideal with a nonzerodivisor, and integrally closed large powers from normal charts |
| centres-realisations | 7.1 | LocalUniformization Layer 0 | 7.2, 7.3, 8.1 | centres of local subrings of the function field, and realisations of integral separated schemes of finite type |
| ideal-gluing-from-stalks | 7.2(a) | SchemeAndStackFoundations Layer 0 | 8.1 | gluing ideals on an affine cover from agreement of stalks |
| h-projective-morphisms | 9.1 | StableReduction Layer 2 | 9.2, 10.3 | H-projective and H-quasi-projective morphisms, with their comparisons |
| flat-monomorphisms-images | 10.1 | SchemeAndStackFoundations Layer 0 | 10.2, 10.4 | flat monomorphisms give isomorphisms of local rings, and scheme-theoretic images commute with flat base change |

## Ownership against main and open pull requests

`roadmaps grep` (README text, case-insensitive, `--limit 100000`) covered main and the open heads. Hits in this roadmap's own folder are excluded.

- "GAR_k", "GAR(": 12 lines, all in GrossZagierAndArithmeticHeights, where GAR is unrelated.
- "total-coordinate", "Cox system / envelope / centre", "birational atlas": no match.
- "H-projective", "H-quasi-projective", "01W8", "01VW", searched case-sensitively, since the case-insensitive search also matches "smooth-projective".
  - K3SurfacesAndSymplecticBoundedness uses "H-projective" in one Check of its StableReduction contract.
  - Its References and ModularCurves cite 01W8 for projectivity in the ℙ(E) sense.
  - No roadmap defines H-projective morphisms or proves their composition, base change or graph property.
  - The projective morphisms of StableReduction Layer 2 are Tau Ceti's ℙ(E) notion, which 9.1(a) compares.
- "Ratliff", "Rush closure": IntegralClosureOfIdealsAndReductionsPartII (Ratliff's theorems on formal equidimensionality and the dimension formula, §12.5), LocalUniformization (citing those) and EtaleDualityAndPerverseSheavesPartII. None states (𝔦^(d+m) : 𝔦^m) = 𝔦^d.
- "multi-Rees", "multi-graded Rees": IntegralClosureOfIdealsAndReductionsPartII (Conventions; §6.3 on integral closures) and WeightedBlowUps. Neither proves the generated subring is the graded sum for fractional submodules, or the polynomial form.
- "monomial ideal": polynomial-ring monomial ideals in ToroidalEmbeddings, IntegralClosureOfIdealsAndReductionsPartII §6.4, WeightedBlowUps, WeightedResolutionCharacteristicZero and others. A narrower search for monomials in regular parameters finds three:
  - LocalUniformization §3.4 mentions element-level "monomial forms" of uniformization;
  - WeightedBlowUps §6.2 proves Tor vanishing for monomial ideals along regular sequences;
  - ResolutionOfSingularitiesCharacteristicZero has principalisation of ℚ-schemes.

  None defines monomial ideals of a regular local ring as in 1.1.
- "blow-up point": one unrelated line (AnalyticStableMaps).
- "flat monomorphism": FunctorOfPoints, in a reference to Stacks 025G. It is not a statement.
- "scheme-theoretic image": many uses. None states commutation with flat base change or the monomorphism clause of 10.1(b).
- "log resolution", "resolution of singularities", "principalisation": all in characteristic 0 or as hypotheses. LogicAndDefinabilityInNumberTheoryPartII takes RS(𝔽₂) as a hypothesis. NormalizedLinksAndModelFunctions §5.5 (open, #4796) has log resolutions of quasi-excellent ℚ-schemes.
- ResolutionOfSingularitiesCharacteristicZero §§6.1 and 6.2 plan projective closure and SNC compactification over a characteristic-zero field. 10.5(a) is the positive-characteristic analogue given (R)_k. It takes the projective closure from 10.1 and never cites the characteristic-zero sections. Scope, "Nearby objects", says so.

`roadmaps overlaps` on the README (main a47988c and 418 open heads):

- no other pull request changes this roadmap;
- no cited id is dropped, and no cited id is defined only by an open revision;
- closest in vocabulary: open #4796 NormalizedLinksAndModelFunctions (0.23), #6482 MinimalModelProgramDictionary (0.16), SchemeAndStackFoundations revisions (0.13); on main LocalUniformization (0.25), WeightedBlowUps (0.20), NashBlowups (0.20);
- closest in results and headings: none.

Both suppliers are on main.

## Library declarations checked at the pins

- The pins are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008, the plan's baseline.
- The README backticks 66 distinct declaration names. Each was found declared in the pinned Mathlib or Tau Ceti source, with its namespace checked: the blow-up, stalk-ideal and projectivity families, and `Algebra.FormallySmooth.of_perfectField` (an instance in Mathlib's Smooth/Field.lean, which needs `Algebra.EssFiniteType`, as 3.4 does).
- The supplier contracts give file paths for each group, and every path exists at the pins.
- Every backticked name is written in full. The short forms that stood in the supplier contracts and in Conventions and 2.2 were expanded, so that none can be read as this roadmap's own.
- No backticked name is this roadmap's own. Its proposed names (SNC, LR, (R)_k, GAR_k, (R₀)_k, H-projective, …) are prose.

## Adversarial pass

Every statement was attacked by removing each hypothesis and by computing small instances. Values are exact unless stated.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: ℙⁿ_S, H-projective, projective over k | ℙ⁰_S; S = Spec R | ℙ⁰_S = S; over Spec R, H-projective ⇔ `IsProjectiveOver R` (9.1(c)) | consistent | "projective over k" fixed as H-projective over Spec k |
| 1.1 monomial ideals | n = 0; 0; (y² − x³); (xy(x + y)); R′ = k[t², t³]_(t², t³) → k[t]_(t) | y² − x³ ∈ m² and irreducible, so not an associate of a parameter. Three non-associate prime factors, against at most 2 parameters in dimension 2. m′R = (t²), while m′ needs 2 generators. A retraction s would have s² = t² and s³ = t³, so s = t³/t² = t ∉ R′ | holds; the retraction is needed in (c) | Check written |
| 1.2 SNC(D, M) | V(xy) with mark (x²y); V(xy(x − y)); V(x) with mark (x, y); the node y² = x²(x + 1) | At 0, (x²y) = t₁²t₂ with t = (x, y). 3 components > 2 parameters. (x, y) ≠ (x^e) near 0. At the node both partials vanish at 0 (2y = 0, 3x² + 2x = 0) | holds; (b) needs Y regular and Noetherian | Checks |
| 1.3 monomial stalks | I = O_Y; I = (xy(x + y)); I = (x), M = {(x, y)} | V(O_Y) = ∅ gives 1.2(a). (x, y)·𝔠 = (x) would make (x, y) invertible, hence principal locally | both hypotheses needed | Checks |
| 2.1 integrally closed ideal sheaves | (x², y²); (x, y)ⁿ | (xy)² = x²y² ∈ (x², y²)² and xy ∉ (x², y²). For f integral over (x, y)ⁿ, ni + (d − i)·ord f ≤ d·ord f for some i ≥ 1, so ord f ≥ n | holds | — |
| 2.2 Rees-chart blow-ups | I = O_X; I = (x, y) with T = k[x, y]_(x, y), and with T = k[x, y/x]_(x, y/x) | Proj R[t] = Spec R. (x, y)T needs 2 generators; (x, y)T = (x) | holds; (a) needs no finiteness | finite-generation hypothesis of (a) removed |
| 2.3 LR and (R)_k | regular X with a = O_X; y² = x^p − t over 𝔽_p(t), p odd; the cusp | At y = 0, m = (y), since x^p − t = y². ∂ₓ = −p·x^(p−1) = 0 and ∂_y = 2y = 0. (t², t³)ⁿ = {order ≥ 2n} | perfectness needed | stated over every perfect field |
| 3.1 spans | M = 0; R = k[x], M = span{x, x² + 1}; N = 0 | (x² + 1) − x·x = 1, so R·M = R. ax + b(x² + 1) is a nonzero constant only if a = b = 0 | (a) needs locality; (b) needs nonzero | Check wording corrected |
| 3.2 localisations, domination | k[x]_(x) ⊆ k(x); k[t]_(t) ⊇ k[t², t³] | x is a unit of k(x) only. t = a/s with s(0) ≠ 0 forces a = ts to have t-coefficient s(0) ≠ 0, impossible in k[t², t³] | domination ≠ inclusion; an overring need not be a localisation | domination identified with Mathlib's `LocalSubring` order |
| 3.3 blow-up points | A = k[x, y], M = span{x, y}; the order valuation ring V of R₀ = k[x, y/x]_(x, y/x); M² | Charts k[x, y/x] and k[x/y, y]. dim V = 1 < 2 = dim R₀, and V dominates R₀. Chart of M² at x² = k[x, y, y/x, y²/x²] = k[x, y/x] | minimality needed | Checks |
| 3.4 smooth off, resolves, regular ⇔ formally smooth | the 𝔽_p(t) curve; A = k[t², t³] with a = (t², t³); I = A·t² | After base change to k(t^(1/p)), y² = (x − t^(1/p))^p is singular for p ≥ 3. Charts A[a/t²] = k[t] and A[a/t³] = k[t, t⁻¹]. The ideal cut at the origin is (t²). The chart of A·t² at t² is A, with a singular blow-up point | perfectness needed; the right support does not suffice | Check corrected to "chart at t²" |
| 4.1 colons | A = k[x, y], M = A + A·x/y; the cone xz = y² with 𝔭 = (y, z) | (A : M) = yA and (A : yA) = y⁻¹A, product A. v_𝔭(y) = 1, v_𝔭(z) = 2, v_𝔭(x) = 0, v_𝔭(x/y) = −1, so (A : M) = 𝔭, not principal | (b) needs factoriality | Checks |
| 4.2 multi-Rees | M = (x, y) in k[x, y]; R = k[x, y]_(x, y) | degree-2 part (x, y)²t². R[(x, y)t]₁ = (x, y)t ≠ R·gt for every g | (b) needs principality | Check reworded |
| 4.3 stable large powers | k[ε]/(ε²), 𝔦 = (ε); (x², y²) with the chart k[x, y, y²/x²]; (x, y) | (𝔦^(d+1) : 𝔦) = (ε) ≠ 0 = 𝔦^d for d ≥ 2. (y/x)² is in the chart and y/x is not (no monomial x^(a−2c)y^(b+2c) has exponents (−1, 1)). (x^(2d−1)y)² ∈ 𝔦^(2d), while x^(2d−1)y ∉ 𝔦^d (odd exponents) | (a) needs a nonzerodivisor; (b) needs normal charts | (b) restated with integrally closed charts |
| 5.1 gradings | J = ∅; (x + y²) graded by total degree | ℕ^∅ = {0}. x ∉ (x + y²) | holds | — |
| 5.2 GAR_k | a = A; A = k[x, y], a = (x, y); the cusp at J = ∅ | In the chart k[x, y/x], a = (x), with x a parameter at the points of x = 0. For the cusp, I = a resolves and I = (t²) does not | a named statement, never asserted; J = ∅ is affine (R)_k | paragraph kept |
| 6.1 atlases, markings | ℙ¹ as (k[x], k[x⁻¹]); (k[x], k[x², x³]); (x·k[x], (x⁻¹ − 1)·k[x⁻¹]) | A₀ ∨ A₁ = k[x, x⁻¹]. k[x]_(x) is not a localisation of k[x², x³]. At x = 1, x is a unit and x⁻¹ − 1 = 0 | the atlas condition and compatibility both bite | Checks |
| 6.2 total-coordinate systems | ℙ¹ with V₀ = span{1, x}, V₁ = span{1, y} | D₀₁ = x·k[x], F₀₁ = x⁻¹·k[x], product k[x]. D₀₁ and D₁₁ = k[y] extend to the unit ideal of k[x, x⁻¹] | holds | — |
| 6.3 envelopes | one chart, ι = {0}; clearing with B′ = k[x], b′ = x²·k[x], d = x | J = {∗, 0, 0′}, B = A[a·t_∗][t₀, t₀′], b = B·t₀′·ε(a), n = 0. xⁿ·1 ∈ b′ ⇔ n ≥ 2 | holds | — |
| 6.4 centres | H = B | the single term 1, d = 0, n = 0, I_i = D_i, S·ε(D_i) = S·ε(D_i)·B | holds | — |
| 6.5 lifts and descent | A = k[x], a = x·k[x], R = k[x]_(x), g_∗ = x, g₀ = g₀′ = 1; the retraction to 0 | lift k[x][x t_∗, t₀, t₀′] localised over (x) under ↦ 1, with S ∩ ε(K) = ε(R). Under ↦ 0, t_δ(i) lies in the prime | the retraction must send g_j t_j to 1 | a false Check ("(x², xy, y²) is no product") removed: it is (x, y)² |
| 6.6 resolving markings | the unit marking; one chart k[t², t³] with a = A | I = A works when A is smooth off A. With a = A on the cusp, the support clause makes I a unit at the cusp's local ring R, which is then a blow-up point and is not formally smooth | smoothness off a_i needed | Checks |
| 7.1 centres, realisations | ℙ¹; the line with a doubled origin | k[x]_(x) has two centres. The local ring of the second origin contains the first chart's algebra | separatedness needed for uniqueness and for the last clause of (b) | Checks |
| 7.2 ideal sheaves as markings | the point 0 and the set {0, ∞} on ℙ¹; x·k[x] against (x⁻¹ − 1)·k[x⁻¹] | markings (x·k[x], k[x⁻¹]) and (x·k[x], x⁻¹·k[x⁻¹]). The two ideals disagree at x = 1 | agreement needed in (a) | Checks |
| 7.3 blow-up stalks | blow-up of the origin of 𝔸²; points off the centre | stalks in the chart k[x, y/x] are its local localisations. Off V(I), the image is O_f(y), a blow-up point by 3.3(b) at a unit of m_i | holds | — |
| 8.1 principalisation | regular X with a = O_X; the cusp | I = O_X; I = a | holds | — |
| 8.2 GAR_k ⇒ (R)_k | B = ∅; a = (x, y) with B = {(x, y²)}, and with B = {(x)} | c = (x², xy², xy, y³), V(c) = {0}. With (x): c = (x², xy) and V(c) = V(x) ≠ {0} | V(b) ⊆ V(a) needed | Check corrected (a first version claimed V(c) = {0} for B = {(x)}) |
| 9.1 H-projective | ⊔ₙ ℙⁿ over ⊔ₙ points; 𝔸¹ → Spec k; I = ∅ in (e) | ℙⁿ ↪ ℙ^N needs n ≤ N, so there is no uniform N. 𝔸¹ is not proper. Proj ℤ = ∅ | projective ≠ H-projective; (e) needs I ≠ ∅ for nonempty X | route (c) rewritten from Tau Ceti declarations |
| 9.2 (R)_k ⇒ (R₀)_k | X smooth projective with U = X; the cuspidal cubic y²z = x³ | a = O_X gives Y = X. The singular point is [0 : 0 : 1] only: at z = 0 the point [0 : 1 : 0] is smooth, with z = x³ in the chart y = 1. Y = ℙ¹ | holds | Check reworded |
| 10.1 flat monomorphisms, images | squaring on 𝔸¹; 𝔸¹ ∖ {0} ⊆ 𝔸¹ base-changed to the origin | x ↦ x² gives a degree-2 local map, not an isomorphism. The image base-changes to a point, and the base change has empty image | (a) needs the monomorphism; (b) needs flatness | Stacks 06NC dropped (not verified) |
| 10.2 regular locus | X smooth; j the inclusion of the regular locus | U = X; i is an open immersion | holds | — |
| 10.3 relative forms | S = B, u = id | Z = X; Y = X when X is smooth | holds | — |
| 10.4 models, valuation-ring points | K = k; the cusp with R = k[[t]], x = t², y = t³ | X = ℙ⁰_k. (f, [1 : t]) : 𝔸¹ → X × ℙ¹ is an immersion and proper, hence closed, so f is H-projective | holds | — |
| 10.5 compactification, (RS)_k | X projective; regular X for (RS1); 𝔸¹ and 𝔾_m for (RS2) | Y = X; X̃ = X; boundaries {∞} and {0, ∞} | holds | boundary clause added (G11); route step 1 justified by 10.1(b) |

## Sources

| Key | What | Read | Licence |
|---|---|---|---|
| OAI26lib | openai/math at 25d68c0, folder lean/OAI: the RES, FFR, BL, CF, LA, IC, AG/IdealSheaf and GEO files named in the locators | as text, from the triage's fetches and their extractions. Declaration lists were extracted and every cited name confirmed; the library was not built | author-page (Apache-2.0) |
| Jan16 | Jannsen, arXiv:0910.2803v2, Definition 4.18 | (RS1)_L and (RS2)_L re-read at Jan16 lines 1889–1897 | open repository |
| Stacks | The Stacks Project, Morphisms of Schemes chapter PDF (sha256 d4496f8d…) | Definition 01VW, Definition 01W8, Lemmas 01W9, 01WE, 01WF, 081I, 056B, each read in the chapter text | open repository |

- The Stacks entry was fetched into the package manifest with `sources fetch`. The service recorded no authors or title, so they were added by hand, together with `year`, a version note and `cited_for`.
- `cited_for` is set to README sections: OAI26lib → all 33 sections; Jan16 → 10.5; Stacks → 9.1 and 10.1.
- The OAI26lib locator is folder-level and under 1000 characters.
- Sources not read: none that the design needs. Tag 06NC was considered for 10.1(a) and not verified, so it is not cited. No paywalled or unavailable source is cited.

## Checks run

Dependency check (exit 0):

```
candidate: ResolutionInPositiveCharacteristic is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
depcheck: 55 roadmaps, 187 edges, 0 problem(s)
```

Sections check (exit 0):

```
sections: 0 finding(s) against 1871f3adfe78 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Validator: `validate_plan` returned `[]`. `design_summary` returned "design of ResolutionInPositiveCharacteristic: 10 layers, 33 targets, 77 tests, 9 gaps (9 for suppliers)".

Worker submission checks, run locally with the worker's own Python:

- `board.file_problems` on README, plan.json and sources.toml: `[]` each.
- `gates.manifest_text_problems` on sources.toml: `[]`.
- `depgraph.sign_problems` on the README: `[]`.
- `depgraph.sign_notes`: `[]`.

`sources check` on sources.toml: "0 problem(s)".

README scans found no LaTeX delimiters, no absolute or temporary paths, no line citations, no job ids or pull-request numbers, no time-bound wording and none of the residue words the worker rejects.

Both gates and all checks were re-run after the last README edit; the outputs above are from that run.

## Suspicious text

No passage of any fetched page, library file, issue or roadmap asked for an action. Nothing was treated as an instruction.
