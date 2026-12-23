# FIX-DESIGN-NoPatchRuleByDiagonalizationPartX~2

Repair of the design of NoPatchRuleByDiagonalizationPartX after the review REV-DESIGN-NoPatchRuleByDiagonalizationPartX (head c46162e). Files changed: `packages/NoPatchRuleByDiagonalizationPartX/design/README.md` and `packages/NoPatchRuleByDiagonalizationPartX/design/plan.json`. `sources.toml` is unchanged.

The board has moved since the review was written, and the repair uses that:

- **NoPatchRuleByDiagonalizationPartIII.** Its design and package were accepted. The board's main merge order lists it (line 562, before Part VII and after Part II), and it now has its own roadmap pull request (#8230, head 8427a1f). At that head, §2.4 is "The class (NS)", §3.4 "The panel certificate and the class (PC)" ((b): (PC) holds given (NS), and by 2.4 it holds), and §7.4 "The class (CS)". Each has Route detail "in full". Its Downstream consumers names this part as taking the three classes from 2.4, 3.4 and 7.4.
- **NoPatchRuleByDiagonalizationPartIX.** It now has a design, at its board pull request (head 880e7a4). That design's review asks for changes, and it is not in the merge order. Its Numbering paragraph fixes the ids this part needs: the filed §1(c) is 1.3, §3(c) is 3.3, §4(a) and §4(b) are 4.1 and 4.2, and §11 is 11.1. At that head:
  - 1.3 is the class (GA), proved at every cubic budget (Route detail: in full).
  - 3.3 is (MS) given (GA) (in full).
  - 4.1 is balance as inequalities, for every set of keys (in full).
  - 4.2 is the emission of socket charges at cost 8k from sockets easy at cost k ≥ 1, over a finite presented set of keys (in full).
  - 11.1 is (I3_φ) given (SR) and (MS) (in full, given the cost clauses of 9.3 and 10.1, which are outlines).
  - Its Downstream consumers names this part for 1.3, 3.3, 11.1, 4.1 and 4.2 at k = 1.
  - None of its `*Needs:*` lines cites this part.

## F01 (P1) — not actionable in this package: what is left is the admission of NoPatchRuleByDiagonalizationPartIX to the merge order, which its own design review and the intake decide

**What changed.** Every Part III and Part IX citation now names a section, with a sign:

- 3.1 cites Part IX §4.1.
- 3.3 cites Part IX §4.2.
- 4.1 cites Part III §§2.4, 3.4 and 7.4 and Part IX §§1.3, 3.3 and 11.1. This covers its Needs line, the table, the Route detail and the Comparisons.
- 4.2's Comparison cites Part IX §11.1.
- The same ids replace the old forms in the Dependencies paragraphs, the Scope, the supplier contracts and the plan.

**What is settled.** The Part III half of the finding is settled. Part III is in the board's merge order and has a roadmap pull request, and the section check now reads it at #8230 with no finding. The statements of Part IX that this part uses now exist as sections of a design.

**What is left, and why no edit here can settle it.** Part IX is not yet in the merge order, so the section check prints five UNRESOLVED lines, all of them Part IX. Two edits were possible here, and I made neither:

- *Restating the two socket-charge statements in this roadmap* (the review's fallback) would make a second owner. Part IX's design states them as 4.1 and 4.2 and names this part as their consumer. The rule is that what another roadmap plans is imported by name and section.
- *Restating (GA), (MS) and (I3_φ)* is not possible, as the review agrees ("whole roadmaps' work"). The filed text gives all five statements to Part IX.

**Simulated admission.** I added Part III (package README) and Part IX (design at 880e7a4) to a scratch clone of content and put Part IX in a scratch merge order after Part V, its last supplier there:

| check | before | after the simulated admission |
| --- | --- | --- |
| section check | 8 findings | 0 findings |
| dependency check | — | 0 problems |

Part X is still placed after Part VI, so after both Part III and Part IX. No CYCLE appears: Part IX names this part only in prose and lists it among its consumers.

The review's alternative for this case also had a hold until both suppliers are in the merge order, and it marks this as a human decision ("For the human reviewers").

## F02 (P2) — applied

Part VII and Part III citations now carry signs:

- Lines 234 (3.1) and 349 (Dependencies of Layer 3): "NoPatchRuleByDiagonalizationPartVII 1.1; NoPatchRuleByDiagonalizationPartVII 1.3" became `NoPatchRuleByDiagonalizationPartVII §§1.1 and 1.3`.
- Lines 379 (4.1) and 419 (Dependencies of Layer 4): the three bare Part III ids became `NoPatchRuleByDiagonalizationPartIII §§2.4, 3.4 and 7.4`.

The same pattern was repaired in the 3.1 route (steps 1, 4 and 5), its "Two roots" Check, the Scope bullet and the Part VII supplier contract.

Result: the section check now reads Part VII at #8160 (a61e54b) and Part III at #8230 (8427a1f), with no finding for either. In the plan, "cited in the bare form" was dropped from both supplier entries.

## Small corrections and format notes

All five were applied, and none is disputed:

- C01. The Formal-statements convention no longer plans to restate 4.1(b) and 4.2. They are named as the statements of NoPatchRuleByDiagonalization §5.2 (`not_patchRule` in that roadmap's Lean file) and ArithmeticTensorPricesPartII §8.1 (`not_crossingRule` in its Lean file), closed here by 4.1 and 4.2, and the module docstring is to name them. The list of restated objects drops what only those two statements needed: NoPatchRuleByDiagonalization §3.2, Part VI §1.1 and ArithmeticTensorPrices §§3.1 and 5.1.
- C02. The exact factorisation 1.3(d) is a headline and can be stated at the pins with simple definitions on finite sets: packets, jobs, profiles, executions and factors, the orders read from the starter's presentations. So it is now planned for the Lean file. Restated objects for it: Part IV §§2.1 and 3.5 and Part V §§6.1 and 6.3. Sorted packet lists (1.1) are now README targets only, being short lemmas from the Mathlib declarations of their route.
- C03. The Check now gives the whole soup (below), its values and both negative controls, recomputed exactly. The plan test `toy_instance` is updated the same way.
- N01. The last sentence of the Numbering paragraph (Part IX's lettered numbering and "Layer N for §N(x)") is gone, and so is every "its §4(a)", "its §4(b)", "its §1(c)", "its §3(c)" and "its §11". The paragraph's mapping of this part's own lettered numbering stays: the filed text uses it.
- N02. "That roadmap is earlier in the merge order and" and "Both roadmaps are earlier in the merge order;" are gone from the Downstream consumers, and the same clause from the plan's consumer entry.

The soup of the C03 Check:

- one coordinate c with threshold 1;
- processors p₀ (all-zero) and p₁, with q′(p₀, β, c) = β and q′(p₁, β, c) = 2β;
- cap 3, D = 2;
- rows written (key, charge, exponent, weight): (k, −1, 1, 1), (k, 1, 0, −1), (k, 0, −1, 1), (k′, 1, −1, −1), (k′, −1, 0, −1);
- b₀ = 3, a₀ = 2, P = 4, Q = 8.

## Answer to the review's question for the author

Parts of 4.1's Route detail were written before Part IX had a text. They now agree with Part IX's design at 880e7a4: its 1.3 and 3.3 say "Route detail: in full", and its 11.1 says "in full, given the cost clauses of 9.3 and 10.1, which are outlines". 4.1 now cites those ids.

## Adversarial pass on the changed text

All values were computed by me in exact arithmetic (script in scratch; `x = (x(p₀), x(p₁))`).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.3(d), the new Check (dyadic) | the soup above, x = 00, 01, 10, 11 | left −5/2, −5/4, 1/4, −1/2; right the same | holds | Check rewritten |
| 1.3(d), the new Check (mod 3) | same | left −2, −1, −1, −1; right the same | holds | Check rewritten |
| 1.3(d) at x = 11, by hand | valid multisets need q ≤ −2 and e ∈ [−2, 0]: {r5,r5}, {r5,r5,r5}, {r1,r3,r5}, {r3,r5,r5} | 1 − 1 − 1 + 1/2 = −1/2 dyadic; 1 − 1 − 1 = −1 mod 3 | agrees with the script | none |
| Q is sharp | Q = 7 at x = 00 | drops {r1,r4} (load 4 + 4, term −1) and {r1,r4,r4} (term 1/2): −5/2 → −2; mod 3 −2 → −1. At 10: 1/4 → 5/4, mod 3 −1 → 0. At 01 and 11 nothing changes | quota needed | Check |
| Q = 8 is the maximum | two keys, four public coordinates | each group has load ≤ 4; {r1, r4}: π = (−1,1,1,−1) and (1,1,−1,1), q 0, e 0, valid at 00 | 8 attained | none |
| offsets from one processor | variant with −cap and −D from both | −47/8, −69/16, −1, −3/2 dyadic, against −5/2, −5/4, 1/4, −1/2 | variant excluded | Check |
| empty profile in the instance | x = 11 | 0 + 3 ≤ 1 fails: the empty multiset is not valid, and net 0 is not admitted | consistent with the empty-profile Check | none |
| 3.1 lemma = Part IX §4.1 | one record with sockets (a,b),(a,b),(b,a),(c,c); one with (a,b),(b,a),(c,c),(c,c) | charge at (a,b): 2 − 1 = 1 > 0, not balanced; charge 0, balanced | covers the colours (any set of keys) | citation by id |
| 3.3 step 5 = Part IX §4.2 at k = 1 | sockets one step on the tile; colours finite (≤ 2^(B(20000))) | 8·1 = 8; at k = 0 only 0 is emitted (Part IX 4.2 Check), so k ≥ 1 is needed | holds | citation by id |
| 4.1(a), Part III rows | §2.4, §3.4(b), §7.4 at #8230 | (PC) proved outright via 2.4; (CS) at a = 0: K = 1, e = 1 | the table is right | signed ids |
| 4.1(a), Part IX rows | §1.3 at cubic budgets; every budget (f ≥ 4096, f^32 ≤ f(n+1)) is cubic, since f³ ≤ f^32 | (GA) holds; (MS) given (GA) (3.3); (I3_φ) given (SR) and (MS) (11.1) | the table is right | ids instead of layers |
| 3.1 Part VII citations | §1.1 and §1.3 at a61e54b; m = 0 | §1.3 requires a nonzero multiset (its Check: the empty multiset is a configuration at no x); 3.1(d) asks m ≠ 0 | consistent | signed |
| Formal statements | the owners' Lean files at their heads | `not_patchRule (φ : Reading) : ¬ PatchRule φ` in NoPatchRuleByDiagonalization; `not_crossingRule : ¬ CrossingRule` in ArithmeticTensorPricesPartII | a second copy would duplicate | not restated |

## Checks

**Dependency check** (the brief's command):

```
candidate: NoPatchRuleByDiagonalizationPartX is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartVI (the intake inserts it when its design is accepted)
note: supplier NoPatchRuleByDiagonalizationPartIII of NoPatchRuleByDiagonalizationPartX is not in the merge order; it must be inserted before NoPatchRuleByDiagonalizationPartX
depcheck: 91 roadmaps, 389 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line. The note comes from this branch's merge-order file, which predates Part III's insertion. With the board's main merge order, where Part III is line 562, the same README gives "checked as if placed after NoPatchRuleByDiagonalizationPartVI … 0 problem(s)" and no note. Before the edits it gave 92 roadmaps, 393 edges and 0 problems; the totals drift with the board.

**Section check** (the brief's command):

```
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:234: NoPatchRuleByDiagonalizationPartIX §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:299: NoPatchRuleByDiagonalizationPartIX §4.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:379: NoPatchRuleByDiagonalizationPartIX §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:379: NoPatchRuleByDiagonalizationPartIX §11.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartX/README.md:379: NoPatchRuleByDiagonalizationPartIX §3.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalizationPartIV (#7992 at ebd31d1); ArithmeticTensorPricesPartII (#6991 at 571f6d5); NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartV (#8014 at a594509); NoPatchRuleByDiagonalizationPartVII (#8160 at a61e54b); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); NoPatchRuleByDiagonalizationPartIII (#8230 at 8427a1f); NoPatchRuleByDiagonalizationPartVIII (#8049 at 843b75d); NoPatchRuleByDiagonalizationPartVI (#8013 at 65875e2)
sections: 5 finding(s) against 2859b6615733 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Before the edits there were 5 findings, the same Part IX citations written as "Layer 1/3/4/11". Now each names the section used.

The five lines are the residue of F01: Part IX has a design but no place in the merge order and no roadmap pull request. They clear when it gets one; the simulation above gave 0. I did not keep a bare form to hide them: the brief and F02 ask for the sign, and the bare form only loses the edge.

**Other checks:**

- `roadmaps resolve` on the README lists one lead, `NoPatchRuleByDiagonalizationPartIX §4.1` (the same residue), and no Lean names found nowhere.
- The worker's `validate_plan` on `design/plan.json` gives `[]` before and after.

There was no gate failure listed in the brief for this round.

## Notes for the maintainer

- These citations depend on Part IX's design keeping its ids 1.3, 3.3, 4.1, 4.2 and 11.1. Its Numbering paragraph fixes them, and its open review asks for no renumbering. If its fix round renumbers, these five citations must follow.
- Admitting Part IX to the merge order before this part is what clears the five section-check lines. In the simulation, the intake's rule put Part IX after Part V, so before Part VI and therefore before this part.
- This branch's `merge-order/ORDER.txt` lacks Part III, which the board's main merge order has had since the insertion commit d0a52586d.
- No name or id of this roadmap changed, so nothing that cites it needs to change. Planning 1.3(d) for the Lean file and leaving 1.1 out changes only what the package will state.
- Ownership against open pull requests was checked for the objects touched: socket charges (Part IX 4.1–4.2) and the classes (Part III 2.4, 3.4, 7.4; Part IX 1.3, 3.3). Each has one owner, which is cited.

## Beyond the filed text

- The fully specified instance of the factorisation in the Checks of 1.3: soup, values and two negative controls. It was added by the design and is made recomputable here.
- The plan for the Lean file in the Conventions: 1.3(d) and 3.4 stated; 4.1(b) and 4.2 named as their owners' statements.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §3 | 1.3 | same: only a Check that the filed text does not have changed |
| §6 | 3.1 | reworded: the filed "Part IX §4(a)" now cites Part IX §4.1, the id its design gives §4(a). "Part VII §1(a), (c)" stays at Part VII §§1.1 and 1.3, now with the sign |
| §8 | 3.3 | reworded: the filed "Part IX §4(b)" now cites Part IX §4.2 |
| §10 | 4.1 | reworded: the filed "Part III §§3(c), 5, 10" is Part III §§2.4, 3.4 and 7.4, now signed and in the merge order. The filed "Part IX §§1(c), 3(c), 11" is Part IX §§1.3, 3.3 and 11.1, the ids of its design. Statements and statuses unchanged |
| §11 | 4.2 | reworded: the filed "Part IX §11" in its Uses now cites Part IX §11.1; statement unchanged |
