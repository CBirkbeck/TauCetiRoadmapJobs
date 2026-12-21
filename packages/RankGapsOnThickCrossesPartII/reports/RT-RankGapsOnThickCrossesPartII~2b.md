<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41415#issuecomment-7927848713 -->
Red team round 2 pass b (claude) of d554529

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (with OAI26TCD: the two bullets on its Theorem 5.1 and Corollary 7.2 and three of the difference bullets; with OAI26lib: the docstrings of `Stage`, `Stage.Recovery`, `Stage.VacuumStructure` and `Stage.Charged`, and the prose of 14.2, 15.2 and 15.3 against the headers of UniformRankGap/Master.lean, JetCompression/Spec.lean and BoundedGerbeExponent/Exponent.lean), none shared in wording; largest share OAI26lib, 37 of 37 Locator lines; contents compared with OAI26lib's folders: independent (FrobeniusGraphDetection is split over Layers 10–12, ThickenedCross over Layers 9, 13 and 14, BoundedGerbeExponent over Layers 9 and 15; the order of the layers is forced by the needs of 9.1, 13.1, 14.1 and 15.3).

**Research link:** 14.3 and 15.3 are, in the library's form, the classes MasterGap and the bounded exponent behind Synthesis.exclusion of OpenAI's formal library (2026), which assembles them into its exclusion statement for surfaces, the route of the preprint on the Tate conjecture for divisors in positive characteristic (OpenAI, 2026); rests on the README's "Relation to the library's assembly" and on the OAI26lib files I opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, commit 25d68c0, unrefereed), whose DetectionLaw, MasterGap and BoundedExponent I opened this round. Field: mathematics (algebraic geometry, linear algebra). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second round. Every finding and small correction of the first round is repaired at
this head, and no repair introduced an error that I could find. The full pass was run again on all
37 sections, the three supplier additions and the Lean file; every value I recomputed agreed with
the text. Accepted; three small corrections and one format note, none blocking.

Source independence: 12 passages compared with 2 sources (with OAI26TCD: the two bullets on its
Theorem 5.1 and Corollary 7.2 and three of the difference bullets; with OAI26lib: the docstrings of
`Stage`, `Stage.Recovery`, `Stage.VacuumStructure` and `Stage.Charged`, and the prose of 14.2, 15.2
and 15.3 against the headers of UniformRankGap/Master.lean, JetCompression/Spec.lean and
BoundedGerbeExponent/Exponent.lean), none shared in wording; largest share OAI26lib, 37 of 37
Locator lines; contents compared with OAI26lib's folders: independent (FrobeniusGraphDetection is
split over Layers 10–12, ThickenedCross over Layers 9, 13 and 14, BoundedGerbeExponent over Layers 9
and 15; the order of the layers is forced by the needs of 9.1, 13.1, 14.1 and 15.3).

Research link: 14.3 and 15.3 are, in the library's form, the classes MasterGap and the bounded
exponent behind Synthesis.exclusion of OpenAI's formal library (2026), which assembles them into
its exclusion statement for surfaces, the route of the preprint on the Tate conjecture for divisors
in positive characteristic (OpenAI, 2026); rests on the README's "Relation to the library's
assembly" and on the OAI26lib files I opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26lib (github.com/openai/math, commit 25d68c0, unrefereed), whose DetectionLaw, MasterGap and BoundedExponent I opened this round. Field: mathematics (algebraic geometry, linear algebra). No cited author matches the pull request's author.

## The first round's remarks at this head

