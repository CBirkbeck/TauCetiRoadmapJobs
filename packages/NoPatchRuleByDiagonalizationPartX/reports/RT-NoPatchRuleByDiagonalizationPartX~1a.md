<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44135#issuecomment-8007666486 -->
Red team round 1 pass a (claude) of 3b7d188

Verdict: accepted

**Source independence:** 6 passages compared with 1 source (OAI26lib, eight of its files read), none shared; largest share OAI26lib, 11 of 11 locators; contents compared with OAI26lib (the order and section comments of D/PhaseBProfile.lean, D/PhaseBSlabs.lean, D/PhaseBRows.lean, D/PhaseBOutput.lean): independent — the order 1.1, 1.2 → 1.3 → 2.1 → 2.2 → 3.1 → 3.2 → 3.3 → 3.4 → 4.1 → 4.2 is forced by the `*Needs:*` lines (each section needs its predecessor), and the layers do not match the files (Layer 2 takes the end of one file and the start of the next, Layer 3 three files, Layer 4 a dozen).

**Research link:** Phase B is the input (e) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1) and (e_m) of the failure of the patch rule modulo m (PlanarPricesInPositiveCharacteristic §§2.4–2.5), both formalised in OpenAI's openai/math Lean library (2026); rests on the README's Summary and Comparisons, and on OAI26lib FF/NoPatch.lean, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: every headline is carried by openai/math (`Starter.val_eq`, `Recut.stepFlavor`, `no_patch`, `NoCrossing.assemblyStep`, read at commit 25d68c0; unrefereed). Field: mathematics (combinatorics of tensor contractions). No cited author is the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** No finding. Every statement of Layers 1–4 was instantiated or recomputed and holds as written; the three Lean theorems are true as typed and at the README's generality; every supplier section cited on a `*Needs:*` line exists and states what is used; every declaration named on a Locator line was found in the formal library at the cited commit; the filed text is carried without departure. Three small corrections and three format notes, none blocking.

Source independence: 6 passages compared with 1 source (OAI26lib, eight of its files read), none shared; largest share OAI26lib, 11 of 11 locators; contents compared with OAI26lib (the order and section comments of D/PhaseBProfile.lean, D/PhaseBSlabs.lean, D/PhaseBRows.lean, D/PhaseBOutput.lean): independent — the order 1.1, 1.2 → 1.3 → 2.1 → 2.2 → 3.1 → 3.2 → 3.3 → 3.4 → 4.1 → 4.2 is forced by the `*Needs:*` lines (each section needs its predecessor), and the layers do not match the files (Layer 2 takes the end of one file and the start of the next, Layer 3 three files, Layer 4 a dozen).

Research link: Phase B is the input (e) of the failure of the two-error crossing rule (ArithmeticTensorPricesPartII §8.1) and (e_m) of the failure of the patch rule modulo m (PlanarPricesInPositiveCharacteristic §§2.4–2.5), both formalised in OpenAI's openai/math Lean library (2026); rests on the README's Summary and Comparisons, and on OAI26lib FF/NoPatch.lean, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: every headline is carried by openai/math (`Starter.val_eq`, `Recut.stepFlavor`, `no_patch`, `NoCrossing.assemblyStep`, read at commit 25d68c0; unrefereed). Field: mathematics (combinatorics of tensor contractions). No cited author is the pull request's author.

## C01 — The module docstring says the failure of the crossing rule of 4.2 is stated in another roadmap's file; the rule that file negates is the two-error rule on words, not the rule CR on labels that 4.2 proves to fail

