<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47399#issuecomment-8112708951 -->
Review (claude) of 22b50b0

Verdict: accepted

**Source independence:** 22 passages compared with 3 sources (the 17 Locator blocks with the declarations and docstrings of OAI26lib, and five passages of the comparison section with OAI26TSF §§16.4.2, 16.4.3, 16.4.5 and 17.3.2 and OAI26BSD §3.7), none shared (longest common run four words, "modulo the digit precision", OAI26TSF line 22606); largest share OAI26lib, 17 of 29 locators; contents compared with OAI26lib (a library of modules, no table of contents: the sections correspond to its files as the filed text assigns them, in the order the Needs lines force) and with the contents of OAI26TSF (its §16.4.2 ↔ 1.11, §16.4.3 ↔ 1.1–1.9, §16.4.4 ↔ 2.12–2.15, §16.4.5 ↔ 2.16–2.17, §17.3.2 ↔ 1.8–1.9: neither in order nor one to one): independent.

**Research link:** the stability, covariance and length statements (1.9(d), 1.11(d), 2.15(e), 2.16(d)) are the formal form, in OpenAI's 2026 library (OAI26lib, Rebase/Approx, Sky, Glaze, Ratio), of the proof of Theorem 16.13 of OAI26TSF (OpenAI, 2026), §16.4, which the README's consumer chain places under the rank and finiteness results; rests on the README and the opened sources.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried”, covers the unrefereed OpenAI formal collection and its research fit here. The subject is algebra and arithmetic geometry; the binding headlines and central notions are in that collection. The added semilocal theorem is in Vaserstein, Compositio Mathematica 74(2) (1990), p. 158. Ordinary ring theory connects directly to the pins.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding of the round-2 review (supplier sections cited without a sign on the Needs lines) is repaired, and this round found no false statement, no missing hypothesis and no unowned prerequisite. All fifteen sampled targets, and 1.6 with them, agree with the declarations of the formal library at their locators, every cited supplier section was opened and states what is used, and the finite computations behind the Checks were redone. There are five small corrections and three format notes, none blocking.

## C01 — The Needs line of 1.2 omits the section page, which its statement assumes

A reader who schedules 1.2 from its Needs line does not learn that it rests on the section page. The statement of 1.2 (line 120) begins "Let z satisfy ColdPage and SectionPage", and its route pushes pins by vx, the section maps that RestrictionSpacesOfStationsPartIII §1.3 has only under the section page; SectionPage is RestrictionSpacesOfStationsPartII §3.8, and the Needs line (line 126) lists "RestrictionSpacesOfStationsPartII §§1.2, 3.9, 3.12 and 3.13". The roadmap-level edge exists already, so nothing is ordered wrongly; the section-level list is one id short.

Write "RestrictionSpacesOfStationsPartII §§1.2, 3.8, 3.9, 3.12 and 3.13" on the Needs line of 1.2, in the Dependencies paragraph of Layer 1 (line 394) and in the prerequisites of target 1.2 of the plan.

## C02 — The sentence on formal statements says every other statement is about plates and length categories, which 1.8(a) and the first sentence of 1.9(c) are not

The bullet "Formal statements" of the Conventions (line 71) says that, 1.4(a) and 1.4(a′) aside, "the other statements are about plates, internal types, scales and length categories", and that the module docstring names them as not statable. The Scope section of the same README (line 607) says the opposite of four of them: "Statements 1.4(a)–(c), 1.4(a′), 1.8(a) and the first sentence of 1.9(c) are about commutative rings, number fields and abelian groups". Statement 1.8(a) uses a finite nonempty set, an additive commutative group and natural numbers only, and the first sentence of 1.9(c) a number field and a ring map into ℂ_p, which the pinned Mathlib has as `PadicComplex` (Mathlib/NumberTheory/Padics/Complex.lean). An implementer who follows the bullet would write a docstring that calls statable statements not statable.

Restrict the sentence to what it is true of: "The four binding headlines and suffix saturation are about plates, internal types, scales and length categories, …". Whether 1.8(a) is then stated in the Lean file is the package's choice of headlines; the bullet should not close it by a false reason.

## C03 — The consumer paragraph says Part VII cites sections of this part, while Part VII's accepted design states them itself

