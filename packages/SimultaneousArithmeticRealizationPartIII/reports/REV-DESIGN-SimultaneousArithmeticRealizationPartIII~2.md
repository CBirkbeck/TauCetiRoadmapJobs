<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44519#issuecomment-8057273221 -->
Review (claude) of f7dc051

Verdict: accepted

**Source independence:** 15 passages compared with 2 sources (six items of 3.17 beside OAI26TSF at the lines above; nine definitions beside the docstrings of OAI26lib), none sharing more than six consecutive words; largest share OAI26lib, on the locator line of 19 of 20 sections; contents compared with OAI26TSF (the library is a tree of files with no table of contents): independent, Layer 1 answers Theorem 8.40, Layer 2 Sections 8.3.5 and 9.5 together, Layer 3 a part of Section 9.5, and Layer 0 nothing in the manuscript.

**Research link:** The headlines are steps toward the realization theorem (OpenAI 2026, OAI26TSF Theorem 9.27), which the README's Summary names as a step of the collection's formal proofs on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README and OAI26TSF pp. 196, 260.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test, failed because both sources are the unrefereed OpenAI collection (preprint and Lean library, commit 25d68c0, read); the library declares all four headlines. Field: number theory. Authors: OpenAI, none matching the roadmap's author. Fit: serves Part V's realization theorem.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: both findings of the first round are repaired, the six small corrections and two format notes were applied, and I found no new finding in the repaired passages or in the fifteen sampled sections, which I read again beside the formal library and the manuscript. Two small corrections and one format note remain, none blocking. One matter is not the design's to settle and is put to the human reviewers: four of its suppliers are still designs under review on the board, so the section check cannot resolve the 99 citations of them until they are placed in the merge order.

## C01 — The Check of 3.14 says that the fee at a source box of half-width 1 "is not below" the allowance, which fails for a one-point alphabet

The Check "The broadening fee is small" (3.14) ends: with u = 1 the broadening "would cost up to 2·#Axis·log #Ω, which is not below s^10·base·#I". Read as a statement about every source this is not true: for a supply on a one-point alphabet (an item with e = 0, the zero letter) log #Ω = 0, and the bound 0 is below everything. What the Check means, and what is true, is that the chain of estimates of 3.14(c) no longer closes: at u = 1 it gives 2·#Axis·log #Ω ≤ 2·s^(−1)·#I·s^(−2)·s^(−1) = 2s^(−4)·#I, and 2s^(−4) > 1 > s^10·base, since base = n·#𝔇/ρ ≤ n/s ≤ s^(−1−1/10000) gives s^10·base ≤ s^(8.9999). An instance where the fee bound itself exceeds the allowance: #I = 1 and #Ω = 2 give 2·#Axis·log 2 ≥ 2·(10^6 + 6)·0.693147 ≈ 1.39·10^6 against s^10·base < 1. Say "the same estimates give only 2s^(−4)·#I, which exceeds s^10·base·#I", or give the instance.

## C02 — In the witness of the flank fee, e₁ is the unit vector at ∗, while the Check of 2.6 uses e₁ for the axis 1 of ι

The Conventions ("The flank fee") compute flankFee(e₁) = 1 and flankFee(−e₁) = 0 with "n₁ the coordinate at ∗", so e₁ there is the vector whose ∗-coordinate is 1 (the notation of PressureLawsAndTaggedPackets §2.4). The same bullet and the Check of 2.6 then write the faces ±e_i − u·e_∗ and, for ι = {1}, e₁ − e_∗, where e₁ is the axis 1 of ι; for that vector the fee is (1 + 0)/2 = 1/2, not 1. Writing the first two values as flankFee of "the unit vector at ∗" and of its negative removes the clash.

## N01 — The status line of 3.15 names the laws of products of reels by library file only

The status line of 3.15 gives DT/Family.lean (H_tuple, ht_pi) for the product laws, while its route and that of 3.16 cite PressureLawsAndTaggedPacketsPartIV §2.2 (API) beside the file. One wording in both places would be tidier.

## Verified sound

**The earlier findings, one by one.**