| remark of round 1 | state | witness at this head |
|---|---|---|
| pass b F01 (P1): citations of a Layer 0 of RankGapsOnThickCrosses that does not exist | repaired | Conventions: "'(EB)' names the facts on étale direct images along integral morphisms listed in its Convention (iii), which are theorems of SchemeAndStackFoundations §2.11, of the section of SchemeAndStackFoundations Layer 2 on étale direct images along integral morphisms …, and of EtaleCohomologyFoundations §F.0.4"; marked points cite "RankGapsOnThickCrosses §2.1"; 0.13 "belongs in AlgebraicModuliForArithmeticGeometry Layer 1, after its section on regularity for an ample line bundle"; 13.2, 14.2, 14.3, 15.1, 15.2 cite the SchemeAndStackFoundations sections by layer and title. No "§0." citation of RankGapsOnThickCrosses remains (searched). Each target was opened at the first part's head: its Convention (iii), §2.1, and its additions on regularity ((b) generation, (c) tensor rule), on Frobenius on thickenings ((b) cartesian square, (c) fibre), on étale direct images (*finite_pushforward_stalk*) and on divisor sequences state what is used |
| pass a F01 = pass b F02 (P2): the two manuscript results in the manuscript's sentences | repaired | the bullets now read "The setting is that of parts (i)–(iii) of its Theorem 3.11 (p. 21), except that P … may be any such power. The geometry and the bounds alone determine A ∈ ℤ_(>0) and real C, δ > 0 …" and "Keep the geometry and the bounds of its Theorem 3.11(i)–(iii), bound (log dim M_t)/t from above …". Against OAI26TCD lines 1315–1324 and 1991–1997 the longest shared run is the formula R^(2(q+1)) and the locator "Theorem 3.11(i)–(iii)"; every clause and constant of the source is present (A, C, δ independent of P; s/R → 0; d ≥ qAR; O(R^(2(q+1))); one row; the two rank fractions; C_*·t⁴; polynomial growth; η_t ≤ t^(−10)) |
| C01 of both passes (good pushes) | repaired | the Conventions bullet *Pushes* ends "The push law of 15.1 is this notion in coordinates"; no "good push" in the README |
| pass a C02 (layer form on three needs lines) | not changed, with a reason that holds | the numbers 0.32, 0.33 and 2.26 are not on main, and the section check refuses a number main lacks; the routes, Dependencies and contracts carry the numbers |
| pass a C03 (Layer 0 numbering) | repaired | "Layer 0 has the one section 0.13; the numbers 0.1–0.12 are not used in this roadmap" |
| C04 of both passes (conic flag) | repaired | Examples of Layers 14 and 15 cite "RankGapsOnThickCrosses Layer 1, Examples" |
| pass b C03 (locator of 12.1) | repaired | "Pair.lean (pair_twist) and Full.lean (full_twist)" |
| pass b C05 (Koszul step) | repaired | the route of 0.13(i) derives the surjectivity from the Koszul complex of (s_0, …, s_N); recomputed below |
| pass b N01 (three needs lines) | repaired | 9.5 lists 8.1 and 8.3, 14.2 lists RankGapsOnThickCrosses §2.5, 15.3 lists 15.8 |
| pass a N01 = pass b C02 (ids shared with other additions) | stands as a note | see N02 below |

## C01 — 14.2 does not say of which index "the trivial bundle" of a vacuum push is

A vacuum push is defined (14.2) as "a push of the trivial bundle twisted by H^(w_c + n³) along
U_(qA)", with no index for the trivial bundle; elsewhere the README names the index (8.4(vi), "the
trivial bundle of index I twisted by L"). Read with an arbitrary index, the (detect) and (gap)
clauses of the round gap would also speak of pushes of sums of copies, which the route of 14.3 does
not treat: it uses that vacuum pushes are shadows of pool(U, w_c + n³), and RankGapsOnThickCrosses
§6.3 defines pool shadows through the direct image of H^w itself. The library takes the index a
point (OAI26lib UniformRankGap/Master.lean, VacPush), and 15.6 does too ("of index [R]² × {∗}").
Write "the trivial bundle of index a point" in 14.2.

## C02 — The route of 14.1 checks twist-stability for two of the three twists of the stage

The stage s(T, w) of 13.1 has the twists μ_0 = π_w(x^T), μ_1 = π_w(α_Y^T) and μ_2 = 1. The
paragraph *The vacuum structure* of 14.1 says "x^T and α_Y^T are vertical and are expansions of
sections of H^T, so they carry M(V) ∩ inside(m₀) into M(V(T)) ∩ inside(m₀)", and does not treat
μ_2. For μ_2 twist-stability asks H_m(V) ⊆ H_m(V(T)), which is not a tautology. It holds by the
same sentence, since 1 is the expansion of the section z^T of H^T (8.4(iv) and (iii)). Add "and 1"
to that sentence (the same three twists serve the charged family).