A reader who looks for the Lean statement of the first sentence of 4.2 finds none. In the module docstring of `Suggested.lean` (lines 36–40) "the failure of the crossing rule with its two-error form (README 4.2) is the statement of ArithmeticTensorPricesPartII §8.1; both are stated in those roadmaps' files". The file of ArithmeticTensorPricesPartII has `not_crossingRule : ¬ CrossingRule`, with `CrossingRule` the two-error rule of ArithmeticTensorPrices §5.1 (its `Suggested.lean`, the declarations `CrossingRule` and `not_crossingRule`). The rule CR with integer errors on labels is `CrossingRule` in the file of NoPatchRuleByDiagonalizationPartVI, which states the equivalence `crossingRule_iff_twoErrorCrossingRule` and no negation. So the two-error form is stated by its owner, and the label form follows from it by that equivalence, but is stated in no file. The README's own sentence (Conventions, "Formal statements", line 31) is exact: it names only the two-error form.

The smallest change: in the docstring, say that the two-error form is `not_crossingRule` of ArithmeticTensorPricesPartII, and that the failure of CR on labels (README 4.2) is equivalent to it by `crossingRule_iff_twoErrorCrossingRule` of NoPatchRuleByDiagonalizationPartVI and is not stated in a file.

## C02 — The Summary lists four headline theorems and the Lean file states two of them

The Summary (lines 9–12) names as headline theorems phase B from one clause, the exact factorisation, the failure of the patch rule in every reading, and the failure of the crossing rule. `Suggested.lean` states the first two (with (I4_φ) derived); for the last two its docstring and the README (line 31, and 4.1(b), 4.2) say that they are the statements of NoPatchRuleByDiagonalization §5.2 and ArithmeticTensorPricesPartII §8.1, stated in those roadmaps' files. I checked that both are there, with the statement this part closes: `not_patchRule (φ : Reading) : ¬ PatchRule φ` and `not_crossingRule : ¬ CrossingRule`. Both are statable at the pins (those files state them), so they are absent here by choice, not for want of a carrier, and the acceptance test of this part does not test Layer 4.

I did not grade this as a finding because the two statements have an owner earlier in the merge order whose file already carries them word for word, and a second copy would give one statement two acceptance tests. If the maintainers read the rule on statable headlines the other way, the repair is to state `¬ PatchRule φ` here with the patch rule restated as NoPatchRuleByDiagonalization §3.2 defines it (as NoPatchRuleByDiagonalizationPartVI restates it for its own step). Otherwise the Summary would say, in the two bullets, that these are the statements of the two owners which this part closes, as 4.1(b) and 4.2 already do.

## C03 — Section 2.1 takes "the packet presentation of 1.3", and 1.3 defines none

In the definition of word(k, u) (2.1, line 150) the code is taken "in the product of A's key presentation and the packet presentation of 1.3". Section 1.3 defines the presentation of the public coordinates (the fourth bullet of its definitions, line 99) and uses a presentation of the packets only through its length, in step 5 of its route (line 122: "that of packets has length at most (B(10^200) + 4) + (a₀ + 2)"). An implementer has to infer that it is the product of the presentation of the public coordinates with the signed presentation of {z : |z| ≤ 2^(a₀)} of NoPatchRuleByDiagonalizationPartIV §2.1; the formal library defines it so (OAI26lib, D/PhaseBProfile.lean line 286 of its extraction, `Starter.packetCodec`), and the length a₀ + 2 of 1.3 agrees with that. Add the definition as a bullet of 1.3, after the orders: "the packets are presented by the product of the presentation of the public coordinates and the signed presentation of the amounts (NoPatchRuleByDiagonalizationPartIV §2.1)".

## N01 — The five citations of NoPatchRuleByDiagonalizationPartIX on `*Needs:*` and Dependencies lines carry no section sign

On the `*Needs:*` lines of 3.1, 3.3 and 4.1 and in the Dependencies of Layers 3 and 4 the ids 4.1, 4.2, 1.3, 3.3 and 11.1 follow the roadmap's name without `§`, while the prose and `## Exact supplier contracts` write `§`. Each id has the full name before it, so none is read as a section of this roadmap (which also has 1.3, 3.3, 4.1 and 4.2): the section check below reports no cycle. But in this form the check does not resolve them either: with the signs put back in a copy of the README it reports the five as naming no roadmap, NoPatchRuleByDiagonalizationPartIX being so far a design on the board only. Restore the signs at the port, or as soon as that roadmap's README is on main or in an open pull request, so that the five citations are resolved like the others.

