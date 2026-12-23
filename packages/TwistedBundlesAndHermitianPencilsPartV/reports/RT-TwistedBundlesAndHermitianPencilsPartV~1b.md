<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43695#issuecomment-7989177557 -->
Red team round 1 pass b (claude) of 372cf45

Verdict: accepted

**Source independence:** 31 passages compared with 2 sources (11 lines of the comparison with the manuscript against OAI26TCD §12, pp. 56–61; 20 statements against the declarations of OAI26lib), none shared; largest share OAI26lib, 26 of 36 locators; contents compared with OAI26lib (its folder HermitianEndpoint and the files of BoundedGerbeExponent) and with the fourteen sections of OAI26TCD: independent. One library file holds several sections here (Root.lean holds 1.2 and 6.1–6.3, Compare.lean 7.1–8.4, Proof.lean 9.2 and 11.1), and the order 1.1 → 1.2 → 6 → 7 → 8 → 9 → 10 → 11 → 12 is forced by the needs lines (8.4 needs 6.3, 7.2, 8.2, 8.3; 11.1 needs 7.3, 8.4, 9.2, 10.2, 10.3).

**Research link:** the roadmap proves the three endpoint statements and the exclusion statement on the formal route of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic*, to the Tate conjecture for divisors on surfaces over finite fields and to the Birch and Swinnerton-Dyer formula over global function fields; README Summary and OAI26TCD §§12–13.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics and importance tests: the five headlines are declarations of openai/math at commit 25d68c0, read as text. Field: algebraic geometry in characteristic p. Personal mathematics: the pull request's author matches no source author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2). Four small corrections and two format notes, none blocking. Every
statement of the README was instantiated on its boundary cases, every supplier citation was opened at
the cited roadmap's current text, the six supplier units were recomputed, and the statements were set
beside the formal library's declarations at the cited files. All of them agree.

Source independence: 31 passages compared with 2 sources (11 lines of the comparison with the manuscript against OAI26TCD §12, pp. 56–61; 20 statements against the declarations of OAI26lib), none shared; largest share OAI26lib, 26 of 36 locators; contents compared with OAI26lib (its folder HermitianEndpoint and the files of BoundedGerbeExponent) and with the fourteen sections of OAI26TCD: independent. One library file holds several sections here (Root.lean holds 1.2 and 6.1–6.3, Compare.lean 7.1–8.4, Proof.lean 9.2 and 11.1), and the order 1.1 → 1.2 → 6 → 7 → 8 → 9 → 10 → 11 → 12 is forced by the needs lines (8.4 needs 6.3, 7.2, 8.2, 8.3; 11.1 needs 7.3, 8.4, 9.2, 10.2, 10.3).

Research link: the roadmap proves the three endpoint statements and the exclusion statement on the formal route of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic*, to the Tate conjecture for divisors on surfaces over finite fields and to the Birch and Swinnerton-Dyer formula over global function fields; README Summary and OAI26TCD §§12–13.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics and importance tests: the five headlines are declarations of openai/math at commit 25d68c0, read as text. Field: algebraic geometry in characteristic p. Personal mathematics: the pull request's author matches no source author.

## C01 — The Čech comparison in the unit "General position and covers by unit loci" (SchemeAndStackFoundations §2.26) asks for a separated scheme, and the cover it is stated for needs none

The second statement of the unit ends "When `Z` is separated, the Čech complex of this cover computes
the cohomology of every quasi-coherent module". A reader takes separatedness to be needed, and an
implementer carries a hypothesis no user has to check. The cover consists of the non-vanishing loci
`Z_(s_i)` of sections of one line bundle `A^n`, each affine. On `Z_(s_i)` the section `s_i` trivialises
`A^n`, so `Z_(s_i) ∩ Z_(s_j)` is the basic open of the function `s_j/s_i` on an affine scheme, hence
affine, and so is every finite intersection. The pinned comparison the unit cites,
`AlgebraicGeometry.Scheme.Modules.homologyCechComplexIsoCohomology` (Tau Ceti,
`AlgebraicGeometry/Cohomology/Cech/Basic.lean`), asks exactly for a cover whose nonempty finite
intersections are affine, with no separation hypothesis. The smallest change: drop "When `Z` is
separated," and say in the route that the finite intersections are the affine loci
`Z_(s_(i_0) ⋯ s_(i_p))`. The same remark applies to the parenthesis "when `Z′` is separated" in the
unit on deformation with fixed determinant (§4.26), where the cover is already assumed to have affine
intersections.

