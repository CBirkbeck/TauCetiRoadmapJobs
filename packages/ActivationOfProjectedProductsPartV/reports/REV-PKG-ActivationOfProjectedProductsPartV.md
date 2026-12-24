<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44562#issuecomment-8024377427 -->
Review (claude) of 9a5d6a0

Verdict: needs_changes

**Source independence:** 13 passages compared with 2 sources (8 docstrings of OAI26lib, 5 passages of OAI26TSF), none shared beyond 6 consecutive words (the description of Definition 8.41 in 3.15, a dozen words the definition forces); largest share OAI26lib, 15 of 16 sections' locators; contents compared with OAI26lib (its folders ACT, Hop, Relay, Leak under EllipticRank/Apex): Layer 1 joins two folders and adds 1.16, the sections group several files each and split two files (Ping, Crowd) between 2.6 and 2.9, and the orders 1.2 → 1.3 → 1.4, 2.6–2.8 → 2.9 and 3.10–3.13 → 3.14 are forced by the Dependencies lines: independent.

**Research link:** the activation inequality is one field of the data from which the formal assemblies of OpenAI (2026) derive the central-line statement for L-functions of elliptic curves over ℚ, rank equal to analytic rank, and finiteness of Ш; README Summary, and OAI26TSF Definitions 8.41–8.42, Proposition 8.43, Assumption 8.62.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline 3.14(c), (d) and the notions Call, crowd, light are carried by openai/math (Leak/Spirit.lean, Relay/Call.lean, Relay/Crowd.lean, read at commit 25d68c0), which meets the published-mathematics, personal-mathematics and importance tests; the field is mathematics; no refereed source exists (OAI26TSF is an unrefereed preprint).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The 73 citations of Parts I, II and IV on the `*Needs:*` lines are of roadmaps that no check can read, and they are written without the section sign so that no check tries

   Every section of the roadmap except 1.16, 3.10 and the comparison 3.15 is stated in terms of objects of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV (problems and certificates, light and prisms, traces and bids, beacons and the radar). A reader who schedules the work from the `*Needs:*` lines, and the tools that build the merge order from them, see none of these suppliers: the citations read `ActivationOfProjectedProductsPartII 4.14`, `ActivationOfProjectedProducts 3.8`, with the full name and no `§`, 23 of Part I, 32 of Part II and 18 of Part IV on the `*Needs:*` lines (lines 79, 111, 155, 175, 212, 287, 310, 342, 380, 456, 495, 522 and 562) and as many again in the three Dependencies paragraphs. The house rule asks for the name with a sign on those lines because an id with no sign is dropped whenever this roadmap has a section of that number, and it has sections 1.1, 1.2, 2.6, 2.8, 2.9, 3.10, 3.11, 3.12 and 3.13, all of which are also ids cited from the family.

   How I know that the edges are lost and why the sign was left out. The three roadmaps are board packages with a submitted design each and nothing more: none is on the content repository's main branch, none is an open roadmap pull request, and none is in the merge order (which has ActivationOfProjectedProductsPartIII at line 537 and this roadmap at line 568, right after ArithmeticTensorProductFormulaPartX). The dependency check reports `110 roadmaps, 506 edges, 0 problem(s)` and the section check `0 finding(s)`, with the family absent from the list of roadmaps it read. On a copy of the README in which I wrote the sign into every family citation of the `*Needs:*` lines and Dependencies paragraphs, the section check gives 23 lines `UNRESOLVED: … ActivationOfProjectedProducts §…: no roadmap has that name`, one for each citation of Part I, and the dependency check still places the roadmap where it is. So the package passes both checks only in the form that hides the edges, and as it stands it would be ported ahead of three suppliers whose sections exist nowhere a pull-request review can open them.

   The citations themselves are right. I read each cited section in the three submitted designs and each states what is used (the table below); the sign is the only change the text needs. The smallest repair: when Parts I, II and IV have text that the checks resolve (their designs accepted and placed before this roadmap in the merge order, or their roadmaps opened as pull requests), write each family citation of the `*Needs:*` lines and Dependencies paragraphs with the sign, grouped by roadmap (`ActivationOfProjectedProducts §§1.2, 3.7, 3.8, 4.9, 4.11, 5.12 and 5.13; ActivationOfProjectedProductsPartII §§1.18, 2.6 and 3.12; ActivationOfProjectedProductsPartIV §§3.9 and 3.13` for 2.6), and rerun both checks. Until then the citations should not be removed, and the supplier sections should not be restated here: what is missing is the suppliers' text, not anything in this one.

