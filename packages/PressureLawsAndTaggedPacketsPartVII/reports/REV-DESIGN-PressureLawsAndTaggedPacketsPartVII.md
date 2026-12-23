<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43534#issuecomment-7989200452 -->
Review (claude) of 972724f

Verdict: needs_changes

**Source independence:** 21 passages compared with 6 source texts (the manuscript OAI26RHE at pp. 246–249 and 259–260, and the library files Tie, Crown, Prefix, Lane and Zoom of OAI26lib), none shared beyond formulas, declaration names and two short runs (11 words in the locator paragraph of 1.1, 8 words in the comparison section; see N03); largest share OAI26lib, 12 of the 12 Locators lines (15 mentions against 13 of OAI26RHE); contents compared with OAI26RHE 3.6.4 and 3.6.8: independent; OAI26lib is a set of Lean files with no table of contents, its four files Tie, Crown, Prefix, Lane correspond to Layers 1–4, an order the needs force (2.5 needs 1.2 and 1.3; 3.8 needs 2.5 and 2.6; 4.11 needs 3.10) and a layering the filed text fixes.

**Research link:** the tie, rows, the prefix relation and the seed transaction are the two-factor case of the power lemma (Lemma 3.118) and of the encoding of initial digits (3.6.8) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed), as its Lean library states them. Rests on the README and on OAI26RHE and OAI26lib as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/Gate, commit 25d68c0, read as text) carries all four headline targets. Field: number theory. No source author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The sections of PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI that every route rests on exist in no roadmap text, so 41 citations on the twelve `*Needs:*` lines resolve to nothing.

   An implementer who opens "PressureLawsAndTaggedPacketsPartVI §1.3(d)" to find the slab criterion, or "PressureLawsAndTaggedPacketsPartV §2.4(c)" for the rules of Win and Get, finds no roadmap: the definitions of a stage, a port, a point, a watch, a live game, a mode, the selector, Width and Fuel, on which every statement of 1.1–4.12 is written, have no owner a reader can open. Neither roadmap is on main, in an open pull request or in the merge order; on the board each is a filed text with a triage brief and no design. The section check reports exactly these (41 lines, all of one form; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and the citations of PressureLawsAndTaggedPackets resolve at the head of its open pull request):

   ```
   UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVII/README.md:73: PressureLawsAndTaggedPacketsPartVI §2.7: no roadmap has that name
   UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVII/README.md:103: PressureLawsAndTaggedPacketsPartV §2.3: no roadmap has that name
   …
   UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVII/README.md:393: PressureLawsAndTaggedPacketsPartV §2.4: no roadmap has that name
   sections: 41 finding(s)
   ```

   By supplier: Part V §2.3 (6), §2.4 (5), §4.8 (2); Part VI §1.2 (3), §1.3 (7), §1.5 (3), §1.6 (3), §2.7 (4), §3.11 (4), §3.12 (4); on lines 73, 103, 121, 137, 184, 215, 234, 275, 302, 324, 366 and 393. The Conventions go further and state as fact which ids those READMEs carry ("Part V's §§3, 4 and 8 are its sections 2.3, 2.4 and 4.8, and Part VI's §§2, 3, 5, 6, 7, 11 and 12 are its sections 1.2, …", line 34), while the two triage briefs each keep a contiguous fallback numbering (2.1–2.3 and 4.1 for Part V; 2.1–2.2 and 3.1–3.5 for Part VI), under which six of the ten cited ids would differ (all three of Part V, and 2.7, 3.11 and 3.12 of Part VI). The triage brief of this roadmap itself says that the design waits until Parts V and VI are designed and ordered.

   What I could check, I checked: every statement the README attributes to these sections is in the filed texts of Parts V and VI at the clause named, with the hypotheses used here (the list is under "Verified sound"). So the content of the citations is right and no statement of this design changes; what is missing is the supplier text. The repair is one of order, and a design has two forms of it. Either this design is taken up again once the designs of PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI are accepted and in the merge order, the citations are re-run against their READMEs and line 34 is made to follow the ids they took (no other line changes if they take the filed numbers). Or, if this part is to go first, the statements it takes from them (the paragraph "What is taken from Part VI" and the definitions of the Conventions) are planned as `gaps` entries of the plan, each stated in a section of this roadmap that says it belongs to Part V or Part VI, which is how the filed text carried them as (R1)–(R5); that makes this roadmap their first owner and Parts V and VI its citers, which the triage of this part decided against. The first is the smaller change.

