<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44581#issuecomment-8026085893 -->
Review (claude) of 32ca443

Verdict: accepted

**Source independence:** 21 passages compared with 2 sources (15 library files and 6 places of the manuscript), none shared beyond formulas and declaration names; largest share OAI26lib, 36 of 50 locators; contents compared with OAI26lib's folders (Lock, Quote, Route, Execute) and with Section 9.3 of OAI26TSF: independent, the layers being the filed ones and their order that of the Needs lines.

**Research link:** the inventory theorem is the formal counterpart of Theorem 9.9 "Simultaneous feasibility" of OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups, and the hypothesis of the realization theorem its formal proofs use; rests on the README's Summary and on OAI26TSF Section 9.2 and OAI26lib Inv/Theorem.lean, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, unrefereed, every headline located there). Field: mathematics (convex feasibility, combinatorics of multisets). Fit: rests on Mathlib multisets, averages and Hahn–Banach.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false, vacuous or unowned statement, no departure from the filed text, and `Suggested.lean` elaborates with `sorry` as its only warning. The fifteen sampled sections agree with the formal library at the declarations their Locator lines name, and every scale inequality and Check I recomputed holds. There are two small corrections (one Needs line that cites the new supplier section in words, and Needs lines that omit sections they use directly) and three format notes, none blocking.

## C01 — The Needs line of 0.17 cites the new section of ConvexAnalysisAndDuality by its layer and a description, while the rest of the README cites it as §1.5

A reader who schedules 0.17 from its Needs line (line 348) sees a dependency on the whole of Layer 1 of ConvexAnalysisAndDuality, although only the one section on alternatives for convex sets is used; the route of 0.17(d)(i), the Dependencies paragraph of Layer 0 (line 422), the Comparison after 5.17, the scope section and the supplier contract all write `ConvexAnalysisAndDuality §1.5`. The unit in `packages/SimultaneousFeasibilityOfPricesPartII/additions/alternatives-for-convex-sets.md` carries the id 1.5, and the supplier on main ends its Layer 1 at 1.4 and mentions no 1.5, so the id is the one the unit will take.

Once the unit stands in the supplier, the Needs line should read `ConvexAnalysisAndDuality §1.5`, as the Dependencies paragraph already does, with the parenthesis removed (a Needs paragraph holds prerequisites only).

## C02 — Three Needs lines of Layer 0 omit a section whose definitions the statement uses directly

An implementer who proves a section from its Needs line alone would miss a definition. 0.10(b) and 0.10(f) are statements about Clamp, which is defined in 0.7(a), and the Needs line of 0.10 (line 241) lists 0.21, 0.3, 0.4 and 0.9 only. 0.11(a) defines masks on tokens and the token catalog (0.2) and uses dust (0.5(a)) in the stamp of a key and in werr, and 0.11(b) uses fee (0.5(a)); its Needs line (line 260) lists 0.4, 0.6, 0.7 and 0.8. 5.17(b) asks for a target "in frame", defined in 5.13, which line 886 does not list. Each omitted section is reached through a listed one (0.10 through 0.9 and 0.8 to 0.7; 0.11 through 0.7 and 0.6; 5.17 through 5.15), and none of them needs the section that would cite it, so the order of work is unaffected and no cycle arises.

Adding 0.7 to the Needs of 0.10, 0.2 and 0.5 to those of 0.11, and 5.13 to those of 5.17, with the same additions in the three Dependencies paragraphs, makes the lines agree with the practice of the other sections (0.7 lists 0.1 to 0.6 one by one).

## N01 — The Summary lists four headline theorems and the Lean docstring six, and the one result stated in Lean is in neither list

The docstring adds the reduction to books and the threat of an unsolved book, and the file states the smoothing lemma of 3.9(c). A sentence in the Summary naming the smoothing lemma as the result stated in Lean, or the two Layer 0 statements as headlines, would let a reader match the two lists; either would do.

## N02 — The Locator of 5.16 describes one library file by a periphrasis