## C02 — The first example of Layer 3 states the morphism of 10.1 in the opposite direction

The example (README line 1073) says that the dual of the kernel bundle, twisted by O(−1), "is a bundle
of degree 0 bijective at given points onto an iterated extension of r copies of O(y) ⊗ O(−1) = O",
which reads as a morphism from the bundle to the extension. In 10.1 the morphism goes the other way:
syz(A) → syz(A/A(−ry)) is bijective at the points, and dualising gives a morphism from the iterated
extension of copies of O(y) to the dual of syz(A); this is what "tracks r copies of O(y)" means in
Conventions (ii) ("some iterated extension of n copies of M hits N"). On ℙ¹ both sides are O^⊕r, so
nothing false follows, but the example is the reader's first test of the direction of tracking. The
smallest change: "is a bundle of degree 0 that receives, from an iterated extension of r copies of
O(y) ⊗ O(−1) = O, a morphism bijective at the given points".

## C03 — The first Check of 0.1 calls the case f^*L ≅ K^q "excluded", and 0.1 covers it

The Check (README line 221) ends "that is the case excluded here". 0.1 assumes no relation between f^*L
and K, so it includes the case f^*L ≅ K^q; what differs is that the constant of the pull-back rule,
q(b + C₀), has C₀ independent of f, while the C of 0.1 depends on f (the Check's own computation:
O(−p^e) on ℙ¹ is regular at C exactly when C ≥ p^e − 1, and p^e − 1 = q(0 + C₀) − 1 with q = p^e,
C₀ = 1). The smallest change: "that case has a constant uniform in f, which 0.1 does not claim".

## C04 — The six ids this package gives its units in SchemeAndStackFoundations are also taken by other additions

§§0.32, 2.26, 2.27 and 4.26 are the ids other board packages and open pull requests give their own
additions to the same layers (for instance the open head of RankGapsOnThickCrosses adds §0.32 on
direct images and §§2.26–2.27 on étale direct images and Godement cochains, sections this README
cites by layer and title). The second to merge renumbers its addition and its citations. Nothing
changes in this package: its citations of those four ids each mean its own unit, and the sections of
the other adders are cited here by layer and title only (checked on every occurrence).

## N01 — The Locator lines of 12.1 and 12.2 name private declarations without saying so

`br_kill` and `bound_of_exponent` are private lemmas of BoundedGerbeExponent/Arithmetic.lean (OAI26lib,
Arithmetic.lean lines 43 and 57), reached through `exclusion_of_boundedExponent`. The Locator lines of
3.1 and 4.1 already say this of `laws`; the same words would serve here.

## N02 — The needs lines cite TwistedBundlesAndHermitianPencilsPartIV and RankTestsAndBlockApproximationPartII without the section sign

The previous repair recorded why (both suppliers exist only as accepted texts on the board, and the
signed form is refused until they are in the tree) and that the port rewrites them. The reason holds
at this head: neither roadmap is on main or in an open pull request. Not raised again; the port owes
the signed form (`TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1` and the like).

## Verified sound

Counts: 0 Lean declarations (the file declares nothing; its module docstring was read whole and set
beside the README's five headlines); 26 README sections (0.1; 1.1, 1.2, 3.1, 4.1; 6.1–6.3, 7.1–7.3,
8.1–8.4; 9.1, 9.2, 10.1–10.3, 11.1, 11.2; 12.1–12.4) and 8 Conventions read; 6 supplier units read and
recomputed; 10 locators into OAI26TCD and 26 Locator lines into OAI26lib verified (the files not opened are
listed under Not verifiable); 69 Checks and worked examples read (48 Checks and 7 examples of the
README, 14 Checks of the units), each one with a computable value recomputed; 96 supplier citations
checked (table below).

**Headlines and the acceptance test.** The headlines are good pushes (3.1), vanishing on dilated
families (4.1), availability (11.1), compression (11.2(b)) and the exclusion statement from bounded
exponent (12.3–12.4). Each is stated on panels, paths, dilated families, Gerb(X), twisted bundles or
boards, none of which has a carrier in the pinned Mathlib or Tau Ceti (searched for flags, panels,
Godement cochains and twisted bundles). The module docstring names each headline with the carriers it
lacks, and states nothing in its place. No statable headline is absent, nothing is padding, and there
is no `set_option`, `sorry`, `lemma` or sorry'd data. The file has no named declaration, so there was
nothing for a `#check` comparison.

