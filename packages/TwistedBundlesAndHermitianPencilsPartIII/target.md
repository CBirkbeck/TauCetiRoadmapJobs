Verdict: part-ii
Name: TwistedBundlesAndHermitianPencilsPartIII
Base: TwistedBundlesAndHermitianPencils
Owner: none

## Scope

**TwistedBundlesAndHermitianPencils, Part III: transport of relative classes, dilated families and the
geometric deformation statement.**

This is the third of five parts, filed as #40712. The other parts are:

- Part I, TwistedBundlesAndHermitianPencils (#40654). Its design is accepted, its package is in review on
  the board, and it sits at merge order 307.
- Part II, TwistedBundlesAndHermitianPencilsPartII (#40708). The target is claimed and has no triage file
  yet.
- Part IV (#40792) and Part V (#40793). Both are targets with no file.

The series runs in one direction: I → II → III → IV → V. Part I's design already names this part as a
consumer of its §§3.1 and 4.3–4.5 and of its Conventions (ii)–(iii). Part III continues it, so the verdict is
`part-ii` with Part I as Base. The name follows the family's own scheme, as in the
ResolutionInPositiveCharacteristic family.

**Part III owns** three layers. The filed section numbers are kept (D2).

- **Layer 1, transport (§§17–19).**
  - §17: covers of a curve marked over a point, extension of relative classes at a level, and one affine
    fibre.
  - §18: descent of curve-zero relative classes along a finite map of pairs that is an isomorphism near a
    boundary point.
  - §19: extension of relative classes of a marked fibre over a finite cover of the base curve.
- **Layer 2, dilated families (§§20–22).**
  - §20: paths of a panel and their jets; dilated families over a base curve; evaluations at jets;
    travels.
  - §21: dilatations of a section along a base change by a gauge, and hulls of a family of sheets.
  - §22: echoes, echoes on pairs, depth, and the depth statement.
- **Layer 3, travel and deformation (§§23–25).**
  - §23: docks, routes and the travel statement.
  - §24: deformation data and their sufficiency.
  - §25: the geometric deformation statement, the headline.
- **Painted flags.** These are the flags of Conventions (iii) of the filing: a flag painted from a family
  along a morphism, its uniqueness and its pullback. No other part or roadmap defines them.
- **Two supplier additions** (D7):
  - dilatations, at the end of SchemeAndStackFoundations §5.5;
  - the uniform form of approximation over a base, at the end of AdicEtaleGeometry §A1.0.4.

**Boundaries.** These are not owned here:

- **Part I** owns:
  - pairs, H^i(X, Z; A), π, maps of pairs and their long exact sequence (§4.3);
  - curve-zero classes (§4.4);
  - the exclusion statement as an interface (§4.5);
  - root data and c₁ (Conventions (iii), (v); §1.1);
  - curves over k and "vanishes on curves" (Conventions (ii)).

  Classes carried by cochain gerbes are not in Part I's design. Part I moved them to Part IV, and this part
  does not use them.
- **Part II** owns:
  - covers, books and spectral covers (§7);
  - sheets and the flag of a cover of the plane (§8);
  - positioning (§10(d)) and the projected spectral sheet (§11);
  - gauges, base curves, families, attached and contained sheets, and their panels (§12);
  - the pencil (§13(d));
  - the lattice clause and the endpoint sheet (§16(b), (d)–(e)).

  Part III restates none of these.
- **RankGapsOnThickCrosses (RGTC)** owns:
  - flags, D_m, flags over a base in degree d, split flags, panels and marked points (§§1.1–1.2);
  - the Frobenius tilt of a panel (§1.4(ii));
  - line bundles and sections (Conventions (ii));
  - (EB) (Conventions (iii), stated in §0.2).
- **Part V** owns the instance of the exclusion statement. **Part IV** owns the compression statement.
  Part III asserts neither.
- **Classical inputs** are cited at their homes (D9).

**Comparison paragraphs, not targets.** The filed §26 (differences with the manuscript's §§8–10) and the
filed "Relation to DivisorClassesOnSurfacesOverFiniteFields" become comparison paragraphs in the README's
Scope and ownership, as in Part I.

### Decisions of this triage (binding on the design)

- **D1. Verdict `part-ii`, no merge.**
  - No open target or design plans these objects. The search covered:
    - dilated families, curve-zero classes, echoes, the transport statement, travels and deformation data;
    - main, the 415 open roadmap pull requests and every board package.
  - Part II is this part's supplier. Parts IV and V are its consumers:
    - Part IV cites §§20, 20(a)–(d), 24(a)–(b) and 25;
    - Part V cites §§20(a)–(b), 24(a) and 25;
    - Part II's filing names Part III as the part that assembles its §§10–13 and 16.
  - DivisorClassesOnSurfacesOverFiniteFields (DCS; design submitted, board PR #40568) states the
    manuscript's joint J7 (its §8.4). That is a different statement from the Lean's geometric deformation
    statement stated here (§25), so the two are compared and not merged.
  - RGTC is a supplier.
  - RankTestsAndBlockApproximationPartII and RankGapsOnThickCrossesPartII share suppliers only.
- **D2. Numbering.**
  - The sections are §§17–25. Subsections are numbered k.n, with Part I's and RGTC's convention that §k(x)
    is §k.n for the n-th letter x.
  - The filed letters become k.n in order: §17(a)–(c) → 17.1–17.3, §20(a)–(d) → 20.1–20.4, §21(a)–(d) →
    21.1–21.4, §22(a)–(d) → 22.1–22.4, §23(a)–(c) → 23.1–23.3, §24(a)–(b) → 24.1–24.2.
  - §18, §19 and §25 have no subsections.
  - Parts IV and V cite §§20(a)–(d), 24(a)–(b) and 25, so these ids and §§17–25 are frozen.
  - New ids go only after the frozen ones, for instance 20.5.
- **D3. Locators of other parts and roadmaps.** The filing uses some ids that the designs changed.

  | Filed | Use in the design |
  |---|---|
  | Part I §3(a) | §3.1 (prose only) |
  | Part I §4(c), §4(d), §4(e) | §4.3, §4.4, §4.5 |
  | Part I Conventions (i)–(iii), "c₁" | (i) carriers, (ii) curves and "vanishes on curves", (iii) root data; c₁ is Conventions (v) and §1.1 |
  | RGTC §1(a)–(b), §1(d)(ii) | §§1.1–1.2, §1.4(ii) (letters accepted by RGTC's convention) |
  | DCS §5(b) "(R₀)" | no such section: DCS's design keeps (R) and (R₀) as records of the Lean route (its Scope and ownership, "Provenance of the formal statements"); replaced by SchemeAndStackFoundations §4.13 (D5) |
  | DCS §7 | DCS §8.4 (J7), prose only |
  | DCS §11 | DCS Scope and ownership, provenance paragraph, prose only |
  | Part II §§7–16 | Part II's design ids once that design is accepted; until then the filed ids under the letter convention |
  | MS "printed number with the line of build/main.tex" | printed number and page only: Proposition 8.3 (p. 41), Lemma 8.5 (p. 44), §9 (pp. 45–48) with Lemma 9.1 (p. 45), Lemma 9.2 and §9.4 (p. 47), Definition 10.1 (p. 48), Definition 10.2 and Lemma 10.3 (p. 49), Remark 10.4, Lemma 10.5 and Definition 10.6 (p. 50), Propositions 10.7–10.8 (p. 51) |
  | Lean "file:line" | file and declaration name, never a line (Part I D7) |

  Every Lean locator of the filing agrees with commit 25d68c0. Eight files were checked.
- **D4. Proper excision is imported, not added.**
  - The filing writes proper excision as a new addition to EtaleCohomologyFoundations §F.2.1. The tree
    already has the case §18 needs:
    - PrismaticCohomology §2.0: for a torsion étale sheaf, étale cohomology satisfies arc descent, hence
      h-descent;
    - ArcTopologyAndDescent §§1.3–1.4: an h-sheaf takes every abstract blow-up square (proper, finitely
      presented, an isomorphism off the centre) with affine base to a pullback;
    - Zariski descent: passes from an affine base to any base;
    - EtaleCohomologyFoundations §F.0.4 (topological invariance): passes to reduced structures.
  - Every use in the route of §18 is of this form:
    - **Main step.** f is an isomorphism over V ⊇ Q ∖ Z, so the square is an abstract blow-up square.
    - **Step A, inside Step B.** First replace Y by Y_red, which changes no étale cohomology. Then the open
      S₀ ⊂ Y₀ is an open subscheme, and the normalisation C → Y is an isomorphism over U = S₀ ∩ V₀.
    - **The boundary map ∂P → ∂Q.** Relative groups depend only on closed sets (Part I §4.3), so take
      reduced structures. The base change of the isomorphism f⁻¹(V) → V to the reduced V ∩ ∂Q is then an
      isomorphism onto it from the reduced ∂P ∩ f⁻¹(V).
  - So the design states Step A with "g an isomorphism over U". It does not use the K-point lifting
    condition.
  - **Fallback.** If the design keeps the filed general form (g a universal homeomorphism over X ∖ Z, any
    complex in D⁺), it writes that form as an addition to EtaleCohomologyFoundations §F.2.1. The addition's
    route is the stalkwise proper-base-change argument of Stacks Lemma 0EW5, and the addition names
    PrismaticCohomology §2.0 and ArcTopologyAndDescent §1.4 as the owners of the abstract blow-up case.
    There is one home only.
- **D5. Resolution of curves, not (R₀).**
  - In dimension ≤ 1, the resolution the route needs is SchemeAndStackFoundations §4.13: the
    normalisation of an integral curve over a perfect field is finite and regular, hence smooth, and it is
    an isomorphism over a dense open.
  - The filing says that "k algebraic over a finite field" serves only to give (R₀) positive
    characteristic, so that hypothesis leaves §18 (G1).
  - No statement of this part depends on DCS.
- **D6. Generality.** Each filed form stays a final target. Beside it:
  - **G1 (§18).** Every algebraically closed k, of any characteristic, and every n ≥ 1, with "curve-zero"
    read as "π(v) vanishes on curves" (Part I Conventions (ii), with π from §4.3). When n is invertible in
    k this is Part I §4.4's notion. The filing itself notes that the route uses only n ≥ 1, and the
    vanishing H^i(E; ℤ/n) = 0 (i > 0) for E finite over k needs no invertibility.
  - **G2 (§19).** Every algebraically closed k and every n ≥ 1 invertible in k, in place of ℓ^t with k
    algebraic over a finite field. Every input of the route holds at this generality: finiteness,
    smooth specialisation, weak Lefschetz, proper base change, the monodromy of finite lisse sheaves,
    Leray, and resolution of curves.
  - **G3 (§23(c)).** Every algebraically closed k. The path R and the cost κ are chosen once for every
    n ≥ 1 invertible in k: the gauge, the depth exponent N (§22(d) quantifies over all invertible n), R and
    κ are fixed before the coefficients enter, and step (5) is G2.
  - §§21–22 and §24 are already stated at their natural generality: §24 over every field and every n ≥ 1,
    as in the Lean, with curve-zero read through Part I Conventions (ii), since Part I §4.4 assumes k
    algebraically closed.
  - §25 needs characteristic p > 0 (Part II's positioning and endpoint) and stays as filed.
- **D7. Supplier additions** (the package delivers them in `additions/`):
  - **A1, SchemeAndStackFoundations §5.5 (dilatations).** This is the representability statement of the
    filing's §21 Needs, as filed.
    - Comparison: MRR20 Definition 2.1, Proposition 2.6 (universal property), Proposition 2.9 and
      Proposition 2.16 (flatness).
    - PerfectoidQuotientsPartII §Q7.5 lies above SchemeAndStackFoundations. It may be cited in this
      part's route of §21(b), never in the addition.
    - If §5.5 turns out to be a poor fit (it builds the deformation to the normal cone as a blow-up minus a
      strict transform), §4.11 (modifications) is the alternative. There is one home only.
  - **A2, AdicEtaleGeometry §A1.0.4 (uniform approximation over a base).** This is the filing's addition,
    as filed: some p^h lies in H + J, with h depending only on the presentation. Its consequence for
    henselian pairs (V, pV) rests on the approximate-solution statement over henselian pairs that
    §A1.0.4 already contains.
  - **Total spaces of line bundles** are Part II's addition to AlgebraicVectorBundles. They are cited,
    not added again.
- **D8. Boundaries with Part II.**
  - **The relative flag of a family.** The filing's Conventions (iii) uses Part II §8 "with S in place of
    Spec k": for a cover of degree d of ℙ²_S, the flag lies over S in degree d, its boundary D → S × ℙ¹ is
    a cover of degree d, and s and D → S are proper and flat. Part II's filed §8 is over a field.
    - This relative form belongs to Part II §8 (the Lean proves it over a base, SurfaceDeformation/
      Projection.lean).
    - If Part II's design states it only over a field, Part III states it once, as section 20.5 (T1:
      base change along cartesian squares and flatness of a cover), with a sentence naming Part II §8 as
      its home.
  - **Painted flags** are Part III's. The README defines them once, before their first use in §21(c),
    with their uniqueness and pullback as stated facts.
  - **Docks (§23(a))** are Part III's. Part II owns attached and contained sheets (§12(d)–(e)).
- **D9. Routes and class inputs.**
  - The filed T2 sections are §19, §21(d), §22(d), §23(b) and §23(c). Status words are not routes, and
    these sections get complete routes. The hardest steps are:
    - §19 steps (2)–(6): smooth specialisation for the pair over strict localisations, constancy of R²
      after a finite étale cover, the sheaf-on-a-curve lemma, and the Leray edge map;
    - §22(d) steps (3)–(6): uniform approximation, the étale-local tube K × 𝔸¹, and transport of the echo
      by étale excision.
  - Each class input of the filing's Conventions (iv) is a cited supplier theorem, never a hypothesis:

    | Class input | Home |
    |---|---|
    | (EB) | RGTC Conventions (iii), §0.2 |
    | proper base change | EtaleCohomologyFoundations §F.2.1 |
    | smooth specialisation (local acyclicity, cospecialisation) | EtaleCohomologyFoundations §F.2.3 |
    | finiteness; affine vanishing | EtaleCohomologyFoundations §F.3 |
    | monodromy of finite lisse sheaves | EtaleCohomologyFoundations §F.0.2 |
    | weak Lefschetz for a smooth affine complement | EtaleDualityAndPerverseSheaves §4.1 (EtaleCohomologyFoundations §F.7 for the hyperplane case) |
    | proper excision | D4 |
    | homotopy invariance | LefschetzPencilsAndVanishingCycles §2.5 |
    | resolution in dimension ≤ 1 | SchemeAndStackFoundations §4.13 |
    | Leray | SchemeAndStackFoundations §2.2 |
    | henselisation of a pair | SchemeAndStackFoundations §§0.12–0.14 |
    | supports, localisation, open excision, Mayer–Vietoris | EtaleCohomologyFoundations §0.7 |
    | excision along étale maps that are isomorphisms over the support | PurityForFlatCohomology §0.2 (stated there for fppf cohomology with supports; for a smooth commutative group scheme such as ℤ/n it is étale cohomology with supports by the same section) |
    | degrees on curves | AlgebraicModuliForArithmeticGeometryPartII §0.1 |

    The filed route of §22 cites EtaleCohomologyFoundations §0.7 for étale excision, which §0.7 does not
    state.
- **D10. Statement corrections the design makes.**
  - §20(b): δ is a regular section (the Lean's `Dilation` carries `reg_δ`; the filed text omits it), and
    deg Δ ≥ 0.
  - §17(a), §19: "curve over k" is Part I Conventions (ii) (smooth, projective, connected, of dimension
    one), which matches the Lean (integral, smooth of relative dimension 1, projective).
  - §24(b): the transport clause quantifies over the curves of Part I Conventions (ii), over the field k
    of the panel.
  - Library identifiers appear only in Locator lines.

## Final targets

Write curves, pairs, π and "vanishes on curves" as in Part I (Conventions (ii), §4.3). Panels and flags are
RGTC's (§§1.1–1.2), and families, base curves and gauges are Part II's (§12). n ≥ 1 throughout.

- **§18, descent of curve-zero classes.**
  - **General form (G1).** Let k be algebraically closed and let f : (P, ∂P) → (Q, ∂Q) be a map of pairs
    over k with these properties:
    - P is projective over k, integral and of dimension 2;
    - ∂P is the image of a closed immersion of an integral scheme of dimension 1;
    - Q is separated and of finite type over k;
    - f is finite and f⁻¹(∂Q) = ∂P;
    - some open V ⊂ Q contains f(x) for a point x of ∂P, and f⁻¹(V) → V is an isomorphism.

    Then every v ∈ H²(P, ∂P; ℤ/n) whose image π(v) vanishes on curves is f^*u for some
    u ∈ H²(Q, ∂Q; ℤ/n).
  - **Filed form.** The same, with k moreover algebraic over a finite field and n ≠ 0 in k (curve-zero
    in the sense of Part I §4.4).
  - Locator: OAI26lib, SurfaceTate/Transport.lean, `Transport.descend`; route in
    SurfaceTate/TransportDescent.lean.
- **§19, extension over a marked cover.**
  - **General form (G2).** Let k be algebraically closed and let n be invertible in k. Let S be a curve
    over k, U ⊂ S open, and φ a k-point of S outside U. Let (X, Z) be a pair and p : X → S a proper map
    with these properties:
    - p is smooth over U;
    - Z is the image of a closed immersion D → X with D → S smooth over U;
    - for some k-point σ of U, the fibre minus its boundary, X_σ ∖ Z_σ, is affine and smooth of
      dimension 2 (§17(c)).

    Then some cover of (S, U) marked over φ (§17(a)) extends (X, Z, p) at level n (§17(b)): restriction
    from the base-changed pair over W to the pair of the marked fibre is onto on H²(−; ℤ/n).
  - **Filed form.** k is moreover algebraic over a finite field, and n = ℓ^t for a prime ℓ ≠ char k and
    any t ≥ 0.
  - Locator: OAI26lib, SurfaceTate/Transport.lean, `Transport.lift`, `Cover`, `Cover.Extends`,
    `OneAffine`; route in SurfaceTate/TransportProof.lean.
- **§21(b) (applied, from A1) and §21(d), dilatations and hulls.**
  - **§21(d).** Let M be a family of degree d over a base curve B, C a base curve, r : C → B finite and
    flat, and δ a gauge on C with nonempty good locus and r^*(ink) | δ. Then a hull of M over r with gauge
    δ exists (§21(c)), and its dilated family is a dilated family of degree d (§20(b)).
  - **§21(b).** Let s : X → S be flat, separated and of finite type, x a regular section of a line bundle
    on X cutting out D with D → S flat, r : T → S flat and affine with T locally noetherian, and (Δ, δ) a
    gauge on T with δ regular. Then a dilatation of x along r by δ exists, with f affine, b flat and
    separated of finite type, and y regular. Over the good locus of δ it is the base change X ×_S T, and
    for every dilatation the zero locus {y = 0} is D ×_S T.
  - Locator: SurfaceDeformation/SproutExists.lean, Hull.lean.
- **§22(b) and §22(d), echoes and depth.**
  - **§22(b).** If E echoes Y along S at level n, restriction to the complement of S is bijective on the
    relative groups H^q(Y, E; ℤ/n) for every q.
  - **§22(d).** Let k be algebraically closed, B a base curve, s : X → B separated of finite type, L a line
    bundle on X, x a section of L cutting out D ⊂ X, and g a gauge on B with nonempty good locus. Suppose
    D → B is smooth at every point over good(g). Then x is deep for g at N (§22(c)) for every large N. N
    is uniform over all base curves C, maps r, gauges δ, dilatations and invertible n.
  - Locator: SurfaceDeformation/Echo.lean, Sweep.lean (`Deep`, `eventually_deep`).
- **§23(b) and §23(c), routes and travel.**
  - **§23(b).** For a dock of a panel P at o, a map of base curves u : C → B, a place c with u(c) = o, and
    an open O ∋ o, a route of M for P over u and c exists whose base maps into O.
  - **§23(c), general form (G3).** Let k be algebraically closed, A and S panels of degree d with S.X and
    D_S smooth over k, and M a family of degree d over a base curve with docks of A at a and of S at
    b ≠ a. Then there are a path R of S, with total space smooth of relative dimension 2 over its base,
    and κ ∈ ℕ, with this property: for every n invertible in k there are a dilated family L of degree d
    and a travel of L from (A, R, κ) whose evaluation φ makes ι_φ^* : H²(L.X, D_L; ℤ/n) →
    H²(A.X, D_A; ℤ/n) onto.
  - **§23(c), filed form.** k is moreover algebraic over a finite field. A prime ℓ ≠ char k is fixed, and
    R and κ serve every ℓ^t.
  - Locator: SurfaceDeformation/Route.lean, Travel.lean (`travel`).
- **§25, the geometric deformation statement (headline, as filed).**
  - Let k be algebraically closed and algebraic over a finite field of characteristic p, and Y a smooth
    projective integral k-scheme of dimension 2.
  - Then there are d ∈ ℕ, a panel U of degree d over k with U.X and D_U smooth over k, and a k-morphism
    f : U.X → Y that is an isomorphism over a nonempty open of Y, such that for every prime ℓ ≠ p one set
    of deformation data for U (§24(a)) is sufficient at ℓ^t for every t (§24(b)).
  - Its route assembles Part II's statements, §18 and §23(c).
  - Locator: SurfaceDeformation/Bridge.lean (`GeometricDeformation`), Main.lean
    (`Deformation.deformation`).

The definitions of §§17, 20, 21(a), 21(c), 22(a), 22(c), 23(a) and 24 are the API of these targets, each
with its Checks. Among them, the filed Check of §24(b) for n = 1 and m = 0 is kept.

**Acceptance test.** `Suggested.lean` states in Lean what the pins allow, with simple definitions and
without sorry'd data. Part I's precedent: only its §0.1 is in Lean, and the rest is in the module docstring.
The candidates, in order:

1. §21(b), which needs only schemes, line bundles and sections (Tau Ceti `LineBundleClass`, invertible
   sheaves);
2. §18, which needs relative étale cohomology, definable as `Sheaf.H` of the kernel of A → i_*i^*A;
3. §§23(c) and 25, which need RGTC's flags and panels restated as simple definitions.

Neither the pinned Mathlib nor the pinned Tau Ceti has étale extension by zero. A headline that cannot be
stated without sorry'd data stays in the docstring.

## Suppliers

| Supplier | Status | Sections | Used for |
|---|---|---|---|
| Part I, TwistedBundlesAndHermitianPencils | board design accepted, package in review; merge order 307 | Conventions (i)–(iii), (v); §§1.1, 3.1 (prose), 4.3, 4.4, 4.5 (prose) | pairs, π, curve-zero, root data, c₁ |
| Part II, TwistedBundlesAndHermitianPencilsPartII | target #40708, claimed, no file yet | Conventions (i)–(ii); §§7, 8 (relative form: D8), 10(d), 11, 12(a)–(e), 13(d), 16(b), (d)–(e) | sheets, families, gauges, base curves, pencil, endpoint |
| RankGapsOnThickCrosses | design merged, package in review; merge order 169 | Conventions (ii)–(iii); §§0.2, 1.1, 1.2, 1.4(ii) (prose) | flags, panels, (EB) |
| EtaleCohomologyFoundations | main | §§0.7, F.0.2, F.0.4, F.2.1, F.2.3, F.3, F.7 | supports, monodromy, topological invariance, proper base change, local acyclicity, finiteness |
| EtaleDualityAndPerverseSheaves | main | §4.1 | weak Lefschetz for a smooth affine complement |
| SchemeAndStackFoundations | main | §§0.12–0.14, 2.2, 4.13, 5.5 (+A1) | henselisation of pairs, Leray, resolution of curves, dilatations |
| AdicEtaleGeometry | main | §A1.0.4 (+A2) | approximation over henselian pairs |
| LefschetzPencilsAndVanishingCycles | main; merge order 85 | §2.5 | homotopy invariance |
| PrismaticCohomology | main; merge order 99 | §2.0 | arc descent of torsion étale cohomology (D4) |
| ArcTopologyAndDescent | main; merge order 127 | §§1.3–1.4 | abstract blow-up squares and h-descent (D4) |
| PurityForFlatCohomology | main; merge order 256 | §0.2 | étale excision for supports |
| PerfectoidQuotientsPartII | main; merge order 255 | §Q7.5 | affine blow-up algebras along a regular pair (route of §21(b) only) |
| AlgebraicModuliForArithmeticGeometryPartII | main; merge order 306 | §0.1 | degrees on curves (§21(c), §23(c) step (6)) |
| DivisorClassesOnSurfacesOverFiniteFields | design submitted | §8.4; Scope provenance paragraph | comparison prose only |

From the libraries:

- **Mathlib:** schemes; finite, flat, smooth, étale, proper, separated, affine and finite-type morphisms;
  integral schemes; Krull dimension; generic points; algebraically closed fields; `Sheaf.H` and
  `smallEtaleTopology`; `HenselianRing`.
- **Tau Ceti:** `IsProjective`, `LineBundleClass`, invertible sheaves, and the affine blow-up charts of
  `Blowup/AffineCharts`.

**Merge order.** This part comes after Part I (307) and Part II (not yet placed; after 307), and after every
roadmap in the table. It comes before Parts IV and V. If Part III cites DCS, it also comes after DCS.
Part III needs nothing from RankGapsOnThickCrossesPartII (521) or from RankTestsAndBlockApproximation.

## Consumers

- **Part IV (#40792).** §§20, 20(a)–(d) (paths and jets, dilated families, evaluations, travels), 24(a)–(b)
  and 25. Its compression statement is applied to the deformation data of §25.
- **Part V (#40793).** §§20(a)–(b), 24(a) and 25. Its proof of the exclusion statement (Part I §4.5)
  applies §25 (the Lean's BoundedGerbeExponent/Arithmetic.lean) and supplies Part I's interface.
- **DCS** comes earlier and cannot cite this part. Its provenance paragraph may name it in prose.
- **Later consumers.** Any roadmap that needs:
  - descent and extension of relative étale classes (§§18–19);
  - cohomology of dilatations along bad fibres, through echoes and depth (§22);
  - the dilatation addition A1, which serves every roadmap that uses Néron-type blow-ups.

## Sources

They are recorded in `packages/TwistedBundlesAndHermitianPencilsPartIII/sources.toml`. Each was fetched
through the sources service and is certified.

- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math
  Release preprint, December 19, 2026 edition.
  - Repository: openai/math at commit 25d68c0, Apache-2.0; licence class author-page. Not peer reviewed.
  - Cited for the comparison paragraph only, at the printed numbers and pages of D3.
- **OAI26lib.** The formal library in the same repository (lean/OAI); licence class author-page.
  - Machine-written and not refereed. It was consulted as text, and nothing was built.
  - Cited by file and declaration, never by line.
- **StacksEtale.** The Stacks project, chapter Étale Cohomology; licence class open-repository.
  - Lemmas 0EW5 and 0EW3 (blow-up squares) and Section 0EWL with Proposition 0EWQ (almost blow-up squares
    and the h topology).
  - Needed only for the fallback of D4.
- **MRR20.** A. Mayeux, T. Richarz and M. Romagny, *Néron blowups and low-degree cohomological
  applications*, arXiv:2001.03597v4; licence class open-repository.
  - Published as Algebr. Geom. 10 (2023); the published numbering was not checked.
  - Definition 2.1 (p. 3), Lemma 2.5 (p. 4), Proposition 2.6 (p. 5), Proposition 2.9 (p. 6) and
    Proposition 2.16 (p. 11).
  - The comparison source for A1.

The classical inputs are all supplier sections of the tree (D9), so no other book or paper is needed. No
text was requested: there is no `needs-references.toml`.

## Risks

- **Part II is not designed yet.** Layer 3 and §21(c) rest on Part II §§7–8 and 10–16, and the relative
  form of §8 may or may not be stated there (D8).
  - The design should start after Part II's design is accepted, so that it can cite Part II's ids.
  - If Part II renumbers without the letter convention, every Part II locator here changes.
- **Part I's package is still in review.** The ids 4.3–4.5 and Conventions (i)–(v) are frozen by Part I's
  own D2, so the risk is low.
- **Statability.** Panels, flags, relative étale cohomology, dilated families and deformation data are all
  far above the pins. Expect at most one or two headlines in Lean, as in Part I.
- **Length of the T2 routes.** The Lean proofs of §19 (TransportProof, Family, Cover, Split, Puncture,
  Edge) and of §22(d) (Sweep, Deep, Tube, TubeLocal, EchoTube, EchoGlue, Echo, Lift, LiftRing, Correction)
  are long, and the filing gives outlines.
  - The design must write complete routes. The hardest steps are the sheaf-on-a-curve gluing of §19(5),
    the uniform approximation A2 with descent from the henselisation, and the étale-local tube of
    §22(d)(4).
- **D4 depends on reading ArcTopologyAndDescent §1.4.** That section is stated for set- and space-valued
  presheaves and applies to RΓ through the Dold–Kan correspondence. If the design finds the import
  awkward, the fallback addition applies.
- **Source reliability.** The manuscript and the Lean are machine-written and not refereed.
  - The transport, depth and travel statements are new to the collection, and no published proof exists.
  - The roadmap's scope rests on the maintainers' decision recorded in Part I's red-team review: roadmaps
    whose headlines are carried by one of the two formal developments.