"The file of Execute named after the source's checkpoints" (line 863) is Execute/Checkpoint.lean, and "the one-step lemma of the run" is Checkpoint.step. A file name of a source is a locator; where the text can carry it, the name itself is easier to find than the description.

## N03 — Two Checks use later sections without saying so, and one comparison is loosely worded

The Check of 0.4 rests on 0.9(d) and 0.19(b), which come later; marking them "used by this Check only" keeps the Needs line of 0.4 honest. In the third Check of 3.9, the defect `−K` is "far above the bound `2K/N`" in absolute value; saying so removes the sign ambiguity.

## Verified sound

**Elaboration.** `lake env lean` on `packages/SimultaneousFeasibilityOfPricesPartII/Suggested.lean`, run from the content repository: two warnings, both `declaration uses 'sorry'` (the two theorems), nothing else. No `set_option`, no sorried data, both definitions have real bodies, every declaration has a docstring, `theorem` throughout. The four elaborated types were set beside README 3.9(c): same binders (`[Fintype ι] [DecidableEq ι]`, `hN`, `hk`, `hc`, `hs`, `h0`, `hρ`), same bounds; no binder lost.

**One-tactic probe.** On a copy of the file, `rfl`, `simp`, `simp` with both definitions unfolded and `infer_instance` leave both theorems open. A proved test instance (`ι = Fin 1`, `c = card`, `N = k = 1`, `ρ = 0`) gives `smoothedMarginal … {0} = 1`, the additive Check of 3.9. Neither theorem is padding.

**Headline theorems.** The Summary names four (inventory theorem 5.17(e), seals 2.7(e), seal against threat 5.17(d), doubling schedules 4.12(f)); each is named in the module docstring as not statable, with the carriers it lacks. The reason holds at the pins: neither Mathlib nor Tau Ceti declares tests, palettes, rolls, coupons or wallets (searched by structure name; no hit).

**Sources, the seeded sample.** Each section was put beside the library file its Locator names (OAI26lib at commit 25d68c0, cached extractions), definition by definition:

| section | file opened | result |
| --- | --- | --- |
| 0.21 | LEX/Stitch.lean | four generators of the family and clauses (a) to (f) = `up`, `pull`, `shift`, `tap`, `sum` with `of_mem`, `left` |
| 0.3 | Gems/Laws.lean | `Ctx.Reindex`, `Invariant` (two laws), `LocalCore` (three laws), `Local`: identical hypotheses |
| 0.6 | Inv/Palette.lean | `Roll.fair`, `Coupon`, `pad`, `ask`, and the eleven conditions of `Palette` (M, M^4, M^5, l) |
| 0.7 | Inv/Contract.lean | `Good`, `Menu.fits` (M^5), `Blanket` (d·M^20, 1/M), `Prices`, `Cut`, `Trade` with payout and payoff, `Honest`, `Cap`, `Joint`, `Contract` (at most M tickets) |
| 0.8 | Inv/API/Slots, Dot, Sums, Good | every named declaration present (`size_prod`, `total_prod`, `bag_eq_iff`, `ofBag`, `dot_bag`, `GoodLot.vol`, `idle`, …) |
| 0.10 | Inv/API/Tape, Scene, DPI | `fare`, `LocalCore.merge`, `fare_step`, `fare_tap` (a ≥ 0); `unmix` with both conditions as stated |
| 0.12 | Inv/Bank.lean | `blueprint` (−1, 0 and 0, 1), `loss`, `fines`, `Production` (7 clauses), `Execution` (7 clauses), `Sound` (twelve fields counted), `Bank` (start, sound, peel, produce with n ≥ 2 and n + 2 copies, execute with H/4) |
| 0.15 | Inv/Probe.lean, Inv/Atom.lean | `Small` (M^5), `Probe`, `Trade.atom`, `Joint.part`, `atoms_card` ≤ M^3 |
| 1.2 | Inv/Lock/State.lean, ClaimBatch.lean | `claim`, `State`, `pot` (T^300), `Below`, `Safe` (R^100), `Walk`, `Safe.walk` (H/2), `Walk.below` (M^5), `mini`, `bid_batch`, `Bank.begin` |
| 2.6 | Inv/Lock/Mint.lean, Round.lean | `Ready.mint` and `Tower.round` with the hypotheses T ≤ u, uT ≤ d, uT ≤ H; T^4 tasks, u ≥ T^300, u·F^5 ≤ d |
| 2.7 | Inv/Lock/Layer, Tower, Seal, Lock.lean | `trim`, `basic` (0, none, false, 0, 0), `splice`, `Tower.zero`, `Tower.layer`, `build` (F^5, R^20), `stabilize` (T^10, R^30), `Seal`, `Near` (T^200), `peel` (T^170), `atoms` (T^150, 1/T^400), `Bank.seal` |
| 3.8 | Inv/Quote/Aligned.lean, Pre.lean | the six items of (a), `Pre`, `pre_convex`, `Pre.quote`, `Warming` (T^100, T^300-rich); status T2 as filed |
| 3.10 | Inv/Quote/Window.lean, Heat.lean | `Ray` (2T, T^12 ≤ k ≤ T^30), `fare_lip` (M^24, T^60), `hot_pre`, `hot_marg`, `hot_quote`, `Aligned.fare` (T^150), `hot_batch` (k/T^2) |
| 4.11 | Inv/Route/Cargo, Route, Deficit | `Route` (two rules, counters), `Can`, `repeat_catalyst`, `Route.card` ((s+f)·stride·T^2), `credit`, `deficit`, `burden`, `priced` |
| 4.12 | Inv/Route/Grow.lean, Schedule.lean | `liquid`, `line`, `period`, `doubling`, `stages`, `Schedule` (G^8 ≤ u ≤ G^9, runs ≤ l^2) and the nine bounds of (f) |

