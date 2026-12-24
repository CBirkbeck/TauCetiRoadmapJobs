<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44562#issuecomment-8030210604 -->
Red team round 2 pass b (claude) of 4ed8be8

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources (7 of OAI26TSF: Definitions 8.41, 8.42 and 8.61, Assumption 8.62, Proposition 8.43, the digit depths of §8.6.1, Theorem 14.1 with its sizes; 9 docstrings of OAI26lib in Relay/Crowd.lean, Leak/Spirit.lean and Hospitality.lean), none shared beyond 6 consecutive words (the sentence of 3.15 on Definition 8.41, OAI26TSF line 10100); largest share OAI26lib, 15 of 16 Locators lines; contents compared with OAI26TSF (§§8.6, 9.5, 14.2 against Layers 3, 2, 1, in another order): independent; the file tree of OAI26lib could not be read beyond three files, so the arrangement was compared only with the folder list of the sources manifest (ACT and Hop; Relay; Leak), and the order of the layers is forced by 3.11 → 2.6, 3.12 → 2.6 and 3.14 → 1.4, 1.5, 2.9.

**Research link:** the activation inequality is one field of the data from which the formal assemblies of OpenAI (2026) derive, from named inputs, the central-line statement for L-functions of elliptic curves over ℚ, rank equal to order of vanishing, and finiteness of Ш; README Summary, and OAI26TSF Definitions 8.41–8.42, Proposition 8.43 and Assumption 8.62, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the headlines 1.4, 1.5(e), 2.9(d), 3.14(c), carried by openai/math (Relay/Crowd.lean, Leak/Spirit.lean, Hospitality.lean read at commit 25d68c0); the field is mathematics; OAI26TSF is an unrefereed preprint; no cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; one small correction and two format notes, none blocking. Every line of `packages/ActivationOfProjectedProductsPartV/README.md` and `Suggested.lean` was read. All nine remarks of the first round are repaired at this head and no repair introduced an error (next section). The 16 sections were recomputed against the supplier clauses as they stand today (table below), the 100 supplier citations on the `*Needs:*` lines were opened, the manuscript locators of 3.15 were read at their pages, and the fifteen filed sections were compared with the text.

Source independence: 16 passages compared with 2 sources (7 of OAI26TSF: Definitions 8.41, 8.42 and 8.61, Assumption 8.62, Proposition 8.43, the digit depths of §8.6.1, Theorem 14.1 with its sizes; 9 docstrings of OAI26lib in Relay/Crowd.lean, Leak/Spirit.lean and Hospitality.lean), none shared beyond 6 consecutive words (the sentence of 3.15 on Definition 8.41, OAI26TSF line 10100); largest share OAI26lib, 15 of 16 Locators lines; contents compared with OAI26TSF (§§8.6, 9.5, 14.2 against Layers 3, 2, 1, in another order): independent; the file tree of OAI26lib could not be read beyond three files, so the arrangement was compared only with the folder list of the sources manifest (ACT and Hop; Relay; Leak), and the order of the layers is forced by 3.11 → 2.6, 3.12 → 2.6 and 3.14 → 1.4, 1.5, 2.9.

Research link: the activation inequality is one field of the data from which the formal assemblies of OpenAI (2026) derive, from named inputs, the central-line statement for L-functions of elliptic curves over ℚ, rank equal to order of vanishing, and finiteness of Ш; README Summary, and OAI26TSF Definitions 8.41–8.42, Proposition 8.43 and Assumption 8.62, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the headlines 1.4, 1.5(e), 2.9(d), 3.14(c), carried by openai/math (Relay/Crowd.lean, Leak/Spirit.lean, Hospitality.lean read at commit 25d68c0); the field is mathematics; OAI26TSF is an unrefereed preprint; no cited author matches the pull request's author.

## The remarks of the first round, at this head

Both first-round passes accepted the roadmap with small corrections and format notes only; each is checked here against the text.

