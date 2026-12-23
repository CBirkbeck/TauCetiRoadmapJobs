# FIX-DESIGN-NoPatchRuleByDiagonalizationPartIX~2

Repair of the design of `NoPatchRuleByDiagonalizationPartIX` after the review `REV-DESIGN-NoPatchRuleByDiagonalizationPartIX` (of 880e7a4). Files changed: `packages/NoPatchRuleByDiagonalizationPartIX/design/README.md` and `packages/NoPatchRuleByDiagonalizationPartIX/design/plan.json`. `sources.toml` is unchanged. Both findings are applied, along with the two small corrections and the format note. The adversarial table of the review calls the findings R01 and R02; they are F01 and F02 below.

## F01 (P2) — applied

Old: bare ids (`NoPatchRuleByDiagonalizationPartIII 1.2; …`) in 44 places, on the Needs lines of 2.1, 2.2, 3.1, 3.3, 5.4, 6.5, 7.1 and 7.2 and in the Dependencies of Layers 2, 3, 5, 6 and 7. New: signed lists, e.g. `NoPatchRuleByDiagonalizationPartIII §§1.2, 2.2, 7.1, 7.2 and 7.3` and `NoPatchRuleByDiagonalizationPartVII §§0.1 and 1.3`. The plan's Part III entry drops "cited in the family's bare form".

Verification:
- **Part III has advanced since the review.** Its design was accepted (board, REV-DESIGN~3), and its package was accepted and red-teamed (REV-PKG, RT~1, RT~2). It stands in the board's merge order on origin/main (line 562, after Part II and before Part VII). It is now an open content pull request: #8230 at 8427a1f, adding the folder.
- The section check reads Part III at that head and Part VII at #8160 (a61e54b), and reports 0 findings (output below). So both edges are now recorded and both resolve. The UNRESOLVED lines the review expected for Part III do not arise.
- **Part III at #8230.** I opened each of the nine cited sections there. They are word for word those of the board package README.
  - §1.2: parent labels in [M] × [4] and the parent test, with a root bit.
  - §2.1: rows for (M, t, u) and the sum check.
  - §2.2: the sum scheme for (M, B) with rows for (M, MB, MB + 1), so (M, 4M, 4M + 1) at B = 4. These are the sums in [4M + 1] of 2.1.
  - §5.1: Hit_C(i, k, d, x, β, μ), equal to Hit at C = 1024.
  - §6.1: masked environments.
  - §6.2: systems in block totals and their test. The round test of §7.2 is that test.
  - §7.1: headers in [M] × [M + 1] × [4M + 1] × [M]^1024, the 3074 statistics, counts, weights and the check.
  - §7.2: round labels, the round test and the merge key.
  - §7.3: labels for (M, t), the test for Q and the key κ_t. Under exactly 2a ≤ Q, 4Q ≤ 2^b, 1025^(4096b)·(4Q + 1) ≤ K and t = 4096b, on every finite port map with injective names in [M], it gives a separator scheme for (M, a, K) with at most (M + 2)^(t + 1 + 93248·t) labels, a finite alphabet.
  - Each section states what 2.1, 2.2, 3.1 and 3.3 use. This also answers the first of the review's questions for the author.
- **Part VII at #8160.** §0.1 holds (M1)–(M6); the README uses (M1) in 7.2, (M2) in 7.1 and (M3) in 5.4. §1.1 says the realisations of a configuration are panels with distinct sockets at distinct darts and that f is injective, as 7.2 uses. §1.3 says a nonzero balanced multiset with at most one root is a configuration at exactly one input, as 6.5(ii) uses.
- **Negative control.** In a scratch copy, the Needs ids were changed to `NoPatchRuleByDiagonalizationPartIII §7.97` (3.1) and `NoPatchRuleByDiagonalizationPartVII §§0.1 and 1.97` (6.5). The section check then reports `UNRESOLVED: … NoPatchRuleByDiagonalizationPartIII §7.97: not in the README` and `… NoPatchRuleByDiagonalizationPartVII §1.97: not in the README`. The signed ids are therefore read against the supplier heads.
- **Pattern.** No other bare citation of a roadmap id remains in the README; a scan for `<RoadmapName> <d>.<d>` finds none.

## F02 (P2) — applied

The finding is right. At a scale, 2L = 2^(10^6·T + 1) > 2^T = B(1), so 2^(B(1)) < 2^(2L) = D. Hence D + 2^(B(1)) < 2D, and the link "2D ≤ D + 2^(B(1))" is false at every scale. The filed §9 route has the correct argument; the false chain entered with the design's route of 0.4.

