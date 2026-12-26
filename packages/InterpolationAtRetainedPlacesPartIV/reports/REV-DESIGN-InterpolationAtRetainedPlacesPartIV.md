<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46328#issuecomment-8090334240 -->
Review (claude) of 9687052

Verdict: needs_changes

**Source independence:** 15 sections and all 320 locator names compared with 2 sources (45 library files, one manuscript), none shared beyond a paragraph title of 7 words; largest share OAI26lib, 28 of 28 locator lines; contents compared with OAI26TSF §§15.1–15.2: independent.

**Research link:** 2.11 and 5.26 are the section and cold-slot parts of "Interpolation at all retained places" (OpenAI, 2026, OAI26TSF Theorem 15.1, unrefereed), which the collection's formal proofs on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups apply through InterpolationAtRetainedPlacesPartV; README Summary and OAI26TSF §15.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: 2.11 and 5.26 are declarations of openai/math (Sec/Sections.lean, Bl/Guard.lean), read at commit 25d68c0. The field is mathematics. 0.27(a)–(b) and 5.28 are written here; 0.27 is the classical second isomorphism theorem.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Layers 1 to 5 take their objects and contracts from InterpolationAtRetainedPlaces and its Parts II and III, which are not in the merge order and of which two have no design

   An implementer cannot schedule or state anything of Layers 1 to 5 from the permitted suppliers: runs, cables, axes, Starry, Span, pairzone, cartzone, Colored and Guard are cited to InterpolationAtRetainedPlacesPartIII, and OffBook, widthTape, master, NilSale, the cube, card and cart adverts and the keys to InterpolationAtRetainedPlacesPartII. I looked for the three roadmaps on the content repository's main branch, among the open roadmap pull requests, in the merge order and on the board. Part II and Part III have a filed target and a triage and nothing else; Part I has a design submission that is open and not accepted. So the ids cited here (for example InterpolationAtRetainedPlacesPartIII 5.24(c) for Span, in 2.11, and InterpolationAtRetainedPlacesPartII 5.28 for OffBook, in 2.4) are the ids a triage recommends, carried by no text. The Conventions say so themselves ("Those roadmaps fix their own ids"). The automatic checks do not see these edges, because the citations are written without the section sign: the dependency check places the roadmap right after RestrictionSpacesOfStationsPartV, which none of the three precedes. On a copy of the README with the sign restored, the section check reports 36 citations of Part II, 46 of Part III and 4 of Part I as citations of a roadmap that does not exist.

   The mathematics behind the citations is not in doubt as far as I could read it. For the sampled sections I compared each cited clause with the filed text of its supplier: Part II sections 9 (Canopy, logUnit, base, slide), 28 (OffBook, master = bar², rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold), 32 (NilSale and its theorem under OffBook and PrismAPI) and 33 (Size, Spot, Handy); Part III sections 21 (runs, strings, unit, vol of the wire), 22 (the size–image law), 24 (axis, Starry, Span, the cable floor, pairzone and its dimension bound), 25 (cartzone, Colored, Guard, the cart floor and price) and 26 (the hall). Each states what this design uses. For Part I the three cited sections exist in its submitted design with the cited content: 1.4 (spectrum wires), 2.6 (finite subadditivity, clause (a)) and 4.15 (wise restriction systems and the dial).

   The ownership is right and moving these notions here would plan two roadmaps twice, so no statement of this design should change. The smallest change is in the order of admission: the designs of InterpolationAtRetainedPlaces, InterpolationAtRetainedPlacesPartII and InterpolationAtRetainedPlacesPartIII are accepted and placed in the merge order first. Then each citation L.k here is checked against the id its section has there, written with the section sign on the `*Needs:*` lines and in the Dependencies paragraphs, and the supplier entries of the plan follow. Until then this design cannot be accepted, whatever its own text says; the question of order is also put to the human reviewers below.

**Summary.** The design needs changes for one reason: every layer rests on InterpolationAtRetainedPlacesPartII and InterpolationAtRetainedPlacesPartIII, which have no roadmap text yet (a filed target and a triage each), and on InterpolationAtRetainedPlaces, whose design is submitted and not accepted; none of the three is in the merge order. The mathematics I could check is sound: the fifteen sampled sections agree with the library files they name, every Check I recomputed is true, both automatic checks are clean, and the filed text is carried without a departure. There are one finding, six small corrections and two format notes.

