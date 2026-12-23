<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43695#issuecomment-7988370647 -->
Red team round 1 pass a (claude) of 372cf45

Verdict: needs_changes

**Source independence:** 10 passages compared with 2 sources (6 of OAI26TCD at §12, Definition 12.2, §12.4, Theorem 2.7, Lemma 12.1 and Proposition 10.7; 4 docstrings and headers of OAI26lib: `shifted`, `stabilizers`, `exists_sampler` and the header of SteinerBundles/Theorem.lean), none shared; largest share OAI26lib, 26 of 36 locators; contents compared with OAI26lib's folders HermitianEndpoint and BoundedGerbeExponent: independent (sections cut across files: Root.lean serves 1.2 and 6.1–6.3, Compare.lean 7.1–8.4, Proof.lean 9.2 and 11.1; the order is forced by the *Needs:* lines of 8.4, 11.1 and 12.2–12.4)

**Research link:** Layers 1–3 prove the three endpoint statements behind compression, and Layer 4 the exclusion statement, steps of the formal route to the Tate conjecture for divisors on surfaces over finite fields (OpenAI 2026, OAI26TCD Theorem 1.1 and §12; OAI26lib Assembly/TateSurface.lean); rests on the README's Summary and on both sources as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, lean/OAI, commit 25d68c0, declarations opened), which carries every headline; field: algebraic geometry, mathematics; authors OpenAI, no match with the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) 9.2 does not say that k has characteristic p, and its route proves it only there

   In "Shifted stabilisers" (9.2, line 869) the statement begins "Let U be a panel of degree d over k
   and R a path of U" and then quantifies over "all a ∈ ℕ, all 1 ≤ j ≤ p^a and all digits u_i < p^a".
   Conventions (i) makes k "a field and p a prime" and puts k in characteristic p only "wherever
   Frobenius maps occur"; none occurs in the statement of 9.2, Layer 3 has no standing hypothesis (Layers
   1 and 2 open with one), and a path exists in every characteristic (the product path). So 9.2 as
   written is claimed for every field k and every prime p. Its route applies 9.1, which is stated for k
   "of characteristic p" and whose step (5) takes the prescribed determinant ρ^*δ from the factorisation
   of F_e through the closed fibre (1.1(ii)), so nothing supports 9.2 when char k ≠ p. The formal
   library has the hypothesis as a standing instance (OAI26lib, HermitianEndpoint/Proof.lean, `shifted`
   under `variable [Fact (ringChar k).Prime]`, with p the characteristic; lines 28–30 and 36–42 of the
   extraction). The filed text, §9 with its Conventions (i) (board issue 40793), has "k is a field of
   prime characteristic p" throughout, so this is also a filed statement widened without a route. The
   smallest repair is the wording of 9.1: "Let U be a panel of degree d over k, of characteristic p, and
   R a path of U." I went through the other statements for the same loss: 0.1, 8.1 and 10.1–10.2 involve
   no p; 1.1, 1.2, 3.1, 4.1, 9.1, 11.1 and Layers 2 and 4 name the characteristic; 10.3 has it through
   the return of 1.2. Only 9.2 lacks it.

2. **F02** (P2) 4.1 is stated over a perfect field, but its route cites a degree bound that the supplier states only for geometrically connected curves

   In the route of 4.1, (positive)(1) (lines 431–432), the line bundle A ⊗ R^(−t) on the base curve C is
   made acyclic "once … deg A − t·deg R > 2g_C − 2 (SchemeAndStackFoundations §3.2)". That section, on
   main, gives the bound for "a smooth proper geometrically connected curve X over a field k", and this
   README's own contract for §3.2 says the same (line 1534). A base curve of a dilated family is "a
   smooth projective integral k-scheme of dimension one" (TwistedBundlesAndHermitianPencilsPartIII
   Conventions (ii) and §20.2, at the head of its pull request); over a perfect field that is not
   algebraically closed it need not be geometrically connected. Instance: C = ℙ¹ over 𝔽₄, read over
   k = 𝔽₂, is smooth, projective and integral over k with H⁰(C, O_C) = 𝔽₄. So for the general form of
   4.1 ("k perfect"), which the section states and the Summary advertises, the cited section does not
   cover the use; for the formal library's form (k algebraically closed) it does. The inequality itself
   survives: with k′ = H⁰(C, O_C), a finite separable extension of k over which C is smooth and
   geometrically connected, deg_k = [k′ : k]·deg_k′ and 2g_k − 2 = −2χ_k(O_C) = [k′ : k]·(2g_k′ − 2);
   on the instance, 2g_k − 2 = −4, O(−1) has deg_k = −2 > −4 and is acyclic, O(−2) has deg_k = −4 and is
   not. The smallest repair is that clause in the route: "(SchemeAndStackFoundations §3.2, applied to C
   over k′ = H⁰(C, O_C), over which C is geometrically connected; degrees and 2g − 2 over k are
   [k′ : k] times those over k′)". The other uses of §3.2 (10.1, and the unit §3.10) are over an
   algebraically closed field and are covered.

