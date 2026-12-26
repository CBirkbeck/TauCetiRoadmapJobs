# FIX-DESIGN-GlobalAndLocalRegistersPartIII~2

One review was settled: REV-DESIGN-GlobalAndLocalRegistersPartIII, with two findings (F01, F02), no small corrections and no format notes. Its tables call the two findings R01 and R02; they are F01 and F02. Both findings are right. Each concerns a README Check, not a target. Both Checks were repaired in `packages/GlobalAndLocalRegistersPartIII/design/README.md` and in the matching `tests` entries of `design/plan.json`. No statement, Needs line, supplier contract or source changed.

## F01 (P2) — applied

§3.11 Check "A late bed needs a moderate shift". Old: "For a ready x, late(x, Γ) … is not ready." New: stated for a ready x whose stage has a slot (s and s + Γ moderate would make Γ moderate); a bed with the empty stage stays ready after every shift. Plan test "late by Γ" matches.

Evidence. OAI26lib FP/Bed.lean defines readiness as a sound stage together with a moderation condition on each start separately (`Bed.Ready`; the worker's extraction of FP/Bed.lean, lines 28–30). `Bed.stage_late` (line 54) keeps the stage. An empty stage is sound (README §1.2, Checks), so its readiness holds vacuously before and after the shift. For a nonempty stage, take a start s. Then s + Γ − s = Γ. Moderate elements are closed under differences (HyperfiniteLengthCategoriesPartII §1.2(d)), and Γ is not moderate, since 1 ≺_v(G) Γ (Conventions, S1). So s + Γ is not moderate.

Pattern. Two other places use a non-moderate shift. §4.15, Check "(d) needs a moderate shift", already says "false whenever rate_ω(x) ≠ 0", which excludes the empty bed. The conventions witness "Shifts move later" is about starts that exist. Neither needed a change.

## F02 (P2) — applied

§2.5 Check "The sign of a". Old: the centre −Σ_i rate_p(slot i) was "a value ≤ 0" under (a)'s hypotheses. New: these leave its sign open (the reviewer's table is a negative control); for the price reader's tables p_w the centre is ≤ 0 (1.4, Checks) and fare_(p_w)(v, step(−1)) ≤ 0. Plan test "sign of a" matches.

Evidence. In SimultaneousFeasibilityOfPrices (at the head of its open pull request), §1.1(d) defines a table as any real function on queries, with rate_p(w) = ent_p(single w, id). §1.3(c)–(d) state LocalCore(p, c) and Local(p, c, err) at the one context c only.

The negative control: p = −1 at every query whose context has one slot, p = 0 at every other query, and c has two slots. Every value of p at c is 0, so c satisfies the zero law, the stitching law and the scaling law. The bound of Local reads 0 ≤ 2 − s₁ − s₂, and the right side is at least 0 for |s_i| ≤ 1. The singleton rates are −1, so the centre is 2, and (a) gives |0 − 2| = 2 ≤ 2.

The fix the reviewer suggested is right, and the support for it is as follows. Blanket(table(w)) holds at every world (GlobalAndLocalRegisters §1.3(a)). Blanket contains Invariant and the bound |cost| ≤ d·M^20 for blocks clamped by d (SimultaneousFeasibilityOfPrices §1.7(b)). At d = 0 this bound is the zero law at every context and mode. So rate_(p_w)(s) ≥ 0, which is this roadmap's 1.4, Check "The lower bound needs no window". Also fare(v, step(−1)) ≤ fare(v, step 0) = 0, because reveals is monotone in the starts (SimultaneousFeasibilityOfPrices §2.10(b)). The route of (a) never uses the sign of the rates.

Pattern. I searched the README for other claims that rates are nonnegative at one table. §2.8(e) (ent_p(c, x) ≥ 0 and ent ≤ 0 for constant x) uses LocalCore at c alone and is right: the pair bound with y = z = x gives ent ≤ 2·ent. §1.4(a) and its Checks assume Blanket. §4.15's Checks use rate_ω, the residue of the price-reader rates. None of these needed a change.

## Checks

Dependency check:

```text
candidate: GlobalAndLocalRegistersPartIII is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 150 roadmaps, 786 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 53ac7d2); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProducts (#9034 at ecc04ee); PressureLawsAndTaggedPackets (#7656 at 4300cfd)
sections: 0 finding(s) against 27bcbc170c9a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The worker's plan validator (`lanes.design.validate_plan`) returns no problems for the edited `plan.json`. This is a design, so there is no `Suggested.lean` and no `#check` run. No declaration was added or changed.

## Supplier citations of the changed sections

