<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45162#issuecomment-8063758914 -->
Review (claude) of 66a97f3

Verdict: accepted

**Source independence:** 19 passages compared with 2 sources, none shared; largest share OAI26lib, the Locators lines of 19 of the 20 sections (OAI26TSF carries the ten items of 3.17 and the opening of Layer 1); contents compared with OAI26lib's folder layout: independent (Layer 0 draws on DeskTheory, Layer 1 on LEX with DeskTheory, Layer 2 on ANG with two Mask files, Gate/Tag/Preserve and W/Tag, Layer 3 on Mask and Gate/Tag; the order of the layers is forced by 1.4 → 2.7 and 2.6, 2.7, 2.11, 2.12 → 3.14, 3.15).

**Research link:** the three headline targets are steps of the manuscript's simultaneous arithmetic realization (OAI26TSF Theorem 9.27, with Theorem 8.40 and Section 9.5; OpenAI, 2026, unrefereed), which its formal assemblies use for finiteness of Tate–Shafarevich groups and for zeros and ranks of elliptic L-functions; rests on the README Summary and on OAI26TSF as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: the three headlines stand in the OpenAI collection's Lean files (LEX/Cash, ANG/DyeTheorem, ANG/Mask/Initial; unrefereed, read in the repository). Field: number theory. No source author matches the pull request's. Far above the pinned libraries.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: the one finding of the first round (the route of 2.10(g)) is repaired and agrees with the formal library, and the adversarial pass on every changed passage and on the fifteen sampled targets found nothing false. The Lean file elaborates with no message, both dependency checks are clean, and every citation of a supplier that has a text on main or in an open pull request resolves to a section that states what is used. There are two small corrections and one format note, none blocking; three suppliers still exist only as filings on the board, which is a matter for the maintainers (last section).

## Repairs of the first round, finding by finding

- **F01 (P2), repaired.** The route of 2.10(g) now reads: "Coordinate by coordinate, with w_i = w·e^(width i) … A constant coordinate takes y_i = z_i = 0 … A coordinate that is not constant takes a nonzero integer value, so w_i ≥ 1; the modulus q = ⌈w_i·η²⌉ then satisfies 2w_i < w_i·η² ≤ q ≤ w_i·η² + 1 ≤ w_i·η³ (as 1 ≤ w_i·η² and η ≥ 2)". This is the argument of the library's private lemma `one` (OAI26lib ANG/Spill/Dress.lean: the case split on a constant coordinate, then `1 ≤ w`, `q := ⌈w*H^2⌉₊`, `w*H^2 + 1 ≤ w*H^3`, and `2*w < w*H^2` for the congruence step), applied by `dress` with the side `w·e^(width i)`. On the refuting instances: w = 0.1, η = 2 gives a coordinate with |x| ≤ 0.1, hence 0, hence constant, first case; w = 0 likewise; w_i = 1, η = 2 gives q = 4 with 2 < 4 ≤ 4 ≤ 5 ≤ 8. The statement 2.10(g) is unchanged. The same pattern elsewhere: item 7 of 3.17 ("a modulus ⌈w·η²⌉ per split") compares with the manuscript and asserts no inequality; no other route uses the modulus.
- **C01, repaired.** `Suggested.lean` declares nothing; its docstring names the three headlines and what each lacks. The Summary lists three headline theorems, and the Conventions bullet "Formal statements" says that the credit floor "is a lemma on an arbitrary additive commutative monoid that names none of the roadmap's objects, not a headline; it is stated in this README only". 1.2(f) stands as a target. No backticked name of the roadmap's own remains in the README.
- **C02, partly repaired by events, see C01 below.** Not repairable inside the package at the time; one of the four suppliers has since gained a text in an open pull request.
- **C03, repaired.** PressureLawsAndTaggedPackets §1.6 is on the Needs lines of 1.3, 1.4, 2.9, 2.10, 2.11 and 3.15, in their Dependencies entries and in the contract ("§1.6 (reads, exact reads at a depth, tests, retiming and pull-back of tests)"). At that roadmap's open head the section "1.6 Reads, tests and recoverability" defines reads (exact and probe) at a depth, tests as finite multisets of reads, pull-back, retiming and shifts, which covers exact(d, f), X@d and r∗X. solid(X) is now defined in the Conventions ("each probe read (d, ℓ, g) replaced by exact(d, g)"), as the filing of ActivationOfProjectedProducts defines it.
- **C04, repaired.** 2.12(d): "…gives a clear (K, T, r, w) letter x ∘ sym_ζ under WAPI, for F Galois; and y … gives a flake y ∘ sym_ζ on K." OAI26lib ANG/Paint/Seat.lean: `Clear.seat [WAPI] [IsGalois ℚ E.K]`, `Flake.seat` with the traffic alone; `Haze.carry` (ANG/Paint/Wash.lean) has no hypothesis.
- **C05, repaired.** "stated in its planned Part V", "the planned SimultaneousArithmeticRealizationPartV", "the planned ActivationOfProjectedProductsPartIV"; the wallet bank and the inventory theorem are located at SimultaneousFeasibilityOfPricesPartII §§0.12(e) and 5.17(e), both of which exist at that roadmap's open head with those clauses (§0.12 opens "This section belongs in SimultaneousFeasibilityOfPrices, Layer 3"; §5.17(e) is "The inventory theorem").
- **N01, N02, repaired.** `Matrix.exists_nonneg_mulVec_eq_iff`; "a real locally convex topological vector space".
- **N03, repaired**, with one residue (N01 below).

