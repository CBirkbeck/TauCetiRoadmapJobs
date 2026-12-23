# Review of TwistedBundlesAndHermitianPencilsPartV (pull request #8268 at 8aaf129)
**Verdict:** needs changes

**Summary.** One finding blocks: the *Needs:* line of 11.2 and the Layer 3 Dependencies cite RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4 without a section sign, so the repository's tools lose that supplier edge. Writing the sign now works, because that roadmap has its own open pull request. The mathematics holds up: every sampled locator matches the formal library at the pinned commit, the supplier sections the routes use say what is used, and the six sections added to SchemeAndStackFoundations are correct as stated. There are four small corrections and no format notes; nothing is left for a human to decide.

## R01 (P2) — The citations of RankTestsAndBlockApproximationPartII in 11.2 carry no section sign, so the supplier edge is lost

11.2(b) makes compression unconditional through the extraction statement, which rests on RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4. On the *Needs:* line of 11.2 (lines 1078–1080) and in the Layer 3 Dependencies paragraph (lines 1113–1115) these are written "RankTestsAndBlockApproximationPartII 4.1, RankTestsAndBlockApproximationPartII 4.2, … and RankTestsAndBlockApproximationPartII 6.4", with no sign. The repository's tools read an id that has no sign after a roadmap's name as possibly this roadmap's own, and this roadmap has a §4.1. So the edge from 11.2 to that roadmap disappears, and the merge order built from these lines is wrong.

I ran the project's section check on this head: it reads citations of seven roadmaps that are not on main, and RankTestsAndBlockApproximationPartII is not one of them. On a scratch copy with both passages rewritten as "RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4", the same check reads that roadmap at the head of its open pull request (#8265 at 7d47d0b) and reports nothing. Those sections exist there and state what 11.2 uses: §§4.1–4.4 over every field, and §6.4 whenever #k ≥ 2d. Earlier rounds left the sign out because that roadmap had no pull request and the signed form was refused. That is no longer true. The fix is to write "RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4" in both places, as the Scope section already does (line 1372).

## C01 — Five of the new SchemeAndStackFoundations ids are also used by other open pull requests for different sections

The second pull request to merge renumbers its addition and its citations. Here, §0.32 is also added by #7685, #7690 and #7710, §2.26 by #7673, #7685, #7710, #8015 and #8224, §2.27 by #7685, §3.9 by #8224, and §4.26 by #7690 and #7915. Each of them gives the id another subject. RankGapsOnThickCrosses (#7685) comes earlier in this pull request's merge order, so §0.32 and §§2.26–2.27 here, and every citation of them in the README (1.1, 8.3, 9.1, Scope and ownership, Exact supplier contracts), will need new ids when that one merges.

## C02 — Conventions (iv) calls the base of a path a "base curve", which TwistedBundlesAndHermitianPencilsPartIII defines as a projective curve

Line 135 reads "A path R of U (TwistedBundlesAndHermitianPencilsPartIII §20.1) has a base curve B with a function τ cutting out a k-point". TwistedBundlesAndHermitianPencilsPartIII §20.1 makes B an affine k-scheme, smooth of relative dimension 1. Its Conventions (ii) define a *base curve* as a smooth projective integral k-scheme of dimension one. A reader who follows the defined term gets a projective B, which has no nonconstant function τ. The product path's B = 𝔸¹, used in the Checks of Conventions (iv) and 1.1, is not a base curve either. Write "an affine smooth curve B" or "a base B".

## C03 — The Summary's compression headline leaves out the root datum along which g carries c_Δ·α

Lines 31–34 state that "some cochain gerbe g carrying c_Δ·α" exists. Carrying a pair class is defined only along a root datum (TwistedBundlesAndHermitianPencilsPartIV §0.3), and 11.2(b) quantifies over every root datum z of order n on Spec k. Add "every root datum z of order n on Spec k" to the quantifiers and write "carrying c_Δ·α along z", so that the Summary states the same thing as 11.2(b).

## C04 — The contract with AlgebraicModuliForArithmeticGeometry says its regularity section supplies regular resolutions, but that section gives them only in its proof

