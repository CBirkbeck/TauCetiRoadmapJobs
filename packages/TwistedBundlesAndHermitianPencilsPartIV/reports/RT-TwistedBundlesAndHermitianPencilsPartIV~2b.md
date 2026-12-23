<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43507#issuecomment-7986525346 -->
Red team round 2 pass b (claude) of 080f026

Verdict: accepted

**Source independence:** 25 passages compared with 2 sources (14 printed locators of OAI26TCD; 11 files of OAI26lib: JetCompression/Spec.lean, Proof.lean, PanelCode.lean, Support.lean, Good.lean and SheafCodes/Interpolate.lean, HermitianEndpoint/Spec.lean and Catalog.lean, GabberTheorem/Statement.lean, SurfaceFlags/Fit.lean and Interpolate.lean), none shared beyond formulas and declaration names; largest share OAI26lib, 45 of 46 Locator lines; contents compared with the folders of OAI26lib (a code library with no table of contents; Layer 0 draws on Gerbes, Layer 1 on HermitianEndpoint, CoherentSheaves and SurfaceFlags, Layers 2–4 on JetCompression with GabberTheorem inside Layer 3) and with Sections 10–12 of OAI26TCD, whose order the comparison table in Scope shows is not followed: independent; the order of the layers is forced by the Needs lines (codes need modules, 4.1 ← 1.1; carriers need codes, 9.1 ← 5.3 and 6.2; the output needs synthesis, 12.2 ← 9.5).

**Research link:** 12.1 is the compression input of the exclusion statement from which TwistedBundlesAndHermitianPencils deduces the Tate conjecture for divisors on surfaces over finite fields (OpenAI 2026, manuscript Theorem 3.11 and formal library); 7.5 applies the Brauer comparison of Gabber and de Jong (de Jong 2002, as PurityForFlatCohomology §7.10 cites it). Rests on the README Summary and the sources opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines 0.1–0.3, 5.3, 7.2 and 12.1 are declarations of the OpenAI collection (openai/math, lean/OAI, opened at commit 25d68c0; not refereed). Field: algebraic geometry. No source author matches the pull request's author. Fit: input of TwistedBundlesAndHermitianPencils §4.5.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Second round. Every finding and correction of round 1 that asked for an edit is repaired at this head, and no repair introduced an error. The full pass was made again: all 46 sections, the five units added to suppliers and the acceptance test were read whole; the statements were recomputed on their boundary cases; the supplier sections were opened at main or at their open heads; the definitions were set beside the formal library's declarations. I found no false statement, no false Check, no unowned input and no departure from the filed text. Three format notes, none blocking.

Source independence: 25 passages compared with 2 sources (14 printed locators of OAI26TCD; 11 files of OAI26lib: JetCompression/Spec.lean, Proof.lean, PanelCode.lean, Support.lean, Good.lean and SheafCodes/Interpolate.lean, HermitianEndpoint/Spec.lean and Catalog.lean, GabberTheorem/Statement.lean, SurfaceFlags/Fit.lean and Interpolate.lean), none shared beyond formulas and declaration names; largest share OAI26lib, 45 of 46 Locator lines; contents compared with the folders of OAI26lib (a code library with no table of contents; Layer 0 draws on Gerbes, Layer 1 on HermitianEndpoint, CoherentSheaves and SurfaceFlags, Layers 2–4 on JetCompression with GabberTheorem inside Layer 3) and with Sections 10–12 of OAI26TCD, whose order the comparison table in Scope shows is not followed: independent; the order of the layers is forced by the Needs lines (codes need modules, 4.1 ← 1.1; carriers need codes, 9.1 ← 5.3 and 6.2; the output needs synthesis, 12.2 ← 9.5).

Research link: 12.1 is the compression input of the exclusion statement from which TwistedBundlesAndHermitianPencils deduces the Tate conjecture for divisors on surfaces over finite fields (OpenAI 2026, manuscript Theorem 3.11 and formal library); 7.5 applies the Brauer comparison of Gabber and de Jong (de Jong 2002, as PurityForFlatCohomology §7.10 cites it). Rests on the README Summary and the sources opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines 0.1–0.3, 5.3, 7.2 and 12.1 are declarations of the OpenAI collection (openai/math, lean/OAI, opened at commit 25d68c0; not refereed). Field: algebraic geometry. No source author matches the pull request's author. Fit: input of TwistedBundlesAndHermitianPencils §4.5.

## Round 1, finding by finding

**Pass a, F01 (P1), the supplier RankTestsAndBlockApproximationPartII — settled as not actionable; the reason holds, and the facts have moved.** The repair's reason is that holding the package is a staging decision and that restating the definitions here would give the objects two owners against the filed text, which names that roadmap as their owner. That reason is right, and I do not raise the finding again. What has changed since round 1: that roadmap now has a package on the board, under review on its own branch, whose merge-order line stands before this roadmap's. I read its README there. The sections cited here exist under the cited numbers (2.1, 3.1–3.5, 4.1–4.4, 6.4, 6.5) and state what is used; the table of citations below has a row for each. The citations stay unsigned at this head ("*Needs:* RankTestsAndBlockApproximationPartII 3.1, RankTestsAndBlockApproximationPartII 3.2 and RankTestsAndBlockApproximationPartII 3.3", 4.1), as the repair says, and the signs are owed when that roadmap reaches a content pull request, or at the port (N02 below).

