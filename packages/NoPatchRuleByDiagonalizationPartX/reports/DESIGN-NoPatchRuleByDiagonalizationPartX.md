# Design report: NoPatchRuleByDiagonalizationPartX

## What the design covers

`packages/NoPatchRuleByDiagonalizationPartX/design/README.md` and `design/plan.json` plan the tenth and last part of NoPatchRuleByDiagonalization (parent). It has four layers and eleven sections, one for each numbered section of the filed text, with 38 Checks.

- **Layer 1, profiles.** 1.1 sorted packet lists, filed §1, with the general form (d) over any linear order (triage G2). 1.2 starters and public sums, filed §2. 1.3 jobs, profiles and the exact factorisation A_φ(x) = Σ_J ω_φ(temperature J)·Π factor(j), with the count 2^Ω, filed §3.
- **Layer 2, slabs and the compressed stage.** 2.1 one slab per job length, filed §4; its cost clauses are an outline. 2.2 the stage of a starter and the 1/4-nearness, filed §5. The added clause (e) says one clause CP_φ(10^1400, z₀, 10000) suffices (triage G1).
- **Layer 3, the output soup and phase B.** 3.1 decorated records and decoding, filed §6. 3.2 the output soup, with O_φ(x) = value(x), filed §7. 3.3 its fastness of type B, filed §8, an outline. 3.4 phase B, filed §9: (a) is (I4_φ) as filed, and the added (b) is the form from one clause (G1).
- **Layer 4, the final statements.** 4.1 closes NoPatchRuleByDiagonalization §5.2, filed §10: a table discharges the eleven named statements, and Part I §5.1(b) does the assembly. 4.2 closes the failure of CR and, through NoPatchRuleByDiagonalizationPartVI §1.1(a), the statement of ArithmeticTensorPricesPartII §8.1, filed §11. Following triage C4, neither failure is restated as a statement of this part. Both are cited as the statements they close, and `Suggested.lean` is to state them as acceptance tests whose docstrings name their homes.

The supplier ids were re-read at the heads the section check uses:

| Supplier | Head | Sections cited |
| --- | --- | --- |
| Part I | #7807 at 665c444 | 1.1–1.4, 2.1, 3.1–3.4, 4.1–4.3, 5.1, 5.2 |
| Part II | #7944 at 43e69c7 | 3.2(b), 4.3 |
| Part IV | #7992 at ebd31d1 | 1.3, 1.4, 1.8, 2.1–2.3, 3.3–3.5, 4.1–4.3, 4.5, 4.6, 6.4, 7.4, 8.2 |
| Part V | #8014 at a594509 | 6.1–6.3, 8.1 |
| Part VI | #8013 at 65875e2 | 1.1, 5.4(b) |
| Part VIII | #8049 at 843b75d | 12.1, 13.1 |
| AP2 | #6991 at 571f6d5 | §8.1 |
| PP | #7654 | 2.4, 2.5, 3.2, 3.3 (comparison only) |
| ArithmeticTensorPrices | main | §5.1 |
| Part VII | accepted board design on board main, merge order line 559 | 1.1, 1.3 (bare form, as Part VIII cites it) |
| Part III | board design 401b81e5, round 2 | 2.4, 3.4, 7.4 (bare form) |
| Part IX | triaged only, no design | its lettered §§1(c), 3(c), 4(a), 4(b), 11, by layer |

All Part I, IV, V, VI and VIII texts were re-fetched with `roadmaps show` just before the final gate run, and they were identical to the copies read.

## Library reads (OAI26lib at 25d68c0, from the worker's sources cache)

