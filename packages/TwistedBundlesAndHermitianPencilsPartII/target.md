Verdict: part-ii
Name: TwistedBundlesAndHermitianPencilsPartII
Base: TwistedBundlesAndHermitianPencils
Owner: none

## Scope

This is Part II of the five-part series TwistedBundlesAndHermitianPencils. The parts are:

- Part I: accepted board package (head `c5bbbd0`), merge order 307;
- Part II: this target, board issue #40708;
- Parts III, IV and V: filed as #40712, #40792 and #40793, all still available on the board.

Part II states the surface geometry on which the collection's geometric deformation statement rests.
Part III proves that statement. The source is OAI26lib, the formal library that accompanies the
manuscript OAI26TCD. Part II continues the series in its own direction, as a supplier of Part III.
From Part I it takes only the Kummer sequence, root data, injectivity at the generic point and
relative classes.

**Part II owns** the following. Section ids are this triage's proposal (D2); the filed numbers stay
valid as aliases.

- **Layer 1, covers of the plane** (filed §§7–8).
  - Covers of degree d over a scheme. A cover is finite locally free of constant rank d (D3).
  - Books of degree d for a line bundle L: monic polynomials T^d + Σ_{i<d} a_i T^i with
    a_i ∈ Γ(S, L^{⊗(d−i)}). Their algebra: pullback, P + (Q − R), products of linear books, and
    scaling by a section of a second line bundle.
  - Spectral covers of a book, defined by their universal property, together with the facts used
    about them: existence, rank d, base change, the characteristic polynomial, and the local
    isomorphism criterion. These facts are applied from the supplier addition to
    AlgebraicVectorBundles (D7).
  - The plane ℙ²_S with its flag, its sides Y and W, and its corners c_Y and c_W.
  - The flag of a cover of the plane.
  - Sheets and spectral sheets.
- **Layer 2, positioning** (filed §§9–11).
  - The degree of a very ample line bundle on a surface, adjusted by at most four point blow-ups.
  - The projection of a surface to ℙ² by three sections in normal-crossing position, a section that
    separates the corner points, and the integrality of D.
  - The positioning theorem: every surface is birational to a sheet of every large degree, in
    particular of degree p^e + 1.
  - The projected spectral sheet.
- **Layer 3, families and the pencil** (filed §§12–13).
  - Gauges, bases and places.
  - Families of sheets over a base; sheets attached to and contained in a family. The panel
    (RankGapsOnThickCrosses §1.2) that a family puts on an attached sheet.
  - The painting construction, with its explicit marks and ink.
  - The pencil over ℙ¹_k that joins two spectral sheets.
- **Layer 4, the endpoint surface** (filed §§14–16).
  - The endpoint book F_d = T^d − x^d + y^d − (−w)^d and its spectral cover, the surface
    T^d = x^d − y^d + (−w)^d in ℙ³.
  - Smoothness and integrality of the surface and of its curve D for d invertible; split corners.
  - The explicit factorisation, for d = q + 1, of every point of the chart y + w = 1, after the q-th
    power Frobenius, through a morphism from 𝔸²_k.
  - The Chern-class statement: H²(X, μ_n) = c₁(Pic X) and H²(X, 𝔾_m)[n] = 0.
  - The digit lemma, the lattice at ℓ, and the endpoint specification with its instance.

**Comparison paragraphs.** These are prose and carry no targets:

- against OAI26TCD §8 (pp. 40–45), Lemma 10.3 (p. 49) and Remark 10.4 (p. 50), item by item, as
  filed in "The manuscript";
- against K3Surfaces §0.2, sub-target (i) (a unirational K3 surface has Picard number 22) and its
  Layer 0 Examples, and against EllipticSurfacesAndUniruledness §1.5 (unirational Fermat surfaces),
  for §§14–15;
- the relation to Part III, and to the manuscript's Theorem 3.11 (p. 21), as filed.

**Boundaries.** Part II does not own the following.

