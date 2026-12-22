# FIX-DESIGN-NoPatchRuleByDiagonalizationPartVIII~2

Repair of the design of NoPatchRuleByDiagonalizationPartVIII after the review REV-DESIGN-NoPatchRuleByDiagonalizationPartVIII (head 407c559). The review raised two findings (F01, F02), three small corrections (C01–C03) and four format notes (N01–N04). Both findings, all three corrections and three of the notes are applied; one note is disputed (N02). Files changed: `packages/NoPatchRuleByDiagonalizationPartVIII/design/README.md` and `packages/NoPatchRuleByDiagonalizationPartVIII/design/plan.json`. `sources.toml` is unchanged: no new source is cited.

## F01 (P2) — applied

The filed citations of Part III now name Part III's sections, at the ids of its board design (head c1f131f): filed §3(c) (NS) is its 2.4, §5 (PC) is its 3.4, and §10 (the separator and (CS)) is its 7.3 and 7.4.

- Check of 12.1. Old: "With the separator schemes of PlanarPricesInPositiveCharacteristic §2.2(e) at shrink ρ = 12a, K = …". New: "With the separator schemes of NoPatchRuleByDiagonalizationPartIII §7.4, whose constant at a shrink s is 1025^(32768s)·(8s + 1), as PlanarPricesInPositiveCharacteristic §2.2(e) records, taken at s = ρ = 12a, K = …".
- Comparison of 13.1. Old: "in the planned NoPatchRuleByDiagonalizationPartIII, which writes the routes of (PC) … and of (CS)". New: "in NoPatchRuleByDiagonalizationPartIII §3.4 for (PC), given the class (NS) of its §2.4 (…PlanarPricesInPositiveCharacteristic §2.2(c)), and §7.4 for (CS)".
- Supplier contracts: a new subsection `From TauCetiRoadmap.NoPatchRuleByDiagonalizationPartIII` names §§2.4, 3.4 and 7.4. They are compared in 13.1, and §7.4 is read at shrink 12a in the Check of 12.1. No statement rests on them.

As the review asks, no Needs line changes. These sections are used only in a Check and a Comparison.

**Evidence.**
- Part III's 7.4 takes Q = 2a, b = 8a and K = 1025^(32768a)·(8a + 1).
- Its 7.3 Check "A larger shrink" gives K = 1025^(393216a)·(96a + 1) at shrink 12a.
- Its 3.4(b) gives (PC) given (NS), and its 2.4 is (NS), which it identifies with PlanarPricesInPositiveCharacteristic §2.2(c).
- Recomputed: 32768·12 = 393216 and 8·12a + 1 = 96a + 1. At a = 2, 786432 and 193. log₂ K = 7865435.0416, and log₁₀ K = 2367731.88, so K has about 2.37·10^6 digits. Unchanged.

**Pattern.** Part III was also named without sections in two more places, now fixed:
- "Not in this part" now reads "NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4 for (NS), (PC) and (CS)".
- "Stated by other roadmaps" has a new bullet for NoPatchRuleByDiagonalizationPartIII, a comparison only.

In plan.json, the 12.1 test `threshold` cites Part III §7.4, and a supplier entry for Part III was added. No other occurrence of PlanarPricesInPositiveCharacteristic §2.2(e) stood in for Part III. Conventions and Layer 2 cite §2.2(e) for the definition of separator schemes, as the filed notions paragraph does through Part I §10(a), and that is kept.

## F02 (P2) — applied

Old (9.2): "Neither (i) nor (ii) uses that Γ is sound, and (i) does not use w ≥ 1." New: "Neither 9.2 nor 9.3 uses that Γ is sound, and 9.2(i) does not use w ≥ 1." This is the filed sentence of §9(b) in the design's numbering ((b) = 9.2, (c) = 9.3). The plan.json statement of 9.2 carries the same sentence.

**Evidence.** These are the declarations of the Locator lines in OAI26lib (GrammarStep.lean, extraction of the worker):
- `Step.budgeted` (line 204) takes `hw : 0 < w`, the terminal bound, `N ≤ a·N′` and `depth w N ≤ S`, and no `GateOK`.
- `Step.bounds` (196) takes no `GateOK` either.
- `Step.descend` (186) takes neither `GateOK` nor `hw`.
- `Step.fiber` (143) and `Step.near` (228) take `hg : GateOK G S`.
- The section variables (lines 70, 107, 184, 194) carry no soundness hypothesis.