The bullet on RestrictionToSynchronizedIntervalsPartVII under "Downstream consumers" (line 602) says that it "cites 1.1, 1.1(c) and 1.1(d) … and 2.17(b)", and that "1.3 reaches it through 2.17(b)". The accepted design of RestrictionToSynchronizedIntervalsPartVII on the board cites no section of this part by id. It states what it uses in its own §§0.27 and 0.28, each opening with "This section belongs in RestrictionToSynchronizedIntervalsPartVI", under the family's names (toll, row, shadow, spread_b), and its §0.27 defines wind₂ and states the identity of 1.3(b) directly (its clause (e)), so 1.3 reaches it there and not only through 2.17(b). A reader who looks in Part VII for the citations this bullet lists finds none.

The smallest change: write "uses" for "cites", and add that Part VII states these, with the names of the rename table of the Conventions, in its §§0.27 and 0.28. The ownership is not in doubt (Part VII says the sections belong here); once this part is ported, Part VII's package replaces those two sections by citations.

## C04 — The contract for HyperfiniteLengthCategoriesPartII §4.13(e) describes only the increasing half, and two routes use the other

The contract bullet (line 639) reads "§4.13(e) (a legal family on ℕˢ that increases on [0, n], n moderate, has f(0) ≤ f(n))". The first step of the route of 1.6(b) and the route of 1.7(a) use the other half: a family that does not increase has f(n) ≤ f(0). The supplier states both ("f(i + 1) ≤ f(i) for all i < n gives f(n) ≤ f(0)"), so nothing is unsupported; the contract's description is short of what is consumed. Add "and, if it does not increase, f(n) ≤ f(0)".

## C05 — The last comparison names Part V without the section the filed text cites

The filed text (board issue 42332, §18) says the restriction of a predicate to a subquotient "is compared in Part V §1". The design (line 598) says it "is compared in RestrictionToSynchronizedIntervalsPartV", without a section. The section exists: it is RestrictionToSynchronizedIntervalsPartV §1.1, and that roadmap's consumer paragraph names 1.1 as the place of this comparison. Write "RestrictionToSynchronizedIntervalsPartV §1.1".

## N01 — "Filed as" and "the filed names" in the rename table (lines 44–46) describe how the text came about; "the family's name" says the same and does not date.

## N02 — Five Checks cite a supplier section their section's Needs line does not list (1.1: RestrictionSpacesOfStationsPartIII §1.4 and HyperfiniteLengthCategoriesPartIII §3.13; 1.6: HyperfiniteLengthCategoriesPartIII §2.22; 2.13: the hot page; 2.15 and 2.16: RestrictionSpacesOfStationsPartIII §2.12). Say "used by the Check only" there, or list them.

## N03 — Two loose references: the route of 2.16(b) (line 538) names "HotPage (19)–(20)" where only clause (20) is applied; and the Check of 2.13 on the largest cut (line 459) uses HotPage (1), so it holds for live s, p in the menu and a valid m, while 2.13(d) is for any s, p and m. One word each settles them.

## Verified sound

