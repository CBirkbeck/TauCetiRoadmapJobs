Verdict: part-ii
Name: AbelianCategoriesWithLengthPartIV
Base: AbelianCategoriesWithLength
Owner: none

# Abelian categories with a length, Part IV: the rank ultraproduct of a family of additive categories with cuts and a length, its presentation by families of bounded rank, the ultraproduct of lattices with an isotone valuation, existence, and the comparison with the Serre quotient

Filed as board issue #45549. It is Part IV, the last part, of a four-part roadmap:
- Part I, AbelianCategoriesWithLength (#45546): triage merged, verdict `design`; design job #46901 open, no design yet.
- Part II, AbelianCategoriesWithLengthPartII (#45547): triage merged, verdict `part-ii` on Part I; design job #46900 open,
  no design yet.
- Part III, AbelianCategoriesWithLengthPartIII (#45548): triage merged, verdict `part-ii` on Part I; design job #46934
  open, no design yet.

The design reads the whole filed text, `packages/AbelianCategoriesWithLengthPartIV/filed.md`. This brief records the
verdict and binds the design to the conventions C1–C8, the general statements G1–G2 and the notes N1–N4 below. The report
(`reports/TARGET-AbelianCategoriesWithLengthPartIV.md`) records the searches, the consumer census, the check of every
filed route and the check of every filed library locator.

The most important items:
- **Part IV of AbelianCategoriesWithLength.** Part I has one additive category with cuts and a length. Part II has maps
  between such categories. Part III builds such a category with a length from lattice data (seeds). This part takes a
  family (C_i) of additive categories with cuts, each with a length, and an ultrafilter U. It defines the rank
  ultraproduct by a presentation by families of bounded rank, proves that one exists by Part III's realization, and
  compares it with the Serre quotient of the abelian case. Everything it states is about Part I's categories, and it
  applies Parts II and III, so it is a Part II roadmap on Part I, as its siblings are.
- **No duplicate and no merge.** No roadmap on main, no open roadmap pull request, no board package or target and neither
  pinned library defines a rank ultraproduct of categories with a length. Seven board targets cite this part by section
  and restate nothing of it (Consumers). Two neighbours share a method and are not owners:
  - ContinuousRankLatticesAndFiltrations §11.4 (open pull request #6941) forms the ultraproduct of continuous rank
    lattices. That is a special case of filed §2(a) together with a completeness clause that §2(a) does not state.
  - FunctorsOnRankUltraproducts Part I (#46266, a later board target) proves the universal property of the rank
    ultraproduct by right fractions. Filed §4(e) is its abelian case, and that target cites §4(e) for it.
- **Two general statements (G1, G2).** G1: rank ultraproducts exist for index sets and categories in every universe, in
  place of the library's single universe and its transport in filed §3(e). G2: the hypotheses "C_i has subobjects
  (quotients, is abelian) for all i" can be weakened to "for almost all i".

## Scope

### Why `part-ii`

The filing names itself Part IV of AbelianCategoriesWithLength. It continues the roadmap in its own direction, from one
category with a length to limits of families of them.
- Every object here is a Part I object: additive categories with cuts, cuts of a category, images, preimages, lengths and
  strict lengths.
- The consequences of a presentation (filed §1(f)–(k)) rest on Part I §§1–4.
- The corollary of §1(k) applies Part II §4(b)(i).
- Existence (filed §3) applies Part III §§1(i), 3(e) and 4(b), (d).

The board's convention for the later parts of a filed family is a Part II roadmap on the first part. The triage briefs of
Parts II and III applied it. The name is the filed one.

As a roadmap: "AbelianCategoriesWithLength, Part IV: rank ultraproducts of additive categories with cuts and a length,
their presentation by families of bounded rank, and their existence".

### What this part owns

All of it is general mathematics: families of small additive categories with real lengths, lattices with real
valuations, and ultrafilters, with no arithmetic.

- **Families of bounded rank and presentations (filed §1).**
  - Fitting families of objects, arrows and cuts (a), with their finite-cover characterisation and induction principle
    (f) and their closure properties (g).
  - The 21 rules of a presentation (b), honest meets (c) and the rank ultraproduct (d).
  - The existence theorem (e), proved in Layer 3.
  - The consequences of any presentation: order and lifting (h), transfer of images, kernels, exactness, biproducts,
    graphs and boxes (i), and ranks and lengths as limits (j).
  - Subobjects, quotients and the abelian case (k), with its corollary for small abelian categories with an additive
    function ℓ_i ≥ 0 on objects.
- **Ultraproducts of lattices with an isotone valuation, and the seed of a family (filed §2).**
  - (a) Lattices L_i with isotone valuations and a sublattice L of ∏ L_i of families whose values are bounded along U.
    The limit valuation, and the quotient of L by limiting rank distance zero as a lattice with a strictly monotone
    modular limit valuation.
  - (b), (c) The preadditive category 𝒦 of classes of fitting families, and the lattices L(x).
  - (d) Images and preimages on these lattices: a seed (Part III §1(b)) with a strictly monotone value with rank–nullity,
    and one object with a one-element lattice.
- **Existence (filed §3).** Cuts presented by families, the presentation of the simulation that Part III gives, and
  honest meets from the intersection property, which together prove filed §1(e). (e) Other index sets.
- **The Serre quotient (filed §4).**
  - (c) Two statements written here: fitting families of limiting length zero give zero arrows, and every arrow between
    objects ob(X), ob(Y) is given by a family of cuts that are graphs up to limiting length zero.
  - (e) The comparison, T2: for abelian C_i, every rank ultraproduct is the Serre quotient 𝒦/𝒩, and also 𝒫/𝒩.
  - (a), (b), (d) are comparisons and the description of the collection's use. They state nothing.

### What it does not own

- **Part I (AbelianCategoriesWithLength) owns** additive categories with cuts, the cuts of a category, images and
  preimages, subobjects and quotients, biproducts, boxes, graphs, the abelian comparison, charges, lengths and ranked
  categories (§§1–4).
- **Part II owns** charges from short exact sequences (§4(b)(i)).
- **Part III owns** seeds, weak pullbacks, displays, simulations and lengths on simulations (§§1–4).
- **ContinuousRankLatticesAndFiltrationsPartIII owns** isotone and positive valuations, relative rank, the rank
  pseudometric and the metric lattice of an isotone valuation (§§2.1, 2.2, 3.1, 3.3).
- **Completeness is not here.** Completeness for the rank distance of the lattice of filed §2(a) belongs elsewhere:
  - for continuous rank lattices, to ContinuousRankLatticesAndFiltrations §11.4;
  - for countably incomplete U, to ContinuousRankLatticesAndFiltrationsPartII §6.2(b);
  - for the cuts of a rank ultraproduct, to FunctorsOnRankUltraproducts Part I, its H4.

  Filed §4(d) says so ("left to a later roadmap").
- **Not here:**
  - the universal property, right fractions, induced functors, tensor products, iterated ultraproducts and functors back
    from an ultrapower (FunctorsOnRankUltraproducts I–III);
  - matching in rank ultraproducts (RecordingOnMatchedPairs);
  - rank cones and relaxed degrees (SlopeLawsAndMaximisers Part III);
  - the collection's limits of arithmetic categories with a degree along an ultrafilter (filed §4(d)), which take the
    existence theorem as a hypothesis.
- **Mathlib owns** ultrafilters, limits along them, compactness, first-order ultraproducts with Łoś's theorem, Serre
  classes, isomorphisms modulo a Serre class, localization with its calculus of fractions, and the abelian structure of
  a Serre quotient.

### Neighbours (comparisons, not owners)

- **ContinuousRankLatticesAndFiltrations §11.4** (open pull request #6941; merge order 6).
  - *What 11.4 states.* For continuous rank lattices L_i whose total ranks are bounded on a member of U, the quotient of
    ∏ L_i by lim_U rd = 0 is a continuous rank lattice.
  - *What filed §2(a) states.* It assumes isotone valuations, neither strictly monotone nor with the limit conditions,
    and takes any sublattice L of families of bounded value. It concludes only the lattice structure and the strictly
    monotone modular valuation.
  - *How they meet.* Within 11.4's hypotheses, §2(a) with L = ∏ L_i gives the lattice of 11.4, and 11.4 adds the limit
    conditions (iii), (iv). So 11.4's first two clauses are a special case of §2(a), and §2(a) cannot be imported from
    11.4: the lattices of cuts of filed §2(c) carry lengths that need not be strict or complete.
  - *What the README does.* It says this in a Check of §2(a), never on a Needs line. §2(a) is a corollary of
    ContinuousRankLatticesAndFiltrationsPartIII §3.3 applied to the limit valuation, which is how the filing proves it.
- **ContinuousRankLatticesAndFiltrationsPartII §6.2** (open pull request #7002; merge order 571), rescaled ultralimits of
  pointed pseudometric spaces. In the bounded case L = ∏ L_i, the metric space (L̄, rd) of filed §2(a) is the ultralimit
  of the (L_i, rd_i) with s_i = 1, as ContinuousRankLatticesAndFiltrationsPartII's own Check says of §11.4. This is prose
  only.
- **FunctorsOnRankUltraproducts Part I (#46266).** Its H1 (1.6), H2 (2.1) and H3 (3.2) characterise the rank
  ultraproduct by isomorphisms modulo rank zero and right fractions, for C_i with subobjects.
  - Filed §4(e) is the abelian case of H3 and is T2 here. That target's (3.5) cites §4(e).
  - Filed §4(c) is the step that its (2.1) repeats.

  This roadmap is earlier in the direction of supply: it never cites FunctorsOnRankUltraproducts (C7). Whether that
  target derives its (3.5) from §4(e) or the other way is its own triage's decision.
- **SaturationAndQuantifierElimination §0.4** (on main) and Mathlib's `FirstOrder.Language.Ultraproduct.sentence_realize`
  give ultraproducts of first-order structures, with Keisler's saturation theorem and Łoś's theorem. The rules of filed
  §1(b) are checked termwise and use neither (filed §4(a)). This is prose only.
- **HyperfiniteLengthCategories (board design)**, MetricUltraproductsOfNormedRings (#7675) and
  NonstandardExtensionsAndTransfer (#8484) concern internal objects of ultrapowers and metric ultraproducts of normed
  rings and structures: other objects.

### Conventions (binding on the design)

- **C1 (ids; the filed numbering is cited).**
  - Board targets cite the filed letters: §1(a), (b), (d)–(k), §2(a), (b), §3(e), §4(d), (e) (Consumers).
  - So each filed section stays one item whose minor id is the filed § number, with the filed letters unchanged: filed
    §N(x) is L.N(x). This is the convention of Parts II and III. Recommended ids: 1.1(a)–(k), 2.2(a)–(d), 3.3(a)–(e)
    and 4.4(a)–(e).
  - In 4.4, (c) and (e) are statements. (a), (b) and (d) keep their letters as short labelled paragraphs (what is
    applied, the manuscript, the use), so that the citations "§4(d)" and "§4(e)" stay valid.
  - The general statements take new letters at the end of the item they extend: G1 as 3.3(f), and G2 as 1.1(l) and
    4.4(f). No filed letter is renumbered.
  - The README publishes the table filed §N(x) ↔ L.N(x) once.
- **C2 (layers from the mathematics; no upward edge).** Four layers, named by their mathematics, never by the source:
  1. families of bounded rank and presentations (filed §1);
  2. ultraproducts of lattices with an isotone valuation, and the seed of a family (filed §2);
  3. existence of rank ultraproducts (filed §3);
  4. abelian rank ultraproducts as Serre quotients (filed §4).

  The dependencies run downward:
  - 1.1(f), (g) need 1.1(a) and Part I's (P1)–(P3);
  - 1.1(h)–(k) need 1.1(b), (g);
  - 2.2(a) needs ContinuousRankLatticesAndFiltrationsPartIII only;
  - 2.2(b)–(d) need 1.1(a), (g) and 2.2(a);
  - 3.3 needs 1.1(a)–(d), (f), (g), 2.2 and Part III;
  - 4.4 needs 1.1, 2.2(b) and Part I.

  *The existence theorem 1.1(e) is stated in Layer 1 and proved in Layer 3.* Five consumers cite §1(e), so the statement
  keeps the id 1.1(e). Its status line says "proved in 3.3(d)", and 1.1's Needs line does not list 3.3. 3.3(d) ends with
  "This proves 1.1(e)", and 3.3's Needs line lists 1.1 and 2.2. Nothing in Layers 1–2 uses 1.1(e). Then the item graph
  has no upward edge. The design may instead move the theorem to 3.3 and leave 1.1(e) as a pointer, keeping the id.
- **C3 (formal setting: Part I's).** Part I's triage (its C1, G2) fixes the setting for the family. This part follows
  whatever Part I's design fixes. The filing needs three things from it:
  - *Total operations.* Rules (18) and (19) of filed §1(b) are asked of all fitting families, so they need Part I's total
    composition and addition on the type of all arrows: a composite with mismatched middle objects is the zero arrow, and
    a sum of non-parallel arrows is its first summand. Part I's triage C1 asks Part I §1(d) to define them, whatever the
    setting. The presentation's arr acts on families of elements of that type.
  - *Chosen structure.* Rules (14), (16), (17) and filed §3(d) compare chosen zero objects and chosen biproducts by
    equality, as in Part III's strict displays. They are taken with Part I's chosen data.
  - *Subobjects and quotients.* "Has subobjects", "has quotients" and "abelian" are Part I §1(c)'s separate structures.
- **C4 (citing the family).** Parts I–III are board designs with no README yet.
  - Cite them at their filed numbering. The report checked every citation against their filed texts:
    - Part I §1(a)–(d), §2(a), (b), (d), (g), §3(c), (d), (f), (g), (h), §4(a)–(f);
    - Part II §4(b)(i);
    - Part III §1(a)–(c), (i), §3(b), (c), (e), §4(b), (d), (e).
  - Their briefs map filed §N(x) to L.N(x): for example Part II §4(b)(i) becomes 4.4(b)(i), and Part III §3(e) becomes
    3.3(e). Re-check every citation when their designs land.
  - While they are board-only, Needs lines and Dependencies paragraphs take the bare form ("AbelianCategoriesWithLength
    3.4"). Never write the name followed by a comma and a locator word such as "Part" or "Theorem".
  - ContinuousRankLatticesAndFiltrationsPartIII is an open pull request with a README. Cite it by its own section
    numbers.
- **C5 (homonyms; Lean names).**
  - "Rank ultraproduct" here is the presentation notion of filed §1(d). In M3 (Definitions 5.41, 6.28) it is a Serre
    quotient, and 4.4(e) relates the two.
  - "Length" is Part I's real monotone charge, not `CategoryTheory.length`.
  - "Seed", "display" and "simulation" are Part III's.
  - "Ultraproduct" alone never means Mathlib's first-order `FirstOrder.Language.Ultraproduct` or `Filter.Product`.
  - "Honest meets" is this part's word. The library's "gap" is ContinuousRankLatticesAndFiltrationsPartIII's relative
    rank rel.
  - The README's Conventions say this once. Lean names live in the roadmap's namespace and avoid the library's: `Fits`,
    `FitsArr`, `FitsCut`, `Data`, `Model`, `UPTheory`, `HonestMeets`, `Presents`, `seed`, `upTheory`.
- **C6 (the Checks are kept).** The filed Checks are part of the specification, written in the design's own words:
  - §1, Checks (1)–(3): vector spaces with dimension/n; the families k^(⌊rn⌋) and k^(n²); a principal U;
  - §2(a): the two-point chain with val_n(1) = 1/n; unbounded values; ℤ² with x + y, where closure under ⊓ fails.

  Add the comparison Check with ContinuousRankLatticesAndFiltrations §11.4 above, and the Check of G2 below.
- **C7 (direction; comparisons stay prose).** These are cited in prose only, never on a Needs line:
  - M3 (OAI26RHE), by printed number and page;
  - ContinuousRankLatticesAndFiltrations §11.4 and ContinuousRankLatticesAndFiltrationsPartII §6.2;
  - SaturationAndQuantifierElimination §0.4;
  - the collection's use (Hub/Spine, C03/Limit).

  FunctorsOnRankUltraproducts, RecordingOnMatchedPairs, SlopeLawsAndMaximisers Part III and the other consumers are
  later. They may be named in the paragraph on consumers and never cited. ArithmeticSystemsOnShiftedLattices exists
  nowhere (N2).
- **C8 (the acceptance test).** `Suggested.lean` states, with `sorry`, no sorry'd data and no `set_option`:
  - 1.1(e), existence, as `Nonempty` of a structure bundling an additive category with cuts, its length, the Props
    "strict" and "honest meets", and a presentation. The presentation is a structure of three maps and the 21 Prop
    rules. These are simple definitions. State it in G1's universe form if Part I's definition is
    universe-polymorphic.
  - 1.1(k), in Prop form: if (almost) every C_i has subobjects (quotients), so has C. Use `Nonempty` of Part I's
    structures for the hypothesis and the conclusion (G2).
  - 2.2(a), in Prop form, on a Mathlib `Sublattice (∀ i, L i)`: the limits exist and form an isotone valuation of L.
    Clauses (1), (2) then follow from ContinuousRankLatticesAndFiltrationsPartIII §3.3
    (`IsIsotoneValuation.exists_isPositiveValuation_separationQuotient`). Restate `IsIsotoneValuation` with its identical
    body, as ContinuousRankLatticesAndFiltrationsPartIII restates its base's definitions.
  - The definitions of Part I that these need come from Part I's `Suggested.lean`, restated with identical bodies or
    imported as Part I's design decides. Do not invent a second form.
  - 4.4(e) is T2 and stays in the README. Its natural statement needs an `Abelian` structure on 𝒦 or 𝒫 (pinned Mathlib
    has no `Abelian` or `Preadditive` instance on a product of categories) and a functor built from (ob, arr). Both are
    data whose laws are theorems. Do not state it with a sorry'd instance.

### Notes

- **N1 (the library's form, for Lean notes only).**
  - The library calls an additive category with cuts a `Sheet`, with `Ob` and `El` in `Type 1`.
  - Composition `Arr.comp` and the `Add` instance are total (Cat/Defs.lean).
  - The presentation is the structure `Data` with 24 fields (UP/Spec.lean), and a `Model` adds a length, `Ranked` and
    `HonestMeets`.
  - Existence is the class `UPTheory`, for `ι : Type 1`, proved by the closed term `upTheory` (UP/Existence.lean). Its
    transport to `[Small.{1} ι]` is UP/Defs.lean `exists_model`, and `UP.model` is the chosen rank ultraproduct.
  - The collection's consumers take `UPTheory` as an instance argument: Hub/Spine.lean `lowerShort` (the first of its
    26) and C03/Limit/Ultra.lean, C03/Limit/Defs.lean.

  None of this enters a statement. Here 1.1(e) is a theorem.
- **N2 (the missing supplier).** The filing cites ArithmeticSystemsOnShiftedLattices §2(a) for the library's names
  "valued lattice" and "gap". That roadmap exists nowhere: not on main, in an open pull request, on the board or in the
  merge order (as the briefs of Parts I and II found). It appears in prose only. Isotone valuations, rel and rd are
  ContinuousRankLatticesAndFiltrationsPartIII's Conventions and §§2.1, 2.2.
- **N3 (the chosen rank ultraproduct).** Consumers cite "§3(e)" for "the chosen rank ultraproduct": FunctorsOnRankUltraproducts I–III
  and RecordingOnMatchedPairs I. Keep in 3.3(e) the definition of the chosen one, a `Classical.choice` of 1.1(e) (under
  G1, at every universe). Also keep the remark that the statements of 1.1(h)–(k) hold for every presentation.
- **N4 (status words).** Every filed status stands; the report checked each route.
  - T1: §1(a)–(k), §2, §3, and the two statements of §4(c).
  - T2: §4(e), with the route in outline.

  The "written here" items:
  - the converse in §1(f);
  - the corollary of §1(k);
  - the general form of §2(a);
  - the Checks;
  - §4(c) and §4(e).

  Each has its route in the filing. G1 and G2 are T1, with the routes below.

## Final targets

Throughout: U is an ultrafilter on a set I, with no condition. (C_i)_(i ∈ I) are additive categories with cuts (Part I
§1(a)), each with a length, not necessarily strict. "Almost all i" means on a member of U. Locators are the filed letters
(C1). The library's declarations are named under Sources.

1. **Families of bounded rank (filed §1(a), (f), (g)).**
   - Definitions:
     - a family X of objects fits if rk X_i is bounded for almost all i;
     - a family of arrows fits if its sources and targets fit;
     - the fitting families of cuts are the least class that contains (M(X_i)) for fitting X and is closed under
       termwise + and under "≤ for almost all i".
   - (f) A family A of cuts fits iff A_i ≤ M(X¹_i) + ⋯ + M(Xⁿ_i) for almost all i, for finitely many fitting X^k, and
     then the induction principle holds. The converse is written here.
   - (g) The closure properties as filed: under rank comparison, ⊞, mono and epi families, chosen subobjects and
     quotients, the arrow operations, images and preimages of any family, im, ker, graphs, boxes and ∩.

   T1 given Part I (P1)–(P3). Library: UP/Spec.lean `Fits`, `FitsArr`, `FitsCut`; UP/FitsCut.lean `FitsCut.cover`,
   `FitsCut.induction_sup`; UP/Basic.lean, UP/Algebra.lean.
2. **Presentations and rank ultraproducts (filed §1(b)–(d)).**
   - (b) A presentation of an additive category with cuts C with a length: maps ob, arr, cut on all families, with the 21
     rules (1)–(21) as filed.
   - (c) Honest meets: whenever a cut V of X is the greatest lower bound of a set S of cuts of X, every element of M(X)
     in all members of S lies in V.
   - (d) A rank ultraproduct: such a C with a strict length, honest meets and a presentation.

   Definitions. Library: UP/Spec.lean `Data`, `HonestMeets`, `Model`.
3. **Existence of rank ultraproducts (filed §1(e); headline; proved in 3.3).** For every set I, every ultrafilter U on I
   and every family (C_i) of additive categories with cuts, each with a length, a rank ultraproduct of (C_i) along U
   exists. Nothing is asked of U. The lengths need not be strict, and the C_i need have neither subobjects nor
   quotients. T1 given Part I (P1), (P2) and Part III's (R1)–(R3). Library: UP/Spec.lean `UPTheory`, UP/Existence.lean
   `upTheory` (a closed term), for `ι : Type 1`; UP/Defs.lean `exists_model` for `[Small.{1} ι]`.
4. **The consequences of a presentation (filed §1(h)–(j)).** For every C with a presentation, with neither strictness nor
   honest meets:
   - (h) order and lifting: arr(f) goes from ob(X) to ob(Y) iff f_i goes from X_i to Y_i for almost all i; cut is
     monotone along "≤ for almost all i"; every cut below cut(B) is cut(A) with A_i ≤ B_i for all i;
   - (i) transfer: images, kernels, mono, epi, iso, exactness and short exactness; ob(X_i ⊞ Y_i) = ob(X) ⊞ ob(Y); zero
     arrows, inclusions, negatives, differences, pair, copair, ⊞, graphs and boxes;
   - (j) rk ob(X) = lim_U rk X_i and len arr(f) = lim_U len f_i.

   T1. Library: UP/Basic.lean `arr_on_iff`, `cut_im`, `ob_rk`, `arr_len`; UP/Algebra.lean `arr_zero`.
5. **Subobjects, quotients and the abelian case (filed §1(k)).**
   - If every C_i has subobjects (quotients), so has every C with a presentation.
   - Corollary (written here):
     - (i) If every C_i is abelian in the sense of Part I §1(c), a rank ultraproduct is an abelian category (Part I
       §3(g)) with a strict length.
     - (ii) Small abelian categories 𝒜_i, made additive categories with cuts as in Part I §3(h), with ℓ_i ≥ 0 on
       objects additive on short exact sequences, have a rank ultraproduct that is an abelian category with a strict
       length. Here ℓ_i gives the unique length with rk = ℓ_i (Part II §4(b)(i)), strict iff ℓ_i vanishes only on zero
       objects.

   T1, the corollary given Part I §3(g), (h), §4(c) and Part II §4(b)(i). Library: UP/Algebra.lean `im_arr_incl` and the
   instances after it.
6. **The ultraproduct of lattices with an isotone valuation (filed §2(a); written here in this generality).**
   - *Setting.* Let L_i be lattices with isotone valuations val_i (monotone and modular), and L a sublattice of ∏ L_i
     such that for every a ∈ L the values val_i(a_i) lie in some [m, m′] for almost all i. This covers both filed cases:
     L = ∏ L_i under two-sided bounds, and the families of bounded-above value under a lower bound.
   - *Statements.*
     - val(a) = lim_U val_i(a_i), rel and rd exist, and val is an isotone valuation on L.
     - On the quotient L̄ by rd = 0: (1) [a] ≤ [b] iff rel(a, b) = 0 is a lattice order with the classes of ⊓ and ⊔;
       (2) val descends to a strictly monotone modular function; (3) termwise ≤ and = for almost all i pass to classes,
       and families of least (greatest) elements give the least (greatest) class.
     - Nothing is asked of U, and the val_i need not be strict.

   T1, by ContinuousRankLatticesAndFiltrationsPartIII §3.3(a)–(c) applied to val. Library: UP/Seed.lean `v`,
   `tendsto_gap`, `piece_le`, `piece_lub`, `piece_glb`, `value_strict`, for the lattices of filed §2(c) only.
7. **The seed of a family (filed §2(b)–(d)).**
   - The classes of fitting families of objects, with classes of families of arrows that go between them for almost all
     i, form a preadditive category 𝒦 with chosen biproducts.
   - The lattices L(x) (filed §2(c)), with u_*[A] = [(u_i(A_i))] and u^*[B] = [(u_i⁻¹(B_i))], form a seed in the sense of
     Part III §1(b).
   - v([A]_x) = lim_U len(A_i ∩ M(x_i)) is modular and strictly monotone and satisfies rank–nullity, and ⊤ = ⊥ in L(z₀).

   T1 given (P1)–(P3). Library: UP/Seed.lean `aeSetoid`, `piece_gc`, `seed`, `modular`, `nullity`, `top_zero`.
8. **The construction (filed §3(a)–(d)) and other index sets (filed §3(e)).**
   - By Part III (R1)–(R3), the seed of target 7 has a simulation F on an additive category with cuts D, with Fz₀ = 0,
     the intersection property and a strict length with len F(a) = v(a).
   - Every fitting family of cuts is presented by exactly one cut. With ob = F∘|·| and arr = F∘|·|, this gives the 21
     rules, and the intersection property gives honest meets. This proves target 3.
   - (e) Transport along a bijection of index sets, and the chosen rank ultraproduct (N3).

   T1 given (P1), (P2) and (R1)–(R3). Library: UP/Existence.lean `Presents`, `image`, `spec`, `honest`; UP/Defs.lean
   `exists_model`, `UP.model`.
9. **Rank-zero families and graphs (filed §4(c); written here).** Let C be a rank ultraproduct.
   - If f fits and len f_i → 0, then arr(f) is a zero arrow.
   - For φ : ob(X) → ob(Y) with X, Y fitting, the graph of φ is cut(G) with G_i ≤ M(X_i ⊞ Y_i) for all i,
     len(G_i ∩ im inr_i) → 0 and rk X_i − len fst_i(G_i) → 0.

   T1 given Part I §2(g), §3(c).
10. **The comparison with the Serre quotient (filed §4(e); written here; T2).**
    - *Setting.* Let every C_i be abelian (Part I §1(c)).
    - *Statements.*
      - 𝒦 is an abelian category, and 𝒩 = {x : lim_U rk x_i = 0} is a Serre class (Mathlib
        `CategoryTheory.ObjectProperty.IsSerreClass`).
      - For every rank ultraproduct C, (ob, arr) is an exact functor 𝒦 → C that induces an equivalence of the Serre
        quotient 𝒦/𝒩 with C. The Serre quotient is the localization at `CategoryTheory.ObjectProperty.isoModSerre`.
      - Hence all rank ultraproducts of abelian C_i are equivalent, by equivalences carrying rk to lim_U rk x_i.
      - The same holds for the full subcategory 𝒫 of ∏ C_i on the fitting families. For small abelian categories with
        ℓ_i > 0 on nonzero objects, 𝒫/𝒩 is M3's Definition 5.41.
    - *Status.* T2. Route in outline as filed: kernels and cokernels termwise (1.1(g)); exactness by 1.1(i), (k); arr
      inverts the arrows with kernel and cokernel in 𝒩; faithful by 4.4(c) and `SerreClassLocalization.map_eq_zero_iff`;
      full by the graph families of 4.4(c); essentially surjective by rule (5).

The definitions of targets 1, 2 and 7 (fitting families, presentations, honest meets, rank ultraproducts, 𝒦, L(x)) are
the language of these targets and are stated in full.

### General statements beside the filed ones (principle 3)

- **G1 (rank ultraproducts in every universe).**
  - *Statement.* Let I lie in a universe u_I and the objects, arrows and groups of the C_i lie in universes u, v, w (as
    Part I's definition allows). Then a rank ultraproduct of (C_i) along U exists whose objects lie in max(u_I, u) and
    whose arrows and groups lie in max(u_I, u, v, w). Filed §3(e), transport from an index set in bijection with one of
    the fixed universe, is the special case where all of these are one universe. The library's `Type 1` and
    `[Small.{1} ι]` are encodings, not hypotheses.
  - *Route.* Filed §§2–3 verbatim.
    - The objects of the seed are classes of families I → Ob(C_i), in max(u_I, u).
    - Its arrows are classes of families of arrows, in max(u_I, v).
    - Its lattices are classes of families of subgroups of the M(x_i), in max(u_I, w).
    - Part III's realization gives groups in the maximum of these (Part III, its target 3 and C3), and the simulation of
      Part III §3(d), (e) keeps the objects.
  - *Condition.* G1 needs Part I's design to make the definition universe-polymorphic (Part I's G2) and Part III's to
    state §§2, 3(e) for every universe (Part III's C3). If either keeps one universe, G1 reads "I in any universe,
    categories in universe u: a rank ultraproduct in max(u_I, u)", which still replaces filed §3(e).
  - *Why.* Consumers state their results "for every rank ultraproduct" (FunctorsOnRankUltraproducts I–III) and take
    index sets of any size (RecordingOnMatchedPairs I). A library statement pinned to one universe would make them carry
    a smallness hypothesis that the mathematics does not need.
- **G2 (for almost all i).**
  - *Statement.* In filed §1(g) (the clause on chosen subobjects and quotients), §1(k) and its corollary (i), and §4(e)
    for 𝒦, the hypotheses "C_i has subobjects (has quotients, is abelian) for every i" can be weakened to "for almost
    all i".
  - *Route.* Let s ∈ U be the set where the structure is given.
    - *Subobjects.* For a = cut(A) with A_i ≤ M(X_i), take j_i the chosen mono into X_i with image A_i for i ∈ s, and
      j_i the zero arrow 0 → X_i otherwise. Then j fits, j_i is mono for almost all i, and im j_i = A_i for almost all
      i. So arr(j) is a mono into ob(X) with image cut(A), by 1.1(i) and rule (3).
    - *Quotients.* The same with the zero arrow X_i → 0 off s.
    - *𝒦.* It sees only classes modulo equality for almost all i, so its kernels and cokernels are built on s.
    - *𝒫.* The statement for 𝒫 keeps "every i", since a product with a non-abelian factor is not abelian.
  - *Check.* Take C_i abelian for i in a member s of U and, off s, a category with cuts that has no subobjects. Every
    rank ultraproduct still has subobjects.
  - *Why.* Ultraproduct statements are naturally "for almost all i" (Łoś). In Lean the hypothesis is the Prop
    `∀ᶠ i in U, Nonempty (subobject structure on C_i)`, so G2 is also the convenient form for C8.

## Suppliers

- **AbelianCategoriesWithLength (Part I; base; board design #46901, no README yet).** Cite it bare while board-only (C4).
  The filed citations were checked against Part I's filed text (#45546) and match:
  - (P1): §1(d), (d)(ii), §4(c);
  - (P2): §2(a), (b), (d), §3(f);
  - (P3): §4(b)(ii), (v), §4(e);
  - §1(a)–(c): the definition, the three structures and the total operations (Part I's triage C1);
  - §2(g): exactness;
  - §3(c): the graph criterion;
  - §3(d): factorisation;
  - §3(g), (h): the abelian comparison;
  - §4(b)(iv): rk on short exact pairs;
  - §4(c)(iii): strictness from objects;
  - §4(f): the criteria in a ranked category.
- **AbelianCategoriesWithLengthPartII (board design #46900, no README yet).** Cite it bare. §4(b)(i), its 4.4(b)(i): the
  unique charge with q(X) = d(X) for d additive on short exact sequences, q(U) = d(sub_X(U)), a length when d ≥ 0. It is
  used in the corollary of 1.1(k)(ii). Its G3 reads d as a `TauCeti.AbelianK0.AdditiveInvariant`, which gives the
  corollary for small Mathlib abelian categories directly.
- **AbelianCategoriesWithLengthPartIII (board design #46934, no README yet).** Cite it bare. Checked against #45548; the
  filed recall in §3(a) matches item by item:
  - §1(a)–(c): seeds with (S1)–(S4) and weak pullbacks;
  - §1(i) = (R1), with Λ = ℝ;
  - §3(b), (c): displays, strict, exact copy, simulation and the intersection property;
  - §3(e) = (R2);
  - §4(b), (d) = (R3);
  - §4(e): the three together.
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443 at its head; merge order 7). Each section was
  read where it stands:
  - Conventions: (V1), (V2), isotone and positive valuations, rel, rd; Lean `IsIsotoneValuation`,
    `IsPositiveValuation`;
  - §2.1(b), (c), (d), (h): the rules of rel, the filed route's list;
  - §2.2(a), (b): rd = rel + rel and the pseudometric `IsIsotoneValuation.exists_pseudoMetricSpace`;
  - §3.1: positive valuations and metric lattices;
  - §3.3(a)–(c): the separation quotient L̄, q(a) ≤ q(b) iff rel(a, b) = 0, the descended positive valuation;
    `IsIsotoneValuation.exists_isPositiveValuation_separationQuotient`.
- **Mathlib (pinned; each name read where it stands):**
  - `Ultrafilter`, `Filter.Tendsto`, `Filter.Eventually`;
  - `IsCompact.ultrafilter_le_nhds` (an alias of `isCompact_iff_ultrafilter_le_nhds`,
    Mathlib/Topology/Compactness/Compact.lean) and `tendsto_nhds_unique`, for limits along U;
  - `Sublattice`, the product lattice on `∀ i, L i`, `SeparationQuotient`;
  - for 4.4: `CategoryTheory.ObjectProperty.IsSerreClass` (Abelian/SerreClass/Basic.lean),
    `CategoryTheory.ObjectProperty.isoModSerre` (Abelian/SerreClass/MorphismProperty.lean), and in
    Abelian/SerreClass/Localization.lean `ObjectProperty.SerreClassLocalization.abelian`,
    `SerreClassLocalization.map_eq_zero_iff` and the left and right calculus-of-fractions instances for `isoModSerre`;
  - `CategoryTheory.Functor.IsLocalization` and `CategoryTheory.Functor.IsEquivalence` (both Prop classes);
  - comparison only: `FirstOrder.Language.Ultraproduct.sentence_realize` (ModelTheory/Ultraproducts.lean).
- **Tau Ceti (pinned).** `SeparationQuotient.instLattice` (TauCeti/Topology/Algebra/SeparationQuotient/Lattice.lean),
  through ContinuousRankLatticesAndFiltrationsPartIII §3.3. For the Checks of 4.4:
  `CategoryTheory.ObjectProperty.isoModSerre_isZero_iff` (TauCeti/CategoryTheory/Abelian/SerreClass/MorphismProperty.lean),
  for the Serre class of zero objects, which is the principal-U case of 𝒩 when the length of C_j is strict.
- **Comparisons, not suppliers (C7):**
  - ContinuousRankLatticesAndFiltrations §11.4 (#6941);
  - ContinuousRankLatticesAndFiltrationsPartII §6.2 (#7002);
  - SaturationAndQuantifierElimination §0.4 (main).
- **Nowhere:** ArithmeticSystemsOnShiftedLattices (N2).
- **Additions.** The filing asks no supplier for an addition, and none is needed. One item could be argued to belong to
  a supplier: §2(a), beside ContinuousRankLatticesAndFiltrations §11.4 or ContinuousRankLatticesAndFiltrationsPartIII
  §3.3. It stays here as filed:
  - three board targets already cite it as "Part IV §2(a)";
  - it is a three-line corollary of §3.3 there;
  - it is not a special case of 11.4.

## Consumers

Board targets that cite this part (filed letters, C1; report, "Consumer census"):
- **FunctorsOnRankUltraproducts Part I (#46266):** §1(a), (b), (d), (e), (g)–(k), §2(a), (b), §3(e), §4(d), (e); also
  §1, Check (1). Its H1–H3 rest on §§1, 2(b) and its (3.5) on §4(e).
- **FunctorsOnRankUltraproducts Part II (#46329):** §1, §1(a), (b), (e), (f), (h)–(j), §2(b), Conventions.
- **FunctorsOnRankUltraproducts Part III (#46789):** §1(a), (e)–(j), §2(b), §3(e).
- **RecordingOnMatchedPairs Part I (#46392):** §§1, 3; §1(a), (b), (d), (e), (g), (h), (j), §3(e); the Conventions'
  total composition and addition. Part II (#46393) cites it through Part I.
- **SlopeLawsAndMaximisers Part III (#46191):** §§1(e), 2(a), 4(e). It applies §2(a) in the case L = ∏ L_i with
  val_i = |r_i|·len_i.
- **TensorCompatibleDegreeExtensions Part II (#46373):** §2(a). It also needs completeness of that lattice ("a rank
  lattice because U is countably incomplete"), which is not here: ContinuousRankLatticesAndFiltrations §11.4 or
  ContinuousRankLatticesAndFiltrationsPartII §6.2(b).
- **PositivePrimitiveCategoriesOfDiagrams (#46074):** §4(e), as a comparison.

The filing's end goal, through these roadmaps and the collection's lower bound for the rank (filed §4(d)), is
RankAndOrderOfVanishing (open pull request).

## Sources

Every text below was read through the sources service. None is missing, and no references request was made.
`packages/AbelianCategoriesWithLengthPartIV/sources.toml` records the three keys (0 problems on `sources check`).

- **OAI26lib.** OpenAI, the formal library of the openai/math repository, at commit 25d68c0, Apache-2.0, licence class
  author-page, certified. Same key as in Parts I–III. It is keyed by Cat/UP/Existence.lean. It is machine-written and
  unrefereed, read as text and cited by file and declaration name, never by line.
  - Restated, under lean/OAI/NumberTheory/BSD/RADCOM/Cat/UP: Spec, FitsCut, Basic, Algebra (§1); Seed (§2); Existence,
    Defs, Service (§3).
  - Also lean/OAI/NumberTheory/HeckeWeil/AR/Gap.lean (§2(a): `gap_nonneg`, `gap_triangle`, `gap_sort`).
  - Located, not restated:
    - Cat/Defs.lean, the total operations and `Reg`, `Coker`;
    - Cat/Builder Seed, Display, DisplayAPI, SeedPullback, Simulation, Charge (Part III);
    - Cat/LocLen/SES (Part II);
    - Hub/Spine.lean `lowerShort`, HasOrder.lean, C03/Limit/Ultra.lean and C03/Limit/Defs.lean (the use).
  - Every filed line range lands on the declaration it names, and no file read has a `sorry`, an `admit` or an axiom
    (report).
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, December 19,
  2026 edition (M3), same repository and commit, author-page, certified. Printed pages equal page positions. Compared
  only, in 4.4 (C7):
  - Definition 5.41 "Rank ultraproduct" (pp. 507–508), with the remarks after it on countably incomplete ultrafilters,
    completeness by a diagonal choice and tensor products;
  - Lemma 5.76 "The ultraproduct of rank categories" (p. 543): rank categories over ℚ and an arbitrary ultrafilter;
  - Definition 6.27 "Rank categories" (p. 555);
  - Definition 6.28 "Rank ultraproduct" (p. 556): rescaled lengths, the Serre quotient with its citation [Gab, Chapter
    III], iterated ultraproducts and tensor products.
- **Stacks02MS.** The Stacks project, Tag 02MS (chapter Homological Algebra, Lemma 10.6): the quotient of an abelian
  category by a Serre subcategory, with its universal property. Open repository, certified. Classical background for
  4.4(e). Mathlib's `ObjectProperty.SerreClassLocalization.abelian` carries this tag. The route uses the Mathlib
  declarations.
- Gabriel's *Des catégories abéliennes* ([Gab]) is named only through M3's citation. As filed, it is not a source, and no
  statement needs it.
- Roadmaps: ContinuousRankLatticesAndFiltrationsPartIII at its pull-request head (Suppliers); comparisons as listed.

## Risks

- **R1 (the family is not designed).** Parts I–III have merged triage briefs and open design jobs (#46901, #46900,
  #46934) but no design.
  - Their designs may renumber. Their briefs already map filed §N(x) to L.N(x).
  - This brief's citations are to their filed numbering, in the bare form (C4). The design re-checks them when the
    designs land.
- **R2 (merge order).** No part of the family is in the merge order yet. This part must follow:
  - Parts I–III;
  - ContinuousRankLatticesAndFiltrationsPartIII (position 7).

  It must precede FunctorsOnRankUltraproducts I–III, RecordingOnMatchedPairs I–II, SlopeLawsAndMaximisers Part III,
  TensorCompatibleDegreeExtensions Part II and PositivePrimitiveCategoriesOfDiagrams.
- **R3 (the formal setting; C3).** Rules (14), (16)–(19) need Part I's chosen zero object and biproducts, compared by
  equality, and its total composition and addition. If Part I's design omits the total operations, the presentation
  cannot be stated as filed. The design then states (18), (19) for composable and parallel families only and records
  the change, which every consumer's citation of the rules would have to follow.
- **R4 (universes; G1).** The library pins `Type 1`. G1 depends on Part I's G2 and Part III's C3 (G1, "Condition").
- **R5 (the acceptance test; C8).**
  - The presentation has 24 fields, which is long but simple data.
  - 4.4(e) cannot be stated without an `Abelian` structure on 𝒦 or 𝒫 and a functor built from (ob, arr), so it stays in
    the README.
  - If Part I's `Suggested.lean` is not merged first, state 2.2(a) (Mathlib only) and record 1.1(e), (k) in the README
    until Part I's definitions can be imported or restated.
- **R6 (overlap with a later target).** FunctorsOnRankUltraproducts Part I proves, for C_i with subobjects, the universal
  property of which 4.4(e) is the abelian case, and its (2.1) repeats 4.4(c).
  - This part must not cite it (C7).
  - The overlap is that target's triage's to resolve, by citing 4.4(c), (e) here. Neither this brief nor the design
    moves 4.4(e) there.
- **R7 (completeness is elsewhere).** Consumers that need completeness of the lattices of 2.2(a) or of the cuts of C
  must cite ContinuousRankLatticesAndFiltrations §11.4, ContinuousRankLatticesAndFiltrationsPartII §6.2(b) or
  FunctorsOnRankUltraproducts Part I H4. 2.2(a) states none.
- **R8 (homonyms; C5).** M3's "rank ultraproduct" is a Serre quotient. Mathlib's first-order ultraproducts,
  `CategoryTheory.length` and Part III's "seed" are other homonyms.
- **R9 (sources).** The library and M3 are machine-written and unrefereed. No statement rests on them: each filed
  statement has a route here, checked in the report, and they are cited as locators and comparisons. All three sources
  are legal (Apache-2.0 on the authors' repository; the Stacks project) and in the cache.
