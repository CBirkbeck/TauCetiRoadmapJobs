<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44089#issuecomment-8009684091 -->
Red team round 1 pass a (claude) of 75c88c2

Verdict: accepted

**Source independence:** 7 passages compared with 1 source, none shared beyond a run of five words (C06); largest share OAI26lib, 52 of 52 file locators; contents compared with the file list of OAI26lib's folder Diagonal: independent. Layers 1–7, 9 and 10 each draw mainly on one or two files, but Layer 0 gathers goals of five files, D/PhaseA.lean is split between Layers 8, 9 and 11, 2.1 and 5.2 come from other files, and the order is forced by the needs lines (2.2 needs 1.2; 3.1 needs 2.2; 5.3 needs 4.1; 6.4 needs 5.1; 7.1 needs 6.4; 8.3 needs 7.3; 9.1 needs 8.3; 10.1 needs 9.2 and 5.4; 11.1 needs 10.1).

**Research link:** Phase A, (GA) and (MS) are inputs of the formal proof that the patch rule fails in the OpenAI Math Release library (OpenAI, 2026), which its statements on divisor classes of surfaces over finite fields and on Ш and rank for abelian varieties over function fields use; rests on the README's Summary and on OAI26lib's NoPatch.lean, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), which carries all four headline targets (D/PhaseA.lean, SeparatorNumeric.lean, SeparatorMeso.lean, PhaseALoom.lean, read). Field: mathematics (combinatorics of maps, circuit size). No author of a source matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; six small corrections and three format notes, none blocking. Every stated result that I could test holds: the 46 budget inequalities of Layer 0, the ledger of grades of 2.2, the cubic-budget forms of Layer 1, the bijection and the bounds of 5.4, and the six theorems of `Suggested.lean` as typed. All 125 supplier citations of the `*Needs:*` lines resolve at the suppliers' current heads and state what is used, and all 316 library declarations that the README names exist in the files it names.

## C01 — The route of 1.2 cites sections of NoPatchRuleByDiagonalizationPartIV by bare numbers that read as this roadmap's own

A reader of 1.2 who meets "(1.3(ii))", "(1.4)", "(1.3(iv))", "(1.8(a))", "(2.2)" and "(2.3)" in its Route (line 211) takes them for sections of this README: 1.3 here is the class (GA), 2.2 here is the grades of the separator tests, and 1.4, 1.8 and 2.3 do not exist here. Only the first carries "there". They are NoPatchRuleByDiagonalizationPartIV §§1.3(ii), 1.4, 1.3(iv), 1.8(a), 2.2 and 2.3, which I opened: each states the cost quoted (¬ at k + 1; ∀ and ∃ at #I·(k + 1); the selector at k + l + m + 1; g = g′ at len c·(k + l + 2); products at k + l + 1 and families at #I·(k + 1); pairs component by component). Write each with the roadmap's name and a sign, as the routes of 1.3, 2.1 and 9.3 already do.

## C02 — The Check "An edge" of 4.3 uses NoPatchRuleByDiagonalizationPartVIII §0.1, which the section's needs do not list

The Check (line 441) takes its records from the environment sockets of NoPatchRuleByDiagonalizationPartVIII §0.1, and the second Check (line 442) does too, while the `*Needs:*` line of 4.3 (line 433) and the Dependencies paragraph of Layer 4 (line 450) name only 4.1, NoPatchRuleByDiagonalization §3.3, NoPatchRuleByDiagonalizationPartIV §4.6 and Mathlib. The cited section exists and defines those sockets, and that roadmap is earlier in the merge order, so no direction is at stake; a reader who builds the layer from its needs lines does not learn that its Checks rest on that section. Add "NoPatchRuleByDiagonalizationPartVIII §0.1 (for the Checks only)" to both lines.

## C03 — Two entries of the supplier contracts name uses that no section has

The contract for NoPatchRuleByDiagonalizationPartII §5.1 (line 933) lists 6.1 among the sections that use it, but 6.1 uses no cable assembly: its needs (line 557) are NoPatchRuleByDiagonalization §§1.3, 1.4 and 3.1 and NoPatchRuleByDiagonalizationPartIV §2.1, and its statement is about headers and queries only. The contract for NoPatchRuleByDiagonalizationPartIV (line 944) lists §4.1, which no `*Needs:*` line cites since the Check of 4.2 was re-pointed to NoPatchRuleByDiagonalization §1.4; the uses it names (Layer 4, 5.4, 10.1) cite §§4.2 and 4.6 only. Drop "6.1" from the first, and "4.1" from the second (or say which section uses it).

## C04 — "(GA) at a budget is the class Graded.Numeric there" misdescribes the library's class

The last sentence of the locator line of 1.1 (line 182) says that the notion this section defines, (GA) at one budget (w, f), is the library's class. The class has no budget parameter: each of its seven fields quantifies over every budget or every source (OAI26lib, D/SeparatorGraded.lean, class Numeric), so it is the class (GA), "(GA) holds at every budget", and the notion at one budget is this roadmap's own. The line of 1.3 (line 219) has it right. Write "the class (GA) is the class Graded.Numeric there; the notion at one budget is defined here".

## C05 — "Tau Ceti has no derivations" is true only of derivations of bits

The Tau Ceti contract (line 917) says that Tau Ceti has no derivations. The pinned Tau Ceti has `TauCeti.Propositional.Derivable` (`TauCeti/Logic/Propositional/Resolution.lean`): resolution derivations of clauses, another notion. A reader who searches the library for the name finds it and cannot tell whether it was overlooked. Say "no derivations of bits by Boolean gates (NoPatchRuleByDiagonalization §1.4)". The rest of the sentence holds at the pin: I found no presentations, soups, looms or port maps there.

## C06 — One clause of the Summary tracks the library's own description of a loom

The Summary's "a sum over multisets of labels that weave into a map passing tests of radius one" (line 5) follows, with words exchanged, the first item of the module comment of D/PhaseALoom.lean (OAI26lib, that file's extraction, line 21); the longest run of shared consecutive words is five. It is one clause of sixteen words describing a definition, so I do not grade it as copying, but it is the one place where the README's prose is not plainly its own. In the roadmap's own terms: "a format whose value is a sum over the multisets of labels that some labelling, woven on some port map, realises".

