Verdict: part-ii
Name: DivisorClassesOnSurfacesOverFiniteFieldsPartII
Base: DivisorClassesOnSurfacesOverFiniteFields
Owner: none

## Scope

DivisorClassesOnSurfacesOverFiniteFields, Part II: Picard functors of pointed varieties, Picard
varieties and Jacobian retracts. The roadmap starts where Part I (the board design
DivisorClassesOnSurfacesOverFiniteFields, #40552) stops. Part I builds the statement-file packages
(lines given by atlases, Picard and Kummer packages, `0`-families and duals of abelian varieties over a
global function field, Part I §§10.1, 10.2 and 10.4). It records as named joints the two classes of the
formal library behind its function-field headline (Part I §10.7). This part states the Picard-functor
results under the second joint, in the form in which the manuscript's formal library states them. Its
statements cover every field and every pointed variety, and the consumer is Part III
(DivisorClassesOnSurfacesOverFiniteFieldsPartIII, target #41545), which takes §8 (a) only.

The roadmap owns:

- **The representing predicate (filed §§1–2).** Let `X` be a variety over a field `k` with a rational point
  `x`. The predicate concerns the neutral, based classes on `X × T`, where a class is neutral when it is
  algebraically trivial (by one connected family) on every geometric fibre and based when it vanishes
  along `{x} × T`. It says that a commutative group scheme `D` over `k` with a class `P` on `X × D`
  represents these classes, with `P` primitive. It also owns the formal consequences §2 (c) (i)–(vii)
  and the comparison with Part I §10.4, where `X` is an abelian variety over a global function field and
  `x = 0`.
- **Representability (§3).** For `X` projective, smooth and geometrically connected over any field, the
  representing group exists and is projective and geometrically connected.
- **The tangent space (§4).** For every representing group, `Lie(D) ≅ H¹(X, O_X)`, naturally.
- **Degree-zero classes on a pointed curve (§5).**
- **Abelian quotients and splitting (§6).** A proper, geometrically connected commutative group scheme
  has a finite, flat, universally injective homomorphism onto an abelian variety, and is projective.
  Finite homomorphisms between such groups split up to a nonzero integer.
- **Curve sections (§7).** A pointed curve section of `X` restricts Picard varieties by a finite
  homomorphism.
- **The three point-level classes of the library's file on Jacobian retracts (§8 (a)–(c)).**
- **Three additions to roadmaps on main (A1–A3 below)** that the tree lacks.

Boundaries.

- Every general theorem that has a home in the tree is cited there and applied with the specialisation
  written out. Nothing is planned again: the Picard scheme of a proper scheme over a field
  (AlgebraicModuliForArithmeticGeometryPartII §2.1), its identity component and torsion component
  (GroupSchemesOverABase §4.6; ComplexComparisonPartII §§C3.2e, C3.2f.1, C3.2f.2), rigidification
  (AlgebraicModuliForArithmeticGeometry §7.6.1a), infinitesimal lifting of line bundles
  (AlgebraicModuliForArithmeticGeometry §7.3), the Jacobian and the dual abelian variety
  (JacobianChallenge Layers D and E), images, Poincaré reducibility and isogenies
  (AbelianSchemesAndArithmeticModuli §§A3.1, A6.3, A6.5), and quasi-inverses of isogenies
  (ModularCurves §§0.2, 0.10).
- **Abelian varieties in Jacobians are not owned here.** NeronModelsAndSemistableAbelianVarieties §3.10
  on main owns `JacobianIsogenyFactor`: over an infinite field, `Jac(C)` is isogenous to `A × B`. Part I
  adds JacobianChallenge §E.8 (in its plan's gaps): over an infinite field, a closed immersion
  `A → Jac(Γ)` with `Γ ⊂ A^∨` a curve through `0`. Clause (c) of the filed Addition 3 (the retraction
  on points of `A(K) → Pic C_K → A(K)`) is the point-level form of §E.8 together with
  AbelianSchemesAndArithmeticModuli §§A6.3 and A6.5 and the quasi-inverses of ModularCurves
  §§0.2 and 0.10. It is therefore not written as a second addition. §8 (a) either cites §E.8 or keeps
  the filed route through §§6 (b) and 7, and both routes are complete.
- **Nothing on Ш or Brauer groups.** Those belong to Part I (§§2.2, 4.2, 5.1–5.2) and Part III. Nothing on
  resolution: the formal library's term for representability passes through its terms for fpqc descent,
  Weil restriction and the statement (R₀) of Part I §10.6. That is a record of provenance only. No
  statement here has (R₀), (R) or a joint of Part I as a hypothesis, as in Part I's own treatment of
  (R) and `(P_L)`.
- **The library's own objects are not identified with the tree's.** These are the formal library's line
  classes (subsheaves of the sheaf of stalk families), its Godement cohomology and its degree. The
  roadmap states every target on the tree's objects: Tau Ceti's `LineBundleClass`,
  `rigidifiedPicardFunctor`, `picardScheme` and sheaf cohomology of modules, Tau Ceti's
  `AbelianVariety`, and Part I's packages where Part I's statement-file forms are compared. Filed
  §1 (b)–(c) say what would identify the library's objects with the tree's. They become a comparison
  paragraph, and no target asserts the identification, as the filing itself says.
- **The universe of schemes and fields.** The library works with fields in `Type` and schemes in
  universe `0`; the roadmap states its targets universe-polymorphically.

Filed ids and the ids the design must use (the filing quotes Part I by its filed numbering, which the
Part I design has since replaced):

| Filed | Tree or board id |
|---|---|
| Part I §1 (a) (strong projectivity) | Part I §10.1 (projective morphisms) |
| Part I §1 (e) (Kummer package) | Part I §10.1 |
| Part I §2 (Picard package and its comparison) | Part I §§10.1–10.2 |
| Part I §3 (b) (`0`-families, `Dual(D, L)`) | Part I §10.4 |
| Part I §5 (b) ((R₀)) | Part I §10.6 (records only) |
| Part I §12 (b) (the minimal finiteness joint) | Part I §10.7 (b) (context only) |
| TwistedBundlesAndHermitianPencilsPartII §10 (its addition to SSF §4.13) | SchemeAndStackFoundations §4.27, added by TwistedBundlesAndHermitianPencilsPartII (PR #7915, draft): connectedness of the zero scheme of a regular section of an ample line bundle |
| ResolutionInPositiveCharacteristic §4 (g) (records) | ResolutionInPositiveCharacteristic §9.4 (c) at PR #7690 (records only) |
| ResolutionInPositiveCharacteristic §3 (records) | Part I §10.6 for (R) ⇒ (R₀) (records only) |
| Addition 3 (c) | not added: JacobianChallenge §E.8 (Part I's addition) with AbelianSchemesAndArithmeticModuli §§A6.3, A6.5 and ModularCurves §§0.2, 0.10 |
| §9: build/main.tex l.5052–5149 | OAI26TCD §13.1, Lemma 13.1 (p. 62), Proposition 13.2 (pp. 62–63); the TeX labels are not the printed numbers |

Part III cites this part as "Part II §8 (a)". If the design renumbers, it must give a filed-to-design
table so that Part III's triage can follow it.

## Final targets

Notation as filed. A *variety* over `k` is a scheme separated and of finite type over `k`. `X × T` means
`X ×_k T`. A *rational point* is a section of the structure morphism. For a field `K` and a `K`-point `i`
of `Spec k`, `X′` is the base change of `X` along `i`. A ring endomorphism `σ` of `K` with `σ ∘ i = i`
acts on `Pic X′` by pullback along `id_X × Spec σ`, and on the `i`-points of a group scheme by
transport. The filed ids are kept.

- **§2 (filed §§1–2): the representing predicate.** Fix a variety `X` over `k` with rational point `x`.
  - Definitions:
    - A class `L ∈ Pic X` is *algebraically trivial* if one class on `X × T` restricts to `L` at one
      rational point of a connected variety `T` and to `0` at another.
    - A class on `X × T` is *neutral* if its pullback to `X_K` along every geometric point `Spec K → T`
      (`K` algebraically closed) is algebraically trivial.
    - A class on `X × T` is *based* if it vanishes along `T → X × T`, `τ ↦ (x, τ)`.
    - `Pic⁰_x(T)` is the group of neutral based classes, functorial in `T`.
    - A class `Q` on `X × B`, for a commutative group scheme `B`, is *primitive* if
      `(1 × m)^*Q = (1 × pr₁)^*Q + (1 × pr₂)^*Q`.
    - `D` *represents* `(X, x)` with family `P` if `P` is neutral, based and primitive and, for every
      `k`-scheme `T`, `f ↦ (1 × f)^*P` is a bijection from the `k`-morphisms `T → D` onto
      `Pic⁰_x(T)`.
  - Prove (i)–(vii) of filed §2 (c):
    - the group isomorphism `D(T) ≅ Pic⁰_x(T)`;
    - classification of neutral based primitive classes by homomorphisms `B → D`;
    - compatible homomorphisms for pointed maps `u : (Y, y) → (X, x)`;
    - uniqueness of representing pairs;
    - invariance under field extension;
    - injectivity and `σ`-equivariance of the evaluation `D(K) → Pic X_K`, with image the
      algebraically trivial classes when `K` is algebraically closed;
    - algebraic triviality is a subgroup over algebraically closed fields.
  - Prove the comparison: for an abelian variety over a global function field with `x = 0`, Part I
    §10.4's `0`-families are the neutral based classes and `Dual(D, L)` is "`D` represents `(A, 0)`
    with family `L`".
  - Locator: OAI26lib, PicardSchemes/Spec, Neutral, Eval, Morph; AbelianVarieties/IsDual.
  - Carrier: Tau Ceti `rigidifiedPicardFunctor`. When `H⁰(X_T, O) = O(T)` universally, based classes are
    rigidified classes (AlgebraicModuliForArithmeticGeometry §7.6.1a).
- **§3: representability.** For every field `k`, every `X` projective, smooth and geometrically
  connected over `k` and every `x ∈ X(k)`, there are a commutative group scheme `D` over `k`, projective
  and geometrically connected, and `P` such that `D` represents `(X, x)` with family `P`. Smoothness of
  `D` is not asserted.
  - Route: `D = Pic⁰_{X/k}`, by AlgebraicModuliForArithmeticGeometryPartII §§2.1–2.2, GroupSchemesOverABase
    §4.6, ComplexComparisonPartII §C3.2f.1 and AlgebraicModuliForArithmeticGeometry §7.6.1a, with A1.
  - Locator: OAI26lib, PicardSchemes/RepSpec.lean (class `Picard`). Its closed term,
    Assembly/BirchSwinnertonDyer.lean (`PicCore.Picard.functionBSD`), takes the library's terms for fpqc
    descent, Weil restriction and (R₀); this is recorded, not used.
- **§4: the tangent space.** For every variety `X` over `k` with rational point `x` and every `D`
  representing `(X, x)` with family `P`, there is a `k`-linear isomorphism `Lie(D) ≅ H¹(X, O_X)`. Here
  `Lie(D)` is the `k[ε]`-points of `D` over the origin. For `u, g` as in §2 (c) (iii) it carries `Lie(g)`
  to `u^*`.
  - Route: the units sequence on `X[ε]`, through SchemeAndStackFoundations §§2.3 and 2.11 and
    JacobianChallenge §A.1. For proper `X` this is the case `X ⊂ X[ε]` of AlgebraicModuliForArithmeticGeometry
    §7.3 and KLE05 Theorem 5.11 (p. 42).
  - Locator: OAI26lib, PicardSchemes/TanSpec.lean (class `Tangent`, which records only the equality of
    dimensions) and Tangent.lean.
- **§5: degree-zero classes on a pointed curve.** Let `X` be smooth, proper and geometrically connected
  of dimension one over `k` with `x ∈ X(k)`, and let `D`, proper and geometrically connected, represent
  `(X, x)` with family `P`.
  - (a) The image of the evaluation `D(i) → Pic X′` is the degree-zero classes.
  - (b) An additive, `σ`-equivariant left inverse `Pic X′ → D(i)` exists.
  - (c) Over an algebraically closed `k`, every degree-zero class on a smooth projective connected curve
    is divisible by every `n` invertible in `k`.
  - Locator: OAI26lib, PicardSchemes/Degree.lean for (a)–(b) and DegreeSpec.lean (class
    `DegreeDivisible`) for (c).
- **§6.**
  - (a) A proper, geometrically connected commutative group scheme `D` over `k` has a homomorphism
    `q : D → Q` onto an abelian variety that is finite, flat, surjective and universally injective, and
    `D` is projective over `k`.
  - (b) For proper, geometrically connected commutative `D, A` (smoothness not asked) and a finite
    homomorphism `f : D → A`, there are `n ≠ 0` and `r : A → D` with `r ∘ f = n·1_D`.
  - Sources: BRI16 Proposition 2.9.2 (p. 26) and Theorem 5.2.2 (p. 44), with A2.
  - Locator: OAI26lib, PicardSchemes/Projective.lean, ReducedImage.lean, Project.lean;
    AbelianVarieties/DualSpec, IsogenySpec.
- **§7: a pointed curve section with finite restriction.** Take `k` infinite as filed; G1 removes this.
  Let `X` be projective, smooth and geometrically connected with `x ∈ X(k)`, and let `D`, proper,
  represent `(X, x)`. There are:
  - `C` projective, smooth and geometrically connected of dimension one, with `y ∈ C(k)`;
  - `u : C → X` with `u(y) = x`;
  - `E` projective and geometrically connected, representing `(C, y)` with family `Q`;
  - a finite homomorphism `g : D → E` compatible with `u`.

  Route: A3 with §§2–4. Locator: OAI26lib, PicardSchemes/BertiniSpec.lean (class `Bertini`) and
  Bertini.lean.
- **§8: the point-level classes.**
  - **(a) Jacobian retracts; Part III's input.** For every infinite field `k` and every abelian variety
    `A` over `k`, there are `C` projective, smooth and geometrically connected of dimension one with a
    rational point, and `n ≠ 0`, with the following property. For every field `K`, `K`-point `i` of
    `Spec k` and base change `C′`, there are additive maps `f : A(i) → Pic C′` and
    `g : Pic C′ → A(i)`, both `σ`-equivariant, with `g ∘ f = n`. `C` and `n` do not depend on `K`.
    Locator: OAI26lib, PicardSchemes/ProjectSpec.lean (class `JacobianRetract`); closed term
    Assembly/BirchSwinnertonDyer.lean (`PicCore.JacobianRetract.functionBSD`, from the classes
    `Picard`, `DualTheory` and `IsogenyTheory`). Compare OAI26TCD Proposition 13.2 and its proof
    (pp. 62–63).
  - **(b) Torsion and the Picard variety.** For every field `k` and every `X` projective, smooth and
    geometrically connected with a rational point, there is an abelian variety `A` over `k` with the
    following property. Over every algebraically closed `K`, there are an injective additive
    `σ`-equivariant `A(i) → Pic X′` and `n ≠ 0` with `n·L` in its image for every torsion `L`.
    Route: §§3, 6 (a); AlgebraicModuliForArithmeticGeometryPartII §2.5; GroupSchemesOverABase §4.8.
    Locator: ProjectSpec.lean (class `PicVar`).
  - **(c) The projector.** The class `PicProjector` of ProjectSpec.lean: for infinite `k`, a pointed
    curve `u : (C, p) → (X, x)` and, over every algebraically closed `K`, an additive equivariant
    `Pic C′ → Pic X′` sending `u′^*L` to `n·L` for torsion `L`. The library's assembly file has no
    closed term for it.
- **A1 (filed Addition 1, to AlgebraicModuliForArithmeticGeometryPartII Layer 2 at §2.5).** Let `X` be
  proper over `k` with `H⁰(X, O_X) = k`, `G = Pic_{X/k}` and `G⁰` its identity component.
  - (i) If `X` is smooth, `G⁰` is proper.
  - (ii) If `k` is algebraically closed, `L ∈ G⁰(k)` iff some connected `T` of finite type carries a
    class with fibres `L` and `O_X` at two rational points.
  - Sources: KLE05 Theorem 5.4 (p. 37), Remark 5.6 and Exercise 5.7 (p. 39), Definition 5.9 and
    Proposition 5.10 (pp. 41–42). Kleiman's Proposition 5.10 uses chains of families, as
    JacobianChallengePartII §4.1 does. The one-family form is the filed route: take the universal
    class over `G⁰`, which is connected (GroupSchemesOverABase §4.6).
- **A2 (filed Addition 2, to GroupSchemesOverABase Layer 4 at §4.5).** Let `k` have characteristic
  `p > 0` and `G` be of finite type over `k`.
  - (i) For `n ≫ 0`, the image of the `n`-fold relative Frobenius is a smooth closed subgroup.
    GeometricSatakeAndFusion §4.9 has only algebraically closed `k`.
  - (ii) If `G` is proper and geometrically connected, that image `Q` is an abelian variety,
    `G → Q` is finite, flat, surjective and universally injective, and `G` is projective.
  - Sources: BRI16 Lemma 2.9.1 and Proposition 2.9.2 (p. 26) and Theorem 5.2.2 with its proof
    (pp. 44–45).
- **A3 (filed Addition 3 (p), (a), (b)).** Let `k` be infinite and `X` smooth, projective and
  geometrically connected with `x ∈ X(k)`.
  - (p) For `L` very ample and `n ≥ 2`, consider the span of the products of sections of `L` vanishing at
    `x` with sections of `L^(n−1)`. For `s` in a dense open of that span, the zero scheme is smooth of
    pure dimension `dim X − 1` and contains `x`. This clause goes to SchemeAndStackFoundations §4.13.
  - (a) There is a smooth, projective, geometrically connected curve `C` through `x`, cut by successive
    hypersurface sections of `L^n` for all `n ≥ n₀`, with `H¹(X, O_X) → H¹(C, O_C)` injective.
  - (b) `Pic⁰_{X/k} → Pic⁰_{C/k}` is finite.
  - Home. The filing puts (a)–(b) after `JacobianIsogenyFactor` in NeronModelsAndSemistableAbelianVarieties
    §3.10, a section on semistable reduction. The natural home is JacobianChallenge Layer E, after
    Part I's §E.8, whose route is the same Bertini and Serre-vanishing argument for `X = A^∨`. The
    design decides and says why.
  - Clause (c) is not added (Scope).
- **G1 (generality: every field).** §§7, 8 (a) and 8 (c) and A3 hold without the hypothesis that `k` is
  infinite.
  - Over a finite field, POO04 Theorem 1.2 (p. 2) gives smooth hypersurface sections through `x`, smooth
    at `x`, for every large degree: the Taylor condition at `x` prescribes vanishing with nonzero
    differential. The positive density of such sections replaces the dense open of A3 (p).
  - For §8 (a), POO04 Corollary 3.4 (p. 10) and Theorem 3.7 (p. 11), with `0` added to the finite set of
    points the curve must contain, give a curve `Y ⊂ A` through `0` with `Jac(Y) = Alb Y → A` surjective.
    AbelianSchemesAndArithmeticModuli §A6.5 and quasi-inverses then give the retraction.
  - GAB01 (uncertified) proves the embedding of every abelian variety over every field into a Jacobian
    (POO04, Remark 2 after Theorem 3.7, p. 11).
  - The filed statements stay final targets as filed.
- **G2 (generality: geometrically normal varieties).** A1 (i) holds for `X` proper and geometrically
  normal (KLE05 Theorem 5.4 and Remark 5.6). Then §3 and §8 (b) hold for `X` proper, geometrically normal
  and geometrically connected with a rational point: `D = Pic⁰_{X/k}` is proper, hence projective by
  §6 (a).
  - Route for the normal case: KLE05's (Chevalley's theorem, GroupSchemesOverABase §4.2, and constancy of
    maps from `𝔾_m` to the reduced Picard variety on the normal `X × T`). The filed route through a
    regular `X_V` needs smoothness.
  - The filed smooth projective statements stay final targets.
- **§9 (comparison, no target).** Against OAI26TCD §13.1, Lemma 13.1 (p. 62) and Proposition 13.2 with
  its proof (pp. 62–63), filed differences (1)–(6) apply: one hypersurface section at a time against a
  complete intersection; a finite homomorphism against a closed immersion; a retraction up to an integer
  on points over every field against Mordell–Weil control; every infinite field against a global
  function field; Pic⁰, duals and tangent spaces proved along the library's own routes; Lemma 13.1 and Ш
  are Part III's. Cite the PDF numbers only.

## Suppliers

All on content main unless stated.

- **DivisorClassesOnSurfacesOverFiniteFields (Part I).** Board design #40552, under review, last repaired
  in FIX-DESIGN~9:
  - §10.1 (atlases, lines, projective morphisms, Picard and Kummer packages) and §10.2;
  - §10.4 (`0`-families, `Dual(D, L)`) for the comparison of §2;
  - §§10.6–10.7 for context and records only;
  - its planned addition JacobianChallenge §E.8 (abelian varieties in Jacobians of curves, infinite
    field) for §8 (a).
- **AlgebraicModuliForArithmeticGeometry:**
  - §1.4 (`amplePowersAndFixedTwists`, for A2 (ii));
  - §7.3 (`picard_infinitesimal_lifting`, for §4 and A3 (b));
  - §7.6.1a (`sectionPicardSplit`, for §§2–3);
  - §7.9 (`spaceSectionComponentCriterion`, through ComplexComparisonPartII §C3.2f.2).
- **AlgebraicModuliForArithmeticGeometryPartII** §§2.1, 2.2, 2.5. A1 is added to its Layer 2.
- **ComplexComparisonPartII** §§C3.2e, C3.2f.1, C3.2f.2.
- **GroupSchemesOverABase:**
  - §§4.1 (quotients) and 4.5 (`smooth_of_charZero`; A2 is added here);
  - §4.2 (Chevalley's theorem, for G2);
  - §4.6 (identity component) and §4.8 (component group).
- **GeometricSatakeAndFusion** §4.9 (Frobenius images over an algebraically closed field, compared in A2).
- **JacobianChallenge** §§A.1, A.3, D.4–D.8, E.1–E.4, E.7, and §E.8 once Part I has added it. A3 may be
  placed in its Layer E.
- **JacobianChallengePartII** §4.1 (chains of families).
- **AbelianSchemesAndArithmeticModuli** §§A3.1, A6.3, A6.5; §A6.30 (Weil restriction) only in the record
  of §3.
- **SchemeAndStackFoundations:**
  - §§0.11, 0.23, 0.29, 2.3, 2.6, 2.11, 2.20, 3.4, 4.6, 4.12, 4.13 (A3 (p) is added here);
  - §1.1 only in records;
  - §4.27, which TwistedBundlesAndHermitianPencilsPartII adds (PR #7915, draft). That pull request must
    merge first, or the design cites the connectedness statement at its own home.
- **NeronModelsAndSemistableAbelianVarieties** §3.10 (`JacobianIsogenyFactor`; the filed home of A3).
- **FunctorOfPoints** §6.2 (valuative criterion, for A1 (i)).
- **ModularCurves** §§0.2, 0.10 (finite flat group schemes, quotients; quasi-inverses of isogenies).
- **PurityForFlatCohomology** §7.4 (regular local rings are factorial, for A1 (i)).
- **Mathlib:** `AlgebraicGeometry.smooth_of_grpObj`, `UniversallyClosed.of_comp_surjective`,
  `IsFinite.of_isProper_of_locallyQuasiFinite`, `isCommMonObj_of_isProper_of_geometricallyIntegral`,
  over-categories and Yoneda.
- **Tau Ceti:**
  - `TauCeti.AlgebraicGeometry.LineBundleClass`, `rigidifiedPicardFunctor`, `picardScheme`,
    `relativePicardDegreeZeroSubfunctor`;
  - `TauCeti.AlgebraicGeometry.AbelianVariety` with its `TangentSpace`;
  - `IsRegular.of_smooth`;
  - the cohomology of modules under `TauCeti/AlgebraicGeometry/Cohomology`.

Merge order: after Part I (which is not yet in the merge order) and after
TwistedBundlesAndHermitianPencilsPartII if SSF §4.27 is cited; before Part III.

## Consumers

- **DivisorClassesOnSurfacesOverFiniteFieldsPartIII** (target #41545). It takes §8 (a) as the Jacobian
  retract in its route to the finiteness of one primary part of Ш, which proves the class behind Part I
  §10.7 (b).
- **Likely later consumers of A1 and §4.** These are roadmaps that now cite Kleiman's Theorems 5.4 and
  5.11 as facts without an owner: NeronModelsAndSemistableAbelianVarietiesPartII §6.4 (projective `Pic⁰`
  of a smooth surface) and EllipticSurfacesAndUniruledness §1.5. Roadmaps that need the Picard variety of
  a smooth projective variety, or a Jacobian dominating an abelian variety over a finite field (G1), may
  also consume this part.

## Sources

| Key | Work | Where read | Licence class | Used for |
|---|---|---|---|---|
| OAI26TCD | OpenAI, *The Tate conjecture for divisors in positive characteristic*, Dec 19, 2026 edition | github.com/openai/math at 25d68c0, paper.pdf | author-page (Apache-2.0) | §13.1, Lemma 13.1 (p. 62), Proposition 13.2 and proof (pp. 62–63): §§8–9 |
| OAI26lib | OpenAI, formal library, folder lean/OAI | github.com/openai/math at 25d68c0 | author-page (Apache-2.0) | locators of §§2–8 (PicardSchemes, AbelianVarieties, Assembly) |
| KLE05 | S. L. Kleiman, *The Picard scheme* (FGA Explained, 2005) | arXiv:math/0504020v1 | open-repository | Theorem 5.4 (p. 37), Remark 5.6, Exercise 5.7 (p. 39), Definition 5.9, Proposition 5.10 (pp. 41–42), Theorem 5.11 (p. 42): A1, §4, G2 |
| BRI16 | M. Brion, *Some structure theorems for algebraic groups* | arXiv:1509.03059v3 | open-repository | Lemma 2.9.1, Proposition 2.9.2 (p. 26), Theorem 5.2.2 and proof (pp. 44–45): A2, §6 |
| POO04 | B. Poonen, *Bertini theorems over finite fields*, Ann. of Math. 160 (2004) | arXiv:math/0204002v1 | open-repository | Theorem 1.2 (p. 2), Corollary 3.4 (p. 10), Theorem 3.7 and Remarks (p. 11): G1 |
| GAB01 | O. Gabber, *On space filling curves and Albanese varieties*, GAFA 11 (2001) | doi:10.1007/s00039-001-8228-2 (paywalled) | uncertified | Corollary 1.6, Proposition 2.4 (as cited in POO04): G1 |

All are recorded in `packages/DivisorClassesOnSurfacesOverFiniteFieldsPartII/sources.toml`. Nothing
is requested: no `needs-references.toml` is written.

- The roadmaps of the tree are cited by section, not as sources.
- The filing's citations of `build/main.tex` by line are replaced by the PDF's printed numbers.
- Standard facts used in routes are owned by the cited roadmaps with their own sources: Serre vanishing
  and duality, Bertini over an infinite field, quotients by finite flat subgroups, Poincaré reducibility.

## Risks

- **Part I is not merged.** Its design (#40552) is under review: REV-DESIGN~8 asked for changes in
  Layer 3 (§§3.2, 3.3), FIX-DESIGN~9 repaired them, and the ninth review is under way. No open pull
  request changes JacobianChallenge, so §E.8 is still the next free id there.
  - The ids §§10.1, 10.2, 10.4 and 10.6–10.7 and the planned JacobianChallenge §E.8 may still move.
  - The design must re-read Part I's head before citing it, and cite §E.8 only as Part I's addition.
- **Supplier pull request.** SchemeAndStackFoundations §4.27 exists only in
  TwistedBundlesAndHermitianPencilsPartII's draft PR #7915. If it has not merged when the design is
  written, cite the connectedness statement at its home and name the PR for the maintainers.
- **Three additions to roadmaps on main** (AlgebraicModuliForArithmeticGeometryPartII,
  GroupSchemesOverABase, SchemeAndStackFoundations, and JacobianChallenge or
  NeronModelsAndSemistableAbelianVarieties for A3).
  - They must be written in each supplier's form.
  - Their owners may prefer other places. A1 (i) in particular is Kleiman's Theorem 5.4, which two
    roadmaps on main cite without an owner.
- **A second owner of "abelian varieties in Jacobians".** It is avoided only if the design drops filed
  Addition 3 (c) and cites Part I's §E.8 and NeronModelsAndSemistableAbelianVarieties §3.10.
- **The library's objects against the tree's.**
  - The filed statements describe the formal library's own line classes, cohomology and degree. Their
    identification with the tree's objects is not proved anywhere: filed §1 (b)–(c) say so.
  - `Suggested.lean` must state the headlines on Tau Ceti's carriers (`rigidifiedPicardFunctor`,
    `picardScheme`, `LineBundleClass`, module cohomology, `AbelianVariety`). The library's forms are a
    comparison only.
  - A headline in terms of the library's objects cannot be stated against the pins.
- **Lean shapes.**
  - The library states §§3, 4, 5 (c) and 8 as classes (`Picard`, `Tangent`, `DegreeDivisible`,
    `PicVar`, `JacobianRetract`, `PicProjector`). `Suggested.lean` states them as theorems with
    `sorry`, not as classes or instance arguments.
  - The representing predicate quantifies over all `k`-schemes `T`. It must be stated on Mathlib's
    `Over (Spec k)`, in the universe of the carriers.
- **Hypotheses that must not enter.** The library's term for §3 passes through its terms for fpqc
  descent, Weil restriction and (R₀). The routes here must not use them: (R₀) has no proof outside the
  library (Part I §10.6).
- **Sources.** GAB01 is paywalled and cited only by the locators POO04 gives for it. G1 rests on POO04,
  which is open. No other text is missing.
