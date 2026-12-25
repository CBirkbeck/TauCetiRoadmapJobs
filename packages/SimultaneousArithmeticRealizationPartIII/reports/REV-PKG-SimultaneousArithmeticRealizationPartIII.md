<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45162#issuecomment-8061739395 -->
Review (claude) of ddbf61d

Verdict: needs_changes

**Source independence:** 24 passages compared with 2 sources, none shared; largest share OAI26lib, 111 of about 125 locators (file citations); contents compared with OAI26lib's folder layout and with the contents of OAI26TSF: independent (Layer 0 draws on DeskTheory, Layer 1 on LEX and DeskTheory, Layer 2 on ANG with two Mask files, Gate/Tag/Preserve, DeskTheory and W/Tag, Layer 3 on Mask and Gate/Tag; no layer is one folder, and the order of the layers is forced by 1.4 → 2.7, 2.12 and 2.6, 2.11, 2.12 → 3.14, 3.15).

**Research link:** the three headline targets are steps of the manuscript's simultaneous arithmetic realization (OAI26TSF Theorem 9.27, with Theorem 8.40 and Section 9.5; OpenAI, 2026, unrefereed), which its formal assemblies use for finiteness of Tate–Shafarevich groups and for zeros and ranks of elliptic L-functions; rests on the README Summary and on OAI26TSF as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: the three headlines stand in the OpenAI collection's Lean files (LEX/Cash, ANG/DyeTheorem, ANG/Mask/Initial; unrefereed, read in the repository). Field: number theory. No source author matches the pull request's. Far above the pinned libraries.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 2.10(g) asserts `⌈w·η²⌉ ≤ w·η³` under the hypotheses w ≥ 0 and η ≥ 2, which fails for small w

   An implementer who follows the route of dressing "per coordinate, with the modulus ⌈w·η²⌉ ≤ w·η³" (the route of 2.10, bullet (g), line 456) is told to take a modulus that need not satisfy the stated bound, and that is 0 when w = 0, where 2.10 asks m ≥ 1. At w = 0.1 and η = 2: w·η² = 0.4, so the modulus is ⌈0.4⌉ = 1, while w·η³ = 0.8. At w = 0 the modulus is 0. The statement 2.10(g) itself is true at these values (an integer letter with |x| ≤ 0.1 is 0, and y = z = 0 serves); only the route sentence is false. The formal library does not argue this way: in OAI26lib ANG/Spill/Dress.lean, the private lemma `one` first treats a constant coordinate (it takes y = z = 0, and the difference x has entropy 0 at the foot), and only for a non-constant coordinate, where |x| ≤ w forces w ≥ 1, takes q = ⌈w·η²⌉ and proves q ≤ w·η² + 1 ≤ w·η³ from 1 ≤ w·η² and η ≥ 2; it also needs 2w < w·η² ≤ q for 2.10(a). The filed text has the same sentence in the route of its §10 (board issue 41549), so this is a correction of the filed route, not a departure from it.

   The smallest change, in the route of (g): "Per coordinate. A constant coordinate takes y = z = 0, the difference being constant, of entropy 0 (ActivationOfProjectedProducts §4.11(c)). A non-constant integer coordinate with |x| ≤ w has w ≥ 1; then the modulus q = ⌈w·η²⌉ satisfies 2w < w·η² ≤ q ≤ w·η² + 1 ≤ w·η³, and (e) and (b) apply; …". Tested on the refuting instance: at w = 0.1 the coordinate is 0, hence constant, and falls under the first case; at w = 1, η = 2 the modulus is 4 ≤ 8 and 2 < 4. Item 7 of 3.17 ("a modulus ⌈w·η²⌉ per split") is then read with the same case distinction and needs no change.

**Summary.** The package is close to acceptable: the fifteen sampled targets agree, clause by clause, with the formal library at the cited files, the manuscript locators of 3.17 are right, the Lean file elaborates with `sorry` as its only warning, and every cross-roadmap citation resolves to a section that states what is used. One finding blocks: a route sentence of 2.10(g) asserts an inequality that is false for small sides. There are five small corrections and three format notes, none blocking; the most important concerns three suppliers that exist only as designs under review on the board.

## C01 — The credit floor is a lemma on an arbitrary monoid and two real functions, not a headline of this roadmap

The Summary lists the credit floor as the fourth headline theorem, and it is the one declaration of `Suggested.lean`. Its statement mentions none of the roadmap's objects (no reel, trace, letter or theater): it is the abstract step behind 1.2(b), a ten-line induction, and the library's `Credit.floor` (OAI26lib LX/Blank.lean) with the bundled hypothesis reduced to the two clauses its proof reads. I proved the Lean statement as written (induction `n * r + μ z ≤ B (n • x + z)`, then tightness), so it is true; `simp`, `simp_all`, `aesop`, `linarith` with three instances, and `exact?` do not close it, so it is not one-tactic padding. But an acceptance test whose only statement is about free variables tests nothing of what the roadmap builds. Would you either drop it from the list of headline theorems and from `Suggested.lean` (the file then states nothing, its docstring saying why, and 1.2(f) stays a README target), or keep it and say in the Summary that it is an auxiliary lemma stated because it alone is statable at the pins? The first is the house form.

## C02 — The Needs lines leave out every section of four suppliers, so the scheduling lines understate what a section needs

The Conventions bullet "Needs lines and Dependencies" (line 45) says that the sections of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII are listed in the Dependencies paragraphs only. So, for example, the Needs line of 2.9 reads "§2.7" (line 422) while its statement uses ActivationOfProjectedProducts §§3.8 and 4.11 and ActivationOfProjectedProductsPartII §§2.6, 2.8 and 3.12, and 3.13 and 3.15 name none of the theater or activation sections they stand on. The text is honest about it and the Dependencies paragraphs are complete: for each of the twenty sections, every family section named in its body is in its entry of the layer's paragraph (the one exception, ActivationOfProjectedProductsPartII §1.3 in 2.6, is marked as used by a Check only). The reason is a fact about the suppliers, not about this text: the first three of these roadmaps are on neither main, an open roadmap pull request nor the merge order; on the board each has a filed target and designs under review. When they have a text on main or in an open pull request, the port should move each Dependencies entry onto its section's Needs line, in the signed form the paragraphs already use, and delete the Conventions bullet. Until then this cannot be repaired inside the package; it is with the maintainers (last section).