**The formal library.** The statements of 0.1, 1.2, 3.1, 4.1, 6.1–6.3, 7.1–7.3, 8.1–8.4, 9.1, 9.2,
10.1–10.3, 11.1 and 12.1–12.4 were set beside `regular_pull_fixed`, `regular_twist_pull`, `Return`,
`return_exists`, `Return.extend`, `PushLaws`, `PushGood`, `DilateLaws`, `DilateVanish`, `tl_iso_coprime`,
`neutral_root`, `neutral_frob`, `Return.lift_root`, `Matches`, `Return.match_line`, `lattice_round`,
`Small`, `curvature_pow`, `rounded`, `Cost.Le`, `Cost.box`, `budget`, `compare_jet`, `compare_samples`,
`stabilizers`, `shifted`, `exists_sampler`, `Cloud`, `cloud_line`, `sampler`, `tame`, `scale`,
`Admissible`, `Samples`, `Abundant`, `Available`, `br_kill`, `bound_of_exponent`,
`exclusion_of_boundedExponent`, `boundedExponent` and `exclusion`, and beside the closed terms of
Assembly/TateSurface.lean. Quantifier order, hypotheses (perfect, algebraically closed, smoothness of
the total space, of X and of D) and constants (allowance 3, rank r·p^(2q), multiplicity #I·p^(3q),
A = (t + p)·max(β, N + 2), D₁ = c + |t|, rank 3p^a) agree. Where the README is more general than the
library (3.1 and 4.1 over perfect fields, 8.3 over infinite fields, 12.1 over every field) the
library's form stands beside it, as the filed text asks. The compression term takes five arguments
(extraction, good pushes, vanishing, availability and the term for the common rank), as 11.2 says; the
exclusion term takes seven, as 12.4 says.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions (i), Check | ℙ¹, p = 2; 𝔸¹ | F_1^*O(1) = O(2); F_1^(−1)V(x) = V(x^p) | true | none |
| Conventions (ii), Check | ℙ¹, points (0:1), (1:0) | x + y takes the value 1 at both; x is 0 at (0:1); Hom(O(1), O) = H⁰(O(−1)) = 0 | true | none |
| 0.1(a), Check | ℙ¹, f_e Frobenius, M = O(−1), b = 0; f = id | O(−1 + n) acyclic for n ≥ 0; O(−p^e + C) acyclic iff C ≥ p^e − 1; identity: C = b | true; wording of the last clause, C03 | C03 |
| 0.1(a), route | length ℓ > cd(Y) | H^i(f^*M ⊗ K^n) ← H^(i+s)(f^*F_s ⊗ K^n) = 0 for n ≥ max b_c, and H^(i+ℓ) of the kernel vanishes | true | none |
| 0.1(b) | N regular at d, f^*A regular at C | tensor rule: d + C + t₀ = d + C′ | true | none |
| 1.1(ii) | product path, j ≤ p^a; j = p^a + 1; a = 0 | F_a(fτ^i) = f^(p^a)τ^(ip^a) = 0 for i ≥ 1; τ^(p^a) ≠ 0 in k[τ]/(τ^(p^a+1)); a = 0 forces j = 1, ρ = id | true | none |
| 1.2(iii)–(v) | j = m = 1, a = 0; m = 0; j = 1, a = 0, m = 2 | (id, id); empty div; x ≠ 0 on D_2, no factorisation; (v): F_a∘F_q = F_(q+a) through the two cartesian squares | true | none |
| 3.1 (good), χ | p = 2, q = 3, r = 1, d = 2, χ(E) = 5 | Σ_(i<8)(5 − 2i) = 40 − 56 = −16 ≤ 384 = 3·1·64·2 | true | none |
| 3.1 (good), twists | n ≥ 3, i ≤ p^q − 1 | np^q − i ≥ 3p^q − (p^q − 1) = 2p^q + 1 | true | none |
| 3.1 (good), rank | p^q layers of rank r·p^q; k = 𝔽₂(s) | r·p^(2q); fibre of F_(1*)O of dimension 2·[k : k²] = 4 | true; perfectness used | none |
| 3.1 (good), x-flatness | a + b = m | ker of x^b on the push = ker of x^(bp^q) on M = x^(ap^q)M = image of x^a | true | none |
| 4.1 (positive) | layer a < mp^q, s > m, deg A ≥ 1, deg Δ ≥ 0 | sp^q − a > (s − m)p^q ≥ p^q; a·deg Δ + p^q·deg A ≥ p^q | true | none |
| 4.1 (negative) | deg Δ = 0, m = 1, A = O; general | section 1 survives, so strictness is needed; (mp^q − 1)deg Δ + p^q deg A ≤ p^q(m deg Δ + deg A) ≤ −p^q | true | none |
| 4.1 (regular) | s a nonzerodivisor of O_C | acts through s^(p^q) on a module flat over C | true, without perfectness | none |
| 6.1(a) | ℤ/4, r = 2, n = 4; n = 0, r = 1; r = 0, n = 1 | 2·2 = 0 = 2·0 and 2 ≠ 0; Bézout 1·1 + 0·0; 0·0 + 1·1 | true; coprimality needed | none |
| 6.1(b) | n = 1; n = 0 | T = 1, M = O; r = 1, M = V(T) | true | none |
| 6.2 | κ^*W, W^n, F_a^*W | κ^*W = T restricted to D; W^n = tl(div^*(V restricted to D)) = 1; F_a^*W = div^*κ^*W, as κ∘div = F_a | true | none |
| 7.1 | n = 3, r = 2, v = (2, 1); ceiling | u = (1, 0), w = (1, 2), L_1^4L_2^2·L_1^(−3) = L_1L_2^2; ceiling gives u = 2 = r, w = −2 | true | none |
| 7.2, 7.3 | n = 1; r = p^a | only digit 0; (T·tl(lattice(u))^(−1))^n = tl(lattice(v)^(p^a)lattice(u)^(−n)) = tl(lattice(w)) | true | none |
| 8.1 | ℙ¹, L = O(1); N = 0 | O regular at −1, O(−1) regular at 0 and not at −1: cost exactly 1; empty clause for β ≥ 1 | true | none |
| 8.2 | c = 2, n = 3, t = 2, d = 7; n = 0; p = 2, n = 4 | (c + 1)(nt + 1) − (d + tnc) = 21 − 19 = 2; no q ≥ 1 with p^q ≡ 1 | true | none |
| 8.3 | d₁ = −g₀ − t₀ − D; 𝔽₂, ℙ¹, three points; rank 0 | d₁ + D + t₀ = −g₀, generated for t ≥ 0; the sections x, y, x + y each vanish at one point; zero modules | true; infinite field needed | none |
| 8.4 | ranks | jet Frobenius of rank p^(3q); B^⊕(#I·p^(3q)) and E^⊕(a_K) both of rank a_K·#I·p^(3q); (curv T)^(p^q) = curv T as p^q ≡ 1 mod n | true | none |
| 9.1, Check | a = (3 5; 7 −3); a = (3 5; 7 4) | det(1 + τa) = 1 − 9τ² − 35τ² = 1; 1 + 7τ; det(S ⊗ L) = (det A)^r·L^(3r) = δ^r | true | none |
| 9.2 | t = d₁ − c | S^∨ ⊗ H^(−t) regular at c + t = d₁; bound max(c − t, c + t) = c + abs(t) | true | none |
| 10.1 | r = 3, g = 1, N = 2; g = 0, N = 1 | rank 9, degree 2·4·3 − 2·9 = 6, r·deg = 18 = 9·2·1; degree 0; deg(A(−ry_i − z_l)) = g − 1 meets §3.10 with equality | true | none |
| 10.2 | M of degree 0, y = 1 | r·0 ≤ c | true | none |
| 10.3 | Riemann–Roch | χ(F_a^*V ⊗ E) = y·deg E + rk E·deg F_a^*V + y·rk E·χ(O) = y·χ(E) + rk E·deg F_a^*V; deg F_a^*V = p^a deg V ≤ y·c | true | none |
| 11.1, scale | p = 2, r₀ = 3, β = 2, N = 1, h = 2 | t = 3, A = 15, r = 16; 16² = 2^8 ≤ 2^15; 3·16·16 = 768 ≤ 2^15; with A = 9, 768 > 512; p ≤ h^p as h ≥ 2 | true | none |
| 11.2(b) | the extractor over an infinite field | #k ≥ 2d holds for every d | true | none |
| 12.1 | N = 1; x = 0; x < 0 | 0 = 0; (0·u)·exp = 0; x·u·exp = 0 gives abs(x)·u·exp = 0 | true | none |
| 12.2 | t = 0; c_Δ ≥ 1, x ≠ 0 | b = 1; 1 ≤ b = abs(x)·c_Δ ≤ κ·c_Δ; κ chosen from A before t | true | none |
| 12.3 | ℓ = p; the pair of Excl(k) | bound trivial; X = U.X integral surface, D = D_U smooth, projective, integral of dimension 1, hence a curve over k | true | none |
| §0.32 (unit) | Spec k[τ]/(τ^j), j ≤ p^a; j = p^a + 1; a = 0 | F_a(Σc_mτ^m) = c_0^(p^a); τ^(p^a) ≠ 0; I = 0 and ρ = i⁻¹; ρ integral, universally injective and surjective | true | none |
| §2.26 (unit) | 𝔽₂, ℙ¹; ℙ², δ = 2; δ = 0; rank 0 | four sections, none bijective at all three points; three coordinate opens, two forms have a common zero; one section on a finite scheme; empty determinant | true; C01 on the last sentence | C01 |
| §2.27 (unit) | V(t²) in 𝔸¹ × ℙ¹, O(1); elliptic curve, O(P) | h⁰ = 2 + 2 = 4; h⁰(O(P)) = 1 with H¹(O) ≠ 0, not generated | true | none |
| §3.9 (unit) | ℙ¹, E = O ⊕ O(5); A = O(1); r = 1, 2 | H⁰(E(−6)) = 0, H⁰(E(−5)) ≠ 0; syz = O(−1); O(−z), and an extension of O(−z) by O(−z) of degree −2 | true | none |
| §3.10 (unit) | g = 1, L = O, δ = 0; deg L + δ = g − 2 | A = O(P − Q) has H¹ = 0, A = O does not; χ = −1 forces H¹ ≠ 0 | true; bound sharp | none |
| §4.26 (unit) | r = 1; the two matrices above | End⁰ = 0, E′ = Λ′; determinants 1 and 1 + 7τ; the trace is onto over an affine open, also when p divides r (through a diagonal idempotent) | true | none |

**Supplier citations.** Roadmaps not on main were read at their open heads; TwistedBundlesAndHermitianPencilsPartIV and RankTestsAndBlockApproximationPartII in their accepted texts on the board; the sections of SchemeAndStackFoundations and AlgebraicModuliForArithmeticGeometry that RankGapsOnThickCrosses adds, in its additions.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle, with uniform constants) | yes | yes | regular resolutions of every length, tensor rule, pull-back rule q(b + C) |
| 0.1 | SchemeAndStackFoundations §2.6 | yes | yes | Serre vanishing over a noetherian ring |
| 1.1 | SchemeAndStackFoundations §0.29 | yes | yes | absolute Frobenius and iterates |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius through a thickening) | yes, this package's unit | yes | unique affine ρ, ρ∘i = F_a^Z |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes | yes | (b), stated for m ≥ 1; m = 0 is the empty case |
| 1.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | paths, jets, τ cutting out a k-point |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | fibre inclusion |
| 1.2 | RankGapsOnThickCrosses §1.2 | yes | yes | panels, marked points |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV 1.1 | yes | yes | x-flat, fit, good |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV 1.2 | yes | yes | iterated extensions |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV 3.1 | yes | yes | the four push laws, word for word |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | flag split over the base, used for (layers) |
| 3.1 | RankGapsOnThickCrosses §1.2 | yes | yes | x a nonzerodivisor; (π, [y : w]) finite flat of rank d |
| 3.1 | SchemeAndStackFoundations Layer 0 (fibres, the projection formula, ranks and duality of direct images) | yes | yes | affine base change, projection formula |
| 3.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes | yes | (a), (b) |
| 3.1 | SchemeAndStackFoundations Layer 2 (divisor sequences and Euler characteristics along nilpotent ideals) | yes | yes | layers M restricted to D, twisted by O(−jD) |
| 3.1 | SchemeAndStackFoundations §§2.6 and 3.3 | yes | yes | degrees on proper curves, the tensor formula |
| 3.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | yes | yes | existence of b |
| 3.1 | NashBlowups §5.3 | yes | yes | perfect field, normal, pure dimension, closed point; rank p^δ |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIV 3.2 | yes | yes | the four dilation laws |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | yes | yes | deg Δ ≥ 0, H ⊗ H_x⁻¹ ≅ π^*Δ, base curve smooth and connected |
| 4.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes | yes | corners; flag over π |
| 4.1 | SchemeAndStackFoundations Layer 0 (the two sections above) | yes | yes | |
| 4.1 | SchemeAndStackFoundations Layer 2 (divisor sequences) | yes | yes | |
| 4.1 | SchemeAndStackFoundations §§2.6, 3.2 and 3.3 | yes | yes | degree > 2g − 2 gives H¹ = 0 |
| 4.1 | SchemeAndStackFoundations Layer 3 (negative twists and kernel bundles on curves) | yes, this package's unit | yes | integral proper curve |
| 4.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | yes | yes | |
| 6.1 | RankGapsOnThickCrosses §§2.2 and 2.3 | yes | yes | §2.2 Checks (class of the twisted line of M); §2.3(i) |
| 6.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | yes | yes | (a) |
| 6.2 | RankGapsOnThickCrosses §§2.2, 2.3 and 2.8 | yes | yes | (L2), curvature clause, n invertible |
| 6.2 | RankGapsOnThickCrosses Conventions (iii) | yes | yes | (EB) as theorems |
| 6.2 | EtaleCohomologyFoundations §F.0.4 | yes | yes | |
| 7.2 | RankGapsOnThickCrosses §2.2 | yes | yes | curv a homomorphism |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIV 2.2 | yes | yes | g^n = 1, g trivial on D, every r prime to n |
| 8.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | yes | yes | tensor rule |
| 8.2 | RankGapsOnThickCrosses §2.3 | yes | yes | |
| 8.2 | SchemeAndStackFoundations Layer 0 (the two sections above) | yes | yes | |
| 8.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | |
| 8.3 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | yes | yes | generation and tensor constants |
| 8.3 | SchemeAndStackFoundations Layer 2 (general position and covers by unit loci; generation along thickenings) | yes, this package's units | yes | |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV 2.1 | yes | yes | proxy tame (c, a), models tame (c, b·a), z ≤ λ, b·a ≤ λ |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV 2.2 | yes | yes | |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV 2.3 | yes | yes | multiplicity #I·p^(3q), neutral restriction |
| 8.4 | RankGapsOnThickCrosses §§2.3 and 2.6 | yes | yes | |
| 8.4 | SchemeAndStackFoundations §0.29 | yes | yes | relative Frobenius of rank p^δ |
| 8.4 | SchemeAndStackFoundations Layer 0 (the two sections above) | yes | yes | (e): rank p^(ne) over a perfect field |
| 9.1 | SchemeAndStackFoundations §2.6 | yes | yes | |
| 9.1 | SchemeAndStackFoundations Layer 2 (general position and covers by unit loci) | yes, this package's unit | yes | δ + 1 = 3 opens |
| 9.1 | SchemeAndStackFoundations Layer 4 (deformation with fixed determinant) | yes, this package's unit | yes | |
| 9.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | yes | yes | δ^r ≅ F_e^*δ |
| 9.2 | RankGapsOnThickCrosses §§2.6 and 3.1 | yes | yes | §3.1(i) |
| 10.1 | SchemeAndStackFoundations §§3.2 and 3.3 | yes | yes | degree ≥ 2g, > 2g − 2, ≥ g |
| 10.1 | SchemeAndStackFoundations Layer 3 (negative twists and kernel bundles; simultaneously nonspecial twists) | yes, this package's units | yes | |
| 10.2 | RankGapsOnThickCrosses §1.2 | yes | yes | D integral, marked points rational |
| 10.3 | TwistedBundlesAndHermitianPencilsPartIV 1.1 | yes | yes | |
| 10.3 | TwistedBundlesAndHermitianPencilsPartIV 2.1 | yes | yes | |
| 10.3 | RankGapsOnThickCrosses §§2.6 and 3.1 | yes | yes | §3.1(vii) with q = 1 |
| 10.3 | SchemeAndStackFoundations §3.3 | yes | yes | pull-back of degrees |
| 10.3 | SchemeAndStackFoundations Layer 2 (top cohomology, Euler characteristics under injections and generically bijective maps) | yes | yes | (a), (c) |
| 10.3 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | yes | yes | |
| 11.1 | TwistedBundlesAndHermitianPencilsPartIV 2.4 | yes | yes | Avail(k), same hypotheses, c ≥ 3 |
| 11.1 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | yes | yes | trivial along a closed subscheme |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV Conventions (v) | yes | yes | Extract(k), clauses (i)–(v) |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV 0.3 | yes | yes | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV 2.4 | yes | yes | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV 3.1 | yes | yes | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV 3.2 | yes | yes | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV 12.1 | yes | yes | Comp(k) from the four named statements; the geometric form |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | yes | yes | |
| 11.2 | TwistedBundlesAndHermitianPencils Conventions (iii) and §4.4 | yes | yes | |
| 11.2 | RankGapsOnThickCrossesPartII §15.2 | yes | yes | compressed of degree c |
| 11.2 | RankTestsAndBlockApproximationPartII 4.1 | yes | yes | over every field |
| 11.2 | RankTestsAndBlockApproximationPartII 4.2 | yes | yes | |
| 11.2 | RankTestsAndBlockApproximationPartII 4.3 | yes | yes | |
| 11.2 | RankTestsAndBlockApproximationPartII 4.4 | yes | yes | |
| 11.2 | RankTestsAndBlockApproximationPartII 6.4 | yes | yes | #k ≥ 2d, in particular k infinite |
| 12.1 | TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4 | yes | yes | |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV 0.3 | yes | yes | |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV 0.4 | yes | yes | |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV 0.7 | yes | yes | noetherian, integral, regular local rings, n invertible |
| 12.1 | RankGapsOnThickCrosses §§1.3 and 2.8 | yes | yes | levels with N ≠ 0 in k; bad at x |
| 12.2 | TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4 | yes | yes | the bound, B before t |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIV 0.3 | yes | yes | the class 0 gives the twisted line c |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIV 12.1 | yes | yes | |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | yes | yes | scalar c ≥ 1 |
| 12.2 | RankGapsOnThickCrosses §§1.3 and 2.8 | yes | yes | §2.8(i) |
| 12.2 | RankGapsOnThickCrossesPartII §§15.2 and 15.3 | yes | yes | admissible family for (L, c, r); κ from c |
| 12.3 | TwistedBundlesAndHermitianPencils §§3.1, 4.1, 4.3, 4.4 and 4.5 | yes | yes | Excl(k), Excl(p) |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIV 12.1 | yes | yes | |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIII §25.1 | yes | yes | Y smooth projective integral of dimension 2; one datum for all t |
| 12.3 | RankGapsOnThickCrosses §§1.2 and 1.4 | yes | yes | §1.4(ii): every positive multiple of n₀ |
| 12.3 | RankGapsOnThickCrossesPartII §15.3 | yes | yes | |
| 12.4 | RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1 and 15.3 | yes | yes | §15.3(i) and (ii) |
| 12.4 | RankTestsAndBlockApproximation §§6.2 and 8.7 | yes | yes | |
| 12.4 | PlanarPricesInPositiveCharacteristic §6.4 | yes | yes | |
| 12.4 | TwistedBundlesAndHermitianPencils §§3.1 and 4.5; TwistedBundlesAndHermitianPencilsPartIV 12.1; TwistedBundlesAndHermitianPencilsPartIII §25.1 | yes | yes | |