## C01 — SimultaneousArithmeticRealizationPartII now has a text in an open pull request, so its sections can stand on the Needs lines

The Conventions bullet "Needs lines and Dependencies" (line 44) keeps the sections of four suppliers off the Needs lines and in the Dependencies paragraphs. For three of them (ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealization) nothing has changed: they are on neither main, an open roadmap pull request nor the merge order. SimultaneousArithmeticRealizationPartII is now an open roadmap pull request and stands in the merge order directly before this roadmap; at its head §2.3(a) (lifts and common shards), §2.4(c) (cold prices of products and flights), §2.5(a) (piles, with rate e(d_x)/E(r) and height ht(d_x)/Z(r)) and §3.7(c) (the return trip) exist and state what 3.13, 3.15, 3.16 and the Scope use. So the scheduling lines of 3.13, 3.15 and 3.16 understate what those sections need although the citation would now resolve.

The smallest change: add `SimultaneousArithmeticRealizationPartII §2.5` to the Needs line of 3.13, `SimultaneousArithmeticRealizationPartII §3.7` to that of 3.15 and `SimultaneousArithmeticRealizationPartII §§2.3 and 2.5` to that of 3.16, and name three roadmaps instead of four in the Conventions bullet. The entries of the other three move at the port once those roadmaps have a text, as the first round said.

## C02 — In the route of 3.15(c) the bound "#I·k ≤ M" names the dial's M, where the return trip asks #I·k ≤ Θ for the fourth argument of Ready

The paraphrase of the return trip (3.15, route, "Transfer", line 617) reads "under the activation inequality, Ready and #I·k ≤ M". In this README M is a parameter of the dial (Conventions, "Dials (with d, s, zmin, M, ε, …)"), so a reader checks the wrong inequality. SimultaneousArithmeticRealizationPartII §3.7 at its head has "Ready(A, k, a, b, Θ, claim) … and #I·k ≤ Θ", and here that argument is ε^(−100) (3.15(b): "Ready(Π, k, a₀, b₀, ε^(−100), claim) … #Lane·k ≤ ε^(−100)"), which is the bound the route in fact supplies. The filed text (§15, board issue 41549) has the same letter; this is a clarification of the route, and no statement changes. Write "#I·k ≤ Θ, Θ the fourth argument of Ready (here ε^(−100))".

## N01 — Item 2 of 3.17 gives pp. 196–197 for the paragraph "Realization", which ends on p. 196 (OAI26TSF lines 9769–9772; p. 197 begins at line 9778); the range belongs to the paragraph after it, which item 3 now names separately. "(p. 196)" in item 2 matches the page.

## Questions for the author

- none

## Verified sound

**Elaboration.** `lake env lean` on `packages/SimultaneousArithmeticRealizationPartIII/Suggested.lean`, run from the content checkout: exit 0, no message. The file has one import (`Mathlib.Basic.Real.Basic`, a module of the pinned Mathlib), one module docstring, an empty namespace, no declaration, no `sorry`, no `set_option`. There is no sorried theorem, so the one-tactic probe and the `#check` comparison have nothing to run on.

