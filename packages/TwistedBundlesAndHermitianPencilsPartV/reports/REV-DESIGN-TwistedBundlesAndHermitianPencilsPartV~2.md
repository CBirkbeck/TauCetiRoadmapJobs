<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42318#issuecomment-7951057715 -->
Review (claude) of c088534

Verdict: needs_changes

**Source independence:** 15 statements and 6 further prose passages compared with OAI26lib, and the comparison paragraph with OAI26TCD pp. 56 and 59; none shared (longest common run 4 words); largest share OAI26lib, 26 of 34 locators; contents compared with OAI26lib's folders and OAI26TCD's contents (14 sections): independent.

**Research link:** the endpoint statements and the exclusion statement are the last steps of the formal route to the Tate conjecture for divisors on surfaces over finite fields and the Birch and Swinnerton-Dyer formula over global function fields in OpenAI (2026), OAI26TCD §12 and OAI26lib Assembly/TateSurface.lean; this rests on the README's Scope section and on the source files read.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these endpoint and exclusion statements. Their field is algebraic geometry; the assembly connects them to Tate and function-field BSD. The pinned Frobenius, invertible-sheaf and degree APIs provide contact with the existing library. No refereed status is asserted for either source.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The citations of Part III on the `*Needs:*` lines carry no section sign, so the tools do not read them and the edges to Part III are lost.

   A scheduler that reads the needs of 1.1, 1.2, 3.1, 4.1, 8.3, 12.2, 12.3 and 12.4 sees no dependence on paths, dilated families, deformation data or the geometric deformation statement, although each of those sections uses one of them in its statement. The lines write `TwistedBundlesAndHermitianPencilsPartIII 20.1` (and `20.2`, `24.1`, `24.2`, `25.1`): in 1.1 (line 275), 1.2 (line 314), 3.1 (line 381), 4.1 (lines 456–457), 8.3 (line 719), 12.2 (line 1146, twice), 12.3 (line 1180), 12.4 (line 1211), and again in the four Dependencies paragraphs. How I know: the section check reports 22 unresolved citations for the README as it stands, all of Part IV and none of Part III; on a copy in which only `§` is put before those ids on the lines above (the two-line citation of 4.1 left as it is), it reports 30, the eight new ones being exactly `TwistedBundlesAndHermitianPencilsPartIII §20.1` at lines 275, 314, 381 and 719, `§24.1` and `§24.2` at line 1146 and `§25.1` at lines 1180 and 1211. So today the bare ids are dropped. Part IV's design writes the same citations with the sign (its 1.2, 2.1, 2.3, 12.1).

   The smallest change: write `TwistedBundlesAndHermitianPencilsPartIII §20.1`, `§20.2`, `§§24.1 and 24.2`, `§25.1` on those `*Needs:*` lines and in the Dependencies paragraphs, the name and the sign on one line in 4.1. The citations are then reported unresolved, as those of Part IV are, until Part III has a roadmap text the tools can read (its design is accepted on the board and it stands in the merge order); that is the true state of the supply and is no reason to leave the sign out. The prose form "TwistedBundlesAndHermitianPencilsPartIII, its section 20.1" outside those lines can stay.

2. **F02** (P2) In the Check of 8.3, "every morphism M → N is a nonzero linear form" is false: the zero morphism is the fourth.

   The Check (line 726) proves that over 𝔽₂ no morphism O → O(1) on ℙ¹ is bijective at the three rational points, and its conclusion is right, but the sentence that carries it miscounts: Hom(O, O(1)) = H⁰(ℙ¹, O(1)) = 𝔽₂x ⊕ 𝔽₂y has the four elements 0, x, y, x + y. The smallest change: "every nonzero morphism M → N is one of the linear forms x, y, x + y, which vanishes at (0 : 1), (1 : 0), (1 : 1) respectively, and the zero morphism is bijective nowhere". Tested on the instance: all four elements then fail at some rational point.

**Summary.** Changes are needed, for two reasons that a short repair settles: the eleven citations of Part III on the `*Needs:*` lines and in the Dependencies paragraphs carry no section sign, so the section check does not read them and those supplier edges are lost; and one sentence of the Check of 8.3 is false as written. The four findings of round 1 are otherwise settled: two repaired, one rightly disputed, one not actionable here for a reason I verified, though its 22 unresolved citations of Part IV remain until Part IV has a roadmap text the tools can read. There are four small corrections and four format notes, none blocking. This lane does not elaborate, and the design has no `Suggested.lean`.

