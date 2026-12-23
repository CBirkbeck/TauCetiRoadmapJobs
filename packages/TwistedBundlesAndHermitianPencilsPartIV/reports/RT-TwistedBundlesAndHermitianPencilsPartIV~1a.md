<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43507#issuecomment-7983555239 -->
Red team round 1 pass a (claude) of c86b6bd

Verdict: needs_changes

**Source independence:** 13 passages compared with 2 sources, none shared; largest share OAI26lib, 43 of 57 locators; contents compared with the folders of OAI26lib, a code library with no table of contents (Layer 0 draws on Gerbes, Layer 1 on HermitianEndpoint, CoherentSheaves and SurfaceFlags, Layers 2–4 divide JetCompression by what 12.1 needs, with GabberTheorem inside Layer 3), and with Sections 10–12 of OAI26TCD, whose arrangement the table in Scope shows is not followed: independent.

**Research link:** 12.1 is the compression input of the exclusion statement from which TwistedBundlesAndHermitianPencils deduces the Tate conjecture for divisors on surfaces over finite fields (OpenAI 2026, manuscript Theorem 3.11 and formal library); 7.5 applies the Brauer comparison of Gabber and de Jong (PurityForFlatCohomology §7.10). Rests on the README's Summary and the sources opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines 0.1–0.3, 5.3, 7.2 and 12.1 are declarations of the OpenAI collection (openai/math, lean/OAI, opened at commit 25d68c0; not refereed). Field: algebraic geometry. No source author matches the pull request's author. Fit: input of TwistedBundlesAndHermitianPencils §4.5.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Layers 2–4 take corners, setups, codes, goodness, extractors and the extraction statement from RankTestsAndBlockApproximationPartII, which is in no place a supplier may be read from, so sixty citations point at sections no reader can open

   An implementer of 4.1 needs the definition of a code and of a corner; an implementer of 5.3 needs "layered" and "good of rank r"; every statement from 4.1 to 12.2 is typed against these. The README sends them to RankTestsAndBlockApproximationPartII §§2.1, 3.1–3.5, 4.1–4.4, 6.4 and 6.5 (31 citations on `*Needs:*` lines, 29 more in the Dependencies paragraphs, and the signed ones in Conventions (v), the routes, Scope and the supplier contracts). That roadmap is not on main, is not the folder of any open roadmap pull request, and has no line in the merge order (the order has RankTestsAndBlockApproximation at line 526 and no Part II; this roadmap is line 533). On the board its folder holds a target and reviews but no README: its design is still under review after more than a dozen rounds, so its numbering is not fixed. A roadmap may consume Mathlib, Tau Ceti, roadmaps on main, roadmaps earlier in the merge order and new roadmaps at open heads; this supplier is none of these. The dependency check and the section check report nothing only because the citations on the `*Needs:*` lines were written without the section sign, a form in which the checks do not read them (the last repair report records that with the signs restored the section check answers "no roadmap has that name").

   What I could check: I read the design of that roadmap in its latest state on the board. The sections cited are there and state what is used: a setup has b ≥ (2ch + 2)(1 + dhL)N with d ≥ 2, which agrees with target and setup(p, c) of 11.1 and gives q.c ≤ b ≤ P and d(s − j) > 12P as 5.1 and 5.2 use; "layered" is the condition that the route of 5.3 verifies; the five properties of an extractor are those 6.3, 8.3, 9.4 and 10.4 name; its 6.5(a) and (c) are the steps of the budget of 6.3(ii); its 6.4 proves an extractor for #k ≥ 2d. So the mathematics is consistent with that text. The defect is that the text is not yet a supplier, and its ids may still move.

   Two repairs are open, and a person should choose. (i) Hold this package until RankTestsAndBlockApproximationPartII is accepted and has a line in the merge order before this roadmap; then check the sixty citations against its accepted numbering and write them with their signs. Nothing in this folder changes until then. (ii) Inside the folder: because Extract(k) is a hypothesis here, the roadmap consumes only definitions (corners with their laws and size; setups; codes, size, layering, goodness; morphisms, extensions, Iter, products; framing and agreement; extractors with their five properties) and the two consequences 6.5(a) and (c), which follow from the properties of an extractor and RankTestsAndBlockApproximation §§1.2–1.3. These could be stated in a section of this roadmap that says they belong to RankTestsAndBlockApproximationPartII, as the rule for a supplier that is not on main asks; that makes two texts state the same objects until the other roadmap lands. I recommend (i). The earlier reports listed this fact for the human reviewers; it is raised here as a finding because the port cannot be made while it stands.

2. **F02** (P2) The citations of TwistedBundlesAndHermitianPencilsPartIII on the `*Needs:*` lines and in the Dependencies paragraphs are written without a section sign, and in that form the section check does not read Part III at all, although Part III is now at an open head

   Re-raised: C02

   The last repair report left these citations unsigned on the ground that Part III was "neither on main nor at an open roadmap pull request". That is no longer so: Part III is the folder of an open roadmap pull request, and it is line 310 of the merge order. In the present form (`TwistedBundlesAndHermitianPencilsPartIII 20.1`, 25 citations on `*Needs:*` lines in 1.2, 2.1, 2.3, 2.4, 3.1, 3.2, 4.3, 7.3, 7.4, 8.1, 8.2, 8.4, 9.2, 9.3 and 12.1, and 21 in the four Dependencies paragraphs) the section check lists the heads it read as RankGapsOnThickCrosses, RankTestsAndBlockApproximation and RankGapsOnThickCrossesPartII: Part III is not among them, so 46 supplier citations are verified by no tool, and the merge order built from these lines loses the edge. I tested the repair: on a copy in which only these 46 citations take the sign (`TwistedBundlesAndHermitianPencilsPartIII §20.1`), the same check lists Part III at its open head among the heads read and reports 0 findings. By hand, §§20.1–20.4, 24.1 and 24.2 exist there and state what is used (see the table below). The repair is the sign on each of the 46, for example `TwistedBundlesAndHermitianPencilsPartIII §§20.2, 20.4 and 24.1` in the `*Needs:*` line of 7.3.

