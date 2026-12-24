# Design report: DESIGN-ActivationOfProjectedProductsPartV

## What the design covers

Files written: `packages/ActivationOfProjectedProductsPartV/design/README.md`, `packages/ActivationOfProjectedProductsPartV/design/plan.json`; `packages/ActivationOfProjectedProductsPartV/sources.toml` updated (README ids in `cited_for`, the locator §8.6.1 (p. 206) added to OAI26TSF, short version notes).

The design is Part V of the activation family, the part that closes the proof of the activation inequality of ActivationOfProjectedProductsPartII §4.15(c). Three layers, numbered as the triage's G1 recommends (minor id = filed number):

- **Layer 1, light from certificates** (filed §§1–5 → 1.1–1.5): repetition over shards and repeats (1.1); grids for a block (1.2); grid labels, panes, scores and facets of a grid (1.3); light from a matrix certificate (1.4); collars and scalar certificates (1.5), with the new clause 1.5(f), the Λ-mass of a sector between two levels (G4).
- **Layer 2, calls from a bank** (filed §§6–9 → 2.6–2.9): crowds, activation and Call (2.6); meshing a sector (2.7); the guard, the station comparison and the relay (2.8); the answer, the credit and the call (2.9), with the new clause 2.9(e), the call without the world rules.
- **Layer 3, the activation inequality** (filed §§10–15 → 3.10–3.15): digits of ℤ/2^k (3.10), with the new clause 3.10(d), every base N (G3); recovering products (3.11); trays and the exchange (3.12); packs and the release (3.13); the activation inequality (3.14), with the new clauses 3.14(e) (without WAPI) and 3.14(f) (from modular prices) (G5); the comparison with the manuscript (3.15).

`validate_plan(plan, "ActivationOfProjectedProductsPartV")` gives `[]`; `design_summary` gives "design of ActivationOfProjectedProductsPartV: 3 layers, 15 targets, 36 tests, 1 gap (1 for suppliers)".

## Inputs read

