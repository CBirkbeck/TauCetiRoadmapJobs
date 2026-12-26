# FIX-DESIGN-ObstructionToMixingPartIII~2

One review, REV-DESIGN-ObstructionToMixingPartIII. It has one finding, F01 (P2). The review's summary and its fidelity paragraph call it R01; its list numbers it F01, and F01 is the id used here. It also has six small corrections (C01–C06) and three format notes (N01–N03). Every item was checked against the manuscript, the formal library or the supplier designs, and each gets a section below. Edited: `packages/ObstructionToMixingPartIII/design/README.md`, `design/plan.json` and `sources.toml`.

## F01 (P2) — applied

6.22: "bounded log count", "few seed bits", "boundedly many layers" → e_j = exp((log d)^j) (§8.1, p. 167); log count ≤ e_13, |log unit| ≤ e_19, ≤ e_28 stacks of log count ≤ e_21, seeds ≤ H0/(log d)^10 bits; T = ⌈e_8⌉ layers (p. 341); sample point ≤ d^110; J − 2I overflow rows (p. 347). Witnesses: OAI26TSF lines 8253, 16850–16871, 16986, 17243, 17289.

## C01 (small correction) — applied

The 4.11 Check said the hypothesis "enters only through the beats of 5.15(b)". It now says it enters "through the beats of 5.15(b) and the clause (separated) of the cube in 6.19(e)". Witness: OAI26lib Geo/Assemble.lean, `sep := a.odd` (OAI26lib cache line 33).

## C02 (small correction) — applied

4.13 Locators: "reads dim V only through hub_all" → "through hub_all (the two views add to 1) and through the bound of the deficit, bounded (hubDim ≤ 1)"; `bounded` added to the Attic list (README, plan). Witness: Geo/Attic.lean `a.length` at cache lines 82 and 108.

## C03 (small correction) — applied

6.19(c) now reads "gap(19) + gap(30) ≤ toll, hence loss(r, f) + gap(30) ≤ toll for every internal step f". This is the filed form and the library's `Running.allowance` (Geo/Halt.lean, cache line 35). The route of (c) adds the step loss ≤ gap(19). The plan's statement of 6.19 follows.

## C04 (small correction) — applied

ObstructionToMixingPartII §3.13 (its board design: "Masks, attics and halls", masks as sets of nodes with share counts) is now cited at 1.3(d), 4.13 and 5.16(c), on their Needs and Dependencies, in Scope (§§3.13–3.15), the supplier contracts and plan.json. HyperfiniteLengthCategories §4.12 is not used: 5.18(a)'s internality is §4.10(c).

## C05 (small correction) — applied differently

The suggested sentence is also inexact: Layer 4 needs only Layer 0 here (4.11 none; 4.12 0.23, 4.11; 4.13 0.24, 4.11, 4.12). New: the dependencies force Layer 1 before 2 and 3, 0 before 4, 1–4 before 5, 5 before 6; Layers 2 and 3 are mutually independent, Layer 4 independent of 1–3.

## C06 (small correction) — applied

*Formal statements* no longer plans 1.1(a)–(c) and 3.8(b) in Lean: the file states no theorem; its docstring names the veto 6.21, the block 6.19(f) and the lengths of seats 4.13(c)–(d) with 0.24 as not statable, with the missing carriers (stocks, tables, readiness, clocks, ports, internal types, legality, R_G, length categories).

## N01 (format note) — applied

`Fin`, `Option.bind` and `Option.map` (1.1) are now marked "Lean core" on the Needs lines, in the route of 3.8(b), in the Dependencies, in Scope and in the supplier contracts. So are `Nat.div_add_mod`, `Nat.div_lt_iff_lt_mul` and `Nat.div_mul_le_self` (3.8(b)), found in Init/Data/Nat/Div/Basic.lean of the pinned toolchain. plan.json keeps the `mathlib:` prefix, the only library prefix its validator accepts.

## N02 (format note) — applied

In 6.21(b) the net is now "a net χ with vertices I and seeds J", with edge(χ, F). A Notation row records that the filed text and SamplingFromExpandingNets §1.6 write it as p. Here p is the stage and π a switch. χ appears nowhere else in this README or in SamplingFromExpandingNets.

## N03 (format note) — not actionable in this package: the sign waits for the suppliers to reach main

The sign can be added only when the six board-only suppliers reach the content repository's main. Until then the section check reads such ids as unresolved. Every cited id was resolved by heading in the suppliers' board designs. ObstructionToMixingPartII was read at its round-2 design, where §3.13 was confirmed.

## Questions for the author

Both questions are answered by the filed text of SimultaneousArithmeticRealization; that roadmap has no design yet.
- §1(a) defines validity with s^(−1000) ≤ zmin ≤ M and ε·M^10 ≤ 1.
- §1(c) defines a good cell with 1/M ≤ w ≤ s^1000. This is the "dust" bound the library calls `p.e.dust`.