Two findings, both about suppliers and neither about the mathematics: R01 (P1) and R02 (P2). Four small corrections and one format note do not block. I found no false statement, no false Check and no departure from the filed text.

## C01 — 5.3, and the headline "Codes of good modules", assume the whole extraction statement where only its first clause is used

5.3 supposes Extract(k), all five clauses, and its route uses clause (i) alone (goodness from layers). Conventions (v) says that the supplier proves clauses (i)–(iv) over every field and clause (v), the existence of an extractor, only over fields with at least 2d elements. So over a field with fewer elements, 5.3 as stated is conditional on a clause that no text proves there, and a reader cannot tell that the conclusion holds over every field given clause (i). The same holds for the first clause of 6.2, which uses (i) and (iv). Saying "given clause (i) of Extract(k)" in 5.3 and in the Summary bullet, and "(i) and (iv)" in 6.2, would state what the routes prove; the list of uses in the Checks of 12.2 already has this information.

## C02 — The Locator of 0.4 names a file but not the declaration, and does not say that the declaration takes the injectivity at the generic point as a class

The declaration is `br_zero_generic` (OAI26lib, Gerbes/GenericClass.lean; lines 18–23 of the extraction of that file): its hypotheses are those of 0.4 (k algebraically closed, a scheme of finite type, smooth and integral, n ≠ 0 in k, a generic line), and it stands under the class variable `[Fld.Generic]`, which is the generic-point injectivity that TwistedBundlesAndHermitianPencils §3.1 proves here. The Locators of 2.4 and 7.2 record such class inputs; 0.4 says only "proved in the collection's Lean development". Add the declaration's name and the class, as the other Locators do. (The earlier report of the package had this file among those it did not open.)

## C03 — Scope and ownership says that EtaleCohomologyFoundations "cites the gerbes and the derived classification of AlgebraicModuliForArithmeticGeometry Layer 4"; EtaleCohomologyFoundations does not name that roadmap

In the paragraph on the five added sections (line 1872), the relative clause reads as a statement about EtaleCohomologyFoundations as it stands; its README on main has no occurrence of AlgebraicModuliForArithmeticGeometry. What is meant is that the added section F.9 cites AlgebraicModuliForArithmeticGeometry §4.20. Write "and the added section cites AlgebraicModuliForArithmeticGeometry §4.20 for gerbes and their classes".

## C04 — The first Check of 6.3 cites a Check on nearness for a statement about approximability

The Check says that approximability with error at least 1 holds "for every tuple of the right dimension with S = 0 (RankTestsAndBlockApproximation §1.2, Checks)". That Check of §1.2 is about nearness: any two tuples of equal dimension are δ-near for δ ≥ 1. For approximability the true statement needs one more word: a tuple is approximable with error e ≥ 1 as soon as some tuple of the same dimension is approximable with error e − 1 (the near rule of §1.3); over the empty repertoire only the zero tuple is approximable. Say "of the dimension of an approximable tuple", and cite §1.3 with §1.2.

## N01 — Two of the ids this package gives its supplier additions are taken by a supplier that merges first

SchemeAndStackFoundations §2.26 and HeightsRationalPointsAndObstructions §2.30 are also added by the open pull request that adds RankGapsOnThickCrosses (there §2.26 is the section on étale direct images along integral morphisms and §2.30 the direct images of twisted modules, which RankGapsOnThickCrosses §2.7 cites under that id), and §2.26 by four further open pull requests and board packages. The second to merge renumbers its addition and its citations: here four citations of §2.26 (1.1, 8.3, Scope, contracts) and six of §2.30.

## The adversarial pass

