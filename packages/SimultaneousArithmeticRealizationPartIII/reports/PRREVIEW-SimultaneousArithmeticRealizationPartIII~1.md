# Review of SimultaneousArithmeticRealizationPartIII (pull request #8995 at dd7e1ca)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding. Layer 3, the dye property of 2.11 and two of the three headlines rest on SimultaneousArithmeticRealization. That roadmap is not on main, has no open pull request and is not in the merge order, and its 28 citations sit only in the layers' Dependencies paragraphs, which neither the dependency check nor the section check reads. The mathematics I could check holds: the 15 sampled sections and the three headlines agree with the formal library at commit 25d68c0, the manuscript locators of 3.17 are on the pages cited, and every Check and scale inequality I recomputed is true. There are two small corrections, both to the description, and one format note. Whether the roadmap waits for its two suppliers that have no text in the repository is for a human to decide.

## R01 (P1) — Layer 3, the dye property and two headlines rest on SimultaneousArithmeticRealization, which this roadmap cannot yet consume, and the citations sit where no check reads them

**Why it matters.** If this pull request merges as it stands, the repository has no definition for the objects that 2.7–2.11 and 3.13–3.16 are stated in: dials, stages, theaters, SKUs with In, Short, TrueOn and Fit, items, houses and far targets. That covers the dye theorem 2.11(b)–(d) and the initial stock 3.16. Nothing orders this roadmap after the one that defines them, and nothing holds the pull request until that roadmap exists.

**How I know.**
- SimultaneousArithmeticRealization is not on main, not among the open roadmap pull requests, and not in the merge order, so it is not among the roadmaps this one may consume.
- On the job board it has three competing design submissions, none accepted. The sections used here (§§2.7, 2.8, 2.9, 2.10, 3.12, 3.13, 3.15, 5.18 and 5.19) are headings in all three.
- The README cites these sections only at the claims and in the Dependencies paragraphs of Layers 2 and 3, 28 items for 2.7–2.11 and 3.13–3.16. This follows the Conventions bullet "Needs lines and Dependencies" (line 46).
- Neither check reads a Dependencies paragraph. I edited a copy of the README in two places:
  - I appended "0.18 also needs ActivationOfProjectedProductsPartII §99.9 and SimultaneousArithmeticRealization §2.7" to the Layer 0 Dependencies paragraph (line 150). The section check reported nothing for it.
  - I put the same two citations on the *Needs:* line of 0.18 (line 93). The section check gave "UNRESOLVED … not in the README" and "UNRESOLVED … no roadmap has that name".
- The rule those checks enforce is that a roadmap consumes only roadmaps on main or earlier in the merge order, and is held until its suppliers exist. On this head both report nothing (no problem among 640 edges of 132 roadmaps, no finding among the sections), but only because these edges go unread, not because they hold. The rule therefore does not reach the two suppliers that matter most here.

ActivationOfProjectedProducts is cited the same way, with 35 Dependencies items for 1.2–1.4, 2.7, 2.9, 2.10, 2.12 and 3.15. It differs in that it stands in the merge order before this roadmap and its design on the board is accepted, and every heading cited here exists there (§§1.1, 1.2, 2.4, 2.5, 3.6–3.8, 4.9–4.11, 5.12, 5.13). It too has no text in the repository.

**Smallest change.**
- Write the sections of SimultaneousArithmeticRealization that each section uses on that section's *Needs:* line, in the signed form the Dependencies paragraphs already use. For example, the line of 3.16 gains "SimultaneousArithmeticRealization §§2.8, 2.9, 2.10, 3.12, 3.13, 3.15 and 5.19".
- Do the same for ActivationOfProjectedProducts, and drop the Conventions bullet that keeps the two off the *Needs:* lines.
- The section check will then hold this pull request until both roadmaps are open pull requests or on main, which is the order the supply rule asks for.
- The description should say that the pull request waits for them (C01).

No statement changes.

## C01 — The description says that everything named in the README, apart from roadmaps on main and the listed pull requests, is a consumer; two of its suppliers are neither

The description reads: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." SimultaneousArithmeticRealization (28 Dependencies items) and ActivationOfProjectedProducts (35) are prerequisites (R01). Neither is on main or an open pull request. The validation line's "the dependency gate shows 0 problem(s) for this roadmap" holds only because those citations are not read.

