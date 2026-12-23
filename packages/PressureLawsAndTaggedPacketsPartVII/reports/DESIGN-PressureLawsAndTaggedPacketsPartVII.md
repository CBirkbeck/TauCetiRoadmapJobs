# DESIGN-PressureLawsAndTaggedPacketsPartVII: design report

**Design.** `packages/PressureLawsAndTaggedPacketsPartVII/design/README.md` and `design/plan.json`.
- The worker's validator reports: design of PressureLawsAndTaggedPacketsPartVII: 4 layers, 12 targets, 34 tests, 0 gaps.
- `validate_plan` returns no problems. The README scans (process residue, LaTeX, pull-request numbers, private paths, layer ids, target ids) return nothing, and the sign check (`depgraph.sign_problems`) returns [].
- The manifest `packages/PressureLawsAndTaggedPacketsPartVII/sources.toml` keeps its two entries (OAI26RHE, OAI26lib), both certified; `sources check`: 0 problems.
- No references request was filed.
- No `Suggested.lean` at this stage, as for the sibling design of Part VIII. No own Lean name is backticked in the README; library names are in plain type, and the backticked names are Mathlib's.

## What the design covers

The roadmap is Part VII of the PressureLawsAndTaggedPackets family: the piece of the gate calculus at the prime 2 between the binary selector (Part VI) and the gates (Parts IX and X). It restates four files of the formal library OAI26lib (`lean/OAI/NumberTheory/RankCircuits/Sharp/Gate`: Tie, Crown, Prefix, Lane), with the manuscript OAI26RHE cited for the comparison (Lemma 3.118, Example 3.119, the paragraphs of 3.6.8).

There are four layers, named by their mathematics (triage G6). Section ids keep the filed numbers as minor ids (triage G3).
- **Layer 1, ties at one half.** 1.1 the tie, Near, Tied; 1.2 what a tie carries; 1.3 the diagonal lemma; 1.4 ties in a live game.
- **Layer 2, layers, pure outputs, rows and the power lemma at 2.** 2.5 layers on a stage and pure outputs; 2.6 rows, the log bound, doubling; 2.7 the power lemma at 2.
- **Layer 3, prefix relations, decoding and the prefix code.** 3.8 the prefix relation; 3.9 decoding and recovery; 3.10 the prefix code, (a) as filed in the wide mode and (b) in every mode.
- **Layer 4, integral signals, prefix fuel and the seed transaction.** 4.11 integral widths, prefix fuel, the integral prefix code ((c) as filed with Scale, (e) for every m ≤ L = 2^k), tint; 4.12 the seed precision and the seed transaction ((b) as filed with Scale, (c) for every m ≤ L = 2^k).
- The filed §13 is the section "Comparison with the manuscript" after the layers, with its seven numbered differences.

**Suppliers.**
- PressureLawsAndTaggedPackets (Part I, open pull request at 4300cfd, in the merge order): §§1.10 and 2.9, and its Conventions.
- PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 and 4.8 (its filed §§3, 4, 8).
- PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6, 2.7, 3.11 and 3.12 (its filed §§2, 3, 5, 6, 7, 11, 12).
- Mathlib.

**Consumers.** PressureLawsAndTaggedPacketsPartIX (the prefix of the perturbation gate), PressureLawsAndTaggedPacketsPartX (layers and decoding on radios, the seed gate, the gate step), PressureLawsAndTaggedPacketsPartXII (the seed transaction). Named under Downstream consumers by name and README id of this roadmap, with no section id of theirs (triage G5).

**End goal in the Summary.** As filed: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, reached through the family's packet estimates and Parts IX and X. TateShafarevichFiniteness is on main; ZerosOfEllipticLFunctions and RankAndOrderOfVanishing are open roadmap pull requests (`roadmaps list`; Part I's Conventions cite RankAndOrderOfVanishing §4.1). The Summary has about 465 words, not counting symbols.

### Decisions

