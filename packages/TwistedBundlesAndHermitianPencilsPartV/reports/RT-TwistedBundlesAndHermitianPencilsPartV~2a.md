<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43695#issuecomment-7991468704 -->
Red team round 2 pass a (claude) of ab0058d

Verdict: needs_changes

**Source independence:** 19 passages compared with 2 sources (11 lines of the comparison with the manuscript against OAI26TCD §12, pp. 56–61, and the statements it names; 8 statements against the docstrings of `shifted`, `stabilizers`, `exists_sampler`, `Small`, `rounded`, `Cloud`, `Return` and `neutral_frob` in OAI26lib), none shared beyond standard names; largest share OAI26lib, 26 of 37 locators; contents compared with OAI26lib's folders HermitianEndpoint and BoundedGerbeExponent: independent (Root.lean serves 1.2 and 6.1–6.3, Compare.lean 7.1–8.4, Proof.lean 9.2 and 11.1; the order of the sections is forced by the needs lines of 8.4, 11.1 and 12.2–12.4)

**Research link:** Layers 1–3 prove the three endpoint statements behind compression and Layer 4 the exclusion statement, steps of the formal route of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic*, to the Tate conjecture for divisors on surfaces over finite fields; rests on the README's Summary and on OAI26TCD §12 and OAI26lib Assembly/TateSurface.lean as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, lean/OAI, commit 25d68c0, declarations opened), which carries every headline; field: algebraic geometry in characteristic p, mathematics; authors OpenAI, no match with the pull request's author.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The needs lines cite TwistedBundlesAndHermitianPencilsPartIV without a section sign, and the section check now reads none of those citations although that roadmap can be read

   Every citation of TwistedBundlesAndHermitianPencilsPartIV on a `*Needs:*` line and in a Dependencies
   paragraph has the form `TwistedBundlesAndHermitianPencilsPartIV 1.1` (35 lines: the needs lines of
   3.1, 4.1, 7.3, 8.4, 10.3, 11.1, 11.2 and 12.1–12.4, lines 378–379, 461, 655, 783–784, 983–984, 1024,
   1070–1072, 1144–1145, 1186, 1222 and 1264, and the Dependencies paragraphs of Layers 1–4). An id
   without a sign is not read as a citation of the other roadmap; here the ids 1.1, 1.2 and 3.1 are also
   section numbers of this roadmap, the case in which a sign-less id is dropped. The consequence is that
   the supplier edges from eleven sections to Part IV, the supplier whose named statements 3.1, 4.1 and
   11.1 prove and whose §12.1 carries 11.2 and all of Layer 4, are neither checked nor recorded, so a
   renumbering in Part IV would pass unseen and the merge order built from these lines lacks the edge.

   How I know: the section check at this head prints the roadmaps it read at the heads of their open
   pull requests — TwistedBundlesAndHermitianPencilsPartIII, RankGapsOnThickCrosses,
   RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic
   and RankTestsAndBlockApproximation — and TwistedBundlesAndHermitianPencilsPartIV is not among them,
   although it is now an open roadmap (its text was opened for this pass; it is the line before this
   roadmap in the merge order). On a copy of the README in which only those 35 lines were changed to
   `TwistedBundlesAndHermitianPencilsPartIV §1.1` and the like, the same check adds
   TwistedBundlesAndHermitianPencilsPartIV to the roadmaps it reads and still reports 0 findings, and the
   dependency check still reports 0 problems. So every one of the cited sections resolves at Part IV's
   current text, and the only obstacle to the signed form is gone.

   In round 1 this was a format note of both passes, left unchanged for the reason that Part IV existed
   only as an accepted text on the board and the signed form was refused. That reason held then; it no
   longer holds for Part IV. It still holds for RankTestsAndBlockApproximationPartII (neither on main nor
   an open roadmap), whose five citations in 11.2 stay as they are until it can be read.

   The smallest repair: on those lines write the sign, either as tested
   (`TwistedBundlesAndHermitianPencilsPartIV §1.1, TwistedBundlesAndHermitianPencilsPartIV §1.2 and
   TwistedBundlesAndHermitianPencilsPartIV §3.1`) or as one signed list
   (`TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1`), and run the section check again.
   Nothing else in the sections changes.

One finding (P2), one small correction and two format notes. The finding is about how the needs lines
cite one supplier; no statement of the roadmap was found false. Both findings of round 1 are repaired
at this head and no repair introduced an error (section "Earlier findings at this head"). The whole
README (1610 lines), the whole `Suggested.lean` (64 lines, no declaration), the six units under
`additions/`, the filed text and the two round-1 reports with their repair report were read.