Text that would be right: "It also needs SimultaneousArithmeticRealization and ActivationOfProjectedProducts, which are neither on main nor open pull requests (28 and 35 citations in Layers 1–3); it cannot merge before they do."

## C02 — The description says the Lean file states definitions and theorems and builds with `sorry` warnings; it declares nothing

The description says "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and "the targeted Lake build succeeds with `sorry` as the only warning". At this head Suggested.lean has only its module docstring and an empty namespace, and it elaborates with no message at all.

Text that would be right: "Suggested.lean states nothing: none of the three headline theorems is statable at the pins, and its module docstring names the carriers each lacks; it elaborates with no warning."

## N01 — "Words with other meanings" does not list the tray

The *tray* of 3.15(c) is a seat of the crate. ActivationOfProjectedProductsPartV §3.12 uses Tray for a bid. The paragraph lists the other collisions with sibling roadmaps (flights, pools, screens, upgrades) but not this one; one clause would cover it.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 0.18 against DT/Extension.lean | zero script (0, 0, 0) from κ to κ; fee 1 | shift 0 of cfg = cfg + pull 0; q = q + 0; bound lowers by fee 1; opposite sign adds 1 | matches `Extension`, `Play`, `OpenScript.le_duet`, `Scripted.cold` | none |
| 0.19(a) rebasing | homogeneity for r < 0 | library asks every real r; additivity gives d(0) = 0 and d(−κ) = −d(κ), so r ≥ 0 suffices | equivalent to `Stock.rebase` | none |
| 0.19 Check | residual along id against promotion | `Stock.residual_trivial`: H(id) = 0; `Stock.promote_e`: e = e(x) | Check true | none |
| 1.1(a) for any horizon | n = 0, 1; P = {c(1) ≥ c(0)²} | graft_1 gives κ(0) ≥ σ(0)²: holds σ before κ, fails reversed; under atTop no c works | tick(h) = h induction closes; Checks true | none |
| 1.1(b) booking against LX/Multi.lean | depth_smul, hom, capture | depth homogeneous for all reals; cue for r ≥ 0; price_c minus charge at κ − a → 0 | matches `Booked`, `price`, `duet` | none |
| 1.2(f) and Checks | R = ℕ, B = 0, μ = −1, r = 0; additive B | 0 ≤ 0 and 0 > −1; 0 < n(ε − 1) − 1 false for ε < 1; B(x) ≤ μ(x) ≤ B(x) | tightness needed; route closes | none |
| 1.3 cash-out script against LX/Print.lean | w = 1, D = 1 | back = −D·origin = −D·(−2w) = 2; flipped sign −2 < 0; n = #rows + 2 | matches `block`, `Mount`, `height`, `joint` | none |
| Headline 1.4(b) | `Good.mint` (LX/Cash.lean) | foot, live, onto ⇒ eventually some y with Coin (bound, rate, height, joint) and Colors | agrees | none |
| 2.5 against ANG/Haze, Paint/Fresh | unit law; cut with b = 0 at a cell holding 0 | e(1) = 0 when 0 ∉ U; PLTP §1.1 asks c ≠ 0 there | matches `HazeAt`, `Crisp`, `haze_walls`, `crisp_fresh`; Checks true | none |
| 2.7 | band (1, 2), j = (1.1, 1.9) | trim 0: 1 < 1.1 and 1.9 < 2; trim log 1.2: 1.2 > 1.1 | trims run the stated way; matches `Lit`, `Wash` | none |
| 2.8(b), (e) | δ = 0.9, a′ = 1, a_j = 6.1; δ = 1/2 | e^1.8 ≈ 6.0496 < 6.1; 0.61 < 1, no band; (1/2)·e ≈ 1.359 ≥ 1; u + v = v′ < f(r) | Check true; routes close; matches `shim_inside` | none |
| 2.10(a), (g) | m = 4, η = 2; w_i = 1, η = 2 | x − ȳ ∈ [−4, 1]: log 6 ≈ 1.7918 ≤ 1.8863; q = 4: 2 < 4 ≤ 5 ≤ 8 | holds; matches `rangeLog`, `dress` | none |
| 2.11(c) scales | d = 10^6; η = ε^(−100100) | 2#Axis = 2000012 ≤ 3·10^6; log of (η³)^(2#Axis) ≤ 900900·d·log(1/ε) ≤ N/2; fee ≤ ε^100096 | holds | none |
| Headline 2.11(d) | `dye`, `Dye` (ANG/DyeTheorem, Dye) with PLTP III §§3.8, 4.9(d) | trim + 2ε, side·e^(N/2), ε^100000·D/Z, #A ≤ 1/ε | agrees; dial and SKU only in SimultaneousArithmeticRealization | R01 |
| 2.12(a)–(c) | identity map; #I = 1 with fee 0 | hypothesis an equality; `mint_shaded`: H − #I·fee ≤ rate under WAPI, Galois, finite A and I | matches `Hue.lower`, `colored_block`, `pay_tint` | none |
| 2.20 | `Tag.subcell`; node (0, 1) | [IsGalois], [PrismAPI], cells V ⊆ U; PLTP III 4.9(a): kernel's n-th power generated by β(i)^n | agrees | none |
| 3.13(b), (c) | room(1, 2N − 1); b = N^10; ℤ/4 | ≤ 3N^10/4 < N^10; 1.25·N^10 > N^10; 3 ↦ −1, 2 ↦ 2, −2 ↦ 2 | Checks true; matches GT/Room | R01 |
| 3.14 Check | u = s^(−20); u = 1, #I = 1, #Ω = 2 | 2s^16·#I ≤ s^10·base; 2·1000006·0.693147 ≈ 1.39·10^6 > 1 > s^10·base | true; matches `source` | R01 |
| 3.15(b), (d) | the dial's inequalities | g + (1 − g)s^10 + 6b₀ ≤ 8s^10 ≤ s^9; s^9·xCap ≤ s^6·#r·λ; A.e·s^10 + s^10 + 2s^5 ≤ 1/(4N) | routes close; match `fee`, `land` | R01 |
| 3.16(a) Check; headline 3.16(c) | one colour, slot and lane; `initial` | Σ unit = (n/ρ)·#r·2N·ω(c) = E(r); WAPI, PrismAPI and a house give Initial | agree | R01 |
| R01 witness | false §99.9 on line 150; same on line 93 | line 150 not reported; line 93: two UNRESOLVED lines, one "no roadmap has that name" | Dependencies unread | R01 |
| Conventions witnesses | flankFee at u = 1; spillage(log 2, 2) | (1 − 0.707107)/2 ≈ 0.146447 ≤ 1; (1.386294 + 8)/2 ≈ 4.693147 | true | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.18 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 0.18 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, at its open head | yes | sites, core(r) |
| 0.18 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, at its open head | yes | configurations, records, goodness, pull, shift, scale |
| 0.18 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, at its open head | yes | costs; flavours cold, fin(v), arch(σ) |
| 0.19 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 0.19 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws; an estate gives traffic; block ≤ n(rate + ε) |
| 0.19 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, at its open head | yes | sites, core(r) |
| 0.19 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, at its open head | yes | configurations, records, goodness, pull, shift, scale |
| 0.19 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, proj, forward worlds, Tag, Carries and its zero clause |
| 0.19 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule (Galois K), WAPI |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, at its open head | yes | sites, core(r) |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, at its open head | yes | configurations, records, goodness, pull, shift, scale |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, proj, forward worlds, Tag, Carries and its zero clause |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule (Galois K), WAPI |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (f) ent of a pair ≤ sum; ent of an injective map = Σ e_i |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws; an estate gives traffic; block ≤ n(rate + ε) |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, at its open head | yes | sites, core(r) |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, at its open head | yes | configurations, records, goodness, pull, shift, scale |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, tests |
| 1.4 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, tests |
| 1.4 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, ht, e, H_x, Carries and Vanish for desks |
| 1.4 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule (Galois K), WAPI |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (f) ent of a pair ≤ sum; ent of an injective map = Σ e_i |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws; an estate gives traffic; block ≤ n(rate + ε) |
| 1.4 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |
| 1.4 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; (c) pad e ≥ mass(K)·log m |
| 2.5 | PressureLawsAndTaggedPackets §1.1 | yes, at its open head | yes | frames, slabs, cells, cuts (c ≠ 0 at a cell holding 0), bounded and positive sets |
| 2.5 | PressureLawsAndTaggedPackets §1.3 | yes, at its open head | yes | laws cut, intersection, unit, tandem of the projections |
| 2.5 | PressureLawsAndTaggedPackets §1.4 | yes, at its open head | yes | W(A), A_inf, ghosts, wval, branch(v, j), signal |
| 2.5 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, proj, forward worlds, Tag, Carries and its zero clause |
| 2.5 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, ht, e, H_x, Carries and Vanish for desks |
| 2.5 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule (Galois K), WAPI |
| 2.5 | PressureLawsAndTaggedPackets §2.4 | yes, at its open head | yes | flankFee = (1 + n₁/‖n‖)/2, flank law with the wall clause |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, cone by face inequalities (a), rectangles, mass, chart identification (f) |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, at its open head | yes | fresh sector station: walls and chamber clause under an estate (a) |
| 2.6 | ConvexAnalysisAndDuality §1.4 | yes, on main | yes | Farkas' lemma `exists_nonneg_mulVec_eq_iff` |
| 2.6 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, ht, e, H_x, Carries and Vanish for desks |
| 2.6 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule (Galois K), WAPI |
| 2.6 | PressureLawsAndTaggedPackets §2.4 | yes, at its open head | yes | flankFee = (1 + n₁/‖n‖)/2, flank law with the wall clause |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws; an estate gives traffic; block ≤ n(rate + ε) |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, cone by face inequalities (a), rectangles, mass, chart identification (f) |
| 2.6 | ActivationOfProjectedProductsPartII §1.1 | yes, at its open head | yes | manifests, taps; (b) solo ≥ 0, homogeneous, subadditive |
| 2.6 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |
| 2.7 | PressureLawsAndTaggedPackets §1.1 | yes, at its open head | yes | frames, slabs, cells, cuts (c ≠ 0 at a cell holding 0), bounded and positive sets |
| 2.7 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, proj, forward worlds, Tag, Carries and its zero clause |
| 2.7 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, ht, e, H_x, Carries and Vanish for desks |
| 2.7 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule (Galois K), WAPI |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, cone by face inequalities (a), rectangles, mass, chart identification (f) |
| 2.7 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), nodes, β(i); PrismAPI with clause fine |
| 2.7 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; (c) pad e ≥ mass(K)·log m |
| 2.7 | ActivationOfProjectedProductsPartII §3.12 | yes, at its open head | yes | colorful signals, angular projection proj_K |
| 2.8 | PressureLawsAndTaggedPackets §1.1 | yes, at its open head | yes | frames, slabs, cells, cuts (c ≠ 0 at a cell holding 0), bounded and positive sets |
| 2.8 | PressureLawsAndTaggedPackets §1.3 | yes, at its open head | yes | laws cut, intersection, unit, tandem of the projections |
| 2.8 | PressureLawsAndTaggedPackets §1.4 | yes, at its open head | yes | W(A), A_inf, ghosts, wval, branch(v, j), signal |
| 2.8 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, proj, forward worlds, Tag, Carries and its zero clause |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, cone by face inequalities (a), rectangles, mass, chart identification (f) |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), nodes, β(i); PrismAPI with clause fine |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, at its open head | yes | (a) kernel at a node generated by β(i)^n; (d) WAPI holds |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, tests |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), nodes, β(i); PrismAPI with clause fine |
| 2.9 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; (c) pad e ≥ mass(K)·log m |
| 2.9 | ActivationOfProjectedProductsPartII §2.8 | yes, at its open head | yes | realms, holding, ≡ |
| 2.9 | ActivationOfProjectedProductsPartII §3.12 | yes, at its open head | yes | colorful signals, angular projection proj_K |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws; an estate gives traffic; block ≤ n(rate + ε) |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, cone by face inequalities (a), rectangles, mass, chart identification (f) |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, tests |
| 2.10 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule (Galois K), WAPI |
| 2.10 | ActivationOfProjectedProductsPartII §1.1 | yes, at its open head | yes | manifests, taps; (b) solo ≥ 0, homogeneous, subadditive |
| 2.10 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |
| 2.10 | ActivationOfProjectedProductsPartII §1.3 | yes, at its open head | yes | (c) Type iff solo = 0 at every face |
| 2.10 | ActivationOfProjectedProductsPartII §1.4 | yes, at its open head | yes | bounds on the rise |
| 2.10 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; (c) pad e ≥ mass(K)·log m |
| 2.10 | ActivationOfProjectedProductsPartII §3.10 | yes, at its open head | yes | (b) hull of two sectors |
| 2.10 | ActivationOfProjectedProductsPartII §3.11 | yes, at its open head | yes | (a) trichotomy; (b) split pads, first name in large charts |
| 2.10 | ActivationOfProjectedProductsPartII §3.12 | yes, at its open head | yes | colorful signals, angular projection proj_K |
| 2.11 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, tests |
| 2.11 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule (Galois K), WAPI |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), nodes, β(i); PrismAPI with clause fine |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes, at its open head | yes | PrismAPI holds |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, at its open head | yes | (a) kernel at a node generated by β(i)^n; (d) WAPI holds |
| 2.11 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; (c) pad e ≥ mass(K)·log m |
| 2.11 | ActivationOfProjectedProductsPartII §3.11 | yes, at its open head | yes | (a) trichotomy; (b) split pads, first name in large charts |
| 2.11 | ActivationOfProjectedProductsPartII §3.12 | yes, at its open head | yes | colorful signals, angular projection proj_K |
| 2.12 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, ht, e, H_x, Carries and Vanish for desks |
| 2.12 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule (Galois K), WAPI |
| 2.12 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | Grading with its block |
| 2.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 2.12 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws; an estate gives traffic; block ≤ n(rate + ε) |
| 2.12 | ActivationOfProjectedProductsPartII §1.1 | yes, at its open head | yes | manifests, taps; (b) solo ≥ 0, homogeneous, subadditive |
| 2.12 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |
| 2.12 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; (c) pad e ≥ mass(K)·log m |
| 2.12 | ActivationOfProjectedProductsPartII §2.9 | yes, at its open head | yes | soundness of free deductions |
| 2.12 | ActivationOfProjectedProductsPartII §4.16 | yes, at its open head | yes | (c) open stations, input and multiplier pads; (e) outputs live |
| 2.20 | PressureLawsAndTaggedPackets §1.1 | yes, at its open head | yes | frames, slabs, cells, cuts (c ≠ 0 at a cell holding 0), bounded and positive sets |
| 2.20 | PressureLawsAndTaggedPackets §1.3 | yes, at its open head | yes | laws cut, intersection, unit, tandem of the projections |
| 2.20 | PressureLawsAndTaggedPackets §1.4 | yes, at its open head | yes | W(A), A_inf, ghosts, wval, branch(v, j), signal |
| 2.20 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, proj, forward worlds, Tag, Carries and its zero clause |
| 2.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), nodes, β(i); PrismAPI with clause fine |
| 2.20 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, at its open head | yes | (a) kernel at a node generated by β(i)^n; (d) WAPI holds |
| 3.13 | SimultaneousArithmeticRealizationPartII §2.5 | yes, at its open head | yes | (a) piles, rate e/E(r), height ht/Z(r) |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule (Galois K), WAPI |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 3.14 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (f) ent of a pair ≤ sum; ent of an injective map = Σ e_i |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws; an estate gives traffic; block ≤ n(rate + ε) |
| 3.15 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, tests |
| 3.15 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule (Galois K), WAPI |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), nodes, β(i); PrismAPI with clause fine |
| 3.15 | SimultaneousArithmeticRealizationPartII §3.7 | yes, at its open head | yes | (c) return trip with (xCap − val) + 6b·xCap |
| 3.15 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |
| 3.15 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; (c) pad e ≥ mass(K)·log m |
| 3.15 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | activation problems and certificates |
| 3.15 | ActivationOfProjectedProductsPartII §4.15 | yes, at its open head | yes | (a) xCap, output; (b) Ready, 0 < a ≤ b ≤ 1/2; (c) the inequality |
| 3.15 | ActivationOfProjectedProductsPartII §4.16 | yes, at its open head | yes | (c) open stations, input and multiplier pads; (e) outputs live |
| 3.16 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (f) ent of a pair ≤ sum; ent of an injective map = Σ e_i |
| 3.16 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, Inlet, residual, flight, traffic; API |
| 3.16 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws; an estate gives traffic; block ≤ n(rate + ε) |
| 3.16 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule (Galois K), WAPI |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms at (v, J), nodes, β(i); PrismAPI with clause fine |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes, at its open head | yes | PrismAPI holds |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, at its open head | yes | (a) kernel at a node generated by β(i)^n; (d) WAPI holds |
| 3.16 | SimultaneousArithmeticRealizationPartII §2.3 | yes, at its open head | yes | (a) lifts and a common shard |
| 3.16 | SimultaneousArithmeticRealizationPartII §2.5 | yes, at its open head | yes | (a) piles, rate e/E(r), height ht/Z(r) |
| 3.16 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |

The Dependencies paragraphs also cite SimultaneousArithmeticRealization (28 items, §§2.7–2.10, 3.12, 3.13, 3.15, 5.18, 5.19) and ActivationOfProjectedProducts (35 items, §§1.1, 1.2, 2.4, 2.5, 3.6–3.8, 4.9–4.11, 5.12, 5.13). Neither roadmap is in the repository (R01). Each id is a heading in that roadmap's board text, and the clauses read there state what is used (dial constants, In, ht and e of items, λ and m_J bounds; entropy at a foot, its calculus, rosters).

- Downstream use: 1.4(b), the realization of a live signal, which SimultaneousArithmeticRealizationPartIV uses to cash tracks. 9 clauses: trace → ActivationOfProjectedProducts §3.6; foot → §3.7; live → §3.8; charts eventually → §1.2; station → PressureLawsAndTaggedPacketsPartIV §2.2; rate = H → ActivationOfProjectedProducts §§1.2(a), 4.11; tariff ≤ p_τ → Conventions with ActivationOfProjectedProductsPartII §1.1; spectators → ActivationOfProjectedProducts §§4.9, 5.13; height → §3.6 and wt_F. The ActivationOfProjectedProducts providers exist only on the board (R01).
- Downstream use: 2.11(d), the dye property, which SimultaneousArithmeticRealizationPartV uses. 10 clauses: dial, N, ε → SimultaneousArithmeticRealization §2.7 (board only, R01); studio on Axis(d) → ActivationOfProjectedProductsPartII §2.6; Galois field; estate → PressureLawsAndTaggedPacketsPartIV §2.2; SKU → SimultaneousArithmeticRealization §3.12(a) (board only); clear, flake, stroke → 2.7(b); rectangle → PressureLawsAndTaggedPacketsPartIV §5.10(a); graze → 2.8; shaded → 2.9; foot → ActivationOfProjectedProducts §3.7.
- Downstream use: 3.16(c), the initial supply, which SimultaneousArithmeticRealizationPartIV and PartV use. 8 clauses: theater → SimultaneousArithmeticRealization §2.9; house → §3.15(d); item → §3.12(b); shard, Pair(r), sites → §2.8; pile → SimultaneousArithmeticRealizationPartII §2.5(a); lift → SimultaneousArithmeticRealization §3.13(a); costume → 2.7(c); N, s → §2.7. Every SimultaneousArithmeticRealization provider exists only on the board (R01).
- Source locators checked against the text:
  - All 68 library files named in the README are cached at commit 25d68c0. All 519 declaration-name mentions are present, and none of these files contains `sorry` or `axiom`.
  - For the 15 sampled sections and the three headlines, I read about 60 declarations beside their statements.
  - The manuscript locators of 3.17, of the References and of the opening of Layer 1 are on pp. 191–197 and 260–268. The printed page is confirmed on p. 197's running head.