2. **F02** (P2) The Summary says that every output y_m of a row has level L times that of the filler p; the row gives this for y_0 only.

   A reader of the opening takes the level property as part of the power lemma for all L + 1 outputs, and a formal headline written from it would be false. In the headline bullet "The power lemma at 2" (line 9): "y_m is an iterated tie of m factors x and L − m factors p, and its level on any layers is L times that of p". In 2.6(a) the clause pure of Row(L, η, x, p, out) is Pure(L, p, out_0) alone, and 2.7 concludes Row and nothing more about levels. At L = 1 the route of 2.7 takes y_0 = p and y_1 = x, so the sentence would say Pure(1, p, x) for two arbitrary signals x and p of width w: its clause level asks Level_B(n, p) ⇒ Level_B(n, x), which fails whenever x has a lower level than p. For m = L the output is an iterated tie of copies of x only, and its level is governed by x, not by p.

   The smallest change: "…and L − m factors p, and the level of y_0 on any layers is L times that of p". The statements 2.6 and 2.7 are right as they stand.

**Summary.** The design carries the filed text faithfully, and every statement, route and Check I recomputed agrees with the four library files it restates (Tie, Crown, Prefix, Lane, read in full) and with the manuscript at its locators. Changes are needed for two reasons: the two suppliers that carry the whole stage calculus, PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI, have no roadmap text anywhere, so 41 section citations on the twelve `*Needs:*` lines resolve to nothing (R01); and the Summary's statement of the power lemma at 2 attributes to every output of a row a level property that the row gives only to the output of index 0 (R02). There are two small corrections and four format notes, none blocking.

Source independence: 21 passages compared with 6 source texts (the manuscript OAI26RHE at pp. 246–249 and 259–260, and the library files Tie, Crown, Prefix, Lane and Zoom of OAI26lib), none shared beyond formulas, declaration names and two short runs (11 words in the locator paragraph of 1.1, 8 words in the comparison section; see N03); largest share OAI26lib, 12 of the 12 Locators lines (15 mentions against 13 of OAI26RHE); contents compared with OAI26RHE 3.6.4 and 3.6.8: independent; OAI26lib is a set of Lean files with no table of contents, its four files Tie, Crown, Prefix, Lane correspond to Layers 1–4, an order the needs force (2.5 needs 1.2 and 1.3; 3.8 needs 2.5 and 2.6; 4.11 needs 3.10) and a layering the filed text fixes.

Research link: the tie, rows, the prefix relation and the seed transaction are the two-factor case of the power lemma (Lemma 3.118) and of the encoding of initial digits (3.6.8) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed), as its Lean library states them. Rests on the README and on OAI26RHE and OAI26lib as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics, and importance and fit for the OpenAI collection, whose library (openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/Gate, commit 25d68c0, read as text) carries all four headline targets. Field: number theory. No source author matches the pull request's author.

## C01 — The Summary's seed transaction omits the hypothesis on the pattern, and the supplier contract for the scaling law of widths uses a name that Part VI does not have.

The headline bullet "The seed transaction" (line 11) names ϖ, B, D, ε and the cubes, and neither m nor the condition on L; 4.12(b) asks Scale(m, L, a), and its general form 4.12(c) asks m ≤ L with L a power of 2, which the route needs (L = 2^k enters through 2.7). Add "for m ≤ L with L a power of 2" to the bullet.

Under "From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartVI", the entry for §3.11(a) (line 499) lists "Bound(z, b, c) and width a give width b + a to cx" among what that section states. The name Bound is this roadmap's (Conventions, line 46; Scope and ownership, line 448); Part VI's filed §11(a) states the condition in words ("a constant c admissible in z with |σ(c)| ≤ e^b at the active σ"). Write the entry with the condition in words, or add "(the condition named Bound here)".

## C02 — The prime-count statement P is named through the Conventions of PressureLawsAndTaggedPackets, where the filed text names its owner.