Source independence: 15 statements and 6 further prose passages compared with OAI26lib, and the comparison paragraph with OAI26TCD pp. 56 and 59; none shared (longest common run 4 words); largest share OAI26lib, 26 of 34 locators; contents compared with OAI26lib's folders and OAI26TCD's contents (14 sections): independent.

Research link: the endpoint statements and the exclusion statement are the last steps of the formal route to the Tate conjecture for divisors on surfaces over finite fields and the Birch and Swinnerton-Dyer formula over global function fields in OpenAI (2026), OAI26TCD §12 and OAI26lib Assembly/TateSurface.lean; this rests on the README's Scope section and on the source files read.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these endpoint and exclusion statements. Their field is algebraic geometry; the assembly connects them to Tate and function-field BSD. The pinned Frobenius, invertible-sheaf and degree APIs provide contact with the existing library. No refereed status is asserted for either source.

## C01 — The conclusion of 8.4 uses sampling outside the domain Part IV's design gives it.

8.4 concludes "K samples curv T at n" from smallness and matching, with no hypothesis (curv T)|_D = 1, while TwistedBundlesAndHermitianPencilsPartIV §2.3, as its design stands on the board, defines sampling only for g with g|_D = 1 and n ≥ 1 prime to p. The route does supply what the clause needs (matching makes G′ neutral on C′), and in the one use, 11.1, curv T_ι = g_ι is admissible, so g_ι|_D = 1. The filed text of this roadmap, §8(d) of board issue 40793, and the source (OAI26lib `Compare.lean`, compare_samples, and `Spec.lean`, Samples, both without the restriction) state it for every g and every n. Either add "(curv T)|_D = 1" to 8.4 with a sentence that 11.1 has it, or, once Part IV §2.3 is stated for every g and n as its own filed text has it, state 8.4 for every n ∈ ℕ as filed and drop the sentence at lines 746–748.

## C02 — The standing hypothesis "n ≥ 1 with p ∤ n" is not used by 6.1.

The opening of Layer 2 (lines 508–509) puts 6.1 under a panel over k of characteristic p and n prime to p, but 6.1 is stated "on a scheme X", (a) and (b) need only r prime to n (for n = 0 that is r = 1, and (a) is trivial), and (c) is for any prime ℓ. The source has only the coprimality (OAI26lib `Root.lean`, tl_iso_coprime, neutral_root). Say that 6.1 holds for every n ∈ ℕ on every scheme, and keep the standing hypothesis for 6.2, 6.3 and 7.3.

## C03 — DivisorClassesOnSurfacesOverFiniteFields is spoken of as a roadmap that states and records, but it has no text yet.

The Summary (line 4), Downstream consumers (line 1243) and "The formal route to the surface statement" (line 1304) say that this roadmap "states" the two end theorems and "records" the formal route. It is neither on main nor an open pull request nor in the merge order; the board holds only its filed target. The filed "Why it matters" names it, so the name stays; say that it is planned, and keep the description of what it is to state.

## C04 — The Brauer image β_ζ is used in Layer 4 over a field that need not be algebraically closed.

The opening of Layer 4 takes any field k of characteristic p, and 12.1 says "For ζ pulled back from Spec k, exp_ζ(π v) = β_ζ(v)". TwistedBundlesAndHermitianPencils §4.4 defines β_ζ over an algebraically closed field only. The statement of 12.1 itself is in terms of exp_ζ and is unaffected. Add "over an algebraically closed k" to that sentence.

## N01 — "The specification" (Conventions (vi), line 746, and "the specified form" throughout) names a text a reader of the roadmap cannot find; say once what it is, for instance "the form the formal library states", or drop the word.

## N02 — `Nat.div_add_mod` is a declaration of Lean's core library (Init/Data/Nat/Div/Basic.lean), listed under "From Mathlib"; say so there.

## N03 — In the Example of Layer 4 the parenthesis "the only one with a root datum of order a power of ℓ when ℓ = char k" stands in a sentence about 12.2, which assumes ℓ ≠ p; move it to the remark on 12.3 or drop it.

## N04 — This design and Part IV's design each plan sections at the ends of SchemeAndStackFoundations Layers 2 and 3, and RankGapsOnThickCrosses adds to Layers 0 and 2: the second to merge renumbers its addition and its citations.

## Questions for the author

