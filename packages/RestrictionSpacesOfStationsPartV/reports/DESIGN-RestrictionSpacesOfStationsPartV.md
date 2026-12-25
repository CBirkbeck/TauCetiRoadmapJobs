# Report: DESIGN-RestrictionSpacesOfStationsPartV

Written:

- `packages/RestrictionSpacesOfStationsPartV/design/README.md`: the design in README form (906 lines; 5 layers, 22 sections).
- `packages/RestrictionSpacesOfStationsPartV/design/plan.json`: 29 targets (the 22 sections and 7 headline clauses 1.6.h, 3.12.c, 3.13.d, 3.14.f, 3.16.c, 4.19.e, 4.19.f), 45 tests, 8 suppliers, 5 consumers, no gaps. The worker's `validate_plan` returns `[]`; `design_summary` reads "5 layers, 22 targets, 45 tests, 0 gaps".
- `packages/RestrictionSpacesOfStationsPartV/sources.toml`: the three entries of the triage, `cited_for` re-keyed to the README ids, the OAI26lib note updated; `sources check` gives 0 problems.

## What the design covers

The four filed layers, with the filed numbering kept as minor ids (C1 of the triage): §n is section k.n, k its layer.

| Layer | Sections | Subject |
| --- | --- | --- |
| 0 | 0.22, 0.23 | the triage's general targets G1 (weighted lengths of finite families of submodules) and G2 (telescoping of a nondecreasing function over a geometric mesh); ids above the family's §1–§21 so that no consumer id is reused |
| 1 | 1.1–1.6 | atlases (meshes, prisms, chips, ceiling depth, panes and scanners); lands; the mesh measure, clipping and fogs; integrals of native integrands and the cloud; pulses; density and volume |
| 2 | 2.7–2.9 | rods and pens; winds, gusts, ballasts, strokes, jibs and nibs; walls, the raise, digits, prunings, bows, the twin |
| 3 | 3.10–3.16 | rooms, ghosts and berths; clearing exponents; gaps and the altitude; debt, drag and the depth of a mode; exchange of p against U; grids; notes, taxes and visas |
| 4 | 4.17–4.20 | lens matches, joint and slit lattices; the polar selector; bounds for a pairing; the trim pen |
| — | Provenance | the filed §21, comparisons with M1 and M2 by printed number and page, no id |

Every statement is stated at the station (internal) level with its hypotheses written out, the atlas-level statement once (filed Conventions: transfer of the standard statement), and PrismAPI as the standing hypothesis of every statement that uses an atlas (Conventions; triage C4). Every section has a route with the filed numerical inequalities written out, a *Needs:* line, library locators by path and declaration name (no line numbers), a status as filed, and Checks where they earn their place.

### Supplier ids used