## N01 — 7.3 cites D/DiskSpec.lean, which the References entry and the manifest's locator do not list

The file is cited once (line 685, for the class SparseGenus, which is there). Add DiskSpec to the list of files in the References entry and in the locator of `sources.toml`.

## N02 — The API of 1.1 points forward to 1.2

"What holds at grade n holds at every higher grade (the first rule of 1.2)" (line 180) is a target of 1.2 restated in 1.1, whose needs do not list 1.2. Either drop the item from 1.1 or state it there and cite it from 1.2.

## N03 — A suggested Check for 4.1 and 4.3

The two computed Checks of 4.1 and 4.3 (lines 405 and 442) do not say how the samples were drawn, so their counts (3,820 balanced among 5,000; 1,280 equalities) cannot be reproduced. One clause on the sampling would make them checkable.

## Verified sound

Counts: 105 declarations of `Suggested.lean` read (99 definitions, 6 theorems with `sorry`; no `lemma`, no `set_option`, no sorry'd definition); 37 numbered sections of the README read, with the Conventions, the contracts and the Dependencies paragraphs; 316 library declarations named in 52 file citations checked in the cached files of OAI26lib, all found; 125 supplier citations of `*Needs:*` lines checked at the suppliers' heads; 6 Mathlib declarations and the 6 imported modules checked at the pin; 35 Checks read and evaluated, of which the exhaustive Check of 5.2 was recomputed in full and the two random Checks of 4.1 and 4.3 were tested on fresh samples (their printed counts are under Not verifiable).

Filed text: 11 sections compared (with the scope paragraph, the statuses, the conventions, the citations and the end goal); departures: none.

- Filed §§1–3 are carried in 1.1–3.3 with the cubic-budget forms added beside them and the filed forms kept ("for j ≤ 32 when (w, f) is a budget", "at every budget", "the class (GA) holds"). Filed §4(c) and §5(b), (c) are carried with the more general forms (every set of keys; cross(κ)/2 + 1; every separator scheme) and the filed case named in the same section. Filed §6(a) has ℓ_h ≤ 3L + 2; 6.1 states the equality and keeps the filed bound in its locator line; the equality holds (`Nat.clog 2 (2^(2L) + 1)` = 2L + 1, also at L = 0). The citation of PlanarPricesInPositiveCharacteristic §1(b)(d_m) in filed §11, board issue 40917, is a slip for §2.4 (d_m), which is where that roadmap states it; the package's own report lists it.
- Statuses: every section that the filed text gives as proved in the library has a "Proved in OAI26lib at …" line; the outlines are the cost clauses of 9.3 and 10.1, as filed; 11.2, which is added, says "Written here".

The dependency check, run on the package's README against the merge order:

    depcheck: 102 roadmaps, 448 edges, 0 problem(s)

The check of the needs of the sections:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartV (#8014 at a594509)
    sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other points checked and found sound:

- **Headline theorems.** The README names four: phase A, graded arithmetic, the mesoscopic separator, the soup of a cut. All are statable and stated: `phaseA_of_compressionProperty` (11.1), `gradedArithmeticAt_of_isCubicBudget` and `gaClass` (1.3), `msClass_of_gaClass` (3.3), `Loom.value_soupOfCut` and `Loom.smallA_soupOfCut` (5.4(ii), (iii)). The form of phase A given (SR) alone (11.2) is one term from three of these and is named in the module docstring as stated in the README only. `gaClass` is a short consequence of the cubic form; it is the filed statement and the hypothesis of `msClass_of_gaClass`, so I leave it. Each of the 99 definitions is used, directly or through another, by one of the six theorems.
- **Restated definitions.** 49 definitions have the text of the declaration of the same name in the `Suggested.lean` of NoPatchRuleByDiagonalization, and 25 more that of NoPatchRuleByDiagonalizationPartVIII (compared mechanically, docstrings removed). Of the copies that differ in other parts I opened four: `SeparatorScheme`, `PortMap.SparseUpTo` and `PortMap.IsConnectedPartition` in NoPatchRuleByDiagonalizationPartIII and `Slab` in NoPatchRuleByDiagonalizationPartIV differ in binder and field names only (`valid` for `unique`, `isPanel` for `panel`). No declaration has the fully qualified name of a declaration of another roadmap.
- **Ownership.** No roadmap on main or open, and no other package of the board, states socket charges, the environment presentation, cubic budgets, regular looms or the soup of a cut; the design of NoPatchRuleByDiagonalizationPartX on the board cites 4.1 for socket charges over any set of keys, which 4.1 states.
- **Supplier additions.** None; the package changes nothing outside its folder, and the README has no gap.
- **The library against the README, by object.** Definitions compared with the library's: budgets, Recognize, Access, Query, Amount and the class Numeric (1.1); the environment presentation and its cost 5k + 24 (2.1; the rules give 5k + 21); the mesoscopic constants and MesoScheme (3.3); pulse and socketCharge (4.1); Loom, Checks, Valid, Neat, Regular, good rows, tickets, money and the soup (5.1, 5.3); headers, arity, ask, Call, query, Bus, bonus, offset = −g(δ)·i − l(δ), Preamble, Slot, Fits, Internal, Bridge (slot k to slot n − 1 − k), Linked, the loom, Deal, Bounded, Correct (6.1–6.4); Small (9.1); Loom.Fast (9.2). All agree.

### The adversarial pass: statements of the README

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 (M1)–(M8) | every scale, T > 10^5000 | M2: 1 + 2·10^900·T ≤ 10^902·T; M3: 2 + 10^902·T ≤ 10^905·T; M4: (45056·10^905 + 10^902)·T + 3 ≤ 10^950·T, ratio 2.2195·10^40; M5: 10^24·2^170 = 1.4966·10^75 ≤ 10^100, 10^24·2^250 = 1.809·10^99, 10^24·2^255 = 5.79·10^100; M6: B(10^20) + 3 ≤ B(10^24); M7, M8: 10 + 10^902·T and 4096·10^905·T + 1 ≤ T² ≤ 2^T | hold; the eight goals are those of the library's `meso` and `budget` | none |
| 0.2 (L1), (L2) | v, c, d at their bounds | L1: left ≤ N·2^(1 + (peak + 10^20)·T), right N·B(peak + 5·10^899); L2: left ≤ 8·C·B(1) = N·2^(3 + (peak − 15·10^899 + 1)·T) ≤ N·B(peak − 10^900) as 3 ≤ (5·10^899 − 1)·T | hold; the two goals of `sparse_result` have these forms | none |
| 0.3 (A1)–(A6) | every scale; A at B(z) | A1: 3L + 2 + L·n ≤ 2·B(peak + 10^6); A2: 2L + 1 + N·B(peak + 10^6) ≤ N·B(peak + 10^10); A4: x + 2 ≤ 2x for x ≥ 2; A6: (3·B(10^1200))⁴ = 81·B(4·10^1200) ≤ B(10^1300), B(50) + 10 ≤ 2·B(50) | hold; seven goals in D/PhaseA.lean, counted | none |
| 0.4, 18 inequalities | every scale | each cost recomputed from the rules of NoPatchRuleByDiagonalizationPartIV applied in D/PhaseALoomHost.lean: preamble 5·ℓ_h (C1); link 6L + 6 + L·(7L + 6) + 1 = 7L² + 12L + 7 (C2); test Q₉ + 4(R₁₀ + 1) + 1 (C3); anchor 1 + 2L + 1 (C4); negation 3(Q₉ + 2) (C5); offset (Q₉ + 2)((Q₉ + 2)(R₁₀ + 3(Q₉ + 2)) + 3) (C6); presentation Q₉ + B(200) + 2 (C7); exponent (Q₉ + 2)(Q₉ + R₁₀ + 4) (C9); charge (Q₉ + 2)(Q₉ + Z₁₂ + 4) (C10); 2D + 2^(B(1)) ≤ 3·2^(2L) ≤ 2^(2L + 2) | hold; 18 goals in the file, counted; least room B(800) | none |
| 0.5, 11 inequalities | every scale | from D/PhaseASpeed.lean: rows 5(k_L + k° + 1) + 24 + (k_L + k° + 1) + 1 = 6k_L + 6k° + 31 (D1); receipts 1 + (L + 2) + 1 = L + 4 (D3); coordinates 3(k_L + 3(k_L + 2(k_L + k° + 5) + 1) + 5) + 5 = 30k_L + 18k° + 119 (D5); charges (2k_L + 2) + k_L + 8 = 3k_L + 10 (D8) | hold; 11 goals, counted; least room B(999) | none |
| 1.1 growth of fuels | cubic budget; 4096^(3^n); 2^(3^n) | 4096·f ≤ f² ≤ f³; 3F + 1 ≤ 4096·F; k·l′ ≤ f·f²; 4096^32 = 2^384 > 2^36; 4096·2 = 8192 > 8 | holds for cubic budgets; both Checks true | none |
| 1.2 rules | cubic budget, n′ = max(n, m) | ∧: 2f + 1 ≤ f(n′ + 1); ∀: f(0)·(f + 1) ≤ f·f²; g = g′: f·(2f + 2) ≤ f·f²; selector 3F + 1 | every rule uses only the facts of 1.1 with exponent at most 3 | C01 |
| 1.3 (GA) at cubic budgets | f = 4096; k = 0, 1; c = 2^(f(0)) | (f + 3)(2f + 2) = 33,587,206; (2f + 2)(7f + 6) = 234,987,532; (f + 3)(2f + 3) = 33,591,305, one more 33,591,306; (f + 2)(2f + 2) = 33,579,012; 1024·f² = 17,179,869,184; f³ = 68,719,476,736; factors f + 3, 2f + 2, 2f + 3, 7f + 6 all ≤ 32f | holds; Check true | none |
| 2.1 environment presentation | len c = 3; port | 3 + 4·5 = 23; port fast at 3, product k + 4, family 4(k + 5), with c: 5k + 21 ≤ 5k + 24; 2 + 3·1024 = 3074 | holds | none |
| 2.2 (i)–(xi) | each clause, by max and + 1 on the library's proof terms | (i) 1, 3, 5, 6, 8; (ii) 15, 16, 17; 17; 18; 18; 20, 21, 22 → 23; (iii) 17, 18, 21, 25, 26; 16; 16; 28; (iv) 13, 14; (v) 13, 14; (vi) 13; 13; 15, 16, 17, 18, 19; (vii) 14, 20, 21, 24; (viii) 13, 14, 15, 16; 13; 18; (ix) 19; 15; 18; 20; 21; 24; (x) 12, 15, 29, 24, 31; (xi) 11, 32, 33, 10, 34 | all eleven grades as stated; slack only in (ii) | none |
| 3.1 cheap separator | cubic budget, k ≥ f(34) | f(8) ≤ f(34); inputs recognised at max(1, 8) + 1 = 9; informed at 9; (xi) gives 34 | holds | none |
| 3.2 mesoscopic budget | n = 0, 1 | f°(0) = B(10^24) ≥ 4096; f°(0)^32 = B(32·10^24) = f°(1) | holds | none |
| 3.3 (MS) given (GA) | a°, Q°, b°, K°, t° | 2a° ≤ Q° (M2); 4Q° ≤ 2^(b°) (M3); 1025^(4096·b°)(4Q° + 1) ≤ K° (M4); the four hypotheses of 3.1 are M6, M7, M8, M5; 4096·log₂ 1025 = 40965.77 | holds; hypotheses of NoPatchRuleByDiagonalizationPartIII §7.3 met with t° = 4096·b° | none |
| 4.1 balance | records (a, b), (b, a), (c, c), (c, c) and (a, b), (a, b), (b, a), (c, c); 20,000 fresh random multisets, half of them symmetrised | charge 0, balanced; charge 2 − 1 = 1 at (a, b), not balanced; 14,628 balanced, 0 disagreements between the two sides | holds, both directions | N03 |
| 4.2 emission | k = 0, k = 1 | k = 0: no slot, only the zero vector; k = 1: two single entries at 1 + 1, four ports 4·2 = 8 | holds; k ≥ 1 needed | none |
| 4.3 sparsity across groups | the edge with two keys and with one; 20,000 fresh random maps on at most six vertices | 2 + 2 = 4 ≤ 2·2; 0 ≤ 0; 0 violations, equality in 10,125 maps with a crossing dart | holds | C02, N03 |
| 5.1 neat, regular | the one-vertex loom accepting everything | woven on all 10 port maps on one vertex | Check true | none |
| 5.2 values of a connected partition | all connected maps on at most 3 vertices, all κ into 3 values; two isolated vertices | 10, 664, 119,232 connected among 10, 764, 140,152; 3,225,270 cases, 0 violations, equality in 914,214; disconnected pair: 2 values, cross 0 | holds; sharp | none |
| 5.3 soup of a cut | receipts at one processor | marks (p, x(p)) twice: 2 − 1 = 1 > 0; (p, 0) and (p, 1): 1 − 0 > 0; empty: 0 + 1 > 0 at (0, p, x(p)) | determines exactly "each (p, x(p)) once" | none |
| 5.4 (i)–(iv) | regular loom; no valid multiset; no label | bijection: into by realisation of environment sockets, onto and injective by neatness and uniqueness of the scheme's labelling; keys present ≤ c/2 + 1 ≤ c + 1; money ≤ 2N; sockets ≤ 2c | holds as typed in Lean and as stated | none |
| 6.1 queries and calls | L = 0; the query without the pin | ℓ_h = L + 1 + (2L + 1) = 3L + 2; clog 2 2 = 1; calls (i, c), (i′, c) would agree | holds | C03 |
| 6.3, 6.5 loom of a bus | g = 1, l = 0, i = 2; pin 3, cost 1 | gate: c − 2 ≤ 0; charge c + u(2) = c − 2; exponent −3 + 1 = −2, ω = 1/4 dyadic, 0 modulo 2; N bonuses would give 2N in place of 2 | signs agree with NoPatchRuleByDiagonalization §3.4 and the library's offset | none |
| 7.1, 7.2, 7.3 weaving | bridge to slot k in place of n − 1 − k at n = 2; n = 0 | contents [k = 0]: 1 = 0 fails the wiring; no slot at n = 0 | hold; each step checked against the definitions of 6.2 | none |
| 8.1 host as a slab | b = A, k = B(10^1200), w = B(50) | size (A + B(10^1200) + 6)⁴, width B(50) + 10; A ≥ 1 | NoPatchRuleByDiagonalizationPartIV §6.4 applies with |F| ≤ 1 | none |
| 8.3 loom of a compression | k = N·B(z), l = 2, n = N·B(z)·B(1) | k + l ≤ n is (A4); err(2) = 1/4; at most (D + 1)·2^(n·L·N) calls | holds by NoPatchRuleByDiagonalization §1.2(b)(ii) | none |
| 9.1, 9.3 | t = 100 | 2^(B(200)) records; exponents ≤ D + 2^(B(1)) ≤ 2^(2L + 1); charges ≤ 2D + 2^(B(1)) | hold | none |
| 10.1 | len c ≤ k_L | 2^(len c) ≤ 2^(k_L) = M° | holds | none |
| 11.1, 11.2 | p = 10^1300, z = peak + 10^10, t = 100 | slab within (B(p), B(t)) with A ≥ 1 terminals; 11.2 is one term from 1.3, 3.3 and 11.1 | hold | none |

### The adversarial pass: declarations of Suggested.lean

The file has one namespace, `TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIX`, `open Classical`, and the section variables `(s : Scale)` (in `Scale`), `{X : Type*}` (the bit language), `{Y Z : Type*} (P : Presentation Y)`, `{V : Type*} (G : PortMap V)`, `{s : Scale} (S : Soup s)`, `(F : Host s)`, `{R κ V : Type*}` (sockets), `{b : ℕ} {Δ : Type} (U : Kit b Δ)`, `{Δ : Type} (Γ : CostGate Δ)`, `{b : ℕ} (S : Slab b)` and `{s : Scale} (ℒ : Loom s)`; the instances in scope are the `Fintype` fields of the structures, made instances by `attribute [instance]`. I compared the elaborated type of each of the 105 declarations with its README statement: none has lost a binder its statement needs. In the table, the 58 declarations whose text is identical to a supplier's and for which no further value was computed stand in two grouped rows; every other declaration has a row of its own.

| declaration | kind, line | section of the file | context and instances, with values | result |
| --- | --- | --- | --- | --- |
| `Reading`, `Reading.modulus`, `Scale`, `Scale.B`, `Scale.L`, `Scale.N`, `Scale.n`, `Scale.D`, `Scale.Processor`, `Scale.Input`, `Scale.neighbour`, `Scale.Cables`, `Scale.inputBits`, `IntDerivable`, `Presentation`, `Presentation.bitSet`, `Presentation.Fast`, `Presentation.Easy`, `Presentation.Emits`, `PortMap`, `PortMap.Connected`, `PortMap.IsFlow`, `wedge`, `area`, `totalArea`, `PortMap.IsDisk`, `Soup`, `Soup.exponentSum`, `Soup.value`, `Soup.groupSparsity`, `Soup.Fast`, `Soup.FastA`, `Host`, `Host.pinCount`, `Host.value`, `Host.Fast`, `sockets`, `Balanced`, `PortMap.Realises`, `LocalRule`, `LocalRule.Small` | 41 declarations | as in NoPatchRuleByDiagonalization | text of each identical to the declaration of the same name in NoPatchRuleByDiagonalization's Suggested.lean, compared declaration by declaration | sound |
| `IsRootMark`, `PortMap.IsPanel`, `PortMap.LimitedBy`, `PortMap.IsConnectedPartition`, `PortMap.env`, `PortMap.Passes`, `SparseMinorClass`, `Assembles`, `IsConfiguration`, `Kit.IsConfig`, `Kit.cost`, `Kit.weightOf`, `CostGate`, `bundleValue`, `Slab`, `Slab.value`, `Slab.Within` | 17 declarations | as in NoPatchRuleByDiagonalizationPartVIII | text of each identical to the declaration of the same name in NoPatchRuleByDiagonalizationPartVIII's Suggested.lean, compared declaration by declaration | sound |
| `Reading.weight` | def, 70 | Conventions: readings and scales | text identical to the declaration of the same name in NoPatchRuleByDiagonalization's Suggested.lean; ω(−1): 1/2 dyadic, 0 modulo 2; ω(0) = 1 in both | sound |
| `Reading.Near` | def, 81 | Conventions: readings and scales | text identical to the declaration of the same name in NoPatchRuleByDiagonalization's Suggested.lean; 1 is 1-near 0 in every reading (z = 0), not ε-near for ε < 1 since |1 − μz| ≥ 1 for μ ≥ 2 | sound |
| `err` | def, 87 | Conventions: readings and scales | text identical to the declaration of the same name in NoPatchRuleByDiagonalizationPartVIII's Suggested.lean; err(2) = 1/4 | sound |
| `Scale.IsWiring` | def, 133 | Conventions: readings and scales | text identical to the declaration of the same name in NoPatchRuleByDiagonalization's Suggested.lean; k.rev = n − 1 − k, as README 7.2 Check; n = 2: c_p(j, 0) = c_ν(j, 1) | sound |
| `Scale.argumentBits` | def, 142 | Conventions: readings and scales | text identical to the declaration of the same name in NoPatchRuleByDiagonalization's Suggested.lean; Nat.clog 2 (D + 1) = 2L + 1 since D + 1 = 2^(2L) + 1; at L = 0: clog 2 2 = 1 | sound |
| `Derivable` | def, 158 | Conventions: the bit language | text identical to the declaration of the same name in NoPatchRuleByDiagonalization's Suggested.lean; width max 4 w: at w = 0 gates of 4 arguments; constants and bits of A at cost 0 (g = []) | sound |
| `Presentation.fin` | def, 212 | Conventions: the bit language | real body, injectivity proved in the file; k = 1: 0 digits; k = 5: 3 digits; k = 2^(2L) + 1: 2L + 1 digits | sound |
| `Presentation.prod` | def, 229 | Conventions: the bit language | real body, injectivity proved; length len P + len Q | sound |
| `Presentation.pi` | def, 239 | Conventions: the bit language | real body, injectivity proved; length #I·len P | sound |
| `Presentation.env` | def, 250 | Conventions: the bit language | P.prod ((P.prod (fin 4)).pi (Fin 4)): length len c + 4(len c + 2); len c = 3 gives 23; type matches PortMap.env | sound |
| `PortMap.SparseUpTo` | def, 334 | Conventions: port maps, cuts, separator schemes and sparse minors | text identical to the declaration of the same name in NoPatchRuleByDiagonalizationPartVIII's Suggested.lean; 200·(#s + k) arcs; labels over every I : Type | sound |
| `PortMap.IsCut` | def, 343 | Conventions: port maps, cuts, separator schemes and sparse minors | text identical to the declaration of the same name in NoPatchRuleByDiagonalizationPartVIII's Suggested.lean; two vertices joined once, one block, K = 2: 0 ≤ 2 + 2k; K = 0 only on the empty map | sound |
| `SeparatorScheme` | structure, 365 | Conventions: port maps, cuts, separator schemes and sparse minors | text identical to the declaration of the same name in NoPatchRuleByDiagonalizationPartVIII's Suggested.lean; fields unique and cut on every V : Type with injective names; M = 0 forces V empty | sound |
| `Soup.Valid` | def, 426 | Conventions: soups, hosts and phase A | text identical to the declaration of the same name in NoPatchRuleByDiagonalization's Suggested.lean; thresholds false ↦ 0; the empty multiset is valid iff the processors' charges alone are ≤ threshold | sound |
| `Soup.SmallA` | def, 448 | Conventions: soups, hosts and phase A | text identical to the declaration of the same name in NoPatchRuleByDiagonalization's Suggested.lean; cap N·B(10^1000 + 10^20), sparsity N·B(10^1000 − 10^900), B(10^950) rows per key: as ArithmeticTensorPricesPartII §8.1 | sound |
| `PhaseA` | def, 499 | Conventions: soups, hosts and phase A | text identical to the declaration of the same name in NoPatchRuleByDiagonalization's Suggested.lean; quantifiers ∃ T₀ ∀ s ∀ F ∃ A ∀ x; 1/4-near: as NoPatchRuleByDiagonalization §4.2 and OAI26lib D/Final.lean (PhaseA) | sound |
| `Kit` | structure, 568 | Conventions: sockets, kits, slabs and compressions | fields as NoPatchRuleByDiagonalization §3.3, without heat (the copy in NoPatchRuleByDiagonalizationPartVIII has one more field, the heat); assembly condition kept apart as Kit.Assembles, which HasCompression asks | sound |
| `Kit.Assembles` | def, 593 | Conventions: sockets, kits, slabs and compressions | the root-level Assembles at (terminal, sock) | sound |
| `CostGate.Accepts` | def, 622 | Conventions: sockets, kits, slabs and compressions | text identical to the declaration of the same name in NoPatchRuleByDiagonalizationPartVIII's Suggested.lean; g = 1, l = 0, j = −2: accepts iff c ≤ 2 (README 6.5 Check) | sound |
| `CostGate.coeff` | def, 625 | Conventions: sockets, kits, slabs and compressions | text identical to the declaration of the same name in NoPatchRuleByDiagonalizationPartVIII's Suggested.lean; j = −2, c(τ) = 1 accepted: ω(−1) = 1/2 dyadic, 0 modulo 2 | sound |
| `HasCompression` | def, 681 | Conventions: sockets, kits, slabs and compressions | text identical to the declaration of the same name in NoPatchRuleByDiagonalizationPartVIII's Suggested.lean; records and keys ≤ 2^B(t + 100): t = 100 gives 2^B(200) (README 9.1); j ≤ 0; err(N·B(z)·B(1)) | sound |
| `CompressionProperty` | def, 701 | Conventions: sockets, kits, slabs and compressions | text identical to the declaration of the same name in NoPatchRuleByDiagonalizationPartVIII's Suggested.lean; t ≥ 100, slabs with b ≥ 1, within (B(p), B(t)); used at p = 10^1300, z = 10^1000 + 10^10, t = 100 | sound |
| `IsBudget` | def, 710 | Layer 1: Graded arithmetic | f = B(10^24·32^n): f(n)^32 = f(n + 1); f = 4096^(3^n): 2^384 > 2^36, not a budget | sound |
| `IsCubicBudget` | def, 713 | Layer 1: Graded arithmetic | 4096^(3^n) is cubic; 2^(3^n) is not (2 < 4096); every budget is cubic since f^3 ≤ f^32 for f ≥ 1 | sound |
| `IsAmount` | def, 718 | Layer 1: Graded arithmetic | bound 2^k and every digit i : ℕ by its own derivation; a constant c ≤ 2^k has constant digits (cost 0); Nat.testBit agrees with Int.testBit on ℕ, the library's form | sound |
| `GradedArithmeticAt` | def, 728 | Layer 1: Graded arithmetic | four clauses against PlanarPricesInPositiveCharacteristic §2.2(f) and the seven fields of OAI26lib Graded.Numeric: same; clause (2) at k = 0 (empty X), k = 1 (value 0 ≤ 2^f, no digit) | sound |
| `GAClass` | def, 744 | Layer 1: Graded arithmetic | ∀ w f, IsBudget f → GradedArithmeticAt w f: the class of NoPatchRuleByDiagonalization §4.1 | sound |
| `gradedArithmeticAt_of_isCubicBudget` | theorem, 748 | Layer 1: Graded arithmetic | at f = 4096: costs 33,587,206; 234,987,532; 33,591,305; 33,591,306; 33,579,012, all < 1024·f² = 17,179,869,184 < f³ = 68,719,476,736; binary presentation 3(f(0) + 3) ≤ 4096·f(0) ≤ f(1) | sound |
| `gaClass` | theorem, 753 | Layer 1: Graded arithmetic | from the cubic form, as f(n)^3 ≤ f(n)^32 ≤ f(n + 1) | sound |
| `MSClass` | def, 764 | Layer 3: The mesoscopic separator | constants 2^B(10^20), B(2·10^900), B(10^950), B(1000), B(10^100) against OAI26lib D/MesoSpec.lean (mesoNames, mesoShrink, mesoSize, mesoWidth, mesoBudget, MesoScheme): same; test read from ((fin M).prod c).env.bitSet | sound |
| `msClass_of_gaClass` | theorem, 773 | Layer 3: The mesoscopic separator | (M1)–(M8) recomputed (table below); grade 34 from the ledger of 2.2; f°(34) = B(10^24·32^34) ≤ B(10^100) as 10^24·2^170 ≈ 1.4966·10^75 | sound |
| `Loom` | structure, 781 | Layer 5: Regular looms and the soup of a cut | fields as NoPatchRuleByDiagonalization §3.5 and OAI26lib D/PhaseALoom.lean (Loom): finite labels and coordinates, weights in {−1, 0, 1} | sound |
| `Loom.Weavable` | def, 810 | Layer 5: Regular looms and the soup of a cut | the empty multiset is weavable (V empty) | sound |
| `Loom.exponentSum` | def, 815 | Layer 5: Regular looms and the soup of a cut | sum of exponents | sound |
| `Loom.Valid` | def, 820 | Layer 5: Regular looms and the soup of a cut | the empty multiset is valid at no x (the processors are a nonempty type); marks as a multiset equality | sound |
| `Loom.value` | def, 830 | Layer 5: Regular looms and the soup of a cut | finsum over the valid multisets; finite by the cap | sound |
| `Loom.Neat` | def, 837 | Layer 5: Regular looms and the soup of a cut | five clauses as README 5.1; one vertex with a test accepting everything: woven on all 10 maps, not neat | sound |
| `Loom.Regular` | def, 843 | Layer 5: Regular looms and the soup of a cut | ∃ V : Type, the universe of SeparatorScheme.unique | sound |
| `Loom.Receipt` | abbrev, 848 | Layer 5: Regular looms and the soup of a cut | Bool × Processor × Bool | sound |
| `Loom.ticket` | def, 851 | Layer 5: Regular looms and the soup of a cut | y at (true, p, β), −y at (false, p, β), 0 elsewhere | sound |
| `Loom.money` | def, 856 | Layer 5: Regular looms and the soup of a cut | ticket 1 of the site if marked, else 0 | sound |
| `Loom.socketCharge` | def, 861 | Layer 5: Regular looms and the soup of a cut | does not take ℒ (elaborated type has κ, sock, t only); sockets (a, b), (a, b), (b, a), (c, c): value 1 at (a, b), −1 at (b, a), 0 at (c, c) | sound |
| `Loom.IsGoodRow` | def, 867 | Layer 5: Regular looms and the soup of a cut | loom test with letters forgotten ∧ scheme test with ν applied: equals G.env of (ν ∘ f, c) on rows that are environments | sound |
| `Loom.soupOfCut` | def, 877 | Layer 5: Regular looms and the soup of a cut | real body; receipts: two marked labels (p, x p) give 2 − 1 = 1 > 0 at (true, p, x p); empty multiset gives 0 + 1 > 0 at (false, p, x p); thresholds 0; cap N·B(10^1000 + 10^20) | sound |
| `Loom.value_soupOfCut` | theorem, 900 | Layer 5: Regular looms and the soup of a cut | bijection of 5.4(ii) rechecked on the Lean definitions; M = 0 or no label: both values 0 | sound |
| `Loom.smallA_soupOfCut` | theorem, 908 | Layer 5: Regular looms and the soup of a cut | (L1), (L2) recomputed; ℒ, s, hΔ, S, ν, hν, hℒ all in the elaborated type | sound |
| `phaseA_of_compressionProperty` | theorem, 921 | Layer 11: Phase A | ∀ φ, SparseMinorClass → MSClass → CompressionProperty φ → PhaseA φ; (A1)–(A6), 18 + 11 cost inequalities recomputed | sound |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 0.1 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials below h = 10^5000 at a scale |
| 0.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 0.2 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials below h = 10^5000 at a scale |
| 0.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 0.3 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials below h = 10^5000 at a scale |
| 0.4 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 0.4 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials below h = 10^5000 at a scale |
| 0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | order of monomials below h = 10^5000 at a scale |
| 1.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions (at most k slots), monotonicity |
| 1.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) as named statements |
| 1.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | one gate; ¬ at k + 1, ∧ ∨ → at k + l + 1, selector at k + l + m + 1 |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | ∀, ∃ at #I·(k + 1) |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | (a) g = g′ at len c·(k + l + 2), g = y₀ at len c·(k + 2); (b) one gate when len c ≤ r |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product at k + l + 1, family at #I·(k + 1), short presentation at len c + 1 |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easiness into products and families component by component; identity at cost 0 |
| 1.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions (at most k slots), monotonicity |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums, products, comparisons with the costs used in 1.3 |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | [m] fast at 3(⌈log₂ m⌉ + 3); value of an easy map costs what the map costs |
| 1.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) as named statements |
| 1.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | presentations by juxtaposition, binary digits, fixed bijection |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product at k + l + 1, family at #I·(k + 1), short presentation at len c + 1 |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easiness into products and families component by component; identity at cost 0 |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions (at most k slots), monotonicity |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §1.2 | yes | yes | parent labels in [M] × [4] and the parent test, three clauses |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §2.2 | yes | yes | sum scheme for (M, B) on rows for (M, MB, MB + 1) |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §7.1 | yes | yes | headers in [M] × [M + 1] × [4M + 1] × [M]^1024, 3074 statistics, counts, weights, the check |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §7.2 | yes | yes | round labels and the round test |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | labels for (M, t), test for Q, key κ_t; scheme for (M, a, K) when 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)(4Q + 1) ≤ K, t = 4096b |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §1.2 | yes | yes | parent labels in [M] × [4] and the parent test, three clauses |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §2.1 | yes | yes | rows, "sends here", the sum check |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §2.2 | yes | yes | sum scheme for (M, B) on rows for (M, MB, MB + 1) |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §5.1 | yes | yes | Hit_C(i, k, d, x, β, μ) |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §6.1 | yes | yes | masked environments |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §6.2 | yes | yes | systems in block totals and their test |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §7.1 | yes | yes | headers in [M] × [M + 1] × [4M + 1] × [M]^1024, 3074 statistics, counts, weights, the check |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §7.2 | yes | yes | round labels and the round test |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | labels for (M, t), test for Q, key κ_t; scheme for (M, a, K) when 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)(4Q + 1) ≤ K, t = 4096b |
| 3.1 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | labels for (M, t), test for Q, key κ_t; scheme for (M, a, K) when 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)(4Q + 1) ≤ K, t = 4096b |
| 3.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 3.2 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) as named statements |
| 3.3 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | labels for (M, t), test for Q, key κ_t; scheme for (M, a, K) when 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)(4Q + 1) ≤ K, t = 4096b |
| 3.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) as named statements |
| 3.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits and the assembly condition |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easiness into products and families component by component; identity at cost 0 |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes | single entry at cost k ≥ 1, dense emission, sums at k + k′ |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions (at most k slots), monotonicity |
| 4.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits and the assembly condition |
| 4.3 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | loads subadditive |
| 5.1 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, woven, weavable, valid, values |
| 5.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 5.2 | NoPatchRuleByDiagonalization Layer 2 | yes | yes | opening text: port maps, partners, stubs, connectedness, induced maps |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 5.3 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts of shrink a and block size K for names |
| 5.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits and the assembly condition |
| 5.3 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, woven, weavable, valid, values |
| 5.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) as named statements |
| 5.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, validity, group sparsity, small and fast of types A and B; hosts, fast hosts; input (d) |
| 5.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 5.4 | NoPatchRuleByDiagonalization §2.3 | yes | yes | cuts of shrink a and block size K for names |
| 5.4 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits and the assembly condition |
| 5.4 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, woven, weavable, valid, values |
| 5.4 | NoPatchRuleByDiagonalizationPartVIII §0.1 | yes | yes | a map realises environment sockets iff each is the environment of the labelling by centres |
| 5.4 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M1)–(M5) on multisets of values |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, validity, group sparsity, small and fast of types A and B; hosts, fast hosts; input (d) |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | loads subadditive |
| 6.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales: 10^5000 ≤ f < T, T^f < 2^T, B, L, N, n, D |
| 6.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions (at most k slots), monotonicity |
| 6.1 | NoPatchRuleByDiagonalization §3.1 | yes | yes | values of soups and hosts, pin counts over the wirings |
| 6.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | presentations by juxtaposition, binary digits, fixed bijection |
| 6.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits and the assembly condition |
| 6.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates (c(δ) + g(δ)·j ≤ l(δ)), bundle values, slabs, compressions, CP_φ |
| 6.3 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, woven, weavable, valid, values |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates (c(δ) + g(δ)·j ≤ l(δ)), bundle values, slabs, compressions, CP_φ |
| 6.5 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates (c(δ) + g(δ)·j ≤ l(δ)), bundle values, slabs, compressions, CP_φ |
| 6.5 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, woven, weavable, valid, values |
| 6.5 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M1)–(M5) on multisets of values |
| 6.5 | NoPatchRuleByDiagonalizationPartVII §1.3 | yes | yes | nonzero balanced multiset with at most one root is a configuration at exactly one x |
| 7.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits and the assembly condition |
| 7.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates (c(δ) + g(δ)·j ≤ l(δ)), bundle values, slabs, compressions, CP_φ |
| 7.1 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | cable assembly (p, i, j) ↦ (ν(p, i), i, n − 1 − j); (a) constancy, (b) connected for n ≥ 1, (c) limited by 2^L·L |
| 7.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | environments, tests, limited and sparse maps, cuts, amounts; (b), (e), (f), (g) |
| 7.1 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M1)–(M5) on multisets of values |
| 7.2 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance, realisation, (a)(i); kits and the assembly condition |
| 7.2 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates (c(δ) + g(δ)·j ≤ l(δ)), bundle values, slabs, compressions, CP_φ |
| 7.2 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) as named statements |
| 7.2 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | cable assembly (p, i, j) ↦ (ν(p, i), i, n − 1 − j); (a) constancy, (b) connected for n ≥ 1, (c) limited by 2^L·L |
| 7.2 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | (M1)–(M5) on multisets of values |
| 7.2 | NoPatchRuleByDiagonalizationPartVII §1.1 | yes | yes | realisations of a configuration are panels with distinct sockets; no repeated record |
| 7.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) as named statements |
| 8.1 | NoPatchRuleByDiagonalizationPartIV §6.4 | yes | yes | slab within size (b + k + 6)⁴ and width w + 10 with value Σ_(λ(a) = x) γ(a), |γ| ≤ 1 |
| 8.1 | NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | pins fast at B(10^8), headers at B(10^9), cables at B(peak + 10^8), arguments at B(peak + 10^9) |
| 8.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, validity, group sparsity, small and fast of types A and B; hosts, fast hosts; input (d) |
| 8.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions (at most k slots), monotonicity |
| 8.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates (c(δ) + g(δ)·j ≤ l(δ)), bundle values, slabs, compressions, CP_φ |
| 8.2 | NoPatchRuleByDiagonalization §3.1 | yes | yes | values of soups and hosts, pin counts over the wirings |
| 8.3 | NoPatchRuleByDiagonalization §1.2 | yes | yes | nearness; (b)(ii) sum of at most 2^k terms err(n)-near, k + l ≤ n |
| 8.3 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates (c(δ) + g(δ)·j ≤ l(δ)), bundle values, slabs, compressions, CP_φ |
| 9.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates (c(δ) + g(δ)·j ≤ l(δ)), bundle values, slabs, compressions, CP_φ |
| 9.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions (at most k slots), monotonicity |
| 9.2 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms, woven, weavable, valid, values |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §1.3 | yes | yes | one gate; ¬ at k + 1, ∧ ∨ → at k + l + 1, selector at k + l + m + 1 |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §1.4 | yes | yes | ∀, ∃ at #I·(k + 1) |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §1.8 | yes | yes | (a) g = g′ at len c·(k + l + 2), g = y₀ at len c·(k + 2); (b) one gate when len c ≤ r |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product at k + l + 1, family at #I·(k + 1), short presentation at len c + 1 |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §3.3 | yes | yes | bounded sums, products, comparisons with the costs used in 1.3 |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | [m] fast at 3(⌈log₂ m⌉ + 3); value of an easy map costs what the map costs |
| 9.3 | NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | pins fast at B(10^8), headers at B(10^9), cables at B(peak + 10^8), arguments at B(peak + 10^9) |
| 9.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | derivability at width max(4, w), presentations, easy maps, emissions (at most k slots), monotonicity |
| 10.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | budgets and the classes (SR), (GA), (MS) as named statements |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §1.5 | yes | yes | composition with easy maps at len c·l + k |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product at k + l + 1, family at #I·(k + 1), short presentation at len c + 1 |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §2.3 | yes | yes | easiness into products and families component by component; identity at cost 0 |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | [m] fast at 3(⌈log₂ m⌉ + 3); value of an easy map costs what the map costs |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §3.5 | yes | yes | number ν of a code, easy with the code for m ≥ 2^(len c) |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §4.2 | yes | yes | single entry at cost k ≥ 1, dense emission, sums at k + k′ |
| 10.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups, validity, group sparsity, small and fast of types A and B; hosts, fast hosts; input (d) |
| 11.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | configurations, cost gates (c(δ) + g(δ)·j ≤ l(δ)), bundle values, slabs, compressions, CP_φ |
| 11.1 | NoPatchRuleByDiagonalization §4.2 | yes | yes | PA_φ |
| 11.1 | NoPatchRuleByDiagonalization §4.3 | yes | yes | (I3_φ): given (SR) and (MS), CP_φ implies PA_φ |