**The round-2 finding.** F01 (P2), bare supplier citations: repaired. The Needs line of 1.1 now reads "HyperfiniteLengthCategoriesPartIII §§2.6, 2.7, 2.8, 3.9 and 3.12; RestrictionToSynchronizedIntervalsPartIV §3.7; RestrictionToSynchronizedIntervalsPartV §§2.7 and 2.9", and the same form stands on the 17 Needs lines and the 17 lines of the two Dependencies paragraphs (34 lines read; none has a singular sign before a list, a bare id after a roadmap's name, or a shorthand for another roadmap). The repair changed citations only; I reread every passage it touched for the mathematics around the citation, and the pattern does not recur elsewhere in the README. The plan's prerequisites carry the same signed ids (18 targets, 33 tests, `gaps` empty). The three other findings of round 1 (the domain in the finite-quotient contract, the hypotheses of 1.8 in the plan, valid modes in the power headline) stand as repaired: line 625 has "commutative integral domain", the plan's 1.8 has "W finite and nonempty", "κ > 0" and the grade condition, line 10 has "For a valid mode m".

**Sources, the seeded sample.** I opened the 21 files of OAI26lib at commit 25d68c0 that the Locator lines name and compared each declaration, with its `variable` and `include` lines, with the statement here. All fifteen sampled targets agree, and so does 1.6 (read in full).

| Target | Declarations read (OAI26lib, line of the extraction) | Hypotheses compared; result |
| --- | --- | --- |
| 1.1 | Toll.lean: codim_ker 22, toll 28, toll_ker 30, toll_image 34, row 56, row_ker 58, air 66, row₂ 70, Sync.row 81, row_sync 91, fly₂_branch 131 | sign y − f∘x; (c) width x, wide y, CheapB, live s; (d) both wide, FliesB canon→canon, p in the menu. Agrees; the library's chosen air is the stated instance |
| 1.2 | Shadow.lean: shadow 21, MM_push 31, shadow_push 47 | ColdPage, SectionPage, live s, Pass(x, x′, 1), Pass(y, y′, P), CheapB; TrayPage and menu for the push. Agrees |
| 1.3 | Wind.lean: wind₂ 21, flies_cleared 28, air_vertical 36, wind₂_zero 44, wind₂_add 48, wind₂_deep 54, exists_stop 81 | (a) every slot, OkLocal; (c) bar² ≤ fare(p, e) gives vanishing at e + e; (d) the witness is 2k with bar³ ≤ k ≤ bar³ + 1. Agrees |
| 1.4 | SQ/Units.lean: two_units 22, finite_trunc 55, trunc_lift 64, agrees_quo 93; SplitKit.lean: trunc_entry 22 | finite commutative ring, IsUnit 2; N > 0; bound log n_K + cost + log N; exponents (n + d)·log p. Agrees; (a′) is this roadmap's, as said |
| 1.5 | SplitKit.lean: fieldCost 39, peelCost 41, liftPow 44, Peels 54, peel_step 58, peel_chain 87, cheap_peel 101 | peelCost = (log|L|ₕ + fieldCost + (n + d)·log p)/n; (b) rooted, menu, load d-moderate. Agrees |
| 1.6 | Global.lean: leak_pad 27, winddown 33, branch₂ 73, Sync.branch₂ 83, Sync.ver₂ 123 | g(V) ≤ V, p(0) = id, p(i + 1) = p(i)∘g, p(n) = 0, legal p and f. Agrees |
| 1.7 | Count.lean: flies_mask 24, count₂ 34, flies_nat 38, count₂_one 45, count₂_add 49, count₂_stable 57, count₂_inj 74, count₂_sub_inj 89 | stability for G-moderate i and every subobject; injectivity for moderate i > 0 and for distinct moderate i, j. Agrees |
| 1.8 | Arbor.lean: Card 24, table 29, grow 39, Leaf 89, size_leaf 95, OKs 110, Params.grow 117; TreeZero.lean: tree_zero 22, depth, degree 45–46, room 80, modest 91, small 95, Arbor.zero 105 | W finite and nonempty, |W| ≤ 2^l; 0 < r for the size bound; w(i) + 1 < res|J|ₕ, w(c(t)) = w(i) + 1, legal w and f. Agrees |
| 1.9 | Worlds.lean: cleared 42, cleared_line 50, cleared_branch 66, cleared_worlds 76; Approx.lean: approximate_digit 18, approximate 34, Sync.cleared 53 | ‖v x‖ ≤ 1 in the digit step; OkLocal alone in the final statement, no hypothesis on ramification. Agrees |
| 1.10 | Rectangle/Fly.lean: changeY_self 29 to dim_powY 178 | HotPage, live, menu, valid modes; FlightPage where the README says; verY_twist for valid twist; dim_powY for d-moderate load. Agrees |
| 1.11 | Sky.lean: liftBill 21 (gapBill s p n m, the modes reversed as here), seat_liftBill 23, Sky 35, sky_cleared 43, sky_pow 47, sky_res 52, climb 58, fly_sky 79, twist_pow 84, Sync.fly 92 | Agrees |
| 2.12 | HX/BarSaturation.lean: suffix_index 24, ker_suffix 34, preimage_suffix 45, saturation 66, saturated_preimage 89, tiling 98 | equal lengths and masses; c < B for saturation only. Agrees |
| 2.13 | Spread.lean: spread_anti 22, spread_roll 32, restrict_bot 46, mass_bottom 51, empty_sync 54, spread 69, amount_nonneg 74, split_spread 78, exact_if_spread 101 | V ⊓ Q ≤ R; u ≤ v, d ≤ B; (c) live, menu, valid, SplitCell; (d) any s, p, m. Agrees |
| 2.14 | Joint.lean: free_projected 25, sub_saturation 36, ratioBands 58, bands 64, half_joint 75, arc_free 96, joint 110 | P(U) ≤ U; c < B; Slim, SliceOK; x = (s.t + t.t)·log p; minus sign on hi. Agrees |
| 2.15 | Layer.lean: res_lo_ker 24, res_lo 38, layer 62, free_layer 72, angle 91, layer_gap 100; Slope.lean: slope_interval 18, low_slope 49; Glaze.lean: angle_bound 23, glaze 69, glaze_mono 73, hi 84, dim_glaze 93 | same band (w.I = s.I) for the stratum and the gap; the quadratic error term. Agrees |
| 2.17 | CropGap.lean: crop_gap 23, wind_gap 63 | S = Im_d(X), Mounts(f, g, π, π), L ≤ U; Seat e. Agrees |

Target 2.16 was not in the sample; I read Ratio.lean (tilt 26, pow_half 50, res_pow 56, change_half 63, ratio_bound 78, pow_cost 116) because the headline rests on it, and it agrees. None of the 21 files contains `sorry` or an `axiom` declaration (text search), as the README says; nothing was built. The manuscript locators of the comparison section hold: OAI26TSF Theorem 16.13 on p. 443 (line 22096), §16.4 on p. 451 (22502), §16.4.2 p. 451 (22523), §16.4.3 p. 452 (22567) with the unramified step on p. 453 (22607), §16.4.4 p. 453 (22629), §16.4.5 p. 455 (22712) with the cokernel of a power on a subband (22726), §17.3.2 and Theorem 17.15 p. 467 (23331–23332), the replacement of variables p. 469 (23435), §18 p. 476 (23772); OAI26BSD §3.7 p. 86 (4246), Theorem 3.80 p. 102 (5046), §3.7.5 p. 103 (5068). No author-flagged unverified locator exists.

**Adversarial pass.** Finite abelian 2-groups with ρ_t = multiplication by 2^t and dim = log₂ of the order model the statements about rolls; D(A, B) = dim A − dim(A ∩ B). All counts are mine.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Convention, sign of the graph defect; 1.1(a) | ℤ/3, f = x = y = id | (1, 1) ↦ 1 − 1 = 0; with the plus sign 1 + 1 = 2 ≠ 0. Kernel = diagonal, 3 elements | holds | none |
| 1.1(c), wide y needed | x = y = 0 | image ⊥ of dimension mass(U)·res 0 = 0 against mass(U)·res μ_s > 0 | hypothesis needed, stated | none |
| 1.2 | A = 2, P = 2 over 𝔽₃, pin (1, 2) | v = Au: 2 = 2·1; pushed pair (1, 1) and PA = 1: 1 = 1·1 | holds; the target family is vert(P)·A | C01 (Needs) |
| 1.3(c)–(d) | k = ⌈bar³⌉, e = k·n | fare(p, e) = k·log p ≥ bar³/2 ≥ bar² as bar ≥ 2; at e = 0, bar² ≤ 0 fails and wind₂(0) = id | holds; the vanishing index is 2k | none |
| 1.4(a) | ℤ/N, 1 ≤ N < 80; the route's u in ℤ/45 | every residue a sum of two units for exactly the 40 odd N; in ℤ/4 the sums are {0, 2}; u and a − u units for 45 of 45 residues | holds | none |
| 1.4(a′) | 𝔽₄; ℤ/3 × ℤ/5 × ℤ/9; 𝔽₃[X]; 𝔽₂; the zero ring | sums of two units cover 135 of 135 elements; in 𝔽₃[X] such sums have degree ≤ 0, X has degree 1; in 𝔽₂, 1 + 1 = 0 ≠ 1; in the zero ring 0 = 0 + 0 with 0 a unit | both hypotheses needed, both stated | none |
| 1.4(b)–(c) | K = ℚ, N = 10, class of 37; N = p^(i+j) | lift 7, log 7 ≤ log 10; x − a = p^i·(p^j·b) | holds | none |
| 1.5 | A = 0; the four terms of peelCost | C = F = 0: 0 = 0 + liftPow(p, n, 0), htB 0 = 0 ≤ peelCost; (n + e)·log p/n = log p + load(e)·log p | holds | none |
| 1.6(b), g(V) ≤ V needed | K², g(e₁) = e₂, g(e₂) = 0, V = K·e₁, f(1) = e₁, f(0) = g∘f(1) | each step is t + g∘f(i + 1) with t(U) ≤ V, yet f(0)(U) = K·e₂ ⊄ V; g(V) = K·e₂ ⊄ V | hypothesis needed, stated | none |
| 1.7 | additivity; i = p^(k·n) | count₂(0) = count₂(0) + count₂(0) gives 0; count₂(i) − count₂(j) = ±count₂(|i − j|); count₂(p^(k·n)) = wind₂(k·n) = 0, not injective, and log of p^(k·n) is k·n·log p, not moderate | moderation needed, stated | none |
| 1.8(a) | 45 trees, λ ≤ 3, 1 ≤ |W| ≤ 2^λ, κ ≤ 3, integer data | 585 nodes, each constant at level λ or with b, m and children b + t·m; Card(2, 3) = 1 + 3 + 9 = 13 ≤ 27 | holds | C02 |
| 1.8(c) | ω = (1, 2), J = [1], f = (1, 0); the route | step at i₀: 0·1 ≤ 0, yet f(i₀) = 1 > 0, and ω(i₀) + 1 = 2 < 1 fails. Route: (ω + 1)(N − 1)f ≤ N·ω·f gives N ≤ ω + 1 | bound on |J| needed, stated | none |
| 1.9(c) | x = 1/2, p = 3, e = 1 | 1/2 = 2 + 3·(−1/2), |−1/2|₃ = 1; 1/2 = 1 + 3·(−1/6), |−1/6|₃ = 3 | holds; real rounding fails | C02 |
| 1.9(b), the pencil | S = X = K₂(U), z = fly₂(mask σ), n = 0 | A + z∘B = cleared(f(j)); supplier's (d) reads (#I − 1)·F(j) ≤ Σ_t F(c(t)) | hypotheses of the supplier met by 1.7 and AirPage (6) | none |
| 1.10(d) | e = 0; HotPage (22)–(23) | cost(twist(m, e)) = cost(m) − unit·res(fare·ν_s), so dim range changeY = B·unit·res μ_s − unit·res(fare·ν_s); at e = 0 this is dim Y | sign agrees with the supplier's page | none |
| 1.11 | m′ = m; e = 0 | gapBill(s, p, m, m) = step(p, toll(s, p)) ≥ 0, liftBill ≥ sepBill = 2·ord(s)·⌈diff(p)/log p⌉; twist by 0 gives K_m = K_m | holds | none |
| 2.12(a) | all 256 endomorphisms of (ℤ/4)², t = 0, …, 3 | 1024 equalities; 526 kernel inclusions with 2^c·Y ≤ range f | holds | none |
| 2.12(b) | the same maps, 15 subgroups, free sub-bars of mass 0, 1, 2 | 5156 preimage inclusions, 22196 tilings, 2340 saturations at c < β; at c = β, 252 cases with f(U) ≠ V ⊓ range f | c < β needed for saturation only, as stated | none |
| 2.13(a) | all U ≤ V, Q, R in (ℤ/4)² | 7910 inequalities with V ⊓ Q ≤ R; 3094 failures without it; 621 rolled cases δ·(v − u) ≤ D(V, Q) − D(U, Q) | hypothesis needed, stated | none |
| 2.13(d) | spans (⊥, U) and (U, V) | mass(U)·k ≤ D ≤ unit·k − (unit − mass(U))·k = mass(U)·k; no division | holds | N03 |
| 2.14(a) | (ℤ/4)², U = ⟨(1, 2)⟩, P the second projection | U free of mass 1; P(U) = {(0, 0), (0, 2)} of length 1, P(U) ⊄ U, ρ₁ of it is 0 | P(U) ≤ U needed, stated | none |
| 2.14(d) | masses | x·share = (s.t + t.t)·ℓ = μ_s + μ_t on both sides; c = B/2 < B | holds | none |
| 2.15(c)–(d) | f(x) = (γ − C)·x; the identity of the step | linear error admits f with f(a′) − f(a) < γ·(a′ − a); (t.t − δ)·(log p/t.b)·δ·ℓ_t = δ·log p·μ_t/t.b − δ²·ℓ_t·log p/t.b | quadratic error needed, stated | none |
| 2.15(e) | largest cut | dim Lens = unit·res(s.t·ν_t·log p), which is LensPage (3) | consistent with the supplier | none |
| 2.16(a) | 53 endomorphisms of (ℤ/4)² in triples with g∘h = h∘f | 6588 equalities with the three half-bar conditions; 15585 failures when Im₁(Y) ⊄ range h; f = id, g = 2, h = 0: 1 ≠ 0 | all three conditions needed, stated | none |
| 2.16(d) | e = 0; largest cut | 0 = 0; dim Y − rank powY = unit·res(fare·ν_s), which is 1.10(d) | holds | N03 |
| 2.17(a) | (ℤ/8)², δ = 1, 2, S = Im_δ, π : S → S/2S, 300 random f, free U, L ≤ U | 10264 inequalities, no failure; the identity D(A, A′ ⊔ C) = D(A, C) − D(A′, C) for A′ ≤ A | holds | none |
| 2.17(b) | e = 0 | fare = 0 and D(K₂(U₁), K₂(U₀) ⊔ Y₂) = 0 | holds | none |

I followed the written routes of 1.1(d), 1.3(c), 1.6(b)–(c), 1.7, 1.8(c)–(d), 1.9, 1.11, 2.12–2.17 step by step against the supplier clauses they name; each step is a target here, a named supplier clause or a pinned declaration. The generalisation from the library's chosen air to every air α with AirPage(α) uses the air only through the clauses (2)–(9) of the air page, as the README says.

**Pinned declarations opened.** Mathlib at 9a422c5: `Finite.exists_ne_map_eq_of_infinite` (Mathlib/Data/Fintype/Pigeonhole.lean, line 75); `exists_max_ideal_of_mem_nonunits` (Mathlib/RingTheory/Ideal/Nonunits.lean, 59, for a commutative semiring); `isArtinian_of_finite` and the instance `Finite (MaximalSpectrum R)` (Mathlib/RingTheory/Artinian/Module.lean, 116 and 516); `Ideal.IsMaximal.coprime_of_ne` (Mathlib/RingTheory/Ideal/Maximal.lean, 75); `Ideal.isCoprime_iff_sup_eq` (Mathlib/RingTheory/Ideal/Operations.lean, 726); `Ideal.quotientInfToPiQuotient_surj` (Mathlib/RingTheory/Ideal/Quotient/Operations.lean, 221, pairwise coprime ideals); `Ideal.finiteQuotientOfFreeOfNeBot` (Mathlib/LinearAlgebra/FreeModule/IdealQuotient.lean, 45, under `[IsDomain S]` of line 27, free and finite over ℤ, I ≠ ⊥); `NumberField.Embeddings.card` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean, 61); `NumberField.house` (Mathlib/NumberTheory/NumberField/House.lean, 40, the maximum itself). All exist with the hypotheses the README gives.

