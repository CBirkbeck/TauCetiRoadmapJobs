<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43695#issuecomment-7991675759 -->
Red team round 2 pass b (claude) of ab0058d

Verdict: needs_changes

**Source independence:** 14 passages compared with 2 sources (6 of OAI26TCD: display (12.1), Lemma 12.1, Definition 12.2, Section 12.3, Proposition 10.7, Section 12.4; 8 of OAI26lib: the docstrings of `shifted`, `stabilizers`, `exists_sampler`, `Cost.Le`, `Small`, and the headers of RegularPull.lean, Compare.lean and Tame.lean), none shared beyond four-word mathematical phrases; largest share OAI26lib, 26 of 36 locators; contents compared with OAI26lib's folders HermitianEndpoint and BoundedGerbeExponent: independent (Root.lean serves 1.2 and 6.1–6.3, Compare.lean 7.1–8.4, Proof.lean 9.2 and 11.1; the order of the sections is forced by the needs of 8.4, 11.1 and 12.2–12.4).

**Research link:** Layers 1–3 prove the three endpoint statements behind compression, and Layer 4 the exclusion statement, steps of the formal route to the Tate conjecture for divisors on surfaces over finite fields (OpenAI 2026, OAI26TCD Section 12; OAI26lib Assembly/TateSurface.lean). Rests on the README's Summary and on both sources as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, lean/OAI, commit 25d68c0; declarations opened), which carries every headline. Field: algebraic geometry, mathematics. Authors OpenAI; no match with the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The needs lines and Dependencies paragraphs cite TwistedBundlesAndHermitianPencilsPartIV without the section sign, so the section check reads none of these citations, although Part IV is now an open roadmap and the signed form resolves

   Re-raised: RT~1a/N03, RT~1b/N02.

   An implementer, and the merge order built from the needs lines, lose the supplier edge from every
   section of this roadmap to Part IV, the roadmap whose three endpoint statements this one exists to
   prove; and four of the cited numbers (1.1, 1.2, 3.1, 12.1) are also sections of this roadmap, so
   that on a needs line an unsigned `1.1` cannot be told from this roadmap's own 1.1. The citations stand on 35 lines
   (the needs lines of 3.1, 4.1, 7.3, 8.4, 10.3, 11.1, 11.2 and 12.1–12.4 and the four Dependencies
   paragraphs; first at line 378), in the form `TwistedBundlesAndHermitianPencilsPartIV 1.1`, for twelve
   sections: 0.3, 0.4, 0.7, 1.1, 1.2, 2.1, 2.2, 2.3, 2.4, 3.1, 3.2 and 12.1.

   How I know. The section check on this head lists the roadmaps whose citations it read at their open
   heads: Part III, RankGapsOnThickCrosses and its Part II, TwistedBundlesAndHermitianPencils,
   PlanarPricesInPositiveCharacteristic and RankTestsAndBlockApproximation. Part IV is not among them,
   so its twelve sections were not looked up. The repair of round 1 left the form alone because "neither
   roadmap is on main or in an open pull request, so the signed form is refused until they are". For
   Part IV that is no longer so: its roadmap is an open pull request (head 0205b7e), and the same README
   cites it with the sign on 29 other lines (prose and contracts). I ran the section check on a private copy of the README in
   which only these citations were given the sign: it then reads Part IV at that head and all twelve
   sections resolve; the dependency check on that copy still reports `0 problem(s)`. I opened the twelve
   sections there and each states what is used (table below).

   The smallest repair: on the needs lines and in the Dependencies paragraphs, write
   `TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1` (and likewise on each of the 35 lines)
   in place of the unsigned form. Do not sign the citations of
   RankTestsAndBlockApproximationPartII in the same pass: that roadmap is still neither on main nor an
   open pull request, and on that copy the signed form of its five sections is refused
   (`UNRESOLVED … no roadmap has that name`, five lines). For it the round-1 reason stands (N01).

One finding (S01, P2, re-raised), three small corrections and two format notes. The mathematics of
the 26 targets and of the six supplier units was recomputed and no statement was found false; both
round-1 findings and all round-1 corrections are repaired at this head.

Source independence: 14 passages compared with 2 sources (6 of OAI26TCD: display (12.1), Lemma 12.1, Definition 12.2, Section 12.3, Proposition 10.7, Section 12.4; 8 of OAI26lib: the docstrings of `shifted`, `stabilizers`, `exists_sampler`, `Cost.Le`, `Small`, and the headers of RegularPull.lean, Compare.lean and Tame.lean), none shared beyond four-word mathematical phrases; largest share OAI26lib, 26 of 36 locators; contents compared with OAI26lib's folders HermitianEndpoint and BoundedGerbeExponent: independent (Root.lean serves 1.2 and 6.1–6.3, Compare.lean 7.1–8.4, Proof.lean 9.2 and 11.1; the order of the sections is forced by the needs of 8.4, 11.1 and 12.2–12.4).

Research link: Layers 1–3 prove the three endpoint statements behind compression, and Layer 4 the exclusion statement, steps of the formal route to the Tate conjecture for divisors on surfaces over finite fields (OpenAI 2026, OAI26TCD Section 12; OAI26lib Assembly/TateSurface.lean). Rests on the README's Summary and on both sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, lean/OAI, commit 25d68c0; declarations opened), which carries every headline. Field: algebraic geometry, mathematics. Authors OpenAI; no match with the pull request's author.

## Earlier findings at this head