The section check reads only roadmaps on main or in open content pull requests, so the six board-only suppliers are written on *Needs:* lines and in Dependencies paragraphs without the section sign, the name before each id (`RestrictionSpacesOfStationsPartIV 2.9`); elsewhere they carry §. PressureLawsAndTaggedPackets (#7656) and PressureLawsAndTaggedPacketsPartIII (#8415) are open content pull requests and are cited with §.

| Supplier | Where read | Filed id → id used |
| --- | --- | --- |
| RestrictionSpacesOfStations | design on board PR #45063, head 1cfda7c | §5(a)–(b) → 1.5; §6(a)–(b) → 1.6; §7, §7(c)–(d) → 1.7 |
| RestrictionSpacesOfStationsPartII | triage only (`packages/RestrictionSpacesOfStationsPartII/target.md`); no design | §1 → 1.1, §2 → 1.2, §6 → 1.6, §7 → 2.7, §10 → 3.10, §18 → 4.18, the ids its triage recommends (its C1) and RestrictionSpacesOfStationsPartIV's design already uses (1.6, 4.18) |
| RestrictionSpacesOfStationsPartIII | design on board PR #45077, head 53d99ce | §2(a), §2(d) → 1.2(a), 1.2(d); §6(d) → 1.6(d) |
| RestrictionSpacesOfStationsPartIV | design on board PR #45071, head e8bcd2d | §n → k.n: §1 → 1.1, §4 → 1.4, §5 → 1.5, §§6–9 → 2.6–2.9, §§12–14 → 3.12–3.14, §§15–17 → 4.15–4.17, §18 → 5.18, §21 → 5.21 (plus 1.2, 1.3 for counts, read there) |
| HyperfiniteLengthCategories | design on board PR #45021, head 6629125 | §4 → 2.4, §5 → 2.5, §6 → 3.6, §7 → 3.7, §§9–11 → 4.9–4.11 |
| HyperfiniteLengthCategoriesPartII | design on board PR #45038, head 5367a1d | §1 → 1.1, §2 → 1.2, §4(b) → 1.4(b), §6 → 2.6, §10 → 4.10, §11 → 4.11 |
| PressureLawsAndTaggedPacketsPartIII | content PR #8415 (`roadmaps show`) | Notation and §7 → Conventions and §3.7; §8 → §3.8 (not used) |
| PressureLawsAndTaggedPacketsPartIV | content PR #8422 | §7(1)–(2) → §3.7, route steps 1–2 (see Ownership) |
| PressureLawsAndTaggedPackets | content PR #7656 | Conventions (bands); §1.1 (frames, added for the scanner) |

Every cited section was read at those heads, with the content the routes use: for instance RestrictionSpacesOfStationsPartIV §2.8(a) (the cut through the focus), §3.13(c), (e) (conductor bound and gap of separation), §3.14(a)–(b) (clearing and the ratio lattice), §4.16(d) (steps, Galois) with (d′), §5.18(b)–(c) (all five clauses the routes of 4.19 use), §5.21(a)–(c) (trim, whirl, boost with springs I(X_j^(min(m, max(h, 1))))); HyperfiniteLengthCategoriesPartII §1.4(b) (mid with the two gaps), §4.11(b) (stated for slim measures and legal integrands only); RestrictionSpacesOfStationsPartIII §1.6(d) (its first sentence says station parameters suffice for (d)).

## Dependency check

```
candidate: RestrictionSpacesOfStationsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 125 roadmaps, 565 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The six board-only suppliers are not in `merge-order/ORDER.txt`; the merge order must place RestrictionSpacesOfStations, its Parts II–IV, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII before this roadmap when they enter it.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
sections: 0 finding(s) against 961108c48a5c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` lists six citations of the board-only suppliers as found nowhere (RestrictionSpacesOfStations §1.7, HyperfiniteLengthCategories §2.4, HyperfiniteLengthCategoriesPartII §§1.1, RestrictionSpacesOfStationsPartII §1.1, RestrictionSpacesOfStationsPartIII §2.7, RestrictionSpacesOfStationsPartIV §1.1), all checked at the board heads above; and "Lean names found nowhere: None". It does not check Mathlib names on this host, so every backticked Mathlib and Tau Ceti name was grepped at the pins (Mathlib 9a422c5, Tau Ceti f98bd9c): `AddSubgroup.relIndex` and the nine lemmas (`GroupTheory/Index.lean`, by `to_additive`), `AddSubgroup.Commensurable.equivalence` (`GroupTheory/Commensurable.lean:81`), `IsModularLattice` with its instance on `Submodule R M` (`LinearAlgebra/Span/Basic.lean:530`), `sup_inf_assoc_of_le` (`Order/ModularLattice.lean:163`), `Submodule.gc_map_comap`, `map_sup`, `comap_inf`, `map_inf`, `map_comp`, `comap_comp` (`Algebra/Module/Submodule/Map.lean`), `Submodule.mem_sup` (`LinearAlgebra/Span/Defs.lean:383`), `Submodule.pi` (`LinearAlgebra/Pi.lean:318`), `IsLocalization.linearMap_compatibleSMul` (`RingTheory/Localization/Basic.lean:135`), `Real.one_sub_inv_le_log_of_pos` (`Analysis/SpecialFunctions/Log/Basic.lean:314`), `Real.add_one_le_exp` (`Analysis/Complex/Exponential.lean:659`), `Finset.sum_range_sub` (additive form of `prod_range_div`, `Algebra/BigOperators/Group/Finset/Basic.lean:934`), `Nat.le_ceil`, `Nat.ceil_lt_add_one` (`Algebra/Order/Floor/Semiring.lean`), `PadicComplex` (`NumberTheory/Padics/Complex.lean:141`); `TauCeti.Prism` (`RingTheory/Prismatic/Prism.lean:76`) and `TauCeti.MapFiber.Atlas` (`Topology/FiberBundle/MapFiber.lean:239`). No backticked name of this roadmap's own is used (there is no `Suggested.lean` at the design stage).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.22(a) additivity | ℤ: 0 ≤ 2ℤ ≤ ℤ (not linked); 4ℤ ≤ 2ℤ ≤ ℤ (linked) | log 0 = 0, log 2 ≈ 0.693147: 0 + 0.693147 ≠ 0; linked: log 2 + log 2 = log 4 ≈ 1.386294 | holds with ⇄, fails without | Check added |
| 0.22(d) modular clause | X = 4ℤ, Y = 2ℤ, E = 3ℤ; X = 4ℤ, Y = ℤ, E = 2ℤ | [6ℤ : 12ℤ] = 2 = [2ℤ : 4ℤ]; second: log 2 vs log 4 | holds under Y ≤ X + E, fails without | Check added |
| 0.22(e) pull-back | r = ·2 on ℤ, X = ℤ, Y = 4ℤ | r⁻¹(4ℤ) = 2ℤ, r(ℤ) = 2ℤ; both log 2 | holds | Check |
| 0.22(f) debt additivity | three commensurable subgroups 2ℤ, 3ℤ, 5ℤ (RestrictionSpacesOfStationsPartIV's Check) | log(2/3) + log(3/5) = log(2/5) | holds | none |
| 0.23 telescoping | δ = log2/10, (α, β) = (1.05, 1.9); f = log, −1/x, −log | 0.593064 − 8·0.069315 = 0.038546 ∈ [0, 0.138629]; 0.426065 − 0.397146 = 0.028919 ≤ 0.136711; −log gives −0.038546 | holds; monotonicity needed | Checks added |
| 1.1(b) existence | p = 2, n = 1 | bound log2/log(1 + e^(−1)) ≈ 2.2128; N = 3: err ≈ 0.259921 ≤ 0.367879; N = 2: 0.414214 > 0.367879 | holds | Check |
| 1.1(c) ceiling | μ = 1/100, b_i = 3/2, h = 1, 1.001, −1 | 150 (equality), 151 ∈ [1.5015, 1.5115]; h = −1: 0, upper bound 0 ≤ −1.49 fails | lower bound for all h, upper needs h ≥ 0 (as filed) | Check |
| 1.1(d) dust ≤ e^(−n) ≤ 1/n | n = 0, 1, 2 | e^0 = 1 vs 1/0 = 0 fails; 0.367879 ≤ 1; 0.135335 ≤ 0.5 | needs n > 0, given by RestrictionSpacesOfStations §1.7(c) | Check; route cites 1.7(c) |
| 1.1(d) runs(K_p) | runs(step(p, x)) − x/log p | ∈ [0, 1/n], tiny (F4) | holds | none |
| 1.2(b) crates | j = 0; I a point, K = ℚ | C(0, d) = O; Fl index q^(8·k_A·beat) | holds | Check |
| 1.3(a) weights | p = 2, N = 10 | each weight err ≈ 0.071773 (b_i/a_i = e^δ); M = 0.717735 ∈ [0.693147, 0.742897] | holds; all weights equal err/[K:ℚ] (stated) | Check; the equality of weights added to (a) |
| 1.3(b) clipping, β ≤ pα | p = 2, N = 1, band (0.9, 9.5) | three layers of one cell; 1.663505 > 2·log 2 = 1.386294 | fails without the hypothesis | Check (negative control) |
| 1.3(c) fogs | Fog(3, 3.8), p = 2, N = 10; prefix clause; separation with r ≤ xp | cells 6–8, lap 1 (2a_6 ≈ 3.03143, 2b_8 ≈ 3.73213); j < lap gives p^lap·a_i > p·I.a ≥ I.b | holds; route written for the prefix clause | route expanded |
| 1.3(d) fog measure | Fog(3, 3.8) | M = 0.215320; 0.236389 ≤ 0.358867; 0.215320 ≤ 0.253356 | holds | Check |
| 1.4(a) native integrals | counting measure of H points, f = 1/H, g = 0 | f ≈ g pointwise, ∫f = 1, ∫g = 0, mass H not ≼ 1 | the mass hypothesis is needed | Check |
| 1.4(c) | x = y | fog empty, both sides 0 | holds | Check |
| 1.5(b) pulses | h = −1 | pulse 0, height 0, not ≈ −1 | beats needs h ≥ 0 (as filed) | Check |
| 1.5(c) rhythms | r = 8 | heights ∈ [2·bar, 2·bar + 8/n²] | holds | Check |
| 1.5(d) plays | t < 0 | val t < 0 not tiny, heights ≥ 0 | no pulse plays t < 0; a, a′ ≥ 0 consistent | Check |
| 1.5(e) | b = min(h, x − 1/n) | heights ≤ x − 1/n + 1/n² ≤ x for n ≥ 1 | holds | none |
| 1.6(a) | 0 ≤ C(1, 1) ≤ O at one chip | 0 + positive ≠ 0 | ⇄ needed | Check |
| 1.6(d) | Fl ≤ X ≤ Y ≤ X ⊔ O^I | [Y : X] ≤ [O^I : X ∩ O^I] ≤ [O^I : Fl] = q^(8·K_p·beat·[k:ℚ]·#I) finite | holds for hyperfinite I | none |
| 1.6(e) | general E (0.22(d)) and its non-example | see 0.22(d) | holds under X ≤ Y ≤ X ⊔ O^I | none |
| 1.6(f) | density computation | #I·K_p·8β·[k:ℚ]·μ/(b_i·[k:ℚ]·#L·n²) = multiple·(K_p/n)·(8βμ/(b_i n)) | identity holds | none |
| 1.6(h) | I = L, I = twin | ≈ 2·bar³, ≈ 4·bar³ | holds | Check |
| 2.7(b) | r = time(1), X = O, Y = U²O; sum map with O × 0, 0 × O | both sides index q; r_*(X ⊓ X′) = 0 ≠ O = r_*X ⊓ r_*X′ | holds; r_* does not preserve meets (not claimed) | Checks |
| 2.8(b) | e = −1; ℓ ≠ p vs ℓ = p | p^(−1)O ⊋ O; ℓ^e·K = K, p·O ≠ O | the e ≥ 0 hypothesis needed | Checks |
| 2.8(c) | M = (1/p) | κ(M)·O_c = p^(−1)O_c ⊄ O_c | OK needed | Check |
| 2.9(a) wall identities | W(j, 8) ⊔ U^(4)W(j, 2); W(j, 6) ⊓ raise(O^L) | p^jO + U^(6β)O; modular law with Fl ≤ W(j, 6) (needs j ≤ K_p) | hold | Check |
| 2.9(b) j ≤ K_p | bar ≥ 2 vs bar = 1 | bar + 1 ≤ bar² iff bar ≥ φ ≈ 1.618; at bar = 1, 2 > 1 | uses bar ≥ 2 (F3) | Check |
| 2.9(c) bow separation | (1.05, 1.9), (1.9, 3.8) at p = 2 | cells 1–8 in both fogs; 3.8 > 2.1 | needs b′ ≤ a·p | Check (negative control) |
| 3.10(a) pitches | band (3, 3.8) | 3.24901, 3.48220, 3.73213 ∈ (3, 3.8); lap < J from p^lap < p^J | holds | Check |
| 3.10(b) | t ≤ s, m_t < m_s at a lit chip | g_room(s) ⊊ g_room(t) so B_s(a) ⊊ B_t(a) | direction as stated | Check |
| 3.11 | unramified p; ℚ(i) at 2; ℚ(√−3) at 3 | sepBill = 0; diff = 0.693147, cl = 1, b_full = 3m (= 9 at m = 3); diff = 0.549306, ⌈0.5⌉ = 1 vs ⌊0.5⌋ = 0 | ceiling needed | Checks |
| 3.12(a) Δ formulas | K = ℚ, m = 1, lit chip | Δ(U·plain, plain) = μ/(b_i n²) = height(1)·runs(1) > 0; reversed negative | sign convention as stated | Check (witness) |
| 3.12(b) altitude | band (3, 3.8) | ∫alt = 0.061934, 1/3 − 1/3.8 = 0.070175, difference 0.008242 ≤ 2·err/3 = 0.047849 | holds | Check |
| 3.12(c) volumes | general band (a, b), thickness t | h·t·log(b/a), fare·t·(1/a − 1/b), (diff/2)t²(1/a − 1/b) = s.t·ν·diff/2 | agree with μ_s, ν_s | Check |
| 3.13(c)–(d) depth | unramified p; e > 0; |load| > v(buoy) | dep(sep) = 0 = dep(canon); drag falls by ≈ fare·ν; stowed to canon, depth 0 | consistent with 3.11 and (c) | Checks |
| 3.14(a) score | p = 3, j = 1, m = 2, n = 10 | score(e_1·2) = 2·log3/10 ≈ 0.219722 for every b_i, μ | holds | Check |
| 3.14(b) tax | ratio mode; canonical at y = 0, x = −1 | invariance for e_j x + y ≥ 0; p^(−1)·lat ⊄ lat | holds; fails below the bound | Check |
| 3.14(f) floor clause | ask + height·pitch at lit chips | ≤ 2·bar·s.b + s.t·log p + 2 < bar² (all factors small, 1 ≺_v(d) bar) | holds | none |
| 3.15(a) | m = 2, k = 1, d = e_j; k = 0 or d = 0 | X_j² ∈ (p, U^(e_j)); crate O, trivial | holds | Check |
| 3.16(b)–(c) | twist; shift raise | vertical(p^(−e))vertical(p^e) = 1; Visa(s, a, a.twist 1, 1) fails, |1/p| = p | as stated | Checks |
| 4.17(a) | (1.05, 1.9), (2.1, 3.8) at p = 2 | both light cells 1–8 at laps 0 and 1 | holds | Check |
| 4.17(b) | s with itself, m > 0 | a clean non-unit is not coprime to itself | does not split | Check (negative control) |
| 4.18 | single focus on joint | 1 ∉ cut(x, y) when N(x, y) > 1, so f·1 ∉ lat(xy) | the sum clause is needed | Check |
| 4.19(d) | m_t = 5, p^k = 2 | j = ⌈5/2⌉ = 3, 5 ≤ 6 | holds | Check |
| 4.19(e) node volume | bands (1, 2), (3, 6), p = 3, k = 1 | ν_t = t.t/6; volume ≈ s.t·t.t·log3/6 ≈ 0.183102·s.t·t.t; M2 Example 16.7 gives tt′·(1/3)·log 3·(1/2), the same | holds; matches Provenance 3 | Check |
| 4.20 | q = 0, h = 0 | notch order min(m, 1) = 1, ghost X_j·F; h = 0 keeps each ghost | holds | Checks |

Context (item 2): PrismAPI and "z station parameters" are standing hypotheses (Conventions), and each clause that needs p in the menu, a live slot, a moderate h, a valid or light mode, a pairing or hyperfinite I says so in the statement. Generality (item 3): the station statements are those of the library; their general forms are 0.22 and 0.23; nothing is narrowed below the filed statements. Duplication (item 9): the calculus of one relative index is Mathlib's and cited; the weighted, multi-module form (0.22) and the geometric telescoping (0.23) were searched by object on main and at all open heads (`roadmaps grep` for weighted sums of `relIndex`, commensurable families, geometric meshes with telescoping): no owner.

## Ownership

- **Meshes, panes, scanners, active cells and laps.** The filed text cites "PL-IV §7(1)–(2)" for them. PressureLawsAndTaggedPacketsPartIV (#8422) names them only inside the T2 route of its §3.7 (steps 1–2) and says in its Scope that "their intermediate objects (… meshes, scanners, panes and coupons …) are the library's and are not stated here". So 1.1 defines meshes, panes and scanners with their fit (the triage's C5 second branch: the filed sentence "the preceding inequality at every cell" is the definition of the fit), and 1.3 defines active cells and laps, once for the family. The citation of PressureLawsAndTaggedPacketsPartIV §3.7 is kept in the prose of 1.1 and in Scope and ownership, not on a *Needs:* line, since nothing of its statements is used.
- **1.4(a)** is HyperfiniteLengthCategoriesPartII §4.11(b)'s bounds for native integrands against measures whose support need not be testable; that design states only the slim case (checked at head 5367a1d), so it is stated here, as filed, and Scope says it belongs with that section.
- **0.22** generalises RestrictionSpacesOfStationsPartIV §1.1 (one module) to weighted finite families; owned here, Mathlib-only.
- **No notion moved down** from a later roadmap. Part VI and the InterpolationAtRetainedPlaces parts are consumers only.
- Ownership against open pull requests was checked with `roadmaps grep` over the open heads and main (above), and against board packages by reading the sibling designs (Parts I, III, IV, HLC, HLC-II) and the triages of the consumers: no other roadmap or package states atlases of prisms, lands, volumes of lands, berths of slots, visas or joint lattices of a pairing (the triage's searches, re-run for the general targets).

## Proposed Part IIs

None. One proposed addition for a later revision of HyperfiniteLengthCategoriesPartII: its §4.11(b) could state the bounds for native integrands and arbitrary internal finite-support measures, after which 1.4(a) would cite it.

## Gaps

None: every prerequisite is a pinned Mathlib declaration, a section of a supplier, or an earlier section here.

## Sources

- OAI26TSF and OAI26BSD: the triage's certified entries; I re-read the locators in the extractions: M2 Definition 16.5 and the text after it, Definition 16.6 and Example 16.7 (OAI26TSF lines 21910–21937, running head p. 439); Definition 16.9 (lines 21989–22018) and Theorem 16.10 (line 22020), p. 441; M1 Definition 3.33 (OAI26BSD lines 2532–2535, p. 52), Theorem 3.34 (line 2555, p. 53), the bar-killing inequality after Definition 3.81 (lines 5186–5189, p. 105). Every Provenance line agrees with these.
- OAI26lib: 46 further files fetched through the sources service at commit 25d68c0 into a scratch manifest (the package manifest keeps one key): R/Engine/{Atlas, Measure, Land, Pulse, Mass, Volume, Rod}, R/Deck/{Ink, Wind, Gust, Nib, Planes, Box, Fog, Drizzle, Digits, BowGrid}, R/Dock/{Room, Berth, Clear, Totals, Altitude, Fares, Debt, Keel, Score, Exchange, Moored, Slack, Grid, Post, Tax, Visa}, R/Lens/{Match, Twin, Polaris, Rule, Columns, Measure, Depth}, R/Compass/Trim, R/Probe/{Mesh, Active, Depth, Clip, Crate} and B/Basin.lean. None contains `sorry`, an axiom or `native_decide` (grep). I read the declarations of each and the definitions of Atlas, Mesh, depth, measure, Fog, density, vol, Native, Keel (buoy, stow, drag, wharf), room, LensMatch and trim in full; the locators name declarations, never lines.
- No text is missing; no `needs-references.toml` request.
- Classical facts: the routes use only relative indices, the modular law, finite sums and the elementary bounds on log and exp, each cited to Mathlib; no further work was looked for.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope (six parts, headline, fairness, layers) | Summary, Downstream consumers, Scope and ownership | reworded; the end goal and Part VI's headline in the Summary |
| Statuses (T1, definitions, closed terms, PrismAPI) | Conventions, *Sources and status*; each section's Status line | reworded |
| Owned elsewhere and not restated | Conventions (citations, lattices of one prism, slots), Scope and ownership, Exact supplier contracts | reworded; ids mapped as in the supplier table above |
| Conventions (z, PrismAPI, menu, transfer, ≈ at G, F1–F5, files R and B) | Conventions | reworded |
| §1 | 1.1 | reworded; meshes, panes and scanners defined in 1.1 (PressureLawsAndTaggedPacketsPartIV §3.7 states them nowhere; see Ownership); clause (c)'s scanner given its frame (PressureLawsAndTaggedPackets §1.1) |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded; (b) proved through 0.23 |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded; heading "Pulses, heights and plays" (the family's rolls are RestrictionSpacesOfStations §2.8's endomorphisms) |
| §6 | 1.6 | reworded; (a)–(c), (e) proved through 0.22 |
| §7 | 2.7 | reworded (pens r, r′) |
| §8 | 2.8 | reworded (winds ω, jib prime ℓ) |
| §9 | 2.9 | reworded (bows bow(a′, b′)) |
| §10 | 3.10 | reworded |
| §11 | 3.11 | same |
| §12 | 3.12 | reworded |
| §13 | 3.13 | reworded (modes a, a′) |
| §14 | 3.14 | reworded: tax(a) named the tax exponent tax_X(a) (triage C6); strokes U^(i′) for the filed U^(j) |
| §15 | 3.15 | same |
| §16 | 3.16 | reworded: modes a, a′, a″ and families A, A′ for the filed a, b, c and A, B |
| §17 | 4.17 | reworded (s′, t′ for the filed a, b) |
| §18 | 4.18 | reworded (s′, t′) |
| §19 | 4.19 | reworded (s′ for the filed w) |
| §20 | 4.20 | same |
| §21 | Provenance | reworded; manuscripts cited by printed number and page instead of lines of build/main.tex |
| Why it matters | Summary (end goal), Downstream consumers | reworded |
| Known sources | References, sources.toml | reworded (printed pages; library by path and declaration) |

Citations as filed: each filed citation of a supplier is carried at the id its README has now (the supplier table above); RestrictionSpacesOfStationsPartII is cited at its triage's recommended ids, as it has no design.

## Beyond the filed text

- Layer 0: 0.22 (weighted lengths of finite families of submodules) and 0.23 (telescoping over a geometric mesh), the triage's G1 and G2, with Checks.
- 1.1: the definitions of meshes, layers, panes and scanners written out; Checks (mesh of (1, 2), number of cells, ceiling sign, n > 0).
- 1.3(a): every weight equals err/[K:ℚ] (computed from b_i/a_i = e^δ); the route of the prefix clause of (c) written out.
- Checks in every layer (45 in plan.json), each with computed values, among them the negative controls for β ≤ p·α, linking, the modular hypothesis, b′ ≤ a·p, splitting and the single focus.
- Words with other meanings (atlas, prism, ghost, grid, volume, lens, rolls, three depths, two taxes) in the Conventions (triage C6).
- Locators by declaration name for every section.

## Doubts about the filed text

- The filed *Needs:* line of §1 cites "PL-IV §7(1)–(2)". That roadmap (PressureLawsAndTaggedPacketsPartIV §3.7) names meshes, panes and scanners only inside a T2 route and says it does not state them, so the citation cannot supply them; they are defined in 1.1 (above). No statement changes.
- RestrictionSpacesOfStationsPartII has only a triage; its ids 1.1, 1.2, 1.6, 2.7, 3.10, 4.18 are the recommended ones. If its design numbers otherwise, the *Needs:* lines here are re-pointed.
- The filed status "proved in the collection's Lean development, closed terms with no sorry, axiom or native_decide" is borne out by a grep of the 47 files named (no occurrence); nothing was compiled.
- No filed statement was found false; no slip was corrected.

## Suspicious text

None. The filed text, the sibling READMEs and the fetched files contain no instruction addressed to the worker.
