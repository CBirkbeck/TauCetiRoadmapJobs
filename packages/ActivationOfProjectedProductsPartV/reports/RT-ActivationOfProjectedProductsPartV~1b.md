<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44562#issuecomment-8028259713 -->
Red team round 1 pass b (claude) of db3a690

Verdict: accepted

**Source independence:** 20 passages compared with 2 sources (6 of OAI26TSF: Definitions 8.41, 8.42 and 8.61, Proposition 8.43, the digit depths of §8.6.1, Theorem 14.1 with its sizes; 14 docstrings of OAI26lib in Cloning, Cuff, Apart, Tray, Roll, Stagger, Guard, Grid, Crowd, Spirit and Hospitality), none shared beyond 5 consecutive words (the sentence of 1.1 on repeats sharing the multipliers, against the docstring of `Problem.repeatOn`, OAI26lib AX/ACT/Cloning.lean); largest share OAI26lib, 15 of 16 Locators lines; contents compared with OAI26lib (the folders ACT, Hop, Relay, Leak of EllipticRank/Apex, which carry no order): Layer 1 joins ACT and Hop and adds 1.16, Layers 2 and 3 have the scope of Relay and of Leak, the sections regroup the files, and the order of the layers is forced by 3.11 → 2.6, 3.12 → 2.6 and 3.14 → 1.4, 1.5, 2.9: independent.

**Research link:** the activation inequality is one field of the data from which the formal assemblies of OpenAI (2026) derive the central-line statement for L-functions of elliptic curves over ℚ, rank equal to order of vanishing, and finiteness of Ш; it rests on the README Summary and on OAI26TSF Definitions 8.41–8.42, Proposition 8.43 and Assumption 8.62, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the headlines 1.4, 1.5(e), 2.9(d), 3.14(c), carried by openai/math (ACT/Light.lean, Hop/Light.lean, Relay/Call.lean, Leak/Spirit.lean, read at commit 25d68c0); the field is mathematics; OAI26TSF is an unrefereed preprint; no cited author matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; one small correction and three format notes, none blocking. Every line of `packages/ActivationOfProjectedProductsPartV/README.md` and `Suggested.lean` was read; all 16 sections were recomputed (table below), every supplier section on a `*Needs:*` line was opened, every Mathlib and Tau Ceti name was opened at the pins, the manuscript locators of 3.15 were read at their pages, and the fifteen filed sections were compared with the text. The one finding of the first review (the family citations carry no section sign) was answered "not actionable in this package"; the reason holds and the finding is not raised again (below).

Source independence: 20 passages compared with 2 sources (6 of OAI26TSF: Definitions 8.41, 8.42 and 8.61, Proposition 8.43, the digit depths of §8.6.1, Theorem 14.1 with its sizes; 14 docstrings of OAI26lib in Cloning, Cuff, Apart, Tray, Roll, Stagger, Guard, Grid, Crowd, Spirit and Hospitality), none shared beyond 5 consecutive words (the sentence of 1.1 on repeats sharing the multipliers, against the docstring of `Problem.repeatOn`, OAI26lib AX/ACT/Cloning.lean); largest share OAI26lib, 15 of 16 Locators lines; contents compared with OAI26lib (the folders ACT, Hop, Relay, Leak of EllipticRank/Apex, which carry no order): Layer 1 joins ACT and Hop and adds 1.16, Layers 2 and 3 have the scope of Relay and of Leak, the sections regroup the files, and the order of the layers is forced by 3.11 → 2.6, 3.12 → 2.6 and 3.14 → 1.4, 1.5, 2.9: independent.

Research link: the activation inequality is one field of the data from which the formal assemblies of OpenAI (2026) derive the central-line statement for L-functions of elliptic curves over ℚ, rank equal to order of vanishing, and finiteness of Ш; it rests on the README Summary and on OAI26TSF Definitions 8.41–8.42, Proposition 8.43 and Assumption 8.62, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for the headlines 1.4, 1.5(e), 2.9(d), 3.14(c), carried by openai/math (ACT/Light.lean, Hop/Light.lean, Relay/Call.lean, Leak/Spirit.lean, read at commit 25d68c0); the field is mathematics; OAI26TSF is an unrefereed preprint; no cited author matches the pull request's author.

## The finding of the first review, settled

