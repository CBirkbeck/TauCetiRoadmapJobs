# Review of RestrictionSpacesOfStationsPartII (pull request #9230 at 8a7fff1)
**Verdict:** accepted

**Summary.** Accepted: no finding. The fifteen sampled sections were read beside the collection's library at 25d68c0 and the two manuscripts. Their names, hypotheses and conclusions agree, page by page and clause by clause, with the classes SectionPage, ColdPage, FlightPage, HotPage, MaskPage, PricePage, PlusPage, AirPage and Gauges. Every numerical Check recomputes, and each of the 139 supplier citations on the *Needs:* lines resolves. The filed text's twenty sections are carried with their statuses. The one Lean theorem, `IsTensorLiftAt.norm_le_one`, is true: a 15-line proof elaborates and no single tactic closes it. There is one small correction (the description calls three suppliers consumers) and one format note, neither blocking. Two facts are left to the human reviewers: suppliers that have no pull request, and a definition modelled on the library's.

## C01 — The description calls three suppliers of this roadmap consumers.

The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." That is false for three suppliers:

- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are cited on 78 *Needs:* items, in 19 of the 21 sections (all but 3.10 and 4.21).
- They supply the internal types, the scales, the residue field R_G and the length categories in which every page is written.
- They are not on main and have no pull request, so the merge-order block does not list them either.

A reader of the description therefore does not learn that they must reach main first. Text that would be right: "HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII, which the *Needs:* lines cite, are suppliers that are neither on main nor in a pull request yet, and must reach main before this roadmap. The other roadmaps named in the Summary and under Downstream consumers are consumers."

## N01 — The route of 4.21(a) builds by hand a subring that Mathlib's ring of integers of ℂ_p gives.

The route checks 0, 1, sums, negatives and products for the maps f with |v(f(σ))| ≤ 1. Mathlib has the valuation subring `PadicComplexInt` (notation `𝓞_ℂ_[p]`, in Mathlib.NumberTheory.Padics.Complex) of the elements of ℂ_p of valuation at most 1. The subring of the route is the intersection, over σ and v, of its preimages under f ↦ v(f(σ)). The route and "Already in the library" could name it.

## Verified sound

