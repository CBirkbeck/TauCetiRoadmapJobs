<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44089#issuecomment-8012854664 -->
Red team round 2 pass a (claude) of 9c439ea

Verdict: accepted

**Source independence:** 9 passages compared with 1 source (the module comments of seven files of OAI26lib), none shared beyond a run of four words (C07); two short section titles (4.3, 7.1) coincide with section comments of the library; largest share OAI26lib, 52 of 52 file locators; contents compared with the file list of its folder Diagonal: independent. Layers 1–7, 9 and 10 each draw mainly on one or two files, but Layer 0 gathers goals of five files, D/PhaseA.lean is split between Layers 8, 9 and 11, and the order is forced by the needs lines (2.2 needs 1.2; 3.1 needs 2.2; 5.3 needs 4.1; 6.4 needs 5.1; 7.1 needs 6.4; 8.3 needs 7.3; 9.1 needs 8.3; 10.1 needs 5.4 and 9.2; 11.1 needs 10.1).

**Research link:** Phase A, (GA) and (MS) are three of the inputs of the formal proof that the patch rule fails in the OpenAI Math Release library (OpenAI, 2026), which its statements on divisor classes of surfaces over finite fields and on Ш and rank over function fields use; rests on the README's Summary and on OAI26lib's NoPatch.lean (no_patch), which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), which carries all four headline targets (D/PhaseA.lean, SeparatorNumeric.lean, SeparatorMeso.lean, PhaseALoom.lean, read). Field: mathematics (combinatorics of maps, circuit size). No author of a source matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. The nine remarks of round 1 (six small corrections and three format notes of pass a, one format note of pass b) are all repaired at this head, and no repair introduced an error: the counts of the two Checks that the repair rewrote (4.1 and 4.3) reproduce exactly under a full enumeration. The full pass, run again, refutes no statement of `packages/NoPatchRuleByDiagonalizationPartIX/README.md` and no theorem of `packages/NoPatchRuleByDiagonalizationPartIX/Suggested.lean`. One small correction (C07) and one format note (N04) are new; neither blocks.

Source independence: 9 passages compared with 1 source (the module comments of seven files of OAI26lib), none shared beyond a run of four words (C07); two short section titles (4.3, 7.1) coincide with section comments of the library; largest share OAI26lib, 52 of 52 file locators; contents compared with the file list of its folder Diagonal: independent. Layers 1–7, 9 and 10 each draw mainly on one or two files, but Layer 0 gathers goals of five files, D/PhaseA.lean is split between Layers 8, 9 and 11, and the order is forced by the needs lines (2.2 needs 1.2; 3.1 needs 2.2; 5.3 needs 4.1; 6.4 needs 5.1; 7.1 needs 6.4; 8.3 needs 7.3; 9.1 needs 8.3; 10.1 needs 5.4 and 9.2; 11.1 needs 10.1).

Research link: Phase A, (GA) and (MS) are three of the inputs of the formal proof that the patch rule fails in the OpenAI Math Release library (OpenAI, 2026), which its statements on divisor classes of surfaces over finite fields and on Ш and rank over function fields use; rests on the README's Summary and on OAI26lib's NoPatch.lean (no_patch), which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), which carries all four headline targets (D/PhaseA.lean, SeparatorNumeric.lean, SeparatorMeso.lean, PhaseALoom.lean, read). Field: mathematics (combinatorics of maps, circuit size). No author of a source matches the pull request's author.

## Earlier findings at this head

Round 1 raised no finding. Its small corrections and format notes, each checked at 9c439ea:

| round 1 remark | state | witness at this head |
| --- | --- | --- |
| pass a, C01 (bare section numbers of another roadmap in the route of 1.2) | repaired | the route of 1.2 (line 211) now reads "(NoPatchRuleByDiagonalizationPartIV §1.3(iii))", "(NoPatchRuleByDiagonalizationPartIV §1.3(ii))", "(NoPatchRuleByDiagonalizationPartIV §1.4)", "(NoPatchRuleByDiagonalizationPartIV §1.3(iv))", "(NoPatchRuleByDiagonalizationPartIV §1.8(a))", "(NoPatchRuleByDiagonalizationPartIV §2.2)", "(NoPatchRuleByDiagonalizationPartIV §2.3)"; I opened each section again and each states the cost quoted |
| pass a, C02 (the Checks of 4.3 use a section its needs omit) | repaired | the needs line of 4.3 (line 433) lists "NoPatchRuleByDiagonalizationPartVIII §0.1", and the Dependencies paragraph of Layer 4 (line 450) ends "and its Checks use the environment sockets of NoPatchRuleByDiagonalizationPartVIII §0.1"; that section states "for every labelling ℓ of G, G realises the family of environments of ℓ", and its roadmap is earlier in the merge order (573 against 576) |
| pass a, C03 (two contract entries name uses no section has) | repaired | the contract for NoPatchRuleByDiagonalizationPartII §5.1 ends "(7.1, 7.2)"; that for NoPatchRuleByDiagonalizationPartIV reads "§§4.2 and 4.6: emissions (the zero vector at cost 0, …)"; I compared every use-list of the contracts with the needs lines again (results in "Verified sound") and found no entry without a use |
| pass a, C04 ("(GA) at a budget is the class Graded.Numeric") | repaired | line 182: "The class (GA) is the class Graded.Numeric there, whose clauses range over every budget; (GA) at one budget is defined here."; OAI26lib, D/SeparatorGraded.lean, class Numeric (extraction lines 232–246): `fin` takes `b : Budget`, the other six fields a `Source`, which carries its budget |
| pass a, C05 ("Tau Ceti has no derivations") | repaired | line 917: "no derivations of bits by Boolean gates and no presentations of sets by codes of bits (… the `TauCeti.Propositional.Derivable` of Tau Ceti is derivability of clauses by resolution, another notion)"; the declaration is in `TauCeti/Logic/Propositional/Resolution.lean` at the pin |
| pass a, C06 (a clause of the Summary tracks the library's description of a loom) | repaired at that place | line 5: "its value at an input adds one weighted term for each multiset of labels that meets the loom's checks there and labels some port map with the loom's local test holding at every vertex": the roadmap's own words, and it agrees with NoPatchRuleByDiagonalization §3.5. The same clause survives in the opening of Layer 5: C07 below |
| pass a, N01 (D/DiskSpec.lean missing from the References and the manifest) | repaired | References: "…, DiskCable, DiskSpec and Final"; `sources.toml`: "PhaseAWeave, DiskCable and DiskSpec (Layer 7)" |
| pass a, N02 (the API of 1.1 points forward to 1.2) | repaired | the API of 1.1 (line 180) holds two items only, on equivalent predicates and on the bound and the high digits of an amount; monotonicity in the grade stands in 1.2 alone |
| pass a, N03 and pass b, N01 (unreproducible random samples in the Checks of 4.1 and 4.3) | repaired (applied differently) | both Checks are now exhaustive over stated families. I recomputed every count anew: 4.1: 6,561 records, 1 + 6,561 + 21,526,641 = 21,533,203 multisets, 1 + 495 + 576,639 = 577,135 balanced, the two sides of the equivalence disagree on none, and 576,639 − 122,760 = 453,879 balanced pairs of records neither balanced alone. 4.3: 60 + 26,592 + 29,988,816 = 30,015,468 cases, no violation, equality in 60 + 23,904 + 22,449,552 = 22,473,516 (0 + 12,456 + 17,966,304 = 17,978,760 with a crossing dart), strict in 2,688 + 7,539,264 = 7,541,952, and the bound without the factor 2 fails in 12,840 + 20,984,976 = 20,997,816. The strict case stated, by hand: both records have socket charge 0, the two crossing darts carry the self-reverse socket ((λ, 3), (λ, 3)), so 0 < 4. All as printed |

No repair changed a section id, a Lean name or a target; `Suggested.lean` is byte-identical to the file of round 1.

## C07 — The opening of Layer 5 still describes a loom in the library's sentence

The first sentence of Layer 5 (line 454), "A loom (NoPatchRuleByDiagonalization §3.5) sums over multisets of labels that can be woven into some map", follows, with two words exchanged, the first item of the module comment of D/PhaseALoom.lean (OAI26lib, that file's extraction, lines 21–22); the longest run of shared consecutive words is four ("can be woven into"). It is the clause that round 1 marked in the Summary and that the repair rewrote there only. At a dozen words describing a definition it is not copying, so this does not block; it is also looser than the Summary now is, since a loom sums over the valid multisets, which must meet the checks as well as be weavable. The Summary's own wording serves: "A loom (NoPatchRuleByDiagonalization §3.5) adds one weighted term for each multiset of labels that meets its checks and labels some port map with its test holding at every vertex."

## N04 — One sentence of the module docstring of `Suggested.lean` lists two roadmaps without a conjunction

"The objects of NoPatchRuleByDiagonalization (…), of PlanarPricesInPositiveCharacteristic §2.2 (…) that these statements use are restated here" (lines 29–34) reads as if the second list qualified the first; "and of" would do. Wording only.

## Verified sound

Counts: 105 declarations of `Suggested.lean` read (99 definitions, 6 theorems with `sorry`; no `lemma`, no `set_option`, no `#eval` or `#check`, no definition with a `sorry` body); 37 numbered sections of the README read, with the Summary, the Conventions, the contracts and the Dependencies paragraphs; the library declarations behind the 52 file locators found again in the cached files of OAI26lib at commit 25d68c0 (315 names by a mechanical search of the 18 cited files of the folder Diagonal; the classes SparseGenus and HasMeso and the statement CompressionImpliesPhaseA, cited with their files, and no_patch with its three terms, by reading); 126 supplier citations of the needs lines checked (table below); 6 Mathlib declarations and 1 Tau Ceti declaration that the README names found at the pin in the files it names; 35 Checks evaluated, the three computed ones (4.1, 4.3, 5.2) by full enumeration.

Filed text: 11 sections compared (with the scope paragraph, the statuses, the conventions, the citations and the end goal); departures: none

- The comparison of round 1 stands, section by section (filed §§1–11, board issue 40917, against 1.1–11.1): every filed statement is carried, the more general forms (cubic budgets; every set of keys in 4.3; cross(κ)/2 + 1 in 5.2; every (M, a, K) in 5.3 and 5.4; the equality ℓ_h = 3L + 2 in 6.1) stand beside the filed ones, which each section names; every status is carried ("Proved in OAI26lib at …", outlines for the cost clauses of 9.3 and 10.1 only).
- The one change of this round that touches filed wording is the Check of filed §4: the filed text reports random samples, and the README now reports exhaustive enumerations of the same two statements. A Check's sample is not a filed statement; the statements tested, 4.1 and 4.3, are unchanged. The repair's report lists the change.
- The Summary carries the filed end goal in its own words, and the four roadmaps whose statements it names exist (TateShafarevichFiniteness on main, the other three as open pull requests).

The dependency check, run on the README against the merge order:

    depcheck: 103 roadmaps, 454 edges, 0 problem(s)

The check of the needs of the sections:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartV (#8014 at a594509)
    sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other points checked and found sound:

- **Headline theorems.** The Summary names four: phase A, graded arithmetic, the mesoscopic separator, the soup of a cut. All are statable at the pins and stated: `phaseA_of_compressionProperty` (11.1), `gradedArithmeticAt_of_isCubicBudget` and `gaClass` (1.3), `msClass_of_gaClass` (3.3), `Loom.value_soupOfCut` and `Loom.smallA_soupOfCut` (5.4(ii), (iii)). Phase A given (SR) alone (11.2) is one term from three of these and the module docstring says so. `gaClass` is two lines from the cubic form; it is the filed statement of §1(c) and the hypothesis of `msClass_of_gaClass`, so I do not call it padding. Every definition is used by one of the six theorems.
- **README and Lean agree on names.** All 105 declared names appear in code font in the README; every name in code font in the README is a declaration of the file, a Mathlib or Tau Ceti declaration or file (each found at the pin), or `Suggested.lean` and `sorry`.
- **Restated definitions.** Compared mechanically with the `Suggested.lean` files of NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartIII, NoPatchRuleByDiagonalizationPartIV and NoPatchRuleByDiagonalizationPartVIII at the heads named above: every declaration that restates an object of another roadmap has, there, a declaration of the same name with the same text, except `Kit` (no heat, as the README and the docstring say) and the constructors `Presentation.fin`, `Presentation.prod` and `Presentation.pi`, which carry proofs of injectivity. The namespace differs, so no fully qualified name is declared twice.
- **Ownership.** Searches of main and of the open roadmap pull requests for socket charges, cubic budgets, regular looms, the soup of a cut, the environment presentation, the loom of a bus and the three class names of the Lean file return no other owner. NoPatchRuleByDiagonalization §3.5 leaves the regularity of looms and their passage to soups to this part, and its §4.1 leaves (GA) and (MS) to it. The design of NoPatchRuleByDiagonalizationPartX on the board cites §§1.3, 3.3, 4.1 and 11.1 of this roadmap, which exist with those subjects.
- **Supplier additions and policy.** `additions.json` is empty; the pull request changes this folder only; no gap, no pull-request number, no process narrative, no machine path in the README or the Lean file; every section has a needs line and a locator.
- **Contracts against needs.** Each use-list of `## Exact supplier contracts` recomputed from the needs lines: NoPatchRuleByDiagonalization §1.3 (Layer 0, 3.2, 6.1), §1.4 (1.1, 1.2, 2.1, 4.2, 6.1, 8.1, 9.2, 9.3), §3.1 (6.1, 8.2), §3.3 (4.1, 4.3, 5.3, 5.4, 6.2, 7.1, 7.2), §3.4 (6.2, 6.4, 6.5, 7.1, 7.2, 8.1, 8.3, 9.1, 11.1), §3.5 (5.1, 5.3, 5.4, 6.3, 6.5, 9.2), §4.1 (1.1, 1.3, 3.2, 3.3, 5.3, 7.2, 7.3, 10.1); NoPatchRuleByDiagonalizationPartIV §§1.3–1.8 (1.2, 9.3, 10.1), §§2.1–2.3 (1.2, 2.1, 4.2, 6.1, 9.3, 10.1), §§3.3–3.5 (1.3, 9.3, 10.1), §§4.2 and 4.6 (4.2, 4.3, 5.4, 10.1); the others likewise. Every use the contracts name has a needs line, and every needs line is covered by a contract entry.

### The adversarial pass: statements of the README

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 (M1)–(M8) | T > 10^5000 | M2: 1 + 2·10^900·T ≤ 10^902·T; M3: 2 + 10^902·T ≤ 10^905·T; M4: 11·4096 = 45056, (45056·10^905 + 10^902)·T + 3 ≤ 10^950·T; M5: 10^24·2^170 ≈ 1.4966·10^75, 10^24·2^250 ≈ 1.809·10^99, 10^24·2^255 ≈ 5.79·10^100; M6: B(10^20) + 3 ≤ B(10^24); M7, M8: 10 + 10^902·T and 4096·10^905·T + 1 ≤ T² ≤ 2^T | hold | none |
| 0.2 (L1), (L2) | v, c, d at their bounds | L1: B(10^950)·N·L = N·B(10^950 + 10^6), left ≤ N·2^(1 + (peak + 10^20)·T), right N·B(peak + 5·10^899); L2: left ≤ 8·C·B(1) = N·2^(3 + (peak − 15·10^899 + 1)·T), and 3 ≤ (5·10^899 − 1)·T | hold | none |
| 0.3 (A1)–(A6) | A = B(z) | A1: 3L + 2 + B(peak + 10^6) ≤ 2·B(peak + 10^6); A2: 2L + 1 + N·B(peak + 10^6) ≤ N·B(peak + 10^10); A3: z + 1 ≤ peak + 10^20; A4: x + 2 ≤ 2x at x ≥ 2; A6: (3·B(10^1200))⁴ = 81·B(4·10^1200), B(50) + 10 ≤ 2·B(50) | hold; 7 inequalities | none |
| 0.4, 18 inequalities | every scale | S: 2D + 2^(B(1)) ≤ 3·2^(2L) ≤ 2^(2L+2), 2L + 2 ≤ B(10^9); F1: 2·B(200) + 4 ≤ B(201); C2: 7·B(2·10^6) against B(10^10); C6: (Q₉+2)²(R₁₀ + 3Q₉ + 6) + 3(Q₉+2) ≤ 4·B(1.2·10^10) against B(10^12); C10: 4·B(10^9 + 10^12) against B(10^20) | hold; 2 + 6 + 10 = 18 | none |
| 0.5, 11 inequalities | every scale | D1, D5: 6k_L + 6k° + 31 and 30k_L + 18k° + 119 ≤ 64·B(10^100) = 2^(6 + 10^100·T); D3, D4, D7 ≤ 2·B(10^6) | hold; 2 + 8 + 1 = 11; in all 8 + 2 + 7 + 18 + 11 = 46, of which 8 + 2 + 2 + 2 = 14 written | none |
| 1.1 growth of fuels | 4096^(3^n); 2^(3^n) | 4096·f ≤ f²; 3F + 1 ≤ 4096·F; f(0)^32 = 2^384 > 2^36 = f(1); 4096·2 = 8192 > 8 | holds at cubic budgets; Checks true | none |
| 1.2 rules | cubic budget, n′ = max(n, m) | ∧: 2f + 1; ∀: f(0)·(f + 1) ≤ f·f²; g = g′: f·(2f + 2) ≤ f³; pair: length f(n) + f(m) ≤ f(n′ + 1); family: length f(0)·f(n) ≤ f(n + 1) | each rule uses exponent at most 3 | none |
| 1.3 (GA) at cubic budgets | f = 4096; k = 0, 1, 2^(f(0)) | NoPatchRuleByDiagonalizationPartIV §3.3 at n = f + 1: (f + 3)(2f + 2) = 33,587,206; at n = 2f with a constant of cost 0: (2f + 2)(7f + 6) = 234,987,532; (f + 3)(2f + 3) = 33,591,305; (f + 2)(2f + 2) = 33,579,012; 1024·f² = 17,179,869,184 < f³ = 68,719,476,736; k = 0: empty set, constant indicator; k = 1: no digit | holds | none |
| 2.1 environment presentation | len c = 3 | port fast at 2 + 1 = 3; c × port at k + 4; four copies 4(k + 5); with c: 5k + 21 ≤ 5k + 24; length 3 + 4·5 = 23 ≤ cost; 2 + 3·1024 = 3074 | holds | none |
| 2.2 (i)–(xi) | each clause, by max and + 1 with the rules of 1.2 and the definitions of NoPatchRuleByDiagonalizationPartIII §§1.2, 2.1, 5.1, 7.1–7.3 | (i) 1; rows 3; headers ≤ 5; round labels 6; labels 8; (ii) 15, 16, 17; 17; 18; → 23; (iii) 18, 21, 25, 26; 16; 16; 28; (iv) 13, 14; (v) 13, 14; (vi) 13; 15, 16, 17, 18, 19; (vii) 20, 21, 24; (viii) 13, 14; 13, 14, 15; 16; 13; 17; 18; (ix) 19; 13, 15; 24; (x) 29, 24 → 31; (xi) 32, 33, 34; bounded sets 4, 1024, 3074 ≤ 4096 ≤ f(0) | all eleven grades hold as stated | none |
| 3.1–3.3 | a°, Q°, b°, K°, t°; n = 0, 1 | f°(0)^32 = B(32·10^24) = f°(1); the three hypotheses of NoPatchRuleByDiagonalizationPartIII §7.3 are M2–M4 with t° = 4096·b°; the four of 3.1 are M6, M7, M8, M5; inputs recognised at max(1, 8) + 1 = 9; 4096·log₂ 1025 ≈ 40965.77 | hold | none |
| 4.1 balance | all 21,533,203 multisets of at most two records over three keys | 577,135 balanced, 0 disagreements, 453,879 pairs unbalanced record by record; (a, b), (a, b), (b, a), (c, c): 2 − 1 = 1 at (a, b) | holds, both directions | none |
| 4.2 emission | k = 0, 1 | k = 0: no slot, yet χ = e_(a,b) − e_(b,a) ≠ 0; k ≥ 1: 8 slots ≤ 8k, amounts ±1, destinations at cost k | holds; k ≥ 1 needed | none |
| 4.3 sparsity across groups | all 30,015,468 cases on at most three vertices; the edge; the strict case | 0 violations; equality 22,473,516; strict 7,541,952; edge 4 ≤ 4 and 0 ≤ 0; strict case 0 < 4; without the factor 2: 20,997,816 failures | holds | none |
| 5.1 | the one-vertex loom accepting everything | 10 involutions of 4 darts, the labelling woven on each | Check true | none |
| 5.2 | all connected maps on at most 3 vertices, κ into 3 values | 10, 664, 119,232 connected among 10, 764, 140,152; 30 + 5,976 + 3,219,264 = 3,225,270 cases; 0 violations; equality 30 + 3,528 + 910,656 = 914,214; two isolated vertices: 2 values, cross 0 | holds; sharp | none |
| 5.3, 5.4(i) | receipts at one processor | (1, p, β): #marked(p, β) − [β = x(p)]; (0, p, β): its negative; both ≤ 0 iff equal; empty multiset: +1 at (0, p, x(p)) | exactly "each (p, x(p)) once" | none |
| 5.4(ii)–(iv) | regular loom; a stub; M too small for an injection | realisation forces each row to record its partner's colour and port, at a stub its own; neatness gives H = G, the scheme the letters; keys present ≤ c/2 + 1; money ≤ 2N; sockets ≤ 2c; a·c ≤ #V + K·N·L | hold | none |
| 6.1 | L = 0; the query without the pin | ℓ_h = L + 1 + (2L + 1); 2^(2L) < D + 1 ≤ 2^(2L+1) | holds | none |
| 6.3, 6.5 | g = 1, l = 0, i = 2; pin 3, cost 1 | total charge c − g·i − l ≤ 0 iff c + g·(−i) ≤ l; exponent −3 + 1 = −2, ω = 1/4 dyadic, 0 modulo 2 | signs agree with NoPatchRuleByDiagonalization §3.4 | none |
| 7.1–7.3 | a stub; a slot; slot k joined to slot k at n = 2 | a stub must be a non-slot dart with a self-reverse socket; a slot dart can only be a bridge; contents [k = 0] give 1 = 0 against a wiring | hold | none |
| 8.1–8.3 | k = N·B(z), l = 2, n = N·B(z)·B(1) | slab theorem at b = A, k = B(10^1200), w = B(50); N·A ≤ N·B(z); k + l ≤ n is (A4); err(2) = 1/4 | hold | none |
| 9.1–10.1 | t = 100; len c ≤ k_L | 2^(B(200)) records; |exponent| ≤ D + 2^(B(1)) ≤ 2^(2L+1); rows 5(k_L + k° + 1) + 24 + (k_L + k° + 1) + 1 = 6k_L + 6k° + 31; charges (2k_L + 2) + k_L + 8 = 3k_L + 10; 2^(len c) ≤ 2^(k_L) = M° | hold | none |
| 11.1, 11.2 | p = 10^1300, z = peak + 10^10, t = 100 | as in OAI26lib, D/PhaseA.lean (final: compress p z 100); 11.2 from three terms, lines 28, 29 and 34 of no_patch | hold | none |

### The adversarial pass: declarations of Suggested.lean

One namespace, `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIX`, with `open Classical`. Section variables: `(s : Scale)` in `Scale`; `{X : Type*}` in the bit language; `{Y Z : Type*} (P : Presentation Y)`; `{V : Type*} (G : PortMap V)`; `{s : Scale} (S : Soup s)`; `(F : Host s)`; `{R κ V : Type*}` for sockets; `{b : ℕ} {Δ : Type} (U : Kit b Δ)`; `(Γ : CostGate Δ)`; `(S : Slab b)`; `{s : Scale} (ℒ : Loom s)`. Instances in scope are the `Fintype` fields of the structures, made instances by `attribute [instance]`. I compared the recorded elaborated type of each declaration with its README statement: none lacks a binder its statement needs (`Loom.socketCharge` and `Loom.ticket` rightly do not take `ℒ`).

| declaration | context | values computed | result |
| --- | --- | --- | --- |
| `Reading`, `Reading.weight`, `Reading.modulus`, `Reading.Near`, `err` | Conventions: readings | ω(−1) = 1/2 dyadic, 0 modulo 2; μ = 2 in both; err(2) = 1/4; 1 is 1-near 0 and not ε-near for ε < 1 | sound |
| `Scale`, `Scale.B`, `Scale.L`, `Scale.N`, `Scale.n`, `Scale.D`, `Scale.Processor`, `Scale.Input`, `Scale.neighbour`, `Scale.Cables`, `Scale.inputBits` | `(s : Scale)` | T > f ≥ 10^5000; D = 2^(2L); the neighbour across j twice is p | sound |
| `Scale.IsWiring` | `(s : Scale)` | `k.rev` = n − 1 − k; n = 2: c_p(j, 0) = c_ν(j, 1) | sound |
| `Scale.argumentBits` | `(s : Scale)` | `Nat.clog 2 (D + 1)` = 2L + 1; L + 1 + (2L + 1) + L·n bits, the arity of 6.1 | sound |
| `Derivable`, `IntDerivable` | `{X : Type*}` | width max 4 w, so 4 at w = 0; constants and bits of A at cost 0; a constant function has constant digits | sound |
| `Presentation`, `Presentation.bitSet`, `Presentation.Fast`, `Presentation.Easy`, `Presentation.Emits` | `(P : Presentation Y)` | Fast asks length ≤ k; Emits asks at most k slots, so only 0 at k = 0 (Check of 4.2) | sound |
| `Presentation.fin`, `Presentation.prod`, `Presentation.pi`, `Presentation.env` | real bodies | k = 1: 0 digits; k = 5: 3; lengths add; env: len + 4(len + 2), 23 at len 3 | sound |
| `PortMap`, `PortMap.Connected`, `PortMap.IsFlow`, `wedge`, `area`, `totalArea`, `IsRootMark`, `PortMap.IsDisk`, `PortMap.IsPanel`, `PortMap.LimitedBy`, `PortMap.IsConnectedPartition` | `(G : PortMap V)` | the empty map is connected; 10 port maps on one vertex | sound |
| `PortMap.SparseUpTo`, `PortMap.IsCut`, `PortMap.env`, `PortMap.Passes` | `(G : PortMap V)` | 200(#s + k) arcs; cross counts both darts of a crossing edge, so it is even; env at a stub records the own label and port | sound |
| `SeparatorScheme`, `SparseMinorClass` | — | `unique` and `cut` over every finite `V : Type` with injective names; M = 0 forces V empty | sound |
| `Soup`, `Soup.exponentSum`, `Soup.Valid`, `Soup.value`, `Soup.groupSparsity` | `(S : Soup s)` | threshold `false` ↦ 0; group sparsity counts rows' charges only, not the processors' | sound |
| `Soup.SmallA`, `Soup.Fast`, `Soup.FastA` | `(S : Soup s)` | N·B(10^1000 + 10^20), N·B(10^1000 − 10^900), B(10^950); width B(1000), cost B(10^200) | as ArithmeticTensorPricesPartII §8.1 |
| `Host`, `Host.pinCount`, `Host.value`, `Host.Fast`, `PhaseA` | `(F : Host s)` | ∃ T₀ ∀ s ∀ F ∃ A ∀ x, 1/4-near: the quantifiers of OAI26lib, D/Final.lean (PhaseA) | sound |
| `sockets`, `Balanced`, `PortMap.Realises`, `Assembles`, `IsConfiguration` | `{R κ V : Type*}` | balanced iff every socket occurs as often as its reverse; a stub carries a self-reverse socket | sound |
| `LocalRule`, `LocalRule.Small`, `Slab`, `Slab.value`, `Slab.Within` | — | weights in {−1, 0, 1} | sound |
| `Kit`, `Kit.Assembles`, `Kit.IsConfig`, `Kit.cost`, `Kit.weightOf` | `(U : Kit b Δ)` | no heat; the assembly condition is asked by `HasCompression` | sound |
| `CostGate`, `CostGate.Accepts`, `CostGate.coeff`, `bundleValue` | `(Γ : CostGate Δ)` | g = 1, l = 0, j = −2: accepts iff c ≤ 2; ω(−2 + 1) = 1/2 dyadic | sound |
| `HasCompression`, `CompressionProperty` | — | records and keys ≤ 2^(B(t + 100)), 2^(B(200)) at t = 100; j ≤ 0; err(N·B(z)·B(1)); t ≥ 100, b ≥ 1 | as NoPatchRuleByDiagonalization §3.4 |
| `IsBudget`, `IsCubicBudget` | Layer 1 | 4096^(3^n) cubic and not a budget; B(10^24·32^n) a budget | sound |
| `IsAmount`, `GradedArithmeticAt`, `GAClass` | Layer 1 | the four clauses against the seven fields of class Numeric: fin, val, add, scale, lt, le, eq; situations `X : Type` as there | sound |
| `gradedArithmeticAt_of_isCubicBudget` | theorem | costs at f = 4096 as in the row of 1.3, each < f³; clause (1): 3(f(0) + 3) ≤ 4096·f(0) ≤ f(1) | true as typed |
| `gaClass` | theorem | f³ ≤ f^32 for f ≥ 1 | true as typed |
| `MSClass` | Layer 3 | 2^(B(10^20)), B(2·10^900), B(10^950), B(1000), B(10^100); test read from `((fin M).prod c).env.bitSet` | sound |
| `msClass_of_gaClass` | theorem | (M1)–(M8) and grade 34 as above | true as typed |
| `Loom`, `Loom.Weavable`, `Loom.exponentSum`, `Loom.Valid`, `Loom.value` | `(ℒ : Loom s)` | the empty multiset is weavable and valid at no input (N ≥ 1 marks) | as NoPatchRuleByDiagonalization §3.5 |
| `Loom.Neat`, `Loom.Regular` | `(ℒ : Loom s)` | five clauses of 5.1; `V : Type`, the universe of `SeparatorScheme.unique` | sound |
| `Loom.Receipt`, `Loom.ticket`, `Loom.money`, `Loom.socketCharge`, `Loom.IsGoodRow` | `(ℒ : Loom s)` where used | ticket: y at (true, p, β), −y at (false, p, β); sockets (a, b), (a, b), (b, a), (c, c): 1 at (a, b), −1 at (b, a), 0 at (c, c) | sound |
| `Loom.soupOfCut` | real body | receipts: 2 − 1 = 1 > 0 with two marks; 0 + 1 > 0 for the empty multiset; thresholds 0; cap N·B(10^1000 + 10^20) | sound |
| `Loom.value_soupOfCut` | theorem | the bijection of 5.4(ii) on the Lean definitions; a sum over a bijection with equal terms, finite or not | true as typed |
| `Loom.smallA_soupOfCut` | theorem | (L1), (L2); a = B(2·10^900) > 0; `hΔ`, `S`, `ν`, `hν`, `hℒ` in the type | true as typed |
| `phaseA_of_compressionProperty` | theorem | hypotheses (SR), (MS), CP_φ; the 46 inequalities above | as 11.1 |

### Supplier citations

Every roadmap cited is an open pull request earlier in the merge order; the heads are those of the section check above, the same commits as in round 1. I opened every section listed again in this round.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 0.1 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials below h = 10^5000 at a scale, (b) |
| 0.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 0.2 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials below h = 10^5000 at a scale, (b) |
| 0.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 0.3 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials below h = 10^5000 at a scale, (b) |
| 0.4 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 0.4 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials below h = 10^5000 at a scale, (b) |
| 0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials below h = 10^5000 at a scale, (b) |
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions with at most k slots |
| 1.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets; (SR), (GA), (MS) as named statements, (GA) and (MS) assigned to this part |
| 1.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | one gate; ¬ at k + 1; ∧, ∨, → at k + l + 1; selector at k + l + m + 1 |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | ∀, ∃ at #I·(k + 1) |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | (a) g = g′ at len c·(k + l + 2), g = y₀ at len c·(k + 2); (b) one gate when len c ≤ r |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product at k + l + 1, family at #I·(k + 1), short presentation at len c + 1 |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | identity easy at cost 0; easiness into products and families by components |
| 1.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions with at most k slots |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | natural-valued: sum (n + 2)(k + l + 2), product (n + 2)(k + l + 3(n + 2)), < (n + 3)(k + l + 3), ≤ one more, = (n + 2)(k + l + 2) |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | [m] fast at 3(⌈log₂ m⌉ + 3); a map into [m] is easy at k iff its value costs k |
| 1.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets; (SR), (GA), (MS) as named statements, (GA) and (MS) assigned to this part |
| 1.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | presentations by juxtaposition, through an injection, of finite sets |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product at k + l + 1, family at #I·(k + 1), short presentation at len c + 1 |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | identity easy at cost 0; easiness into products and families by components |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions with at most k slots |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §1.2 | yes | yes | parent labels in [M] × [4]; the parent test, three clauses |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §2.2 | yes | yes | sum scheme for (M, B) on rows for (M, MB, MB + 1) |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §7.1 | yes | yes | headers in [M] × [M + 1] × [4M + 1] × [M]^1024, load Q·deg + vol, 3074 statistics, counts, weights, the check |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §7.2 | yes | yes | round labels, the round test, the merge key |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | labels for (M, t), test for Q, key κ_t; scheme for (M, a, K) when 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)(4Q + 1) ≤ K, t = 4096b |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §1.2 | yes | yes | parent labels in [M] × [4]; the parent test, three clauses |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §2.1 | yes | yes | rows (λ, σ, τ), "sends here", read_i, the sum check |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §2.2 | yes | yes | sum scheme for (M, B) on rows for (M, MB, MB + 1) |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §5.1 | yes | yes | Hit_C(i, k, d, x, β, μ): x = i if d = 0, C·β ≤ k·d < C·(β + μ) otherwise |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §6.1 | yes | yes | masked environments |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §6.2 | yes | yes | systems in block totals and their test |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §7.1 | yes | yes | headers in [M] × [M + 1] × [4M + 1] × [M]^1024, load Q·deg + vol, 3074 statistics, counts, weights, the check |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §7.2 | yes | yes | round labels, the round test, the merge key |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | labels for (M, t), test for Q, key κ_t; scheme for (M, a, K) when 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)(4Q + 1) ≤ K, t = 4096b |
| 3.1 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | labels for (M, t), test for Q, key κ_t; scheme for (M, a, K) when 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)(4Q + 1) ≤ K, t = 4096b |
| 3.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 3.2 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets; (SR), (GA), (MS) as named statements, (GA) and (MS) assigned to this part |
| 3.3 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | labels for (M, t), test for Q, key κ_t; scheme for (M, a, K) when 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)(4Q + 1) ≤ K, t = 4096b |
| 3.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets; (SR), (GA), (MS) as named statements, (GA) and (MS) assigned to this part |
| 3.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits with the assembly condition; heat forgotten |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | identity easy at cost 0; easiness into products and families by components |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes | single entry at cost k ≥ 1; dense emission for #C ≤ k; sums at k + k′ |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions with at most k slots |
| 4.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits with the assembly condition; heat forgotten |
| 4.3 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | loads subadditive (stated for finite coordinate sets; 4.3 adds Mathlib for the general case) |
| 4.3 | NoPatchRuleByDiagonalizationPartVIII §0.1 | yes | yes | a map realises environment sockets iff each is the environment of the labelling by centres; every labelling realises its own |
| 5.1 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, woven, weavable, valid, values; regularity left to this part |
| 5.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 5.2 | NoPatchRuleByDiagonalization Layer 2 | yes | yes | opening text of the layer: port maps, stubs, connectedness, induced maps, partitions into connected blocks |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 5.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts of shrink a and block size K for names; K = 0 allowed |
| 5.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits with the assembly condition; heat forgotten |
| 5.3 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, woven, weavable, valid, values; regularity left to this part |
| 5.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets; (SR), (GA), (MS) as named statements, (GA) and (MS) assigned to this part |
| 5.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, validity, group sparsity, types A and B; hosts, fast hosts; input (d) |
| 5.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 5.4 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts of shrink a and block size K for names; K = 0 allowed |
| 5.4 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits with the assembly condition; heat forgotten |
| 5.4 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, woven, weavable, valid, values; regularity left to this part |
| 5.4 | NoPatchRuleByDiagonalizationPartVIII §0.1 | yes | yes | a map realises environment sockets iff each is the environment of the labelling by centres; every labelling realises its own |
| 5.4 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M1)–(M5) on multisets of values, (M3) the lift along p |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, validity, group sparsity, types A and B; hosts, fast hosts; input (d) |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | loads subadditive (stated for finite coordinate sets; 4.3 adds Mathlib for the general case) |
| 6.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 6.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions with at most k slots |
| 6.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | values of soups and hosts, pin counts over the wirings |
| 6.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | presentations by juxtaposition, through an injection, of finite sets |
| 6.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits with the assembly condition; heat forgotten |
| 6.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates c(δ) + g(δ)·j ≤ l(δ), bundle values, slabs, compressions, CP_φ (t ≥ 100) |
| 6.3 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, woven, weavable, valid, values; regularity left to this part |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates c(δ) + g(δ)·j ≤ l(δ), bundle values, slabs, compressions, CP_φ (t ≥ 100) |
| 6.5 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates c(δ) + g(δ)·j ≤ l(δ), bundle values, slabs, compressions, CP_φ (t ≥ 100) |
| 6.5 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, woven, weavable, valid, values; regularity left to this part |
| 6.5 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M1)–(M5) on multisets of values, (M3) the lift along p |
| 6.5 | NoPatchRuleByDiagonalizationPartVII §1.3 | yes | yes | a nonzero balanced multiset with at most one root is a configuration at exactly one x |
| 7.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits with the assembly condition; heat forgotten |
| 7.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates c(δ) + g(δ)·j ≤ l(δ), bundle values, slabs, compressions, CP_φ (t ≥ 100) |
| 7.1 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | cable assembly (p, i, j) ↦ (ν(p, i), i, n − 1 − j); (a) constancy, (b) connected for n ≥ 1, (c) limited by 2^L·L |
| 7.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 7.1 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M1)–(M5) on multisets of values, (M3) the lift along p |
| 7.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits with the assembly condition; heat forgotten |
| 7.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates c(δ) + g(δ)·j ≤ l(δ), bundle values, slabs, compressions, CP_φ (t ≥ 100) |
| 7.2 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets; (SR), (GA), (MS) as named statements, (GA) and (MS) assigned to this part |
| 7.2 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | cable assembly (p, i, j) ↦ (ν(p, i), i, n − 1 − j); (a) constancy, (b) connected for n ≥ 1, (c) limited by 2^L·L |
| 7.2 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M1)–(M5) on multisets of values, (M3) the lift along p |
| 7.2 | NoPatchRuleByDiagonalizationPartVII §1.1 | yes | yes | realisations of a configuration are panels with distinct sockets; no repeated record |
| 7.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets; (SR), (GA), (MS) as named statements, (GA) and (MS) assigned to this part |
| 8.1 | NoPatchRuleByDiagonalizationPartIV §6.4 | yes | yes | slab within size (b + k + 6)⁴ and width w + 10 with value Σ_(λ(a) = x) γ(a), |γ| ≤ 1 |
| 8.1 | NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | pins fast at B(10^8), headers at B(10^9), cables at B(peak + 10^8), arguments at B(peak + 10^9) |
| 8.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, validity, group sparsity, types A and B; hosts, fast hosts; input (d) |
| 8.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions with at most k slots |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates c(δ) + g(δ)·j ≤ l(δ), bundle values, slabs, compressions, CP_φ (t ≥ 100) |
| 8.2 | NoPatchRuleByDiagonalization §3.1 | yes | yes | values of soups and hosts, pin counts over the wirings |
| 8.3 | NoPatchRuleByDiagonalization §1.2 | yes | yes | nearness; (b)(ii): at most 2^k terms each err(n)-near, k + l ≤ n, give err(l) |
| 8.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates c(δ) + g(δ)·j ≤ l(δ), bundle values, slabs, compressions, CP_φ (t ≥ 100) |
| 9.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates c(δ) + g(δ)·j ≤ l(δ), bundle values, slabs, compressions, CP_φ (t ≥ 100) |
| 9.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions with at most k slots |
| 9.2 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, woven, weavable, valid, values; regularity left to this part |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | one gate; ¬ at k + 1; ∧, ∨, → at k + l + 1; selector at k + l + m + 1 |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | ∀, ∃ at #I·(k + 1) |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | (a) g = g′ at len c·(k + l + 2), g = y₀ at len c·(k + 2); (b) one gate when len c ≤ r |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product at k + l + 1, family at #I·(k + 1), short presentation at len c + 1 |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | natural-valued: sum (n + 2)(k + l + 2), product (n + 2)(k + l + 3(n + 2)), < (n + 3)(k + l + 3), ≤ one more, = (n + 2)(k + l + 2) |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | [m] fast at 3(⌈log₂ m⌉ + 3); a map into [m] is easy at k iff its value costs k |
| 9.3 | NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | pins fast at B(10^8), headers at B(10^9), cables at B(peak + 10^8), arguments at B(peak + 10^9) |
| 9.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions with at most k slots |
| 10.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets; (SR), (GA), (MS) as named statements, (GA) and (MS) assigned to this part |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §1.5 | yes | yes | composition with an easy map at len c·l + k |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product at k + l + 1, family at #I·(k + 1), short presentation at len c + 1 |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | identity easy at cost 0; easiness into products and families by components |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | [m] fast at 3(⌈log₂ m⌉ + 3); a map into [m] is easy at k iff its value costs k |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | the number ν of a code; ν∘g easy at k iff g is, for m ≥ 2^(len c) |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes | single entry at cost k ≥ 1; dense emission for #C ≤ k; sums at k + k′ |
| 10.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, validity, group sparsity, types A and B; hosts, fast hosts; input (d) |
| 11.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates c(δ) + g(δ)·j ≤ l(δ), bundle values, slabs, compressions, CP_φ (t ≥ 100) |
| 11.1 | NoPatchRuleByDiagonalization §4.2 | yes | yes | PA_φ: T₀, fast host, soup small and fast of type A, 1/4-near |
| 11.1 | NoPatchRuleByDiagonalization §4.3 | yes | yes | (I3_φ): given (SR) and (MS), CP_φ implies PA_φ; relations (a)–(b) |

