<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43507#issuecomment-7983288102 -->
Red team round 1 pass b (claude) of c86b6bd

Verdict: accepted

**Source independence:** 24 passages compared with 2 sources (13 rows of the comparison table and the Locator of 0.6 against OAI26TCD at their printed numbers; 0.1, 0.2, 0.4, 2.2–2.4, 5.1, 10.4, 12.1, 12.2 against the files of OAI26lib I opened), none shared beyond formulas and declaration names; largest share OAI26lib, named in 43 of the 46 Locator lines; contents compared with OAI26lib (its folders Gerbes, HermitianEndpoint, JetCompression, GabberTheorem, SurfaceFlags, CoherentSheaves): independent, the five layers each draw on several folders and their order is forced by the Needs lines (codes need modules, carriers need codes, the output needs synthesis). The contents of the folders I did not open were taken from the file names in the README's Locator lines only.

**Research link:** the compression statement 12.1 is an input of the exclusion statement from which TwistedBundlesAndHermitianPencils deduces the Tate conjecture for divisors on surfaces over finite fields (OpenAI, 2026, preprint and formal library); 7.5 rests on the Brauer comparison of Gabber and de Jong (de Jong 2002, as PurityForFlatCohomology §7.10 cites it). Rests on the README Summary and OAI26TCD Theorem 3.11.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, which carries 0.1–0.3, 5.3, 7.2 and 12.1 (files opened: Gerbes/AbsClass.lean, JetCompression/Spec.lean, PanelCode.lean, Proof.lean). Field: algebraic geometry. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; five small corrections and two format notes, none blocking. Every statement
of the README (46 sections, the Conventions, the Examples) and the five supplier units were read whole
and recomputed on the instances tabled below; no stated result, Check or worked example came out
false. `Suggested.lean` declares nothing, and its docstring names the four headline groups with the
carriers each lacks; I found none of them statable at the pins. The filed text is carried, with the
departures the earlier reports record as corrections and no new one.

Source independence: 24 passages compared with 2 sources (13 rows of the comparison table and the
Locator of 0.6 against OAI26TCD at their printed numbers; 0.1, 0.2, 0.4, 2.2–2.4, 5.1, 10.4, 12.1,
12.2 against the files of OAI26lib I opened), none shared beyond formulas and declaration names;
largest share OAI26lib, named in 43 of the 46 Locator lines; contents compared with OAI26lib (its folders Gerbes,
HermitianEndpoint, JetCompression, GabberTheorem, SurfaceFlags, CoherentSheaves): independent, the
five layers each draw on several folders and their order is forced by the Needs lines (codes need
modules, carriers need codes, the output needs synthesis). The contents of the folders I did not open
were taken from the file names in the README's Locator lines only.

Research link: the compression statement 12.1 is an input of the exclusion statement from which
TwistedBundlesAndHermitianPencils deduces the Tate conjecture for divisors on surfaces over finite
fields (OpenAI, 2026, preprint and formal library); 7.5 rests on the Brauer comparison of Gabber and
de Jong (de Jong 2002, as PurityForFlatCohomology §7.10 cites it). Rests on the README Summary and
OAI26TCD Theorem 3.11.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central
notions are carried by one of two formal Lean developments"): it meets the tests of published
mathematics, personal mathematics and importance for the OpenAI collection, which carries 0.1–0.3,
5.3, 7.2 and 12.1 (files opened: Gerbes/AbsClass.lean, JetCompression/Spec.lean, PanelCode.lean,
Proof.lean). Field: algebraic geometry. No cited author matches the pull request's author.

## C01 — The Needs lines cite TwistedBundlesAndHermitianPencilsPartIII without a section sign, although that roadmap is now at an open head and the signed form resolves

Thirty-seven citations on Needs lines and in Dependencies paragraphs read
"TwistedBundlesAndHermitianPencilsPartIII 20.1" (for example the Needs of 1.2, 2.1, 2.3, 2.4, 3.1,
3.2, 4.3, 7.3, 7.4, 8.1, 8.2, 8.4, 9.2, 9.3, 12.1). The section check does not read that form, so the
needs of these sections on Part III are checked by nobody. The earlier repair left them unsigned
because Part III was then in no content pull request and said it would restore the signs when it was.
It is now: its head has §§20.1–20.4, 24.1 and 24.2 with the statements used (I read each). I ran the
section check on a copy of the README with the sign restored in all 37 places: it reads Part III at
its open head and reports 0 findings. The repair is that substitution
(`TwistedBundlesAndHermitianPencilsPartIII §20.1`, and `§§20.2 and 20.4` where two are listed). The 43
unsigned citations of RankTestsAndBlockApproximationPartII stay as the earlier repair left them: that
roadmap is still in no content pull request (see the last section).

## C02 — The status of 0.4 says "proved in the collection's Lean development" without saying that the declaration takes the generic-point interface as a class

