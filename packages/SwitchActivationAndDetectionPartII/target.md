Verdict: part-ii
Name: SwitchActivationAndDetectionPartII
Base: SwitchActivationAndDetection
Owner: none

# Switch activation and detection, Part II: general tools on flags, operators, bundles and towers

Filed as board issue #45540. It is Part II of a six-part roadmap: Part I is the claimed target
SwitchActivationAndDetection (#45539, no file on the board yet), and Parts III–VI are the open targets
#45541–#45544. The design reads the whole filed text in `packages/SwitchActivationAndDetectionPartII/filed.md`.
This brief records the verdict and binds the design to the conventions C1–C10, the general
statements G1–G4 and the addition A1 below. The report
(`reports/TARGET-SwitchActivationAndDetectionPartII.md`) records the searches and the checks.

The most important items:
- **Part II, no merge, no duplicate.** The part restates 20 files of the collection's Lean
  development (folders `ShaFiniteness/Activation`, `Chi`, `FS`, `Gauge`, `Arch`) and cites 8 more. No
  roadmap on main, no open roadmap pull request, no board package and no other board filing restates
  any of them. The other parts of the family restate disjoint file sets.
- **C1 (ids).** The filing has one section, §1, with twelve clauses (a)–(l). Parts III–VI cite them
  as "Part II §1(x)". The design splits them into four layers. Each clause becomes a section whose
  minor id is the clause's place in the alphabet (Layer 1: 1.1, 1.2, 1.3, 1.4, 1.10; Layer 2: 2.5,
  2.6, 2.7, 2.12; Layer 3: 3.8, 3.9; Layer 4: 4.11). A Conventions table maps every filed §1(x) to its id.