## C01 — Five of the six ids of the new SchemeAndStackFoundations sections are also given by suppliers of this roadmap to sections of their own

§§0.32, 2.26, 2.27, 3.9 and 4.26 are the next free ids on main, and other open roadmaps and board
packages add sections under the same ids; among them are this roadmap's own suppliers
(RankGapsOnThickCrosses adds §0.32 on fibres and the projection formula and §2.26 on étale direct
images, TwistedBundlesAndHermitianPencilsPartIV at its open head adds §2.26 on layers of modules flat
along a multiple divisor and §3.9 on Riemann–Roch along a divisor,
TwistedBundlesAndHermitianPencilsPartII adds §4.26). The second to merge renumbers its addition and its
citations. Since the suppliers merge first, it is this roadmap's ids in the routes, the Dependencies
paragraphs, Scope and ownership and the supplier contracts that will move; the needs lines cite the
units by layer and title. No subject is stated twice: the titles and statements of the colliding
sections differ from the six units. This was recorded in round 1 and nothing in the package has to
change now.

## N01 — The statement of 12.2 invokes 11.2(b), which its needs line does not list

The last sentence of the statement of 12.2 (lines 1165–1167) says of the geometric form of compression
"by 11.2(b) that form holds for it", while 12.2 is an implication "given … the compression statement"
and its `*Needs:*` line has 12.1 as its only section of this roadmap. Either drop the clause (the
parenthesis before it already says that Part IV §12.1 derives the geometric form from the compression
statement, which is all the implication uses) or add 11.2 to the needs line; no cycle arises either
way.

## N02 — The Check of 8.4 illustrates the factor p^q with the map for q = 1

"p^q from the jet direction (τ ↦ τ^p on k[τ]/(τ^(jp)))" (line 793): for general q the map is
τ ↦ τ^(p^q) on k[τ]/(τ^(jp^q)), free of rank p^q over k[τ]/(τ^j). The rank p^(3q) is right.

## Earlier findings at this head

- **Round 1, pass a, F01 (9.2 without the characteristic): repaired.** 9.2 now opens "Let U be a panel
  of degree d over k, of characteristic p, R a path of U, and L_1, …, L_β line bundles on X"
  (line 882). The formal library has the same standing hypothesis (OAI26lib, HermitianEndpoint/Proof.lean,
  lines 28–30 and 36–42: `[Fact (ringChar k).Prime]`, p the characteristic). The repair also made the
  characteristic explicit in 10.3 ("Let k be algebraically closed of characteristic p", line 963), whose
  clouds are indexed by p^a. No new error: with p = 2, a = 0, j = 1 and one L_1 = O the statement gives
  the rank-3 bundle of the Layer 3 example.
- **Round 1, pass a, F02 (4.1 used a degree bound stated for geometrically connected curves):
  repaired.** The route of 4.1, (positive)(1), now reads "SchemeAndStackFoundations §3.2 is applied to C
  over the field k′ = H⁰(C, O_C) … k′ is finite over the perfect k, hence separable, so C is smooth and
  proper over k′, and geometrically connected over it … Degrees over k are e = [k′ : k] times degrees
  over k′, and g_C = e·g′ … so a degree over k above 2g_C − 2 = 2e·g′ − 2 is a degree over k′ above
  2g′ − 2/e ≥ 2g′ − 2" (lines 433–439). Recomputed: e·deg′ > 2e·g′ − 2 gives deg′ > 2g′ − 2/e, and
  2g′ − 2/e ≥ 2g′ − 2 for e ≥ 1; SchemeAndStackFoundations §3.1 on main gives H⁰(C_K) = K after every
  extension K of k′, and it is now on the needs line, in the Dependencies paragraph and in the supplier
  contracts. The new Check (ℙ¹ over 𝔽₄ read over 𝔽₂; lines 473–477) is true: over 𝔽₄, O(−1) is acyclic
  and H¹(O(−2)) = 𝔽₄; over 𝔽₂ the degrees are −2 and −4, g_C = 0 and 2g_C − 2 = −2, so the bound over k is
  sufficient and not necessary, as the text says.
