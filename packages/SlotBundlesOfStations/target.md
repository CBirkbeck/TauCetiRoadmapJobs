Verdict: design
Name: SlotBundlesOfStations
Base: none
Owner: none

# Slot bundles of stations: mode costs, swatches and the index; section bundles, tickets and decks; rent, the plateau and the slot bundle; pole budgets; radial slices

Filed as board issue #45309. The design reads the whole filed text in
`packages/SlotBundlesOfStations/filed.md`. This brief records the verdict. It binds the design to
the conventions C1–C9 and to the general statement G1 below. The report
(`reports/TARGET-SlotBundlesOfStations.md`) records the searches and the checks.

The most important items:
- **Verdict.** This is a new one-part roadmap, as filed. InternalWeakCurvesPartII's brief already
  names the library folder restated here, `RC/Square/STA`, as its future consumer ("no filing
  yet"). This target is that consumer. It does not continue a single base in the same direction:
  it builds particular bundles on the curve of a station and bounds their poles, on top of nine
  family roadmaps. No open target or design states these objects, so there is nothing to merge
  (Scope).
- **G1 (generality).** The slot bundles and all their budgets need only a factory whose chassis is
  solvent. The anchorage's pocket scale and the station's grid action are not used. G1 is a final
  target beside the filed station forms, and it rests on InternalWeakCurvesPartII's own G1
  (R2).
- **C3 (instances).** Several filed clauses are instances of supplier statements and are to be
  cited, not proved again: §4(a)–(b) (wraps and mounts, RSS II §20), §11(a) (the mesh, HLC II §9),
  §15(a) (IWC I §21 at u), and parts of §§2, 7(a), 19(a) (RSS II §2, RSS III §§1, 6).
- **C8 (one comparison to correct).** M2's display (20.1) bounds the degree of the canonical bundle
  itself. Its Lean form here is §13(a)–(b), with x·ν for every u-moderate signed width, not §15(g).
- **R1.** Every supplier is a board design that has not merged. None is in
  `merge-order/ORDER.txt`, in an open roadmap pull request or on main. No headline can be stated at
  the pins, so `Suggested.lean` carries standard forms only (C9).

| Supplier | Board | State | Used here (filed ids) |
| --- | --- | --- | --- |
| HyperfiniteLengthCategoriesPartII | #42868 | design, submitted | §§1, 2(d), 6, 8(f), 9(b), 9(e), 11(b), 12(b) |
| HyperfiniteLengthCategoriesPartIII | #42875 | design, submitted | §§8, 9, 12(c), 13(a), 14(b) |
| RestrictionSpacesOfStations | #42910 | design, submitted | §§6(a)–(d), 7(b)–(d), 8, 8(e), 9(a), 17–19, 18(a), 19(a) |
| RestrictionSpacesOfStationsPartII | #42933 | design, submitted | §§1(a)–(c), 2(a)–(d), 4(a)–(c), 6(b), 7, 8–13 and 15 (pages), 16(a), 20(a)–(b) |
| RestrictionSpacesOfStationsPartIII | #42932 | design, submitted | §§1(a), 2(a)–(b), 2(d), 3(a), 4(a)–(c), 5(a)–(b), 5(d), 6(a)–(f) |
| RestrictionToSynchronizedIntervals | #43245 | design, available | §§11(b), 12(c); §§7(a), 12(b) for G1 |
| RestrictionToSynchronizedIntervalsPartVI | #43278 | design, available | §§10(a), 10(c), 12(a) |
| InternalWeakCurves | #43396 | design, available | §§3, 4, 5, 6(a)–(c), 7, 8(a), 8(e), 10(a)–(d), 13(b), 14(b), 19, 20, 21 |
| InternalWeakCurvesPartII | #43399 | design, available | §§1–7 (with 5(c), 6(d), 7(a)–(b)), 9, 10, 12, and its G1 for G1 here |

## Scope

**Why `design`.**
- The filing calls this roadmap one part under its own name. It restates 28 files of the
  collection's Lean development: `RC/Square/STA/*` (19), `RC/Rectangle/{Rates, Cinders, ResSlice,
  SlicePower, LensOn}`, `RC/NSA/Transport` and `ER/Down/{SlotCode, Booking}`.
- It is not a Part II or a Part III. InternalWeakCurves is a calculus of weak curves in two filed
  parts. This target takes one curve, that of a station, builds named bundles on it and bounds
  their poles. Its inputs come from nine roadmaps at once (the table above), and none of them is
  continued in its own direction.
- InternalWeakCurvesPartII's brief (its C4 and Consumers) says that `RC/Square/STA` has no filing
  and that a future target restating it will be its consumer. That is this target, placed after
  InternalWeakCurvesPartII.
- The filed name fits, and it is used nowhere: not on main, not in `Completed/`, in no open roadmap
  pull request (`roadmaps grep` finds no "SlotBundles" and no "Square/STA") and in no board package
  except this one.

**No merge, not a duplicate.** I compared the target with every open target and design on the
board, with main, with the open roadmap pull requests and with the pinned Mathlib and Tau Ceti. I
compared by library file and by mathematical object (report, "Searches").
- *Library files.* No other filing on the board names any of the 28 files. The folder `RC/Rectangle`
  is split file by file with no file shared: the pages (RSS II), Vertical, Eval, Permit, Gap and the
  other consequences of the pages (RSS III), Fly (RSI VI §10), and here Rates, Cinders, ResSlice,
  SlicePower and LensOn. `RC/Square/WC/{Budget, BudgetShrink}` belong to InternalWeakCurves §21 and
  are cited, as filed.
- *Objects.* Slot bundles, swatches with worn and under, the index of a swatch, coal and ash,
  straight covers, section bundles, tickets, perron maps, decks, base and rent, slot codes, the
  plateau with peak, offset and widen, the intercept, the tax, credit, bank, advance, dyadic
  thickening, home and paint: no roadmap on main, no open pull request and no board filing states
  any of them.
- *Statements near the suppliers' own.* RSI VI §10(d) states range powY(m, e) =
  range changeY(twist(m, e), m). §1(b) here is a different inclusion, for any two modes with Sub,
  and it is proved from RSI VI §10(a). RSS III §6(d) bounds fare(p, sepBill) by
  2(t + 1/n)(diff(p) + log p). §1(d) here adds the case diff(p) = 0 through coal. Both stay here, as
  filed.
- *Homonyms, other objects* (C6): swatch (InterpolationAtRetainedPlaces §12, from `Frost/Swatch`;
  PressureLawsAndTaggedPacketsPartXII); tax (RestrictionSpacesOfStationsPartV, its tax(a) and
  Tax(a, b, A); InterpolationAtRetainedPlacesPartII, tax(D)); one-slot bundles of keys
  (InterpolationAtRetainedPlacesPartIII, VerticalFluxReductionPartII,
  SimultaneousFeasibilityOfPricesPartIV, open pull request #8871); decks (VerticalFluxReductionPartIII,
  SimultaneousArithmeticRealizationPartIV and V, ExtractionOfGaussianFlagsPartIII,
  SamplingFromExpandingNetsPartII); tickets and banks (SimultaneousFeasibilityOfPrices); home(c), a
  size in RSS II §2(c); views (RSS I §11 radial views; RSI §12(c) views of C at a scale).
- *Neighbour on the same manuscript section.* ExistenceOfInitialSquares (#45308, claimed) restates
  the arithmetic half of M2 Theorem 7.2. It refers to the paragraphs of M2 §20.1 on equal weights
  and on padding, for which §24 here has no counterpart. Its statements are row prices and plans
  from `SF/Initial`. It cites no section here and states no slot bundle, so the two share suppliers
  only.
- *Libraries.* Neither Mathlib nor Tau Ceti has length categories, rolls, weak curves or stations
  (Tau Ceti's only "hyperfinite" is about von Neumann algebras). Mathlib supplies
  exists_nat_pow_near for §21(a) (`Mathlib/Algebra/Order/Archimedean/Basic.lean`).

**What this roadmap owns.** Five layers and a closing comparison, in the filed order. Each layer is
named by its mathematics. The dependencies force Layers 1 → 2 → 3 → 4: the index of Layer 1 enters
the volumes of Layer 3, and the budgets of Layer 4 read those volumes. Layer 5 depends on suppliers
only. It stays last with its filed number, because no filing cites it and C1 keeps filed numbers.
1. *Mode costs, swatches and the index* (filed §§1–3): the cost of a mode at a prime and its laws;
   coal; swatches with twisting, worn and under, and common bounds; the index of a swatch with its
   twist and change laws, and ash.
2. *Section bundles, tickets and decks* (filed §§4–9): mounted portals and stages of maps; straight
   covers and their marks, clips, volumes and poles; the section bundle sec(x); tickets and perron
   maps; the deck of a swatch at a ticket, its shrinkings; arrows and specialisations between decks.
3. *Rent, the plateau and the slot bundle* (filed §§10–14): base and rent with their laws; slot codes;
   the plateau (terrace widths, peak, offset, widen and the ticket at a peak); the slot bundle
   S(s, x, M) with its intercept and volume, arrows, shrinkings and specialisations; branches, home
   and paint.
4. *Pole budgets of slot bundles* (filed §§15–22): width budgets, the tax and the critical slot,
   the canonical degree bound; restriction; twists; change of swatch; credit, bank and advance; the
   dyadic branch bound; dyadic thickening; the branch budget 6·tax(s).
5. *Radial slices against restriction, powers and lenses* (filed §23).
6. *The manuscript against this roadmap* (filed §24): a comparison section, no statements.

**Headlines.**
- §13: the slot bundle and its volume, vol S(s, x, M) =ₐ_u intercept(s) + x·ν_s + index(s, M) for
  u-moderate x and worn M, with −μ_s·ν_s ≤ₐ_r intercept(s) ≤ res(K0·self_s).
- §15(c), (f), (g): the width budget max(0, x − y)·ν_s; the critical slot against sec(μ_s) with
  budget tax(s) = (K0 + 2)·self_s; d(U) ≤ₐ_u tax(s) + max(x, 0)·ν_s on S(s, x, canon).
- §16(c) restriction (tax(t)); §17(c) twists (0); §18 change of swatch; §22(b), (d) branch matrices
  (tax(s) for dyadic s, 6·tax(s) in general).
- §23: radial slices of restriction, power and lens maps.
- G1: all of the above for every factory whose chassis is solvent.

**Imported by name and section, never restated** (filed ids; once a supplier's README exists, use
its README id through its Conventions table, C5). See the supplier table and `## Suppliers`.