**Pass a, F02 = pass b, C01 (the signs on TwistedBundlesAndHermitianPencilsPartIII) — repaired.** For example "*Needs:* §§2.2 and 7.1; TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4 and 24.1; RankGapsOnThickCrosses §2.3" (7.3). No unsigned citation of Part III is left on a `*Needs:*` line or in a Dependencies paragraph (searched for the roadmap's name followed by a digit: none), and the section check now reads Part III at its open head (output below).

**Pass a, C01 (which clauses of the extraction statement 5.3 and 6.2 use) — repaired, differently and rightly.** The filed hypothesis stays, and the statements say what the routes use: "Of Extract(k) the route uses clause (i) alone, goodness from layers, which that roadmap proves over every field" (5.3); "Of Extract(k) the route uses clauses (i) and (iv) alone" (6.2); "(only its first clause, goodness from layers, is used)" (Summary). I followed both routes again: 5.3 ends "good of rank r by clause (i)"; 6.2 uses 5.3, 4.2(ii)–(iii) and clause (iv). True.

**Pass a, C02 = pass b, C02 (the Locator of 0.4) — repaired.** "OAI26lib, Gerbes/GenericClass.lean (br_zero_generic), stated under the class Fld.Generic of FinitelyGeneratedFields/Generic.lean, the injectivity at the generic point that TwistedBundlesAndHermitianPencils §3.1 states, taken as a hypothesis; the class is closed by Fld.Generic.functionBSD in Assembly/TateSurface.lean."

**Pass a, C03 = pass b, C03 (the sentence on EtaleCohomologyFoundations) — repaired.** "and the added section cites AlgebraicModuliForArithmeticGeometry §4.20 for gerbes and their classes"; the unit's needs line cites exactly that section.

**Pass a, C04 (the first Check of 6.3) — repaired.** "a tuple is approximable with error e ≥ 1 as soon as some tuple of the same dimension is approximable with error e − 1, any two tuples of equal dimension being 1-near with S = 0". Recomputed against RankTestsAndBlockApproximation §§1.2 and 1.3 at its open head: with S = 0 the condition dim V ≤ 0 + 1·dim V holds, and the near rule of §1.3 passes error e − 1 to every error ≥ e. True.

**Pass b, C04 (the unit for HeightsRationalPointsAndObstructions) — repaired.** The unit defines a quasi-coherent module on the gerbe over the small étale site ("assigns to every object T of 𝒢 over an étale X-scheme U a quasi-coherent module F(T) on U, and to every morphism … an isomorphism from the pullback of F(T′) to F(T), compatibly with composition") and its route uses "étale descent on X in place of the flat presentation". No étale presentation is claimed.

**Pass b, C05 (2.4 and "trivial along D") — repaired.** "*Needs:* §§2.1, 2.2 and 2.3; RankGapsOnThickCrosses §1.2; TwistedBundlesAndHermitianPencilsPartII Conventions (i); TwistedBundlesAndHermitianPencilsPartIII §20.1"; that convention defines the term at the open head.

**Pass b, N02 (two references one step off) — repaired, and the new route of 0.6(c) is right.** 6.3(ii): "Iter(code_R Q, b, code_R B) by 4.2(ii), B ⊗ H^s being an iterated extension of b copies of Q ⊗ H^s (1.2, API)", with §1.2 on the needs line. 0.6(c): "Z → Z′ is a homeomorphism, so the inclusion of Z′ in X has its image in Z, and g|_(Z′) = 1 by the fourth clause of 0.3". Checked on Z = D, Z′ = D_m of a panel: D_m has the space of D, so the clause of 0.3 applies; (L2) is not needed, and RankGapsOnThickCrosses §2.8 has left the needs of 0.6 while staying in those of 2.3 and 7.1, which use it.

**Pass b, question on 7.2 — answered.** The Locator names the closed term Gabber.functionBSD.

**Pass a, N01 = pass b, N01 (shared ids) — no edit was due; see N01 below.**

## N01 — Two ids that this package gives its additions are given to other sections by a supplier that merges first

SchemeAndStackFoundations §2.26 and HeightsRationalPointsAndObstructions §2.30 are also added by the open pull request of RankGapsOnThickCrosses (there §2.26 is the section on étale direct images along integral morphisms and §2.30 the direct images of twisted modules, which its §2.7 cites), and §2.26 by further open pull requests and board packages. The second to merge renumbers its addition and its citations.

## N02 — The citations of RankTestsAndBlockApproximationPartII on the needs lines carry no section sign

They are written "RankTestsAndBlockApproximationPartII 3.1", by the settled decision of round 1, so no tool reads the edge to that roadmap. Its package on the board keeps the cited numbers, so the repair at the port is the sign alone (`RankTestsAndBlockApproximationPartII §3.1`, `§§3.1, 3.2 and 3.3` for a list).

## N03 — 0.1 cites RankGapsOnThickCrosses §2.7 in its statement and its third Check, and its needs line lists §§2.1 and 2.2 only

The sign convention of the definition is said to be that "of RankGapsOnThickCrosses §§2.2 and 2.7", and the Check on ℙ¹ takes the class −1 mod n from the Checks of §2.7. Add §2.7 to the needs line of 0.1 (it creates no cycle: 0.2 already lists it). In the same spirit the lists of users in the contract for SchemeAndStackFoundations omit 7.1 for §0.29 and 3.2 and 5.2 for §3.3.

## Questions for the author

- none

## The adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 carried classes | n = 1; Spec ℂ, n = 2; ℙ¹, n ≥ 3 | n = 1: ℤ/1 = 0, ζ(0) = 1, so g carries a class iff g = 1. ℙ¹: [g] = −1 mod n for g = curv S (RankGapsOnThickCrosses §2.7, Checks), g = ζ(c)⁻¹ gives ζ_*[c] = +1 = c₁(O(1)); with ζ(c) = g the class would be −1 ≠ +1 for n ≥ 3 | holds; sign pinned | none |
| 0.2 (a)–(c) | Spec ℝ, n = 2; ℙ¹, n ≥ 2 | (b): c = δb gives g = ζ(δb)⁻¹ = (∂ζ(b))⁻¹ = curv ζ(b), ζ(b)^n = 1. ℙ¹: curv S is a curvature carrying c₁^ζ(O(1)) = ζ_*⁻¹(1) ≠ 0, so T^n = 1 cannot be dropped in (b). ℝ: quaternion class, exp_ζ(x) ≠ 0, no twisted line | holds | none |
| 0.3 pair classes | Z = ∅; Z = X; panel with Z = D | Z = ∅: subcomplex is everything. Z = X: j_!j^* = 0, only g = 1. h with image in Z: stalks of h⁻¹j_!j^*ℤ/n are 0, so h^*c = 0 and h^*g = 1 | holds | none |
| 0.4, 0.7 generic lines | Spec ℝ, n = 2; n = 1; line with infinitely many origins | ℝ is its own generic point and the quaternion g has no generic line: hypothesis fails, as it must. Smooth of finite type over k gives noetherian with regular local rings (`TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`, base Spec k locally noetherian regular) | holds; 0.4 is a case of 0.7 | none |
| 0.5 the 𝔾_m-gerbe | g = 1; Spec k ⊔ Spec k; automorphism ζ₃ | g = 1: objects are twisted lines of curvature 1, B𝔾_m. u : T → T′ has T′ = T·∂u, and s ↦ u·s maps sections of A·T′⁻¹ to those of A·T⁻¹; for T = T′ multiplication by t: weight +1, and ζ₃ ≠ ζ₃². Ranks (1, 2): no single index | holds | none |
| 0.6 neutralised gerbes | Z = ∅; Z = D, Z′ = D_m | class(𝒢) = [g] = −ζ_*π(x) from g = ζ(c)⁻¹; Z′ with the space of Z: image of Z′ in Z, g restricted to Z′ is 1 | holds | none |
| Conventions (iii) Frobenius | 𝔸¹, x = t; composition | F_1⁻¹{t = 0} = {t^p = 0}; Fr_(a,h) ∘ Fr_(e,hp^a) = Fr_(e+a,h) on D_(hp^(e+a)) | holds | none |
| 1.1 flat, fit, good | m = 0, 1; O_D inside D_2; conic panel | (a, b) = (0, 0): M = 0. m = 1: (1, 0) gives xM = 0, true on D. O_D on D_2: ker x = everything, x·O_D = 0, not flat to order 2. Flat over k[X]/(X^m) iff Tor₁(k[X]/X^b, M) = ker x^b / x^(m−b)M = 0 for all b. Conic: χ(O_D) = 1 ≤ 1·1·4 and not ≤ 0 | holds | none |
| 1.2 iterated extensions, hits | O_(D_2) on ℙ² | a sub O_D of O_(D_2) is killed by x, so lies in x·O_(D_2) ≅ O_D(−1); Hom(O_D, O_D(−1)) = 0 | Check true | none |
| 2.1 templates | z = 0; r = 0 | no index i, so nothing is covered; rank 0 bundle is 0 | holds | none |
| 2.2 admissible | n = 1; g = 1 | digits in {0}; T = 1, T^n = 1 = twisted line of O | holds; matches Admissible of the library (pow, pointed, root for every r prime to n) | none |
| 2.3 sampling | g restricted to D ≠ 1; g^n ≠ 1; p = 2, n = 3; k = 𝔽₂(s) | index nonempty, so a neutral restriction has charge 1 only; g′^n = 1 forces g^n = 1. 2² ≡ 1, 2 ≢ 1 mod 3. Rank of F_1 on a smooth threefold: 2³ over a perfect field, 2³·2 = 16 over 𝔽₂(s). Multiplicity: Q^(⊕e) hits E^(⊕a) with rank E = #I·p^(3q) forces e = #I·p^(3q) | holds; agrees with Samples of the library on the bundles with neutral restriction | none |
| 2.4 availability | empty family; n = 1 | nothing to sample; only g = 1 | named statement, as the class Available (c ≥ 3, limit (j + m)^A) | none |
| 3.1 push laws | product path; rank of (good) | τ a function: layers M restricted to D_m, untwisted. F_q of rank p^(2q) on a smooth surface over a perfect field, so rank r·p^(2q) | named statement | none |
| 3.2 dilation laws | constant family, A = O_C, genus > 0 | H¹ ⊇ H⁰(D_(mp^q), H^(sp^q)) ⊗ H¹(C, O_C) ≠ 0 by Künneth, so positive degree is needed | named statement | none |
| 4.1 codes | Spec k[x, t]/(x^m), one point | corner of dimension m·B; sections infinite-dimensional: laws without size. t^B = 0 and xt = tx hold in every corner M_p/t^B M_p, so x^m = 0 gives the laws (m, B) | holds | none |
| 4.2 (i)–(iv) | 0 → tO → O → k → 0 over k[t]_(t); Spec k[ε]/(ε²) → Spec k | corners of dimensions B, B, 1 and the first map has kernel t^B O/t^(B+1)O of dimension 1: not left exact. Corner map k → k[ε]/(ε²): 1 to 2 | holds; both Checks true | none |
| 4.3 nodes | mark of side Y | y/z = 0, w/z = 1: axis y; with w, t is a unit and the corner is 0 instead of r·m·B = 6 for (r, m, B) = (1, 2, 3) | holds | none |
| 5.1, 5.2 supports | conic panel; c < 0; genus ≥ 2 | s − j > 6P and d ≥ 2 give d(s − j) > 12P ≥ q.c. χ(M ⊗ H^(s−j)) = χ(M) + (s − j)rd ≤ r(cd + (s − j)d) ≤ r(d(s − j) + q.c) as cd ≤ cost(c) ≤ q.c. h⁰(H^(s−j−c)) ≥ χ(O_D) + (s − j − c)d > (s − j − c)d − margin ≥ Σ l_σ. cost(3) = 12 + 2 = 14, cost(−5) = 2. Clause (3) of the added §3.9 holds with M not free: H¹ of the image of M ⊗ A⁻¹ is a quotient of H¹(M ⊗ A⁻¹) in dimension ≤ 1 | holds; cost and margin are those of the library | none |
| 5.3 the code of a good module | r = 0; (m, B, r) = (2, 3, 1) | zero code good of rank 0. Corner basis 1, t, t², x, xt, xt²: 6 = r·m·B. Sections: dim Γ ≤ r·Σ_(a<m)(d(s − a) + q.c), the bound of size (q, r) in the supplier's §3.2. Layered: the supplier's condition, verbatim in content | holds given clause (i) | none |
| 6.2 jets | product path | Iter over the closed immersion D_m → C_(j,m), laws from x^m = 0; rank a·r by clause (iv); tame: j copies by (layers) | holds | none |
| 6.3 repertoire | N = 1; ranks | size ≤ z·(j·b·a·P²) ≤ λ·(j·λ·P²). Budget: near (1) + descent to Q (2) + r copies (3) + site-injective between ranks r·(j·a) = a·(j·r) (4) + descent from a ≥ 1 copies (5). Each step is a stated property: the supplier's §6.5(a), (descent) of §3.5, §6.5(c) first and second claims | holds | none |
| 7.1 pushes | index [1] with charge ≠ 1 on D_(mp^e) | not neutral, no module; calm gives neutral restrictions; threshold from (good) independent of m | holds | none |
| 7.2, 7.5 common rank | Spec ℝ; empty family; non-torsion class; reduced X of characteristic p | quaternions: r ∈ {2, 4, …}. Empty family: r = 1. Determinant of a rank r bundle of charge g kills r·[g]. (g^m − 1)^(p^e) = g^(p^e·m) − 1 = 0 in a reduced ring. One rank from ranks r_i: copies, lcm | holds; 7.2 is the class Gabber of the library and follows from 7.5 | none |
| 7.3, 7.4 packets | n = 1; z replaced by z∘u, n = 5, u = 2 | one carrier of charge 1; the travel is still asked (ε ≥ 1 in TwistedBundlesAndHermitianPencilsPartIII §20.4). (z∘u)(u⁻¹c) = z(c): class u⁻¹x = 3x. Lattice clause applied to α = i·w_s, for every r prime to n, gives admissibility through 0.2(c) | holds | none |
| 8.1 slices | constant family and product path | square of Fr_(e,j,m), ι_(jp^e), ι_j, Fr_(e,m) cartesian (ι_j cut out by (π^*t_c)^j); affine base change at the pin | holds | none |
| 8.2 scales | κ = 0, ε = 1, deg Δ = 0; r = 0 | padding = 2, short = 2, fading degree −1; with + 1: degree 0, not negative. long = short·(m(ds + q.c) + 1), so short·r·m(ds + q.c) ≤ long·r with difference short·r. Same formulas as padding, jetLength, long, short, route in the library | holds | none |
| 8.3 interpolation | degrees of the two sequences | route ⊗ ℓ_φ^(−long) = ℓ_φ^(1−short) = ℓ_φ ⊗ ℓ_φ^(−short): common kernel. (x, a_b)^(m+B−1) ⊆ (x^m, a_b^B), so the marker power vanishes near the other sections. (ii): product rule keeps v, (product) adds 1/N, (agree) with symmetry adds 1/N | holds | none |
| 8.4 readiness | ε ≥ 1; deg Δ ≤ κ·ε | −long + (m + B)deg Δ + long − short + 1 < −m·deg Δ iff (2m + B)deg Δ + 1 < ε((2m + B)κ + 2), true as 1 < 2ε. s = (h + 6)P > hP = m for (positive) | holds | none |
| 9.1–9.3 | ranks | r·p^(2e) on D_m; j·p^e copies give j·r·p^(3e); stalk map M_(ν(p)) → N_p bijective as ν is bijective on local rings at the marks | holds | none |
| 9.4 reach | budget | 5/N (6.3) + 2/N (8.3) + 1/N (descent, A the copy, outbound the extension) + 1/N (site-injective, §6.5(a)) = 9/N; inbound rank J·(r·p^(3e)), multiplicity r·p^(3e) | holds | none |
| 9.5 synthesis | J = m = A = P = 1 | a = 2, ceiling 2·(1·2·1) = 4 = λ·(j·λ·P²) at λ = 2, j = 1. Four costs each ≥ 1 and their sum ≤ q.c give the four supports | holds | none |
| 10.1 channels | P = 1, σ = id; 𝔽_4, P = 2 | quotient M → M/t^l M has kernel t^l M; ω² ≠ ω | holds | none |
| 10.2 section transitions | h ≤ l | Σ_(a<h)(h − a) = h(h + 1)/2 | holds | none |
| 10.3 reading frames | l ≥ 14 ≥ 1; P = p^a | read(xN + tN) = x^P J + t^P J = tail_P; kernel in t^l N ⊆ tN, Nakayama. Corner modulo t^(lP) = t^B. r·p^(2e)·P² = r·p^(2(e+a)) | holds | none |
| 10.4 output | k = K(s), p = 2, e = 1, r ≥ 1 | push of rank 8r, index of size 4r: no E, the hit is empty; over a perfect field both are r·p^(2e). m = h·p^a gives D_(mp^e) = D_(hp^(e+a)). Same as HitsCarrier and Compressed of the library on bundles with neutral restriction | holds | none |
| 10.5 hits on smooth panels | r = 0; a neutral E with V(E) ≅ V(F), F a push | E ≅ F by full faithfulness of V, and a push is any bundle of the class f_*[E] (RankGapsOnThickCrossesPartII Conventions), so the two conditions range over the same E | holds | none |
| 11.1 requests | d = 2, c = 0, (h, l, N) = (1, 14, 1); p = 2, 3 | target = 2·29·9 = 522; ⌊log₂ 522⌋ = 9, b = 1024; ⌊log₃ 522⌋ = 5, b = 729, P = 531441 = 3¹²; without + 1, 512 < 522. size ≥ 16 | holds; as Request.target and Request.setup | none |
| 12.1, 12.2 compression | n = 1; budget; d | 9/(9N) = 1/N. Panels have d ≥ 2 (RankGapsOnThickCrosses §1.2), so every (h, l, N) of 10.4 is a request. A chosen before n. k algebraically closed: perfect and infinite | holds given the four named statements; as the class Compression | none |
| unit SchemeAndStackFoundations §2.26 | n = 1; s = 0; O_D on 2D | j < n: x^j v = x^(j+1)w gives v − xw ∈ ker x^j = x^(n−j)M ⊆ xM. Converse by induction on c. s = 0: not injective | holds | none |
| unit SchemeAndStackFoundations §3.9 | ℙ¹; two lines; u = 0; l = 2 on O(1) | χ(O(n)) = 1 + n. O_(L₁): 1 + n against 1 + 2n with r = 1. O/(0) infinite-dimensional. h⁰ = 2 not > 2 | holds | none |
| unit HeightsRationalPointsAndObstructions §2.30 | B𝔾_m; ℙ¹, E = O ⊕ O(2); ⊕ O on Spec k[t] | End(E) = O² ⊕ O(2) ⊕ O(−2): 2 + 3 + 0 = 5 sections against 4. (t⁻ⁱ)_i not in (∏ k[t])[1/t] | holds | none |
| unit PurityForFlatCohomology §7.16 | Spec ℝ; m = 0; non-torsion | R = {2, 4, …}; r = 1; End(E) of degree r has class killed by r | holds from its §7.10 | none |
| unit EtaleCohomologyFoundations §F.9 | Z = ∅; Z = X; A = 𝔾_m at a point | fibre of A → i_*i⁻¹A is j_!j^*A, i_* exact; five-term sequence; H²(X, 0) = 0; stalk of i⁻¹𝔾_m is the units of the strict henselisation | holds | none |
| Suggested.lean | the four headline statements against the pins | Gerb(X), panels, codes and paths have no carrier; `AlgebraicGeometry.Scheme.smallEtaleTopology` and `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple` exist at the pins | nothing statable; the file declares nothing and says so | none |

## Supplier citations of the sections

"found" names where I opened the cited section: main, the open head of the roadmap's pull request, or, for RankTestsAndBlockApproximationPartII, its package on the board (under review; see round 1, F01).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | RankGapsOnThickCrosses §§2.1 and 2.2 | open head | yes | cochain rings, strict pullbacks, n-th roots of units; twisted lines, curv = (∂)⁻¹, Gerb(X) as the 2-cocycles, generic lines |
| 0.1 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | open head of RankGapsOnThickCrosses, which adds it to SchemeAndStackFoundations (there §2.27) | yes | the Godement complex on the small étale site computes cohomology |
| 0.1 | TwistedBundlesAndHermitianPencils Conventions (iii) | open head | yes | root data |
| 0.2 | RankGapsOnThickCrosses §§2.1, 2.2 and 2.7 | open head | yes | cochain rings, strict pullbacks, n-th roots of units; twisted lines, curv = (∂)⁻¹, Gerb(X) as the 2-cocycles, generic lines; the μ_n-gerbe and its class [g], the weight convention, (iii) for every scheme; (i)–(ii) for noetherian X, as 0.6 assumes |
| 0.2 | TwistedBundlesAndHermitianPencils §1.1 | open head | yes | the Kummer sequence and c₁ |
| 0.3 | TwistedBundlesAndHermitianPencils §4.3 | open head | yes | pairs, H²(X, Z; A) = H²(X, j_!j^*A), π, maps of pairs |
| 0.3 | EtaleCohomologyFoundations §0.7 | main | yes | extension by zero and the open–closed triangle |
| 0.3 | RankGapsOnThickCrosses §2.2 | open head | yes | twisted lines, curv = (∂)⁻¹, Gerb(X) as the 2-cocycles, generic lines |
| 0.5 | RankGapsOnThickCrosses §§2.1, 2.2, 2.3 and 2.7 | open head | yes | cochain rings, strict pullbacks, n-th roots of units; twisted lines, curv = (∂)⁻¹, Gerb(X) as the 2-cocycles, generic lines; twisted bundles, neutral = charge 1, V(A), full faithfulness; the μ_n-gerbe and its class [g], the weight convention, (iii) for every scheme; (i)–(ii) for noetherian X, as 0.6 assumes |
| 0.5 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3 and 4.20 | main | yes | gerbes; abelian bandings; neutralisations and the classification; the derived class of a gerbe, change of band |
| 0.5 | HeightsRationalPointsAndObstructions §2.6a | main | yes | twisted modules for μ_n-bands over noetherian X; the 𝔾_m form is the added unit |
| 0.5 | HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes, which this roadmap adds) | unit of this package (§2.30) | yes | modules of weight w on 𝔾_m-banded gerbes over any scheme |
| 0.5 | SchemeAndStackFoundations §2.11 | main | yes | Hilbert 90 |
| 0.6 | RankGapsOnThickCrosses §2.7 | open head | yes | the μ_n-gerbe and its class [g], the weight convention, (iii) for every scheme; (i)–(ii) for noetherian X, as 0.6 assumes |
| 0.6 | AlgebraicModuliForArithmeticGeometry §4.20 | main | yes | the derived class of a gerbe, change of band |
| 0.6 | EtaleCohomologyFoundations §F.0.4 | main | yes | topological invariance of the étale site |
| 0.6 | EtaleCohomologyFoundations Layer EC.3 (its section on gerbes neutralised along a closed subscheme, which this roadmap adds) | unit of this package (§F.9) | yes | classification by H²(X, j_!j^*A), extension along universal homeomorphisms |
| 0.7 | RankGapsOnThickCrosses §§2.2 and 2.7 | open head | yes | twisted lines, curv = (∂)⁻¹, Gerb(X) as the 2-cocycles, generic lines; the μ_n-gerbe and its class [g], the weight convention, (iii) for every scheme; (i)–(ii) for noetherian X, as 0.6 assumes |
| 0.7 | TwistedBundlesAndHermitianPencils §3.1 | open head | yes | injectivity at the generic point for noetherian integral schemes with regular local rings |
| 1.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | open head | yes | flags, D_m, corners, D_m with the space of D; panels: d ≥ 2, x a nonzerodivisor, D integral, 2d distinct rational marks |
| 1.1 | SchemeAndStackFoundations Layer 2 (its section on layers of modules flat along a multiple divisor, which this roadmap adds) | unit of this package (§2.26) | yes | (restriction) and (layers), with converse |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | open head | yes | paths, jets X_j, the product path |
| 2.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | open head | yes | paths, jets X_j, the product path |
| 2.2 | RankGapsOnThickCrosses §§1.1, 2.2 and 2.3 | open head | yes | flags, D_m, corners, D_m with the space of D; twisted lines, curv = (∂)⁻¹, Gerb(X) as the 2-cocycles, generic lines; twisted bundles, neutral = charge 1, V(A), full faithfulness |
| 2.3 | RankGapsOnThickCrosses §§2.3 and 2.8 | open head | yes | twisted bundles, neutral = charge 1, V(A), full faithfulness; (L2) along universal homeomorphisms, n invertible; calm bundles |
| 2.3 | SchemeAndStackFoundations §0.29 | main | yes | scheme Frobenius |
| 2.3 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of RankGapsOnThickCrosses, which adds it to SchemeAndStackFoundations (there §0.34) | yes | (a) F^*L ≅ L^(p^e), (b) the cartesian square, (e) rank p^(ne) over a perfect field |
| 2.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | open head | yes | paths, jets X_j, the product path |
| 2.4 | RankGapsOnThickCrosses §1.2 | open head | yes | panels: d ≥ 2, x a nonzerodivisor, D integral, 2d distinct rational marks |
| 2.4 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | open head | yes | line bundles trivial along a closed subscheme |
| 2.4 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | open head | yes | paths, jets X_j, the product path |
| 3.1 | RankGapsOnThickCrosses §1.2 | open head | yes | panels: d ≥ 2, x a nonzerodivisor, D integral, 2d distinct rational marks |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | open head | yes | paths, jets X_j, the product path |
| 3.1 | SchemeAndStackFoundations §0.29 | main | yes | scheme Frobenius |
| 3.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of RankGapsOnThickCrosses, which adds it to SchemeAndStackFoundations (there §0.34) | yes | (a) F^*L ≅ L^(p^e), (b) the cartesian square, (e) rank p^(ne) over a perfect field |
| 3.2 | RankGapsOnThickCrosses §1.1 | open head | yes | flags, D_m, corners, D_m with the space of D |
| 3.2 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | open head | yes | dilated families, ample bundle on the total space, H ⊗ H_x⁻¹ ≅ π^*Δ |
| 3.2 | SchemeAndStackFoundations §3.3 | main | yes | degrees of vector bundles on curves |
| 3.2 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of RankGapsOnThickCrosses, which adds it to SchemeAndStackFoundations (there §0.34) | yes | (a) F^*L ≅ L^(p^e), (b) the cartesian square, (e) rank p^(ne) over a perfect field |
| 4.1 | RankTestsAndBlockApproximationPartII 3.1, RankTestsAndBlockApproximationPartII 3.2 and RankTestsAndBlockApproximationPartII 3.3 | board package | yes | setups with d ≥ 2, b ≥ (2ch + 2)(1 + dhL)N; c ≤ P, d(s − j) > 12P ≥ c; codes, size (q, r), layered, good of rank r; morphisms, site-injective, extensions, Iter (the extension must obey the laws), products |
| 4.2 | RankTestsAndBlockApproximationPartII 2.1, RankTestsAndBlockApproximationPartII 3.2 and RankTestsAndBlockApproximationPartII 3.3 | board package | yes | corners, laws (m, B), size (m, B, r), tails; codes, size (q, r), layered, good of rank r; morphisms, site-injective, extensions, Iter (the extension must obey the laws), products |
| 4.2 | SchemeAndStackFoundations §§0.4 and 2.6 | main | yes | direct images of quasi-coherent modules; quasi-coherent cohomology, long exact sequence |
| 4.3 | RankGapsOnThickCrosses §§1.1 and 1.2 | open head | yes | flags, D_m, corners, D_m with the space of D; panels: d ≥ 2, x a nonzerodivisor, D integral, 2d distinct rational marks |
| 4.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | open head | yes | paths, jets X_j, the product path |
| 5.1 | RankTestsAndBlockApproximationPartII 3.1 | board package | yes | setups with d ≥ 2, b ≥ (2ch + 2)(1 + dhL)N; c ≤ P, d(s − j) > 12P ≥ c |
| 5.2 | RankGapsOnThickCrosses §1.2 | open head | yes | panels: d ≥ 2, x a nonzerodivisor, D integral, 2d distinct rational marks |
| 5.2 | RankTestsAndBlockApproximationPartII 3.1 | board package | yes | setups with d ≥ 2, b ≥ (2ch + 2)(1 + dhL)N; c ≤ P, d(s − j) > 12P ≥ c |
| 5.2 | SchemeAndStackFoundations §§2.6 and 3.3 | main | yes | quasi-coherent cohomology, long exact sequence; degrees of vector bundles on curves |
| 5.2 | SchemeAndStackFoundations Layer 3 (its section on Riemann–Roch along a divisor and interpolation of germs on curves, which this roadmap adds) | unit of this package (§3.9) | yes | clauses (1)–(3) |
| 5.3 | RankGapsOnThickCrosses §1.2 | open head | yes | panels: d ≥ 2, x a nonzerodivisor, D integral, 2d distinct rational marks |
| 5.3 | RankTestsAndBlockApproximationPartII 2.1, RankTestsAndBlockApproximationPartII 3.2 and RankTestsAndBlockApproximationPartII 4.1 | board package | yes | corners, laws (m, B), size (m, B, r), tails; codes, size (q, r), layered, good of rank r; a code of size (q, r) layered for q is good of rank r |
| 5.3 | WeightedBlowUps §6.2 | main | yes | Tor-vanishing for monomial ideals along a regular sequence, locally noetherian; here O_(X,p), noetherian |
| 5.3 | SchemeAndStackFoundations §2.6 | main | yes | quasi-coherent cohomology, long exact sequence |
| 5.3 | SchemeAndStackFoundations Layer 2 (its section on layers of modules flat along a multiple divisor, which this roadmap adds) | unit of this package (§2.26) | yes | (restriction) and (layers), with converse |
| 6.1 | RankTestsAndBlockApproximationPartII 3.2 | board package | yes | codes, size (q, r), layered, good of rank r |
| 6.2 | RankTestsAndBlockApproximationPartII 4.4 | board package | yes | Iter(A, n, D) with A good of rank r gives D good of rank n·r |
| 6.3 | RankTestsAndBlockApproximationPartII 3.3, RankTestsAndBlockApproximationPartII 3.5, RankTestsAndBlockApproximationPartII 4.3, RankTestsAndBlockApproximationPartII 4.4 and RankTestsAndBlockApproximationPartII 6.5 | board package | yes | morphisms, site-injective, extensions, Iter (the extension must obey the laws), products; extractors: (dim), (frames), (agree), (product), (descent); finite products of good codes, ranks added; Iter(A, n, D) with A good of rank r gives D good of rank n·r; (a) site-injective gives (1/N)-near; (c) copies, both directions, I nonempty for the second |
| 6.3 | RankTestsAndBlockApproximation §§1.1, 1.2 and 1.3 | open head | yes | tuples, products, repertoires; nearness, its symmetry, the Check for δ ≥ 1; approximability and its five rules |
| 7.1 | RankGapsOnThickCrosses §§2.3 and 2.8 | open head | yes | twisted bundles, neutral = charge 1, V(A), full faithfulness; (L2) along universal homeomorphisms, n invertible; calm bundles |
| 7.1 | SchemeAndStackFoundations §0.29 | main | yes | scheme Frobenius |
| 7.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of RankGapsOnThickCrosses, which adds it to SchemeAndStackFoundations (there §0.34) | yes | (a) F^*L ≅ L^(p^e), (b) the cartesian square, (e) rank p^(ne) over a perfect field |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4 and 24.1 | open head | yes | dilated families, ample bundle on the total space, H ⊗ H_x⁻¹ ≅ π^*Δ; travels, e ≥ 1 evaluations at distinct points, deg Δ ≤ κ·e; deformation data, ν bijective on local rings at the marks, R_S smooth of relative dimension 2 |
| 7.3 | RankGapsOnThickCrosses §2.3 | open head | yes | twisted bundles, neutral = charge 1, V(A), full faithfulness |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4, 24.1 and 24.2 | open head | yes | dilated families, ample bundle on the total space, H ⊗ H_x⁻¹ ≅ π^*Δ; travels, e ≥ 1 evaluations at distinct points, deg Δ ≤ κ·e; deformation data, ν bijective on local rings at the marks, R_S smooth of relative dimension 2; sufficiency: lattice clause for every α and every r prime to n; transport clause |
| 7.4 | TwistedBundlesAndHermitianPencils §§4.3 and 4.4 | open head | yes | pairs, H²(X, Z; A) = H²(X, j_!j^*A), π, maps of pairs; curve-zero classes |
| 7.5 | PurityForFlatCohomology §7.10 | main | yes | Br(X) → H²(X, 𝔾_m)_tors is an isomorphism for X with an ample invertible sheaf |
| 7.5 | PurityForFlatCohomology Layer 7 (its section on twisted sheaves of a common rank on gerbes with torsion classes, which this roadmap adds) | unit of this package (§7.16) | yes | clause (b) |
| 7.5 | HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes, which this roadmap adds) | unit of this package (§2.30) | yes | modules of weight w on 𝔾_m-banded gerbes over any scheme |
| 7.5 | AlgebraicModuliForArithmeticGeometry §4.3 | main | yes | neutralisations and the classification |
| 7.5 | RankGapsOnThickCrosses §2.3 | open head | yes | twisted bundles, neutral = charge 1, V(A), full faithfulness |
| 8.1 | TwistedBundlesAndHermitianPencilsPartIII §§20.1, 20.2 and 20.3 | open head | yes | paths, jets X_j, the product path; dilated families, ample bundle on the total space, H ⊗ H_x⁻¹ ≅ π^*Δ; evaluations, ι_j cut out by (π^*t_c)^j, ι_j^*π^*δ = 1 |
| 8.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of RankGapsOnThickCrosses, which adds it to SchemeAndStackFoundations (there §0.34) | yes | (a) F^*L ≅ L^(p^e), (b) the cartesian square, (e) rank p^(ne) over a perfect field |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.3 and 20.4 | open head | yes | dilated families, ample bundle on the total space, H ⊗ H_x⁻¹ ≅ π^*Δ; evaluations, ι_j cut out by (π^*t_c)^j, ι_j^*π^*δ = 1; travels, e ≥ 1 evaluations at distinct points, deg Δ ≤ κ·e |
| 8.2 | RankTestsAndBlockApproximationPartII 3.1 | board package | yes | setups with d ≥ 2, b ≥ (2ch + 2)(1 + dhL)N; c ≤ P, d(s − j) > 12P ≥ c |
| 8.3 | RankTestsAndBlockApproximationPartII 3.4, RankTestsAndBlockApproximationPartII 3.5 and RankTestsAndBlockApproximationPartII 4.3 | board package | yes | (a) framing, (b) agreement at rank r; extractors: (dim), (frames), (agree), (product), (descent); finite products of good codes, ranks added |
| 8.3 | RankTestsAndBlockApproximation §§1.2 and 1.3 | open head | yes | nearness, its symmetry, the Check for δ ≥ 1; approximability and its five rules |
| 8.3 | SchemeAndStackFoundations §2.6 | main | yes | quasi-coherent cohomology, long exact sequence |
| 8.3 | SchemeAndStackFoundations Layer 2 (its section on layers of modules flat along a multiple divisor, which this roadmap adds) | unit of this package (§2.26) | yes | (restriction) and (layers), with converse |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIII §20.4 | open head | yes | travels, e ≥ 1 evaluations at distinct points, deg Δ ≤ κ·e |
| 8.4 | SchemeAndStackFoundations §3.3 | main | yes | degrees of vector bundles on curves |
| 9.1 | RankTestsAndBlockApproximationPartII 4.4 | board package | yes | Iter(A, n, D) with A good of rank r gives D good of rank n·r |
| 9.2 | TwistedBundlesAndHermitianPencilsPartIII §20.3 | open head | yes | evaluations, ι_j cut out by (π^*t_c)^j, ι_j^*π^*δ = 1 |
| 9.2 | RankGapsOnThickCrosses §2.3 | open head | yes | twisted bundles, neutral = charge 1, V(A), full faithfulness |
| 9.3 | TwistedBundlesAndHermitianPencilsPartIII §24.1 | open head | yes | deformation data, ν bijective on local rings at the marks, R_S smooth of relative dimension 2 |
| 9.3 | SchemeAndStackFoundations §0.29 | main | yes | scheme Frobenius |
| 9.3 | RankGapsOnThickCrosses §1.2 | open head | yes | panels: d ≥ 2, x a nonzerodivisor, D integral, 2d distinct rational marks |
| 9.4 | RankTestsAndBlockApproximationPartII 3.5 and RankTestsAndBlockApproximationPartII 6.5 | board package | yes | extractors: (dim), (frames), (agree), (product), (descent); (a) site-injective gives (1/N)-near; (c) copies, both directions, I nonempty for the second |
| 10.1 | RankTestsAndBlockApproximationPartII 2.1 and RankTestsAndBlockApproximationPartII 3.2 | board package | yes | corners, laws (m, B), size (m, B, r), tails; codes, size (q, r), layered, good of rank r |
| 10.1 | RankGapsOnThickCrosses §1.2 | open head | yes | panels: d ≥ 2, x a nonzerodivisor, D integral, 2d distinct rational marks |
| 10.2 | RankGapsOnThickCrosses §1.2 | open head | yes | panels: d ≥ 2, x a nonzerodivisor, D integral, 2d distinct rational marks |
| 10.2 | RankGapsOnThickCrossesPartII §15.2 | open head | yes | letters, frames and framing on every panel; ρ_e, hits and compressed families for π smooth; the caution |
| 10.3 | RankTestsAndBlockApproximationPartII 3.4 | board package | yes | (a) framing, (b) agreement at rank r |
| 10.3 | RankTestsAndBlockApproximation §1.1 | open head | yes | tuples, products, repertoires |
| 10.3 | RankGapsOnThickCrosses §2.3 | open head | yes | twisted bundles, neutral = charge 1, V(A), full faithfulness |
| 10.3 | RankGapsOnThickCrossesPartII §15.2 | open head | yes | letters, frames and framing on every panel; ρ_e, hits and compressed families for π smooth; the caution |
| 10.3 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of RankGapsOnThickCrosses, which adds it to SchemeAndStackFoundations (there §0.34) | yes | (a) F^*L ≅ L^(p^e), (b) the cartesian square, (e) rank p^(ne) over a perfect field |
| 10.4 | RankTestsAndBlockApproximationPartII 3.5 | board package | yes | extractors: (dim), (frames), (agree), (product), (descent) |
| 10.4 | RankTestsAndBlockApproximation §§1.1 and 1.3 | open head | yes | tuples, products, repertoires; approximability and its five rules |
| 10.4 | RankGapsOnThickCrossesPartII §15.2 | open head | yes | letters, frames and framing on every panel; ρ_e, hits and compressed families for π smooth; the caution |
| 10.4 | RankGapsOnThickCrosses §2.3 | open head | yes | twisted bundles, neutral = charge 1, V(A), full faithfulness |
| 10.5 | RankGapsOnThickCrossesPartII §§15.1 and 15.2 | open head | yes | pushes along finite flat maps, V(F) = f_*V(E); letters, frames and framing on every panel; ρ_e, hits and compressed families for π smooth; the caution |
| 10.5 | RankGapsOnThickCrosses §2.3 | open head | yes | twisted bundles, neutral = charge 1, V(A), full faithfulness |
| 11.1 | RankTestsAndBlockApproximationPartII 3.1 | board package | yes | setups with d ≥ 2, b ≥ (2ch + 2)(1 + dhL)N; c ≤ P, d(s − j) > 12P ≥ c |
| 12.1 | RankGapsOnThickCrossesPartII §15.2 | open head | yes | letters, frames and framing on every panel; ρ_e, hits and compressed families for π smooth; the caution |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | open head | yes | deformation data, ν bijective on local rings at the marks, R_S smooth of relative dimension 2; sufficiency: lattice clause for every α and every r prime to n; transport clause |
| 12.1 | TwistedBundlesAndHermitianPencils §4.4 | open head | yes | curve-zero classes |
| 12.2 | RankTestsAndBlockApproximationPartII 6.4 | board package | yes | an extractor exists for #k ≥ 2d, so for k infinite |
| 2.30 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3 and 4.20 | main | yes | cited by the unit this package adds to HeightsRationalPointsAndObstructions Layer 2: gerbes; abelian bandings; neutralisations and the classification; the derived class of a gerbe on an arbitrary site (the class the Azumaya clause compares with), change of band |
| 2.30 | SchemeAndStackFoundations §2.22 | main | yes | cited by the same unit: Azumaya algebras on a scheme, `Azumaya.endomorphism`, and the 𝔾_m-banded gerbe of local splittings (`Azumaya.trivializationGerbeClass`) on which the unit's tautological module lives |
| 7.16 | HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes) | unit of this package (§2.30) | yes | cited by the unit this package adds to PurityForFlatCohomology Layer 7: locally free modules of weight one on a 𝔾_m-banded gerbe over any scheme, the tautological module on the gerbe of local splittings, and the descent of End(E) to an Azumaya algebra of degree r with class ± that of the gerbe, which clause (c) uses |
| 7.16 | AlgebraicModuliForArithmeticGeometry §§4.3 and 4.20 | main | yes | cited by the same unit: §4.3, neutralisations and the classification of gerbes by their class, which makes the gerbe of local splittings of class α_i equivalent to 𝒢_i; §4.20, the class of a gerbe on an arbitrary site with its orientation, which fixes the sign in (c) |
| 7.16 | SchemeAndStackFoundations §2.22 | main | yes | cited by the same unit: Azumaya algebras and their degree, the Brauer group of a scheme and the class map `SchemeBrauerGroup.toH2` to H²(X, 𝔾_m), built for every scheme from the gerbe of local splittings |
| F.9 | AlgebraicModuliForArithmeticGeometry §4.20 | main | yes | cited by the unit this package adds to EtaleCohomologyFoundations Layer EC.3: the class construction through an injective I ⊇ A and the torsor under I/A, which the unit's route repeats with a lift over Z |
| F.9 | SchemeAndStackFoundations §2.11 | main | yes | cited by the same unit: `finite_pushforward_exact`, f_* exact on abelian étale sheaves for f finite; a closed immersion is finite |

