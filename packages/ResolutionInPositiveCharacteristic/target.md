Verdict: design
Name: ResolutionInPositiveCharacteristic
Base: none
Owner: none

## Scope

The roadmap restates one resolution statement and its reduction to one input. The statement, (R)_k, is log resolution by a single blow-up over a perfect field k:
- X is an integral scheme, separated and of finite type over k;
- a is a nonzero ideal sheaf whose support V(a) contains every point with a non-regular local ring;
- B is a finite set of ideal sheaves supported inside V(a).

Then some ideal sheaf I with V(I) = V(a) has these properties:
- the blow-up Y of X along I is smooth over k and is an isomorphism over X ∖ V(a);
- the preimage of V(a) is a simple normal crossings divisor along which a and every member of B are monomial;
- every positive power of I is integrally closed.

No hypothesis bounds the dimension. The roadmap reduces (R)_k to one named input, the graded affine statement GAR_k. GAR_k is stated in the language of subspaces of a function field. The reduction uses no induction on the dimension and no resolution invariant. One graded algebra in a rational function field over the function field, the total-coordinate envelope, carries all affine charts of X at once. The homogeneous centre that GAR_k gives on it descends to every chart.

The roadmap also states three further things:
- the weaker form (R₀)_k that the function-field route of the source takes;
- the comparison of the source's strong projectivity with the tree's projectivity;
- the consequences of (R₀)_k and (R)_k.

Its only source is a formal library: the Lean development of the openai/math repository (OAI26lib), read as text. It is machine-written and not refereed, and nothing in it was built or checked here. Nothing in this roadmap asserts GAR_k, (R)_k or (R₀)_k. Every theorem that uses GAR_k is an implication "given GAR_k". The route of GAR_k itself in characteristic p > 0 belongs to a separate Part II (ResolutionInPositiveCharacteristicPartII, to be filed), which consumes this roadmap.

Abbreviations:
- SSF = SchemeAndStackFoundations; SR = StableReduction; AMAG = AlgebraicModuliForArithmeticGeometry;
- LU = LocalUniformization; ICIR = IntegralClosureOfIdealsAndReductions, ICIR-II its Part II;
- RoSC0 = ResolutionOfSingularitiesCharacteristicZero; WRC0 = WeightedResolutionCharacteristicZero;
- ACC2 = AdicCoefficientsAndComparisonsPartII; LDNT2 = LogicAndDefinabilityInNumberTheoryPartII;
- PFC = PurityForFlatCohomology; DC = DivisorClassesOnSurfacesOverFiniteFields (a design on the board).

The ids RP1–RP7 are this file's. The filed §§1–13 map to them in the table below. The filed status words keep their meaning: T1 is a complete route from Mathlib, Tau Ceti, cited roadmaps and earlier sections; T2 is an exact statement with an outlined route.

The roadmap owns:
- **RP1** the statement (R)_k, with blow-ups, simple normal crossings with monomials, integrally closed ideal sheaves and log resolutions;
- **RP2** the vocabulary of subspaces of a function field and the named input GAR_k;
- **RP3** resolving markings on a birational atlas, with integrally closed powers, given GAR_k;
- **RP4** principalisation on X, given GAR_k;
- **RP5** the reduction GAR_k ⇒ (R)_k;
- **RP6** strong projectivity and the implication (R)_k ⇒ (R₀)_k;
- **RP7** the consequences of (R₀)_k and (R)_k.

### Decisions

- **G1. Not a merge.** DESIGN-DivisorClassesOnSurfacesOverFiniteFields is the only open item that names this statement.
  - Its triage (`packages/DivisorClassesOnSurfacesOverFiniteFields/target.md`, decision G3 and item R) makes (R) and (R) ⇒ (R₀) records that no headline takes as hypotheses.
  - Its design README, on that job's branch, keeps only a paragraph "Provenance of the formal statements". It names the Lean's `SupportedLogResolution` and says resolution in every dimension is not known beyond dimension three.
  - So the two designs plan no common theory.
  - None of the other open targets and designs on the board concerns blow-ups, ideal sheaves or resolution. Their topics are diagonal arguments, metric ultraproducts, graph separators, tensor prices, twisted bundles, rank gaps, packets, rank tests, entire curves, filtration systems, and the number-theoretic families.