- Old: "(S2)–(S5): D ≤ 2D ≤ D + 2^(B(1)) ≤ 2D + 2^(B(1)) ≤ 3·2^(2L) ≤ 2^(2L+2), since D = 2^(2L) and B(1) ≤ 2L".
- New: "(S2)–(S5): each of D, 2D, D + 2^(B(1)) and 2D + 2^(B(1)) is at most 2D + 2^(B(1)) ≤ 3·2^(2L) ≤ 2^(2L+2), since D = 2^(2L) and 2^(B(1)) ≤ 2^(2L), as B(1) ≤ 2L". The clause "and 2L + 2 ≤ B(10^9)" is unchanged.

No stated inequality changes. The pattern was searched for: the 9.3 route ("exponents at most D + 2^(B(1)) and charges at most 2D + 2^(B(1)) … by (S4) and (S5)") and the 9.3 Check ("D + 2^(B(1)) ≤ 2^(2L) + 2^(2L)") use the true direction. plan.json carries no routes.

## Small corrections and the format note

- **C01, applied, and extended to Part III.** "planned" was removed before NoPatchRuleByDiagonalizationPartVII in the Conventions (Multisets), the Dependencies of Layers 5, 6 and 7, Scope and ownership, and its supplier contract ("A planned roadmap:").
  - I removed it before NoPatchRuleByDiagonalizationPartIII too: in the Summary, the opening of Layer 2, the Dependencies of Layers 2 and 3, Scope and ownership (twice) and its supplier contract. The review's reason for keeping it there, that Part III "exists as a roadmap nowhere yet", no longer holds. Part III is now an open roadmap pull request in the board's merge order, so the reason C01 gives for Part VII applies to it too.
  - "planned" stays for NoPatchRuleByDiagonalizationPartX, a consumer with no design yet.
- **C02, applied.** The 7.2 Check now reads "… which for n ≥ 2 need not be wirings". The instance is the contents c_p(j, k) = [k = 0] at every p and j (at n = 2: c_p(j, 0) = 1, c_p(j, 1) = 0). They satisfy the unreversed constraint, while a wiring asks c_p(j, 0) = c_(ν(p,j))(j, n − 1), here 1 = 0. Contents constant in k satisfy both.
  - I used the instance for every n ≥ 2 rather than for n = 2 alone, because n = B(peak) at a scale. The plan's test `reversal` says the same.
- **N01, applied.** The definitions of the pulse and the socket charge move from the opening of Layer 4 into 4.1, as its first paragraph ("Define the *pulse* …"). The opening keeps the setting (records, sockets, κ̄, e_κ). 5.3 now cites the socket charge as "(4.1)" instead of "(Layer 4)".
  - 4.2, 4.3, 5.3, 5.4 and 10.1 already list 4.1, directly or through 4.2, on their Needs lines. The plan's statement of 4.1 now opens with the two definitions.

## Questions for the author (answered, no edit)

- *Part III's ids and §7.3.* Answered under F01: the ids are as cited at #8230 (8427a1f), and §7.3 states the scheme under exactly those hypotheses, for injective names in [M], with a finite alphabet.
- *The random-sample Checks of 4.1 and 4.3.* Kept as they are. The statements they test are proved (4.1 by its route, 4.3 by its route and the library), and the exhaustive Checks next to them (the edge in 4.3, the two records in 4.1) can be recomputed. The brief forbids deleting a Check kept as a sanity check unless it is false.

## Checks

**Plan validator** (`lanes.design.validate_plan`, `design_summary`): `[]`; "design of NoPatchRuleByDiagonalizationPartIX: 12 layers, 37 targets, 33 tests, 0 gaps".

**Dependency check**, with the brief's command (the job's `merge-order/ORDER.txt`):

    candidate: NoPatchRuleByDiagonalizationPartIX is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartV (the intake inserts it when its design is accepted)
    note: supplier NoPatchRuleByDiagonalizationPartIII of NoPatchRuleByDiagonalizationPartIX is not in the merge order; it must be inserted before NoPatchRuleByDiagonalizationPartIX
    depcheck: 91 roadmaps, 387 edges, 0 problem(s)

No UPWARD and no CYCLE line. The `note:` comes from the job's copy of the merge order, which predates Part III's insertion. The board's merge order on origin/main has Part III at line 562. With that file in place of the job's copy, the same command gives:

    candidate: NoPatchRuleByDiagonalizationPartIX is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartV (the intake inserts it when its design is accepted)
    depcheck: 91 roadmaps, 388 edges, 0 problem(s)