- **Round 1 small corrections and notes.** Pass a C02 (8.4, "along the jet Frobenius X_(p^q) → X",
  line 771): applied. Pass a N02 (8.2, "every line bundle C on X", line 686): applied; D₀ = c + 1 does
  not depend on C. Pass a N01 and pass b N01 (Locators of 12.1 and 12.2 say "a private lemma, reached
  through exclusion_of_boundedExponent", lines 1152 and 1196): applied, and both are `private lemma` in
  BoundedGerbeExponent/Arithmetic.lean (lines 43 and 57 of its text). Pass b C01 (the Čech clause of
  the units §2.26 and §4.26): applied; in §2.26 the finite intersections Z_(s_(i_0) ⋯ s_(i_m)) are basic
  opens of the affine Z_(s_(i_0)), so no separatedness is used, and §4.26 names the hypothesis the
  pinned comparison asks. Pass b C02 (Layer 3 example, the direction of tracking, lines 1086–1088) and
  pass b C03 (first Check of 0.1, lines 222–224): applied. Pass a C01 and pass b C04 (shared ids):
  nothing to change, see C01 above. Pass a N03 and pass b N02 (bare citations): the reason given has
  lapsed for one of the two roadmaps, see S01.

## Verified sound

Counts: 0 declarations in `Suggested.lean`; 26 README sections and 8 Conventions paragraphs read; 6
units read and recomputed; 37 locators verified (the 26 Locator lines: every file and declaration name
found in the text of the formal library at commit 25d68c0; 11 into the manuscript at their printed
pages); 49 Checks and 7 worked examples read, those with a value recomputed (table); 92 rows of
supplier citations checked (second table).

**Suggested.lean.** It declares nothing: a module docstring and an empty namespace, two imports, both
modules present at the pin, no `set_option`, no `sorry`, no `lemma`. The five headlines of the Summary
(good pushes 3.1, vanishing on dilated families 4.1, availability 11.1, compression 11.2(b), exclusion
from bounded exponent 12.3–12.4) are each named in the docstring with the carriers the pins lack
(flags and panels, paths and dilated families, Gerb(X) and twisted bundles, jet templates, boards and
levels); I searched the pinned Mathlib and Tau Ceti for these objects and found none. No statable
headline is absent and nothing is padding. There being no named declaration, there was no elaborated
signature to compare.

| declaration / target | section, context | instances tried | values on each side | result |
|---|---|---|---|---|
| `Suggested.lean` (none) | namespace only | — | 5 headlines named as not statable; no carrier at the pins | agrees with Conventions (viii) |
| 0.1(a), route | X, Y proper over noetherian rings | resolution of length ℓ > cd(Y) | H^i(f^*M ⊗ K^n) ↪ H^(i+ℓ)(f^*K_ℓ ⊗ K^n) = 0 once n ≥ max_c b_c | true |
| 0.1, Checks | ℙ¹, f_e Frobenius, M = O(−1), b = 0; f = id | regular at C | O(C − p^e) acyclic iff C ≥ p^e − 1; q(b + C₀) = p^e with C₀ = 1; C = b | true |
| 1.1(ii) | product path, j ≤ p^a; j = p^a + 1 | F_a(fτ^i) | f^(p^a)τ^(ip^a) = 0 for i ≥ 1; τ^(p^a) ≠ 0 | true, bound sharp |
| 1.2(iv) | any return | div∘κ; κ∘div | F_a^D and F_a^(C_(j,m)), after cancelling D ⊂ X and C_(j,m) ⊂ X_j | true |
| 1.2(v) | q, a | ι_R∘jet∘(X_(jp^q) → X_j) | (X_(jp^q) ⊂ 𝒳)∘F_(q+a) | true |
| 1.2, Checks | (j, m, a) = (1, 1, 0); (1, 0, 0); (1, 2, 0) | return | (id, id); (id, empty); none, x ≠ 0 on D_2 | true |
| 3.1 (good) | n ≥ 3, i ≤ p^q − 1; p = 2, q = 3, r = 1, d = 2, χ(E) = 5 | twist; χ | np^q − i ≥ 2p^q + 1; Σ_(i<8)(5 − 2i) = −16 ≤ 384 | true |
| 3.1 (good), x-flatness | a + b = m | kernel of x^b on the push | kernel of x^(bp^q) on M = x^(ap^q)M = x^a·(push) | true |
| 4.1 (positive)(1) | e = 1, 2, 3; g′ = 0, 1 | threshold over k′ | deg′ > 2g′ − 2/e ≥ 2g′ − 2; c = max(t − 1, t·deg R + 2g_C − 1) serves | true |
| 4.1 (positive)(2) | a < mp^q, s > m, deg A ≥ 1, deg Δ ≥ 0 | both twists | sp^q − a > (s − m)p^q ≥ p^q; a·deg Δ + p^q·deg A ≥ p^q | true |
| 4.1 (negative) | deg A ≤ −m·deg Δ − 1; Δ = O, A = O | degree; section | ≤ p^q(m·deg Δ + deg A) ≤ −p^q; the section 1 survives | true, strict |
| 4.1 (regular) | s a nonzerodivisor of O_C | action on the push | s^(p^q) on M, flat over C | true |
| 6.1(a), (b) | ℤ/4 with r = 2, n = 4; n = 0, r = 1; n = 1 | conclusion | 2·2 = 2·0, 4·2 = 4·0, 2 ≠ 0; α = 1, β = 0; M = O | true, coprimality needed |
| 6.2 | W = T′ restricted to C_(j,m) | W^n; W^(p^a) | tl(div^*(V restricted to D)) = 1; F_a^*W = div^*κ^*W ≅ tl(div^*M)^(p^a) | true |
| 6.3 | return for (jp^q, mp^q, q + a), T^(p^q) | n-th power | tl(V^(p^(q+a))) | true |
| 7.1 | n = 3, r = 2, v = (2, 1); ceiling | u, w | (1, 0), (1, 2), L_1^4L_2^2L_1^(−3) = L_1L_2^2; ceiling: u = 2 = r, w = −2 | true |
| 7.2 | n = 0 with β = 0 and β ≥ 1; n = 1 | small | all T, (curv T)^0 = 1; none; T·tl(C) = 1 | true |
| 7.3 | r = p^a | (T·tl(lattice(u))^(−1))^n | tl(lattice(v)^(p^a)·lattice(u)^(−n)) = tl(lattice(w)) | true |
| 8.1 | ℙ¹, L_1 = O(1); digits < N | cost | exactly 1; Σ v_i c_i ≤ N·Σ c_i | true |
| 8.2 | c = 2, n = 3, t = 2, d = 7; n = 0; p = 2, n = 4 | (c + 1)(nt + 1) − (d + tnc) | 21 − 19 = 2 = c + nt + 1 − d; no q ≥ 1 | true |
| 8.3 | d₁ = −g₀ − t₀ − D; 𝔽₂, ℙ¹, three points | regularity of i_j^*(B^∨ ⊗ E); sections | −g₀, so generated and acyclic; x, y, x + y each vanish at one point | true, infinite field needed |
| 8.4 | ranks; charge | both sides of the hit; i^*g′ | a_K·#I·p^(3q) each; curv T = (curv T)^(p^q) as p^q ≡ 1 mod n | true (N02 on the Check) |
| 9.1, Check and (5) | a = (3 5; 7 −3), (3 5; 7 4); δ = L³ ⊗ det A | det(1 + τa); det(S ⊗ L) | 1 and 1 + 7τ; (det A)^r ⊗ L^(3r) = δ^r ≅ i_j^*ρ^*δ | true |
| 9.2 | t = d₁ − c; p = 2, a = 0 | regularity; bound; rank | c + t = d₁; max(c − t, c + t) = c + abs(t); 3 | true |
| 10.1 | r = 3, g = 1, N = 2; g = 0, N = 1; L = O(−ry_i − z_l), δ = r + g | deg V; deg L + δ | 24 − 18 = 6 and r·deg V = 18 = r^N·N·g; 0; g − 1, so h⁰(A(−ry_i − z_l)) = 0 and the section of A(−ry_i) is a unit at z_l | true |
| 10.2 | M of degree 0, y = 1; c = max(0, C) | r·deg V | 0 ≤ c; r^N·C ≤ r^N·c | true |
| 10.3 | cloud (c, p^a, y), E = B restricted to D of rank r | χ(F_a^*V ⊗ E) | y·χ(E) + r·p^a·deg V ≤ y·r·(χ(H^(b′+g₀)) + c) | true |
| 11.1, scale | p = 2, r₀ = 3, β = 2, N = 1, h = 2; A = 9; general h ≥ 2 | t, A, r | 3, 15, 16, 2^8 ≤ 2^15, 768 ≤ 2^15; 768 > 512; r ≤ p·h^t ≤ h^(t+p), 3r^(N+1) ≤ r^(N+2) ≤ h^A | true |
| 11.1, templates | proxy rank 3r, length r^N, r^β models | Part IV §2.1 | a = 3r ≥ 1, b = r^N ≥ 1, z = r^β ≤ λ, b·a ≤ λ, models tame (C, b·a) | true |
| 11.2(b) | k infinite | #k ≥ 2d | holds for every d | true |
| 12.1 | N = 1; x = 0; x < 0 | conclusion | 0 = 0; 0 = 0; x·u·exp = 0 gives abs(x)·u·exp = 0 | true |
| 12.2 | t = 0; b | b = abs(x)·c_Δ | 1 ≤ b ≤ κ·c_Δ, κ fixed before t | true |
| §0.32 (unit) | Spec k[τ]/(τ^j), j ≤ p^a; j = p^a + 1; a = 0 | ρ | c ↦ c^(p^a); none; i⁻¹ | true |
| §2.26 (unit) | 𝔽₂ example; f = Σ a_i t_i ∈ T; ℙ² | morphism; unit ideal on Z_f; cover | none; (Σ a_i t_i/f)^M = 1 has each term divisible by some t_i^(deg f)/f^(deg t_i); three planes | true |
| §2.27 (unit) | V(t²) in 𝔸¹ × ℙ¹, O(1); elliptic curve, O(P) | h⁰; generation | 4; fails with H¹(O) ≠ 0 | true |
| §3.9 (unit) | ℙ¹, O ⊕ O(5); r = 1, 2; coefficient map | c; syz; image and kernel | −6; O(−z), degree −2; image (u), kernel syz(A(−z)/A(−rz)) | true |
| §3.10 (unit) | g = 1, L = O, δ = 0; deg L + δ = g − 2 | H¹ | 0 for O(P − Q), not for O; χ = −1 | true, sharp |
| §4.26 (unit) | gluing with det 1 + ι; r = 1 | det(g(1 + a)), tr a = −ι | (1 + ι)(1 − ι) = 1; E′ = Λ′ | true |

**Supplier citations.** SchemeAndStackFoundations, AlgebraicModuliForArithmeticGeometry,
EtaleCohomologyFoundations and NashBlowups were read on main; RankGapsOnThickCrosses,
RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils and its Parts II, III and IV,
RankTestsAndBlockApproximation and PlanarPricesInPositiveCharacteristic at the heads of their open
pull requests; RankTestsAndBlockApproximationPartII in its accepted text on the board. The heads of
all but Part II and Part IV are the commits round 1 read. Part IV, read in round 1 as a board text, is
read here at its open head, section by section. "RGTC addition" is a section RankGapsOnThickCrosses
adds to the named roadmap; "unit" is a section of `additions/`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle, with uniform constants) | yes (RGTC addition, §1.8 there) | yes | regular resolutions, tensor rule |
| 0.1 | SchemeAndStackFoundations §2.6 | yes | yes | Serre vanishing |
| 1.1 | SchemeAndStackFoundations §0.29 | yes | yes | |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius through a thickening) | yes, unit | yes | |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes (RGTC addition) | yes | (b) |
| 1.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | paths, jets |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | |
| 1.2 | RankGapsOnThickCrosses §1.2 | yes | yes | marked points |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV 1.1 | yes, open head | yes | x-flat, fit, good; S01 on the form |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV 1.2 | yes, open head | yes | iterated extensions |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV 3.1 | yes, open head | yes | the four push laws, same clauses |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | |
| 3.1 | RankGapsOnThickCrosses §1.2 | yes | yes | x a nonzerodivisor |
| 3.1 | SchemeAndStackFoundations Layer 0 (fibres, the projection formula, ranks and duality of direct images) | yes (RGTC addition) | yes | |
| 3.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes (RGTC addition) | yes | |
| 3.1 | SchemeAndStackFoundations Layer 2 (divisor sequences and Euler characteristics along nilpotent ideals) | yes (RGTC addition) | yes | |
| 3.1 | SchemeAndStackFoundations §§2.6 and 3.3 | yes | yes | |
| 3.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | yes | yes | |
| 3.1 | NashBlowups §5.3 | yes | yes | perfect field |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIV 3.2 | yes, open head | yes | the four dilation laws, same clauses |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | yes | yes | deg Δ ≥ 0 |
| 4.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes | yes | corners |
| 4.1 | SchemeAndStackFoundations Layer 0 (the two sections above) | yes | yes | |
| 4.1 | SchemeAndStackFoundations Layer 2 (divisor sequences) | yes | yes | |
| 4.1 | SchemeAndStackFoundations §2.6 | yes | yes | |
| 4.1 | SchemeAndStackFoundations §3.1 | yes | yes | H⁰ after field extension |
| 4.1 | SchemeAndStackFoundations §3.2 | yes | yes, over k′ = H⁰(C, O_C) | geometrically connected there |
| 4.1 | SchemeAndStackFoundations §3.3 | yes | yes | |
| 4.1 | SchemeAndStackFoundations Layer 3 (negative twists and kernel bundles on curves) | yes, unit | yes | integral proper curve |
| 4.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | yes | yes | |
| 6.1 | RankGapsOnThickCrosses §§2.2 and 2.3 | yes | yes | §2.3(i) |
| 6.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | yes | yes | (a) |
| 6.2 | RankGapsOnThickCrosses §§2.2, 2.3 and 2.8 | yes | yes | (L2) |
| 6.2 | RankGapsOnThickCrosses Conventions (iii) | yes | yes | (EB) |
| 6.2 | EtaleCohomologyFoundations §F.0.4 | yes | yes | |
| 7.2 | RankGapsOnThickCrosses §2.2 | yes | yes | |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIV 2.2 | yes, open head | yes | g^n = 1, g trivial on D, every r prime to n, digits below n |
| 8.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | yes | yes | |
| 8.2 | RankGapsOnThickCrosses §2.3 | yes | yes | |
| 8.2 | SchemeAndStackFoundations Layer 0 (the two sections above) | yes | yes | |
| 8.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | |
| 8.3 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | yes | yes | g₀, t₀ |
| 8.3 | SchemeAndStackFoundations Layer 2 (general position and covers by unit loci) | yes, unit | yes | |
| 8.3 | SchemeAndStackFoundations Layer 2 (generation along thickenings) | yes, unit | yes | |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV 2.1 | yes, open head | yes | tame, templates, covering: Q^(⊕e) hits E^(⊕a), B hits a model |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV 2.2 | yes, open head | yes | |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV 2.3 | yes, open head | yes | multiplicity #I·p^(3q), neutral restriction, threshold after G |
| 8.4 | RankGapsOnThickCrosses §§2.3 and 2.6 | yes | yes | |
| 8.4 | SchemeAndStackFoundations §0.29 | yes | yes | |
| 8.4 | SchemeAndStackFoundations Layer 0 (the two sections above) | yes | yes | (e) |
| 9.1 | SchemeAndStackFoundations §2.6 | yes | yes | |
| 9.1 | SchemeAndStackFoundations Layer 2 (general position and covers by unit loci) | yes, unit | yes | δ + 1 = 3 opens |
| 9.1 | SchemeAndStackFoundations Layer 4 (deformation with fixed determinant) | yes, unit | yes | |
| 9.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | yes | yes | |
| 9.2 | RankGapsOnThickCrosses §§2.6 and 3.1 | yes | yes | §3.1(i) |
| 10.1 | SchemeAndStackFoundations §§3.2 and 3.3 | yes | yes | k algebraically closed |
| 10.1 | SchemeAndStackFoundations Layer 3 (negative twists and kernel bundles on curves) | yes, unit | yes | |
| 10.1 | SchemeAndStackFoundations Layer 3 (simultaneously nonspecial twists) | yes, unit | yes | |
| 10.2 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 10.3 | TwistedBundlesAndHermitianPencilsPartIV 1.1 | yes, open head | yes | |
| 10.3 | TwistedBundlesAndHermitianPencilsPartIV 2.1 | yes, open head | yes | tame (c, r): a vector bundle of rank r, good on D_m |
| 10.3 | RankGapsOnThickCrosses §§2.6 and 3.1 | yes | yes | §3.1(vii) |
| 10.3 | SchemeAndStackFoundations §3.3 | yes | yes | |
| 10.3 | SchemeAndStackFoundations Layer 2 (top cohomology, Euler characteristics under injections and generically bijective maps) | yes (RGTC addition) | yes | (a), (c) |
| 10.3 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity) | yes | yes | |
| 11.1 | TwistedBundlesAndHermitianPencilsPartIV 2.4 | yes, open head | yes | Avail(k), same hypotheses, c ≥ 3 |
| 11.1 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | yes | yes | trivial along a closed subscheme |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV Conventions (v) | yes, open head | yes | Extract(k), clauses (i)–(v) |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV 0.3 | yes, open head | yes | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV 2.4, 3.1 and 3.2 | yes, open head | yes | the three named statements |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV 12.1 | yes, open head | yes | Comp(k) from the four named statements; its geometric form from Comp(k) |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | yes | yes | |
| 11.2 | TwistedBundlesAndHermitianPencils Conventions (iii) and §4.4 | yes | yes | |
| 11.2 | RankGapsOnThickCrossesPartII §15.2 | yes | yes | |
| 11.2 | RankTestsAndBlockApproximationPartII 4.1, 4.2, 4.3 and 4.4 | yes (board text) | yes | "every statement holds over every field" |
| 11.2 | RankTestsAndBlockApproximationPartII 6.4 | yes (board text) | yes | an extractor exists if #k ≥ 2d |
| 12.1 | TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4 | yes | yes | |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV 0.3 | yes, open head | yes | powers of pair classes, π |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV 0.4 | yes, open head | yes | smooth integral of finite type, k algebraically closed |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV 0.7 | yes, open head | yes | noetherian, integral, regular local rings, n invertible |
| 12.1 | RankGapsOnThickCrosses §§1.3 and 2.8 | yes | yes | |
| 12.2 | TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4 | yes | yes | |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIV 0.3 | yes, open head | yes | the class 0 gives T with T^n = 1, trivial over Z |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIV 12.1 | yes, open head | yes | |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | yes | yes | |
| 12.2 | RankGapsOnThickCrosses §§1.3 and 2.8; RankGapsOnThickCrossesPartII §§15.2 and 15.3 | yes | yes | |
| 12.3 | TwistedBundlesAndHermitianPencils §§3.1, 4.1, 4.3, 4.4 and 4.5 | yes | yes | |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIV 12.1; TwistedBundlesAndHermitianPencilsPartIII §25.1 | yes | yes | |
| 12.3 | RankGapsOnThickCrosses §§1.2 and 1.4; RankGapsOnThickCrossesPartII §15.3 | yes | yes | |
| 12.4 | RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1 and 15.3 | yes | yes | |
| 12.4 | RankTestsAndBlockApproximation §§6.2 and 8.7; PlanarPricesInPositiveCharacteristic §6.4 | yes | yes | |
| 12.4 | TwistedBundlesAndHermitianPencils §§3.1 and 4.5; TwistedBundlesAndHermitianPencilsPartIV 12.1; TwistedBundlesAndHermitianPencilsPartIII §25.1 | yes | yes | |