**Summary.** The mathematics of the package is sound and it carries the filed text: I recomputed the routes and Checks of all fifteen sampled sections, found all 201 library declarations it locates, and read every one of the 91 supplier citations in the text of the supplier, with no false statement, no missing hypothesis and no departure from the filed text. One finding blocks: 73 of those citations, on thirteen of its sixteen `*Needs:*` lines, are of three roadmaps (Parts I, II and IV of the family) that are not on main, not open roadmap pull requests and not in the merge order, and they are written without the section sign, so that neither check reads them and nothing orders this roadmap after its suppliers. The repair is the sign on each citation, which can be made only once those three roadmaps have text the checks resolve; nothing in the statements changes. There is one small correction and one format note, neither blocking.

Source independence: 13 passages compared with 2 sources (8 docstrings of OAI26lib, 5 passages of OAI26TSF), none shared beyond 6 consecutive words (the description of Definition 8.41 in 3.15, a dozen words the definition forces); largest share OAI26lib, 15 of 16 sections' locators; contents compared with OAI26lib (its folders ACT, Hop, Relay, Leak under EllipticRank/Apex): Layer 1 joins two folders and adds 1.16, the sections group several files each and split two files (Ping, Crowd) between 2.6 and 2.9, and the orders 1.2 → 1.3 → 1.4, 2.6–2.8 → 2.9 and 3.10–3.13 → 3.14 are forced by the Dependencies lines: independent.

Research link: the activation inequality is one field of the data from which the formal assemblies of OpenAI (2026) derive the central-line statement for L-functions of elliptic curves over ℚ, rank equal to analytic rank, and finiteness of Ш; README Summary, and OAI26TSF Definitions 8.41–8.42, Proposition 8.43, Assumption 8.62.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headline 3.14(c), (d) and the notions Call, crowd, light are carried by openai/math (Leak/Spirit.lean, Relay/Call.lean, Relay/Crowd.lean, read at commit 25d68c0), which meets the published-mathematics, personal-mathematics and importance tests; the field is mathematics; no refereed source exists (OAI26TSF is an unrefereed preprint).

## C01 — 2.8 takes a cabin on an arbitrary set α, and on Ω_E in clause (d), while the section it cites defines cabins on finite nonempty sets only

In 2.8 (line 324) Ψ is "a cabin on a set α (Part IV §4.16)", with α = Ω_E in (d), and the route of (c) pulls the cabin back along maps of label sets to the finite sets on which the radar speaks. ActivationOfProjectedProductsPartIV §4.16, in its submitted design, opens "A *cabin* on a finite nonempty set α". The library agrees with this package: in AX/Radar/API.lean the cabin is a structure over any type and only the radar statement quantifies over finite nonempty α, and `station_price` (AX/Relay/Station.lean) and `relay` (AX/Relay/Bid.lean, a cabin on `E.Ω`) carry no finiteness. One clause in 2.8 would close the gap: "a cabin on a set α is the data of Part IV §4.16 (bits wire_i and echo_(j,K) on α, with air, In, Out and the port bits by the same formulas), for any set α; the radar of that section speaks of the finite nonempty ones". The other way to close it is in Part IV, by dropping "finite nonempty" from its definition and keeping it in the radar statement.

## N01 — The Check of 2.7 writes the two faces as −m₁ and m₁ + m_∗/2, while the Letters paragraph and every other section write momentum coordinates as p

In "An interval against two" (line 320) the forms would read −p₁ and p₁ + p_∗/2.

## Supplier citations

