Verdict: design
Name: LocalEvaluationStates
Base: none
Owner: none

# Local evaluation states: normalized additive functions on local objects at a place of a strict coherent arithmetic category, the cross inequalities, the representing measure of d/n, packages of evaluations matching along maps, and flatness for evaluated lengths

## Scope

This is a new roadmap in one part. The filed text (`packages/LocalEvaluationStates/filed.md`) is the specification;
the design reads all of it. This brief gives the verdict, binds the design to the constraints C1–C10 and the general
statements G1–G2, and lists suppliers, consumers, sources and risks. The report
(`reports/TARGET-LocalEvaluationStates.md`) records what was searched, what was found and the check of the locators.

At a place v of weight n of a strict coherent arithmetic category W, the roadmap represents the normalized degree
d/n on the local objects as the barycentre of a regular Borel probability measure on a compact set of local states,
and turns the support of that measure into a package of evaluated lengths that matches along every map respecting
places. Its two headlines are (6.3), the choice of packages at all places of all strict categories, matching along
every map respecting places, and (7.2), seven rules of flatness of killed objects for evaluated lengths.

**Why `design`.** Nothing on main, in an open roadmap pull request, in a board package or in either pinned library
states any of the following (report, "Searches"):
- semilengths, homogeneous semilengths and local states at a place (normalized nonnegative additive functions on the
  local objects with the bundle rule), or their envelopes;
- the cross inequalities, and the theorem that extreme local states satisfy them;
- the product approximation and the density of the span of coordinates in C(S(v), ℝ);
- the representing measure of d/n, its support (the space of local evaluations), and restriction along maps
  respecting places;
- points at a place, flatness at (ℓ, s), the doubling criterion and rectangles of specialized cuts;
- packages of evaluations, matching, and flatness at width d for evaluated lengths.

`roadmaps grep` for "semilength" (Dyck words only), "cross inequalit", "evaluated length", "package(s) of
evaluations", "coherent arithmetic categor", "killed at" and "LocalEvaluationStates" finds no such object on main or
at any open head. "Local state(s)" and "local evaluation" match only other notions (local statements, evaluation of
presheaves).

**Not a Part II.** The target opens no continuation of an existing roadmap in its own direction. Its suppliers are
the family AbelianCategoriesWithLength, TensorAbelianEnvelopes, FunctorsOnRankUltraproducts, CoherentArithmeticCategories
and PlacesAndFreshTilts, all board designs. PlacesAndFreshTilts has five named parts (places; specialization and J;
flags on sheets; pressures and tilts; slope segments), none of which is this theory. The objects here (states,
measures on spaces of states, evaluated lengths) are new structure on top of places, and the filing names its own
roadmap with no parts.

