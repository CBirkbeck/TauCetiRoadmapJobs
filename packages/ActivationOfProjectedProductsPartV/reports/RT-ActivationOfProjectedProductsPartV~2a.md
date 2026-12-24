<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44562#issuecomment-8029967883 -->
Red team round 2 pass a (claude) of 4ed8be8

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (with OAI26TSF: the sentence of 3.15 on Definition 8.41 and its items 1, 2, 5, 6 and 7, at OAI26TSF lines 10089–10128, 10246–10254, 11061–11095, 13170–13177, 19329–19345 and 19410–19442; with OAI26lib Leak/Spirit.lean: the routes of 3.14(a), (b), (c), at OAI26lib lines 44–84), none shared beyond 6 consecutive words (the outputs "read at depth one", 3.15 first paragraph against OAI26TSF line 10100, a phrase the mathematics fixes); largest share OAI26lib, 15 of 16 Locators lines; contents compared with OAI26TSF (§§8.6, 9.5 and 14.2 against Layers 1–3, which do not run in the manuscript's order: its digits come first and its grids last): independent; of OAI26lib only Leak/Spirit.lean is in the cache, so its file tree was not compared this round (round 1, pass b, compared it and found the layers regroup its folders ACT and Hop, Relay, Leak, in an order forced by 3.11 → 2.6 and 3.14 → 1.4, 1.5, 2.9).

**Research link:** the activation inequality is one field of the data from which the formal assemblies of the OpenAI Math Release collection (OpenAI, 2026) derive the central-line statement for L-functions of elliptic curves over ℚ, rank equal to order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README Summary and on OAI26TSF Definitions 8.41–8.42, Proposition 8.43, Assumption 8.62 and §9.5, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the headlines 1.4, 1.5(e), 2.9(d), 3.14(c), carried by openai/math (commit 25d68c0; Leak/Spirit.lean read, the others as round 1 read them). Field: mathematics. OAI26TSF is an unrefereed preprint. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; one format note, not blocking. The nine remarks of round 1 (three small corrections, six format notes, two pairs overlapping) are all repaired at this head and no repair introduced an error. The full pass was run again: every statement, route inequality, Check and convention witness of `packages/ActivationOfProjectedProductsPartV/README.md` was recomputed independently (table below), with the definitions the routes rest on (blocks, Wet, good facets, valid prisms, momentum cells, dab forms, the radar, Ready, the depth rule) read in the filed texts of the family's Parts II and IV rather than taken from the README's paraphrase; the supplier sections of PressureLawsAndTaggedPackets and its Parts II–IV and of ArithmeticTensorProductFormulaPartX were opened at their open heads; every pinned library name was opened; all manuscript locators were read at their pages. `Suggested.lean` declares nothing, and nothing is statable.

Source independence: 9 passages compared with 2 sources (with OAI26TSF: the sentence of 3.15 on Definition 8.41 and its items 1, 2, 5, 6 and 7, at OAI26TSF lines 10089–10128, 10246–10254, 11061–11095, 13170–13177, 19329–19345 and 19410–19442; with OAI26lib Leak/Spirit.lean: the routes of 3.14(a), (b), (c), at OAI26lib lines 44–84), none shared beyond 6 consecutive words (the outputs "read at depth one", 3.15 first paragraph against OAI26TSF line 10100, a phrase the mathematics fixes); largest share OAI26lib, 15 of 16 Locators lines; contents compared with OAI26TSF (§§8.6, 9.5 and 14.2 against Layers 1–3, which do not run in the manuscript's order: its digits come first and its grids last): independent; of OAI26lib only Leak/Spirit.lean is in the cache, so its file tree was not compared this round (round 1, pass b, compared it and found the layers regroup its folders ACT and Hop, Relay, Leak, in an order forced by 3.11 → 2.6 and 3.14 → 1.4, 1.5, 2.9).

Research link: the activation inequality is one field of the data from which the formal assemblies of the OpenAI Math Release collection (OpenAI, 2026) derive the central-line statement for L-functions of elliptic curves over ℚ, rank equal to order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README Summary and on OAI26TSF Definitions 8.41–8.42, Proposition 8.43, Assumption 8.62 and §9.5, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the headlines 1.4, 1.5(e), 2.9(d), 3.14(c), carried by openai/math (commit 25d68c0; Leak/Spirit.lean read, the others as round 1 read them). Field: mathematics. OAI26TSF is an unrefereed preprint. No cited author matches the pull request's author.

## Earlier findings, one by one

Round 1 raised no finding; its small corrections and format notes are checked here against the head.

| Round 1 remark | State | Witness at this head |
| --- | --- | --- |
| pass a C01: "the world rules" used as a name for WAPI | repaired | Conventions, *Sources and status* (line 21): "WAPI (the world rules and the tag rule of PressureLawsAndTaggedPackets §2.1)"; 2.9 (line 378) and 3.14 (line 560): "WAPI is a deep term of (d)"; Scope (line 625): "WAPI, the world rules together with the tag rule (its §2.1)"; supplier contracts (line 673); `Suggested.lean` docstring (lines 34–35). The supplier, at its open head, defines WAPI as "the conjunction of the world rules and the tag rule at every scene and every prime" (its §2.1). No other use of "world rules" remains. |
| pass a C02 and pass b C01: the "Known" paragraph of 2.7 spoke of a section of ConvexAnalysisAndDuality as present | repaired | 2.7 (line 308): "ActivationOfProjectedProductsPartII plans a section at the end of ConvexAnalysisAndDuality Layer 1 … That statement would give 2.7 directly"; "Compared only" (line 696) says "plans". ConvexAnalysisAndDuality on main has Layer 1 with §§1.1–1.4 and no section on cuts. The planned statement, recomputed on the Check's instance (K = [−1, 1], cuts at 0 and −1/2): sign cells [0, 1], [−1, −1/2], [−1/2, 0] and one empty, as 2.7's Check finds. |
| pass a N01: quantifier order in 1.5(c) | repaired | line 199: "For every family σ of interior slopes, a scalar certificate valid at 1 works at some h for σ." The route's ε depends on σ; 1.5(e) uses one σ. |
| pass a N02: t′ not introduced in 3.12(f), step (0) | repaired | line 493: "G@0 + exact(t′, wire f), for every real t′, and strike(d, ρ) are feet of τ". Part I's filed §11(a) gives "A@0 + exact(d, f) is a foot" with no sign condition on d. |
| pass a N03 and pass b N01: needs lines omitted sections that Checks and comparisons name | repaired | 2.8 (line 342) lists "ActivationOfProjectedProductsPartII 4.14 (for the second Check only); ActivationOfProjectedProductsPartIV 1.1 (for the second Check only)"; 3.14 (line 562) "ActivationOfProjectedProducts 4.11 (for the second Check only)"; 3.15 (line 588) Part II 4.15 and Part IV 3.9, 3.11, 3.13; 1.16 (line 236) "PressureLawsAndTaggedPackets §1.2 (for the first Check only)"; 3.11 (line 456) "ActivationOfProjectedProducts 3.6". The Dependencies paragraphs of the three layers agree with the lines. One omission of the same kind remains in 3.13 (N01 below). |
| pass b N02: the statement of Theorem 14.1 runs onto p. 388 | repaired | 3.15 item 7, its Locators line, the References entry and `sources.toml` read "pp. 387–388"; the theorem opens on the page headed 387 (OAI26TSF line 19329) and its conclusion stands under the running head 388 (lines 19341–19344), before "Proof" (line 19345). |
| pass b N03: "with its algebraic closure" in the module docstring | repaired | `Suggested.lean` line 13: "the field `ℂ_[p]`, which is algebraically closed (`PadicComplex.isAlgClosed`)"; the README's Scope says "that ℂ_2 is algebraically closed and of characteristic 0". At the pin: `instance isAlgClosed : IsAlgClosed ℂ_[p]` and `instance charZero : CharZero ℂ_[p]` in Mathlib/NumberTheory/Padics/Complex.lean. |

The finding that the package's own review raised before round 1 (the citations of ActivationOfProjectedProducts and its Parts II and IV carry no section sign) was answered "not actionable in this package". I checked the reason again and it still holds: none of the three is on the content repository's main branch, among the open roadmap pull requests, or in `merge-order/ORDER.txt` (which has, of the family, only Part III and this roadmap), so the signed form cannot be resolved by the checks today, and every family id stands alone after its roadmap's full name. I do not raise it again; it stays under "For the human reviewers".

## N01 — The needs line of 3.13 omits the two sections that define "typed"

The statement of 3.13 says that each f(·)(r, i, x) is "typed on s_X(x)", which is ActivationOfProjectedProductsPartII 2.6(b), and that "the bits are typed" with wire(bits) and prod(bits), which are the typed families, wire and prod of §2.6 here; its `*Needs:*` line (line 522) lists §§1.1, 3.10, 3.11 and 3.12 and, of Part II, 2.9, 3.12, 4.15 and 4.16. Both are reached through 3.11 and 3.12, so no order changes; listing "§2.6" and "ActivationOfProjectedProductsPartII 2.6" on the line (and in the Dependencies paragraph of Layer 3) would make the line say what the statement uses, as the round 1 repair did for 3.11.

## Verified sound

Counts: 0 Lean declarations (the file is a module docstring, two imports that exist at the pin, and an empty namespace; no `sorry`, `set_option` or `lemma`); 16 README sections read whole (1.1–1.5, 1.16, 2.6–2.9, 3.10–3.15) with the Conventions, Downstream consumers, Scope and ownership, Exact supplier contracts and References; 11 manuscript locators verified at their printed pages; 5 library declarations compared in the one cached library file; 38 Checks and 5 convention witnesses recomputed, none false, none vacuous; 100 supplier citations tabled; 15 pinned library names and 2 modules opened.

### Running table of the pass

`Suggested.lean` has no declaration, so every row is a README target. "II-f §n", "IV-f §n", "I-f §n" are the filed texts of the family's Parts II, IV and I, as filed on the board, the only texts of those parts readable here.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, witnesses | 6 ∈ ℤ/8; lift in ℤ/8; knot_2(2, ·) at z = 0.3; ι = ∅ | 0 + 2 + 4 = 6, reversed 3; 4 + 4 = 0; knots −1/2, 1/2, tangents 0.05 and −0.55; c₀ = Γ(1)/π⁰ = 1, ∫₁² p⁻² dp = 1/2 | hold | none |
| Conventions, dens and the polar form | d = 1 | supplier: density c/‖p‖^(d+2) = c_d/‖p‖^(n+1); Jacobian r^d gives r^(−2) radially and angular density c₁(1 + x²)^(−3/2), total 2c₁ = 1, c₁ = 1/2 = Γ(3/2)/√π | agrees with PressureLawsAndTaggedPacketsPartIV §5.10(c), (g) | none |
| 1.1(a)–(c) | R, W singletons; W = ∅; shared multipliers | load at (r, y): #W·Σ mass ≤ M·Σ mass ≤ q·mass(s_Y(y))/δ (II-f §14(b)); W = ∅: claim 0 = #R·0·c; shared: #R·#W·Σ mass; column clause P²⁰⁰·#W·#Lane ≤ P²⁰⁰·#Lane·M ≤ #Col (II-f §14(c)); claims scale by #R·#W | holds | none |
| 1.2 | q = 10⁻⁶, P = 10⁶, t = 1; Lane = ∅; general | V = 10⁶, U = 2·10⁶, H = 2·10¹², HV = 2·10¹⁸; (H + U)U = 4·10¹⁸ + 4·10¹²; (1 − q)U ≤ (1 + t)V + 1 − q(1 + t)V − q ≤ (1 + t)V; (1 − q)²U²(V + 1) ≤ (1 + t)V·U·V; P⁹⁶ ≤ q³P¹⁰³; (1 − q)(1 − 36q) = 1 − 37q + 36q² ≥ 1 − 50q; row clause of II-f §14(c) has (1 − q)·#I·(1 + t)^(#axes)·(1 + (R_y/R_x)^(d+2)/t^(d+1)), which is (1 + t)^n_ax·(1 + load) with n = d + 1; l ≥ (1 − 100q)x₀ − 1 ≥ (1 − 200q)x₀; (1 + load)l ≤ #Row/c_row − 1 < m | holds | none |
| 1.3(a) | (H, U, V) = (1, 2, 3), λ = (0, 5); U = 3, p = 0.05 | kx = 1, kz = 2, left (0, 2), right (1, 1); knots 1/4, 1/3, 1/12 ≤ 5/12; slope 1/2 both ways; knot_U − knot_UV = (r/UV)(V/2 − b′ − 1/2), modulus ≤ r(V − 1)/(2UV) < r/(2U); 2cp − c² = p² − (p − c)²: 0, −0.0778, −0.1444; without intercept 0, 0.0333, −0.0333 | holds; wrong model excluded | none |
| 1.3(b), (c) | on and off an axis | wX + wY = (1 + t)wX = wZ; slope·(p − ξ) − c² + slope·(p′ − η) + c² = slope·(p + p′ − ξ − η); PX: r·w/(2U) < w/(2U); PZ: (1 + t)r·w/(2U) < w/(2V) from (1 + t)V ≤ U; PY: w/(2U) + w/(2V) + t·r·w/(2U) < 3w/(2P) ≤ 3w/P, half of 6w/P (II-f §14(c)); off axes r·w ≤ w, t·r·w ≤ t·w, (1 + t)r·w < (1 + t)w | holds | none |
| 1.3(d) | the chain | right equal ⇒ equal slopes ⇒ φZ(ν″) = φZ(ν′); (b) for all p, p′ ⇒ φX(ν)(p) ≤ φX(ν′)(p); termwise reverse with equality only at ν = ν′; then p + p′ ∈ PZ(ν′, j) ∩ PZ(ν″, j), knots w/V apart (II-f §14(e): one strict and one weak bound force equality) | holds | none |
| 1.3(e) | clauses of IV-f §9(c) at w = 0 | x: \|p_∗ − 1\| ≤ h/2 ≤ 2q; y: \|p_∗ − δ\| ≤ qδ and \|χ − 1\| ≤ h/8 ≤ h/2 from by; z: \|p_∗ − (1 + δ)\| ≤ h/2, \|p_∗ − 1\| ≤ δ + h/2 ≤ q² + q/2 ≤ 2q; PY ⊆ {p_∗ ≥ δ(1 − q) > δ/2}; Wet (II-f §14(d), second alternative): rate_X/rate_Y = (rad_Y/rad_X)^(n+1)/t^n = load, l(rate_X + rate_Y) ≤ m·rate_Y, #Lane ≤ q²l; Lane = ∅: n = 0 asks only positive rates | holds | none |
| 1.3(f), 1.4 | Lane = ∅; ι = ∅; no blocks | (HUV)^n_ax keys; Π wX = r^n·Π w/U^n_ax; (1 − 1000q)(1 − 200q)(1 − q)² ≥ 1 − 1202q; U·wX(∗) = r·h; no facets: c·h ≤ 0 (IV-f §9, Check); select of II-f §14(c) returns α = β = γ and (i, r, j) = (i′, r′, j′), which are the hypotheses of 1.3(d) | holds | none |
| 1.5(a) | h = 1, 0, −1 | ℓ − ℓh/2 = ℓ/2, ℓ, 3ℓ/2 > 0; for h ≤ 0 empty interior = Mom ∩ {0 < −1}, allowed by IV-f §10(a) (form 0, bound −1 ≠ 0); cuts used for h > 0: {p_∗ > a}, {\|f − c\| < r} with 0 ∉ U, translate of a cone interior with 0 ∉ U | holds | none |
| 1.5(b) | K = [−1, 1], ℓ = 1, h = q = 1/10 | mass 0.7071068; exact 0.0707107/0.9975 = 0.070888; lower bound 0.064137; asked 0.042426; (1 − 4q)(1 + q/2)² = 1 − 3q − 3.75q² − q³ < 1; "offers" is max(e₀, 0) < Λ(interior) (IV-f §9(b)) | holds | none |
| 1.5(c), (d) | cuffs at 1 − δ and δ; F_y = ∅ | levels sum within (1 − δ)h/2 + δh/2 = h/2 of 1; \|χ − w\| = \|p_∗ − (1 − δ)\|/δ ≤ wh/2; \|p_∗ − δ\| ≤ δh/2 ≤ qδ; Σ_(F_y) rx ≤ (1 − 4q)h·q·mass(s_Y(y))/δ = q·ry(y) ≤ 4q·ry(y) (Wet, first alternative, l = m = 1); zero scores make the select clause of IV-f §9(d) ask equal facets for every related triple, which the diagonal clause gives; (1 − 1000q)(1 − 4q) ≥ 1 − 1004q | holds | none |
| 1.16 | ι = ∅, (1, 2); K = [0, 1], d = 1; ℓ = h = 1; length for mass | 1/2; (1/2)·[x/√(1 + x²)]₀¹ = 0.353553, value 0.176777; 2 − 2/3 = 4/3 = 1/(1 − 1/4); length 1 would give the whole slab 1/2 | holds; wrong model excluded | none |
| 2.6(c), (d) | no wires; ι = ∅, one input, one multiplier | cap = 0, activation = H of a constant = 0 (I-f §11(c)); cap = 2·log 2·D/Z; exact(−d, sym) with prod free at −d, stitched with high(d, ρ): depths −d + d = 0 and −d + d + ρ = ρ, so ρ·activation ≤ −d·cap + p(high(d, ρ)) | holds | none |
| 2.7 | K = [−1, 1], L₁ = [0, 2], L₂ = [−3, −1/2]; a face constant on slopes | forms at dir(x): −x, x − 2, x + 1/2, −x − 3; only −x and x + 1/2 split; pieces [−1, −1/2], [−1/2, 0], [0, 1]; f = c·p_∗: every sector on one side | holds | none |
| 2.8 Check, guard | face −p_∗, d > 0 | IV-f §14: dab = (log 2/(−f(tip_K(d))))·f with f(tip) = −d, so dab = −(log 2/d)·p_∗, value −log 2/d on dir(x) | holds | none |
| 2.8(c), (d), direction | IV-f §16 | In = records of wire_i at core(depth i), Out = records of air_j at core(beat); Radar: H(c + In) + ρ ≤ H(c + Out) for ρ < credit − toll; far ↔ In, near ↔ Out; a bid β for shore + near gives β − (credit − toll)/Z for shore + far | agrees | none |
| 2.9(a) | one edge; two outputs in one group | joins(j; i, k) = parses(point j) on marks: an input, a multiplier, rel(gx x, gy y, point j); by validity equal to edge(x, y, z) for each z with gz(z) = point j; one edge: raw = f_x·f_y, both orders 2·f_x·f_y = 0 | holds | none |
| 2.9(c), (d) | beat = (log 2)/8 | 0.0866434; toll(𝔅) = Σ depth(i)·log 2·mass (IV-f §16), so Σ (depth/D)·mass·log 2·(D/Z) = toll/Z; toll/Z ≤ ρ·act − (credit − toll)/Z ⇔ credit/Z ≤ ρ·act; shine: beat·c ≤ credit (IV-f §13(b)) | holds | none |
| 3.10(a)–(d) | 5 ∈ ℤ/8; 7 ∈ ℤ/9; k = 0; unshifted lift | 2·5 = 2 = 2 + 0, 4·5 = 4 = 0 + 4; 7 = 1 + 2·3, 6 + 6 = 3 = lift(1), 2 + 2 = 1 in ℤ/3; ℤ/N⁰ trivial; 1 + 1 = 2 ≠ 0 in ℤ/8; N^(k−1+i−j) ≡ 0 for i > j; kernel of lift: N^k ∣ val(b)·N^(k−1) ⇒ N ∣ val(b) < N | holds for k ≥ 1 | none |
| 3.11(c) | q_∗ = a, 1 − a; depth d + 1 for the difference; ρ > 1 | f_x f_y − g_x g_y = f_x(f − g)_y + (f − g)_x g_y; d·p_∗ + (d + 1/a)q_∗ = d + q_∗/a ≥ d + 1; second term d + p_∗/a ≥ d + 1; with d + 1: d + a | holds | none |
| 3.12(f) | a = 1/2, d = 0, ρ = 1 | depths after stitching: wire f − sym at d + D′, sym at d + D′, prod(crew) at d + D′ + ρ; bid β + d·cap + 2D′·cap; value ≥ (d + D′)H + (d + D′)cap + ρ·act; act ≤ β + 2cap − 2H | holds | none |
| 3.13(b) | k = 3; b = 1/2, 3/4; a = b | times 6, 4, 2; (time + 2)(1 − b) ≥ (1 − b)time + 1 ⇔ b ≤ 1/2 (2 = 2; 1 < 1.5); inputs time + (2k − time) = 2k with 2k − time = 2j ≥ 0; outputs 1 + (1 − b)time + 2k − (1 − a)time = 2k + 1 − (b − a)time ≥ 2k + 1 − (b − a)2k | holds | none |
| 3.14(a), (b) | a = b = 1/4, k = 2; (b − a)2k = 1; ι = ∅, k = 3; R = ∅ | factor 1, loss 8; ρ ∈ [0, 1] and b ≤ 1/2 ≤ 1 − a from Ready (II-f §15(b)); β = H(output) + 2k·cap in 3.12(f) gives ρ·act ≤ H(output) + (2k + 1/a)(cap − H(wire bits)); cap = (3 + 1)·log 2·D/Z; R = ∅: both sides of the Light claim 0 | holds | none |
| 3.14(c) against the library | Leak/Spirit.lean | glow, play and Call.spirit carry Ready, #I·k ≤ M, live, foot; the range [a, 1 − a] is derived from a ≤ b ≤ 1/2 (OAI26lib lines 57–84) | agrees | none |
| 3.14(e), (f) | F = ℚ(2^(1/3)) | three roots of x³ − 2 in ℂ₂; `IsAlgClosed.lift` asks a domain R, an algebraic extension and an algebraically closed extension; IV-f §8(b) has no hypothesis beyond modular prices; PressureLawsAndTaggedPacketsPartIII §4.9(d): WAPI holds | holds | none |
| 3.15 items 1–7 | manuscript | Proposition 8.43: (1 − (b − a)(k − 1)/(1 − b))₊·(standalone activation − L/a)/N with 0 < a ≤ b < 1 (lines 10097, 10121–10124); depths (k − i)/(1 − b) (line 10250); kN copies (line 10114); hA(1 − A/M) (line 11093); the check at the prime two (lines 13170–13177); U = ⌊(1 + t)S⁴⌋, V = ⌊S⁴⌋, ⌊S⁷⌋ (lines 19418–19440) | agree | none |

### Pinned library names

Opened at the pins, each with the statement the README gives: `finFunctionFinEquiv` ((Fin n → Fin m) ≃ Fin (m ^ n)) and `finFunctionFinEquiv_apply` (Mathlib/Algebra/BigOperators/Fin.lean), `finProdFinEquiv` (Mathlib/Logic/Equiv/Fin/Basic.lean), `ZMod.natCast_eq_zero_iff`, `ZMod.val_lt` (Mathlib/Data/ZMod/Basic.lean), `Nat.ceil_lt_add_one`, `Nat.lt_floor_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean), `one_add_mul_le_pow` (Mathlib/Algebra/Order/Ring/Pow.lean, hypothesis −2 ≤ a, used at a = −3q), `Function.Embedding.nonempty_of_card_le` (Mathlib/Data/Fintype/EquivFin.lean), `IsCompact.eventually_forall_of_forall_eventually` (Mathlib/Topology/Compactness/Compact.lean), `PadicComplex.isAlgClosed`, `PadicComplex.charZero` (Mathlib/NumberTheory/Padics/Complex.lean), `IsAlgClosed.lift` (Mathlib/FieldTheory/IsAlgClosed/Basic.lean), `TauCeti.zmodAddMulEquiv`, `TauCeti.zmodAddMulEquiv_symm_apply` (TauCeti/Data/ZMod/AddMulEquiv.lean); the modules Mathlib/NumberTheory/NumberField/Basic.lean and Mathlib/NumberTheory/Padics/Complex.lean exist. Neither pinned library has sectors of slopes, the angular measure, activation problems, prisms, studios, scenes, arenas or beacons (searched by object; the only hits, a slope of Dehn surgery and prisms of prismatic cohomology, are other objects).

### Headline theorems and padding

Headlines: light from certificates (1.1, 1.4, 1.5(e)); calls from a bank (2.9(d), (e)); the activation inequality (3.14(c)–(f)). None is statable at the pins; the module docstring names each with the carriers it lacks, and says that the digits of 3.10 and the separation of 1.3(a), which are statable, are targets of the README and not headlines. No declaration, so no padding. I ran no Lean: the file has nothing to elaborate beyond its imports.

### Supplier citations

"open head" is the head of the open pull request that adds the cited roadmap. The family's Parts I, II and IV have no roadmap text in this checkout, on main or in an open roadmap pull request; for them the filed text of the part was read at the family section with the same minor number, and the note says what it holds.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) cones, faces, interiors by strict inequalities; (b) 0 < mass ≤ 1, null boundaries of convex sets; (c) density c/‖p‖^(d+2) and the polar form; (f) charts; (g) c = Γ((d+2)/2)/π^(d/2) |
| 1.1 | ActivationOfProjectedProductsPartII 4.14 | no roadmap text readable here; filed text of that part | yes, in the filed text | §14: ranges, scalar certificates (load, mix, diagonal), blocks (by of widths 6w/P on axes, column and row clauses), Wet, knots and tangents |
| 1.2 | ActivationOfProjectedProductsPartII 4.14 | no roadmap text readable here; filed text of that part | yes, in the filed text | §14: ranges, scalar certificates (load, mix, diagonal), blocks (by of widths 6w/P on axes, column and row clauses), Wet, knots and tangents |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) cones, faces, interiors by strict inequalities; (b) 0 < mass ≤ 1, null boundaries of convex sets; (c) density c/‖p‖^(d+2) and the polar form; (f) charts; (g) c = Γ((d+2)/2)/π^(d/2) |
| 1.3 | ActivationOfProjectedProductsPartII 4.14 | no roadmap text readable here; filed text of that part | yes, in the filed text | §14: ranges, scalar certificates (load, mix, diagonal), blocks (by of widths 6w/P on axes, column and row clauses), Wet, knots and tangents |
| 1.3 | ActivationOfProjectedProductsPartIV 3.9 | no roadmap text readable here; filed text of that part | yes, in the filed text | §9: tints, spots and offers, good facets, valid prisms with c·h ≤ (1 − 1000q)·log 2·Σ fuel, Light |
| 1.3 | ActivationOfProjectedProductsPartIV 3.10 | no roadmap text readable here; filed text of that part | yes, in the filed text | §10: cuts that keep a momentum cell (a); box spots offering (1 − q)·dens(R)·Π w_k (b) |
| 1.4 | ActivationOfProjectedProductsPartII 4.14 | no roadmap text readable here; filed text of that part | yes, in the filed text | §14: ranges, scalar certificates (load, mix, diagonal), blocks (by of widths 6w/P on axes, column and row clauses), Wet, knots and tangents |
| 1.4 | ActivationOfProjectedProductsPartIV 3.9 | no roadmap text readable here; filed text of that part | yes, in the filed text | §9: tints, spots and offers, good facets, valid prisms with c·h ≤ (1 − 1000q)·log 2·Σ fuel, Light |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) cones, faces, interiors by strict inequalities; (b) 0 < mass ≤ 1, null boundaries of convex sets; (c) density c/‖p‖^(d+2) and the polar form; (f) charts; (g) c = Γ((d+2)/2)/π^(d/2) |
| 1.5 | ActivationOfProjectedProductsPartII 4.14 | no roadmap text readable here; filed text of that part | yes, in the filed text | §14: ranges, scalar certificates (load, mix, diagonal), blocks (by of widths 6w/P on axes, column and row clauses), Wet, knots and tangents |
| 1.5 | ActivationOfProjectedProductsPartIV 3.9 | no roadmap text readable here; filed text of that part | yes, in the filed text | §9: tints, spots and offers, good facets, valid prisms with c·h ≤ (1 − 1000q)·log 2·Σ fuel, Light |
| 1.5 | ActivationOfProjectedProductsPartIV 3.10 | no roadmap text readable here; filed text of that part | yes, in the filed text | §10: cuts that keep a momentum cell (a); box spots offering (1 − q)·dens(R)·Π w_k (b) |
| 1.16 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) cones, faces, interiors by strict inequalities; (b) 0 < mass ≤ 1, null boundaries of convex sets; (c) density c/‖p‖^(d+2) and the polar form; (f) charts; (g) c = Γ((d+2)/2)/π^(d/2) |
| 1.16 | PressureLawsAndTaggedPackets §1.2 | open head | yes | Λ and the mass of slabs; band (1, 2) has mass 1/2 (first Check of 1.16 only) (for the first Check only) |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.11 | open head | yes | the fresh sector station on a finite nonempty alphabet, e = mass(K)·log #α, height 0 |
| 2.6 | ActivationOfProjectedProducts 1.2 | no roadmap text readable here; filed text of that part | yes, in the filed text | §2: charts, soundness, support (heading read) |
| 2.6 | ActivationOfProjectedProducts 3.7 | no roadmap text readable here; filed text of that part | yes, in the filed text | §7: test values, valid tests, feet (heading read) |
| 2.6 | ActivationOfProjectedProducts 3.8 | no roadmap text readable here; filed text of that part | yes, in the filed text | §8: Bid, Discount, appending at a fee, live signals; (a) stitching and "a valid value is at most every bid" |
| 2.6 | ActivationOfProjectedProducts 4.9 | no roadmap text readable here; filed text of that part | yes, in the filed text | §9: start traces, independent parts (heading read) |
| 2.6 | ActivationOfProjectedProducts 4.11 | no roadmap text readable here; filed text of that part | yes, in the filed text | §11: (a) p(A@0 + exact(d, f)) = d·H for d ≥ 0 and A@0 + exact(d, f) a foot; (c) H under functions, H of a constant 0; (d) independent parts |
| 2.6 | ActivationOfProjectedProducts 5.12 | no roadmap text readable here; filed text of that part | yes, in the filed text | §12: codes, seats, batches (heading read) |
| 2.6 | ActivationOfProjectedProducts 5.13 | no roadmap text readable here; filed text of that part | yes, in the filed text | §13: rosters and their prices (heading read) |
| 2.6 | ActivationOfProjectedProductsPartII 1.18 | no roadmap text readable here; filed text of that part | yes, in the filed text | no §18 in the filed text; the statement is its §6(c): type K, e = mass(K)·log #A, height 0 |
| 2.6 | ActivationOfProjectedProductsPartII 2.6 | no roadmap text readable here; filed text of that part | yes, in the filed text | §6: studios (a), typed signals (b), the fresh sector station (c) |
| 2.6 | ActivationOfProjectedProductsPartII 3.12 | no roadmap text readable here; filed text of that part | yes, in the filed text | §12: the angular projection |
| 2.6 | ActivationOfProjectedProductsPartIV 3.9 | no roadmap text readable here; filed text of that part | yes, in the filed text | §9: tints, spots and offers, good facets, valid prisms with c·h ≤ (1 − 1000q)·log 2·Σ fuel, Light |
| 2.6 | ActivationOfProjectedProductsPartIV 3.13 | no roadmap text readable here; filed text of that part | yes, in the filed text | §13: beacons, beat = (log 2)/8, the shine theorem beat·c ≤ credit |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) cones, faces, interiors by strict inequalities; (b) 0 < mass ≤ 1, null boundaries of convex sets; (c) density c/‖p‖^(d+2) and the polar form; (f) charts; (g) c = Γ((d+2)/2)/π^(d/2) |
| 2.7 | ActivationOfProjectedProductsPartII 3.11 | no roadmap text readable here; filed text of that part | yes, in the filed text | §11: splits of a sector by a face |
| 2.7 | ActivationOfProjectedProductsPartII 3.13 | no roadmap text readable here; filed text of that part | yes, in the filed text | §13: refinement, products, partitions |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.2 | open head | yes | configurations, records, shifts, pull-backs |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.3 | open head | yes | the cost class with the law shift, C_v(shift_r x) = C_v(x) for valid x |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head | yes | clocks, horizon ≤ atTop, reels, trials, stations on finite nonempty Ω, labs, kits; prices of rolls under good T as limits of bills of trials |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) cones, faces, interiors by strict inequalities; (b) 0 < mass ≤ 1, null boundaries of convex sets; (c) density c/‖p‖^(d+2) and the polar form; (f) charts; (g) c = Γ((d+2)/2)/π^(d/2) |
| 2.8 | ActivationOfProjectedProducts 1.2 | no roadmap text readable here; filed text of that part | yes, in the filed text | §2: charts, soundness, support (heading read) |
| 2.8 | ActivationOfProjectedProducts 2.4 | no roadmap text readable here; filed text of that part | yes, in the filed text | §4: q_c(v, u, T) |
| 2.8 | ActivationOfProjectedProducts 3.6 | no roadmap text readable here; filed text of that part | yes, in the filed text | §6: clocks, traces, bills (heading read) |
| 2.8 | ActivationOfProjectedProducts 3.8 | no roadmap text readable here; filed text of that part | yes, in the filed text | §8: Bid, Discount, appending at a fee, live signals; (a) stitching and "a valid value is at most every bid" |
| 2.8 | ActivationOfProjectedProducts 4.10 | no roadmap text readable here; filed text of that part | yes, in the filed text | §10: values at a finite place (heading read) |
| 2.8 | ActivationOfProjectedProductsPartII 1.1 | no roadmap text readable here; filed text of that part | yes, in the filed text | §1: booths, solo prices, offers |
| 2.8 | ActivationOfProjectedProductsPartII 1.2 | no roadmap text readable here; filed text of that part | yes, in the filed text | §2: sector types on stations |
| 2.8 | ActivationOfProjectedProductsPartII 2.6 | no roadmap text readable here; filed text of that part | yes, in the filed text | §6: studios (a), typed signals (b), the fresh sector station (c) |
| 2.8 | ActivationOfProjectedProductsPartIV 3.13 | no roadmap text readable here; filed text of that part | yes, in the filed text | §13: beacons, beat = (log 2)/8, the shine theorem beat·c ≤ credit |
| 2.8 | ActivationOfProjectedProductsPartIV 4.14 | no roadmap text readable here; filed text of that part | yes, in the filed text | §14: dab = (log 2/(−f(tip)))·f, ≤ 0 on dir(K) for d > 0; coasts, sea, joins, depth = 2·beat/minima |
| 2.8 | ActivationOfProjectedProductsPartIV 4.16 | no roadmap text readable here; filed text of that part | yes, in the filed text | §16: cabins on finite nonempty α, In at depth(i), Out at beat, toll, Radar: H(c + In) + ρ ≤ H(c + Out) |
| 2.8 | ActivationOfProjectedProductsPartII 4.14 | no roadmap text readable here; filed text of that part | yes, in the filed text | §14: ranges, scalar certificates (load, mix, diagonal), blocks (by of widths 6w/P on axes, column and row clauses), Wet, knots and tangents (for the second Check only) |
| 2.8 | ActivationOfProjectedProductsPartIV 1.1 | no roadmap text readable here; filed text of that part | yes, in the filed text | §1: stencils with R(s) < mass(D(s)), desks with cap, the bank class (d) (for the second Check only) |
| 2.9 | PressureLawsAndTaggedPackets §2.1 | open head | yes | the world rules, the tag rule, and WAPI as their conjunction at every scene and prime |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §1.2 | open head | yes | tests and arenas; arenas of costs at v : K → ℂ_p |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head | yes | (d) WAPI holds |
| 2.9 | ActivationOfProjectedProducts 3.8 | no roadmap text readable here; filed text of that part | yes, in the filed text | §8: Bid, Discount, appending at a fee, live signals; (a) stitching and "a valid value is at most every bid" |
| 2.9 | ActivationOfProjectedProducts 4.10 | no roadmap text readable here; filed text of that part | yes, in the filed text | §10: values at a finite place (heading read) |
| 2.9 | ActivationOfProjectedProducts 5.13 | no roadmap text readable here; filed text of that part | yes, in the filed text | §13: rosters and their prices (heading read) |
| 2.9 | ActivationOfProjectedProductsPartII 2.6 | no roadmap text readable here; filed text of that part | yes, in the filed text | §6: studios (a), typed signals (b), the fresh sector station (c) |
| 2.9 | ActivationOfProjectedProductsPartII 2.8 | no roadmap text readable here; filed text of that part | yes, in the filed text | §8: realms and agreement |
| 2.9 | ActivationOfProjectedProductsPartII 2.9 | no roadmap text readable here; filed text of that part | yes, in the filed text | §9: what every realm deduces is appended at fee 0 |
| 2.9 | ActivationOfProjectedProductsPartII 3.12 | no roadmap text readable here; filed text of that part | yes, in the filed text | §12: the angular projection |
| 2.9 | ActivationOfProjectedProductsPartII 3.13 | no roadmap text readable here; filed text of that part | yes, in the filed text | §13: refinement, products, partitions |
| 2.9 | ActivationOfProjectedProductsPartII 4.14 | no roadmap text readable here; filed text of that part | yes, in the filed text | §14: ranges, scalar certificates (load, mix, diagonal), blocks (by of widths 6w/P on axes, column and row clauses), Wet, knots and tangents |
| 2.9 | ActivationOfProjectedProductsPartIV 1.1 | no roadmap text readable here; filed text of that part | yes, in the filed text | §1: stencils with R(s) < mass(D(s)), desks with cap, the bank class (d) |
| 2.9 | ActivationOfProjectedProductsPartIV 1.2 | no roadmap text readable here; filed text of that part | yes, in the filed text | §2(a): chords over a relation |
| 2.9 | ActivationOfProjectedProductsPartIV 3.13 | no roadmap text readable here; filed text of that part | yes, in the filed text | §13: beacons, beat = (log 2)/8, the shine theorem beat·c ≤ credit |
| 2.9 | ActivationOfProjectedProductsPartIV 4.14 | no roadmap text readable here; filed text of that part | yes, in the filed text | §14: dab = (log 2/(−f(tip)))·f, ≤ 0 on dir(K) for d > 0; coasts, sea, joins, depth = 2·beat/minima |
| 2.9 | ActivationOfProjectedProductsPartIV 4.16 | no roadmap text readable here; filed text of that part | yes, in the filed text | §16: cabins on finite nonempty α, In at depth(i), Out at beat, toll, Radar: H(c + In) + ρ ≤ H(c + Out) |
| 2.9 | ActivationOfProjectedProductsPartIV 4.17 | no roadmap text readable here; filed text of that part | yes, in the filed text | §17: under WAPI a bank at v : K → ℂ_2 and a good beacon give Radar at every coast |
| 3.11 | ActivationOfProjectedProducts 3.6 | no roadmap text readable here; filed text of that part | yes, in the filed text | §6: clocks, traces, bills (heading read) |
| 3.11 | ActivationOfProjectedProducts 3.8 | no roadmap text readable here; filed text of that part | yes, in the filed text | §8: Bid, Discount, appending at a fee, live signals; (a) stitching and "a valid value is at most every bid" |
| 3.11 | ActivationOfProjectedProductsPartII 2.6 | no roadmap text readable here; filed text of that part | yes, in the filed text | §6: studios (a), typed signals (b), the fresh sector station (c) |
| 3.11 | ActivationOfProjectedProductsPartII 2.8 | no roadmap text readable here; filed text of that part | yes, in the filed text | §8: realms and agreement |
| 3.11 | ActivationOfProjectedProductsPartII 2.9 | no roadmap text readable here; filed text of that part | yes, in the filed text | §9: what every realm deduces is appended at fee 0 |
| 3.11 | ActivationOfProjectedProductsPartII 3.12 | no roadmap text readable here; filed text of that part | yes, in the filed text | §12: the angular projection |
| 3.11 | ActivationOfProjectedProductsPartII 3.13 | no roadmap text readable here; filed text of that part | yes, in the filed text | §13: refinement, products, partitions |
| 3.11 | ActivationOfProjectedProductsPartII 4.16 | no roadmap text readable here; filed text of that part | yes, in the filed text | §16: cheap signals (a), live sums (b), pads (c), the depth rule c ≤ d(1 − q) + e·q on [a, b] (e) |
| 3.12 | ActivationOfProjectedProducts 3.7 | no roadmap text readable here; filed text of that part | yes, in the filed text | §7: test values, valid tests, feet (heading read) |
| 3.12 | ActivationOfProjectedProducts 3.8 | no roadmap text readable here; filed text of that part | yes, in the filed text | §8: Bid, Discount, appending at a fee, live signals; (a) stitching and "a valid value is at most every bid" |
| 3.12 | ActivationOfProjectedProducts 4.9 | no roadmap text readable here; filed text of that part | yes, in the filed text | §9: start traces, independent parts (heading read) |
| 3.12 | ActivationOfProjectedProducts 4.11 | no roadmap text readable here; filed text of that part | yes, in the filed text | §11: (a) p(A@0 + exact(d, f)) = d·H for d ≥ 0 and A@0 + exact(d, f) a foot; (c) H under functions, H of a constant 0; (d) independent parts |
| 3.12 | ActivationOfProjectedProductsPartII 2.9 | no roadmap text readable here; filed text of that part | yes, in the filed text | §9: what every realm deduces is appended at fee 0 |
| 3.13 | ActivationOfProjectedProducts 3.8 | no roadmap text readable here; filed text of that part | yes, in the filed text | §8: Bid, Discount, appending at a fee, live signals; (a) stitching and "a valid value is at most every bid" |
| 3.13 | ActivationOfProjectedProducts 4.11 | no roadmap text readable here; filed text of that part | yes, in the filed text | §11: (a) p(A@0 + exact(d, f)) = d·H for d ≥ 0 and A@0 + exact(d, f) a foot; (c) H under functions, H of a constant 0; (d) independent parts |
| 3.13 | ActivationOfProjectedProductsPartII 2.9 | no roadmap text readable here; filed text of that part | yes, in the filed text | §9: what every realm deduces is appended at fee 0 |
| 3.13 | ActivationOfProjectedProductsPartII 3.12 | no roadmap text readable here; filed text of that part | yes, in the filed text | §12: the angular projection |
| 3.13 | ActivationOfProjectedProductsPartII 4.15 | no roadmap text readable here; filed text of that part | yes, in the filed text | §15: output, xCap, yCap, Ready (0 < a ≤ b ≤ 1/2, (b − a)·2k ≤ 1, k > 0), the inequality |
| 3.13 | ActivationOfProjectedProductsPartII 4.16 | no roadmap text readable here; filed text of that part | yes, in the filed text | §16: cheap signals (a), live sums (b), pads (c), the depth rule c ≤ d(1 − q) + e·q on [a, b] (e) |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | open head | yes | the world rules, the tag rule, and WAPI as their conjunction at every scene and prime |
| 3.14 | PressureLawsAndTaggedPacketsPartII §1.13 | open head | yes | (e) modular prices of a scene |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §1.2 | open head | yes | tests and arenas; arenas of costs at v : K → ℂ_p |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head | yes | (d) WAPI holds |
| 3.14 | ArithmeticTensorProductFormulaPartX §2.5 | open head | yes | modular prices of site sets and scenes, defined in PressureLawsAndTaggedPacketsPartII §1.13(e) |
| 3.14 | ActivationOfProjectedProducts 3.8 | no roadmap text readable here; filed text of that part | yes, in the filed text | §8: Bid, Discount, appending at a fee, live signals; (a) stitching and "a valid value is at most every bid" |
| 3.14 | ActivationOfProjectedProductsPartII 4.15 | no roadmap text readable here; filed text of that part | yes, in the filed text | §15: output, xCap, yCap, Ready (0 < a ≤ b ≤ 1/2, (b − a)·2k ≤ 1, k > 0), the inequality |
| 3.14 | ActivationOfProjectedProductsPartII 4.16 | no roadmap text readable here; filed text of that part | yes, in the filed text | §16: cheap signals (a), live sums (b), pads (c), the depth rule c ≤ d(1 − q) + e·q on [a, b] (e) |
| 3.14 | ActivationOfProjectedProductsPartIV 1.1 | no roadmap text readable here; filed text of that part | yes, in the filed text | §1: stencils with R(s) < mass(D(s)), desks with cap, the bank class (d) |
| 3.14 | ActivationOfProjectedProductsPartIV 2.8 | no roadmap text readable here; filed text of that part | yes, in the filed text | §8(b): costs with a bank arena at every prime and every v : K → ℂ_p |
| 3.14 | ActivationOfProjectedProducts 4.11 | no roadmap text readable here; filed text of that part | yes, in the filed text | §11: (a) p(A@0 + exact(d, f)) = d·H for d ≥ 0 and A@0 + exact(d, f) a foot; (c) H under functions, H of a constant 0; (d) independent parts (for the second Check only) |
| 3.15 | ActivationOfProjectedProductsPartII 4.15 | no roadmap text readable here; filed text of that part | yes, in the filed text | §15: output, xCap, yCap, Ready (0 < a ≤ b ≤ 1/2, (b − a)·2k ≤ 1, k > 0), the inequality |
| 3.15 | ActivationOfProjectedProductsPartIV 3.9 | no roadmap text readable here; filed text of that part | yes, in the filed text | §9: tints, spots and offers, good facets, valid prisms with c·h ≤ (1 − 1000q)·log 2·Σ fuel, Light |
| 3.15 | ActivationOfProjectedProductsPartIV 3.11 | no roadmap text readable here; filed text of that part | yes, in the filed text | §11: bins and zones |
| 3.15 | ActivationOfProjectedProductsPartIV 3.13 | no roadmap text readable here; filed text of that part | yes, in the filed text | §13: beacons, beat = (log 2)/8, the shine theorem beat·c ≤ credit |

### Dependency check

```
depcheck: 113 roadmaps, 511 edges, 0 problem(s)
```

No UPWARD, CYCLE or moved line.

### Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
sections: 0 finding(s) against 4840ada0063a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Supplier additions, ownership, policy

- The one statement the design planned for a supplier, the Λ-mass of a sector's cone between two levels, is written as 1.16 of this roadmap with the sentence that it belongs in PressureLawsAndTaggedPacketsPartIV Layer 5; that roadmap is an open pull request, so this is where the rules put it, and `additions.json` records it with this roadmap as supplier and no unit file. It follows from §5.10(a)–(c) of that roadmap as its route says, and nothing states it already: no roadmap on main or open pull request has the mass of a truncated cone (searched by object), §5.10 has the polar form only, PressureLawsAndTaggedPackets §1.2 the whole slab, and the family's Part IV the first moment (IV-f §14(b)). No gap token and no "must provide" line is in the README.
- Ownership against open work: no roadmap on main or open pull request states a meshing of a sector, trays, crowds or the activation inequality; the compared sections exist (BooleanCircuitsAndBitArithmetic §4.1 "Words and numerals" at its open head; ScatteringDiagrams §1.1 and TuttePolynomialAndArrangements §3.1 on main; the *Digits* of PressureLawsAndTaggedPacketsPartV §4.8; cabins of its §3.7). `Suggested.lean` declares no name.
- Consumers: the filed texts of SimultaneousArithmeticRealization's Parts III and V name this roadmap's §14(d) as the source of the activation inequality, and the filed texts of Parts I–IV of the family name §§4, 5(e), 9(d), 14(c), (d), as "Downstream consumers" says.
- Policy: the pull request changes only the package folder (README, `Suggested.lean`, `additions.json`, `metadata.toml`, `sources.toml`, reports); no `lemma`, `set_option`, machine path, pull-request number, process narrative or line number of a source or library file in the README or the Lean file; every section has locators, a status and a needs line.

Filed text: 15 sections and the four preamble paragraphs compared; departures: none. As the earlier rounds record: the remark of the filed §8 (board issue 41539) that the guard "has no record at core(0)" is not carried, and it is false as filed (for e_i = 0, which the radar of IV-f §16 allows with "all t_i ≥ 0", the record of wire_i stands at core(0)); the citations of ConvexAnalysisAndDuality in the filed §7 and of BooleanCircuitsAndBitArithmetic in the filed §10 stand in the "Known" paragraphs and under "Compared only", the filed routes using neither; the filed citation of Part II §6(c) for the fresh sector station follows that text to Part II 1.18. The statuses are as filed (§§1–5, 7, 10, 11, 14 T1; §§6, 8, 12, 13 T2; §9 (a), (c), (d) T1 and (b) T2; §15 a comparison). 1.16, 2.9(e), 3.10(d), 3.14(e) and 3.14(f) are additions, each recomputed above.

## Not verifiable

- The citations of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV (81 rows of the table): no roadmap text of them is readable from this checkout, and the designs that round 1, pass b, read are on board branches I could not open. I compared with the filed texts: the statements used are there, at the family section with the same minor number; the ids with their layer prefix, and Part II 1.18 (in its filed text the statement is §6(c)), could not be checked. Of the filed texts I read in full Part II §§14–16, Part IV §§1, 8–10, 13, 14, 16, 17 and Part I §11; of the other cited sections I read the heading and opening.
- That the fresh sector station has slope mass(K)·log 2 "for all costs" (2.6, citing Part II 1.18): PressureLawsAndTaggedPacketsPartIV §5.11 states it for kits with an estate; the general form is Part II's to prove.
- The library locators other than Leak/Spirit.lean: the cache holds that one file of OAI26lib. The statuses "proved in the collection's Lean development" are carried as filed.
- The T2 routes of 2.6, 2.8, 2.9(b), 3.12 and 3.13: I followed the bookkeeping of depths and bids against the filed statements of Parts I, II and IV and did not replay the library's proofs.

## Source issues

- none

## For the human reviewers

- **Not tested (porting order).** 81 needs-line citations name ActivationOfProjectedProducts and its Parts II and IV, which are on no branch the checks read and absent from `merge-order/ORDER.txt`; this roadmap can be ported only after them, and then the citations take the section sign.
- **Not tested.** OAI26lib has the largest share of the locators (15 of 16 Locators lines); only Leak/Spirit.lean is cached, so wording and arrangement were compared with that file alone this round.
- **Licence.** `sources.toml` records both sources at openai/math commit 25d68c0 with `licence_class = "author-page"` and the version note "Apache-2.0"; both are machine-written and unrefereed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4ed8be84ffe46fed84d3eb9afeb78212b0795632", "job": "RT-ActivationOfProjectedProductsPartV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
