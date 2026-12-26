# Review of InterpolationAtRetainedPlaces (pull request #9373 at 0befce8)
**Verdict:** accepted

**Summary.** Accepted. The fifteen sampled sections and the four headline theorems (the ceiling, the spin, the dial and the discount) agree with the formal library at their locators, every numerical Check recomputes, and I found no false or unsupported statement; `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and one format note, none blocking: the pull request's description says that every roadmap off main is a consumer, though four suppliers are neither on main nor in its merge-order paragraph, and the Downstream consumers list leaves out sections that Parts II and V cite. Two questions are left for the human reviewers: those four suppliers have no pull request, so nothing holds this merge back until they land; and two definitions in the Lean file match the source library.

## C01 — The description says every roadmap off main is a consumer, but four suppliers are neither on main nor in its merge order

A reader of the description concludes that this pull request can merge once the listed pull requests have. The prose says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." At this head, 4.15 and 6.21 need HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII (their sections are listed in the Dependencies of Layers 4 and 6, lines 554 and 776), and 6.20(b)–(d) need SimultaneousArithmeticRealization §§2.7, 2.8, 3.12, 3.13 and 3.15 (line 776). None of the four is on main or has a pull request, so the merge-order paragraph cannot list them.

A sentence that would be right: "Four suppliers are not yet pull requests: HyperfiniteLengthCategories and its Parts II and III, which 4.15 and 6.21 use and which come before this roadmap in the merge order, and SimultaneousArithmeticRealization, which 6.20(b)–(d) use and which the merge order does not yet place. This pull request merges after them."

## C02 — The Downstream consumers list leaves out sections that Parts II and V use at their heads

The list is the record of who depends on which section, so a later change to an unlisted section would not show up as touching a consumer. In the bullet for Part II (line 781), these uses at the head of the InterpolationAtRetainedPlacesPartII pull request are missing: 1.3(a), cancelling a nonzero multiplier in a tag (its README line 592); 2.10(b)–(c), the masked cap and the coat (lines 596 and 830); and 3.14, Denom and twists (line 377). The bullet for Part V (line 784) names only 5.16(d), but the InterpolationAtRetainedPlacesPartV head also uses 5.16(a) (its lines 89, 210 and 286) and 5.16(b) (lines 278 and 611). Adding these to the two bullets fixes it. The other sections those parts name (3.13 and 4.15 in Part III; 1.1, 1.2, 2.7 and 5.17 in Part IV; 3.13 in Part V) are named only to say that their own objects of the same name are different ones, so they need no entry.

## N01 — The opening overview runs to about 940 words, against the guide's 500 or so for a long roadmap

The four headline statements with all their hypotheses make up most of the length. If you want it shorter, they could move under a `## How to read the build` heading straight after the overview, or the overview could keep each one in a single clause.

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 marks | predicate holding nowhere; trivial mark; A = 0 | nowhere: m(x, 0) false, so not a mark; trivial: all four laws; A = 0: everything holds / Fr/Mark.lean fields sub, carry, vanish, zero | true | none |
| 1.2 shades, dyes, clearing | (1/2, 1/3) over ℚ; d = 0 allowed | 6 clears to (3, 2), 12 to (6, 4) = 2·(3, 2), same Pass; d = 0 would make shade(m) trivial / Clears asks d ≠ 0 | true | none |
| 1.3 hue | n = 0; t = 0.3, 0.2 at n = 5, 3; c = 0 | m(0) = 0, an order-0 tag holds; ⌈1.5⌉ = 2 ≥ ⌈1.0⌉ = 1; ⌈0.9⌉ = ⌈0.6⌉ = 1; c = 0 tags everything / tag_mul_cancel asks c ≠ 0 | true | none |
| 1.4 dye mask | A(σ) = 1; single entry A_12 = 1 | maskMap = spray(v − u); row 1 of act(A)F is F(σ)(2), needs sh(σ,1) = sh(σ,2) / act_palette has this hypothesis | true | none |
| 2.7 boxes | x = 0, 1, 2, 2.5, −10; α = X(1)² | side 1, 3, 8, 13, 1; log 1 = 0 > −9 = x + 1; 9 = 3², both sides 2.197225 / Tin.log_card, log_card_le | true | none |
| 2.8 small decks | w = z = 3; cube over ℤ, w = 1; I = ℕ | 2e³ = 40.171 ≤ e⁴ = 54.598; support {0, 1, 2}, ent 1.098612 ≥ 1; sum of point decks Small(f, 2, ·) / Capacity.lean | true | none |
| 2.9(b) ceiling (headline) | ℚ(i), stamps ((1,1.5),½), ((1.5,2),1), n = 4; one stamp ((1,2),1), n = 2, w = 2, o = 1 | ℓ = 1.961658 = n·Σtℓ, breadth 6 ≤ 10; 0.613706 + 257.494936 = 258.108642·C / ceiling: Harvest, Galois, no PrismAPI | true | none |
| 3.12 swatches | ℚ(i) basis (1, i); m = 3; #I = 3, #L = 2, height 12 | B = 0 gives r ≤ 20, tiling radius 3 gives r ≤ 4; discFactor(3) = 4; 12/3 = 4 = 2·(12/6) / rad_bound, mono_paint, all_paint | true | none |
| 3.13(b) spin (headline) | ℚ(i), #L = 1, m = 1, ℓ = log 2, g = 1, u = v = 0, w = 10; w = −1 | 2·(20 − 0.693147 − 0.735759) = 37.142188; side(−1) = 1, e_x = 0 ≥ −C / spin, rod_block | true | none |
| 4.15 dial (headline) | s = ((1,2),1), x = 1.5; reversed convention | 0.405465 + 0.287682 = 0.693147 = μ_s; reversed: id∘0 = 0 ≠ id = dial(min(x, y)) / Dial.lean dial_on, notch_rank, dial_rank | true | none |
| 5.16 hearing | k_D = 0; μ = 0.1, e = 2, c = (1, 1.5) | 𝔡 = R, Value iff ρ ≤ 0; raise for t ≤ 0.133333, lower for t ≥ 0.2 / played_lo t·c.b ≤ dμ, played_hi dμ ≤ t·c.a | true | none |
| 5.17 dispatch, solo, duo | m = 0; K = ℚ | β_X = 1 and g_X = F (RSS-IV §4.16(b)); one colour, c_X = X_j^m with X_j = Ξ_j / dispatch, solo, Letter.duo hypotheses match | true | none |
| 5.18 value | m = 0; single vectors | Θ = F^L, weave = T^I, sep(j, 0) = F, both lengths 0; braid(β_X(σ)e_(σ,i)) ∈ g_X / weave_cost, warp, Letter.value | true | none |
| 5.19 discount (headline) | D = 2, #L = 1, m = b = n = 1, p = 2, err = μ = e^(−1) | 4·(2 log 2·1.367879 + 0.367879) = 9.056652 = 5.545177 + 3.511475 / discount, lint, lint_covers in RM/Price.lean | true | none |
| 5.22 price | p = 2, N = 10, h = 1, μ = 0.01; p = 3, N = 5, h = 2, μ = 0.3; k_D = 0 | 0.720167 ≤ 0.752897; depths (9, 11, 13, 17, 20), 2.562739 ≤ 3.037151; bound −r ≥ 0 / Mesh.price | true | none |
| 6.20(a) codes | masses ½, ⅓, x = 1; a mass 0 | 1 + 2 + 4 + 1 = 8 codes, all with n ≤ 6; mass 0 gives infinitely many of volume 0 | true | none |
| 6.21 product ores | I empty; two factors | count 0, cap 0, zone the empty product of dim 0; zone = zone(x₁) × zone(x₂) / orePi, sizes, fine, ingot | true | none |
| `log_card_le_mul_log_side` | I empty; α = X(1)², x = 1 | injective into a point forces #α = 1, 0 ≤ 0; both sides 2.197225 | true | none |
| `eq_of_chunk_eq_of_modEq` | m = 3, b = 2: (7, 1), (10, 1) | side(2 − log 3) = 3; chunks 2 ≠ 0; (10, 1) equal chunks at distance 9 > e² = 7.389, hypothesis fails | true | none |