**Headline theorems** (from the Summary): the realization of a live signal (1.4(b)), the dye theorem (2.11(c), (d)) and the initial stock (3.16(b), (c)). None is statable at the pins: reels, traces, studios, worlds and theaters are carriers of roadmaps that are not on main, and a search of the open roadmaps and main for "scripted over", "multi-scale attachment", "dye property" and "hazy on" finds only SimultaneousArithmeticRealizationPartII, which uses the words in a route and declares no carrier. The module docstring names each headline and the missing carriers; its reasons hold. Nothing is padding, and nothing statable is absent.

**Library declarations opened at the pins** (file, declaration): Mathlib `Analysis/LocallyConvex/Separation.lean`, `geometric_hahn_banach_compact_closed` and `geometric_hahn_banach_closed_point`; `Topology/Algebra/Group/Pointwise.lean`, `IsClosed.mul_left_of_isCompact` (whose additive form is `IsClosed.add_left_of_isCompact`: t closed, s compact, s + t closed); `Data/ZMod/ValMinAbs.lean`, `ZMod.valMinAbs`, `ZMod.valMinAbs_spec`; `Analysis/Complex/Exponential.lean`, `Real.add_one_le_exp`; `Analysis/SpecialFunctions/Log/Basic.lean`, `Real.log_le_sub_one_of_pos`; Tau Ceti `Geometry/Convex/Cone/Farkas.lean`, `Matrix.exists_nonneg_mulVec_eq_iff`. All exist.

**Sources: the seeded sample.** Forty files of OAI26lib at commit 25d68c0 were fetched from the repository of the work's author and read at the Locators lines. The first round had not compared 1.1, 2.5 and 2.7 line by line; they were read in full now.