## C03 — Tests are taken from PressureLawsAndTaggedPackets §1.6, which no Needs line, Dependencies entry or supplier contract names

The Conventions (line 48) take tests, exact(d, f), X@d, r∗X and solid(X) from PressureLawsAndTaggedPackets §1.6, and 1.3, 1.4, 2.9 and 2.10 state their clauses with them. The section exists at that roadmap's open head ("1.6 Reads, tests and recoverability") and defines exact reads at a depth, but the entry "From TauCetiRoadmap.PressureLawsAndTaggedPackets" lists §§1.1, 1.3, 1.4, 1.5, 1.9, 2.1, 2.3 and 2.4 only, and the Needs lines of 1.3, 1.4, 2.9 and 2.10 do not cite it. Add §1.6 to that contract and to those four Needs lines and their Dependencies entries.

## C04 — In 2.12(d) the hypotheses "Under WAPI, for F Galois" now read as covering the flake clause, which needs neither

The sentence (line 505) opens "Under WAPI, for F Galois, a letter x … gives a clear (K, T, r, w) letter x ∘ sym_ζ; and y with Type_d(K, y), hazy on K at d, with |y| ≤ 1 gives a flake y ∘ sym_ζ on K." The filed text (§12(d), board issue 41549) attaches "(under WAPI, K Galois)" to the clear letter alone, and the library agrees: `Clear.seat` carries `[WAPI] [IsGalois ℚ E.K]`, `Flake.seat` only the traffic of the kit (OAI26lib ANG/Paint/Seat.lean). Haze passes along carrying without the tag rule (2.5(b)). A reader of the present sentence would assume the Galois hypothesis for flakes of seats, which Part V uses (Downstream consumers). Put the two hypotheses back after the first clause: "…gives a clear (K, T, r, w) letter x ∘ sym_ζ under WAPI, for F Galois; and y … gives a flake y ∘ sym_ζ on K."

## C05 — Three roadmaps named as owners have no text yet

The Summary says the realization theorem is "stated in its Part V (SimultaneousArithmeticRealizationPartV)", and Scope and ownership leaves absorption and the realization theorem to that roadmap, the wallet bank and the inventory theorem to SimultaneousFeasibilityOfPrices, and the bank arena to ActivationOfProjectedProductsPartIV. Each of the three has a filed target on the board and no design or roadmap text; none is on main, in an open roadmap pull request or in the merge order. The end goal and its chain are the filed text's, so they stay; say "planned" where the present tense claims a statement ("to be stated in its Part V", "left to the planned roadmaps …"), so that a reader does not look for sections that are not there.

## N01 — `exists_nonneg_mulVec_eq_iff` in the contract "From TauCetiRoadmap.ConvexAnalysisAndDuality" lacks its namespace; the Tau Ceti entry above it writes `Matrix.exists_nonneg_mulVec_eq_iff`, which is the name at the pin.

## N02 — The contract for `geometric_hahn_banach_compact_closed` says "a real topological vector space"; the declaration asks a locally convex one (`[LocallyConvexSpace ℝ E]`). Mom is finite-dimensional, so the use in 2.8(b) is unaffected.

## N03 — Items 3 and 4 of 3.17 say "the same paragraph" and "its monotonicity" for two passages that follow the paragraph "Realization" as paragraphs of their own (the foot of p. 196 and p. 197). "The paragraphs after it" would match the page.

## Questions for the author

- 1.3 takes n = m + 2 for the cash-out script. The library writes `n := τ.n` (LX/Print.lean, `block`), and I did not open the file that defines `Trace.n`; ActivationOfProjectedProducts §3.6 (far(τ) = fast(m + 2), linearity in the first m + 2 coordinates) supports m + 2. Is `τ.n` defined as the number of rows plus 2?
- 2.11(a) carries WAPI among its hypotheses; the library's `dyed` shows only an estate, PrismAPI and the Galois field in the lines I read (its section variables are above the part I compared). Is WAPI there only because an estate is defined under it?

## Verified sound

**Elaboration.** `lake env lean` on `packages/SimultaneousArithmeticRealizationPartIII/Suggested.lean`, run from the content checkout: one message, `Suggested.lean:56:8: warning: declaration uses 'sorry'`. No `set_option`, no sorry'd data, one declaration, one Mathlib import and no roadmap or foreign import. `#check @credit_floor` gives `∀ {R : Type u_1} [AddCommMonoid R] (μ B : R → ℝ), (∀ z, μ z ≤ B z) → (∀ x ε, 0 < ε → ∃ n, 0 < n ∧ ∃ y, B (n • x + y) < ↑n * (μ x + ε) + μ y) → ∀ x r, (∀ z, r + B z ≤ B (x + z)) → r ≤ μ x`: every binder is in the signature, and it is the statement of 1.2(f).

**Headline theorems** (from the Summary): the realization of a live signal (1.4(b)), the dye theorem (2.11(c), (d)), the initial stock (3.16(b), (c)) and the credit floor (1.2(f)). The first three are named in the module docstring as not statable, with the missing carriers; I confirmed that the pinned Tau Ceti and Mathlib have no reel, trace, studio or theater of this kind and that none of the supplier roadmaps is on main, so the docstring's reasons hold. The fourth is stated (C01).

**One-tactic probe** on the one sorried theorem: `simp`, `simp_all`, `aesop` and `linarith [hle x, hr 0, hr x]` fail; `exact?` finds only my own scratch proof. Not padding in that sense (C01 is about its being a headline).