- 12.4 is stated "given" the expansion law, the push law, the score gap and the two exclusions, while RankGapsOnThickCrossesPartII §15.3(ii), at its open head, states bounded exponent for every board over every algebraically closed field of prime characteristic with no hypothesis. Convention (v) allows "given X" for a statement of a cited section, so nothing is wrong; would a sentence in 12.4 saying which of its inputs the suppliers state as theorems help the reader?

## Verified sound

### The findings of round 1

| finding | state | the passage now |
|---|---|---|
| F01 (P1), Part IV not available | not actionable here; reason verified, not re-raised | Part IV's design is on the board at commit f0e50d0 of the board repository: I read its README there. It has §0.3 (pair classes), §0.4, §0.7, §1.1, §1.2, §2.1–§2.4, §3.1, §3.2 and §12.1, each stating what Part V uses (table below). Completing and placing Part IV is not an edit of this package. The 22 unresolved lines of the section check remain until then |
| F02 (P2), six gaps | disputed, and the dispute holds | The README has no gap token and no contract "to be provided": it states the six sections under "Sections this roadmap adds to SchemeAndStackFoundations" (lines 1468–1521) with layer, statement, route and needs, and the plan lists them as the statements planned for the supplier. The unit files are written at the package stage. I checked the six statements (table below) |
| F03 (P2), strict inequality | repaired | 4.1 (negative), lines 447–450: "(mp^q − 1)·deg Δ + p^q·deg A ≤ p^q·(m·deg Δ + deg A) ≤ −p^q: the two sides of the first inequality differ by deg Δ ≥ 0" |
| F04 (P2), zero cases | repaired | 1.2, line 292: "j ≥ 1 and m, a ∈ ℕ", with (iv) split and a Check for (1, 0, 0); 8.1, line 651: "for every N ∈ ℕ", with a Check for N = 0; 8.2, line 673: "for every n ∈ ℕ" |
| C01, C02 | repaired | 8.3 Status, lines 732–735; 0.1 route, lines 204–213 ("First fix the length") |
| N01 | applied differently, accepted | numbered ids in the contracts (§§0.32, 0.34, 2.26, 2.28, 2.29, §1.8), layer-and-title on the needs lines |

The repaired pattern of F04 (ranges narrower than filed) I looked for in every section: none left except 8.4 (C01). The pattern of F03 (an added strict step): the other inequalities of 4.1, 8.2 and 11.1 are in the table below.

### Adversarial table

