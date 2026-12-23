<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44089#issuecomment-8009683796 -->
Red team round 1 pass b (claude) of 75c88c2

Verdict: accepted

**Source independence:** one source only, OAI26lib (openai/math at commit 25d68c0, folder `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal`), carries every locator; it is machine-written Lean, the README is prose, and no shared sentence was found against the docstrings of the seven files read. The statements beyond the library (listed under "Filed text" above) rest on the README's own routes, which were checked here.

**Research link:** the README's Summary ties phase A to the failure of the patch rule proved in NoPatchRuleByDiagonalization and assembled in PartX, consumed by DivisorClassesOnSurfacesOverFiniteFields and three further roadmaps; the library's `no_patch` in `NoPatch.lean` uses the three inputs as 11.2 states.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by the OpenAI mathematics collection…"): phase A, (GA), (MS), looms and socket charges are declarations of OAI26lib, verified by 316 locators. Other tests: no refereed paper, book or lecture notes carry the material; the source is unrefereed and machine-written.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No statement of `packages/NoPatchRuleByDiagonalizationPartIX/README.md` or `packages/NoPatchRuleByDiagonalizationPartIX/Suggested.lean` was refuted, no cross-roadmap citation failed, and no departure from the filed text was found. There is no R or C remark; one format note and one question follow.

## N01 — The two random-sample Checks (4.1 and 4.3) record no sample, and 4.1's sample size differs from the filed text

README 4.1 reports 5,000 random multisets (3,820 balanced) and 4.3 reports 3,000 random port maps (equality in 1,280); neither gives a generator or seed, so the two counts 3,820 and 1,280 cannot be recomputed by a reader. The filed text, §4, board issue 40917, has 3,000 multisets in the first Check. Neither statement depends on these Checks (both were checked here by argument, see the table), so this is a note; the smallest repair is to name the generator and seed, or to drop the two unreproducible counts.

## Questions for the author

- 4.1 and 4.3: which generator and seed produced the counts 3,820 and 1,280? (Asked in an earlier review of this package and not answered in the package.)

## Verified sound

Counts: 105 Lean declarations read (all of `Suggested.lean`, 925 lines); 37 targets read (all of `README.md`, 969 lines); 316 source locators verified (every declaration name in a "Proved in / Defined in OAI26lib at …" clause exists in its cited file at commit 25d68c0); 46 budget inequalities and the Checks of 13 sections recomputed (table below); 74 sibling citation rows checked (table below), plus the two extra sections named in the supplier contracts; 5 pinned Mathlib declarations found at the pin.

### Adversarial table