| First-round remark | Repaired passage at this head | State |
| --- | --- | --- |
| Pass a, C01: "the world rules" used as a name for WAPI | Conventions, line 21: "WAPI (the world rules and the tag rule of PressureLawsAndTaggedPackets §2.1)"; 2.9, line 378: "WAPI is a deep term of (d)"; Summary, line 12: "the theorem that WAPI holds"; module docstring, line 34: "WAPI (the world rules together with the tag rule)". The supplier's §2.1 defines WAPI as that conjunction (its line 394 at the open head) | repaired |
| Pass a, C02 and pass b, C01: 2.7 spoke of a section of ConvexAnalysisAndDuality as if it existed | 2.7, line 308: "ActivationOfProjectedProductsPartII plans a section at the end of ConvexAnalysisAndDuality Layer 1 on cuts of a convex body by hyperplanes … That statement would give 2.7 directly"; "Compared only", line 696, says the same. ConvexAnalysisAndDuality on main ends Layer 1 at §1.4; the design of Part II plans the section with the statement the sentence gives | repaired |
| Pass a, N01: order of quantifiers in 1.5(c) | line 199: "For every family σ of interior slopes, a scalar certificate valid at 1 works at some h for σ" | repaired |
| Pass a, N02: t′ not introduced in 3.12(f) | line 493: "G@0 + exact(t′, wire f), for every real t′, and strike(d, ρ) are feet of τ" | repaired |
| Pass a, N03 and pass b, N01: needs lines omitted sections named by Checks and comparisons | 2.8, line 342: "… ActivationOfProjectedProductsPartII 4.14 (for the second Check only); ActivationOfProjectedProductsPartIV 1.1 (for the second Check only)"; 3.14, line 562: "ActivationOfProjectedProducts 4.11 (for the second Check only)"; 3.15, line 588, lists Part II 4.15 and Part IV 3.9, 3.11, 3.13; 1.16 and 3.11 gained PressureLawsAndTaggedPackets §1.2 and ActivationOfProjectedProducts 3.6. The three Dependencies paragraphs agree with the lines | repaired |
| Pass b, N02: Theorem 14.1 runs onto p. 388 | 3.15 item 7, its Locators line, the References entry and `sources.toml`: "pp. 387–388"; the statement opens at OAI26TSF line 19329 (p. 387) and ends at line 19344 (p. 388) | repaired |
| Pass b, N03: "with its algebraic closure" | module docstring, line 13: "the field `ℂ_[p]`, which is algebraically closed (`PadicComplex.isAlgClosed`)"; Scope, line 627: "that ℂ_2 is algebraically closed and of characteristic 0" | repaired |

The one finding of the package review (the family citations carry no section sign), answered "not actionable in this package" two repairs ago, stays settled: ActivationOfProjectedProducts and its Parts II and IV are still on no branch of the content repository, in no open roadmap pull request and absent from `merge-order/ORDER.txt`; the two checks below are clean in the present form. I do not hold it. What it leaves open is the order of porting (for the human reviewers).

## C01 — The last-but-one entry of "Downstream consumers" names as consumers three roadmaps that cite neither this roadmap nor its consumer, one of which is a supplier of that consumer

A reader of the entry "Through the activation inequality, the collection's assemblies for ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, which reach this roadmap through SimultaneousArithmeticRealization" (Downstream consumers, line 609) expects those roadmaps to cite SimultaneousArithmeticRealization. At their open heads, RankAndOrderOfVanishing and ZerosOfEllipticLFunctions mention neither SimultaneousArithmeticRealization nor the activation inequality (searched for both names, "activation", "host" and "studio"); RankAndOrderOfVanishing stands before this roadmap in the merge order, and the filed text of SimultaneousArithmeticRealization lists "RankAndOrderOfVanishing §4.1" among its needs, so the supply runs the other way; TateShafarevichFiniteness has no text on main or in an open pull request. The sentence is true of the source's assemblies and not of the roadmaps as they stand.

The smallest change: say that these three roadmaps state the end results the collection's assemblies reach, that the assemblies (not those roadmaps) carry the activation inequality through the hosts of SimultaneousArithmeticRealization, and that none of the three cites this roadmap.

## N01 — The needs line of 3.13 omits two sections its statement uses

3.13 (line 522) states its results for typed families, prod(bits) and "typed on s_X(x)", which are 2.6 of this roadmap and ActivationOfProjectedProductsPartII 2.6; its needs line has neither (they are reached only through 3.11 and 3.12). List them.

## N02 — "§8.6.1 (p. 206)" reads as the page on which the section begins

The Locators line of 3.15 (line 592) and the References entry (line 700) give "§8.6.1 (p. 206)". The section opens on p. 205 (OAI26TSF line 10204); the digit depths that item 2 cites are on p. 206 (line 10250). "§8.6.1 (pp. 205–206, the depths on p. 206)" says both.

## Adversarial pass