**The supplier units.** Each of the six belongs to SchemeAndStackFoundations and to its layer, is stated
at the supplier's generality (every scheme of characteristic p; every scheme over an infinite field;
every noetherian scheme with an ample line bundle; every integral proper curve), carries the next free
id of its layer on main (0.32 after 0.31, 2.26 and 2.27 after 2.25, 3.9 and 3.10 after 3.8, 4.26 after
4.25), names in italics the targets that the supplier's Lean file does not state (the supplier's own
convention), cites only sections that are on main (§§0.23, 0.26, 0.29, 2.2, 2.6, 3.1, 3.2, 3.3, 4.1, 4.6,
each opened) and pinned declarations (each found at the pin), has no source line and derives its
statement in its route, and has no record line and no gap. None is stated already: the pinned Tau Ceti
has the affine square-zero case of §0.32 (`AlgebraicGeometry.Scheme.exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius`),
which the unit names, and a twist making one line bundle nonspecial with one section
(`TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_groundField_nonspecial_twist`), which is not the
simultaneous statement of §3.10 for finitely many line bundles at a prescribed degree; no roadmap on
main, open pull request or board package states any of the six.

**Ownership.** 0.1 is stated here with the sentence saying where it belongs, as the section it rests
on is not on main. No object this roadmap owns is stated by another roadmap; the notions of Part IV,
Part III, RankGapsOnThickCrosses and its Part II are cited and not restated.

