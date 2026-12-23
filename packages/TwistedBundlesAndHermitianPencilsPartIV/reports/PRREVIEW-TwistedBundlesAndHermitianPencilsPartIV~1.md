# Review of TwistedBundlesAndHermitianPencilsPartIV (pull request #8224 at 0205b7e)
**Verdict:** accepted

**Summary.** Accepted, with no finding. All 15 sampled targets match the formal library at commit 25d68c0. Every supplier citation resolves and states what it is used for, including the five sections this pull request adds to four suppliers, and the Checks and worked numbers I recomputed hold. There are six small corrections and two format notes. The most useful corrections are these: the description does not say that RankTestsAndBlockApproximationPartII, a supplier, has no pull request yet; two added supplier ids are also added by earlier pull requests; and one scope paragraph describes the formal library's route wrongly. The only thing left for a human is when to merge, given that prerequisite.

## C01 — The description treats every roadmap outside the merge order as a consumer, but RankTestsAndBlockApproximationPartII is a supplier and has no pull request

The README takes codes, goodness, extractors and the extraction statement from RankTestsAndBlockApproximationPartII (Conventions (v), lines 132–145; the *Needs:* lines of 4.1–6.3, 8.2, 8.3, 9.1, 9.4, 10.1, 10.3, 10.4, 11.1 and 12.2). That roadmap is not on main and is not an open pull request: it exists only as a board package. The merge-order paragraph lists the pull requests that must merge first and leaves it out, and the description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." A reader would therefore conclude that this pull request can merge once the listed ones do, which is not the case. Suggested text: "It also depends on RankTestsAndBlockApproximationPartII (corners, codes, goodness, extractors and the extraction statement), which has no pull request yet and must merge first."

## C02 — Two of the added ids are also added to the same suppliers by pull requests that merge earlier

HeightsRationalPointsAndObstructions §2.30 is also added by #7685, as "Direct images of twisted modules". SchemeAndStackFoundations §2.26 is also added by #7673, #7685, #7710 and #8015, each with a different subject (at #7685 it is "Étale direct images along integral morphisms"). All of these precede this pull request in the merge order, so this pull request is the second to merge. It therefore renumbers both additions and every citation of them, including the README's citations at lines 348–388, 499, 520, 958, 1198–1203, 1284, 1805–1807, 1858–1862, 2013 and 2037–2047 and those in the Dependencies paragraphs.

## C03 — Scope and ownership attributes a K-theory route to the formal library, which uses a convolution argument

Line 1889 describes OAI26lib's own route to 7.2 and includes the step "on an affine scheme a neutral bundle with free n-th tensor power has a free positive direct sum, through K-theory (the content of HeightsRationalPointsAndObstructions §2.6b)". The library proves this step without K-theory. GabberTheorem/Power.lean builds cyclic families from tensor powers, and GabberTheorem/Convolution.lean uses flows on convolution (the module docstrings at the head of each file). The filed text also calls this step the collection's convolution argument; it is HeightsRationalPointsAndObstructions §2.6b that proves it through K-theory. Suggested text: "…has a free positive direct sum, by a convolution argument on cyclic families of tensor powers (HeightsRationalPointsAndObstructions §2.6b proves the same through K-theory)…".

## C04 — The second Check of 7.2 applies V to a twisted bundle that is not neutral

Lines 1110–1111 say that r = 2 works "the quaternion algebra being split by ℂ with V(A) of rank 2". Here A has charge g ≠ 1. Conventions (iv), line 121, says that "no module is attached to a twisted bundle that is not neutral", and V is defined only for neutral bundles (RankGapsOnThickCrosses §2.3(i)). The intended object is the weight-one twisted sheaf of A on 𝒢_g, which has rank 2 (0.5(ii)). "with a twisted sheaf of rank 2 on 𝒢_g (0.5(ii))" would make the Check agree with the Conventions.

## C05 — Two sentences of the description do not match the head

- The summary block says that the family is "compressed of degree A" on every panel. The README proves compression *through modules* (10.4) on every panel, and compression of degree A in RankGapsOnThickCrossesPartII's sense only when U.X is smooth (12.1, 10.5). The block would read correctly as "compressed through modules of degree A (and of degree A in RankGapsOnThickCrossesPartII's sense when U.X is smooth)".
- "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and "succeeds with `sorry` as the only warning" are true only vacuously. `Suggested.lean` declares nothing and elaborates with no warning at all. Better: "Suggested.lean declares nothing: no headline is statable at the pins, and its docstring says which carriers are missing."

## C06 — The Check "Finite type is a hypothesis" of 0.4 tests nothing

Lines 321–323 only observe that the affine line with infinitely many origins lies outside the hypotheses of 0.4 and of 0.7. They do not show that the conclusion can fail without finite type, so the title promises more than the Check delivers. Retitling it ("Outside the scope of 0.4 and 0.7") would make it accurate, as would replacing it with an example where the hypothesis is actually needed.