1. **Citing Parts V and VI (triage R1).** Both are triaged targets on the board: briefs merged, no design, not in the merge order (`git log --all -- packages/PressureLawsAndTaggedPacketsPart{V,VI}/design/README.md` is empty). Their triages fix their README ids as the filed numbers: Part V G3 gives 2.3, 2.4 and 4.8 for §§3, 4 and 8; Part VI G6 gives 1.2, 1.3, 1.5, 1.6, 2.7, 3.11 and 3.12 for §§2, 3, 5, 6, 7, 11 and 12. The Needs lines cite those ids with signed lists, as the sibling design of Part VIII does. Restating their statements here would make a second owner of the stage calculus, and moving them down would re-plan two roadmaps; so neither was done. The consequence is the 41 section-check lines below.
2. **The recalled statements (R1)–(R5) are citations (triage G1).** They are no section of this roadmap; the Conventions carry one paragraph, "What is taken from Part VI", that lists by Part VI's README ids what the routes use, and every Needs line cites those ids. I checked each recalled statement against Part VI's filed text: (R1) is Part VI §§2(b), 3(a), 3(c)–(d); (R2) is §5(a), (b), (d) (the expansion over slices is §5(d), doubles, with the joins of §5); (R3) is §7(b)–(c); (R4) is §6(a)–(b); (R5) is §11(a) and §12(c). They agree with the library files Rates, Form, Knife, Track, Width and Selector at 25d68c0.
3. **Bound (triage G2).** Neither Part V nor Part VI has a design, and neither filed text names the condition: Part V §8(b) inlines it in Digits, and Part VI §11(a) inlines it in the scaling law of widths. By option 3 of G2 this roadmap defines Bound(z, b, c) once, in its Conventions, as the name of that condition, with a witness over ℚ(i). Part IX's triage points "Bound" at Part VI §11(a); both readings name the same predicate (library `Zoom.Bound`).
4. **General forms (triage G7).**
   - 3.10(b), the prefix code in every mode: the library's `code` says it writes the wide mode "for simplicity"; its route uses `make` (stated for every mode) and the width laws of Part VI §11(a) (every mode). The filed 3.10(a) follows.
   - 4.11(e) and 4.12(c), with "m ≤ L and L = 2^k" in place of Scale(m, L, a): `Fuel.integral` uses only `hs.lower` and `hs.dyadic`, and `Fuel.seed` uses `hs.pos` only to get L ≥ 1, which L = 2^k gives. The filed 4.11(c) and 4.12(b) follow, and stay final targets.
   - No power lemma at an odd prime (G7(c)): it is stated in the comparison as a statement the manuscript makes. Rows of length other than 2^k are not available (G7(d)); a Check records it.
5. **Notation.** The filed e_p (slice at a point) is written s_p, as in Part VI and in the sibling Part VIII, so that e is the map of a watch (R, e); the filed watch v and its values v(x) are written (R, e) and e(x), since v is also a row in 2.6(d) and w a width. In 2.6(d) the near points are q, q′. These renamings are recorded in the Conventions and in the table under "Filed text".
6. **Layer 1 and Layer 2 numbering.** Ids 1.1–1.4, 2.5–2.7, 3.8–3.10, 4.11–4.12 (minor id = filed number). The worker's `readme_targets` reads all 12 sections; the section check accepts them.
7. **The comparison section.** It is a `##` section after the layers and before Downstream consumers, outside the layers (triage G6). The section check reports no UNSECTIONED line for it.

## Adversarial pass

