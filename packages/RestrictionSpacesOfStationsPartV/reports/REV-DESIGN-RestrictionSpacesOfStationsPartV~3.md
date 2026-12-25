<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45092#issuecomment-8079074879 -->
Review (claude) of 00d6e8f

Verdict: accepted

**Source independence:** 9 passages compared with 3 sources (five comparisons of the Provenance with OAI26TSF Definitions 16.5, 16.6, 16.9 and Example 16.7 and with OAI26BSD p. 105, and the statements of 1.3, 3.13, 3.16 and 4.17 with the library files, which hold Lean signatures and 79 short comment lines in all), longest shared run 5 words, a formula among them; largest share OAI26lib, 22 of 22 Locators lines; contents compared with the folder tree of OAI26lib: Layers 1–4 resemble Engine, Deck, Dock and Lens without mapping one to one (Engine/Rod is 2.7; Deck/Fog, Drizzle and Ink serve 1.2–1.4; Dock/Moored and Slack serve 1.5; Basin serves 1.5 and 2.9; Compass/Trim is 4.20; Layer 0 has no counterpart), the order is forced by the dependencies and the division into four layers is the filed one: independent.

**Research link:** README Summary and OAI26TSF §16.1: the volumes, berths, depths and node lengths are the formal counterparts of the local length and lattice options (OAI26TSF Definitions 16.5, 16.9, Theorem 16.10; OAI26BSD Theorem 3.34) that the OpenAI 2026 preprints use towards rank equals order of vanishing over ℚ and finiteness of Tate–Shafarevich groups.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance: every notion of Layers 1–4 is in openai/math, folder lean/OAI (643 declarations located), unrefereed. Field: mathematics (lattices over rings, nonstandard analysis). Layer 0 rests on Mathlib alone; the rest on eight roadmaps not yet on main.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. The one finding of the earlier round, on the route of 0.23 when both ends of the band are one mesh point, is repaired, and I recomputed the repaired route, the new Check and the three Checks that were restated for a general station field. I verified the fifteen sampled sections again against the formal library and recomputed every numerical Check. There are two small corrections and two format notes, none blocking; the package stage applies them.

## Earlier findings, one by one

- **F01 (P2, the route of 0.23): repaired.** The route now reads "pt(z_α − 1) ≤ α ≤ β ≤ pt(z_β + 1), so z_β ≥ z_α − 2, with equality exactly when α = β is a mesh point", and its second case "If z_β < z_α, the sum is empty, and pt(z_α − 1) ≤ α ≤ β ≤ pt(z_β + 1) ≤ pt(z_α) gives 0 ≤ f(β) − f(α) ≤ f(pt(z_α)) − f(pt(z_α − 1)) ≤ e, the increment at z = z_α − 1 being nonnegative, so that e ≥ 0 and e ≤ 2e". On the instance that refuted the old text (δ = (log 2)/10, α = β = 2^(3/10)): z_α = 4, z_β = 2, S = ∅, and the chain reads 0 ≤ 0 ≤ log 2^(4/10) − log 2^(3/10) = δ ≤ e. The two cases now cover every pair: z_β ≥ z_α − 2 always, and S = ∅ whenever z_β ≤ z_α (a member z of S has z ≥ z_α and z + 1 ≤ z_β). The new Check "Both ends at one mesh point" is true (values in the table).
- **C01 (3.13 missing from the needs of 4.19): applied.** The `*Needs:*` line of 4.19 and the sentence for 4.19 in the Dependencies of Layer 4 now list 3.13, and the plan's prerequisites of 4.19 have it.
- **N01 (the six family suppliers without the section sign on the needs lines): disputed; the reason holds.** The six suppliers are neither in the roadmap repository nor in an open roadmap pull request, so a signed citation of them cannot resolve today, while the unsigned form with the roadmap's name before every id was shown in the earlier round to give the same edges. It stays a format note for the stage at which the suppliers are in the repository (N01 below).
- **N02 (Checks computed "with K = ℚ" and divided by area): applied differently, and correctly.** The Checks of 1.6, 2.7 and 3.12 now carry the factor [k:ℚ] and cancel it: "index q_c^[k:ℚ], so length [k:ℚ]·μ_c … the factor [k:ℚ] cancels". Recomputed below at [k:ℚ] = 1 and 2.
- **The question on 0.22 and RestrictionSpacesOfStationsPartIV §1.1: answered.** The route of 1.6 now says "At each chip the terms of (a)–(c) are the laws of lengths of RestrictionSpacesOfStationsPartIV §1.1(a) and (c), of which 0.22 is the weighted sum". I opened that section: (a) has the tower, meet, join and monotonicity laws with the non-vanishing index, (c) has len ≥ 0, additivity for X ≤ Y ≤ Z with ind(X, Z) ≠ 0 and the monotonicity of len. The sentence is true.