The contract (lines 1586–1590) lists "regular resolutions of every length, whose constants depend on the length" among what AlgebraicModuliForArithmeticGeometry's section on regularity for an ample line bundle supplies, and the route of 0.1 (lines 208–212) rests on them. That section is §1.8, which RankGapsOnThickCrosses adds (#7685). Its stated rules are existence, generation, tensor, pull-back and push. The resolutions appear only in the "Regular resolutions" bullet of its proof. I checked that step at the generality 0.1 needs (X proper over a noetherian ring, M locally free and regular at b), and it holds, so 0.1 is sound. Even so, the contract should say the resolutions are a step of that section's route, or the section should state them. Otherwise a change to its proof would silently remove the input 0.1 uses.

## Verified sound

Adversarial pass (sampled targets, headlines, the sections a remark touches, and the supplier additions):

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 | ℙ¹, L = K = O(1), b = 0, f_e the e-th Frobenius, M = O(−1); f = id | f_e^*M = O(−p^e), regular at C iff C ≥ p^e − 1, unbounded in e; identity gives C = b | holds; C must depend on f | none |
| 1.1(ii) | product path; j = p^a + 1; a = 0 | ρ = F_a^X∘pr; τ ↦ τ^(p^a) ≠ 0 mod τ^(p^a+1); a = 0 forces j = 1, ρ = id | holds; bound sharp | none |
| 1.2 | product path, (j, m, a) = (1, 1, 0), (1, 0, 0), (1, 2, 0) | return (id_X, id_D); (id_X, empty map); x pulls back to x ≠ 0 on D_2, no factorisation | holds; m ≤ p^a needed | none |
| 3.1 (headline) | p = 2, q = 3, r = 1, d = 2, χ(E) = 5; k = 𝔽₂(s) | χ = Σ_(i<8)(5 − 2i) = −16 ≤ 3·64·2 = 384; fibre of F_*O has dimension 4 = 2·[k : k²], not 2 | holds; perfectness needed | none |
| 3.1 (good) twist | n ≥ 3, i < p^q | np^q − i ≥ 2p^q + 1 ≥ b once p^q ≥ b | acyclic for n ≥ 3 | none |
| 4.1 (headline) | constant family, Δ = O_C, m = 1, A = O_C; C = ℙ¹_𝔽₄ over 𝔽₂ | section 1 survives at deg A = 0; k-degrees −2, −4 against 2g_C − 2 = −2 | strict inequality needed; passage to k′ = H⁰(C, O) needed | none |
| 4.1 (negative) degree | layers i < mp^q | (mp^q − 1)deg Δ + p^q deg A ≤ p^q(m deg Δ + deg A) ≤ −p^q | vanishes for large q by SSF §3.9 | none |
| 6.1(a) | ℤ/4, x = 2, y = 0, r = 2, n = 4 | 2x = 2y = 0 and 4x = 4y = 0, yet x ≠ y | coprimality needed | none |
| 6.1(b) | n = 0 (forces r = 1); n = 1 | α = 1, M = V(T); T^1 = 1 gives T = 1, M = O | holds | none |
| 6.3 | n = 1, V = O, T = 1 | g = 1 only; T′ = 1, M = O_D | matches | none |
| 7.1 | n = 3, r = 2, v = (2, 1); ceiling variant | u = (1, 0), w = (1, 2), L₁⁴L₂²L₁⁻³ = L₁L₂²; ceiling gives u = 2 = r, w = −2 | holds; floor needed | none |
| 7.2 | n = 1; n = 0 with β = 0 | only digit 0: T·tl(C) = 1 gives curv T = 1; (curv T)⁰ = 1 | holds | none |
| 7.3 | n = 1 | admissible g = 1, v = u = w = 0, T = 1 small for (L, 1, O), M = O_D | holds | none |
| 8.1 | ℙ¹, H = L₁ = O(1); N = 0 | O regular at −1, O(−1) at 0 not −1: cost exactly 1; empty clause / cost 0 | holds | none |
| 8.2 | c = 2, n = 3, t = 2, d = 7; n = 0; p = 2, n = 4 | (c+1)(nt+1) − (d + tnc) = 21 − 19 = 2; p^q ≡ 1 mod 0 forces q = 0; 2^q ≢ 1 mod 4 for q ≥ 1 | holds; vacuous cases right | none |
| 8.3 | 𝔽₂, ℙ¹, O → O(1), points (0:1), (1:0), (1:1) | Hom = {0, x, y, x + y}, each vanishing at one point | infinite k needed | none |
| 8.4 | rank of the jet Frobenius | k[τ]/(τ^(jp^q)) free of rank p^q over k[τ]/(τ^j); times p^(2q) gives p^(3q) | multiplicity #I·p^(3q) | none |
| 9.1 | a = (3 5; 7 −3), (3 5; 7 4) over k[τ]/(τ²); det(S ⊗ L) | 1 − 44τ² = 1; 1 + 7τ; (det A)^r ⊗ L^(3r) = (L³ ⊗ det A)^r = δ^r ≅ F_e^*δ | traceless iff det 1; determinant consistent | none |
| 9.2 | 0 → O^r → S → A^r → 0 | S, S^∨ regular at the common bound c; S^∨ ⊗ H^(−t) regular at c + t = d₁; bound c + abs(t) | D₁ independent of a, j, u | none |
| 10.1 | r = 3, g = 1, N = 2; Z = ℙ¹, N = 1 | rank 9, deg 2·4·3 − 18 = 6, r·deg V = 18 = 9·2·1; on ℙ¹ deg r − r = 0 | holds | none |
| 10.1 (nonspecial step) | deg A = r + g, L = O(−ry − z) | deg L + δ = g − 1, so H¹ = 0; h⁰(A(−ry)) = g + 1 − g = 1, its section a unit at z | holds | none |
| 10.3 | χ of the payload on D | χ(F_a^*V ⊗ E) = yχ(E) + rk E·deg F_a^*V ≤ y·rk E·(χ(H^(b′+g₀)) + c) | C independent of a, y, j, m | none |
| 11.1 (headline) | p = 2, r₀ = 3, β = 2, N = 1, h = 2 | A = 5·3 = 15, r = 16, 16² ≤ 2^15, 768 ≤ 2^15; A = 9 fails, 768 > 512 | summand p needed | none |
| 11.2 (headline) | Extract(k) for k algebraically closed | RankTestsAndBlockApproximationPartII §6.4 needs #k ≥ 2d, true for infinite k; §§4.1–4.4 over every field | compression unconditional | R01, citation form only |
| 12.1 | N = 1; x = 0 | H²(X, D; ℤ/1) = 0, so 0 = 0; g⁰ = 1 has a generic line, 0·u = 0 | holds | none |
| 12.2 | t = 0; size of b | ℓ⁰ = 1, v = 0, b = 1 suffices; b = abs(x)·c_Δ ≥ 1 as x ≠ 0, c ≥ 1 (Part III §24.1) | holds | none |
| 12.3 (headline) | ℓ = p; sufficiently divisible n | only t = 0, bound with B = 1; boards for multiples of n₀ (RankGapsOnThickCrosses §1.4(ii)) | quantifiers match Excl(k) | none |
| 12.4 | the formal library's term | seven arguments: ExpansionLaw, PushLaw, Coding.Theorem, MasterGap, Fld.Generic, Compression, GeometricDeformation | matches (1)–(7) | none |
| SSF §0.32 | Spec k[τ]/(τ^j), j ≤ p^a; j = p^a + 1; a = 0 | Σc_mτ^m ↦ c₀^(p^a); τ ↦ τ^(p^a) ≠ 0; I = 0, ρ = i⁻¹ | holds; sharp | none |
| SSF §2.26 | 𝔽₂ triple of points; ℙ², A = O(1) | general position fails over 𝔽₂; x₀, x₁, x₂ cover, two forms always share a zero | infinite field and δ + 1 needed | none |
| SSF §2.27 | V(t²) ⊂ 𝔸¹ × ℙ¹, O(1); elliptic O → O(P) → κ(P) | h⁰ = 2·2 = 4; h⁰(O(P)) = 1, its section vanishes at P, H¹(O) ≠ 0 | H¹ hypothesis needed | none |
| SSF §3.9 | ℙ¹, E = O ⊕ O(5); A = O(1); r = 2 | H⁰(E(−6)) = 0, H⁰(E(−5)) ≠ 0; syz(A) = O(−1), dual degree 1; det O(−2z), degree −2 | holds | none |
| SSF §3.10 | elliptic, L = O, δ = 0; deg L + δ = g − 2 | O(P − Q): h⁰ = h¹ = 0; χ = −1 forces H¹ ≠ 0 | bound sharp | none |
| SSF §4.26 | r = 1; trace surjectivity | End⁰ = 0, E′ = Λ′; trace E₁₁ ↦ 1 locally, sections onto over affine U ∩ V | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity, uniform constants) | yes, §1.8 at #7685 | yes, rules (a)–(d); resolutions in its route | C04 |
| 0.1 | SchemeAndStackFoundations §2.6 | yes, main | yes, Serre vanishing | |
| 1.1 | SchemeAndStackFoundations §0.29 | yes, main | yes | |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius through a thickening) | yes, §0.32 here | yes | C01 |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings, fibres) | yes, §0.34 at #7685 | yes, (a), (b) for m ≥ 1 | m = 0 empty |
| 1.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes, #8113 | yes, paths and jets | |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | |
| 1.2 | RankGapsOnThickCrosses §1.2 | yes, #7685 | yes, marked points | |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1 | yes, #8224 | yes, flat/fit/good, iterated extensions, push laws | |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | |
| 3.1 | RankGapsOnThickCrosses §1.2 | yes | yes, x nonzerodivisor, rank d fibres | |
| 3.1 | SchemeAndStackFoundations Layer 0 (fibres, projection formula) | yes, §0.32 at #7685 | yes, base change, projection formula | |
| 3.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | yes, §0.34 at #7685 | yes | |
| 3.1 | SchemeAndStackFoundations Layer 2 (divisor sequences) | yes, §2.28 at #7685 | yes, layers M_D ⊗ O(−jD) | |
| 3.1 | SchemeAndStackFoundations §§2.6 and 3.3 | yes, main | yes | |
| 3.1 | AlgebraicModuliForArithmeticGeometry Layer 1 | yes, §1.8 at #7685 | yes | |
| 3.1 | NashBlowups §5.3 | yes, main | yes, F_*R free of rank p^d at smooth points | |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIV §3.2 | yes | yes, dilation laws | |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | yes | yes; base curve need not be geometrically connected (Part III Conventions (ii)) | |
| 4.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes | yes, flag over π, finite flat over C × ℙ¹ | |
| 4.1 | SchemeAndStackFoundations Layer 0 (two sections) | yes, §§0.32, 0.34 at #7685 | yes | |
| 4.1 | SchemeAndStackFoundations Layer 2 (divisor sequences) | yes | yes | |
| 4.1 | SchemeAndStackFoundations §§2.6, 3.1, 3.2 and 3.3 | yes, main | yes, genus_baseChange, degree bounds, Riemann–Roch | |
| 4.1 | SchemeAndStackFoundations Layer 3 (negative twists and kernel bundles) | yes, §3.9 here | yes | C01 |
| 4.1 | AlgebraicModuliForArithmeticGeometry Layer 1 | yes | yes | |
| 6.1 | RankGapsOnThickCrosses §§2.2 and 2.3 | yes | yes, curv, neutrality, V(A) | |
| 6.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | yes | yes, (a) | |
| 6.2 | RankGapsOnThickCrosses §§2.2, 2.3 and 2.8 | yes | yes, (L2) for i_j and κ, n invertible | |
| 6.2 | RankGapsOnThickCrosses Conventions (iii) | yes | yes, (EB) | |
| 6.2 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes, topological invariance | |
| 7.2 | RankGapsOnThickCrosses §2.2 | yes | yes | |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIV §2.2 | yes | yes, g^n = 1, g on D = 1, roots for every r prime to n | |
| 8.1 | AlgebraicModuliForArithmeticGeometry Layer 1 | yes | yes, tensor rule | |
| 8.2 | RankGapsOnThickCrosses §2.3 | yes | yes | |
| 8.2 | SchemeAndStackFoundations Layer 0 (two sections) | yes | yes | |
| 8.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes; t a nonzerodivisor | |
| 8.3 | AlgebraicModuliForArithmeticGeometry Layer 1 | yes | yes, tensor and generation | |
| 8.3 | SchemeAndStackFoundations Layer 2 (general position; generation along thickenings) | yes, §§2.26, 2.27 here | yes | C01 |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV §§2.1, 2.2 and 2.3 | yes | yes, templates, covering, sampling | |
| 8.4 | RankGapsOnThickCrosses §§2.3 and 2.6 | yes | yes | |
| 8.4 | SchemeAndStackFoundations §0.29 | yes | yes | |
| 8.4 | SchemeAndStackFoundations Layer 0 (two sections) | yes | yes, (e) rank p^(ne) | |
| 9.1 | SchemeAndStackFoundations §2.6 | yes | yes | |
| 9.1 | SchemeAndStackFoundations Layer 2 (unit loci); Layer 4 (fixed determinant) | yes, §§2.26, 4.26 here | yes | C01 |
| 9.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | yes | yes | |
| 9.2 | RankGapsOnThickCrosses §§2.6 and 3.1 | yes | yes, (i) every class has a bound, twist shifts bound | |
| 10.1 | SchemeAndStackFoundations §§3.2 and 3.3 | yes, main | yes | |
| 10.1 | SchemeAndStackFoundations Layer 3 (§§3.9, 3.10) | yes, here | yes | |
| 10.2 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 10.3 | TwistedBundlesAndHermitianPencilsPartIV §§1.1 and 2.1 | yes | yes | |
| 10.3 | RankGapsOnThickCrosses §§2.6 and 3.1 | yes | yes, (vii) pull-back rule | |
| 10.3 | SchemeAndStackFoundations §3.3 | yes | yes | |
| 10.3 | SchemeAndStackFoundations Layer 2 (top cohomology) | yes, §2.29 at #7685 | yes, (a), (c) | |
| 10.3 | AlgebraicModuliForArithmeticGeometry Layer 1 | yes | yes | |
| 11.1 | TwistedBundlesAndHermitianPencilsPartIV §2.4 | yes | yes, Avail(k) word for word | |
| 11.1 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | yes, #7915 | yes, trivial along D | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV Conventions (v); §§0.3, 2.4, 3.1, 3.2, 12.1 | yes | yes, Extract(k); Comp(k) from four named statements; geometric form | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | yes | yes, scalar c ≥ 1 | |
| 11.2 | TwistedBundlesAndHermitianPencils Conventions (iii); §4.4 | yes, #7673 | yes, root data, curve-zero | |
| 11.2 | RankGapsOnThickCrossesPartII §15.2 | yes, #7710 | yes, compressed of degree c | |
| 11.2 | RankTestsAndBlockApproximationPartII 4.1–4.4, 6.4 (unsigned) | yes, #8265 | yes | R01 |
| 12.1 | TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4 | yes | yes, β_ζ = exp_ζ(π v) | |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV §§0.3, 0.4 and 0.7 | yes | yes, generic line kills exp_ζ | |
| 12.1 | RankGapsOnThickCrosses §§1.3 and 2.8 | yes | yes, levels, badness | |
| 12.2 | TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4 | yes | yes | |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIV §§0.3 and 12.1 | yes | yes, class 0 gives the twisted line c | |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | yes | yes | |
| 12.2 | RankGapsOnThickCrosses §§1.3 and 2.8 | yes | yes, 2.8(i) | |
| 12.2 | RankGapsOnThickCrossesPartII §§15.2 and 15.3 | yes | yes, admissible family, bounded exponent | |
| 12.3 | TwistedBundlesAndHermitianPencils §§3.1, 4.1, 4.3, 4.4 and 4.5 | yes | yes, Excl(k), germs | |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | yes | yes | |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIII §25.1 | yes | yes, one datum for all t | |
| 12.3 | RankGapsOnThickCrosses §§1.2 and 1.4 | yes | yes, 1.4(ii) | |
| 12.3 | RankGapsOnThickCrossesPartII §15.3 | yes | yes | |
| 12.4 | RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1 and 15.3 | yes | yes, as named inputs and 15.3(i) | |
| 12.4 | RankTestsAndBlockApproximation §§6.2 and 8.7 | yes, #7661 | yes, recipe and detector exclusion | |
| 12.4 | PlanarPricesInPositiveCharacteristic §6.4 | yes, #7654 | yes, (c) Euclidean wires over every field | |
| 12.4 | TwistedBundlesAndHermitianPencils §§3.1 and 4.5 | yes, #7673 | yes, generic-point injectivity, Excl(k) | |
| 12.4 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | yes, #8224 | yes, compression statement | |
| 12.4 | TwistedBundlesAndHermitianPencilsPartIII §25.1 | yes, #8113 | yes, geometric deformation statement | |

