Verdict: design
Name: PlacesAndFreshTilts
Base: none
Owner: none

# Places and fresh tilts, Part I: places of a strict coherent arithmetic category, shifts, steps, killed and local objects, reductions, coprime places, subdivision and windows

## Scope

This is a new roadmap. It is Part I of a five-part family:
- Part II (#45871, available, no file yet): specialization of generic cuts at a place, lattices between shifts of a
  bundle, the invariant J, and the loss of degree along a map bounding its defects summed over coprime places;
- Parts III–V (flags on sheets and tensor flags; pressures, tilts, strong maps, flag lattices and freshness; slope
  segments, bins, pressures and pinning) are named in the filed Scope but are not filed on the board.

By the board's convention for families, the later parts become PlacesAndFreshTiltsPartII, …, PartV on this base. The
filed text (`packages/PlacesAndFreshTilts/filed.md`) is the specification, and the design reads all of it. The report
(`reports/TARGET-PlacesAndFreshTilts.md`) records the searches, the check of the locators and the check of the routes.

**Why `design`.** Nothing on main, in an open roadmap pull request, in a board package or in either pinned library
states any of the following (report, "Searches"):
- a place of a coherent arithmetic category: a weight n > 0, lines 1[t] for real t with 1[0] = 1,
  1[s + t] = 1[s] ⊗ 1[t], d(1[t]) = n·t and 1[s] lying below 1[t] for s ≤ t, with a specialization datum;
- shifts A[t] = 1[t] ⊗ A as automorphisms preserving rank, the generic fibre and the strict structure;
- steps, powers, objects killed at a width and local objects;
- reductions red_h(A) = band(1[−h], 1) ⊗ A, the subdivision sequence and windows A[l, u];
- coprime places and their Chinese remainder rule.

"coherent arithmetic categor", "coprime places", "killed at width", "red_h(" and "strict coherent" (in this sense) have
no match on main or at any open head. The family it rests on (AbelianCategoriesWithLength, TensorAbelianEnvelopes,
CoherentArithmeticCategories) exists only as board designs, and each of their triage briefs names this part as a
consumer, never as something they own. This part is not a Part II of CoherentArithmeticCategories: a place is new
structure on a strict coherent arithmetic category, the filing opens its own family with it, and
CoherentArithmeticCategories has its own five parts.

**No merge.** I compared the target with every open target and design on the board by mathematical object, reading
issue bodies as data (report, "Board"). None plans the same theory:
- **PlacesAndFreshTiltsPartII** (#45871) is the next part of this family. It lists "Part I: places with their
  operations (§§1–6) and the definitions of §7" as owned elsewhere. It cites this part's filed items about 50 times and
  restates none.
- **LocalEvaluationStates** (#47443) is a consumer. It represents d/n on the local objects at a place by a measure on
  local states. It cites this part's §1(1.1), (1.3)–(1.5), §2(2.1), (2.3)–(2.5), §3(3.1)–(3.4), §5(5.3), §7(7.7),
  (7.8). Its own §5 treats flatness of killed objects, which this part's §6 Compare marks as not restated.
- **CoherentArithmeticCategories I–III, TensorAbelianEnvelopes I, III, V, AbelianCategoriesWithLength I, II**
  (designs #47273, #47258, #47293, #47178, #47197, #47225, #46901, #46900) are suppliers. Their briefs list this part
  as a consumer.
- **LatticeSystemsWithRealScalingAndPlaces** (#7030, in the merge order) has a real flow shift_s on a lattice and
  "places" (its 12.2). **LatticeSystemsAtAPlaceAndIntegralStructures** (#7650, in the merge order) has "windows" (its
  Layer 2) and a ℤ-action π^s. Both share words, not objects. Their places are realisations of continuous rank lattices
  in closed systems of measured submodule systems, and their windows divide a lattice of a strict calculus by a power
  of π. Neither has a tensor category with cuts, lines, bundles or a degree.
- **TensorCompatibleDegreeExtensions** (#46285, #46373), **OppositeLengthCategories** (#47240),
  **SlopeLawsAndMaximisers**, **FunctorsOnRankUltraproducts** and **RecordingOnMatchedPairs** define no place and cite
  no item of this part.

**What this part owns.** Seven layers, one per filed section, each named by its mathematics. The order is forced:
- §2 needs §1 ((1.3), (1.5));
- §3 needs (2.1)–(2.4);
- §4 needs (2.3)–(2.5), (3.1), (3.2), (3.4);
- §5 needs §3;
- §6 needs (3.2)–(3.7) and (5.1)–(5.3);
- §7 uses only the definitions (1.1), (1.2), so it may stand last.

The layers:
- **Layer 1, places, shifts and twists (filed §1).** The place (1.1) and the basic place; the operations (1.2)(a)–(f):
  shift, steps, incoming and outgoing arrows, powers, killed and local objects, coprimality, the tape, reductions,
  down, up and windows. Shifts are an automorphism of C on objects, arrows and cuts, a total PP map and an equivalence
  (1.3). Rank and degree after a twist (1.4). [S] twists keep η, integral maps, lifts, "lies below", roofs, centrality,
  apartness, and commute across two places (1.5). [S] the shift is strictly additive, strict on subobjects and
  quotients, with StrictTag (1.6).
- **Layer 2, steps, killed objects and local objects (filed §2).** Naturality of steps and their behaviour under shifts
  and tensor products (2.1). Composition and the order of the lines (2.2). Powers (2.3). Killed objects, with closure
  rules and widths adding in extensions (2.4). The local objects form a Serre class in Mathlib's sense, with the
  filed clauses (2.5).
- **Layer 3, reductions (filed §3).** The tape (3.1). red_h(A) = A/power_h(A) as an equality, with degree n·h·r(A) for
  bundles and roofs (3.2). Reduction of arrows, right exactness, exactness on short exact pairs ending in a bundle
  (3.3). Tensor products and shifts (3.4). Iterated reductions red_h ∘ red_k = red_min(h,k) (3.5). Tags (3.6). Live
  objects and sums (3.7).
- **Layer 4, coprime places (filed §4).** The Chinese remainder rule for two coprime places (4.1). Consequences (4.2):
  symmetry, vanishing of objects local at both places, isomorphisms, the converse, and "one pair of positive widths
  suffices". It adds 4.3 (G1 below).
- **Layer 5, comparison of reductions of different widths (filed §5).** down (5.1). Existence and uniqueness of the
  shift-in arrow up (5.2). The subdivision sequence 0 → red_h(A)[h − k] → red_k(A) → red_(k−h)(A) → 0 for bundles, and
  composition of up (5.3).
- **Layer 6, windows (filed §6).** Windows as shifted reductions, and as bands A[u]/A[l] for bundles (6.1). Windows of
  arrows, sums, tags, products and shifts (6.2). winDown and winUp, with the short exact sequence
  0 → A[i, j] → A[i, k] → A[j, k] → 0 for bundles and the composite rules (6.3).
- **Layer 7, lattices, valuations, the invariant J, extended places and maps of places (filed §7; definitions only).**
  Bound and Lat (7.1), modif and modifCut (7.2), latticeOf and latticeCut (7.3), val (7.4), J (7.5), Extended (7.6),
  Dom (7.7), and maps that respect places and specialization (7.8). Nothing is proved about them here; Part II develops
  them.

**Boundaries.** Imported by name and section, never restated:
- **AbelianCategoriesWithLength** (#46901): categories with cuts, mono, epi, exact and short exact (§1(b)); matrices,
  boxes, graphs, factorisation and the abelian case (§3(a)–(d), (g)); the kernel–image rule of a charge (§4(b)(i)).
- **AbelianCategoriesWithLengthPartII** (#46900): total maps, PP maps, and faithful, full and essentially surjective
  maps (filed §1(a), (b), (g)).
- **TensorAbelianEnvelopes** (#47178): the tensor product (1.1), RightExact (1.4), rectangles (1.6), the
  distributivity arrows (1.13), the interchange rules (1.14), distributivity (2.1), first rules for rectangles (2.2),
  exactness (3.3), and StrictTag (4.7).
- **TensorAbelianEnvelopesPartIII** (#47197): flat cylinders (4.3), central objects (5.7), the flat quotient lemma
  (5.10).
- **TensorAbelianEnvelopesPartV** (#47225): zero objects (1.3).
- **CoherentArithmeticCategories** (#47273): coherent structures (1.1), strictness with roofs (1.9), maps (1.13),
  torsion, degree, equal generic image, generic isomorphisms, bundles (2.2)–(2.6), and EnoughFlat (2.11).
- **CoherentArithmeticCategoriesPartII** (#47258): integral maps (2.1), the order "lies below" (2.3)(a), (b), forcing
  (5.2)(a), (b).
- **CoherentArithmeticCategoriesPartIII** (#47293): tensor products of integral maps (3.5)(a); lines: rank and degree
  (5.1)(a), (b), centrality (5.2)(a)–(c), and the strictness of tensoring by a line (5.3)(a)–(f).
- **Not in this part, as filed.** Everything about the §7 definitions (Part II). M3's statements that every object
  killed by t is a quotient of a reduction of a bundle, and that tensoring with a window of width t is exact on objects
  killed by t and multiplies length by the rank, are not restated (§6 Compare); LocalEvaluationStates §5 treats
  flatness of killed objects. Places on a non-strict coherent arithmetic category (M3's symmetric monoidal diagram up
  to isomorphism) are not treated (N3).

### Constraints for the design

- **C1, the formal setting is the family's.**
  - The category, its cuts and its total operations are AbelianCategoriesWithLength's (that brief's C1); "strict" and
    the strict structure are CoherentArithmeticCategories' (its C1).
  - The equalities of (1.3)–(1.6), (2.1), (3.2), (3.4)–(3.7), (5.1)–(5.3), (6.1)–(6.3) are equalities of objects and
    arrows, never isomorphisms. Examples: A[s][t] = A[s + t], red_h(A) = A/power_h(A), red_h(red_k(A)) =
    red_min(h,k)(A), A[l, u] = band(A[l], A[u]). Part II and LocalEvaluationStates rewrite along them. Say this once in
    the Conventions, as the filed (1.5) does.
  - "= 0" for objects is read as in CoherentArithmeticCategories (StrictZero on strict C).
- **C2, the ids are the filed item numbers.**
  - Filed (n.m) becomes item n.m of Layer n, with its letters unchanged: (1.2)(a)–(f).
  - PlacesAndFreshTiltsPartII and LocalEvaluationStates cite this part as "Part I §n(n.m)" (Consumers). No filed item
    is renumbered.
  - The new item is 4.3, the next free number in Layer 4 (G1).
- **C3, citing the suppliers.** All eight suppliers are board-only. None is on main, in an open pull request or in the
  merge order.
  - Translate the filed forms as the CoherentArithmeticCategories brief does (its C4):
    - "AbelianCategoriesWithLength Part I §n(x)" becomes AbelianCategoriesWithLength §n(x);
    - "AbelianCategoriesWithLength Part II §1(x)" becomes AbelianCategoriesWithLengthPartII at the id its design gives
      filed §1 (that brief recommends 1.1);
    - "TensorAbelianEnvelopes Part I/III/V §n(n.m)" becomes TensorAbelianEnvelopes, TensorAbelianEnvelopesPartIII or
      TensorAbelianEnvelopesPartV n.m;
    - "CoherentArithmeticCategories Part I/II/III §n(n.m)(x)" becomes CoherentArithmeticCategories,
      CoherentArithmeticCategoriesPartII or CoherentArithmeticCategoriesPartIII n.m(x).
  - While a supplier is board-only, follow the board's convention for such suppliers when the design is written
    (current practice: the supplier named off the needs lines, the exact ids in the layer's Dependencies paragraph).
    Prose keeps §.
  - Re-check every id against the suppliers' designs. Two of their consumer lists are narrower than this filing:
    AbelianCategoriesWithLengthPartII's brief lists §1(a), (g) (this filing also uses §1(b), PP maps), and
    TensorAbelianEnvelopes' brief lists §§1–3 (this filing also uses (4.7), StrictTag). Every cited item exists in the
    suppliers' filed texts with the content used here (report, "Supplier contracts").
- **C4, forward pointers stay prose.**
  - (1.2)(e) defines up(h, k, A) as a chosen arrow and says it exists by (5.2). The definition is a choice "if there is
    one" (C6). Its needs line does not cite (5.2); (5.2) proves existence and uniqueness and identifies up with that
    arrow.
  - Every mention of Part II is forward and stays prose: the Scope's list of Part II headlines (Part II §1(1.3),
    (1.4), §2(2.1), §3(3.3), (3.5), (3.6), §4(4.6), (4.7)), the remark in (7.5) that Part II §3(3.3) makes J
    well defined, and the Check of §7 on M3 Definitions 5.19, 5.25 and Lemma 5.24.
- **C5, the status is worded truthfully.**
  - OAI26lib is read as text and never built. The twelve files of C03/Loc (Defs, Shift, Twist, Strict, Step, Killed,
    Reduction, Red, RedPlus, Coprime, Subdivision, Window) were read at commit 25d68c0. Every filed Source range lands
    on the declarations it names, and none of the files has `sorry`, `admit`, an axiom or `native_decide`. The import
    closure (C03/Coh and below) was not traced.
  - So the README says "proved in the files the Source lines name" and names the exceptions written here: the first
    sentence of (2.5), 4.3, the Checks and the comparisons.
  - The README cites files and declaration names, not line ranges, with OAI26lib names unbackticked (for example
    Killed.lean (local_shortExact), Subdivision.lean (shortExact_up_down), Window.lean (shortExact_winUp_winDown)).
- **C6, chosen data.**
  - up (1.2)(e) and J (7.5) are defined by choice in the library (Defs.lean, up and J use a choice operator). The
    README defines them as choices.
  - `Suggested.lean` defines neither by `Classical.choose`, `.choose` or `Classical.epsilon`. The gate refuses a
    definition that chooses its datum. A statement that needs up is stated on its defining property, as (5.2) does. No
    acceptance statement needs J.
- **C7, words and names.**
  - A "place" is (1.1): not a place of a number field, not LatticeSystemsWithRealScalingAndPlaces' place (its 12.2),
    and not the places of InterpolationAtRetainedPlaces. A "window" is (1.2)(f), not the windows of
    LatticeSystemsAtAPlaceAndIntegralStructures (its Layer 2).
  - "Lattice" in (7.1) names bundles between two shifts, not a lattice of order theory. "Valuation" in (7.4) is a
    number attached to two objects, not a valuation of a ring. "Killed at width h" is unrelated to the Tau Ceti library's
    `CategoryTheory.ObjectProperty.isKilledBy` (a natural number), which is a comparison only. Say each once.
  - "Strict" keeps the senses listed in CoherentArithmeticCategories' brief (its C6); [S] marks items for strict W.
  - Lean declarations avoid the library's names (`Place`, `Killed`, `Local`, `Coprime`, `Bound`, `Lat`, `Extended`,
    `Dom`, `Places`, `SpecPlaces`) and live in the roadmap's namespace. The README may use the filed words.
- **C8, the acceptance test.** The filing gives Part I no headline ("the headlines of Parts I and II are in Part II").
  `Suggested.lean` states, with `sorry`, no sorry'd data and no `set_option`, the closing theorems of the layers:
  - (1.3): the shift by −t is a two-sided inverse of the shift by t on objects, arrows and cuts, as equalities;
  - (2.5): the local objects form a Serre class (Mathlib `CategoryTheory.ObjectProperty.IsSerreClass`), and the middle
    term of a short exact pair is local exactly when both outer terms are;
  - (4.1), the first and last rules of (4.2), and 4.3;
  - (5.3) and (6.3): the two short exact sequences for bundles.

  The place (1.1) is a structure with no chosen datum. These statements need the strict coherent arithmetic category
  of CoherentArithmeticCategories (1.9). That is imported from, or restated with identical bodies as, its
  `Suggested.lean` once one exists in a pull request (the family's C8: do not invent a second form). If none exists
  when the design is written, `Suggested.lean` states no theorem, carries one light Mathlib import (for example
  `Mathlib.CategoryTheory.Abelian.SerreClass.Basic`) and a docstring naming these targets, and the design records that
  it will state them once CoherentArithmeticCategories lands.
- **C9, the Checks and comparisons stay prose.** The filed Checks are part of the specification and are written in the
  design's own words: the weight from d(1[1]); A[0] = A; torsion degree under shifts; width 0 and negative widths; a
  nonzero bundle is never local; red_(−1)(red_1(A)) = red_1(A) against red_0(red_1(A)) = 0; a place with itself;
  degrees adding in the subdivision and window sequences; A[l, l] = 0. The comparisons with Mathlib and Tau Ceti are
  checked (report, "Libraries") and stay comparisons: `CategoryTheory.MonoidalCategory.tensorRightEquivalenceOfIso`
  (1.3); `CategoryTheory.ObjectProperty.isKilledBy`, `isBoundedTorsion`, `isKilledBy_mul_of_exact` (2.5);
  `Submodule.sup_smul`, `Submodule.top_smul`, `Submodule.smul_le_right`, `Ideal.quotientInfEquivQuotientProd` (4.1);
  `Ideal.sup_iInf_eq_top`, `Ideal.quotientInfRingEquivPiQuotient` (4.3).
- **C10, M3 is compared, never a route.** OAI26RHE (M3) is cited by printed number and page: Definition 5.17 and the
  paragraph after it (p. 494); Definition 5.18 and the paragraph after it (pp. 494–495); Definition 5.20 (p. 495);
  Definition 5.23 and the paragraph after it (p. 496). The filed comparisons against these were checked and are
  accurate (report, "Sources").

### Notes for the design

- **N1, a Mathlib shift (optional).** If the family's category is a Mathlib category (AbelianCategoriesWithLength's
  recommended C1), the shifts of a place give C a shift by the additive group ℝ in Mathlib's sense
  (`CategoryTheory.HasShift`), with additive shift functors. This is M3's "a shift is an exact equivalence with inverse
  the opposite shift". It may be added beside (1.3) as a comparison or a new clause. It is not required.
- **N2, coprime places have different lines (optional).** Coprimality depends only on the lines. The route of
  "v ≠ w" in (4.2) gives more: if v, w are coprime then 1_v[t] ≠ 1_w[t] for every t ≠ 0. If the lines agree at some
  t ≠ 0, they agree at −t (lines are central and 1[t] ⊗ 1[−t] = 1), the powers agree at width |t|, and their sum is not
  [1] (Check of §4). The design may state this as a further clause of (4.2).
- **N3, non-strict categories.** M3's place is a symmetric monoidal diagram up to isomorphism on any coherent
  arithmetic category. Through CoherentArithmeticCategories (3.3) every coherent arithmetic category is equivalent to a
  strict one, but transporting a place along that equivalence is planned nowhere and is not needed by any consumer. It
  stays prose.

## Final targets

W is a strict coherent arithmetic category (CoherentArithmeticCategories (1.9)) with category C, generic fibre η to G,
rank r and degree d. v and w are places of W, n is the weight of v, and h, k, l, u, s, t are real. Locators are the
filed item numbers (C2) and the files of OAI26lib under lean/OAI/NumberTheory/BSD/RADCOM/C03/Loc. Every filed item is
T1: the route written is complete from Mathlib, the cited supplier sections and earlier items.

1. **Places and their operations (filed (1.1), (1.2); Defs.lean, Place, basic, shift, step, incoming, outgoing, power,
   Killed, Local, Coprime, tape, red, reduce, down, up, win, winProj, winSpec, winDown, winUp).** Definitions as
   filed. A place is a weight n > 0, lines 1[t] with 1[0] = 1, 1[s + t] = 1[s] ⊗ 1[t], 1[s] below 1[t] for s ≤ t and
   d(1[t]) = n·t, and a specialization datum spec that equals [tape_h]·sat_A(X) for h ≥ 0 and X rational for A. The
   basic place fixes spec by that formula. up is a choice (C6).
2. **Shifts are an automorphism (filed (1.3)–(1.6); Shift.lean, Twist.lean, Strict.lean).**
   - A[s][t] = A[s + t], A[0] = A, A[t][−t] = A, (A ⊗ B)[t] = A[t] ⊗ B, and the same for arrows and cuts.
   - U ↦ U[t] is an order isomorphism of cuts, commuting with 0, +, ∩, images, inverse images, kernels and images.
   - f[t] is mono, epi or iso exactly when f is, and exactness is kept and reflected. The shift is a total PP map and
     an equivalence with inverse the shift by −t, and 0[t] = 0.
   - r(A[t]) = r(A), d(A[t]) = d(A) + n·t·r(A), and d(U[t]) = d(U) + n·t·len η(U).
   - [S] the shift keeps η, integral maps, lifts, "lies below" with incl, roofs, centrality and apartness. It commutes
     with shifts at a second place, and it is strictly additive, strict on subobjects and quotients, with StrictTag
     (the equalities of (1.6)).
3. **Killed and local objects (filed (2.1)–(2.5); Step.lean, Killed.lean).** [S]
   - Steps are natural and compose for s ≤ t ≤ u. 1[s] lies below 1[t] if and only if s ≤ t.
   - Powers are antitone in the width and additive: power_(h+k)(A) = power_h(1)·power_k(A) for h, k ≥ 0.
   - The objects killed at h ≥ 0 contain 0. They are torsion and closed under subobjects, quotients, tags, tensor
     products with any object, finite sums and shifts. In an exact pair with outer terms killed at h and k, the middle
     term is killed at h + k.
   - (2.5): the local objects form a Serre class of C in Mathlib's sense (written here). The middle term of a short
     exact pair is local exactly when both outer terms are.
4. **Reductions (filed (3.1)–(3.7); Reduction.lean, Red.lean, RedPlus.lean, Strict.lean).** [S]
   - tape_h = 1/power_h(1) has degree n·h for h ≥ 0, and red_h(A) = A/power_h(A) with reduce_h(A) its projection, as
     equalities. For a bundle A and h ≥ 0, (incoming_h(A), reduce_h(A)) is short exact, d(red_h(A)) = n·h·r(A) and
     red_h(A) = band(A[−h], A).
   - red_h is right exact, and exact on short exact pairs whose last term is a bundle.
   - red_h(A ⊗ B) = red_h(A) ⊗ B = A ⊗ red_h(B). For h, k ≥ 0, red_h(red_k(A)) = red_min(h,k)(A). Reductions commute
     with tags, and with sums of live objects.
5. **Coprime places (filed (4.1), (4.2); Coprime.lean, crt, sup, eq_zero, iso_incoming, coprime_of_disjoint,
   coprime_of_pos).** [S] Let v, w be coprime and h, k ≥ 0.
   - (4.1): for U ≤ [A], (U ∩ ker reduce_v,h(A)) + (U ∩ ker reduce_w,k(A)) = U, and
     power_v,h(A) + power_w,k(A) = [A].
   - (4.2): an object local at v and at w is 0, and conversely this property implies coprimality. Steps at v are
     isomorphisms on objects local at w. No place is coprime to itself. Coprimality follows from
     power_v,h(1) + power_w,k(1) = [1] for one pair h, k > 0.
6. **The Chinese remainder theorem for finitely many places (new item 4.3, G1; written here).** [S] Let s be a finite
   set, (v_i)_(i∈s) places that are pairwise coprime (v_i, v_j coprime for i ≠ j), h_i ≥ 0, and A an object. Write
   P_i = power_(v_i,h_i)(A).
   - (a) For each i ∈ s, P_i + ⋂_(j∈s, j≠i) P_j = [A].
   - (b) The arrow ρ : A → ⊞_(i∈s) red_(v_i,h_i)(A) with components reduce_(v_i,h_i)(A) is epi, with
     ker ρ = ⋂_(i∈s) P_i. So the arrow A/⋂_i P_i → ⊞_i red_(v_i,h_i)(A) through which ρ factors is iso.
   - Generality: for s = {v, w}, (a) is the last clause of (4.1), and (b) is the isomorphism of quotients that the filed
     (4.1) says it does not state. M3 uses the epimorphism of (b) in the proof of Lemma 5.24 (p. 496): for finitely many
     coprime places, an object maps onto the sum of its reductions.
   - Route. (a) Put Q_j = power_(v_j,h_j)(1). Then Q_i + Q_j = [1] for j ≠ i. Expanding ∏_(j≠i) (Q_i + Q_j) by
     distributivity (TensorAbelianEnvelopes 1.6) uses Q_i·X ≤ Q_i and X·Q_i ≤ Q_i ((2.3); cuts of the central unit
     commute, TensorAbelianEnvelopesPartIII 5.7), so [1] ≤ Q_i + ∏_(j≠i) Q_j. Since ∏_(j≠i) Q_j ≤ Q_j for each j,
     multiplying by [A] gives (a) by (2.3). (b) Induct on s, with ρ = (ρ′, reduce_(v_i,h_i)(A)). Because
     ker ρ′ = ⋂_(j≠i) P_j and ker reduce = P_i (3.2), (a) gives ρ′(P_i) = [target of ρ′] and
     reduce(⋂_(j≠i) P_j) = [red_(v_i,h_i)(A)]. So im ρ contains both boxes and is everything (AbelianCategoriesWithLength
     §3(a), (b)). The kernel of a pair is the meet of the kernels. The iso follows by factorisation through
     π_(⋂ P_i) (AbelianCategoriesWithLength §3(d)).
   - Compare: Mathlib's `Ideal.sup_iInf_eq_top` (the ideal form of (a)) and `Ideal.quotientInfRingEquivPiQuotient`.
   - It is a leaf: Part II's (4.6) takes its own route through its (4.4) and the filed (4.1).
7. **The subdivision sequence (filed (5.1)–(5.3); Subdivision.lean, down, up_down, exact_up_down, shortExact_up_down,
   up_up).** [S]
   - down(k, h, A) : red_k(A) → red_h(A) is epi for 0 ≤ h ≤ k.
   - For all h, k there is exactly one arrow up(h, k, A) : red_h(A)[h − k] → red_k(A) with
     up ∘ reduce_h(A)[h − k] = reduce_k(A) ∘ incoming_(k−h)(A).
   - For 0 ≤ h ≤ k, (up(h, k, A), down(k, k − h, A)) is exact. For a bundle A it is short exact:
     0 → red_h(A)[h − k] → red_k(A) → red_(k−h)(A) → 0.
   - up composes for h ≤ k ≤ l.
8. **Windows (filed (6.1)–(6.3); Window.lean, shortExact_winUp_winDown and the composite rules).** [S]
   - A[l, u] = red_(u−l)(A)[u] = A[u]/im step(l, u, A), as equalities. For a bundle A and l ≤ u it is band(A[l], A[u])
     of degree n·(u − l)·r(A).
   - Windows keep arrows, sums of live objects, tags, products and shifts.
   - For a bundle A and i ≤ j ≤ k, 0 → A[i, j] → A[i, k] → A[j, k] → 0 is short exact, with the composite rules of
     winDown and winUp.
9. **Definitions for Part II (filed (7.1)–(7.8); Defs.lean, Bound, Lat, modif, modifCut, latticeOf, latticeCut, val,
   J, Extended, Dom, Map.Places, Map.SpecPlaces).** Definitions as filed. J is a choice (C6). Extended is a condition,
   not a field of the place. Dom(A, X) is Host A X together with "v extended or X rational for A" (Host A X:
   A is a bundle and X ≤ [η(A)], CoherentArithmeticCategories (1.5)).

## Suppliers

All are board designs (blocked), with filed texts on the board. None is on main, in an open roadmap pull request or in
`merge-order/ORDER.txt`. All of them must precede this part.

- **AbelianCategoriesWithLength** (#46901): §1(b); §3(a) (pairs and copairs), (b) (boxes), (c) (graphs),
  (d) (factorisation through a mono or an epi), (g) (the abelian case); §4(b)(i).
- **AbelianCategoriesWithLengthPartII** (#46900): filed §1(a) (total maps), (b) (PP maps), (g) (faithful, full,
  essentially surjective).
- **TensorAbelianEnvelopes** (#47178): (1.1), (1.4), (1.6), (1.13), (1.14), (2.1), (2.2), (3.3), (4.7).
- **TensorAbelianEnvelopesPartIII** (#47197): (4.3), (5.7), (5.10).
- **TensorAbelianEnvelopesPartV** (#47225): (1.3).
- **CoherentArithmeticCategories** (#47273): (1.1), (1.5) (Host, Reg), (1.6) ("lies below", incl), (1.9), (1.11)
  (bands), (1.13); (2.2)–(2.6), (2.11).
- **CoherentArithmeticCategoriesPartII** (#47258): (2.1), (2.3)(a), (b), (5.2)(a), (b).
- **CoherentArithmeticCategoriesPartIII** (#47293): (3.5)(a); (5.1)(a), (b); (5.2)(a)–(c); (5.3)(a)–(f).
- **Mathlib** (pinned): `CategoryTheory.ObjectProperty.IsSerreClass` (the class stated in (2.5)) and Mathlib's
  `Abelian`, through AbelianCategoriesWithLength §3(g). Comparisons only: `CategoryTheory.HasShift` (N1),
  `Submodule.sup_smul`, `Submodule.top_smul`, `Submodule.smul_le_right`, `Ideal.quotientInfEquivQuotientProd`,
  `Ideal.sup_iInf_eq_top`, `Ideal.quotientInfRingEquivPiQuotient`.
- **Tau Ceti** (pinned), comparisons only: `CategoryTheory.MonoidalCategory.tensorRightEquivalenceOfIso`,
  `CategoryTheory.ObjectProperty.isKilledBy`, `CategoryTheory.ObjectProperty.isBoundedTorsion`,
  `CategoryTheory.ObjectProperty.isKilledBy_mul_of_exact`.

The filing asks no supplier for an addition: every cited supplier item exists in its supplier's filed text with the
content used. 4.3 is this part's own item, not an addition to a supplier.

## Consumers

- **PlacesAndFreshTiltsPartII** (#45871): §1(1.1), (1.3)–(1.6); §2(2.2); §3(3.1)–(3.5); §4(4.1); §5(5.1)–(5.3);
  §6(6.1), (6.3); §7(7.5)–(7.8), with every definition of §7 and every operation of (1.2) used "as there" in its
  Notation. (Its citations "CoherentArithmeticCategories Part I §1(1.9)", "§2(2.4)" and the like are of that roadmap,
  not of this part.)
- **LocalEvaluationStates** (#47443): §1(1.1), (1.3)–(1.5); §2(2.1), (2.3)–(2.5); §3(3.1)–(3.4); §5(5.3); §7(7.7),
  (7.8).
- **Parts III–V of this family** (not filed): flags on sheets, pressures, tilts and flag lattices, slope segments. By
  the filed Scope they rest on places and windows.
- **RankAndOrderOfVanishing**, the end goal named in the filing's "Why it matters", reaches this part only through
  Parts IV–V. That is prose only.

## Sources

- **OAI26lib**: the formal library in the authors' repository openai/math, folder
  lean/OAI/NumberTheory/BSD/RADCOM/C03/Loc, at commit 25d68c0 (Apache-2.0, author-page, certified; keyed by
  Defs.lean). Files: Defs.lean (§§1, 7); Shift.lean, Twist.lean, Strict.lean (§1); Step.lean, Killed.lean (§2);
  Reduction.lean, Red.lean, RedPlus.lean, Strict.lean (§3); Coprime.lean (§4); Subdivision.lean (§5); Window.lean
  (§6). It is machine-written and not refereed, read as text and not built. Every filed line locator matches this
  commit (report).
- **OAI26RHE** (M3): OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math
  Release preprint, December 19, 2026 edition, in the same repository (Apache-2.0, author-page, certified; the same
  file as the key OAI26RHE of the CoherentArithmeticCategories packages). Printed pages equal the page positions.
  Cited for: Definition 5.17 and the paragraph after it (p. 494); Definition 5.18 and the paragraph after it
  (pp. 494–495); Definition 5.20 (p. 495); Definition 5.23 and the paragraph after it (p. 496); and the proof of
  Lemma 5.24 (p. 496) for the epimorphism in 4.3. It is compared only; no statement rests on it.
- No book or paper beyond these is needed. The Chinese remainder theorem for comaximal subobjects of an object of an
  abelian category is standard, and 4.3 carries its own route.

Both entries are in `packages/PlacesAndFreshTilts/sources.toml`. Nothing is requested in needs-references.

## Risks

- **R1, every supplier is board-only and blocked.** Eight designs must land first, and their ids are not final. The
  design cites them in the board's form for board-only suppliers (C3) and re-checks every id once their designs exist.
  If a supplier design renumbers an item cited here, this part follows that design.
- **R2, the acceptance test depends on CoherentArithmeticCategories' vocabulary (C8).** Stating any theorem needs a
  strict coherent arithmetic category, and defining one here would plan that roadmap again. Without its
  `Suggested.lean` in a pull request, this part's `Suggested.lean` states nothing.
- **R3, the Serre-class sentence depends on the formal setting.** The first sentence of (2.5) is about Mathlib's
  `IsSerreClass`. It needs C to be a Mathlib abelian category (AbelianCategoriesWithLength's recommended C1, with its
  §3(g)). If that design keeps the one-group form, (2.5) states the Serre class through the comparison that design
  gives, and the clauses after the first sentence are unchanged.
- **R4, equalities of objects (C1).** The consumers rewrite along the equalities of §§1–3 and 5–6. A design that
  weakens them to isomorphisms breaks Part II §§1–4 and LocalEvaluationStates.
- **R5, the formal library is machine-written.** The routes are written out in full in the filing. I checked
  (2.2) (order of lines), (2.4) (extensions), (3.1) (degree of the tape), (3.7) (live objects), (4.1), (4.2)
  (isomorphisms, the converse, one pair suffices, no self-coprimality), (5.2) (all four cases of h, k) and (5.3) (mono
  by degree); each follows from the cited items. Nothing rests on the library being correct.
- **R6, chosen data (C6).** up and J are choices in the library. A design that defines them by a choice operator in
  `Suggested.lean` fails the gate.
- **R7, sources.** None is unreadable: both are certified author-page copies at commit 25d68c0.