- 1.1: LX/Graft.lean (`drop`, `graft`, `Short`, `drop_graft`, `graft_nonneg`, `Short.light`, `horizon_graft`, `tendsto_graft`), LX/Multi.lean (`Multi` with n, cue, depth, out; `pre`, `emit` = pre rebased along out by −depth; `Booked` with its twelve clauses, among them `depth_smul` for every real r, `hom` for r ≥ 0, `held` at `S.core (m.depth s)`, `capture` for every clock a; `Booked.pre`, `Booked.emit`, `scripted`, `price`, `duet` with `send (m.depth s) Prod.snd + (m.script s).augment m.out T` less `m.depth s * z.e + (m.cue s).q`), LX/Glance.lean (`Multi.Booked.carries` under `[World.Rules S v.1]`). Agrees clause by clause.
- 2.5: ANG/Haze.lean (`HazeAt`: cells, horizontally bounded, the closure avoiding the cone), ANG/Paint/Cells.lean (`or_inside` with `0 ∉ F`, `0 ∈ U → b ≠ 0`, the three clauses split, outer, inner; `or_cone`; `tag_cut`, `tag_slab`, `slab_positive`, `slab_away`), ANG/Paint/Fresh.lean (`buffer`, which is the route of (c) with C − D closed by `add_left_of_isCompact`; `haze_walls`; `Crisp`; `Crisp.carry`; `Crisp.zero`; `crisp_fresh [WAPI]` with an estate), ANG/Paint/Wash.lean (`Haze.carry`, `Haze.sub`, `Haze.zero`, no hypothesis). Agrees.
- 2.7: ANG/Shade.lean (`Lit`, `Wash` with its two clauses, `Fits`, `Clear`, `Flake`, `stroke`), ANG/Paint/Wash.lean (`Lit.mono` from r to r′ ≥ r, `Lit.carry [WAPI] [IsGalois ℚ K]`, `Lit.wash [PrismAPI] [IsGalois ℚ K]`, `Wash.mono`, `Wash.carry` of the pair, `Wash.lit` from `Vanish` with no hypothesis, `Wash.add`, `tint_lit [WAPI]`), GT/Preserve.lean (`Costume`, `Costume.mono`, `Costume.carry [WAPI] [IsGalois ℚ K]` along `x.Carries id y z`, `Costume.fit`). Agrees, hypotheses included.
- 0.19: DT/Flight.lean (`promote = x.flight id 0`, `Stock.promote_e`, `Stock.promote_ext`, `Stock.promote_bound` with `send d id + shift d T` less `d * x.e` for d ≥ 0, `Stock.residual_price`, `Stock.residual_trivial`), DT/Support.lean (`upgrade = (x.attach T).promote`, `loss`, `Stock.upgrade_e`, `Stock.loss_nonneg`), DT/Estate.lean (`Estate.forward`). Agrees.
- 1.3: LX/Print.lean and LX/Issue.lean were fetched; the first round's comparison (its bullet for 1.3) carries the declarations, and its answer on n = m + 2 (`abbrev n := τ.rows.length + 2`) stands.
- 2.8: ANG/Shade.lean (`Grazes`), ANG/Paint/Trim.lean (`Shim`: δ ≤ 1, `i.a < (1-δ) * j.a`, `j.b < i.b`; `separate` with the three strict inequalities), ANG/Paint/Pmix.lean (`pmix` for a forward world, `shim_inside` under 0 ≤ δ ≤ 1/2, `Inky`, `pmix_inky`), ANG/Paint/Fresh.lean (`Inky.discard`, `Inky.wash`). Agrees.
- 2.9: ANG/Shade.lean (`Shade`, `Shaded`), ANG/Shaded.lean (`diff_holds [Finite A]`, `zero` at a good test, `Clear.shade [PrismAPI] [IsGalois ℚ E.K]` with fee 0 and fog 0). Agrees.
- 2.11: ANG/Spill/Dyed.lean (`dyed` under `[WAPI] [PrismAPI] [IsGalois ℚ E.K] [Nonempty ι]`, the side `w * (H^3)^(2 * card ι)`, the fee `2·card ι·(card A·(spillage L H·D/Z))`, 0 ≤ δ ≤ 1/2), ANG/Dye.lean (`Dye`, word for word the property of 2.11(b)), ANG/DyeTheorem.lean (`numbers` with H = ε⁻¹^100100, `dye`). Agrees, constants included.
- 2.12: ANG/Paint/Mint.lean (`mint_shaded'`: trims `r i` and sides `s i`, one fee, `τ.H X f - card I * fee ≤ rate d`, injective z, type, lit, fits), ANG/Paint/Seat.lean (`spot_carries`, `seat_carries`, `Clear.seat`, `Flake.seat`). Agrees.
- 2.20: W/Tag.lean (`Tag.subcell`: cells V ⊆ U, through `PrismAPI.fine v 0 1`). Agrees.
- 3.13: GT/Start.lean (`Starts`: `x.ht ≤ A.h + N⁻¹/4`, `A.e ≤ x.e + N⁻¹/4`, the costume at `(N^10/4, s^5/4)`; `Initial`), GT/Room.lean (`room`, `tagTrim`, `room_end` for b ≤ 1, `tagTrim_skip`, `room_skip`, `unpack`). Agrees.
- 3.14: MK/Pallet.lean (`Pallet`, `InStock`, `base_ge`, `recover_inj`, `lanes`, `width`), MK/Source.lean (`Source`, `CheapSource`, `axes`, `source [WAPI]` from a house). Agrees.
- 3.15: MK/Flight.lean (`Flight`, `a`, `b`, `claim`, `ready` with `eps⁻¹^100`, `small`, `grazes`, `gap`, `fee` with `3*(2*b*xCap)`), MK/Land.lean (`raw_lb`, `raw_ub`, `rate` using `A.e*s^10 + s^10 + s^5 + s^5 ≤ slack`, `land [WAPI] [PrismAPI]`). Agrees.
- 3.16: MK/Pool.lean (`Port`, `site`, `unit`, `total`, `Pool`, `cost_total`: `desk.ht ≤ A.h * Z w`, `rate_total`), MK/Initial.lean (`initial [WAPI] [PrismAPI]` from a house, through `pool h.estate.traffic` and `land`). Agrees.
- 3.17: OAI26TSF, the three passages the repair touched: "Realization" at line 9769 (p. 196, ending at line 9772); the paragraph after it from line 9773 onto p. 197; "Monotonicity for ordinary recipes" at line 9787 (p. 197). Items 3 and 4 now say what the page shows (N01 for item 2). The other items rest on the first round's check, which gives the line of each.

No locator was flagged by the author as unverified.