- *General theory of spectral covers.* Let L be a line bundle on S and P a book. Part II does not own:
  - the zero scheme X_P of P(t) in the total space V(L) of L, its functor of points, its base change,
    and its being finite locally free of rank d;
  - the characteristic polynomial of multiplication by a section on a finite locally free algebra;
  - the criterion: a morphism between two finite locally free S-schemes of the same rank is an
    isomorphism near s once d points over s separate the values of a section.

  These are an addition to AlgebraicVectorBundles after §4.2 (D7). Part II's §1.1 applies them with
  the case it uses written out and proves none of them again. Tau Ceti already has the total space
  with its functor of points (`AlgebraicGeometry.FiniteLocallyFreeSheaf`, `totalSpace`,
  `totalSpaceHomIso`).
- *The classical inputs written as supplier additions* (D7). For each, the design first checks that
  the supplier does not already state it.
  - Connectedness of the zero scheme of a regular section of an ample line bundle (StacksVarieties
    Lemma 0FD9), added to SchemeAndStackFoundations §4.13.
  - The embedding of a blow-up by generators of its centre twisted by a line bundle, and the
    smoothness and exceptional divisor of the blow-up of a smooth scheme at a rational point, added
    to SchemeAndStackFoundations §4.11. The check covers NeronModelsAndSemistableAbelianVarietiesPartII
    §4.0, StableReduction §4.1 and Tau Ceti's `Blowup` modules.
  - Finiteness of a morphism of proper schemes along which an ample line bundle pulls back to an
    ample one, added to StableReduction §2.5.
  - Veronese powers and Segre composites of relatively very ample line bundles, added to
    AlgebraicModuliForArithmeticGeometry §1.4. Its proof sketch of `amplePowersAndFixedTwists`
    already uses the Segre construction.
- *Flags.* Flags, D_m, lying over a base in degree d, split flags, panels and the presentation by
  families of germs belong to RankGapsOnThickCrosses §§1.1, 1.2 and 1.5 and its Conventions (ii).
- *Part I's material.* Kummer theory at finite level and in the limit, root data, injectivity of
  H²(−, 𝔾_m) at the generic point, and pairs with relative classes belong to Part I §§1.1–1.3, 3.1
  and 4.3 and its Conventions (iii).
- *The later parts.* Part III owns the transport of relative classes, dilatations, travel,
  deformation data and the geometric deformation statement. Part IV owns codes at marked points.
  Part V owns the instance of the exclusion statement.
- *Not stated anywhere.* Lines on the endpoint surface, its Picard lattice and the Frobenius action
  on it are used nowhere and stated nowhere.

**Decisions of this triage.** The design follows them.

- **D1. Verdict: part-ii, with no merge.**
  - Parts III–V are consumers and plan none of these objects. Part III cites filed §§7, 8, 10(d), 11,
    12(b)–(e), 13(d), 16(b) and 16(d)–(e). Part V cites §16. Part IV cites no section of Part II.
  - RankGapsOnThickCrosses is a supplier. Its README already lists this roadmap as a consumer of its
    §§1.1–1.2 and Convention (ii).
  - DivisorClassesOnSurfacesOverFiniteFields appears in prose only, and only for J7 (D8).
  - No other open target or design shares objects with this one. Several share suppliers only:
    RankGapsOnThickCrossesPartII, RankTestsAndBlockApproximationPartII and
    PlanarPricesInPositiveCharacteristic.
- **D2. Numbering.** Use the layered ids §k.n and freeze an alias table, so that the filed citations
  of Parts III and V resolve:

  | Filed | Here |
  |---|---|
  | §7(a)–(d) | §1.1(a)–(d) |
  | §8 | §1.2 |
  | §9 | §2.1 |
  | §10 | §2.2 |
  | §11 | §2.3 |
  | §12 | §3.1 |
  | §13 | §3.2 |
  | §14 | §4.1 |
  | §15 | §4.2 |
  | §16 | §4.3 |

  - The clause letters and roman numerals are kept.
  - Conventions say that "Part II §n(x)" with 7 ≤ n ≤ 16 means filed section n, clause (x). This cannot
    clash with the letter form "§k(x) = §k.n" that Part I and RankGapsOnThickCrosses use, because
    Part II has only four layers.
  - New ids go only after these.
