Verdict: part-ii
Name: FunctorsOnRankUltraproductsPartV
Base: FunctorsOnRankUltraproducts
Owner: none

# Functors on rank ultraproducts, Part V: the composite of an ultrafilter with a reindexed family of ultrafilters and limits along it, the comparison of the rank ultraproduct along it with the iterated rank ultraproduct, and functors and links composed through two levels

Filed as board issue #47188. It is the last part of the five-part family FunctorsOnRankUltraproducts, each part its own
board target:
- Part I, FunctorsOnRankUltraproducts (#46266): isomorphisms modulo rank zero, right fractions, the universal property,
  induced functors, completeness. Triage `design`, brief `packages/FunctorsOnRankUltraproducts/target.md`; design #47924
  blocked, no README.
- Part II, FunctorsOnRankUltraproductsPartII (#46329): the tensor product of a rank ultraproduct, symmetric monoidal and
  linear structures, finite direct sums, inverses of isomorphisms of categories. Triage `part-ii`; design #47956 blocked.
- Part III, FunctorsOnRankUltraproductsPartIII (#46789): uniform families of functors, the functors they induce between
  rank ultraproducts, links at fitting families. Triage `part-ii`; design #48028 blocked.
- Part IV, FunctorsOnRankUltraproductsPartIV (#47031): constant and diagonal functors, squares over a change of index,
  subquotients, functors back from an ultrapower. Target claimed, not yet triaged.
- Part V, this entry (#47188).

The design reads the whole filed text, `packages/FunctorsOnRankUltraproductsPartV/filed.md`, which is the
specification. This brief records the verdict and binds the design to the conventions C1–C9, the general statements
G1–G6 and the notes N1–N4 below. The report (`reports/TARGET-FunctorsOnRankUltraproductsPartV.md`) records the
searches, the check of every filed route, Check and locator, and the consumer census.

The most important items:
- **`part-ii` on FunctorsOnRankUltraproducts.** The filing names itself Part V of that family and continues it in its
  own direction: from functors out of one rank ultraproduct (Parts I–III) to rank ultraproducts over a double index and
  functors through two levels. Every hypothesis is a structure of Parts I–III, of AbelianCategoriesWithLength and its
  Parts II and IV, of TensorAbelianEnvelopes and its Parts II and VII, or a Mathlib filter. The board convention gives
  the later parts of a filed family `part-ii` on its Part I, as for Parts II and III.
- **No duplicate, no merge.** Nothing on main, in an open roadmap pull request, in a board package or in the pinned
  libraries compares a rank ultraproduct along a composite ultrafilter with an iterated one, composes links through two
  levels, or states limits along a bind of filters beyond Mathlib's `nhds_bind_nhds`. Part IV's filing hands "the
  equivalence for the composite ultrafilter" to this part in so many words. SlopeLawsAndMaximisersPartIII's brief (its
  R6) keeps only the composite of pairs and leaves the reindexed composite and the limits for arbitrary binds to this
  part. No open target or design plans any of it (Scope).
- **One stale supplier citation (C3).** The filing cites "MetricUltraproductsOfNormedRings §6" for countably incomplete
  ultrafilters. At that roadmap's head (#7675) §6 is "Ultraproducts of normed fields"; the notion, its three forms and
  the principal case are LengthSpacesAndPointedLimitsDictionary §1.7 (#6314), which the family's base already cites for
  it (its C5). Cite §1.7.
- **One route goes through a supplier (C5).** The second half of the route of (1.4), "U is the image of W, so W is
  countably incomplete", is SlopeLawsAndMaximisersPartIII 1.1(b)(i). Cite it; do not argue it again.
- **Six general statements.** G1: every presentation, not only the chosen rank ultraproducts. G2: "z injective on the
  disjoint union" weakened to injectivity on a set of the composite (some S ∈ U and T_i ∈ V_i), which also explains
  the filed principal-case Check; for (1.4), disjoint images suffice. G3: subobjects of the C_w for W-most w. G4:
  (2.5)(i) over a commutative ring. G5: Φ is an isomorphism of categories with inverse Φ⁻¹, by Part II's 4.1. G6: (2.2)
  for every tensor product on a rank ultraproduct.
- **The closing section 4 is not a layer (C2).** It compares with M3 and names the use; it states nothing.

## Scope

### Why `part-ii`

- The filing is the fifth of five filed parts of FunctorsOnRankUltraproducts. It cites Part I (functors on families 1.1,
  their conditions 1.2, right fractions 2.1, the induced functor 3.2, its exactness, cuts and lengths 4.3, 4.5, 4.6),
  Part II (bounded rank of products 1.1, the tensor product 1.3, symmetric monoidal induced functors 1.5, linear
  structures 2.3, tags 2.5, inverses 4.1) and Part III (uniform families and F̄, 1.2(iii), 1.5, 1.6, 2.3; links at
  families and their calculus, §§3–6) item by item.
- It extends them in their direction. The comparison functor Φ is Part I's universal property applied to the functor on
  families X ↦ ob_U(X^z); the composite J = G∘F̄∘Φ composes Part III's F̄ with Φ; composites of links lift Part III's
  links at families to two levels.
- It is not a part of SlopeLawsAndMaximisers, which owns the composite of pairs (its 1.1(c), (d)) for its limits of
  lattices and leaves the reindexed composite here (its R6), nor of AbelianCategoriesWithLength or
  TensorAbelianEnvelopes, which own the categories with cuts, maps, links of maps and tensor structures and plan no
  ultrafilter composite.
- As a roadmap: "Functors on rank ultraproducts, Part V: the composite of an ultrafilter with a reindexed family of
  ultrafilters and limits along it, the comparison of the rank ultraproduct along it with the iterated rank
  ultraproduct, and functors and links composed through two levels".

### No duplicate

Searched on main, in the open roadmap pull requests (`roadmaps grep`, ten phrases and Lean names), in the board's
briefs and the 260 open board issues, and in pinned Mathlib and Tau Ceti (report, "Searches"). What exists is cited or
compared, never planned again:
- **Mathlib.** The composite itself, `Ultrafilter.bind` with `Ultrafilter.map`, and its eventuality rule
  `Filter.eventually_bind` ((1.1) is cited); `Filter.bind`, `Filter.map_bind`, `Filter.bind_map`, `Filter.bind_mono`
  and `nhds_bind_nhds` (the tools of (1.3)(i)); for a constant inner filter, `Filter.Tendsto.curry` and
  `Filter.curry_le_prod`; for compact Hausdorff spaces, `Compactum.join_distrib` with `Compactum.lim_eq_str` (the
  counterpart of (1.3)(ii) for the join of an ultrafilter of ultrafilters); the instance of `CountableInterFilter` for
  `Filter.map` (the tool of (1.4)) and `CountableInterFilter.curry` (the opposite direction, completeness passing to
  the curried filter). No Mathlib lemma has a limit along `Filter.bind` other than `nhds_bind_nhds`, and no
  countable-incompleteness statement for a bind (searched; report).
- **Tau Ceti.** `Filter.Tendsto.tendsto_of_forall_tendsto` (TauCeti/Topology/Separation/Regular.lean), the left-to-right
  implication of (1.3)(ii) for product filters: a comparison. Nothing else: no ultraproduct of categories, no bind
  of filters (the library's `bind` names are sieves).
- **Roadmaps.**
  - SlopeLawsAndMaximisersPartIII 1.1(c), (d) (board design #47931): comp(U, V) on pairs, its rule, first projection,
    countable incompleteness and forward iterated limits. They are the case κ_i = K, Ω = ι × K, z_i(k) = (i, k) of
    (1.1), (1.3)(i) and (1.4): cited as that case.
  - NonstandardExtensionsAndTransfer §1.1(d), (e) (open pull request #8484): the elementary embedding M^(p_*U) → M^U
    along an image ultrafilter, and products of ultrafilters along a well-order (transfinite binds, with an eventuality
    rule and no limits). First-order structures, another object; a prose comparison at most.
  - InterpolationAtRetainedPlacesPartV 4.21(f) (#9376): an eventuality rule along atTop.bind F; no limits, another
    object.
  - MeasurableCardinalsAndUltrapowers Layer 4 (main): iterated ultrapowers of models of set theory (transfinite
    iteration of one ultrapower embedding), a homonym (C7).

### No merge

Each open target and design was compared by object (report, "Consolidation"):
- **DESIGN-FunctorsOnRankUltraproducts (#47924), DESIGN-FunctorsOnRankUltraproductsPartII (#47956) and
  DESIGN-FunctorsOnRankUltraproductsPartIII (#48028)** are the base and suppliers. Their briefs list "iterated
  ultraproducts (Part V)" as outside them and plan none of it.
- **TARGET-FunctorsOnRankUltraproductsPartIV (#47031)** has squares over a change of index φ : K → I with U the image of
  V (its §2), and its filing says that "a functor induced by reindexing is not among its statements" and that the
  equivalence for the composite ultrafilter belongs to a later part of this roadmap. Its Δ proves its monoidal form
  directly (its source is one category) and needs no (2.2). A sibling, not an overlap; it is cited here in prose only
  (the closing section).
- **DESIGN-SlopeLawsAndMaximisersPartIII (#47931)** is a supplier; its R6 fixes the boundary used here.
- **DESIGN-AbelianCategoriesWithLength I, II, IV, DESIGN-TensorAbelianEnvelopes I, II, VII** are suppliers and plan no
  ultrafilter composite.
- The other designs that mention rank ultraproducts or ultrafilter limits (RecordingOnMatchedPairs I, II,
  TensorCompatibleDegreeExtensionsPartII, ProjectionValuedMeasuresOnRankedRingsPartII, HeightBoundedTensorPrices) have
  no composite ultrafilter, no iterated ultraproduct and no two-level link; none cites this part.

### What this part owns

Throughout, ι, κ_i (i ∈ ι) and Ω are sets, U an ultrafilter on ι, V_i ultrafilters on κ_i, z_i : κ_i → Ω maps, and W
the composite of (1.1). (C_w)_(w ∈ Ω) are additive categories with cuts (AbelianCategoriesWithLength 1.1(a)), each
with a length, not assumed strict. C^W, N_i and N are presentations along W, V_i and U, with strict lengths (G1): C^W
of (C_w), N_i of (C_(z_i(j)))_j, N of (N_i). "Fits" is AbelianCategoriesWithLengthPartIV 1.1(a), with its ultrafilter
named ("along W").

- **Layer 1, the composite ultrafilter and limits along a bind of filters (filed §1; no category).**
  - (1.1) the composite W = bind(U, (map z_i V_i)_i) and its eventuality rule (cited; Mathlib), with the image of
    comp(U, V) when all κ_i are one set (written here);
  - (1.2) injectivity on the disjoint union and the extension along z (with G2's almost-everywhere form);
  - (1.3) limits along a bind of filters: the forward limit (i), the equivalence in regular spaces (ii), inner limits in
    regular weakly locally compact spaces (iii);
  - (1.4) countable incompleteness of W (with G2's form).
- **Layer 2, the iterated rank ultraproduct and the comparison functor (filed §2).**
  - (2.1) fitting at the two levels;
  - (2.2) identity structure arrows tested on arrows arr(f), on one rank ultraproduct (G6);
  - (2.3) the comparison functor Φ : C^W → N, its values, its action on cuts, length preservation, reflection, strict
    additivity, injectivity on objects, for every z;
  - (2.4) Φ is an equivalence for z injective on the disjoint union (G2: on a set of the composite), and an isomorphism
    of categories (G5);
  - (2.5) the linear (G4), symmetric monoidal and tag-strict forms of Φ.
- **Layer 3, functors and links through two levels (filed §3).**
  - (3.1), (3.2) the composite J = G∘F̄∘Φ, its values and its equivalence;
  - (3.3)–(3.5) composites of links, the fitting lemma and the link λ(X) of F̄∘Φ, composites as compositions of ordinary
    links;
  - (3.6)–(3.8) existence, uniqueness and stability of composites, transport of arrows and cuts, zeros, sums, units and
    products.
- **Closing section 4 (comparison and use; no statement).** (a) compares with M3, (b) names the use. It is not a layer
  (C2).

### What it does not own

- **FunctorsOnRankUltraproducts (Part I):** functors on families (1.1), their conditions (1.2), right fractions (2.1), the
  universal property and the induced functor P̄ with its uniqueness (3.2), exactness, cuts and lengths of induced
  functors (4.3)(ii), (4.5), (4.6); its G1 and G3.
- **FunctorsOnRankUltraproductsPartII:** bounded rank of termwise products (1.1), the tensor product of a rank
  ultraproduct (1.3), symmetric monoidal induced functors (1.5), linear structures (2.3), tags (2.5), the inverse of an
  isomorphism of categories (4.1); its Conventions, G1, G2, G4(a).
- **FunctorsOnRankUltraproductsPartIII:** uniform families with constant 1 for length preserving maps (1.2)(iii), the
  induced F̄ and its values (1.5), what passes to F̄ (1.6)(iii)–(v), its symmetric monoidal structure (2.3), links at
  families with ≈, 0, ⊞, 1, l·m, the transports and the relations ⇝ (§§3–6, in particular 3.1–3.4, 5.1(i), (iii),
  5.3(iii), 6.1); its Conventions.
- **AbelianCategoriesWithLength:** categories with cuts and subobjects (1.1(a), (c)), ranked categories (4.4(d)).
- **AbelianCategoriesWithLengthPartII:** PP maps, the composite action on cuts, ordinary links, the conditions on maps
  (faithful, full, essentially surjective, reflecting, surjective on cuts, embedding, equivalence, strictly additive)
  (1.1(b), (d), (f), (g)); length preserving maps (4.4(c)); reflection and lifting (2.5(b)); stability under
  composition (2.5(c)).
- **AbelianCategoriesWithLengthPartIV:** fitting, presentations and rules (1)–(21), existence, the induction principle,
  closure, order and lifting, transfer, lengths, subobjects of a rank ultraproduct (1.1(a), (b), (d)–(k)), its Checks
  (1), (3), small sets and the chosen rank ultraproduct (3.3(e)), the total operations (Conventions).
- **TensorAbelianEnvelopes:** tensor products (1.1), rectangles (1.6), tags (1.10), multiplicative lengths (4.1),
  symmetric monoidal maps and their strict forms (4.6), (4.7), the monoid of links (4.9), the criterion for identity
  structure arrows (4.12). **TensorAbelianEnvelopesPartII:** composites of symmetric monoidal maps (1.3), composition of
  links (1.5), compositions (l, m, n) with their factorisation (1.6). **TensorAbelianEnvelopesPartVII:** linear
  structures and linear maps (1.2), (1.4).
- **SlopeLawsAndMaximisersPartIII:** the composite of pairs (1.1(c), (d)) and the passage of countable incompleteness
  along a map carrying one ultrafilter to another (1.1(b)(i)).
- **LengthSpacesAndPointedLimitsDictionary §1.7:** countably incomplete ultrafilters, their three forms, the principal
  case.
- **Mathlib:** the names above (Suppliers).

### Neighbours (comparisons, not owners)

- FunctorsOnRankUltraproductsPartIV §2 (squares over a change of index; prose, in the closing section, as filed).
- NonstandardExtensionsAndTransfer §1.1(d), (e); InterpolationAtRetainedPlacesPartV 4.21(f); MeasurableCardinalsAndUltrapowers
  Layer 4 (homonym). Optional prose; none is needed.
- Mathlib `Compactum.join_distrib`, `Compactum.lim_eq_str`, `Filter.Tendsto.curry`, `Filter.curry_le_prod`,
  `CountableInterFilter.curry`; Tau Ceti `Filter.Tendsto.tendsto_of_forall_tendsto`.

### Conventions (binding on the design)

- **C1 (ids: the filed numbers are kept).** No board target cites this part (consumer census, report), but the filing
  cross-refers its own items by number throughout and the family keeps filed numbers (the C1 of Parts I–III). So:
  - filed (n.m) is item n.m with its clauses unchanged: 1.1–1.4, 2.1–2.5, 3.1–3.8;
  - the Conventions stay a section of the README under that name;
  - new statements enter as final clauses of the items they generalise (G2, G3, G5, G6) or as conventions (G1, G4),
    never as items placed after an item that uses them; filed items are never renumbered;
  - the closing section keeps the id 4 with labelled paragraphs (a), (b);
  - the README publishes once the table "filed (n.m) is item n.m".
- **C2 (layers from the mathematics; §4 is not a layer; no forward edge).**
  - Three layers, named by their mathematics: Layer 1, "the composite of an ultrafilter with a reindexed family of
    ultrafilters, and limits along a bind of filters" (§1); Layer 2, "the iterated rank ultraproduct and the comparison
    functor" (§2); Layer 3, "functors and links through two levels" (§3).
  - The filed "Layer 3: two levels (§3), and the comparison (§4)" puts a comparison with a source in a layer. §4 becomes
    the closing section 4, outside the layers, with no line of needs.
  - The item graph has no cycle and, with one repair, no edge to a later item (checked; report): (1.4) uses (1.1),
    (1.2); (2.1) uses (1.1); (2.2) uses the suppliers only; (2.3) uses (1.1), (1.3)(i), (2.1); (2.4) uses (1.2), (2.1),
    (2.3); (2.5) uses (2.1)–(2.3); (3.1) uses (2.1), (2.3); (3.2) uses (2.4), (3.1); (3.4) uses (1.1), (2.1), (2.3);
    (3.5) uses (3.3), (3.4); (3.6) uses (1.1), (1.2), (3.4), (3.5); (3.7) uses (1.1), (3.1), (3.4), (3.5); (3.8) uses
    (2.5)(ii), (3.5)–(3.7).
  - **The repair.** The filed definition (3.3) ends "Under (a) and (b) the ends in (d) match, by (3.4)", a pointer to a
    later item. In the family's setting composition is total (AbelianCategoriesWithLengthPartIV, Conventions), so
    (d), γ = β∘G(arr_U(α)), is an equation of arrows that needs no matching of ends. State (3.3) without that sentence
    and put it in (3.4) as a consequence: under (a) and (b), the target of G(arr_U(α)) is the source of β, so (d) is a
    composite with matching ends.
- **C3 (citations of the family and the other board-only roadmaps).**
  - Board-only suppliers: FunctorsOnRankUltraproducts and its Parts II, III and IV, AbelianCategoriesWithLength and its
    Parts II and IV, TensorAbelianEnvelopes and its Parts II and VII, SlopeLawsAndMaximisersPartIII (briefs on the board;
    designs blocked; Part IV untriaged). None is on main, in an open roadmap pull request or in the merge order.
  - Cite them by the ids of their briefs. On lines of needs and in Dependencies paragraphs use one form the section
    check accepts for board-only suppliers, and never mix forms: either the bare form, the folder name before each id
    with no section sign ("FunctorsOnRankUltraproductsPartIII 1.5; AbelianCategoriesWithLengthPartIV 1.1(h)"), or lines
    of needs that name the suppliers without ids and signed ids in the Dependencies paragraphs. Prose keeps §. Re-check
    every citation when the suppliers' designs land, and sign a name once it has an open roadmap pull request.
  - LengthSpacesAndPointedLimitsDictionary (#6314, merge order 522) is an open roadmap pull request: cite it signed,
    "§1.7".
  - The ids, filed citation first:

    | filed citation | id |
    |---|---|
    | FunctorsOnRankUltraproducts Part I §N(N.k) | FunctorsOnRankUltraproducts N.k (its C1) |
    | FunctorsOnRankUltraproducts Part II §N(N.k), Conventions | FunctorsOnRankUltraproductsPartII N.k, Conventions (its C1) |
    | FunctorsOnRankUltraproducts Part III §N(N.k), Conventions, §§3–6 | FunctorsOnRankUltraproductsPartIII N.k, Conventions, §§3–6 (its C1) |
    | FunctorsOnRankUltraproducts Part IV §2(2.1) | FunctorsOnRankUltraproductsPartIV 2.1, the family's rule; Part IV is untriaged, prose only (closing section) |
    | AbelianCategoriesWithLength Part I §1(a), (c), §4(d) | AbelianCategoriesWithLength 1.1(a), (c), 4.4(d) |
    | AbelianCategoriesWithLength Part II §1(b), (d), (f), (g), §4(c), §5(b), (c) | AbelianCategoriesWithLengthPartII 1.1(b), (d), (f), (g), 4.4(c), 2.5(b), (c) (its C1, C2) |
    | AbelianCategoriesWithLength Part IV Conventions, §1(x), Checks (1), (3), §3(e) | AbelianCategoriesWithLengthPartIV Conventions, 1.1(x), 1.1 Checks (1), (3), 3.3(e); rule (n) is rule (n) of 1.1(b) |
    | TensorAbelianEnvelopes Part I §k(k.m) | TensorAbelianEnvelopes k.m (1.1, 1.6, 1.10, 4.1, 4.6, 4.7, 4.9, 4.12) |
    | TensorAbelianEnvelopes Part II §1(1.3), (1.5), (1.6) | TensorAbelianEnvelopesPartII 1.3, 1.5, 1.6 |
    | TensorAbelianEnvelopes Part VII §1(1.2), (1.4) | TensorAbelianEnvelopesPartVII 1.2, 1.4 |
    | SlopeLawsAndMaximisers Part III §1(c), (d), Conventions | SlopeLawsAndMaximisersPartIII 1.1(c), (d), Conventions; and 1.1(b)(i) for (1.4) (C5) |
    | MetricUltraproductsOfNormedRings §6, §6(a), "second form" | LengthSpacesAndPointedLimitsDictionary §1.7 (stale; see below) |

  - **MetricUltraproductsOfNormedRings §6 is stale.** At #7675's head that roadmap's §6 is "Ultraproducts of normed
    fields" (6.1–6.5); countably incomplete filters are a paragraph of its Conventions, which cites
    LengthSpacesAndPointedLimitsDictionary §1.7 for the ultrafilter forms. §1.7 states the three forms (a sequence of
    sets of U with empty intersection; some n : ι → ℕ tending to infinity; not a Mathlib `CountableInterFilter`) and
    that a principal ultrafilter is not countably incomplete. Cite §1.7; the filed "second form" is its third ("not a
    `CountableInterFilter`"); the filed "§6(a)" (the principal case) is §1.7 too. SlopeLawsAndMaximisersPartIII's R4
    flagged the same stale citation and left it to this triage.
  - The roadmap names are the folder names. Never write a name followed by a comma and a locator word ("Part",
    "Theorem").
  - The filed shorthands are kept and defined once: "rule (n)", "closure", "order and lifting", "transfer", "lengths"
    (AbelianCategoriesWithLengthPartIV 1.1(b), (g)–(j)); "for U-most i", "for V_i-most j", "for W-most w", "along U",
    "along V_i", "along W" (the filed Conventions, as in SlopeLawsAndMaximisersPartIII's); X∘z_i, X^z, f^z, A^z.
- **C4 (the formal setting is the family's).** The setting of AbelianCategoriesWithLength (its C1) holds; maps are
  AbelianCategoriesWithLengthPartII 1.1(a); presentations are AbelianCategoriesWithLengthPartIV 1.1(b) with total
  composition and addition. This part invents no second form. It needs from the setting: families indexed by Ω and by
  the κ_i, composed with the z_i; the type of all arrows with total composition ((3.3)(d), C2); equality of objects,
  arrows and cuts ((2.3)(i)–(iii), (3.1), (3.3)(b)). §1 needs no category: it is stated on Mathlib filters.
- **C5 (routes).**
  - **(1.4).** Route: by (1.2) (or G2's form) there is g : Ω → ι with g(z_i(j)) = i; by (1.1), g⁻¹(S) ∈ W for every
    S ∈ U, so g tends to U along W; then SlopeLawsAndMaximisersPartIII 1.1(b)(i) (an ultrafilter with a map tending to
    a countably incomplete one is countably incomplete) concludes. The filed second half (Mathlib's instance of
    `CountableInterFilter` for `Filter.map` with `Ultrafilter.eq_of_le`) is that item's own route; do not plan it again.
    The source library does the same (FubiniOn.lean, free, through FreeUl.of_tendsto of Cat/FreeUl.lean, which
    SlopeLawsAndMaximisersPartIII 1.1 cites).
  - **(1.3)(i).** The filed route (Filter.map_bind, Filter.bind_mono twice, Filter.bind_map, nhds_bind_nhds) is complete
    for arbitrary filters, proper or not; keep it.
  - **(2.2).** The filed route uses only right fractions (FunctorsOnRankUltraproducts 2.1), bifunctoriality of ⊗ on C,
    totality of T and TensorAbelianEnvelopes 4.12. FunctorsOnRankUltraproductsPartII 1.5(ii) uses the same reduction
    for an induced functor P̄; (2.2) is the statement for an arbitrary total map T and is not stated there. Keep it here
    (filed as own); name the shared reduction in a remark.
  - **(2.4).** Faithful and full is AbelianCategoriesWithLengthPartII 2.5(b) (reflection gives faithfulness; with
    surjectivity on cuts, fullness), as filed. G5 then applies FunctorsOnRankUltraproductsPartII 4.1.
  - **(3.2).** Φ by (2.4); F̄ by FunctorsOnRankUltraproductsPartIII 1.6(iii), (v); stability by
    AbelianCategoriesWithLengthPartII 2.5(c).
- **C6 (M3 and the library are compared only).**
  - OAI26RHE (M3) is cited by printed number and page, never as a route: Corollary 5.63 "Iterated limits" with its proof
    (pp. 534–535); Definition 6.28 "Rank ultraproduct" with the paragraphs after it (p. 556), the third of which states
    the iterated equivalence with rescalings multiplied; the proof of Proposition 4.26 "Integral matrix graphs" (p. 330),
    which forms the ultrafilter on a disjoint union of index sets. Printed pages equal page positions (checked).
  - (a) of the closing section compares them, as filed: M3's composite lives on pairs, its proof makes a diagonal
    choice and uses countable incompleteness, its rank categories are abelian with rescaled lengths; (2.4) asks none of
    this.
  - OAI26lib is cited by file and declaration name, never by line (N1).
- **C7 (homonyms; the README says each once).**
  - "Composite ultrafilter" W (this part; M3's "composite ultrafilter"; Mathlib `Ultrafilter.bind`); "comp(U, V)" is
    SlopeLawsAndMaximisersPartIII's composite on pairs. The source library's name "Fubini" (fubiniOn, fubini) is not
    used. "Join" is not used for J: Mathlib's `Filter.join` and `Compactum.join` are the monad join.
  - "Iterated" rank ultraproduct N against MeasurableCardinalsAndUltrapowers' iterated ultrapowers (a transfinite
    iteration of one ultrapower embedding) and NonstandardExtensionsAndTransfer's products of ultrafilters along a
    well-order.
  - "Composite" of links (3.3), a property of three links at families, against "composition" (l, m, n) of ordinary
    links (TensorAbelianEnvelopesPartII 1.6) and the "composite structure" of symmetric monoidal maps (its 1.3).
  - "Link" has the three senses of FunctorsOnRankUltraproductsPartIII's C7; "ordinary" links are those of one map.
  - "Countably incomplete" is LengthSpacesAndPointedLimitsDictionary §1.7's notion; the library's FreeUl.
  - Letters: E here is FunctorsOnRankUltraproductsPartIII's D (the filing says so); D here is a rank ultraproduct of
    (D_i) along U. Keep the filed letters and say so once.
- **C8 (the acceptance test).** `Suggested.lean` states, with `sorry`, no sorry'd data and no `set_option`:
  - **§1 on pinned Mathlib alone** (no category, no restated structure): (1.3)(i), (ii), (iii) for a filter L on ι,
    filters M : ι → Filter Ω, f : Ω → X, g : ι → X, with `Filter.bind`, `Filter.Tendsto`, `RegularSpace`,
    `WeaklyLocallyCompactSpace`, "M_i proper for L-most i" as `∀ᶠ i in L, (M i).NeBot` and "M_i an ultrafilter for
    L-most i" as `∀ᶠ i in L, ∃ u : Ultrafilter Ω, (u : Filter Ω) = M i` (or another honest Prop); (1.4) for
    W = `U.bind fun i => (V i).map (z i)`, with injectivity on the disjoint union as injectivity of
    `fun x : Σ i, κ i => z x.1 x.2` and countable incompleteness as `¬ CountableInterFilter`; and G2's form of (1.4).
    The extension of (1.2) may be stated too.
  - **§§2, 3** (in the family's setting): (2.3), existence and uniqueness of the total map Φ with (i), (ii); (2.4), for
    z injective on the disjoint union, Φ bijective on objects, surjective on cuts and an equivalence; (3.6)(iii), the
    existence of a composite of links; optionally (3.2) and (2.5)(ii). The categories with cuts, presentations, maps and
    links at families come from the `Suggested.lean` of AbelianCategoriesWithLength, its Parts II and IV and
    FunctorsOnRankUltraproducts I–III: restate them with identical bodies, or import them, as those designs decide. A
    tensor product, a symmetric monoidal structure and a linear structure are data: quantify over them or state
    existence; never a sorry'd instance. If those suppliers' acceptance tests do not exist when this part is designed,
    §§2–3 stay in the README and the risk is recorded (R4).
  - Lean names live in the roadmap's namespace and avoid the source library's (`fubiniOn`, `Inj`, `fubini`, `join`,
    `Glue`, `innerLink`, `seq`, `of_seq`, `exists_flat`, `exists_outer`, `unique_flat`, `strictData`).
  - Import only the Mathlib modules needed (Order/Filter/Ultrafilter, Order/Filter/CountableInter,
    Topology/Separation/Regular, Topology/Compactness/Compact and what they pull in), not all of Mathlib.
- **C9 (the Checks are kept).** The filed Checks are part of the specification, written in the design's own words. Each
  was re-verified (report, "Check of the filed mathematics"):
  - §1: U principal at i₀ (W is the image of V_(i₀); (ii) becomes "every neighbourhood of x contains g(i₀)"); every V_i
    principal (change of variable); properness cannot be dropped from (ii) (improper M_i); proper filters do not
    suffice in (iii) (cofinite L on ℕ, M_i principal on {(i, 0), (i, 1)}, f = ±1/(i + 1)); regularity cannot be dropped
    from (ii) (two points, open sets ∅, {a}, {a, b}); compact neighbourhoods cannot be dropped from (iii) (ℚ,
    f(i, k) within 1/(k + 1) of √2/(i + 1)); injectivity cannot be dropped from (1.4) (Ω a point, W principal).
  - §2: the bound r itself can fail in the converse of (2.1)(ii) (lengths (1 + 1/(j + 1))·dim); for U principal at i₀
    and V_(i₀) principal, Φ is bijective on objects for every z (explained by G2); injectivity cannot be dropped from
    (2.4) (Ω a point, V nonprincipal, pairwise distinct lines of k²; there Φ is the diagonal functor of
    FunctorsOnRankUltraproductsPartIV, not surjective on cuts).
  - §3: G the identity and canonical links give the canonical link of J; ≈ and not equality in (3.6)(iv); injectivity
    cannot be dropped from (3.6)(iii) (length 0, S(j) = k^j).
  - Add a Check for G2 (below).

### Notes

- **N1 (the library's form, for Lean notes only).** The composite is fubiniOn (Cat/UP/FubiniOn.lean, with Inj,
  Inj.extend, eventually, tendsto, free); the converse limits are tendsto_iff and tendsto_inner (FubiniLimit.lean);
  fitting at two levels, Φ (fubini, built from a private functor on families by desc) with fubini_ob, fubini_arr,
  fubini_cut, injective_fubini_ob, bijective_fubini_ob, fubini_cutSurj, fubini_isEquiv (Fubini.lean); the criterion
  strictData and the strict forms fubini_strictData (FubiniTensor.lean); J (join) with join_ob, join_arr, join_cut,
  join_cutSurj, join_embeds, join_isEquiv and the structure Glue (Join.lean); fits_iff, innerLink, seq, of_seq,
  exists_flat, exists_outer, exists_flat_any, unique_flat, unique_outer, same, congr, arr_iff, cut_iff, cut, zero, plus
  (Glue.lean); one, mul (GlueTensor.lean). Declarations about rank ultraproducts take `UPTheory`, `Small.{1}` of ι, Ω
  and every κ_i, and the subobject class `Reg` as instance arguments. None of this enters a statement (G1).
- **N2 (Mathlib and Tau Ceti locators).** Every filed Mathlib and Tau Ceti file and line range lands on the declaration
  it names at the pin (report). The README cites full declaration names, never lines: `Ultrafilter.bind`,
  `Ultrafilter.map`, `Ultrafilter.mem_map`, `Ultrafilter.eq_of_le`, `Filter.eventually_bind`, `Filter.map_bind`,
  `Filter.bind_map`, `Filter.bind_mono`, `Filter.Tendsto`, `Filter.curry_le_prod`, `nhds_bind_nhds`, `RegularSpace`,
  `exists_mem_nhds_isClosed_subset`, `IsClosed.mem_of_tendsto`, `WeaklyLocallyCompactSpace`, `exists_compact_mem_nhds`,
  `IsCompact.ultrafilter_le_nhds`, `Filter.Eventually.choice`, `Function.extend`, `Function.Injective.extend_apply`,
  `Compactum.join_distrib`, `Compactum.lim_eq_str`, `le_of_tendsto`; the instance of `CountableInterFilter` for
  `Filter.map` is unnamed (Mathlib/Order/Filter/CountableInter.lean); Tau Ceti
  `Filter.Tendsto.tendsto_of_forall_tendsto`. Optional comparisons: `Filter.Tendsto.curry`, `CountableInterFilter.curry`.
- **N3 (likely later consumers).** The filing's "Why" and closing paragraph (b) name a roadmap on limits of categories
  of bundles along ultrafilters taken at two levels; it is filed nowhere (not on main, in a pull request, on the board
  or in the merge order; the base's N3). Prose only. The end goal is RankAndOrderOfVanishing (open pull request
  #7620).
- **N4 (the corollary that the filing names).** The filing ends (2.4) with "Φ is total, full, faithful and bijective on
  objects, which are the hypotheses of FunctorsOnRankUltraproducts Part II §4(4.1)". G5 states the conclusion; the
  design may make it the headline form of (2.4) ("the rank ultraproduct along W and the iterated one are isomorphic
  categories with cuts").

## Final targets

Notation as in Scope. Locators are the filed numbers (C1); the library's declarations are in N1 and the report. Status
T1 unless said.

1. **The composite ultrafilter (filed (1.1); cited).** W is `Ultrafilter.bind` of U with the images
   `Ultrafilter.map z_i V_i`: S ∈ W iff z_i⁻¹(S) ∈ V_i for U-most i; a property holds for W-most w iff, for U-most i,
   it holds at z_i(j) for V_i-most j (`Filter.eventually_bind`). comp(U, V) (SlopeLawsAndMaximisersPartIII 1.1(c)) is
   the case κ_i = K, Ω = ι × K, z_i(k) = (i, k); when every κ_i is one set K, W is the image of comp(U, V) under
   (i, k) ↦ z_i(k) (written here; `Filter.map_bind`).
2. **Injectivity on the disjoint union and extension (filed (1.2)).** z is injective on the disjoint union if
   (i, j) ↦ z_i(j) is injective on Σ_i κ_i, equivalently every z_i is injective and their images are pairwise disjoint;
   the inclusions into Σ_i κ_i and k ↦ (i, k) into ι × K are examples. For such z, nonempty sets S_w and
   f_i(j) ∈ S_(z_i(j)), some g ∈ Π_w S_w has g(z_i(j)) = f_i(j) for all i, j (`Function.extend`,
   `Function.Injective.extend_apply` for one set S). G2 adds the almost-everywhere form.
3. **Headline (i): limits along a bind of filters (filed (1.3)).** L a filter on ι, M_i filters on Ω, X a topological
   space, f : Ω → X, g : ι → X, x ∈ X; bind(L, M) is `Filter.bind`.
   - (i) If f tends to g(i) along M_i for L-most i and g tends to x along L, then f tends to x along bind(L, M).
   - (ii) X regular, M_i proper for L-most i, f tends to g(i) along M_i for L-most i: f tends to x along bind(L, M) iff
     g tends to x along L.
   - (iii) X regular and weakly locally compact, M_i an ultrafilter for L-most i, f tending to x along bind(L, M): some
     g : ι → X has f tending to g(i) along M_i for L-most i and g tending to x along L.

   X need not be Hausdorff. The case of the Lean files is L = U, M_i = map z_i V_i; SlopeLawsAndMaximisersPartIII
   1.1(d) is the case of (i) for comp(U, V). Comparisons: `Compactum.join_distrib` with `Compactum.lim_eq_str` for (ii);
   Tau Ceti `Filter.Tendsto.tendsto_of_forall_tendsto` for product filters; `Filter.curry_le_prod`,
   `Filter.Tendsto.curry` for a constant inner filter. Status T1; beyond the case of the Lean files, written here.
4. **Countable incompleteness (filed (1.4)).** If U is countably incomplete (LengthSpacesAndPointedLimitsDictionary §1.7)
   and z is injective on the disjoint union, W is countably incomplete; nothing is asked of the V_i.
   SlopeLawsAndMaximisersPartIII 1.1(d) is the case of pairs. Route C5. G2 adds the general hypothesis.
5. **Fitting at the two levels (filed (2.1)).** (i) No rank ultraproduct, no smallness: X fitting along W with bound r
   gives X∘z_i fitting along V_i with bound r for U-most i; likewise arrows and cuts. (ii) X fitting along W with bound
   r gives X^z fitting along U with bound r; conversely, X∘z_i fitting along V_i for U-most i and X^z fitting along U
   with bound r give X fitting along W with every bound s > r; f^z, A^z fit for fitting f, A. The bounds are written
   here.
6. **Identity structure arrows tested on families (filed (2.2)).** C a rank ultraproduct of (C_i)_(i ∈ I) with subobjects
   and with products, with the tensor product of FunctorsOnRankUltraproductsPartII 1.3; D′ an additive category with
   cuts with a tensor product; T : C → D′ total with (a) T(1) = 1, (b) T(arr f ⊗ arr g) = T(arr f) ⊗ T(arr g) for
   fitting f, g, (c) T(c_(x,y)) = c_(T(x),T(y)). Then T(a ⊗ b) = T(a) ⊗ T(b) for all arrows, and T has identity
   structure arrows (TensorAbelianEnvelopes 4.12). G6 generalises the tensor product.
7. **The comparison functor (filed (2.3)).** For every z, P(X) = ob_U(X^z), P(f) = arr_U(f^z) is a functor on families
   from (C_w) to N along W (FunctorsOnRankUltraproducts 1.1), exact in the middle and length preserving (its 1.2); Φ,
   the total map it induces (its 3.2, 4.3(ii)), is the only total map with (i) Φ(ob_W X) = ob_U(X^z) and (ii)
   Φ(arr_W f) = arr_U(f^z) for fitting X, f; Φ is a PP map with (iii) Φ(cut_W A) = cut_U(A^z); it preserves lengths,
   reflects cuts, is strictly additive and injective on objects.
8. **Headline (ii): the comparison is an equivalence (filed (2.4)).** If z is injective on the disjoint union (G2: on
   a set of the composite), Φ is bijective on objects, surjective on cuts, an embedding and an equivalence
   (AbelianCategoriesWithLengthPartII 1.1(g)); faithful and full (its 2.5(b); deduced here). Nothing is asked of U or
   the V_i: principal ones allowed, none countably incomplete. G5 adds the strict inverse.
9. **Linear, symmetric monoidal and tag-strict forms (filed (2.5)).** For every z: (i) for K a field (G4: a commutative
   ring) and every C_w linear over K, Φ is K-linear for the structures of FunctorsOnRankUltraproductsPartII 2.3; (ii)
   if every C_w is with products, Φ(1) = 1, Φ(a ⊗ b) = Φ(a) ⊗ Φ(b), Φ(c_(x,y)) = c_(Φ x, Φ y) for the tensor products of
   its 1.3, so Φ is symmetric monoidal with identity structure arrows (by item 6); (iii) with tags (TensorAbelianEnvelopes
   1.10), Φ(e_r(x)) = e_r(Φ(x)) (StrictTag, its 4.7) for the tags of FunctorsOnRankUltraproductsPartII 2.5.
10. **The composite through two levels (filed (3.1), (3.2)).** ι, Ω, κ_i small (G1), every C_w with subobjects (G3),
    every F_i : N_i → D_i total, PP and length preserving, so (F_i) is uniform with constant 1
    (FunctorsOnRankUltraproductsPartIII 1.2(iii)) and induces F̄ : N → D (its 1.5); G : D → E a map. J = G∘F̄∘Φ has
    J(ob_W X) = G(ob_U(F(X^z))), J(arr_W f) = G(arr_U(F(f^z))), and J(cut_W A) = G(cut_U(F(A^z))) for G PP (3.1). For z
    injective on the disjoint union (G2) and G PP: G and every F_i surjective on cuts, embeddings, equivalences give J
    the same (3.2).
11. **Composites of links (filed (3.3)–(3.5)).** For links l_i of F_i at S_i (along V_i), m of G at T (along U) and n of
    J at R (along W), n is a composite of (l_i) with m if (a) y_i = T_i for U-most i, (b) R_(z_i(j)) = S_i(j) for U-most
    i and V_i-most j, (c) the targets agree, (d) γ = β∘G(arr_U(α)) (3.3; C2). For X restricting to the sources: X fits
    along W iff (ob_i(S_i))_i fits along U (3.4)(i), iff y fits along U for length preserving PP F_i (ii); α fits for
    total F_i (iii); λ(X) = (ob_W X, ob_U(y), arr_U(α)) is an ordinary link of F̄∘Φ (iv). Composites are exactly the
    compositions (λ(R), |m|, |n|) of TensorAbelianEnvelopesPartII 1.6 for F̄∘Φ and G (3.5)(i), (ii).
12. **Headline (iii): existence, uniqueness and stability of composites (filed (3.6)).** (i) For X restricting to the
    sources and y_i = T_i for U-most i, a composite with family X exists; (ii) given n at R restricting to the sources
    and Z with y_i = Z_i for U-most i, some m at Z makes n a composite; (iii) for z injective on the disjoint union (G2)
    and y_i = T_i for U-most i, a composite exists; (iv) composites of (l_i) with m are ≈, and m is determined up to ≈ by
    (l_i) and n; (v) the notion is invariant under ≈ in every argument and depends on the l_i for U-most i only.
13. **Transport through two levels (filed (3.7)).** For composites n of (l_i) with m and n′ of (l′_i) with m′: (i) if
    (l_i, l′_i) : f∘z_i ⇝ a_i for U-most i, then (m, m′) : a ⇝ b iff (n, n′) : f ⇝ b, for G any map; (ii) if
    l_i : A∘z_i ⇝ B_i for U-most i, then m : B ⇝ c iff n : A ⇝ c, for G PP; (iii) for every family A of cuts,
    n(A) = m(B) with B_i = l_i(A∘z_i).
14. **Zeros, sums, units, products (filed (3.8)).** (i) The zero link of J is a composite of zero links; n ⊞ n′ is a
    composite of (l_i ⊞ l′_i) with m ⊞ m′. (ii) With products on the C_w and D_i, subobjects on the D_i, a tensor
    product on E and symmetric monoidal G, F_i, for the composite structure of J (TensorAbelianEnvelopesPartII 1.3 from
    G, F̄ (FunctorsOnRankUltraproductsPartIII 2.3) and Φ (item 9)): the unit link of J is a composite of unit links, and
    n·n′ a composite of (l_i·l′_i) with m·m′.
15. **Closing section 4 (comparison and use; no statement).** (a) M3 Corollary 5.63 with its proof, Definition 6.28 with
    the paragraphs after it and the proof of Proposition 4.26, against (1.2), (1.3)(i) and (2.4) (C6); the converse
    limits, (1.4), (2.2), (2.5) and §3 come from the library only; FunctorsOnRankUltraproductsPartIII §1 and
    FunctorsOnRankUltraproductsPartIV 2.1 named in prose. (b) The use: limits of categories of bundles along
    ultrafilters at two levels (N3).

The definitions (1.1), (1.2), (3.3) and the lemmas (2.1), (3.4) are the language of these targets and are stated in
full.

### General statements beside the filed ones (principle 3)

- **G1, every presentation (a convention on all of §§2–3; T1, written here as filed).**
  - *Statement.* Every item of §§2–3 holds for all presentations C^W, N_i, N, D with strict lengths of the families
    along W, V_i and U (AbelianCategoriesWithLengthPartIV 1.1(b)), honest meets not assumed; the chosen rank
    ultraproducts are one instance. Smallness of ι, Ω and the κ_i is needed only for the existence of chosen ones
    (AbelianCategoriesWithLengthPartIV 1.1(e), 3.3(e)).
  - *Why.* The filing says so in its Conventions; Parts I–III state their items so (their G1), and the comparison of two
    constructions over a double index is a statement about two presentations.
- **G2, injectivity on a set of the composite (final clauses of (1.2), (1.4), (2.4), (3.2), (3.6)(iii); T1).**
  - *Statement.* Say that z is injective almost everywhere if, for some S ∈ U and T_i ∈ V_i (i ∈ S), (i, j) ↦ z_i(j) is
    injective on {(i, j) : i ∈ S, j ∈ T_i}; equivalently, it is injective on a member of the composite of U with the
    images of the V_i in the disjoint union of the κ_i. (1.2)'s extension then holds for i ∈ S and j ∈ T_i; (2.4),
    (3.2) and (3.6)(iii) hold under it. (1.4) holds as soon as the images z_i(T_i), i ∈ S, are pairwise disjoint for
    some such S and T_i; each z_i need not be injective.
  - *Route.* Every route that uses the hypothesis uses it only through (1.2) (lifting objects, cuts, families of
    sources, or the map g of (1.4)), and every conclusion depends on the families only for U-most i and V_i-most j
    (rules (1), (3) at both levels, (1.1)). Extend along z on the set {z_i(j) : i ∈ S, j ∈ T_i} and put 0 (or any
    value) elsewhere. For (1.4), g(z_i(j)) = i for i ∈ S, j ∈ T_i still gives g⁻¹(S′) ∈ W for S′ ∈ U, so g tends to U
    along W (C5).
  - *Check.* The filed principal case (U principal at i₀, V_(i₀) principal at j₀) is the case S = {i₀}, T_(i₀) = {j₀},
    whatever z is. The filed counterexample (Ω a point, V nonprincipal) is not covered: a constant map is injective on
    no member of a nonprincipal ultrafilter. An example beyond the filed hypothesis: ι = κ_i = ℕ, Ω = ℕ × ℕ,
    z_i(j) = (i, ⌊j/2⌋), every V_i containing the even numbers. No z_i is injective, so z is not injective on the
    disjoint union; but the images {i} × ℕ are pairwise disjoint, so W is countably incomplete whenever U is, and z is
    injective on S = ℕ, T_i = the even numbers, so (2.4) applies.
- **G3, subobjects for W-most w (final clause of (2.3)–(2.5) and §3; T1).**
  - *Statement.* "Every C_w has subobjects" can be weakened to "C_w has subobjects for W-most w".
  - *Route.* By (1.1), for U-most i, C_(z_i(j)) has subobjects for V_i-most j; so N_i has subobjects for U-most i and N
    has subobjects (AbelianCategoriesWithLengthPartIV 1.1(k) in its almost-everywhere form, its G2); Part I's 3.2, 4.3
    and Part III's 1.5 hold in this form (their G3, G2).
- **G4, rings in place of fields (a convention on (2.5)(i); T1).** (2.5)(i) holds for a commutative ring K, with linear
  structures and K-linear maps as in TensorAbelianEnvelopesPartVII's G0; FunctorsOnRankUltraproductsPartII states 2.3
  for commutative rings (its G4(a)). No route divides by a scalar.
- **G5, the strict inverse (final clause of (2.4); deduced here; T1).**
  - *Statement.* Under (2.4), Φ is bijective on arrows and on cuts, and there is exactly one total map Φ⁻¹ : N → C^W with
    Φ∘Φ⁻¹ and Φ⁻¹∘Φ the identities, as equalities of maps; Φ⁻¹ is PP, strictly additive and an equivalence; under
    (2.5)(ii) it is symmetric monoidal with identity structure arrows, and under (2.5)(iii) tag-strict.
  - *Route.* (2.4) and (2.3) make Φ total, full, faithful, bijective on objects, strictly additive and a PP embedding;
    FunctorsOnRankUltraproductsPartII 4.1(i), (iii)–(v).
  - *Why.* It is the form in which "the rank ultraproduct along W is the iterated one" is used, and the filing names
    exactly these hypotheses (N4).
- **G6, (2.2) for every tensor product (final clause of (2.2); T1).**
  - *Statement.* (2.2) holds for every presentation C of (C_i) along U with a strict length, the C_i having subobjects
    for almost all i, and every tensor product on C (TensorAbelianEnvelopes 1.1); the C_i need no products.
  - *Route.* The filed route uses of C only right fractions (FunctorsOnRankUltraproducts 2.1, with its G3) and
    bifunctoriality of ⊗; of T only totality and (a)–(c).

## Suppliers

Each cited statement was read where it stands, in the supplier's brief or filed text on the board, at its pull request
head, or in the pinned library (report, "Supplier contracts"). The board-only ones must precede this part in the merge
order; none is in it yet.

- **FunctorsOnRankUltraproducts** (base; brief `packages/FunctorsOnRankUltraproducts/target.md`, design #47924 blocked):
  1.1, 1.2, 2.1, 3.2 (ii), (iii), 4.3(ii), 4.5, 4.6; its G1, G3.
- **FunctorsOnRankUltraproductsPartII** (brief on the board, design #47956 blocked): Conventions, 1.1, 1.3, 1.5, 1.5(ii)
  (the shared reduction, remark of (2.2)), 2.3, 2.5, 4.1(i), (iii)–(v) (G5); its G1, G2, G4(a). Its brief lists this
  part as consumer of Conventions, 1.1, 1.3, 1.5, 1.5(ii), 2.3, 2.5, 4.1.
- **FunctorsOnRankUltraproductsPartIII** (brief on the board, design #48028 blocked): Conventions, 1.2(iii), 1.5,
  1.5(i)–(iii), 1.6(iii)–(v), 2.3, 3.1–3.4 (with 3.2(i), 3.4(i), (iii)), §§3–6 for the notation, 5.1(i), (iii), 5.3(iii),
  6.1; its G1, G2. Its brief lists this part as consumer of exactly these.
- **FunctorsOnRankUltraproductsPartIV** (target #47031, claimed, untriaged): 2.1 in prose only (closing section).
- **AbelianCategoriesWithLength** (design #46901, brief): 1.1(a), (c), 4.4(d).
- **AbelianCategoriesWithLengthPartII** (design #46900, brief): 1.1(b), (d), (f), (g), 4.4(c), 2.5(b), (c).
- **AbelianCategoriesWithLengthPartIV** (design #47006, brief): Conventions, 1.1(a), (b) with rules (1)–(21), 1.1(d)–(k),
  1.1 Checks (1), (3), 3.3(e); its G2 (for G3).
- **TensorAbelianEnvelopes** (design #47178, brief): 1.1, 1.6, 1.10, 4.1, 4.6, 4.7, 4.9, 4.12.
- **TensorAbelianEnvelopesPartII** (design #47189, brief): 1.3, 1.5, 1.6.
- **TensorAbelianEnvelopesPartVII** (design #47239, brief): 1.2, 1.4; its G0 (for G4).
- **SlopeLawsAndMaximisersPartIII** (design #47931, brief): Conventions ("U-most"), 1.1(b)(i) (route of (1.4), C5),
  1.1(c), (d) (the case of pairs). Its brief lists this part as consumer of 1.1(c), (d); the design should add 1.1(b)(i)
  to that list.
- **LengthSpacesAndPointedLimitsDictionary** (open pull request #6314, merge order 522): §1.7, countably incomplete
  ultrafilters, their forms and the principal case (read at the head), in place of the stale "MetricUltraproductsOfNormedRings
  §6" (C3).
- **Mathlib (pinned; every filed locator verified):** the names of N2.
- **Tau Ceti (pinned):** `Filter.Tendsto.tendsto_of_forall_tendsto`, a comparison only.
- **Additions.** The filing asks no supplier for an addition, and none is needed: everything it calls known is stated
  where it says (with the one correction of C3), and its own items are general statements no supplier plans.
  SlopeLawsAndMaximisersPartIII keeps the case of pairs (its R6); (1.3) and (1.4) are pure filter topology, upstream
  candidates for Mathlib, and are planned here, not as additions.

## Consumers

- **On the board:** none. No open target or design cites this part (all 260 open board issues read; report, "Consumer
  census"). The family's other briefs name it only as the owner of iterated ultraproducts, and SlopeLawsAndMaximisersPartIII's
  brief (R6) as the owner of the reindexed composite and its limits.
- **Uses named by the filing (prose):** the roadmap on limits of categories of bundles along ultrafilters at two levels,
  which takes J as the generic functor of the limit along the composite (an equivalence by (3.2)), records links at the
  two levels by rules mirroring (3.3), (3.6)–(3.8), and compares rows of real numbers by (1.1)–(1.3) and (1.4); filed
  nowhere (N3). End goal RankAndOrderOfVanishing (#7620).

## Sources

Every text below was read through the sources service; none is missing, and no references request was made.
`packages/FunctorsOnRankUltraproductsPartV/sources.toml` records both keys (0 problems on `sources check`); the keys are
the family's.

- **OAI26lib.** OpenAI, the formal library in the authors' repository openai/math at commit 25d68c0 (Apache-2.0; licence
  class author-page, certified). Keyed by Cat/UP/Fubini.lean; also read at the same commit: Cat/UP/FubiniOn,
  FubiniLimit, FubiniTensor, Join, Glue, GlueTensor. Every filed line range lands on the declarations it names; no file
  has a `sorry`, an `admit` or an axiom; the seven files have the same blobs at the repository's head 0364b3e (report).
  Machine-written; read as text, not built; cited by file and declaration name (N1).
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math
  Release preprint, December 19, 2026 edition (M3), same repository and commit (author-page, certified). Not refereed;
  compared only (C6). Locators: Corollary 5.63 with its proof (pp. 534–535), Definition 6.28 with the paragraphs after
  it (p. 556), the proof of Proposition 4.26 (p. 330). Printed pages equal page positions.
- **Mathlib and Tau Ceti** at the pins, by declaration (N2).
- No book or paper is needed: every filed statement and G1–G6 has a complete route from Mathlib, the cited suppliers and
  earlier items (report, "Check of the filed mathematics").

## Risks

- **R1 (the family is held for a re-plan).** On 2026-12-27 the operator held the designs of FunctorsOnRankUltraproducts
  I–III and SlopeLawsAndMaximisersPartIII (#47924, #47956, #48028, #47931): they follow the source collection's
  December 19 proofs, and the family is being re-planned to follow its December 25 proof. This part's design will
  likely be held too. The seven library files are unchanged at the repository's head (same blobs), so the filed
  locators survive; the re-plan may change which of this part's items the family needs, not their mathematics.
- **R2 (the suppliers are not designed).** Parts I–III, AbelianCategoriesWithLength I, II, IV, TensorAbelianEnvelopes
  I, II, VII and SlopeLawsAndMaximisersPartIII have briefs and blocked designs; Part IV is untriaged. Their designs may
  renumber: the design re-checks every id of C3.
- **R3 (merge order).** No part of either family is in the merge order. This part must follow FunctorsOnRankUltraproducts
  I–IV, AbelianCategoriesWithLength I, II, IV, TensorAbelianEnvelopes I, II, VII (and through Part II, V, VI, VIII),
  SlopeLawsAndMaximisersPartIII with its suppliers, and LengthSpacesAndPointedLimitsDictionary (522). It is the family's
  last part and nothing on the board consumes it. None of its suppliers cites it on a route (SlopeLawsAndMaximisersPartIII
  names it only in its boundary R6), so there is no cycle.
- **R4 (Suggested.lean has no pinned base for §§2–3).** Neither library has categories with cuts, presentations or links
  at families; the acceptance test for §§2–3 restates definitions that must match the suppliers' acceptance tests (C8),
  none of which exists yet. §1 is statable on pinned Mathlib now. A Lean statement of N over N_i also needs the
  presentations of the N_i to be families of categories in one universe; with G1 this is a hypothesis, not a
  construction.
- **R5 (the formal setting; C4).** (3.3)(d) and the transports need total composition; with Mathlib's dependent hom
  types only, (2.3)(i)–(iii) become equalities up to `eqToHom`, and (3.3)(d) must be stated for matching ends, with C2's
  sentence moved into (3.4).
- **R6 (a stale filed citation; C3).** "MetricUltraproductsOfNormedRings §6" must not reach a line of needs; that
  roadmap is a draft pull request and has renumbered.
- **R7 (sources).** The library and M3 are machine-written and unrefereed. No statement rests on them: each has its own
  route, checked in the report, and they are cited as locators and for comparison. Both are legally readable on the
  authors' repository (Apache-2.0) and in the cache.
- **Nothing far above the libraries.** §1 is filters and topology in Mathlib's language; §§2–3 are the family's
  categories with cuts and real lengths, ultrafilter limits of bounded real families and the calculus of links of
  Parts I–III. The scale is set by AbelianCategoriesWithLengthPartIV's presentation, which this part takes as given.