**Adversarial pass** (the changed passages, the three sections reviewed in full now, and the headlines; the rows of the first round with computed values stand for the rest).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.10(g), route, constant coordinate | w = 0; w = 0.1, η = 2 | every integer value with \|x\| ≤ 0.1 is 0; y = z = 0; H(x_i) = 0 ≤ spillage(Λ, 2) = (2Λ + 8)/2 | true | none |
| 2.10(g), route, modulus | w_i = 1, η = 2; w_i = 1.5, η = 2.5; w_i = 1, η = 2 exactly at the edge | q = 4: 2 < 4 ≤ 4 ≤ 5 ≤ 8; q = ⌈9.375⌉ = 10: 3 < 9.375 ≤ 10 ≤ 10.375 ≤ 23.4375; in general w_i·η³ − w_i·η² − 1 = w_i·η²(η − 1) − 1 ≥ 4·1 − 1 = 3 | true | none |
| 2.10(g), fit and fee | q ≤ w_i·η³ ≤ e^Λ | 0 ≤ minus < q ≤ w_i·η³; \|x_i\| ≤ w_i = w_i·η²/η² ≤ q/η²; spillage(log q, η) ≤ spillage(Λ, η), spillage increasing in its first argument | true | none |
| 2.12(d) | F not Galois, traffic only | the flake clause uses `Haze.carry`, no hypothesis; the clear clause uses `Lit.carry [WAPI] [IsGalois]` | scoping right | none |
| solid(X), Conventions | X = exact(d, g); X = the probe read (d, ℓ, g) | exact(d, g); exact(d, g) | as the supplier's filing | none |
| 1.1(a), every horizon | n = 0; n = 1; atTop | n = 0: "eventually σ, eventually κ, P(κ)" is "eventually P" for a proper filter; n = 1: P = {κ(1) ≥ κ(0)²}, P(graft_1(σ, κ)) is κ(0) ≥ σ(0)², eventual in κ since h ≤ atTop; for atTop the right side holds and P ∉ atTop | true for tick-invariant h; atTop excluded, as the Check says | none |
| 1.1(b), depth | r < 0 | the library asks depth(r·κ) = r·depth(κ) for all real r, the cue's homogeneity for r ≥ 0 only; the README says the same of each | agrees | none |
| 2.5(c), route | U ⊆ {q₁ < β}, t ≤ 1 | if mom(q) + p ∈ cone(K) its ∗-coordinate is q₁ + t ≤ β + 1, so it lies in C and p ∈ C − D, excluded; r(mom q + p) < b + r(p) < 0 on the inner piece | route sound | none |
| 2.5, Check on constants | a positive cell; a cell whose closure avoids the cone | neither contains 0 (0 ∈ cone(K)); unit law of PressureLawsAndTaggedPackets §1.3: e_(F,U)(1) = 0 when 0 ∉ U | Check true | none |
| 2.7(d), washed by a vanishing fog | fog = 0 | Vanish asks proj(l ∘ fog) = 0 on positive cells; l ∘ 0 is constant, and constants project to 0 there (row above); outer pieces carry the tag of x, inner pieces that of x + 0 | lit | none |
| 2.7, Check on trims | band (1, 2), j = (1.1, 1.9), trims 0 and log 1.2 | 1·e^0 = 1 < 1.1; 1·1.2 = 1.2 > 1.1 | lit at trim 0 gives lit at log 1.2, not conversely, as `Lit.mono` | none |
| 2.6(d), the fee bound as now written | u = 0.1, 1, 10 | fee = (1 − u/√(u² + 1))/2 = 0.450248, 0.146447, 0.002475; 1/(4u) = 2.5, 0.25, 0.025; 2√(u² + 1)(√(u² + 1) + u) ≥ 2(u² + 1) ≥ 4u | true | none |
| 2.11(c), headline 2 | d = 10^6, η = ε^(−100100), Λ = 2/ε | 2#Axis = 2000012 ≤ 3d; 3d·300300 = 900900·d ≤ 10⁶·d; (4/ε + 8)·ε^100100 ≤ ε^100098; times ε^(−2): ε^100096 ≤ ε^100000; 1/ε + N/2 ≤ 3/(2ε) ≤ 2/ε | holds; matches `numbers` | none |
| 2.11(d), headline 2 without hypotheses | WAPI, PrismAPI | PressureLawsAndTaggedPacketsPartIII §3.8: "PrismAPI holds"; §4.9(d): "WAPI holds" | composition sound | none |
| 1.4(b), headline 1 | f constant; f a root symbol | H = 0, range a point, height 0 by 1.2(b); H = e(r), the root's station has rate e(r) | consistent | none |
| 3.13(b) | i = 2N − 1, b = 1; rows i < j | room ≤ N^10/4 + 2N·N^8 + 1 < N^10; room(b, j) − room(b, i) ≥ N^8 ≥ N^6 + 16·log(1/ε), so e^(room_i − room_j + N^6) ≤ ε^16 ≤ e^(ε^16) − 1 | true | none |
| 3.15(b) | k ≤ s^(−2), s ≤ 1/8 | g = 4s^20·ε^6·k ≤ 4s^18·ε^6 ≤ s^10; factor g + (1 − g)s^10 + 6b₀ ≤ 8s^10 ≤ s^9; s^9·s^(−3) = s^6 ≤ s^5 | true; `fee` has 3·(2b·xCap) | none |
| 3.15(c), the return trip as quoted | SimultaneousArithmeticRealizationPartII §3.7(c) at its head | H_τ(U; f) ≤ H_(τ+{root w})(U + w@0; output(f, w)) + (xCap − val) + 6b·xCap, val = (1 − (b − a)·2k)·#R·#I·k·claim·D/Z; here D = Z = 1 | same inequality; the side condition is #I·k ≤ Θ | C02 |
| 3.16(a), (c), headline 3 | one colour, one slot, #𝔇 = 1 | Σ_p unit = (n/ρ)·#r·2N·ω(c) = n·#r·2N·W = E(r); Σ ht ≤ A.h·n·E(w) = A.h·Z(w), so the pile's height is ≤ A.h | true | none |