## C01 — The route of 2.8(b) proves the disjointness clause with a width w that the clause does not have

The third clause of 2.8(b) (for x and y in [0, bar], m > 0 and logSize m ≈ x, the meet of v x and track(natMat m)(v y) is ⊥) has no w. Its route (line 353) bounds the dimension of the meet by "dim v x + dim v y − dim v w = 0". At x = y = bar no w in [0, bar] has x + y ≈ w, so the sentence does not cover the clause as stated; the library's declaration (Sec/Hem.lean, apart) takes no w either. The clause is true: by modularity and dim f(U) ≤ dim U, the dimension of the meet is at most dim v x + dim v y − dim(v x ⊔ track(natMat m)(v y)), which is ≤ 0 by field (6). Replacing "dim v w" by the dimension of the join, with "(6)" as its reason, repairs the route; the filed route has no w at this step.

## C02 — Three comparisons of master with the tape width are cited to InterpolationAtRetainedPlacesPartII 5.28, whose contract line does not list them

The routes use 2·master ≤ widthTape (2.5(a)), "2·master + 1 ≤ widthTape" (2.6(g), line 291) and a comparison of 6·master with widthTape (4.16(b)), each with the citation InterpolationAtRetainedPlacesPartII 5.28. The entry for that section under the supplier contracts lists rolls/2 ≤ widthTape ≤ rolls and tix + fader^10 ≤ n·fold only, and so does the filed section 28 of Part II. The library proves the first comparison under OffBook as a separate lemma of this part's own file (Sec/ThroughSlot.lean, masterFits), and closes the other two inside proofs by its scale tactic. A reader of Part II would not find them there. Either list the three comparisons in the contract entry as what 5.28 is used for, with the T2 status they have, or state 2·master ≤ widthTape as a clause of 2.5 (where the library has it) and derive the others from it. In 2.6(g), what 2.5(a) needs is y + logSize m ≤ widthTape + 1/n; say which comparison of the library gives it, since 2·master ≤ widthTape alone gives only y + logSize m ≤ widthTape + (a tiny element).

## C03 — Grading is cited as PressureLawsAndTaggedPackets §2.3(b), and that section has no lettered clauses

In the route of 3.12(a) (line 459). At the head of its open pull request, §2.3 of PressureLawsAndTaggedPackets states Grading as one list whose items are named (merge), (image) and (kernel). The route uses the merged desk and then the kernel desk, with Dom, Carries, e_k = e_x − H_x(f), H_k(f) = 0 and Vanish_k(f). Cite "§2.3, its clauses (merge) and (kernel)".

## C04 — The citations of HyperfiniteLengthCategories, its Parts II and III and RestrictionSpacesOfStationsPartII are written without the section sign

These four have accepted designs and stand in the merge order, but no text on main or in an open roadmap pull request, so the signed form does not resolve today (67 citations on a signed copy) and the bare form is the only one the section check accepts. No change is possible now. When their roadmaps are readable, the citations take the sign (`HyperfiniteLengthCategoriesPartIII §§3.9 and 3.10`), and the sentence of the Conventions that announces the bare form goes. I resolved the ids by hand in the four designs on the board: every cited section exists and states what is used (list under "Verified sound").

## C05 — The scale d of 2.7(a) and of the route of 2.8(c) is not introduced

2.7(a) says "1 ≺ rolls at v(d)" and the route of 2.8(c) "moderate at d"; the Notation bullet introduces G, v(G) and sharp only. d is the section scale of the sheets, defined in RestrictionSpacesOfStationsPartII 1.1 (basic or bigger, according to roomy). One clause in the Notation, with that citation, is enough.

## C06 — The sections theorem is said twice to be stated by the library under WAPI, and it is not

The Summary (line 12) says that the library states the first two theorems under the instance arguments PrismAPI and WAPI, and 5.28 (line 924) that 2.11 and 5.26 are the forms under PrismAPI and WAPI. Section 2.11 itself assumes PrismAPI and OffBook, and so does the library's declaration (Sec/Sections.lean, span); only the cold-slot theorem takes WAPI (Bl/Guard.lean, blues). Say "under PrismAPI, and for the cold-slot theorem also WAPI".

