# Review of RestrictionSpacesOfStationsPartII (pull request #9230 at 8a7fff1)
**Verdict:** accepted

**Summary.** Accepted: no finding. The head is the one the previous review read, which had no finding, so there was nothing to repair; its small correction on the description still stands, as the description is unchanged. The fifteen sampled sections agree clause by clause with the collection's library at 25d68c0 and with the two manuscripts at the printed pages, every Check recomputes, each of the 139 supplier citations resolves, and the one Lean theorem has a proof that elaborates while no single tactic closes it. There are two small corrections and one format note, none blocking; two facts are left to the human reviewers.

## C01 — The description calls three suppliers of this roadmap consumers.

The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are neither: the *Needs:* lines cite them 78 times, in 19 of the 21 sections (all but 3.10 and 4.21), for the internal types, the scales, the residue field R_G and the length categories in which every page is written. They are not on main and have no pull request, so the merge-order paragraph does not list them, and a reader of the description does not learn that they must reach main first.

Text that would be right: "HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII, which the *Needs:* lines cite, are suppliers that are neither on main nor in a pull request yet, and must reach main before this roadmap. The other roadmaps named in the Summary and under Downstream consumers are consumers."

## C02 — The witness "A positive shift shrinks" of the Conventions omits the hypothesis of the clause it cites.

In the Conventions (line 41) the bullet reads "cost(s, p, twist(canon, e)) = −unit·res(fare(p, e)·ν_s) ≤ 0 for e ≥ 0 (3.11(21)–(22))". Clause 3.11(22) gives this only for e with load(e) moderate at d, that is, when twist(canon, e) is a valid mode (and for live s and p in the menu); the library's field cost_twist_mass has the same hypothesis. For other e the hot page fixes nothing: on the trial with unit 0 of 3.16, Checks, putting cost = 1 at the modes that are not valid keeps every clause, and then cost(s, p, twist(canon, e)) = 1 for such e. The sign ≤ 0 also uses unit ≥ 0, which is 3.8(1). The first Check of 3.11 states all of this correctly.

Smallest change: "for e ∈ ℕˢ with load(e) moderate at d, live s and p in the menu (3.11(21)–(22), with unit ≥ 0 by 3.8(1))".

## N01 — The route of 4.21(a) builds by hand a subring that Mathlib's ring of integers of ℂ_p gives.

The functions f with |v(f(σ))| ≤ 1 for all σ and v are the intersection, over σ and v, of the preimages of Mathlib's `PadicComplexInt` (Mathlib.NumberTheory.Padics.Complex) under f ↦ v(f(σ)). The route and "Already in the library" could name it.

## Verified sound