The mathematics agrees. The neg and exp coordinates of Γ⁺ have slopes −1 and 1 of their own, so 5.4(ii) reads the clauses of Clip from ex_Γ(j, c) = j + c(τ) whatever g(τ) is. The 5.4 witness (c(τ) = −3, j = 1, e = −1) gives the same values for any slope of Γ at τ.

## C01 (small correction) — applied

Every bare citation `NoPatchRuleByDiagonalization 3.3` on a Needs line or in a Dependencies paragraph is now `NoPatchRuleByDiagonalization §3.3`. That is 46 lines, and the name is still repeated before each id. The section check now reads them against the open head: "citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); …", with 0 findings.

I checked the ids cited (§§1.1, 1.2, 1.3, 2.1, 2.3, 3.2, 3.3, 3.4, 4.1, 4.3) against that head (`roadmaps show NoPatchRuleByDiagonalization`). All exist with the content used; for example, §2.1 defines panels with b terminals.

The bare citations of NoPatchRuleByDiagonalizationPartVII and NoPatchRuleByDiagonalizationPartII stay as they are. Both are board texts, so their signed form does not resolve.

## C02 (small correction) — applied

The Conventions bullet "Formal statements" now says the following:
- The Lean file states the headlines of the Summary that simple definitions reach: 13.1 with 13.2, and 4.4 with its dyadic form 4.3.
- Beside them it states 12.1 (the threshold that 13.1 consumes) and 0.1.
- The reset (2.3) and one round (9.3, 9.4) are not stated. Their statements need cut decks with their full kits and readiness, refinements, and correct catalogs with their outputs (NoPatchRuleByDiagonalizationPartVII §§3.1, 4.1, 9.1, 12.1–12.3). These are heavy definitions of the calculus of records, absent from Mathlib and Tau Ceti at the pins.
- 4.2, 5.4 and 8.2 are called integer-arithmetic lemmas and are README targets only.
- "the extended gate, tariffs" leaves the list of restated definitions, since no remaining Lean statement uses them.

## C03 (small correction) — applied

Old: "*The smallest parameters.* At (a, K, M) = (2, 1, 0): …". New: "*The smallest parameters of the plan.* At (a, K, M) = (2, 1, 0), the least parameters with a = 2^(p+1), the case the plan uses (10.1): … The least parameters that 5.1 allows are (1, 1, 0), with q = 8, β = 384 and γ = 768."

The values were recomputed: at (1, 1, 0), q = 4·1·2 = 8, β = 48·8 = 384 and γ = 768. They agree with the review. The plan.json test `smallest` carries the same text.

## N01 (format note) — applied

The clause ": the statements the filed text lists as (G1)–(G10)" is dropped from the NoPatchRuleByDiagonalizationPartVII bullet of Scope and ownership.

## N02 (format note) — disputed

The random-instance Checks of 4.2, 4.3, 4.4 and 5.4, and the exhaustive ranges of 6.3 and 10.1, are kept with their counts. Each states its range exactly, so a reader can rerun a test over the same range. The ranges of 6.3 (1,029 cases) and 10.1 (5,184 values, plus the 604, 333 and 72 cases) are exhaustive and repeatable as they stand. The counts are true, and they say how much was tested.

The brief does not allow deleting a statement kept as a sanity check unless it is false. Dropping only the counts would make the Checks less informative, not clearer. Each of these Checks already sits beside an explicit witness that names the wrong variant, as the note says. Nothing is changed.

## N03 (format note) — applied

- Conventions: "NoPatchRuleByDiagonalizationPartVII §§1.1, 2.1–2.4, …" becomes "§§1.1, 2.1, 2.2, 2.4, …". §2.3 (fibres over one realisation) is used by no section.
- Part VII §7.1 (boundaries of a width) is the object that 9.1's route sums over. It is now on 9.1's Needs line and in its Dependencies sentence. It also has a contract line ("§7.1: boundaries of a width, over which the factorised weight is summed (9.1)") and appears in the Part VII bullet of Scope and ownership. This is the filed (G8) "Part VII §7(a)".
- Mathlib names on Needs lines:
  - 1.5 adds `Nat.card`;
  - 4.3 adds `Finset.abs_sum_le_sum_abs`;
  - 7.5 adds `Finset.abs_sum_le_sum_abs`;
  - 9.1 adds `Fintype.prod_sigma`.
  The Dependencies sentences of 1.5, 7.5 and 9.1 now end "and Mathlib", and the contract gives the file of `Nat.card` (`Mathlib/SetTheory/Cardinal/Finite.lean`). All four names were opened at the pin.