- Locators checked against the text: the 15 sampled sections against 27 files of OAI26lib at 25d68c0 (Mark, Shade, Crayon, W/Tag, Tin, Capacity, Shard, Ceiling, Coat, Granule, Analytic/Box, Swatch, Spin, Twist, Dial, Probe/Blend, Reel, HueLink, Value, Mail/Dispatch, Bundle, Braid, Salvo, Price, Sale, Flux/Pool, OrePi); OAI26TSF Definitions 8.12, 8.14, 8.16, 8.20, 15.2, 15.16, Example 8.15, Theorems 8.19 and 15.1, §15.2 at printed pp. 172–176, 399, 405, 406; OAI26BSD Definitions 3.28, 3.32, 3.42, 3.44 and Proposition 3.43 at pp. 50, 52, 63, 68. All as cited.
- Library declarations checked at the pin, by `#check` in a test file: `IsLocalization.exist_integer_multiples_of_finite`, `exists_integral_multiples` (RingTheory/DedekindDomain/IntegralClosure.lean), `Ideal.absNorm_mem` (RingTheory/Ideal/Norm/AbsNorm.lean), `IsGalois.card_aut_eq_finrank`, `NumberField.Embeddings.card`, `Nat.le_ceil`, `Nat.ceil_lt_add_one`, `Real.log_le_sub_one_of_pos`, `Algebra.TensorProduct.basis`, core `Int.eq_zero_of_dvd_of_natAbs_lt_natAbs`: all exist with the hypotheses used.
- Cross-roadmap citations: 185 on the Needs lines and in the Dependencies paragraphs (table below); 180 resolve (167 at the open heads of 12 suppliers, 13 in the accepted board designs of HyperfiniteLengthCategories I–III), and the 5 to SimultaneousArithmeticRealization do not; 93 read for the use, 87 matched by heading. Boundaries and comparisons resolved: SimultaneousArithmeticRealizationPartV §5.24, SimultaneousNearMinimizers §4.21, ObstructionToMixingPartIII §6.21, ArithmeticTensorProductFormulaPartX §4.2, UnboundedOperators §1.5 and EntropyAndSourceCoding §1.1 (both on main).
- Automatic checks: every check passed at this head. Dependency check, rerun: `depcheck: 168 roadmaps, 951 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line). Section check, rerun: `sections: 0 finding(s) against 83b55e7459fb`, reading the 12 open supplier heads.
- Elaboration: `lake env lean` on `Suggested.lean` gives two warnings "declaration uses `sorry`" (lines 57, 70) and nothing else; one Mathlib import, no `set_option`, no sorry'd data. I compared the elaborated types of `side`, `log_card_le_mul_log_side`, `chunk` and `eq_of_chunk_eq_of_modEq` with 2.7(b) and 2.11(a): same hypotheses and generality, no lost binder, nothing changed.
- One-tactic probe on a copy of the file: `simp [side]`, `positivity`, `omega`, `simp_all [chunk]` and `exact?` fail on both theorems (`exact?` only finds the copy's own declaration); no padding.
- Filed text: 21 sections compared; departures: none. Renamings that avoid homonyms (palette → wire, cap → mcap, Fits → Reach, pal → coef, flare → spot, rod → pen as RestrictionSpacesOfStationsPartV §2.7 defines it) are stated in the Conventions. Beyond the filed text: 5.22, the primed clauses, Checks, the Lean file.
- Ownership against open pull requests: I searched by object (hearing, Value, mesh coupons, wise restriction systems, the dye mask, Denom, orePi, RichAt, finiteness of codes) on main and in the open heads. The only hits are citations of this roadmap by its Parts II–IV and other objects with the same names, which the Conventions list.

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes, open head | yes | worlds, Tag, Carries; order-0 tag holds |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | setups, finite nonempty alphabets, PowerTag, Vanish |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | yes | reveals, merges with e_z = e_x + e_y, (d)(i) vanishing of functions |
| 1.1 | SimultaneousArithmeticRealizationPartII §1.1 | yes, open head | yes | budgets, preorder, packets (c), good flows (d) |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | setups, finite nonempty alphabets, PowerTag, Vanish |
| 1.3 | PressureLawsAndTaggedPackets §1.4 | yes, open head | subject matches | heading "Two-sided ghost sequences" |
| 1.3 | PressureLawsAndTaggedPackets §1.5 | yes, open head | yes | worlds, Tag, Carries; order-0 tag holds |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | setups, finite nonempty alphabets, PowerTag, Vanish |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | yes, open head | subject matches | heading "The world rules" |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | yes, open head | yes | entries, separated, Tagged, Harvest second clause as in 2.9 route |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI (fine needs K Galois), consequences |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes, open head | yes | PrismAPI holds |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, open head | yes | (a) products of branch powers, (c) WAPI under PrismAPI, (d) WAPI |
| 1.3 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes, open head | yes | (a) sums of tags, (b) Vanish gives PowerTag, carry under WAPI |
| 1.3 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps b ≤ 2a, m(n) = ⌈nt⌉, order ≤, μ = tℓ, restriction |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI (fine needs K Galois), consequences |
| 1.4 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | yes | reveals, merges with e_z = e_x + e_y, (d)(i) vanishing of functions |
| 1.4 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps b ≤ 2a, m(n) = ⌈nt⌉, order ≤, μ = tℓ, restriction |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading with fresh, merge, image, kernel, block clauses |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | subject matches | heading "Decks" |
| 2.5 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | ent ≤ log #support, pair subadditivity, prod additive |
| 2.5 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | yes | reveals, merges with e_z = e_x + e_y, (d)(i) vanishing of functions |
| 2.5 | RestrictionSpacesOfStations §4.14 | yes, open head | subject matches | heading "Charges, kernels and gaps" |
| 2.5 | RestrictionSpacesOfStations §4.16 | yes, open head | yes | (a) under, (b) under gives ≤ |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.1 | yes, open head | yes | budgets, preorder, packets (c), good flows (d) |
| 2.5 | SimultaneousArithmeticRealizationPartII §1.2 | yes, open head | subject matches | heading "Independent products and powers of decks" |
| 2.6 | PressureLawsAndTaggedPackets §1.7 | yes, open head | subject matches | heading "Flows, contexts, dominance and rebates" |
| 2.6 | PressureLawsAndTaggedPackets §1.8 | yes, open head | subject matches | heading "The flow laws" |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading with fresh, merge, image, kernel, block clauses |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | (a) monotonicity of Q, (f) ent of pairs and functions |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | subject matches | heading "Decks" |
| 2.6 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | ent ≤ log #support, pair subadditivity, prod additive |
| 2.6 | RestrictionSpacesOfStations §4.15 | yes, open head | subject matches | heading "Quotes and the height b" |
| 2.6 | RestrictionSpacesOfStations §4.16 | yes, open head | yes | (a) under, (b) under gives ≤ |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.1 | yes, open head | yes | budgets, preorder, packets (c), good flows (d) |
| 2.6 | SimultaneousArithmeticRealizationPartII §1.2 | yes, open head | subject matches | heading "Independent products and powers of decks" |
| 2.8 | PressureLawsAndTaggedPackets §1.7 | yes, open head | subject matches | heading "Flows, contexts, dominance and rebates" |
| 2.8 | PressureLawsAndTaggedPackets §1.8 | yes, open head | subject matches | heading "The flow laws" |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.1 | yes, open head | subject matches | heading "Decks" |
| 2.8 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | ent ≤ log #support, pair subadditivity, prod additive |
| 2.8 | SimultaneousArithmeticRealizationPartII §1.1 | yes, open head | yes | budgets, preorder, packets (c), good flows (d) |
| 2.9 | PressureLawsAndTaggedPackets §2.6 | yes, open head | yes | entries, separated, Tagged, Harvest second clause as in 2.9 route |
| 2.9 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits, |σ(b_τ)| ≤ e^cost |
| 2.9 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps b ≤ 2a, m(n) = ⌈nt⌉, order ≤, μ = tℓ, restriction |
| 2.9 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | act, coord_L, surcharge = log D + cost + 1, three bounds |
| 2.10 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading with fresh, merge, image, kernel, block clauses |
| 2.10 | PressureLawsAndTaggedPackets §2.6 | yes, open head | yes | entries, separated, Tagged, Harvest second clause as in 2.9 route |
| 2.10 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI (fine needs K Galois), consequences |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | (a) monotonicity of Q, (f) ent of pairs and functions |
| 2.10 | PressureLawsAndTaggedPacketsPartV §1.2 | yes, open head | yes | ent ≤ log #support, pair subadditivity, prod additive |
| 2.10 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | yes | reveals, merges with e_z = e_x + e_y, (d)(i) vanishing of functions |
| 2.10 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits, |σ(b_τ)| ≤ e^cost |
| 2.10 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps b ≤ 2a, m(n) = ⌈nt⌉, order ≤, μ = tℓ, restriction |
| 2.10 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | act, coord_L, surcharge = log D + cost + 1, three bounds |
| 2.11 | PressureLawsAndTaggedPackets §1.6 | yes, open head | subject matches | heading "Reads, tests and recoverability" |
| 2.11 | PressureLawsAndTaggedPackets §1.8 | yes, open head | subject matches | heading "The flow laws" |
| 2.11 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading with fresh, merge, image, kernel, block clauses |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | (a) monotonicity of Q, (f) ent of pairs and functions |
| 3.12 | PressureLawsAndTaggedPackets §1.10 | yes, open head | yes | batches, lanes, Tagged |
| 3.12 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading with fresh, merge, image, kernel, block clauses |
| 3.12 | PressureLawsAndTaggedPackets §2.12 | yes, open head | yes | discFactor, r_F, branch and all-colours clauses as in 3.12 route |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI (fine needs K Galois), consequences |
| 3.12 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, open head | yes | (a) products of branch powers, (c) WAPI under PrismAPI, (d) WAPI |
| 3.12 | PressureLawsAndTaggedPacketsPartIV §4.8 | yes, open head | subject matches | heading "Tilings, lattice points and volumes" |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes, open head | yes | (a) sums of tags, (b) Vanish gives PowerTag, carry under WAPI |
| 3.12 | PressureLawsAndTaggedPacketsPartXI §1.3 | yes, open head | yes | Out, Copy, spread, image batches |
| 3.12 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits, |σ(b_τ)| ≤ e^cost |
| 3.12 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps b ≤ 2a, m(n) = ⌈nt⌉, order ≤, μ = tℓ, restriction |
| 3.12 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | act, coord_L, surcharge = log D + cost + 1, three bounds |
| 3.13 | PressureLawsAndTaggedPackets §2.3 | yes, open head | yes | Grading with fresh, merge, image, kernel, block clauses |
| 3.13 | PressureLawsAndTaggedPackets §2.12 | yes, open head | yes | discFactor, r_F, branch and all-colours clauses as in 3.12 route |
| 3.13 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI (fine needs K Galois), consequences |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes, open head | yes | reveals, merges with e_z = e_x + e_y, (d)(i) vanishing of functions |
| 3.13 | PressureLawsAndTaggedPacketsPartXI §1.3 | yes, open head | yes | Out, Copy, spread, image batches |
| 3.13 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits, |σ(b_τ)| ≤ e^cost |
| 3.13 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps b ≤ 2a, m(n) = ⌈nt⌉, order ≤, μ = tℓ, restriction |
| 3.13 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | act, coord_L, surcharge = log D + cost + 1, three bounds |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI (fine needs K Galois), consequences |
| 3.14 | RestrictionSpacesOfStations §1.1 | yes, open head | yes | rowHt = log⁺ N; rowHt((1)) = 0 |
| 3.14 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits, |σ(b_τ)| ≤ e^cost |
| 3.14 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps b ≤ 2a, m(n) = ⌈nt⌉, order ≤, μ = tℓ, restriction |
| 3.14 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | act, coord_L, surcharge = log D + cost + 1, three bounds |
| 4.15 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps b ≤ 2a, m(n) = ⌈nt⌉, order ≤, μ = tℓ, restriction |
| 4.15 | RestrictionSpacesOfStations §1.7 | yes, open head | subject matches | heading "Roofs and the parameters of a station" |
| 4.15 | RestrictionSpacesOfStations §3.11 | yes, open head | subject matches | heading "Projectors and radial views" |
| 4.15 | RestrictionSpacesOfStations §3.12 | yes, open head | subject matches | heading "Approximate inclusion, split subobjects, sized views" |
| 4.15 | RestrictionSpacesOfStationsPartII §1.1 | yes, open head | subject matches | heading "Widths and live slots" |
| 5.16 | PressureLawsAndTaggedPackets §1.4 | yes, open head | subject matches | heading "Two-sided ghost sequences" |
| 5.16 | PressureLawsAndTaggedPackets §1.5 | yes, open head | yes | worlds, Tag, Carries; order-0 tag holds |
| 5.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI (fine needs K Galois), consequences |
| 5.16 | PressureLawsAndTaggedPacketsPartIV §3.7 | yes, open head | subject matches | heading "The rebates" |
| 5.16 | PressureLawsAndTaggedPacketsPartXI §1.1 | yes, open head | yes | (a) sums of tags, (b) Vanish gives PowerTag, carry under WAPI |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.1 | yes, open head | subject matches | heading "Relative indices, lengths and gaps" |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.4 | yes, open head | subject matches | heading "The localised ring and its lattices" |
| 5.16 | RestrictionSpacesOfStationsPartIV §1.5 | yes, open head | subject matches | heading "Reduction modulo an element; clean elements" |
| 5.16 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | subject matches | heading "Crates" |
| 5.16 | RestrictionSpacesOfStationsPartV §1.1 | yes, open head | yes | meshes, atlases, chips, depth, panes, scanners, fit |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI (fine needs K Galois), consequences |
| 5.17 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, open head | yes | (a) products of branch powers, (c) WAPI under PrismAPI, (d) WAPI |
| 5.17 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | act, coord_L, surcharge = log D + cost + 1, three bounds |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.4 | yes, open head | subject matches | heading "The localised ring and its lattices" |
| 5.17 | RestrictionSpacesOfStationsPartIV §1.5 | yes, open head | subject matches | heading "Reduction modulo an element; clean elements" |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.6 | yes, open head | subject matches | heading "Canonical lattices and cuts" |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.7 | yes, open head | subject matches | heading "Forks: the Chinese remainder theorem in F" |
| 5.17 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | subject matches | heading "Crates" |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.10 | yes, open head | subject matches | heading "Branch powers and stitching" |
| 5.17 | RestrictionSpacesOfStationsPartIV §3.12 | yes, open head | subject matches | heading "The separated lattice and representatives" |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.15 | yes, open head | subject matches | heading "Lanes, matrix maps and masts" |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.16 | yes, open head | yes | cabins, c_X = X_j^m, (b) m = 0 gives g_X = F |
| 5.17 | RestrictionSpacesOfStationsPartIV §4.17 | yes, open head | subject matches | heading "Letters" |
| 5.18 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | act, coord_L, surcharge = log D + cost + 1, three bounds |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.1 | yes, open head | subject matches | heading "Relative indices, lengths and gaps" |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.4 | yes, open head | subject matches | heading "The localised ring and its lattices" |
| 5.18 | RestrictionSpacesOfStationsPartIV §1.5 | yes, open head | subject matches | heading "Reduction modulo an element; clean elements" |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.10 | yes, open head | subject matches | heading "Branch powers and stitching" |
| 5.18 | RestrictionSpacesOfStationsPartIV §3.12 | yes, open head | subject matches | heading "The separated lattice and representatives" |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.15 | yes, open head | subject matches | heading "Lanes, matrix maps and masts" |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.16 | yes, open head | yes | cabins, c_X = X_j^m, (b) m = 0 gives g_X = F |
| 5.18 | RestrictionSpacesOfStationsPartIV §4.17 | yes, open head | subject matches | heading "Letters" |
| 5.19 | PressureLawsAndTaggedPackets §1.9 | yes, open head | yes | setups, finite nonempty alphabets, PowerTag, Vanish |
| 5.19 | PressureLawsAndTaggedPackets §2.5 | yes, open head | subject matches | heading "Sensors and the pressure laws" |
| 5.19 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, open head | yes | (a) products of branch powers, (c) WAPI under PrismAPI, (d) WAPI |
| 5.19 | PressureLawsAndTaggedPacketsPartIV §3.7 | yes, open head | subject matches | heading "The rebates" |
| 5.19 | RestrictionSpacesOfStations §1.4 | yes, open head | yes | kits, |σ(b_τ)| ≤ e^cost |
| 5.19 | RestrictionSpacesOfStations §1.6 | yes, open head | yes | stamps b ≤ 2a, m(n) = ⌈nt⌉, order ≤, μ = tℓ, restriction |
| 5.19 | RestrictionSpacesOfStationsPartII §1.3 | yes, open head | yes | act, coord_L, surcharge = log D + cost + 1, three bounds |
| 5.19 | RestrictionSpacesOfStationsPartV §1.1 | yes, open head | yes | meshes, atlases, chips, depth, panes, scanners, fit |
| 5.19 | RestrictionSpacesOfStationsPartV §1.2 | yes, open head | yes | lands |
| 5.19 | RestrictionSpacesOfStationsPartV §1.6 | yes, open head | yes | len at a chip; req(X, Y)(v) as fee(v) |
| 5.19 | RestrictionSpacesOfStationsPartV §2.7 | yes, open head | yes | rods; a pen is a rod from L to L; r^* |
| 5.19 | RestrictionSpacesOfStationsPartV §2.8 | yes, open head | yes | gusts U^d, ballasts p^e |
| 5.19 | RestrictionSpacesOfStationsPartV §3.10 | yes, open head | yes | rooms, lit chips, berths B_s(a) |
| 5.19 | RestrictionSpacesOfStationsPartV §3.16 | yes, open head | yes | Note(s, r, M) for a pen r |
| 5.22 | PressureLawsAndTaggedPackets §1.4 | yes, open head | subject matches | heading "Two-sided ghost sequences" |
| 5.22 | PressureLawsAndTaggedPackets §1.5 | yes, open head | yes | worlds, Tag, Carries; order-0 tag holds |
| 5.22 | PressureLawsAndTaggedPackets §1.6 | yes, open head | subject matches | heading "Reads, tests and recoverability" |
| 5.22 | PressureLawsAndTaggedPackets §1.7 | yes, open head | subject matches | heading "Flows, contexts, dominance and rebates" |
| 5.22 | PressureLawsAndTaggedPackets §1.8 | yes, open head | subject matches | heading "The flow laws" |
| 5.22 | PressureLawsAndTaggedPackets §2.2 | yes, open head | subject matches | heading "Probing" |
| 5.22 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head | yes | prisms, PrismAPI (fine needs K Galois), consequences |
| 5.22 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head | yes | (a) monotonicity of Q, (f) ent of pairs and functions |
| 5.22 | RestrictionSpacesOfStationsPartIV §1.1 | yes, open head | subject matches | heading "Relative indices, lengths and gaps" |
| 5.22 | RestrictionSpacesOfStationsPartIV §2.9 | yes, open head | subject matches | heading "Crates" |
| 5.22 | RestrictionSpacesOfStationsPartV §1.1 | yes, open head | yes | meshes, atlases, chips, depth, panes, scanners, fit |
| 6.20 | SimultaneousFeasibilityOfPrices §1.1 | yes, open head | subject matches | heading "Grids, shapes, contexts, clocks, tables and catalogs" |
| 6.20 | SimultaneousFeasibilityOfPrices §1.4 | yes, open head | subject matches | heading "Blocks, bundles and their prices" |
| 6.20 | SimultaneousFeasibilityOfPrices §1.5 | yes, open head | subject matches | heading "The tower of scales" |
| 6.20 | SimultaneousFeasibilityOfPrices §1.6 | yes, open head | subject matches | heading "Rolls, coupons and palettes" |
| 6.20 | SimultaneousFeasibilityOfPrices §1.7 | yes, open head | subject matches | heading "The inventory contract" |
| 6.21 | GlobalAndLocalRegisters §2.5 | yes, open head | subject matches | heading "Inputs" |
| 6.21 | GlobalAndLocalRegisters §3.7 | yes, open head | subject matches | heading "Registers and arrows" |
| 6.21 | GlobalAndLocalRegisters §3.8 | yes, open head | subject matches | heading "The register signature" |
| 6.21 | GlobalAndLocalRegisters §3.9 | yes, open head | subject matches | heading "Bundles, capacity, cost and entropy readers" |
| 6.21 | GlobalAndLocalRegisters §5.13 | yes, open head | subject matches | heading "The mill" |
| 6.21 | SimultaneousFeasibilityOfPrices §1.4 | yes, open head | subject matches | heading "Blocks, bundles and their prices" |
| 4.15 | HyperfiniteLengthCategories §2.4 | yes, accepted board design | subject matches | heading "Germs at bounded support; internal types" |
| 4.15 | HyperfiniteLengthCategories §4.9 | yes, accepted board design | subject matches | heading "Spaces, laws, plots, legal elements" |
| 4.15 | HyperfiniteLengthCategories §4.10 | yes, accepted board design | subject matches | heading "Legality on internal types" |
| 4.15 | HyperfiniteLengthCategories §4.11 | yes, accepted board design | subject matches | heading "Closure rules of legality" |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.2 | yes, accepted board design | subject matches | heading "The horizon and the scales" |
| 4.15 | HyperfiniteLengthCategoriesPartII §1.4 | yes, accepted board design | subject matches | heading "Density of scales" |
| 4.15 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted board design | subject matches | heading "The residue field and the residue map" |
| 4.15 | HyperfiniteLengthCategoriesPartIII §2.4 | yes, accepted board design | subject matches | heading "Length categories at a scale" |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.10 | yes, accepted board design | subject matches | heading "Wire maps that descend; binary products" |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | subject matches | heading "Maps, images and kernels" |
| 4.15 | HyperfiniteLengthCategoriesPartIII §3.13 | yes, accepted board design | subject matches | heading "Injective and surjective maps; isomorphisms" |
| 6.20 | SimultaneousArithmeticRealization §2.7 | no readable text | not checked | not on main, no pull request, no design on the board |
| 6.20 | SimultaneousArithmeticRealization §2.8 | no readable text | not checked | not on main, no pull request, no design on the board |
| 6.20 | SimultaneousArithmeticRealization §3.12 | no readable text | not checked | not on main, no pull request, no design on the board |
| 6.20 | SimultaneousArithmeticRealization §3.13 | no readable text | not checked | not on main, no pull request, no design on the board |
| 6.20 | SimultaneousArithmeticRealization §3.15 | no readable text | not checked | not on main, no pull request, no design on the board |
| 6.21 | HyperfiniteLengthCategories §2.4 | yes, accepted board design | subject matches | heading "Germs at bounded support; internal types" |
| 6.21 | HyperfiniteLengthCategories §2.5 | yes, accepted board design | subject matches | heading "Transfer and the quotation" |
| 6.21 | HyperfiniteLengthCategories §4.9 | yes, accepted board design | subject matches | heading "Spaces, laws, plots, legal elements" |
| 6.21 | HyperfiniteLengthCategories §4.10 | yes, accepted board design | subject matches | heading "Legality on internal types" |
| 6.21 | HyperfiniteLengthCategories §4.11 | yes, accepted board design | subject matches | heading "Closure rules of legality" |
| 6.21 | HyperfiniteLengthCategories §4.12 | yes, accepted board design | subject matches | heading "Packing, quantifiers over testable types, sections, selection" |
| 6.21 | HyperfiniteLengthCategoriesPartII §1.2 | yes, accepted board design | subject matches | heading "The horizon and the scales" |
| 6.21 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted board design | subject matches | heading "The residue field and the residue map" |
| 6.21 | HyperfiniteLengthCategoriesPartII §2.7 | yes, accepted board design | subject matches | heading "Legal residue families; small types" |
| 6.21 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted board design | subject matches | heading "Residue sums and averages at a scale" |
| 6.21 | HyperfiniteLengthCategoriesPartIII §2.7 | yes, accepted board design | subject matches | heading "Detection, length, rank–nullity and modularity for zones" |
| 6.21 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted board design | subject matches | heading "Maps, images and kernels" |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, accepted board design | subject matches | heading "Hyperfinite products and meets" |
| 6.21 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, accepted board design | subject matches | heading "Weights and the dimension of a hyperfinite product" |

Downstream use: the entropy ceiling 2.9(b), as InterpolationAtRetainedPlacesPartII applies it to the kernel of its inputs, 8 clauses: K Galois → Mathlib `IsGalois.card_aut_eq_finrank`; setup with Harvest → PressureLawsAndTaggedPackets §2.6; desk and H_x → PressureLawsAndTaggedPackets §1.9; kit, coord_L and surcharge → RestrictionSpacesOfStations §1.4, RestrictionSpacesOfStationsPartII §1.3; stamps, ordered bands, t, ℓ, m → RestrictionSpacesOfStations §1.6; entries and Tagged → PressureLawsAndTaggedPackets §2.6 and 1.3; separated profiles with ℓ and breadth → 2.9(a); C = D·#L → `NumberField.Embeddings.card`.

Downstream use: the discount 5.19, as InterpolationAtRetainedPlacesPartII applies it with zero columns and the plain berth, 10 clauses: atlas → RestrictionSpacesOfStationsPartV §1.1; Laws(P) → PressureLawsAndTaggedPackets §2.5; stamp → RestrictionSpacesOfStations §1.6; integral M → RestrictionSpacesOfStations §1.1; pen and Note → RestrictionSpacesOfStationsPartV §§2.7 and 3.16; land, berths and r^* → RestrictionSpacesOfStationsPartV §§1.2, 2.7 and 3.10; ballast, gust and dusk → RestrictionSpacesOfStationsPartV §§2.8 and 1.1(c); fee as req → RestrictionSpacesOfStationsPartV §1.6; Masked, read, Q and exact → PressureLawsAndTaggedPackets §§1.6 and 1.9, RestrictionSpacesOfStationsPartII §1.3; the coupon's price and the values → 5.22 and 5.18(b).

Downstream use: the dial 4.15(b)–(c), as InterpolationAtRetainedPlacesPartIV applies it to its restriction system split at notches, 7 clauses: station parameters → RestrictionSpacesOfStations §1.7; length category with a signature → HyperfiniteLengthCategoriesPartIII §2.4 (board design); legality → HyperfiniteLengthCategories §§4.9–4.11 (board design); slots, restrictions, cells and μ_s → RestrictionSpacesOfStations §1.6; live slots → RestrictionSpacesOfStationsPartII §1.1; binary products and bijective maps → HyperfiniteLengthCategoriesPartIII §§3.10 and 3.13; radial views, slice ranks and res → RestrictionSpacesOfStations §3.11, HyperfiniteLengthCategoriesPartII §2.6. In Lean none of the three is statable at the pins: setups, kits, atlases and length categories are in neither Mathlib nor Tau Ceti, and the roadmaps that declare them are not on main, as the module docstring says.

Overlap check: read InterpolationAtRetainedPlacesPartII, InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartIV, InterpolationAtRetainedPlacesPartV and RestrictionSpacesOfStationsPartV (the open list; the lists on main and by results are empty). Nothing is shared: Parts II–V cite this roadmap's sections, and RestrictionSpacesOfStationsPartV owns the meshes, panes and scanners, which 5.16 and 5.22 cite.

Source independence: 25 passages compared with 3 sources (the 15 sampled sections and five further passages against the declarations and docstrings of OAI26lib; OAI26TSF Definition 8.12, the one-record estimate before Definition 8.14, Definition 8.14, Example 8.15 and Theorem 8.19 with the paragraph after it, against 2.7, 3.12, 1.4 and 2.9; OAI26BSD for its locators). None is shared beyond object names, formulas and the title of Example 8.15, used as a title. Largest share OAI26lib, 22 of 37 locator sites (every Locators line). Contents compared with the file tree of OAI26lib: each section takes one or two files, in the order the Needs lines force (1.2 needs 1.1, 1.3 needs 1.2, 1.4 needs 1.3, 2.10 needs 2.6, 2.8 and 2.9, 3.12 needs 2.10, 3.13 needs 3.12, 5.17 needs 5.16, 5.18 needs 5.17, 5.19 needs 5.18 and 5.22, 6.21 needs 6.20), and Layers 2 and 5 cut across folders: independent.

Research link: the ceiling, spin, dial and discount are steps of the formal proof of Theorem 15.1, interpolation at all retained places, in OpenAI (2026), Finiteness of Tate–Shafarevich groups, together with its Theorem 8.19. That collection's proofs on zeros of elliptic L-functions, ranks and Ш apply it. This rests on the README's Summary and on OAI26TSF pp. 172–176 and 399, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: the ceiling, spin, dial and discount are Frost/Ceiling, Frost/Spin, Frost/Dial and Rectangle/Mail/Price of the OpenAI collection at 25d68c0, which I opened. Field: number theory. No cited author matches CBirkbeck. The lowest rung (2.7, 2.11) is stated against Mathlib.

## Not verifiable

- SimultaneousArithmeticRealization §§2.7, 2.8, 3.12, 3.13 and 3.15 (6.20(b)–(d)) and §§3.15(e), 4.16 and 4.17 (Boundaries): that roadmap is not on main and has no pull request, and the board holds its target and two design reviews but no design.
- HyperfiniteLengthCategories I–III: the cited sections were checked against accepted board designs, not against pull-request heads.
- RP/Scan.lean, RP/Tune.lean and RP/Pays.lean (step 4 of the route of 5.22) were not opened; the statement of 5.22 was checked against Mesh.price in RP/Value.lean.
- The status "proved in the collection's Lean development": I read the library as text at 25d68c0 and did not build it.
- 87 supplier citations were matched by heading only (the table says which).

## Source issues

- none

## For the human reviewers

- Merge order: 6.20(b)–(d) and the Boundaries rest on SimultaneousArithmeticRealization §§2.7–3.15. That roadmap is not on main, has no pull request, no accepted board design and no line in the merge order. An earlier board review left this to you.
- Merge order: 4.15 and 6.21 rest on HyperfiniteLengthCategories and its Parts II and III, which are accepted board designs with no pull request. Their Needs lines carry no ids (Conventions, line 32), so no check or dependency label holds this merge back.
- Licence: `side`, `log_card_le_mul_log_side`, `chunk` and `eq_of_chunk_eq_of_modEq` agree in body with openai/math lean/OAI/NumberTheory/RankCircuits/Rectangle/Tin.lean (side, log_card) and Frost/Granule.lean (chunk, chunk_sep). The filed text reports Apache-2.0 with the copyright line unfilled.