## N01 — "The filed statements 2.11 and 5.26" (5.28, line 924) names the process; "the statements 2.11 and 5.26" says the same.

## N02 — The status of 5.28(a) and (b) reads T1, while their route takes PrismAPI from a section whose own status is T2 (PressureLawsAndTaggedPacketsPartIII §3.8); "T1 given the cited", as for (c), would match the other status lines.

## Adversarial table

"lib" means that I read the declaration in the cached library file named, at commit 25d68c0.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 0.27(a), (b) | two distinct lines of K²; Y = T a line | (Y ⊔ T)/T: 2 − 1 = 1 and dim Y − dim(Y ⊓ T) = 1 − 0; for Y = T both sides 0 | holds | none |
| 0.27(c) | Y = T a line; lib Sec/Crochet.lean, access | map Y → Y/Y is 0 on a line of dimension 1; access takes Y ⊓ T = ⊥ and proves dim(Y ⊔ T) − dim T ≤ dim Y from modularity | hypothesis needed, as stated | none |
| 0.27 route | supplier clauses | 3.13(a) of HyperfiniteLengthCategoriesPartIII: injective iff f x = 0 forces x = 0 at ⊤; injective with dim target ≤ dim source is bijective; 3.9(c) dim X = dim num − dim den; 2.7(d) modularity | route complete | none |
| 1.1(b) | k = 2: coordinate −1 at w = 0; coordinates ±2 at w = log 2 | residue 3 ↦ −1 since 2·(−1) = −2 ∈ (−4, 4]; 2 ≡ −2 mod 4 with 2e^w = 4 = 2^k | holds; strictness needed | none |
| 1.2(a), (c), (d) | lib Sec/Polyphony.lean; M = 2·1 on the line (1) | mix_track has no integrality hypothesis, budgeted_track takes Integral A; 2 > e⁰, 2 ≤ e^(log 2) | Budgeted(2·1, 0) fails, Budgeted(2·1, log 2) holds | none |
| 1.3(a) | m = 3, c = 1, 2 at u = 0 | 3 ≤ 3 and 1 ≤ 1; 6 > 3 and 2 > 1 | iff holds both ways | none |
| 1.3(b) | u = w = 0, m = 55, k = 12 and 11; m = 2 | log 55 = 4.0073 ≥ 4; 8.0073 ≤ 8.3178; 7.6246 < 8.0073; x + 55y for x, y ∈ {−1, 0, 1}: nine distinct values in [−56, 56]; 1 + 2·0 = −1 + 2·1 | holds; k = 11 and m = 2 outside the hypotheses | none |
| 1.3(b) route | general | log 2 + v + 1 ≤ v + 2 < v + 4 ≤ k·log 2; u + 1 − log m ≤ −3 | steps hold | none |
| 1.3(d) route | W = 0 | max(w₁, w₂) + 1 ≤ nW + 1 = 1 ≥ 0; bound #T·(nW + 3)/n = 3·#T/n | matches the statement | none |
| 1.3(f) | hypotheses against lib Sec/ThroughSlot.lean, through | n(x − fold) + 4 ≤ log m − 10 + 4 = log m − 6; n(y − fold) + log m + 4 ≤ k·log 2 + 1 − 10 + 4 = k·log 2 − 5 | (e) applies; the six hypotheses equal the library's | none |
| 2.4(a)–(d) | lib Sec/LinePress.lean (smash_rc, crash_limit, score_guard, scored_one, dim_ceiling, dim_zero); x = 0 | crash_limit: Size x, g printed at k, Scored(M, u), width + u/n ≲ x at v(G); dim axis(0) ≤ unit·res 0 = 0 | agree | none |
| 2.5(a), (b) | m = 1; lib pair_through, axis_dim | logSize 1 = 0 forces x = 0; (a) reads unit·res y ≤ dim axis(y); with 2.4(d) equality | consistent | none |
| 2.7(b) | n = 1, 3, 10; base^rolls in place of base^(rolls−1) | L = 1, 4, 14 and L·log 2 = 0.693, 2.773, 9.704 ≥ n − 1; variant reads n ≤ 1 | holds; rolls − 1 is the last exponent | none |
| 2.7(c) | 2.5(a) at (0, 1, base^(rolls−1)) | 0 ≤ logSize; 1 + logSize ≤ widthTape + 1/n by (b); image of axis(1) has dimension ≥ unit·res 1 = dim axis(1) | kernel ⊥ | none |
| 2.8 fields | lib Sec/Hem.lean, Bound | unit_nonneg, bound, dim, height, track, split = (1)–(6), with ≤ₐ and =ₐ at sharp | agree | none |
| 2.8(b), third clause | x = y = bar | no w in [0, bar] with x + y ≈ w; meet has dimension ≤ dim v x + dim v y − dim(join) ≤ 0 by (6) | clause true, route misnames the term | C01 |
| 2.8(c) | Pass(x, x, 2·1); (y, bar − y, bar) | ht(2·1) = log 2/n, x + log 2/n > x but ≤ x + 1 < bar; dim v(bar) = unit·res y + unit·res(bar − y) | Ready must compare with bar; the split holds | none |
| 2.9 | K², Y = ⟨e₁⟩, T = ⟨e₂⟩ and ⟨e₁ + e₂⟩; lib access, baste, baste_eq | (a, b) ↦ (a, 0) and (a, b) = (a − b)e₁ + b(e₁ + e₂) ↦ (a − b, 0) | baste depends on T; agrees with lib | none |
| 2.10(b), (d) | m = 1; lib Sec/VerticalStitch.lean, radix (takes three widths) | x ≈ 0, dim V(x) = 0, source and target of the copair have dimension dim V(w) | consistent | none |
| 2.11 | lib Sec/Sections.lean, hem_bound and span | liner axis(min(bar, max(0, x))); span = Starry, scope law with Canopy at rolls, stub with its page, under PrismAPI and OffBook | agree | C06 |
| 3.12(b) | g = 0; supplier clause | tOh = 0 and heardEnt(x, (f, 0)) = heardEnt(x, f): reads heardEnt(x, id) ≤ crowd(x); PressureLawsAndTaggedPacketsPartV §1.2(e) at b = 0 with ent(flip u) = ent u | holds | C03 |
| 4.18(a)–(d) | I empty; lib Bl/Mortal.lean, Bl/Chorister.lean | Σ μ = 0 forces x = 0 and axis(0) = ⊥; washed gives listen ≤ strings·(1/n); detect_all takes Size x, Size u, x ≤ Σ μ | agree | none |
| 5.21(b) | A = B = 0 at the lamp with band (1, 2), thickness 1 | br(s, 0) = 2·br(s, 0) = 0; dim X(s) = unit·log 2 > 0 | Full needed | none |
| 5.21(a), (c), (d) | lib Bl/ChorusLaws.lean, Bl/Louder.lean | res_ev, res_br, br_add, br_mul, br_full, ev_louder, ev_epi (μ_s ≤ y), ev_vx with their hypotheses | agree | none |
| 5.22(c) | I empty; one lamp at x = μ_s; one lamp with res x > res μ_s | 0 = unit·min(res x, 0); rank id = unit·res μ_s; rank unit·res μ_s < unit·res x | holds; reach hypothesis of (b) needed | none |
| 5.24(a) | X = Y = K, R = T graph of 2x; T = K²; X = 0, Y = K, R = 0 × K, T = ⊥, no samples | 0 + 1 ≤ 1 and R = T; 1 + 1 > 1; 0 + 0 ≤ 1 with R ≠ T | holds; sample(0) needed | none |
| 5.24(a) route | general | dim T = dim dom T + dim vert T ≤ dim X + dim vert T ≤ dim R, with R ≤ T | R = T | none |
| 5.26 | lib Bl/Guard.lean, colored_jazz and blues | fields: three pages, sale, ev_card, br_card, cart, guard_MM = (1)–(6); blues: Span and NilSale give jazz p with Colored | agree | none |
| 5.28 | supplier sections at their open heads | PressureLawsAndTaggedPacketsPartIII §3.8 "PrismAPI holds" (T2), §4.9(d) "WAPI holds" (T1 from (c) and 3.8); Part II filed section 32: NilSale under OffBook and PrismAPI | route holds | N02 |
| Conventions | k = 2, residues 3 and 2; n = 3 | 3 ↦ −1; 2 ↦ +2 against −2 for the word 10; ⌊3/log 2⌋ = ⌊4.328⌋ = 4 and 4·log 2 = 2.773 ∈ [2, 3] | witnesses true | none |