One row per statement; abs(·) is the absolute value.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: knife at t = 1/2 | d = (1/2, 0.1), d = (0.6, 0.1), r = 1 | lo + hi = 0.4 + 0.6 = 1; 0.5 + 0.7 = 1.2 | lo(r) + hi(r) = r only at t = 1/2 | witness in Conventions; Check in 1.1 |
| Conventions: Bound | ℚ(i), c = 1 + i and (1 + i)/2, b = 1 | abs(σ(1 + i)) = 1.414 ≤ e = 2.718; (1 + i)/2 has norm 1/2, not integral | holds; fails | witness added |
| 1.1(a) tie at the unit | x = y = 1, any point p | s_p(1) = 0; 1 has rate 0 < lo(r_p), so both selections are 0 | tie(1, 1) = 0, of every rate | Check |
| 1.1(b) symmetry, form, rate | swap of x and y | s_p(xy) = s_p(yx); the two selector terms exchange | holds | none |
| 1.1(b) Near gives a > 0 | r = 0, a = 0; r = −1 | lo(0) = hi(0) = 0, so Near(0, 0) holds and 0 is not positive; lo(−1) = −(t − η) > −(t + η) = hi(−1), so Near(−1, ·) is empty | r > 0 is needed | Check |
| 1.1(c) near legs | d = (1/2, 0.1), r = 1, rates (0.3, 0.7); d = (0.6, 0.1), rates (0.4, 0.6) | first: select(x, y) = 0, select(y, x) = s_p(yx), tie 0; second: 0.4 < lo = 0.5 so select(x, y) = 0, but 0.6 lies in [0.5, 0.7], so select(y, x) is the scan and the tie is not forced to 0 | t = 1/2 is needed | Check |
| 1.1(d) localisation | V = {0}; x, y positive | every near pair gives tie 0, the expansion gives tie(x, y) ∈ {0} | consistent | none |
| 1.2(a)–(c) | P = Q = V = A; P = {0} (trivial hue) | (b) with A: nothing to prove; (c) with {0}: x = x′, y = y′ give s_p z = s_p z′ (both equal tie_(N,p)(x, y) for N large for both) | consistent | none |
| 1.2(d) scaling | a = b = 2; a = 0 | tie(2x, 2y) = 4·tie(x, y), so Tied(2x, 2y, 4z); a law with 2z would ask s_p(2z) = s_p(4z), false where s_p z ≠ 0 in characteristic 0; a = 0: Tied(0, by, 0), as tie(0, ·) = 0 | bilinear | Check |
| 1.3 diagonal, hypothesis on P, V, W | S = ℤ, ϖ = 2, k = 1, x = 4 and x = 2; S = ℤ, ϖ = 4, k = 0, x = 2 | 16 ∈ 8ℤ and 4 ∈ 4ℤ; 4 ∉ 8ℤ; 4 ∈ 4ℤ but 2 ∉ 4ℤ | strict needs a reduced quotient | Checks |
| 1.3 route, Step 1 | c = 1, c = −1 | 2c = 2, −2, both ≠ 0, so the cuts at 2c split the sum | holds for every c ≠ 0 | none |
| 1.3 route, Step 3 | 0 < a < b | slices of y² in Ge(2a) ∩ Le(2b); rate r ≥ 2a > 0, so (i, r) is a point | holds | none |
| 1.4 width margin | C = 1, g = 32; C = 1, g = 2 | C(g + 1) + 2 = 35 ≤ 64 = 2Cg; at g = 2: 5 > 4 | needs C(g − 1) ≥ 2, given by g ≥ 32 | Check |
| 1.4 two selections | d = (1/2, 0.1), rates (0.3, 0.7) | select(x, y) = 0, select(y, x) = s_p(yx) | the selector is not symmetric: u′ is needed | Check |
| 2.5(a) layers | B_n = A; B_n = {0}; the arithmetic 2^nℤ₂ and 3^nℤ₃ | all four laws for A and {0}; twice in ℤ₂: 2u ∈ 2^(n+1)ℤ₂; in ℤ₃, n = 0, u = 1: 2 ∉ 3ℤ₃ | laws consistent; twice pins the prime 2 | Checks |
| 2.5(b) Pure | L = 1, y = p; p of exact level l; y = 0 | 1·n = n; Level(Ll, y), not Level(Ll + 1, y); y = 0 has Level(Ll + 1), which would give Level(l + 1, p) | Pure is the level equality; next excludes 0 | Check |
| 2.5(c) purity under a diagonal tie | L = 1, x = p (Pure.refl), y a tie of p with itself | gives Pure(2, p, y): level 2n | matches y_0 of 2.7 at L = 2 | none |
| 2.6(a) junk value | L = 0 | log 0 = 0 in Mathlib; no statement uses Row(0, …) (2.6(d) has L ≥ 1, 2.7 has L = 2^k ≥ 1) | no junk enters | none |
| 2.6(b) | η = 0; η = −1 | radius ε − 4η = ε; for η < 0 the radius ε + 4 exceeds ε, and a window does not pass to a larger radius | η ≥ 0 needed | kept |
| 2.6(c) log bound | η = 1/8, r = 1, a = 3/8 and 5/8; η = 0.45, a = 0.05 | 0.288 and 0.223 ≤ 0.5; abs(log 0.1) = 2.303 > 1.8 (the lower edge fails from η ≈ 0.398) | a bound on η is needed | Checks |
| 2.6(d) radii | L = 1, 2 | ε − 4η → ε − 8η → ε − 16η; 4η + ε − 8ηL ≤ ε − 4ηL iff 4η ≤ 4ηL | holds for L ≥ 1, η > 0 | Check |
| 2.6(d) indices | L = 1, m = 0, 1, 2 | (0, 0), (1, 0), (1, 1) | i, j ≤ L and i + j = m | Check (in 2.7) |
| 2.7 power lemma | L = 1, 2, 4, 8; g = 32 | costs 4, 8, 16, 32 e^(−g); doubling 7 ≤ 8, 13 ≤ 16, 25 ≤ 32; widths w, 2w + 2Cg, 4w + 6Cg, 8w + 14Cg; e^(−32) = 1.27·10^(−14) ≤ 1/8; ties 3 and 8 for L = 2, 4 | holds | Checks |
| 2.7 L = 3 | doubling from 1 | 1, 2, 4, … | excluded | Check |
| 3.8(b) multipliers | L = 4, m = 2, tint = (1, 1, ϖ, ϖ) | c = (1, ϖ, 1, ϖ): 1, ϖ, ϖ², ϖ³ | holds | Check |
| 3.8(b) radius | L = 1, g = 32, η = e^(−256) | 4e^(−256) ≤ e^(−128) | holds | Check |
| 3.8(a) at L = 0 | Fin 0 | track clause: s_o y ∈ T(m, r_o) unconditionally; specialize: y ≡ 0 | of_rows gives y = 0, which satisfies both | none |
| 3.8(c) quietness | trivial hue {0} | x_i = tint_i p_i exactly and s_o p_i = 0 at every point; then y lies on {0} | consistent | none |
| 3.9(a) decode | arithmetic 2^nℤ₂, ϖ = 2, 4, 1 | holds; fails at n = 1, u = 1 (4 ∈ 4ℤ₂, 1 ∉ 2ℤ₂); fails at n = 0, u = 1 | the step clause pins ϖ to order one | Check |
| 3.9(b)–(c) recovery | arithmetic ℤ₂, L = 2: (u_0, u_1) = (1, −1), (4, 4), (4, 1) | u_0 + u_1 = 0 (every level); u_0 + 2u_1 = −1 (level 0), 12 (level 2 = min(2, 3)), 6 (level 1 < 2) | multipliers needed; consistent with min(L·l_i + i) | Check |
| 3.9(c) at L = 1 | Pure(1, p, u) | Level(n, u) and next give Level(n, p) directly | consistent | none |
| 3.10 constants | g = 32, L = 1, 2, 4 | t = 256, 261.5, 267.1; log cost −254.6, −258.8, −262.9 ≤ −33; log(4ηL) −254.6, −259.5, −264.3 ≤ −128 | holds | Check |
| 3.10 width slack | C = 1, W = 0, g = 32, L = 1, 2, 4 | 544, 588.5, 667.7 ≥ log L = 0, 0.69, 1.39 | holds | Check |
| 3.10(b) every mode | focus(σ) | Bound and widths are defined in every mode; `make` is stated for every mode | route unchanged | clause added (G7(a)) |
| 4.11(a) integral widths | ℚ(√2), n ↦ (√2 − 1)^n | bounded by 1 at one embedding, (1 + √2)^n at the other; infinitely many values | the bound at every σ is needed | Check |
| 4.11(b) prefix fuel | ℚ(i), ϖ = 1 + i, C ≥ 1 | √2 ≤ e^1 (and ≤ e^(log √2)); β ≥ 17, B ≥ 17000 | holds | Check |
| 4.11(c)/(e) | (m, L) = (1, 4); m = 0 | L > 2m, so no Scale, while (e) applies; m = 0: t_i^0 = 1, n = i | (e) is strictly wider | Check |
| 4.11(d) tint | L = 4, m = 2; L = 4, m = 5 | n = (0, 1, 0, 1); for m = 5 every i < m, n = i ≤ L | holds for every m | Check |
| 4.12(a) seed precision | ε = 1, e^(−1), 10^(−6); ε = e^10 | g = 32, 33, 45.8; e^(−4g) = 2.6·10^(−56), 4.7·10^(−58), 2.6·10^(−80), each ≤ ε/100; ε = e^10 gives g = 22 < 32 | ε ≤ 1 needed | Check |
| 4.12(b)/(c) seed transaction | L = 1, 2, 4 with ε = 1 and 10^(−3); 1 + i in ℚ(i) | 34 ≤ 69.3, 34.7 ≤ 138.6, 35.4 ≤ 207.9, 40.9 ≤ 760.1, 42.3 ≤ 898.7; har_σ(1 + i) = 2, har_σ̄(1 + i) = 0, (4 + 0)/2 = 2 = abs(σ(1 + i))²; e^(−33) = 4.7·10^(−15) ≤ 0.9; 4 ≤ e² = 7.39 | holds | Checks |

