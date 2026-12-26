# FIX-RT-ObstructionToMixingPartIII~1

Two red-team reviews of round 1: RT-ObstructionToMixingPartIII~1a (one finding F01, small corrections C01–C03, format note N01) and RT-ObstructionToMixingPartIII~1b (one finding F01, small correction C01, format notes N01–N02). Both findings are right and applied. 1a/C03 is the same defect as 1b/F01 and is settled with it. Every small correction and format note is applied except 1b/N01, which asks for nothing yet (below). Edited: `packages/ObstructionToMixingPartIII/README.md` only. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json`, `additions.json` and `additions/` are unchanged.

## RT-ObstructionToMixingPartIII~1a/F01 (P2) — applied

Re-raised: N03 of FIX-DESIGN-ObstructionToMixingPartIII~2. That answer gave as its reason that the sign had to wait for the suppliers to reach main. That reason has lapsed for ObstructionToMixing, which is now in the open pull request that adds it (#9253, head f5caab5).

Changed: all 76 citations of ObstructionToMixing on the Needs lines and in the Dependencies paragraphs went from `ObstructionToMixing 5.24` to `ObstructionToMixing §5.24`, one id per item as before (lines 190, 241, 268, 285, 306, 331, 348, 367, 398, 428, 445, 560, 616, 691, 718, 749, 815). In the Conventions bullet "Citing the suppliers" (line 32), ObstructionToMixing moves from the bare-form list to the list of roadmaps cited with the sign everywhere. The bullet's example is now `ObstructionToMixingPartII 2.8`, and its numbering sentence reads "ObstructionToMixing and these roadmaps number their sections by layer in the same way".

Evidence: every cited id exists at the head of #9253 (§§1.1, 1.6, 2.8, 2.9, 2.12, 3.13–3.15, 3.17, 3.18, 4.19–4.22, 5.24, 5.26, 5.27). I diffed each cited section between the board's accepted design (`packages/ObstructionToMixing/design/README.md`, the text the earlier reviews checked) and that head. The statements are unchanged. Only these differ: added `Lean:` lines, longer Needs lines (for example §3.14 now also needs 1.5 there), a reworded Check of §§4.19 and 4.22, and a route detail in §§2.12(d), 3.13(c) and 5.24. The section check now reads ObstructionToMixing at #9253 and reports 0 findings. `depgraph.sign_problems` reports 0 problems. `supplier_edges` now gives an edge to ObstructionToMixing (19 lines); before, there was none. The other five suppliers keep the bare form (1b/N01 below).

## RT-ObstructionToMixingPartIII~1b/F01 (P2) — applied

This also settles RT-ObstructionToMixingPartIII~1a/C03.

Changed, old → new:
- 2.7 Check "β is a fraction": "1/8 ≤ β ≤ α ≤ 1 (ObstructionToMixing §3.15)" → "1/8 ≤ β ≤ α (ObstructionToMixing §3.15) and α ≤ 1 (ObstructionToMixing §3.13(a))".
- 5.16(d) route: likewise "1/8 ≤ rate(f) ≤ 1, from 1/8 ≤ β ≤ α (§3.15) and α ≤ 1 (§3.13(a))".
- 5.14(a) route: §3.13 is added to the list of sections, and the step "cols ≤ β·rows ≤ rows" now says "as β ≤ α by §3.15 there and α ≤ 1 by §3.13(a) there".
- `ObstructionToMixing §3.13` is added to the Needs lines of 1.5, 2.6, 5.14 and 5.16, and to the matching sentences of the Dependencies of Layers 1, 2 and 5.

Evidence: at the head of #9253, §3.15 proves "1/8 ≤ β ≤ α; …" and has no upper bound 1. §3.13 defines t, u, h, I and α of a rise, and its (a) ends "and 1/4 ≤ α ≤ 1". 1.5 reads h_f (posZ_f at knots_(h_f)), and 2.6 reads t_f and h_f.

Same pattern, also repaired:
- 3.10 defines tail(f) and the tosses with the rise's I, and 3.9's route uses I (C ≤ I, the cylinders with n = I and 2I). `ObstructionToMixing §3.13` is added to both Needs lines and to the Layer 3 Dependencies.
- 2.7(b) states "ok(x) gives β ≤ …" and its Check cites §3.15, but its Needs line omitted §3.15. `ObstructionToMixing §3.15` is added there and to the Layer 2 Dependencies.
- The Conventions bullet "The stage and its constants" (line 36) put I among the palette constants of §3.15. I and 1/4 ≤ α ≤ 1 are now attributed to §3.13, and the palette list ends at good.
- The contract line `§§3.13–3.15` read "1/8 ≤ β ≤ 1". It now reads "1/4 ≤ α ≤ 1 (§3.13(a)) … 1/8 ≤ β ≤ α (§3.15)", and its users are "Layers 1, 2, 3 and 5".

A scan of every own section for ObstructionToMixing ids used in the body but missing from its Needs line now finds none, apart from 6.22, which compares and needs nothing.

## Small corrections and format notes

All applied as asked, except 1b/N01:
- 1a/C01: HyperfiniteLengthCategories §2.5 has clauses (a)–(e) on transfer and the quotation, and no clause on choice (board design, `packages/HyperfiniteLengthCategories/design/README.md`).
  - The route of 0.24 ("A bounded progression") now says what it transfers: for a finite set A and s ⊆ A, some sequence t_0 = s, t_1, … has each t_(i+1) an advance of t_i, since every subset has one.
  - The contract line for §2.5 drops "internal choice" and names this use instead.
- 1a/C02: the Checks "One column" of 3.9 and 5.17 now say the case is formal. No step has cols = 1, since cols ≥ ⌊A^64/8⌋ by ObstructionToMixing §3.15. The computations themselves are unchanged.
- 1a/N01: 6.22 now says the allowed index sets are "those that are empty or internally finite of log size at most d^(0.00002 + o(1))".
- 1b/C01: 5.16(c) now says its first clause "is 4.13(c) restated for use in (d) and in 5.17". The clause stays, as filed.
- 1b/N02: the Check "The zero object" of 4.11 now says "active in the sense of 6.21(a)".
- 1b/N01: no change. ObstructionToMixingPartII, SimultaneousArithmeticRealization and HyperfiniteLengthCategories I–III still have no content pull request: `roadmaps resolve` lists all five as found nowhere, and the section check does not read their ids. The note itself says their items take the sign once they gain one, as ObstructionToMixing's now do.

## Citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.5 | ObstructionToMixing §3.13 | yes (#9253 head) | yes: h of a rise | posZ_f at knots_(h_f) |
| 2.6 | ObstructionToMixing §3.13 | yes | yes: t and h of a rise | ratio t_f; farm at h_f; (1 − s²)·C·(1 + t_f)^8 ≤ R |
| 2.7 | ObstructionToMixing §3.15 | yes | yes: β = α − A^(−40), 1/8 ≤ β ≤ α | β in 2.7(b); Check also cites §3.13(a) for α ≤ 1 |
| 3.9 | ObstructionToMixing §3.13 | yes | yes: I = width(bit) | route: C ≤ I, cylinders with n = I, 2I |
| 3.10 | ObstructionToMixing §3.13 | yes | yes: I | tail(f) = ribbon(f.s, f.a, good, I − good) |
| 5.14 | ObstructionToMixing §3.13 | yes | yes: (a) 1/4 ≤ α ≤ 1 | cols ≤ β·rows ≤ α·rows ≤ rows |
| 5.16 | ObstructionToMixing §3.13 | yes | yes: (a) α ≤ 1 | rate(f) = ★β_f ≤ 1 |
| all Needs lines | ObstructionToMixing §§1.1, 1.6, 2.8, 2.9, 2.12, 3.14, 3.15, 3.17, 3.18, 4.19–4.22, 5.24, 5.26, 5.27 | yes | yes; statements unchanged from the design the reviews checked (section diff above) | sign added only |

## The adversarial pass on the changed text

| statement | instances tried | values | result | change |
| --- | --- | --- | --- | --- |
| 5.14(a) route: cols ≤ rows | β at the ends of its range, rows = A^64 | β ≤ α ≤ 1 gives cols = ⌊β·A^64⌋ ≤ A^64; at α = 1/4: cols ≤ ⌊A^64/4⌋ | holds | §3.13(a) cited |
| 5.16(d): 1/8 ≤ rate(f) ≤ 1 | β = 1/8 (lower end), α = 1 (upper end) | rate = ★β ∈ [1/8, ★α] ⊆ [1/8, 1] | holds; the laser's 0 ≤ p ≤ 1 is met | §3.13(a) cited |
| 2.7 Check | same | an ok slot kept by ≥ tests/8 designs | holds | attribution |
| 0.24 route, progression | A = [2], s = {0} | t_0 = {0}; #s = 1 ≤ #(A∖t_0) = 1, v = {1}, t_1 = A; #s = 1 > #(A∖A) = 0, v = ∅ ⊆ s, t_2 = s∖∅ = {0}; δ(t_1) − δ(t_0) = δ(v) = δ({1}) = δ(s) | sequence exists at every step; finite statement true, transfers by §2.5(c), (e) | wording |
| 0.24, empty A | A = ∅ | only s = ∅; t_i = ∅ for all i; the route's case "A empty" already concludes | holds | none |
| 3.9 / 5.17 formal Checks | the least possible cols | β ≥ 1/8, rows = A^64 with A = n^500 ≥ 2^20000, so cols ≥ ⌊A^64/8⌋ ≥ 2^1279997 | cols = 1 never occurs; formal reading as stated | Check reworded |
| 5.16(c) remark | m = all, m = ∅ | dim view(★Seat all) = res(1/2) by 4.13(c) and §4.16(a); ∅ gives 0 = 0 | identical to 4.13(c) | parenthesis |
| 4.11 Check | V = 0 | every ker ρ.gate(g) is ⊥ = ⊤, so Active(L, ρ) of 6.21(a) holds; dim V = 0 ≠ 1 | holds | pointer |
| Conventions: I and α in §3.13 | §3.13 at #9253 | I = width(bit) = 2^(cat + bit); (a) 1/4 ≤ α ≤ 1 | matches | attribution |

## Checks

- `Suggested.lean` is unchanged and declares nothing, so there was no `#check` scratch file to compare. `lake env lean packages/ObstructionToMixingPartIII/Suggested.lean`, run from the content checkout, exited 0 with no output.
- Dependency check (`gate --depcheck … --movable`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ObstructionToMixing (#9253 at f5caab5); ActivationOfProjectedProductsPartII (#8982 at 63c359e); SamplingFromExpandingNets (#9158 at 095dbb5); SamplingFromExpandingNetsPartII (#9109 at e04776a)
sections: 0 finding(s) against 1137a882c13a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
depcheck: 155 roadmaps, 808 edges, 0 problem(s)
```

- Section check (`gate --sections`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ObstructionToMixing (#9253 at f5caab5); ActivationOfProjectedProductsPartII (#8982 at 63c359e); SamplingFromExpandingNets (#9158 at 095dbb5); SamplingFromExpandingNetsPartII (#9109 at e04776a)
sections: 0 finding(s) against 1137a882c13a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

- `depgraph.sign_problems` on the README, with the nine supplier names: 0 problems.
- `roadmaps resolve`: the same five leads as before, all board-only suppliers: ObstructionToMixingPartII, SimultaneousArithmeticRealization, and HyperfiniteLengthCategories with its Parts II and III. No Lean name was found missing.

## For the maintainer

- The README now cites ObstructionToMixing with the section sign. The section check reads those citations against the open pull request that adds ObstructionToMixing, so this roadmap's pull request depends on that one. ObstructionToMixing is already earlier in the merge order. No id of this roadmap changed, and no other roadmap needs an edit.
- No gate failures were listed for this round.

## Beyond the filed text

Beyond the filed text: the formal-case remarks in the Checks of 3.9 and 5.17, and the explicit finite statement transferred in the route of 0.24 (a section written here, not filed). Nothing else was added.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Owned elsewhere; notation (Part I §15: "β with 1/8 ≤ β ≤ α ≤ 1", rises with t, h in §13) | Conventions "The stage and its constants"; contract line §§3.13–3.15 | reworded: α ≤ 1 and I are cited to ObstructionToMixing §3.13(a), the section that states them; 1/8 ≤ β ≤ α stays at §3.15 |
| §7 | 2.7 (Check, Needs line) | same; Check attribution only |
| §9 | 3.9 (Check, Needs line) | same; Check marked formal |
| §10 | 3.10 (Needs line) | same |
| §14 | 5.14 (route (a), Needs line) | same; route cites §3.13(a) |
| §16 | 5.16 ((c) remark, route (d), Needs line) | same; (c) kept as filed with a remark that it is 4.13(c); route (d) "1/8 ≤ β ≤ 1" attributed to §§3.13(a) and 3.15 |
| §17 | 5.17 (Check) | same; Check marked formal |
| §22 | 6.22 | reworded: one phrase on the allowed index sets |
| §5, §6 | 1.5, 2.6 (Needs lines only) | same |
