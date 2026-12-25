# FIX-DESIGN-RestrictionSpacesOfStationsPartV~2

Repair of the design after the review REV-DESIGN-RestrictionSpacesOfStationsPartV (three findings F01–F03, P2; small corrections C01–C03; format notes N01–N02). Edited: `packages/RestrictionSpacesOfStationsPartV/design/README.md`, `packages/RestrictionSpacesOfStationsPartV/design/plan.json` (three test lines). `sources.toml` is unchanged.

## F01 (P2) — disputed

The bare form (`RestrictionSpacesOfStationsPartIV 2.9; RestrictionSpacesOfStationsPartIV 4.15`, the roadmap's name before every id) stays on the 22 *Needs:* lines and in the four Dependencies paragraphs, and so does the Conventions sentence that announces it. The evidence below was computed on scratch copies.

What the finding gets right: today neither check reads these 103 citations. The six suppliers (RestrictionSpacesOfStations, its Parts II–IV, HyperfiniteLengthCategories and its Part II) are board designs only: not on content main, and not in an open roadmap pull request. What it gets wrong: that an edge is lost, that the 14 ids shared with this roadmap's own sections are read as its own, and that either proposed form would help.

1. **Signing produces 103 defects and no edge.** The copy with `§` restored on the Needs lines and in the Dependencies paragraphs (206 replacements) gives `sections: 103 finding(s)`, each `UNRESOLVED: … RestrictionSpacesOfStationsPartIV §2.9: no roadmap has that name` (37 RestrictionSpacesOfStationsPartIV, 22 Part II, 19 HyperfiniteLengthCategoriesPartII, 14 HyperfiniteLengthCategories, 6 RestrictionSpacesOfStations, 5 Part III). The brief counts every UNRESOLVED line as a defect of the README.
2. **The layer form is refused too.** The review says `RestrictionSpacesOfStationsPartIV Layer 2 (crates)` "is read as an edge to the roadmap". I rewrote only the Needs line of 1.2 that way. The section check then gave `UNRESOLVED: … RestrictionSpacesOfStationsPartIV Layer 1: no roadmap has that name`, the same for Layer 2, and 35 findings in all: the layer citation puts the name among the unknown roadmaps, and every bare RestrictionSpacesOfStationsPartIV id after it is then refused as well. The depcheck was unchanged (`138 roadmaps, 679 edges`, still placed "after PressureLawsAndTaggedPacketsPartIII").
3. **The bare form loses nothing once the suppliers can be read.** I made a scratch clone of the content repository and added the six supplier designs at their current board heads: RestrictionSpacesOfStations 0f1cd90, Part II d58d6e2, Part III from the board's main, Part IV bc9da27, HyperfiniteLengthCategories b8bf133, Part II c84f4eb. I also added the open heads of PressureLawsAndTaggedPackets and Part III, then read `gen_goals.Closure(...).stated_edges` for this roadmap:
   - bare: 187 edges (77 internal, 103 to the six family roadmaps, 7 to PressureLawsAndTaggedPackets), 0 unresolved;
   - signed: the same 187 edges, byte for byte;
   - the family ids deleted: 84 edges, and its 77 internal edges are identical to those of the bare form.

   So none of the 14 shared ids (1.1–1.6, 2.7–2.9, 3.10, 3.13, 3.14, 4.17, 4.18) is read as this roadmap's own, and all 38 distinct family ids resolve. In the same clone, `check_sections.py --roadmap RestrictionSpacesOfStationsPartV --strict` gives `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED`.
4. **The depcheck reads the bare form as soon as a supplier is in the merge order.** The board's current merge order (its main, where RestrictionSpacesOfStationsPartIII is accepted at line 548) places the bare README "after RestrictionSpacesOfStationsPartIII" with 680 edges, the same as the signed copy. The review's "after PressureLawsAndTaggedPacketsPartIII" comes from the job's merge-order file, which lists none of the family.

The edges therefore appear by themselves, in the bare form, as the suppliers reach the merge order and the content repository. The signs go back once each supplier is on content main or in an open roadmap pull request, which is the precedent of the sibling parts of this family. Placing this roadmap after its family suppliers is the intake's merge-order decision; no form of this README can make it now.

## F02 (P2) — applied

The first Check of 2.7 was wrong, as the review says: [O : U·O] is infinite, because U·O ⊆ C(k, 1) and [O : C(k, 1)] = q_c^k for every k (RestrictionSpacesOfStationsPartIV §2.9(b) at K = ℚ), so both volumes were 0. The Check is replaced by X_c = lat(X_j) and Y_c = U²·lat(X_j) for a cabin (j, 1) over ℚ. Then r^*(Y)_c = U·lat(X_j) = r_*(X)_c, and both terms are (1/a_i − 1/b_i)·μ_c/area, the index being q_c on both sides. The former pair O, U²·O stays in the Check as the negative control (both terms 0). The plan's test "volume of U" follows.

Pattern: no other Check uses [O : U·O]. The Check of 1.6 uses C(1, 1), of index q, and the Check of 3.12 uses U·lat(X_j); both are right. The Layer 2 Examples line stays true.

## F03 (P2) — applied

Right: with "infinite" alone the Check fails. H = ⌈v(G)⌉ is infinite because G > ⊥ (HyperfiniteLengthCategoriesPartII §1.2, Checks), and it is ≼ 1 because H ≤ 2·v(G). And 1/H is not tiny, since (1/H)·v(G)² > v(G)²/(v(G) + 1) > 1. The Check now takes "1/H tiny, for instance H = n (F4)": f ≈ g, ∫f = 1 and ∫g = 0, and the mass H is not ≼ 1, since H ≤ v(G)^k would give 1/H ≥ v(G)^(−k). The ⌈v(G)⌉ case is kept as the contrast, and the plan's test "mass condition" follows. No other place in the README uses "infinite" for "not moderate".

## Small corrections and format notes

All applied; none disputed.
- **C01.** The Summary bullet now says "monotone between linked families (vol(X, Y) ≤ vol(W, Z) when W ≤ X, Y ≤ Z and W_c, Z_c are commensurable at every c)", as in 0.22(c), and "unchanged under families of injective linear maps", as in 0.22(e), where it had said "monotone" and "invariant under automorphisms".
- **C02.** Provenance item 1 is reworded: "defines a step module's local length as a residue, that of its module length integrated over the shell with respect to dr/r² and normalised by n²ND". The longest runs it shares with OAI26TSF line 21910–21912 are three words long ("its module length", "over the shell").
- **C03.** *Formal statements* now says that the remaining statements are not statable at the pins, and names the missing carriers: prisms, the lattices of a prism, internal types and scales, slots and lattice modes. The promise of a companion Lean file stated against other roadmaps' files is gone.
- **N01.** One sentence is added under *Words with other meanings* on the uses of R, J and h. The h of 4.20 (a universal order) is included too.
- **N02.** A Check is added to 3.10: at p = 2 and N = 10, the band (0.55, 0.9) lights the cells 2–7 at lap −1. The layers run from 2^(−0.8) ≈ 0.574349 to 2^(−0.2) ≈ 0.870551; cell 1 starts at 0.535887 and cell 8 ends at 0.933033; laps −2 and 0 contribute no layer. With s.b ≤ b (so J ≥ 0), the room has shift −1, which is a shift because shifts are all j ≤ J (PressureLawsAndTaggedPacketsPartIII §3.7). The plan gains the test "negative laps".
- **The review's question on the third Check of 3.10.** The clause it asked for is added. At a chip lit by s, the room of t has the smaller order (m_t(n), or 0 if the chip is unlit by t). U acts on the power lattice of an order-m cabin at a with step m·[K:ℚ]·μ_c (RestrictionSpacesOfStationsPartIV §§1.4(c) and 4.16(d), K being Galois at an atlas). So the two power lattices differ, which proves B_t(a) ≰ B_s(a) there. The earlier "g_room(s) ⊊ g_room(t)" alone did not prove it.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.7 Check (new pair) | K = ℚ, cabin (j, 1), r = U· | [lat : U·lat] = q_c (step μ_c); [U·lat : U²·lat] = q_c; both terms (1/a_i − 1/b_i)·μ_c/area | true | F02 |
| 2.7 Check (control) | X = O, Y = U²·O | [O : C(k,1)] = q_c^k ≤ [O : U·O] for every k, so infinite; both terms log 0 = 0 | true | F02 |
| 1.4 Check | H = n; H = ⌈v(G)⌉, v(G) ≥ 2 | 1/n tiny (F4), ∫f − ∫g = 1, n ≤ v(G)^k impossible; ⌈v(G)⌉ < v(G) + 1 ≤ 2v(G) ≤ v(G)², v(G)²/(v(G)+1) ≥ 4/3 > 1 | true; 1.4(a) not contradicted (with H = ⌈v(G)⌉ its hypothesis f ≈ g fails) | F03 |
| Summary, monotone | W = 0, X = 2ℤ, Y = Z = ℤ | vol(X, Y) = log 2 ≈ 0.693147 > vol(W, Z) = log 0 = 0; W, Z not commensurable | linking needed, now stated | C01 |
| Summary, injective maps | u = 2· on ℤ, X = 2ℤ, Y = ℤ; u = 0 | vol(4ℤ, 2ℤ) = log 2 = vol(2ℤ, ℤ); zero map: vol(0, 0) = 0 ≠ log 2 | injectivity needed, stated | C01 |
| 3.10 Check, negative lap | p = 2, N = 10, (0.55, 0.9), laps −4…2 | active cells {2,…,7}, all at lap −1; pitches 2^(−0.7) ≈ 0.615572 … 2^(−0.2) ≈ 0.870551 ∈ (0.55, 0.9); band b ≤ 2a: 0.9 ≤ 1.1 | true | N02 |
| 3.10 third Check | K = ℚ, m_t = 1 < m_s = 2, canonical; chip lit by s only; no chip lit by s | U-steps μ_c against 2μ_c; 0 against m_s·μ_c; with no lit chip the claim is empty, B_s = B_t = everything | true at every chip lit by s | clause added |
| Provenance item 1 | OAI26TSF Definition 16.5 (p. 439) | integrate module length against dr/r² over the shell, divide by n²ND, take the residue: same three steps | faithful | C02 |

## Checks

Dependency check, after the edits:

    candidate: RestrictionSpacesOfStationsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
    depcheck: 138 roadmaps, 679 edges, 0 problem(s)

No UPWARD or CYCLE line. With the board's current merge order (its main), the same README gives "placed after RestrictionSpacesOfStationsPartIII", 680 edges, 0 problems (F01).

Section check, after the edits:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The worker's residue and private-path scans on the README are both clean. A design has no `Suggested.lean`, so nothing was elaborated.

## Supplier citations, re-resolved this round

Every family citation (Needs lines, Dependencies, prose) was resolved against the supplier designs at their current heads. Since the review read it, RestrictionSpacesOfStationsPartIV has moved from e8bcd2d to bc9da27. It gained a Layer 0 (its 0.23: lattice modes, tensor units and universal orders, stated there as belonging in Part II) and no longer cites Part II. Every id this roadmap cites still exists with the subject used, including the Check "Exponent 0" of its §5.21 that the Check of 4.20 cites. RestrictionSpacesOfStationsPartII still has §§1.6 and 4.18, and HyperfiniteLengthCategoriesPartII (now with a Layer 0) keeps 1.1, 1.2, 1.4, 2.6, 4.10 and 4.11. Unresolved: none.

## For the maintainer

- No name of this roadmap changed, and no id changed. Its consumers (RestrictionSpacesOfStationsPartVI, InterpolationAtRetainedPlaces) are unaffected.
- The six family suppliers are cited bare on Needs and in the Dependencies paragraphs until each one is on content main or in an open roadmap pull request; then the signs go back. Their placement before this roadmap in the merge order is the intake's to make.
- Ownership against open pull requests: no new construction was introduced this round, so nothing new needed checking.
- No passage of the review was suspicious.

## Beyond the filed text

New this round, all in Checks: the 3.10 Check on negative laps; the negative controls in the Checks of 2.7 (the pair O, U²·O) and 1.4 (H = ⌈v(G)⌉); the clause on U-steps in the third Check of 3.10; and the sentence on R, J and h in the Conventions.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §21 | Provenance, item 1 | reworded (C02: the comparison with M2 Definition 16.5 in the roadmap's own words; content unchanged) |

No other filed section was touched. The Checks changed or added (1.4, 2.7, 3.10) are beyond the filed text, and the statements of §§4, 7 and 10 are unchanged.