- F01 (signs on the four family suppliers): repaired. Conventions, "The suppliers' numbering": "Every supplier is cited by the ids of its sections, with a section sign." No unsigned citation of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealization or SimultaneousArithmeticRealizationPartII remains (searched; e.g. the needs line of 1.2 reads "ActivationOfProjectedProducts §§1.2 and 2.4"). I read the four designs at their board heads and every cited id is a heading there: ActivationOfProjectedProducts §§1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 5.12, 5.13; its Part II §§1.1–1.4, 2.6, 2.8, 2.9, 3.10–3.12, 4.14–4.16; SimultaneousArithmeticRealization §§1.1, 2.7–2.10, 3.12, 3.13, 3.15, 5.18, 5.19; its Part II §§2.3, 2.4, 2.5, 3.7. What remains is the order of acceptance (below, and for the human reviewers).
- F02 (tags on subcells in a section of its own): repaired. "### 2.20 Tags on subcells … This section belongs with the branch kernels of PressureLawsAndTaggedPacketsPartIII Layer 4 … It is clause 2.5(e), and is used by 2.7(e) and 2.8(d)." 2.5(e) reads "this is 2.20, a section of its own"; the needs line of 2.5 no longer has PressureLawsAndTaggedPacketsPartIII; 2.7 and 2.8 need §2.20; the plan has the target 2.20 with the prerequisite of its planned addition, whose entry names "2.20 Tags on subcells".
- C01: repaired ("y is a reel on (Ω, β), on the space of x … in the bullet on extensions and in (a), y is a reel on (Ω′, β)"), as the library has it (DT/Extension.lean: `Reel C Ω' β` for Extension, `Reel C Ω β` from the section on scripts).
- C02: repaired (3.17 item 1 is the formula `Σ_(steps s, places v) n_v·saving(s, v) ≤ Σ_(inputs i) ht(i)`).
- C03: repaired ("the roadmap's Lean file is to state, with `sorry`, the credit floor 1.2(f) … not statable at the pins, and the file's module docstring says so").
- C04: repaired ("the image of a station x along f being its flight along f, viewed as a map onto its range, at the configuration 0"; "for a station x and its promotion").
- C05: repaired ("The upgrade of a reel at a configuration (0.19) is not the relation Upgrade(x, y, prev, c) between desks of PressureLawsAndTaggedPackets §2.9").
- C06: repaired (Scope, Layer 0: the flight case "is stated by SimultaneousArithmeticRealizationPartII §2.4(c)"; that clause, read at its head, is for ready x, an onto f and good T, U, as the sentence says).
- N01: repaired (no sentence on the state of the repository remains). N02: repaired ("the chart of (b) is the larger chart d of the mounting … and c is its smaller chart").

**Gates.** Dependency check:

    candidate: SimultaneousArithmeticRealizationPartIII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 126 roadmaps, 582 edges, 0 problem(s)

No UPWARD or CYCLE line. Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 99 finding(s) against 0431fd4bcf84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

All 99 lines are `UNRESOLVED: … <Supplier> §<id>: no roadmap has that name`, for ActivationOfProjectedProducts (35), ActivationOfProjectedProductsPartII (32), SimultaneousArithmeticRealization (28) and SimultaneousArithmeticRealizationPartII (4). No CYCLE, HELD, NO-NEEDS or UNSECTIONED line, and every citation of PressureLawsAndTaggedPackets and its Parts II–IV resolves at the heads above, the needs line of the new 2.20 included. I do not raise the 99 lines as a finding: the first round asked for exactly this form, the cited sections exist in the four designs as submitted, and no edit of this README removes the lines; they disappear when those designs are placed before this one. This lane does not elaborate Lean, and a design has no Lean file.

**Locators.** All 509 declaration names on the locator lines exist in the named files of OAI26lib at commit 25d68c0 (searched file by file). For the sampled sections I read the signatures:

- 0.18: Extension (onto f; H and budget beside every ready z), Extension.trans, .cap, .H; Script, Play (shift by depth of y's shot = x's shot + pull of A; charge + fee), OpenScript, Scripted (port, cover, zero), Script.augment, OpenScript.price, .le_duet (z placed at depth), Scripted.budget (rolls, z ready), .cold (stocks), .extension. Agrees.
- 1.1: drop, graft, Short, Short.light, horizon_graft, tendsto_graft; Multi, pre, emit, script, Booked (twelve fields, depth_smul for all real r, hom for r ≥ 0), scripted, price, duet. Agrees.
- 1.2: Credit.floor (its proof uses only m ≤ B and tightness), Roll.budget_void, Ready.ht_void, screen, blank, Stock.blank, Echo, Iso.echo, price_screen. Agrees.
- 1.4: tariff, Coin (six fields), Chart.Colors, wrap; Good.mint, mint_range, H_wrap; value_pair; Chart.Colors.post, Coin.post; Good.mint_cast (with an estate). Agrees.
- 2.5: HazeAt, Haze; buffer (the route of (c)); haze_walls (0 ∉ N, the cone cut out exactly); Crisp, Crisp.carry, crisp_fresh (WAPI, an estate; no Galois hypothesis). Agrees.
- 2.8: Grazes; Shim; separate; trim_signal (forward world); pmix; shim_inside (0 ≤ δ ≤ 1/2); Inky; pmix_inky; Inky.discard, Inky.wash. Agrees.
- 2.9: Lit, Wash, Fits, Clear, Shade (eight fields), Shaded, Flake, stroke. Agrees.
- 2.11: dyed (WAPI, PrismAPI, Galois, ι nonempty, an estate; every hypothesis and the three parameters of the conclusion as in (a)); Dye (as (b)); numbers and dye (as (c)). Agrees.
- 2.12: Hue.lower, imageSt (the flight along the range factorization at 0), Hue.image, colored_block, Hue.upgrade; mint_shaded′ (trims and sides depending on i, one fee). Agrees.
- 2.20: W/Tag.lean, Tag.subcell (PrismAPI, Galois, cells U and V with V ⊆ U; a prism from `PrismAPI.fine v 0 1`). Agrees.
- 3.13: Starts, Initial; room, tagTrim, room_end (b ≤ 1), tagTrim_skip, room_skip, unpack; Costume, .mono, .carry (WAPI, Galois), .fit. Agrees.
- 3.14: Pallet, InStock, base_ge, recover, recover_inj, lanes, width; Source, CheapSource, axes, source (WAPI, a house). Agrees.
- 3.15: Flight (rectangle, ε^100 ≤ mass, Good), a, b, claim, ready, grazes, fee; land (WAPI, PrismAPI, a house). Agrees.
- 3.16: unit, total, Pool, cost_total, rate_total, starts (WAPI, traffic); initial (WAPI, PrismAPI, a house). Agrees.
- 3.17 and the References, in OAI26TSF: Section 8.3.4 (line 9479, p. 191), Section 8.3.5 (line 9519, p. 192; H ≥ 100, m ≥ 2, cost C·(log m)/H at lines 9523–9528), "Using the same representatives for all moduli" (line 9574, p. 193), Theorem 8.40 (line 9738, p. 196) with clause (2) (lines 9754–9757) and "Realization" (line 9769, pp. 196–197; the printed 197 stands at the page marker 197), Theorem 9.27 (line 12961, p. 260), Section 9.5 (line 13072, p. 262), "Height and entropy bounds for the inputs" (line 13104, p. 263), "Reduction to one integer tuple" and "Comparing a cyclic observation…" (lines 13301, 13332, p. 267), "Divisibility at the original center" (line 13364, p. 268). All ten items describe what stands there. The author flagged no locator as unverified.