In "What does not occur" (line 49) the statement that no section uses "the prime-count statement P of PressureLawsAndTaggedPackets (its Conventions)" leaves out the roadmap that states P. The filed text (the paragraph "The analytic input", board issue 40973) names RankAndOrderOfVanishing §5; at the head of its open pull request that statement is RankAndOrderOfVanishing §4.1 ("The prime count with one constant on [1, ∞)"), and the Conventions of PressureLawsAndTaggedPackets cite it there. Write "the prime-count statement P(σ) of RankAndOrderOfVanishing §4.1", so that the citation follows the filed one to the id it has now. Nothing depends on it: the sentence is a negation.

## N01 — Several Checks compute at C = 1, which no fuel has.

By the contract quoted for §3.12 (line 500), Fuel(z, C) gives D ≥ 1 with 10⁶ + D ≤ C, so C ≥ 10⁶ + 1. The Checks of 1.4, 2.7, 3.10 and 4.11 ("At C = 1 and g = 32", "β(1, 0) = 17", "With C ≥ 1, β(C, W) ≥ 17") are correct as arithmetic, and the routes use only C ≥ 1; a clause saying so would keep a reader from taking C = 1 for an instance of the hypothesis.

## N02 — "The filed text" appears in the Conventions as if a reader could open it.

Lines 22–32 and 43 ("The filed text of this roadmap numbers its sections §1–§13", the column "Filed", "the filed text writes e_p") refer to a text that is not part of the roadmap. The table is useful, since the other parts cite those numbers; it could call them "the family's common numbering §1–§13".

## N03 — Two phrases follow the manuscript's wording closely.

In the locator paragraph of 1.1 (line 75), "outside a tolerance interval about r/2 exactly one of the two subtractions applies" shares a run of 11 words with Example 3.119 (OAI26RHE line 12601); in the comparison section (line 416), "of cost at most δ and width at most" shares 8 with Lemma 3.118 (OAI26RHE line 12586). Both are statements of a dozen words that leave little room; "off the band [lo(r), hi(r)] exactly one of the two selections is the cut product" would say the first in the roadmap's own terms.

## N04 — "Tokens" in the opening of 2.6 is not defined here.

