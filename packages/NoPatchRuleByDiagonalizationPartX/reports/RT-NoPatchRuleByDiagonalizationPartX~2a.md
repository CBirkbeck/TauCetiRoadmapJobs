<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44135#issuecomment-8011359438 -->
Red team round 2 pass a (claude) of ebd54a9

Verdict: accepted

**Source independence:** 8 passages compared with 1 source (OAI26lib: the headers of D/PhaseBProfile.lean, D/PhaseBRows.lean and D/PhaseBOutput.lean, and the comments on executions, on the extra coordinates, on the single supplier of the offsets, on the output soup's charges and on the nearness of a bundle), none shared; largest share OAI26lib, 11 of 11 Locator lines; contents compared with OAI26lib (the 23 section comments of its four phase B files): independent — the nine sections of Layers 1–3 do not map one to one onto them (1.3 takes four of them, 2.1 five across two files, 3.1 four, 3.3 four), and the order 1.1, 1.2 → 1.3 → 2.1 → 2.2 → 3.1 → 3.2 → 3.3 → 3.4 → 4.1 → 4.2 is forced by the `*Needs:*` lines.

**Research link:** Layers 1–3 prove the input (I4_φ), and Layer 4 closes the failure of the patch rule in every reading and of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1, PlanarPricesInPositiveCharacteristic §2.5), as OpenAI's formal library openai/math (2026, unrefereed) does; the Summary names the statements on divisor classes, Ш, rank and zeros these serve. Rests on the README and on OAI26lib, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: every headline is carried by openai/math at commit 25d68c0 (`Starter.val_eq`, `Recut.stepFlavor`, `no_patch`, `NoCrossing.assemblyStep`, all opened; unrefereed). Field: mathematics (finite combinatorics of weighted multisets and tensor contractions). No source author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). One small correction and one format note, neither blocking. The seven repairs of round 1 are in the head and introduced no error; the one note left unapplied is settled and its reason holds. Every statement was instantiated or recomputed again, the three Lean theorems are true as typed and at the README's generality, every cited supplier section was opened at its current head, and 217 declaration names of the Locator lines were found in the files they name.

Source independence: 8 passages compared with 1 source (OAI26lib: the headers of D/PhaseBProfile.lean, D/PhaseBRows.lean and D/PhaseBOutput.lean, and the comments on executions, on the extra coordinates, on the single supplier of the offsets, on the output soup's charges and on the nearness of a bundle), none shared; largest share OAI26lib, 11 of 11 Locator lines; contents compared with OAI26lib (the 23 section comments of its four phase B files): independent — the nine sections of Layers 1–3 do not map one to one onto them (1.3 takes four of them, 2.1 five across two files, 3.1 four, 3.3 four), and the order 1.1, 1.2 → 1.3 → 2.1 → 2.2 → 3.1 → 3.2 → 3.3 → 3.4 → 4.1 → 4.2 is forced by the `*Needs:*` lines.

Research link: Layers 1–3 prove the input (I4_φ), and Layer 4 closes the failure of the patch rule in every reading and of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1, PlanarPricesInPositiveCharacteristic §2.5), as OpenAI's formal library openai/math (2026, unrefereed) does; the Summary names the statements on divisor classes, Ш, rank and zeros these serve. Rests on the README and on OAI26lib, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: every headline is carried by openai/math at commit 25d68c0 (`Starter.val_eq`, `Recut.stepFlavor`, `no_patch`, `NoCrossing.assemblyStep`, all opened; unrefereed). Field: mathematics (finite combinatorics of weighted multisets and tensor contractions). No source author matches the pull request's author.

## C01 — Sections 2.1 and 3.3 take the packet presentation to be fast at cost B(10^225), and no section states that it is

