Verdict: part-ii
Name: AbelianCategoriesWithLengthPartII
Base: AbelianCategoriesWithLength
Owner: none

# Abelian categories with a length, Part II: exact maps between additive categories with cuts, the extension of an exact action from a wide additive subcategory, charges from short exact sequences, lengths along maps and reflection of exactness

Filed as board issue #45547. It is Part II of a four-part roadmap:
- Part I, AbelianCategoriesWithLength (#45546), is a claimed target with no brief or design on this board yet;
- Parts III and IV (#45548, #45549) are open targets.

The design reads the whole filed text in `packages/AbelianCategoriesWithLengthPartII/filed.md`. This brief records the
verdict and binds the design to the conventions C1–C8, the general statements G1–G4 and the notes N1–N4 below. The
report (`reports/TARGET-AbelianCategoriesWithLengthPartII.md`) records the searches and the checks.

The most important items:
- **Part II of AbelianCategoriesWithLength.** It starts where Part I stops. Part I has single additive categories with
  cuts, their calculus of images and preimages, the graph criterion and factorisation, and charges and lengths. This
  part has the maps between such categories and what is built from them:
  - maps and PP maps, links and transformations;
  - the extension theorem for exact actions of a wide additive subcategory;
  - copies, and transfer of subobjects and quotients along maps;
  - local lengths, charges from short exact sequences, lengths along maps;
  - reflection, lifting and the criteria for exactness.
- **No duplicate and no merge.** No roadmap on main, no open pull request, no board package and neither pinned library
  states additive categories with cuts, maps between them with an action on cuts, wide additive subcategories in this
  sense, or local lengths. Every open target that touches these objects is a consumer and cites this part for them
  (TensorAbelianEnvelopes I–V, CoherentArithmeticCategories I, II and IV, PositivePrimitiveCategoriesOfDiagrams,
  FunctorsOnRankUltraproducts I–II, PlacesAndFreshTilts I, and Parts III and IV). TensorAbelianEnvelopes Part II §4,
  the symmetric extension of an action, applies this part's §2 and does not restate it. TensorAbelianEnvelopes Part III
  (5.5), the local length of a charge, uses this part's §4(a) definitions and owns only its own construction.
- **One supplier that exists nowhere.** ArithmeticSystemsOnShiftedLattices §2(a) ("rank lattice", in §4(a)) is not on
  main, not in an open pull request and not on the board. C5 replaces it by ContinuousRankLatticesAndFiltrations
  §1.1 and §1.3(d), via ContinuousRankLatticesAndFiltrationsPartIII §4.1.
- **One section-level loop, broken by moving one clause down (C3).** Filed §3 uses §5(a), (b). Filed §5(e) uses the
  remark on factors that closes §3. The remark is Part I calculus and moves to Layer 1.

## Scope

**What this part owns.** For additive categories with cuts C, D in the sense of Part I §1(a) (small, not assumed
abelian), it owns:
- maps C → D, possibly defined on a full additive subcategory Dom(F) closed under ⊞ and isomorphism;
- the conditions PP (an action on cuts, given as data, keeping 0, everything, +, ∩, images and preimages), exact in the
  middle, and exact on short exact sequences;
- links (models of F(X) up to isomorphism) and their transport, the strict forms, and transformations (§1);
- wide additive subcategories and exact actions, the calculus of tests and covers (C1)–(C5), and the extension,
  uniqueness and naturality theorems (§2);
- copies of a category on other groups, transfer of chosen subobjects and quotients along a full map that reflects
  cuts, and the existence of the data for essentially surjective maps (§3);
- local lengths, and the charge or local length attached to a real function on objects additive on short exact
  sequences, with its comparison to the additive invariants of the abelian category; preservation of charges and
  lengths along maps (§4);
- reflection of order, mono/epi/iso, exactness and graphs by maps that reflect cuts;
- faithfulness and fullness, stability under composition, the criteria for exactness, and uniqueness of the PP action
  over a category with subobjects;
- the transport of subobjects, quotients, subquotients and induced arrows along links (§5).

**What it does not own.**
- Part I owns additive categories with cuts and their conditions (subobjects, quotients, abelian), the calculus of
  images, preimages, kernels and exactness, pairs, boxes, the graph criterion, factorisation, induced arrows, the
  abelian case and the example (§§1–3), and charges, lengths and their distance (§4).
- Part III owns seeds, their realization and simulations. It applies §2(c) here (its §3(f)) and the covers of §2 (its
  §4(a)).
- Part IV owns rank ultraproducts. It applies §4(b)(i) (its §1(k)(ii)).
- ContinuousRankLatticesAndFiltrationsPartIII owns isotone and positive valuations, rel and rd, and monotone nets in
  metric lattices with complete metric. ContinuousRankLatticesAndFiltrations owns continuous rank lattices.
- Nothing arithmetic enters. No hypothesis names a field, a degree, a bundle or a place.

**Boundary with the consumers.**
- Tensor products, symmetric monoidal maps, their composites and links, and the symmetric extension theorem are
  TensorAbelianEnvelopes'.
- Coherent structure, generic categories and strictification of categories are CoherentArithmeticCategories'.
- Functors induced on rank ultraproducts are FunctorsOnRankUltraproducts'.
- None of these is planned here.

### Conventions (binding on the design)

- **C1 (part-ii, ids).** The roadmap is "AbelianCategoriesWithLength, Part II: exact maps, extension from wide
  additive subcategories, charges from short exact sequences, lengths along maps and reflection".
  - Every consumer on the board cites the filed numbering with its letters ("Part II §5(d)(iii)", "§1(f)", "§3(b)").
  - So the design keeps each filed section as one item whose minor id is the filed § number, with the filed letters
    and sub-items unchanged. Filed §N(x) becomes L.N(x).
  - The new clauses of G1–G4 take new letters and never renumber filed ones.
- **C2 (layers, from the mathematics).** The layers are named by their mathematics. One order that the dependencies
  allow, and which this brief recommends:
  - Layer 1, maps, links and transformations: 1.1 = filed §1, with the remark on factors as 1.1(i) (C3);
  - Layer 2, maps that reflect cuts, and exactness: 2.5 = filed §5;
  - Layer 3, constructing maps: 3.2 = filed §2 (the extension theorem) and 3.3 = filed §3 (copies and transfer);
  - Layer 4, lengths on part of a category and along maps: 4.4 = filed §4.

  The design may choose another order. The binding part is C1 and the absence of upward citations: filed §3 needs
  §5(a), (b); filed §2 needs only §1; filed §4(c) needs only §1; filed §4(b) needs only Part I.
- **C3 (the remark on factors moves down).** The closing paragraph of filed §3 is used by filed §5(e) (its route
  cites "§3, on factors") and by FunctorsOnRankUltraproducts and CoherentArithmeticCategories II and IV ("§3, closing
  clause"). It states two things:
  - if f = i∘g with i mono, then ker g = ker f and im g = i⁻¹(im f);
  - if f = g∘p with p epi, then im g = im f and ker g = p(ker f);

  with the mono, epi and iso consequences. It uses Part I §§2(d), (f), 3(d) only. The design states it in Layer 1
  (1.1(i)) and leaves a one-line pointer in 3.3, so that the consumers' "§3, closing clause" can be re-pointed.
  Library locator: FactorIso.lean:14–44.
- **C4 (maps are partial functors, mathematically).** A map is an additive functor on a full subcategory Dom(F). The
  Lean gives every object and arrow a value and asks the laws on Dom(F) only.
  - The design states the mathematics on Dom(F). It may record the Lean encoding in a Lean note.
  - No statement may depend on the values outside Dom(F). See G2 for filed §3(d), the one place where the filing
    leans on them.
  - The action on cuts is given on cuts of single objects, with the laws of §1(b). It extends to families by §1(e).
    The law for ∩ holds between cuts of one object only.
- **C5 (rank lattices without ArithmeticSystemsOnShiftedLattices).** In filed §4(a), replace "[0, V] with ℓ is a rank
  lattice (ArithmeticSystemsOnShiftedLattices §2(a))" by the following:
  - [0, V] with ℓ is a continuous rank lattice (ContinuousRankLatticesAndFiltrations §1.1), by
    ContinuousRankLatticesAndFiltrationsPartIII §4.1, since ℓ is a positive valuation on [0, V] with ℓ(0) = 0 and
    complete metric;
  - hence [0, V] is a complete lattice (ContinuousRankLatticesAndFiltrations §1.3(d));
  - and the supremum in [0, V] of a set of local families is its supremum among all local families: if W is a local
    upper bound, W ∩ V is one in [0, V].

  The other §4(a) citations of ContinuousRankLatticesAndFiltrationsPartIII were verified at the head of #7443:
  Conventions (isotone and positive valuations, rel, rd), §2.1(d) (triangle inequality for rel), §2.2(b)
  (pseudometric), §3.1(b) (rel ≤ 0 exactly when a ≤ b), §4.2(a) (increasing nets bounded above converge to their
  least upper bound).
- **C6 (citing the base).** Part I is a board target with no design or pull request.
  - Cite it at its filed numbering, which the filed text of this part matches item by item (report). Re-check every
    citation against Part I's design when it exists.
  - While Part I is board-only, its citations in Needs lines and Dependencies paragraphs take the bare form ("Name
    3.4; Name 4.2"), not the signed form.
  - Never write the base's name followed by a comma and a locator word such as "Part" or "Theorem": the section check
    then reads the name as a source key and drops its citations.
- **C7 (the Checks are kept).** The filed Checks are part of the specification and are written in the design's own
  words: the zero functor; V ↦ V/2V; the quaternion example showing that the condition on cuts in §2(e) cannot be
  dropped; d = 0 and the dimension; the zero functor in §4(c).
  - The quaternion example was re-verified. Left multiplication by i is a right-ℍ-linear arrow commuting with real
    matrices. It does not carry U = (1, j)ℍ into itself: the element of U with first coordinate i is (i, ji) = (i, −ij).
- **C8 (M3 is compared only).** The manuscript M3 (OAI26RHE) is cited by printed number and page as a comparison,
  never as a route: Definitions 5.2, 5.5, 5.58, 5.64, 6.64 and "Transport on intervals". The routes are the filed ones.

### Notes

- **N1 (the Lean's names).** The library calls an additive category with cuts a Sheet, and its arrows form one type
  with source and target. Its classes are `Map`, `Total`, `ExactOn`, `MidExact`, `PP`, `StrictAdd`, `ClosedSub`,
  `ClosedQuot`, `StrictSub`, `StrictQuot`, `Faithful`, `Full`, `Link`, `EssSurj`, `Reflects`, `CutSurj`, `Embeds` and
  `IsEquiv` (Maps/Defs.lean). Its other structures are `Wires`, `Laws`, `Action`, `Test`, `Cover`, `ElCopy`, `SubData`,
  `QuotData`, `LocLen`, `AdditiveOn`, `Preserves` and `LengthPreserving`. Lean names of the roadmap avoid these, which
  are names of the source library.
- **N2 (overloaded words).**
  - "Strict" has three senses: a strict length (strictly monotone), the strict forms of §1(g) (equalities of objects),
    and in the consumers strict tensor products.
  - "Local length" here is locality on cuts. M3's "local" refers to places.
  - The design says which sense each occurrence carries.
- **N3 (links).** In §1(f), "equal if they transport one arrow to the same mono (epi)" compares two links with the
  same X and the same Y. Write the common Y explicitly.
- **N4 (status words).** Every filed section is T1: the route is complete from Mathlib, Part I and the sections named.
  The general statements G1–G4 are also T1, with the routes given below.

## Final targets

All hypotheses are those of the filed text. C, D, E are additive categories with cuts (Part I §1(a)), not assumed
abelian unless said. Locators are the filed section letters (C1).

1. **Extension theorem (filed §2(b), (c)).**
   - *Setting.* W is a wide additive subcategory of C: it contains all identities, zero arrows, pr₁, pr₂, in₁ and in₂,
     and is closed under negation, sums of parallel arrows and composition. A is an exact action of W in D: objects
     A(X), arrows A(f) for f ∈ W, and functions U ↦ A(U) on the cuts of each X, with the laws of §2(a).
   - *Statement.* A keeps sums of cuts, and exactly one total PP map F : C → D extends A: F(X) = A(X), F(f) = A(f) for
     f ∈ W, and F(U) = A(U) for every cut U of every object.
   - *Supporting calculus.* (C1)–(C5): tests and covers, and their transport under A and under total PP maps.
2. **Uniqueness on all arrows (filed §2(d)).** If total PP maps F, G : C → D agree on W and on every cut of every
   object, then F(f) = G(f) for every arrow f.
3. **Naturality from W and cuts (filed §2(e)).** Let F, G : C → D be total PP maps and η_X : F(X) → G(X) arrows. If
   η is natural for the arrows of W and η_X(F(U)) ≤ G(U) for all X and all cuts U of X, then η is natural for all
   arrows. The condition on cuts cannot be dropped (quaternion Check, C7).
4. **Charges from short exact sequences (filed §4(b)(i), with G3).** Let C be abelian and d : Ob C → ℝ with
   d(X) + d(Z) = d(Y) for every short exact X → Y → Z (cut sense, Part I §1(b)).
   - There is exactly one charge q on C with q(X) = d(X) for all X. It has q(U) = d(sub_X(U)) for every cut U of X,
     and it is a length when d ≥ 0.
   - Conversely, X ↦ q(X) is additive on short exact sequences for every charge q.
   - **G3 (comparison).** For the Mathlib abelian structure on C of Part I §3(g), q ↦ (X ↦ q(X)) is a bijection from
     the charges on C onto `TauCeti.AbelianK0.AdditiveInvariant C ℝ`. Composed with `TauCeti.AbelianK0.lift`, it is a
     bijection onto the additive maps `TauCeti.AbelianK0 C →+ ℝ`.
5. **Local lengths from a class of objects (filed §4(b)(ii)).** Let C be abelian, and P a class of objects containing
   0, closed under ⊞, subobjects and quotients. Let d ≥ 0 on P be additive on the short exact sequences with middle
   term in P.
   - Then ℓ(U) = Σ_X d(sub_X(U_X)), with the families whose components have sub_X(U_X) ∈ P as local families, is a
     local length (filed §4(a)).
   - ℓ(U) = d(sub_X(U)) for every cut U of X.
   - M(X) is local exactly when X ∈ P, and then ℓ(M(X)) = d(X).
   - The hypothesis on d is `CategoryTheory.ObjectProperty.IsAdditiveOn` for P under the closure assumptions (G3).
6. **Completeness of local lengths (filed §4(a), with C5).** If a local length ℓ is strict and complete on a local
   family V, then:
   - it is complete on every U ≤ V;
   - [0, V] with ℓ is a continuous rank lattice, so every subset of [0, V] has a supremum and an infimum.
7. **Lengths along maps (filed §4(c), with G4).** Let F : C → D be a PP map preserving charges q and r.
   - F carries rel_q and rd_q on cuts of one object of Dom(F) to rel_r and rd_r, and the same holds for transport along
     links.
   - Preservation composes, and it follows from r(F(Y)) = q(Y) for Y ∈ Dom(F) when C has subobjects and Dom(F) is
     closed under subobjects.
   - A length preserving map is 1-Lipschitz on families along links.
   - If C is ranked and F is length preserving, F reflects cuts (filed). **G4:** the same conclusion holds as soon as
     F preserves charges q and r and q is strictly monotone on the cuts of each object of Dom(F). No length on D and no
     global strictness is needed.
8. **Reflection and lifting (filed §5(a), (b), with G1).** Let F be a PP map that reflects cuts.
   - F is injective and order-reflecting on cuts of each X ∈ Dom(F).
   - F(f) is mono, epi or iso exactly when f is, and (F(f), F(g)) is (short) exact exactly when (f, g) is.
   - A cut W of X ⊞ Y is a graph exactly when c_(X,Y)(F(W)) is a graph.
   - F is faithful. If F is also surjective on cuts, F is full, with unique lifts of arrows and cuts, also along links.
   - **G1:** for abelian C and a total PP map F, these are equivalent:
     - F reflects cuts;
     - F is faithful;
     - F reflects zero objects: M(F(X)) = 0 implies M(X) = 0.
9. **Exactness and uniqueness of the action (filed §5(d)).**
   - (i) The criterion for exactness in the middle by a mono i with (i, g) and (F(i), F(g)) exact.
   - (ii) Exactness on short exact sequences gives:
     - preservation of epis when C has subobjects and Dom(F) is closed under subobjects;
     - preservation of monos when C has quotients and Dom(F) is closed under quotients;
     - exactness in the middle when C is abelian and Dom(F) is closed under both.
   - (iii) Over C with subobjects and Dom(F) closed under subobjects, a map exact in the middle has exactly one PP
     action, U ↦ im F(i_U).
   - Hence, for total F: over C with subobjects, PP is the same as exact in the middle; over abelian C, both are the
     same as exact on short exact sequences.
10. **Copies and transfer (filed §3(a)–(d), with G2).**
    - (a) Additive bijections e_X : M(X) → M(o(X)) carrying cuts to cuts, with compatible isomorphisms s_(X,Y), define
      exactly one total map with F(f)∘e_X = e_Y∘f. It is a PP map that reflects cuts, an embedding when the e_X⁻¹
      also carry cuts to cuts, and strictly additive when o(0) = 0 and every s_(X,Y) is an identity.
    - (b), (c) Chosen monos (epis) F(s(X, V)) → F(X) with image V (kernel V), along a full total PP map that reflects
      cuts, give C subobjects (quotients), with the strictness and normalisation clauses.
    - (d) **G2:** such data exist at every X ∈ Dom(F) for every essentially surjective map F into a D with subobjects
      (quotients). The filed total form, used to feed (b) and (c), is the case Dom(F) = everything.
11. **Subobjects, quotients and subquotients along links (filed §5(e)).** Existence and uniqueness of the links for
    which i_U goes to i_(l(U)), p_U goes to p_(l(U)), and the projection onto H/L goes to that of l(L), l(H). Also:
    - induced arrows are transported to induced arrows, and the strict cases hold;
    - factors through monos and epis are preserved by maps exact in the middle;
    - links exist for other monos and epis.

The definitions and calculus of filed §1 (maps, PP maps, the weaker conditions and their consequences,
object-by-object data, links, the strict forms, transformations) and the stability statements of filed §5(c) are the
language of these targets, stated in full as T1 items.

### General statements beside the filed ones (principle 3)

- **G1 (converse of §5(b) at the library's generality).**
  - *Statement.* Let C be abelian and F : C → D a total PP map. If M(F(X)) = 0 implies M(X) = 0 for every X, then F
    reflects cuts. Faithful maps satisfy the hypothesis, since F(id_X) = 0 = F(0) gives id_X = 0. With §5(b) this
    gives the three-way equivalence of target 8.
  - *Source.* The filing has the faithful form only, as a Check under §5. The library proves the zero-object form
    (C03/Coh/Map.lean, theorem `reflects_of_full`, lines 28–45 of the file).
  - *Route.* Let F(U) ≤ F(V) for cuts U, V of X. Then F(p_V(U)) = F(p_V)(F(U)) ≤ F(p_V)(F(V)) = F(p_V(V)) = 0. The
    cut p_V(U) is im(p_V∘i_U), so its sub-object S = sub(p_V(U)) has M(F(S)) = 0 (F(i) is mono with image F(p_V(U))).
    Hence M(S) = 0 and p_V(U) = 0, that is, U ≤ ker p_V = V.
  - *Consumers.* CoherentArithmeticCategories I (bundles via a total PP map into the generic category) and
    FunctorsOnRankUltraproducts use reflection in this form.
- **G2 (existence of transfer data without totality).** Filed §3(d) asks F total, "the Lean … uses the values it
  assigns outside Dom(F)".
  - *Statement.* For every essentially surjective map F, every X ∈ Dom(F) and every cut V of F(X), there are
    Y ∈ Dom(F) and a mono F(Y) → F(X) with image V, normalised at V = M(F(X)) by (X, id); dually for quotients.
  - *Route.* As filed: a link (Y, sub_(F(X))(V), α) exists by essential surjectivity, and its source lies in Dom(F).
  - *Status.* The filed total form remains a target as the input of (b) and (c).
- **G3 (the comparison of §4(b) made exact).** The identification with `TauCeti.AbelianK0.AdditiveInvariant`
  (filed §4(b)(i)) needs one bridge that Part I §3(g) does not state.
  - *Bridge.* In abelian C, a pair (f, g) is short exact in the cut sense exactly when the short complex (f, g) (with
    g∘f = 0, Part I §2(g)) is `ShortComplex.ShortExact` for the Mathlib structure of Part I §3(g).
  - *Route.* Part I §3(g) matches monos and epis. Under its lattice isomorphism i ↦ im i it sends `imageSubobject f`
    to im f and `kernelSubobject g` to ker g. Then use `CategoryTheory.ShortComplex.exact_iff_image_eq_kernel` and
    `ShortComplex.ShortExact.mk'`.
  - *Statement.* The bridge and the bijection charges ≃ `AdditiveInvariant C ℝ` ≃ (`AbelianK0 C →+ ℝ`) are stated in
    4.4(b)(i). Part I §4 cites this part's §4(b)(i) for exactly this comparison. `AdditiveInvariant` needs
    `EssentiallySmall C`, which holds since C is small.
  - *Class form.* For (ii), the filed hypothesis on d (middle term in P) is `CategoryTheory.ObjectProperty.IsAdditiveOn`
    (all three terms in P), given that P is closed under subobjects and quotients.
- **G4 (reflection from charges).**
  - *Statement.* Let F preserve charges q on C and r on D, with q strictly monotone on the cuts of each X ∈ Dom(F).
    Then F reflects cuts.
  - *Route.* If F(U) ≤ F(V), then rel_q(U, V) = rel_r(F(U), F(V)) = 0, which uses no monotonicity of r, so
    q(U ∩ V) = q(U) and U ∩ V = U.
  - *Why.* The filed form (both categories ranked, F length preserving) is the special case. TensorAbelianEnvelopes
    Part III (5.2) argues exactly this with a charge on D and a scaled length on C.

## Suppliers

- **AbelianCategoriesWithLength (Part I; board target #45546, claimed; base).** The filed citations were checked
  against Part I's filed text and match:
  - §1(a)–(d): definition; ker, im, mono, epi, exact; subobjects, quotients, abelian; the lattice of families;
  - §2(a)–(h): adjunction, composition, image and preimage rules, mono and epi, exactness, subobjects and quotients;
  - §3(a)–(e): matrices, boxes, the graph criterion, factorisation, induced arrows;
  - §3(g): the abelian case as a Mathlib abelian category with i ↦ im i a lattice isomorphism;
  - §3(h): the example;
  - §4(a)–(e): charges and their rules, §4(b)(iv) (charges are additive on short exact sequences), §4(c) with (i)–(iii)
    (charges from objects; uniqueness from objects under subobjects; monotonicity from objects over abelian C),
    lengths, inequalities.

  Cite bare while board-only (C6).
- **ContinuousRankLatticesAndFiltrationsPartIII (#7443; merge order 7).** Conventions, §§2.1(d), (e), 2.2(b), 3.1(b),
  4.1, 4.2(a), for filed §4(a). All verified at the pull request's head.
- **ContinuousRankLatticesAndFiltrations (#6941; merge order 6).** §1.1 (continuous rank lattices) and §1.3(d)
  (completeness as a lattice), for filed §4(a) (C5).
- **Not a supplier.** ArithmeticSystemsOnShiftedLattices §2(a) exists nowhere (C5).
- **Mathlib, cited by name (all verified at the pin).**
  - Exactness and abelian categories: `CategoryTheory.Abelian`; `CategoryTheory.ShortComplex.ShortExact`,
    `ShortComplex.ShortExact.mk'`; `CategoryTheory.ShortComplex.exact_iff_image_eq_kernel` (G3).
  - Comparisons only: `CategoryTheory.Functor.exact_tfae` and `CategoryTheory.Functor.preservesMonomorphisms_of_map_exact`
    (the abelian-category analogue of filed §1(d) and §5(d)(ii)); `CategoryTheory.Functor.reflects_exact_of_faithful`
    and `CategoryTheory.ShortComplex.exact_map_iff_of_faithful` (analogues of §5(a)); `CategoryTheory.WideSubcategory`
    (identities and composition only, unlike §2(a)).
- **Tau Ceti, cited by name (all verified at the pin).**
  - For G3: `TauCeti.AbelianK0.AdditiveInvariant`, `TauCeti.AbelianK0.lift`,
    `CategoryTheory.ObjectProperty.IsAdditiveOn`.
  - Comparisons only: `CategoryTheory.length_eq_add_of_shortExact` (the length counting steps of chains, used by
    BridgelandStability §3.3); `CategoryTheory.Subobject.isModularLattice` (cited by Part I §3(g)).
- **Additions.** The filed text asks no supplier for an addition, and none is needed. The bridge of G3 is stated here,
  where Part I already points for the comparison.

## Consumers

Board targets that cite this part (filed letters, C1):
- **AbelianCategoriesWithLength Part III (#45548):** §§1(a), 2(a), 2(c), and the covers of §2. Its §3(f) applies the
  extension theorem to the displayed arrows of a simulation, and its §4(a) uses covers.
- **Part IV (#45549):** §4(b)(i), in its §1(k)(ii).
- **TensorAbelianEnvelopes:**
  - I (#45601): §1(a), (b), (f)–(h), §4;
  - II (#45602): §§1, 1(e)–(g), 2, 5(b)–(e), with transformations at Maps/Defs.lean:125–140;
  - III (#45603): §§1, 4(a), 4(c), 5(e);
  - IV (#45604): §§1, 3(a), 4(b), 4(c), 5(b), 5(d);
  - V (#45605): §§1, 3(b), 3(d), 5(b)–(e).
- **CoherentArithmeticCategories:**
  - I (#45712): §§1, 1(f), 3(b), 3(d), 4(a), 4(b), 5(a), 5(e);
  - II (#45713): §1(a), (b), (d), (g), the §3 closing clause, §5(a), (c);
  - IV (#45715): the §3 closing clause.
- **PositivePrimitiveCategoriesOfDiagrams (#46074):** §1(a), (b), (f), (g), (h), §§3, 4(c), 5(b), 5(d).
- **FunctorsOnRankUltraproducts:**
  - I (#46266): §§1, 1(c), 1(d), the §3 closing clause (FactorIso), 4(c), 5(b), 5(d)(i)–(iii);
  - II (#46329): §1.
- **PlacesAndFreshTilts I (#45870):** §1(a), (g).

The later TensorAbelianEnvelopes parts and the roadmaps on arithmetic categories with a degree are likely further
consumers.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math
  Release preprint, December 19, 2026 edition (M3).
  - Where: the authors' repository openai/math at commit 25d68c0, Apache-2.0, licence class author-page, certified.
  - Not refereed; compared only (C8). Printed pages equal page positions.
  - Locators: Definition 5.2 (p. 488); Definition 5.5 (p. 489); "Transport on intervals" (pp. 505–506); Definition
    5.58 with the remark after it (p. 529); Definition 5.64 with the remark after it (p. 535); Definition 6.64
    (p. 589).
- **OAI26lib.** OpenAI, the formal library in the same repository at the same commit, folder
  lean/OAI/NumberTheory/BSD/RADCOM/Cat (author-page, certified). It is read as text, cited by file and declaration
  name, and machine-written.
  - The key file is Builder/Extend.lean. The other 29 files of the filed Source lines were read: all filed line ranges
    land on the declarations they name, and none has a `sorry` or an axiom.
  - The comparisons outside Cat are C03/Coh/{Defs, Map}.lean and HeckeWeil/AR/{SortMetric, Rank}.lean.
- No book or paper is needed. The routes are the filed ones, and the extension theorem's idea is M3's paragraph
  "Transport on intervals".
- No text is missing, and no references request was made. `packages/AbelianCategoriesWithLengthPartII/sources.toml`
  records both keys (0 problems on `sources check`).

## Risks

- **R1 (the base is not designed).** Part I is a claimed target with no brief, design or pull request.
  - Its design may renumber §§1–4. This brief's citations are to Part I's filed numbering.
  - The design must re-check them when Part I's design lands, and use the bare form meanwhile (C6).
  - Part II must be placed after Part I in the merge order. Part I is not in the merge order yet.
- **R2 (Suggested.lean has no pinned base).** Neither Mathlib nor Tau Ceti has additive categories with cuts.
  - Suggested.lean must state its headlines (targets 1–4, 8 and 9 are the natural choice) with a minimal definition of
    an additive category with cuts, of a map and of a PP action. These are simple definitions, with no sorry'd data.
  - They should agree with Part I's Suggested.lean once it exists.
  - The G3 comparison can be stated only if the minimal definition yields a Mathlib category on C, with
    `EssentiallySmall`. Otherwise state target 4 without the bijection to `AdditiveInvariant`, and record the
    comparison in prose.
- **R3 (the Mathlib structure of the abelian case is Part I's).** G3 depends on Part I §3(g) giving C a Mathlib
  `Abelian` structure whose kernels are the i_(ker f). If Part I's design states §3(g) only in words, 4.4(b)(i) keeps
  the comparison as a statement with that dependency named.
- **R4 (item-level order).** The loop between filed §3 and §5 is broken only if the remark on factors moves down (C3).
  No other cycle was found: §2 needs §1 only, and §4 needs §1 and Part I only.
- **R5 (encoding).** The library's single lattice of finite families, untyped arrows and values outside Dom(F) are
  encodings. The design must not let them into statements (C4, G2).
- **No source risk.** Every source is legal and in the cache.