26 targets; rows for the 15 sampled targets, the headlines, the passages the repair changed and the six planned supplier sections. Values are mine.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1(a) | ℙ¹, char 3, f = F_2, M = O(−1), b = 0; f = id | f^*M = O(−9), regular at C iff C − 9 ≥ −1, i.e. C ≥ 8 = 3² − 1; id: C = b | C depends on f; Checks true | none |
| 0.1(a) route | ℙ¹: cd = 1, ℓ = 2 | H^i(f^*M ⊗ K^n) is reached from H^(i+s) of the terms, s < 2, and H^(i+2) of the kernel, 0 for i ≥ 1 | dimension shift closes | none |
| 0.1(b) | N regular at d | d + C + t₀ | tensor rule, AMAG §1.8(c) | none |
| 1.1(i) | 𝔸¹, m = 2; m = 0 | F_q^(−1)V(x²) = V(x^(2p^q)); V(1) = ∅ both sides | holds | none |
| 1.1(ii) | p = 3, a = 1: j = 3; j = 4 | (gτ)³ = g³τ³ = 0 in k[τ]/(τ³); τ³ ≠ 0 in k[τ]/(τ⁴) | factors iff j ≤ p^a on the product path | none |
| 1.2(iii) | (j, m, a) = (2, 3, 1), p = 3; (1, 2, 0); (1, 0, 0) | x ↦ x³ = 0 on C_(2,3); a = 0 forces jet = id and D_2 ⊄ D; (id, ∅) | exists; none; exists | none |
| 1.2(iv), (v) | any return, no bound on j | ι_R = (X_j ⊂ 𝒳)∘i_j and monomorphisms give i_j∘jet = F_a, then jet∘i_j = F_a; F_a∘F_q∘(X_(jp^q) ⊂ 𝒳) = (X_(jp^q) ⊂ 𝒳)∘F_(q+a) | hold for every m; κ clauses need m ≥ 1 | none |
| 3.1 (headline) | p = 3, q = 1, r = 2, d = 2, χ(E) = 7 | Σ_(i<3)(7 − 4i) = 9 ≤ 3·2·9·2 = 108; rank at marks 3 layers × 6 = 18 = r·p^(2q) | consistent | none |
| 4.1 (negative) route | deg Δ = 2, m = 1, p = 3, q = 1, deg A = −3; Δ = O | (3 − 1)·2 − 9 = −5 ≤ 3·(2 − 3) = −3 ≤ −3; equality when deg Δ = 0 | holds | none |
| 4.1 (positive) | s = 3, m = 2, a ≤ mp^q − 1 | sp^q − a ≥ p^q + 1 > (s − m)p^q | strict step true | none |
| 6.1(a) | ℤ/6, r = 2, n = 3; ℤ/4, r = 2, n = 4 | −1·2 + 1·3 = 1, x = 3x − 2x = y; 2 ≠ 0 with 2·2 = 0 | holds; coprimality needed | C02 |
| 6.1(b) | n = 1 | T¹ = 1, M = O | holds | none |
| 6.3 | p = 2, a = 1, q = 2 | (T⁴)^n = tl(V²)⁴ = tl(V⁸), 8 = 2^(q+a); return for (4j, 4m, 3) | 6.2 applies with the same M | none |
| 7.1 | n = 5, r = 3, v = (4, 2, 0); ceiling variant | u = (2, 1, 0) < 3, w = (2, 1, 0) < 5; 12 − 10 = 2, 6 − 5 = 1; ceiling: v = 2, n = 3, r = 2 gives u = 2 = r | holds; floor is right | none |
| 7.2 | n = 2, β = 1, w = 1; n = 0, β = 0 | curv(T)²·1 = curv tl(L_1) = 1; curv(T)⁰ = 1 | holds | none |
| 7.3 | p = 2, a = 2, n = 3, v = (2, 1) | u = (⌊8/3⌋, ⌊4/3⌋) = (2, 1) < 4; w = (2, 1) < 3; g|_D = 1 from Part IV §2.2 | holds | none |
| 8.1 | ℙ¹, L_1 = O(1), N = 3, v = 2; N = 0 | M = ⊕O(a_i) regular at a iff min a_i + a ≥ −1; M(−2) regular exactly from a + 2; 2 ≤ 3·1; β = 0: cost 0 | holds | none |
| 8.2 | p = 2, n = 3, q = 2, c = 1, d = 4; n = 0; n = 4 | 4 = 3·1 + 1; (c + 1)·4 = 8 ≥ 4 + 3 = 7; 2^q = 1 only for q = 0; 2^q mod 4 = 2, 0, 0, … | holds; vacuous cases as written | none |
| 8.3 | D given | d₁ + D + t₀ = −g₀, generated from t ≥ −g₀ + g₀ = 0, acyclic at n = 0 ≥ −g₀; 𝔽₂: Hom(O, O(1)) = {0, x, y, x + y} | statement holds; Check miscounts | R02 |
| 8.4 | p = 3, q = 1, #I = 2 | rank 2·3³ = 54 = 2·3·3²; conclusion needs g|_D = 1 in Part IV §2.3 | route sound; domain | C01 |
| 9.1 | k[τ]/(τ²), a = (1 2; 3 −1), a = (1 2; 3 1); e = 0; p = 2, e = 2 | det(1 + τa) = 1 − τ² − 6τ² = 1; = 1 + 2τ; r = 1, j = 1, X_1 = X; 4 + 8 = 12 = 3r, det(S ⊗ L) = (L³ ⊗ det A)⁴ | holds | none |
| 9.2 | c = 4, d₁ = 1 | t = −3; S^∨ ⊗ H³ regular at 4 − 3 = 1; bound 4 + 3 = 7 | holds | none |
| 10.1 | (r, g, N) = (5, 2, 2); ℙ¹, N = 1 | rank 25, deg 2·7·5 − 2·25 = 20 = N·g·r^(N−1), r·deg = 100 = 25·4; twists O(−ry − z) have degree −r − 1, plus r + g gives g − 1; rank r, deg 0 | holds | none |
| 10.2 | C = N·g ≥ 0 | r·deg V = r^N·C ≤ r^N·max(0, C) | cloud with (c, r, r^N) | none |
| 11.1 | p = 3, r₀ = 2, β = 1, N = 2, h = 2 | t = 3, A = 6·4 = 24; r = 9 > 8, 9 ≤ 3·8; 9¹ ≤ 2²⁴; 3·9·81 = 2187 ≤ 2²⁴ | scale holds | none |
| 11.2(b) | clause by clause against Part IV §12.1 | k, U.X smooth, Δ, A, n, sufficiency, z, α curve-zero, g carrying c_Δ·α along z pulled back, r, G_i of index {0, …, r − 1} and charge g^i, compressed of degree A | same statement | none |
| 12.1 | x = −3, u = 2; N = 1; x = 0 | g^(−3) carries −6v, −6·exp_ζ(πv) = 0 so 6·exp_ζ(πv) = 0 = (|x|u)·exp; 0 = 0; 0·β = 0 | holds; N ≠ 0 in k is part of a level | C04 |
| 12.2 | κ = 5, c_Δ = 2, x = −4 | b = 8, 1 ≤ 8 ≤ 10 | holds | none |
| 12.3 | n a multiple of n₀ | board of scale p^n ≥ 2 with tilt F_n; X smooth projective integral of dimension 2, D smooth projective integral of dimension 1 | matches Excl(k) of §4.5 | none |
| addition: Frobenius through a thickening | 𝔽_p[t]/(t^(p+1)), I = (t), a = 1 | t^p ≠ 0, hypothesis fails, no factorisation; with I = (t^2): (gt²)^p = 0 | hypothesis exact | none |
| addition: general position | ℙ¹ over 𝔽₂ and over 𝔽₄, O → O(1), three points 0, ∞, 1 | 𝔽₂: none; 𝔽₄: x + ωy has values ω, 1, 1 + ω, all nonzero | infinite is sufficient, some hypothesis needed | none |
| addition: generation along thickenings | 0 → A → M → B → 0, H¹(A) = 0 | H⁰(M) → H⁰(B) onto; H¹(M) between H¹(A) and H¹(B) | holds | none |
| addition: kernel bundles | ℙ¹, A = O(r), z a point | syz(A): rank r, det O(−r); syz(A/A(−z)) = ker(O → O_z) = O(−z) | holds | none |
| addition: nonspecial twists | elliptic curve, L = O, δ = 0 | deg L + δ = 0 = g − 1; A = O(P − Q), P ≠ Q, has H¹ = 0, A = O does not | some A, not every A | none |
| addition: fixed determinant | r = p = 2 | trace of the elementary matrix E_11 is 1, so the trace is onto although tr(1) = 0 | r ≥ 1 suffices | none |