Part IV at its open head says of itself what this roadmap says of it: its three endpoint statements
and the extraction statement are hypotheses there, their routes are left to this roadmap, and it lists
the sections this roadmap cites (0.3, 0.4, 0.7, 1.1, 1.2, 2.1–2.4, 3.1, 3.2 and 12.1). No object is
owned twice, and no needs line of Part IV cites this roadmap, so there is no cycle.

**The six units.** Each belongs to SchemeAndStackFoundations and to its layer, is stated at the
supplier's generality, carries the next free id of its layer on main (main has none of §§0.32, 2.26,
2.27, 3.9, 3.10, 4.26; last units 0.31, 2.25, 3.8, 4.25), cites only sections that are on main and
declarations found at the pins, has no source line, no record line and no gap, and derives its
statement in its route (recomputed in the table above; for §2.26 also the step that Z_f is affine, for
§3.9 the induction on r, for §4.26 the choice of gluings of determinant 1).

**Pinned names.** Found at the pins: `Nat.gcd_eq_gcd_ab`, `exists_nat_pow_near`, `Matrix.det`,
`AlgebraicGeometry.Scheme.iterateFrobenius` with its naturality and additivity lemmas,
`exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius`, `cohomologyPushforwardIsoOfIsAffineHom`,
`pushforwardTensorPullbackIso`, `finrank_relativeFrobenius_of_smoothOfRelativeDimension`,
`vectorBundleDegree`, and the names the units cite (`isUniversalHomeomorphism_iterateFrobenius`,
`Spec_map_powRingHom`, `homologyCechComplexIsoCohomology`, `eulerDegree`, the high-degree vanishing
lemma, `SheafOfModules.GeneratingSections`, `Ideal.subset_union_prime`,
`isAffine_of_isAffineOpen_basicOpen`).

