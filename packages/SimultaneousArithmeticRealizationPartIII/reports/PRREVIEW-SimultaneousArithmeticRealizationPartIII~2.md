# Review of SimultaneousArithmeticRealizationPartIII (pull request #8995 at 30682b6)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding. ActivationOfProjectedProducts is now an open pull request, so the 35 citations of it that eight sections keep off their *Needs:* lines can go onto them: at present the section check reads none of them, and those sections look schedulable without that roadmap. The mathematics holds where I checked it: the 15 sampled sections and the three headlines agree with the formal library at commit 25d68c0, the manuscript locators of 3.17 are on the pages cited, and every value I recomputed is right. There are three small corrections (two to the description, one to a name in the Conventions) and no format note. The deferred finding stands for SimultaneousArithmeticRealization, which still has no text in the repository; whether the pull request waits for it is for a human to decide.

## R01 (P2) — Eight sections use ActivationOfProjectedProducts, which is now an open pull request, but their *Needs:* lines omit it, so the section check reads none of the 35 citations

**Why it matters.** Work is scheduled section by section from the *Needs:* lines. As written, 1.2, 1.3, 1.4, 2.7, 2.9, 2.10, 2.12 and 3.15 can be scheduled before charts, traces, feet and entropy at a foot exist. A citation of ActivationOfProjectedProducts that stops resolving (a renumbered section there) would also go unreported, since the dependency check compares roadmaps, not sections.