**No merge.** I compared the target with every open target and design on the board by mathematical object, reading
issue bodies and briefs as data (report, "Board"). None plans the same theory:
- **PlacesAndFreshTilts** (#47846) and **PlacesAndFreshTiltsPartII** (#47845) are suppliers. Both briefs already list
  this target as a consumer. Part I's brief says its §6 Compare does not restate M3's remark on tensoring with a window
  over objects killed by t, and that this target's §5 treats flatness of killed objects.
- **FunctorsOnRankUltraproductsPartIV** (#48054) is a supplier, and its brief lists this target as the consumer of its
  §5(5.1)(ii), (iv).
- **CoherentArithmeticCategories** (#47273), **AbelianCategoriesWithLength** (#46901), **AbelianCategoriesWithLengthPartII**
  (#46900), **TensorAbelianEnvelopes** (#47178) and **TensorAbelianEnvelopesPartVI** (#47224) are suppliers. Their
  briefs do not name this target; every item cited here exists in their filed texts (Suppliers).
- No other board target or design restates any file of the collection's folder C04/Eval. The only filing that names
  that folder is this one.
- The other "state" and "measure" objects in the tree are different ones:
  - Choquet's theorem in the metrizable case (ConvexAnalysisAndDuality §6.1);
  - KMS state decompositions (OperatorAlgebraDynamics D7);
  - Tau Ceti's state space of an ordered topological vector space (`TauCeti.OrderUnit.stateSpace`);
  - the Gibbs barycentre of AnalyticNumberTheoryPartII §6.46.

**What it owns.** Seven layers, one per filed section, each named by its mathematics, and a closing comparison that is
not a layer. The order is forced by the dependencies:
- §2 needs (1.1), (1.3);
- §3 needs (1.3)–(1.5), (2.1), (2.6), (2.8);
- §4 needs (1.5), (2.8), (3.4), (3.5);
- §5 needs (1.1), (2.1), (2.6), (3.1);
- §6 needs (1.3), (3.3), (3.4), (4.3), (4.4), (5.4);
- §7 needs (5.4) and (6.4).

The layers:
- **Layer 1, short exact sequences, semilengths and local states (filed §1).** The existence forms of the second and
  third isomorphism theorems, and closure of local and killed objects (1.1). Semilengths, homogeneous semilengths and
  local states (1.2). Their rules: the local length ℓ_L, tensor subadditivity, the bundle rule, shift invariance and
  L(tape_s) = s (1.3). Boundedness (1.4). The ordinary local state ord_v = d/n (1.5).
- **Layer 2, envelopes and the cross inequalities (filed §2).** The cover of the tail (2.1); the defect (2.2); the
  envelope of L along Z (2.3) with its rules (2.4) and theorem (2.5); the cross inequalities and the theorem that a
  local state spanning an extreme ray satisfies them (2.6); convexity of states(v) and extreme states ⊆ crossing(v)
  (2.7); compactness and ord_v ∈ the closed convex hull of crossing(v) (2.8).
- **Layer 3, product approximation and density (filed §3).** Small rules (3.1); uniform approximation of L(X)·L(Y) by
  s·L(Z) on crossing states (3.2); positivity (3.3); the compact space S(v) (3.4); density of the span of the
  coordinates of local objects in C(S(v), ℝ) (3.5).
- **Layer 4, the representing measure and restriction (filed §4).** Existence (4.1) and uniqueness (4.2) of the
  regular probability measure with barycentre ord_v; the space of local evaluations Ω(v) and prob(v) (4.3); restriction
  along maps respecting places, continuous, measure preserving and surjective (4.4).
- **Layer 5, points and flatness at a point (filed §5).** Points at v, flatness at (ℓ, s) and the quotients Q_s(A, R)
  (5.1); their degree and reductions (5.2); the tail of a doubled object (5.3); flatness at a point, with the doubling
  criterion and rectangles (5.4).
- **Layer 6, packages of evaluations (filed §6).** Packages (6.1); matching (6.2); the first headline (6.3); the rules
  of a chosen family of packages (6.4).
- **Layer 7, flatness for evaluated lengths (filed §7).** Flatness at width d (7.1); the second headline (7.2).
- **Closing comparison (filed §8, not a layer).** The nine comparisons with M3 §6.7 and the remark after Definition
  5.18. They state nothing; no Needs line cites them.

**Boundaries.** Imported by name and item, never restated (Suppliers): categories with cuts, exactness, subobjects and
quotients, local lengths (AbelianCategoriesWithLength, Part II); tensor products, rectangles, flat objects, right
exactness, kernels of tensor products of epis, local lengths along arrows (TensorAbelianEnvelopes, Part VI); local
lengths of sums and cells (FunctorsOnRankUltraproductsPartIV §5); rank, degree, bundles, torsion, strictness and maps
(CoherentArithmeticCategories); places, shifts, killed and local objects, tapes, reductions, subdivision, Dom and maps
respecting places (PlacesAndFreshTilts); specialization of cuts, the exchange law and transport of places
(PlacesAndFreshTiltsPartII).

**Not in scope, as filed.** M3's displacement laws (Definition 6.65), convolution states (Definition 6.67), the
four-lattice inequality and the convolution identity; the clauses of M3 Theorem 6.66 on multiplicativity h_XY = h_X·h_Y,
comparability of subobjects of an interval of the unit up to length zero, selection of a sector, the matrix formula and
the opposite orientation (filed §8(3), (8)). Choquet theory without metrizability (measures carried by the extreme
boundary, Bishop–de Leeuw) is not used: the measure is only asked to live on the closed set crossing(v), which contains
the extreme points.

### Constraints for the design

- **C1, ids are the filed item numbers.** Filed (n.m) becomes item n.m of Layer n, with its letters unchanged:
  1.1(a)–(d), 1.2(a)–(c), 1.3(a)–(f), 2.2(a), (b), 2.4(a)–(e), 2.5(a)–(c), 3.1(a)–(e), 4.4(a)–(d), 5.1(a)–(c),
  5.2(a)–(c), 5.4(a)–(e), 6.1(i)–(x), 6.4(a)–(l), 7.2(a)–(g). The closing comparison keeps the filed numbering
  8(1)–(9) as a section after Layer 7, not a layer (the family's convention: FunctorsOnRankUltraproducts keeps its
  closing section the same way). G1 is item 1.1(e) and G2 is item 4.4(e) with its packaged form 6.3(b); the filed
  (6.3) becomes 6.3(a). No filed id moves.
- **C2, the formal setting is the family's.**
  - The category, cuts and local lengths are AbelianCategoriesWithLength's (Part II for local lengths); "strict" and
    maps are CoherentArithmeticCategories 1.9 and 1.13; places and every operation of the Notation are
    PlacesAndFreshTilts'.
  - The equalities of objects that PlacesAndFreshTilts states (red_s(A) = tape_s ⊗ A, A[t] = 1[t] ⊗ A,
    red_s(red_t(A)) = red_min(s,t)(A), and the rest of its C1) are used as equalities, never weakened to isomorphisms.
  - Local states are real functions on the objects of C. states(v) ⊆ ℝ^Ob(C) carries the product topology; S(v) is
    crossing(v) with the subspace topology and its Borel σ-algebra, as filed (3.4).
- **C3, measures stay regular.** S(v) is compact Hausdorff, but nothing makes it metrizable: it lies in ℝ^Ob(C), and
  Ob(C) is uncountable (it holds the shifts X[t] for every real t). Every measure in (4.1)–(4.4), (6.1)–(6.4) is a
  regular Borel probability measure, as filed. Regularity is what makes the support conull (Mathlib
  `Measure.support_mem_ae_of_regular`), what makes uniqueness by integrals hold
  (`Measure.ext_of_integral_eq_on_compactlySupported`), and what survives push forward
  (`Measure.InnerRegular.map_of_continuous`). No statement may drop it or replace it by a metrizability hypothesis.
- **C4, no chosen data in `Suggested.lean`.** The library defines law(v) (`law`, Law.lean), the chosen packages
  (`evalPack`, `Ev`, Defs.lean) and the restriction maps of chosen packages (`eval`, Defs.lean) with `.choose`. The gate
  refuses `.choose` and `Classical.epsilon` in definitions. So:
  - (4.1) is stated as existence and (4.2) as uniqueness.
  - Ω(v) and prob(v) of (4.3) take the measure as an argument: for every regular Borel probability measure μ on S(v)
    with ∫ c_X dμ = ord_v(X) for all local X. Alternatively Ω(v) is defined without a choice as the set of points of
    S(v) in the support of every such μ, which (4.1), (4.2) identify with the support of the unique one.
  - (6.4) and (7.1), (7.2) are stated for every family p of packages together with its matching property, passed as a
    hypothesis, as filed ("for every choice p as in (6.3)"). The filed statuses ask exactly this: the terms of (6.4),
    of the equivalence in (7.1) and of (7.2) take the statement of (6.3) and nothing else.
- **C5, universes.** The library's package type (`EvalPack.Ω`) lives in `Type 1`, and (6.3) quantifies over every
  strict W of one universe. The design fixes the universe of Ω so that the route's Ω(v), a subtype of
  `W.C.Ob → ℝ`, is a package, and says so once in the Conventions.
- **C6, the cited declarations not at the pin.** The route of (1.1)(a) cites
  `CategoryTheory.Subobject.epi_ofLE_sup_comp_π` and `CategoryTheory.Subobject.kernelSubobject_ofLE_sup_comp_π`
  (TauCeti/CategoryTheory/Abelian/Subobject/SecondIsomorphism.lean). That file and both names are absent from the
  pinned Tau Ceti: its `Abelian/Subobject/` folder holds only Coatom.lean and Modular.lean. The design routes (1.1)(a)
  through what the pin has:
  - `TauCeti.ExactStructure.exists_conflation_comp` and `exists_conflation_comp'` (Exact/BaseChange.lean);
  - `TauCeti.ExactStructure.exists_conflation_comp_of_conflation` and the 3 × 3 lemma (Exact/ThreeByThree.lean),
    for the conflations of `TauCeti.ExactStructure.abelian`;
  - or Mathlib's pullbacks of monomorphisms in an abelian category.

  The filed reference to `TauCeti.OrderUnit.stateSpace` is at TauCeti/Analysis/Normed/Order/StateSpace.lean (not
  StateSpace/Basic.lean); it is comparison only.
- **C7, citing the suppliers.** All seven family suppliers are board-only: none is on main, in an open roadmap pull
  request or in the merge order. ConvexAnalysisAndDuality is on main.
  - Translate the filed forms as the CoherentArithmeticCategories brief does (its C4):
    - "AbelianCategoriesWithLength Part I §n(x)" becomes AbelianCategoriesWithLength §n(x);
    - "AbelianCategoriesWithLength Part II §4(…)" becomes AbelianCategoriesWithLengthPartII at the id its design gives
      filed §4 (that brief recommends 4.4, so §4(b)(ii) is 4.4(b)(ii));
    - "AbelianCategoriesWithLength Part II §3 (closing remark)" becomes AbelianCategoriesWithLengthPartII 1.1(i),
      where that brief's C3 moves the remark on factors;
    - "TensorAbelianEnvelopes Part I / Part VI §n(n.m)" becomes TensorAbelianEnvelopes / TensorAbelianEnvelopesPartVI
      n.m;
    - "FunctorsOnRankUltraproducts Part IV §5(5.1)(x)" becomes FunctorsOnRankUltraproductsPartIV 5.1(x);
    - "CoherentArithmeticCategories Part I §n(n.m)" becomes CoherentArithmeticCategories n.m;
    - "PlacesAndFreshTilts Part I / Part II §n(n.m)(x)" becomes PlacesAndFreshTilts / PlacesAndFreshTiltsPartII n.m(x).
  - While a supplier is board-only, follow the board's convention for such suppliers at the time of the design.
    Never move a citation off its Needs line to hide an edge. When a supplier becomes a roadmap pull request, sign
    its citations with §. ConvexAnalysisAndDuality is cited signed (§6.1).
  - Re-check every id against the suppliers' designs when they exist.
- **C8, the addition of (4.1) is a supplier addition.** The barycentre statement in the Needs of (4.1) is addressed
  to ConvexAnalysisAndDuality, Layer 6. It is recorded as an addition to that roadmap, not as a section of this one
  (Suppliers). (4.1) cites it there. Fallback in Risks R3.
- **C9, the status is worded truthfully.**
  - The formal library is read as text and never built. The eight files of C04/Eval (State, Envelope, Defs, Density,
    Law, Specialization, Flat, Tasks) were read at commit 25d68c0. Every filed Source range lands on the declarations
    it names, and none of the files has `sorry`, `admit` or an axiom. The import closure was not traced.
  - So the README says "proved in the files the Source lines name". It names what is written here:
    - the addition of (4.1) and its route;
    - the identification in (1.2)(a);
    - the comparisons of (1.1) and of §8;
    - G1 and G2.
  - The library proves the barycentre step only for ℝ^Ob(C) with its coordinates (Law.lean, `exists_law`), not the
    general addition.
- **C10, quotients by 0 and width 0.** (5.1)(b), (5.4) and (7.1) read a quotient by 0 as 0, as the library does. At
  width 0 every object killed at 0 is 0, so both sides vanish; say this once in the Conventions, and keep the s ≥ 0
  hypotheses as filed.

## Final targets

Notation as in the filing (PlacesAndFreshTilts' notation; C2). W, V are strict coherent arithmetic categories with
additive categories with cuts C; v, w are places of weight n; "local" and "killed at s" are at the place named.

**Headlines.**

1. **(6.3) First headline (6.3(a)).** There is a function p assigning to every strict W and every place v of W a
   package of evaluations p(W, v) (6.1) such that, for all strict W, V, every map F : W → V
   (CoherentArithmeticCategories 1.13) and all places v of W and w of V that F respects (PlacesAndFreshTilts 7.8),
   p(W, v) and p(V, w) match along F (6.2). A package at v is:
   - a compact Hausdorff space Ω with its Borel σ-algebra;
   - a regular Borel probability measure λ on Ω, positive on nonempty open sets;
   - a map ω ↦ ℓ_ω into the local lengths on C.

   These satisfy (6.1)(i)–(x): locality exactly at the local objects; continuity of ω ↦ ℓ_ω(U); separation of points
   by the lengths of local objects; ∫ ℓ_ω(U) dλ = d(U)/n for U ≤ [X], X local; ℓ_ω(tape_h) = h; the bundle rule;
   positivity on tensor products; the cross inequalities; ℓ_ω(spec_h(A, R)) = h·len R and
   ℓ_ω(spec_h(A, R)·U) = len R·ℓ_ω(U) for (A, R) in Dom, B a bundle and U ≤ [red_h(B)]. Matching along F means a
   continuous surjection f : Ω_q → Ω_p carrying λ_q to λ_p with ℓ^p_(f ω)(U) = ℓ^q_ω(F(U)) for U ≤ [X], X local at v.

   Locator: filed (6.1)–(6.3); OAI26lib C04/Eval/Defs.lean (`EvalPack`, `EvalPack.Match`, `EvalTheory`),
   Specialization.lean (`pack`, `match_pack`, `eval`). Compare M3 Theorem 6.66 (p. 589).
2. **(7.2) Second headline.** For every family p as in (6.3) (C4), every strict W, every place v and every d ≥ 0, with
   "flat at width d" as in (7.1) (killed at d, and ℓ_ω(X ⊗ Y) = ℓ_ω(X)·ℓ_ω(Y)/d for all Y killed at d and all
   ω ∈ Ev(v)):
   - (a) red_d(A)/spec_d(A, R) is flat at width d for (A, R) in Dom;
   - (b) red_d(A) is flat at width d for a bundle A;
   - (c) flatness at width d passes along isomorphisms;
   - (d) the tensor product of two objects flat at width d is flat at width d;
   - (e) if X is flat at width d and f is a mono with target killed at d, then 1_X ⊗ f is mono;
   - (f) if X is flat at width d and (f, g) is exact with the target of g killed at d, then (1_X ⊗ f, 1_X ⊗ g) is
     exact (and the library's weaker rule, asking also the source of g killed at d, follows);
   - (g) ℓ_ω([X]·U) = ℓ_ω(X)·ℓ_ω(U)/d for X flat at width d, A killed at d, U ≤ [A] and all ω.

   Locator: filed (7.1), (7.2); OAI26lib C04/Eval/Flat.lean (`Flat`, `FlatOps`, `EvalFlatTheory`),
   Specialization.lean (`flat_iff`, `detect`, `mono_flat`, `exact_flat`, `flat_mul`, `evalFlat`). Compare the remark
   after M3 Definition 5.18 (pp. 494–495).

**Main theorems of the layers** (final targets of their layers, stated as filed):

3. **(2.6), (2.7) Extreme local states cross.** A local state L at v such that every homogeneous semilength G ≤ c·L
   (some c ≥ 0) is a real multiple of L satisfies s·L(X ⊗ Y′) ≤ L(X)·L(red_s(Y)) and
   L(X)·L(red_s(Y′)) ≤ s·L(X ⊗ Y) for all s > 0, X killed at s, Y local and Y′ = tail_s(Y). Every extreme point of
   the convex set states(v) is such a state, so lies in crossing(v). Locator: Envelope.lean (`IsState.crosses`,
   `convex_states`, `extreme_subset`).
4. **(2.8) Compactness.** states(v) is closed and compact in ℝ^Ob(C), crossing(v) is compact, and ord_v lies in the
   closed convex hull of crossing(v). Locator: Envelope.lean (`closed_states`, `compact_states`, `compact_crossing`,
   `ordinary_hull`).
5. **(3.2), (3.5) Product approximation and density.** For X, Y local and ε > 0 there are s > 0 and a local Z with
   |L(X)·L(Y) − s·L(Z)| ≤ ε for every crossing state L, and L(Z) = 0 whenever L(X ⊗ Y) = 0. The closed linear span
   of the coordinates c_X (X local) is all of C(S(v), ℝ). Locator: Density.lean (`approx_pair`, `mem_span`,
   `continuousMap_induct`).
6. **(4.1), (4.2) The representing measure.** There is a regular Borel probability measure μ on S(v) with
   ∫ ω(X) dμ = ord_v(X) for every object X. Any two regular Borel probability measures on S(v) with these integrals
   for all local X are equal. Locator: Law.lean (`exists_law`, `eq_law`).
7. **(4.3), (4.4) Local evaluations and restriction.** For such a μ:
   - Ω(v) = supp μ is compact Hausdorff;
   - the restriction prob(v) is a regular Borel probability measure, positive on nonempty open sets, with integrals
     ord_v.

   For a map F : W → V respecting places v, w:
   - X ↦ ω(F(X)) defines a continuous pull_F : S(w) → S(v) carrying law(w) to law(v) and supports into supports;
   - the induced res_F : Ω(w) → Ω(v) is continuous, carries prob(w) to prob(v), and is surjective.

   Locator: Law.lean (`compact`, `map_prob`, `avg_prob`, `pull`, `continuous_pull`, `map_pull`, `mapsTo_pull`,
   `restrict`, `map_restrict`, `surjective_restrict`).
8. **(5.4) Flatness at a point.** For a point ℓ at v (5.1)(a):
   - the doubling criterion: for Y killed at 2s with d(Y) = 2·d(red_s(Y)), red_s(Y) is flat at (ℓ, s);
   - Q_s(A, R) and red_s(A) are flat at (ℓ, s);
   - cuts of flat objects: ℓ([X]·U) = ℓ(X)·ℓ(U)/s;
   - rectangles: ℓ(spec_s(A, R)·U) = ℓ(spec_s(A, R))·ℓ(U)/s for U ≤ [red_s(B)].

   Locator: Specialization.lean (`flat_of_double`, `flat_Q`, `flat_red`, `full_mul`, `rectangle`).
9. **(6.4) The interface of a chosen family.** For every p as in (6.3), the rules (6.4)(a)–(l) at every place,
   including the restriction maps res′_F of (l). This is the interface that the collection's later parts take as
   their hypothesis. Locator: Defs.lean (the theorems after `evalPack`, and `exists_eval`, `len_eval`).

**General statements (written here; not in the library).**

10. **G1 (item 1.1(e)): the existence forms in every abelian category.** Let 𝒜 be an abelian category in Mathlib's
    sense and read SES(A, X, B) as "there is a short exact `ShortComplex` A → X → B".
    - (i) SES(A, X, B) and SES(D, X, E) give objects R, S, T, U with SES(R, A, S), SES(T, B, U), SES(R, D, T) and
      SES(S, E, U), the four sequences fitting into a commutative 3 × 3 diagram with the two given ones.
    - (ii) SES(A, B, D) and SES(B, X, E) give Z with SES(A, X, Z) and SES(D, Z, E).

    The filed (1.1)(a), (b) for abelian categories with cuts are the case 𝒜 = C, through AbelianCategoriesWithLength
    §3(g). Clause (ii) is the abelian case of `TauCeti.ExactStructure.exists_conflation_comp`, with
    `TauCeti.ExactStructure.abelian_conflation_iff_isKernelCokernelPair`, so it is a citation. Clause (i) is proved
    here (C6). The filed route already passes through Mathlib's abelian structure, so the general form costs
    nothing, and the library has no existence form of the second isomorphism theorem for two subobjects (report).
11. **G2 (items 4.4(e) and 6.3(b)): restriction is functorial.** Let V′ be a third strict category with a place u,
    and let F : W → V, G : V → V′ and H : W → V′ be maps that respect the places (v, w), (w, u) and (v, u), with
    c_H(X) = c_G(c_F(X)) for every object X of W.C. Then pull_H = pull_F ∘ pull_G on S(u) and res_H = res_F ∘ res_G
    on Ω(u). If a map W → W respects (v, v) and is the
    identity on objects, its pull and its res are identities. The packaged form 6.3(b): there are packages p(W, v) as
    in (6.3) and, for every F respecting places, a matching map f_F (6.2) with f_H = f_F ∘ f_G under the same
    hypothesis, and f_F = id when c_F is the identity on objects.
    - Route: pull_F is precomposition with c_F on objects (4.4)(a), so the identities hold on S(·) and then on the
      supports. The packages of the route of (6.3) with f_F = res_F give 6.3(b).
    - It is stated with a hypothesis on object functions, so it needs no composite of maps from
      CoherentArithmeticCategories.
    - The filing's description of use builds categories of restriction families from these packages, and a category
      needs exactly this composition law. The filed (6.3) and (6.4)(l) stay as filed: for an arbitrary family p no
      composition law holds.

## Suppliers

None is in the merge order yet; all must precede this roadmap. Placement is the intake's task. Every item below
exists in the supplier's filed text with the content used (report, "Supplier contracts").

- **AbelianCategoriesWithLength** (design #46901, board-only): §1(b), (c) (exactness, mono, epi; subobjects and the
  abelian case); §2(h) (subobjects and quotients); §3(d), (e) (factorisation, induced morphisms), §3(g) (abelian
  categories with cuts are abelian categories in Mathlib's sense).
- **AbelianCategoriesWithLengthPartII** (design #46900, board-only):
  - filed §4(a), local lengths, which its brief recommends as 4.4(a);
  - §4(b)(i), the charge of an additive function (4.4(b)(i));
  - §4(b)(ii), the local length attached to a nonnegative function additive on a class closed under sums,
    subobjects and quotients (4.4(b)(ii)). This is the passage from a semilength to ℓ_L in (1.3)(a) and from a local
    state to its evaluated length in (6.3).
  - The remark on factors, filed at the close of §3, which its brief moves to 1.1(i).
- **TensorAbelianEnvelopes** (design #47178, board-only): 1.4 (RightExact), 2.2 (first rules for rectangles), 3.2
  (flat objects keep exact pairs, monos, epis and short exact pairs), 3.3 (biexactness and right exactness), 3.11
  (the kernel of a tensor product of epis).
- **TensorAbelianEnvelopesPartVI** (design #47224, board-only): 1.3–1.5 (a local length along an arrow: images,
  kernels, exactness).
- **FunctorsOnRankUltraproductsPartIV** (design #48054, board-only): 5.1(ii) (the local length of a sum), 5.1(iv)
  (local lengths of quotients and cells). Its brief already lists this target.
- **CoherentArithmeticCategories** (design #47273, board-only):
  - 1.1, coherent structures, with bundles, torsion and the epi from a bundle;
  - 1.5, rational cuts and degree;
  - 1.9, strict;
  - 1.13, maps;
  - 2.3, degree, additivity and the degree of sub- and quotient objects;
  - 2.4, equal generic image: d ≥ 0 on torsion cuts, and strictly increasing there;
  - 2.5, generic isomorphisms;
  - 2.6, bundles;
  - 2.8, tensor products, d(A ⊗ X) = r(A)·d(X) for a bundle A and a torsion X.
- **PlacesAndFreshTilts** (design #47846, board-only): 1.1 (places), 1.3–1.5 (shifts and twists), 2.1 (steps), 2.3
  (powers), 2.4 (killed objects), 2.5 (local objects form a Serre class), 3.1 (the tape), 3.2 (reductions), 3.3
  (reduction of arrows and right exactness), 3.4 (tensor products and shifts), 3.5 (iterated reductions), 5.3 (the
  subdivision sequence), 7.7 (Dom), 7.8 (maps respecting places).
  - Its brief's consumer line for this target omits 3.5. The filed (5.2)(c) and (5.4) need red_s ∘ red_t = red_min(s,t)
    from 3.5; noted for that design.
- **PlacesAndFreshTiltsPartII** (design #47845, board-only): 1.2(a), (c) (specialization: degree of a specialized cut,
  compatibility of widths), 1.3 (the exchange law and the degree of a product with a specialized cut), 3.1(b)
  (transport of places: maps respecting places keep and reflect killed and local objects, tapes, reductions and
  powers). Its brief lists exactly these.
- **ConvexAnalysisAndDuality** (on main): §6.1, Choquet's theorem for compact *metrizable* convex sets, is the nearest
  statement but does not apply. S(v) need not be metrizable (C3), and the measure of (4.1) is not asked to be carried
  by the extreme points.
  - **Addition (C8), addressed to its Layer 6 as a new item.** Let E be a Hausdorff locally convex real topological
    vector space and F ⊆ E compact. Every point x of the closed convex hull of F is the barycentre of a regular Borel
    probability measure μ on F: ∫ φ dμ = φ(x) for every continuous linear φ on E. In particular, if K ⊆ E is compact
    convex and F ⊆ K is closed and contains the extreme points of K, every x ∈ K is such a barycentre.
  - The route is the filing's: the set of barycentres is convex, contains F and is closed by compactness of
    `ProbabilityMeasure F`; regularity comes from `Measure.exists_regular_eq_of_compactSpace`; the second sentence is
    Krein–Milman. The standard reference is Phelps, *Lectures on Choquet's Theorem*, Proposition 1.2 (Phe01,
    uncertified).
  - **Searched, not found** (report): Mathlib has only the converse direction (`Convex.integral_mem`: an integral lies
    in a closed convex set). Tau Ceti has no barycentre or representing-measure statement. No roadmap on main or at
    an open head states it:
    - ConvexAnalysisAndDuality §6.1 is metrizable, and its boundary list puts non-metrizable Choquet theory
      (Bishop–de Leeuw, maximal measures) beyond it;
    - SmoothRepresentationsOfLocalGroupsPartII §1.2 is Milman's converse, about extreme points, not measures;
    - OperatorAlgebraDynamics D7 builds barycentres only for KMS state spaces;
    - HankelForms, moment problems and OneParameterSemigroups have other representing measures.
- **Mathlib** (all present at the pin; report):
  - `closure_convexHull_extremePoints`, `Set.extremePoints`, `isCompact_pi_infinite`;
  - `ContinuousMap.subalgebra_topologicalClosure_eq_top_of_separatesPoints`;
  - the instance `CompactSpace (ProbabilityMeasure E)`, `ProbabilityMeasure.continuous_integral_continuousMap`;
  - `Measure.exists_regular_eq_of_compactSpace`, `Measure.ext_of_integral_eq_on_compactlySupported`;
  - `Measure.isClosed_support`, `Measure.support_mem_ae_of_regular`, `Measure.mem_support_iff_forall`;
  - `Measure.IsOpenPosMeasure`, `Continuous.ae_eq_iff_eq`, `integral_eq_zero_iff_of_nonneg`;
  - `Measure.InnerRegular.map_of_continuous`, `Measure.InnerRegularWRT.comap`, the `Regular` instance from
    `InnerRegularCompactLTTop` on an R1 Borel space;
  - `MeasurableEmbedding.map_injective`;
  - for comparison, `LinearMap.quotientInfEquivSupQuotient` and `Submodule.quotientQuotientEquivQuotient`.
- **Tau Ceti** (present at the pin):
  - `CategoryTheory.ObjectProperty.IsAdditiveOn`;
  - `TauCeti.ExactStructure.abelian`, `abelian_conflation_iff_isKernelCokernelPair`, `exists_conflation_comp`,
    `exists_conflation_comp'`, `exists_conflation_comp_of_conflation`;
  - `MeasureTheory.Measure.support_map_eq_closure_image`;
  - for comparison, `TauCeti.OrderUnit.stateSpace`.

  Not at the pin: the two second-isomorphism declarations of C6.

## Consumers

- **The collection's later parts on degrees of evaluation kernels and on killed objects flat at a width** (not filed
  on the board). By the filing they take (6.4) and (7.2) as their hypotheses on the chosen packages. M3 §6.8
  ("Recovering evaluation maps from their kernels", from p. 595) is the manuscript's next use of Theorem 6.66.
- **PlacesAndFreshTilts** points to this roadmap's §§5, 7 for flatness of killed objects (its §6 Compare). That is
  prose only, and no edge.
- **RankAndOrderOfVanishing** (open roadmap pull request) is the end goal the filing names. It already stands at line
  61 of ORDER.txt, where none of this roadmap's suppliers is yet, so it is prose only and never cites this roadmap on a
  Needs line.

## Sources

All three are recorded in `packages/LocalEvaluationStates/sources.toml`. Nothing is requested in needs-references.

- **OAI26lib**: the formal library in the authors' repository openai/math, folder
  lean/OAI/NumberTheory/BSD/RADCOM/C04/Eval, at commit 25d68c0 (Apache-2.0, author-page, certified; keyed by
  State.lean; the same key name as in the PlacesAndFreshTilts and CoherentArithmeticCategories packages). Files:
  - State.lean (§1);
  - Envelope.lean and Defs.lean (`Crosses`) (§2);
  - Density.lean (§3);
  - Law.lean (§4);
  - Specialization.lean (§§5–7);
  - Defs.lean (§6);
  - Flat.lean (§7);
  - Tasks.lean, which states nothing.

  Machine-written and not refereed; read as text, never built. Every filed Source range lands on the declarations it
  names (report).
- **OAI26RHE** (M3): OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI
  Math Release preprint, December 19, 2026 edition, same repository and commit (Apache-2.0, author-page, certified; the
  same file as the key OAI26RHE of the sibling packages). Printed pages equal page positions. Cited for:
  - §6.7 (pp. 589–595): Definitions 6.64, 6.65 and Theorem 6.66 (p. 589), the proof of Theorem 6.66 (pp. 590–594),
    Definition 6.67 (p. 593), Definition 6.68 (p. 594);
  - Definition 5.18 with the paragraph after it (pp. 494–495).

  Compared only (§8); no statement rests on it.
- **Phe01**: R. R. Phelps, *Lectures on Choquet's Theorem*, 2nd ed., Lecture Notes in Mathematics 1757, Springer,
  2001, Proposition 1.2. Paywalled, recorded `uncertified` and cited by its locator only. It is the standard reference
  for the addition of (4.1), which carries its own route.

## Risks

- **R1, every family supplier is board-only and blocked.** Seven designs must land first, and their ids are not final.
  The design cites them in the translated forms (C7) and re-checks every id once their designs exist. If a supplier
  renumbers a cited item, this roadmap follows that design.
- **R2, the acceptance test depends on the family's vocabulary.** Every filed statement needs a strict coherent
  arithmetic category, a place and local lengths. Defining them here would plan CoherentArithmeticCategories,
  PlacesAndFreshTilts and AbelianCategoriesWithLengthPartII again. Until their `Suggested.lean` files are in pull
  requests, this `Suggested.lean` can state only what the pins support: G1, and the addition of (4.1) if R3's fallback
  applies. The headlines (6.3), (7.2) wait for the vocabulary.
- **R3, the addition must be accepted by ConvexAnalysisAndDuality.** That roadmap is on main and its boundary list puts
  non-metrizable Choquet theory beyond it. The addition is narrower: no extreme-boundary measure, no maximality. The
  design words it that way and records it as an addition to Layer 6. If the roadmap declines it, the fallback is the
  filing's own: state it here as a written-here lemma of Layer 4 (4.1(b)), general mathematics with its route, citing
  Phe01.
- **R4, cited declarations absent at the pin (C6).** The route of (1.1)(a) must be rebuilt from the exact-category
  tools at the pin. They suffice, as the 3 × 3 lemma and the Noether conflations give both orders of the two
  subobjects, but the design writes that route out.
- **R5, chosen data (C4).** law(v), the chosen packages and their restriction maps are choices in the library. A
  design that defines them by a choice operator in `Suggested.lean` is refused by the gate.
- **R6, universes (C5).** A package type in a fixed universe that is too small for the route's Ω(v) makes (6.3)
  unprovable as stated. The design must check the universe of `W.C.Ob` against that of Ω.
- **R7, the formal library is machine-written.** The filing writes every route out. I checked these steps against the
  items they cite; each follows:
  - the convex-combination step of (2.7);
  - the telescoping sums and the error bound of (3.2);
  - the closure-under-products argument of (3.5);
  - the compactness argument of the addition;
  - uniqueness (4.2) from density;
  - surjectivity in (4.4)(c) from compactness of the image of the support;
  - the zero-variance step of (6.3)(ix);
  - detection in (7.2)(e).

  Nothing rests on the library being correct.