An implementer of the cost clauses of 2.1 starts from "keys and rows at B(10^200) and packets at B(10^225)" (line 164), and step 3 of 3.3 from "the key, tile and packet (B(10^225)) presentations" (line 309); both are fastness at a cost, and the only thing 1.3 says of the packet presentation is that it is injective and how long it is (the bullet added in round 1, line 100). The Needs line of 1.3 does cite NoPatchRuleByDiagonalizationPartIV §§2.2 and 3.4, which no clause and no route step of 1.3 uses, and its Locator names `Starter.public_fast` and `Starter.packet_fast`: these are the traces of the missing sentence. In the library the two statements are: the presentation of the public coordinates is fast with width B(1000) and cost B(10^210), and that of the packets with width B(1000) and cost B(10^225) (OAI26lib, D/PhaseBProfile.lean, lines 467–471 of its extraction). Both follow from sections already cited: the sum rule 3(k + l) + 5 and the option rule 3k + 1 of NoPatchRuleByDiagonalizationPartIV §2.2 give the public coordinates at 3·(B(10^200) + 4) + 5 ≤ B(10^210); the signed presentation is fast at 7a₀ + 37 by its §3.4; the product rule k + l + 1 gives B(10^210) + 7·B(10^220) + 38 ≤ B(10^225).

The smallest change: end the packet-presentation bullet of 1.3 with "and it is fast with width B(1000) and cost B(10^225), the presentation of the public coordinates being fast at B(10^210) (NoPatchRuleByDiagonalizationPartIV §§2.2 and 3.4)". No statement changes, and the Needs line of 1.3 already carries both sections.

## N01 — The convention on routes says that the outlines compose the rules of NoPatchRuleByDiagonalizationPartIV; step 5 of 3.3 also uses NoPatchRuleByDiagonalizationPartIX §4.2

In the bullet "Routes" (line 29), "each composing the rules of NoPatchRuleByDiagonalizationPartIV" would read exactly with "and, in 3.3, the emission of socket charges of NoPatchRuleByDiagonalizationPartIX §4.2" added. The Needs line of 3.3 is complete.

## Verified sound

**Counts.** Declarations read: 87 of 87 (3 theorems, 84 definitions, structures and inductive types; every line of `Suggested.lean`). README targets read: 11 sections with 36 lettered clauses (every line of the README). Locators verified: 217 declaration names of the 11 Locator lines and of the table of 4.1, each found as a declaration in the file that names it, in the 28 files of OAI26lib at commit 25d68c0 that these lines name. Checks tested: 39 read, the numerical ones recomputed (table below). Sibling citations checked: the 36 rows below, each cited section opened at the head the section check names, or on main, or (NoPatchRuleByDiagonalizationPartIX) in its accepted design on the board.

**The repairs of round 1, item by item.**