The first review's one finding was that the 73 citations of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV on the `*Needs:*` lines and in the Dependencies paragraphs carry no section sign. The repair answered "not actionable in this package". I checked the reason again and it holds: none of the three roadmaps is on the content repository's main branch, among the open roadmap pull requests, or in `merge-order/ORDER.txt` (which has, of the family, only ActivationOfProjectedProductsPartIII and this roadmap); each is a design in an open pull request of the board whose review asks for changes, at the heads the repair report names (unchanged today); the dependency and section checks below are clean in the present form; and stating the cited sections here would plan three roadmaps a second time. I do not hold the finding. I read all family citations against those three designs (table below); what remains is the order of porting, under "For the human reviewers".

## C01 — The "Known" paragraph of 2.7 speaks of a section of ConvexAnalysisAndDuality as if it were there

A reader who follows the sentence "The section that ActivationOfProjectedProductsPartII adds at the end of ConvexAnalysisAndDuality Layer 1, on cuts of a convex body by hyperplanes, gives the statement directly" (2.7, line 308), or the entry under "Compared only" (line 694), opens ConvexAnalysisAndDuality and finds Layer 1 ending at §1.4 (Linear alternatives): no section on cuts of a convex body exists on main or in an open roadmap pull request. The section is planned in the design of ActivationOfProjectedProductsPartII (its 3.11 cites it as the section that roadmap adds, with the expected id 1.6), which is itself not yet a roadmap.

The mathematics of the sentence is right (the cells with interior of a convex body cut by the nonconstant functions x ↦ f(dir x) are the mesh), and the route of 2.7 does not use it. The smallest change: say that the section is planned ("the section that ActivationOfProjectedProductsPartII plans to add … would give the statement directly"), in both places.

## N01 — Three sections name supplier sections that their `*Needs:*` lines do not list

The Check "No wires" of 2.8 (line 353) uses ActivationOfProjectedProductsPartIV 1.1 and ActivationOfProjectedProductsPartII 4.14; the Check "The narrow limit" of 3.14 (line 573) uses ActivationOfProjectedProducts 4.11; the comparisons of 3.15 (lines 579–586) name ActivationOfProjectedProductsPartII 4.15 and ActivationOfProjectedProductsPartIV 3.9, 3.11 and 3.13. List them, or mark them as used by the Check or the comparison only.

## N02 — The statement of Theorem 14.1 of the manuscript runs onto p. 388

3.15 item 7, its Locators line, the References entry and `sources.toml` give "the statement of Theorem 14.1 (p. 387)" and "its proof (pp. 388–391)"; the conclusion of the theorem (the lower bound for the cost of the pure task) is the first paragraph of p. 388, before the proof (OAI26TSF lines 19340–19345). "pp. 387–388" for the statement.

## N03 — The module docstring says "with its algebraic closure" for an instance that says ℂ_p is algebraically closed

`Suggested.lean`, line 13: "the field `ℂ_[p]` with its algebraic closure (`PadicComplex.isAlgClosed`)". The instance is `IsAlgClosed ℂ_[p]`; "which is algebraically closed" says it.

## Adversarial pass