## C03 — 13.2 lists the divisor sequences of SchemeAndStackFoundations among its needs, and no step of its route names them

The needs line of 13.2, the Dependencies of Layer 13 and the supplier contracts ("used in 13.2")
cite the section of SchemeAndStackFoundations Layer 2 on divisor sequences and Euler
characteristics along nilpotent ideals. The route of 13.2 cites 8.5, 9.3, 9.2, 13.1 and
RankGapsOnThickCrosses §6.3 and never that section, so a reader cannot tell which step rests on
it. If it is the description of the kernels K_r of restriction to D_(rA) in (i), say so there in a
clause; if no step uses it, take it off the three places.

## N01 — Four needs lines omit a section their statement uses

15.9 states its hypothesis with the round gap "(14.2)" and with 𝔉 of 15.6 and lists neither; 15.6
and 15.8 use the slots σ_(T,μ_b,w) and W-detection of 9.1 and do not list 9.1; 9.3(iii) uses e_n of
8.3 and lists 8.4 and 8.5 only. None creates a cycle (the section check has no finding).

## N02 — The ids 0.32, 0.33 and 2.26 of the three additions are also taken by other additions

The first part's own additions to SchemeAndStackFoundations take 0.32, 0.33 and 2.26, and so do
additions of two further open roadmaps (a 0.32; a 2.26 on the ℓ-adic Kummer sequence). The second
to merge renumbers its addition and its citations. The README writes none of the first part's
additions by number, so the renumbering cannot carry a citation of the first part with it.