- The filed text, whole; the triage brief and report of this target.
- The family: the triage briefs and filed texts of ActivationOfProjectedProducts (Part I) and ActivationOfProjectedProductsPartIV (Part IV); the submitted designs of ActivationOfProjectedProductsPartII (board design commit 4f9344ddf) and ActivationOfProjectedProductsPartIII (9af93182f), read in full for Part II's ids, definitions and the activation inequality.
- At their pull-request heads (through `roadmaps show` and the section check): PressureLawsAndTaggedPackets (#7656, 1.1 scenes, 1.2 Λ, 2.1 world rules and WAPI), PressureLawsAndTaggedPacketsPartII (#8410, 1.2 configurations, 1.3 costs, 1.13(e) modular prices of a scene), PressureLawsAndTaggedPacketsPartIII (#8415, 1.2(b) arenas, 4.9(d) WAPI holds), PressureLawsAndTaggedPacketsPartIV (#8422, 2.2 kits and reels, 5.10 sectors and the polar form of Λ, 5.11 fresh sector desks and stations), ArithmeticTensorProductFormulaPartX (#8408, 2.5 scenes with modular prices, recalled from PressureLawsAndTaggedPacketsPartII §1.13(e)), BooleanCircuitsAndBitArithmetic (#7729, 4.1 words and numerals).
- On main: ConvexAnalysisAndDuality Layer 1 (1.1–1.4), ScatteringDiagrams §1.1, TuttePolynomialAndArrangements §3.1.
- Mathlib at the pin: `finFunctionFinEquiv` and `finFunctionFinEquiv_apply` (Algebra/BigOperators/Fin.lean, lines 577 and 607), `finProdFinEquiv` (Logic/Equiv/Fin/Basic.lean:330, (a, b) ↦ b + n·a), `PadicComplex.charZero`, `PadicComplex.isAlgClosed` (NumberTheory/Padics/Complex.lean:248, 252), `IsAlgClosed.lift` (FieldTheory/IsAlgClosed/Basic.lean:365, for an algebraic domain extension S of R and an algebraically closed M), `one_add_mul_le_pow` (Algebra/Order/Ring/Pow.lean:99, root namespace), `Nat.ceil_lt_add_one`, `Nat.lt_floor_add_one` (Algebra/Order/Floor/Semiring.lean, namespace Nat), `Function.Embedding.nonempty_of_card_le` (Data/Fintype/EquivFin.lean:366), `IsCompact.eventually_forall_of_forall_eventually` (Topology/Compactness/Compact.lean:461), `ZMod.natCast_eq_zero_iff` (Data/ZMod/Basic.lean:518), `ZMod.val_lt` (Data/ZMod/Basic.lean:60).
- Tau Ceti at the pin: `TauCeti.zmodAddMulEquiv` and `TauCeti.zmodAddMulEquiv_symm_apply` (Data/ZMod/AddMulEquiv.lean), the two-digit mixed-radix equivalence, cited as Known in 3.10. Nothing else of Tau Ceti states an object of this part.
- OAI26lib at commit 25d68c0, 33 files under EllipticRank/Apex, read through the sources service (the package manifest keeps its one key): ACT/{Cert, Hop, Knot, Cloning, Grid, Choice, Ink, Windows, Tints, Facet, Flood, Light}, Hop/{Cuff, Mix, Step, Light}, Relay/{Ping, Crowd, Apart, Guard, Station, Bid, Return, Call}, Leak/{Roll, Cross, Tray, Exchange, Break, Stagger, Spirit}, Spirit.lean, Hospitality.lean. None contains `sorry` or an `axiom` declaration (transitive imports not checked).
- OAI26TSF: the text extraction of paper.pdf, and the LaTeX source build/main.tex of the same folder at the same commit, read through the sources service without recording a manifest entry (same work, same key), for the typeset inequality of Proposition 8.43 (G11).

## Supplier citations and the section check

ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV are not in the merge order and have no roadmap pull request (Part I and Part IV are triage briefs, Part II a submitted design). A test README showed that the section check refuses them on *Needs:* lines in the signed and in the bare form (5 lines `UNRESOLVED … no roadmap has that name`, among them `ActivationOfProjectedProductsPartII 4.15` and `ActivationOfProjectedProductsPartIV Layer 3`), while the same citations in a `### Dependencies` paragraph and in prose pass. So, as in the designs of Parts II and III:
- each *Needs:* line lists only own sections, Mathlib and suppliers that resolve (the PressureLawsAndTaggedPackets parts, ArithmeticTensorProductFormulaPartX, BooleanCircuitsAndBitArithmetic);
- the sections of the family each section uses are named in a prose paragraph directly after its *Needs:* line ("The family's sections it uses: …" or "Problems … are those of …") and, per section, in the layer's `### Dependencies` paragraph, signed;
- once Parts I, II and IV have content pull requests, those citations move onto the *Needs:* lines.

The family's ids cited: Part I 1.1, 1.2, 2.3, 2.4, 3.6, 3.7, 3.8, 4.9, 4.10, 4.11, 5.12, 5.13 (its G1); Part II 1.1, 1.2, 2.6, 2.8, 2.9, 3.11, 3.12, 3.13, 4.14, 4.15, 4.16 (its design); Part IV 1.1, 1.2, 2.8, 3.9, 3.10, 3.11, 3.13, 4.14, 4.16, 4.17 (its G1, recommended ids; Part IV has no design yet). The prose uses "Part I", "Part II", "Part IV" after Conventions defines them. A scratch clone of content with the README added (`gen_goals` stated edges) gives exactly the intended own edges and no false own edge from those prose citations, although own ids 1.1, 1.2, 2.6, 2.8, 2.9, 3.10, 3.11, 3.12 and 3.13 coincide with cited family ids:

| Section | Stated own edges |
| --- | --- |
| 1.3 | 1.2 |
| 1.4 | 1.2, 1.3 |
| 2.9 | 2.6, 2.7, 2.8 |
| 3.11 | 2.6 |
| 3.12 | 2.6, 3.11 |
| 3.13 | 1.1, 3.10, 3.11, 3.12 |
| 3.14 | 1.1, 1.4, 1.5, 2.6, 2.9, 3.12, 3.13 |
| 3.15 | 1.1–1.5, 2.6, 2.9, 3.13, 3.14 |

The other sections have no own edges.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) range and grouping validity | an edge ((r,w,x),(r,y),(r,w,z)) over an edge (x,y,z) | sectors s_X(x), s_Y(y), s_Z(z) equal to A's, so the share set is A's | holds | none |
| 1.1(b) scalar repetition | R = W = singletons, M = 1; R = {1,2}, W = {0}; W = ∅ | load #W·Σ = Σ ≤ M·Σ; with shards sharing Y the load would be 2Σ; W = ∅: claim 0 = #R·0·c | holds as stated; the shared-multiplier variant fails at #R·#W > M | Checks added (non-example, degenerate) |
| 1.1(c) matrix repetition | #W = 2, M = 2, #Lane = 3, #Col = P²⁰⁰·6 | P²⁰⁰·#(W × Lane) = 6P²⁰⁰ ≤ #Col; claim(B^(r,W)) = 2·claim(B) | holds (library Block.claim_repeatOn) | none |
| 1.2 good grids | q = 10⁻⁶, P = 10⁶, t = 1; Lane empty; n_ax = 12 | V = 10⁶, U = 2·10⁶, H = 2·10¹², HV = 2·10¹⁸ ≤ 10⁴⁸; (H+U)U = 4·10¹⁸ + 4·10¹² > (1+t)HV = 4·10¹⁸ but (1 − 3q)(H+U)U ≈ 4·10¹⁸ − 8·10¹² ≤ 4·10¹⁸; (1 − 3q)¹² ≈ 1 − 3.6·10⁻⁵ + 6.6·10⁻¹⁰ ≥ 1 − 36q; 1 − 50q = 0.99995 ≤ (1 − q)(1 − 36q) ≈ 0.999963; (1 − 3q) ≤ (1 − q)² | every step of (i)–(vi) re-derived; holds | none; slack Check added |
| 1.2 step (iv) | qx₀ ≥ 1 | l ≥ (1 − 100q)x₀ − 1 ≥ (1 − 200q)x₀ iff 100q·x₀ ≥ 1; (1 + load)(1 − 100q)x₀ ≤ (1 − 50q)(1 + load)x₀ − 1 iff 50q(1 + load)x₀ ≥ 1; m = ⌊y⌋ > y − 1 | holds | none |
| 1.2 load exponent | ι empty | n = 1, load = (rad_Y/rad_X)²/t = Part II's (R_y/R_x)^(d+2)/t^(d+1) at d = 0 | agrees with Part II §4.14(c) | Check added |
| 1.3(a) grid labels | (H,U,V) = (1,2,3), λ = (0,5), r = 1 | 5 = 2 + 3·1: kx = 1, λ₂ mod V = 2; 5 = 1 + 2·2: kz = 2, λ₂ mod U = 1; right = (1,1); knot_2(1,1) = 1/4, knot_3(1,2) = 1/3, gap 1/12 ≤ 5/12; slope = 1/2 = 2(3/4 − 1/2) | holds; finProdFinEquiv (a,b) ↦ b + n·a confirms kx = ⌊λ₂/V⌋ | Check added |
| 1.3(a) separation | U = 3, r = 1, p = 0.05, λ₁ = 0 | scores with intercepts at knots 0, 1/3, −1/3: 0, −0.0778, −0.1444; without intercepts: 0, 0.0333, −0.0333 | the intercept is needed; the stated form holds | non-example Check added |
| 1.3(b) panes add | wX + wY = (1 + t)wX = wZ; centres ξ_j + offX + η + offZ − offX = ξ_j + η + offZ | exact identity | holds | none |
| 1.3(c) boxes | (1 + t)V ≤ U, r < 1 | (1+t)·r·w/U < w/V; on PY: w/(2U) + w/(2V) + t·r·w/(2U) ≤ 3w/(2P) ≤ 3w/P = half of 6w/P | holds; by has widths 6w/P on axes (Part II §4.14(c)) | none |
| 1.3(d) selection | two keys differing at one axis | equal left labels and the x-knot within w/(2U): strictly larger term at the right label | holds | none |
| 1.3(e) facets good | ∗ an axis, w(∗) = h, ξ_j(∗) = 1, η_∗ = δ | PX: p_∗ ∈ [1 − h/2, 1 + h/2]; PY: |p_∗ − δ| ≤ qδ; PZ: |p_∗ − 1 − δ| ≤ h/2; all > δ/2 > 0; rate_X/rate_Y = (dens(rad_X)/dens(rad_Y))·(Π wX/Π wY) = (rad_Y/rad_X)^(n+1)·t^(−n) = load | holds; the filed "none" is the axis ∗ | written ∗ (G10) |
| 1.3(f) fuel | ι empty, axes {∗}; q = 10⁻⁶ | U·wX(∗) = r·h = r^1·w(∗); 1 − 10⁴q = 0.99 ≤ (1 − 1000q)(1 − 200q)(1 − q)² ≈ 0.99880 | holds | Check added |
| 1.4 light (matrix) | certificate without blocks | claim 0; prism without facets valid with c·h ≤ 0, i.e. c ≤ 0 | consistent with Part IV §3.9's Check | Check added |
| 1.5(a) cuff spot good | ℓ = 1, h = 1 | ℓ − ℓh/2 = 1/2 > 0, so the open slab avoids 0 and Part IV §3.10(a) applies | holds; needs h < 2, h ≤ 1 given | none |
| 1.5(b) offers | K = [−1,1] (mass 1/√2), ℓ = 1, h = q = 1/10; h = q = 10⁻⁶ | exact 0.070888, library bound 0.064138, required 0.042426; (1 − 4q)(1 + h/2)² = 0.6615 < 1 at q = 0.1 and ≈ 1 − 3·10⁻⁶ < 1 at q = 10⁻⁶ | holds | Check added |
| 1.5(c) works | compactness of K_i × s_Y(y_i); h → 0 | vertical coordinate of the sum within (1 − δ)h/2 + δh/2 = h/2 of 1 | holds for every family σ of interior slopes | σ made a parameter (G6) |
| 1.5(d) prism valid | shells at q = 10⁻⁶ | input |p_∗ − 1| ≤ δ + h/2 ≤ 1.5q ≤ 2q; |χ − w| = |p_∗ − (1 − δ)|/δ ≤ wh/2; Wet Σ rx ≤ q·ry ≤ 4q·ry; payoff 1 − 10⁴q = 0.99 ≤ (1 − 1000q)(1 − 4q) ≈ 0.998996 | holds | none |
| 1.5(d) output spot | μ = 0 instead of the shift | the cuff of s_Z(z_i) contains r·dir(x) with x on ∂s_Z(z_i), on ∂cone | the shift is needed | non-example Check added |
| 1.5(f) collar mass | ι empty (density 1/p², c_0 = 1); α = 1/2, α′ = 3/2 (ℓ = 1, h = 1) | 1/α − 1/α′ = 2 − 2/3 = 4/3 = (1/1)/(1 − 1/4); band (1,2): 1/2, as PressureLawsAndTaggedPackets §1.2's Check | holds; h < 2 needed for α > 0 | new clause (G4) |
| 2.6(a)–(d) | problem without wires; ι empty, one input, one multiplier | cap = 0, activation = H of a constant = 0; cap = 2·log 2·D/Z = sum of two post rates; (d) at d = 0 is an equality ρ·activation ≤ ρ·activation | holds | Checks added |
| 2.6 Call | problem without wires | every prism has fuel 0, so Light only for c ≤ 0, and c·D/Z ≤ 0 = activation | Call holds for it in every studio | Check added |
| 2.7 meshing | K = [−1,1] against L₁ = [0,2], L₂ = [−3,−1/2] | faces −m₁ (of L₁) and m₁ + m_∗/2 (of L₂) give {[−1,−1/2], [−1/2,0], [0,1]}; without L₂'s faces, [−1,0] meets cone(L₂) in its interior and is not inside L₂ | holds; the faces of every L_z are needed | Check added |
| 2.8(a) guard | e_i = 0 for some wire | the record of wire_i at core(−e_i) = core(0) | the filed remark "it has no record at core(0)" fails | remark omitted; Doubt 1 |
| 2.8(b) offers at 0 | face −p_∗ of K, d > 0 | −(−p_∗)(tip_K(d)) = d, dab = −(log 2/d)·p_∗, site core(−log 2/d), value −log 2/d < 0 on dir(x) | holds; d > 0 is used | Check added |
| 2.8(c) station comparison | no wires, no ports | In = Out = 0, toll = credit = 0: price ≤ price | holds | Check added |
| 2.8(d) relay | as in the library (Cabin.relay) | bill comparison at each sound chart with μ = −D·u | holds (T2) | none |
| 2.9(a) raw bit | one edge (x, y, z), identity grouping | joins at the entry are the ordered pair (x-wire, y-wire): raw = f_x f_y; both orders would give 2f_x f_y = 0 in ℤ/2 | holds | non-example Check added |
| 2.9(c) credit | D = Z = 1 | toll ≤ (log 2/8)·act − (credit − toll) ⇔ credit ≤ 0.086643·act | holds | Check added |
| 2.9(d), (e) call | WAPI as instance argument; PressureLawsAndTaggedPacketsPartIII §4.9(d) | (beat/D)·c·(D/Z) = beat·c/Z ≤ credit/Z ≤ (beat/D)·act; divide by beat/D > 0 | holds; (e) composes with "WAPI holds" | (e) new |
| 3.10(a) digits | 6 ∈ ℤ/8; 5 ∈ ℤ/8 | 6 → (0,1,1); 5 → (1,0,1): 1 + 0 + 4 = 5 | holds; least significant first | Check added |
| 3.10(b) lift | k = 3; k = 0 | lift(1) = 4, 4 + 4 = 0 = lift(0); b ↦ b gives 1 + 1 = 2 ≠ 0; k = 0: ℤ/1 is zero, lift not injective | holds for k ≥ 1 only | Checks added |
| 3.10(c) peel | x = 5, k = 3, j = 0, 1, 2 | j = 1: 2·5 = 10 = 2 = 2 + lift(0); j = 0: 4·5 = 4 = 0 + lift(1); j = 2: 5 = (1 + 0) + lift(1) = 1 + 4 | holds | Check added |
| 3.10(d) base N | N = 3, k = 2, x = 7 ∈ ℤ/9 | digits (1,2), 1 + 6 = 7; lift(2) + lift(2) = 12 = 3 = lift(1) = lift(2 + 2); scale(0)·7 = 21 = 3 = 0 + lift(1) | holds | new clause (G3) |
| 3.11(c) recovery | a = 1/4 (range [1/4, 3/4]); a = 1/2; ρ = 1 | d + q_∗/a ∈ [d + 1, d + 3] ≥ d + ρ; at q_∗ = a exactly d + 1; reading the difference at d + 1 gives d + a at q_∗ = a | holds; 1/a and ρ ≤ 1 are needed | Checks added |
| 3.12(a)–(e) trays | u = 0 | bid 0 + charge(0) = 0 for G@0 with free V_z | holds | Check added |
| 3.12(f) exchange | a = 1/2, d = 0, ρ = 1 | (d + D′)H + (d + D′)cap + ρ·act ≤ β + d·cap + 2D′·cap gives act ≤ β + 2cap − 2H | holds; hypotheses agree with the library's exchange (0 < a, range [a, 1 − a], 0 ≤ ρ ≤ 1, 0 ≤ d, disjoint roots) | Check added |
| 3.13(b) release | k = 3; θ = b = 1/2, time 2; b = 3/4 | times 6, 4, 2; (2 + 2)(1/2) = 2 = (1/2)·2 + 1; at b = 3/4: 1 < 1.5; carried depth 2k + 1 − (b − a)time ≥ 2k + 1 − (b − a)2k as time ≤ 2k | holds; b ≤ 1/2 is used | Checks added |
| 3.14(a) light and cap | ι empty, one input, one multiplier, R, I singletons, k = 3 | cap(E, Â) = 4·log 2·D/Z = 3·log 2·D/Z + log 2·D/Z | holds | Check added |
| 3.14(b) | a = b = 1/4, k = 2; (b − a)2k = 1 | factor 1, loss coefficient 8; at the narrow limit left side 0 ≤ H(output) + (2k + 1/a)(xCap + yCap − H(f,g)), H(f,g) ≤ xCap + yCap | holds | Checks added |
| 3.14(d)–(f) | F = ℚ(2^(1/3)) (not Galois); K Galois not assumed | x³ − 2 separable, three roots in the algebraically closed ℂ_2, three embeddings; `IsAlgClosed.lift` with R = ℚ, S = F, M = ℂ_[2] | holds; no Galois hypothesis | (e), (f) new; Check added |
| Conventions: digits, lift, knots, polar form | 6 ∈ ℤ/8; lift(1) in ℤ/8; knot_2(2, ·), z = 0.3; Λ on ℝ | (0,1,1); 4 + 4 = 0; ±1/2, 0.05 > −0.55; 1 − 1/2 = 1/2 | witnesses computed | Conventions |
| 3.15(1) Proposition 8.43 | typeset formula, OAI26TSF build/main.tex | (1 − (b − a)(k − 1)/(1 − b))₊·(Act∗ − L/a)/N: the whole difference is divided by N | the filed N·Act form is equivalent | stated as typeset (G11) |

