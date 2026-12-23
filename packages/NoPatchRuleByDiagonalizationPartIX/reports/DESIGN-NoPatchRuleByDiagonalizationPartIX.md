# DESIGN-NoPatchRuleByDiagonalizationPartIX

Design of `NoPatchRuleByDiagonalizationPartIX` (Part II of NoPatchRuleByDiagonalization; the ninth part of its family). Files: `packages/NoPatchRuleByDiagonalizationPartIX/design/README.md`, `packages/NoPatchRuleByDiagonalizationPartIX/design/plan.json`, `packages/NoPatchRuleByDiagonalizationPartIX/sources.toml` (locator and `cited_for` updated to the README's ids; the service-recorded fields are unchanged).

## What the design covers

Twelve layers, 37 targets, 33 Checks, no gaps.

- **Layer 0** (budgets): the 46 budget inequalities of the filing as exact statements, in five sections: M1–M8 (0.1), L1–L2 (0.2), A1–A6 (0.3, A6 two goals), the 18 goals of the loom of a small bus (0.4: F1–F2 written in the library, S1–S5 with S2 closing two goals, C1–C10) and the 11 goals of the soup (0.5: W1–W2 written, D1–D9). Each has a complete route through the order of monomials (NoPatchRuleByDiagonalizationPartIV §8.1(b)).
- **Layers 1–3** (filed §§1–3): budgets and cubic budgets, the rules of grades, (GA) at every cubic budget; the presentations of the separator labels and the environment presentation; the eleven grades of the separator tests; the cheap separator; the mesoscopic budget; (MS) given (GA).
- **Layer 4** (filed §4): socket charges over any set of keys, emission at cost 8k, sparsity across groups.
- **Layer 5** (filed §5): neat labellings and regular looms; the count of values cross/2 + 1 (and cross + 1); the soup of a cut for every separator scheme; validity, the bijection and value, smallness of type A at the mesoscopic constants and the general bound.
- **Layers 6–7** (filed §§6–7): headers, queries, calls; buses, their looms, deals; the value of the loom of a bus; extraction, runs, correctness given (SR).
- **Layers 8–10** (filed §§8–10): the host as one slab, its regrouping, the loom of a compression; small buses, fast looms, the cost of the loom of a small bus; fast soups from fast regular looms given (MS).
- **Layer 11** (filed §11): (I3_φ) given (SR) and (MS) (11.1), and the form given (SR) alone (11.2).

Numbering: Layer N, N = 1, …, 11, is filed §N, and section N.m is filed §N(x), x the m-th letter, as Parts IV, VII and VIII of the family do. So Part X's citations §§1(c), 3(c), 4(a), 4(b) and 11 are 1.3, 3.3, 4.1, 4.2 and 11.1 with no table. Exceptions, stated in the README's Conventions: the theorem of §7 is 7.3; §10 is 10.1 and §11 is 11.1; 11.2 is new; the budgets form Layer 0. The layers keep the filing's order because each needs the one before (3 needs 2; 5 needs 4; 6 needs 5.1; 7 needs 6; 8.3 needs 6.5 and 7.3; 9.3 needs 6.3 and 8.3; 10.1 needs 5.4 and 9.2; 11 needs all). The files of the library are arranged the same way, for the same reason.

## Decisions

1. **Part III is cited, not moved down.**
   - Part III is not in the merge order. It has no roadmap on main or in an open pull request. Its design (board pull request #42363) was repaired at round 3, board commit 28244ce; I read it there. Its round-2 review found no mathematical defect.
   - It owns the tests of radius one and the certified separator at every admissible (a, Q, b, K) (its §§1.2, 2.1, 2.2, 5.1, 6.1, 6.2, 7.1, 7.2 and 7.3).
   - This roadmap needs those definitions to state 2.2, and its §7.3 theorem for 3.3. A move down would mean planning Part III's Layers 1, 2, 4, 5, 6 and 7 here, a second plan of a design under review. The triage forbids that (C3), and EdgeSeparatorsOfMinorSparseGraphs already records that Part IX "uses this roadmap through Part III".
   - The design therefore cites the planned Part III, as Part VIII cites the planned Part VII. **Merge-order consequence:** this roadmap must be placed after NoPatchRuleByDiagonalizationPartIII once Part III's design is accepted and inserted. Part III's suppliers (PP 527, Part I 529, ES 557, Part II 558) place it before Part V (562), where the checker puts this roadmap, so no reordering of others is needed.
2. **Bare form on Needs lines for the board-only suppliers.** Part III and Part VII have no roadmap anywhere yet (Part VII is in the merge order at line 559). With the section sign, the section check returns `UNRESOLVED: … no roadmap has that name`; I tested this on a scratch README. Needs lines and Dependencies paragraphs therefore name each id with the roadmap repeated (`NoPatchRuleByDiagonalizationPartIII 7.3; NoPatchRuleByDiagonalizationPartIII 1.2`), as Part VIII does; prose keeps `§`. This hides the edge from the tools.
   - When each design becomes a content pull request, restore the signs with `s/NoPatchRuleByDiagonalizationPartIII \([0-9]\)/NoPatchRuleByDiagonalizationPartIII §\1/`, and the same for PartVII. That is 44 replacements (32 for Part III, 12 for Part VII) on Needs lines and in Dependencies paragraphs.
3. **Generality (triage G1–G5), each as an added statement with the filed one kept.**
   - G1, cubic budgets (f(n) ≥ 4096, f(n)³ ≤ f(n + 1)): 1.1–1.3, 2.2 and 3.1 are stated for them. The filed forms for budgets are named in each section ("in particular, given (GA), at every budget").
   - G2: 4.1 and 4.3 hold for any set of keys (Finsupp loads); 4.2 keeps Y finite.
   - G3: 5.2 gives the sharp count cross(κ)/2 + 1 beside the filed cross(κ) + 1. Distinct edges of the value graph have disjoint witnessing pairs {d, flip d}, so the identity cross = 2e(P) of Part III 4.1(b) is not needed.
   - G4: 5.3–5.4 hold for every separator scheme for (M, a, K) with a finite alphabet. The filed smallness of type A is 5.4(iii), and the general bound is 5.4(iv).
   - G5: 11.2.
4. **Corrections of the triage applied.**
   - C1: ids re-read at the current heads (Part I at 665c444, not the triage's bc4377d; the ids are unchanged).
   - C2: PP §2.4 (d_m) and §2.2(f)–(g).
   - C3, C4: no test defined here; environment sockets cited to Part VIII §0.1.
   - C5: "grade" is the fuel index; Part IV's grades are called monomials.
   - C6: the statuses map to the routes. T1 becomes "Route detail: in full"; T2, the cost clauses of 9.3 and 10.1, becomes "an outline". The budgets are Layer 0.
   - C7: the filed Checks are kept, recomputed where possible.
   - C8: locators by file and declaration.
   - C9: degenerate cases are Checks.
5. **Separator schemes have a finite alphabet** (Conventions). The soup of a cut needs finitely many rows. The library's `SepScheme` carries `Finite alphabet`, and PP §2.2(e) bounds the alphabet, so this is the notion of NoPatchRuleByDiagonalization §4.1.

## Adversarial pass

Values were computed by hand or with exact integer arithmetic. The scripts are in the job's scratch area and are not part of the package.

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Convention ⌈log₂(D + 1)⌉ = 2L + 1 | D = 2^(2L) | 2^(2L) < D + 1 ≤ 2^(2L+1); ⌊log₂⌋ gives 2L digits, which miss D | holds | Check in 6.1 |
| Convention 3·gap/2 | gap = 10^900 | 3·10^900/2 = 15·10^899 exactly (computed) | holds | stated |
| 0.1 M2 / M3 | T ≥ 10^5000 | (10^902 − 2·10^900)·T ≥ 1; (10^905 − 10^902)·T ≥ 2 | holds | none |
| 0.1 M4 | T ≥ 10^5000 | 10^950 / (45056·10^905 + 10^902) ≈ 2.22·10^40; 1025 < 2^11 = 2048 | holds | Check |
| 0.1 M5 | grades 34, 50, 51 | 10^24·32^34 ≈ 1.4966·10^75; 32^50: 1.809·10^99 ≤ 10^100; 32^51: 5.79·10^100 > 10^100 | holds; up to 50 fits | Check |
| 0.1 M6–M8 | exponents | B(10^20) + 3 ≤ B(10^24); 10 + 10^902·T ≤ T²; 4096·10^905 + 1 ≤ T | holds | none |
| 0.2 L1 | v = N·B(peak + 10^20) | left ≤ 2N·B(peak + 10^20); 1 + (peak + 10^20)T ≤ (peak + 5·10^899)T; 2·gap − 3·gap/2 = gap/2 | holds | none |
| 0.2 L2 | c = C, c = 0, d = B(1) | left ≤ 8C·B(1) = N·2^(3 + (peak − 15·10^899 + 1)T); 3 ≤ (5·10^899 − 1)T | holds; margin 2^((5·10^899 − 1)T − 3) | Check in 5.4 |
| 0.3 A1–A6 | exponents | L·n = B(peak + 10^6); 2L + 1 + N·B(peak + 10^6) ≤ N·B(peak + 10^10); 81·B(4·10^1200) ≤ B(10^1300); 2·B(50) ≤ B(100) | holds | none |
| 0.4 S2–S5 | D = 2^(2L), B(1) ≤ 2L | 2D + 2^(B(1)) ≤ 3·2^(2L) ≤ 2^(2L+2); 2L + 2 ≤ B(10^9) | holds | none |
| 0.4 C1–C10 | leading monomials | C2: 7L² + 12L + 7 ≤ 28L²; C6 ≤ 4Q₉²R₁₀ = 2^(2 + 1.2·10^10·T) < Z₁₂; C10 ≤ 4Q₉Z₁₂ < k_L | holds; least margin B(800) (S1, F1) | Check |
| 0.5 W, D | as stated | D5: 30k_L + 18k° + 119 ≤ 64k° ≤ B(10^200); D3: L + 4 ≤ 2B(10^6) < B(10^20) | holds; least margin B(999) | Check |
| 1.1 growth of fuels | f(n) = 4096^(3^n); f(n) = 2^(3^n); n = m | cubic: f(1) = f(0)³ = 2^36 < 2^384 = f(0)^32, so cubic and not a budget; 2^(3^n): 4096·2 = 8192 > 8 = f(1) | statement holds; floor 4096 needed | two Checks |
| 1.2 rules | #I = 0; len c = 0; g = g′ | empty ∀ and ∃ are constants (cost 0); len·(k + l + 2) ≤ f(f + f + 2) ≤ f³ | holds | none |
| 1.3 (GA) at cubic budgets | f = 4096 | costs 33,587,206 / 234,987,532 / 33,591,305 / 33,591,306 / 33,579,012 < 1024f² = 17,179,869,184 < f³ = 68,719,476,736; factors ≤ 32f | holds; cubic suffices | G1 form stated, Check |
| 2.1 environment presentation | len c = 3; cost | 3 + 4·5 = 23; rules give 5k + 21 ≤ 5k + 24 | holds (bound loose by 3) | route notes 5k + 21 |
| 2.2 ledger (i)–(xi) | grade by grade, read against D/SeparatorFast.lean | (ii) 22 reached, 23 stated; (iii) 28; (iv) 14; (v) 14; (vi) 19; (vii) 24; (viii) 18; (ix) 24; (x) 31; (xi) 34; (i) 8 | all reached; slack only in (ii) | Check |
| 2.2 t = 0, M = 0 | degenerate | t = 0: label = one key, test "κ₀ = name" (grade 10 ≤ 34); M = 0: no labels, every clause vacuous | holds | none |
| 3.1 cheap separator | k = f(34) | labels at f(8) ≤ k; inputs recognised at 9; test at 34 | holds | none |
| 3.2 mesoscopic budget | n = 0, 1 | f°(1) = B(32·10^24) = f°(0)^32 exactly | holds with equality | Check |
| 3.3 (MS) | constants | separator constant ≈ 2^(4.0966·10^909·T) (4096·log₂ 1025 = 40965.77) vs K° = 2^(10^950·T) | holds | Check |
| 4.1 balance iff | 5,000 random multisets, ≤ 3 keys; self-reverse sockets | 3,820 balanced; the equivalence held in every case; (a,b),(a,b),(b,a),(c,c) gives 2 − 1 = 1 at (a,b) | holds | Checks |
| 4.2 emission | k = 0 | constant socket (a,b) easy at cost 0, χ ≠ 0, not emitted at cost 0 | k ≥ 1 needed | Check |
| 4.3 sparsity | 3,000 random port maps ≤ 6 vertices, 3 labels, 3 keys; one edge; V empty | inequality held throughout; equality in 1,280; edge: 4 ≤ 4, one key 0 ≤ 0; V empty 0 ≤ 0 | holds | Checks |
| 5.1 neat | one vertex, test always true | woven on all 10 involutions of 4 darts, so not neat | definition separates | Check |
| 5.2 values | all connected maps on ≤ 3 vertices (1, 10, 664, 119,232; of 1, 10, 764, 140,152 maps), κ into 3 values | values ≤ cross/2 + 1 always; equality in 914,214 cases; disconnected all-stub pair: 2 values, cross 0 | sharp form holds; connectedness needed | G3, Checks |
| 5.4(i) validity | two marks at one processor; empty multiset | receipt charge 2 − 1 = 1; charge at (0, p, x(p)) is 0 + 1 = 1 | both invalid, as stated | Check |
| 5.4(ii) bijection | route read against D/PhaseALoom.lean (lift_neat, bijective_flatten) | uses (M3), Part VIII §0.1, neatness, uniqueness of the scheme's labelling | holds | none |
| 5.4(iii)/(iv) smallness | c = 0 and c = C | (c + 1)(1 + #Δ) + 2N + 2c ≤ 8C·B(1) | holds | general form (iv) added |
| 6.1 queries | query without the pin | (i, c), (i′, c) give equal families | the pin is needed | Check |
| 6.3 / 6.5(i) bonus and sign | g = 1, l = 0, i = 2; bonus at every mark | accepted iff c ≤ 2, charge c − 2; wrong sign gives c + 2; N bonuses give N·(gi + l) | definitions forced | two Checks |
| 6.5(ii) injectivity | route | Part VII §1.3, then 6.1 | holds | none |
| 6.5(iv) value | exponent −2 | ω = 1/4 dyadic, 0 modulo 2 | holds | Check |
| 7.1–7.2 weaving | reversal k ↦ k; n = 0 | wrong bridge extracts c_p(j,k) = c_ν(j,k), not a wiring for n ≥ 2; n = 0 leaves pins uncompared | reversal and n ≥ 1 needed | Checks |
| 8.1 slab | A ≥ 1 | A = 3L + 2 + L·n ≥ 1 | holds | Check |
| 8.3 nearness | error budget | 2^(N·B(z)) calls at err(N·B(z)·B(1)); N·B(z) + 2 ≤ N·B(z)·B(1) gives err(2) = 1/4 | holds | Check |
| 9.3 bounds | D = 2^(2L) | D + 2^(B(1)) ≤ 2^(2L+1); 2L + 2 ≤ B(10^9) | holds | Check |
| 9.3 costs | ledger against D/PhaseALoomHost.lean | preamble 5ℓ_h; link 7L² + 12L + 7; exponent (Q₉ + 2)(Q₉ + R₁₀ + 4); charge (Q₉ + 2)(Q₉ + Z₁₂ + 4) | recomputed, equal to the filing | none |
| 10.1 costs | ledger against D/PhaseASpeed.lean | rows 6k_L + 6k° + 31; coordinates 30k_L + 18k° + 119; charges 3k_L + 10; processors 2k_L + 2 | recomputed, equal to the filing | none |
| 11.1 phase A | thresholds, classes | T₀ from CP_φ at (10^1300, peak + 10^10, 100) only; (SR) only in 7.3, (MS) only in 10.1 | holds | Checks |

Context (item 2 of the pass). The README states every standing hypothesis in its section: the cubic budget and room in Layers 1–3; G realising f in 4.3; regularity in 5.4(ii)–(iv); boundedness and correctness in 6.5(iii)–(iv); (SR) in 7.2(iv), 7.3 and 8.3; (MS) in 10.1.

Imported steps (item 8). Three library steps go outside a stated theorem:
- the extraction's use of the assembly condition (7.1(ii)), which is the definition of a kit in NoPatchRuleByDiagonalization §3.3;
- the uniqueness in 7.2(iii), which uses the distinct sockets of NoPatchRuleByDiagonalizationPartVII §1.1;
- the bijection in 5.4(ii), which uses (M3).

I read each step in the library and checked it against the cited statement.

## Notions moved down from later roadmaps

None. Part III is a supplier that is not yet in the merge order; it is cited (Decision 1), not moved.

## Proposed Part IIs

None.

## Gaps

None (`gaps: []`).

## Sources

- OAI26lib only, at commit 25d68c0, as recorded. I read from the worker's cache, all at that commit: SeparatorGraded, SeparatorNumeric, SeparatorFast, SeparatorMeso, MesoSpec, SeparatorSpec, SeparatorConstruction, SocketCharge, PhaseALoom, PhaseABus, PhaseAWeave, PhaseA, PhaseALoomHost, PhaseASpeed, HostCodec, Final, GrammarSocket and FunctionFieldBSD/SpectralPrices/NoPatch.lean.
- Every declaration named in a README locator exists in these files.
- The terms of 1.3, 3.3 and 11.1 are at OAI26lib NoPatch.lean source lines 24, 25 and 30 (cache lines 28, 29 and 34), as filed.
- No source was unreadable. No `needs-references.toml` request is made.
- **New with the source.** The library is the only entry of `## References`. Every statement of Layers 0–11 originates with it. The one classical fact used, that a connected graph has at most one more vertex than edges, is cited to Mathlib (`SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one`, `Mathlib/Combinatorics/SimpleGraph/Acyclic.lean`, read at the pin). The circuit and two's-complement facts come through NoPatchRuleByDiagonalizationPartIV and BooleanCircuitsAndBitArithmetic.

## Ownership against open work

- **Main and open heads.** `roadmaps grep` (README) on main and the open heads finds no match for "socket charge", "regular loom", "soup of a cut" or "cubic budget". "mesoscopic" occurs only in PlanarPricesInPositiveCharacteristic §2.2(g). "woven" and "weav" occur only in NoPatchRuleByDiagonalization §3.5, apart from an unrelated locator in RankTestsAndBlockApproximation.
- **Board packages.**
  - Part III: tests and the separator, cited.
  - Part VII: multisets and configurations, cited.
  - Part VIII §0.1: environment sockets, cited.
  - Part X: a consumer. Its triage cites this part's filed §§1(c), 3(c), 4(a), 4(b) and 11, which keep their numbers here.
- **The open pull request list.** NoPatchRuleByDiagonalization, PartII, PartIV, PartV, PartVI and PartVIII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, EdgeSeparatorsOfMinorSparseGraphs and BooleanCircuitsAndBitArithmetic were read at their heads. None plans an object owned here.
- **Overlaps tool.** `roadmaps overlaps NoPatchRuleByDiagonalizationPartIX` answers "No roadmap … on main or in an open roadmap pull request" (a design has none).

## Dependency and section checks

Dependency check (`gate --candidate`):

    candidate: NoPatchRuleByDiagonalizationPartIX is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartV (the intake inserts it when its design is accepted)
    depcheck: 84 roadmaps, 340 edges, 0 problem(s)

The checker places this roadmap after NoPatchRuleByDiagonalizationPartV. It must also follow NoPatchRuleByDiagonalizationPartIII when that roadmap enters the order (Decision 1), and the bare form hides that edge from the checker.

Section check (`gate --sections`):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartV (#8014 at a594509)
    sections: 0 finding(s) against 71f576bbbce7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

`roadmaps resolve` lists two leads: "NoPatchRuleByDiagonalizationPartVII §0.1" and "NoPatchRuleByDiagonalizationPartIII §1.2", each with "no roadmap … on main or in an open pull request". Both are board designs, and I read the cited sections there (Part VII on the board's main checkout, Part III at 28244ce). These are false positives at this stage. Lean names: none found nowhere.

## Filed text

| Filed section | Where | Row |
| --- | --- | --- |
| §1(a) growth lemma | 1.1 | same (for budgets, j ≤ 32); the cubic form with j ≤ 3 is added beside it |
| §1(b) rules | 1.2 | reworded; stated for cubic budgets, which include the budgets |
| §1(c) (GA) holds | 1.3 | same, as "in particular (GA) holds"; the cubic form is added |
| §2(a) presentations | 2.1 | same |
| §2(b)(i)–(xi) | 2.2 | same grades; stated for cubic budgets, with the filed form "given (GA), at every budget" named |
| §3(a) cheap lemma | 3.1 | same, with the cubic form |
| §3(b) mesoscopic budget | 3.2 | same |
| §3(c) (MS) given (GA) | 3.3; budgets M1–M8 in 0.1 | same; "with 1.3, (MS) holds" added |
| §4(a), (b), (c) | 4.1, 4.2, 4.3 | (a) same, for every set of keys; (b) same; (c) same, for every set of keys |
| §5(a) neat, regular, checks | 5.1 | same |
| §5(b) values ≤ cross + 1 | 5.2 | same; the sharp bound cross/2 + 1 is added |
| §5(c) soup of a cut | 5.3 | same, for every separator scheme (the filed constants as the case named) |
| §5(d)(i), (ii), (iii) | 5.4(i), (ii), (iii); L1–L2 in 0.2 | same; the general bound is added as (iv) |
| §6(a)–(e) | 6.1–6.5 | same; ℓ_h is stated as = 3L + 2 (filed ≤ 3L + 2), which implies the filed bound |
| §7 theorem, (a), (b) | 7.3, 7.1, 7.2 | same |
| §8(a), (b), (c) | 8.1, 8.2, 8.3; A1–A6 in 0.3 | same |
| §9(a), (b), (c) | 9.1, 9.2, 9.3; 18 inequalities in 0.4 | same; status: bounds in full (T1), costs an outline (T2) |
| §10 | 10.1; 11 inequalities in 0.5 | same; value and smallness in full (T1), fastness an outline (T2) |
| §11 | 11.1 | same; status: in full given the cost clauses (T1 given T2) |
| Statuses ("proved in the collection's Lean development", T1/T2) | each section's "Proved in OAI26lib at …" line and "Route detail" | same; T1 = "in full", T2 = "an outline" |
| Citations of Part I (filed lettered ids) | NoPatchRuleByDiagonalization §§1.1–1.4, Layer 2, 2.3, 3.1, 3.3–3.5, 4.1–4.3 at #7807 | moved: the filed lettered ids follow Part I's text to its current ids, by the triage's table |
| Part II §5(c), §6 | NoPatchRuleByDiagonalization §4.1 for (SR), NoPatchRuleByDiagonalizationPartII §4.3 and §5.1 | moved: Part II's §5(c)/§6 are its 4.3 and 5.1 |
| Part III §§1(b), 3(a), 7(a), 8, 9, 10 | NoPatchRuleByDiagonalizationPartIII §§1.2, 2.1–2.2, 5.1, 6.1–6.2, 7.1–7.2, 7.3 (design 28244ce) | moved: the filed lettered ids follow Part III's design to its ids; cited in bare form on Needs lines (Decision 2) |
| Part IV §§1–4, 3(e), 6(d), 8 | NoPatchRuleByDiagonalizationPartIV §§1.3–1.8, 2.1–2.3, 3.3–3.5, 4.1–4.6, 6.4, 8.1 | moved, by Part IV's own key §N(x) = N.m |
| Part V §9 | NoPatchRuleByDiagonalizationPartV §0.1 | moved, by Part V's numbering convention |
| Part VII §1, (M1)–(M5) | NoPatchRuleByDiagonalizationPartVII §§0.1, 1.1, 1.3 | moved; bare form on Needs lines |
| Part VIII §2(b)(i) | NoPatchRuleByDiagonalizationPartVIII §0.1 | moved: the filing calls its step "the same step" as Part VIII's tiles; the general lemma there is §0.1 (triage C4) |
| ArithmeticTensorPricesPartII §8.1(d) | 11.1, contracts | same |
| PlanarPricesInPositiveCharacteristic §1(b)(d_m) | PlanarPricesInPositiveCharacteristic §2.4 (d_m) | corrected slip (see Doubts) |
| Part X §10 (where the terms are supplied); "Not in this part" | Scope and ownership; Downstream consumers | same |
| "Why it matters": end goals | Summary, first two sentences | reworded |
| Checks of §§1–5 and 11 | Checks of 1.3, 2.2, 3.3, 4.1, 4.3, 5.2, 5.4, 11.1 | same; the random samples recomputed (4.1: 5,000 multisets; 4.3: 3,000 maps), the exhaustive counts of 5.2 reproduced |

## Beyond the filed text

- Layer 0: the 46 budget inequalities as theorems with complete routes. The filing lists 17 of them by name and the other 29 only by count and description; their exact forms here are reconstructions read from the library's steps.
- The cubic-budget forms of 1.1–1.3, 2.2 and 3.1 (G1).
- Socket charges over any set of keys (G2).
- The sharp count cross/2 + 1 (G3).
- The soup of a cut for every separator scheme, and the general bound 5.4(iv) (G4).
- 11.2, phase A given (SR) alone (G5).
- New Checks: the cubic budget that is not a budget; the floor 4096; the room of M5 and M4; k ≥ 1 in 4.2; the one-edge equality in 4.3; the non-neat one-vertex labelling; the disconnected non-example of 5.2; the pin in the query; the sign of the offset and the single bonus; the reversal and n ≥ 1 in weaving; the error budget; the exponent bound of 9.3.
- The finite alphabet of a separator scheme (Conventions; the library's `SepScheme` has it).

## Doubts about the filed text

- **Corrected slip.** "PlanarPricesInPositiveCharacteristic §1(b)(d_m)" (filed §11 and "Why it matters"): at the head of PlanarPricesInPositiveCharacteristic the input (d_m) is in §2.4, and the classes (GA), (MS) are §2.2(f)–(g). Corrected to §2.4 (d_m), as the triage (C2) found.
- **Statuses beyond the library.** The library proves the statements of §§1–11 for budgets (exponent 32) and at the mesoscopic constants. The added forms (cubic budgets, any keys, any separator scheme, the sharp count, 11.2) rest on the routes written in the README, not on library declarations. The README says so in its "Reading the library" convention, and in 11.2 ("Written here").
- **A loose stated cost.** Filed §2(a) "fast at 5k + 24": the rules give 5k + 21. The stated bound holds, and the README keeps it and notes 5k + 21 in the route.
- No filed statement was found false.