- **D3. Generality.** Each general form is a final target beside the filed one. Each filed form stays,
  as a corollary or a Check.
  - **§1.1(a), covers.** A cover of degree d is a finite locally free morphism of constant rank d.
    - The filed definition is: finite, flat, of rank d at every point.
    - If the design proves, citing commutative algebra, that a finite flat module with locally
      constant fibre rank is finite projective, the two definitions agree. Then §1.1(d)(iv) loses its
      finite-presentation hypothesis.
    - Otherwise both definitions stay, and the comparison over a locally noetherian base is a Check.
  - **§1.1(d)(v), local isomorphism.** State it over every base S.
    - Nakayama's lemma, together with the fact that a surjection between locally free modules of the
      same finite rank is an isomorphism, removes "S locally noetherian".
    - Values of a section of L at points over s are read after choosing a generator of L at s.
      Whether they are distinct does not depend on that choice.
  - **§1.2, sheets.** State the statement over every scheme S. For a cover p : X → ℙ²_S of degree
    d ≥ 2:
    - π∘p is proper and flat, and p^*H is π∘p-ample;
    - the flag of p lies over π∘p in degree d (RankGapsOnThickCrosses §1.2);
    - D_X → S × ℙ¹ is a cover of degree d, the base change of p along {x = 0};
    - every corner fibre is a cover of degree d of S.

    Part III takes it in this generality (its Conventions (iii)). The case S = Spec k, with
    X projective and dim X = 2, is the filed statement.
  - **§2.2(a)** holds over every infinite field, as the Lean proves it.
  - **§2.2(c)** holds over every field. Let p : X → ℙ²_k be a cover of degree d ≥ 1 with X
    connected. Then D_X is connected, and it is integral if it is normal (for instance smooth).
    - The proof is StacksVarieties Lemma 0FD9 applied to the regular section p^*x of the ample p^*H,
      after which a connected normal noetherian scheme is integral.
    - The depth hypothesis of 0FD9 holds automatically: p is flat with 0-dimensional fibres over the
      regular surface ℙ²_k, so depth O_{X,x} = 2 at every closed point.
    - The filed case (k algebraically closed, X integral, X and D_X smooth) is a corollary.
  - **§4.2, Chern classes.** The route proves a general statement. Assume:
    - X is a noetherian integral regular scheme with generic point η : Spec K → X;
    - n is invertible on X and ζ is a root datum of order n;
    - for some e ≥ 0, η∘F^e factors through a scheme Y with H²(Y, ℤ/n) = 0, where F is absolute
      Frobenius in characteristic p > 0 and e = 0 otherwise.

    Then every class of H²(X, ℤ/n) is, through ζ, c₁ of a line bundle, and H²(X, 𝔾_m)[n] = 0. Y = 𝔸²_k
    over an algebraically closed k is allowed by LefschetzPencilsAndVanishingCycles §2.5. The endpoint
    surface, through §4.1(d), is the filed case.
  - **§2.1** may be stated over every field at k-rational points if the blow-up numbers are available
    there. NeronModelsAndSemistableAbelianVarietiesPartII §4.0 states them over algebraically closed
    fields, so this generalisation is optional.
  - **§4.1(b)** already holds over every field with d invertible. **§4.3(a)** is already general.
  - **§4.3(c)** keeps "k algebraic over a finite field". Degree-0 classes on D must be torsion
    (AlgebraicModuliForArithmeticGeometryPartII §2.12(b)), and this fails over larger fields.
- **D4. Line bundles are invertible sheaves, not families of germs.**
  - The filed Conventions (i) state everything in the Lean's presentation by families of germs. This
    roadmap states everything with invertible sheaves, as RankGapsOnThickCrosses Convention (ii)
    requires, and asserts relations through specified isomorphisms. RankGapsOnThickCrosses §1.5 is
    cited once, in a comparison paragraph, for the Lean's form.
  - **Corner values.** They are read in the trivialisation of H at the corners given by z = y + w,
    which takes the value 1 there.
  - **Books.** The coefficients of a book are sections a_i ∈ Γ(S, L^{⊗(d−i)}), not "functions in L".
  - **Corner roots.** The corner roots of a family are sections of N, through c_b^*H ≅ O_S given
    by z.
  - **Gauges.** A gauge is a pair (L, t) of a line bundle and a section, up to isomorphism.
    - Its good locus is the open set where t generates L.
    - The filed normalisation "t(s) = 1 where t(s) is a unit" is the germ form of the canonical
      trivialisation o^*L ≅ O given by o^*t on the good locus.
  - **Marks of a family.** They are sections of (π∘p)^*L_g over the open set U_z where z generates.
  - **Lines trivial on D.** The filed "L_i|_D = O_D" (§4.3(b)) becomes a line bundle with a
    trivialisation along D, or with a class in the kernel of restriction, whichever Part III's
    relative classes need. The design says which.
  - Schemes are not restricted to universe 0, except where `Suggested.lean` chooses a universe.