- Downstream use: Excl(p) from its inputs (12.3, the end goal of the Summary), 9 clauses: k algebraic over 𝔽_p → TwistedBundlesAndHermitianPencils Layer 4; integral surface Y and curve D → its Conventions (ii); X, g, D → TwistedBundlesAndHermitianPencilsPartIII §25.1; board of scale p^n with tilt F_n → RankGapsOnThickCrosses §1.4(ii) and TwistedBundlesAndHermitianPencils §4.1; endomorphism of the pair → its §4.3; the bound → its §4.4 via 12.2; bounded exponent → RankGapsOnThickCrossesPartII §15.3; injectivity → TwistedBundlesAndHermitianPencils §3.1; compression → 11.2 and Part IV §12.1.
- Downstream use: Avail(k) for Part IV (11.1), 8 clauses: panel → RankGapsOnThickCrosses §1.2; path, smooth total space → Part III §20.1; trivial along D → Part II Conventions (i); Gerb(X) → RankGapsOnThickCrosses §2.2; admissible → Part IV §2.2; templates with allowance and limit → Part IV §2.1; sampling → Part IV §2.3; c ≥ 3, A → 11.1.
- Downstream use: unconditional Comp(k) (11.2(b)), 8 clauses: deformation data, sufficiency → Part III §§24.1–24.2; root datum → TwistedBundlesAndHermitianPencils Conventions (iii); curve-zero α → its §4.4; carrying a pair class → Part IV §0.3; twisted bundles of index [r] and charge g^i → RankGapsOnThickCrosses §2.3; compressed of degree A → RankGapsOnThickCrossesPartII §15.2; Extract(k) → Part IV Conventions (v) with RankTestsAndBlockApproximationPartII §§4.1–4.4, 6.4 (R01 for the citation form). Not statable at the pins: no panel, path, Gerb or board in either library, as the module docstring says; no roadmap on main declares these carriers.
- Source locators checked against the text: the 15 sampled targets (0.1, 1.2, 3.1, 6.3, 7.1, 7.2, 7.3, 8.3, 9.1, 9.2, 10.1, 10.3, 11.1, 11.2, 12.4) in the formal library at 25d68c0 (RegularPull, Root, PushSpec, PushProof, Compare, Jet, SteinerBundles/Theorem, Proof, JacobianSampling/Theorem, Tame, Spec, Assembly/TateSurface, BoundedGerbeExponent/UniformBound and Arithmetic); 10 page locators of OAI26TCD (display (12.1) p. 56, Lemma 12.1 p. 57, Definition 12.2 and §12.3 p. 59, §12.4 p. 61, Lemma 10.3 p. 49, Proposition 10.7 p. 51, Theorem 2.7 p. 9, Theorem 3.11 p. 21; "m | n" at OAI26TCD line 2829). The README flags no locator as unverified.
- Library declarations: 27 names of the README and of the supplier additions elaborated by one scratch `#check @…` file (no error), and three more read in source because their modules are not built at the pin (`TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_groundField_twist_step`, `…exists_groundField_nonspecial_twist`, `…subsingleton_cohomology_one_of_smooth_of_two_mul_genus_sub_two_lt_eulerDegree`, all in namespace `TauCeti.AlgebraicGeometry.InvertibleSheaf`). `Suggested.lean` declares nothing, so there was no signature to compare.
- Cross-roadmap citations resolved: 78 rows above, all found at main or at the open heads #7673, #7685, #7654, #7661, #7710, #7915, #8113, #8224, #8265.
- Automatic checks: dependency check `depcheck: 95 roadmaps, 413 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 64174d6fef27`, reading TwistedBundlesAndHermitianPencilsPartIII, RankGapsOnThickCrosses, TwistedBundlesAndHermitianPencilsPartIV, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic and RankTestsAndBlockApproximation (not RankTestsAndBlockApproximationPartII: R01); with the sign written it also reads RankTestsAndBlockApproximationPartII (#8265 at 7d47d0b), 0 findings.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output and exit 0 (no declarations, so no `sorry` warning); no `set_option`, no sorry'd data; `metadata.toml` has `topic = "math.AG"`, `core = true`, correct for algebraic geometry. No fingerprint changes.
- Supplier additions: the six SchemeAndStackFoundations sections (§§0.32, 2.26, 2.27, 3.9, 3.10, 4.26) are each at the end of the right layer, general, without record lines. They duplicate nothing in Mathlib, Tau Ceti (which has only the affine square-zero case of §0.32 and the one-bundle case of §3.10), main or the open pull requests. No list line of SchemeAndStackFoundations is changed.
- Filed text: 13 sections compared (§§1–13 with their Needs additions, and the end goal); departures: none. 3.1, 4.1, 6.1, 8.3 and 12.1 are generalised, with the filed form kept as an "in particular" clause. The filed addition to AlgebraicModuliForArithmeticGeometry is stated here as 0.1, with a sentence naming its home, because the section it extends is still an open addition. 11.2 is beyond the filed text and is sound.
- Overlap check: read TwistedBundlesAndHermitianPencilsPartIV, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartIII and TwistedBundlesAndHermitianPencilsPartII; no roadmap on main is close. The push laws, dilation laws and availability statement are stated by Part IV as named statements whose routes Part V owns (Part IV Conventions (vi)). Templates, admissibility and sampling are owned by Part IV, and panels, boards and twisted lines by RankGapsOnThickCrosses, all cited here. Hits and tracking at arbitrary points are owned here, with Part IV's hits on C_(j,m) as the special case. Nothing is owned twice; the shared SSF ids are C01.

Source independence: 15 sampled statements, 6 docstrings of the formal library and the comparison paragraph compared with OAI26lib and OAI26TCD; none shared beyond titles and standard names; largest share OAI26lib, 26 of 36 locators; contents compared with OAI26lib's folders and OAI26TCD §12: independent (section numbers follow the filed list, and the layer order is forced by the *Needs:* lines 6.2 → 1.2, 7.3 → 6.3, 8.4 → 8.2, 8.3, 11.1 → 7.3–10.3, 12.2 → 11.2).

Research link: the endpoint statements and the exclusion statement are the last steps of the formal route to the Tate conjecture for divisors on surfaces over finite fields in OpenAI (2026), OAI26TCD §12 and OAI26lib Assembly/TateSurface.lean, and through DivisorClassesOnSurfacesOverFiniteFields to function-field BSD; this rests on the README's Summary and on the source files read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": the five headlines are closed declarations of the OpenAI collection (Assembly/TateSurface.lean), built on its rank-test (tensor) inputs; field: algebraic geometry; sources by OpenAI, not the pull request's author; neither source refereed.

## Not verifiable

- The head of #4629, which the overlap data also lists as adding SchemeAndStackFoundations §0.32, has no checkout here; C01 names only the heads I read.
- RankGapsOnThickCrossesPartII §§8.3 and 14.3 and RankTestsAndBlockApproximation §8.7 were read at their headings and their place in RankGapsOnThickCrossesPartII §15.3 only; 12.4 uses them as named inputs.

## Source issues

- none

## For the human reviewers

- none