- **Read in full, with their proofs:** PhaseBProfile, PhaseBSlabs, PhaseBRows, PhaseBOutput (the statement part, plus the declaration list of the cost part) and SocketCharge.
- **Read for the cited declarations:** Final, Flavor, GrammarSpec (Compression, HasCompression), Soup (Valid, sparsity, SmallA, SmallB) and FF/NoPatch.
- **Checked by declaration** (extraction line = file line + 4):
  - HasOpenLift.assemblyStep (DiskRouting:384) and SparseGenus.assemblyStep (:834);
  - HasNames.assemblyStep (SeparatorTree:495), HasPanelCert.assemblyStep (DiskPanel:301) and HasSeparator.assemblyStep (SeparatorConstruction:93);
  - Numeric.assemblyStep (SeparatorNumeric:28) and HasMeso.assemblyStep (SeparatorMeso:81);
  - Host.stepFlavor (HostSimulate:453), PatchImpliesCompression.stepFlavor (GrammarStep:705) and CompressionImpliesPhaseA.stepFlavor (PhaseA:139);
  - CrossingImpliesPatch.assemblyStep (PatchFinish:233);
  - FF/Exact.lean impossible (:159), which applies no_patch at the residue flavour;
  - TensorHeight.lean noCrossing (:37).
- **Facts confirmed:**
  - Stage.obtain_stage calls the compression hypothesis once, at (10^1400, recutIndex, 10000). This is G1.
  - Recut.stepFlavor builds a starter from the soup, its smallness and its fast data, then a stage, then the output soup.
  - The four phase-B files contain 9 + 18 + 0 + 35 = 62 `diag_bound` goals, as filed.

## Adversarial pass

