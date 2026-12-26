# Repair report: FIX-PKG-SimultaneousArithmeticRealizationPartV~2

Review settled: REV-PKG-SimultaneousArithmeticRealizationPartV (finding F01, which the review's tables also call R01; small correction C01; format note N01). Changed: `packages/SimultaneousArithmeticRealizationPartV/README.md` (four lines) and `packages/SimultaneousArithmeticRealizationPartV/sources.toml` (one locator string). `Suggested.lean`, `metadata.toml`, `design/plan.json` and `additions.json` are unchanged. No section id, layer id, statement, Check or Lean name changed.

## F01 (P1) — not actionable in this package: the parent SimultaneousArithmeticRealization has no accepted text and no place in the merge order; admitting it, and holding this package until then, are board decisions, and its signed ids on the Needs lines cannot resolve before then

No file changed for it. A probe with the 23 parent ids, signed, on the 14 Needs lines turns the section check from 0 findings to 23 blocking UNRESOLVED lines, which the package gate refuses. Every cited id is a heading at all three parent submissions. Stating the parent's objects here would plan them a second time.

## C01 (small correction) — applied

(D4): "M/s ≤ M² ≤ 1/ε; so the slots of Pair(r), 2·#slots·#D in number" → "2M/s ≤ M² ≤ 1/ε, as 1/s ≤ M^(1/1000) and M ≥ 10^6; so the slots of Pair(r), 2·#slots·#D ≤ 2M/s in number". Both facts are the dial's (SimultaneousArithmeticRealization §2.7: s^(−1000) ≤ zmin ≤ M; M ≥ 10^6).

## N01 (format note) — applied

Comparison item 9: "(p. 270)" → "(pp. 270–271)". The same locator is repaired in 3.15's locator line, in the OAI26TSF entry of References and in the OAI26TSF locator of `sources.toml`. Checked: the passage's heading is on printed p. 270 (OAI26TSF line 13491), and |S| ≤ M^5 is on p. 271 (line 13513).

## Evidence for F01

The review is right on the facts. It asks for two things: move the parent's citations onto the Needs lines, and hold the package. The second is out of a fix worker's hands, and the first only has meaning once the second is done.

**State of the parent, rechecked this round.**
- `roadmaps list` (index of 2026-12-25T23:12:29Z) has pull requests for SimultaneousArithmeticRealizationPartII, PartIII and PartIV. None adds SimultaneousArithmeticRealization, and content main (dde383d) has no such folder.
- The branch's merge order has Parts II–V at lines 618 and 623–625 and no line for the parent. The board's main merge order (59df023) has them at lines 620 and 626–628, again without the parent.
- On the board, `packages/SimultaneousArithmeticRealization/` holds the filed text, the triage and two design reviews (both needs_changes), and no README.
- The parent's designs are three open board submissions with unchanged heads: 0a2018a, 0ddc6b2 and d96a925. I read their `design/README.md` read-only through the contents API.
- No maintainer note on board main concerns this family.

**The cited ids at the three submissions.** All fourteen ids are headings at all three heads, with these titles:

| id | title at 0a2018a, 0ddc6b2 and d96a925 | used here |
| --- | --- | --- |
| 1.1 | Environments, cells, bricks and stocks | (D4), stock slots and labels |
| 1.2 | Signed cell tables, scalars and the square law; sectors; activation problems | 2.11, 5.23 |
| 1.6 | Pins | 2.11 (the brick share) |
| 2.7 | Dials | Conventions, Scales; (D4) |
| 2.8 | Stages and the register | (D4), Pair(r) |
| 2.9 | Theaters and spaces | (D5), 4.20 |
| 2.10 | Site masses and wire capacities | (D5), 2.8 |
| 2.11 | Hops | 2.12 |
| 3.12 | Items, demands and scripts | 2.9, 3.13, 3.16 |
| 3.13 | Tones, casts, palettes and direct prices | 2.8, 2.10, 3.13, 3.16, 4.17, 5.21 |
| 3.14 | Lane and slot actions; lyrics | 2.11, 5.23 |
| 3.15 | Voices, shows, houses and Audience | 3.13, 3.14, 4.20, 5.22–5.24 |
| 4.16 | Hosts and hospitality | Scope (not treated here) |
| 4.17 | Scores and uniform fees | Scope (not treated here) |

The dial clauses used by C01 are in §2.7 at every head: s^(−1000) ≤ zmin ≤ M, M^(100000d) ≤ 1/ε, and the statement that M ≥ 10^6 and M^10000 ≤ 1/ε. Section 2.7 reads the same at 0ddc6b2 and d96a925. At 0a2018a it takes the scale from SimultaneousFeasibilityOfPricesPartII §0.5 instead of SimultaneousFeasibilityOfPrices §1.5 and words its Checks differently; the dial clauses are identical.

**The probe.** A scratch copy of the README appends to the Needs lines of 2.8, 2.9, 2.10, 2.11, 2.12, 3.13, 3.14, 3.16, 4.17, 4.20, 5.21, 5.22, 5.23 and 5.24 exactly the parent ids that their Dependencies entries list, signed (`SimultaneousArithmeticRealization §§3.12, 3.13 and 3.15`): 23 ids in all. Results:

| check | package README | probe (parent on the Needs lines) |
| --- | --- | --- |
| `gate --sections` | 0 findings, exit 0 | 23 findings, exit 1: every line `UNRESOLVED: … SimultaneousArithmeticRealization §<id>: no roadmap has that name` |
| `gate --sections`, the same ids bare | 0 findings, exit 0 | 23 findings, exit 1, the same 23 lines |
| `gate --depcheck`, three runs back to back (README, probe, README) | 135 roadmaps, 671 edges, 0 problems | 135 roadmaps, 671 edges, 0 problems |

So the move adds nothing the dependency check reads: a name that is in no merge order, not on main and in no pull request gives no edge in either form. It adds 23 blocking lines to the section check, and the package gate of a repair refuses every one of them.

The bare form is no way out either. A second probe wrote the same 23 ids bare on the same lines (`SimultaneousArithmeticRealization 3.12; SimultaneousArithmeticRealization 3.13`). It also gave 23 findings, exit 1, all `UNRESOLVED: … no roadmap has that name`: the parent is signed elsewhere in this README (Conventions, Scope, contracts), so the reader takes the name. The brief's rule on signs also forbids that form.

**Why the remedy lies outside this package.**
- The parent becomes a supplier that can be checked only when its design is accepted and the intake places it in the merge order before SimultaneousArithmeticRealizationPartII. Both are board decisions, as is holding this package until then. The review itself says so ("the second is not in the hands of a fix worker").
- Then the move is mechanical. Put the 23 ids above on the 14 Needs lines (the probe script does exactly this). Delete the Needs-lines half of the Conventions bullet "Needs lines and Dependencies". Recheck the ids against the accepted numbering, the fourteen in the table plus 1.1, 2.7, 2.8, 4.16 and 4.17 from the prose.
- Stating the parent's objects in this part is no repair, as the review says. Scripts, houses, casts, bookings and Audience are filed for the parent (its filed text, family §§12–15). Parts II–IV cite them there, and the principles forbid planning them twice.

**The family's practice.** SimultaneousArithmeticRealizationPartIII's content pull request (#8995 at 0f121ac) uses the same Conventions bullet and keeps the parent off its Needs lines. Parts II (#8905) and IV (#8832) write the parent bare on their Needs lines (11 and 10 lines). In no part of the family is a parent citation one that the section check resolves before the parent has a text.

## Adversarial pass on the changed text

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| (D4) 2M/s ≤ M² | smallest dial M: s ≤ 10^(−6) and s^(−1000) ≤ M give M ≥ 10^6000 | 1/s ≤ M^(0.001); 2M/s ≤ 2·M^1.001; M² / (2·M^1.001) = M^0.999/2 ≥ 10^5994/2 ≥ 1 | holds | written |
| (D4) with the bound M ≥ 10^6 alone, as the text states it | M = 10^6, 1/s = M^(0.001) ≈ 1.0139 | 2M/s ≈ 2.03·10^6 ≤ M² = 10^12 | holds, so the stated reasons suffice | none |
| (D4) M² ≤ 1/ε | dial: M^10000 ≤ M^(100000d) ≤ 1/ε, M ≥ 1 | M² ≤ M^10000 ≤ 1/ε | holds | none |
| (D4) old chain (wrong variant) | #slots = M, #D = 1/s | slots of Pair(r) = 2M/s; M/s ≤ 1/ε gives only 2M/s ≤ 2/ε | short by a factor 2 | replaced |
| (D4) pairs of a label and a slot | M labels, M slots | M·M = M² ≤ 1/ε | holds | none |
| uses of (D4) | 2.8 route: #(stock slots) ≤ M ≤ 1/ε; 2.9(c): 2·#D ≤ 2/s ≤ 2·M^(0.001) ≤ 1/ε | both below 1/ε | hold | none |
| N01 page range | OAI26TSF: heading after the running head "270"; "In particular |S| ≤ M^5" after the running head "271" | printed pages 270 and 271 | pp. 270–271 exact | written (3 README places, `sources.toml`) |

## Checks

**Elaboration.** `lake env lean packages/SimultaneousArithmeticRealizationPartV/Suggested.lean`, run from the content checkout: exit 0, no output (the file declares nothing and is unchanged). It has no declaration, so there was nothing to put in a `#check @` file.

**Dependency check** (final README):

```
depcheck: 136 roadmaps, 680 edges, 0 problem(s)
```

The three paired runs later gave `depcheck: 135 roadmaps, 671 edges, 0 problem(s)`. The counts drift with the pull-request index between runs. No UPWARD, CYCLE or `moved:` line appeared in any run.

**Section check** (final README):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProducts (#9034 at ecc04ee); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); SimultaneousArithmeticRealizationPartIV (#8832 at 25cad9e); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); SimultaneousFeasibilityOfPricesPartIII (#8736 at cd8f9a2); ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); SimultaneousArithmeticRealizationPartIII (#8995 at 0f121ac); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousFeasibilityOfPricesPartII (#8496 at 2c424ca); SimultaneousFeasibilityOfPricesPartIV (#8871 at 28c2280)
sections: 0 finding(s) against dde383d0208e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations.** `roadmaps resolve` on the final README (main dde383d, 508 open pull requests, index of 2026-12-25T23:12:29Z) finds one citation nowhere: "41: SimultaneousArithmeticRealization §2.7", the parent (F01). It finds no Lean name nowhere. This is the same lead as before this round, shifted one line.

**Gate failures listed in the brief.** None were listed, and none were changed for.

## For the maintainer

- The package cannot clear F01 by itself. Merging it waits on the parent: an accepted design, placed in the merge order before SimultaneousArithmeticRealizationPartII. When that happens, the move of the 23 parent ids onto the Needs lines is mechanical (Evidence for F01). The same holds for Parts II–IV, which keep the parent off their Needs lines or bare on them.
- No id, name or statement that other roadmaps cite has changed.

## Filed text

| filed section | where in the roadmap | status |
| --- | --- | --- |
| §15 (a play exists) | 3.15 | same; only its locator line's page range changed (pp. 270–271) |
| §25 (the manuscript) | Comparison with the manuscripts, item 9 | same; only the page locator changed (pp. 270–271) |

The (D4) change is in the Conventions and touches no filed section.

## Beyond the filed text

Nothing added this round.

## Doubts about the filed text

None.