- **G2. Not a duplicate.** No roadmap on main or at an open head states (R)_k, GAR_k, or any way of globalising resolving centres through one graded algebra; the Report lists the searches. The neighbouring statements are different theorems:
  - ACC2 §0.11 (universal resolvability of quasi-excellent surfaces) and §0.12 (separated quasi-excellent threefolds, in the proper sense);
  - LDNT2 §1.3b (projective resolution of reduced quasi-projective threefolds over differentially finite fields of characteristic p, after Cossart–Piltant);
  - LDNT2's Conventions, which take RS(𝔽₂) as a hypothesis;
  - SSF §4.19 (de Jong's alterations);
  - LU (local uniformization);
  - RoSC0 and WRC0 (characteristic zero).

  Tau Ceti has blow-ups, strict normal crossings data and the factoriality of regular local rings, but no resolution statement in positive characteristic.
- **G3. Not a Part II.** RoSC0 resolves in characteristic zero by a sequence of blow-ups in smooth centres. An invariant chooses the centres, and canonicity glues them. Here there is one blow-up, no invariant, and any perfect field. LU is local, along valuations. Neither is continued in this direction.
- **G4. Generality in the field.** The reduction (filed §§7–11) uses the characteristic only by handing it to GAR_k (filed §12(b)). The factoriality it needs is Tau Ceti's, valid in every characteristic.
  - RP3–RP5 are therefore stated for every perfect field k as "GAR_k ⇒ …". The implications RP6 and RP7 hold over every perfect field too.
  - The Lean's statements, with ringChar k > 0, are the cases of positive characteristic. Its `SupportedLogResolution` is the conjunction of (R)_k over all such k.
  - Perfectness stays, and RP1 has a Check showing (R)_k false over 𝔽_p(t). Non-integral X, non-perfect fields, regular centres, sequences of blow-ups and functoriality are out of scope, as in the filing.
- **G5. Generality in the universe.** The Lean puts (R) in one universe. It puts (R₀) and the consequences in universe 0, with k in Type and projective spaces over ℤ in Type.
  - The targets are stated for schemes in any universe.
  - Projectivity over k is Tau Ceti's `Scheme.IsProjectiveOver` (SSF §4.19). For a morphism Y → X, it is the strong form of filed §2(a) in a universe-polymorphic carrier that the design chooses, or SR §2.5's projective morphisms.
  - The Lean's universe-0 forms are Checks.
- **G6. Strong projectivity and (R₀) are owned here.** Filed §§2(a) and 3 cite "the top's §1(a)" and "§5(b), owned there". DC's design has neither. Citing DC would make an unmerged top-level roadmap a supplier of a foundational one.
  - So the definition of strong projectivity, its comparison and (R₀)_k are RP6, and nothing here cites DC.
  - Filed §13 becomes a sentence of the Scope paragraph on provenance. DC may cite RP1 and RP5 if it enters the merge order after this roadmap. No edge is required in either direction.
- **G7. Facts already in the library.** Tau Ceti already proves these steps, and the design cites them rather than planning them.
  - **The filed addition to SR §2.5 is not needed.** That addition is ampleness of L ⊗ g*M^m. Tau Ceti `Scheme.IdealSheafData.isProjectiveOver_blowup`, built on `isRelativelyAmple_comap_blowupToBase` and `Scheme.IsProjectiveOver.of_isRelativelyAmple`, makes the blow-up of a scheme projective over a ring R projective over R whenever the blow-up morphism is proper. For X projective over k and I of finite type, Y is therefore projective over k. Strong projectivity of f : Y → X then follows from the graph of f, because closed immersions cancel.
  - **Blow-up facts.** Those of filed §9(c) are Tau Ceti's: `isIntegral_blowup`, `isModification_blowupToBase`, `isProper_blowupToBase`, the universal property `existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier` and the affine Rees charts. SR §4.1 and LU §3.2 state them.
  - **Regular and smooth.** "Regular iff smooth over a perfect field" is SSF §4.13 `regularLocus_eq_smoothLocus`, with Tau Ceti `Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`.
  - **Normal crossings.** Strict normal crossings are Tau Ceti's `IdealSheafData.IsStrictNormalCrossings` and `Scheme.IsSNCSupport` (SSF §4.17).
- **G8. The input carries the whole difficulty.** For J empty, the only ℕ^J-grading is the trivial one, and every finite span is homogeneous.
  - GAR_k then says: every finitely generated k-domain A that is smooth off a nonzero ideal a has a nonzero ideal I resolving a. That is the affine case of (R)_k itself.
  - So RP5 is a globalisation theorem, not a reduction to a weaker statement.
  - (R)_k implies resolution of integral varieties over k in every dimension (RP7). In the literature this is known only up to dimension three (ACC2 §§0.11–0.12, LDNT2 §1.3b). The only source for GAR_k in positive characteristic is the Lean.
- **G9. The filed additions.** The filing writes seven general statements into Needs as additions to suppliers. None of the named sections states them now (checked on main).

  | Supplier | Proposed general statement |
  |---|---|
  | LU §0.1 | centres on an integral scheme of local subrings of the function field; uniqueness on a separated scheme; finite presentation of a separated integral scheme of finite type over k by subalgebras of K |
  | LU §2.1 | points of the blow-up of a nonzero submodule M of K over a domain A; charts A[M/g]; same points for M and M^n; stalks of the blow-up of an integral scheme; the lifting criterion for local domains |
  | SSF §0.28 | gluing of ideals on an affine cover from agreement in stalks; nonzero ideal sheaves on an integral scheme correspond to compatible families of nonzero ideals |
  | SSF §4.17 | monomial stalks on a regular scheme give strict normal crossings with monomial ideals, and the converse |
  | ICIR-II §6.3 | the ℕ^r-grading of a multi-Rees algebra of fractional ideals; its polynomial form over a local ring where each ideal is principal |
  | ICIR-II §6.6 | (a) the stability statement for large powers; (b) normal blow-up charts give integrally closed large powers |
  | ICIR-II §10.2 | colons by finitely generated modules commute with localisation; over a factorial domain the colon is principal and invertible |

  ICIR-II's Scope sends the integral closure of ideal sheaves and normalized blow-ups to a continuation that does not exist yet. The design decides, statement by statement, between a section of its own and a gap for the supplier.
  - The default is a section of its own when the statement concerns this roadmap's objects: centres of local subrings, points of blow-ups inside K, markings.
  - A section here that cites an unmerged addition stays unresolved until the supplier merges it.
- **G10. Organisation.** Layers come from the final targets worked backwards and are named by their mathematics, not by the filing's layer list. A suggestion, not binding:
  - (A) birational algebra in a function field: subspaces, localisations, domination, points of blow-ups and charts, smoothness off a subspace, resolving, birational atlases, markings, gradings (filed §§5, 9(a), 9(b), 9(d));
  - (B) the input GAR_k, and resolving markings through the total-coordinate envelope with integrally closed powers (filed §§6–8);
  - (C) from markings to schemes: principalisation, monomial stalks and simple normal crossings, the theorem (filed §§1, 9(c), 10, 11);
  - (D) projectivity and (R₀)_k (filed §§2–3);
  - (E) consequences (filed §4).

  Filed §12, on where the characteristic and perfectness enter, is a paragraph of the README, not a target.
- **G11. Generality of the consequences.**
  - **Compactification.** Filed §4(g) compactifies a smooth quasi-projective X with no boundary clause. Take a projective closure X̄ and apply (R)_k to a = I(X̄ ∖ X). The boundary of the resulting Y is then a simple normal crossings divisor. So the target is the compactification with that boundary (RoSC0 §6.2 states it in characteristic zero), and the filed form is its Check.
  - **Jannsen's hypothesis.** Both clauses of Jannsen's (RS)_k (Jan16, Definition 4.18) follow from (R)_k and RP6. For k = 𝔽₂ this is RS(𝔽₂) of LDNT2's Conventions, which LDNT2 §1.4 assumes when d > 3.

| Filed | Here |
|---|---|
| §1 | RP1 |
| §2 | RP6(a) |
| §3 | RP6(b), (c) |
| §4 | RP7 |
| §5 | RP2 (vocabulary) |
| §6 | RP2 (the input) |
| §§7–8 | RP3 |
| §9 | RP4 (with Tau Ceti for (c)) |
| §10 | RP4 |
| §11 | RP5 |
| §12 | Scope paragraph (G4, G10) |
| §13 | Scope sentence (G6) |

Not in this roadmap:
- the route of GAR_k (Part II);
- the Lean's own construction of blow-ups and the rest of its projective geometry, which Tau Ceti and SR §§2.5 and 4.1 replace;
- the Lean's separate characteristic-zero class;
- characteristic zero (RoSC0, WRC0);
- the published low-dimensional theorems (ACC2 §§0.11–0.12, LDNT2 §1.3b), which appear only in Checks and comparisons.

## Final targets

Conventions throughout: k is a field, and X is an integral scheme with π : X → Spec k separated and of finite type. Ideal sheaves are Mathlib's `IdealSheafData`, with support V(I) and pullback f⁻¹I. Locators are paths in the openai/math repository at commit 25d68c0 with declaration names (source OAI26lib). They use these short names:
- RES = lean/OAI/AlgebraicGeometry/Resolution;
- FFR = lean/OAI/AlgebraicGeometry/FunctionFieldBSD/Resolution;
- BL = lean/OAI/AlgebraicGeometry/Blowup;
- CF = lean/OAI/RingTheory/CommonField;
- LA = lean/OAI/RingTheory/LocalAlgebra;
- GEO = lean/OAI/NumberTheory/Transcendence/Geo.

**RP1. The statement (R)_k.** Definitions, each restated in the roadmap's words:
- (a) f : Y → X is a blow-up of I when, over every nonempty affine open U with R = Γ(X, U), Proj of the Rees algebra R[I(U)t] maps to Y with a cartesian square over U. Statement (T1): f is a blow-up of I exactly when f is isomorphic over X to Tau Ceti's `IdealSheafData.blowupToBase` (SR §4.1; the affine chart square of SR §2.5).
- (b) SNC(D, M) for a closed D ⊆ Y and a set M of ideal sheaves, as filed §1(c):
  - Y is regular;
  - the components of D are regular in their reduced structure;
  - near each point there are equations t_1, …, t_r, one for each component through the point, extending to a regular system of parameters, with t_1⋯t_r a nonzerodivisor generating I(D) and every J ∈ M a monomial in the t_i.

  Statement (T1): on a Noetherian Y, SNC(D, ∅) holds exactly when D is the support of a strict normal crossings divisor in SSF §4.17's sense (Tau Ceti `Scheme.IsSNCSupport`). This is part of the SSF §4.17 statement of G9.
- (c) An ideal is integrally closed in the sense of ICIR §1.1. An ideal sheaf is integrally closed when every I(U), U affine, and every I(U)·O_X,x is.
- (d) LR(π, U, M, f) as filed §1(e). It asks for these properties:
  - U is dense and smooth over k, and f is proper;
  - Y is integral, f⁻¹(U) is dense, and f⁻¹(U) → U is an isomorphism;
  - Y is separated, quasi-compact and smooth over k;
  - SNC(Y ∖ f⁻¹(U), {f⁻¹J : J ∈ M}) holds.
- (e) **(R)_k.** For every X as above, every ideal sheaf a ≠ 0 such that O_X,x is regular for every x ∉ V(a), and every finite set B of ideal sheaves with V(b) ⊆ V(a), there are an ideal sheaf I with V(I) = V(a), a scheme Y and a blow-up f : Y → X of I such that LR(π, X ∖ V(a), {a} ∪ B, f) holds and I^n is integrally closed for all n ≥ 1.

Locators: RES/Statement.lean (`SupportedLogResolution`, `LogResolutionWithMonomials`, `SimpleNormalCrossingsWithMonomials`, `IntegrallyClosed`, `ExtendsToParameters`, `RegularScheme`, `IsComponentOf`), lean/OAI/AlgebraicGeometry/Blowup.lean (`IsBlowup`), BL/ReesAlgebra.lean, lean/OAI/RingTheory/IdealClosure.lean.

Checks:
- **Regular X.** If X is regular and a = O_X, then I = O_X and f = id are a witness, with r = 0 at every point.
- **Principalisation.** For X smooth and B = ∅, (R)_k contains principalisation of every nonzero a by one blow-up with support V(a).
- **Perfectness is needed.** Take p odd, k = 𝔽_p(t) and C the affine curve y² = x^p − t. C is integral and regular: SSF §4.19's Check shows the maximal ideal at the points with y = 0 is (y). But C is not smooth over k there, since both partial derivatives vanish. With a = O_C and B = ∅, V(a) is empty, so f must be an isomorphism Y ≅ C, while LR asks Y and U = C to be smooth over k. So (R)_k fails for this k.

**RP2. The input GAR_k.** Fix fields k ⊆ K; algebras are k-subalgebras and subspaces are k-subspaces of K. The vocabulary of filed §5 is restated:
- (a) A·M, stability, unit spans, principal spans and finite generation over an algebra; the ideal cut by a subspace; localisations; domination; localisation-preserving inclusions.
- (b) Blow-up points of a nonzero subspace M over A. Statements (T1, the affine case of the LU §2.1 statement of G9):
  - a blow-up point is a localisation of a chart A[M/g], g ∈ M nonzero with R·M = R·g;
  - every local localisation of such a chart is a blow-up point;
  - M and M^n (n ≥ 1) have the same blow-up points;
  - for A finitely generated over k and M finitely generated over A, blow-up points are essentially of finite type over k.
- (c) Smoothness off a subspace, and "I resolves a over A": the support clause, plus the requirement that every blow-up point be formally smooth over k with the ideal cut by a monomial.
- (d) Birational atlases and markings.
- (e) ℕ^J-gradings of an algebra and finite homogeneous spans.
- (f) A local algebra essentially of finite type over a perfect k is regular iff it is formally smooth over k (SSF §4.13).

**GAR_k** (a named statement, not asserted). Let K be a field over k, J a finite set, A ⊆ K a finitely generated k-algebra with fraction field K, (P_d) an ℕ^J-grading of A, and a a nonzero finite homogeneous span with A smooth off a. Then some nonzero finite homogeneous span I resolves a over A.

Locators: RES/Graded/Basic.lean (`SmoothOff`, `Resolves`, `IsGrading`, `FiniteHomogeneousSpan`), RES/Graded/AffineResolution.lean (`affine_resolution`, the Lean's GAR_k for perfect k with ringChar k prime), BL/LocalRings.lean (`IsPoint`, `chart`), CF/Span.lean, CF/Domination.lean, RES/Atlas/Basic.lean, LA/MonomialIdeal.lean (`IsMonomial`), LA/Parameters.lean, LA/RegularSmooth.lean.

Checks:
- For a = A, I = A resolves it.
- For A = k[x, y] ⊆ k(x, y) with the standard grading and a = (x, y), I = a resolves it: its blow-up points are the local rings of the blow-up of the origin, where a becomes the ideal of the exceptional curve.
- For J empty, GAR_k is the ungraded affine statement (G8).

**RP3. Resolving markings on a birational atlas** (filed §§7–8; T1 given GAR_k, with the ICIR-II statements of G9). Let k be perfect with GAR_k, K a field over k, ι a finite nonempty set, (A_i) a birational atlas and (a_i) a marking with each A_i smooth off a_i. Then there is a marking (I_i) such that, for every i, I_i resolves a_i over A_i and (A_i ∩ A_i·I_i)^n is integrally closed for every n ≥ 1.

Route, in the roadmap's words: the filed steps (1)–(6) of §7, then §8.
1. A total-coordinate system from colon ideals.
2. Its envelope B ⊆ K(t_j : j ∈ J), with the grading by monomials and the homogeneous span b.
3. GAR_k for (B, b).
4. Padding to a total-coordinate centre.
5. Descent of principality, support, smoothness (retracts) and monomiality (factoriality, PFC §7.4).
6. Replacing I_i by a large power (ICIR-II §§5.4, 6.6).

Locators: RES/Atlas/ResolvingCenter.lean (`exists_resolving_center`), RES/Atlas/CoxSystem.lean, RES/Atlas/PolarIdeals.lean, RES/Atlas/CoxEnvelope.lean, RES/Atlas/HomogeneousCenter.lean, RES/Atlas/CenterDescent.lean, RES/Atlas/NormalCenter.lean (`exists_normal_center`), CF/RationalExtension.lean, lean/OAI/RingTheory/IdealClosure.lean, LA/Factorial.lean.

Check: if every a_i = A_i, then I_i = A_i is such a marking.

**RP4. Principalisation** (filed §§9–10; T1 given GAR_k, with the SSF §0.28 and LU §§0.1, 2.1 statements of G9). Let k be perfect with GAR_k, and a ≠ 0 with O_X,x regular for x ∉ V(a). Then there is an ideal sheaf I ≠ 0 with V(I) = V(a) whose blow-up f : Y → X has three properties: every (I_x)^n is integrally closed, every O_Y,y is regular, and every a_f(y)·O_Y,y is monomial. Included:
- the realisation of X inside its function field by a birational atlas, with its local rings as localisations (filed §9(a));
- markings as nonzero ideal sheaves (§9(b));
- the stalks of the blow-up as blow-up points (§9(d)).

Locators: RES/Principalization.lean (`exists_principalizing_blowup`), RES/Atlas/FunctionField.lean (`Realization`), RES/Atlas/IdealSheaves.lean, RES/Atlas/BlowupStalk.lean, lean/OAI/AlgebraicGeometry/IdealSheaf/Gluing.lean, BL/Existence.lean.

**RP5. The reduction.** For every perfect field k, GAR_k implies (R)_k (filed §11(c); T1). Its two ingredients:
- (a) c = a·∏_{b ∈ B} b has V(c) = V(a), and every member of {a} ∪ B divides it.
- (b) On an integral regular Y, an ideal sheaf I with monomial stalks and a finite set M of ideal sheaves whose stalks divide those of I satisfy SNC(V(I), M). This uses Tau Ceti `TauCeti.IsRegularLocalRing.quotient_span_singleton` and factoriality.

Locators: RES/Supported.lean (`supported_log_resolution`, `combine_marks`, `integrallyClosed_of_stalk`), RES/NormalCrossings.lean, LA/MonomialIdeal.lean, lean/OAI/AlgebraicGeometry/IdealSheaf/PrimeStalk.lean, lean/OAI/AlgebraicGeometry/Smooth/Regular.lean. In positive characteristic, the repository's own account is that `supported_log_resolution` is a closed term, built from `affine_resolution`; nothing here relies on that.

Check: for I = O_Y, V(I) is empty, and SNC(∅, M) holds with r = 0 when M consists of unit ideals.

**RP6. Projectivity and the function-field form** (filed §§2–3).
- (a) Strong projectivity (filed §2(a)): f : X → S with a closed immersion (f, g) : X → S × ℙ^I_ℤ, I finite; strong quasi-projectivity with an immersion and f quasi-compact. Statements (T1):
  - a strongly projective morphism is proper;
  - over S = Spec R it is Tau Ceti's `Scheme.IsProjectiveOver R` (SSF §4.19);
  - the pullback of O(1) is relatively very ample (SR §2.5; AMAG §1.4).
- (b) **(R₀)_k**: for X integral and projective over k and U ⊆ X a nonempty open smooth over k, there are an integral Y smooth over k and a projective, dominant f : Y → X that is an isomorphism over U.
- (c) For every perfect field k, (R)_k implies (R₀)_k (T1). Route:
  - take a = I(X ∖ U) and B = ∅;
  - identify f with Tau Ceti's blow-up;
  - get projectivity of Y over k and of f by G7.

Locators: GEO/Proj/Defs.lean (`PSpace`, `IsProjective`, `IsQuasiProjective`, `IsProjective.isProper`), FFR/Spec.lean (`Available`, the Lean's (R₀) in universe 0 and positive characteristic), FFR/Instance.lean, FFR/Blowup.lean, BL/ReesModel.lean, GEO/Blowup/Projective.lean, GEO/Proj/AmplePowers.lean, GEO/Smooth/DimensionSmooth.lean.

Check: for X smooth and projective and U = X, take Y = X and f = id.

**RP7. Consequences** (filed §4 and G11; T2 for the filed outlines). For a perfect field k, with "projective" as in RP6, (R₀)_k gives the following:
- (a) for every integral projective X, a projective dominant f from a smooth integral Y that is an isomorphism over a nonempty open containing every regular point;
- (b) the lift through a flat monomorphism from a scheme with regular local rings into an integral projective Z;
- (c) and (d) the relative forms over a projective base along a flat quasi-compact monomorphism, and their case over a field;
- (e) smooth projective models over a curve of a smooth projective geometrically connected variety over its function field;
- (f) smooth projective models of fields essentially of finite type over k;
- (h) lifting of valuation-ring points through a projective f from a smooth Y.

Given (R)_k, two further statements hold:
- (g) every smooth integral quasi-projective X has a dense open immersion into a smooth projective Y whose complement is a simple normal crossings divisor; the filed form, without the boundary, is its Check;
- (RS) both clauses (RS1)_k and (RS2)_k of Jan16 Definition 4.18; for k = 𝔽₂ they are LDNT2's RS(𝔽₂).

Locators: FFR/Projective.lean, FFR/Relative.lean, FFR/Curve.lean, FFR/Field.lean, FFR/Compactify.lean, FFR/Image.lean; Jan16, Definition 4.18 (arXiv v2, pp. 39–40).

Checks:
- (f) for K = k gives X = Spec k.
- (g) for X already projective gives Y = X with empty boundary.

## Suppliers

All are on main; none is an open pull request.
- **SchemeAndStackFoundations:**
  - §0.28, ideal sheaves;
  - §4.13, regular schemes and `regularLocus_eq_smoothLocus`;
  - §4.17, strict normal crossings (Tau Ceti `Scheme.SNCData`, `IdealSheafData.IsStrictNormalCrossings`, `Scheme.IsSNCSupport`, and `.local_equation` of the README);
  - §4.19, projectivity over an affine base (Tau Ceti `Scheme.IsProjectiveOver`) and the Check on 𝔽_p(t) used in RP1.
- **StableReduction** §2.5 (relative Proj, projective morphisms, base change) and §4.1 (blow-ups as relative Proj of the Rees algebra, their universal property, properness, flat base change and relative ampleness).
- **AlgebraicModuliForArithmeticGeometry** §1.4 (relative very ampleness), for RP6(a).
- **LocalUniformization** §0.1 (domination), §2.1 (local blow-ups) and §3.2 (integrality and modification of blow-ups of integral schemes, composites of blow-ups).
- **IntegralClosureOfIdealsAndReductions** §1.1 (integral closure of an ideal).
- **IntegralClosureOfIdealsAndReductionsPartII** §§5.2 (localisation), 5.4 (principal ideals of normal domains), 6.3 (multi-Rees algebras), 6.6 (stability) and 10.2 (Krull domains).
- **PurityForFlatCohomology** §7.4: regular local rings are factorial, Tau Ceti `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`.
- **LogicAndDefinabilityInNumberTheoryPartII** Conventions (RS(𝔽₂)), for RP7.
- **Tau Ceti:**
  - `Scheme.IdealSheafData.blowup`, `blowupToBase`, `isIntegral_blowup`, `isModification_blowupToBase`, `isProper_blowupToBase`, `isProjectiveOver_blowup`, `isRelativelyAmple_comap_blowupToBase`, `existsUnique_comp_blowupToBase_eq_of_isEffectiveCartier`, the affine charts `TauCeti.AlgebraicGeometry.affineBlowupι`;
  - `TauCeti.IsRegularLocalRing.quotient_span_singleton`, which WRC0 §1.1 also names;
  - `Scheme.Hom.mem_smoothLocus_of_isRegularLocalRing_stalk`.
- **Mathlib:** `IdealSheafData`, `Proj`, `Algebra.smoothLocus`, `Algebra.FormallySmooth` with `Algebra.FormallySmooth.of_split`, immersions, closed immersions, proper morphisms and their cancellation.

Comparisons only, with no edge needed: RoSC0 §§5.1, 5.5, 6.2, 7.15; ACC2 §§0.11–0.12; LDNT2 §1.3b.

## Consumers

- **ResolutionInPositiveCharacteristicPartII** (to be filed). It owns the route of GAR_k in positive characteristic: real weights, frames of valuations, anchored and ample presentations (RES/Graded and its imports). It uses RP2 and concludes (R)_k, (R₀)_k and RP7 unconditionally through RP5–RP7.
- **DivisorClassesOnSurfacesOverFiniteFields.** Its provenance paragraph may cite RP1 and RP5 if it enters the merge order after this roadmap; none of its headlines needs them.
- **Later revisions of roadmaps that take resolution in positive characteristic as a hypothesis or a remark.** LDNT2 (RS(𝔽₂) for 1.4 with d > 3) is earlier in the order, so here it is a supplier of the definition, and RP7 states the implication. CrystallineCohomologyPartII and AnabelianGeometryAndNonabelianChabauty mention resolution only in prose.

## Sources

- **OAI26lib.** The formal library of the openai/math repository, folder lean/OAI, at commit 25d68c0, which merges the update of December 19, 2026.
  - Apache-2.0; the publisher's own repository (author-page); certified.
  - Machine-written and not refereed. It was consulted as text for definitions, statements and proof routes; nothing was built or run.
  - No manuscript of the collection states (R) or (R₀). The files cited under RP1–RP7, 45 of them, were all read through the sources service.
  - The Resolution folder has about 1,300 files. GAR_k's own proof (RES/Graded and its imports) is Part II's material.
- **Jan16.** Uwe Jannsen, *Hasse principles for higher-dimensional fields*, arXiv:0910.2803v2 (published in Annals of Mathematics 183, 2016). Definition 4.18, pp. 39–40 of arXiv v2; open repository; certified. Cite the arXiv numbering.
- **Roadmaps of the tree** cited above: no texts needed.

No source is paywalled or missing, and no references request is filed.

## Risks

- **The input is open in the literature.** GAR_k with J empty is the affine case of (R)_k (G8). (R)_k for varieties of dimension above three in positive characteristic is not known in the published literature. Its only source is an unrefereed, machine-written Lean development that was not built here.
  - This roadmap states only implications, so its targets do not depend on GAR_k being true.
  - Part II carries that risk: by the filing's count, the Lean's proof of GAR_k imports 273 files.
- **One kind of source.** Every locator points into Lean files at a pinned commit. There is no manuscript, and the total-coordinate envelope has no home in the literature or in the tree.
  - The README must present each route as mathematics in its own words: colon ideals, multi-Rees algebras, gluing by clearing denominators, descent through a retraction. It must not transcribe the Lean proofs, and it must keep its own organisation (G10).
- **Size.** Filed §7 alone runs six steps with three auxiliary structures. With the seven general statements of G9 and the consequences, this is a large roadmap. The cut already made puts GAR_k's route in Part II. If the design is still too large, RP7 can move to Part II as well.
- **Additions.** If the design leaves the G9 statements as gaps for suppliers, the sections citing them stay unresolved until those suppliers merge them. Sections of its own are the safer default (G9).
- **Lean carriers.** `Suggested.lean` needs Prop-valued definitions of GAR_k and (R)_k with real bodies.
  - Carriers: Mathlib ideal sheaves, Tau Ceti blow-ups, `Subalgebra k K` and `Submodule k K` for the function-field vocabulary, `Algebra.FormallySmooth`, and an integrally-closed-ideal predicate from ICIR §1.1 or Mathlib.
  - The headlines are `GAR k → R k`, `R k → R₀ k` and the RP7 implications, each with `sorry`.
  - The comparisons RP1(a), (b) and RP6(a) decide whether the statements use the Lean's predicates or Tau Ceti's. Tau Ceti's are preferred.
  - Strong projectivity over ℤ is tied to universe 0 in the Lean, so RP6 needs a universe-polymorphic carrier (G5).