| earlier remark | state | witness at this head |
|---|---|---|
| RT~1a/F01 (9.2 lacked the characteristic) | repaired | 9.2 opens "Let U be a panel of degree d over k, of characteristic p, R a path of U, …" (line 882); 10.3 opens "Let k be algebraically closed of characteristic p" (line 963). OAI26lib `shifted` is stated under `[Fact (ringChar k).Prime]` (Proof.lean, OAI26lib lines 29–42 of that file). |
| RT~1a/F02 (4.1 used a degree bound stated for geometrically connected curves) | repaired | 4.1 (positive)(1) now applies SchemeAndStackFoundations §3.2 "to C over the field k′ = H⁰(C, O_C)" and transfers the inequality (lines 433–439); §3.1 is on the needs line (line 467) and in the contracts (line 1549). Recomputed: e = [k′ : k], deg_k = e·deg_k′, g_C = e·g′, so deg_k > 2e·g′ − 2 gives deg_k′ > 2g′ − 2/e ≥ 2g′ − 2. For ℙ¹ over 𝔽₄ read over 𝔽₂: e = 2, g′ = 0, O(−1) has degrees −1 and −2 and is acyclic, O(−2) has H¹ = 𝔽₄. No new error. |
| RT~1a/C02 (8.4, the map of the closed fibre) | repaired | "the direct image along the jet Frobenius X_(p^q) → X of the restriction of E′ to X_(p^q)" (line 771). |
| RT~1a/N02 (8.2, C unquantified) | repaired | "for every n ∈ ℕ, every line bundle C on X, every twisted line T small for (L, n, C)" (lines 686–687). |
| RT~1a/N01, RT~1b/N01 (private lemmas) | repaired | "(br_kill, a private lemma, reached through exclusion_of_boundedExponent)" (line 1152), likewise `bound_of_exponent` (line 1196). Both are `private lemma` in Arithmetic.lean. |
| RT~1b/C01 (separatedness in the unit on unit loci) | repaired | The unit says "Every nonempty finite intersection of these loci is affine, so the Čech complex of this cover computes the cohomology of every quasi-coherent module"; the unit on deformation says "when every nonempty finite intersection of members of 𝔘 is affine, as on a separated Z′". Recomputed on ℙ²: U_0 ∩ U_1 is the basic open of x_1/x_0 in U_0. No new error (a scheme with an ample line bundle is separated in any case, so the clause is not stronger than before). |
| RT~1b/C02 (Layer 3 example, direction) | repaired | "receives, from an iterated extension of r copies of O(y) ⊗ O(−1) = O, a morphism bijective at the given points" (lines 1086–1088); degree r − r = 0 on ℙ¹. |
| RT~1b/C03 (first Check of 0.1) | repaired | "0.1 covers that case too, with a C that may depend on f, and claims no constant of that form" (lines 223–224). |
| RT~1a/C01, RT~1b/C04 (shared ids of the units) | not changed, by the rules of the board | See C02 below: one remark. |
| RT~1a/N03, RT~1b/N02 (unsigned citations) | not repaired; the reason given no longer holds for one of the two roadmaps | See S01. |

## C01 — The statement of 12.2 appeals to 11.2(b), which 12.2 neither needs nor lists

12.2 is an implication "given … the compression statement", and its last sentence (line 1167) adds
"by 11.2(b) that form holds for it". Under the hypothesis the geometric form already holds, by
TwistedBundlesAndHermitianPencilsPartIV §12.1, which the sentence itself cites; 11.2 is not on the
needs line of 12.2, so a reader cannot tell whether 12.2 is conditional or rests on 11.2. Either end
the sentence at "(… derives that form from the compression statement)", or keep the clause and add
11.2 to the needs line and to the Dependencies paragraph of Layer 4.

## C02 — Three of the ids the units carry are certain to be taken first, by a supplier of this roadmap

§§0.32, 2.26 and 2.27 of SchemeAndStackFoundations are also the ids of sections that
RankGapsOnThickCrosses adds there (fibres and the projection formula; étale direct images along
integral morphisms; Godement cochains), and this roadmap needs RankGapsOnThickCrosses, so that one
merges first; §§3.9 and 4.26 are also added by other open work. The second to merge renumbers its
addition and its citations. Nothing else follows from it; the needs lines already cite the units by
layer and title.

## C03 — The unit on simultaneously nonspecial twists does not name the one-bundle case that the pinned Tau Ceti proves

The unit (SchemeAndStackFoundations §3.10 in this package) cites the pinned
`subsingleton_cohomology_one_of_smooth_of_two_mul_genus_sub_two_lt_eulerDegree` for its first step,
but not `TauCeti.AlgebraicGeometry` `exists_groundField_twist_step` and
`exists_groundField_nonspecial_twist` (file `TauCeti/AlgebraicGeometry/Curves/NonspecialTwist.lean`),
which prove the same descent for one line bundle: over a separably closed field, some twist has
h⁰ = 1 and H¹ = 0, by lowering h⁰ one point at a time. The unit is not that statement (it takes
finitely many bundles at once and prescribes the degree δ, with deg L_i + δ ≥ g − 1), so it stays;
an implementer should be pointed to the pinned step, which is the unit's inductive step for a single
bundle. Add the two names to the unit's needs line and a sentence in its route saying what the
pinned theorems cover and what the unit adds.

## N01 — The citations of RankTestsAndBlockApproximationPartII stay unsigned until that roadmap is an open pull request