- **D5. The filed T2 outlines become routes.**
  - The filed status words "T2" and "proved in the collection's Lean development" are not routes. Each
    filed T2 statement gets a complete mathematical route from its suppliers and the additions of D7:
    - §1.1(d)(i), (ii), (iv) and (v);
    - §1.2;
    - §2.1(a);
    - §2.2(a), (c) and (d).
  - These are classical: Bertini, miracle flatness, blow-ups at points, Cayley–Hamilton and
    Nakayama. The Lean's order is not the plan.
  - The filed T1 routes have been checked and are correct as filed:
    - the identity (X + cb + b)^(q+1) − (X + cb)^(q+1) = X^q·b + X·b^q for c^q + c = −1;
    - the two-case solution of v^q + v + DU = 0;
    - the four-squares count of §2.1(b), with (a + b + c + e)² < m² because m > 8h;
    - the induction on digits in §4.3(a);
    - the mark formula of §3.2(c) and its d = 2 Check.
- **D6. Classical inputs are theorems, never hypotheses.** The filed Conventions (iii) list five
  results that the Lean takes as classes. Each is a cited supplier theorem:
  - existence of spectral covers: the AlgebraicVectorBundles addition;
  - connectedness of ample divisors: the SchemeAndStackFoundations §4.13 addition;
  - Brauer injectivity at the generic point: Part I §3.1;
  - homotopy invariance: LefschetzPencilsAndVanishingCycles §2.5;
  - finiteness of étale cohomology: EtaleCohomologyFoundations §F.3.

  This is Part I Convention (iv). The Lean's class form is named only in comparison paragraphs.
- **D7. Supplier additions.**
  - The additions are those of the Boundaries paragraph. All five suppliers are on main.
  - The additions are planned in this design and never withdrawn once filed.
  - Each addition is stated in its general form, in the words of its supplier's layer. For example,
    connectedness is stated with depth ≥ 2 at closed points, as in StacksVarieties Lemma 0FD9.
  - On a package's Needs lines an id added through additions.json does not resolve. There the design
    cites "<Supplier> Layer N (<title>)", and exact § ids everywhere else.
- **D8. Citations.**
  - **OAI26lib** is cited by file and declaration name, never by line. **OAI26TCD** is cited by
    printed number and page, never by a line of build/main.tex. The pages are:
    - §8, pp. 40–45;
    - Definition 8.1 and display (8.1), p. 40;
    - Definition 8.2 and Proposition 8.3, p. 41;
    - Lemma 8.4, p. 42;
    - Lemma 8.5, p. 44;
    - Lemma 10.3, p. 49;
    - Remark 10.4, p. 50;
    - Theorem 3.11, p. 21.
  - Library identifiers appear only in Locator lines.
  - **DivisorClassesOnSurfacesOverFiniteFields** is not in the merge order and is not a supplier. The
    closing paragraph names it in prose only, for its input J7, the manuscript's Theorem 3.11 (p. 21).
    - Use the id J7 has in that roadmap's design when Part II is written. Part I's triage records it
      as §8.4; this triage did not check that.
    - Otherwise cite the manuscript's number alone.
    - The filed DCS ids §1(a) and §7 are not used.
  - **Part I** is cited by its package ids:
    - Conventions (iii);
    - §1.1, for the filed §1(a);
    - §§1.2–1.3, for the filed §1(b)–(c);
    - §3.1, for the filed §3(a);
    - §4.3, for the filed §4(c).

    The filed letters resolve through Part I's own convention.
  - **RankGapsOnThickCrosses** is cited by §§1.1, 1.2 and 1.5 and Convention (ii).

## Final targets

Notation: S is a scheme, k a field, ℙ²_S = S × ℙ² with coordinates x, y, w, structure map π and
H = O(1), and z = y + w.

