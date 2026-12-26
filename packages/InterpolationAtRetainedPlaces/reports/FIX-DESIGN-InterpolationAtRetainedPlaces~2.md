# Repair report: FIX-DESIGN-InterpolationAtRetainedPlaces~2

The review REV-DESIGN-InterpolationAtRetainedPlaces (codex, of f39c9e7) lists five findings (F01–F05), two small corrections (C01, C02) and no format notes. Files changed: `packages/InterpolationAtRetainedPlaces/design/README.md` and `packages/InterpolationAtRetainedPlaces/design/plan.json`. `sources.toml` is unchanged: no new source is cited.

## F01 (P1) — not actionable in this package: the five suppliers are board designs that the merge order (or, for SimultaneousArithmeticRealization, the intake) places before this roadmap; whether they reach main or a content pull request first is a merge-order decision, and restating their sections here would plan them again

The finding says no readable text of the five suppliers exists. They do exist, as board designs, and every id this README cites is in them.

| supplier | where the text is | merge order | ids cited here | found |
| --- | --- | --- | --- | --- |
| HyperfiniteLengthCategories | `packages/HyperfiniteLengthCategories/design/README.md` (accepted, review of 2026-12-25) | line 528 | §§4.9–4.12 | §4.9 spaces, laws, plots, legal elements; §4.10 legality on internal types; §4.11 closure rules of legality; §4.12 packing, sections, selection |
| HyperfiniteLengthCategoriesPartII | `packages/HyperfiniteLengthCategoriesPartII/design/README.md` (accepted) | line 526 | §§1.2, 1.4, 2.6, 2.7, 4.12 | §1.2 horizon and scales; §1.4 density of scales (mids, (b)); §2.6 residue field, res additive on moderate arguments ((b)); §2.7 small types; §4.12 residue sums |
| HyperfiniteLengthCategoriesPartIII | `packages/HyperfiniteLengthCategoriesPartIII/design/README.md` (accepted) | line 529 | §§2.4, 2.7, 3.10, 3.12, 3.13, 4.15, 4.17 | all present; §3.12(a) equality of maps on elements, §3.12(c) rank–nullity, §4.17(c) dim ΠU = Σ_i dim U_i |
| RestrictionSpacesOfStationsPartII | `packages/RestrictionSpacesOfStationsPartII/design/README.md` (accepted) | line 625 | §§1.1, 1.3 (§§1.6, 3.8, 3.9, 5.19 in prose) | §1.1(a)–(c) live slots, liveness of smaller slots, moderation at d; §1.3(a)–(b) coeff, act, coord_L, surcharge log[K : ℚ] + cost + 1 and its three size bounds |
| SimultaneousArithmeticRealization | three submitted designs on the board (heads 0a2018a, 82ffd1f, d96a925), same numbering in all three | not yet placed; its Parts II–V (lines 621, 629–631) rest on it | §§2.8, 3.12, 3.13, 3.15 (§§3.15(e), 4.16, 4.17 in Scope) | §2.8 stages, positive masses; §3.12(c)–(d) demands, scripts; §3.13(c)–(e) casts, Meets, palette(x), Direct with its winner inequality score(j) ≤ −cost(win j) + L·rkey − 2L·ask + dust; §3.15(c) extra(x), (e) Audience |

The brief lets this roadmap consume roadmaps earlier in the merge order; four of the five are there, and SimultaneousArithmeticRealization is cited because the filed text cites it (filed §20, "SAR §8", "SAR §13(e)") and its own later Parts already stand in the merge order above it. None of these is a gap: each statement is planned by its owner, so no `gaps` entry is due, and "the design must plan the necessary statements" would plan those sections again, which the principles forbid. What this package could change it changed under F05: the citations are now signed per section in the Dependencies paragraphs and named on the Needs lines, with a Conventions bullet that says so. That the suppliers' texts still have to reach main or a content pull request, and that SimultaneousArithmeticRealization has to be placed, is for the intake and the merge order.

## F02 (P2) — applied