"out_m carries m tokens when x carries one and p none" (line 197) uses a word that this roadmap defines nowhere (the token recursion is Part IX's). The track clause says it exactly: order m in every track when x has order 1 and p order 0.

## Questions for the author

- The Check "Why t = 1/2" of 1.1 says that for the knife (0.6, 0.1) and rates 0.4 and 0.6 the tie "need not vanish". Part VI's filed §7(c) gives select(y, x) = s_p(scan_N(y, x)) in the band, so no law forces the tie to vanish, and that is all the Check needs; is there an instance (a stage and two slices) where it is nonzero? I could not build one without Part VI's scan.
- R01: are the designs of Parts V and VI expected before this one is packaged? If so, the first repair needs no edit beyond line 34.

## Adversarial table

Values recomputed by me; "lib" is OAI26lib at 25d68c0, by file and declaration.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(b) tie, Near, Tied | lib Tie: tie, Near, Tied, symmetric, tie_form, tie_rate; r = 0 and r = −1 | definition is s_p(xy) − select(x, y) − select(y, x), as stated; Near(0, 0) holds with a = 0; lo(−1) = −(t − η) > −(t + η) = hi(−1) | as stated; r > 0 needed in (b) | none |
| 1.1(c) near legs | d = (1/2, 0.1), r = 1, rates (0.3, 0.7) and (0.7, 0.3); d = (0.6, 0.1) | lo + hi = 0.4 + 0.6 = 1; a = 0.3 < 0.4 forces b = 0.7 > 0.6: tie = s_p(xy) − 0 − s_p(yx) = 0; a = 0.7: s_p(xy) − s_p(xy) − 0 = 0; at t = 0.6, lo + hi = 1.2 ≠ 1 | holds at t = 1/2 only | none |
| 1.1(d), 1.2(a)–(c) | lib tie_port, localize, on, ideal, congr; P = A, P = {0} | tie(x − x′, y) + tie(x′, y − y′) = tie(x, y) − tie(x′, y′); ports (P, A, P) and (A, P, P) both have product in P for an ideal P | as stated | none |
| 1.2(d) | a = b = 2 | tie(2x, 2y) = 4·tie(x, y); a linear law would give 2·s_p z = 0 | bilinear | none |
| 1.3 diagonal lemma | lib split_diag, diagonal; c = b then c = a; ℤ with ϖ = 2, k = 1, x = 4, 2; ϖ = 4, k = 0, x = 2 | tie(x, x) = tie(u, u) + tie(v, v) + 2·tie(u, v); Lt(c)·Lt(c) ⊆ Lt(2c), 2c ≠ 0; s_p(y²) = tie(y, y) + 2·select(y, y); rates of y² in [2a, 2b], 2a > 0; 16 ∈ 8ℤ, 4 ∈ 4ℤ; 4 ∉ 8ℤ; 4 ∈ 4ℤ, 2 ∉ 4ℤ | as stated; Checks true | none |
| 1.4 ties in a live game | lib Game.tie; C = 1, g = 32 and g = 2 | two moves at g + 1 give Get(g) (c + 1 ≤ a, b with c = g); width a + b + C(g + 1) + 2 ≤ a + b + 2Cg iff C(g − 1) ≥ 2; 35 ≤ 64; 5 > 4 | as stated | N01 |
| 2.5 layers, Pure, purity | lib Layers, Pure, Pure.refl, Pure.tie; B_n = A, B_n = {0}; 3^nℤ₃ | four laws hold for A and {0}; 2 ∉ 3ℤ₃ so twice fails at n = 0, u = 1; diagonal applied with (B_Ln, B_2Ln, B_(2Ln+1), B_(Ln+1)): twice at 2Ln, strict at Ln | as stated | none |
| 2.6(c) log bound | η = 1/8, r = 1, a = 3/8, 5/8; knife (1/2, 0.45), a = 0.05 | abs(log(3/4)) = 0.2877, log(5/4) = 0.2231, both ≤ 0.5; log 10 = 2.3026 > 1.8 | holds; η ≤ 1/8 needed | none |
| 2.6(b), (d) rows | lib Row, Row.single, Row.double; L = 1, 2 | radii ε − 4η, ε − 8η, ε − 16η; 4η + ε − 8ηL ≤ ε − 4ηL iff 4η ≤ 4ηL; Tied(a^i u_0, a^j u_0, a^(i+j) v_0) | as stated | none |
| 2.7 power lemma at 2 (headline) | lib Crown.make; L = 1, 2, 4, 8; L = 1 outputs | costs 4, 8, 16, 32 times e^(−g); 6L + 1 ≤ 8L: 7 ≤ 8, 13 ≤ 16, 25 ≤ 32; width 2(Lw + (L − 1)2Cg) + 2Cg = 2Lw + (2L − 1)2Cg; ties 3 and 8 for L = 2, 4 (2L − 2 + k); at L = 1, y_0 = p, y_1 = x | statement holds; the Summary's level clause fails for y_1 = x | R02 |
| 3.8 prefix relation | lib Prefix, of_rows, quiet; L = 4, m = 2, tint = (1, 1, ϖ, ϖ); L = 1, g = 32 | c = (1, ϖ, 1, ϖ) gives 1, ϖ, ϖ², ϖ³; 4e^(−256) ≤ e^(−128); row window at centre log r_o has radius e^(−4g) − 4ηL ≥ 0 | as stated | none |
| 3.9 decoding, recovery (headline) | lib Decode, transfer, raise, power, unpower, recover, Prefix.decode; 2^nℤ₂ with ϖ = 2, 4, 1; L = 2, (u_0, u_1) = (1, −1), (4, 4), (4, 1) | L(n + 1) ≥ Ln + 1 + i iff i < L; j < i: L(n + 1) + j ≥ Ln + 1 + i; j > i: Ln + j ≥ Ln + 1 + i; ϖ = 4 fails at n = 1, u = 1; ϖ = 1 fails at n = 0, u = 1; sums 0, −1 (level 0), 12 (level 2), 6 (level 1) | as stated | none |
| 3.10 prefix code | lib budget, code; g = 32, L = 1, 2, 4; C = 1, W = 0 | 4L²e^(−t) = 4L^(−6)e^(−8g); log cost −254.61 at L = 1, −262.93 at L = 4, ≤ −33; 4ηL = 4L^(−7)e^(−8g) ≤ e^(−4g); slack 16C(g + log L) + LW(g + log L − 1) + L(g + log L) = 544 at L = 1, 588.48 at L = 2; (b): make, Width.smul, Width.sum are stated for every mode in lib | as stated; (b) sound | N01 |
| 4.11 integral signals, prefix fuel | lib Width.integer, Crown.Fuel, fuel, B, integral, tint_factor; ℚ(√2), (√2 − 1)^n; ℚ(i), ϖ = 1 + i; (m, L) = (1, 4), m = 0 | 0.414^n against 2.414^n; √2 = 1.414 ≤ e, log √2 = 0.3466; exponents n = (0, 1, 0, 1) at L = 4, m = 2; abs(σϖ)^n ≤ e^(nW) ≤ e^(LW); integral uses only lower and dyadic of Scale; m = 0: n = i ≤ L | as stated; (e) sound | none |
| 4.12 seed transaction (headline) | lib seedPrecision, seed_big, seed_small, seed; ε = 1, e^(−1), 10^(−3); L = 1, 4; z = 1 + i | g_1 = 32, e^(−128) = 2.6·10^(−56); 34 ≤ 69.31; 42.29 ≤ 898.72; e^(−33) = 4.66·10^(−15) ≤ 0.9; (2² + 0²)/2 = 2 = abs(1 + i)²; 2e^X ≤ e^(X+2)/2 as 4 ≤ 7.389; seed uses pos of Scale only for L ≥ 1 | as stated; (c) sound | C01 |
| Conventions: Bound | ℚ(i), c = 1 + i, (1 + i)/2; lib Zoom.Bound | √2 ≤ e; norm 1/2, not integral; lib has integral and norm at the active σ | as stated | C01 |
| Summary: diagonal lemma, recovery (headlines) | against 1.3 and 3.9(c) | same hypotheses and conclusion | as stated | none |

## Verified sound

- **Sampled targets (all twelve sections).** 1.1–1.4 against Tie.lean, 2.5–2.7 against Crown.lean, 3.8–3.10 against Prefix.lean, 4.11–4.12 against Lane.lean, each read in full: every definition, hypothesis and constant of the README agrees with the declaration named in its Locators line (every declaration name is present in its file), and each route follows a proof I could read step by step. Hartley.lean: norm_le_har and abs_har_le are there and say what 4.12 uses. Zoom.lean: Bound is the condition of the Conventions. Encoder.lean: Scale has pos, dyadic, lower, upper, freq. Layout.lean: tint.
- **Manuscript locators (7 places).** Definitions 3.116–3.117 and Lemma 3.118 on p. 246; Example 3.119 and "Selecting frequencies above the mean" on p. 247, its sequel to "Exact divisibility" on p. 249; 3.6.8 "Multiplying the order at a prime P" on p. 259 and "Encoding the initial digits" on pp. 259–260. Printed page numbers read from the running heads. Each of the seven differences of the comparison section agrees with the text.
- **Mathlib at the pin (6 declarations).** `Filter.atTop`; `Real.log_le_sub_one_of_pos` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean); `Real.add_one_le_exp` (Mathlib/Analysis/Complex/Exponential.lean); `NumberField.Embeddings.finite_of_norm_le` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean: integral elements with every `φ : K →+* A` bounded, as 4.11(a) uses with A = ℂ); `AddValuation.map_add_of_distinct_val` (Mathlib/RingTheory/Valuation/Basic.lean, with the minimum); `NumberField.RingOfIntegers`.
- **Citations resolved.** PressureLawsAndTaggedPackets at the head of its open pull request: §1.10 states Cube and the bound on abs(σ(y)) through the coordinates at σ and σ̄; §2.9 states Scale, Cube of y ∈ O_K and SeedGate; its Conventions state Arch K, the Hartley coordinate and P(σ). On main: PDE §7.3 (the resonant term of Bony's decomposition), DispersiveHarmonicAnalysis §2.2 (the Coifman–Meyer theorem), EntropyAndSourceCoding §2.1 and TypeTwoComputability §0.2 (prefix codes of words and of initial segments), TateShafarevichFiniteness. Open pull requests: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing.
- **Citations of Parts V and VI, against their filed texts** (no README exists; R01). Part V §3(d)–(e): stages, ports, All, ideal, Ge, Le, rates, positive, points, "lies on", hues; §4(a): watches with positive values, games, Win, Get; §4(c): each rule the routes of 1.4, 2.7 and 3.10 use, including Get(a), Get(b) with c + 1 ≤ a, b; §8(b): modes, admissible, active; §8(c): tint and the prefix code of a layout. Part VI §2(b); §3(a), (c), (d), including "1 has rate 0", s_p(1) = 0 and the slab criterion; §5 with (a), (b), (d); §6 with (a), (b); §7 with (b), (c); §11(a); §12 and (c). All 17 clause citations state what is used.
- **Supplier order.** The dependency check: `candidate: PressureLawsAndTaggedPacketsPartVII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)`; `depcheck: 90 roadmaps, 373 edges, 0 problem(s)`. No UPWARD and no CYCLE line. No `*Needs:*` line names a later part; lists of another roadmap's sections all carry `§§`. The plan declares no gap.
- **Duplication.** A search of main and the open roadmap pull requests for the seed transaction, prefix fuel, pure outputs, the power lemma at 2, Lemma 3.118 and the tie at one half finds nothing; "prefix relation" occurs only as the order on lists (CountableStructureSpacesPartII, DegreeTheory, GlimmEffros). The pinned Tau Ceti has no stage calculus. Overlap check: read PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartII, ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVI (no roadmap on main is listed as close); nothing shared: PressureLawsAndTaggedPackets §2.9 owns the predicate SeedGate, this roadmap the lane transaction it is built from.
- **Organisation.** Four layers named by their mathematics, each divided into numbered sections with a `*Needs:*` line; no sentence says the roadmap follows a source. No Lean file at this stage, so no elaboration was run and none was due.
- Downstream use: the seed transaction 4.12(b) (the lane task of the seed gate, PressureLawsAndTaggedPackets §2.9), 9 clauses: number field, O_K → Mathlib; prefix fuel and B → 4.11(b); Fuel(wide, C) → Part VI §3.12 (R01); live game, Win, watch → Part V §2.4 (R01); Scale, Cube → PressureLawsAndTaggedPackets §2.9; Prefix → 3.8(a); Pure inside it → 2.5(b); stage, hue, track, point → Part V §2.3 and Part VI §1.6 (R01); g_ε → 4.12.
- Downstream use: decoding of a prefix relation 3.9(d) (the recovery Part X applies on radios), 6 clauses: layers → 2.5(a); Decode → 3.9(a); Prefix → 3.8(a); x_i ≡ tint_i·p_i mod h → Part VI §1.6 (R01); Level → 2.5(a); hue → Part V §2.3 (R01).
- Downstream use: the integral prefix code with tint, 4.11(c)–(d) (the prefix of the perturbation gate of Part IX), 7 clauses: prefix fuel → 4.11(b); live game, Get → Part V §2.4 (R01); Scale → PressureLawsAndTaggedPackets §2.9; bounds at Arch K → Mathlib and PressureLawsAndTaggedPackets Conventions; tint → Part V §4.8(c) (R01); Prefix → 3.8(a); the exponent n ≤ L → 4.11(d).
- Filed text: 13 sections compared (§§1–13, with the preamble, the recalled statements (R1)–(R5), "Why it matters" and the sources); departures: none. Every statement and status is carried as filed; "Part I §8" follows that text to PressureLawsAndTaggedPackets §§2.9 and 1.10; (R1)–(R5) are carried as citations of Part VI, as the filed text presents them (see R01 for where they resolve); the section ids of the later parts in the filed Classifications are carried as the roadmaps' names under Downstream consumers, since those parts have no ids yet; C02 is the one citation to bring back to its filed owner.

## Beyond the filed text

3.10(b) (the prefix code in every mode), 4.11(e) and 4.12(c) (m ≤ L = 2^k in place of Scale), each beside the filed clause and said to imply it; the name Bound defined in the Conventions with its witness; 33 Checks. All recomputed above and true.

## Not verifiable

- The READMEs of PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI: they do not exist. Their filed texts were read in their place (R01).
- That the tie can be nonzero off the band when t ≠ 1/2 (the Check "Why t = 1/2" of 1.1): no stage was built; see the question above.
- The library was read as text and not built.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the four layers restate, declaration by declaration, four files of openai/math (lean/OAI/NumberTheory/RankCircuits/Sharp/Gate: Tie, Crown, Prefix, Lane; Apache-2.0, no copyright line in the files); the routes are written out in prose and no line of Lean is quoted.
- Licence: both sources are machine-written and unrefereed (the manifest says so for OAI26RHE and OAI26lib); the scope rests on the maintainers' decision 1 alone.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "972724f172257daff93929c06c3be917e1ace2e1", "job": "REV-DESIGN-PressureLawsAndTaggedPacketsPartVII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