- Sides and corners:
  - The sides are Y and W, with axes y and w.
  - The corners are c_Y = (0 : 0 : 1) and c_W = (0 : 1 : 0).
  - Corner values are read through z = 1.
- For p : X → ℙ²_S, the flag of p is the pullback of the coordinate flag (RankGapsOnThickCrosses
  §1.1), and D_X = {p^*x = 0}.
- Every Locator below is a file of OAI26lib under
  lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SurfaceDeformation, with declaration names.

**Layer 1.**

- **1.1 (filed §7) Covers, books, spectral covers.**
  - (a)–(c) The definitions, as in Scope and D3–D4.
  - (d)(i) Every book of degree d has a spectral cover, and every spectral cover of a book of degree d
    is a cover of degree d.
  - (d)(ii) Spectral covers commute with base change.
  - (d)(iii) The algebra of books:
    - pullback;
    - P + (Q − R);
    - ∏(T − s_i);
    - scaling P^(s) by a section of a line bundle M, a book for L ⊗ M, with P^(1) = P and
      P^(0) = T^d;
    - scaling commutes with pullback.
  - (d)(iv) For a cover p of degree d and u ∈ Γ(X, p^*L), the characteristic polynomial of u is a book
    P of degree d with P(u) = 0.
  - (d)(v) The local isomorphism criterion, over every S (D3).
  - Status: (iii) is proved here; (i), (ii), (iv) and (v) are applied from the AlgebraicVectorBundles
    addition.
  - Locator: Cover.lean (IsCover); Book.lean (Book, Casts, Spectral); BookBasic.lean; BookAffine.lean
    and BookCover.lean (Casts.cover); Casts.lean (exists_pullback); CharpolyBook.lean (IsCover.book);
    Charpoly.lean (charpoly_book); LocalIso.lean (local_iso, iso_cover).
- **1.2 (filed §8) Sheets and the flag of a cover.**
  - The definition of a sheet and of a spectral sheet of degree d ≥ 2, as filed, with D4.
  - The statement over every S, as in D3. Over k it adds: X is projective with p^*H ample, and
    dim X = 2.
  - Locator: Sheet.lean (Sheet); Plane.lean (Plane, flag, line, corner); Projection.lean (proper,
    over, ample, projective, IsCover.dim_two, IsCover.dim_D).

**Layer 2.**

- **2.1 (filed §9).** Let k be algebraically closed.
  - (a) Let f : T → S be birational over k and H very ample on S. There are a point blow-up
    p : R → T and its exceptional line bundle E such that:
    - p^*f^*H ⊗ E^(−1) is very ample relative to p;
    - E·E = −1;
    - E·p^*M = 0 for every line bundle M on T.
  - (b) If H is very ample on a surface S with H·H > 0, then for every sufficiently large d there are
    a surface T, a birational f : T → S and a very ample A on T with A·A = d.
  - Locator: Surface.lean (Surface); Surgery.lean (IsoOpen, exceptional_numbers, step);
    VeryPoint.lean; Blowup.lean (graph, exceptional); Adjust.lean (adjust).
- **2.2 (filed §10).**
  - (a) Let k be infinite (D3), S a surface over k and L very ample on S. Then there is p : S → ℙ²_k
    such that:
    - p is a cover of degree L·L > 0;
    - p^*H ≅ L;
    - D_S is smooth;
    - the corner fibres are étale.
  - (b) Let k be algebraically closed and p : X → ℙ²_k a cover of degree d with p^*H very ample and
    étale corner fibres. Then there are a section u of p^*H and injective corner values a_b. The
    values a_(b,i) are taken by u at k-points over c_b.
  - (c) The general form of D3: over every field, D_X is connected for a connected cover, and
    integral if it is also normal. The filed form is its corollary.
  - (d) **Positioning.** Let k be algebraically closed and S a surface over k. For every large d there
    are a sheet U of degree d and f : X_U → S, an isomorphism over a nonempty open, with X_U and D_U
    smooth. In particular, for every integer p ≥ 2 such a U exists with degree p^e + 1 for some
    e > 0.
  - Locator: Triple.lean (Surface.triple); TripleCover.lean (Surface.projection, IsCover.etale);
    Separate.lean (IsCover.separating); IntegralD.lean (IsCover.integral_D); Position.lean
    (Surface.position, position).