**Duplication audit.** By object, over main and the open roadmap pull requests: scripts, plays, extensions, promotion and upgrades of reels are not stated in PressureLawsAndTaggedPacketsPartIV (its §2.2 has reels, the horizon with tick, residuals, flights, traffic; no script or extension), and the passage of a tag to subcells is not in PressureLawsAndTaggedPacketsPartIII §4.9. SimultaneousArithmeticRealizationPartII §2.4(c) states the flight case of the cold bound of 0.18(c), as Scope and ownership says; its route cites the library for the general bound and declares nothing more. SimultaneousArithmeticRealizationPartIV cites costumes as this roadmap's §2.7(c) and owns none of this roadmap's objects. Nothing the README states is in Mathlib or the pinned Tau Ceti; the classical facts are cited by name. No open pull request changes this roadmap, drops an id it cites, or adds an id it adds.

Overlap check: read SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIV, ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPricesPartIII; nothing shared (the flight case of 0.18(c) is SimultaneousArithmeticRealizationPartII §2.4(c)'s, the general bound this roadmap's, and the README says so).

**Supplier additions.** The three records of `additions.json` name this roadmap as supplier (0.18, 0.19, 2.20), with no unit file, since their homes are roadmaps still in pull requests; the opening of Layer 0 and of 2.20 say where each belongs (PressureLawsAndTaggedPacketsPartIV Layer 2, "kits, estates and the pressure laws"; PressureLawsAndTaggedPacketsPartIII Layer 4, "branch kernels, the tag rule and layer structures"), and both layers exist under those headings at the open heads. No gap token and no "must provide" line.

**Supplier-order audit.** Dependency check:

    depcheck: 131 roadmaps, 620 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against ad31ef464125 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