Beyond the sample: Gems/Shape.lean and Catalog.lean (0.1), Inv/Bundle.lean (prices of 0.4: signs of `rebate`, `minusK`, `minusI`), Gems/Token.lean (depth as 1 + sup, Fits), Inv/Wallet.lean (stamps, `werr`, `toll`, `Has`, `Move`, `Mint`, `quotes`), Game/Sep.lean and Game/Draft.lean (0.17(d)), and 46 further declaration names of Layer 5 and 0.14 to 0.17, all present. Manuscript (OAI26TSF): Theorem 9.9 on p. 238, Section 9.2 from p. 237, Section 9.3 from p. 242, Definitions 9.17 (p. 242), 9.18 (p. 243), 9.23 (p. 248), 9.25 (p. 249), 9.26 (p. 257), the several-demands hypothesis (p. 241), Theorem 8.40 (p. 196), Definition 8.3 (p. 168), the conclusion on pp. 259–260; items 2, 3, 6 and 9 of the comparison read at pp. 243–244. The author flagged no locator as unverified.

**Adversarial table** (values computed here).

| statement | instance | computed | result |
| --- | --- | --- | --- |
| 0.5 scale, witness | J = l = 2^30, L = 2^960, G = 2^30720, M = 2^1966080 | 1966080 ≤ 2^30; M = G^64 | a scale |
| 0.5 Check | J = 10^6 | 65536·log₂(10^6) ≈ 1.306·10^6 > 10^6 | no scale, as stated |
| 0.5 Check | M = J = 2 | T = 4, F = 16, R = 256, R^2 = 65536 = 2^16 | H = R^J |
| Sizes | `T^4/F`, J ≥ 504 | 1/T^(J−4) ≤ 1/T^500 | holds |
| 0.6 Check | roll {0,1,2}, β(0) = 1 | 2·(1/3) = 2/3 against 1 | unfair, as stated |
| 0.7 Checks | zero table, h = 0; reset(nil, nil) | Blanket iff \|rate(a)\| ≤ 1/M; honest iff −2L·diff ≤ 1/M | hold |
| 0.21 Check | Ω = {0,1}, X = ex(a, id), Y = ex(b, id) | a nonconstant generator has depth ≤ a + b; constants are determined at every depth (the definition of the supplier) | ex(a+b+1, id) not stitched |
| 0.10 Check | f(u) = u₁, h = id, a > 0 | X reads u₂ at depth 0 only, Y at depth −a: generator depth ≤ −a < 0 | no stitching, as stated |
| 0.14(c), (d) | counting | M·(M²)^d + 2 ≤ (M²)^(d+1); T·M^(2J) = T³; M·M^5 = M^6 ≤ T; M + 1 ≤ M² | hold |
| 0.17(a) | bounds | rebate ≤ l·2M^21 ≤ M^24; Σ h ≤ M·G³·M ≤ M³; excess ≥ −M^24 − M³ − 1/M − M²/G | ≥ −M^30 |
| 0.17(d)(ii), (iii) | rounding | weights (1/3, 2/3), T = 3 give (1, 2); (1/2, 1/2) give (2, 2); loss ≤ M²·M^30; T/(2M) = M^(J−1)/2 ≥ M^32 | hold; count M^32 gives < M^31 |
| 0.20(b) | x = y, error ε | delta ≥ 9·(ε + ε) = 18ε; unbuffered ≥ −2ε | hold |
| 0.20(d) | coefficients | right minus left = (G²−2G)we(a) + (G²−2G+10)we(b) + (G²−2G−10)(we k + we i) + (G²−12G)fee | 0 at G = 12, −11 at G = 11 |
| 1.1 Check | shelf 5 → 3, l = 2 copies | for d < 2, t = 5 − d > 3: not t-plenty | least gap is 2 |
| 1.2 Check | start state | pot = −claim ≥ 0 and claim ≥ 0 | pot = claim = 0 |
| 1.3(a) from (b) | D = d/4, δ = d/F³, N = F², ε = 1/F, C = T^20 | N·δ = d/F ≤ d/4; N·ε = F > 2T^20 | instance of (b) |
| 1.3 Check | ℕ, f(n) = −n, δ = 1 | D < 1 forces N = 0 and 0 > 2C; D ≥ 1 forces ε > 2C/N ≥ D/N ≥ 1 | hypotheses fail, as stated |
| 1.4(c) | m = n−2, n−1 | two inequalities with 1/F each sum to 2/F | holds |
| 2.5 | precision | precision(J) = M^(4J)/F = T^4/F; fines ≤ G(M+3)π ≤ M^4π | hold |
| 2.7(c) Check | radii | d_J = T^(5J) ≥ T^300 (J ≥ 60); d_0 = F^(5+5J) ≤ F^(20J) = R^20; F^5·R^5 ≤ R^6 | hold |
| 2.7(e) seals | (d) with the cold atoms | #atoms ≤ M² + M·M ≤ M³ ≤ T^10; T^300 ≤ F²; R^20 + F^5/4 ≤ R^30 | holds |
| 3.9(c)(i) | steps n = 0 … #s−1 | Σ 2nK/N = K·#s(#s−1)/N; largest step needs D + #s − 1 ≤ Z | the hypothesis of the Lean statement |
| 3.9(c)(ii) | telescope | k·marg(ρ) = 𝔼[c(noise + kρ) − c(noise)]; two errors ≤ #ι(N−1)K; D + #ρ = #ι(N−1) + k#ρ ≤ Z | holds |
| 3.9(a), (b) | K = M^24, N = T^7, Z = T^60 | 4M^24/T^5 ≤ 2/T³; 4kM^24/T^5 + 2M^27T^7 ≤ k/T² | instance of (c) |
| 3.9 Checks | ι empty; c additive; c = K·min(#s, 1) | 0 = 0; error 0; marg({i}) = marg({i,i}) = K/(Nk), defect K/(Nk) ≤ 2K/N | hold |
| 3.9(c), K < 0 | ι nonempty | `hc` fails at s = 0 | vacuous, not false |
| 4.11(d) | a = l·demand, b = out | l·debts = Σ_a h − Σ_b h = Σ_(a∸b) credit = l·burden | holds |
| 4.11 Check | m = ⌈T/3⌉ | deficit = 2ml·{s}, burden = 2m·credit(s) | holds; 3m ∈ [T, 2T] |
| 4.12(f) | witness scale | n = 245760 ≤ 2^30; u = 2^30(2^245760 − 1) ∈ [G^8, G^9]; runs < 2^48 ≤ 2^60 | a schedule |
| 5.13(b) | fork | risk − 2proj_z ≤ 4vol/G^60 + 6/T^400 | 0-priced |
| 5.15(b) | weight | L − l^4 ≥ L·l/(l+1), as l^4(l+1) ≤ l^32 ≤ L | holds |
| 5.16(e) | expansion | tank(1/G^4 − 1/(2G²)) + (u + runs)tank/G^40, u + runs ≤ G^10 | ≤ −tank/G³ |
| 5.17(d) | contradiction | tank/G³ ≤ 3 + 2tank/G^64 with tank ≥ T^12 | false, as needed |
| 5.17(e) Check | E(m) = ∅ | convexHull ∅ = ∅ | no bank exists |
| ConvexAnalysisAndDuality §1.5 (addition) | {(−1, 0)}; {(−2,1), (1,−2)}; ι empty | p = (0, 1) gives 0; p₂ ≥ 2p₁ ≥ 4p₂ forces p = 0; no p sums to 1 | route and three Checks hold |

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes | ports, reads, tests, exact reads |
| 0.21 | PressureLawsAndTaggedPackets §1.6 | yes | yes | Can, ≤, pull-back, retiming, shifting |
| 0.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes (open head) | yes | clause (o): transitivity, 0 ≤ T, sums, shifts, exact reads |
| 0.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | order on tests under pull-back |
| 0.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o) |
| 0.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes | determination at lower depths |
| 0.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | clause (o) |
| 0.17 | ConvexAnalysisAndDuality Layer 1, §1.5 | added by this package | yes | the unit states exactly the separation used; see C01 |

