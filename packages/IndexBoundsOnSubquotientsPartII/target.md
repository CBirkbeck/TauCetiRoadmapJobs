Verdict: part-ii
Name: IndexBoundsOnSubquotientsPartII
Base: IndexBoundsOnSubquotients
Owner: none

# Index bounds on subquotients, Part II: heights of integer matrices, representation data with diagonal actions and synthetic shifts, the averaging of a dimension over coordinates, and the rank of a 0/1 diagonal idempotent

Filed as board issue #45355. The filed text (`packages/IndexBoundsOnSubquotientsPartII/filed.md`)
is the specification, and the design reads all of it. This brief gives the verdict and binds the
design to the conventions C1–C10 below. The report
(`reports/TARGET-IndexBoundsOnSubquotientsPartII.md`) records the searches, the locator checks and
the checks of the filed routes.

The most important items:
- **Part II of a three-part family whose Part I is not yet written.** Part I
  (IndexBoundsOnSubquotients, #45354) is a claimed target with no brief. This part cites fifteen of
  its ids (C3). Part III (#45356) cites ten of this part's ids (C1).
- **No duplicate, no merge.** No roadmap on main, no open roadmap pull request and no other board
  target or design states representation data of integer matrices on length objects, the averaging
  of a dimension over coordinates or the rank formula for 0/1 diagonal idempotents. No other board
  file restates any of the sixteen library files (report, "Searches").
- **C4, heights have one owner.** h(P) is RestrictionSpacesOfStations §1's rowHt at K = ℚ. The laws of
  §1(a) are that section's laws, cited. They are not proved again.
- **C5, the manuscript comparison is incomplete as filed.** §15 compares only M2 §§19.1–19.5 with
  §§6.4, 16.2.5 and 16.4.2. M2 §17.1 (Definitions 17.3–17.4, the lane-projector argument of §17.1.2
  and Theorem 17.5 "Packing", pp. 456–458) is the manuscript's own averaging device, and §15 must
  compare §§9–12 with it.
- **C10, the acceptance test.** §9 is statable today from Mathlib alone. The headline §12 needs
  HyperfiniteLengthCategories Parts I–III, which are not on main.

## Scope

| Part | Roadmap | Subject (filed) | Board |
| --- | --- | --- | --- |
| I | IndexBoundsOnSubquotients | binomial interpolation matrices over a ring, the compression of twist defects, Cartesian factors of index sets, the compression of port defects; headlines §§9, 13 | #45354, claimed, no triage file yet |
| II | this roadmap | heights of integer matrices, the constants of the working range, representation data, diagonal actions and synthetic shifts, 0/1 diagonal idempotents, the averaging of a dimension over coordinates and the rank of a 0/1 diagonal idempotent; station matrices and denominators; headline §12 | #45355 |
| III | IndexBoundsOnSubquotientsPartIII | the index comparison after a twisted interpolation; headline §19 | #45356, available |

**Why `part-ii`.** This is the second filed part of a three-part family, under the family's name.
The board's convention for the later parts of a family is `part-ii` with Part I as the Base. The
HyperfiniteLengthCategories, RestrictionSpacesOfStations, RestrictionToSynchronizedIntervals and
OptimizationAlongIncreasingPaths parts follow it. This part continues Part I in the same direction:
- Part I builds the binomial matrices P_m, D_m, S_m(t), I_m(z) with their entry bounds, Cartesian
  factors, block-diagonal families V_x, inflation Inf_x and internal factors (Part I §§2, 5, 10, 11,
  14(a)).
- This part bounds the heights of those matrices (§§1–2) and defines shifts along a factor
  (Sh_x(z) = ★V_x(s ↦ S_m(z(s)))). It represents internal integer matrices on objects of a length
  category (§6) and proves the rank formula for 0/1 diagonal idempotents (§12).
- Part III uses these to compare indices after a twisted interpolation.

Its routes use Part I throughout (C3). It uses nothing of Part III. As filed: "no part needs a later
part".

**No merge, not a duplicate.** I compared the target by mathematical object with every open target
and design on the board, with main, with the open roadmap pull requests and with the pinned Mathlib
and Tau Ceti (report, "Searches"). The nearest objects are owned elsewhere and are used, never
restated:
- **Heights and clearing prices of matrices over a number field.** RestrictionSpacesOfStations
  §§1–2 (rowHt, rowPrice, commonPrice), with their transfers in its §5(a) (C4). §13(a) here is the
  transfer of RSS I §2(a)–(b) to internal matrices, as filed.
- **Internal integer matrices.** RestrictionToSynchronizedIntervalsPartII §1(b), through Part I
  §14(a).
- **Additivity of dimension over hyperfinite products.** HyperfiniteLengthCategoriesPartIII §17
  (weights; dim Π_i A_i = Σ_i dim A_i over a G-small index set). It is a different statement: §12
  here concerns one object X and an index set S of internal cardinality up to exp of a G-moderate
  number, far beyond G-small. §12 does not use it.
- **The sections theorem.** InterpolationAtRetainedPlacesPartIV §11: the axis of a width has
  dimension unit·res(width). It concerns other objects (axes of a run, Ambient/Sections in the
  library) and restates none of this part's files.
- **Proportionality of a value to the number of coordinates.** DimensionModulesAndDefinableSubspaces
  §4.6(a), (c) (open pull request #7645, `merge-order/ORDER.txt` line 11). It proves this for a
  standard finite arity, by induction on #ι. That README states (a) and (c) as filed. It is a
  comparison only, as filed. No section of it is applied here.
- **The rank of a diagonal matrix over a field.** Mathlib `Matrix.rank_diagonal` and
  `LinearMap.rank_diagonal`: the identity representation of standard finite matrices. §12 is the
  hyperfinite statement for any representation datum. Mathlib states no form of it for a general
  representation of a matrix ring (searched).

**What this part owns.** The four filed layers, in the filed order. The dependencies force that
order, and each layer is named by its mathematics:

- **Layer 1, heights and size predicates (filed §§1–4).**
  - The height of an integer matrix: RSS I's rowHt read in ℚ, with the entry bound, the
    block-diagonal bound and the bounds 2m, 3m, m(6 + s) for D_m, P_m, S_m(t) (§1).
  - Internal heights; the shift Sh_x(z) along a factor, the node function, x.half and x.coin
    (§2).
  - The constants: the long sizes, the stride, the step, ticks, powers of two, working size and the
    fuel Φ = Q_25000000, with every comparison recomputed (§3).
  - Size predicates: the working range of matrices, functions bounded by r, the dial and shift
    ranges (§4).
- **Layer 2, representation data and diagonal actions (filed §§5–8).**
  - Support conditions: P carries f to g; freeness; commutation of shifts with inflations (§5).
  - Representation data (ρ, ρ^×) of Mat(S) in X; diagonal actions; the shift automorphism τ_x(z),
    conjugated and synthetic shifts; "represents ok", with laws (R1)–(R5) asked only under ok (§6).
  - Ready pairs, amity, fueled and tuned data, and the algebra of synthetic shifts (§7).
  - Labellings, diag(c), perm(σ), the idempotents ε_c, the automorphisms r_σ and the datum induced
    on a factor (§8).
- **Layer 3, averaging and the rank of a 0/1 diagonal idempotent (filed §§9–12).**
  - A finite averaging inequality with the constant ⌈log₂ #A⌉ + 1 (§9).
  - Its form at a scale: exact averaging when log|A|ₕ is moderate at G (§10).
  - The switch on X × X and the averaging of a dimension over coordinates (§11).
  - **Headline:** rank ε_c = dim X·res(dens(c)) in R_G (§12).
- **Layer 4, station matrices and denominators (filed §§13–14).**
  - Clearing, permutation matrices pm(f) and 0/1 diagonal matrices dg(p) over a station field
    (§13).
  - Bijective composites in a length category; multiplication by an integer on a hot slot is
    bijective when the fare of its p-part is tiny at G (§14).
- **§15**, the manuscript, one line per difference, with no status (C5).

**Boundaries.**
- *Imported by name and section, never restated* (Suppliers): Part I; HyperfiniteLengthCategories
  Parts I–III; RestrictionSpacesOfStations Parts I–III; RestrictionToSynchronizedIntervalsPartII and
  PartVI; the Mathlib declarations listed under Suppliers.
- *Not in this part* (as filed): the binomial matrices, their entry bounds, Cartesian factors,
  inflation and the compressions (Part I); the index comparison and anything of Part III;
  SlotBundlesOfStations, OptimizationAlongIncreasingPaths and InterpolationAtRetainedPlacesPartV,
  which the filing names for Part III only.
- *No supplier addition.* The filing requests none. C6 names one candidate, which stays here.

### Corrections and conventions (binding on the design)

- **C1, section ids.**
  - Part III cites this part by the filed numbers, with these ids, read from its issue text:
    §§6, 8, 8(a), 8(b), 11(c), 12(a), 12(b), 14, 14(a), 14(c2). Every one exists in the filed text
    with the content cited (report).
  - Part I's filed text names Part II §6 and §12 under "Not in this part". These are prose pointers,
    not supply.
  - The design keeps §§1–14, every filed clause letter and the sub-clauses (c1)–(c4) of §14.
    Recommended README ids, with the minor id equal to the filed number:
    - Layer 1: 1.1–1.4;
    - Layer 2: 2.5–2.8;
    - Layer 3: 3.9–3.12;
    - Layer 4: 4.13–4.14.

    The manuscript comparison (§15) is a section without status, for example 5.15 or a
    "Comparison" section that keeps the number 15 readable.
  - The Conventions say once that `§n(x)` is clause (x) of section k.n. This is the scheme of the
    family's other briefs. New clauses take the next free letter.
- **C2, citations of the sources.**
  - *The manuscript M2* (OAI26TSF). Cite it by printed number and page. Printed pages equal page
    positions (running heads checked). The places:
    - §6.4, paragraph "Ranks of projections on each branch", p. 117;
    - §16.2.5, p. 446; §16.4.2, p. 451;
    - §17.1, Definitions 17.3–17.4 and the lane-projector argument of §17.1.2, pp. 456–457;
      Theorem 17.5 "Packing", p. 458 (C5);
    - §19.1 and Lemma 19.1 (W = e_9, 1/f moderate), p. 493;
    - Definitions 19.2–19.3, formulas (19.1)–(19.4) and Theorem 19.4, p. 494;
    - Definition 19.5 and formulas (19.5)–(19.7), p. 495; formula (19.8), p. 496;
    - the paragraph "Rounding the orders for a real band", §19.5 and Lemma 19.6, p. 499.

    Every filed comparison in §15(a)–(h) matches the text (report).
  - *The formal library* (OAI26lib, commit 25d68c0). Cite it by file and declaration name, never by
    line.
    - The filed Source ranges become declaration names (Final targets, last column).
    - The abbreviations NB, BH, BM, BL, BF, BC, BT, BK, PQ, PR, PS, PD, GC, GP, OL, TD may stay, with
      their files written once in the Conventions.
    - Write library names in plain type, so that the gate does not read them as pinned-library
      names.
    - §3(d) states two `example`s of the file (no names). The README says so. It does not invent
      declaration names for them.
  - Both the manuscript and the library are machine-written and unrefereed. They are comparisons
    and locators, never route inputs.
- **C3, direction of supply.**
  - *Needs lines cite only:*
    - earlier sections of this part;
    - Part I: §2, §2(d), §4(a), §5(b)–(d), §10(a), (c), (d), §11(a), (b), (d), (f), §13 (the factors
      half and coin and their orthogonality) and §14(a). Every one exists in Part I's issue text with
      the content cited (report);
    - the suppliers, with the sections listed under Suppliers;
    - Mathlib.
  - *Never on a Needs line:*
    - Part III or any consumer;
    - SlotBundlesOfStations, OptimizationAlongIncreasingPaths and
      InterpolationAtRetainedPlacesPartV (Part III's suppliers only).
  - *Comparisons only:*
    - the manuscript;
    - DimensionModulesAndDefinableSubspaces §4.6(a), (c) (in §12, as filed);
    - Mathlib `Matrix.rank_diagonal` (optional, in §12's Checks; see Generality).
- **C4, heights: one owner, RestrictionSpacesOfStations §1.**
  - h(P) is defined as RSS I's rowHt of P read in the number field ℚ, as filed.
  - The laws of §1(a) (h ≥ 0, h(−P) = h(P), the sum law with constant 1, h(0) = h(1) = 0, the
    product law, the criterion h(P) ≤ r) are RSS I §1(a)–(b) at K = ℚ, cited by section, with the
    filed one-line route. ℚ has one complex embedding.
  - New here and stated with routes: the entry bound h(P) ≤ r + log #S; §1(b) (the reading in any
    number field, integrality); §1(c) (block-diagonal families and inflation); §1(d) (the three
    bounds).
  - §2(b)'s internal laws are the transfers of §1 (HLC I §5), not a second height theory.
  - In §13 the heights, prices and totals are RSS I §5(a)'s ht, price and total. The clearing
    relation Clears is ★ of RSS I §2(a), as filed.
- **C5, the manuscript comparison (§15) must include M2 §17.1.**
  - *What M2 §17.1 does* (my reading, own words):
    - It averages lengths over arrays of subobjects whose number of lanes may be internal and
      large, using only binary splittings into blocks of comparable sizes.
    - Definition 17.3 (registers with a variable number of lanes and partial permutations between
      them) and Definition 17.4 (subregisters) set up the objects.
    - In §17.1.2 the length a(j) of the image of the projector onto any j of n lanes is
      proportional to j. This is shown by the additivity modulo n of a(j) − (j/n)·a(n) and by
      doubling a maximising index, the argument M2 §16.2.5 points to. This is the manuscript form
      of §12 here.
    - Theorem 17.5 (Packing, p. 458) gives a unique legal, permutation-equivariant packing of a
      list of cuts into one cut whose length is the mean of the lengths. Uniqueness is by
      telescoping a distance over a binary tree. Existence (§17.1.4) is by splitting along address
      bits, with equivariance through Beneš layers of swaps.
  - *What the design writes* in §15, one line per difference:
    - The library's §§9–10 average a legal function on maps A →ᵢ B, using the finite inequality of
      §9 with constant ⌈log₂ #A⌉ + 1, transferred. They pack no cuts and use no Beneš network.
    - §11(c) and §12 obtain the dimension formula from that average, not from a register or a
      packing rule.
    - The library has no counterpart of the Unroll axiom (Definition 17.2) or of the volume
      hypothesis (Definition 17.1).
  - *The filed §15(e).* It says that §§9–10 have no counterpart in §§19.2–19.5. That is true, and
    it stays. The new line names M2 §17.1 as the manuscript's averaging device.
- **C6, two general facts.**
  - *§14(a)* (if f∘g is bijective for endomorphisms of one object of a length category, then f and
    g are bijective) is a fact about length categories. HyperfiniteLengthCategoriesPartIII §13(a)
    has the ingredients (an injective or surjective endomorphism is bijective; composites preserve
    the three properties) but not this statement (checked in its filed text).
    - The design states it here, as filed.
    - If HLC III's README states it when the design writes, §14(a) cites it instead, and a
      Classification line names the owner.
    - Part III cites §14(a), so the id stays either way.
  - *§7(b), second claim* (a·u = v·a gives a·u⁻¹ = v⁻¹·a for units u, v): this is Mathlib
    `SemiconjBy.units_inv_right`. It applies in the ring End(X), whose units are Aut(X) (HLC III
    §13(c)). Cite it, do not reprove it.
- **C7, two permutation matrices and two diagonal matrices.** The filing defines:
  - perm(σ) ∈ Mat(S) with entry 1 at (s, σ(s)) (§8, the Lean's zRot);
  - pm(f) ∈ mat(I, I) over a station field with entry 1 at (f(j), j) (§13, the Lean's pm);
  - diag(c) for a Boolean labelling (§8, zMask) and dg(p) for an internal predicate over a station
    field (§13, panelMask).

  They live on different types, and the library has all four. The design keeps all four. It writes
  once that pm(f) is perm(f⁻¹) read in K_k (with index data on I), and that dg(p) is diag(c) read in
  K_k for c(i) = [p(i)]. The opposite conventions of perm and pm must not be silently unified.
- **C8, names.**
  - *Clashes inside this part.* Each must be resolved in the README:
    - In §14(b), K is at once the cofactor (p^(v_p(N))·K = N), the free variable of the third claim
      (p^(v_p(N)) ≤ K) and, as K_k, the station field. Rename the first two.
    - S is the index set and also S_m(t), the shift matrix. A is a finite set in §§9–10, a value
      type in §11 and a matrix in §§13–14(b). T is §9's finite set of maps.
  - *Homonyms in other roadmaps.* Record these once:
    - W: here pencilWidth = Q_1000000000. RestrictionToSynchronizedIntervalsPartII §2's W is U^1024,
      and M2 §19.1's W is the scale e_9. The filing already flags the first.
    - mask: here the Lean's name of ε_c. RestrictionSpacesOfStationsPartII §7's mask(f) is a 0/1
      local family over embeddings at p. InterpolationAtRetainedPlacesPartIV §24 and
      InterpolationAtRetainedPlacesPartIII §3 have masks of their own.
    - focus: here the Lean's name of the induced datum ρ_x (§8). RestrictionSpacesOfStationsPartII
      §7's focus is a printing map between lenses. Write ρ_x in the README.
    - Vol: here working size (§3). M2 Definition 17.1's (Vol) is the volume hypothesis.
    - Dial, wheel: InterpolationAtRetainedPlacesPartIV's dial (register bits) and
      InterpolationAtRetainedPlacesPartIII §25's wheel are other objects.
    - diagonal action: here a legal map (S →ᵢ ℤˢ) → Aut(X) with no law. Group-theoretic diagonal
      actions elsewhere are unrelated.
  - The Lean's object names (Board, Dial, Covers, Fueled, Tuned, Ready, wheel, move, glide, Swatch,
    mask, rot, focus, splice, pack) may stay, each defined at first use, as filed. The README must
    not cite a library name as if it were a Tau Ceti or Mathlib declaration. Declarations of
    `Suggested.lean` take names that collide with no supplier name.
- **C9, statuses as filed.**
  - Every section of §§1–14 is T1 (definitions with T1 clauses where they define). §15 has no
    status.
  - T1 means the route is complete from Mathlib, the cited sections and earlier sections, with
    every inequality written out.
  - Triage checked the routes of §§1, 3, 4 and 9–12 and §14 inequality by inequality, and spot
    checked §§2, 5–8 and 13 (report). The design keeps the filed routes.
- **C10, the acceptance test.**
  - *Statable now, from Mathlib alone:* §9, the finite averaging inequality. Use `Finset`,
    `Equiv.Perm`, `Nat.clog` and `Finset.expect` (the 𝔼 notation), with splice as a simple `def`.
    It is the one headline that the pins can state today. It belongs in `Suggested.lean` whatever
    the state of the suppliers.
  - *Also statable from Mathlib alone, optional:* the standard form of §14(b)'s last claim,
    padicValNat p (Nat.lcmUpto r) · log p ≤ log r for a prime p and r > 0. Use `Nat.lcmUpto`,
    `Nat.factorization_lcmUpto` and `Nat.pow_log_le_self`.
  - *Headline candidates once the suppliers are on main:* §12(a) (the headline), §11(c) and
    §14(c2). They need HLC I–III (scales, R_G, legal maps, length categories), RSS I–III, RSI VI
    and Part I, none on main. `Suggested.lean` imports those roadmaps' `Suggested` modules if they
    are on main when the design writes. Otherwise it records the sections as not yet statable, as
    the family's other briefs do.
  - No sorried data and no `set_option`. The library's `set_option synthInstance.maxSize` and
    `set_option backward.isDefEq.respectTransparency` are not copied.

## Final targets

Each filed section is a final target at the filed generality, with its filed status. The filed
statements are not repeated here. Locators:
- `filed §k(x)` is a section and clause of the filed text;
- library locators are files of OAI26lib at commit 25d68c0, with the declarations read at that
  commit. RC = `lean/OAI/NumberTheory/RankCircuits`, ER = `lean/OAI/NumberTheory/EllipticRank`.

| Target | Filed | Content | Status | Library |
| --- | --- | --- | --- | --- |
| T1 | §1(a)–(d) | h(P) = RSS I's rowHt in ℚ; its laws (C4); the entry bound; the reading in a number field and integrality; h(V_x(M)) ≤ r and h(Inf_x P) ≤ h(P); h(D_m) ≤ 2m, h(P_m) ≤ 3m, h(S_m(t)) ≤ m(6 + s) | definition; T1 | RC/Pas/Board/Height: zHeight and its laws, icast_zHeight, zHeight_le_of_entry, zHeight_vary, zHeight_infM, integral_icast, zHeight_diffM, zHeight_pasM, zHeight_shiftM |
| T2 | §2(a)–(c) | ht = ★h; ★P_m, ★D_m, ★S_m(t); the shift Sh_x(z), nd_x, x.half, x.coin; their laws, the shift bound and additivity | definitions; T1 | RC/Pas/Board/Matrix: zHt, zPas, zDiff, zShift, hpShift, hpNode, hpHalf, hpCoin and the laws (zHt_hpShift, hpShift_add, hpShift_zero, hpShift_const); RC/Pas/Board/Load: hpNode_bdd, zHt_inf |
| T3 | §3(a)–(d) | volLong, volExtra, drive, tick, ticks, tk; powers of two; working size; Φ; the comparisons | definitions; T1 | RC/Pas/Numbers: volLong, volExtra, drive, tick, ticks, tickMany, drive_round … ticks_phase, TwoSize and its laws, pasFuel, Vol, TwoSize.dvd_cabin, the volLong/volExtra lemmas, two examples |
| T4 | §4(a)–(d) | the working range; functions bounded by r; dial and shift ranges; closure laws; Sh_x(z) in the working range | definitions; T1 | RC/Pas/Board/Load: LoadsMat, LoadsOn, LoadsRaw, Loads, their laws, Vol.node, loads_tickMany, LoadsMat.*, Vol.shift |
| T5 | §5(a)–(d) | P carries f to g; freeness; carrying by V_x, Inf_x, Sh_x; the two commutations | definition; T1 | RC/Pas/Board/Fits: Fits and its laws, hpFree.*, hpOrth.get, hpOrth.node, hpFree.fits, hpFree.fits_inf, hpFree.fits_shift, hpOrth.shift_inf, hpOrth.shift_shift |
| T6 | §6(a)–(c) | representation data, diagonal actions, τ_x, ω_a, φ_a; "represents ok" with (R1)–(R5); weakening, ok(0), ok(1), ρ(0) = 0, the endomorphism of τ_x(z) | definitions; T1 | RC/Pas/Board/Core: Board, Dial, their laws and legality, shift, turn, synth, Covers, weaken, slim, ok_zero, ok_one, zero, Covers.shift |
| T7 | §7(a)–(e) | ready pairs, amity, wheel, move, glide; fueled and tuned data; the algebra of τ, ω, φ; commutation with inflations | definitions; T1 | RC/Pas/Board/Tune: Ready and its laws, Dial.Amity, wheel, move, glide, move_shift, semi_hom_inv, Fueled, Tuned, the laws under Fueled (slide, shift_comm, …) and under Tuned (wheel_fire, move_fire, wheel_comm, move_comm, move_pair, fits_wheel, fits_move) |
| T8 | §8(a)–(c) | labellings, diag(c), perm(σ), ε_c, r_σ; the idempotent laws; the induced datum ρ_x | definitions; T1 | RC/Pas/Board/Mask: Swatch, toggle, zMask, zRot, their laws, mask, rot, rot_hom, mask_add_toggle, mask_idem, slide_mask, mask_mul_of_le, focus, focus_mask, Covers.focus, Fueled.focus |
| T9 | §9 | the finite averaging inequality: a set T of at most 2(#A + 1)·#A + 1 maps such that (i), (ii) give \|F(f) − mean F(const f(a))\| ≤ (⌈log₂ #A⌉ + 1)·ε | definition (splice); T1 | RC/Pas/Pack/Quant: splice, pack_support (private steps mean_close, splice_step, row, row_next) |
| T10 | §10(a)–(b) | averaging at a scale: =ₐ_z under PackLog z A; equality when log\|A\|ₕ is moderate at G | definitions; T1 | RC/Pas/Pack/Residue: PackLog, hsplice, hrotate, pack_hyper (private), pack, pack_exact |
| T11 | §11(a)–(c) | the splice identities; the switch sw_c, an automorphism of X × X; r_(σ⁻¹) = r_σ⁻¹; dim U(f) = E^R_unif(S)(s ↦ dim U(const f(s))) | definition; T1 | RC/Pas/Pack/Switch: hrotate_symm, hsplice_twice, fits_hrotate, fits_splice, fits_toggle, switch, switch_apply, switch_twice, switchIso, rot_inv, pack_sub |
| T12 | §12(a)–(b) | **headline:** rank ε_c = dim X·res(dens(c)) in R_G; images of ranges; means of indicators; dens(last(m, k)) = k/m | definitions; T1 | RC/Pas/Pack/Density: density, density_hexpect, density_rexpect_mul, end_rank_zero, end_rank_one, image_mask_le, range_mask_le, rank_mask, lastRows, density_lastRows, density_toggle |
| T13 | §13(a)–(c) | Clears and its consequences; total ≤ r; pm(f) and dg(p) with height, price, clearing, products, Full (C7) | definitions; T1 | RC/Grid/Clears: Clears, its consequences, total_le_of_clears; RC/Grid/Permute: pm, pm_apply, ok_pm, ht_pm, clears_pm, price_pm, pm_one, mul_pm_apply, pm_mul_apply, pm_mul, full_pm; ER/Oscillator/Laminate: panelMask, ok_panelMask, ht_panelMask, price_panelMask |
| T14 | §14(a)–(c) | bijective composites (C6); v_p, den(r); the p-part of N and its fare; powY, verY(natMat(N)), verY(natMat(den(r))) bijective when the fare is tiny at G, under FlightPage and HotPage | definitions; T1 | RC/Torque/Probe/Denominator: HX.Hom.Bijective.of_comp_outer, of_comp_inner, hdigit, split_digit, digit_inverse, powY_bij, natY_bij_of_digit, fare_digit_le, natY_bij, Pas.mahDenom, mah_digit_le, mahY_bij |

**The headline of this part (T12, filed §12(a)).** Let G be a scale, C a length category at G of any
signature, X an object of C, and S an internal type of level 0 with index data, testable and
nonempty, with log|S|ₕ moderate at G. Let (ρ, ρ^×) be a representation datum of the internal integer
matrices on S in X that represents some predicate ok (§6). Then for every labelling c of S, the 0/1
diagonal idempotent ε_c = ρ(diag(c)) has rank dim X·res(dens(c)), exactly, in R_G. Index data,
testability and nonemptiness are class arguments in the Lean. The moderateness of log|S|ₕ and the
representation are hypotheses. No page class and no constant of the growth scale occurs.

### Generality (principle 3)

No filed statement is a special case of a more general one that the sources support, so no target
is added beside the filed ones:
- §9 holds for every finite nonempty A, every set I, every F and every ε. §10 holds for every scale,
  every testable internally finite nonempty A and every legal F.
- §11(c) holds for every representation datum and every legal U with the carrying hypothesis. §12
  holds for every length category of any signature and every object.
- §1(c) holds for every family of matrices along every Cartesian factor. §14(c) holds for all plates
  with the two page classes, plain or not.

Two weakenings were considered and rejected:
- *Dropping the moderateness of log|S|ₕ in §§11(c)–12.* The route needs it: the constant b of §10
  must satisfy b ≼_w 1. M2 §6.4's argument (e copies of the selected part inside f copies of the
  whole, for standard e, f) gives the formula only up to the standard part, while R_G separates
  numbers that differ by a G-tiny amount, not only by an infinitesimal one. No source supports the
  exact formula without the hypothesis.
- *The standard finite analogue.* For a finite S and any ring map from the S × S integer matrices to
  the endomorphisms of a finite-dimensional vector space V, the rank of the image of diag(c) is
  dim V·#c/#S. The route uses matrix units: the diagonal units are conjugate by permutation
  matrices, orthogonal, and sum to 1. Mathlib has only the identity representation
  (`Matrix.rank_diagonal`). This is not a generalisation of §12 (the hyperfinite S and the
  representation on a length object are the point), and no consumer needs it. The design may give
  it as a Check of §12, not as a target.

## Suppliers

All supplier ids below were checked against the suppliers' filed texts (report). Each supplier's
triage keeps the filed number as the minor id (their C1 or G1).

**The base, on the board.**
- **IndexBoundsOnSubquotients** (Part I; target #45354, claimed, no brief yet). The ids of C3:
  - §2 with (d) (P_m, D_m, I_m(z), S_m(t); S_m(s + t) = S_m(s)·S_m(t), S_m(0) = 1);
  - §4(a) (den(r) > 0 and its exponent at p);
  - §5(b)–(d) (entry bounds of B_m(z), D_m and I_m(z));
  - §10(a), (c), (d) (Cartesian factors, free maps, constructions, orthogonality);
  - §11(a), (b), (d), (f) (V_x, Inf_x, their laws, the two commutations);
  - §13 (the factors half and coin, orthogonal);
  - §14(a) (internal factors and internal integer matrices, through RSI II §1(b)).

**On the board, earlier in the merge order than this roadmap.**
- **HyperfiniteLengthCategories** (HLC I, design #42849): §4(c) (internal types, αˢ); §5 (transfer,
  ★); §6(a)–(c) (→ᵢ, internal finiteness, |A|ₕ, [n]); §7(d) (index data); §8(b) (testable);
  §9 (laws, legal elements).
- **HyperfiniteLengthCategoriesPartII** (design #42868): §1 (≼_g, ≺_g, =ₐ_g); §2(d)–(e)
  (moderate, tiny; testable iff |I|ₕ ≼_H 1); §6(a)–(b) (R_G, val, res); §7(b) (legal maps into R_G
  on a testable type); §10(b)–(c) (unif(I), slim measures); §11(c)–(e) (residue expectations);
  §14(b) (Qbits_i, Q_i); §14(f) (internal permutations Perm(A)).
- **HyperfiniteLengthCategoriesPartIII** (design #42875): §6(e) (legality of dim); §9, §9(c)
  (objects, subobjects, dim); §10(b) (X × Y); §12(a)–(b) (maps, copair, images, range, rank);
  §13(a)–(c) (injective, surjective, bijective; End(X) and Aut(X)).
- **RestrictionSpacesOfStations** (RSS I, design #42910): §1(a)–(b) (house, rowHt, integrality, the
  laws; C4); §2(a)–(b) (clearing prices); §5(a)–(b) (station fields, mat, home, ht, price, total,
  Full; log p ≥ 1/2); §6(b) (ν ≤ μ/a); §7(c) (settings: u < r < h < G); §9(a) (free bars: dim U =
  Bm).
- **RestrictionSpacesOfStationsPartII** (design #42933): §1(b)–(c) (the scale d, live slots
  moderate at d); §2(a)–(c) (mat, scalar, natMat, powMat, fare, load, logSize, IntegralAt; natMat
  OK); §6(b) (fare = load·log p); §7 (plates, verY, powY); §10 (FlightPage); §11 (HotPage, clause
  (1)).
- **RestrictionSpacesOfStationsPartIII** (design #42932): §2(a) (integrality at p); §6(a) (integral
  matrices fly vertically).
- **RestrictionToSynchronizedIntervalsPartII** (design #43244): §1(b) (internal matrices); §2
  (named sizes U, pencilWidth, expU, shearBase; (b) for 1 ≺_(Q_i) expU(j)); §9(a) (the camp's n =
  QN_1000000000 = pencilWidth).
- **RestrictionToSynchronizedIntervalsPartVI** (design #43278): §10(b)–(d) (verY multiplicative,
  powY(m, 0) = id, the rank of powY).

**Pinned libraries (cited by declaration).**
- Mathlib: `Nat.lcmUpto` and `Nat.factorization_lcmUpto` (in `Mathlib/NumberTheory/Chebyshev.lean`,
  namespace `Nat`); `Nat.log`, `Nat.pow_log_le_self`; `Nat.clog`, `Nat.clog_le_iff_le_pow`;
  `padicValNat` with `Nat.factorization_def`, `Nat.ordProj_mul_ordCompl_eq_self` and
  `Nat.coprime_ordCompl` for §14(b); `Finset.expect` for §9; `SemiconjBy.units_inv_right` for §7(b)
  (C6).
- Tau Ceti: nothing. Neither library has length categories, scales, internal types or station
  matrices.

**Compared, not used.** DimensionModulesAndDefinableSubspaces §4.6(a), (c) (open pull request #7645,
`merge-order/ORDER.txt` line 11). Its README states both clauses as filed.

**No cycle.**
- No board package, roadmap on main or open roadmap pull request names this family except the
  three filings. None of the suppliers above, or their suppliers, names it.
- `merge-order/ORDER.txt` lists none of the family's designs yet. This roadmap goes after Part I
  and every supplier above, and before Part III.

## Consumers

- **IndexBoundsOnSubquotientsPartIII** (#45356, available). It cites the ids of C1, and every one
  exists in the filed text. Its headline (index nonincrease for a trial with a history, its §19)
  uses this part through:
  - representation data (§6);
  - the idempotents ε_c (§8(a)–(b));
  - the averaging of a dimension (§11(c));
  - the rank formula (§12(a)–(b));
  - bijective composites and multiplication by an integer (§14(a), (c2)).
- **Through Part III,** the family's end goals that the filing names: ZerosOfEllipticLFunctions and
  RankAndOrderOfVanishing (open pull requests, `merge-order/ORDER.txt` lines 603 and 61) and
  TateShafarevichFiniteness (on main). None of these cites this part directly.
- §§7 and 13 have no filed consumer, in this part or in Part III. The filing says that the three
  end-goal proofs import the files. They stay final targets as filed.

## Sources

| Key | Work | Locators | Where read; licence |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, OpenAI Math Release preprint, December 19, 2026 edition (M2) | §6.4 (p. 117); §16.2.5 (p. 446); §16.4.2 (p. 451); §17.1, Definitions 17.3–17.4, §17.1.2 (pp. 456–457); Theorem 17.5 (p. 458); §19.1, Lemma 19.1 (p. 493); Definitions 19.2–19.3, (19.1)–(19.4), Theorem 19.4 (p. 494); Definition 19.5, (19.5)–(19.7) (p. 495); (19.8) (p. 496); "Rounding the orders for a real band", §19.5, Lemma 19.6 (p. 499) | `paper.pdf` in the authors' repository openai/math at commit 25d68c0; Apache-2.0; author-page, certified |
| OAI26lib | OpenAI, the formal library of the same repository, `lean/OAI/NumberTheory` | RC/Pas/Numbers; RC/Pas/Board/{Height, Matrix, Load, Fits, Core, Tune, Mask}; RC/Pas/Pack/{Quant, Residue, Switch, Density}; RC/Grid/{Clears, Permute}; RC/Torque/Probe/Denominator; ER/Oscillator/Laminate | same repository and commit; Apache-2.0; author-page, certified; read as text, nothing built |

- The keys are those of the family's other manifests. Both are recorded in
  `packages/IndexBoundsOnSubquotientsPartII/sources.toml`, which checks with no problems.
- No book or paper is cited, as filed. The routes are written in the filing.
- No text is missing, so there is no `needs-references.toml`.

## Risks

- **R1, suppliers not yet on main.** Every section except §9 needs HLC I–III, RSS I–III, RSI II, RSI
  VI or Part I. These are open designs or, for Part I, a target without a brief. Until they merge:
  - `Suggested.lean` states §9 (and optionally the standard form of §14(b)), and records the rest
    as not yet statable (C10);
  - the design cites their ids from their filed texts and briefs, and rechecks every id at the
    supplier's README when it writes.
- **R2, Part I's numbering.** This part cites fifteen ids of Part I, read from Part I's issue text.
  If Part I's design renumbers, the ids here must follow.
  - Part I's triage should bind its design to keep §§1–15 and their clause letters, as this brief
    does for Part III's citations (C1).
  - Part I's forward pointers to this part must stay prose, never Needs.
- **R3, a machine-written, unrefereed source.** Triage read all sixteen restated files at the
  commit. They contain no `sorry` and no axiom, and every filed Source range encloses the
  declarations it names (report). Nothing was built. The library's headline statements (splice and
  pack_support, pack and pack_exact, pack_sub, rank_mask, Board and Covers) were read and match the
  filed wording.
- **R4, the comparison section.** As filed, §15 omits M2 §17.1 (C5). A design that copies §15
  unchanged would misstate the manuscript's relation to §§9–12.
- **R5, names.** C7's transposed conventions (perm and pm) and C8's clashes (K in §14(b); W, mask,
  focus, Vol) could make a README or `Suggested.lean` cite the wrong object.
- No foundation lies far above the library beyond the family's own framework (HLC, RSS, RSI, Part
  I), and every source is legally readable.
