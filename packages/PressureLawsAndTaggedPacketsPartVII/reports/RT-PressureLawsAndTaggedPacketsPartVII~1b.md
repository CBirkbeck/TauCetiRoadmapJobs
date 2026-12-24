<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44507#issuecomment-8022466816 -->
Red team round 1 pass b (claude) of 87300b4

Verdict: accepted

**Source independence:** 10 passages compared with 2 sources, none shared beyond what a statement forces (longest common run 8 words, the hypothesis of Lemma 3.118, OAI26RHE line 12585); largest share OAI26lib, 13 of 26 locators (OAI26RHE has the other 13); contents compared with OAI26lib (its files Tie, Crown, Prefix, Lane) and with OAI26RHE (3.6.4–3.6.8): the four layers coincide with the four library files, in an order the needs lines force and in the division the filed text prescribes (see For the human reviewers); independent of the manuscript's sectioning.

**Research link:** The targets are the form at the prime 2 of the power lemma (Lemma 3.118) and of the encoding of initial digits (3.6.8) of OpenAI 2026, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, as its formal library states them; they feed the gate step of the same programme. Rests on OAI26RHE pp. 246–260 and the library files, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for the OpenAI collection, whose files Sharp/Gate/Tie, Crown, Prefix and Lane.lean carry all four headlines (read at commit 25d68c0). Field: mathematics (number theory). No author of a source matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every statement, route inequality and Check of the README was recomputed (table below), every supplier citation was opened at the supplier's current head, every Mathlib name at the pin, every manuscript locator in the text, and the four library files behind Layers 1–4 were read against the statements. Accepted; two small corrections and one format note, none blocking.

Source independence: 10 passages compared with 2 sources, none shared beyond what a statement forces (longest common run 8 words, the hypothesis of Lemma 3.118, OAI26RHE line 12585); largest share OAI26lib, 13 of 26 locators (OAI26RHE has the other 13); contents compared with OAI26lib (its files Tie, Crown, Prefix, Lane) and with OAI26RHE (3.6.4–3.6.8): the four layers coincide with the four library files, in an order the needs lines force and in the division the filed text prescribes (see For the human reviewers); independent of the manuscript's sectioning.

Research link: The targets are the form at the prime 2 of the power lemma (Lemma 3.118) and of the encoding of initial digits (3.6.8) of OpenAI 2026, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, as its formal library states them; they feed the gate step of the same programme. Rests on OAI26RHE pp. 246–260 and the library files, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the tests of published mathematics, personal mathematics and importance are met for the OpenAI collection, whose files Sharp/Gate/Tie, Crown, Prefix and Lane.lean carry all four headlines (read at commit 25d68c0). Field: mathematics (number theory). No author of a source matches the pull request's author.

## Small corrections

## C01 — The locator of the two Hartley bounds in 4.12 does not follow the convention the README gives for library paths

The Conventions (the bullet "Sources and status", line 22) say that every OAI26lib locator is a path under lean/OAI/NumberTheory/RankCircuits/Sharp/Gate, written Gate/. The locators of 4.12 (line 397) cite "OAI26lib Analytic/Hartley.lean (norm_le_har, abs_har_le)", which is not under Sharp/Gate: the file is RankCircuits/Analytic/Hartley.lean (opened at commit 25d68c0; the two declarations are there). A reader who applies the convention looks in the wrong folder. Smallest change: in the Conventions, add that Analytic/ is read under RankCircuits; or write the locator of 4.12 as RankCircuits/Analytic/Hartley.lean, as the References entry already does.

## C02 — "The word prefix is the library's" (3.8, locators) reads as if the manuscript did not use it

The manuscript uses the word in the same sense: it speaks of the input band required for the prefix of its Section 3.6.8 and says that the prefix by itself exhausts the entropy of its desk (OAI26RHE, 3.6.9, pp. 262–263; OAI26RHE lines 13402 and 13420). The sentence at line 279 is not false (the library does use the word), but it misattributes the origin of the term. Smallest change: "The word prefix is the manuscript's and the library's, for the part …".

## Format notes