- **2.3 (filed §11) The projected spectral sheet.**
  - For every field k and sheet U of degree d, there are:
    - a spectral sheet A with book P = the characteristic polynomial of u_U and the corner values
      of U;
    - ν : X_U → X_A over ℙ²_k with ν^*u_A = u_U.
  - ν is an isomorphism over p_A⁻¹(V) for an open V ∋ c_b, for each side b.
  - X_A and D_A are integral.
  - Locator: Projected.lean (projected, iso_corner, integral_cover, integral_projected_D).

**Layer 3.**

- **3.1 (filed §12).** The definitions, with D4:
  - gauges, with good loci, products and pullbacks;
  - every section t of L gives a gauge with the good locus of t;
  - bases and places;
  - families of degree d over S;
  - sheets attached to and contained in a family.

  The statements (e)(i)–(iii), as filed:
  - an attached sheet with the pulled-back marks is a panel of degree d over k
    (RankGapsOnThickCrosses §1.2);
  - attachment passes along ν, and the flag pulls back;
  - over the good locus of the ink, base changes are proper with split flags of degree d.

  Locator: Gauge.lean (Gauge); Base.lean (Base, Place); Family.lean (Family, Attaches, Contains,
  Painted); Paint.lean (paints, panel, painted_bc).
- **3.2 (filed §13).**
  - (a)–(b) base(a), its corners, and the corners of a spectral sheet.
  - (c) **Painting.** A book on ℙ²_S whose corner restrictions have the given roots carries a family
    with the explicit ink δ and marks of the filing. This family contains every sheet that is a
    spectral cover of a fibre with matching roots.
  - (d) **Pencil.** Any two spectral sheets A and Z of degree d over k lie in one family over
    B = ℙ¹_k, at the places (1 : 0) and (0 : 1).
  - Locator: Interpolate.lean (base, base_corner, correction, interpolate); Ink.lean (delta, color,
    paint_family); Pencil.lean (pencil).

**Layer 4.**

- **4.1 (filed §14).**
  - (a) The endpoint book F_d and its models. The model surface is the hypersurface in ℙ³ and its
    curve D is a plane curve.
  - (b) If d ≠ 0 in k, X and D_X are smooth over k and geometrically integral. Route:
    SchemeAndStackFoundations §0.9a's certificate.
  - (c) Let k be algebraically closed, d ≥ 2 and d ≠ 0 in k. Then some endpoint model is a spectral
    sheet, with corner values the roots of T^d = (−1)^d on Y and of T^d = −1 on W.
  - (d) **Explicit parametrisation.** Let k be algebraically closed of characteristic p, q = p^e > 1,
    and K a field of characteristic p. Let s be a K-point of an endpoint model of degree q + 1 with
    z(s) = 1. Then s∘F^e = β∘Spec(γ) for some β : 𝔸²_k → X and some ring map γ.
  - Locator: HermitianSurfaces/Model.lean (Model, exists_model); HermitianSurfaces/Smooth.lean
    (smooth, smooth_D); HermitianSurfaces/Integral.lean (integral); HermitianSurfaces/Sheet.lean
    (sheet); HermitianSurfaces/Param.lean (Model.factor).
- **4.2 (filed §15) Chern classes.**
  - The general form of D3.
  - The filed form: let k be algebraically closed of characteristic p, n ≥ 1 invertible in k, and S
    a smooth spectral sheet of degree q + 1 with book F_(q+1). Then H²(X_S, μ_n) = c₁(Pic X_S) and
    H²(X_S, 𝔾_m)[n] = 0.
  - Locator: HermitianSurfaces/Chern.lean (c1).
- **4.3 (filed §16).**
  - (a) **The digit lemma**, as filed: a statement about abelian groups.
  - (b) The lattice at ℓ, using Part I §4.3 and the root data of Part I Conventions (iii).
  - (c) Let k be algebraic over a finite field. A sheet whose cohomology with μ_(ℓ^t) coefficients is
    finite, and whose classes in H² are Kummer classes of line bundles, has the lattice at ℓ.
  - (d) The endpoint specification, a definition, never asserted.
  - (e) **The endpoint specification holds.** Let k be algebraically closed and algebraic over 𝔽_p,
    and let e > 0. The endpoint model of degree p^e + 1 is a spectral sheet with X and D smooth and
    with the lattice at every ℓ ≠ p.
  - Locator: HermitianSurfaces/Digits.lean (lattice_digits); HermitianSpec.lean (Sheet.Lattice,
    Hermitian); HermitianSurfaces/Lattice.lean (lattice); HermitianSurfaces/Proof.lean (the
    instance).

