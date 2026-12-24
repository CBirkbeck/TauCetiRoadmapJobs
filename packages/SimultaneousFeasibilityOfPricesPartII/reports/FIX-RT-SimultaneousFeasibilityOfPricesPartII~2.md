# FIX-RT-SimultaneousFeasibilityOfPricesPartII~2

Pass a returned `needs_changes` with one finding (P2), one small correction and one format note. Pass b returned `accepted` with one small correction and three format notes. No two items overlap. I settled each item on the mathematics, against the README, the source library at commit 25d68c0 and the gates. Only `packages/SimultaneousFeasibilityOfPricesPartII/README.md` changed. `Suggested.lean`, `additions.json`, the unit under `additions/`, `design/plan.json`, `metadata.toml` and `sources.toml` are unchanged.

## RT-SimultaneousFeasibilityOfPricesPartII~2a/F01 (P2) — applied

3.8 route: "errors `1/T^300 + vol/G^60` lie below 1/M and below the slack" → Cut's two rate clauses have error `≤ 1/T^300 ≤ 1/M` (a witness's rate clause has no volume term); its two absorption clauses have error `≤ 1/T^300 + vol/G^60 ≤ slack(vol)`. Matches theorem `cut`, OAI26lib Quote/Aligned.lean lines 119–150. No other occurrence.

## RT-SimultaneousFeasibilityOfPricesPartII~2a/C01 (small correction) — applied

Numbering: "a clause added for a general form … 1.2(i), 1.3(b), 3.9(c) and 4.11(f)" → "a clause this roadmap adds … 1.2(i), 1.3(b), 2.5(d)–(e), 3.9(c) and 4.11(f), of which 1.3(b), 3.9(c) and 4.11(f) are general forms". Checked against the filed letters: §2 (a)–(h), §3 none, §5 (a)–(c), §9 (a)–(b), §11 (a)–(e).

## RT-SimultaneousFeasibilityOfPricesPartII~2a/N01 (format note) — applied

0.10 uses Clamp (0.7(a)) in (b) and (f): its Needs line and the Layer 0 Dependencies now list 0.7. Same pattern: 0.18(e) states a bound under Clamp, so 0.18 also needs 0.7. The section check reports no cycle.

## RT-SimultaneousFeasibilityOfPricesPartII~2b/C01 (small correction) — applied

Check of 0.8: "*The volume bound is attained.*" → "*When the volume bound is attained.*" With a colour of mass 1, 0.6(c) gives a key of volume M and M seeds give M^2; with all masses 0, every good lot has volume 0. Supporting edits: 0.8 needs 0.6, and 0.1(a) states that isomorphic shapes have equal volume.

## RT-SimultaneousFeasibilityOfPricesPartII~2b/N01 (format note) — applied differently

Added: 0.19 → 0.12, 5.13 → 0.17; same pattern: 5.13 → 0.19, 5.14 → 1.2, 5.16 → 0.17. Disputed for 0.4: 0.9 needs 0.4 and 0.19 needs 0.9, so either addition makes a cycle. A scratch section check printed `CYCLE: …0.4 -> …0.9 -> …0.4`. The Check's "(0.9(d))" and "(0.19(b))" are prose forward pointers and stay.

## RT-SimultaneousFeasibilityOfPricesPartII~2b/N02 (format note) — applied

Locator of 0.2: added `Catalog.Fork.depth` (the depth of a fork that 0.2(b) defines) and `Catalog.Fork.depth_child` (each child has that depth) after `Catalog.Tok.depth`. Both are in OAI26lib, EllipticRank/Gems/Token.lean at 25d68c0, lines 166 and 171.

## RT-SimultaneousFeasibilityOfPricesPartII~2b/N03 (format note) — applied

No edit is asked of this package, and none was made. The note is right: the unit carries both statements that the base part's triage plans for ConvexAnalysisAndDuality Layer 1, so whichever roadmap is written second cites §1.5 and adds nothing (see For the maintainer).

## Checks run

