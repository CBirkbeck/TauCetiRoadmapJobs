Verdict: part-ii
Name: HorizontalLengthAndPrimeStencilsPartII
Base: HorizontalLengthAndPrimeStencils
Owner: none

# Horizontal length and prime stencils, Part II: lens crossings and their totals; bar, radial and vertical-lens models and the fee; low and high lens readings

Filed as board issue #45775. The design reads the whole filed text in
`packages/HorizontalLengthAndPrimeStencilsPartII/filed.md`. This brief records the verdict and binds
the design to the conventions C1–C8 and the general statement G1 below. The report
(`reports/TARGET-HorizontalLengthAndPrimeStencilsPartII.md`) records the searches and the checks.

The most important items:
- **Verdict.** Part II of HorizontalLengthAndPrimeStencils, as filed. Part I (board issue #45774,
  claimed, no file on the board yet) states stencils of a pair of slots, masses, horizontal length
  under a radial view and stability under vertical scalars. This part takes those objects to the
  lenses of a station: sums over lens crossings, the fee of a vertical lens for stable subobjects,
  and the low and high readings with their totals. It continues Part I in the same direction and
  plans nothing that Part I or another roadmap owns.
- **Keep the filed numbering (C1).** Nine open board targets cite this part by filed `§N(x)`,
  down to sub-items such as §2(h)(5) and §3(g)(3) (Consumers). Number the sections `N.m`, where m
  is the position of the letter x: §2(h)(5) = 2.8(5), §3(f) = 3.6.