**Policy.** No pull-request number, process word, machine path, `lemma`, `set_option`, gap or
"must provide" in the README, the Lean file, the units or the manifest. The pull request changes only
the package folder.

**Dependency check.**

    depcheck: 91 roadmaps, 384 edges, 0 problem(s)

**Section check** (pull-request numbers and commit ids left out of the two lines).

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencilsPartIII; RankGapsOnThickCrosses; RankGapsOnThickCrossesPartII; TwistedBundlesAndHermitianPencils; PlanarPricesInPositiveCharacteristic; RankTestsAndBlockApproximation
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Filed text: 13 sections compared (with the scope paragraph, the statuses, the list of what is owned elsewhere and Conventions (i)–(v)); departures: none

Each filed statement of board issue 40793 is carried: §1 in 1.1–1.2, §2 as citations of Part IV in
Conventions (ii), §3 in 3.1 and §4 in 4.1 (the filed algebraically closed form beside the perfect-field
form the filed text says the proof gives), §5 and §11 in 11.1, §6 in 6.1–6.3, §7 in 7.1–7.3, §8 in
8.1–8.4 (8.3 with the filed form beside the infinite-field form), §9 in 9.1–9.2, §10 in 10.1–10.3, §12
in 12.1–12.4 (12.1 and 12.3 with the filed forms beside the general ones), §13 under Scope and
ownership. The filed "given (EB)" of §§5 and 7(c) is carried as "(EB) used", which the filed
Convention (iv) allows and which agrees with RankGapsOnThickCrosses Conventions (iii), where these
facts are theorems. The filed additions are the six units and 0.1. Statuses are as filed. No row
`corrected:` exists in the earlier reports.