- plan.json: 1.5 and 9.1 gain these prerequisites (4.3 and 7.5 had them already), and Part VII's supplier entry gains §7.1.

## N04 (format note) — applied

9.4's Needs line becomes "1.4, 1.5, 5.3, 9.1, 9.2; NoPatchRuleByDiagonalization §1.2; NoPatchRuleByDiagonalization §3.4; …". Its statement uses budgets (1.4), the extended gate (5.3) and bundle values (Part I §3.4).

**Pattern** (the other sections of Layer 9 whose statements reach their objects only through other sections):
- 9.1 adds 5.3 (κ of Γ⁺) and Part I §3.4 (κ, acceptance).
- 9.2 adds 1.4 (bill, volume), 5.1 (depth), 5.3 and Part I §3.4.
- 9.3 adds 5.1 (depth) and 5.3.

The Dependencies paragraph of Layer 9 and the plan.json prerequisites follow. Every added item was already a need of a need, so the section check stays at 0 findings and no cycle appears.

## Checks

Dependency check (as the brief gives it):

    candidate: NoPatchRuleByDiagonalizationPartVIII is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
    depcheck: 79 roadmaps, 286 edges, 0 problem(s)

No UPWARD and no CYCLE line. The check was rerun on two scratch copies of the merge order:
- with NoPatchRuleByDiagonalizationPartIII inserted after Part II: "checked as if placed after NoPatchRuleByDiagonalizationPartIII … 0 problem(s)";
- with NoPatchRuleByDiagonalizationPartVII inserted there: "checked as if placed after NoPatchRuleByDiagonalizationPartVII … 0 problem(s)".

So the check reads Part III as a supplier once Part III is ordered (see the maintainer notes).

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
    sections: 0 finding(s) against 73b98a177be7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Other checks:
- `validate_plan`: `[]`. `design_summary`: "design of NoPatchRuleByDiagonalizationPartVIII: 14 layers, 44 targets, 47 tests, 1 gap (1 for suppliers)", unchanged.
- The worker's citation-sign check (`depgraph.sign_problems`, run locally): `[]`.
- `roadmaps resolve`: the leads are the board-only suppliers NoPatchRuleByDiagonalizationPartII §3.3, NoPatchRuleByDiagonalizationPartVII and NoPatchRuleByDiagonalizationPartIII §7.4. Each was checked against its board text (Part III at c1f131f, Part VII at be706bc), so these are false positives.
- No Lean file exists at the design stage, so there was nothing to elaborate and no `#check` pass.

## Citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 12.1 (Check) | NoPatchRuleByDiagonalizationPartIII §7.4 | board design c1f131f | yes: K = 1025^(32768a)·(8a + 1) at shrink a; at 12a its 7.3 Check gives 1025^(393216a)·(96a + 1) | prose only |
| 13.1 (Comparison) | NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4, 7.4 | same | yes: (NS); (PC) given (NS); (CS) | prose only |
| 9.1 | NoPatchRuleByDiagonalizationPartVII §7.1 | board design be706bc | yes: boundaries of width l and their number | Needs |
| 9.1, 9.2, 9.4 | NoPatchRuleByDiagonalization §3.4 | #7807 at 665c444 | yes: cost gates, acceptance, exponent, κ, bundle values | Needs |
| every Needs line | NoPatchRuleByDiagonalization §§1.1–4.3 (signed) | #7807 at 665c444 | yes, as in the review's table | form only |

## Adversarial pass (changed statements)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 9.2 remark, 9.3 without soundness | Γ with slope 2 at τ (not sound); the 5.4 witness c(τ) = −3, j = 1, e = −1, w = 1, N = 5 | acceptance at neg: 3 − 1 = 2 ≤ 10λ; at exp: −3 − 1 + 1 = −3 ≤ 0; ex = 1 − 3 − 1 = −3, independent of g(τ); library: no GateOK in budgeted, bounds, descend | holds | sentence restored |
| 9.2(i) without w ≥ 1 | w = 0 | `Step.descend` has no `hw`; 5.4(ii) holds at w = 0 (only 5.4(iii) needs w ≥ 1) | holds | none |
| 5.1 Check | (1, 1, 0); (2, 1, 0) | q 8, β 384, γ 768, λ 172068864; q 16, β 1536, γ 3072, λ 688275456, η 4228764401664 | values right | label fixed |
| 12.1 Check | Part III 7.4 at s = 12a, a = 2 | 32768·24 = 786432; 8·24 + 1 = 193; log₂ K = 7865435.0416; log₁₀ K = 2367731.88 | holds | citation only |
| 13.1 Comparison | Part III 3.4(b), 2.4, 7.4 | (PC) given (NS); (NS) = PlanarPricesInPositiveCharacteristic §2.2(c); (CS) with the constant above | holds | citation only |
| Needs of 9.1–9.4 | the objects of each statement | Γ⁺ (5.3) in all four; depth (5.1) in 9.2, 9.3; bill and volume (1.4) in 9.2, 9.4; κ and BV (Part I §3.4) in 9.1, 9.2, 9.4 | each a need of a need; section check 0 | Needs extended |
| C02 Lean plan | carriers of 2.3, 9.3, 9.4 | cut decks, full kits, refinements, catalogs, outputs: no declaration in Mathlib or Tau Ceti at the pins (Tau Ceti has no kits or port maps) | not statable with simple definitions | Conventions |