The repaired patterns occur nowhere else: no other route argues with extreme mesh indices (1.3(b) uses 0.23 only for a band, where α < β), and no other Check divides by area at a field fixed to ℚ (the Check of 1.2 and the witness of the Conventions are at a prism, where K = ℚ is allowed and nothing is divided by area).

## C01 — The first Check of 1.6 calls the contribution of one chip the volume

A volume is a sum over all chips, and the Check "Linking is needed in (a)" of 1.6 says "At a chip c = (v, i) … vol(C(1, 1), O) is (1/a_i − 1/b_i)·μ_c/area". That value is the term of c. It is the volume only for lands that agree away from c; for the three constant families it is the sum of these terms over all chips. The conclusion (0 + a positive number ≠ 0) holds in both readings, so nothing stated is at risk. The Check of 2.7 says it the clear way ("the terms of c in both sides"); the same four words here would settle which lands are meant.

## C02 — The route of 4.17(b) cites "2.7(c) and the powers of 2.7(a) there", and this roadmap has its own 2.7(a) and 2.7(c)

The clause "codes of distinct shifts fork, by 2.7(c) and the powers of 2.7(a) there" refers to RestrictionSpacesOfStationsPartIV §2.7 (forks: (a) powers of forking elements fork, (c) X_j and X_k fork for j ≠ k; I opened it). A reader who follows the bare ids lands in this roadmap's 2.7, rods and pens, whose clauses (a) and (c) say nothing of forks. Write "RestrictionSpacesOfStationsPartIV §2.7(c) and the powers of §2.7(a)".

## N01 — The six family suppliers are cited without the section sign on the `*Needs:*` lines and in the Dependencies paragraphs

Carried from the earlier round: form only, to be brought to the house form (`Name §id`) once those roadmaps are in the roadmap repository, together with the sentence of the Conventions that announces the unsigned form.

## N02 — Two last digits

In the second Check of 1.1, log 2/log(1 + e^(−1)) = 2.21268, printed as 2.2128; in the last Check of 1.3, (1 + err)·log(3.8/3) = 0.2533552, printed as 0.253356. Neither inequality is affected.

## Verified sound

**Dependency check** (output; a design is not in the merge order yet):

    candidate: RestrictionSpacesOfStationsPartV is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
    depcheck: 135 roadmaps, 659 edges, 0 problem(s)

No UPWARD or CYCLE line. **Section check** (output, pull-request numbers written out):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (pull request 8415 at 2c122f3)
    sections: 0 finding(s) against dde383d0208e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

This lane does not elaborate, and a design has no Lean file. The plan declares no supplier addition (its `gaps` list is empty, no `gap:` prerequisite), the README has no "must provide" line, and neither file holds a machine path.

