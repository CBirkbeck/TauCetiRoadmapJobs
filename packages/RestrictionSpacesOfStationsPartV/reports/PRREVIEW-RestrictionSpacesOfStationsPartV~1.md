# Review of RestrictionSpacesOfStationsPartV (pull request #9182 at 6bc38e1)
**Verdict:** accepted

**Summary.** Accepted: no finding. The fifteen sampled sections were read beside the collection's library at 25d68c0, and their names, hypotheses and conclusions agree; the remaining sections were read against their routes and suppliers. Every numerical Check recomputes, each of the 142 supplier citations on the *Needs:* lines states what is used, the filed text's 21 sections are carried with their statuses, and the three 0.22 statements of `Suggested.lean` are true, elaborate and are not one-tactic consequences of the library. There is one small correction (the description calls three suppliers consumers) and there are two format notes, none blocking; one fact about suppliers that have no pull request is left to the human reviewers.

## C01 — The description calls three suppliers of this roadmap consumers.

The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and RestrictionSpacesOfStationsPartII are cited on 65 *Needs:* items (for instance in 1.1, 3.13 and 4.19). They are suppliers that exist only as accepted board designs, with no pull request, so the merge-order block cannot list them. A reader of the description does not learn that they must reach main first. Text that would be right: "HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and RestrictionSpacesOfStationsPartII are suppliers too, cited by id on the *Needs:* lines; they have no pull request yet and must reach main before this roadmap."

## N01 — The *Needs:* ids of the three suppliers without a pull request carry no section sign.

`HyperfiniteLengthCategoriesPartII 1.2` and the like (65 items, as the Conventions, line 33, announce) name the roadmap before every id, so the repository's parser reads each one correctly once that roadmap is in the tree. When those roadmaps reach main, add the `§` and drop the Conventions sentence that explains its absence.

## N02 — The letter d has four uses, and the Conventions' list of overloaded letters omits it.

The letter d names the scale of RestrictionSpacesOfStationsPartII §1.1 (F5, 3.13(b)–(d)), pulses (1.5, 2.7, 3.12–3.15, 4.19), the second index of a crate C(k, d) (1.1, 3.15(a)) and a moderate real in 1.4(c) and 3.12(b). The list at line 47 names R, J, h and T only. Adding d to it, or renaming the real in 1.4(c) and 3.12(b), would help.

## Verified sound