| statement | instances tried | README side | other side (source, library, supplier) | result | change |
| --- | --- | --- | --- | --- | --- |
| 1.1 widths and live slots (sample) | band (1, 2), t = 1; t = 2·slotCap; loft with roomy true/false | live (2 < slotCap), μ = 0.693147 < floorWide; not live; loft a width iff d = bigger | Guards.lean `Live`, `Width`, `gaps_*`; Budget.lean `ledge_gaps`, `loft_gaps` | true | none |
| 1.2 matrices (Checks) | scalar(1/2); x = log p/(2n), x = −1; powMat(p, 1) | ht 0, price log 2/n (b = 2 clears, house ≥ 2); step 1 and 0; ht = log p/n = fare | RSoS §1.2 Clears/commonPrice at 6d21986; Fare.lean `fare_step` | true | none |
| 1.3 coordinates (sample) | ℚ(i), kit (1, i), cost 0, x = 1 + i; act((1/2)) over ℚ | surcharge 1.693147; √2 ≤ 5.436563; coords 1 ≤ 7.688464; act gives 0 | Handling.lean `size_fwd`, `size_bwd`, `size_act` (Integral A, Finite D); RSoS §1.4(a) constants | true | none |
| 1.4 motors, sheets (sample) | (ℤ/p⁴)^m, B = 2; plain liner | dims 4m, 3m, m, 2m = 2B·m, (3B/2)m, (B/2)m, Bm | Boot.lean `Motor` (QGauge depth 2B); Sheets.lean den = ⊥ if plain; Film.lean `free_Vy'` | true | none |
| 1.5(b), (c) crops (sample, headline) | (ℤ/p³)², a = 1, b = 2; ℤ/p³, a = b = 2; x ↦ px, ℤ/p² → ℤ/p³ | (ℤ/p²)², length 2; ℤ/p, length 1 ≠ 2; 1 ↦ p ≡ 0 mod p | Crop.lean `Free.crop` (0 ≤ a, b; a + b ≤ B), `Injective.quo_prefix` (same B) | true; a + b ≤ B, equal lengths needed | none |
| 1.6 lattice modes, notches (sample) | band (1, 2), t = 1, n = 4, i = 2, 0; twist(sep, 3), −3 | t 1/2, ord 2 = min(4, 2); t 1/4, ord 1; sep | Notch.lean `notch_m`, `notch_full`, `notch_zero_mu`; Mode.lean `twist_add` | true | none |
| 2.7 printings (sample) | count of operations; bands (1, 2), (2, 4) at p = 2; (3, 6) | 3+4+4+3+6+5+2 = 27, 26 legal; Pairing holds; 3 ≠ 2 | Plates.lean `Printing`: 27 data fields; Symbols.lean `Pairing` (t.a = p^k·s.a) | true | none |
| 3.8 section page (sample) | (9) at m = 1, x ≈ 0; x = y = w ≈ 0 | logSize 1 = 0; copair(id, id) bijective forces V(x) = 0 | SectionPage.lean 9 fields, same hypotheses (Width, 0 < m, =ₐ at sharp) | true | none |
| 3.9 cold page (sample) | I a point; I empty, x = −1, unit 1; cell (s.a, s.b) | rank = unit·res μ_s; −1 vs 0 without width; slice = id | ColdPage.lean 13 fields; `ev_pi_dim_mass` with Small I, Legal s, Apart | true | none |
| 3.10 flight page (sample) | integral permit; ℚ(i) at 2; p ∤ 4 | 12 clauses hold; diff(2) = 0.693147, sepBill = 2·ord; sepBill = 0 | FlightPage.lean 12 fields; `sepBill` = 2·m·⌈d/l⌉₊; Place/Frobenius.lean `IsInertia` | true | none |
| 3.11 hot page (sample) | twist(canon, e), e ≥ 0; e = 0, h = 0, ratio mode | changeY dim B·M − unit·res(fare·ν) ∈ [0, B·M]; Y ≤ Y both | HotPage.lean 23 fields; M2 Def. 16.9, Thm. 16.10 p. 441 (slack tℓ/a, loss zν) | true | none |
| 3.12 tray page | m = unwind(p, j, canon), p = q and p ≠ q | cost = c, dim tray = (3B/2)·M = dim Im_(B/2)(Y₂) | TrayPage.lean 14 fields; (3)–(6) for every m, (9)–(10) without j | true | none |
| 3.13 mask, price pages (sample) | booked(vert 1); menu {2, 3} | htB = logSize(bookingNum); logSize ∈ [1.791759·fw, +1.791759/n) | MaskPage.lean `emit_MM`, `PricePage` (Dyad, OkB); Budget.lean `booking_ht` for every A | true | none |
| 3.14 digit page | (6) at b = a and b = a·p; (11) at x = s.t·log p | masses 0, unit·res x, unit·res μ_s | DigitPage.lean 13 fields, same width hypotheses | true | none |
| 3.15 lens page | bands (1, 2), (2, 4), p = 2, k = 1 | ν_t 0.25; dim unit·res(0.173287); c₁μ 0.480453 ≥ 0.173287 ≥ 0 = c₂μ | LensPage.lean 12 fields; M2 Ex. 16.7 p. 439 node length | true | none |
| 3.16 pages, factories (sample, headline (b)) | clause count; unit 0, liner ⊥, zero objects | 9+13+12+23+14+1+1+13+12 = 98; all 98 hold, dim V(1) = 0 ≠ 1 | Pages.lean `Factory` (unit_eq, discount, price_page), `dim_X`, `dim_v`, `free_V₂`, `free_Vy` | true | none |
| 4.17 tails (sample) | i = 0; i ≥ ord(s) | Y(notch(s, 0)) mass res μ = 0, so ⊥ and tail = Y; tail ⊥ | Tail.lean `tailY_full`, `tailY_anti`, `fly_tailY`; HX/ZoneDim.lean `dim_eq_zero` | true | none |
| 4.18 gauge law | first difference h = 1, 2 in ℤ[x, x⁻¹]; second difference | ξ − 1 ∈ I, ∉ I²; (ξ − 1)² ∈ I² | Gauges.lean `correct`: U chosen before A, B, h, i; `UniversalOrder` R : Type | true | none |
| 4.21(a), (b) tensor lifts (sample, headline, N01) | ℚ at 3: 2, 5, 10, 3, 6, 1/3; 𝔽₃ at 3 | norms 1, 1, 1, 1/3, 1/3, 3 (not a lift); no ring map, vacuous | 15-line Lean proof of `IsTensorLiftAt.norm_le_one` elaborates; Rect/TensorLift.lean `TensorLift.mul` | true | none |
| 5.19 plus slots, air (sample) | band (1/bar, 2/bar), t = 1; onMiddle(⊥) | plus (bar ≤ bar², 2/bar ≤ 1, 1 ≤ loft), not live (bar > slotCap); ⊥ | RB/Raw.lean `Extra`, `PlusPage` (3), `AirPage` (9; `aux_spec` y ≤ x, h ≤ bar) | true | none |
| 5.20(b), (c) wraps (headline) | ℤ/p⁴, B = 2; ℤ/p³, B = 1; ℤ/p², B = 2, S = 0 | drip ℤ/p² free (2, 1); ℤ/p free (1, 1); 0 not free (2, 1) | RB/Mount.lean `free_drip` (B′ = 2B), `wrap_crop`; RSoS §§2.8(c), (e), 2.9(a), (d) | true; 2B ≤ B′ needed | none |