**Duplication.** Neither pinned library states that every element of a semilocal ring without residue field 𝔽₂ is a sum of two units (searched Mathlib and Tau Ceti for the statement by object: sums of two units, `IsUnit` of summands; the Tau Ceti hits are p-adic unit groups). The one roadmap text on main that mentions a sum of two units (RiemannHypothesisForDirichletLFunctions, HodgeTateLatticesAndLubinTateLogarithms §3.6) uses it for particular coefficient rings and does not state the theorem. The objects of this part (graph defects and relation maps, shadows, the winding and counting maps, interpolation trees, cleared actions, the sky, suffix saturation, spreads, the joint image, the lens binding, the power cost) occur in no roadmap on main and in no open roadmap pull request. RestrictionSpacesOfStationsPartV has "winds" (families of units at an atlas, its §2.8) and "joint lattices" of stamps (its §4.17): other objects under similar words. The accepted board design of RestrictionToSynchronizedIntervalsPartVII restates part of this roadmap in its §§0.27–0.28 and says there that the sections belong here (C03): one owner, this roadmap.

Overlap check: read RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartV, RestrictionSpacesOfStationsPartVI (the open list; the two other lists are empty); nothing shared: rolls, free bars, projectors and reductions are RestrictionSpacesOfStations', the pages, air, drips and mounts Part II's, Sync, Rooted, spans and the flight calculus Part III's, and this roadmap cites each.