## Duplication audit

Searched by object over main and the open roadmap pull requests (README text at the heads): castLine, baste, duetMask, the strip package, "second isomorphism theorem", the library file names Crochet and Hem: no match. The board's designs and packages: "second isomorphism" occurs in other senses only (five unrelated roadmaps). HyperfiniteLengthCategoriesPartIII (design on the board) has quotients (3.14), modularity (2.7(d)) and the bijectivity criteria (3.13(a)) and does not state the second isomorphism theorem; Mathlib has it for submodules only (`LinearMap.quotientInfEquivSupQuotient`, Mathlib/LinearAlgebra/Isomorphisms.lean), which the README cites as the classical counterpart. RestrictionSpacesOfStationsPartIII §§1.3(a) and 1.5(a) derive, from the pages and for any plates, what 2.10(a) and 5.21(c) prove here before the pages hold; the README says so and the directions are opposite, so nothing is owned twice. No other open pull request changes this roadmap, none drops an id it cites, and main has no roadmap of this name, so there is no second copy.

Overlap check: read RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStations, GlobalAndLocalRegisters, SimultaneousArithmeticRealizationPartIII; the pages SectionPage, ColdPage, PlusPage are owned by RestrictionSpacesOfStationsPartII and are fields of the fairness hypothesis of RestrictionSpacesOfStationsPartVI §1.2, and this roadmap proves them for its plates; nothing else shared.

