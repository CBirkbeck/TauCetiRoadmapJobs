<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45095#issuecomment-8075768382 -->
Review (claude) of 13c030f

Verdict: accepted

**Source independence:** 29 passages compared with 3 sources (22 library files' declarations against the statements of the sampled sections, 7 manuscript locators against the comparison sentences), none shared: the README is prose and the library is Lean code, and the comparison sentences share no run beyond a theorem's title; largest share OAI26lib, on all 31 Locators lines (the manuscripts on 7); contents compared with the library's folders (Basin; Rectangle/Engine, Deck, Vessel, Lens, Mail, Compass, Install): independent, since Layers 3, 4 and 5 each draw on three to five folders and the order is the one the Needs lines force.

**Research link:** the headline is the statement Regatta of the formal library of OpenAI (2026), used through its theorem on interpolation at retained places in the assemblies behind its preprints on the Birch and Swinnerton-Dyer conjecture over ℚ and on finiteness of Tate–Shafarevich groups (Definition 16.8 and Theorem 16.10 of the latter); from the README's Summary and the files read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics test fails (two unrefereed OpenAI preprints and their library) and is met for what the OpenAI library carries, verified in Basin/Regatta.lean, Fair.lean and Install/Bind.lean; field: number theory; no cited author matches the author of the change; fit: far above the pinned libraries.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the two findings of the first round that the design could repair (the pour for every mode in 4.20(c), and the Check on the pour) are repaired and hold against the collection's library, and the seven sections sampled for the first time this round (3.13, 3.15, 4.17, 4.18, 4.23, 5.24, 5.26) agree with the library's declarations, hypothesis by hypothesis, as do the tables of 5.25 and 5.26. The first round's finding on the eight family suppliers was answered as not actionable in this package, with a reason I checked and found right, so it is settled here and stands as a question of order for the human reviewers. There are one small correction and three format notes, none blocking.

## Earlier findings, one by one

- **F01 (the eight family suppliers have no accepted text and no place in the merge order): settled, not raised again.** The repair answered "not actionable in this package", because no edit of this design can make those roadmaps readable or ordered. The reason holds: none of RestrictionSpacesOfStations, its Parts II–V, HyperfiniteLengthCategories and its Parts II and III is in the merge order, on main or among the open roadmap pull requests, and on the board each has a filed text and a triage only. The README is unchanged here (the Conventions bullet "The family's suppliers" still writes them without the sign). Two facts I checked myself: the section check on the README as written reports no cycle, so `RestrictionSpacesOfStationsPartV 1.2` on the Needs line of 1.1 is not read as this roadmap's own 1.2 (it would close a cycle with 1.2, which needs 1.1); and the ids of the Conventions table follow the layers of the suppliers' filed texts (Part II: §§1–6, 7, 8–16, 17–18, 19–20 in Layers 1–5; Part V: §§1–6, 7–9, 10–16, 17–20; Part IV: §7 in Layer 2 and §19 in Layer 5; Part I: §§6–7, 8–9, 11, 17–18 in Layers 1, 2, 3, 5; HyperfiniteLengthCategoriesPartIII: §1, §§4–8, §§9–14 in Layers 1–3). The order itself is for the human reviewers (last section).
- **F02 (4.20(c) for valid modes only): repaired.** The clause now reads "For every mode a, drain(s, p, q, a) is a plot with pen winch(q)⁻¹ over [baseboard(s), winch(q)·bowtop(s, stow a)] → [stern(s, stow a), bowtop(s, stow a)], is onto, and has kernel rollIm(basket(s, p, q, a), B); for valid a these intervals are [baseboard(s), winch(q)·bowtop(s, a)] and [stern(s, a), bowtop(s, a)]." This is OAI26lib Rect/Vessel/Basket.lean, `plot_drain_any (a)`, `drain_surj (a)`, `drain_ker (a)`, with `stirs` at the light mode stow a (Rect/Vessel/Hoist.lean); Rect/Install/Trays.lean feeds `drain_surj` and `drain_ker` to the fields `pour_surj` and `pour_ker`. Clauses (3)–(6) of the tray page, which RestrictionSpacesOfStationsPartII's filed §12 asks "for every m", now each have a provider for every mode: (3) the first claim of 4.20(b) (`roll_basket (a)`), (4) and (5) clause (c), (6) the unwound tray.
- **F03 (the Check "The pour loses one bar"): repaired.** It now computes at a = unwind(p, q, canon): tray rollIm(obj hull₂(s, p), B/2) of dimension (2B − B/2)·m, kernel rollIm(obj hull₂(s, p), 3B/2) of dimension (2B − 3B/2)·m, difference B·m, and records that at canon and p = ϖ both terms move by c(p)·unit. Recomputed below (table).
- **C01–C03, N01, N02: applied.** stageFilm and stageY are listed under Rect/Deck/Sheet.lean; the Summary's lead sentence carries Fair⁰(z) for the last three bullets; 5.28 scopes "s live, Seat q, a, b valid" to (a) and opens (b) with "Let s be a plus slot, not assumed live" (OAI26lib Rect/Mail/Light.lean `aux` assumes a plus slot and p in the menu only); "the filed hypothesis" is gone from the README (it remains in the plan, N01 below); the four roadmaps are named under "Words with other meanings".

The same patterns elsewhere: every other "for valid a" of Layers 4 and 5 matches a library lemma that takes validity (`plot_sail`, `clipHull_*`, `marks_basket`, `basket_dim`, `drain_change`, `drain_ver`, `drain_res`, `drain_more`, `carry_one_range`, `carry_dim`, `marks_power`, `power_range_le`), and the three statements for every mode (4.17(a), 5.24(a), the first claim of 4.20(b)) match `model_hull_any`, `free_hull (a)` and `roll_basket (a)`.

## C01 — The plan calls the six pairs of 4.20(d) "the six Mounts of the tray page"; the tray page uses five of them

In the plan's target 4.20, clause (d) is summarised as "the six Mounts of the tray page". The tray page has five clauses of that kind, (8) and (11)–(14) (`pour_sub`, `pour_res`, `pour_ver`, `pour_ey`, `pour_more` in OAI26lib Rect/Install/Trays.lean); the sixth pair, (carry₂, carry), is clause (7) of the air page, as the README's own tables in 5.26 and 5.28(c) say. A package written from the plan would look for a sixth tray clause. Write "the six Mounts used by the tray page and the air page".

## N01 — The plan still says "the filed form takes Fair(z)" in the hypotheses of 27 targets

The README now says "the hypothesis of the collection's declarations"; the plan's hypotheses lines kept the earlier wording. "the form with the plus page takes Fair(z)" says the same.

## N02 — Tray, carry, radar, glass and lens are also words of two open roadmaps

ActivationOfProjectedProductsPartIV owns glasses and lenses (its 1.3) and radar statements (4.16, 4.17), and ActivationOfProjectedProductsPartV owns trays and a carry (3.12), all other objects. "Words with other meanings" names that family for stencils, stages and tints only; one more clause would complete it.

## N03 — For the package stage: the laws of 2.5(c) are one-lemma consequences of Mathlib's filter lemmas

The Conventions bullet "Formal statements" lists 2.5(c) and 3.12(f), (g) as statable against the pinned Mathlib. Each law of 2.5(c) is `Filter.Eventually.of_forall`, `.and`, `.mono` or `Filter.eventually_and` applied pointwise, so in a Lean file they would be padding; 3.12(f) and (g) ask for a proof. The headline itself is not statable at the pins, as the bullet says.

## Verified sound

**Sample against the sources (15 sections; OAI26lib at commit 25d68c0, each declaration opened in the file named).**
- 1.4: Basin/Regatta.lean, `Regatta`: for every boat z, Fair z gives a printing h with Pages, Gauges and an air with AirPage for z.hoist h, under the class argument. Rect/Install/Bind.lean, `fitted` (nine fields: section, cold, flight, hot, tray, edge, mask, digit, lens) and `regatta` (the witness z.stencil, z.gauges, z.air, z.wind). Manuscript: OAI26TSF Definition 16.8 (p. 440, line 21941), Theorem 16.10 (p. 441, line 22020), Definition 16.11 (p. 442, line 22058); OAI26BSD Theorem 3.34 (p. 53, line 2555); the printed page numbers read from the running heads (lines 21988, 22037; OAI26BSD line 2554).
- 2.9: Rect/Engine/Paints.lean: `mono`, `iff`, `eq`, `add`, `sub`, `ker` (each with the target fitting [N, P]), `preimage` (V marks M ≥ N, no fit), `congr` (X fits, r − s sends L into N), `after` (g paints s modulo K, r sends K into N), `Fits.paints_zero`, `Fits.paints_id`, `image` (both models, K ≤ M ≤ L, r sends K into N and M into P), `range`, `Paints.surj` (P ≤ N ⊔ r_*(L)), `Paints.maps`; Rect/Deck/Sign.lean `subMap`, `quoMap` (the quotient target fitting); Rect/Deck/Bow.lean `range_dim`; Rect/Engine/Prune.lean `prunes`; Rect/Vessel/Plot.lean `Plot`, `comp`, `add`, `eq`, `eq_of`, `range`, `surj`, `ker`, `Fits.idPlot`.
- 2.10: Rect/Engine/Project.lean: `left_zip`, `right_zip`, `left_sea`, `left_earth`, `right_sea`, `right_earth`, `zip_earth`, `proj_ker` (p in the menu, Fl ≤ X), `project` (Fl ≤ L and the covering equation).
- 3.13: Rect/Deck/Rainbow.lean: the nine fields of `Rainbow` are the nine conditions of the README in order (model, P(a) legal, the bows painted modulo K, 0 < a, a ≤ b, b ≤ a·p, d moderate, the density on Fog(a, b), the total); `dim` (a ≤ l ≤ r ≤ b), `on`, `slice`. The route's use of bow(a, l)·bow(l, r) = 0 "as a ≤ l and r ≤ a·p" is `bow_sep` (Rect/Deck/BowGrid.lean: 0 < a, a ≤ b, c ≤ a·p).
- 3.15: Rect/Deck/Sign.lean `sign_iy₂`, `sign_iy` (p in the menu, Pass); Rect/Deck/Cut.lean `exposeDigit` (the render under Strip x and Strip y, over tailstock, stock, rim(step(p, y)), stock), `sign_exposeDigit`, `snip_iy` (widths, x ≲ y), `snip_comp` (three strips, x ≲ y), `snip_shift_zero` (widths x, y, w; x + fare(p, e) ≲ y; w ≲ fare(p, e)); Rect/Deck/Arc.lean `lunar_rainbow` (density bar·(x/log p), from a to a·p), `lunar_free` (mass unit·res(x·(log(b/a)/log p))), `lunar_shift`, `snip_lunar`, `lunar_iy`, `lunar_shift_iy` (x + fare(p, e) ≈ y).
- 3.16: Rect/Vessel/Tide.lean `tide_cost`, `tide`; Rect/Vessel/Inlet.lean `floodArc`, whose hypotheses (width, model of [U^(6)·L, U^(2)·L], f painting 1 modulo U^(6)·L, O^Λ ≤ L, L ≤ U^(4)·L ⊔ O^Λ, the unlit chips, the pulses) are those of (b).
- 4.17: Rect/Vessel/Hull.lean `bowtop`, `stern`, `baseboard`, `hull₂`, `hull` (the theater at stow a if s is live, stageY(p, μ_s) otherwise), `model_hull₂`, `model_hull_any`, `model_hull`; Rect/Vessel/Course.lean `sail₂`, `sail` (renders under "s and t live"), `plot_sail₂`, `plot_sail` (valid a, b), `clipHull_self`, `clipHull_comp` (u ≤ t ≤ s), `clipHull_surj`, `plot_clipHull₂`.
- 4.18: Rect/Vessel/Carry.lean `cruise_note`, `cruise_poem`, `carry_one`, `carry_add`, `carry_mul` (Visa(s, b, d, A) and Visa(s, a, b, B) give carry(a, d, AB) = carry(b, d, A)∘carry(a, b, B)), `clipHull_carry`, `nib_berth` (OK M, every slot and mode), `cruise_upright`, `cruise_upright₂`, `cruise_power` (pen p^e); Rect/Vessel/Curtain.lean `note_mask`, `carry_mask`; Rect/Mail/Prepaid.lean `Prepaid` (one stroke), `prepaid`; Rect/Mail/Double.lean `carry₂_one` (no visa), `carry₂_add`, `carry₂_mul`, `clipHull_carry₂`, `carry₂_mask`, `carry₂_ver`, `carry_drain`.
- 4.19: Rect/Vessel/Port.lean `launch₂`, `launch`, `plot_launch₂`, `plot_launch`, `clip_launch₂`, `clip_launch`, `launch_iy₂`, `launch_iy`; Rect/Vessel/Wide.lean `extra_plain` (h = (x − s.t·log p)/s.b), `launch_arc`, `launch_full`, `launch₂_full` (wide x); Rect/Mail/Light.lean `launch₂_kernel`.
- 4.20: Rect/Vessel/Hoist.lean `rewind`, `rewind_unwind`, `winch`, `winch_berth`, the three fields of `Hoist`, `stirs` (light modes), `hoist_size`; Basket.lean as under F02, with `marks_basket`, `basket_dim`, `basket_unwind`; Rect/Vessel/Lift.lean `drain_change`, `drain_ver`, `drain_res`, `drain_more` (Seat q′, q ≤ q′), `drain_launch` (Strip x, at canon); Rect/Mail/Double.lean `carry_drain`: the six pairs of (d).
- 4.22: Rect/Lens/Glass.lean `glass`, `LensOnAir.glass`, `Hinge.glass_dim` (unit·res(s.t·ν_t·log p)); Sight.lean `full_Lo`, `full_Hi`, `marks_Lo` (U^(2)·slit(s, t)), `marks_Hi` (U^(2)·slit(t, s)), sightHi as minus the auxiliary render; Shrink.lean `shrink_sights` (the same k for both pairings); Shine.lean `Hinge.duet`, `shine_comm`; Joint.lean `model_deckPair`, `fullPort`, `fiberComm`, `fiberFill`. Pairing (Rectangle/Symbols.lean) contains "s live, t live, p in the menu", so the layer's standing hypotheses add nothing to it.
- 4.23: Rect/Install/Casting.lean: the twenty fields of `stencil` are the twenty rows of the README's table, with cost = unit·dep; `press`; `flies_iff`. The derived operations (Rectangle/Symbols.lean): brY = fly at atPrime(p, ·), verY = fly at vertical(p, ·), changeY = fly at 1.
- 5.24: Rect/Vessel/Hold.lean `free_hull₂`, `free_hull (a)`, `carry_one_range` (marks bowtop(s, a) in hull(s, p, b)), `carry_dim`; Rect/Vessel/Wake.lean `marks_power`, `marks_hull_roll`, `power_range_le`, `le_power_range`; Rect/Lens/Spark.lean `tiny_power`, `rowPower_add`, `rowPower_anti`.
- 5.26: Rect/Install/Trays.lean: the fourteen fields in order against the README's table: (1) `free_hull₂`; (2) `launch₂_full` and `kern`; (3) `roll_basket`; (4) `drain_surj`; (5) `drain_ker`; (6) `basket_unwind`; (7) `basket_dim` times unit; (8) `drain_change`; (9) `launch_iy₂`; (10) `clip_launch₂`; (11) `drain_res`; (12) `drain_ver`; (13) `drain_launch`; (14) `drain_more`. `kern` is the kernel argument of the README (inclusion by `launch₂_kernel`, equal dimensions through `free_red₂`, `dim_V_mass`, `dim_X_mass`).
- 5.27: Rect/Vessel/WakeDigit.lean `marks_levelArc` (Strip x, Digits(p, j, y), d plays t; no liveness), `marks_levelSlot` (s live, p in the menu), `level_le`, `level_eq`, `level_slot`; Rect/Install/Digits.lean `digits`.
- Outside the sample: Rect/Install/Flight.lean, whose 23 fields of the hot page map onto the table of 5.25 row by row ((1) `free_hull`; (2)–(6) the clip lemmas and `clip_launch`; (7), (9) `radar_on`, `radar_rank`; (8) `clipHull_radar`; (10) `launch_full`; (11) `launch_iy`; (12)–(17) the carry laws, `radar_carry`, `carry_mask`; (18) `hull_off`; (19), (20) the two power bounds; (21), (22) the depth laws; (23) `carry_dim`); Rect/Vessel/Radar.lean (`rotor_rainbow` with density bar·s.t from s.a to s.b); Rect/Mail/Spill.lean and Light.lean `aux` for 5.28(a), (b).
- The author flagged no locator as unverified.

**Adversarial table** (the sampled targets, the headline theorems, the repaired passages).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.20(c), repaired | a valid; a not valid; q = 0 | valid: stow a = a, the intervals are those at a. Not valid: stow a light, so the winch is safe there and baseboard ≤ winch·stern(stow a) ≤ winch·bowtop(stow a) ≤ plain. Kernel: the plot's kernel marks (winch⁻¹)^*(stern(stow a)) = winch·stern(stow a); the roll image of the tray at B marks baseboard ⊔ U^(4)·winch·bowtop(stow a) = winch·stern(stow a). q = 0: winch 1, c(p) = 0 | one mark, so equal (2.7(a)) | none |
| 4.20 Check, pour (repaired) | a = unwind(p, q, canon), free bar of length 2B and mass m; a = canon at p = ϖ | (2B − B/2)·m = 3B/2·m; (2B − 3B/2)·m = B/2·m; difference B·m. At canon: tray (3B/2·res μ_s − c)·unit, kernel (B/2·res μ_s − c)·unit, difference B·m | agrees with 5.24(a) and with 4.20(b) | none |
| 5.26, clauses (3)–(6) | a mode that is not valid | (3) first claim of 4.20(b), every mode; (4), (5) 4.20(c), every mode; (6) at unwind(p, q, canon), valid under Seat q | each clause has a provider for every mode | none |
| 5.26 Check, the two kernels | wide x | 2B·unit·(res x − res μ_s) on the side of ev; 2B·unit·res x − 2B·unit·res μ_s on the side of launch₂ | equal | none |
| 3.13(a), (c) | a ≤ l ≤ r ≤ b ≤ a·p; a = 1, l = 2, r = 4 | κ·(log(r/a) − log(l/a)) = κ·log(r/l); log 4 − log 2 = log 2; r ≤ a·p ≤ l·p, so the band from l does not wrap | additive | none |
| 3.13 Check, wrapping | p = 2, a = 1, b = 4 | a chip with cell [c₁, c₂], c₂ < 2c₁: take j with 1 < 2^j·c₁ ≤ 2, then 2^j·c₂ < 4, so every chip is in Fog(1, 4); the integral is at most about κ·log 2 < κ·log 4 | b ≤ a·p needed | none |
| 3.15(c), the rainbow | b = a·p; b = a | total: val(B·res x) ≈ bar·x = (bar·x/log p)·log(a·p/a); mass unit·res(x·log p/log p) = unit·res x and B·unit·res x = dim Vy(x, p); at b = a the mass is unit·res 0 = 0 | consistent with 3.13(b) | none |
| 3.15(c), the vanishing | e with w ≲ fare(p, e) | nib(powMat(p, e)) = pen(p^e) sends stock = Fl ⊔ U^(2)·O^Λ into Fl ⊔ U^(2)·p^e·O^Λ ≤ rim(min(step(p, w), e)), the denominator of the target model | the composite paints a pen that sends stock into the lower land, so it is 0 | none |
| 3.14(b), the walls | W(j, i) = p^j·O ⊔ U^(i)·O | film: W(j, 8) ⊔ U^(2)·O = W(j, 2); its roll image at B: W(j, 8) ⊔ U^(4)·W(j, 2) = p^j·O ⊔ U^(6)·O = W(j, 6); W(j, 6) ⊔ stock = W(j, 2) | the hypotheses of tightening hold | none |
| 4.17(a), 5.24(a) | U^(4)·bowtop = U^(6)·B_s = stern; U^(8)·plain = baseboard | i = 2: rhythm(4) plays B, dim = B·m, Free(B, m); i = 4: rhythm(8) plays 2B, dim = 2B·m, Free(2B, m); m = unit·res μ_s from vol ≈ bar·μ_s and 2·bar·μ_s | the double hull is twice the hull | none |
| 4.17(c) | t = s; u = t = s | clip(s, s) paints 1 on one model, so id; id∘id = id | composition law consistent | none |
| 4.18(b), (c) | e = 0; the product AA′ | powMat(p, 0) = 1, p⁰ = 1: rowPower(0) is a plot with pen 1, so id; carry(a, c, AA′) has pen poem(A)·poem(A′), A′ applied first (r(t(0, 1)) = 0 against t(r(0, 1)) = (1, 0) for the pens of the Conventions) | order of 2.9(a) | none |
| 4.21(a) | the whole band | muOn(s.a, s.b) = s.t·log(s.b/s.a) = μ_s; rank = B·unit·res μ_s = dim hull | the slice over the band is the identity | none |
| 4.23 | h = the printing of z | stitch(z, h) = h; the stencil has 7 + 20 = 27 families, as the contract with RestrictionSpacesOfStationsPartII §2.7 says | consistent | none |
| 5.24(b) | a = b | range ⊤, marks bowtop(s, a) = the top land; B·res μ_s − 0 | the hull's dimension over unit | none |
| 5.24(d) | e = 0; e > f with fare(p, e) ≲ fare(p, f) | fare(p, 0) = 0, range ⊤; e = f + g, fare(p, g) ≈ 0, range rowPower(g) = ⊤, so the ranges of e and f coincide | consistent | none |
| 5.27(b), (c) | res h ≤ 0 | both roll images ⊤, both levels ⊤ | trivial case as the route says | none |
| 2.9(a), kernel | y with view y = 0 | Hue(dyeHot y, N) ⟺ Hue(r.paint dyeHot x, N) ⟺ Hue(dyeHot x, r^*(N)) | ker f marks r^*(N) | none |
| 2.10 Check | X the floor of the twin, L = O^Λ | field (9): val(dim hotPair(X)/unit) ≈ vol(Fl, Fl) = 0, so ⊥; hot(O^Λ) = master(p); left_*(Fl ⊓ O) ≤ Fl | the covering hypothesis is needed | none |
| 3.12(f) | X = 0, Y = K, Z = V = 0; X = Y = V = 0, Z = K, b = 0; proof | range 0 against K × 0; range 0 against 0 × K; in general b(z − g x) = a y − a f x = 0, so z − g x = g x′ with f x′ = 0 | true; both hypotheses needed | none |
| 3.12(g) | X = K, Y = Z = K², i(x) = (x, 0), r = first coordinate, g = id; a = b = id; a = 0, b = swap | 3 = 2 + 1; with the swap r∘b(y) = y₂ ≠ 0 = a∘r and 3 > 2 + 0 | true; r∘b = a∘r needed | none |
| Summary, Drawing | uniqueness | Y models [P, Q], so it fits it, and two maps painting r modulo P agree (2.9(a)) | "exactly one" holds | none |
| Summary, Dimension is volume; Free hulls | against 2.6(b), (c) and 5.24(a) | the same hypotheses (Fair⁰(z); s live, p in the menu) | agree | none |
| 5.31(a)–(c) | Fair(z) ⟹ Fair⁰(z); PrismAPI a proposition | (b) gives (a); (c) is (b) at the instance of PressureLawsAndTaggedPacketsPartIII §3.8; nine pages = section, cold (1.3) and seven proved here | consistent with `fitted` | none |

For 1.2, 2.5–2.8, 2.11, 3.12(a)–(e), 3.16, 4.19, 4.22, 5.28 and 5.30 I rely on the rows of the first round's table, which carry computed values; I recomputed those of 2.6, 2.7(c) and 2.8(a) while checking 2.9 and found them right.

**Library declarations opened at the pin (Mathlib).** `Filter.Eventually.and`, `Filter.Eventually.of_forall`, `Filter.Eventually.mono`, `Filter.eventually_and` (Mathlib/Order/Filter/Basic.lean); `LinearMap.prod`, `LinearMap.coprod`, `LinearMap.range_prod_le`, `LinearMap.range_prod_eq` (under `ker f ⊔ ker g = ⊤`, concluding `(range f).prod (range g)`) (Mathlib/LinearAlgebra/Prod.lean); `LinearMap.range`, `LinearMap.ker` (Mathlib/Algebra/Module/Submodule/Range.lean, Ker.lean); `Submodule.finrank_add_le_finrank_add_finrank`, `LinearMap.finrank_range_add_finrank_ker` (Mathlib/LinearAlgebra/FiniteDimensional/Lemmas.lean); `Submodule.finrank_map_le` (Mathlib/LinearAlgebra/Dimension/Constructions.lean). The pinned Tau Ceti has no statement `range (f.prod g) = ker (a.coprod (−b))`.

**Cross-roadmap citations resolved.** PressureLawsAndTaggedPacketsPartIII, at the head of its open pull request: §3.7 defines prisms and PrismAPI (the conjunction of "fine" and "local fractions"), §3.8 states "PrismAPI holds" with the library's `prismAPI`; this is what the Conventions and 5.31(c) use. The eight family suppliers: see F01 above.

**Duplication.** No roadmap on main or in an open pull request states Regatta, fair boats, hotPair or dyeHot (searched by these objects), and the pinned libraries have none of them. The plan declares no statement for another roadmap (`gaps` is empty and no prerequisite is a gap).

Overlap check: read SimultaneousArithmeticRealizationPartIII, ActivationOfProjectedProductsPartV, ActivationOfProjectedProductsPartIV, PressureLawsAndTaggedPacketsPartX, SimultaneousArithmeticRealizationPartII (the open roadmaps closest in vocabulary; the other two lists are empty); nothing shared: their stencils, stages, tints, hues, theaters, trays, radars and lenses are other objects (N02).

**Supplier order.** The dependency check:

```
candidate: RestrictionSpacesOfStationsPartVI is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 138 roadmaps, 678 edges, 0 problem(s)
```

The section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (at 2c122f3; the pull request's number is left out here)
sections: 0 finding(s) against f359b01cdfe9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The eight family suppliers are invisible to both checks in the form the README writes them (F01 above).

**Completeness.** Every section has its hypotheses, a Needs line, a locator and a status; the layers are named by their mathematics and ordered as the Needs lines force (Layer 2 needs 1.2; 3.12–3.16 need 2.6–2.11; Layer 4 needs 2.9, 2.11 and 3.12–3.16; Layer 5 needs Layers 3 and 4). This lane does not elaborate, and a design has no `Suggested.lean`.

Downstream use: Regatta (5.31(a), the statement InterpolationAtRetainedPlaces applies), 8 clauses: a boat z → 1.1; Fair(z) → 1.2; the printing → 4.23; hoisting → 1.3; Pages → RestrictionSpacesOfStationsPartII §3.16, proved by 1.3 (section, cold) and 5.25–5.29 (the tray page now for every mode); Gauges → RestrictionSpacesOfStationsPartII §4.18, proved by 5.30; an air with AirPage → RestrictionSpacesOfStationsPartII §5.19, proved by 5.28(c); the class argument → PressureLawsAndTaggedPacketsPartIII §3.7.

Downstream use: the fairness hypothesis (1.2, which InterpolationAtRetainedPlacesPartV is to prove field by field), 23 clauses: the three pages → RestrictionSpacesOfStationsPartII §§3.8, 3.9, 5.19; fields (1)–(20) → 1.2, in the order of the library's class. The consumers' filed texts cite "the section, cold and plus pages" as fields of this hypothesis, which Fair(z) keeps.

Filed text: 31 sections compared; departures: none. The statements under Fair⁰ are added targets beside the filed forms under Fair(z), which the Conventions keep as targets; §20(c) (board issue 41565) is carried in its filed generality; PressureLawsAndTaggedPacketsPartIII §§7, 8 are cited at the ids that roadmap has now, §§3.7 and 3.8.

Source independence: 29 passages compared with 3 sources (22 library files' declarations against the statements of the sampled sections, 7 manuscript locators against the comparison sentences), none shared: the README is prose and the library is Lean code, and the comparison sentences share no run beyond a theorem's title; largest share OAI26lib, on all 31 Locators lines (the manuscripts on 7); contents compared with the library's folders (Basin; Rectangle/Engine, Deck, Vessel, Lens, Mail, Compass, Install): independent, since Layers 3, 4 and 5 each draw on three to five folders and the order is the one the Needs lines force.

Research link: the headline is the statement Regatta of the formal library of OpenAI (2026), used through its theorem on interpolation at retained places in the assemblies behind its preprints on the Birch and Swinnerton-Dyer conjecture over ℚ and on finiteness of Tate–Shafarevich groups (Definition 16.8 and Theorem 16.10 of the latter); from the README's Summary and the files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics test fails (two unrefereed OpenAI preprints and their library) and is met for what the OpenAI library carries, verified in Basin/Regatta.lean, Fair.lean and Install/Bind.lean; field: number theory; no cited author matches the author of the change; fit: far above the pinned libraries.

## Not verifiable

- The eight family suppliers have no roadmap text. Their clauses were read in their filed texts for the tray page (RestrictionSpacesOfStationsPartII, filed §12) and for the layering of the cited ids; the other cited clauses were not opened.
- The scale side conditions of the T2 routes are the library's and were not recomputed; for those sections I compared statements and hypotheses with the declarations, not the proofs.
- The forms under Fair⁰ have no declaration in the library. What I could check: among the cached files of RankCircuits/Rectangle and Basin, only Basin/Hoist.lean (`hoist_plus`) and the class Fair itself mention the plus page.
- The measure of the fog in the Check of 3.13 (RestrictionSpacesOfStationsPartV §1.3) was not opened; I checked only, from the library's definition of Fog, that at p = 2 every chip lies in Fog(1, 4).

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Order: none of the eight family suppliers is in the merge order, on main or in an open pull request; this design cites them 244 times without the section sign, so no check orders it after them. Accepting it before them is a decision on order.
- Status: the forms under Fair⁰ (1.2(d), 1.4(b), 5.31(b), and every statement from 2.6 on) are the design's own strengthening; the library declares them only under the class with the plus page (`packages/RestrictionSpacesOfStationsPartVI/design/README.md`, Conventions).
- Licence: the sources are files of the openai/math repository (Apache-2.0 as the manifest records it, machine-written, not refereed); the README cites declaration names on every Locators line and copies no code.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "13c030f77e61c3a3b120e0bce7aa5e94f7603647", "job": "REV-DESIGN-RestrictionSpacesOfStationsPartVI~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