## N01 — Citations of RankTestsAndBlockApproximationPartII lack the section sign

The *Needs:* lines and Dependencies paragraphs write "RankTestsAndBlockApproximationPartII 3.1" (for example at lines 788, 838, 956, 1034–1036, 1514 and 1767). Other roadmaps are cited with a section sign. With that roadmap's README in the tree, the content repository's parser reads each of these citations as the supplier's section, so no edge is lost; the house form would be "RankTestsAndBlockApproximationPartII §§3.1, 3.2 and 3.3".

## N02 — Several citations name a whole layer and a description instead of a section id

These are "SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres)" and "Layer 2 (its section on Godement cochains …)", which are §0.34 and §2.27 at #7685, a pull request that merges first; and, in the added PurityForFlatCohomology §7.16, "HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules …)". Citing by id (renumbered per C02 where needed) would let the tools schedule against the section rather than the whole layer.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 carried classes (headline) | n = 1; Spec ℂ, n = 2; ℙ¹, n ≥ 3 | n = 1: cochains are 0, only g = 1 carries. ℙ¹: [curv S] = −1 mod n (RGTC §2.7 Checks), so the class carried is +1 = c₁^ζ(O(1)); with ζ(c) = g it would be −1 | holds | none |
| 0.2 Brauer images, Chern classes | Spec ℝ, n = 2; ℙ¹ | Quaternion g: x ≠ 0, exp_ζ x ≠ 0, so g is no curvature. ℙ¹: curv S is a curvature carrying c₁^ζ(O(1)) ≠ 0, so (b) needs T^n = 1 | holds | none |
| 0.3 pair classes (headline) | Z = ∅; Z = X; panel, Z = D | Z = ∅: the subcomplex is everything, giving 0.1. Z = X: H²(X, X) = 0, subcomplex 0, only g = 1. D_m has the space of D, so g restricts to 1 on D_m | holds | none |
| 0.4 (sampled) | Lean br_zero_generic; line with infinitely many origins | Lean: k algebraically closed, SchFT, Smooth, IsIntegral, (n : k) ≠ 0, GenericLine ⇒ expU z 2 x = 0, matching the README. The ∞-origin line is not quasi-compact, so excluded | holds; Check tests nothing | C06 |
| 0.7 (sampled) | Spec ℝ, n = 2; n = 1 | X is its own generic point, and the quaternion g has no generic line, so the hypothesis fails. n = 1: x = 0. TBHP §3.1 gives injectivity for noetherian regular integral X | holds | none |
| 2.1 (sampled) | Lean Templates/Covers; z = 0; r = 0 | Lean: a, b > 0, size ≤ limit, b·a ≤ limit, models tame (c, b·a); proxy tame (c, a), e copies hit a copies, IterExt b, hits model_i. z = 0: no index | holds | none |
| 2.3 (sampled) | p = 2, n = 3; 𝔽̄₂ against 𝔽₂(s); g restricted to D ≠ 1 | q = 2: 4 ≡ 1; q = 1: 2 ≢ 1. Rank of F₁: 2³ = 8 against 2⁴ = 16. If g ≠ 1 on D, no G′ is neutral on C. Lean multiplicity is card I·(p^q)³ | holds (row F11) | none |
| 3.2 (sampled) | Lean DilateLaws; constant family | The four fields match: regular; corner; positive (0 < m < s, deg A > 0); negative (deg A < −m·deg Δ, sections subsingleton). For Δ = O_C, negative asks deg A < 0 | holds | none |
| 5.1 (sampled) | Lean Supports; setup bounds | small: acyclic with dim Γ ≤ r(d(s − j) + q.c); lift: Σl ≤ d(s − j) − q.c. d(s − j) > 12P ≥ q.c because s − j > 6P and d ≥ 2 | holds | none |
| 5.2 | conic panel, d = 4, χ(O_D) = 1 | margin 2; cost(3) = 14, cost(1) = 6, cost(−5) = 2. Σl ≤ (s − j − c)d − margin < χ(H^(s−j−c)) = 1 + (s − j − c)d | holds | none |
| 5.3 codes of good modules (headline) | M = 0; m = 2, B = 3, r = 1 | The zero code is good of rank 0. Corner basis 1, t, t², x, xt, xt²: dimension 6, not 12. Lean Good.code [Extraction] has the same hypotheses | holds | none |
| 7.2 (sampled) | Lean Gabber.many; Spec ℝ | Lean: IsNoetherian, krullDim < ⊤, ample, finite ι, g^n = 1 ⇒ ∃ r > 0 and a TB (Fin r) of charge g_i, as in the README. Quaternions: r ∈ {2, 4, …} | holds; its Check misapplies V | C04 |
| 7.3 (sampled) | Lean Packet fields | n > 0, p coprime to n, travel from (D.A, D.path, D.cost), r > 0, G_i pointed, of charge g_i, g_i^n = 1, admissible at the σ_s fibres; GU is the pullback along φ, then ν | holds | none |
| 7.4 (sampled) | n = 1; n = 5, u = 2 | n = 1: α = 0, g = 1, one carrier of charge 1. Under z∘u the class carried is u⁻¹x = 3x, since 2·3 ≡ 1 mod 5. Lean packet [Gabber] matches | holds | none |
| 7.5 common rank (headline) | empty family; Spec ℝ; class not torsion | m = 0: r = 1. Quaternions: r even. For a class that is not torsion, the determinant gives r[g] = 0, so torsion is needed. Tau Ceti IsAmple includes CompactSpace | holds | none |
| 8.1 (sampled) | Lean slice_push | M quasi-coherent on D_(mp^e) with ι^*M ≅ N ⇒ slice(Fr_*M) ≅ Fr_*N, Fr affine by thickFrob_sq: same as the README | holds | none |
| 8.2 and 8.4 | κ = 0, ε = 1, deg Δ = 0 | padding 2, short 2; fading degree 0 − 2 + 1 = −1 < 0. With "+ 1" in padding: degree 0, not < 0. Inequality: (2m + B)deg Δ + 1 < ε((2m + B)κ + 2) | holds | none |
| 8.3 (sampled) | Lean interpolate/app; r = 0 | Lean padding (m + B + m)κ + 2 = (2m + B)κ + 2; route ℓ_φ^(long − short + 1); error v + 1/N + 1/N. r = 0: codimension bound 0 ≤ 0 | holds | none |
| 9.1 (sampled) | Lean Stable | Lean fields: fibre code rank r(p^e)², slice code rank j·r(p^e)³, Iter with j·p^e copies, matching the README | holds | none |
| 9.3 (sampled) | Lean project_code | ν^*M ≅ N gives a morphism code_A(Fr_*M) → code_U(Fr_*N) with bijective corner maps, as in the README | holds | none |
| 9.5 | J = m = A = P = 1 | a = (1 + 1)¹ = 2; ceiling 2·(1·2·1) = 4 = λ(jλP²) at λ = 2, j = 1. Lean ceiling a·(j·a·P²) | holds | none |
| 10.1 (sampled) | Lean Channel; 𝔽₄ with σ Frobenius | Lean fields read/surj/ker/scalar/mon match. read(ωv) = ω²·read(v) ≠ ω·read(v) | holds | none |
| 10.4 (sampled) | Lean HitsCarrier/output; k = K(s), char 2 | Lean: card M = r·p^(2e); output: P = p^a, σc = c^P, good of rank r(p^e)², App 1/N ⇒ hit at e + a. Imperfect k: rank 8r ≠ 4r, so hits are vacuous | holds (row F02) | none |
| 10.5 | RGTC II §15.2 and its Conventions | Hits are defined for π smooth and [k : k^p] finite, with ρ_e = p^(2e) for k perfect. A push is any neutral bundle of class f_*[E], so E ≅ F makes E a push | holds | none |
| 11.1 | d = 2, c = 0, h = 1, l = 14, N = 1 | target 522. p = 2: ⌊log⌋ = 9, b = 1024 > 522 (and 512 < 522 fails). p = 3: b = 729, P = 531441 | holds | none |
| 12.1 compression (headline) | n = 1; error budget | n = 1: one calm bundle of charge 1. Budget 5 + 2 + 1 + 1 = 9 steps of 1/(9N), totalling 1/N. Lean Compression: 0 < n, coprime, Sufficient, as in the README | holds | none |
| 12.2 (headline) | A independent of n and packet | A comes from 11.1(ii) at c and A₀ of Avail(k) on (S, R_S, L). J = padding·(m(ds + q.c) + 1) depends on q and κ only | holds | none |
| EC §F.9 (addition) | Z = ∅; Z = X; A = 𝔾_m at a point of a curve | Z = ∅: AMAG §4.20. Z = X: j_! = 0, H² = 0. Stalk of i⁻¹𝔾_m = (O^sh)^×, not the residue field's units. Fibre H¹(Z)/H¹(X), as the exact sequence says | holds | none |
| HRPO §2.30 (addition) | ℙ¹, E = O ⊕ O(2); Spec k[t], F = ⊕O | h⁰(End E) = 1 + 1 + 3 + 0 = 5 against 4 for Mat₂(O). (t^(−i))_i ∉ (∏k[t])[1/t], so Hom is not quasi-coherent | holds | none |
| PFC §7.16 (addition) | Spec ℝ quaternions; m = 0; class not torsion | R = {2, 4, …}; neutral gerbe R = ℕ≥1; m = 0: r = 1. For a class that is not torsion, the class of End(E) would be killed by r | holds | none |
| SSF §2.26 (addition) | ℙ², D a line, n = 2 | O_(2D) has layers O_D and O_D(−1). Pushforward of O_D: ker x = O_D ≠ x·O_D = 0 | holds | none |
| SSF §3.9 (addition) | ℙ¹ with O(1); two lines; u = 0 | χ(O(n)) = 1 + n. O_(L₁): 1 + n against 1 + 2n with r = 1. u = 0: infinite-dimensional quotient. u a uniformiser, l = 2: h⁰ = 2 = dimension | holds | none |
| description | location of RankTestsAndBlockApproximationPartII; Suggested.lean | RankTestsAndBlockApproximationPartII: board package only, absent from the merge-order paragraph. Suggested.lean declares nothing and elaborates with no output | text wrong | C01, C05 |
| Scope, the formal library's common-rank route | GabberTheorem/Power.lean, Convolution.lean | cyclic families of tensor powers and flows on convolution; no K-theory | text wrong | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | RankGapsOnThickCrosses §§2.1, 2.2, 2.7 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 0.1 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | yes (#7685 head (§0.34, §2.27)) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 0.1 | TwistedBundlesAndHermitianPencils Conventions (iii) | yes (#7673 head) | yes | root data (Conv. (iii)), Kummer c₁ (§1.1), generic-point injectivity for regular noetherian integral X (§3.1), pairs (§4.3), curve-zero (§4.4) |
| 0.2 | RankGapsOnThickCrosses §§2.1, 2.2, 2.7 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 0.2 | TwistedBundlesAndHermitianPencils §1.1 | yes (#7673 head) | yes | root data (Conv. (iii)), Kummer c₁ (§1.1), generic-point injectivity for regular noetherian integral X (§3.1), pairs (§4.3), curve-zero (§4.4) |
| 0.3 | TwistedBundlesAndHermitianPencils §4.3 | yes (#7673 head) | yes | root data (Conv. (iii)), Kummer c₁ (§1.1), generic-point injectivity for regular noetherian integral X (§3.1), pairs (§4.3), curve-zero (§4.4) |
| 0.3 | EtaleCohomologyFoundations §0.7 | yes (main) | yes | 0.7 j_! and open–closed sequence; F.0.4 topological invariance; F.9 relative classification (added) |
| 0.3 | RankGapsOnThickCrosses §2.2 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 0.4 | RankGapsOnThickCrosses §2.2 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 0.5 | RankGapsOnThickCrosses §§2.1, 2.2, 2.3, 2.7 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 0.5 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3, 4.20 | yes (main) | yes | 4.1 gerbes, 4.2 bandings, 4.3 neutralisations and classification, 4.20 derived classification on any site |
| 0.5 | HeightsRationalPointsAndObstructions §§2.6a, 2.30 | yes (main; addition here) | yes | 2.6a μ_n-twisted modules over noetherian X; 2.30 (added) 𝔾_m-twisted modules on any X |
| 0.5 | SchemeAndStackFoundations §2.11 | yes (main) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 0.6 | RankGapsOnThickCrosses §2.7 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 0.6 | AlgebraicModuliForArithmeticGeometry §4.20 | yes (main) | yes | 4.1 gerbes, 4.2 bandings, 4.3 neutralisations and classification, 4.20 derived classification on any site |
| 0.6 | EtaleCohomologyFoundations §§F.0.4, F.9 | yes (main; addition here) | yes | 0.7 j_! and open–closed sequence; F.0.4 topological invariance; F.9 relative classification (added) |
| 0.7 | RankGapsOnThickCrosses §§2.2, 2.7 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 0.7 | TwistedBundlesAndHermitianPencils §3.1 | yes (#7673 head) | yes | root data (Conv. (iii)), Kummer c₁ (§1.1), generic-point injectivity for regular noetherian integral X (§3.1), pairs (§4.3), curve-zero (§4.4) |
| 1.1 | RankGapsOnThickCrosses §§1.1, 1.2 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 1.1 | SchemeAndStackFoundations §2.26 | yes (main; §§2.26/3.9 added here) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 2.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 2.2 | RankGapsOnThickCrosses §§1.1, 2.2, 2.3 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 2.3 | RankGapsOnThickCrosses §§2.3, 2.8 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 2.3 | SchemeAndStackFoundations §0.29, SchemeAndStackFoundations Layer 0 | yes (#7685 head (§0.34, §2.27)) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 2.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 2.4 | RankGapsOnThickCrosses §1.2 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 2.4 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | yes (#7915 head) | yes | Conventions (i): line bundle trivial along a closed subscheme |
| 2.4 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 3.1 | RankGapsOnThickCrosses §1.2 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 3.1 | SchemeAndStackFoundations §0.29, SchemeAndStackFoundations Layer 0 | yes (#7685 head (§0.34, §2.27)) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 3.2 | RankGapsOnThickCrosses §1.1 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 3.2 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 3.2 | SchemeAndStackFoundations §3.3, SchemeAndStackFoundations Layer 0 | yes (#7685 head (§0.34, §2.27)) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 4.1 | RankTestsAndBlockApproximationPartII 3.1 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 4.1 | RankTestsAndBlockApproximationPartII 3.2 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 4.1 | RankTestsAndBlockApproximationPartII 3.3 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 4.2 | RankTestsAndBlockApproximationPartII 2.1 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 4.2 | RankTestsAndBlockApproximationPartII 3.2 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 4.2 | RankTestsAndBlockApproximationPartII 3.3 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 4.2 | SchemeAndStackFoundations §§0.4, 2.6 | yes (main) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 4.3 | RankGapsOnThickCrosses §§1.1, 1.2 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 4.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 5.1 | RankTestsAndBlockApproximationPartII 3.1 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 5.2 | RankGapsOnThickCrosses §1.2 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 5.2 | RankTestsAndBlockApproximationPartII 3.1 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 5.2 | SchemeAndStackFoundations §§2.6, 3.3, 3.9 | yes (main; §§2.26/3.9 added here) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 5.3 | RankGapsOnThickCrosses §1.2 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 5.3 | RankTestsAndBlockApproximationPartII 2.1 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 5.3 | RankTestsAndBlockApproximationPartII 3.2 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 5.3 | RankTestsAndBlockApproximationPartII 4.1 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 5.3 | WeightedBlowUps §6.2 | yes (main) | yes | monomial ideals along regular parameters: O/(x^m,t^B) filtered by k·x^a t^b |
| 5.3 | SchemeAndStackFoundations §§2.6, 2.26 | yes (main; §§2.26/3.9 added here) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 6.1 | RankTestsAndBlockApproximationPartII 3.2 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 6.2 | RankTestsAndBlockApproximationPartII 4.4 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 6.3 | RankTestsAndBlockApproximationPartII 3.3 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 6.3 | RankTestsAndBlockApproximationPartII 3.5 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 6.3 | RankTestsAndBlockApproximationPartII 4.3 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 6.3 | RankTestsAndBlockApproximationPartII 4.4 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 6.3 | RankTestsAndBlockApproximationPartII 6.5 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 6.3 | RankTestsAndBlockApproximation §§1.1, 1.2, 1.3 | yes (#7661 head) | yes | tuples, nearness (δ≥1: equal dimensions suffice), approximability rules |
| 7.1 | RankGapsOnThickCrosses §§2.3, 2.8 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 7.1 | SchemeAndStackFoundations §0.29, SchemeAndStackFoundations Layer 0 | yes (#7685 head (§0.34, §2.27)) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4, 24.1 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 7.3 | RankGapsOnThickCrosses §2.3 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4, 24.1, 24.2 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 7.4 | TwistedBundlesAndHermitianPencils §§4.3, 4.4 | yes (#7673 head) | yes | root data (Conv. (iii)), Kummer c₁ (§1.1), generic-point injectivity for regular noetherian integral X (§3.1), pairs (§4.3), curve-zero (§4.4) |
| 7.5 | PurityForFlatCohomology §§7.10, 7.16 | yes (main; addition here) | yes | 7.10 Br≅H²_tors for X with ample sheaf (qc, separated); 7.16 (added) common rank, clause (b) |
| 7.5 | HeightsRationalPointsAndObstructions §2.30 | yes (main; addition here) | yes | 2.6a μ_n-twisted modules over noetherian X; 2.30 (added) 𝔾_m-twisted modules on any X |
| 7.5 | AlgebraicModuliForArithmeticGeometry §4.3 | yes (main) | yes | 4.1 gerbes, 4.2 bandings, 4.3 neutralisations and classification, 4.20 derived classification on any site |
| 7.5 | RankGapsOnThickCrosses §2.3 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 8.1 | TwistedBundlesAndHermitianPencilsPartIII §§20.1, 20.2, 20.3 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 8.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings, fibres) | yes (#7685 head (§0.34, §2.27)) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.3, 20.4 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 8.2 | RankTestsAndBlockApproximationPartII 3.1 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 8.3 | RankTestsAndBlockApproximationPartII 3.4 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 8.3 | RankTestsAndBlockApproximationPartII 3.5 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 8.3 | RankTestsAndBlockApproximationPartII 4.3 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 8.3 | RankTestsAndBlockApproximation §§1.2, 1.3 | yes (#7661 head) | yes | tuples, nearness (δ≥1: equal dimensions suffice), approximability rules |
| 8.3 | SchemeAndStackFoundations §§2.6, 2.26 | yes (main; §§2.26/3.9 added here) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIII §20.4 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 8.4 | SchemeAndStackFoundations §3.3 | yes (main) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 9.1 | RankTestsAndBlockApproximationPartII 4.4 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 9.2 | TwistedBundlesAndHermitianPencilsPartIII §20.3 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 9.2 | RankGapsOnThickCrosses §2.3 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 9.3 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 9.3 | SchemeAndStackFoundations §0.29 | yes (main) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 9.3 | RankGapsOnThickCrosses §1.2 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 9.4 | RankTestsAndBlockApproximationPartII 3.5 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 9.4 | RankTestsAndBlockApproximationPartII 6.5 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 10.1 | RankTestsAndBlockApproximationPartII 2.1 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 10.1 | RankTestsAndBlockApproximationPartII 3.2 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 10.1 | RankGapsOnThickCrosses §1.2 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 10.2 | RankGapsOnThickCrosses §1.2 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 10.2 | RankGapsOnThickCrossesPartII §15.2 | yes (#7710 head) | yes | §15.1 pushes, V(F)=f_*V(E); §15.2 letters, frames, hits/compressed only for π smooth, [k:k^p] finite |
| 10.3 | RankTestsAndBlockApproximationPartII 3.4 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 10.3 | RankTestsAndBlockApproximation §1.1 | yes (#7661 head) | yes | tuples, nearness (δ≥1: equal dimensions suffice), approximability rules |
| 10.3 | RankGapsOnThickCrosses §2.3 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 10.3 | RankGapsOnThickCrossesPartII §15.2 | yes (#7710 head) | yes | §15.1 pushes, V(F)=f_*V(E); §15.2 letters, frames, hits/compressed only for π smooth, [k:k^p] finite |
| 10.3 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings, fibres) | yes (#7685 head (§0.34, §2.27)) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| 10.4 | RankTestsAndBlockApproximationPartII 3.5 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 10.4 | RankTestsAndBlockApproximation §§1.1, 1.3 | yes (#7661 head) | yes | tuples, nearness (δ≥1: equal dimensions suffice), approximability rules |
| 10.4 | RankGapsOnThickCrossesPartII §15.2 | yes (#7710 head) | yes | §15.1 pushes, V(F)=f_*V(E); §15.2 letters, frames, hits/compressed only for π smooth, [k:k^p] finite |
| 10.4 | RankGapsOnThickCrosses §2.3 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 10.5 | RankGapsOnThickCrossesPartII §§15.1, 15.2 | yes (#7710 head) | yes | §15.1 pushes, V(F)=f_*V(E); §15.2 letters, frames, hits/compressed only for π smooth, [k:k^p] finite |
| 10.5 | RankGapsOnThickCrosses §2.3 | yes (#7685 head) | yes | flags, panels, marks (§§1.1–1.2); cochain rings, Gerb, curv=∂⁻¹, twisted bundles, V(A) (§§2.1–2.3); bridge §2.7(i)–(iii); (L2), calm §2.8 |
| 11.1 | RankTestsAndBlockApproximationPartII 3.1 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| 12.1 | RankGapsOnThickCrossesPartII §15.2 | yes (#7710 head) | yes | §15.1 pushes, V(F)=f_*V(E); §15.2 letters, frames, hits/compressed only for π smooth, [k:k^p] finite |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIII §§24.1, 24.2 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 12.1 | TwistedBundlesAndHermitianPencils §4.4 | yes (#7673 head) | yes | root data (Conv. (iii)), Kummer c₁ (§1.1), generic-point injectivity for regular noetherian integral X (§3.1), pairs (§4.3), curve-zero (§4.4) |
| 12.2 | RankGapsOnThickCrossesPartII §15.2 | yes (#7710 head) | yes | §15.1 pushes, V(F)=f_*V(E); §15.2 letters, frames, hits/compressed only for π smooth, [k:k^p] finite |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | yes (#8113 head) | yes | paths, jets, dilated families with ample bundle and H⊗H_x⁻¹≅π*Δ, evaluations, travels deg Δ≤κe, deformation data, sufficiency |
| 12.2 | RankTestsAndBlockApproximationPartII 6.4 | yes (board design) | yes | corners/laws (2.1), setups with d(s−j)>12P≥c (3.1), codes, Iter, framing, agreement, extractors (3.2–3.5), 4.1–4.4, 6.4 (#k≥2d), 6.5 |
| EC §F.9 (addition) | AlgebraicModuliForArithmeticGeometry §4.20 | yes (main) | yes | 4.1 gerbes, 4.2 bandings, 4.3 neutralisations and classification, 4.20 derived classification on any site |
| EC §F.9 (addition) | SchemeAndStackFoundations §2.11 | yes (main) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| HRPO §2.30 (addition) | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3, 4.20 | yes (main) | yes | 4.1 gerbes, 4.2 bandings, 4.3 neutralisations and classification, 4.20 derived classification on any site |
| HRPO §2.30 (addition) | SchemeAndStackFoundations §2.22 | yes (main) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |
| PFC §7.16 (addition) | HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes) | yes (main; addition here) | yes | 2.6a μ_n-twisted modules over noetherian X; 2.30 (added) 𝔾_m-twisted modules on any X |
| PFC §7.16 (addition) | AlgebraicModuliForArithmeticGeometry §§4.3, 4.20 | yes (main) | yes | 4.1 gerbes, 4.2 bandings, 4.3 neutralisations and classification, 4.20 derived classification on any site |
| PFC §7.16 (addition) | SchemeAndStackFoundations §2.22 | yes (main) | yes | 0.4, 0.29, 2.6, 2.11 (finite_pushforward_exact), 2.22 (splitting gerbe, toH2), 3.3; #7685 adds 0.34 (a),(b),(e) and 2.27 Godement |

- Source locators checked against the text: the 15 sampled targets against OAI26lib at commit 25d68c0. I read 27 files: Gerbes (AbsClass, GenericClass, Carries, HasClass), FinitelyGeneratedFields/Generic, HermitianEndpoint (Catalog, Spec, Frob, DilateSpec, DilateProof), JetCompression (PanelCode, Packet, SheafCodes/Base, Square, Interpolate, Signal, Tube, Boundary, Synthesis, Project, Channel, Output, Spec, Proof), GabberTheorem (Statement, TwistedVectorBundles, Power, Convolution), Assembly/TateSurface. I also checked OAI26TCD Definitions 3.2–3.6 (pp. 19–20), Theorem 3.11 (p. 21) and the §§10–11 items (pp. 48–55) against the page markers.
- Library declarations opened at the pins (`#check`, all found): `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`, `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`, `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`, `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`, `AlgebraicGeometry.Scheme.IdealSheafData.eulerCharBelow_sub_tensor_sheaf`, `AlgebraicGeometry.Scheme.Modules.eulerCharBelow_tensor_of_finite_support`, `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple` (includes `CompactSpace`), `TauCeti.AlgebraicGeometry.InvertibleSheaf`, `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, `QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last`, `Submodule.le_of_le_smul_of_le_jacobson`, `Nat.ModEq.pow_totient`, `iterateFrobeniusEquiv`, `Nat.lt_pow_succ_log_self`, `Nat.pow_log_le_self`, `AlgebraicGeometry.Scheme.Modules`, `AlgebraicGeometry.Scheme.smallEtaleTopology`. Tau Ceti's Godement resolution is only on topological spaces (Topology/Sheaves/Godement), as the docstring says.
- Cross-roadmap citations resolved: 121 *Needs:* citations (table above). RankGapsOnThickCrosses, its Part II, TwistedBundlesAndHermitianPencils, its Parts II and III, RankTestsAndBlockApproximation and DivisorClassesOnSurfacesOverFiniteFields were read at their open heads; RankTestsAndBlockApproximationPartII at its board design; SchemeAndStackFoundations, EtaleCohomologyFoundations, AlgebraicModuliForArithmeticGeometry, HeightsRationalPointsAndObstructions, PurityForFlatCohomology and WeightedBlowUps on main, with this pull request's additions.
- Supplier additions reviewed as changes: EtaleCohomologyFoundations §F.9, HeightsRationalPointsAndObstructions §2.30, PurityForFlatCohomology §7.16, SchemeAndStackFoundations §§2.26 and 3.9. Each is general, belongs to its layer and is not stated elsewhere; #7685's SchemeAndStackFoundations §2.28 covers vector bundles only, and DivisorClassesOnSurfacesOverFiniteFields §8.1 is the μ_n, 𝔽̄_p case of §F.9. No list lines were added, and no new roadmap-level cycle arises (AlgebraicModuliForArithmeticGeometry cites neither EtaleCohomologyFoundations nor HeightsRationalPointsAndObstructions; HeightsRationalPointsAndObstructions does not cite PurityForFlatCohomology).
- Automatic checks: the full gate passed (every check 0). The dependency check output was "depcheck: 92 roadmaps, 388 edges, 0 problem(s)". The section check output was "sections: 0 finding(s) … (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED … block)".
- Elaboration: `lake env lean` on `TauCetiRoadmap/TwistedBundlesAndHermitianPencilsPartIV/Suggested.lean` gives no output. The file declares nothing, so there are no signatures to `#check` and no one-tactic probe to run. Its docstring's reasons for each headline (Gerb(X), twisted bundles, panels and codes absent at the pins) hold, and no roadmap on main declares these carriers.
- Parser probe: in a copy of the roadmap tree with RankTestsAndBlockApproximationPartII's README added, the content repository's parser reads every unsigned "RankTestsAndBlockApproximationPartII 3.x" citation as that roadmap's section (N01). Without it, the parser reads none of them, which is why no automatic check sees that dependency (C01).
- Beyond the filed text: 0.5 (moved from filed §7(b′)), 0.6, 0.7, 7.5 (the general form of 7.2), 10.5, the geometric form of 12.1, and the unfiled supplier section EtaleCohomologyFoundations §F.9; all are reviewed above.

Downstream use: Comp(k) from the four named statements (12.1), 11 clauses: k algebraically closed of char p → Mathlib `IsAlgClosed`, `CharP`; panel U → RankGapsOnThickCrosses §1.2; deformation data D → TwistedBundlesAndHermitianPencilsPartIII §24.1; n prime to p with D sufficient → TwistedBundlesAndHermitianPencilsPartIII §24.2; root datum z → TwistedBundlesAndHermitianPencils Conventions (iii); curve-zero α ∈ H²(U.X, D_U; ℤ/n) → TwistedBundlesAndHermitianPencils §§4.3–4.4; g carrying c_D·α → RankGapsOnThickCrosses §2.2 and 0.3; G_i of index [r] and charge g^i → RankGapsOnThickCrosses §2.3; compressed through modules → 10.4 (letters and frames from RankGapsOnThickCrossesPartII §15.2, repertoires and App from RankTestsAndBlockApproximation §§1.1, 1.3); geometric form → RankGapsOnThickCrossesPartII §15.2 through 10.5; hypotheses → 2.4, 3.1, 3.2 and Conventions (v) (RankTestsAndBlockApproximationPartII §§4.1–4.4, 6.4).

Downstream use: common rank 7.5, 4 clauses: X with an ample invertible sheaf → Tau Ceti `LineBundleClass.IsAmple`; g_i ∈ Gerb(X) torsion → RankGapsOnThickCrosses §2.2; twisted bundle of index [r] and charge g_i → RankGapsOnThickCrosses §2.3; route → 0.5, PurityForFlatCohomology §7.16(b), HeightsRationalPointsAndObstructions §2.30.

Downstream use: the sections Part V is planned to cite (0.3, 0.4, 0.7, 1.1, 1.2, 2.1–2.4, 3.1, 3.2, 12.1) each carry a full statement here. In Lean, none is statable, because Gerb(X), twisted bundles, panels and paths are absent at the pins.

Overlap check: read RankGapsOnThickCrosses, TwistedBundlesAndHermitianPencilsPartIII, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartII and TwistedBundlesAndHermitianPencils (no roadmap on main was listed). Shared objects and owners:
- the μ_n-gerbe 𝒢_g and twisted bundles: RankGapsOnThickCrosses §§2.3, 2.7, cited here; 0.5 is the 𝔾_m-gerbe, which it does not state;
- hits and compressed families: RankGapsOnThickCrossesPartII §15.2, cited; 10.4 is the formal library's through-modules variant, compared in 10.5;
- carried classes, pair classes, codes of sheaves and compression: this roadmap, as the scopes of TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII and RankTestsAndBlockApproximationPartII all place them.

Filed text: 14 sections compared (the scope, statuses and ownership paragraphs, Conventions, §§1–13 and the end goal of board issue 40792); departures: none. The rows `corrected: F02` (§§10(d), 12), `corrected: F11` (§2(c)) and `corrected: C04` (§5's addition, clause (2)) were checked against their findings: RankGapsOnThickCrossesPartII §15.2 defines hits only for π smooth; a module of a non-neutral restriction is unspecified; with u = 0 the quotient is infinite-dimensional. Part I §6 follows TwistedBundlesAndHermitianPencils's scope to Layer 0 here; "pointed" is "calm".

Source independence: 16 passages compared with 2 sources (13 against OAI26lib docstrings and definitions, 3 against OAI26TCD Definitions 3.3 and 3.5 and Theorem 3.11), none shared beyond formulas and forced hypothesis lists; largest share OAI26lib, 42 of about 57 locators; contents compared with OAI26lib's module tree (Gerbes, HermitianEndpoint, JetCompression, GabberTheorem): the layer order is the one the *Needs:* lines force (codes need Layer 1, synthesis needs codes, output needs synthesis), and the source has no linear table of contents: independent.

Research link: 12.1 is the compression input of the formal exclusion term in OpenAI's (2026) formal proof of the Tate conjecture for divisors over finite fields (OAI26lib, Assembly/TateSurface.lean; OAI26TCD Theorem 3.11 is its manuscript counterpart), which DivisorClassesOnSurfacesOverFiniteFields carries to function-field BSD; this rests on the README Summary and the source files I read.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection”) meets published mathematics, personal mathematics and importance and fit: carried classes, codes of good modules, common rank (form 7.2) and compression are declarations of OAI26lib at 25d68c0 that I opened (Gerbes/AbsClass, JetCompression/PanelCode, GabberTheorem/Statement, JetCompression/Spec); field algebraic geometry; no source author matches CBirkbeck; 7.5's generality rests on PurityForFlatCohomology §7.10.

## Not verifiable

- RankTestsAndBlockApproximationPartII's package README is on its board pull request and not available here. Its sections 2.1, 3.1–3.5, 4.1–4.4, 6.4 and 6.5 were checked against the design README on the board.
- The venues of [dJ02] and [CS24], on which PurityForFlatCohomology §7.10, and so 7.5, rests: I took them from that README's references and did not open them.
- OAI26TCD Lemma 12.1, displays (12.1)–(12.2) and §§12.2–12.3 (the last rows of the comparison table): outside the sample, not opened.

## Source issues

- none

## For the human reviewers

- When to merge: the codes, goodness and extraction statement this roadmap rests on are owned by RankTestsAndBlockApproximationPartII, a board package with no content pull request. This pull request can merge only after that roadmap does (README Conventions (v); merge-order paragraph).