The contracts also name NoPatchRuleByDiagonalizationPartII §4.3 (the route of (SR)), PlanarPricesInPositiveCharacteristic §2.4 (the input (d_m)) and NoPatchRuleByDiagonalization §§1.1 and 5.2, outside the needs lines; each exists and states what the README says of it.

## Not verifiable

- That the library's terms are closed ("Proved in OAI26lib at …"): the files were read as text at commit 25d68c0 in the worker's copies; nothing was built.
- The cost clauses of 9.3 and 10.1 are outlines by their filed status. I recomputed the cost formulas they state from the rules of NoPatchRuleByDiagonalizationPartIV and checked the 29 inequalities that close them; that the library's proofs meet exactly these goals rests on the filed status.
- That `Suggested.lean` elaborates: no Lean was run in this pass. The file is unchanged since round 1, whose repair reports an elaboration with six `sorry` warnings and no error.
- "The same statement at the default instance of the reading, which is dyadic" (locator line of 11.1): I read CompressionImpliesPhaseA.assemblyStep in D/PhaseA.lean but did not open the file that fixes the default instance.

## Questions for the author

- none

## Source issues

- none

## For the human reviewers

- Licence: `packages/NoPatchRuleByDiagonalizationPartIX/sources.toml` records OAI26lib with `licence_class = "author-page"`, while its `version_note` and the README's References say Apache-2.0; the filed text says the licence's copyright placeholder is not filled in.
- Licence: `Loom`, `Loom.Weavable`, `Loom.Valid`, `Loom.Neat`, `Loom.Regular`, `Loom.Receipt`, `Loom.ticket`, `Loom.money` and `Loom.socketCharge` of `Suggested.lean` share names and statement shape with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PhaseALoom.lean and SocketCharge.lean.
- Not tested: the manifest's hash covers D/PhaseA.lean only; the other cited files were read in the worker's copies at the same commit, recorded under other roadmaps' manifests.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9c439ea24b7f2c0ccee1125494946ed8a3669bf0", "job": "RT-NoPatchRuleByDiagonalizationPartIX~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