The Needs citations of the sections the repair changed, resolved now at the suppliers' open heads:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | clocks, tick and horizons, reels, stocks, liquid prices, read at its head |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.1 | yes | yes | "Sites, steps and mixes" |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | "Configurations" |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes | reads, exact reads at a depth, tests, pull-back, retiming, shift |
| 1.4 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as above |
| 1.4 | PressureLawsAndTaggedPackets §1.9 | yes | yes | "Setups, desks and tags" |
| 1.4 | PressureLawsAndTaggedPackets §2.1 | yes | yes | "The world rules" |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | "Consequences of the flow laws" |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | "The four classes for the setup of a kit with an estate" |
| 2.6 | ConvexAnalysisAndDuality §1.4 | yes | yes | on main, "Linear alternatives": Farkas' lemma for a real matrix A and vector b (A·x = b, x ≥ 0 solvable exactly when no y has Aᵀ·y ≥ 0 and b·y < 0), the form 2.6(a) applies in a basis of Mom |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | exact tests |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | as above |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | "Slope sectors and their mass" |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes | exact(1, ·), exact(t, ·) in (d) |
| 2.10 | PressureLawsAndTaggedPackets §2.1 | yes | yes | as above |
| 2.11 | PressureLawsAndTaggedPackets §1.6 | yes | yes | the exact test X of the dye property |
| 2.11 | PressureLawsAndTaggedPackets §2.1 | yes | yes | as above |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | estates |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | "Witt prisms", the clause fine |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | "PrismAPI holds" |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (a) for K Galois; (d) "WAPI holds" |
| 2.12 | PressureLawsAndTaggedPackets §1.9 | yes | yes | as above |
| 2.12 | PressureLawsAndTaggedPackets §2.1 | yes | yes | as above |
| 2.12 | PressureLawsAndTaggedPackets §2.3 | yes | yes | "Grading" |
| 2.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 2.12 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | as above |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 3.15 | PressureLawsAndTaggedPackets §1.6 | yes | yes | exact(0, χ) + exact(0, φ) |

ConvexAnalysisAndDuality §1.4 ("Linear alternatives") is on main and names `Matrix.exists_nonneg_mulVec_eq_iff`. For the Needs lines the repair did not touch, the first round's table stands; I re-opened each cited heading at the open heads (PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4, 1.5, 1.9, 2.1, 2.3, 2.4; Part II §§1.1–1.3; Part III §§3.7, 3.8, 4.9; Part IV §§1.1, 2.2, 2.3, 5.10, 5.11) and all are there.

**Completeness.** Twenty sections, each with a Needs line, a Locators line (3.17 excepted, which compares) and a status; four layers, each ending with Examples and Dependencies. The organisation is the roadmap's own: 2.7 needs 1.4, 3.14 needs 2.6 and 2.7, 3.15 needs 2.11 and 2.12, so the order of the layers is forced. `metadata.toml` has `topic = "math.NT"` and `core = true`. No pull-request number, date, round label or machine path in the README, the Lean file or the manifest; the manifest records both cited works.

**Downstream use.**

- Downstream use: the initial supply for the realization theorem (3.16(b), (c)), 6 clauses: a theater with its Galois field → SimultaneousArithmeticRealization §2.9; an item → SimultaneousArithmeticRealization §3.12(b); a house → SimultaneousArithmeticRealization §3.15(d); WAPI and PrismAPI → PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9(d); "starts A" → 3.13(a), 2.7(c), SimultaneousArithmeticRealization §3.13(a); a pile on Pair(r) → SimultaneousArithmeticRealizationPartII §2.5(a).
- Downstream use: realization of a live signal, as SimultaneousArithmeticRealizationPartIV uses it (1.4(a), (b), (d)), 7 clauses: foot → ActivationOfProjectedProducts §3.7; live → ActivationOfProjectedProducts §3.8; "eventually along charts" → ActivationOfProjectedProducts §1.2; station and rate → PressureLawsAndTaggedPacketsPartIV §2.2, ActivationOfProjectedProducts §1.2(a); H_τ(X, f) → ActivationOfProjectedProducts §4.11; tariffs, test values, rosters → Conventions, PressureLawsAndTaggedPackets §1.6, ActivationOfProjectedProducts §§3.7, 5.13; savings and root heights → ActivationOfProjectedProducts §§3.6, 1.2.
- Downstream use: the dye property (2.11(b)–(d)), 7 clauses: dial and Axis(d) → SimultaneousArithmeticRealization §2.7; studio → ActivationOfProjectedProductsPartII §2.6; estate → PressureLawsAndTaggedPacketsPartIV §2.2; clear letter and flake → 2.7(b); grazing → 2.8; rectangle → PressureLawsAndTaggedPacketsPartIV §5.10; shaded → 2.9, with proj_J of ActivationOfProjectedProductsPartII §3.12.

No clause is without a provider. None is statable in Lean, for the reason the docstring gives, so no trial statement was written.