**Library declarations opened at the pins** (file, declaration): Mathlib `Analysis/LocallyConvex/Separation.lean`, `geometric_hahn_banach_compact_closed` and `geometric_hahn_banach_closed_point`; `Topology/Algebra/Group/Pointwise.lean`, `IsClosed.add_left_of_isCompact` (additive form of `IsClosed.mul_left_of_isCompact`: `IsClosed t → IsCompact s → IsClosed (s + t)`); `Data/ZMod/ValMinAbs.lean`, `ZMod.valMinAbs`, `ZMod.valMinAbs_spec` (`x.valMinAbs = y ↔ x = ↑y ∧ y * 2 ∈ Set.Ioc (-↑n) ↑n`); `ZMod.val`; `Real.add_one_le_exp`; `Real.log_le_sub_one_of_pos`; `Nat.ceil`, `Nat.floor`; Tau Ceti `Geometry/Convex/Cone/Farkas.lean`, `Matrix.exists_nonneg_mulVec_eq_iff` (`(∃ x, 0 ≤ x ∧ A.mulVec x = b) ↔ ¬∃ y, 0 ≤ Aᵀ.mulVec y ∧ b ⬝ᵥ y < 0`). All exist with the statements the README gives. Backticked names of the roadmap's own: `credit_floor` only, declared.