**Suppliers.** Every Needs line and both Dependencies paragraphs were read, and each cited section opened: the four open roadmaps at the heads of the pull requests that add them, the seven family suppliers in their accepted designs on the board's main branch (each with an accepted review; they stand at lines 527–653 of the merge order, before RestrictionToSynchronizedIntervalsPartVII at 654). The page clauses were matched one by one: FlightPage (1)–(11), HotPage (1), (6), (12)–(16), (19), (20), (22), (23), TrayPage (1), (2), (4), (9), (12), DigitPage (3), (6), LensPage (1), (3)–(6), (10), (11), AirPage (2)–(9), SectionPage (2), ColdPage (5), (7), Sync (3), (4), (6), Rooted (1)–(3), (5), (6), (8)–(10). Each states what the route takes: for instance HotPage (20) is the half-bar inclusion of 2.16(b) with the flag term on the left, LensPage (10) is the inclusion of the stratum of 2.15(b), TrayPage (12) with tray(s, p, 0, canon) = Im_(B/2)(Y₂(s, p)) of RestrictionToSynchronizedIntervalsPartV §2.9 is the mount of 1.3(c) and 2.17(b), RestrictionToSynchronizedIntervalsPartIII §1.2(d) is the pencil inequality of 1.9(b), RestrictionToSynchronizedIntervalsPartV §2.10(a)–(d) are tight intervals, tightening and reeds as used in 2.13(c), 2.15(c)–(d) and 2.16(c), and PressureLawsAndTaggedPacketsPartIII §3.6(c) has the second sentence quoted in the contract. No citation is upward: Parts VII and VIII occur only as consumers and in the scope. `gaps` is empty and the README has no "must provide" line.