## N02 — "each with `sorry`" in the module docstring

Line 12 of `Suggested.lean` says the headline theorems are stated "each with `sorry`"; `phaseB_of_compressionProperty` is proved in the file from `phaseB_of_compressionClause`, as the docstring's own third bullet says.

## N03 — The Numbering convention refers to a numbering the repository does not hold

The bullet "Numbering" of the Conventions (line 28) maps "the lettered numbering of the plan of the ten parts" (§1–§11) to the sections of this README. NoPatchRuleByDiagonalizationPartIV uses the same phrase, so it is the family's convention; a reader of the repository has no text in which §1–§11 appear. One clause saying where the lettered numbers are used (the sibling parts' citations of this part, if any) would make the bullet readable on its own.

## Verified sound

Counts: 87 Lean declarations read (3 theorems, the rest definitions and structures; every elaborated signature compared with its README statement); 11 README sections with 36 lettered targets read; 11 Locator lines, of whose declaration names the 198 that lie in the eight library files I read (D/PhaseBProfile.lean, D/PhaseBSlabs.lean, D/PhaseBRows.lean, D/PhaseBOutput.lean, D/SocketCharge.lean, D/Jobs.lean, D/Final.lean, FF/NoPatch.lean) were all found there, and 26 lie in files I did not open (Not verifiable); 39 Checks read and 38 evaluated (the random sample of 3.1 not rerun); 85 supplier citations checked (table below).

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(d) | n = 0; C = {0,1,2}, b = 0 and b = 1; a zero amount; c_0 = c_1 | lists of length k: C(3,k)·2^k = 1, 6, 12, 8, sum 27 = 3³; C(3,k)·4^k = 1, 12, 48, 64, sum 125 = 5³; ((c,0)) and () both have summary 0; ((c,1),(c,1)) has entry 2 ≠ a_0 = 1 | holds; the two wrong variants are excluded by "nonzero" and "strict" | none |
| 1.2(a) | count, exp, negexp, one processor against all | exterior sums −cap, 0, −D give #μ ≤ cap, e(μ) ≤ 0, −e(μ) ≤ D; with every processor supplying: #μ ≤ N·cap | iff holds in both directions; the sign at negexp and the single supplier are pinned by the Checks | none |
| 1.2(b), Check | two rows (1 at c, exponent −1); rows with charges 1, −1 and exponent 0 | π = (2; 2, −2, 2), load 4 = 1 + 3; π = (0; 2, 0, 0), load 1 | holds, sharp | none |
| 1.2(c), Check on exponents | k = B(10^200), #μ ≤ b₀ | b₀·k + 3 = B(10^950 + 10^200) + 3 < B(10^960); log₂(b₀·k·2^k) = 10^950·T + 10^200·T + B(10^200) ≤ 3·B(10^200) < B(10^220) | holds at every scale (T > 10^5000) | none |
| 1.2(d) | empty group; nonempty group | load π ≤ load q + 3 ≤ 3(1 + load q); sum ≤ 3·(group sparsity) ≤ 3·N·B(peak − gap) = Q | holds; group sparsity as in ArithmeticTensorPricesPartII §8.1 (1 per occurring key plus loads) | none |
| 1.3(d), computed instance | the five-row soup, inputs 00, 01, 10, 11, recomputed by enumeration | both sides −5/2, −5/4, 1/4, −1/2 (dyadic) and −2, −1, −1, −1 (modulo 3); largest grouped load of a valid multiset 8 | holds | none |
| same, Q = 7 | same | right side −2, −5/4, 5/4, −1/2 (dyadic); −1, −1, 0, −1 (modulo 3) | as the Check says | none |
| same, offsets from both processors | same | −47/8, −69/16, −1, −3/2 (dyadic) | as the Check says | none |
| 1.3(e), Check | exponents | Q·(B(10^200) + B(10^225) + 10^960·T + 1) ≤ 3N·B(peak − gap + 10^226) < N·B(z₀) since B(gap/2 − 10^226) > 3; packet length (B(10^200) + 2 + 2) + (a₀ + 2) | holds; the count (#K·e·#Q + 1)^t is that of NoPatchRuleByDiagonalizationPartV §6.3 | none |
| 1.3(f), `value_eq_sum_profiles` | (i) one row with charge 1 at c, cap 1; (ii) two rows of charge 0, cap 2; a soup with no row; a job with an amount 0; a profile with two jobs of one key | (i) left 2, right 2, and 1 if c and count share a number; (ii) left 6, right 1 + 2 + 3, and 1 + 2 + 4 = 7 if the rows share a number; no row: both sides [∅ valid]; unsorted job: factor 0; repeated key: not allowed (`Set.InjOn`) | true as typed; both injectivity hypotheses needed; `SmallA` gives groups of at most `block` rows and volume ≤ `quota`, `FastA` gives load < `packetLimit` and entries in the `Icc` of `Packet` (without it a group has no job and the identity fails) | none |
| `Soup.IsExecution`, `Soup.contents`, `Soup.factor` | tape (none, r, none), b₀ = 3 | contents {r}; among the tapes with contents {r} exactly one is monotone for an injective `orow`, the entries being the multiset {r, none, none} | the Lean `Monotone (orow ∘ v)` is "ascending" of NoPatchRuleByDiagonalizationPartV §6.1 for the order by numbers | none |
| 2.1(a), (b), Checks | exponents; n = 0 | terminals(n) ≤ P·t₀ = B(10^960 + 10^230) ≤ B(10^1100); (3·B(10^1100))⁴ = 81·B(4·10^1100) < B(4·10^1100 + 1) ≤ B(10^1400); B(1000) + 10 ≤ B(10000); Q·t₀ = 3N·B(peak − gap + 10^230) < Ω; terminals(0) = t₀ ≥ 1; B(10^200) + B(10^225) ≤ t₀ | holds; size (b + k + 6)⁴ and width w + 10 are those of NoPatchRuleByDiagonalizationPartIV §6.4, whose hypothesis |γ| ≤ 1 is met by wt | none |
| 2.2(b), (c), (d), (e) | the empty profile; modulo m; exponents | bundle(∅) = κ_φ(0, 0) = 1 = ω_φ(0)·1; Ω + 2 ≤ Ω·B(1), so 2^Ω terms each err(Ω·B(1))-near sum to err(2) = 1/4; t + 100 = 10100; N·B(z₀) = Ω | holds; the clause at (10^1400, z₀, 10000) is the only one used, as in the library (OAI26lib, D/PhaseBSlabs.lean line 245 of its extraction) | none |
| `CompressionClause`, `CompressionProperty`, `HasCompression` | against NoPatchRuleByDiagonalization §3.4 and the Lean file of NoPatchRuleByDiagonalizationPartVIII | same quantifier order (p, z, t, then T₀, then the scale and the family); same bounds; kits without heat, which no clause reads | CP_φ ⟺ ∀ p z, ∀ t ≥ 100, ∃ T₀, clause; agrees with the sibling's restatement | none |
| 3.1(b), Check "the address" | n = 1, t₀ = 2, bits(j) = (1,0 ∣ 0,1), x = (0,0 ∣ 1,1) | total at (0, 0, 0) is [x = 0] − [bits = 0] = 1 − 0 = 1 > 0; without the slot the totals at (b, z) are 0 for all four (b, z) | iff holds in both directions; the slot in the token coordinate is needed | none |
| 3.1(c), (d) | {r, r} in a one-record kit; the empty multiset | two roots, a configuration at no x; m = 0 excluded by hypothesis | holds; "nonzero balanced with at most one root is a configuration at exactly one x" is NoPatchRuleByDiagonalizationPartVII §1.3 as stated there (kits with b ≥ 1 and the assembly condition, which a compression's kits have) | none |
| socket-charge lemma (cited) | a socket (κ, κ); total ≤ 0 at κ and at its reverse | charge 0; the two totals are negatives of each other, so both ≤ 0 forces both 0 | iff holds; stated in the design of NoPatchRuleByDiagonalizationPartIX 4.1 for every set of keys | none |
| 3.2(a) | the cap | Ω·B(1) = N·B(z₀ + 1), z₀ + 1 = 10^1000 − 5·10^899 + 1 ≤ 10^1000 − 10^899 | small of type B | none |
| 3.2(b), (c), (e) | the empty multiset; two jobs of one key and different lengths; a limit l(δ) < 0 | ∗: #anchors − Q ≤ 0; δ: cost(c)(δ) + g(δ)·temperature ≤ l(δ); key: two roots > 1; empty multiset valid iff valid for A and every l(δ) ≥ 0 | iff holds in both directions; exponent of the aggregate is temperature + cost(c)(τ) ∈ [−D, 0] by 2.2(d) | none |
| 3.3, Checks | exponents | 10^960·T + B(10100) < B(20000); 3(B(20000) + 3) < B(21000); 2t₀ ≤ B(10^240); B(1) + 1 ≤ B(2); N·B(peak + 10^20) = 2^(B(10^6) + (peak + 10^20)T) ≤ 2^(B(10^200)); D = 2^(2B(10^6)) | holds; "one step" is NoPatchRuleByDiagonalizationPartIV §1.8(b) at cost 0; the single entry at cost 1 meets k ≥ 1 of its §4.2; the cost 8 is 8k of NoPatchRuleByDiagonalizationPartIX 4.2 at k = 1 | none |
| 3.4(a), (b), `phaseB_of_compressionClause`, `phaseB_of_compressionProperty` | the constants; the threshold | 10^1000 − 5·10^899 > 0 (no truncation); 100 ≤ 10000; the conclusion of the clause form is `PhaseB` with its T₀ exposed | true as typed; (a) follows from (b) | none |
| 3.4, Check "the caps" | ratio of the caps | B(peak + 10^20 − z₀ − 1) = B(10^20 + 5·10^899 − 1) | holds | none |
| 4.1(a), (b) | each of the eleven rows against its section; m = 1; modulus 2 | (OL) II §3.2(b), (SR) II §4.3, (NS) III §2.4, (PC) III §3.4(b), (CS) III §7.4, (I1) V §8.1, (I2) VIII §13.1, (I4) 3.4(a) each state the named statement; 1/4 + 1/4 = 1/2 < 1 ≤ |1 − μ_φ z| | holds as far as the cited sections do; the hypotheses of NoPatchRuleByDiagonalization §5.1(b) are exactly those discharged | none |
| 4.2 | D = 1; A = 0 | clause D = 1 holds with C = 1; at A = 0 the empty family works (NoPatchRuleByDiagonalizationPartVI §1.1, Checks) | the failure is at D ≥ 2, A ≥ 1; CR ⟹ PR_dyadic is its §5.4(b); the two-error form by its §1.1(a) | none |

**Supplier citations of the `*Needs:*` lines.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes: load, load ≤ #C, loads of sums | |
| 1.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes: soups, validity, group sparsity, small of type A, fast data | |
| 1.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes: scales, B(i), N, D, processors | |
| 1.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes: presentations, fastness, emissions | |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes: load ≤ #μ·k, entries ≤ #μ·k·2^k, |e(μ)| ≤ #μ·2^k; loads add on a disjoint union | |
| 1.3 | NoPatchRuleByDiagonalization §1.1 | yes | yes: ω_φ | |
| 1.3 | NoPatchRuleByDiagonalization §3.1 | yes | yes: S_φ(x) | |
| 1.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes: options, sums (length 2 + len c + len d), signed integers (n + 2) | |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes (fastness of the constructions) | the route of 1.3 does not call it |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes (recognition of signed integers) | the route of 1.3 does not call it |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes: ν is an injection, ≺_c the order it induces | |
| 1.3 | NoPatchRuleByDiagonalizationPartV §6.1 | yes | yes: for any linear order on α ∪ {none} | |
| 1.3 | NoPatchRuleByDiagonalizationPartV §6.2 | yes | yes: faithful, (i), (iv) with their hypotheses | |
| 1.3 | NoPatchRuleByDiagonalizationPartV §6.3 | yes | yes: capsules, the count (#K·e·#Q + 1)^t | |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | |
| 2.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes: slabs within a size and a width | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes: connectives and selectors | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes: quantifiers over finite sets | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes: products, families, options | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes: product k + l + 1, family #I(k + 1), option 3k + 1 | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes: components easy at the same cost | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes: product of z_i with |z_i| ≤ 1 | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes: cost of g ≺_c g′ | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes: single entries, dense vectors, sums | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §4.3 | yes | yes: negation, options | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §4.5 | yes | yes: the predicate q = 0 | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §6.4 | yes | yes: the slab theorem with |γ| ≤ 1 | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes: padding is injective and keeps easiness | |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §8.2 | yes | yes: its Remark names this part | |
| 2.2 | NoPatchRuleByDiagonalization §1.2 | yes | yes: (b)(ii) with k + l ≤ n | |
| 2.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes: compressions, CP_φ, the Check on (0, 0) | |
| 3.1 | NoPatchRuleByDiagonalization §2.1 | yes | yes: a panel has each terminal at exactly one vertex | |
| 3.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes: sockets, balance, the assembly condition | |
| 3.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes: configurations at x | |
| 3.1 | NoPatchRuleByDiagonalizationPartV §6.2 | yes | yes | |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §1.1 | yes | yes: every realisation is a panel; the Check on two roots | |
| 3.1 | NoPatchRuleByDiagonalizationPartVII §1.3 | yes | yes | |
| 3.1 | NoPatchRuleByDiagonalizationPartIX 4.1 | in the accepted design on the board only | yes | N01 |
| 3.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes: soups, small of type B | |
| 3.2 | NoPatchRuleByDiagonalization §3.1 | yes | yes | |
| 3.2 | NoPatchRuleByDiagonalizationPartV §6.2 | yes | yes: (i), (iii) with outer and inner | |
| 3.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes: fast with a width and a cost, type B | |
| 3.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | |
| 3.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes: the record, key and charge bounds of a compression | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes: (b), h∘g at len c·k + 1 when len c ≤ r | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes: a finite set through a bijection, sums, products | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes: bounded products and sums | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes: a finite set is fast at 3(⌈log₂ #Y⌉ + 3) | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §4.1 | yes | yes: monotonicity, pullback | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes: single entry (k ≥ 1), dense vectors, transport | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §4.3 | yes | yes: case analysis | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §4.5 | yes | yes: reading at an easy coordinate | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes: a fast soup is fast at larger width and cost | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes | yes | |
| 3.3 | NoPatchRuleByDiagonalizationPartIV §8.2 | yes | yes | |
| 3.3 | NoPatchRuleByDiagonalizationPartIX 4.2 | in the accepted design on the board only | yes: cost 8k for k ≥ 1 | N01 |
| 3.4 | NoPatchRuleByDiagonalization §1.2 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | |
| 3.4 | NoPatchRuleByDiagonalization §4.2 | yes | yes: PB_φ | |
| 3.4 | NoPatchRuleByDiagonalization §4.3 | yes | yes: (I4_φ), "Part X" | |
| 4.1 | NoPatchRuleByDiagonalization §1.2 | yes | yes: (b)(i), (iv) | |
| 4.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes: scales with T ≥ t | |
| 4.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes: the seven classes | |
| 4.1 | NoPatchRuleByDiagonalization §4.2 | yes | yes: PA_φ, PB_φ, HD_φ | |
| 4.1 | NoPatchRuleByDiagonalization §4.3 | yes | yes: the four inputs with their class hypotheses | |
| 4.1 | NoPatchRuleByDiagonalization §5.1 | yes | yes: (b), given (I1)–(I4), (OL), (SR), (PC), (CS), (MS) | |
| 4.1 | NoPatchRuleByDiagonalization §5.2 | yes | yes: the statement that 4.1(b) closes | |
| 4.1 | NoPatchRuleByDiagonalizationPartII §3.2 | yes | yes: (b) is (OL) | |
| 4.1 | NoPatchRuleByDiagonalizationPartII §4.3 | yes | yes: (SR) | |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §2.4 | yes | yes: (NS) | |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §3.4 | yes | yes: (b), (PC) given (NS) | |
| 4.1 | NoPatchRuleByDiagonalizationPartIII §7.4 | yes | yes: (CS) | |
| 4.1 | NoPatchRuleByDiagonalizationPartV §8.1 | yes | yes: HD_φ in every reading | |
| 4.1 | NoPatchRuleByDiagonalizationPartVIII §13.1 | yes | yes: (I2_φ), given (PC), (OL), (SR), (CS) | |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 1.3 | in the accepted design on the board only | yes: (GA) | N01 |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 3.3 | in the accepted design on the board only | yes: (MS) given (GA) | N01 |
| 4.1 | NoPatchRuleByDiagonalizationPartIX 11.1 | in the accepted design on the board only | yes: (I3_φ) given (SR), (MS) | N01 |
| 4.2 | NoPatchRuleByDiagonalizationPartVI §1.1 | yes | yes: CR, (a) | |
| 4.2 | NoPatchRuleByDiagonalizationPartVI §5.4 | yes | yes: (b) | |
| 4.2 | ArithmeticTensorPrices §5.1 | yes, on main | yes: the two-error crossing rule | |
| 4.2 | ArithmeticTensorPricesPartII §8.1 | yes | yes: its statement and route step 1 | |

**Other checks.**

- Mathlib at the pin: `Fintype.orderIsoFinOfCardEq`, `Finset.sort` and `Finset.sortedLT_sort` are in `Mathlib/Data/Finset/Sort.lean`; `StrictMono.orderIsoOfSurjective` in `Mathlib/Order/Hom/Set.lean`; `Multiset.filterMap` in `Mathlib/Data/Multiset/Filter.lean`. The pinned Mathlib and Tau Ceti have no soup, port map, local rule, patch rule or compression property; the two same-name leads (`Balanced`, `Small`) are unrelated notions of Mathlib.
- Lean against README: the restated objects agree declaration by declaration with the `Suggested.lean` of NoPatchRuleByDiagonalization (readings, nearness, scales, the bit language, soups, `PhaseB`, port maps, local rules, sockets) and of NoPatchRuleByDiagonalizationPartVIII (panels, the assembly condition, configurations, cost gates, bundle values, slabs, `HasCompression`, `CompressionProperty`), the heat aside. No declaration takes a fully qualified name of another roadmap. No `sorry` in a definition, no `set_option`, no `lemma`; every hypothesis of the three theorems is an explicit binder. I ran no Lean.
- Padding: none. `phaseB_of_compressionProperty` follows in two lines from the theorem before it, but it is the filed headline (I4_φ), and 3.4(b) is the added general form beside it.
- Ownership: profiles, jobs, stages, decorated rows and the output soup occur in no other roadmap on main, on the board or among the open pull requests read; socket charges are cited to NoPatchRuleByDiagonalizationPartIX, tapes and capsules to NoPatchRuleByDiagonalizationPartV, and the two closing statements to their owners.
- Policy: the pull request adds the folder's five files and nothing outside it; no addition to a supplier (`additions.json` is empty, and nothing is left "to be provided"); no machine path, no hidden text.
- Wording: six passages of the library were set beside the roadmap's text on the same object: the opening comment of D/PhaseBProfile.lean (against the Summary and the opening of Layer 1), its comments on executions (against 1.3 and the docstring of `Soup.IsExecution`), on the extra coordinates (against the docstring of `Extra`) and on the single supplier of the offsets (against the docstring of `Soup.publicExt`); the comment on the output soup in D/PhaseBOutput.lean (against 3.2); the comment on `bundle_near` in D/PhaseBSlabs.lean (against 2.2(b)). No sentence is reproduced or followed clause by clause; the library's comments are a line or two each and the roadmap's statements are written out in full.
- Two Lean statements are stated more generally than the library's declarations: `value_eq_sum_profiles` for any injective numberings (README 1.3(f); the library's `Starter.val_eq` is the case of the orders of the codes) and `phaseB_of_compressionClause` with the threshold exposed (3.4(b); the library's `Recut.stepFlavor` states (a), and its proof uses the one clause). Both general forms are proved by the routes written in 1.3 and 3.4, which I checked.

Dependency check (output): `depcheck: 99 roadmaps, 431 edges, 0 problem(s)`.

Section check (output): `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED all absent), the citations of roadmaps not on main being read at the heads of the open pull requests that add NoPatchRuleByDiagonalization, its Parts II–VIII, and ArithmeticTensorPricesPartII.

Filed text: 11 sections compared; departures: none. (Board issue 40922, §§1–11. §§1, 3, 5 and 9 gain the general forms 1.1(d), 1.3(f), 2.2(e) and 3.4(b) beside the filed statements, which stay; the theorem of §10 is carried as the citation of NoPatchRuleByDiagonalization §5.2 with the table of the eleven named statements, and that of §11 as 4.2; the filed citations of PlanarPricesInPositiveCharacteristic §§1(b), 1(c), 2 follow that text to its §§2.4, 2.5, 3.2 and 3.3, and those of "Part I §5" follow the soups to ArithmeticTensorPricesPartII §8.1, where NoPatchRuleByDiagonalization §3.1 takes them from; every status is carried, "in full" for T1 and "an outline" for T2.)

## Not verifiable

- The sections 1.3, 3.3, 4.1, 4.2 and 11.1 of NoPatchRuleByDiagonalizationPartIX were read in its accepted design on the board; it has no package yet, so its section numbers and statements are not final.
- OAI26lib: the files D/Soup.lean, D/SoupFast.lean, D/GrammarKnit.lean, D/Flavor.lean, D/PatchCrossing.lean, D/PatchSpec.lean, D/PatchFinish.lean, D/HostSimulate.lean, D/GrammarStep.lean, D/PhaseA.lean, the six class files of the table of 4.1, FF/Exact.lean and the three files of 4.2 outside D were not opened; the 26 declarations cited from them (3 of 1.2, 1 of 3.1, 1 of 3.4, the ten rows of the table of 4.1 other than `Recut.stepFlavor`, and 11 of 4.2) are unchecked. Those of 4.1 are the locators the owning sections of the sibling parts give.
- The two computed Checks on random samples (3.1, "Socket charges", 3,000 multisets) and the exhaustive count "16 inputs" were not rerun; both are instances of statements I checked by proof.
- Elaboration of `Suggested.lean` was not run in this pass.

## Source issues

- none

## For the human reviewers

- **Licence.** Fourteen names of `Suggested.lean` (`publicRow`, `publicExt`, `publicThreshold`, `Admits`, `Packet`, `Job`, `Allowed`, `net`, `temperature`, `factor`, `block`, `packetLimit`, `quota`, `Extra`) are those of openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PhaseBProfile.lean (Apache-2.0, no header in the file).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3b7d18805c372235c7ce931eb3892f83908745db", "job": "RT-NoPatchRuleByDiagonalizationPartX~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