Lines 1075–1077 and 1111–1113. The signed form is refused today (S01); the port writes it. The
prose at line 1063 and the contract at line 1517 already carry the sign.

## N02 — 8.3 stands under Layer 2's "of characteristic p", while its status line says the library's form holds in any characteristic

If 8.3 is meant in every characteristic, say so in its first sentence ("Let k be infinite, of any
characteristic"); if not, the status line's "of any characteristic" describes more than 8.3 claims.

## Verified sound

Counts: 0 declarations of `Suggested.lean` (the file declares nothing; its docstring, read whole,
names the five headlines and the carriers each lacks); 26 targets and 6 supplier units read, every
line; 78 library declarations in 21 files and 10 manuscript locators verified; 60 Checks (46 of the
README, 14 of the units) and 7 worked examples read, those with an explicit instance recomputed
(table below); 86 cross-roadmap items on the 26 needs lines, and those of the 6 units, resolved at
main, at the open heads or, for one roadmap, in its design on the board.

**Headline theorems.** Good pushes (3.1), vanishing on dilated families (4.1), availability (11.1),
compression (11.2(b)), exclusion from bounded exponent (12.3–12.4). None is statable at the pins:
panels, paths, dilated families, Gerb(X) and twisted bundles have no carrier in the pinned Mathlib
or Tau Ceti (grep for flags, panels and Godement cochain rings: none). The module docstring names
each with what it lacks. Nothing is padding: there is no declaration. The two imports exist at the
pin (`TauCeti/AlgebraicGeometry/Frobenius/Iterate.lean`, `TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`).
No `set_option`, no `lemma`, no sorry'd data.

**Adversarial pass.**

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conv. (i) Check | ℙ¹, p = 2; 𝔸¹ | F_1^*O(1) = O(2); F_1⁻¹V(x) = V(x^p) | true | — |
| Conv. (ii) Check | ℙ¹, points (0:1), (1:0) | x + y takes values 1, 1; x vanishes at (0:1); Hom(O(1), O) = 0 | true | — |
| 0.1(a) | X = Y = ℙ¹, f_e Frobenius, M = O(−1), b = 0; f = id | f_e^*M = O(−p^e), regular at C iff C ≥ p^e − 1, unbounded in e; f = id gives C = b | true; C depends on f | — |
| 0.1(a) route | resolution length ℓ > cd(Y) | H^i(f^*M ⊗ K^n) shifts to H^(i+ℓ) of the last kernel, 0; terms f^*L^(−c), c in a finite interval, regular at max b_c | true | — |
| 0.1(b) | N regular at d, f^*A regular at C | tensor rule: d + C + t₀ | true | — |
| 1.1(i) | m = 0; 𝔸¹, m = 1, q = 1 | both empty; F⁻¹V(x) = V(x^p) | true | — |
| 1.1(ii) | product path, j ≤ p^a; j = p^a + 1 | τ ↦ τ^(p^a) = 0 iff j ≤ p^a; for j = p^a + 1 it is ≠ 0 | true; bound sharp | — |
| 1.2(iii)–(v) | j = m = 1, a = 0; m = 0; j = 1, a = 0, m = 2 | (id, id); (id, empty map); x ≠ 0 on D_2, no return | true | — |
| 1.2(v) | composite with the jet Frobenius | ι_R∘jet∘JF = (X_(jp^q) ⊂ 𝒳)∘F_(q+a) by naturality | true | — |
| 3.1 (good) | p = 2, q = 3, r = 1, d = 2, χ(E) = 5 | Σ_(i<8)(5 − 2i) = −16 ≤ 384; twist exponent n·p^q − i ≥ 2p^q + 1 for n ≥ 3; rank r·p^q·p^q | true | — |
| 3.1, perfectness | k = 𝔽₂(s) | fibre of F_(1*)O at a rational point of a smooth curve has dimension 4 ≠ 2 | hypothesis needed | — |
| 3.1 (layers) | m = 0 | C_(j,0) empty, the zero module | true | — |
| 4.1 (positive) | s > m, a < m·p^q, deg A ≥ 1, deg Δ ≥ 0 | s·p^q − a > (s − m)p^q ≥ p^q; a·deg Δ + p^q·deg A ≥ p^q | true | — |
| 4.1 (positive)(1) | C = ℙ¹ over 𝔽₄ read over 𝔽₂ | see the table of earlier findings | true | — |
| 4.1 (negative) | constant family, m = 1, A = O_C, M = O | degree bound (m·p^q − 1)deg Δ + p^q·deg A ≤ p^q(m·deg Δ + deg A) ≤ −p^q; at deg A = 0 the section 1 survives | true; inequality strict | — |
| 6.1(a) | ℤ/4, r = 2, n = 4, x = 2, y = 0; n = 0 | 2x = 2y, 4x = 4y, x ≠ y; n = 0 forces r = 1 | true; coprimality needed | — |
| 6.1(b) | n = 1; n = 0, r = 1 | M = O; α = 1, T ≅ tl(V(T)) | true | — |
| 6.2 | hypotheses of (L2), third clause | curv K = 1 = g^n; i_j^*K = tl(V^(p^a)) = T^n; n invertible on X_j as p ∤ n | applies | — |
| 6.3 | n = 1, V = O, T = 1 | g = 1, T′ = 1, M = O_D | true | — |
| 7.1 | n = 3, r = 2, v = (2, 1); ceiling variant | u = (1, 0), w = (1, 2), L_1^4L_2^2L_1^(−3) = L_1L_2^2; ceiling gives u = 2 = r, w = −2 | true | — |
| 7.2 | n = 1; n = 0 with β ≥ 1 | small iff T·tl(C) = 1; no digit below 0, so nothing is small | true | — |
| 7.3 | r = p^a prime to n | (T·tl(lattice u)^(−1))^n = tl(lattice(v)^(p^a)·lattice(u)^(−n)) = tl(lattice w) | true | — |
| 8.1 | ℙ¹, L = O(1); N = 0 | O regular at −1, O(−1) at 0 and not −1: cost 1; Σ v_i c_i ≤ N·Σ c_i | true | — |
| 8.2 | c = 2, n = 3, t = 2, d = 7; n = 0; p = 2, n = 4 | 21 − 19 = 2 ≥ 0; p^q ≡ 1 mod 0 only for q = 0; 2^q ≢ 1 mod 4 for q ≥ 1 | true | — |
| 8.3 | 𝔽₂, ℙ¹, three rational points | the four sections 0, x, y, x + y each fail at one point | k infinite needed | — |
| 8.4 | rank of the jet Frobenius | p^q·p^(2q) = p^(3q); closed fibre filtered by p^q copies of F_(q*)V(G ⊗ T^(−p^q)) | true | — |
| 9.1 | k[τ]/(τ²), a = (3 5; 7 −3) and (3 5; 7 4) | det(1 + τa) = 1 and 1 + 7τ; det(S ⊗ L) = (L³ ⊗ det A)^r | true | — |
| 9.2 | t = d₁ − c | S^∨ ⊗ H^(−t) regular at c + t = d₁; bound max(c − t, c + t) = c + \|t\| | true | — |
| 10.1 | r = 3, g = 1, N = 2; ℙ¹ | rank 9, degree 2·4·3 − 2·9 = 6, r·deg = 18 = 9·2; g = 0: degree r − r = 0 | true | — |
| 10.1, nonspecial step | L = O(−r·y − z), δ = r + g | deg + δ = g − 1; then h⁰(A(−ry)) = 1 and its section is a unit at z | true | — |
| 10.2 | M of degree 0 | rank 1, r·0 ≤ c | a cloud with (c, r, 1) | — |
| 10.3 | χ of the payload on D | y·χ(E) + rank E·deg F_a^*V ≤ y·r·(χ(H^(b′+g₀)\|_D) + c) | bounded by C·y·r·d | — |
| 11.1, scale | p = 2, r₀ = 3, β = 2, N = 1, h = 2 | t = 3, A = 15, r = 16, 16² = 2⁸, 3·16·16 = 768 ≤ 2¹⁵; with A = 9, 768 > 512 | true; the summand p is needed | — |
| 11.2(b) | k infinite | #k ≥ 2d for every d | extraction applies | — |
| 12.1 | N = 1; x = 0; x < 0 | 0 = 0; g⁰ = 1; (\|x\|·u) kills when x·u does | true | — |
| 12.2 | x ≠ 0, c_Δ ≥ 1; t = 0 | 1 ≤ b = \|x\|·c_Δ ≤ κ·c_Δ; b = 1 | true; B chosen before t | — |
| 12.3 | ℓ = p | excluded by Excl(k); the bound is then trivial | true | — |
| 12.4 | the seven classes of the library's instance | ExpansionLaw, PushLaw, Coding.Theorem, MasterGap, Fld.Generic, Carrier.Compression, GeometricDeformation | seven, one each | — |
| unit §0.32 | Spec k[τ]/(τ^j); a = 0 | ρ is Spec of c ↦ c^(p^a); I = 0 and ρ = i⁻¹ | true | — |
| unit §2.26, general position | arbitrary points, residue fields larger than k | det is a nonzero polynomial over κ(z_i); its coefficients in a k-basis give a nonzero polynomial over k, which has a non-root in k^s | true without finite type | — |
| unit §2.26, unit loci | ℙ², A = O(1) | three coordinates; two forms have a common zero | true | — |
| unit §2.27 | V(t²) ⊂ 𝔸¹ × ℙ¹, O(1); elliptic curve, O ⊂ O(P) | h⁰ = 4; O(P) not generated as H¹(O) ≠ 0 | true; hypothesis needed | — |
| unit §3.9 | ℙ¹, E = O ⊕ O(5); r = 1, 2 | H⁰(E(−6)) = 0, H⁰(E(−5)) ≠ 0; syz(κ(z)) = O(−z); r = 2 gives an extension of O(−z) by O(−z) (computed with a + bu ∈ (u²)) | true | — |
| unit §3.10 | g = 1, L = O, δ = 0; deg L + δ = g − 2 | O(P − Q) has H¹ = 0, O has H¹ = k; χ = −1 forces H¹ ≠ 0 | true; bound sharp | — |
| unit §4.26 | r = 1; the two matrices of 9.1 | End⁰ = 0 and E′ = Λ′; determinants 1 and 1 + 7τ | true | — |

**Supplier citations.** Roadmaps on main were read on main; the others at the head of the open pull
request that adds each. One row per citation, each roadmap under its full name. A section of SchemeAndStackFoundations or
AlgebraicModuliForArithmeticGeometry cited by its layer and title, and not marked as a unit of this
package, is one that RankGapsOnThickCrosses adds; it was read at the head of that roadmap.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle, with uniform constants) | yes, at the head of RankGapsOnThickCrosses | yes | regular resolutions with terms L^(−c), c in a bounded interval; rule (d) gives q(b + C) when f^*L ≅ K^q |
| 0.1 | SchemeAndStackFoundations §2.6 | yes, main | yes | Serre vanishing |
| 1.1 | SchemeAndStackFoundations §0.29 | yes, main | yes | absolute Frobenius and iterates |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius through a thickening) | yes, unit of this package | yes | unique affine ρ, ρ∘i = F_a^Z |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes, at the head of RankGapsOnThickCrosses | yes | clause (b), stated for m ≥ 1 |
| 1.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes, open head | yes | paths, t, jets |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes, open head | yes | fibre inclusion |
| 1.2 | RankGapsOnThickCrosses §1.2 | yes, open head | yes | panels, marked points |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV 1.1, 1.2, 3.1 | yes, open head | yes | x-flat, fit, good; iterated extensions; the four push laws, word for word; unsigned (S01) |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes, open head | yes | x a nonzerodivisor in every local ring |
| 3.1 | RankGapsOnThickCrosses §1.2 | yes, open head | yes | panels and their divisors |
| 3.1 | SchemeAndStackFoundations Layer 0 (fibres, the projection formula, ranks and duality of direct images along affine and finite locally free morphisms) | yes, at the head of RankGapsOnThickCrosses | yes | base change, projection formula |
| 3.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes, at the head of RankGapsOnThickCrosses | yes | (a), (b), (e) |
| 3.1 | SchemeAndStackFoundations Layer 2 (divisor sequences and Euler characteristics along nilpotent ideals) | yes, at the head of RankGapsOnThickCrosses | yes | layers M\|_D ⊗ O(−jD) |
| 3.1 | SchemeAndStackFoundations §§2.6 and 3.3 | yes, main | yes | Serre vanishing; degrees and Riemann–Roch |
| 3.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle, with uniform constants) | yes, at the head of RankGapsOnThickCrosses | yes | existence rule |
| 3.1 | NashBlowups §5.3 | yes, main | yes | needs normal, pure dimension δ, a closed point, Ω onto a free module of rank δ; applied on a smooth neighbourhood, δ = 1 |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIV 3.2 | yes, open head | yes | the four dilation laws, word for word; unsigned (S01) |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | yes, open head | yes | deg Δ ≥ 0, H ⊗ H_x⁻¹ ≅ π^*Δ; base curves smooth projective integral |
| 4.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes, open head | yes | flags over a base, D finite flat over S × ℙ¹ |
| 4.1 | SchemeAndStackFoundations Layer 0 (fibres, the projection formula, ranks and duality of direct images along affine and finite locally free morphisms) | yes, at the head of RankGapsOnThickCrosses | yes | as for 3.1 |
| 4.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes, at the head of RankGapsOnThickCrosses | yes | as for 3.1 |
| 4.1 | SchemeAndStackFoundations Layer 2 (divisor sequences and Euler characteristics along nilpotent ideals) | yes, at the head of RankGapsOnThickCrosses | yes | as for 3.1 |
| 4.1 | SchemeAndStackFoundations §§2.6, 3.1, 3.2 and 3.3 | yes, main | yes | §3.1 `genus_baseChange`; §3.2 for geometrically connected curves, applied over H⁰(C, O_C) |
| 4.1 | SchemeAndStackFoundations Layer 3 (negative twists and kernel bundles on curves) | yes, unit of this package | yes | integral proper curve, any line bundle of degree ≤ c |
| 4.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle, with uniform constants) | yes, at the head of RankGapsOnThickCrosses | yes | as for 3.1 |
| 6.1 | RankGapsOnThickCrosses §§2.2 and 2.3 | yes, open head | yes | curvature, neutral bundles of index one present line bundles |
| 6.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes, at the head of RankGapsOnThickCrosses | yes | (a) F^*L ≅ L^(p^e) |
| 6.2 | RankGapsOnThickCrosses §§2.2, 2.3 and 2.8 | yes, open head | yes | (L2), second and fourth items, for n invertible |
| 6.2 | RankGapsOnThickCrosses Conventions (iii) | yes, open head | yes | (EB) "theorems of those sections, never hypotheses" |
| 6.2 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | étale topological invariance |
| 7.2 | RankGapsOnThickCrosses §2.2 | yes, open head | yes | curv a homomorphism |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIV 2.2 | yes, open head | yes | admissible (L, n): for every r prime to n, digits below n and T with T^n the twisted line of lattice(v)^r; unsigned (S01) |
| 8.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle, with uniform constants) | yes, at the head of RankGapsOnThickCrosses | yes | existence, tensor rule (C ≥ 0) |
| 8.2 | RankGapsOnThickCrosses §2.3 | yes, open head | yes | V(A) of a neutral bundle |
| 8.2 | SchemeAndStackFoundations Layer 0 (fibres, the projection formula, ranks and duality of direct images along affine and finite locally free morphisms) | yes, at the head of RankGapsOnThickCrosses | yes | projection formula |
| 8.2 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes, at the head of RankGapsOnThickCrosses | yes | (a) |
| 8.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes, open head | yes | B smooth of relative dimension 1, 𝒳 flat over B through the flag |
| 8.3 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle, with uniform constants) | yes, at the head of RankGapsOnThickCrosses | yes | generation rule |
| 8.3 | SchemeAndStackFoundations Layer 2 (general position and covers by unit loci) | yes, unit of this package | yes | infinite field |
| 8.3 | SchemeAndStackFoundations Layer 2 (generation along thickenings) | yes, unit of this package | yes | t a nonzerodivisor in every local ring |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV 2.1, 2.2, 2.3 | yes, open head | yes | covering with multiplicity e = #I·p^(3q); sampling "for all large q with p^q ≡ 1 mod n"; unsigned (S01) |
| 8.4 | RankGapsOnThickCrosses §§2.3 and 2.6 | yes, open head | yes | neutral bundles and their bounds |
| 8.4 | SchemeAndStackFoundations §0.29 | yes, main | yes | Frobenius |
| 8.4 | SchemeAndStackFoundations Layer 0 (fibres, the projection formula, ranks and duality of direct images along affine and finite locally free morphisms) | yes, at the head of RankGapsOnThickCrosses | yes | ranks of direct images |
| 8.4 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes, at the head of RankGapsOnThickCrosses | yes | (e): rank p^(ne) over a perfect field |
| 9.1 | SchemeAndStackFoundations §2.6 | yes, main | yes | quasi-coherent cohomology |
| 9.1 | SchemeAndStackFoundations Layer 2 (general position and covers by unit loci) | yes, unit of this package | yes | δ + 1 = 3 opens |
| 9.1 | SchemeAndStackFoundations Layer 4 (deformation with fixed determinant) | yes, unit of this package | yes | Čech H² of End⁰ ⊗ I |
| 9.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes, at the head of RankGapsOnThickCrosses | yes | (a) |
| 9.2 | RankGapsOnThickCrosses §§2.6 and 3.1 | yes, open head | yes | 3.1(i): every neutral class has a bound |
| 10.1 | SchemeAndStackFoundations §§3.2 and 3.3 | yes, main | yes | degree ≥ 2g, > 2g − 2, ≥ g |
| 10.1 | SchemeAndStackFoundations Layer 3 (negative twists and kernel bundles on curves) | yes, unit of this package | yes | `syz_exact` with H¹(M′) = 0 |
| 10.1 | SchemeAndStackFoundations Layer 3 (simultaneously nonspecial twists) | yes, unit of this package | yes | deg L_i + δ ≥ g − 1 |
| 10.2 | RankGapsOnThickCrosses §1.2 | yes, open head | yes | D integral of dimension 1, marked points rational |
| 10.3 | TwistedBundlesAndHermitianPencilsPartIV 1.1, 2.1 | yes, open head | yes | tame (c, r): a vector bundle of rank r with good restriction to D_m; unsigned (S01) |
| 10.3 | RankGapsOnThickCrosses §§2.6 and 3.1 | yes, open head | yes | 3.1(vii) pull-back rule |
| 10.3 | SchemeAndStackFoundations §3.3 | yes, main | yes | degrees and Riemann–Roch |
| 10.3 | SchemeAndStackFoundations Layer 2 (top cohomology, Euler characteristics under injections and generically bijective maps) | yes, at the head of RankGapsOnThickCrosses | yes | (a), (c) |
| 10.3 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle, with uniform constants) | yes, at the head of RankGapsOnThickCrosses | yes | existence rule |
| 11.1 | TwistedBundlesAndHermitianPencilsPartIV 2.4 | yes, open head | yes | abundance and Avail(k), the same quantifiers; unsigned (S01) |
| 11.1 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | yes, open head | yes | "trivial along" with a specified isomorphism |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV Conventions (v); 0.3, 2.4, 3.1, 3.2, 12.1 | yes, open head | yes | Extract(k) (i)–(v); Comp(k) from the four named statements; the geometric form for U.X smooth; unsigned (S01) |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | yes, open head | yes | scalar c ≥ 1; sufficiency at n |
| 11.2 | TwistedBundlesAndHermitianPencils Conventions (iii) | yes, open head | yes | root data |
| 11.2 | TwistedBundlesAndHermitianPencils §4.4 | yes, open head | yes | curve-zero classes |
| 11.2 | RankGapsOnThickCrossesPartII §15.2 | yes, open head | yes | compressed of degree c; admissible family for (L, c, r) |
| 11.2 | RankTestsAndBlockApproximationPartII 4.1, 4.2, 4.3, 4.4, 6.4 | in the design on the board only | yes, as designed | 6.4: an extractor exists if #k ≥ 2d; that roadmap is earlier in the merge order and has no README on main or in an open pull request (Not verifiable) |
| 12.1 | TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4 | yes, open head | yes | β_ζ(v) = exp_ζ(π v) for ζ on Spec k |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV 0.3, 0.4, 0.7 | yes, open head | yes | 0.7: noetherian integral with regular local rings, n invertible; unsigned (S01) |
| 12.1 | RankGapsOnThickCrosses §§1.3 and 2.8 | yes, open head | yes | a board has π and D smooth; a level has N ≠ 0 in k; bad at x: g^x has no generic line |
| 12.2 | TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4 | yes, open head | yes | as for 12.1 |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIV 0.3, 12.1 | yes, open head | yes | the class 0 gives a twisted line trivial on D; unsigned (S01) |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | yes, open head | yes | scalar c ≥ 1; sufficiency at n |
| 12.2 | RankGapsOnThickCrosses §§1.3 and 2.8 | yes, open head | yes | boards, levels, bad levels |
| 12.2 | RankGapsOnThickCrossesPartII §§15.2 and 15.3 | yes, open head | yes | bounded exponent: κ for every c, x ≠ 0, \|x\| ≤ κ |
| 12.3 | TwistedBundlesAndHermitianPencils §§3.1, 4.1, 4.3, 4.4 and 4.5 | yes, open head | yes | Excl(k), Excl(p); "sufficiently divisible n"; integral surface = smooth projective integral of dimension 2 |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIV 12.1 | yes, open head | yes | the geometric form from the compression statement; unsigned (S01) |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIII §25.1 | yes, open head | yes | Y smooth projective integral of dimension 2, U.X and D_U smooth, one datum for all t |
| 12.3 | RankGapsOnThickCrosses §§1.2 and 1.4 | yes, open head | yes | 1.4(ii): a board of scale p^n for every multiple of n₀ |
| 12.3 | RankGapsOnThickCrossesPartII §15.3 | yes, open head | yes | bounded exponent from the recipe exclusion |
| 12.4 | RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1 and 15.3 | yes, open head | yes | 15.3(i) takes the recipe exclusion; (ii) derives it from the planar input |
| 12.4 | RankTestsAndBlockApproximation §§6.2 and 8.7 | yes, open head | yes | as the route of RankGapsOnThickCrossesPartII §15.3 uses them |
| 12.4 | PlanarPricesInPositiveCharacteristic §6.4 | yes, open head | yes | as the route of RankGapsOnThickCrossesPartII §15.3 uses it |
| 12.4 | TwistedBundlesAndHermitianPencils §§3.1 and 4.5 | yes, open head | yes | Excl(k), Excl(p) |
| 12.4 | TwistedBundlesAndHermitianPencilsPartIV 12.1 | yes, open head | yes | as for 12.3; unsigned (S01) |
| 12.4 | TwistedBundlesAndHermitianPencilsPartIII §25.1 | yes, open head | yes | as for 12.3 |
| unit §0.32 | SchemeAndStackFoundations §§0.23, 0.29 | yes, main | yes | universal homeomorphisms; Frobenius |
| units §§2.26, 2.27 | SchemeAndStackFoundations §§2.2, 2.6 | yes, main | yes | Čech; quasi-coherent cohomology |
| unit §3.9 | SchemeAndStackFoundations §§2.6, 3.1, 3.3 | yes, main | yes | proper curves are projective; degrees |
| unit §3.10 | SchemeAndStackFoundations §§3.2, 3.3 | yes, main | yes | `lineBundle_degree_bounds`; Riemann–Roch |
| unit §4.26 | SchemeAndStackFoundations §§2.2, 4.1 | yes, main | yes | thickenings |