## Not verifiable

- The counts of the computed Checks of 4.1 (3,820 balanced among 5,000) and 4.3 (1,280 equalities among 3,000): the sampling is not described. Fresh samples of my own confirm both statements.
- The cost clauses of 9.3 and 10.1 are outlines by their filed status. I recomputed every cost from the rules the library applies and matched each of the 29 inequalities to a goal of the two files; I did not build the library, so that its proofs close those goals rests on the filed status.
- That the library's terms are closed ("proved in OAI26lib"): read as text in the worker's copies of the files at commit 25d68c0, not built.

## Questions for the author

- How were the 5,000 multisets of the Check of 4.1 drawn? With sockets drawn uniformly, far fewer than three quarters of the multisets would be balanced, so the sample must have been symmetrised in part; I could not tell from the text.

## Copyright, licences and scope

Source independence: 7 passages compared with 1 source, none shared beyond a run of five words (C06); largest share OAI26lib, 52 of 52 file locators; contents compared with the file list of OAI26lib's folder Diagonal: independent. Layers 1–7, 9 and 10 each draw mainly on one or two files, but Layer 0 gathers goals of five files, D/PhaseA.lean is split between Layers 8, 9 and 11, 2.1 and 5.2 come from other files, and the order is forced by the needs lines (2.2 needs 1.2; 3.1 needs 2.2; 5.3 needs 4.1; 6.4 needs 5.1; 7.1 needs 6.4; 8.3 needs 7.3; 9.1 needs 8.3; 10.1 needs 9.2 and 5.4; 11.1 needs 10.1).