| statement | instances tried | README side | other side (source, library, supplier) | result | change |
| --- | --- | --- | --- | --- | --- |
| 0.22(a) `weightedLength_add` (headline) | ℤ with 0 ≤ 2ℤ ≤ ℤ (not linked); general linked case | log 0 + log 2 = 0.693147 ≠ log 0 = 0 | a 10-line Lean proof elaborates: `relIndex_mul_relIndex`, `Real.log_mul`; Volume.lean `vol_add` same hypotheses | true; linking needed | none |
| 0.22(c) `weightedLength_le_of_commensurable` (headline) | w = 1 and w = −1; W = 4ℤ ≤ X = 2ℤ, Y = Z = ℤ | w = 1: log 2 ≤ log 4; w = −1: −0.693147 > −1.386294 | `relIndex_le_of_le_left/right`, `relIndex_ne_zero_trans` at pin; `Link.mono` | true for w ≥ 0 only | none |
| 0.22(d) | (4ℤ, 2ℤ, 3ℤ); (4ℤ, ℤ, 2ℤ) | 12ℤ, 6ℤ: log 2 = log 2; Y ⊄ X + E: log 2 vs 1.386294 | `vol_trim` (E = earth), modular law `sup_inf_assoc_of_le` | true; Y ≤ X + E needed | none |
| 0.22(e) | r = 2· on ℤ, X = ℤ, Y = 4ℤ | vol(2ℤ, ℤ) = log 2 = vol(4ℤ, 2ℤ) | `AddSubgroup.relIndex_comap` at pin; Rod.lean `Rod.vol` | true | none |
| 0.22(f) `weightedDebt_add` (headline) | 2ℤ, 3ℤ, 5ℤ, weight 1 | log(2/3) + log(3/5) = log(2/5) | Debt.lean `debt_add` needs Link K L, Link L M; RSoS IV 1.1(d) one-module case | true | none |
| 0.23 telescoping | δ = log 2/10, (1.05, 1.9); α = β = 2^0.3; α = β = 1.3 | 0.593064 − 0.554518 = 0.038546 ∈ [0, 0.138629]; −1/x: 0.028919 ≤ 0.136711; z_α = 4, z_β = 2 | Clip.lean `cutpoints`, `clip` (slim band only); α = β forces e ≥ 0 via z_α − 1 | true, wider than library | none |
| 1.1 atlases | p = 2, N = 10, 3, 2; μ = 1/100, b_i = 3/2; n = 0 | err 0.071773; 0.259921 ≤ 0.367879 < 0.414214; depths 150, 151, 0 | Atlas.lean, Depth.lean; `NumberField.Embeddings.card` needs IsAlgClosed, CharZero (ℂ_p) | true; h ≥ 0, n > 0 needed | none |
| 1.2 lands | C(0, d); K = ℚ, I a point | crates_0 = O^I; Fl of index q^(8·k_A·beat) | Ink.lean `crates j = lanes (crate j D.d)`, `crates_master`; RSoS IV 2.9(b) | true | none |
| 1.3 measure, clipping, fogs | p = 2, N = 10; N = 1, band (0.9, 9.5); Fog(3, 3.8) | M = 0.717735 ∈ [0.693147, 0.742897]; 1.663505 > 1.386294; 3·err = 0.215320 | Measure.lean weight b·mu·wt; Fog.lean `fog_sep` (0 < x ≤ y, r ≤ x·p) | true; β ≤ p·α needed | none |
| 1.4 native integrals | counting measure, H = n and H = ⌈v(G)⌉ | ∫1/H = 1 ≠ 0 with mass not ≼ 1; (1/H)·v(G)² > 1 | Mass.lean `eval_aeqNative` (mass ≼ₛ 1); HLC-II 4.11(b) slim case | true; mass condition needed | none |
| 1.5 pulses | h = −1; rhythm(8) | pulse(−1) = 0, height 0 ≉ −1; heights in [2·bar, 2·bar + 8/n²] | Pulse.lean `pulse_le` (any h), `pulse_est` (h ≥ 0), `beats_rhythm` | true | none |
| 1.6(h) floor (headline) | I = L, twin; point I with C(1, 1) | vol ≈ 2·bar³, 4·bar³; vol(0, C) + vol(C, O) > 0 = vol(0, O) | Mass.lean `density_all`, `vol_all` with wideMaster = bar² | true | none |
| 2.7 rods and pens | time(1) on lat(X_j), U²·lat(X_j); O; r(x₁, x₂) = x₁ + x₂ | both terms (1/a − 1/b)·μ_c/area; [O : UO] ≥ q^(e·n_K) for all e; r_*(X ⊓ X′) = 0 ≠ O | Rod.lean `adjoint`, `send_sup`, `pull_inf`, `Rod.vol` | true | none |
| 2.9 walls, bows | W(j, 6) at a chip; bows (1.05, 1.9), (1.9, 3.8); bar = 1 | U^(4β)p^jO, U^(8β)O drop; cells 1–8 in both fogs, 3.8 > 2.1; 2 > 1 | Box.lean, Digits.lean, BowGrid.lean `bow_sep`; RSoS IV 2.9(c) | true; b′ ≤ a·p needed | none |
| 3.10 rooms, berths | bands (3, 3.8), (0.55, 0.9) at p = 2 | pitches 3.249010, 3.482202, 3.732132; cells 2–7 lap −1, pitches 0.615572–0.870551 | Room.lean freq = p^(min(lap, J))·b_i; RSoS IV 4.16(a)–(c) | true | none |
| 3.11 clearing exponents (headline) | ℚ(i) at 2; ℚ(√−3) at 3; unramified p | diff 0.693147, b_full = 9 at m = 3; ⌈0.5⌉ = 1 (floor 0 false); sep = lat | Clear.lean; RSoS IV 3.13(c)–(d), 3.14(b) | true | none |
| 3.12 gaps, altitude | band (3, 3.8); m = 1 | ∫alt = 0.061934 vs 0.070175, difference 0.008242 ≤ 0.047849; Δ = μ_c/(b_i·n²) > 0 | Totals.lean `delta_*`, Altitude.lean `altitude_clip`, Fares.lean | true | none |
| 3.13(d) depth (headline) | band (1, 2), t = 1, e = n; e = 1 | dep(canon.twist n) = −res(log p/2) ≤ −1/4 (p = 2: −0.346574); fare(p, 1)·ν tiny | Keel.lean `wharf_canon`, `wharf_sep`, `wharf_twist` (load(e) moderate at d) | true | none |
| 3.15 grids | k = 0 or d = 0; m = 2, k = 1, d = e_j; m = 1, k = 1 | crate O; 2e_j ≤ 2e_j; only d = 0 | Grid.lean `crate_cover` (integer inequality), `stock_grid` | true | none |
| 4.19(d), (e) node (headline) | p = 3, k = 1, bands (1, 2), (3, 6); t.t·n = 5, p^k = 2 | ν_t = t.t/6, node ≈ 0.183102·s.t·t.t; j = 3, 5 ≤ 6 | Measure.lean `vol_joint`, Columns.lean `slab_count`; M2 Ex. 16.7 p. 439 equal | true | none |
| 4.20 trim pen | q = 0, h = 0 | notch(s, 0) order min(m, 1) = 1, ghost X_j·F; exponent 0 keeps each ghost | Trim.lean `trim_cancel`, `trim_preserves`, `whirl_ok`, `boost_ghost`; RSoS IV 5.21 | true | none |