**Supplier citations, resolved now.** The six family suppliers are designs on the board; I read each as its design stands there (RestrictionSpacesOfStations, its Parts II, III and IV, HyperfiniteLengthCategories and its Part II), and the two PressureLaws roadmaps at their open heads. All 43 cited ids exist under the subjects used: RestrictionSpacesOfStations 1.5, 1.6, 1.7; Part II 1.1, 1.2, 1.6, 2.7, 3.10, 4.18; Part III 1.2, 1.6 (and 2.7 in the Conventions); Part IV 1.1–1.5, 2.6–2.9, 3.13, 3.14, 4.15–4.17, 5.18, 5.21; HyperfiniteLengthCategories 2.4, 2.5, 3.6, 3.7, 4.9–4.11; its Part II 1.1, 1.2, 1.4, 2.6, 4.10, 4.11; PressureLawsAndTaggedPacketsPartIII §3.7; PressureLawsAndTaggedPackets §1.1 and Conventions. For the passages this round changed I read the cited clauses in full:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.6 (route, Check) | RestrictionSpacesOfStationsPartIV 1.1, 2.9 | yes | yes | 1.1(a), (c) as quoted above; 2.9(b): ind(C(k, d), O) = q^(k·d·n_K), len = k·d·n_K·μ |
| 2.7, 3.12 (Checks) | RestrictionSpacesOfStationsPartIV §4.16(d) | yes | yes | for K Galois, U acts on lat(c_X) with step m·n_K·μ and p with step m·n_K·p^(−j)·log p |
| 4.17 (route) | RestrictionSpacesOfStationsPartIV 2.7 | yes | yes | (a) powers fork, (b) the focus, (c) X_j, X_k fork for j ≠ k |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | shifts j ≤ J; e_j·μ = p^(−j)·log p; Ξ_j = p·a − u^(e_j)·b; the clause *fine* for Galois K, every v, J and ε |
| 1.1, 1.3 | PressureLawsAndTaggedPackets §1.1, Conventions | yes | yes | frames; a band is (a, b) with 0 < a < b |

PressureLawsAndTaggedPacketsPartIV names meshes (err = p^(1/N) − 1, its step 1) and panes and scanners (one pane per cell, its step 2) only inside the route of its §3.7, and its scope says they "are the library's and are not stated here"; 1.1 defines them and cites that route in prose, as the Boundaries say. The consumer RestrictionSpacesOfStationsPartVI cites nineteen ids of this roadmap (1.1–1.6, 2.7–2.9, 3.10, 3.12–3.16, 4.17–4.20); all exist.

**Library names at the pin.** Opened in the pinned Mathlib: the nine `relIndex` lemmas of 0.22 in `Mathlib/GroupTheory/Index.lean`, each under `to_additive` (`relIndex_comap` reads relIndex (comap f H) K = relIndex H (map f K), the form of 0.22(e); `relIndex_sup_left` asks normality, automatic in an additive group, as the route says; the two monotonicity lemmas ask a non-vanishing index, which linking gives); `Commensurable` and `equivalence` under `to_additive` in `Mathlib/GroupTheory/Commensurable.lean`; `Finset.sum_range_sub` as the additive form of `prod_range_div` in `Mathlib/Algebra/BigOperators/Group/Finset/Basic.lean`; `Submodule.gc_map_comap`, `map_sup`, `comap_inf`, `map_inf` (injective maps), `map_comp`, `comap_comp` in `Mathlib/Algebra/Module/Submodule/Map.lean`; `Submodule.mem_sup`, `Submodule.pi`, `sup_inf_assoc_of_le`, `IsLocalization.linearMap_compatibleSMul`, `Real.add_one_le_exp`, `Real.one_sub_inv_le_log_of_pos`, `Nat.le_ceil`, `Nat.ceil_lt_add_one` (which asks 0 ≤ a, the sign condition of 1.1(c)), `PadicComplex`. The pinned Tau Ceti uses relative indices in representation theory and states nothing of 0.22 or 0.23.