The README's convention (viii) and its other status lines name the class inputs of the formal
library's instances (2.4, 7.2, 5.3 "given the extraction statement"). For 0.4 the declaration is
`br_zero_generic` (OAI26lib, Gerbes/GenericClass.lean, OAI26lib line 18 of that file's extraction: the
section variable `[Fld.Generic]`, used at line 27 as `Fld.Generic.br`), the interface that
TwistedBundlesAndHermitianPencils §3.1, Checks, describes as a class. The route of 0.4 itself is
unconditional (0.7 with the cited §3.1), so no result changes. Add to the Status or Locator of 0.4
"its declaration takes the formal library's generic-point class as a hypothesis".

## C03 — Scope and ownership says EtaleCohomologyFoundations "cites the gerbes and the derived classification of AlgebraicModuliForArithmeticGeometry Layer 4"; on main it cites that roadmap nowhere

In the paragraph on the five supplier statements (line 1873), the relative clause reads as a fact about
EtaleCohomologyFoundations as it is. Its README on main does not contain the name
AlgebraicModuliForArithmeticGeometry at all; the only citation is the one the new unit §F.9 makes
(its Needs: AlgebraicModuliForArithmeticGeometry §4.20). The new edge is sound in direction
(AlgebraicModuliForArithmeticGeometry is earlier in the merge order and does not cite
EtaleCohomologyFoundations, so no cycle). Say "and the new section cites AlgebraicModuliForArithmeticGeometry
§4.20 for the gerbes and their derived classification".

## C04 — The unit added to HeightsRationalPointsAndObstructions speaks of "descent along an étale presentation" of a 𝔾_m-banded gerbe, which has none

In the Route of the unit "Twisted modules on 𝔾_m-banded gerbes"
(`additions/gm-banded-twisted-modules.md`), the μ_n-gerbes of §2.6a have a flat presentation, and the
route replaces it by "an étale presentation". A map from a scheme to a 𝔾_m-gerbe given by an object is
a 𝔾_m-torsor over its image, smooth of relative dimension one and never étale (on B𝔾_m over a field,
Spec k → B𝔾_m has fibre 𝔾_m). What the route needs, and what 0.5(ii) uses, is an étale cover of X over
which the gerbe has an object, with étale descent on X of the values at that object. Say that; and,
since §2.6a defines its modules through the presentation, say in one clause what a quasi-coherent
module on a gerbe over the small étale site is (a quasi-coherent module on U for each object over U,
with the pullback isomorphisms, as 0.5(ii) reads it).

## C05 — 2.4 uses "trivial along D" of TwistedBundlesAndHermitianPencilsPartII Conventions (i), which its Needs line does not list

The availability statement quantifies over line bundles "trivial along D", defined in Conventions (i)
by reference to TwistedBundlesAndHermitianPencilsPartII Conventions (i) (present at that roadmap's open
head, in the paragraph "(i) Schemes and line bundles"), and the supplier contracts name 2.4 as the
user. The Needs of 2.4 (line 656) lists RankGapsOnThickCrosses §1.2 and Part III only. Add
"TwistedBundlesAndHermitianPencilsPartII Conventions (i)", as 0.1 does for the Conventions of Part I.

## N01 — Two ids this package gives its additions are also given by RankGapsOnThickCrosses to other sections

SchemeAndStackFoundations §2.26 and HeightsRationalPointsAndObstructions §2.30 are, at the open head
of RankGapsOnThickCrosses, the sections on étale direct images along integral morphisms and on direct
images of twisted modules. The second to merge renumbers its addition and its citations.

## N02 — Two section references in routes point one step away from the statement used

In the route of 6.3(ii), "Iter(code_R Q, b, code_R B) (6.2)" is 4.2(ii) (6.2 states Iter only for
direct images from D_m); in 0.6(c), g|_(Z′) = 1 already follows from the fourth bullet of 0.3, the
image of Z′ lying in Z as a set, without (L2). Both sections are in the Needs lines; wording only.

## Questions for the author

- 7.2, Locator: the instance in GabberTheorem/TwistedVectorBundles.lean "takes the étale base-change
  package as a class in two universes, closed in Assembly/TateSurface.lean". I did not open those two
  files. Is the closing term there free of class hypotheses, as the Status "proved in the collection's
  Lean development" reads?

## The adversarial pass