Exponents are written in powers of B(1) = 2^T. Every inequality was checked in log₂ with exact integers at the least admissible T (T = 10^5000 + 1), and each one only gets easier as T grows. The computations are pure-Python scripts of this job: one for the exponent budgets, one brute-force test of 1.2–1.3 on a toy soup, and one for the sorted-list, token and socket checks.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(c) sorted lists | C = {0,1,2}, b = 0 and b = 1, all lists; n = 0 | b = 0: lists of lengths 0–3 number 1, 6, 12, 8; the 27 summaries are {−1,0,1}³, each once. b = 1: 1 + 12 + 48 + 64 = 125 = 5³, each vector once. Every load equals the length. | holds | Check added |
| 1.1 variant: zero amounts allowed | ((c, 0)) against () | both have summary 0, with lengths 1 and 0 | the variant breaks (a) and (b) | non-example Check |
| 1.1 variant: c_0 ≤ c_1 | ((c,1),(c,1)) | summary 2·e_c, entry 2 ≠ a_0 = 1 | the variant breaks (a) | non-example Check |
| 1.1(d) general C | C = ℤ, q of finite support | route by `Finset.sort`, strictly increasing (`Finset.sortedLT_sort`, Mathlib/Data/Finset/Sort.lean:141) | holds; the library's exists_sorted needs a finite C | (d) added (G2) |
| 1.2(a) validity ⟺ admission | toy soup (1 coordinate, θ = 1, 5 rows, 2 processors, cap 3, D = 2), every multiset of size ≤ 5, all 4 inputs | equivalence holds on every multiset | holds | none |
| 1.2(a) sign at negexp | e(μ) = −D − 1 | correct sign: −e(μ) = D + 1 > D, refused. Wrong sign: e(μ) = −D − 1 ≤ D, admitted. | the wrong sign loses −D ≤ e(μ) | non-example Check |
| 1.2(a) offsets supplied once | offsets from both toy processors | both sides of 1.3(d): 0 vs −3/16, 1 vs 3/8, 1 vs 3/8, 7/4 vs 15/16 | the variant breaks the identity at 4 of 4 inputs | non-example Check |
| 1.2(b) load bound | rows (c: 1, e: −1)×2; rows (c: ±1, e: 0) | load 4 = 1 + 3 (attained); load 1 < 0 + 3 | holds | Check |
| 1.2(c) | μ = 0; exponents | π(0) has load 0, so μ ≠ 0 is needed. log₂(b₀·B(10^200)) + 1 = (10^950 + 10^200)·T + 1 < 10^960·T. log₂(b₀·k·2^k) ≤ 3·B(10^200) < B(10^220). | holds | Checks |
| 1.2(d) grouped load ≤ Q | toy: largest grouped load over valid multisets | 8. With Q = 8, 1.3(d) holds at all inputs; with Q = 7 it fails at 1 of 4. | the quota is needed | Check |
| 1.3(a) faithfulness | variant with no sortedness clause | lists ((a,1),(a′,1)) and ((a′,1),(a,1)) of one key share executions | that variant is not faithful | non-example Check |
| 1.3(c)–(d) factorisation | toy above, dyadic and modulo 3 | dyadic: A(x) = 0, 1, 1, 7/4 and profile sum = 0, 1, 1, 7/4. Mod 3: 0, 1, 1, 1 on both sides. | holds | Check |
| 1.3 empty profile | J = ∅ | ω_φ(0)·1 = 1, the term of the empty multiset | holds | Check |
| 1.3(e) count | exponents | the bracket is ≤ 4·B(10^225) ≤ B(10^226); log₂3 + (peak − gap + 10^226)·T < z₀·T | holds | Check |
| 1.3(e) packet length | B(10^200) + 4 + a₀ + 2 | ≤ 4·B(10^220) ≤ B(10^225) | holds | none |
| 2.1(a) size and width | (terminals + B(10^1100) + 6)^4 | terminals ≤ B(10^960 + 10^230) ≤ B(10^1100). 81·B(4·10^1100) < B(4·10^1100 + 1), since 4·log₂3 ≈ 6.34 < T. 4·10^1100 + 1 ≤ 10^1400. B(1000) + 10 ≤ B(10000). | holds | Check |
| 2.1 degenerate | n = 0 | terminals(0) = t₀ ≥ 1, the terminal the compression property asks for | holds | Check |
| 2.1(b) | Q·t₀ against Ω | log₂3 + (peak − gap + 10^230)·T < z₀·T | holds | Check |
| 2.1 word | key + packet codes | B(10^200) + B(10^225) ≤ B(10^230) = t₀ | holds | Check |
| 2.2(a)/(e) | t = 10000 ≥ 100 | CP_φ gives the one clause; obtain_stage uses only that clause | holds | (e) added (G1) |
| 2.2(b) on J = ∅ | gate acceptance of (0, 0) | the left side is 1. bundle = κ_φ(0, 0) = 1, because 1 is not err-near 0, so every compression's gate accepts (0, 0) (Part I 3.4, Checks). | consistent | Check |
| 2.2(c) | budget | Ω + 2 ≤ Ω·B(1) since Ω, B(1) ≥ 2; err(2) = 1/4 | holds | none |
| 2.2 modulo m | ω_φ(e) = [e = 0] | only temperature 0 and exponent 0 contribute | holds | Check |
| 3.1(b) token check | n = 1, t₀ = 2, all 16 inputs x | only x = bits(j) passes. With bits swapped at position 0: charge 1 at (0,0,0), but 0 everywhere without the slot address. | holds; the address is needed | Check |
| 3.1 socket lemma (cited) | 3,000 random multisets, ≤ 10 sockets over 3 keys | balance ⟺ all charges ≤ 0 in every case; (κ, κ) has charge 0 | consistent with the cited lemma | Check |
| 3.1(d) roots ≤ 1 | {r, r} of a one-record kit | balanced, 2 roots, a configuration at no x (Part VII 1.1, Checks) | the hypothesis is needed | Check |
| 3.2(a) cap | z₀ + 1 against peak − gap/10 | 10^1000 − 5·10^899 + 1 ≤ 10^1000 − 10^899 | holds | Check |
| 3.2(c) distinct workers, repeated key | two jobs of one key, lengths 1 and 2 | the key coordinate totals 2 > 1: invalid; the profile is not allowed | consistent; the key coordinates are needed | Check |
| 3.2 empty multiset | offsets −Q, −l(δ) against threshold 0 | valid ⟺ A's empty multiset is valid ∧ every l(δ) ≥ 0, which matches (c) at J = ∅ | holds | Check |
| 3.3 cost exponents | tiles, short presentations, queries, Δ ∪ {∗}, offsets | 10^960·T + B(10100) < B(20000); 3(B(20000) + 3) < B(21000); 2t₀ ≤ B(10^240); B(1) + 1 ≤ B(2); log₂ cap ≤ 2·B(10^6) < B(10^200); log₂ D = 2·B(10^6) < B(10^200) | holds | Check |
| 3.4 caps | type A cap against type B cap | ratio B(10^20 + 5·10^899 − 1) | holds | Check |
| 3.4 thresholds | formal statements | stepFlavor returns obtain_stage's T, which is h's T at one triple | holds | Check |
| 4.1 m = 1 | modulus 1 | |1 − 1·1| = 0, so (iv) fails (Part I 1.2, Checks) | excluded by the definition of reading | Check |
| 4.1 class use | the table | (SR) serves (I2_φ) and (I3_φ); (NS) enters only via (PC) and (GA) only via (MS), the library terms taking them as instance arguments | holds | Check |
| 4.2 | D = 1 and A = 0 | both are trivially satisfiable (Part VI 1.1, Checks), so the failure lies at D ≥ 2 and A ≥ 1 | consistent | Check |

