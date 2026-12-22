Verdict: part-ii
Name: ExtractionOfGaussianFlagsPartII
Base: ExtractionOfGaussianFlags
Owner: none

## Scope

This is Part II of ExtractionOfGaussianFlags, a family of six parts filed as board targets
#42163–#42168. Part I (#42163) is claimed and has no triage file yet; Parts III–VI are available.
The filed text (`packages/ExtractionOfGaussianFlagsPartII/filed.md`) is the specification. The report
(`reports/TARGET-ExtractionOfGaussianFlagsPartII.md`) records the searches and the checks of the
filed mathematics.

The part continues its base in the base's own direction. Part I states the vocabulary: bands,
tight sectors and vertical arrows (pass, unit, the axioms called bound and width here), windows and
live cuts, stacks, recipients and equipped objects, the constants ledgerD and iterCap. It also
states the fields of the first half of the solver, among them Writes and Carries (its §7(c), (e)).
This part proves Writes and Carries for every equipped object (§§11, 26(c)). It defines Gossip,
midpoint iteration to any precision (§15(c)), and proves it (§15(d)). Parts III and IV take these
from here. No roadmap on main, no open roadmap pull request, no other board target or design and
neither pinned library states any of these objects (report, "Searches").

The roadmap owns five layers, as filed and named by their mathematics:

- **Layer 1, named sizes and descent (§§1–2).**
  - §1: the order relations between ledgerD, iterCap, shelf, the Q_i, Slack_i and Cloud_i that the
    later routes use.
  - §2: descent and selection over G-moderate ranges, for families with values in R_H up to G-tiny
    errors (≲).
- **Layer 2, tight sectors, lists and flag addition (§§3–8).**
  - §3: tolls; closure of tight sectors under ⊓ and ⊔; legality of pass on tight sectors; joins
    over small types.
  - §4: an arrow carried onto a stack.
  - §5: lists of sectors, ready and clean lists, and their bill.
  - §6: lists that read integral flags; gates, form, decode and encode.
  - §7: weaves and merges, where a merge of two lists reads the sum of their flags.
  - §8: the bill of a merge is at most the sum of the bills, up to ≲.
- **Layer 3, iteration and prefix sums (§§9–11).** Braided maps and the execution of list programs
  on a depth complete object (§9). Accumulation of merges (§10). Exact prefix sums, Writes (§11).
- **Layer 4, midpoints (§§12–15).** Rounded midpoint merges (§12). Coins and trails (§13). Typical
  seeds, safe trails and the ensemble (§14). Consensus and Gossip (§15).
- **Layer 5, the vertical channel (§§16–26).**
  - §16: mass and flow.
  - §17: shallow moves and the forest.
  - §18: the guard.
  - §19: load, tariff, rent and plateaus.
  - §20: existence of a plateau.
  - §21: near pairs, labels and the energy.
  - §22: the three-cell protocol.
  - §23: the drop of capacity.
  - §24: the window of a plateau and the image of a sector.
  - §25: length and cut-logic rules.
  - §26: carrying flags, Carries.

The dependencies force this order. Layer 3 runs merges (Layer 2) on the descent of Layer 1.
Layer 4 runs rounded merges through Layer 3's execution. Layer 5 grows its forest by §9(b) and
reads flags through §§3–4 and 6. The arrangement is not a source's chapter order. The design keeps
it.

Boundaries. These are owned elsewhere and imported by name and section, never restated:

- **ExtractionOfGaussianFlags (Part I):** §3(a)–(c), §4, §5(a)–(b), its Constants, and §7(c)–(e).
- **HyperfiniteLengthCategories (HLC):**
  - Part I §§4–12;
  - Part II §§1–2, 5–8, 10–14;
  - Part III §§4, 7–9, 13–16;
  - Part IV §§2–4, 8–9, 11;
  - Part VI §§12–14.
- **GlobalAndLocalRegisters (GLR):** §11 (programs and depth completeness).

Comparisons only, never on a Needs line (C6):

