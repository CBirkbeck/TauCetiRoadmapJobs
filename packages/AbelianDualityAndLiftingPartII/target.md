Verdict: part-ii
Name: AbelianDualityAndLiftingPartII
Base: AbelianDualityAndLifting
Owner: none

# Abelian duality and lifting, Part II: universal vector extensions in cocycle form, lifting of abelian schemes along henselian surjections, and models over weakly complete rings

## Scope

AbelianDualityAndLifting has two parts, each filed as its own board target. Part I is
TARGET-AbelianDualityAndLifting (#45396), triaged as a new design
(`packages/AbelianDualityAndLifting/target.md`). This entry (#45397) is Part II. It continues
Part I in the same direction: it uses Part I's objects over a base, its dual pairs and pairings, and
its classes, and it adds universal vector extensions, lifting along henselian surjections and models
over weakly complete rings. The new roadmap is "AbelianDualityAndLifting, Part II: universal vector
extensions in cocycle form, the lifting of an abelian scheme with a class separating `p`-torsion
along a henselian surjection, and models over weakly complete rings".

Like Part I and DivisorClassesOnSurfacesOverFiniteFieldsPartII (DIV-II), it restates statements of
the formal library OAI26lib in the shape that library gives them, each with a route through the tree.
The family serves DivisorClassesOnSurfacesOverFiniteFields (DIV): the library's proof behind DIV
§10.7 (the joints of the formal route) uses the classes stated here. The source is 38 files of
OAI26lib at commit 25d68c0, listed under Sources. I read all 38. They contain no `sorry`, `admit` or
axiom, and every filed line locator points at the declaration the filing names (report, §5).

**What this part owns.** Filed `§N` becomes the section with minor id `N` (see Organisation).

- **Layer 1, rings and vector extensions.**
  - **1.1** (filed §1):
    - Weak completeness of a ring `A` over a subring `C` at any `p ∈ ℕ`: sequences of linear
      growth, sums, the weak completion `W`, and `A†` over the image of `ℤ`.
    - Test rings and dagger-finite rings, with the flatness of `R′ → R′†`.
    - Reductions at `p`; homomorphisms over two bases with their Cartesian description; rings
      with free flat modules.
    - The comparison paragraph on ASP4 §F1.5.
  - **1.2** (filed §2):
    - Additive cocycles on a scheme, their trivialisations, and the identification of cocycles
      modulo trivialisations with `H¹(X, O_X)` (argued).
    - Vector extensions with coordinates, normalised cocycles, splittings, and universality.
    - The universal vector extension in cocycle form.
    - The class (BC) with its instance (no class argument).
    - Existence over a Noetherian domain with free flat modules, given (Rig), (BC) and the lower
      bound, and the class (UV) with its instance.
    - The comparison paragraph on ASAM §A4.2.
- **Layer 2, embedded lifting.**
  - **2.3** (filed §3): henselian surjections and their identification with henselian pairs;
    small steps, liftable and unobstructed embeddings; the class (Hilb) with its instance (no class
    argument).
  - **2.4** (filed §4):
    - Full embeddings are unobstructed.
    - The lifting criterion along a henselian surjection.
    - Separation of `p`-torsion by a class, with (c1) for dual pairs and (c2) for twists by `p·H`.
    - The direction lemma (d1), (d2).
- **Layer 3, the headlines.** **3.5** (filed §5):
  - separation on the fibres;
  - (H1), the lifting with a separating class;
  - the exported case `A × D` (c);
  - weakly complete rings give henselian surjections (d);
  - (H2): models and the class (Mod), with its instance.
- **Seven additions to roadmaps on main** (filed Additions 1–7). Their homes are ASAM §A1.2,
  SchemeAndStackFoundations §§1.15, 4.6, 4.14 and 5.4, AdicSpacesPartIV §F1.5 and
  PadicDifferentialEquationsAndRigidCohomology §RD.3.38. The design plans them as gaps. Clauses that
  are already stated are cited instead (Suppliers).
- **Four general forms** G1–G4 (Final targets), beside the filed statements.

**Boundaries.**

- Owned elsewhere and cited, not planned again:
  - Part I: commutative groups over a base, abelian schemes in the library's sense, sections,
    Cartesian arrows, pairings, biadditivity, duality by `P`, dual pairs, rows and faithful
    pairings (Part I 1.1); `h¹(A, O_A) = dim A` and the lower bound AVLower (Part I 1.2); the class
    of the dual (Part I 2.4); the rigidity class RigidTheory (Part I, its paragraph on instance
    arguments).
  - DIV-II §1.1: points, `Pic`, `H¹(X, O_X)`, and the paragraph describing the identifications with
    the library's line classes and cohomology.
  - The universal vector extension `E(A)` with its Ext-universal property: ASAM §A4.2.
  - Weak completions of finitely generated algebras over a complete discrete valuation ring and
    their henselian property: AdicSpacesPartIV §F1.5 and PadicDifferentialEquationsAndRigidCohomology
    §RD.3.38.
  - Hilbert schemes: SchemeAndStackFoundations §4.14 and AlgebraicModuliForArithmeticGeometry §8.4.
  - Henselian pairs and lifting along them: SchemeAndStackFoundations §§0.14, 1.31.
  - Cohomology and base change: JacobianChallenge §C.2.
- Nothing on crystals, Frobenius lifts, syntomic windows, tori, Selmer complexes or L-functions.
  Those belong to the consumers CrystalsAndSyntomicWindows I–VII, AbelianDualityOnToriPartII and
  FunctionFieldLeadingTerms III–IV, which cite this part as a supplier (Consumers). Their routes go
  beyond this part.
- The "second notion" of universal vector extension, which the library describes as the one for
  characteristic zero, is not this part's. Weak universality on test rings is
  CrystalsAndSyntomicWindowsPartIII (a consumer).
- Resolution enters only as provenance. The closed terms of the class of the dual and of the lower
  bound pass through the representability class and (R₀) of DIV §10.6, as Part I says. No statement
  here assumes (R) or (R₀).
- The filed comparisons are comparisons, not theorems of this part:
  - §1.1, with ASP4 §F1.5;
  - §1.2, with ASAM §A4.2's `E(A)`.

  G3 below sharpens what the second one needs.

**Organisation and numbering.** Layers as filed: Layer 1 (rings and vector extensions) holds 1.1 and
1.2; Layer 2 (embedded lifting) holds 2.3 and 2.4; Layer 3 (the headlines) holds 3.5. Filed clause
letters and labels are kept: `§2(e)` = 1.2(e), `§3(c)` = 2.3(c), `§5(e)` = 3.5(e), and (BC), (UV),
(Hilb), (Mod), (H1), (H2), (c1), (c2), (d1), (d2). The addition labels "Addition 1"–"Addition 7"
are kept as well. Ten sibling targets cite this part by filed `§N(x)` and by "Addition 5(b), (c)"
(Consumers), so the numbering and the addition labels must survive the design.

Part I also has an "Addition 1", whose home is the same section ASAM §A1.2 (its clause (5)). Part
II's Addition 1 is that section's clauses (6) and (7). The design must keep the two apart, for
example by citing "Part I, Addition 1" and "Addition 1 of this part", and keep the clause numbers in
order: (5) from Part I, then (6) and (7) from Part II.

**Statuses as filed.**

- T1: the route is complete from Mathlib, Tau Ceti, the cited roadmaps with the additions, the cited
  parts of the family and earlier sections. Such a route reaches the library's statements only
  through the identifications described in DIV-II §1.1, which nothing proves.
- T2: the statement is exact and the route is the library's.
- The library works in universe 0, with `Scheme.{0}` and rings in `Type`. "Proved in the collection's
  Lean development" refers to that case.

## Final targets

Locators are files and declarations of OAI26lib at commit 25d68c0. FF stands for the folder
lean/OAI/AlgebraicGeometry/FunctionFieldBSD and TR for lean/OAI/NumberTheory/Transcendence. ASM is
FF/Assembly/BirchSwinnertonDyer.lean; its closed terms are cited by the line of the filing, which is
the line of the theorem's statement in the file.

**As filed (the library's shape).**

1. *(H1), the lifting with a separating class (3.5(b); FF/InfinitesimalLifting/ModelProof.lean:83,
   of_separates, not exported).*
   - Hypotheses: `R`, `S` rings, `R` Noetherian, `S` a principal ideal domain, `π : R → S` a
     henselian surjection (2.3(a)), `p ∈ ℕ` with `0 < p` and `p = 0` in `S`, `G` an abelian scheme
     over `Spec S`, and `P ∈ Pic G` separating `p`-torsion on every field fibre (3.5(a)).
   - Classes taken: RigidTheory, AVLower, Hilbert and the class of the dual.
   - Conclusion: `G` lifts along `π`, that is, some abelian scheme over `R` has a Cartesian arrow
     from `G` along `Spec π`.
   - `p` need not be prime.
   - The embedded form (3.5(b) route (1)) is ModelProof.lean:47, of_embedding.
2. *The exported case (3.5(c); ModelProof.lean:105, lifts_product).* With `R`, `S`, `π`, `p` as in
   (H1), a dual pair `(A, D, P)` over `Spec S` (Part I 1.1(b)) and the same four classes: `A × D`
   lifts along `π`.
3. *(H2), models (3.5(e); FF/CrystallineCohomology/Model.lean:25, structure Model;
   FF/InfinitesimalLifting/ModelSpec.lean:16, class ModelExists).*
   - Common hypotheses: `p` prime, `R` weakly complete and dagger-finite at `p` with `p` a
     nonzerodivisor, and `π : R → k` a reduction at `p` (1.1(b)).
   - (pair): if `k` is a principal ideal domain and `(A, D, P)` is a dual pair over `Spec k` with a
     universal vector extension `U` of `A`, there is a model of `(A, U)`.
   - (field): if `k` is a field and `A` has a universal vector extension `U`, there is a model of
     `(A, U)`.
   - A model is:
     - an abelian scheme `B` over `R` with a universal vector extension;
     - homomorphisms `i : A → B` over `(id, π)` and `r : B → A` over `(π, id)` (1.1(c)) with
       `r ∘ i = id`.

     So `A` is a retract of `B_k`. `A` itself is not asserted to lift, and the vector extension of
     `B` is not related to `U`.
   - Instance: ModelProof.lean:150. Closed term: ASM:356, Lift.ModelExists.functionBSD, built from
     the closed terms of RigidTheory, AVLower, DualTheory, Hilbert and UVBC.
4. *Weakly complete rings give henselian surjections (3.5(d); ModelProof.lean:125;
   FF/WeakCompletion/Lift.lean:21, WC.smooth_lift).*
   - If `R` is weakly complete at `p` and `π : R → k` is a reduction at `p`, then `π` is a henselian
     surjection.
   - The general second statement: for `R` weakly complete, `φ : R → S` onto with kernel in the
     radical of `pR`, and a smooth `f : A → B`, sections lift.
   - No class argument.
5. *(BC) and existence of universal vector extensions (1.2(d), 1.2(e)).*
   - (BC) is FF/InfinitesimalLifting/UVFamily.lean:31, class UVBC: `R` a Noetherian domain,
     `f : X → Spec R` projective and smooth, `i ∈ ℤ`, `n ∈ ℕ`, and `h^i(X_k, O) = n` for every field
     point. Then `H^i(X, O_X)` is finite flat and commutes with every base change.
   - Instance of (BC): UVBCProof.lean:20. Closed term: ASM:238, with no class argument.
   - (UV) is UVSpec.lean:14, class UVExists: every abelian scheme over a principal ideal domain has
     a universal vector extension (1.2(c)).
   - Instance of (UV): UVProof.lean:12. Closed term: ASM:248, given UVBC, RigidTheory and AVLower.
   - The filed existence statement over a Noetherian domain with free flat modules is
     UVFamily.lean:159, nonempty_uve.
6. *(Hilb) (2.3(c); FF/InfinitesimalLifting/Hilbert.lean:36, class Hilbert).*
   - Hypotheses: `R` Noetherian, `S` a principal ideal domain, `p : R → S` a henselian surjection,
     `X` flat of finite type over `S`, `Y` flat and projective over `R`, and `i : X → Y` a closed
     immersion over `Spec p`.
   - Conclusion: if `i` is unobstructed (2.3(b)), then `i` is liftable along `p`.
   - Instance: FF/CoherentSheaves/HilbertSchemes/Proof.lean:139. Closed term: ASM:352, with no class
     argument.
7. *The criterion, separation and direction (2.4).*
   - (a) Full embeddings are unobstructed: FF/InfinitesimalLifting/Criterion.lean:41, Full.unob.
   - (b) The lifting criterion: Criterion.lean:90, criterion, given RigidTheory, AVLower and
     Hilbert.
   - (c1): Separates.lean:64, dual. (c2): Separates.lean:86, twist. Both given the class of the
     dual.
   - (d1): Direction.lean:134, obstruct, with no class argument.
   - (d2): Direction.lean:193, full, given RigidTheory and AVLower.
8. *Rings (1.1).*
   - The statements on weak completions: TR/PeriodRelations/MonskyWashnitzer/WeakRing.lean:121,
     155, 237, 312, 319, 330 and 423.
   - Dagger-finite rings: FF/WeakCompletion/Noetherian.lean:150, 170, 175, 188 and 206.
   - Flatness of `R′ → R′†`: Noetherian.lean:223.
   - The two further cases: FF/WeakCompletion/WC.lean:145, 161.
   - Addition 5(c): FF/InfinitesimalLifting/DagFree.lean:37, 54.
   - Homomorphisms over two bases and their Cartesian description:
     FF/WeakCompletion/HomCart.lean:148, equiv.
   - Free flat modules over a principal ideal domain: FF/InfinitesimalLifting/FFree.lean:17.
9. *Cocycles and universality (1.2(a)–(c)).*
   - Definitions: FF/InfinitesimalLifting/Cocy.lean:20, 31; UVE.lean:79, 97, 118, 134.
   - The identification of cocycles modulo trivialisations with `H¹(X, O_X)`, argued from
     SchemeAndStackFoundations §§1.15, 2.3, 2.6, 2.9 and 2.10.
   - The comparison with ASAM §A4.2 as filed.

**General forms (final targets beside the filed ones).** The filed statements stay final targets as
filed.

- **G1: polarised lifting along every henselian pair.**
  - Statement: let `(R, I)` be a henselian pair, with no Noetherian hypothesis, and let `S = R/I`.
    Let `G` be an abelian scheme over `S` with a polarisation `λ` whose degree is invertible on `S`.
    Then there is a polarised abelian scheme `(H, μ)` over `R` with `(H, μ)_S ≅ (G, λ)`.
  - Route, step 1: the relative dimension `g` and the type `D` of `λ` are locally constant and take
    finitely many values on the quasi-compact `Spec S`. Lift the corresponding idempotents to `R`
    (SchemeAndStackFoundations §0.14).
  - Route, step 2: `d_g` is a unit of `R`, since `I` lies in the Jacobson radical. The Siegel stack
    `A_{g,D,1}` over `ℤ[1/d_g]` is a smooth, separated algebraic stack of finite type with finite
    diagonal (PELModuli §§M2.4, M2.8, M5.2).
  - Route, step 3: SchemeAndStackFoundations §1.31 (*Stacks.henselian_essSurj*) lifts the
    `S`-point to an `R`-point.
  - Nothing in the tree states G1 (report).
- **G1′: (H1) and 3.5(c) over every henselian pair with Noetherian quotient.**
  - Statement: in (H1), replace "`R` Noetherian, `S` a principal ideal domain, `π` a henselian
    surjection" by "`(R, I)` a henselian pair with `S = R/I` Noetherian". Keep `0 < p`, `p = 0` in
    `S`, `G` projective (as the library's abelian schemes are), and `P` separating `p`-torsion on
    the fibres. Then `G` lifts, with no class argument. The same holds for `A × D` in 3.5(c).
  - Route, the twist: `L = P + p·n·H` is relatively very ample for large `n`
    (AlgebraicModuliForArithmeticGeometry §1.4, amplePowersAndFixedTwists, over the Noetherian `S`).
    It still separates `p`-torsion on the fibres (2.4(c2)).
  - Route, the degree: `K(L)` is finite locally free of rank `χ(L_s)²` (ASAM §A3.6), with no
    `p`-torsion on any fibre. Every residue characteristic of `S` divides `p`. So the degree of the
    polarisation `φ_L` is invertible on `S`.
  - Route, the end: apply G1.
  - The filed route through (Hilb), fullness and Additions 1–4 stays the route of the filed
    statement.
- **G2: (Hilb) in its general form.** This is the filed Addition 3(c):
  - for every henselian pair `(R, I)` with `R` Noetherian, every `Y` projective over `R`, and every
    closed `X₀ ⊂ Y ⊗ R/I` flat over `R/I` satisfying the lifting condition of Addition 3(b) at every
    point of `Spec R/I`, some closed `X ⊂ Y` flat over `R` has `X ⊗ R/I = X₀`.
  - Neither "`S` a principal ideal domain" nor flatness of `Y` is needed; the filed route says so.
  - The design should state (Hilb) as the specialisation of this form, and should check whether
    AlgebraicModuliForArithmeticGeometry §8.4 (Hilbert spaces of proper flat subschemes, for `Y`
    separated of finite presentation, with no projectivity) lets it drop projectivity of `Y`.
- **G3: universal vector extensions over every ring.**
  - Statement: for every ring `R` and every abelian scheme `A` over `Spec R`, `A` has a universal
    vector extension (1.2(c)) if and only if `H¹(A, O_A)` is a free `R`-module. Its rank is then
    the relative dimension, which is therefore constant.
  - Route for "if": the filed steps (1)–(6) of 1.2(e), with three replacements:
    - step (2) uses ASAM §A0.3(1) (`O_T ≅ π_*O_{A_T}` universally) instead of (Rig) and (BC) in
      degree 0;
    - step (3) uses ASAM §A4.4(1) (`R¹π_*O_A` locally free, commuting with every base change) and
      the freeness hypothesis, instead of (BC) and the lower bound;
    - step (4) uses ASAM §A4.4 (primitivity through the exterior structure compatible with products
      and pullbacks).
  - Route for "only if": a splitting determines a linear form `σ ∘ i` on the kernel. Two cocycles
    with the same form differ by a normalised trivialisation. Pushing `E` out along a linear form
    gives a `𝔾_a`-torsor, hence a cocycle by 1.2(a). So `H¹(A_T, O) ≅ Tⁿ` naturally.
  - The filed 1.2(e) (free flat modules, (BC)) and (UV) (principal ideal domains) are special
    cases.
  - Whether `E(A)` of ASAM §A4.2, with a basis, is a universal vector extension in this sense is
    the filed comparison. The design decides whether to prove it.
- **G4: models over henselian `(R, pR)`.**
  - Statement: let `p` be prime and `(R, pR)` a henselian pair. Let `k = R/pR` be Noetherian with
    every finite projective `k`-module free (for example a field or a principal ideal domain). Let
    `(A, D, P)` be a dual pair over `Spec k` (for `k` a field, every abelian variety has one, Part I
    2.4 (existence)). Then:
    - `A × D` lifts to an abelian scheme `B` over `R` (G1′);
    - `B` has a universal vector extension (G3, since `H¹(B, O_B)` is finite projective, hence free
      by Nakayama over `pR ⊂ Jac(R)`);
    - `A` is a retract of `B_k` as in (H2).
  - Weak completeness, dagger-finiteness and regularity of `p` are not needed. They enter (Mod)
    only through 3.5(d), Addition 5(b) and Addition 5(c).
  - In the same way, the free-modules clause of Addition 5(c) needs only `R` Noetherian with `p` in
    its Jacobson radical, not regularity of `p`.
- *(BC) is a specialisation of JacobianChallenge §C.2.*
  - Grauert there holds for every reduced locally Noetherian base and every proper flat `f` with
    coherent flat `F`.
  - Cohomology and base change, through the perfect complex of the same section, gives every base
    change.
  - The design should state (BC) as that specialisation, with the hypotheses written out, not as a
    new theorem.

## Suppliers

On main (all earlier than this part):

- **AbelianSchemesAndArithmeticModuli (ASAM).**
  - §A0.3(1) (universal functions);
  - §A1.2 (rigidity over arbitrary bases, clauses (1)–(4); home of Addition 1);
  - §A1.3 (invariant differentials);
  - §A2.5 (polarisations, for G1);
  - §A3.6 (`K(L)`, its rank `χ²`, theta groups);
  - §A4.2 (`E(A)`, comparison only);
  - §A4.4 (exterior structure of `H*(A, O)`, local freeness and base change);
  - §§A4.7, A4.8, A4.12 (the other lifting statements, named in 2.4(b) as different statements).
- **SchemeAndStackFoundations (SSF).**
  - §0.14 (henselian pairs: *henselian_pair_characterisations*, *henselian_pair_permanence*,
    *henselian_smooth_lifting*);
  - §1.15 (torsors, *Torsor.flat_of_flat*; home of Addition 7);
  - §1.31 (*Stacks.henselian_essSurj*: lifting objects of smooth algebraic stacks with quasi-affine
    diagonal over any henselian pair);
  - §§2.3, 2.6 (*ample_serre_vanishing*), 2.9, 2.10 (*quasiCoherent_topology_comparison*);
  - §3.8 (`invariant_differentials`);
  - §4.1 (thickenings, the lifting criterion, *smooth_lifting_torsor*);
  - §4.6 (*deformations_of_smooth_schemes*; home of Addition 2);
  - §4.14 (*hilbert_quot_schemes*; home of Addition 3);
  - §5.4 (projective bundles; home of Addition 4).
- **JacobianChallenge** §C.2: flat base change, the perfect complex, semicontinuity, cohomology and
  base change, Grauert.
- **AlgebraicModuliForArithmeticGeometry**:
  - §1.4 (*amplePowersAndFixedTwists*);
  - §7.2 (*universal_functions*, through ASAM §A0.3);
  - §8.4 (Hilbert spaces of proper flat subschemes and their tangent spaces `Hom(I_C, O_C)`).
    §8.4 is not cited in the filing; it states Addition 3(a).
- **AdicSpacesPartIV** §F1.5: weak completions over a complete discrete valuation ring and their
  universal property among weakly complete finitely generated algebras. Home of Addition 5.
- **PadicDifferentialEquationsAndRigidCohomology** §RD.3.38: `A†` henselian along `π`. Home of
  Addition 6.
- **EllipticSurfacesAndUniruledness** §0.4: coherent Künneth, used in Addition 1(7)(b).
- **PELModuli** §§M2.4, M2.8, M5.2: the Siegel stacks `A_{g,D,n}` are smooth over `ℤ[1/(n d_g)]`
  with finite diagonal. These are for G1 and are not cited in the filing.

Open roadmap pull requests earlier in the merge order. Cite them at their heads; the numbering has
moved since the filing.

- DivisorClassesOnSurfacesOverFiniteFields (PR #8015, order 536):
  - §10.1: projectivity (filed "top §1(a)");
  - §10.6: (R₀) (filed "top §5(b)"), in prose only.
- DivisorClassesOnSurfacesOverFiniteFieldsPartII (PR #8589, order 538): §1.1, holding points, `Pic`,
  `H¹`, the Lie algebra, and the paragraph on the identifications with the library's line classes
  and cohomology. The filing calls these "DIV-II §1" and "DIV-II §1(b), (c)". DIV-II §1.1 has no
  lettered clauses, so cite the paragraph.

On the board, earlier in the merge order:

- AbelianDualityAndLifting (Part I, TARGET-AbelianDualityAndLifting, triaged as a design):
  - its paragraph on instance arguments (RigidTheory, (Rig));
  - 1.1 (objects over a base, dual pairs, faithful);
  - 1.2 (AVUpper and AVLower, the lower bound; filed "§2(b)");
  - 2.4 (the class of the dual: (existence), (pair), (swap), (polar));
  - Part I's Addition 1 (ASAM §A1.2 clause (5)).

  Part II follows Part I in the merge order, and Part I follows DIV-II.

Pinned libraries (each checked at the pin):

- Mathlib:
  - `HenselianRing`;
  - `AdicCompletion.flat_of_isNoetherian` (adic completion of a Noetherian ring is flat);
  - `Module.free_of_finite_type_torsion_free` (finite torsion-free modules over a principal ideal
    domain are free);
  - the instance at Mathlib/AlgebraicGeometry/Sites/Fpqc.lean:115 (a surjective, quasi-compact,
    flat morphism is an effective epimorphism; filed in Addition 1(7)(a)).
- Tau Ceti, filed:
  - `AdicCompletion.faithfullyFlat_of_le_jacobson`;
  - `TauCeti.Dagger.weakCompletion`;
  - `TauCeti.Dagger.weakCompletion.faithfullyFlat_piAdicCompletion`;
  - `TauCeti.Dagger.weakCompletion.algebraMap_mem_jacobson`;
  - `TauCeti.Dagger.IsWeaklyCompleteFG.isHausdorff`;
  - `TauCeti.Dagger.IsWeaklyCompleteFG.existsUnique_algHom_comp_ofMvPolynomial_eq`;
  - `TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection` (TauCeti/Algebra/AlgebraicGroup/VectorExtension/Section.lean);
  - the affine Hilbert functor (TauCeti/AlgebraicGeometry/Hilbert/Affine/Representability.lean).
- Tau Ceti, found here and to be cited by the design:
  - `TauCeti.Dagger.weakCompletion` is defined for every commutative ring `O`, every `π ∈ O` and
    every finitely generated `O`-algebra. With `O = ℤ` and `π = p` it is, by definition, the
    filed `B†` for `B` of finite type over `ℤ`: degree growth `deg P_j ≤ c(j + 1)` is linear growth
    over the image of `ℤ`. The design should use it as the carrier of `B†`, not define a parallel
    ring. Its base-free API covers the finitely generated case of Addition 5(a):
    - `TauCeti.Dagger.weakCompletion.quotientPowEquiv` (`W/pⁿW = A/pⁿA`);
    - `TauCeti.Dagger.weakCompletion.isHausdorff`;
    - `TauCeti.Dagger.weakCompletion.algHom_ext` (uniqueness of maps into separated targets);
    - `TauCeti.Dagger.weakCompletion.map` with `map_comp` (functoriality);
    - `TauCeti.Dagger.weakCompletion.isUnit_one_sub_algebraMap_mul` (`1 − pz` is a unit);
    - `TauCeti.Dagger.weakCompletion.adicCompletionEquiv` (the completions agree);
    - `TauCeti.Dagger.weakCompletion.flat_iff_flat_piAdicCompletion`.
  - `TauCeti.Dagger.weakCompletion.isNoetherianRing` and `TauCeti.Dagger.weakCompletion.lift` are
    proved only over the unit ball of a complete ultrametric field.
  - Henselian pairs: `Ideal.henselianRing_of_le` (smaller ideals) and the instance
    `Ideal.henselianRing_radical` (radicals), for 3.5(d).
  - Rigidity:
    `TauCeti.AlgebraicGeometry.AbelianScheme.baseChangeFunctor_map_injective_of_isIso_app`. It gives
    the injectivity of Addition 1(6) along a surjective base change, the case the filing mentions.

The additions, each searched in the libraries, the supplier's own text and all roadmaps (report):

- *Addition 1 (ASAM §A1.2, clauses (6), (7)).*
  - §A1.2 has (1)–(4); Part I adds (5).
  - Rigidity along an ideal in the Jacobson radical of a Noetherian ring, and the lifting of group
    laws of smooth proper deformations of abelian schemes, are stated nowhere. Tau Ceti has only
    the surjective-base-change case above.
  - Record the whole addition.
- *Addition 2 (SSF §4.6, embedded deformations).*
  - The obstruction class of a quotient, in `Ext¹(K, Q ⊗ J)`, is Stacks Remark 99.7.9 (0CZU), which
    no roadmap states.
  - The refinement to `H¹(Z, N) ⊗ J` for regular immersions, the torsor under `H⁰(Z, N) ⊗ J`, the
    comparison (b) with the obstruction of §4.6, and the functoriality (c) are stated nowhere.
  - Record the whole addition; the design may cite 0CZU in its route.
- *Addition 3 (SSF §4.14).*
  - (a), the tangent space of the Hilbert scheme at `h` being `H⁰(Z, N)`, is
    AlgebraicModuliForArithmeticGeometry §8.4 (`Hom_{O_{X_K}}(I_C, O_C)`, which is `H⁰(Z, N)` for
    `N` the dual of the conormal sheaf). Cite it.
  - (b), smoothness at `h` from lifting along small extensions, is the pointwise criterion of
    Stacks Lemma 37.12.1 (02HX) applied to the Hilbert scheme, together with the regular-immersion
    case; it is stated in no roadmap.
  - (c), lifting over a henselian pair through the smooth locus, combines SSF §4.14 and §1.31 and
    is stated nowhere.
  - (b) and (c) are the addition.
- *Addition 4 (SSF §5.4, Euler sequence and first-order motions).*
  - §5.4 has projective bundles and Chern classes but no tangent sheaf of `ℙ^ι` and no Euler
    sequence. Other roadmaps mention the Euler sequence only in Checks, or topologically for `CPⁿ`
    (CharacteristicClasses at PR heads).
  - Tau Ceti has a smooth-manifold version only.
  - Record the whole addition.
- *Addition 5 (ASP4 §F1.5).*
  - (a) For `A` finitely generated over `C`, cite the Tau Ceti API above with `O = C`, `π = p`.
  - The addition is: the predicate "weakly complete over `C` at `p`"; the case of `A` not finitely
    generated over `C`; the extension of ring maps into every ring weakly complete over `f(C)`
    (Tau Ceti's `lift` targets only weakly complete finitely generated algebras over `K°`); the
    nonzerodivisor clause; and the integral clause.
  - (b) The identification of `TauCeti.Dagger.weakCompletion (p : ℤ) B` with the weak completion
    of `B ⊗ ℤ_p` over `ℤ_p` is not stated. Through it, Noetherianity and faithful flatness of the
    completion over `B†` follow from Tau Ceti over the unit ball `ℤ_p`. The identification and the
    dagger-finite clauses are the addition.
  - (c) Whole.
- *Addition 6 (PDERC §RD.3.38).* §RD.3.38(1) has `(A†, πA†)` henselian for `A` finitely generated
  over a complete discrete valuation ring. Tau Ceti has no henselian statement for weak completions.
  The relative form, for any ring weakly complete over a subring at any `p ∈ ℕ`, is the addition.
  Its route is SSF §0.14's characterisation by roots in `1 + I`.
- *Addition 7 (SSF §1.15).* §1.15 has *Torsor.flat_of_flat* only. Smoothness of a torsor under a
  smooth group is stated nowhere: PELModuli M0.9 asserts it in passing for torsors over a field.
  Record the whole clause, with route Stacks Lemma 35.23.29 (02VL).

## Consumers

Board targets that cite this part by filed `§N(x)`:

- CrystalsAndSyntomicWindows Part I (#45401): §§1(a), 1(b), 1(c), 2(b), 2(c), 5(d).
- CrystalsAndSyntomicWindows Part II (#45402): §§1(b), 2(b), 2(c), 2(e).
- CrystalsAndSyntomicWindows Part III (#45403): §§1(a), 1(b), 1(d), 2(b), 2(c), 5(e), and
  Addition 5(b), (c).
- CrystalsAndSyntomicWindows Part IV (#45404): §§1(a), 1(b), 1(c), 2(b), 2(c), 5(e).
- CrystalsAndSyntomicWindows Part V (#45405): §§2(e), 5(e).
- CrystalsAndSyntomicWindows Part VI (#45406): §§2(c), 5(e).
- CrystalsAndSyntomicWindows Part VII (#45407): §§1(a), 5(e).
- AbelianDualityOnToriPartII (#45409): §§2(b), 2(c), 2(e).
- FunctionFieldLeadingTermsPartIII (#45412): §§2(e), 5(e).
- FunctionFieldLeadingTermsPartIV (#45413): §§2(d), 2(e), 3(c), 5(e), through the four closed
  terms of ASM.

Through these the family reaches DIV §10.7, in prose there. NeronModelsAndHeights I–II,
TransferToTheTorus, AbelianDualityOnTori Part I and FunctionFieldLeadingTerms I–II do not cite this
part.

## Sources

- **OAI26lib** (certified, author page; the family's key): OpenAI, the formal library of
  github.com/openai/math, folder lean/OAI at commit 25d68c0. It is Apache-2.0, machine-written and
  unrefereed, and is read as text. Cited by file and declaration, unbackticked, as the filed Source
  lines do. I read the 38 files at that commit through the sources service.
- **OAI26TCD** (certified, author page; the family's key): OpenAI, *The Tate conjecture for divisors
  in positive characteristic*, December 19, 2026 edition, same repository and commit. Provenance
  only. I searched it: it states nothing on universal vector extensions, weak completions or lifting
  of abelian schemes along henselian surjections, as the filing says.
- **Stacks** (certified, open repository):
  - More on Morphisms, Lemma 37.12.1 (02HX), p. 39: smoothness at a point by small extensions with
    the residue field fixed; for Addition 3(b).
  - Descent, Lemma 35.23.29 (02VL), p. 59: smoothness is fpqc local on the base; for Addition 7.
  - Quot and Hilbert Spaces, Remark 99.7.9 (0CZU), p. 22: the obstruction class of a quotient; for
    Addition 2(a).
- The suppliers' own sources carry the theorems cited from them:
  - Lan's thesis and Kottwitz for PELModuli;
  - Bouthier–Česnavičius for SSF §1.31;
  - Nitsure for SSF §4.14;
  - Monsky–Washnitzer, van der Put, Étesse and Elkik for ASP4 §F1.5 and PDERC §RD.3.38;
  - Mumford's *Abelian varieties* and the Stacks project for JacobianChallenge §C.2;
  - Mazur–Messing, Maculan and Illusie for ASAM §A4.2.
- No `needs-references.toml`: every text the filing cites is legally readable and was read.

## Risks

- **Seven additions to roadmaps on main.** Their homes are ASAM, SSF (four sections), ASP4 and
  PDERC. At the design stage they are `gaps` entries. At the package stage the section check applies
  no addition, so Needs lines must cite the home layer (for example "ASAM Layer A1 (…)") and keep
  the exact `§` ids in prose. CSW Part III cites "Addition 5(b), (c)", so the label must survive. The
  two "Addition 1"s of Part I and Part II share the home ASAM §A1.2; keep their clause numbers (5),
  then (6) and (7).
- **Board-only base.** Part I is a board design, with no roadmap PR yet. Its section ids (1.1, 1.2,
  2.4) and class names are those its triage fixed. Until Part I is a PR, citations of it are
  sequencing edges that the section check reports as unresolved; that is not a defect of this part.
  DIV (#8015) and DIV-II (#8589) are draft PRs whose numbering differs from the filing (mapping
  above). Re-read them at their heads.
- **Identification gap.** T1 routes prove the statements for the tree's line classes and
  cohomology. The library's own objects are reached only through DIV-II §1.1's identifications,
  which nothing proves. The statuses must say so, as Part I and DIV-II do.
- **Heavy deformation theory in Layer 2.**
  - The T1 routes of 2.3 and 2.4 rest on Additions 2 and 3: embedded obstructions, their comparison
    with the obstruction of SSF §4.6, smoothness of the Hilbert scheme, and lifting through its
    smooth locus.
  - Addition 2(b), the comparison of two Čech obstruction classes, is the most delicate step and
    has no source.
  - G1 and G1′ give (H1) and 3.5(c) without any of this, through PELModuli and SSF §1.31. Those two
    suppliers rest on Lan and on Bouthier–Česnavičius and are planned, not proved. The design may
    use G1 as the T1 route of (H1) and keep the filed route as the library's (T2) route; it should
    say which.
- **Two notions of universal vector extension.** The cocycle form here and `E(A)` of ASAM §A4.2 are
  not identified by the library. G3 states exactly when the cocycle form exists. The design must
  either prove the comparison or keep it as a remark; it must not use `E(A)`'s properties for the
  cocycle form without one.
- **A second weak completion.** The filed `B†` and Tau Ceti's `weakCompletion (p : ℤ) B` are the
  same subring of the `p`-adic completion. A separate definition would duplicate the library; the
  design should take Tau Ceti's as the carrier in the finitely generated case.
- **`p` not prime.** For composite `p` (and `p = 0` or `1`), the dagger-finite statements are T2:
  the library's route is faithful flatness of the completion over `B†`. Only `p` prime has a T1
  route through ASP4 §F1.5. Keep the split as filed.
- **Acceptance test.** `Suggested.lean` should state the headlines on Tau Ceti and Mathlib carriers
  with simple definitions:
  - (H1)/G1′ on `TauCeti.AlgebraicGeometry.AbelianScheme`, with Mathlib's `HenselianRing` for the
    surjection and a predicate for separation of `p`-torsion;
  - G1 with polarisations;
  - (H2) with weak completeness written out, and `TauCeti.Dagger.weakCompletion` where finitely
    generated.

  The universal vector extension in cocycle form needs a structure (coordinates, splittings); keep
  it free of sorry'd data.
- **Size.** Five sections, four classes with their instances, seven additions and four general
  forms. It is large, but no foundation lies far above the library: every general theorem it uses
  has a home on main or in a draft PR of the family.