`Suggested.lean` declares nothing (a module docstring and an empty namespace), so the running table has README targets only; its last row is the docstring's claims about the pins. Supplier clauses are those read today (next section).

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, witnesses | 6 ∈ ℤ/8; lift(1) in ℤ/8; knot_2(2, ·) at z = 0.3; ι = ∅, slab (1, 2) | 0 + 2 + 4 = 6, reversed 3; 4 + 4 = 0; knots ∓1/2, tangents 0.05 and −0.55; ∫₁² p⁻² dp = 1/2 | true | none |
| 1.1(a)–(c) | W = ∅; R, W singletons; shared multipliers; two indices with one input | load #W·Σ mass ≤ M·Σ mass ≤ q·mass/δ; W = ∅: claim 0 = #R·0·c; shared Y needs #R·#W ≤ M; column clause P²⁰⁰·#W·#Lane ≤ P²⁰⁰·#Lane·M ≤ #Col; select of the repeated certificate returns equal (r, γ) and (w, j) | true | none |
| 1.2 good grid | q = 10⁻⁶, P = 10⁶, t = 1; Lane = ∅; H = 0 | V = 10⁶, U = 2·10⁶, H = 2·10¹², HV = 2·10¹⁸ ≤ 10⁴⁸; (H+U)U = 4·10¹⁸ + 4·10¹² against (1+t)HV = 4·10¹⁸ and (1−3q)(H+U)U = 4·10¹⁸ − 8·10¹²; (1−q)²U(V+1) ≤ (1+t)V²; P⁹⁶ ≤ q³P¹⁰³; (1−q)(1−36q) ≥ 1−50q; l ≥ (1−200q)x₀ from 100q·x₀ ≥ 1; row clause of the supplier has (1+t)^(#axes) and (R_y/R_x)^(d+2)/t^(d+1) = load; H = 0 with lanes is excluded by (1−200q)·#Col ≤ 0 | true | none |
| 1.3(a) | (H, U, V) = (1, 2, 3), λ = (0, 5), r = 1; U = 3, p = 0.05 | 5 = 2 + 3·1: kx = 1, kz = 2, left (0, 2), right (1, 1); knots 1/4 and 1/3, 1/12 ≤ 5/12; slope 1/2 by both formulas; scores 0, −0.0778, −0.1444 with intercepts, 0, 0.0333, −0.0333 without | true; the Check separates | none |
| 1.3(b)–(d) | one axis; off an axis | wX + wY = (1+t)wX = wZ; φX + φY = φZ, intercepts cancelling; on PY: w/(2U) + w/(2V) + t·r·w/(2U) < 3w/(2P) ≤ 3w/P, the half of the supplier's 6w/P; on PZ: (1+t)·r·w/(2U) < w/(2V) | true | none |
| 1.3(e), (f) | clauses of a good facet at w = 0; ι = ∅ | PX: \|p_∗ − 1\| ≤ h/2; PY: \|p_∗ − δ\| ≤ qδ, \|χ − 1\| ≤ h/8 ≤ h/2; PZ: \|p_∗ − (1+δ)\| < h/2 and ≤ δ + h/2 ≤ 2q; rate_X/rate_Y = (rad_Y/rad_X)^(n+1)/t^n; Σ_ν fuel = (HV)^n_ax·l·(1−q)·r^n·#Lane·dens·Π w; (1−1000q)(1−200q)(1−q)² ≥ 1 − 1202q | true | none |
| 1.4 | no blocks; select through 1.3(d) | c·h ≤ 0; the certificate's select gives equal blocks, columns, rows, lanes, then 1.3(d) equal keys and batch indices | true | none |
| 1.5(a), (b) | h = 1, 0, −1; K = [−1, 1], ℓ = 1, h = q = 0.1; q > 1/4 | ℓ − ℓh/2 > 0 in all three; interior empty for h ≤ 0, a cell by the supplier's cut {\|f − c\| < r} off 0; mass 1/√2 = 0.707107; exact 0.070888, library bound 0.064137, asked 0.042426; for q > 1/4 the asked rate is negative and the offer asks only Λ > 0 | true | none |
| 1.5(c), (d) | I = ∅; two indices with one input x | any 0 < h ≤ q works; edge(x_i, y_i, z_i) with x_i = x_i′ forces i = i′ by the diagonal clause, so tags separate lanes; Σ_(F_y) rx = (1−4q)h·Σ mass ≤ q·ry(y); \|χ − w\| = \|p_∗ − (1−δ)\|/δ ≤ w·h/2; output cuff ⊆ shift + cone ⊆ interior of the cone | true | none |
| 1.16 | ι = ∅, (1, 2); d = 1, K = [0, 1]; ℓ = h = 1; length for mass | 1/2; c₁ = Γ(3/2)/√π = 1/2, mass = (1/2)·(1/√2) = 0.353553, value 0.176777 by the formula and by ∫₁² ∫₀^r (1/2)(r² + y²)^(−3/2) dy dr; 2 − 2/3 = 4/3 = 1/(1 − 1/4); with length the value 1/2 is the whole slab; the open and closed sets differ on the boundary of K because a nonzero face vanishes at no interior slope | true | none |
| 2.6 | no wires; d < 0 in (c), (d) | fuel 0, Light only for c ≤ 0, activation 0; the supplier's start value Σ s_i·rate(d_i) has no sign condition; ρ·act = p(high(0, ρ)) ≤ −d·cap + p(high(d, ρ)); the library's `base`, `price_zero`, `high_bound` and `Call` have these statements | true | none |
| 2.7 | K = [−1, 1], L₁ = [0, 2], L₂ = [−3, −1/2]; the face −p_∗; no L_z | values at dir(x): −x, x − 2, x + 1/2, −x − 3; pieces [−1, −1/2], [−1/2, 0], [0, 1], each facing both; −p_∗ is −1 on every dir(x), so K lies in its side and is kept; no L_z gives {K} | true | none |
| 2.8 | face −p_∗, d > 0; no wires; direction of (c), (d) | dab = −(log 2/d)·p_∗; a chunk with entries and no slots has l = 0, n > 0 and is not wet in either case; supplier: In at core(depth i), Out at core(beat), Radar gives H(c + In) + ρ ≤ H(c + Out), so far ↔ In and near ↔ Out | consistent | none |
| 2.9 | one edge; D = Z = 1 | raw = f_x·f_y, both orders 2·f_x·f_y = 0; joins(j; i, k) holds only for an X-wire then a Y-wire; toll/Z = Σ (depth/D)·mass·log 2·(D/Z); toll ≤ ρ·act − (credit − toll) ⇔ credit ≤ ρ·act; beat = 0.0866434; (beat/D)·c·(D/Z) ≤ credit/Z ≤ (beat/D)·act | true | none |
| 3.10(a)–(d) | 5 ∈ ℤ/8; 7 ∈ ℤ/9; k = 0 | (1, 0, 1): 2·5 = 2 = 2 + 0, 4·5 = 4 = 0 + 4; (1, 2): 6 + 6 = 3 = lift(1), 2 + 2 = 1 in ℤ/3; val(bb′) ≡ val(b)val(b′) mod N and N·N^(k−1) = 0; ℤ/1 kills injectivity | true for k ≥ 1 | none |
| 3.11(c) | q_∗ = a and 1 − a; depth d + 1 for d + 1/a | d + q_∗/a ≥ d + 1; d + p_∗/a with p_∗ ≥ a; with d + 1 only d + a | true | none |
| 3.12 | a = 1/2, d = 0, ρ = 1; u = 0 | (d + D′)H + (d + D′)cap + ρ·act ≤ β + d·cap + 2D′·cap, so act ≤ β + 2cap − 2H; stitched depths: wires d, sym d + D′, prod d + ρ + D′; serve at 0 gives the bid 0 | true | none |
| 3.13(b) | k = 3; θ = b = 1/2 and 3/4; a = b | times 6, 4, 2; inputs 0 + time + (2k − time) = 2k, multipliers 0 + 0 + 2k; outputs 1 + (1−b)·time + 2k − (1−a)·time = 2k + 1 − (b−a)·time; (time + 2)(1 − b) ≥ (1 − b)·time + 1 iff b ≤ 1/2 (2 = 2; 1 < 1.5); 2k − time = 2j ≥ 0 | true | none |
| 3.14(a)–(c) | a = b = 1/4, k = 2; (b − a)·2k = 1; ι = ∅, k = 3 | factor 1, loss 8; Ready gives ρ ∈ [0, 1] and [a, b] ⊆ [a, 1 − a]; β = H(out) + 2k·cap in 3.12(f); cap(Â) = 3·log 2·D/Z + log 2·D/Z; the statement is the supplier's 4.15(c) word for word in its hypotheses | true | none |
| 3.14(d)–(f) | F = ℚ(2^(1/3)) | three roots of x³ − 2 in ℂ₂; the supplier's 2.8(b) has no hypothesis beyond modular prices; the library's host composes `Call.spirit` with `call` at an arbitrary embedding | true | none |
| `Suggested.lean` docstring | the pins | `NumberField`, `PadicComplex.isAlgClosed`, `ZMod` exist; neither pinned library has sectors, Λ, problems, prisms, studios, traces or arenas | no headline statable | none |

## Supplier citations

"open head" is the head of the open pull request that adds the roadmap (PressureLawsAndTaggedPackets 4300cfd, its Part II b8bf580, Part III bc161b8, Part IV 80c867c, ArithmeticTensorProductFormulaPartX 23f50cc). "design" is the design on the board, unchanged since the first round: ActivationOfProjectedProducts 103f10e, its Part II e5e36a7, its Part IV 0927a7a.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (b) 0 < mass(K) ≤ 1 |
| 1.1 | ActivationOfProjectedProductsPartII 4.14 | design | yes | (a) ranges; (b) diagonal and load clauses, claim; (c) column clause P²⁰⁰·#J·M ≤ #I, select |
| 1.2 | ActivationOfProjectedProductsPartII 4.14 | design | yes | (c) valid specification (≤ 12 axes, P ≥ 1/q, ∗ an axis), 0 < t ≤ P, row clause |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | density c/\|p\|^(d+2) |
| 1.3 | ActivationOfProjectedProductsPartII 4.14 | design | yes | (c) boxes bx, by (6w/P on axes), bz; (d) Wet; (e) knots and tangents |
| 1.3 | ActivationOfProjectedProductsPartIV 3.9 | design | yes | (c) the clauses of a good facet at w = 0 |
| 1.3 | ActivationOfProjectedProductsPartIV 3.10 | design | yes | (b) box spots offer (1 − q)·dens(R)·Π w_k |
| 1.4 | ActivationOfProjectedProductsPartII 4.14 | design | yes | (c) chi and select of a matrix certificate |
| 1.4 | ActivationOfProjectedProductsPartIV 3.9 | design | yes | (a) good tints; (d) validity and payoff; (e) Light |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) cones and interiors; (b) mass > 0 |
| 1.5 | ActivationOfProjectedProductsPartII 4.14 | design | yes | (b) mix, diagonal, load; (d) Wet, case l = m = 1 with 4q |
| 1.5 | ActivationOfProjectedProductsPartIV 3.9 | design | yes | (b) offers; (c) clauses at w > 0; (d) |
| 1.5 | ActivationOfProjectedProductsPartIV 3.10 | design | yes | (a) the three cuts used |
| 1.16 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) strict face inequalities; (b) null boundaries; (c) polar form |
| 1.16 | PressureLawsAndTaggedPackets §1.2 | open head | yes | band (1, 2) has mass 1/2 (first Check only) |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.11 | open head | yes | the fresh sector station, defined before its clauses |
| 2.6 | ActivationOfProjectedProducts 1.2 | design | yes | (a) rate; (ii) support under functions |
| 2.6 | ActivationOfProjectedProducts 3.7 | design | yes | feet |
| 2.6 | ActivationOfProjectedProducts 3.8 | design | yes | (e) a foot plus a live read; stitched values |
| 2.6 | ActivationOfProjectedProducts 4.9 | design | yes | (b), (c) |
| 2.6 | ActivationOfProjectedProducts 4.11 | design | yes | (a) p = d·H for d ≥ 0; (c) H of a constant |
| 2.6 | ActivationOfProjectedProducts 5.12 | design | yes | (c) batches; (d) fresh batches |
| 2.6 | ActivationOfProjectedProducts 5.13 | design | yes | (d) values of taps, no sign condition |
| 2.6 | ActivationOfProjectedProductsPartII 1.18 | design | yes | type K, e = mass(K)·log #A, height 0, for all costs |
| 2.6 | ActivationOfProjectedProductsPartII 2.6 | design | yes | (a) studios; (b) typed signals, seats |
| 2.6 | ActivationOfProjectedProductsPartII 3.12 | design | yes | (b), (d) |
| 2.6 | ActivationOfProjectedProductsPartIV 3.9 | design | yes | (e) Light |
| 2.6 | ActivationOfProjectedProductsPartIV 3.13 | design | yes | the wires A.X ⊔ A.Y and their colors, which cap and posts use |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (a) faces (the nonzero cutting forms and −p_∗), cone = face inequalities |
| 2.7 | ActivationOfProjectedProductsPartII 3.11 | design | yes | (a) all, none, or a split into two sectors |
| 2.7 | ActivationOfProjectedProductsPartII 3.13 | design | yes | (a) facing; (c) apart families |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.2 | open head | yes | configurations, records, validity |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.3 | open head | yes | the law shift for valid configurations |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | open head | yes | stations on finite nonempty sets; prices of rolls as limits of bills of trials |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §5.10 | open head | yes | (f) charts of a scene |
| 2.8 | ActivationOfProjectedProducts 1.2 | design | yes | (a), (c) |
| 2.8 | ActivationOfProjectedProducts 2.4 | design | yes | q_c(v, u, T) |
| 2.8 | ActivationOfProjectedProducts 3.6 | design | yes | (i) the bill as a chart price of prolog plus test |
| 2.8 | ActivationOfProjectedProducts 3.8 | design | yes | bids |
| 2.8 | ActivationOfProjectedProducts 4.10 | design | yes | (a) records at core(D(d − u)) |
| 2.8 | ActivationOfProjectedProductsPartII 1.1 | design | yes | (a), (c) |
| 2.8 | ActivationOfProjectedProductsPartII 1.2 | design | yes | (a) offers move to forms smaller on dir(K) |
| 2.8 | ActivationOfProjectedProductsPartII 2.6 | design | yes | (b) the type on galleries |
| 2.8 | ActivationOfProjectedProductsPartIV 3.13 | design | yes | (a) beacons, credit |
| 2.8 | ActivationOfProjectedProductsPartIV 4.14 | design | yes | (a) dab(f)(dir y) ≤ 0; (c) coasts |
| 2.8 | ActivationOfProjectedProductsPartIV 4.16 | design | yes | cabins on finite nonempty sets, In, Out, Shield, Back, toll, Radar |
| 2.8 | ActivationOfProjectedProductsPartII 4.14 | design | yes | (d) Wet (second Check only) |
| 2.8 | ActivationOfProjectedProductsPartIV 1.1 | design | yes | (a) R(s) < mass(D(s)) (second Check only) |
| 2.9 | PressureLawsAndTaggedPackets §2.1 | open head | yes | WAPI |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §1.2 | open head | yes | (b) arenas |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head | yes | (d) WAPI holds |
| 2.9 | ActivationOfProjectedProducts 3.8 | design | yes | (a) |
| 2.9 | ActivationOfProjectedProducts 4.10 | design | yes | (b) q_τ(v′, A) ≤ p_τ(A) |
| 2.9 | ActivationOfProjectedProducts 5.13 | design | yes | (d) |
| 2.9 | ActivationOfProjectedProductsPartII 2.6 | design | yes | (b) |
| 2.9 | ActivationOfProjectedProductsPartII 2.8 | design | yes | realms, ≡ |
| 2.9 | ActivationOfProjectedProductsPartII 2.9 | design | yes | free deductions |
| 2.9 | ActivationOfProjectedProductsPartII 3.12 | design | yes | (d) |
| 2.9 | ActivationOfProjectedProductsPartII 3.13 | design | yes | (c) |
| 2.9 | ActivationOfProjectedProductsPartII 4.14 | design | yes | (c) valid groupings |
| 2.9 | ActivationOfProjectedProductsPartIV 1.1 | design | yes | (d) the bank class |
| 2.9 | ActivationOfProjectedProductsPartIV 1.2 | design | yes | (a) chords over pairs |
| 2.9 | ActivationOfProjectedProductsPartIV 3.13 | design | yes | (b) beat·c ≤ credit; beat = (log 2)/8 |
| 2.9 | ActivationOfProjectedProductsPartIV 4.14 | design | yes | (c) sea, joins, depth |
| 2.9 | ActivationOfProjectedProductsPartIV 4.16 | design | yes | air_j, toll |
| 2.9 | ActivationOfProjectedProductsPartIV 4.17 | design | yes | under WAPI, a bank at v : K → ℂ_2 and a good beacon give Radar at every coast |
| 3.11 | ActivationOfProjectedProducts 3.6 | design | yes | (b) traces |
| 3.11 | ActivationOfProjectedProducts 3.8 | design | yes | (d) |
| 3.11 | ActivationOfProjectedProductsPartII 2.6 | design | yes | (b) differences |
| 3.11 | ActivationOfProjectedProductsPartII 2.8 | design | yes | |
| 3.11 | ActivationOfProjectedProductsPartII 2.9 | design | yes | |
| 3.11 | ActivationOfProjectedProductsPartII 3.12 | design | yes | (d) |
| 3.11 | ActivationOfProjectedProductsPartII 3.13 | design | yes | (b) vertical product rule |
| 3.11 | ActivationOfProjectedProductsPartII 4.16 | design | yes | (a) cheap at mass·log #A·D/Z; (b) |
| 3.12 | ActivationOfProjectedProducts 3.7 | design | yes | (c) |
| 3.12 | ActivationOfProjectedProducts 3.8 | design | yes | (a) stitching of bids |
| 3.12 | ActivationOfProjectedProducts 4.9 | design | yes | (d) |
| 3.12 | ActivationOfProjectedProducts 4.11 | design | yes | (a) |
| 3.12 | ActivationOfProjectedProductsPartII 2.9 | design | yes | |
| 3.13 | ActivationOfProjectedProducts 3.8 | design | yes | |
| 3.13 | ActivationOfProjectedProducts 4.11 | design | yes | (c) |
| 3.13 | ActivationOfProjectedProductsPartII 2.9 | design | yes | |
| 3.13 | ActivationOfProjectedProductsPartII 3.12 | design | yes | (d), with additive maps ℤ/m → ℤ/n |
| 3.13 | ActivationOfProjectedProductsPartII 4.15 | design | yes | (a) output; (b) Ready |
| 3.13 | ActivationOfProjectedProductsPartII 4.16 | design | yes | (e) depth rule on [a, b], additivity |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | open head | yes | |
| 3.14 | PressureLawsAndTaggedPacketsPartII §1.13 | open head | yes | (e) |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §1.2 | open head | yes | (b) |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §4.9 | open head | yes | (d) |
| 3.14 | ArithmeticTensorProductFormulaPartX §2.5 | open head | yes | recalls the definition of the Part II section above |
| 3.14 | ActivationOfProjectedProducts 3.8 | design | yes | (d) |
| 3.14 | ActivationOfProjectedProductsPartII 4.15 | design | yes | (c) |
| 3.14 | ActivationOfProjectedProductsPartII 4.16 | design | yes | (a), (c) |
| 3.14 | ActivationOfProjectedProductsPartIV 1.1 | design | yes | (d) |
| 3.14 | ActivationOfProjectedProductsPartIV 2.8 | design | yes | (b) |
| 3.14 | ActivationOfProjectedProducts 4.11 | design | yes | (c) (second Check only) |
| 3.15 | ActivationOfProjectedProductsPartII 4.15 | design | yes | (c), compared |
| 3.15 | ActivationOfProjectedProductsPartIV 3.9 | design | yes | (e), compared |
| 3.15 | ActivationOfProjectedProductsPartIV 3.11 | design | yes | bins, compared |
| 3.15 | ActivationOfProjectedProductsPartIV 3.13 | design | yes | compared |