The Check of 1.5 now cites SimultaneousArithmeticRealization §1.1(a) for the two bounds. The strip estimate in the route of 1.5(b) cites §1.1(c).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 6.22 paraphrase of Theorem 12.9 | d finite (d = e^2) and d infinite | d = e^2: log d = 2, e_8 = exp(256), e_13 = exp(8192), a definite number. d infinite: (log d)^8 is infinite, so T = ⌈e_8⌉ ≥ e_8 exceeds every standard n. | "bounded" and "boundedly many" are false; the explicit bounds are right | F01 |
| 6.22 *Parameters* | the clock's letters | q_c = n and d_c = res n (Notation: the clock's d is d_c); the manuscript's d is a different parameter | the old "d = res n" clashed with the manuscript's d | written d_c |
| 6.19(c) new clause | Running(r), so loss ≤ gap(19) | gap(19) = res(Nbar)^(−9500) and gap(30) = res(Nbar)^(−15000); their sum is ≤ 2·res(Nbar)^(−9500) ≤ res(Nbar)^(−2700) ≤ toll, because res(Nbar)^6800 ≥ 2 for res(Nbar) infinite | holds; without Running the loss clause can fail (loss(r, f) may be dim head(f) > toll) | C03 |
| 4.11 Check (2-torsion) | 6.19(e), 6.21 | (separated) = ker(id + id) = ⊥ taken from the console; 5.15(b) also takes it from the console | the corrected Check is true | C01 |
| C05 sentence | the Needs graph of the 24 sections | edges between layers: 2→1, 3→1, 4→0, 5→{1,2,3,4}, 6→{1,3,4,5}; none from 4 to 1–3, none between 2 and 3 | true as written; "every other step forced" would have been false for Layer 4 | C05 |
| 1.5 Check (validity) | M = 2^1000 | s^(−1000) ≤ M gives s ≥ 1/2 = M^(−1/1000), and ε·M^10 ≤ 1 gives ε ≤ 2^(−10000) = M^(−10). Then (ε/s)·M² ≤ 2·2^(−8000) = 2^(−7999) ≤ M^(−7) = 2^(−7000). | holds | locator added |
| 4.13 seats / C04 citation | m all nodes, m empty | sh(all) = #shares, so stake(all) = 1/2 and dim = dim V/2; sh(∅) = 0, so dim = 0 | unchanged statements; citation only | C04 |

## Checks

- Plan validator (`design.validate_plan`): `[]`; summary unchanged: "7 layers, 24 targets, 56 tests, 2 gaps (2 for suppliers)".
- Dependency check:

```
candidate: ObstructionToMixingPartIII is not in the merge order yet; checked as if placed after SamplingFromExpandingNetsPartII (the intake inserts it when its design is accepted)
depcheck: 153 roadmaps, 795 edges, 0 problem(s)
```

- Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); SamplingFromExpandingNets (#9158 at 095dbb5); SamplingFromExpandingNetsPartII (#9109 at e04776a)
sections: 0 finding(s) against 94c5e3c05e7b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `roadmaps resolve` reports the same six board-only suppliers as before: ObstructionToMixing, ObstructionToMixingPartII, SimultaneousArithmeticRealization, and HyperfiniteLengthCategories with its Parts II and III. It reports no Lean name.
- A design has no `Suggested.lean`, so nothing was elaborated and no `#check` was run.
- No gate failures were listed for this round.

## For the maintainer

- No section id, clause letter or name that another roadmap cites has changed. The four consumers' citations of §§6.20–6.21 stand.
- The package must write a `Suggested.lean` that states no theorem: only a docstring and at least one Mathlib import, as the new *Formal statements* bullet plans.
- The ObstructionToMixingPartII §3.13 citation rests on that roadmap's design under review on the board. If that design renumbers its Layer 3, the citation follows it.
- Ownership against open pull requests was not re-checked. This round adds no construction; `overlaps.md` lists no pull request that changes this roadmap.

## Filed text

| Filed section | Here | Status |
| --- | --- | --- |
| §1 Phase shifts | 1.1 | same (`Fin`, `Option.bind`, `Option.map` named as Lean core on the Needs line, N01) |
| §3 The rotor; offsets, filters, slices, tints | 1.3(d) | same, with the owner of node masks cited (ObstructionToMixingPartII §3.13, the filed "masks (§13)"; C04) |
| §5 Momentum; solo recipes | 1.5 | same (validity and good-cell locators added to the route and the Check) |
| §8 Bands and ferries | 3.8(b) | same (Euclidean lemmas named as Lean core, N01) |
| §11 Consoles | 4.11 | same (the added Check corrected, C01) |
| §13 Switches and the sizes of seats | 4.13 | reworded (mask owner cited, C04; library-locator sentence, C02) |
| §16 The laser of a step | 5.16(c) | same, mask owner cited (C04) |
| §19 The cube of a running recipe | 6.19(c) | same: the filed form "loss + gap(30) ≤ toll" restored beside gap(19) + gap(30) ≤ toll (C03) |
| §21 The veto | 6.21(b) | reworded: the net p written χ, recorded in Notation (N02) |
| §22 What the manuscript states | 6.22 | reworded: the filed bounds restored (F01) |

## Beyond the filed text

- 6.22 defines the manuscript's scale e_j = exp((log d)^j) with its locator, §8.1 (p. 167). The filed §22 uses e_13 to e_28 without defining them. 6.22 also gives printed pages for the sample point (p. 346) and the overflow rows ("Commutativity of the completion maps", p. 347). Both pages were read in OAI26TSF; their running heads match their page positions.
- The order sentence of "How to read the build" (C05).
- The letter χ for a net (N02).
- The SimultaneousArithmeticRealization §1.1(a) and §1.1(c) locators in 1.5.

## Doubts about the filed text

None.