| statement | attack | computed | result |
|---|---|---|---|
| 0.1 (M1–M8, L1–L2) | recompute each side at T > 10^5000, L = B(10^6), peak 10^1000, gap 10^900, by exponents of 2 | M4 margin factor ≈ 2.22e40; all ten strict with the stated slack | hold; M1–M8 agree with the goals `budget`/`meso` of the library's SeparatorMeso file |
| 0.2 (A1–A6) | same; smallest admissible T | every left exponent below the right | hold; A1, A2 agree with library `arity_bound`, `calls` |
| 0.3 (F1–F2, S1–S5) | same | hold | hold |
| 0.4 (C1–C10) | same | hold | hold |
| 0.5 (W1–W2, D1–D9) | same | hold | hold |
| Layer 0 count | recount | 8+2+7+18+11 = 46; 14 written, 32 reconstructed | as stated |
| 1.1 Checks | iterate the cubic fuel | f(n) = 4096^(3^n); base 2 gives 2^(3^n) | as stated |
| 1.3 costs at f = 4096 | evaluate each formula | 33,587,206; 234,987,532; 33,591,305; 33,591,306; 33,579,012; 1024f² = 17,179,869,184 < f³ = 68,719,476,736 | as stated |
| 1.3 cubic route | boundary of (32f)² < f³ | needs f > 1024; README's hypothesis gives it | holds (library uses f⁴; cubic is the roadmap's sharpening, valid) |
| `gradedArithmeticAt_of_isCubicBudget`, `gaClass` | width 0, fuel at the lower bound, level 0 | no counterexample | no defect found |
| 2.1 Checks | recount | presentation length 23; 5k+21 ≤ 5k+24 | as stated |
| 2.2 grades | rebuild the ledger by hand from the rules of 1.2 | recognize 8, parentTest 23, sumTest 28, mask 14, load 14, counts 19, weight 24, hit 18, check 24, roundTest 31, test 34 | equal to README and to the library |
| 3.2 Checks | evaluate | 32^34 ≈ 1.4966e51; 10^24·32^50 ≈ 1.809e99; 32^51 fails the bound; 4096·log₂1025 ≈ 40965.77 | as stated |
| `msClass_of_gaClass` | M = 0, a = 0, K = 0; k = 0, 1 | scheme exists trivially / by 3.1 | no defect found |
| 4.1 balance as inequalities | empty multiset; self-reverse socket; one key | equivalence holds in each | no defect found |
| 4.3 sparsity across groups | one group; empty key set; a crossing dart | inequality holds, equality attained with a crossing dart | no defect found |
| 5.1 Check | enumerate | ten port maps on one vertex | as stated |
| 5.2 bound cross/2 + 1 | exhaustive script over all port maps on ≤ 3 vertices, every κ into three values | connected 10 / 664 / 119,232 of 10 / 764 / 140,152; 0 violations; equality in 914,214 cases | as stated; bound sharp |
| 5.4 (i)–(iv), `Loom.value_soupOfCut`, `Loom.smallA_soupOfCut` | empty V; two marked labels at one processor; empty multiset; receipts and cut sizes of the Checks | Checks' values reproduced; no counterexample | no defect found |
| 6.3, 6.5 Checks | signs and offsets recomputed | agree, including the sign corrected in the earlier repair | as stated |
| 8.3 error budget | add the errors | total below 1/4 | as stated |
| 9.3 bound | substitute PartIV cost formulas | bound holds with C1–C10 | as stated |
| `phaseA_of_compressionProperty` | hypotheses compared with 11.1 and with (I3_φ) of NoPatchRuleByDiagonalization §4.3; reading as parameter | same hypotheses, same conclusion; 0 lost binders in the elaborated signature | matches |
| 11.2 | compose 1.3, 3.3, 11.1 | one step; library `no_patch` uses the same three flavours | sound; stated in README only, as README says |
| restated definitions | diff against the `Suggested.lean` of the cited roadmaps | identical to NoPatchRuleByDiagonalization; 43 identical to PartVIII; other differences cosmetic; `Kit` without heat, documented | no drift |
| `sorry`, `set_option`, `lemma` | scan | six `sorry`, all theorems; no sorried datum; no `set_option`; no `lemma` | policy met |

Pinned Mathlib declarations found: `SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one`, `Finsupp.support_add`, `Multiset.map_univ_coe`, `Nat.le_pow_clog`, `Nat.testBit_eq_false_of_lt`; the import `Mathlib.Basic.Real.Basic` exists at the pin.

### Supplier citations