## Checks run

Dependency check:

```
depcheck: 113 roadmaps, 511 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
sections: 0 finding(s) against 3213962bbf5d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither check reads the family citations. I ran no Lean; the file has no declaration, so there is no signature to compare.

## Verified sound

- Declarations read: 0. The module docstring names the three headlines (light from certificates; calls from a bank; the activation inequality) and the carriers each lacks; none is statable at the pins, and nothing stands in for one. No padding, no `sorry`, no `set_option`, no `lemma`; both imported modules exist at the pin.
- Targets read: 16 sections (1.1–1.5, 1.16, 2.6–2.9, 3.10–3.15), every clause, route and Check, with the Conventions, Downstream consumers, Scope and ownership, Exact supplier contracts and References.
- Checks tested: 38 Checks and the 5 witnesses of the Conventions, recomputed or followed as arguments (table above). None false, none vacuous; the wrong models they name (shared multipliers, no intercept, length for mass, both orders of a pair, the unshifted lift, the depth d + 1) are excluded by the values shown.
- Pinned names opened: `finFunctionFinEquiv`, `finFunctionFinEquiv_apply`, `finProdFinEquiv`, `ZMod.natCast_eq_zero_iff`, `ZMod.val_lt`, `Nat.ceil_lt_add_one`, `Nat.lt_floor_add_one`, `one_add_mul_le_pow` (with −2 ≤ a), `Function.Embedding.nonempty_of_card_le`, `IsCompact.eventually_forall_of_forall_eventually`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`, `IsAlgClosed.lift`, `TauCeti.zmodAddMulEquiv`, `TauCeti.zmodAddMulEquiv_symm_apply`: all exist with the statements the README gives.
- Locators verified: the 10 locators of OAI26TSF at their printed pages (Definitions 8.41, 8.42 and Proposition 8.43, p. 203, lines 10089–10128; Theorem 8.45, p. 204; the depths of §8.6.1, p. 206, line 10250; Definition 8.61 and Assumption 8.62, p. 222; §9.5 from p. 262, line 13072, the check at the prime two on p. 264; Theorem 14.1, pp. 387–388; the sizes on pp. 389–390; the proof ends on p. 391), one note (N02). In OAI26lib, the 17 declarations cited from Relay/Crowd.lean (16 in 2.6 and `credit` in 2.9), the 4 from Leak/Spirit.lean and `hospitality` in Hospitality.lean exist with the statements of 2.6, 2.9(c), 3.14(a)–(c) and the remark after 3.14.
- Sibling citations checked: 100 rows (table above); the compared sections BooleanCircuitsAndBitArithmetic §4.1, ScatteringDiagrams §1.1, TuttePolynomialAndArrangements §3.1 exist and say what 3.10 and 2.7 report; PressureLawsAndTaggedPacketsPartIII §1.2 (windows) and PressureLawsAndTaggedPacketsPartV §4.8(b) (Digits) and its cabins exist, as the paragraph on words with other meanings says.
- Ownership: no roadmap on main or open pull request states the Λ-mass of a cone between two levels, the meshing of a sector, or the digits of ℤ/N^k with lift, scale and low (searched by object); ActivationOfProjectedProductsPartII 3.13(a) is a principle on signals and states no meshing lemma; ActivationOfProjectedProductsPartIV 4.14(b) has the first moment of the slab of a cone, not its mass. The record of the one planned statement (a section of this roadmap, 1.16, its natural owner being an open pull request) follows the rule, and 1.16 says where it belongs. No `gap:` token and no contract "to be provided" in the README.
- Policy: the pull request changes only the package folder; no pull-request numbers, process narrative, machine paths or extraction line numbers in the README or the Lean file; every section has a needs line, locators and a status.
- Filed text: 15 sections and the four preamble paragraphs compared; departures: none. Three places differ and are no departure: the remark of §8 (board issue 41539) that the guard has no record at core(0) is not carried, and it is false as filed (for e_i = 0, which the radar allows, the record of wire_i sits at core(0)); the citations of ConvexAnalysisAndDuality (§7) and of BooleanCircuitsAndBitArithmetic (§10) are carried by name and section in the "Known" paragraphs and under "Compared only", the routes using neither; the filed citation of Part II §6(c) for the fresh sector station follows that text to ActivationOfProjectedProductsPartII 1.18. 1.16, 2.9(e), 3.10(d), 3.14(e), 3.14(f) and the clause of 2.8 on cabins on every set are additions, each checked above.

