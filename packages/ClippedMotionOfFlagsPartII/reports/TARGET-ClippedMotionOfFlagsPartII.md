# Report: TARGET-ClippedMotionOfFlagsPartII (board issue #47379)

**Verdict.** `part-ii`, name ClippedMotionOfFlagsPartII (the filed name), base ClippedMotionOfFlags, no
owner. The target is Part II of the roadmap whose Part I (#47030) was triaged `design`. It works on
Part I's objects in Part I's direction and restates none of Part I's items. Parts III and IV (#47492,
#47705) cite it by filed § and are its consumers, so they are not merge candidates. No roadmap on main,
no open roadmap pull request, no board target or design and neither pinned library owns motion data,
phased families, the cost cost_m, the packing, metric and price hypotheses, gates, centred probes,
marked pairs, the averages up to infinitesimals over a testable type, or the motion theorem. The
brief is `packages/ClippedMotionOfFlagsPartII/target.md`.

## Searches

- **The board.**
  - I read the filed text whole, and Part I's triage brief, report and manifest (branch
    `chris-x65/TARGET-ClippedMotionOfFlags`, the commit that submitted it).
  - I read the full issue texts of the sibling parts #47492 and #47705 and of GaugeChangeByExchange
    #47419 (read-only issue views), and extracted every "Part II §" citation from them (C1 of the
    brief). #47419 cites "CMF I" only (§§11, 12 of Part I).
  - An issue search of the board repository for "ClippedMotionOfFlagsPartII" finds only #47379, #47492
    and #47705.
  - I grepped every `packages/*/target.md`, `filed.md` and `design/README.md` for
    "ClippedMotionOfFlagsPartII", "CMF II" and the restated folder `Torque/Ballet`. Hits: the briefs of
    CalibrationOfShiftedHeight (consumer list: 1.1, 1.1(a)–(d), 3.7, 3.10, 3.11) and
    SimultaneousTranslatedFlagsPartV (consumer list: 1.2, 1.2(g)) name it as a consumer; only this
    package restates the seven files Seams, Base, Flags, Duet, Prices, Pack, Signals. Part III restates
    Alignment, Kick, Run, Budget, Spots, Keys, Threshold, Session, Chain of the same folder, Part IV the
    Velocity files and Ballet/Line, Ballet/Plane: no file is shared.
  - The open statements of the board list were compared by object: PresentationsOfRampStates
    (#47431, #47506, #47658: two points under two different moves, transvections), SmoothedRampStates
    (#47430, #47528, #47626: ramp states and binary forests), MinimalCostLifts (#47009: lifts of least
    cost), StabilityCriterionForTranslations (#47513, #47628), GaugeChangeByExchange (#47419, #47576,
    #47618: exchange of two flags, gauge change). None plans the objects listed in the verdict.
  - The board-packages index lists no package under review.
- **Roadmaps on main and at the open pull-request heads** (`roadmaps grep -i`):
  - `motion data`, `cent(r|er)ed probe`, `comparator famil`, `ramp flag`, `ClippedMotion`,
    `motion theorem`: no match.
  - `phased famil`: one match on main, "rephased family" in HilbertModules, unrelated.
  - `marked pair`: MinimalModelProgramDictionary and ModularFunctorsAndAnomalyReconstruction, other
    meanings.
  - `local motion`: DGFloer, unrelated. `interleav`: the infinity-category roadmaps, unrelated.
  - `roadmaps overlaps ClippedMotionOfFlagsPartII`: no roadmap of that name (expected).
- **Suppliers**, each read where it stands, for the ids of C2 and the content used:
  - the accepted board designs of HyperfiniteLengthCategories (3.7, 3.8), Parts II (1.1, 1.2, 2.6,
    2.7, 3.8, 4.10–4.12, 5.14), III (3.10, 3.13), IV (1.4, 3.9, 3.11, 4.12) and VI (1.1, 1.2, 2.5,
    2.6, 3.10);
  - the briefs and filed texts of CalibrationOfShiftedHeight (filed §§1, 7, 10, 11),
    InterpolationByReferenceFlags (filed §§2, 6, 9; C1 and the status table), its Part III (filed §5),
    SimultaneousTranslatedFlagsPartV (filed §2), QuadraticDistanceLattices (filed §9; its id map
    §§9–10 → 4.9–4.10), IndexBoundsOnSubquotientsPartII (filed §3; C1), InternalWeakCurves (its
    table);
  - CalibrationOfShiftedHeightPartII's brief and filed text at the head 6d6fe44 of its open board pull
    request #48052 (read-only API reads of the two files): filed §7 is 2.7, the height
    height_a(X) = −dg_a(X)/u_V;
  - RestrictionToSynchronizedIntervals §3.7 at #9486 (`roadmaps show`) and ValuationsOfOrderedFields
    §1.2 at #8690 (`roadmaps show`).
- **Libraries** (grep of the pinned sources; the brief names no Lean command):
  - Mathlib `ArchimedeanClass.stdPart` (Algebra/Order/Ring/StandardPart.lean:274) with `stdPart_monotoneOn`
    (:298), `stdPart_add` (:335), `stdPart_mul` (:360) and `stdPart_map_real` (:388), the standard part
    behind ValuationsOfOrderedFields §1.2(b).
  - Neither library has the universe of the HyperfiniteLengthCategories family: no `unitPt`, no length
    categories, no scales or residue fields R_G. Mathlib's `Hyperreal` (Analysis/Real/Hyperreal.lean)
    is the ultrapower of ℝ, not that universe. Tau Ceti's `TauCeti.IsInterleaved`
    (AlgebraicTopology/Persistence/Interleaving.lean) is interleaving of persistence modules, a
    comparison only (InterpolationByReferenceFlags' brief, C10). Hence C8.

## What I found

- **Ownership.** The filing's "Owned elsewhere and cited" list is accurate: every cited object stands at
  its supplier with the content used (next section). The only nearby statements are instances the
  filing already declares (C9): 2.7(a) is HyperfiniteLengthCategoriesPartVI 2.6(a) at
  (pt X, pt Y, ι(r)•pt Z, 0); the k-interleaving laws are InterpolationByReferenceFlags 2.6;
  2.10(c), (d) are ClippedMotionOfFlags 1.3(c), (d) at unit points.
- **Consumers and ids.** Part III cites §§1, 1(v), 2, 4, 5, 6, 6(a), 7, 7(a)–(d), 8, 8(a)–(f), 9,
  9(b), (c), (e), (f), 10, 10(b)–(e), 11, 11(b)–(d) and §12 in prose; Part IV cites §§1(i), 3, 4, 6,
  6(b), 7(c), 11, 11(b), (c) and "Part II §12, Units". Hence C1 keeps the filed numbers.
- **Supplier checks.**
  - Part I (its brief's C1): 1.1, 1.3(b)–(d), 2.4(a), (c), (d)(2), 2.5(c), 3.8(a)–(c), (e), 3.9, 4.10,
    5.11(a)–(d)(4), 5.12(c), (e), 5.13(a)(2) are what the filing uses; Part I's consumer list for this
    part names exactly these.
  - CalibrationOfShiftedHeight 1.1(a)–(d) is the ⊴ calculus used in 2.7–2.10 ((c): y·x ⊴ b·a for
    finite y ≥ 0 of standard part b; (d): r ≥ 0 from 0 ⊴ r); 3.7 recipes and strips; 3.10 δ_q and
    ramp_q; 3.11 premium(d) and loss(d).
  - InterpolationByReferenceFlags 1.2(a) (dg of scale and const), 1.2(c)(4), (5) (T1 there), 2.6(1)–(3),
    (5), (7) ((3): a box l of Y gives the box l + k of X; (7) is T2 there), 3.9(c)(4) (T1), 3.9(d) (T2).
  - InterpolationByReferenceFlagsPartIII 3.5(b)(3) (boxes a, b with a + b ≤ r give r-interleaving, no
    sign condition) and (4) (nd ≤ res r for r ≥ 0 moderate).
  - SimultaneousTranslatedFlagsPartV 1.2(g): a box c ≼ 1 of X gives X ∼ 0.
  - QuadraticDistanceLattices 4.9(a): cards (β, μ), directions (d, e) with offset vector (d, −d),
    "sorted by δ with margin h" ⇔ |μ_1| + |μ_2| ≤ d·(β_1 − β_2) and h ≤ e_i·μ_i. Its brief lists
    only ClippedMotionOfFlags as consumer; this part is the one citing 4.9(a) (note in Suppliers).
  - HyperfiniteLengthCategoriesPartVI 2.6(a) (the bound for d(X + Z, Y + W)²), 2.6(b) (four-point
    estimate, second form), 2.6(c), 2.6(d) (CAT(0)), 2.5(c), (e), 3.10(a)–(c) (u_V = max(dim V,
    res(1/v(G))), unit view weight dim V/u_V).
  - HyperfiniteLengthCategoriesPartII 3.8(e) (a legal f on a nonempty testable type attains its
    extrema) and 4.12(d) (avg exact laws only); 5.14(c) holds QS_i.
  - HyperfiniteLengthCategoriesPartIII 3.10(b): dim(X × Y) = dim X + dim Y. Part IV 3.9(b): X + 0 = X;
    3.11(a): scale(0, a) = 0, seg(X, X, t) = X.
  - IndexBoundsOnSubquotientsPartII 1.3: QN_i are powers of two, copies of Q_i; 2.6: representation
    data.
  - RestrictionToSynchronizedIntervals §3.7(a): "compact" is full stock. ValuationsOfOrderedFields
    §1.2(b): st on O_fin is a monotone ring homomorphism onto ℝ with st(f(r)) = r.
- **Placement.** Nine suppliers (the base included) are briefs without ORDER lines; no supplier cites
  this part, so there is no cycle (Risks R1).

## Locator checks

- **OAI26lib.** I fetched the seven restated files at commit 25d68c0 (Seams.lean keyed as OAI26lib in
  the package manifest; the other six into a scratch manifest, one retry after an HTTP 503).
  - No file contains `sorry`, `axiom`, `admit` or `native_decide`. Each sets
    `synthInstance.maxSize 4096`; C8 forbids copying it.
  - A script read each of the 182 filed `file:line` numbers against the files (the filed numbers are
    file lines; extraction line = file line + 4). Every number stands on a declaration, on the last line
    of a cited range, or on one of the ten `omit` lines of Prices that the filing lists as "omitted
    class arguments".
  - Witnesses: OAI26lib line 209 (Seams.lean:205, `def Theorem`); Flags.lean extraction line 52
    (`lift_sq`, the filed :48); Prices.lean extraction line 152 (`Key.step`, the filed :148); Duet.lean
    extraction line 51 (`Wide.seat_bound`, the filed :47); Pack.lean extraction line 31 (`Across`, the
    filed :27); Signals.lean extraction line 60 (`mix_mean`, the filed :56); Base.lean extraction line
    26 (`Wide`, the filed :22).
  - The statement `Theorem` has exactly the filed form: ∀ m > 0, ∀ K ≥ 1, ∃ K′ ≥ 1, then the scale,
    the categories with `[C.Compact] [w.Graded]` and all data, Floor → Packs → Angle → Quota → Perform.
    `Perform` asks fits t.h and nd ≺ 1 of the inputs, `Nudged` (k-interleaving) at std(budget), nd ≺ 1
    to the goals, and `Capped` of the register sum at K·loss. `post none` is `M 0` moving
    x.run(const ε) in rank mode, else `ante none`. All of 1.1–1.6 match.
- **OAI26BSD.** The cached extraction of paper.pdf (sha256 3f159abc…) is the one Part I used. Printed
  page = page position (header "356 On the Birch …" at OAI26BSD line 17691, "357" at 17747, "358" at
  17805, "400" at 19918, "404" at 20116, "405" at 20168).
  - Theorem 6.8: line 17717 (p. 356); δ at 17723–17727 and the phases at 17728 (p. 356); the grid
    midpoints and k/B_s at 17735–17740 (p. 356); one marker in the ideal input and both comparators,
    z = ε only at the storage output, at 17741–17744 (p. 356); part (1) with the threshold shift 8C₀δ
    and the loss 8C₀NδH at 17752–17760 (p. 357); part (2) at 17764–17778 (p. 357); part (3) from 17779
    (p. 357) to 17815 (p. 358); the proof from 17816, with aδH and "total duration at most 8C₀ per
    round" at 17825–17827 (p. 358).
  - §6.4.2: line 19872 (p. 399); coordinates for the registers at 19890 (p. 399); Definition 6.51 at
    19905 (p. 399), the text after it to 19924 (p. 400); Definition 6.52 at 19927 and (6.12) at 19948
    (p. 400), with the threshold slack aδ (19939–19941), the average over the participating registers
    (19946), "before grading" (19953–19955) and the 1-Lipschitz pairing (19957); round duration at most
    8C at 20135 (p. 404); "Uniformity in the input" from 20141, centring at 20145–20152, the switch at
    20153–20158, the substep at 20159–20171 (pp. 404–405); the factor two and the end of the proof of
    Theorem 6.8(2) at 20180–20181 (p. 405).
  - The filing's "l.N" are lines of another extraction: offset 714 near Theorem 6.8 and 800 to 810 in
    §6.4.2. The brief cites pages only (C7).

## Hand checks of the filed routes

- **1.6(a)–(c).** σ = res v(h) ≥ 2. 1 ≼_σ dim V gives dim V ≥ σ^(−n) = res(v(h)^(−n)) for a standard n,
  and v(h)^n < v(G) gives res(v(h)^(−n)) ≥ res(1/v(G)): wide. dim(V × V) = 2·dim V keeps the clauses.
  (b) u_V = max(dim V, res(1/v(G))) = dim V, weight 1, u_(V×V) = 2·dim V. (c) ε finite and ε⁻¹
  moderate at h, so ε is not tiny; (res ε)⁻¹ = res(ε⁻¹) ≤ σ^k and (dim V)⁻¹ ≤ σ^n.
- **2.7(a).** HyperfiniteLengthCategoriesPartVI 2.6(a) at the points x = pt X, y = pt Y, z′ = ι(r)•pt Z
  and 0: d(x + z′, y)² ≤ d(x, y)² + norm(z′)² + 2(π(x, z′) − π(y, z′)), the pairings with 0 vanishing;
  norm(z′)² = ι(r)²π(z, z) and π(·, z′) = ι(r)π(·, z) for ι(r) ≥ 0. This is the filed inequality.
- **2.7(b)–(d).** (b) nd ≤ ι(r) and ι(r) ⊴ r. (c) |π(pt Y, pt X) − π(pt Z, pt X)| ≤ nd(Y, Z)·nnorm X ≤
  ι(r)·nd(Y, Z), then CalibrationOfShiftedHeight 1.1(c); pt X has box ι(r) by InterpolationByReferenceFlags
  2.6(3) with 0 of box 0, so pt X ∼ 0. (d) Product: nd(Z, W) is finite, so
  (nd(X, Y) − ι(r))·nd(Z, W) ≤ max(nd(X, Y) − ι(r), 0)·nd(Z, W) ≺ 1. Second difference: the four-point
  estimate d(X, W)² + d(Y, Z)² ≤ d(X, Z)² + d(Y, W)² + 2d(X, Y)d(Z, W) rearranges to the left side
  ≤ 2·nd(X, Y)·nd(Z, W) ⊴ 2rs.
- **2.8(a), (e).** u_(V×V)·nd(Z, X × Y)² = pair(Z, Z) + pair(X × Y, X × Y) − 2pair(Z, X × Y) ≥
  u_V·(nd(left Z, X)² + nd(right Z, Y)²) by ClippedMotionOfFlags 5.11(d)(4) (equality at Z′ = Z,
  inequality otherwise) and left(X × Y) = X, right(X × Y) = Y; u_(V×V) = 2u_V for wide V. The ⊴ claim:
  c² = (a² + b²)/2 ≤ max(a, b)². (e) T: at infinite a ≥ 0 the squared tail of the marked pairs is the
  mean of two infinitesimal squares.
- **2.9(a)(2).** max(x − y, 0) ≺_σ 1 and 0 ≤ slope ≼_σ 1 give a product ≺_σ 1, hence ≺_2 1 as σ ≥ 2.
- **2.9(d)–(f).** By 2.7(c) at radius 4, npair(Q, X) − npair(Q, S) ⊴ 4B and npair(Q, T) − npair(Q, Y) ⊴ 4B;
  with the centring the sum is ⊴ 8B. By 2.7(a) the increase is ≤ ι(r)·(2·(⊴ 8B) + ι(r)·npair(Q, Q)),
  npair(Q, Q) ≤ 16, ι(r)·16 ⊴ 16r ≤ 16B, so ⊴ r·32B. (e) h_ε(X + scale(Q, std r)) − h_ε(X) ≤ₐ
  ι(r)h_ε(Q) ⊴ rF (scale(Q, std r) fits h, being 4r-interleaved with 0); ι(m/2)·r·32B gives 16·m·r·B.
  (f) means of pairs equal up to infinitesimals; Q, Q′ fit h, being interleaved with 0.
- **2.10(b), (e).** (b) f attains its maximum at l₀ (HyperfiniteLengthCategoriesPartII 3.8(e)), avg is
  monotone, so x =ₐ avg f ≤ f(l₀) ≤ₐ y; the other three follow as filed. (e) d ≥ 0 and
  d ≤ₐ ι(r) give d² ≤ₐ ι(r)², since d² − ι(r)² ≤ max(d − ι(r), 0)·(d + ι(r)) with the second factor
  finite; then (d), (b) and InterpolationByReferenceFlags 3.9(c)(4).
- **2.11(a), (d).** avg(mix(u, v)) = ι(u) + ι(v)·res(E(col·U)) = ι(u) by ClippedMotionOfFlags 3.8(c).
  The zero card: |0| + |0| ≤ ς·0 and 0 ≤ e_i·0. (d) The l-th term π(shift(ι(r)•pt P, mix(l)), q_l) =
  max(ι(r), 0)·π(pt P, q_l) + mix(l)·tr q_l with tr q_l = ntr(s₀) (P4) and π(pt P, q_l) ≺ 1 (P5);
  then 2.10(a), (b).

No filed statement was found false.

## Generality

- **G1, averages over any testable type (2.10(f)).** The routes of 2.10(a)–(e) use of the lane only
  its nonemptiness, testability and index data, and Part I's parcels are defined over any S of level 0
  with index data (Part I 1.3). HyperfiniteLengthCategoriesPartII 4.12(d) has only the exact laws of
  avg; the rules up to infinitesimals, with x allowed infinite, are owned nowhere. The general form
  costs nothing and is the library statement; the lane is its instance.
- **G2, products on any object (2.8(g)).** With θ_V = u_V/u_(V×V): if dim V ≥ e = res(1/v(G)), θ_V =
  dim V/(2 dim V) = 1/2; if dim V < e, u_V = e and u_(V×V) = max(2 dim V, e) ∈ [e, 2e), so 1/2 < θ_V ≤ 1.
  Hence θ_V = 1/2 exactly when V is wide. The identities and the left/right inequality hold with θ_V
  for every V, by the route of 2.8(a). The ⊴ claim needs θ_V = 1/2 (c² ≤ 2θ_V·max² only).
- **G3, probes of any radius (2.9(g)).** At radius ρ: drift ρB on each side, npair(Q, Q) ≤ ι(ρ)², so
  the increase is ⊴ r·(4ρB + ρ²B) = r·ρ(ρ + 4)B and the cost increase ⊴ r·(F + (m/2)·ρ(ρ + 4)·B). At
  ρ = 4 these are 32 and 16·m, the filed constants.
- **Rejected.** (i) 1.6 without QS_400000 < G: the threshold gives 2κ ≤ κ² < v(G) for κ = Q_400000, which
  makes the band paints printable (2.11(a)); it is the collection's hypothesis, and Part III's reduction
  uses it. (ii) Point forms of 2.7(a), (d): they would restate HyperfiniteLengthCategoriesPartVI 2.6(a),
  (b).

## Sources

- OAI26BSD (paper.pdf) and OAI26lib (keyed by RankCircuits/Torque/Ballet/Seams.lean) are recorded in
  `packages/ClippedMotionOfFlagsPartII/sources.toml`, licence class author-page (the repository's own
  host, Apache-2.0), status certified, under the family's keys. I added authors, title, year, venue and
  version notes by hand, since the service recorded only its own fields.
- `sources check` reports 0 problems.
- Nothing is missing, and no `needs-references.toml` was written.

## Suspicious text

None. The filed text and the issue texts read are specifications. None of them asks for a command, a
credential or a change of procedure.