**Copyright and independence.** The README was set beside the library at sixteen definitions and statements read this round (`Multi`, `Booked`, `HazeAt`, `Crisp`, `Lit`, `Wash`, `Clear`, `Flake`, `Shade`, `Costume`, `Dye`, `Starts`, `Pallet`, `CheapSource`, `Flight`, `Pool`) and beside three manuscript passages (3.17, items 2–4). The README renders Lean structures as prose of its own and takes over none of the library's docstrings (those are a line each: "Weak sector confinement", "Stronger fit with lighting"). The longest run shared with the manuscript is 6 words, in item 2 of 3.17 (OAI26TSF line 9770), which the vocabulary forces. No table, figure or list is taken over.

Source independence: 19 passages compared with 2 sources, none shared; largest share OAI26lib, the Locators lines of 19 of the 20 sections (OAI26TSF carries the ten items of 3.17 and the opening of Layer 1); contents compared with OAI26lib's folder layout: independent (Layer 0 draws on DeskTheory, Layer 1 on LEX with DeskTheory, Layer 2 on ANG with two Mask files, Gate/Tag/Preserve and W/Tag, Layer 3 on Mask and Gate/Tag; the order of the layers is forced by 1.4 → 2.7 and 2.6, 2.7, 2.11, 2.12 → 3.14, 3.15).

Research link: the three headline targets are steps of the manuscript's simultaneous arithmetic realization (OAI26TSF Theorem 9.27, with Theorem 8.40 and Section 9.5; OpenAI, 2026, unrefereed), which its formal assemblies use for finiteness of Tate–Shafarevich groups and for zeros and ranks of elliptic L-functions; rests on the README Summary and on OAI26TSF as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: the three headlines stand in the OpenAI collection's Lean files (LEX/Cash, ANG/DyeTheorem, ANG/Mask/Initial; unrefereed, read in the repository). Field: number theory. No source author matches the pull request's. Far above the pinned libraries.

Filed text: 24 sections compared (the six opening paragraphs, §§1–17 and the end goal, board issue 41549); departures: none. The route of §10(g) is carried as corrected: F01 (first round), checked against that finding and against the library above; the scoping of §12(d) is as filed; the generality of 1.1(a) (every horizon) and the clauses 1.2(f), 2.11(d) and 3.16(c) are additions beside the filed statements, each of which stays.

## Not verifiable

- ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousArithmeticRealization have no text on main or in an open roadmap pull request, and the board checkout I had holds only their filings, not their designs. Their cited sections (the 76 section-and-clause citations in the Dependencies paragraphs and at the claims) were therefore not re-read this round; the first round read them in the designs then under review. I checked one definition (solid) against the filing of ActivationOfProjectedProducts.
- The library was read as text, not built: "proved in the collection's Lean development" was checked as "a declaration with a proof term stands at the named file", for the files opened.
- The files behind 1.2, 1.4, 2.6 and 2.10(a)–(f) (LX/Blank, LX/Mirror, LX/Cash, LX/Cast, LX/Refine, MK/Wall, MK/Broad, ANG/Spill/Cut, Recede, Peel, ANG/Raw/Short) were not re-opened this round; they are outside the sample and untouched by the repair, and the first round's bullets and table rows for them carry declarations and computed values.

Automatic checks set aside as false positives: none. The three citations reported as found nowhere (ActivationOfProjectedProducts §4.11, ActivationOfProjectedProductsPartII §4.15, SimultaneousArithmeticRealization §3.15) are real leads: those roadmaps are on the board only.

## Source issues

- none

## For the human reviewers

- Sequencing: ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousArithmeticRealization are on neither main, an open roadmap pull request nor the merge order; this package cites their sections throughout (README Dependencies paragraphs). Whether it waits for them is yours to decide.
- Licence: the sources' repository (openai/math) carries the Apache-2.0 text with an unfilled copyright line (`sources.toml`, `version_note`); the Lean file now declares nothing, so no declaration is adapted from it.
- Sources: both are machine-written and unrefereed (`sources.toml`, `venue`); the manifest certifies the hash of one library file (LEX/Coin.lean) while the README cites about sixty files of the same commit.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "66a97f32a1b232bf68f84d635e3acf68fe2b1aaa", "job": "REV-PKG-SimultaneousArithmeticRealizationPartIII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