## N01 — The Check of 1.2 says "over a field of characteristic 0" where characteristic different from 2 is what the computation uses

s_p(2z) = s_p(4z) gives 2·s_p z = 0, which forces s_p z = 0 as soon as 2 is invertible. The Check is true as written; "of characteristic other than 2" would say what it uses.

## Verified sound

Counts: 0 Lean declarations (the file states nothing and its docstring names the four headlines and what each lacks); 12 sections with 35 clauses read; 26 source locators verified (13 into OAI26RHE, 13 into OAI26lib); 33 Checks recomputed; 13 supplier sections and 3 Conventions citations opened at the suppliers' heads; 7 Mathlib names opened at the pin.

Headline theorems (README Summary): the diagonal lemma (1.3), the power lemma at 2 (2.7), recovery (3.9(c)), the seed transaction (4.12(b), (c)). None is statable at the pins: each is about a stage or a live game, and neither pinned library has stages (the pinned Tau Ceti has no scene, action, port or game of this kind; PressureLawsAndTaggedPacketsPartV §2.3 and §2.4 are themselves README targets). `Suggested.lean` states nothing in their place and says why; no padding, no sorry'd data, no `set_option`, one import, which exists at the pin (`Mathlib.NumberTheory.NumberField.Basic`). With no declaration there is no elaborated signature to compare; no Lean was run.