**Sources: the sample.** For every Locators line of the README I checked that each named declaration stands in the file named: 642 names, all found (the two written with a prime, in Deck/Wind.lean and Lens/Polaris.lean, are there with an ASCII prime). For the fifteen sampled sections I read the statements themselves, 84 declarations in 25 files. Hypotheses and conclusions agree with the README: `Atlas` has the fields b ≤ p^J, err ≤ e^(−n) and μ ≤ e^(−n) (1.1); `ceilDepth_over` asks 0 ≤ x (1.1(c)); `sea` and `earth` are the lanes of the crate of the pane D_c and of O (1.2); `clip` asks monotonicity on positive reals and the rate only for z with I.a ≤ pt(z + 1), under β ≤ p·α (1.3(b), 0.23); `mass_est` is log p ≤ M ≤ (1 + err)·log p (1.3(a)); `vol_add` asks Link X Z, X ≤ Y, Y ≤ Z, and `Link.mono` asks Link W Z, W ≤ X, Y ≤ Z (1.6(a), (c), 0.22); `vol_all` is (2·bar)·(multiple·bar²) under a moderate multiple (1.6(h)); `nib_le` asks integral entries and `ballast_le_nat` a natural exponent (2.8); `berth_sep`, `berth_ratio`, `berth_low`, `berth_high` are the four clauses of 3.11 for every slot and prime; `delta_gust`, `delta_ballast`, `delta_sep` are the three formulas of 3.12(a) with these signs, `altitude_clip` asks s.b ≤ b, `debt_ballast` asks load(e) moderate; `stow` compares |load(shift a)| with v(buoy), `wharf_twist` asks a valid and load(e) moderate at d and has the minus sign of 3.13(d); `visa_ok` asks OkLocal, (separated or coherent), shape a ≤ shape b and shift b ≤ shift a, `visa_sep` and `visa_ratio` are the last two clauses of 3.16(c); `LensMatch` has the fields s.b ≤ b, t.b ≤ b, 0 < k and the scaled band (4.17); `pull_polaris`, `sends_sum`, `polaris_onto`, `polaris_mono` (4.18); `joint_vs`, `slit_u`, `slit_layer`, `slab_count`, `slit_high_above`, `slit_high_below`, `joint_extra` with the inequalities of 4.19(b)–(d), (f); `trim_cancel`, `trim_preserves`, `whirl_ok`, `boost_ghost` for the notches q and q + h (4.20). The manuscript locators of the Provenance: OAI26TSF §16.1 (OAI26TSF line 21769, under the head of p. 436), Definitions 16.5 and 16.6 and Example 16.7 on p. 439 (lines 21910, 21918, 21928), Definition 16.9 and Theorem 16.10 on p. 441 (lines 21989, 22020), the slack of the power lattices at line 22013; OAI26BSD Definition 3.33 on p. 52, Theorem 3.34 on p. 53, Definition 3.81 on p. 104, and the inequality (h − nt)ℓp^(−j) ≥ lnρ on p. 105 (OAI26BSD line 5189). All as cited. The author flagged no locator as unverified.