- Source locators checked against the text: all 21 *Locators* lines (37 file references, 389 names) resolved in 50 cached files of openai/math at 25d68c0, none containing `sorry`, an axiom or `native_decide`. Classes compared field by field: SectionPage, ColdPage, FlightPage, HotPage, TrayPage, MaskPage, PricePage, DigitPage, LensPage, Pages and Factory, PlusPage, AirPage, Gauges, Printing.
- Manuscript locators (page markers equal printed pages):
  - OAI26TSF: §16.1 p. 436; Def. 16.1 p. 437; Def. 16.2 pp. 437–438; §16.1.3 and Def. 16.3 p. 438; Defs. 16.4, 16.6 and Ex. 16.7 p. 439; §16.1.5, Def. 16.8 and §16.1.6 p. 440; Def. 16.9 and Thm. 16.10 p. 441.
  - OAI26BSD: §3.4.1 p. 50; Defs. 3.30–3.33 pp. 51–52; Thm. 3.34 p. 53; Def. 3.35 p. 54; §3.4.4 pp. 58–60, with the binomial step on p. 60; Def. 3.81 p. 104; Def. 4.13 p. 122; Thm. 4.14 p. 123.
- Library declarations opened at the pins:
  - Mathlib `PadicComplex`, `PadicComplex.isNonarchimedean` and `PadicComplexInt` (Mathlib/NumberTheory/Padics/Complex.lean).
  - At the pin `AlgEquiv` asks only `[SMul ℚ K]`, so `K ≃ₐ[ℚ] K` elaborates for every field through the division ring's ℚ-action, while `Algebra ℚ K` does not synthesise. The group is that of ring automorphisms, as 4.21 says.
  - Tau Ceti has no length-category, hyperfinite or rolling-action carrier.
- Cross-roadmap citations: the 139 *Needs:* items are in the table below.
  - Read against RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIV and PressureLawsAndTaggedPacketsPartIII at their open heads, and against the three HyperfiniteLengthCategories roadmaps at their accepted board designs; every cited heading exists.
  - The citation tool's three "found nowhere" lines (lines 33 and 97) are ids of those board designs.
- Automatic checks: every check passed at this head, and a rerun of the full gate is OK with every counter 0. Dependency check: "depcheck: 153 roadmaps, 794 edges, 0 problem(s)". Section check: "sections: 0 finding(s)". Nothing outside the folder changes.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, "declaration uses `sorry`". The types printed by `#check @` with explicit instances match README 4.21, with every binder in the declaration's own signature. The one-tactic probes `simp [IsTensorLiftAt] at hf ⊢` and `aesop` fail.
- Filed text: 20 sections compared, with the Scope, statuses, "Owned elsewhere", notation and "Why it matters" paragraphs; departures: none.
  - §18(a) is carried as the citation of RestrictionSpacesOfStationsPartIV §0.23, which states it with its T1 status.
  - §3's need of linear forms in logarithms follows its additions to RestrictionSpacesOfStations §§1.20–1.21.
  - Beyond the filed text: 4.21 and its Lean statement, 5.20(c), the Checks and the witnesses.
