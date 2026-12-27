Verdict: part-ii
Name: PlacesAndFreshTiltsPartII
Base: PlacesAndFreshTilts
Owner: none

# Places and fresh tilts, Part II: specialization of generic cuts at a place, lattices between shifts of a bundle and the invariant J, and the loss of degree along a map bounding its defects summed over coprime places

## Scope

This is Part II of the five-part family PlacesAndFreshTilts. Its base, Part I (board target #45870), owns places
of a strict coherent arithmetic category and their operations (filed Part I §§1–6), and it fixes the definitions
that this part develops (filed Part I §7: Bound and Lat, modif and modifCut, latticeOf and latticeCut, val, J,
the extended condition, Dom, and maps respecting places or specialization). This part starts where Part I stops: it
proves the theory of those definitions. Parts III–V (flags on sheets and tensor flags; pressures, tilts, strong
maps, flag lattices and freshness; slope segments, bins, pressures and pinning) are not on the board yet. The
roadmap's two headlines, lattices from flags at places and multiplicativity of tilted slopes, belong to Part IV.

The filed text (`packages/PlacesAndFreshTiltsPartII/filed.md`) is the specification, and the design reads all of it.
The report (`reports/TARGET-PlacesAndFreshTiltsPartII.md`) records the searches, the check of every supplier
clause, the source checks and the reasons below.

**Why `part-ii`.** The target is filed as Part II of PlacesAndFreshTilts, and every one of its objects is a Part I
datum or a Part I §7 definition. It continues Part I in the same direction, from the operations at a place to
specialization, lattices, J and defects, and nothing in it is planned elsewhere:
- Nothing on main, in an open roadmap pull request, in a board package or in either pinned library defines a
  coherent arithmetic category. `roadmaps grep` for "coherent arithmetic categor" and for "PlacesAndFreshTilts"
  finds nothing on main or at any open head. So no roadmap can own specialization at a place of such a category,
  its lattices, J, or its losses and defects.
- The looser searches (loss of degree, rank defect, generic cut, specialization of cuts, lattices at a place,
  shifts of a bundle, coprime places, Chinese remainder) hit only other objects (report, "Searches").

**No merge.** I compared the target with every open target and design on the board by mathematical object, reading
the issue bodies as data. None plans the same theory:
- **PlacesAndFreshTilts** (#45870, claimed; its triage was in progress on another worker while this brief was
  written, with no brief yet) is the base. It owns §§1–7 of Part I and states nothing of this part. Its (7.5)
  leaves the existence of J to this part's (3.3).
- **LocalEvaluationStates** (#47443) is a consumer. It cites this part's (1.2)(a), (1.2)(c), (1.3) and (3.1)(b),
  and lists "transport along maps" among what it imports from Parts I–II. Its objects are local states, measures
  and evaluated lengths.
- **CoherentArithmeticCategories I–III, AbelianCategoriesWithLength I, TensorAbelianEnvelopes I and III**
  (designs #47273, #47258, #47293, #46901, #47178, #47197) are suppliers. The briefs of CoherentArithmeticCategories
  I–III and TensorAbelianEnvelopes I list this part as a consumer; those of AbelianCategoriesWithLength I and
  TensorAbelianEnvelopes III name only Part I or the family.
- Other "specialization" or "lattice" targets work with other objects:
  - SpecializationToCommonQuotients (#45914 and its parts): setups over a station and weak curves at remote primes;
  - InternalWeakCurves (#43396): specialization of maps at internal primes in length categories at a scale;
  - PointInsertionForFlagsPartII (#46093): modifications at one prime over a graded weak curve;
  - TensorCompatibleDegreeExtensions (#46285): carpets;
  - LatticeSystemsWithRealScalingAndPlaces (open roadmap pull request): submodule systems with real scaling.
- **SlopesOfHermitianVectorBundles §§1.4–1.5** (on main, under RiemannHypothesisForDirichletLFunctions) is the
  filed comparison: degrees along a linear map of Hermitian bundles, and supermodularity. It stays a comparison.

**What this part owns.** Four layers, one per filed section, each named by its mathematics. The order is forced:
- §2 needs (1.7), since a panel is the lattice of a window specialization;
- §3 needs (2.1)–(2.3), and (3.1) needs (1.7) and (2.3) for its panel and lattice clauses;
- in §4, (4.5)–(4.7) need (1.1), (1.2), (1.4) and (1.5), and (4.1)–(4.4) need no place at all.

The layers:
- **Layer 1, specialization of generic cuts (filed §1).** The domain Dom and rational specialization (1.1); the
  laws of the extended condition on Dom (1.2); exchange and the degree of a product (1.3, headline); order and the
  Lipschitz bound (1.4, headline); images and preimages along an arrow (1.5); shifts of saturation, rationality,
  degrees, poles, gaps and bands (1.6); specialization in windows (1.7).
- **Layer 2, lattices between shifts and panels (filed §2).** Lattices as cuts of a window, an order isomorphism
  with its degree rule (2.1, headline); the calculus of Bound and Lat (2.2); panels, with meets and joins of
  lattices, integral maps and change of window (2.3).
- **Layer 3, maps respecting places and the invariant J (filed §3).** Transport of places along maps of strict
  coherent arithmetic categories (3.1); commensurable forms below a common form (3.2, no place); the window formula
  for J and the existence of the number of Part I (7.5) (3.3, headline); values and bounds of J (3.4); change of
  panel and the cocycle law (3.5, headline); J and degrees (3.6, headline); J under maps (3.7).
- **Layer 4, losses of degree and defects of reductions (filed §4).** Loss, cut loss, isogenies of bundles, defect
  and cut defect (4.1); identities for the cut loss (4.2); nonnegativity and isogenies (4.3); the Chinese remainder
  bound for coprime kernels (4.4, with its general identity, G1); defects at one place (4.5); the sum of defects
  over pairwise coprime places (4.6, headline); total defects and infinite coprime families (4.7, headline).

**Boundaries.**
- Not restated, as filed: Part I §§1–7; the supplier items named under Suppliers. The extended condition and
  coprimality are hypotheses where stated, and nothing here asserts that an extended place exists.
- Not owned here: M3's extension of specialization by density to all cuts (the paragraph after its Definition
  5.19), its Definitions 5.21 (specializable generic arrows) and 5.22 (local arrows), specializable arrows after a
  modification, modification at a coprime place, and the limit of the specialized distance divided by the width.
  The collection's later files carry eventually extended places to a specializing place of an ultraproduct of
  coherent categories (OAI26lib, C03/Limit/Defs.lean, the field `exists_specializes`). That is later work, not this
  part's.

### Constraints for the design

- **C1, ids are the filed item numbers.** Filed (n.m) becomes item n.m of Layer n, with its filed letters unchanged:
  1.1(a)–(c), 1.2(a)–(d), 1.4(a)–(c), 1.5(a)–(c), 1.7(a)–(e), 2.1(a)–(c), 2.3(a)–(g), 3.1(a)–(c), 3.4(a)–(d),
  3.5(a), (b), 3.6(a)–(d), 4.1(a)–(e), 4.2(a)–(c), 4.3(a), (b), 4.5(a)–(f), 4.6(a)–(c), 4.7(a), (b).
  - LocalEvaluationStates cites 1.2(a), 1.2(c), 1.3 and 3.1(b), and Part I's (7.5) names 3.3. No filed item is
    renumbered.
  - G1 is clause 4.4(a). The filed first sentence of (4.4) becomes 4.4(b) and its second sentence 4.4(c). The filed
    item has no letters, so no letter moves. This keeps every edge backward, because 4.4(b) and (c) follow from (a).
  - Say once in the Conventions that the ids are the filed numbers.
- **C2, the formal setting is the family's.**
  - The category, the cuts and the charge are AbelianCategoriesWithLength's. Coherent arithmetic categories,
    strictness and maps are CoherentArithmeticCategories' (its brief's C1).
  - "Strict" keeps its family sense, CoherentArithmeticCategories 1.9. The identities between objects and cuts in
    §§1–3 are equalities of objects, for example A[l, u] = band(A[l], A[u]), panel(t, t, A, X) = A[t] and the meet
    and join identities of (2.3) and (3.5)(a). Never weaken them to isomorphisms: Part IV and LocalEvaluationStates
    rewrite along them.
  - Except in (4.1)–(4.4), W is strict, as filed.
- **C3, citing the suppliers.** Every supplier is board-only: none is on main, in an open roadmap pull request or
  in the merge order. Translate the filed forms as follows, and re-read each id in the supplier's design or pull
  request when writing:

  | filed | write |
  |---|---|
  | Part I §n(n.m) | PlacesAndFreshTilts n.m (the family's numbering; confirm against Part I's brief, which did not exist yet) |
  | CoherentArithmeticCategories Part I §n(n.m)(x) | CoherentArithmeticCategories n.m(x) |
  | CoherentArithmeticCategories Part II §n(n.m)(x) | CoherentArithmeticCategoriesPartII n.m(x) |
  | CoherentArithmeticCategories Part III §n(n.m)(x) | CoherentArithmeticCategoriesPartIII n.m(x) |
  | AbelianCategoriesWithLength Part I §4(x) | AbelianCategoriesWithLength §4(x) (its ids are the filed § letters) |
  | TensorAbelianEnvelopes Part I §1(1.6) | TensorAbelianEnvelopes 1.6 |
  | TensorAbelianEnvelopes Part III §5(5.7) | TensorAbelianEnvelopesPartIII 5.7 |

  - Every supplier citation goes on the Needs line of the item that uses it. Never move one to prose or to a
    Dependencies paragraph only, and never drop one to clear a check.
  - Sign a citation (§) when its supplier is on main or in an open roadmap pull request when the design is written.
    For a supplier still only on the board, use the form the family's accepted designs use at that time, and state
    the choice once in the Conventions.
  - Never write a roadmap name followed by a comma and a locator word.
- **C4, chosen data.** The library defines J (Part I (7.5)) with `Classical.epsilon` (OAI26lib, C03/Loc/Defs.lean),
  and the family's sat, lift, meet and join are choices too. `Suggested.lean` defines nothing by `.choose` or
  `Classical.epsilon` (the gate refuses it).
  - State 3.3 as existence: under Dom(A, X), some real number has the window property of Part I (7.5) for every
    window of B. Add uniqueness when Lat(A, B) holds, since any one window fixes the value.
  - State the rest of §3 for any number with that property, or for Part I's J in the form Part I's design gives
    it.
  - Loss, cutLoss, defect, cutDefect, totalDefect (a supremum over h ≥ 0) and pushPlace are plain definitions.
- **C5, statuses.** The filed statuses are T1 (route complete) and T2 (an outline following the Lean). The T2
  items are the band rules of (1.6), the winUp and up rules of (1.7)(b), all of (2.3), most clauses of (3.1)(b) and
  (c), and the inclusion of (3.5)(a).
  - Write each such route so that a reader can follow it without the Lean. In particular, give the side conditions
    of the case split in (3.5)(a): the panel of B of width u − l ending at t lies below panel(l, u, A, X) by (2.3)(d)
    with the roles of A and B exchanged, and below B[t] by (2.3)(a); then the two cases on s use (2.3)(b). Give the
    degree count of (1.7)(b) through the exact pair (up, down) of Part I (5.3).
  - Word the claim "proved in the collection's Lean development" as "in the files the Locators lines name". Name the
    exceptions: G1 is written here, and so are the Checks and the comparisons.
- **C6, words and homonyms.** Say once:
  - "place" is Part I's (1.1), not a place of a number field;
  - "lattice" is Part I's (7.1), a bundle between two shifts, not an order lattice nor a lattice in a vector space;
  - "isogeny" is an isogeny of bundles (filed (4.1)(c)), not one of abelian varieties;
  - "Chinese remainder" in (4.4) is about cuts with coprime kernels, not Mathlib's
    `Ideal.quotientInfRingEquivPiQuotient`;
  - d is both the degree of objects and the charge on cuts (filed notation);
  - gap_d is AbelianCategoriesWithLength's relative rank rel_d (§4(a) there), and d₁ is its rank distance rd, used
    here for the charge d;
  - J is the invariant of Part I (7.5);
  - "panel" is not the "panels" of StabilityCriterionForTranslations (#47513), a different object of the same
    collection.

  Lean declarations live in the roadmap's namespace and avoid the library's names (`Place`, `Bound`, `Dom`,
  `Extended`, `Isogeny`, `loss`, `defect`).
- **C7, sources.** M3 (key OAI26RHE) is compared only, by printed number and page. The formal library (key
  OAI26lib) is cited by file and declaration name, never by line range. For example, the filed "Spec/Basic.lean:
  168–196" becomes `exchange`, `charge_mul`, `exchange'`, `charge_mul'`, and "Loss/CRT.lean:18–109" becomes
  `sum_gap_map_le`, `gap_map_eq_sum` (report, "Declarations"). The library is machine-written and unrefereed, and
  every route is written out here.
- **C8, the acceptance test.** `Suggested.lean` states the headlines below with `sorry`, with no sorry'd data and no
  `set_option`. It uses the Lean vocabulary of Part I (Place, Bound, Lat, Dom, latticeOf, latticeCut, panel, J) and
  of the suppliers, imported from their `Suggested.lean` files once their roadmap pull requests exist earlier in the
  merge order.
  - It defines nothing that Part I or a supplier owns. The definitions of (4.1) and the totals of (4.7) are its
    own, written as plain definitions.
  - If Part I has no roadmap pull request when this part is designed, `Suggested.lean` states no headline and the
    README says why. This follows CoherentArithmeticCategoriesPartIII's brief, C8. The module must still import
    what it uses, because the gate refuses a module with no import.
  - G1 needs only AbelianCategoriesWithLength's vocabulary. State it as soon as that is importable.
- **C9, prose that stays prose.**
  - The scope's list of the family's headlines, and every mention of Parts III–V, are forward references. They
    never appear on a Needs line.
  - The Compare line against SlopesOfHermitianVectorBundles §§1.4–1.5 (on main) and the paragraph against M3 are
    comparisons.
  - The Checks of each section are prose.
- **C10, a general fact on forms placed here.** (3.2) uses no place: it is a fact on commensurable forms. Neither
  CoherentArithmeticCategoriesPartIII's filing nor its brief states it; its 1.5 has the universal properties and the
  gap formula it rests on. Keep it here, as filed. If that design comes to state it, cite it there instead of
  restating it.

### Generality

- **G1, the Chinese remainder bound is an identity for every charge.** The filed (4.4) is an inequality in a
  coherent arithmetic category. Its induction proves more, with no coherent structure. Let C be an additive category
  with cuts (AbelianCategoriesWithLength §1) and c any charge on it (§4(a) there), not necessarily monotone. Let A be
  an object, s a finite set and f_i (i ∈ s) arrows with source A whose kernels are coprime in the filed sense:
  (J ∩ ker f_i) + (J ∩ ker f_j) = J for all i ≠ j and every cut J ≤ [A]. Then for all cuts X, Y ≤ [A]:

      Σ_(i∈s) gap_c(f_i(X), f_i(Y)) = c(X) − c(X ∩ ⋂_(i∈s) f_i⁻¹(f_i(Y))),

  with the empty intersection read as [A].
  - Route: induction on s, for all X at once. Adding i, put X′ = X ∩ f_i⁻¹(f_i(Y)). Then
    gap_c(f_i(X), f_i(Y)) = gap_c(X, f_i⁻¹(f_i(Y))) = c(X) − c(X′) by §4(b)(ii) there. Coprimality applied to J = X
    gives f_j(X) = f_j(X′) for the other j, which is the filed step. Apply the induction hypothesis at X′.
  - The filed bound is the case where K ≤ X, η(K) = η(X) and f_i(K) ≤ f_i(Y): then K ≤ X* = X ∩ ⋂ f_i⁻¹(f_i(Y)),
    and η(K) = η(X*) = η(X), so d(K) ≤ d(X*) by CoherentArithmeticCategories 2.4.
  - This is clause 4.4(a) (C1), a final target beside the filed statements 4.4(b) and (c), which stay as filed.
  - Check: s = {i} with f_i = 0 gives gap_c(0, 0) = 0 = c(X) − c(X ∩ [A]). With f_i the identity of A, it gives
    gap_c(X, Y) = c(X) − c(X ∩ Y), the definition.
- Every other filed statement is at the generality the sources support. §§1–3 hold for every place and every pair in
  Dom, extended or rational. (4.6) holds for every finite set of pairwise coprime places with any widths H_i ≥ 0, and
  (4.6)(c) for any source. (4.7)(b) holds for a pairwise coprime family indexed by any type. No good-place or
  one-model restriction appears.

## Final targets

Throughout: W is a coherent arithmetic category (CoherentArithmeticCategories 1.2), strict (1.9 there) except in
(4.1)–(4.4); v is a place of W with weight n > 0 (Part I (1.1)); Dom, Bound, Lat, latticeOf, latticeCut, modif, val,
J and the extended condition are Part I's (7.1)–(7.7); winSpec(l, u, A, X) = spec_(u−l)(A, X)[u]; panel(l, u, A, X)
= latticeOf(l, u, A, winSpec(l, u, A, X)). Locators: the filed item, and OAI26lib by file and declaration (folder
lean/OAI/NumberTheory/BSD/RADCOM/C03/Loc).

1. **1.3, exchange and the degree of a product.** For h ≥ 0, Dom(A, X), a bundle B and U ≤ [red_h(B)]:
   spec_h(A, X)·[red_h(B)] ∩ [red_h(A)]·U = spec_h(A, X)·U and d(spec_h(A, X)·U) = len X·d(U); likewise
   U·[red_h(A)] ∩ [red_h(B)]·spec_h(A, X) = U·spec_h(A, X) and d(U·spec_h(A, X)) = d(U)·len X. Filed §1(1.3);
   Spec/Basic.lean `exchange`, `charge_mul`, `exchange'`, `charge_mul'`.
2. **1.4, the Lipschitz bound.** For h ≥ 0, Dom(A, X) and Dom(A, Y):
   - (a) spec_h(A, X ∩ Y) ≤ spec_h(A, X) ∩ spec_h(A, Y) and spec_h(A, X) + spec_h(A, Y) ≤ spec_h(A, X + Y);
   - (b) gap_d(spec_h(A, X), spec_h(A, Y)) ≤ n·h·gap(X, Y), and d₁_d(spec_h(A, X), spec_h(A, Y)) ≤ n·h·d₁(X, Y);
   - (c) equality in the gap bound when Y ≤ X, and gap_d([red_h(A)], spec_h(A, X)) = n·h·gap([η(A)], X).

   Filed §1(1.4); Spec/Basic.lean `spec_inf_le`, `le_spec_sup`, `gap_spec_le`, `d1_spec_le`, `gap_spec_of_le`,
   `gap_full_spec`.
3. **2.1, lattices are the cuts of a window.** For l ≤ u and a bundle A, B ↦ latticeCut(l, u, A, B) is an
   isomorphism of ordered sets from {B : Bound(l, u, A, B)}, ordered by "lies below", onto the cuts of A[l, u]. Its
   inverse is latticeOf(l, u, A, ·), and d(B) = d(A[l]) + d(latticeCut(l, u, A, B)). The clauses are (a)–(c) as
   filed, including im incl(latticeOf(l, u, A, U), A[u]) = winProj(l, u, A)⁻¹(U) and the criterion (c) for "lies
   below". Filed §2(2.1); Lattice.lean `latticeOf_eq_bandForm` to `latticeCut_inj`, `below_latticeOf_iff`.
4. **3.3, the window formula for J.** For Dom(A, X) and Bound(l, u, A, B), with P = panel(l, u, A, X):
   J(A, B, X) = l·len X + d(winSpec(l, u, A, X) ∩ latticeCut(l, u, A, B))/n, and
   n·J(A, B, X) = n·u·len X − gap(P, B) = n·l·len X + d(P ∧ B) − d(A[l]).
   In existence form (C4): some real number satisfies Part I's defining condition (7.5) for every window of B at
   once, and exactly one does when Lat(A, B) holds. Filed §3(3.3); J.lean `fee`, `fee_indep`, `fee_formula`,
   `J_eq`, `J_gap`, `J_meet`.
5. **3.5, the cocycle law.** For Dom(A, X) and Lat(A, B):
   - (a) if l ≤ u, s ≤ t, A[l] lies below B[s] and B[t] lies below A[u], then
     panel(s, t, B, X) = (panel(l, u, A, X) ∧ B[t]) ∨ B[s];
   - (b) for Lat(B, C), J(A, C, X) = J(A, B, X) + J(B, C, X), and J(B, A, X) = −J(A, B, X).

   Filed §3(3.5); J.lean `panel_change`, `J_cocycle`, `J_symm`.
6. **3.6, J and degrees.** For X rational for A:
   - (a) for Lat(A, B), deg_B(X) = deg_A(X) + n·J(A, B, X);
   - (b) for Bound(l, u, A, B), deg_B(X) − deg_A(X) = n·l·len X + d(panel(l, u, A, X) ∧ B) − d(A[l]);
   - (c) for h ≥ 0 and U ≤ [red_h(A)], deg_(modif(h, A, U))(X) = deg_A(X) − gap_d(spec_h(A, X), U);
   - (d) for Lat(A, B), J(A, B, 0) = 0 and J(A, B, [η(A)]) = val(A, B).

   Filed §3(3.6); J.lean `deg_lat`, `deg_bound`, `deg_modif`, `J_bot`, `J_full`.
7. **4.4(a), the coprime-kernel identity (G1).** As stated under Generality, for every charge on every additive
   category with cuts. Written here; the filed 4.4(b), (c) follow, and Loss/CRT.lean `sum_gap_map_le` and
   `gap_map_eq_sum` prove those by the same induction.
8. **4.6, the sum of defects over coprime places.** Let s be finite, v_i (i ∈ s) pairwise coprime places, H_i ≥ 0
   and f : A → B, with the defects taken at v_i:
   - (a) for Y rational for B and I ≤ [B] with η(I) = Y,
     Σ_(i∈s) (d(spec_(H_i)(B, Y)) − d(reduce_(H_i)(B)(I))) ≤ deg_B(Y) − d(I);
   - (b) for X rational for A and Y rational for B, Σ_(i∈s) cutDefect_(H_i)(f, X, Y) ≤ cutLoss(f, X, Y);
   - (c) for B a bundle and any A, Σ_(i∈s) defect_(H_i)(f) ≤ loss(f).

   Filed §4(4.6); Loss/Sum.lean `sum_reduction_loss`, `sum_cutDefect_le`, `sum_defect_le`, `cutDefect_le_loss`,
   `defect_le_loss`.
9. **4.7, total defects and infinite families.** With totalDefect_v(f) = sup over h ≥ 0 of defect_h(f), and
   totalCutDefect likewise:
   - (a) defect_h(f) increases to totalDefect_v(f) as h → ∞, for B a bundle;
   - (b) for a family (v_i) of pairwise coprime places indexed by any type and B a bundle, the family
     (totalDefect_(v_i)(f))_i is summable with sum at most loss(f); the same holds for totalCutDefect and
     cutLoss(f, X, Y) with X, Y rational.

   Filed §4(4.7); Loss/Sum.lean `defect_le_total` to `tsum_totalCutDefect_le`; Mathlib `tendsto_atTop_ciSup`,
   `summable_of_sum_le`, `Real.tsum_le_of_sum_le`.

The other items of the filing (1.1), (1.2), (1.5)–(1.7), (2.2), (2.3), (3.1), (3.2), (3.4), (3.7), (4.1)–(4.3),
4.4(b), (c) and (4.5) are the roadmap's intermediate statements, at their filed ids and with their filed content.

## Suppliers

All are board-only (C3). Each id below was checked against the supplier's filed text on the board (report,
"Supplier contracts"); all exist with the content the filing uses.
- **PlacesAndFreshTilts** (Part I, #45870; claimed, no brief yet): (1.1), (1.3)–(1.6); (2.2); (3.1)–(3.5); (4.1);
  (5.1)–(5.3); (6.1), (6.3); and the definitions (7.1)–(7.8).
- **CoherentArithmeticCategories** (design #47273): (1.1), (1.9), (1.13); (2.4)–(2.6), (2.7)(d), (e), (2.8).
- **CoherentArithmeticCategoriesPartII** (design #47258):
  - (1.2), (1.3)(a)–(d), (f), (1.4)(a), (b), (1.8)(a)–(c);
  - (2.3)(a)–(c), (2.4), (2.5)(a), (2.8)(c), (d);
  - (4.1)(d), (4.2)(a)–(d).

  Its brief's consumer list for this part omits (2.3)(b), (2.4) and (4.2)(a)–(d). They exist in its filing (a note
  for that design).
- **CoherentArithmeticCategoriesPartIII** (design #47293):
  - (1.3), (1.4), (1.5)(a), (c), (1.6)(a), (1.7)(b);
  - (2.6)(b), (c);
  - (3.1)(b), (3.2), (3.4), (3.5);
  - (4.3), (4.4)(a), (d), (4.5);
  - (5.1)(b), (5.4)(a)–(d).
- **AbelianCategoriesWithLength** (design #46901): §4(a), (b)(i)–(iii), (d), (e): charges and rel, kernel and image,
  the gap rule, monos, lengths and rd, len f(U) ≤ len U.
- **TensorAbelianEnvelopes** (design #47178): 1.6, rectangle structures. The product of cuts is associative,
  [A ⊗ B] = [A]·[B], and the symmetry carries U·V to V·U.
- **TensorAbelianEnvelopesPartIII** (design #47197): 5.7. A cut of a central object commutes with every cut.
- **Mathlib** (pinned): `tendsto_atTop_ciSup` (Mathlib/Topology/Order/MonotoneConvergence.lean), `summable_of_sum_le`
  and `Real.tsum_le_of_sum_le` (Mathlib/Topology/Algebra/InfiniteSum/Real.lean), all present at the pin.
- **Comparison only:** SlopesOfHermitianVectorBundles §§1.4, 1.5 (on main).
- **No supplier addition is asked.** The filing asks no supplier for a new statement. (3.2) is kept here (C10), and
  G1 is this part's own.

Merge order: none of these is in the merge order yet. All of them must come before this part, with Part I last
among them; their own suppliers (AbelianCategoriesWithLengthPartII, TensorAbelianEnvelopesPartII and others) come
earlier still. Placement is the intake's task.

## Consumers

- **LocalEvaluationStates** (#47443): 1.2(a) and 1.2(c) (its (5.2)), 1.3 (its (5.4)), 1.2(a) and 1.3 (its (6.3),
  clauses (ix)–(x)), and 3.1(b) (its (4.4), restriction along maps respecting places).
- **PlacesAndFreshTilts Parts III–V** (not on the board yet). Part IV's lattices from flags at places build on 1.7,
  2.1 and §3. M3's Definition 5.26 (pp. 497–498) forms the lattice of a scored flag over a lower shift from a sum of
  window specializations of its levels, which is latticeOf (2.1) of window specializations (1.7); its change of
  degree is then 3.6.
- **End goal named by the filing:** RankAndOrderOfVanishing (open roadmap pull request), through Part IV. Prose only.

## Sources

Both sources are recorded in `packages/PlacesAndFreshTiltsPartII/sources.toml`. Both were read through the sources
service from the authors' public repository openai/math at commit 25d68c0 (Apache-2.0, licence class author-page,
certified), and both are machine-written and unrefereed. No text is missing, and no references request was made.

- **OAI26lib**: the formal library, keyed by C03/Loc/Spec/Basic.lean. Restated, under
  lean/OAI/NumberTheory/BSD/RADCOM/C03/Loc:
  - Spec/Basic.lean, ShiftSat.lean, WinSpec.lean (§1);
  - Lattice.lean, PanelDefs.lean, Panel.lean (§2);
  - Places.lean, J.lean (§3);
  - Loss/Defs.lean, Loss/Basic.lean, Loss/Generic.lean, Loss/CRT.lean, Loss/Defect.lean, Loss/Sum.lean (§4);
  - Part I's Defs.lean was read for the definitions of §7 there (J is a `Classical.epsilon`).

  All 14 files were read at that commit. Every filed Source line range lands on the declarations it names. No file
  has `sorry`, `admit`, an axiom or `native_decide` (report, "Declarations"). Cite by file and declaration name
  (C7).
- **OAI26RHE**: *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math Release
  preprint, December 19, 2026 edition (M3 of the filing). Printed page numbers equal the page positions (running
  heads read on pp. 495–497). Compared only:
  - Definitions 5.19, 5.20, 5.21 and 5.22 (p. 495);
  - Lemma 5.24 with its equations (5.7) and (5.8), and the remark after its proof (p. 496);
  - Definition 5.25 with its equations (5.9) and (5.10), and the paragraphs after it (p. 497).

  The filed paragraph against M3 was checked line by line, and it agrees (report, "M3").
- **Roadmaps:** the seven suppliers at their filed texts and triage briefs on the board; SlopesOfHermitianVectorBundles
  on main.
- No book or paper is needed. The written-here items are G1, the Checks and the comparisons. Each has a complete
  route from Mathlib, the cited supplier items and earlier items.

## Risks

- **R1, every supplier is board-only, and the base has no brief yet.** Part I's triage was in progress elsewhere when
  this brief was written. Its id convention governs C3's first row. If Part I renumbers, translate along its
  brief. The other six suppliers have accepted briefs and open design jobs but no README. Until they are roadmap
  pull requests, the section check cannot read their ids (C3), and `Suggested.lean` may have to state no headline
  (C8).
- **R2, equalities of objects.** §§1–3 are equalities of objects and cuts in the strict form (C2). In a Mathlib
  category these need `CategoryTheory.eqToHom` or the family's typing of arrows. Weakening them breaks the
  consumers.
- **R3, chosen data.** J and the family's saturation are choices in the library (C4). Copying them into
  `Suggested.lean` would be refused by the gate. The existence form of 3.3 avoids that, and the README states J as
  Part I's datum.
- **R4, the T2 outlines (C5).** The routes of (2.3), (3.1)(b)–(c) and (3.5)(a) follow the Lean's rewriting. The
  design must write their side conditions, or a review will find gaps. The mathematics was checked here for (3.5)(a)
  and (1.7)(b) (report, "Check of the filed mathematics").
- **R5, sources.** The library and M3 are machine-written and unrefereed. No statement rests on them: each has its
  own route, and they are cited as locators and for comparison. The import closure of the 14 files was not traced
  for `sorry`; C5's wording does not need it. Both are legally readable.
- **R6, foundations.** Nothing needed is far above the libraries once the suppliers exist. The only analysis is
  monotone convergence and summability of nonnegative real families, both in Mathlib.