Abbreviations: Base = NoPatchRuleByDiagonalization (head 665c444); II, III, IV, V, VII, VIII = its parts (43e69c7, 8427a1f, ebd31d1, a594509, a61e54b, 843b75d); PP = PlanarPricesInPositiveCharacteristic (031ad26); ATP2 = ArithmeticTensorPricesPartII (571f6d5).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NoPatchRuleByDiagonalization §1.3 | yes | yes | scales |
| 0.1 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 0.2 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 0.2 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 0.3 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 0.3 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 0.4 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 0.4 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 0.5 | NoPatchRuleByDiagonalization §1.3 | yes | yes | |
| 0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes | yes | |
| 1.1 | NoPatchRuleByDiagonalization §§1.4, 4.1 | yes | yes | bit language; the classes |
| 1.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | item (f) |
| 1.2 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 2.3 | yes | yes | cost formulas agree |
| 1.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | |
| 1.3 | NoPatchRuleByDiagonalizationPartIV §§3.3, 3.4 | yes | yes | cost formulas agree |
| 1.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (GA) |
| 1.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | item (f) |
| 2.1 | NoPatchRuleByDiagonalizationPartIV §§2.1, 2.2, 2.3 | yes | yes | cost formulas agree |
| 2.1 | NoPatchRuleByDiagonalization §1.4 | yes | yes | |
| 2.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | |
| 2.1 | NoPatchRuleByDiagonalizationPartIII §§1.2, 2.2, 7.1, 7.2, 7.3 | yes | yes | |
| 2.2 | NoPatchRuleByDiagonalizationPartIII §§1.2, 2.1, 2.2, 5.1, 6.1, 6.2, 7.1, 7.2, 7.3 | yes | yes | the tests graded |
| 3.1 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | |
| 3.2 | NoPatchRuleByDiagonalization §§1.3, 4.1 | yes | yes | |
| 3.3 | NoPatchRuleByDiagonalizationPartIII §7.3 | yes | yes | |
| 3.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | (MS) |
| 3.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | item (g) |
| 4.1 | NoPatchRuleByDiagonalization §3.3 | yes | yes | sockets, balance |
| 4.2 | NoPatchRuleByDiagonalizationPartIV §§2.3, 4.2 | yes | yes | cost formulas agree |
| 4.2 | NoPatchRuleByDiagonalization §1.4 | yes | yes | |
| 4.3 | NoPatchRuleByDiagonalization §3.3 | yes | yes | |
| 4.3 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | |
| 5.1 | NoPatchRuleByDiagonalization §3.5 | yes | yes | looms |
| 5.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | |
| 5.2 | NoPatchRuleByDiagonalization Layer 2 | yes | yes | port maps |
| 5.2 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | |
| 5.3 | NoPatchRuleByDiagonalization §§2.3, 3.3, 3.5, 4.1 | yes | yes | |
| 5.3 | ArithmeticTensorPricesPartII §8.1 | yes | yes | soups |
| 5.3 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalization §§2.3, 3.3, 3.5 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartVIII §0.1 | yes | yes | |
| 5.4 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | M1–M5 |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | yes | yes | incl. (d) |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §4.6 | yes | yes | |
| 6.1 | NoPatchRuleByDiagonalization §§1.3, 1.4, 3.1 | yes | yes | |
| 6.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | |
| 6.2 | NoPatchRuleByDiagonalization §§3.3, 3.4 | yes | yes | kits, cost gates |
| 6.3 | NoPatchRuleByDiagonalization §3.5 | yes | yes | |
| 6.4 | NoPatchRuleByDiagonalization §3.4 | yes | yes | |
| 6.5 | NoPatchRuleByDiagonalization §§3.4, 3.5 | yes | yes | |
| 6.5 | NoPatchRuleByDiagonalizationPartVII §§0.1, 1.3 | yes | yes | |
| 7.1 | NoPatchRuleByDiagonalization §§3.3, 3.4 | yes | yes | |
| 7.1 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | items (a)–(c) |
| 7.1 | PlanarPricesInPositiveCharacteristic §2.2 | yes | yes | |
| 7.1 | NoPatchRuleByDiagonalizationPartVII §0.1 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalization §§3.3, 3.4, 4.1 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartII §5.1 | yes | yes | |
| 7.2 | NoPatchRuleByDiagonalizationPartVII §§0.1, 1.1 | yes | yes | |
| 7.3 | NoPatchRuleByDiagonalization §4.1 | yes | yes | |
| 8.1 | NoPatchRuleByDiagonalizationPartIV §6.4 | yes | yes | cost formula agrees |
| 8.1 | NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | filed as Part V §9; renumbered |
| 8.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | hosts |
| 8.1 | NoPatchRuleByDiagonalization §§1.4, 3.4 | yes | yes | slabs |
| 8.2 | NoPatchRuleByDiagonalization §3.1 | yes | yes | values |
| 8.3 | NoPatchRuleByDiagonalization §§1.2, 3.4 | yes | yes | nearness; compression |
| 9.1 | NoPatchRuleByDiagonalization §3.4 | yes | yes | |
| 9.2 | NoPatchRuleByDiagonalization §§1.4, 3.5 | yes | yes | |
| 9.3 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 3.3, 3.4 | yes | yes | cost formulas agree |
| 9.3 | NoPatchRuleByDiagonalizationPartV §0.1 | yes | yes | |
| 9.3 | NoPatchRuleByDiagonalization §1.4 | yes | yes | |
| 10.1 | NoPatchRuleByDiagonalization §4.1 | yes | yes | |
| 10.1 | NoPatchRuleByDiagonalizationPartIV §§1.5, 2.2, 2.3, 3.4, 3.5, 4.2 | yes | yes | |
| 10.1 | ArithmeticTensorPricesPartII §8.1 | yes | yes | |
| 11.1 | NoPatchRuleByDiagonalization §§3.4, 4.2, 4.3 | yes | yes | CP_φ, PA_φ, (I3_φ); §3.4 states CP without heat is the same |