**How I know.**
- The Conventions bullet "Needs lines and Dependencies" (line 46) keeps "The sections of ActivationOfProjectedProducts and SimultaneousArithmeticRealization" off the *Needs:* lines and in the Dependencies paragraphs. That was forced while neither roadmap could be resolved. It is no longer forced for the first: a pull request adding ActivationOfProjectedProducts is open.
- Every section cited exists at that head and states what is used: §§1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 5.12 and 5.13. I read each cited clause there (the table's last paragraph lists them).
- On a copy of the README I appended the citations below to the eight *Needs:* lines. The section check then read ActivationOfProjectedProducts at its open head and reported no finding; the dependency check reported no problem.
- On another copy I added "1.3 also needs ActivationOfProjectedProducts §99.9" to the Dependencies paragraph of Layer 1 (line 282). The section check reported nothing, so a citation there is not checked. The same false citation on the *Needs:* line of 1.3 (line 231) was reported as unresolved.

**Smallest change.** Append to the *Needs:* lines, keeping the Dependencies paragraphs as they are:
- 1.2: ActivationOfProjectedProducts §§1.2 and 2.4
- 1.3: ActivationOfProjectedProducts §§1.1, 1.2, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11 and 5.13
- 1.4: ActivationOfProjectedProducts §§1.2, 2.4, 3.7, 3.8, 4.11, 5.12 and 5.13
- 2.7: ActivationOfProjectedProducts §1.2
- 2.9: ActivationOfProjectedProducts §§3.8 and 4.11
- 2.10: ActivationOfProjectedProducts §§1.2, 2.5, 3.6, 3.7, 3.8 and 4.11
- 2.12: ActivationOfProjectedProducts §§1.2, 3.8, 4.11 and 5.12
- 3.15: ActivationOfProjectedProducts §§4.9, 4.11, 5.12 and 5.13

Then narrow the Conventions bullet to SimultaneousArithmeticRealization alone, and list ActivationOfProjectedProducts among the roadmaps whose sections the *Needs:* lines carry. No statement changes. This is the part of the deferred finding that this folder can now settle; the part about SimultaneousArithmeticRealization stays deferred.

## Deferred findings

- D01 — stands

## C01 — The description says ActivationOfProjectedProducts has no open pull request; it now has one

The description reads "Two suppliers have no text in the repository yet" and, of ActivationOfProjectedProducts, "is not on main and has no open pull request". Pull request #9034 adds that roadmap, and its head has every section cited here.

Text that would be right: "One supplier has no text in the repository yet: SimultaneousArithmeticRealization (…). ActivationOfProjectedProducts (35 citations, for 1.2–1.4, 2.7, 2.9, 2.10, 2.12 and 3.15) is an open pull request, #9034, and merges first."

## C02 — The description says the dependency check does not read the Dependencies paragraphs; it does

The description reads "Neither the dependency check nor the section check reads those paragraphs, so neither check holds this pull request for these two roadmaps", and the validation line repeats it. Only the section check skips them. On a copy of the README I added a citation of SimultaneousArithmeticRealizationPartIV §1.1 to the Dependencies paragraph of Layer 0 (line 150); the dependency check reported it as an upward citation at README line 150. The check reports nothing for the two suppliers because ActivationOfProjectedProducts stands before this roadmap in the merge order and SimultaneousArithmeticRealization is not in the order at all.

Text that would be right: "The dependency check reads those paragraphs and the section check does not. The dependency check has nothing to report: ActivationOfProjectedProducts is earlier in the merge order, and SimultaneousArithmeticRealization is not in it."

## C03 — The Conventions attribute the name manifest_c(u, X) to ActivationOfProjectedProducts §4.10(a), which writes M_c(u, X)

The bullet "The letter supply" (line 49) reads "manifest_c(u, X), the configuration of (D∗X)∘emb_c shifted by −D·u, that of ActivationOfProjectedProducts §4.10(a)". That clause defines the same configuration, the sum of record(core(D(d − u)), f∘emb_c) over the reads exact(d, f) of X, under the name M_c(u, X). A reader who searches the supplier for "manifest_c" finds nothing. Adding "(written M_c(u, X) there)" would do, as the bullet on dials does for J and Z.

## Earlier findings

- R01 — not repaired: deferred (D01)
- C01 — repaired. The description now reads "Two suppliers have no text in the repository yet" and "This pull request cannot merge before both of them do." One of the two has since opened (C01 above).
- C02 — repaired. The description now reads "`Suggested.lean` states nothing: none of the three headline theorems … is statable at the pins" and "the targeted Lake build succeeds with no warning".
- N01 — repaired. Line 55 now reads "The tray of 3.15(c), a seat of the crate, is not a tray of ActivationOfProjectedProductsPartV §3.12, which is a bid." That section defines Tray(f, V, u, w, β) as a bid, so the sentence is true.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 0.18 against DT/Extension.lean | zero script (0, 0, 0); a script with fee > 0 | `Play`: shift 0 of cfg = cfg + pull 0; charge q = q + 0; with fee, bound (b) is price − fee | matches `Extension`, `Script`, `Play`, `OpenScript`, `Scripted`, `Script.augment` | none |
| 0.19 against DT/Flight.lean, Support.lean | promotion at d = 0; residual along id | `promote` = flight id 0; `promote_e`: e = e(x); `residual_trivial`: H = 0; bound price(rec(d, id) + T shifted) − d·e | Check true; (c), (d) match | none |
| 1.1 against LX/Graft.lean | n = 0, 1; P = {κ(1) ≥ κ(0)²} | graft_0 = κ; graft_1 = (σ(0), κ(0), …), drop_1 of it = κ; P becomes κ(0) ≥ σ(0)², eventually true | matches `drop`, `graft`, `Short`, `horizon_graft` | none |
| 1.2(f) and Checks | induction step; R = ℕ, B = 0, μ = −1, r = 0 | (n+1)r + μ(z) ≤ r + B(nx + z) ≤ B((n+1)x + z); 0 < n(ε − 1) − 1 false for ε < 1 | route closes; tightness needed; `Echo` has the five clauses of (d) | none |
| 1.3 against LX/Print.lean | sign of back; fields of `Mount` | back = −D·origin = −D·(−2w) = 2D·w ≥ 0; cue charge offset·Z; 8 fields = the 8 clauses of a mounting | matches `back`, `block`, `Mount` | R01 (Needs line) |
| Headline 1.4(b) | `Good.mint` (LX/Cash.lean) | foot, live, onto ⇒ eventually along charts some y with Coin and Colors; `mint_range`, `H_wrap` give the clause without "onto" | agrees | R01 (Needs line) |
| 2.8(b), (e) and Checks | δ = 0.9, a′ = 1, a_j = 6.1; δ = 1/2 | e^1.8 ≈ 6.049647 < 6.1; 0.1·6.1 = 0.61 < 1; (1 − δ)(1 + 2δ) = 1 + δ(1 − 2δ) ≥ 1; (1/2)·e ≈ 1.359 | Checks true; `Grazes` as stated | none |
| 2.9 against ANG/Shade.lean | fields of `Shade`; the zero shade | 8 fields = the 8 clauses of a shade; (0, 0): side 0, H(0) = 0, 0 − 0 ≡ proj_K(0) | matches `Shade`, `Shaded`, `Clear`, `Flake`, `stroke`, `Wash`, `Fits` | R01 (Needs line) |
| 2.11(c) scales against `numbers` | d = 10^6; η = ε^(−100100) | 2(d + 6) = 2000012 ≤ 3d; exponent 2#Axis·300300 ≤ 900900·d; fee ≤ ε^(−4)·ε^100100 = ε^100096 | holds; same constants as the library's lemma | none |
| Headline 2.11(d) | `Dye`, `dye` (ANG/Dye.lean, DyeTheorem.lean) | trim + 2ε, side·e^(N/2), ε^100000·D/Z, #A ≤ 1/ε, side·e^width ≤ e^(1/ε); context WAPI, PrismAPI, Galois | agrees; dial and SKU only in SimultaneousArithmeticRealization | D01 |
| 2.12(c) against Paint/Mint.lean | #I = 1 with fee 0 | `mint_shaded'`: ht ≤ Σ root heights; H − #I·fee ≤ rate; z injective; type, lit, fits for each i | agrees; Check true | R01 (Needs line) |
| 2.20 against W/Tag.lean | node (0, 1); cells V ⊆ U | `Tag.subcell`: prism at (v, 0), projections e_V∘e_U = e_(V∩U), scalar linearity; the three steps of the route | agrees | none |
| 3.14 against MK/Pallet.lean, Source.lean | u = s^(−20); u = 1, #I = 1, #Ω = 2 | 2·s^(−1)·s^20·#I·s^(−2)·s^(−1) = 2s^16·#I; 2·1000006·0.693147 ≈ 1.386·10^6 > 1 | Check true; `Pallet`, `InStock`, `CheapSource` as stated | D01 |
| 3.15(b) against MK/Flight.lean | the factor of xCap | g = 4s^20·ε^6·k ≤ 4s^18·ε^6 ≤ s^10; g + (1 − g)s^10 + 6b₀ ≤ 8s^10 ≤ s^9; library has 3·(2b·xCap) | matches `a`, `b`, `claim`, `fee`, `ready`, `land` | R01 (Needs line), D01 |
| Headline 3.16(b), (c) | `initial`, `pool`, `Starts`, `total` (MK/Initial.lean, Pool.lean, GT/Start.lean) | WAPI, PrismAPI, house ⇒ Initial; starts: ht ≤ h + 1/(4N), e ≤ e(x) + 1/(4N), costume (N^10/4, s^5/4); Σ unit = E(r) | agrees | D01 |
| 3.17 against OAI26TSF | ten items | Thm 8.40 and "Realization" p. 196; domination pp. 196–197; 8.3.4 p. 191; 8.3.5 p. 192 (H ≥ 100, m ≥ 2); p. 193; pp. 263, 267, 268 | every locator on its printed page | none |
| R01 witnesses | citations on eight Needs lines; false §99.9 at line 282 | section check: reads the supplier's open head, 0 findings; false citation at 282: 0 findings; on the Needs line of 1.3: 1 finding | Needs lines resolve; Dependencies unread by the section check | R01 |
| C02 witness | SimultaneousArithmeticRealizationPartIV §1.1 at line 150 | dependency check: upward citation "at README lines [150]", 3 problems | Dependencies read by the dependency check | C02 |
| C03, N01 (earlier) | ActivationOfProjectedProducts §4.10(a); ActivationOfProjectedProductsPartV §3.12 | M_c(u, X) = Σ record(core(D(d − u)), f∘emb_c); Tray(f, V, u, w, β) is a Bid | name differs; tray sentence true | C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.18 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 0.18 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, at its open head | yes | sites, core |
| 0.18 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, at its open head | yes | configurations, records, goodness, pull, shift, scale |
| 0.18 | PressureLawsAndTaggedPacketsPartII §1.3 | yes, at its open head | yes | costs; flavours cold, fin(v), arch(σ) |
| 0.19 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 0.19 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws for the setup; an estate gives traffic |
| 0.19 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, at its open head | yes | sites, core |
| 0.19 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, at its open head | yes | configurations, records, goodness, pull, shift, scale |
| 0.19 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, proj, forward worlds, Tag, Carries |
| 0.19 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule, WAPI |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, at its open head | yes | sites, core |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, at its open head | yes | configurations, records, goodness, pull, shift, scale |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, proj, forward worlds, Tag, Carries |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule, WAPI |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (f) ent of a pair ≤ sum; ent of an injective map |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws for the setup; an estate gives traffic |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, at its open head | yes | sites, core |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, at its open head | yes | configurations, records, goodness, pull, shift, scale |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, tests |
| 1.4 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, tests |
| 1.4 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, ht, e, H_x, Carries and Vanish for desks |
| 1.4 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule, WAPI |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (f) ent of a pair ≤ sum; ent of an injective map |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws for the setup; an estate gives traffic |
| 1.4 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |
| 1.4 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; pad slope ≥ mass(K)·log m |
| 2.5 | PressureLawsAndTaggedPackets §1.1 | yes, at its open head | yes | frames, slabs, cells, cuts, bounded and positive sets |
| 2.5 | PressureLawsAndTaggedPackets §1.3 | yes, at its open head | yes | laws cut, intersection, unit, tandem of the projections |
| 2.5 | PressureLawsAndTaggedPackets §1.4 | yes, at its open head | yes | W(A), A_inf, ghosts, wval, branch, signal |
| 2.5 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, proj, forward worlds, Tag, Carries |
| 2.5 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, ht, e, H_x, Carries and Vanish for desks |
| 2.5 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule, WAPI |
| 2.5 | PressureLawsAndTaggedPackets §2.4 | yes, at its open head | yes | flankFee, flank law with the wall clause |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, cone by face inequalities, rectangles, mass, chart identification (f) |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, at its open head | yes | fresh sector station: walls and chamber clause under an estate |
| 2.6 | ConvexAnalysisAndDuality §1.4 | yes, on main | yes | Farkas' lemma |
| 2.6 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, ht, e, H_x, Carries and Vanish for desks |
| 2.6 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule, WAPI |
| 2.6 | PressureLawsAndTaggedPackets §2.4 | yes, at its open head | yes | flankFee, flank law with the wall clause |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws for the setup; an estate gives traffic |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, cone by face inequalities, rectangles, mass, chart identification (f) |
| 2.6 | ActivationOfProjectedProductsPartII §1.1 | yes, at its open head | yes | manifests, taps, solo prices; (b) ≥ 0, homogeneous, subadditive |
| 2.6 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |
| 2.7 | PressureLawsAndTaggedPackets §1.1 | yes, at its open head | yes | frames, slabs, cells, cuts, bounded and positive sets |
| 2.7 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, proj, forward worlds, Tag, Carries |
| 2.7 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, ht, e, H_x, Carries and Vanish for desks |
| 2.7 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule, WAPI |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, cone by face inequalities, rectangles, mass, chart identification (f) |
| 2.7 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms, nodes, β(i); PrismAPI with clause fine |
| 2.7 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; pad slope ≥ mass(K)·log m |
| 2.7 | ActivationOfProjectedProductsPartII §3.12 | yes, at its open head | yes | colorful signals, angular projection proj_K |
| 2.8 | PressureLawsAndTaggedPackets §1.1 | yes, at its open head | yes | frames, slabs, cells, cuts, bounded and positive sets |
| 2.8 | PressureLawsAndTaggedPackets §1.3 | yes, at its open head | yes | laws cut, intersection, unit, tandem of the projections |
| 2.8 | PressureLawsAndTaggedPackets §1.4 | yes, at its open head | yes | W(A), A_inf, ghosts, wval, branch, signal |
| 2.8 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, proj, forward worlds, Tag, Carries |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, cone by face inequalities, rectangles, mass, chart identification (f) |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms, nodes, β(i); PrismAPI with clause fine |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, at its open head | yes | (a) kernel generated by β(i)^n; (d) WAPI holds |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, tests |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms, nodes, β(i); PrismAPI with clause fine |
| 2.9 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; pad slope ≥ mass(K)·log m |
| 2.9 | ActivationOfProjectedProductsPartII §2.8 | yes, at its open head | yes | realms, holding, ≡ |
| 2.9 | ActivationOfProjectedProductsPartII §3.12 | yes, at its open head | yes | colorful signals, angular projection proj_K |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws for the setup; an estate gives traffic |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, at its open head | yes | Mom, sectors, cone by face inequalities, rectangles, mass, chart identification (f) |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, tests |
| 2.10 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule, WAPI |
| 2.10 | ActivationOfProjectedProductsPartII §1.1 | yes, at its open head | yes | manifests, taps, solo prices; (b) ≥ 0, homogeneous, subadditive |
| 2.10 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |
| 2.10 | ActivationOfProjectedProductsPartII §1.3 | yes, at its open head | yes | (c) Type iff solo = 0 at every face; rises |
| 2.10 | ActivationOfProjectedProductsPartII §1.4 | yes, at its open head | yes | bounds on the rise |
| 2.10 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; pad slope ≥ mass(K)·log m |
| 2.10 | ActivationOfProjectedProductsPartII §3.10 | yes, at its open head | yes | hull of sectors |
| 2.10 | ActivationOfProjectedProductsPartII §3.11 | yes, at its open head | yes | (a) trichotomy; (b) split pads, first name |
| 2.10 | ActivationOfProjectedProductsPartII §3.12 | yes, at its open head | yes | colorful signals, angular projection proj_K |
| 2.11 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, tests |
| 2.11 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule, WAPI |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms, nodes, β(i); PrismAPI with clause fine |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes, at its open head | yes | PrismAPI holds |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, at its open head | yes | (a) kernel generated by β(i)^n; (d) WAPI holds |
| 2.11 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; pad slope ≥ mass(K)·log m |
| 2.11 | ActivationOfProjectedProductsPartII §3.11 | yes, at its open head | yes | (a) trichotomy; (b) split pads, first name |
| 2.11 | ActivationOfProjectedProductsPartII §3.12 | yes, at its open head | yes | colorful signals, angular projection proj_K |
| 2.12 | PressureLawsAndTaggedPackets §1.9 | yes, at its open head | yes | setups, desks, ht, e, H_x, Carries and Vanish for desks |
| 2.12 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule, WAPI |
| 2.12 | PressureLawsAndTaggedPackets §2.3 | yes, at its open head | yes | Grading with its block |
| 2.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 2.12 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws for the setup; an estate gives traffic |
| 2.12 | ActivationOfProjectedProductsPartII §1.1 | yes, at its open head | yes | manifests, taps, solo prices; (b) ≥ 0, homogeneous, subadditive |
| 2.12 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |
| 2.12 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; pad slope ≥ mass(K)·log m |
| 2.12 | ActivationOfProjectedProductsPartII §2.9 | yes, at its open head | yes | soundness of free deductions |
| 2.12 | ActivationOfProjectedProductsPartII §4.16 | yes, at its open head | yes | (c) open stations, input and multiplier pads; (e) outputs live |
| 2.20 | PressureLawsAndTaggedPackets §1.1 | yes, at its open head | yes | frames, slabs, cells, cuts, bounded and positive sets |
| 2.20 | PressureLawsAndTaggedPackets §1.3 | yes, at its open head | yes | laws cut, intersection, unit, tandem of the projections |
| 2.20 | PressureLawsAndTaggedPackets §1.4 | yes, at its open head | yes | W(A), A_inf, ghosts, wval, branch, signal |
| 2.20 | PressureLawsAndTaggedPackets §1.5 | yes, at its open head | yes | worlds, proj, forward worlds, Tag, Carries |
| 2.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms, nodes, β(i); PrismAPI with clause fine |
| 2.20 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, at its open head | yes | (a) kernel generated by β(i)^n; (d) WAPI holds |
| 3.13 | SimultaneousArithmeticRealizationPartII §2.5 | yes, at its open head | yes | (a) piles, rate e/E(r), height ht/Z(r) |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule, WAPI |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 3.14 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (f) ent of a pair ≤ sum; ent of an injective map |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws for the setup; an estate gives traffic |
| 3.15 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | reads, exact reads at a depth, tests |
| 3.15 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule, WAPI |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms, nodes, β(i); PrismAPI with clause fine |
| 3.15 | SimultaneousArithmeticRealizationPartII §3.7 | yes, at its open head | yes | (c) return trip with (xCap − val) + 6b·xCap |
| 3.15 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |
| 3.15 | ActivationOfProjectedProductsPartII §2.6 | yes, at its open head | yes | studios, E.lex, galleries, Typed; pad slope ≥ mass(K)·log m |
| 3.15 | ActivationOfProjectedProductsPartII §4.14 | yes, at its open head | yes | activation problems and certificates |
| 3.15 | ActivationOfProjectedProductsPartII §4.15 | yes, at its open head | yes | (a) xCap, output; (b) Ready, 0 < a ≤ b ≤ 1/2; (c) the inequality |
| 3.15 | ActivationOfProjectedProductsPartII §4.16 | yes, at its open head | yes | (c) open stations, input and multiplier pads; (e) outputs live |
| 3.16 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at its open head | yes | (f) ent of a pair ≤ sum; ent of an injective map |
| 3.16 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, at its open head | yes | clocks, horizon with tick(h) = h, reels, prices, stocks, ready reels, cap, ht, estates, inlets, residual, flight, traffic; API |
| 3.16 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, at its open head | yes | (a) flow laws for the setup; an estate gives traffic |
| 3.16 | PressureLawsAndTaggedPackets §2.1 | yes, at its open head | yes | world rules, tag rule, WAPI |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, at its open head | yes | prisms, nodes, β(i); PrismAPI with clause fine |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes, at its open head | yes | PrismAPI holds |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, at its open head | yes | (a) kernel generated by β(i)^n; (d) WAPI holds |
| 3.16 | SimultaneousArithmeticRealizationPartII §2.3 | yes, at its open head | yes | (a) lifts and a common shard |
| 3.16 | SimultaneousArithmeticRealizationPartII §2.5 | yes, at its open head | yes | (a) piles, rate e/E(r), height ht/Z(r) |
| 3.16 | ActivationOfProjectedProductsPartII §1.2 | yes, at its open head | yes | types; (c) along isomorphisms, products and rigs |

The Dependencies paragraphs also cite two roadmaps that are on no *Needs:* line.
- ActivationOfProjectedProducts (35 items). Read at its open head: §1.1(a) environments; §1.2(a) rate, e(p), the identity of slopes; §1.2(b) pads of height 0; §1.2(i), (ii) disjoint charts, the filters; §2.4(h) renaming of disjoint charts; §2.5 inc_c; §3.6(i), (v) prolog, offset, w → ∞ along far; §3.7(a), (b) holding on charts, convergence; §3.8(d) liveness and its closure; §4.9(d) spectators; §4.10(a) the configuration M_c(u, X); §4.11(c), (d) the calculus of H and liveness on τ + s; §5.12(c) seats; §5.13(c) one-desk rosters. Each states what is used (R01). Its §5.14, items 8 and 10, and its scope leave the realization to this roadmap.
- SimultaneousArithmeticRealization (28 items, §§2.7–2.10, 3.12, 3.13, 3.15, 5.18, 5.19). It is not in the repository (D01).

- Downstream use: 1.4(b), the realization of a live signal, which SimultaneousArithmeticRealizationPartIV uses to cash tracks. 9 clauses: trace → ActivationOfProjectedProducts §3.6; foot → §3.7; live → §3.8; charts eventually → §1.2; station → PressureLawsAndTaggedPacketsPartIV §2.2; rate = H → ActivationOfProjectedProducts §§1.2(a), 4.11; tariff ≤ p_τ → Conventions with ActivationOfProjectedProductsPartII §1.1; spectators → ActivationOfProjectedProducts §§4.9, 5.13; height → §3.6 and wt_F. Every provider now has text at an open head.
- Downstream use: 2.11(d), the dye property, which SimultaneousArithmeticRealizationPartV uses. 10 clauses: dial, N, ε → SimultaneousArithmeticRealization §2.7 (D01); studio on Axis(d) → ActivationOfProjectedProductsPartII §2.6; Galois field; estate → PressureLawsAndTaggedPacketsPartIV §2.2; SKU → SimultaneousArithmeticRealization §3.12(a) (D01); clear, flake, stroke → 2.7(b); rectangle → PressureLawsAndTaggedPacketsPartIV §5.10; graze → 2.8; shaded → 2.9; foot → ActivationOfProjectedProducts §3.7.
- Downstream use: 3.16(c), the initial supply, which SimultaneousArithmeticRealizationPartIV and PartV use. 8 clauses: theater → SimultaneousArithmeticRealization §2.9; house → §3.15(d); item → §3.12(b); shard, Pair(r), sites → §2.8; pile → SimultaneousArithmeticRealizationPartII §2.5(a); lift → SimultaneousArithmeticRealization §3.13(a); costume → 2.7(c); N, s → §2.7. The SimultaneousArithmeticRealization providers have no text in the repository (D01).
- Source locators checked against the text: 27 library files opened at commit 25d68c0 and about 45 declarations read beside the statements of the 15 sampled sections and the three headlines; 10 manuscript locators of 3.17 on printed pp. 191–193, 196–197, 260, 263, 267 and 268.
- Library declarations opened at the pins: `geometric_hahn_banach_compact_closed`, `geometric_hahn_banach_closed_point` (Analysis/LocallyConvex/Separation.lean); `IsClosed.mul_left_of_isCompact` (Topology/Algebra/Group/Pointwise.lean); `ZMod.valMinAbs_spec` (Data/ZMod/ValMinAbs.lean); `Real.add_one_le_exp`, `Real.log_le_sub_one_of_pos`; Tau Ceti `Matrix.exists_nonneg_mulVec_eq_iff` (Geometry/Convex/Cone/Farkas.lean). Neither pin declares a reel, a studio, a theater, a kit or an estate.
- Cross-roadmap citations resolved: the 133 *Needs:* items to seven suppliers (table); the 35 Dependencies items of ActivationOfProjectedProducts at its open head; ActivationOfProjectedProductsPartV §3.12 for the tray. I re-read at the current heads the clauses of SimultaneousArithmeticRealizationPartII §§2.3–2.5 and 3.7, ActivationOfProjectedProductsPartII §§1.1, 4.15 and 4.16, PressureLawsAndTaggedPacketsPartIII §§3.8 and 4.9 and PressureLawsAndTaggedPackets §2.4; for the other rows I checked that the section exists at the current head and still names each object the note lists.
- Automatic checks, rerun on this head. Dependency check: "depcheck: 134 roadmaps, 646 edges, 0 problem(s)", with no UPWARD, CYCLE or moved line. Section check: "sections: 0 finding(s)", reading six suppliers at their open heads. No change outside the folder.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with no message. The file declares nothing, so there was no `#check @name` to run and no one-tactic probe. Its docstring names the three headlines as not statable and the carriers each lacks; none of those carriers is at the pins.
- Filed text: 24 sections compared (the six opening fields, §§1–17 and the end goal); departures: none. This round I read §§4, 11, 15 and 16, the opening fields and the end goal beside the README; the other sections are unchanged since the previous comparison (the one sentence added since is in the Conventions). 0.18, 0.19, 2.20, 1.2(f), 2.11(d), 3.16(c), 1.1(a) for every horizon and 2.11(a) on any ι are additions; "Part I §n" follows that text to SimultaneousArithmeticRealization.
- Overlap check: read SimultaneousArithmeticRealizationPartII, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealizationPartIV, ActivationOfProjectedProducts and ActivationOfProjectedProductsPartV; the other two lists are empty; nothing shared. ActivationOfProjectedProducts leaves the realization of a live signal to this roadmap by name. SimultaneousArithmeticRealizationPartII §2.4(c) states only the flight case of 0.18(c), as the Scope records. A search of every open roadmap and main for the dye theorem, the cash-out script, multi-scale attachments, the credit floor and the initial supply finds statements only here. Metadata: math.NT, `core = true`.

Source independence: 16 passages compared with 2 sources (ten lines of 3.17 beside OAI26TSF pp. 191–197 and 263–268; six definitions and proof plans beside the library's files), none shared beyond titles and runs of at most six words; largest share OAI26lib, 112 of 142 locators; contents compared with the library's folders (DeskTheory, LEX, ANG, Mask, Gate/Tag) and with OAI26TSF §§8.3–9.5: independent, the order of the layers being forced (1.1 needs 0.18–0.19, 2.7 needs 1.4, 3.15 needs 2.11–2.12).

Research link: 1.3(b)(iv) and 1.4 are the height clause of Theorem 8.40(2) and the paragraph "Realization" (pp. 196–197) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups*. 2.11 and 3.16 are steps of its Theorem 9.27 (p. 260). Both enter that collection's formal proofs for Ш, ranks and zeros of elliptic L-functions. This rests on the README Summary and on OAI26TSF, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit. The three headlines are `Good.mint` (LEX/Cash.lean), `dye` (ANG/DyeTheorem.lean) and `initial` (ANG/Mask/Initial.lean) of openai/math at 25d68c0, all read. Field: number theory. No source author (OpenAI) matches the pull request's author.

## Not verifiable

- The sections of SimultaneousArithmeticRealization have no text in the repository, so the dial inequalities used in 2.11(c) and 3.13–3.15 (for example ε ≤ s^10, N ≤ n, n ≥ N^10000) were checked only against the hypothesis names of the library's lemmas.
- Outside the sample (2.5, 2.6, 2.7, 2.10, 3.13) I read the statements and Checks for consistency and recomputed their numbers, but did not open their library files this round.
- I did not open the licence file of openai/math.

## Source issues

- none

## For the human reviewers

- Sequencing: Layers 2–3 rest on SimultaneousArithmeticRealization (28 citations), which is not on main, not an open pull request and not in the merge order. No check holds this pull request for it. Whether it waits is yours to decide.
- Licence: the filed text records openai/math as Apache-2.0. The README restates the library's statements in prose and Suggested.lean declares nothing, so no code is reused.