| statement | instances tried | README side | other side (source, library, supplier) | result | change |
| --- | --- | --- | --- | --- | --- |
| 1.1 widths, live slots (sample) | band (1, 2), t = 1; t = 2·slotCap; loft, roomy or not | live, μ = 0.6931 < floorWide; a slot, not live; loft a width iff d = bigger | Rect/Guards.lean Live, Width, Wide, Dyad, gaps_*; RB/Raw.lean loft, ledge; RB/Budget.lean ledge_gaps, loft_gaps | true | none |
| 1.2 matrices (sample) | scalar(1/2); powMat(p, 1); x = log p/(2n), x = −1 | ht 0, price log 2/n (N(b) ≥ 2^d forces logHouse b ≥ log 2); ht = fare = log p/n; step 1, 0 | Rect/Manifest.lean Pass, OkLocal, htB, asHigh; Rect/Fare.lean fare_step; supplier §1.2 Clears, commonPrice | true | none |
| 1.3 coordinates (sample) | ℚ(i), kit (1, i), cost 0, x = 1 + i; act((1/2)) over ℚ | surcharge 1.6931; √2 ≤ 2e = 5.4366; coordinates 1 ≤ 2√2·e = 7.688; act gives 0 | Rect/Handling.lean size_fwd, size_bwd, size_act (Integral A, Finite D); supplier §1.4(a) constants n_K·e^cost, factor 2 | true | none |
| 1.5(b), (c) crops (headline) | (ℤ/p³)², a = 1, b = 2; ℤ/p³, a = b = 2; x ↦ px, ℤ/p² → ℤ/p³ | (ℤ/p²)², length 2; ℤ/p of length 1 ≠ 2; generator ↦ p ≡ 0 mod p | supplier §2.9(a) Free(ρ_t U, (B − t⁺)⁺, m), §2.10(f) X/Im_t free (t, m) for 0 ≤ t ≤ B | true; a + b ≤ B and equal lengths needed | none |
| 1.6 modes, notches (sample) | n = 4, band (1, 2), t = 1, i = 2, 0; twist(twist(sep, 3), −3) | t = 1/2, ord 2 = min(4, 2); t = 1/4, ord 1; sep | Rect/Notch.lean Stamp.notch (max i 1), notch_m, notch_full, notch_zero_mu; Rect/Mode.lean twist_add, Valid | true | none |
| 3.8 section page (sample) | (9) at m = 1; dimensions in (9) | logSize 1 = 0 forces x ≈ 0, dim V(x) = 0; unit·(res x + res y) = unit·res w | Rect/SectionPage.lean: 9 fields, vx_radix with three widths, 0 < m, =ₐ at sharp | true | none |
| 3.9 cold page (sample) | I a point; I empty with x = −1, unit 1 | rank = unit·min(res x, res μ_s); right side −1 against rank 0 without the width | Rect/ColdPage.lean: 13 fields; ev_pi_dim_mass with Small I, Legal s, Live, Apart, Width x | true | none |
| 3.10 flight page (sample) | integral permit, all 12 clauses; ℚ(i) at 2; p ∤ 4 | exponents shift m − shift m′ ≥ 0 in (7), (8), (10)–(12); diff(2) = 2·log 2/2 = 0.6931, bill 2·ord; bill 0 | Rect/FlightPage.lean: 12 fields, sepBill = 2·m·⌈d/l⌉₊; supplier diffLog = v_p(disc)·log p/n_K | true | none |
| 3.11 hot page (sample, C02) | twist(canon, e), load(e) moderate; cost 1 off the valid modes, unit 0 | range dim B·M − unit·res(fare·ν) ∈ [0, B·M]; clauses (21)–(23), 3.12(7) still hold | Rect/HotPage.lean: 23 fields; cost_twist_mass asks d.Mod (load e); M2 Def. 16.9, Thm. 16.10 p. 441 | true; Conventions bullet lacks the hypothesis | C02 |
| 3.12 tray page | m = unwind(p, j, canon), p = q and p ≠ q; T ⊇ Im_B(Y₂) | cost = c, dim tray = (3B/2)·M = dim Im_(B/2)(Y₂); dim T/Im_B(T) = B·M | Rect/TrayPage.lean: 14 fields and EdgePage; (3)–(5) for every m | true | none |
| 3.13 mask, price pages (sample) | booked(vert 1); menu {2, 3} | htB = logSize(bookingNum), equality; logSize ∈ [fw·log 6, fw·log 6 + log 6/n) | Rect/MaskPage.lean emit_MM, PricePage (Wide, Dyad, OkB); RB/Budget.lean booking_ht for every A | true | none |
| 3.14 digit page (sample) | (6) at b = a, b = a·p; (11) at x = s.t·log p | masses 0 and unit·res x; mass unit·res μ_s, dimension B·unit·res μ_s | Rect/DigitPage.lean: 13 fields; Width b in (10), (12), (13) | true | none |
| 3.15 lens page (sample) | bands (1, 2), (2, 4), t = 1, p = 2, k = 1 | ν_t = 1/4; dim = unit·res 0.1733; c₂μ = 0 ≤ 0.1733 ≤ 0.4805 = c₁μ | Rect/LensPage.lean: 12 fields; M2 Ex. 16.7 p. 439 node length; M1 Def. 4.13 p. 122 depth (t − w)·log p/(Pb) | true | none |
| 3.16(b) factories (headline) | count; unit 0, liner ⊥ | 9+13+12+23+14+1+1+13+12 = 98; all pages hold, dim V(1) = 0 ≠ res 1 | Rect/Pages.lean Factory (unit_eq, discount, price_page), dim_X, dim_v, free_V₂, free_Vy | true | none |
| 4.17 tails (sample) | i = 0; i ≥ ord(s) | Y(notch(s, 0)) of mass 0, tail = Y; notch = s, tail ⊥ | Rect/Tail.lean tailY_full, tailY_anti, fly_tailY; supplier design: dim U = 0 iff U = ⊥ | true | none |
| 4.18 gauge law | first difference, h = 1, 2; second difference | [[ξ − 1, 0], [0, 0]], x − 1 ∉ (x − 1)²; ξ² − 2ξ + 1 = (ξ − 1)² | Rect/Gauges.lean: U chosen before A, B, h, i; UniversalOrder over R : Type | true | none |
| 4.21(a), (b) tensor lifts (sample, headline) | ℚ at 3: 2, 5, 10, 3, 6, 1/3; 𝔽₃ at 3 | norms 1, 1, 1, 1/3, 1/3, 3 (no lift); no ring map, vacuous | 21-line proof of `IsTensorLiftAt.norm_le_one` elaborates; simp, simpa, aesop fail; Rect/TensorLift.lean same generators | true | none |
| 5.19 plus slots, air (sample) | band (1/bar, 2/bar), t = 1; onMiddle(⊥) | plus (bar ≤ bar², 2/bar ≤ 1), not live (bar > slotCap); ⊥ | RB/Raw.lean Extra, PlusPage (3 fields), AirPage (9 fields; aux_spec: 0 ≤ y ≤ x, 0 ≤ h ≤ bar) | true | none |
| 5.20(b), (c) wraps (sample, headline) | ℤ/p⁴, B = 2; ℤ/p³, B = 1; ℤ/p², B = 2, S = 0 | drip ℤ/p², free (2, 1); ℤ/p, free (1, 1); 0, not free (2, 1) | RB/Mount.lean Wrap, ker_slice, free_drip (length 2B), wrap_crop (0 ≤ B); route of (c) rechecked: Ker_t = Im_(B′−t) ≤ Im_B ≤ S | true; 2B ≤ B′ needed | none |