**Context.** Every standing hypothesis is in its statement: t = 1/2 in 1.1(c)–(d), 1.2(a)–(c), 1.3, 2.5(c), 2.6(c)–(d); positivity in 1.1(d), 1.2, 1.3, 2.5(c), 2.6(d); η ≤ 1/8 in 2.6(c)–(d); L ≥ 1 in 2.6(d); L = 2^k in 2.7, 3.10, 4.11(e), 4.12(c); K a number field in Layer 4.

**Generality.** The README states what the library states, and goes wider in three places: 3.10(b), 4.11(e) and 4.12(c). The tie, Near and Tied are for every knife; the diagonal lemma for abstract ports; layers on every stage; rows for every track; decoding at every ϖ. The prime 2 is not a narrowing below the sources' support at the generality the calculus has (G7(c)).

**Vacuity.** Each existential conclusion ties its data to the construction (Row, Prefix, Tied at every watch of the scope). The headlines name objects defined here.

**Imported lemmas.** Every step of every route is a statement of Part V's or Part VI's filed text at the ids their triages fix, checked against the library files Rates, Form, Knife, Track, Width, Selector, Game and Stage at 25d68c0; a Mathlib declaration read at the pin (9a422c5b432b):
- `NumberField.Embeddings.finite_of_norm_le` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean:109);
- `Real.log_le_sub_one_of_pos` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:309);
- `Real.add_one_le_exp` (Mathlib/Analysis/Complex/Exponential.lean:659);
- `AddValuation.map_add_of_distinct_val` (Mathlib/RingTheory/Valuation/Basic.lean:1255), named for comparison only;