- Library declarations opened at the pins (Mathlib 9a422c5b, Tau Ceti f98bd9c3):
  - `geometric_hahn_banach_compact_closed` and `geometric_hahn_banach_closed_point` (Analysis/LocallyConvex/Separation.lean).
  - `IsClosed.add_left_of_isCompact`, the additive form of `IsClosed.mul_left_of_isCompact` (Topology/Algebra/Group/Pointwise.lean).
  - `ZMod.valMinAbs_spec` (Data/ZMod/ValMinAbs.lean), `Real.add_one_le_exp` and `Real.log_le_sub_one_of_pos`.
  - Tau Ceti `Matrix.exists_nonneg_mulVec_eq_iff` (Geometry/Convex/Cone/Farkas.lean).
  - Neither pin has a reel, a trace, a studio or a theater.
- Cross-roadmap citations resolved:
  - The 133 *Needs:* items to seven suppliers, in the table above.
  - The board-only citations, in the paragraph after the table.
  - Every id that SimultaneousArithmeticRealizationPartIV cites from this roadmap exists: 1.4(a), (b), (d), 2.7(c), 2.12(a), 3.13(a), (b) and 3.16(b).
  - ActivationOfProjectedProducts §5.14, items 8 and 10, say what the opening of Layer 1 attributes to them.