### Sources: the seeded sample

All fifteen read in the worker's extraction of OAI26lib at commit 25d68c0 (file names relative to FunctionFieldBSD; line numbers of each file's own extraction).

| target | declaration opened | result |
|---|---|---|
| 0.1 | HermitianEndpoint/RegularPull.lean, regular_pull_fixed (27–40), regular_twist_pull (42–53) | fixed f and b, two polarisations, vector bundle M; the resolution has one length, `QC.dimBound Y`; (b) is stated there for quasi-coherent N, wider than the coherent N here |
| 1.1 | Frob.lean, thickFrob, thickFrob_sq (33–51), jetFrobD_sq (104–112); Retreat.lean, exists_retreat (24–30), closed_retreat, the affine instance (40–50) | matches; the source's square assumes x regular, the statement here does not need it |
| 6.1 | LatticeRepresentatives/Root.lean, tl_iso_coprime (114), neutral_root (122), neutral_frob (135) | matches; only r coprime to n is assumed (C02) |
| 6.3 | Root.lean, Matches (200–208), Return.match_line (211–227) | q universally quantified, one M for all q |
| 7.1 | LatticeRepresentatives/Compare.lean, lattice, lattice_round (42–57) | 0 < n, 0 < r, digits in Fin n and Fin r |
| 7.2 | Compare.lean, Small, curvature_pow (115–123) | equality of cochains; n ∈ ℕ |
| 7.3 | Compare.lean, rounded (190–204) | 0 < j, 0 < m, 0 < n, p coprime to n, (EB) in universe 1 |
| 8.1 | Compare.lean, Cost.Le, Cost.box (65–108) | c ≥ 0, every n, cost n·c |
| 8.3 | Compare.lean, compare_jet (244–267); Jet.lean, hit_generated, hit_copies under `[Infinite k]` (129–170) | algebraically closed in compare_jet, d₁ = −g − t − D |
| 9.1 | SteinerBundles/Theorem.lean, stabilizers (63–92) | A before e, S before j and L, ranks 2 and 3r, j ≤ r |
| 10.1 | JacobianSampling/Theorem.lean, exists_sampler (106–125) | N > −χ(O) = g − 1, C = N·g, a nonempty family of closed points |
| 11.1 | Spec.lean, Admissible, Samples, Abundant, Available (41–81); Proof.lean, scale (67–89), abundant (95–143) | A = (t + l)·max(b, N + 2), c ≥ 3; smoothness of X is a field of the class and unused in abundant |
| 11.2 | Assembly/TateSurface.lean, Endpoint.PushGood.functionBSD, Endpoint.DilateVanish.functionBSD, Endpoint.Available.functionBSD (137–148), Carrier.Compression.functionBSD (222) | the four closed terms exist |
| 12.1 | BoundedGerbeExponent/Arithmetic.lean, br_kill (43–53) | (|x|·u)·β = 0, algebraically closed k, N ≠ 0 from the level |
| 12.3 | Arithmetic.lean, exclusion_of_boundedExponent (88–102) | bounded exponent over every algebraically closed field of prime characteristic |