**Pinned declarations** named in the README and the units, each found at the pin: Tau Ceti
`iterateFrobenius`, `iterateFrobenius_naturality`, `iterateFrobenius_add`,
`exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius`, `cohomologyPushforwardIsoOfIsAffineHom`,
`pushforwardTensorPullbackIso`, `isUniversalHomeomorphism_iterateFrobenius`, `Spec_map_powRingHom`,
`homologyCechComplexIsoCohomology`, `vectorBundleDegree`,
`finrank_relativeFrobenius_of_smoothOfRelativeDimension`,
`subsingleton_cohomology_one_of_smooth_of_two_mul_genus_sub_two_lt_eulerDegree` (in
`TauCeti/AlgebraicGeometry/Curves/HighDegree.lean`), `eulerDegree`, `IsAmple`; Mathlib
`Nat.gcd_eq_gcd_ab`, `exists_nat_pow_near`, `AlgebraicGeometry.isAffine_of_isAffineOpen_basicOpen`,
`Ideal.subset_union_prime`, `SheafOfModules.GeneratingSections`.

**Sources.** OAI26lib: the declarations named in the Locator lines exist in the files named
(Frob.lean 6, Retreat.lean 2, Root.lean 15, LiftRoot.lean 1, Compare.lean 10, Jet.lean 4, Tame.lean
6, Proof.lean 4, RegularPull.lean 2, PushSpec.lean 2, PushProof.lean 2, DilateSpec.lean 3,
DilateProof.lean 2, Spec.lean 4, SteinerBundles/Theorem.lean 1, JacobianSampling/Theorem.lean 1,
Arithmetic.lean 3, UniformBound.lean 2, SurfaceTate/Exclusion.lean 2, and the six closed terms of
Assembly/TateSurface.lean; PathLayers.lean opened). `Admissible` is a structure in Spec.lean.
Statements compared with the README where the hypotheses could
differ: `return_exists` (0 < j, j ≤ p^a, m ≤ p^a), `Cost.box`, `budget`, `compare_jet`
(algebraically closed, characteristic omitted), `compare_samples`, `Cloud`, `tame`, `sampler`,
`exists_sampler` (N > g − 1, C = N·g), `shifted`, `scale`, `abundant` (D smooth, the étale class in
universe 1), `stabilizers`, `laws` of PushProof.lean (perfect field, private), `br_kill`,
`bound_of_exponent`, `exclusion_of_boundedExponent`, `boundedExponent` (four classes), `exclusion`.
OAI26TCD: Theorem 2.7 (p. 9), Theorem 3.11 (p. 21), Lemma 10.3 (p. 49), Proposition 10.7 (p. 51),
Section 12 and display (12.1) (p. 56), Lemma 12.1 (p. 57), Section 12.2 (p. 58), Definition 12.2 and
Section 12.3 (p. 59), Section 12.4 (p. 61); the printed page numbers were read in the running heads.

