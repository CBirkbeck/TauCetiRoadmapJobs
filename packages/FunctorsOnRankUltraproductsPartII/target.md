Verdict: part-ii
Name: FunctorsOnRankUltraproductsPartII
Base: FunctorsOnRankUltraproducts
Owner: none

# Functors on rank ultraproducts, Part II: the tensor product of a rank ultraproduct and symmetric monoidal induced functors; centres, linear structures, labelled copies and finite direct sums of a rank ultraproduct; inverses of isomorphisms of categories and the transfer of linearity

Filed as board issue #46329. It is Part II of the five-part family FunctorsOnRankUltraproducts, each part its own
board target:
- Part I, FunctorsOnRankUltraproducts (#46266): isomorphisms modulo rank zero, right fractions, the universal property,
  induced functors and completeness. Its triage (`design`) is on the board, `packages/FunctorsOnRankUltraproducts/target.md`;
  it has no design yet.
- Part II, this entry (#46329).
- Part III, FunctorsOnRankUltraproductsPartIII (#46789): uniform families of functors and links.
- Part IV, FunctorsOnRankUltraproductsPartIV (#47031): constant and diagonal functors, subquotients, functors back from
  an ultrapower.
- Part V, FunctorsOnRankUltraproductsPartV (#47188): composites of ultrafilters and iterated rank ultraproducts.

The design reads the whole filed text, `packages/FunctorsOnRankUltraproductsPartII/filed.md`, which is the
specification. This brief records the verdict and binds the design to the conventions C1–C10, the general statements
G1–G4 and the notes N1–N4 below. The report (`reports/TARGET-FunctorsOnRankUltraproductsPartII.md`) records the
searches, the check of every filed route and locator, and the consumer census.

The most important items:
- **`part-ii` on FunctorsOnRankUltraproducts.** The filing names itself Part II of that family and continues it in its
  own direction. Every hypothesis is a structure of Part I (functors on families, denominators, the induced functor P̄),
  of AbelianCategoriesWithLengthPartIV (the presentation), or of TensorAbelianEnvelopes and its parts (tensor products,
  rectangles, linear structures, finite biproducts). The board convention gives the later parts of a filed family
  `part-ii` on its Part I.
- **No duplicate, no merge.** Nothing on main, in an open roadmap pull request, in a board package or in the pinned
  libraries states the tensor product, the centre, the linear structures or the finite biproducts of a rank
  ultraproduct, or the inverse of an isomorphism of categories for additive categories with cuts. Every supplier's
  brief (TensorAbelianEnvelopes I, II, V–VIII; AbelianCategoriesWithLength I, II, IV) lists this part as a consumer.
  The open targets that touch these objects are its base, its later parts or its consumers.
- **One filed item belongs to a supplier.** Filed (4.2)(ii), the ℚ-multiple of an arrow, is word for word
  TensorAbelianEnvelopesPartVII 1.29. Filed (4.2)(i) is that part's 1.6 with 1.28 ("recalled" in the filing). The
  design cites both and restates neither (C5).
- **Four general statements.**
  - G1: every statement about C holds for every additive category with cuts with a strict length and a presentation,
    not only for the chosen rank ultraproduct (the base's G1).
  - G2: "every C_i has subobjects" can be weakened to "for almost all i" (the base's G3).
  - G3 (new item 1.6): the rectangle structures of the C_i are needed only for the clauses on families of cuts. The
    rest of §1 holds when each C_i has a tensor product and a length with rk 1 = 1 that is multiplicative on arrows.
  - G4: linear structures over commutative rings (TensorAbelianEnvelopesPartVII G0); and (2.4) for every ring with at
    most one ring map to each ring (new item 2.6).
- **The closing section 5 is not a layer.** It compares with M3 and names the uses. The design also compares M3 Lemma
  5.76 (p. 543) and the paragraphs after Definition 6.28 (p. 556), which treat exactly the tensor product of a rank
  ultraproduct and are not named in the filing (C6).

## Scope

### Why `part-ii`

- The filing is the second of five filed parts of FunctorsOnRankUltraproducts and cites Part I item by item: functors
  on families (1.1) with symmetric monoidal data (1.3), denominators (1.4) with the criterion (1.6), right fractions
  (2.1), the induced functor (3.2), induction on arrows (3.3) and the tests on families (3.4).
- It extends Part I in its direction: from the universal property of a rank ultraproduct to the structures that pass
  through it (tensor products, symmetric monoidal structures of induced functors, centres, linear structures, labelled
  copies, finite direct sums). Its §4 holds three facts on maps with no ultraproduct in them; Part V applies (4.1)
  (Consumers).
- It is not a part of AbelianCategoriesWithLength or of TensorAbelianEnvelopes. Those families define the rank
  ultraproduct (AbelianCategoriesWithLengthPartIV) and the tensor and linear structures (TensorAbelianEnvelopes, its
  Part VII), and list this part as their consumer.
- The base's triage brief already names this part as its Part II and plans none of it ("This part plans none of it.
  Its (1.3) is the definition Part II uses"). As a roadmap: "Functors on rank ultraproducts, Part II: the tensor
  product of a rank ultraproduct, symmetric monoidal and linear structures, finite direct sums, and inverses of
  isomorphisms of categories".

### No duplicate

Searched on main, in the open roadmap pull requests (`roadmaps grep`, `roadmaps overlaps`), in the board's briefs and
packages, and in pinned Mathlib and Tau Ceti (report, "Searches"). Nothing plans the theory of this part. The libraries
own its setting-free forms, which the design cites as comparisons and never re-plans:
- **Mathlib.**
  - Monoidal localization: `CategoryTheory.MorphismProperty.IsMonoidal`, `CategoryTheory.MorphismProperty.IsMonoidal.mk'`,
    `CategoryTheory.LocalizedMonoidal` with its `MonoidalCategory`, `BraidedCategory` and `SymmetricCategory`
    instances, `CategoryTheory.Localization.Monoidal.toMonoidalCategory` with its monoidal and braided functor
    instances, `CategoryTheory.Localization.Monoidal.functorMonoidalOfComp`.
  - Centres and linear localization: `CategoryTheory.CatCenter`, `CategoryTheory.Linear.toCatCenter`,
    `CategoryTheory.Linear.ofRingMorphism`, `CategoryTheory.CatCenter.localization_app`,
    `CategoryTheory.CatCenter.localizationRingHom`, `CategoryTheory.Localization.linear`,
    `CategoryTheory.Localization.functor_linear`, `CategoryTheory.MonoidalLinear`, `map_rat_smul`.
  - Additive functors and finite biproducts: `CategoryTheory.Limits.Bicone`, `CategoryTheory.Limits.isBilimitOfTotal`,
    `CategoryTheory.Limits.biproduct.matrix`, `CategoryTheory.Functor.map_sum`,
    `CategoryTheory.Functor.preservesFiniteBiproductsOfAdditive`.
  - Isomorphisms of categories and linearity: `CategoryTheory.IsoCat`, `CategoryTheory.IsoCat.toEquivalence`,
    `CategoryTheory.Functor.IsIso`, `CategoryTheory.Functor.strictInv`, `CategoryTheory.Functor.asIsomorphism`,
    `CategoryTheory.Equivalence.inverse_additive`, `CategoryTheory.Equivalence.inverseMonoidal`,
    `CategoryTheory.Functor.linear_of_iso`, `CategoryTheory.Equivalence.inverseLinear`, `IsScalarTower`,
    `IsScalarTower.rat`, `Rat.subsingleton_ringHom`.
- **Tau Ceti.** `CategoryTheory.Localization.Monoidal.functorBraidedOfComp`,
  `CategoryTheory.Functor.linear_of_comp_faithful`, and the almost-module instance
  `TauCeti.Almost.BasicSetup.isoModSerre_isMonoidal` with `TauCeti.Almost.Module.instMonoidalCategory`,
  `TauCeti.Almost.Module.instSymmetricCategory`.
- Neither library has categories with cuts, presentations of a rank ultraproduct, strict tensor products on them, or
  the length identity (1.4)(i). The filing's own claims ("Known and own") are confirmed: the stability (1.2), the
  theorem (1.4), the forms with equalities of objects, arrows and cuts for a presentation, and the statements on cuts
  are this part's.

### No merge

Each open target and design was compared by object (report, "Consolidation"):
- **FunctorsOnRankUltraproducts (#46266)** is the base. **Parts III–V (#46789, #47031, #47188)** are later parts and
  consumers: they cite (1.1), (1.3), (1.3)(i), (1.4)(i), (iii), (v), (1.5)(ii), (2.1), (2.3), (2.5), (4.1) and the
  Conventions of this part, and restate none of them.
- **RecordingOnMatchedPairs I (#46392)** is a consumer: its catalytic matching applies (1.1), (1.3)(i), (ii) and
  (1.4)(i) to a rank ultraproduct. **Part II (#46393)** cites this part only through Part I of its roadmap.
- **DESIGN-TensorAbelianEnvelopesPartVII (#47239)** owns linear structures, semilinear maps, restriction of scalars,
  the ℚ-multiple (its 1.29) and finite biproducts under maps (its 2.7–2.10). This part transfers them to rank
  ultraproducts and adds three facts on maps that part does not plan (C5). Shared supplier, not shared theory.
- **DESIGN-TensorAbelianEnvelopesPartVIII (#47899)** owns the facts on finite biproducts (its 4.0(a)–(e)), which §3
  cites.
- **DESIGN-TensorAbelianEnvelopesPartV (#47225), PartVI (#47224)** own lifts along full and faithful maps (V 5.1, 5.2)
  and the quasi-inverse of a full, faithful, essentially surjective map (VI 2.5). (4.1) is the strict inverse of a map
  bijective on objects, which neither plans; it applies V 5.2 and compares with VI 2.5.
- **DESIGN-AbelianCategoriesWithLengthPartIV (#47006)** defines the rank ultraproduct and leaves its tensor product to
  this family (its filed §4(b): the tensor products after Definition 5.41 "have no counterpart" there).
- **TensorCompatibleDegreeExtensions I, II (#46285, #46373)**, **OppositeLengthCategories (#47240)**,
  **PositivePrimitiveCategoriesOfDiagrams (#47877)**, **ProjectionValuedMeasuresOnRankedRingsPartII (#47868)** and
  **SlopeLawsAndMaximisersPartIII (#46191)** share no object (no tensor product of a rank ultraproduct, no centre, no
  finite sums of one). Their issue bodies and briefs do not cite this part.

### What this part owns

Throughout, (C_i)_(i ∈ I) are additive categories with cuts (AbelianCategoriesWithLength 1.1(a)), each with a length,
not assumed strict; U is an ultrafilter on I with no condition; C is an additive category with cuts with a strict
length and a presentation (ob, arr, cut) satisfying rules (1)–(21) of AbelianCategoriesWithLengthPartIV 1.1(b) (G1).
"Fits" is AbelianCategoriesWithLengthPartIV 1.1(a).

- **Layer 1, the tensor product of a rank ultraproduct (filed §1).** Bounded rank of termwise products (1.1); lengths
  of termwise products and the stability of the denominators under ⊗ (1.2); the tensor product of C with equalities
  of objects, arrows and symmetries, existence and uniqueness (1.3); multiplicativity of the length on all arrows,
  biexactness, the rectangle structure with cut(A·B) = cut(A)·cut(B), multiplicative length and apartness (1.4);
  symmetric monoidal structures of induced functors (1.5); the rectangle-free form (1.6, G3).
- **Layer 2, scalars, labelled copies and finite direct sums of a rank ultraproduct (filed §§2, 3).**
  - §2: bounded rank of scalar families (2.1); the ring map ζ from the product of the centres to the centre (2.2);
    linear structures and their compatibility with ⊗ (2.3); rational scalars without subobjects (2.4); labelled copies
    (2.5); scalars for rings with unique ring maps (2.6, G4).
  - §3: finite sums of arrows (3.1); bounded rank of biproducts (3.2); biproducts of C, and the canonical one (3.3);
    lifts, descents, diagonal and matrix arrows, joins and boxes (3.4).
  - The design may make §3 its own layer (it uses nothing of §§1–2; C2).
- **Layer 3, inverses of isomorphisms of categories and the transfer of linearity (filed §4).** The strict inverse of
  a total, full, faithful map bijective on objects and what it inherits (4.1); scalars over ℚ and towers of scalars
  (4.2, with (i), (ii) recalled from TensorAbelianEnvelopesPartVII); semilinearity of isomorphic maps, cancellation
  through a faithful map, lifts and inverses (4.3).
- **Closing section 5 (comparison and use; no statement).** (a) compares §§1–3 with M3, (b) names the uses. It is not
  a layer (C2).

### What it does not own

- **FunctorsOnRankUltraproducts (Part I):** functors on families (1.1) with (F1)–(F6); symmetric monoidal data on them
  (1.3) and the proviso after it; denominators (1.4); the criterion (1.6); right fractions (2.1); the induced functor P̄
  (3.2); induction on arrows (3.3); equality and naturality tested on families (3.4); the localization statement 3.6
  (its G2), used here in comparisons only.
- **AbelianCategoriesWithLength:** additive categories with cuts, images under epis (2.2(f)), lengths and ranked
  categories (4.4(d)), mono and epi by lengths (4.4(f)).
- **AbelianCategoriesWithLengthPartII:** maps, PP maps, links, faithful, full, embeddings, equivalences, strictly
  additive maps, transformations (1.1(a), (b), (f), (g), (h)).
- **AbelianCategoriesWithLengthPartIV:** fitting families, presentations with rules (1)–(21), the rank ultraproduct
  and its existence, the consequences (1.1(f)–(k)), the category 𝒦 (2.2(b)), other index sets (3.3(e)), the use in
  limits of bundles (4.4(d)).
- **TensorAbelianEnvelopes:** strict symmetric tensor products (1.1), apartness (1.2), biexactness (1.5), rectangle
  structures (1.6), tags (1.10), the rules (1.14), (1.16), (2.2), uniqueness and existence of rectangles (2.4), (2.5),
  right exactness (3.3), lengths as a test (3.16), multiplicative length (4.1), (4.2), symmetric monoidal maps and their
  strict forms (4.6), (4.7), links (4.9); the Mathlib comparison 1.20.
- **TensorAbelianEnvelopesPartII:** equality of maps (1.1), composites (1.3), links of isomorphic maps (3.8(d)).
- **TensorAbelianEnvelopesPartV:** lift data and lifts along a full and faithful map (5.1), (5.2).
- **TensorAbelianEnvelopesPartVI:** Hom groups (2.1), quasi-inverses (2.5).
- **TensorAbelianEnvelopesPartVII:** the centre that keeps cuts, linear structures, Compatible, semilinear and linear
  maps, restriction of scalars and Tower (1.1)–(1.4), (1.6), (1.7), (1.9), (1.10), (1.17), (1.23); uniqueness of
  ℚ-structures (1.28, the filed Check); the ℚ-multiple (1.29, the filed device); finite biproducts and their arrows
  under maps (2.1), (2.2), (2.7)–(2.10).
- **TensorAbelianEnvelopesPartVIII:** the facts on finite biproducts 4.0(a)–(c).
- **The later parts own:** uniform families and links (Part III); constant and diagonal functors, subquotients, functors
  back from an ultrapower (Part IV); iterated ultraproducts (Part V). This part plans none of it.

### Neighbours (comparisons, not owners)

- **ModularRepresentationSemisimplification** (open pull request #7046) uses an ultraproduct of tensor categories of
  representations in its route to abelian envelopes. It is another construction (no cuts, no lengths). Prose only, if at
  all.
- **MetricUltraproductsOfNormedRings** (#7675) and **ContinuousRankLatticesAndFiltrations §11.4** (#6941) are
  ultraproducts of normed rings and of rank lattices: other objects.
- **EnhancedDerivedSheaves** and **TensorTriangularGeometryDictionary** cite Mathlib's monoidal localization for derived
  and tensor triangulated categories: other objects.

### Conventions (binding on the design)

- **C1 (ids: the filed numbers are kept).** FunctorsOnRankUltraproducts III–V and RecordingOnMatchedPairs I cite the
  filed numbers (report, "Consumer census"): §1(1.1), (1.3), (1.3)(i), (ii), (1.4), (1.4)(i), (iii), (v), (1.5),
  (1.5)(ii); §2(2.1), (2.3), (2.5); §4(4.1); and the Conventions.
  - So filed (n.m) is item n.m, with its clauses (i)–(v) unchanged: 1.1–1.5, 2.1–2.5, 3.1–3.4, 4.1–4.3.
  - The Conventions stay a section of the README under that name (Part V cites "Conventions").
  - New items take the next free number in their section: **1.6** (G3), **2.6** (G4(b)). Filed items are never
    renumbered.
  - The closing section keeps the id 5 with labelled paragraphs (a), (b).
  - The README publishes once the table "filed (n.m) is item n.m".
- **C2 (layers from the mathematics; §5 is not a layer).**
  - Three layers, named by their mathematics: Layer 1, "the tensor product of a rank ultraproduct" (§1); Layer 2,
    "scalars, labelled copies and finite direct sums of a rank ultraproduct" (§§2, 3); Layer 3, "inverses of
    isomorphisms of categories and the transfer of linearity" (§4). The design may split Layer 2 into §2 and §3,
    each named by its mathematics.
  - The filed "Layer 4: the manuscript and the use" states nothing and is named after a source. It becomes the closing
    section 5, outside the layers, with no line of needs.
  - The item graph has no cycle and no edge to a later item (checked; report): §1 uses only the suppliers and earlier
    items of §1; §2 uses §1 ((2.3) uses 1.3, (2.5) uses 1.3 and 1.4(v)); §3 uses only the suppliers; §4 uses only the
    suppliers and earlier items of §4. Inside (1.4) the order (i) → (ii) → (iii) → (iv) is forced, since (iii) needs
    the right exactness that (ii) gives.
- **C3 (citations of the family and the other board-only roadmaps).**
  - Every supplier is board-only: FunctorsOnRankUltraproducts (triage brief, no design), AbelianCategoriesWithLength,
    its Parts II and IV, TensorAbelianEnvelopes and its Parts II and V–VIII (designs on the board, blocked). None is on
    main, in an open roadmap pull request or in the merge order.
  - Cite them by the ids of their briefs. On *Needs:* lines and in Dependencies paragraphs use the bare form that the
    section check accepts for board-only suppliers: the folder name before each id, no section sign
    ("TensorAbelianEnvelopesPartVII 1.29; TensorAbelianEnvelopesPartVIII 4.0(c)"). Never a pointer item, never a
    signed board-only citation in a Dependencies paragraph or a Conventions bullet that contains the *Needs:* marker.
    Prose keeps §. Re-check every citation when the suppliers' designs land, and sign a name once it has an open
    roadmap pull request.
  - The ids, filed citation first:

    | filed citation | id in the supplier's brief |
    |---|---|
    | FunctorsOnRankUltraproducts Part I §N(N.k), Check of §N | FunctorsOnRankUltraproducts N.k, Check of N (its C1); its G2 is 3.6 |
    | AbelianCategoriesWithLength Part I §2(f), §4(d), (f) | AbelianCategoriesWithLength 2.2(f), 4.4(d), 4.4(f) (the base's C3 table) |
    | AbelianCategoriesWithLength Part II §1(a), (b), (f), (g), (h) | AbelianCategoriesWithLengthPartII 1.1(a), (b), (f), (g), (h) |
    | AbelianCategoriesWithLength Part IV Conventions, §1(a)–(k), rules (n), §2(b), §3(e), §4(d) | AbelianCategoriesWithLengthPartIV Conventions, 1.1(a)–(k), rule (n) of 1.1(b), 2.2(b), 3.3(e), 4.4(d) |
    | TensorAbelianEnvelopes Part I §k(k.m), Check of §4 | TensorAbelianEnvelopes k.m, Check of 4; its comparison with Mathlib is 1.20 |
    | TensorAbelianEnvelopes Part II §1(1.1), (1.3), §3(3.8)(d) | TensorAbelianEnvelopesPartII 1.1, 1.3, 3.8(d) |
    | TensorAbelianEnvelopes Part V §5(5.1), (5.2) | TensorAbelianEnvelopesPartV 5.1, 5.2 |
    | TensorAbelianEnvelopes Part VI §2(2.1), (2.5) | TensorAbelianEnvelopesPartVI 2.1, 2.5 |
    | TensorAbelianEnvelopes Part VII §1(1.m), §2(2.m) | TensorAbelianEnvelopesPartVII 1.m, 2.m |
    | TensorAbelianEnvelopes Part VII §1, Check (uniqueness over ℚ) | TensorAbelianEnvelopesPartVII 1.28 |
    | TensorAbelianEnvelopes Part VII, the device after (1.27) | TensorAbelianEnvelopesPartVII 1.29 |
    | TensorAbelianEnvelopes Part VII §2, route of (2.10) | TensorAbelianEnvelopesPartVII 2.10 (its route) |
    | TensorAbelianEnvelopes Part VIII §4, known facts (a)–(c) | TensorAbelianEnvelopesPartVIII 4.0(a)–(c) |

  - The roadmap names are the folder names. Never write a name followed by a comma and a locator word ("Part",
    "Theorem").
  - In this README "Part I" alone means FunctorsOnRankUltraproducts, as filed. An item cited with no roadmap name is an
    item of this part (filed Conventions).
- **C4 (the formal setting is the family's).**
  - The setting of AbelianCategoriesWithLength (its C1) and the strict tensor product of TensorAbelianEnvelopes 1.1
    hold; maps are AbelianCategoriesWithLengthPartII 1.1(a); a linear structure is a ring map to Z(C)
    (TensorAbelianEnvelopesPartVII 1.2, 1.6). This part invents no second form.
  - It needs from the setting: the type of all arrows and total composition and addition (the families of §3 and the
    sums of (3.1)); equality of objects and arrows ((1.3)(i)–(iii), (3.3), (4.1)(i)).
  - Every "remark in standard terms" of the filing (monoidal localization, braided lifting, linearity of a
    localization, preservation of biproducts, strict inverses) is a comparison written here. They read 𝒦 through the
    base's 3.6 and need 𝒦 as a Mathlib category with the termwise monoidal or linear structure (R3). No route uses
    them (filed Conventions).
- **C5 (supplier items are cited, not restated; the library forms are comparisons).**
  - (4.2)(i) is TensorAbelianEnvelopesPartVII 1.6 with 1.28, and (4.2)(ii) is TensorAbelianEnvelopesPartVII 1.29: both
    stay as recalled pointers under their ids, with no route of their own.
  - The first claim of (4.2)(iii), Tower for ℚ → K, is TensorAbelianEnvelopesPartVII 1.29 read at identities. Write it
    as such. The identity and transitivity of Tower, and (4.2)(iv), are not planned there and stay here as filed.
  - (2.4)'s uniqueness is TensorAbelianEnvelopesPartVII 1.28, cited.
  - (3.3), (3.4) are the forms for arr on families of TensorAbelianEnvelopesPartVII 2.7–2.10 for maps; cite those as
    the comparison, as filed.
  - Should TensorAbelianEnvelopesPartVII's or TensorAbelianEnvelopesPartV's design add any of (4.1)–(4.3) before this
    design runs, cite it there instead.
- **C6 (M3 and the library are compared only).**
  - OAI26RHE (M3) is cited by printed number and page, never as a route:
    - Definition 5.41 and the two paragraphs after it (pp. 507–508), as filed;
    - add Lemma 5.76 "The ultraproduct of rank categories" (p. 543): the Serre quotient of tensor rank categories over
      ℚ is again a tensor rank category;
    - add the paragraphs after Definition 6.28 (p. 556): the tensor product passes to the ultraproduct by descent in
      each variable separately, the route of (1.3)(b), (c).
  - (a) of the closing section compares them. Base Part I §6(a) already compares Definition 5.41 with Part I.
  - OAI26lib is cited by file and declaration name, never by line (N1).
- **C7 (homonyms; the README says each once).**
  - "Tensor product" is the strict symmetric one of TensorAbelianEnvelopes 1.1. Mathlib's `MonoidalCategory` is its
    comparison (TensorAbelianEnvelopes 1.20).
  - Z(C) is the centre that keeps cuts (TensorAbelianEnvelopesPartVII 1.1), a subring of `CategoryTheory.CatCenter`,
    not Mathlib's Drinfeld centre `CategoryTheory.Center`.
  - "Linear", "Compatible", "Tower" are TensorAbelianEnvelopesPartVII's; `CategoryTheory.Linear`, `MonoidalLinear` and
    `IsScalarTower` are comparisons.
  - "Isomorphism of categories" in (4.1) means a total, full, faithful map bijective on objects, Mathlib's
    `CategoryTheory.Functor.IsIso`. An equivalence alone does not give it.
  - "Link" in §4 is AbelianCategoriesWithLengthPartII 1.1(f) (a model of F(X)); Part III's links at fitting families
    are another notion.
  - The filing uses U for the ultrafilter and for a cut in (1.4) and (4.1)(iv), and J for (ob, arr), for a finite set
    in §3 and for a map in (4.3). The design gives each its own letter.
  - "Fits" is AbelianCategoriesWithLengthPartIV 1.1(a). "Rank ultraproduct" is that roadmap's presentation notion;
    M3's is a Serre quotient.
- **C8 (the acceptance test).** `Suggested.lean` states, with `sorry`, no sorry'd data and no `set_option`:
  - (1.3) in Prop form: under its hypotheses there is a tensor product on C with (i)–(iii), and any two tensor products
    with (i)–(iii) are equal;
  - (1.4)(i), (ii): for every tensor product on C with (1.3)(i), (ii), len(a ⊗ b) = len a·len b for all arrows, and C
    is biexact; state it also under G3's hypothesis (1.6);
  - (1.5)(ii): for every total map F : C → D with F(ob X) = P(X) and F(arr f) = P(f) on fitting families, there is
    exactly one symmetric monoidal structure on F with unit u and s̄(ob X, ob Y) = s(X, Y);
  - (3.3), first claim: ob(s) with arr of the inclusions and projections is a biproduct;
  - (4.1)(i) as existence and uniqueness of a total map G with F∘G = id_D and G∘F = id_C;
  - optionally (2.2) (existence and uniqueness of ζ as a ring map) and (4.3)(ii).

  How to state them:
  - A tensor product, a linear structure and a symmetric monoidal structure are data: quantify over them, or state
    existence; never a sorry'd instance.
  - The definitions come from the `Suggested.lean` of AbelianCategoriesWithLength, its Parts II and IV,
    TensorAbelianEnvelopes, TensorAbelianEnvelopesPartVII and FunctorsOnRankUltraproducts. Restate them with identical
    bodies, or import them, as those designs decide. Do not invent a second form.
  - Lean names live in the roadmap's namespace and avoid the source library's (`instTensor`, `descSym`, `center`,
    `upStack`, `FitsStack`, `inverse`, `ObBijective`, `Tower`, `semiLinear`).
  - Import only the Mathlib modules needed.
- **C9 (the Checks are kept).** The filed Checks are part of the specification, in the design's own words. Each was
  re-verified (report):
  - §1: the principal case of (1.2); zero arrows in (1.4)(i); rk 1 = 1 forces a nonzero object; the skeleton of finitely
    generated abelian groups, where tensoring with ℤ/2 is not biexact while (1.4)(ii) holds for C; the spaces k^m with
    length dim/n, where X_n = kⁿ has rank 1 and X_n ⊗ X_n rank n, so multiplicativity cannot be dropped from (1.1);
    P = (ob, arr) returns the identity of C.
  - §2: two copies of the spaces k^m along U principal at the first index, ζ(0, 1) = 0, so ζ need not be injective.
  - §3: J empty and J with one element; the total binary sum of id_Y and id_X in End(X) is the encoding of the total
    operations (AbelianCategoriesWithLengthPartIV Conventions), a Lean note.
  - §4: the identity with identity structure arrows; forgetting the label on two copies of each k^m is full, faithful
    and surjective on objects but not injective, so bijectivity on objects cannot be weakened; over ℚ(i) with σ the
    conjugation and J the zero map to the zero category, (4.3)(ii) needs J faithful.
- **C10 (status words).** Every filed status stands, and the report checked each route:
  - T1: (1.1)–(1.5), (2.1)–(2.5), (3.1)–(3.4), (4.1)–(4.3);
  - recalled: (4.2)(i), and now (4.2)(ii) (C5);
  - "written here" and "deduced here", kept: the uniqueness in (1.3), (1.5)(ii), (2.2), (2.3), (2.5), (4.1)(i), (v);
    the factorisation in (2.2); the remarks in standard terms; the comparison with TensorAbelianEnvelopesPartVI 2.5 in
    (4.1)(ii); the sentence on the composites in (4.1)(v); the last claim of (4.3)(iv); the extension to every
    presentation (G1); the Checks;
  - G1–G4: T1 with the routes below;
  - the closing section 5: comparison.

### Notes

- **N1 (the library's form, for Lean notes only).**
  - The chosen rank ultraproduct is `UP U C`, with the existence class `UPTheory` and `[Small.{1} ι]` as instance
    arguments of every declaration of §§1–3.
  - The tensor product is `instTensor` (UP/Tensor.lean), built in the namespace `Put` from `preR`, `preL` and
    `PreFun.desc`; the symmetric monoidal structure of P̄ is `descSym` (UP/DescSym.lean); rectangles and the
    multiplicative length are `instRectangle` and a `ProductLength` instance (UP/Rectangle.lean); biexactness, ζ
    (`center`), linear structures and tags are in UP/Extras.lean; biproducts are `upStack` (UP/Stack.lean,
    UP/StackOps.lean).
  - §4 is Cat/Maps/Inverse.lean (`ObBijective`, `inverse`), Cat/Linear/TowerBasic.lean, Cat/Linear/Transfer.lean.
  - None of this enters a statement, and the statements are for every presentation (G1).
- **N2 (Mathlib and Tau Ceti locators).** Every filed Mathlib and Tau Ceti file and line range lands on the declaration
  it names at the pins (report). The README cites full declaration names, never line numbers. Write them in full:
  - the braided and symmetric structures of Localization/Monoidal/Braided.lean are anonymous instances
    (`BraidedCategory (LocalizedMonoidal L W ε)`, `SymmetricCategory (LocalizedMonoidal L W ε)`); cite them as the
    instances on `CategoryTheory.LocalizedMonoidal`, not as `BraidedCategory`, `SymmetricCategory`;
  - `LocalizedMonoidal` is `CategoryTheory.LocalizedMonoidal`, while `toMonoidalCategory` is
    `CategoryTheory.Localization.Monoidal.toMonoidalCategory`;
  - the filed "Module.instMonoidalCategory", "Module.instSymmetricCategory" are `TauCeti.Almost.Module.instMonoidalCategory`,
    `TauCeti.Almost.Module.instSymmetricCategory`;
  - `CategoryTheory.Functor.preservesFiniteBiproductsOfAdditive` is an instance.
- **N3 (likely later consumers).** The filing's "Why" names a roadmap on limits of categories of bundles along
  ultrafilters (through AbelianCategoriesWithLengthPartIV 4.4(d)). It is filed nowhere (the base's N3). Prose only. The
  end goal is RankAndOrderOfVanishing (open pull request #7620).
- **N4 (the chosen rank ultraproduct).** Statements take a presentation with a strict length as a hypothesis (G1).
  AbelianCategoriesWithLengthPartIV 1.1(e) says one exists and 3.3(e) chooses one. Only the Checks need a particular C.
  "I in bijection with a set of the fixed universe" (filed Conventions) is needed only for the chosen one.

## Final targets

Notation as in Scope. In §1 the standing hypothesis (H⊗) is: every C_i has a tensor product (TensorAbelianEnvelopes
1.1), a rectangle structure (TensorAbelianEnvelopes 1.6) and a length multiplicative on it (TensorAbelianEnvelopes 4.1:
len M(1) = 1, len(U·V) = len U·len V); the lengths need not be strict and no C_i is asked to be biexact. Locators are
the filed numbers (C1). The library's declarations are named in N1 and in the report.

1. **Bounded rank (filed (1.1)).** Under (H⊗): the unit family and its identities fit; for fitting X, Y with bounds b,
   b′, X ⊗ Y fits with bound b·b′, and so do the symmetries c_(X,Y); f ⊗ g fits for fitting f, g; A·B fits for fitting
   families of cuts A, B. T1. Library: UP/Tensor.lean `fits_one`, `Fits.mul`, `FitsArr.mul`, `Fits.swap`;
   UP/Rectangle.lean `FitsCut.mul`.
2. **Lengths of termwise products (filed (1.2)).** Under (H⊗), with no subobjects: len arr(f ⊗ g) = len arr(f)·len arr(g)
   for fitting f, g, and rk ob(X ⊗ Y) = rk ob(X)·rk ob(Y). If arr(f) and arr(g) are isomorphisms, so is arr(f ⊗ g): the
   denominators are stable under ⊗; with Part I (1.6) and rules (15), (18) they form a multiplicative class. T1.
3. **Headline (i): the tensor product (filed (1.3)).** Under (H⊗), let every C_i have subobjects (G2: almost every).
   There is exactly one tensor product on C (TensorAbelianEnvelopes 1.1) with (i) 1 = ob(1) and ob(X) ⊗ ob(Y) =
   ob(X ⊗ Y), (ii) arr(f) ⊗ arr(g) = arr(f ⊗ g), (iii) c_(ob X, ob Y) = arr(c_(X,Y)), for fitting families; for it arr
   sends the family of unit identities to id_1. Existence T1 (UP/Tensor.lean `instTensor`, `ob_mul`, `arr_mul`,
   `arr_swap`); uniqueness written here. Comparison (written here, C4): with the base's 3.6, (1.2) is the hypothesis of
   `CategoryTheory.MorphismProperty.IsMonoidal.mk'` for the termwise structure on 𝒦, and (1.3) is a strict form of the
   monoidal structure of `CategoryTheory.LocalizedMonoidal`, for which the comparison isomorphisms of the localization
   functor are identities.
4. **Headline (ii): lengths, biexactness, rectangles (filed (1.4)).** Under (H⊗), with subobjects and the tensor
   product of (1.3):
   - (i) len(a ⊗ b) = len a·len b for ALL arrows a, b of C; rk 1 = 1 and rk(x ⊗ y) = rk x·rk y;
   - (ii) C is biexact (TensorAbelianEnvelopes 1.5), even if no C_i is;
   - (iii) C has exactly one rectangle structure, U·V = im(i_U ⊗ i_V); cut(A·B) = cut(A)·cut(B) for fitting families of
     cuts, and cut sends the family of the M(1) to M(1);
   - (iv) the length of C is multiplicative on it (TensorAbelianEnvelopes 4.1);
   - (v) ob(X), ob(Y) are apart when X_i, Y_i are apart for almost all i.

   T1. Library: UP/Tensor.lean `tensor_unit_rank`, `tensor_length`, `ob_apart`; UP/Extras.lean (the `Biexact` instance);
   UP/Rectangle.lean `instRectangle`, `cut_one`, `cut_mul` and the `ProductLength` instance.
5. **Headline (iii): induced functors are symmetric monoidal (filed (1.5)).** Let D have a tensor product and P be a
   functor on families into D with symmetric monoidal data (u, s) (Part I (1.3)).
   - (i) For fitting X, Y and X′, Y′ equal to them for almost all i, s(X, Y) = s(X′, Y′); no subobjects; this is the
     proviso after Part I (1.3).
   - (ii) Under (H⊗), with subobjects, if P inverts the denominators then P̄ (Part I (3.2)) has exactly one symmetric
     monoidal structure (TensorAbelianEnvelopes 4.6) with unit arrow u and s̄(ob X, ob Y) = s(X, Y). Comparison (written
     here): `CategoryTheory.Localization.Monoidal.functorMonoidalOfComp` and Tau Ceti's
     `CategoryTheory.Localization.Monoidal.functorBraidedOfComp`, with identity comparisons.

   T1; uniqueness written here. Library: UP/DescSym.lean `split_congr`, `descSym`, `desc_unit`, `desc_split`.
6. **The centre and scalars (filed (2.1)–(2.3)).** Z(·) is TensorAbelianEnvelopesPartVII 1.1.
   - (2.1) Scalar families, families of central components and tags of fitting families fit.
   - (2.2) If every C_i has subobjects, there is exactly one map ζ : ∏ Z(C_i) → Z(C) with ζ(z)_(ob X) = arr(z_X) for
     fitting X; it is a ring map, ζ(z) depends only on z up to equality for almost all i, so it factors through the
     ultraproduct of the rings Z(C_i) along U (deduced here). Comparison: `CategoryTheory.CatCenter.localizationRingHom`.
   - (2.3) If every C_i has subobjects and is linear over K, C has exactly one linear structure over K with
     a_(ob X) = arr(a_X), the composite of ζ with the scalars of the C_i, and a·arr(f) = arr(a·f); under (H⊗) with
     Compatible C_i (TensorAbelianEnvelopesPartVII 1.3, 1.17), C with the tensor product of (1.3) is Compatible.
     Comparison: `CategoryTheory.Localization.linear`, `CategoryTheory.Localization.functor_linear`.

   T1; uniqueness and the factorisation deduced here. Library: UP/Extras.lean `Fits.center`, `Fits.sca`, `FitsArr.smul`,
   `center`, `arr_center`, `center_congr`, the `Linear` and `Compatible` instances, `arr_sca`, `arr_smul`.
7. **Rational scalars and labelled copies (filed (2.4), (2.5)).**
   - (2.4) If every C_i is linear over ℚ and C carries a linear structure over ℚ (unique, TensorAbelianEnvelopesPartVII
     1.28), then q_(ob X) = arr(q_X) for fitting X; no subobjects.
   - (2.5) Under (H⊗), with subobjects and tags (TensorAbelianEnvelopes 1.10), C with the tensor product of (1.3) has
     exactly one tag structure with ob(X)(r) = ob(X(r)) and e_r(ob X) = arr(e_r(X)).

   T1. Library: UP/StackOps.lean `arr_sca_rat`; UP/Extras.lean `Fits.tag`, `Fits.enter`, `instTag`, `ob_tag`,
   `arr_enter`.
8. **Finite direct sums (filed (3.1)–(3.4)).** No tensor product and no subobjects.
   - (3.1) arr of termwise finite sums of arrows is the sum of the arr.
   - (3.2) A family of biproducts over a finite set J fits iff all its families of parts fit; then the inclusions,
     projections, lifts, descents, diagonal and matrix arrows and boxes fit.
   - (3.3) For fitting s, ob(s) with arr of the inclusions and projections is a biproduct over J in C; for canonical
     biproducts of fitting families it IS the canonical biproduct of the ob(X^j), with equal totals, inclusions and
     projections.
   - (3.4) arr carries termwise lifts, descents, diagonal and matrix arrows to those for ob(s); cut carries joins of
     families of cuts to joins, and boxes to boxes.

   T1. Comparison: `CategoryTheory.Functor.preservesFiniteBiproductsOfAdditive`, `CategoryTheory.Functor.map_sum`,
   TensorAbelianEnvelopesPartVII 2.7–2.10. Library: UP/Stack.lean, UP/StackOps.lean (N1).
9. **The inverse of an isomorphism of categories (filed (4.1)).** C, D additive categories with cuts, no length. For F :
   C → D total, full, faithful and bijective on objects:
   - (i) F is bijective on arrows and there is exactly one total map F⁻¹ with F∘F⁻¹ = id_D and F⁻¹∘F = id_C as equalities
     of maps (TensorAbelianEnvelopesPartII 1.1); F⁻¹ is again total, full, faithful and bijective on objects;
   - (ii) F⁻¹ is the lift of id_D along F (TensorAbelianEnvelopesPartV 5.2), a quasi-inverse in the sense of
     TensorAbelianEnvelopesPartVI 2.5 with identity isomorphisms;
   - (iii) F⁻¹ is strictly additive if F is;
   - (iv) for F a PP embedding, F is bijective on cuts, F⁻¹ is a PP equivalence, and strictness on subobjects and on
     quotients passes to F⁻¹;
   - (v) tags, symmetric monoidal structures (exactly one (u′, s′) with u∘F(u′) = id, s(F⁻¹X, F⁻¹Y)∘F(s′(X, Y)) = id),
     identity structure arrows, preservation of rectangles and strictness (TensorAbelianEnvelopes 4.7) pass to F⁻¹.

   T1; the uniqueness in (i), (v), the comparison in (ii) and the sentence on composites written here. Comparison:
   `CategoryTheory.Functor.IsIso`, `CategoryTheory.Functor.strictInv`, `CategoryTheory.IsoCat.toEquivalence`,
   `CategoryTheory.Equivalence.inverse_additive`, `CategoryTheory.Equivalence.inverseMonoidal`. Library:
   Cat/Maps/Inverse.lean.
10. **Scalars over ℚ and towers (filed (4.2)).**
    - (i) Recalled: TensorAbelianEnvelopesPartVII 1.6 with 1.28.
    - (ii) Recalled: TensorAbelianEnvelopesPartVII 1.29 (C5).
    - (iii) For C linear over a field K of characteristic 0 and over ℚ, Tower holds for ℚ → K (1.29 at identities);
      Tower holds for the identity of K and is transitive along K → L → R.
    - (iv) Under Tower for K → L, Mathlib's scalar towers hold on all arrows, on each Hom(X, Y) and on Z(C):
      a·(b·f) = (a′b)·f.

    T1. Library: Cat/Linear/TowerBasic.lean.
11. **Linearity under transfer (filed (4.3)).** C, D, E linear over K, L, R; σ : K → L, τ : L → R ring maps; semilinear
    maps as in TensorAbelianEnvelopesPartVII 1.4.
    - (i) If η : F → G is an isomorphism of maps and G is σ-semilinear, so is F.
    - (ii) If J : D → E is faithful and τ-semilinear and J∘F is τσ-semilinear, then F is σ-semilinear.
    - (iii) The lift of a τσ-semilinear F along a full, faithful, τ-semilinear J (TensorAbelianEnvelopesPartV 5.1, 5.2)
      is σ-semilinear.
    - (iv) For F as in (4.1), F⁻¹ is linear if F is; for σ an isomorphism, F⁻¹ is σ⁻¹-semilinear if F is σ-semilinear
      (deduced here).

    T1. Comparison: `CategoryTheory.Functor.linear_of_iso`, `CategoryTheory.Functor.linear_of_comp_faithful` (Tau Ceti),
    `CategoryTheory.Equivalence.inverseLinear`. Library: Cat/Linear/Transfer.lean.
12. **Closing section 5 (comparison and use; no statement).** (a) M3 Definition 5.41 with the two paragraphs after it,
    Lemma 5.76 and the paragraphs after Definition 6.28, against §§1–3 (C6); (b) the uses: tensor structures of the
    source and target of induced functors (Part III), iterated ultraproducts (Part V), the generic comparison of
    AbelianCategoriesWithLengthPartIV 4.4(d), literal inversion (4.1) in Part V.

### General statements beside the filed ones (principle 3)

- **G1, every presentation (a convention on all statements about C; T1).**
  - *Statement.* Every item of §§1–3 holds for every additive category with cuts C with a strict length and a
    presentation of (C_i) along U (AbelianCategoriesWithLengthPartIV 1.1(b)); honest meets are not assumed. The
    chosen rank ultraproduct is one instance.
  - *Why.* The filing says so itself ("written here"), and the routes use only the rules, AbelianCategoriesWithLengthPartIV
    1.1(f)–(k), the strictness of C's length ((1.2), (1.4)(ii)) and Part I, which states its items in this form (its
    G1). Part V compares two rank ultraproducts and needs the general form.
- **G2, almost all i (final clause of the items it weakens; T1).**
  - *Statement.* In (1.3), (1.4), (1.5)(ii), (2.2), (2.3), (2.5), "every C_i has subobjects" can be weakened to "C_i
    has subobjects for almost all i".
  - *Why.* Part I's G3 gives (2.1), (3.2) and (3.4) in this form, and AbelianCategoriesWithLengthPartIV's G2 gives
    subobjects of C. The routes use the chosen monos of the C_i only on a member of U. The structures (H⊗), linear
    structures and tags stay given at every i, as filed, since termwise operations need them at every index; changing
    them off a member of U changes nothing, by rules (1), (2).
- **G3, the rectangle-free form of §1 (item 1.6; written here; T1).**
  - *Statement.* Replace (H⊗) by (H⊗′): every C_i has a tensor product (TensorAbelianEnvelopes 1.1) and a length with
    rk 1 = 1 and len(f ⊗ g) = len f·len g for all arrows f, g of C_i; no rectangle structure. Then (1.1) for objects,
    arrows and symmetries, (1.2), (1.3), (1.4)(i), (ii), the first sentence of (iii), (iv), (v), and (1.5) hold, with
    the filed routes.
  - *Why.* (H⊗) implies (H⊗′) by TensorAbelianEnvelopes 4.2. The filed routes use the rectangles of the C_i only through
    4.2 and in the clauses on families of cuts ((1.1) for A·B, cut(A·B) = cut(A)·cut(B) in (1.4)(iii)). The rectangle
    structure and the multiplicative length of C come from (1.4)(ii) by TensorAbelianEnvelopes 3.3, 2.5, 2.4, as filed.
    So the conclusion "C has again all that is asked of the C_i" holds under the weaker hypothesis. In a C_i with
    subobjects and a strict length, (H⊗′) gives rectangles back (TensorAbelianEnvelopes 3.16(iii), 3.3, 2.5); the gain
    is for non-strict lengths on the factors, which this family allows.
- **G4, rings in place of fields (T1).**
  - *(a) Convention.* (2.1), (2.3) and §4 are stated for commutative rings K, L, R and ring maps σ, τ, following
    TensorAbelianEnvelopesPartVII G0; in (4.2)(iii) "a field of characteristic 0" becomes "a commutative ℚ-algebra",
    and the field extensions of (4.2)(iii), (iv) become ring maps. The filed fields are the instance, and the ids
    stay. No filed route divides by a scalar.
  - *(b) Item 2.6.* Let R be a commutative ring such that any two ring maps from R to a ring agree (ℚ, localizations of
    ℤ, ℤ/n: `RingHom.ext_rat`, `IsLocalization.ringHom_ext`, `RingHom.ext_zmod`). If every C_i is linear over R and C
    carries a linear structure over R, then r_(ob X) = arr(r_X) for every fitting X and r ∈ R; no subobjects. Route:
    r ↦ arr(r_X) is a ring map R → End(ob X) by rules (15), (18), (19), and r ↦ r_(ob X) is one by
    TensorAbelianEnvelopesPartVII 1.6; they agree. (2.4) is the case R = ℚ; its filed route through `map_rat_smul`
    stays as written.

## Suppliers

Each cited supplier statement was read where it stands, in the supplier's brief and filed text on the board (report,
"Supplier contracts"). All are board-only (C3) and must precede this part in the merge order; none is in it yet.

- **FunctorsOnRankUltraproducts** (base; brief `packages/FunctorsOnRankUltraproducts/target.md`, C1 keeps the filed
  numbers): 1.1, 1.3 (with its proviso that s respect equality for almost all i, which (1.5)(i) discharges), 1.4, 1.6, 2.1,
  3.2, 3.2(ii), (iii), 3.3, 3.4, 3.4(ii), 4.3, 6(a), the Checks of §§1, 3; 3.6 (its G2) for comparisons.
- **AbelianCategoriesWithLength** (design #46901, brief): 2.2(f) (images under epis: im(g∘f) = im g for f epi), 4.4(d)
  (lengths, ranked), 4.4(f) (mono and epi by lengths in a ranked category).
- **AbelianCategoriesWithLengthPartII** (design #46900, brief): 1.1(a) maps, (b) PP maps, (f) links, (g) faithful,
  full, embedding, equivalence, strictly additive, (h) transformations and their isomorphisms.
- **AbelianCategoriesWithLengthPartIV** (design #47006, brief): Conventions (total composition and addition), 1.1(a)
  fitting, 1.1(b) the presentation with rules (1)–(21), 1.1(e) existence, 1.1(f) the induction principle for fitting
  cuts, (g) closure, (h) order and lifting, (i) transfer, (j) lengths as limits, (k) subobjects of C; 2.2(b) the
  category 𝒦; 3.3(e) other index sets; 4.4(d) the use in limits of bundles.
- **TensorAbelianEnvelopes** (design #47178, brief; C2 keeps the filed numbers): 1.1, 1.2, 1.5, 1.6, 1.10, 1.14, 1.16,
  2.2, 2.4, 2.5, 3.3, 3.16(iii), 4.1, 4.2, 4.6, 4.7, 4.9, the Check of §4; 1.20 for the Mathlib comparison.
- **TensorAbelianEnvelopesPartII** (design #47189, brief): 1.1, 1.3, 3.8(d). Its consumer list names this part for
  these.
- **TensorAbelianEnvelopesPartV** (design #47225, brief): 5.1 lift data, 5.2 lifts along a full and faithful map. Its
  consumer list names this part for 5.1, 5.2.
- **TensorAbelianEnvelopesPartVI** (design #47224, brief): 2.1 Hom groups, 2.5 the quasi-inverse.
- **TensorAbelianEnvelopesPartVII** (design #47239, brief): 1.1–1.4, 1.6, 1.7, 1.9, 1.10, 1.17, 1.23, 1.28, 1.29;
  2.1, 2.2, 2.7–2.10. Its consumer list names this part for exactly these.
- **TensorAbelianEnvelopesPartVIII** (design #47899, brief): 4.0(a)–(c). Its consumer list names this part for these
  ("§4, known facts (a)–(c)").
- **Mathlib (pinned; all verified at the filed files and lines).** The declarations listed under "No duplicate", and
  `RingHom.ext_rat`, `IsLocalization.ringHom_ext`, `RingHom.ext_zmod` for G4.
- **Tau Ceti (pinned; all verified).** `CategoryTheory.Localization.Monoidal.functorBraidedOfComp`
  (TauCeti/CategoryTheory/Localization/Monoidal/Functor.lean), `CategoryTheory.Functor.linear_of_comp_faithful`
  (TauCeti/CategoryTheory/Linear/LinearFunctor.lean), `TauCeti.Almost.BasicSetup.isoModSerre_isMonoidal`,
  `TauCeti.Almost.Module.instMonoidalCategory`, `TauCeti.Almost.Module.instSymmetricCategory`
  (TauCeti/RingTheory/Almost/Monoidal.lean).
- **Additions.** The filing asks no supplier for an addition, and none is needed. G1–G4 are stated here. The facts of
  §4 that no supplier plans stay here (C5, R5).

## Consumers

Board targets that cite this part by item (issue bodies read as data; filed numbers, C1):
- **FunctorsOnRankUltraproductsPartIII (#46789):** §1(1.1), (1.3), (1.3)(i), (1.4), (1.4)(i), (iii), (v), (1.5)(ii);
  §2(2.1), (2.3), (2.5). Uniform families with symmetric monoidal data, and their induced functors between rank
  ultraproducts.
- **FunctorsOnRankUltraproductsPartIV (#47031):** §1(1.3), (1.3)(i); §2(2.3), (2.5).
- **FunctorsOnRankUltraproductsPartV (#47188):** Conventions, §1(1.1), (1.3), (1.5), (1.5)(ii); §2(2.3), (2.5); §4(4.1)
  (its comparison of iterated and single ultraproducts is total, full, faithful and bijective on objects).
- **RecordingOnMatchedPairs (#46392):** §1(1.1), (1.3), (1.3)(i), (ii), (1.4)(i): catalytic matching in a rank
  ultraproduct of abelian categories with a tensor product, rectangles and a multiplicative length.
- **RecordingOnMatchedPairsPartII (#46393):** through RecordingOnMatchedPairs only.
- **Uses named by the filing (prose):** the roadmap on limits of categories of bundles along ultrafilters (N3), through
  AbelianCategoriesWithLengthPartIV 4.4(d); end goal RankAndOrderOfVanishing (#7620).

## Sources

Every text below was read through the sources service; none is missing, and no references request was made.
`packages/FunctorsOnRankUltraproductsPartII/sources.toml` records both keys (0 problems on `sources check`); the keys
are reused from the base's and the suppliers' packages.

- **OAI26lib.** OpenAI, the formal library in the authors' repository openai/math at commit 25d68c0, folder
  lean/OAI/NumberTheory/BSD/RADCOM/Cat (Apache-2.0; licence class author-page, certified). Machine-written; read as
  text, not built; cited by file and declaration name (N1).
  - Keyed by Cat/UP/Tensor.lean. The other files of the filed Source lines were read at the same commit: UP/DescSym,
    UP/Rectangle, UP/Extras, UP/Stack, UP/StackOps, Maps/Inverse, Linear/TowerBasic, Linear/Transfer (fetched for this
    job), and Tensor/Reg, Stack/Defs, Stack/Length, Stack/Mat (already in the cache).
  - Every filed line range lands on the declarations it names; no file has a `sorry`, an `admit` or an axiom (report).
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math
  Release preprint, December 19, 2026 edition (M3), same repository and commit (author-page, certified). Not refereed;
  compared only (C6). Printed pages equal page positions. Locators: Definition 5.41 and the two paragraphs after it
  (pp. 507–508), Lemma 5.76 (p. 543), Definition 6.28 and the paragraphs after it (p. 556).
- No book or paper is needed. The filed "written here" items and G1–G4 each have a complete route from Mathlib, Tau
  Ceti, the cited suppliers and earlier items (report, "Check of the filed mathematics").

## Risks

- **R1 (the base and the suppliers are not designed; the order).** FunctorsOnRankUltraproducts has a triage brief only;
  AbelianCategoriesWithLength I, II, IV and TensorAbelianEnvelopes I, II, V–VIII have designs on the board, all blocked.
  - Their designs may renumber. This brief cites the ids of their briefs, and the design re-checks them (C3).
  - This part must come after all eleven in the merge order. None of them is in it yet.
  - The tables of C3 are the only place where the base's and TensorAbelianEnvelopesPartVII's conventions differ
    (AbelianCategoriesWithLength ids as N.N(x) or §N(x)); the design follows whatever AbelianCategoriesWithLength's
    design fixes.
- **R2 (Suggested.lean has no pinned base).** Neither library has categories with cuts, presentations or strict tensor
  products on them. The acceptance test restates minimal definitions that must match those of the suppliers'
  acceptance tests (C8), none of which exists yet.
- **R3 (the comparisons with Mathlib need 𝒦 as a Mathlib category).** The remarks in standard terms read (1.3), (1.5),
  (2.2), (2.3), (3.3) through the base's 3.6 on 𝒦 with the termwise monoidal, linear and additive structures.
  AbelianCategoriesWithLengthPartIV's library gives 𝒦 no Mathlib instance (Mathlib has no preadditive or monoidal
  instance on such categories of families). They stay remarks; no route uses them (C4).
- **R4 (restating the library or a supplier).** (1.3) lies on top of Mathlib's monoidal localization, (2.2), (2.3) on
  its centre and linear localization, (3.3) on preservation of biproducts, (4.1) on `CategoryTheory.Functor.strictInv`,
  (4.3) on `linear_of_iso` and `linear_of_comp_faithful`, and (4.2)(i), (ii) are TensorAbelianEnvelopesPartVII's.
  C4 and C5 fix the form: this setting's version, with the citation.
- **R5 (§4 has no ultraproduct in it).** Its natural owners would be TensorAbelianEnvelopesPartV–VII and
  AbelianCategoriesWithLengthPartII, whose briefs do not plan (4.1), (4.3), (4.2)(iii), (iv). It stays here as its own
  layer because Part V cites (4.1) by this part's id and moving it would be an addition to board-only designs. If a
  supplier's design adds any of them first, cite it there (C5).
- **R6 (homonyms and letters).** Strict tensor product against Mathlib's monoidal categories; Z(C) against the Drinfeld
  centre; "linear", "Compatible", "Tower"; two senses of "link"; the letters U and J (C7).
- **R7 (encodings).** The chosen rank ultraproduct `UP U C` with `UPTheory`, the total operations and their value on
  mismatched ends, the canonical biproduct's chosen ordering, and the Lean's values outside a domain are encodings (N1,
  N4, C9).
- **R8 (sources).** The library and M3 are machine-written and unrefereed. No statement rests on them: each has its own
  route, and they are cited as locators and for comparison. Both are legally readable on the authors' repository
  (Apache-2.0).