**Not in this roadmap.**
- The curve of a station and the calculus of weak curves: InternalWeakCurvesPartII §12 and
  InternalWeakCurves, including the calculus of pole budgets (InternalWeakCurves §21).
- The pages and their consequences that the suppliers state: RSS II §§8–16, RSS III §§1–6,
  RSI VI §§10, 12.
- M2 §16.1.3's exact affine degree formula, and the parts of M2 §20.1 that have no counterpart in
  the Lean (Construction 20.1, equal weights, padding, local matrix actions, the probe deficit, the
  remaining clauses of Lemma 20.2). They are named in the comparison section only.
- Every use of slot bundles. No filing yet (Consumers).

### Conventions (binding on the design)

- **C1. Section ids.**
  - Number the sections `### L.k`, with the filed number k as the minor id: Layer 1 = 1.1–1.3,
    Layer 2 = 2.4–2.9, Layer 3 = 3.10–3.14, Layer 4 = 4.15–4.22, Layer 5 = 5.23 and the comparison
    6.24. If a check refuses ids that do not run contiguously, renumber, and map every filed `§k(x)`
    to its README id in one Conventions table.
  - Clause letters stay. A new clause takes the next free letter: G1 is 3.13(f). No filing cites
    this roadmap yet, so these ids constrain nothing downstream.