**Locators.** OAI26lib: all declaration names of the 26 Locator lines are in the named files at commit
25d68c0. Reopened in full: HermitianEndpoint/Proof.lean (`shifted` with D = c + abs(t); `scale` with
A = (t + l)·max(b, N + 2); `abundant` under an algebraically closed field, total space smooth of
relative dimension 2 and D smooth, with the étale base-change class in universe 1; the instance),
BoundedGerbeExponent/Arithmetic.lean (`br_kill` and `bound_of_exponent` private, constant R·scalar;
`exclusion_of_boundedExponent` with bounded exponent over every algebraically closed field of prime
characteristic) and UniformBound.lean (`boundedExponent` from four classes, the instance `exclusion`
from three more). PushProof.lean and DilateProof.lean take a perfect field, and the general-position
lemmas of Jet.lean an infinite field, as the README says. OAI26TCD: §12 and display (12.1) on p. 56,
Lemma 12.1 on p. 57, §12.2 on p. 58, Definition 12.2 and §12.3 on p. 59, §12.4 on p. 61, Theorem 2.7 on
p. 9, Theorem 3.11 on p. 21, Lemma 10.3 on p. 49, Proposition 10.7 on p. 51, each at its printed page,
and each line of the comparison with the manuscript says what the text there does.

**Dependency check.**

    depcheck: 93 roadmaps, 400 edges, 0 problem(s)

