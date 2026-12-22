Verdict: part-ii
Name: RestrictionToSynchronizedIntervalsPartIII
Base: RestrictionToSynchronizedIntervals
Owner: none

# Restriction to synchronized intervals, Part III: rank sums of pencils of maps, vanishing of readings, stability of a cut and the exact length of full cuts

Filed as board issue #42329. The design reads the whole filed text in
`packages/RestrictionToSynchronizedIntervalsPartIII/filed.md`. This brief records the verdict and
binds the design to the items below. The report (`reports/TARGET-RestrictionToSynchronizedIntervalsPartIII.md`)
records the searches and checks.

The most important items:
- **C1.** Four later parts of the family cite this part by its filed numbers: Part IV (#42330),
  Part V (#42331), Part VI (#42332) and Part VIII (#42334). Keep every section number and every
  clause letter readable.
- **A1.** The filing writes one supplier addition, the classical pencil inequality. It goes to
  DimensionModulesAndDefinableSubspaces §4.6 as a clause "Pencils", after the clause (f) "Length
  functions" that VerticalFluxReduction adds there. I checked its route against that roadmap's
  sections at the head of its pull request. The pinned libraries and the roadmaps have no
  statement of it.
- **G2–G4.** Three filed statements are special cases of statements that are just as easy to prove:
  - the recovery bound §5(a), which holds for any small index type, not only Bool;
  - the layouts of §14, which hold over every semiring, not only ℤ;
  - the paddle theorem of §15, which holds for any small index type with a layout, not only the
    coordinates of a station.

  Each general form is a final target beside the filed one.
- **R1.** Every object of this part rests on board designs not yet written: HyperfiniteLengthCategories
  I–III, RestrictionSpacesOfStations I–III, InterpolationAtRetainedPlaces II–III,
  VerticalFluxReduction I, ExtractionOfGaussianFlags I and Part I of this family. At the pins,
  `Suggested.lean` can state only the standard forms listed under Final targets.

| Part | Roadmap | State on the board | Uses this part |
| --- | --- | --- | --- |
| I | RestrictionToSynchronizedIntervals | target #42327, claimed; no triage file | no (supplies §12(a)) |
| II | RestrictionToSynchronizedIntervalsPartII | target #42328, claimed; no triage file | no |
| III | this roadmap | target #42329 | |
| IV | RestrictionToSynchronizedIntervalsPartIV | target #42330, available | yes (C1) |
| V | RestrictionToSynchronizedIntervalsPartV | target #42331, available | yes (§§2, 7(b)) |
| VI | RestrictionToSynchronizedIntervalsPartVI | target #42332, available | yes (§§2, 2(d)) |
| VII | RestrictionToSynchronizedIntervalsPartVII | target #42333, available | no |
| VIII | RestrictionToSynchronizedIntervalsPartVIII | target #42334, available | yes (§§16, 18(c)) |

**Why `part-ii`.** The target is Part III of an eight-part family and continues it in the same
direction. Part I builds losses, proximal points, stations and the rendering contract. Part II
states the arrangement. This part proves the tools on which Parts IV–VIII build the synchronized
cut:
- rank sums of pencils;
- the vanishing of readings;
- stability under all hyperintegers and all grid matrices;
- the exact length of full cuts and the dial theorem (§18).

Its only supplier inside the family is Part I §12(a) (pocket scales, used in §7(d)). Under the
board's convention for the later parts of a family, Part I is the Base, as for
RestrictionSpacesOfStationsPartIII and HyperfiniteLengthCategoriesPartVI.

**No merge, not a duplicate.** I compared the target, object by object, with every open target
and design on the board, with main, with the open roadmap pull requests and with the pinned
Mathlib and Tau Ceti. The report has the detail.
- The library files this part restates are named by no other filing on the board:
  - `EllipticRank/Down/Pencil`;
  - the 21 files of `EllipticRank/Dense` from Torsion to Dial;
  - `RankCircuits/Lens/{LocalNat, Local}` and `RankCircuits/NSA/{Range, Pouch}`.

  The board's other `Dense` filings restate different files: GridOps, Canopy, Grid and Bill.
- *RestrictionToSynchronizedIntervalsPartIV* (#42330) uses §§3, 7, 11–13, 15–18. It restates other
  files of the same folder (Echo, Harp, Ribbon, Rig, Sleeve, Bench, Trim). Its own objects are
  slots, hearing, guards and probes. It is a consumer.
- *VerticalFluxReduction* (#43217) owns the moderate integers Z_G, scalar(X, a) and their
  constancy (§1). This part's flatness (§3) is a class on top of them. VerticalFluxReduction
  defines no torsion-freeness.
- *HyperfiniteLengthCategoriesPartII–III* own the framework: residue sums, the telescoping over
  internal subsets (Part II §13), leakage D, maps, products and weights (Part III §§7–18). They
  state no pencil, recovery or compression bound, and no discrete mean value.
- *DimensionModulesAndDefinableSubspaces* (open PR #7645) states rank–nullity and products
  (§4.6(b)–(d)), which §4(a) compares with. It has no pencil inequality; the inequality is
  addition A1 below.
- *Libraries.* Mathlib and Tau Ceti have neither a pencil inequality, nor layouts of a finite set
  by address bits, nor any hyperfinite framework. Mathlib has the finite-dimensional rank
  calculus that the standard forms use (Suppliers).

## Scope

**What this part owns.** The five filed layers, with the filed numbers (C1). The order is forced:
- Layer 2 uses the recovery and compression bounds of Layer 1.
- Layers 3 and 4 use the descent along forks (§12) and the vanishing of readings (§11).
- Layer 5 uses all of them.

1. *Pencils of maps; sums, walks and slopes* (filed §§1–7).
   - §1: meets over internal subsets and the insertion bound.
   - §2: the leakage form of the pencil inequality in a length category (prefix bound, leading
     part, the affine criterion, inner points, noise) and the addition A1.
   - §3: the action of Z_G on elements and maps, and flat objects: the class, its stability under
     products, powers, subobjects and quotients, and division.
   - §4: ranks of pairs, blocks and powers; rows and columns with the split capacity; the pencil
     inequality for ranks (§4(c)); the bound for two pencils (§4(d)) and compression (§4(e)).
   - §5: the recovery bounds: a map recovered twice through fixed maps (§5(a), with its block
     form), and recovery from a pencil at distinct parameters (§5(b)).
   - §6: sums over [n + 1], the urn inequality, improvement walks.
   - §7: discrete mean values and slopes; telescoping on an interval (with its quadratic and chunk
     forms); maxima and lifts on [0, n]; the log-cardinality of internal maps, and their
     testability at a pocket scale.
2. *Readings of integer letters and their vanishing* (filed §§8–11):
   - letters, runners, their rules and scores, with the doubling bound (§8);
   - one compression step (§9);
   - totals over shapes (§10);
   - the theorem of §11: a runner into a flat object that obeys the rules at a ready k reads every
     hyperletter at depth k as 0.
3. *Scalars* (filed §§12–13):
   - forks and the descent of stability along forks (§12);
   - turnstiles and the rigidity of scalars (§13(a));
   - stability under every hyperinteger from stability at the tower 2^(2^j) for j < k
     (§13(b)).
4. *Matrices from paddles* (filed §§14–15):
   - partial permutations, layouts with k address bits, run and flip, and the two identities of
     §14(c)–(d);
   - paddles and paddle actions, strain, loaded subobjects;
   - the theorem of §15: on a flat object, a loaded subobject whose depth is ready is stored by
     every integer grid matrix.
5. *The tape as digits; exact length* (filed §§16–18):
   - marquees, the hub, wheel, move, bar, digits and spread (§16);
   - cursors, link, the passage enter∘vx = act∘enter, and flatness of every V(x) and of the hub
     (§17);
   - reach, parcel, full cuts with their exact length and splice, cues, notches, and the dial
     theorem (§18).

   §19 compares with the manuscripts (C3). It is not a target.

**Headlines of this part:**
- the vanishing of readings (§11);
- the paddle theorem (§15);
- the exact length of a full cut, dim reach(U, x) = res(x)·dim U, with the splice (§18(b));
- the dial theorem (§18(d)).

Part IV takes all four; Part VIII takes §§16–18.

**Imported by name and section, never restated.** These are filed ids. Once a supplier is
designed, use the README id of its Conventions table (C5).
- *Part I* (the Base): §12(a), the pocket scale: 1 ≺_v(G) log H.
- *HyperfiniteLengthCategories* I: §§4–12, among them §5 (transfer) and §8 (testable index types).
  II:
  - §§1–2 (orders of magnitude, scales, moderate, tiny; §2(e) testability);
  - §§6–8 (R_G, val, res; legal residue families and small types, §7(b), (d); extrema,
    §8(e)–(f));
  - §§12–13 (residue sums; telescoping over internal subsets, §13(d) in its exact form).

  III:
  - §4 and §§7–18 (leakage D with §8(a)–(b); objects and subobjects §9; maps, images and kernels
    §12; injective and bijective maps §13(a); subobjects as objects and quotients §14(a)–(b));
  - §§15–17 (products, meets, codiagonal, sums, weights, dim Π = Σ dim, §17(c)–(e));
  - §18(a).
- *ExtractionOfGaussianFlags* §1(a)–(b): X^I, U^I, f^I, matrices of maps, entries.
- *VerticalFluxReduction* §1(a)–(b) (Z_G, scalar(X, a), constancy, the ring map into the
  endomorphisms, naturality) and §3 (spellings, used in §16(c)). §10 is named only as the home
  of DimensionModulesAndDefinableSubspaces §4.6(f), which A1 follows.
- *RestrictionSpacesOfStations* (Part I of that family):
  - §3 (guards: the paddles are 0-guarded);
  - §7 (settings, with G ≤ sharp and n; §7(c): 1/n ≺_v(sharp) 1);
  - §13 (whole objects, byMap);
  - §19 (heights are weights).
- *RestrictionSpacesOfStationsPartII*:
  - §1 (d, roomy, loft, widths);
  - §2 (mat, natMat, logSize, Pass, ≲);
  - §3 (coords);
  - §4 (track, sheets, V(x), height, unit);
  - §7 (plates, vx);
  - §8 (SectionPage, clauses (2), (6), (9)).
- *RestrictionSpacesOfStationsPartIII*:
  - §3(c) (section maps);
  - §7(a)–(c) (the integer grid, gloss, u-scoped, grid motors and grid actions with strut);
  - §10 (restrict).
- *InterpolationAtRetainedPlacesPartII* §9 (logUnit(n), base(n), slide, Canopy(g, W)).
- *InterpolationAtRetainedPlacesPartIII* §1, with §1(b): table(A), and table(natMat d) = d·1.
  The marquee carries strut(table A) = track(A) as its own clause (§16).
- *DimensionModulesAndDefinableSubspaces* (open PR #7645): §4.6(b)–(d), for the comparison in
  §4. A1 adds its pencils clause.

**Not in this part** (as filed):
- the rendering contract (Part I §17) and its term in Desk/Premium, named only in the family's
  Scope;
- hearing, branch stability, guards, radix synchronization of the spread and the probe law
  (Part IV);
- every page of the plates: SectionPage is a hypothesis wherever it occurs;
- the arrangement and the headlines of the family (Part II §14(b), Part VIII §§19–21);
- the manuscripts' factorization into one diagonal layer (M2 Lemma 17.11) and their substitution
  estimate for multiaffine polynomials. §19 compares with both; neither is stated.

## Corrections and conventions (binding on the design)

- **C1. Filed numbers stay readable.** The design numbers sections `### L.k`, with the filed number
  k as the minor id:
  - Layer 1 = 1.1–1.7, Layer 2 = 2.8–2.11, Layer 3 = 3.12–3.13;
  - Layer 4 = 4.14–4.15, Layer 5 = 5.16–5.18.

  §19 becomes the README's comparison section. A Conventions table maps every filed `§k(x)` to its
  README id, together with the new clauses of G2–G4. These are the ids the citers use; I read each
  in the citing filing, and each exists in the filed text:
  - Part IV: §§3, 3(a), 7, 7(a), 7(d), 11, 12, 12(b), 13(a), 15, 16, 16(c), 17, 18, 18(a)–(d);
  - Part V: §§2, 7(b) (quadratic and chunk forms);
  - Part VI: §§2, 2(d);
  - Part VIII: §§16, 18(c), 16–18.
- **C2. Homonyms.** The filing uses one word for two objects in several places. The design keeps
  the symbols the citers use and says in a Conventions table which object each name means here.
  - *Inside this part.*
    - base = 100(k + 1) and width = 2·base of §11 against base(n) = 2^logUnit(n) (§§16–18,
      InterpolationAtRetainedPlacesPartII §9) and the widths of RestrictionSpacesOfStationsPartII §1.
      Give the two constants of §11 their own names; they are local to §11.
    - "Ready" names two conditions: the readiness of §11 and the fork-readiness of §12(b). Name
      them apart.
  - *Against suppliers.*
    - D is the leakage of HyperfiniteLengthCategoriesPartIII §7. It is also the filing's
      abbreviation of the folder `EllipticRank/Dense`. Write the folder path instead.
    - block(d, m, n, F) of §8 is a matrix of readings; block(f) of HyperfiniteLengthCategoriesPartIII
      §15 is a block-diagonal map.
    - "full" means three things: the internal predicate of HyperfiniteLengthCategoriesPartII §13
      (used in §1), Full matrices of RestrictionSpacesOfStationsPartII §2(b), and full cuts of §18(b).
    - bar(i) of §16 is a map; bar ∈ ℝˢ is the parameter of RestrictionSpacesOfStations §7.
    - Flat objects (§3) are not the flat zones of RestrictionSpacesOfStations §19.
    - reach(U, x) of §18 is not reach(l, g, x) of VerticalFluxReduction §10(b).
- **C3. Citations.**
  - Cite the manuscripts by printed number and page: OAI26TSF §17 (from p. 455), Lemma 17.11
    (p. 463), Theorem 17.15 (p. 467), Definition 17.16 and Theorem 17.17 (p. 472); OAI26BSD
    Definition 3.62 (p. 85). Never cite them by build/main.tex line.
  - Cite the formal library by file and declaration name (the names in the filed Source lines),
    never by line.
  - §19 is a comparison. Its items (1)–(5) are differences of statement and of route, each in the
    design's own words. Nothing in §19 is on a route.
- **C4. Direction inside the family.**
  - This part names Part IV only in §19(4): Definition 17.16 and the rest of Theorem 17.17(i) are
    compared there. That pointer stays prose, never on a Needs line.
  - Part I §12(a) is the only family supplier.
  - Parts IV, V, VI and VIII are consumers. Nothing here may cite them.
- **C5. Supplier ids.** Every supplier above is a board design (or Part I of this family) not yet
  written. Each brief of those families keeps the filed number as the minor id. Write
  `Supplier L.k(x)`, with L the layer of k in the supplier's README, once the README exists. Until
  then, write the filed `§k(x)` with the roadmap's name. When the design's Needs line names a
  layer of a supplier, it uses the layer form of the section check.
- **C6. Statuses.** Every statement of §§1–18 is T1: its route is complete from Mathlib, the cited
  sections and earlier sections. The Lean proves each by a closed term at its declaration. The
  routes write every inequality they use, as filed. The orders of magnitude and the integer
  arithmetic, which the Lean's tactics close without display, are written out. I checked them:
  - the peeling and shrinking inequalities of §11;
  - the merit increase of §12(b) and the tower bounds of §13(b);
  - the urn sum of §6(b);
  - the telescoping of §§1(b) and 2(a).

## Final targets

Each target is stated with its hypotheses in the filed text, at the filed section. The locator
after each is the declaration of the formal library (OAI26lib) that proves it. Conventions as
filed: C a length category at a scale G; I, J, K G-small internal types; families legal unless
said; Σ the residue sum.

1. **§1(b) insertion bound** (Down/Pencil, `insert`). Hypotheses: I nonempty, r ∈ R_G, and
   r + D(Y_i ⊓ meet_s Y, X) ≤ D(Y_i, X) + D(meet_s Y, X) for every internal s with an element and
   every i ∉ s. Conclusion: (#I − 1)·r + D(⋀Y, X) ≤ Σ_i D(Y_i, X). With §1(a) (`meetOn`,
   `meetOn_plus`).
2. **§2(a)–(e) pencils in leakage form** (Down/Pencil, `prefixBound`, `direction`, `leading`,
   `diff_affine`, `eval`, `roughNoise`). As filed. The central case is (b)–(d): for
   P_i = A + t_i∘B, with every t_i keeping every subobject and t_i − t_j injective for i ≠ j:
   - (#I − 1)·D(B(S), X) ≤ Σ_i D(P_i(S), X);
   - (#I − 1)·(D((A + z∘B)(S), X) − n) ≤ Σ_i D(P_i(S), X) under the noise bound of (d).
3. **§3 flat objects** (Dense/Torsion: `Flat` and its instances, `unsmul_mem`). The Z_G-module
   laws (a). The class (b), its stability under X × Y, X^I, subobjects and quotients, and division
   on a flat object.
4. **§4 ranks of pencils** (Dense/Catalyst: `rank_pair`, `rank_block`, `rank_pow`,
   `split_capacity`, `rank_affine`, `split_affine`, `compress`; Dense/Split: `rank_left`,
   `rank_right`, `rank_entry`).
   - (c), the pencil inequality: for Y flat, I nonempty, t : I → Z_G injective and p_i = A + t_i·B,
     (#I − 1)·rank A ≤ Σ_i rank p_i and (#I − 1)·rank B ≤ Σ_i rank p_i.
   - With (a), (b) (split capacity), (d) and (e) (compression) as filed.
5. **§5 recovery bounds** (Dense/Split: `recover_two`, `twin`, `double_bit`; Dense/Fringe:
   `row_recovery`, `col_recovery`, `row_cost`, `col_cost`).
   - (a): post_a∘B∘pre_b = A if a = b and 0 otherwise (a, b ∈ Bool) gives 2·rank A ≤ rank B, with
     the block form through twin.
   - (b): recovery from a pencil, as filed: #I·rank A ≤ rank rows(i ↦ u + r_i·v, v) and the
     columns form, with the entry forms.
6. **§6(b)–(c)** (Dense/Interval, `urn`; Dense/Path, `descend`), as filed.
7. **§7(a)–(d)**, as filed:
   - RankCircuits/Lens/LocalNat: `nat_step`, `telescope_nat`, `slope_upper`, `slope_lower`,
     `slope_sandwich`;
   - RankCircuits/Lens/Local: `telescope_interval`, `telescope_quadratic`, `telescope_chunk`;
   - RankCircuits/NSA/Range: `maxNat`, `liftNat`, `approxNat`;
   - RankCircuits/NSA/Pouch: `log_card_fun`, `log_card_IPred`, `pocket_fun`.
8. **§§8–10**, as filed:
   - Dense/Shrink: `score_double`;
   - Dense/Fold: `score_step`;
   - Dense/Sweep: `total_twice`, `total_down`, `total_init`, `total_zero`.
9. **§11 vanishing of readings** (Dense/Race, `vanish`). If Y is flat, the runner obeys the rules
   at k and k is ready at G, then read(k, A) = 0 for every hyperletter A.
10. **§12 descent along forks** (Dense/Polar, `pick`, `stable`) and **§13 towers**
    (Dense/Turnstile, `scalar_rigid`, `nat_stable`, `stable`).
    - §13(b): X flat, k fork-ready, and act(tower j)(U) ≤ U for all j < k. Then act(x)(U) ≤ U for
      x < tower(k).
    - Moreover, if act(N) = 0 for some N with 0 < N ≤ tower(k), then act(x)(U) ≤ U for every
      x ∈ ℤˢ.
11. **§14 layouts** (Dense/Layout, `exists_layout`, `recovery`, `span`). A layout with
    ⌊log₂|I|⌋ bits exists, with the identities (c) and (d) for integer matrices. See G3.
12. **§15 paddle theorem** (Dense/Paddle, `Loaded.store_all`). Hypotheses: X flat, U loaded,
    depth ready at G. Then every integer grid matrix stores U. See G4.
13. **§16 marquees and digits** (Dense/Marquee, `lower`, `digits`, `digits_fill`, `spread`,
    `height_spread`, `act_stable`).
    - (a): if range bar(i) ≤ U for all i < W, then W·dim V(1) ≤ dim U.
    - (b): digits is injective, and bijective under SectionPage.
    - (c): the laws of spread.
14. **§17** (Dense/Cursor, `cursor_error`, `heel`, `pass_nat`, `bij_linkUp`, `enter_vx`, `flat`).
    For a marquee under SectionPage: the cursor bounds; link bijective; enter∘vx = act(table A)∘enter;
    flatness of every V(x) and of the hub.
15. **§18 exact length and the dial theorem**:
    - Dense/Uri: `parcel_fill`, `parcel_image`;
    - Dense/Seam: `length`, `splice`;
    - Dense/Dial: `echo`, `notch_stable`, `full`.

    Two clauses are headlines:
    - (b): for a full U and every width x, dim reach(U, x) = res(x)·dim U. For widths with
      x + y =ₐ_v(sharp) w, link(x, y, w)(reach(U, x) × reach(U, y)) = reach(U, w).
    - (d), the dial theorem: suppose the dial holds at k, vx(1, ports, natMat(notch i)) passes the
      cue at U for every i < k, and ad(e) passes it for every paddle e. Then U is full.

**General statements (item 3 of the brief).** Each is a final target beside the filed one, which
stays a final target as filed.
- **G1 = A1**, the classical pencil inequality for strict calculi. It is a final target of
  DimensionModulesAndDefinableSubspaces; see Suppliers. This part uses it only as the comparison of
  §2's Classification.
- **G2. Recovery over any small index type** (new clause of §5(a), at the design's choice of
  letter or prime).
  - *Statement.* Let K be a G-small internal type, A : X → Y and B : Z → W, and let pre : K → maps
    X → Z and post : K → maps W → Y be legal families. If post_a∘B∘pre_b = A for a = b and 0
    otherwise (a, b ∈ K), then #K·rank A ≤ rank B.
  - *Route.* Put Q = Π_a post_a : W → Y^K and P = copi_b pre_b : X^K → Z. Then Q∘B∘P = A^K,
    entry by entry (ExtractionOfGaussianFlags §1(b)). So #K·rank A = rank A^K (§4(a)) ≤ rank B
    (§4(a), composites).
  - The filed Bool form is the case K = Bool. The block form through twin stays as filed: it is
    the doubling that §8 uses. Status T1.
- **G3. Layouts over every semiring** (§14(b)–(d)).
  - Let R be a semiring. Letters with values in R are maps from pairs of words of length k to R.
  - run(d, ·) is additive and R-linear, and the identities (c) and (d) hold for every R-matrix M
    on I. The route is entrywise, as filed: each entry of either side is a sum with at most one
    nonzero term, and that term is a product of 0/1 entries with one entry of A or M.
  - The filed integer form is the case R = ℤ, which §15 transfers to the integer grid. Status T1,
    statable at the pins (Mathlib `Matrix`, `Nat.log`).
- **G4. The paddle theorem for any small index type** (§15).
  - Let I be a G-small internally finite type with an internal layout of
    depth(I) = ★⌊log₂|I|⌋ bits (§14(a), transferred). Its paddles are [depth(I) + 1] × Bool³, as
    filed.
  - A paddle action on X is any legal ring map act from the internal integer I × I matrices to the
    maps X → X (act(1) = id, additive, multiplicative).
  - If X is flat, U is stored by every paddle and by act(x·1) for every x ∈ ℤˢ, and depth(I) is
    ready at G (§11), then every internal integer I × I matrix stores U.
  - The route is the filed one; it never uses the station. The filed theorem is the case
    I = coords, where the integer grid is RestrictionSpacesOfStationsPartIII §7(a) and the paddles'
    glosses are 0-guarded. Part IV uses that case. Status T1.

**Standard forms for `Suggested.lean` at the pins.** Each is a check of this part's statements at
the standard level, stated over Mathlib alone; none is a separate target.
- §4(c) for vector spaces:
  - *Setting.* K a field; V, W finite-dimensional; A, B : V →ₗ[K] W; c : Fin N → K injective,
    N ≥ 1.
  - *Claim.* (N − 1)·finrank(range B) ≤ Σ_i finrank(range(A + c_i • B)), and the same with A on the
    left.
  - It is the field-calculus case of A1.
- G2 for linear maps over a field and a finite type K: card K · finrank(range A) ≤ finrank(range B).
- §6(b) (urn) for f, g : ℕ → R in a linearly ordered field.
- The first clause of §7(a) for F : ℕ → ℝ: if n > 0, some i < n has n·(F(i + 1) − F(i)) ≤ F(n) − F(0).
- G3: layouts of a finite type with ⌊log₂ card⌋ bits, run, flip and the identities (c)–(d) over
  a semiring.

None of the headlines of Layers 2–5 is statable at the pins (R1).

## Suppliers

**On the board (designs or targets; not yet in the merge order; this part follows all of
them).** I read each cited section in its filed text and checked the content this part uses (the
report lists them).
- RestrictionToSynchronizedIntervals (#42327, claimed): §12(a).
- HyperfiniteLengthCategories (#42849), HyperfiniteLengthCategoriesPartII (#42868),
  HyperfiniteLengthCategoriesPartIII (#42875): the sections under Scope.
  - Part II §13(d) has the exact form of the telescoping that §1(b) uses.
  - Part III §14(b) has the comparison that §2(a) uses.
  - Part III §17(e) has the meet bound that §2(e) uses.
- ExtractionOfGaussianFlags (#43145): §1(a)–(b). Its brief lists this part's ids.
- VerticalFluxReduction (#43217): §§1(a)–(b), 3. Its brief lists this part as a consumer of §§1,
  1(b), 3, and fixes the label (f) of its own addition to DimensionModulesAndDefinableSubspaces
  §4.6, after which A1 goes.
- RestrictionSpacesOfStations (#42910), RestrictionSpacesOfStationsPartII (#42933),
  RestrictionSpacesOfStationsPartIII (#42932): the sections under Scope. SectionPage (Part II §8)
  has the clauses (2), (6) and (9) that §§16–18 use. Part III's brief lists this part's ids §§3,
  3(c), 7, 7(a), 7(c), 10.
- InterpolationAtRetainedPlacesPartII (#43079): §9 (the canopy). InterpolationAtRetainedPlacesPartIII
  (#43091): §1, with §1(b). Their briefs list this part as a consumer of these ids.

No filed text of these suppliers cites this part or a later part of this family, so there is no
cycle.

**In open pull requests, earlier in the merge order.**
- DimensionModulesAndDefinableSubspaces (#7645, position 11, head 0d7b62c).
  - Comparison for §4(a): §4.6(b)–(d).
  - The route of A1 uses §§1.1, 2.4, 3.4, 4.1 and 4.6(b) there.
  - §4.6 has clauses (a)–(e). VerticalFluxReduction's brief takes (f), so (g) is free.

**Addition** (searched as the report records).
- **A1. To DimensionModulesAndDefinableSubspaces §4.6, a new clause after (f): "Pencils".**
  - *Statement.*
    - *Setting.* M is a strict calculus over a commutative ring R whose arity one has a least
      subspace; W is its module of points. A and B are κ × ι matrices, N ≥ 1, and c_1, …, c_N ∈ R
      are such that multiplication by c_i − c_j is injective on W for i ≠ j. Put P_i = A + c_i·B.
    - *Claim.* For subspaces S of arity ι and X of arity κ:
      - (N − 1)·rel(BS, X) ≤ Σ_i rel(P_iS, X);
      - (N − 1)·rel(AS, X) ≤ Σ_i rel(P_iS, X).
    - *With a greatest subspace too.* (N − 1)·val₀(B⊤) ≤ Σ_i val₀(P_i⊤), and the same for A.
  - *Route* (the filed one; I checked each step against the sections at the head).
    - *Notation.* Put Y_i = P_iS + X and W_k = Y_1 ⊓ … ⊓ Y_k.
    - *Scalars keep subspaces.* Let j ≤ k < i, and x ∈ S with P_ix ∈ W_k. For c = c_i − c_j,
      c·1 ∈ hom(Y_j, Y_j), because hom is a submodule containing 1. So cY_j ≤ Y_j (3.4(c)).
    - *Equality cY_j = Y_j.* Y_j ∩ ker(c·1) has points 0, so it is ⊥ (2.4(c), 3.4(b)). Hence
      val₀(cY_j) = val₀(Y_j) (4.6(b)), and cY_j = Y_j by strict increase (4.1(a)).
    - *Division.* c·Bx = P_ix − P_jx ∈ Y_j = cY_j, so Bx ∈ Y_j by injectivity. So Bx ∈ W_k, and
      Ax = P_ix − c_i·Bx ∈ W_k.
    - *Comparison of preimages.* For E = A or B, S ∩ P_i⁻¹W_k ≤ S ∩ E⁻¹W_k. With
      rel(tS, Q) = val S − val(S ∩ t⁻¹Q) ((P6), 4.1(a), 3.4(c)), this gives
      rel(ES, W_k) ≤ rel(P_iS, W_k) ≤ rel(Y_i, W_k).
    - *One step.* The rules of relative rank (4.1(b)) and X ≤ W_k give
      rel(ES, X) + rel(Y_i ⊓ W_k, X) ≤ rel(Y_i, X) + rel(W_k, X).
    - *Sum.* Sum over k = 1, …, N − 1 with i = k + 1. The sum telescopes, and
      rel(Y_i, X) = rel(P_iS, X) by modularity.
  - *Checks to propose.*
    - In the field calculus of K^N, B = 1 and A = −diag(c_1, …, c_N) give equality,
      N(N − 1) = Σ_i (N − 1).
    - In the ℤ/4 calculus over ℤ, with c_1 = 0, c_2 = 2, A = 0, B = 1 in arity one, the claim fails:
      1 > 0 + 1/2. So injectivity is needed.
  - *Searched:*
    - DimensionModulesAndDefinableSubspaces and its Part II at their heads;
    - every roadmap on main and open, through `roadmaps grep` for pencils and rank sums;
    - the board's filed texts and briefs;
    - Mathlib and Tau Ceti, by "pencil" and by the rank lemmas of linear maps and matrices.
  - *Found:*
    - Mathlib has only the two-term bound `LinearMap.rank_add_le` and the rank calculus. Tau
      Ceti's "pencil" hits are elliptic-curve files. MatrixFunctionsAndMatrixEquations has a
      block companion pencil, another object.
    - No pencil inequality anywhere. The whole statement is the addition.
  - *Label.* Cite it as "DimensionModulesAndDefinableSubspaces §4.6 (its clause on pencils)" until
    that roadmap's README carries it. Its letter is (g) if the clause (f) of VerticalFluxReduction
    is there, else the next free letter after (e).
  - *Fallback.* No section of this part changes if the clause is not taken. §2's Classification
    then names the field case (the standard form above) and DM §4.6(b)–(d) only.
  - *No citation cycle.* The addition cites only DimensionModulesAndDefinableSubspaces itself
    (and, through 4.1(b), ContinuousRankLatticesAndFiltrationsPartIII §2.1, earlier in the merge
    order).

**Mathlib names the routes and the standard forms use.** Each was found by search at the pin.
- `LinearMap.finrank_range_add_finrank_ker`, `LinearMap.rank_add_le`, `LinearMap.rank_comp_le`:
  §4(a) and the standard forms.
- `Matrix.rank_mul_le`, `Matrix.rank_submatrix_le`.
- `Nat.pow_log_le_self`, `Nat.lt_pow_succ_log_self`: §14(a).
- `Finset.sum_range_succ`, `Finset.sum_range_succ'`: §6(a)–(b).

**Tau Ceti** supplies nothing here.

## Consumers

- **RestrictionToSynchronizedIntervalsPartIV** (#42330):
  - §3(a) (enter commutes with scalars);
  - §7(a), §7(d) (first clause: log-cardinality of internal maps);
  - §11 (readiness), §12 and §12(b) (descent along forks on X(s)), §13(a) (wheel = scalar);
  - §15 (paddles, their count 8(depth + 1));
  - §16 and §16(c) (marquee, enter injective, height 0);
  - §17 (Pass of natMat(cursor 1), logSize of moderate numbers, flatness);
  - §18(a)–(d): parcel, reach under vx(x, y, 1), the exact length and the splice, cues and ports,
    and the dial with its notches.
- **RestrictionToSynchronizedIntervalsPartV** (#42331): §2 (pencils), §7(b) (the interval rule:
  quadratic and chunk forms; "its home in this roadmap").
- **RestrictionToSynchronizedIntervalsPartVI** (#42332): §2 and §2(d), the pencil P_t = A + count₂(t)∘M.
- **RestrictionToSynchronizedIntervalsPartVIII** (#42334): §16 (marquees of rebased plates),
  §18(c) (ports ≤ loft² + 3), §§16–18 (the maps from vx, ev, br and paddle maps).
- Parts I, II and VII do not cite this part.
- The family's end goals (ZerosOfEllipticLFunctions and RankAndOrderOfVanishing in open pull
  requests, TateShafarevichFiniteness on main) are named only in the filed "why". They are not
  consumers of this part.
- A1's consumers: none yet beyond the comparison in §2.

Merge order: after DimensionModulesAndDefinableSubspaces (11). Also after every board supplier
above, in the order their briefs set: HyperfiniteLengthCategories I–III,
RestrictionSpacesOfStations I–III, ExtractionOfGaussianFlags, VerticalFluxReduction,
InterpolationAtRetainedPlaces II–III, and RestrictionToSynchronizedIntervals. This part comes
before Parts IV, V, VI and VIII of this family.

## Sources

All three are recorded in `sources.toml`. The service fetched each from the repository's own pages
(licence class author-page; Apache-2.0; machine-written, not refereed). The keys are those of the
other briefs of these families.

| Key | Work | Locators | Used for |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | §17 (from p. 455); Lemma 17.11 (p. 463); Theorem 17.15 (p. 467); Definition 17.16, Theorem 17.17 (p. 472) | §19 comparisons (1), (2), (4), (5) |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, December 19, 2026 edition (M1) | Definition 3.62 (p. 85) | §19(3): loss(U, A) of §12 |
| OAI26lib | OpenAI, formal library, openai/math lean/OAI at commit 25d68c0 | files and declarations of the Final targets | the routes, consulted as text |

- Printed page numbers equal the PDF page positions; I checked the running heads.
- The filed Source lines I spot-checked are file lines: Dial, Race, Paddle, Seam, Polar,
  Turnstile, Marquee, Catalyst and Desk/Premium. Each names the declaration the filing says, and
  none of these files contains `sorry` or an axiom.
- No book or paper is cited, and none is needed: every route is written from the cited sections.
- No text is missing. `needs-references.toml` is not written.

## Risks

- **R1. Foundations on the board.** Every object rests on board designs not yet written:
  - the hyperfinite framework (HyperfiniteLengthCategories I–III);
  - plates and the section page (RestrictionSpacesOfStations I–III);
  - the canopy and tables (InterpolationAtRetainedPlaces II–III);
  - Z_G and scalars (VerticalFluxReduction I);
  - matrices of maps (ExtractionOfGaussianFlags I);
  - pocket scales (Part I).

  At the pins, `Suggested.lean` can state only the standard forms. The headlines become statable
  as those parts arrive. The design can be written now against their filed numbers (C5), but it
  merges after them.
- **R2. The addition.** A1 depends on DimensionModulesAndDefinableSubspaces (#7645) taking a
  clause after VerticalFluxReduction's (f). If it does not, nothing in this part changes (A1,
  Fallback).
- **R3. One library file was not read here.** The sources service refuses
  `EllipticRank/Down/Pencil.lean` as an unrecognised file. The routes of §§1–2 are complete in the
  filed text, and I checked them (C6). The design cites that file's declarations by the filed
  names.
- **R4. Size.** Eighteen target sections with many clauses, several of them long computations
  (§§9–11, 18). The filed layering and numbering stay (C1). The design states each inequality it
  uses, and does not split the part.
- **R5. Manuscripts.** The manuscripts are not refereed, and Theorem 17.15 states an equivalence
  that the Lean proves in one direction only (§19(1)). They are comparisons only, never on a route.