Parts I, II and IV were read in their submitted designs on the board (the only text they have); the PressureLawsAndTaggedPackets parts and ArithmeticTensorProductFormulaPartX at the heads of their open roadmap pull requests. "I", "II", "IV" abbreviate ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and ActivationOfProjectedProductsPartIV; "PL" abbreviates PressureLawsAndTaggedPackets.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PLPartIV §5.10 | yes | yes | (b): 0 < mass(K) ≤ 1 |
| 1.1 | II 4.14 | design | yes | (a) range, (b) scalar certificate with the load clause M·Σ mass ≤ q·mass/δ, (c) blocks with P²⁰⁰·#J·M ≤ #I |
| 1.2 | II 4.14 | design | yes | (c): row clause with (R_y/R_x)^(d+2)/t^(d+1), which is load(B) at n = d + 1 |
| 1.3 | PLPartIV §5.10 | yes | yes | (c): density c/\|p\|^(d+2) |
| 1.3 | II 4.14 | design | yes | (c) boxes bx, by (width 6w/P on axes), bz; (d) Wet; (e) knots and tangents |
| 1.3 | IV 3.9 | design | yes | (c): goodness of a facet for a tint, the clauses for w = 0 |
| 1.3 | IV 3.10 | design | yes | (b): a box in {p_∗ > a} offers (1 − q)·dens(R)·Π w_k |
| 1.4 | II 4.14 | design | yes | (c): validity of a matrix certificate, clauses chi and select |
| 1.4 | IV 3.9 | design | yes | (d), (e): valid prism with claim c, Light |
| 1.5 | PLPartIV §5.10 | yes | yes | (a) cones closed, interior by strict inequalities; (b) |
| 1.5 | II 4.14 | design | yes | (b) scalar certificates, (d) Wet in the case l = m = 1 |
| 1.5 | IV 3.9 | design | yes | (b): offers r if max(r, 0) < Λ(interior); (c), (d) |
| 1.5 | IV 3.10 | design | yes | (a): cuts by {\|f − c\| < r} when 0 ∉ U, by a translated cone interior, and {0 < −1} = ∅ |
| 1.16 | PLPartIV §5.10 | yes | yes | (a), (b) null boundaries, (c) polar form for f ≥ 0 vanishing on {p_∗ ≤ 0} |
| 2.6 | PLPartIV §5.11 | yes | yes | the fresh sector station of a sector with a finite nonempty alphabet |
| 2.6 | I 1.2 | design | yes | (a) rate(d) = e(d)·D/Z; (c) supported; (ii) support passes to functions and products |
| 2.6 | I 3.7 | design | yes | feet, valid tests |
| 2.6 | I 3.8 | design | yes | (a) stitching of bids; (d) liveness; (e) A + exact(d, f) a foot for f live at A |
| 2.6 | I 4.9 | design | yes | (b) q_start(roots(s, d)) = d·Σ e(r); (c) f supported on s is live at roots(s, d) |
| 2.6 | I 4.11 | design | yes | (a) p(A@0 + exact(d, f)) = d·H(A, f) for d ≥ 0 |
| 2.6 | I 5.12 | design | yes | (c) seats and batches; (d) batches off every finite set of roots |
| 2.6 | I 5.13 | design | yes | (d) Σ e(r) = Σ rate(d_i) for a batch |
| 2.6 | II 1.18 | design | yes | identity of type K, slope mass(K)·log #A, height 0 |
| 2.6 | II 2.6 | design | yes | (a) studios; (b) typed signals, the signals of a seat |
| 2.6 | II 3.12 | design | yes | (b), (d): proj_J keeps support and is typed on J |
| 2.6 | IV 3.9 | design | yes | (e) Light |
| 2.6 | IV 3.13 | design | exists | cited as filed; no clause of 2.6 uses it (the package's report says so) |
| 2.7 | PLPartIV §5.10 | yes | yes | (a) faces and cones |
| 2.7 | II 3.11 | design | yes | (a): all, none, or the split (K ∩ side(f), K ∩ side(−f)) |
| 2.7 | II 3.13 | design | yes | (a) faces; (c) apart |
| 2.8 | PLPartII §§1.2 and 1.3 | yes | yes | configurations, holding, shifts and pull-backs; costs with the law shift |
| 2.8 | PLPartIV §§2.2 and 5.10 | yes | yes | clocks, the horizon, trials, kits; (f) charts of a scene |
| 2.8 | I 1.2 | design | yes | (a), (c) sound charts |
| 2.8 | I 2.4 | design | yes | prices on a chart |
| 2.8 | I 3.6 | design | yes | (i) the bill as a chart price of prolog plus test |
| 2.8 | I 3.8 | design | yes | bids |
| 2.8 | I 4.10 | design | yes | (a) q_c = (P_v(M_c(u, X)) − P_v(0))/Z, records at core(D(d − u)) |
| 2.8 | II 1.1 | design | yes | (a) q_b(u) = price_v(u + man(t)) for a test without probes; (c) offers |
| 2.8 | II 1.2 | design | yes | (a) an offer at p gives one at every q below p on dir(K) |
| 2.8 | II 2.6 | design | yes | (b) a typed signal has its type on the gallery of large sound charts |
| 2.8 | IV 3.13 | design | yes | (a) beacons, credit |
| 2.8 | IV 4.14 | design | yes | (a) dab(f)(dir y) ≤ 0 for y ∈ K, d > 0; (c) coasts |
| 2.8 | IV 4.16 | design | partly | Shield, Back, In, Out, toll, Radar as used; cabins on finite nonempty α only (C01) |
| 2.9 | PL §2.1 | yes | yes | WAPI |
| 2.9 | PLPartIII §§1.2 and 4.9 | yes | yes | (b) arenas at v : K → ℂ_p; 4.9(d) "WAPI holds" |
| 2.9 | I 3.8 | design | yes | (a) Bid(v, T, x) with T valid gives q ≤ x |
| 2.9 | I 4.10 | design | yes | (b) q_τ(v′, A) ≤ p_τ(A) for a foot |
| 2.9 | I 5.13 | design | yes | (d) q_start(taps(s)) = Σ s_i·rate(d_i) |
| 2.9 | II 2.6 | design | yes | (b) |
| 2.9 | II 2.8 | design | yes | agreement ≡ |
| 2.9 | II 2.9 | design | yes | what every realm deduces is appended at fee 0 |
| 2.9 | II 3.12 | design | yes | (d) additivity of proj_J up to ≡ |
| 2.9 | II 3.13 | design | yes | (c) x ≡ Σ proj_(R_i)(x) over an apart cover of the cone interior |
| 2.9 | II 4.14 | design | yes | (c) validity of a grouping |
| 2.9 | IV 1.1 | design | yes | (d) the bank class, for v : K → ℂ_p |
| 2.9 | IV 1.2 | design | yes | (a) chords over ordered pairs |
| 2.9 | IV 3.13 | design | yes | (b) Light(A, c) gives a good beacon with beat·c ≤ credit, beat = (log 2)/8 |
| 2.9 | IV 4.14 | design | yes | (c) sea(j), joins, depth(i) = 2·beat/minima(i) |
| 2.9 | IV 4.16 | design | yes | air_j = chord − Σ echo; toll = Σ depth(i)·log 2·mass |
| 2.9 | IV 4.17 | design | yes | under WAPI, a bank at v : K → ℂ_2 and a good beacon give Radar at every coast |
| 3.11 | I 3.8 | design | yes | (d) products of live signals |
| 3.11 | II 2.6 | design | yes | (b) differences of typed signals are typed |
| 3.11 | II 2.8, 2.9 | design | yes | realms; free deductions |
| 3.11 | II 3.12 | design | yes | (d) |
| 3.11 | II 3.13 | design | yes | (b) held at c ≤ a·p_∗ + b·q_∗ on pairs at level 1 |
| 3.11 | II 4.16 | design | yes | (a) typed with alphabet A is cheap at mass(K)·log #A·D/Z; (b) projections and sums of live signals are live |
| 3.12 | I 3.7 | design | yes | (c) q(T@0) = 0 |
| 3.12 | I 3.8 | design | yes | (a) |
| 3.12 | I 4.9 | design | yes | (d) values add over disjoint roots |
| 3.12 | I 4.11 | design | yes | (a) |
| 3.12 | II 2.9 | design | yes | |
| 3.13 | I 3.8 | design | yes | |
| 3.13 | I 4.11 | design | yes | (c) H does not increase under functions |
| 3.13 | II 2.9 | design | yes | |
| 3.13 | II 3.12 | design | yes | (d) |
| 3.13 | II 4.15 | design | yes | (a) output; (b) Ready: 0 < a ≤ b ≤ 1/2, (b − a)·2k ≤ 1, k > 0 |
| 3.13 | II 4.16 | design | yes | (e) the depth rule under a range, additivity of the output |
| 3.14 | PL §2.1 | yes | yes | |
| 3.14 | PLPartII §1.13 | yes | yes | (e) modular prices of a scene |
| 3.14 | PLPartIII §§1.2 and 4.9 | yes | yes | |
| 3.14 | ArithmeticTensorProductFormulaPartX §2.5 | yes | yes | recalls PLPartII §1.13(e) |
| 3.14 | I 3.8 | design | yes | (d) pairs of live signals are live |
| 3.14 | II 4.15 | design | yes | (a) xCap, yCap; (c) the inequality, in the form of 3.14(b) |
| 3.14 | II 4.16 | design | yes | (a) H ≤ κ for a cheap live signal; (c) input-typed f cheap at xCap |
| 3.14 | IV 1.1 | design | yes | (d) |
| 3.14 | IV 2.8 | design | yes | (b) costs with a bank arena at every prime and every v : K → ℂ_p, for a scene with modular prices |

Also resolved, outside the `*Needs:*` lines: BooleanCircuitsAndBitArithmetic §4.1 (words and numerals), ScatteringDiagrams §1.1, TuttePolynomialAndArrangements §3.1 and ConvexAnalysisAndDuality Layer 1 exist on main under those ids; PressureLawsAndTaggedPacketsPartV §4.8(b) defines Digits and its §3.7(c) cabins, as "Words with other meanings" says; SimultaneousArithmeticRealization's submitted design cites this roadmap's 3.14 on the Dependencies line of its section on hosts and uses 3.14(d) in that section's route, as Downstream consumers says.

## Adversarial table

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.1(b), (c) | load at (r, y); R empty; W empty; M ≥ 1 to 1 | left side #W·Σ mass ≤ M·Σ mass ≤ q·mass(s_Y)/δ; R empty: no indices, claim 0 = 0·#W·c; W empty: claim 0; column clause P²⁰⁰·#W·#Lane ≤ P²⁰⁰·#Lane·M ≤ #Col | true; library `Hop.Activates.repeatOn`, `ACT.Activates.repeatOn` carry `Nat.card W ≤ M` and conclude at 1 with claim card R·card W·claim |
| 1.2 | q = 10⁻⁶, P = 10⁶, t = 1; Lane empty | V = 10⁶, U = 2·10⁶, H = 2·10¹², HV = 2·10¹⁸; (H + U)U = 4·10¹⁸ + 4·10¹² > 4·10¹⁸ = (1 + t)HV; (1 − 3q)(H + U)U = 4·10¹⁸ − 8·10¹²; (1 − q)(1 − 36q) = 1 − 37q + 36q² ≥ 1 − 50q; l ≥ (1 − 100q)x₀ − 1 ≥ (1 − 200q)x₀ from 100q·x₀ ≥ 1 | every inequality of (i)–(iv) holds; `exists_good` has hypotheses `s.Valid`, `B.Valid s 1` |
| 1.3(a) | (H, U, V) = (1, 2, 3), λ = (0, 5), r = 1; U = 3, p = 0.05 | kx = 1, kz = 2, left = (0, 2), right = (1, 1); knots 1/4 and 1/3, 1/12 ≤ 5/12; slope 1/2 by both formulas; knot_U − knot_UV = (r/UV)(V/2 − b′ − 1/2); scores 0, −0.0778, −0.1444 with intercepts and 0, 0.0333, −0.0333 without | true; the intercept is needed |
| 1.3(c), (e), (f) | half-widths; ι empty | PZ: (1 + t)rw/(2U) < w/(2V); PY: w/(2U) + w/(2V) + trw/(2U) ≤ 3w/(2P); rate_X/rate_Y = (rad_Y/rad_X)^(n+1)/t^n; Σ_ν fuel = (HV)^n_ax·l·(1 − q)r^n·#Lane·dens·Πw; (1 − 1000q)(1 − 200q)(1 − q)² ≥ 1 − 1202q ≥ 1 − 10⁴q | true |
| 1.4 | no blocks | claim 0, prism without facets, c·h ≤ 0 | true; agrees with the Check "Empty facets and prisms" of Part IV §3.9 |
| 1.5(a) | h < 0, h = 0, 0 < h ≤ 1 | cuff empty; cuff in {p_∗ = ℓ}, interior empty = {0 < −1}; ℓ − ℓh/2 ≥ ℓ/2 > 0 | true for every h ≤ 1; `spot_good` has `0 < c`, `h ≤ 1`, `v ∈ K.cone` |
| 1.5(b) | K = [−1, 1], ℓ = 1, h = q = 1/10 | mass 0.707107; exact 0.0707107/0.9975 = 0.070888; library bound /1.1025 = 0.064137; asked 0.042426; (1 − 4q)(1 + q/2)² = 1 − 3q − 3.75q² − q³ < 1 | true; `spot_offers` has `0 < h ≤ q ≤ 1/10`, `b ≤ (1−4q)·h/c·mass` |
| 1.5(d) | shells, Wet, payoff | \|p_∗ − 1\| ≤ δ + h/2; \|χ − w\| = \|p_∗ − (1 − δ)\|/δ ≤ wh/2; Σ rx = (1 − 4q)h·Σ mass ≤ q·ry; (1 − 1000q)(1 − 4q) = 1 − 1004q + 4000q² ≥ 1 − 10⁴q | true |
| 1.16 | ι empty, (α, α′) = (1, 2); d = 1, K = [0, 1]; the cuff at ℓ = h = 1; wrong model length(K) | c₀ = 1: 1 − 1/2 = 1/2; c₁ = 1/2, mass = (1/2)·[x/√(1 + x²)]₀¹ = 0.353553, times 1/2 = 0.176777; 1/(1/2) − 1/(3/2) = 4/3 = 1/(1 − 1/4); length 1 would give 1/2, the whole slab | true; excluded wrong model computed |
| 2.6 | no wires; (c) at depth 1, ι empty; (d) with d < 0 | cap 0, no x-slots (an x-spot must be covered and offer a positive rate), fuel 0, Light only for c ≤ 0; cap = 2·log 2·D/Z; stitch: depths −d + d = 0 and −d + d + ρ = ρ, so ρ·act ≤ −d·cap + p(high(d, ρ)) | true; `high_bound` has `0 ≤ ρ`, every d |
| 2.7 | K = [−1, 1], L₁ = [0, 2], L₂ = [−3, −1/2]; no L_z | cuts at 0 and −1/2; three pieces; [0, 1] ⊆ L₁, [−1, −1/2] ⊆ L₂, [−1/2, 0] has cone interior off both; [−1, 0] would meet cone(L₂) without lying in L₂; empty family gives {K} | true; `mesh_sector` states apart, cover of the cone, facing |
| 2.8 | face −p_∗; no wires | dab = −(log 2/d)·p_∗, value −log 2/d < 0 on dir(x); a chunk (0, m, n > 0) fails n ≤ q²·0 and l = m = 1, so no entries; credit = toll = 0 | true; `station_price`, `relay` as stated, cabin on any set (C01) |
| 2.9(c), (d) | arithmetic | toll/Z ≤ ρ·act − (credit − toll)/Z ⇔ credit/Z ≤ ρ·act; beat = 0.0866434; beat·c ≤ credit gives c·D/Z ≤ act; one edge: raw = f_x·f_y, both orders would give 2f_x f_y = 0 | true; `credit`, `call [WAPI] (bank : Bank R)` |
| 3.10 (changed since the design: none) | x = 5 in ℤ/8; ℤ/9; k = 0 | scale(1)·5 = 2 = 2 + 0; scale(0)·5 = 4 = 0 + 4; 7 = 1 + 2·3, lift(2) + lift(2) = 12 = 3 = lift(1); ℤ/1 not injective | true |
| 3.11(c) | q_∗ = a | d·p_∗ + (d + 1/a)·q_∗ = d + q_∗/a ≥ d + 1 ≥ d + ρ; with depth d + 1 only d + a | true; `recover` has `0 < a`, `Range a (1−a)`, `ρ ≤ 1` |
| 3.12(f) | a = 1/2, d = 0, ρ = 1 | (d + D′)H + (d + D′)cap + ρ·act ≤ β + d·cap + 2D′·cap; act ≤ β + 2cap − 2H | true; `exchange` has `0 ≤ ρ ≤ 1`, `0 ≤ d`, disjoint roots |
| 3.13(b) | k = 3; b = 1/2 and 3/4, time 2 | times 6, 4, 2; (time + 2)(1 − θ) ≥ (1 − b)time + 2(1 − b) ≥ (1 − b)time + 1 iff b ≤ 1/2; 2 = 2 at b = 1/2, 1 < 1.5 at b = 3/4; 1 + (1 − b)time + 2k − (1 − a)time = 2k + 1 − (b − a)time | true; `release` gives depths 2k and 2k + (1 − (b − a)·2k) |
| 3.14(b)–(f) | a = b = 1/4, k = 2; (b − a)·2k = 1; F = ℚ(2^(1/3)) | factor 1, loss 8; left side 0 ≤ right side; ρ·act ≤ H(out) + (2k + 1/a)cap − (2k + 1/a)H(bits); three embeddings into ℂ_2 | true; `play`, `Call.spirit`; (e), (f) follow from PLPartIII §4.9(d) and Part IV §2.8(b) as cited |
| 3.15 | the seven comparisons against the manuscript | Definition 8.41 at OAI26TSF line 10089, 8.42 at 10107, Proposition 8.43 at 10117 (p. 203); Theorem 8.45 at 10139 (p. 204); depths (k − i)/(1 − b) at 10250 (p. 206); Definition 8.61 at 11061 with hA(1 − A/M), Assumption 8.62 at 11094 (p. 222); §9.5 from 13072 (p. 262), the check at the prime two at 13170 (p. 264); Theorem 14.1 at 19329 (p. 387), proof from 19345 (p. 388) | every locator and page right; printed page numbers equal page positions (running heads read at pp. 204, 223, 388) |
| Summary headlines | against 1.1, 1.4, 1.5(e), 2.9(e), 3.14(c), (e), (f) | same hypotheses in each | agree |

## Verified sound

- **Elaboration.** `lake env lean` on `packages/ActivationOfProjectedProductsPartV/Suggested.lean` from the content repository: no output, no warning. The file declares nothing, so there is no `sorry`, nothing for the one-tactic probe and no signature to compare; no `set_option`, no sorry'd data.
- **Headline theorems.** Light from certificates (1.1, 1.4, 1.5(e)), calls from a bank (2.9(d), (e)), the activation inequality (3.14(c)–(f)). None is statable at the pins: activation problems, sectors with their angular measure, Λ on Mom, prisms, studios, traces, arenas, beacons and cabins are in neither pinned library (searched by object), and none is a few simple definitions away. The module docstring names each headline with the carriers it lacks. Nothing is padding.
- **Library names at the pin.** Mathlib: `finFunctionFinEquiv`, `finFunctionFinEquiv_apply` (Algebra/BigOperators/Fin.lean), `finProdFinEquiv` (Logic/Equiv/Fin/Basic.lean), `ZMod.natCast_eq_zero_iff`, `ZMod.val_lt` (Data/ZMod/Basic.lean), `Nat.ceil_lt_add_one`, `Nat.lt_floor_add_one` (Algebra/Order/Floor/Semiring.lean), `one_add_mul_le_pow` with −2 ≤ a (Algebra/Order/Ring/Pow.lean), `Function.Embedding.nonempty_of_card_le` (Data/Fintype/EquivFin.lean), `IsCompact.eventually_forall_of_forall_eventually` (Topology/Compactness/Compact.lean), `PadicComplex.isAlgClosed`, `PadicComplex.charZero` (NumberTheory/Padics/Complex.lean), `IsAlgClosed.lift` (FieldTheory/IsAlgClosed/Basic.lean). Tau Ceti: `TauCeti.zmodAddMulEquiv`, `TauCeti.zmodAddMulEquiv_symm_apply` (TauCeti/Data/ZMod/AddMulEquiv.lean). All exist; no backticked name is presented as this roadmap's own.
- **Source locators.** All 34 file locators of the README resolve at commit 25d68c0, and all 201 declaration names they list are declared in those files. For the sampled sections I compared the statements with the declarations named in the table above: hypotheses and conclusions agree. The author flagged no locator as unverified.
- **Duplication.** No roadmap on main or open states the Λ-mass of a cone between two levels (PressureLawsAndTaggedPacketsPartIV §5.10(c) has the polar form, PressureLawsAndTaggedPackets §1.2 the whole slab, Part IV §4.14(b) the first moment), the meshing of a sector, crowds or calls. 1.16 is stated here with the sentence on where it belongs, as the record of the package's one supplier statement says; its owner is an open pull request, so no unit is added there.
- **Dependency check.** `depcheck: 110 roadmaps, 506 edges, 0 problem(s)`: no UPWARD or CYCLE line (but see R01: the family's edges are not among those read).
- **Section check.** `sections: 0 finding(s)`; the citations of PressureLawsAndTaggedPackets and its Parts II, III and IV and of ArithmeticTensorProductFormulaPartX were read at the heads of their open pull requests (see R01 for the family).
- **Completeness and form.** Every section has its hypotheses, a locator, a status and a `*Needs:*` line; each layer has Examples and Dependencies; every Check was recomputed and each tests something. No machine path, pull-request number, process word or LaTeX delimiter in the README, the Lean file or the manifest; both cited works are in the manifest. `metadata.toml` has `core = true` for a number-theory roadmap.
- Overlap check: read PressureLawsAndTaggedPacketsPartIV (owner of sectors, mass and the polar form, which 1.16 cites and does not restate), PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartV (its cabins and Digits are other objects, as the README says), PressureLawsAndTaggedPacketsPartXII and ArithmeticTensorPrices on main; nothing shared.
- Downstream use: 3.14(e), the activation inequality for a studio with a bank arena at an embedding into ℂ_2, 6 clauses: studio → Part II §2.6(a); costs → PLPartII §1.3; embedding into ℂ_2 → Mathlib `PadicComplex`; arena → PLPartIII §1.2(b); bank → Part IV §1.1(d); "satisfies the activation inequality" → Part II §4.15(c), proved by 3.14(c) with 2.9(e).
- Downstream use: 3.14(f), existence of costs for a scene with modular prices and a number field, 5 clauses: scene with modular prices → PLPartII §1.13(e); number field → Mathlib `NumberField`; the costs → Part IV §2.8(b); an embedding into ℂ_2 → Mathlib `IsAlgClosed.lift`, `PadicComplex.isAlgClosed`, `PadicComplex.charZero`; the conclusion → 3.14(e).
- Downstream use: 2.9(e), Call(E), 4 clauses: crowd → 2.6 with Part I §5.12(c) and PLPartIV §5.11; Light → Part IV §3.9(e); activation → 2.6 with Part I §4.11; the bank hypothesis → as above. SimultaneousArithmeticRealization's design writes its host statement against 3.14(d) with exactly these objects. In Lean none of the three can be written at the pins, since every carrier but the number field and ℂ_2 is absent, so no test statement could be written.
- **Beyond the filed text.** 1.16, 2.9(e), 3.10(d), 3.14(e) and (f), the Checks and the Conventions' witnesses: each recomputed above and true.
- Filed text: 15 sections compared, with the Scope, status and notation paragraphs of board issue 41539; departures: none. The statements, statuses and constants of §§1–15 are carried; the fresh sector station's facts are cited where Part II's text has them (§1.18 for the filed "Part II §6(c)"); the ConvexAnalysisAndDuality addition of §7 and the BooleanCircuitsAndBitArithmetic citation of §10 are carried as comparisons beside routes that use Part II §3.11(a) and Mathlib; the remark of §8 that the guard has no record at core(0) is not carried, rightly, since wire_i is recorded at core(−e_i) and the radar allows e_i = 0.

## Not verifiable

- The three family suppliers have no accepted text: their sections were read in designs submitted on the board, which may change under review. The ids and clauses in the table are those of the designs as submitted.
- Nothing was built from the collection's library; "proved in the collection's Lean development" was checked as the presence of the named declarations with closed terms in the files read, not by compilation.
- The display of Proposition 8.43 (OAI26TSF line 10125) is flattened in the text extraction; I read it as the README and the filed text do, the difference of the standalone activation and L/a divided by N.

## Source issues

- none

## For the human reviewers

- Licence: both sources are in openai/math under Apache-2.0 with the copyright placeholder of the licence's appendix unfilled (the filed text of board issue 41539 says so); the manifest records them as author pages.
- Order of porting: Parts I, II and IV of this family exist only as designs submitted on the board (not in the merge order, not on main). This package cites 73 of their sections; see R01.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9a5d6a06cb60b535f3563d3390320df7d6cdec1b", "job": "REV-PKG-ActivationOfProjectedProductsPartV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