`Suggested.lean`: 0 declarations (a module docstring and an empty namespace
`TauCetiRoadmap.TwistedBundlesAndHermitianPencilsPartIV`; one Mathlib import). There is nothing to
compare by `#check`; I ran no Lean. The README names no declaration of its own in code font.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conv. (iii) Frobenius squares | 𝔸¹, x = t, q = 1; composition | F⁻¹{t = 0} = {t^p = 0}; Fr_(a,h)∘Fr_(e,hp^a) : D_(hp^(e+a)) → D_(hp^a) → D_h | agree | none |
| 0.1 carrying, sign | n = 1; ℙ¹, n ≥ 3, g = curv S, S^n = L_(O(1)); n = 2 | n = 1: only g = 1 carries, class 0. ℙ¹: Kummer boundary of O(1) is [∂S] = [g⁻¹], so ζ(c) = g⁻¹ has class ζ_*⁻¹c₁(O(1)) = c₁^ζ(O(1)); with ζ(c) = g the class is −c₁^ζ ≠ c₁^ζ for n ≥ 3; for n = 2 the two agree, which is why the Check takes n ≥ 3 | holds; agrees with RankGapsOnThickCrosses §2.7 ([g] = −1) | none |
| 0.1 uniqueness, products | g = ζ(c)⁻¹, g′ = ζ(c′)⁻¹ | ζ injective on cochains, so c is determined; gg′ = ζ(c + c′)⁻¹; g^a = ζ(ac)⁻¹; g^n = ζ(nc)⁻¹ = 1 | holds; OAI26lib AbsClass.lean has unique, killed, mul, zpow, pull | none |
| 0.2(a)–(c) | Spec ℝ, n = 2, quaternion class; ℙ¹ root of L_(O(1)); frame change | (a) [g] = −exp_ζ(x), zero iff curvature. (b) c = δb gives g = curv ζ(b), ζ(b)^n = 1; converse by injectivity. (c) g/curv S carries x − c₁^ζ(M); T = S·T₀ has T^n = L_M. ℝ: x ≠ 0, exp ≠ 0, no curvature. ℙ¹: carries c₁^ζ(O(1)) ≠ 0 and is a curvature, so T^n = 1 is needed in (b) | holds; matches zero_iff, c1_iff, c1_iff_iso | none |
| 0.3 pair classes | Z = ∅; Z = X; h : Y → X with image in Z; D_m in a panel | Z = ∅: whole complex. Z = X: j_!j^* = 0, only g = 1. For h into Z, h⁻¹j_!j^*ℤ/n has zero stalks at every geometric point of Y, so its Godement terms vanish in every degree and h^*c = 0, h^*g = 1; D_m has the space of D | holds | none |
| 0.4, 0.7 | Spec ℝ, n = 2; n = 1; line with infinitely many origins | ℝ: no generic line, statement silent; n = 1: x = 0. The line with infinitely many origins is smooth and integral, not quasi-compact, so outside both | holds; 0.4 is 0.7 for X of finite type (regular by the cited Tau Ceti theorem) | C02 |
| 0.5 the 𝔾_m-gerbe | g = 1; automorphisms; pullback along u : T → T′; Spec k ⊔ Spec k | g = 1: objects are twisted lines of curvature 1, i.e. line bundles with frames, B𝔾_m. Aut(T) = {u : d₀u = d₁u} = Γ(U, O)^×. d₁(u)T′⁻¹ = d₀(u)T⁻¹ is the morphism condition, so u·s is a section of A·T⁻¹: weight +1. Ranks (1, 2) on two points: no single index | holds | none |
| 0.6 | Z = ∅; panel, Z = D, Z′ = D_m | (b) [g] = −ζ_*π(x) from ζ(c) = g⁻¹; relative form the same cocycle in the subcomplex. (c) image of D_m is D as a set, so g restricts to 1 by 0.3 | holds | N02 |
| 1.1 flat, fit, good | m = 0, 1; O_D pushed to D_2 on ℙ²; conic panel d = 4 | m = 0: a = b = 0 forces M = 0. m = 1: both conditions empty. O_D on D_2: ker x = everything, x·M = 0, fails a = b = 1. Conic: χ(O_D) = 1 ≤ 1·1·4, H¹(O(4n)) = 0 for n ≥ 1; allowance 0 fails as 1 > 0 | holds | none |
| 1.2 iterated extensions | O_(D_2) on ℙ² | x-torsion is x·O_(D_2) ≅ O_D(−1); Hom(O_D, O_D(−1)) = H⁰(ℙ¹, O(−1)) = 0, so no sub O_D | holds | none |
| 2.1–2.2 | z = 0; r = 0; n = 1; g = 1 | z = 0 covers nothing; tame (c, 0) is 0; n = 1 forces g = 1, digits in {0}; g = 1 admissible with T = 1 | holds; matches HermitianEndpoint/Spec.lean Admissible | none |
| 2.3 sampling | g|_D ≠ 1; g^n ≠ 1; p = 2, n = 3; rank over 𝔽̄₂ and 𝔽₂(s) | a bundle of nonempty index has one charge, so charge ≠ 1 on D gives no neutral restriction: empty condition. 2² ≡ 1, 2 ≢ 1 mod 3. Rank of F_1 on a smooth threefold: 2³ = 8 over 𝔽̄₂; over 𝔽₂(s) 8·[k : k²] = 16 | holds; quantifiers match Samples | none |
| 2.4 availability | empty family; n = 1 | templates with z = 0, a = b = 1 exist as (j + m)^A ≥ 1; n = 1: only g = 1 | interface, matches Abundant and Available (c ≥ 3, the three smoothness hypotheses, triviality along D) | C05 |
| 3.1 push laws | product path; rank of the push at a mark | τ^aM/τ^(a+1)M ≅ M/τM, untwisted; ((Fr_(q,m))_*M)|_D is the push from D_(p^q), of rank r·p^q·p^q at a smooth mark over a perfect field | consistent with the rank r·p^(2q) in (good) | none |
| 3.2 dilation laws | constant family, deg Δ = 0; A = O_C, genus > 0 | (negative) asks deg A < 0; H¹(C, F_*O_C) = H¹(C, O_C) ≠ 0 enters by Künneth, so (positive) needs deg A > 0 | interface | none |
| 4.1 codes | Spec k[x, t]/(x^m), one point | corner k[x, t]/(x^m, t^B), dimension mB; sections infinite-dimensional: laws, no size | holds | none |
| 4.2(i)–(iv) | 0 → tO → O → k → 0 over k[t]_(t); Spec k ← Spec k[ε]/(ε²) | corners mod t^B: dimensions B, B, 1; the first map has kernel t^B O/t^(B+1) of dimension 1: not left exact, so t regular on R is needed. Structure map: stalk map k → k[ε]/(ε²) not onto, corner 1 → 2 | holds; the cited Mathlib lemma is the left-exactness used | none |
| 4.3 nodes | Y-mark read with the axis w | y + w = 1 at the mark, so w is a unit, t^B M = M, corner 0 instead of r·m·B = 6 for (1, 2, 3) | holds | none |
| 5.1–5.2 supports | conic panel; c < 0; the inequality chain | margin = |1| + 1 = 2; cost(3) = 12 + 2 = 14; cost(−5) = 2. (small): χ(M) + (s − j)rd ≤ crd + (s − j)rd and cd ≤ max(c, 0)d ≤ q.c. (lift): Σl ≤ d(s − j) − q.c ≤ (s − j − c)d − margin, and h⁰ ≥ χ(O_D) + (s − j − c)d ≥ Σl + |χ| + 1 + χ ≥ Σl + 1. c ≤ q.c ≤ P < 6P < s − j | holds, given SchemeAndStackFoundations §3.9 | none |
| 5.3 good codes | M = 0; m = 2, B = 3, r = 1 | zero code good of rank 0; corner basis 1, t, t², x, xt, xt²: 6 = r·m·B; size bound r·Σ_(a<m)(d(s − a) + q.c) is the size (q, r) of the supplier's design | holds | none |
| 6.2–6.3 | ranks; error budget; ceiling | Q rank ja, B rank jab = rank of model_i; Q^r and M^a both rank rja; errors 1 + 1 + 1 + 1 + 1 = 5 steps of 1/N; size ≤ z·(jba·P²) ≤ λ·jλP² | holds | N02 |
| 7.1–7.5 | Spec ℝ quaternions; empty family; non-torsion class; n = 1; z∘u with n = 5, u = 2 | index [1] of charge g means g = curv A: impossible, r even works (M_(r/2)(ℍ)); empty family r = 1; det of rank r gives r[g] = 0; (z∘u)(u⁻¹c) = z(c), so class u⁻¹x = 3x mod 5; lattice clause at i·w_s gives c_D·π(i·w_s) = c₁^z of the r-th power | holds | none |
| 8.1–8.2 slices, padding | κ = 0, ε = 1, deg Δ = 0 | padding = 2, short = 2, long = J = 2(m(ds + q.c) + 1); short·rΣ ≤ short·r·m(ds + q.c) ≤ long·r | holds | none |
| 8.3 interpolation | the two sequences; corner of a jet | both kernels are M ⊗ moving(ℓ_φ^(1−short)): long − short + 1 − long = 1 − short and 1 − short; (x, a_b)^(m+B−1) ⊆ (x^m, a_b^B), so mark^(m+B) vanishes near the other sections | holds; agreement has the supplier's form (dim S_A ≤ dim f(S′) + r) | none |
| 8.4 readiness | degree count | deg(F⁻¹ ⊗ toll ⊗ route) = −long + (m + B)deg Δ + long − short + 1; needed < −m·deg Δ: (2m + B)deg Δ + 1 ≤ (2m + B)κε + 1 < (2m + B)κε + 2ε | holds; with deg Δ = 0, degree 1 − short ≤ −1 | none |
| 9.1–9.5 | ranks; budget; ceiling at J = m = A = P = 1 | r·p^(2e)·j·p^e = j·r·p^(3e); 5 + 2 + 1 + 1 = 9; a = 2, ceiling 2·(1·2·1) = 4 | holds | none |
| 10.1–10.3 channels | identity channel; 𝔽₄, σ Frobenius; the push | kernel of M → M/t^l M is t^l M; read(ωv) = ω²read(v); on (Fr_(a,h))_*M scalars act by c^P, x by x^P, t^l by t^(lP) = t^B; T = σ⁻¹(op_τ) so σ(T) = op_τ | holds | none |
| 10.4–10.5 output, hits | k = K(s), p = 2, e = 1; k perfect | push rank 8r against #M = 4r: no E, empty condition; perfect: ρ_e = p^(2e) on both sides, pushes are the neutral E with V(E) ≅ (F_e)_*V | holds; matches HitsCarrier and Compressed | none |
| 11.1 parameters | d = 2, c = 0, (1, 14, 1), p = 2, 3 | target = 2·29·9 = 522; ⌊log₂⌋ = 9, b = 1024; ⌊log₃⌋ = 5, b = 729, P = 531441; without + 1, 512 < 522 | holds; the supplier's design asks b ≥ (2ch + 2)(1 + dhL)N | none |
| 12.1–12.2 compression | n = 1; q.N = 9N | one carrier of charge 1; 9/(9N) = 1/N; q.c = overhead(D, c) ≥ each of the four costs | holds; matches Compression and `compressed` (OAI26lib Proof.lean) | none |
| Unit SchemeAndStackFoundations §2.26 | ℙ², n = 2; n = 1; s = 0 | layers O_D, O_D(−1); pushed O_D fails; n = 1 empty; injectivity: x^j v = x^(j+1)w gives v − xw ∈ ker x^j = x^(n−j)M ⊆ xM; converse by induction on c < n − b | holds | none |
| Unit SchemeAndStackFoundations §3.9 | ℙ¹, O(1); two lines; u = 0; l = 2 | χ(O(n)) = 1 + n; O_(L₁): 1 + n against 1 + 2n; quotient infinite; h⁰ = 2 not > 2 | holds | none |
| Unit HeightsRationalPointsAndObstructions §2.30 | B𝔾_m over ℙ¹, E = O ⊕ O(2); F = ⊕O on Spec k[t] | End has 2 + 3 + 0 = 5 sections, Mat₂ has 4; (t⁻ⁱ)_i ∉ (∏k[t])[1/t] | holds | C04 |
| Unit PurityForFlatCohomology §7.16 | Spec ℝ; m = 0; non-torsion | R = {2, 4, …}; r = 1; class of End(E) killed by r; constant rank by copies lcm/d_j on finitely many pieces | holds | none |
| Unit EtaleCohomologyFoundations §F.9 | Z = ∅; Z = X; A = 𝔾_m at a point of a curve | reduces to the absolute classification; H² = 0; band on Z is i⁻¹𝔾_m with stalk the units of the strict henselisation; the five terms are the long exact sequence of 0 → j_!j^*A → A → i_*i⁻¹A → 0 | holds | C03 |