## Supplier-order audit

The dependency check:

```
candidate: InterpolationAtRetainedPlacesPartIV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 153 roadmaps, 801 edges, 0 problem(s)
```

The section check read nine suppliers at the heads of their open pull requests (PressureLawsAndTaggedPackets and its Parts III, IV and V, ActivationOfProjectedProductsPartII, RestrictionSpacesOfStations and its Parts III and V, GlobalAndLocalRegisters) and ends:

```
sections: 0 finding(s) against b63f1b887e6d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. Both results cover the signed citations only; R01 and C04 say what they do not see. My own comparison of each section's text with its `*Needs:*` line (the ids of this roadmap used in statements and routes, by script) found no section used and not listed.

The plan has one `gaps` entry, the second isomorphism theorem, with this roadmap as supplier. Its owner would be HyperfiniteLengthCategoriesPartIII, which is not on main, so the statement is rightly planned here; the README states it in a section of its own (0.27) that says where it belongs, and the supplier contracts say that the package adds no section to that roadmap. It is general (any two zones of a wire in any length category at a scale) and nothing states it already (above).

## Completeness, headline theorems and downstream use

Every section has its statement, hypotheses, a route, a `*Needs:*` line, locators and a status; every layer has its Dependencies. The organisation is the roadmap's own: Layer 3 does not use Layer 2, and the other orders are forced (2.4 needs 1.3; 4.15 needs 1.1–1.3; 4.16 needs 3.13; 5.19 needs 2.5 and 4.16–4.18). A design has no `Suggested.lean`; this lane does not elaborate, and nothing was elaborated. The README backticks no name of its own.

Headline theorems: the sections theorem (2.11, and 5.28(a) for every run with OffBook), the cold-slot theorem (5.26, 5.28(b)), a coloured printing (5.28(c)) and the second isomorphism theorem (0.27). No section is padding: the Checks are Checks, and 5.28 composes two supplier theorems with 2.11 and 5.26 where no single statement did.

## Copyright, licences and scope

Wording: I compared the fifteen sampled sections with the library files they name, and ran a comparison of every six-word sequence of the README against the comments and docstrings of the 45 library files and against §§8.2 and 15.1–15.2 of the manuscript. The longest shared runs are seven words: the title of a paragraph of the manuscript, which the README names as a locator, and one generic phrase. No table, figure or list is taken over. Arrangement: the library is a set of files with no table of contents; the manuscript's §15.1–15.2 go from sections to width costs, slots, branch operators, masks and the proof, while the README goes from lines on a panel to sections of a run, benches, colours and cold slots, each order forced by the dependency lines above.

Source independence: 15 sections and all 320 locator names compared with 2 sources (45 library files, one manuscript), none shared beyond a paragraph title of 7 words; largest share OAI26lib, 28 of 28 locator lines; contents compared with OAI26TSF §§15.1–15.2: independent.

Research link: 2.11 and 5.26 are the section and cold-slot parts of "Interpolation at all retained places" (OpenAI, 2026, OAI26TSF Theorem 15.1, unrefereed), which the collection's formal proofs on zeros and ranks of elliptic L-functions and on Tate–Shafarevich groups apply through InterpolationAtRetainedPlacesPartV; README Summary and OAI26TSF §15.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: 2.11 and 5.26 are declarations of openai/math (Sec/Sections.lean, Bl/Guard.lean), read at commit 25d68c0. The field is mathematics. 0.27(a)–(b) and 5.28 are written here; 0.27 is the classical second isomorphism theorem.

## Questions for the author

- In the Check of 5.25, the zero cart is said to be filled at every client. RestrictionSpacesOfStationsPartIII §2.9(b) makes the zero family bought at every quote; I did not read the rest of its definition of "filled". Is nothing else asked of a filled cart?

## Verified sound

- Locators: all 320 declaration names on the 28 locator lines exist in the library file named (45 files, by script, each name matched to a declaration). For the fifteen sampled sections I read the signatures and compared hypotheses and conclusions: 0.27 and 2.9 (Sec/Crochet.lean), 1.2 (Sec/Polyphony.lean), 1.3 (Sec/ZipNotes.lean, Audition.lean, Concertino.lean, ThroughSlot.lean), 2.4 (Sec/LinePress.lean), 2.5 (Sec/ThroughSlot.lean, NightSky.lean), 2.7 (Sec/LastSeat.lean), 2.8 (Sec/Hem.lean, VerticalStitch.lean), 2.10 (Sec/VerticalStitch.lean, SectionSeal.lean), 2.11 (Sec/Sections.lean), 3.12 (Bl/Rebound.lean), 4.18 (Bl/Mortal.lean, Chorister.lean), 5.21 (Bl/ChorusLaws.lean, Louder.lean), 5.24 (Bl/FullHouse.lean, CoverCharge.lean), 5.26 (Bl/Guard.lean). No hypothesis is dropped and none added, C06 aside.
- Manuscript locators: Theorem 15.1 and Definitions 15.2, 15.3 on p. 399; Definitions 15.5, 15.6 on p. 400; Definition 15.8 on p. 401; the three named paragraphs of §15.2 on pp. 407, 408 and 409 (OAI26TSF lines 19906, 19918, 19925, 19970, 19985, 20024, 20348, 20373, 20433).
- Mathlib at the pin: `ZMod.valMinAbs_spec` (Mathlib/Data/ZMod/ValMinAbs.lean, line 82, with `[NeZero n]`), `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean, line 63), `Filter.atTop_neBot` (Mathlib/Order/Filter/AtTopBot/Basic.lean, line 67), `Matrix.mulVec_injective_iff_isUnit` (Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean, line 358), `LinearMap.quotientInfEquivSupQuotient` (Mathlib/LinearAlgebra/Isomorphisms.lean), `Chebyshev.tendsto_theta_div_atTop` (Mathlib/NumberTheory/LSeries/WeakPNT.lean, line 98).
- Citations resolved at the open heads: PressureLawsAndTaggedPackets §§1.7 (Dom with a spectator), 1.8 (invariance under reindexing), 1.9 (desks, Carries, Vanish), 2.1 (WAPI), 2.3 (Grading), 2.5 (Laws); PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9(c), (d); PressureLawsAndTaggedPacketsPartIV §§1.1(f), 2.3(a) (its first clause has no WAPI); PressureLawsAndTaggedPacketsPartV §1.2(d), (e); RestrictionSpacesOfStations §§1.3(c) (last clause), 1.6(b)–(d), 1.7(c) (T⁴ ≺ n), 5.18(a), 5.19(a), (c); RestrictionSpacesOfStationsPartIII §§1.3(a), 1.5(a), 2.7(a), (b), 2.9(b), (c); RestrictionSpacesOfStationsPartV §2.9 (Strip, and every width satisfies it); GlobalAndLocalRegisters §§3.9(a), (c), 5.13(iv), (v); ActivationOfProjectedProductsPartII §1.2(b); BooleanCircuitsAndBitArithmetic §4.2 (on main).
- Citations resolved in the accepted designs on the board: HyperfiniteLengthCategoriesPartIII 2.4 (axiom (Z) for ker(U, f)), 2.7(b)–(d), 2.22(c), 3.9(a), (c), (d), 3.10(a), (b), 3.11(b), (d), 3.12(c), 3.13(a), (b), 3.14(a), 4.15(c), 4.16(b), 4.17(d); RestrictionSpacesOfStationsPartII 1.1 (widths, 1 ≺ bar at v(d)), 1.2(b)–(d) (Pass, ht(natMat m) ≤ logSize m, step, and ht of a prime scalar in its Checks).
- Checks: all Checks of 0.27, 1.1–1.3, 2.5–2.10, 3.12–3.14, 4.16, 4.18 and 5.19–5.25 recomputed; all true and each separates a wrong variant (rows above). The three conventions with witnesses recomputed.
- Downstream use: Span(z) for every run with OffBook (5.28(a)), 5 clauses: run → InterpolationAtRetainedPlacesPartIII 5.21 (R01); OffBook → InterpolationAtRetainedPlacesPartII 5.28 (R01); Starry → 2.6(c); a scope law with Canopy at rolls → 2.6(e), 2.7(d); a printing with SectionPage → 2.10(c)–(d) with 2.11(a), page of RestrictionSpacesOfStationsPartII 3.8.
- Downstream use: Guard(z) for every run with OffBook (5.28(b)), 7 clauses: Span → 2.11; NilSale → InterpolationAtRetainedPlacesPartII 5.32 (R01); the three pages → 5.23(c); the raw sale → 5.25(c) with the cart price of InterpolationAtRetainedPlacesPartIII 5.25(d) (R01); zones of the graphs of ev and br → 5.20(d); the cart mask → 5.25(c); MM → 5.24(c).
- Downstream use: SectionPage, ColdPage and PlusPage for RestrictionSpacesOfStationsPartVI §1.2, 1 clause: the plates of the cold printing → 5.26(1); that roadmap's package takes the three pages as fields of Fair and does not prove them.
- Filed text: 33 sections compared (the 26 numbered sections and the seven paragraphs of the scope, board issue 41811); departures: none. Carried with a change of form, none a departure: the bijectivity of the filed section 9 is cited to 0.27(c), whose route is the filed one; the prime number theorem is cited at Mathlib, where PressureLawsAndTaggedPackets records it; the slips the design report lists (section numbers of three citations) are corrected. Additions (0.27, 5.28, the Checks, the comparisons) reviewed above.