The general items of the pass:

- **Context.** No `Suggested.lean` is written at the design stage. The Formal statements convention fixes the reading as a parameter, and no class or input is a hypothesis of 4.1(b) or 4.2.
- **Generality.** 1.1 covers every linear order (G2). The phase-B statements need one clause of CP_φ (G1). Readings beyond the two appear only as a Comparison remark, as the triage decided, and the README checks that remark: the route uses no property of ω_φ, and the nearness calculus holds for every modulus μ > 0.
- **Imported lemmas.**
  - Part V 6.2(iv) needs J and every St(j) finite: jobs are capsules over finite sets, and executions are tapes over finite sets.
  - Part V 6.2(iii) needs the same finiteness for configurations: a configuration has no repeated record (Part I 3.4).
  - Part IV 6.4 needs |γ| ≤ 1: a product of weights in {−1, 0, 1}.
  - Part VII 1.3 needs m nonzero, balanced and with at most one root, all of which 3.1 supplies.
  - Part V 6.3 needs finite K and Q: the keys of a soup and the packets.
- **Duplication.** The pinned Tau Ceti has no Soup, PatchRule or patch-rule text (grep of TauCeti/*.lean: no file). The pinned Mathlib has the order-isomorphism and sorting lemmas cited in 1.1 and nothing on soups.

## Notions moved down from later roadmaps

None. The clause CP_φ(p, z, t) is defined in 2.2 as this part's own notation: it is the compression property of NoPatchRuleByDiagonalization §3.4 at one triple.

## Proposed Part IIs

None.

## Gaps

`plan.json` has no gaps.

The section check refuses five filed citations, all of NoPatchRuleByDiagonalizationPartIX (Layers 1, 3, 4 and 11). That roadmap has been triaged (board, TARGET #40917, `part-ii`) but has no design, no pull request and no merge-order line. Its triage lists exactly these statements as its own targets: 1(c) (GA), 3(c) (MS), 4(a)–(b) (socket charges) and 11 ((I3_φ)). Following the filed-text rule, I record them here as supplier gaps on NoPatchRuleByDiagonalizationPartIX, in the sections its design will give them.

I did not make them `plan.json` gap entries. A package must turn every plan gap into a supplier addition or a section of its own, and neither is possible for a roadmap that is not on main. The family ownership the filed text fixes ("Not in this part: … (Parts II, III, V, VIII, IX)") forbids stating them here. Once Part IX's design exists, its section ids replace the layer citations. Part III (board design, not in the merge order) is cited in the bare form at its design ids 2.4, 3.4 and 7.4, as NoPatchRuleByDiagonalizationPartVIII cites Part VII, and the section check accepts it.

**Merge order.** The dependency check cannot see Parts III and IX, so it places this roadmap right after NoPatchRuleByDiagonalizationPartVI. The intake must also place it after NoPatchRuleByDiagonalizationPartIII and NoPatchRuleByDiagonalizationPartIX. Part VII, at line 559, is already before Part VI.

## Sources I could not read

None. Every file is read at commit 25d68c0 from the worker's cache, under the single key OAI26lib (author-page, certified). No `needs-references.toml` request is made.

## Ownership against open pull requests

Checked with `roadmaps grep` on main and at every open head:

- `output soup`, `socket charge` and `sorted packet`: no match anywhere.
- `small and fast of type B`: only ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, NoPatchRuleByDiagonalization and NoPatchRuleByDiagonalizationPartV, all suppliers cited as such.
- `Recut`: only the family's suppliers, plus unrelated PROGRESS text of CombinatorialHeegaardFloer.

`roadmaps overlaps NoPatchRuleByDiagonalizationPartX`: no roadmap of that name exists on main or in a pull request, so there is no second copy and no dropped id. This part's own definitions (packets, jobs, profiles, starters, stages, tiles, rows, the output soup) have no owner elsewhere. The homonyms "stage", "tile", "colour", "packet", "quota" and "volume" in the sibling parts are kept apart in Conventions (triage C8).

## Dependency check

```
candidate: NoPatchRuleByDiagonalizationPartX is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartVI (the intake inserts it when its design is accepted)
depcheck: 86 roadmaps, 351 edges, 0 problem(s)
```

## Section check

```
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:234: NoPatchRuleByDiagonalizationPartIX Layer 4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:299: NoPatchRuleByDiagonalizationPartIX Layer 4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:379: NoPatchRuleByDiagonalizationPartIX Layer 11: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:379: NoPatchRuleByDiagonalizationPartIX Layer 1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:379: NoPatchRuleByDiagonalizationPartIX Layer 3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartV (#8014 at a594509); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartVI (#8013 at 65875e2)
sections: 5 finding(s) against 4753833a3f21 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All five lines are the Part IX citations described under Gaps; there is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

`roadmaps resolve` lists the same Part IX citation and the prose citation of NoPatchRuleByDiagonalizationPartIII §2.4 (line 365, the table of 4.1), both board-only. It reports no Lean name missing.

This brief gives no Lean command, so the Mathlib names were checked in the pinned source instead:
- `Fintype.orderIsoFinOfCardEq`: Data/Finset/Sort.lean:348.
- `Finset.sort`: :34, in namespace Finset.
- `Finset.sortedLT_sort`: :141.
- `StrictMono.orderIsoOfSurjective`: Order/Hom/Set.lean:160, in namespace StrictMono.

The worker's own scans (process residue, private paths, LaTeX, PR numbers, long fences, dropped names) found nothing.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §1 Sorted packet lists | 1.1(a)–(c) | same; (d) added (G2) |
| §2 Starters and public coordinates | 1.2(a)–(d) | same |
| §3 Jobs, profiles and the factorisation | 1.3(a)–(e) | same |
| §4 One slab per job length | 2.1(a)–(b), with the cost-clause outline | same; status (a) in full given the outline, (b) in full |
| §5 The compressed stage | 2.2(a)–(d) | same; (e) added (G1) |
| §6 Decorated records and their decoding | 3.1(a)–(d) | same. The Lemma is cited: NoPatchRuleByDiagonalizationPartIX §4(a), its route and status there. The section check refuses this citation (Part IX has no design); recorded as a supplier gap above. |
| §7 The output soup | 3.2(a)–(e) | same |
| §8 The output soup is fast | 3.3 | same, an outline. The use of Part IX §4(b) is refused by the section check, as for §6. |
| §9 Phase B | 3.4(a) | same; (b) added (G1). The Uses paragraph became a Comparison (triage C5), with PP's ids corrected; see Doubts. |
| §10 The patch rule fails | 4.1 | cited: NoPatchRuleByDiagonalization §5.2 (the statement is that section's, closed here with no hypothesis); the eleven discharges in 4.1(a), the assembly in 4.1(b). Part IX's rows (§§1(c), 3(c), 11) are refused by the section check, as for §6. |
| §11 The crossing rule fails | 4.2 | cited: ArithmeticTensorPricesPartII §8.1 for the corollary (the failure of the two-error crossing rule); the failure of CR is the closure through NoPatchRuleByDiagonalizationPartVI §5.4(b) |

How the cited statements differ from the filed ones:
- **§10.** NoPatchRuleByDiagonalization §5.2 states "for every reading φ, PR_φ fails", word for word the filed theorem. Its own route rests on the inputs of AP2 §8.1 and PP 2.4–2.5, which those sections state with locators and outlines only. 4.1 gives the route with every named statement proved in the family.
- **§11.** AP2 §8.1 states the failure of the two-error crossing rule of ArithmeticTensorPrices §5.1. The filed theorem is the failure of CR with integer errors, and the two are equivalent by NoPatchRuleByDiagonalizationPartVI §1.1(a). 4.2 states the CR form as the closure and the AP2 form as its corollary.

The citations of other parts follow each text to the id it has now:
- **Part I.** Filed §§1–13 map to design ids 1.1–5.2. The table in target.md was re-checked at 665c444; the mappings used are §1(c) → 1.2(b), §2 → 1.3, §3 → 1.4, §5 → AP2 §8.1 and 3.1, §6(c) → 3.2, §7 → 3.3/3.4, §§9–11 → 4.1–4.3 and §12 → 5.1/5.2.
- **Part II.** §3(d) → 3.2(b); §5(c) → 4.3.
- **Part III.** §3(c) → 2.4; §5 → 3.4; §10 → 7.4.
- **Part IV.** §N(x) → N.m: 1.4, 1.8, 2.1–2.3, 3.3–3.5, 4.2, 4.3, 4.5, 4.6, 6.4, 7.4, 8.2. The filed "§4 (load)" → 4.6.
- **Part V.** §6(a), (b), (c) → 6.1, 6.2, 6.3; §8 → 8.1.
- **Part VI.** §1(b) → 1.1; §14(b) → 5.4(b).
- **Part VII.** §1(a), (c) → 1.1, 1.3.
- **Part VIII.** §§12, 13 → 12.1, 13.1.
- **PP.** §1(b) → 2.4; §1(c) → 2.5; §2(a) → 3.2; §2(b) → 3.3.

The end goal of "Why it matters" opens the Summary in my own words.

## Beyond the filed text

- 1.1(d): sorted lists over any linear order, for finitely supported vectors (triage G2).
- The clause CP_φ(p, z, t), and 2.2(e) and 3.4(b): phase B from that one clause at (10^1400, z₀, 10000) (G1).
- The Checks added to the filed ones:
  - the sorted-list counts for b = 0, 1 and the two non-examples;
  - the negexp sign, the offsets supplied once, and the two load cases;
  - the requirement μ ≠ 0;
  - the non-faithful variant without sorting, and the computed toy factorisation with its two negative controls;
  - the slot address of the token check, exhaustive at n = 1, t₀ = 2;
  - two roots, and the socket-lemma test;
  - jobs of one key with distinct workers;
  - the computed cap inequalities;
  - fast data of type A are fast data of type B;
  - the threshold and cap Checks of 3.4;
  - the modulus-2 Checks of 3.4 and 4.1, and the D = 1 / A = 0 Check of 4.2.
- The Comparisons of 3.4, 4.1 and 4.2. They replace the filed "could cite" Uses (C5), carry PP's current ids, and remark that phase B holds for every exponent weight and modulus.
- The Conventions on homonyms and on the lettered numbering, the Downstream consumers, the Scope and ownership, and the Exact supplier contracts.

## Doubts about the filed text

- **Plain slips, corrected.**
  - The filed PP ids are stale: §1(b) is PP 2.4, §1(c) is 2.5, §2(a) is 3.2, §2(b) is 3.3, and "PP §2" in the §11 Check is PP Layer 3.
  - §9's Uses says that AP2 §8.1(e) and PP "§1(b)(e_m)" state the implication "with locators only". AP2 §8.1(e) does, but PP 2.4 gives a route outline naming the library's step. The Comparison of 3.4 says so.
- **Status I could not open: Part IX.** The filed statuses of Part IX ("§§1(c) and 3(c): T1; §11: T1 given its cost clauses") are carried as filed in the Route detail of 4.1. Part IX has no design to check them against; its triage plans in-full routes for 1(c), 3(c) and 4(a)–(b) and outlines for its cost clauses.
- **Library line numbers.** The line anchors of the filed Source lines are those of commit 25d68c0, where the triage checked all of them. Following triage C7, the README cites files and declarations, not lines.
- No filed statement was found false.
