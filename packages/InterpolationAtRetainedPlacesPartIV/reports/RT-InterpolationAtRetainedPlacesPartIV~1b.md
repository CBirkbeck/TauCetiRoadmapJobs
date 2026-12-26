<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46713#issuecomment-8098933396 -->
Red team round 1 pass b (claude) of 92b0f4f

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources (the docstrings and statements of twelve library files against 1.1, 2.5, 2.7, 2.8, 2.9, 2.11, 3.13, 4.18, 5.19, 5.22, 5.24 and 5.26; OAI26TSF at Theorem 15.1, Definitions 15.2, 15.5 and 15.6 against the Summary and the Comparisons), none shared; largest share OAI26lib, 320 declaration names on the 28 Locators lines against 14 locators into OAI26TSF; contents compared with OAI26lib (a folder of files, no table of contents: each section restates one to five files, and the order of the sections is forced by their `*Needs:*` lines, 1.1 → 1.2 → 1.3 → 2.4 → … → 5.26) and with OAI26TSF §§15.1–15.2 (sections, restriction, masks, local comparison, then the proof: no one-to-one mapping onto Layers 0–5): independent

**Research link:** The sections and cold-slot theorems are the formal library's form of the section and critical-width statements of "Interpolation at all retained places" (OpenAI 2026, OAI26TSF Theorem 15.1 with §§15.1.2–15.1.4), which that collection uses for finiteness of Tate–Shafarevich groups and, by the README's Summary, for zeros and ranks of elliptic L-functions; rests on OAI26TSF §15.1 as read and on the README.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib and OAI26TSF (openai/math at commit 25d68c0, unrefereed; 45 Lean files read, 2.11 at Sec/Sections.lean span, 5.26 at Bl/Guard.lean blues). Field: mathematics (number theory), passes. The sources' author is OpenAI, not the pull request's author. 0.27(a)–(b) is the classical second isomorphism theorem, derived here.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; four small corrections and one question, none blocking. No finding (P1 or P2) survived verification: every statement I could compute is true as stated, every one of the 231 supplier citations of the `*Needs:*` lines resolves to a section that states what is used, all 320 cited library declarations exist in the files named, and the filed text is carried without departure.

## C01 — Six sections use supplier sections that their `*Needs:*` lines do not list

A reader who builds the dependency order from the `*Needs:*` lines misses these edges; none creates a cycle or an upward edge, since every roadmap concerned is already a supplier of the same section or of its layer.

- 2.10 defines vx and vy₂ by cases and asserts "All three are legal" (line 390), and 5.20(c) defines castLine by cases and asserts "it is legal" (line 725). The legality of a definition by cases is HyperfiniteLengthCategories 4.11, which the supplier contracts list as used by "(2.9, 2.10)" (line 1007), but only 2.9 has it on its `*Needs:*` line (line 378); the lines of 2.10 (line 409) and 5.20 (line 738) do not.
- The Checks of 0.27 (lines 89–90), 2.9 (line 386) and 5.24 (lines 862–863) are computed in the vector spaces of HyperfiniteLengthCategoriesPartIII §2.22(c). The supplier contracts list that clause as "used in Checks (0.27, 2.9, 5.24)" (line 1022); none of the three `*Needs:*` lines has it.
- The Check of 3.13 (line 508) derives the vanishing of a constant reading from PressureLawsAndTaggedPackets §§1.1, 1.3–1.5 and 1.9 (the derivation is right: a positive cell does not contain 0, the unit law of §1.3 gives e(1) = 0 there, and the ghosts commute with the projections by §1.4). The `*Needs:*` line of 3.13 (line 500) has §1.9 only.

The smallest repair: add each to its `*Needs:*` line and to the layer's Dependencies paragraph, marked as used by the Checks only where that is so, in the form the supplier itself uses ("2.22 (for the Checks only)" in HyperfiniteLengthCategoriesPartIII 3.9).

## C02 — Two entries of the list of words with other meanings name a word the cited roadmap does not have

The last bullet of "Words with other meanings" (line 51) says that "bench" names another object in SimultaneousArithmeticRealizationPartIV and that "clips" does in RestrictionSpacesOfStationsPartVI. At their open heads, SimultaneousArithmeticRealizationPartIV has only "benchmarks" (of the items of SimultaneousArithmeticRealization §3.12, twice), no bench; RestrictionSpacesOfStationsPartVI has "a clip" and clipHull (its §5.30), not clips. A reader who looks for the homonym finds nothing to distinguish from. Drop the entry for SimultaneousArithmeticRealizationPartIV, or name the object meant; write "clip (clipHull)" for RestrictionSpacesOfStationsPartVI. The other entries I opened are right (Budgeted, Scored, crowd, ribbon, echo and tint, clips in HyperfiniteLengthCategoriesPartV, the dyes, tints, marks and paints of RestrictionSpacesOfStationsPartVI §§2.5, 2.7 and 2.9, zip in RestrictionSpacesOfStationsPartV §2.9, tailY in RestrictionSpacesOfStationsPartII §4.17).

## C03 — 5.26 numbers six conclusions of Colored where its owner numbers five