- Downstream use:
  - Regatta (RestrictionSpacesOfStationsPartVI §1.4(a)), 6 clauses: boat, Fair, hoist → RestrictionSpacesOfStationsPartVI §§1.1–1.3; sheets → 1.4(b); printing → 2.7(a); Pages → 3.16(a); Gauges → 4.18(c) with 4.17 and RestrictionSpacesOfStationsPartIV §0.23; air and AirPage → 5.19(b)–(c) with 3.12 and 3.13.
  - 4.21(a), 5 clauses: field K, `K ≃ₐ[ℚ] K` and ring maps into `ℂ_[p]` → Mathlib; T_p(K) → `tensorLiftGenerators`; tensor lift → `IsTensorLiftAt`.
  - 5.20(c), 5 clauses: length category → HyperfiniteLengthCategoriesPartIII §2.4; rolling action → RestrictionSpacesOfStations §2.8; free bar → RestrictionSpacesOfStations §2.9; wrap and drip → 5.20(a)–(b); meets and images → HyperfiniteLengthCategoriesPartIII §3.12.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | slots, order, μ, ν, cells; ν ≤ μ/a (b) |
| 1.1 | RestrictionSpacesOfStations §1.7 | open head 6d21986 | yes | station parameters (c)–(d) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | board design | by heading | heading matches subject |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | moderate, tiny (d) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.4 | board design | yes | mid (b) |
| 1.2 | RestrictionSpacesOfStations §1.1 | open head 6d21986 | yes | rowHt, logHouse, laws (a)–(b) |
| 1.2 | RestrictionSpacesOfStations §1.2 | open head 6d21986 | yes | clearing; commonPrice, rowPrice laws (b)–(c) |
| 1.2 | RestrictionSpacesOfStations §1.5 | open head 6d21986 | yes | station fields; log p > 0 (b) |
| 1.2 | RestrictionSpacesOfStations §1.7 | open head 6d21986 | yes | station parameters (c)–(d) |
| 1.2 | HyperfiniteLengthCategories 2.5 | board design | by heading | heading matches subject |
| 1.2 | HyperfiniteLengthCategories 3.7 | board design | by heading | heading matches subject |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | board design | by heading | heading matches subject |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | moderate, tiny (d) |
| 1.2 | PressureLawsAndTaggedPacketsPartIII Conventions | open head 2c122f3 | yes | Frobenius at v, diffLog |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | open head 2c122f3 | yes | (a) Frobenius exists, K Galois |
| 1.3 | RestrictionSpacesOfStations §1.1 | open head 6d21986 | yes | rowHt, logHouse, laws (a)–(b) |
| 1.3 | RestrictionSpacesOfStations §1.4 | open head 6d21986 | yes | kits; bounds (a) |
| 1.3 | RestrictionSpacesOfStations §1.5 | open head 6d21986 | yes | station fields; log p > 0 (b) |
| 1.3 | RestrictionSpacesOfStations §1.7 | open head 6d21986 | yes | station parameters (c)–(d) |
| 1.3 | RestrictionSpacesOfStations §1.20 | open head 6d21986 | yes | row-sum size N |
| 1.3 | RestrictionSpacesOfStations §1.21 | open head 6d21986 | yes | coordinates against conjugates |
| 1.3 | HyperfiniteLengthCategories 2.5 | board design | by heading | heading matches subject |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | moderate, tiny (d) |
| 1.4 | RestrictionSpacesOfStations §1.7 | open head 6d21986 | yes | station parameters (c)–(d) |
| 1.4 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls, (c)–(e) |
| 1.4 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars (a), criterion (d) |
| 1.4 | RestrictionSpacesOfStations §2.10 | open head 6d21986 | yes | quotients (d), (f) |
| 1.4 | RestrictionSpacesOfStations §5.17 | open head 6d21986 | yes | reduction data, gauges (a)–(b) |
| 1.4 | RestrictionSpacesOfStations §5.18 | open head 6d21986 | yes | red_p(0) = 0, monotone (a) |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | moderate, tiny (d) |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res (a)–(b) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | by heading | heading matches subject |
| 1.4 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | by heading | heading matches subject |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | dim, D, hull (c)–(d) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 1.5 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls, (c)–(e) |
| 1.5 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars (a), criterion (d) |
| 1.5 | RestrictionSpacesOfStations §2.10 | open head 6d21986 | yes | quotients (d), (f) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | by heading | heading matches subject |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | by heading | heading matches subject |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 1.6 | RestrictionSpacesOfStationsPartIV §0.23 | open head b1f4b7f | yes | definitions; (a) subring, 1, products |
| 1.6 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | slots, order, μ, ν, cells; ν ≤ μ/a (b) |
| 1.6 | RestrictionSpacesOfStations §1.7 | open head 6d21986 | yes | station parameters (c)–(d) |
| 1.6 | HyperfiniteLengthCategories 2.5 | board design | by heading | heading matches subject |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | moderate, tiny (d) |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res (a)–(b) |
| 2.7 | RestrictionSpacesOfStations §1.5 | open head 6d21986 | yes | station fields; log p > 0 (b) |
| 2.7 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | slots, order, μ, ν, cells; ν ≤ μ/a (b) |
| 2.7 | RestrictionSpacesOfStations §3.11 | open head 6d21986 | yes | radial views on [a, b] (b) |
| 2.7 | HyperfiniteLengthCategories 3.6 | board design | by heading | heading matches subject |
| 2.7 | HyperfiniteLengthCategories 4.9 | board design | by heading | heading matches subject |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | dim, D, hull (c)–(d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | by heading | heading matches subject |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 3.8 | RestrictionSpacesOfStations §5.17 | open head 6d21986 | yes | reduction data, gauges (a)–(b) |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | board design | by heading | heading matches subject |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res (a)–(b) |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.10 | board design | by heading | heading matches subject |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | by heading | heading matches subject |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | by heading | heading matches subject |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 3.9 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | slots, order, μ, ν, cells; ν ≤ μ/a (b) |
| 3.9 | RestrictionSpacesOfStations §3.11 | open head 6d21986 | yes | radial views on [a, b] (b) |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res (a)–(b) |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.7 | board design | by heading | heading matches subject |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | board design | by heading | heading matches subject |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | by heading | heading matches subject |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | by heading | heading matches subject |
| 3.9 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | by heading | heading matches subject |
| 3.10 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | slots, order, μ, ν, cells; ν ≤ μ/a (b) |
| 3.10 | PressureLawsAndTaggedPacketsPartIII Conventions | open head 2c122f3 | yes | Frobenius at v, diffLog |
| 3.11 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | slots, order, μ, ν, cells; ν ≤ μ/a (b) |
| 3.11 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls, (c)–(e) |
| 3.11 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars (a), criterion (d) |
| 3.11 | RestrictionSpacesOfStations §3.11 | open head 6d21986 | yes | radial views on [a, b] (b) |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | board design | by heading | heading matches subject |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | moderate, tiny (d) |
| 3.11 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res (a)–(b) |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | by heading | heading matches subject |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | by heading | heading matches subject |
| 3.12 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | slots, order, μ, ν, cells; ν ≤ μ/a (b) |
| 3.12 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls, (c)–(e) |
| 3.12 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars (a), criterion (d) |
| 3.12 | RestrictionSpacesOfStations §5.17 | open head 6d21986 | yes | reduction data, gauges (a)–(b) |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | moderate, tiny (d) |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res (a)–(b) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | dim, D, hull (c)–(d) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | by heading | heading matches subject |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 3.13 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | slots, order, μ, ν, cells; ν ≤ μ/a (b) |
| 3.13 | RestrictionSpacesOfStations §1.7 | open head 6d21986 | yes | station parameters (c)–(d) |
| 3.13 | RestrictionSpacesOfStations §5.17 | open head 6d21986 | yes | reduction data, gauges (a)–(b) |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.1 | board design | by heading | heading matches subject |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res (a)–(b) |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | by heading | heading matches subject |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | dim, D, hull (c)–(d) |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.10 | board design | by heading | heading matches subject |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | by heading | heading matches subject |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 3.14 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | slots, order, μ, ν, cells; ν ≤ μ/a (b) |
| 3.14 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls, (c)–(e) |
| 3.14 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars (a), criterion (d) |
| 3.14 | RestrictionSpacesOfStations §3.11 | open head 6d21986 | yes | radial views on [a, b] (b) |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | board design | by heading | heading matches subject |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | moderate, tiny (d) |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res (a)–(b) |
| 3.14 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | by heading | heading matches subject |
| 3.15 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | slots, order, μ, ν, cells; ν ≤ μ/a (b) |
| 3.15 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls, (c)–(e) |
| 3.15 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars (a), criterion (d) |
| 3.15 | HyperfiniteLengthCategoriesPartII 1.1 | board design | by heading | heading matches subject |
| 3.15 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res (a)–(b) |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | by heading | heading matches subject |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | by heading | heading matches subject |
| 3.16 | RestrictionSpacesOfStations §5.17 | open head 6d21986 | yes | reduction data, gauges (a)–(b) |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.1 | board design | by heading | heading matches subject |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | moderate, tiny (d) |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res (a)–(b) |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | dim, D, hull (c)–(d) |
| 4.17 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | by heading | heading matches subject |
| 4.18 | RestrictionSpacesOfStationsPartIV §0.23 | open head b1f4b7f | yes | definitions; (a) subring, 1, products |
| 4.18 | HyperfiniteLengthCategories 2.5 | board design | by heading | heading matches subject |
| 4.18 | HyperfiniteLengthCategories 3.6 | board design | by heading | heading matches subject |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | by heading | heading matches subject |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | by heading | heading matches subject |
| 4.21 | RestrictionSpacesOfStationsPartIV §0.23 | open head b1f4b7f | yes | definitions; (a) subring, 1, products |
| 5.19 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | slots, order, μ, ν, cells; ν ≤ μ/a (b) |
| 5.19 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls, (c)–(e) |
| 5.19 | RestrictionSpacesOfStations §5.17 | open head 6d21986 | yes | reduction data, gauges (a)–(b) |
| 5.19 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, res (a)–(b) |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | dim, D, hull (c)–(d) |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | by heading | heading matches subject |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 5.20 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls, (c)–(e) |
| 5.20 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars (a), criterion (d) |
| 5.20 | RestrictionSpacesOfStations §2.10 | open head 6d21986 | yes | quotients (d), (f) |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | by heading | heading matches subject |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |

Overlap check: read RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartV and GlobalAndLocalRegisters, with RestrictionSpacesOfStationsPartIV for its §0.23 (no roadmap on main is listed). Lattice modes, T_p(K), tensor lifts, tensor units and universal orders are owned by RestrictionSpacesOfStationsPartIV §0.23; this roadmap recalls them in 1.6(a) and 4.18(a) and owns only their internal forms and 4.21. Printings, plates and the nine pages are owned here: RestrictionSpacesOfStationsPartVI owns its printing stencil(z) and the proofs of the pages for it, and cites §§1.1–1.6, 2.7, 3.8–3.16, 4.17, 4.18, 5.19 and 5.20, which exist; RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStationsPartV cite §§1.1–1.6, 2.7, 3.8–3.10, 3.13, 3.16, 4.18 and 5.19. The motor of GlobalAndLocalRegisters is another object (Conventions). Crops, wraps, drips and the names `tensorLiftGenerators` and `IsTensorLiftAt` occur in no other roadmap, on main or at an open head.

Source independence: 21 sections (the 15 sampled and 1.2, 3.12, 3.14, 3.15, 4.18, 5.20) read beside their locators and 9 comparison passages read in the manuscripts, and the whole README scanned for shared 8-word runs against OAI26TSF, OAI26BSD and 50 cached OAI26lib files: only titles, one formula phrase and lists of declaration names are shared. Largest share OAI26lib, 37 of about 73 locators. Contents compared with OAI26lib's Rectangle and Rebase file lists and with M2 §16.1: independent. The sections group one to five files by subject, in the order the *Needs:* lines force: 2.7 needs 1.4 and 1.6; 3.8–3.16 need 2.7; 4.17 needs 3.11; 5.19 needs 3.12 and 3.13; 5.20 needs 1.5 and 3.12.

Research link: Layers 1–5 restate the restriction-space hypotheses of OpenAI (2026), OAI26TSF §16.1 (pp. 436–441) and OAI26BSD §3.4.1 (pp. 50–53). The family's headline rests on them, and it is one step of the collection's proofs that Ш is finite and that rank equals order of vanishing. Rests on the README's Summary and on both manuscripts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests. §§1.1–5.20 restate openai/math at 25d68c0 (RankCircuits/Rectangle, EllipticRank/Rebase); 4.21 applies the ring property of ℂ_p's unit ball (Mathlib `PadicComplexInt`) to its tensor lifts. Field: number theory. No author or owner matches CBirkbeck.

## Not verifiable

- The LICENSE file of openai/math was not opened; its licence is taken from the filed text.
- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII were read at their accepted board designs; their ids could still change. Of their 78 citations, 43 were matched by heading and subject only (marked "by heading" in the table).

## Source issues

- none

## For the human reviewers

- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are accepted board designs with no pull request (merge order lines 527, 529 and 530). Their 78 *Needs:* items are invisible to the dependency and section checks, so nothing holds this pull request behind them.
- `IsTensorLiftAt` (`Suggested.lean`, line 54) has the statement of openai/math `TensorLift` (lean/OAI/NumberTheory/RankCircuits/Rectangle/TensorLift.lean). It is restated for every field, under another name, with the generators in `tensorLiftGenerators`. The repository's licence (Apache-2.0, per the filed text) was not opened.