OAI26TCD: the printed pages 56 and 59 carry the running numbers 56 and 59, and §12 begins on p. 56 in the contents (p. 7). No author flagged a locator as unverified.

### Library declarations opened at the pins

Mathlib: `Nat.gcd_eq_gcd_ab` (Data/Int/GCD.lean), `exists_nat_pow_near` (Algebra/Order/Archimedean/Basic.lean: y^n ≤ x < y^(n+1) for 1 ≤ x, 1 < y), `Matrix.det` (LinearAlgebra/Matrix/Determinant/Basic.lean), `AlgebraicGeometry.Smooth`, `Flat`, `IsFinite`, `IsAffineHom` (AlgebraicGeometry/Morphisms). Tau Ceti: `AlgebraicGeometry.Scheme.iterateFrobenius`, `iterateFrobenius_add`, `iterateFrobenius_naturality` (AlgebraicGeometry/Frobenius/Iterate.lean), `AlgebraicGeometry.Scheme.exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius` (Frobenius/Thickening.lean), `AlgebraicGeometry.Scheme.Hom.cohomologyPushforwardIsoOfIsAffineHom` (Cohomology/PushforwardAcyclic/Affine.lean), `AlgebraicGeometry.Scheme.Hom.pushforwardTensorPullbackIso` (VectorBundle/ProjectionFormula.lean), `AlgebraicGeometry.Scheme.Hom.finrank_relativeFrobenius_of_smoothOfRelativeDimension` (Frobenius/Smooth.lean), `TauCeti.AlgebraicGeometry.LineBundleClass.IsAmple` (LineBundle/Ample.lean), `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` (Cohomology/Basic.lean), `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree` (VectorBundle/Degree.lean). All exist under the names the README gives; `Nat.div_add_mod` is in Lean's core (N02).

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity for an ample line bundle) | §1.8, at the open head of RankGapsOnThickCrosses | yes: existence, generation, tensor rule, regular resolutions with C₀; (d) gives q(b + C) when f^*L ≅ K^q | not on main |
| 0.1 | SchemeAndStackFoundations §2.6 | main | yes (`ample_serre_vanishing`) | |
| 1.1 | SchemeAndStackFoundations §0.29 | main | yes | |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | §0.34, same open head | yes: (b) for m ≥ 1, m = 0 said in 1.1 | |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius through a thickening) | planned section of this design | statement given in the contracts | written at the package stage |
| 1.1, 1.2 | TwistedBundlesAndHermitianPencilsPartIII 20.1 | board design, accepted | yes: B, τ, π proper with a split flag, jets | R01 |
| 1.2 | RankGapsOnThickCrosses §1.2 | open head | yes: panels, marked points, x a nonzerodivisor | |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIV §3.2 | board design | yes, the four laws word for word | board only |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII 20.2 | board design | yes: C, Δ with deg Δ ≥ 0, H ⊗ H_x⁻¹ ≅ π^*Δ | R01 |
| 4.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | open head | yes | |
| 4.1, 8.2, 8.4 | SchemeAndStackFoundations Layer 0 (fibres, projection formula, ranks) | §0.32, open head | yes: affine base change, projection formula for quasi-coherent coefficients, ranks | |
| 4.1 | SchemeAndStackFoundations Layer 2 (divisor sequences) | §2.28, open head | yes: layers M|_D ⊗ O(−jD) | |
| 4.1 | SchemeAndStackFoundations §§2.6, 3.2 and 3.3 | main | yes: `lineBundle_degree_bounds` (deg > 2g − 2), degrees | |
| 4.1 | SchemeAndStackFoundations Layer 3 (negative twists and kernel bundles) | planned section of this design | (a) for every N with deg N ≤ c | |
| 8.1 | AlgebraicModuliForArithmeticGeometry Layer 1 | §1.8 | yes: (a) and (c) | |
| 8.2 | RankGapsOnThickCrosses §2.3 | open head | yes: neutrality, V(A) | |
| 8.3 | SchemeAndStackFoundations Layer 2 (generation along thickenings; general position) | planned sections of this design | statements given in the contracts | |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV §§2.1, 2.2 and 2.3 | board design | §2.1, §2.2 yes; §2.3 for g|_D = 1 and n ≥ 1 prime to p only | C01 |
| 8.4 | RankGapsOnThickCrosses §§2.3 and 2.6; SchemeAndStackFoundations §0.29 | open head; main | yes | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV §§2.4, 3.1, 3.2 and 12.1 | board design | yes: §12.1 derives Comp(k) from the three named statements | |
| 12.1 | TwistedBundlesAndHermitianPencils §§3.1 and 4.3 | open head | yes: injectivity on H²(X, 𝔾_m) for noetherian integral X with regular local rings; pairs | |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV §§0.3, 0.4 and 0.7 | board design | yes: powers, π, the class 0; §0.7 on regular schemes, §0.4 its case | |
| 12.1 | RankGapsOnThickCrosses §§1.3 and 2.8 | open head | yes: boards smooth; levels with N ≠ 0 in k, badness, (L2) | |