**Adversarial table** (the passages the repair changed, the sampled sections, the headlines).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.23, route (repaired) | δ = (log 2)/10; (α, β) = (2^0.3, 2^0.3), (1.3, 1.3), (1.05, 1.9), (2^0.3, 2^0.5) | (z_α, z_β) = (4, 2), (4, 3), (1, 9), (4, 4); S = ∅, ∅, {1, …, 8}, ∅; differences 0, 0, 0.038546, 2δ = 0.138629 | all in [0, 2δ]; the bound is attained at the last | none |
| 0.23, statement and Checks | (1.05, 1.9), f = log, −1/x, −log; pt(3), pt(4) | 0.593064 − 0.554518 = 0.038546 ≤ 0.138629; 0.426065 − 0.397146 = 0.028919 ≤ 0.136711; −0.038546 < 0; 1.231144 < 1.3 < 1.319508 | true; monotonicity needed | none |
| 0.22(a)–(f), headline | ℤ: 0 ≤ 2ℤ ≤ ℤ; (4ℤ, 2ℤ, 3ℤ); (4ℤ, ℤ, 2ℤ); r = 2·, X = ℤ, Y = 4ℤ; (c) with W not inside Z; V = X + Y + Z | 0 + log 2 ≠ 0; [6ℤ : 12ℤ] = 2 = [2ℤ : 4ℤ]; log 2 against log 4 = 1.386294; r⁻¹Y = 2ℤ = rX, both sides log 2; [Y : X ∩ Y] ≤ [Z : X ∩ Z] ≤ [Z : W ∩ Z]; [V : X + Y] ≤ [Z : Y ∩ Z] | true; linking and Y ≤ X + E needed | none |
| 1.1(b)–(d) | p = 2, n = 1; μ = 1/100, b_i = 3/2, h = 1, 1.001, −1; beat | 2.21268, N = 3: 0.259921 ≤ 0.367879, N = 2: 0.414214 >; 150, 151 with 1.5015 ≤ 1.51 ≤ 1.5115, 0 ≤ −1.49 fails; 8·beat·μ ≥ 8·b_i·bn/4 = 2bn·b_i | true; h ≥ 0 needed | N02 |
| 1.2 | crates_0; K = ℚ, I a point | C(0, d) = O; index q^(8·k_A·beat) | true | none |
| 1.3(a), (d) | p = 2, N = 10; Fog(3, 3.8) | err = 0.071773, M = 0.717735 ∈ [0.693147, 0.742897]; cells 6–8 at lap 1 only, 2a_6 = 3.031433, 2b_8 = 3.732132; 0.236389 ≤ 0.215320 + 0.143547; 0.215320 ≤ 0.253355 | true | N02 |
| 1.3(b), (c) | N = 1, band (0.9, 9.5); a chip in Fog(y, r) ∩ Fog(x, y) with r ≤ xp | 1.663505 > 1.386294; p^j′·b_i < y < p^j·a_i gives j′ < j, then p^j·a_i > p·x ≥ r | true; β ≤ pα needed | none |
| 1.6(a), Check (changed) | [k:ℚ] = 1, 2; cell 1 of p = 2, N = 10 | index q_c, q_c²; length μ_c, 2μ_c; 1/a_1 − 1/b_1 = 0.062482; term 0.062482·μ_c/area both times | true as the term of c | C01 |
| 1.6(d), (f), (h), headline | Fl ≤ X, Y ≤ X ⊔ O^I; the floor | [Y : X ∩ Y] ≤ [X + O : X] = [O : X ∩ O] ≤ [O : Fl]; #I·K_p·8beat·[k:ℚ]·μ/(freq·[k:ℚ]·#L·n²) = multiple·runs(K_p)·height(8·beat); log p·multiple·(bar²/log p)·2bar | = 2·bar·multiple(I)·bar² | none |
| 2.7, Check (changed) | [k:ℚ] = 2; X = O | [lat : U·lat] = q_c² = [U·lat : U²·lat], both terms (1/a_i − 1/b_i)·2μ_c/(2·area); [O : C(e, 1)] = q_c^(2e) for every e, both terms 0 | true | none |
| 2.8(a)–(c) | r^*(ω·K); e = −1; ℓ ≠ p; M = (1/p) | {x : r(ω⁻¹x) ∈ K} = ω·r^*(K); p⁻¹·O ⊋ O; κ(ℓ) is ι of a unit; O ↦ p⁻¹·O | true | none |
| 3.11, headline | ℚ(i) at 2; ℚ(√−3) at 3; unramified; a general mode | diff = log 2, cl = 1, b_full = 3m (9 at m = 3); diff = 0.549306, ceiling 1; sepBill = 0; p^shift·B(canon) ≤ B(a) ≤ p^shift·B(ratio) ≤ p^(shift − b_full)·plain | true | none |
| 3.12(a) and Check (changed) | the three Δ; m = 1, d = 1, [k:ℚ] = 1, 2 | d·m·μ/(b_i·n²) = height·runs; e·m·log p/(p^j·b_i·n²); m²·diff/(2·p^j·b_i·n²); [k:ℚ]·μ_c·#L/(b_i·[k:ℚ]·#L·n²) = μ_c/(b_i·n²) = height_c(1)·runs(1) | true | none |
| 3.12(b), (c) | altitude of (3, 3.8); the three limits | 0.061934 against 0.070175, difference 0.008242 ≤ 0.047849; h·s.t·log(b/a), fare·s.t·(1/a − 1/b), (diff/2)·s.t²·(1/a − 1/b) | true | none |
| 3.13(c), (d), headline | e > 0; p unramified; a mode with large load | drag(a) − drag(a.twist e) = debt(p^e·B, B) ≈ fare·ν_s > 0; dep(sep) = 0; stow = canon, depth res 0 = 0 | true; the twist lowers the depth | none |
| 3.16(b), (c) | twist by e < 0; a′ = a.twist 1, A = 1; product law; the two visas of 3.11 | p^(−e)·p^e = 1; \|v(1/p)\| = p > 1; p^(a−a″)·A·A′ = (p^(a′−a″)·A)·(p^(a−a′)·A′); shift 0 ≤ sepBill and B ≤ plain | true | none |
| 4.17(a) | bands (1.05, 1.9), (2.1, 3.8), p = 2; Fog(1.9, 3.8) | cells 1–8 at laps 0 and 1; cells 0–8 at lap 1 | true | none |
| 4.18, Check | codes of positive orders | (x, y) ≠ T_c, so 1 ∉ cut(x, y) and f(x, y)·1 ∉ lat(xy) | true | none |
| 4.19(d), (e), headline | t.t·n = 5, p^k = 2; bands (1, 2), (3, 6), p = 3 | j = ⌈5/2⌉ = 3, 5 ≤ 6; ν_t = t.t/6, (log 3)/6 = 0.183102; t.t·3^(−1)·(1/1 − 1/2) = t.t/6 | true | none |
| 4.20 | q = 0; h = 0 | order min(m, max(0, 1)) = 1; each notch ghost kept | true | none |
| Provenance, item 3 | the node length of OAI26TSF Example 16.7 | t·t′·p^(−d)·log p·(1/a − 1/b) = s.t·ν_t·log p with ν_t = t.t·p^(−k)·(1/s.a − 1/s.b) | equal | none |