**Summary.** Two findings (both P2, each repaired by one clause), two small corrections and three
format notes. The whole README (1591 lines), the whole `Suggested.lean` (64 lines, no declaration),
the six units under `additions/` and the filed text were read. Every cited section of the eleven
supplier roadmaps was opened at main, at the head of its open pull request, or in its board package;
the 26 Locator lines were checked against the formal library at commit 25d68c0 and the ten page
locators against the manuscript.

## C01 — Four of the six new SchemeAndStackFoundations ids are also taken by sections that this roadmap's own suppliers add

§§0.32, 2.26, 2.27 and 4.26 are the next free ids on main, but RankGapsOnThickCrosses (open, earlier
in the merge order) adds §0.32 (fibres and the projection formula), §2.26 (étale direct images along
integral morphisms) and §2.27 (Godement cochains), TwistedBundlesAndHermitianPencilsPartII adds §4.26
(the embedding of a blow-up), and the package of TwistedBundlesAndHermitianPencilsPartIV names §§2.26
and 3.9 for two sections of its own. The second to merge renumbers its addition and its citations.
Since the suppliers merge first, it is this roadmap's ids in the routes, the Dependencies paragraphs,
Scope and ownership and the supplier contracts that will move; the *Needs:* lines cite the units by
layer and title and are unaffected. No subject is stated twice: I compared the titles and statements
of all additions to SchemeAndStackFoundations in the open pull requests and the board packages with
the six units.

## C02 — In the route of 8.4 the closed fibre of E is a direct image along the jet Frobenius X_(p^q) → X, not along F_q^X

Line 759 reads "the closed fibre of E is the direct image along F_q^X of the restriction of E′ to
X_(p^q)". By 1.1(i) the base change of the jet Frobenius X_(jp^q) → X_j over X = X_1 ⊂ X_j is the jet
Frobenius X_(p^q) → X_1, whose source is X_(p^q); F_q^X has source X and cannot push a module on
X_(p^q). The sentence that follows (the t-adic layers are p^q copies of E′|_X, each pushed by F_q^X)
is correct, and the conclusion stands. Write "along the jet Frobenius X_(p^q) → X".

## N01 — The Locators of 12.1 and 12.2 name private lemmas without saying so

`br_kill` and `bound_of_exponent` are private lemmas of BoundedGerbeExponent/Arithmetic.lean, reached
through `exclusion_of_boundedExponent`; the Locators of 3.1 and 4.1 say this of `laws`, these two do
not.

## N02 — In 8.2 the line bundle C is not quantified

"every twisted line T small for (L, n, C)" (line 675) uses C before any "every line bundle C on X";
8.4 writes the quantifier out.

## N03 — At the port, the supplier ids on the *Needs:* lines

The bare form `TwistedBundlesAndHermitianPencilsPartIV 1.1` on the *Needs:* lines was settled in the
last repair (its N01) with a tested reason, which I accept: both roadmaps are board packages. The
port should write the signed form once the two roadmaps resolve, as that report says.

## Verified sound

Counts: 0 declarations in `Suggested.lean` (module docstring read against the README and the pins);
26 README targets and the 8 Conventions paragraphs read; 6 addition units read; 36 locators verified
(26 into OAI26lib, 10 into OAI26TCD); 48 Checks and 7 worked examples read against their sections,
the computed ones recomputed (table below); 72 rows of supplier citations checked (second table).

