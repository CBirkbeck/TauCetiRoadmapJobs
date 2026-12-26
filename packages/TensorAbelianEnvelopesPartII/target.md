Verdict: part-ii
Name: TensorAbelianEnvelopesPartII
Base: TensorAbelianEnvelopes
Owner: none

# Tensor abelian envelopes, Part II: composites and transformations of symmetric monoidal maps, lifting a tensor product along a faithful map, and the extension of a symmetric whiskering to a tensor product with pure rectangles

Filed as board issue #45602. It is Part II of an eight-part roadmap:
- Part I, TensorAbelianEnvelopes (#45601), is a claimed target with no brief, design or pull request yet;
- Parts III–VIII (#45603–#45607, #46113) are open targets.

The design reads the whole filed text in `packages/TensorAbelianEnvelopesPartII/filed.md`. This brief records the
verdict and binds the design to the conventions C1–C9 and the notes N1–N4 below. The report
(`reports/TARGET-TensorAbelianEnvelopesPartII.md`) records the searches and the checks.

The most important items:
- **Part II of TensorAbelianEnvelopes.** Part I has strict symmetric tensor products on additive categories with cuts,
  rectangle structures, flatness and exactness, product lengths, symmetric monoidal maps (Sym) and the product of links.
  This part continues in the same direction: what Sym maps do under composition, along transformations and along a
  faithful map, and the theorem that builds a tensor product from a one-sided action.
- **Two independent halves.** §§1–3 are the calculus of maps with a domain carrying Sym: equality, composites, links of
  composites, lifting along a faithful map, transformations, matching, transfer and cancellation. §§4–5 are one theorem,
  the extension theorem 4.5, a headline of the whole family, with its proof.
- **No duplicate and no merge.** No roadmap on main, no open pull request, no board package and neither pinned library
  states maps with a domain carrying Sym, composition of their links, whiskering data on an additive category with
  cuts, or the extension theorem. Every open target that touches these objects is a consumer and cites this part by
  its filed numbering (16 targets, listed under Consumers). Mathlib's general monoidal-functor results are cited as
  comparisons, never restated.
- **The theorem is stated before its proof (C3).** 4.5 is stated in Layer 4 and proved by Layer 5; Layer 5 uses only
  the definitions 4.1–4.4, so there is no cycle.

## Scope

**What this part owns.** Throughout, C, D, E are small additive categories with cuts (AbelianCategoriesWithLength
§1(a)), not assumed abelian; maps are additive functors on a class Dom F of objects containing 0 and closed under ⊞ and
isomorphism (AbelianCategoriesWithLengthPartII §1(a)); tensor products are the strict symmetric additive ones of
TensorAbelianEnvelopes §1(1.1).
- **Equality and composites of symmetric monoidal maps (filed §1).** Equality of maps, of PP actions and of Sym
  structures; the inclusion of a full subcategory closed under ⊗ as a Sym map; the Sym structure of G∘F with
  u = u_G∘G(u_F) and s = s^G∘G(s^F), and the passage of StrictMul, StrictTag, Strict and Rect to composites; the rule
  s(F(im f·im g)) = F(im f)·F(im g) and Rect from subobjects; composition of links of F and G and its rules for
  transport, cuts, sums, subobjects and quotients, tags, products and units; composable triples with uniqueness and
  factorisation; reassociation of triple composites with their Sym structures.
- **Lifting a tensor product along a faithful map (filed §2).** Liftable splitting data; for a total faithful map
  with liftable data, the unique tensor product on C with the given monoid of objects for which (u, s) is Sym, with
  the transport formulas for links; the strict case u = 1, s = 1.
- **Transformations of maps (filed §3).** Identity transformations and their construction, carrying cuts onto cuts,
  the comparison with biproducts, respect of cuts under subobjects, monoidality under StrictMul; identities,
  composites, inverses and whiskering on both sides with the conditions they keep; components on links; matching of
  links along a transformation; transfer of faithful, full, exact, essentially surjective, reflecting, surjective on
  cuts, embedding, equivalence and Rect along an isomorphism of maps; cancellation of the same conditions from
  composites.
- **Whiskering data and the extension theorem (filed §§4–5).** Whiskering data t = (I, XY, b, X ◁ f, X ◁ V) with right
  tensoring, right cylinders and rectangles; the laws (L1)–(L9) for a wide additive subcategory W; the rank test;
  extensions with PureRects; the theorem 4.5 and its complements 4.6 (uniqueness, Biexact, ProductLength); the proof:
  the lifts L_X and R_Y, the rules of the braiding, crossed naturality and sliding, associativity and units, the
  calculus of rectangles B(U, V), the tensor product and the template.

Filed §6 states nothing. It says where the later parts use this one; it belongs in the README's paragraph on
consumers (C1).

**What it does not own.**
- AbelianCategoriesWithLength (Part I of that family) owns additive categories with cuts, images, preimages, exactness,
  biproducts, charges, rank–nullity, lengths and ranked categories.
- AbelianCategoriesWithLengthPartII owns maps, PP actions, the weaker exactness conditions, object-by-object data,
  links and their transport, sums of links, the strict forms, the conditions faithful, full, essentially surjective,
  reflecting, surjective on cuts, embedding and equivalence, transformations and respect of cuts (§1); wide additive
  subcategories, exact actions, tests and covers (C1)–(C5), and the extension, uniqueness and naturality theorems for
  exact actions (§2); reflection, lifting, stability under composition, uniqueness of the PP action and the links of
  subobjects and quotients (§5). In particular composition of maps with Dom(G∘F) and the stability of the conditions
  under composition are its §1(a), (d) and §5(c); this part adds Sym, links of composites and the converse
  (cancellation) statements.
- TensorAbelianEnvelopes (Part I, the base) owns tensor products, rectangle structures, FlatRects, PureRects, tags,
  templates (§2(2.3)), Biexact from FlatRects (§2(2.6)), ProductLength (§4(4.1)), splitting data (§4(4.5)), Sym and its
  Mathlib reading (§4(4.6)), StrictMul, StrictTag, Strict, Rect (§4(4.7)), monoidal transformations (§4(4.8)), the
  monoid of links and its transport criteria (§4(4.9)), the consequences of StrictMul (§4(4.10)) and copies of links
  (§4(4.11)).
- Mathlib owns monoidal, braided and symmetric functors, their composites and monoidal natural transformations in
  general; this part cites them for comparisons (C6).
- Nothing arithmetic enters. No hypothesis names a field, a degree, a bundle or a place.

### Conventions (binding on the design)

- **C1 (part-ii, ids).** The roadmap is "TensorAbelianEnvelopes, Part II: composites and transformations of symmetric
  monoidal maps, lifting along faithful maps, and the extension theorem".
  - Every consumer cites the filed numbering "Part II §N(N.m)" (16 targets, Consumers). So each filed item (N.m)
    becomes the section N.m of Layer N, with its filed clause letters unchanged: 1.1–1.7, 2.1–2.3, 3.1–3.10, 4.1–4.6,
    5.1–5.7; (1.5)(a)–(f), (3.7)(a)–(e), (3.8)(a)–(d), (3.10)(a)–(d), (4.6)(a)–(c), (5.3)(a)–(c), (5.5)(a)–(e).
  - No filed item is renumbered. A new clause takes a new letter at the end of its section.
  - Filed §6 becomes the README's consumers paragraph, not a section.
- **C2 (layers, from the mathematics).** Five layers, each named by its mathematics:
  - Layer 1, composites of symmetric monoidal maps and of their links (1.1–1.7);
  - Layer 2, tensor products lifted along a faithful map (2.1–2.3);
  - Layer 3, transformations of maps: links, matching, transfer and cancellation (3.1–3.10);
  - Layer 4, whiskering data and the extension theorem (4.1–4.6);
  - Layer 5, lifts of whiskering data: braiding, coherence, rectangles and the tensor product (5.1–5.7).

  The dependencies allow this order and force part of it: Layer 3 uses Layer 1 (3.2 compares the bracketings of 1.7;
  3.6(d), (e) use the composite structures of 1.3); Layer 5 uses 4.1–4.4. Layer 2 uses neither Layer 1 nor Layer 3.
  Layers 4–5 use none of Layers 1–3. Inside Layer 1: 1.4 and 1.5(e) use 1.3 (the composite Sym); 1.6 uses 1.5; 1.7
  uses 1.2 and 1.3. Inside Layer 3: 3.2 uses 3.1 and 3.5; 3.6 uses 3.1 and 1.3; 3.8 uses 3.7; 3.9 uses 3.6(c) and
  3.8(d); 3.10 uses only the definitions of 3.1.
- **C3 (the theorem before its proof).** 4.5 states the extension theorem; Layer 5 proves it, and 5.7 is the
  conclusion. The design follows the form of an accepted design on this board (VerticalFluxReduction 3.7(c), "proved in
  5.13(c)"):
  - 4.5's *Needs:* paragraph lists what the statement uses (4.1–4.4 and the suppliers of its terms); its Status reads
    "T1, proved in 5.7 (Layer 5)", and the prose says so.
  - No section of Layer 5 cites 4.5 or 4.6. Layer 5's *Needs:* paragraphs cite 4.1–4.4 only (filed "§4" is these).
  - 4.6 is stated for every pair (⊗, ·) that extends t on W and satisfies PureRects (and, in (c), the rank test), as
    its filed routes allow: (a) uses TensorAbelianEnvelopes §1(1.1), (1.6), (1.15), §2(2.4), (2.6) and
    AbelianCategoriesWithLengthPartII §2(d); (b) uses TensorAbelianEnvelopes §2(2.6); (c) uses the rank test and
    AbelianCategoriesWithLength §4(f). So 4.6 needs neither 4.5 nor Layer 5; 4.5 gives the existence.
  - If the design prefers to record the proof edge, "5.7" on 4.5's *Needs:* line is a forward edge without a cycle.
    The default is the form above.
- **C4 (maps with a domain, mathematically).** As in AbelianCategoriesWithLengthPartII's brief (its C4): a map is an
  additive functor on the full subcategory Dom F. The Lean gives values everywhere and asks the laws on Dom F only.
  - The README states the mathematics on Dom F. The filed encodings ("with zero arrows elsewhere" in 3.2, "elsewhere
    the Lean uses its inverse operation without imposing inverse laws" in 3.6(c)) are Lean notes, not statements.
  - "Dom F ⊂ Dom G" in the filing means ⊆. A transformation F → G already has Dom F ⊆ Dom G (AbelianCategoriesWithLength
    PartII §1(h)), so the hypothesis Dom G ⊆ Dom F of 3.6(c) and of the equivalence and essential-surjectivity clauses
    of 3.9 makes the two domains equal: say so.
  - "For all objects" in a filed statement on values (1.1, 1.3) includes the Lean's values outside Dom F only as an
    encoding. Where a filed equality holds only on Dom F (1.7: "s_(X,Y) for X, Y in the domain"; "G∘j has
    s = s^G for X, Y in Dom G"), keep the restriction.
- **C5 (citing the board-only suppliers).** The base and both AbelianCategoriesWithLength suppliers are on the board
  only: TensorAbelianEnvelopes is a claimed target (#45601), AbelianCategoriesWithLength and
  AbelianCategoriesWithLengthPartII have triage briefs and open design jobs (#46901, #46900). None has a content pull
  request, none is in the merge order.
  - Cite them at their filed numbering, which this filing matches item by item (report), and re-check every citation
    against their designs when these exist.
  - AbelianCategoriesWithLengthPartII's brief (its C1–C2) maps its filed §N(x) to a section L.N(x), and recommends
    1.1 = §1, 2.5 = §5, 3.2 = §2, 3.3 = §3, 4.4 = §4. If its design is accepted first, cite its ids; otherwise cite
    the filed form with this table in the Conventions.
  - While a supplier has no content pull request, follow the form the section check accepts for board-only suppliers
    (the bare form "Name 1.1(f)" on *Needs:* lines, per that brief's C6; if refused, keep them in prose and in the
    layer's Dependencies paragraph). Sign them once they have a pull request.
- **C6 (Mathlib and Tau Ceti comparisons, written here).** The filing reads five items through Mathlib. Each is a
  theorem of this roadmap ("written here"), stated for the maps restricted to their domains, not a restatement:
  - 1.2: Sym of the inclusion of P is `CategoryTheory.ObjectProperty.monoidalι` (identities as structure arrows) and
    the braided instance on `P.ι` in `Mathlib/CategoryTheory/Monoidal/Subcategory.lean`;
  - 1.3: u and s of G∘F are the η and δ of `CategoryTheory.Functor.OplaxMonoidal.comp`, and the composite instances of
    `CategoryTheory.Functor.Monoidal` and `CategoryTheory.Functor.Braided` give the rules. F is read as a functor from
    Dom(G∘F) into the full subcategory Dom G: Tau Ceti's `CategoryTheory.ObjectProperty.monoidalLift` and
    `CategoryTheory.ObjectProperty.braidedLift` are exactly this restriction, with F's comparison isomorphisms;
  - 1.7: the equality of the two Sym structures of a triple composite is the `CategoryTheory.NatTrans.IsMonoidal`
    instance on `(CategoryTheory.Functor.associator F G H).hom`;
  - 2.2: the lifted structure is `CategoryTheory.Monoidal.induced` for `CategoryTheory.Monoidal.InducingFunctorData`
    with identities as associators and unitors and s⁻¹, u⁻¹ as comparison isomorphisms
    (`CategoryTheory.Monoidal.fromInducedMonoidal`), with `CategoryTheory.BraidedCategory.ofFaithful`,
    `CategoryTheory.SymmetricCategory.ofFaithful` and `CategoryTheory.monoidalPreadditive_of_faithful`;
  - 3.6: the `CategoryTheory.NatTrans.IsMonoidal` instances for identities, composites, whiskering on both sides and
    inverses of monoidal isomorphisms (`Mathlib/CategoryTheory/Monoidal/NaturalTransformation.lean`).

  The README cites these by name, verified at the pin (Suppliers), and keeps the filed Compare paragraphs: the
  general Mathlib constructions take products of arrows and braidings as given, where 2.2 obtains them from lifts,
  for a strict monoid of objects and a map not assumed full.
- **C7 (the Checks are kept).** The filed Checks are part of the specification, in the design's own words:
  - §1: Rect from subobjects needs chosen subobjects; the last uniqueness of 1.6 needs G faithful (the zero map);
  - §2: D with only zero objects; fullness is not needed (wide subcategories closed under ⊗ and symmetries);
  - §3: the zero transformation respects cuts but carries them onto cuts only on zero objects; 3.10(a) needs K
    faithful (K = 0);
  - §4: all objects zero; the model case of k-vector spaces kⁿ with W the matrices over a subfield, left tensoring the
    Kronecker product with an identity matrix in lexicographic order, b the permutation matrices, m ◁ V = kᵐ ⊗ V, len
    the dimension, where the extension is the Kronecker product of all matrices. The model was re-checked (report).
- **C8 (M3 is compared only).** The manuscript M3 (key OAI26RHE) is cited by printed number and page, never as a
  route: the opening of Section 5.1 (p. 488, coherence identifications), Definition 5.40 "Cylinders for the right
  action" (p. 507), and the construction of the tensor product in the proof of Theorem 5.39 "Extension of the degree"
  (pp. 507–518). The filed Compare lines of 4.5 and §5 are kept as comparisons.
- **C9 (the Lean's names).** The source library names the objects of this part Whiskering, Laws, RankTest, Extended,
  HasExtension, Whiskering.Available, Lift, Liftable, Seq, Rel, IsId, Respects, Pres (Builder/Whiskering.lean and
  neighbours; Maps/*.lean). Lean names of the roadmap avoid them. The README cites the library by file and declaration
  name (unbackticked), never by line.

### Notes

- **N1 (overloaded words).** "Strict" has three senses: strictly monotone lengths (ranked), the strict forms of
  AbelianCategoriesWithLengthPartII §1(g) and TensorAbelianEnvelopes §4(4.7) (equalities of objects), and strict tensor
  products. "Whiskering" here is the one-sided action t, not Mathlib's whiskering of natural transformations (3.6(d),
  (e) are that). The design says which sense each occurrence carries.
- **N2 (i with two indices).** i_U is the chosen inclusion of a cut; i_l is the isomorphism of a link (α in
  AbelianCategoriesWithLengthPartII §1(f)). Keep the filed distinction or rename one of them.
- **N3 (equalities of objects).** (L1), F(1) = 1 and F(XY) = F(X) ⊗ F(Y) in 2.3, and the strict forms are equalities
  of objects, as in the base. The design uses the base's formal setting for them (TensorAbelianEnvelopes §1, and
  AbelianCategoriesWithLength's C1 for the category).
- **N4 (status words).** Every filed statement is T1: the route is complete from Mathlib, the cited parts and earlier
  items; 2.1 and 3.1 and 4.1–4.4 are definitions. "Written here": the Mathlib comparisons of C6, the uniqueness in 2.2,
  and 4.6. 4.5 is proved in the source library by a closed term (Builder/WhiskeringService.lean, whiskering_available,
  for the class in Builder/WhiskeringTask.lean).

## Final targets

Locators are the filed items (C1). All hypotheses are those of the filed text.

1. **The extension theorem (filed 4.5; family headline).**
   - *Setting.* C has a strictly monotone length len (ranked; AbelianCategoriesWithLength §4(d)); W is a wide additive
     subcategory of C (AbelianCategoriesWithLengthPartII §2(a)). Whiskering data t consist of an object I, a product
     XY of objects, arrows b_(X,Y), arrows X ◁ f for every object X and arrow f, and cuts X ◁ V of XY for cuts
     V ≤ M(Y); f ▷ Y = b_(Y,X′)∘(Y ◁ f)∘b_(X,Y), U ▷ Y = b_(Y,X)(Y ◁ U), R_(X,Y)(U, V) = (U ▷ Y) ∩ (X ◁ V) (4.1).
   - *Hypotheses.* t satisfies (L1)–(L9) for W (4.2): strict unit and associativity of objects; for each X, an exact
     action Y ↦ XY, g ↦ X ◁ g (g ∈ W), V ↦ X ◁ V of W in C; W stable under X ◁ −; unit and associativity of ◁ on W
     and on cuts; b_(X,Y) : XY → YX in W with b_(Y,X)∘b_(X,Y) = 1; the hexagon (L7); interchange (L8) and sliding (L9)
     for arrows of W. And t passes the rank test len(R_(X,Y)(U, V)) = len U·len V for U ≤ M(X), V ≤ M(Y) (4.3).
   - *Conclusion.* There are a tensor product and a rectangle structure on C (TensorAbelianEnvelopes §1(1.1), (1.6))
     with PureRects (§1(1.8) there) that extend t on W (4.4): 1 = I, X ⊗ Y = XY, c = b, 1_X ⊗ g = X ◁ g and
     f ⊗ 1_Y = f ▷ Y for f, g ∈ W, M(X)·V = X ◁ V, U·M(Y) = U ▷ Y and U·V = R_(X,Y)(U, V).
   - *Complements (4.6).* (a) Two pairs that extend t on W with PureRects are equal. (b) Every such pair is Biexact.
     (c) If t also passes the rank test and some object is not zero, such a pair has ProductLength.
   - *Proof (Layer 5).* 5.1 the total PP maps L_X, R_Y; 5.2 (B1), (B2), (H1), (H2); 5.3 crossed naturality N(f, g) and
     sliding S(f); 5.4 associativity and units of L and R on arrows and cuts, and b_(X,I) = 1; 5.5 the rectangle
     calculus of B(U, V), with joins (c), images along sliding arrows (d) and sliding of every arrow (e) from the rank
     test; 5.6 the tensor product f ⊗ g = L_(X′)(g)∘R_Y(f); 5.7 B is a template, PureRects holds, and (⊗, ·) extends t.
2. **Lifting a tensor product along a faithful map (filed 2.2, with 2.1 and 2.3).** Let the objects of C form a monoid
   (XY, 1), D have a tensor product, F : C → D be a total map and (u, s) splitting data for F (TensorAbelianEnvelopes
   §4(4.5)). If F is faithful and the data are liftable (2.1: the arrows s⁻¹∘(F(f) ⊗ F(g))∘s and s⁻¹∘c∘s are values of
   F; automatic for F full), then C has exactly one tensor product with this monoid of objects for which (u, s) is Sym
   on F; its f ⊗ g and c_(X,Y) are the lifts, and (f ⊗ g)^(l·m,n·p) = f^(l,n) ⊗ g^(m,p), c^(l·m,m·l) = c for links.
   The structure is the one of C6 (2.2). Strict case (2.3): F(1) = 1 and F(XY) = F(X) ⊗ F(Y) give splitting data u = 1,
   s = 1, and the lifted structure makes F StrictMul.
3. **Composites of symmetric monoidal maps (filed 1.3, with 1.1, 1.2, 1.4).** For F : C → D and G : D → E with Sym,
   G∘F has Sym with u = u_G∘G(u_F) and s_(X,Y) = s^G_(F(X),F(Y))∘G(s^F_(X,Y)) (the Mathlib composite, C6);
   StrictMul, StrictTag (tags only) and Strict ([abelian], tags, PP) pass to composites; for F with Sym and PP between
   categories with rectangle structures, s_(X,Y)(F(im f·im g)) = F(im f)·F(im g), F has Rect when C has subobjects and
   Dom F is closed under subobjects, links carry products of cuts to products of cuts, and Rect passes to composites
   (1.4). Equality of maps and of Sym structures and the inclusion of a ⊗-closed class are 1.1 and 1.2.
4. **Composition of links (filed 1.5, 1.6, 1.7).** For links l of F and m of G with Y_l = X_m, m∘l = (X_l, Y_m,
   i_m∘G(i_l)) is a link of G∘F that composes transports, comparisons, cuts, sums, subobject and quotient links, tags,
   units and products (1.5)(a)–(f); compositions (l, m, n) are stable under these operations, n is determined by l and
   m, m by l and n, and l by m and n when G is faithful, with the factorisation of 1.6; triple composites reassociate
   with equal domains, values and Sym structures, and composites with an inclusion keep u and s (1.7).
5. **Transformations, matching and transfer (filed 3.1–3.10).** Identity transformations and their converse (3.2);
   naturality of the biproduct comparison (3.3); respect and carrying of cuts under subobjects and epis (3.4);
   monoidality under StrictMul (3.5); identities, composites, inverses and whiskering on both sides, with the
   conditions each keeps (3.6, Mathlib comparison C6); components η^(l,m) on links and their rules (3.7); matching
   l ~ m along η, its stability and the links η⟨X⟩, X^η of an isomorphism (3.8); transfer along an isomorphism of
   faithful, full, exactness, essential surjectivity, reflection, surjectivity on cuts, embeddings, equivalences and
   Rect (3.9); cancellation of the same conditions from composites, and isomorphism-reflection for full faithful maps
   and along links (3.10).

The definitions 2.1, 3.1 and 4.1–4.4 and the items of Layer 5 are the language and the proof of these targets, stated
in full as sections.

### General statements beside the filed ones (principle 3)

None is added; the question was examined item by item (report).
- The filed statements are at the generality of the family's setting: arbitrary small additive categories with cuts,
  arbitrary maps with a domain, arbitrary wide additive subcategories and strictly monotone lengths. No item is a
  special case of a statement the sources or the consumers support.
- The general categorical versions (monoidal functors, their composites and monoidal transformations for arbitrary
  monoidal categories; monoidal structures induced along a faithful functor with given products of arrows) are
  Mathlib's, and are cited as comparisons (C6), not restated.
- 2.2 is not weakened to maps with a domain: a tensor product on C needs F on all objects. 4.5 is not stated without
  a strictly monotone length: the length is what turns the inclusions of 5.5(c), (d) into equalities, and the filed
  route has no other argument.

## Suppliers

- **TensorAbelianEnvelopes (Part I; board target #45601, claimed; base).** Every citation was checked against its
  filed text and matches:
  - §1(1.1) tensor product; (1.6) rectangle structure; (1.7)–(1.8) FlatRects, PureRects; (1.10) tags; (1.15)
    additivity of ⊗ in each factor;
  - §2(2.2) first rules (im(f ⊗ g) = im f·im g); (2.3) templates; (2.4) uniqueness of rectangle structures; (2.6)
    rules under FlatRects and Biexact;
  - §4(4.1) ProductLength; (4.5) splitting data; (4.6) Sym, with its Mathlib reading; (4.7) Rect, StrictMul,
    StrictTag, Strict; (4.8) monoidal transformations; (4.9) the monoid of links and the transport criteria; (4.10)
    consequences of StrictMul; (4.11) copies of links.

  Part I cites this part only in its scope sentence and its §5 Use, so there is no cycle. Cite as C5 says.
- **AbelianCategoriesWithLengthPartII (board brief; design job #46900).** §1(a) maps, composition, the biproduct
  comparison; (b) PP; (c) exactness conditions; (d) consequences and stability under composition; (e) object-by-object
  data; (f) links, transport, sums of links; (g) the conditions and strict forms; (h) transformations; §2(a) wide
  additive subcategories and exact actions, (C1)–(C5) tests and covers, §2(c) extension, (d) uniqueness, (e) naturality;
  §5(a) reflection, (b) lifting, (c) stability, (d)(iii) uniqueness of the PP action, (e) links of subobjects and
  quotients. Transformations are at Maps/Defs.lean of the source library (filed §3 Source line). Its brief lists this
  part as a consumer and plans none of this part's statements.
- **AbelianCategoriesWithLength (board brief; design job #46901).** §1(a) the definition; §4(a) charges (additivity,
  rank–nullity); §4(d) lengths, ranked categories; §4(f) zero cuts and objects in a ranked category (used by 4.6(c) and
  5.5).
- **Mathlib, cited by name (all verified at the pin).**
  - Comparisons of C6: `CategoryTheory.ObjectProperty.monoidalι` and the braided instance on `P.ι`
    (`Monoidal/Subcategory.lean`); `CategoryTheory.Functor.OplaxMonoidal.comp`, `CategoryTheory.Functor.LaxMonoidal.comp`
    and the composite instances of `CategoryTheory.Functor.Monoidal` (`Monoidal/Functor.lean`) and
    `CategoryTheory.Functor.Braided` (`Monoidal/Braided/Basic.lean`); `CategoryTheory.Functor.associator`
    (`Functor/Category.lean`) with its `CategoryTheory.NatTrans.IsMonoidal` instance; `CategoryTheory.Monoidal.induced`,
    `CategoryTheory.Monoidal.InducingFunctorData`, `CategoryTheory.Monoidal.fromInducedMonoidal`
    (`Monoidal/Transport.lean`); `CategoryTheory.BraidedCategory.ofFaithful`, `CategoryTheory.SymmetricCategory.ofFaithful`
    (`Monoidal/Braided/Basic.lean`); `CategoryTheory.monoidalPreadditive_of_faithful` (`Monoidal/Preadditive.lean`);
    `CategoryTheory.NatTrans.IsMonoidal` with its instances `id`, `comp`, `hcomp`, `whiskerLeft`, `whiskerRight` and
    the instance for `e.inv` of a monoidal isomorphism (`Monoidal/NaturalTransformation.lean`).
  - Routes: `CategoryTheory.Limits.prodComparison_natural_of_natTrans` (3.3); `CategoryTheory.Functor.Full.of_iso`,
    `CategoryTheory.Functor.Faithful.of_iso`, `CategoryTheory.Functor.essSurj_of_iso` (3.9);
    `CategoryTheory.isIso_of_fully_faithful`, `CategoryTheory.Functor.Faithful.of_comp`,
    `CategoryTheory.Functor.Full.of_comp_faithful`, `CategoryTheory.Functor.essSurj_of_comp_fully_faithful` (3.10).
  - Nearest statements (Compare of §2): `CategoryTheory.Monoidal.transport`, `CategoryTheory.BraidedCategory.ofFullyFaithful`,
    `CategoryTheory.SymmetricCategory.ofFullyFaithful`, the braided and symmetric instances on
    `CategoryTheory.Monoidal.Transported` (`Monoidal/Braided/Transport.lean`) and on `CategoryTheory.WideSubcategory`
    (`Monoidal/Widesubcategory.lean`).
- **Tau Ceti, cited by name (verified at the pin).** `CategoryTheory.ObjectProperty.monoidalLift` and
  `CategoryTheory.ObjectProperty.braidedLift` (`TauCeti/CategoryTheory/Monoidal/Subcategory.lean`), for the reading of
  F as a functor into the full subcategory Dom G in 1.3 (C6).
- **Additions.** The filed text asks no supplier for an addition, and none is needed.

## Consumers

Board targets that cite this part by its filed numbering (each issue read as data; report):
- **TensorAbelianEnvelopes Part III (#45603):** 1.4.
- **Part V (#45605):** 1.1, 1.3, 1.5, 1.5(c)–(e), 1.7; 2.1–2.3; 3.2, 3.4, 3.6, 3.8, 3.8(b), 3.9, 3.10, 3.10(d);
  and Layers 1–3 as a whole ("Part II §§1–3").
- **Part VI (#45606):** 1.2, 1.3, 1.7; 3.1, 3.2, 3.6.
- **Part VII (#45607):** 1.3.
- **Parts I, IV and VIII (#45601, #45604, #46113):** name 4.5 as a headline of the family in their scope only.
- **CoherentArithmeticCategories:** I (#45712) 1.1, 1.3, 2.2; II (#45713) 1.4; III (#45714) 1.1–1.4; V (#45716) 2.2,
  2.3.
- **PositivePrimitiveCategoriesOfDiagrams (#46074):** 1.1; Layer 3, in particular 3.3, 3.6; 4.1–4.3; 4.5 (taken as
  the theorem behind its §5(5.5), (5.9)(d)); 4.6(a).
- **FunctorsOnRankUltraproducts:** I (#46266) 1.1; II (#46329) 1.1, 1.3, 3.8, 3.8(d); III (#46789) 1.4; IV (#47031)
  1.3.
- **TensorCompatibleDegreeExtensions:** I (#46285) 4.1, 4.3 (cylinders, rectangles and the rank test, compared with
  its carpets); II (#46373) 4.1.

The filed §6 (Use) goes in the README's consumers paragraph: Part III takes 1.4; Part V takes Layers 1–3; Parts VI
and VII use the calculus; the later constructions of tensor products from cylinders take 4.5. None of these
consumers is a supplier of this part. The end goal named in the filing's field "why" is RankAndOrderOfVanishing (open
pull request), through these roadmaps; it stays in prose.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math
  Release preprint, December 19, 2026 edition (M3).
  - Where: the authors' repository openai/math at commit 25d68c0, Apache-2.0, licence class author-page, certified
    (same file and key as in AbelianCategoriesWithLengthPartII).
  - Not refereed; compared only (C8). Printed pages equal page positions.
  - Locators: opening of Section 5.1 (p. 488); Theorem 5.39 "Extension of the degree" (p. 507) and its proof
    (pp. 507–518); Definition 5.40 "Cylinders for the right action" (p. 507).
- **OAI26lib.** OpenAI, the formal library in the same repository at the same commit, folder
  lean/OAI/NumberTheory/BSD/RADCOM/Cat (author-page, certified). Read as text, cited by file and declaration name,
  machine-written. Keyed by Builder/WhiskeringService.lean (whiskering_available).
  - The 15 other files of the filed Source lines were read at that commit: Maps/{Ext, TensorComp, LinkComp,
    Reassociate, TensorLift, Trans, TransLink, Transfer}.lean and Builder/{Whiskering, WhiskeringTask, WhiskerLift,
    WhiskerExist, WhiskerCoherence, WhiskerRects, WhiskerTensor}.lean. Every filed line range lands on the
    declaration it names, and none has a `sorry` or an axiom.
  - Located, of the suppliers: Maps/Defs.lean (transformations), Builder/Wires.lean (wide additive subcategories).
- No book or paper is needed: the routes are the filed ones, and the general monoidal-functor facts are Mathlib's.
- No text is missing, and no references request was made. `packages/TensorAbelianEnvelopesPartII/sources.toml` records
  both keys (0 problems on `sources check`).

## Risks

- **R1 (the base and the suppliers are not designed).** TensorAbelianEnvelopes is a claimed target with no brief;
  AbelianCategoriesWithLength and its Part II have briefs but no designs; none is in the merge order.
  - Their designs may renumber. This brief's citations are to their filed numbering; the design re-checks them (C5).
  - This part must be placed after AbelianCategoriesWithLength, AbelianCategoriesWithLengthPartII and
    TensorAbelianEnvelopes, and before the consumers listed above.
- **R2 (Suggested.lean has no pinned base).** Neither Mathlib nor Tau Ceti has additive categories with cuts, maps with
  a domain, links, strict tensor products in the family's sense, or wide additive subcategories with exact actions.
  - Suggested.lean states the headlines (targets 1 and 2 at least; 3 and 4.6(a) where the definitions allow) against
    minimal simple definitions, with no sorry'd data. Existence of a tensor product is stated in Prop form
    (∃ structures with the listed properties), as the source's HasExtension does.
  - The minimal definitions follow AbelianCategoriesWithLength's C1 (a Mathlib category with `Preadditive`, a zero
    object, binary biproducts and a faithful additive functor to `AddCommGrpCat`, cuts as subgroups) and must agree
    with the Suggested.lean of the base and of the two suppliers once they exist.
  - Target 2 can also be stated in Mathlib's language alone (a faithful additive functor into a symmetric monoidal
    preadditive category, a monoid structure on the objects, isomorphisms u, s with the splitting rules), which keeps
    the acceptance test independent of the family's carriers for that headline.
- **R3 (theorem before proof).** 4.5 is stated in Layer 4 and proved in Layer 5 (C3). A reviewer reading "no forward
  reference to a later layer" strictly may ask for the proof edge; the answer is C3's precedent, or the forward edge,
  which makes no cycle because Layer 5 cites only 4.1–4.4.
- **R4 (encoding).** The library's untyped arrows (one type with source and target), values outside Dom F, the
  "for every arrow f" form of R_Y in 5.1 and the inverse operation without laws in 3.6(c) are encodings. The design must
  keep them out of statements (C4).
- **R5 (equalities of objects).** (L1) and the strict cases are equalities of objects. They are the family's setting
  (N3), justified downstream by Part V's strictification; the design follows the base and does not replace them by
  isomorphisms, which would change the statements the consumers cite.
- **No source risk.** Every source is legal and in the cache.