## For the maintainer

- **Ordering after Part III.** NoPatchRuleByDiagonalizationPartIII is now named in the supplier contracts (comparison only). Once Part III is in the merge order, the dependency check reads it as a supplier of this roadmap. Part III must therefore be inserted before this roadmap, as NoPatchRuleByDiagonalizationPartVII must (the review's note for the humans). If Part VIII is accepted and inserted first, a later insertion of Part III or Part VII after Part II would give an UPWARD edge. Part III names this roadmap only among its downstream consumers, so there is no cycle.
- **Numbering.** The Part III citations follow its unaccepted design (head c1f131f), and the Part VII citations follow its design at be706bc. If either renumbers, these citations follow.
- No name that other roadmaps cite changed. No section id changed.

## Beyond the filed text

- The Part III contract subsection and the Part III bullet in Scope and ownership: citations of what the filed text names, by section.
- The second sentence of the 5.1 Check (the values at (1, 1, 0)).
- The Mathlib names and the extra own needs on the Needs lines of 1.5, 4.3, 7.5 and 9.1–9.4.
- The rewritten Lean plan in Conventions, saying which headlines are not stated and why.

## Doubts about the filed text

- None new.
- The filed §13 lists "Part III §§3(c), 5, 10" on its Needs line. No step of the route uses them, so they stay in the Comparison of 13.1 as in the design, now with Part III's design ids.

## Suspicious passages

None in the inputs read.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| Notions of Parts I–III: "the separator scheme of Part III §10, with K = 1025^(32768a)·(8a + 1) at shrink a" | 12.1 Check; contracts, From NoPatchRuleByDiagonalizationPartIII | cited: NoPatchRuleByDiagonalizationPartIII §7.4 (filed Part III §10 is its 7.3–7.4); the citation follows Part III to its design ids, replacing the earlier PlanarPricesInPositiveCharacteristic §2.2(e), which is kept as the place that records the constant |
| From Part VII: (G8) Part VII §§7(a), 11 | Conventions; 9.1 Needs; contracts | cited: NoPatchRuleByDiagonalizationPartVII §7.1 now on 9.1's Needs line; §2.3 (no filed tool) leaves the Conventions list |
| §1(e) | 1.5 | same (Needs line gains Mathlib `Nat.card`) |
| §4(c) | 4.3 | same (Needs line gains Mathlib `Finset.abs_sum_le_sum_abs`) |
| §7(e) | 7.5 | same (Needs line gains Mathlib `Finset.abs_sum_le_sum_abs`) |
| §9(a) | 9.1 | same (Needs line extended) |
| §9(b), with "Neither (b) nor (c) uses that Γ is sound, and (b)(i) does not use w ≥ 1" | 9.2 | same: the filed sentence restored in the design's numbering (F02) |
| §9(c) | 9.3 | same (Needs line extended) |
| §9(d) | 9.4 | same (Needs line extended) |
| §12, Needs "Part III §10 (the constant, for the remark)" | 12.1 Check | cited: NoPatchRuleByDiagonalizationPartIII §7.4, in the Check (the remark), not on the Needs line, as the design had it |
| §13, "Part III §5 (PC, given (NS) of Part III §3(c)) and §10 (CS)" and Needs "Part III §§3(c), 5, 10" | 13.1 Comparison; contracts | cited: NoPatchRuleByDiagonalizationPartIII §3.4, §2.4 and §7.4 |
| Not in this part: "the classes … (NS), (PC), (CS) (Part III)" | Scope and ownership, "Not in this part" | same, with NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4 named |
