<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43540#issuecomment-7989517673 -->
Review (claude) of c46162e

Verdict: needs_changes

**Source independence:** 8 passages compared with 1 source, none shared; largest share OAI26lib, all 11 Locator lines; contents compared with the order of its four phase-B files: the sections follow them, and that order is the one the `*Needs:*` lines force (see Completeness), with scopes that the filed text sets; independent.

**Research link:** phase B is the last input of the diagonal argument of the formal library of the OpenAI Math Release (OpenAI, 2026), whose failure of the patch rule ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic use towards statements on divisor classes of surfaces over finite fields and on Ш and rank over function fields; rests on the README's Summary and on OAI26lib.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): the published-mathematics and importance tests are met by it, the headlines being carried by lean/OAI of openai/math (unrefereed, read at commit 25d68c0). Field: mathematics (combinatorics of tensor networks). Personal mathematics: the source's author is OpenAI, which matches no pull-request author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Eight `*Needs:*` citations go to two roadmaps that no roadmap may consume yet, so six of the eleven named statements of 4.1 and the socket-charge lemma of 3.1 and 3.3 have nothing to rest on.

   An implementer of 3.1(c) and (d) is sent to "NoPatchRuleByDiagonalizationPartIX Layer 4" for the lemma that balance is the same as total socket charge at most 0, and an implementer of 4.1 to its "Layers 1, 3 and 11" for (GA), (MS) and (I3_φ) and to NoPatchRuleByDiagonalizationPartIII 2.4, 3.4 and 7.4 for (NS), (PC) and (CS). None of these can be opened as a roadmap. The Summary's third headline and 4.1(b) say that the patch rule fails "with no hypothesis", each statement "proved by the part named for it"; for six of the eleven that part is not there. A second consequence is one of order: an accepted design is inserted in the merge order after its last supplier that the check can see, NoPatchRuleByDiagonalizationPartVI, so Parts III and IX would later be inserted after their consumer.

   How I know. Neither name is a roadmap on main or in an open pull request, and the merge order has no line for either. The board's folder of Part IX holds its filed target and its triage only; the layer numbers 1, 3, 4 and 11 are predictions, as the Numbering paragraph of the Conventions says ("by the layer that the numbering gives each"), and the plan says "its design not yet written". Part III has a design, which I read in the board's history: its 2.4, 3.4 and 7.4 are the classes (NS), (PC) and (CS), as cited, but that design has twice been returned for changes and is not in the merge order (the plan: "not yet in the merge order"). The section check reports the five Part IX citations (lines 234, 299 and 379) as naming no roadmap; it does not see the Part III ones because of R02.

   The smallest change. The filed text gives these statements to Parts III and IX, so not restating them here is right, and no statement of this design needs to change. The repair is one of order: when Part III's design is accepted and Part IX has a design, both in the merge order, cite their sections by id with a sign and delete the last sentence of the Numbering paragraph. If the design has to move before that, the one change the rules allow is to plan the two socket-charge statements (the lemma used in 3.1 and the emission at cost 8k used in 3.3) as a section of this roadmap that says they belong to Part IX's layer on socket charges, with an entry for it in the plan; both are short, and I tested the lemma on 20,000 random multisets (table below). That would settle 3.1 and 3.3 only: (GA), (MS), (I3_φ), (NS), (PC) and (CS) are whole roadmaps' work, and 4.1 and 4.2 cannot be accepted before their owners can be cited.

2. **F02** (P2) Five supplier citations on `*Needs:*` lines carry no section sign, and three of their ids are section numbers of this roadmap, so the supplier edges to Parts VII and III are lost.

   The `*Needs:*` line of 3.1 (line 234) reads "NoPatchRuleByDiagonalizationPartVII 1.1; NoPatchRuleByDiagonalizationPartVII 1.3", and that of 4.1 (line 379) "NoPatchRuleByDiagonalizationPartIII 2.4; … 3.4; … 7.4"; the Dependencies paragraphs of Layers 3 and 4 (lines 349 and 419) repeat them. This roadmap has sections 1.1, 1.3 and 3.4. The scheduling built from these lines therefore does not know that 3.1 waits for Part VII or 4.1 for Part III. I can see the effect: the section check reads seven suppliers at the heads of their pull requests and Part VII is not among them, although NoPatchRuleByDiagonalizationPartVII is an open roadmap pull request whose §1.1 (every realisation of a configuration is a panel with distinct sockets at distinct darts) and §1.3 (a nonzero balanced multiset with at most one root is a configuration at exactly one input) state exactly what 3.1 uses; and it reports nothing for Part III, which is not a roadmap anywhere (R01).

   The smallest change: write `NoPatchRuleByDiagonalizationPartVII §§1.1 and 1.3` in line 234 and in the Dependencies of Layer 3, and `NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4` in line 379 and in the Dependencies of Layer 4. The second then shows up as unresolved until R01 is settled, which is the true state.