**Duplication and ownership.** Weighted lengths of families of submodules, the telescoping over a geometric mesh, atlases, lands and volumes are stated by no roadmap on main and no open roadmap; the one-module calculus of lengths is RestrictionSpacesOfStationsPartIV §1.1, cited, and 0.22 is its weighted form over several modules, as the Boundaries say. 1.4(a) is stated here with the sentence saying where it belongs.

Overlap check: read PressureLawsAndTaggedPacketsPartX, SimultaneousArithmeticRealizationPartIII, PressureLawsAndTaggedPacketsPartIV, ActivationOfProjectedProductsPartV and PressureLawsAndTaggedPacketsPartIII; nothing shared. Meshes of the shell, panes and scanners: PressureLawsAndTaggedPacketsPartIV names them inside one route and disclaims them in its scope, so the owner is this roadmap (1.1, 1.3). The meshing of a sector in ActivationOfProjectedProductsPartV §2.7 and the mesh of a sensor in PressureLawsAndTaggedPacketsPartX are other objects. Prisms and PrismAPI: owner PressureLawsAndTaggedPacketsPartIII §3.7, cited.

**Organisation.** The layers are named by their mathematics and the README does not say it follows a source. Their order is forced: 1.6 needs 1.1–1.5; 2.7 needs 1.6; 3.10 needs 2.9; 3.14 needs 3.13; 4.17 needs 3.10; 4.19 needs 3.14 and 4.18. Layer 0 has no counterpart in a source.

Downstream use: the permit and the cost of RestrictionSpacesOfStationsPartVI (Visa(s, a, a′, A) and dep(s, p, a); from the filed Scope and the first consumer line), 9 clauses: stamp and slot → RestrictionSpacesOfStations §1.6; lattice modes and validity → RestrictionSpacesOfStationsPartII §1.6; local family, vertical, OkLocal → RestrictionSpacesOfStationsPartII §1.2; Tax → 3.16(b); pen → 2.7; Note → 3.16(a) with RestrictionSpacesOfStationsPartIV §4.17 and the room of 3.10; berth → 3.10; the type of the permit → RestrictionSpacesOfStationsPartII §2.7; drag, stow, buoy, res → 3.13 with HyperfiniteLengthCategoriesPartII §§1.4, 2.6.

Downstream use: the node volume 4.19(e), 6 clauses: Pairing(s, t, p, k) → RestrictionSpacesOfStationsPartII §2.7; joint, freejoint → 4.17; plain(t) → 3.10; vol → 1.6; ≈ at G → HyperfiniteLengthCategoriesPartII §1.2; ν_t → RestrictionSpacesOfStations §1.6.

Downstream use: the floor volume 1.6(h), 6 clauses: menu, bar, lanes → RestrictionSpacesOfStations §1.7; hyperfinite I and # → HyperfiniteLengthCategories §3.6; Fl, O^I → 1.2; vol → 1.6; multiple → 1.6; moderate → HyperfiniteLengthCategoriesPartII §1.2. In Lean: no file at the design stage.