Policy: the pull request changes only the package folder (README, Suggested.lean, additions.json with no addition, metadata, the package's report); no pull-request number, process narrative, machine path or line-number locator in the README or the docstring; every section has a `*Needs:*` line, a locator line and a status.

Dependency check (direction), output: `depcheck: 109 roadmaps, 500 edges, 0 problem(s)`.

Section check, output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at 89e6608); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead); PressureLawsAndTaggedPackets (#7656 at 4300cfd)` and `sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Ownership: the tie, Near, Tied, layers on a stage, Pure, Row, Prefix, Decode, β(C, W), prefix fuel and the seed transaction were searched by object in PressureLawsAndTaggedPackets, PartV, PartVI and PartIX at their heads. None states them; PartVI's Downstream consumers and PartIX cite this roadmap for them at the ids used here (PartIX cites 2.5, 3.8, 3.10, 4.11(b)–(d), each of which exists with that content). PartV §4.9 names the seed transaction as this roadmap's. No second owner.

Filed text: 13 sections compared (and the six preamble paragraphs); departures: none. The filed §10, §11(c) and §12(b) stay as 3.10(a), 4.11(c) and 4.12(b), each beside its general form (3.10(b), 4.11(e), 4.12(c)) and said to follow from it; the filed "RankAndOrderOfVanishing §5" follows that text to its §4.1 (the section that defines P(σ), opened); statuses are T1 or definition as filed, and §13 is the comparison.

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, ports (not closed under scalars: the routes use scalars only on scalar ports), Ge, Le, rates, points, "lies on", hues in (e) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 2.7 | yes | yes | P·Q ⊆ V (1.2); s_p(1) = 0, 1 has rate 0 (1.3(a), (d)); forms, All ⇒ Hardy, doubles (1.5(a), (b), (d)); the regimes of the selector for x of rate a (2.7(c)) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, points, ports and hues (All ideal ports, clause (e)) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5 | yes | yes | ⊤ is All and an ideal (1.2(b)) |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, points, ports, Ge and Le |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 2.7 | yes | yes | split, Lt·Lt ⊆ Lt for c, d ≠ 0, cuts identity/0 on Lt/Gt, ports closed under cuts, slab criterion, locating a rate (1.3(a), (c), (d)); a port containing every slice (1.2(b)); selector a form (2.7(b)) |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Get(a), Get(b), c + 1 ≤ a, b give Get(c) (clause (c)); e a K-algebra map (a) |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §§2.7, 3.11, 3.12 | yes | yes | Cuts_d; products, differences (+1), monotonicity of widths (3.11(a)); the selector move with g ≥ 32, e^(−g) ≤ η (3.12(c)) |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, points, ports and hues |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3 | yes | yes | closure of "lies on" under sums and differences (1.3(d)); A and {0} are All ideal ports (1.2(b)) |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.6 | yes | yes | Ge scalar (1.3(a)); Like laws, tracks All and scalar, T(j, a)·T(k, b) ⊆ T(j + k, a + b), On ⇒ Window, smaller radius (1.6(a), (b)) |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Win of a true predicate at cost ≥ 0, composition with a + b ≤ c, finite families (2.4(c)); watch values positive (2.4(a)) |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §§2.7, 3.11, 3.12 | yes | yes | knives and Cuts_d (2.7); widths (3.11(a)); Fuel and the selector move, used through 1.4 (3.12(c)) |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, points, ports and hues |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.6 | yes | yes | ideal ⇒ scalar (1.2(b)); closure of "lies on" (1.3(d)); tracks are ports closed under sums and scalars, congruence laws of Like (1.6(a)) |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | stages, points and ports |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.6 | yes | yes | laws of rates and closure of "lies on" (1.3); Like and tracks (1.6) |
| 3.10 | PressureLawsAndTaggedPacketsPartV §§2.4, 4.8 | yes | yes | finite families under Get and Win weakening in the cost (2.4(c)); modes, admissible elements and active embeddings (4.8(b)) |
| 3.10 | PressureLawsAndTaggedPacketsPartVI §§3.11, 3.12 | yes | yes | modes for every field (3.11, opened: stated there for every field, O_K the integral closure of ℤ); Bound and cx of width b + a; sum of n signals when n ≤ e^(b−a) (3.11(a)); Fuel, C ≥ 1 (3.12) |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale(m, L, a): m > 0, L a power of 2, m ≤ L ≤ 2m, a > 0; Cube(w) of y ∈ O_K |
| 4.11 | PressureLawsAndTaggedPacketsPartV §§2.4, 4.8 | yes | yes | Get and Win (2.4); wide mode: admissible = integral, every σ active (4.8(b)); tint(ϖ, m, j) (4.8(c)) |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §§3.11, 3.12 | yes | yes | Width and Bound (3.11); Fuel gives C ≥ 1 (3.12) |
| 4.12 | PressureLawsAndTaggedPackets §§1.10, 2.9 | yes | yes | §1.10 states the sum of squares 2·abs(σ(y))² and the bound e^w/2 (the README uses the weaker e^w) |
| 4.12 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Win weakens in the cost |

Named outside the needs lines and opened: RankAndOrderOfVanishing §4.1 (P(σ)); PDE §7.3; DispersiveHarmonicAnalysis §2.2; EntropyAndSourceCoding §2.1; TypeTwoComputability §0.2; PressureLawsAndTaggedPacketsPartV §4.9 (the step on the seed gate). All exist with the stated subject. Mathlib at the pin: `Filter.atTop`, `Filter.Eventually`, `Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`, `NumberField.RingOfIntegers` (defined for every field, as the Conventions use), `NumberField.Embeddings.finite_of_norm_le` (hypotheses as quoted in the supplier contracts), `AddValuation.map_add_of_distinct_val` (value the minimum, as the README says).

### The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Knife conventions | d = (1/2, 0.1), (0.6, 0.1), r = 1 | lo, hi = 0.4, 0.6; 0.5 + 0.7 = 1.2 | as stated | none |
| 1.1(b) Near.pos | r = 0, r < 0 | Near(0, 0) holds with a = 0; for r < 0, lo > hi | r > 0 needed and present | none |
| 1.1(c) near legs | a < lo, a > hi at t = 1/2; t = 0.6 and t = 0.4 | b = r − a > r − lo = hi, tie = s_p(xy) − 0 − s_p(yx) = 0; symmetric case 0; (0.6, 0.1): a = 0.4, b = 0.6 ∈ [0.5, 0.7]; (0.4, 0.1): a = 0.6, b = 0.4 ∈ [0.3, 0.5] | true only at t = 1/2, as stated; both negative controls correct | none |
| 1.1 summary sentence (tie vanishes off the diagonal) | slices of rates a, b with a + b ≠ r | value has rates a + b and r, hence 0 | true | none |
| 1.1 Check, unit | x = y = 1 | s_p(1) = 0; rate 0 < lo(r_p); 0 − 0 − 0 | 0 | none |
| 1.2(c) | P, A, P and A, P, P | tie(x − x′, y) + tie(x′, y − y′) = tie(x, y) − tie(x′, y′) | true | none |
| 1.2(d) and its Check | a = b = 2 | (2·2)z = 4z; linear reading gives 2·s_p z = 0 | true (N01) | none |
| 1.3 diagonal lemma | Step 1 identity; Step 2 at c = b then c = a; Step 3 | tie(x, x) = tie(u, u) + tie(v, v) + 2tie(u, v); Lt(c)·Lt(c) ⊆ Lt(2c) with c ≠ 0; s_p(y²) = tie + 2·select; rate in [2a, 2b], 2a > 0 | route complete; no division by 2 used, so characteristic 2 is harmless | none |
| 1.3 Checks | ℤ, ϖ = 2, k = 1, x = 4 and 2; ϖ = 4, x = 2 | 16 ∈ 8ℤ, 4 ∈ 4ℤ; 4 ∉ 8ℤ; 4 ∈ 4ℤ, 2 ∉ 4ℤ | correct | none |
| 1.4 width | C = 1, g = 32; C = 1, g = 2 | 33 + 2 = 35 ≤ 64; 3 + 2 = 5 > 4 | C + 2 ≤ Cg holds from C ≥ 1, g ≥ 32 | none |
| 2.5(b) Pure(1, p, p) | three clauses | 1·n = n | true | none |
| 2.5(c) | P = B_(Ln), Q = B_(2Ln), V = B_(2Ln+1), W = B_(Ln+1) | twice at 2Ln, strict at Ln | matches 1.3 | none |
| 2.5 Checks | B_n = A, B_n = {0}; output 0; ℤ₃ | four laws hold; 0 has level Ll + 1, next gives Level(l + 1, p); 2 ∉ 3ℤ₃ | correct | none |
| 2.6(b) | m = 0, 1 | z + log 1 = z; ε − 4η ≤ ε needs η ≥ 0 | hypothesis present | none |
| 2.6(c) | η = 1/8, a = 3/8 and 5/8, r = 1; knife (1/2, 0.45), a = 0.05 | 0.288, 0.223 ≤ 0.5; log 10 = 2.303 > 1.8 | true with η ≤ 1/8; control correct | none |
| 2.6(d) | radius bookkeeping | 4η + ε − 8ηL ≤ ε − 4ηL iff 4η ≤ 4ηL | true for L ≥ 1 | none |
| 2.7 | L = 1, 2, 4, 8 | costs 4, 8, 16, 32 units; 7 ≤ 8, 13 ≤ 16, 25 ≤ 32; widths w, 2w + 2Cg, 4w + 6Cg, 8w + 14Cg; 2(Lw + (L − 1)2Cg) + 2Cg = 2Lw + (2L − 1)2Cg; ties 3 and 8 | as stated | none |
| 2.7 indices | m ≤ 2L | (min(m, L), m − L) sums to m, both ≤ L; L = 1: (0,0), (1,0), (1,1) | as stated | none |
| 3.8(b) | pattern (1, 1, ϖ, ϖ), m = 2; L = 1, g = 32 | 1, ϖ, ϖ², ϖ³; 4e^(−256) ≤ e^(−128) | correct | none |
| 3.9(b), (c) | step n → n + 1, j < i, j > i | L(n+1) + j ≥ Ln + 1 + i; Ln + j ≥ Ln + 1 + i; L(n+1) ≥ Ln + 1 + i for i < L | induction closes | none |
| 3.9 Checks | ℤ₂: ϖ = 2, 4, 1; (1, −1); (4, 4); (4, 1) | 4 ∈ 4ℤ₂, 1 ∉ 2ℤ₂; 1 ∉ 2ℤ₂; −1 level 0; 12 level 2; 6 level 1 | correct | none |
| 3.10 | L = 1, 4; C = 1, W = 0 | 4L²e^(−t) = 4L^(−6)e^(−8g); logs −254.6 and −262.9; slack 544 and 588.5; 4ηL = 4L^(−7)e^(−8g) ≤ e^(−4g) | as stated; (b) uses nothing special to the wide mode | none |
| 4.11(a) and Check | ℚ(√2), (√2 − 1)^n | other embedding (1 + √2)^n, unbounded | bound at every σ needed and present | none |
| 4.11(b) | C ≥ 1, W ≥ 0; ℚ(i), ϖ = 1 + i | β ≥ 17, B ≥ 17000; √2 ≤ e | true | none |
| 4.11(d), (e) | i < m, i ≥ m; L = 4, m = 2; (m, L) = (1, 4) | n = i, n = i − m; exponents (0, 1, 0, 1); 4 > 2·1 | true | none |
| 4.12(a) | ε = 1, e^(−1), e^10 | 32, 33, 22; e^(−128)ε⁴ ≤ ε/100 | true for 0 < ε ≤ 1 | none |
| 4.12(c) | L = 1, ε = 1; L = 4, ε = 10^(−3); z = 1 + i | 34 ≤ 69.3; 42.3 ≤ 898.7; cost e^(−33)ε; (4 + 0)/2 = 2; X + 2 ≤ Y; 2e^X ≤ e^Y/2 | true | none |
| Wrong models excluded | tie with one selection; Pure with output 0; Decode at ϖ = 4 and 1; sum without multipliers | each refuted by its Check | definitions pinned | none |

Library statements compared with the README (all agree, including the radius exp(−4g), the bound L·W on coefficients, the cost 0.9·(L·ε) and the wide-only and Scale hypotheses that the README keeps as 3.10(a), 4.11(c), 4.12(b)): Tie.lean (tie, Near, Tied, near, tie_port, tie_on, Tied.localize/on/ideal/congr/scale, diagonal, Game.tie), Crown.lean (Layers, Level, Pure, Pure.refl, Pure.tie, Row, Row.single, log_near, Row.double, make), Prefix.lean (Prefix, of_rows, quiet, Decode, transfer, raise, power, unpower, recover, Prefix.decode, budget, code), Lane.lean (liftO, Width.integer, Crown.Fuel, fuel, B, budget_ok, big, integral, tint_factor, seedPrecision, seed_big, seed_small, seed), Analytic/Hartley.lean (abs_har_le, norm_le_har).

Manuscript locators opened (OAI26RHE): 3.6.4, Definitions 3.116 and 3.117 and Lemma 3.118 on p. 246 (0 < ε < 1/10, 0 < δ ≤ 1, width Pw + C·log(2/(εδ)), level(S) = P·level(x)); Example 3.119 and "Selecting frequencies above the mean" on p. 247, running to p. 249; "Exact divisibility" on p. 249; 3.6.8 "Multiplying the order at a prime P" on p. 259; "Encoding the initial digits" on pp. 259–260 (min_i(P·l_i + i), 0 < β < 1/10, cost Lβ, width Lw + C·L·log(2/β)). Printed page numbers equal the page positions.

## Not verifiable

- That the library's declarations have closed terms that compile: the files were read as text (they use tactics of the collection's own), and nothing was built.
- PressureLawsAndTaggedPacketsPartVIII and PartX, named as consumers and for boundaries, are not among the open pull requests whose files were given; what they take from this roadmap was not checked against their text. No needs line cites them.

## Source issues

- none

## For the human reviewers

- **Arrangement.** Layers 1–4 coincide with the library files Tie, Crown, Prefix and Lane.lean, in the same order. The needs lines force the order (2.5 → 1.2, 1.3; 2.7 → 1.4, 2.6; 3.10 → 2.7, 3.8; 4.11 → 3.10), and the filed text (Scope paragraph, board issue 40973) fixes this division.
- **Licence.** Both sources are the unrefereed, machine-written OpenAI collection (repository openai/math, commit 25d68c0), recorded as Apache-2.0 in `sources.toml`; the licence file itself was not opened in this pass. `Suggested.lean` declares nothing, so no formal statement is reused.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "87300b4075b2e54289225cee1890db47d4af037d", "job": "RT-PressureLawsAndTaggedPacketsPartVII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
