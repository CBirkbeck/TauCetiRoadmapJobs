# Review of RestrictionSpacesOfStationsPartV (pull request #9182 at 6bc38e1)
**Verdict:** accepted

**Summary.** Accepted: no finding. The head is the one the previous review read, so its one small correction and two format notes are not repaired and are kept below. A second full reading found no defect: the fifteen sampled sections agree with the collection's library at 25d68c0 in name, hypothesis and conclusion; every numerical Check recomputes; the 142 supplier citations of the *Needs:* lines each resolve to a section that states what is used; the filed text's 21 sections are carried; and the three statements of `Suggested.lean` are true, elaborate and do not close in one tactic. There are one small correction and three format notes, none blocking; one fact about suppliers without a pull request is left to the human reviewers.

## C01 — The description calls three suppliers of this roadmap consumers.

The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and RestrictionSpacesOfStationsPartII are cited on 65 *Needs:* items (1.1, 3.13 and 4.19 among them). They are suppliers that exist only as designs on the board, with no pull request, so the merge-order paragraph cannot list them, and a reader of the description does not learn that they must reach main first.

Text that would be right: "HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and RestrictionSpacesOfStationsPartII are suppliers too, cited by id on the *Needs:* lines; they have no pull request yet and must reach main before this roadmap." This remark was made on this head before and the description is unchanged.

## N01 — The *Needs:* ids of the three suppliers without a pull request carry no section sign.

`HyperfiniteLengthCategoriesPartII 1.2` and the like (65 items, announced in the Conventions, line 33) name the roadmap before every id, one id per item, and the section check reads no false edge from them (it reports no cycle between 1.1 and 1.2). When one of those roadmaps gains a pull request, add the `§` to its citations and drop it from that Conventions sentence.

## N02 — The letter d has four uses, and the Conventions' list of overloaded letters omits it.

d is the scale of RestrictionSpacesOfStationsPartII §1.1 (F5, 3.13), a pulse (1.5, 2.7, 3.12–3.15, 4.19), the second index of a crate C(k, d) (1.1, 3.15(a)) and a moderate real in 1.4(c) and 3.12(b). The list at line 47 names R, J, h and T only. Adding d there, or renaming the real of 1.4(c) and 3.12(b), would help.

## N03 — "Hyperfinite" is never tied to the supplier's word for it.

The README says hyperfinite nine times (lanes, the menu, the type I of 1.6); HyperfiniteLengthCategories §3.6 calls these types internally finite. One clause in the Conventions ("hyperfinite: internally finite in the sense of HyperfiniteLengthCategories §3.6") would let a reader find the definition.

## Verified sound

Previous review at this head: C01 not repaired (description unchanged); N01 and N02 not repaired (README unchanged). It had no finding.

