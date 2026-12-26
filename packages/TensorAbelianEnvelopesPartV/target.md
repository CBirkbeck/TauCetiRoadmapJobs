Verdict: part-ii
Name: TensorAbelianEnvelopesPartV
Base: TensorAbelianEnvelopes
Owner: none

# Tensor abelian envelopes, Part V: relabelling of objects, shapes and freely built objects, commuting copies, strictification of exact symmetric monoidal maps, and free replacement

Filed as board issue #45605. It is Part V of an eight-part roadmap:
- Part I, TensorAbelianEnvelopes, is an open design job (#47178) on an accepted triage brief;
- Parts II and III are open design jobs (#47189, #47197);
- Part IV (#45604) is a claimed target, and Parts VI–VIII (#45606, #45607, #46113) are open targets.

The design reads the whole filed text in `packages/TensorAbelianEnvelopesPartV/filed.md`. This brief records the
verdict and binds the design to the conventions C1–C11 and the notes N1–N4 below. The report
(`reports/TARGET-TensorAbelianEnvelopesPartV.md`) records the searches and the checks.

The most important items:
- **Part II of TensorAbelianEnvelopes.** Parts I and II have strict symmetric tensor products on additive categories
  with cuts, symmetric monoidal maps (Sym), the monoid of links, composites, lifting along faithful maps and
  transformations. This part continues in the same direction. It removes the remaining non-strictness, which sits in
  the zero object, the sums, the subobjects, the quotients and the commuting copies, and in the functors with respect
  to all of these. It does so by replacing a category by one whose objects are freely built.
- **No duplicate and no merge.** No roadmap on main, no open roadmap pull request, no board package and neither pinned
  library states relabellings of additive categories with cuts, shapes or free shape, strictification of exact
  symmetric monoidal maps with respect to zero, sums, subobjects, quotients and copies, or the free replacement of a
  functor. Every open target that touches these objects is a consumer and cites this part by its filed item numbers
  (Consumers). CoherentArithmeticCategories I has its own strictification, of coherent arithmetic categories over a
  generic category, and it applies (1.1), (1.2) and (5.2)–(5.4) from here.
- **The theorems are stated before their proofs (C3).** Theorems A and B are stated in Layer 3 and proved in 5.9 and
  5.8. Layer 5 uses only the definition 3.1 from Layer 3, so there is no cycle.

## Scope

**What this part owns.** Throughout, C, D, E, A are small additive categories with cuts (AbelianCategoriesWithLength
§1(a)). They are abelian ([abelian], §1(c) there) where said. Tensor products are the strict symmetric additive ones of
TensorAbelianEnvelopes §1(1.1), with tags (1.10) and StrictZero (1.9) where named. Maps are additive functors on a
class Dom F (AbelianCategoriesWithLengthPartII §1(a)). The part owns:
- **Relabelling, zero objects and isofibrations (filed §1).** Relabellings of C by a set O, and the additive category
  with cuts C_O with its total PP embedding into C (1.1), (1.2). The zero-object tests in any additive category with
  cuts, and the rules for sub_X(0), X/M(X), sub_X(M(X)) and X/0 under StrictZero (1.3). Isofibrations of total maps
  (1.4).
- **Shapes and freely built objects (filed §2).** Shapes, sections and free shape (2.1), (2.2). The shape I_C of the
  objects themselves (written here). Homomorphisms, free generation of a shape and of a category (2.3). Sections with
  constraints (2.4). The free shape on any family of generators (2.5). Tag data and models on labels (2.6). The
  category of a shape (2.7). A strict equivalence from a freely generated category (2.8). Replacement by a category
  with StrictZero (2.9).
- **The statements of free replacement (filed §3).** Aliasings (3.1), Theorem A (3.2), Theorem B (3.3), and the
  reading (3.4).
- **Ordered products, interchange and commuting copies (filed §4).** Ordered products in a monoid along lists and
  finite sets (4.1). The interchange m(a,b,c,d) with its row, column and three-fold rules and its action on rectangles
  (4.2). Unzipping (4.3). Tuples (4.4). The equivalence from a category with tags (4.5). The definitions of weaves,
  routes and the arrows they give (4.6), which Part VIII uses.
- **Lifts, replacements, strictification and the proofs (filed §5).** Lift data and the lift along a full and faithful
  map (5.1), (5.2). Replacement along a section of links (5.3), and its strictness (5.4). The shape of links (5.5).
  Strictification (5.6) and strictification in a square (5.7). The proofs of Theorem B (5.8) and Theorem A (5.9).

The filed paragraph "Use" states nothing. It goes into the README's paragraph on consumers.

**What it does not own.**
- AbelianCategoriesWithLength (Part I of that family) owns additive categories with cuts, [subobjects], [quotients],
  [abelian], images, preimages, mono, epi and exactness (§§1–3).
- AbelianCategoriesWithLengthPartII owns maps, PP maps, exactness conditions, object-by-object data, links and their
  transport, the strict forms (§1); copies of a category on other groups and transfer of subobjects and quotients
  (§3); reflection, lifting, stability under composition and the links of subobjects and quotients (§5).
- AbelianCategoriesWithLengthPartIII owns the additive category with cuts built from raw data (§3(a)).
- TensorAbelianEnvelopes (the base) owns tensor products, rectangle structures, StrictZero, tags (§1); splitting data,
  Sym, Strict and the other strict forms of maps, monoidal transformations, the monoid of links, the consequences of
  StrictMul and the copies of links (§4); and the reading of (1.1) as a Mathlib symmetric monoidal preadditive category
  (item 1.20 of its design, by the C3 of its brief).
- TensorAbelianEnvelopesPartII owns equality and composites of maps and links, lifting of a tensor product along a
  faithful map, and transformations with their links, matching, transfer and cancellation (§§1–3).
- The laws of the notions of (4.6) are TensorAbelianEnvelopesPartVIII's (its §§2, 3); that part is a later board target,
  which this part does not cite.
- The strictification of a monoidal category's associators and unitors is StableHomotopyKTheory §4.23's and
  DiagrammaticCoherence's (on main). Here the tensor product is strict from the start (TensorAbelianEnvelopes §1(1.1)),
  so they are comparisons only.
- Nothing arithmetic enters. No hypothesis names a field, a degree, a bundle or a place.

### Conventions (binding on the design)

- **C1 (part-ii, ids).** The roadmap is "TensorAbelianEnvelopes, Part V: relabelling, freely built objects, commuting
  copies, strictification and free replacement".
  - Every consumer cites the filed numbering "Part V §N(N.m)" (Consumers). So each filed item (N.m) becomes the section
    N.m of Layer N: 1.1–1.4, 2.1–2.9, 3.1–3.4, 4.1–4.6, 5.1–5.9. The filed clause labels stay: (2.6)(a), (b);
    (3.1)(i)–(iv); (5.7)(a), (b).
  - No filed item is renumbered. A new item takes the next free number in its layer, and a new clause takes the next
    letter of its section.
  - The filed Route, Check and Compare paragraphs stay with the items they follow.
- **C2 (layers, from the mathematics).** Five layers, each named by its mathematics:
  - Layer 1, relabelling of objects, zero objects and isofibrations (1.1–1.4);
  - Layer 2, shapes, sections and freely generated categories (2.1–2.9);
  - Layer 3, free replacement of a category and of a functor: the statements (3.1–3.4);
  - Layer 4, ordered products, interchange and commuting copies (4.1–4.6);
  - Layer 5, lifts along full and faithful maps, replacement along links, strictification, and the proofs of the
    headlines (5.1–5.9).

  The dependencies allow this order and force part of it:
  - Inside Layer 1, 1.2 uses 1.1, and 1.3 and 1.4 use only the suppliers.
  - Layer 2 uses Layer 1: 2.2 uses the last line of 1.3; 2.6(b) and 2.7 use 1.1 and 1.2.
  - Inside Layer 2: 2.4 uses 2.1–2.3; 2.7 uses 2.6(a); 2.8 uses 2.3, 2.5 and 2.7; 2.9 uses 2.6(b).
  - Layer 3 uses 1.4, 2.2 and the suppliers' strict maps and transformations, and nothing of Layers 4 and 5.
  - Layer 4 uses 2.6 (4.4, 4.5) and not Layer 3.
  - Inside Layer 5: 5.2 uses 5.1; 5.3 uses 5.2; 5.4 uses 5.3; 5.5 uses 2.1 and 5.4; 5.6 uses 2.4, 5.3–5.5; 5.7 uses
    5.5 and 5.6; 5.8 uses 1.4, 2.3, 2.8, 3.1, 5.2–5.7; 5.9 uses 2.8, 2.9 and 4.5.
- **C3 (the theorems before their proofs).** 3.2 and 3.3 state Theorems A and B; 5.9 and 5.8 prove them. The design
  uses the form of TensorAbelianEnvelopesPartII's brief (its C3), which follows the accepted VerticalFluxReduction
  design (its 3.7(c), "proved in 5.13(c)"):
  - the *Needs:* paragraphs of 3.2 and 3.3 list what the statements use (3.1, 1.4, 2.2 and the suppliers of their terms);
    their Status reads "T1, proved in 5.9 (Layer 5)" and "T1, proved in 5.8 (Layer 5)";
  - no section of Layer 5 cites 3.2 or 3.3; 5.8 cites the definition 3.1;
  - 3.4 is a reading of 3.3, with its last sentence an instance of 3.1(iv); its *Needs:* cite 3.1 and 3.3.
  - Recording the proof edges ("5.8" on 3.3's *Needs:*) would be forward edges without a cycle. The default is the form
    above.
- **C4 (the strict form).** The filed paragraph "The strict form" is binding. The statements are equalities of
  objects, of arrows and of functors, and the design never replaces them by isomorphisms. Several consumers apply them
  as equalities: CoherentArithmeticCategories I applies 1.2 and 5.3–5.4, FunctorsOnRankUltraproducts II applies 5.2, and
  TensorAbelianEnvelopesPartVI applies 5.2.
  - The formal setting is the family's. AbelianCategoriesWithLength's brief (its C1) fixes the category, and
    TensorAbelianEnvelopes' brief (its C1) makes strictness mean equalities of objects.
  - "Equality of maps is equality of functors" is TensorAbelianEnvelopesPartII §1(1.1).
  - The design says in its Conventions how an equality of objects enters a statement about arrows: through the
    family's typing of arrows or through `CategoryTheory.eqToHom`, as that setting decides.
- **C5 (maps with a domain, mathematically).** As in AbelianCategoriesWithLengthPartII's brief (its C4) and
  TensorAbelianEnvelopesPartII's brief (its C4): a map is an additive functor on the full subcategory Dom F, and the
  README states the mathematics on Dom F.
  - Lift data (5.1) and sections of links (5.3) give a link for every object, with a condition only on Dom F. The links
    outside Dom F are the Lean's encoding. No statement depends on them.
  - 3.1(i) is stated "for every Z in Dom(F∘P)", as filed.
- **C6 (citing the suppliers).** The filing's own names need translating:
  - "AbelianCategoriesWithLength Part I §n(x)" is AbelianCategoriesWithLength §n(x);
  - "AbelianCategoriesWithLength Part II §n(x)" is AbelianCategoriesWithLengthPartII §n(x);
  - "AbelianCategoriesWithLength Part III §3(a)" is AbelianCategoriesWithLengthPartIII §3(a);
  - a bare "Part I §…" is TensorAbelianEnvelopes, and a bare "Part II §…" is TensorAbelianEnvelopesPartII;
  - "Part VI" and "Part VIII" are later parts, named in prose only and never on a *Needs:* line.

  Written literally, the second and third forms would point into AbelianCategoriesWithLength itself.

  Citation rules:
  - None of the five suppliers has a content pull request, and none is in the merge order. Cite them at their filed
    numbering, which this filing matches item by item (report, "Supplier contracts"), and re-check every citation
    against their designs when these exist.
  - AbelianCategoriesWithLengthPartII's and AbelianCategoriesWithLengthPartIII's briefs (their C1) map a filed §N(x) to
    a section L.N(x), and recommend 1.1 = §1, 2.5 = §5, 3.3 = §3 (Part II) and 3.3 = §3 (Part III). If their designs are
    accepted first, cite their ids. Otherwise cite the filed form and give this table in the Conventions.
  - While a supplier has no content pull request, use the form the section check accepts for board-only suppliers:
    the bare form "Name 3.3(a)" on *Needs:* lines, per the family's briefs. If that is refused, keep the citations in
    prose and in each layer's Dependencies paragraph, signed. Sign them on *Needs:* lines once the supplier has a pull
    request.
  - Never write a roadmap name followed by a comma and a locator word ("Part", "Theorem").
  - **The Mathlib reading of the tensor product is TensorAbelianEnvelopes 1.20, not (1.1).** TensorAbelianEnvelopes'
    brief (its C3) moves the comparison of (1.1) with Mathlib's `CategoryTheory.MonoidalCategory`,
    `CategoryTheory.SymmetricCategory` and `CategoryTheory.MonoidalPreadditive` to a new item 1.20. Three filed items
    here rely on that comparison: the Compare of 3.4, the use of `CategoryTheory.MonoidalCategory.tensorμ` in 4.2, and
    the Compare of 4.6. So:
    - 4.2's *Needs:* lists TensorAbelianEnvelopes 1.20, because 4.2 takes tensorμ in that structure;
    - the two Compare paragraphs cite 1.20 in prose;
    - if the base's design keeps the comparison inside (1.1), cite (1.1).
- **C7 (Mathlib, Tau Ceti and tree comparisons).** Keep the filed comparisons and routes, verified at the pin
  (Suppliers), and add these (each verified at the pin):
  - 1.2: the category C_O is, on arrows, Mathlib's `CategoryTheory.InducedCategory` for ob : O → C, with
    `CategoryTheory.inducedFunctor` fully faithful (`CategoryTheory.fullyFaithfulInducedFunctor`) and the induced
    `CategoryTheory.Preadditive` instance (Mathlib/CategoryTheory/Preadditive/Basic.lean). 1.2 adds the zero label,
    the sums, the cuts and the values of F on the projections.
  - 5.2: Mathlib's `CategoryTheory.Functor.essImage.liftFunctor`, with
    `CategoryTheory.Functor.essImage.liftFunctorCompIso`, lifts a functor along a fully faithful functor. It uses its
    own choice of preimages; 5.2 takes the choice as data (lift data), which is what lets 5.8 choose lifts that are
    strict.
  - 5.3: Mathlib's `CategoryTheory.Functor.copyObj`, with `CategoryTheory.Functor.isoCopyObj`, is exactly the
    replacement of a functor along given isomorphisms F(X) ≅ obj(X), at the level of functors. 5.3 adds the domain, the
    action on cuts and the Sym structure.
  - 1.4: the filed Compare with ModelCategoryTheory/AccessibleLimits §3.2.1 (on main; it plans a definition
    Functor.IsIsofibration). Neither pinned library defines isofibrations. Cite it in prose, never on a *Needs:* line.
  - 3.4: StableHomotopyKTheory §4.23 and DiagrammaticCoherence §2.1 (both on main, read at their sections), and
    `CategoryTheory.FreeMonoidalCategory.subsingleton_hom`, as filed.
  - 4.3 and 4.6: `TauCeti.listTensor`, `TauCeti.listTensorMap`, `TauCeti.tensorPowTensorIso` (braided, constant
    families) and `TauCeti.listTensorPermIso`, `TauCeti.listTensorPermIso_self` (symmetric), as filed. The filed
    specialisation of tensorPowTensorIso to z_l is written here; it needs 1.20 as well.
- **C8 (the Checks are kept).** The filed Checks are part of the specification, in the design's own words:
  - §1: a constant ob onto a zero object makes every object of C_O zero; different labels over one object are
    different, isomorphic objects of C_O;
  - §2: C with the single object 0 = 1 has free shape; 2.5 with I empty; 2.8 has I non-empty because 0 occurs; the
    condition that z is the only label over 0 gives StrictZero in 2.7 and passes to the shapes built in 2.4, 2.5 and 2.7;
  - §3: a strict map keeps the equality X(r) ⊗ Y(s) = Y(s) ⊗ X(r); C = D with the single object 0 = 1; h = 1 in 3.1(iii)
    makes P onto on objects;
  - §4: the category of 4.5 does not have StrictZero (0[0] and 0[1] are different objects over 0), which is why 2.9
    follows 4.5 in the proof of Theorem A;
  - §5: E with the single object 0; the three uses of StrictZero in 5.6; the choice in Step 1 of 5.8 is repaired by
    Step 3.
- **C9 (Lean names and homonyms).** The source library names the objects of this part Relabel, IsoFib, Shape,
  Shape.IsSection, FreeShape, IsHom, Projective, HasGenerators, Word, Test, Closed, FamilyClosed, TagData, TagTuple,
  Keep, IsAliasing, FreeReplacement, Realizes, LiftData, Section, Constraint, Weave and Route. Lean names of the
  roadmap avoid them. The README cites the library by file and declaration name (unbackticked), never by line.
  Homonyms the README must disambiguate once:
  - "generates freely" (the library's Projective) is not Mathlib's `CategoryTheory.Projective`;
  - a "shape" here is a system of labels, not the index category of a diagram;
  - a "section" of a shape (2.2) or of a map (5.3) is not a section of a morphism;
  - "copies" are the tags X(r), not AbelianCategoriesWithLengthPartII's copies of a category on other groups (§3(a)
    there), which 1.2 uses;
  - "realization" in 3.1(iii) is not AbelianCategoriesWithLengthPartIII's realization of seeds;
  - "replacement" (5.3) is not "free replacement" (§3);
  - "strict" has the family's three senses (TensorAbelianEnvelopes' brief, its C8), plus "strict section" in 5.4.
    Say which sense each occurrence carries.
- **C10 (M3 is compared only).** The manuscript M3 (key OAI26RHE) is cited once, by printed page, in the Scope: the
  opening of its Section 5.1 (p. 488), which makes the usual coherence identifications. This part is what the source
  library does instead of that sentence. M3 is never a route.
- **C11 (the chosen arrows of 4.6).** 4.6 fixes a homomorphism, a rectangle or a route "if there is one", and zero
  arrows or zero cuts otherwise. These are definitions by choice with a default, and Part VIII cites them as such. Keep
  them as definitions with the default written out. Say that 4.6 states no law, and that Part VIII proves the laws only
  where the chosen object exists.

### Notes

- **N1 (universes).** The filing reads "small" as the source library's Type 1, and asks the labels of shapes and of
  relabellings to lie in the same universe as the objects. That pin is an encoding. Follow the universe form that
  AbelianCategoriesWithLength's design adopts (its brief, C1 and G2). The construction of 2.5 quantifies over all
  tests only inside a proposition, so it needs no larger universe. Labels, links and families of generators stay in
  the universe of the objects.
- **N2 (status words).** Every filed item is T1: the route written is complete from Mathlib, the cited parts and earlier
  items.
  - Definitions: 1.1, 1.4, 2.1–2.3, the closed relations of 2.4, 3.1, 4.6 and 5.1.
  - A reading: 3.4.
  - Written here: the description of free shape through I_C (2.2), the reading 3.4, the remark on several squares in
    5.7, the Checks, the comparisons of C7, and the routes in the form given.
  - Proved in the source library by closed terms: Theorems A and B, as the two fields of one class
    (Tensor/FreeProvider.lean, freeReplacement; class FreeReplacement in Tensor/FreeReplacement.lean). The README may
    state them as two theorems.
- **N3 (size of A in Theorem B).** 3.1(iii) asks for an object of A over every link of F. In 5.8, A is generated by the
  links of F, which form a set in the universe of the objects. Say so where 5.8 applies 2.8.
- **N4 (direction inside the family).** This part cites TensorAbelianEnvelopes §§1, 4 and TensorAbelianEnvelopesPartII
  §§1–3 only. It cites none of Parts III, IV and VI–VIII. Part VI applies 5.1 and 5.2, and Part VIII applies 4.1–4.3 and
  4.6. Theorems A and B appear in the headline lists of Parts II–IV and VI–VIII, in their scope sentences only.

## Final targets

Locators are the filed items (C1). All hypotheses are those of the filed text.

1. **Theorem A, free replacement of a category (filed 3.2; family headline).** Let C be abelian with a tensor product.
   There are an abelian category A with a tensor product, tags, StrictZero and free shape, and an exact symmetric
   equivalence P : A → C. C is not assumed to have tags or StrictZero, and P is not asserted to be strict. Proved in 5.9:
   4.5 gives tags, 2.9 gives StrictZero, and 2.8 for the family of all objects gives free generators. Composites of
   exact symmetric equivalences are such (AbelianCategoriesWithLengthPartII §5(c), TensorAbelianEnvelopesPartII §1(1.3)).
2. **Theorem B, free replacement of a functor (filed 3.3 with 3.1; family headline).** Let C and D be abelian with tensor
   products, tags and StrictZero, and F : C → D an exact symmetric map (total, PP, Sym), not assumed strict. Then there
   are:
   - an abelian category A with a tensor product, tags, StrictZero and free shape;
   - a strict equivalence P : A → C and a strict map F′ : A → D, both isofibrations (1.4);
   - a transformation α : F∘P → F′ that is an aliasing (3.1).

   An aliasing satisfies:
   - (i) every α_Z is an isomorphism;
   - (ii) α is monoidal;
   - (iii) realization: every isomorphism h : F(X) → Y is α_Z for some Z with P(Z) = X and F′(Z) = Y;
   - (iv) lifting: take E abelian with a tensor product, tags, StrictZero and free shape, strict maps G : E → C and
     H : E → D, and a monoidal isomorphism η : F∘G → H. Then there is a strict J : E → A with P∘J = G, F′∘J = H and
     α_(J(X)) = η_X for every X.

   Proved in 5.8.
3. **Strictification (filed 5.6, 5.7).** Let C, D be abelian with tensor products, tags and StrictZero, let C have free
   shape, and let G : C → D be exact symmetric.
   - 5.6: for every closed set P of links of G (2.4, 5.5) containing a link over every object, there are a strict map
     G′ and a monoidal isomorphism ε : G → G′ with every link (X, G′(X), ε_X) in P. In particular, G is monoidally
     isomorphic to a strict map.
   - 5.7: let E also be abelian with a tensor product and tags, let F : D → E and H : C → E be strict, and let
     η : F∘G → H be a monoidal isomorphism. Suppose each η_X is F(a) for an isomorphism a with source G(X); this holds
     when F is an isofibration. Then G′ and ε can be chosen with F∘G′ = H and F(ε_X) = η_X.
   - (a) The links satisfying the constraint of η form a closed set. (b) The constraint for all links of ε gives the
     square. The remark on several squares (written here): one G′ serves for several η at once when their constraints
     have a common link over every object.
4. **Freely generated categories (filed 2.4–2.9).**
   - 2.4, sections with constraints: let C have free shape and P be a closed relation between objects X and families
     (a_i) of labels of shapes S_i. If every X has some family with P(X, a), there are sections l_i of the S_i with
     P(X, (l_i(X))) for every X.
   - 2.5: over C with StrictZero, every family of objects (g_i) has a shape with labels γ_i over g_i that generate it
     freely (classes of words modulo agreement in every test).
   - 2.6: tag data lift tags along an exact symmetric embedding (a). Models on labels (b): from a monoid of labels O
     with splitting and tag data over an abelian D, and a zero label, there are C and an exact symmetric equivalence
     C → D with objects O and F(a) = ob(a), with StrictZero when the zero label is unique.
   - 2.7, the category of a shape: C_S with the shape's operations on objects and a strict embedding into C, which is
     an equivalence when ob is onto, and which keeps free generators.
   - 2.8: a strict equivalence from a freely generated A with tags and StrictZero, for every family in which every
     object occurs.
   - 2.9: an exact symmetric equivalence from a category with StrictZero.
5. **Commuting copies (filed 4.5, with 4.1–4.4).** Every abelian D with a tensor product has an exact symmetric
   equivalence C → D from an abelian C with a tensor product and tags. The route goes through ordered products (4.1),
   the interchange m and its rules (4.2), unzipping (4.3) and tuples supported on finite sets of labels (4.4).
6. **Lifts and replacements (filed 5.2–5.5).**
   - 5.2, the lift along a full and faithful map: lift data give a map L with Dom L = Dom F and an isomorphism
     λ : J∘L → F. L inherits from F every property in the filed list: totality, closure, faithful, full, essentially
     surjective, exactness, PP and the cut formula, reflection, embedding, equivalence, Sym with λ monoidal, and Rect.
   - 5.3, replacement along a section of links: F^l with γ : F → F^l, and the Sym structure by comparisons κ.
   - 5.4: a strict section gives a Strict F^l.
   - 5.5: the links of an exact symmetric map form a shape, onto by the links ⟨X⟩, whose sections are the strict
     sections.
7. **Relabelling, zero objects and isofibrations (filed 1.1–1.4).**
   - 1.2: a relabelling defines C_O with a total PP embedding into C. It is bijective on arrows and cuts, an equivalence
     when every object is isomorphic to some ob(a), and strictly additive when ob(z) = 0 and the s_(a,b) are identities.
   - 1.3: the zero-object tests, and the StrictZero rules.
   - 1.4: the definition of isofibrations.

### General statements beside the filed ones (principle 3)

- **G1 (tags over any set of labels).** The real numbers in the tags serve only as labels (filed Conventions), and
  TensorAbelianEnvelopes' brief (its G2) asks its design to define tags over an arbitrary label type Λ.
  - If the base's design does so, the tag-dependent items here are stated for every Λ, with the filed case Λ = ℝ kept
    as filed: Layers 2 and 3, 4.4, 4.5 and 5.4–5.9.
  - The filed routes need only r ≠ s, except in 4.4. There ob(a) is the ordered product along supp(a) in increasing
    order, which needs a linear order on Λ.
  - Every type carries one: `IsWellOrder.linearOrder` for `WellOrderingRel` (`WellOrderingRel.isWellOrder`). The
    conclusion of 4.5 does not depend on the order chosen.
  - If the base keeps ℝ, G1 lapses, and the design says so.
- **Universes (N1).** The statements hold in the universe form that AbelianCategoriesWithLength's design adopts. The
  filed Type 1 is the case the source library pins.
- **Nothing else is added.** I examined the question item by item (report):
  - The filed statements are at the generality of the family's setting: arbitrary small additive or abelian categories
    with cuts, arbitrary maps with a domain, arbitrary closed sets of links and arbitrary families of generators.
  - Strictifying the associators and unitors of a general monoidal category is the work of StableHomotopyKTheory §4.23
    and DiagrammaticCoherence. It is not a generalisation of this part, which starts from a strict tensor product.
  - Theorem B is not stated for C or D without tags or StrictZero. A strict map is defined by equalities with the tags
    and with the zero object of both sides, so the statement needs them. Theorem A supplies them up to an exact
    symmetric equivalence.

## Suppliers

- **TensorAbelianEnvelopes (Part I, the base; design job #47178 on its accepted brief).** Every citation was checked
  against its filed text and matches:
  - §1(1.1) tensor product; (1.6) rectangle structure; (1.9) StrictZero; (1.10) tags; (1.14) interchange, units and the
    second hexagon; (1.15) additivity, and M(X ⊗ Y) = 0 when one factor has M = 0; (1.17) apartness;
  - §4(4.5) splitting data; (4.6) Sym; (4.7) Rect, StrictMul, StrictTag, Strict; (4.8) monoidal transformations; (4.9)
    the monoid of links; (4.10) consequences of StrictMul; (4.11) copies of links;
  - item 1.20 of its brief (the reading as a Mathlib symmetric monoidal preadditive category), for 4.2 and two
    comparisons (C6).

  Part I cites Part V only in its scope sentence, so there is no cycle.
- **TensorAbelianEnvelopesPartII (design job #47189 on its brief).** Every citation matches its filed text:
  - §1(1.1) equality of maps; (1.3) the composite Sym; (1.5)(c)–(e) composition of links with sums, subobjects,
    quotients, tags and products; (1.7) reassociation;
  - §2(2.1)–(2.3) lifting a tensor product along a faithful map, and the strict case;
  - §3(3.2) identity transformations; (3.4) carrying cuts onto cuts; (3.6) composites and whiskering of monoidal
    transformations; (3.8), (3.8)(b) matching of links along a transformation; (3.9), (3.10), (3.10)(d) transfer and
    cancellation.

  Its brief lists this part as a consumer of exactly these items.
- **AbelianCategoriesWithLength (design job #46901 on its brief).** §§1–3: the definition, [subobjects], [quotients],
  [abelian] (§1(a)–(c)), mono, epi, images and kernels (§2), the graph criterion behind fullness (§3).
- **AbelianCategoriesWithLengthPartII (design job #46900 on its brief).**
  - §1(a) maps; (c) exactness conditions; (e) object-by-object data; (f) links, transport and the transport of
    projections; (g) the strict forms;
  - §3(a) copies on other groups (for 1.2); §3(b)–(d) transfer of subobjects and quotients (for 2.6(b), 2.7);
  - §5(b) full and faithful from reflecting and onto on cuts; (c) stability under composition; (d) PP as exactness in
    the middle; (e) the links of subobjects and quotients (5.4, 5.5, 5.7(a)).

  All match its brief's targets 8–11, its §1 and its §5(c).
- **AbelianCategoriesWithLengthPartIII (design job #46934 on its brief).** §3(a): an additive category with cuts from raw
  data, used by the route of 1.2. Its brief lists this part as a consumer of §3(a).
- **Mathlib, cited by name (all verified at the pin).**
  - Routes of 4.1: `List.prod_map_hom`, `Commute.list_prod_right` (Mathlib/Algebra/BigOperators/Group/List/Basic.lean),
    `Finset.toList` (Mathlib/Data/Finset/Dedup.lean), and `Finset.noncommProd`, `Finset.noncommProd_toFinset`,
    `Finset.noncommProd_eq_prod`, `Finset.noncommProd_insert_of_notMem`, `Finset.noncommProd_union_of_disjoint`
    (Mathlib/Data/Finset/NoncommProd.lean).
  - Routes of 4.2: `CategoryTheory.MonoidalCategory.tensorμ`, `CategoryTheory.MonoidalCategory.tensorδ`,
    `CategoryTheory.MonoidalCategory.tensorμ_natural`, `CategoryTheory.MonoidalCategory.tensorμ_tensorδ`,
    `CategoryTheory.MonoidalCategory.tensorδ_tensorμ`, `CategoryTheory.MonoidalCategory.tensor_associativity`,
    `CategoryTheory.MonoidalCategory.associator_monoidal` (Mathlib/CategoryTheory/Monoidal/Braided/Basic.lean).
  - For G1: `WellOrderingRel`, `WellOrderingRel.isWellOrder`, `IsWellOrder.linearOrder`.
  - Comparisons (C7): `CategoryTheory.InducedCategory`, `CategoryTheory.inducedFunctor`,
    `CategoryTheory.fullyFaithfulInducedFunctor`; `CategoryTheory.Functor.essImage.liftFunctor`,
    `CategoryTheory.Functor.essImage.liftFunctorCompIso`; `CategoryTheory.Functor.copyObj`,
    `CategoryTheory.Functor.isoCopyObj`; `CategoryTheory.FreeMonoidalCategory.subsingleton_hom`.
- **Tau Ceti, cited by name (verified at the pin).**
  - Routes of 4.1: `List.prod_map_mul_of_pairwise_commute` (TauCeti/Algebra/BigOperators/Group/List.lean),
    `Finset.noncommProd_bij` and `Finset.noncommProd_fiberwise_of_maps_to` (TauCeti/Data/Finset/NoncommProd.lean).
  - Comparisons for 4.3 and 4.6: `TauCeti.listTensor`, `TauCeti.listTensorMap`
    (TauCeti/CategoryTheory/Monoidal/ListTensor.lean); `TauCeti.listTensorPermIso`, `TauCeti.listTensorPermIso_self`
    (Monoidal/Braided/ListTensor.lean, symmetric section); `TauCeti.tensorPowTensorIso` (Monoidal/Braided/TensorPow.lean).
- **Roadmaps on main, comparisons only.** StableHomotopyKTheory §4.23 (the permutative strictification on finite
  words); DiagrammaticCoherence §2.1 (the planar comparison); ModelCategoryTheory/AccessibleLimits §3.2.1
  (isofibrations of functors, with an equality at the end).
- **Additions.** The filed text asks no supplier for an addition, and none is needed.

## Consumers

Board targets that cite this part by its filed numbering (each issue read as data; report, "Consumer census"):
- **CoherentArithmeticCategories I (#45712):** 1.1, 1.2, 5.2, 5.3, 5.4, in its proof of strictification (its §§5, 6).
  It says that 5.6 is not used.
- **CoherentArithmeticCategories II (#45713) and IV (#45715):** 1.3, the test for zero objects.
- **PlacesAndFreshTilts I (#45870):** 1.3.
- **FunctorsOnRankUltraproducts II (#46329):** 5.1, 5.2, for lifts and inverses of linear maps.
- **OppositeLengthCategories (#45683):** 2.1, named as a structure the opposite does not carry.
- **RecordingOnMatchedPairs I (#46392) and II (#46393):** 4.2, the interchange (and Layer 4 as a whole in I).
- **TensorAbelianEnvelopesPartVI (#45606):** 5.2 (Layer 5 on its *Needs:*), for quasi-inverses of maps with a domain.
- **TensorAbelianEnvelopesPartVIII (#46113):** 4.1, 4.2, 4.3, 4.6. Its §§2, 3 prove the laws of the notions of 4.6.
- **The family's headline lists:** Parts II, III, IV, VI, VII and VIII name 3.2 and 3.3 in their scope sentences.

The filed "Use" goes in the README's consumers paragraph:
- Part VI applies 5.1 and 5.2.
- Constructions outside the family apply Layers 1 and 5 to build strict models of categories with a rank and a degree
  (CoherentArithmeticCategories).
- Later constructions take Theorems A and B as arguments, to make comparison functors strict and to form limits and
  fibre products by equalities.

None of these consumers is a supplier of this part. The end goal named in the filing's field "why" is
RankAndOrderOfVanishing (open pull request), through these roadmaps; it stays in prose.

## Sources

- **OAI26lib.** OpenAI, the formal library of the repository openai/math at commit 25d68c0, folder
  lean/OAI/NumberTheory/BSD/RADCOM/Cat.
  - Apache-2.0, licence class author-page, certified. Same key as in the other packages of this collection. Keyed by
    Tensor/FreeProvider.lean (freeReplacement).
  - Machine-written and not refereed. Read as text for definitions and routes, never built. Cited by file and
    declaration name.
  - All 20 files of the filed Source lines were read at that commit: Relabel, StrictZero, Tensor/{IsoFib, Shape,
    ShapeClosed, ShapeFree, TagLift, ShapeRelabel, TagZero, FreeReplacement, FreeProvider, Ten, Perm, Unzip,
    TagTuple}, Weave/{Defs, Interchange} and Maps/{Lift, Replace, Square}.
  - Every filed line range lands on the declaration it names, and none of the files has a `sorry` or an axiom (report,
    table).
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math
  Release preprint, December 19, 2026 edition (M3).
  - Same repository and commit, author-page, certified. Same file and key as in the other TensorAbelianEnvelopes
    packages.
  - Cited once, compared only (C10): the opening of Section 5.1 "Generic subobjects, degree and saturation", p. 488,
    read from the page's running head.
- **Roadmaps on main, read at their sections:** StableHomotopyKTheory §4.23, DiagrammaticCoherence §2.1,
  ModelCategoryTheory/AccessibleLimits §3.2.1.
- No book or paper is needed. The routes are the filed ones, and the general categorical facts are Mathlib's.
- No text is missing, and no references request was made. `packages/TensorAbelianEnvelopesPartV/sources.toml`
  records both keys (0 problems on `sources check`).

## Risks

- **R1 (none of the suppliers is designed).** TensorAbelianEnvelopes, TensorAbelianEnvelopesPartII and the three
  AbelianCategoriesWithLength parts have accepted briefs and open design jobs. None has a README, and none is in the
  merge order.
  - Their designs may renumber. This brief's citations are to their filed numbering, and the design re-checks them (C6).
  - This part must come after all five in the merge order, and before CoherentArithmeticCategories I, II and IV,
    PlacesAndFreshTilts I, FunctorsOnRankUltraproducts II, OppositeLengthCategories, RecordingOnMatchedPairs I and II,
    and TensorAbelianEnvelopesPartVI and PartVIII.
- **R2 (Suggested.lean has no pinned base).** Neither Mathlib nor Tau Ceti has additive categories with cuts, strict
  tensor products in the family's sense, maps with a domain, links, Sym or strict maps.
  - Suggested.lean states Theorems A and B (targets 1 and 2), in Prop form ("there exist A, P, F′, α with …"), as the
    source library's class does. If the definitions allow, it also states 5.6 and 1.2.
  - These need the definitions of a shape, a section, free shape, an isofibration and an aliasing. They are simple
    definitions with no sorry'd data. The design restates them minimally, together with the suppliers' definitions,
    or imports them from the suppliers' Suggested.lean once those exist, with identical bodies (the base brief's C7).
- **R3 (equalities of objects in Lean).** The content is equalities of objects, arrows and functors (C4). In a Mathlib
  category these need `CategoryTheory.eqToHom` or a typing of arrows that absorbs them. The design must state them as
  equalities, in the family's setting, and must not weaken them to isomorphisms: the consumers apply them as
  equalities.
- **R4 (theorems before proofs).** 3.2 and 3.3 are stated in Layer 3 and proved in Layer 5 (C3). The answer to a
  reviewer who asks for the proof edge is the precedent of C3, or the forward edge, which makes no cycle.
- **R5 (encodings).** The design must keep these out of statements: the library's single universe, its untyped arrows
  with total composition, the links it assigns outside Dom F, and the zero defaults of 4.6 (C5, C11, N1).
- **R6 (G1 depends on the base).** G1 follows the base's G2. If the base's design keeps tags indexed by ℝ, G1 lapses.
- **No source risk.** Every source is legal and in the cache.