## Not verifiable

- The routes marked T2 (3.1, 4.1, 8.3, 8.4, 9.1, 10.1, 10.3) name the formal library's steps; the
  statements were compared with its declarations, and the steps written in the README were recomputed,
  but the library was not built, so "proved in the collection's Lean development" rests on reading the
  closed terms of Assembly/TateSurface.lean as text.
- Steps (2)–(4) of 9.1 (the block presentation and the vanishing of the Čech H² of traceless
  endomorphisms on the three-set cover) were not recomputed; only the ranks, the determinants and the
  use of §4.26 in step (5) were.
- The files of OAI26lib that the Locator lines of 9.1 and 10.1 list beside Theorem.lean (Cover.lean,
  Realize.lean and the others of the two subfolders), and DilatePolarize.lean, DilateCorner.lean and
  Vanishing.lean, were not opened; their names were not checked.
- TwistedBundlesAndHermitianPencilsPartIV and RankTestsAndBlockApproximationPartII were read in their
  accepted texts on the board, not in a pull request or on main; a later change to them is not seen
  here.

## Source issues

- none

## For the human reviewers

- **Licence.** Both sources are files of the public repository openai/math at commit 25d68c0, recorded in `sources.toml` as Apache-2.0 with the licence class `author-page`; the manuscript is an unrefereed preprint and the library is machine-written.
- **Scope.** The scope rests on maintainers' decision 1 alone: no refereed source states the headline targets (README References: OAI26TCD "not peer reviewed", OAI26lib "not refereed").
- **Unconditional consequence.** 12.3 and 12.4 stay implications although their inputs are stated as theorems in the cited sections (RankGapsOnThickCrossesPartII §15.3(ii), 11.2(b)); whether a later revision states the exclusion statement outright is a decision the filed text leaves open.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "372cf4516e7f9beebd13eb6160abc4795979c01b", "job": "RT-TwistedBundlesAndHermitianPencilsPartV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