- **C2 (GaussianFamiliesOfFlags is a supplier).** "The roadmap of flags and Gaussian families" of the
  filing is GaussianFamiliesOfFlags (open targets #46258 and #46259, filed after this one). Its Part I
  owns the Gaussian clipping estimate (its §4(c)(3)) that the filed route of §1(j) derives again, and
  the clip rule (its §2(c)(8)). The design cites them and does not prove them again.
- **C3 (two suppliers exist nowhere).** ArithmeticSystemsOnShiftedLattices and "the roadmap of board
  systems" are on main nowhere, in no open roadmap pull request, in no board package and in no board
  issue. The parts of GaussianFamiliesOfFlags on finite-step flags and on block decompositions are not
  filed either. The design cites all of these in prose and in contract paragraphs only, never on
  *Needs:* lines.
- **A1 (the addition is moved).** The filing asks for its addition (the projection onto an order
  interval) in ArithmeticSystemsOnShiftedLattices §3(a), which does not exist. By its mathematics it
  belongs with the other consequences of the sorting inequality of exponent 2. These are
  ContinuousRankLatticesAndFiltrationsPartIV §2.1, in open pull request #7652, which is at
  position 9 of the merge order. A1 is a new section, ContinuousRankLatticesAndFiltrationsPartIV 2.4.
- **G1–G4 (general statements, principle 3).** Each is a final target beside the filed one.
  - G1: the leakage criterion at every band radius and every pair of thresholds.
  - G2: Gaussian flags at every variance.
  - G3: extraction at every ratio K in place of 64.
  - G4: tallies along step maps of an arbitrary lattice.

## Scope

**Why `part-ii`.**
- The filing is Part II of SwitchActivationAndDetection, and it uses that roadmap's Part I only
  through its Conventions (S). (S) is the superadditivity of the pairing, pair(x, z) + pair(y, z) ≤
  pair(x ∔ y, z), and the leakage criterion's transport uses it (§1(d)).
- Part I does not cite this part (checked in its issue text). Parts III–VI cite this part. So the
  supply runs one way: Part I → Part II → Parts III–VI.
- The name is free. `roadmaps grep` finds "SwitchActivationAndDetection" nowhere on main or at an
  open head, and the name is absent from `merge-order/ORDER.txt`. On the board only this package and
  the family's issues use it.

**What this part owns.** The twelve filed clauses, in the layers of C1:
- Layer 1, calculus of flags on one presentation:
  - 1.1 wedges (§1(a));
  - 1.2 tallies (§1(b));
  - 1.3 extraction (§1(c));
  - 1.4 the leakage criterion (§1(d));
  - 1.10 opposite Gaussian flags, with the complementarity of opposite cuts (§1(j)).
- Layer 2, operators on stages and scripts:
  - 2.5 perturbation (§1(e));
  - 2.6 fresh lattices and channels (§1(f));
  - 2.7 safe and valid operators, proximity and local approximation (§1(g));
  - 2.12 the gauge and models (§1(l)).
- Layer 3, bundles and towers:
  - 3.8 balance, receipt and transfer (§1(h));
  - 3.9 weighted lattices, updates and tracks (§1(i)).
- Layer 4, folded squares:
  - 4.11 transport to the stock (§1(k)).

It owns G1–G4 as well. Files restated (OAI26lib, below `lean/OAI/NumberTheory/ShaFiniteness/`):
- `Activation/{Wedge, Tally, Extract, Criterion, Perturb, Fresh, Channels, Safe, BlockCRT, Balance,
  Receipt, Transfer}`;
- `FS/{Proximity, Transport}`;
- `Chi/{Shield, Update, Track, Opp}`;
- `Gauge/Vane` and `Arch/Model`.

Cited, not restated:
- `Gauge/Basic` (the gauge, written out in 2.12);
- `Flags/{Push, GaussianClip, ChamberLevel}`;
- `Op/{CRT, Approx}`;
- `HeckeWeil/AR/{WBT, ClipMetric}`.

All 28 files were read at commit 25d68c0. Their declarations sit at the filed locators: file line =
the line the filing gives (report, table).

**Boundaries.**
- The part does not own any of these:
  - the flag calculus of GaussianFamiliesOfFlags (C2);
  - the cut calculus, the score law, size, pair, the cone sum and displacement of
    ArithmeticSystemsOnShiftedLattices (C3);
  - the boards, stages, towers, bundles, tapes and operators of the roadmap of board systems (C3);
  - the projection onto an order interval (A1, which goes to ContinuousRankLatticesAndFiltrationsPartIV);
  - the Lovász extension along chains of a lattice (MatroidOptimization §4.7, the addition that
    HyperfiniteLengthCategoriesPartIV writes; C5).
- It does own the complementarity of the cuts of opposite atomless flags (C6). The filing assigns it
  to the board-systems roadmap and also states it here with its route. That roadmap does not exist,
  and no other filing states it.

**No merge, not a duplicate.** I compared the target, object by object, with every open target and
design on the board, with main, with the open roadmap pull requests, and with the pinned Mathlib
and Tau Ceti (report, "Searches").
- *SwitchActivationAndDetection I, III–VI* (#45539, #45541–#45544) restate other files. Part I
  restates `Cross/*`, `Activation/Route`, `Terminal/*`. Part III restates `Activation/{Eye, …, Rental}`,
  `Chi/Burst` and the accounts. Part IV restates scenes, pulses and `Chi/{Score, Dose, Pair, …}`.
  Part V restates `Activation/{Ledge, …, Proof}`, and Part VI `Assembly/*`. Parts III–VI cite this
  part, so they are consumers.
- *GaussianFamiliesOfFlags I and III* (#46258, #46259) restate `Flags/*` (Part I: Sub, Basis,
  Interval, Product, Calculus, Maps, Push, Asymptotic, CutAdd, Lives, Restrict, LivesProj,
  ProductFlag, ScoreOrder, Rescore, GaussianClip; Part III: Meter, Action, Dial, Address, Chamber,
  Rename, DialIndep and others).
  - Their §5 and §7 name this part as a consumer: "its Parts II and III, (T-a) of each" take GFF I
    §1(b)–(c), §2(a)–(c), (f), (g), §3(c) and (e), and "its Part II §1(j)" uses the sum of scores,
    the indicator test §3(a)(3) and the estimate of §4(c).
  - The one overlap of statements is the Gaussian clipping estimate. The filed route of §1(j)
    proves it again from the moment formula; GFF I §4(c)(3) states it. C2 settles it as a citation.
  - Neither part restates `Flags/ChamberLevel.lean`.
  - This is a supplier relation, not a merge.
- *PreparationAtComplexPlaces I and III* (designs #45826, #46451) are suppliers.
  - Part I supplies the warp (2.2(c)), the bound dist² ≤ 2(b − a)²·ε (2.2(d)(ii)), spectral blocks
    and the containment of masks (2.2(a)–(b)), and operators on ports (4.4).
  - Part III supplies recipes and calibration (1.1(c)–(d)).
  - Both triages list this part as a consumer.
  - PACP I's C8 notes that its "leakage" bounds (2.2(d)) and this part's Leakage predicate are
    different objects with the same word (C8 here).
- *TensorizationAndEdgeCollisions I–II*, *QuadraticDistanceLattices* (#45720), *MinimalCostLiftsPartII*
  (#45557, "leakage between points of views"), *OppositeLengthCategories* (#45683) and
  *InterpolationByReferenceFlags* (Huber penalty, clamp) share words ("clip", "leakage", "flags", "sorting")
  but plan other objects. They are neither suppliers nor consumers of these files.
- Mathlib has `Set.projIcc` and `LipschitzWith.projIcc` for linear orders only. Tau Ceti has
  `TauCeti.IsSubmodular` (on a whole lattice), the Gaussian moment formula and the density bound. No
  library declaration states a tally, a wedge integral, a leakage bound or a projection onto an order
  interval of a lattice.

### Conventions (binding on the design)

- **C1. Section ids and layers.**
  - Sections are `### L.k`. The minor id k is the place of the filed clause's letter in the
    alphabet, and L is the layer. Clause items (i), (ii), … stay as filed.

    | filed | id | layer | title |
    |---|---|---|---|
    | §1(a) | 1.1 | 1 | Wedges of opposite flags |
    | §1(b) | 1.2 | 1 | Tallies of a deficit along a flag |
    | §1(c) | 1.3 | 1 | Extraction |
    | §1(d) | 1.4 | 1 | The leakage criterion |
    | §1(j) | 1.10 | 1 | Opposite Gaussian flags |
    | §1(e) | 2.5 | 2 | Perturbation by operators of small rank |
    | §1(f) | 2.6 | 2 | Fresh lattices and channels |
    | §1(g) | 2.7 | 2 | Safe and valid operators, proximity, local approximation |
    | §1(l) | 2.12 | 2 | The gauge and models |
    | §1(h) | 3.8 | 3 | Balance, receipt and transfer |
    | §1(i) | 3.9 | 3 | Weighted lattices, updates and tracks |
    | §1(k) | 4.11 | 4 | Transport to the stock |

  - The Conventions say once that "Part II §1(x)" in the family's filings is the section of this
    table. If a check refuses ids that are not contiguous, number 1.1–1.5, 2.1–2.4, 3.1–3.2, 4.1 in
    the order of the table and keep the table.
  - The order is the one the dependencies force:
    - 1.3 uses 1.2, and 1.10 uses 1.1 and 1.4;
    - 3.8 uses 1.2;
    - no section of Layers 2 and 4 uses a section of Layer 1.
  - New clauses take the next free letter or item of their section: G1 is 1.4(v), G2 is 1.10(g),
    G3 is 1.3(b) (the filed statement becoming 1.3(a)), and G4 is 1.2(vi).
  - Layers are named by their mathematics, as in Scope. No layer is named after a chapter of M2.
- **C2. GaussianFamiliesOfFlags owns the flag calculus.** Cite GFF Part I by its filed ids. Its
  family keeps filed numbers as minor ids, and the design re-checks them against GFF's triage if
  that has landed.
  - Push, Grade, Embed and "every Grade is a Push": GFF I §2(a).
  - The maps of flags, among them push of a clip equals clip of the push (the clip rule of §1(d)):
    GFF I §2(c), clause (8).
  - Basis lattices: GFF I §1(b)–(c). The cut formula for sums and the indicator test: GFF I §3(a).
    Restriction: GFF I §3(c). Products of flags: GFF I §3(e).
  - The Gaussian clipping estimate dist(x, clip(x, −a, a))² ≤ c·10⁶·v⁴/a⁶ for displ(0, x) = c·N(0, v):
    GFF I §4(c)(3). The exact formula for dist(x, clip(x, a, b))²: GFF I §4(c)(1).
  - 1.10's `tail` is GFF I §4(c)(3) at c = rate, a = L^0.1 and v ≤ L^0.001, plus the arithmetic. The
    filed route through `TauCeti.Probability.integral_sub_pow_two_mul_gaussianReal` is GFF's route
    and is not written again here. The Lean's own `Normal.tail` calls `gaussian_clip_weighted`, the
    declaration GFF I §4(c)(3) restates.
  - Finite-step flags (Simple, SimpleOn D), the spread and its subadditivity, levels, direct metrics,
    costs and block decompositions (b.Fits, b.add, masks) are in GFF's unfiled groups ("finite-step
    flags, the layer extension, grids, rounding and density"; "direct decompositions … the flags that
    fit a decomposition"). They are named inputs (C3).
- **C3. Named inputs from roadmaps that exist nowhere.**
  - (T-a) of the filing in so far as GFF has not filed it.
  - ArithmeticSystemsOnShiftedLattices §§1–3, 5, 9, 11, 12: flags presentations, the cut calculus,
    the joint score law, size, pair, the cone sum, displacement, and the sorting inequality of
    exponent 2 for flags (its §3(a)).
  - The roadmap of board systems ((T-d)): boards, branch operators and actions, stages and towers,
    bundles with price, flows, tapes, systems of folded squares, models and recipes' facts,
    `Op/{Division, CRT}`, `Direct/Ortho`, gauges.
  - None of these is on main, in an open roadmap pull request (`roadmaps grep` on
    "ArithmeticSystemsOnShiftedLattices", "ShaFiniteness/FS", "Bundle/Stage", "Op/CRT",
    "ChamberLevel"), in a board package or in a board issue (`gh issue list --search`).
  - The design cites them in prose, in Conventions and in Exact supplier contracts. It never cites
    them on *Needs:* lines, as PreparationAtComplexPlaces' C3 does.
  - 2.12 writes out the gauge in the form used, as filed. The approximation step per branch of
    `Op/CRT.lean:132` is written out in 2.7's route, as filed.
  - SwitchActivationAndDetection Part I is board-only too. Cite it by name and "Conventions (S)".
    While it has no content pull request, *Needs:* lines name it without a section sign.
- **C4. Addition A1 goes to ContinuousRankLatticesAndFiltrationsPartIV 2.4.** See Suppliers. Until it
  is written, *Needs:* lines read "ContinuousRankLatticesAndFiltrationsPartIV Layer 2 (its section on
  order intervals)". The exact id 2.4 appears in Dependencies, routes and the supplier contract.
- **C5. The Lovász extension along chains** is MatroidOptimization §4.7, the section
  HyperfiniteLengthCategoriesPartIV adds (its design's A2, board package). Cite it on *Needs:* lines as
  "MatroidOptimization Layer 4 (its section on the Lovász extension along chains of a lattice)". This
  part does not state it again.
- **C6. The complementarity of opposite cuts is owned here (1.10).** Statement: if x ∔ y = 0 and
  displ(0, x){t} = 0, then cut(x, t) ⊓ cut(y, −t) = ⊥ and cut(x, t) ⊔ cut(y, −t) = ⊤. Its filed owner
  does not exist, and no filed GaussianFamiliesOfFlags part restates `Flags/ChamberLevel.lean`.
  - The route is T1 as filed: a common maximal flat, ω_x + ω_y = 0 almost surely, no atom at t, seen
    sets complementary up to null sets, and len strict.
  - Part III cites it as "§1(j)". The Source line names `Flags/ChamberLevel.lean:22`
    (`isCompl_cut`).
- **C7. Consumers appear only under Downstream consumers.** The supplier reader takes a roadmap named
  in a Scope sentence as a supplier. So Parts III–VI, TateShafarevichFinitenessPartII and
  TateShafarevichFiniteness are named only there.
- **C8. One name per object.** A Notation table fixes each of these against its homonym.
  - *L*: the parameter's number L (EllipticCurveTorsorPoints 1.1(a)) against the lattice L of
    filed §1(i). Rename the lattices of 3.9, for example to N, M, R, S, K.
  - *S*: a subset of indices (1.3), a lattice (3.9), a system of folded squares (4.11).
  - *T*: a map of cuts (1.3), a tower (3.9), a branch operator (2.6).
  - *f*: a cost (1.2), a flag (1.4, the Leakage f), a morphism (2.5).
  - *leakage*: Leakage here against PreparationAtComplexPlaces 2.2(d).
  - *Normal* against Mathlib's normality notions. *gauge* against Tau Ceti's normed-ring gauges.
  - *shift*: of a flag, against the marker shift of PreparationAtComplexPlaces.
  - *track*, *stock*, *tax*, *receipt*, *valid*, *safe*, *model* are fixed once.
  - *rate* is the ambient rate of X. Do not confuse it with the rate ρ_s of a menu entry.
- **C9. Suggested.lean.** Most carriers of this part come from the roadmaps of C3: flags
  presentations, stages, scripts, bundles, towers and folded squares. They cannot be stated at the
  pins.
  - What can be stated: G4 (tallies along step maps of an arbitrary lattice, with a real cost),
    with its simple definitions (step map, tally, anchor, shift, the sum of step maps).
  - G2(c) in measure form ((gaussianReal 0 v).real (Ico a b) ≤ (b − a)/√(2πv)) is a one-line
    consequence of Tau Ceti's `gaussianPDFReal_le`. It is not a headline.
  - The design states G4's (ii)–(v) with `sorry`, if the definitions stay simple. Otherwise it states
    nothing and says why in the README, as other parts of this family do.
- **C10. Locators and statuses.**
  - M2 (OAI26TSF) is cited by printed number and printed page. Printed pages equal page positions.
    - §26.2 "The degree of a flag under transport and specialization" (pp. 565–566): the paragraphs
      on the degree deficit functional, the d1 and d2 bounds and the two transports, before Lemma 26.5
      (p. 566). These are for 1.1–1.3, 2.5 and 3.8.
    - §26.8 "Accounting for the shift from the charged reading" (pp. 577–580), with (26.11) (p. 578)
      and the complementary cuts of opposite Gaussian flags (p. 578). These are for 1.4 and 1.10.
  - The filing's "l." numbers are TeX-source lines and are never locators.
  - The Lean is cited by file and declaration (OAI26lib).
  - Statuses stay as filed: T1 for 1.1, 1.2, 1.10, 2.5, 2.6, 2.12, and for weighted and track in 3.9;
    T2 for the rest; T1 for A1.
  - G1 has a T1 route (below), which also gives filed 1.4 a T1 route through arithmetic.

## Final targets

Notation as in the filing's Conventions: flags of a flags presentation X, cut(x, t) decreasing in t,
anchor, InCap, clip, clip_R = clip(·, −R, R), ∔, shift, gap, d1, dist, size, pair, displ, rate and
len. Locators are OAI26lib files (below `lean/OAI/NumberTheory/ShaFiniteness/`) and M2 as in C10.

**Filed targets** (each a restatement of the cited declaration; statuses C10):

- **1.1 Wedges** (`Activation/Wedge.lean`: `gap_of_cap`, `d1_eq_of_len_eq`, `gap_clip`,
  `gap_cadd_wedge`, `gap_cadd_clip`, `cap_cadd`, `size_cadd_clip`, `clip_opposite`; M2 §26.2, p. 565).
  - (i) For x, y in InCap(a, b): gap(x, y) = ∫_[a,b] gap(cut x t, cut y t) dt. If len x = len y,
    then d1 = 2·gap. For a ≤ b the same integral is gap(clip(x, a, b), clip(y, a, b)).
  - (ii) For x, y in InCap(−R, R): gap(x ∔ y, 0) = ∫_[−R,R] len(cut x t ⊓ cut y (−t)) dt, the
    integrand being integrable. The same holds for clip_R x, clip_R y with any x, y when R ≥ 0.
    InCap(a, b) and InCap(c, d) give InCap(a + c, b + d) for the cone sum.
  - (iii) If R ≥ 0 and len clip_R x + len clip_R y = 0, then
    size(clip_R x ∔ clip_R y)² ≤ 8R·∫_[−R,R] len(cut x t ⊓ cut y (−t)) dt.
  - (iv) x ∔ y = 0 and R ≥ 0 give clip_R x ∔ clip_R y = 0.
- **1.2 Tallies** (`Activation/Tally.lean`: `deficit`, `GoodCost`, `GoodCost.separates`, `tally`,
  `tally_mono`, `tally_sub_le`, `tally_nonneg`, `tally_const`, `tally_add`, `tally_shift`,
  `tally_eq`, `deficit_sup`, `tally_sup`, `tally_cadd`, `cadd_anchor_sup`,
  `GoodCost.tally_cadd_tail`, `GoodCost.tally_cadd_tax`; M2 §26.2, p. 565).
  - Definitions: deficit f U = f U − f ⊤. GoodCost D f means four things: D is a basis lattice,
    f ⊥ = 0, f is submodular on D, and deficit f ≥ 0 on D. tally f x a b = ∫_(a,b] f(cut x t) dt.
  - (i) The integral rules for simple flags: monotonicity in the cost, monotonicity in the window
    for f ≥ 0, additivity in the cost, nonnegativity, constants, and tally f (shift x s) a b =
    tally f x (a − s)(b − s).
  - (ii) Under GoodCost D f, for x simple with InCap(a, b) and a ≤ b:
    tally(deficit f) x a b = spread f x − b·f ⊤.
  - (iii) Under GoodCost D f, for x, y simple on D with InCap(a, b), InCap(c, d), a ≤ b and c ≤ d:
    tally(deficit f)(x ∔ y)(a + c)(b + d) ≤ tally(deficit f) x a b + tally(deficit f) y c d.
  - (iv) Tail form, with y ≤ anchor d in place of InCap(c, d): the window (b + c, b + d] on the left.
  - (v) Tax form: for tax monotone on D, add tax to the cost on the left and in the y term.
  - Also: x ∔ (anchor c ⊔ y) = shift x c ⊔ (x ∔ y); deficit f(U ⊔ V) ≤ deficit f U + deficit f V on D;
    the tally of a join; and Σ_i f(block i) ≤ f ⊤ with blocks in D gives separation.
- **1.3 Extraction** (`Activation/Extract.lean`: `grade_glue`, `sum_deficit_shift`,
  `tally_extract`; M2 §26.2, p. 565). Hypotheses: ι nonempty, finite and linearly ordered;
  GoodCost D f; b.Separates D f; x simple on D with b.Fits x; f(block i ⊓ cut x t) independent of i;
  T with Embed 1 T, mapping D into D, T(block i) ≤ mask(Iic i), fixing the cuts of x;
  S ⊆ ι with #ι ≤ 64·#S; a′ ≤ a + s_i and c + s_i ≤ c′ for i ∈ S. Conclusion:
  tally(deficit f) x a c ≤ 64·tally(deficit f)(push T (b.add x s)) a′ c′. Also grade_glue as filed.
- **1.4 The leakage criterion** (`Activation/Criterion.lean`: `scope`, `band`, `leak`,
  `shift_compare`, `Leakage`, `leak_nonneg`, `control`, `overlap`, `displacement`, `opposite_sq`,
  `isom`, `shift_sq`, `transport`, `Leakage.transport_push`; M2 §26.8 and (26.11), pp. 577–578).
  - scope = L^0.1, band = [−scope, scope], leak = ∫_band δ.
  - Leakage(u, m, f, n, e, δ) has these fields: m ≥ 0; Embed 1 e; the two tails ≤ m/L^0.5; the
    lengths of the clips sum to 0; δ integrable on the band; and the shield, which says that for
    t in the band, len cut f t + len cut n (−t) = rate and some H = e H has
    gap(cut n (−t), H) ≤ δ t and len(cut f t ⊓ H) ≤ m/L^0.9.
  - Then: (i) leak ≥ 0; (ii) size(f ∔ n)² ≤ m/L^0.49 + L^0.2·leak; (iii) dist(push e n, n)² ≤ the same;
    (iv) transport and its pushed form `Leakage.transport_push`, as filed; and shift_compare.
  - The clip rule is GFF I §2(c)(8) (C2). The Lipschitz rule is ContinuousRankLatticesAndFiltrationsPartIII
    §1.1(a), and its nearest-point form is A1.
- **1.10 Opposite Gaussian flags** (`Chi/Opp.lean`: `Normal`, `Normal.through`, `Normal.nobump`,
  `Normal.tail`, `Normal.bounds`, `Opp`, `Opp.transport`, `Opp.compl`, `Opp.center`;
  `Flags/ChamberLevel.lean`: `isCompl_cut`; M2 §26.8, p. 578).
  - Normal u x holds when displ(0, x) = rate·N(0, v) for some v ∈ [1, L^0.001].
  - Then: the push along any Grade is Normal; displ(0, x) has no atoms;
    dist(x, clip_scope x)² ≤ rate/L^0.5; and len cut x a − len cut x b ≤ rate·(b − a) for a ≤ b.
  - Opp u x y holds when both are Normal, x ∔ y = 0 and size x² ≤ rate·L^0.001. It is preserved by
    the push along Embed c. Its cuts cut x t and cut y (−t) are complements (C6). For a Grade c map,
    the clips at scope of the pushes have lengths summing to 0.
- **2.5 Perturbation** (`Activation/Perturb.lean`: `Stage.Obj.Hom.gap_map_sub`,
  `dist_sq_warp_le_rank`; M2 §26.2, p. 566).
  - gap(f U, g U) ≤ len range(f − g).
  - On a full stage, for bijective endomorphisms f, g and x in InCap(a, b), a ≤ b:
    dist(warp f x, warp g x)² ≤ 2(b − a)²·len range(f − g).
- **2.6 Fresh lattices and channels** (`Activation/Fresh.lean`, `basis_fresh` and the facts of
  lines 12–85; `Activation/Channels.lean`, the channel statement and `map_blocks_mask`). As filed:
  - fresh cuts at p form a basis lattice on a full stage, with the five stability facts and the
    splitting by blocks;
  - the two channel statements.
- **2.7 Safe and valid operators; proximity; local approximation** (`Activation/Safe.lean`,
  `Activation/BlockCRT.lean`: `Local.crt`, `Local.approx`; `FS/Proximity.lean`: `Block.proximity`).
  As filed:
  - Bop.Safe, Valid (three fields) and DivAt with their closure rules and Valid.scale;
  - proximity;
  - Local.crt: for A local at u and d ≥ 0, some good B has A − B divisible at u to order d, safe and
    block-constant when A is;
  - Local.approx: B is valid at u.
- **2.12 The gauge and models** (`Gauge/Basic.lean` written out; `Gauge/Vane.lean`:
  `Gauge.OK.bijective`, `Gauge.triangular`; `Arch/Model.lean`: `Model.calibrated`,
  `Tape.Recipe.fine`).
  - The gauge, G(r), B, extra and OK (nine fields), as filed.
  - Under OK the action of G(0) is bijective, and its coefficients are triangular.
  - A model with Tensor meter has a calibrated tape. Every cut of a recipe of a model's tape is fine.
- **3.8 Balance, receipt and transfer** (`Activation/Balance.lean`: `Funded.goodCost`,
  `Funded.range_degree`, `separates`; `Activation/Receipt.lean`: `tax_eq_sum`, `tax_mono`,
  `Funded.tally_receipt`; `Activation/Transfer.lean`: `Fee.price_comap`, `balance_comap`,
  `tally_transfer`; M2 §26.2, p. 565). As filed. Note that Funded.tally_receipt is 1.2(v) for the
  debt on the stock.
- **3.9 Weighted lattices, updates and tracks** (`Chi/Shield.lean`, `Chi/Update.lean`,
  `Chi/Track.lean`: `Weighted.shield`, `leak`, `leak_long`, `stay`, `shift`, `pay`, `both`, `skip`,
  `Track`, `shrink`, `weighted`, `track`). As filed. weighted gives some d with
  g.hi − t ≤ d ≤ g.hi − t + g.mesh and Weighted N_n A (F.shift d N_0).
- **4.11 Transport to the stock** (`FS/Transport.lean`: `weave_embed`, `Transport`, uniqueness,
  cone sums, `dist_sq_eq` with gap and pair, warped and unwarped, `exists_exposes`, clips of
  exposures, `Exposes.pairwise`). As filed.

**General final targets** (beside the filed ones; C1 places them):

- **G1 (1.4(v)): the leakage criterion at every band and threshold.**
  - Setting: X a flags presentation, R > 0, τ ≥ 0, η ≥ 0, e : Obj X → Obj X with Embed 1 e, f and n
    flags, and δ : ℝ → ℝ integrable on [−R, R].
  - Hypotheses: dist(f, clip_R f)² ≤ τ and dist(n, clip_R n)² ≤ τ; len clip_R f + len clip_R n = 0;
    for every t ∈ [−R, R], len cut f t + len cut n (−t) = rate and some cut H with e H = H has
    gap(cut n (−t), H) ≤ δ t and len(cut f t ⊓ H) ≤ η.
  - Put λ = ∫_[−R,R] δ. Then:
    - (a) λ ≥ 0, ∫_[−R,R] len(cut f t ⊓ cut n (−t)) dt ≤ 2λ + 2Rη, and
      ∫_[−R,R] gap(cut(push e n) t, cut n t) dt ≤ 2λ + 2Rη;
    - (b) size(f ∔ n) ≤ 2√τ + (8R·(2λ + 2Rη))^(1/2);
    - (c) dist(push e n, n) ≤ 2√τ + (4R·(2λ + 2Rη))^(1/2);
    - (d) for any Embed 1 map e and flags f, n, y, h with size n = size f, dist(y, h) ≤ size f,
      pair(n, y) ≥ 0 and size f² ≤ pair(f, h):
      dist(push e y, y) ≤ dist(push e h, h) + dist(push e n, n) + 2·(2·size(f ∔ n)·size h)^(1/2).
  - The route is T1: the Lean's steps (overlap, displacement, opposite_sq, shift_sq and the bound
    `rebound`, which is private in the Lean) with the constants left symbolic.
  - Filed 1.4(i)–(iv) are the case R = L^0.1, τ = m/L^0.5, η = m/L^0.9, by the inequality
    (p + q)² ≤ (1 + ε)p² + (1 + 1/ε)q² and L ≥ 10^90. The report checks the arithmetic.
- **G2 (1.10(g)): Gaussian flags at every variance.** Let v > 0 and displ(0, x) = rate(X)·N(0, v).
  - (a) For a Grade c map r to a presentation Y, displ(0, push r x) = rate(Y)·N(0, v).
  - (b) displ(0, x){t} = 0 for every t.
  - (c) len cut x a − len cut x b ≤ rate(X)·(b − a)/√(2πv) for a ≤ b. This is by Tau Ceti's
    `TauCeti.Probability.gaussianPDFReal_le`.
  - (d) For a > 0, dist(x, clip(x, −a, a))² ≤ rate(X)·10⁶·v⁴/a⁶. This is cited from GFF I §4(c)(3).
  - (e) If x ∔ y = 0, then cut x t and cut y (−t) are complements for every t (C6). For every Grade c
    map r and every R ≥ 0, len clip_R(push r x) + len clip_R(push r y) = 0, which needs only
    x ∔ y = 0.
  - Filed 1.10 is the case v ∈ [1, L^0.001], with a = R = L^0.1.
- **G3 (1.3(b)): extraction at every ratio.** Under the hypotheses of 1.3 with #ι ≤ K·#S for a real
  K ≥ 0 in place of #ι ≤ 64·#S, the conclusion holds with K in place of 64. The route is the filed
  one: step (3) divides by #S > 0, which follows from #ι ≥ 1. The filed statement is K = 64.
- **G4 (1.2(vi)): tallies along step maps of an arbitrary lattice.**
  - Setting: D a lattice with ⊥ and ⊤ (no modular law), and f : D → ℝ with f ⊥ = 0, submodular, and
    f U ≥ f ⊤ for all U.
  - A step map X : ℝ → D is decreasing, takes finitely many values, is ⊤ near −∞ and ⊥ near +∞.
    tally f X a b = ∫_(a,b] f(X t) dt. Anchors, shifts and the pointwise join are as for flags.
    The sum X + Y is that of MatroidOptimization §4.7: the join of X(a) ⊓ Y(b) over a + b ≥ t.
  - Then 1.2(i)–(v) hold for step maps, with spread f x replaced by the Lovász extension along chains
    of MatroidOptimization §4.7 (C5). The design checks the normalisation in (ii) against that section.
  - Filed 1.2 is the case of the cut maps t ↦ cut(x, t) of simple flags. These agree with the sum of
    step maps off a finite set of t by GFF I §3(a), so the tallies agree.

## Suppliers

Merge order: after every roadmap below; before SwitchActivationAndDetection III–VI and
TateShafarevichFinitenessPartII.

- **SwitchActivationAndDetection (Part I)** (target #45539, claimed, board-only): Conventions (S),
  pair(x, z) + pair(y, z) ≤ pair(x ∔ y, z), used in 1.4(iv) and G1(d).
- **GaussianFamiliesOfFlags** (targets #46258, #46259, board-only; C2):
  - Part I (the ids its §5 lists for this part, and §4(c)): §1(b)–(c) basis lattices and their
    closures; §2(a) Push, Grade, Embed; §2(b)–(c) the maps of flags, among them §2(c)(8), the clip
    rule; §2(f)–(g); §3(a) the cut formula and the indicator test (3); §3(c) restriction; §3(e)
    products; §4(c)(1) and (3), the clip distance formula and the Gaussian clipping estimate.
  - Its unfiled groups (finite-step flags, spread, levels, costs, block decompositions) are named
    inputs (C3).
- **PreparationAtComplexPlaces** (design #45826): 2.2(a)–(b) spectral blocks and the containment of
  masks (2.6); 2.2(c) warp and unwarp (2.5, 4.11); 2.2(d)(ii) at s = 0 (2.5); 4.4 operators on ports.
  **PreparationAtComplexPlacesPartIII** (design #46451): 1.1(c)–(d) recipes and calibration (2.12).
- **ExistenceOfInitialSquares** (design #45324): 1.1–1.3. These are gates; operators with
  coefficients in the group algebra; pure, integral, good, local and rational; cost; masks; scripts;
  qpow; DivAt (2.6, 2.7, 2.12).
- **LocalDifferentsThroughEmbeddings** (design #43302): 3.9(c), the transfer of a congruence with
  n = 1 (proximity, 2.7), and 3.8(b), clause 1, the approximation clause of the place data (the
  route of Local.crt, 2.7).
- **EllipticCurveTorsorPoints** (design #43338): 1.1(a), the parameter u and its number L.
- **HyperfiniteLengthCategories** (board design): 2.4 and 3.7 (ℕˢ, ℝˢ).
  **HyperfiniteLengthCategoriesPartII** (board design): 1.1 (≼).
  **NonstandardExtensionsAndTransfer** (open pull request #8484): 5.10, the standard part.
  These are for 2.12 (J ≼ n, st(J/n)).
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443, merge order 7): §1.1(a),
  the contraction bounds of the sorting inequality (the Lipschitz rule of 1.4). This is a citation:
  the section states exactly the 1-Lipschitz property of meet and join with a fixed element that the
  rule uses.
- **ContinuousRankLatticesAndFiltrationsPartIV** (open pull request #7652, merge order 9): §2.1(a)
  chains (route of A1), and **addition A1** below.
- **CATZeroSpaces** (main): §2.1 Busemann convexity and §3.3 nearest-point projections (A1's CAT(0)
  clause).
- **MatroidOptimization** (main): §4.4, and §4.7, the Lovász extension along chains of a lattice
  that HyperfiniteLengthCategoriesPartIV adds (C5; 1.2(iii), G4). This is a citation of a planned
  section. It is not an addition of this part.
- **Named inputs that exist nowhere** (C3): ArithmeticSystemsOnShiftedLattices §§1–3, 5, 9, 11, 12;
  the roadmap of board systems.
- **Tau Ceti** (verified at the pin):
  - `TauCeti.Probability.integral_sub_pow_two_mul_gaussianReal`
    (`TauCeti/Probability/Distributions/Gaussian/Moments.lean:129`), used through GFF;
  - `TauCeti.Probability.gaussianPDFReal_le` (`…/Gaussian/Basic.lean:165`, 1.10 bounds, G2(c));
  - `TauCeti.IsSubmodular` (`TauCeti/Order/Lattice/Submodular.lean:56`), which the design may use
    for GoodCost's submodularity on the sublattice D.
- **Mathlib**: `ProbabilityTheory.gaussianReal`, interval integrals, `Set.projIcc` (comparison only).

**Addition A1 → ContinuousRankLatticesAndFiltrationsPartIV, new section 2.4 "Order intervals in a
sorting lattice of exponent 2"** (at the end of its Layer 2). It was filed as an addition to
ArithmeticSystemsOnShiftedLattices §3(a), which exists nowhere. The new home is the section on
consequences of the sorting inequality of exponent 2 in a lattice with a pseudometric (its 2.1).
- Statement: let X be a lattice with a pseudometric d satisfying the sorting inequality of
  exponent 2, l ≤ h in X, and Qw = (w ⊓ h) ⊔ l.
  - (a) Q maps X onto [l, h], fixes [l, h] pointwise, and is 1-Lipschitz.
  - (b) d(w, Qw)² + d(Qw, z)² ≤ d(w, z)² for all w ∈ X and z ∈ [l, h]; so Qw is a nearest point of
    [l, h] to w.
  - (c) If d is a metric and X is a CAT(0) space, then [l, h] is closed and geodesically convex, and
    Q is its nearest-point projection (CATZeroSpaces §3.3).
- Route: T1, the filed one, checked in the report.
  - (a) uses ContinuousRankLatticesAndFiltrationsPartIII §1.1(a).
  - (b) adds three instances of the sorting inequality: (w, h) against (z, h); (p, l) against (z, l)
    with p = w ⊓ h; and (w, p) against (p, Qw). It also uses two contractions from §1.1(a).
  - (c): Q is continuous, so its fixed set is closed. Q fixes the two ends of a geodesic segment and
    does not increase distances to them, so it fixes the segment (uniqueness of geodesics,
    CATZeroSpaces §2.1). Uniqueness of the nearest point is CATZeroSpaces §3.3.
- Searched; stated nowhere:
  - ContinuousRankLatticesAndFiltrationsPartIII Layer 1 and PartIV §2.1 state chains, Pythagoras
    and maps that keep a distance, but no interval retraction.
  - Mathlib's `Set.projIcc` and `LipschitzWith.projIcc` are for linear orders only.
  - GFF I §3(d) projects onto the flags of a complete sublattice, which is another set.
  - QuadraticDistanceLattices (#45720) has a sorting law but no interval retraction.
  - Tau Ceti has no such statement.
- So the whole statement is the addition. This part uses (b) and (a) for the clip x ↦ clip(x, a, b)
  in 1.4 and Part VI. It uses (c) for the CAT(0) presentation, where clip is the nearest-point
  projection onto [anchor a, anchor b].

## Consumers

Downstream consumers only (C7):
- **SwitchActivationAndDetectionPartIII** (#45541) cites §1(b)(ii), (f), (g), (i), (j), (k) and (l).
- **SwitchActivationAndDetectionPartIV** (#45542) cites §1(a)(ii), (b), (d), (g), (h), (i) and (j).
- **SwitchActivationAndDetectionPartV** (#45543) cites §1(b), (c), (d) (clip and Lipschitz rules),
  (e), (h), (k) and (l).
- **SwitchActivationAndDetectionPartVI** (#45544) cites §1(d) (the order-interval projection, i.e.
  A1 through 1.4) and §1(j) (the Gaussian estimate, at mass 1). It may cite GFF I §4(c)(2) directly.
- Through them, **TateShafarevichFinitenessPartII** (#45545) and the end goal
  **TateShafarevichFiniteness** (main).
- Each consumer cites the C1 ids through the table. Its design should cite 1.10 for C6 and A1 at
  ContinuousRankLatticesAndFiltrationsPartIV 2.4.

## Sources

Both are in `packages/SwitchActivationAndDetectionPartII/sources.toml`, under the keys the family's
other briefs use. The sources service fetched each from the authors' repository at commit 25d68c0
(licence class `author-page`, Apache-2.0; machine-written, not refereed).
- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition (`preprints/…/paper.pdf`). M2 of
  the filing; comparisons only.
  - §26.2 (pp. 565–566): the deficit functional, positively homogeneous and superadditive for cone
    sums; grading increases it; an automorphism of finite pole changes it by at most pole times range;
    the d1 and d2 bounds; transports by two automorphisms. This is for 1.1–1.3, 2.5, 3.8.
  - §26.8 (pp. 577–580): (26.11) on p. 578 and the complementary cuts of opposite atomless Gaussian
    flags on p. 578. This is for 1.4, 1.10.
- **OAI26lib.** The formal library `lean/OAI/NumberTheory`, keyed by
  `ShaFiniteness/Activation/Wedge.lean`. The other 27 files of Scope were read through the service
  at the same commit. They are read as text and cited by file and declaration; nothing was built.
- No book or paper is cited. No source is missing, and no `needs-references.toml` was written.

## Risks

- **R1 (named inputs that exist nowhere).** ArithmeticSystemsOnShiftedLattices, the roadmap of board
  systems and GaussianFamiliesOfFlags' unfiled groups carry almost every object of this part:
  flags presentations, the score law, stages, scripts, bundles, towers, folded squares, simple flags
  and block decompositions.
  - Until they are filed and designed, the sections of this part rest on named inputs in prose (C3).
  - Little can be stated at the pins (C9).
  - ContinuousRankLatticesAndFiltrationsPartIV and LatticeSystemsWithRealScalingAndPlaces (#7030; L²
    points of shift lattices as a complete CAT(0) space) are the nearest existing roadmaps to the
    flag geometry. A later triage of ArithmeticSystemsOnShiftedLattices should compare them. This
    part cannot settle that.
- **R2 (ownership may move).** If a later GaussianFamiliesOfFlags part restates
  `Flags/ChamberLevel.lean`, C6's statement must move there and 1.10 must cite it, as GFF is a
  supplier. The same holds for any GFF part that states the general Gaussian facts of G2(a)–(c).
- **R3 (T2 routes).** 1.3, 1.4, 2.7, 3.8, 3.9 and 4.11 are T2: their side conditions are closed in
  the Lean by tactics that display no inequality (`money`). G1 gives 1.4 a T1 route. The others need
  the design to write out every inequality it can.
- **R4 (supplier ids not yet fixed).**
  - GaussianFamiliesOfFlags is untriaged. Its ids are the filed ones and may change with its triage.
  - The PACP, EIS, LDTE, ECTP and HLC ids above are their triages' (minor id = filed number).
  - MatroidOptimization §4.7 and ContinuousRankLatticesAndFiltrationsPartIV 2.4 do not exist yet.
    Cite them by title on *Needs:* lines (C4, C5).
- **R5 (sources).** Both texts were read. M2 is unrefereed and states the paragraphs of §26.2 without
  numbered statements, so its locators are the section and printed page.
