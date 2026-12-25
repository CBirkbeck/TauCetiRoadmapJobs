# FIX-RT-SimultaneousFeasibilityOfPricesPartIV~1

Repair of red-team round 1 (passes a and b) on `packages/SimultaneousFeasibilityOfPricesPartIV/README.md`. One finding (a/F01, which is also b/C01), four small corrections and three format notes. All were applied. Only `README.md` changed: 34 lines. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged.

## RT-SimultaneousFeasibilityOfPricesPartIV~1a/F01, RT-SimultaneousFeasibilityOfPricesPartIV~1b/C01 (P2) — applied

Each *Needs:* line now names, signed, the SimultaneousFeasibilityOfPricesPartIII sections its section uses (5.20: §§2.5, 2.6, 2.7 and 5.15; 2.5's §5.15 marked Check-only). The Conventions bullet was reworded to match. Pattern: also added §2.4 to 2.5, §5.14 to 3.10, §3.8 to 4.15, §§2.4, 3.8 to 4.16 and §§3.8, 5.14 to 4.18, in the Dependencies too.

## RT-SimultaneousFeasibilityOfPricesPartIV~1a/C01, RT-SimultaneousFeasibilityOfPricesPartIV~1b/N01 (C) — applied

Comparison of 2.4: "statement (ii) of the section on entropy inequalities …" → "the second statement of the section *Entropy of products of independent labels in groups*". Named by title, not "EntropyAndSourceCoding §1.4": main stops at §1.3, so that id exists only in an open revision. Recomputed: H(φ(X − Y)) + H(X) ≤ H(φ(X)) + H(X − Y).

## RT-SimultaneousFeasibilityOfPricesPartIV~1a/C02 (C) — applied

In the Conventions bullet "Tests and traces", X̃ is now cited to "(SimultaneousFeasibilityOfPricesPartIII, Conventions)". The price q_τ^v keeps ActivationOfProjectedProducts §3.7. Evidence: the "Tests" bullet of the Part III head defines X̃. AOPP §3.7 (design at board head 103f10e) defines only the test value q_τ(v, T). The filed Notation also places X̃ at "Part III, Conventions".

## RT-SimultaneousFeasibilityOfPricesPartIV~1b/C02 (C) — applied

The Dependencies of 2.4 now list SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12, for its clause (b). The Dependencies of 4.14 now list §§2.4, 3.8, 4.12 and 5.14. The Needs lines of 2.4 and 4.14 carry the same ids. The same pattern was repaired in 2.5, 3.10, 4.15, 4.16 and 4.18 (see F01).

## RT-SimultaneousFeasibilityOfPricesPartIV~1b/C03 (C) — applied

The paragraph after 5.20 now names three readiness clauses: (2), whose machine clauses §2.4(4), (5), (7), (9), (10) are used in 3.11, 4.13, 4.14, 4.15, 4.18; (3), used directly in 3.11, 4.15, 4.16 and the Check of 4.13; and (5), via §5.15(b) and the Check. Pattern: the §§2.5–2.7 contract now names (2) too.

## RT-SimultaneousFeasibilityOfPricesPartIV~1b/N02 (N) — applied

In the Scope and ownership bullets, every supplier section now has the roadmap's full name before its sign, e.g. "(SimultaneousFeasibilityOfPrices §1.1)" and "(PressureLawsAndTaggedPacketsPartIV §1.1(o))". Pattern: the "Formal statements" bullet's "SimultaneousFeasibilityOfPrices (§§1.6, 3.11 and 3.12)" became "SimultaneousFeasibilityOfPrices §§1.6, 3.11 and 3.12", and likewise for Part III. The "suppliers' numbering" bullet is unchanged because it defines those ids.

## RT-SimultaneousFeasibilityOfPricesPartIV~1b/N03 (N) — applied

Locators of 3.10: "IPC/Temper.lean (kernel_score, other_tile, proj, …)" → "(kernel_score, other_tile, moving, proj, …)". Evidence: in Temper.lean (OAI26lib, commit 25d68c0, worker extraction lines 36–39), `moving` assumes base ≤ X, tile_i(d) ≤ X and tile_j ≤ X for j ≠ i. It concludes cut.freeze + (post T).slide(ticket i, d) ≤ X, which is 3.10(b).

## Supplier citations of the changed *Needs:* lines

Heads read: SimultaneousFeasibilityOfPricesPartIII cd8f9a2, PressureLawsAndTaggedPackets 4300cfd, PressureLawsAndTaggedPacketsPartIV 6239687. The section check read all three at these heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14 | yes | yes | stages, linearity (Check); models, films 4.12(a), (e); cuts, post stage, 5.14(a), (e) |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes | unchanged |
| 1.2 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14 | yes | yes | readiness; states; 4.12(a), (b); drafts, deals, receipts 5.14(d), (e) |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | unchanged, Check only |
| 2.3 | SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 | yes | yes | linearity of a ticket; beams 4.12(e) |
| 2.4 | SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 | yes | yes | safe and sound stages, base, foot (3.8); draws' beams (4.12), in (b) |
| 2.4 | PressureLawsAndTaggedPackets §1.6; PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | unchanged |
| 2.5 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 3.9, 4.12 and 4.13 | yes | yes | typed, fuel, T_f (2.4); readiness; absorption; 3.9(e); wires; 4.13(a), (d), (e) |
| 2.5 | SimultaneousFeasibilityOfPricesPartIII §5.15 | yes | yes | second Check only: the diagonal law |
| 3.6 | SimultaneousFeasibilityOfPricesPartIII §§3.8 and 4.12 | yes | yes | product draws; models price blocks 4.12(a) |
| 3.7 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 3.10, 4.12 and 5.14 | yes | yes | 3.10: an opening of a state is sound; the press cut |
| 3.8 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14 | yes | yes | typed beams 4.12(e); separation clause of feasibility |
| 3.9 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.11 and 5.14 | yes | yes | motions 4.11(a); 5.14(b) |
| 3.10 | SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12 and 5.14 | yes | yes | linear; proj = H 4.12(b); post_T, freeze (5.14) |
| 3.11 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12, 4.13 and 5.14 | yes | yes | 2.4(10), 2.6(3), 4.12(e), 4.13(a), 5.14(a) |
| 3.12 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14 | yes | yes | 4.12(b), (c); 5.14(a), (d), (e) |
| 4.13 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8, 4.12 and 5.14 | yes | yes | 2.4(5), (7), (9); 2.6(3) in the Check; separation clause |
| 4.14 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 3.8, 4.12 and 5.14 | yes | yes | 2.4(4); foot, base (3.8); beam src (4.12); foyer, tape (5.14) |
| 4.15 | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 2.6, 3.8, 4.13 and 5.14 | yes | yes | 1.3(b), 2.4(10), 2.6(3), safe T, 4.13(a), (b), 5.14(a) |
| 4.16 | SimultaneousFeasibilityOfPricesPartIII §§2.4, 2.6, 3.8 and 5.14 | yes | yes | typed u; 2.6(3); linear, sound; post slide 5.14(a) |
| 4.17 | SimultaneousFeasibilityOfPricesPartIII §§2.5, 4.12 and 5.14 | yes | yes | mode of a clock mode; 4.12(a); rebate of a cut |
| 4.18 | SimultaneousFeasibilityOfPricesPartIII §§1.3, 2.4, 3.8, 4.12, 4.13 and 5.14 | yes | yes | 1.3(a); 2.4(10); draws, foot; 4.12(e); 4.13(a), (b); keep, tape |
| 4.19 | SimultaneousFeasibilityOfPricesPartIII §§2.6, 3.8, 4.12 and 5.14 | yes | yes | 4.12(b), (c); 5.14(d)–(f) |
| 5.20 | SimultaneousFeasibilityOfPricesPartIII §§2.5, 2.6, 2.7 and 5.15 | yes | yes | expeditions, sixteen clauses, the extra, 5.15(a), (b) |

None of these Part III sections cites this roadmap on a *Needs:* line: Part III names this roadmap only in prose and in its consumers list. So the new lines make no cycle, and the section check reports none.

## Adversarial pass on the changed text

No mathematical statement changed. The table covers the changed claims.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.4 Comparison: the second statement of the PartV section, B trivial, (Y, X) ↦ (X, −Y) | ℤ/4, X uniform, Y uniform on {0, 2}, φ = reduction mod 2 | H(φ(X − Y)) = 1, H(X) = 2, H(φ(X)) = 1, H(X − Y) = 2 bits: 1 + 2 ≤ 1 + 2 (equality) | holds | wording only |
| same, φ = 0 | X, Y as above | 0 + 2 ≤ 0 + 2 | holds | none |
| 5.20 paragraph, clause (2) | where each §2.4 clause is applied | (4): 4.14 and 4.15 step 2 (rate(dummy I) = vol I); (5), (7), (9): 4.13(b); (10): 3.11(b), 4.15 step 3, 4.18(c) | sections 3.11, 4.13, 4.14, 4.15, 4.18 | text corrected |
| 5.20 paragraph, clause (3) | direct citations of §2.6(3) | 3.11(b) at (t, b) = (1, 0); 4.15(b) at (−1, 0); 4.16(a) at (t, −r); the Check of 4.13 at (1, −1) | 3.11, 4.15, 4.16, Check of 4.13 | Check of 4.13 added |
| 5.20 paragraph, clause (5) | ht(y) = 0 and 1 | spent of the empty state = ht(y) − Σ wt·0 = 0 and 1 | only (5) gives the start wallet | now named |
| 5.20 paragraph, clause (1) | grep for wt = 1/[K : ℚ]; l = B = 10⁶ | no route uses it; 4.17(d) uses only wt ≥ 0 and Σ wt ≤ l, and 21·l·B = 2.1·10¹³ ≤ G as G ≥ l¹⁰²⁴ | unchanged claim holds | none |
| X̃ attribution | Part III head Conventions "Tests"; AOPP design §3.7 | X̃ defined in the first; only q_τ(v, T) in the second | split citation correct | applied |
| 3.10 locator `moving` | Temper.lean statement | hypotheses base ≤ X, tile_i(d) ≤ X, tile_j ≤ X (j ≠ i); conclusion freeze + slide_post(ticket_i, d) ≤ X | equals 3.10(b) | applied |
| Needs additions | each added id against the Part III head | 2.4 typed/fuel/T_f in 2.5(a) and 4.16(a); 3.8 safe/linear/draws in 2.4(b), 4.15, 4.16(d), 4.18(b); 4.12 beams in 2.4(b), 4.14(d); 5.14 post/keep/tape in 3.10(b), 4.14(d), 4.18(b)–(c) | all used | added |

## Checks

- **Dependency check:** `depcheck: 125 roadmaps, 565 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line. The reviews reported 566 edges. A paired run on the unedited README also gives 565, so the difference comes from the content checkout, not from this change. SimultaneousFeasibilityOfPricesPartIII was already a supplier through the Dependencies paragraphs.
- **Section check:** `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); PressureLawsAndTaggedPacketsPartIV (#8422 at 6239687)` and `sections: 0 finding(s) against 777bd5b0b8c6 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Elaboration:** `lake env lean` on `packages/SimultaneousFeasibilityOfPricesPartIV/Suggested.lean` (unchanged) exits 0 with no messages. The file declares nothing, so the `#check @` comparison has no declaration to check, and no TauCeti module needed building.
- **Citation resolver:** the same two leads as before, ActivationOfProjectedProducts §1.1 and SimultaneousFeasibilityOfPrices §1.6. Both are board designs with no roadmap pull request yet. No Lean name was reported.
- No gate failures were listed for this round.

## Notes for the maintainer

- No name that another roadmap cites changed. No section, layer or Lean name was added or removed.
- The *Needs:* lines now give section-level edges to SimultaneousFeasibilityOfPricesPartIII (open pull request #8736). If that roadmap renumbers before merging, the section check will report it here.
- SimultaneousFeasibilityOfPrices and ActivationOfProjectedProducts are still board designs. Their sections stay in the Dependencies paragraphs and the prose. These two roadmaps need pull requests in the roadmap repository before this one can be read on main.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Notation (X̃) | Conventions, "Tests and traces" | same as filed: "Part III, Conventions" restored (a/C02) |
| §1 | 1.1 *Needs:* | reworded: gains SimultaneousFeasibilityOfPricesPartIII §§3.8, 4.12, 5.14 (filed: Part III §12(a), (e), §14) |
| §2 | 1.2 *Needs:* | reworded: §§2.6, 3.8, 4.12, 5.14 (filed: §12(a), (e), §14(d)–(e)) |
| §3 | 2.3 *Needs:* | reworded: §§3.8, 4.12 (filed: §8, §12(e)) |
| §4 | 2.4 *Needs:* and Comparison | reworded: Needs gains §§3.8, 4.12, used by (b). The filed "statement (ii) of the addition … PressureLawsAndTaggedPacketsPartV §2" follows that text to its present form, the second statement of the section *Entropy of products of independent labels in groups* |
| §5 | 2.5 *Needs:* | reworded: §§2.4, 2.6, 3.8, 3.9, 4.12, 4.13; §5.15 for the Check (filed: §8, §12(e), §13(a), (d)–(e)) |
| §6 | 3.6 *Needs:* | reworded: §§3.8, 4.12 (filed: §8, §12(a), (e)) |
| §7 | 3.7 *Needs:* | reworded: §§3.8, 3.10, 4.12, 5.14 (filed: §8, §12, §14) |
| §8 | 3.8 *Needs:* | reworded: §§2.4, 3.8, 4.12, 5.14 (filed: §4, §8, §12, §14(a)) |
| §9 | 3.9 *Needs:* | reworded: §§3.8, 4.11, 5.14 (filed: §8, §11(a), §14(b)) |
| §10 | 3.10 *Needs:* and locators | reworded: §§3.8, 4.12, 5.14 (filed: §8, §12(b)); locator `moving` added (b/N03) |
| §11 | 3.11 *Needs:* | reworded: §§2.4, 2.6, 3.8, 4.12, 4.13, 5.14 (filed the same ids) |
| §12 | 3.12 *Needs:* | reworded: §§2.6, 3.8, 4.12, 5.14 (filed: §12(b)–(c), §14) |
| §13 | 4.13 *Needs:* | reworded: §§2.4, 2.6, 3.8, 4.12, 5.14 (filed the same ids) |
| §14 | 4.14 *Needs:* | reworded: §§2.4, 3.8, 4.12, 5.14 (filed: §4) |
| §15 | 4.15 *Needs:* | reworded: §§1.3, 2.4, 2.6, 3.8, 4.13, 5.14 (filed: §3(b), §4, §6(3), §13(a)–(b), §14(a)) |
| §16 | 4.16 *Needs:* | reworded: §§2.4, 2.6, 3.8, 5.14 (filed: §4, §6(3), §14(a)) |
| §17 | 4.17 *Needs:* | reworded: §§2.5, 4.12, 5.14 (filed: §12(a), §14) |
| §18 | 4.18 *Needs:* | reworded: §§1.3, 2.4, 3.8, 4.12, 4.13, 5.14 (filed: §3(a), §4(10), §12(e), §13(a)–(b)) |
| §19 | 4.19 *Needs:* | reworded: §§2.6, 3.8, 4.12, 5.14 (filed: §12(b)–(c), §14(e)–(f)) |
| §20 | 5.20 *Needs:* and the paragraph after it | reworded: §§2.5, 2.6, 2.7, 5.15 (filed: §§6–7, 15); the readiness paragraph is an addition beyond the filed text, now corrected (b/C03) |

No filed statement, hypothesis or status changed.

## Beyond the filed text

- Part III ids that the README's Needs lines carry beyond the filed Needs lines, each used by its section's statement or route: 1.1 §3.8; 1.2 §§2.6, 3.8; 2.4 §§3.8, 4.12; 2.5 §§2.4, 2.6, 3.9, plus §5.15 for the Check; 3.7 §3.10; 3.10 §5.14; 3.12 §§2.6, 3.8; 4.14 §§3.8, 4.12, 5.14; 4.15 §3.8; 4.16 §3.8; 4.17 §2.5; 4.18 §§3.8, 5.14; 4.19 §§2.6, 3.8; 5.20 §2.5.
- The account of which readiness clauses the routes use (after 5.20) is the README's own, as before.

## Doubts about the filed text

None new.