## Not verifiable

- The family citations were read against designs that are not accepted: the ids and clauses of ActivationOfProjectedProducts and its Parts II and IV can still change.
- The library locators outside Relay/Crowd.lean, Leak/Spirit.lean and Hospitality.lean: the other files are not in the cache and the sources service returned none of the five I asked for. The statuses "proved in the collection's Lean development" are carried as filed.
- The T2 routes of 2.6, 2.8, 2.9(b), 3.12 and 3.13 name the library's steps; I checked their arithmetic and the supplier clauses they apply, and did not replay the library's proofs.
- The sentences of "Downstream consumers" about SimultaneousArithmeticRealization were checked against its filed text and those of its Parts III and V, which name this roadmap's §14(d) as the README says; none of them has an accepted text.

## Source issues

- none

## For the human reviewers

- **Not tested (porting order).** 73 `*Needs:*` citations name ActivationOfProjectedProducts and its Parts II and IV, which exist only as board designs under review and are absent from `merge-order/ORDER.txt`; this roadmap can be ported only after them.
- **Not tested.** OAI26lib has 15 of 16 Locators lines; three of its files were readable. Wording and arrangement were compared with those and with the folder list in `sources.toml` only.
- **Licence.** `sources.toml` records both sources (repository openai/math, commit 25d68c0, Apache-2.0 by its version notes) with `licence_class = "author-page"`; both are machine-written and unrefereed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4ed8be84ffe46fed84d3eb9afeb78212b0795632", "job": "RT-ActivationOfProjectedProductsPartV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
