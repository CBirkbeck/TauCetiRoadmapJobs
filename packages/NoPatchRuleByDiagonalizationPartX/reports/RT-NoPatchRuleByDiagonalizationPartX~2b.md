<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44135#issuecomment-8011440748 -->
Red team round 2 pass b (claude) of ebd54a9

Verdict: accepted

**Source independence:** 9 passages compared with 1 source (OAI26lib: the headers of D/PhaseBProfile.lean, D/PhaseBRows.lean and D/PhaseBOutput.lean, and six docstrings and comments of D/PhaseBProfile.lean, D/PhaseBSlabs.lean and D/PhaseBOutput.lean), none shared; largest share OAI26lib, 11 of 11 Locator lines; contents compared with OAI26lib (the order of its files PhaseBProfile, PhaseBSlabs, PhaseBRows, PhaseBOutput, Final, NoPatch): independent. The order of the sections is forced by the `*Needs:*` lines (1.3 needs 1.1 and 1.2; 2.1 needs 1.3; 2.2 needs 2.1; 3.1 needs 2.2; 3.2 needs 3.1; 3.3 needs 3.2; 3.4 needs 3.3; 4.1 needs 3.4; 4.2 needs 4.1), and the layers do not follow the files: Layer 2 takes the end of one file and the start of the next, Layer 3 two files and part of a third, Layer 4 a dozen.

**Research link:** Layers 1–3 prove the input (I4_φ), compression implies phase B, and Layer 4 closes the failure of the patch rule and of the two-error crossing rule, as OpenAI's formal library openai/math (2026, unrefereed) does; the README's Summary names the statements on divisor classes, Ш, rank and zeros these serve. Rests on the README and on OAI26lib, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math at commit 25d68c0, a code repository, unrefereed), which carries every headline (`Starter.val_eq`, `Recut.stepFlavor`, `no_patch`, `NoCrossing.assemblyStep`, all opened). Field: mathematics (finite combinatorics of weighted multisets and tensor networks). No source author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2); one small correction, not blocking. The seven repairs of round 1 are in place at this head and none introduced an error; the one remark of round 1 that was not applied (the section signs before the ids of NoPatchRuleByDiagonalizationPartIX) was settled with a reason that still holds. The full pass was run again: every statement recomputed or instantiated, the three Lean theorems read against the README, every supplier section opened, every Locator name looked up in the formal library, the filed text compared section by section.

Source independence: 9 passages compared with 1 source (OAI26lib: the headers of D/PhaseBProfile.lean, D/PhaseBRows.lean and D/PhaseBOutput.lean, and six docstrings and comments of D/PhaseBProfile.lean, D/PhaseBSlabs.lean and D/PhaseBOutput.lean), none shared; largest share OAI26lib, 11 of 11 Locator lines; contents compared with OAI26lib (the order of its files PhaseBProfile, PhaseBSlabs, PhaseBRows, PhaseBOutput, Final, NoPatch): independent. The order of the sections is forced by the `*Needs:*` lines (1.3 needs 1.1 and 1.2; 2.1 needs 1.3; 2.2 needs 2.1; 3.1 needs 2.2; 3.2 needs 3.1; 3.3 needs 3.2; 3.4 needs 3.3; 4.1 needs 3.4; 4.2 needs 4.1), and the layers do not follow the files: Layer 2 takes the end of one file and the start of the next, Layer 3 two files and part of a third, Layer 4 a dozen.

Research link: Layers 1–3 prove the input (I4_φ), compression implies phase B, and Layer 4 closes the failure of the patch rule and of the two-error crossing rule, as OpenAI's formal library openai/math (2026, unrefereed) does; the README's Summary names the statements on divisor classes, Ш, rank and zeros these serve. Rests on the README and on OAI26lib, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math at commit 25d68c0, a code repository, unrefereed), which carries every headline (`Starter.val_eq`, `Recut.stepFlavor`, `no_patch`, `NoCrossing.assemblyStep`, all opened). Field: mathematics (finite combinatorics of weighted multisets and tensor networks). No source author matches the pull request's author.

## The remarks of round 1 at this head

Neither pass of round 1 raised a finding. Their five small corrections and four format notes, checked one by one:

| remark of round 1 | status | witness at this head |
| --- | --- | --- |
| pass a, C01: the module docstring placed the failure of CR on labels in another roadmap's file | repaired | `Suggested.lean`, module docstring: "The failure of the crossing rule CR on labels, the first statement of README 4.2, is equivalent to it by NoPatchRuleByDiagonalizationPartVI §1.1(a), `crossingRule_iff_twoErrorCrossingRule` in that roadmap's file, and is not stated here." The three names exist as cited: `not_patchRule (φ : Reading) : ¬ PatchRule φ`, `not_crossingRule : ¬ CrossingRule`, and `crossingRule_iff_twoErrorCrossingRule : CrossingRule ↔ TwoErrorCrossingRule`, each in its owner's Lean file. |
| pass a, C02: four headlines in the Summary, two stated in Lean | repaired | Summary, third and fourth bullets: "This is the closing theorem of NoPatchRuleByDiagonalization, and this part closes its argument" and "The failure of the two-error rule is a theorem of ArithmeticTensorPricesPartII, which this part closes with every input proved." §5.2 is the last section of NoPatchRuleByDiagonalization, so "closing theorem" is accurate. |
| pass a, C03: 2.1 used a packet presentation that 1.3 did not define | repaired | 1.3, sixth definition: "the *packet presentation*: the product … of the presentation of the public coordinates just described and the signed presentation of the amounts {z ∈ ℤ : \|z\| ≤ 2^(a₀)} by a₀ + 2 two's-complement digits". Lengths recomputed: (2 + B(10^200) + 2) + (a₀ + 2), with the sum 2 + len c + len d and the signed n + 2 of NoPatchRuleByDiagonalizationPartIV §2.1; it is the library's product of the public codec and the signed codec, in that order. No stated law depends on the order of the two factors. |
| pass b, C01: `Scale.inputBits` attributed to §1.3 of NoPatchRuleByDiagonalization | repaired | Conventions, "Formal statements": "`Scale.Processor` and `Scale.Input` (its §1.3) and `Scale.inputBits` (its §4.2)"; §4.2 of that roadmap names `Scale.inputBits`, §1.3 does not. |
| pass b, C02: "§11.1 and 3.4(a)" read as two sections of Part IX | repaired | 4.2, Comparison: "the input (I3_φ) of NoPatchRuleByDiagonalizationPartIX §11.1, and 3.4(a) of this part, in the dyadic reading". |
| pass a, N02: "each with `sorry`" | repaired | module docstring: "the first two with `sorry`, the third derived here from the second". |
| pass a, N03: the Numbering convention | repaired | Conventions, "Numbering": "The plan of the ten parts numbers the sections of this part §1 to §11, in the order of the sections below, and the clauses of a section by letters." The map §1–§11 → 1.1–4.2 agrees with the filed text. |
| pass a, N01 and pass b, N01: no section sign before the five ids of NoPatchRuleByDiagonalizationPartIX on the `*Needs:*` and Dependencies lines | not applied; settled | The repair's reason holds today: that roadmap has no README on main or in an open pull request of the roadmap repository (it is now a package on the board), so a signed id would not resolve. Each of the five ids follows the roadmap's full name on its own, so none is a listed id after another opener. Not raised again. |

No repair changed a statement, a hypothesis or a Lean signature, and the one definition added (the packet presentation) is consistent with step 5 of the route of 1.3 and with the Check "the word fits" of 2.1: (B(10^200) + 4) + (B(10^220) + 2) ≤ B(10^225) and B(10^200) + B(10^225) ≤ B(10^230) = t₀.

## C01 — The `*Needs:*` line of 4.1 omits the section that defines the patch rule its statement names, and three Checks cite sections their `*Needs:*` lines do not list