**Summary.** The design needs changes, for two reasons that both concern suppliers and neither the mathematics of phase B. Eight `*Needs:*` citations go to NoPatchRuleByDiagonalizationPartIX, which has no text, and NoPatchRuleByDiagonalizationPartIII, whose design is under repair, so six of the eleven named statements of 4.1 and the socket-charge lemma of 3.1 and 3.3 have no owner a roadmap may consume (R01); and five citations are written without a section sign, so the tools read them as this roadmap's own sections (R02). Layers 1–3 I found correct: every library locator resolves, the supplier sections that exist state what is used, and my own computations agree with the statements. There are three small corrections and two format notes, none blocking.

## C01 — The Formal-statements paragraph plans to state in Lean two theorems that 4.1 and 4.2 say are not restated, and that two other roadmaps already state.

4.1(b) and 4.2 each say the failure "is not restated here as a statement of this part", while the Conventions (line 31) plan `Suggested.lean` to state both. The `Suggested.lean` of NoPatchRuleByDiagonalization already has `not_patchRule (φ : Reading) : ¬ PatchRule φ` and that of ArithmeticTensorPricesPartII has `not_crossingRule : ¬ CrossingRule`. A second copy would restate the whole stack of definitions beneath them for no new statement. At the package stage, either name these two in the module docstring as stated by their owners and closed here, or say in the Conventions in what the planned statements differ from those two.

## C02 — The headline "Exact factorisation" is not among the planned Lean statements and no reason is given, while 1.1, which is not a headline, is.

The Summary's four headlines are phase B from one clause (planned, 3.4(b)), the exact factorisation 1.3(d) (not planned), and the two failures (C01). The Formal-statements paragraph should say whether 1.3(d) is to be stated or why not (it needs starters, jobs and executions on top of the restated soups). 1.1(a), (b) and (d) are short lemmas on finite linear orders that follow from the Mathlib declarations named in the route; in an acceptance test they would read as padding, and the README keeps them as targets in any case.

## C03 — The computed instance in the Checks of 1.3 does not say which soup it is, so its values cannot be recomputed.

The Check gives 0, 1, 1, 7/4 and 0, 1, 1, 1 for "a soup with one coordinate of threshold 1, two keys, five rows, two processors, cap 3 and D = 2", without the charges, exponents, weights or keys of the rows. A reader cannot tell a wrong value from a right one. Give the five rows and the exterior charges, or state the Check without the values. The identity itself I confirmed independently (table below), and so the two negative controls.

## N01 — The Numbering paragraph of the Conventions and the forms "its §4(a)", "its §11" describe a numbering of the filed plan, not of any roadmap; once Part IX has section ids (R01) they go.

## N02 — "earlier in the merge order" in the Downstream consumers (lines 423 and 424) is a word of the process; "which this part continues" already says what a reader needs.

## Questions for the author

- The Route detail of 4.1 gives Part IX's (GA) and (MS) as "in full" and its (I3_φ) as "in full given its cost clauses". These are the filed statuses; was there any text of Part IX they were read against? I had none to open.

## Verified sound

**Sources (11 of 11 sampled sections).** The manifest's one key, OAI26lib, covers every cited file; the extraction given to me holds D/PhaseBOutput.lean only, and I read the other files from the same commit in the sources cache. All 229 declaration names of the Locator lines exist in the files named. I read the statements behind each sampled section: 1.1 (Sparse.Sorted.read, load_eq, unique, exists_sorted, the last with a finite C, as the README says); 1.2 (Starter.admits_iff, valid_iff, load_publicSum, public_bounds, grouped_bound; the three added coordinates are an option of a bit with count the added element, as 1.3 says); 1.3 (Starter.faithful, localize, aggregate_valid, val_eq, profile_card); 2.1 (Starter.slabs: size B(10^1400), width B(10000)); 2.2 (Stage, Stage.obtain_stage, which calls the compression hypothesis once, at (10^1400, peak − gap/2, 10000), so 2.2(e) and 3.4(b) are what the proof gives; bundle_near, value_near, bounds, bundle_eq); 3.1 (Stage.token, tokens_iff, good_iff, decode; a tile with no terminal has token charge 0); 3.2 (Stage.output: thresholds 0, 0, 1, 0 on the four blocks, cap Ω·B(1), offsets from one processor; charges_iff, value_eq); 3.3 (Stage.fast); 3.4 (Recut.stepFlavor returns the threshold of obtain_stage); 4.1 (no_patch in FF/NoPatch.lean supplies the seven class terms, then the four inputs, and D/Final.lean diagonal_impossible; FF/Exact.lean impossible applies no_patch); 4.2 (NoCrossing.assemblyStep, the private noCrossing of TensorHeight.lean, NoCrossing.assembled, hwAssembled). No locator was flagged by the author as unverified.