**Section check** (pull-request numbers and commit ids left out).

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: TwistedBundlesAndHermitianPencilsPartIII; RankGapsOnThickCrosses; RankGapsOnThickCrossesPartII; TwistedBundlesAndHermitianPencils; PlanarPricesInPositiveCharacteristic; RankTestsAndBlockApproximation
    sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

It reports no finding, and S01 is about what its first line does not list.

**Policy.** The pull request changes only the package folder (README, `Suggested.lean`,
`additions.json`, the six units, `metadata.toml` and reports). No pull-request number, machine path,
`lemma`, `set_option`, gap or "must provide" in the README, the Lean file or the units; every section
has a Locator; no algorithm.

**Ownership.** Searched by object on main and in the open roadmaps given for this pass: returns,
matching, small twisted lines, the cost of a twist, the regularity budget, stabilisers, the sampler,
clouds and tame payloads have no second owner. The notions of Parts III and IV and of
RankGapsOnThickCrosses are cited, not restated. 0.1 is stated here, with the sentence saying where it
belongs, because the section it extends is not on main.

**Headlines.** Good pushes (3.1), vanishing on dilated families (4.1), availability (11.1),
compression (11.2(b)) and the exclusion statement from bounded exponent (12.3, 12.4); none is statable
at the pins and each is named in the module docstring with what it lacks.