`Suggested.lean` declares nothing (its module docstring names the four headline statements as not statable), so the table has README targets only.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 carried classes, sign | n = 1; ℙ¹ with n ≥ 3; n = 2 | n = 1: all cochains 0, g carries a class iff g = 1. ℙ¹: [g] = −1 mod n for g = curv S, S^n = L_(O(1)), so ζ(c) = g⁻¹ has c of class +1 = c₁^ζ(O(1)); with ζ(c) = g the class would be −1 ≠ +1 for n ≥ 3. n = 2: −1 = +1, so the Check rightly asks n ≥ 3 | holds | none |
| 0.1 existence and uniqueness | g with g^n = 1; g^n ≠ 1 | μ_n-valued units of C² are ζ(c) for one c; ζ(δc) = (δg)⁻¹ = 1 and injectivity make c a cocycle. If g carries x then g = ζ(c)⁻¹ has g^n = 1 | holds | none |
| 0.2(a)–(c) | Spec ℝ, n = 2, quaternion class; ℙ¹, O(1), n ≥ 2; change of frame | ℝ: exp_ζ(x) ≠ 0 in Br(ℝ) = ℤ/2, g no curvature. ℙ¹: curv S carries c₁^ζ(O(1)) ≠ 0 and is a curvature, so (b) needs T^n = 1. Frame e ↦ ue changes L_M by (∂u)^(−1), absorbed by T ↦ T·∂v with v^n = u^(∓1) | holds | none |
| 0.3 pair classes | Z = ∅; Z = X; h with image in Z | Z = ∅: subcomplex is the whole complex. Z = X: subcomplex 0, g = 1 only. h⁻¹j_!j^*ℤ/n has zero stalks, so h^*c = 0 and h^*g = 1 | holds | none |
| 0.4 from 0.7 | X smooth integral of finite type over k; the line with infinitely many origins | regular local rings by the pinned theorem, noetherian by finite type; the second scheme is not quasi-compact and lies outside both statements | holds | C02 (Locator) |
| 0.5(i)–(ii) | g = 1; automorphism ζ₃; Spec k ⊔ Spec k | 𝒢_1 = B𝔾_m with object 1; pullback along u acts by u on V(A·T⁻¹), weight +1 and not −1 (ζ₃² ≠ ζ₃); ranks (1, 2) come from no single index | holds | none |
| 0.6(b) sign | ℙ¹ as in 0.1 | [g] = −1 = −ζ_*x with ζ_*x = +1 | holds | none |
| 0.6(c) | Z′ = D_m ⊇ D | same underlying space, so g restricts to 1 already by 0.3; (L2) gives the same | holds | none |
| 0.7 | Spec ℝ; n = 1 | no generic line for the quaternion class, statement silent; n = 1 gives x = 0 | holds | none |
| 1.1 x-flat | m = 0; m = 1; direct image of O_D on the double line | m = 0: a = b = 0 forces M = 0. m = 1: the two conditions say xM = 0. Double line: ker x = M but x·M = 0 | holds | none |
| 1.1 fit | conic panel, O_D, c = 1 and c = 0 | χ = 1 ≤ 1·1·4; H¹(O(4n)) = 0 for n ≥ 1; for c = 0, χ = 1 > 0 | holds | none |
| 1.2 iterated extension | O_(D_2) on ℙ² | x-torsion is O_D(−1) and Hom(O_D, O_D(−1)) = H⁰(O(−1)) = 0, so no sub O_D | holds | none |
| 2.1 covers | z = 0; r = 0 | no index i exists; a tame module of rank 0 is 0 | holds | none |
| 2.2 admissible | n = 1 (r = 0 allowed); g = 1 | T = twisted line of the trivial bundle, curvature 1, so g = 1; digits 0 and T = 1 serve g = 1 for every n | holds | none |
| 2.3 sampling | g restricted to D not 1; g^n ≠ 1; n = 0; rank of Frobenius over 𝔽̄₂ and over 𝔽₂(s) | charge of a nonempty index is unique, so no G′ is neutral and the condition is empty; no g′ with g′^n = 1 restricts to g; n = 0 forces q = 0; ranks 2³ = 8 and 2³·2 = 16; a module of rank #I pushes to rank #I·p^(3q) = e, and Q^(⊕e) hitting E^(⊕a) has ranks e·a on both sides | holds | none |
| 2.4 availability | empty family; n = 1 | templates with z = 0, a = b = 1 exist since (j + m)^A ≥ 1; only g = 1 admissible | holds | none |
| 3.1 push laws | (flat) on a panel; (layers) for m = 0 and on the product path; (good) Euler characteristic | x a nonzerodivisor; C_(j,0) empty and 0 is an iterated extension of copies of 0; layers τ^aM untwisted; χ of the push restricted to D is p^q·χ(E) − r·d·p^q(p^q − 1)/2 ≤ 3·r·p^(2q)·d for large q | consistent | none |
| 3.2 dilation laws | constant family, A = O_C, genus ≥ 1 | Künneth: H⁰ ⊗ H¹(C, O_C) ≠ 0, so (positive) needs deg A > 0 | holds | none |
| 4.1 codes | Spec k[x, t]/(x^m), all sites at the origin | corner k[x, t]/(x^m, t^B) of dimension mB; laws hold; sections infinite-dimensional, no size | holds | none |
| 4.2(i) | 0 → tO → O → k → 0 on k[t]_(t) | corners of dimensions B, B, 1; the first map has a kernel modulo t^B | holds | none |
| 4.2(iii) | Spec k[ε]/(ε²) → Spec k, t = 0 | stalk map k → k[ε] not onto; corners of dimension 1 and 2 for B ≥ 1 | holds | none |
| 4.3 axis | mark of side Y, m = 2, B = 3 | axis y: 6 monomials; axis w is a unit there: corner 0 | holds | none |
| 5.1, 5.2 | least setup for d = 2; conic panel; Σ l_σ at the bound | d(s − j) > 12P ≥ q.c; cost(3) = 14, cost(−5) = 2; χ(M ⊗ H^(s−j)) = χ(M) + (s − j)rd ≤ r(d(s − j) + q.c) since c·d ≤ max(c, 0)·d ≤ q.c; h⁰(H^(s−j−c)) ≥ χ(O_D) + (s − j − c)d > (s − j − c)d − margin ≥ Σ l_σ | holds | none |
| 5.3 | M = 0; m = 2, B = 3, r = 1 | zero code, good of rank 0; corner of dimension 6 = r·m·B, not 12 | holds | C01 |
| 6.2, 6.3 | ranks in the five steps; λ = 2, j = 1, P = 1 | Q of rank j·a, B of rank j·b·a = rank of model_i; r copies of rank j·a and a copies of rank j·r both r·j·a; size ≤ z·j·b·a·P² ≤ λ·j·λ·P² = 4 | holds | C04 |
| 7.1, 7.3 | index [1] with charge not 1 on D_(m p^e); threshold in m | not neutral, no module; (good) quantifies m after q | holds | none |
| 7.2, 7.5 | Spec ℝ quaternions; empty family; non-torsion class; reduced X of characteristic p | ranks {2, 4, …}; r = 1; determinant gives r·[g] = 0; (g^m − 1)^(p^e) = 0 forces g^m = 1 | holds | none |
| 7.4 | n = 1; z replaced by z∘u, n = 5, u = 2 | α = 0, g = 1, one carrier; class becomes u⁻¹x = 3x | holds | none |
| 8.1 | cartesian square of Frobenius and ι_j | F⁻¹ of the zero scheme of (π^*t_c)^j is that of (π^*t_c)^(j p^e); affine base change | holds | none |
| 8.2, 8.4 | κ = 0, ε = 1, deg Δ = 0; general | padding = short = 2, fading degree −1; with + 1 in place of + 2 the degree is 0. deg(F⁻¹ ⊗ toll ⊗ route) = (m + B)deg Δ − short + 1 and (2m + B)deg Δ + 1 ≤ (2m + B)κε + 1 < ε·padding | holds | none |
| 8.3 | codimension budget; the two sequences | long = short·(m(ds + q.c) + 1) ≥ short·Σ_(i<m)(d(s − i) + q.c); the kernels of the two sequences have the twists (long − short + 1) − long = 1 − short and 1 − short, the same module | holds | none |
| 9.1–9.5 | ranks and errors | j·p^e copies of rank r·p^(2e) give j·r·p^(3e); 5 + 2 + 1 + 1 = 9; ceiling for J = m = A = P = 1 is 4 | holds | none |
| 10.1 | P = 1, σ = id; 𝔽₄, P = 2 | quotient by t^l is a channel with kernel t^l M; ω² ≠ ω, not k-linear | holds | none |
| 10.2 | h ≤ l | Σ_(a<h)(h − a) = h(h + 1)/2 vanishing positions | holds | none |
| 10.3(iii) | channel on a Frobenius push | kernel t^l·N_p = t^(lP)·M_p = t^B·M_p; scalars through c ↦ c^P = σ(c); r·p^(2e)·P² = r·p^(2(e+a)) | holds | none |
| 10.4, 10.5 | k = K(s), p = 2, e = 1; k perfect | push of rank 8r against #M = 4r: empty condition for r ≥ 1; perfect: ρ_e = p^(2e) on both sides, and a neutral E with V(E) ≅ the push is isomorphic to a push | holds | none |
| 11.1 | d = 2, c = 0, (h, l, N) = (1, 14, 1); p = 2, 3 | target = 2·29·9 = 522; ⌊log₂⌋ = 9, b = 1024; ⌊log₃⌋ = 5, b = 729; without + 1, 512 < 522; P = 729² = 531441 | holds | none |
| 12.1, 12.2 | n = 1; error budget; A | 9/(9N) = 1/N; A comes from 11.1(ii) for (overhead(D, c), A₀) and does not see n or the packet (J has no ε) | holds | none |
| SchemeAndStackFoundations §2.26 (added) | n = 1; double line; s = 0 | one layer M; O_(2D) has layers O_D, O_D(−1), the direct image of O_D fails; multiplication by 0 not injective | holds | none |
| SchemeAndStackFoundations §3.9 (added) | ℙ¹, O(1); two lines; u = 0; l = 2 | χ(O(n)) = 1 + n; 1 + n against 1 + 2n; infinite-dimensional quotient excluded; h⁰ = 2 not > 2 | holds | none |
| HeightsRationalPointsAndObstructions §2.30 (added) | B𝔾_m, O ⊕ O(2) on ℙ¹; infinite sum | End has 2 + 3 + 0 = 5 sections against 4; Hom(⊕O, O) = ∏O not quasi-coherent | holds | none |
| PurityForFlatCohomology §7.16 (added) | m = 0; quaternions; degree not constant | r = 1; {2, 4, …}; copies on finitely many open and closed pieces give the least common multiple | holds | none |
| EtaleCohomologyFoundations §F.9 (added) | Z = ∅; Z = X; A = 𝔾_m at a closed point | absolute classification; H² = 0; band i⁻¹𝔾_m has stalk the units of the strict henselisation, not of the residue field | holds | none |