**Suppliers resolved (at main, or at the head of the open pull request that adds each).** NoPatchRuleByDiagonalization §§1.1–1.4, 2.1, 3.1–3.4, 4.1–4.3, 5.1, 5.2 (CP_φ in §3.4 is "for all p, z, t with t ≥ 100 there is T₀", so "CP_φ holds exactly when CP_φ(p, z, t) holds for all p, z and t ≥ 100" is right; its Check gives that the gate of a compression accepts (0, 0); its Downstream consumers name Part X for (I4_φ) and §5.2). ArithmeticTensorPricesPartII §8.1 (group sparsity is the number of keys plus the loads of the groups, so 1.2(d)'s 3·(1 + load) bound is right; type A asks at most B(10^950) rows of one key and cap N·B(10^1000 + 10^20); type B cap N·B(10^1000 − 10^899)). ArithmeticTensorPrices §5.1 (main). NoPatchRuleByDiagonalizationPartIV §§2.1 (lengths: the packet code has (B(10^200) + 4) + (a₀ + 2) bits, as 1.3 says), 3.5, 4.6, 6.4 (size (b + k + 6)⁴, width w + 10, |γ| ≤ 1), 7.4, and the other ids cited exist. NoPatchRuleByDiagonalizationPartV §§6.1, 6.2 ((iii) and (iv) with the hypotheses that 1.3 and 3.2 supply), 6.3 (the bound (#K·e·#Q + 1)^t used in 1.3(e)), 8.1. NoPatchRuleByDiagonalizationPartVI §§1.1 (with its Checks on D = 1 and A = 0) and 5.4(b). NoPatchRuleByDiagonalizationPartVII §§1.1, 1.3. NoPatchRuleByDiagonalizationPartVIII §§12.1, 13.1. NoPatchRuleByDiagonalizationPartII §§3.2(b), 4.3. PlanarPricesInPositiveCharacteristic §§2.4, 2.5, 3.2, 3.3. Not resolved: Parts III and IX (R01).

**Library.** Mathlib at the pin: `Fintype.orderIsoFinOfCardEq`, `Finset.sort`, `Finset.sortedLT_sort` in `Mathlib/Data/Finset/Sort.lean`; `StrictMono.orderIsoOfSurjective` in `Mathlib/Order/Hom/Set.lean`. The pinned Tau Ceti has no file mentioning soups or the patch rule. This lane does not elaborate, and a design has no `Suggested.lean`.

**Adversarial pass** (my own computations, exact arithmetic).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(c) and its Check | C = {0, 1, 2}, b = 0 and 1, every sorted list | lengths 0–3: 1, 6, 12, 8 lists, 27 summaries each once; 1, 12, 48, 64, 125 summaries each once | holds | none |
| 1.2(a) validity is admission | 300 random soups (2 coordinates, 5 rows, 2 keys, 2 processors, cap 3, D = 2, exponents in {−1, 0, 1}), every multiset of at most 5 rows, 4 inputs | the two predicates agree on every multiset | holds | none |
| 1.2(b) load | two rows of charge 1, exponent −1; rows of charges 1 and −1, exponent 0 | load 4 = 1 + 3; load 1 ≤ 0 + 3 | holds | none |
| 1.3(d) factorisation (headline) | the same 300 soups, dyadic and modulo 3, Q the largest grouped load | 2,400 comparisons, 0 mismatches, 1,958 nonzero values; for one soup: −13/4, −1/2, −3/4, 0 on both sides (dyadic), −1, 0, 0, 0 (modulo 3) | holds | none |
| 1.3(d) with Q lowered by 1 | same | 1,533 of 2,400 differ | the quota is sharp | none |
| 1.2 offsets from both processors | same | 1,561 of 2,400 differ | one processor is needed | none |
| 1.3(e), 2.1(b), Conventions | exponents | z₀ = 10^1000 − 5·10^899; gap/2 − 10^226 ≥ 1; gap/2 − 10^230 ≥ 1; z₀ + 1 ≤ peak − gap/10 | holds | none |
| 1.2(c), 2.1(a) | exponents | 10^950 + 10^200 < 10^960; 10^960 + 10^230 ≤ 10^1100; 4·10^1100 + 1 ≤ 10^1400; 81 < B(1) | holds | none |
| 2.2(c) | budget of the nearness calculus | Ω + 2 ≤ Ω·B(1); err(2) = 1/4; at most 2^Ω terms | holds | none |
| 2.2 empty profile | J = ∅ | left side ω_φ(0) = 1; bundle κ_φ(0, 0) = 1 | consistent | none |
| 3.1(b) token charges | n = 1, t₀ = 2: all 16 × 16 pairs (x, bits) | 0 pairs with x ≠ bits pass, 16 of 16 with x = bits pass; the README's swap: charge 1 at (0, 0, 0) | holds | none |
| 3.1(b) without the slot address | same | 20 pairs with x ≠ bits pass, the README's among them | the address is needed | none |
| socket-charge lemma (cited in 3.1) | 20,000 random multisets of at most 10 sockets over 3 keys | agreement in 20,000, of which 3,517 balanced | consistent | see R01 |
| 3.2 empty multiset | offsets −Q, −l(δ), thresholds 0 | valid exactly when A's empty multiset is and every l(δ) ≥ 0 | holds | none |
| 3.2(c) two jobs of one key | lengths 1 and 2 | key coordinate totals 2 > 1 | consistent | none |
| 3.4(b) (headline), caps | N·B(peak + 10^20) against N·B(z₀ + 1) | ratio B(10^20 + 5·10^899 − 1) | holds | none |
| 4.1(b) (headline) | the eleven rows | five resolve (Parts II, V, VIII and 3.4); six do not | unsupported as it stands | R01 |
| 4.2 (headline) | D = 1, A = 0 | both clauses of CR hold (Part VI §1.1, Checks) | consistent; inherits 4.1 | R01 |

3.2(e) I checked by reading, not by computation: every valid multiset of O splits by worker into emissions (3.2(d)), the split is unique (3.1(a)), and Part V §6.2(iii) applies with outer = allowed, inner = accepted.

**Downstream use.**

- Downstream use: (I4_φ), CP_φ implies PB_φ (NoPatchRuleByDiagonalization §4.3; the filed §9), 5 clauses: reading → NoPatchRuleByDiagonalization §1.1; CP_φ → its §3.4; soups small and fast of types A and B → ArithmeticTensorPricesPartII §8.1; values and 1/4-nearness → NoPatchRuleByDiagonalization §§3.1, 1.2; the implication → 3.4 here.
- Downstream use: PR_φ fails in every reading (NoPatchRuleByDiagonalization §5.2), 12 clauses: PR_φ → its §3.2; (OL), (SR) → Part II §§3.2(b), 4.3; (I1_φ) → Part V §8.1; (I2_φ) → Part VIII §13.1; (I4_φ) → 3.4; the assembly → NoPatchRuleByDiagonalization §5.1(b); (NS), (PC), (CS), (GA), (MS), (I3_φ) → no provider (R01).
- Downstream use: the crossing rule fails (ArithmeticTensorPricesPartII §8.1), 4 clauses: CR → Part VI §1.1; CR implies the dyadic patch rule → Part VI §5.4(b); the dyadic failure → 4.1 (R01); the two-error form → ArithmeticTensorPrices §5.1 with Part VI §1.1(a).
- In Lean: not attempted; elaboration is not available in this lane.

**Duplication and ownership.** The objects this roadmap defines (sorted packet lists, starters, jobs, profiles, stages, tiles, the output soup) occur in no roadmap on main or in an open pull request; the two closing statements have owners, which the README cites (C01 concerns the Lean plan only).

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartV, NoPatchRuleByDiagonalizationPartIV, NoPatchRuleByDiagonalizationPartVIII, PlanarPricesInPositiveCharacteristic; shared: the failure of the patch rule in every reading (owner NoPatchRuleByDiagonalization §5.2, cited and closed here), phase B as a named statement (owner NoPatchRuleByDiagonalization §§4.2, 4.3, proved here), the failure modulo m (owner PlanarPricesInPositiveCharacteristic §2.5, compared).

**Dependency check.**

```
candidate: NoPatchRuleByDiagonalizationPartX is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartVI (the intake inserts it when its design is accepted)
depcheck: 90 roadmaps, 382 edges, 0 problem(s)
```

**Section check** (pull-request numbers and commit ids left out of its last two lines).

```
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:234: NoPatchRuleByDiagonalizationPartIX Layer 4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:299: NoPatchRuleByDiagonalizationPartIX Layer 4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:379: NoPatchRuleByDiagonalizationPartIX Layer 11: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:379: NoPatchRuleByDiagonalizationPartIX Layer 1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:379: NoPatchRuleByDiagonalizationPartIX Layer 3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartIV, ArithmeticTensorPricesPartII, NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartV, NoPatchRuleByDiagonalizationPartII, NoPatchRuleByDiagonalizationPartVIII, NoPatchRuleByDiagonalizationPartVI
sections: 5 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line. The five lines are R01; they are not planned additions (the plan declares no gap).

**Completeness and form.** Eleven sections, each with a `*Needs:*` line, a locator and a Route detail; 38 Checks, all of which I found true, and each names a variant it excludes. The layers are named by their mathematics, and their order is forced: 1.3 needs 1.1 and 1.2, then 2.1, 2.2, 3.1, 3.2, 3.3, 3.4, 4.1, 4.2 each need the one before. No machine path, date or pull-request number in the README; no `gap:` token and no "must provide" line.

**Copyright.** I set eight passages of the README (the Summary's second paragraph, the introductions of Layers 1–3, the definitions of 1.2 and 3.2, steps 3 and 5 of the route of 3.1) beside the module and declaration comments of the four phase-B files and D/SocketCharge.lean; the library's comments are a few lines each, and no run of words is shared. Nothing is reused as it stands.

Source independence: 8 passages compared with 1 source, none shared; largest share OAI26lib, all 11 Locator lines; contents compared with the order of its four phase-B files: the sections follow them, and that order is the one the `*Needs:*` lines force (see Completeness), with scopes that the filed text sets; independent.

Research link: phase B is the last input of the diagonal argument of the formal library of the OpenAI Math Release (OpenAI, 2026), whose failure of the patch rule ArithmeticTensorPricesPartII and PlanarPricesInPositiveCharacteristic use towards statements on divisor classes of surfaces over finite fields and on Ш and rank over function fields; rests on the README's Summary and on OAI26lib.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"): the published-mathematics and importance tests are met by it, the headlines being carried by lean/OAI of openai/math (unrefereed, read at commit 25d68c0). Field: mathematics (combinatorics of tensor networks). Personal mathematics: the source's author is OpenAI, which matches no pull-request author.

Filed text: 11 sections compared; departures: none. (§§1–9 are carried with their clauses and statuses, with 1.1(d), 2.2(e) and 3.4(b) added beside them; §10 is carried as the citation of NoPatchRuleByDiagonalization §5.2 with the table and the assembly; §11 as stated, with its corollary cited to ArithmeticTensorPricesPartII §8.1; the citations of Parts III and IX are carried as filed, which is what R01 is about; the filed section numbers of PlanarPricesInPositiveCharacteristic follow that text to its present ids 2.4, 2.5, 3.2, 3.3.)

## Not verifiable

- Every statement and status attributed to NoPatchRuleByDiagonalizationPartIX: there is no text of it.
- NoPatchRuleByDiagonalizationPartIII beyond the three headings and statements I read in the board's history; its design is under repair and may renumber.
- The cost clauses of 2.1 and 3.3 beyond the inequalities their Checks name: they are outlines, and I did not recompute the library's remaining budget goals.
- The values of the computed instance of 1.3 (C03).
- Elaboration: not available in this lane.

## Source issues

- none

## For the human reviewers

- Order of work: this design cites Part IX (a filed target only) and Part III (a design twice returned for changes). No repair of this folder alone can settle R01; holding it until both have designs in the merge order is a decision for a person.
- Licence: the manifest records OAI26lib as Apache-2.0 on the publisher's repository; I did not open the repository's LICENSE file, and the Lean files read carry no licence header.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c46162ef63b14f45e2d2f82f211147a626fbf0b8", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartX", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