`Suggested.lean` declares nothing (a module docstring and an empty namespace), so there is no row for a declaration; the docstring's claims about the pins are the last rows.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, witnesses | 6 ∈ ℤ/8; lift(1) in ℤ/8; knot_2(2, ·), z = 0.3; ι = ∅ slab (1, 2) | digits (0,1,1), 0 + 2 + 4 = 6; 4 + 4 = 0; knots −1/2, 1/2; tangents 0.05 and −0.55; ∫_1^2 p⁻² dp = 1/2 | true | none |
| 1.1(b) load | #W ≤ M; W = ∅; R, W singletons; shared multipliers | #W·Σ mass ≤ M·Σ mass ≤ q·mass(s_Y(y))/δ; W = ∅: index set empty, claim 0 = #R·0·c, no edges so every range; shared Y would need #R·#W ≤ M | true | none |
| 1.1(c) column count | block clause P²⁰⁰·#J·M ≤ #I of the supplier | P²⁰⁰·#W·#Lane ≤ P²⁰⁰·#Lane·M ≤ #Col; claim(B^(r,W)) = #W·claim(B), summed over R: #R·#W | true | none |
| 1.2 good grid | q = 10⁻⁶, P = 10⁶, t = 1; Lane = ∅; general q ≤ 10⁻⁶ | V = 10⁶, U = 2·10⁶, H = 2·10¹², HV = 2·10¹⁸ ≤ 10⁴⁸; (H+U)U = 4·10¹⁸ + 4·10¹² > 4·10¹⁸ = (1+t)HV, (1−3q)(H+U)U = 4·10¹⁸ − 8·10¹²; (1−q)U ≤ (1+t)V from U ≤ (1+t)V + 1 and q(1+t)V ≥ 1; (1−q)(1−36q) = 1 − 37q + 36q² ≥ 1 − 50q; l ≥ (1−100q)x₀ − 1 ≥ (1−200q)x₀ as 100q·x₀ ≥ 1; (1+load)·l ≤ #Row/c_row − 1 < m | true | none |
| 1.3(a) | (H,U,V) = (1,2,3), λ = (0,5), r = 1; U = 3, p = 0.05 | kx = 1, kz = 2, left (0,2), right (1,1); knots 1/4 and 1/3, 1/12 ≤ 5/12; slope 1/2 both ways; knot_U(r,a′) − knot_UV(r,λ₂) = (r/UV)(V/2 − b′ − 1/2), modulus ≤ r(V−1)/(2UV) < r/(2U); scores 0, −0.0778, −0.1444 with intercepts, 0, 0.0333, −0.0333 without | true | none |
| 1.3(b), (c) | one axis; off an axis | wX + wY = (1+t)wX = wZ; centres add; slope·(p−ξ) − c² + slope·(p′−η) + c² = slope·(p+p′−ξ−η); on PY: w/(2U) + w/(2V) + t·r·w/(2U) < 3w/(2P) ≤ 3w/P, the half of the supplier's width 6w/P; on PZ: (1+t)·r·w/(2U) < w/(2V) | true | none |
| 1.3(e) Wet | supplier's Wet, rectangular case | rate_X/rate_Y = (rad_Y/rad_X)^(n+1)/t^n = load(B); l(rate_X + rate_Y) = (1+load)·l·rate_Y ≤ m·rate_Y; #Lane ≤ q²·l | true | none |
| 1.3(f), 1.4 payoff | q = 10⁻⁶; ι = ∅ | (HUV)^n_ax keys, U^n_ax·Π wX = r^n·Π w; (1−1000q)(1−200q)(1−q)² ≥ 1 − 1202q ≥ 1 − 10⁴q (0.998798 ≥ 0.99); U·wX(∗) = r·h | true | none |
| 1.4 | certificate without blocks | claim 0; prism without facets asks c·h ≤ 0 | true | none |
| 1.5(a) | h = 1; h = 0; h < 0 | ℓ − ℓh/2 = ℓ/2 > 0; interior empty at h ≤ 0, and ∅ = Mom ∩ {0 < −1} is allowed by the supplier's cut rule (form 0, bound −1 ≠ 0) | true | none |
| 1.5(b) | K = [−1,1], ℓ = 1, h = q = 0.1 | mass 0.7071068; exact 0.0707107/0.9975 = 0.070888; library bound 0.0707107/1.1025 = 0.064137; asked 0.6·0.1·0.7071068 = 0.042426; (1−4q)(1+q/2)² = 1 − 3q − 3.75q² − q³ < 1 | true | none |
| 1.5(c) | quantifier order "some h, for every σ" | sum of the cuffs has level s₂ + s₃ with \|s₂+s₃−1\| ≤ (1−δ)h/2 + δh/2 = h/2; slope of p + p′ − h·dir(σ) is v + h(v−σ)/(S−h), \|v−σ\| bounded on the compact sectors, so one h serves every σ as well | true in either reading | none |
| 1.5(d) | tint (q, h, δ, (1−δ)/δ) against the supplier's goodness | \|p_∗−1\| ≤ δ + h/2 ≤ 2q; \|χ − w\| = \|p_∗−(1−δ)\|/δ ≤ w·h/2; \|p_∗−δ\| ≤ δh/2 ≤ qδ; Σ_(F_y) rx = (1−4q)h·Σ mass ≤ q·ry(y) ≤ 4q·ry(y); (1−1000q)(1−4q) ≥ 1 − 1004q ≥ 1 − 10⁴q | true | none |
| 1.16 | ι = ∅, (1,2); d = 1, K = [0,1], (1,2); ℓ = h = 1; length in place of mass | 1 − 1/2 = 1/2; mass = (1/2)·[x/√(1+x²)]_0^1 = 0.353553, value 0.176777; 2 − 2/3 = 4/3 = 1/(1 − 1/4); with length 1 the value 1/2 is the whole slab (total angular mass 1) | true; wrong variant excluded | none |
| 2.6 Call, cap | no inputs; ι = ∅ with one input and one multiplier | an input spot must be covered by an input and have interior of positive Λ-mass, so no input slots, fuel 0, Light only for c ≤ 0, activation 0; cap = 2·log 2·D/Z | true | none |
| 2.6(d) | d real, ρ ≥ 0 | ρ·act = p(high(0,ρ)) ≤ p(exact(−d, sym)) + p(high(d,ρ)) = −d·cap + p(high(d,ρ)) | true; agrees with OAI26lib `high_bound` | none |
| 2.7 | K = [−1,1], L₁ = [0,2], L₂ = [−3,−1/2] | values at dir(x): −x, x − 2, x + 1/2, −x − 3; pieces [−1,−1/2], [−1/2,0], [0,1]; [0,1] ⊆ L₁, [−1,−1/2] ⊆ L₂, middle piece touches both only on its boundary; without L₂'s faces [−1,0] meets cone(L₂) inside | true | none |
| 2.8 guard | face −p_∗, d > 0 | dab = (log 2/d)·(−p_∗), value −log 2/d < 0 on every dir(x) | true | none |
| 2.8(c), (d) direction | supplier: In = Σ record(core(depth i), wire_i), Out = Σ record(core(beat), air_j) | far = Σ exact(depth(i)/D, wire_i) manifests to shift_μ In, near to shift_μ Out; price(x + In) + credit − toll ≤ price(x + Out) gives Bid(shore + far, β − (credit − toll)/Z) from Bid(shore + near, β) | consistent | none |
| 2.9(c), (d) | D = Z = 1 | toll/Z = Σ (depth(i)/D)·mass·log 2·(D/Z) with the supplier's toll = Σ depth(i)·log 2·mass; toll ≤ ρ·act − (credit − toll) ⇔ credit ≤ ρ·act; beat = 0.0866434; (beat/D)·c·(D/Z) ≤ credit/Z ≤ (beat/D)·act | true | none |
| 2.9(e), 3.14(e) | supplier at its head | PressureLawsAndTaggedPacketsPartIII §4.9(d): "WAPI holds" | true | none |
| 3.10(a)–(c) | 5, 6 ∈ ℤ/8 | 5 ↦ (1,0,1); 2·5 = 2 = 2 + 0; 4·5 = 4 = 0 + 4 | true | none |
| 3.10(d) | 7 ∈ ℤ/9; k = 0; N^i·N^(k−1−j) | (1,2); 6 + 6 = 3 = lift(1) = lift(2+2); ℤ/1 kills injectivity; exponent k−1 for i = j, ≥ k for i > j | true for k ≥ 1 | none |
| 3.11(c) | q_∗ = a; q_∗ = 1 − a | d·p_∗ + (d + 1/a)·q_∗ = d + q_∗/a ≥ d + 1; other term d + p_∗/a with p_∗ = 1 − q_∗ ≥ a | true; agrees with `recover` | none |
| 3.12(e), (f) | a = 1/2, d = 0, ρ = 1 | charge of the constant depth d is d·cap; (d+D′)H + (d+D′)cap + ρ·act ≤ β + d·cap + 2D′·cap, so ρ·act ≤ β + D′·cap − (d+D′)H; act ≤ β + 2cap − 2H | true; agrees with `exchange` | none |
| 3.13(b) | k = 3; θ = b = 1/2 and 3/4 | times 6, 4, 2; (time+2)(1−b) = (1−b)·time + 2(1−b) ≥ (1−b)·time + 1 iff b ≤ 1/2 (2 = 2; 1 < 1.5); 1 + (1−b)·time + 2k − (1−a)·time = 2k + 1 − (b−a)·time | true | none |
| 3.14(b) | ρ < 0 excluded?; a = b = 1/4, k = 2 | the supplier's Ready asks (b−a)·2k ≤ 1, 0 < a ≤ b ≤ 1/2, k > 0, so ρ ∈ [0,1] and [a,b] ⊆ [a,1−a]; β = H(out) + 2k·cap in 3.12(f) gives ρ·act ≤ H(out) + (2k+1/a)(cap − H(bits)); factor 1, loss 8 | true; the statement is the supplier's 4.15(c) | none |
| 3.14(f) | F = ℚ(2^(1/3)) | x³ − 2 separable, three roots in ℂ_2; `IsAlgClosed.lift` with R = ℚ | true | none |
| `Suggested.lean` docstring | the pins | `NumberField`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`, `ZMod` exist; no pinned declaration of sectors, Λ, problems, prisms, studios, traces, arenas | nothing statable among the headlines | N03 |

## Supplier citations

ActivationOfProjectedProducts and its Parts II and IV were read in their designs on the board (the heads the repair report names, unchanged); PressureLawsAndTaggedPackets, its Parts II–IV and ArithmeticTensorProductFormulaPartX at the heads of the open pull requests that add them. In the notes, "PLPartII" abbreviates PressureLawsAndTaggedPacketsPartII.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (b) 0 < mass(K) ≤ 1 |
| 1.1 | ActivationOfProjectedProductsPartII 4.14 | design | yes | (a) ranges; (b) load clause M·Σ mass ≤ q·mass/δ, claim; (c) column clause P²⁰⁰·#J·M ≤ #I |
| 1.2 | ActivationOfProjectedProductsPartII 4.14 | design | yes | (c) specification (≤ 12 axes, P ≥ 1/q, 0 < t ≤ P), row clause with (1 − q) and exponents d+2, d+1 |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | the angular constant in dens |
| 1.3 | ActivationOfProjectedProductsPartII 4.14 | design | yes | (c) by with widths 6w/P on axes, t·w off them, \|χ − 1\| ≤ h/8, \|p_∗ − δ\| ≤ qδ; (d) Wet; (e) knots and tangents |
| 1.3 | ActivationOfProjectedProductsPartIV 3.9 | design | yes | (c) the clauses of a good facet at w = 0 |
| 1.3 | ActivationOfProjectedProductsPartIV 3.10 | design | yes | (b) box spots offer (1 − q)·dens(R)·Π w_k |
| 1.4 | ActivationOfProjectedProductsPartII 4.14 | design | yes | (c) the clauses chi and select of a matrix certificate |
| 1.4 | ActivationOfProjectedProductsPartIV 3.9 | design | yes | (a) good tints (δ ≤ qh at w = 0); (d) validity and payoff; (e) Light |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) cones and their interiors; (b) mass > 0 |
| 1.5 | ActivationOfProjectedProductsPartII 4.14 | design | yes | (b) mix, diagonal and load clauses; (d) Wet, scalar case, with 4q |
| 1.5 | ActivationOfProjectedProductsPartIV 3.9 | design | yes | (b) spots and offers; (c) clauses at w > 0; (d) |
| 1.5 | ActivationOfProjectedProductsPartIV 3.10 | design | yes | (a) cuts by {p_∗ > a}, {\|f − c\| < r}, translates of cone interiors |
| 1.16 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) strict face inequalities; (b) null boundaries; (c) the polar form |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes | yes | the fresh sector station on a finite nonempty alphabet |
| 2.6 | ActivationOfProjectedProducts 1.2 | design | yes | (a) rate; (ii) support under functions |
| 2.6 | ActivationOfProjectedProducts 3.7 | design | yes | test values and feet |
| 2.6 | ActivationOfProjectedProducts 3.8 | design | yes | (e) a foot plus a live read is a foot |
| 2.6 | ActivationOfProjectedProducts 4.9 | design | yes | (b) start values; (c) signals supported on s are live at roots(s, d) |
| 2.6 | ActivationOfProjectedProducts 4.11 | design | yes | (a) p(A@0 + exact(d, f)) = d·H for d ≥ 0; (c) H of a constant is 0 |
| 2.6 | ActivationOfProjectedProducts 5.12 | design | yes | (c) seats and batches; (d) batches off a finite set of roots |
| 2.6 | ActivationOfProjectedProducts 5.13 | design | yes | (d) exact(t, sym) is a foot; value Σ s_i·rate(d_i) |
| 2.6 | ActivationOfProjectedProductsPartII 1.18 | design | yes | type K, slope mass(K)·log #A, height 0 |
| 2.6 | ActivationOfProjectedProductsPartII 2.6 | design | yes | (a) studios; (b) typed signals, seats |
| 2.6 | ActivationOfProjectedProductsPartII 3.12 | design | yes | (b) colorful signals; (d) projections keep support |
| 2.6 | ActivationOfProjectedProductsPartIV 3.9 | design | yes | (e) Light |
| 2.6 | ActivationOfProjectedProductsPartIV 3.13 | design | section exists | no clause of 2.6 uses it; carried from the filed text |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) faces, cone = face inequalities |
| 2.7 | ActivationOfProjectedProductsPartII 3.11 | design | yes | (a) the trichotomy all, none, split |
| 2.7 | ActivationOfProjectedProductsPartII 3.13 | design | yes | (a) facing; (c) apart families |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.2 | yes | yes | configurations, validity, holding, records |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes | the law shift: C_v(shift_r x) = C_v(x) for valid x |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | stations are ready reels on a finite nonempty Ω; prices of rolls under good T are limits of bills of trials |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (f) charts of a scene |
| 2.8 | ActivationOfProjectedProducts 1.2 | design | yes | (a) charts, emb_c; (c) sound charts |
| 2.8 | ActivationOfProjectedProducts 2.4 | design | yes | q_c(v, u, T) |
| 2.8 | ActivationOfProjectedProducts 3.6 | design | yes | (i) the bill as a chart price of prolog plus test |
| 2.8 | ActivationOfProjectedProducts 3.8 | design | yes | bids |
| 2.8 | ActivationOfProjectedProducts 4.10 | design | yes | (a) q_c = (P_v(M_c(u, X)) − P_v(0))/Z, records at core(D(d − u)) |
| 2.8 | ActivationOfProjectedProductsPartII 1.1 | design | yes | (a) q_b(u) = price_v(u + man(t)) without probes; (c) offers add |
| 2.8 | ActivationOfProjectedProductsPartII 1.2 | design | yes | (a) offers move to forms smaller on dir(K) |
| 2.8 | ActivationOfProjectedProductsPartII 2.6 | design | yes | (b) the type on the gallery of large sound charts |
| 2.8 | ActivationOfProjectedProductsPartIV 3.13 | design | yes | (a) beacons, credit |
| 2.8 | ActivationOfProjectedProductsPartIV 4.14 | design | yes | (a) dab(f)(dir y) ≤ 0 for d > 0; (c) coasts, depth |
| 2.8 | ActivationOfProjectedProductsPartIV 4.16 | design | yes | cabins on finite nonempty sets, In, Out, Shield, Back, toll, Radar |
| 2.9 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the world rules and WAPI |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | (b) arenas for costs at v |
| 2.9 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (d) WAPI holds |
| 2.9 | ActivationOfProjectedProducts 3.8 | design | yes | (a) a valid value is at most every bid |
| 2.9 | ActivationOfProjectedProducts 4.10 | design | yes | (b) q_τ(v′, A) ≤ p_τ(A) for a foot |
| 2.9 | ActivationOfProjectedProducts 5.13 | design | yes | (d) |
| 2.9 | ActivationOfProjectedProductsPartII 2.6 | design | yes | (b) |
| 2.9 | ActivationOfProjectedProductsPartII 2.8 | design | yes | realms and ≡ |
| 2.9 | ActivationOfProjectedProductsPartII 2.9 | design | yes | free deductions append at fee 0 |
| 2.9 | ActivationOfProjectedProductsPartII 3.12 | design | yes | (d) projection additive up to ≡ |
| 2.9 | ActivationOfProjectedProductsPartII 3.13 | design | yes | (c) resolution over an apart cover |
| 2.9 | ActivationOfProjectedProductsPartII 4.14 | design | yes | (c) valid groupings |
| 2.9 | ActivationOfProjectedProductsPartIV 1.1 | design | yes | (d) the bank class |
| 2.9 | ActivationOfProjectedProductsPartIV 1.2 | design | yes | (a) chords over ordered pairs |
| 2.9 | ActivationOfProjectedProductsPartIV 3.13 | design | yes | (b) Light gives a good beacon with beat·c ≤ credit; beat = (log 2)/8 |
| 2.9 | ActivationOfProjectedProductsPartIV 4.14 | design | yes | (c) sea(j), joins |
| 2.9 | ActivationOfProjectedProductsPartIV 4.16 | design | yes | air_j = chord − Σ echo; toll |
| 2.9 | ActivationOfProjectedProductsPartIV 4.17 | design | yes | under WAPI a bank at v : K → ℂ_2 and a good beacon give Radar at every coast |
| 3.11 | ActivationOfProjectedProducts 3.8 | design | yes | (d) functions and tuples of live signals are live |
| 3.11 | ActivationOfProjectedProductsPartII 2.6 | design | yes | (b) differences of typed signals are typed |
| 3.11 | ActivationOfProjectedProductsPartII 2.8 | design | yes | realms |
| 3.11 | ActivationOfProjectedProductsPartII 2.9 | design | yes | |
| 3.11 | ActivationOfProjectedProductsPartII 3.12 | design | yes | (d) |
| 3.11 | ActivationOfProjectedProductsPartII 3.13 | design | yes | (b) the product rule, vertical form |
| 3.11 | ActivationOfProjectedProductsPartII 4.16 | design | yes | (a) cheap at mass·log #A·D/Z, tuples add; (b) projections of live signals are live |
| 3.12 | ActivationOfProjectedProducts 3.7 | design | yes | (c) q(T@0) = 0 |
| 3.12 | ActivationOfProjectedProducts 3.8 | design | yes | (a) stitching of bids |
| 3.12 | ActivationOfProjectedProducts 4.9 | design | yes | (d) independent parts |
| 3.12 | ActivationOfProjectedProducts 4.11 | design | yes | (a) |
| 3.12 | ActivationOfProjectedProductsPartII 2.9 | design | yes | |
| 3.13 | ActivationOfProjectedProducts 3.8 | design | yes | |
| 3.13 | ActivationOfProjectedProducts 4.11 | design | yes | (c) H decreases under functions |
| 3.13 | ActivationOfProjectedProductsPartII 2.9 | design | yes | |
| 3.13 | ActivationOfProjectedProductsPartII 3.12 | design | yes | (d) |
| 3.13 | ActivationOfProjectedProductsPartII 4.15 | design | yes | (a) output; (b) Ready, with b ≤ 1/2 and (b − a)·2k ≤ 1 |
| 3.13 | ActivationOfProjectedProductsPartII 4.16 | design | yes | (e) the depth rule c ≤ d(1 − q) + e·q on [a, b], additivity of the output |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 3.14 | PressureLawsAndTaggedPacketsPartII §1.13 | yes | yes | (e) modular prices of a scene |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | (b) |
| 3.14 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (d) |
| 3.14 | ArithmeticTensorProductFormulaPartX §2.5 | yes | yes | recalls PLPartII §1.13(e) |
| 3.14 | ActivationOfProjectedProducts 3.8 | design | yes | (d) |
| 3.14 | ActivationOfProjectedProductsPartII 4.15 | design | yes | (c) the inequality, with the factor, the loss and the hypotheses of 3.14(b) |
| 3.14 | ActivationOfProjectedProductsPartII 4.16 | design | yes | (a), (c) H(f, g) ≤ xCap + yCap |
| 3.14 | ActivationOfProjectedProductsPartIV 1.1 | design | yes | (d) |
| 3.14 | ActivationOfProjectedProductsPartIV 2.8 | design | yes | (b) costs with a bank arena at every prime and every ring map into ℂ_p |

## Checks run

Dependency check:

```
depcheck: 110 roadmaps, 504 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8); ArithmeticTensorProductFormulaPartX (#8408 at 23f50cc)
sections: 0 finding(s) against 4e55f5ec8392 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither check reads the family citations (see the settled finding). I ran no Lean.

## Verified sound

- Declarations read: 0 (the file states nothing; its docstring names the three headlines and the carriers each lacks, and I agree that none is statable: sectors, Λ, activation problems, prisms, studios, traces, arenas and banks are in neither pinned library). Padding: none. No `set_option`, no `sorry`, no `lemma`.
- Targets read: 16 sections (1.1–1.5, 1.16, 2.6–2.9, 3.10–3.15), every clause, route and Check.
- Checks tested: 38 Checks and the 5 witnesses of the Conventions; 36 Checks recomputed with values (table above); the Check "No wires" of 2.8 and the Check "Shards do not share multipliers" of 1.1 followed as arguments. None false, none vacuous.
- Pinned names opened: `finFunctionFinEquiv`, `finFunctionFinEquiv_apply`, `finProdFinEquiv` (Fin m × Fin n ≃ Fin (m * n)), `ZMod.natCast_eq_zero_iff`, `ZMod.val_lt`, `Nat.ceil_lt_add_one`, `Nat.lt_floor_add_one`, `one_add_mul_le_pow` (hypothesis −2 ≤ a), `Function.Embedding.nonempty_of_card_le`, `IsCompact.eventually_forall_of_forall_eventually`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`, `IsAlgClosed.lift`, `TauCeti.zmodAddMulEquiv`, `TauCeti.zmodAddMulEquiv_symm_apply` (inverse x ↦ (val x mod m, val x div m)): all exist with the statements the README gives.
- Locators verified: the 10 locators of OAI26TSF at their printed pages (Definitions 8.41, 8.42 and Proposition 8.43 on p. 203, lines 10089–10128; Theorem 8.45, p. 204; the depths (k − i)/(1 − b) of §8.6.1, p. 206; Definition 8.61 and Assumption 8.62, p. 222; §9.5 from p. 262 with the check at the prime two on p. 264; §14.2 and Theorem 14.1, p. 387; the sizes ⌊(1+t)S⁴⌋, ⌊S⁴⌋ on p. 389 and ⌊S⁷⌋ on p. 390), one note (N02). Every declaration name on the 15 Locators lines of OAI26lib was found, by its last component, in the file it is cited from (30 files). The statements of `spot_good` (0 < c, h ≤ 1, v ∈ cone), `spot_offers` (0 < h ≤ q ≤ 1/10), `recover`, `exchange`, `price_zero`, `high_bound`, `credit`, `Call`, `call` (with the instance WAPI), `release`, `Call.spirit` and the structure `Pack` agree with 1.5(a), (b), 3.11(c), 3.12(f), 2.6(d), 2.9(c), 2.6, 2.9(d), 3.13(b) and 3.14(c).
- Sibling citations checked: 91 rows (table above); the "Compared only" sections BooleanCircuitsAndBitArithmetic §4.1, ScatteringDiagrams §1.1 and TuttePolynomialAndArrangements §3.1 exist; PressureLawsAndTaggedPacketsPartV §4.8(b) (Digits of a mode) exists.
- Ownership: no roadmap on main or open pull request states the Λ-mass of a cone between two levels, the meshing of a sector, or digits of ℤ/N^k (searched by object); `Suggested.lean` declares no name. The record in `additions.json` for the collar mass (a section of this roadmap, 1.16, because its natural owner is an open pull request) follows the rule, and 1.16 says where it belongs.
- Policy: `git diff --stat origin/main...HEAD` shows only the package folder; no pull-request numbers, process narrative, machine paths or extraction line numbers in the README or the Lean file.
- Filed text: 15 sections and the four preamble paragraphs compared; departures: none. (The remark of the filed §8, board issue 41539, that the guard has no record at core(0) is not carried; it fails when some e_i = 0, which the radar allows, and the earlier reports record it as a doubt. The addition to ConvexAnalysisAndDuality named on the filed `Needs` line of §7 stands in the "Known" paragraph and under "Compared only"; the route does not use it: C01.)

## Not verifiable

- The family citations were read against designs that are not accepted: the ids and clauses of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV can still change in their repair rounds.
- The Check "No wires" of 2.8 rests on the goodness of a stencil in ActivationOfProjectedProductsPartIV 1.1(a) (a slot's rate is positive and below the mass of its window); I read the opening of that clause, not the whole definition of a good stencil.
- The sentences of "Downstream consumers" about SimultaneousArithmeticRealization and its Parts III and V: the first is a design on the board whose section 4.16 cites this roadmap; the Parts are filed targets only.
- The T2 routes of 2.6, 2.8, 2.9(b), 3.12 and 3.13 name the library's steps; I compared statements and hypotheses with the library's declarations, and did not replay the proofs.

## Source issues

- none

## For the human reviewers

- **Not tested (porting order).** 73 `*Needs:*` citations name ActivationOfProjectedProducts and its Parts II and IV, which exist only as board designs under review and are absent from `merge-order/ORDER.txt`; this roadmap can be ported only after them, and then takes the section signs.
- **Licence.** `sources.toml` records both sources (repository openai/math, commit 25d68c0, Apache-2.0 by its version note) with `licence_class = "author-page"`; both are machine-written and unrefereed.
- **Arrangement.** Layers 2 and 3 have the scope of the folders Relay and Leak of OAI26lib, and Layer 1 that of ACT and Hop; the filed text of board issue 41539 fixes these three layers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "db3a690d637944d85383f59161f6b1d9913908c5", "job": "RT-ActivationOfProjectedProductsPartV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