**Ownership.** Searched the roadmaps on main and the open roadmap pull requests for the objects of
0.1 and of the six units (regularity under a fixed pull-back, Frobenius through a thickening,
general position, unit-locus covers, generation along thickenings, kernel bundles, nonspecial
twists, deformation with fixed determinant): no other owner. The additions of the sibling packages
of this family to SchemeAndStackFoundations and AlgebraicModuliForArithmeticGeometry have other
subjects (detection of cohomology on thickenings and negative vanishing on Cohen–Macaulay schemes
are not the units on generation along thickenings and on negative twists). The pin has the
one-bundle nonspecial twist (C03) and nothing else of the units. The six units end their layers on
main (0.31, 2.25, 3.8 and 4.25 are the last ids there), carry a needs line, cite no source, state no
gap and carry no record line.

**Policy.** The pull request changes only the package folder (README, Suggested.lean, metadata,
additions and reports). No pull-request number, no process narrative, no machine path and no
`line N` locator in the README, the units or the docstring. Every target has a Locator line.

**Dependency check.**

    depcheck: 93 roadmaps, 400 edges, 0 problem(s)

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencilsPartIII; RankGapsOnThickCrosses; RankGapsOnThickCrossesPartII; TwistedBundlesAndHermitianPencils; PlanarPricesInPositiveCharacteristic; RankTestsAndBlockApproximation
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