| item | state at this head | witness |
| --- | --- | --- |
| pass a, C01 (the module docstring placed the failure of CR on labels in another roadmap's file) | repaired | docstring, lines 39–43: the two-error failure is "`not_crossingRule` in that roadmap's file", the failure of CR on labels "is equivalent to it by NoPatchRuleByDiagonalizationPartVI §1.1(a), `crossingRule_iff_twoErrorCrossingRule` in that roadmap's file, and is not stated here"; both names are declared in those files (opened), and the README's "Formal statements" carries the same clause |
| pass a, C02 (two of the four headlines are other roadmaps' statements) | repaired | Summary, lines 11–12: "This is the closing theorem of NoPatchRuleByDiagonalization, and this part closes its argument", "The failure of the two-error rule is a theorem of ArithmeticTensorPricesPartII, which this part closes with every input proved"; §5.2 is the last section of that roadmap and `not_patchRule (φ : Reading) : ¬ PatchRule φ` its last theorem |
| pass a, C03 (2.1 used a packet presentation that 1.3 did not define) | repaired; C01 above is what it still lacks | 1.3, line 100: "the *packet presentation*: the product … of the presentation of the public coordinates just described and the signed presentation of the amounts … by a₀ + 2 two's-complement digits"; agrees with the library's `packetCodec` and with the lengths 2 + len c + len d and n + 2 of NoPatchRuleByDiagonalizationPartIV §2.1 |
| pass b, C01 (`Scale.inputBits` attributed to §1.3) | repaired | line 31: "`Scale.Processor` and `Scale.Input` (its §1.3) and `Scale.inputBits` (its §4.2)"; §4.2 of NoPatchRuleByDiagonalization names it |
| pass b, C02 (3.4(a) read as a section of Part IX) | repaired | 4.2, Comparison: "the input (I3_φ) of NoPatchRuleByDiagonalizationPartIX §11.1, and 3.4(a) of this part, in the dyadic reading" |
| pass a, N02 ("each with `sorry`") | repaired | docstring, lines 12–13: "the first two with `sorry`, the third derived here from the second" |
| pass a, N03 (the numbering bullet) | repaired | line 28: "The plan of the ten parts numbers the sections of this part §1 to §11, in the order of the sections below, and the clauses of a section by letters"; the eleven headings are in that order |
| passes a and b, N01 (five citations of Part IX without a section sign) | not repaired; settled as not actionable, and the reason holds | that roadmap is still a design on the board only. I replaced the five unsigned citations in a copy of the README and the dependency check still counted 457 edges; with the name removed everywhere it counted 456. So the edge to that roadmap does not depend on the five lines, and the section check reads none of them as a section of this roadmap (no cycle 3.1 → 4.1 is reported) |

No repair introduced an error: the new bullet of 1.3, the two Summary sentences, the clause on CR in "Formal statements" and the sentence of "Numbering" were each checked against the object they describe (rows above and the first rows of the table below).

**Headline theorems (step 8).** The exact factorisation (1.3(d) in the form 1.3(f), `value_eq_sum_profiles`); phase B from one clause (3.4(b), `phaseB_of_compressionClause`); the input (I4_φ) (3.4(a), `phaseB_of_compressionProperty`, proved in the file from the previous one); the failure of the patch rule in every reading (4.1(b)) and of the crossing rule (4.2). The last two are the statements of NoPatchRuleByDiagonalization §5.2 and ArithmeticTensorPricesPartII §8.1, stated in those roadmaps' files; a copy here would give one statement two owners, and the docstring names both and says how 4.1 and 4.2 close them. Every definition of the file is used by one of the three theorems; none has a `sorry` body; no `set_option`, no `lemma`, no `#eval`. Padding: none (`phaseB_of_compressionProperty` is two lines from the theorem before it, and is the filed headline of which 3.4(b) is the general form).

**Lean against README and the siblings.** The 87 elaborated signatures were compared with the README: no binder lost, every hypothesis of the three theorems an explicit binder. Every Lean name occurs in the README and every backticked name of this roadmap in the README is declared (checked mechanically, 87 and 87; the other backticked names are Mathlib's, or `not_patchRule` and `not_crossingRule` of the two owners). `Soup` to `PhaseB` are the declarations of NoPatchRuleByDiagonalization's file up to docstrings, and `HasCompression` that of NoPatchRuleByDiagonalizationPartVIII's file up to the name of a bound variable (compared by text); `CompressionProperty` is that file's with the clause named. No declaration takes a fully qualified name of another roadmap. I ran no Lean.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.3, the packet presentation (new in round 1) | lengths and costs | public coordinates: 2 + B(10^200) + (1 + 1) = B(10^200) + 4; amounts: a₀ + 2; fast at 3(B(10^200) + 4) + 5 ≤ B(10^210), 7·B(10^220) + 37, product ≤ B(10^225) | the length is as stated; the fastness that 2.1 and 3.3 use is not stated | C01 |
| 1.1(a)–(d) and Checks | n = 0; C of 3 elements, b = 0 and 1; a zero amount; c_0 = c_1 | C(3, k)·2^k = 1, 6, 12, 8, sum 27 = 3³; C(3, k)·4^k = 1, 12, 48, 64, sum 125 = 5³; ((c, 0)) and () both have summary 0; ((c, 1), (c, 1)) has entry 2 ≠ a_0 | holds; both wrong variants excluded | none |
| 1.2(a), `Soup.Admits` against `Soup.Valid` | count, exp, negexp | exterior sums −cap, 0, −D (the all-zero processor alone): #μ ≤ cap, e(μ) ≤ 0, −e(μ) ≤ D; with all N processors: #μ ≤ N·cap, −e(μ) ≤ N·D | iff in both directions; equals the library's `admits_iff` | none |
| 1.2(b)–(d) and Checks | two rows (1 at c, exponent −1); rows with charges 1, −1 and exponent 0; exponents | π = (2; 2, −2, 2), load 4 = 1 + 3; π = (0; 2, 0, 0), load 1; B(10^950 + 10^200) + 3 < B(10^960); (10^950 + 10^200)·T + B(10^200) ≤ 3·B(10^200) < B(10^220); load π ≤ load q + 3 ≤ 3(1 + load q), sum ≤ 3·N·B(peak − gap) = Q | holds | none |
| 1.3(d), the computed instance | the five-row soup at the inputs 00, 01, 10, 11, by enumeration of all multisets of at most 3 rows and of all pairs of groups | both sides −5/2, −5/4, 1/4, −1/2 (dyadic) and −2, −1, −1, −1 (modulo 3); largest grouped load of a valid multiset 8 | holds | none |
| same, Q = 7 | same | right side −2, −5/4, 5/4, −1/2 (dyadic); −1, −1, 0, −1 (modulo 3) | as the Check says | none |
| same, offsets from both processors | same | −47/8, −69/16, −1, −3/2 (dyadic) | as the Check says | none |
| 1.3(f), `value_eq_sum_profiles`, as typed | a soup with no row; a job with an amount 0; one row of charge 1 with c and count numbered alike; two rows of charge 0, cap 2, numbered alike | no row: both sides [∅ valid]; amount 0: no execution, factor 0; left 2, right 2 (1 with the shared number); left 6, right 1 + 2 + 3 (1 + 2 + 4 = 7 with the shared number) | true as typed. `SmallA` gives groups of at most `block` rows and volume ≤ `quota`; `FastA` gives load ≤ B(10^950)·B(10^200) + 3 < `packetLimit` and entries in the `Icc` of `Packet`; an injective `orow` makes the monotone tape of a multiset unique; jobs and profiles are finitely many, so neither `finsum` takes its junk value | none |
| 1.3(e) | exponents | log₂(#keys·P·#packets + 1) ≤ B(10^200) + 10^960·T + B(10^225) + 1 ≤ B(10^226); Q·B(10^226) = 3N·B(peak − gap + 10^226) < N·B(z₀), as B(gap/2 − 10^226) > 3; the count (#K·e·#Q + 1)^t is that of NoPatchRuleByDiagonalizationPartV §6.3 | holds | none |
| 2.1(a), (b) | the slab theorem at b = terminals(n), k = B(10^1100), w = B(1000); n = 0 | (b + k + 6)⁴ ≤ (3·B(10^1100))⁴ = 81·B(4·10^1100) < B(4·10^1100 + 1) ≤ B(10^1400); w + 10 ≤ B(10000); Q·t₀ = 3N·B(peak − gap + 10^230) < Ω; terminals(0) = t₀ ≥ 1; B(10^200) + B(10^225) ≤ t₀ | holds; \|wt\| ≤ 1 meets the hypothesis \|γ\| ≤ 1 of NoPatchRuleByDiagonalizationPartIV §6.4 | none |
| 2.1, cost of the vanishing test | NoPatchRuleByDiagonalizationPartIV §4.5 at k = B(10^990) | of order k⁵·len c, an exponent near 5·10^990 < 10^1000 | within the B(10^1000) of the outline | none |
| 2.2(b)–(e) | the empty profile; exponents; the one triple | bundle(∅) = κ_φ(0, 0) = 1 = ω_φ(0)·1; Ω + 2 ≤ Ω·B(1), so 2^Ω terms each err(Ω·B(1))-near sum to err(2) = 1/4; t + 100 = 10100; the library's `obtain_stage` applies the property at (10^1400, peak − gap/2, 10000) only (OAI26lib, D/PhaseBSlabs.lean line 245 of its extraction) | holds | none |
| `CompressionClause`, `CompressionProperty`, `HasCompression` | against NoPatchRuleByDiagonalization §3.4 | quantifiers p, z, t ≥ 100, then T₀, then the scale and the family; #Δ ≤ B(1), \|g\| ≤ 1, \|l\| ≤ D, 2^(B(t+100)) records and keys, charges ≤ 2^(B(1)), lists of at most N·B(z) terminals, j ≤ 0, error err(N·B(z)·B(1)) | same on both sides | none |
| 3.1(b) and its Check | n = 1, t₀ = 2, bits(j) = (1, 0 ; 0, 1), x = (0, 0 ; 1, 1) | total at (0, 0, 0): [x = 0] − [bits = 0] = 1 − 0 = 1 > 0; with the slot forgotten the four totals at (b, z) are 0 | iff in both directions; the slot is needed | none |
| 3.1(d) | two rows with one tile and two packets; {r, r} in a one-record kit | the multiset of records then repeats a record, and a configuration has none (NoPatchRuleByDiagonalizationPartVII §1.1), so it is excluded by §1.3 of that roadmap; two roots: a configuration at no x | holds | none |
| 3.2(a)–(e) | the cap; the empty multiset; two jobs of one key; a limit l(δ) < 0 | Ω·B(1) = N·B(z₀ + 1), z₀ + 1 ≤ 10^1000 − 10^899; ∗: anchors − Q ≤ 0; δ: cost(c)(δ) + g(δ)·temperature ≤ l(δ); key: two roots > 1; ∅ valid for O iff valid for A and every l(δ) ≥ 0 | holds; agrees with the library's `output` and `charges_iff` | none |
| 3.3 and Checks | exponents | 10^960·T + B(10100) < B(20000); 3(B(20000) + 3) < B(21000); 2t₀ ≤ B(10^240); B(1) + 1 ≤ B(2); Q = 3·2^(B(10^6) + (peak − gap)·T) ≤ 2^(B(10^200)); D = 2^(2·B(10^6)); socket charges at 8k with k = 1, the socket being len c·0 + 1 = 1 step on the tile | holds | none |
| 3.4(a), (b), the two Lean theorems | the constants; the threshold | 10^1000 − 5·10^899 > 0 (no truncation); 100 ≤ 10000; the conclusion of the clause form is `PhaseB` with its T₀ exposed; ratio of the caps B(10^20 + 5·10^899 − 1) | true as typed; (a) follows from (b) | none |
| 3.4, Comparison, "any ω and any μ > 0" | the route, step by step | 1.3(d) and 3.2(e) re-index finite sums; 2.2(c) uses the rule (ii) of nearness, valid for every modulus; ω(0) = 1 and μ ≥ 2 enter only the Checks on the gate at (0, 0) | holds | none |
| 4.1(a), (b) | the eleven rows; m = 1 | 7 classes + 4 inputs; the hypotheses of NoPatchRuleByDiagonalization §5.1(b) are (I1)–(I4), (OL), (SR), (PC), (CS), (MS), with (NS) and (GA) entering through (PC) and (MS); 1/4 + 1/4 = 1/2 < 1 ≤ \|1 − μ_φ z\| | holds as far as the cited sections do | none |
| 4.2 and Checks | D = 1; A = 0 | the clause D = 1 holds with C = 1 and the clause A = 0 with no term (NoPatchRuleByDiagonalizationPartVI §1.1, Checks), so a failing pair has D ≥ 2 and A ≥ 1 | holds | none |

**Supplier citations of the `*Needs:*` lines.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes: loads, load ≤ #C | |
| 1.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes: soups, validity, group sparsity, smallness of type A, fastness | |
| 1.2 | NoPatchRuleByDiagonalization §§1.3 and 1.4 | yes | yes: scales and processors; presentations, emissions | |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes: load ≤ #μ·k, entries ≤ #μ·k·2^k, \|e(μ)\| ≤ #μ·2^k; loads add on a disjoint union | |
| 1.3 | NoPatchRuleByDiagonalization §§1.1 and 3.1 | yes | yes: ω_φ; S_φ(x) | |
| 1.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §§2.1, 2.2, 3.4 and 3.5 | yes | yes: options, sums, products, signed integers with their lengths; ν an injection | §§2.2 and 3.4 serve the fastness of C01 |
| 1.3 | NoPatchRuleByDiagonalizationPartV §§6.1, 6.2 and 6.3 | yes | yes: tapes for any linear order; faithful emissions, (i) and (iv); the count of capsules | |
| 2.1 | NoPatchRuleByDiagonalization §§1.4 and 3.4 | yes | yes: slabs within a size and a width | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 2.1, 2.2, 2.3, 3.3, 3.5, 4.2, 4.3, 4.5, 6.4, 7.4 and 8.2 | yes | yes: §2.2 product k + l + 1, family #I(k + 1), option 3k + 1; §3.5 the cost of ≺; §4.5 the test q = 0; §6.4 size (b + k + 6)⁴ and width w + 10 for \|γ\| ≤ 1; §7.4 padding injective and easy | |
| 2.2 | NoPatchRuleByDiagonalization §§1.2 and 3.4 | yes | yes: (b)(ii) with k + l ≤ n; compressions, CP_φ, the Check on (0, 0) | |
| 3.1 | NoPatchRuleByDiagonalization §§2.1, 3.3 and 3.4 | yes | yes: a panel has each terminal at exactly one vertex; balance and the assembly condition; configurations | |
| 3.1 | NoPatchRuleByDiagonalizationPartV §6.2 | yes | yes | |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §§1.1 and 1.3 | yes | yes: every realisation is a panel, no repeated record; a nonzero balanced multiset with at most one root is a configuration at exactly one x | |
| 3.1 | NoPatchRuleByDiagonalizationPartIX 4.1 | accepted design on the board only | yes in that design: for every set of keys, total socket charge ≤ 0 everywhere iff balanced | see Not verifiable |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes: soups, smallness of type B | |
| 3.2 | NoPatchRuleByDiagonalization §3.1 | yes | yes | |
| 3.2 | NoPatchRuleByDiagonalizationPartV §6.2 | yes | yes: (i), (iii) with outer and inner | |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes: fastness with a width and a cost | |
| 3.3 | NoPatchRuleByDiagonalization §§1.4 and 3.4 | yes | yes: the record, key and charge bounds of a compression | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §§1.8, 2.1, 2.2, 2.3, 3.3, 3.4, 4.1, 4.2, 4.3, 4.5, 4.6, 7.4 and 8.2 | yes | yes: §1.8(b) h∘g at len c·k + 1 when len c ≤ r; §3.4 a finite set fast at 3(⌈log₂ #Y⌉ + 3); §4.2 single entries (k ≥ 1), dense vectors, transport; §4.6 widening | |
| 3.3 | NoPatchRuleByDiagonalizationPartIX 4.2 | accepted design on the board only | yes in that design: cost 8k for k ≥ 1 | see Not verifiable |
| 3.4 | NoPatchRuleByDiagonalization §§1.2, 3.4, 4.2 and 4.3 | yes | yes: PB_φ; (I4_φ), named for Part X | |
| 4.1 | NoPatchRuleByDiagonalization §§1.2, 1.3, 4.1, 4.2, 4.3, 5.1 and 5.2 | yes | yes: (b)(i), (iv); large scales; the seven classes; the four inputs; 5.1(b); the statement closed | |
| 4.1 | NoPatchRuleByDiagonalizationPartII §§3.2 and 4.3 | yes | yes: 3.2(b) is (OL); 4.3 is (SR) | |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4 | yes | yes: (NS), (PC), (CS) | |
| 4.1 | NoPatchRuleByDiagonalizationPartV §8.1 | yes | yes: HD_φ in every reading | |
| 4.1 | NoPatchRuleByDiagonalizationPartVIII §13.1 | yes | yes: (I2_φ) given (PC), (OL), (SR), (CS) | |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 1.3 | accepted design on the board only | yes in that design: (GA) | see Not verifiable |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 3.3 | accepted design on the board only | yes in that design: (MS) given (GA) | see Not verifiable |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 11.1 | accepted design on the board only | yes in that design: (I3_φ) given (SR) and (MS), with outlines in its 9.3 and 10.1 | see Not verifiable |
| 4.2 | NoPatchRuleByDiagonalizationPartVI §§1.1 and 5.4 | yes | yes: CR and (a); 5.4(b) | |
| 4.2 | ArithmeticTensorPrices §5.1 | yes, on main | yes: terms of height C and the two-error crossing rule | |
| 4.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes: its statement and the first step of its route | |
| 3.4, 4.1, 4.2 (Comparisons) | PlanarPricesInPositiveCharacteristic §§2.4, 2.5, 3.2 and 3.3 | yes | yes: the inputs at m, the failure at every m, the residue step, no exact resolution | not on a Needs line |
| Conventions | NoPatchRuleByDiagonalization §§1.1–1.4, 3.3, 3.4, 4.2, 4.3; NoPatchRuleByDiagonalizationPartIV §§2.1, 3.5, 7.4; NoPatchRuleByDiagonalizationPartV §§6.1–6.3; NoPatchRuleByDiagonalizationPartVII, Conventions | yes | yes | |

**Other checks.**

- Mathlib at the pin: `Fintype.orderIsoFinOfCardEq`, `Finset.sort` and `Finset.sortedLT_sort` are in `Mathlib/Data/Finset/Sort.lean`, `StrictMono.orderIsoOfSurjective` in `Mathlib/Order/Hom/Set.lean`, `Multiset.filterMap` in `Mathlib/Data/Multiset/Filter.lean`; the four imported modules exist. The pinned Mathlib and Tau Ceti have no soup, port map, patch rule, compression property or phase B (searched by object).
- Ownership: sorted packet lists, public sums, allowed profiles, decorated records and the output soup occur in no other roadmap on main or among the open pull requests (searched; the hits are unrelated uses of the words). Socket charges, tapes and capsules, and the two closing statements are cited to their owners. Ownership against board packages was checked for NoPatchRuleByDiagonalizationPartIX only (its design).
- Policy: the pull request adds this package's folder and nothing outside it; `additions.json` is empty, the plan declares no supplier statement, and the README has no gap; no pull-request number, date, machine path or hidden text in the README or the docstrings; every section has a Locator line and a Needs line.
- Sources: in OAI26lib I read D/PhaseBProfile.lean (the definitions of 1.1–1.3 and 2.1: the constants, the three added coordinates with count as the added element and exp, negexp as the bits 1 and 0, the single supplier of the offsets, `admits_iff`, `valid_iff`, `grouped_bound`, the orders, executions), D/PhaseBSlabs.lean (`slabs`, `Stage`, `obtain_stage`, `bundle_near`, `value_near`), D/PhaseBRows.lean (workers, tiles, anchors, the blank packet, decoration), D/PhaseBOutput.lean (the output soup, `charges_iff`, `stepFlavor`), D/Final.lean, D/Flavor.lean, FF/NoPatch.lean, FF/Exact.lean (`impossible` applies `no_patch`) and the three files of 4.2. Each bears out what the README draws from it.

Dependency check (output):

```
depcheck: 103 roadmaps, 457 edges, 0 problem(s)
```

Section check (output):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartV (#8014 at a594509); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartVI (#8013 at 65875e2)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Filed text: 11 sections compared (board issue 40922, §§1–11, with its scope, conventions and "Why it matters"); departures: none. Every filed statement, status (T1 as "in full", T2 as "an outline") and citation is carried. §§1, 3, 5 and 9 gain the general forms 1.1(d), 1.3(f), 2.2(e) and 3.4(b) beside the filed statements, which stay. The theorem of §10 is carried as the citation of NoPatchRuleByDiagonalization §5.2 with the table of the eleven named statements, and that of §11 as 4.2. The filed citations in the lettered numbering follow their texts to the sections those have now; those of "Part I §5" follow the soups to ArithmeticTensorPricesPartII §8.1, from which the Conventions of NoPatchRuleByDiagonalization take them. The end goal of the filed "Why it matters" is the one the Summary names.

## Not verifiable

- The five sections of NoPatchRuleByDiagonalizationPartIX on the Needs lines (1.3, 3.3, 4.1, 4.2, 11.1) and the two named in the route of 4.1 (9.3, 10.1) were read in its accepted design on the board. It has no package and no README in the roadmap repository, so its section numbers are not final and the section check cannot read them.
- The individual costs of the outlines of 2.1 and 3.3 (B(10^980), B(10^990), B(10^1000), B(10^1100), B(10^250), B(10^260), B(10^300), B(10^600)) are the library's budget goals; I recomputed the inequalities of the Checks and the order of magnitude of one of them (the vanishing test), not each goal.
- The random-sample Check of 3.1 (3,000 multisets) was not rerun; the equivalence it samples is proved in two lines.
- Nothing was elaborated in this pass; the elaborated signatures supplied with the head were compared with the README, and the repair's report records an elaboration with two `sorry` warnings and no error.

## Source issues

- none

## For the human reviewers

- **Licence.** About fifteen names of `Suggested.lean` (`publicRow`, `publicExt`, `publicThreshold`, `Admits`, `Packet`, `Job`, `summary`, `net`, `temperature`, `Allowed`, `factor`, `block`, `packetLimit`, `quota`, `Extra`) are those of openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PhaseBProfile.lean (Apache-2.0 in the manifest; no header in the file).
- **Supplier not yet written.** NoPatchRuleByDiagonalizationPartIX, cited for five sections, is an accepted design on the board only; its five ids stand without a section sign until it has a README.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ebd54a9593d3bd2b35a2dad5a47d24a923f10a96", "job": "RT-NoPatchRuleByDiagonalizationPartX~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