## Supplier citations of the sections

"head" is the README at the head of the roadmap's open pull request; "main" the README on main;
"design" the design text on the board (RankTestsAndBlockApproximationPartII has no other).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | RankGapsOnThickCrosses §§2.1, 2.2 | head | yes: cochain rings, strict functoriality, Gerb(X) as the 2-cocycles | |
| 0.1 | SchemeAndStackFoundations Layer 2, Godement cochains | head of RankGapsOnThickCrosses, which adds it | yes | cited by title, the id differs between open heads |
| 0.1 | TwistedBundlesAndHermitianPencils Conventions (iii) | head | yes: root data, ζ_*, exp_ζ, change by a unit | |
| 0.2 | RankGapsOnThickCrosses §§2.1, 2.2, 2.7 | head | yes: §2.7(iii) for every scheme | |
| 0.2 | TwistedBundlesAndHermitianPencils §1.1 | head | yes: c₁ as the Kummer boundary | |
| 0.3 | TwistedBundlesAndHermitianPencils §4.3; EtaleCohomologyFoundations §0.7; RankGapsOnThickCrosses §2.2 | head; main; head | yes: pairs, j_!, the open–closed sequence | |
| 0.4 | (Tau Ceti only) | pin | yes: `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth` | |
| 0.5 | RankGapsOnThickCrosses §§2.1, 2.2, 2.3, 2.7 | head | yes | |
| 0.5 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3, 4.20 | main | yes: gerbes, bands, change of band, the class | |
| 0.5 | HeightsRationalPointsAndObstructions §2.6a and the added unit | main; package | §2.6a: μ_n, noetherian only; the unit states the 𝔾_m form used | N01 |
| 0.5 | SchemeAndStackFoundations §2.11 | main | yes: Hilbert 90 | |
| 0.6 | RankGapsOnThickCrosses §§2.7, 2.8; AlgebraicModuliForArithmeticGeometry §4.20 | head; main | yes: the μ_n-gerbe, (L2) | |
| 0.6 | EtaleCohomologyFoundations §F.0.4 and the added unit | main; package | yes | |
| 0.7 | RankGapsOnThickCrosses §§2.2, 2.7; TwistedBundlesAndHermitianPencils §3.1 | head | yes: injectivity for noetherian integral regular X | |
| 1.1 | RankGapsOnThickCrosses §§1.1, 1.2; SchemeAndStackFoundations added unit (layers) | head; package | yes | N01 |
| 1.2, 2.1, 2.3, 2.4, 3.1, 4.3 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | head | yes: paths, jets, the product path | C01 |
| 2.2 | RankGapsOnThickCrosses §§1.1, 2.2, 2.3 | head | yes | |
| 2.3 | RankGapsOnThickCrosses §§2.3, 2.8; SchemeAndStackFoundations §0.29 and Layer 0, Frobenius on line bundles | head; main; head of RankGapsOnThickCrosses | yes: (L2), clauses (a), (b), (e) | |
| 2.4, 3.1 | RankGapsOnThickCrosses §1.2 | head | yes: panels, x a nonzerodivisor | |
| 3.1 | SchemeAndStackFoundations §0.29 and Layer 0, Frobenius on line bundles, thickenings and fibres | main; head of RankGapsOnThickCrosses, which adds it (§0.34 there) | yes: the absolute Frobenius; clause (e), rank p^(2q) on a smooth surface over a perfect field | cited by title |
| 3.2 | RankGapsOnThickCrosses §1.1; TwistedBundlesAndHermitianPencilsPartIII 20.2; SchemeAndStackFoundations §3.3 | head; head; main | yes: dilated families, degree | C01 |
| 4.1, 4.2 | RankTestsAndBlockApproximationPartII 2.1, 3.1, 3.2, 3.3 | design | yes: corners, setups, codes, morphisms, extensions, Iter | not in a content pull request |
| 4.2 | SchemeAndStackFoundations §§0.4, 2.6 | main | yes | |
| 4.3 | RankGapsOnThickCrosses §§1.1, 1.2 | head | yes | |
| 5.1, 5.2 | RankTestsAndBlockApproximationPartII 3.1 | design | yes: b ≤ P, d(s − j) > 12P ≥ c | not in a content pull request |
| 5.2 | SchemeAndStackFoundations §§2.6, 3.3 and the added unit (Riemann–Roch along a divisor) | main; package | yes: clauses (1)–(3) | |
| 5.2 | RankGapsOnThickCrosses §1.2 | head | yes: D → ℙ¹ finite and flat of rank d, the 2d distinct rational marked points, D integral | |
| 5.3 | RankGapsOnThickCrosses §1.2 | head | yes: x a nonzerodivisor in every local ring, the marks | |
| 5.3 | RankTestsAndBlockApproximationPartII 2.1, 3.2, 4.1 | design | yes: size, layering, goodness from layers | not in a content pull request |
| 5.3 | WeightedBlowUps §6.2 | main | yes: monomial ideals along regular parameters, locally noetherian | |
| 5.3 | SchemeAndStackFoundations §2.6 and the added unit (layers) | main; package | yes | |
| 6.1 | RankTestsAndBlockApproximationPartII 3.2 | design | yes: codes and their sizes | not in a content pull request |
| 6.2 | RankTestsAndBlockApproximationPartII 4.4 | design | yes: iterated extensions of good codes | not in a content pull request |
| 6.3 | RankTestsAndBlockApproximationPartII 3.3, 3.5, 4.3, 4.4, 6.5 | design | yes: extractors' five properties, products, iterated extensions, 6.5(a), (c) | not in a content pull request |
| 6.3 | RankTestsAndBlockApproximation §§1.1, 1.2, 1.3 | head | yes: repertoires, nearness and its symmetry, the rules of approximability | |
| 7.1 | RankGapsOnThickCrosses §§2.3, 2.8; SchemeAndStackFoundations §0.29 and Layer 0 | head; main | yes: calm bundles | |
| 7.3 | RankGapsOnThickCrosses §2.3 | head | yes: twisted bundles of an index, charge, neutrality, pull-back | |
| 7.3, 7.4 | TwistedBundlesAndHermitianPencilsPartIII 20.2, 20.4, 24.1, 24.2 | head | yes: ample bundle on the total space, travels, deformation data, both clauses of sufficiency | C01 |
| 7.4 | TwistedBundlesAndHermitianPencils §§4.3, 4.4 | head | yes | |
| 7.5 | PurityForFlatCohomology §7.10 and the added unit; HeightsRationalPointsAndObstructions added unit; AlgebraicModuliForArithmeticGeometry §4.3; RankGapsOnThickCrosses §2.3 | main; package; main; head | yes: clause (b) | N01 |
| 8.1 | TwistedBundlesAndHermitianPencilsPartIII 20.1, 20.2, 20.3 | head | yes: jets C_(j,m), dilated families, evaluations and ι_j cut out by (π^*t_c)^j | C01 |
| 8.1 | SchemeAndStackFoundations Layer 0, Frobenius on line bundles, thickenings and fibres | head of RankGapsOnThickCrosses, which adds it (§0.34 there) | yes: clause (b), the cartesian Frobenius squares of zero schemes | cited by title |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII 20.2, 20.3, 20.4 | head | yes: ι_j^*π^*δ = 1, travels | C01 |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIII 20.4 | head | yes: deg Δ ≤ κ·e | C01 |
| 8.2, 8.3 | RankTestsAndBlockApproximationPartII 3.1, 3.4, 3.5, 4.3 | design | yes: agreement at rank r in the form used | not in a content pull request |
| 8.3 | RankTestsAndBlockApproximation §§1.2, 1.3; SchemeAndStackFoundations §2.6 and the added unit (restriction) | head; main; package | yes | |
| 8.4 | SchemeAndStackFoundations §3.3 | main | yes | |
| 9.1, 9.4 | RankTestsAndBlockApproximationPartII 3.5, 4.4, 6.5 | design | yes | not in a content pull request |
| 9.2, 9.3 | TwistedBundlesAndHermitianPencilsPartIII 20.3, 24.1; RankGapsOnThickCrosses §§1.2, 2.3; SchemeAndStackFoundations §0.29 | head; head; main | yes: ν bijective on local rings at the marks | C01 |
| 10.1 | RankTestsAndBlockApproximationPartII 2.1, 3.2 | design | yes: corners, codes and their sites | not in a content pull request |
| 10.1 | RankGapsOnThickCrosses §1.2 | head | yes: panels and their marked points | |
| 10.3 | RankTestsAndBlockApproximationPartII 3.4 | design | yes: framing (a) with sq_P and tail_P | not in a content pull request |
| 10.4 | RankTestsAndBlockApproximationPartII 3.5 | design | yes: the extractor's properties (frames) and (dim) | not in a content pull request |
| 10.2 | RankGapsOnThickCrosses §1.2 | head | yes: the W- and Y-marks of a panel | |
| 10.2 | RankGapsOnThickCrossesPartII §15.2 | head | yes: the letters Λ_(d,h,l) and the vanishing for a + b < h | |
| 10.3 | RankGapsOnThickCrosses §2.3 | head | yes: clause (i), sections of a neutral bundle as a vector bundle | |
| 10.3 | RankGapsOnThickCrossesPartII §15.2 | head | yes: a neutral bundle framed by letters, the pushes | |
| 10.3 | SchemeAndStackFoundations Layer 0, Frobenius on line bundles, thickenings and fibres | head of RankGapsOnThickCrosses, which adds it (§0.34 there) | yes: clause (a), F^*H = H^(p^a), and the iterate | cited by title |
| 10.4 | RankGapsOnThickCrossesPartII §15.2 | head | yes: frames, and the Check ρ_1 = 8 over an imperfect field | |
| 10.4 | RankGapsOnThickCrosses §2.3 | head | yes: neutral bundles and V(E) | |
| 10.5 | RankGapsOnThickCrossesPartII §§15.1, 15.2 | head | yes: hits, compressed families, pushes, §15.1(iii), the Frobenius rank | |
| 10.5 | RankGapsOnThickCrosses §2.3 | head | yes: clause (i), every morphism V(F) → V(E) comes from a unique F → E | |
| 10.3, 10.4 | RankTestsAndBlockApproximation §§1.1, 1.3 | head | yes | |
| 11.1 | RankTestsAndBlockApproximationPartII 3.1 | design | yes | not in a content pull request |
| 12.1 | RankGapsOnThickCrossesPartII §15.2; TwistedBundlesAndHermitianPencilsPartIII 24.1, 24.2; TwistedBundlesAndHermitianPencils §4.4 | head | yes | C01 |
| 12.2 | RankTestsAndBlockApproximationPartII 6.4 | design | yes: an extractor when #k ≥ 2d | not in a content pull request |
| unit §2.30 (HeightsRationalPointsAndObstructions) | its §2.6a; AlgebraicModuliForArithmeticGeometry §§4.1–4.3, 4.20; SchemeAndStackFoundations §2.22 | main | yes | C04 |
| unit §7.16 (PurityForFlatCohomology) | its §7.10; HeightsRationalPointsAndObstructions added unit; AlgebraicModuliForArithmeticGeometry §§4.3, 4.20; SchemeAndStackFoundations §2.22 | main; package | yes | |
| units §§2.26, 3.9 (SchemeAndStackFoundations) | its §§0.4, 2.6, 3.3; two Tau Ceti theorems | main; pin | yes | |
| unit §F.9 (EtaleCohomologyFoundations) | its §§0.7, F.0.4; AlgebraicModuliForArithmeticGeometry §4.20; SchemeAndStackFoundations §2.11 | main | yes | C03 |