Also resolved, by heading and statement: RankGapsOnThickCrosses Conventions (i)–(iii), §§1.4(ii), 2.2 (Checks), 3.1(i) and (vii); RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1, 15.2, 15.3; TwistedBundlesAndHermitianPencils Conventions (ii), (iii), §§4.1, 4.4, 4.5, 5.2, 5.3; TwistedBundlesAndHermitianPencilsPartII Conventions (i) ("trivial along"); Part III 24.1, 24.2, 25.1; RankTestsAndBlockApproximation §§6.2, 8.7; PlanarPricesInPositiveCharacteristic §6.4; EtaleCohomologyFoundations §F.0.4; NashBlowups §5.3; SchemeAndStackFoundations §§2.11, 2.26, 2.29, 4.6. On main the next free ids of SchemeAndStackFoundations are 0.32, 2.26, 3.9 and 4.26.

### The checks

Dependency check:

```
candidate: TwistedBundlesAndHermitianPencilsPartV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
depcheck: 79 roadmaps, 297 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Section check: 22 lines, all `UNRESOLVED: … TwistedBundlesAndHermitianPencilsPartIV §x.y: no roadmap has that name`, at README lines 380 (§§1.1, 1.2, 3.1), 456 (§3.2), 642 (§2.2), 770 (§§2.1, 2.2, 2.3), 971 (§§1.1, 2.1), 1011 (§2.4), 1050 (§§12.1, 2.4, 3.1, 3.2), 1106 (§0.3), 1107 (§§0.4, 0.7), 1146 (§§0.3, 12.1), 1180 (§12.1), 1211 (§12.1); it closes:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 2ce376f); TwistedBundlesAndHermitianPencils (#7673 at 2c3f882); RankGapsOnThickCrossesPartII (#7710 at 8de18a3); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 22 finding(s) against eb98a10cfc45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No CYCLE, HELD, NO-NEEDS or UNSECTIONED line. These 22 lines are F01 of round 1, settled as not actionable in this package; R01 is about the citations the check does not see.

### Duplication, headlines, downstream use

Duplication by object: searched the open roadmap pull requests and main for a factorisation of Frobenius through a thickening or a closed fibre, simultaneously nonspecial twists, kernel bundles of evaluation (`syz`), generation along thickenings, regularity under a fixed pull-back, deformation with fixed determinant and tracking of copies: no owner. AlgebraicModuliForArithmeticGeometry §1.9 (negative vanishing for powers of one ample bundle on Cohen–Macaulay schemes, added by RankGapsOnThickCrosses) is not the planned statement (a) for every line bundle of degree ≤ c on an integral curve. What RankGapsOnThickCrosses already adds to SchemeAndStackFoundations (F^*L ≅ L^(p^e), the cartesian squares) is cited, not planned again.

Overlap check: read RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencils, TwistedBundlesAndHermitianPencilsPartII, ArithmeticTensorProductFormulaPartIII (the two other lists are empty); panels, boards, the cochain model and levels are RankGapsOnThickCrosses's; compressed families and bounded exponent RankGapsOnThickCrossesPartII's, which leaves the passage to Brauer groups outside itself; the bound and Excl are TwistedBundlesAndHermitianPencils's, which names Part V for the exclusion statement; nothing is shared with the fifth.

Headlines (from the Summary): good pushes and vanishing (3.1, 4.1), availability (11.1), compression (11.2), exclusion from bounded exponent (12.3). There is no `Suggested.lean` at the design stage; Conventions (viii) plans to state the rounding identity of 7.1 and the scale of 11.1 and to name the others in the docstring as not statable. The package review should weigh whether those two are headlines or would be padding; no elaboration and no one-tactic probe was possible here.

Downstream use: availability (Part IV §2.4), 6 clauses: k algebraically closed, panel → RankGapsOnThickCrosses §1.2; path with smooth total space → Part III 20.1; L_i trivial along D → Part II Conventions (i); abundance, admissibility, sampling, jet templates → Part IV §§2.1–2.4; (c, A) before (j, m, n, family) → 11.1 route (scale, 9.2, 10.2, 10.3); the sampling conclusion → 8.4.

Downstream use: compression (Part IV §12.1), 5 clauses: deformation data and sufficiency → Part III 24.1, 24.2; root datum, curve-zero class → TwistedBundlesAndHermitianPencils Conventions (iii), §4.4; carried pair class → Part IV §0.3; compressed of degree A → RankGapsOnThickCrossesPartII §15.2; the three named statements → 11.1, 3.1, 4.1.

Downstream use: Excl(p) (TwistedBundlesAndHermitianPencils §4.5), 5 clauses: X, g, D for an integral surface Y → Part III 25.1; board of scale p^n with tilt F_n → RankGapsOnThickCrosses §1.4(ii) and TwistedBundlesAndHermitianPencils §4.1; bounded exponent → RankGapsOnThickCrossesPartII §15.3; the bound for (F_n, ℓ, p^n) → 12.2 with 12.1; B before t → κ·c_Δ in 12.2.

Organisation: the layers are named by their mathematics. The order 1 → 2 → 3 is forced by the needs (6.2 needs 1.2; 7.3 needs 6.3; 8.4 needs 6.3, 7.2, 8.2, 8.3; 11.1 needs 7.3, 8.4, 9.2, 10.2, 10.3); Layer 4 needs none of Layers 0–3. OAI26lib's files do not map to the layers one to one (Root.lean holds 1.2 and 6.1–6.3; Tame.lean, in the folder of Layer 2's files, holds 10.2–10.3), and OAI26TCD's 14 sections are not the layers.

Filed text: 13 sections compared; departures: none. §8(d) is carried with the range of n that Part IV's design gives sampling, with a sentence on the other n (C01); the six additions to SchemeAndStackFoundations and the move of regularity under a fixed pull-back to 0.1 are as the design's report records; §12(a)'s citation of Part I §6(c)–(d) follows that text to Part IV §§0.3–0.4, with §0.7 added for the general field.

## Not verifiable

- Elaboration: not available (this lane does not elaborate), and there is no `Suggested.lean` to elaborate.
- Part IV's design was read at one board commit, and its review there asks for changes; a later head may state §2.3 and §12.1 otherwise.
- The proofs inside OAI26lib were read as text at the declarations listed, not built; the files of SteinerBundles and JacobianSampling beyond their Theorem.lean, and Tame.lean, PushProof.lean and DilateProof.lean, were not reopened this round (round 1 read them).
- The page locators of the comparison with OAI26TCD other than pp. 56 and 59 were not reopened this round.
- Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Order: 22 citations of TwistedBundlesAndHermitianPencilsPartIV resolve only against its board design (README lines 380–1211), which is under review with changes asked. An acceptance of this design should wait for Part IV's.
- Licence: OAI26lib and OAI26TCD are in a repository under Apache-2.0 whose copyright line is not filled in (sources.toml, both entries); the design quotes neither.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c088534b71554d2c43cc2f97e2da717cd8741ab8", "job": "REV-DESIGN-TwistedBundlesAndHermitianPencilsPartV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