Source independence: 9 passages compared with 3 sources (five comparisons of the Provenance with OAI26TSF Definitions 16.5, 16.6, 16.9 and Example 16.7 and with OAI26BSD p. 105, and the statements of 1.3, 3.13, 3.16 and 4.17 with the library files, which hold Lean signatures and 79 short comment lines in all), longest shared run 5 words, a formula among them; largest share OAI26lib, 22 of 22 Locators lines; contents compared with the folder tree of OAI26lib: Layers 1–4 resemble Engine, Deck, Dock and Lens without mapping one to one (Engine/Rod is 2.7; Deck/Fog, Drizzle and Ink serve 1.2–1.4; Dock/Moored and Slack serve 1.5; Basin serves 1.5 and 2.9; Compass/Trim is 4.20; Layer 0 has no counterpart), the order is forced by the dependencies and the division into four layers is the filed one: independent.

Research link: README Summary and OAI26TSF §16.1: the volumes, berths, depths and node lengths are the formal counterparts of the local length and lattice options (OAI26TSF Definitions 16.5, 16.9, Theorem 16.10; OAI26BSD Theorem 3.34) that the OpenAI 2026 preprints use towards rank equals order of vanishing over ℚ and finiteness of Tate–Shafarevich groups.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published and personal mathematics and of importance: every notion of Layers 1–4 is in openai/math, folder lean/OAI (643 declarations located), unrefereed. Field: mathematics (lattices over rings, nonstandard analysis). Layer 0 rests on Mathlib alone; the rest on eight roadmaps not yet on main.

Filed text: 21 sections compared (with the Scope, the statuses, the Conventions, the list of what is owned elsewhere and "Why it matters"), board issue 41564; departures: none. Each of §§1–20 is carried under the minor id of its filed number, clause by clause, with its status; §21 is the Provenance with its seven lines. The two filed sections this round touched are carried as filed: §6 keeps its statement (one clause added to its route, naming the laws of Part IV §1 that the filed route already uses), and §19 keeps its statement and regains §13 among its needs, as filed ("§§1, 5, 8–14, 17, 18"). The filed citations follow the texts to their present ids; the meshes, panes and scanners filed as PressureLawsAndTaggedPacketsPartIV §7(1)–(2) are stated in 1.1 with that route named in prose, since that roadmap states them only inside a route. The end goal of "Why it matters" opens the Summary. Beyond the filed text: 0.22, 0.23, every Check, the equality of the weights in 1.3(a) and the printed pages of the Provenance.

## Not verifiable

- The six family suppliers are designs on the board, not roadmaps of the repository; I read each as its design stands on the board now, and their ids may still move under their own reviews. The proofs of the supplier clauses used (RestrictionSpacesOfStationsPartIV §§4.16, 4.17, 5.18, 5.21; RestrictionSpacesOfStationsPartII §4.18) belong to those reviews; I confirmed that the clauses are stated with the hypotheses used.
- "Proved in the collection's Lean development" was checked as the presence of the declarations with their statements; nothing was built.
- The consumer InterpolationAtRetainedPlaces was not opened.
- Automatic checks set aside as false positives: the six citations listed as found nowhere (RestrictionSpacesOfStations §1.7, HyperfiniteLengthCategories §2.4, HyperfiniteLengthCategoriesPartII §1.1, RestrictionSpacesOfStationsPartII §1.1, RestrictionSpacesOfStationsPartIII §2.7, RestrictionSpacesOfStationsPartIV §1.1) resolve in the designs on the board.

## Source issues

- none

## For the human reviewers

- **Layer 0.** 0.22 and 0.23 are general forms that no source states: OAI26lib has the laws only for lands at an atlas and the telescoping only for the shell (1, p), as their Locators lines say. They follow from Mathlib lemmas.
- **Licence.** All three sources are machine-written, unrefereed files of the repository openai/math (Apache-2.0, per the manifest); the README restates definitions and statements of its folder lean/OAI throughout.
- **Suppliers.** Six of the eight supplier roadmaps exist only as designs on the board, and the merge order this review was given lists none of them; this roadmap can enter the order only after they do.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "00d6e8fd2bf366090c700c0cd640288bdfeb8402", "job": "REV-DESIGN-RestrictionSpacesOfStationsPartV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