- Earlier review: no finding to repair; the head is unchanged, so its C01 and N01 are repeated, and C02 is new.
- Source locators: the files of the fifteen sampled sections read at 25d68c0 (Guards, Manifest, Fare, Lanes, Handling, Mode, Notch, SectionPage, ColdPage, FlightPage, HotPage, TrayPage, MaskPage, DigitPage, LensPage, Pages, Tail, TensorLift, Gauges, Raw, Mount, Budget), every named field present with the README's hypotheses; the 31 library files the README names hold no sorry, axiom or native_decide. Manuscripts: OAI26TSF pp. 436–441 read whole (§16.1, Defs. 16.1–16.4, 16.6, Ex. 16.7, Def. 16.8, §§16.1.5–16.1.6, Def. 16.9, Thm. 16.10); OAI26BSD §3.4.1 p. 50, Defs. 3.30–3.33 pp. 51–52, Thm. 3.34 and proof p. 53, Def. 3.35 p. 54, §3.4.4 p. 58, Def. 3.81 p. 104, Def. 4.13 p. 122, Thm. 4.14 p. 123; printed pages equal page positions.
- Library declarations at the pins: Mathlib `PadicComplex.isNonarchimedean` and `PadicComplexInt` (Mathlib/NumberTheory/Padics/Complex.lean), `Subring.mem_closure`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Nat.ceil_mono`, `Nat.ceil_natCast`, `Module.Basis.equivFun`, `Matrix.diagonal`, `Int.castRingHom` exist; `K ≃ₐ[ℚ] K` elaborates for every field through the division ring's ℚ-action. Tau Ceti has no tensor-lift, length-category or rolling-action carrier.
- Cross-roadmap citations: 139 *Needs:* items, in the table below; RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartIV and PressureLawsAndTaggedPacketsPartIII read at their open heads, the three HyperfiniteLengthCategories roadmaps at their board designs. The consumers RestrictionSpacesOfStationsPartIII, PartV and PartVI cite only section ids this README has.
- Automatic checks: all passed at this head. Dependency check rerun: "depcheck: 153 roadmaps, 794 edges, 0 problem(s)". Section check rerun: "sections: 0 finding(s)". Nothing outside the folder changes; `metadata.toml` has `core = true` under math.NT.
- Elaboration: `Suggested.lean` gives one warning, "declaration uses `sorry`"; the three types printed by `#check @` match README 4.21, every binder in the declaration's own signature. No `set_option`, no sorried data, specific imports.
- Filed text: 20 sections compared (with the scope, status, ownership, notation and "Why it matters" paragraphs of board issue 41561); departures: none. §6(a) and §18(a) are carried as citations of RestrictionSpacesOfStationsPartIV §0.23, which states them with the T1 fact; §3's citation of the comparison of coordinates follows it to RestrictionSpacesOfStations §§1.20–1.21. Beyond the filed text: 4.21 with its Lean statement, 4.18(d), 5.20(c), the Checks.
- Downstream use: the family headline (RestrictionSpacesOfStationsPartVI §1.4), 6 clauses: boat, fairness, hoist → RestrictionSpacesOfStationsPartVI §§1.1–1.3; sheets → 1.4(b); printing → 2.7(a); nine pages → 3.16(a); gauge law → 4.18(c) with 4.17; air and air page → 5.19(c). 4.21(a), 5 clauses: field, `K ≃ₐ[ℚ] K`, ring maps into `ℂ_[p]` → Mathlib; T_p(K) → `tensorLiftGenerators`; tensor lift → `IsTensorLiftAt`. 5.20(c), 5 clauses: length category → HyperfiniteLengthCategoriesPartIII §2.4; rolling action, free bar → RestrictionSpacesOfStations §§2.8, 2.9; wrap, drip → 5.20(a)–(b).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | stamps, slots, order, μ, ν, cells; (b) |
| 1.1 | RestrictionSpacesOfStations §1.7 | open head 6d21986 | yes | settings (c), fit (d), mat |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼, ≺, ≤ₐ, =ₐ (a) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales, of, v, moderate, tiny (b)–(d) |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.4 | board design | yes | mid (b) |
| 1.2 | RestrictionSpacesOfStations §1.1 | open head 6d21986 | yes | rowHt, logHouse; laws (a)–(b) |
| 1.2 | RestrictionSpacesOfStations §1.2 | open head 6d21986 | yes | clearing, commonPrice, rowPrice; (b)–(c) |
| 1.2 | RestrictionSpacesOfStations §1.5 | open head 6d21986 | yes | station fields, ★ sizes; log p > 0 (b) |
| 1.2 | RestrictionSpacesOfStations §1.7 | open head 6d21986 | yes | settings (c), fit (d), mat |
| 1.2 | HyperfiniteLengthCategories 2.5 | board design | by heading | heading matches the subject |
| 1.2 | HyperfiniteLengthCategories 3.7 | board design | by heading | heading matches the subject |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼, ≺, ≤ₐ, =ₐ (a) |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales, of, v, moderate, tiny (b)–(d) |
| 1.2 | PressureLawsAndTaggedPacketsPartIII Conventions | open head 2c122f3 | yes | Frobenius at v, Frob_v, diffLog |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §3.6 | open head 2c122f3 | yes | (a) Frobenius exists, K Galois |
| 1.3 | RestrictionSpacesOfStations §1.1 | open head 6d21986 | yes | rowHt, logHouse; laws (a)–(b) |
| 1.3 | RestrictionSpacesOfStations §1.4 | open head 6d21986 | yes | kits; bounds (a) |
| 1.3 | RestrictionSpacesOfStations §1.5 | open head 6d21986 | yes | station fields, ★ sizes; log p > 0 (b) |
| 1.3 | RestrictionSpacesOfStations §1.7 | open head 6d21986 | yes | settings (c), fit (d), mat |
| 1.3 | RestrictionSpacesOfStations §1.20 | open head 6d21986 | yes | row-sum size N |
| 1.3 | RestrictionSpacesOfStations §1.21 | open head 6d21986 | yes | coordinates against conjugates |
| 1.3 | HyperfiniteLengthCategories 2.5 | board design | by heading | heading matches the subject |
| 1.3 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales, of, v, moderate, tiny (b)–(d) |
| 1.4 | RestrictionSpacesOfStations §1.7 | open head 6d21986 | yes | settings (c), fit (d), mat |
| 1.4 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls; (c)–(e) |
| 1.4 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars; (a), criterion (d) |
| 1.4 | RestrictionSpacesOfStations §2.10 | open head 6d21986 | yes | quotients (d), (f) |
| 1.4 | RestrictionSpacesOfStations §5.17 | open head 6d21986 | yes | reduction data, gauges (a)–(b) |
| 1.4 | RestrictionSpacesOfStations §5.18 | open head 6d21986 | yes | red_p(0) = 0, monotone (a) |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales, of, v, moderate, tiny (b)–(d) |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res (a)–(b) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 1.2 | board design | by heading | heading matches the subject |
| 1.4 | HyperfiniteLengthCategoriesPartIII 2.4 | board design | by heading | heading matches the subject |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, dim, D (c), hull (d) |
| 1.4 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 1.5 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls; (c)–(e) |
| 1.5 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars; (a), criterion (d) |
| 1.5 | RestrictionSpacesOfStations §2.10 | open head 6d21986 | yes | quotients (d), (f) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; rank–nullity (c) |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | by heading | heading matches the subject |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 1.6 | RestrictionSpacesOfStationsPartIV §0.23 | open head b1f4b7f | yes | modes, T_p(K), lifts, units, orders; (a) |
| 1.6 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | stamps, slots, order, μ, ν, cells; (b) |
| 1.6 | RestrictionSpacesOfStations §1.7 | open head 6d21986 | yes | settings (c), fit (d), mat |
| 1.6 | HyperfiniteLengthCategories 2.5 | board design | by heading | heading matches the subject |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales, of, v, moderate, tiny (b)–(d) |
| 1.6 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res (a)–(b) |
| 2.7 | RestrictionSpacesOfStations §1.5 | open head 6d21986 | yes | station fields, ★ sizes; log p > 0 (b) |
| 2.7 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | stamps, slots, order, μ, ν, cells; (b) |
| 2.7 | RestrictionSpacesOfStations §3.11 | open head 6d21986 | yes | radial views on [a, b] (b) |
| 2.7 | HyperfiniteLengthCategories 3.6 | board design | by heading | heading matches the subject |
| 2.7 | HyperfiniteLengthCategories 4.9 | board design | by heading | heading matches the subject |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, dim, D (c), hull (d) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; rank–nullity (c) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 3.8 | RestrictionSpacesOfStations §5.17 | open head 6d21986 | yes | reduction data, gauges (a)–(b) |
| 3.8 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼, ≺, ≤ₐ, =ₐ (a) |
| 3.8 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res (a)–(b) |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.10 | board design | by heading | heading matches the subject |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; rank–nullity (c) |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | by heading | heading matches the subject |
| 3.8 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 3.9 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | stamps, slots, order, μ, ν, cells; (b) |
| 3.9 | RestrictionSpacesOfStations §3.11 | open head 6d21986 | yes | radial views on [a, b] (b) |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res (a)–(b) |
| 3.9 | HyperfiniteLengthCategoriesPartII 2.7 | board design | by heading | heading matches the subject |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | board design | by heading | heading matches the subject |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; rank–nullity (c) |
| 3.9 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | by heading | heading matches the subject |
| 3.9 | HyperfiniteLengthCategoriesPartIII 4.15 | board design | by heading | heading matches the subject |
| 3.10 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | stamps, slots, order, μ, ν, cells; (b) |
| 3.10 | PressureLawsAndTaggedPacketsPartIII Conventions | open head 2c122f3 | yes | Frobenius at v, Frob_v, diffLog |
| 3.11 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | stamps, slots, order, μ, ν, cells; (b) |
| 3.11 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls; (c)–(e) |
| 3.11 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars; (a), criterion (d) |
| 3.11 | RestrictionSpacesOfStations §3.11 | open head 6d21986 | yes | radial views on [a, b] (b) |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼, ≺, ≤ₐ, =ₐ (a) |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales, of, v, moderate, tiny (b)–(d) |
| 3.11 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res (a)–(b) |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; rank–nullity (c) |
| 3.11 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | by heading | heading matches the subject |
| 3.12 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | stamps, slots, order, μ, ν, cells; (b) |
| 3.12 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls; (c)–(e) |
| 3.12 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars; (a), criterion (d) |
| 3.12 | RestrictionSpacesOfStations §5.17 | open head 6d21986 | yes | reduction data, gauges (a)–(b) |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales, of, v, moderate, tiny (b)–(d) |
| 3.12 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res (a)–(b) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, dim, D (c), hull (d) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; rank–nullity (c) |
| 3.12 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 3.13 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | stamps, slots, order, μ, ν, cells; (b) |
| 3.13 | RestrictionSpacesOfStations §1.7 | open head 6d21986 | yes | settings (c), fit (d), mat |
| 3.13 | RestrictionSpacesOfStations §5.17 | open head 6d21986 | yes | reduction data, gauges (a)–(b) |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼, ≺, ≤ₐ, =ₐ (a) |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res (a)–(b) |
| 3.13 | HyperfiniteLengthCategoriesPartIII 2.6 | board design | by heading | heading matches the subject |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, dim, D (c), hull (d) |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.10 | board design | by heading | heading matches the subject |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; rank–nullity (c) |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 3.14 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | stamps, slots, order, μ, ν, cells; (b) |
| 3.14 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls; (c)–(e) |
| 3.14 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars; (a), criterion (d) |
| 3.14 | RestrictionSpacesOfStations §3.11 | open head 6d21986 | yes | radial views on [a, b] (b) |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼, ≺, ≤ₐ, =ₐ (a) |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales, of, v, moderate, tiny (b)–(d) |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res (a)–(b) |
| 3.14 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; rank–nullity (c) |
| 3.15 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | stamps, slots, order, μ, ν, cells; (b) |
| 3.15 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls; (c)–(e) |
| 3.15 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars; (a), criterion (d) |
| 3.15 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼, ≺, ≤ₐ, =ₐ (a) |
| 3.15 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res (a)–(b) |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; rank–nullity (c) |
| 3.15 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | by heading | heading matches the subject |
| 3.16 | RestrictionSpacesOfStations §5.17 | open head 6d21986 | yes | reduction data, gauges (a)–(b) |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.1 | board design | yes | ≼, ≺, ≤ₐ, =ₐ (a) |
| 3.16 | HyperfiniteLengthCategoriesPartII 1.2 | board design | yes | scales, of, v, moderate, tiny (b)–(d) |
| 3.16 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res (a)–(b) |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, dim, D (c), hull (d) |
| 4.17 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; rank–nullity (c) |
| 4.18 | RestrictionSpacesOfStationsPartIV §0.23 | open head b1f4b7f | yes | modes, T_p(K), lifts, units, orders; (a) |
| 4.18 | HyperfiniteLengthCategories 2.5 | board design | by heading | heading matches the subject |
| 4.18 | HyperfiniteLengthCategories 3.6 | board design | by heading | heading matches the subject |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; rank–nullity (c) |
| 4.18 | HyperfiniteLengthCategoriesPartIII 3.13 | board design | by heading | heading matches the subject |
| 4.21 | RestrictionSpacesOfStationsPartIV §0.23 | open head b1f4b7f | yes | modes, T_p(K), lifts, units, orders; (a) |
| 5.19 | RestrictionSpacesOfStations §1.6 | open head 6d21986 | yes | stamps, slots, order, μ, ν, cells; (b) |
| 5.19 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls; (c)–(e) |
| 5.19 | RestrictionSpacesOfStations §5.17 | open head 6d21986 | yes | reduction data, gauges (a)–(b) |
| 5.19 | HyperfiniteLengthCategoriesPartII 2.6 | board design | yes | R_G, val, res (a)–(b) |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.9 | board design | yes | objects, dim, D (c), hull (d) |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; rank–nullity (c) |
| 5.19 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |
| 5.20 | RestrictionSpacesOfStations §2.8 | open head 6d21986 | yes | rolls; (c)–(e) |
| 5.20 | RestrictionSpacesOfStations §2.9 | open head 6d21986 | yes | free bars; (a), criterion (d) |
| 5.20 | RestrictionSpacesOfStations §2.10 | open head 6d21986 | yes | quotients (d), (f) |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | board design | yes | maps, images, kernels; rank–nullity (c) |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.14 | board design | yes | subobjects as objects, quotients (a) |