**Suggested.lean.** No declaration, no `set_option`, no `sorry`, no `lemma`; two imports, both modules
exist at the pin (`TauCeti/AlgebraicGeometry/Frobenius/Iterate.lean`,
`TauCeti/AlgebraicGeometry/VectorBundle/Degree.lean`). The five headlines of the Summary (good pushes
3.1, vanishing 4.1, availability 11.1, compression 11.2(b), exclusion 12.3–12.4) are each named in the
docstring with the carriers missing. I searched the pinned Mathlib and Tau Ceti by object: neither has
flags or panels (Mathlib's `Flag` is the order-theoretic one), paths, dilated families, twisted
bundles, Gerb(X), boards or levels; Tau Ceti's Godement resolutions are of sheaves on a space, not the
cochain rings over geometric points that Gerb(X) is built from. No statable headline is absent and nothing is padding. The two general
lemmas the docstring sets aside (0.1 and 10.1) are not among the Summary's headlines.

| declaration / target | section, context | instances tried | values on each side | result |
|---|---|---|---|---|
| `Suggested.lean` (none) | namespace only | — | docstring: 5 headlines not statable; pins searched for panels, twisted bundles, Gerb, boards: no carrier | agrees with README Conventions (viii) |
| Conv. (i) Check | ℙ¹, p = 2 | F_1^*O(1) | O(2); F_1⁻¹V(x) = V(x²) | true |
| Conv. (ii) Check | ℙ¹, points (0:1), (1:0) | x + y; x; Hom(O(1), O) | (1, 1) nonzero; x(0:1) = 0; H⁰(O(−1)) = 0 | true |
| 0.1(a), Check | ℙ¹, f_e Frobenius, M = O(−1), b = 0 | regular at C | H¹(O(n − p^e)) = 0 iff n ≥ p^e − 1 | true; C depends on f |
| 0.1(a) | f = id, L = K | C | b | true |
| 0.1 route | ℓ > cd(Y), terms L^(−c), c ∈ I_ℓ | dimension shift | H^i(f^*M ⊗ K^n) ↪ … ↪ H^(i+ℓ) = 0 for n ≥ max b_c | true |
| 1.1(ii), Checks | product path, j ≤ p^a; j = p^a + 1 | F_a(fτ^i) | f^(p^a)τ^(ip^a) = 0 for i ≥ 1; τ^(p^a) ≠ 0 | true; bound sharp |
| 1.2(iii)–(v), Checks | (j, m, a) = (1, 1, 0); (1, 0, 0); (1, 2, 0) | return | (id, id); (id, ∅); none (x ≠ 0 on D_2) | true |
| 1.2(iv) | any return | i_j∘jet; κ∘div | F_a^(X_j); F_a^(C_(j,m)) by cancelling closed immersions | true |
| 1.2(v) | q, a | exponent | F_a∘F_q = F_(q+a); squares of 1.1(i) | true |
| 3.1 (good) | i < p^q, n ≥ 3 | twist exponent | np^q − i ≥ 2p^q + 1 ≥ b once p^q ≥ b | true |
| 3.1 Check | p = 2, q = 3, r = 1, d = 2, χ(E) = 5 | Σ_(i<8)(5 − 2i) | 40 − 56 = −16 ≤ 384 | true |
| 3.1 Check | k = 𝔽₂(s), 𝔸¹ | fibre of F_*O at 0 | basis 1, s, t, st: 4 = 2·[k : k²] | true |
| 3.1 rank | p^q layers × r·p^q | rank at marks | r·p^(2q) | true |
| 4.1 (positive) | a < mp^q, s > m, deg A ≥ 1, deg Δ ≥ 0 | both twists | sp^q − a > (s − m)p^q ≥ p^q; deg ≥ p^q | true |
| 4.1 (negative) | deg A ≤ −m·deg Δ − 1 | degree | ≤ (mp^q − 1)deg Δ + p^q deg A ≤ −p^q | true |
| 4.1 Check | Δ = O, m = 1, A = O, M = O | section | 1 ≠ 0 for every q | true; strict |
| 4.1 (positive)(1) | C = ℙ¹_(𝔽₄) over 𝔽₂ | hypothesis of §3.2 | not geometrically connected | R02 |
| 6.1(a) | ℤ/4, x = 2, y = 0, r = 2, n = 4; n = 0 (r = 1) | conclusion | 2x = 2y, 4x = 4y, x ≠ y; trivial | true; coprimality needed |
| 6.1(b) | n = 1; n = 0, r = 1; r = 0, n = 1 | M | O; V(T); O | true |
| 6.2 | W^(p^a), W^n | 6.1(a) with r = p^a | W ≅ tl(div^*M) | true (p ∤ n in scope) |
| 6.3 Check | n = 1, V = O, T = 1 | match | T′ = 1, M = O_D | true |
| 7.1 | n = 3, r = 2, v = (2, 1); ceiling | u, w | (1, 0), (1, 2); L_1^4L_2^2L_1^(−3) = L_1L_2²; ceiling gives u = 2 = r, w = −2 | true |
| 7.2 | n = 1; n = 0 with β ≥ 1 and β = 0 | small | T·tl(C) = 1; none; all, with (curv T)^0 = 1 | true |
| 7.3 | r = p^a prime to n | (T·tl(lattice(u))^(−1))^n | tl(lattice(v)^(p^a)·lattice(u)^(−n)) = tl(lattice(w)) | true |
| 8.1 | ℙ¹, L_1 = O(1); N = 0 | cost | O regular at −1, O(−1) at 0 not −1: cost 1; empty or 0 | true |
| 8.2 | c = 2, n = 3, t = 2, d = 7; n = 0; p = 2, n = 4 | (c + 1)(nt + 1) − (d + tnc) | 21 − 19 = 2 = c + nt + 1 − d; no q ≥ 1 | true |
| 8.3 | d₁ = −g₀ − t₀ − D; a = 0 or e = 0 | regularity of B^∨ ⊗ E | −g₀: generated and acyclic; 0 hits 0 | true |
| 8.3 Check | 𝔽₂, ℙ¹, three points | sections of O(1) | 0, x, y, x + y each vanish at one point | true |
| 8.4 | rank of jet Frobenius | p^q·p^(2q) | p^(3q) | true; C02 on one map's name |
| 9.1 Check | a = (3 5; 7 −3); (3 5; 7 4) over k[τ]/(τ²) | det(1 + τa) | 1 − 9τ² − 35τ² = 1; 1 + 7τ | true |
| 9.1 (5) | δ = L³ ⊗ det A | det(S ⊗ L) | (det A)^r ⊗ L^(3r) = δ^r ≅ F_e^*δ = i_j^*ρ^*δ | true |
| 9.2 | t = d₁ − c | regularity, bound | c + t = d₁; max(c − t, c + t) = c + \|t\| | true in characteristic p; R01 |
| 10.1 | r = 3, g = 1, N = 2; ℙ¹, N = 1 | rank, deg V, r·deg V | 9, 24 − 18 = 6, 18 = 9·2·1; r, 0 | true |
| 10.1 | A of degree r + g, L_i = O(−ry_i − z_l) | deg L_i + δ | g − 1, as §3.10 asks | true |
| 10.2 | c = max(0, C) | r·deg V | r^N·C ≤ r^N·c | true |
| 10.3 | cloud (c, p^a, y), E = B\|_D | χ(F_a^*V ⊗ E) | y·χ(E) + rank E·p^a deg V ≤ y·χ(E) + rank E·y·c | true |
| 11.1 scale | p = 2, r₀ = 3, β = 2, N = 1, h = 2; A = 9 | t, A, r | 3, 15, 16; 16² = 2^8, 768 ≤ 2^15; 768 > 512 | true; summand p needed |
| 11.1 scale, general | h ≥ 2 | r ≤ p·h^t ≤ h^(t+p), r > 8 | 3r^(N+1) ≤ r^(N+2) ≤ h^A | true |
| 11.2(b) | k infinite | #k ≥ 2d | holds for every d | true |
| 12.1 | N = 1; x = 0 | conclusion | 0 = 0; 0 = 0 | true |
| 12.2 | t = 0; b | b = \|x\|·c_Δ | 1 ≤ b ≤ κ·c_Δ | true |
| 12.3 | ℓ = p | bound | trivial (only t = 0) | true |
| §0.32 unit | Spec k[τ]/(τ^j), j ≤ p^a; j = p^a + 1; a = 0 | ρ | c ↦ c^(p^a); none; i⁻¹ | true |
| §2.26 unit | 𝔽₂ example; ℙ²; r = 0 | morphism; cover | none; 3 planes, 2 forms meet; zero map bijective | true |
| §2.27 unit | V(t²) ⊂ 𝔸¹ × ℙ¹, O(1); elliptic curve, O(P) | h⁰; generation | 4; fails, H¹(O) ≠ 0 | true |
| §3.9 unit | ℙ¹, O ⊕ O(5); A = O(1); r = 1, 2 | c; syz | −6; O(−1); O(−z), degree −2 | true |
| §3.10 unit | g = 1, L = O, δ = 0; deg L + δ = g − 2 | H¹ | A = O(P − Q) works, O does not; χ = −1 | true; bound sharp |
| §4.26 unit | r = 1; trace on End(E) ⊗ I for p ∣ r | lift; tr(e_11) | Λ′; 1 | true |

**Supplier citations.** Read at main for SchemeAndStackFoundations, AlgebraicModuliForArithmeticGeometry,
EtaleCohomologyFoundations and NashBlowups; at the heads of the open pull requests for
RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils and its Parts
II and III, RankTestsAndBlockApproximation, PlanarPricesInPositiveCharacteristic and
DivisorClassesOnSurfacesOverFiniteFields; in the board packages for
TwistedBundlesAndHermitianPencilsPartIV and RankTestsAndBlockApproximationPartII (neither is on main
or in a pull request). "RGTC addition" means a section that RankGapsOnThickCrosses adds to the named
roadmap, read at that head; "this package" means a unit under `additions/`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry Layer 1, regularity with uniform constants | yes, §1.8 (RGTC addition) | yes | regular resolutions of every length, tensor rule |
| 0.1 | SchemeAndStackFoundations §2.6 | yes | yes | Serre vanishing |
| 1.1 | SchemeAndStackFoundations §0.29 | yes | yes | |
| 1.1 | SchemeAndStackFoundations Layer 0, Frobenius through a thickening | yes, this package (§0.32) | yes | |
| 1.1 | SchemeAndStackFoundations Layer 0, Frobenius on line bundles, thickenings and fibres | yes, §0.34 (RGTC addition) | yes | (b) for m ≥ 1; m = 0 empty |
| 1.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | paths, jets |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | |
| 1.2 | RankGapsOnThickCrosses §1.2 | yes | yes | panels, marked points |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV 1.1, 1.2, 3.1 | yes (board package) | yes | push laws word for word |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | |
| 3.1 | RankGapsOnThickCrosses §1.2 | yes | yes | x a nonzerodivisor |
| 3.1 | SchemeAndStackFoundations Layer 0, fibres and projection formula | yes, §0.32 (RGTC addition) | yes | |
| 3.1 | SchemeAndStackFoundations Layer 0, Frobenius on line bundles | yes, §0.34 (RGTC addition) | yes | Check with 𝔽₂(s) is there |
| 3.1 | SchemeAndStackFoundations Layer 2, divisor sequences | yes, §2.28 (RGTC addition) | yes | |
| 3.1 | SchemeAndStackFoundations §§2.6 and 3.3 | yes | yes | §3.3 for every proper scheme of dimension ≤ 1 |
| 3.1 | AlgebraicModuliForArithmeticGeometry Layer 1, regularity | yes | yes | |
| 3.1 | NashBlowups §5.3 | yes | yes | perfect field, normal, Ω onto a free module |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIV 3.2 | yes (board package) | yes | dilation laws word for word |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | yes | yes | deg Δ ≥ 0, H ⊗ H_x⁻¹ ≅ π^*Δ |
| 4.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes | yes | corners, flags over a base |
| 4.1 | SchemeAndStackFoundations Layer 0 (two sections), Layer 2 (divisor sequences) | yes (RGTC additions) | yes | |
| 4.1 | SchemeAndStackFoundations §§2.6, 3.3 | yes | yes | |
| 4.1 | SchemeAndStackFoundations §3.2 | yes | partly | geometrically connected curves only: R02 |
| 4.1 | SchemeAndStackFoundations Layer 3, negative twists and kernel bundles | yes, this package (§3.9) | yes | |
| 4.1 | AlgebraicModuliForArithmeticGeometry Layer 1, regularity | yes | yes | |
| 6.1 | RankGapsOnThickCrosses §§2.2 and 2.3 | yes | yes | §2.3(i) |
| 6.1 | SchemeAndStackFoundations Layer 0, Frobenius on line bundles | yes | yes | (a) |
| 6.2 | RankGapsOnThickCrosses §§2.2, 2.3, 2.8, Conventions (iii) | yes | yes | (L2), curvature clause |
| 6.2 | EtaleCohomologyFoundations §F.0.4 | yes | yes | |
| 7.2 | RankGapsOnThickCrosses §2.2 | yes | yes | curv a homomorphism |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIV 2.2 | yes (board package) | yes | every r prime to n |
| 8.1 | AlgebraicModuliForArithmeticGeometry Layer 1, regularity | yes | yes | |
| 8.2 | RankGapsOnThickCrosses §2.3 | yes | yes | |
| 8.2 | SchemeAndStackFoundations Layer 0 (two sections) | yes (RGTC additions) | yes | |
| 8.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | B affine smooth, so t a nonzerodivisor |
| 8.3 | AlgebraicModuliForArithmeticGeometry Layer 1, regularity | yes | yes | constants g₀, t₀ |
| 8.3 | SchemeAndStackFoundations Layer 2, general position; generation along thickenings | yes, this package (§§2.26, 2.27) | yes | |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV 2.1, 2.2, 2.3 | yes (board package) | yes | covering, multiplicity #I·p^(3q) |
| 8.4 | RankGapsOnThickCrosses §§2.3 and 2.6 | yes | yes | |
| 8.4 | SchemeAndStackFoundations §0.29, Layer 0 (two sections) | yes | yes | (e) over a perfect field |
| 9.1 | SchemeAndStackFoundations §2.6 | yes | yes | |
| 9.1 | SchemeAndStackFoundations Layer 2, general position and covers by unit loci | yes, this package (§2.26) | yes | |
| 9.1 | SchemeAndStackFoundations Layer 4, deformation with fixed determinant | yes, this package (§4.26) | yes | |
| 9.1 | SchemeAndStackFoundations Layer 0, Frobenius on line bundles | yes | yes | |
| 9.2 | RankGapsOnThickCrosses §§2.6 and 3.1 | yes | yes | §3.1(i) |
| 10.1 | SchemeAndStackFoundations §§3.2 and 3.3 | yes | yes | k algebraically closed |
| 10.1 | SchemeAndStackFoundations Layer 3, kernel bundles; nonspecial twists | yes, this package (§§3.9, 3.10) | yes | |
| 10.2 | RankGapsOnThickCrosses §1.2 | yes | yes | D integral, marked points closed |
| 10.3 | TwistedBundlesAndHermitianPencilsPartIV 1.1, 2.1 | yes (board package) | yes | |
| 10.3 | RankGapsOnThickCrosses §§2.6 and 3.1 | yes | yes | §3.1(vii) |
| 10.3 | SchemeAndStackFoundations §3.3; Layer 2, top cohomology | yes (§2.29 RGTC addition) | yes | (a), (c) |
| 10.3 | AlgebraicModuliForArithmeticGeometry Layer 1, regularity | yes | yes | |
| 11.1 | TwistedBundlesAndHermitianPencilsPartIV 2.4 | yes (board package) | yes | same statement |
| 11.1 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | yes | yes | trivial along |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV Conventions (v), 0.3, 2.4, 3.1, 3.2, 12.1 | yes (board package) | yes | Comp(k) from the four named statements |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | yes | yes | |
| 11.2 | TwistedBundlesAndHermitianPencils Conventions (iii), §4.4 | yes | yes | |
| 11.2 | RankGapsOnThickCrossesPartII §15.2 | yes | yes | compressed of degree c |
| 11.2 | RankTestsAndBlockApproximationPartII 4.1–4.4, 6.4 | yes (board package) | yes | every field; #k ≥ 2d |
| 12.1 | TwistedBundlesAndHermitianPencils §§3.1, 4.3, 4.4 | yes | yes | |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV 0.3, 0.4, 0.7 | yes (board package) | yes | |
| 12.1 | RankGapsOnThickCrosses §§1.3 and 2.8 | yes | yes | N ≠ 0 in k; bad at x |
| 12.2 | TwistedBundlesAndHermitianPencils §§3.1, 4.3, 4.4 | yes | yes | B chosen before t |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIV 0.3, 12.1 | yes (board package) | yes | |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1, 24.2 | yes | yes | scalar c ≥ 1 |
| 12.2 | RankGapsOnThickCrosses §§1.3, 2.8; RankGapsOnThickCrossesPartII §§15.2, 15.3 | yes | yes | |
| 12.3 | TwistedBundlesAndHermitianPencils §§3.1, 4.1, 4.3, 4.4, 4.5 | yes | yes | "surface that is integral" is smooth projective, as §25.1 asks |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIV 12.1; TwistedBundlesAndHermitianPencilsPartIII §25.1 | yes | yes | |
| 12.3 | RankGapsOnThickCrosses §§1.2, 1.4; RankGapsOnThickCrossesPartII §15.3 | yes | yes | §1.4(ii) |
| 12.4 | RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1, 15.3 | yes | yes | headings, and their use in §15.3, read |
| 12.4 | RankTestsAndBlockApproximation §§6.2, 8.7; PlanarPricesInPositiveCharacteristic §6.4 | yes | yes | as §15.3(i)–(ii) uses them |
| 12.4 | TwistedBundlesAndHermitianPencils §§3.1 and 4.5 | yes | yes | |
| 12.4 | TwistedBundlesAndHermitianPencilsPartIV 12.1 | yes (board package) | yes | |
| 12.4 | TwistedBundlesAndHermitianPencilsPartIII §25.1 | yes | yes | the geometric deformation statement, input (7); one datum for all t, ℓ ≠ p |

**The six units.** Each is the next free id of its layer on main (last units there: 0.31, 2.25, 3.8,
4.25); each cites only sections of SchemeAndStackFoundations on main (§§0.23, 0.29, 2.2, 2.6, 3.1,
3.2, 3.3, 4.1 all exist) and pinned declarations, all of which I found at the pins
(`iterateFrobenius_naturality`, `isUniversalHomeomorphism_iterateFrobenius`, `Spec_map_powRingHom`,
`homologyCechComplexIsoCohomology`, `LineBundleClass.IsAmple`, `vectorBundleDegree`,
`InvertibleSheaf.eulerDegree`, the high-degree vanishing lemma; Mathlib `MvPolynomial.funext`,
`Ideal.subset_union_prime`, `isAffine_of_isAffineOpen_basicOpen`, `SheafOfModules.GeneratingSections`).
None has a source line, a record line or gap wording. None is stated already: on main,
SchemeAndStackFoundations §0.26 has only the finite-type form of the Frobenius factorisation, Tau Ceti
`AlgebraicGeometry.Scheme.exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius` only the affine
square-zero case, and AlgebraicCurves puts nonspecial refinements outside its scope (its closing
paragraph), as the README says. Each is stated in the supplier's generality (arbitrary schemes,
arbitrary points, integral proper curves), not this roadmap's case.