5.22, mesh coupon: "reals a_i with Value(D_i, w, E, (a_i, b_i), f, a_i) … r ≤ Σ_i (1/a_i − 1/b_i)·a_i" → "reals ρ_i, one for each cell i, with Value(D_i, w, E, (a_i, b_i), f, ρ_i) … r ≤ Σ_i (1/a_i − 1/b_i)·ρ_i; the endpoints stay those of the cell". Route step 6 and the zero-digit Check use ρ_i. The zero-digit Check gained the cell (1, 2), value 0, total 0, against the endpoint-tied reading. plan.json 5.22 updated the same way. This matches OAI26lib `Rectangle/Probe/Value.lean` `Mesh.Coupon` (OAI26lib cache, Value.lean line 36–38: `∃ E a`, `Value … (g.cell i) f (a i)`, `r ≤ ∑ i, (g.cell i).mu * a i`). Pattern search: no other place in the README uses a cell endpoint as a value (5.19's fee(v) and route weight the cells by their endpoints, correctly).

## F03 (P2) — applied

Depth Check of 5.22: "the sum is ≈ 2.587312" → "the last cell ends at 3 exactly, so its depth is ⌈2·3/0.3⌉ = 20, the depths are (9, 11, 13, 17, 20), and the sum is ≈ 2.562739 against the bound ≈ 3.037151"; it adds that rounding the endpoint up (depth 21) adds ≈ 0.024573. Recomputed: cells (3^(i/5), 3^((i+1)/5)); b_i·h/μ = 8.3049, 10.3456, 12.8879, 16.0548, 20 (exactly); contributions 0.532598, 0.522547, 0.495737, 0.520395, 0.491462. plan.json test updated. The p = 2, N = 10 value 0.720167 already used the exact last depth 200 (2·1/0.01) and stands.

## F04 (P2) — applied

Filed §16 cites "PL-IV §7" (and its Layer 5 preamble "PL-IV §7(2)–(3)"), filed §19 cites "PL-IV §7(3)"; that text is now PressureLawsAndTaggedPacketsPartIV §3.7 (the rebates, open roadmap pull request, read at its head: route steps 1–3 define meshes, panes, scanners, values and coupons and state the coupon bound). Changes: 5.16 opens with a sentence naming them as the pane and probe data of that route, and its Needs line gains `PressureLawsAndTaggedPacketsPartIV §3.7 (the pane and probe data of its route)`; 5.19's Needs line gains `PressureLawsAndTaggedPacketsPartIV §3.7 (the coupon bound of its route)` and its route says 5.22 states that bound as a theorem; 5.22's closing paragraph says it isolates that intermediate statement; Layer 5 Dependencies, Scope ("cites and does not restate") and the PressureLawsAndTaggedPacketsPartIV contracts (new §3.7 entry) follow; plan.json adds the prerequisite to 5.16 and 5.19 and §3.7 to that supplier. 5.22 and its mathematics are unchanged.

## F05 (P2) — applied differently

Signing the five suppliers' ids on the Needs lines, as asked, is refused by the section check: a scratch copy with all 58 bare citations signed gave `sections: 29 finding(s)`, every one an `UNRESOLVED: … RestrictionSpacesOfStationsPartII §1.3: no roadmap has that name` (or the same for the four others) on a Needs line (lines 311, 416, 479, 526, 654, 724, 747); the signed Dependencies paragraphs were not flagged. So: every Dependencies paragraph now carries the signed, grouped form (`RestrictionSpacesOfStationsPartII §1.3`, `HyperfiniteLengthCategoriesPartIII §§2.4, 3.10, 3.12 and 3.13`, `SimultaneousArithmeticRealization §§2.8, 3.12, 3.13 and 3.15`, …), and the Needs lines of 2.9, 3.12, 3.14, 4.15, 5.19, 6.20 and 6.21 name the suppliers without ids ("and the sections of HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII that the Dependencies of this layer list for this section"). No bare id of these suppliers is left anywhere, so none can be read as one of this roadmap's own (the 3.12 collision the review names is gone). A Conventions bullet states the form. The worker's `depgraph.supplier_edges` gives the same 21 supplier roadmaps before and after; `sign_problems` is `[]` before and after.

## C01 — applied

Conventions, "Formal statements": the common denominators of 1.2(a) and 3.14(a) are no longer listed among the statements of the planned Lean file; the bullet says they are applications of Mathlib `IsLocalization.exist_integer_multiples_of_finite` and `exists_integral_multiples`, cited by 1.2 and 3.14 and not restated there. Their README targets and routes are unchanged. No `Suggested.lean` exists at this stage.

## C02 — applied

The README locator of 1.2 already reads `exists_recast₂`; the plan's locator read `exists_recast2` and now reads `exists_recast₂`.

## Checks

Dependency check (final README):

    candidate: InterpolationAtRetainedPlaces is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartV (the intake inserts it when its design is accepted)
    depcheck: 150 roadmaps, 808 edges, 0 problem(s)

No UPWARD or CYCLE line. (A run of the same check minutes earlier gave 154 roadmaps, 812 edges, 0 problems; the counts follow the index of open heads.)

Section check (final README):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); GlobalAndLocalRegisters (#9167 at 7c69287)
    sections: 0 finding(s) against 7d33d4c85bb8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Plan: `validate_plan` returns `[]`; `design_summary`: 6 layers, 22 targets, 53 tests, 0 gaps.

Lean: this design has no `Suggested.lean`; nothing was elaborated.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.22 mesh coupon (values ρ_i) | p = 2, N = 1, cell (1, 2), k_D = 0 | Value(…, ρ) holds iff ρ ≤ 0 (5.16 Check: X = T^L, length 0); ρ = 0 gives Σ = (1 − 1/2)·0 = 0; endpoint-tied value 1 needs Value(…, 1), false | correct form distinguishes the two | ρ_i, Check added |
| 5.22 price at k_D = 0 | same | bound #(L × B)·0·(…) − r = −r ≥ 0 since r ≤ 0; cost of reading a constant 0 | consistent | none |
| 5.22 route step 5 | p = 3, N = 5, h = 2, μ = 0.3 | h·N·err + μ(1 − 1/p) = 2·1.228655 + 0.2 = 2.657309 ≤ 3.037151; each depth·μ ≤ b_i·h + μ (last: 6 ≤ 6.3) | holds | none |
| 5.22 depth Check | (2, 10, 1, 0.01); (3, 5, 2, 0.3) | 0.720167 ≤ 0.752897 (last depth 200 exact); depths (9, 11, 13, 17, 20), 2.562739 ≤ 2.657309 ≤ 3.037151; with depth 21 at the end 2.587312 | first value stands, second corrected | value and depths |
| 5.16/5.19 citation of PressureLawsAndTaggedPacketsPartIV §3.7 | its head | §3.7 (a) Rebates(G) under the prism statement for setups with the flow laws and Probing, (b) without it; route steps 1–3 hold meshes (err = p^(1/N) − 1), panes, values, coupons and the bound #(L × basis)·k·(h·log p·(1 + err) + μ) − r, the bound of 5.22 | cited section states what is used, in its route | citation restored |
| Contract line PressureLawsAndTaggedPacketsPartIV §3.7 | its Statement | "for a number field F, a scene S and a setup G over (F, S) whose flow satisfies the flow laws and which has Probing" | matches | entry added |

## Filed text

| filed section | here | disposition |
| --- | --- | --- |
| §9 | 2.9 | reworded as before; the Needs item "RSS-II §3" (RestrictionSpacesOfStationsPartII §1.3) is now named on the Needs line and signed in the Dependencies (F05) |
| §12 | 3.12 | same form change for RestrictionSpacesOfStationsPartII §1.3 (F05) |
| §14 | 3.14 | same form change for RestrictionSpacesOfStationsPartII §1.3 (F05) |
| §15 | 4.15 | same form change for RestrictionSpacesOfStationsPartII §1.1 and HyperfiniteLengthCategories §§4.9–4.11, HyperfiniteLengthCategoriesPartII §§1.2, 1.4, 2.6, HyperfiniteLengthCategoriesPartIII §§2.4, 3.10, 3.12, 3.13 (F05) |
| §16 (with the Layer 5 preamble) | 5.16 | reworded; the filed citation "PL-IV §7" (preamble "PL-IV §7(2)–(3)") is carried as PressureLawsAndTaggedPacketsPartIV §3.7, the number that text has now (F04) |
| §19 | 5.19 | reworded; the filed citation "PL-IV §7(3)" is carried as PressureLawsAndTaggedPacketsPartIV §3.7, beside 5.22 (F04); RestrictionSpacesOfStationsPartII §1.3 form change (F05) |
| §20 | 6.20 | same form change for SimultaneousArithmeticRealization §§2.8, 3.12, 3.13, 3.15 (F05) |
| §21 | 6.21 | same form change for HyperfiniteLengthCategories §§4.9–4.12, HyperfiniteLengthCategoriesPartII §§2.7, 4.12, HyperfiniteLengthCategoriesPartIII §§2.7, 3.12, 4.15, 4.17 (F05) |

## Beyond the filed text

- A Conventions bullet saying how the five suppliers are cited on the Needs lines and in the Dependencies.
- The zero-digit Check of 5.22 now carries the one-cell coupon with value 0 against the endpoint-tied reading; the depth Check lists the depths and the size of the rounding error.

## For the maintainer

- F01 cannot be closed by this package: HyperfiniteLengthCategories I–III and RestrictionSpacesOfStationsPartII are accepted board designs with no content pull request, and SimultaneousArithmeticRealization has three competing submitted designs and no merge-order line. When any of them gains a content pull request, its citations can move onto the Needs lines in the signed form. If F01 is raised again, a human decides.
- The submitted SimultaneousArithmeticRealization designs cite grids, rolls and palettes from SimultaneousFeasibilityOfPricesPartII §0.x, while this roadmap (as filed) cites them from SimultaneousFeasibilityOfPrices §§1.1–1.7. Both owners describe the same family vocabulary; which roadmap keeps it is settled between those two roadmaps, and this roadmap's 6.20 follows the result.
- No name that other roadmaps cite changed. 5.22's coupon now names its values ρ_i; no other roadmap cites that letter.