(The pull-request numbers and head hashes that the first line prints after each name are left out.)
It reports nothing, and it reads no citation of Part IV (S01).

**Filed text** (board issue 40793), section by section:

| filed section | where | state |
|---|---|---|
| Conventions (i)–(v) | Conventions (i)–(vii) | reworded; schemes arbitrary with the universe-0 form as a special case; (EB) cited as theorems of its owner, RankGapsOnThickCrosses Conventions (iii), which states them so |
| §1 | 1.1, 1.2 | same; (iv) stated also for m = 0 where it makes sense |
| §2 | Conventions (ii) | cited: TwistedBundlesAndHermitianPencilsPartIV §§1.1–2.3 |
| §3 | 3.1 | same; the perfect-field form the filed text says the proof gives is the statement, the filed form follows |
| §4 | 4.1 | same, likewise; route corrected in round 1 (corrected: RT~1a/F02) |
| §5 | 11.1 | same; "given (EB)" carried as "(EB) used", as the filed Conventions (iv) allow |
| §6 | 6.1–6.3 | same; 6.1 for every n ∈ ℕ, the filed range a case |
| §7 | 7.1–7.3 | same |
| §8 | 8.1–8.4 | same; 8.1 on a polarised scheme and 8.3 over an infinite field, the filed forms kept "in particular" |
| §9 | 9.1, 9.2 | same (corrected: RT~1a/F01 restored the characteristic) |
| §10 | 10.1–10.3 | same |
| §11 | 11.1, route | same, constants in the filed order |
| §12 | 12.1–12.4 | same; 12.1 over a field of characteristic p through Part IV §0.7, 12.3 for one prime p, the filed forms kept "in particular" |
| §13 | Scope and ownership | reworded; the sections of DivisorClassesOnSurfacesOverFiniteFields follow that roadmap's present numbering (§§7.3, 8.4, 8.5, 9.1, 10.7, 10.8) |
| the seven additions written in the filed Needs | 0.1 (in this roadmap, its owner being changed by an open pull request) and the six units | carried; the filed "Frobenius and thickenings" clauses on F^*L and on zero schemes are cited from the section RankGapsOnThickCrosses adds |