**Pinned names in the README.** All found with the stated namespaces: `Nat.gcd_eq_gcd_ab`,
`exists_nat_pow_near`, `Nat.div_add_mod`, `Matrix.det`, the three `iterateFrobenius` lemmas,
`cohomologyPushforwardIsoOfIsAffineHom`, `pushforwardTensorPullbackIso`,
`finrank_relativeFrobenius_of_smoothOfRelativeDimension`,
`FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`.

**Locators.** OAI26lib: every file and declaration named in the 26 Locator lines exists at commit
25d68c0, and the hypotheses agree with the README: `PushProof.lean` and `DilateProof.lean` take a
perfect field (private `laws`, public instances); `stabilizers`, `exists_sampler` (N > g − 1,
C = N·g), `regular_pull_fixed`, `regular_twist_pull`, `shifted`, `scale` (A = (t + p)·max(b, N + 2)),
`abundant` (algebraically closed, total space smooth of relative dimension 2, D smooth, (EB) in
universe 1), `br_kill`, `bound_of_exponent`, `exclusion_of_boundedExponent`, `boundedExponent` and the
instance `exclusion` (four classes plus three) are as described. OAI26TCD: §12 p. 56, (12.1) p. 56,
Lemma 12.1 p. 57, Definition 12.2 and §12.3 p. 59, §12.4 p. 61, Theorem 2.7 p. 9, Theorem 3.11 p. 21,
Lemma 10.3 p. 49, Proposition 10.7 p. 51, each read at its printed page.

