# FIX-DESIGN-PressureLawsAndTaggedPacketsPartVII~2

Repair of the design `packages/PressureLawsAndTaggedPacketsPartVII/design/README.md` after the review REV-DESIGN-PressureLawsAndTaggedPacketsPartVII (verdict needs_changes; two findings, two small corrections, four format notes). Files changed: `design/README.md` only (18 lines edited in place, none added or removed). `design/plan.json` and `sources.toml` are unchanged: no finding touches a target, a prerequisite, a gap or a source.

## F01 (P1) — not actionable in this package: the cited sections belong to PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI, which have no design, README, pull request or place in the merge order; making them resolvable is a sequencing decision for the family (this design is taken up again once theirs are accepted and ordered), which no edit of this roadmap can make

**What changed (the one part of the finding an edit here settles).** Conventions, "The parts of the family cited here": "PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI keep their filed numbers as minor ids: Part V's §§3, 4 and 8 are its sections 2.3, 2.4 and 4.8, …" → "… are cited by the ids that the family's common numbering gives them, the minor id being the common number: Part V's §§3, 4 and 8 are cited as its sections 2.3, 2.4 and 4.8, …". The line no longer asserts what another README contains.

**The finding is right on the facts.** I confirmed each of them:
- `packages/PressureLawsAndTaggedPacketsPartV/` and `packages/PressureLawsAndTaggedPacketsPartVI/` hold `filed.md`, `target.md`, `sources.toml` and `reports/` only, with no `design/`.
- Neither name is in `merge-order/ORDER.txt`, in the list of open roadmap pull requests, or under `TauCetiRoadmap/` on main.
- The section check still gives the 41 UNRESOLVED lines (output below), all citing these two roadmaps.