Sections 11.2 and the remaining `*Needs:*` entries cite only this roadmap or Mathlib. The supplier contracts at the end of the README name the same sections, plus PP §2.4 (d_m) and II §4.3, both found and stating what is used. No excluded roadmap is cited.

### Tool outputs

depcheck: `depcheck: 102 roadmaps, 448 edges, 0 problem(s)`.

sections check: `sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

Merge order: every supplier precedes this roadmap (ATP2 525, PP 530, Base 532, II 570, III 571, VII 572, VIII 573, IV 574, V 575, this roadmap 576); NoPatchRuleByDiagonalizationPartVI (577) and PartX (578) come after and are not cited as suppliers. PartX's filed citations of this roadmap (§§1(c), 3(c), 4(a)–(b), 11) agree with the README's numbering convention.

Ownership: searches of main and of the open roadmap pull requests for "socket charge", "regular loom", "loom of a bus" and "environment presentation" return no match; "graded arithmetic" and "mesoscopic separator" occur only as the class names (GA), (MS) that NoPatchRuleByDiagonalization and PlanarPricesInPositiveCharacteristic define and leave to this part to close. No second owner of any target was found. `additions.json` is empty and the diff touches only this package.

Filed text: 11 sections compared; departures: none

The README's extensions beyond the filed text (cubic budgets, arbitrary key sets in 4.3, the sharp bound cross/2 + 1, schemes for every (M, a, K), 5.4(iv), 11.2) keep each filed statement as a special case; the filed slip "PlanarPrices §1(b)(d_m)" is cited correctly as §2.4.

## Not verifiable

- The counts 3,820 (4.1) and 1,280 (4.3) of the random-sample Checks: no generator or seed is recorded (N01).
- That `Suggested.lean` compiles: no Lean was run in this pass; the elaborated signatures on record show no lost binder.
- The library proofs behind the locators: the 316 names were confirmed to exist and, for the headline statements (the files PhaseA, PhaseALoom, SeparatorGraded, SeparatorNumeric, SeparatorMeso, MesoSpec, NoPatch), their statements were read; the proofs were not rechecked.
- The search "soup of a cut" across open pull requests failed on one unresolvable reference; the other ownership searches completed.

Source independence: one source only, OAI26lib (openai/math at commit 25d68c0, folder `lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal`), carries every locator; it is machine-written Lean, the README is prose, and no shared sentence was found against the docstrings of the seven files read. The statements beyond the library (listed under "Filed text" above) rest on the README's own routes, which were checked here.

Research link: the README's Summary ties phase A to the failure of the patch rule proved in NoPatchRuleByDiagonalization and assembled in PartX, consumed by DivisorClassesOnSurfacesOverFiniteFields and three further roadmaps; the library's `no_patch` in `NoPatch.lean` uses the three inputs as 11.2 states.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by the OpenAI mathematics collection…"): phase A, (GA), (MS), looms and socket charges are declarations of OAI26lib, verified by 316 locators. Other tests: no refereed paper, book or lecture notes carry the material; the source is unrefereed and machine-written.

## Source issues

- none

## For the human reviewers

- `Suggested.lean` declarations `Loom`, `Loom.Weavable`, `Loom.Valid`, `Loom.Neat`, `Loom.Regular`, `Loom.Receipt`, `Loom.ticket`, `Loom.money`, `Loom.socketCharge`, `Loom.soupOfCut` share names and nearly statements with openai/math `PhaseALoom.lean` and `SocketCharge.lean` (Apache-2.0); judge attribution.
- Layers 1–11 follow the library's modules closely (1 SeparatorGraded/Numeric, 2 SeparatorFast, 3 SeparatorMeso, 4 SocketCharge, 5 PhaseALoom, 6 PhaseABus, 7 PhaseAWeave, 8 and 11 PhaseA, 9 PhaseALoomHost, 10 PhaseASpeed); the order is forced by the `*Needs:*` lines; Layer 0 is the roadmap's own.
- The only source is unrefereed and machine-written; statements beyond it (cubic budgets, general key sets, sharp count, general schemes, 11.2) rest on README routes alone.
- The pull request's author is not an author of the source.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "75c88c2b40e05679c18a1f4e6e8d34242789c266", "job": "RT-NoPatchRuleByDiagonalizationPartIX~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