| statement | instances tried | README side | other side (source, library, supplier) | result | change |
| --- | --- | --- | --- | --- | --- |
| 0.22(a) `weightedLength_add` (headline) | ℤ, 0 ≤ 2ℤ ≤ ℤ unlinked; linked chain; C empty; negative w | log 0 + log 2 = 0.693147 ≠ 0; linked: [Z:X] = [Z:Y]·[Y:X] ≥ 1; empty: 0 + 0 = 0 | Volume.lean `vol_add` (Link X Z, X ≤ Y, Y ≤ Z); `AddSubgroup.relIndex_mul_relIndex` at pin | true; linking needed | none |
| 0.22(c) `weightedLength_le_of_commensurable` (headline) | W = 4ℤ ≤ X = 2ℤ, Y = Z = ℤ, w = ±1 | w = 1: 0.693147 ≤ 1.386294; w = −1: −0.693147 > −1.386294 | [Y:X∩Y] ≤ [Y:W∩Y] ≤ [Z:W∩Z], the last finite; `Link.mono` | true for w ≥ 0 only | none |
| 0.22(d) | (4ℤ, 2ℤ, 3ℤ); (4ℤ, ℤ, 2ℤ) | [6ℤ:12ℤ] = 2 = [2ℤ:4ℤ]; log 2 vs log 4 = 1.386294 | `vol_trim` with E = earth; Y ∩ E → Y/X onto because Y ≤ X + E | true; Y ≤ X + E needed | none |
| 0.22(f) `weightedDebt_add` (headline) | 2ℤ, 3ℤ, 5ℤ; V = X + Y + Z | log(2/3) + log(3/5) = log(2/5) = −0.916291 | Debt.lean `debt_add` (Link K L, Link L M); debt = vol(X, V) − vol(Y, V) | true | none |
| 0.23 telescoping | δ = log 2/10, (1.05, 1.9); α = β = pt(3); α = β = 1.3 | 0.593064 − 0.554518 = 0.038546 ∈ [0, 0.138629]; −1/x: 0.426065 − 0.397146 = 0.028919 ≤ 0.136711; z_α = 4, z_β = 2 resp. 3 | Clip.lean `clip`: rate for z with I.a ≤ pt(z+1), bound 2e | true | none |
| 1.1 atlases | p = 2, N = 10, 3, 2; μ = 1/100, b_i = 3/2; h = −1; n = 0 | err 0.071773; bound 2.2127; 0.259921 ≤ 0.367879 < 0.414214; depths 150, 151, 0 | Atlas.lean: k = ⌈b²n/log p⌉, beat = depth(b/4·n), D = (k, 8·beat), `fits` 2bn; Depth.lean `ceilDepth_over` needs 0 ≤ x | true | none |
| 1.3 measure, clipping, fogs | p = 2, N = 10; N = 1, band (0.9, 9.5); Fog(3, 3.8); two layers of one cell | M = 0.717735 ∈ [0.693147, 0.742897]; 1.663505 > 1.386294; cells 6–8, 0.236389 ≤ 0.358867, 0.215320 ≤ 0.253355 | Measure.lean `mass_est`; Fog.lean `fog_sep` (0 < x ≤ y, r ≤ x·p), `fog_prefix` (slim band) | true; β ≤ p·α needed | none |
| 1.6(h) floor (headline) | I = L; twin; chain 0 ≤ C(1, 1) ≤ O | density = multiple·(K_p/n)·(8·beat·tick/(freq·n)); vol ≈ log p·multiple·(bar²/log p)·2·bar = 2·bar³ at I = L | Volume.lean `vol_le`, `mod_vol`; Part IV §2.9(b) index q^(k·d·n_K) | true | none |
| 2.7 rods and pens | r = U on lat(X_j), U²·lat(X_j); O; r(x₁, x₂) = x₁ + x₂ | both sides (1/a − 1/b)·μ_c/area; [O:UO] ≥ q^(e·n) for every e; r_*(X ⊓ X′) = 0 ≠ O | Rod.lean `adjoint`, `send_sup`, `pull_inf`, `Rod.vol` | true | none |
| 2.8 winds | p^(−1)·O^L; ℓ ≠ p; M = (1/p) | strictly larger; κ(ℓ) a unit of T; O ↦ p^(−1)·O | Wind.lean `le_left`, `pull`, `vol`; Gust.lean `ballast_le_nat` (ℕˢ only); Nib.lean `nib_le` (integral M) | true | none |
| 2.9 walls, digits, bows | W(j, 6) at a chip; bows (1.05, 1.9), (1.9, 3.8); bar = 1 | U^(4β)p^jO, U^(8β)O absorbed; cells 1–8 in both fogs, 3.8 > 2.1; bar + 1 = 2 > 1 = bar² | Box.lean `wall_cross`, `cross_6` (j ≤ countMaster); BowGrid.lean `bow_sep`; Digits.lean `bound` | true; b′ ≤ a·p and bar ≥ 2 needed | none |
| 3.10 rooms, berths | bands (3, 3.8), (0.55, 0.9) at p = 2 | pitches 3.249010, 3.482202, 3.732132; cells 2–7 at lap −1, pitches 0.615572–0.870551 | Room.lean `slot_lap`, `freq_lit` (s.b ≤ b), `Lit.pitch` (live); Berth.lean `berth_pad`, `berth_twist` | true | none |
| 3.11 clearing exponents (headline) | ℚ(i) at 2; ℚ(√−3) at 3; unramified p | diff = 0.693147, cl = 1, b_full = 3m, 9 at m = 3; ⌈0.5⌉ = 1; sepBill = 0 | Clear.lean `fullBill` = sepBill + ratioBill, `berth_low`, `berth_high`; Part IV §§3.13(c), 3.14(b) | true | none |
| 3.12 gaps, altitude, volumes | band (3, 3.8); m = 1; the three Δ recomputed from the steps | ∫alt = 0.061934 vs 0.070175, difference 0.008242 ≤ 0.047849; Δ = d·μ·m/(b_i·n²) etc. | Totals.lean `delta_gust`, `delta_ballast`, `delta_sep`; Altitude.lean `altitude_clip`; Fares.lean | true | none |
| 3.13(d) depth (headline) | band (1, 2), t = 1, e = n; e = 1; sign of the twist | ν = 1/2; dep(canon.twist n) = −res(log p/2), −0.346574 at p = 2; fare(p, 1)·ν tiny | Keel.lean `wharf_twist` (valid a, load(e) moderate at d): wharf(a.twist e) = wharf a − res(fare·ν) | true; sign as stated | none |
| 3.14 exchange | p = 3, j = 1, m = 2, n = 10; ratio mode; x = −1 | score = 2·log 3/10 = 0.219722 for every b_i, μ; tax 0; p^(−1)·lat ⊄ lat | Score.lean `score_tempo`; Exchange.lean `balance`, `ballast_vs_gust`, `gust_vs_ballast`; Slack.lean | true | none |
| 3.15 grids | k = 0 or d = 0; m = 2, k = 1, d = e_j; m = k = 1 | crate O; X_j² ∈ (p, U^(e_j)); only d = 0 | Grid.lean `crate_cover` (e_j·k + d ≤ e_j·m), `rim_grid`, `stock_grid` | true | none |
| 3.16 notes, taxes, visas | twist by e of either sign; a′ = a.twist 1 with A = 1 | p^(−e)·p^e = 1 OkLocal; \|v(1/p)\| = p > 1, Tax fails | Tax.lean `tax_twist`, `tax_ok` (shift b ≤ shift a); Visa.lean `visa_sep`, `visa_ratio`, `Visa.mono` | true | none |
| 4.17 lens matches | bands (1.05, 1.9), (2.1, 3.8) at p = 2; s with itself | both light cells 1–8, laps 0 and 1; a clean non-unit does not fork itself | Match.lean `LensMatch` (small, tall, pos, pair), `step`; Twin.lean `joint_eq`, `joint_mono` | true | none |
| 4.19(d), (e) node (headline) | p = 3, k = 1, bands (1, 2), (3, 6); t.t·n = 5, p^k = 2 | ν_t = t.t/6; node ≈ 0.183102·s.t·t.t; j = ⌈5/2⌉ = 3, 5 ≤ 6 | Lens/Measure.lean `vol_joint_exact`, `vol_joint`; Columns.lean `slab_count`; TSF Ex. 16.7 (p. 439) gives tt′p^(−d)·log p·∫ dlog s/s | true | none |