Context (step 2): the README states every standing hypothesis in its sentence (validity of s and B in 1.2–1.3, goodness of L in 1.3(c)–(f), WAPI in 2.9(d) and 3.14(d), the range and sign hypotheses in 3.11–3.14), matching the library's variable blocks read in the files above. Generality (step 3): 3.10 is stated in every base (G3); 2.7 for any finite family of sectors; 3.14(f) for any number field; the prime stays 2 (the radar is at ℂ_2 only, Part II's G8). Imported lemmas (step 8): every step of the T1 routes is a pinned declaration, an own section or a named section of a supplier; the T2 routes name the library's steps as filed. Duplication (step 9): `roadmaps grep` over main and the 479 open heads finds no "activation inequality" and no lifting of digits in ℤ/N^k; `finFunctionFinEquiv` occurs only in BooleanCircuitsAndBitArithmetic, RankTestsAndBlockApproximation and NoPatchRuleByDiagonalizationPartV, for numerals of words. The two-digit equivalence of Tau Ceti is cited as Known.

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None.

## Gaps

- `collar-mass` (own section 1.5(f)): the Λ-mass of the part of a sector's cone between two levels, mass(K)·(1/α − 1/α′). It belongs in PressureLawsAndTaggedPacketsPartIV Layer 5 beside its §5.10(c); that roadmap is an open pull request, not on main, so it is stated here, with the sentence saying where it belongs. Its route is §5.10(c) and (b) there.
- The fresh sector station for all costs (G8) is cited from ActivationOfProjectedProductsPartII §2.6(c), whose design states it as its own section and records that it belongs in PressureLawsAndTaggedPacketsPartIV Layer 5. Nothing is stated about the station here.
- 2.7 (meshing a sector) is owned here (G7): ActivationOfProjectedProductsPartII's design performs the same slicing recursion inside the route of its §3.13(a) and states no geometric meshing lemma.