Overlap check: read RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartV and GlobalAndLocalRegisters, with RestrictionSpacesOfStationsPartIV for its §0.23 (no roadmap on main is listed). Lattice modes, T_p(K), tensor lifts, tensor units and universal orders: owner RestrictionSpacesOfStationsPartIV §0.23, recalled here in 1.6(a) and 4.18(a); their integrality (4.21) is stated only here, and no other `Suggested.lean` declares tensor lifts. Printings, plates and the pages: owner this roadmap; the other parts cite them. The motor of GlobalAndLocalRegisters is another object. Nothing else shared.

Source independence: 21 passages (the 15 sampled sections' statements and 6 comparison paragraphs) compared with 3 sources, none shared beyond titles, formulas and declaration names; largest share OAI26lib, 37 of 73 locators; contents compared with OAI26lib's file tree and with OAI26TSF §16.1: independent (the library has no linear contents, and the sections follow the *Needs:* order, 2.7 after 1.4 and 1.6, 3.8–3.16 after 2.7, 4.17 after 3.11, 5.19 after 3.12 and 3.13).

Research link: Layers 1–5 state, in the library's form, the hypotheses on restriction spaces of OpenAI (2026), OAI26TSF §16.1 and OAI26BSD §3.4.1; the family's headline, which rests on them, is one step of that collection's proofs of finiteness of Ш and of rank equal to order of vanishing. Rests on the README's Summary and both manuscripts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests. §§1.1–5.20 restate openai/math at 25d68c0 (RankCircuits/Rectangle, EllipticRank/Rebase); 4.21 applies the ring property of ℂ_p's unit ball (Mathlib `PadicComplexInt`) to its tensor lifts. Field: number theory. No author or owner matches CBirkbeck.

## Not verifiable

- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII have no text on main or in a pull request; their 78 citations were read against the board designs, whose ids can still change, and 22 of them were matched by heading and subject only.
- The LICENSE file of openai/math was not opened; the licence is as the filed text gives it.

## Source issues

- none

## For the human reviewers

- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are board designs with no pull request. The README cites them 78 times without the section sign, so the dependency and section checks do not see these edges and nothing holds this pull request behind them.
- `IsTensorLiftAt` (`Suggested.lean`) has the statement of openai/math `TensorLift` (lean/OAI/NumberTheory/RankCircuits/Rectangle/TensorLift.lean), restated for every field under another name, with the generators as a set. The repository's licence was not opened.