## Supplier citations of the `*Needs:*` lines

"Open head" is the head of the open pull request that adds the cited roadmap; I opened each cited section there or on main and compared it with the use.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | RankGapsOnThickCrosses §§2.1 and 2.2 | open head of the pull request that adds it | yes |  |
| 0.1 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | open head of the pull request that adds RankGapsOnThickCrosses, as its SchemeAndStackFoundations §0.34 or §2.27; not on main | yes | cited in words; follows RankGapsOnThickCrosses |
| 0.1 | TwistedBundlesAndHermitianPencils Conventions (iii) | open head of the pull request that adds it | yes |  |
| 0.2 | RankGapsOnThickCrosses §§2.1, 2.2 and 2.7 | open head of the pull request that adds it | yes |  |
| 0.2 | TwistedBundlesAndHermitianPencils §1.1 | open head of the pull request that adds it | yes |  |
| 0.3 | TwistedBundlesAndHermitianPencils §4.3 | open head of the pull request that adds it | yes |  |
| 0.3 | EtaleCohomologyFoundations §0.7 | main | yes |  |
| 0.3 | RankGapsOnThickCrosses §2.2 | open head of the pull request that adds it | yes |  |
| 0.5 | RankGapsOnThickCrosses §§2.1, 2.2, 2.3 and 2.7 | open head of the pull request that adds it | yes |  |
| 0.5 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3 and 4.20 | main | yes |  |
| 0.5 | HeightsRationalPointsAndObstructions §2.6a | main | yes |  |
| 0.5 | HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes, which this roadmap adds) | unit added by this package | yes | id renumbered at the port (N01) |
| 0.5 | SchemeAndStackFoundations §2.11 | main | yes |  |
| 0.6 | RankGapsOnThickCrosses §§2.7 and 2.8 | open head of the pull request that adds it | yes |  |
| 0.6 | AlgebraicModuliForArithmeticGeometry §4.20 | main | yes |  |
| 0.6 | EtaleCohomologyFoundations §F.0.4 | main | yes |  |
| 0.6 | EtaleCohomologyFoundations Layer EC.3 (its section on gerbes neutralised along a closed subscheme, which this roadmap adds) | unit added by this package | yes |  |
| 0.7 | RankGapsOnThickCrosses §§2.2 and 2.7 | open head of the pull request that adds it | yes |  |
| 0.7 | TwistedBundlesAndHermitianPencils §3.1 | open head of the pull request that adds it | yes |  |
| 1.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | open head of the pull request that adds it | yes |  |
| 1.1 | SchemeAndStackFoundations Layer 2 (its section on layers of modules flat along a multiple divisor, which this roadmap adds) | unit added by this package | yes | id renumbered at the port (N01) |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | open head of the pull request that adds it | yes | R02: written without a sign |
| 2.1 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | open head of the pull request that adds it | yes | R02: written without a sign |
| 2.2 | RankGapsOnThickCrosses §§1.1, 2.2 and 2.3 | open head of the pull request that adds it | yes |  |
| 2.3 | RankGapsOnThickCrosses §§2.3 and 2.8 | open head of the pull request that adds it | yes |  |
| 2.3 | SchemeAndStackFoundations §0.29 | main | yes |  |
| 2.3 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of the pull request that adds RankGapsOnThickCrosses, as its SchemeAndStackFoundations §0.34 or §2.27; not on main | yes | cited in words; follows RankGapsOnThickCrosses |
| 2.3 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | open head of the pull request that adds it | yes | R02: written without a sign |
| 2.4 | RankGapsOnThickCrosses §1.2 | open head of the pull request that adds it | yes |  |
| 2.4 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | open head of the pull request that adds it | yes | R02: written without a sign |
| 3.1 | RankGapsOnThickCrosses §1.2 | open head of the pull request that adds it | yes |  |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | open head of the pull request that adds it | yes | R02: written without a sign |
| 3.1 | SchemeAndStackFoundations §0.29 | main | yes |  |
| 3.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of the pull request that adds RankGapsOnThickCrosses, as its SchemeAndStackFoundations §0.34 or §2.27; not on main | yes | cited in words; follows RankGapsOnThickCrosses |
| 3.2 | RankGapsOnThickCrosses §1.1 | open head of the pull request that adds it | yes |  |
| 3.2 | TwistedBundlesAndHermitianPencilsPartIII 20.2 | open head of the pull request that adds it | yes | R02: written without a sign |
| 3.2 | SchemeAndStackFoundations §3.3 | main | yes |  |
| 3.2 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of the pull request that adds RankGapsOnThickCrosses, as its SchemeAndStackFoundations §0.34 or §2.27; not on main | yes | cited in words; follows RankGapsOnThickCrosses |
| 4.1 | RankTestsAndBlockApproximationPartII 3.1 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 4.1 | RankTestsAndBlockApproximationPartII 3.2 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 4.1 | RankTestsAndBlockApproximationPartII 3.3 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 4.2 | RankTestsAndBlockApproximationPartII 2.1 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 4.2 | RankTestsAndBlockApproximationPartII 3.2 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 4.2 | RankTestsAndBlockApproximationPartII 3.3 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 4.2 | SchemeAndStackFoundations §§0.4 and 2.6 | main | yes |  |
| 4.3 | RankGapsOnThickCrosses §§1.1 and 1.2 | open head of the pull request that adds it | yes |  |
| 4.3 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | open head of the pull request that adds it | yes | R02: written without a sign |
| 5.1 | RankTestsAndBlockApproximationPartII 3.1 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 5.2 | RankGapsOnThickCrosses §1.2 | open head of the pull request that adds it | yes |  |
| 5.2 | RankTestsAndBlockApproximationPartII 3.1 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 5.2 | SchemeAndStackFoundations §§2.6 and 3.3 | main | yes |  |
| 5.2 | SchemeAndStackFoundations Layer 3 (its section on Riemann–Roch along a divisor and interpolation of germs on curves, which this roadmap adds) | unit added by this package | yes | id renumbered at the port (N01) |
| 5.3 | RankGapsOnThickCrosses §1.2 | open head of the pull request that adds it | yes |  |
| 5.3 | RankTestsAndBlockApproximationPartII 2.1 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 5.3 | RankTestsAndBlockApproximationPartII 3.2 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 5.3 | RankTestsAndBlockApproximationPartII 4.1 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 5.3 | WeightedBlowUps §6.2 | main | yes |  |
| 5.3 | SchemeAndStackFoundations §2.6 | main | yes |  |
| 5.3 | SchemeAndStackFoundations Layer 2 (its section on layers of modules flat along a multiple divisor, which this roadmap adds) | unit added by this package | yes | id renumbered at the port (N01) |
| 6.1 | RankTestsAndBlockApproximationPartII 3.2 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 6.2 | RankTestsAndBlockApproximationPartII 4.4 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 6.3 | RankTestsAndBlockApproximationPartII 3.3 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 6.3 | RankTestsAndBlockApproximationPartII 3.5 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 6.3 | RankTestsAndBlockApproximationPartII 4.3 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 6.3 | RankTestsAndBlockApproximationPartII 4.4 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 6.3 | RankTestsAndBlockApproximationPartII 6.5 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 6.3 | RankTestsAndBlockApproximation §§1.1, 1.2 and 1.3 | open head of the pull request that adds it | yes |  |
| 7.1 | RankGapsOnThickCrosses §§2.3 and 2.8 | open head of the pull request that adds it | yes |  |
| 7.1 | SchemeAndStackFoundations §0.29 | main | yes |  |
| 7.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of the pull request that adds RankGapsOnThickCrosses, as its SchemeAndStackFoundations §0.34 or §2.27; not on main | yes | cited in words; follows RankGapsOnThickCrosses |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIII 20.2 | open head of the pull request that adds it | yes | R02: written without a sign |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIII 20.4 | open head of the pull request that adds it | yes | R02: written without a sign |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIII 24.1 | open head of the pull request that adds it | yes | R02: written without a sign |
| 7.3 | RankGapsOnThickCrosses §2.3 | open head of the pull request that adds it | yes |  |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII 20.2 | open head of the pull request that adds it | yes | R02: written without a sign |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII 20.4 | open head of the pull request that adds it | yes | R02: written without a sign |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII 24.1 | open head of the pull request that adds it | yes | R02: written without a sign |
| 7.4 | TwistedBundlesAndHermitianPencilsPartIII 24.2 | open head of the pull request that adds it | yes | R02: written without a sign |
| 7.4 | TwistedBundlesAndHermitianPencils §§4.3 and 4.4 | open head of the pull request that adds it | yes |  |
| 7.5 | PurityForFlatCohomology §7.10 | main | yes |  |
| 7.5 | PurityForFlatCohomology Layer 7 (its section on twisted sheaves of a common rank on gerbes with torsion classes, which this roadmap adds) | unit added by this package | yes |  |
| 7.5 | HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes, which this roadmap adds) | unit added by this package | yes | id renumbered at the port (N01) |
| 7.5 | AlgebraicModuliForArithmeticGeometry §4.3 | main | yes |  |
| 7.5 | RankGapsOnThickCrosses §2.3 | open head of the pull request that adds it | yes |  |
| 8.1 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | open head of the pull request that adds it | yes | R02: written without a sign |
| 8.1 | TwistedBundlesAndHermitianPencilsPartIII 20.2 | open head of the pull request that adds it | yes | R02: written without a sign |
| 8.1 | TwistedBundlesAndHermitianPencilsPartIII 20.3 | open head of the pull request that adds it | yes | R02: written without a sign |
| 8.1 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of the pull request that adds RankGapsOnThickCrosses, as its SchemeAndStackFoundations §0.34 or §2.27; not on main | yes | cited in words; follows RankGapsOnThickCrosses |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII 20.2 | open head of the pull request that adds it | yes | R02: written without a sign |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII 20.3 | open head of the pull request that adds it | yes | R02: written without a sign |
| 8.2 | TwistedBundlesAndHermitianPencilsPartIII 20.4 | open head of the pull request that adds it | yes | R02: written without a sign |
| 8.2 | RankTestsAndBlockApproximationPartII 3.1 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 8.3 | RankTestsAndBlockApproximationPartII 3.4 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 8.3 | RankTestsAndBlockApproximationPartII 3.5 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 8.3 | RankTestsAndBlockApproximationPartII 4.3 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 8.3 | RankTestsAndBlockApproximation §§1.2 and 1.3 | open head of the pull request that adds it | yes |  |
| 8.3 | SchemeAndStackFoundations §2.6 | main | yes |  |
| 8.3 | SchemeAndStackFoundations Layer 2 (its section on layers of modules flat along a multiple divisor, which this roadmap adds) | unit added by this package | yes | id renumbered at the port (N01) |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIII 20.4 | open head of the pull request that adds it | yes | R02: written without a sign |
| 8.4 | SchemeAndStackFoundations §3.3 | main | yes |  |
| 9.1 | RankTestsAndBlockApproximationPartII 4.4 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 9.2 | TwistedBundlesAndHermitianPencilsPartIII 20.3 | open head of the pull request that adds it | yes | R02: written without a sign |
| 9.2 | RankGapsOnThickCrosses §2.3 | open head of the pull request that adds it | yes |  |
| 9.3 | TwistedBundlesAndHermitianPencilsPartIII 24.1 | open head of the pull request that adds it | yes | R02: written without a sign |
| 9.3 | SchemeAndStackFoundations §0.29 | main | yes |  |
| 9.3 | RankGapsOnThickCrosses §1.2 | open head of the pull request that adds it | yes |  |
| 9.4 | RankTestsAndBlockApproximationPartII 3.5 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 9.4 | RankTestsAndBlockApproximationPartII 6.5 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 10.1 | RankTestsAndBlockApproximationPartII 2.1 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 10.1 | RankTestsAndBlockApproximationPartII 3.2 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 10.1 | RankGapsOnThickCrosses §1.2 | open head of the pull request that adds it | yes |  |
| 10.2 | RankGapsOnThickCrosses §1.2 | open head of the pull request that adds it | yes |  |
| 10.2 | RankGapsOnThickCrossesPartII §15.2 | open head of the pull request that adds it | yes |  |
| 10.3 | RankTestsAndBlockApproximationPartII 3.4 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 10.3 | RankTestsAndBlockApproximation §1.1 | open head of the pull request that adds it | yes |  |
| 10.3 | RankGapsOnThickCrosses §2.3 | open head of the pull request that adds it | yes |  |
| 10.3 | RankGapsOnThickCrossesPartII §15.2 | open head of the pull request that adds it | yes |  |
| 10.3 | SchemeAndStackFoundations Layer 0 (its section on Frobenius on line bundles, thickenings and fibres) | open head of the pull request that adds RankGapsOnThickCrosses, as its SchemeAndStackFoundations §0.34 or §2.27; not on main | yes | cited in words; follows RankGapsOnThickCrosses |
| 10.4 | RankTestsAndBlockApproximationPartII 3.5 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 10.4 | RankTestsAndBlockApproximation §§1.1 and 1.3 | open head of the pull request that adds it | yes |  |
| 10.4 | RankGapsOnThickCrossesPartII §15.2 | open head of the pull request that adds it | yes |  |
| 10.4 | RankGapsOnThickCrosses §2.3 | open head of the pull request that adds it | yes |  |
| 10.5 | RankGapsOnThickCrossesPartII §§15.1 and 15.2 | open head of the pull request that adds it | yes |  |
| 10.5 | RankGapsOnThickCrosses §2.3 | open head of the pull request that adds it | yes |  |
| 11.1 | RankTestsAndBlockApproximationPartII 3.1 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 12.1 | RankGapsOnThickCrossesPartII §15.2 | open head of the pull request that adds it | yes |  |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIII 24.1 | open head of the pull request that adds it | yes | R02: written without a sign |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIII 24.2 | open head of the pull request that adds it | yes | R02: written without a sign |
| 12.1 | TwistedBundlesAndHermitianPencils §4.4 | open head of the pull request that adds it | yes |  |
| 12.2 | RankTestsAndBlockApproximationPartII 6.4 | no: on main, at no open head, not in the merge order (R01); the section is in the design under review on the board | yes, in that design | R01; no sign |
| 2.30 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2, 4.3 and 4.20 | main | yes | the unit this package adds to HeightsRationalPointsAndObstructions Layer 2; §4.20 gives the class of a banded gerbe on an arbitrary site, with its orientation |
| 2.30 | SchemeAndStackFoundations §2.22 | main | yes | the unit this package adds to HeightsRationalPointsAndObstructions Layer 2; §2.22 has Azumaya algebras and the gerbe of local splittings with its 𝔾_m band |
| 7.16 | AlgebraicModuliForArithmeticGeometry §§4.3 and 4.20 | main | yes | the unit this package adds to PurityForFlatCohomology Layer 7; §4.3 has neutralisations and `h2Classification` (band-preserving equivalence classes of gerbes are in bijection with the derived second cohomology), §4.20 the class with its orientation |
| 7.16 | HeightsRationalPointsAndObstructions Layer 2 (its section on twisted modules on 𝔾_m-banded gerbes) | unit added by this package (its §2.30) | yes | the unit this package adds to PurityForFlatCohomology Layer 7; cited in words; the unit states locally free modules of weight one, the tautological module and the descent of End(E), which (a) and (c) use; id renumbered at the port (N01) |
| 7.16 | SchemeAndStackFoundations §2.22 | main | yes | the unit this package adds to PurityForFlatCohomology Layer 7; §2.22 has `SchemeBrauerGroup.toCohomologicalBrauer` and the gerbe of local splittings |
| F.9 | AlgebraicModuliForArithmeticGeometry §4.20 | main | yes | the unit this package adds to EtaleCohomologyFoundations Layer EC.3; the class construction through an injective, on an arbitrary site |
| F.9 | SchemeAndStackFoundations §2.11 | main | yes | the unit this package adds to EtaleCohomologyFoundations Layer EC.3; exactness of the direct image along a finite morphism, a closed immersion being finite |