**Section check:**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartV (#8014 at a594509)
    sections: 0 finding(s) against 03ac9faff584 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Part III and Part VII are now among the suppliers read; before the repair they were absent from that list. The negative control is under F01.

**Sign check** (the worker's `depgraph.sign_problems`, run locally): 0 problems on the repaired README. It also gave 0 on the bare form, which is why the lost edges went unnoticed.

No Lean file exists at the design stage, so nothing was elaborated.

## Adversarial pass on the changed text

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.4 route, (S2)–(S5), new chain | a scale: D = 2^(2L), 2L = 2^(10^6·T + 1), B(1) = 2^T, T > 10^5000 | B(1) = 2^T ≤ 2^(10^6·T + 1) = 2L, so 2^(B(1)) ≤ D; 2D + 2^(B(1)) ≤ 3·2^(2L) < 2^(2L+2); 2L + 2 = 2^(10^6·T+1) + 2 ≤ 2^(10^9·T) = Q₉ | holds | F02 |
| 0.4 route, old link 2D ≤ D + 2^(B(1)) | the scale above; a toy with exponents T = 1, L = 2: D = 16, B(1) = 2 | toy: 2D = 32 > D + 2^(B(1)) = 20, while 2D + 2^(B(1)) = 36 ≤ 3·16 = 48 ≤ 64 = 2^(2L+2); at a scale 2^(B(1)) < D, so D + 2^(B(1)) < 2D | old link false; new chain true | F02 |
| 7.2 Check, reversal | every content of the cube for (L, n) = (1, 1), (1, 2), (1, 3), (2, 2), enumerated | wirings / unreversed / both: 2/2/2, 4/4/2, 8/8/4, 256/256/16; c_p(j, k) = [k = 0]: unreversed yes and wiring no for n = 2, 3; constant contents in both | the sets differ for n ≥ 2 and agree for n = 1; "need not be" is right, "are not" was too strong | C02 |
| 4.1 definitions, moved | κ = (a, b) with a ≠ b; κ = (c, c) | pulse(a, b) = e_(a,b) − e_(b,a), load 2, and pulse(b, a) is its negative; pulse(c, c) = e_(c,c) − e_(c,c) = 0 | as stated in the API of 4.1 | N01 |
| 4.1 Checks, after the move | the records (a,b),(b,a),(c,c),(c,c) and (a,b),(a,b),(b,a),(c,c) | charges 0 everywhere; 2 − 1 = 1 at (a, b) | unchanged, true | none |
| 2.1 and 2.2 citations of Part III | sections at #8230, against the uses | §2.2 rows at B = 4: σ, τ ∈ [4M + 1], as 2.1; §7.1 header ranges [M] × [M + 1] × [4M + 1] × [M]^1024, as 2.1; §5.1 Hit_C at C = 1024 has the six arguments of 2.2(viii); §7.2 round label (header, (a_s)_s) over 3074 statistics, as 2.1 | each states what is used | F01 |
| 3.1 and 3.3 citation of Part III §7.3 | the hypotheses at (M°, a°, K°): 2a° ≤ Q°, 4Q° ≤ 2^(b°), 1025^(4096·b°)·(4Q° + 1) ≤ K° | §7.3 asks exactly these three, with t = 4096b, and these are (M2), (M3) and (M4) of 0.1 | matches | F01 |
| 5.4, 6.5, 7.1 and 7.2 citations of Part VII | §§0.1, 1.1, 1.3 at #8160 | (M3) lifting along p (5.4(ii)); (M2) bijection (7.1(ii)); (M1) enumeration (7.2); panels with distinct sockets (7.2(iii)); exactly one x (6.5(ii)) | each states what is used | F01 |

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Part III §§1(b), 3(a), 7(a), 8, 9, 10 (citations in §2, §3 and the "Notions" paragraph) | NoPatchRuleByDiagonalizationPartIII §§1.2, 2.1–2.2, 5.1, 6.1–6.2, 7.1–7.2, 7.3, read at its open head | moved: the filed lettered ids follow Part III's text to its ids; now signed on Needs lines and in Dependencies (F01) |
| Part VII §1, (M1)–(M5) (citations in §§5–7) | NoPatchRuleByDiagonalizationPartVII §§0.1, 1.1, 1.3 | moved; now signed on Needs lines and in Dependencies (F01) |
| §9(a)–(c) | 9.1–9.3; the 18 inequalities in 0.4 | same; only the route of 0.4 is corrected (F02), back to the argument of the filed §9 route; no statement changed |
| §4(a) | 4.1 | same; the definitions of pulse and socket charge now stand in 4.1 (N01) |
| §7(b) | 7.2 | same; only the added Check on the reversal is reworded (C02) |

## Beyond the filed text

- The 7.2 Check now carries the instance c_p(j, k) = [k = 0] and the remark on constant contents (C02).

## For the maintainer

- **Order.** NoPatchRuleByDiagonalizationPartIX consumes NoPatchRuleByDiagonalizationPartIII (open content pull request #8230) and NoPatchRuleByDiagonalizationPartVII (#8160), both new-folder pull requests. The tools now see both edges.
  - The job's copy of the merge order lacks Part III, hence the depcheck `note:`. The board's merge order on origin/main has Part III at line 562, and the depcheck against it gives 0 problems with the placement after Part V.
- **Ids.** No section, layer or name of this roadmap changed id. Other roadmaps cite this one by §§1(c), 3(c), 4(a)–(b) and so on (the Numbering convention), and those keep their places.
- No supplier statement changed and no gap was added.