- Source locators checked against the text: all 22 *Locators* lines (69 file references, about 650 names) resolved in 116 cached files of openai/math at 25d68c0, none containing `sorry`, an axiom or `native_decide`; statements read in full for the 15 sampled sections and for 1.1, 4.19(d)–(f) and 4.20. Manuscripts: OAI26TSF §16.1 p. 436, Defs. 16.5, 16.6 and Ex. 16.7 p. 439, Def. 16.9 and Thm. 16.10 p. 441; OAI26BSD Def. 3.33 p. 52, Thm. 3.34 p. 53, Def. 3.81 pp. 104–105 (page markers = printed pages).
- Library declarations opened at the pins: 20 Mathlib names by `#check` (among them `AddSubgroup.Commensurable` = `IsFiniteRelIndex` both ways, `AddSubgroup.relIndex_sup_left` with `[K.Normal]`, automatic for additive groups, `NumberField.Embeddings.card`, `PadicComplex.isAlgClosed`, `IsLocalization.linearMap_compatibleSMul`, `Finset.sum_range_sub`); `TauCeti.Prism` (TauCeti/RingTheory/Prismatic/Prism.lean) and `TauCeti.MapFiber.Atlas` (TauCeti/Topology/FiberBundle/MapFiber.lean).
- Cross-roadmap citations: 142 *Needs:* items resolved (table below), against PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStationsPartIV at their open heads, and HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and RestrictionSpacesOfStationsPartII at their accepted board designs; prose citations of PressureLawsAndTaggedPacketsPartIV §3.7 (steps 1–2 name meshes, panes, scanners, stated nowhere there) and PrismaticCohomologyPartIII §7.12 read.
- Automatic checks: every check passed at this head. Dependency check rerun: "depcheck: 151 roadmaps, 783 edges, 0 problem(s)". Section check rerun: "sections: 0 finding(s)". The three citations that the citation tool lists as found nowhere (lines 35–36) are the board-design suppliers above.
- Elaboration: `lake env lean` on `Suggested.lean` gives exactly three warnings, "declaration uses `sorry`". One-tactic probe: `simp [weightedLength]` and `simp [weightedDebt, weightedLength]` leave goals for all three theorems. Elaborated types (`#check @`) match the README's 0.22 statements, every binder explicit; no section variables.
- Filed text: 21 sections compared (with the Scope, statuses, "Owned elsewhere", Conventions and "Why it matters"); departures: none. Ids follow the board's numbering (HLC §5 → §2.5, HLC-II §4(b) → §1.4(b), Part III §2(d) → §1.2(d), Part IV §n → §k.n); the filed citation of PL-IV §7(1)–(2) for meshes stays as a prose pointer in 1.1 and in the Boundaries.
- Downstream use: 3.13(d) depth of a mode, 8 clauses: slot → RestrictionSpacesOfStations §1.6; internal prime, menu → RestrictionSpacesOfStations §§1.5, 1.7; mode, valid → RestrictionSpacesOfStationsPartII §1.6; live → RestrictionSpacesOfStationsPartII §1.1; drag, berths → 3.10, 3.12, 1.6; stow, buoy → 3.13(b) with HyperfiniteLengthCategoriesPartII §1.4(b); res → HyperfiniteLengthCategoriesPartII §2.6; legality → HyperfiniteLengthCategories §4.10. Not statable in Lean: carriers only in roadmaps not on main.
- Downstream use: 3.16(c) permits (PartVI's permit), 6 clauses: permit type → RestrictionSpacesOfStationsPartII §2.7; Tax, vertical, OkLocal → RestrictionSpacesOfStationsPartII §1.2 and RestrictionSpacesOfStationsPartIII §1.2(a); Note, poem → RestrictionSpacesOfStationsPartIV §4.17 via 3.16(a); berths → 3.10; transfer → HyperfiniteLengthCategories §2.5; clearing visas → 3.11.
- Downstream use: 1.6(h) floor volume, 7 clauses: menu, bar → RestrictionSpacesOfStations §1.7; hyperfinite I, #I → HyperfiniteLengthCategories §3.6; Fl, O^I → 1.2 with RestrictionSpacesOfStationsPartIV §§1.1, 2.9; cloud → 1.3, 1.4 with HyperfiniteLengthCategoriesPartII §4.10; density, vol → 1.6; ≈ → HyperfiniteLengthCategoriesPartII §§1.1–1.2; rhythm(8) → 1.5(c).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes | yes | board design: internal types |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes | yes | board design: transfer |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes | yes | board design: ℝˢ, ℕˢ, ℤˢ arithmetic |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, moderate, tiny |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | frames (apartments of a scene), open head |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms at (v, J), e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI (fine) |
| 1.1 | RestrictionSpacesOfStations §1.5 | yes | yes | Galois station fields; (b) 1/2 ≤ log p |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes | yes | scales u < r < h < G ≤ sharp, primes, n > 0, area |
| 1.1 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OkLocal, fare, load, step (d) |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes | yes | board design: transfer |
| 1.2 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | ind, len, gap, lanes; (a)–(d) |
| 1.2 | RestrictionSpacesOfStationsPartIV §1.4 | yes | yes | F, κ, lattices, ι(T)·L ⊆ L, steps (c) |
| 1.2 | RestrictionSpacesOfStationsPartIV §2.6 | yes | yes | lat, cut; (c) ι(z) ∈ cut(x, y) iff z ∈ (x, y) |
| 1.2 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | crates (a), index q^(k·d·n_K) (b), (c) |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes | board design: internal measures, ∫, junk value (b) |
| 1.3 | PressureLawsAndTaggedPackets (Conventions) | yes | yes | bands 0 < a < b, μ_b = 1/a − 1/b |
| 1.4 | HyperfiniteLengthCategories 2.5 | yes | yes | board design: transfer |
| 1.4 | HyperfiniteLengthCategories 3.6 | yes | yes | board design: internal maps, finiteness, cardinality |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | board design: laws of ≼, ≺, ≤ₐ, =ₐ |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, moderate, tiny |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes | board design: internal measures, ∫, junk value (b) |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.11 | yes | yes | board design: (b) bounds for slim measures |
| 1.4 | RestrictionSpacesOfStations §1.5 | yes | yes | Galois station fields; (b) 1/2 ≤ log p |
| 1.4 | RestrictionSpacesOfStations §1.7 | yes | yes | scales u < r < h < G ≤ sharp, primes, n > 0, area |
| 1.5 | HyperfiniteLengthCategories 2.5 | yes | yes | board design: transfer |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes | yes | board design: internal maps, finiteness, cardinality |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | board design: laws of ≼, ≺, ≤ₐ, =ₐ |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, moderate, tiny |
| 1.5 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | board design: R_G, val, res (a)–(b) |
| 1.5 | RestrictionSpacesOfStations §1.7 | yes | yes | scales u < r < h < G ≤ sharp, primes, n > 0, area |
| 1.6 | HyperfiniteLengthCategories 3.6 | yes | yes | board design: internal maps, finiteness, cardinality |
| 1.6 | HyperfiniteLengthCategories 4.10 | yes | yes | board design: legality on internal types |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, moderate, tiny |
| 1.6 | RestrictionSpacesOfStations §1.5 | yes | yes | Galois station fields; (b) 1/2 ≤ log p |
| 1.6 | RestrictionSpacesOfStations §1.7 | yes | yes | scales u < r < h < G ≤ sharp, primes, n > 0, area |
| 1.6 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | ind, len, gap, lanes; (a)–(d) |
| 1.6 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | crates (a), index q^(k·d·n_K) (b), (c) |
| 2.7 | HyperfiniteLengthCategories 2.5 | yes | yes | board design: transfer |
| 2.7 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | crates (a), index q^(k·d·n_K) (b), (c) |
| 2.7 | RestrictionSpacesOfStationsPartIV §4.16 | yes | yes | cabins, options, power lattices, (a)–(d) |
| 2.8 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OkLocal, fare, load, step (d) |
| 2.8 | RestrictionSpacesOfStationsPartIV §1.4 | yes | yes | F, κ, lattices, ι(T)·L ⊆ L, steps (c) |
| 2.8 | RestrictionSpacesOfStationsPartIV §4.15 | yes | yes | lanes (a), matrix maps (b), masts (c) |
| 2.9 | HyperfiniteLengthCategories 3.6 | yes | yes | board design: internal maps, finiteness, cardinality |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, moderate, tiny |
| 2.9 | RestrictionSpacesOfStations §1.5 | yes | yes | Galois station fields; (b) 1/2 ≤ log p |
| 2.9 | RestrictionSpacesOfStations §1.7 | yes | yes | scales u < r < h < G ≤ sharp, primes, n > 0, area |
| 2.9 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes | board design: scale d, live slots, slotCap, widths |
| 2.9 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OkLocal, fare, load, step (d) |
| 2.9 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | crates (a), index q^(k·d·n_K) (b), (c) |
| 2.9 | RestrictionSpacesOfStationsPartIV §4.15 | yes | yes | lanes (a), matrix maps (b), masts (c) |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, moderate, tiny |
| 3.10 | RestrictionSpacesOfStations §1.6 | yes | yes | stamps, slots, m(n) = ⌈nt⌉, μ, ν, order ≤ |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes | yes | scales u < r < h < G ≤ sharp, primes, n > 0, area |
| 3.10 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes | board design: scale d, live slots, slotCap, widths |
| 3.10 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twists, flag, valid, notches (c) |
| 3.10 | RestrictionSpacesOfStationsPartIV §4.15 | yes | yes | lanes (a), matrix maps (b), masts (c) |
| 3.10 | RestrictionSpacesOfStationsPartIV §4.16 | yes | yes | cabins, options, power lattices, (a)–(d) |
| 3.11 | RestrictionSpacesOfStations §1.6 | yes | yes | stamps, slots, m(n) = ⌈nt⌉, μ, ν, order ≤ |
| 3.11 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OkLocal, fare, load, step (d) |
| 3.11 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twists, flag, valid, notches (c) |
| 3.11 | RestrictionSpacesOfStationsPartII 3.10 | yes | yes | board design: coherent, sepBill, ratioBill |
| 3.11 | RestrictionSpacesOfStationsPartIV §3.13 | yes | yes | (c) p^(2m·cl)·sep ⊆ lat; (d) index; (e) gap, K Galois |
| 3.11 | RestrictionSpacesOfStationsPartIV §3.14 | yes | yes | (a) clearing of p^a·U^b; (b) p^m·ratio ⊆ sep |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, moderate, tiny |
| 3.12 | RestrictionSpacesOfStations §1.5 | yes | yes | Galois station fields; (b) 1/2 ≤ log p |
| 3.12 | RestrictionSpacesOfStations §1.6 | yes | yes | stamps, slots, m(n) = ⌈nt⌉, μ, ν, order ≤ |
| 3.12 | RestrictionSpacesOfStations §1.7 | yes | yes | scales u < r < h < G ≤ sharp, primes, n > 0, area |
| 3.12 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes | board design: scale d, live slots, slotCap, widths |
| 3.12 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OkLocal, fare, load, step (d) |
| 3.12 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twists, flag, valid, notches (c) |
| 3.12 | RestrictionSpacesOfStationsPartIII §1.2 | yes | yes | (a) OK ⇒ OkLocal(vertical), commuting; (d) diff ≤ rd, moderate at u |
| 3.12 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | ind, len, gap, lanes; (a)–(d) |
| 3.12 | RestrictionSpacesOfStationsPartIV §1.4 | yes | yes | F, κ, lattices, ι(T)·L ⊆ L, steps (c) |
| 3.12 | RestrictionSpacesOfStationsPartIV §3.13 | yes | yes | (c) p^(2m·cl)·sep ⊆ lat; (d) index; (e) gap, K Galois |
| 3.12 | RestrictionSpacesOfStationsPartIV §4.16 | yes | yes | cabins, options, power lattices, (a)–(d) |
| 3.13 | HyperfiniteLengthCategories 4.10 | yes | yes | board design: legality on internal types |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, moderate, tiny |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.4 | yes | yes | board design: (b) mid(G, G′) |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | board design: R_G, val, res (a)–(b) |
| 3.13 | RestrictionSpacesOfStations §1.5 | yes | yes | Galois station fields; (b) 1/2 ≤ log p |
| 3.13 | RestrictionSpacesOfStations §1.7 | yes | yes | scales u < r < h < G ≤ sharp, primes, n > 0, area |
| 3.13 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes | board design: scale d, live slots, slotCap, widths |
| 3.13 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OkLocal, fare, load, step (d) |
| 3.13 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twists, flag, valid, notches (c) |
| 3.13 | RestrictionSpacesOfStationsPartII 3.10 | yes | yes | board design: coherent, sepBill, ratioBill |
| 3.13 | RestrictionSpacesOfStationsPartIII §1.2 | yes | yes | (a) OK ⇒ OkLocal(vertical), commuting; (d) diff ≤ rd, moderate at u |
| 3.13 | RestrictionSpacesOfStationsPartIII §1.6 | yes | yes | (d) bounds on fare(sepBill) and ratioBill/n |
| 3.13 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | ind, len, gap, lanes; (a)–(d) |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | board design: laws of ≼, ≺, ≤ₐ, =ₐ |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, moderate, tiny |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms at (v, J), e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI (fine) |
| 3.14 | RestrictionSpacesOfStations §1.5 | yes | yes | Galois station fields; (b) 1/2 ≤ log p |
| 3.14 | RestrictionSpacesOfStations §1.7 | yes | yes | scales u < r < h < G ≤ sharp, primes, n > 0, area |
| 3.14 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes | board design: scale d, live slots, slotCap, widths |
| 3.14 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OkLocal, fare, load, step (d) |
| 3.14 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twists, flag, valid, notches (c) |
| 3.14 | RestrictionSpacesOfStationsPartIII §1.2 | yes | yes | (a) OK ⇒ OkLocal(vertical), commuting; (d) diff ≤ rd, moderate at u |
| 3.14 | RestrictionSpacesOfStationsPartIV §3.14 | yes | yes | (a) clearing of p^a·U^b; (b) p^m·ratio ⊆ sep |
| 3.14 | RestrictionSpacesOfStationsPartIV §4.16 | yes | yes | cabins, options, power lattices, (a)–(d) |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms at (v, J), e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI (fine) |
| 3.15 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OkLocal, fare, load, step (d) |
| 3.15 | RestrictionSpacesOfStationsPartIV §1.2 | yes | yes | counts N(x, y), (b)–(c) |
| 3.15 | RestrictionSpacesOfStationsPartIV §1.3 | yes | yes | X_j ∈ (π, U^e_j) (b); e_j = p^n·e_(j+n) (d); (e) |
| 3.15 | RestrictionSpacesOfStationsPartIV §1.5 | yes | yes | clean elements, I(x), (b)–(d) |
| 3.15 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | crates (a), index q^(k·d·n_K) (b), (c) |
| 3.15 | RestrictionSpacesOfStationsPartIV §4.16 | yes | yes | cabins, options, power lattices, (a)–(d) |
| 3.16 | HyperfiniteLengthCategories 2.5 | yes | yes | board design: transfer |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms at (v, J), e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI (fine) |
| 3.16 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OkLocal, fare, load, step (d) |
| 3.16 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twists, flag, valid, notches (c) |
| 3.16 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes | board design: permit type, Pairing(s, t, p, k) |
| 3.16 | RestrictionSpacesOfStationsPartII 3.10 | yes | yes | board design: coherent, sepBill, ratioBill |
| 3.16 | RestrictionSpacesOfStationsPartIII §1.2 | yes | yes | (a) OK ⇒ OkLocal(vertical), commuting; (d) diff ≤ rd, moderate at u |
| 3.16 | RestrictionSpacesOfStationsPartIV §4.17 | yes | yes | realisations and portraits, (a)–(e) |
| 4.17 | RestrictionSpacesOfStations §1.6 | yes | yes | stamps, slots, m(n) = ⌈nt⌉, μ, ν, order ≤ |
| 4.17 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes | board design: permit type, Pairing(s, t, p, k) |
| 4.17 | RestrictionSpacesOfStationsPartIV §1.5 | yes | yes | clean elements, I(x), (b)–(d) |
| 4.17 | RestrictionSpacesOfStationsPartIV §2.6 | yes | yes | lat, cut; (c) ι(z) ∈ cut(x, y) iff z ∈ (x, y) |
| 4.17 | RestrictionSpacesOfStationsPartIV §2.7 | yes | yes | forks, focus, CRT (b), distinct shifts fork (c) |
| 4.17 | RestrictionSpacesOfStationsPartIV §2.8 | yes | yes | relaxed lattice; (a) cut through the focus |
| 4.17 | RestrictionSpacesOfStationsPartIV §5.18 | yes | yes | lock, slit, polar; (b), (c) incl. 4th and last clauses |
| 4.18 | RestrictionSpacesOfStationsPartIV §1.2 | yes | yes | counts N(x, y), (b)–(c) |
| 4.18 | RestrictionSpacesOfStationsPartIV §1.3 | yes | yes | X_j ∈ (π, U^e_j) (b); e_j = p^n·e_(j+n) (d); (e) |
| 4.18 | RestrictionSpacesOfStationsPartIV §2.7 | yes | yes | forks, focus, CRT (b), distinct shifts fork (c) |
| 4.18 | RestrictionSpacesOfStationsPartIV §2.8 | yes | yes | relaxed lattice; (a) cut through the focus |
| 4.18 | RestrictionSpacesOfStationsPartIV §5.18 | yes | yes | lock, slit, polar; (b), (c) incl. 4th and last clauses |
| 4.19 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | board design: laws of ≼, ≺, ≤ₐ, =ₐ |
| 4.19 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | board design: R_G, val, res (a)–(b) |
| 4.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms at (v, J), e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI (fine) |
| 4.19 | RestrictionSpacesOfStations §1.5 | yes | yes | Galois station fields; (b) 1/2 ≤ log p |
| 4.19 | RestrictionSpacesOfStations §1.7 | yes | yes | scales u < r < h < G ≤ sharp, primes, n > 0, area |
| 4.19 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes | board design: scale d, live slots, slotCap, widths |
| 4.19 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OkLocal, fare, load, step (d) |
| 4.19 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes | board design: permit type, Pairing(s, t, p, k) |
| 4.19 | RestrictionSpacesOfStationsPartIV §1.3 | yes | yes | X_j ∈ (π, U^e_j) (b); e_j = p^n·e_(j+n) (d); (e) |
| 4.19 | RestrictionSpacesOfStationsPartIV §5.18 | yes | yes | lock, slit, polar; (b), (c) incl. 4th and last clauses |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms at (v, J), e_j·μ = p^(−j)·log p, Ξ_j, PrismAPI (fine) |
| 4.20 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OkLocal, fare, load, step (d) |
| 4.20 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twists, flag, valid, notches (c) |
| 4.20 | RestrictionSpacesOfStationsPartII 4.18 | yes | yes | board design: tensor units, HasOrder, spin |
| 4.20 | RestrictionSpacesOfStationsPartIV §5.21 | yes | yes | trim matrix, whirl, boost (a)–(c) |

Overlap check: read RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStationsPartIV, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStations and SamplingFromExpandingNets (the lists of roadmaps on main and by results are empty). Shared objects: the lengths and gaps of one module are owned by RestrictionSpacesOfStationsPartIV §1.1, of which 0.22 is the weighted form for finite families; lattice modes, tensor units and universal orders are owned by RestrictionSpacesOfStationsPartII §§1.6 and 4.18, which this roadmap cites; RestrictionSpacesOfStationsPartVI leaves every object of §§1.1–4.20 to this roadmap and cites ids that exist here; the grid actions of RestrictionSpacesOfStationsPartIII §2.7 and the "land" of SamplingFromExpandingNets are other objects (Conventions). Ownership against open pull requests was checked through the roadmaps search for weighted lengths, geometric meshes, berths, the polar selector, the trim pen and lens matches: no second owner.

Source independence: 15 sampled sections and 7 further sections read beside their locators, 7 Provenance comparisons read in the manuscripts, and the whole README scanned for shared 8-word runs against 3 sources (OAI26TSF, OAI26BSD and 116 cached OAI26lib files): only titles and file paths shared; largest share OAI26lib, 22 of 31 locator groups; contents compared with OAI26lib's folder layout (Engine, Deck, Dock, Lens, Compass): independent, as each section draws on one to six files across folders and the layer order is the one the *Needs:* lines force.

Research link: Layers 1–4 are the lattice form of the local length, power lattices, depths and node of OpenAI (2026), OAI26TSF Defs. 16.5–16.9 and Thm. 16.10 (pp. 439–441) and OAI26BSD Defs. 3.33, 3.81 and Thm. 3.34, used toward finiteness of Ш and rank equal to the order of vanishing; rests on the README's Summary and Provenance and on both manuscripts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests: every section restates declarations of openai/math at 25d68c0 (RankCircuits/Rectangle, EllipticRank/Ambient/Basin); 0.22 and 0.23 are the common forms of its vol, debt and clip lemmas. Field: number theory. No author or owner matches CBirkbeck.

## Not verifiable

- The LICENSE file of openai/math was not opened; its licence is taken from the filed text.
- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and RestrictionSpacesOfStationsPartII were read at their accepted board designs; their ids could still change at their packages.

## Source issues

- none

## For the human reviewers

- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and RestrictionSpacesOfStationsPartII are accepted board designs with no pull request (merge order lines 526, 528, 625). Their 65 *Needs:* items are invisible to the dependency and section checks, so nothing holds this pull request behind them.