## Supplier citations of the sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | RankGapsOnThickCrosses Conventions (i)–(iv), §§1.2, 1.3, 1.4, 2.1, 2.2, 2.5, 6.3 | yes, at its open head | yes | tilt: φ_x and φ, T^*x = x^r through φ_x; Frobenius tilts with canonical isomorphisms; C⁰ over geometric points with algebraically closed fields; nh^i with value 0 at rank 0 |
| 0.13 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle) | yes, the first part's addition there | yes | L-regular at b means H^i(M ⊗ L^n) = 0 for i > 0, n ≥ b; (b) generation for coherent M; (c) tensor rule, first factor finite locally free |
| 0.13, 8.5, 9.3 | SchemeAndStackFoundations §2.6 | yes, on main | yes | vanishing on affines, finiteness and vanishing above the dimension |
| 8.1 | RankGapsOnThickCrosses §1.1 | yes | yes | flags, marks, axes |
| 8.2 | SchemeAndStackFoundations Layer 0 (monomial bases over R-th powers) | the package's addition 0.32 | yes | clauses (ii) and (iii) |
| 8.3 | RankGapsOnThickCrosses §§1.2, 1.3, 2.1 | yes | yes | 2d distinct k-rational marks; (π, [y : w]) finite flat of rank d; T^*y = y^r, T^*w = w^r, tilts fix the marks |
| 8.4 | RankGapsOnThickCrosses §2.3 | yes | yes | sections, morphisms, products |
| 8.5 | SchemeAndStackFoundations Layer 2 (the two-lattice sequence) | the package's addition 2.26 | yes | hypotheses met on D_n with f_s = a_b |
| 9.1 | RankTestsAndBlockApproximation §8.1; RankGapsOnThickCrosses §2.9 | yes | yes | slot = (H, V, H⁺); warps, scale, weight (pair 2, full 2q) |
| 9.3 | RankGapsOnThickCrosses §§2.3, 2.6, 6.3, 7.1 | yes | yes | twisting turns bound b into b + \|t\|; bounded by C; graph bundle |
| 9.5 | RankTestsAndBlockApproximation §8.2; RankGapsOnThickCrosses §6.4 | yes | yes | word as Kronecker product; correctable at t: a morphism to the trivial bundle twisted by H^t invertible at the marks |
| 10.1 | RankTestsAndBlockApproximation §8.1 | yes | yes | detector tests, output, rank, score with value 0 at empty ι |
| 11.2, 12.4 | RankTestsAndBlockApproximation §8.1 | yes | yes | terms and coefficients of a test |
| 13.1, 13.2 | RankGapsOnThickCrosses §§1.3, 6.3 | yes | yes | q ≥ 2 a power of char k; evaluation-good, first clause for m ≤ 4 and A ≤ n ≤ qA |
| 13.2 | SchemeAndStackFoundations Layer 2 (divisor sequences) | yes, the first part's addition | states the sequences | the use is not located (C03) |
| 14.1 | RankGapsOnThickCrosses §§2.9, 6.3, 7.1 | yes | yes | vacuum base (bounded, ρ ≤ nh⁰, bijective restrictions); charged data; ahead (slot and graph clauses) |
| 14.2 | RankGapsOnThickCrosses §§1.3, 2.5, 2.8, 6.4; SchemeAndStackFoundations Layer 0 (Frobenius on thickenings) | yes | yes | T_n finite flat of rank r²; f_*[E]; levels, badness, (i) calm; (b) F^(−1)(V(x^m)) = V(x^(m p^e)) |
| 14.3 | RankGapsOnThickCrosses §§2.8, 2.9, 3.1, 3.3, 4.1, 4.2, 5.2, 6.2, 6.3, 6.4, 7.2 | yes | yes | 3.1(vi) readiness; 3.3(ii)–(v); 4.2 bound n³ − c over a perfect field; 5.2 barrier; 6.2(iii) supply with u, m, b, ρ; 7.2(iv)–(vi) |
| 14.3, 15.1 | SchemeAndStackFoundations §2.11 and Layer 2 (étale direct images along integral morphisms); EtaleCohomologyFoundations §F.0.4 | yes (main; the first part's addition; main) | yes | *finite_pushforward_stalk* is the stalk clause |
| 15.1 | RankGapsOnThickCrosses §§2.1, 2.2, 2.3, 2.5; SchemeAndStackFoundations Layer 0 (frames of finite locally free direct images) | yes; the package's addition 0.33 | yes | f_*A through a bijection C⁰(Y)^J → C⁰(X)^I |
| 15.2 | RankTestsAndBlockApproximation §§1.1, 1.3; SchemeAndStackFoundations §0.29 and Layer 0 (Frobenius on thickenings); RankGapsOnThickCrosses §§1.2, 2.3, 2.8 | yes | yes | repertoire and its size; approximable with error e; rank p^n of the relative Frobenius; fibre formula (c) |
| 15.3 | RankTestsAndBlockApproximation §§4.1, 6.2, 8.7; PlanarPricesInPositiveCharacteristic §6.4 | yes, at their open heads | yes | 8.7(b) under the recipe exclusion over an algebraic closure; 6.2(a) for k infinite with Euc(k); 6.4(c) over every field |
| 15.6–15.9 | RankTestsAndBlockApproximation §§1.7, 8.2 | yes | yes | vault, good at n, corrected, gap, working detector (0 < \|d\| < 2^n, rows of sum sign(i)·d); light at (K₀, n) with one repertoire and one σ |
| 8.5 | RankGapsOnThickCrosses §§1.2, 2.3 | yes | yes | 1.2: (π, [y : w]) finite flat of rank d and d distinct marks on each axis, so the fibres over 0 and ∞ are the marks; 2.3(i): V(E) a vector bundle of rank #I with a frame at each geometric point |
| 14.2 | RankTestsAndBlockApproximation §8.1 | yes | yes | detector test over a finite-dimensional algebra, slots, score with value 0 at empty ι |
| 15.3 | RankGapsOnThickCrosses §2.8 | yes | yes | level (N, g, c), bad at x; (i) g restricted to D_m is 1 for every m |
| 15.4 | RankGapsOnThickCrosses §1.3 | yes | yes | the cartesian square of T_n over T; T_n finite flat of rank r² |
| 15.7 | RankGapsOnThickCrosses §2.3 | yes | yes | isomorphism of twisted bundles: an invertible F with d₁(F)·A = B·d₀(F), met by B = d₁(A)·E·d₀(A)^(−1) |
| 15.7 | RankTestsAndBlockApproximation §8.2 | yes | yes | reads letters affinely: G(z) = u·1 + Σ_a v(a)·L(z, a) |
| 15.8 | RankTestsAndBlockApproximation §§1.7, 8.2 | yes | yes | light at (K₀, n); vault, good at n, corrected, gap, working detector at (δ, K₀, n, sign) with 0 < \|d\| < 2^n |
| 15.9 | RankGapsOnThickCrosses §2.8 | yes | yes | (i): classes of a weight are calm |
| 15.9 | RankTestsAndBlockApproximation §1.7 | yes | yes | light at (K₀, n): one repertoire of size ≤ n^(K₀) and one σ, error n^(−30) |

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, constant of a tilt | composite; Q²; absolute Frobenius over 𝔽₄ | (T∘S)^*x = S^*(c_T)·c_S^r·x^(rs); c_(Q²) = c_Q^(1+q); c_T² ≠ c_T for a generator | holds | none |
| 0.13(i), Koszul surjectivity | term j of the complex twisted by F ⊗ L^(t+d) | F ⊗ L^(t−(j−1)d); needs H^i(F ⊗ L^(t−id)) = 0 for 1 ≤ i ≤ N, so t ≥ b + Nd | holds | none |
| 0.13 Check | elliptic curve, L = O(P), n = 1, 2, 3 | H¹(O(nP)) = 0 for n ≥ 1; kernel O(−2P); H¹(O((n−2)P)) ≠ 0 at n = 2, 0 at n = 3 | holds for the supplier's definition (no shift by the dimension) | none |
| 0.13 Example | ℙ¹, a = 0, 1 | form of degree 2a in the ideal of the monomials of degree a; O → O → O | holds | none |
| 8.1 Checks | ℬ_(2,3)({∗}); π_1; β_3, β_2 in characteristic 3 | basis 1, t, t², x/t, x, xt (6 = 2·3); π_1(t^(−1))π_1(t) = 0 ≠ 1; 1 − t³ = (1 − t)³, 1 − t² ≠ (1 − t)² | holds | none |
| 8.2(ii), (iii) | R = 2, p = (1, 1); general monomial | x^a t^b ↦ order R(a+b) + p₁ + p₂; ≥ Rm iff a + b ≥ m − c(p); band order Rh + e(p), e(p) ∈ [0, R) | holds; n = 0 gives 0 = 0 | none |
| 8.3(iv), Inf_T(α_b) = α_b^r | marks of the other side | 1 − t^r against (1 − t)^r: equal exactly when r is a power of char k, which a tilt on a panel forces (the first part, §1.3 Checks) | holds | none |
| 8.3 Check, over k | absolute Frobenius, λ ∉ 𝔽_p | λ^p ≠ λ while Inf_(p,1) fixes constants | holds | none |
| 8.5, hypotheses of the two-lattice sequence | D_n, S the marks, f_s = a_b | Ô = k[[t]][x]/(x^n); t a nonzerodivisor with zero locus the closed point; U the locus yw ≠ 0 of an ample section | met | none |
| 9.3(ii), detection | orders at the two sides | side Y: −b − 1 + N = K + C; side W: w − b − 1 − N ≥ K + C iff w ≥ 2(b + 1 + K + C) | holds | none |
| 9.3 Checks | D_1, L_H, (0, 1); D_2, x; D_1, L_(H²), yw; n = w = 1, m = 2 | tip of α_W is 1 at Y, 0 at W; π_1(x) = 0; π_1(t(1 − t)) = 0; t^(−1) ∈ inside(2) has tip π_1(t) = 0 and is not vertical; K ≥ 1 and C ≥ 0 | hold | none |
| 9.3(i), splitting | A = e(A′)/(α_Yα_W)^μ | A·B = 1; vertical order ≥ −μ; E(T) bounded by c + T | holds | none |
| 9.4(a)–(e) | 8.2 at m = b and m = −b | inside(Rb) ⇔ inside(μ_b); tip to tip; 4·2 = 8 against 8·#α = 4 | holds | none |
| 9.5(b) and its Check | g ≥ w; kernel of truncation; Y marks only | kernel inside π_w(α_Y^g)·𝔖_a(L); allowances h·g·2d and h·g·d; 8w and 4w | holds | none |
| 10.1–10.5 Checks | k[ε]/(ε²), q = 2; σ = ∅; v = 0 | 𝔞² = 0; Γ = k of codimension 1; no words on Pos ∖ {i}; x_i = 1 refutes Recovery; span at n = 1, 2; #σ ≤ #ι·dim C/𝔞 | hold | none |
| Recovery in the stage of 10.1, H = V = H⁺ = k, v = 1 | pair test at i = 1, 2 | x_0 − x_i ∈ Π = k, so the ε-coefficients agree and one c serves | Recovery holds there; the detection law is not vacuous beyond the toy | none |
| 11.1 Checks | q = 3 over 𝔽₃; q = 4 over 𝔽₂; weights 1, 2 | ν_0 w = w + v, u_0^(−1) w = w + 2v; λ_0² = 0 so u_0² = 1; bags ∅, {z₁}, {z₁, z₁}, {z₂} with rooms 3, 2, 1, 1 | hold | none |
| 11.2, 12.1, 12.2, 12.3, 12.4 on the toy | C = k, q = 2, one twist, no symbol | 6 cross, 2 pair, 1 full check; raw = 10; padding 2 and 1; answers 1; ranks 11 and 10; 𝔱 = 0; gap 1 = ρ³ | all with equality | none |
| 12.1(ii), τ | ν_0τ, ν_iτ; pair and full readings | ∏_(i≠0) u_i; u_0^(−1)∏_(l≠0,i) u_l; (1 + Λ)^q = 1 | holds | none |
| 12.1 Check on (i) | k², F_1 = k(1, 1) | (P + F_1) ∩ (Q + F_1) = k² against F_1 | hypothesis needed | none |
| 12.3 Check | k[ε]/(ε²), H = k | 2 letters of price ≥ 1, 1 of price ≥ 2 | holds | none |
| 13.1 Check; 13.2 Check | Inf_Q(e^A); K₀ = 3 | c_Q^A·e^(qA) = 0; ⌊5/2⌋ − 3 = −1, ⌊6/2⌋ − 3 = 0 | hold | none |
| 14.1 parameters; domination | w ≥ max(2(b+1+K+C), 2q(b+1) + qA) | fits and merged margins of weight ≤ 2q fit; dim H = χ + dim ℬ^ι − dim V | holds; μ_2 = 1 not treated (C02) | C02 |
| 14.3, the scale | n ≥ q | a power of q in [n^40, n^41]; n³ ≤ q^s once n^37 ≥ q^m | holds | none |
| 15.2 | k = K(s) of characteristic 2; h ≤ l | ρ_1 = 4·2 = 8; h(h + 1)/2 vanishing positions | holds | none |
| 15.6 Check; 15.10 | n = 6, d = m = 3, w = 6; general | (6n² + n³)·2n ≤ n⁵ for n ≥ 5; 432 ≤ 1296; d(Rm + 6) ≤ n^43; 3n^50 ≤ n^52 | hold | none |
| 15.7 | h = w = 1, a = b′ = 0; orders | ω = t^(−1), π_1 = 0; difference of vertical order ≥ l − h ≥ w | holds | none |
| 15.8, vault against RankTestsAndBlockApproximation §8.2 | each clause of "good", "corrected", "gap" | chart(act(c)x) = c·chart(x) by 9.4(a); vac.H = 𝔰(𝔖⁺_(w_c)); S keeps vertical order ≥ Rb; ι = [R]² × M^J | matches | none |
| 15.9 against lightness | compression at (RqA, n^50, n^30) | size ≤ (RqA + n^50 + n^30)^c ≤ n^K; error n^(−30); one σ and one repertoire for all z | matches | none |
| addition 2.26 Checks | ℙ¹ with one and two points; O(−2·∞); the double line; doubled origin | h⁰, h¹ = 1, 0; h¹ = 1; χ = 1; H² ≠ 0 where no f_s exists | hold | none |
| addition 0.32 Checks | A[x]/(x⁴), A[x]/(x⁵); k = 𝔽_p(s) | ranks 2; 5 not divisible by 3; rank p² | hold | none |
| addition 0.33 Checks | k[t][u]/(u²), M = O² | frame e_1, ue_1, e_2, ue_2 of rank 4 | holds | none |

## Suggested.lean

Declarations read: 27 (the 26 definitions, structures and instances and `detection_law`), each
against its README statement and against the elaborated types the worker recorded; I ran no Lean.

| declaration | README | compared values | result |
|---|---|---|---|
| `Pos`, `Slot`, `Tag`, `Slot.space`, `DetectorTest`, `DetectorTest.output`, `DetectorTest.score` | RankTestsAndBlockApproximation §8.1, restated | identical, binder for binder, to that roadmap's own Lean file; no shared fully qualified name (other namespace) | agree |
| `Stage` | 10.1 | q ≥ 2; q = p^e with p prime and `CharP k p`; 𝔞^q = ⊥; F an algebra endomorphism killing 𝔞; 0 < wt < q; ζ z ∈ 𝔞^(wt z) | agrees; the toy and the stage of the 10.1 Check are instances |
| `Stage.fil`, `Stage.IsTwistStable` | 10.1 | (𝔞^n)^ι; μ_t·H ⊆ H⁺ and μ_t·V ⊆ V | agree |
| `pair`, `pairSpan`, `Stage.frobAt`, `Stage.graph`, `Stage.graphSpan` | 10.2 | spans from H⁺ plus spans from V; F at 0 only | agree |
| `sign`, `Off`, `dropAt`, `Stage.Recovery` | 10.3 | b[i ↦ a]∖0 and b[0 ↦ a]∖i in the pair test; y^(i,β); c : Symbol → words → k | agrees |
| `Stage.VacuumStructure`, `.density`, `Stage.Charged` | 10.4 | four clauses for 1 ≤ n ≤ q; #σ/#ι; one position i₀ for all n | agree |
| `Stage.branchDim`, `pairDefect`, `Stage.graphDefect`, `Stage.Dominates` | 10.5 | image in the quotient by 𝔞^(n); pd(S₀, S₀) ≤ pd(S 0, S i) for i ≠ 0 | agree |
| `detection_law` | 12.4 | ∃ T before ι₀, ι, S₀, V, S; `[FiniteDimensional k C]`, `[Nonempty ι₀]`, `[Nonempty ι]` present in the elaborated type; 0 < density | agrees; true on the toy with equality 10 + 1 = 11 |

Headlines: the principal law (8.5), the detection law (12.4), the score gap (14.3) and bounded
exponent (15.3), with the expansion law, the geometric gap law and the push law. Only 12.4 is
statable at the pins; the module docstring names each of the others with the carrier it lacks. No
padding: the file holds the definitions `detection_law` needs and that theorem. No `lemma`, no
`set_option`, no sorry'd data.

## Dependency and section checks

    depcheck: 70 roadmaps, 258 edges, 0 problem(s)
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line. RankGapsOnThickCrosses, RankTestsAndBlockApproximation and
PlanarPricesInPositiveCharacteristic are earlier in the merge order and were read at the heads of
the open pull requests that add them.

## Filed text

| filed section (board issue 40651) | where in the roadmap | status |
|---|---|---|
| Scope, statuses, Owned elsewhere, Conventions | Summary, Conventions, Scope and ownership | reworded; (EB) is again "of its Conventions (iii)"; expansions over separably closed k with the filed algebraically closed case kept beside it |
| §8(a)–(e) | 8.1–8.5 | (a), (b), (d), (e) reworded; (c) corrected: FT1 (the constant of a tilt; the filed form is the "In particular" clause) |
| §8 Needs (two-lattice sequence, monomial bases) | additions 2.26 and 0.32 to SchemeAndStackFoundations | cited: the additions; the filed home "§3.3" and "§0.29" follow the text to the layers the additions are in |
| §9(a)–(c) | 9.1–9.3 | reworded |
| §10(a)–(f) | 10.1–10.5, 12.4 | same |
| §11 | 11.1, 11.2 | same |
| §12(i)–(iv) | 12.1–12.4 | same |
| §13(a), (b) | 13.1, 13.2 | reworded |
| §14(a)–(c) | 14.1–14.3 | reworded |
| §15(a) | 15.1 | corrected: FT4 |
| §15(b), (c) definition | 15.2, 15.3 | corrected: FT2 |
| §15(c) statement | 15.3(i), (ii) | (i) is the filed statement with the planar input named as the recipe exclusion; (ii) is added beside it, through PlanarPricesInPositiveCharacteristic §6.4(c); the filed "RT §11(b)" follows that text to RankTestsAndBlockApproximation §8.7(b) |
| §15(d) steps 1–10 | 9.4, 9.5, 15.4–15.10 | reworded, with the constant c_U |
| §15 Needs (frames) | addition 0.33 | cited: the addition |
| §16(a) | Scope, *Comparison with the manuscript* | reworded (round 1) |
| §16(b) items 1–16 | the sixteen difference bullets | reworded |
| §16(c) | Scope, *Relation to the library's assembly* | reworded |

## Beyond the filed text

0.13 with its route; the separably closed generality of Layers 8, 9, 13 and 14.1; the constant of a
tilt; the Frobenius rank ρ_e for [k : k^p] finite; 15.1(iii); 15.3(ii); the Checks; the Lean file.

## Doubts about the filed text

None.

## Verified sound

- 27 declarations read; 37 sections and 3 additions read in full; 14 locators of OAI26TCD checked
  at their printed pages (Theorems 3.11 and 5.1, Corollary 7.2, Definitions 2.3, 3.6, 5.2, 6.1, 6.2
  and 7.1, Lemmas 4.3 and 4.4, Corollary 6.7, Section 7.3, display (5.1)); 5 OAI26lib files opened
  (FrobeniusGraphDetection/Spec.lean, UniformRankGap/Master.lean, JetCompression/Spec.lean,
  BoundedGerbeExponent/Exponent.lean and Press.lean), whose declarations Stage, Recovery, Vacuum,
  Charged, Better, UniformGap, DetectionLaw, RowGap, RoundGap, MasterGap, HitsCarrier, Compressed,
  BoundedExponent and Room agree with 10.1–10.5, 12.4, 14.2, 14.3, 15.2, 15.3 and 15.9 up to the
  differences the README states (calmness, ρ_e, the dropped hypothesis g|_(D_m) = 1).
- 93 Check bullets and 12 Examples of the README and 16 Checks of the additions read; every one
  that asserts a computable value was recomputed (the table above gives the values); none false,
  none vacuous.
- 23 rows of supplier citations checked at main or at the open heads; all exist and state what is
  used, with the one unclear use of C03.
- 10 Mathlib and 10 Tau Ceti declarations named in the README and the additions found at the pins
  (among them `Module.free_of_flat_of_isLocalRing`,
  `Finset.all_card_le_biUnion_card_iff_exists_injective`, `Basis.piTensorProduct`,
  `MvPowerSeries.order_expand`, `Algebra.IsUnramifiedAt.map_eq`,
  `TauCeti.IsStrictlyHenselianLocalRing`, `LaurentSeries.expand`,
  `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`,
  `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension`).
- Ownership: the two-lattice sequence, the monomial bases and the frames were searched by object in
  the roadmaps on main and in the open roadmap pull requests; no other owner. The first part's
  addition on fibres and ranks of direct images states the rank r·m and the projection formula; the
  frame form of 0.33 (the products b_d·e_i, identity on coordinates) is not there.
- The additions take the next free ids on main (Layer 0 ends at 0.31, Layer 2 at 2.25), in the
  form of the last units there (a `###` heading, a needs line, Checks), with no source line and no
  record line; each derives its statement from the sections its needs line cites.
- No machine path, pull-request number or process narrative in the README, the Lean file or the
  additions.
- Filed text: 9 sections compared (§§8–16, with the opening paragraphs); departures: none.

## Not verifiable

- The proofs behind the routes marked "outlined" (9.3(iv), 12.2, 13.2(ii), 14.3): the OAI26lib
  modules that carry them were not built, and I did not read their proofs.
- The 35 Locator lines whose OAI26lib files I did not open this round; the first round reports
  their declaration names as present.
- That `Suggested.lean` elaborates: I ran no Lean; the repair report records one `sorry` warning
  and exit 0 for the unchanged file.

## Source issues

- none

## For the human reviewers

- The definitions of `Suggested.lean` agree in names (`Stage`, `Recovery`, `Charged`, `branchDim`,
  `pairDefect`, `graphDefect`), binders and statements with openai/math,
  FrobeniusGraphDetection/Spec.lean and Test.lean; the manifest records that repository as
  Apache-2.0.
- OAI26lib and OAI26TCD are recorded with licence class "author-page" at a raw file host of the
  publisher's repository; neither is refereed.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d554529b008323eea4c3a744014fa59e72d56a1e", "job": "RT-RankGapsOnThickCrossesPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