## The dependency check and the section check

The dependency check, on the README as it is:

```text
depcheck: 90 roadmaps, 379 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. It does not see RankTestsAndBlockApproximationPartII, which has no line in the merge order (R01).

The section check, on the README as it is:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 0eaa575); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at ba2c7a7)
sections: 0 finding(s) against 35ca9963f5c5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The same check on a copy with the sign restored on the 46 citations of Part III and nothing else changed (R02):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 0eaa575); TwistedBundlesAndHermitianPencilsPartIII (#8113 at 0f6964b); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at ba2c7a7)
sections: 0 finding(s) against 35ca9963f5c5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- **Read whole:** the README (2088 lines, 46 numbered sections in five layers, each with a `*Needs:*` line, a Locator and a Status), `Suggested.lean` (51 lines, no declaration), the five addition units, `additions.json`, `sources.toml`, the filed text and the reports of the earlier rounds.
- **Declarations:** 0 read, 0 to compare. The module docstring names the four headline statements (carried classes 0.1–0.3, codes of good modules 5.3, common rank 7.5, compression 12.1–12.2) as not statable and says which carriers are missing. I agree for each: neither pinned library has the Godement cochain rings on the small étale site, panels, twisted bundles, codes or paths (Mathlib has `AlgebraicGeometry.Scheme.smallEtaleTopology`; Tau Ceti has gerbes on sites and `LineBundleClass.IsAmple`, which do not make `Gerb(X)` or a twisted bundle of an index statable). 11.1 is arithmetic of naturals around a ceiling defined from deformation data and is rightly left to the README. Nothing is padding, nothing statable is missing, no `set_option`, no sorry'd data.
- **Targets:** 46 sections and 5 addition units, each put through the adversarial pass (table above); 74 Checks evaluated against the statements of their sections and against the other Checks on the same object. None is false. None is vacuous in a way that matters; the Check of 0.4 on finite type records a hypothesis and tests nothing, and says so.
- **Library declarations at the pins:** 8 of Mathlib (`QuotSMulTop.map_first_exact_on_four_term_exact_of_isSMulRegular_last`, `Submodule.le_of_le_smul_of_le_jacobson`, `Nat.ModEq.pow_totient`, `iterateFrobeniusEquiv`, `Nat.log`, `Nat.lt_pow_succ_log_self`, `Nat.pow_log_le_self`, `AlgebraicGeometry.Scheme.Modules`) and 9 of Tau Ceti (`TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, `TauCeti.AlgebraicGeometry.InvertibleSheaf`, `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple`, `TauCeti.AlgebraicGeometry.isRegularLocalRing_stalk_of_smooth`, `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom`, `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`, `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso`, and in the unit for SchemeAndStackFoundations §3.9 `AlgebraicGeometry.Scheme.IdealSheafData.eulerCharBelow_sub_tensor_sheaf` and `AlgebraicGeometry.Scheme.Modules.eulerCharBelow_tensor_of_finite_support`): each exists under the name given. `IsAmple` has compactness as a field, so "X has an ample invertible sheaf" gives the quasi-compactness that the route of PurityForFlatCohomology §7.16 uses.
- **Sibling citations:** 130 on `*Needs:*` lines of the README and 7 on those of the added units (table above; the units for SchemeAndStackFoundations §§2.26 and 3.9 cite only sections of their own roadmap). 66 of the README's and 6 of the units' resolve on main or at an open head and state what is used; 8 of the README's and 1 of the units' are to the units this package adds; 25 are to Part III, which resolve once signed (R02); 31 are to RankTestsAndBlockApproximationPartII (R01). The prose citations beyond the `*Needs:*` lines were checked too: RankGapsOnThickCrosses Conventions (i)–(iii), §2.5 and §2.7(i)–(iii) with its Checks on the weight and on the class sign; RankGapsOnThickCrossesPartII §§15.1–15.3 with the Check ρ_1 = 8; TwistedBundlesAndHermitianPencils §4.5 and its Scope paragraph, which places carried classes, pair classes and their comparison with pointed gerbes in this part, so Layer 0 has one owner; TwistedBundlesAndHermitianPencilsPartII Conventions (i); TwistedBundlesAndHermitianPencilsPartIII §25.1 and the Checks of its §§20.1, 20.2 and 24.2; DivisorClassesOnSurfacesOverFiniteFields §§8.1, 8.4 and 10.6–10.8; WeightedBlowUps §6.2, whose Tor-vanishing for monomial ideals gives the filtration of O/(x^m, t^B) that 5.3 uses, the panel being noetherian.
- **Supplier additions:** five units. Ids against main: SchemeAndStackFoundations Layer 2 ends at 2.25 and Layer 3 at 3.8; HeightsRationalPointsAndObstructions Layer 2 at 2.29; PurityForFlatCohomology Layer 7 at 7.15; EtaleCohomologyFoundations Layer EC.3 at F.1, with F.2 a group label of the next layer and F.9 used nowhere. Each unit is stated in its supplier's generality, has a needs line, no record line and no gap, and is not stated already (SchemeAndStackFoundations §3.3 has Riemann–Roch for vector bundles on curves; the divisor sequences that the pull request of RankGapsOnThickCrosses adds are for vector bundles; HeightsRationalPointsAndObstructions §2.6a is for μ_n-bands over noetherian schemes; PurityForFlatCohomology §7.10 names a twisted sheaf in its route only). The needs of the units point down the merge order: EtaleCohomologyFoundations (line 56) to AlgebraicModuliForArithmeticGeometry (line 45), PurityForFlatCohomology (line 257) to HeightsRationalPointsAndObstructions (line 169), and no cited roadmap cites back. The derivations were recomputed (the layers statement in both directions; the three clauses of §3.9; the constant rank in §7.16 from finitely many open and closed pieces; the five-term sequence of F.9 from the open–closed sequence).
- **Locators:** all 14 of OAI26TCD (Definitions 3.2–3.3, 3.5 and 3.6, Theorem 3.11, Definitions 10.1–10.2 and Lemma 10.3, Lemma 10.5, Definition 10.6, Propositions 10.7 and 10.8, Definition 11.1, Lemma 11.2, Proposition 11.3 to Lemma 11.6, Lemma 12.1, displays (12.1) and (12.2), Sections 12.2–12.3): each is on the printed page given and says what the table says of it. Of OAI26lib I opened eleven files at the commit of the manifest: JetCompression/Proof.lean (Request, size, target, setup, exists_pow, polynomial, compressed and the instance compression: 11.1, 12.1, 12.2), JetCompression/Spec.lean (HitsCarrier, Compressed, Compression: 10.4, 12.1), JetCompression/Packet.lean (Packet, Packet.GU, packet: 7.3, 7.4), JetCompression/Good.lean and SurfaceFlags/Fit.lean (1.1), HermitianEndpoint/Spec.lean (Admissible, Samples, Abundant, Available with 3 ≤ c: 2.2–2.4), GabberTheorem/Statement.lean (the class Gabber: 7.2), Gerbes/AbsClass.lean (every declaration named in 0.1 and 0.2, and the docstring on the sign), Gerbes/Carries.lean and Gerbes/HasClass.lean (0.3) and Gerbes/GenericClass.lean (0.4; C02). The statements agree with the README's, with the departures the README declares (bundles with neutral restriction in 2.3 and 10.4; any universe).
- **Policy:** the pull request changes only this package's folder, its additions and its reports; no pull-request number, process narrative or machine path in the README or the Lean file; no `lemma`; every section has a Locator.
- Filed text: 14 sections compared (Conventions and §§1–13 of board issue 40792, with the scope paragraph); departures: none. The rows `corrected: F11` (§2(c), sampling over bundles with neutral restriction), `corrected: F02` (§§10(d) and 12, hits and compression through modules, with 10.5 on smooth panels) and `corrected: C04` (clause (2) of the addition of §5, finite-dimensional quotients) of the earlier repairs were checked against the present 2.3, 10.4–10.5, 12.1–12.2 and the unit for SchemeAndStackFoundations §3.9, and each holds. Statuses are carried as filed. The filed citations of "Part I §6" follow that text to Layer 0 here, where TwistedBundlesAndHermitianPencils places it; those of RankTestsAndBlockApproximationPartII are carried under ids no accepted text yet fixes (R01).