**Pinned libraries.** Mathlib: `geometric_hahn_banach_compact_closed`, `geometric_hahn_banach_closed_point` (Analysis/LocallyConvex/Separation.lean); `IsClosed.add_left_of_isCompact` (the additive form generated from `IsClosed.mul_left_of_isCompact`, Topology/Algebra/Group/Pointwise.lean); `ZMod.valMinAbs`, `ZMod.valMinAbs_spec` (Data/ZMod/ValMinAbs.lean); `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean); `Real.log_le_sub_one_of_pos` (Analysis/SpecialFunctions/Log/Basic.lean). Tau Ceti: `Matrix.exists_nonneg_mulVec_eq_iff` (Geometry/Convex/Cone/Farkas.lean). ConvexAnalysisAndDuality §1.4 ("Linear alternatives") is on main.

**Adversarial table** (sampled sections, headlines, repaired passages).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.18, the zero script and (b) | script (0, 0, 0), x = y, κ → κ; y on Ω′ ≠ Ω | play: shift_0(cfg) = cfg + pull(0), charge + 0; (b) reads price ≤ price − 0. On Ω′ ≠ Ω the play equation has no meaning, and the standing sentence now excludes it | true | none |
| 1.1(a) | n = 0, 1; P = {κ(1) ≥ κ(0)²} | graft_0(σ, κ) = κ; P(graft_1(σ, κ)) is κ(0) ≥ σ(0)², eventually in κ for each σ since h ≤ atTop; step n → n + 1 by tick(h) = h applied twice | true for every horizon | none |
| 1.2(f) (headline) | R = ℕ, B = 0, μ = −1, r = 0; B additive, r = B(x) | hypothesis 0 ≤ 0 holds, conclusion 0 ≤ −1 fails, tightness fails (0 < n(ε − 1) − 1 is false for ε < 1); additive B: equality in the hypothesis and B(x) ≤ μ(x) = B(x) | true; tightness needed | none |
| 1.4(b), charts (repaired route) | mounting (τ, c, d, X, f) | price(mirror(c, d), T∘f∘emb_c) = price(rig d, T∘f∘emb_c∘read_c∘emb_d) = price(rig d, T∘f∘emb_d) by 1.2(c) and f∘emb_c∘read_c = f | descent is from the larger chart | none |
| 2.5(c) | the route against `buffer` and `haze_walls` | C − D closed, 0 ∉ C − D, p = t·dir(s); 0 < b < −r(p); the piece with all r < b is empty | route complete | none |
| 2.6(d) | u = 1; u = 0.1; all u > 0 | (1 − 1/√2)/2 = 0.146447 ≤ 0.25; (1 − 0.1/1.004988)/2 = 0.450248 ≤ 2.5; in general 2√(u² + 1)(√(u² + 1) + u) ≥ 2(u² + 1) ≥ 4u | fee ≤ 1/(4u) ≤ 1/u | none |
| 2.8(b), (e) | the offsets; δ = 1, 0.9, 1/2 | f(p) ≤ M < u = M + v′ − u′; f(q) < u′ − M = v from f(p∗ + q) < u′; u + v = v′ < f(r). δ = 1: 0 < a_i < 0; δ = 0.9: 0.1·e^1.8 = 0.604965 < 1 and no a_i in (1, 0.61); δ = 1/2: e/2 = 1.359141 ≥ 1 | (e) needs δ ≤ 1/2 | none |
| 2.9(a) | the zero shade; I = ∅ | side 0, fee 0, H_τ(X, 0) = 0; empty sum = 0 | consistent | none |
| 2.11(c), (d) (headline) | constants from SimultaneousArithmeticRealization §2.7 | d ≥ 10^6, #Axis = d + 6, 2#Axis ≤ 3d ≤ N ≤ n ≤ H ≤ 1/s ≤ 1/ε; log (η³)^(2#Axis) ≤ 900900·d·log(1/ε) ≤ 10^6·M² ≤ M^10000/2 ≤ N/2 for M = max(d, log(1/ε)) ≥ 10^6; (3d)(1/ε)(4/ε + 8)ε^100100 ≤ ε^100096; e^(1/ε + N/2) ≤ e^(2/ε) | holds | none |
| 2.12(a), Check (repaired) | f = id; a station and its promotion | price_c(promotion, T) ≤ price_c(x, T) by 0.19(c), so Type_x(K, g) passes; the image is a flight along an onto map at the good configuration 0, so 0.19(b) applies | true | none |
| 2.20 | n = 0; V = U; V = ∅ | branch(v)^0 is the whole ring; identity; e_∅ = 0 lies in every ideal. Route: e_V e_U = e_(V∩U) = e_V on cells and e_U(b·z) = b·e_U(z) | true | none |
| 3.13(b), (c) | N = 10^6; b = N^10; k = 2, z = −2 | room(1, 2N − 1) ≤ 3N^10/4 since (2N − 1)N^8 ≤ N^10/4 for N ≥ 8; room(N^10, 0) > N^10; 2N·s ≤ 2n^(−9999); N^8 − N^6 ≥ 16·N^(1/10000); residue of −2 in ℤ/4 is 2 | hypotheses needed as stated | none |
| 3.14(b), (c) | exponents of s; the Check at u = 1 | −1 + 20 − 2 − 1 = 16, 2s^16 ≤ s^10 ≤ s^10·base; at u = 1 the chain gives 2s^(−4)·#I > s^10·base·#I, but for #Ω = 1 the fee bound is 0 | (c) true; the Check's last clause loose | C01 |
| 3.15(b), (d) | the factor; both signs of A.e − 1/(4N) | g = 4s^20·ε^6·k ≤ 4s^18·ε^6 ≤ s^10; g + (1 − g)s^10 + 6b₀ ≤ 8s^10 ≤ s^9; s^9·s^(−3) = s^6 ≤ s^5; rate ≥ base·#r·λ·(A.e − s^10 − 2s^5) and (A.e − 1/(4N))(1 + s^10) ≤ A.e − s^10 − 2s^5 from A.e·s^10 + s^10 + 2s^5 ≤ 1/(4N) | consistent | none |
| 3.16(a), (c) (headline) | one colour, one slot, one lane | Σ unit = (n/ρ)·#r·2N·ω(c) = n·#r·2N·W = E(r); ht/Z(w) ≤ A.h, e/E(w) ≥ A.e − 1/(4N) | consistent | none |
| Conventions, witnesses | flank fee, spillage, residues | (1 + 1)/2 = 1, (1 − 1)/2 = 0; (2·0.693147 + 8)/2 = 4.693147; in ℤ/4 the classes of 3 and 2 go to −1 and 2 | true | C02 (notation) |

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.20 | PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9 | yes | yes | 4.9(a): for K Galois and a prism at (v, J), the n-th power of the kernel is generated by the image of β(i)^n; 3.7 defines prisms |
| 2.20 | PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5 | yes | yes | cells; the intersection law; lifted projections and branch; Tag |
| 2.5 | PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4, 1.5, 1.9, 2.1 and 2.4 | yes | yes | 2.4: flankFee(n) = (1 + n₁/‖n‖)/2 and the walls |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes | estates; cones and faces; fresh sector desks |
| 2.7, 2.8 | SimultaneousArithmeticRealization §3.12 | yes (board design) | yes | SKUs, In(c, τ, j) as a′·e^τ < a_j and b_j < b′, TrueOn, Fit |
| 2.12 | ActivationOfProjectedProductsPartII §§1.1, 1.2, 2.6, 2.9 and 4.16 | yes (board design) | yes | 4.16(c): multiplier pads with typed seated coordinates |
| 1.4 | ActivationOfProjectedProducts §2.4 | yes (board design) | yes | renaming of disjoint charts, (h) |
| 3.15 | SimultaneousArithmeticRealizationPartII §3.7 | yes (board design) | yes | (c): H_τ(U; f) ≤ H_(τ+{w})(…; output) + (xCap − val) + 6b·xCap under Ready and #I·k ≤ Θ |
| 3.15 | SimultaneousArithmeticRealization §5.18 | yes (board design) | yes | range [(1 − s^20)ε^6, (1 + s^20)ε^6], activation at (ε^(−100), (1 − s^10)·λ·mass(source)·log 2); (b): λ ≤ m_Z·mass(Z) ≤ (1 + s^10)λ, m_Z ≤ ε^(−5000) |
| Scope (Layer 0) | SimultaneousArithmeticRealizationPartII §2.4 | yes (board design) | yes | (c), the flight case |

**Planned additions.** Both entries have this roadmap as supplier, their owners being roadmaps still in pull requests. `calculus-of-reels`: stated in 0.18 and 0.19, whose layer opening says they belong with PressureLawsAndTaggedPacketsPartIV Layer 2 ("kits, estates and the pressure laws", the heading at that head); that roadmap has no script, scripted reel, extension or promotion as a statement (searched; it uses "promoted to a ready reel" in §§2.3 and 5.11). `tags-on-subcells`: stated in 2.20, which says it belongs with PressureLawsAndTaggedPacketsPartIII Layer 4 ("branch kernels, the tag rule and layer structures"); neither that roadmap nor PressureLawsAndTaggedPackets states the passage to subcells (searched). No `gap:` token and no "must provide" stands in the README.

**Duplication.** A search of the roadmaps on main and at the open heads for scripted reels, the credit floor, multi-scale attachments, the dye property and hazy signals found no other statement of them.

Overlap check: read ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPricesPartIII, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartX (the list of open roadmaps closest in vocabulary; the other two lists are empty); reels, tight credits, residuals, flights and traffic: PressureLawsAndTaggedPacketsPartIV §2.2, recalled here as such; nothing else shared.

Downstream use: 1.4(b), realization of a live signal (used by SimultaneousArithmeticRealizationPartIV), 9 clauses: trace and foot → ActivationOfProjectedProducts §§3.6, 3.7; live → §3.8; eventually along charts → §1.2; station → PressureLawsAndTaggedPacketsPartIV §2.2; rate and H_τ → ActivationOfProjectedProducts §§1.2(a), 4.11; tariff and p_τ → Conventions, §3.7; spectators → §5.13 with §4.9; savings and root heights → §§3.6, 1.2(a); cold descent → 1.4(a).

Downstream use: 2.11(c), (d), the dye theorem (used by SimultaneousArithmeticRealizationPartV), 10 clauses: dial and Axis(d) → SimultaneousArithmeticRealization §§2.7, 1.1; studio → ActivationOfProjectedProductsPartII §2.6; WAPI → PressureLawsAndTaggedPackets §2.1; PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7; estate → PressureLawsAndTaggedPacketsPartIV §2.2; clear letters, flakes, stroke → 2.7(b); grazing → 2.8; rectangle → PressureLawsAndTaggedPacketsPartIV §5.10; shaded → 2.9; N, ε → SimultaneousArithmeticRealization §2.7.

Downstream use: 3.16(b), (c), the initial supply (used by SimultaneousArithmeticRealizationPartV), 7 clauses: theater → SimultaneousArithmeticRealization §2.9; house → §3.15(d); item → §3.12(b); shard and Pair(r) → §2.8; pile → SimultaneousArithmeticRealizationPartII §2.5(a); lift → SimultaneousArithmeticRealization §3.13(a); costume → 2.7(c).

No Lean file exists at the design stage. Of the four headlines the credit floor is statable from Mathlib alone and is the one the design plans to state; the other three rest on carriers of other roadmaps, as the Conventions say.

**Completeness.** Every section has its hypotheses, a locator line, a status and a needs line; the plan's 22 targets agree with the 19 sections that state targets (the credit floor, 2.11(d) and 3.16(c) are split targets; 3.17 states none). The layers are the roadmap's own: 1.1 needs 0.18 and 0.19; 2.7 and 2.12 need 1.4; Layer 3 needs 2.6–2.12; 2.20 needs no section of this roadmap and stands at the end of its layer. The README has no machine path, pull-request number or process word.

Source independence: 15 passages compared with 2 sources (six items of 3.17 beside OAI26TSF at the lines above; nine definitions beside the docstrings of OAI26lib), none sharing more than six consecutive words; largest share OAI26lib, on the locator line of 19 of 20 sections; contents compared with OAI26TSF (the library is a tree of files with no table of contents): independent, Layer 1 answers Theorem 8.40, Layer 2 Sections 8.3.5 and 9.5 together, Layer 3 a part of Section 9.5, and Layer 0 nothing in the manuscript.

Research link: The headlines are steps toward the realization theorem (OpenAI 2026, OAI26TSF Theorem 9.27), which the README's Summary names as a step of the collection's formal proofs on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README and OAI26TSF pp. 196, 260.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test, failed because both sources are the unrefereed OpenAI collection (preprint and Lean library, commit 25d68c0, read); the library declares all four headlines. Field: number theory. Authors: OpenAI, none matching the roadmap's author. Fit: serves Part V's realization theorem.

Filed text: 24 sections compared (17 numbered sections and 7 unnumbered paragraphs of board issue 41549); departures: none.

On the filed text: the filed §5(e) is carried whole in 2.20, with 2.5(e) pointing to it; the filed reel vocabulary has y on (Ω, β) for plays and scripts and on (Ω′, β) for extensions, as 0.18 now does; the filed "Part II §4(b)" for inlets and traffic follows its text to PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3(a), which SimultaneousArithmeticRealizationPartII §2.4 itself cites for them; statuses are as filed. Beyond the filed text and checked above: Layer 0 made precise, 1.1(a) for every horizon, 1.2(f), 2.6(d) with 1/(4u), 2.11(a) for any nonempty ι, 2.11(d), 3.16(c).

## Not verifiable

- Nothing was built: the library was read as text, so "proved in the collection's Lean development" was checked as "a declaration with a proof term stands in the file", not by elaboration.
- The four family suppliers were read as designs submitted on the board; they may still change before they are accepted.
- The Check "A root symbol" of 1.4 rests on a Check of ActivationOfProjectedProducts §4.11 that I did not recompute.
- Ownership against open pull requests was checked by search over the open heads and by reading the five closest roadmaps, not by reading all open roadmaps.

Automatic checks set aside as false positives: none (the 99 unresolved citations are true of the merge order as it stands and are put to the human reviewers).

## Source issues

- none

## For the human reviewers

- Order of acceptance: ActivationOfProjectedProducts, its Part II, SimultaneousArithmeticRealization and its Part II are designs under review, absent from the merge order; this design's 99 citations of them resolve only once they are placed before it.
- Ownership: PressureLawsAndTaggedPacketsPartIV §§2.3 and 5.11 speak of a reel "promoted to a ready reel", while promotion is defined only in this roadmap's 0.19; a maintainer may prefer the calculus of reels there.
- Licence: both sources are the openai/math repository (Apache-2.0, machine-written, unrefereed); the README restates the library's definitions closely by necessity, with no sentence reproduced.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f7dc05126c0775a0e7bff4bc2c62c40c1fb13515", "job": "REV-DESIGN-SimultaneousArithmeticRealizationPartIII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
