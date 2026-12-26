# Design report: DESIGN-InterpolationAtRetainedPlacesPartIV

Deliverables:
- `packages/InterpolationAtRetainedPlacesPartIV/design/README.md`: 28 sections in six layers.
- `packages/InterpolationAtRetainedPlacesPartIV/design/plan.json`: 28 targets and one gap entry. The gap is planned in this roadmap as 0.27.
- `packages/InterpolationAtRetainedPlacesPartIV/sources.toml`: the same two certified entries, with cited_for updated; `sources check` reports 0 problems.

## What the design covers

The design carries all twenty-six filed sections, at the filed generality and with the filed statuses, in the five filed layers. It adds the general statements G3 (as 0.27, in a new Layer 0) and G1–G2 (as 5.28) that the triage asks for. Section ids follow the family convention (triage C1): filed §k is L.k, L its layer, with clause letters and numbered fields kept. So the ids InterpolationAtRetainedPlacesPartV cites (§§3(c), 6(d), 11, 13, 15, 15(c), 16(c), (d), (g), 17(a), (d), 19, 26, 26(1)) are 1.3(c), 2.6(d), 2.11, 3.13, 4.15, 4.15(c), 4.16(c), (d), (g), 4.17(a), (d), 5.19, 5.26 and 5.26(1). The Conventions give the table.