## Not verifiable

- The remaining files of OAI26lib named in Locators (about thirty, among them HermitianEndpoint/PushSpec.lean and DilateSpec.lean for 3.1 and 3.2, JetCompression/SheafCodes for 8.1–8.4, JetCompression/Synthesis.lean for 9.1–9.5 and Assembly/TateSurface.lean for the closed terms): not opened in this pass. The statuses "proved in the collection's Lean development" of those sections stay as filed.
- Nothing was built: I ran no Lean. The claim that `Suggested.lean` elaborates is the earlier report's.
- The section check's output does not list the heads of TwistedBundlesAndHermitianPencils or TwistedBundlesAndHermitianPencilsPartII among those it read, although the README cites both with signs and no line is reported unresolved; I could not tell from the output how those citations were resolved, and checked them by hand at the open heads.
- Ownership against open work was checked in the open roadmap pull requests whose files I was given (92) and on main; not beyond them.

Source independence: 13 passages compared with 2 sources, none shared; largest share OAI26lib, 43 of 57 locators; contents compared with the folders of OAI26lib, a code library with no table of contents (Layer 0 draws on Gerbes, Layer 1 on HermitianEndpoint, CoherentSheaves and SurfaceFlags, Layers 2–4 divide JetCompression by what 12.1 needs, with GabberTheorem inside Layer 3), and with Sections 10–12 of OAI26TCD, whose arrangement the table in Scope shows is not followed: independent.
Research link: 12.1 is the compression input of the exclusion statement from which TwistedBundlesAndHermitianPencils deduces the Tate conjecture for divisors on surfaces over finite fields (OpenAI 2026, manuscript Theorem 3.11 and formal library); 7.5 applies the Brauer comparison of Gabber and de Jong (PurityForFlatCohomology §7.10). Rests on the README's Summary and the sources opened.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test: the headlines 0.1–0.3, 5.3, 7.2 and 12.1 are declarations of the OpenAI collection (openai/math, lean/OAI, opened at commit 25d68c0; not refereed). Field: algebraic geometry. No source author matches the pull request's author. Fit: input of TwistedBundlesAndHermitianPencils §4.5.

## Source issues

- none

## For the human reviewers

- RankTestsAndBlockApproximationPartII, the supplier of codes and of the extraction statement for Layers 2–4, is a design under review on the board with no line in the merge order (R01): hold this package for it, or have its definitions stated here.
- The general form 7.5 of the common rank has no formal counterpart; it rests on PurityForFlatCohomology §7.10 (Gabber and de Jong), whose sources I did not open. The formal library carries the form 7.2.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c86b6bdb7ffa3b7e5146a9f1029834e474dd27a6", "job": "RT-TwistedBundlesAndHermitianPencilsPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