- Automatic checks, rerun on this head:
  - Dependency check: "depcheck: 132 roadmaps, 640 edges, 0 problem(s)", with no UPWARD, CYCLE or moved line.
  - Section check: "sections: 0 finding(s)", reading six suppliers at their open heads. The probe in R01 shows that the Dependencies paragraphs are not read.
  - No change outside the folder; no gap wording; no hidden or bidirectional characters; no TeX delimiters, machine paths or process words.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no message. The file declares nothing, so there was no `#check @name` to run and no one-tactic probe. Its docstring names the three headlines as not statable and lists the carriers each lacks.
- Filed text: 24 sections compared (the six opening fields, §§1–17 and the end goal); departures: none.
  - 2.5(e) is moved to 2.20, and the reel vocabulary is made into 0.18 and 0.19.
  - Traffic follows SimultaneousArithmeticRealizationPartII §2.4 to its owner, PressureLawsAndTaggedPacketsPartIV §2.2.
  - The route corrections to 2.10(g) and 3.15(c) are as recorded.
  - 1.1(a) for every horizon, 1.2(f), 2.11(a) on any ι, 2.11(d) and 3.16(c) are additions. Each is true by the routes checked above.
- Overlap check: I read SimultaneousArithmeticRealizationPartII, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealizationPartIV, ActivationOfProjectedProductsPartV and PressureLawsAndTaggedPacketsPartIV; the other two lists are empty. Nothing is shared:
  - SimultaneousArithmeticRealizationPartIV cites this roadmap as owner.
  - SimultaneousArithmeticRealizationPartII §2.4(c) states only the flight case of 0.18(c), as the Scope records.
  - PressureLawsAndTaggedPacketsPartIV defines residual, flight, Inlet and traffic, which 0.19 recalls.
  - No other roadmap states grafted clocks, the cash-out script, haze, shades, the dye theorem, pallets or the initial stock.
  - Metadata: math.NT, `core = true`.