Filed text: 14 sections compared; departures: none.

## Not verifiable

- RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4: the roadmap has no README on main or in an
  open pull request; only its design on the board could be read, where 4.1–4.4 and 6.4 state what
  11.2 uses (6.4 for #k ≥ 2d).
- The proofs of OAI26lib were read as text and not built; "proved in the collection's Lean
  development" rests on the declarations having closed terms in the files as read.
- The routes marked T2 (3.1, 4.1, 8.3, 8.4, 9.1, 10.1, 10.3) name the library's steps; steps (3) and
  (4) of 9.1 (the block presentation and the vanishing of the Čech H² of traceless endomorphisms)
  were checked for consistency of ranks and determinants only, not rederived.
- OAI26lib files named in Locator lines that I did not open: DilatePolarize.lean, DilateCorner.lean
  and Vanishing.lean (imported by DilateProof.lean, so they exist); of the SteinerBundles folder all
  but Theorem.lean (Cover and Lift are imported by it); of the JacobianSampling folder all but
  Theorem.lean (Bundle and Decompose are imported by it). The count "52 files" of the folder
  HermitianEndpoint was not checked.
- Lean was not run: the file declares nothing, so there is no signature to compare.

## Source issues

- none

## For the human reviewers

- **Licence.** Both sources are files of the public repository openai/math at commit 25d68c0, recorded in `sources.toml` with licence class `author-page`; the repository's licence file is Apache-2.0 with an unfilled copyright line (filed text, last field).
- **Scope.** The scope rests on maintainers' decision 1 alone: the README's References call OAI26TCD "not peer reviewed" and OAI26lib "machine-written and not refereed"; no refereed source states a headline.
- **Unconditional consequence.** 12.3 and 12.4 stay implications although 11.2(b) proves compression and RankGapsOnThickCrossesPartII §15.3(ii) states bounded exponent outright; whether to state the exclusion statement given fewer inputs is left open by the filed text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ab0058d4c63d03b0c1318b79b93a4e0914e2b333", "job": "RT-TwistedBundlesAndHermitianPencilsPartV~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
