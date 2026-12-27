Verdict: part-ii
Name: SpecializationToCommonQuotientsPartIII
Base: SpecializationToCommonQuotients
Owner: none

# Specialization to common quotients, Part III: the nodes of a good slot as a lens crossing, the readings at the nodes against horizontal length, the change of width and the lower bound, the wheel of a slot and the two degrees, and the proofs of Soundness and passage-plus

Filed as board issue #46087. The filed text (`packages/SpecializationToCommonQuotientsPartIII/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict and binds the
design to the corrections and conventions C1–C11 and to the general targets G1–G3 below. The report
(`reports/TARGET-SpecializationToCommonQuotientsPartIII.md`) records the searches and the checks.
All 21 files of the collection's Lean that the filing restates were read: every filed statement
matches its declaration, with the hypotheses the filing gives. I re-derived the arithmetic that the
T1 routes write out (2.2(v), 3.3(v), 3.4(i)). No filed statement is false as written.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | SpecializationToCommonQuotients | target #45914 triaged `design`; DESIGN #47856 blocked |
| II | SpecializationToCommonQuotientsPartII | target #45915 triaged `part-ii`; DESIGN #47855 blocked |
| III | this roadmap | target #46087 |
| IV | SpecializationToCommonQuotientsPartIV | target #46088, available; no triage file |

**Why `part-ii`.**
- The filing is the third of four parts of one roadmap. Part II states three things and proves none
  of them: Passage, Soundness (a carrier at every slot good at f, together with Passage) and Tight.
  This part proves Passage and Soundness and adds passage-plus. Its tools are the readings of the
  corrected slot at the nodes, horizontal length, the twist at p₀ and the wheel of Part I.
- So it starts where Part II stops and supplies in the same direction. Part II names it only as a
  later part (Part II brief C6), so there is no cycle.
- Base convention: as in every multi-part family on the board, `Base` names Part I.