**Acceptance test.** `Suggested.lean` should state, with `sorry`, at least:

- the digit lemma 4.3(a), which is pure algebra;
- the algebra of books 1.1(d)(iii), on Tau Ceti's invertible sheaves and their sections;
- 1.1(d)(i), through Tau Ceti's `totalSpace`;
- 4.1(b), the smoothness of the hypersurface;
- 4.1(d), if the plane and its charts can be stated.

The theorems on sheets, families and Chern classes (1.2, 2.x, 3.x, 4.2, 4.3(c)–(e)) need ℙ²_S with
its flag, intersection numbers on surfaces, and the Kummer c₁ on the small étale site. The design
states in the module docstring which of these the pins lack. Part I already found that the Kummer c₁
is missing.

## Suppliers

All the roadmaps below are on main at `c1c913c5` and their headings were checked, except the first
two, which are board packages.

- **TwistedBundlesAndHermitianPencils** (Part I; accepted package, merge order 307):
  - Conventions (iii);
  - §§1.1–1.3;
  - §3.1, with its flat-monomorphism API;
  - §4.3.
- **RankGapsOnThickCrosses** (package under review, merge order 169): Convention (ii), §§1.1, 1.2
  and 1.5.
- **AlgebraicVectorBundles** §§4.1–4.2, with addition D7.
- **SchemeAndStackFoundations**:
  - §0.3: relative Proj and closed immersions;
  - §0.9a: the hypersurface certificate;
  - §2.22;
  - §3.3: degrees on curves;
  - §4.11, with addition;
  - §4.13: `bertini_smoothness`, with addition;
  - §5.9: the intersection pairing on surfaces;
  - §5.11: Hermitian curves, in Checks, for comparison only.
- **StableReduction** §2.5, with addition, and §4.1.
- **ModularCurves** §0.9: miracle flatness and the local constancy of rank. Tau Ceti already proves
  flatness of quasi-finite maps from normal integral schemes of dimension at least 2 to ℙ², in
  ProjectiveSpectrum/ProjectivePlane.lean.
- **CyclotomicClassGroupsAndStickelberger** §4.3: the numerical intersection along a subscheme and
  the projection formula. The design reconciles its definition with SchemeAndStackFoundations §5.9's.
- **NeronModelsAndSemistableAbelianVarietiesPartII** §4.0: E² = −1, π^*D·E = 0, and pullback
  preserving intersection numbers.
- **AlgebraicModuliForArithmeticGeometry** §1.4, with addition.
- **AlgebraicModuliForArithmeticGeometryPartII** §1.7(i) and §2.12(b).
- **PurityForFlatCohomology** §§7.9(b) and 8.10, through Part I §3.1.
- **EtaleCohomologyFoundations** §F.3 and §F.10.2.
- **LefschetzPencilsAndVanishingCycles** §2.5: H^i(𝔸^m_k, F) = 0 for i > 0.
- **Comparison only:**
  - EndoscopicTransferAndUnitaryTraceComparison §3.8: spectral curves, the case of a curve base;
  - K3Surfaces §0.2 sub-target (i) and its Layer 0 Examples;
  - EllipticSurfacesAndUniruledness §1.5.
- **Libraries.**
  - Mathlib: `Nat.sum_four_squares`, `Matrix.aeval_self_charpoly`, `Matrix.det_vandermonde`,
    `AdjoinRoot.powerBasis'`, `AlgebraicGeometry.IsSchemeTheoreticallyDominant`, flat, finite, smooth
    and étale morphisms, and Krull dimension.
  - Tau Ceti:
    - `AlgebraicGeometry.FiniteLocallyFreeSheaf`, `totalSpace`, `totalSpaceHomIso`;
    - `TauCeti.AlgebraicGeometry.InvertibleSheaf`, `LineBundleClass`, `IsProjective`;
    - `LineBundleClass.intersectionNumber` and its projection formula;
    - the `Blowup` modules;
    - the ProjectiveSpectrum plane and Segre modules.