- Source locators checked against the text: the Locators of the 15 sampled sections and of 1.5 and 4.18 read, declaration by declaration, in 38 cached files of openai/math at 25d68c0; all 50 files the Locators name are present there, with 0 `sorry`, 0 axioms and 0 `native_decide`; manuscripts: OAI26TSF Defs. 16.5, 16.6, Ex. 16.7 (p. 439), Def. 16.9, Thm. 16.10 (p. 441), §16.1 (p. 436); OAI26BSD Def. 3.33 (p. 52), Thm. 3.34 (p. 53), Def. 3.81 (pp. 104–105); page markers equal the running heads.
- Library declarations opened at the pin: 19 Mathlib names by `#check` (the ten `AddSubgroup.relIndex*` lemmas, `AddSubgroup.Commensurable` = finite relative index both ways, `Commensurable.equivalence`, `NumberField.Embeddings.card`, `PadicComplex.isAlgClosed`, `IsLocalization.linearMap_compatibleSMul`, `Finset.sum_range_sub`, `sup_inf_assoc_of_le`, `Submodule.gc_map_comap`, the two real bounds, `Nat.ceil_lt_add_one`); `TauCeti.Prism` and `TauCeti.MapFiber.Atlas` exist and are other objects.
- Cross-roadmap citations: 142 *Needs:* items resolved (table below) against five open heads and three board designs; PressureLawsAndTaggedPacketsPartIV §3.7 (prose only) names meshes and panes in steps 1–2 of its route and its scope says they are not stated there.
- Automatic checks: all passed. Dependency check rerun: "depcheck: 147 roadmaps, 766 edges, 0 problem(s)". Section check rerun: "sections: 0 finding(s)". Nothing changes outside the folder. The three citations found nowhere by the citation tool are the board-design suppliers.
- Elaboration: `lake env lean` on `Suggested.lean` gives three warnings, each "declaration uses `sorry`". One-tactic probe on a scratch copy: `rfl`, `simp` with the definitions unfolded, `Finset.sum_add_distrib`, `Finset.sum_le_sum`, `ring` and `linarith` close none of the three theorems. The five elaborated types match 0.22; every binder is explicit and there are no section variables.
- Filed text: 21 sections compared (with the Scope, the statuses, "Owned elsewhere", the Conventions and "Why it matters"); departures: none. Ids follow the suppliers' present numbering; the filed citation of PressureLawsAndTaggedPacketsPartIV for meshes and panes is carried by defining them in 1.1 with a prose pointer, since that roadmap states neither.
- Downstream use: 3.16(c) permits (the permit of RestrictionSpacesOfStationsPartVI), 6 clauses: permit type → RestrictionSpacesOfStationsPartII §2.7; Tax, vertical, OkLocal → RestrictionSpacesOfStationsPartII §1.2 and RestrictionSpacesOfStationsPartIII §1.2(a); Note, poem → RestrictionSpacesOfStationsPartIV §4.17 through 3.16(a); berths → 3.10; internal predicate → HyperfiniteLengthCategories §2.5; clearing visas → 3.11. Not statable in Lean: every carrier lives in a roadmap not on main.
- Downstream use: 3.13(d) depth (the cost of RestrictionSpacesOfStationsPartVI), 7 clauses: slot → RestrictionSpacesOfStations §1.6; menu, live → RestrictionSpacesOfStations §1.7 and RestrictionSpacesOfStationsPartII §1.1; mode, valid, twist → RestrictionSpacesOfStationsPartII §1.6; drag → 3.10, 3.12, 1.6; stow, buoy → 3.13(b) with HyperfiniteLengthCategoriesPartII §1.4(b); res, val → HyperfiniteLengthCategoriesPartII §2.6; legality → HyperfiniteLengthCategories §4.10. Downstream use: 1.6(h) floor volume, 6 clauses: menu, bar → RestrictionSpacesOfStations §1.7; hyperfinite I, # → HyperfiniteLengthCategories §3.6; Fl, O^I → 1.2 with RestrictionSpacesOfStationsPartIV §§1.1, 2.9; cloud → 1.3, 1.4; vol → 1.6; ≈ → HyperfiniteLengthCategoriesPartII §§1.1–1.2.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | open head: prisms at (v, J), e_j·μ = p^(−j)·log p, Ξ_j = p·a − u^(e_j)·b, PrismAPI with clause fine |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | open head: frames are the apartments of a scene |
| 1.1 | RestrictionSpacesOfStations §1.5 | yes | yes | open head: Galois station fields, embeddings at p; (b) 1/2 ≤ log p |
| 1.1 | RestrictionSpacesOfStations §1.7 | yes | yes | open head: (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n, menu; (d) area = dg·#L·n² |
| 1.1 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OK, OkLocal, fare, load; (d) step |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes | yes | board design: internal types |
| 1.1 | HyperfiniteLengthCategories 2.5 | yes | yes | board design: transfer and the quotation ★ |
| 1.1 | HyperfiniteLengthCategories 3.7 | yes | yes | board design: ℝˢ, ℕˢ, ℤˢ with ★ of exp, log, ⌈·⌉ |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, their order; (d) moderate and tiny |
| 1.2 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | open head: ind, len, gap, lanes; (a)–(d), len of lanes = #Λ·len |
| 1.2 | RestrictionSpacesOfStationsPartIV §1.4 | yes | yes | open head: F, κ, lattices; (b) ι(t)·L ⊆ L; (c) steps of units |
| 1.2 | RestrictionSpacesOfStationsPartIV §2.6 | yes | yes | open head: O, lat(x), cut(x, y); (b)–(c) |
| 1.2 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | open head: crates; (a) ⊆ O; (b) index q^(k·d·n_K); (c) |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes | yes | board design: transfer and the quotation ★ |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes | board design: (a)–(b) finite-support and internal measures, E_μ, mass |
| 1.3 | PressureLawsAndTaggedPackets (Conventions) | yes | yes | open head: a band is (a, b) with 0 < a < b |
| 1.4 | RestrictionSpacesOfStations §1.5 | yes | yes | open head: Galois station fields, embeddings at p; (b) 1/2 ≤ log p |
| 1.4 | RestrictionSpacesOfStations §1.7 | yes | yes | open head: (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n, menu; (d) area = dg·#L·n² |
| 1.4 | HyperfiniteLengthCategories 2.5 | yes | yes | board design: transfer and the quotation ★ |
| 1.4 | HyperfiniteLengthCategories 3.6 | yes | yes | board design: internal maps, internally finite types, |·|ₕ |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | board design: (b) laws of ≼, ≺, ≤ₐ, =ₐ |
| 1.4 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, their order; (d) moderate and tiny |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.10 | yes | yes | board design: (a)–(b) finite-support and internal measures, E_μ, mass |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.11 | yes | yes | board design: (b) bounds of ∫ for slim measures |
| 1.5 | RestrictionSpacesOfStations §1.7 | yes | yes | open head: (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n, menu; (d) area = dg·#L·n² |
| 1.5 | HyperfiniteLengthCategories 2.5 | yes | yes | board design: transfer and the quotation ★ |
| 1.5 | HyperfiniteLengthCategories 3.6 | yes | yes | board design: internal maps, internally finite types, |·|ₕ |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | board design: (b) laws of ≼, ≺, ≤ₐ, =ₐ |
| 1.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, their order; (d) moderate and tiny |
| 1.5 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | board design: R_G, val; (b) res, x =ₐ val res x |
| 1.6 | RestrictionSpacesOfStations §1.5 | yes | yes | open head: Galois station fields, embeddings at p; (b) 1/2 ≤ log p |
| 1.6 | RestrictionSpacesOfStations §1.7 | yes | yes | open head: (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n, menu; (d) area = dg·#L·n² |
| 1.6 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | open head: ind, len, gap, lanes; (a)–(d), len of lanes = #Λ·len |
| 1.6 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | open head: crates; (a) ⊆ O; (b) index q^(k·d·n_K); (c) |
| 1.6 | HyperfiniteLengthCategories 3.6 | yes | yes | board design: internal maps, internally finite types, |·|ₕ |
| 1.6 | HyperfiniteLengthCategories 4.10 | yes | yes | board design: legality on internal types |
| 1.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, their order; (d) moderate and tiny |
| 2.7 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | open head: crates; (a) ⊆ O; (b) index q^(k·d·n_K); (c) |
| 2.7 | RestrictionSpacesOfStationsPartIV §4.16 | yes | yes | open head: cabins, power lattices; (a)–(d), steps m·n_K·μ and m·n_K·p^(−j)·log p |
| 2.7 | HyperfiniteLengthCategories 2.5 | yes | yes | board design: transfer and the quotation ★ |
| 2.8 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OK, OkLocal, fare, load; (d) step |
| 2.8 | RestrictionSpacesOfStationsPartIV §1.4 | yes | yes | open head: F, κ, lattices; (b) ι(t)·L ⊆ L; (c) steps of units |
| 2.8 | RestrictionSpacesOfStationsPartIV §4.15 | yes | yes | open head: (a) lanes; (b) matrix maps; (c) masts, M(p, e) = p^e |
| 2.9 | RestrictionSpacesOfStations §1.5 | yes | yes | open head: Galois station fields, embeddings at p; (b) 1/2 ≤ log p |
| 2.9 | RestrictionSpacesOfStations §1.7 | yes | yes | open head: (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n, menu; (d) area = dg·#L·n² |
| 2.9 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes | board design: scale d, live slots, slotCap, widths; (b)–(c) |
| 2.9 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OK, OkLocal, fare, load; (d) step |
| 2.9 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | open head: crates; (a) ⊆ O; (b) index q^(k·d·n_K); (c) |
| 2.9 | RestrictionSpacesOfStationsPartIV §4.15 | yes | yes | open head: (a) lanes; (b) matrix maps; (c) masts, M(p, e) = p^e |
| 2.9 | HyperfiniteLengthCategories 3.6 | yes | yes | board design: internal maps, internally finite types, |·|ₕ |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, their order; (d) moderate and tiny |
| 3.10 | RestrictionSpacesOfStations §1.6 | yes | yes | open head: stamps, slots, b ≤ 2a, m(n) = ⌈nt⌉, μ, ν, the order ≤ |
| 3.10 | RestrictionSpacesOfStations §1.7 | yes | yes | open head: (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n, menu; (d) area = dg·#L·n² |
| 3.10 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes | board design: scale d, live slots, slotCap, widths; (b)–(c) |
| 3.10 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twist, flag, valid; (c) notches of order min(ord, max(i, 1)) |
| 3.10 | RestrictionSpacesOfStationsPartIV §4.15 | yes | yes | open head: (a) lanes; (b) matrix maps; (c) masts, M(p, e) = p^e |
| 3.10 | RestrictionSpacesOfStationsPartIV §4.16 | yes | yes | open head: cabins, power lattices; (a)–(d), steps m·n_K·μ and m·n_K·p^(−j)·log p |
| 3.10 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, their order; (d) moderate and tiny |
| 3.11 | RestrictionSpacesOfStations §1.6 | yes | yes | open head: stamps, slots, b ≤ 2a, m(n) = ⌈nt⌉, μ, ν, the order ≤ |
| 3.11 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OK, OkLocal, fare, load; (d) step |
| 3.11 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twist, flag, valid; (c) notches of order min(ord, max(i, 1)) |
| 3.11 | RestrictionSpacesOfStationsPartII 3.10 | yes | yes | board design: coherent families, sepBill, ratioBill |
| 3.11 | RestrictionSpacesOfStationsPartIV §3.13 | yes | yes | open head: (c) p^(2m·cl)·sep ⊆ lat; (d) index; (e) gap of separation, K Galois |
| 3.11 | RestrictionSpacesOfStationsPartIV §3.14 | yes | yes | open head: (a) clearing of p^a·U^b; (b) p^m·ratio ⊆ sep, invariance |
| 3.12 | RestrictionSpacesOfStations §1.5 | yes | yes | open head: Galois station fields, embeddings at p; (b) 1/2 ≤ log p |
| 3.12 | RestrictionSpacesOfStations §1.6 | yes | yes | open head: stamps, slots, b ≤ 2a, m(n) = ⌈nt⌉, μ, ν, the order ≤ |
| 3.12 | RestrictionSpacesOfStations §1.7 | yes | yes | open head: (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n, menu; (d) area = dg·#L·n² |
| 3.12 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes | board design: scale d, live slots, slotCap, widths; (b)–(c) |
| 3.12 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OK, OkLocal, fare, load; (d) step |
| 3.12 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twist, flag, valid; (c) notches of order min(ord, max(i, 1)) |
| 3.12 | RestrictionSpacesOfStationsPartIII §1.2 | yes | yes | open head: (a) OK gives OkLocal(vertical), scalars central; (d) 0 ≤ diff(p) ≤ rd, moderate at u |
| 3.12 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | open head: ind, len, gap, lanes; (a)–(d), len of lanes = #Λ·len |
| 3.12 | RestrictionSpacesOfStationsPartIV §1.4 | yes | yes | open head: F, κ, lattices; (b) ι(t)·L ⊆ L; (c) steps of units |
| 3.12 | RestrictionSpacesOfStationsPartIV §3.13 | yes | yes | open head: (c) p^(2m·cl)·sep ⊆ lat; (d) index; (e) gap of separation, K Galois |
| 3.12 | RestrictionSpacesOfStationsPartIV §4.16 | yes | yes | open head: cabins, power lattices; (a)–(d), steps m·n_K·μ and m·n_K·p^(−j)·log p |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, their order; (d) moderate and tiny |
| 3.13 | RestrictionSpacesOfStations §1.5 | yes | yes | open head: Galois station fields, embeddings at p; (b) 1/2 ≤ log p |
| 3.13 | RestrictionSpacesOfStations §1.7 | yes | yes | open head: (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n, menu; (d) area = dg·#L·n² |
| 3.13 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes | board design: scale d, live slots, slotCap, widths; (b)–(c) |
| 3.13 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OK, OkLocal, fare, load; (d) step |
| 3.13 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twist, flag, valid; (c) notches of order min(ord, max(i, 1)) |
| 3.13 | RestrictionSpacesOfStationsPartII 3.10 | yes | yes | board design: coherent families, sepBill, ratioBill |
| 3.13 | RestrictionSpacesOfStationsPartIII §1.2 | yes | yes | open head: (a) OK gives OkLocal(vertical), scalars central; (d) 0 ≤ diff(p) ≤ rd, moderate at u |
| 3.13 | RestrictionSpacesOfStationsPartIII §1.6 | yes | yes | open head: (d) fare(p, sepBill) ≤ 2(s.t + 1/n)(diff + log p), for station parameters |
| 3.13 | RestrictionSpacesOfStationsPartIV §1.1 | yes | yes | open head: ind, len, gap, lanes; (a)–(d), len of lanes = #Λ·len |
| 3.13 | HyperfiniteLengthCategories 4.10 | yes | yes | board design: legality on internal types |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, their order; (d) moderate and tiny |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.4 | yes | yes | board design: (b) mid(G, G′) strictly between |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | board design: R_G, val; (b) res, x =ₐ val res x |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | open head: prisms at (v, J), e_j·μ = p^(−j)·log p, Ξ_j = p·a − u^(e_j)·b, PrismAPI with clause fine |
| 3.14 | RestrictionSpacesOfStations §1.5 | yes | yes | open head: Galois station fields, embeddings at p; (b) 1/2 ≤ log p |
| 3.14 | RestrictionSpacesOfStations §1.7 | yes | yes | open head: (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n, menu; (d) area = dg·#L·n² |
| 3.14 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes | board design: scale d, live slots, slotCap, widths; (b)–(c) |
| 3.14 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OK, OkLocal, fare, load; (d) step |
| 3.14 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twist, flag, valid; (c) notches of order min(ord, max(i, 1)) |
| 3.14 | RestrictionSpacesOfStationsPartIII §1.2 | yes | yes | open head: (a) OK gives OkLocal(vertical), scalars central; (d) 0 ≤ diff(p) ≤ rd, moderate at u |
| 3.14 | RestrictionSpacesOfStationsPartIV §3.14 | yes | yes | open head: (a) clearing of p^a·U^b; (b) p^m·ratio ⊆ sep, invariance |
| 3.14 | RestrictionSpacesOfStationsPartIV §4.16 | yes | yes | open head: cabins, power lattices; (a)–(d), steps m·n_K·μ and m·n_K·p^(−j)·log p |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | board design: (b) laws of ≼, ≺, ≤ₐ, =ₐ |
| 3.14 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | board design: scales, their order; (d) moderate and tiny |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | open head: prisms at (v, J), e_j·μ = p^(−j)·log p, Ξ_j = p·a − u^(e_j)·b, PrismAPI with clause fine |
| 3.15 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OK, OkLocal, fare, load; (d) step |
| 3.15 | RestrictionSpacesOfStationsPartIV §1.2 | yes | yes | open head: counts N(x, y), (b)–(c) |
| 3.15 | RestrictionSpacesOfStationsPartIV §1.3 | yes | yes | open head: (b) X_j ∈ (π, U^(e_j)); (d) e_j = p^n·e_(j+n); (e) |
| 3.15 | RestrictionSpacesOfStationsPartIV §1.5 | yes | yes | open head: clean elements, I(x); (b)–(d) |
| 3.15 | RestrictionSpacesOfStationsPartIV §2.9 | yes | yes | open head: crates; (a) ⊆ O; (b) index q^(k·d·n_K); (c) |
| 3.15 | RestrictionSpacesOfStationsPartIV §4.16 | yes | yes | open head: cabins, power lattices; (a)–(d), steps m·n_K·μ and m·n_K·p^(−j)·log p |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | open head: prisms at (v, J), e_j·μ = p^(−j)·log p, Ξ_j = p·a − u^(e_j)·b, PrismAPI with clause fine |
| 3.16 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OK, OkLocal, fare, load; (d) step |
| 3.16 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twist, flag, valid; (c) notches of order min(ord, max(i, 1)) |
| 3.16 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes | board design: the type of permit; Pairing(s, t, p, k) |
| 3.16 | RestrictionSpacesOfStationsPartII 3.10 | yes | yes | board design: coherent families, sepBill, ratioBill |
| 3.16 | RestrictionSpacesOfStationsPartIII §1.2 | yes | yes | open head: (a) OK gives OkLocal(vertical), scalars central; (d) 0 ≤ diff(p) ≤ rd, moderate at u |
| 3.16 | RestrictionSpacesOfStationsPartIV §4.17 | yes | yes | open head: realisations and portraits; (a)–(e) |
| 3.16 | HyperfiniteLengthCategories 2.5 | yes | yes | board design: transfer and the quotation ★ |
| 4.17 | RestrictionSpacesOfStations §1.6 | yes | yes | open head: stamps, slots, b ≤ 2a, m(n) = ⌈nt⌉, μ, ν, the order ≤ |
| 4.17 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes | board design: the type of permit; Pairing(s, t, p, k) |
| 4.17 | RestrictionSpacesOfStationsPartIV §1.5 | yes | yes | open head: clean elements, I(x); (b)–(d) |
| 4.17 | RestrictionSpacesOfStationsPartIV §2.6 | yes | yes | open head: O, lat(x), cut(x, y); (b)–(c) |
| 4.17 | RestrictionSpacesOfStationsPartIV §2.7 | yes | yes | open head: forks, focus ≡ 1 mod x, ≡ 0 mod y; (c) distinct shifts fork |
| 4.17 | RestrictionSpacesOfStationsPartIV §2.8 | yes | yes | open head: lat(x) ∩ lat(y) ⊇ lat(xy); (a) the cut through the focus |
| 4.17 | RestrictionSpacesOfStationsPartIV §5.18 | yes | yes | open head: lock, slit, polar; (a), (b), the five clauses of (c) |
| 4.18 | RestrictionSpacesOfStationsPartIV §1.2 | yes | yes | open head: counts N(x, y), (b)–(c) |
| 4.18 | RestrictionSpacesOfStationsPartIV §1.3 | yes | yes | open head: (b) X_j ∈ (π, U^(e_j)); (d) e_j = p^n·e_(j+n); (e) |
| 4.18 | RestrictionSpacesOfStationsPartIV §2.7 | yes | yes | open head: forks, focus ≡ 1 mod x, ≡ 0 mod y; (c) distinct shifts fork |
| 4.18 | RestrictionSpacesOfStationsPartIV §2.8 | yes | yes | open head: lat(x) ∩ lat(y) ⊇ lat(xy); (a) the cut through the focus |
| 4.18 | RestrictionSpacesOfStationsPartIV §5.18 | yes | yes | open head: lock, slit, polar; (a), (b), the five clauses of (c) |
| 4.19 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | open head: prisms at (v, J), e_j·μ = p^(−j)·log p, Ξ_j = p·a − u^(e_j)·b, PrismAPI with clause fine |
| 4.19 | RestrictionSpacesOfStations §1.5 | yes | yes | open head: Galois station fields, embeddings at p; (b) 1/2 ≤ log p |
| 4.19 | RestrictionSpacesOfStations §1.7 | yes | yes | open head: (c) u < r < h < G ≤ sharp, n > 0, T⁴ ≺ n, menu; (d) area = dg·#L·n² |
| 4.19 | RestrictionSpacesOfStationsPartII 1.1 | yes | yes | board design: scale d, live slots, slotCap, widths; (b)–(c) |
| 4.19 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OK, OkLocal, fare, load; (d) step |
| 4.19 | RestrictionSpacesOfStationsPartII 2.7 | yes | yes | board design: the type of permit; Pairing(s, t, p, k) |
| 4.19 | RestrictionSpacesOfStationsPartIV §1.3 | yes | yes | open head: (b) X_j ∈ (π, U^(e_j)); (d) e_j = p^n·e_(j+n); (e) |
| 4.19 | RestrictionSpacesOfStationsPartIV §5.18 | yes | yes | open head: lock, slit, polar; (a), (b), the five clauses of (c) |
| 4.19 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | board design: (b) laws of ≼, ≺, ≤ₐ, =ₐ |
| 4.19 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | board design: R_G, val; (b) res, x =ₐ val res x |
| 4.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | open head: prisms at (v, J), e_j·μ = p^(−j)·log p, Ξ_j = p·a − u^(e_j)·b, PrismAPI with clause fine |
| 4.20 | RestrictionSpacesOfStationsPartII 1.2 | yes | yes | board design: mat, local families, OK, OkLocal, fare, load; (d) step |
| 4.20 | RestrictionSpacesOfStationsPartII 1.6 | yes | yes | board design: modes, twist, flag, valid; (c) notches of order min(ord, max(i, 1)) |
| 4.20 | RestrictionSpacesOfStationsPartII 4.18 | yes | yes | board design: tensor units, UniversalOrder and HasOrder, spin |
| 4.20 | RestrictionSpacesOfStationsPartIV §5.21 | yes | yes | open head: trim matrix, whirl, springs; (a)–(c) |

Overlap check: read RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStationsPartIV, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStations and SamplingFromExpandingNets (the lists of roadmaps on main and by results are empty). Shared objects: lengths and gaps of one module, owner RestrictionSpacesOfStationsPartIV §1.1, of which 0.22 is the weighted form over finite families and says so; lattice modes, pairings and tensor units, owner RestrictionSpacesOfStationsPartII, cited; RestrictionSpacesOfStationsPartVI leaves chips, lands, volumes, berths, visas and joint lattices to this roadmap and cites only ids that exist here; the "land", "pulse" and "plays" of SamplingFromExpandingNets are other objects under the same words. Searches of the open roadmaps for weighted lengths, geometric meshes, clearing exponents, lens matches, the polar selector and the trim pen find no second owner.

Source independence: 22 passages compared with 3 sources (15 sampled statements beside their library declarations, 7 Provenance lines beside the manuscripts), none shared beyond formulas and runs of at most 4 words; largest share OAI26lib, 22 of 29 locator groups; contents compared with OAI26lib's folders (Engine, Deck, Dock, Lens, Compass, Probe): independent, since Layer 1 draws on Engine, Deck, Dock and Probe, Layer 2 on Engine and Deck, and the layer order is forced by the *Needs:* lines (1.6 needs 1.1–1.5; 2.7–2.9 need Layer 1; 3.10 needs 2.7–2.9; 4.17 needs 3.10).

Research link: Layers 1–4 are the lattice form of the local length, power lattices, depths and node of OpenAI (2026), OAI26TSF Defs. 16.5–16.9 and Thm. 16.10 and OAI26BSD Defs. 3.33, 3.81 and Thm. 3.34, used toward finiteness of Ш and rank equal to order of vanishing; rests on the README's Summary and Provenance and on both manuscripts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests: every section restates declarations of openai/math at 25d68c0 (RankCircuits/Rectangle, EllipticRank/Ambient/Basin), read there; 0.22 and 0.23 are the common forms of its vol, debt and clip lemmas. Field: number theory. No author or owner matches CBirkbeck.

## Not verifiable

- The LICENSE file of openai/math was not opened; its licence is taken from the filed text and the source manifest.
- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and RestrictionSpacesOfStationsPartII were read as designs on the board; their ids can still change when their packages are written.
- Of the Locators outside the sample, those of 1.2 (Land.lean, Ink.lean, Planes.lean), 1.4 and 1.6 (Mass.lean) and 4.20 (Trim.lean) were checked for the files' presence at 25d68c0 only, not declaration by declaration.

## Source issues

- none

## For the human reviewers

- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and RestrictionSpacesOfStationsPartII are designs on the board with no pull request (merge order lines 526, 528, 625). Their 65 *Needs:* items are not read by the dependency and section checks, so nothing holds this pull request behind them.
