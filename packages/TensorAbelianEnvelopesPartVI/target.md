Verdict: part-ii
Name: TensorAbelianEnvelopesPartVI
Base: TensorAbelianEnvelopes
Owner: none

# Tensor abelian envelopes, Part VI: local lengths along arrows, strict charges, lengths of products and their transport along maps; the distance on arrows, quasi-inverses of maps with a domain, and maps between displays of a seed

Filed as board issue #45606. It is Part VI of an eight-part roadmap:
- Part I, TensorAbelianEnvelopes (#45601), has a triage brief and an open design job (#47178).
- Parts II and III, TensorAbelianEnvelopesPartII and TensorAbelianEnvelopesPartIII (#45602, #45603), have `part-ii`
  briefs on the board's main and open design jobs (#47189, #47197).
- Parts IV and V (#45604, #45605) are claimed targets with no brief yet.
- Parts VII and VIII (#45607, #46113) are open targets.

The design reads the whole filed text in `packages/TensorAbelianEnvelopesPartVI/filed.md`, which is the specification.
This brief gives the verdict and binds the design to the conventions C1–C11, the general statement G1 and the risks
below. The report (`reports/TARGET-TensorAbelianEnvelopesPartVI.md`) records the searches and the check of the filed
mathematics.

## Scope

**Why `part-ii`.** The part continues TensorAbelianEnvelopes in its own direction. Every structure it uses is already
owned elsewhere:
- additive categories with cuts, charges and lengths (AbelianCategoriesWithLength);
- maps with a domain, local lengths, links and transformations (AbelianCategoriesWithLengthPartII);
- seeds, displays and simulations (AbelianCategoriesWithLengthPartIII);
- strict tensor products, rectangle structures and symmetric monoidal maps (Parts I–III of this roadmap);
- the lift along a full and faithful map (Part V of this roadmap).

On top of these it adds complements that the later parts and the consumers cite:
- the calculus of a local length along an arrow;
- strict charges, lengths of products of subobjects, and the transport of charges and lengths along a map;
- the distance on arrows;
- the quasi-inverse of a full, faithful and essentially surjective map with a domain;
- the uniqueness of the map from a simulation to another display of the same seed.

Nothing arithmetic enters. The board convention for the later parts of a filed family is `part-ii` on the family's
Part I (AbelianCategoriesWithLength Parts II–IV; TensorAbelianEnvelopes Parts II and III), while that Part I is still
a board target.

**No duplicate.** I searched main, the open roadmap pull requests, the board and the pinned Mathlib and Tau Ceti
(report, "Searches"):
- "categories with cuts" and "distance on arrows" match nothing on main or in any open pull request;
- "local length" matches only Iwasawa-theoretic local lengths of modules, another notion;
- "simulation" and "quasi-inverse" match unrelated roadmaps.

The nearest objects are comparisons, never owners:
- Mathlib's `CategoryTheory.Functor.asEquivalence` is (2.5) for an ordinary functor, with no domain, no action on
  cuts and no Sym. The filing states that restriction itself as a comparison (C6).
- ContinuousRankLatticesAndFiltrations §13.2(c) (open pull request #6941) proves rd(graph f, graph g) = 2ρ(f − g)
  on the coordinate algebra of one finite-mass system. That is (2.3) for the endomorphisms of a single object in
  another setting, without the distance between arrows that are not parallel.
- AbelianCategoriesWithLength §4(b), (e) proves (1.1), (1.2), (1.4), (1.5) for charges on all cuts and (1.3) for
  lengths. This part owns the forms for local lengths (C4).

**No merge.** No open target or design plans these objects. Every neighbour that touches them cites this part by
item and restates none of it (Consumers):
- ProjectionValuedMeasuresOnRankedRingsPartII (#46053) takes (2.1)–(2.3) and adds, in its own §1, the estimates,
  continuity and completeness of the distance on arrows. The filing says this part has none of those.
- FunctorsOnRankUltraproductsPartIV (#47031) §5 completes the calculus of a local length on sums, subobjects,
  quotients and cells, citing (1.0), (1.1), (1.4)–(1.6).
- FunctorsOnRankUltraproductsPartII (#46329) (4.1) compares the inverse of an isomorphism of categories with (2.5).

**What this part owns.** Two layers, one per filed section, each named by its mathematics (C2):
- **Layer 1, local lengths along arrows, strict charges, lengths of products and transport (filed §1).** The two
  gap identities (1.1), (1.2) and what follows from them (1.3)–(1.5). The lattice rules with the locality each
  needs (1.6). Transfer to charges strict below a cut (1.7)–(1.9). Gaps and distances of products (1.10), (1.11).
  The pulled-back charge and the transport of rankedness, completeness and ProductLength (1.12), (1.13).
- **Layer 2, arrows, quasi-inverses, presentations under maps, and maps between displays (filed §2).** Groups of
  arrows (2.1). The distance on arrows (2.2), (2.3). Lifting transformations along a full and faithful map (2.4).
  The quasi-inverse (2.5). Structural arrows of sums and products under links and maps (2.6). Products of
  presentations under symmetric maps (2.7). Maps that relate two displays, and their uniqueness (2.8)–(2.11).
  G1 (2.12).

Filed §3 ("Use") states nothing. It names the collection's uses and belongs in the README's paragraph on consumers,
never on a *Needs:* line.

**Boundaries.** Owned elsewhere and imported by name and item, never restated:
- AbelianCategoriesWithLength: additive categories with cuts, families of cuts, images and preimages (§§1, 2),
  matrices, graphs and the formula for ker(f − g) (§3(a), (c), (f)), charges, lengths, rel and rd, ranked and complete
  lengths (§4).
- AbelianCategoriesWithLengthPartII: maps with a domain, PP maps, links, the conditions of §1(g) and transformations
  (§1). Wide additive subcategories, the extension theorem and uniqueness on all arrows (§2(a), (c), (d)). Local
  lengths, their strictness and completeness, and preservation of charges along maps (§4(a), (c)). Reflection,
  lifting and stability (§5(a)–(c)).
- AbelianCategoriesWithLengthPartIII: seeds, displays, strict displays, exact copies and simulations (§1(a), (b),
  §3(b)), and the existence of the map from a simulation (§3(f)).
- TensorAbelianEnvelopes: the tensor product, rectangle structures and the cross (§1(1.1), (1.6), (1.11), (1.13)),
  ProductLength and its single-object equalities (§4(4.1), (4.3)), Sym, Rect, StrictMul, monoidal transformations
  and links (§4(4.6)–(4.10)).
- TensorAbelianEnvelopesPartII: the inclusion of a class as a Sym map (1.2), composites (1.3), reassociation (1.7);
  identity and constructed transformations (3.1), (3.2); operations on transformations (3.6).
- TensorAbelianEnvelopesPartIII: presentations (1.1), pairs (2.1), images of presentations under maps (§3), τ and α
  (4.5), strict charges and loc(q) (5.3)–(5.5).
- TensorAbelianEnvelopesPartV: lift data and the lift along a full and faithful map (§5(5.1), (5.2)).
- ContinuousRankLatticesAndFiltrationsPartIII: the calculus of an isotone valuation (§§2.1, 2.2, 2.3(a), 3.1).
- Not in this part: estimates, continuity and completeness of the distance on arrows
  (ProjectionValuedMeasuresOnRankedRingsPartII §1); the local length on sums and cells (FunctorsOnRankUltraproductsPartIV
  §5); linear structures (Part VII); finite index sets (Part VIII).

### Conventions (binding on the design)

- **C1 (part-ii; ids frozen).** The roadmap is "TensorAbelianEnvelopes, Part VI: local lengths along arrows, transport
  of lengths, the distance on arrows, quasi-inverses of maps with a domain, and maps between displays".
  - The filed items are numbered k.n inside §k. Item k.n of the design is filed (k.n), in Layer k, with its clauses
    and letters unchanged: 1.13(a)–(c), the Remark under 2.10.
  - Eight board targets cite these numbers item by item (Consumers). New items take the next free number in their
    layer: G1 is 2.12. No filed item is renumbered.
  - The recalled items 1.0 and 2.8 and the name item 1.14 keep their ids, because consumers cite 1.0. Each is a short
    item that points to its owner (C4).
  - This follows the convention of the family's other briefs (Part I C2, Part II C1, Part III C1).
- **C2 (layers from the mathematics; no upward edge).**
  - Layer 2 uses Layer 1. 2.2 uses the distance on cuts (1.0, 1.6), and 2.3 uses 1.5. Layer 1 uses nothing of
    Layer 2.
  - Inside Layer 1:
    - 1.2 uses 1.1;
    - 1.4 and 1.5 use 1.1 and 1.3;
    - 1.7 and 1.8 use 1.3, 1.4 and 1.6 through loc(q);
    - 1.10 uses 1.6, and 1.11 uses 1.10;
    - 1.12 and 1.13 use only the suppliers.
  - **One forward reference.** The filed route of 1.3 uses two rules of 1.6: gap decreases in its second argument, and
    gap(U₀, V) ≤ gap(U, V) for U₀ ≤ U with U local. 1.6 uses none of 1.1–1.5, so there is no cycle. Default: 1.3's
    *Needs:* line cites ContinuousRankLatticesAndFiltrationsPartIII §2.1(e) and AbelianCategoriesWithLengthPartII
    §4(a) directly, and the one-line step gap(U₀, V) = gap(U₀, V ∩ U) goes in its route. Otherwise record 1.3 → 1.6 as
    a forward edge without a cycle.
  - Inside Layer 2:
    - 2.3 uses 2.2;
    - 2.5 uses 2.4 (for α);
    - 2.10 and 2.11 use 2.9;
    - 2.12 uses only Mathlib.
    The comparison of 2.5's Sym structure with Mathlib is the last clause of 2.12 (G1), so 2.5 never cites 2.12.
  - No layer or heading is named after the manuscript M3, its sections or a file of the library.
- **C3 (citing suppliers that are board targets).** AbelianCategoriesWithLength I–III and TensorAbelianEnvelopes I–III
  have briefs and open design jobs. TensorAbelianEnvelopesPartV is a claimed target. None has a roadmap on main or a
  content pull request, and none is in the merge order.
  - Translate the filed names:
    - "AbelianCategoriesWithLength Part I §n(x)" becomes "AbelianCategoriesWithLength §n(x)";
    - "… Part II §n(x)" becomes "AbelianCategoriesWithLengthPartII §n(x)", and "… Part III" likewise;
    - the filed "Part I" alone becomes "TensorAbelianEnvelopes", and "Part N" becomes "TensorAbelianEnvelopesPartN".
  - Cite them at their filed numbering. Every citation of this filing was checked against their filed texts and
    matches (Suppliers). Their designs may renumber:
    - AbelianCategoriesWithLengthPartII's brief maps filed §N(x) to L.N(x): 1.1 = §1, 3.2 = §2, 4.4 = §4, 2.5 = §5;
    - AbelianCategoriesWithLengthPartIII's brief does the same: 1.1 = §1, 3.3 = §3;
    - the family's Parts I–III keep filed (k.n) as item k.n.
    Re-check every citation when these designs land.
  - On *Needs:* lines and in Dependencies paragraphs, use the bare form that the section check accepts for
    board-only suppliers: "AbelianCategoriesWithLengthPartII 4.4(a)", "TensorAbelianEnvelopesPartV 5.2". Never
    write a roadmap name followed by a comma and a locator word ("…, Part II", "…, Theorem").
  - ContinuousRankLatticesAndFiltrationsPartIII is an open pull request (#7443, merge order 7). Cite it by section.
  - ArithmeticSystemsOnShiftedLattices exists nowhere: not on main, in a pull request, on the board or in the merge
    order (AbelianCategoriesWithLength brief, C2). Its mention in 1.6 ("valued lattice") stays prose, or is replaced by
    ContinuousRankLatticesAndFiltrationsPartIII, Conventions. It never goes on a *Needs:* line.
- **C4 (citation items; no restatement).**
  - **1.0** recalls AbelianCategoriesWithLengthPartII §4(a). It owns only the extension of the two formulas gap and d
    to all cuts.
  - **1.1–1.5.** For a charge on all cuts these are AbelianCategoriesWithLength §4(b)(i)–(iv); for a length, 1.3 is
    its §4(e). The design says so in each item and owns the local-length forms, with the locality each one asks.
  - **1.6** is ContinuousRankLatticesAndFiltrationsPartIII §§2.1(b)–(e), (h), 2.2(a), (b), (e), (f), 2.3(a), 3.1(a),
    (b). It applies to the lattice of local cuts that AbelianCategoriesWithLengthPartII §4(a) supplies. 1.6 owns the
    reduced-locality forms and the step from local to arbitrary cuts.
  - **1.13(b).** That U ↦ F(U) keeps gaps and d is AbelianCategoriesWithLengthPartII §4(c) (a length-preserving map
    preserves rel and rd). The bijection on cuts is its §5(b) for an embedding. 1.13(b) cites both and owns the
    transfer of completeness. 1.13(a) is the converse of the last clause of §4(c) there; compare its brief's G4.
  - **2.1** is a citation item when AbelianCategoriesWithLength's design takes the recommended Mathlib form (its C1):
    Hom(X, Y) is Mathlib's `X ⟶ Y` with the group of `CategoryTheory.Preadditive`, and End(X) carries Mathlib's
    `Ring (CategoryTheory.End X)` instance (Mathlib/CategoryTheory/Preadditive/Basic.lean). In the one-group form it
    is a theorem. Five targets cite it.
  - **2.8** recalls AbelianCategoriesWithLengthPartIII §1(a), (b), §3(b).
  - **2.10.**
    - Existence is AbelianCategoriesWithLengthPartIII §3(f), cited.
    - Uniqueness is AbelianCategoriesWithLengthPartII §2(d) applied to the wide additive subcategory of the arrows
      F(f). The design writes it as a corollary with that citation.
  - **2.5.** Q and β are TensorAbelianEnvelopesPartV 5.2 applied to the identity of D, with lift data along F. 2.5
    owns α, both triangle identities and the transfer clauses.
- **C5 (the setting is the suppliers').** The category with cuts and its formal setting are AbelianCategoriesWithLength's
  (its brief's C1). The tensor product is TensorAbelianEnvelopes (1.1). This part fixes nothing of its own.
  - **Maps with a domain** follow AbelianCategoriesWithLengthPartII's brief (C4). A map is an additive functor on the
    full subcategory Dom F; statements are on Dom F, and values outside it are a Lean encoding.
  - **The set of all arrows in 2.2.** In the recommended Mathlib form this is the type of objects of
    `CategoryTheory.Arrow C`. "Parallel" means equal source and target, and Hom(X, Y) embeds by `CategoryTheory.Arrow.mk`.
    In the one-group form it is AbelianCategoriesWithLength §1(d)'s type of all arrows. The summand ε of 2.2 is part
    of the definition, not an encoding.
  - **Cuts.** Statements about cuts of one object are written for cuts U ≤ M(X). Where the filing says "for ALL cuts"
    (1.0, 1.9, 1.10), it means families (AbelianCategoriesWithLength §1(d)), as filed.
- **C6 (Mathlib and Tau Ceti comparisons, written here; every name verified at the pin).**
  - **1.11:** multiplication of cuts is `ContinuousMul` for the monoid of TensorAbelianEnvelopes (1.6) and the
    pseudometric of rd.
  - **1.13(b):** `IsometryEquiv.completeSpace_iff`.
  - **2.2:** `Isometry`, `Topology.IsClosedEmbedding` and `IsClopen`, for Hom(X, Y) inside the arrows.
  - **2.4:**
    - the lift is `CategoryTheory.Functor.FullyFaithful.whiskeringRight`;
    - its monoidal clause holds at Mathlib's generality: combine that preimage with Tau Ceti's
      `CategoryTheory.NatTrans.IsMonoidal.of_whiskerRight` (whiskering with a faithful lax monoidal functor whose
      tensorators are epi, for instance a strong monoidal one);
    - so the general form is composable from the two libraries, and no addition is needed.
  - **2.5:**
    - `CategoryTheory.Functor.inv` and `CategoryTheory.Functor.asEquivalence`, for F restricted to the full
      subcategory `CategoryTheory.ObjectProperty.FullSubcategory` on Dom F, followed by `CategoryTheory.ObjectProperty.ι`;
    - `CategoryTheory.Functor.IsEquivalence`, whose three fields are faithful, full and essentially surjective;
    - the triangle identities `CategoryTheory.Equivalence.functor_unit_comp` and
      `CategoryTheory.Equivalence.unit_inverse_comp`;
    - for Sym, `CategoryTheory.Equivalence.inverseMonoidal`, with the `CategoryTheory.NatTrans.IsMonoidal`
      instances on `e.unit` and `e.counit` (Mathlib/CategoryTheory/Monoidal/NaturalTransformation.lean).
    - Mathlib has no braided structure on that inverse. G1 supplies it.
  - **2.6:** τ and α are Mathlib's `CategoryTheory.Limits.biprod.braiding` and `CategoryTheory.Limits.biprod.associator`,
    through TensorAbelianEnvelopesPartIII 4.5.
  - The README keeps the filed Compare paragraphs and cites these names. They are comparisons and never restate a
    Mathlib theorem.
- **C7 (the Checks are kept).** The filed Checks are part of the specification, written in the design's own words.
  All were re-verified (report):
  - 1.2 at f = 0;
  - the pairs (V, W) of vector spaces with local cuts (V′, 0), which show that 1.2 needs its hypothesis;
  - the same pairs with q = dim V − dim W, and the zero arrow from (0, k), for 1.7;
  - X₁ ⊗ Y = X₂ ⊗ Y for 1.10;
  - F identifying two objects, for 1.12;
  - F = 0, which shows that 1.13(a) needs reflection;
  - the zero length and the vector spaces k → k, for 2.2;
  - the identity with domain P, for 2.5;
  - the hypothesis on domains in 2.4;
  - G = F in 2.10.
- **C8 (M3 is compared only).** The manuscript M3 (key OAI26RHE) is cited by printed number and page, never as a
  route:
  - the opening sentence of §5.1, on coherence identifications (p. 488);
  - Definition 5.2 "Coherent arithmetic category" and the paragraph after it, on the path distance and contractions
    (p. 488);
  - the unnumbered passage "Transport on intervals" (p. 505);
  - the second paragraph after Definition 8.27 "Measurable labels and their laws", on the rank distance of
    endomorphisms (p. 841).
  The routes are the filed ones.
- **C9 (Source lines become declaration names).** The README cites the library by file and declaration, never by
  line. Each filed line range was checked to land on the declarations it names (report). Verified names:
  - LocLen/Basic.lean: `gap_map` (1.1), `gap_comap` (1.2), `gap_map_le`, `gap_comap_le`, `d1_map_le`, `d1_comap_le`
    (1.3), `local_map_iff`, `map_eq`, `gap_map_map` (1.4), `ker_add_im`, `exact`, `shortExact` (1.5), `gap_triangle`,
    `gap_sort` (1.6);
  - LocLen/ChargeGap.lean: `eq_of_eq` (1.8), `gap_of_le` … `d1_self` (1.9);
  - Length/ProductTopology.lean: `gap_mul_right_le`, `gap_mul_left_le`, `len_mul_le`, `gap_mul_mul_le`,
    `dist_mul_mul_le` (1.10), and the `ContinuousMul` instance (1.11);
  - Length/Pull.lean: `pullCharge`, `pullLength` (1.12);
  - Length/Reflect.lean: `reflect_ranked`, `fiberIsometry`, `reflect_complete`, `reflect_productLength` (1.13);
  - Cyl/Defs.lean: `cyl` (1.14);
  - Hom.lean (2.1); ArrMetric.lean: `par_of_dist_lt`, `lipschitz_graph`, `isOpen_on`, `isClosed_on`,
    `isClosedEmbedding_arr` (2.2); ArrCont.lean: `Arr.dist_eq` (2.3; this declaration exists, although the filing
    calls 2.3 "written here", having looked only at the files of this part);
  - Maps/TransLift.lean: `lift`, `IsIso.lift`, `Respects.lift`, `Pres.lift`, `Monoidal.lift` (2.4); Maps/Quasi.lean:
    `quasi`, `quasiTarget`, `quasiSource`, `arr_quasiSource`, `arr_quasiTarget`, `respects_quasiTarget`,
    `monoidal_quasiSource` (2.5);
  - Maps/Structural.lean (2.6); Slice/MapTensor.lean: `slice_one`, `slice_mul` (2.7);
  - Builder/Relates.lean: `Relates`, `Relates.ob_zero`, `Relates.strictAdd`, `Relates.embeds` (2.9, 2.11);
    Builder/Universal.lean: `Simulation.universal`, `Relates.unique_arr` (2.10).
- **C10 (homonyms; the README says each once).**
  - In the library, `Trans.Respects` means *carries cuts onto cuts*, η_X(F(U)) = G(U), and `Trans.Pres` means
    *respects cuts* (≤). The English of AbelianCategoriesWithLengthPartII §1(h) and TensorAbelianEnvelopesPartII (3.1)
    is the other way round. The README uses the English words. The Lean names of the roadmap avoid the library's.
  - gap is rel of AbelianCategoriesWithLength §4(a) and of ContinuousRankLatticesAndFiltrationsPartIII §2.1. d on
    cuts is rd (d₁ in some filings). d on arrows (2.2) is a different function. Write rd for the first, or say which
    is meant.
  - "Strict" has five senses:
    - a charge strict on a cut (TensorAbelianEnvelopesPartIII 5.3);
    - a strict local length (AbelianCategoriesWithLengthPartII §4(a));
    - the strict tensor product;
    - the strict forms of maps (AbelianCategoriesWithLengthPartII §1(g));
    - StrictMul.
    "Ranked" is the strict length.
  - "Cylinder" in 1.14 is the library's name for the cross U ◇ V of TensorAbelianEnvelopes (1.11): a sum. It is not
    the cylinders of TensorCompatibleDegreeExtensions or of M3 Definition 5.40.
  - "Seed", "display", "simulation" and "exact copy" are AbelianCategoriesWithLengthPartIII's words.
  - "Length" is a monotone real charge, not `CategoryTheory.length`.
  - Lean names of the roadmap avoid the library's: `LocLen`, `gap`, `d1`, `CompleteOn`, `loc`, `pullCharge`,
    `pullLength`, `cyl`, `Hom`, `quasi`, `LiftData`, `Relates`, `Display`, `Simulation`.
- **C11 (the acceptance test).**
  - `Suggested.lean` states, with `sorry`:
    - 1.1 and 1.2 for a local length;
    - the product bound for gap(U·V, W·Z) of 1.10;
    - the transfer of completeness in 1.13(b);
    - 2.2 (the distance defined by its formula; a pseudometric; a metric when ranked; d < 1 forces parallel);
    - 2.3;
    - 2.5 in Prop form: there exist Q, β and α with the stated properties;
    - the uniqueness of 2.10;
    - G1, against pinned Mathlib alone.
  - No sorry'd data, and no `set_option`.
  - It uses minimal definitions of a category with cuts, a local length, a tensor product with a rectangle structure,
    maps with a domain and displays. These must agree with the `Suggested.lean` files of AbelianCategoriesWithLength
    I–III and TensorAbelianEnvelopes I–III once those exist. Until then they are marked as minimal restatements.

## Final targets

C, D, E are small additive categories with cuts (AbelianCategoriesWithLength §1(a)), not assumed abelian. "Subobject"
means cut, and "for all cuts" means families of cuts. A class or structure (tensor product, rectangle structure,
ProductLength, Sym, Rect, StrictMul) is assumed only where named. Locators are the filed items (C1) and the library's
files (C9).

Every filed item is T1: the route written is complete from Mathlib, the cited suppliers and earlier items. The library
proves each by a closed term, except the items the filing writes here (2.3, the Remark of 2.10, and the comparisons in
2.4 and 2.5). 1.0, 1.14, 2.8 and 2.9 are definitions or names (C4).

1. **Gaps of a local length along an arrow (1.1–1.5; LocLen/Basic.lean).** Let ℓ be a local length
   (AbelianCategoriesWithLengthPartII §4(a)). Put gap(U, V) = ℓ(U) − ℓ(U ∩ V) and d(U, V) = gap(U, V) + gap(V, U), on
   all cuts (1.0). Let f : X → Y.
   - (1.1) For U ≤ M(X) local and any cut V: gap(f(U), V) = gap(U, f⁻¹(V)).
   - (1.2) For f⁻¹(U) local and any cut V: gap(f⁻¹(U), f⁻¹(V)) = gap(im f ∩ U, V). The hypothesis is on the preimage,
     and the Check of pairs of vector spaces shows it cannot be weakened to U local.
   - (1.3) Contractions under images and preimages, with the locality stated for each clause.
   - (1.4) For f mono, locality and ℓ pass along f, and gaps are kept.
   - (1.5) The rank–nullity rule ℓ(ker f) + ℓ(im f) = ℓ(M(X)) when M(X) is local, its forms for exact and short
     exact pairs, and the passage of locality and ℓ along monos, epis and isos.
2. **The lattice rules with their locality (1.6; LocLen/Basic.lean).** The local cuts form a lattice on which ℓ is an
   isotone valuation, positive when ℓ is strict. The rules of ContinuousRankLatticesAndFiltrationsPartIII hold for gap
   and d: §2.1(b)–(e), (h), §2.2(a), (b), (e), (f), §2.3(a) and §3.1(a), (b).
   - Each rule holds with less locality, exactly as filed:
     - the identities hold for all cuts;
     - gap(U, V) ≥ 0, the bound by ℓ(U), and monotony in the second argument need only U local;
     - ℓ(U) − ℓ(V) ≤ gap(U, V) needs only V local;
     - the triangle inequality and the rule of §2.1(h) need U and V local.
   - The step from local to arbitrary cuts is gap(U, V) = gap(U, V ∩ T) for every T ≥ U.
3. **Charges strict below a cut (1.7–1.9; LocLen/ChargeGap.lean).** Let q be a charge, not assumed monotone, strictly
   monotone on the cuts below a cut X (TensorAbelianEnvelopesPartIII 5.3).
   - (1.7) The rules of 1.6, the strict ones included, hold for gap_q and d_q with "local" replaced by "≤ X". So do the
     image rules of 1.3 and 1.4, and q ≥ 0 below X. The route is loc(q) (TensorAbelianEnvelopesPartIII 5.5). The
     preimage rules are not transferred, and the filed Check shows why.
   - (1.8) U ≤ V ≤ X with q(U) = q(V) gives U = V.
   - (1.9) The identities that need no strictness hold for every charge.
4. **Gaps and distances of products (1.10, 1.11; Length/ProductTopology.lean).** Let C have a tensor product, a
   rectangle structure and a length with ProductLength (TensorAbelianEnvelopes §4(4.1)).
   - (1.10) For all cuts U, V, W, Z:
     - gap(U·W, V·W) ≤ gap(U, V)·len W;
     - gap(U·V, U·W) ≤ len U·gap(V, W);
     - len(U·V) ≤ len U·len V;
     - gap(U·V, W·Z) ≤ gap(U, W)·len V + len W·gap(V, Z), and the same bound for d.
     For cuts of single objects the first two are TensorAbelianEnvelopes §4(4.3), as equalities. The filed Check
     shows that equality fails for general cuts.
   - (1.11) Multiplication of cuts is jointly continuous for rd (C6).
5. **Transport of charges and lengths along a total PP map (1.12, 1.13; Length/Pull.lean, Length/Reflect.lean).** Let
   F : C → D be a total PP map.
   - (1.12) For a charge q on D there is a charge F*q on C with (F*q)(U) = q(F(U)) for U ≤ M(X). On a general cut it
     is the sum over the traces; the filed Check shows that the single-cut formula fails there. If q is a length, so is
     F*q, and F preserves it.
   - (1.13) Let F preserve lengths.
     - (a) If F reflects cuts and D is ranked, C is ranked.
     - (b) If F is an embedding, U ↦ F(U) is an isometric bijection of the cuts of X onto those of F(X), and C is
       complete if D is (C4 for what is cited).
     - (c) With Sym and Rect, ProductLength passes from D to C. Reflection is not needed.
6. **Groups of arrows (2.1; Hom.lean).** Hom(X, Y) is an abelian group, composition is associative, unital and additive
   in each variable, and End(X) is a ring. A citation item in the Mathlib form (C4).
7. **The distance on arrows (2.2, 2.3; ArrMetric.lean, ArrCont.lean).** Let C have a length. For arbitrary arrows put
   d(f, g) = rd(Γ_f, Γ_g)/2 + ε(f, g), with ε = 0 for parallel arrows and 1 otherwise.
   - (2.2)
     - d is a pseudometric on all arrows, and a metric if C is ranked.
     - d(f, g) < 1 forces f and g parallel.
     - f ↦ Γ_f is 2-Lipschitz.
     - Each set of arrows X → Y is open and closed, and Hom(X, Y) embeds isometrically onto it as a closed embedding.
   - (2.3) For parallel f, g : X → Y, d(f, g) = len(im(f − g)). The route goes through AbelianCategoriesWithLength §2(d),
     §3(f), §4(b) and 1.5.
8. **Lifting transformations (2.4; Maps/TransLift.lean).** Let J : D → E be full and faithful, F, G : C → D maps, and
   F(X) ∈ Dom J for X ∈ Dom F. Every transformation η : J∘F → J∘G lifts uniquely to λ : F → G with J(λ_X) = η_X.
   - λ is an isomorphism if η is.
   - λ carries cuts onto cuts, or respects them, if η does (F, G, J PP, J reflecting cuts).
   - λ is monoidal if η is (Sym on F, G and J).
9. **The quasi-inverse (2.5, a headline of this part; Maps/Quasi.lean).** Let F : C → D be full, faithful and
   essentially surjective, with Dom F possibly a proper class of objects. There are:
   - a total map Q : D → C with values in Dom F;
   - an isomorphism β : F∘Q → id_D;
   - an isomorphism α : Q∘F → id_C over Dom F;
   such that F(α_X) = β_(F(X)) for X ∈ Dom F and Q(β_Y) = α_(Q(Y)) for every Y. Further:
   - If F is a PP embedding, Q is a PP embedding and α, β carry cuts onto cuts.
   - With Sym on F, Q has Sym and α, β are monoidal.
   - Q is full and faithful. It is essentially surjective if F is total, and then an equivalence when F is a total PP
     embedding.
   - With Rect on a PP embedding F, Q has Rect; F need not be total.
   - The Check (the identity with domain P) shows that α exists only over Dom F.
10. **Structural arrows and presentations under maps (2.6, 2.7; Maps/Structural.lean, Slice/MapTensor.lean).**
    - (2.6) τ and α of sums are transported along sums of links, and δ, δ′ along products and sums of links when F has
      Sym. In the strict form they are equalities: strictly additive F for τ and α, with StrictMul for δ and δ′.
    - (2.7) With Sym, the structure arrows of F form a pair F(s ⊗ t) → F(s) ⊗ F(t) (TensorAbelianEnvelopesPartIII
      2.1) when both are valid. With StrictMul, F⟨1⟩ = ⟨1⟩ and F(s ⊗ t) = F(s) ⊗ F(t), with no validity needed.
11. **Maps between displays of a seed (2.8–2.11; Builder/Relates.lean, Builder/Universal.lean).** H relates displays F
    and G of one seed (2.9) if H(F(A)) = G(A), H(F(f)) = G(f) and H(F(u)) = G(u), as equalities.
    - (2.10) Let F be a simulation. Existence of a relating total PP map H is recalled from
      AbelianCategoriesWithLengthPartIII §3(f). Two total PP maps that relate F to G agree on all arrows. The Remark
      (written here): they agree on objects and on cuts of single objects.
    - (2.11) If F(Z) = 0 = G(Z), then H(0) = 0. For a simulation F:
      - H is strictly additive if G is strict and H(0) = 0;
      - H is an embedding if G is an exact copy.

### The general statement beside the filed ones (principle 3)

- **G1, the inverse of a braided monoidal equivalence is braided (id 2.12; written here; T1).**
  - *Statement.* Let C and D be Mathlib braided monoidal categories, e : C ≌ D an equivalence, and e.functor
    `CategoryTheory.Functor.Braided`. Give e.inverse the monoidal structure `CategoryTheory.Equivalence.inverseMonoidal`.
    Then e.inverse is braided: μ_(Y,Z) ≫ e.inverse.map (β_(Y,Z)) = β_(e.inverse Y, e.inverse Z) ≫ μ_(Z,Y) for all
    Y, Z. Hence e is an equivalence of braided monoidal categories, with monoidal unit and counit (Mathlib's instances).
  - *Last clause (the comparison of 2.5).* For F with Sym, restricted to Dom F, Q's Sym structure from 2.5 is
    `inverseMonoidal` followed by the inclusion, read in the oplax direction of TensorAbelianEnvelopes §4(4.6). Its
    symmetry rule is the braided condition above.
  - *Why.* The filed 2.5 states that Q has Sym, which includes the symmetry rule c∘s = s∘F(c). It compares the
    monoidal part with Mathlib's `inverseMonoidal`. Mathlib has the monoidal inverse and its monoidal unit and counit,
    but no braided structure on the inverse of a braided equivalence:
    - Mathlib/CategoryTheory/Monoidal/Braided/Transport.lean treats only the transported structure;
    - Tau Ceti has nothing under any name (report).
    G1 is the symmetry clause of 2.5 at the library's generality: no cuts, no domain, no strictness.
  - *Route.*
    - Apply the faithful e.functor and compose with the isomorphism ε_(Z⊗Y) of the counit.
    - The counit is monoidal: e.functor.map μ_(Y,Z) ≫ ε_(Y⊗Z) = (μ^F)⁻¹ ≫ (ε_Y ⊗ ε_Z).
    - With naturality of ε, the left side becomes (μ^F)⁻¹ ≫ (ε_Y ⊗ ε_Z) ≫ β_(Y,Z).
    - e.functor is braided, so F(β) ≫ (μ^F)⁻¹ = (μ^F)⁻¹ ≫ β. With naturality of β, the right side becomes the same
      composite.
    - Cancel ε and use faithfulness.
  - *Acceptance test.* Stated in Prop form against pinned Mathlib alone (C11), so it needs no sorry'd data.

The monoidal clause of 2.4 has no general statement of its own: at Mathlib's generality it is composable from
`Functor.FullyFaithful.whiskeringRight` and Tau Ceti's `NatTrans.IsMonoidal.of_whiskerRight` (C6).

## Suppliers

Each cited supplier statement was read where it stands (report, "Supplier contracts"). The filing asks no supplier
for an addition, and none is needed.

- **TensorAbelianEnvelopes (Part I; base; board target #45601, design job #47178).** Its filed text has every item
  this filing cites, at the same number and with the stated content:
  - (1.1) the tensor product; (1.6) rectangle structures; (1.11) the cross U ◇ V; (1.13) δ and δ′;
  - (4.1) ProductLength; (4.3) gap and d scale by len W on cuts of single objects;
  - (4.6) Sym; (4.7) Rect, StrictMul; (4.8) monoidal transformations; (4.9) the monoid of links; (4.10) the
    consequences of StrictMul.
- **TensorAbelianEnvelopesPartII (`part-ii` brief on the board's main; design job #47189).** (1.2), (1.3), (1.7),
  (3.1), (3.2), (3.6), all matching. Its brief lists Part VI among its consumers with exactly these items.
- **TensorAbelianEnvelopesPartIII (`part-ii` brief on the board's main; design job #47197).** (1.1), (2.1), §3, (4.5), (5.3)–(5.5), all
  matching. Its brief lists Part VI's items 1.1, 2.1, 4.5 and 5.3–5.5.
- **TensorAbelianEnvelopesPartV (board target #45605, claimed; no brief).** §5(5.1) lift data and (5.2) the lift along
  a full and faithful map, with L total, PP, an embedding, Sym and Rect under the stated conditions. Read in the issue
  body, as data. 2.5 rests on it (C4, R2). Part V cites nothing of Part VI except in its "Use" paragraph, so there is
  no cycle.
- **AbelianCategoriesWithLength (design job #46901; brief `packages/AbelianCategoriesWithLength/target.md`).** §1(a)–(d);
  §2(d) (f(f⁻¹(V)) = im f ∩ V); §3(a), (c), (f) (matrices, graphs, ker(f − g) = (1, f)⁻¹(Γ_g)); §4(a)–(e), (g), (h)
  (charges, the rules (b)(i)–(v), charges from objects (c), lengths and rd (d), contractions (e), complete lengths
  (g), (h)). All match its filed text.
- **AbelianCategoriesWithLengthPartII (design job #46900).** §1(a), (b), (f)–(h); §2(a), (c), (d); §4(a) (local
  lengths, with "f⁻¹(U) local if U is and f is mono"), §4(c); §5(a)–(c). All match its filed text. Its §4(c) already
  has the isometry part of 1.13(b) (C4).
- **AbelianCategoriesWithLengthPartIII (design job #46934).** §1(a), (b); §3(b) (displays, strict displays, exact
  copies, simulations); §3(f) (the displayed arrows form a wide additive subcategory, and the map H exists). All match.
  Its brief lists Part VI among its consumers with §§1(a), (b), 3(f).
- **ContinuousRankLatticesAndFiltrationsPartIII (open pull request #7443; merge order 7).** §2.1(b)–(e), (h), §2.2(a),
  (b), (e), (f), §2.3(a), §3.1(a), (b). Verified at the pull request's head.
- **Mathlib (pinned; all verified).**
  - `IsometryEquiv.completeSpace_iff`, `Isometry`, `Topology.IsClosedEmbedding`, `IsClopen`, `ContinuousMul`.
  - `CategoryTheory.Arrow`, `CategoryTheory.Arrow.mk`, `CategoryTheory.Preadditive`.
  - `CategoryTheory.Functor.FullyFaithful.whiskeringRight`.
  - `CategoryTheory.Functor.inv`, `CategoryTheory.Functor.asEquivalence`, `CategoryTheory.Functor.IsEquivalence`,
    `CategoryTheory.Equivalence.functor_unit_comp`, `CategoryTheory.Equivalence.unit_inverse_comp`.
  - `CategoryTheory.ObjectProperty.FullSubcategory`, `CategoryTheory.ObjectProperty.ι`.
  - `CategoryTheory.Equivalence.inverseMonoidal`, `CategoryTheory.Equivalence.IsMonoidal`,
    `CategoryTheory.NatTrans.IsMonoidal` (instances for `e.unit`, `e.counit`), `CategoryTheory.Functor.Braided`.
  - `CategoryTheory.Limits.biprod.braiding`, `CategoryTheory.Limits.biprod.associator`.
- **Tau Ceti (pinned; verified).** `CategoryTheory.NatTrans.IsMonoidal.of_whiskerRight`
  (TauCeti/CategoryTheory/Monoidal/NaturalTransformation.lean), for the general form of 2.4's monoidal clause.
- **Comparisons only.** ContinuousRankLatticesAndFiltrations §13.2(c) (open pull request #6941), for 2.3.

## Consumers

Board targets that cite this part by item (issue bodies read as data; filed numbers, C1):
- **ProjectionValuedMeasuresOnRankedRingsPartII (#46053):** 2.1–2.3. Its §1 adds the estimates, continuity and
  completeness of the distance on arrows.
- **FunctorsOnRankUltraproductsPartII (#46329):** 2.1, 2.5. Its (4.1)(ii) compares the inverse of an isomorphism of
  categories with 2.5.
- **FunctorsOnRankUltraproductsPartIV (#47031):** 1.0, 1.1, 1.4–1.6. Its §5 completes the calculus of a local length.
- **PositivePrimitiveCategoriesOfDiagrams (#46074):** 1.12 (the length V ↦ len H(V)) and the argument of 2.11.
- **OppositeLengthCategories (#45683):** 2.1 (§2 in its sources).
- **RecordingOnMatchedPairs (#46392):** 2.1 (endomorphism rings); **RecordingOnMatchedPairsPartII (#46393):** 2.2,
  2.3 (rank distance of parallel arrows).
- **TensorAbelianEnvelopesPartVII (#45607):** 2.1.
- **End goal named by the filing:** RankAndOrderOfVanishing (open pull request), through the roadmaps on arithmetic
  categories with a degree.

## Sources

Every text below was read through the sources service. None is missing, and no references request was made.
`packages/TensorAbelianEnvelopesPartVI/sources.toml` records both keys, and `sources check` reports 0 problems.

- **OAI26lib.** OpenAI, the formal library of the openai/math repository at commit 25d68c0, folder
  lean/OAI/NumberTheory/BSD/RADCOM/Cat.
  - Apache-2.0, licence class author-page, certified. The same key as in the family's other packages.
  - Read as text and cited by file and declaration name (C9). Machine-written and unrefereed.
  - The key file is LocLen/Basic.lean. The other 19 files were read and none has a `sorry` or an axiom:
    - the 18 other files of the filed Source lines, lean/OAI/NumberTheory/HeckeWeil/AR/GapSum.lean among them;
    - ArrCont.lean, which holds `Arr.dist_eq` for 2.3.
  - Every filed line range lands on the declarations it names.
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math
  Release preprint, December 19, 2026 edition (M3).
  - The same repository and commit; author-page, certified. Printed pages equal page positions.
  - Compared only (C8): §5.1 opening and Definition 5.2 with the paragraph after it (p. 488); "Transport on intervals"
    (p. 505); the second paragraph after Definition 8.27 (p. 841).
- No book or paper is needed. The filed "written here" items each have a complete route from Mathlib, Tau Ceti, the
  cited suppliers and earlier items (report, "Check of the filed mathematics"):
  - 2.3, the Remark of 2.10, the comparisons in 2.4 and 2.5, and the Checks;
  - and G1.

## Risks

- **R1 (the bases are not designed).** None of the suppliers in this family has a design yet:
  - AbelianCategoriesWithLength I–III and TensorAbelianEnvelopes I–III have briefs and open design jobs;
  - TensorAbelianEnvelopesPartV is a claimed target with no brief.
  Their designs may renumber. This brief cites their filed numbers, and the design re-checks them (C3). Part VI must
  be placed after all seven and after ContinuousRankLatticesAndFiltrationsPartIII (position 7) in the merge order.
  None of the seven is in the merge order yet.
- **R2 (2.5 rests on Part V's lift).** Q, β and the transfer clauses of 2.5 come from TensorAbelianEnvelopesPartV 5.2.
  If Part V's design changes that theorem, 2.5's route follows it. For Q, β, α and the triangle identities on Dom F,
  the Mathlib route of C6 is a fallback: `Functor.asEquivalence` for F restricted to Dom F. The PP and Rect clauses
  still need Part V or 2.4.
- **R3 (Suggested.lean has no pinned base).** Neither library has categories with cuts, local lengths or maps with a
  domain. The acceptance test restates minimal definitions that must match the bases' acceptance tests (C11). G1 is
  the one headline stated against pinned Mathlib alone.
- **R4 (the formal setting is fixed elsewhere).** 2.1 is a citation item and the arrows of 2.2 are
  `CategoryTheory.Arrow C` only if AbelianCategoriesWithLength's design takes the Mathlib form (its C1). In the
  one-group form both become stated theorems on the type of all arrows (C4, C5).
- **R5 (restating suppliers).** These items lie on top of supplier statements:
  - 1.1–1.5 on AbelianCategoriesWithLength §4(b), (e);
  - 1.6 on ContinuousRankLatticesAndFiltrationsPartIII;
  - 1.13(b) on AbelianCategoriesWithLengthPartII §4(c), §5(b);
  - 2.1 on Mathlib's `Preadditive`;
  - 2.10 on AbelianCategoriesWithLengthPartIII §3(f) and AbelianCategoriesWithLengthPartII §2(d).
  Writing them in full would plan those twice. C4 fixes what this part owns.
- **R6 (homonyms).** The library's `Respects`/`Pres` swap, gap against rel, d on cuts against d on arrows, five senses
  of "strict", and "cylinder" (C10).
- **R7 (sources).** The library and M3 are machine-written and unrefereed. No statement rests on them: each has its own
  route, and they are cited as locators and for comparison. Both are legally readable on the authors' repository
  (Apache-2.0).
