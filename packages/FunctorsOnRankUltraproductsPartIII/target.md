Verdict: part-ii
Name: FunctorsOnRankUltraproductsPartIII
Base: FunctorsOnRankUltraproducts
Owner: none

# Functors on rank ultraproducts, Part III: uniform families of functors and the functors they induce between rank ultraproducts, and links at fitting families

Filed as board issue #46789. It is Part III of the five-part family FunctorsOnRankUltraproducts, each part its own
board target:
- Part I, FunctorsOnRankUltraproducts (#46266): isomorphisms modulo rank zero, right fractions, the universal property,
  induced functors and completeness. Triage `design`, brief `packages/FunctorsOnRankUltraproducts/target.md`; its design
  (#47924) is blocked and has no README yet.
- Part II, FunctorsOnRankUltraproductsPartII (#46329): the tensor product of a rank ultraproduct, symmetric monoidal and
  linear structures of induced functors, finite direct sums, inverses of isomorphisms of categories. Triage `part-ii`,
  brief `packages/FunctorsOnRankUltraproductsPartII/target.md`; its design (#47956) is blocked, no README yet.
- Part III, this entry (#46789).
- Part IV, FunctorsOnRankUltraproductsPartIV (#47031): constant and diagonal functors, squares over a change of index,
  transport of subquotients, functors back from an ultrapower. Not triaged yet.
- Part V, FunctorsOnRankUltraproductsPartV (#47188): composites of ultrafilters and iterated rank ultraproducts. Not
  triaged yet.

The design reads the whole filed text, `packages/FunctorsOnRankUltraproductsPartIII/filed.md`, which is the
specification. This brief records the verdict and binds the design to the conventions C1–C10, the general statements
G1–G4 and the notes N1–N4 below. The report (`reports/TARGET-FunctorsOnRankUltraproductsPartIII.md`) records the
searches, the check of every filed locator and route, and the consumer census.

The most important items:
- **`part-ii` on FunctorsOnRankUltraproducts.** The filing names itself Part III of that family and continues it in its
  own direction: from the universal property of one rank ultraproduct (Part I) and its tensor and linear structures
  (Part II) to functors between two rank ultraproducts and to functors out of one. Every hypothesis is a structure of
  Part I or Part II, of AbelianCategoriesWithLength and its Parts II and IV, or of TensorAbelianEnvelopes and its Parts
  II and VII. The board convention gives the later parts of a filed family `part-ii` on its Part I, as for Part II.
- **No duplicate, no merge.** Nothing on main, in an open roadmap pull request, in a board package or in the pinned
  libraries states uniform families of functors between categories with cuts, the functor they induce between rank
  ultraproducts, or links at fitting families. The base's and Part II's briefs assign exactly this to Part III and plan
  none of it. The open targets that touch these objects are its base, its sibling, its two later parts (consumers) and
  its suppliers.
- **Four general statements.**
  - G1: every statement about C or E holds for every additive category with cuts with a strict length and a
    presentation, not only for a chosen rank ultraproduct (the family's G1; the filing says so, "written here").
  - G2: "every C_i has subobjects" can be weakened to "for almost all i" in §§1, 2 and (6.1)–(6.4) (the family's G3, G2).
  - G3 (new items 1.7 and 2.5): the descent needs the bound of (1.1) only on objects of bounded rank, with a constant
    depending on the rank bound ("uniform on bounded ranks"). A single functor that is Lipschitz on each bounded piece
    but not globally (Check below) then induces a functor on every ultrapower, as Part IV's constant functors use.
  - G4: (2.1) and (6.4) over a commutative ring, following TensorAbelianEnvelopesPartVII's G0 and Part II's G4(a).
- **Two route simplifications (C5).** (1.5)(iv) follows from (1.5)(iii), lifting and lengths as limits in three lines,
  without identifying the cuts of an object of C with a metric ultralimit; LengthSpacesAndPointedLimitsDictionary §1.7
  becomes the comparison. The equivalences in (1.1) need only that F_i is monotone on cuts.
- **The closing section 8 is not a layer.** It compares with M3 and names the uses; Part IV cites "§8(b)", so it keeps
  the id 8 with labelled paragraphs (a), (b).

## Scope

### Why `part-ii`

- The filing is the third of five filed parts of FunctorsOnRankUltraproducts and cites Part I and Part II item by item:
  functors on families (Part I 1.1) with their conditions (1.2) and symmetric monoidal data (1.3), denominators (1.4)
  with the criterion (1.6), the induced functor (3.2), its action on cuts and lengths (4.4)–(4.6), the limits of rel and
  rd (5.1); the tensor product of a rank ultraproduct (Part II 1.1, 1.3, 1.4), symmetric monoidal induced functors
  (1.5), scalars and labelled copies (2.1, 2.3, 2.5).
- It extends them in their direction. Layer 1 is the universal property of Part I applied to the termwise action of a
  family of functors F_i : C_i → D_i; Layer 2 is the calculus that ties a functor G out of a rank ultraproduct to
  families in the factors.
- It is not a part of AbelianCategoriesWithLength or of TensorAbelianEnvelopes. Those families own maps, links of maps
  and their calculus (AbelianCategoriesWithLengthPartII 1.1(f), 2.5(e)), the rank ultraproduct
  (AbelianCategoriesWithLengthPartIV) and the tensor and linear structures (TensorAbelianEnvelopes and its Part VII),
  and list this part as their consumer.
- As a roadmap: "Functors on rank ultraproducts, Part III: uniform families of functors and the functors they induce
  between rank ultraproducts, and links at fitting families".

### No duplicate

Searched on main, in the open roadmap pull requests (`roadmaps grep`, ten phrases), in the board's briefs, packages and
issues, and in pinned Mathlib and Tau Ceti (report, "Searches"). Nothing plans the theory of this part. The libraries
own setting-free forms that the design cites as comparisons and never re-plans:
- **Mathlib.** `LipschitzWith`; limits along a filter (`tendsto_of_tendsto_of_tendsto_of_le_of_le'`,
  `Filter.Tendsto.add`, `Filter.Tendsto.const_mul`, `Filter.Tendsto.sub`, `tendsto_nhds_unique`); morphisms of
  localizers and their localized functors (`CategoryTheory.LocalizerMorphism`,
  `CategoryTheory.LocalizerMorphism.localizedFunctor`); the filter product (`Filter.Product`) for the classes of ≈;
  the Hom-set bijection along isomorphisms (`CategoryTheory.Iso.homCongr`). Mathlib's ultraproducts are those of
  first-order structures (the structure instances on `Filter.Product` in the namespace
  `FirstOrder.Language.Ultraproduct`, with Łoś's theorem `FirstOrder.Language.Ultraproduct.sentence_realize`), another
  object.
- **Tau Ceti.** Nothing: no ultraproduct of categories, no category with cuts, no link (searched; report).
- **Roadmaps.** LengthSpacesAndPointedLimitsDictionary §1.7 (open pull request #6314) owns ultralimits of pointed
  pseudometric spaces and the maps induced by families with one Lipschitz constant ("Induced maps"); (1.5)(iii), (iv)
  are their counterpart for lattices of cuts, a comparison (C5). AbelianCategoriesWithLengthPartII owns links of one
  map and their calculus (its 1.1(f)), with subobjects and quotients along links (its 2.5(e)) and preservation of rel
  and rd along links (its 4.4(c)); §§3–7 here add the representative family and the two notions of equality it brings,
  and cite that calculus on every route.

### No merge

Each open target and design was compared by object (report, "Consolidation"):
- **DESIGN-FunctorsOnRankUltraproducts (#47924)** is the base and **DESIGN-FunctorsOnRankUltraproductsPartII
  (#47956)** a supplier. Their briefs assign uniform families and links to this part and plan none of it.
- **TARGET-FunctorsOnRankUltraproductsPartIV (#47031)** and **PartV (#47188)** are consumers: they cite this part's
  Conventions, §§1–7 and §8(b) item by item (Consumers) and restate none of it. Part IV builds constant and diagonal
  functors and subquotient presentations on §§1–7; Part V composes links through two levels of ultraproducts.
- **DESIGN-AbelianCategoriesWithLengthPartII (#46900)** owns links of a map; **DESIGN-TensorAbelianEnvelopes (#47178)**
  owns the monoid of links (4.9) and tags along maps (4.11); **DESIGN-TensorAbelianEnvelopesPartVII (#47239)** owns
  semilinear maps along links (1.9). This part lifts each to links at families. Shared suppliers, not shared theory.
- **DESIGN-AbelianCategoriesWithLengthPartIV (#47006)** defines the rank ultraproduct and lists this part as a
  consumer of its §1(a), (e)–(j), §2(b), §3(e).
- **DESIGN-RecordingOnMatchedPairs (#47970)**, **DESIGN-SlopeLawsAndMaximisersPartIII (#47931)**,
  **DESIGN-ProjectionValuedMeasuresOnRankedRingsPartII (#47868)**, **DESIGN-PositivePrimitiveCategoriesOfDiagrams
  (#47877)**, **DESIGN-TensorCompatibleDegreeExtensionsPartII (#47954)** and **DESIGN-TensorAbelianEnvelopesPartVIII
  (#47899)** mention rank ultraproducts. None has uniform families, functors between two rank ultraproducts or links at
  families; none cites this part on a route.

### What this part owns

Throughout, (C_i)_(i ∈ I) and (D_i)_(i ∈ I) are additive categories with cuts (AbelianCategoriesWithLength 1.1(a)),
each with a length, not assumed strict; U is an ultrafilter on I with no condition; C and E are additive categories
with cuts with strict lengths and presentations (ob, arr, cut) of (C_i) and (D_i) along U, with rules (1)–(21) of
AbelianCategoriesWithLengthPartIV 1.1(b) (G1). "Fits" is AbelianCategoriesWithLengthPartIV 1.1(a).

- **Layer 1, uniform families of functors and the functors they induce between rank ultraproducts (filed §§1, 2).**
  - §1: the uniform bound and its forms with rel and rd (1.1); sufficient conditions (1.2); bounded rank (1.3); the
    functor on families P and inversion of the denominators (1.4); the induced functor F̄ with its values on fitting
    families, its action on cuts, its Lipschitz bound, scaling and length preservation (1.5); what passes to F̄ (1.6);
    families uniform on bounded ranks (1.7, G3).
  - §2: linearity (2.1); bounded rank of structure arrows (2.2); the symmetric monoidal structure of F̄ (2.3); strict
    forms and tags (2.4); §2 for families uniform on bounded ranks (2.5, G3).
- **Layer 2, links at fitting families (filed §§3–7).** G : C → D is a map into one additive category with cuts.
  - §3: links at a family, their underlying links, ≈, the canonical, zero and sum links (3.1), (3.2); transport of
    families of arrows and cuts, and the relations ⇝ (3.3); first rules (3.4).
  - §4: the laws of cuts along links (4.1); lifting (4.2); lengths as limits (4.3).
  - §5: the calculus of transport (5.1); comparison (5.2); equality (5.3); change of representative and target,
    relinking (5.4).
  - §6: the monoid of links at families (6.1); transport of products, symmetries and comparisons (6.2); cuts (6.3);
    scalars (6.4); labelled copies (6.5).
  - §7: links for monos and epis (7.1); subobjects and quotients, with induced arrows (7.2); cells (7.3).
  - The design may split Layer 2 into the calculus (§§3–5) and the structures (§§6, 7), each named by its mathematics.
- **Closing section 8 (comparison and use; no statement).** (a) compares §§1–7 with M3, (b) names the use in limits of
  categories of bundles. It is not a layer (C2).

### What it does not own

- **FunctorsOnRankUltraproducts (Part I):** functors on families (1.1) with their conditions (1.2) and symmetric
  monoidal data (1.3); denominators (1.4); the criterion (1.6); the universal property and the induced functor P̄ (3.2)
  with uniqueness; the localization statement 3.6 (its G2), used here in the remark in standard terms only; exactness,
  the action on cuts and lengths of induced functors (4.4)–(4.6); the limits of rel and rd (5.1).
- **FunctorsOnRankUltraproductsPartII:** bounded rank of termwise products (1.1); the tensor product of a rank
  ultraproduct (1.3); lengths, rectangles, apartness (1.4); symmetric monoidal induced functors (1.5); scalar families
  (2.1); linear structures (2.3); labelled copies (2.5); its Conventions.
- **AbelianCategoriesWithLength:** categories with cuts, subobjects, quotients, abelian, cells (1.1(a)–(d)); induced
  arrows on subobjects and quotients (3.3(e)); charges, lengths, rel, rd, the charge of sub_X(U) (4.4(a), (b), (c),
  (d)); the facts (P1), (P2) that AbelianCategoriesWithLengthPartIV recalls in its Conventions (owned at
  AbelianCategoriesWithLength 1.1(d), 4.4(c), 2.2(a), (b), (d), 3.3(f)).
- **AbelianCategoriesWithLengthPartII:** maps, PP maps, exactness in the middle and on short exact sequences, the laws
  of maps, object-by-object data, links and their calculus, faithful, full, embedding, equivalence, surjective on cuts,
  strictly additive (1.1(a)–(g)); length preserving maps and transport of rel and rd (4.4(c)); reflection gives
  faithfulness (2.5(b)); the unique PP action (2.5(d)(iii)); links for subobjects, quotients and other monos and epis
  (2.5(e)).
- **AbelianCategoriesWithLengthPartIV:** fitting families, presentations, the rules, existence, the induction principle,
  closure, order and lifting, transfer, lengths as limits (1.1(a), (b), (e)–(j)); the category 𝒦 (2.2(b)); other index
  sets (3.3(e)); the total operations, the zero arrow convention and boxes (Conventions).
- **TensorAbelianEnvelopes:** tensor products (1.1), apartness (1.2), rectangles (1.6), tags (1.10), the first rules of
  products of cuts (2.2), multiplicative lengths (4.1), symmetric monoidal maps and their strict forms (4.5)–(4.7), the
  monoid of links (4.9), tags along maps (4.11). **TensorAbelianEnvelopesPartII:** rectangles under symmetric monoidal
  maps (1.4). **TensorAbelianEnvelopesPartVII:** linear structures (1.2), semilinear and linear maps (1.4), (1.9), (1.10).
- **ContinuousRankLatticesAndFiltrationsPartIII §2.2** (open pull request #7443): the rank pseudometric of an isotone
  valuation and the Lipschitz criterion (h). **LengthSpacesAndPointedLimitsDictionary §1.7** (#6314): ultralimits of
  pointed pseudometric spaces and induced maps.
- **The later parts own:** constant and diagonal functors, squares over a change of index, transport of subquotients and
  functors back from an ultrapower (Part IV); composites of ultrafilters and iterated rank ultraproducts (Part V). This
  part plans none of it.

### Neighbours (comparisons, not owners)

- **LengthSpacesAndPointedLimitsDictionary §1.7** (#6314): induced maps of pointed ultralimits; the metric picture of
  (1.5)(iii), (iv).
- **ContinuousRankLatticesAndFiltrations §11.4** (#6941) and **MetricUltraproductsOfNormedRings** (#7675): ultraproducts
  of lattices and of normed rings, other objects.
- **ModelCategoryTheory** (its ModelCategories part, on main) and **DerivedModuleAlgebra** (on main) name
  `CategoryTheory.LocalizerMorphism.localizedFunctor` for model and derived categories: other objects, the same Mathlib
  comparison as the remark in standard terms of (1.5).

### Conventions (binding on the design)

- **C1 (ids: the filed numbers are kept).** Parts IV and V cite the filed numbers (report, "Consumer census"):
  Conventions; §1(1.1), (1.2)(iii), (1.3), (1.3)(ii), (1.5), (1.5)(i)–(iii), (1.6), (1.6)(iii)–(v); §2(2.3), (2.4),
  (2.4)(i); §3, (3.1), (3.2), (3.2)(i), (3.4), (3.4)(i)–(iii); §4(4.1), (4.1)(i), (iii); §5(5.1)–(5.4), (5.1)(i)–(iii),
  (v), (5.3)(i), (iii), (iv), (5.4)(i), (ii); §6(6.1), (6.2); §7(7.2), (7.2)(i), (ii); §8(b); and §§3–6, §§3–7.
  - So filed (n.m) is item n.m, with its clauses (i)–(vi) unchanged: 1.1–1.6, 2.1–2.4, 3.1–3.4, 4.1–4.3, 5.1–5.4,
    6.1–6.5, 7.1–7.3.
  - The Conventions stay a section of the README under that name (Parts IV and V cite "Conventions").
  - New items take the next free number in their section: **1.7** and **2.5** (G3). Filed items are never renumbered.
  - The closing section keeps the id 8 with labelled paragraphs (a), (b).
  - The README publishes once the table "filed (n.m) is item n.m".
- **C2 (layers from the mathematics; §8 is not a layer).**
  - Two layers, named by their mathematics: Layer 1, "uniform families of functors and the functors they induce between
    rank ultraproducts" (§§1, 2); Layer 2, "links at fitting families: transport of arrows and cuts, comparison,
    products, subobjects and quotients" (§§3–7). The design may split Layer 2 (Scope).
  - The filed "Layer 3: the manuscript and the use" states nothing and is named after a source. It becomes the closing
    section 8, outside the layers, with no line of needs.
  - The item graph has no cycle and no edge to a later item (checked; report). §1 runs (1.1) → (1.2) → (1.3) → (1.4) →
    (1.5) → (1.6) → 1.7; §2 uses §1; §3 uses the suppliers only; §4 uses §3; §5 uses §§3, 4; §6 and §7 use §§3–5;
    Layer 2 uses nothing of Layer 1. The only filed forward pointer is a Lean locator: (3.1)'s relation ≈ is
    implemented with (5.3)'s lemmas; (3.1) only defines it, (5.3) proves its properties.
- **C3 (citations of the family and the other board-only roadmaps).**
  - Board-only suppliers: FunctorsOnRankUltraproducts and FunctorsOnRankUltraproductsPartII (triage briefs, blocked
    designs), AbelianCategoriesWithLength, its Parts II and IV, TensorAbelianEnvelopes and its Parts II and VII (designs
    on the board, blocked, no README). None is on main, in an open roadmap pull request or in the merge order.
  - Cite them by the ids of their briefs. On *Needs:* lines and in Dependencies paragraphs use the bare form that the
    section check accepts for board-only suppliers: the folder name before each id, no section sign
    ("FunctorsOnRankUltraproducts 3.2; AbelianCategoriesWithLengthPartIV 1.1(h)"). Prose keeps §. Re-check every
    citation when the suppliers' designs land, and sign a name once it has an open roadmap pull request.
  - ContinuousRankLatticesAndFiltrationsPartIII (#7443, merge order 7) and LengthSpacesAndPointedLimitsDictionary
    (#6314, merge order 522) are open roadmap pull requests with READMEs: cite them signed, "§2.2(a), (h)", "§1.7".
  - The ids, filed citation first:

    | filed citation | id in the supplier's brief |
    |---|---|
    | FunctorsOnRankUltraproducts Part I §N(N.k), Check of §N | FunctorsOnRankUltraproducts N.k, Check of N (its C1) |
    | Part I §3, the paragraph on localization | FunctorsOnRankUltraproducts 3.6 (its G2) |
    | Part I §6(a) | FunctorsOnRankUltraproducts, closing section 6(a) |
    | FunctorsOnRankUltraproducts Part II §N(N.k), Conventions | FunctorsOnRankUltraproductsPartII N.k, Conventions (its C1) |
    | Part II §5(a) | FunctorsOnRankUltraproductsPartII, closing section 5(a) |
    | AbelianCategoriesWithLength Part I §N(x) | AbelianCategoriesWithLength N.N(x): §1(c) → 1.1(c), §3(e) → 3.3(e), §4(a), (b)(iii), (vi), (d) → 4.4(a), (b)(iii), (vi), (d) |
    | AbelianCategoriesWithLength Part II §1(a)–(g), §4(c) | AbelianCategoriesWithLengthPartII 1.1(a)–(g), 4.4(c) |
    | Part II §5(b), (d)(iii), (e) | AbelianCategoriesWithLengthPartII 2.5(b), (d)(iii), (e) (its recommended order; the minor id 5 is binding) |
    | AbelianCategoriesWithLength Part IV Conventions, (P1), (P2), §1(x), §2(b), §3(e) | AbelianCategoriesWithLengthPartIV Conventions (with its recall (P1), (P2)), 1.1(x), 2.2(b), 3.3(e); rule (n) is rule (n) of 1.1(b) |
    | TensorAbelianEnvelopes Part I §k(k.m) | TensorAbelianEnvelopes k.m |
    | TensorAbelianEnvelopes Part II §1(1.4) | TensorAbelianEnvelopesPartII 1.4 |
    | TensorAbelianEnvelopes Part VII §1(1.m) | TensorAbelianEnvelopesPartVII 1.m |

  - The roadmap names are the folder names. Never write a name followed by a comma and a locator word ("Part",
    "Theorem").
  - The filed shorthands are kept and defined once: "the laws of maps" (AbelianCategoriesWithLengthPartII 1.1(b), (d),
    (e)), "the link calculus" (its 1.1(f)), "closure", "order and lifting", "transfer", "lengths"
    (AbelianCategoriesWithLengthPartIV 1.1(g)–(j)). (P1) and (P2) are cited at their owner, AbelianCategoriesWithLength,
    with AbelianCategoriesWithLengthPartIV's recall named once in the Conventions.
- **C4 (the formal setting is the family's).**
  - The setting of AbelianCategoriesWithLength (its C1) holds; maps are AbelianCategoriesWithLengthPartII 1.1(a); the
    presentation is AbelianCategoriesWithLengthPartIV 1.1(b) with its total composition and addition. This part invents
    no second form.
  - It needs from the setting: the type of all arrows with total composition and the zero arrow on mismatched ends
    ((3.3) transports ANY family of arrows; (5.2) composes isomorphisms with mismatched ends); families as functions on
    I, so that "equal at every i" is equality of functions ((3.1), (6.1), (6.2)); equality of objects and arrows ((1.5)(i),
    (ii)).
  - Every "remark in standard terms" (the morphism of localizers in (1.5)) is a comparison written here. It reads 𝒦
    through FunctorsOnRankUltraproducts 3.6 and needs 𝒦 as a Mathlib category (R3). No route uses it.
- **C5 (routes).**
  - **(1.1).** The equivalences need only monotonicity of F_i on cuts: F_i(A ∩ B) ≤ F_i(A) ∩ F_i(B) gives
    rel(F_i(A), F_i(B)) ≤ len F_i(A) − len F_i(A ∩ B) ≤ L·rel(A, B), and for A ≤ B both rel(B, A) and rd(A, B) equal
    len B − len A, on images too. The filed route through ContinuousRankLatticesAndFiltrationsPartIII §2.2(a), (h) is
    correct (PP maps keep meets, AbelianCategoriesWithLengthPartII 1.1(b)); the design may use either.
  - **(1.5)(iv).** Recommended route: for cuts a ≤ b ≤ M(x) with x = ob(X), X fitting, lift b = cut(B) and a = cut(A′)
    with B_i, A′_i ≤ M(X_i) at every i (order and lifting), put A_i = A′_i ∩ B_i (cut(A) = a by rule (9)); then by
    (1.5)(iii) and lengths as limits (rule (7)), len F̄(b) − len F̄(a) = lim_U (len F_i(B_i) − len F_i(A_i)) ≤
    L·lim_U (len B_i − len A_i) = L·(len b − len a); the rd form follows by (1.1) for F̄. The filed route identifies the
    cuts of x with the pointed metric ultralimit of the cuts of the X_i (through FunctorsOnRankUltraproducts 5.1, order
    and lifting) and applies LengthSpacesAndPointedLimitsDictionary §1.7; it is correct and may be given as the
    comparison, but it is longer and makes §1.7 a supplier of a route. (1.5)(v) has the same three-line route.
  - **(2.3), (6.1)–(6.3).** They use the tensor product of C and E of FunctorsOnRankUltraproductsPartII 1.3 and cite
    TensorAbelianEnvelopes 4.9 for the underlying links. No statement of Part II or of TensorAbelianEnvelopes is restated.
  - **(7.1).** Its existence is AbelianCategoriesWithLengthPartII 2.5(e) ("links exist for other monos and epis")
    applied to arr(f); its uniqueness is (5.3)(ii). Cite, do not restate.
- **C6 (M3 and the library are compared only).**
  - OAI26RHE (M3) is cited by printed number and page, never as a route: Definition 5.41 and the two paragraphs after it
    (pp. 507–508); Theorem 5.62 "Limits of bundles" (p. 531); Corollary 5.63 "Iterated limits" and its proof
    (pp. 534–535); Lemma 5.76 "The ultraproduct of rank categories" and its proof (p. 543); Definition 6.28 and the text
    after it (p. 556). All checked; printed pages equal page positions.
  - [Gab] (P. Gabriel, *Des catégories abéliennes*, Bull. Soc. Math. France 90 (1962)) is named only as M3's citation
    after Definition 6.28 (and on p. 540). As filed, it is not a source of this part and no statement needs it.
  - (a) of the closing section compares them; Part I 6(a) and Part II 5(a) already compare Definition 5.41.
  - OAI26lib is cited by file and declaration name, never by line (N1).
- **C7 (homonyms; the README says each once).**
  - "Link" has three senses: a link of one map (AbelianCategoriesWithLengthPartII 1.1(f)), called ordinary here as in
    Parts IV and V; the monoid of ordinary links under ⊗ (TensorAbelianEnvelopes 4.9); and this part's link at a fitting
    family, with its representative. (1.6)(iv) uses ordinary links of the F_i and of F̄.
  - "Uniform along U" is the bound (1.1), an equi-Lipschitz condition on lengths of nested cuts. It is not Mathlib's
    `UniformSpace`, `UniformContinuous` or uniform convergence.
  - "Equal" and "≈" for links at families: equality asks the representatives to agree at EVERY i; ≈ is equality of the
    underlying links, i.e. of the class in the filter product (Mathlib `Filter.Product`) and of the isomorphism.
  - "Transport" f^(l,m) is AbelianCategoriesWithLengthPartII 1.1(f)'s transport read on families; "cmp" is the
    comparison of (5.2).
  - Letters: the filing uses D_i for the target family in §§1–2 and D for one target category in §§3–7, L for the
    Lipschitz constant, U for the ultrafilter, u for a cut. Part V notes that it "writes E for what is D here". The
    design keeps the filed letters and says so once.
  - "Fits" is AbelianCategoriesWithLengthPartIV 1.1(a). "Rank ultraproduct" is that roadmap's presentation notion; M3's
    is a Serre quotient.
- **C8 (the acceptance test).** `Suggested.lean` states, with `sorry`, no sorry'd data and no `set_option`:
  - (1.4)(iii): for F uniform (a Prop), the termwise image of a denominator is a denominator;
  - (1.5): for F uniform and C, E presentations with strict lengths (G1), there is exactly one total map F̄ : C → E with
    F̄(ob X) = ob(F(X)) and F̄(arr f) = arr(F(f)) for fitting X, f; and F̄(cut A) = cut(F(A)) for fitting A;
  - (1.5)(iv): the Lipschitz bound len F̄(b) − len F̄(a) ≤ L·(len b − len a);
  - (2.3): existence and uniqueness of the symmetric monoidal structure (ū, s̄) with ū = arr(u) and
    s̄(ob X, ob Y) = arr(s(X, Y));
  - (4.3): if G is length preserving and l : A ⇝ u, then len A_i → len u along U;
  - (5.4)(iii) (relinking, existence and uniqueness) and (7.2)(i) (the subobject link, existence and uniqueness);
  - optionally 1.7 (G3) beside (1.5), and (1.6)(v).

  How to state them:
  - A link at a family is a structure of a family of objects, an object, an isomorphism and a Prop (ob(X) ∈ Dom(G));
    "uniform", ≈ and ⇝ are Props. These are simple definitions.
  - A tensor product, a symmetric monoidal structure and a linear structure are data: quantify over them or state
    existence; never a sorry'd instance.
  - The definitions come from the `Suggested.lean` of AbelianCategoriesWithLength, its Parts II and IV,
    TensorAbelianEnvelopes, FunctorsOnRankUltraproducts and FunctorsOnRankUltraproductsPartII. Restate them with
    identical bodies, or import them, as those designs decide. Do not invent a second form.
  - Lean names live in the roadmap's namespace and avoid the source library's (`Uniform`, `mapPre`, `map`, `mapLink`,
    `UPLink`, `Same`, `cmp`, `replaceSrc`, `post`, `exists_up_step`, `exists_back`, `sub`, `quot`, `cell`, `pick`,
    `select`, `tag`).
  - Import only the Mathlib modules needed.
- **C9 (the Checks are kept).** The filed Checks are part of the specification, in the design's own words. Each was
  re-verified (report):
  - §1: L = 0 forces every F̄(x) to have rank 0; with U nonprincipal on the positive integers, C_n = D_n the spaces k^m
    with all linear maps and subspaces, F_n the identity, len = dim on C_n and dim/n on D_n, F is uniform with L = 1,
    F̄ kills every rank and is not faithful, and (1.2)(i) holds for no c; with the lengths exchanged, X_n = kⁿ fits and
    F(X) does not, so no L exists;
  - §2: rk F̄(1) = 1 under (2.3), which excludes the first example of §1 (len M(1) = 1/n in D_n);
  - §3: along a principal U, ≈ compares the representatives at one index, equality at every index; for G the identity
    the canonical links transport f to arr(f) and A to cut(A);
  - §4: for G the identity, (4.3) is rule (7) and "lengths";
  - §5: for G the identity, (5.1) returns rules (15), (18), (19) and transfer; the link of (5.4)(i) equals l only if
    Z = X;
  - §6: at an index where X_i ⊗ X′_i ≠ X′_i ⊗ X_i, l·m and m·l differ, so "every i" is needed for equality;
  - §7: for G the identity and canonical links, l_A compares the ultraproduct of chosen subobjects with the chosen
    subobject of cut(A).
  - Add the Check of G3 (below).
- **C10 (status words).** Every filed status stands, and the report checked each route:
  - T1: (1.1)–(1.6), (2.1)–(2.4), (3.1)–(3.4), (4.1)–(4.3), (5.1)–(5.4), (6.1)–(6.5), (7.1)–(7.3);
  - "written here" and "deduced here", kept: the forms with rel and rd in (1.1), (1.5)(iv), the form of (1.6)(v), the
    remark in standard terms of (1.5), the last clause of (6.2), the uniqueness in (5.4)(iii) and in (7.1), the last
    sentence of (7.3), the extension to every presentation (G1), the Checks;
  - G1–G4 and the items 1.7, 2.5: T1 with the routes below, written here;
  - the closing section 8: comparison.

### Notes

- **N1 (the library's form, for Lean notes only).**
  - Declarations about C or E take the chosen rank ultraproduct `UP U C` with the existence class `UPTheory` and
    `[Small.{1} ι]` as instance arguments; the subobject structure of the C_i is the class `Reg`.
  - §1 is Cat/UP/Map.lean: the class `Uniform` (1.1), `Uniform.of_scaling`, `Uniform.of_scaling_rk` and the instance
    for length preserving maps (1.2), `fits_ob_iff`, `Fits.ob`, `FitsArr.arr`, `FitsCut.cut` (1.3), `mapPre` with its
    instances (1.4), `map`, `map_ob`, `map_arr`, `map_cut` with its instances (1.5), `len_map_cut_of_scaling` (1.5)(v),
    `injective_map_ob`, `surjective_map_ob`, `fits_link_iff`, `fits_iso`, `mapLink` and the instances of (1.6).
  - §2 is Cat/UP/MapTensor.lean: the linearity and tag instances, `fits_unit`, `fits_split`, the symmetric monoidal
    instance with `map_unit`, `map_split`, and the strictness instance.
  - §§3–7: the structure `UPLink` with `toLink`, `ofLink`, `arr`, `cut` and the relations `Arr`, `Cut`
    (Cat/UP/LinkDefs.lean); zero, sum, canonical link `upLink`, unit and product (Cat/UP/LinkOps.lean); the laws of cuts
    (Cat/UP/LinkCut.lean); transport, `cmp`, `Same` (≈), `replaceSrc`, `post`, `exists_up_step`, `exists_back`
    (Cat/UP/LinkArr.lean); scalars, products of cuts, `tag` (Cat/UP/LinkTensor.lean); `exists_mono`, `exists_epi`,
    `sub`, `quot`, `cell`, `Arr.subMap`, `Arr.quotMap` (Cat/UP/LinkSub.lean); the choice `pick`, `select`
    (Cat/UP/LinkSelect.lean). The ordinary link calculus is Cat/Maps/Link.lean.
  - None of this enters a statement, and the statements are for every presentation (G1).
- **N2 (Mathlib locators).** Every filed Mathlib file and line range lands on the declaration it names at the pin
  (report). The README cites full declaration names, never line numbers. Write them in full:
  `CategoryTheory.LocalizerMorphism`, `CategoryTheory.LocalizerMorphism.localizedFunctor`, `CategoryTheory.Iso.homCongr`,
  `Filter.Product`; `Filter.Tendsto.add` and `Filter.Tendsto.sub` are the additive forms generated from
  `Filter.Tendsto.mul` and `Filter.Tendsto.div'`.
- **N3 (likely later consumers).** The filing's "Why" names a roadmap on limits of categories of bundles along
  ultrafilters, through §8(b) and M3 Theorem 5.62. It is filed nowhere (the base's N3). Prose only. The end goal is
  RankAndOrderOfVanishing (open pull request #7620).
- **N4 (the choice in §7).** The filed paragraph after (7.2) (choose a witness with prescribed ends and reset both ends
  by their equalities) is a device for dependent types in Lean: by (3.1) the link does not change. In the README it is
  one sentence of the Lean note of (7.2); no statement depends on it.

## Final targets

Notation as in Scope. F = (F_i) is a family of total PP maps F_i : C_i → D_i (AbelianCategoriesWithLengthPartII
1.1(a), (b)); F(X), F(f), F(A) are the termwise families. "a.e." is "for almost all i". Locators are the filed numbers
(C1); the library's declarations are in N1 and the report.

1. **Uniform families (filed (1.1), (1.2)).**
   - (1.1) F is uniform along U if for some real L ≥ 0 and almost all i, len F_i(B) − len F_i(A) ≤ L·(len B − len A) for
     every object X of C_i and all cuts A ≤ B ≤ M(X); the same bound defines it for partial PP maps. For total F_i, at
     one i this is equivalent to rel(F_i A, F_i B) ≤ L·rel(A, B), and to rd(F_i A, F_i B) ≤ L·rd(A, B), for cuts of one
     object (written here; C5). Comparison: LengthSpacesAndPointedLimitsDictionary §1.7, induced maps.
   - (1.2) (i) If a.e. len F_i(A) = c·len A for every cut A of every object, F is uniform with L = max(c, 0), even for
     partial PP maps. (ii) If every C_i has subobjects (G2: a.e.) and a.e. rk F_i(X) = c·rk X for all X, the hypothesis
     of (i) holds. (iii) If every F_i is length preserving (AbelianCategoriesWithLengthPartII 4.4(c)), F is uniform with
     L = 1.

   T1.
2. **Bounded rank (filed (1.3)).** I any set; no rank ultraproduct. (i) For length preserving F_i, F(X) fits iff X fits.
   (ii) For F uniform with constant L: if X fits with bound b, F(X) fits with bound L·b; F(f) fits for fitting f; F(A)
   fits for fitting families of cuts A. T1.
3. **Headline (i): the functor on families and inversion (filed (1.4)).** For F uniform with constant L, P(X) = ob(F(X)),
   P(f) = arr(F(f)) on all families, with ob, arr those of E. No C_i or D_i needs subobjects.
   - (i) P is a functor on families from (C_i) to E (FunctorsOnRankUltraproducts 1.1).
   - (ii) P is exact in the middle, and length preserving if every F_i is (FunctorsOnRankUltraproducts 1.2).
   - (iii) If d is a denominator (FunctorsOnRankUltraproducts 1.4), so is F(d): a.e. len ker F_i(d_i) ≤ L·len ker d_i
     and rk(target F_i(d_i)) − len F_i(d_i) ≤ L·(rk(target d_i) − len d_i). So P inverts the denominators.

   T1.
4. **Headline (ii): the induced functor (filed (1.5)).** F uniform with constant L, every C_i with subobjects (G2: a.e.).
   There is exactly one total map F̄ : C → E with (i) F̄(ob X) = ob(F(X)) for fitting X and (ii) F̄(arr f) = arr(F(f))
   for fitting f; it is the functor P̄ induced by P (FunctorsOnRankUltraproducts 3.2). F̄ is exact in the middle with
   exactly one action on cuts (FunctorsOnRankUltraproducts 4.4, 4.5), and:
   - (iii) F̄(cut A) = cut(F(A)) for fitting families of cuts A;
   - (iv) len F̄(b) − len F̄(a) ≤ L·(len b − len a) for cuts a ≤ b ≤ M(x) of C, so F̄ is L-Lipschitz for rd on the cuts of
     every object (deduced here; route C5);
   - (v) under (1.2)(i), len F̄(a) = c·len a for every cut a;
   - (vi) for length preserving F_i, F̄ is length preserving and reflects cuts (FunctorsOnRankUltraproducts 4.6), hence
     is faithful.

   Remark in standard terms (written here; C4): termwise F is a `CategoryTheory.LocalizerMorphism` between the
   categories of fitting families (AbelianCategoriesWithLengthPartIV 2.2(b)) with the denominators, and when the D_i
   have subobjects F̄ is its `localizedFunctor` for the localizations C and E (FunctorsOnRankUltraproducts 3.6), with
   equalities (i), (ii) in place of the comparison isomorphism. T1.
5. **What passes to F̄ (filed (1.6)).** Under the hypotheses of 4:
   - (i) strictly additive F_i give strictly additive F̄ (AbelianCategoriesWithLengthPartII 1.1(g));
   - (ii) F_i injective on objects a.e. gives F̄ injective on objects; length preserving and surjective on objects F_i
     give F̄ surjective on objects;
   - (iii) F_i surjective on cuts give F̄ surjective on cuts;
   - (iv) for length preserving F_i and ordinary links l_i = (X_i, Y_i, α_i) of F_i: Y fits iff X fits (even for partial
     PP maps, without uniformity, smallness of I, ultraproducts or subobjects); when X fits, α fits (total uniform F);
     under 4, (ob X, ob Y, arr α) is an ordinary link of F̄;
   - (v) length preserving and essentially surjective F_i give F̄ essentially surjective; length preserving and
     surjective on cuts give F̄ an embedding; with all three, F̄ is an equivalence (AbelianCategoriesWithLengthPartII
     1.1(g); the form written here).

   T1.
6. **Headline (iii): linear and symmetric monoidal structure of F̄ (filed (2.1)–(2.4)).** F uniform.
   - (2.1) For K a field (G4: a commutative ring), C_i and D_i linear over K (TensorAbelianEnvelopesPartVII 1.2), D_i
     with subobjects, F_i K-linear (its 1.4): F̄ is K-linear for the linear structures of FunctorsOnRankUltraproductsPartII
     2.3 on C and E.
   - In (2.2)–(2.4) every C_i and D_i has a tensor product, a rectangle structure and a length multiplicative on it
     (TensorAbelianEnvelopes 1.1, 1.6, 4.1); C and E carry the tensor products of FunctorsOnRankUltraproductsPartII 1.3.
   - (2.2) For symmetric monoidal structures (u_i, s_i) of the F_i (TensorAbelianEnvelopes 4.6): u fits, and s(X, Y)
     fits for fitting X, Y. No subobjects.
   - (2.3) arr(u) and the arr(s(X, Y)) form a symmetric monoidal structure on P (FunctorsOnRankUltraproducts 1.3), with
     no subobjects of the C_i; hence F̄ has exactly one symmetric monoidal structure (ū, s̄) with ū = arr(u) and
     s̄(ob X, ob Y) = arr(s(X, Y)) for fitting X, Y (FunctorsOnRankUltraproductsPartII 1.5(ii)).
   - (2.4) (i) Identity structure arrows (TensorAbelianEnvelopes 4.7) give identity ū and s̄. (ii) Without monoidal
     structure: for tags on the C_i and D_i (TensorAbelianEnvelopes 1.10) with F_i(e_r(X)) = e_r(F_i(X)),
     F̄(e_r(x)) = e_r(F̄(x)) for the tags of FunctorsOnRankUltraproductsPartII 2.5.

   T1.
7. **Links at fitting families and transport (filed (3.1)–(3.4)).** G : C → D a map, not necessarily total.
   - (3.1) A link at a fitting family X is (X, y, α) with ob(X) ∈ Dom(G) and α : G(ob X) → y an isomorphism; its
     underlying link (ob X, y, α) is an ordinary link (AbelianCategoriesWithLengthPartII 1.1(f)). Equality asks equal
     representatives at every i; l ≈ m asks equal underlying links.
   - (3.2) Every ordinary link is underlying; canonical links ⟨X⟩ for total G; the zero link and sums l ⊞ m at
     (X_i ⊞ X′_i) with |l ⊞ m| = |l| ⊞ |m|; targets of links exhaust D when G is essentially surjective.
   - (3.3) For ANY family f, f^(l,m) = α′∘G(arr f)∘α⁻¹ (total composition); (l, m) : f ⇝ a adds "f_i goes from X_i to
     X′_i a.e.". For G a PP map and ANY family A, l(A) = α(G(cut(A_i ∩ M(X_i)))); l : A ⇝ u adds "A_i ≤ M(X_i) a.e.".
   - (3.4) First rules: dependence on the members a.e., monotonicity, l(A) ≤ M(y); (l, m) : f ⇝ a forces f to fit and
     determines a (`CategoryTheory.Iso.homCongr`); l(A) = |l|(cut A) for fitting A.

   T1.
8. **Headline (iv): cuts along links and lengths as limits (filed (4.1)–(4.3)).** G a PP map.
   - (4.1) l : (0) ⇝ 0, l : (M(X_i)) ⇝ M(y); l(A_i ∩ B_i) = l(A) ∩ l(B) and l(A_i + B_i) = l(A) + l(B) for arbitrary
     families; images and preimages along (l, m) : f ⇝ a, in particular images and kernels; boxes and graphs along l ⊞ m.
   - (4.2) If G is surjective on cuts, every cut u ≤ M(y) is l(A) with A_i ≤ M(X_i) at every i (A not unique).
   - (4.3) If D has a length and G is length preserving, l : A ⇝ u gives len A_i → len u along U; hence rk X_i → rk y,
     len f_i → len a for (l, m) : f ⇝ a, and rel, rd of pairs converge (FunctorsOnRankUltraproducts 5.1).

   T1.
9. **Headline (v): the calculus of transport, comparison, equality, relinking (filed (5.1)–(5.4)).**
   - (5.1) The square a∘α = α′∘G(arr f) characterises (l, m) : f ⇝ a; identities, zero arrows, negatives, sums,
     differences, composites, projections, inclusions, pairs, copairs, ⊞, inverses, and, for G exact in the middle or on
     short exact sequences, monos, epis, exact and short exact pairs, are transported.
   - (5.2) cmp(l, m) = α′∘α⁻¹ = (id_(X_i))^(l,m); for X_i = X′_i a.e. it is the comparison of |l| and |m|, with its
     cocycle law, and its rules (i)–(iv) for arrows, change of representative, cuts and sums.
   - (5.3) l ≈ m iff X_i = X′_i a.e. and cmp(l, m) = id; ≈ is an equivalence relation and l = m iff l ≈ m and X = X′;
     mono and epi tests; zero and sum links characterised; transport depends on links only up to ≈.
   - (5.4) (i) a representative changed off a set of U gives a link ≈ l; (ii) changing the target along an isomorphism
     a gives l_a with cmp(l, l_a) = a; (iii) relinking: along f_i from X_i to Z_i a.e. (iso a.e., or Z fitting and arr f
     an isomorphism) and an isomorphism a, there is exactly one link m at Z with (l, m) : f ⇝ a, and dually (uniqueness
     deduced here).

   T1.
10. **Tensor products, scalars and labelled copies of links (filed (6.1)–(6.5)).**
    - (6.1)–(6.3) Every C_i with subobjects (G2: a.e.), a tensor product, rectangles and a multiplicative length; D with
      a tensor product; G with a symmetric monoidal structure (TensorAbelianEnvelopes 4.5, 4.6). The unit and products
      l·m form a monoid of links at families, as equalities, lifting the monoid of TensorAbelianEnvelopes 4.9, compatible
      with ≈ (6.1); transport of ⊗, symmetries, unit arrows and comparisons, and commutation for families apart at
      every i (6.2; the a.e. form with ≈ deduced here); for G a PP map with D having rectangles, 1 : (M(1)) ⇝ M(1), and
      products of cuts for G preserving rectangles (6.3; TensorAbelianEnvelopesPartII 1.4).
    - (6.4) For K a field (G4: a commutative ring), C_i linear with subobjects (G2: a.e.), D linear, G K-linear
      (TensorAbelianEnvelopesPartVII 1.2, 1.4, 1.9): (l, l) carries (c_(X_i)) to c_y and scalar multiples are transported.
    - (6.5) With tags on the C_i and D (TensorAbelianEnvelopes 1.10), l(r) at X(r) is the only link at X(r) carrying
      (e_r(X_i)) to e_r(y), with |l(r)| = |l|(r) (TensorAbelianEnvelopes 4.11); for symmetric monoidal G,
      l(r)·m(s) = m(s)·l(r) for r ≠ s.

    T1.
11. **Headline (vi): subobjects, quotients and cells along links (filed (7.1)–(7.3)).** G total and PP.
    - (7.1) For f_i mono from Z_i to X_i a.e. and a mono a : z → y with l(im f_i) = im a, there is exactly one link n at
      Z with (n, l) : f ⇝ a; dually for epis and kernels. No subobjects or quotients needed.
    - (7.2) For ANY families of cuts A: (i) if the C_i and D have subobjects, exactly one link l_A at
      (sub_(X_i)(A_i ∩ M(X_i))) with target sub_y(l(A)) carrying i_A to the chosen mono of l(A); (ii) dually l^A at the
      quotients; (iii) induced arrows on subobjects and quotients (AbelianCategoriesWithLength 3.3(e)) are transported.
    - (7.3) For abelian C_i and D: the link (l_B)^(A′) at the family of cells cell_(X_i)(A_i, B_i)
      (AbelianCategoriesWithLength 1.1(c)) with target cell_y(l(A), l(B)), carrying the projections; for length
      preserving G the ranks of the cells converge (deduced here).

    T1.
12. **Closing section 8 (comparison and use; no statement).** (a) M3 Definition 5.41, Lemma 5.76, Corollary 5.63,
    Definition 6.28 and [Gab] as M3 names it, against §§1–7 (C6); (b) the use: in M3 Theorem 5.62 the rank ultraproduct
    is the generic category of a limit of bundles; the library's limit data carry a total length preserving symmetric
    monoidal equivalence G from a rank ultraproduct with links at families obeying rules for 0, 1, l·m, l ⊞ m, and the
    composite of G with an F̄ of 4 is lifted along a total map that reflects cuts.

### General statements beside the filed ones (principle 3)

- **G1, every presentation (a convention on all statements about C and E; T1).**
  - *Statement.* Every item of §§1–7 holds for all additive categories with cuts C, E with strict lengths and
    presentations of (C_i), (D_i) along U (AbelianCategoriesWithLengthPartIV 1.1(b)); honest meets are not assumed. The
    chosen rank ultraproducts are one instance. (1.1)–(1.3) and (2.2) need no C or E at all.
  - *Why.* The filing says so ("written here"): the routes use only the rules, AbelianCategoriesWithLengthPartIV
    1.1(f)–(j), Part I and Part II, which state their items in this form (their G1). Part V compares two rank
    ultraproducts and needs the general form; "I in bijection with a set of the fixed universe" is then needed only for
    the chosen ones (AbelianCategoriesWithLengthPartIV 3.3(e)).
- **G2, almost all i (final clause of the items it weakens; T1).**
  - *Statement.* In (1.2)(ii), (1.5), (1.6), (2.1), (2.3), (2.4), (6.1)–(6.4), "every C_i has subobjects" can be weakened
    to "C_i has subobjects for almost all i".
  - *Why.* FunctorsOnRankUltraproducts G3 gives 3.2 and 4.4–4.6 in this form, and FunctorsOnRankUltraproductsPartII G2
    gives the tensor product, linear structures and tags of C in this form; the routes here use the subobjects of the
    C_i only through these. In §7 the representative families (sub_(X_i)(…)) are built from the chosen data at every
    index and equality of links compares them at every index, so §7 keeps the filed hypothesis.
- **G3, families uniform on bounded ranks (items 1.7 and 2.5; written here; T1).**
  - *Definition.* F is uniform on bounded ranks along U if for every real b ≥ 0 there is L_b ≥ 0 such that, for almost
    all i, len F_i(B) − len F_i(A) ≤ L_b·(len B − len A) for every object X of C_i with rk X ≤ b and all cuts
    A ≤ B ≤ M(X). A uniform family is uniform on bounded ranks with L_b = L.
  - *Statement 1.7.* For F uniform on bounded ranks: (1.3)(ii) holds with bound L_b·b for X of bound b; (1.4) holds,
    with the bounds of (iii) taken with L_b for d of bound b; (1.5)(i)–(iii), (v), (vi) and (1.6) hold; and (1.5)(iv)
    holds locally: for every b, F̄ is L_b-Lipschitz for rd on the cuts of every object x of C with rk x < b.
  - *Statement 2.5.* (2.1)–(2.4) hold for F uniform on bounded ranks.
  - *Route.* The filed routes use the bound only on objects of fitting families: (1.3)(ii) at the members of X, (1.4)(iii)
    at the sources and targets of d, (1.5)(iii) through (1.3)(ii). For (1.5)(iv), rk x < b gives a representative X of x
    with rk X_i ≤ b at every i (rule (7), then rule (1) off a set of U), and the route of C5 applies with L_b.
  - *Check.* C_i = C for all i, C the finite-dimensional vector spaces over a field k graded by the positive integers,
    with graded maps, graded subspaces as cuts and len V = Σ_n n·dim V_n; F_i = F with F(V)_n = V_n ⊕ ⋯ ⊕ V_n (n copies).
    F is an exact total PP map, uniform on bounded ranks with L_b = b, but not uniform: k placed in degree n has rank n
    and its image rank n². So every rank ultraproduct of the constant family (C) carries the induced F̄ by 1.7, while the
    filed (1.5) does not apply.
  - *Why.* Part IV's constant functors (its (1.3)) take families F_i : Z → C_i out of one category Z, "uniform along U
    with the constant family as source", and induce F̄ on the ultrapower of Z by (1.5). With 1.7 the F_i need the bound
    only on objects of Z of bounded rank; a functor out of a category with unbounded ranks, such as F above, is rarely
    globally Lipschitz.
- **G4, rings in place of fields (a convention on (2.1) and (6.4); T1).**
  - *Statement.* (2.1) and (6.4) hold for a commutative ring K, with linear structures and K-linear maps as in
    TensorAbelianEnvelopesPartVII's G0. The filed fields are the instance, and the ids stay.
  - *Why.* No route divides by a scalar; FunctorsOnRankUltraproductsPartII states 2.3 for commutative rings (its G4(a)).
    If FunctorsOnRankUltraproductsPartII's design states its tags 2.5 over any label set (TensorAbelianEnvelopes G2),
    (2.4)(ii) and (6.5) hold at that generality with the filed routes; this brief does not require it.

## Suppliers

Each cited supplier statement was read where it stands, in the supplier's brief and filed text on the board or at its
pull request head (report, "Supplier contracts"). The board-only ones must precede this part in the merge order; none is
in it yet.

- **FunctorsOnRankUltraproducts** (base; brief `packages/FunctorsOnRankUltraproducts/target.md`, design #47924 blocked):
  1.1, 1.2, 1.3, 1.4, 1.6, 1.6(iii), 3.2, 3.2(ii), (iii), 4.4, 4.5, 4.6, 5.1, the closing section 6(a); 3.6 (its G2) for
  the remark in standard terms; its G1, G3.
- **FunctorsOnRankUltraproductsPartII** (brief on the board, design #47956 blocked): Conventions, 1.1, 1.3, 1.3(i)–(iii),
  1.4, 1.4(i), (iii), (v), 1.5, 1.5(ii), 2.1, 2.3, 2.5, the closing section 5(a); its G1, G2, G4(a). Its brief lists this
  part as consumer of exactly these.
- **AbelianCategoriesWithLength** (design #46901, brief): 1.1(a)–(d) (with cells), 3.3(e) (induced arrows), 4.4(a),
  4.4(b)(iii), (vi), 4.4(c), 4.4(d); 2.2(a), (b), (d), 3.3(f) as the owners of (P2).
- **AbelianCategoriesWithLengthPartII** (design #46900, brief): 1.1(a)–(g) (maps, PP maps, exactness, the laws of maps,
  object-by-object data, links and their calculus, faithful, full, embedding, equivalence, surjective on cuts, strictly
  additive), 4.4(c) (length preserving maps; rel and rd along links), 2.5(b), 2.5(d)(iii), 2.5(e).
- **AbelianCategoriesWithLengthPartIV** (design #47006, brief): Conventions (total operations, zero arrow convention,
  boxes, the recall (P1), (P2)), 1.1(a), 1.1(b) with rules (1)–(21), 1.1(e)–(j), 2.2(b), 3.3(e). Its consumer list names
  this part for §1(a), (e)–(j), §2(b), §3(e).
- **TensorAbelianEnvelopes** (design #47178, brief; filed numbers kept): 1.1, 1.2, 1.6, 1.10, 2.2, 4.1, 4.5, 4.6, 4.7,
  4.9, 4.11.
- **TensorAbelianEnvelopesPartII** (design #47189, brief): 1.4. Its consumer list names this part for 1.4.
- **TensorAbelianEnvelopesPartVII** (design #47239, brief): 1.2, 1.4, 1.9, 1.10. Its consumer list names this part for
  exactly these.
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443, merge order 7): §2.2(a) (rd = rel + rel;
  rd(a, b) = val b − val a for a ≤ b), §2.2(h) (the Lipschitz criterion for monotone maps), read at the head.
- **LengthSpacesAndPointedLimitsDictionary** (open pull request #6314, merge order 522): §1.7, the paragraph "Induced
  maps" (a family of K-Lipschitz maps fixing base points induces a K-Lipschitz map of ultralimits), read at the head;
  a comparison under C5.
- **Mathlib (pinned; every filed locator verified).** `LipschitzWith`, `tendsto_of_tendsto_of_tendsto_of_le_of_le'`,
  `Filter.Tendsto.add`, `Filter.Tendsto.const_mul`, `Filter.Tendsto.sub`, `tendsto_nhds_unique`,
  `CategoryTheory.LocalizerMorphism`, `CategoryTheory.LocalizerMorphism.localizedFunctor`, `Filter.Product`,
  `CategoryTheory.Iso.homCongr`.
- **Tau Ceti (pinned).** Nothing is needed.
- **Additions.** The filing asks no supplier for an addition, and none is needed: the induced maps it names under
  "Known and own" are LengthSpacesAndPointedLimitsDictionary §1.7's "Induced maps", and the functors induced between
  localizations are `CategoryTheory.LocalizerMorphism.localizedFunctor`. G1–G4 are stated here.

## Consumers

Board targets that cite this part by item (issue bodies read as data; filed numbers, C1):
- **FunctorsOnRankUltraproductsPartIV (#47031):** Conventions; §1(1.1), (1.3), (1.3)(ii), (1.5), (1.5)(i)–(iii);
  §2(2.4), (2.4)(i); §§3–7; §3(3.1), (3.2), (3.4), (3.4)(i)–(iii); §4(4.1), (4.1)(i), (iii); §5(5.1)–(5.4),
  (5.1)(ii), (iii), (v), (5.3)(i), (iii), (iv), (5.4)(i), (ii); §6(6.1), (6.2); §7(7.2), (7.2)(i), (ii); §8(b).
  Constant and diagonal functors induced by (1.5), subquotient presentations transported along links.
- **FunctorsOnRankUltraproductsPartV (#47188):** Conventions; §1(1.2)(iii), (1.5), (1.5)(i)–(iii), (1.6), (1.6)(iii),
  (iv), (v); §2(2.3); §3, (3.2)(i), (3.4)(i), (iii); §§3–6; §5(5.1), (5.1)(i), (5.3), (5.3)(iii); §6(6.1). Functors and
  links composed through two levels of ultraproducts.
- **Uses named by the filing (prose):** the roadmap on limits of categories of bundles along ultrafilters (N3), through
  §8(b) and AbelianCategoriesWithLengthPartIV 4.4(d); end goal RankAndOrderOfVanishing (#7620).

## Sources

Every text below was read through the sources service; none is missing, and no references request was made.
`packages/FunctorsOnRankUltraproductsPartIII/sources.toml` records both keys (0 problems on `sources check`); the keys
are reused from the base's and Part II's packages.

- **OAI26lib.** OpenAI, the formal library in the authors' repository openai/math at commit 25d68c0 (Apache-2.0; licence
  class author-page, certified). Machine-written; read as text, not built; cited by file and declaration name (N1).
  - Keyed by Cat/UP/Map.lean. Also read at the same commit: Cat/UP/MapTensor, UP/LinkDefs, UP/LinkOps, UP/LinkCut,
    UP/LinkArr, UP/LinkTensor, UP/LinkSub, UP/LinkSelect, Cat/Maps/Link, and C03/Limit/Ultra, C03/Limit/Neutral,
    C03/Limit/Defs, C03/Core (for §8).
  - Every filed line range lands on the declarations it names; no file has a `sorry`, an `admit` or an axiom (report).
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math
  Release preprint, December 19, 2026 edition (M3), same repository and commit (author-page, certified). Not refereed;
  compared only (C6). Printed pages equal page positions. Locators: Definition 5.41 with the two paragraphs after it
  (pp. 507–508), Theorem 5.62 (p. 531), Corollary 5.63 and its proof (pp. 534–535), Lemma 5.76 and its proof (p. 543),
  Definition 6.28 and the text after it (p. 556).
- **[Gab]** is named only through M3 (C6); not a source.
- No book or paper is needed. Every filed statement and G1–G4 has a complete route from Mathlib, the cited suppliers and
  earlier items (report, "Check of the filed mathematics").

## Risks

- **R1 (the base and the suppliers are not designed; the order).** FunctorsOnRankUltraproducts and its Part II have
  triage briefs and blocked designs; AbelianCategoriesWithLength I, II, IV and TensorAbelianEnvelopes I, II, VII have
  blocked designs with no README.
  - Their designs may renumber. This brief cites the ids of their briefs, and the design re-checks them (C3).
  - This part must come after all eight board-only suppliers (and, through Part II, TensorAbelianEnvelopes V, VI,
    VIII), and after ContinuousRankLatticesAndFiltrationsPartIII (7) and LengthSpacesAndPointedLimitsDictionary (522).
    It must precede FunctorsOnRankUltraproducts IV and V. None of its suppliers cites it on a route, so there is no
    cycle.
- **R2 (Suggested.lean has no pinned base).** Neither library has categories with cuts, presentations or links at
  families. The acceptance test restates minimal definitions that must match those of the suppliers' acceptance tests
  (C8), none of which exists yet.
- **R3 (the remark in standard terms needs 𝒦 as a Mathlib category).** The comparison of (1.5) with
  `CategoryTheory.LocalizerMorphism.localizedFunctor` reads the fitting families through FunctorsOnRankUltraproducts 3.6.
  AbelianCategoriesWithLengthPartIV's library gives 𝒦 no Mathlib instance. It stays a remark; no route uses it (C4).
- **R4 (the formal setting; C4).** Transport of ANY family of arrows (3.3) and comparisons with mismatched ends (5.2)
  need the type of all arrows with total composition and the zero arrow convention. With Mathlib's dependent hom types
  only, (3.3) and (5.2) must be restated for families whose ends match almost everywhere, and the equalities (1.5)(i),
  (ii) become equalities up to `eqToHom`. The choice of N4 is the Lean device for that.
- **R5 (restating a supplier).** §§3–7 sit on AbelianCategoriesWithLengthPartII 1.1(f), 2.5(e) and TensorAbelianEnvelopes
  4.9, 4.11; §1 sits on FunctorsOnRankUltraproducts 3.2, 4.4–4.6. C5 fixes the form: this part's statements on families,
  with the citation, never the ordinary calculus again.
- **R6 (homonyms and letters; C7).** Three senses of "link"; "uniform"; equality against ≈; D and E; U and u.
- **R7 (sources).** The library and M3 are machine-written and unrefereed. No statement rests on them: each has its own
  route, and they are cited as locators and for comparison. Both are legally readable on the authors' repository
  (Apache-2.0) and in the cache.
- **Nothing far above the libraries.** The objects are small additive categories with real lengths, ultrafilter limits
  of bounded real families, Lipschitz bounds and Mathlib's localization. The scale is set by the presentation of
  AbelianCategoriesWithLengthPartIV, which this part takes as given.