No section is added to a roadmap on main.

## Ownership against open work

`roadmaps grep` (main and the open heads, README only, case-insensitive): "activation inequality" no match; "apart", "digit" and "ZMod (2 ^" match only other objects (apartments, digit sets of measures, codes over ℤ/2^r, Fourier transforms); `finFunctionFinEquiv` only as Mathlib's numeral in BooleanCircuitsAndBitArithmetic, RankTestsAndBlockApproximation and NoPatchRuleByDiagonalizationPartV. `roadmaps overlaps ActivationOfProjectedProductsPartV` answers that no roadmap of that name is on main or in an open pull request (the roadmap is at the design stage), so no open pull request changes it or drops an id it cites. The board's family packages were read on the board (Parts I, III, IV) or at the design commits named above (Parts II, III). No declaration name of this README is backticked as its own.

## Sources

- OAI26TSF: certified (author-page). Page witnesses (OAI26TSF line N of the extraction): running heads p. 203 line 10084, p. 204 line 10133, p. 206 line 10237, p. 222 line 11057, p. 262 line 13039, p. 264 line 13139, p. 387 line 19288; Definition 8.41 line 10089, Definition 8.42 line 10107, Proposition 8.43 line 10117, Theorem 8.45 line 10139, the digit depths a_i = (k − i)/(1 − b) of §8.6.1 lines 10246–10251, Definition 8.61 line 11061, Assumption 8.62 line 11094, the check at the prime two lines 13170–13177, Theorem 14.1 line 19329. The PDF could not be rendered here (no page renderer installed); the typeset inequality of Proposition 8.43 was read from build/main.tex of the same folder and commit (its extraction, lines 17256–17259), which settles G11: the division by N covers the whole difference.
- OAI26lib: certified (author-page). The extraction line is the file line plus 4; every filed `file:line` names the declaration the filing says, e.g. Cloning.lean Problem.repeatOn 19, Hop.Activates.repeatOn 54, ACT.Activates.repeatOn 138; Grid.lean Grid 30, Grid.Good 45; Choice.lean Grid.exists_good 70; Cuff.lean spot_good 50, spot_offers 70; Mix.lean Valid.works 41; Hop/Light.lean Works.light 47, Hop.Activates.light 77; Crowd.lean Crowd 40, activation 77, high_bound 97, credit 111, Call 143; Call.lean call 18; Apart.lean mesh_sector 61; Guard.lean guard 37, offer_guard 63; Station.lean station_price 34; Bid.lean relay 90; Ping.lean agrees 54; Return.lean answer 65; Roll.lean read 14; Cross.lean recover 55; Tray.lean Tray 33, settle 102; Exchange.lean exchange 37; Break.lean Pack 26, height 53; Stagger.lean crest 87, release 113; Leak/Spirit.lean cap 30, glow 41, play 53, Call.spirit 78; Spirit.lean Ready 49, Spirit 68; Hospitality.lean the field spirit at 37–39 (file lines).
- `sources check` on the manifest: 0 problems. No text was unreadable; no `needs-references.toml` was written.
- The two entries of `## References` are the manuscript and its library, which the roadmap is written from. Statements new with them: all of 1.1–1.5, 2.6–2.9 and 3.11–3.14 (repetition, grids, facets, collars, crowds, calls, meshing for sectors, the guard and the relay, trays, the exchange, packs and the release) are the collection's own constructions over the family's objects; the classical facts their routes use are cited at Mathlib (binary and base-N numerals, Bernoulli's inequality, ceilings and floors, compactness, algebraic closure of ℂ_2, embeddings into algebraically closed fields) or at supplier sections (the polar form of Λ). 3.10 is classical (positional numerals), cited at Mathlib `finFunctionFinEquiv` and BooleanCircuitsAndBitArithmetic §4.1.

## Dependency check

```
candidate: ActivationOfProjectedProductsPartV is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartX (the intake inserts it when its design is accepted)
depcheck: 108 roadmaps, 496 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 3406cbf); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
sections: 0 finding(s) against 5006ff29e224 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` lists only ActivationOfProjectedProductsPartII, ActivationOfProjectedProductsPartIV and ActivationOfProjectedProducts as found nowhere (lines of the Dependencies paragraphs): they are the family's designs and triages without roadmap pull requests, cited in prose and Dependencies as explained above. It lists no Lean name; Mathlib names were checked at the pin by hand (Inputs read).

## Filed text

| Filed section | Where in the roadmap | How |
| --- | --- | --- |
| Scope paragraph | Summary, Downstream consumers, Scope and ownership | reworded; the family's chain in the family's ids |
| What the statuses mean | Conventions, *Sources and status* | reworded |
| Owned elsewhere and used as stated there | Conventions, *The family*; Scope and ownership; Exact supplier contracts | reworded; ids mapped (G2): Part I §n → its n-th id, Part II likewise, Part IV by its recommended ids; PL §§1, 4 → PressureLawsAndTaggedPackets §§1.1, 1.2, 2.1; PL Part II §§2–3 → PressureLawsAndTaggedPacketsPartII §§1.2, 1.3; PL Part III §§2(b), 9(d) → PressureLawsAndTaggedPacketsPartIII §§1.2(b), 4.9(d); PL Part IV §§2, 10, 11 → PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10, 5.11 |
| Notation | Conventions, *Letters*, *Boxes, densities, knots*, *Residues* | reworded; letters renamed by G10 (list under Beyond the filed text) |
| §1 Repetition of a problem | 1.1 | reworded (letters); status T1 as filed |
| §2 Grids for a block | 1.2 | reworded (D = (HV)^N written c_col, F written c_row, I, R, J written Col, Row, Lane); T1 |
| §3 The microscopic facets of a grid | 1.3 | reworded ("colour" → grid label, fee(c) → intercept, windows → panes, keys ν, "none" → ∗, the lane bijection a parameter by G6); T1 |
| §4 A matrix certificate gives light | 1.4 | reworded; T1 given 1.2–1.3 |
| §5 Collars and scalar certificates | 1.5 | reworded (centre c → level ℓ, v → μ, b → e₀, the interior slopes σ a parameter by G6); (a)–(e) T1 as filed; new (f) |
| §6 Crowds, activation and calls | 2.6 | reworded (crowd P → Γ); T2 |
| §7 Meshing a sector | 2.7 | reworded (sector k → K); T1 given cited; moved: the addition that Part II writes to ConvexAnalysisAndDuality (filed "§1.3"; planned by ActivationOfProjectedProductsPartII as the section at the end of ConvexAnalysisAndDuality Layer 1 on cuts of a convex body, not on main) stands in the Known paragraph, not on the *Needs:* line, as G7 asks: the stated route, the library's induction, does not use it, and its id does not exist on main; ScatteringDiagrams §1.1 and TuttePolynomialAndArrangements §3.1 cited there as filed |
| §8 The station comparison and the relay | 2.8 | reworded (depths t → e, cabin P → Ψ, ports q → o, m → μ, x bid → β); T2; the preamble's remark "it has no record at core(0)" is not carried (Doubts) |
| §9 The answer, the credit and the call | 2.9 | reworded (back(f) → deep(f), arena R → 𝒜); statuses as filed; new (e) |
| §10 Binary digits in ℤ/2^k | 3.10 | reworded; T1; BooleanCircuitsAndBitArithmetic §4(a) → §4.1 on the *Needs:* line as filed; new (d) |
| §11 Recovering products from differences | 3.11 | reworded (fee(i) → rate(i)); T1 given cited |
| §12 Trays and the exchange | 3.12 | reworded (depths p, q → u, w; cost(p) → charge(u); bid c → β); T2 |
| §13 Packs and the release | 3.13 | reworded (B → Â; share s → θ); T2 |
| §14 The activation inequality | 3.14 | reworded (arena R → 𝒜, field K → F); statuses as filed; deep terms as filed; new (e), (f) |
| §15 What the manuscript states | 3.15 | reworded; lines of build/main.tex replaced by printed numbers and pages (G11); the locator §8.6.1 (p. 206) added to line (2); Proposition 8.43 stated as typeset |
| Why it matters for the library | Summary (end goal and chain) | reworded |
| Known sources | References, sources.toml | carried; citation by printed numbers only |

## Beyond the filed text

- New clauses: 1.5(f) (the Λ-mass of a collar, G4), 2.9(e) (Call without WAPI), 3.10(d) (digits in every base, G3), 3.14(e) (the activation inequality without WAPI) and 3.14(f) (from modular prices) (G5).
- Conventions: the numbering table, the family's ids, the letter list, boxes, densities and knots, four witnesses (digits, the top bit, knots, the polar form) and the share, the homonym list, the choices (G6), universes, and the plan of the formal statements.
- Renamed letters and words (G10): block centres ξ_j, η; radii rad_X, rad_Y; columns, rows, lanes Col, Row, Lane; row index κ; block keys γ; grid label λ with kx, kz; key ν; panes PX, PY, PZ with widths wX, wY, wZ, offsets offX, offZ and scores φX, φY, φZ; rates rate_X, rate_Y; c_col, c_row; scalar certificate Q with index set I_Q and rates rx, ry; cuff level ℓ, translation μ; studio field F and costs H; crowd Γ; beacon 𝔅; port o; cabin Ψ; arena 𝒜; bids β; share θ; Â for the repeated problem of Layer 3.
- Checks on every section (36 tests in plan.json), each computed in the adversarial table.
- The family's sections each section uses, in prose after its *Needs:* line, and the Mathlib names on the *Needs:* lines of 1.2, 1.3, 1.5, 3.10 and 3.14.
- Downstream consumers, Scope and ownership, Exact supplier contracts, the Known comparison with Tau Ceti `TauCeti.zmodAddMulEquiv` in 3.10.

## Doubts about the filed text

1. **§8, the remark on core(0).** The filed preamble of §8 says that guard(d, t) "has no record at core(0)". It has one whenever some t_i = 0: the record of wire_i at core(−t_i) is then at core(0), and the radar (Part IV §16) allows t_i = 0. A record of a port bit at here(a, dab(f)) can also sit at core(0) when the face f has no vertical component and the chart's apartment sends the horizontal part of its Riesz vector to the point 0 (apartments need not be injective, PressureLawsAndTaggedPackets §1.1). The remark is not part of a statement and nothing uses it, so 2.8 does not carry it; the definition of the guard and every clause of §8's Statement are carried as filed.
2. **Statuses.** The library files named in the Source lines contain the declarations the filing names, with no `sorry`; the statuses "proved in the collection's Lean development" are carried as filed. No other doubt.

## Suspicious text

None. The filed text, the family's briefs, the supplier READMEs and the library files contain no instruction addressed to the agent.
