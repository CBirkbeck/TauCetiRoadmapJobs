# Review of ObstructionToMixingPartII (pull request #9331 at d6a9503)
**Verdict:** accepted

**Summary.** Accepted: no finding. The one finding of the previous review is repaired: the nine prerequisites of actions are now stated in sections 0.27–0.33, every supplier citation carries its section sign, and all 82 resolve to sections that state what is used. The new sections agree with the formal library at their locators, and their Checks and the stated identities were recomputed without a discrepancy. There are three small corrections and no format note; two questions of ownership and one of the dependency list are left to the human reviewers.

## C01 — The description of the veto points to a section that no available roadmap has

In Downstream consumers (README line 964) the goal of ObstructionToMixingPartIII is stated for “a length category at any scale at least EjS_2 of HyperfiniteLengthCategoriesPartII §5.14(e)”. That roadmap is neither on main nor in an open pull request, and EjS_2 is defined nowhere in this README, so a reader cannot find the bound that the sentence turns on. Everywhere else the head avoids such citations and states the notion locally.

Either say what the bound is in words (a fixed scale of the collection's sequence of scales, named in ObstructionToMixingPartIII where the veto is stated), or cite the section of ObstructionToMixingPartIII that fixes it.

## C02 — The Conventions give one folder for all library locators, and the new locators are in another

The Conventions (line 34) say that a Locators line “names files under lean/OAI/NumberTheory/EllipticRank (Housing/… and Geo/…)”, and the References entry (line 1056) opens the same way. The locators of 0.27–0.33 are `RankCircuits/NSA/…` and `RankCircuits/HX/…`; these files are under `lean/OAI/NumberTheory/RankCircuits`, not under `EllipticRank` (at commit 25d68c0 `lean/OAI/NumberTheory/RankCircuits/NSA/Boot.lean` exists and `lean/OAI/NumberTheory/EllipticRank/RankCircuits/NSA/Boot.lean` does not). Add to both sentences: “and, for 0.27–0.33, under lean/OAI/NumberTheory/RankCircuits (NSA/… and HX/…)”.

## C03 — The locator `Real.lean` of 0.27 does not hold the ordered field it is cited beside

The Locators line of 0.27 (line 200) ends “and Real.lean”, after clause (c), which gives `K = ★ℝ` its ordered field structure and the embedding of ℝ. At commit 25d68c0, `RankCircuits/NSA/Real.lean` holds the notation for the internal reals and five functions (square root, the two floors and the two ceilings) and no field or order instance. Name the declarations meant there, or replace the file by the one that carries the ordered field structure.

## Verified sound

Earlier findings. R01 (nine prerequisites of actions hidden from dependency resolution, with no available supplier): **repaired**. The needs line of 1.1 now reads “0.23; 0.24; 1.2; ObstructionToMixing §0.28; 0.27; 0.28; 0.29; 0.30; 0.31; 0.32; 0.33” (line 394); the Conventions now say “the roadmap's full name followed by the section sign and the id of the section's heading there” (line 42), with no exception; sections 0.27–0.33 state the foundations and each names its intended owner. Earlier C01 (description out of date): **repaired**; the description now says “SimultaneousArithmeticRealization and the HyperfiniteLengthCategories family are not supplier dependencies” and “`Suggested.lean` declares no theorem”, both true of the head.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: order of a product | a = E₁₀, b = diag{0} | mul(a,b) = a; mul(b,a) = 0; transposes: E₀₀E₀₁ = E₀₁, E₀₁E₀₀ = 0 | excludes the reversed law | none |
| 0.23 cells, bricks, stocks (sampled) | d = 1000, s = 10⁻⁶, zmin = M = 10⁶⁰⁰⁰, ε = 10⁻⁶⁰⁰⁰⁰ | d = s^(−1/2); ε = M⁻¹⁰; width 10⁻⁶⁰⁰⁰ = 1/M = s¹⁰⁰⁰; payload 10^(−6000000−6048000) = 10⁻¹²⁰⁴⁸⁰⁰⁰ | witness valid and good; fields match Housing/Basic | none |
| 0.25(e), (g) | general valid e | √(d+7) ≤ 2√d; 2 ≤ s⁻⁴⁴⁰; (d+8)s ≤ 2s^(1/2) ≤ 0.002 | exponents close | none |
| 0.26 range (sampled) | identity expanded; T > 2; p, q doubled | terms cancel to (T−1)σ_a; T/4 < ε contradiction; ≤ 2δs¹⁰ + 2εδ ≤ s⁸δ; doubling gives 2(1−s⁸)δ > (1+s⁸)δ | matches Gate.range, window (1 ± s⁸)δ | none |
| 0.27 internal types, transfer (sampled) | U principal at w; ★∅; ★{0,1}; constants 2, 3 | class = a(t_j(w)); 0 and 2 elements; ∃ false, ∀ true on both sides; 2+3 = 5 | matches GermKit.G, Fiber, Rep, tr_ex, tr_all; real closedness from directed union | C03 |
| 0.28 probes, legality (sampled) | indicator of standard naturals on [H]; two-point probe; empty probe | fibre has greatest m, m+1 standard < H: not internal; (2,3)+(3,2) = (5,5); one family | Space axioms empty/reindex/patch as in Law.lean; \|I\| ≤ Hⁿ as in Horizon.lean | none |
| 0.29 scales, precisions (sampled) | least scale, infinitesimal ε; ⊤; q < G | v = 2; res ε = 0, res(ε/ε) = 1, 0/0 = 0; 1 < v⁰ fails; v(G)⁻¹ < v(q)⁻ⁿ all n, v(G)⁻¹ < v(G)⁻² fails | matches Scale.v, tiny_iff, Obs.Vanish, vanish_top | none |
| 0.30 signatures | abelian groups on ℤ²; zero wire | subtotal_{0}(2,3) = 2; codiag = 5; wrong recursion gives codiag = 0 ≠ id; zero arrow = fst∘inr, so its legality is derivable | 7 + 3 + 2 identities match Knobs.Coherent | none |
| 0.31 length categories (sampled) | zero system; all lengths 0 on ℚ-subspaces; U ≤ V | 0+0 = 0; 0 ⊂ ℚ has difference 0 but ℚ ⊄ 0; (U ⊓ V)_⊤ = U_⊤ so U_s = U_s ∩ V_s ⊆ V_s | every field of HX accounted for, rplot included | none |
| 0.32 zones, subquotients (sampled) | P/ℓ, P/0 in ℚ³; coordinate lines in ℚ²; ⊥ | 2−1 = 1, 2−0 = 2; 0+2 = 1+1, D = 1; U = V: 2 = 2, D = 0; 2·len ⊥ = len ⊥ | modularity, strictness, detection follow; match ZoneDim, Sub | none |
| 0.33 graph maps | projection ℚ² → ℚ; zero map of a line; full relation; identity (ℚ,ℚ,0) → (ℚ,ℚ,ℚ) | 1+1 = 2; f(f⁻¹⊤) = 0 = ⊤ ⊓ range; outputs 0, 1 at 0; den ℚ ↛ 0 | matches isGraph_iff, IsGraph.atObs, Hom, image/preimage laws | none |
| 1.1 actions (sampled) | V = 0; scalar ≡ id on V ≠ 0; gate ≡ 0 | only maps 0 = id; id = 2·id forces 0; kernel ⊤ ≠ ⊥ at length 1 | 12 fields of Action matched, hypotheses included | none |
| 1.5 frame boxes (sampled) | z = 0; d = 1000, s = 10⁻⁶; t_a = p_a = 2 | radius = dens = 0; 1008·10⁻³⁰⁰⁰ ≤ 10⁻²⁹⁸⁸; (1−s⁴/4)(1−s¹⁰⁰) ≥ 1−s⁴/2; 8εM² ≤ M⁻⁸; \|4−1\| = 3 | matches Frame.radius, Good, Envelope | none |
| 1.7(c) panel activation, headline | tol ≥ s; D empty; specification | tol/4 − 10⁴s² ≥ s/4 − 10⁴s² ≥ 0; 0 ≤ 0; εs¹⁰ ≤ s², δ ≤ s²·εs¹⁰, 7 ≤ 12 axes; s⁻²⁰⁰⁰⁰·s²¹⁰⁰⁰·s⁻¹⁰ = s⁹⁹⁰; (1+t)⁷(1+t) = (1+t)⁸ | fits the supplier's validity clauses | none |
| 2.9 tags and cells (sampled) | base shape; layer 3; blue step | (0,1,w,0,0,0); (0,0,1,0,0,0); + (0,0,0,1,0,0) | parity and stripe agree with Paint, Booth | none |
| 2.10 stock of a stage; (c) the fit, headline (sampled) | self-cable; dummy; span, target | widths 0, \|σ_a\| = 0; shift 1 at tag 1, 0 at H; side·K ≥ (1/4)/1.01, span ≥ 1/(404dK), target ≤ (100/d)·404dK = 40400K | fallback brick needed; matches Inventory fits, card_pitch, card_flash | none |
| 3.12 bridges, headline | layer weights | 4^(8j)·4^(dj)/4^((d+8)j) = 1; H ≥ 2L+1 gives H/(H−1) ≤ 1+1/(2L) ≤ e^(1/(2L)) | tolerance 1/L reached | none |
| 3.14 padded parades, headline | each kind of slot | hub input: over or down; stage input: star or up; one constituent each | split; seats agree with star | none |
| 3.15 the walk, headline (sampled) | X = Z = ∅ | over(j) joins two empty attics; remaining edges hub↔stage of one node | matches walk_ready (tolerance L⁻¹), walk_edge | none |
| 4.16(c) stakes, headline | all nodes; A ≥ 4 | 1/2; coin ≥ 1/(4A²) ≥ A⁻³; (d+1)s⁴⁸⁰ ≤ s⁴⁵⁰ | consistent | none |
| 4.17 switches | swap of two slots; empty switch | op(π)² = diag{1,2}; 0 = diag(∅); op(π) = matrix of the inverse partial equivalence | Mathlib convention accounted for | none |
| 4.19 stakes of scenes (sampled) | N = 2⁴⁰ = 1099511627776 | 2·10⁷ ≤ N; (log 2)³ = 0.3330 ≥ 2/N = 1.8·10⁻¹² | matches stake_rough, stake_clear, stake_mist | none |
| 4.21 balance; (b), (d) headline (sampled) | extreme dials | 3/5 ≥ s⁵⁰; (5/3)s⁻⁵⁰⁰+1 ≤ s⁻¹⁰⁰⁰⁰; ½A⁻¹²⁰ ≤ A⁻¹⁰⁰; 5s³⁰⁰ ≤ s¹⁰ | matches atlas, balanced (s¹⁰), lost_bound (A⁻¹⁰⁰) | none |
| 4.22 manuscript comparison (sampled) | Definitions 8.5–8.9; §12.4.2; “Lengths of repeated copies” | printed pp. 169, 170, 341, 345 read; m/l = (1+t)^(g+2), l/b ≥ exp(d^.35); T = ⌈e₈⌉ layers, Q doubling; discrepancy doubles | each line of the comparison holds | none |
| Downstream consumers, the veto | the scale bound | no section HyperfiniteLengthCategoriesPartII §5.14(e) on main or at an open head; EjS_2 undefined here | pointer unavailable | C01 |
| Conventions, library folder | NSA/Boot.lean under both folders | found under NumberTheory/RankCircuits; absent under EllipticRank/RankCircuits | sentence incomplete | C02 |

Supplier citations on the needs lines, each resolved at the head named and read there:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.23 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 0.23 | PressureLawsAndTaggedPacketsPartIV §5.10 | #8422 at 9924448, “Slope sectors and their mass” | yes | Mom, dir, sectors, cones; rectangles are sectors (a); density c·‖dir x‖^(−(#ι+2)); 0 < mass (b) |
| 0.24 | PressureLawsAndTaggedPacketsPartIV §5.10 | #8422 at 9924448, “Slope sectors and their mass” | yes | Mom, dir, sectors, cones; rectangles are sectors (a); density c·‖dir x‖^(−(#ι+2)); 0 < mass (b) |
| 0.24 | ActivationOfProjectedProductsPartII §4.14 | #8982 at 493e61a, “Activation problems and certificates” | yes | (a) problems and range; (c) groupings, specifications, blocks, validity, claim |
| 0.25 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 0.25 | PressureLawsAndTaggedPacketsPartIV §5.10 | #8422 at 9924448, “Slope sectors and their mass” | yes | Mom, dir, sectors, cones; rectangles are sectors (a); density c·‖dir x‖^(−(#ι+2)); 0 < mass (b) |
| 0.27 | NonstandardExtensionsAndTransfer §1.1 | #8484 at 5eb3800, “Ultrapowers of many-sorted structures; Łoś's theorem” | yes | (a) Łoś; (d) image ultrafilters and directed unions, for nonempty carriers |
| 0.27 | ValuationsOfOrderedFields §3.4 | #8690 at fc2506a, “Ultrapowers of real closed fields” | yes | ultrapower of a real closed field is real closed; ordered diagonal |
| 0.29 | ValuationsOfOrderedFields §2.3 | #8690 at fc2506a, “The ring at a scale, and the balls of the natural valuation” | yes | (a) P_g, m_g, inclusion order; (d) residue comparisons |
| 0.29 | ValuationsOfOrderedFields §3.3 | #8690 at fc2506a, “Fields of representatives” | yes | (a) maximal subfield over f(ℝ); (b) unique retraction with kernel m, for real closed K |
| 0.29 | ValuationsOfOrderedFields §4.1 | #8690 at fc2506a, “Growth classes” | yes | (a) growth classes, a chain with least class; (c) scales below a horizon |
| 1.1 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 1.3 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 1.4 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 1.5 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | #8422 at 9924448, “Slope sectors and their mass” | yes | Mom, dir, sectors, cones; rectangles are sectors (a); density c·‖dir x‖^(−(#ι+2)); 0 < mass (b) |
| 1.7 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 1.7 | ActivationOfProjectedProductsPartII §4.14 | #8982 at 493e61a, “Activation problems and certificates” | yes | (a) problems and range; (c) groupings, specifications, blocks, validity, claim |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | #8422 at 9924448, “Slope sectors and their mass” | yes | Mom, dir, sectors, cones; rectangles are sectors (a); density c·‖dir x‖^(−(#ι+2)); 0 < mass (b) |
| 2.8 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 2.8 | ObstructionToMixing §1.1 | #9253 at b5de37a, “Stages and their envelope” | yes | stages; zmin ≥ s^(−100000), M ≥ zmin^100000, grid budget (c) |
| 2.8 | ObstructionToMixing §1.2 | #9253 at b5de37a, “Hues, shapes and moves” | yes | hues, shapes, counts, full_i ≤ spec |
| 2.8 | ObstructionToMixing §1.3 | #9253 at b5de37a, “Chips, the two dials and reciprocity” | yes | dials P, B ∈ [3/2, 5/2] in (c) |
| 2.8 | ObstructionToMixing §1.7 | #9253 at b5de37a, “Frequencies, grid counts and coarse comparisons” | yes | frequencies; ceiling and floor comparisons |
| 2.8 | ObstructionToMixing §2.8 | #9253 at b5de37a, “Glyphs and boards” | yes | boards and push |
| 2.8 | ObstructionToMixing §3.13 | #9253 at b5de37a, “Rises” | yes | rises; t ≥ 1/(100d); dial and price ratios |
| 2.8 | ObstructionToMixing §5.24 | #9253 at b5de37a, “Blocks and steps” | yes | steps; #boards ≤ A², #steps ≤ A³ |
| 2.8 | ObstructionToMixing §5.26 | #9253 at b5de37a, “Media and lanes” | yes | media; cylinders (s, I), (t, 2I); #Lanes = lanes; (e) every medium |
| 2.9 | ActivationOfProjectedProductsPartII §4.14 | #8982 at 493e61a, “Activation problems and certificates” | yes | (a) problems and range; (c) groupings, specifications, blocks, validity, claim |
| 2.9 | ObstructionToMixing §1.1 | #9253 at b5de37a, “Stages and their envelope” | yes | stages; zmin ≥ s^(−100000), M ≥ zmin^100000, grid budget (c) |
| 2.9 | ObstructionToMixing §1.2 | #9253 at b5de37a, “Hues, shapes and moves” | yes | hues, shapes, counts, full_i ≤ spec |
| 2.9 | ObstructionToMixing §1.3 | #9253 at b5de37a, “Chips, the two dials and reciprocity” | yes | dials P, B ∈ [3/2, 5/2] in (c) |
| 2.9 | ObstructionToMixing §2.8 | #9253 at b5de37a, “Glyphs and boards” | yes | boards and push |
| 2.9 | ObstructionToMixing §5.24 | #9253 at b5de37a, “Blocks and steps” | yes | steps; #boards ≤ A², #steps ≤ A³ |
| 2.10 | ActivationOfProjectedProductsPartII §4.14 | #8982 at 493e61a, “Activation problems and certificates” | yes | (a) problems and range; (c) groupings, specifications, blocks, validity, claim |
| 2.10 | ObstructionToMixing §1.1 | #9253 at b5de37a, “Stages and their envelope” | yes | stages; zmin ≥ s^(−100000), M ≥ zmin^100000, grid budget (c) |
| 2.10 | ObstructionToMixing §3.13 | #9253 at b5de37a, “Rises” | yes | rises; t ≥ 1/(100d); dial and price ratios |
| 2.10 | ObstructionToMixing §3.14 | #9253 at b5de37a, “The boxes of a step” | yes | (b) side·K = band·h/(1 + t), target/2 ≤ T ≤ target; with 3.13(a) these give span ≥ 1/(404dK), target ≤ 40400K |
| 2.10 | ObstructionToMixing §3.15 | #9253 at b5de37a, “Head and tail of the palette” | yes | rows, R, C, good; Close(s^500) and A^(−38) comparisons |
| 2.10 | ObstructionToMixing §3.17 | #9253 at b5de37a, “The assignment of fuel tiles” | yes | passes and tile assignment |
| 2.10 | ObstructionToMixing §3.18 | #9253 at b5de37a, “Tiles” | yes | y-tiles, keepX, keepZ |
| 2.10 | ObstructionToMixing §5.24 | #9253 at b5de37a, “Blocks and steps” | yes | steps; #boards ≤ A², #steps ≤ A³ |
| 2.10 | ObstructionToMixing §5.26 | #9253 at b5de37a, “Media and lanes” | yes | media; cylinders (s, I), (t, 2I); #Lanes = lanes; (e) every medium |
| 3.11 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 3.11 | ObstructionToMixing §1.1 | #9253 at b5de37a, “Stages and their envelope” | yes | stages; zmin ≥ s^(−100000), M ≥ zmin^100000, grid budget (c) |
| 3.12 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 3.12 | ObstructionToMixing §1.1 | #9253 at b5de37a, “Stages and their envelope” | yes | stages; zmin ≥ s^(−100000), M ≥ zmin^100000, grid budget (c) |
| 3.13 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 3.13 | ObstructionToMixing §1.1 | #9253 at b5de37a, “Stages and their envelope” | yes | stages; zmin ≥ s^(−100000), M ≥ zmin^100000, grid budget (c) |
| 3.13 | ObstructionToMixing §1.3 | #9253 at b5de37a, “Chips, the two dials and reciprocity” | yes | dials P, B ∈ [3/2, 5/2] in (c) |
| 4.16 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 4.16 | ObstructionToMixing §1.1 | #9253 at b5de37a, “Stages and their envelope” | yes | stages; zmin ≥ s^(−100000), M ≥ zmin^100000, grid budget (c) |
| 4.16 | ObstructionToMixing §1.5 | #9253 at b5de37a, “Prices, tolls and taxes” | yes | lanes and prices |
| 4.16 | ObstructionToMixing §1.6 | #9253 at b5de37a, “Unit, signal and count” | yes | (a) Close(N^(−58)) and Close(10^6·N^(−40)); (c) bound N^(−43) |
| 4.16 | ObstructionToMixing §1.7 | #9253 at b5de37a, “Frequencies, grid counts and coarse comparisons” | yes | frequencies; ceiling and floor comparisons |
| 4.16 | ObstructionToMixing §5.24 | #9253 at b5de37a, “Blocks and steps” | yes | steps; #boards ≤ A², #steps ≤ A³ |
| 4.16 | ObstructionToMixing §5.26 | #9253 at b5de37a, “Media and lanes” | yes | media; cylinders (s, I), (t, 2I); #Lanes = lanes; (e) every medium |
| 4.19 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 4.19 | ObstructionToMixing §1.1 | #9253 at b5de37a, “Stages and their envelope” | yes | stages; zmin ≥ s^(−100000), M ≥ zmin^100000, grid budget (c) |
| 4.19 | ObstructionToMixing §1.6 | #9253 at b5de37a, “Unit, signal and count” | yes | (a) Close(N^(−58)) and Close(10^6·N^(−40)); (c) bound N^(−43) |
| 4.20 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 4.20 | ObstructionToMixing §1.1 | #9253 at b5de37a, “Stages and their envelope” | yes | stages; zmin ≥ s^(−100000), M ≥ zmin^100000, grid budget (c) |
| 4.20 | ObstructionToMixing §1.7 | #9253 at b5de37a, “Frequencies, grid counts and coarse comparisons” | yes | frequencies; ceiling and floor comparisons |
| 4.20 | ObstructionToMixing §3.13 | #9253 at b5de37a, “Rises” | yes | rises; t ≥ 1/(100d); dial and price ratios |
| 4.20 | ObstructionToMixing §3.15 | #9253 at b5de37a, “Head and tail of the palette” | yes | rows, R, C, good; Close(s^500) and A^(−38) comparisons |
| 4.20 | ObstructionToMixing §3.18 | #9253 at b5de37a, “Tiles” | yes | y-tiles, keepX, keepZ |
| 4.20 | ObstructionToMixing §4.19 | #9253 at b5de37a, “Retention under random translations” | yes | (a) retention at Close(s^300) |
| 4.20 | ObstructionToMixing §4.20 | #9253 at b5de37a, “Regular suites” | yes | regular suites; (a) existence at grid size ≤ s^(−10000) |
| 4.20 | ObstructionToMixing §4.21 | #9253 at b5de37a, “Clearance and the decoding automaton” | yes | Good; (a) frequency ≤ A^(−120) |
| 4.20 | ObstructionToMixing §5.24 | #9253 at b5de37a, “Blocks and steps” | yes | steps; #boards ≤ A², #steps ≤ A³ |
| 4.20 | ObstructionToMixing §5.26 | #9253 at b5de37a, “Media and lanes” | yes | media; cylinders (s, I), (t, 2I); #Lanes = lanes; (e) every medium |
| 4.20 | ObstructionToMixing §5.27 | #9253 at b5de37a, “Diamonds and fibres” | yes | (c) chart of a cylinder; (d) every medium |
| 4.20 | ActivationOfProjectedProductsPartII §4.14 | #8982 at 493e61a, “Activation problems and certificates” | yes | (a) problems and range; (c) groupings, specifications, blocks, validity, claim |
| 4.21 | ObstructionToMixing §0.28 | #9253 at b5de37a, “Environments and logarithmic comparison” | yes | environments, validity; Up, Close and calculus (c)–(e), sums included |
| 4.21 | ObstructionToMixing §1.1 | #9253 at b5de37a, “Stages and their envelope” | yes | stages; zmin ≥ s^(−100000), M ≥ zmin^100000, grid budget (c) |
| 4.21 | ObstructionToMixing §1.3 | #9253 at b5de37a, “Chips, the two dials and reciprocity” | yes | dials P, B ∈ [3/2, 5/2] in (c) |
| 4.21 | ObstructionToMixing §3.13 | #9253 at b5de37a, “Rises” | yes | rises; t ≥ 1/(100d); dial and price ratios |
| 4.21 | ObstructionToMixing §3.15 | #9253 at b5de37a, “Head and tail of the palette” | yes | rows, R, C, good; Close(s^500) and A^(−38) comparisons |
| 4.21 | ObstructionToMixing §4.19 | #9253 at b5de37a, “Retention under random translations” | yes | (a) retention at Close(s^300) |
| 4.21 | ObstructionToMixing §4.20 | #9253 at b5de37a, “Regular suites” | yes | regular suites; (a) existence at grid size ≤ s^(−10000) |
| 4.21 | ObstructionToMixing §4.21 | #9253 at b5de37a, “Clearance and the decoding automaton” | yes | Good; (a) frequency ≤ A^(−120) |
| 4.21 | ObstructionToMixing §5.26 | #9253 at b5de37a, “Media and lanes” | yes | media; cylinders (s, I), (t, 2I); #Lanes = lanes; (e) every medium |

- Source locators: 41 library files at commit 25d68c0 opened; every name in the Locators lines of 0.23, 0.26–0.33, 1.1, 1.5, 2.9, 2.10, 3.15, 4.19 and 4.21 occurs in its file, and the statements of Gate.range, Action, HX, Obs, Knobs.Coherent, Sig, Space, IsGraph, Hom, walk_ready, walk_edge, the three scene estimates, balanced, lost_bound and fits compared with the README; seven manuscript items of 4.22 read at their printed pages.
- Library declarations opened at the pin: `PEquiv.toMatrix` and four laws in `Mathlib/Data/Matrix/PEquiv.lean`; `PEquiv.ofSet`, `symm_symm`, `ofSet_univ`, `self_trans_symm`, `symm_trans_self` in `Mathlib/Basic/PEquiv.lean`; `Filter.hyperfilter`, `Ultrafilter.map`, `Filter.Germ.coe_eq`, `Small`, `Shrink`, `Nat.card`, `IsModularLattice`, `GaloisConnection`, `Real.volume_Icc_pi`, `IsCompact.exists_isMinOn`, `IsCompact.exists_isMaxOn`, `MeasureTheory.setIntegral_mono_on`, `Finset.exists_subset_card_eq`, `Fintype.equivOfCardEq`, `Fintype.card_fun`, `PartialEquiv.ofSet`, `PartialEquiv.symm`: all present.
- Cross-roadmap citations: 82 on needs lines, all resolved (table above), to five suppliers at their open heads; all five are earlier in the merge order.
- Automatic checks: all passed at this head; none set aside. My runs: the dependency check and the section check, outputs below; all 33 sections carry a needs line.
- Lean: `lake env lean` on `TauCetiRoadmap/ObstructionToMixingPartII/Suggested.lean` gave no output. The file declares nothing, so there is no signature to expand and no one-tactic candidate; the docstring names the four headline groups and the carrier each lacks, and no carrier it calls missing is in the pinned libraries or importable from a roadmap module. No `set_option`, no `sorry`.
- Scope of change: a new roadmap, 1113 added lines, nothing outside the folder; `metadata.toml` has `topic = "math.CO"` and `core = true`; no machine path, pull-request number or process word in the two files.
- Filed text: 22 sections compared (board issue 41707); departures: none. The filed citations of SimultaneousArithmeticRealization and of HyperfiniteLengthCategories with its Parts II and III, which no available roadmap can resolve, are carried as the local sections 0.23–0.26 and 0.27–0.33, each naming the filed owner; corrected: R01 of an earlier review for the former and R01 of the previous review for the latter. Filed statements, constants and statuses of §§1–22 are unchanged (§§1–3, 7, 16 and 21 compared word for word, the headline statements of the others by their constants).

Dependency check output:

```text
depcheck: 168 roadmaps, 950 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ObstructionToMixing (#9253 at b5de37a); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 493e61a); NonstandardExtensionsAndTransfer (#8484 at 5eb3800); ValuationsOfOrderedFields (#8690 at fc2506a)
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Headline theorems: panel activation 1.7(c); the fit 2.10(c); the ready gates 3.12, 3.14, 3.15; the stakes 4.16(c), 4.21(b), (d). None is statable at the pins (sectors and angular measure, activation problems and certificates, stages and media are in no pinned library), and the docstring says so for each. Nothing is padding: the file has no declaration.

Downstream use: actions of a stock, as ObstructionToMixingPartIII's veto quantifies over them (README 1.1 and Downstream consumers), eight clauses: directed universe and internal types → 0.27; horizon and legality of scalar and gate → 0.28; scale → 0.29; signature → 0.30; length category → 0.31; object V → 0.32; maps V → V with composition, sum and zero → 0.33; internal environment, stock, scalars, tables, Missing, Square → ObstructionToMixing §0.28, 0.23, 0.24.

Downstream use: panel activation, six clauses: valid environment → ObstructionToMixing §0.28; fitting stock → 0.23; packed piece → 1.3; weight inequality → 1.4; repetitions and certificates → 0.24, ActivationOfProjectedProductsPartII §4.14; Ready → 0.24(e), 1.7.

Downstream use: fitting stock, ready gates and stakes of a stage, six clauses: stage and medium → ObstructionToMixing §§1.1, 5.26; stock and Fits → 2.8–2.10; tolerance 1/L → 3.12; seats → 3.14; walk → 3.15; stake bounds for regular suites → 4.16, 4.21 with ObstructionToMixing §§4.20, 4.21. No probe statement could be written against the pins: every carrier is absent from them.

Beyond the filed text: Layer 0 entire (0.23–0.26 and the foundations 0.27–0.33, the latter for every directed universe, signature and length category), the API of 1.1, the general clause 4.17(a), the passage to every medium, atlas sizes for every board, and the Checks.

Overlap check: read ObstructionToMixingPartIII (#9311), ObstructionToMixing (#9253), ActivationOfProjectedProductsPartV (#8490), GlobalAndLocalRegisters (#9167), SimultaneousArithmeticRealizationPartII (#8905), and for the new sections NonstandardExtensionsAndTransfer (#8484) and ValuationsOfOrderedFields (#8690); the two lists of roadmaps on main and by results are empty. Stages, media and prices: ObstructionToMixing. Activation problems and certificates: ActivationOfProjectedProductsPartII. Many-sorted ultrapowers and transfer: NonstandardExtensionsAndTransfer, which names the typed universe as HyperfiniteLengthCategories' and does not state it. Convex rings, growth classes, fields of representatives: ValuationsOfOrderedFields. Internal types, legality, signatures, length categories, actions, stock, gates, stakes: this roadmap, no open roadmap or roadmap on main stating them.

Source independence: 12 passages compared with 2 sources (the definitions and routes of 0.27, 0.28, 0.29, 0.31, 0.32, 1.1 and the docstring of `Suggested.lean` against the library's comments and declarations; five lines of 4.22 against the manuscript), none shared; largest share OAI26lib, 32 of 33 sections' locators. It is a module collection with no table of contents; Layer 0's order 0.27 → 0.33 is the one its needs lines force (each of 0.28–0.33 needs its predecessors), and Layers 1–4 combine the manuscript's §§8 and 12 in an order of their own: independent. No declaration is reproduced in `Suggested.lean`.

Research link: The README and OpenAI's 2026 formal collection place the fitting stock, readiness and stakes under the obstruction-to-mixing veto (Geo/Relative.lean, Production.lean), an input of its assemblies for zeros of elliptic L-functions, rank and order of vanishing, and Tate–Shafarevich finiteness. This rests on the README and the collection, not on refereed literature.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, meets the tests of published mathematics, personal mathematics and importance for the OpenAI mathematics collection, whose library carries every headline and the notions of 0.27–0.33 (files opened at commit 25d68c0). Field: combinatorics, convex geometry and nonstandard analysis. No source author matches CBirkbeck. Lowest rung: Mathlib germs, ultrafilters and partial-equivalence matrices.

## Not verifiable

- The collection's Lean development was read at commit 25d68c0 and not built; that its declarations are proved there rests on the repository, not on a kernel check made here.
- Sections 0.27–0.33 claim their routes for every directed universe, signature and length category, beyond the collection's instance. I checked by hand the derivations the README writes out (inclusion at every precision, the dimension identities, strictness, the graph criterion, real closedness of the directed union); the legality calculus of 0.28(d) in that generality was read against the library's statements only.

## Source issues

- none

## For the human reviewers

- Sections 0.27–0.33 state foundations that three board designs earlier in the merge order (HyperfiniteLengthCategories and its Parts II and III) plan at greater length; none is on main or open. ObstructionToMixingPartIII (#9311) cites those designs' sections, not 0.27–0.33.
- Sections 0.23–0.26 are likewise stated here and named as belonging to SimultaneousArithmeticRealization, which has a filed target on the board and no text; one owner will have to be chosen when it is written.
- The description's dependency list names three open suppliers; the README's needs lines also cite NonstandardExtensionsAndTransfer (#8484) and ValuationsOfOrderedFields (#8690), both still open.
