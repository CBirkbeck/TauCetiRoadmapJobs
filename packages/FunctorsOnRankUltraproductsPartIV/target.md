Verdict: part-ii
Name: FunctorsOnRankUltraproductsPartIV
Base: FunctorsOnRankUltraproducts
Owner: none

# Functors on rank ultraproducts, Part IV: the diagonal functor and constant functors, squares over a change of index, subquotient presentations along links, functors back from a rank ultrapower, and local lengths on sums, subobjects, quotients and cells

Filed as board issue #47031. It is Part IV of the five-part family FunctorsOnRankUltraproducts, each part its own board
target:
- Part I, FunctorsOnRankUltraproducts (#46266): isomorphisms modulo rank zero, right fractions, the universal property,
  induced functors and completeness. Brief `packages/FunctorsOnRankUltraproducts/target.md`; design #47924 (blocked).
- Part II, FunctorsOnRankUltraproductsPartII (#46329): the tensor product, linear structures and tags of a rank
  ultraproduct. Brief on the board; design #47956 (blocked).
- Part III, FunctorsOnRankUltraproductsPartIII (#46789): uniform families of functors, the functor F̄ they induce, and
  links at fitting families. Brief on the board; design #48028 (blocked).
- Part IV, this entry (#47031).
- Part V, FunctorsOnRankUltraproductsPartV (#47188): the composite ultrafilter, iterated rank ultraproducts and the
  comparison functor, functors and links through two levels. Open target, not triaged.

The design reads the whole filed text, `packages/FunctorsOnRankUltraproductsPartIV/filed.md`, which is the
specification. This brief records the verdict and binds the design to the conventions C1–C11, the general statements
G1–G4 and the notes N1–N4 below. The report (`reports/TARGET-FunctorsOnRankUltraproductsPartIV.md`) records the
searches, the check of every filed locator and route, and the consumer census.

The most important items:
- **`part-ii` on FunctorsOnRankUltraproducts.** The filing names itself Part IV of the family and continues Parts I–III
  in their direction: Part III induces functors between rank ultraproducts of two families over one index set and
  links at fitting families; this part adds the functor from a category into its own rank ultrapower, functors
  composed with it, squares that change the index set and the ultrafilter, the transport of subquotient presentations
  along links at families, and functors back from an ultrapower. The board gives the later parts of a filed family
  `part-ii` on its Part I, as for Parts II and III.
- **No duplicate, no merge.** Nothing on main, in an open roadmap pull request, in a board package or in the pinned
  libraries states a diagonal functor into a rank ultrapower, squares of links over a change of index, subquotient
  presentations along links at families, functors back from an ultrapower, or the rules of §5 for local lengths. The
  base's, Part II's and Part III's briefs assign exactly these to Part IV. TensorAbelianEnvelopesPartVI's brief
  excludes "the local length on sums and cells" from that part and names this part's §5 as its owner.
- **Two filed citations are stale (C11).** "MetricUltraproductsOfNormedRings §6" for countably incomplete ultrafilters
  is the numbering of that roadmap's triage brief. At its open pull request (#7675) the notion is in its Conventions,
  cited from LengthSpacesAndPointedLimitsDictionary §1.7, its owner (#6314). "RankAndOrderOfVanishing §§9–10" names
  sections that #7620 does not have.
- **Four general statements.** G1 is the family's convention: every statement holds for every presentation. G2 lets
  the constant functors (1.3), (1.4) use families uniform on bounded ranks (FunctorsOnRankUltraproductsPartIII 1.7,
  2.5; that brief anticipates this use). G3 takes (1.2)(ii) over a commutative ring. G4 asks subobjects of the C_i
  only for almost all i in (1.4)(iv) and (3.2)(vi).
- **A new Check for the hypothesis (4.2).** It fails for the finite-dimensional vector spaces over ℚ (C9). It is a
  largeness condition on C, which is how the collection uses it (for "monster" categories).
- **The closing section 6 is not a layer.** It compares with M3 and names the uses, and §5 is no longer a layer
  "with a complement" next to §4 (C2).

## Scope

### Why `part-ii`

- The filing is the fourth of five filed parts of FunctorsOnRankUltraproducts. It cites Part II (the tensor product
  1.3, linear structures 2.3, tags 2.5) and Part III (uniform families 1.1, 1.3, the induced functor 1.5, strict forms
  2.4, and the whole calculus of links at families 3.1–7.2) item by item.
- It extends them in their direction:
  - §1 is Part III's induced functor precomposed with the diagonal;
  - §2 compares links at families over two index sets;
  - §3 lifts TensorAbelianEnvelopesPartIII's subquotient presentations under one map (its 3.2) to links at families;
  - §4 goes back from an ultrapower to the category.
- It is not a part of AbelianCategoriesWithLength or of TensorAbelianEnvelopes. Those families own maps, links of one
  map, the rank ultraproduct, presentations under one map and local lengths, and they list this part as a consumer.
- As a roadmap: "Functors on rank ultraproducts, Part IV: the diagonal functor and constant functors, squares over a
  change of index, subquotient presentations along links, functors back from a rank ultrapower, and local lengths on
  sums, subobjects, quotients and cells".

### No duplicate

Searched on main, in the open roadmap pull requests (`roadmaps grep`, seventeen phrases), in the board's briefs,
packages and issues, and in pinned Mathlib and Tau Ceti (report, "Searches"). Nothing plans the theory of this part.
The libraries and other roadmaps own setting-free forms, which the design cites as comparisons and never re-plans:
- **Mathlib.**
  - The diagonal into an ultrapower of a type: `Filter.Germ.const`, injective along a proper filter
    (`Filter.Germ.const_inj`).
  - The functor with one value, another notion than this part's constant functor: `CategoryTheory.Functor.const`.
  - Limits along maps of ultrafilters: `Filter.Tendsto`, `Ultrafilter.map`, `Ultrafilter.coe_map`,
    `Ultrafilter.coe_le_coe`.
  - Choice of a family from "for almost all i there is one": `Filter.skolem`.
  - Smallness: `Small`, `small_union`, `small_iUnion`.
  - Filters from a basis: `FilterBasis`, `FilterBasis.filter`, `Filter.IsBasis.filter`.
  - `CountableInterFilter`.
- **Tau Ceti.** Nothing. It has no ultraproduct of categories, no category with cuts, no link and no local length
  (searched; report).
- **Roadmaps.**
  - MetricUltraproductsOfNormedRings §2.4 (#7675): the diagonal of a reduced product of seminormed groups, another
    object.
  - SpectralSequencesAndConvergence §1.1 (main): subquotient presentations as pairs of subobjects in an abelian
    category, another form; TensorAbelianEnvelopesPartIII owns the family's form.
  - SaturationAndQuantifierElimination §0.4 (main) and NonstandardExtensionsAndTransfer (#8484): saturation of
    ultraproducts of first-order structures. The filed Check of §4 sets (4.2) beside the first; no relation is claimed.

### No merge

Each open target and design was compared by object (report, "Consolidation"):
- **DESIGN-FunctorsOnRankUltraproducts (#47924)** is the base. **DESIGN-FunctorsOnRankUltraproductsPartII (#47956)**
  and **DESIGN-FunctorsOnRankUltraproductsPartIII (#48028)** are suppliers. Their briefs assign constant and diagonal
  functors, squares, subquotients and functors back to this part, and plan none of them.
- **TARGET-FunctorsOnRankUltraproductsPartV (#47188)** is a later part. It cites this part once, §2(2.1), in its
  closing comparison, and owns another theory: the composite ultrafilter and the comparison functor of iterated rank
  ultraproducts. The filing defers that equivalence to it (§6(a)).
- **TARGET-LocalEvaluationStates (#47443)** is a consumer. Its routes cite §5(5.1)(ii), (iv), and its "Owned
  elsewhere" names §5.
- **DESIGN-TensorAbelianEnvelopesPartIII (#47197)** owns presentations under one map (its 3.2). This part's §3 takes
  links at families in place of the map; the brief of that part lists this part as consumer of §§1–3.
- **DESIGN-TensorAbelianEnvelopesPartVI (#47224)** owns the calculus of a local length along arrows (its §1). Its brief
  excludes sums and cells and names this part's §5.
- **DESIGN-AbelianCategoriesWithLength, PartII, PartIV (#46901, #46900, #47006)**, **DESIGN-TensorAbelianEnvelopes,
  PartII (#47178, #47189)** are suppliers.
- **DESIGN-NonstandardExtensionsAndTransferPartII (#47069)**, **DESIGN-RecordingOnMatchedPairs (#47970)**,
  **DESIGN-ProjectionValuedMeasuresOnRankedRingsPartII (#47868)** and the HyperfiniteLengthCategories family mention
  ultrapowers. None has a diagonal into a rank ultrapower, squares of links, presentations along links or functors back.

### What this part owns

Throughout, the categories are additive categories with cuts (AbelianCategoriesWithLength 1.1(a)), each with a length
unless said, and U, V are ultrafilters with no condition unless said. A rank ultraproduct is
AbelianCategoriesWithLengthPartIV 1.1(d) with the rules (1)–(21) of its 1.1(b) (G1: every presentation).

- **Layer 1: the diagonal functor, constant functors and squares over a change of index (filed §§1, 2).**
  - §1:
    - constant families fit (1.1);
    - the diagonal functor Δ : C → C^U with its action on cuts, lengths, injectivity, strict additivity, linearity,
      symmetric monoidal structure with identity structure arrows, tags, and reflection of cuts for ranked C (1.2);
    - constant functors c = G∘F̄∘Δ (1.3);
    - the links l° of G that the ordinary links of c give, with transport, cuts, zero, sums, unit and products (1.4).
  - §2: squares over φ : K → I (2.1); reflection of arrows, zero, sums and comparison (2.2); cuts, subobjects and
    quotients through a square (2.3).
- **Layer 2: subquotient presentations along links at families (filed §3).** The relation "(l, m) carries s to t"
  (3.1); first consequences, whole presentations, sums and products (3.2); pull, push, lower and upper ends (3.3);
  arrows between presentations (3.4); the same subquotient, change of object and host, flattening (3.5); existence
  (3.6), the headline.
- **Layer 3: functors back from a rank ultrapower (filed §4).** The definition with its deduced consequences (4.1), the
  hypothesis (4.2) and the filter of functors back (4.3).
- **Layer 4: local lengths on sums, subobjects, quotients and cells (filed §5).** The rules (5.1)(i)–(v). No ultraproduct
  enters, and the layer needs nothing of Layers 1–3.
- **Closing section 6 (comparison and use; no statement).** (a) compares §§1–5 with M3, and (b) names the uses in the
  collection's limits of bundles. It is not a layer (C2).

### What it does not own

- **FunctorsOnRankUltraproducts (Part I):** functors on families, denominators, the universal property and induced
  functors (1.1, 1.4, 1.6, 3.2), and its Conventions. This part uses them only through Parts II and III.
- **FunctorsOnRankUltraproductsPartII:**
  - its Conventions;
  - the tensor product of a rank ultraproduct with ob(X) ⊗ ob(Y) = ob(X ⊗ Y), arr(f) ⊗ arr(g) = arr(f ⊗ g) and
    c_(ob X, ob Y) = arr(c_(X,Y)) (1.3(i)–(iii));
  - linear structures with a_(ob X) = arr(a_X) (2.3), and tags with e_r(ob X) = arr(e_r(X)) (2.5).
- **FunctorsOnRankUltraproductsPartIII:**
  - its Conventions;
  - uniform families (1.1), bounded rank (1.3), the induced functor F̄ (1.5), strict forms (2.4), and families uniform
    on bounded ranks (1.7, 2.5; its G3);
  - links at fitting families with transport, laws of cuts, comparison, equality, relinking, products and
    subobjects/quotients (3.1–7.2);
  - its closing section 8(b).
- **AbelianCategoriesWithLength:** categories with cuts, subobjects, quotients, abelian, cells (1.1(a)–(d)), boxes and
  graphs (3.3), the rules for charges on sums, subobjects, quotients and cells (4.4(b)(v), (vi)), ranked categories
  (4.4(d), (f)).
- **AbelianCategoriesWithLengthPartII:**
  - maps, PP maps, exactness, consequences, links, faithful, strictly additive, strict on subobjects and on quotients
    (1.1(a)–(g));
  - local lengths (4.4(a)) and length preserving maps, with "ranked source and length preserving gives reflection"
    (4.4(c));
  - reflection gives faithfulness (2.5(b)), and stability under composition (2.5(c)).
- **AbelianCategoriesWithLengthPartIV:** Conventions (total operations, boxes), fitting (1.1(a)), presentations and the
  rules (1.1(b)), existence (1.1(e)), other index sets (3.3(e)).
- **TensorAbelianEnvelopes:**
  - tensor products (1.1), biexact (1.5), rectangles (1.6), multiplicative lengths (4.1);
  - symmetric monoidal maps, StrictMul and StrictTag (4.6), (4.7), the monoid of links (4.9), and the criterion for
    total maps (4.12).
- **TensorAbelianEnvelopesPartII:** composites of symmetric monoidal maps (1.3).
- **TensorAbelianEnvelopesPartIII:**
  - presentations, pull, push, ends, standard presentations (1.1), (1.2), (1.4);
  - arrows, same subquotients, flattenings (2.1)–(2.3), with the rules (2.5), (2.6), (2.8)–(2.13), (2.17);
  - presentations under maps (3.2), changing one object (3.4), products of presentations and their validity (3.5),
    (3.6);
  - total strict maps carry subobjects and quotients (4.4).
- **TensorAbelianEnvelopesPartVI:** the recalled notions of a local length with gap (1.0), and the rules (1.1), (1.4),
  (1.5), (1.6) along arrows.
- **LengthSpacesAndPointedLimitsDictionary §1.7** (#6314): countably incomplete ultrafilters, their equivalent forms
  (some n : I → ℕ tends to infinity; not a `CountableInterFilter`), and the principal case.
- **The functor induced by reindexing.** M3 Corollary 5.63 states that reindexing along a map carrying one ultrafilter
  to another induces a functor. Part V's comparison functor (its (2.3), (2.5), "for every z") gives it at a one-point
  outer index. This part keeps φ among the data of a square and states no reindexing functor (N4).
- **Iterated ultraproducts and the composite ultrafilter:** Part V.

### Neighbours (comparisons, not owners)

- Mathlib `Filter.Germ.const` (the diagonal of an ultrapower of a type) and `CategoryTheory.Functor.const`, both in C7.
- MetricUltraproductsOfNormedRings §2.4 (#7675): the diagonal of reduced products of seminormed groups.
- SaturationAndQuantifierElimination §0.4 (main): ℵ₁-saturation of ultraproducts along ultrafilters that are not
  countably complete, the comparison in the Check of §4. NonstandardExtensionsAndTransfer (#8484) is the same kind of
  object.
- SpectralSequencesAndConvergence §1.1 (main): subquotient presentations in abelian categories.

### Conventions (binding on the design)

- **C1 (ids: the filed numbers are kept).**
  - Two board targets cite the filed numbers: Part V cites §2(2.1), and LocalEvaluationStates cites §5, (5.1)(ii) and
    (iv) (report, "Consumer census").
  - So filed (n.m) is item n.m, with its clauses (i)–(vi) unchanged: 1.1–1.4, 2.1–2.3, 3.1–3.6, 4.1–4.3, 5.1.
  - The closing section keeps the id 6 with paragraphs (a), (b), as in Parts I–III.
  - G1–G4 are conventions and final clauses of the items they generalise. They add no item, and filed items are never
    renumbered.
  - The README publishes once the table "filed (n.m) is item n.m".
- **C2 (layers from the mathematics; §6 is not a layer).**
  - Recommended layers, each named by its mathematics:
    - Layer 1, "the diagonal functor, constant functors and squares over a change of index" (§§1, 2);
    - Layer 2, "subquotient presentations along links at families" (§3);
    - Layer 3, "functors back from a rank ultrapower" (§4);
    - Layer 4, "local lengths on sums, subobjects, quotients and cells" (§5).
  - The design may join Layers 1 and 2, as filed. It may not keep §§4 and 5 as one layer "with a complement": §5 uses
    nothing of §4.
  - The filed "Layer 3: the manuscript and the use" states nothing and is named after a source. It becomes the closing
    section 6, outside the layers, with no line of needs.
  - The item graph has no cycle and no edge to a later item (checked; report):
    - §1 runs (1.1) → (1.2) → (1.3) → (1.4), and §2 runs (2.1) → (2.2) → (2.3);
    - §3 runs (3.1) → (3.2) → (3.3) → (3.4) → (3.5) → (3.6);
    - §4 uses (1.2)(iii), and §5 uses suppliers only;
    - §§2, 3 use nothing of §1.
  - The one filed forward pointer is the Check of §2 ("the square of §6(b)"). It points to the closing section. The
    design writes it as "the use named in the closing section", without a section id on a Needs line.
- **C3 (citations of the family and the other board-only roadmaps).**
  - Board-only suppliers: FunctorsOnRankUltraproductsPartII and PartIII (triage briefs, blocked designs);
    AbelianCategoriesWithLength, its Parts II and IV; TensorAbelianEnvelopes and its Parts II, III and VI (designs on
    the board, blocked, no README). None is on main, in an open roadmap pull request or in the merge order.
  - Cite them by the ids of their briefs. On *Needs:* lines and in Dependencies paragraphs use the bare form, the
    folder name before each id and no section sign ("FunctorsOnRankUltraproductsPartIII 5.3(iii);
    TensorAbelianEnvelopesPartIII 2.11"). Prose keeps §. Re-check every citation when the suppliers' designs land, and
    sign a name once it has an open roadmap pull request.
  - LengthSpacesAndPointedLimitsDictionary (#6314, merge order 522) is an open roadmap pull request with a README. Cite
    it signed, "§1.7". SaturationAndQuantifierElimination (main) is cited signed, "§0.4", in the Check of §4 only.
  - The ids, filed citation first:

    | filed citation | id in the supplier's brief |
    |---|---|
    | FunctorsOnRankUltraproducts Part II §N(N.k), Conventions | FunctorsOnRankUltraproductsPartII N.k, Conventions (its C1) |
    | FunctorsOnRankUltraproducts Part III §N(N.k), Conventions, §8(b) | FunctorsOnRankUltraproductsPartIII N.k, Conventions, closing section 8(b) (its C1) |
    | AbelianCategoriesWithLength Part I §1(c), (d)(ii), §3, §4(b)(v), (vi), (f) | AbelianCategoriesWithLength 1.1(c), 1.1(d)(ii), 3.3, 4.4(b)(v), (vi), 4.4(f) |
    | AbelianCategoriesWithLength Part II §1(a)–(g), §4(a), (c) | AbelianCategoriesWithLengthPartII 1.1(a)–(g), 4.4(a), (c) |
    | AbelianCategoriesWithLength Part II §5(b), (c) | AbelianCategoriesWithLengthPartII 2.5(b), (c) (its recommended order; the minor id 5 is binding) |
    | AbelianCategoriesWithLength Part IV Conventions, §1(a), (b), (e), §3(e); "rule (n)" | AbelianCategoriesWithLengthPartIV Conventions, 1.1(a), (b), (e), 3.3(e); rule (n) of 1.1(b) |
    | TensorAbelianEnvelopes Part I §k(k.m) | TensorAbelianEnvelopes k.m |
    | TensorAbelianEnvelopes Part II §1(1.3) | TensorAbelianEnvelopesPartII 1.3 |
    | TensorAbelianEnvelopes Part III §k(k.n) | TensorAbelianEnvelopesPartIII k.n (its C1, ids frozen) |
    | TensorAbelianEnvelopes Part VI §1(1.n) | TensorAbelianEnvelopesPartVI 1.n (its C1, ids frozen) |
    | MetricUltraproductsOfNormedRings §6, §6(a) | LengthSpacesAndPointedLimitsDictionary §1.7 (C11) |

  - The roadmap names are the folder names. Never write a name followed by a comma and a locator word ("Part",
    "Theorem").
- **C4 (the formal setting is the family's).**
  - The setting of AbelianCategoriesWithLength holds. Maps are AbelianCategoriesWithLengthPartII 1.1(a), and the
    presentation is AbelianCategoriesWithLengthPartIV 1.1(b) with its total composition and addition. Links at families
    are FunctorsOnRankUltraproductsPartIII 3.1. This part invents no second form.
  - It needs from the setting:
    - families as functions on the index set, so that "S(X) at every k" and "equal links" compare every index ((1.4)(iii),
      (iv), (2.2)(ii), (2.3)(iii), (3.2)(ii));
    - equality of objects and arrows: Δ(1) = 1, F_i(x ⊗ x′) = F_i(x) ⊗ F_i(x′), φ(Δ(X)) = X and s_φ = id are
      equalities, the strict forms of TensorAbelianEnvelopes 4.7.
  - §4 needs two universes: the categories in the fixed universe of AbelianCategoriesWithLengthPartIV's Conventions, the
    index sets and the "small" sets in the universe below. The README says this once, in the Conventions.
- **C5 (routes).** The filed routes are complete and correct (report, "Check of the filed mathematics"). Points the
  design must keep:
  - **(1.4)(iv).** The structure of c is the composite structure of TensorAbelianEnvelopesPartII 1.3 with F̄∘Δ having
    identity structure arrows (FunctorsOnRankUltraproductsPartIII 2.4(i) and (1.2)(iii)). Cite the composite; do not
    restate it.
  - **(2.1)(a).** "φ tends to U along V" is `Filter.Tendsto φ V U`; for ultrafilters it is Ultrafilter.map φ V = U, by
    `Ultrafilter.coe_map` and `Ultrafilter.coe_le_coe` (written here).
  - **(3.4)(i), (3.5)(v).** The choice of h_i "for almost all i at once" is Mathlib's `Filter.skolem` (nonempty
    fibres); the library's variant with a default value at every index is a Lean device (N1).
  - **(4.3).** The large sets form the filter of the basis {R_Z : Z small}, where R_Z is the set of functors back
    keeping every f ∈ Z, and R_Z ∩ R_Z′ = R_(Z∪Z′). The design may state (i) as `Filter.IsBasis.filter` (or
    `FilterBasis.filter`) of that basis; (iv) is `small_iUnion`.
  - **§5.** The routes cite TensorAbelianEnvelopesPartVI 1.1 (at V = 0), 1.4, 1.5, 1.6 and the axioms of
    AbelianCategoriesWithLengthPartII 4.4(a). Restate none of them.
  - Two filed hypotheses are implicit and must be written into the statements:
    - in (5.1)(iii) "for U local, ℓ(sub_X(U)) = ℓ(U)" is under U ≤ M(X);
    - in (5.1)(iv) "ℓ(X/U) = ℓ(X) − ℓ(U)" is under "M(X) local".
- **C6 (M3 and the library are compared only).**
  - OAI26RHE (M3) is cited by printed number and page, never as a route. Printed pages equal page positions. The
    places:
    - Theorem 5.62, its last two sentences (p. 531);
    - Corollary 5.63 and its proof (pp. 534–535);
    - §8.4 and Theorem 8.21 (p. 837);
    - the paragraph "Compactness" (p. 838) and the paragraph "Limits in a fixed system" (p. 857).
  - The filed comparison of §6(a) was checked against each (report).
  - OAI26lib is cited by file and declaration name, never by line (N1).
- **C7 (homonyms; the README says each once).**
  - "Constant functor" is c = G∘F̄∘Δ of (1.3). It is not Mathlib's `CategoryTheory.Functor.const` (the filing says so).
    The diagonal Δ is the categorical counterpart of `Filter.Germ.const`.
  - "Square" is the data of (2.1), links to links. It is not Mathlib's `CategoryTheory.CommSq`, not a commutative
    square of functors, and not the square rule of FunctorsOnRankUltraproductsPartIII 5.1(i).
  - "Link" has three senses, as in Part III's C7: a link of one map ("ordinary", AbelianCategoriesWithLengthPartII
    1.1(f)); the monoid of ordinary links (TensorAbelianEnvelopes 4.9); a link at a fitting family
    (FunctorsOnRankUltraproductsPartIII 3.1). l° in (1.4) goes from the first to the third.
  - "Carries" (3.1) is a relation between links at families and presentations, not transport of arrows.
  - "Fixed", "keeps" and "small" are the words of §4. "Small" is `Small` into the lower universe.
  - "Uniform along U" is Part III's equi-Lipschitz bound, not Mathlib's uniformity.
  - "Local" (§5) is locality of cuts for a local length, not M3's local places or "local objects at a place".
  - Letters: the filing uses U, V for ultrafilters and U, V also for cuts in §5, which the design keeps apart; φ is
    a map K → I in §2 and the functor back in §4, so the design renames one of them.
- **C8 (the acceptance test).** `Suggested.lean` states, with `sorry`, no sorry'd data and no `set_option`:
  - (1.2)(i) for a presentation E of the constant family (G1): len cut((A)_i) = len A, injectivity of X ↦ ob((X)_i) on
    objects, and ob of the zero family, projections;
  - (1.2)(iii): ob of the unit family is the unit, arr((f ⊗ g)_i) = arr((f)_i) ⊗ arr((g)_i), and the symmetries;
  - (1.4)(i), (ii): the link l° relates (F_i(f)) to f^(l,m) and (F_i(A)) to l(A);
  - (2.2)(iii) and (2.3)(iii) for a square;
  - (3.6)(ii), the headline of §3, and (3.5)(i), uniqueness up to the same subquotient;
  - (4.3)(ii) and (iv): under (4.2), for U countably incomplete, the filter of functors back is proper and closed under
    small intersections;
  - (5.1)(ii), (iv), (v), which LocalEvaluationStates uses.

  How to state them:
  - (4.2) is a Prop. A square, a link at a family and a functor back are structures with Prop fields and data fields
    for maps between given objects, never sorry'd. "Carries" is a Prop.
  - Tensor, linear and symmetric monoidal structures are data: quantify over them or state existence; never a sorry'd
    instance.
  - The definitions come from the `Suggested.lean` of AbelianCategoriesWithLength, its Parts II and IV,
    TensorAbelianEnvelopes and its Parts II, III and VI, and FunctorsOnRankUltraproducts II–III. Restate them with
    identical bodies, or import them, as those designs decide. Do not invent a second form.
  - Lean names live in the roadmap's namespace and avoid the source library's: `diag`, `constant`, `constantLink`,
    `Square`, `send`, `Bind`, `Slices`, `Ret`, `Keeps`, `Sat`, `returns`, `FreeUl`, `depChoice`, `LocLen`.
  - Import only the Mathlib modules needed.
- **C9 (the Checks are kept, and one is added).** The filed Checks are part of the specification, written in the
  design's own words. Each was re-verified (report):
  - §1: for Z = C_i = C, F_i = id and G = id, c = Δ and l° is the canonical link at (x)_i. For length 0 on C, every
    object of C^U has M = 0, so (1.2)(iv) needs "ranked".
  - §2: the identity square over φ = id.
  - §3: for G the identity and canonical links, the t of (3.6)(i) is termwise ob and arr, and (3.3) is rules (20),
    (21).
  - §4: a principal ultrafilter is not countably incomplete (LengthSpacesAndPointedLimitsDictionary §1.7), so (4.2)
    asks nothing for principal U. SaturationAndQuantifierElimination §0.4 is set beside it, with no relation claimed.
  - §5: dimension on finite-dimensional vector spaces; ℓ = 0 shows strictness is needed in (i).
  - **New, for §4 (written here): (4.2) fails for C the finite-dimensional vector spaces over ℚ**, with all subspaces
    as cuts, dimension as length and a strict Kronecker tensor product.
    - Take U a nonprincipal ultrafilter on ℕ (countably incomplete) and Z = {id_ℚ}.
    - A functor back φ keeping id_ℚ has φ(Δ(ℚ)) = ℚ and is faithful ((4.1), deduced). So it embeds End(Δ(ℚ)) into
      End(ℚ) = ℚ.
    - For scalar families a, b, arr(a) = arr(b) only if a_i = b_i for almost all i. By rules (19), (11), (20), (7),
      len im arr(a − b) is the limit along U of len im(a_i − b_i), which is 0 or 1. So End(Δ(ℚ)) contains a copy of
      ℚ^ℕ/U.
    - ℚ^ℕ/U is uncountable: binary sequences x give the sequences of their finite prefixes, and two distinct x have
      prefixes that differ from some index on, a cofinite set, which lies in U.
    - So (4.2) is a largeness condition on C, which is how the collection uses it: Hub/Sat/NTheory asks it of the
      neutral category of a coherent category with a core and a further class.
- **C10 (status words).** Every filed status stands, and the report checked each route:
  - T1: (1.1)–(1.4), (2.2), (2.3), (3.2)–(3.6), (4.3), (5.1);
  - definitions: (1.3), (2.1), (3.1), (4.1); a hypothesis: (4.2);
  - deduced here: (1.2)(iv) and the consequences listed in (4.1);
  - written here: the extension to every presentation (G1), the remark on the image of V in (2.1)(a), the Checks, and
    G2–G4 (T1 with the routes below);
  - the closing section 6: comparison.
- **C11 (stale filed citations).**
  - "MetricUltraproductsOfNormedRings §6" and "§6(a)" are the numbering of that roadmap's triage brief (its target 6).
    At #7675 its §6 is "Ultraproducts of normed fields". Countable incompleteness is in its Conventions, cited from
    LengthSpacesAndPointedLimitsDictionary §1.7, which states the three equivalent forms and that a principal
    ultrafilter is not countably incomplete.
    - The design cites LengthSpacesAndPointedLimitsDictionary §1.7 wherever the filing cites MetricUltraproductsOfNormedRings
      §6. It may add that MetricUltraproductsOfNormedRings's Conventions take the form with n : I → ℕ, which is the
      library's FreeUl.
  - "RankAndOrderOfVanishing §§9–10" (in Why) names sections that #7620 does not have (Layers 1–6, items 1.1–6.3).
    The end goal is the rank equality 6.3, given the joint statements 5.3, 5.4. Cite it by name, or by 6.3, in prose
    only.

### Notes

- **N1 (the library's form, for Lean notes only).**
  - Declarations take the chosen rank ultraproduct `UP U C` with the existence class `UPTheory` and `[Small.{1} ι]`.
    The subobject structure is the class `Reg`, quotients `Coker`, abelian `Ab`.
  - The files and their declarations:
    - Cat/UP/Diag.lean: `Fits.const`, `FitsArr.const`, `FitsCut.const` (1.1); `diag` with its Total and PP instances,
      `diag_ob`, `diag_arr`, `diag_cut` (1.2); `len_diag_cut`, `injective_diag_ob`, the LengthPreserving and StrictAdd
      instances ((1.2)(i)); the Linear instance over a field ((1.2)(ii)); `diag_strictData` and the Sym, StrictMul,
      StrictTag instances ((1.2)(iii)).
    - Cat/UP/Constant.lean: `constant`, `constant_ob`, `constant_arr`, `constant_cut` (1.3); `constantLink` (l°);
      `constantLink_arr`, `constantLink_cut`, `constantLink_zero`, `constantLink_plus`, `constantLink_one`,
      `constantLink_mul` (1.4).
    - Cat/UP/PreStrict.lean: `comp_unit_strict`, `comp_split_strict`.
    - Cat/UP/Bind.lean: `Bind` (links with prescribed family and target).
    - Cat/UP/Square.lean: `Square` (2.1) with `send`, `arr`, `ext`.
    - Cat/UP/SquareBasic.lean: `reflect_arr`, `send_zero`, `send_plus`, `cmp_send`, `injective_on`, `cut`,
      `cut_send`, `send_sub`, `send_quot`.
    - Cat/UP/SliceDefs.lean: `Slices` (3.1).
    - Cat/UP/Slice.lean: `src_host` … `links`, `whole`, `plus`, `mul` (3.2); `pull` … `hi` (3.3); `over`, `act`,
      `span` (3.4); `same` … `flatten` (3.5); `exists_slices`, `exists_slices_link`, `same_src`, `exists_slices_of`,
      `of_flatten`, `thenDo` (3.6).
    - DepChoice.lean: `Filter.Eventually.depChoice'`, `depChoice`.
    - Cat/Saturation/Defs.lean: `Ret`, `Ret.Keeps` (4.1); `Sat` (4.2); `returns` with its NeBot instance,
      `eventually_keeps`, `eventually_fixed`, `returns_all` (4.3).
    - Cat/FreeUl.lean: `FreeUl`.
    - Cat/LocLen/Objects.lean: the rules of §5.
  - None of this enters a statement, and the statements are for every presentation (G1).
- **N2 (Mathlib locators).** Every filed Mathlib file and line range lands on the declaration it names at the pin
  (report). The README cites full declaration names, never line numbers: `CategoryTheory.Functor.const`,
  `Filter.Tendsto`, `Ultrafilter.map`, `Filter.skolem`, `Small`, `small_union`, `small_iUnion`.
- **N3 (likely later consumers).** The filing's §6(b) names the collection's limits of bundles along ultrafilters: a
  generic functor from a constant functor, squares from neutral objects to the generic functor, and tight
  presentations by (3.2)(iv)–(vi), (3.3)(iii), (3.6)(ii). The roadmap on limits of categories of bundles is filed
  nowhere (the base's N3). Prose only. The end goal is RankAndOrderOfVanishing 6.3 (#7620; C11).
- **N4 (reindexing, for Part V's triage).** The functor C → C^φ induced by reindexing along φ : K → I with φ_*V = U
  (ob(X) ↦ ob(X∘φ)) is not stated here. Part V's comparison functor (its (2.3), (2.5), stated for every z) gives it
  with a one-point outer index, so Part V owns it.
  - With it, a square over φ for total G, G′, T and a uniform family (S_k) of total PP maps is the same as a natural
    isomorphism G′∘S̄∘R_φ ≅ T∘G. Read it off the canonical links: β_(ob X) is the isomorphism of q(⟨X⟩), well defined
    by (2.2)(iii) and natural by (2.1)(c) and right fractions.
  - That comparison needs Part V, so it belongs to Part V or later, citing (2.1). This part must not cite Part V: that
    would reverse the direction of supply.

## Final targets

Notation as in Scope. Locators are the filed numbers (C1); the library's declarations are in N1 and the report.

1. **Constant families fit (filed (1.1)).** For any index set I, the constant family of an object X fits with bound
   rk X; so do constant families of arrows and of cuts. No rank ultraproduct enters. T1.
2. **Headline (i): the diagonal functor (filed (1.2)).** C^U a rank ultrapower of C (G1: any presentation of the constant
   family). Δ(X) = ob((X)_i), Δ(f) = arr((f)_i), Δ(A) = cut((A)_i) define a total PP map. Moreover:
   - (i) len Δ(A) = len A, so Δ is length preserving; Δ is injective on objects and strictly additive;
   - (ii) for C with subobjects and linear over K (G3: a commutative ring), Δ is K-linear for
     FunctorsOnRankUltraproductsPartII 2.3;
   - (iii) for C with subobjects and with products: Δ(1) = 1, Δ(f ⊗ g) = Δ(f) ⊗ Δ(g), Δ(c_(X,Y)) = c_(ΔX, ΔY), so Δ is
     symmetric monoidal with identity structure arrows (TensorAbelianEnvelopes 4.7, 4.12); with tags,
     Δ(e_r(X)) = e_r(Δ(X));
   - (iv) (deduced here) for ranked C, Δ reflects cuts and is faithful (AbelianCategoriesWithLengthPartII 4.4(c), 2.5(b)).

   Strictness on subobjects or quotients is not claimed. T1.
3. **Constant functors (filed (1.3)).** Z with a length and subobjects, F_i : Z → C_i total PP maps uniform along U
   with the constant source (FunctorsOnRankUltraproductsPartIII 1.1; G2: uniform on bounded ranks), G : C → D any map.
   - c = G∘F̄∘Δ : Z → D, with c(X) = G(ob(F_i X)) and c(f) = G(arr(F_i f)).
   - Dom(c) = {X : ob(F_i X) ∈ Dom(G)}, and c(A) = G(cut(F_i A)) for G a PP map.

   Definition with T1 values.
4. **Links of a constant functor (filed (1.4)).** For an ordinary link l = (x, y, α) of c,
   l° = ((F_i x)_i, y, α) is a link of G at a fitting family. For ordinary links l, m of c:
   - (i) (l°, m°) : (F_i f) ⇝ f^(l,m) for f : x → x′;
   - (ii) for G PP and A ≤ M(x), l° : (F_i A) ⇝ l(A);
   - (iii) for strictly additive F_i, 0° = 0 and (l ⊞ m)° = l° ⊞ m°, as equalities of links at families;
   - (iv) let every C_i have subobjects (G4: almost all i), Z and every C_i be with products, D have a tensor product,
     G be symmetric monoidal and every F_i symmetric monoidal with identity structure arrows. Then c is symmetric
     monoidal with unit u_G and s_c(X, Y) = s^G(F̄ΔX, F̄ΔY) (TensorAbelianEnvelopesPartII 1.3), and 1° = 1,
     (l·m)° = l°·m°.

   T1.
5. **Squares over a change of index (filed (2.1)).** φ : K → I, U on I and V on K, rank ultraproducts C along U and
   C′ along V, maps G : C → D, G′ : C′ → D′, S_k : C_φ(k) → C′_k, T : D → D′, with nothing asked of the maps unless
   said. A square q consists of:
   - (a) `Filter.Tendsto φ V U`, that is, Ultrafilter.map φ V = U (remark written here);
   - (b) for every link l = (X, y, α) of G at a fitting family, a link q(l) of G′ at S(X) = (S_k(X_φ(k)))_k with
     target T(y);
   - (c) (l, m) : f ⇝ g implies (q(l), q(m)) : S(f) ⇝ T(g).

   A square is determined by l ↦ q(l). Definition.
6. **Squares: arrows, sums, comparison (filed (2.2)).**
   - (i) Let T be total and faithful. If f_i goes from X_i to X′_i a.e., g goes from y to y′ and
     (q l, q m) : S(f) ⇝ T(g), then (l, m) : f ⇝ g.
   - (ii) For strictly additive S_k and T, q(0) = 0; if they are also total, q(l ⊞ m) = q(l) ⊞ q(m).
   - (iii) For total S_k and X = X′ a.e., cmp(q l, q m) = T(cmp(l, m)); for T total and faithful, X = X′ at every
     index, y = y′ and q l = q m give l = m.

   T1.
7. **Squares: cuts, subobjects, quotients (filed (2.3)).** S_k and T total PP, G total PP, G′ PP, every C_i and D with
   subobjects.
   - (i) l : A ⇝ b gives q(l) : S(A) ⇝ T(b).
   - (ii) A_i ≤ M(X_i) a.e. gives q(l)(S(A)) = T(l(A)).
   - (iii) For G′ total, C′_k and D′ with subobjects, S_k and T strict on subobjects, and A_i ≤ M(X_i) at EVERY i:
     q(l_A) = q(l)_(S(A)).
   - (iv) The same with quotients and l^A.

   T1.
8. **Subquotient presentations along links: the relation and its rules (filed (3.1)–(3.5)).** G : C → D a map; s a
   family of presentations (TensorAbelianEnvelopesPartIII 1.1), t a presentation in D.
   - (3.1) (l, m) carries s to t if s_i is valid a.e., t is valid, and some link r at a family has (r, l) : (i_(s_i)) ⇝ i_t
     and (r, m) : (p_(s_i)) ⇝ p_t.
   - (3.2) l is at the hosts and m at the objects a.e., with y = H_t and y′ = Q_t. r can be taken at the middles at
     every index. Invariance under a.e. change of s and under ≈. Whole presentations. Sums. Products for biexact C_i
     and D and symmetric monoidal G (G4: subobjects a.e.).
   - (3.3) For G PP: pull and push are carried by l and m, for ALL families in function form; lo and hi are carried.
   - (3.4) Transport of pairs (f, g) : s → s′, of spanning arrows, and of act.
   - (3.5) (i) t is determined by (l, m, s) up to the same subquotient; (ii) m up to ≈; (iii) replacing t by the same
     subquotient; (iv) changing the object or the host along an isomorphism; (v) partial flattenings and, for G PP,
     flattenings are carried.

   T1 ((3.1) a definition).
9. **Headline (ii): existence of transported presentations (filed (3.6)).**
   - (i) For G total and exact in the middle: if s_i is valid a.e. and l is at the hosts, there are a link m at
     (Q_(s_i))_i and a t such that (l, m) carries s to t. With m given at the objects, t exists. Both are stable under
     replacing s_i by the same subquotient a.e.
   - (ii) For G a total PP map: if s_i is valid a.e., t is valid, X_i = H_(s_i) a.e., y = H_t, and l carries the lower
     and upper ends of s_i to those of t, then some m at (Q_(s_i))_i has (l, m) carrying s to t.
   - (iii) Flattenings are carried; with subobjects, (l, n) carries (s_i;s′_i) to t;t′.

   T1.
10. **Functors back from a rank ultrapower (filed (4.1), (4.2)).** C with a length, subobjects and products; I a set of
    the lower universe; C^U with the tensor product of FunctorsOnRankUltraproductsPartII 1.3.
    - (4.1) A functor back for U is a total PP map φ : C^U → C, length preserving and symmetric monoidal with unit arrow
      id_1, with a class 𝓕 of fixed objects such that φ(ΔX) = X and s_φ(ΔX, ΔY) = id_(X⊗Y) for fixed X, Y. It keeps
      f if the ends of f are fixed and φ(Δf) = f.
    - Consequences (deduced here): φ(1) = 1; φ(Δ(X ⊗ Y)) = X ⊗ Y for fixed X, Y; φ reflects cuts and is faithful;
      kept arrows are closed under identities of fixed objects, composites and sums.
    - (4.2) C satisfies the hypothesis if, for every lower-universe I, every countably incomplete U on I
      (LengthSpacesAndPointedLimitsDictionary §1.7) and every small set Z of arrows, some functor back for U keeps
      every f ∈ Z.

    Definition and hypothesis; the Check of C9 shows that (4.2) fails for countable data.
11. **Headline (iii): the filter of functors back (filed (4.3)).** R the functors back for U; S ⊆ R is large if, for some
    small Z, every functor back keeping Z lies in S.
    - (i) The large sets form a filter (the filter of a basis, C5).
    - (ii) Under (4.2) and U countably incomplete it is proper.
    - (iii) "Keeps f" and "X is fixed" hold on large sets.
    - (iv) Intersections indexed by small sets (more generally by small types or propositions) are large.

    So, under (4.2), any small family of large conditions is met by one functor back. T1.
12. **Headline (iv): local lengths on sums, subobjects, quotients and cells (filed (5.1)).** ℓ a local length on C
    (AbelianCategoriesWithLengthPartII 4.4(a)), gap(U, V) = ℓ(U) − ℓ(U ∩ V).
    - (i) For ℓ strict: zero cuts, monos and epis are detected by ℓ, for local cuts and local M(X), M(Y).
    - (ii) Boxes of local cuts are local; M(X ⊞ Y) is local iff M(X) and M(Y) are, and then ℓ(X ⊞ Y) = ℓ(X) + ℓ(Y);
      ℓ(box(U, V)) = ℓ(U) + ℓ(V) for local U ≤ M(X), V ≤ M(Y); ℓ(f ⊞ g) = ℓ(f) + ℓ(g) for local images; Γ_f is local
      iff M(X) is, with ℓ(Γ_f) = ℓ(X).
    - (iii) With subobjects: M(sub_X U) is local when M(X) is. For U ≤ M(X), M(sub_X U) is local iff U is, and then
      ℓ(sub_X U) = ℓ(U) and ℓ(i_U⁻¹ V) = ℓ(U ∩ V).
    - (iv) With quotients and M(X) local: M(X/U) is local and ℓ(X/U) = ℓ(X) − ℓ(U) for U ≤ M(X); ℓ(p_U V) = gap(V, U)
      for U ≤ M(X) and local V ≤ M(X).
    - (v) For abelian C and M(X) local, cells are local, and ℓ(cell_X(U, V)) = gap(V, U) for local V ≤ M(X).

    For a length these are AbelianCategoriesWithLength 4.4(b)(v), (vi), (f). T1.
13. **Closing section 6 (comparison and use; no statement).**
    - (a) M3 against §§1–5: Theorem 5.62 (constant embeddings), Corollary 5.63 (reindexing, termwise functors,
      iterated limits; the last is Part V's), §8.4 with Theorem 8.21 and the paragraphs "Compactness" and "Limits in a
      fixed system" (C6).
    - (b) The uses in the collection's limits of bundles (N3).

### General statements beside the filed ones (principle 3)

- **G1, every presentation (a convention on all statements about rank ultraproducts; T1).**
  - *Statement.* Every item of §§1–4 holds for all additive categories with cuts with strict lengths and presentations
    (AbelianCategoriesWithLengthPartIV 1.1(b)) of the families named, not only for the chosen rank ultraproducts.
    (1.1) and §5 need no ultraproduct at all.
  - *Why.* The filing says so ("written here"). The routes use only the rules and the cited items, which Parts I–III
    state in this form (their G1). The universe condition on I (AbelianCategoriesWithLengthPartIV 3.3(e)) is then
    needed only for existence.
  - In §4, (4.1)–(4.3) are relative to one rank ultrapower C^U. Two of them are identified by the unique total map
    with ob ↦ ob (FunctorsOnRankUltraproducts 3.2(iii), (iv), both ways). It is FunctorsOnRankUltraproductsPartIII 1.5
    for F_i = id, so it has identity structure arrows (that part's 2.4(i)). Functors back transport along it, so (4.2)
    does not depend on the choice (written here).
- **G2, constant functors from families uniform on bounded ranks (final clauses of (1.3) and (1.4); T1).**
  - *Statement.* (1.3) and (1.4)(i)–(iv) hold when (F_i) is only uniform on bounded ranks along U
    (FunctorsOnRankUltraproductsPartIII's G3, item 1.7).
  - *Route.* The filed routes use the bound only through (1.3)(ii), (1.5)(i)–(iii) and (2.4)(i) of
    FunctorsOnRankUltraproductsPartIII at constant families, which that part's 1.7 and 2.5 give for families uniform
    on bounded ranks.
  - *Check.* FunctorsOnRankUltraproductsPartIII's G3 Check: graded vector spaces with len V = Σ n·dim V_n and
    F(V)_n = n copies of V_n. The constant family F_i = F is uniform on bounded ranks and not uniform, so it has a
    constant functor by G2 and none by the filed (1.3).
  - *Why.* Part III's brief adds 1.7 for exactly this use: a functor out of one category with unbounded ranks is rarely
    globally Lipschitz.
- **G3, rings in place of fields (final clause of (1.2)(ii); T1).** (1.2)(ii) holds for a commutative ring K: the route
  uses only a_(ob X) = arr(a_X), which FunctorsOnRankUltraproductsPartII 2.3 states over commutative rings (its G4(a)).
- **G4, subobjects almost everywhere (final clauses of (1.4)(iv) and (3.2)(vi); T1).**
  - "Every C_i has subobjects" can be weakened to "for almost all i" in (1.4)(iv) and (3.2)(vi). They use the
    subobjects of the C_i only through FunctorsOnRankUltraproductsPartII 1.3 and FunctorsOnRankUltraproductsPartIII
    6.1, 6.2, which hold in this form (their G2).
  - §2 and (3.6)(iii) keep the filed hypothesis. Their families (sub_(X_i)(…)) and (s_i;s′_i) are built at every index,
    as in Part III's §7.

## Suppliers

Each cited supplier statement was read where it stands: in the supplier's brief and filed text on the board, at its
pull request head, or on main (report, "Supplier contracts"). The board-only ones must precede this part in the merge
order; none is in it yet.

- **FunctorsOnRankUltraproducts** (base; brief, design #47924 blocked): 3.2(iii), (iv) for G1; its Conventions through Parts
  II and III.
- **FunctorsOnRankUltraproductsPartII** (brief, design #47956 blocked): Conventions; 1.3 with (i)–(iii); 2.3 (with its
  G4(a)); 2.5. Its Consumers line lists this part for §1(1.3), (1.3)(i), §2(2.3), (2.5).
- **FunctorsOnRankUltraproductsPartIII** (brief, design #48028 blocked): Conventions; 1.1, 1.3(ii), 1.5(i)–(iii), 1.7;
  2.4(i), 2.5; 3.1, 3.2, 3.3, 3.4(i)–(iii); 4.1(i), (iii); 5.1(i)–(iii), (v); 5.2; 5.3(i), (iii), (iv); 5.4(i), (ii);
  6.1, 6.2; 7.2(i), (ii); closing section 8(b). Its Consumers line lists this part for exactly these, with its C1
  freezing the ids.
- **AbelianCategoriesWithLength** (design #46901, brief): 1.1(a)–(d), 1.1(d)(ii), 3.3 (boxes, graphs), 4.4(b)(v), (vi),
  4.4(d), (f).
- **AbelianCategoriesWithLengthPartII** (design #46900, brief): 1.1(a)–(g); 4.4(a), (c); 2.5(b), (c).
- **AbelianCategoriesWithLengthPartIV** (design #47006, brief): Conventions; 1.1(a), (b) with rules (1)–(21), 1.1(e);
  3.3(e).
- **TensorAbelianEnvelopes** (design #47178, brief; filed numbers kept): 1.1, 1.5, 1.6, 4.1, 4.6, 4.7, 4.9, 4.12.
- **TensorAbelianEnvelopesPartII** (design #47189, brief): 1.3.
- **TensorAbelianEnvelopesPartIII** (design #47197, brief; ids frozen): 1.1, 1.2, 1.4; 2.1–2.3, 2.5, 2.6, 2.8–2.13,
  2.17; 3.2, 3.4–3.6; 4.4. Its Consumers line lists this part.
- **TensorAbelianEnvelopesPartVI** (design #47224, brief; ids frozen): 1.0, 1.1, 1.4–1.6. Its Consumers line lists this
  part, and its scope leaves §5 here.
- **LengthSpacesAndPointedLimitsDictionary** (open pull request #6314, merge order 522): §1.7, the paragraph on
  countably incomplete ultrafilters, read at the head (C11).
- **SaturationAndQuantifierElimination** (main): §0.4, in the Check of §4 only.
- **Mathlib (pinned; every filed locator verified).** `CategoryTheory.Functor.const` (contrast), `Filter.Tendsto`,
  `Ultrafilter.map`, `Ultrafilter.coe_map`, `Ultrafilter.coe_le_coe`, `Filter.skolem`, `Small`, `small_union`,
  `small_iUnion`, `FilterBasis.filter`, `Filter.IsBasis.filter`, `Filter.Germ.const` (comparison).
- **Tau Ceti (pinned).** Nothing is needed.
- **Additions.** The filing asks no supplier for an addition, and none is needed. TensorAbelianEnvelopesPartVI's brief
  already leaves §5 to this part. The reindexing functor stays with Part V (N4).

## Consumers

Board targets that cite this part by item (issue bodies read as data; filed numbers, C1):
- **LocalEvaluationStates (#47443, open target):** §5, (5.1)(ii) (the local length of a sum, on the route of its
  (3.1)) and (5.1)(iv) (quotients, on the route of its (5.4)). It must come after this part.
- **FunctorsOnRankUltraproductsPartV (#47188, open target):** §2(2.1), in its closing comparison (reindexing is among
  the data of a square). N4 suggests to its triage the comparison of squares with natural isomorphisms.
- **Uses named by the filing (prose):** the collection's limits of bundles (N3): constant functors and (1.4) in a
  generic functor, squares from neutral objects (2.1)(c), (2.2)(i)–(iii), tight presentations (3.2)(iv)–(vi),
  (3.3)(iii), (3.6)(ii), and the hypothesis (4.2) as a class. End goal RankAndOrderOfVanishing 6.3 (#7620).

## Sources

Every text below was read through the sources service. None is missing, and no references request was made.
`packages/FunctorsOnRankUltraproductsPartIV/sources.toml` records two keys, reused from the family's packages.

- **OAI26lib.** OpenAI, the formal library in the authors' repository openai/math at commit 25d68c0 (Apache-2.0;
  licence class author-page, certified). Machine-written; read as text, not built; cited by file and declaration name
  (N1).
  - Keyed by Cat/UP/Diag.lean. Also read at the same commit: Cat/UP/Constant, PreStrict, Bind, Square, SquareBasic,
    SliceDefs, Slice; DepChoice; Cat/Saturation/Defs; Cat/LocLen/Objects; Cat/FreeUl; C03/Limit/DiagProof,
    C03/Limit/NeutralSquare, C03/Iteration/Tight; Hub/Sat/NTheory (for §6).
  - Every filed line range lands on the declarations it names. No file has a `sorry`, an `admit` or an axiom (report).
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math
  Release preprint, December 19, 2026 edition (M3), same repository and commit (author-page, certified). Not refereed;
  compared only (C6). Printed pages equal page positions. Locators:
  - Theorem 5.62, last two sentences (p. 531);
  - Corollary 5.63 and its proof (pp. 534–535);
  - §8.4 and Theorem 8.21 (p. 837);
  - "Compactness" (p. 838);
  - "Limits in a fixed system" (p. 857).
- No book or paper is needed. Every filed statement and G1–G4 has a complete route from Mathlib, the cited suppliers and
  earlier items. The new Check of C9 uses only the rules and an elementary counting argument.

## Risks

- **R1 (the base and the suppliers are not designed; the order).**
  - FunctorsOnRankUltraproducts and its Parts II, III have triage briefs and blocked designs.
    AbelianCategoriesWithLength I, II, IV and TensorAbelianEnvelopes I, II, III, VI have blocked designs with no
    README. Their designs may renumber. This brief cites the ids of their briefs, and the design re-checks them (C3).
  - This part must come after all eleven board-only suppliers and after LengthSpacesAndPointedLimitsDictionary (522).
  - It must precede FunctorsOnRankUltraproductsPartV (which cites (2.1)) and LocalEvaluationStates (which cites §5).
    None of its suppliers cites it on a route, so there is no cycle.
  - N4 keeps Part V off this part's routes.
- **R2 (Suggested.lean has no pinned base).** Neither library has categories with cuts, presentations, links at families
  or local lengths. The acceptance test restates minimal definitions that must match the suppliers' acceptance tests
  (C8), none of which exists yet.
- **R3 (§4's two universes).** (4.2) quantifies over index sets of a lower universe and small sets of arrows, while C
  and its rank ultrapowers live one universe up (C4). A design that collapses the universes makes (4.2) false or
  ill-typed. The Check of C9 shows it already fails for countable data, so no small C satisfies it. The design states
  the universes explicitly and claims (4.2) for no category.
- **R4 (the formal setting; C4).** Equality of links at families compares every index, and the strict forms ask
  equality of objects. With Mathlib's dependent hom types only, (1.4)(iii), (iv), (2.2)(ii), (2.3)(iii), (iv) become
  equalities up to `eqToHom`, and §2's q(l) needs links with a prescribed family and target (the library's `Bind`).
- **R5 (restating a supplier).**
  - §3 sits on TensorAbelianEnvelopesPartIII 2.x, 3.2 and FunctorsOnRankUltraproductsPartIII §§3–7.
  - §5 sits on TensorAbelianEnvelopesPartVI 1.1–1.6 and AbelianCategoriesWithLengthPartII 4.4(a).
  - §1 sits on FunctorsOnRankUltraproductsPartIII 1.5 and Part II 1.3.
  - C5 fixes the form: this part's statements on families and links, with the citation, never the one-map or
    ordinary-link calculus again.
- **R6 (homonyms and letters; C7).** "Constant functor", "square", three senses of "link", "local", U and V for
  ultrafilters and cuts, φ in two roles.
- **R7 (sources).** The library and M3 are machine-written and unrefereed. No statement rests on them: each has its own
  route, and they are cited as locators and for comparison. Both are legally readable on the authors' repository
  (Apache-2.0) and in the cache.
- **Nothing far above the libraries.** The objects are small additive categories with real lengths, families along
  ultrafilters, presentations by three objects and two arrows, filters of small sets, and real-valued valuations. The
  scale is set by the presentation of AbelianCategoriesWithLengthPartIV, which this part takes as given.