- **P is RankAndOrderOfVanishing 4.1, not "§5" (C4).** In the only open head (#7620) the estimate P
  is 4.1, the prime count with one constant on [1, ∞). Part I's filing has the same stale "§5".
  In the collection's Lean, P is the field `pnt` of the stencil, so it enters Part II only through
  the lens crossing, as the filing says. 4.1(c) states that P(1/2) holds.
- **G1.** The arithmetic of a pairing (§1(f) and the identities at the head of §3) holds for any two
  slots whose bands differ by a real factor P ≥ 1, with any λ > 0 in place of log p. Liveness and
  the menu enter only the moderation clauses. G1 is statable at the pins and gives `Suggested.lean`
  a real-number target (R1).
- **R1.** No supplier is on main. Every object of the headlines (stations, slots, length categories
  at a scale, rolling actions, free bars, lenses) lives in suppliers that are board designs or open
  pull requests. The filed headlines cannot be stated at the pins.

| Supplier | Board / PR | State | Used here (filed ids; README ids by C3) |
| --- | --- | --- | --- |
| HorizontalLengthAndPrimeStencils (Part I) | #45774 | target, claimed; no triage yet | §§1(c), 1(f)–(h), 2(a)–(f), 2(h), 3(a), 3(c), 3(d) |
| HyperfiniteLengthCategoriesPartII | board design, accepted; ORDER 528 | no PR | §§1, 2, 7(b), 8(a), 9(b), 10(c)–(d), 11(d), 12(a)–(b) |
| HyperfiniteLengthCategoriesPartIII | board design, accepted; ORDER 531 | no PR | §§8, 8(b), 9(c), 12(b)–(d), 14(b) |
| RestrictionSpacesOfStations | PR #9131; ORDER 625 | open | §§6, 7(c), 8, 9(a)–(b), 11(a)–(c), 12(a)–(c) |
| RestrictionSpacesOfStationsPartII | PR #9230; ORDER 636 | open | §§1(a)–(c), 2(a), (c), (d), 6, 7, 9, 11, 15 (clauses (1), (3), (4), (6)–(9)), 16(a)–(b) |
| RestrictionToSynchronizedIntervals | PR #9486; ORDER 644 | open | §§11(b), 12(c) |
| RestrictionToSynchronizedIntervalsPartIII | PR #9483; ORDER 658 | open | §7(a) (slope sandwich) |
| RestrictionToSynchronizedIntervalsPartVI | PR #9546; ORDER 661 | open | §§10(c), 12(b) (saturation, tiling) |
| InternalWeakCurves | board design #43396, blocked | triage only | §§3, 4, 5, 10, 13, 21 |
| InternalWeakCurvesPartII | board design #43399, blocked | triage only | §12 |
| SlotBundlesOfStations | board design #45331, blocked | triage only | §§6, 13, 14(b)–(d), 15(e)–(f), 18, 22(c), 23(b)–(d) |
| RankAndOrderOfVanishing | PR #7620; ORDER 61 | open | 4.1 (P) |

## Scope

**Why `part-ii`.**
- The filing calls this entry Part II of HorizontalLengthAndPrimeStencils and says it closes the
  roadmap. Part I is filed (#45774) and claimed for triage at the same time. Its scope ends with
  stencils, masses and volume totals (Part I §1), horizontal length with its cell criterion (§2),
  and stable subobjects and vertical actions (§3).
- Part II starts there. It sums over stencils that are also lens crossings at a station, measures
  the leakage of reductions out of vertical powers by horizontal length, and adds the per-hit lens
  readings into horizontal length and dimension. Every one of its sections reads Part I. Part I
  names Part II only in its Scope and Needs nothing from it, so there is no cycle.
- The name `HorizontalLengthAndPrimeStencilsPartII` is used nowhere else: not on main, not in
  `Completed/`, in no open roadmap pull request and in no other board package.

**What it owns** (three layers, forced in this order by the dependencies; C1 gives the ids).
- *Layer 1. Lens crossings, sums over them, and radial shares* (filed §1). This layer has:
  - lens crossings (a stencil at a station whose two slots are live, whose primes are in the menu,
    with thicknesses moderate at d), with the reading conditions HitReads;
  - sums over a crossing of quantities known up to d(p)·E, and masses known up to tiny errors;
  - the two total formulas, and lens dimensions adding up to vol·(1 + O(E));
  - depths and costs of a pairing, and hitDim(s, t, p) = t_s·ν_t·log p, which this part defines
    for every pairing (Part I's d(p) is its value at a hit);
  - the masses lenUp and hlUp of a radial view, and share brackets with hard and spread subobjects
    and locked subobjects.
- *Layer 2. Bar, radial and vertical-lens models; the fee* (filed §2). This layer has:
  - bar models (monotone maps of subobjects onto free bars) and radial models, both stated for
    arbitrary length categories at a scale with a rolling action on the target;
  - projections, steps, windows, the fee bounds, and vertical-lens shapes and models with their
    cocycle;
  - the fee for stable subobjects and the fee on a sub-band;
  - the instances: bundles of a sound free weak curve, halves and product decompositions, station
    models, and radial budgets.
- *Layer 3. Lens projections, quotes and readings* (filed §3). This layer has the low and high
  projection profiles, the lens at a hit, quotes and reading data, the low and the high lens, the
  readings with their totals, slot readings and the depth factor.

**Boundaries (owned elsewhere, cited, never restated).**
- Leakage with its laws, the modular law, images and rank–nullity are HyperfiniteLengthCategoriesPartIII
  2.8, 3.9(c), 3.12 and 3.14(b).
- Orders of magnitude, scales, legality, residue sums and light sets are HyperfiniteLengthCategoriesPartII.
- Slots, cells, rolling actions, free bars, radial views and split and sized views are
  RestrictionSpacesOfStations.
- Live slots, the matrices and fare, modes, printings, pairings, lenses, the hot and the lens page,
  and factories with unit = 1 are RestrictionSpacesOfStationsPartII.
- Stations are RestrictionToSynchronizedIntervals 4.12(c). The slope sandwich is
  RestrictionToSynchronizedIntervalsPartIII 1.7(a). Saturation and tiling of free bars are
  RestrictionToSynchronizedIntervalsPartVI 2.12(b).
- Weak curves, soundness, freeness, specialisation and pole budgets are InternalWeakCurves. The
  curve of a station is InternalWeakCurvesPartII §12.
- Slot bundles, home and paint, the tax, slot transfer, slot shift and the radial slices of res,
  powY and the lens maps (loOn, hiOn) are SlotBundlesOfStations.
- Stencils, sides, hits, feeds, d(p), vol, E, Reads, inside/across, radial sub-slots, masses,
  term(p), brackets, the rate grid, rate, cut_s, hl, hl′, gain, and stable subobjects and actions
  are Part I.
- P is RankAndOrderOfVanishing 4.1. The filing says it writes no general addition, and the search
  found none needed (Suppliers).

**No merge.** Several open targets work with the same lenses, but each one cites this part for them
and does not restate them (report, §2):
- GaugeChangeByExchangePartII (#47576) builds the quotient Y/K_i on top of §2(g), (h)(5), (k), (l).
- SpecializationToCommonQuotientsPartIII (#46087) reads the nodes of a good slot as a lens crossing
  and uses §§1(a), 2(h), (k)–(m), 3(b), (f)–(h).
- StabilityCriterionForTranslationsPartII (#47628) treats a different quotient, the digit chamber.
- RestrictionToSynchronizedIntervalsPartVI 2.15 treats lens strata and the lens binding glaze, not
  readings.

So no other target or design plans these objects.

### Conventions (binding on the design)

- **C1. Section ids.**
  - Number the sections `### N.m`, with filed §N(x) = N.m, where x is the m-th letter. The numbered
    sub-items (1), (2), … keep their numbers.
  - Layer 1: 1.1 (a) lens crossings, 1.2 (b) sums over a crossing, 1.3 (c) masses up to tiny
    errors, 1.4 (d) the two totals, 1.5 (e) lens dimensions, 1.6 (f) depths and costs, 1.7 (g)
    radial primitives, 1.8 (h) share brackets for radial views.
  - Layer 2: 2.1 (a) bar models, 2.2 (b) radial models, 2.3 (c) projections, 2.4 (d) steps, 2.5
    (e) windows, 2.6 (f) the fee bounds, 2.7 (g) shapes and vertical-lens models, 2.8 (h) the fee,
    2.9 (i) the fee on a sub-band, 2.10 (j) bundles, 2.11 (k) halves and product decompositions,
    2.12 (l) station models, 2.13 (m) radial budgets.
  - Layer 3: 3.1 (a) projection profiles, 3.2 (b) the lens at a hit, 3.3 (c) quotes and reading
    data, 3.4 (d) the low lens, 3.5 (e) the high lens, 3.6 (f) readings and their totals, 3.7 (g)
    slot readings, 3.8 (h) the depth factor.
  - The Conventions of the README carry this table (filed §N(x) ↦ N.m) once, so that the
    consumers' designs can translate. This is the scheme of NoPatchRuleByDiagonalizationPartIV.
    G1 is a new clause, 1.6(b), with the filed content of §1(f) as 1.6(a).
- **C2. Locators.**
  - M1 (manifest key OAI26BSD) is cited by printed number and printed page, never by a line of a
    text extraction. The filed bracketed numbers are lines of the filer's extraction: drop them.
    The pages, checked against the running heads, are:
    - Definition 4.8, p. 121; Definitions 4.12 and 4.13, p. 122;
    - Theorem 4.14 with its local comparison (L) and the high lens, p. 123;
    - §5.1.1 and Lemma 5.3, p. 300, with the proof continuing on p. 301;
    - §7.1.1, p. 417; Definition 7.3, p. 418; Proposition 7.7, statement p. 421, item (2).
  - The library (key OAI26lib, openai/math at commit 25d68c0) is cited by file path and
    declaration name, with names unbackticked in parentheses. File:line pairs are not used: every
    filed line that was checked lands on its declaration, but names are stable.
  - The filed locator Square/STA/Halves.lean:53 is a private lemma (log_part). Cite the public
    declarations of that file.
  - M1 is a comparison only, never a route input. The filed Relations paragraphs become Comparison
    paragraphs of 1.5, 2.8 and 3.6.
- **C3. Supplier ids.**
  - Every family supplier keeps its filed number as minor id (their briefs' C1). Write
    `Supplier L.k(x)` where the filing has `Supplier §k(x)`:
    - HyperfiniteLengthCategoriesPartII: §1 = 1.1, §2 = 1.2, §7 = 2.7, §8 = 3.8, §9 = 3.9, §10 = 4.10,
      §11 = 4.11, §12 = 4.12;
    - HyperfiniteLengthCategoriesPartIII: §8 = 2.8, §9 = 3.9, §12 = 3.12, §14 = 3.14;
    - RestrictionSpacesOfStations: §6 = 1.6, §7 = 1.7, §8 = 2.8, §9 = 2.9, §11 = 3.11, §12 = 3.12;
    - RestrictionSpacesOfStationsPartII: §1 = 1.1, §2 = 1.2, §6 = 1.6, §7 = 2.7, §9 = 3.9, §11 = 3.11,
      §15 = 3.15, §16 = 3.16;
    - RestrictionToSynchronizedIntervals: §11 = 4.11, §12 = 4.12;
    - RestrictionToSynchronizedIntervalsPartIII: §7 = 1.7;
    - RestrictionToSynchronizedIntervalsPartVI: §10 = 1.10, §12 = 2.12;
    - InternalWeakCurves: §3 = 1.3, §4 = 1.4, §5 = 1.5, §10 = 2.10, §13 = 3.13, §21 = 4.21;
    - InternalWeakCurvesPartII: §12 = 2.12 (2.6 if that design falls back to contiguous ids, as its
      brief's C1 allows);
    - SlotBundlesOfStations: §6 = 2.6, §13 = 3.13, §14 = 3.14, §15 = 4.15, §18 = 4.18, §22 = 4.22,
      §23 = 5.23.
  - Each listed section exists at the open heads or in the accepted board designs (report, §3).
  - Part I is cited by its filed `§N(x)` until its triage fixes the ids, then by those ids (R2).
- **C4. The estimate P.**
  - Cite RankAndOrderOfVanishing 4.1 for P(σ) and P(1/2), not "§5". 4.1 reads: some C > 0 with
    |θ(y) − y| ≤ C·y^σ·(1 + log y)² for all y ≥ 1.
  - In the library the stencil has the field pnt (PNT.Effective, the logarithmic form at σ = 1/2).
    A lens crossing extends the stencil (Lens/LensCross.lean, LensCross). So P is part of the
    hypothesis "S is a lens crossing" and is never a separate hypothesis of a statement here.
  - Keep the filing's status words T1 and "T1 given P". The second marks a statement with a lens
    crossing or a stencil among its hypotheses.
  - RankAndOrderOfVanishing 4.1(c) states that P(1/2) holds, through
    GeneralizedRiemannHypothesisFromWindowBounds 5.2 on main. So the hypothesis is satisfiable.
    Whether stencils carry P as a field or obtain it from 4.1(c) is Part I's decision; Part II
    follows it (R2).
- **C5. Redundant hypotheses.** A lens crossing is light at u and at G (filed §1(a), from
  RestrictionSpacesOfStations 1.7(c) and HyperfiniteLengthCategoriesPartII 4.12(a)). So the
  hypothesis "S light at G" that filed §§1(d), 1(e), 3(f) and 3(h) add beside a lens crossing is
  redundant. State 1.4, 1.5, 3.6 and 3.8 without it and say once that it is automatic. The Lean
  takes it as an instance argument.
- **C6. T2 items.** The headline totals of 3.6 take their masses from 1.7(3), which goes through
  1.3(2). Filed §§1(c)(2), 2(g) (the station instance), 2(k) (the station's decompositions),
  2(l) and 2(m) are T2: the filing lists the Lean's steps only. For each such step the design
  either writes the route with a supplier locator or names it as the Lean's step with its file and
  declaration. A headline may rest on a T2 item only if its Status line says so, as filed §3(f)
  does.
- **C7. Mathlib comparison of 2.11.** The abstract decomposition (two onto maps with kernels ker D
  and ker(1 − D) give an isomorphism onto the product) is, for modules,
  `LinearMap.equivProdOfSurjectiveOfIsCompl` (Mathlib/LinearAlgebra/Projection.lean). Cite it as
  the classical form; the statement here is its form in a length category, with the relation to D
  added.
- **C8. Wording for unmerged suppliers.** InternalWeakCurves, InternalWeakCurvesPartII and
  SlotBundlesOfStations have only a triage. For what they will hold, write "plans" or "is planned
  to state", never present-tense ownership. HyperfiniteLengthCategoriesPartII and PartIII are
  accepted board designs in the merge order: cite them by name and README id.

## Final targets

Notation as in the filing: z is a station with scales u < h < d < G ≤ sharp and bar length B
(1 ≺_d B). ≼, =ₐ and ⊆ₐ[g] are as in HyperfiniteLengthCategoriesPartII 1.1 and
RestrictionSpacesOfStations 3.12. For subobjects, leak(U, V) = dim U − dim(U ⊓ V). For a side n
and slots L, H: vol = ν_L·μ_H and E is the error of (n, L, H), both from Part I §1(c).

1. **The fee for stable subobjects** (filed §2(h)(5) = 2.8(5)).
   - Hypotheses:
     - (E, f) with R is a vertical-lens model for (s, p, θ, P, v, R, E, f) (2.7). So s is live, p
       is in the menu, 0 ≤ θ ≤ t_s·log p, R is a radial model of length B for (s, P, E), and
       (P, v) is a radial action (Part I §3(c)).
     - g ≤ d is a scale, and i ∈ ℕˢ has fare(p, i) and θ moderate at g.
     - Mod_g(s), dim U is moderate at g, and U is stable for (P, v) at g (Part I §3(a)).
   - Conclusion: val leak(R(U), range f(i)) =ₐ val(res fare(p, i)·hl_s(U)) at g.
   - Status T1. Library: Lens/VLFee.lean (fee_stable).
   - Its station instance: for live s, p in the menu and the canonical mode, paint(s, p, canon) is
     a vertical-lens model with θ = t_s·log p (2.12, T2).
2. **The low total** (filed §3(f)(1) = 3.6(1)).
   - Hypotheses: a low reading for (g, n, L, H, S, P, U, f) (3.3). So S is a lens crossing for
     (n, L, H), g ≤ d, Reads(n, L, H, g) holds, P is sized on L, U is split for P at g if n = hi,
     and val f(p) is a low quote at (L_p, H_p, p, 1) for each p ∈ S.
   - Conclusion: val Σ_(p∈S) f(p) − val hl_L(U)·μ_H ≼ vol·E. The same holds on each cell of the
     wide slot, with the increments of Part I §1(g).
   - Status T1 given P (C4); the mass of hlUp comes from 1.7(3), T2 through 1.3(2) (C6). Library:
     Lens/Reading.lean (LowRead.total).
3. **The high total** (filed §3(f)(2) = 3.6(2)).
   - Hypotheses: a high reading. This is the same as a low reading, with P sized on H, U split if
     n = lo, and high quotes.
   - Conclusion: val Σ_(p∈S) f(p) − ν_L·val dim U ≼ vol·E, with the cell form likewise.
   - Status T1 given P, with the masses as in target 2. Library: Lens/Reading.lean (HighRead.total).
4. **Slot readings** (filed §3(g)(1)–(2) = 3.7(1)–(2)).
   - Hypotheses: S is a lens crossing, g ≤ d, and Reads(n, L, H, g) holds.
   - Low: for U ≤ X(L), split for rad(L) at g when n = hi, p ↦ dim lensLow_p(U) is a low reading
     (for n = lo, a low reading at d with no split).
   - High: if moreover log p is moderate at g for p ∈ S, and U ≤ X(H) is scalar-stable at (H, g)
     and split for rad(H) at g when n = lo, then p ↦ dim lensHigh_p(U) is a high reading.
   - With targets 2 and 3 this gives the totals stated by the filing's headline: the low lens images
     total hl_L(U)·μ_H and the high lens images total ν_L·dim U, both up to O(vol·E).
   - Status T2 through 2.11 and 2.12, otherwise T1 given P. Library: Lens/SlotReading.lean
     (lowRead, highRead).
5. **G1. The arithmetic of dilated slot pairs** (new clause 1.6(b), with the filed §1(f) and the
   head of filed §3 kept as 1.6(a) and as the opening of Layer 3).
   - Hypotheses: slots s, t in the sense of RestrictionSpacesOfStations 1.6, with a_t = P·a_s and
     b_t = P·b_s for a real P ≥ 1, and λ > 0. P stands for p^k and λ for log p.
   - Definitions, with λ for log p:
     - depth = (t_t + t_s)·λ/a_t and depth′ = (t_t − t_s)·λ/b_t;
     - cost = (t_s + t_t/P)·λ and cost′ = (t_s − t_t/P)·λ;
     - hitDim = t_s·ν_t·λ, K_lo = t_t·λ/P and K_hi = t_s·λ.
   - Conclusions:
     - depth > 0 and cost > 0;
     - depth·μ_s ≤ (1 + t_s/t_t)·(b_t/a_t)·hitDim;
     - K_lo·ν_s = K_hi·ν_t = hitDim;
     - a_s·depth = K_lo·(1 + t_s/t_t) and b_s·depth′ = K_lo·(1 − t_s/t_t);
     - cost = K_hi·(1 + t_t/(P·t_s)) and cost′ = K_hi·(1 − t_t/(P·t_s));
     - if t is a radial sub-slot of a slot H (Part I §1(c)) and 0 ≤ θ ≤ t_H·λ, then
       (cost + θ)/a_H ≤ 4·depth.
   - Why it holds: ν_t = t_t·(b_t − a_t)/(a_t·b_t), ℓ_t = log(b_t/a_t) ≤ (b_t − a_t)/a_t, and
     b_H ≤ 2a_H. The filed routes of §1(f) and the head of §3 use nothing else.
   - The filed pairing (live slots, p in the menu, P = p^k) is the case that the moderation clauses
     of 1.6(a) need. Over ℝ, with Real.log, the clauses of 1.6(b) are statable at the pins
     (`Suggested.lean`, R1); the ℝˢ form follows by transfer (HyperfiniteLengthCategoriesPartII 0.5).
   - Status T1.

The other filed items (1.1–1.8, 2.1–2.13, 3.1–3.5, 3.8) are supporting statements with the
filed statuses. Two of them are named in the filing's Scope:
- the lens-dimension total val Σ_(p∈S) dim Lens(L_p, H_p, p) − vol ≼ vol·E (1.5(3));
- the fee bounds of 2.6.

## Suppliers

- **HorizontalLengthAndPrimeStencils (Part I)**, board #45774, claimed.
  - §1(c): sides, hits, d(p), vol, E, stencils, Reads, inside and across, radial sub-slots.
  - §1(f)–(h): masses, term(p) and the products of §1(g), brackets with tightness §1(h)(5).
  - §2(a)–(f) and (h): the rate grid, warm and in range, rate, cut_s, hl, hl′, slices, warm
    estimates, increments, the whole slot.
  - §3(a), (c), (d): stability, vertical actions, integral scalars (§3(d)(4)).
  - Part I precedes Part II in the merge order.
- **HyperfiniteLengthCategoriesPartII** (accepted design):
  - 1.1, 1.2: orders of magnitude, scales, the horizon;
  - 2.7(b): lifts; 3.8(a): a tiny ε; 3.9(b): the mesh;
  - 4.10(c)–(d): slim measures and their laws; 4.11(d): approximation of residue integrals;
  - 4.12(a)–(b): light sets and residue sums.
- **HyperfiniteLengthCategoriesPartIII** (accepted design):
  - 2.8 and 2.8(b): leakage of zones, monotonicity, joins;
  - 3.9(c): dimension, the modular law and leak of subobjects;
  - 3.12(b)–(d): images, kernels and rank–nullity;
  - 3.14(b): leakage of subobjects.
- **RestrictionSpacesOfStations** (#9131):
  - 1.6: slots, cells, μ, ν, self, Mod, Good; 1.7(c): roofs, n, primes;
  - 2.8: rolling actions; 2.9(a)–(b): free bars and depth;
  - 3.11(a)–(c): projectors, radial views, on [a, b];
  - 3.12(a)–(c): approximate inclusion, split subobjects, sized views.
- **RestrictionSpacesOfStationsPartII** (#9230):
  - 1.1(a)–(c): d, live slots, slots with Mod_u live, sub-slots of live slots live;
  - 1.2(a), (c), (d): matrices, scalar, powMat, price and Cheap, fare, the steps;
  - 1.6: modes, canon, valid; 2.7: printings, Pairing, Lens(s, t, p);
  - 3.9, 3.11: the cold and the hot page;
  - 3.15(1), (3), (4), (6)–(9): onto lens maps, dim Lens = unit·res(hitDim), ey compatibility,
    kernel bounds of lo and hi;
  - 3.16(a)–(b): factories, unit = 1.
- **RestrictionToSynchronizedIntervals** (#9486): 4.11(b) rolls on products; 4.12(c) stations.
- **RestrictionToSynchronizedIntervalsPartIII** (#9483): 1.7(a), the slope sandwich (Lens/LocalNat.lean).
- **RestrictionToSynchronizedIntervalsPartVI** (#9546): 1.10(c), powY laws and commutation with
  radY; 2.12(b), saturation and tiling of free bars.
- **InternalWeakCurves** (board design, triage only):
  - 1.3: weak curves and bundles; 1.4 (clauses (5), (7)) and 1.5: soundness and freeness;
  - 2.10: specialisation; 3.13: the grading axiom; 4.21: pole budgets.
- **InternalWeakCurvesPartII** (board design, triage only): 2.12, the curve of a station (sound and
  free).
- **SlotBundlesOfStations** (board design, triage only):
  - 2.6: section bundles; 3.13: slot bundles; 3.14(b): specialisation of ver to verY and powY;
    3.14(c)–(d): home and paint;
  - 4.15(e)–(f): tax and the critical slot; 4.18: slot transfer; 4.22(c): slot shift;
  - 5.23(b)–(d): radial slices of res, powY and the lens maps loOn and hiOn.
- **RankAndOrderOfVanishing** (#7620): 4.1, P (C4).
- **Mathlib**: `LinearMap.equivProdOfSurjectiveOfIsCompl` (C7).
- **Additions.** None. The filing asks no supplier for an addition. The laws it uses were found
  where it says (leakage, modular law, rank–nullity in HyperfiniteLengthCategoriesPartIII 2.8,
  3.9(c), 3.12, 3.14(b); saturation and tiling in RestrictionToSynchronizedIntervalsPartVI 2.12(b);
  the slope sandwich in RestrictionToSynchronizedIntervalsPartIII 1.7(a)).

## Consumers

Each of these open board targets cites this part by filed `§N(x)`; their designs translate by C1.
- SpecializationToCommonQuotientsPartII (#45915): §2(k).
- SpecializationToCommonQuotientsPartIII (#46087): §§1(a), 1(a)(4), 1(e)(4), 2(h)(3), 2(k), 2(l),
  2(m), 3(b), 3(f)(1), 3(f)(2), 3(g)(1)–(3), 3(h).
- InterpolationByReferenceFlags (#46008): §§1(a), 1(a)(2), 1(a)(4), 1(b)(2), 1(e), 1(e)(3), 1(f),
  2(a), 2(k), 2(l), 3(b), 3(f)(2), 3(g)(2), 3(g)(3), 3(h).
- InterpolationByReferenceFlagsPartV (#46375): §§1(a), 1(f), 2(a)(3), 2(a)(4), 2(b), 2(b)(3), 2(l),
  3(a), 3(e).
- InterpolationByReferenceFlagsPartVI (#46420): §§1(a), 1(a)(1).
- InterpolationByReferenceFlagsPartVII (#46490): §1(a).
- SimultaneousVerticalRestriction (#46177): §§1(a), 3(b).
- StabilityCriterionForTranslations (#47513): §2(k).
- GaugeChangeByExchangePartII (#47576): §§2(g), 2(g)(2), 2(g)(5), 2(h), 2(h)(5), 2(k), 2(l).

Every cited item exists in the filed text. Further down the family, the end goals named in the
filing's "why" are ZerosOfEllipticLFunctions and RankAndOrderOfVanishing; those are not direct
consumers.

## Sources

| Key | Work | Locators | Licence class |
| --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q*, December 19, 2026 edition (M1); openai/math at commit 25d68c0, `preprints/…/paper.pdf` | Definition 4.8 (p. 121); Definitions 4.12–4.13 (p. 122); Theorem 4.14 (L) and the high lens (p. 123); §5.1.1 and Lemma 5.3 (pp. 300–301); §7.1.1 (p. 417); Definition 7.3 (p. 418); Proposition 7.7 (2) (p. 421) | author-page (Apache-2.0 repository of the authors), certified |
| OAI26lib | the formal library of the same repository, `lean/OAI/NumberTheory/RankCircuits` | Lens/{LensCross, Total, LensDim, HitCost, RadialPrimitive, RadialShare, BarModel, RadialModel, Projection, VLStep, VLWindow, VLIntegral, VLShape, VLHot, VLModel, VLProduct, VLStable, VLFee, VLRange, VLSpec, PaintVL, LensProjection, LensAt, Quote, LowLens, HighLens, Reading, SlotReading, DepthFactor}, Lens/Stencil (definitions only; Part I's file), Square/STA/{Halves, Fork, Radial}, Rectangle/RadSize | author-page, certified |

- Both keys are the family's (the RestrictionSpacesOfStations and SlotBundlesOfStations manifests
  use them).
- Both are recorded in `packages/HorizontalLengthAndPrimeStencilsPartII/sources.toml`
  (`sources check`: 0 problems).
- Mathlib is cited by declaration. No book or paper is needed and no text is missing, so there is
  no `needs-references.toml`.

## Risks

- **R1. Nothing to state at the pins but G1.**
  - Neither Mathlib nor Tau Ceti has length categories at a scale, rolling actions, free bars,
    slots, stations or lenses. Tau Ceti's "horizontal length" occurs only for Newton polygons and
    convex sequences, an unrelated sense.
  - So targets 1–4 cannot be stated against the pins. `Suggested.lean` carries G1 over ℝ (real
    numbers, `Real.log`, slots as reals 0 < a < b ≤ 2a with t > 0), and nothing that needs sorry'd
    data.
  - If the design finds G1 too thin to stand as the acceptance test, it says so in the README. Then
    it adds no imitation of the station objects.
- **R2. Part I is only a claimed target.** Its triage runs at the same time as this one and may:
  - renumber Part I (this brief assumes filed ids);
  - change the stencil, with P as a field or from RankAndOrderOfVanishing 4.1(c);
  - rename hl, hl′, masses or brackets.

  The design of Part II follows Part I's brief and cites Part I by its README ids. A Part I design
  that moved §1(h) brackets or §2(f) increments elsewhere would change the Needs of 1.7, 1.8 and 3.3.
- **R3. Board-only suppliers block the merge order.**
  - InternalWeakCurves, InternalWeakCurvesPartII and SlotBundlesOfStations are blocked designs with
    only a triage; they are not in `merge-order/ORDER.txt`. HyperfiniteLengthCategoriesPartII and
    PartIII are accepted designs without a pull request.
  - Layers 2–3 (2.10–2.13, 3.2, 3.7) need the first three. This part cannot enter the merge order
    before them, and the section-needs check cannot resolve their citations until they have READMEs.
  - The design names them on Needs lines as pointers and lists the clauses in Dependencies, as the
    family's packages do. IWC II's brief allows renumbering its Layer 2 (C3).
- **R4. P at an open head.** RankAndOrderOfVanishing is an open pull request (#7620) whose numbering
  already moved once (filed "§5" → 4.1). Check 4.1 at the head again when the design is written.
- **R5. T2 routes.** The headline totals rest on T2 items (C6). Their routes are lists of the Lean's
  steps through the station's pages and the slot bundles. A design that cannot trace a step to a
  supplier section must name it as the Lean's step; it must not invent a route.
- **R6. Sources.** Both sources are machine-written and unrefereed, but both are legally readable and
  cached. M1 is a comparison only; every route rests on the cited roadmaps.