- **Elaboration.** I ran `lake env lean packages/SimultaneousFeasibilityOfPricesPartII/Suggested.lean` from the content checkout. The only messages are the two `declaration uses 'sorry'` warnings (lines 82 and 96), in about 3 s. The file is unchanged this round, so the elaborated types are those of the worker's `signatures.md`, and they agree with README 3.9(c), which is also unchanged.
- **Dependency check:** `depcheck: 113 roadmaps, 508 edges, 0 problem(s)`. There is no UPWARD, CYCLE or moved line.
- **Section check:**
  - `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)`
  - `sections: 0 finding(s) against 9f030c76cf5e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- **Needs scan.** A scratch script listed every id of this roadmap cited in a section's body but missing from its Needs line. After the edits, the only ids left are forward pointers whose addition would make a cycle: 0.2 → 2.6, 0.4 → 0.9 and 0.19, 0.18 → 0.20. There is also one range in prose (5.17, "1.1–5.16").

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PressureLawsAndTaggedPackets §1.6 | yes, "1.6 Reads, tests and recoverability", at the head of its open pull request (4300cfd) | yes: tests as multisets of exact reads, ex(d, f) in reveals | citation unchanged; 0.1(a) gains a sentence on volumes |
| 0.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes: the order on tests, retiming and shifting of reads | citation unchanged; Needs gains §0.7 |
| 0.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, "1.1 Consequences of the flow laws", clause (o), at its open head (80c867c) | yes: transitivity of ≤, sums, shifts, ex(d, f) ≤ T iff T determines f at depth d | citation unchanged |

The other changed sections (0.8, 0.18, 0.19, 3.8, 5.13, 5.14, 5.16) cite no other roadmap.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 3.8 route, rate clauses of Cut | vol = 0, 1, M | proj clause: `1/T^400 + 1/T^500` (witness rate, stamp error); sum clause: `3/T^400 + 2/T^500` (rkey sum bound, two stamp errors, two witness rates); both ≤ `1/T^300 ≤ 1/M`, since T = M^J ≥ M | true for every vol | new sentence |
| 3.8 route, absorption clauses | vol = 1; vol = M | minusK: `vol/G^60 + 2/T^400`; minusI: `vol/G^60 + 1/T^400 + 1/T^500`; at vol = M: `M/G^60 + 2/T^400 ≤ 1/M + M/G`; old claim "below 1/M" at vol = 1: `1/G^60 > 1/G^64 ≥ 1/M`, false | new text true, old text false | new sentence |
| 0.1(a), isomorphic shapes have equal volume | colours c, c′ of masses 1, 2, one slot each; m = 1 | the indicator 1_c kills Sig(β) and not Sig(α), so there is no 𝕜-isomorphism, and volumes 1 ≠ 2 agree with that; with m = 1 every Sig is trivial and all shapes are isomorphic, so m > 1 is needed and the grid has it | true | added sentence and route |
| 0.8 Check | one colour of mass 1, M slots; all masses 0 | `vol = M ≤ M`, so the seed is good (depth 0 ≤ J) and the lot of M seeds has `M·M = M^2`; all masses 0 give total volume 0 < M^2 | true | Check reworded |
| Numbering clause list | filed letters of §§1–17 against the README | added clauses: 1.2(i), 1.3(b), 2.5(d), 2.5(e), 3.9(c), 4.11(f); the general forms are 1.3(b), 3.9(c), 4.11(f) | matches | list corrected |
| Needs additions (0.8, 0.10, 0.18, 0.19, 5.13, 5.14, 5.16) | section graph | every added id precedes its section in build order; the section check reports 0 findings; adding 0.9 to 0.4 gives a CYCLE (scratch run) | acyclic | Needs and Dependencies |

## For the maintainer

- **One id, two planned adders.** As before, ConvexAnalysisAndDuality §1.5 is also planned by the base part SimultaneousFeasibilityOfPrices. The unit here carries both statements, so the roadmap written second cites it (RT~2b/N03).
- **Names.** No name another roadmap cites has changed, and no Lean name has changed.
- **Ownership against open pull requests.** This round adds only one statement, the equal volume of isomorphic shapes in 0.1(a). It belongs with the base part's shapes, like the rest of 0.1, and is not a new object.

## Beyond the filed text

- The sentence in 0.1(a) that isomorphic shapes have equal volume, with its route. The filed text lists shapes and volumes among the Part I objects.
- The reworded Check of 0.8.

## Doubts about the filed text

None.

## Filed text

| filed section | where in the roadmap | outcome |
| --- | --- | --- |
| §8, Route (a): "Cut from the witnesses at x (errors 1/T^300 + vol/G^60, below 1/M and slack)" | 3.8, route of (a) | corrected: RT-SimultaneousFeasibilityOfPricesPartII~2a/F01. The rate clauses have error ≤ 1/T^300 ≤ 1/M and the absorption clauses ≤ 1/T^300 + vol/G^60 ≤ slack(vol). The statement of 3.8(a) is as filed |
| §13, Needs | 5.13 | same statements; the Needs line also lists 0.17 (Part I §17) and 0.19 (Part I §19) |
| §14, Needs | 5.14 | same statements; the Needs line also lists 1.2 (§2) |
| §16, Needs | 5.16 | same statements; the Needs line also lists 0.17 (Part I §17) |
| "Owned elsewhere and not restated, in Part I" (shapes, volumes; Clamp; bookkeeping; substitution) | 0.1, 0.8, 0.10, 0.18, 0.19 | reworded: 0.1(a) adds iso-invariance of volume; the Check of 0.8 is reworded; Needs lines only for 0.10, 0.18 and 0.19 |