The dependency check:

```text
candidate: RestrictionToSynchronizedIntervalsPartVI is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 957 edges, 0 problem(s)
```

The section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartII (#9230 at c369113); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
sections: 56 finding(s) against 432677686cec (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 56 lines are `UNRESOLVED: … <Name> §<id>: no roadmap has that name`, for the seven family suppliers; none is a CYCLE, HELD, NO-NEEDS or UNSECTIONED line. See "Not verifiable" for why they are set aside.

**Completeness and organisation.** Every section has its statement with hypotheses, a route, a Locator, a Needs line and a Status; the Checks I recomputed are true and each tells a wrong variant apart (the table above). The two layers are the roadmap's own (stability of bindings; lengths of bindings), and the order inside them is forced by the Needs lines: 1.5 needs 1.4; 1.6 needs 1.1, 1.3, 1.5; 1.7 needs 1.3, 1.6; 1.9 needs 1.3, 1.6, 1.7, 1.8; 1.11 needs 1.3, 1.6, 1.9, 1.10; 2.14 needs 2.12; 2.15 needs 2.13, 2.14; 2.16 needs 1.10, 1.11, 2.12, 2.13; 2.17 needs 1.3, 2.16. No machine path, pull-request number, `sorry`'d data, `set_option` or LaTeX delimiter is in the README or the plan; no algorithm is planned (1.8(a) is an existence statement).

**Headlines.** Six: integral local families keep K₂(U) (1.9(d)); local covariance (1.11(d)); the lens binding (2.15(e)); the power cost (2.16(d)); sums of two units (1.4(a′)); suffix saturation (2.12(b)). At the pins only 1.4(a′), with 1.4(a), is statable among these; the four binding headlines and 2.12 need plates and length categories, which neither library has. No `Suggested.lean` exists at the design stage, so there is nothing to probe for padding; C02 concerns the sentence that will guide its docstring.

Downstream use: local covariance (1.11(d)), 5 clauses: rooted plain plates, live s, menu prime → RestrictionSpacesOfStationsPartIII §2.12, RestrictionSpacesOfStationsPartII §1.1; Sync(z, U) → RestrictionSpacesOfStationsPartIII §2.10; K_m(U) → RestrictionToSynchronizedIntervalsPartV §2.9; valid modes and Flies → RestrictionSpacesOfStationsPartII §§1.6 and 2.7; the inclusion → 1.9(d), 1.10(d), 1.11(a)–(c).

Downstream use: the lens binding (2.15(e)), 5 clauses: Pairing(s, t, p, k) → RestrictionSpacesOfStationsPartII §2.7; lo, hi, Lens and its dimension → RestrictionSpacesOfStationsPartII §3.15; K_canon(U) → RestrictionToSynchronizedIntervalsPartV §2.9; mass(U) → RestrictionSpacesOfStationsPartIII §2.10; the length → 2.13(d), 2.14(d), 2.15(a)–(d).

Downstream use: the power cost and the wind gap (2.16(d), 2.17(b)), 5 clauses: valid m → RestrictionSpacesOfStationsPartII §1.6; Seat e → RestrictionSpacesOfStationsPartII §3.12; powY and fare → RestrictionSpacesOfStationsPartII §§1.2 and 2.7; spans and amount → RestrictionSpacesOfStationsPartIII §2.12(d); the equality and the gap → 1.10(d), 1.11(d), 2.13(d), 2.16(a)–(c), 2.17(a). These are the statements Part VII's accepted design takes (its §§0.27–0.28), and they read the same there.

**Filed text.** Compared with the filed text of board issue 42332, section by section, statement, hypotheses, constants and status.

| Filed section (board issue 42332) | In the design | Result |
| --- | --- | --- |
| §1 | 1.1 | reworded (toll → graph defect, row → relation map); the chosen-air form kept as the case α = air(z) beside the form for every air |
| §2 | 1.2 | reworded (shadow → shadow₂) |
| §3 | 1.3 | same |
| §4 | 1.4(a)–(c) | same; 1.4(a′) added beside (a), which stays a target |
| §5 | 1.5 | reworded (d → e, B → A′) |
| §6 | 1.6 | reworded (p → φ, n → k) |
| §7 | 1.7 | same |
| §8 | 1.8 | reworded (table, depth, degree, l, r, w renamed); the root table's values beyond |W| fixed at 0 |
| §9 | 1.9 | same |
| §10 | 1.10 | same |
| §11 | 1.11 | same |
| §12 | 2.12 | reworded (B → β) |
| §13 | 2.13 | reworded (spread_b → spr_b, D → E) |
| §14 | 2.14 | same |
| §15 | 2.15 | reworded (layers → strata) |
| §16 | 2.16 | same |
| §17 | 2.17 | same |
| §18 | Comparison with the manuscripts | moved; the six comparisons carried with printed pages; the last citation lacks its section (C05) |

The status is as filed: every theorem of 1.1–2.17 is said to have a declaration with a closed term at its Locator, nothing built; the end goals of the filed "Why it matters" open the Summary. The citations of other roadmaps follow the filed ones to the names and section ids those texts have now (the Conventions give the rule).

Filed text: 18 sections compared; departures: none.

Source independence: 22 passages compared with 3 sources (the 17 Locator blocks with the declarations and docstrings of OAI26lib, and five passages of the comparison section with OAI26TSF §§16.4.2, 16.4.3, 16.4.5 and 17.3.2 and OAI26BSD §3.7), none shared (longest common run four words, "modulo the digit precision", OAI26TSF line 22606); largest share OAI26lib, 17 of 29 locators; contents compared with OAI26lib (a library of modules, no table of contents: the sections correspond to its files as the filed text assigns them, in the order the Needs lines force) and with the contents of OAI26TSF (its §16.4.2 ↔ 1.11, §16.4.3 ↔ 1.1–1.9, §16.4.4 ↔ 2.12–2.15, §16.4.5 ↔ 2.16–2.17, §17.3.2 ↔ 1.8–1.9: neither in order nor one to one): independent.

Research link: the stability, covariance and length statements (1.9(d), 1.11(d), 2.15(e), 2.16(d)) are the formal form, in OpenAI's 2026 library (OAI26lib, Rebase/Approx, Sky, Glaze, Ratio), of the proof of Theorem 16.13 of OAI26TSF (OpenAI, 2026), §16.4, which the README's consumer chain places under the rank and finiteness results; rests on the README and the opened sources.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions are carried”, covers the unrefereed OpenAI formal collection and its research fit here. The subject is algebra and arithmetic geometry; the binding headlines and central notions are in that collection. The added semilocal theorem is in Vaserstein, Compositio Mathematica 74(2) (1990), p. 158. Ordinary ring theory connects directly to the pins.

## Beyond the filed text

The design adds 1.4(a′) (sums of two units in semilocal rings, with a route from the Chinese remainder theorem), the form of the clauses that name fly₂ for every air α with AirPage(α), the Conventions with their witnesses, the Checks, and the supplier contracts. Each was checked above: 1.4(a′) by its route and five instances, the air form against the clauses of the air page, the Checks by computation.

## Not verifiable

- Lean elaboration: not available (this lane does not elaborate; a design has no `Suggested.lean`). Statability was judged by reading the pinned libraries.
- The formal library was read as text; nothing was built, and transitive axioms were not audited. The filed status is carried as filed.
- The counts the README reports for its own random runs (8804 and 55086 cases in 2.13, 728 in 2.16, 9000 in 2.17, 160 in 2.12) cannot be reproduced without their inputs; the table gives my own exhaustive or seeded counts for the same statements.
- The article of Vaserstein named in the Scope line was read by the round-2 review; the README does not cite it and I did not open it again. The line is carried as it stood.
- Ownership was checked against the open roadmap pull requests through the search of their heads and the five scopes named in the overlap line, not by reading all of them.

Automatic checks set aside as false positives: the 56 lines `UNRESOLVED: … <Name> §<id>: no roadmap has that name` of the section check, for HyperfiniteLengthCategories (3), HyperfiniteLengthCategoriesPartII (10), HyperfiniteLengthCategoriesPartIII (21), RestrictionToSynchronizedIntervals (1), RestrictionToSynchronizedIntervalsPartIII (1), RestrictionToSynchronizedIntervalsPartIV (2) and RestrictionToSynchronizedIntervalsPartV (18). The check reads main and the open pull requests only; these seven are accepted designs on the board, listed in the merge order before this roadmap's place, and I opened every one of the 56 cited sections there.

## Source issues

- none

## For the human reviewers

- The seven family suppliers exist only as accepted board designs. Until they are ported, the section check reports 56 unresolved citations for this roadmap; its package is best scheduled after theirs.
- RestrictionToSynchronizedIntervalsPartVII's accepted design restates part of this roadmap in its §§0.27–0.28 and says the sections belong here; when both are ported, those two sections become citations of 1.1–1.3, 1.6, 1.10–1.11 and 2.12–2.17.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "22b50b0638c8f121929a6082b519526af987b557", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartVI~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