A reader who builds 4.1 from its `*Needs:*` line does not find PR_φ. The statement 4.1(b) (line 379) says that "the patch rule PR_φ (NoPatchRuleByDiagonalization §3.2) fails", and the supplier contracts list "§3.2: the patch rule PR_φ (4.1)", but the `*Needs:*` line of 4.1 (line 383) and the Dependencies paragraph of Layer 4 (line 423) give NoPatchRuleByDiagonalization §§1.2, 1.3, 4.1, 4.2, 4.3, 5.1 and 5.2 only. The filed text has it: the needs of its §10 (board issue 40922) include "Part I §6(c)", which is that §3.2. Three Checks cite a section in the same way: the Check "Thresholds" of 4.1 (line 395) cites NoPatchRuleByDiagonalizationPartVIII §12.1, while the line has §13.1 only; the Checks "The empty multiset" of 3.2 (line 293) and "Two readings, one route" of 3.4 (line 345) cite NoPatchRuleByDiagonalization §3.4 and §3.1, which the lines of 3.2 and 3.4 do not list. No edge between roadmaps is lost, since each of these roadmaps is already on the line concerned, which is why this is not a finding.

The smallest change: add §3.2 to the citation of NoPatchRuleByDiagonalization on the `*Needs:*` line of 4.1 and in the Dependencies of Layer 4; for the three Checks, add the section to the line or say in the Check that it is used by the Check only.

## Verified sound

**Counts.** Declarations read: 87 of 87 in `Suggested.lean` (every line; 3 theorems, the rest definitions and structures), each elaborated signature compared with its README statement. README targets read: 11 sections with 36 lettered clauses, every line of the README. Locators verified: every declaration name of the 11 Locator lines and of the table of 4.1, in 28 files of OAI26lib at commit 25d68c0: 216 by a search of each named file for the declaration, and the remaining ones, which the Locator lines of 3.4, 4.1 and 4.2 give with a gloss (`Recut.assemblyStep`, `CrossingRule`, `NoCrossing`, `CrossingImpliesPatch`, the four dyadic `assemblyStep` forms, `noCrossing`, `NoCrossing.assembled`, `hwAssembled`, `impossible`), opened by hand; none missing. Checks tested: 39 read, the numerical ones recomputed (table below). Sibling citations checked: 84 rows below, every cited section opened at its head. Mathlib at the pin: `Fintype.orderIsoFinOfCardEq`, `Finset.sort`, `Finset.sortedLT_sort`, `StrictMono.orderIsoOfSurjective`, `Multiset.filterMap` exist in the files the contracts name; the four imported modules exist.

**Headline theorems.** From the Summary: phase B from one clause (3.4(b), `phaseB_of_compressionClause`); the exact factorisation (1.3(d) in the form 1.3(f), `value_eq_sum_profiles`); the failure of the patch rule in every reading (4.1(b)); the failure of the crossing rule (4.2). The filed headline (I4_φ) (3.4(a)) is `phaseB_of_compressionProperty`, derived in the file. The last two of the Summary are the statements of NoPatchRuleByDiagonalization §5.2 and ArithmeticTensorPricesPartII §8.1, stated in those roadmaps' files and named in the module docstring; they are cited, not restated. No padding: every definition is used by one of the three theorems; no `sorry` in a definition, no `set_option`, no `lemma`, no `#eval`.