5.26 (lines 896–902) writes "Colored(q) (InterpolationAtRetainedPlacesPartIII §5.25(b)), that is" and lists (1)–(6). InterpolationAtRetainedPlacesPartIII §5.25(b) numbers five clauses: its clause 1 holds the three pages and the raw sale together, and its clauses 2–5 are (3)–(6) here; its own Check speaks of "clause 4 of Colored" for the cart zones, which is 5.26(5). The mathematics agrees (I compared the two lists item by item, and the library's structure in Bl/Guard.lean, colored_jazz, has the same content), and the numbering (1)–(6) is the one the filed text and the family's citations use, so it should stay. A reader passing between the two roadmaps is misled by one. Add a sentence to 5.26, or to the Numbering convention: (1) and (2) are clause 1 of Colored in InterpolationAtRetainedPlacesPartIII §5.25(b), and (3)–(6) its clauses 2–5.

## C04 — The opening of 0.27 constructs the map Y → (Y ⊔ T)/T only when Y ⊓ T = ⊥, and its second Check uses that map when Y = T

The opening paragraph of 0.27 (line 64) says that the identity descends "when Y ⊓ T = ⊥, from Y to (Y ⊔ T)/T". The second Check (line 90) then takes Y = T a line and speaks of "the map Y → (Y ⊔ T)/T", which that sentence has not provided; 2.9 (line 374) states the descent with no hypothesis. The descent holds for all Y and T: the object of the zone Y is (A, Y, ⊥), and the identity carries Y into Y ⊔ T and ⊥ into T (HyperfiniteLengthCategoriesPartIII §3.10(a)); the library's enter (Sec/Crochet.lean) has no hypothesis either. Only bijectivity, clause (c), needs Y ⊓ T = ⊥, as the Check shows. Write "and, for all Y and T, from Y to (Y ⊔ T)/T", and leave (c) as it is.

## Questions for the author

- 4.18 (line 644) and 5.22(b) (line 785) use "the internal sum" Σ_i μ(s_i) of a legal family of hyperreals over a hyperfinite type (the library's hsum, Bl/AllCast.lean and Bl/Chorister.lean). Which supplier section defines it? 5.22 cites HyperfiniteLengthCategoriesPartII §4.12 for the residue sum and for Σ res = res Σ; the `*Needs:*` line of 4.18 cites no section for sums. I found hsum used in a route of HyperfiniteLengthCategoriesPartII Layer 4 but did not locate its definition in the suppliers' designs, so I could not decide whether a citation is missing.

## Verified sound

**Counts.** `Suggested.lean`: 61 lines read, 0 declarations (the file declares nothing; its module docstring was read against the README). README: all 1134 lines read; 28 sections, each with its statement, route, `*Needs:*`, locators, status and Checks. Locators verified: 320 library declaration names in 45 files of OAI26lib (every name of every Locators line, searched as a declaration in the file the line names; all found), and 14 locators into OAI26TSF. Checks tested: 31, and the 3 convention witnesses. Supplier citations checked: 231 items of the 28 `*Needs:*` lines, on 79 distinct sections of 17 roadmaps, each opened; 7 Mathlib declarations opened at the pin.

**Headline theorems** (step 8). The README's headlines are the sections theorem (2.11, and 5.28(a)), the cold-slot theorem (5.26, and 5.28(b)), the coloured printing (5.28(c)) and the second isomorphism theorem for zones (0.27). None is statable at the pins: the pinned Tau Ceti has no length category at a scale, no internal universe and none of the family's carriers (searched for length categories and playhouses; nothing). The module docstring names each headline and what it lacks. The file states nothing in their place, has no `sorry`, no `set_option`, no `lemma`, no padding. Its one import, `Mathlib.LinearAlgebra.Isomorphisms`, exists at the pin and holds `LinearMap.quotientInfEquivSupQuotient`.

**Table of Lean declarations.** None to tabulate. The docstring's four descriptions against the README: sections theorem (liner x ↦ axis(min bar (max 0 x)), six fields of Bound, Span) = 2.11 and 2.8; cold-slot theorem (Guard; Colored with the pages, the raw sale, the three cable zones and the mask bound) = 5.26(1)–(6); coloured printing = 5.28(c); second isomorphism theorem (bijection Y/(Y ⊓ T) → (Y ⊔ T)/T and dim((Y ⊔ T)/T) = dim Y − dim(Y ⊓ T)) = 0.27(a)–(b). All agree.

**The adversarial pass.** One row per statement; values computed on each side.

| Statement | Instances tried | Values | Result | Change |
| --- | --- | --- | --- | --- |
| 0.27(a)–(b) | two lines of K²; Y = T; Y = ⊥; T = ⊥; Y ≤ T | dims 1 = 2 − 1 = 1 − 0; 0 = 1 − 1; 0 = 0; φ = id on Y; 0 → 0 | true; injectivity from "class 0 iff p ∈ T", source and target dims equal by modularity | none |
| 0.27(c) | Y = T a line | source dim 1, target dim 0: not injective | hypothesis Y ⊓ T = ⊥ needed, as the Check says | C04 (wording) |
| 1.1(a) | u = w = 0, coordinates 1 + 1 | 2 > e⁰, 2 ≤ e¹ | radius max + 1 right, max wrong | none |
| 1.1(b) | k = 2: c = −1, w = 0; c = ±2, w = log 2; k = 0 | 2e⁰ = 2 < 4, valMinAbs(3) = −1; 2e^w = 4 = 2^k, both record to 2; 2e^w < 1 forces c = 0 | true; strict inequality needed | none |
| Convention: least absolute residue | residue 2 mod 4 | +2 (2y ∈ (−4, 4]); two's complement of the word 10 is −2 | agrees with BooleanCircuitsAndBitArithmetic §4.2 off the residue 2^(k−1) | none |
| 1.1(c) | from the timbre cap (x + 2)/n per voice | #T·(w + 2)/n | matches InterpolationAtRetainedPlacesPartIII §4.17(b) with subadditivity | none |
| 1.2 Check | identity; 2·1 | row weight 1 = e⁰; weight 2 = e^(log 2) | 0-guarded and (log 2)-guarded by RestrictionSpacesOfStations §1.3 | none |
| 1.3(b) | m = 55, k = 12; k = 11; m = 2 | log 55 = 4.007 ≥ 4; 8.007 ≤ 8.318; 7.62 < 8.007; 1 + 2·0 = −1 + 2·1 | true; both hypotheses needed | none |
| 1.3(d) | w₁ = n(span_f − fold), w₂ = n(span_g − fold) + u | max(w₁, w₂) + 1 ≤ nW + 1, nW + 1 ≥ 0; cap #T(nW + 3)/n | true | none |
| 1.3(f) → (e) | the four hypotheses | n(x − fold) + 4 ≤ log m − 6; ≤ k log 2 − 6; n(y − fold) + log m + 4 ≤ k log 2 − 5 | hypotheses of (e) hold | none |
| 2.5(a) → (b) | (0, x), m = 1 | logSize 1 = 0; unit·res x ≤ dim(⊥ ⊔ axis x) | with 2.4(d), equality | none |
| 2.5(c) | bar = v(R), R = QS_(3·10^8), rolls = Q_(5·10^8) | 12·bar² + 4 ≤ v(R)^j ≤ Q_(3·10^8)^i < Q_(5·10^8) = rolls ≤ 2·widthTape | 6·master + 2 < widthTape | none |
| 2.6(g) | w = min(x, logSize m) | w ≤ logSize m; y + logSize m ≤ 2·master + 1 ≤ widthTape | 2.5(a) applies; res w = res x | none |
| 2.7(b) | n = 3; base^rolls in place of base^(rolls−1) | L = 4, 4 log 2 = 2.773 ∈ [2, 3], 3 ≤ 3.773; n ≤ 1 false | true; rolls − 1 is the last exponent | none |
| 2.7(c) | 2.5(a) at (0, 1, base^(rolls−1)) | dim image ≥ unit·res 1 = dim axis(1) | kernel ⊥ | none |
| 2.8(b)–(c) | (y, bar − y, bar) | unit·B = unit·res y + unit·res(bar − y); meet dim ≤ 0 | true; Pass(x, x, 2·1) shows why Ready compares with bar | none |
| 2.9 Check | T = ⟨e₂⟩; T = ⟨e₁ + e₂⟩ | (a, b) ↦ (a, 0); (a, b) ↦ (a − b, 0) | baste depends on T | none |
| 2.10(d) | the nine clauses of RestrictionSpacesOfStationsPartII §3.8 | (1) Bound(1); (2) Bound(3); (3) Bound(2); (4) Bound(4); (5) den = ⊥; (6)–(7) (a); (8) crop; (9) (b) | each matches | none |
| 3.12(b) | g = 0 | heardEnt(id) ≤ crowd | the case ent(x) ≤ ent(x + z) | none |
| 4.16(b) | w ≤ 6·loud | w + 2 ≤ 6·master·n + 2n ≤ widthTape·n = k log 2; log 2 + w < w + 2 | 2e^w < 2^k | none |
| 4.16 Check | Mild − Mild | 5·loud + 1 ≤ 6·loud | inside (b); 6·loud + 1 would not be | none |
| 4.18(d) | I empty | Σ = 0, x = 0, axis(0) = ⊥ | vacuous, consistent | none |
| 5.19 Checks | band (1, 2), t = 1; t = 2·bar | μ = log 2 < 1; Spot (2·bar ≤ bar²), not Lamp | match InterpolationAtRetainedPlacesPartII §5.33 and RestrictionSpacesOfStations §1.6 (b ≤ 2a, ℓ < 1) | none |
| 5.21(b) Check | A = B = 0 | br(s, 0) = 2·br(s, 0) = 0; dim X(s) = unit·log 2 > 0 | not bijective; 0 not Full | none |
| 5.22(c) | I empty; one lamp at x = μ_s; res x > res μ_s | 0 = unit·min(res x, 0); rank id = unit·res μ_s; rank < dim V(x) | true; hypothesis of (b) needed in both clauses (the library's reach_rank carries it) | none |
| 5.23(a) Check | notch x | μ_fore + μ_aft = t(log(x/a) + log(b/x)) = μ_s | dims agree | none |
| 5.24(a) | graph of 2x, T = R; T = K × K; X = 0 without sample(0) | 0 + 1 ≤ 1; 1 + 1 > 1; 0 ≤ 1 but R ≠ T | proof recomputed step by step; both Checks right | none |
| 5.24(c), third clause | y ≥ μ_s; y < μ_s | ribbon = duetMask; zone ≤ zone at w = μ_s | MM ≤ pairzone(s, x, max(y, μ_s), A) | none |
| 5.25 Check | f = 0 | emitCols(u, v) = ev v; mask = castBox × ker ev | 0 is bought, so the zero cart is filled (RestrictionSpacesOfStationsPartIII §2.9(b)) | none |
| 5.28 | PrismAPI, WAPI as propositions | proved in PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9(d); NilSale theorem of InterpolationAtRetainedPlacesPartII §5.32 | (a)–(c) follow | none |

**Statements against the library.** Beyond the names, I read the statements of the library's declarations for the sections where a hypothesis could have slipped, and each agrees with the README: Sec/Headroom.lean (all of 1.1), Sec/Crochet.lean (via, enter, approach, access, baste, baste_eq: 2.9 and 0.27(c); the file has no general form, as the Locators line of 0.27 says), Sec/Hem.lean (the six fields of Bound, track_pass, dim_weld, weld, apart, pad, tail, Ready, ready, reserve: 2.8), Sec/ThroughSlot.lean (masterFits under OffBook alone, head_clear, pair_through: 2.5), Sec/LastSeat.lean (the instance arguments of each clause of 2.7), Sec/Sections.lean (hem_bound, span: 2.11), Bl/AllCast.lean (5.22, with hyperfiniteness in (b) only and no WAPI in (a)), Bl/FullHouse.lean (sold_out, mask_fee: 5.24(a)–(b)), Bl/MapLight.lean (5.19(a)), Bl/Chorister.lean (detect_all: 4.18(d)), Bl/Backrow.lean (the filter of 3.13), Bl/Guard.lean (club_sale, colored_jazz, blues: 5.26).

**Sources.** OAI26TSF: Theorem 15.1 and Definitions 15.2 and 15.3 on the page printed 399 (OAI26TSF lines 19906, 19918, 19925); §15.1 on p. 398 (line 19868); §15.1.3 and Definitions 15.5 and 15.6 on p. 400 (lines 19954, 19970, 19985); §15.1.4 and Definition 15.8 on p. 401 (lines 20017, 20024); §15.2 on p. 406 (line 20276) with its three paragraphs on pp. 407, 408 and 409 (lines 20348, 20373, 20433); §8.2 on p. 171 (line 8440) and §8.2.3 on p. 177 (line 8759). Printed page numbers read from the running heads. The nine differences of the Comparisons agree with the text where I compared them: (1) the interval box of side ⌈exp(nw)⌉ and its length, (3) the short list of bases, (4) the slot B_w/K_w, (6) the use of §8.2 in each cell, (8) the rank formula of Definition 15.6.

**Mathlib at the pin.** `ZMod.valMinAbs_spec` (Mathlib/Data/ZMod/ValMinAbs.lean, with `[NeZero n]`), `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean), `Filter.eventually_atTop` and `Filter.atTop_neBot` (Mathlib/Order/Filter/AtTopBot/Basic.lean), `Matrix.mulVec_injective_iff_isUnit` (Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean, over a field), `LinearMap.quotientInfEquivSupQuotient` (Mathlib/LinearAlgebra/Isomorphisms.lean), `Chebyshev.tendsto_theta_div_atTop` (Mathlib/NumberTheory/LSeries/WeakPNT.lean): all exist where the README says, with the statements it gives.

**Ownership and duplication.** No roadmap on main, no open roadmap pull request among the 144 heads given, and no board package states the second isomorphism theorem for zones of a length category; HyperfiniteLengthCategoriesPartIII §3.14 has quotients and the maps between them but not this statement. 0.27 is the one planned supplier statement; its owner is a board design, not a roadmap on main, so it is rightly stated here, in a section of its own that says where it belongs (lines 79 and 957), and `additions.json` records it under this roadmap with no unit file. The README has no `gap:` token and no "must provide" line. `Suggested.lean` declares no name, so it shares none with another roadmap. The pull request changes only the package folder and its report.

**Policy.** No pull-request number, process word or machine path in the README or the Lean file; every section has a locator, a status and a `*Needs:*` line; no computational algorithm; the Mathlib names are the only names in code font, and all exist.

**Dependency check.**

    depcheck: 158 roadmaps, 835 edges, 0 problem(s)

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets; PressureLawsAndTaggedPacketsPartIV; ActivationOfProjectedProductsPartII; RestrictionSpacesOfStations; RestrictionSpacesOfStationsPartII; GlobalAndLocalRegisters; PressureLawsAndTaggedPacketsPartIII; RestrictionSpacesOfStationsPartIII; RestrictionSpacesOfStationsPartV; PressureLawsAndTaggedPacketsPartV
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The six suppliers that are board designs (InterpolationAtRetainedPlaces and its Parts II and III, HyperfiniteLengthCategories and its Parts II and III) are earlier in the merge order; I resolved their citations by hand against their accepted designs, and every id exists there with the layer assignment the Conventions give (line 33).

**Filed text.** Compared section by section: the seven introductory paragraphs (scope, what this part supplies, deep terms and instance arguments, statuses, owned elsewhere, notation, manuscript) and §§1–26, against the Summary, the Conventions, the scope section and 1.1–5.26. Every statement is carried with its hypotheses, clause letters, status and classification; the filed citations follow their texts to the ids they have now (BooleanCircuitsAndBitArithmetic §4.2; step, slide, logUnit and base at the sections that define them; the fairness hypothesis at RestrictionSpacesOfStationsPartVI §1.2, which I opened: it holds SectionPage, ColdPage and PlusPage as fields). The row `corrected: F01` for §22(b), that x ≤ Σ_i μ(u_i) governs both clauses, is right: the library's reach_rank (Bl/AllCast.lean) has that hypothesis, and the second clause is false without it (one lamp, res x > res μ_s, y = x: the rank is unit·res μ_s < unit·res x). What the package adds (0.27, 2.5(c), 5.28, the Checks, the comparisons) was reviewed above and is true. The Summary names the filed end goals.

Filed text: 33 sections compared; departures: none

Source independence: 16 passages compared with 2 sources (the docstrings and statements of twelve library files against 1.1, 2.5, 2.7, 2.8, 2.9, 2.11, 3.13, 4.18, 5.19, 5.22, 5.24 and 5.26; OAI26TSF at Theorem 15.1, Definitions 15.2, 15.5 and 15.6 against the Summary and the Comparisons), none shared; largest share OAI26lib, 320 declaration names on the 28 Locators lines against 14 locators into OAI26TSF; contents compared with OAI26lib (a folder of files, no table of contents: each section restates one to five files, and the order of the sections is forced by their `*Needs:*` lines, 1.1 → 1.2 → 1.3 → 2.4 → … → 5.26) and with OAI26TSF §§15.1–15.2 (sections, restriction, masks, local comparison, then the proof: no one-to-one mapping onto Layers 0–5): independent

Research link: The sections and cold-slot theorems are the formal library's form of the section and critical-width statements of "Interpolation at all retained places" (OpenAI 2026, OAI26TSF Theorem 15.1 with §§15.1.2–15.1.4), which that collection uses for finiteness of Tate–Shafarevich groups and, by the README's Summary, for zeros and ranks of elliptic L-functions; rests on OAI26TSF §15.1 as read and on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, personal mathematics and importance and fit for OAI26lib and OAI26TSF (openai/math at commit 25d68c0, unrefereed; 45 Lean files read, 2.11 at Sec/Sections.lean span, 5.26 at Bl/Guard.lean blues). Field: mathematics (number theory), passes. The sources' author is OpenAI, not the pull request's author. 0.27(a)–(b) is the classical second isomorphism theorem, derived here.

### Supplier citations of the `*Needs:*` lines

One row per citation; "found" is the section's heading in the cited roadmap (at its open head, or in its accepted design on the board for the six suppliers written without the sign), and the note is what I read there.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.4 | yes | yes | length categories at a scale; the zones ⊥, f(U), ker(U, f), U × V of axiom (Z) |
| 0.27 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | (b) strict monotone dim, dim U = 0 iff U = ⊥; (c) rank–nullity, images, products; (d) modularity |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | (a) objects and view; (c) dimension of objects and subobjects; (d) hull = (Y ⊓ num) ⊔ den |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.10 | yes | yes | (a) descending arrows and their action; (b) binary products and their dimension |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective iff kernel zero at ⊤, the two dimension criteria; (b) inverse of a bijective map |
| 0.27 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | (a) a zone as the object (A, Y, ⊥), quotients, maps between zones |
| 1.1 | InterpolationAtRetainedPlaces 2.6 | yes | yes | (a) ent_c(f) ≤ Σ_i ent_c(f(·)(i)) for finite I |
| 1.1 | InterpolationAtRetainedPlacesPartIII 4.16 | yes | yes | seats, E(r); (d) the quiet bound H_d(f)/E ≤ 1/n |
| 1.1 | InterpolationAtRetainedPlacesPartIII 4.17 | yes | yes | (a) record, replay by least absolute residues, album; (b) Within and its laws, Timbre and its cap (x + 2)/n; (c) sing, drive, shade |
| 1.1 | InterpolationAtRetainedPlacesPartIII 5.20 | yes | yes | (a) panels, record∘replay = id, strut, Sock, spool; (b) floor, call injective, hear, the tuner |
| 1.1 | InterpolationAtRetainedPlacesPartII 2.11 | yes | yes | k = logUnit(n)·rolls, W = k·log 2/n |
| 1.1 | PressureLawsAndTaggedPackets §1.7 | yes | yes | flows, contexts, ent_c, Dom with a spectator |
| 1.1 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (f) ent(h∘f) ≤ ent(f), equality for injective h, constants have ent 0 |
| 1.2 | InterpolationAtRetainedPlacesPartIII 1.1 | yes | yes | (a)–(b) table; (c) strut(table A) = track A for OK A, slide(d) = track(natMat d) |
| 1.2 | InterpolationAtRetainedPlacesPartIII 4.17 | yes | yes | (a) record, replay by least absolute residues, album; (b) Within and its laws, Timbre and its cap (x + 2)/n; (c) sing, drive, shade |
| 1.2 | InterpolationAtRetainedPlacesPartIII 5.20 | yes | yes | (a) panels, record∘replay = id, strut, Sock, spool; (b) floor, call injective, hear, the tuner |
| 1.2 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes | (a) act; (b) surcharge and the third bound; (c) overhead moderate at u |
| 1.2 | RestrictionSpacesOfStations §1.1 | yes | yes | rowHt |
| 1.2 | RestrictionSpacesOfStations §1.3 | yes | yes | u-guarded matrices; identity 0-guarded; last clause of (c), the bound on an integer box |
| 1.2 | ActivationOfProjectedProductsPartII §1.2 | yes | yes | (b) a function of maps of type K has type K |
| 1.3 | InterpolationAtRetainedPlacesPartII 3.17 | yes | yes | flyers, fold = N^(−10), trim, tix, Print |
| 1.3 | InterpolationAtRetainedPlacesPartII 5.29 | yes | yes | adverts, Fit, tickets |
| 1.3 | InterpolationAtRetainedPlacesPartIII 4.17 | yes | yes | (a) record, replay by least absolute residues, album; (b) Within and its laws, Timbre and its cap (x + 2)/n; (c) sing, drive, shade |
| 1.3 | InterpolationAtRetainedPlacesPartIII 4.18 | yes | yes | (a) Curtained (it contains surcharge ≤ N); (b) the release lemma; (c) flicker |
| 1.3 | InterpolationAtRetainedPlacesPartIII 5.20 | yes | yes | (a) panels, record∘replay = id, strut, Sock, spool; (b) floor, call injective, hear, the tuner |
| 1.3 | InterpolationAtRetainedPlacesPartIII 5.22 | yes | yes | (a) heardEnt; (b) the size–image law |
| 1.3 | GlobalAndLocalRegisters §3.9 | yes | yes | (a) projection along an arrow; (c) Ore, count, fine, prod |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (f) ent(h∘f) ≤ ent(f), equality for injective h, constants have ent 0 |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | OffBook, bar = v(R), master = bar², fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold, ★Score |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.29 | yes | yes | adverts, Fit, tickets |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | card, cube (band (1, 2), thickness 1), Spot, Size, Handy; live and plus slots are Spot, cheap families Handy |
| 2.4 | InterpolationAtRetainedPlacesPartII 5.34 | yes | yes | cubeKey, cardKey, cartKey |
| 2.4 | InterpolationAtRetainedPlacesPartIII 4.19 | yes | yes | (a) the high scenery is Curtained; 4.19′ gives it without PrismAPI and WAPI, which the use in 2.4 needs |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.21 | yes | yes | runs; (a) unit = res(strings) > 0, vol(String) = strings·width; (b) paths; (c) lot, cable, pull, push, both; (d) Feed, combine |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.22 | yes | yes | (a) heardEnt; (b) the size–image law |
| 2.4 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | (a) axis and the liner; (b) Starry; (c) Span; (d) cable floor, height(axis x) = 0; (e) pairzone and its floor |
| 2.4 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes | (a) integer grid, gloss, κ-scoped; (b) grid motor, strut(M) = track(A) when M represents A; (c) grid actions |
| 2.4 | GlobalAndLocalRegisters §5.13 | yes | yes | (iv) dim U ≤ res vol(a); (v) zone(x), images along projections, zone of a product |
| 2.4 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer of a standard statement to its internal form |
| 2.4 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | (b) strict monotone dim, dim U = 0 iff U = ⊥; (c) rank–nullity, images, products; (d) modularity |
| 2.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | PrismAPI (definition) |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.1 | yes | yes | (a) R = QS_(3·10^8), rolls = QN_(5·10^8) |
| 2.5 | InterpolationAtRetainedPlacesPartII 1.9 | yes | yes | logUnit, base, slide, Canopy (five clauses) |
| 2.5 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | OffBook, bar = v(R), master = bar², fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold, ★Score |
| 2.5 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | card, cube (band (1, 2), thickness 1), Spot, Size, Handy; live and plus slots are Spot, cheap families Handy |
| 2.5 | InterpolationAtRetainedPlacesPartIII 5.22 | yes | yes | (a) heardEnt; (b) the size–image law |
| 2.5 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | (a) axis and the liner; (b) Starry; (c) Span; (d) cable floor, height(axis x) = 0; (e) pairzone and its floor |
| 2.5 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | vert, natMat, logSize, fare, ht, OK, Full, Cheap, CheapB, Pass; (c) ht(natMat m) ≤ logSize m, Pass gives Cheap, sizes vanish at 0 and 1; (d) step and fare(p, step(p, x)) ≈ x |
| 2.5 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer of a standard statement to its internal form |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | the relations ≼, ≺, ≤ₐ, =ₐ and their laws; x ≺ y gives |x| < |y| |
| 2.5 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | scales, v(G) ≥ 2, moderate and tiny elements, moderate at G ⇒ moderate above G |
| 2.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes | yes | (b) 1 ≺_(Q_i) Q_j for i < j; (c) v(QS_i) equivalent to Q_i; (e) Ej_j ≥ 2 |
| 2.5 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | (b) strict monotone dim, dim U = 0 iff U = ⊥; (c) rank–nullity, images, products; (d) modularity |
| 2.6 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | OffBook, bar = v(R), master = bar², fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold, ★Score |
| 2.6 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | card, cube (band (1, 2), thickness 1), Spot, Size, Handy; live and plus slots are Spot, cheap families Handy |
| 2.6 | InterpolationAtRetainedPlacesPartIII 1.1 | yes | yes | (a)–(b) table; (c) strut(table A) = track A for OK A, slide(d) = track(natMat d) |
| 2.6 | InterpolationAtRetainedPlacesPartIII 3.11 | yes | yes | (a) scope law; a scope law makes a grid action |
| 2.6 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | (a) axis and the liner; (b) Starry; (c) Span; (d) cable floor, height(axis x) = 0; (e) pairzone and its floor |
| 2.6 | RestrictionSpacesOfStations §1.7 | yes | yes | (c) u < r < h < G ≤ sharp, 1 ≺ T and T⁴ ≺ n at v(sharp), n > 0 |
| 2.6 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | vert, natMat, logSize, fare, ht, OK, Full, Cheap, CheapB, Pass; (c) ht(natMat m) ≤ logSize m, Pass gives Cheap, sizes vanish at 0 and 1; (d) step and fare(p, step(p, x)) ≈ x |
| 2.6 | RestrictionSpacesOfStationsPartII §1.3 | yes | yes | (a) act; (b) surcharge and the third bound; (c) overhead moderate at u |
| 2.6 | RestrictionSpacesOfStationsPartIII §2.7 | yes | yes | (a) integer grid, gloss, κ-scoped; (b) grid motor, strut(M) = track(A) when M represents A; (c) grid actions |
| 2.6 | RestrictionSpacesOfStationsPartV §2.9 | yes | yes | Strip(x) is 0 ≤ x ≤ bar; (b) every width satisfies Strip |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | the relations ≼, ≺, ≤ₐ, =ₐ and their laws; x ≺ y gives |x| < |y| |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.2 | yes | yes | scales, v(G) ≥ 2, moderate and tiny elements, moderate at G ⇒ moderate above G |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | (b) strict monotone dim, dim U = 0 iff U = ⊥; (c) rank–nullity, images, products; (d) modularity |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.1 | yes | yes | (a) R = QS_(3·10^8), rolls = QN_(5·10^8) |
| 2.7 | InterpolationAtRetainedPlacesPartII 1.9 | yes | yes | logUnit, base, slide, Canopy (five clauses) |
| 2.7 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | OffBook, bar = v(R), master = bar², fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold, ★Score |
| 2.7 | InterpolationAtRetainedPlacesPartIII 5.21 | yes | yes | runs; (a) unit = res(strings) > 0, vol(String) = strings·width; (b) paths; (c) lot, cable, pull, push, both; (d) Feed, combine |
| 2.7 | GlobalAndLocalRegisters §5.13 | yes | yes | (iv) dim U ≤ res vol(a); (v) zone(x), images along projections, zone of a product |
| 2.7 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | vert, natMat, logSize, fare, ht, OK, Full, Cheap, CheapB, Pass; (c) ht(natMat m) ≤ logSize m, Pass gives Cheap, sizes vanish at 0 and 1; (d) step and fare(p, step(p, x)) ≈ x |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.4 | yes | yes | length categories at a scale; the zones ⊥, f(U), ker(U, f), U × V of axiom (Z) |
| 2.7 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | (b) strict monotone dim, dim U = 0 iff U = ⊥; (c) rank–nullity, images, products; (d) modularity |
| 2.8 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live slots; (b) 1 ≺_v(d) bar; (c) μ_s < floorWide for live s |
| 2.8 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | vert, natMat, logSize, fare, ht, OK, Full, Cheap, CheapB, Pass; (c) ht(natMat m) ≤ logSize m, Pass gives Cheap, sizes vanish at 0 and 1; (d) step and fare(p, step(p, x)) ≈ x |
| 2.8 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | (a) motors, track; (b) liners, plain sheets, V(x) = (W, v(x), den), X(s) = V(μ_s), V₂ |
| 2.8 | RestrictionSpacesOfStationsPartV §2.9 | yes | yes | Strip(x) is 0 ≤ x ≤ bar; (b) every width satisfies Strip |
| 2.8 | RestrictionSpacesOfStations §5.18 | yes | yes | (a) red_p monotone, f(red_p U) ≤ red_p(f U), red_p(0) = 0 |
| 2.8 | RestrictionSpacesOfStations §5.19 | yes | yes | (a) ht(0) = 0, ht(f(U)) ≤ ht(U); (c) at height 0, red_p commutes with ⊓ and ⊔ |
| 2.8 | HyperfiniteLengthCategoriesPartII 1.1 | yes | yes | the relations ≼, ≺, ≤ₐ, =ₐ and their laws; x ≺ y gives |x| < |y| |
| 2.8 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | R_G, val, res; res x = res y iff x =ₐ y; order through ≤ₐ |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | (b) strict monotone dim, dim U = 0 iff U = ⊥; (c) rank–nullity, images, products; (d) modularity |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes | yes | length categories at a scale; the zones ⊥, f(U), ker(U, f), U × V of axiom (Z) |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | (a) objects and view; (c) dimension of objects and subobjects; (d) hull = (Y ⊓ num) ⊔ den |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.10 | yes | yes | (a) descending arrows and their action; (b) binary products and their dimension |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | (a) maps, pairing, copair, map of a descending arrow; (c) rank–nullity, dim graph f = dim X |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective iff kernel zero at ⊤, the two dimension criteria; (b) inverse of a bijective map |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.14 | yes | yes | (a) a zone as the object (A, Y, ⊥), quotients, maps between zones |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes | yes | closure rules of legality (composites, definitions by cases) |
| 2.10 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | (a) motors, track; (b) liners, plain sheets, V(x) = (W, v(x), den), X(s) = V(μ_s), V₂ |
| 2.10 | RestrictionSpacesOfStationsPartII §1.5 | yes | yes | (a) crop and crop(f)∘proj = proj∘f |
| 2.10 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | (a) printings (the operations vx, vy, vy₂, ev, br, resX, rad, permit) and plates |
| 2.10 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage, clauses (1)–(9), as matched one by one in 2.10(d) |
| 2.10 | RestrictionSpacesOfStationsPartV §2.9 | yes | yes | Strip(x) is 0 ≤ x ≤ bar; (b) every width satisfies Strip |
| 2.10 | RestrictionSpacesOfStations §5.19 | yes | yes | (a) ht(0) = 0, ht(f(U)) ≤ ht(U); (c) at height 0, red_p commutes with ⊓ and ⊔ |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.10 | yes | yes | (a) descending arrows and their action; (b) binary products and their dimension |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective iff kernel zero at ⊤, the two dimension criteria; (b) inverse of a bijective map |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.21 | yes | yes | runs; (a) unit = res(strings) > 0, vol(String) = strings·width; (b) paths; (c) lot, cable, pull, push, both; (d) Feed, combine |
| 2.11 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | (a) axis and the liner; (b) Starry; (c) Span; (d) cable floor, height(axis x) = 0; (e) pairzone and its floor |
| 2.11 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage, clauses (1)–(9), as matched one by one in 2.10(d) |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.20 | yes | yes | (a) panels, record∘replay = id, strut, Sock, spool; (b) floor, call injective, hear, the tuner |
| 3.12 | InterpolationAtRetainedPlacesPartIII 5.22 | yes | yes | (a) heardEnt; (b) the size–image law |
| 3.12 | GlobalAndLocalRegisters §3.9 | yes | yes | (a) projection along an arrow; (c) Ore, count, fine, prod |
| 3.12 | PressureLawsAndTaggedPackets §1.7 | yes | yes | flows, contexts, ent_c, Dom with a spectator |
| 3.12 | PressureLawsAndTaggedPackets §1.9 | yes | yes | setups, desks, H_x, e_x, Carries, Vanish |
| 3.12 | PressureLawsAndTaggedPackets §2.3 | yes | yes | Grading, clauses (merge) and (kernel) with the five properties 3.12(a) uses |
| 3.12 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (f) ent(h∘f) ≤ ent(f), equality for injective h, constants have ent 0 |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | (a), first clause: the flow of the setup of every kit satisfies the flow laws, no WAPI |
| 3.12 | PressureLawsAndTaggedPacketsPartV §1.1 | yes | yes | decks, independent sums, map |
| 3.12 | PressureLawsAndTaggedPacketsPartV §1.2 | yes | yes | (d) ent(x) ≤ ent(x + z); (e) the Ruzsa inequality with a homomorphism |
| 3.13 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | OffBook, bar = v(R), master = bar², fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold, ★Score |
| 3.13 | InterpolationAtRetainedPlacesPartIII 5.20 | yes | yes | (a) panels, record∘replay = id, strut, Sock, spool; (b) floor, call injective, hear, the tuner |
| 3.13 | InterpolationAtRetainedPlacesPartIII 5.21 | yes | yes | runs; (a) unit = res(strings) > 0, vol(String) = strings·width; (b) paths; (c) lot, cable, pull, push, both; (d) Feed, combine |
| 3.13 | GlobalAndLocalRegisters §3.9 | yes | yes | (a) projection along an arrow; (c) Ore, count, fine, prod |
| 3.13 | GlobalAndLocalRegisters §5.13 | yes | yes | (iv) dim U ≤ res vol(a); (v) zone(x), images along projections, zone of a product |
| 3.13 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer of a standard statement to its internal form |
| 3.13 | HyperfiniteLengthCategoriesPartIII 3.11 | yes | yes | (a) vert, dom; (b) dim vert + dim dom = dim R; (c) lifting; (d) graphs |
| 3.13 | PressureLawsAndTaggedPackets §1.9 | yes | yes | setups, desks, H_x, e_x, Carries, Vanish |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | PrismAPI (definition) |
| 3.14 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | OffBook, bar = v(R), master = bar², fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold, ★Score |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.21 | yes | yes | runs; (a) unit = res(strings) > 0, vol(String) = strings·width; (b) paths; (c) lot, cable, pull, push, both; (d) Feed, combine |
| 3.14 | InterpolationAtRetainedPlacesPartIII 5.22 | yes | yes | (a) heardEnt; (b) the size–image law |
| 3.14 | PressureLawsAndTaggedPackets §1.8 | yes | yes | the flow laws, with invariance under reindexing |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | (a), first clause: the flow of the setup of every kit satisfies the flow laws, no WAPI |
| 3.14 | HyperfiniteLengthCategoriesPartII 2.6 | yes | yes | R_G, val, res; res x = res y iff x =ₐ y; order through ≤ₐ |
| 3.14 | HyperfiniteLengthCategoriesPartIII 2.7 | yes | yes | (b) strict monotone dim, dim U = 0 iff U = ⊥; (c) rank–nullity, images, products; (d) modularity |
| 4.15 | InterpolationAtRetainedPlaces 1.4 | yes | yes | spectrum wires, spray, act on wires |
| 4.15 | InterpolationAtRetainedPlaces 2.6 | yes | yes | (a) ent_c(f) ≤ Σ_i ent_c(f(·)(i)) for finite I |
| 4.15 | InterpolationAtRetainedPlacesPartII 3.17 | yes | yes | flyers, fold = N^(−10), trim, tix, Print |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.15 | yes | yes | (a) Soft; (b) Reach |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.16 | yes | yes | seats, E(r); (d) the quiet bound H_d(f)/E ≤ 1/n |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.17 | yes | yes | (a) record, replay by least absolute residues, album; (b) Within and its laws, Timbre and its cap (x + 2)/n; (c) sing, drive, shade |
| 4.15 | InterpolationAtRetainedPlacesPartIII 4.18 | yes | yes | (a) Curtained (it contains surcharge ≤ N); (b) the release lemma; (c) flicker |
| 4.15 | InterpolationAtRetainedPlacesPartIII 5.20 | yes | yes | (a) panels, record∘replay = id, strut, Sock, spool; (b) floor, call injective, hear, the tuner |
| 4.15 | InterpolationAtRetainedPlacesPartIII 5.21 | yes | yes | runs; (a) unit = res(strings) > 0, vol(String) = strings·width; (b) paths; (c) lot, cable, pull, push, both; (d) Feed, combine |
| 4.15 | GlobalAndLocalRegisters §3.9 | yes | yes | (a) projection along an arrow; (c) Ore, count, fine, prod |
| 4.15 | PressureLawsAndTaggedPackets §1.9 | yes | yes | setups, desks, H_x, e_x, Carries, Vanish |
| 4.15 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI, the conjunction of the world rules and the tag rule |
| 4.15 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | PrismAPI (definition) |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (f) ent(h∘f) ≤ ent(f), equality for injective h, constants have ent 0 |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | OffBook, bar = v(R), master = bar², fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold, ★Score |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.29 | yes | yes | adverts, Fit, tickets |
| 4.16 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | card, cube (band (1, 2), thickness 1), Spot, Size, Handy; live and plus slots are Spot, cheap families Handy |
| 4.16 | InterpolationAtRetainedPlacesPartIII 1.1 | yes | yes | (a)–(b) table; (c) strut(table A) = track A for OK A, slide(d) = track(natMat d) |
| 4.16 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | vert, natMat, logSize, fare, ht, OK, Full, Cheap, CheapB, Pass; (c) ht(natMat m) ≤ logSize m, Pass gives Cheap, sizes vanish at 0 and 1; (d) step and fare(p, step(p, x)) ≈ x |
| 4.16 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer of a standard statement to its internal form |
| 4.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | PrismAPI (definition) |
| 4.17 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | card, cube (band (1, 2), thickness 1), Spot, Size, Handy; live and plus slots are Spot, cheap families Handy |
| 4.17 | InterpolationAtRetainedPlacesPartII 5.34 | yes | yes | cubeKey, cardKey, cartKey |
| 4.17 | InterpolationAtRetainedPlacesPartIII 4.19 | yes | yes | (a) the high scenery is Curtained; 4.19′ gives it without PrismAPI and WAPI, which the use in 2.4 needs |
| 4.17 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | (a) axis and the liner; (b) Starry; (c) Span; (d) cable floor, height(axis x) = 0; (e) pairzone and its floor |
| 4.17 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | vert, natMat, logSize, fare, ht, OK, Full, Cheap, CheapB, Pass; (c) ht(natMat m) ≤ logSize m, Pass gives Cheap, sizes vanish at 0 and 1; (d) step and fare(p, step(p, x)) ≈ x |
| 4.17 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer of a standard statement to its internal form |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.28 | yes | yes | OffBook, bar = v(R), master = bar², fader = Ej_75, rolls/2 ≤ widthTape ≤ rolls, tix + fader^10 ≤ n·fold, ★Score |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | card, cube (band (1, 2), thickness 1), Spot, Size, Handy; live and plus slots are Spot, cheap families Handy |
| 4.18 | InterpolationAtRetainedPlacesPartII 5.34 | yes | yes | cubeKey, cardKey, cartKey |
| 4.18 | InterpolationAtRetainedPlacesPartIII 4.15 | yes | yes | (a) Soft; (b) Reach |
| 4.18 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | (a) axis and the liner; (b) Starry; (c) Span; (d) cable floor, height(axis x) = 0; (e) pairzone and its floor |
| 4.18 | RestrictionSpacesOfStations §1.6 | yes | yes | slots, ≤, apart, μ = tℓ with 0 < ℓ < 1, restriction to a cell, additivity of μ_s |
| 4.18 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes | (d) small types: internally finite with moderate cardinality |
| 4.18 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI, the conjunction of the world rules and the tag rule |
| 5.19 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | card, cube (band (1, 2), thickness 1), Spot, Size, Handy; live and plus slots are Spot, cheap families Handy |
| 5.19 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | (a) axis and the liner; (b) Starry; (c) Span; (d) cable floor, height(axis x) = 0; (e) pairzone and its floor |
| 5.19 | RestrictionSpacesOfStationsPartII §1.1 | yes | yes | widths, live slots; (b) 1 ≺_v(d) bar; (c) μ_s < floorWide for live s |
| 5.19 | RestrictionSpacesOfStationsPartII §1.4 | yes | yes | (a) motors, track; (b) liners, plain sheets, V(x) = (W, v(x), den), X(s) = V(μ_s), V₂ |
| 5.19 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | (a) plus slots and PlusPage, clauses (1)–(3) |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes | yes | slots, ≤, apart, μ = tℓ with 0 < ℓ < 1, restriction to a cell, additivity of μ_s |
| 5.19 | RestrictionSpacesOfStationsPartV §2.9 | yes | yes | Strip(x) is 0 ≤ x ≤ bar; (b) every width satisfies Strip |
| 5.20 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | card, cube (band (1, 2), thickness 1), Spot, Size, Handy; live and plus slots are Spot, cheap families Handy |
| 5.20 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | (a) axis and the liner; (b) Starry; (c) Span; (d) cable floor, height(axis x) = 0; (e) pairzone and its floor |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | (a) objects and view; (c) dimension of objects and subobjects; (d) hull = (Y ⊓ num) ⊔ den |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.10 | yes | yes | (a) descending arrows and their action; (b) binary products and their dimension |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.11 | yes | yes | (a) vert, dom; (b) dim vert + dim dom = dim R; (c) lifting; (d) graphs |
| 5.20 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | (a) maps, pairing, copair, map of a descending arrow; (c) rank–nullity, dim graph f = dim X |
| 5.20 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI, the conjunction of the world rules and the tag rule |
| 5.21 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | card, cube (band (1, 2), thickness 1), Spot, Size, Handy; live and plus slots are Spot, cheap families Handy |
| 5.21 | RestrictionSpacesOfStationsPartII §1.2 | yes | yes | vert, natMat, logSize, fare, ht, OK, Full, Cheap, CheapB, Pass; (c) ht(natMat m) ≤ logSize m, Pass gives Cheap, sizes vanish at 0 and 1; (d) step and fare(p, step(p, x)) ≈ x |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.10 | yes | yes | (a) descending arrows and their action; (b) binary products and their dimension |
| 5.21 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective iff kernel zero at ⊤, the two dimension criteria; (b) inverse of a bijective map |
| 5.21 | HyperfiniteLengthCategories 2.5 | yes | yes | transfer of a standard statement to its internal form |
| 5.22 | HyperfiniteLengthCategoriesPartII 2.7 | yes | yes | (d) small types: internally finite with moderate cardinality |
| 5.22 | HyperfiniteLengthCategoriesPartII 4.12 | yes | yes | (b) residue sums over small types |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | (a) maps, pairing, copair, map of a descending arrow; (c) rank–nullity, dim graph f = dim X |
| 5.22 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective iff kernel zero at ⊤, the two dimension criteria; (b) inverse of a bijective map |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | (c) the tuple map Πf |
| 5.22 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | (d) dim Π A_i = Σ dim A_i for G-small I and legal A |
| 5.22 | RestrictionSpacesOfStations §1.6 | yes | yes | slots, ≤, apart, μ = tℓ with 0 < ℓ < 1, restriction to a cell, additivity of μ_s |
| 5.22 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI, the conjunction of the world rules and the tag rule |
| 5.23 | InterpolationAtRetainedPlaces 4.15 | yes | yes | notches, wise systems, dial(s) and its laws, (c) the rank of a radial slice |
| 5.23 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | card, cube (band (1, 2), thickness 1), Spot, Size, Handy; live and plus slots are Spot, cheap families Handy |
| 5.23 | RestrictionSpacesOfStations §1.6 | yes | yes | slots, ≤, apart, μ = tℓ with 0 < ℓ < 1, restriction to a cell, additivity of μ_s |
| 5.23 | RestrictionSpacesOfStationsPartII §2.7 | yes | yes | (a) printings (the operations vx, vy, vy₂, ev, br, resX, rad, permit) and plates |
| 5.23 | RestrictionSpacesOfStationsPartII §3.8 | yes | yes | SectionPage, clauses (1)–(9), as matched one by one in 2.10(d) |
| 5.23 | RestrictionSpacesOfStationsPartII §3.9 | yes | yes | ColdPage, clauses (1)–(13), as matched in 5.23(c) |
| 5.23 | RestrictionSpacesOfStationsPartII §5.19 | yes | yes | (a) plus slots and PlusPage, clauses (1)–(3) |
| 5.24 | RestrictionSpacesOfStationsPartII §3.13 | yes | yes | MM(s, x, y, A) = zone of (ev × ev)⁻¹(graph br) |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | (a) objects and view; (c) dimension of objects and subobjects; (d) hull = (Y ⊓ num) ⊔ den |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.11 | yes | yes | (a) vert, dom; (b) dim vert + dim dom = dim R; (c) lifting; (d) graphs |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | (a) maps, pairing, copair, map of a descending arrow; (c) rank–nullity, dim graph f = dim X |
| 5.24 | HyperfiniteLengthCategoriesPartIII 3.13 | yes | yes | (a) injective iff kernel zero at ⊤, the two dimension criteria; (b) inverse of a bijective map |
| 5.24 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI, the conjunction of the world rules and the tag rule |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.29 | yes | yes | adverts, Fit, tickets |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.32 | yes | yes | NilSale; theorem: under OffBook and PrismAPI, NilSale holds |
| 5.25 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | card, cube (band (1, 2), thickness 1), Spot, Size, Handy; live and plus slots are Spot, cheap families Handy |
| 5.25 | InterpolationAtRetainedPlacesPartIII 5.25 | yes | yes | (a) cartzone; (b) Colored; (c) Guard; (d) cart floor and price |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.8 | yes | yes | emitCols and maskCols |
| 5.25 | RestrictionSpacesOfStationsPartIII §2.9 | yes | yes | (a) Quota, quotes; (b) clients, bought, carts, filled (0 is bought); (c) costCart and Sale |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.9 | yes | yes | (a) objects and view; (c) dimension of objects and subobjects; (d) hull = (Y ⊓ num) ⊔ den |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.11 | yes | yes | (a) vert, dom; (b) dim vert + dim dom = dim R; (c) lifting; (d) graphs |
| 5.25 | HyperfiniteLengthCategoriesPartIII 3.12 | yes | yes | (a) maps, pairing, copair, map of a descending arrow; (c) rank–nullity, dim graph f = dim X |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.15 | yes | yes | (c) the tuple map Πf |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.16 | yes | yes | (b)–(c) single lanes and x = Σ single_i(eval_i x) |
| 5.25 | HyperfiniteLengthCategoriesPartIII 4.17 | yes | yes | (d) dim Π A_i = Σ dim A_i for G-small I and legal A |
| 5.25 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI, the conjunction of the world rules and the tag rule |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.32 | yes | yes | NilSale; theorem: under OffBook and PrismAPI, NilSale holds |
| 5.26 | InterpolationAtRetainedPlacesPartII 5.33 | yes | yes | card, cube (band (1, 2), thickness 1), Spot, Size, Handy; live and plus slots are Spot, cheap families Handy |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | (a) axis and the liner; (b) Starry; (c) Span; (d) cable floor, height(axis x) = 0; (e) pairzone and its floor |
| 5.26 | InterpolationAtRetainedPlacesPartIII 5.25 | yes | yes | (a) cartzone; (b) Colored; (c) Guard; (d) cart floor and price |
| 5.26 | RestrictionSpacesOfStationsPartIII §2.9 | yes | yes | (a) Quota, quotes; (b) clients, bought, carts, filled (0 is bought); (c) costCart and Sale |
| 5.26 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI, the conjunction of the world rules and the tag rule |
| 5.26 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | PrismAPI (definition) |
| 5.28 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | PrismAPI holds |
| 5.28 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (c) WAPI under PrismAPI; (d) WAPI holds |
| 5.28 | InterpolationAtRetainedPlacesPartII 5.32 | yes | yes | NilSale; theorem: under OffBook and PrismAPI, NilSale holds |
| 5.28 | InterpolationAtRetainedPlacesPartIII 5.24 | yes | yes | (a) axis and the liner; (b) Starry; (c) Span; (d) cable floor, height(axis x) = 0; (e) pairzone and its floor |
| 5.28 | InterpolationAtRetainedPlacesPartIII 5.25 | yes | yes | (a) cartzone; (b) Colored; (c) Guard; (d) cart floor and price |

## Not verifiable

- **Elaboration of `Suggested.lean`.** This pass runs no Lean. The file is a module header, one import of a module that exists at the pin, a module docstring and an empty namespace; there is no declaration whose elaborated type could differ from the README.
- **The scale comparisons of the T2 routes.** Where a route says that a comparison among scales is the library's (2.4(b), 2.7(a), 4.16(c) and (g), 4.18(a) for #I ≤ fader, 5.19(a) for s.t ≤ bar on live and plus slots), I checked that the statement is the library's and that the comparison is plausible from the cited clauses (slotCap and loft lie below bar by RestrictionSpacesOfStationsPartII §1.1(b)), not the tactic proofs.
- **The library's proofs.** I read statements, not proofs, and nothing was built; "proved in the collection's Lean development" is carried as filed. For 33 of the 45 files I verified the declaration names only.
- **Six suppliers are designs on the board, not packages.** InterpolationAtRetainedPlaces and its Parts II and III and HyperfiniteLengthCategories and its Parts II and III were read at their accepted designs; a section id may still move when they are packaged, which the Conventions provide for (line 33, last sentence).
- **ZerosOfEllipticLFunctions.** Its text is neither on main nor among the open heads given, so the Summary's sentence on it rests on the filed text alone. RankAndOrderOfVanishing (open) and TateShafarevichFiniteness (on main) exist.
- **The six hypotheses of the family's headline** ("Not treated here", line 970). I confirmed SimultaneousArithmeticRealizationPartV §5.24(c) (Audience), SimultaneousNearMinimizers §4.21, GlobalAndLocalRegisters §5.15 and ObstructionToMixingPartIII §6.21. SimultaneousArithmeticRealization and GlobalAndLocalRegistersPartV are board targets without a roadmap text yet; the README cites them in words, as outside this roadmap, and nothing here depends on them.
- **Ownership against open pull requests** was checked for the 144 heads given and for main, by object for the second isomorphism theorem and through the list of closest roadmaps for the rest; the family's own objects are new names with one owner each.

## Source issues

- none

## For the human reviewers

- **Licence.** Both sources are files of the repository openai/math at commit 25d68c0, classed `author-page` in `packages/InterpolationAtRetainedPlacesPartIV/sources.toml`; the filed text reports an Apache-2.0 licence whose copyright placeholder is not filled in.
- **Reuse.** The README restates 320 library declarations in prose under the library's own names (said at line 34); `Suggested.lean` declares nothing, so no Lean text is taken from the library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "92b0f4f215e7f8ed7ce826d114e69d777275a50e", "job": "RT-InterpolationAtRetainedPlacesPartIV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