Both PressureLaws roadmaps are earlier in the merge order. Dependency check: `depcheck: 110 roadmaps, 503 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED all clear).

**The supplier addition.** The unit goes after 1.4, the last unit of Layer 1 of ConvexAnalysisAndDuality on main, as a `###` heading with the layer's own labels (Proof route, Needs, Checks); 1.5 is free and the supplier's README mentions no 1.5. It is general (any finite nonempty index type, any convex set), carries no record line and no source, and derives from Mathlib `geometric_hahn_banach_open`, which exists at the pin. It is not stated in the supplier (1.4 has Farkas and cites Gordan for finitely many vectors), in Tau Ceti (TauCeti/Geometry/Convex/Cone/Alternative.lean has the linear alternatives only), or as a result of any roadmap; the open roadmap ParetoEfficiencyAndScalarization uses the same separation inside the route of its 2.3, for a different statement.

**Library names.** All 23 library names of the README and the unit resolve at the pins (each elaborated with `#check`), among them `Finset.expect_product`, `Finset.abs_expect_le`, `Nat.ceil_lt_add_one`, `exists_lt_of_csInf_lt`, `Multiset.count_sub`, `geometric_hahn_banach_open` and Tau Ceti's `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist` (TauCeti/Topology/MetricSpace/Ekeland.lean). The four backticked names of this roadmap's own are declared in `Suggested.lean`. DiscreteTimeFinance §1.4 exists on main and states the first fundamental theorem through Stiemke's lemma.