**Lean against the suppliers' files.** Each restated declaration was extracted from this file and from the files of NoPatchRuleByDiagonalization and NoPatchRuleByDiagonalizationPartVIII at their heads and compared as text: `Reading`, `weight`, `modulus`, `Near`, `Scale` and its fields, `inputBits`, `Derivable`, `IntDerivable`, `Presentation`, `bitSet`, `Fast`, `Easy`, `Emits`, `Soup`, `exponentSum`, `Valid`, `value`, `groupSparsity`, `SmallA`, `SmallB`, `FastA`, `FastB`, `PhaseB`, `PortMap`, `wedge`, `area`, `totalArea`, `IsFlow`, `IsDisk`, `LocalRule`, `LocalRule.Small`, `sockets`, `Balanced`, `PortMap.Realises` are identical to the first; `IsPanel`, `IsRootMark`, `Assembles`, `IsConfiguration`, `IsConfig`, `cost`, `weightOf`, `CostGate`, `Accepts`, `coeff`, `bundleValue`, `Slab`, `Slab.value`, `Within`, `err` are identical to the second; `Connected` and `HasCompression` differ by the name of a bound variable; `Kit` is the second's without the field `heat`; `CompressionProperty` is the second's with the body of the clause named `CompressionClause`. All are in this roadmap's namespace, so no fully qualified name is shared.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(d) and Checks | n = 0; C of 3 elements with b = 0 and b = 1; a zero amount; c_0 = c_1 | C(3, n)·2^n = 1, 6, 12, 8, sum 27 = 3³; C(3, n)·4^n = 1, 12, 48, 64, sum 125 = 5³; ((c, 0)) and () both have summary 0; ((c, 1), (c, 1)) has entry 2 ≠ a_0 | holds; "nonzero" and "strict" exclude the two wrong variants | none |
| 1.2(a), `Soup.Admits` against `Soup.Valid` | count, exp, negexp; all processors supplying | exterior sums −cap, 0, −D (one processor) give #μ ≤ cap, e(μ) ≤ 0, −e(μ) ≤ D; with N suppliers #μ ≤ N·cap | iff in both directions; the threshold is `toNat` on both sides | none |
| 1.2(b), Check | rows (1, −1) twice; rows (1, 0) and (−1, 0) | π = (2; 2, −2, 2), load 4 = 1 + 3; π = (0; 2, 0, 0), load 1 | holds, sharp | none |
| 1.2(c), (d), Check on exponents | k = B(10^200), #μ ≤ b₀ | b₀·k + 3 = B(10^950 + 10^200) + 3 < B(10^960); log₂(b₀·k·2^k) = (10^950 + 10^200)·T + B(10^200) ≤ 3·B(10^200) < B(10^220); load π ≤ 3·(1 + load q), sum ≤ 3·N·B(peak − gap) = Q | holds at every scale | none |
| 1.3(d), computed instance | the five-row soup at the inputs 00, 01, 10, 11, by enumeration of all multisets of at most 3 rows and of all pairs of groups | left = right = −5/2, −5/4, 1/4, −1/2 (dyadic) and −2, −1, −1, −1 (modulo 3); largest grouped load 8; largest entry 3 ≤ 2^(a₀) = 4 | holds | none |
| same, Q = 7 | same | −2, −5/4, 5/4, −1/2 (dyadic); −1, −1, 0, −1 (modulo 3) | as the Check says | none |
| same, offsets from both processors | same | −47/8, −69/16, −1, −3/2 (dyadic) | as the Check says | none |
| 1.3(e), Check | exponents | B(10^200) + B(10^225) + 10^960·T + 1 ≤ 3·B(10^225) ≤ B(10^226); Q·B(10^226) = 3N·B(peak − gap + 10^226) < N·B(z₀), as B(gap/2 − 10^226) > 3 | holds | none |
| 1.3(f), `value_eq_sum_profiles` | a soup with no row; (i) one row of charge 1, cap 1; (ii) two rows of charge 0, cap 2; an unsorted job; two jobs of one key | no row: both sides [∅ valid]; (i) left 2, right 2, and 1 if c and count share a number; (ii) left 6, right 1 + 2 + 3, and 1 + 2 + 4 = 7 if the rows share a number; unsorted job: factor 0; repeated key: excluded by `Set.InjOn` | true as typed: `SmallA` bounds a group by `block` rows and the volume by `quota`; `FastA` gives load ≤ b₀·k + 3 < `packetLimit` and entries inside the interval of `Packet`; both sums are finite, so `finsum` has no junk value; both injectivity hypotheses are needed | none |
| `Soup.IsExecution`, `Soup.contents`, `Soup.factor` | tapes of length 3 with contents {r} | exactly one monotone tape for an injective numbering, the entries being the multiset {r, none, none} sorted by number | "ascending" of NoPatchRuleByDiagonalizationPartV §6.1 for the order by numbers | none |
| 2.1(a), (b), Checks | the slab theorem at b = terminals(n), k = B(10^1100), w = B(1000); n = 0 | terminals(n) ≤ B(10^960 + 10^230); (3·B(10^1100))⁴ = 81·B(4·10^1100) < B(4·10^1100 + 1) ≤ B(10^1400); B(1000) + 10 ≤ B(10000); Q·t₀ = 3N·B(peak − gap + 10^230) < Ω; terminals(0) = t₀ ≥ 1 | holds | none |
| 2.2(b)–(e), `CompressionClause`, `CompressionProperty` | the empty profile; modulo m; the quantifiers against NoPatchRuleByDiagonalization §3.4 | bundle(∅) = κ_φ(0, 0) = 1 = ω_φ(0); Ω + 2 ≤ Ω·B(1), so at most 2^Ω terms, each err(Ω·B(1))-near, sum to err(2) = 1/4; t + 100 = 10100; ∀ p z, ∀ t ≥ 100, ∃ T₀ | holds; the clause at (10^1400, z₀, 10000) is the one the library applies (OAI26lib, D/PhaseBSlabs.lean, `Stage.obtain_stage`) | none |
| 3.1(b), Check "the address" | n = 1, t₀ = 2, bits(j) = (1, 0 ; 0, 1); all 16 inputs; x = (0, 0 ; 1, 1) | exactly 1 of 16 inputs passes; at x the total at (0, 0, 0) is 1 − 0 = 1 > 0; with the slot forgotten the four totals at (b, z) are 0, 0, 0, 0 | iff in both directions; the slot is needed | none |
| 3.1(c), (d) | two rows with one tile and different packets; {r, r} | the multiset of records then repeats a record, which no configuration does (NoPatchRuleByDiagonalization §3.4), so rows and records correspond; {r, r} has two roots | holds; the kits of a compression have the assembly condition that NoPatchRuleByDiagonalizationPartVII §1.3 uses | none |
| 3.2(a)–(e) | the cap; the empty multiset; two jobs of one key and different lengths; unsorted jobs | Ω·B(1) = N·B(z₀ + 1), z₀ + 1 ≤ 10^1000 − 10^899; ∗: #anchors ≤ Q; δ: cost(c)(δ) + g(δ)·temperature ≤ l(δ); key: two roots > 1; an unsorted job has factor 0 and is counted on both sides of 2.2(c) | iff in both directions; the hypotheses of NoPatchRuleByDiagonalizationPartV §6.2(iii) are (c) and (d), the configurations of a kit at given bits being finitely many | none |
| 3.3, Checks | exponents | 10^960·T + B(10100) < B(20000); 3·(B(20000) + 3) < B(21000); 2t₀ ≤ B(10^240); N·B(peak + 10^20) = 2^(B(10^6) + (10^1000 + 10^20)·T) ≤ 2^(B(10^200)); D = 2^(2·B(10^6)) | holds | none |
| 3.4(a), (b), the two Lean theorems | the constants as natural numbers; the threshold | 10^1000 − 5·10^899 > 0, no truncated subtraction; 100 ≤ 10000; the conclusion of the clause form is the body of `PhaseB` with T₀ exposed | true as typed; (a) follows from (b) | none |
| 3.4, Check "the caps" and Comparison | the ratio; a general ω and μ > 0 | peak + 10^20 − (z₀ + 1) = 10^20 + 5·10^899 − 1; the route uses the triangle inequality modulo μ and re-indexing only | holds | none |
| 4.1(a), (b) | the eleven rows against their sections and against the library's `no_patch`; μ ≥ 2 | seven class terms, then (I2), then the diagonal with (I1), (I3), (I4); 1/4 + 1/4 = 1/2 < 1 ≤ \|1 − μz\| | holds as far as the cited sections do | none |
| 4.2 | the library's `NoCrossing.assemblyStep`; the clause D = 1 | five hypotheses: the diagonal and the four implications; D = 1 holds with C = 1 | holds | none |