**Sources: the seeded sample.** For each target I opened the library files its Locators line names (some sixty files of OAI26lib at commit 25d68c0, fetched from the repository of the work's author) and compared definitions and statements with the README, hypothesis by hypothesis.

- 0.19: DT/Attach.lean (`install`, `tariff`, `attach`, `Stock.attach`), DT/Rebase.lean (`rebase`, `Stock.rebase`: onto, light, ported, additive, homogeneous for all real r, which additivity and r ≥ 0 give), DT/Edge.lean (`residual`, `flight` = residual with T attached, rebased by `-s.rest.now`), DT/Flight.lean (`attach_scripted`, `Stock.flight`, `flight_scripted`, `Stock.flight_ext`, `Stock.residual_price`, `promote`, `Stock.promote_e`, `promote_bound`: `price v T ≤ price v (send d id + shift d T) - d * e`, `residual_trivial`), DT/Support.lean (`upgrade` = promotion of the attachment, `loss`, `loss_nonneg`, `upgrade_e`, `upgrade_cap`), DT/Traffic.lean (`inlet_left`, `inlet_pi`, with nonempty spaces), DT/Estate.lean (`forward`). "Ported" is `∀ s ≥ 0, (shot s).cfg.Holds 0 port` (DT/Roll.lean), as the rebasing clause of (a) says. Agrees. 0.18, on which it rests, was compared too (DT/Extension.lean: `Script`, `Play`, `OpenScript`, `Scripted`, `Extension`, `augment`, `OpenScript.price`, `le_duet`, `Scripted.budget`, `cold`, `extension`).
- 1.2: LX/Blank.lean (`Credit.floor`, whose proof reads `h.le` and `h.tight` only, as the README says; `Roll.budget_void`, `Ready.ht_void` with a one-point alphabet, `screen`, `blank`, `Stock.blank`, `Echo` with its five clauses, `Iso.echo`, `price_screen`), LX/Mirror.lean (`mirror c d = d.reel.screen (c.read ∘ d.emb)`, `echo` for c ⊆ d, `ht` for a sound chart within s, `rate_eq`), DT/Credit.lean (`Admissible`, `Credit`). Agrees.
- 1.3: LX/Print.lean (`back`, `block`, `Mount` with its eight clauses, `Good.mount`, `book`), LX/Issue.lean (`basis_cold` with equality, `bound`, `rate`, `price`, `height` over any finite set of places with weight `wt E.K`), LX/Pairing.lean (`joint`, `coin`). Agrees.
- 1.4: LX/Coin.lean (`tariff`, `Coin` with fields frame, live, rate, bound, joint, height; `Chart.Colors`; OAI26lib lines 25–58), LX/Cash.lean (`Good.mint`, `mint_range`, `H_wrap`, `H_le`, `Q_le`, `H_roster`, `H_ctx`, `H_seat`), LX/Cast.lean (`mint_cast`, with an estate), LX/Tint.lean (`Casts`, `Tints`), LX/Refine.lean (`value_pair` for every station, `Coin.post`, `Colors.post`). Agrees.
- 2.6: MK/Wall.lean (`hue_walls` with the inclusion as hypothesis, `rims`, `castwalls`), MK/Broad.lean (`tilt_ok`: fee ≤ u⁻¹; `broaden`: `2 * card ι * u⁻¹ * log (card α)`), DT/Flank.lean, DT/Lift.lean. Agrees.
- 2.8: ANG/Shade.lean (`Grazes`), ANG/Grazes.lean, ANG/Paint/Trim.lean (`Shim`, `separate`, `trim_signal`), ANG/Paint/Pmix.lean (`pmix`, `shim_inside` with 0 ≤ δ ≤ 1/2, `Inky`, `pmix_inky`), ANG/Paint/Fresh.lean (`Inky.discard`, `Inky.wash`). Agrees.
- 2.9: ANG/Shade.lean (`Shade`, `Shaded`), ANG/Shaded.lean (`mono`, `zero`, `neg`, `add`, `finsum`, `diff_holds`, `Clear.shade` under `[PrismAPI] [IsGalois ℚ E.K]`). Agrees.
- 2.10: ANG/Spill/Cut.lean (`fits.mod_eq`, `fits.rangeLog`, `minus`, `plus`, `spill`, `spill_mod`, `spill_fee`), ANG/Raw/Short.lean (`Tilt`, `spillage`, `short`), ANG/Spill/Recede.lean (`recede`, `recede_key`), ANG/Spill/Peel.lean (`Peel`, `peel_path`: 0 < n ≤ 2·card ι, `Split.out`), ANG/Spill/Dress.lean (`dress`). The statements agree; the route of (g) does not (R01).
- 2.11: ANG/Spill/Dyed.lean (`dyed`), ANG/Dye.lean (`Dye`), ANG/DyeTheorem.lean (`numbers`, `dye` under `[WAPI] [PrismAPI] [IsGalois ℚ E.K]`). Agrees, constants included.
- 2.12: ANG/Inherit.lean (`Hue.lower`, `Typed.tint`, `Hue.flight`, `residual`, `image`, `upgrade`, `imageSt`, `colored_block`), ANG/Paint/Coin.lean (`pay_tint`), ANG/Paint/Mint.lean (`mint_shaded'` with trims and sides depending on i and one fee), ANG/Paint/Seat.lean, ANG/Paint/Fuel.lean (`fuel_flake`). Agrees, with C04.
- 2.20: W/Tag.lean (`Tag.subcell`: cells V ⊆ U, through `PrismAPI.fine v 0 1`), and ANG/Paint/Pmix.lean (`oe_branch`). Agrees.
- 3.13: GT/Start.lean (`Starts`, `Initial`), GT/Room.lean (`room`, `tagTrim`, `room_end` for b ≤ 1, `tagTrim_skip`, `room_skip`, `unpack`). Agrees.
- 3.14: MK/Pallet.lean (`Pallet`, `InStock`, `base_ge`, `recover_inj`, `lanes`, `width`), MK/Source.lean (`Source`, `CheapSource`, `axes`, `source` under `[WAPI]` and a house). Agrees.
- 3.15: MK/Flight.lean (`Flight`, `a`, `b`, `claim`, `ready`, `small`, `grazes`, `fee` with `3*(2*b*xCap)`), MK/Takeoff.lean (`crate`, `tray`, `tank`, `τ`, `typed`, `clear`, `ht`, `input`, `transfer`), MK/Trail.lean (`trail`: shaded at `cut t`, `exp (room t)`, `len t * eps^100000`), MK/Land.lean (`raw_lb`, `raw_ub`, `land`). Agrees.
- 3.17: OAI26TSF, by printed page (the running heads give 196 and 197 on the pages so marked): Section 8.3.4 at line 9479 (p. 191); Section 8.3.5 at line 9519 (p. 192), with H ≥ 100, m ≥ 2 and a cost C(log m)/H; "Using the same representatives for all moduli" at line 9574 (p. 193); Theorem 8.40 at line 9738 (p. 196), its clause (2) with weight n_v at lines 9754–9757; "Realization" at line 9769 (p. 196), running on to p. 197; Theorem 9.27 at line 12961 (p. 260); Section 9.5 at line 13072 (p. 262); "Height and entropy bounds for the inputs" at line 13104 (p. 263); "Reduction to one integer tuple" at line 13301 and "Comparing a cyclic observation…" at line 13332 (p. 267); "Divisibility at the original center" at line 13364 (p. 268), trimming at both ends. All ten items say what the manuscript says there (N03 aside).

No locator was flagged by the author as unverified.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.2(f), `credit_floor` | R = ℕ, B = 0, μ = −1, r = 0 (no tightness); additive B; full proof in Lean | control: μ ≤ B and r + B(z) ≤ B(x + z) hold, r = 0 > −1 = μ(x), proved as a Lean `example`; additive B: B(nx + y) < n(μ(x) + ε) + μ(y) ≤ n(μ(x) + ε) + B(y) gives B(x) ≤ μ(x), so μ = B and r = B(x) is attained; proof: n·r + μ(z) ≤ B(n·x + z) by induction, then n·r < n·(μ(x) + ε) | true; tightness needed | C01 (placement only) |
| 0.18, the zero script | x any reel, script (0, 0, 0) | Play: shift 0 of the shot at κ = the shot at κ + 0, charge + 0; open (0 good, depth 0 ≥ 0); (scale_0 0, 0, 0) is it; bound of (b): price ≤ price | Check true | none |
| 0.19 Check, residual against promotion | f = id on a ready x | `Ready.residual_result`: e(residual) = e(x) − H_x(id) = 0; `Stock.promote_e`: e(promotion) = e(x) | the rebasing is what keeps the slope | none |
| 0.19(a), rebasing | homogeneity for r ≥ 0 against the library's "all real r" | additivity gives d(0) = 0 and d(−κ) = −d(κ), so d(rκ) = r·d(κ) for r < 0 too | equivalent | none |
| 1.1(a), every horizon | n = 0; n = 1; atTop | n = 0: "eventually in σ, P" with P not depending on σ holds iff P, since h is proper; step: tick(h) = h applied to σ ↦ (eventually κ, P(cons(σ₀, graft_n(rest σ, κ)))) and to P; at n = 1 the set {κ(1) ≥ κ(0)²} is in h (for each σ₀, κ₀ ≥ σ₀² eventually) and not in atTop | true for every horizon; atTop excluded as the Check says | none |
| 1.3(b)(ii) and the tap Check | T = exact(1, id) | manifest of D∗exact(1, g) is rec(D, g); cold price D·H; divided by Z: H·D/Z (library `tariff_tap`); so (i) gives rate ≤ H_τ(X, f) | consistent with (ii) | none |
| 1.3, sign of the depth | back(κ) = 2D·w(κ) | library: `back = -(D * origin)`, cue at `manifestAt (origin s)`; README: manifest_c(−2w, ·), so origin = −2w and back = 2D·w ≥ 0 along far(τ), where w → ∞ (ActivationOfProjectedProducts §3.6(v)) | signs agree | none |
| 1.4(b), headline 1 | f constant; f a root symbol | constant: H = 0, range a point, height 0 by 1.2(b), rate 0; root r on start({r}): H = e(r), the root's station has rate e(r) and ht(d)/Z ≤ ht(r) | consistent with ActivationOfProjectedProducts §4.11 | none |
| 2.6(d) and the fee witness | u = 1, 0.1, 10 | fee = (1 − u/√(u² + 1))/2 = 0.146447, 0.450248, 0.002475; 1/(4u) = 0.25, 2.5, 0.025; identity 1/(2√(u² + 1)(√(u² + 1) + u)) and 2(u² + 1) ≥ 4u; two faces at u = 1: 0.292893 ≤ 2 | true | none |
| 2.6(a), Farkas | 𝒩 = ∅; 𝒩 the faces of K | ∅ cuts out Mom ⊄ cone(K) ⊆ {p_∗ ≥ 0}, hypothesis fails; a y with r(y) ≥ 0 for all r and q(y) < 0 gives p = −y in the cut-out set with q(p) > 0, against q ≤ 0 on cone(K) | route sound | none |
| 2.8(b) | r = p + q in both sets | a_i < (1 − δ)a_j ≤ (1 − δ)r_∗ ≤ r_∗ − q_∗ = p_∗ ≤ a_i (uses δ ≤ 1 and grazing); u = M + v′ − u′, v = u′ − M: f ≤ M < u on the first slice, f(q) < u′ − M on the second (add the maximiser), u + v = v′ < f(r) | true | none |
| 2.8(e) | δ = 0, 0.5, 0.9, 1 | (1 − δ)e^(2δ) = 1, 1.359141, 0.604965, 0; at δ = 0.9, a′ = 1, r = 0, a_j = 6.1: e^1.8 = 6.049647 < 6.1, shim needs a_i < 0.61, In needs a_i > 1 | true on [0, 1/2]; the Check's instance refutes δ = 0.9 | none |
| 2.9(a), (b) | zero shade; clear letter | (0, 0): typed, fits side 0, H(0) = 0, proj_K(0) = 0; clear x: shade (x, 0), fee 0, trim and side unchanged (library `Clear.shade`) | true | none |
| 2.10(a) | m = 2, w = 1; m = 4, η = 2 | 1 ≡ −1 mod 2 with 2w = 2 ≮ 2; x ∈ [−1, 1], ȳ ∈ [0, 3]: x − ȳ ∈ [−4, 1], 6 values, log 6 = 1.791759 ≤ log 4 + 0.5 = 1.886294; in general m + 2⌊m/η²⌋ values | true | none |
| 2.10(g), route | w = 0.1, η = 2; w = 0; w = 1, η = 2 | ⌈0.4⌉ = 1 > 0.8; ⌈0⌉ = 0; ⌈4⌉ = 4 ≤ 8 | route sentence false for w < 1 | R01 |
| 2.11(c), headline 2 | d = 10^6, η = ε^(−100100), Λ = 2/ε | 2#Axis = 2000012 ≤ 3d; log (η³)^(2#Axis) ≤ 3d·300300·log(1/ε) = 900900·d·log(1/ε) ≤ 10^6·M² ≤ M^10000/2 ≤ N/2 with M = max(d, log(1/ε)) ≥ 10^6; (4/ε + 8)·ε^100100 ≤ ε^100098; times (1/ε)²: ε^100096 ≤ ε^100000; 1/ε + N/2 ≤ 3/(2ε) ≤ 2/ε | holds from the dial inequalities of SimultaneousArithmeticRealization §2.7 | none |
| 2.11 Check, trim 2ε | trim r + ε instead | d/dε (1 − ε)e^ε = −ε·e^ε < 0, so (1 − ε)e^ε < 1 and no band i exists for a_j near a′e^(r+ε) | the factor 2 is needed | none |
| 2.12(c) | #I = 1, fee 0 | rate(d) ≥ H_τ(X, f) − 0 | Check true | none |
| 2.20 | V ⊆ U cells | e_V e_U = e_(V∩U) = e_V; b·z ↦ b·e_U(z); library uses the prism at (v, 0), node (0, 1) | as PressureLawsAndTaggedPacketsPartIII §4.9(a) allows | none |
| 3.13(b) | N = 10^6, i = 2N − 1, b = 1; b = N^10 | room = N^10/4 + (2N − 1)N^8 + 1 ≤ N^10/4 + 2N^9 < N^10; at b = N^10, room(b, 0) = 1.25·N^10; 2N·s ≤ 3/4 gives trim ≤ s^5; N^8 − N^6 ≥ 16·N^(1/10000) ≥ 16·log(1/ε) | true; b ≤ 1 needed | none |
| 3.13(c) | k = 2, z = −2 | Lean: `((-2 : ℤ) : ZMod 4).valMinAbs = 2`, `(3 : ZMod 4).valMinAbs = -1` by `decide`; log 2 + N^10 ≤ 2N^10 < N^9900 ≤ n·N^(−100) | true; 2|z| < 2^k needed | none |
| 3.14(b), (c) | u = s^(−20); u = 1 | 2·s^(−1)·s^20·#I·s^(−2)·s^(−1) = 2s^16·#I ≤ s^10·base·#I; at u = 1 the bound 2s^(−4)·#I > 1 > s^(9 − 1/10000) ≥ s^10·base; #I = 1, #Ω = 2: 2·(10^6 + 6)·0.693147 = 1386302 | true | none |
| 3.15(b) | k ≤ s^(−2) | (b₀ − a₀)·2k = 4s^20·ε^6·k ≤ 4s^18·ε^6 ≤ s^10; left side = (g + (1 − g)s^10 + 6b₀)·xCap ≤ 8s^10·xCap ≤ s^9·s^(−3)·#r·λ; library has 3·(2b·xCap) = 6b·xCap | true | none |
| 3.15(d) | raw ∈ [base·#r·λ, (1 + s^10)·base·#r·λ] | λ·ht(P) ≤ A.h·n·base·#r·λ ≤ A.h·n·raw; rate: (A.e − s^10)·base − s^5 − m_J·ε^100000 ≥ (A.e − 1/(4N))(1 + s^10)·base needs A.e·s^10 + s^10 + 2s^5 ≤ (1 + s^10)/(4N), given; m_J ≤ ε^(−5000), m_J·ε^100000 ≤ ε^95000 ≤ s^5 | true | none |
| 3.16(a), (c), headline 3 | one colour, one slot, #𝔇 = 1 | Σ_p unit = (n/ρ)·#r·2N·ω(c); E(r) = n·#r·2N·W, W = ω(c)/ρ: equal; Σ A.h·n·unit = A.h·n·E(w) = A.h·Z(w), so the pile's height is ≤ A.h | true | none |

**Duplication audit.** By object, over main and the open roadmap pull requests: "hazy on", "scripted over", "multi-scale attachment", "pallet", the dye theorem or property, the credit floor (by name and by its inequality `r + B(z) ≤ B(x + z)`) have no match outside this family; "initial supply" matches SimultaneousArithmeticRealizationPartIV alone, which cites this roadmap for it; "graze" and "subcell" match unrelated roadmaps. PressureLawsAndTaggedPacketsPartIV §2.2 defines credits, tightness, residuals, flights, inlets and traffic and none of scripts, extensions, promotion or upgrades; PressureLawsAndTaggedPacketsPartIII §4.9 states branch kernels and the tag rule and not the passage to subcells. SimultaneousArithmeticRealizationPartII §2.4(c) states the flight case of the cold bound of 0.18(c), as Scope and ownership says; the general statement is here. No statement of the README is one Mathlib or the pinned Tau Ceti has: the classical facts are cited by name.

Overlap check: read SimultaneousArithmeticRealizationPartIV, ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPricesPartIII, PressureLawsAndTaggedPacketsPartV; nothing shared. No open pull request changes this roadmap or drops an id it cites; the ids SimultaneousArithmeticRealizationPartIV cites (1.4(a), 2.7(c), 3.13(a), (b), 3.16) are all present.

**Supplier additions.** The three records of `additions.json` name this roadmap as supplier (0.18, 0.19, 2.20), with no unit file: their homes, PressureLawsAndTaggedPacketsPartIV Layer 2 and PressureLawsAndTaggedPacketsPartIII Layer 4, are roadmaps still in pull requests, and each section says where it belongs (the opening of Layer 0; the opening of 2.20). Both layers exist under those headings at the open heads. No gap token and no "must provide" line in the README.

**Supplier-order audit.** Dependency check:

    depcheck: 126 roadmaps, 599 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. Section check: citations of roadmaps not on main were read at the open heads of PressureLawsAndTaggedPackets and its Parts II, III and IV; `0 finding(s)`, no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. Both results are clean because the four family suppliers are not on the Needs lines (C02).

Every citation of a Needs line, resolved at the supplier's open head (ConvexAnalysisAndDuality on main):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.18 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | reels, horizon and tick, light maps, rolls, stocks, credits and tightness, cap, estates under WAPI, inlets, residual, flight, traffic, the API on prices and heights |
| 0.18 | PressureLawsAndTaggedPacketsPartII §1.1 | yes | yes | sites, core(d) |
| 0.18 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | configurations, Good, holding, records |
| 0.19 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 0.19 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | (a): flow laws; traffic gives Grading; under WAPI an estate gives traffic |
| 0.19 | PressureLawsAndTaggedPacketsPartII §1.1 | yes | yes | as above |
| 0.19 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | as above |
| 0.19 | PressureLawsAndTaggedPackets §1.5 | yes | yes | forward worlds, Tag_w, Carries |
| 0.19 | PressureLawsAndTaggedPackets §2.1 | yes | yes | world rules, tag rule (K Galois), WAPI |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.1 | yes | yes | as above |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | as above |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes | yes | as above |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes | yes | as above |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.1 | yes | yes | as above |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | as above |
| 1.4 | PressureLawsAndTaggedPackets §1.9 | yes | yes | desks, Carries and Vanish for desks |
| 1.4 | PressureLawsAndTaggedPackets §2.1 | yes | yes | as above |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (f): ent of a pair ≤ sum, ent of an injective map = Σe |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | as above |
| 2.5 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cells, cuts (c ≠ 0 when 0 ∈ U), horizontally bounded, positive, slabs |
| 2.5 | PressureLawsAndTaggedPackets §1.3 | yes | yes | laws cut, intersection, unit (e(1) = 1 iff 0 ∈ U), tandem |
| 2.5 | PressureLawsAndTaggedPackets §1.4 | yes | yes | W(A), ghosts, wval, branch(v, j), signal |
| 2.5 | PressureLawsAndTaggedPackets §1.5 | yes | yes | as above |
| 2.5 | PressureLawsAndTaggedPackets §1.9 | yes | yes | as above |
| 2.5 | PressureLawsAndTaggedPackets §2.1 | yes | yes | as above |
| 2.5 | PressureLawsAndTaggedPackets §2.4 | yes | yes | flankFee(n) = (1 + n₁/‖n‖)/2, flank law, wall clause |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) cone closed, faces, strict interior, compact slices; (f) chart identification |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes | yes | (a): walls at the normals and the chamber clause on positive cells |
| 2.6 | ConvexAnalysisAndDuality §1.4 | yes | yes | Farkas (on main; real matrix A, vector b) |
| 2.6 | PressureLawsAndTaggedPackets §1.9 | yes | yes | as above |
| 2.6 | PressureLawsAndTaggedPackets §2.4 | yes | yes | as above |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | as above |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | as above |
| 2.7 | PressureLawsAndTaggedPackets §1.1 | yes | yes | as above |
| 2.7 | PressureLawsAndTaggedPackets §1.5 | yes | yes | as above |
| 2.7 | PressureLawsAndTaggedPackets §1.9 | yes | yes | as above |
| 2.7 | PressureLawsAndTaggedPackets §2.1 | yes | yes | as above |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | as above |
| 2.8 | PressureLawsAndTaggedPackets §1.1 | yes | yes | as above |
| 2.8 | PressureLawsAndTaggedPackets §1.3 | yes | yes | as above |
| 2.8 | PressureLawsAndTaggedPackets §1.4 | yes | yes | as above |
| 2.8 | PressureLawsAndTaggedPackets §1.5 | yes | yes | as above |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | as above |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | prisms at (v, J), nodes, the clause fine |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (a) kernel generated by the image of β(i), its powers; (d) WAPI holds |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | as above |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | as above |
| 2.10 | PressureLawsAndTaggedPackets §2.1 | yes | yes | as above |
| 2.11 | PressureLawsAndTaggedPackets §2.1 | yes | yes | as above |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | as above |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | PrismAPI holds |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | as above |
| 2.12 | PressureLawsAndTaggedPackets §1.9 | yes | yes | as above |
| 2.12 | PressureLawsAndTaggedPackets §2.1 | yes | yes | as above |
| 2.12 | PressureLawsAndTaggedPackets §2.3 | yes | yes | Grading and its blocks |
| 2.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 2.12 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | as above |
| 2.20 | PressureLawsAndTaggedPackets §1.1 | yes | yes | as above |
| 2.20 | PressureLawsAndTaggedPackets §1.3 | yes | yes | as above |
| 2.20 | PressureLawsAndTaggedPackets §1.4 | yes | yes | as above |
| 2.20 | PressureLawsAndTaggedPackets §1.5 | yes | yes | as above |
| 2.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | as above |
| 2.20 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | as above |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes | yes | as above |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 3.16 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | as above |
| 3.16 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | as above |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes | yes | as above |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | as above |
The four family suppliers are cited at the claims and in the Dependencies paragraphs: 83 distinct section-and-clause citations (ActivationOfProjectedProducts 30, ActivationOfProjectedProductsPartII 28, SimultaneousArithmeticRealization 18, SimultaneousArithmeticRealizationPartII 7). I read them in the board texts of those roadmaps (designs under review for the first three, the package of the fourth); every cited section heading and every cited clause label exists there. The clauses I read in full:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | ActivationOfProjectedProducts §3.6 | yes (board design) | yes | rows, w(κ) = κ(m), far(τ) = fast(m + 2); (i) bill = q_c(v, −2w, prolog + T) − offset + credit; (v) w → ∞ along far |
| 1.3 | ActivationOfProjectedProducts §4.10 | yes (board design) | yes | (a): M_c(u, X) = Σ record(core(D(d − u)), f∘emb_c), additive and good |
| 1.3, 1.4, 2.9 | ActivationOfProjectedProducts §4.11 | yes (board design) | yes | (c): pairs, functions, constants; (d): enlarging by disjoint roots; Checks: H = e(r) at a root symbol |
| 1.4, 2.9 | ActivationOfProjectedProducts §3.8 | yes (board design) | yes | (d): known-from, appending at fee 0 |
| Layer 1, opening | ActivationOfProjectedProducts §5.14 | yes (board design) | yes | items 8 and 10: the savings bound of Theorem 8.40 (2) and "Realization" are not stated there |
| 3.15 | ActivationOfProjectedProductsPartII §4.15 | yes (board design) | yes | (a) xCap = #R·#I·k·log 2·Σ mass·D/Z; (b) Ready: range, 0 < a ≤ b ≤ 1/2, (b − a)·2k ≤ 1, k > 0; (c) the inequality with (1 − (b − a)·2k)·#R·#I·k·c·D/Z |
| 2.12, 3.15 | ActivationOfProjectedProductsPartII §4.16 | yes (board design) | yes | (c): open stations, multiplier pads of height 0, input-typed signals |
| 2.7, 2.8, 3.13, 3.14 | SimultaneousArithmeticRealization §3.12 | yes (board design) | yes | (a) In(c, τ, j): a′·e^τ < a_j and b_j < b′; Short, TrueOn, Fit, Supply; (b) base = n·#D/ρ, widths ≤ n·(width − N^(−100)), 0 ≤ e ≤ G^4 |
| 2.11, 3.13, 3.14 | SimultaneousArithmeticRealization §2.7 | yes (board design) | yes | 10^6 ≤ d; d^10000, G^10000, (log 1/ε)^10000 ≤ N; N^10000 ≤ n ≤ H; H^10000 ≤ 1/s; ε ≤ s^(10^6) |
| 3.14, 3.16 | SimultaneousArithmeticRealization §§2.8, 2.9, 2.10 | yes (board design) | yes | #D ≤ 1/s, ρ ∈ [1, G], ω, W; E(r) = n·#(r × rows)·W, Z(r) = n·E(r), field Galois; 2.10(a): ε^100 ≤ mass(site) |
| 3.13, 3.16 | SimultaneousArithmeticRealization §3.13 | yes (board design) | yes | (a): lift by `ZMod.valMinAbs` of pitch |
| 3.14–3.16 | SimultaneousArithmeticRealization §3.15 | yes (board design) | yes | (d): a house, under WAPI, is an estate with the activation inequality at all units |
| 3.14, 3.15 | SimultaneousArithmeticRealization §5.18 | yes (board design) | yes | (a) source = rect(0, widths 2s^(−20)), problem(Y, Z), Good with range [(1 − s^20)ε^6, (1 + s^20)ε^6] and claim (1 − s^10)·λ·mass(source)·log 2; (b) λ ≤ m_Z·mass(Z) ≤ (1 + s^10)λ, m_Z ≤ ε^(−5000) |
| 3.16 | SimultaneousArithmeticRealization §5.19 | yes (board design) | yes | (c): every sector with a target has Y with Good(Y, Z); good cells give targets |
| 3.15 | SimultaneousArithmeticRealizationPartII §3.7 | yes (board package) | yes | (c): the return trip, with val = (1 − (b − a)·2k)·#R·#I·k·claim·D/Z |
| Scope | SimultaneousArithmeticRealizationPartII §2.4 | yes (board package) | yes | (c): the cold price on a flight of a ready reel along a surjection |
| 2.6 (Check), 2.10, 2.12 and the rest | ActivationOfProjectedProductsPartII §§1.1–1.4, 2.6, 2.8, 2.9, 3.10–3.12, 4.14; ActivationOfProjectedProducts §§1.1, 1.2, 2.4, 2.5, 3.7, 4.9, 5.12, 5.13; SimultaneousArithmeticRealizationPartII §§2.3, 2.5 | yes (headings and clause labels) | subject agrees | read by heading and clause label; the clauses not read in full |

**Completeness.** Twenty sections, each with a Needs line (3.17 "nothing beyond the libraries"), a Locators line and a status; four layers, each ending with Examples and Dependencies. Every Check I evaluated is true and separates the stated object from a named wrong variant (the table has the values for 0.18, 0.19, 1.1, 1.2, 1.3, 1.4, 2.6, 2.8, 2.9, 2.10, 2.11, 2.12, 3.13, 3.14, 3.15, 3.16); the Checks of 2.5 and 2.7 were read against PressureLawsAndTaggedPackets §§1.1 and 1.3 (cuts need c ≠ 0 at a cell containing 0; the unit law) and SimultaneousArithmeticRealization §3.12 (its Check on the band (1.1, 1.9) at trim log 1.2). The organisation is the roadmap's own: Layer 1 feeds 2.7(d) and 2.12 through 1.4, and Layer 2 feeds 3.14–3.15 through 2.6, 2.11 and 2.12, so the order is forced. `metadata.toml` has `topic = "math.NT"` and `core = true`. No pull-request number, date, round label or machine path in the README, the Lean file or the manifest.

**Downstream use.** The statements the roadmap is for, from the filed "Why it matters" and the Downstream consumers:

- Downstream use: the initial supply for the realization theorem (3.16(b), (c)), 6 clauses: a theater with its Galois field → SimultaneousArithmeticRealization §2.9; an item → SimultaneousArithmeticRealization §3.12(b); a house → SimultaneousArithmeticRealization §3.15(d); WAPI and PrismAPI → PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9(d); "starts A" (height, rate, costumes of the lifts) → 3.13(a), 2.7(c), SimultaneousArithmeticRealization §3.13(a); a pile on Pair(r) → SimultaneousArithmeticRealizationPartII §2.5(a).
- Downstream use: realization of a live signal, as SimultaneousArithmeticRealizationPartIV uses it (1.4(a), (b), (d)), 7 clauses: foot → ActivationOfProjectedProducts §3.7; live → ActivationOfProjectedProducts §3.8; "eventually along charts" → ActivationOfProjectedProducts §1.2; station and rate → PressureLawsAndTaggedPacketsPartIV §2.2, ActivationOfProjectedProducts §1.2(a); H_τ(X, f) → ActivationOfProjectedProducts §4.11; tariff and test values, rosters → Conventions, ActivationOfProjectedProducts §§3.7, 5.13; savings and root heights → ActivationOfProjectedProducts §§3.6, 1.2.
- Downstream use: the dye property (2.11(b)–(d)), 7 clauses: dial and Axis(d) → SimultaneousArithmeticRealization §2.7; studio → ActivationOfProjectedProductsPartII §2.6; estate → PressureLawsAndTaggedPacketsPartIV §2.2; clear letter and flake → 2.7(b); grazing → 2.8; rectangle → PressureLawsAndTaggedPacketsPartIV §5.10; shaded → 2.9, with proj_J of ActivationOfProjectedProductsPartII §3.12.

No clause is without a provider. None of the three is statable in Lean: the carriers are those of roadmaps that are not on main, and no pinned module has them; the module docstring says so correctly. A scratch statement was therefore not attempted for them; the one statable target was proved (above).

**Copyright and independence.** I set the README beside the library's declarations and docstrings at the sampled locators (14 definitions and statements, for instance `Coin`, `Chart.Colors`, `Extension`, `Scripted`, `Echo`, `Mount`, `Wash`, `Shade`, `Tilt`, `Dye`, `Pallet`, `Starts`, `Pool`, `Flight`) and beside the ten manuscript passages of 3.17. The README renders Lean structures as prose of its own and takes over none of the library's docstrings; the longest run of words shared with the manuscript is 6 ("symbol and range, entropy e(z) and", item 2 of 3.17, OAI26TSF line 9770), which the vocabulary forces. No table, figure or list is taken over.

Source independence: 24 passages compared with 2 sources, none shared; largest share OAI26lib, 111 of about 125 locators (file citations); contents compared with OAI26lib's folder layout and with the contents of OAI26TSF: independent (Layer 0 draws on DeskTheory, Layer 1 on LEX and DeskTheory, Layer 2 on ANG with two Mask files, Gate/Tag/Preserve, DeskTheory and W/Tag, Layer 3 on Mask and Gate/Tag; no layer is one folder, and the order of the layers is forced by 1.4 → 2.7, 2.12 and 2.6, 2.11, 2.12 → 3.14, 3.15).

Research link: the three headline targets are steps of the manuscript's simultaneous arithmetic realization (OAI26TSF Theorem 9.27, with Theorem 8.40 and Section 9.5; OpenAI, 2026, unrefereed), which its formal assemblies use for finiteness of Tate–Shafarevich groups and for zeros and ranks of elliptic L-functions; rests on the README Summary and on OAI26TSF as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: the three headlines stand in the OpenAI collection's Lean files (LEX/Cash, ANG/DyeTheorem, ANG/Mask/Initial; unrefereed, read in the repository). Field: number theory. No source author matches the pull request's. Far above the pinned libraries.

Filed text: 24 sections compared (the six opening paragraphs, §§1–17 and the end goal); departures: none. The route sentence of the filed §10(g) is false as written and is raised as R01; the scoping of hypotheses in §12(d) is C04.

## Not verifiable

- ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousArithmeticRealization have no text on main or in an open roadmap pull request. I read them as designs on the board, which are still under review (the third in three competing versions, of which I read one); their numbering and clauses can change before they are accepted.
- The library was read as text, not built: "proved in the collection's Lean development" was checked as "a declaration with a proof term stands at the named file", for the files opened, not as "the development compiles".
- Sections 1.1, 2.5, 2.7 and 3.16 were outside the sample. For 3.16 and for the definitions of 2.5 and 2.7 I compared the library (MK/Pool.lean, MK/Initial.lean, ANG/Haze.lean, ANG/Shade.lean, ANG/Paint/Fresh.lean); the files behind 1.1 (LX/Graft, LX/Multi, LX/Glance) and the transport lemmas of 2.5 and 2.7 (ANG/Paint/Cells, ANG/Paint/Wash, GT/Preserve) were not compared line by line, and those clauses were reviewed by their mathematics (the table row for 1.1(a); the routes of 2.5 and 2.7 against the supplier sections).
- The section variables of several library files (which of `[WAPI]`, `[PrismAPI]`, `[IsGalois ℚ K]` are in scope for a given lemma) are declared above the statements; where the README carries a hypothesis the signature does not show, I took the README's as the safe side (second question above).

Automatic checks set aside as false positives: none. The four citations reported as found nowhere (ActivationOfProjectedProducts §4.11, ActivationOfProjectedProductsPartII §4.15, SimultaneousArithmeticRealization §3.15, SimultaneousArithmeticRealizationPartII §2.5) are real leads, not false positives: those roadmaps are on the board only (C02).

## Source issues

- none

## For the human reviewers

- Sequencing: ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousArithmeticRealization are on neither main, an open roadmap pull request nor the merge order; this package cites 76 of their sections and clauses (README Dependencies paragraphs). Whether it waits for them is yours to decide.
- Licence: the sources' repository (openai/math) carries the Apache-2.0 text with an unfilled copyright line; `credit_floor` in `packages/SimultaneousArithmeticRealizationPartIII/Suggested.lean` is that repository's `Credit.floor` (lean/OAI/NumberTheory/EllipticRank/LEX/Blank.lean) with its bundled hypothesis unbundled.
- Sources: both are machine-written and unrefereed (`sources.toml`, `venue`); the manifest certifies the hash of one library file (LEX/Coin.lean) while the README cites about sixty files of the same commit.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ddbf61ddec6fcffe35563fb4638862c6db2a717a", "job": "REV-PKG-SimultaneousArithmeticRealizationPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