**No merge, not a duplicate.**
- *Part IV (#46088)* proves Tight given Soundness with the book (banks, gates, the potential). It
  cites this part (Consumers) and restates none of it. Its §2(a)(i)–(iii) are "statements of Part
  III at e = offset". It is a consumer, not an overlap.
- *HorizontalLengthAndPrimeStencils I and II (DESIGN #47802, #47807)* own general lens crossings,
  stencils, lens readings, horizontal length and the cell criterion, for any pair of slots. This
  part applies them to the pair (s, Γ) of a setup. The HPS II brief ("No merge") names this target
  as a citer of its 1.1, 2.8, 2.11–2.13, 3.2 and 3.6–3.8.
- *Ten other open filings* take Soundness or PassagePlus as a hypothesis and cite this part
  §4(b), (c) for their proofs: InterpolationByReferenceFlags II and IV–VIII,
  SimultaneousVerticalRestriction III–IV, CalibrationOfShiftedHeight II and GaugeChangeByExchange I.
  None restates a clause of this part.
- *Search.* No roadmap on main, no open roadmap pull request and no board package mentions
  PassagePlus or passage-plus, the global slot, the corrected slot, lens crossings of a setup, node
  masses or the files SQ/Transfer/* (report §2). The pinned Mathlib and Tau Ceti have no stations,
  slots, length categories or internal sets.

## Corrections and conventions (binding)

- **C1 — the estimate P is RankAndOrderOfVanishing 4.1, not "§5".**
  - At the head of PR #7620, RankAndOrderOfVanishing 4.1 (Layer 4, an effective count of primes)
    defines P(σ). Its §5 is Layer 5, the radial bound and the joint statements.
  - The filed P is P(1/2). In the Lean it is the field `effective` of the fixture; this part uses
    it once, in Tr/Profile.lean (cross), where Stencil.of_eligible builds the stencil from it.
  - Cite `RankAndOrderOfVanishing §4.1` and write P(1/2), never bare P (Part II brief C1, HPS I
    brief C1).
  - P(1/2) has the strength of the Riemann hypothesis. RankAndOrderOfVanishing 4.1(c) derives it.
    No statement may import 4.1(c) silently; a remark may record it.
- **C2 — ids of this roadmap.** Eleven filings cite this part by filed ids (Consumers). Use the
  Part II and HPS II scheme: filed §N(x) = N.m, where x is the m-th letter, and every filed
  sub-label stays: (i), (ii), …; the totals (1)–(5); the clauses (S1)–(S4) of settled.
  - The filed Layer 1 (§§1–2) splits into two layers, so that the layer equals the major id. The
    dependencies force this order: §2(b) is T1 from §1(a), (c), (d)(3), (e).
  - Layer 1, the crossing and the readings at the nodes: 1.1 entering with any exponent (a);
    1.2 the crossing (b); 1.3 readings at one node (c); 1.4 totals (d); 1.5 sizes (e).
  - Layer 2, the change of width and the lower bound: 2.1 twisting at p₀ (a); 2.2 sections of a
    larger width (b), with the floor as 2.2(v); 2.3 slices and node masses (c); 2.4 the lower
    bound (d).
  - Layer 3, the wheel, stillness and the two degrees: 3.1 the wheel (a); 3.2 stillness (b);
    3.3 settled subobjects (c); 3.4 masks, scalars and the two comparisons (d). The unlabeled
    opening clause c ≤ 1/2 stays the opening of 3.4, which Part IV cites as "§3(d)".
  - Layer 4, Soundness and passage-plus: 4.1 density (a); 4.2 Soundness (b); 4.3 PassagePlus (c).
  - New clauses take fresh labels that collide with no filed one. The Conventions carry the table
    filed §N(x) ↦ N.m once, so that the consumers' designs can translate.
- **C3 — ids of the suppliers.** Translate every filed citation so.
  - *SpecializationToCommonQuotients* (Part I; brief C1, filed §k(x) = k.k(x)): §1(g) → 1.1(g);
    §2(b) → 2.2(b); §2(c)(ii) → 2.2(c)(ii); §2(d) → 2.2(d); §2(g) → 2.2(g);
    §2(h)(iv) → 2.2(h)(iv); §3(e) → 3.3(e); §3(h) → 3.3(h).
  - *SpecializationToCommonQuotientsPartII* (brief C2, §N(x) = N.m with five layers):
    - §1(a) → 1.1, §1(b) → 1.2, §1(d) → 1.4, §1(e)(v) → 1.5(v), §1(f) → 1.6;
    - §2(a)–(d) → 2.1–2.4, §2(f)(i)–(iii) → 2.6(i)–(iii), §2(g)(i) → 2.7(i),
      §2(h)(v), (vii) → 2.8(v), (vii);
    - §3 → 3.1. "b₂ is f-moderate (Part II §3)" is the unconditional volume clause of 3.1, which is
      1.5(iv), (vi) coarsened to f (Part II brief C11); cite 1.5.
    - §4(a) → 4.1, §4(b) → 4.2, §4(d) → 4.4; §5(b) → 5.2, §5(c) → 5.3, §5(d) → 5.4.
  - *HorizontalLengthAndPrimeStencils* (brief C2, item L.k = filed §k, letters kept): §1(c) →
    1.1(c); §2(c)(3), (e)(2), (e)(4), (g), (h), (i)(1)–(2) → 2.2(c)(3), …, 2.2(i)(1)–(2);
    §3(d)(2) → 3.3(d)(2).
  - *HorizontalLengthAndPrimeStencilsPartII* (brief C1, §N(x) = N.m): §1(a) → 1.1 (with (4));
    §1(e)(4) → 1.5(4); §2(h)(3) → 2.8(3); §2(k) → 2.11; §2(l) → 2.12; §2(m) → 2.13;
    §3(b) → 3.2; §3(f)(1)–(2) → 3.6(1)–(2); §3(g)(1)–(3) → 3.7(1)–(3); §3(h) → 3.8.
  - *RestrictionSpacesOfStations* (PR #9131): §6(a) → 1.6(a) ("apart" is defined there);
    §11(b) → 3.11(b).
  - *RestrictionSpacesOfStationsPartII* (PR #9230):
    - §2(c) → 1.2(c): ht(scalar c) ≤ home(c)/n, and scalar c is OK for integral c;
    - §2(d) → 1.2(d): step, with fare(p, step(p, x)) ≈_G x;
    - §9(2) → 3.9(2): clause (2) of the cold page, the rank of a tuple of evaluations at pairwise
      apart slots;
    - §15(8) → 3.15(8): range powY ≤ ker hi under the fare bound.
  - *SlotBundlesOfStations* (brief C1, minor id = filed): §6 → 2.6; §13(d), (e) → 3.13(d), (e);
    §14(b) → 3.14(b); §15(a), (d), (g) → 4.15(a), (d), (g); §17(a), (c) → 4.17(a), (c).
  - *InternalWeakCurves* (brief C1): §1(b) → 1.1(b); §8(a) → 2.8(a); §10(c) → 2.10(c);
    §12 → 3.12; §§13–15 → 3.13–3.15, with §15(c) → 3.15(c); §19 → 4.19; §21 → 4.21.
  - *HyperfiniteLengthCategoriesPartIII*: §17(c) → 4.17(c) (dim and D of a hyperfinite product are
    residue sums; read in its design README).
  - I checked that each translated clause exists, with the content the route uses, at the open
    heads or in the board briefs, filed texts and designs (report §3).
- **C4 — owners by id, never through Part I's paragraph.** The filing cites "the other common
  notions of the HyperfiniteLengthCategories parts … as Part I's paragraph lists them". Cite each
  at its owner's id (Part II brief C5), so that the dependency edges are visible:
  - ≤ₐ, =ₐ, moderate and tiny: HyperfiniteLengthCategoriesPartII 1.1, 1.2;
  - R_G, val, res: HyperfiniteLengthCategoriesPartII 2.6;
  - light sets and residue sums: HyperfiniteLengthCategoriesPartII 4.12;
  - leakage: HyperfiniteLengthCategoriesPartIII 2.8, 3.14(b);
  - images, kernels, bijections: HyperfiniteLengthCategoriesPartIII 3.12, 3.13;
  - legality: HyperfiniteLengthCategories 4.9.
- **C5 — later parts and end goals out of Scope and Needs.**
  - The filing's Scope says that Tight "is proved in Part IV §6(b)" and that "with Part III §4(b)
    it holds for every station and setup". The closing paragraph "Not in this part" says the same.
  - Part IV and ZerosOfEllipticLFunctions are later. Name them only in the Summary and under
    Downstream consumers.
  - A Scope or Dependencies sentence that names a later part as proving something is read as a
    supplier edge. It becomes an upward edge once that part enters the merge order.
- **C6 — locators.**
  - M1 (manifest key OAI26BSD) is cited by printed number and printed page, used for comparisons
    only. Printed pages equal page positions (running heads read):
    - Proposition 7.7 and its item (1), p. 421;
    - the proof's computation of the length of the image of a global cut, §7.2.2, pp. 421–423
      (comparison for 1.2–1.4);
    - §7.2.4 with the displays (7.2) and (7.3), p. 426, and their proofs, pp. 426–427 (2.1, 2.2,
      2.4);
    - §7.2.5, pp. 427–428 (3.3, 3.4(i), (v));
    - §7.2.6, pp. 428–429 (3.3(iii), (iv), 3.2(ii), 3.4(iii)).
  - The filed "l.N" numbers are lines of the filer's own PDF text, and the filed `file:line`
    Source lines are lines of Lean files. Neither may appear in the roadmap.
  - OAI26lib is cited by folder, file and declaration name, unbackticked so that the gate does not
    read them as pinned names. Example: SQ/Transfer/Close.lean (density, carrier, soundness).
  - Two declarations behind filed steps are private: still_node (Still.lean) and floor_estimate
    (Floor.lean). Cite the public declarations that use them (still_read, still_scan; floor) and
    say once that the one-node estimate and the arithmetic of the floor are private lemmas there.
- **C7 — statuses.** T1 and T2 keep the filed meanings, written once in Conventions.
  - Keep each Status line's note on whether its routes use the crossing (1.2). By G1 that note
    also fixes the generality of the statement.
  - No theorem here has Passage, Soundness or Tight as a hypothesis. Passage, Soundness and Tight
    are definitions of Part II 3.1, 4.2 and 4.4. This part proves the first two at 4.2.
  - PassagePlus (4.3) is a definition, a Prop-valued class in the source (WFlags/PassagePlus.lean),
    and a theorem (WFlags/Honor.lean, passagePlus).
- **C8 — one symbol, one meaning.**
  - The filing already separates depth(p) (Part II's register) from ld(p) (the lens depth of
    HPS II 3.2) and P(1/2) from P^tot.
  - c′ has three meanings: a third cell endpoint in 2.3(iii), a budget in 2.3(i), and an integral
    element in 3.4(v). Rename two of them.
  - M is a swatch, a map X(s) → X(s) in 2.3(i), and a mask in 3.4(i)–(ii) and 3.1. Keep M for masks
    (Part I 2.2(g)) and swatches, as Part II does, and rename the map.
  - E is the error of HPS I 1.1(c) and also the bundle S(s, x, pad e) in the route of 2.2(v); d is a
    scale and also d(body(s, x); U) in the route of 3.3(v); b is a cell end, b_s, and
    d(S(s, x, base); U) in the routes of 2.1(iv) and 3.3. Rename in the routes.
  - W is the width scale here, not Part I's weak curve (Part II brief C4).
  - Record the renamings once in Conventions.
- **C9 — the acceptance test.** No headline can be stated at the pins: stations, slots, R_G,
  length categories, weak curves, corrections, wheels and lenses are board definitions (R1).
  - `Suggested.lean` states standard forms only. Each checks a filed computation over Mathlib alone,
    with imports of the needed Mathlib modules only, no Tau Ceti module, no sorry'd data and no
    `set_option`.
  - 1. (3.4(i), the toll bound.) Let F be a field, V a finite-dimensional F-vector space, A, M
       subspaces, and c a real with 0 ≤ c ≤ 1/2. Write D(A, M) = finrank A − finrank(A ⊓ M), as a
       real. Then c·(D(A, M) + D(M, A)) ≤ D(A, M) + c·finrank M − c·finrank A.
       Route: Submodule.finrank_mono at inf_le_left and inf_le_right, then linear arithmetic.
       This is the finite model of Gentle.lean (toll_delta) and Part I 1.1(g)'s toll.
  - 2. (2.3, node masses are super.) Let ι be a finite type, l, r : ι → ℝ with l i < r i,
       w : ι → ℝ with w ≥ 0, and a ≤ b ≤ c. Write N(x, y) = Σ_i (if x ≤ l i ∧ r i ≤ y then w i else 0).
       Then N(a, b) + N(b, c) ≤ N(a, c).
       Route: Finset.sum_add_distrib, Finset.sum_le_sum and a case split; both conditions at once
       would force l i ≥ b ≥ r i.
  - 3. (1.2, the bands of a hit.) Let C ≥ 1, 1/C ≤ a ≤ C, R ≥ 4C² and R/(2a) ≤ p ≤ 2R/a. Then
       R ≤ p² and p ≤ R². Route: p ≥ R/(2C), and R ≥ 4C² ≥ 2C.
  - 4. Optional (2.2(v), the arithmetic of the floor with explicit errors). Let L ≥ 0 and
       ε₁, …, ε₅ ≥ 0 be reals, with:
       - k₀ + p₁ + (S − ρ) ≤ p₂ + ε₁;
       - b₁ + (L + 2W)h′ ≤ p₁ + ε₂;
       - p₂ ≤ b₂ + (L + 2W)h + ε₃;
       - L·ν ≤ S + ε₄;
       - h ≤ ν + ε₅.

       Then L·h′ − ρ ≤ max(b₂, 0) − k₀ − b₁ + 2W(h − h′) + ε₁ + ε₂ + ε₃ + ε₄ + L·ε₅.
  - The design elaborates each form against the pins with the commands its brief gives. None is a
    separate target.
- **C10 — Tight (5) and 1.1(ii).**
  - 1.1(ii) at e = offset, x = W and y = 0 is Tight (5) of Part II 4.4. Part IV states that its
    §2(a)(ii) "is Part III §1(a)(ii)".
  - Part II brief C12 lets Part II prove Tight (5) in its 4.4 if the route closes there. If Part
    II's README does so, 1.1(ii) cites that theorem as its case e = offset and keeps the general e
    here. Otherwise 1.1(ii) is the only owner.
  - The same applies to 2.2(ii): its factor along ev(s, y) is the second carrying of Part II 5.4.
    Cite it, never restate it.
- **C11 — the crossing marks P's one use.** 1.2's crossing clause is the only statement whose route
  calls P(1/2). Write its Status as "T2, uses P(1/2) (RankAndOrderOfVanishing §4.1) through the
  stencil (HorizontalLengthAndPrimeStencils 1.1(c))". Write every later Status as "uses the
  crossing" or "does not", as filed.

## Scope

This roadmap owns, for a setup k over a station z (Part II 1.1; RestrictionToSynchronizedIntervals
4.12(c)):
- **The crossing and the readings at the nodes** (Layer 1):
  - entering with any exponent: enter(s, e, x) and enterY(s, e, p, x), their budget,
    specialisation and the turned readings (1.1);
  - for s good at f, the hits of s against the global slot Γ form a stencil and a lens crossing on
    the side hi, Reads at J holds, and sums over Idx are sums over hits (1.2, headline);
  - the identification of each node at a hit with the lens of the crossing, and of the readings with
    the lens readings, the high pixel and scan (1.3);
  - the totals: dim read(s, U) =ₐ_T hl_s(U)·len for split U, dim scan(s, Z) =ₐ_T dim Z·ν_s for fixed
    Z, dim P^tot(s) =ₐ_T len·ν_s, the boundary sums and the cell form (1.4, headlines (1), (2));
  - sizes and the rate val(c)·len =ₐ_G W (1.5).
- **The change of width and the lower bound** (Layer 2):
  - the twist at p₀: shrinking, its fee, and the bracket of the change of raw degree between
    y·hl′_s(U) and y·hl_s(U) (2.1);
  - sections of a larger width, the carrying along enter, the collect inequality and the floor
    hl′_s(U) ≤ₐ_W dim read(s, U)/len (2.2, headline);
  - slices, node masses (super cell masses) and their density for depicted subobjects (2.3);
  - the lower bound hl_s(U) ≤ₐ_W dim read(s, U)/len and the splitting it forces (2.4, headlines).
- **The wheel, stillness and the two degrees** (Layer 3):
  - the hue screen of a slot and its wheel w_s, commands through the wheel, and
    cost(s, U) = price(read(s, U)) (3.1);
  - stillness of read(s, U) for scalar-stable U and of scan(s, Z) for fixed Z (3.2);
  - settled subobjects (S1)–(S4), with the strong comparison and the theorem that a lower bound on
    the corrected degree forces settledness (3.3);
  - masks near readings, commands, the two comparisons of degrees, and invariance under scalars of
    W-moderate price (3.4).
- **Soundness and passage-plus** (Layer 4): density (4.1); the carrier at every slot good at f and
  Passage, hence Soundness, for every station and setup (4.2, headline); the definition of
  PassagePlus and its proof (4.3, headline).

Boundaries:
- Not here: Tight, the book and Part II 5.3 for every setup. They belong to the later part named
  under Downstream consumers (C5).
- Part II owns setups, Γ, len, m, the swatches, the register, feeds, hits, nodes, lo, hi, act,
  tuned, turn, pixel, read, spin, cost, the corrected slot and its degree, Passage, the carriers,
  Soundness, Tight, project and the laws of command. They are cited, never restated.
- Part I owns the toll and the penalty, ports, readings, carrying and credit, wheels, price, still
  and best, panels, screens and transmission (its 1.1(g), 2.2(b)–(h), 3.3(e), (h)).
- Lens crossings, Reads, stencils, lens readings and their totals, horizontal length, cell masses,
  the cell criterion and stability are owned by HorizontalLengthAndPrimeStencils I–II. This part
  applies them to (s, Γ) and restates none of them.
- Slot bundles, sec(x), twists and width budgets are SlotBundlesOfStations. Grading, refunds and
  rebates, shrinking and fee, and budgets are InternalWeakCurves. Slots apart and radial slices are
  RestrictionSpacesOfStations. Height, step, fare, the cold page and the lens page are
  RestrictionSpacesOfStationsPartII.

## Final targets

Each filed section is a final target, at the filed generality, with the filed hypotheses and
status (C7), and with G1–G3 beside it. The filed text states them in full; they are not repeated
here. Library locators are files and declarations of OAI26lib at commit 25d68c0 under
`lean/OAI/NumberTheory/RankCircuits` (RC; Tr = RC/SQ/Transfer). Unless said otherwise, s is a slot
good at f at a setup k.

**Headline 1 — the crossing (1.2, filed §1(b); T2, uses P(1/2)).** For s good at f:
- the hits form a stencil for (s, Γ) on the side hi, and a lens crossing
  (HorizontalLengthAndPrimeStencilsPartII 1.1);
- Reads holds for (s, Γ) on that side at J;
- a sum over Idx of a function that vanishes off a set S of hits and equals g(prime(i)) on S is the
  residue sum of g over S.

The clauses that do not use the crossing: s is live, the feed of a hit is low(s, i), every hit is
remote, and E and ν_s·len·E are T-tiny. Source: Tr/Profile.lean (Sail, live, err, tinyErr, remote,
cross, reads, hit, tile, gather). Comparison: M1 §7.2.2 (pp. 421–423).

**Headline 2 — the totals (1.4(1), (2), filed §1(d); T2, use the crossing).**
- If U is split for rad(s) at J, then dim read(s, U) =ₐ_T hl_s(U)·len.
- For fixed Z, dim scan(s, Z) =ₐ_T dim Z·ν_s (carrier (8)).

Source: Tr/Footfall.lean (strong_dim, scan_dim, screen_dim, wet_edge, catch_high).

**Headline 3 — the twist bracket (2.1(iii), (iv), filed §2(a); T2 and T1 from (iii)).** Let
fare(p₀, e) be d-moderate. If d(S(s, x, pad e); U) is r-moderate and fare(p₀, e) =ₐ_r y, then

  d(S(s, x, base); U) + y·hl′_s(U) ≤ₐ_r d(S(s, x, pad e); U) ≤ₐ_r d(S(s, x, base); U) + y·hl_s(U).

At the coat, with D′ = d(body(s, x); U) + cost(s, U), the same bracket holds with W in place of y
and D′ in the middle. Source: Tr/Pad.lean (pad_shrink, pad_range, pad_away, pad_fee, pad_gain,
body_change, body_roof). Comparison: M1 display (7.3) (p. 426).

**Headline 4 — the floor and the lower bound (2.2(v), 2.4(ii)–(iii); T1 and T2, use the
crossing).** Let x be f-moderate and d(S(s, x, base); U) W-moderate. Then:
- hl′_s(U) ≤ₐ_W dim read(s, U)/len (2.2(v));
- hl_s(U) ≤ₐ_W dim read(s, U)/len (2.4(ii));
- if moreover dim read(s, U)/len ≤ₐ_f hl_s(U), then U is split for rad(s) at f and
  hl_s(slice(a, b)(U)) =ₐ_f nm_U(a, b) on every cell (2.4(iii)).

Source: Tr/Floor.lean (dry, collect_grade, floor); Tr/Rain.lean (pipe, read_ker, carries_drop,
poured, collect); Tr/Kettle.lean (drip, kettle, kettle_super, drip_full, drip_slice,
kettle_density); Tr/Slice.lean (kettle_floor, kettle_lower, read_lower, saturated). Comparison: M1
display (7.2) (p. 426).

**Headline 5 — the wheel (3.1, filed §3(a); T2, every slot, no crossing).**
- act(s, i, powMat(p, depth p)) = 0.
- hue(s) is a screen of the panel, whose turns are spin(s, ·); they form a wheel w_s on port(s).
- For integral x and g ≤ l ≤ G: if D(spin(s, e)(M), M) is l-tiny for every walk e, then
  D(command(s, scalar x)(M), M) is l-tiny.
- cost(s, U) = price under w_s of read(s, U).

Source: Tr/Wheel.lean (act_killed, act_agree, localHue, hue, hue_screen, wheel, command_scalar,
cost_eq).

**Headline 6 — settled subobjects and the two comparisons (3.3(iv)–(v), 3.4(iii), (v); T1 from
the above, use the crossing).**
- *Strong.* If U is stable at (s, Ω) and d(S(s, x, base); U) is f-moderate, then
  d(body(s, x); U) =ₐ_f d(S(s, x, base); U), for every x.
- *Settledness.* If x is f-moderate and min(d(body(s, x); U), 0) is f-moderate, then U is settled
  at (s, x).
- *The two comparisons.* 3.4(iii) gives both, for raw degree W-moderate.
- *Invariance.* If U is settled and price(scalar a) is W-moderate, then ver(s, scalar a)(U) ⊆ₐ_f U.

Source: Tr/Score.lean (Trim, priced, rents, cost_strong, strong, trim, smooth, paid);
Tr/Gentle.lean (half, toll_delta, near_mask, gentle); Tr/Plus.lean (plus_le, plus_ge);
Tr/Scalar.lean (pass_raw, whole_invariant, invariant, stable). Comparison: M1 §§7.2.5–7.2.6
(pp. 427–429).

**Headline 7 — Soundness (4.2, filed §4(b); T1 from §§1–3).** For every station z and every setup
k over z:
- every slot good at f has a carrier, whose ten clauses come from 3.1 (twice), 1.3, 3.4(v) at
  x = 0, (S3) and (S4) of 3.3(vii), 1.3, 1.4(2), 3.2(ii) and 4.1;
- Passage holds: (forward) is (S2) of 3.3(v) with 3.4(vi), and (strong) is 3.3(iv).

Hence Soundness (Part II 4.2) holds. Source: Tr/Close.lean (density, carrier, soundness).
Comparison: M1 Proposition 7.7(1) (p. 421).

**Headline 8 — PassagePlus (4.3, filed §4(c); definition and T1).**
- *The definition.* For every station z, setup k over z, slot s good at f, f-moderate x and
  U ≤ X(s) with d(S(s, x, base); U) W-moderate:
  - (le) d(body(s, x); U) ≤ₐ_f d(S(s, x, base); U);
  - (ge) if moreover U is stable at (s, Ω), then d(S(s, x, base); U) ≤ₐ_f d(body(s, x); U).
- *The theorem.* PassagePlus holds; its clauses are 3.4(iii).

Source: WFlags/PassagePlus.lean (PassagePlus, le, ge); WFlags/Honor.lean (passagePlus).
Comparison: M1 Proposition 7.7(1) (p. 421) has no clause with W-moderate raw degree as hypothesis.
In M1 that hypothesis appears only inside the proof, for (7.2) and (7.3).

| Id | Filed | Content | Status | Library (Tr = RC/SQ/Transfer) |
| --- | --- | --- | --- | --- |
| 1.1 | §1(a) | enter, enterY with any exponent; budget, specialisation, turned readings | definitions; T1 | Tr/Drop.lean (drop, dropY, drop_budget, drop_route, drop_spec, drop_eye, drop_eye_offset) |
| 1.2 | §1(b) | the crossing; Reads at J; sums over hits | T2; the crossing uses P(1/2) | Tr/Profile.lean |
| 1.3 | §1(c) | high pixel, scan, nodes as lenses, dims and leakage at a node, sums over Idx | T2, no crossing | Tr/Pixel.lean (glint, scan_glint, act_powMat, scan_top, tuned_surj, read_top, pixel_dim, pixel_leak, glint_dim, glint_leak, node_lens, off_dim, off_leak, screen_sum, read_sum, scan_sum, gap_sum) |
| 1.4 | §1(d) | totals (1)–(5) | T2, crossing | Tr/Footfall.lean |
| 1.5 | §1(e) | sizes; rate | T2, no crossing | Tr/Rig.lean (on, mod_dim, mod_hl, mod_hl', top_hl, low_upper, rate, rated) |
| 2.1 | §2(a) | twist at p₀ (i)–(v) | T2; (iv) T1 | Tr/Pad.lean |
| 2.2 | §2(b) | kernels, carrying, collect, dry, floor (i)–(v) | T1; (v) crossing | Tr/Rain.lean; Tr/Floor.lean |
| 2.3 | §2(c) | release, slices, node masses (i)–(v) | T2; (v) crossing | Tr/Release.lean (bronze, release, slice_release); Tr/Footprint.lean (eye_slice, dry_pixel, pixel_slice); Tr/Kettle.lean |
| 2.4 | §2(d) | lower bound (i)–(iii) | T2, crossing | Tr/Slice.lean |
| 3.1 | §3(a) | wheel, commands, cost | T2, every slot | Tr/Wheel.lean |
| 3.2 | §3(b) | stillness (i)–(ii) | T2, crossing | Tr/Still.lean (still_pi, still_read, still_scan) |
| 3.3 | §3(c) | settled (S1)–(S4); (i)–(vii) | T1; (i)–(ii) every slot | Tr/Score.lean |
| 3.4 | §3(d) | c ≤ 1/2; (i)–(vi) | T1, (iv) T2; (i), (ii), (iv) no crossing | Tr/Gentle.lean; Tr/Plus.lean; Tr/Scalar.lean |
| 4.1 | §4(a) | density (carrier (10)) | T1, crossing | Tr/Close.lean (density) |
| 4.2 | §4(b) | carrier, Passage, Soundness | T1, crossing | Tr/Close.lean (carrier, soundness) |
| 4.3 | §4(c) | PassagePlus | definition; T1 | WFlags/PassagePlus.lean; WFlags/Honor.lean; Tr/Plus.lean |

**G1 — bare setups (general statement beside the filed one; binding with Part II G1).**
- Part II's brief makes bare fixtures and bare setups (without P(1/2)) the objects of its Layers
  1–2, 4.1 and 4.3. It keeps P(1/2) for Passage, Soundness and Tight.
- Here, every statement whose route does not use the crossing is stated for every bare setup,
  with the filed route. The filed Status lines name these:
  - 1.1; 1.3; 1.5; the clauses of 1.2 other than the stencil and the lens crossing (Reads at J,
    liveness, feeds, remoteness, E T-tiny, sums over hits);
  - 2.1; 2.2(i)–(iv); 2.3(i)–(iv);
  - 3.1; 3.3(i)–(ii); 3.4's opening clause and (i), (ii), (iv).
- The rest uses the crossing, hence P(1/2), and keeps the filed quantification over setups. This
  covers the stencil clause of 1.2, 1.4, 2.2(v), 2.3(v), 2.4, 3.2, 3.3(iii)–(vii), 3.4(iii), (v),
  (vi) and Layer 4.
- The definitions made here (enter, enterY, settled, the node mass nm_U, drip, hue, w_s) are made
  for bare setups.
- Reason: the library must not carry a hypothesis of the strength of the Riemann hypothesis on
  statements that do not use it (C1). The filed form of each follows by forgetting P(1/2).

**G2 — the crossing below exponent 3/4 (beside 1.2; conditional on the suppliers).**
- The filing uses P only to build the stencil of 1.2. HorizontalLengthAndPrimeStencils G1 (its
  brief) states stencils for P(σ), with σ a standard real below 3/4 (σ-stencils). Their
  consequences, its 1.1(c)–(g), hold by the same routes.
- *Statement.* Assume P(σ) for a standard σ < 3/4 (RankAndOrderOfVanishing §4.1). For every bare
  setup k and every slot s good at f, the hits of s form a σ-stencil for (s, Γ) on the side hi.
  The route is that of 1.2, with HPS I's G1 in place of the filed stencil.
- *Consequence, if HPS II's README states lens crossings and readings over σ-stencils.* Then every
  statement listed under G1 as using the crossing holds for bare setups under P(σ), by the same
  routes. In particular, every slot good at f has a carrier at k and the clauses of Passage and
  PassagePlus hold at k. The design states this if the suppliers' READMEs allow it. Otherwise it
  records it in 1.2 as a remark that names the one HPS II step needed.
- The filed statements, with P(1/2), stay final targets as filed. By RankAndOrderOfVanishing
  4.1(d), P(1/2) gives P(σ) for 1/2 ≤ σ < 3/4.

**G3 — hypotheses as the routes use them (binding).** The Lean's proofs use less than some filed
standing hypotheses. State these items at the weaker hypothesis:
- *3.4(iii), second clause, and PassagePlus (ge).* For every x ∈ ℝˢ, not only f-moderate x: if U
  is stable at (s, Ω) and d(S(s, x, base); U) is W-moderate, then
  d(S(s, x, base); U) ≤ₐ_f d(body(s, x); U).
  - The filed route already says it does not use that x is f-moderate. In Tr/Plus.lean (plus_ge)
    the hypothesis on x is an unused argument.
  - PassagePlus keeps its filed definition (a class that consumers take as an argument), and 4.3
    derives (ge) from this stronger clause.
- *Live in place of good at f.* For every live slot s (live in the sense of RestrictionSpacesOfStationsPartII 1.1):
  - 1.3's "tuned(s, i, canon) is onto and read(s, ⊤) = ⊤": tuned_surj and read_top use only
    liveness;
  - 2.1(i)–(ii): pad_shrink, pad_range and pad_fee use liveness and the d-moderate fare;
  - 2.3(iii)–(iv) for every x, not only f-moderate x: eye_slice, dry_pixel, pixel_slice and
    drip_slice use liveness only.
- The filed forms follow at once. Clause (v) of 2.3 and everything that uses the crossing keep
  "good at f".

## Suppliers

No supplier is on main. Each one is an open pull request, an accepted board design or a triaged
target (R1, R3). Ids by C3.

| Supplier | Board / PR | Order | State | Used here (filed ids) |
| --- | --- | --- | --- | --- |
| SpecializationToCommonQuotientsPartII | target #45915; DESIGN #47855 blocked | not in ORDER | triaged `part-ii` | all of it, as the filed paragraph says (C3) |
| SpecializationToCommonQuotients (Part I) | target #45914; DESIGN #47856 blocked | not in ORDER | triaged `design` | §1(g); §2(b), (c)(ii), (d), (g), (h)(iv); §3(e), (h) |
| HorizontalLengthAndPrimeStencils | DESIGN #47802, blocked | not in ORDER | triaged | §1(c); §2(c)(3), (e)(2), (e)(4), (g), (h), (i); §3(d)(2) |
| HorizontalLengthAndPrimeStencilsPartII | DESIGN #47807, blocked | not in ORDER | triaged | §1(a), (a)(4), (e)(4); §2(h)(3), (k), (l), (m); §3(b), (f), (g), (h) |
| RestrictionSpacesOfStations | PR #9131 | 625 | open | §6(a), §11(b) |
| RestrictionSpacesOfStationsPartII | PR #9230 | 636 | open | §2(c), (d); §9(2); §15(8) |
| SlotBundlesOfStations | DESIGN #45331, blocked | not in ORDER | triaged | §§6, 13(d), (e), 14(b), 15(a), (d), (g), 17(a), (c) |
| InternalWeakCurves | DESIGN #43396, blocked | not in ORDER | triaged | §§1(b), 8(a), 10(c), 12, 13–15, 19, 21 |
| HyperfiniteLengthCategories, PartII, PartIII | accepted board designs | 530, 528, 531 | no PR | C4's notions; HLC III 4.17(c) |
| RankAndOrderOfVanishing | PR #7620 | 61 | open | §4.1 (P(1/2); C1) |

What each gives, in short:
- Part II: setups, Γ, len, m, c, the swatches base, pad, offset and coat, ready, the register,
  feeds, hits, low, nodes, lo, hi, act, tuned, turn, dial, pixel, read, spin, cost, the corrected
  slot and its degree (2.6), budgets of ready matrices (2.8), Passage (3.1), space, fixed, paid,
  scan, depicts, command, carriers and Soundness (4.1–4.2), Tight (4.4), project and its carryings
  (5.4).
- Part I: the toll (1.1(g)); the dimension of a total (2.2(b)); soundness of the corrected curve
  (2.2(c)(ii)); carrying and credit (2.2(d)); wheels, price and its floor, the price of a still
  subobject, best masks (2.2(g)) and their existence (2.2(h)(iv)); screens (3.3(e)) and
  transmission for vivid etched panels (3.3(h)).
- HPS I–II: stencils, hits, feeds, E (I 1.1(c)); the slope bound, warm estimates, hl′ = hl for
  split U, cell masses, sized views, the cell criterion (I 2.2); integral scalars (I 3.3(d)(2));
  lens crossings (II 1.1), boundary sums (II 1.5(4)), the fee bracket (II 2.8(3)), rad(s) sized
  (II 2.11), station models (II 2.12), radial budgets 6·tax(s) (II 2.13), the lens at a hit (II
  3.2), reading totals (II 3.6), slot readings and their Lipschitz bounds (II 3.7), the depth factor
  (II 3.8).
- RSS I–II: slots apart; slices of a radial view; the height of a scalar, step and fare; the rank
  of a tuple of evaluations at slots apart; the kernel of hi at a pairing.
- SBS: sec(x) with vol 0 and d ≤ 0; shrinking through changeY; specialisations of ev, ver, id;
  width budgets (ev, ver, shrinking); the canonical degree bound; twists (inverse ver, budget 0).
- IWC: stop and pass; sizes on a sound curve over a compact category; specialisation of images;
  refunds and rebates; grading with the rebate; shrinking and fee; budgets compose.
- Mathlib, for C9 only: Submodule.finrank_mono, Finset.sum_add_distrib, Finset.sum_le_sum (all at
  the pin).

Placement: after SpecializationToCommonQuotientsPartII, which follows all of the above. None of these
suppliers cites this part except as a later part named in prose (Part I brief C9, Part II brief C6,
HPS II "No merge"). So there is no cycle.

Additions: none. The filing asks no supplier for an addition. Every supplier clause that the routes
use is stated where C3 cites it (report §3).

## Consumers

Eleven open filings cite this part (abbreviated `SCQ III` or `Part III`) by filed ids (C2
translates):
- SpecializationToCommonQuotientsPartIV (#46088): §1(a)(i), (ii) → 1.1(i), (ii); §1(e) → 1.5;
  §2(b)(ii) → 2.2(ii); §3(a) → 3.1; §3(b)(ii) → 3.2(ii); §3(d) (c ≤ 1/2) → 3.4; §4(b) → 4.2; and
  §1(b) in prose.
- InterpolationByReferenceFlags II, IV, V, VI, VII, VIII (#46158, #46374, #46375, #46420, #46490,
  #46622): §4(b), where Soundness is proved; they take Soundness as a hypothesis.
- SimultaneousVerticalRestriction III, IV (#46491, #46554): §4(b).
- CalibrationOfShiftedHeight II (#47029): §4(b), (c).
- GaugeChangeByExchange I (#47419): §4(b), (c); it takes Passage and PassagePlus as class arguments.
- The end goals ZerosOfEllipticLFunctions (PR #7622) and RankAndOrderOfVanishing (PR #7620) are
  reached through the family's assembly. They are named only (C5).

G1–G3 change none of these citations. The filed statements remain, and the general forms imply them.

## Sources

- **OAI26BSD.** OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*,
  OpenAI Math Release preprint, December 19, 2026 edition (M1).
  - From the authors' repository openai/math at commit 25d68c0 (Apache-2.0), licence class
    `author-page`, certified in `sources.toml`. Same key and file as the Part II and HPS manifests.
  - Machine-written, not refereed. Locators of C6, all read on the printed pages; comparisons
    only.
- **OAI26lib.** The formal library in the same repository (lean/OAI, Lean 4 with Mathlib) at commit
  25d68c0, `author-page`, certified. The manifest entry is keyed by SQ/Transfer/Close.lean.
  - All 21 files of the filing's Source lines were read through the sources service: SQ/Transfer/
    Drop, Profile, Pixel, Footfall, Rig, Pad, Rain, Floor, Release, Footprint, Kettle, Slice,
    Wheel, Still, Score, Gentle, Plus, Scalar and Close, and WFlags/PassagePlus and WFlags/Honor.
  - Consulted as text; nothing was built.
- Mathlib (the copy pinned by the content repository): the declarations of C9.
- No book or paper beyond M1 is needed. What M1 takes from its reference [34] at these places is
  not cited, as filed. Nothing is missing: `needs-references.toml` is not written.

## Risks

- **R1 — nothing statable at the pins.** Stations, slots, R_G, length categories, weak curves,
  corrections, wheels and lenses are board definitions. Tau Ceti has no internal-set or station
  machinery (its "horizontal length" is that of Newton polygons). `Suggested.lean` carries only the
  standard forms of C9. If the design finds them too thin to stand as the acceptance test, it says
  so in the README and adds no imitation of the station objects.
- **R2 — the base parts are triaged, not designed.** The designs of Parts I and II (#47856, #47855)
  are blocked. This brief assumes their briefs' id schemes (C3). The design of Part III follows
  their READMEs once they exist, and rechecks:
  - Part II's bare-setup convention (G1), in particular whether its carriers are defined for bare
    setups (G2);
  - whether Part II proves Tight (5) (C10);
  - the label of Part II 3.1's unconditional volume clause (C3).
- **R3 — board-only suppliers block the merge order.** Parts I and II, HPS I and II, SBS and IWC are
  triaged targets or blocked designs, not in ORDER.txt; HLC I–III are accepted designs without a
  pull request.
  - This design cannot be placed until they are.
  - Follow the section check's rules for suppliers with no content PR, as the family's packages
    do. Either keep their ids bare, with no signed id of theirs on a Needs line or in the
    Dependencies, or name them without ids on the Needs lines and list the signed ids in the
    Dependencies of each layer. Pick one form per README.
  - Sign RestrictionSpacesOfStations I–II and RankAndOrderOfVanishing, which have open PRs.
- **R4 — P(1/2) has the strength of the Riemann hypothesis.** G1 keeps it off every statement that
  does not use the crossing, and C11 marks its one use. A reviewer reading the filed sentence
  "every statement about a setup has P among its hypotheses" should find it replaced by G1's
  convention.
- **R5 — T2 routes.** Most items of Layers 1–3 are T2: the route names the Lean's steps.
  - Examples: "E is T-tiny term by term (the Lean's tactic)" in 1.2; "the Lean's uniform estimate,
    at one node in a private lemma" in 3.2; the comparison of depth(p)'s fare with J in 3.1.
  - The design must trace each step to a supplier section or name it as the Lean's step, with its
    file and declaration. It must not invent a route.
- **R6 — ids under load.** Part IV cites nine ids of this part, down to §1(a)(ii) and §3(b)(ii),
  and ten other filings cite §4(b), (c). Any scheme other than C2 breaks them. The Summary
  carries the filed → README table.
- **R7 — source quality.** M1 and OAI26lib are machine-written and unrefereed. Every T1 route here
  is written out, and I re-derived the arithmetic of 2.2(v), 3.3(v) and 3.4(i) (report §4). M1 is a
  comparison only, never the source of a statement.