**Duplication and overlap.** No object of Layers 0 to 5 is stated in Mathlib, Tau Ceti, a roadmap on main or an open roadmap pull request (searched for wallet banks, the inventory theorem, smoothed marginals, the separation from the negative orthant). No open pull request changes this roadmap or drops an id it cites.

Overlap check: read PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIV, DiscreteTimeFinance, ConvexAnalysisAndDuality and ParetoEfficiencyAndScalarization; tests and their order are owned by the two PressureLaws roadmaps and cited; the separation of a convex set from the open negative orthant is owned by ConvexAnalysisAndDuality §1.5 (added here); nothing else shared.

**Downstream use.**

- Downstream use: the inventory theorem 5.17(e), 6 clauses: palette → 0.6(c); extra → 0.7(a); wallet bank → 0.12(e) with 0.12(d) and 0.11; finite set of at most M tickets → 0.7(h); Blanket and Cap → 0.7(b), (f); Holds → 0.7(c), (d), (e), (g), (h). The carrier of tables rests on PressureLawsAndTaggedPackets §1.6. Not in Lean, correctly: no pinned library has tests. The consumer's interface is the library's `Palette.inventory (W : P.Bank E) : P.Contract E`, which 0.12(e) and 0.7(h) restate field by field.
- Downstream use: the smoothing lemma 3.9(c), 5 clauses: finite type with decidable equality, function with increments bounded up to size Z, ray, spins and background → `spinBackground`; smoothed marginal → `smoothedMarginal`; the two bounds → the two theorems. In Lean, with no hidden hypothesis.