## Not verifiable

- The texts of InterpolationAtRetainedPlacesPartII and InterpolationAtRetainedPlacesPartIII as roadmaps: none exists (R01). I read their filed texts for the nine sections named there, not the others this design cites.
- The comparisons of scales behind the T2 statuses (2.4–2.6, 2.7(a), 4.16–4.18, 5.22, 5.25(a)–(b)): the library closes them by a tactic and displays no inequality; this lane does not build the library.
- The thirty library files of the sections outside the sample were checked for the existence of each named declaration, not read statement by statement.
- No `Suggested.lean` exists at this stage and nothing was elaborated.

## Source issues

- none

## For the human reviewers

- The design cannot be repaired from inside: its suppliers InterpolationAtRetainedPlacesPartII and PartIII have a filed target and a triage only, and Part I a submitted design. Whether to admit those designs first, or accept this one against triaged ids, is a decision on order.
- 0.27(a)–(b) and 5.28 are not declarations of the OpenAI library: 0.27 generalises its lemma `access` (Sec/Crochet.lean) to two arbitrary zones, and 5.28 composes cited theorems. The README cites no textbook for 0.27, only the Mathlib counterpart.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9687052b6e75488cdf23c4b9126a6a6b51d860aa", "job": "REV-DESIGN-InterpolationAtRetainedPlacesPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