**Dependency check.**

```
depcheck: 88 roadmaps, 375 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencilsPartIII (#8113 at 0f6964b); RankGapsOnThickCrosses (#7685 at 0eaa575); RankGapsOnThickCrossesPartII (#7710 at ba2c7a7); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882); PlanarPricesInPositiveCharacteristic (#7654 at 031ad26); RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 0 finding(s) against bd89d79495fb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Policy.** The pull request changes only the package folder (README, `Suggested.lean`,
`additions.json`, six units, `metadata.toml`, two reports). No pull-request number, machine path,
`lemma`, `set_option` or algorithm in the README, the Lean file or the units; every target has a
Locator.

**Ownership.** Searched by object on main, in the open pull requests listed for this pass and in the
board packages: no second owner of returns, matching, small twisted lines, the cost of a twist, the
regularity budget, stabilisers, the sampler, clouds or tame payloads. The notions of Part IV, of
RankGapsOnThickCrosses and of Part III are cited, not restated. 0.1 is stated here because the
section it extends is itself only an addition of an open pull request; the README says where it
belongs.

Filed text: 13 sections compared; departures: R01

Source independence: 10 passages compared with 2 sources (6 of OAI26TCD at §12, Definition 12.2, §12.4, Theorem 2.7, Lemma 12.1 and Proposition 10.7; 4 docstrings and headers of OAI26lib: `shifted`, `stabilizers`, `exists_sampler` and the header of SteinerBundles/Theorem.lean), none shared; largest share OAI26lib, 26 of 36 locators; contents compared with OAI26lib's folders HermitianEndpoint and BoundedGerbeExponent: independent (sections cut across files: Root.lean serves 1.2 and 6.1–6.3, Compare.lean 7.1–8.4, Proof.lean 9.2 and 11.1; the order is forced by the *Needs:* lines of 8.4, 11.1 and 12.2–12.4)

Research link: Layers 1–3 prove the three endpoint statements behind compression, and Layer 4 the exclusion statement, steps of the formal route to the Tate conjecture for divisors on surfaces over finite fields (OpenAI 2026, OAI26TCD Theorem 1.1 and §12; OAI26lib Assembly/TateSurface.lean); rests on the README's Summary and on both sources as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, lean/OAI, commit 25d68c0, declarations opened), which carries every headline; field: algebraic geometry, mathematics; authors OpenAI, no match with the pull request's author.

## Not verifiable

- The detailed proofs behind the T2 routes (3.1, 4.1, 8.3, 8.4, 9.1, 10.1, 10.3): the formal library
  was read as text at the statements and their hypotheses; nothing was built, and the files Cover,
  Realize, Chain, Pivot, Block, Filtration, Denominator, Split, Twist, Generation, One, Layer, Step
  and Lift of SteinerBundles, DilatePolarize, DilateCorner and Vanishing were not opened (their
  names are taken from the Locator lines; the theorems they feed were opened).
- The statements of RankGapsOnThickCrossesPartII §§8.3, 14.3 and 15.1, RankTestsAndBlockApproximation
  §§6.2 and 8.7 and PlanarPricesInPositiveCharacteristic §6.4 beyond their headings and the use that
  RankGapsOnThickCrossesPartII §15.3 makes of them: 12.4 only names them as inputs.
- Whether 9.2 fails outside characteristic p: R01 rests on the route and the library's hypothesis,
  not on a counterexample.

## Questions for the author

- 4.1, (regular) and (corner): the route uses only that M is flat over C and that s ↦ s^(p^q) keeps
  nonzerodivisors of the domain O_C; is perfectness of k needed for these two clauses, or only for
  what the route takes from the formal library's file?

## Source issues

- none

## For the human reviewers

- **Licence.** Both sources are files of github.com/openai/math, recorded in `sources.toml` as
  `author-page`, Apache-2.0; the README calls them unrefereed and machine-written. `Suggested.lean`
  declares nothing, so no declaration is adapted from that library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "372cf4516e7f9beebd13eb6160abc4795979c01b", "job": "RT-TwistedBundlesAndHermitianPencilsPartV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