or an earlier section here. The Hartley bound is Part I §1.10, which the library has as `norm_le_har` and `abs_har_le` (Analytic/Hartley.lean).

## Locators checked

Every declaration named in the README's Locators lines exists in the extraction of its file at 25d68c0. File line L is extraction line L + 4, and every filed line locator agrees. Examples:
- Tie: tie :19 (OAI26lib line 23), Near :23, Tied :29, tie_port :58, tie_on :71, Tied.localize :79, congr :100, scale :116, split_diag :132, diagonal :171, Game.tie :214.
- Crown: Layers :18, Pure :53, Pure.refl :60, Pure.tie :64, Row :79, Row.single :87, log_near :101, Row.double :117, make :146.
- Prefix: Prefix :19, of_rows :32, quiet :49, Decode :63, transfer :71, raise :77, power :82, unpower :88, recover :103, Prefix.decode :134, budget :147, code :150.
- Lane: liftO :16, Width.integer :22, Fuel :30, fuel :39, B :48, budget_ok :51, big :55, integral :60, tint_factor :92, seedPrecision :99, seed_big :103, seed_small :106, seed :111.

None of the four restated files contains `sorry`.

Manuscript pages were checked in the PDF text by page marker; the markers equal the printed pages (running heads):
- 3.6.4, Definitions 3.116–3.117 and Lemma 3.118: p. 246 (OAI26RHE lines 12571–12594).
- Example 3.119 and "Selecting frequencies above the mean": p. 247 (lines 12597–12602), with its sequel ("The value away from a tie", "The slope test", "Cancellation away from the mean", "Exact divisibility") to p. 249 (lines 12620–12753).
- 3.6.8: p. 257 (line 13123); "Multiplying the order at a prime P": p. 259 (line 13231); "Encoding the initial digits": pp. 259–260 (lines 13246–13273).