Source independence:
- Comparison: the whole README against OAI26TSF and the 68 OAI26lib files by shared word runs of seven or more, plus the 15 sampled sections read beside their declarations. Nothing is shared beyond titles, formula fragments and stock phrases.
- Largest share: OAI26lib, 112 of 142 locators.
- Contents compared with the library's folders (DeskTheory, LEX, ANG, Mask, Gate/Tag) and with OAI26TSF §§8.3–9.5: independent. The order of the layers is forced (1.1 needs 0.18–0.19, 2.7 needs 1.4, 3.15 needs 2.11–2.12), and Layer 2 draws on five folders.

Research link: 1.3(b)(iv) and 1.4 are the height clause of Theorem 8.40(2) and the paragraph "Realization" (pp. 196–197) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*. 2.11 and 3.16 are steps of its Theorem 9.27 (p. 260). Both enter that collection's formal proofs for Ш, ranks and zeros of elliptic L-functions. This rests on the README Summary and on OAI26TSF, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit. The three headlines are `Good.mint` (LEX/Cash.lean), `dye` (ANG/DyeTheorem.lean) and `initial` (ANG/Mask/Initial.lean) of openai/math at 25d68c0, all read. Field: number theory. No source author (OpenAI) matches the pull request's author.

## Not verifiable

- The sections of SimultaneousArithmeticRealization have no text in the repository. I read them only in its three competing, unaccepted designs on the job board.
- The sections of ActivationOfProjectedProducts have no text in the repository. I read them only in its accepted design on the board.
- Outside the sample, I checked the library statuses of 1.4(d) (LEX/Refine.lean, Coin.lean), the flank step of 2.6(b) (DeskTheory/Flank.lean, Lift.lean) and 2.9 (ANG/Shaded.lean) by declaration names only.
- I did not open the licence file of openai/math.

## Source issues

- none

## For the human reviewers

- Sequencing: Layers 2–3 rest on two suppliers with no text in the repository:
  - SimultaneousArithmeticRealization: not in the merge order; three competing designs on the board, none accepted.
  - ActivationOfProjectedProducts: line 550 of the merge order; accepted design, no pull request.
  - Whether this pull request waits for both (R01) is yours to decide.
- Licence: the filed text records openai/math as Apache-2.0. The README restates the library's statements in prose, and Suggested.lean declares nothing, so no code is reused.