## Mechanical checks

Dependency check:

```
depcheck: 90 roadmaps, 379 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. Section check on the README as it stands:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 0eaa575); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at ba2c7a7)
sections: 0 finding(s) against b3ffedd9ba7d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

and on the copy with the 37 signs of C01 restored: the same, with
`TwistedBundlesAndHermitianPencilsPartIII (#8113 at a6d41fb)` added to the first line and 0 findings.

## Verified sound

- Read: README, 2088 lines, whole; `Suggested.lean`, 51 lines, whole; the five units under
  `additions/` and `additions.json`; `sources.toml`; `metadata.toml`.
- Declarations read: 0 (the file declares none). Targets read: 46 sections and 5 added units.
- Headline theorems (carried classes 0.1–0.3; good codes 5.3 with 5.2; common rank 7.5; compression
  12.1–12.2): none statable at the pins. `Gerb(X)`, panels, codes and paths have no carrier: Mathlib
  has `AlgebraicGeometry.Scheme.smallEtaleTopology` and Tau Ceti a Godement construction on
  topological spaces only (`TauCeti/Topology/Sheaves/Godement/`). Each is named in the module
  docstring with what it lacks. No padding: nothing is declared.
- Library names at the pins, 15 of 15 found with the stated content:
  `QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last`,
  `Submodule.le_of_le_smul_of_le_jacobson`, `Nat.ModEq.pow_totient`, `iterateFrobeniusEquiv`,
  `Nat.log`, `Nat.lt_pow_succ_log_self`, `Nat.pow_log_le_self`,
  `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, `TauCeti.AlgebraicGeometry.InvertibleSheaf`,
  `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`,
  `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`,
  `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`,
  `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`,
  `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`, and in the unit §3.9
  `AlgebraicGeometry.Scheme.IdealSheafData.eulerCharBelow_sub_tensor_sheaf` with
  `AlgebraicGeometry.Scheme.Modules.eulerCharBelow_tensor_of_finite_support`.
- Locators verified: OAI26TCD, all 14 locator entries (Definitions 3.2–3.3, 3.5, 3.6, Theorem 3.11, Definitions
  10.1, 10.2, 10.6, Lemmas 10.3, 10.5, Propositions 10.7, 10.8, Definition 11.1, Lemma 11.2,
  Proposition 11.3, Definitions 11.4–11.5, Lemma 11.6, Lemma 12.1, displays (12.1), (12.2),
  Sections 12.2–12.3), each on the printed page the README gives. OAI26lib: Gerbes/AbsClass.lean
  (the fourteen declarations named in 0.1–0.2 and the docstring on the sign), Gerbes/GenericClass.lean (0.4),
  HermitianEndpoint/Spec.lean (Admissible, Samples, Abundant, Available), JetCompression/Spec.lean
  (HitsCarrier, Compressed, Compression), JetCompression/PanelCode.lean (Supports),
  JetCompression/Proof.lean (`compressed`, the instance `compression`).
- Checks tested: the 74 Check bullets and 10 worked examples of the README and the 16 Check bullets
  of the units, each read against the statements of its section; those with a computed value
  recomputed (the table above). None false, none that every candidate object passes without the text
  saying so (the two empty-condition Checks, 2.3 and 10.4, are stated as such).
- Sibling citations checked: every row of the table above; ownership statements of Scope and
  ownership checked at the heads of RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII,
  TwistedBundlesAndHermitianPencils and DivisorClassesOnSurfacesOverFiniteFields (its §§8.1, 8.4,
  10.6–10.8 exist). No object of this roadmap is stated by another roadmap on main or at an open
  head: the cochain statements of 0.1–0.3 are placed here by TwistedBundlesAndHermitianPencils, Scope
  and ownership; the divisor sequences RankGapsOnThickCrosses adds to SchemeAndStackFoundations are
  for vector bundles only, so the unit on flat modules does not repeat them.
- Supplier units: ids are the next free ones on main (2.26 after 2.25, 3.9 after 3.8, 2.30 after
  2.29, 7.16 after 7.15, F.9 as the earlier repair established); each cites only earlier roadmaps
  (AlgebraicModuliForArithmeticGeometry, EtaleCohomologyFoundations,
  HeightsRationalPointsAndObstructions, PurityForFlatCohomology in that order of the merge order);
  no source line, no record line, no gap wording, no hidden text.
- Policy: no pull-request number, process word, `lemma`, `set_option`, machine path or source line
  number in the README, the Lean file or the units; each of the 46 sections has a Locator, a Status and a Needs line.
- Fidelity: the Conventions and the 13 numbered sections of the filed text (board issue 40792) set
  beside the README. The rows `corrected: F02`, `corrected: F11` and `corrected: C04` of the earlier
  reports were checked against 2.3, 5.2, 10.4, 12.1 and 12.2 and are as described; "Part I §6"
  follows that text to Layer 0 here, where TwistedBundlesAndHermitianPencils places it; the filed
  statuses of §§2, 3 and 12 are carried.

Filed text: 14 sections compared; departures: none

## Not verifiable

- RankTestsAndBlockApproximationPartII: read only as a design text on the board, not accepted and in
  no content pull request, so its numbering (§§2.1, 3.1–3.5, 4.1–4.4, 6.4, 6.5) can still move. Every
  cited section exists there today and states what is used.
- The OAI26lib files not opened (among them GabberTheorem, Assembly/TateSurface.lean,
  JetCompression/SheafCodes, HermitianEndpoint/PushSpec.lean and DilateSpec.lean): the Locator lines
  that name them, and the statuses "proved in the collection's Lean development" of the sections
  they carry, were not checked against the text. Nothing was built.
- Elaboration of `Suggested.lean`: not run in this pass.
- Ownership against open pull requests whose files were not supplied: not checked.

## Source issues

- **Gap** in OAI26lib at JetCompression/Spec.lean, definition HitsCarrier: the source fixes the index size at r·p^(2e) for every field of characteristic p; it should use the Frobenius rank p^(2e)·[k : k^p]^e, otherwise the condition is empty over imperfect fields; affects nothing (its class takes k algebraically closed).

## For the human reviewers

- **Merge order.** RankTestsAndBlockApproximationPartII, which defines the codes and extractors used in Layers 2–4 (43 citations), is a board design not yet accepted and absent from `merge-order/ORDER.txt`; this roadmap can be ported only after it.
- **Licence.** OAI26lib and OAI26TCD are recorded as `author-page`; the filed text says the repository carries the Apache License 2.0 with an unfilled copyright line. `Suggested.lean` declares nothing, so no formal statement is reused.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c86b6bdb7ffa3b7e5146a9f1029834e474dd27a6", "job": "RT-TwistedBundlesAndHermitianPencilsPartIV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
