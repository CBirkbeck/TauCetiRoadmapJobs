# Review of ObstructionToMixing (pull request #9253 at f5caab5)
**Verdict:** accepted

**Summary.** Accepted: no findings. The head is the one the previous review read, and an independent second pass confirms it: the reciprocity identity, the price factorisation, the fog drop, the packing inequality, the stencil constant, the lane count for every medium and the injectivity of the two-register coder all hold on the instances computed, the 15 sampled sections agree with the formal library and the manuscript at their locators, and `Suggested.lean` elaborates with `sorry` as its only warning. Three small corrections (a sentence of the description about prerequisites, a Lean statement that covers part of 1.5(a), the wording of a locator in 4.20) and one format note remain, none blocking. One licence question is left for the human reviewers.

## C01 — The description calls every roadmap named in the README that is not on main a consumer, but three of them are prerequisites of 0.29 and of all of Layer 2

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII are not on main and are not among the pull requests of the merge-order paragraph, yet they stand on the *Needs:* lines of 0.29 (README line 95), 2.9, 2.10, 2.11, 2.12 and 2.30 (lines 371, 401, 431, 459, 485). A reader of the description cannot tell that the packing and the cube obstruction rest on roadmaps the repository does not contain yet.

Text that would be right: "Roadmaps on main are cited by name. Section 0.29 and Layer 2 also rest on HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII, which precede this roadmap in the merge order and are not yet on main or in a pull request. The other roadmaps named in the README are consumers or are named for comparison."

## C02 — 1.5 says that clause (a) is `CountShape.IsMove.price_ratio_eq`, but the Lean theorem states only part of (a)

In 1.5 (line 232) and in the Conventions (line 50) the README identifies (a) with the Lean theorem. The theorem (`Suggested.lean` lines 209–213) has four conjuncts: price(t)/price(s) = (1 − toll)^d·(1 − tax)^8, toll ∈ [0, 1], tax ∈ [0, 1] and price(t) ≤ price(s). Clause (a) also states lanes(t) = 2^k·lanes(s) and the middle form 2^k·(B(t)/B(s))^d·(P(s)/P(t))^(d+8), which the theorem does not mention. An implementer who closes the theorem has therefore not proved (a) as written.

Either say in line 232 "the factorisation of (a), the bounds on toll and tax and price(t) ≤ price(s) are `CountShape.IsMove.price_ratio_eq`", or add the two missing clauses as conjuncts.

## C03 — The locator of 4.20 says the library's sampling lemma is "for the same statement" as ApproximateNashEquilibria §3.1, and it is not

Line 721 reads: "The library proves (a) with its own sampling lemma XTR/Empirical.lean empirical, an exponential-potential argument for the same statement". The lemma `empirical` of that file assumes 10 ≤ b, |f| ≤ b on the support, log #I ≤ b and b^8 ≤ n, and concludes a two-sided error |mean − expectation| ≤ 1/b. ApproximateNashEquilibria §3.1 assumes functions with values in [0, 1] and log #J < 2kε², and gives the one-sided bound x·f − ε ≤ x′·f. The two differ in hypotheses and in conclusion, so a reader who compares the routes is misled.

Suggested wording: "with its own two-sided sampling lemma, XTR/Empirical.lean empirical, proved by an exponential potential under other hypotheses".

## N01 — The *Needs:* lines cite the three HyperfiniteLengthCategories roadmaps without the section sign

For example line 371 has `HyperfiniteLengthCategoriesPartIII 3.12` where the house style writes `HyperfiniteLengthCategoriesPartIII §3.12`; the Conventions item at line 39 explains the bare form. Every such id follows the roadmap's full name, one id per item, and three of them (2.8, 3.13, 3.14 of HyperfiniteLengthCategoriesPartIII) are also section numbers here. Once those roadmaps can be read in the repository, the ids would take the sign and the Conventions item would go.

## Verified sound