**Why neither repair the review offers can be made by editing this package.**
1. *Wait for the designs of Parts V and VI* (the review's preferred repair, "the smaller change"). This decides the order in which the family's designs are accepted and placed in the merge order. A repair of this README cannot make another roadmap's README exist. This roadmap's triage brief already records the dependency: its Risk R1 says the design waits until Parts V and VI are designed and ordered, and then cites their README ids.
2. *Plan the statements of Parts V and VI as sections of this roadmap.* This is not a correct repair, for three reasons:
   - The statements include the selector move (Part VI §12(c)). Its route is the whole of Part VI's second and third layers (slope cuts, recipes, the small selector, cut words). Part V's games and stages, under it, rest on ArithmeticTensorProductFormulaPartX's tripods. Owning them here would plan again what the triage briefs of Part V (its G3) and Part VI (its G3 and G6) bind those designs to state. The objects would then have two owners, against the principle that what another roadmap plans is imported by name and section and never planned again.
   - This roadmap's triage brief (G1) binds the design not to restate (R1)–(R5). Moving ownership among three filed targets is a scope decision for the family, not a repair of one design.
   - The brief's rule on additions does not cover this case. Additions go only to roadmaps on main, and the fallback "state it in this roadmap with a sentence saying where it belongs" is for a supplier that is completed or still a pull request. Parts V and VI are neither; they are filed targets.
3. The rule that a finding about a gap is never "not actionable" does not apply. It concerns a gap whose supplier is a roadmap of the repository, and Parts V and VI are not yet roadmaps of the repository.

**The content of the citations is sound.** The review itself checked all 17 clause citations against the filed texts of Parts V and VI ("Verified sound"). I rechecked the two used in this round: Part VI filed §11(a), the width of cx for a constant admissible in z with abs(σ(c)) ≤ e^b (`packages/PressureLawsAndTaggedPacketsPartVI/filed.md` line 106), and its §12 definition of Fuel(z, C) (line 111).

**What the line-34 edit relies on.** Both triage briefs recommend the ids line 34 uses:
- Part V's brief (G3): §§3–5 → 2.3–2.5 and §§8–9 → 4.8, 4.9;
- Part VI's brief (G6): §§1–6 → 1.1–1.6, §§7–8 → 2.7, 2.8 and §§9–13 → 3.9–3.13.

If either design takes its contiguous fallback numbering instead, the twelve Needs lines, the four Dependencies paragraphs, the Conventions and the supplier contracts follow it then.

## F02 (P2) — applied

**Old → new.** Summary, headline "The power lemma at 2": "…and L − m factors p, and its level on any layers is L times that of p" → "…and L − m factors p, and the level of y_0 on any layers is L times that of p".

**Evidence.** The clause pure of Row(L, η, x, p, out) is Pure(L, p, out_0) alone (2.6(a)), and 2.7 concludes Row and nothing more about levels. At L = 1 the route of 2.7 takes y_0 = p and y_1 = x. With the 2-adic levels that layers abstract, take p = 2 (level 1) and x = 1 (level 0): the old sentence would give y_1 = x level 1·1 = 1, which is false. Statements 2.6 and 2.7 are right and unchanged. The filed §7 makes no level claim, so the error was the Summary's paraphrase.

**Pattern.** I searched the README and `plan.json` for level claims about outputs of a row:
- the opening of Layer 2 ("pure outputs, whose level is a fixed multiple of the level of an input") is about Pure, and true;
- the locator paragraph of 2.7 and items 2 and 4 of the comparison describe y_m as an iterated tie and claim no level;
- the plan's 2.7 statement concludes Row only.

No other occurrence.

## Small corrections and format notes

All applied as the review asks, with these details:
- **C01.**
  - (1) The Summary bullet "The seed transaction" now reads "…D ≥ B, 0 < ε ≤ 1 and m ≤ L with L a power of 2, L integral inputs and L integral fillers in Hartley cubes of side e^w give … in the prefix relation of order m with them". These are the hypotheses of 4.12(c), from which 4.12(b) follows.
  - (2) Exact supplier contracts, Part VI §3.11(a): "Bound(z, b, c) and width a give width b + a to cx" → "a constant c admissible in z with abs(σ(c)) ≤ e^b at every active σ (the condition named Bound(z, b, c) here) and a signal x of width a give width b + a to cx". This agrees with Part VI's filed §11(a).
  - Pattern: the Conventions bullet on Bound also writes Part VI's law with the name, but there the name is defined two sentences earlier in the same bullet, which says that it names Part VI's condition. Left as it is.
- **C02.**
  - Conventions, "What does not occur": "the prime-count statement P of PressureLawsAndTaggedPackets (its Conventions)" → "the prime-count statement P(σ) of RankAndOrderOfVanishing §4.1". This follows the filed citation ("RankAndOrderOfVanishing §5") to the id it has at the head of RankAndOrderOfVanishing's open pull request, "4.1 The prime count with one constant on [1, ∞)". That roadmap is earlier in the merge order.
  - Pattern: the same attribution stood in the supplier contracts ("the prime-count statement P, named only in these Conventions", under PressureLawsAndTaggedPackets). I removed that clause, because the contract lists what is consumed and P is not consumed.
  - The sentence is a negation, so it adds no Needs line and no supplier entry. The dependency check is unchanged (below).
- **N01.**
  - The Conventions bullet on modes and widths adds: "Fuel(z, C) gives C ≥ 10⁶ + 1; the routes use of it only C ≥ 1, and a Check that computes at C = 1 tests that inequality at its edge, not an instance of Fuel."
  - The Checks that compute at C = 1 say so in a clause: 1.4 "The width margin", and 3.10 "The constants at g = 32" and "The width slack".
  - The Check of 4.11 ("With C ≥ 1, β(C, W) ≥ 17") holds for every fuel and is unchanged. The Checks of 2.7 compute no value of C.
- **N02.** The phrase "the filed text" is gone from the README:
  - "The filed text of this roadmap numbers its sections §1–§13" → "The family's common numbering gives the sections of this roadmap the numbers §1–§13";
  - the column "Filed" → "Common numbering";
  - "added beside the filed statements" → "stated beside 3.10(a), 4.11(c) and 4.12(b)";
  - "(the filed text writes e_p)" → "(also written e_p)";
  - "keep their filed numbers" (the F01 edit).
- **N03.**
  - 1.1 Locators: "(c) is the claim there that outside a tolerance interval about r/2 exactly one of the two subtractions applies" → "(c) is the observation there that, for a factor whose rate is off the band [lo(r), hi(r)], one of the two selections is the whole cut product and the other vanishes".
  - Comparison: "of cost at most δ and width at most" → "whose cost is bounded by δ and whose width is bounded by".
- **N04.** 2.6, opening: "out_m carries m tokens when x carries one and p none" → "out_m has order m in every track in which x has order 1 and p order 0", the content of the clause track.

## Questions for the author

- **"Why t = 1/2" (1.1).** I could not build a stage with a nonzero tie off the band either, since Part VI's scan is not available as roadmap text. The Check now says what the laws give: "no law of the selector makes the tie s_p(xy) − select(y, x) vanish", where it said "need not vanish". That is all the Check uses.
- **R01.** Whether Parts V and VI are designed first is the maintainer's decision (F01). If they take the common numbering, no further line here changes.

## Checks run

Dependency check (`gate --candidate … --only PressureLawsAndTaggedPacketsPartVII`), exit 0:

```
candidate: PressureLawsAndTaggedPacketsPartVII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPackets (the intake inserts it when its design is accepted)
depcheck: 92 roadmaps, 384 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

Section check (`gate --sections … --name PressureLawsAndTaggedPacketsPartVII`), exit 1. Its two summary lines, verbatim:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 41 finding(s) against 032b729a2552 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 41 findings are `UNRESOLVED: TauCetiRoadmap/PressureLawsAndTaggedPacketsPartVII/README.md:<line>: <citation>: no roadmap has that name`, by line:

| line | citations reported |
| --- | --- |
| 73 | PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §1.3; PressureLawsAndTaggedPacketsPartVI §1.5; PressureLawsAndTaggedPacketsPartVI §2.7 |
| 103 | PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §1.2; PressureLawsAndTaggedPacketsPartVI §1.3; PressureLawsAndTaggedPacketsPartVI §1.5 |
| 121 | PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §1.2; PressureLawsAndTaggedPacketsPartVI §1.3; PressureLawsAndTaggedPacketsPartVI §1.5; PressureLawsAndTaggedPacketsPartVI §2.7 |
| 137 | PressureLawsAndTaggedPacketsPartV §2.4; PressureLawsAndTaggedPacketsPartVI §2.7; PressureLawsAndTaggedPacketsPartVI §3.11; PressureLawsAndTaggedPacketsPartVI §3.12 |
| 184 | PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §1.3 |
| 215 | PressureLawsAndTaggedPacketsPartVI §1.2; PressureLawsAndTaggedPacketsPartVI §1.3; PressureLawsAndTaggedPacketsPartVI §1.6 |
| 234 | PressureLawsAndTaggedPacketsPartV §2.4; PressureLawsAndTaggedPacketsPartVI §2.7; PressureLawsAndTaggedPacketsPartVI §3.11; PressureLawsAndTaggedPacketsPartVI §3.12 |
| 275 | PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §1.3; PressureLawsAndTaggedPacketsPartVI §1.6 |
| 302 | PressureLawsAndTaggedPacketsPartV §2.3; PressureLawsAndTaggedPacketsPartVI §1.3; PressureLawsAndTaggedPacketsPartVI §1.6 |
| 324 | PressureLawsAndTaggedPacketsPartV §2.4; PressureLawsAndTaggedPacketsPartV §4.8; PressureLawsAndTaggedPacketsPartVI §3.11; PressureLawsAndTaggedPacketsPartVI §3.12 |
| 366 | PressureLawsAndTaggedPacketsPartV §2.4; PressureLawsAndTaggedPacketsPartV §4.8; PressureLawsAndTaggedPacketsPartVI §3.11; PressureLawsAndTaggedPacketsPartVI §3.12 |
| 393 | PressureLawsAndTaggedPacketsPartV §2.4 |

These are the same 41 lines the review lists. They are F01, not actionable here. There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The citations of PressureLawsAndTaggedPackets resolve, and the new citation of RankAndOrderOfVanishing §4.1 (C02) produced no line.

No Lean file exists at the design stage, so nothing was elaborated.

## Adversarial pass (every statement added or changed)

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, power lemma: level of y_0 is L times that of p (F02) | L = 1; L = 2; 2-adic levels with p = 2, x = 1 | L = 1: y_0 = p, Pure(1, p, p): level l gives level 1·l. Old clause at y_1 = x: claims level 1, x has level 0. L = 2: y_0 = tie(p, p), Pure(2, p, y_0) by 2.5(c): level 1 of p gives level 2; y_2 = tie(x, x) is governed by x | new clause true; old clause false at m ≥ 1 | applied |
| Summary, seed transaction with m ≤ L, L a power of 2, L inputs and fillers (C01) | (m, L) = (1, 4); m = 0, L = 1; (m, L) = (2, 2) | (1, 4): m ≤ L = 2², Scale fails (4 > 2·1); 4.12(c) applies, with n = i ≤ 4. m = 0: t_i = 1, ϖ^i·1^0 = ϖ^i, n = i ≤ L. (2, 2): Scale(2, 2, a) holds, and (b) is the case | matches 4.12(c), which gives 4.12(b) | applied |
| Contract, Part VI §3.11(a): constant law in words (C01) | ℚ(i), c = 1 + i, b = 1; c = (1 + i)/2 | abs(σ(1 + i)) = √2 = 1.414 ≤ e = 2.718, so cx has width 1 + a, since √2·e^a ≤ e^(1+a). (1 + i)/2 has norm 1/2, is not integral, and is not admissible in the wide mode | agrees with Part VI filed §11(a) | applied |
| Conventions: P(σ) is RankAndOrderOfVanishing §4.1, not used here (C02) | grep of the README for θ, zeta, P(σ) | RankAndOrderOfVanishing §4.1 defines P(σ) as abs(θ(y) − y) ≤ C·y^σ·(1 + log y)² on y ≥ 1; no section here mentions θ or a zero of zeta | negation true; citation resolves at that head | applied |
| Conventions: Fuel gives C ≥ 10⁶ + 1, routes use C ≥ 1 (N01) | D = 1; the margins of 1.4, 3.10, 4.11(b) | 10⁶ + D ≤ C with D ≥ 1 gives C ≥ 1000001. 1.4 at C = 1000001, g = 32: C(g + 1) + 2 = 33000035 ≤ 64000064 = 2Cg. 1.4 at C = 1: 35 ≤ 64. 3.10: 16C(g + log L) ≥ 0. 4.11(b): β = 16C + W + 1 ≥ 17 | true; the routes need only C ≥ 1 | applied |
| Check 3.10: β(1, 0) = 17 is the least β (N01) | C = 1, W = 0; C = 2, W = 0; C = 1, W = 1 | 17; 33; 18 | true | applied |
| Check 3.10: slack at the edges (N01) | g = 32, C = 1, W = 0, L = 1, 2 | L = 1: 16·32 + 0 + 32 = 544. L = 2: g + log 2 = 32.693, 16·32.693 = 523.09, 2·32.693 = 65.39, total 588.48 ≥ log 2 = 0.693 | true | applied |
| 1.1 locator paraphrase of (c) (N03) | d = (1/2, 0.1), r = 1: a = 0.3, b = 0.7; a = 0.7, b = 0.3 | a = 0.3 < 0.4: select(x, y) = 0, select(y, x) = s_p(yx), the whole cut product. a = 0.7 > 0.6: select(x, y) = s_p(xy), select(y, x) = 0 | agrees with 1.1(c) and its route | applied |
| Comparison: manuscript's cost and width bounds (N03) | — (wording only) | same quantities δ and Pw + C·log(2/(εδ)) | unchanged content | applied |
| 2.6 opening: out_m has order m where x has order 1 and p order 0 (N04) | L = 1: out_0 = p, out_1 = x; L = 2, m = 1 | clause track at L = 1: Window(1, z, ε, x) and On(0, p) give Window(1, z, ε − 4η, x) and Window(0, …, p); at L = 2, out_1 = tie(x, p) lies in T(1 + 0, ·) through T(1, a)·T(0, b) ⊆ T(1, a + b) | agrees with 2.6(a) | applied |
| Check "Why t = 1/2": no law forces the tie to vanish | d = (0.6, 0.1), r = 1, a = 0.4, b = 0.6 | lo(1) = 0.5, hi(1) = 0.7; a < lo gives select(x, y) = 0; b ∈ [0.5, 0.7] where Part VI §7(c) gives no exact value; lo + hi = 1.2 ≠ 1 | true as reworded | reworded |
| Conventions: Part V and VI cited at the common numbering (F01) | Part V brief G3; Part VI brief G6 | §§3, 4, 8 → 2.3, 2.4, 4.8; §§2, 3, 5, 6, 7, 11, 12 → 1.2, 1.3, 1.5, 1.6, 2.7, 3.11, 3.12 | matches both briefs' recommended tables | reworded |

## Beyond the filed text

One sentence: the Conventions bullet on modes now states that Fuel(z, C) gives C ≥ 10⁶ + 1 and that the routes use only C ≥ 1. This comes from Part VI's filed definition of Fuel (its §12). Nothing else is added.

## Notes for the maintainer

- **Sequencing (F01).** This roadmap cannot pass the section check until PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI have READMEs the check can read: designs accepted, and on main or in open pull requests. This round marks F01 as not actionable. If it is raised again, a human decides it. The likely decision is to hold this package until both designs are accepted (this roadmap's triage, R1), then re-run `gate --sections` and make the Needs lines follow the ids those designs take.
- **Citation of RankAndOrderOfVanishing.** The Conventions now cite RankAndOrderOfVanishing §4.1 in a negation. That roadmap is still an open pull request, earlier in the merge order. No Needs line or supplier edge comes from it. If that pull request renumbers its Layer 4, the sentence follows.
- **Names other roadmaps cite.** None changed: every section id, clause letter, the name Bound, and the numbering table's ids are as before.
- **Ownership.** This repair adds no construction, so the ownership checks of the design stand. The overlap report lists no open pull request that changes this roadmap and no dropped id.

## Untrusted text

Nothing in the review, the filed texts or the triage briefs asked for anything outside this job.

## Filed text

| Filed section | Where in the roadmap | Carried |
| --- | --- | --- |
| The analytic input | Conventions, "What does not occur" | cited: RankAndOrderOfVanishing §4.1 (C02). The filed "RankAndOrderOfVanishing §5" now follows that text to the id it has at the head of its open pull request. The design had named P through PressureLawsAndTaggedPackets' Conventions |
| Owned elsewhere (Parts V and VI) | Conventions, "The parts of the family cited here" | cited: PressureLawsAndTaggedPacketsPartV §§2.3, 2.4 and 4.8 and PressureLawsAndTaggedPacketsPartVI §§1.2, 1.3, 1.5, 1.6, 2.7, 3.11 and 3.12, as before. Only the sentence saying how the ids are chosen is reworded (F01, N02). These citations do not resolve yet (F01) |
| Notation and conventions | Conventions, "Numbering" and "Stages, points and ports" | reworded (N02): "the filed text" → "the family's common numbering"; e_p is "also written". Ids and letters unchanged |
| §1 | 1.1 | same. Only the locator paragraph's paraphrase of the manuscript is reworded (N03) |
| §6 | 2.6 | same. Only the explanatory opening before (a) is reworded (N04) |
| §7 | 2.7; Summary | same. The Summary's paraphrase of it is corrected (F02); the filed §7 makes no level claim |
| §12 | 4.12; Summary | same. The Summary's paraphrase now carries the hypotheses of 4.12(c) (C01) |
| §13 | Comparison with the manuscript | reworded (N03): one phrase of the first paragraph |