- GraphConnectivityAndFlows §4.1 and CATZeroSpaces §2.1 (both on main);
- HLC Part VI §6(d) and §13(b);
- the planned MatroidOptimization section on the Lovász extension along chains of a lattice
  (addition A2 of HLC Part IV's triage);
- SamplingFromExpandingNets §§14(a), 15(d) (board design #42916) and MetricPoincareInequalities
  §§6(b), 7(d) (board design #42700);
- the manuscript M2.

No Needs line of this part cites Parts III–VI.

### Corrections and conventions (binding on the design)

- **C1, ids.** Each filed section number becomes the minor id: 1.1–1.2, 2.3–2.8, 3.9–3.11,
  4.12–4.15 and 5.16–5.26, with the clause letters kept. This is the convention of the triaged
  targets of the neighbouring families (HyperfiniteLengthCategories, ObstructionToMixing,
  GlobalAndLocalRegisters). The citers and the ids they use (all of them exist in the filed text):
  - Part III: §§2(d) and 15(c).
  - Part IV: §§11, 15(c), 15(d) and 26(c), with §26 also in prose.
  - Part I, in prose: §§7(b), 11 and 26(c).
- **C2, direction of supply.** Part I names this part only in prose: its Classification of §7,
  Difference (5) of its §5 and its "Located" lines. This part needs Part I; Part I never needs
  this part. Part I's §7(c) and §7(e) are definitions, and §§11 and 26(c) here prove them. The design states the two theorems
  with Part I's definitions, unchanged. Writes and Carries are not restated here; Gossip is
  defined here (§15(c)).
- **C3, constants.** §1 restates some facts that Part I's Constants already records as (C1)–(C4)
  from HLC Part II §14. One is that internal cardinality at most Cloud_i (i > 0) gives a testable
  type (§1(c), last clause; Part I (C4)). Another is the comparison of Slack_i with Q_K (§1(a)).
  The design cites Part I's Constants or HLC Part II §14 for these and keeps in §1 only the further
  named sizes: §1(b)–(g), with the products iterCap·Slack_680000000 and Q_0·Q_509999900^n.
- **C4, the Difference line of §7.** The filed line says the tightness of a merge "is §8". By §7(b)'s
  own route, a merge of clean lists is clean by §3(d), as a join of meets of tight sectors. §8
  serves another purpose. Cleanliness says that a quantity is G-tiny, which is an external
  property, so no internal induction can carry it along G-moderately many merges. §8's bound,
  summed by §2(a), is what keeps the iterated merges of §10 clean. The design words the Difference
  line this way.
- **C5, citations.**
  - **Manuscript.** M2 is cited by printed number and page, never by lines of `build/main.tex`.
    The pages, checked in the text:
    - §13 begins on p. 348;
    - Theorem 13.5, p. 350;
    - Definition 13.6, p. 351;
    - §13.2.3 begins on p. 356, and its paragraph on errors in repeated midpoint averages is on
      p. 358;
    - §13.2.8, Definition 13.15 and the paragraphs on direct decompositions and on varying the two
      endpoints, p. 375;
    - the potential function, p. 376;
    - comparing costs for the two lengths, p. 377.
  - **Library.** The formal library is cited by file path and declaration name at commit 25d68c0.
    The namespace is `OAI.NumberTheory.RankCircuits.XTR`, although the files lie under
    `EllipticRank/XTR`.
- **C6, classification lines are comparisons.**
  - **§3 and GraphConnectivityAndFlows §4.1.** Slack is submodular exactly. Tightness is
    minimality of its class in the quotient of R_H by the convex subgroup of G-tiny elements, an
    ordered abelian group. No library structure carries that quotient, so
    `TauCeti.IsSubmodular.isSublattice_minimizers` is named, not applied. §3(a)'s direct route
    stays.
  - **§§8, 12(b) and the Lovász extension.** §8 is the hyperfinite, residue-valued analogue of the
    submodular case of the planned section "the Lovász extension along chains of a lattice"
    (MatroidOptimization Layer 4, addition A2 of HLC Part IV's triage), at integral step maps. By
    HLC Part VI §12(b), merge(x, y) is the X + Y of that section. That section has finite step
    sets and values in a linearly ordered field; this part has hyperfinite step sets, legal
    families and residue sums. So it is not applied, and the design cites it by title in §8's
    Classification.
  - **§15(a) and Busemann convexity.** §15(a) is Busemann convexity at midpoints for flags. It is
    stated for segments in CATZeroSpaces §2.1 (`TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`)
    and in HLC Part VI §6(d). HLC Part VI §13(b) has the squared form. §15(a) is derived from HLC
    Part VI §13(a), as filed.
  - **SamplingFromExpandingNets and MetricPoincareInequalities.** SamplingFromExpandingNets §14(a)
    runs exact midpoint recursions of length at most t at a fast clock, with dim V moderate. §15
    here runs approximate ones of length at most iterCap from depth completeness, so its
    hypotheses differ. SamplingFromExpandingNets §15(d) and MetricPoincareInequalities §7(d)
    bound the cost of consensus along a lazy walk. §15(b) here is a different statement: the
    choice of one seed per time and vertex.
- **C7, the acceptance test.** Every carrier of Layers 1–5 comes from a roadmap that is not on main:
  R_G, legality, length categories, flags, sectors, vertical arrows and depth completeness.
  - **Supplier modules.** `Suggested.lean` imports the `Suggested` modules of HLC Parts I–IV and
    VI, GLR and Part I, if they are on main when the design is written. Then it states §§11,
    15(c)–(d), 26(c) and G1. Otherwise it records these as not statable at the pins, as the
    sibling parts do.
  - **G2.** G2 is statable from Mathlib alone and is stated in any case.
  - **Hygiene.** No sorried data, no `set_option`.
- **C8, names.** The Lean's names serve as names (filed Conventions). Four of them clash.
  - "bill" means two things here: the bill of a list (§5) and the bill of a node (§19(c)).
  - "excess" (§21(c), on pairs of sectors) clashes with HLC Part VI §13(d)'s excess(X, Y, r) on
    flags.
  - "mass" (§16, dim pass(h)/dim O) clashes with VerticalFluxReduction Part I §5(a)'s
    mass(a) = dim a.lo + dim a.hi on sectors, which belongs to the same family.
  - Q = low(c, ·) (§21(c)) clashes with HLC Part II §14's Q_i; the Lean writes `Qfee`.

  The design gives each a distinct or qualified name in the README, for example "the bill of a
  node", "the excess of a pair" and "the arrow mass".

## Final targets

Each filed section is a final target at the filed generality, with status T1 (the filed status).
The locator `filed §k(x)` is the filed section and clause. The library locators are files and
declarations of OAI26lib at commit 25d68c0, under `lean/OAI/NumberTheory/EllipticRank/XTR`
(`DAG/…`, `Transport/…`). Triage checked the routes listed in the report and found no error beyond
C4.

### The three headlines

- **H1, exact prefix sums (filed §11, id 3.11).** Let O be an object of a length category at G,
  equipped for a recipient P (Part I §5(b)). Then Writes(O) holds (Part I §7(c)): for every stack W
  of O, testable I, l ∈ ℕˢ with l ≤ iterCap, r ∈ ℤˢ with 0 ≤ r G-moderate, and legal F from I × ℕˢ
  to flags of W on [−r, r], some legal X has every X(i, t) on [−lr, lr], X(i, 0) = 0 and
  X(i, t + 1) = X(i, t) + F(i, t) for t < l. Library: `DAG/Writes.lean` (`Equipped.writes`).
- **H2, Gossip (filed §15(c)–(d), id 4.15).**
  - Definition: Gossip(O) holds when, for every n ≤ iterCap, testable I, legal a, b from ℕˢ × I to
    I, legal X from I to flags of O within [0, 1] and ε > 0 in R_G, some legal Y from ℕˢ × I to
    flags of O within [0, 1] has Y(0) = X and d(Y(t + 1, i), mid(Y(t, a(t, i)), Y(t, b(t, i)))) ≤ ε
    for t < n.
  - Theorem: if v is a vertical arrow from V to O with ledgerD ≤ G and V depth complete at
    iterCap, then Gossip(O) holds.
  - Theorem: if O is equipped for P, then Gossip(W) holds for every stack W of O.
  - Library: `DAG/Gossip.lean` (`Gossip`, `Vertical.gossip`, `Equipped.gossip`).
- **H3, carrying flags (filed §26, id 5.26).**
  - (a) and (b) are as filed: a plateau whose tokens include every entry of a family of clean
    lists, and the transfer of a legal family of integral flags into the window of that plateau,
    at every tier T with QS_100 ≤ T ≤ QS_509999900, with factor Q_0.
  - (c) If O is equipped for P, then Carries(O, P) holds (Part I §7(e)).
  - Library: `Transport/Cargo.lean` (`Vertical.chart`, `Vertical.carry`, `Equipped.carries`).

### The sections

1. **Named sizes** (filed §1(a)–(g); `DAG/Writes.lean` `iter_mod`, `DAG/Coins.lean`,
   `Transport/{Paths, Potential, Log, Descent, Cargo}.lean`). Restricted per C3.
2. **Descent over moderate ranges** (filed §2(a)–(d); `DAG/Step.lean`, `DAG/Writes.lean` `stamp`,
   `DAG/Time.lean`).
3. **Tolls, tight sectors and joins** (filed §3(a)–(d); `DAG/Tight.lean`: `toll`, `tight_iff`,
   `tight_inf`, `tight_sup`, `pass_mono`, `lift_one`, `pass_south`, `pass_north`, `send`,
   `legal_send`, `partials`, `tight_join`, `pass_join_le`; `DAG/Join.lean`: `pair`, `join`,
   `le_join`, `join_le_iff`).
4. **Focus onto stacks** (filed §4(a)–(c); `DAG/Focus.lean`: `width_mod`, `focus`,
   `Equipped.focus`).
5. **Lists and their bill** (filed §5(a)–(c); `DAG/List.lean`, `DAG/Bill.lean`).
6. **Reading and encoding integral flags** (filed §6(a)–(e); `DAG/Form.lean`, `DAG/Decode.lean`,
   `DAG/Encode.lean`).
7. **Weaves, merges and flag addition** (filed §7(a)–(b); `DAG/Merge.lean`: `weave`, `merge`,
   `weave_le`, `ready_weave`, `weave_zero`, `weave_step`; the reading clause in `DAG/Decode.lean`).
   The Difference line follows C4.
8. **The bill of a merge** (filed §8; `DAG/MergeBill.lean` `bill_merge`).
9. **Braided programs; execution of list programs** (filed §9(a)–(c); `DAG/Braid.lean`,
   `DAG/Execute.lean`).
10. **Accumulation** (filed §10; `DAG/Prefix.lean`).
11. **Exact prefix sums**: H1.
12. **Rounded midpoint merges** (filed §12(a)–(c); `DAG/Split.lean`: `roundMerge`, `ready_round`,
    `bill_round`, `near_round`).
13. **Coins and trails** (filed §13(a)–(c); `DAG/Coins.lean`, `DAG/Run.lean`).
14. **Typical seeds, safe trails and the ensemble** (filed §14(a)–(c); `DAG/Trim.lean`,
    `DAG/Safe.lean`: `trail_bill`, `safe`; `DAG/Mean.lean`).
15. **Consensus and Gossip** (filed §15(a)–(d); `DAG/Consensus.lean`: `mid_dist`, `d_via`,
    `consensus`; and H2).
16. **Mass and flow** (filed §16(a)–(c); `Transport/Through.lean`: `mass`, `raw`, `flow`,
    `raw_submod`, `flow_submod`, `flow_ge`, `flow_leg`, `flow_bound`).
17. **Shallow moves and the forest** (filed §17(a)–(d); `Transport/Spell.lean`,
    `Transport/Paths.lean`, `Transport/Forest.lean`: `trim`, `Forest`, `forest`).
18. **The guard** (filed §18(a)–(c); `Transport/Guard.lean`: `Guard`, `guard`;
    `Transport/Cheap.lean`).
19. **Load, tariff and plateaus** (filed §19(a)–(c); `Transport/Log.lean`,
    `Transport/Potential.lean`, `Transport/Cheap.lean`).
20. **Existence of a plateau** (filed §20; `Transport/Minimum.lean` `plateau`).
21. **Near pairs, labels and the energy** (filed §21(a)–(c); `Transport/Orbit.lean`,
    `Transport/Energy.lean`: `energy`, `excess`, `tangent`, `diagonal`, `discard_left`,
    `discard_right`, `comp`).
22. **The three-cell protocol** (filed §22; `Transport/Network.lean` `protocol`).
23. **The drop of capacity** (filed §23(a)–(c); `Transport/Descent.lean`).
24. **The window of a plateau; reading tokens** (filed §24(a)–(d); `Transport/Reading.lean`,
    `Transport/Capacity.lean`: `loss`, `len_loss`, `cover_loss`, `intersection_loss`,
    `space_pos`, `loss_ratio`).
25. **Length and cut-logic rules** (filed §25(a)–(d); `Transport/Capacity.lean`: `len_rule`,
    `direct_rule`; `Transport/Tiny.lean`, `Transport/Clean.lean`).
26. **Carrying flags**: H3.

### General statements beside the filed ones (principle 3)

- **G1, prefix sums along any vertical arrow.** The filing states H1 only for stacks of an
  equipped object. Its route reaches a vertical arrow by §4(c) and then uses only that arrow, the
  depth completeness of its source and the moderacy of the length. The general statement:
  - Let v be a vertical arrow from V to W at any control scale D (Part I §3(b)), with V depth
    complete at d ∈ ℕˢ (GLR §11).
  - Take testable I, l ∈ ℕˢ G-moderate with l ≤ d, r ∈ ℤˢ G-moderate with 0 ≤ r, and legal F from
    I × ℕˢ to flags of W on [−r, r].
  - Then some legal X has every X(i, t) on [−lr, lr], X(i, 0) = 0 and
    X(i, t + 1) = X(i, t) + F(i, t) for t < l.

  Route (T1), the filed route of §11 without its first step: §6(e) on I × [l + 1] (§2(b)), §10
  with len = l, m = 2r, N = 2lr, then §§7(b), 6(b)–(c) and HLC Part IV §11(a). H1 is the instance
  d = iterCap through §4(c), with l G-moderate by §1(a). G1 places Writes beside §15(d) and §26(b),
  which the filing already states for any arrow. The Lean proves it inside `Equipped.writes`,
  after `Equipped.focus`, and names no separate declaration.
- **G2, consensus in a midpoint-convex space.** §15(b) is the residue form, over testable seed
  types and legal families of flags, of a statement about any pseudometric with midpoints. The
  general statement:
  - Let K be a linearly ordered field and X a set with d : X × X → K. Assume d(x, x) = 0,
    d(x, y) = d(y, x) and d(x, z) ≤ d(x, y) + d(y, z). Let m : X × X → X satisfy
    d(m(x, y), m(a, b)) ≤ (d(x, a) + d(y, b))/2.
  - Let S be a finite nonempty type, with avg the uniform average over S. Let I be any type,
    n ∈ ℕ, 0 ≤ r ∈ K, a, b : ℕ → I → I and x₀ : I → X.
  - Let Y : ℕ → I → S → X satisfy Y(0, i, s) = x₀(i) and, for t < n and every i,
    avg_s d(Y(t + 1, i, s), m(Y(t, a(t, i), s), Y(t, b(t, i), s))) ≤ r.
  - Then some σ : ℕ → I → S makes Z(t, i) = Y(t, i, σ(t, i)) satisfy Z(0) = x₀ and
    d(Z(t + 1, i), m(Z(t, a(t, i)), Z(t, b(t, i)))) ≤ (1 + 4n)·r for t < n.

  Route (T1), the filed route of §15(b) for finite averages.
  - Put g(t, i, s) = avg_u d(Y(t, i, s), Y(t, i, u)).
  - By the midpoint hypothesis and the triangle inequality,
    avg_s g(t + 1, i, s) ≤ 2r + (avg_s g(t, a(t, i), s) + avg_s g(t, b(t, i), s))/2.
  - So avg_s g(t, i, s) ≤ 2t·r, by induction on t for all i at once. I need not be finite.
  - Choose σ(t, i) minimising g(t, i, ·) (Mathlib `Finite.exists_min`).
  - Average the triangle inequality through Y(t + 1, i, s) and the midpoint at s. This gives
    g(t + 1, i, σ) + r + (g(t, a, σ) + g(t, b, σ))/2 ≤ 2n·r + r + 2n·r.

  Checks:
  - X a normed space over ℝ with m(x, y) = (x + y)/2 is an instance.
  - So is a CAT(0) space with m(x, y) the point at time 1/2 of a geodesic segment from x to y.
    The midpoint hypothesis is `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` at
    t = 1/2.
  - For S a point the statement is trivial, with σ constant.

  The flag case (§15(b)) is not an instance: its averages are residue averages over testable,
  not finite, types, and its σ must be legal. So §15(b) stays a final target as filed, and the
  design gives it G2's route. MetricPoincareInequalities, SamplingFromExpandingNets, CATZeroSpaces
  and the libraries do not state G2 (report). G2 is statable at the pins from Mathlib alone (C7).

## Suppliers

On the board. Each must precede this roadmap in the merge order; none is in
`merge-order/ORDER.txt` yet.

- **ExtractionOfGaussianFlags** (Part I, target #42163, claimed; the base). Its issue text (data) was
  read for each item below, and the definitions agree with the filed uses.
  - §3(a) bands and tight sectors.
  - §3(b) vertical arrows, with the legality, lattice and ontoness axioms of pass, unit, bound and
    width.
  - §3(c) windows, their objects and live cuts.
  - §4: stacks.
  - §5(a)–(b): recipients, and equipment (ledgerD ≤ G < H, and depth completeness at iterCap).
  - Constants: ledgerD = QS_510000000 and iterCap = Slack_680000000, with (C1)–(C4).
  - §7(c) Writes, §7(d) apart, bad, literals and FlagTransfer, §7(e) Carries.

  Part I's leakage D(U, V) = dim U − dim(U ⊓ V) equals this filing's D(a, b) = dim(a ⊔ b) − dim b by
  the modular law (HLC Part III §7). The design states one form and cites the identity.
- **HyperfiniteLengthCategories** Parts I–IV and VI (designs #42849, #42868, #42875, #42876,
  #42895). Every cited section and clause letter was checked against their filed texts.
  - Part I: §5 transfer, §10(b) plots over probes, §11 closure rules; §§4–12 for internal types,
    testable types and legal families.
  - Part II: §1 the relations; §2 scales and moderate and tiny elements; §§5–6 R_G, val, res and
    √; §7 legal residue families and small types; §8(a), (e), (f) ε_G, extrema and legal
    selection; §10(b), (d) internal means; §11(d); §12(a)–(d) residue sums and averages;
    §13(b), (c), (e) telescoping; §14 the sequences Q_i, QS_i, Slack_i, Cloud_i with K = 510000000.
  - Part III: §4 length categories; §§7–9 modularity, leakage and subobjects; §§13–14
    isomorphisms and subquotients; §§15–16 products and joins (§16(d)).
  - Part IV: §§2–4 flags, cuts, +, shift and scale (§4(d)); §§8–9 frames, codes and the joint
    frame; §11(a) X + Y = Y + X.
  - Part VI: §12(a)–(d) integral flags, step families and floors; §13(a)–(b) d and mid; §14(a)
    sectors, up, down and through.

  The triages of Parts IV and VI list this part as a consumer with these ids. Part I's triage
  omits it from its consumer list (report).
- **GlobalAndLocalRegisters** (design #42955): §11, lattice programs and depth completeness. Its
  triage lists this part as a consumer of §11.

On main (comparisons, C6; no addition requested):

- **GraphConnectivityAndFlows** §4.1: `TauCeti.IsSubmodular` and
  `TauCeti.IsSubmodular.isSublattice_minimizers` (`TauCeti/Order/Lattice/Submodular.lean`, read at
  the pin).
- **CATZeroSpaces** §2.1: `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`
  (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`, read at the pin); G2's CAT(0) check.

Mathlib, at the pin (each name checked):

- `Real.log_le_sub_one_of_pos` (§19(a), transferred) and `Real.add_one_le_exp`;
- `Finite.exists_min` (G2).

The filing asks no supplier for an addition, and triage records none. It names only the
classification comparisons above.

Merge order: after Part I, HLC Parts I–IV and VI, and GLR (and so after their own suppliers).
Before Parts III and IV.

## Consumers

These board targets cite this part, by the filed ids (read from their issue texts, data):

- **ExtractionOfGaussianFlagsPartIII** (#42165): §15(c), Gossip (in its Needs of §§5–8, 11 and 17),
  and §2(d), propagation over a G-moderate range (in its Needs of §§6, 7, 12 and 14). Both are
  quoted in its notation paragraph, and the quotes agree with the filed statements here.
- **ExtractionOfGaussianFlagsPartIV** (#42166): §§11, 15(c), 15(d) and 26(c). Its §20 derives Part
  I's Fields(O, P) from equipment and the absence of a port, using Writes, Gossip and Carries from
  here.
- **ExtractionOfGaussianFlags** (Part I, #42163): §§7(b), 11 and 26(c), in prose only (C2).

Through Part IV, ExtractionOfGaussianFlagsPartVI (#42168) uses Writes and Carries as fields of
Fields(O, P) (Part I §7(f)), and cites Part I for them, not this part. VerticalFluxReduction Parts
I–III (#42191–#42193) apply the solver's statement (Part I §8) and cite nothing here. The top-level
statements TateShafarevichFiniteness, RankAndOrderOfVanishing and ZerosOfEllipticLFunctions reach
this part only through Parts I and IV–VI.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, preprint (M2), `paper.pdf` in the authors' repository openai/math at commit 25d68c0.
  Apache-2.0, licence class author-page, certified in `sources.toml` under the family's key.
  - Locators, checked in the text, with printed pages equal to page positions: C5's list. Theorem
    13.5 is the manuscript form of the family's headline.
  - Every filed comparison was read against the text and agrees: the comparator rule; the common
    coin and the zero-score replacement of §13.2.3; the tree of depth T12, the amplified slacks
    and the potential of §13.2.8.
  - It is a comparison only.
- **OAI26lib.** The formal library of openai/math, `lean/OAI`, at commit 25d68c0. Apache-2.0,
  machine-written, not refereed; licence class author-page, certified.
  - Keyed by `EllipticRank/XTR/DAG/Writes.lean`.
  - Seventeen more files of `XTR/DAG` and `XTR/Transport` were read at the same commit: Gossip,
    Consensus, Tight, Join, Merge, MergeBill, Focus, Split and Safe; Cargo, Minimum, Through,
    Guard, Energy, Network, Capacity and Forest.
  - Every filed line range checked in them is a range of file lines and agrees with the
    declarations named under Final targets.
  - The other files of the Source lines were not read. The design rechecks the declarations it
    names there.
- **Roadmaps** on main: GraphConnectivityAndFlows §4.1 and CATZeroSpaces §2.1. They are cited by
  roadmap and section and are not recorded in `sources.toml`.
- No book or paper beyond these. No text is missing, so there is no `needs-references.toml`
  request.

## Risks

- **The base and the suppliers are not written.** Part I is a claimed target with no triage file.
  HLC Parts I–IV and VI and GLR are available designs. This part cites them by their filed ids,
  which their triages keep (C1 of each). The design rechecks every id against their READMEs once
  they exist. If Part I's triage changes a definition, the routes of §§3–4, 16 and 24–26 must
  follow it: the width axiom, the bound axiom, the ontoness of pass over testable families, and
  the window and live cuts.
- **The acceptance test is thin at the pins** (C7). Only G2 is statable from Mathlib alone.
  Everything else waits for the `Suggested` modules of seven family roadmaps. `Suggested.lean`
  must not fill the gap with sorried data or `set_option`.
- **Legality bookkeeping.** §3(b) extends Part I's legality of pass, which is stated over
  testable index types, to legal families over any index. The extension goes through plots over
  probes (HLC Part I §§9–10). The internal predicates of a small type, used in §3(d), need not
  form a testable type. The design must state the extension as filed and keep that route.
- **External induction.** Several routes (§§8, 10, 14(b), 15(b), 18(c)) carry G-tiny errors along
  G-moderately many steps. Each passes through a residue sum (§2(a), HLC Part II §13) or an
  attained maximum (HLC Part II §8(e)), never through an internal induction on an external
  predicate. A design that shortens these routes must keep that (C4).
- **Size.** 26 sections in five layers, Layer 5 alone eleven. The huge indices (K = 510000000,
  Slack_680000000, Cloud_685000000) enter only through the order relations of §1 and HLC Part II
  §14; nothing is computed.
- **Machine-written sources.** The library and the manuscript are unrefereed. Triage checked the
  routes named in the report and found the filed mathematics sound, with the one wording
  correction C4. No foundation far above the library is needed: every route uses Mathlib, the
  family's earlier roadmaps and earlier sections.