- **C2. Locators.**
  - M2 (OAI26TSF) is cited by printed number and printed page, never by the filed `build/main.tex`
    line. Printed pages equal page positions (running heads read on pp. 438, 439, 500–502):
    - §16.1.3 "Sections and their restriction spaces", with the degree formula of the canonical
      bundle S[w], p. 438;
    - §20.1 "The arithmetic square over a fixed number field", from p. 500, and Construction 20.1,
      p. 500;
    - Lemma 20.2 "The real basic square" and display (20.1), p. 501;
    - the paragraphs of its proof: "Equal weights for the embeddings above a prime" and "The width
      needed for the matrix actions" (the filed "identities between widths of equal standard
      part"), p. 501; "Rectangular matrices by padding with zeros", pp. 501–502; "Local matrix
      actions and degree bounds", with the canonical degree at critical width and the probe
      deficit, p. 502; the slot length argument (nested orders of equal thickness, bands with the
      same real endpoints), p. 502.
  - The formal library (OAI26lib, commit 25d68c0) is cited by file and declaration name. Write the
    declaration names without backticks, in parentheses after the file, so that the gate does not
    take them for pinned-library names. The filed `file:line` ranges lie within their files
    (report), but they are not README locators.
- **C3. Instances of supplier statements: cite them, do not prove them again.** Each item below
  stays as a one-line recall that cites its source, or as the one-line bridge named.
  - §4(a): the hypotheses (Im_B(X) ≤ U, π surjective, ker π = Im_B(U)) say that π is a wrap of
    length B (RSS II §20(b)). State it as "a wrap of length B mounts to a portal valid at B
    (IWC II §2)". The library's lemma is Fit.lean (valid_mount).
  - §4(b): Mounts(f, g, π, π′) read elementwise is RSS II §20(a). That reading is "maps" for the
    mounted portals (IWC II §1). Keep the bridge and cite RSS II §20(a).
  - §6(a), validity of mount(slice(x, p)): RSS II §20(b), last sentence (the crop projection is a
    wrap of length B), with RSS II §4(b)–(c) and §4(a) here.
  - §11(a): the approximation clause is HLC II §9(b) at x/v(G), with cap of HLC II §9(e). roundCap
    is this roadmap's chosen map (internal choice). Its definition is own, the estimate is cited.
  - §15(a): InternalWeakCurves §21 at σ = u, using u ≤ r. A recall line with no route of its own
    (the library's Width.lean, Arrow.bill and Shrink.bill).
  - §2(b): under is kept by twisting (RSS III §6(b)); canon is under sep and sep under ratio (RSS II
    §10, clause (10)).
  - §7(a): fare(p, 0) = 0, fare(p, −e) = −fare(p, e) and fare(p, e − f) = fare(p, e) − fare(p, f)
    (RSS II §2(a), (c)); powMat(p, e) Full (RSS III §1(a)); log q u-moderate (RSS I §7(c)).
  - §19(a): natMat(ab) = natMat(a)·natMat(b) (natMat = scalar, RSS II §2(a), multiplicative by
    RSS III §1(a)); ht(bank) ≤ credit, bank Cheap and Full (RSS II §2(c), RSS III §1(a)) at
    m = bookingNum. bookingNum > 0, its divisibility, the formula for credit, booking/n ≥ floorWide
    and the moderations stay own.
  - §13: the cast along Y(s, p, m) = Vy(μ_s, p) (RSS II §11, clause (18)). If HyperfiniteLengthCategories
    §§9–11 states that a cast along an equality of indices is legal, cite it. Otherwise keep the
    one-line remark (NSA/Transport.lean, transport and plot_transport).
- **C4. Direction.**
  - Cite only the suppliers under Suppliers. SlopesOfHermitianVectorBundles §§1.2 and 1.7 (on main)
    are counterparts of §3(b)–(c), with no instance claimed. They go in a Classification or
    Counterpart line, in prose, never on a Needs line.
  - Name consumers only under "Downstream consumers", never in Scope; a Scope sentence that names a
    roadmap is read as a supplier edge. ExistenceOfInitialSquares is a neighbour, not a supplier,
    and goes into no Needs line.
  - No supplier's filing cites this roadmap (report), so there is no cycle.
- **C5. Supplier ids.**
  - Every supplier's brief keeps its filed numbers as minor ids (their C1). Write `Supplier L.k(x)`
    once that README exists, else the filed `§k(x)` with the roadmap's full name.
  - Page clauses are cited as the section and clause of RSS II: the hot page (23) is RSS II §11,
    clause (23); the flight page is §10, the tray page §12, the mask and price pages §13, the
    section page §8, the cold page §9 and the lens page §15.
  - Spell out supplier names. The filed abbreviations (HLC II, RSS I, IWC I, RSI VI) go in the
    Conventions table only.
  - Recheck each id at the supplier's README when the design is written (R2).
- **C6. One name per object.** One Notation table fixes each of these.
  - *Clashes inside the filing.*
    - d: the scale d (RSS II §1(a)) and the degree d(U) (InternalWeakCurves §6(b)), both in §§5,
      6, 15. Keep d(U) for the degree and give the scale another symbol.
    - D: leakage D(U, V) (HLC III §8) and D = v(d) (§12). Rename the second.
    - m, n: modes m, n; m = floorWide (§12); the order m(n) (RSS I §6(a)); and the station
      parameter n ∈ ℕˢ, which appears beside the mode n in §1(d)–(e). Give the modes and the
      floorWide abbreviation other letters.
    - t: the thickness s.t, a second slot t ≤ s, and the roof t of InternalWeakCurvesPartII.
      Write the thickness as t_s and give the second slot another letter.
    - S: the slot bundle S(s, x, M), the endomorphism S (§23(a)) and the live slot S ≥ s (§23(d)).
    - U: the swatch untwist(i, canon) (§§10, 20) and subobjects U.
    - B: res(bar) and the local family B (§23(d)). R: R_G and a range R (route of §3(c)).
      h: the scale h and a G-moderate h (§§1(c), 23(c)). k: a speed, a step and the Pairing index.
      c: a budget and the quantity c of §1(e). x: widths and elements (§23(a)).
    - Route(s, M, N, A) (§19(c)) against the "Route." heading of every section: rename the
      predicate.
    - view (the ticket of §12(e)) against radial views (RSS I §11) and views of C at a scale
      (RSI §12(c)): rename it.
    - home(s, m) (§14(c)) against home(c), a size in RSS II §2(c): rename it.
    - π_U = height(pull U) (§5(c)) against the maps π of §4.
  - *Against other roadmaps* (record in the Notation table): index (the index of nested lattices
    of InternalWeakCurvesPartII §2(c), M2's index in a window, the index of an internal type in
    HyperfiniteLengthCategories), tax, swatch, deck, ticket, bank, credit, advance and paint (the
    homonyms listed under Scope). root keeps InternalWeakCurvesPartII §4's meaning, the root bundle
    of a cover.
- **C7. Statuses as filed.**
  - Every section is "definitions" with T1 statements, or T1. There is no deep term. Each route
    writes out every inequality that the Lean's tactics close, as filed.
  - I checked these routes by hand: §§3(c), 7(b), 10(d), 10(f), 13(b), 15(c), 15(e), 15(f), 17(b),
    20(c), 21(a)–(c), the total 6·tax(s) of 22(d), and 23(a). I found no error (report).
  - The library proves every filed statement: every declaration that the filed Source lines name
    exists at commit 25d68c0, every range lies within its file, and none of the 28 files contains
    `sorry` or an axiom (report).
- **C8. Comparisons, checked against M2.**
  - §13 against M2 §16.1.3 (p. 438): under the two-sided hypotheses the manuscript has
    deg S[w] = wν + Δ with −μν ≤ Δ ≤ C·tν·log(2/λ). This is as filed. Add that K0·self_s =
    K0·t·ν·log(2/ℓ) (RSS I §6(a)) has the manuscript's shape, with K0 for C and ℓ = log(b/a) for λ.
  - §§15 and 24 against display (20.1) (p. 501). (20.1) bounds the degree of the canonical bundle
    itself, deg S[w] ≤ wν + C₁·tν·log(2/ρ) for every real w. M2 applies it to whole tuple slots
    (§20.3, p. 508). The Lean form of that bound is §13(a)–(b) at canon:
    vol S(s, x, canon) =ₐ_u intercept(s) + x·ν_s ≤ res(K0·self_s) + x·ν_s for every u-moderate
    signed x, with no max(x, 0). §15(g) is a different statement: a bound on d(U) for every U ≤ X(s),
    with tax(s), and weaker for negative x. The comparison lines in §15 and §24 must say this, and
    must not give §15(g) alone as the Lean form of (20.1).
  - The other lines of §24 match pp. 500–502 (C2).
  - SlopesOfHermitianVectorBundles §1.2 (the comparison formula, with Σ_𝔭 idx_𝔭(E′ : E)·log N𝔭)
    and §1.7 (μ̂(Ē(c)) = μ̂(Ē) + c) state what the filing says. Counterparts only (C4).
- **C9. The acceptance test.**
  - No headline can be stated at the pins: R_G, length categories, weak curves, stations and pages
    are board definitions.
  - `Suggested.lean` states standard forms only, each a check of a filed statement over Mathlib
    alone. None is a separate target. No `set_option`, no sorry'd data, and imports of the needed
    Mathlib modules only (no Tau Ceti module is needed):
    1. §21(a), which is already a statement about reals: for real n, x > 0 there is y with
       x ≤ y ≤ 2x and ⌈n·y⌉ = 2^k for some k ∈ ℕ (Int.ceil; the route uses exists_nat_pow_near).
    2. §23(a), its two linear-algebra assertions over a field, with V, W finite-dimensional:
       - for f : V →ₗ W surjective and S : V →ₗ V with f ∘ₗ S = f and finrank (range S) =
         finrank W, ker f = ker S;
       - if ker f = ker S, S maps U into U and f x ∈ U.map f, then S x ∈ U.
    3. Optional, §§15(e) and 21(c) for real stamps: for 0 < a < b ≤ 2a and t > 0, put
       ℓ = log(b/a), ν(t) = t(1/a − 1/b) and self(t) = t·ν(t)·log(2/ℓ). Then t·ℓ·ν(t) ≤ 2·self(t),
       hence K0·self + μ·ν ≤ (K0 + 2)·self; and self(t′) ≤ 4·self(t) for t ≤ t′ ≤ 2t.
  - The design elaborates each form against the pins with the commands its brief gives.

## Final targets

Each filed section is a final target, at the filed generality and with the filed hypotheses and
status (C7). The clauses that C3 turns into recalls are the exception. The filed text states the
targets, and they are not repeated here. The locator `filed §k(x)` is a section and clause of the
filed text. Library locators are files and declarations of OAI26lib at commit 25d68c0, under
`lean/OAI/NumberTheory/RankCircuits` (RC) and `lean/OAI/NumberTheory/EllipticRank` (ER).

| Id | Filed | Content | Status | Library (file: declarations) |
| --- | --- | --- | --- | --- |
| 1.1 | §1(a)–(e) | cost monotone under Sub; ranges and kernels of changeY against powY; FliesV at the gap bill, changeDepth and its three inclusions; coal and fare(sepBill) ≤ (t + 1/n)·coal; cost bounds at sep, ratio and every valid mode | definitions; T1 | RC/Rectangle/Rates.lean (cost_mono, flies_gapBill, range_changeY, ker_changeY, changeDepth, mod_changeDepth, change_suffix, change_bar, change_ker_suffix); RC/Rectangle/Cinders.lean (coal, coal_bounds, fare_coal, cost_sep_le, cost_ratio_le, cost_bounds, mod_cost) |
| 1.2 | §2(a)–(c) | swatches, twist, worn, under; common upper and lower bounds | definitions; T1 | RC/Square/STA/Swatch.lean |
| 1.3 | §3(a)–(e) | index(s, M), its value at canon, twist law, change law as a sum of leakages, moderation; ash and index(s, sep) | definitions; T1 | RC/Square/STA/Index.lean (index, index_canon, index_twist, index_change, mod_index, coal_lt, ash, ash_bounds, index_sep) |
| 2.4 | §4(a)–(d) | mounted portals (C3), stages of maps, maps of stages along Pass | definitions; T1 | RC/Square/STA/Fit.lean |
| 2.5 | §5(a)–(d) | straight covers: products, zero gain, marks, clips, volumes, the pole bound through the pull of a graph | definition; T1 | RC/Square/STA/Straight.lean |
| 2.6 | §6(a)–(d) | the section bundle sec(x): a straight cover, volume 0, arrows along Pass, its reductions | definitions; T1 | RC/Square/STA/Section.lean |
| 2.7 | §7(a)–(c) | tickets, untwist, perron; the index after untwisting; perron surjective with the kernel of ev | definitions; T1 | RC/Square/STA/Ticket.lean |
| 2.8 | §8(a)–(e) | decks: height of ker perron, the root, valid ways, deck(M), straightness at the seated canon, arrows, shrinkings through changeY | definitions; T1 | RC/Square/STA/Deck.lean |
| 2.9 | §9(a)–(e) | arrows and specialisations between decks: vertical matrices, ascent of seat, evaluation, restriction | T1 | RC/Square/STA/Ascend.lean (arrow_ver, ascend, spec_ascend, arrow_ev, arrow_res, spec_res', spec_id, spec_res, spec_ev) |
| 3.10 | §10(a)–(f) | base and rent; independence of the seat; vol − index constant at r; the rent bounds and monotonicity | definitions; T1 | RC/Square/STA/Rent.lean (base, pull_bot, pull_top, base_le, base_eq, base_le_base_code, base_le_base, shift_under, shift, rent, rent_eq, rent_add, rent_upper, vol_canon, vol, rent_mono, rent_lower) |
| 3.11 | §11(a)–(c) | roundCap (C3), slot codes and representatives, equal kernels of evaluation | definitions; T1 | ER/Down/SlotCode.lean (upper, choice, roundCap, upper_approx, SlotCode, slotCode, representatives, near_slot, ker_trim, ker_same_slot) |
| 3.12 | §12(a)–(e) | terrace widths, rate, peak, offset, center, widen and the ticket at a peak | definitions; T1 | RC/Square/STA/Plateau.lean (Here, clamp, Here.ticket, Here.rate, Here.code_rate, Here.below_rounded, exists_peak, peak, here_peak, maximize, Here.mod, room, level, offset, center, widen, seat, bounds, window, wide, widen_at, view, rent) |
| 3.13 | §13(a)–(e); G1 as (f) | the slot bundle, intercept, volume (headline), arrows, shrinkings, specialisations | definitions; T1 | RC/Square/STA/Slot.lean (slot, intercept, slot_eq, intercept_lower, intercept_upper, slot_vol, slot_vol_canon, slot_arrow_ev, slot_arrow_ver, slot_shrink, slot_spec_ev, slot_spec_res, slot_spec_id, slot_spec_change); RC/NSA/Transport.lean |
| 3.14 | §14(a)–(d) | pulls of branch graphs; specialisation of br and ver; home and paint | definitions; T1 | RC/Square/STA/Paint.lean (pull_MM, spec_br, slot_spec_br, slot_spec_ver, home, paint, spec_to_home, spec_from_home, slot_red, home_spec_ver, home_spec_br, home_spec_change, home_spec_res) |
| 4.15 | §15(a)–(g) | width budgets, the tax, the critical slot, the canonical degree bound | definitions; T1 | RC/Square/STA/Width.lean (Arrow.bill, Shrink.bill, slot_arrow_id, slot_price_width, slot_width, slot_ev, slot_ver, tax, tax_covers, tax_std, slot_critical, slot_upper_canon) |
| 4.16 | §16(a)–(c) | rent diameter tax(s); restriction with budget tax(t) | T1 | RC/Square/STA/Restrict.lean (rent_diameter, res_between, slot_res) |
| 4.17 | §17(a)–(c) | inverse powers; volume under twists; twist budgets 0 | T1 | RC/Square/STA/Twist.lean (twist_nonneg, turn_inverse, twist_vol, twist_exact, slot_twist, slot_twist_back) |
| 4.18 | §18 | change of swatch | T1 | RC/Square/STA/Transfer.lean (slot_transfer) |
| 4.19 | §19(a)–(d) | credit, bank (C3 for its matrix facts), the route predicate, advance and its index | definitions; T1 | ER/Down/Booking.lean (credit, bookingNum_pos, bookingNum_dvd, credit_eq, booking_load, credit_ok, bank, bank_ht, bank_cheap, bank_full, natMat_mul, bank_flies); RC/Square/STA/MaskPole.lean (Route, Route.twist, OkB.route_sep, OkB.route_sep_from, advance, worn_advance, index_advance) |
| 4.20 | §20(a)–(c) | the dyadic branch bound tax(s) at r | T1 | RC/Square/STA/MaskPole.lean (advance_vol, booked_pole, dyad_pole) |
| 4.21 | §21(a)–(c) | dyadic thickening of reals and slots; tax(t) ≤ 4·tax(s) | T1 | RC/Square/STA/Dyad.lean (thicken, dyad_above, dyad_above_cost); Mathlib exists_nat_pow_near |
| 4.22 | §22(a)–(d) | transfer of branch budgets; the dyadic and the general branch budgets tax(s), 6·tax(s) | T1 | RC/Square/STA/Branch.lean (slot_br_transfer, slot_br_dyad, via_dyad, slot_shift_to, slot_br) |
| 5.23 | §23(a)–(d) | radial slices against restriction, powers and lenses | T1 | RC/Rectangle/ResSlice.lean, SlicePower.lean, LensOn.lean |
| 6.24 | §24 | M2 §20.1 against this roadmap, one line each, with the correction of C8 | comparison | none |

### General statement beside the filed ones (principle 3)

- **G1. Slot bundles of every factory with a solvent chassis** (new clause 3.13(f); the hypotheses
  of §§4–22 relaxed accordingly).
  - *Statement.* Let z be a factory (RSS II §16(a)) whose chassis is solvent (RSI §12(b)). Its cold
    category is then compact: full stock is a field of solvency, and compactness is full stock
    (RSI §7(a)). By InternalWeakCurvesPartII's G1, z has a curve that is graded, free and has small
    products. Define the swatches, index, section bundles, tickets, decks, rent, plateau, slot
    bundles, intercept and tax as in §§2–14 with z in place of a station. Then §§13(a)–(e), 14 and
    15–22 hold for z as filed. The page statements §§1, 11(c), 19(b) and 23 already name only their
    page classes.
  - *Why it holds.* The library's Station is a Factory with two more fields:
    - an Anchorage, which is solvency plus a pocket scale;
    - a GridAction on the sheets (Rectangle/Port.lean).

    Compactness of C comes from solvency alone (Port.lean, Station.compact, from the stock field).
    None of the 28 files mentions the grid action, the pocket scale, the anchorage or compactness.
    They use z only through its factory fields, the curve and the instances. The legal choices of
    §§11–12 rest on HLC II §§8(f), 9(b), 9(e), which assume no pocket scale.
  - *Check left to the design.* The pocket scale is an instance in the library, so a cited
    statement could use it without naming it. The design checks section by section that no route
    does. If one does, G1 keeps the pocket scale, which means a factory with an anchorage and only
    the grid action dropped.
  - *Instance.* A station (RSI §12(c)) is a factory with an anchorage, so its chassis is solvent. The
    filed §§1–24 are this case and stay final targets as filed.
  - *Use.* Consumers can build slot bundles without the grid action, which only the rebasing
    contracts need. Status: T1, given InternalWeakCurvesPartII's G1 (R2).

No other filed statement is a special case of a more general one that the sources support:
- §§4, 21(a) and 23(a) already hold for every length category with rolls, every real, and every
  surjection and endomorphism.
- The volume formula holds up to =ₐ_u for u-moderate widths. The exact affine formula of M2
  §16.1.3 is a manuscript statement, and neither the Lean nor the cited suppliers prove it. It is a
  comparison (C8), not a target.
- §15(g) uses max(x, 0)·ν. For U = ⊤ the sharper bound with x·ν is §13(a)–(b), which is stated
  already. A sharper per-subobject form for negative widths would be a new statement with no
  source, so it is not added.

## Suppliers

**On the board** (designs; none in `merge-order/ORDER.txt`, on main or in an open roadmap pull
request; this roadmap follows all of them). I read each cited section in its filed text (report).
- **HyperfiniteLengthCategoriesPartII** (#42868): §1 (relations), §2(d) (moderate and tiny across
  scales), §6 (R_G, val, res), §8(f) (legal maximisers), §9(b), (e) (the mesh and cap), §11(b)
  (residue integrals of moderate terms), §12(b) (residue sums).
- **HyperfiniteLengthCategoriesPartIII** (#42875): §8 (leakage), §9 (objects, zones), §12(c)
  (rank–nullity), §13(a) (injective, surjective), §14(b) (leakage of subobjects).
- **RestrictionSpacesOfStations** (#42910): §6(a)–(d) (slots, μ, ν, self, cells, trims), §7(b)–(d)
  (K0, the scales, the menu, q, ramified primes in the menu), §8 with (e) (rolls), §9(a) (free bars),
  §§17–19 with §18(a), §19(a) (gauges).
- **RestrictionSpacesOfStationsPartII** (#42933): §1(a)–(c) (d, floorWide, live, widths, dyadic),
  §2(a)–(d) (matrices, fare, load, step, OK, Cheap, Full), §4(a)–(c) (chassis, lane wire, crops),
  §6(b) (twist, valid), §7 (the printing), §§8–13 (section, cold, flight, hot, tray, mask and price
  pages, with Seat, unwind, Mounts, MM, emit, booking, bookingNum, booked), §15 (lens page), §16(a)
  (factories), §20(a)–(b) (mounts and wraps, C3).
- **RestrictionSpacesOfStationsPartIII** (#42932): §1(a) (scalars), §2(a)–(b), (d) (integrality,
  coherence, diff ≤ rd), §3(a) (section maps), §4(a)–(c) (branch actions), §5(a)–(b), (d)
  (evaluation, restriction), §6(a)–(f) (flights, sepBill, ratioBill, tolls, gap bills).
- **RestrictionToSynchronizedIntervals** (#43245): §11(b) (rolls of products), §12(c) (anchorages,
  stations); for G1 also §7(a) (compact means full stock) and §12(b) (solvent chassis).
- **HyperfiniteLengthCategories** (#42849): §§9–11 (legal families), only if it states that a cast
  along an equality of indices is legal (C3, the remark of §13).
- **RestrictionToSynchronizedIntervalsPartVI** (#43278): §10(a), (c) (flight calculus on hot slots),
  §12(a) (suffix saturation).
- **InternalWeakCurves** (#43396): §3 (bundles, marks, reductions, arrows), §4 (soundness, with its
  clause (5)), §5 (freeness), §6(a)–(c) (speeds, clip, d, vol, pole, best subobjects), §7 (the clip
  as a Lipschitz majorant), §8(a), (e) (sizes), §10(a)–(d) (specialisation), §13(b) (grading),
  §14(b) (products), §19 (wear, fee, shrinking), §20 (damage), §21 (pole budgets).
- **InternalWeakCurvesPartII** (#43399): §§1–3 (portals, validity, products), §4 (covers, the
  modification, its arrows), §5(c) (specialisation through portals), §6(d) (recut), §7 with (a)–(b)
  (stages, pull), §9 (backs, the yard), §10 (freeness of the yard), §12 (the curve); its G1 for G1
  here.

Every id above exists in its supplier's filed text with the content this roadmap uses (report). No
filed text of these suppliers cites this roadmap, and none of their briefs lists it as a consumer:
it was filed after them. InternalWeakCurvesPartII's brief anticipates it.

**On main (counterparts, not inputs).** RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles
§1.2 (comparison formula) and §1.7 (twist of the slope), for §3(b)–(c), as filed (C4).

**Libraries.** Mathlib: exists_nat_pow_near (§21(a)); for C9, Int.ceil,
LinearMap.finrank_range_add_finrank_ker, Submodule.map, Real.log. Tau Ceti supplies nothing.

**Additions.** The filing asks no supplier for an addition, and the triage finds none needed. Two
notes for the suppliers' designs, not commitments:
- InternalWeakCurvesPartII's G1 is used here by G1. If its design drops G1, G1 here lapses (R2).
- RSS II's brief already counts §20(a)–(b) among the ids other parts consume. This roadmap
  consumes them too (C3). §4(a) here uses only the definition of a wrap, not RSS II's G2 (wraps in
  bars longer than 2B).

## Consumers

- **No filing on the board and no open roadmap pull request cites this roadmap.** I searched the
  board's filed and triage files, the issue bodies of the targets filed beside it (#45305–#45308),
  a board-wide issue search for the name and for "slot bundle", and `roadmaps grep`.
- **In the library**, the files that import `RC/Square/STA` apply the slot bundles and their
  budgets. They are the counterpart of M2 §§20.2–20.4, which use Lemma 20.2 and (20.1). No board
  target restates them yet. A future target that does will consume this roadmap.
- Through it, the family's end goals named by the filing: RankAndOrderOfVanishing and
  ZerosOfEllipticLFunctions (open roadmap pull requests, `merge-order/ORDER.txt` lines 61 and 603)
  and TateShafarevichFiniteness (main). None cites this roadmap directly.

Merge order: after HLC II, HLC III, RSS I, RSS II, RSS III, RSI I, RSI VI, InternalWeakCurves and
InternalWeakCurvesPartII, and so after their own suppliers.

## Sources

Both are in `packages/SlotBundlesOfStations/sources.toml`, which checks with no problems. The
service fetched each from the authors' repository at commit 25d68c0 (licence class author-page,
Apache-2.0; machine-written, not refereed) and certified it. The keys are those of the family's
other manifests. No text is missing, and `needs-references.toml` is not written.

| Key | Work | Locators (printed pages = page positions) | Used for |
| --- | --- | --- | --- |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | §16.1.3, p. 438; §20.1 from p. 500; Construction 20.1, p. 500; Lemma 20.2 and display (20.1), p. 501; the paragraphs of its proof, pp. 501–502 (C2) | the comparisons of §§13, 15, 24 |
| OAI26lib | OpenAI, formal library, openai/math `lean/OAI` at commit 25d68c0 | the 28 files and declarations of the Final targets; located: `RC/Square/WC/{Budget, BudgetShrink}`, `RC/Square/{Curve, Station}`, `RC/Rectangle/{Port, Solvent}` | the routes and G1, read as text |

- Every filed description of M2 matches the PDF (report). The one correction is C8.
- No book or paper is cited, and none is needed. The routes are written in full from the cited
  sections, and §21(a) rests on Mathlib.

## Risks

- **R1. Foundations on the board.**
  - Every object rests on board designs that have not merged: HLC II, HLC III, RSS I–III (submitted)
    and RSI I, RSI VI, InternalWeakCurves, InternalWeakCurvesPartII (available, unwritten).
  - The design can be written now against the filed numbers (C5). It merges after all of them.
  - At the pins, `Suggested.lean` holds only the standard forms of C9.
- **R2. Suppliers not yet designed.**
  - InternalWeakCurves and InternalWeakCurvesPartII carry most routes here (budgets, shrinkings,
    specialisation, covers and stages). If their designs renumber, rename (speed, clip, fee, recut)
    or change a hypothesis, the Conventions table here follows them.
  - G1 needs InternalWeakCurvesPartII's G1. If that design does not state it, G1 here lapses: no
    curve is then defined beyond stations, and restating one here would duplicate
    InternalWeakCurvesPartII. The filed station forms stand.
- **R3. The pocket scale in G1.** It is an instance in the library. The design checks that no route
  uses it, and if one does, it keeps it (G1, "Check left to the design").
- **R4. Letters and words.** The filing reuses d, D, m, n, t, S, U, B, R, h, k, c and the words
  Route, view and home (C6). One Notation table must fix each before the routes are written.
- **R5. Comparisons.** The filed comparison of §15(g) with display (20.1) is incomplete (C8). The
  design corrects it in §§15 and 24. All other manuscript lines were checked against pp. 438 and
  500–502.
- **R6. Unrefereed sources.**
  - Everything rests on a machine-written, unrefereed library and manuscript. The manuscript is used
    for comparisons only.
  - Every filed Source range lies within its file, and the 28 files contain no `sorry` and no axiom.