The two changed sections are §2.5 and §3.11; only their Checks changed. Each row checks a citation on the section's Needs line against the cited roadmap: the head of its open pull request, or its board design for the HyperfiniteLengthCategories family.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.5 | GlobalAndLocalRegisters §1.2 | yes, at the open head | yes | (a): qualified tests, closed under pull-backs and sums; used for clean reels |
| 2.5 | GlobalAndLocalRegisters §1.3 | yes, at the open head | yes | (a): Blanket(table(w)) at every world, used by the repaired Check; (b): capped, hence bounded, readers |
| 2.5 | GlobalAndLocalRegisters §2.5 | yes, at the open head | yes | inputs: the standing data |
| 2.5 | SimultaneousFeasibilityOfPrices §1.3 | yes, at the open head | yes | (c) LocalCore and (d) Local, both laws at the one context c; this is why the negative control passes |
| 2.5 | SimultaneousFeasibilityOfPrices §1.7 | yes, at the open head | yes | (a) Clamp; (b) Blanket = Invariant plus the cost bound, which gives the zero law |
| 2.5 | SimultaneousFeasibilityOfPrices §2.10 | yes, at the open head | yes | step and fare (a); monotone reveals (b); stitching (c); zero law, cold scaling and monotone fares (d) |
| 2.5 | HyperfiniteLengthCategoriesPartII §1.1 | yes, board design | yes | laws of orders of magnitude |
| 2.5 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | yes | scales; moderate and tiny elements (d) |
| 2.5 | HyperfiniteLengthCategoriesPartII §2.6 | yes, board design | yes | the residue field and the residue map |
| 3.11 | HyperfiniteLengthCategories §2.5 | yes, board design | yes | transfer of the constructions of 3.9 |
| 3.11 | HyperfiniteLengthCategoriesPartII §1.2 | yes, board design | yes | (d): moderate elements closed under sums and differences, used by the repaired Check |
| 3.11 | HyperfiniteLengthCategoriesPartII §3.8 | yes, board design | yes | (c): a moderate bound on a legal family of moderate values |
| 3.11 | HyperfiniteLengthCategoriesPartII §4.12 | yes, board design | yes | residue sums for the rate identities |

## Adversarial pass (changed text)

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §3.11 Check, nonempty stage | one slot, start 0, shifted by Γ; start s moderate | start after the shift is Γ, and Γ > v(G)^n for every standard n, so Γ is not moderate. In general (s + Γ) − s = Γ, and the moderate elements are closed under differences | not ready, as stated | F01 |
| §3.11 Check, empty stage | empty stage, shift Γ; shift by any d | sound (§1.2, Checks); no start to test; Ready holds before and after; rate 0 before and after | ready, as now stated | F01 |
| §3.11 statement (unchanged) | empty bed, moderate d | late(x, d) is ready, which agrees with the theorem's sufficient condition | consistent | none |
| §2.5 Check, general table | the reviewer's table: −1 on one-slot contexts, 0 elsewhere; c with two slots; err = 2 | zero law 0 = 0; stitching 0 ≤ 0 + 0; scaling 0 = k·0; Local: min(2 − s₁ − s₂) over [−1, 1]² is 0 ≥ 0; rates −1, −1; centre 2; (a): abs(0 − 2) = 2 ≤ 1·2 | centre > 0 is allowed; (a) holds | F02 |
| §2.5 Check, price-reader tables | p_w with Blanket; the block (single(s), 0, 0) clamped by 0 | abs(p(single s, none, 0, 0)) ≤ 0·M^20 = 0; Invariant: 0 ≤ p(single s, none, 0, ex(1, id)) = rate; centre −Σ rate ≤ 0; fare(v, step(−1)) ≤ fare(v, step 0) = 0 | as now stated | F02 |
| §2.5(a) (unchanged) at a = −1, the table p = 0 | all values 0, err = 0 | abs(0 − (−1)·0) = 0 ≤ 0 | consistent | none |

## Maintainer notes

No name, id or citation changed, so no other roadmap is affected. Ownership against open pull requests needed no new check: no construction or target was added. The review text was read as data. It contains no instruction addressed to this job.

## Filed text

none touched. The two repaired Checks are additions of the design: the filed text has no Check on the sign of the step at a = −1 and none on late(x, Γ). The filed statements of its sections 5 and 11 (README §§2.5 and 3.11) are unchanged.

## Beyond the filed text

The §2.5 Check now carries a negative control (a table satisfying Local at c whose singleton rates are negative). The §3.11 Check now carries the empty-stage case of readiness under a shift.