Research link: Phase A, (GA) and (MS) are inputs of the formal proof that the patch rule fails in the OpenAI Math Release library (OpenAI, 2026), which its statements on divisor classes of surfaces over finite fields and on Ш and rank for abelian varieties over function fields use; rests on the README's Summary and on OAI26lib's NoPatch.lean, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, unrefereed), which carries all four headline targets (D/PhaseA.lean, SeparatorNumeric.lean, SeparatorMeso.lean, PhaseALoom.lean, read). Field: mathematics (combinatorics of maps, circuit size). No author of a source matches the pull request's author.

## Source issues

- none

## For the human reviewers

- Licence: `packages/NoPatchRuleByDiagonalizationPartIX/sources.toml` records OAI26lib with `licence_class = "author-page"`, while its `version_note` and the README's References say Apache-2.0; the filed text says the licence's copyright placeholder is not filled in.
- Licence: `Loom`, `Loom.Weavable`, `Loom.Valid`, `Loom.Neat`, `Loom.Regular`, `Loom.Receipt`, `Loom.ticket`, `Loom.money` and `Loom.socketCharge` of `Suggested.lean` share names and statement shape with openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PhaseALoom.lean and SocketCharge.lean.
- Not tested: the manifest's hash covers D/PhaseA.lean only; I read the other 18 cited files in the worker's copies at the same commit, recorded under other roadmaps' manifests.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "75c88c2b40e05679c18a1f4e6e8d34242789c266", "job": "RT-NoPatchRuleByDiagonalizationPartIX~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