| Layer | Sections | Subject |
| --- | --- | --- |
| 0 | 0.27 | the second isomorphism theorem for zones of a length category (G3) |
| 1 | 1.1–1.3 | boxes and blends with radix decoding; mixing lines; radix packing, the cap, recovery and no loss of a zip (standard) |
| 2 | 2.4–2.11 | the ceiling; dim axis(x) = unit·res x; the width rule and the scope law; the last seat and Canopy; the strip package; trimming; the vertical maps and the stub printing; **the sections theorem** |
| 3 | 3.12–3.14 | steps and the doubling bound (Ruzsa in the flow's form); benches and late desks; reflection |
| 4 | 4.15–4.18 | colours at a desk; colours, tints and echoes on a bench; readings along benches; detection |
| 5 | 5.19–5.26, 5.28 | lamps, notes, marks; ribbons and castLine (ev, br, resX); their laws; joint evaluation; the cold printing; masks; carts; **the cold-slot theorem**; both theorems for every run with OffBook (G1, G2) |

## Decisions

- **Family suppliers not yet admitted.** InterpolationAtRetainedPlaces and its Parts II and III have triages only: no design, no place in `merge-order/ORDER.txt`, no pull request, not on main. This part rests on them throughout: runs, cables, axes, Starry, Span, Colored and Guard come from Part III; OffBook, NilSale, adverts and keys from Part II; spectrum wires and restriction systems from Part I. The filed text and the triage make them suppliers ("This part needs no later part"). Restating two whole roadmaps here would plan them twice. So the design cites them in the family form, L.k with the layers their triages fix: Part I 1 = §§1–4, 2 = §§5–11, 3 = §§12–14, 4 = §15, 5 = §§16–19, 6 = §§20–21; Part II 1 = §§1–9, 2 = §§10–15, 3 = §§16–19, 4 = §§20–27, 5 = §§28–34; Part III 1 = §§1–2, 2 = §§3–10, 3 = §§11–12, 4 = §§13–19, 5 = §§20–26.
  - Precedent: RestrictionSpacesOfStationsPartVI, HyperfiniteLengthCategoriesPartIII and GlobalAndLocalRegistersPartIV did the same.
  - On Needs lines these suppliers, like HyperfiniteLengthCategories I–III and RestrictionSpacesOfStationsPartII, are written without the section sign and with the roadmap's name before every id. Those four have accepted designs and are in ORDER, but they are not in an open pull request or on main. The other suppliers (open new-roadmap pull requests) are cited with the sign, and the section check read them at their heads.
  - The intake must place this roadmap after all of them; see Risks.
- **G3 as 0.27.** HyperfiniteLengthCategoriesPartIII (its board design) has quotients (3.14), modularity (2.7(d)) and the bijectivity criterion (3.13(a)), but no second isomorphism theorem. That roadmap is not on main, so by the gap rule the statement is planned here, in a section that says it belongs beside HyperfiniteLengthCategoriesPartIII 3.14. The plan has a gap entry with supplier this roadmap and section "Layer 0: The second isomorphism theorem in a length category (0.27)". 2.9 cites 0.27(c) as the disjoint case. The new Layer 0 comes first because 2.9 needs it; the id 27 is above the filed range, as HyperfiniteLengthCategoriesPartIII did with 0.21.
- **G1 and G2 as 5.28.** (a) Bound and Span for every run with OffBook; (b) Guard for every run with OffBook; (c) a coloured printing for every run with OffBook. The route uses PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9(d) (I read both: "PrismAPI holds", "WAPI holds") and the NilSale theorem of InterpolationAtRetainedPlacesPartII (its filed §32, 5.32 in the family form), which I read in its filed text: under OffBook and PrismAPI, NilSale(z). The filed 2.11 and 5.26 stay as filed, under the instance arguments, and the README says that they and 5.28 imply each other. The Conventions say once that every PrismAPI/WAPI clause of Layers 2–5 holds without them.
- **C5 corrections.**
  - logUnit, base and slide are cited to InterpolationAtRetainedPlacesPartII 1.9, not defined again (2.5, 2.7).
  - strut(table A) = track A and slide = track(natMat) are cited to InterpolationAtRetainedPlacesPartIII 1.1(c), beside RestrictionSpacesOfStationsPartIII §2.7(b) (2.6(f), (g)).
  - "n exceeds every standard power of v(sharp)" is cited to RestrictionSpacesOfStations §1.7(c), T⁴ ≺ n (2.6(f)).
  - step is cited to RestrictionSpacesOfStationsPartII 1.2(d), and Strip to RestrictionSpacesOfStationsPartV §2.9 (2.8).
  - The flow laws of 3.12(b) are the first clause of PressureLawsAndTaggedPacketsPartIV §2.3(a), which I read: "The flow of the setup of every kit satisfies the flow laws". It carries no WAPI, so 3.12(b) carries none (R7 of the triage does not arise).
- **C6 renames.** Pass(d, f) of the benches is Steps(d, f); the restriction is resX(s, t) (RestrictionSpacesOfStationsPartII's name); pad is stepPow. The other collisions (Box, duo, mark, dye, paint, zip, Tight/Tight_b, wash, Guard, vert, tail, the homonyms in other roadmaps) are listed once under "Words with other meanings".
- **C7.** Every statement carries its hypotheses. 4.16(a) has no OffBook. 5.22(a) has no WAPI. 5.25(b) assumes neither Starry nor WAPI. 5.24(a)–(b) are stated for any length category. 3.13(b) and the existence clause of 3.13(c) assume OffBook, and the latter PrismAPI too.
- **No `Suggested.lean`** is a deliverable of this lane, and the README backticks no name of its own. Backticked names are Mathlib's, each checked at the pin (Exact supplier contracts).

## Adversarial pass

The first 0.27 row and the first 5.24(a) row are Python brute force (scratch `tools/brute.py`); the rest by hand. "lib" means I read the declaration in the cached OAI26lib file named.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.27(a)–(b) | all 256 pairs of subspaces of 𝔽₂³ | dim(Y⊔T) − dim T vs dim Y − dim(Y⊓T); kernel of Y → (Y⊔T)/T vs Y ⊓ T | 0 failures | none |
| 0.27(c) | Y = T a line of K² | (Y⊔T)/T = Y/Y, dim 0; the map is 0 on a line | needs Y ⊓ T = ⊥ | Check added |
| 0.27 | distinct lines of K² | dim (Y⊔T)/T = 2 − 1 = 1 = 1 − 0 | holds | Check |
| 1.1(a) Box.add | x = y = (1) | ‖x+y‖ = 2 > e⁰ = 1, ≤ e¹ ≈ 2.718 | the +1 is needed | Check |
| 1.1(a) Box.zero | u = −0.1, u = 0 | e^−0.1 ≈ 0.905 < 1 forces 0; at u = 0 the coordinate 1 is allowed | strict u < 0 needed | none |
| 1.1(b) | k = 2, w = 0, coords −1, 0, 1 | 2e⁰ = 2 < 4; residues 3, 0, 1 ↦ valMinAbs −1, 0, 1 | holds; least nonnegative gives 3 | Check |
| 1.1(b) strictness | k = 2, w = log 2, coords ±2 | 2e^w = 4 = 2^k; 2 ≡ −2 mod 4 | fails at equality | Check |
| 1.1(b) vs two's complement | k = 2, residue of 2 | valMinAbs = 2 (2·2 = 4 ∈ (−4, 4]); toInt(10₂) = 2 − 4 = −2 | differ only at 2^(k−1); agree where (b) decodes | Conventions witness |
| 1.1(b) at k = 1 | w < 0 only | 2e^w < 2 iff w < 0, then Box forces 0 | degenerate, consistent | none |
| 1.1(c) | T empty; w = 0 | lines are empty families, ent = 0 ≤ 0; bound #T·2/n | holds | none |
| 1.2(c) | M = 1, M = 2·1, line (1) | 1 is 0-guarded; 2·1 is log 2-guarded; 2 > e⁰ | Budgeted(2·1, 0) fails | Check |
| 1.2(d) | k = 2 | 4 ≡ 0 mod 4 | strut(2^k·1) = 0 | none |
| 1.3(a) | m = 3, u = 0, c = ±1, ±2 | 3|c| ≤ 3 iff |c| ≤ 1 | holds | none |
| 1.3(b) | u = w = 0, m = 55, k = 12; k = 11 | log 55 ≈ 4.007; 8.007 ≤ 8.318; 7.62 < 8.007; nine values x + 55y ∈ [−56, 56] distinct | holds; k = 11 outside hypothesis | Check |
| 1.3(b) | m = 2, u = 0 | 1 + 2·0 = −1 + 2·1; log 2 < 4 | hypothesis u + 4 ≤ log m excludes it | Check |
| 1.3(d) arithmetic | W = 0 | max(w₁, w₂) = nW − n·fold ≤ nW; radius nW + 1 = 1 ≥ 0; bound #T·3/n | holds, nonnegative | none |
| 1.3(f) arithmetic | n = 100, fold = 0.1, x = 0.05, log m = 5, y = 0.01, k = 8 | n(x − fold) + 4 = −1 = log m − 6; max(−5, −9 + 5) + 4 = 0 ≤ 8·log 2 ≈ 5.545; ny + log m = 6 ≤ k log 2 + 1 ≈ 6.545 | (e)'s hypotheses hold as derived | none |
| 2.4(d) | x = 0 | dim axis(0) ≤ unit·res 0 = 0 | axis(0) = ⊥ | none |
| 2.5(a) | m = 1 | logSize 1 = 0 forces x = 0; reduces to unit·res y ≤ dim axis(y) | consistent with (b) | Check |
| 2.6(g) | Size(x + y) | join ≤ axis(x + y), dim unit·(res x + res y) | equality; consistent | Check |
| 2.6(d) | Strip x | 0 ≤ x ≤ bar ≤ bar² = master | holds (bar ≥ 2) | none |
| 2.7(b) | n = 1, 3, 10 | L = 1, 4, 14; L·log 2 ≈ 0.693, 2.773, 9.704 ≥ n − 1 = 0, 2, 9 | holds | Conventions witness |
| 2.7(b) variant | base^rolls in place of base^(rolls−1) | inequality becomes n ≤ 1 | false for n ≥ 2 | Check |
| 2.8(b) | (y, bar − y, bar) | dim v(bar) = unit·(res y + res(bar − y)); meet dim ≤ 0 | holds | Check |
| 2.8(c) Pass vs Ready | Pass(x, x, 2·1) | ht(2·1) = log 2/n tiny; x + log 2/n > x; ≤ bar | Ready must compare with bar | Check |
| 2.8 fields vs library | lib Sec/Hem.lean Bound | unit_nonneg, bound, dim, height, track, split = (1)–(6), with ≤ₐ and =ₐ at sharp | agree | none |
| 2.9 | K², Y = ⟨e₁⟩, T = ⟨e₂⟩ and ⟨e₁ + e₂⟩ | (a, b) ↦ (a, 0); (a, b) = (a − b)e₁ + b(e₁ + e₂) ↦ (a − b, 0) | baste depends on T | Check |
| 2.9 vs library | lib Sec/Crochet.lean | via = (B, Y ⊔ T, T); access needs Y ⊓ T = ⊥; baste_eq needs f(X) ≤ Y | agree | none |
| 2.10(b) | m = 1 | x ≈ 0, dim V(x) = 0; vx(y, w, 1) bijective iff dims equal | consistent | Check |
| 2.10(d) | RSS II 3.8 clauses (1)–(9) | nine clauses each mapped to a Bound field, ⊥, (a), the crop, (b) | complete | none |
| 2.11 vs library | lib Sec/Sections.lean | hem_bound fields; span = ⟨star_on, ⟨scope_sheet, seat_covers⟩, stub, page⟩ under PrismAPI, OffBook | agree | none |
| 3.12(b) | g = 0 | tOh = 0; (b) reads ent(call) ≤ ent(call + call′) | is PL V §1.2(d) | Check |
| 3.13(a) | f = 0 | Off(d, 0) for all d; basic set {Late} | consistent | Check |
| 3.14(b) | g = 0 | listen = 0 ≲ 0, ZeroCue(0) | consistent | Check |
| 4.15(c) radius | k = 4, w = 1 and 1.1 | 2e² ≈ 14.78 < 16; 2e^2.1 ≈ 16.33 > 16 | hypothesis binding | none |
| 4.16(b), (d), (e) | loud ≥ 1 | 5·loud + 1 ≤ 6·loud | difference radius fits | Check |
| 4.18(d) | I empty | Σ μ = 0 forces x = 0, axis(0) = ⊥ | vacuous, consistent | Check |
| 5.19(a) | band (1, 2), t = 1; t = 2·bar | μ = log 2 ≈ 0.693 < 1; 2·bar ≤ bar² but > bar | Lamp ⊊ Spot | Checks |
| 5.20(b)–(c) | y = μ_s | dim ribbon ≥ dim V(x) = dim of a graph out of V(x) | consistent | Check |
| 5.20(d) | t = s | resX(s, s) = ev(s, μ_s) = id | consistent with 5.23(a) | Check |
| 5.21(b) | A = 0 | br(s, 0) = 2·br(s, 0) = 0; dim X(s) = unit·log 2 > 0 | Full needed | Check |
| 5.22(c) | I empty; one lamp at μ_s; one lamp, res x > res μ_s | 0 = unit·min(res x, 0) (res x ≥ 0); rank id = unit·res μ_s; kernel of dim unit·(res x − res μ_s) > 0 | holds; reach hypothesis of (b) needed | Checks |
| 5.22 vs library | lib Bl/AllCast.lean | reach_only, reach_rank take [HFinite I]; concert gets it from small_hFinite | (c) needs no extra hypothesis | route sentence |
| 5.23(a) | band (1, 2), t = 1, x = 1.5 | log 1.5 + log(4/3) ≈ 0.4055 + 0.2877 = 0.6931 = log 2 | dims match | Check |
| 5.24(a) | all 25 pairs of relations on 𝔽₂ (subspaces of 𝔽₂²), every element a sample | 3 pairs satisfy the hypotheses; all have R = T | 0 failures | none |
| 5.24(a) | X = 0, Y = K, no samples, R = 0 × K, T = ⊥ | 0 + 0 ≤ 1; R ≠ T | sample(0) needed | Check |
| 5.24(a) | X = Y = K, graph of 2x; T = K × K | 0 + 1 ≤ 1, R = T; 1 + 1 > 1 | holds; hypothesis excludes T = K² | Check |
| 5.24(b) | f = id on K | vert T = 0 = ker f; dim X + 1 − 1 ≤ dim R | gives dim X ≤ dim R | none |
| 5.25(c) | the zero cart | br(s, 0) = 0; targetCart = castBox × ker ev | vert = ker ev | Check |
| 5.26 vs library | lib Bl/Guard.lean | Colored fields: the three pages, sale, ev_card, br_card, cart, guard_MM = (1)–(6); blues: Span → NilSale → ∃ q, Colored q | agree | none |
| 5.28 | PrismAPI, WAPI | PL III §3.8 "PrismAPI holds" (T2); §4.9(d) "WAPI holds" (T1) | instances discharge | new section |
| Context (C7) | each clause of Layers 2–5 | hypotheses repeated per clause; Starry stated where 5.19(d) is used | in scope | none |

## Notions moved down from later roadmaps

None. 0.27 belongs with HyperfiniteLengthCategoriesPartIII, which is earlier in the merge order but not on main; it is planned here by the gap rule (Decisions), not moved down.

## Proposed Part IIs

None.

## Gaps

One entry, planned in this roadmap:
- slug `second-isomorphism-theorem-length-category`, supplier InterpolationAtRetainedPlacesPartIV, section "Layer 0: The second isomorphism theorem in a length category (0.27)";
- needed by 2.9 and stated as 0.27.

## Sources

- `sources.toml` keeps OAI26TSF and OAI26lib, both certified author-page entries for commit 25d68c0. Only cited_for changed: OAI26TSF is cited in "Scope and ownership"; OAI26lib in every section. `sources check`: 0 problems.
- Locators rechecked in the worker's extractions.
  - OAI26TSF running heads: "Finiteness of Tate–Shafarevich groups 399" at line 19895, "… 407" at line 20304, "398 …" at line 19847.
  - OAI26TSF headings: Theorem 15.1 at line 19906 (page 399); Definitions 15.2, 15.3 at lines 19918, 19925; §15.1.3 and Definitions 15.5, 15.6 at lines 19954, 19970, 19985 (page 400); §15.1.4 and Definition 15.8 at lines 20017, 20024 (page 401); §15.2 at line 20276 (page 406); its three paragraphs at lines 20348, 20373, 20433 (pages 407–409); §8.2 at line 8440 (page 171); §8.2.3 at line 8759 (page 177).
- The library files were read from the worker's cache at commit 25d68c0: all 45 restated files are there, and I read Sections.lean, Guard.lean, Crochet.lean, Headroom.lean, LastSeat.lean, Hem.lean, FullHouse.lean and AllCast.lean in full for the rows above. The Locators lines carry the declaration lists of triage C2, by file.
- **Sources I could not read:** none. No `needs-references.toml` is written.
- **References and new statements.** The two OpenAI texts are the only entries of `## References`. I take as new with them all objects of Layers 1–5 (lines on panels, zips, axes, the strip package, benches, swabs and echoes, lamps, ribbons, castLine, jazz, club, casts and carts) and their statements.
  - Classical facts are cited to Mathlib or to supplier roadmaps, not to the source: least absolute residues (`ZMod.valMinAbs_spec`), floors (`Nat.lt_floor_add_one`), filters of directed preorders (`Filter.eventually_atTop`, `Filter.atTop_neBot`), invertibility of injective square matrices (`Matrix.mulVec_injective_iff_isUnit`), and Ruzsa's inequality in the flow's form (PressureLawsAndTaggedPacketsPartV §1.2(e)).
  - The second isomorphism theorem (0.27) is proved here with a complete route; its classical counterpart is `LinearMap.quotientInfEquivSupQuotient`. I fetched no textbook for it.

## Ownership against open work

- `roadmaps grep -i --fixed --readme-only` over main and all open roadmap pull requests at their heads:
  - castLine, "strip package", "cold printing", `quotientInfEquivSupQuotient`: no match.
  - ColdPage: only the RestrictionSpacesOfStations family, which defines the page; this roadmap proves it for its plates.
  - "second isomorphism": other senses only (BelyiMaps, BordismFormalGroups and others; free products, formal groups, Hecke stacks).
  - valMinAbs: main roadmaps that use Mathlib's lemma for other purposes.
  - "Ruzsa inequality": additive-combinatorics roadmaps; the flow form is PressureLawsAndTaggedPacketsPartV §1.2(e), cited.
- The board's designs and packages (grep of every design README and package README): no other owner of the strip package, trimming, castLine, the cold printing or the second isomorphism theorem for length categories. The "second isomorphism" hits are Geraghty's R = T and a base-change isomorphism.
- `roadmaps overlaps InterpolationAtRetainedPlacesPartIV` answers that no such roadmap exists on main or in an open pull request; there is no second copy or dropped id to report for it.
- Every cited id of the open-PR suppliers exists at its head. I checked the headings with `roadmaps show`: PressureLawsAndTaggedPackets 1.7–1.9, 2.1, 2.3, 2.5; Part III 3.7, 3.8, 4.9; Part IV 1.1, 2.3; Part V 1.1, 1.2; RestrictionSpacesOfStations 1.3, 1.6, 1.7, 5.18, 5.19; Part III 2.7–2.9; Part V 2.9; GlobalAndLocalRegisters 3.9, 5.13; ActivationOfProjectedProductsPartII 1.2.
- No declaration of a roadmap I can read is given a fully qualified name here; the plan's proposed names are proposals only.

## Dependency check

```
candidate: InterpolationAtRetainedPlacesPartIV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 153 roadmaps, 801 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The placement after RestrictionSpacesOfStationsPartV reflects only the suppliers the check can see (those cited with the sign). The intake must also place this roadmap after the suppliers cited without the sign: HyperfiniteLengthCategories I–III, RestrictionSpacesOfStationsPartII, and InterpolationAtRetainedPlaces with its Parts II and III. It must come before InterpolationAtRetainedPlacesPartV.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e); RestrictionSpacesOfStations (#9131 at 6d21986); GlobalAndLocalRegisters (#9167 at 7c69287); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba)
sections: 0 finding(s) against 534006412f8d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Both checks were run again on the final README:

```
candidate: InterpolationAtRetainedPlacesPartIV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 152 roadmaps, 788 edges, 0 problem(s)
sections: 0 finding(s) against 534006412f8d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The section check read the same nine open heads as above. The counts of roadmaps and edges differ between runs because the index of open pull requests was refreshed in between; both runs exit 0.

Other checks:
- `roadmaps resolve` on the README: no Lean name unresolved. The cross-roadmap leads are InterpolationAtRetainedPlaces, its Parts II and III, and HyperfiniteLengthCategoriesPartIII ("no roadmap on main or in an open pull request"), the expected board-only suppliers.
- Every backticked Mathlib name was read at the pin: `ZMod.valMinAbs_spec` (Data/ZMod/ValMinAbs.lean:82), `Nat.lt_floor_add_one` (Algebra/Order/Floor/Semiring.lean:63, namespace Nat), `Filter.atTop_neBot` (instance, Order/Filter/AtTopBot/Basic.lean:67), `Filter.eventually_atTop` (same file, line 80), `Matrix.mulVec_injective_iff_isUnit` (LinearAlgebra/Matrix/NonsingularInverse.lean:358, over a field), `LinearMap.quotientInfEquivSupQuotient` (LinearAlgebra/Isomorphisms.lean:116, namespace LinearMap), `Chebyshev.tendsto_theta_div_atTop` (NumberTheory/LSeries/WeakPNT.lean:98, namespace Chebyshev).

## Downstream consumers and end goal

- InterpolationAtRetainedPlacesPartV cites §§3(c), 6(d), 11, 13, 15, 15(c), 16(c), (d), (g), 17(a), (d), 19, 26 and 26(1) (its triage), all carried with these ids. 5.28(c) is the composition its performance makes.
- InterpolationAtRetainedPlacesPartIII names this part's §§11 and 26 in prose as the proofs of its contracts; it must keep them in prose, or Part III ↔ Part IV is a cycle.
- RestrictionSpacesOfStationsPartVI takes the three pages as fields of its §1.2 and does not prove them.
- The Summary's end goal follows the filed "Why it matters": ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, reached through InterpolationAtRetainedPlacesPartV.

## Risks for the reviewer and the intake

- **The family suppliers are not admitted** (Decisions). Every Layer cites InterpolationAtRetainedPlacesPartII or Part III. Their ids are the ones their triages recommend; no design carries them yet. If a design renumbers a section, the citations here map one to one through the Conventions bullet "The family's suppliers". The same question was raised for RestrictionSpacesOfStationsPartVI and GlobalAndLocalRegistersPartIV and left to human order; no edit of this design can admit them.
- **T2 statements** (2.4–2.6, 2.7(a), 4.16–4.18, 5.22, 5.25(a)–(b), and the scale comparison of 5.19(a)) rest on the library's comparisons of scales. Their routes name the library's steps and are not presented as T1.
- The manuscript and the library are machine-written and unrefereed; they serve as locators and comparisons only.

## Beyond the filed text

- 0.27, the second isomorphism theorem for zones (triage G3), with Layer 0.
- 5.28, both theorems and a coloured printing for every run with OffBook (triage G1, G2), and the Conventions sentence that every PrismAPI/WAPI clause holds without them.
- The comparisons with RestrictionSpacesOfStationsPartIII §§1.3(a), 1.5(a) (triage C4) and with BooleanCircuitsAndBitArithmetic §4.2 (the residue of 2^(k−1)).
- The Conventions witnesses (least absolute residue, ≲ forgiving tiny excess, the floor of logUnit), the list of words with other meanings, and the junk values.
- The Checks of 0.27, 1.1–1.3, 2.5–2.10, 3.12–3.14, 4.16, 4.18, 5.19–5.25, and the worked examples of each layer.
- The supplier contracts, the downstream consumers and the scope section, which arrange the filed "Owned elsewhere" list and the filed manuscript differences (1)–(9) with printed page locators.

## Doubts about the filed text

No filed statement seems false to me, and no status is contradicted by the declarations I read. Plain slips corrected, each a citation moved to the section that states the fact, with the content unchanged:
- §1's "BooleanCircuitsAndBitArithmetic §4(b)": that roadmap's two's-complement section is its §4.2.
- §6(f)'s "n exceeds every standard power of v(sharp)" (filed: RSS II §2(d)): RestrictionSpacesOfStations §1.7(c), T⁴ ≺ n (triage C5).
- §8(c)'s "step as in RSS V §9(b)": step is RestrictionSpacesOfStationsPartII 1.2(d); RestrictionSpacesOfStationsPartV §2.9(b) supplies Strip (triage C5).
- §§5(a), 7: slide, logUnit and base are cited to InterpolationAtRetainedPlacesPartII 1.9, not defined again (triage C5).

Observations, no change:
- §22(a) is filed "without WAPI". In the library, x_dim_sum sits in a variable block that also declares [z.Starry] and [Spectrum.WAPI]. Whether the declaration takes WAPI depends on Lean's inclusion of instance variables. The statement holds without it (HyperfiniteLengthCategoriesPartIII 4.17(d) with 5.19(d)), and WAPI is proved in any case. Carried as filed.
- The filed status line says every restated theorem has a declaration with a closed term at its Source line. I checked this for the eight files named under Sources, not for all 45; the status stays as filed.

## Suspicious text

None. The filed text, the triage and the supplier texts I read contain no instruction addressed to the worker.

## Filed text

| Filed section | Here | Status of the carry |
| --- | --- | --- |
| Scope: the two theorems, the five parts, the headline and its six hypotheses | Summary; Scope and ownership ("Not treated here") | reworded; the six hypotheses as filed, with the ids their designs carry where one exists (SimultaneousArithmeticRealizationPartV §5.24(c), SimultaneousNearMinimizers 4.21, GlobalAndLocalRegisters §5.15(d)) and the family's section numbers otherwise |
| What this part supplies to RestrictionSpacesOfStations | Downstream consumers; 5.26(1) | reworded; RestrictionSpacesOfStationsPartVI's fairness is its §1.2 (filed: §2), following that roadmap's own numbering |
| Deep terms and instance arguments | Conventions, Instance arguments | reworded; the prime number theorem is cited at Mathlib `Chebyshev.tendsto_theta_div_atTop` in the Scope (filed: PL I §15(b)), as PressureLawsAndTaggedPackets' triage identifies it |
| Statuses (T1, T2) | Conventions, Sources and statuses; each section's Status line | reworded; every status as filed |
| Owned elsewhere and not restated | Scope and ownership ("Stated by other roadmaps"); Exact supplier contracts | reworded; ids in the L.k form of each supplier; the C5 citations moved to their homes |
| Notation | Conventions, Notation and Words with other meanings | reworded; res(s, t) is written resX(s, t), and Pass(d, f) of §13 is Steps(d, f) (C6) |
| Manuscript (differences (1)–(9)) | Scope and ownership, Comparisons | reworded; cited by printed number and page, not by LaTeX line |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded |
| §4 | 2.4 | reworded |
| §5 | 2.5 | reworded; slide cited to InterpolationAtRetainedPlacesPartII 1.9 |
| §6 | 2.6 | reworded; route of (f) cites RestrictionSpacesOfStations §1.7(c) and InterpolationAtRetainedPlacesPartIII 1.1(c) (C5) |
| §7 | 2.7 | reworded; logUnit and base cited to InterpolationAtRetainedPlacesPartII 1.9 |
| §8 | 2.8 | reworded; pad named stepPow; step cited to RestrictionSpacesOfStationsPartII 1.2(d) |
| §9 | 2.9 | reworded; its bijectivity cited to 0.27(c) |
| §10 | 2.10 | reworded |
| §11 | 2.11 | same statement, reworded |
| §12 | 3.12 | reworded; the Classification kept |
| §13 | 3.13 | reworded; Pass(d, f) written Steps(d, f) |
| §14 | 3.14 | reworded |
| §15 | 4.15 | reworded |
| §16 | 4.16 | reworded; (a) without OffBook, (b)–(g) with it, as filed |
| §17 | 4.17 | reworded |
| §18 | 4.18 | reworded |
| §19 | 5.19 | reworded |
| §20 | 5.20 | reworded; res(s, t) written resX(s, t) |
| §21 | 5.21 | reworded |
| §22 | 5.22 | reworded |
| §23 | 5.23 | reworded |
| §24 | 5.24 | reworded |
| §25 | 5.25 | reworded; the advert of (b) renamed h so that f names only the cart |
| §26 | 5.26 | same statement, reworded; fields (1)–(6) kept |
| Why it matters | Summary (end goal) | reworded |
| Known sources | References; sources.toml | reworded; cited by printed number and page, library by file and declaration |
| Licence class of the sources | sources.toml (author-page, Apache-2.0) | carried in the manifest |
