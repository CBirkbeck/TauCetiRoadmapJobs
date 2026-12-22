# FIX-RT-NoPatchRuleByDiagonalizationPartV~1

Repair of red-team round 1 (passes a and b). The two findings are the same defect, settled once below.

## RT-NoPatchRuleByDiagonalizationPartV~1a/F01, RT-NoPatchRuleByDiagonalizationPartV~1b/F01 (P2) — applied

Verified. 4.2 and 4.4 used ℓ_D ≤ B(10^620), proved only as the fastness of data in 4.5 (4.5 → 4.4 → 4.2); 5.2 used ℓ ≤ B(peak − gap/40), present only in the route of 5.4 (5.4 → 5.3 → 5.2); 7.2 used 0.1 and the ℓ_D bound unlisted. The library has no cycle: `requests_le` uses `(fast_data s 0).len_le`, `length_ok` uses `fast_state` (OAI26lib, HostPacket.lean and HostVerify.lean).

Change (the form of review b, which is review a's option (i) placed where the presentations are defined):
- 4.1: new bullet, the presentations of payloads, packets, data and plans have lengths ≤ B(10^615), B(10^710), B(10^620), B(peak − gap/15); route a count (Part IV §2.1) closed by inequalities of 0.1–0.3; needs + 0.1, 0.2, 0.3.
- 5.1: "Prove also" ℓ ≤ B(peak − gap/40); count closed by 0.2, 0.4; needs + 0.2, 0.4, 2.4, 4.1, Part IV §2.1.
- 4.2, 4.4, 5.2, 7.2, 7.3 now say where the bound comes from; 7.2 needs + 0.1, 4.1; 7.3 + 4.1.

No statement of the filed text changes; numbering, ids and Lean names are untouched. Pattern searched: every use of ℓ_D, ℓ, ℓ_p and of the Layer 0 hypotheses (0.2's ℓ_a, ℓ_m, ℓ_l, ℓ_b are proved inside 3.4, which uses them: no cycle; 0.4's ℓ_p is used by 5.4, which needs 4.5: no cycle).

## Small corrections and format notes

- **RT-NoPatchRuleByDiagonalizationPartV~1a/C01** (needs of 4.5 and 7.2), applied differently. Added to 4.5: 0.1, 0.2 and NoPatchRuleByDiagonalizationPartIV §3.4, not this roadmap's 3.4: 3.4 states only the fastness of certificates and the cost of the cargo check, while the fastness of boxes, amounts and weights used by 4.5 is NoPatchRuleByDiagonalizationPartIV §§2.2 and 3.4 with "boxes" and "amounts" of 0.2 (the 37 of the weight is 7·0 + 37). Added to 7.2: 0.1 and 4.1 (where the ℓ_D bound now stands), not 4.5, and NoPatchRuleByDiagonalizationPartIV §§2.2 and 3.4 for the headers fast with cost B(10^9). Same pattern repaired in 5.4 (pins and headers of 0.1 need NoPatchRuleByDiagonalizationPartIV §3.4). Routes and Dependencies paragraphs updated to match.
- **RT-NoPatchRuleByDiagonalizationPartV~1b/C01** (the ladder Check of 0.4), applied: "Along the ladder the rooms between the indices" → "The rooms of the five inequalities, the index on the right less the largest index on the left". The five figures recomputed (table below); all true under the new wording.
- **RT-NoPatchRuleByDiagonalizationPartV~1a/N01** (library names in `Suggested.lean`), not applied. The filed convention puts library identifiers in Source lines only, and those lines already name `slot`, `flatten`, `sorter` and the rest for 2.2 and 2.3. A Conventions sentence on shared names would be a provenance remark, not mathematics. The review hands the licence side to the human reviewers.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 4.1 payload length | exact count vs left side of "payloads" (0.3) | span + 2 + 3(span + 2) + ā(2span + 3) ≤ span + 3(B(10^612) + 1) + ā(B(10^611) + B(10^612) + 2) + 40, termwise, from span + 2 ≤ B(10^611), 7span + 37 ≤ B(10^612); leading 2B(1.01·10^610) vs B(10^615) | holds | stated |
| 4.1 ℓ_D | header L + 1 + (2L + 1) (library `Scale.header_len` ≤ 3L + 2); data = option(header) × payload (library `dataCodec`) | 3L + 3 ≤ B(10^9) + 1 by 0.1; ℓ_D ≤ 1 + B(10^9) + B(10^615) ≤ 3B(10^9) + B(10^615) + 2 ≤ B(10^620) | holds | stated |
| 4.1 packets, plans | script k̄ × q̄ (library `fast_packet`: k̄ words of q̄ bits); seats 2^qh + 1 (library `seat_card`) | ℓ_p ≤ B(10^615) + B(10^700 + 30000) ≤ B(10^710); plan ≤ (B(peak − gap/10) + 1)(B(10^710) + 1) ≤ B(peak − gap/15) | holds | stated |
| 5.1 ℓ | address Box ⊕ (Fin 3 ⊕ processors) (library `addrCodec`): 2 + (span + 1) + (2 + 2 + L); trace and certificate as families | span + L + 7 ≤ B(10^612); ℓ_l ≤ B(10^613), ℓ_b ≤ B(10^614); certificate ≤ left side of "certificates" (index peak − gap/20 + 10^614 + 10^6, room ≈ 1.7·10^898); state ≤ left side of "states" (largest index peak − gap/30, room ≈ 8.3·10^897) | holds | stated |
| 4.1, 5.1 chains | 200,000 random tuples (L ≤ 50, span ≤ 60, ā ≤ 20, k̄, q̄ ≤ 30, 2^ch, 2^qh ≤ 64, depths 0–40 including 0), each budget set to its own left side, the tightest case | exact lengths vs budgets, every link | 0 violations | none |
| 4.2 κ | ℓ_D ≤ B(10^620), k̄ = B(10^700) | κ ≤ 4B(2·10^700) ≤ B(10^710); ⌈log₂ κ⌉ ≤ 2·10^700·T + 2 ≤ B(1); + 2B(30000) ≤ B(10^6) = L | holds | citation of 4.1 |
| 5.2 | ℓ ≤ B(peak − gap/40) | 2ℓ ≤ B(peak − gap/40 + 1/T) < B(peak) = n | holds | citation of 5.1 |
| 4.5 payload cost | Part IV §2.2 product chain, weight at 7·0 + 37 | span + 37 + 1 + 3(B(10^612) + 1) + 1 + ā(B(10^611) + B(10^612) + 2) + 1 = the left side of "payloads" exactly | agrees | needs + 0.1, 0.2, Part IV §3.4 |
| section graph | reachability over the edited needs lines | from 4.2: 0.1–0.3, 1.3, 2.1, 2.2, 3.1, 4.1 (no 4.4, 4.5); from 5.2: Layers 0–4 below 4.5 and 5.1 (no 5.3, 5.4); from 7.2: 0.1, 0.5, 3.1, 4.1, 7.1 and below | acyclic | none |
| 0.4 ladder rooms | five inequalities | plans gap/10 − gap/15 − 10^710 ≈ 3.3·10^898; letters gap/10 − gap/20 − 2·10^700 ≈ 5.0·10^898; certificates gap/20 − gap/30 − 10^614 − 10^6 ≈ 1.7·10^898; states gap/30 − gap/40 ≈ 8.3·10^897; sites gap/40 − gap/50 − 10^6 ≈ 5.0·10^897 | true as reworded | wording |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes, open head | yes | lengths: product and family add, option 1 + len c, {0, …, m − 1} ⌈log₂ m⌉, signed n + 2 |
| 4.1, 5.1 (locator prose) | NoPatchRuleByDiagonalization §1.4 | yes, open head | yes | fastness as in ArithmeticTensorPricesPartII §8.1: #I ≤ k |
| 5.1 | NoPatchRuleByDiagonalizationPartIV §2.1 | yes | yes | as above |
| 4.5, 5.4, 7.2 | NoPatchRuleByDiagonalizationPartIV §3.4 | yes | yes | {0, …, m − 1} fast at 3(⌈log₂ m⌉ + 3); {z : abs z ≤ 2^n} at 7n + 37 |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §2.2 | yes | yes | product k + l + 1 |

## Checks

- Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at 665c444); NoPatchRuleByDiagonalizationPartIV (#7992 at c6307c4); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); NoPatchRuleByDiagonalizationPartII (#7944 at 43e69c7); ArithmeticTensorPricesPartII (#6991 at 571f6d5)` and `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Dependency check: `depcheck: 80 roadmaps, 297 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line).
- `Suggested.lean` is unchanged: the new statements are README targets with no Lean name and no headline. `lake env lean` exits clean, with only the five `declaration uses 'sorry'` warnings (lines 143, 171, 188, 446, 457: the five headline theorems). No `#check @` comparison was needed, since no declaration changed and `signatures.md` still holds.
- No supplier addition (`additions.json` stays `{"additions": []}`), no gap, no new source; `sources.toml` and `metadata.toml` unchanged.

## For the maintainer

- No id, heading, Lean name or numbering changed. 4.1 (Part V §4(a)) and 5.1 (§5(a)) each gain a length clause; other parts citing them are unaffected.
- Ownership: the length bounds concern this roadmap's own presentations (Layers 3–5). Only the rules (NoPatchRuleByDiagonalizationPartIV §§2.1–2.2, 3.4) are taken from a supplier.

## Beyond the filed text

- 4.1: the length bounds of the presentations of payloads, packets, data and plans, with a counting route. The filed text has these only as the fastness costs of §4(e) and as the hypothesis ℓ_D ≤ B(10^620) of §9.
- 5.1: the length bound ℓ ≤ B(peak − gap/40) of states, with a counting route. The filed text has it only as the hypothesis of §9 (Host) and inside the outline of §5(c)(i).
- Needs edges added to 4.5, 5.4, 7.2 and 7.3, as above.

## Doubts about the filed text

- The filed text has the same order of building: §4(b) and §4(d) take κ from §9 under ℓ_D ≤ B(10^620), and §5(b) takes 2ℓ < n from §9 under ℓ ≤ B(peak − gap/40), with no earlier section proving either bound. The repair adds the two bounds as statements and changes no filed statement.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| §4(a) | 4.1 | same; a length clause added (beyond the filed text) |
| §4(b) | 4.2 | same; the parenthetical cites 4.1 for ℓ_D |
| §4(d) | 4.4 | same; the two uses of §9 also cite 4.1 |
| §4(e) | 4.5 | same; needs line completed |
| §5(a) | 5.1 | same; a length clause added (beyond the filed text) |
| §5(b) | 5.2 | same; cites 5.1 for ℓ |
| §5(c)(i) | 5.4 | same; needs line completed |
| §7(b) | 7.2 | same; needs line and closing sentence cite 0.1 and 4.1 |
| §7(c) | 7.3 | same; cites 4.1 for ℓ_D |
| §9 (Host, the ladder) | 0.4, Check "The ladder" | same; the Check's wording corrected (RT-NoPatchRuleByDiagonalizationPartV~1b/C01), figures unchanged |