**Organisation and form.** Layers are named by their mathematics; no layer follows a chapter of the manuscript (the comparison lists nine differences of route). Layer 4 needs Layer 0 only, Layers 2, 3 and 5 are forced by their Needs lines. No machine path, pull-request number, LaTeX delimiter or HTML comment in the README, the Lean file, the manifest or the unit. `metadata.toml` has `topic = "math.NT"` and `core = true`. Both cited works are in `sources.toml`.

**Filed text.** The 17 numbered sections and the comparison of the filed text (board issue 41541) were set beside 1.1 to 5.17 and "Comparison with the manuscript": same clauses, same constants (a mechanical comparison of every power and bound per section found only the source's line numbers and, in the section on smoothing windows, the instance constants of the filed route, which the README derives from the general form 3.9(c)); statuses as filed (T2 for alignment and pre-quotes, T1 elsewhere, "proved in the collection's Lean development" in the Conventions). The filed citations of Part I are carried as Layer 0 sections, each naming the layer of the base part where it belongs, because that roadmap is neither on main nor in a pull request; the filed separation step is carried as the section added to ConvexAnalysisAndDuality. The filed end goal opens the Summary.

Filed text: 18 sections compared; departures: none.

Source independence: 21 passages compared with 2 sources (15 library files and 6 places of the manuscript), none shared beyond formulas and declaration names; largest share OAI26lib, 36 of 50 locators; contents compared with OAI26lib's folders (Lock, Quote, Route, Execute) and with Section 9.3 of OAI26TSF: independent, the layers being the filed ones and their order that of the Needs lines.

Research link: the inventory theorem is the formal counterpart of Theorem 9.9 "Simultaneous feasibility" of OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups, and the hypothesis of the realization theorem its formal proofs use; rests on the README's Summary and on OAI26TSF Section 9.2 and OAI26lib Inv/Theorem.lean, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (openai/math, unrefereed, every headline located there). Field: mathematics (convex feasibility, combinatorics of multisets). Fit: rests on Mathlib multisets, averages and Hahn–Banach.

## Not verifiable

- The library was read as text at the cached commit, not built: that each named declaration has a closed proof term was checked by reading the files of the sample, not by compiling the development.
- The Layer 0 files outside the sample and the spot checks above (Inv/API/Reindex, Same, Pile, Functor, Mix, Distribute, Fusion, Wiring; Inv/Price/*; Inv/Quote/Mix, Convex, Expect) were not opened statement by statement; their sections were reviewed for internal consistency and against the sections that use them.
- Ownership against the board's other packages: the base part SimultaneousFeasibilityOfPrices has no README on the board checkout I could read, so Layer 0 was not compared with a text of it.

## Source issues

- none

## For the human reviewers

- Ownership: Layer 0 states 19 sections that the filed text assigns to the base part SimultaneousFeasibilityOfPrices, which is a board target without a roadmap text; when it advances, one of the two must cite the other, and both plan the same §1.5 of ConvexAnalysisAndDuality.
- Licence: both sources are machine-written and unrefereed, in openai/math under Apache-2.0 with the copyright placeholder unfilled (filed text, licence paragraph); the README restates the library's definitions in prose and names its declarations in every Locator line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "32ca4430caa85bafbe2a893e6ff459cb796afb42", "job": "REV-PKG-SimultaneousFeasibilityOfPricesPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