Filed text: 13 sections compared; departures: none

Board issue 40793, §§1–13 with its Conventions: §1 is 1.1–1.2; §2 the citations of Part IV in
Conventions (ii); §3 and §4 are 3.1 and 4.1, the filed algebraically closed forms beside the
perfect-field forms the filed text says the proofs give; §§5 and 11 are 11.1; §6 is 6.1–6.3; §7 is
7.1–7.3; §8 is 8.1–8.4; §9 is 9.1–9.2, with the filed characteristic restored (`corrected:` pass a F01
of round 1 in the repair report, checked above); §10 is 10.1–10.3; §12 is 12.1–12.4, the filed forms
beside the general ones; §13 stands under Scope and ownership. The route step of §4 that round 1
corrected (pass a F02) is carried as corrected. Statuses and citations are as filed; the filed
additions are the six units and 0.1.

Source independence: 19 passages compared with 2 sources (11 lines of the comparison with the manuscript against OAI26TCD §12, pp. 56–61, and the statements it names; 8 statements against the docstrings of `shifted`, `stabilizers`, `exists_sampler`, `Small`, `rounded`, `Cloud`, `Return` and `neutral_frob` in OAI26lib), none shared beyond standard names; largest share OAI26lib, 26 of 37 locators; contents compared with OAI26lib's folders HermitianEndpoint and BoundedGerbeExponent: independent (Root.lean serves 1.2 and 6.1–6.3, Compare.lean 7.1–8.4, Proof.lean 9.2 and 11.1; the order of the sections is forced by the needs lines of 8.4, 11.1 and 12.2–12.4)

