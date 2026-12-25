# Design report: DESIGN-RestrictionSpacesOfStationsPartVI

Files written: `packages/RestrictionSpacesOfStationsPartVI/design/README.md`, `packages/RestrictionSpacesOfStationsPartVI/design/plan.json`, `packages/RestrictionSpacesOfStationsPartVI/sources.toml` (cited_for moved to README ids; one locator written "Section 15.1.5"), and this report.

## What the design covers

Part VI, the last part, of RestrictionSpacesOfStations (base: RestrictionSpacesOfStations; triage verdict `part-ii`). Five layers, numbered so that the filed §N is the minor id (triage C1, and the numbering the consumers already use: InterpolationAtRetainedPlacesPartV's triage maps "RSS VI §§1, 2, 3, 4, 31" to 1.1, 1.2, 1.3, 1.4, 5.31):

- Layer 1 (1.1–1.4): pixels, buoyant data, boats; the fairness hypothesis Fair(z) with the twenty numbered fields (1)–(20) and consequences (a)–(c); new 1.2(d) Fair⁰ (triage G1); hoisting; Regatta (1.4(a)) and new 1.4(b) Regatta⁰.
- Layer 2 (2.5–2.11): dyes, hues, tints (with new 2.5(c), the calculus along any filter, statable from Mathlib alone, triage C9); stages, fits, models, theaters; marks and tiles; images, rolls, tightening; paints and plots; the first projection of a paired hot zone; drawing and render.
- Layer 3 (3.12–3.16): bisection, nilpotence, flooding, the two linear facts in a length category, and new 3.12(f), (g), their module forms (triage G3); Rainbow; sections as stages; digit maps; tides.
- Layer 4 (4.17–4.23): hulls and sails; carries, uprights, powers, carry₂, Prepaid; launches; trays and pours; the radar; the node; the stencil (one table, triage C10).
- Layer 5 (5.24–5.31): free hulls, changes and powers; the flight and hot pages, the tray page, levels and the digit page, masks/air/edges, the lens page (each as a clause table, C10); gauges; the headline 5.31(a) as filed, new 5.31(b) under Fair⁰ (G1) and new 5.31(c) with PrismAPI discharged by PressureLawsAndTaggedPacketsPartIII §3.8 (G2).

plan.json: 5 layers, 38 targets (the 31 sections and the seven new clauses 1.2d, 1.4b, 2.5c, 3.12f, 3.12g, 5.31b, 5.31c), 51 tests, 0 gaps. `validate_plan(plan, "RestrictionSpacesOfStationsPartVI")` returned `[]`; `design_summary` printed "design of RestrictionSpacesOfStationsPartVI: 5 layers, 31 targets, 51 tests, 0 gaps" (it counts README sections).

Conventions decided up front (triage C5, Part II's C6): Λ for the lane set (the family writes L, which also names lands); subobjects S, S′, V, W (never U, the prism element whose winds are U^d, U^(i)); local families and integer matrices A, A′; κ for the density of a radial splitting; ε for the small element of R in 3.16; ϖ = z.q for the marked prime (RestrictionSpacesOfStations §1.7); resX for the cold restriction and proj(x, p) for Part II's slice(x, p); σ, τ for the maps of 3.13(c); Ψ(x, y) for the filed H(x, y) of §28 (H is the hot category); r₁, r₂ for the pens of 4.20(d)'s route; φ for internal predicates; Φ for the proposition of render; s′, t′ for the slots of 4.22 (filed r, u) and r for refract's pen (filed c, a chip letter); ℓ, e and k (station field) in 5.30 (filed l, k and K, where K is a land letter here). Every statement carries its hypotheses (C6), including "p in the menu" and "s live" from the filed layer heads.

## Supplier ids and the form of citations

All family suppliers except PressureLawsAndTaggedPacketsPartIII are neither on main nor in an open roadmap pull request (board triage files only; RestrictionSpacesOfStations has a submitted design on its job branch). Their ids are those of their triages' recommended numbering (minor id = filed number, major = layer), which the RestrictionSpacesOfStations design and the HyperfiniteLengthCategoriesPartIV design also use:
- RestrictionSpacesOfStations: §7 → 1.7 (marked prime "a marked q ∈ primes", its design 1.7(c)), §6 → 1.6, §8 → 2.8, §9 → 2.9, §11 → 3.11, §17 → 5.17, §18 → 5.18 (read in the design README at commit 1cfda7c of its job branch).
- RestrictionSpacesOfStationsPartII: §§1–6 → 1.1–1.6, §7 → 2.7, §§8–16 → 3.8–3.16, §§17–18 → 4.17–4.18, §§19–20 → 5.19–5.20 (its target.md C1). Its C7 allows §§4/5 to swap if a check refuses a forward citation; this roadmap cites §4 (1.4) and not §5.
- RestrictionSpacesOfStationsPartIII: §3 → 1.3, §5 → 1.5 (its G1).
- RestrictionSpacesOfStationsPartIV: §7 → 2.7, §19 → 5.19 (its C1).
- RestrictionSpacesOfStationsPartV: §§1–6 → 1.1–1.6, §§7–9 → 2.7–2.9, §§10–16 → 3.10–3.16, §§17–20 → 4.17–4.20 (its C1).
- HyperfiniteLengthCategories: §4 → 2.4, §5 → 2.5, §§6–8 → 3.6–3.8, §§9–12 → 4.9–4.12; HyperfiniteLengthCategoriesPartII: §1 → 1.1, §2 → 1.2, §6 → 2.6; HyperfiniteLengthCategoriesPartIII: §1 → 1.1, §§4–8 → 2.4–2.8, §§9–14 → 3.9–3.14.
- PressureLawsAndTaggedPacketsPartIII (open PR, read at head bc161b8 through `roadmaps show`): §3.7 "Witt prisms" defines PrismAPI; §3.8 "The prism statement holds".

On *Needs:* lines and in Dependencies paragraphs the eight board-only suppliers are written in the bare form (`RestrictionSpacesOfStationsPartV 1.6`, name repeated per id, `;` separators, own ids first), as the Conventions bullet "The family's suppliers" says; PressureLawsAndTaggedPacketsPartIII is signed everywhere. This departs from the brief's sign rule only for suppliers with no content pull request; restore the signs when they reach main or open pull requests. `depgraph.supplier_edges` (scratch tool) finds edges from this README to exactly the nine suppliers (RestrictionSpacesOfStations and Parts II–V, HyperfiniteLengthCategories and Parts II–III, PressureLawsAndTaggedPacketsPartIII) and to no consumer. An earlier draft named InterpolationAtRetainedPlacesPartV in a Scope sentence, and supplier_edges read it as a supplier edge; that sentence now points to the Downstream consumers section instead.

## Checks run

`gate --sections` (README at the final state):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
sections: 0 finding(s) against dcd4b850fc4b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`gate --candidate … --only RestrictionSpacesOfStationsPartVI`:

```
candidate: RestrictionSpacesOfStationsPartVI is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 125 roadmaps, 564 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The placement "after PressureLawsAndTaggedPacketsPartIII" reflects that the other eight suppliers are not in `merge-order/ORDER.txt`; the merge order must place this roadmap after HyperfiniteLengthCategories I–III and RestrictionSpacesOfStations I–V too, and before InterpolationAtRetainedPlaces I–V.

Also run: the worker's README scans (`scan_process_residue`, `scan_tex_residue`, `scan_latex`, `scan_pr_numbers`, `scan_private_paths`, `scan_long_fences`, `scan_target_ids`, `scan_layer_ids`: all clean; `scan_dropped_names` with the never-cite list: `[]`); no line with an odd number of backticks; `roadmaps resolve` lists only the board-only family suppliers (expected) and no Lean name found nowhere; `sources check sources.toml`: 0 problems. The overview is 531 words.

## Ownership and duplication

- `roadmaps grep` (main and the open heads): no match for "fair boat", Regatta, dyeHot, hotPair, buoyant, CanDraw, trueGlass, sightLo; for the fibre-product lemma ("range_prod", "fibre product of a and b", "range of ⟨f, g⟩", "ker copair") only NormalFormOfSmoothMaps' range_prod_projectionOntoL and AdoIwasawa's span lemma, which are other statements. `roadmaps overlaps RestrictionSpacesOfStationsPartVI`: no roadmap of that name on main or in a pull request.
- Pinned libraries: Mathlib `LinearMap.range_prod_le` (LinearAlgebra/Prod.lean:455) and `LinearMap.range_prod_eq` (:861, under ker f ⊔ ker g = ⊤) are not 3.12(f); no Tau Ceti lemma of the form range(f.prod g) = ker(a.coprod (−b)) (grep of TauCeti for `ker (… coprod`, `range (… .prod …) =`). The finrank lemmas used in 3.12(g) were read at the pin: `LinearMap.finrank_range_add_finrank_ker` (FiniteDimensional/Lemmas.lean:173, ring with HasRankNullity), `Submodule.finrank_add_le_finrank_add_finrank` (:61, division ring), `Submodule.finrank_map_le` (Dimension/Constructions.lean:405). Filters: `Filter.Eventually.and` (Order/Filter/Basic.lean:657), `Filter.Eventually.of_forall` (:663), `Filter.Eventually.mono` (:694), `Filter.eventually_and` (:703).
- Ownership against the open pull requests was checked through `roadmaps grep`, which reads every open head.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Convention: colours taken eventually (1.2 (12), 2.5) | one chip, vectors ℚ, lands 2ℤ, 3ℤ, 6ℤ, pixels ℕ with the cofinite filter, colours n ↦ 2 (even), 3 (odd) | "frequently in 2ℤ" true, "frequently in 3ℤ" true, "frequently in 6ℤ" false (2, 3 ∉ 6ℤ); "eventually" false for all three | a "frequently" reading breaks hot(X ⊓ Y) = hot X ⊓ hot Y | witness added (Conventions, 1.2 Check, 2.5(c) test) |
| 1.2(a) | X = Fl, pins 0; pair (x − y, y) | 0 ∈ hot(Fl) so color(0) ∈ Fl eventually; color(x) − color(x − y) − color(y) ∈ Fl eventually, negate | holds; the filed second clause lacked "eventually" | "eventually" written in both clauses (C6; library color_sub) |
| 1.2(b) | Fl ≤ X ≤ Y; X, Y ≥ Fl | membership via fields (6), (12) and `Filter.eventually_and` | holds | none |
| 1.2(c) | X = Y; X = Fl, Y = O^Λ | X = Y: 0 ≈ vol(X, X) = 0; X = Fl, Y = O^Λ: val(dim master/unit) ≈ vol(Fl, O^Λ) by (8), (11) | holds | Check "degenerate interval" |
| 1.2 fields, zero colouring | every color(x) = 0 | (12) gives hot(X) = master(p) for all X ≥ Fl; (10) gives master(p) = ⊥; (8) at O^Λ gives 0 ≈ vol(Fl, O^Λ) | the zero colouring is excluded unless vol(Fl, O^Λ) ≈ 0 | Check added |
| 1.2(d) / G1 | grep of the 56 restated Rect files for PlusPage, plus_ev_self, plus_ev_one, plus_res, toPlusPage | 0 hits in every file | no route uses the plus page | Fair⁰ forms stated (1.2(d), 1.4(b), 5.31(b)), filed forms kept beside |
| 1.3 | h = the printing of z | stitch(z, h) = h, hoist(z, h) = z | holds; hoist keeps exactly 7 of the 27 families | Check |
| 1.4(b) | z with Fair(z) | Fair(z) → Fair⁰(z) → printing from Regatta⁰ | Regatta⁰ → Regatta | none |
| 2.5(a), pen composition | r(x, y) = (y, 0), t(x, y) = (x, 0) on ℚ², vector (0, 1) | r(t(0, 1)) = r(0, 0) = (0, 0); t(r(0, 1)) = t(1, 0) = (1, 0) | (rt).paint = r.paint∘t.paint is the right-to-left convention | witness in Conventions, 2.5, 2.9 |
| 2.5(a), zero pen | r = 0 | 0^*(L) = all vectors; Hue(a, 0^*L) true; Hue(0, L) true | consistent | Check |
| 2.5(c) | F = ⊥ | every Hue true, Tint total; closure laws hold | no hypothesis F ≠ ⊥ needed | Check |
| 2.6(b), (c) | zones in k³: hot K = ⟨e₁⟩, hot L = ⟨e₁, e₂⟩; stages (⟨e₂⟩, 0), (⟨e₁ + e₂⟩, 0), (⟨e₁, e₂⟩, ⟨e₁⟩), (⟨e₁⟩, ⟨e₁⟩) | first three: num ⊓ hot K = 0, 0, ⟨e₁⟩ = den; num ⊔ hot K = ⟨e₁, e₂⟩; dim 1 = 2 − 1. Fourth: ⊓ = ⟨e₁⟩ = den, ⊔ = ⟨e₁⟩ ≠ hot L, dim 0 < 1 | the model criterion separates the fit from the models; variant "den = hot K" excludes (⟨e₂⟩, 0) | Checks |
| 2.7(b) | X fits [K, L]; the sub/quotient fits need K ≤ N | sub(X, S) fits [K, N] needs K ≤ N ≤ L ≤ K ⊔ O^Λ; quo needs L ≤ K ⊔ O^Λ ≤ N ⊔ O^Λ | K ≤ N is needed | K ≤ N repeated in each clause (C6) |
| 2.7(c), leakage | S = ⊤ (marks L), V = ⊥ (marks K); S = ⊥, V = ⊤; V marking M ≥ L | leak(⊤, ⊥) = dim X ≈ unit·vol(K, L); leak(⊥, ⊤) = 0 = vol(L, K); V = ⊤ and vol(M, N) = 0 for N ≤ L ≤ M | direction fixed; no M ≤ L needed | Checks |
| 2.8(b), rhythms | i = 2, i = 4 | rhythm(4) plays B, rhythm(2) plays B/2; rhythm(8) plays 2B | matches 3.12(a)'s Free(B, m), Free(2B, m) | Check |
| 2.8(c) | M = L | K ⊓ M = K; hypothesis M ≤ (K ⊓ M) ⊔ O^Λ is L ≤ K ⊔ O^Λ | degenerate case consistent | Check |
| 2.9(a), uniqueness | Y not fitting [N, P] | without den Y = num Y ⊓ hot N, tints fix views only modulo a larger zone | the hypothesis "Y fits [N, P]" is needed | kept in each clause |
| 2.9(a), zero map and identity | — | 0 paints 0 needs Y fitting [N, P]; id paints 1 needs X fitting [K, L] (library Fits.paints_zero, Fits.paints_id) | the filed "(fitted stages)" made precise | hypotheses written |
| 2.10(b) | X = the twin's floor, L = O^Λ | val(dim hotPair(X)/unit) ≈ vol(Fl, Fl) = 0, so hotPair(X) = ⊥; hot(O^Λ) = master(p); left_*(X ⊓ O) ≤ Fl | the covering hypothesis is needed | Check |
| 2.11, sign and zero pen | r = 0; variant (r∘right − left)^*P | draw = 0 (y ∈ num Y ⊓ hot P = den Y); variant gives {left ∈ P}, not a graph | convention fixed | Checks |
| 3.12(a) | classical (ℤ/p²)^m, ρ_t = p^t | length 2m, image at time 1 has length m = half | the halving matches | Check |
| 3.12(d)/(g) | K field: X = K, Y = Z = K², i(x) = (x, 0), r = first coordinate, a = b = g = id | dim Z + dim X = 3; dim Y + rank(f∘a) = 2 + 1 = 3 | equality case | Check |
| 3.12(g), hypothesis r∘b = a∘r | same, a = 0, b = swap | r∘i = id, g∘i = f, g∘b onto; r∘b(y) = y₂ ≠ 0 = a∘r(y); 3 > 2 + 0 | hypothesis needed | non-example Check |
| 3.12(g), X = 0 | X = 0 | dim Z ≤ dim Y since Z = g(b(Y)) | holds | none |
| 3.12(e)/(f) | X = 0, Y = K, Z = V = 0 (f not onto); X = Y = V = 0, Z = K, b = 0 (kernel condition fails); ℤ, f = g = id, a = b = 2 | range 0 vs kernel K × 0; range 0 vs kernel 0 × K; diagonal = {2y − 2z = 0} | both hypotheses needed; fibre-product reading confirmed | Checks |
| 3.12(f) generality | R any ring (AddCommGroup needed for −b) | route uses only additivity and surjectivity | stated over a ring | none |
| 3.13 | p = 2, a = 1, b = 4 = a·p² | every chip lies in Fog(1, 4); its measure ≤ (1 + err)·log 2 (RSS V §3(a)), against κ·log 4 = 2κ·log 2 | b ≤ a·p is needed | Check |
| 3.13(c) | a = 1, l = 2, r = 4 | log 4 − log 2 = log 2 | rank additivity | Check |
| 3.14(a) | x = bar/2 | dim red₂(p, v(x)) = 2B·unit·res(bar/2) = B²·unit; vol(W(j, 8), O^Λ) ≈ 2·bar·x = bar² | consistent | Check |
| 3.15(c) | b = a·p; b = a | mass unit·res x and B·unit·res x = dim Vy(x, p); mass 0 | consistent with 3.13(b) (P(a)(a·p) = id, P(a)(a) = 0) | Checks |
| 3.16(a) | widths: is y = x + val ε ≤ bar? | RSS V §9(b): every width satisfies Strip; y ≤ x + 1 stays moderate at d; res y − res x = ε | the filed step holds; field (4) applies at y | route cites RSS V §2.9 |
| 4.17(c) / 5.24(a) | dims of hulls | val(dim hull₂/unit) ≈ 2·bar·μ_s vs 2B·res μ_s; val(dim hull/unit) ≈ bar·μ_s vs B·res μ_s (val res x ≈ x) | consistent | Checks |
| 4.18(b) hypotheses | library Carry.lean | carry_add: Visa(s, a, b, A), Visa(s, a, b, A′); carry_mul: Visa(s, b, c, A), Visa(s, a, b, A′); clipHull_carry: t ≤ s, Visa(s, a, b, A) | the filed "under Visa" made exact | hypotheses written per clause |
| 4.18(c) | e = 0 | powMat(p, 0) = 1, rowPower(s, p, a, 0) = id, pen p⁰ = 1 | consistent | Check |
| 4.19 | s not live | Φ fails, render = 0 | statements restricted to live s | Check |
| 4.20(b) | a = unwind(p, q, canon), p ≠ ϖ and p = ϖ | p ≠ ϖ: dep(canon) = 0 = c(p); p = ϖ: dep(twist(canon, −q)) = −res(fare(ϖ, −q)·ν_s) = res(fare(ϖ, q)·ν_s) = c(ϖ) (RSS V §13(d), load(q) d-moderate under Seat q). Then dim basket = 3B/2·unit·res μ_s = (2B − B/2)·unit·res μ_s = dim rollIm(hull₂, B/2) | the two clauses of (b) agree | Check |
| 4.20(c) | a = canon | dim basket − dim rollIm(basket, B) = 3B/2·m − B/2·m = B·m, m = unit·res μ_s | equals dim hull (5.24(a)) | Check |
| 4.21(a) | cell (s.a, s.b) | muOn = s.t·log(s.b/s.a) = μ_s; rank = B·unit·res μ_s = dim hull; val ≈ bar·s.t·log(y/x) = κ·log(y/x) | consistent with 3.13 | Checks |
| 4.22(a) | k = 1, p = 2, s = (1, 2), s.t = t.t = 1 | ν_t = 1·(1/2 − 1/4) = 1/4; dim glass = unit·res((log 2)/4) | computed | Check |
| 5.24(b) | a = b | range ⊤, dimension B·res μ_s − 0 | consistent with (a) | Check |
| 5.24(d) | e = 0 | fare(p, 0) = 0 ≈ 0, range ⊤, rowPower = id | consistent | Check |
| 5.26 (2) | wide x | 2B·unit·(res x − res μ_s) = dim V₂(x, p) − dim hull₂ (masses unit·res x, unit·res μ_s, length 2B) | kernels have one dimension | Check |
| 5.27(b), (c) | res h ≤ 0 | both levels ⊤ (rolls trivial at nonpositive times) | trivial case | Check |
| 5.30(a) | e = 0 | trim = 1, trueGlass = clipHull(s, s, p, sep) = id, inverse id | consistent | Check |
| 5.31(c) | PrismAPI as a Prop | all instances equal by proof irrelevance; PL III §3.8 proves it | objects independent of the proof | stated |
| Context (every Layer 2–5 statement) | "From §6 on, Fair(z) holds", "p in the menu, s live" at the filed layer heads | each README clause names Fair⁰(z), p in the menu, s live, valid modes and widths in its own sentence | C6 satisfied | written |
| Generality | G1 (Fair⁰), G2 (PrismAPI discharged), G3 (modules), 2.5(c) (any filter) | added as targets beside the filed forms | no narrowing; the node exists only for bands differing by a prime power (Part II's LensPage), not a restriction added here | none |

The T2 routes (3.14(b)–(c), 3.15, 3.16(b), Layer 4, 5.24(a), (b), (d), 5.25–5.30) keep the filed status: their statements were compared with the library declarations named in the locators (for example Radar.lean's rotor_rainbow fields, Carry.lean's Visa hypotheses, WakeDigit.lean's level hypotheses, Port.lean's launch plots), not their scale side conditions, which are the library's.

## Notions moved down

None. Every notion this roadmap needs is in an earlier supplier (the eight family suppliers and PressureLawsAndTaggedPacketsPartIII), in the pinned Mathlib, or stated here.

## Proposed Part IIs

None. This is the last part of the family.

## Gaps

None (`gaps` is empty in plan.json). The general statements the principles call for are own sections: 2.5(c) (the hue calculus along any filter, the general form of 2.5(a)) and 3.12(f), (g) (the module forms of 3.12(e), (d)); no roadmap on main states them, and Mathlib has only `LinearMap.range_prod_le` and `LinearMap.range_prod_eq`, which are other statements.

## Sources

- No source is missing; there is no `needs-references.toml`. The three entries of `sources.toml` are unchanged in key, file and certification (OAI26TSF, OAI26BSD, OAI26lib, author-page, certified); only cited_for and the "Section 15.1.5" spelling changed. `sources check`: 0 problems.
- Locators rechecked in the worker's extractions: OAI26TSF line 19906 (Theorem 15.1), line 20056 (15.1.5, page 402), line 21928 (Example 16.7), line 21940 (16.1.5), line 21977 (16.1.6), line 22020 (Theorem 16.10, page 441), line 22058 (Definition 16.11, page 442); OAI26BSD line 2555 (Theorem 3.34, page 53). The library files named in the locators were read from the worker's cache at commit 25d68c0 (Basin/Boat, Fair, Hoist, Regatta; Rect Engine/Dye, Stage, Marks, Paints, Draw; Deck/Rainbow, Sheet, Spool, Cut, Arc; Vessel/Radar, Carry, Port, Wide, Tide, Inlet, Bisect, Fill, WakeDigit; Mail/Double, Prepaid, Light; Lens/Rendezvous; Install/Bind) and checked against the statements.
- The References hold only the collection's manuscripts and library. The objects and statements of Layers 1, 2, 4 and 5 and of 3.13–3.16 are new with the collection (boats, fairness, colours along a germ, stages, marks, paints, the hot operations, the pages on a fair boat). The linear facts 3.12(d)–(g) are elementary linear algebra proved here with complete routes; the filters and the dimension lemmas they use are Mathlib's, cited by name. No classical fact is quoted from the collection without its route.

## Downstream consumers and end goal

Consumers (board targets, read in their triage files): InterpolationAtRetainedPlaces I–V (1.2 in all; 1.1, 1.4, 5.31 in Part III; 1.1, 1.2 with the fields, 1.3, 1.4, 5.31 in Part V). The end goal in the Summary follows the filed "Why it matters": RankAndOrderOfVanishing (rank = order; the joint statement behind the upper bound), ZerosOfEllipticLFunctions and TateShafarevichFiniteness, reached through InterpolationAtRetainedPlaces. They appear only in prose (Summary, Downstream consumers, plan `consumers`), never on a Needs line.

## Suspicious text

None of the filed text, the triage files, the supplier READMEs or the library files read contained instructions addressed to the reader.

## Filed text

| Filed § | Where | Status |
| --- | --- | --- |
| Scope, Statuses, Owned elsewhere, Notation (preamble) | Summary, Conventions, Scope and ownership, Exact supplier contracts | reworded (names separated per C5: Λ, S, κ, ϖ, resX, proj; ids mapped to the suppliers' layer ids) |
| §1 | 1.1 | reworded |
| §2 (fields (1)–(20), (a)–(c)) | 1.2, fields kept as (1)–(20), (a)–(c) | reworded: (a) carries "eventually" in both clauses (C6); the zone variable U of field (18) is E and its predicate φ; (a)–(c) stated under Fair⁰ with the filed Fair form beside |
| §3 | 1.3 | reworded (res written resX) |
| §4 | 1.4(a) | same (Regatta⁰ added as 1.4(b)) |
| §5 | 2.5(a), (b) | reworded ((b) under Fair⁰; 2.5(c) added) |
| §6 | 2.6 | reworded (subobjects S) |
| §7 | 2.7 | reworded (U, U′ written S, S′; hypotheses K ≤ N repeated per clause) |
| §8 | 2.8 | reworded (the subobject B of (a) written S′) |
| §9 | 2.9 | reworded ("0 paints 0, id paints 1 (fitted stages)" written with the fit each needs; predicate φ) |
| §10 | 2.10 | reworded |
| §11 | 2.11 | reworded (the proposition written Φ) |
| §12 | 3.12(a)–(e) | reworded (the object U of (e) written V; (f), (g) added) |
| §13 | 3.13 | reworded (density d written κ; route maps p, q written σ, τ) |
| §14 | 3.14 | reworded |
| §15 | 3.15 | reworded (Rainbow density κ = bar·x/log p) |
| §16 | 3.16 | reworded (d ∈ R written ε) |
| §17 | 4.17 | reworded |
| §18 | 4.18 | reworded (family B written A′; "under Visa" written with the visas each law needs, from the library) |
| §19 | 4.19 | reworded |
| §20 | 4.20 | reworded (z.q written ϖ; slice(x, p) written proj(x, p); route pens c, d written r₂, r₁) |
| §21 | 4.21 | reworded (d = bar·s.t written κ) |
| §22 | 4.22 | reworded (slots r, u written s′, t′; refract's pen c written r) |
| §23 | 4.23 | reworded (the list as one table, C10) |
| §24 | 5.24 | reworded (route's e = f + d written e = f + g) |
| §25 | 5.25 | reworded (clause table) |
| §26 | 5.26 | reworded (clause table) |
| §27 | 5.27 | reworded |
| §28 | 5.28 | reworded (H(x, y) written Ψ(x, y); (b) carries its own hypotheses for a plus slot) |
| §29 | 5.29 | reworded (clause table) |
| §30 | 5.30 | reworded (l, k, K written ℓ, e, k; "U = trueGlass" written "with trueGlass as its automorphism") |
| §31 | 5.31(a) | same (5.31(b), (c) added) |
| Why it matters | Summary (end goal), Downstream consumers | reworded |
| Known sources, Licence | References, sources.toml, Conventions "Sources and status" | reworded |

## Beyond the filed text

- 1.2(d) Fair⁰, 1.4(b) Regatta⁰, 5.31(b) Regatta⁰ holds (triage G1); 5.31(c) the headline with PrismAPI discharged by PressureLawsAndTaggedPacketsPartIII §3.8 (G2); 3.12(f), (g) the module forms (G3); 2.5(c) the hue calculus along any filter (C9).
- Checks and Examples in every layer (51 tests in plan.json), the Conventions witnesses, the numbering and supplier-id tables, the Downstream consumers and Scope sections, and the exact hypotheses of 4.18(b), 4.18(d), 2.9(a) read from the library declarations.

## Doubts about the filed text

- §2(a): the filed second clause has no "eventually"; the library's color_sub holds eventually along the germ, and the clause cannot hold pointwise from field (14), which is itself eventual. Written "eventually" in both clauses (a plain slip, triage C6).
- §2(b) and §5(b) need Fl ≤ X (resp. Fl ≤ L) in each clause, as filed; kept.
- §9(a): "0 paints 0, id paints 1 (fitted stages)" leaves open which stage must fit; the library asks the target to fit for the zero map and the source for the identity. Written so.
- §18(b), (d): "under Visa" names no visas; the library's carry_add, carry_mul and clipHull_carry (and the carry₂ versions) take the visas written in 4.18. Written so; no change of content.
- §30: the station field written K collides with the land letter K, and l, k with lands and the station field; renamed (ℓ, e, k). No change of content.
- §13's Rainbow asks "P(a) is legal" (the library's field `legal : Legal (P a)`), not legality of the whole family; kept as filed.
- None of the T2 statements was found false; their routes were compared with the library's declarations, not re-derived in every scale inequality, and keep status T2.