**Supplier citations of the `*Needs:*` lines** (heads: NoPatchRuleByDiagonalization 665c444, PartII 43e69c7, PartIII 8427a1f, PartIV ebd31d1, PartV a594509, PartVI 65875e2, PartVII a61e54b, PartVIII 843b75d, ArithmeticTensorPricesPartII 571f6d5, ArithmeticTensorPrices on main, NoPatchRuleByDiagonalizationPartIX in its package on the board at 75c88c2).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | loads; load ≤ #μ·k, entries ≤ #μ·k·2^k, \|e(μ)\| ≤ #μ·2^k; monotone in w, k |
| 1.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, validity, group sparsity, types A and B with the same constants; inputs (a)–(e); route step 1; its statement |
| 1.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, D, processors, inputs; a scale with T ≥ t |
| 1.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | loads; load ≤ #μ·k, entries ≤ #μ·k·2^k, \|e(μ)\| ≤ #μ·2^k; monotone in w, k |
| 1.3 | NoPatchRuleByDiagonalization §1.1 | yes | yes | readings, ω_φ, μ_φ |
| 1.3 | NoPatchRuleByDiagonalization §3.1 | yes | yes | the value S_φ(x) of a soup of ArithmeticTensorPricesPartII §8.1 |
| 1.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, validity, group sparsity, types A and B with the same constants; inputs (a)–(e); route step 1; its statement |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | products, families, options, sums, signed integers with their lengths |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product k + l + 1, family #I·(k + 1) |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | a finite set fast at 3(⌈log₂ #Y⌉ + 3); signed integers |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | ν an injection, ≺_c, the cost of g ≺_c g′ |
| 1.3 | NoPatchRuleByDiagonalizationPartV §6.1 | yes | yes | any linear order on α ∪ {none}; uniqueness and existence of ascending tapes |
| 1.3 | NoPatchRuleByDiagonalizationPartV §6.2 | yes | yes | faithful; (i), (iii), (iv) with the hypotheses supplied in 1.3 and 3.2 |
| 1.3 | NoPatchRuleByDiagonalizationPartV §6.3 | yes | yes | the count (#K·e·#Q + 1)^t |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 2.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ; the Check that a gate accepts (0, 0) |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | one gate, connectives, selectors |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | ∀ and ∃ over a finite set at #I·(k + 1) |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | products, families, options, sums, signed integers with their lengths |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product k + l + 1, family #I·(k + 1) |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | components easy at the same cost |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums and products |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | ν an injection, ≺_c, the cost of g ≺_c g′ |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes | single entry (k ≥ 1), dense vectors, sums, transport |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §4.3 | yes | yes | case analysis, negation, options |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §4.5 | yes | yes | reading at an easy coordinate; the predicate q = 0 |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §6.4 | yes | yes | size (b + k + 6)⁴, width w + 10, for \|γ\| ≤ 1 |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | images and padding |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §8.2 | yes | yes | grade arithmetic for the budget inequalities |
| 2.2 | NoPatchRuleByDiagonalization §1.2 | yes | yes | nearness; (b)(i), (ii) with k + l ≤ n, (iv) |
| 2.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ; the Check that a gate accepts (0, 0) |
| 3.1 | NoPatchRuleByDiagonalization §2.1 | yes | yes | a panel has each terminal at exactly one vertex |
| 3.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, kits on b ≥ 1 terminals, the assembly condition |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ; the Check that a gate accepts (0, 0) |
| 3.1 | NoPatchRuleByDiagonalizationPartV §6.2 | yes | yes | faithful; (i), (iii), (iv) with the hypotheses supplied in 1.3 and 3.2 |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §1.1 | yes | yes | realisations of a configuration are panels with distinct sockets |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §1.3 | yes | yes | nonzero, balanced, at most one root ⟹ a configuration at exactly one x |
| 3.1 | NoPatchRuleByDiagonalizationPartIX 4.1 | yes, in its package on the board | yes | balance ⟺ total socket charge ≤ 0, for every set of keys |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, validity, group sparsity, types A and B with the same constants; inputs (a)–(e); route step 1; its statement |
| 3.2 | NoPatchRuleByDiagonalization §3.1 | yes | yes | the value S_φ(x) of a soup of ArithmeticTensorPricesPartII §8.1 |
| 3.2 | NoPatchRuleByDiagonalizationPartV §6.2 | yes | yes | faithful; (i), (iii), (iv) with the hypotheses supplied in 1.3 and 3.2 |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, validity, group sparsity, types A and B with the same constants; inputs (a)–(e); route step 1; its statement |
| 3.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability, presentations, fastness, easy maps, emissions |
| 3.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ; the Check that a gate accepts (0, 0) |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | (b): h∘g at len c·k + 1 when len c ≤ r |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | products, families, options, sums, signed integers with their lengths |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product k + l + 1, family #I·(k + 1) |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | components easy at the same cost |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums and products |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | a finite set fast at 3(⌈log₂ #Y⌉ + 3); signed integers |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §4.1 | yes | yes | monotonicity and pullback of emissions |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes | single entry (k ≥ 1), dense vectors, sums, transport |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §4.3 | yes | yes | case analysis, negation, options |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §4.5 | yes | yes | reading at an easy coordinate; the predicate q = 0 |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | loads; load ≤ #μ·k, entries ≤ #μ·k·2^k, \|e(μ)\| ≤ #μ·2^k; monotone in w, k |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | images and padding |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §8.2 | yes | yes | grade arithmetic for the budget inequalities |
| 3.3 | NoPatchRuleByDiagonalizationPartIX 4.2 | yes, in its package on the board | yes | emission at cost 8k for k ≥ 1 |
| 3.4 | NoPatchRuleByDiagonalization §1.2 | yes | yes | nearness; (b)(i), (ii) with k + l ≤ n, (iv) |
| 3.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, gates, κ_φ, bundle values, slabs, compressions, CP_φ; the Check that a gate accepts (0, 0) |
| 3.4 | NoPatchRuleByDiagonalization §4.2 | yes | yes | PA_φ, PB_φ, HD_φ with the threshold first |
| 3.4 | NoPatchRuleByDiagonalization §4.3 | yes | yes | (I1_φ)–(I4_φ) with their class hypotheses; (I4_φ) assigned to this part |
| 4.1 | NoPatchRuleByDiagonalization §1.2 | yes | yes | nearness; (b)(i), (ii) with k + l ≤ n, (iv) |
| 4.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales, B(i), L, N, D, processors, inputs; a scale with T ≥ t |
| 4.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | the seven classes |
| 4.1 | NoPatchRuleByDiagonalization §4.2 | yes | yes | PA_φ, PB_φ, HD_φ with the threshold first |
| 4.1 | NoPatchRuleByDiagonalization §4.3 | yes | yes | (I1_φ)–(I4_φ) with their class hypotheses; (I4_φ) assigned to this part |
| 4.1 | NoPatchRuleByDiagonalization §5.1 | yes | yes | (b): given the four inputs and (OL), (SR), (PC), (CS), (MS) |
| 4.1 | NoPatchRuleByDiagonalization §5.2 | yes | yes | the statement 4.1(b) closes |
| 4.1 | NoPatchRuleByDiagonalizationPartII §3.2 | yes | yes | (b) is (OL) |
| 4.1 | NoPatchRuleByDiagonalizationPartII §4.3 | yes | yes | (SR) |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §2.4 | yes | yes | (NS) |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §3.4 | yes | yes | (b): (PC) given (NS) |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §7.4 | yes | yes | (CS) |
| 4.1 | NoPatchRuleByDiagonalizationPartV §8.1 | yes | yes | HD_φ in every reading |
| 4.1 | NoPatchRuleByDiagonalizationPartVIII §13.1 | yes | yes | (I2_φ), given (PC), (OL), (SR), (CS) |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 1.3 | yes, in its package on the board | yes | (GA) |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 3.3 | yes, in its package on the board | yes | (MS) given (GA) |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 11.1 | yes, in its package on the board | yes | (I3_φ) given (SR), (MS) |
| 4.2 | NoPatchRuleByDiagonalizationPartVI §1.1 | yes | yes | CR on labels; (a) its equivalence with the rule of ArithmeticTensorPrices §5.1 |
| 4.2 | NoPatchRuleByDiagonalizationPartVI §5.4 | yes | yes | (b): CR implies the patch rule in the dyadic reading |
| 4.2 | ArithmeticTensorPrices §5.1 | yes | yes | square terms, height C, the two-error crossing rule (on main) |
| 4.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, validity, group sparsity, types A and B with the same constants; inputs (a)–(e); route step 1; its statement |

The sections cited for comparison only (PlanarPricesInPositiveCharacteristic §§2.4, 2.5, 3.2 and 3.3, at 031ad26) exist and state the inputs at m, the failure at every m ≥ 2, the residue step and the absence of exact resolutions. NoPatchRuleByDiagonalizationPartVIII §12.1, cited by a Check of 4.1, exists and leaves the threshold inexplicit. The sections 9.3 and 10.1 of NoPatchRuleByDiagonalizationPartIX, named in the Route detail of 4.1, exist in its package and are the outlines 11.1 rests on.

**Ownership and duplication.** Searched main and the open roadmaps for the clause of the compression property, packet lists, public sums, starters, decorated records and the output soup: no other roadmap states them. Socket charges are cited to NoPatchRuleByDiagonalizationPartIX §4.1, tapes and capsules to NoPatchRuleByDiagonalizationPartV, the two closing statements to their owners. The pinned Tau Ceti and Mathlib have none of these objects; the two same-name leads (`Balanced`, `LocalRule.Small`) are unrelated notions.

**Policy.** The pull request changes this package's folder only; `additions.json` is empty and the README has no gap. No machine path, hidden text, pull-request number or process narrative in the README or the docstrings; every section has a Locator line and a `*Needs:*` line; locators name files and declarations, without line numbers.

**Dependency check.**

```
depcheck: 103 roadmaps, 457 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartV (#8014 at a594509); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartVI (#8013 at 65875e2)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Sources.** In OAI26lib at commit 25d68c0 the statements the README draws on are borne out: the constants (block B(10^950), packet limit B(10^960), amount size B(10^220), quota 3·N·B(peak − gap), slot B(10^230), index peak − gap/2); the three added coordinates with count as the added element and exp, negexp as the bits 1 and 0; the offsets supplied by the all-zero processor alone; `Stage.obtain_stage`, which applies the compression property at (10^1400, peak − gap/2, 10000) only and returns its threshold (OAI26lib, D/PhaseBSlabs.lean, `Stage.obtain_stage`); `Recut.stepFlavor`, which returns that threshold; `no_patch`, which supplies seven class terms and then the four inputs; `NoCrossing.assemblyStep`; the low-priority dyadic instance of D/Flavor.lean. The header of D/PhaseBProfile.lean names the write-up on stabilizer rank, as the Scope section says, and the last paragraph of the Scope and ownership of NoPatchRuleByDiagonalization records it.

Filed text: 11 sections compared; departures: none. (Board issue 40922, §§1–11, with its scope, conventions and "Why it matters". Every statement and status is carried, T1 as "in full" and T2 as "an outline"; the filed citations in lettered numbering follow their texts to the sections those have now, the soups of "Part I §5" to ArithmeticTensorPricesPartII §8.1, from which NoPatchRuleByDiagonalization §3.1 takes them; the theorems of §§10 and 11 are carried as citations of their owners with the table of the eleven named statements. Beyond the filed text: 1.1(d), 1.3(f), 2.2(e), 3.4(b), the packet presentation of 1.3, the Comparisons and Checks, all checked above. The filed need "Part I §6(c)" of §10 is cited in the statement of 4.1(b) and in the supplier contracts; its absence from the `*Needs:*` line is C01.)

## Not verifiable

- NoPatchRuleByDiagonalizationPartIX is a package on the board, not yet a README of the roadmap repository: its five cited sections (1.3, 3.3, 4.1, 4.2, 11.1) were read there and state what is used, but the section check cannot read them, and the ids are final only when that roadmap is ported.
- The cost clauses of 2.1 and 3.3 (the outlines): the individual costs B(10^980), B(10^990), B(10^1000), B(10^1100), B(10^250), B(10^260), B(10^300), B(10^600) are the library's budget goals; the declarations exist, and only the inequalities the Checks state were recomputed.
- The random-sample Check of 3.1 (3,000 multisets) was not rerun; the equivalence it samples is proved in two lines (at a socket the total is the count of it minus the count of its reverse).
- Nothing was elaborated in this pass (no Lean build is allowed here); the elaborated signatures supplied with the brief were compared with the README.

## Source issues

- none

## For the human reviewers

- **Licence.** About fifteen names of `Suggested.lean` (`publicRow`, `publicExt`, `publicThreshold`, `Admits`, `Packet`, `Job`, `summary`, `net`, `temperature`, `Allowed`, `factor`, `block`, `packetLimit`, `quota`, `Extra`) are those of openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PhaseBProfile.lean, with bodies written on other carriers.
- **Licence.** The manifest records OAI26lib as Apache-2.0 in the publisher's repository; the Lean files opened carry no licence header, and the repository's LICENSE file was not opened in this pass.
- **Supplier not yet in the roadmap repository.** NoPatchRuleByDiagonalizationPartIX, cited for five sections, is a package on the board; the section signs before its ids on the `*Needs:*` lines are to be restored when it is ported.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ebd54a9593d3bd2b35a2dad5a47d24a923f10a96", "job": "RT-NoPatchRuleByDiagonalizationPartX~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