Previous review of this folder: no findings. Its three small corrections and its format note concern text this head leaves unchanged (the head is the same commit); each was verified again and is restated above.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.28 Up, Close, valid environment | a = 1, y = 1, x = 1/2 and x = 0; a < 0; d = 1000, s = 10⁻⁶ | (1 − a/2)e^a ≥ 1 on [0, 1], 1.359 at a = 1; 1 ≤ e·0 false; Close(a, 1, 1) false; d²s = 1, εM¹⁰ = 1 | holds; equals Env.Valid, Up, Close of the library | none |
| 0.29 packing (Lean `packing_by_relative_rank`) | n = 0, 1; three lines in K²; ℤ × ℤ lexicographic chain; rel(a ⊔ b, c) expanded | 0 ≤ v(D) − v(⊥); 3 − 3 = 0 ≤ 2, and 3 ≤ 2 false without e; (1, −1) ≤ (1, 0); identity holds from (V1) alone | holds | none |
| 1.1 stages and envelope | n = 2⁴⁰, L = A¹⁰⁰⁰⁰; L = N | 1120.5 against 2495.0; 1109.0 against 30.3; N²⁰⁰·log 2 ≤ N false | holds; equals Stage, envelope, Hierarchy | none |
| 1.2 shapes, moves, erase | base shape; erase_red at base; 47w ≤ marker | bits 0; erase returns base (same guard as the library's erase); 47 ≤ n²⁰ | holds | none |
| 1.3(d) reciprocity (headline; Lean `dial_reciprocity`) | 1000 random rational (P_e, B_e, q(s_i), q(k)); the README witness; k = 0 at a full hue; n = 2⁴⁰ moves along red, mark, fog | both sides equal; 1/400 = 1/400, 1121/1200 without q(k); 0 = 0; relative difference below 10⁻⁶²⁹ | holds | none |
| 1.4 leading interaction | four shapes at n = 2⁴⁰; n_red = n_blue = 0, n_mark = marker; terminal counts | |defect − pair − N⁻¹⁸⁶| ≈ N^−189.9 ≤ N⁻¹⁸⁷; defect ≈ N^−140.0 ≤ N⁻¹³⁹; pair 0 and 96(log 2)²N⁻¹⁸⁰ | holds | none |
| 1.5(a) price ratio (Lean `price_ratio_eq`) | moves by k = 12345 along red, mark, fog at n = 2⁴⁰ | ratio and (1 − toll)^d(1 − tax)⁸ agree to 10⁻²⁷⁹²; toll, tax ∈ [0, 1]; ratio ≤ 1 | holds; the Lean covers part of (a) | C02 |
| 1.6(c) fog drop (headline; Lean `fog_drop`) | four shapes with full fog at n = 2⁴⁰ (count 48, 0, 16.5, 1) | 1 − price/unit = 7.99259, 0, 2.74745, 0.166512 times N⁻⁴⁰, equal to signal·count; error ≈ N^−46.06 ≤ N⁻⁴³ | holds | none |
| 1.7 frequencies, grid counts | empty type; ι empty; n = 3, l = −5/2, u = 1/2; n = 2, w = 2, ρ = 1 | 0 against 1; 1 = 1; one index counted against u − l − 1 = 2; 0 ≤ 1 ≤ 1; (1 + η)(1 − η/2) ≥ 1 | holds; equals fin_occ, knot_occ, knotOccUp, knotOccClose | none |
| 2.8 glyphs and boards | one fixed glyph; pairs red/mark at cross 2 and 1; fog against fog | 3375 + 675 + 45 + 1 = 4096, 3420 orthogonal; board, not a board; Compat false; Lean `HueCompat` has the library's cases | holds | none |
| 2.11 faces and inks | counts of one(mark, x) and the three pairs; the two leakages | 1, 1, 1, 0; (σ − 8δ) − 12δ = σ − 20δ; (σ + 3δ) − (σ − 8δ) = 11δ | holds; equals fog_bill … diagonal, off | none |
| 2.12(c), (d) cube obstruction (headline), stencil inequality | 4096 glyphs, 49 slots; V = 0; x against y at cross 3, 2, 1, 0 | 4096·45076 + 147 = 184631443; 184631443/1744 ≈ 105866.65 < 10⁶; V = 0: 34880δ ≤ 184631443δ; composites 2, 1, 0, −1 times id | holds; (c) is Cube.absurd | none |
| 3.16/3.17(c) injectivity and tails (headline; Lean `assign_tail_injective`, `ncard_tails_le`) | 1884 schedules: A ∈ {3, …, 6}, K ∈ {5, …, 10}, rate ∈ [11/20, 11/10], bypass ∈ {1, 2, 3, 5}, d ≤ 3; floor buckets at K = 7, T = 9, width 4 | 0 failures of widths, modes, liveness, injectivity, tail count; with floors tickets 0 and 3 give (0, 0) twice; 2·10⁵·s⁻⁹⁰⁰⁰⁰ ≤ 2^(2cat) | holds; Lean definitions equal the library's term by term | none |
| 4.20 regular suites | the sampling hypothesis; the library lemma | 2kε² = 2A³⁰⁶ against log 2 + A⁴⁷; `empirical`: 10 ≤ b, b⁸ ≤ n, two-sided 1/b | holds; the locator's wording is inexact | C03 |
| 4.21 clearance, decoding automaton | face count; boost | 2·A⁴⁰⁰·N²⁰⁰·4A·A⁵⁰⁰ = 8A⁹⁰¹N²⁰⁰ ≤ A⁹⁵⁰; boosted values in [−1/2, 1/2] and [7/2, 9/2] | holds; equals Clarity and Decoder | none |
| 4.22 tones and scores | later weights; separator at the two ends | Σ_(m>i) 2T·volume(m) ≤ 4T·s⁵⁰⁰·volume(i); intervals of positive length at both ends | holds; equals zScore_dom, yScore_gap, select | none |
| 5.23 idempotent splittings | P(a, b) = (a, 0) on 𝔽₂²; X = ℤ, P = id; P(write′) with P∘P′ = 0 | 2·2 = 4; 0·1 = 0 = Nat.card ℤ; P x − 0 + P(P′g) = P x | holds; equals Prism | none |
| 5.24 blocks and steps | n = 2⁴⁰ | (N¹⁴⁰ + 1)⁴·2⁴⁸ ≤ 2⁵²N⁵⁶⁰ ≤ N¹⁰⁰⁰; 22452 against 40000 in log₂ | holds | none |
| 5.26(d), (e) lanes (headline; Lean `card_lanes`) | blank board; a step; the cylinder map x ↦ (wipe, read) | all tapes, 2^(4cat + 47w + marker + spec); m = I and 2I with one pool; inverse write(a, k, y) by the five axioms | holds for every medium | none |
| 5.27 diamonds and fibres | lanes(s)/I | 2^(bits + 4cat − cat − s_i), bits ≥ s_i, so bypass·I = lanes(s) exactly | holds; equals Swap and Fibers | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.29 | HyperfiniteLengthCategoriesPartIII 0.21 | yes (board design) | yes: the laws of §§2.1–2.3 read in Γ | |
| 0.29 | ContinuousRankLatticesAndFiltrationsPartIII §2.1 | yes (open pull request) | yes: (b), (d), (e) | |
| 1.7 | SieveMethodsAndPrimePatterns §0.11a | yes (main) | yes: Davenport, n = 1, H = 1 gives error ≤ 1 | |
| 1.7 | ActivationOfProjectedProductsPartII §4.14(e) | yes (open pull request) | yes: knots, bound, cover, gap, uniqueness | |
| 2.9 | HyperfiniteLengthCategories 2.4 | yes (board design) | yes: internal types | |
| 2.9 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes: transfer, ★ | |
| 2.9 | HyperfiniteLengthCategories 3.6 | yes (board design) | yes: [n], value map, cardinality | |
| 2.9 | HyperfiniteLengthCategories 3.7 | yes (board design) | yes: ℕˢ, ℝˢ | |
| 2.9 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes: legal elements | |
| 2.9 | HyperfiniteLengthCategories 4.10 | yes (board design) | yes | |
| 2.9 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes: closure rules | |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.1 | yes (board design) | yes: ≼, ≺ | |
| 2.9 | HyperfiniteLengthCategoriesPartII 1.2 | yes (board design) | yes: scales, moderate (d); Check on ⊥ | |
| 2.9 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes: R_G, res | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 1.2 | yes (board design) | yes: signatures | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes: length categories | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes: subobjects, dim | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes: maps, images, kernels | |
| 2.9 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes: injective, bijective maps | |
| 2.10 | HyperfiniteLengthCategories 2.5 | yes (board design) | yes | |
| 2.10 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes | |
| 2.10 | HyperfiniteLengthCategories 4.10 | yes (board design) | yes | |
| 2.10 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes | |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.6 | yes (board design) | yes: (a), (b) | |
| 2.10 | HyperfiniteLengthCategoriesPartII 2.7 | yes (board design) | yes: (d) small types | |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes: (b) residue sums | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes: (c) rank–nullity | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 4.16 | yes (board design) | yes: (d) ⋁U ≤ W | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.19 | yes (board design) | yes: (b) with a constant score | |
| 2.10 | HyperfiniteLengthCategoriesPartIII 5.20 | yes (board design) | yes: (a)–(c); second and third bounds of (c) | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.7 | yes (board design) | yes: modularity | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (board design) | yes: (a) D increasing in its first argument | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes: (c) | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes: (b) f(U ⊓ f⁻¹V) = f(U) ⊓ V, (c) | |
| 2.11 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes: (b) | |
| 2.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes: (b) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 2.8 | yes (board design) | yes: (a) D(U, V) ≤ dim U | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.9 | yes (board design) | yes: (c) U ≤ V with dim V ≤ dim U gives equality | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes: (c), (d) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes: (a) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 3.14 | yes (board design) | yes: (b) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes: (b), (c) | |
| 2.12 | HyperfiniteLengthCategoriesPartIII 4.17 | yes (board design) | yes: (c) dim ΠU = Σ dim U_i | |
| 2.30 | HyperfiniteLengthCategories 3.6 | yes (board design) | yes: the value map of [n] | |
| 2.30 | HyperfiniteLengthCategories 4.9 | yes (board design) | yes: (c) proofs are legal | |
| 2.30 | HyperfiniteLengthCategories 4.11 | yes (board design) | yes: definitions by cases | |
| 2.30 | HyperfiniteLengthCategoriesPartII 4.12 | yes (board design) | yes: (a) [n] small for moderate n | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 1.2 | yes (board design) | yes | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 2.4 | yes (board design) | yes | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.11 | yes (board design) | yes: (a) R⁻¹ and S∘R legal | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.12 | yes (board design) | yes: (a) | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 3.13 | yes (board design) | yes: (b) a bijective map has an inverse | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 4.15 | yes (board design) | yes | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.19 | yes (board design) | yes: (d) | |
| 2.30 | HyperfiniteLengthCategoriesPartIII 5.20 | yes (board design) | yes: the route of (a) | |
| 3.18 | ActivationOfProjectedProductsPartII §4.14(e) | yes (open pull request) | yes | |
| 4.20 | ApproximateNashEquilibria §3.1 | yes (main) | yes: log #J < 2kε², one-sided | |
| 4.22 | ActivationOfProjectedProductsPartII §4.14(e) | yes (open pull request) | yes: uniqueness | |

- Source locators checked against the text: every locator of the 15 sampled sections, in 28 files of OAI26lib at commit 25d68c0 (statements compared with the README), and 12 more files for 2.9, 2.30, 4.20 and the definitions `Suggested.lean` restates; none of the 40 contains `sorry` or an axiom; in OAI26TSF, Theorem 12.9 (p. 338, line 16847), Definition 12.10 (p. 339, line 16895), Lemma 12.12 and Definition 12.13 (p. 340, lines 16908, 16944), §12.4.2 (p. 341, line 16979), Definition 12.14 and the lane mass (p. 342, line 17007), the drop jh/2 with j = 3 (p. 343, lines 17079–17082). Pages and content agree.
- Library declarations opened at the pin: 25, among them `Real.abs_exp_sub_one_sub_id_le` (Analysis/Complex/Exponential.lean), `one_add_mul_le_pow` with −2 ≤ a (Algebra/Order/Ring/Pow.lean), the nine `Finset.dens` laws (Data/Finset/Density.lean, Algebra/BigOperators/Field.lean), `Int.card_Icc` (Data/Int/Interval.lean), `Nat.ModEq.eq_of_abs_lt` (Data/Nat/ModEq.lean), `LinearMap.IsIdempotentElem.isCompl` and `Submodule.prodEquivOfIsCompl` (LinearAlgebra/Projection.lean), `Nat.card_pi`, `Nat.card_prod`, `Nat.card_congr` (SetTheory/Cardinal/Finite.lean). All present; none proves a declaration of `Suggested.lean`.
- Cross-roadmap citations resolved: the 59 of the table, each section opened; prose citations SamplingFromExpandingNetsPartII §4.19(b), HyperfiniteLengthCategoriesPartII §5.14, HyperfiniteLengthCategories §0.14, ActivationOfProjectedProducts §1.1 and ActivationOfProjectedProductsPartIV §§1.1, 2.4 exist under those ids.
- Automatic checks: none failed. Dependency check: `depcheck: 155 roadmaps, 808 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, reading ContinuousRankLatticesAndFiltrationsPartIII and ActivationOfProjectedProductsPartII at their pull-request heads. Elaboration of `Suggested.lean`: seven `sorry` warnings and nothing else; no `variable`, no `set_option`, no sorry'd data. One-tactic probe (`rfl`, `simp`, `omega`, `infer_instance`, `decide`) on a copy: none of the seven theorems closes. No change outside the folder; `metadata.toml` has `core = true`.
- Filed text: 27 sections compared, with the scope paragraph and the end goal; departures: none. The filed citations of SimultaneousArithmeticRealization §§1(a) and 3 are carried by 0.28 and the filed addition to ContinuousRankLatticesAndFiltrationsPartIII §2.3 by 0.29, each as a section of this roadmap that says where it belongs. Beyond the filed text: 2.12(d), 2.30, 4.22(d), 5.26(e), 5.27(d), the Checks and the Lean file.
- Overlap check: read SamplingFromExpandingNetsPartII, GlobalAndLocalRegisters, ActivationOfProjectedProductsPartIV, RestrictionSpacesOfStations and SamplingFromExpandingNets (the other two lists are empty); nothing shared. No roadmap on main or at an open head states Up and Close, valid environments, the packing by relative rank or the product formula for frequencies; this roadmap owns them and 0.28 names the planned SimultaneousArithmeticRealization as the place they belong with.
- Downstream use: the cube obstruction 2.12(c), 7 clauses: scale → HyperfiniteLengthCategoriesPartII §1.2; signature, length category → HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; object, Sub V, End V → HyperfiniteLengthCategoriesPartIII §§3.9, 3.12, 3.13; internal stage and scenes → 1.1, 2.8, HyperfiniteLengthCategories §§2.4–2.5; R_G, res, pop → HyperfiniteLengthCategoriesPartII §2.6; legality → HyperfiniteLengthCategories §4.9; cube → 2.9. Not statable at the pins, as the module docstring says; no carrier of it is on main.
- Downstream use: reciprocity 1.3(d), 6 clauses: stage → `MixingStage`; shape → `CountShape`; move → `CountShape.IsMove`; q, x → `qFactor`, `xRise`; P, B, defect → `dialP`, `dialB`, `defectOf`; erase → `eraseAt`. Lane count 5.26(d), 6 clauses: medium → `TapeMedium`; board → `GlyphBoard`; block → `GlyphBoard.blockAt`; width, rank → `laneWidth`, `blockRank`; On → `TapeMedium.IsOn`; lanes → `CountShape.laneCount`.

Source independence: 15 passages compared with 2 sources (11 against docstrings and statements of OAI26lib, 4 against OAI26TSF at pp. 338–342); none shared beyond formulas, standard names and hypothesis lists that admit one wording. Largest share: OAI26lib, cited on all 30 Locators lines, OAI26TSF on 10 of them (30 of 40 source citations). Contents compared with the OAI26lib file tree and OAI26TSF Chapter 12: independent; the order inside each layer is forced by the *Needs:* lines (1.1 → 1.2 → 1.3 → 1.4 → 1.5 → 1.6, 3.13 → … → 3.18, 5.23 → … → 5.27), and the layers are named by their mathematics.

Research link: the headlines are steps of the OpenAI Math Release collection (OAI26TSF, 2026, §12.4.2 and Lemma 12.12, whose place the cube obstruction takes; OAI26lib EllipticRank), whose assemblies toward finiteness of Tate–Shafarevich groups take the veto of ObstructionToMixingPartIII as a hypothesis. Rests on the README's Summary and on OAI26TSF §12; no refereed source states these results.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines and notions are in openai/math, lean/OAI/NumberTheory/EllipticRank (Cube.absurd, Move.reciprocity, assign_inj, card_lane), read at commit 25d68c0; 0.29, 2.12(d), 5.26(e) are general forms of its proofs. Field: mathematics. The cited author and owner is OpenAI, not the pull request's author.

## Not verifiable

- HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and HyperfiniteLengthCategoriesPartIII were read as accepted designs on the board: they are in the merge order before this roadmap but neither on main nor in a pull request, so their section numbers are not yet fixed in the repository.
- Outside the 15 sampled sections, 2.9, 2.30 and 4.20, library files were opened only for the definitions and theorems `Suggested.lean` restates (Chip, Pitch, Price, Tuning, Rise, Laser, Funnels, Engine); the statements of FW/Ride.lean, FW/Joint.lean, Geo/Fraction.lean, Geo/Tiles.lean, Geo/Retention.lean and Geo/Frames.lean were not compared with 2.10, 3.15, 3.18, 4.19 and 5.25.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` restates definitions of OAI26lib field for field under new names (Geo/Shape, Chip, Pitch, Price, Tuning, Rise, Laser, Funnels, Engine, Assign, Medium; FW/Board). openai/math is Apache-2.0 with the copyright placeholder unfilled.