Research link: Layers 1–3 prove the three endpoint statements behind compression and Layer 4 the exclusion statement, steps of the formal route of OpenAI (2026), *The Tate conjecture for divisors in positive characteristic*, to the Tate conjecture for divisors on surfaces over finite fields; rests on the README's Summary and on OAI26TCD §12 and OAI26lib Assembly/TateSurface.lean as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, lean/OAI, commit 25d68c0, declarations opened), which carries every headline; field: algebraic geometry in characteristic p, mathematics; authors OpenAI, no match with the pull request's author.

## Not verifiable

- The detailed proofs behind the T2 routes (3.1, 4.1, 8.3, 8.4, 9.1, 10.1, 10.3): the formal library
  was read as text and nothing was built. Steps (2)–(4) of 9.1 (the block presentation and the
  vanishing of the Čech H² of traceless endomorphisms on the three-set cover) were not recomputed;
  the ranks, the determinants and the use of the unit §4.26 in step (5) were.
- The files of OAI26lib that the Locator lines of 9.1 and 10.1 list beside Theorem.lean, and
  DilatePolarize.lean, DilateCorner.lean and Vanishing.lean, are not among the texts held for this
  pass; their names were not checked.
- That `Suggested.lean` elaborates: no Lean was run in this pass; the file has no declaration.
- RankTestsAndBlockApproximationPartII was read in its accepted text on the board; a later change to
  it is not seen here.
- The statements of RankGapsOnThickCrossesPartII §§8.3, 14.3 and 15.1, RankTestsAndBlockApproximation
  §§6.2 and 8.7 and PlanarPricesInPositiveCharacteristic §6.4 beyond their headings and the use
  RankGapsOnThickCrossesPartII §15.3 makes of them: 12.4 only names them as inputs.

## Source issues

- none

## For the human reviewers

- **Licence.** Both sources are files of github.com/openai/math at commit 25d68c0, recorded in
  `sources.toml` as Apache-2.0 with the licence class `author-page`; the manuscript is an unrefereed
  preprint and the library is machine-written. `Suggested.lean` declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ab0058d4c63d03b0c1318b79b93a4e0914e2b333", "job": "RT-TwistedBundlesAndHermitianPencilsPartV~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