The contracts and prose citations beside the needs lines were opened as well: DivisorClassesOnSurfacesOverFiniteFields §§8.1, 8.4 and 10.6–10.8 (open head; the sections exist under those numbers), RankGapsOnThickCrossesPartII §15.3 and its Conventions on coordinates and pushes, TwistedBundlesAndHermitianPencils §4.5 and TwistedBundlesAndHermitianPencilsPartIII §25.1.

## The dependency check and the section check

The dependency check:

    depcheck: 91 roadmaps, 383 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

The section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 0eaa575); TwistedBundlesAndHermitianPencilsPartIII (#8113 at 0f6964b); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at ba2c7a7)
    sections: 0 finding(s) against 13ba3b9ce730 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither check reads the unsigned citations of RankTestsAndBlockApproximationPartII (N02).

## Verified sound

- **Read whole:** the README (2092 lines; 46 sections in five layers, each with a Locator line and a needs line), `Suggested.lean` (51 lines, no declaration), the five units under `additions/` with `additions.json`, `sources.toml`, and the filed text.
- **Declarations read:** 0 in `Suggested.lean`, which declares nothing; its module docstring names the four headline statements (carried classes and pair classes, the code of a good module, common rank, compression) with the carriers each lacks, and says that 11.1 is arithmetic and no headline. The carriers are absent from both pins: no Gerb(X), no panels, no codes, no paths. The two library names of the docstring exist (`AlgebraicGeometry.Scheme.smallEtaleTopology` in Mathlib's Sites/Etale; `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`). No statable headline is absent and nothing is padding.
- **Targets read:** 46 sections and 5 added units; the table of the adversarial pass has a row, with values, for each group of statements.
- **Checks tested:** the 74 Checks of the README and the 16 of the units were each evaluated against the statement of their section; none is false, and none is a restatement of its definition. The Examples of the five layers agree with the sections they cite (for instance d = 2, c = 0, request (1, 14, 1), p = 3: b = 729, P = 531441, m = 531441, B = 14·531441).
- **Locators verified:** 14 printed locators of OAI26TCD (Definitions 3.2–3.3 and 3.5 on p. 19, 3.6 on pp. 19–20, Theorem 3.11 on p. 21, Definitions 10.1–10.2 and Lemma 10.3 on pp. 48–49, Lemma 10.5 and Definition 10.6 on p. 50, Propositions 10.7–10.8 on p. 51, Definition 11.1 and Lemma 11.2 on p. 53, Proposition 11.3 on p. 54, Definitions 11.4–11.5 and Lemma 11.6 on p. 55, display (12.1) on p. 56, Lemma 12.1 on p. 57, display (12.2) and §12.2 on p. 58, §12.3 from p. 59), each at the page whose running head carries that number; and 11 files of OAI26lib, where the declarations named in the Locators stand and say what the sections say: HitsCarrier, Compressed and Compression (index of size r·p^(2e), repertoires of size ≤ (h + l + N)^A, infinitely many e); Request.target, Request.setup, Request.exists_pow, Request.polynomial; Supports, cost and margin; padding, jetLength, long, short, route; Admissible, Samples, Abundant, Available (c ≥ 3, limit (j + m)^A, multiplicity #I·p^(3q)); Tame, Hits, Templates, Covers; Fit and Good; Gabber.
- **Pinned declarations:** all 8 Mathlib names and all 7 Tau Ceti names of the supplier contracts exist at the pins under the names written, and the two Tau Ceti names in the unit for SchemeAndStackFoundations §3.9 as well. `isRegularLocalRing_stalk_of_smooth` asks a locally noetherian base with regular local rings, which Spec k is.
- **Sibling citations checked:** the 114 rows above, each opened; every cited section exists and states what the citing section uses.
- **Supplier additions:** the five units are general statements of their suppliers' subjects, none is stated already in its supplier, in another roadmap or in the pinned libraries, each derives its statement from the sections its needs line cites, none carries a record line or a gap, and the ids are the next free ones in the layers on main (2.25 → 2.26 and 3.8 → 3.9 in SchemeAndStackFoundations, 2.29 → 2.30 in HeightsRationalPointsAndObstructions, 7.15 → 7.16 in PurityForFlatCohomology; F.9 in Layer EC.3 of EtaleCohomologyFoundations, whose headings already open with F.1 to F.8 and which names F.9 nowhere). The README holds no gap and no contract to be provided.
- **Ownership:** by object, in the roadmaps on main, the open heads and the board's packages: codes of sheaves at marked points, jet templates, packets and the compression statement have no other owner. RankTestsAndBlockApproximationPartII, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII and TwistedBundlesAndHermitianPencils each name this roadmap for them. `Suggested.lean` declares no name, so none can coincide with another roadmap's.
- **Policy:** the pull request changes only the package's folder (README, `Suggested.lean`, the additions, `metadata.toml`, `sources.toml` and the reports); no pull-request number, process narrative, machine path, `lemma` or `set_option` in the README, the units or the Lean file; every section has a locator.
Filed text: 13 sections compared; departures: none

The sections compared are §§1–13 of the target filed as board issue 40792, with its Conventions and with Part I's §6 as carried in Layer 0. The three recorded corrections (sampling over the bundles with neutral restriction in 2.3; hits and compression through modules in 10.4, 12.1 and 12.2 with the comparison 10.5) are those of the earlier design reviews and are carried as corrected; statuses and citations are as filed, the citations of RankTestsAndBlockApproximationPartII following that roadmap's present numbering.

## Not verifiable

- **Elaboration.** This pass runs no Lean. The file has one import and no declaration, so there is no signature to compare with the README; that it elaborates rests on the repair's report.
- **RankTestsAndBlockApproximationPartII as a supplier.** I read it as a package on the board that is still under review; its numbering can move until it is accepted.
- **The formal library beyond the files opened.** The statuses "proved in the collection's Lean development" rest on the declarations and closed terms named in the Locators; the earlier passes opened Assembly/TateSurface.lean, and nothing was built by any pass. The files of JetCompression and HermitianEndpoint that I did not open (for instance Synthesis.lean, Packet.lean, Channel.lean, PushSpec.lean, DilateSpec.lean) were compared through the filed text only.
- **The class of 𝒢_g in 0.5(i).** That the 𝔾_m-gerbe of g has the class [g] of RankGapsOnThickCrosses §2.7(iii), with that sign, is argued in the route by the same computation as the μ_n case; no use in this roadmap depends on the sign (7.5 uses only that n kills the class).

## Source issues

- none

## For the human reviewers

- **Supplier staging.** Layers 2–4 cite RankTestsAndBlockApproximationPartII, which is not on main, not an open roadmap pull request and not in the merge order at this head; its package is under review on the board. A person decides whether this package waits for it.
- **Licence.** OAI26TCD and OAI26lib are in the repository openai/math (Apache-2.0 by its LICENSE file), machine-written and not refereed; `Suggested.lean` declares nothing, so no declaration is adapted from that library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "080f0264e1e0254ebe0c097be801105246c0a784", "job": "RT-TwistedBundlesAndHermitianPencilsPartIV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