**Merge order.** The roadmap comes after RankGapsOnThickCrosses (169) and Part I (307), and after
every supplier on main. It comes before Parts III–V.

## Consumers

- **Part III (#40712).** It uses:
  - filed §7 and the AlgebraicVectorBundles addition (total spaces);
  - filed §8 over a base S;
  - filed §§10(d) and 11;
  - filed §12(b)–(e);
  - filed §13(d);
  - filed §16(b) and §16(d)–(e).
- **Part V (#40793).** It uses §16: the endpoint sheet, through Part III's deformation data.
- **Later consumers.** Any roadmap that needs:
  - spectral covers of monic polynomials over a general base, through the AlgebraicVectorBundles
    addition;
  - the generic projection of a surface to ℙ²;
  - the adjustment of a self-intersection by point blow-ups;
  - the Brauer and Kummer consequences of a Frobenius-twisted generic point that factors through
    affine space (4.2, general form).

## Sources

Every source is recorded in `packages/TwistedBundlesAndHermitianPencilsPartII/sources.toml`.

- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, preprint,
  December 19, 2026 edition, at openai/math commit 25d68c0. Licence class: author-page
  (Apache-2.0). It is used for comparison only, at the pages listed in D8. Same key as in Part I,
  RankGapsOnThickCrosses and DivisorClassesOnSurfacesOverFiniteFields.
- **OAI26lib.** The formal library at the same commit. Licence class: author-page. Every file the
  filing cites exists at that commit. It was read as text and nothing was built.
- **StacksVarieties.** The Stacks project, Chapter Varieties. Licence class: open repository. Cited
  for:
  - Lemma 0FD9, the general connectedness statement for the SchemeAndStackFoundations §4.13
    addition and for §2.2(c);
  - Lemma 0FD8, Enriques–Severi–Zariski, which 0FD9 uses.
- Every other classical input is cited at its home in the tree, under Suppliers.
- **Not requested.** Shioda–Katsura, *On Fermat varieties* (Tôhoku Math. J. 31 (1979), 97–115,
  doi 10.2748/tmj/1178229881) is optional. It would only serve the comparison paragraph for §§4.1–4.2,
  and the tree already records that comparison (EllipticSurfacesAndUniruledness §1.5, K3Surfaces
  §0.2). The sources service found no legal copy, so no text is requested.

## Risks

- **Suppliers not yet on main.**
  - Part I is an accepted package that has not been merged. RankGapsOnThickCrosses is a package with
    needs-changes at `be7bc8e`.
  - Their ids could still move. The design re-reads both at their heads (Part I §§1.1–1.3, 3.1 and
    4.3 and Conventions (iii); RankGapsOnThickCrosses §§1.1, 1.2 and 1.5 and Convention (ii)) before
    it cites them.
- **Translating from families of germs (D4).**
  - Gauges, inks, marks, corner values and "L|_D = O_D" are stated in the Lean through normalised
    families of germs. Restating them with invertible sheaves and specified isomorphisms is real
    work.
  - Part III's painted flags depend on that choice. The design fixes conventions that Part III can
    cite.
- **Five supplier additions.** Each could partly duplicate existing text:
  - AlgebraicModuliForArithmeticGeometry §1.4 already uses Segre composites;
  - NeronModelsAndSemistableAbelianVarietiesPartII §4.0, StableReduction §4.1 and Tau Ceti's
    `Blowup` modules cover parts of the blow-up embedding.

  The design checks each one before adding it.
- **Two definitions of the intersection pairing.** The surface pairing of §2.1 is defined in
  SchemeAndStackFoundations §5.9 and, through Euler characteristics, in
  CyclotomicClassGroupsAndStickelberger §4.3. The design cites one and proves or cites the
  agreement.
- **Statability.**
  - The pins have no ℙ²_S with a coordinate flag, no flags from RankGapsOnThickCrosses, and no Kummer
    c₁ on the small étale site.
  - Layers 1–4 beyond the digit lemma, the algebra of books, spectral covers and the endpoint
    hypersurface may therefore stay README statements.
- **Sources.** The source is machine-written, unrefereed and consulted as text. Its scope is covered
  by a maintainers' Decision 1, as for Part I. The design rests every statement on its own routes.
