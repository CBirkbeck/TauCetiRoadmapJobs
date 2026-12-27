Verdict: design
Name: FunctorsOnRankUltraproducts
Base: none
Owner: none

# Functors on rank ultraproducts, Part I: isomorphisms modulo rank zero, right fractions, the rank ultraproduct as a localization, exactness and lengths of induced functors, and completeness for the rank distance

Filed as board issue #46266. It opens a five-part roadmap, and each part is its own board target:
- Part I, this entry (#46266);
- Part II, FunctorsOnRankUltraproductsPartII (#46329): the tensor product of a rank ultraproduct, symmetric monoidal and
  linear structures of induced functors, finite direct sums, inverses of isomorphisms of categories;
- Part III, FunctorsOnRankUltraproductsPartIII (#46789): uniform families of functors and the functors they induce
  between rank ultraproducts, and links at fitting families;
- Part IV, FunctorsOnRankUltraproductsPartIV (#47031): constant and diagonal functors, squares over a change of index,
  transport of subquotients, functors back from an ultrapower (their existence a hypothesis);
- Part V, FunctorsOnRankUltraproductsPartV (#47188): composites of ultrafilters and iterated rank ultraproducts.

By the board's convention for the later parts of a filed family, Parts II–V become Part II roadmaps on this one. The
design reads the whole filed text, `packages/FunctorsOnRankUltraproducts/filed.md`. This brief records the verdict and
binds the design to the conventions C1–C10, the general statements G1–G3 and the notes N1–N4 below. The report
(`reports/TARGET-FunctorsOnRankUltraproducts.md`) records the searches, the check of every filed route, the check of every
filed locator and the consumer census.

The most important items:
- **A new roadmap, not a Part V of AbelianCategoriesWithLength.** The rank ultraproduct C of additive categories with
  cuts (C_i) along an ultrafilter U is defined, by a presentation, in AbelianCategoriesWithLengthPartIV. That family is
  filed in four parts and its Part IV is its last. This target opens its own family, which goes on in its own direction:
  functors out of rank ultraproducts, their tensor and linear structures, uniform families, iterated ultraproducts.
- **No duplicate, no merge.** Nothing on main, in an open roadmap pull request, in a board package or in the pinned
  libraries states the universal property of a rank ultraproduct, its isomorphism criterion, its right fractions, the
  exactness of induced functors or the completeness of its length. Three board triages name this part as the owner:
  - AbelianCategoriesWithLengthPartIV (its "What it does not own" and R6, R7);
  - SlopeLawsAndMaximisersPartIII (its "Not here");
  - ProjectionValuedMeasuresOnRankedRingsPartII.

  The open targets that touch these objects are its later parts, its consumers or its suppliers (Scope).
- **Three general statements.** G1: every theorem holds for every additive category with cuts with a strict length and
  a presentation, honest meets not assumed, not only for the chosen rank ultraproduct. G2: when every C_i has subobjects,
  the functor 𝒦 → C is a localization in Mathlib's sense at the isomorphisms modulo rank zero, which admit a right
  calculus of fractions. G3: "every C_i has subobjects (is abelian)" can be weakened to "for almost all i".
- **Completeness goes through SlopeLawsAndMaximisersPartIII (C5).** The filed (5.1)–(5.3) are cases of that roadmap's
  valued cones and diagonal lemma. The design cites them and does not re-plan the diagonal argument.

## Scope

### Why `design`

- The filing names itself Part I of FunctorsOnRankUltraproducts, and its four later parts are filed under that name.
- Its subject is general mathematics on rank ultraproducts: families of small additive categories with cuts and real
  lengths, ultrafilters, functors. No arithmetic enters.
- It builds on AbelianCategoriesWithLengthPartIV, which defines the rank ultraproduct and proves it exists. It does not
  continue that roadmap in its own direction. AbelianCategoriesWithLengthPartIV's triage puts the universal property,
  right fractions, induced functors and completeness for the cuts of a rank ultraproduct outside it, and names this
  target for them.
- So it is a new roadmap with suppliers, not a Part II. The name is the filed one, and no roadmap, pull request or
  package uses it. As a roadmap: "Functors on rank ultraproducts, Part I: isomorphisms modulo rank zero, right
  fractions, the universal property, exactness and lengths of induced functors, and completeness for the rank distance".

### What this part owns

Throughout, (C_i) are additive categories with cuts (AbelianCategoriesWithLength 1.1(a)), each with a length, not
assumed strict. U is an ultrafilter on I. C has a presentation (ob, arr, cut) with rules (1)–(21) of
AbelianCategoriesWithLengthPartIV 1.1(b), and a strict length (G1).

- **Layer 1, the rank ultraproduct as a localization (filed §§1–4).**
  - §1, the language and the isomorphism criterion:
    - functors on families (1.1), with (F1)–(F6), their conditions (1.2) and symmetric monoidal data (1.3);
    - isomorphisms modulo rank zero (denominators) (1.4);
    - the limits (1.5) and the criterion H1 (1.6);
    - two facts on functors on families (1.7).
  - §2: right fractions H2 (2.1) and equal images (2.2), when the C_i have subobjects.
  - §3:
    - the extension lemma along right clearing (3.1);
    - the universal property H3 (3.2), with uniqueness and the bijection (iii), (iv);
    - induction on arrows (3.3), and equality and naturality tested on families (3.4);
    - the comparison with the Serre quotient in the abelian case (3.5);
    - the deduction that C is a localization of 𝒦 (G2).
  - §4: the exactness, the action on cuts and the lengths of induced functors (4.1)–(4.6), with the criterion (4.3) that
    a functor on families that is exact in the middle and length preserving into a ranked category factors through C.
- **Layer 2, completeness for the rank distance (filed §5).**
  - The limits of rel and rd (5.1).
  - The diagonal choice with side conditions (5.2).
  - Completeness H4 (5.3), for countably incomplete U.
  - The valued cone of a fitting family (5.4).
- **Closing section (filed §6; no statement).** (a) compares §§1–5 with M3 Definition 5.41 and the two paragraphs after
  it, and (b) describes the use. It is not a layer (C2).

### What it does not own

- **AbelianCategoriesWithLength (Part I) owns:** additive categories with cuts, their three structures (subobjects,
  quotients, abelian), the total operations, factorisation, the abelian comparison, charges, lengths, rel, rd, ranked
  categories, the criteria for mono, epi and iso by lengths, and complete lengths.
- **AbelianCategoriesWithLengthPartII owns:** maps, total maps, PP maps, exactness in the middle and on short exact
  sequences, the remark on factors, length preserving maps, reflection, the exactness criteria and uniqueness of the PP
  action. Its extension theorem from a wide additive subcategory with an exact action (filed §2 there) is another
  extension theorem, with other hypotheses. (3.1) here clears by isomorphisms and needs no action on cuts.
- **AbelianCategoriesWithLengthPartIV owns:**
  - families of bounded rank, presentations, honest meets, rank ultraproducts and their existence;
  - the consequences of a presentation (h)–(k);
  - the ultraproduct of lattices with an isotone valuation, and the category 𝒦;
  - the chosen rank ultraproduct;
  - rank-zero families and graphs (its 4.4(c));
  - the comparison with the Serre quotient (its 4.4(e), T2).

  Here (3.5) cites 4.4(e) and restates nothing of it.
- **TensorAbelianEnvelopes owns** tensor products and symmetric monoidal maps (its (1.1), (4.5), (4.6)).
  TensorAbelianEnvelopesPartII owns equality of maps (its 1.1).
- **SlopeLawsAndMaximisersPartIII owns:** the diagonal choice (D), valued cones, the limits of rel and rd along a cone,
  completeness of the represented set, and the diagonal lemma (its 1.1(a), 1.2(b), (d), (e), 1.3(a), (d)).
- **LengthSpacesAndPointedLimitsDictionary §1.7 owns** countably incomplete ultrafilters and their equivalent forms.
- **Mathlib owns:**
  - ultrafilters and limits along them, Cauchy sequences;
  - localization (`CategoryTheory.Functor.IsLocalization`, `CategoryTheory.Localization.lift`, `liftNatTrans`);
  - the calculus of right fractions;
  - Serre classes, `isoModSerre` and the abelian Serre quotient;
  - the exact functor criteria.
- **The later parts own** what the filed scope lists after §6:
  - tensor products of rank ultraproducts and linear structures (Part II);
  - uniform families and links (Part III);
  - constant and diagonal functors, subquotients along links, functors back from an ultrapower (Part IV);
  - iterated ultraproducts (Part V).

  This part plans none of it. Its (1.3) is the definition Part II uses.

### Neighbours (comparisons, not owners)

- **ContinuousRankLatticesAndFiltrations §11.4** (open pull request #6941) is about ultraproducts of continuous rank
  lattices with bounded total ranks, complete along every ultrafilter. The lattices of cuts here carry lengths that need
  be neither strict nor complete, so (5.3) cannot be imported from it. Prose only.
- **ContinuousRankLatticesAndFiltrationsPartII §6.2** (open draft pull request #7002) has rescaled ultralimits. Prose
  only, if at all.
- **RecordingOnMatchedPairs I, II** (#46392, #46393) are consumers. "Matching in rank ultraproducts" there applies
  (2.1) and (1.6) and plans nothing of this part.
- **TensorCompatibleDegreeExtensionsPartII** (#46373) needs completeness of an ultraproduct of lattices, not of the cuts
  of a category. That is ContinuousRankLatticesAndFiltrations §11.4 or SlopeLawsAndMaximisersPartIII, not this part.
- **ProjectionValuedMeasuresOnRankedRingsPartII** (#47868) treats the distance on the arrows of a category with a
  length. Its triage names this part for completeness of the length of a rank ultraproduct, not of Arr(C).
- **Mathlib's first-order ultraproducts** (`FirstOrder.Language.Ultraproduct`) and `Filter.Germ` are other objects.

### Conventions (binding on the design)

- **C1 (ids: the filed numbers are kept).** Every later part and RecordingOnMatchedPairs I cite the filed numbers:
  - §1(1.1), (1.3), (1.4), (1.6), (1.6)(iii);
  - §2(2.1);
  - §3, (3.2), (3.2)(ii), (3.3), (3.4), (3.4)(ii), (3.5);
  - §4(4.3)(ii), (4.5), (4.6);
  - §5(5.1);
  - §6(a).

  So the items keep their filed numbers 1.1–1.7, 2.1–2.2, 3.1–3.5, 4.1–4.6 and 5.1–5.4, with their clauses (i)–(iv). The
  closing section keeps the id 6 with labelled paragraphs (a), (b), so that "§6(a)" stays valid. The general
  statements take new ids, never renumbering a filed one:
  - G2 as 3.6;
  - G1 in the Conventions, with its own statement as 1.8 or inside each item, as the design prefers;
  - G3 as a final clause of the items it weakens.

  The README publishes once the table "filed (N.k) is item N.k".
- **C2 (layers from the mathematics; §6 is not a layer).**
  - Two layers, named by their mathematics:
    - Layer 1, "the rank ultraproduct as a localization: functors on families, denominators, right fractions, the
      universal property and induced functors" (§§1–4);
    - Layer 2, "completeness of the length for the rank distance" (§5).
  - The filed "Layer 3: the manuscript and the use" states nothing and would name a layer after a source. It becomes
    the closing section 6 (comparison and use), outside the layers, with no line of needs.
  - The item graph must have no cycle and no edge to a later item. Two filed routes would create one; take these routes:
    - **3.2(iii)** (uniqueness of P̄) follows from the uniqueness clause of 3.1 with 𝒢 the arrows arr(f), not from
      3.4(i). Both give it, and the filed route points forward to 3.4. 3.2(iv) then uses 3.2(iii) only.
    - **§5**: see C5.
  - With these routes the dependencies run downward: §1 → §2 → 3.1 → 3.2 → 3.3 → 3.4 → 3.5, 3.6 → §4; §5 needs §1 and
    the suppliers only.
- **C3 (citations of the family and the other board-only roadmaps).**
  - These have triage briefs and no README yet: AbelianCategoriesWithLength I, II and IV, TensorAbelianEnvelopes I and
    II, and SlopeLawsAndMaximisersPartIII (its triage is on the board in pull request #47902). Cite them by the ids of
    their briefs. Re-check every citation when their designs land.
  - The ids, filed citation first:

    | filed citation | id in the supplier's brief |
    |---|---|
    | AbelianCategoriesWithLength Part I §N(x) | AbelianCategoriesWithLength N.N(x) (its layers are the filed §§1–4 with the filed letters, read as N.N(x) by the briefs of Parts II and IV): §1(a)–(c) → 1.1(a)–(c), §3(d), (g) → 3.3(d), (g), §4(a), (b)(iii), (v), (vi), (d), (f), (g) → 4.4(a), … |
    | AbelianCategoriesWithLength Part II §1(a)–(d), (g) | AbelianCategoriesWithLengthPartII 1.1(a)–(d), (g) |
    | Part II "§3, closing remark" (factors through a mono or an epi) | AbelianCategoriesWithLengthPartII 1.1(i) (its C3 moves it there) |
    | Part II §4(c) | AbelianCategoriesWithLengthPartII 4.4(c) |
    | Part II §5(a), (b), (d)(i)–(iii) | AbelianCategoriesWithLengthPartII 2.5(a), (b), (d)(i)–(iii) (its recommended order) |
    | AbelianCategoriesWithLength Part IV §N(x) | AbelianCategoriesWithLengthPartIV N.N(x): §1(a)–(k) → 1.1(a)–(k), §2(a), (b) → 2.2(a), (b), §3(e) → 3.3(e), §4(e) → 4.4(e) |
    | TensorAbelianEnvelopes Part I §1(1.1), §4(4.5), (4.6) | TensorAbelianEnvelopes 1.1, 4.5, 4.6 |
    | TensorAbelianEnvelopes Part II §1(1.1) | TensorAbelianEnvelopesPartII 1.1 |
    | SlopeLawsAndMaximisers Part III §1(a), §2(b), (d), (e), §3(a) | SlopeLawsAndMaximisersPartIII 1.1(a), 1.2(b), (d), (e), 1.3(a) |
    | SLM III "the diagonal lemma in the route of §3" | SlopeLawsAndMaximisersPartIII 1.3(d) (stated there for this citation) |
    | AbelianCategoriesWithLength Part IV §1, Check (1) | AbelianCategoriesWithLengthPartIV 1.1, Check (1) |

  - The roadmap names are the folder names: "AbelianCategoriesWithLengthPartIV", not "AbelianCategoriesWithLength Part
    IV"; "SlopeLawsAndMaximisersPartIII". Never write a name followed by a comma and a locator word ("Part", "Theorem").
  - While these roadmaps are board-only, use one form throughout the README and never mix them. Either bare ids after
    the name on the lines of needs and in the Dependencies paragraphs ("AbelianCategoriesWithLengthPartIV 1.1(h)"), or
    lines of needs that name them without ids and signed ids in the Dependencies paragraphs.
  - LengthSpacesAndPointedLimitsDictionary is an open content pull request (#6314). Cite it signed, "§1.7".
- **C4 (the formal setting is AbelianCategoriesWithLength's).**
  - AbelianCategoriesWithLength's design fixes the setting for the family (its C1). The recommended form is a Mathlib
    category with a faithful additive functor to abelian groups, with a type of all arrows and the total composition and
    addition of AbelianCategoriesWithLength §1(d).
  - This part follows that setting and invents no second one. It needs, from the setting:
    - the type of all arrows, on which a functor on families acts ((1.1) asks P on all families);
    - the total operations, used in (1.3) and (3.1);
    - equality of objects and arrows, for "P̄(ob X) = P(X), P̄(arr f) = P(f)" in (3.2).
  - The presentation is AbelianCategoriesWithLengthPartIV 1.1(b), with its total composition and addition (that brief's
    C3).
- **C5 (Layer 2 goes through SlopeLawsAndMaximisersPartIII; no re-planned diagonal argument).**
  - **5.1.** Keep the direct route from rules (7), (9) and AbelianCategoriesWithLengthPartIV 1.1(g). It is the instance
    computation for the presentation, two lines. The criteria need C ranked (AbelianCategoriesWithLength 4.4(d), (f)).
    The remark that 5.1 is SlopeLawsAndMaximisersPartIII 1.2(d), (e) through 5.4 stays a remark.
  - **5.4** (the valued cone; written here). Its relation is "B represents W iff B_i ≤ A_i for almost all i and
    cut(B) = W". Its axioms need only the rules and AbelianCategoriesWithLengthPartIV 1.1(a), (h). Its last clause,
    cut as an isomorphism from AbelianCategoriesWithLengthPartIV 2.2(a)'s quotient L̄ onto the cuts of C, needs 5.1.
    So 5.4 cites 5.1, and 5.1 does not cite 5.4.
  - **5.2.** Route: SlopeLawsAndMaximisersPartIII 1.3(d), the diagonal lemma with arbitrary side conditions P(n, ·),
    applied with:
    - good_i = {B : B ≤ A_i} and d_i = rd;
    - the representation of 5.4, or directly the three facts that lemma asks: families below A_i fit and represent their
      cut (AbelianCategoriesWithLengthPartIV 1.1(a), (h)), and d_i → rd along U (5.1).

    The filed route is the same argument through (D) (SlopeLawsAndMaximisersPartIII 1.1(a)). It is the Lean's route
    and may be described as such, but it is not planned again. If the design writes 5.2 before 5.4, it uses the three
    facts directly, so that 5.2 cites no later item.
  - **5.3.** Route: 5.2 with S true, rule (6) and AbelianCategoriesWithLengthPartIV 1.1(h), the Lean's route. Or
    SlopeLawsAndMaximisersPartIII 1.3(a) through 5.4. Either way no edge goes to a later item.
  - Countable incompleteness is LengthSpacesAndPointedLimitsDictionary §1.7's notion: some sequence of sets of U has
    empty intersection; equivalently U is not a Mathlib `CountableInterFilter`.
- **C6 (the boundary with AbelianCategoriesWithLengthPartIV 4.4(c), (e)).** That brief leaves the overlap to this
  triage (its R6). The resolution:
  - (3.5) and the remark in (1.4) cite AbelianCategoriesWithLengthPartIV 4.4(e) for the Serre class 𝒩 and the
    equivalence of 𝒦/𝒩 with C, and restate neither.
  - (3.5) is "T1 given AbelianCategoriesWithLengthPartIV 4.4(e)", which is T2 there. It holds for rank ultraproducts as
    4.4(e) states them.
  - This part owns the general theory that holds without the abelian hypothesis: (1.6), (2.1), (2.2), (3.2), (3.4),
    (4.4) and G2. (3.5) says that 4.4(e) and (1.6) agree. The route of 4.4(e) there inverts the arrows with kernel and
    cokernel in 𝒩, which is the abelian case of (1.6)(iii) here; that supplier is earlier and keeps its own route.
  - (2.1) lifts the graph of an arrow by AbelianCategoriesWithLengthPartIV 1.1(h), as filed. AbelianCategoriesWithLengthPartIV
    4.4(c), the graph families up to limiting length zero, is a related statement. The README may name it in a remark.
    It is not needed.
- **C7 (homonyms).** The README says once:
  - "Rank ultraproduct" is AbelianCategoriesWithLengthPartIV's presentation notion. M3's is a Serre quotient, related by
    (3.5).
  - "Length" is a real monotone charge, not `CategoryTheory.length`.
  - "Isomorphism modulo rank zero" (denominator) is (1.4), defined by lengths of cuts. In the abelian case it is
    Mathlib's `CategoryTheory.ObjectProperty.isoModSerre` for 𝒩 on 𝒦 (remark of (1.4)); in general there is no Serre
    class.
  - "Complete" for a length is AbelianCategoriesWithLength 4.4(g): ranked, with every lattice {W ≤ V} complete for rd.
    It is not completeness of all cuts.
  - "Exact in the middle", "PP map" and "length preserving" are AbelianCategoriesWithLengthPartII's. (1.2)'s "length
    preserving" for a functor on families tests ranks of objects along U.
  - "Fits" means of bounded rank along U (AbelianCategoriesWithLengthPartIV 1.1(a)).
  - "Link" is Part III's word and does not occur here.
- **C8 (the acceptance test).** `Suggested.lean` states, with `sorry`, no sorry'd data and no `set_option`:
  - H1 (1.6)(iii), for a presentation with a strict length (G1);
  - H2 (2.1), as an existential;
  - H3 (3.2)(ii), as an existential: there is a total map F : C → D with F(ob X) = P(X) for fitting X and
    F(arr f) = P(f) for fitting f. Add (3.2)(i) and the uniqueness (iii) if they fit the setting;
  - H4 (5.3): for U with `¬ CountableInterFilter (U : Filter I)`, the length of C is complete in
    AbelianCategoriesWithLength 4.4(g)'s sense;
  - optionally (4.3)(ii) and (4.4).

  How to state them:
  - A functor on families is a structure of two maps with Prop fields (F1)–(F6). Denominators and "inverts" are Props.
    These are simple definitions.
  - The additive category with cuts, its length, the presentation and total maps come from AbelianCategoriesWithLength's,
    AbelianCategoriesWithLengthPartII's and AbelianCategoriesWithLengthPartIV's `Suggested.lean`. Restate them with
    identical bodies, or import them, as those designs decide. Do not invent a second form.
  - G2 and (3.5) stay in the README unless AbelianCategoriesWithLengthPartIV's library gives 𝒦 as a Mathlib category
    with proved laws. A sorry'd `Category` or `Preadditive` instance on 𝒦 is sorry'd data.
  - Lean names live in the roadmap's namespace and avoid the source's: `PreFun`, `Denom`, `Inverts`, `MidExact`,
    `Short`, `LengthPreserving`, `Sym`, `desc`, `exists_fraction`, `exists_equalizer`, `arr_iso_iff`, `ExtensionData`,
    `extend`, `FreeUl`, `diagonal_cut`.
  - Import only the Mathlib modules needed.
- **C9 (the Checks are kept).** The filed Checks are part of the specification, written in the design's own words. Each
  was re-verified (report):
  - §1: vector spaces with length dim/n; k¹ → 0 is a denominator and no isomorphism; the principal case.
  - §2, fractions are needed: multiplication by p on ℤ/pⁿ, with length log_p(order)/n.
  - §3: the identity as P̄ for P = (ob, arr); along a principal U with zero length on C_j, evaluation at j does not
    invert k¹ → 0.
  - §4: "ranked" cannot be dropped in (4.3)(ii), by the same example.
  - §5: along a principal U, the category of finitely generated submodules of R^m, for R the step functions on [0, 1)
    with rational breakpoints and length ∫ dim, is ranked and not complete.
- **C10 (status words).** Every filed status stands, and the report checked each route:
  - T1: (1.1)–(1.7), (2.1), (2.2), (3.1)–(3.4), (4.1)–(4.6), (5.1)–(5.4);
  - (3.5): T1 given AbelianCategoriesWithLengthPartIV 4.4(e);
  - §6: comparison.

  The "written here" and "deduced here" marks are kept: the remarks in (1.1) and (1.4), the converse in (2.2), the
  uniqueness in (3.1), (3.2)(iii), (iv), the localization deduction (now G2), (3.5), the faithfulness in (4.6), (5.4) and
  the Checks. G1–G3 are T1 with the routes below.

### Notes

- **N1 (the library's form, for Lean notes only).**
  - The source library calls an additive category with cuts a `Sheet`, with total `Arr.comp` and addition.
  - A functor on families is `PreFun` (UP/PreFun.lean). Denominators are `Denom`, with `Inverts`, `MidExact`, `Short`,
    `LengthPreserving` and the data `Sym`.
  - The chosen rank ultraproduct is `UP U C`, with the existence class `UPTheory` as an instance argument.
  - The induced functor is `desc`, taken by choice (UP/Desc.lean). The extension lemma is `ExtensionData.extend`
    (UP/Localization.lean).
  - Completeness is the `Complete` instance of UP/Complete.lean.

  None of this enters a statement, and the statements are for every presentation (G1).
- **N2 (Mathlib locators).** Every filed Mathlib file and line range lands on the declaration it names at the pin, with
  one exception. `ObjectProperty.SerreClassLocalization` is a namespace (`namespace SerreClassLocalization` in
  Mathlib/CategoryTheory/Abelian/SerreClass/Localization.lean), not a declaration. The filed lines 38–41 are its variable
  block. Cite the declarations in it:
  - `CategoryTheory.ObjectProperty.SerreClassLocalization.abelian`, `.mono_map_iff`, `.epi_map_iff`, `.isIso_map_iff`,
    `.map_eq_zero_iff`, `.preservesFiniteLimits_comp_iff`, `.preservesFiniteColimits_comp_iff`;
  - its `HasRightCalculusOfFractions` instance for `isoModSerre`.

  The README cites declaration names, never line numbers.
- **N3 (likely later consumers).** The filing's "Why" names a roadmap on limits of categories of bundles along
  ultrafilters. It is filed nowhere: not on main, in a pull request, on the board or in the merge order. The
  CoherentArithmeticCategories triage found the same. It appears in prose only. The end goal is
  RankAndOrderOfVanishing (open pull request #7620).
- **N4 (the chosen rank ultraproduct).** Statements take a presentation with a strict length as a hypothesis (G1).
  AbelianCategoriesWithLengthPartIV 1.1(e) says that one exists, and its 3.3(e) chooses one. Use them only where a
  statement needs a particular C. Here only the Checks do.

## Final targets

Notation as in Scope. "For almost all i" means on a member of U. A family fits if it is of bounded rank along U. A
denominator is a fitting family f with len(ker f_i) → 0 and rk(target f_i) − len(im f_i) → 0 along U (1.4). Locators
are the filed numbers (C1). The library's declarations are named in N1 and in the report.

1. **H1, the isomorphism criterion (filed (1.5), (1.6)).** Let C have a presentation with a strict length. No C_i is
   asked to have subobjects.
   - (1.5) For fitting f, len(ker f_i) → len(ker arr(f)) and rk(target f_i) − len(im f_i) → rk(target arr(f)) − len
     arr(f) along U. This needs neither strictness nor anything of U.
   - (1.6) (i) arr(f) is mono iff len(ker f_i) → 0; (ii) epi iff rk(target f_i) − len(im f_i) → 0; (iii) an
     isomorphism iff f is a denominator. In particular (ob, arr) inverts the denominators.

   T1. Library: Desc.lean `tendsto_ker`, `tendsto_coker`, `arr_mono_iff`, `arr_epi_iff`, `arr_iso_iff`.
2. **H2, right fractions and equal images (filed (2.1), (2.2)).** Let every C_i have subobjects (G3: almost every).
   - (2.1) For every arrow a of C there are a denominator s and a fitting f with target arr(s) = source a and
     a∘arr(s) = arr(f), so a = arr(f)∘arr(s)⁻¹.
   - (2.2) If f, g fit and arr(f) = arr(g), there is a denominator s with target s_i = source f_i and
     f_i∘s_i = g_i∘s_i for almost all i. Conversely (deduced here), for f, g fitting and parallel for almost all i,
     such an s forces arr(f) = arr(g).

   T1, with the lemma on graphs in a ranked category written in the route. Library: Desc.lean `exists_fraction`,
   `exists_equalizer`.
3. **H3, the universal property (filed (3.1)–(3.4)).**
   - (3.1) The extension lemma along right clearing, for categories and, with (G2), (E3), preadditive ones. Hypotheses:
     a class 𝒢 with (G1)–(G4), and maps o, φ with (E1)–(E5). Then there is a unique functor F with F = o on objects and
     F = φ on 𝒢, additive in the additive case. Uniqueness and the case without sums are written here.
   - (3.2) Let every C_i have subobjects and let P be a functor on families into an additive category with cuts D that
     inverts the denominators. Then:
     - (i) arr(f) = arr(g) implies P(f) = P(g);
     - (ii) there is a total map P̄ : C → D with P̄(ob X) = P(X) and P̄(arr f) = P(f) for fitting X, f;
     - (iii) it is unique (from 3.1, C2);
     - (iv) F ↦ (F∘ob, F∘arr) is a bijection from total maps C → D onto the functors on families that invert the
       denominators, up to agreement on fitting families.
   - (3.3) Induction on arrows.
   - (3.4) Total maps C → D that agree on objects and on every arr(f) are equal (with TensorAbelianEnvelopesPartII
     1.1). A family η natural on every arr(f) is natural on every arrow.

   T1. Library: Localization.lean `ExtensionData`, `extend`; Desc.lean `arr_eq_of_eq`, `desc`, `desc_ob`, `desc_arr`;
   Natural.lean `arr_induction`, `arr_ext`, `natural_extend`.
4. **The abelian comparison (filed (3.5); written here).** Let every C_i be abelian (G3: almost every) and C a rank
   ultraproduct. Under AbelianCategoriesWithLengthPartIV 4.4(e), these have routes through Mathlib independent of 1–3:
   - (1.6) is `CategoryTheory.ObjectProperty.SerreClassLocalization.isIso_map_iff` (with `mono_map_iff`, `epi_map_iff`)
     applied to (1.4);
   - (2.1) and (2.2) are `CategoryTheory.Localization.exists_rightFraction` and
     `CategoryTheory.MorphismProperty.map_eq_iff_precomp` for `isoModSerre`;
   - (3.2) and (3.4)(ii) are `CategoryTheory.Localization.lift` and `liftNatTrans`, made strict by the object bijection;
   - (4.4) is the exact functor criteria `preservesFiniteLimits_comp_iff`, `preservesFiniteColimits_comp_iff`, with
     `CategoryTheory.Functor.exact_tfae` and `CategoryTheory.ShortComplex.ab_exact_iff_range_eq_ker`.

   T1 given AbelianCategoriesWithLengthPartIV 4.4(e) (T2 there).
5. **Exactness, cuts and lengths of induced functors (filed (4.1)–(4.6)).** P is a functor on families into D.
   - (4.1) If every C_i is abelian and P is exact on short exact sequences, P is exact in the middle.
   - (4.2) If P is exact in the middle, it carries families that are epi (mono) for almost all i to epis (monos). No
     subobjects are needed.
   - (4.3) Let every C_i have subobjects, D have a length, and P be exact in the middle and length preserving.
     (i) len(ker f_i) → len(ker P(f)) and len f_i → len P(f). (ii) If D is ranked, P inverts the denominators, so P
     factors through C by (3.2).
   - (4.4)–(4.6) Let every C_i have subobjects and P invert the denominators and be exact in the middle.
     - (4.4) P̄ preserves epis and is exact in the middle.
     - (4.5) P̄ is a PP map with the unique action V ↦ im P̄(i_V), and P̄(cut(A)) = im P(i_A).
     - (4.6) If D has a length and P is length preserving, P̄ is length preserving and reflects cuts; hence it is
       faithful (deduced here).

   T1. Library: DescExact.lean `middle`, `arr_zero`, the `MidExact` instance, `arr_epi`, `arr_mono`, `tendsto_ker`,
   `tendsto_len`, the `Inverts` instance, `desc_epi`, `desc_midExact`; DescPP.lean `desc_cut` and the two instances.
6. **H4, completeness (filed (5.1)–(5.4)).** No C_i is asked to have subobjects.
   - (5.1) For fitting families of cuts A, B and any U: rel(A_i, B_i) → rel(cut A, cut B) and rd(A_i, B_i) →
     rd(cut A, cut B). If C is ranked: cut A ≤ cut B iff rel(A_i, B_i) → 0, and cut A = cut B iff rd(A_i, B_i) → 0.
   - (5.2) Let U be countably incomplete, A fitting, B^n families with B^n_i ≤ A_i for almost all i, (cut B^n) Cauchy
     for rd, and S(n, i) properties holding for almost all i for each n. Then some d : I → ℕ tends to infinity along U,
     with B^(d(i))_i ≤ A_i and S(d(i), i) for almost all i, and cut B^n → cut E for E_i = B^(d(i))_i.
   - (5.3) If U is countably incomplete, the length of C is complete (AbelianCategoriesWithLength 4.4(g)).
   - (5.4) (Written here.) For fitting A, "B represents W" (B_i ≤ A_i for almost all i, cut B = W) is a valued cone in
     SlopeLawsAndMaximisersPartIII 1.2(b)'s sense, with factors 1 and represented set {W ≤ cut A}. cut identifies
     AbelianCategoriesWithLengthPartIV 2.2(a)'s quotient lattice of fitting families of cuts, with its valuation, with the
     lattice of cuts of C with len.
   - Routes as in C5. The hypothesis on U cannot be dropped (Check of §5).

   T1. Library: Complete.lean `cut_gap`, `cut_dist`, `cut_le_iff`, `cut_eq_iff`, `diagonal_cut`, the `Complete`
   instance; Cat/FreeUl.lean `FreeUl`.

The definitions (1.1)–(1.4) and the two facts (1.7) are the language of these targets and are stated in full, T1.

### General statements beside the filed ones (principle 3)

- **G1 (every presentation, not the chosen rank ultraproduct).**
  - *Statement.* Let C be an additive category with cuts with a presentation (ob, arr, cut) of (C_i) along U
    (AbelianCategoriesWithLengthPartIV 1.1(b)), honest meets not assumed.
    - (1.5), (1.7), (3.1), the limits in (5.1), (5.2) and (5.4) hold for every such C.
    - Every other statement of §§1–5 except (3.5) holds as soon as the length of C is strict.
    - (3.5) holds for rank ultraproducts, as AbelianCategoriesWithLengthPartIV 4.4(e) states it.
    - The source library states them for its chosen rank ultraproduct, which is one case.
  - *Route.* The filed routes use rules (1)–(21), AbelianCategoriesWithLengthPartIV 1.1(g)–(k) (which hold for every
    presentation, that brief's target 4 and N3) and the strictness of the length. They use neither honest meets nor
    the construction. The filing says so in its Conventions ("written here"). G1 makes it the statement.
  - *Why.* The later parts compare several rank ultraproducts at once (Part V's iterated ultraproduct against the single
    one, Part III's functors between rank ultraproducts). RecordingOnMatchedPairs I works along arbitrary index sets. A
    statement about one chosen C would make every consumer transport it along an equivalence.
- **G2 (the rank ultraproduct is a localization in Mathlib's sense; item 3.6).**
  - *Setting.* Let C_i have subobjects for almost all i. Read 𝒦 (AbelianCategoriesWithLengthPartIV 2.2(b)) and C as
    Mathlib preadditive categories, with the arrows of specified endpoints as morphisms, as AbelianCategoriesWithLength's
    setting provides (C4). Let J : 𝒦 → C be the functor of (ob, arr) on classes, and W the `MorphismProperty` of the
    classes of denominators.
  - *Statement.*
    - (a) W is the inverse image under J of the isomorphisms (`MorphismProperty.inverseImage`,
      `MorphismProperty.isomorphisms`) and is multiplicative.
    - (b) J is bijective on objects.
    - (c) `W.HasRightCalculusOfFractions`.
    - (d) `J.IsLocalization W`: the strict universal property holds for every target category, not only additive
      ones.
    - (e) Hence (2.1), (2.2), (3.2) and (3.4)(ii) are instances of `Localization.exists_rightFraction`,
      `MorphismProperty.map_eq_iff_precomp`, `Localization.lift` (made strict by (b)) and `Localization.liftNatTrans`.
  - *Route.* The filing's paragraph "Localization in (3.2) and (3.4) (deduced here)":
    - (a) is (1.6);
    - (b) is rules (4), (5);
    - (c) is (2.1) and (2.2) through the object bijection;
    - (d) is `Functor.IsLocalization.mk'` with the strict universal property, from (3.2)(i) and the case without sums of
      (3.1).
    - Tau Ceti's `CategoryTheory.Functor.IsLocalization.of_exists_comp_iso_Q` is an alternative recognition criterion.
  - *Status.* T1. In the abelian case it agrees with (3.5).
  - *Why.* The filing notes that the source library has the universal property only in its own language. Consumers who
    work in Mathlib (lifting natural transformations, derived constructions) need the predicate.
  - *Lean.* README only, unless 𝒦 is a Mathlib category with proved laws in a supplier (C8).
- **G3 (for almost all i).**
  - *Statement.* In §§2–4, (3.5) and G2, the hypotheses "every C_i has subobjects" and "every C_i is abelian" can be
    weakened to "for almost all i".
  - *Route.* Let s ∈ U be the set where the structure is given. Off s, replace each chosen mono (epi) of a route by the
    zero arrow from 0 (to 0). The families still fit, and their properties hold for almost all i. arr depends only on
    the components for almost all i (rule (2)), and so do denominators, exactness in the middle and the hypotheses of
    (3.2). For (3.5) and 𝒦 use AbelianCategoriesWithLengthPartIV's G2.
  - *Status.* T1.
  - *Why.* It is the form of AbelianCategoriesWithLengthPartIV's G2 (1.1(k), 4.4(e) for almost all i). In Lean the
    hypothesis is `∀ᶠ i in U, Nonempty (…)`, the convenient form for C8.
  - *Check.* C_i with subobjects on a member of U and, off it, without them: (2.1) still holds.

## Suppliers

Each cited section was read where it stands (report, "Supplier contracts"). The board-only ones are cited by the ids of
their briefs (C3).

- **AbelianCategoriesWithLength** (board design #46901; brief on the board). Cited:
  - 1.1(a)–(c): categories with cuts, the three structures, the total operations;
  - 3.3(d): factorisation through a mono;
  - 3.3(g): the abelian comparison, for (3.5);
  - 4.4(a), (b)(iii), (v), (vi), (d): charges, lengths, rel, rd, the charge of sub_X(U) and of X/U;
  - 4.4(f): mono, epi and iso by lengths in a ranked category;
  - 4.4(g): complete lengths.
- **AbelianCategoriesWithLengthPartII** (board design #46900). Cited:
  - 1.1(a)–(d), (g): maps, total maps, PP maps, exactness, images under a PP map;
  - 1.1(i): the remark on factors;
  - 4.4(c): length preserving maps and reflection;
  - 2.5(b): reflection gives faithfulness;
  - 2.5(d)(i)–(iii): the exactness criteria and the unique PP action.
- **AbelianCategoriesWithLengthPartIV** (board design #47006). Cited:
  - 1.1(a), (b), (d), (e), (g)–(k): families, presentations, rules (1)–(21), existence, consequences of a presentation;
  - 2.2(a), (b): the quotient lattice and 𝒦;
  - 3.3(e): the chosen one, for the Checks;
  - 4.4(e): the Serre quotient, for (1.4)'s remark and (3.5);
  - 1.1, Check (1).
- **AbelianCategoriesWithLengthPartIII** is not cited directly. Existence reaches this part through
  AbelianCategoriesWithLengthPartIV 1.1(e).
- **TensorAbelianEnvelopes** (board design #47178): 1.1 (tensor products), 4.5, 4.6 (Splits and Sym, the coherence
  equations), for (1.3).
- **TensorAbelianEnvelopesPartII** (board design #47189): 1.1 (equality of maps), for (3.4)(i).
- **SlopeLawsAndMaximisersPartIII** (triage on the board in pull request #47902; no design yet). Cited:
  - 1.1(a): (D), on the Lean's route of 5.2;
  - 1.2(b): valued cones, for 5.4;
  - 1.2(d), (e): limits and criteria along a cone, in the remark of 5.1;
  - 1.3(a): completeness of the represented set;
  - 1.3(d): the diagonal lemma, for 5.2;
  - the Check of 1.3, for the Check of §5.
- **LengthSpacesAndPointedLimitsDictionary** (open pull request #6314; merge order 522): §1.7, countably incomplete
  ultrafilters and their equivalent forms (read at the head).
- **Mathlib** (pinned; each name read where it stands):
  - limits: `tendsto_nhds_unique`, `Filter.Tendsto`, `Ultrafilter`, `CountableInterFilter`, `CauchySeq`,
    `Metric.cauchySeq_iff`, `Metric.tendsto_atTop`;
  - inversion and Serre classes: `CategoryTheory.MorphismProperty.IsInvertedBy`,
    `CategoryTheory.ObjectProperty.IsSerreClass`, `CategoryTheory.ObjectProperty.isoModSerre`, the declarations of the
    namespace `CategoryTheory.ObjectProperty.SerreClassLocalization` (N2);
  - localization: `CategoryTheory.MorphismProperty.Q`, `CategoryTheory.Localization.Construction.lift`, `fac`, `uniq`,
    `CategoryTheory.Functor.IsLocalization`, `CategoryTheory.Localization.StrictUniversalPropertyFixedTarget`,
    `CategoryTheory.Functor.IsLocalization.mk'`, `CategoryTheory.Localization.natTrans_ext`, `lift`, `fac`,
    `liftNatTrans`, `liftNatTrans_app`, `CategoryTheory.Functor.IsLocalization.of_equivalence_target`;
  - fractions: `CategoryTheory.MorphismProperty.HasRightCalculusOfFractions`,
    `CategoryTheory.Localization.exists_rightFraction`, `CategoryTheory.MorphismProperty.map_eq_iff_precomp`;
  - for G2: `CategoryTheory.MorphismProperty.inverseImage`, `CategoryTheory.MorphismProperty.isomorphisms`,
    `CategoryTheory.MorphismProperty.IsMultiplicative`;
  - exactness: `CategoryTheory.Functor.exact_tfae`, `CategoryTheory.ShortComplex.ab_exact_iff_range_eq_ker`.
- **Tau Ceti** (pinned): `CategoryTheory.Functor.IsLocalization.of_exists_comp_iso_Q`
  (TauCeti/CategoryTheory/Localization/Predicate.lean), optional for G2. Nothing else is needed. Tau Ceti has no
  ultraproduct of categories.
- **Additions.** The filing asks no roadmap for an addition, and none is needed.
  - Every cited item was found in its supplier's brief.
  - SlopeLawsAndMaximisersPartIII states the diagonal lemma as its 1.3(d) for this part's citation.
  - Two route lemmas stay here, as filed: the graph lemma in a ranked category (route of (2.1)) and the facts (1.7).
    They are calculus of AbelianCategoriesWithLength, but only this part uses them. The design may ask
    AbelianCategoriesWithLength's design for the graph lemma if its README has a natural place (its 4.4(f)); this brief
    does not require it.
- **Comparisons, not suppliers:** ContinuousRankLatticesAndFiltrations §11.4 (#6941), ContinuousRankLatticesAndFiltrationsPartII
  §6.2 (#7002), and M3 (OAI26RHE), in the closing section.

## Consumers

Board targets that cite this part by filed number (each issue read as data; report, "Consumer census"):
- **FunctorsOnRankUltraproductsPartII (#46329):** §1(1.1), (1.3), (1.6), §2(2.1), §3, (3.2), (3.2)(ii), (3.3), (3.4),
  (3.4)(ii), (3.5), §6(a).
- **FunctorsOnRankUltraproductsPartIII (#46789):** §1, (1.1), (1.3), (1.6), (1.6)(iii), §3, (3.2), (3.2)(ii), §4(4.5),
  (4.6), §5(5.1), §6(a).
- **FunctorsOnRankUltraproductsPartIV (#47031):** §1; and through Parts II and III.
- **FunctorsOnRankUltraproductsPartV (#47188):** §1(1.1), §2(2.1), §4(4.3)(ii).
- **RecordingOnMatchedPairs (#46392):** §§1, 2, with (1.4), (1.6), (1.6)(iii), (2.1), in matching in rank
  ultraproducts. RecordingOnMatchedPairsPartII (#46393) cites it through Part I.
- Named as the owner, not cited on a route:
  - AbelianCategoriesWithLengthPartIV (universal property, induced functors, completeness of cuts);
  - SlopeLawsAndMaximisersPartIII (completeness for the rank distance of the cuts of a rank ultraproduct);
  - ProjectionValuedMeasuresOnRankedRingsPartII;
  - AbelianCategoriesWithLength and AbelianCategoriesWithLengthPartII (functors induced on rank ultraproducts).
- Likely later: the roadmap on limits of categories of bundles along ultrafilters (N3). The end goal named by the
  filing is RankAndOrderOfVanishing (#7620).

## Sources

Both texts were read through the sources service. `packages/FunctorsOnRankUltraproducts/sources.toml` records the two
keys (0 problems on `sources check`). No text is missing, and no references request was made.

- **OAI26lib.** OpenAI, the formal library of the openai/math repository, at commit 25d68c0, Apache-2.0, licence class
  author-page, certified. Same key as in the AbelianCategoriesWithLength packages, here keyed by Cat/UP/Desc.lean.
  - Files read, under lean/OAI/NumberTheory/BSD/RADCOM/Cat: UP/PreFun, UP/Desc, UP/Localization, UP/Natural,
    UP/DescExact, UP/DescPP, UP/Complete, FreeUl, FactorIso.
  - Every filed line range lands on the declarations it names, and no file has a `sorry`, an `admit` or an axiom
    (report).
  - Machine-written and unrefereed. Read as text, cited by file and declaration name, never by line.
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math
  Release preprint, December 19, 2026 edition (M3). Same repository and commit, author-page, certified, the same file as
  in the AbelianCategoriesWithLength packages.
  - Locator: Definition 5.41 "Rank ultraproduct" (p. 507) with the two paragraphs after it (pp. 507–508). Printed page
    numbers equal the page positions.
  - Compared only, in the closing section 6(a). No statement rests on it.
- **[Gab]** (P. Gabriel, *Des catégories abéliennes*, Bull. Soc. Math. France 90 (1962)) is named only through M3's
  bibliography. As filed, it is not a source, and no statement needs it.
- **Mathlib** at the pin, by declaration (Suppliers). No book or paper is needed: every statement has a complete route
  in the filing from Mathlib, the cited sections and the earlier items (report, "Check of the filed mathematics").

## Risks

- **R1 (the suppliers are not designed).** AbelianCategoriesWithLength I, II and IV, TensorAbelianEnvelopes I and II
  and SlopeLawsAndMaximisersPartIII have briefs and no README.
  - Their designs may renumber. C3 lists the ids of their briefs. The design re-checks every citation when they land.
  - The design job will likely wait for AbelianCategoriesWithLength's setting (C4) and
    AbelianCategoriesWithLengthPartIV's presentation, which every statement uses.
- **R2 (merge order).** No part of either family is in the merge order yet. This part must follow:
  - AbelianCategoriesWithLength I–IV;
  - TensorAbelianEnvelopes I and II;
  - SlopeLawsAndMaximisersPartIII, and with it SlopeLawsAndMaximisers I and II, ContinuousRankLatticesAndFiltrations
    (6) and Part III (7), LengthSpacesAndPointedLimitsDictionary (522) and MetricUltraproductsOfNormedRings (523).

  It must precede FunctorsOnRankUltraproducts II–V and RecordingOnMatchedPairs I–II. None of its suppliers cites it on
  a route (checked in their briefs), so there is no cycle.
- **R3 (the formal setting; C4).**
  - H3's equalities P̄(ob X) = P(X) and P̄(arr f) = P(f) need equality of arrows. In a setting with Mathlib's dependent
    hom types, the second is an equality up to `eqToHom` along the first.
  - If AbelianCategoriesWithLength's design omits the type of all arrows or the total operations, (1.1) and (1.3) must
    be restated for composable and parallel families only, as AbelianCategoriesWithLengthPartIV's R3 says of its rules.
- **R4 (item order; C2, C5).** Two filed routes point forward: (3.2)(iii) to (3.4)(i), and (5.1)–(5.3) to (5.4). The
  routes fixed in C2 and C5 remove both. A design that keeps the filed routes gets an edge to a later item, or a cycle
  between 5.1 and 5.4.
- **R5 (G2 in Lean).** G2 needs 𝒦 as a Mathlib category with proved laws. If AbelianCategoriesWithLengthPartIV gives
  𝒦 only in the one-group language, G2 stays a README statement (T1, written here) and is not in `Suggested.lean`.
- **R6 (homonyms; C7).** M3's "rank ultraproduct" is a Serre quotient. `CategoryTheory.length`,
  `FirstOrder.Language.Ultraproduct` and `isoModSerre` (equal to the denominators only on 𝒦 in the abelian case) are
  other homonyms.
- **R7 (sources).** The library and M3 are machine-written and unrefereed. No statement rests on them: each filed
  statement has its own route, checked in the report, and they are cited as locators and a comparison. Both are legal
  (Apache-2.0, the authors' repository) and in the cache.
- **Nothing far above the libraries.** The objects are small additive categories with real lengths, ultrafilter limits
  of bounded real families and Mathlib's localization. The scale is set by AbelianCategoriesWithLengthPartIV's
  presentation (24 fields in the source library), which this part takes as given.