## Notions moved down, proposed Part IIs, gaps

- **Notions moved down from later roadmaps:** none. No Needs or Dependencies line names a later part (VIII–XII).
- **Proposed Part IIs:** none. The power lemma at an odd prime would need a P-ary selection calculus (the manuscript's operations K_k, pp. 247–249) that no part of the family plans; it is not asked for by any consumer.
- **Gaps:** none. Every prerequisite is a section of Part I, V or VI, a Mathlib declaration, or an earlier section here.

## Ownership

I checked ownership against main, the open roadmap pull requests at their heads, and the board's packages:
- `roadmaps grep -i` for "Lemma 3\.118", "Example 3\.119", "prefix fuel", "seed transaction", "pure output", "Crown\.lean", "Sharp/Gate" and "PressureLawsAndTaggedPacketsPartVII" matches nothing on main or in any open roadmap pull request. "power lemma", "diagonal lemma" and "near-diagonal" match only unrelated texts (Cayley–Hamilton power lemmas in BelyiMaps, diagonal lemmas of ∞-categories and K-theory, near-diagonal kernel asymptotics).
- `roadmaps overlaps PressureLawsAndTaggedPacketsPartVII` answers that no such roadmap exists yet. `roadmaps overlaps PressureLawsAndTaggedPackets` lists no open pull request that changes Part I and no dropped id.
- The pinned Tau Ceti (f98bd9c3c208) has no stage calculus: its only `Stage` structures are private helpers in unrelated files.
- Within the family, the board briefs of Parts V, VI, VIII and IX and the design of Part VIII assign the objects as this design does: the stage calculus, the selector, widths and fuel to Parts V–VI; the triform to Part VIII; tokens and the perturbation gate to Part IX; radios and the gate step to Part X. Part VIII's design names "the tie and the power lemma at 2" as this roadmap's.
- `board-packages-index.txt` lists no package under review.

## Dependency check

```
candidate: PressureLawsAndTaggedPacketsPartVII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
depcheck: 86 roadmaps, 342 edges, 0 problem(s)
```

- There is no UPWARD and no CYCLE line.
- The check places the candidate after PressureLawsAndTaggedPackets, its last supplier in the merge order. Parts V and VI are not in the merge order, so the check cannot place it after them; this roadmap belongs right after PressureLawsAndTaggedPacketsPartVI.

## Section check

`gate --sections` reads Part I at the head of its open pull request (#7656 at 4300cfd) and gives 41 findings, all of the form `UNRESOLVED: …: PressureLawsAndTaggedPacketsPartV(I) §x.y: no roadmap has that name`:
- Part V: §2.3 ×6, §2.4 ×5, §4.8 ×2;
- Part VI: §1.2 ×3, §1.3 ×7, §1.5 ×3, §1.6 ×3, §2.7 ×4, §3.11 ×4, §3.12 ×4;
- on the twelve Needs lines (README lines 73, 103, 121, 137, 184, 215, 234, 275, 302, 324, 366 and 393).

There are no CYCLE, HELD, NO-NEEDS or UNSECTIONED lines, and the Part I citations resolve.

These findings cannot be cleared by an edit here: the two suppliers exist only as triaged board targets, with no design, no pull request and no place in the merge order (triage R1). Deleting or disguising the citations would hide real prerequisites, so I did neither.

**Proof that the Needs lines are otherwise sound.**
- A scratch clone of the content repository at cfe58ee08, with Part I's README from #7656, stub READMEs for Part V (headings 1.1, 1.2, 2.3–2.5, 3.6, 3.7, 4.8, 4.9) and Part VI (headings 1.1–1.6, 2.7, 2.8, 3.9–3.13), and this design README.
- `check_sections.py --roadmap PressureLawsAndTaggedPacketsPartVII`: 0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors (on the final README).
- Negative control: changing one cited id to §3.97 gives "PressureLawsAndTaggedPacketsPartVI §3.97: not in the README".
- The citation reader (`gen_umbrella` `Tree.refs`) attributes the own ids on the Needs and Dependencies lines to this roadmap (1.1 ×5, 1.2 ×3, 1.3 ×2, 1.4, 2.5 ×5, 2.6 ×3, 2.7, 3.8 ×3, 3.10 ×2, 4.11 ×2) and Part VI's 1.2, 1.3, 1.5, 1.6 to Part VI, so no own id collides with a supplier id. The comparison citations PDE §7.3, DispersiveHarmonicAnalysis §2.2, EntropyAndSourceCoding §2.1 and TypeTwoComputability §0.2 resolve on main.

`roadmaps resolve` lists only the expected leads (Parts V and VI found nowhere) and no Lean name found nowhere.

## Sources

- **Read:** OAI26RHE pp. 245–260, and OAI26lib at 25d68c0: Tie (the package key), and through the sources service into scratch manifests Crown, Prefix, Lane, Selector, Knife, Width, Form, Rates, Track, Game, Stage, Sharp/Zoom, Sharp/Layout and Analytic/Hartley. No per-module key was added to the package manifest.
- **Could not read:** none needed.
- **Manifest edits:** OAI26RHE's locator now lists only the places the README cites (3.6.4 with Definitions 3.116–3.117 and Lemma 3.118, p. 246; Example 3.119 and the selection above the mean, pp. 247–249; the paragraphs of 3.6.8, pp. 259–260), and its `cited_for` names README ids. OAI26lib's locator maps files to sections; its version note lists the files read; `cited_for` names README ids.
- **Statements new with the collection.** The References hold only the collection's manuscript and library. Every definition and theorem of 1.1–4.12 is the collection's own (the filed Classifications say so). The exceptions are standard facts cited to Mathlib (the finiteness of algebraic integers of bounded house, log x ≤ x − 1, x + 1 ≤ e^x, the ultrametric equality named for comparison), the elementary algebra of a reduced quotient in a Check of 1.3 (proved there in one line), and the paraproduct comparison, which points at PDE §7.3, whose own citation is Bahouri–Chemin–Danchin.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| Scope paragraph (parts, subjects, prime 2) | Summary; Conventions (The family; Numbering); Scope and ownership (Boundaries) | reworded. "Part VIII §1(a)" and "§1(d)" become PressureLawsAndTaggedPacketsPartVIII named without a section id (triage G5). |
| The analytic input | Conventions (What does not occur) | reworded. "RankAndOrderOfVanishing §5" is named as the prime-count statement P of Part I's Conventions (triage G4; the statement is RankAndOrderOfVanishing §4.1 there). |
| What the statuses mean | Conventions (Sources and status) | reworded |
| Owned elsewhere | Exact supplier contracts; Conventions | cited: PressureLawsAndTaggedPackets §§1.10 and 2.9 and Conventions; PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 and 4.8; PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6, 2.7, 3.11 and 3.12; Part III §10 named only (no use) |
| (R1)–(R5) | Conventions (What is taken from Part VI); Needs lines | cited: PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6, 2.7, 3.11 and 3.12 (triage G1); the name Bound defined in the Conventions (G2) |
| Notation and conventions | Conventions | reworded: e_p → s_p; watch v → (R, e) with values e(x) |
| §1(a)–(d) | 1.1(a)–(d) | same (e_p → s_p) |
| §2(a)–(d) | 1.2(a)–(d) | same |
| §3 | 1.3 | same |
| §4 | 1.4 | same (watches as (R, e)) |
| §5(a)–(c) | 2.5(a)–(c) | same |
| §6(a)–(d) | 2.6(a)–(d) | same; the near points of the route are q, q′ |
| §7 | 2.7 | same |
| §8(a)–(c) | 3.8(a)–(c) | same |
| §9(a)–(d) | 3.9(a)–(d) | same |
| §10 | 3.10(a) | same; 3.10(b) added beside it and said to imply it |
| §11(a)–(d) | 4.11(a)–(d) | same; 4.11(e) added beside (c) and said to imply it |
| §12(a)–(b) | 4.12(a)–(b) | same; 4.12(c) added beside (b) and said to imply it |
| §13 | Comparison with the manuscript | reworded: the lines of build/main.tex are replaced by printed numbers and pages; the seven differences kept |
| Classifications of §§1–12 | Locators lines of each section; Downstream consumers | reworded: consumer sentences naming Parts IX, X and XII by section become Downstream consumers with no section ids of theirs (G5) |
| Why it matters | Summary (end goal) | reworded |
| Known sources | References, sources.toml | reworded: printed numbers only |

## Beyond the filed text

- **Added clauses.** 3.10(b), the prefix code in every mode; 4.11(e) and 4.12(c), the integral prefix code and the seed transaction for every m ≤ L = 2^k (triage G7(a)–(b)).
- **Checks.** The Checks of the README, each with computed values (table above), among them the non-examples for t ≠ 1/2, a wide knife, ϖ = 4 and ϖ = 1 in decoding, a sum without multipliers, a bound at one embedding, ε > 1, and L = 3.
- **Conventions.** The witnesses for the knife and for Bound; the numbering table; the list of words that name other objects elsewhere (triage G8).
- **Comparison with Mathlib.** The ultrametric equality `AddValuation.map_add_of_distinct_val`, named in the locators of 3.9 as the classical fact the filed Classification mentions.
- **Supplier contracts.** Written out clause by clause for Parts I, V and VI.

## Doubts about the filed text

- None of the filed statements is false or unstatable that I could find. I checked every route and every numerical side condition (table above).
- Plain slips corrected: "RankAndOrderOfVanishing §5" is stale (the statement P is RankAndOrderOfVanishing §4.1, as Part I's Conventions say), and it is cited only through Part I's Conventions; "Part I §8" is Part I §2.9 and "Part I Notation" is its Conventions; Parts V and VI are cited at their triage ids.
- The filed remark that Mathlib's `finite_of_norm_le` was read at another revision is moot: the pinned Mathlib has it at Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean:109.

## Notes for the maintainers

- **Sequencing.** This design cites PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI at the ids their triages fix; neither has a design yet. The 41 section-check lines resolve only when both are designed and readable by the check, and this roadmap's package should wait for them. If either design departs from its triage's id table, the Needs lines here must be re-pointed.
- **Merge order.** The roadmap belongs after Part VI (and after Part I). It and Part VIII are independent.
- **Bound.** Defined here by triage G2's third option. If Part VI's design names the condition in its §3.11, the Conventions bullet should become a citation of it; Part IX's triage already points there.
- **Part VI's design** should carry what the routes here use: §1.2(b) (a port containing every slice of x contains x), §1.3(a), (c), (d) (cuts, slabs, the location of a rate, the slab criterion), §1.5(d) (the expansion of a form over pairs of slices), §2.7(b)–(c), §3.11(a), §3.12(c).

## Untrusted text

I read as data the filed text, the briefs of Parts V, VI, VIII and IX, the Part VIII design, Part I's README at its pull-request head, the library files and the manuscript. None of them asked me to run a command, change files or contact a service.
