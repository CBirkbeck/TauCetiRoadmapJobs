<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35186#issuecomment-7738252556 -->
Red team round 1 pass b (claude) of 3b92220

Verdict: needs_changes

**Source independence:** 37 passages compared with 14 sources, none shared; largest share KOL23, about 40 of about 200 locators; contents compared with KOL23: independent.

**Research link:** The notions are those in which Birkar–Cascini–Hacon–McKernan (2006), Bhatt et al. (2020), Hacon–Witaszek (2020), Lyu–Murayama (2022), Hu–Keel (2000), Donovan–Wemyss (2013), Kuznetsov–Shinder (2023), Hacking–Prokhorov (2008) and Kollár (2023) state their theorems; README summary and the sources read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Layer 9 uses Cartier divisors, their sheaves and their Weil divisors on reducible schemes, and no supplier defines them there

   An implementer of 9.1 cannot state "K_X + Δ is ℝ-Cartier" for an slc pair, nor the ampleness of
   K_X + Δ in 9.2 and 9.3, on the carriers the text names. In 9.1, the item "ℝ-Cartier" (line 1806)
   defines an ℝ-Cartier Mumford divisor through "the Weil divisors of Cartier divisors whose local
   equations are units at the generic points of D", the Conventions item on relative ampleness
   (line 101) uses the sheaves O_X(A_j) of Cartier divisors A_j on a demi-normal X, and the needs line
   of 9.1 (line 1823) and the supplier contract (the entry for
   `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor` and
   `TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.toWeilDivisorHom`, "(0.1, 2.4, 9.1)") give Tau
   Ceti's Cartier divisors as the carrier. At the pin that type exists only for integral schemes:
   `TauCeti/AlgebraicGeometry/CartierDivisor/Basic.lean` declares it under
   `variable (X : Scheme) [IsIntegral X]`, as sections of the constant sheaf of the function field
   modulo units, and `toWeilDivisorHom` (`WeilDivisor/Scheme/Cartier/Inverse.lean`) has
   `[IsIntegral X] [IsNoetherian X]`. AlgebraicModuliForArithmeticGeometryPartII §0.7 likewise takes X
   integral. A demi-normal scheme is in general reducible: the Checks of 9.1 are the nodal curve
   V(xy) ⊂ 𝔸² and the two planes V(xy) ⊂ 𝔸³, on which neither carrier applies. No roadmap on main
   or open defines Cartier divisors through the sheaf of total quotient rings (searched in
   SchemeAndStackFoundations, AlgebraicModuliForArithmeticGeometryPartII and StableReduction). The pin
   does have effective Cartier divisors on arbitrary schemes, as ideal sheaves
   (`TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Basic.lean`, with their invertible sheaves
   in `EffectiveCartierDivisor/Invertible.lean`), which 9.3 already uses; 9.1 does not use them and
   needs differences and Weil divisors as well.

   The smallest repair keeps 9.1 as it is and adds what it uses, as part of 9.1: for a reduced
   Noetherian scheme X, a Cartier divisor is a global section of 𝒦_X^×/O_X^×, with 𝒦_X the sheaf of
   total quotient rings; its invertible sheaf O_X(A) is the subsheaf of 𝒦_X generated locally by the
   inverse of a local equation; and when the local equations are units at the generic points of the
   conductor D, its Weil divisor is Σ ord_E(local equation)·E over the regular codimension-one points
   E. Say that for integral X this is the Tau Ceti carrier, and drop 9.1 from the contract line of
   the Tau Ceti declarations (they serve 0.1 and 2.4 only). An equivalent route through the pin:
   define a Cartier divisor on a reduced Noetherian X as a formal difference of effective Cartier
   divisors of the pinned kind, with the sheaf and the Weil divisor defined on each term. Tested on V(xy) ⊂ 𝔸²: the function
   x + y is a nonzerodivisor, a unit at both generic points, and its divisor is the origin with
   multiplicity one on each branch, which the integral carrier cannot express.

One finding (P2), four small corrections and one format note. No stated result was found false:
every Check with a computable value was recomputed and agrees with the theorems of its section.

## C01 — The base change of relative ampleness in 9.3 (ii) is cited to a section that does not state it; the pinned library does

9.3 (ii), last bullet (line 1999), says "Relative ampleness is kept by base change
(AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv))", and 9.4 (ii) rests on it. §1.7 (iv) of
that roadmap is the relative Kleiman criterion over a Noetherian base; the words "base change" do
not occur in its §1.7, whose only change-of-base statement is for a field extension K/k. A reader
who opens the citation does not find the step, and the bases of 9.3 (c) are only locally
Noetherian. The statement is in the pinned Tau Ceti, for arbitrary bases:
`TauCeti.AlgebraicGeometry.LineBundleClass.IsRelativelyAmple.of_isPullback`
(`TauCeti/AlgebraicGeometry/LineBundle/RelativelyAmple.lean`), whose notion (ample over the
preimage of every affine open of the base) is the one §1.7 (iv) uses. Cite that declaration in the
bullet, in the needs line of 9.3 and in the Tau Ceti contracts.

## C02 — The global generation used in 1.3 (ii) is cited for proper bases only; the pinned library has it in general

1.3 (ii) (line 572) is asserted for every S carrying an ample invertible sheaf A, quasi-projective
S included, and its route says that π_*O_X(mD) ⊗ A^n is generated by global sections for n large,
"for S proper over a Noetherian affine scheme this is AlgebraicModuliForArithmeticGeometry §1.2".
That section's `serreGeneration` is indeed for X proper over a Noetherian ring, so for S = 𝔸²∖{0}
(A = O_S is ample, S is neither affine nor proper) the reader is left without a source. The
pinned Tau Ceti states the step on every scheme with an ample invertible sheaf, for quasi-coherent
modules of finite type: `TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_epi_free_tensor_tensorPow_of_isAmple`
(`TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Ample.lean`). Cite it in the route and in
the needs line and contracts; the citation of §1.2 can then go or stay as the proper case.

## C03 — 4.2 uses dlt pairs, and its needs line does not reach 0.4

4.2 opens with "Let (X, Δ) be ℚ-factorial and dlt" (line 1118), but its needs line is "4.1;
AlgebraicModuliForArithmeticGeometryPartII §1.4, §1.5", and 4.1 reaches 0.4 only through 2.5,
which lists it "for the Checks only". A reader following the needs lines does not find where dlt
is defined. Add 0.4 to the needs line of 4.2.

## C04 — The description of a flip as a Proj is attributed to a definition that only asserts uniqueness

After 2.1 (iii) (line 723) the text says that the uniqueness of D-flips, "through
X⁺ = Proj_Z ⊕_m f_*O_X(⌊mD⌋) for ℚ-divisors, is a cited lemma (HK00, Definition 1.9)". HK00 1.9
(HK00 line 146) defines the D-flip and adds one sentence that it is unique if it exists, referring
to Kollár–Mori; the Proj description is not there. Cite HK00 1.9 for uniqueness alone, or give
KM98 with its locator for the Proj description.

## N01 — A sentence of 1.1 reads as if a small morphism could be divisorial

"Prove that a small f has no exceptional divisor. So when Exc(f) ≠ ∅ it is not divisorial" (line
506): the condition Exc(f) ≠ ∅ is not needed, a small morphism is never divisorial. Would read
better as "So it is not divisorial".

## The adversarial pass

Declarations of `Suggested.lean` (6 read; the elaborated types were compared with the README
statements; no Lean was run in this pass, which is read-only).

| declaration | context | instances tried, values | result |
|---|---|---|---|
| `IsQFactorial` (def, Layer 0) | `(X : Scheme) [IsIntegral X] [IsNoetherian X]`, both in the elaborated type; matches the hypotheses of `toWeilDivisorHom` at the pin | X regular: every D is in the range with m = 1, true. Quadric cone: 2L = div(x), true. Node: Cl = ℤ·[P], Pic = 0, so mP is in the range only for m = 0, which `0 < m` excludes: false, as intended. With m = 0 allowed every scheme would pass | agrees with README 0.1 |
| `IsSmall` (def, Layer 1) | `{X Y : Scheme} (f : Y ⟶ X)`, no instance needed | identity: iso locus ⊤, vacuous, true. Blow-up of a point of 𝔸²: generic point of E has coheight 1 and maps outside the iso locus: false. Small resolution of the node: points over the vertex are the generic point of ℓ (coheight 2) and its closed points (coheight 3): true. Coheight is taken in Y (source), as the README's third Check of 1.1 requires | agrees with README 1.1 |
| `nodeRing` (abbrev) | `(k : Type u) [Field k]` | real body, a quotient of `MvPolynomial (Fin 4) k` | needed by the headline |
| `planeIdealSheaf` (def) | `(k) [Field k] (j : Fin 4)` | j = 2: (x, z); j = 3: (x, w); j = 0: (x), Cartier; j = 1: (x, y), the ideal of a line. Real body through `ofIdealTop` and `ΓSpecIso` | needed by the headline |
| `smooth_and_isSmall_blowup_plane` | `hj : j = 2 ∨ j = 3` | j = 2: charts (x, u, w) with z = xu, y = uw and (z, v, y) with x = zv, w = vy, both 𝔸³, xy = zw holds in each (x·uw = xu·w; zv·y = z·vy); smooth over k in every characteristic; over w ≠ 0 the ideal is (x), over y ≠ 0 it is (z), so the iso locus is the complement of the vertex. Without `hj`: j = 0 gives the identity of the singular Z, not smooth, so the hypothesis is needed | true as typed |
| `not_isQFactorial_node` | `[IsDomain (nodeRing k)]` as an instance hypothesis, true for every field | mP Cartier would pull back to mF of degree 0 on ℓ, against F·ℓ = −1 (computed below) | true as typed |

Targets of the README (39 read). Values computed on each side:

| statement | instances tried and values | result |
|---|---|---|
| 0.1 (i)–(iv), Checks | Q: 2L = div(x); blow-up of 𝔸²: f^*div(x) = x̃ + E, f_* gives div(x); m = 0 control | no change |
| 0.2 (i)–(iv) | DVR with ω = R[3]: δ = 2, 3 at closed and generic point, ω_X = H^(−3) = R, H^(−1) = 0. (iv): Ext^n(C, ω) = 0 for n ≥ d since each H^j(C)[−j] contributes only in degrees ≤ −j ≤ d − 1; long exact sequence gives Ext^k(K_A, ω) = 0 for k ≥ 0 (d ≥ 1) and k = −1 (d ≥ 2, using Ext^(d−1)(ω, ω) = 0) | no change |
| 0.3 (i)–(v), Checks | 𝔸² blow-up: a = 1; two lines: a = 1 − 2 = −1; vertex of the node: K = g^*K + 3E₄, Z̃ = g^*Z − 2E₄, a = 1; twisted complex gives Δ_Y = −2E, a = 2; ℙ¹ with B = [0] − [∞] | no change |
| 0.4 (i)–(iv), Checks | three lines: −2; cone of degree d: −(a + 1)d = d(d − 3), a = 2 − d (d = 1: 1, smooth); (𝔸¹, [0]): no exceptional divisors, ⌊Δ⌋ ≠ 0; (iv) on one blow-up: a(E₁) = c − 1 − Σ coefficients, equal to −1 only for c components of coefficient 1 | no change |
| 0.5, 0.6 | Q: a = 0; negative definiteness with K_Y·C_j = 0 forces Σ a_iC_i = 0; ranks: xy → 2, xy − zw → 4, x² + y² + z² + t^m → 3, y² − x³ → 1 | no change |
| 1.1–1.2 | blow-down: K = f^*K + E, E ≥ 0 exceptional and contains the exceptional divisor; identity: E = 0 | no change |
| 1.3 (i)–(iii), Checks | Bl_p ℙ²: aH + b(H − E) cones; node: div(x) = P + P′ so F′ ∼ −F; Nef = ℝ_(≥0)[−F], Mov = N¹ ⊆ closure of Eff = N¹, consistent with (i) and (ii); route of (ii): C02 | C02 |
| 1.4, 1.5 | K·E = −1; genus ≥ 1: 2g − 2 ≥ 0; R(ℙ¹, K): h⁰(O(−2m)) = 0; R(ℙ¹, ½[0])^(2) = k[x₀, x₁] | no change |
| 2.1 (i)–(iii) | (iii): D⁺ ample on X⁺ and the strict transform of −D⁺ is −D, ample on X, so f is the (−D⁺)-flip | no change |
| 2.2, 2.3 | (−1, −1)-curve: −2 = K·C − 2, K·C = 0 | no change |
| 2.4 (i)–(v), Checks | O(−F) generated by x and by z with x/z = v = 1/u, degree +1 on ℓ, so F·ℓ = −1; F⁺ ∼ −F′ ample; chart of the vertex blow-up: x²(y′ − z′w′); counterexample to the flop of a non-ℚ-Gorenstein base: ω of the cone over (C₂, O(w)) is R(2) since K ∼ 2w, K_(X₁) = π₁^*(K_(C₁) − 2p) of degree 0; the section of A cuts π₂^*L⁻¹ of degree −1 on Z₂; fibres of X₂ have class group Pic(C₁)/ℤ·p, canonical class ℚ-Cartier only if n(K − 2p) ∼ 0 | no change |
| 2.5, Checks | tangent line and conic: a(E₁) = 1 − 3/2 = −1/2, a(E₂) = 1 − (1 + ½ + ½) = −1; −(K + Δ) = 3H − H − H = H | no change |
| 3.1–3.4 | (ℙ², three lines) blown up: K_Y + Δ_Y = f^*(K + Δ), coefficient of E equal to 1; 3.2: (1 − 2 + 1)E = 0, (K_Y + E)·E = −2; 3.3: Δ_Ỹ = −E; 3.4: Proj of k is empty | no change |
| 4.1, 4.2 | K + tA = (3t − 2)H + (t − 1)(H − E): nef iff t ≥ 1; K + A = H, zero on E only; on ℙ², (4t − 3)H, λ₁ = 3/4; third datum at i = 0: K + λ₀A₁ = H nef; A = 2H − E: (t − 2)H + (t − 1)(H − E), nef iff t ≥ 2, K + A = −H | no change |
| 5.1 (i)–(iii), Checks | Q over ℝ: u² ↦ 1·χ(2L) = ±x; v′² = y/x ↦ −y, u′v′ ↦ −z, xy = z²; w² = −u′² has no solution in ℝ[u′, v′]; extension of characters uses that k^× is divisible, which fails for ℝ^× | no change |
| 5.2, 5.3 | node: Pic(X) = ℤ, Mov = Nef(X/Z) ∪ g^*Nef(X⁺/Z); Bl_p ℙ²: ⟨H, H − E⟩ ∪ ⟨H, E⟩ = ⟨E, H − E⟩ | no change |
| 6.1–6.4 | x = as, y = bt, z = at, w = bs: xy = zw, [x : z] = [s : t]; invariants z₁z₃·z₂z₄ = z₂z₃·z₁z₄; (x, z)·(x, w)/x = (x, w, z, zw/x = y) = m, A_con = k; E = R ⊕ I ⊕ I^∨ ⊕ R | no change |
| 7.1, 7.2 | 64, 54, 24, 32, 4; 32 ≠ 27·n; (2, 2, 2)³ = 48 ≠ 27·n, d = 6; X₂,₃: 6 = 2g − 2, g = 4 | no change |
| 7.3, 7.4 | p(O(a), m) = a + m + 1; O ⊕ ω: slope −(2g − 2)/2 < 0; ω_X = O(2 + 3 − 6) | no change |
| 8.1, 8.2 | char 2: partials (y, x, 0); 1/4(1, 1): d = 1, n = 2, a = 1; residue form scaled by (−1)³; 1/3(1, 2) from d = 3, n = 1; gcd(dna − 1, dn²) = 1 | no change |
| 9.1–9.4 | xy = ((x + y)/2)² − ((x − y)/2)²; y² = x^p − t: regular at y = 0, genus (p − 1)/2, deg K = p − 3 > 0; R[x, y]/(xy − t): maximal ideals of heights 2 and 1; D = V(x − y): k[x] over k[t], t = x², fibre k[x]/(x²); (x², xy) = (x) ∩ (x², y); −2 + 8/3 = 2/3; Cartier divisors on reducible X: R01; base change of ampleness: C01 | R01, C01 |

## Supplier citations

Dependency check (the command of the brief): `depcheck: 32 roadmaps, 128 edges, 0 problem(s)`; no
UPWARD or CYCLE line. All cited roadmaps are on main except AlgebraicFoliations, an open new
roadmap that precedes this one in the merge order. None of the roadmaps that may not be cited is
cited. The package makes no supplier addition and declares no gap.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometryPartII §0.7 | yes | yes | section read |
| 0.1 | SchemeAndStackFoundations §0.6 | yes | yes | heading and the keywords of the use located |
| 0.1 | SchemeAndStackFoundations §3.4 | yes | yes | Check: Pic = 0 and Cl = ℤ/2 for the quadric cone; heading and the keywords of the use located |
| 0.1 | SchemeAndStackFoundations §4.11 | yes | yes | heading and the keywords of the use located |
| 0.2 | SchemeAndStackFoundations §0.6 | yes | yes | heading and the keywords of the use located |
| 0.2 | SchemeAndStackFoundations §2.5 | yes | yes | heading and the keywords of the use located |
| 0.2 | SchemeAndStackFoundations §2.7 | yes | yes | heading and the keywords of the use located |
| 0.2 | SchemeAndStackFoundations §2.19 | yes | yes | heading and the keywords of the use located |
| 0.2 | SchemeAndStackFoundations §2.20 | yes | yes | heading and the keywords of the use located |
| 0.2 | SchemeAndStackFoundations §2.21 | yes | yes | section read |
| 0.2 | DeformationAndDerivedPatchingAlgebra §3.9 | yes | yes | section read |
| 0.2 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes | yes | normalised local duality and the dimension function, both in K0.7; section read |
| 0.3 | SchemeAndStackFoundations §2.19 | yes | yes | heading and the keywords of the use located |
| 0.3 | SchemeAndStackFoundations §2.21 | yes | yes | section read |
| 0.3 | SchemeAndStackFoundations §4.11 | yes | yes | heading and the keywords of the use located |
| 0.3 | LogCalabiYauPairs §2.2 | yes | yes | section read; used by the Checks only |
| 0.3 | MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes | yes | section read; used by the Checks only |
| 0.4 | SchemeAndStackFoundations §4.17 | yes | yes | heading and the keywords of the use located |
| 0.4 | LogCalabiYauPairs §2.3 | yes | yes | section read |
| 0.4 | MultiplierIdealsOfPairsAndPointSeparation §9.10a | yes | yes | section read; used by the Checks only |
| 0.5 | McKaySkewGroup §7.3 | yes | yes | section read; used by the Checks only |
| 0.5 | AlgebraicModuliForArithmeticGeometryPartII §4.5 | yes | yes | needs a regular surface proper over a field; the Check supplies the compactification; section read; used by the Checks only |
| 1.1 | SchemeAndStackFoundations §4.11 | yes | yes | heading and the keywords of the use located |
| 1.3 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes | yes | section read |
| 1.3 | AlgebraicModuliForArithmeticGeometryPartII §1.5 | yes | yes | section read |
| 1.3 | AlgebraicModuliForArithmeticGeometryPartII §1.6 | yes | yes | section read |
| 1.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | section read |
| 1.3 | AlgebraicModuliForArithmeticGeometryPartII §3.3 | yes | yes | section read |
| 1.3 | AlgebraicModuliForArithmeticGeometry §1.2 | yes | partly | states Serre generation for X proper over a Noetherian ring; (ii) uses it on every S with an ample sheaf, where a pinned Tau Ceti declaration gives it (C02); section read |
| 1.4 | AlgebraicModuliForArithmeticGeometryPartII §1.3 | yes | yes | section read |
| 1.4 | AlgebraicModuliForArithmeticGeometryPartII §1.4 | yes | yes | section read |
| 1.4 | AlgebraicModuliForArithmeticGeometryPartII §1.5 | yes | yes | section read |
| 1.4 | AlgebraicModuliForArithmeticGeometryPartII §3.1 | yes | yes | section read |
| 1.4 | AlgebraicModuliForArithmeticGeometryPartII §3.2 | yes | yes | rigidity over a Noetherian base, as used; section read |
| 1.5 | AlgebraicModuliForArithmeticGeometryPartII §3.3 | yes | yes | section read |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §1.3 | yes | yes | section read |
| 2.1 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | section read |
| 2.1 | AlgebraicFoliations §7.5 | yes | yes | open roadmap, earlier in the merge order; defines the canonical divisor of a foliation on a normal integral scheme of finite type over k; section read |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.3 | yes | yes | section read |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | section read |
| 2.2 | AlgebraicModuliForArithmeticGeometryPartII §3.1 | yes | yes | section read |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §0.7 | yes | yes | section read |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §1.5 | yes | yes | section read |
| 2.3 | AlgebraicModuliForArithmeticGeometryPartII §3.1 | yes | yes | section read |
| 2.4 | SchemeAndStackFoundations §0.3 | yes | yes | heading and the keywords of the use located |
| 2.4 | AlgebraicVectorBundles §4.1 | yes | yes | Check only; linear schemes Spec Sym; heading and the keywords of the use located |
| 2.5 | AlgebraicModuliForArithmeticGeometryPartII §1.3 | yes | yes | section read |
| 2.5 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | section read |
| 2.5 | AlgebraicModuliForArithmeticGeometryPartII §3.1 | yes | yes | section read |
| 3.1 | AlgebraicModuliForArithmeticGeometryPartII §1.5 | yes | yes | section read |
| 3.1 | AlgebraicModuliForArithmeticGeometryPartII §3.3 | yes | yes | section read |
| 3.2 | AlgebraicModuliForArithmeticGeometryPartII §1.5 | yes | yes | section read |
| 3.4 | SchemeAndStackFoundations §0.3 | yes | yes | relative Proj and its Veronese isomorphism; heading and the keywords of the use located |
| 3.4 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | section read |
| 3.4 | AlgebraicModuliForArithmeticGeometryPartII §3.3 | yes | yes | section read |
| 3.4 | CanonicalModelsAndGonality §3.3 | yes | yes | heading and the keywords of the use located; used by the Checks only |
| 4.2 | AlgebraicModuliForArithmeticGeometryPartII §1.4 | yes | yes | section read |
| 4.2 | AlgebraicModuliForArithmeticGeometryPartII §1.5 | yes | yes | section read |
| 5.1 | SchemeAndStackFoundations §3.4 | yes | yes | heading and the keywords of the use located |
| 5.1 | AnalyticToricGeometryPartII §0.6 | yes | yes | section read |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §1.1 | yes | yes | section read |
| 5.2 | AlgebraicModuliForArithmeticGeometryPartII §3.3 | yes | yes | section read |
| 5.2 | SchemeAndStackFoundations §4.7 | yes | yes | heading and the keywords of the use located |
| 5.2 | SchemeAndStackFoundations §4.8 | yes | yes | heading and the keywords of the use located |
| 5.2 | SchemeAndStackFoundations §4.10 | yes | yes | heading and the keywords of the use located |
| 5.3 | SchemeAndStackFoundations §0.6 | yes | yes | heading and the keywords of the use located |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | section read |
| 6.2 | AlgebraicVectorBundles §4.1 | yes | yes | heading and the keywords of the use located |
| 6.2 | AlgebraicVectorBundles §4.2 | yes | yes | heading and the keywords of the use located |
| 6.2 | HamiltonianReduction §R1.3 | yes | yes | heading and the keywords of the use located |
| 6.2 | HamiltonianReduction §R3.0a | yes | yes | heading and the keywords of the use located |
| 6.3 | McKaySkewGroup §7.3 | yes | yes | section read; used by the Checks only |
| 7.1 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | section read |
| 7.1 | SchemeAndStackFoundations §5.3 | yes | yes | heading and the keywords of the use located |
| 7.2 | SchemeAndStackFoundations §1.18 | yes | yes | heading and the keywords of the use located |
| 7.2 | SchemeAndStackFoundations §3.4 | yes | yes | heading and the keywords of the use located |
| 7.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | section read |
| 7.3 | SchemeAndStackFoundations §0.6 | yes | yes | heading and the keywords of the use located |
| 7.3 | SchemeAndStackFoundations §2.6 | yes | yes | heading and the keywords of the use located |
| 7.3 | SchemeAndStackFoundations §5.1 | yes | yes | heading and the keywords of the use located |
| 7.3 | SchemeAndStackFoundations §5.2 | yes | yes | heading and the keywords of the use located |
| 7.3 | SchemeAndStackFoundations §5.3 | yes | yes | heading and the keywords of the use located |
| 7.4 | SchemeAndStackFoundations §2.6 | yes | yes | heading and the keywords of the use located |
| 7.4 | AlgebraicModuliForArithmeticGeometry §1.3 | yes | yes | heading and the keywords of the use located; used by the Checks only |
| 8.1 | SchemeAndStackFoundations §0.6 | yes | yes | heading and the keywords of the use located |
| 8.1 | SchemeAndStackFoundations §0.17 | yes | yes | heading and the keywords of the use located |
| 8.1 | SchemeAndStackFoundations §2.6 | yes | yes | heading and the keywords of the use located |
| 8.1 | SchemeAndStackFoundations §2.19 | yes | yes | heading and the keywords of the use located |
| 8.1 | SchemeAndStackFoundations §2.20 | yes | yes | heading and the keywords of the use located |
| 9.1 | SchemeAndStackFoundations §0.17 | yes | yes | heading and the keywords of the use located |
| 9.1 | SchemeAndStackFoundations §0.20 | yes | yes | heading and the keywords of the use located |
| 9.1 | SchemeAndStackFoundations §0.21 | yes | yes | heading and the keywords of the use located |
| 9.1 | SchemeAndStackFoundations §2.19 | yes | yes | heading and the keywords of the use located |
| 9.1 | SchemeAndStackFoundations §2.21 | yes | yes | section read |
| 9.1 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes | yes | section read |
| 9.2 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | section read |
| 9.2 | SchemeAndStackFoundations §4.15 | yes | yes | heading and the keywords of the use located; used by the Checks only |
| 9.3 | SchemeAndStackFoundations §0.17 | yes | yes | heading and the keywords of the use located |
| 9.3 | SchemeAndStackFoundations §0.21 | yes | yes | heading and the keywords of the use located |
| 9.3 | SchemeAndStackFoundations §2.19 | yes | yes | heading and the keywords of the use located |
| 9.3 | SchemeAndStackFoundations §2.20 | yes | yes | heading and the keywords of the use located |
| 9.3 | SchemeAndStackFoundations §2.21 | yes | yes | section read |
| 9.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | partly | ampleness and the relative criterion, yes; stability of relative ampleness under base change, used in (ii), is not stated there but is a pinned Tau Ceti declaration (C01); section read |
| 9.3 | SchemeAndStackFoundations §2.6 | yes | yes | heading and the keywords of the use located; used by the Checks only |
| 9.3 | SchemeAndStackFoundations §4.15 | yes | yes | heading and the keywords of the use located; used by the Checks only |
| 9.4 | SchemeAndStackFoundations §1.18 | yes | yes | heading and the keywords of the use located |
| 9.4 | SchemeAndStackFoundations §5.3 | yes | yes | heading and the keywords of the use located |
| 9.4 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes | yes | section read |
| 9.4 | SchemeAndStackFoundations §4.15 | yes | yes | heading and the keywords of the use located; used by the Checks only |

## Headline theorems, padding, ownership

The README names four headlines. The Atiyah flop is stated as far as the pins allow: smoothness
and smallness of the two blow-ups (`smooth_and_isSmall_blowup_plane`) and the failure of
ℚ-factoriality of the node (`not_isQFactorial_node`); crepancy, the degree F·ℓ = −1 and the flop
relation are named in the module docstring with the carrier each lacks (canonical divisor of a
singular scheme, relative ampleness of ℝ-Cartier strict transforms). Log pullbacks, the run with
scaling and Cox sheaves are named there as not statable, each with its missing carrier (dualizing
complexes and upper shriek; extremal contractions of pairs and runs; class-group-graded sheaves of
algebras). I found no statable headline that is absent and no stand-in. The four definitions are
the ones the two theorems need, with real bodies; nothing in the file follows by one tactic or
restates a definition, so nothing is padding. No `set_option`, no `lemma`, no sorry'd data.

Ownership was searched by object in the roadmaps on main, in the 34 open roadmaps whose heads were
available, and in the board's package folders: ℚ-factoriality, small morphisms, flips and flops,
Mori fibre spaces, log minimal models, dlt modifications, Cox rings and sheaves, Mori dream
spaces, contraction algebras, compound Du Val points, Fano index, Mukai bundles, Gieseker and
slope stability of sheaves, T-singularities, demi-normal schemes and slc pairs. None has another
owner. The nearest are the narrower discrepancies of LogCalabiYauPairs §§2.2–2.3,
MultiplierIdealsOfPairsAndPointSeparation §9.10a and JetSchemesAndArcSpaces §7.4, which the
README names as such; the foliated discrepancies of AlgebraicFoliations Layer 11 (a different
object); and HilbertModularVarietiesAndShimuraCurves R18.2.11, which uses the word ℚ-factorial in
a theorem without owning the notion. No declaration of `Suggested.lean` shares a fully qualified
name with another roadmap's.

## Copyright, licences and scope

Wording: 37 passages of the README (definitions, remarks, proof routes, the two theorem
docstrings) were set beside 14 sources at their locators: BMP23 Definitions 2.24, 2.27, 2.28 and
2.31 (BMP23 lines 846–953); BCHM Lemma 3.6.3 and Definitions 3.6.6, 3.10.1, 3.10.4, 3.10.6 (BCHM
lines 1307–1885); KOL23 1.41, 2.1, 6.19–6.20, 10.40, 11.9 (KOL23 lines 1361, 3185, 11473, 18630,
20231); HK00 1.8–1.10 (HK00 lines 135–152); BIR12 2.1–2.2; HP10 2.1, 2.2, 2.6, 2.7; LM22 11.5–11.6;
ADHL 4.1.1, 4.2.1, 4.2.2; BGLM24 2.7, 2.9, 2.10; AAB25 3.35; DW16 2.9, 2.12; VDB04 (3.10); KS25
§1.1; Stacks 0AWF. What is shared is what the mathematics forces: lists of defining inequalities,
formulas, standard names. The closest is 1.4 (i) beside LM22 Definition 11.6, the same three facts
in different sentences; no run of more than six consecutive words is shared.

Arrangement: KOL23 has the largest share, about 40 of about 200 source mentions, all but five of
them in Layer 9. Its chapters (1 introduction, 2 one-parameter families, 3 families of stable
varieties, 4 stable pairs over reduced bases, 5 numerical flatness, 6 moduli with flat divisorial
part, 7 Cayley flatness, 8 moduli of stable pairs, 9 hulls and husks, 10 ancillary results, 11
minimal models and singularities) do not map onto the layers: Layer 9 takes its four sections from
Chapters 11, 2 (with 1.41), 2–4 and 6 together, and 6, in the order the definitions force (slc
before stable pairs before families before the pseudo-functor); Layers 0–8 rest on other sources.

Reuse: no table, figure, list of examples or numerical data is taken over. The lists of degrees
and genera of KS25 are cited and expressly not stated.

Source independence: 37 passages compared with 14 sources, none shared; largest share KOL23, about 40 of about 200 locators; contents compared with KOL23: independent.

Research link: The notions are those in which Birkar–Cascini–Hacon–McKernan (2006), Bhatt et al. (2020), Hacon–Witaszek (2020), Lyu–Murayama (2022), Hu–Keel (2000), Donovan–Wemyss (2013), Kuznetsov–Shinder (2023), Hacking–Prokhorov (2008) and Kollár (2023) state their theorems; README summary and the sources read.

## Verified sound

- Declarations read: 6 of 6, each against its elaborated type and its README statement; 0 lost a
  binder; the README names all six and declares no other name of its own.
- Targets read: 39 of 39 (0.1–9.4), every line of the README.
- Checks: 149 Check bullets read; every one with a computable value recomputed (the table above
  records the values); none false, none vacuous. Negative controls are present where a wrong
  variant is plausible (m = 0 in ℚ-factoriality, smallness measured on the target, the twisted
  dualizing complex, the missing pushforward condition, properness as a local condition).
- Locators verified in the texts: 63 (KOL23 7, BMP23 8, BCHM 12, HW23 2, HK00 3, BIR12 2, HP10 4,
  KS25 1, DW16 4, BW25 1, ADHL 3, BGLM24 3, LM22 2, AAB25 3, VDB04 3, Stacks 4, CS25 1), printed
  pages included where given (AAB25 p. 35 is the printed page of the 51st page of the file). None
  wrong; C04 is the one citation that does not support its sentence.
- The two corrections the README makes to KOL23 (Definition 10.40 and Definition 2.1) and its
  remark on BMP23 after Definition 2.28 were checked against the texts and hold.
- Library names: all 56 backticked names resolve at the pins, with the hypotheses the README
  gives (iso locus and codimension lemmas: reduced source, normal integral locally Noetherian
  target; Cartier-to-Weil map: integral Noetherian; injectivity: normal; surjectivity: factorial
  local rings), except the use of the integral-only Cartier carrier in 9.1 (R01).
- Sibling citations checked: the 109 rows above, all sections found; "section read" there means
  that the section's statement was read (in full for AlgebraicModuliForArithmeticGeometryPartII
  §§0.7, 1.5–1.7 and SchemeAndStackFoundations §2.21), the others were checked by heading and by
  the keywords of the use; two cite a section for a statement it does not
  make (C01, C02).
- Policy: no pull-request numbers, process narrative, machine paths, gaps or "must provide" lines;
  the change touches only the package folder; `additions.json` is empty and no supplier addition
  is made; no layer is named after a source's chapter.

## Not verifiable

- KM98 (Chapters 3, 5, 6; Lemma 2.45), REI83 §0 and HL10 §1.2: recorded as uncertified, no text.
- KS25 Definitions 1.1–1.3, Conventions (p. 9) and Lemma 2.12; KOL23 2.18, 2.44, 3.1, 3.40, 4.20,
  4.24, 4.29, 4.78, 6.10, 6.11, 6.25–6.27, 11.10–11.11; BIR12 Definition 2.4; BCHM Remark 3.10.9
  (located, not read); OHT22 Definitions 2.1 (7) and 3.1; KOL97; HAS03; BW25 §1.5; Stacks Lemma
  48.22.3: not opened at the locator in this pass (time), so no remark rests on them.
- Whether `Suggested.lean` elaborates was not rerun here (the pass is read-only); the elaborated
  types supplied with the job were used.
- The claim of 6.4 that N_R for the Atiyah flop is the ideal of a plane (DW16, Example 3.10 with
  n = 1) was checked against the example's statement for the pagoda, not derived.
- Ownership against open pull requests other than the 34 whose files were available was not
  checked.

## Source issues

- **Misprint** in KOL23 at Definition 10.40, p. 371: the source says a point of a hypersurface X in a smooth Y is an ordinary double point when the rank of the quadratic part equals the dimension of X; it should be the dimension of Y, one more, as the node xy = 0 shows; affects a stated result.
- **Misprint** in KOL23 at Definition 2.1, item (2.1.1), p. 68: the source says a locally stable pair has a proper underlying scheme, and lists properness again as an extra condition for stable pairs; it should ask finite type only in the first place; affects a stated result.
- **Error** in BMP23 at the paragraph after Definition 2.28, p. 21: the source says the round-down of the boundary vanishes automatically for terminal pairs; it should assume dimension at least two, since a curve with a reduced point is terminal; affects nothing.

## For the human reviewers

- Scope: the roadmap states definitions, elementary facts and worked examples and, by its own summary, none of the theorems of the papers it serves; its headlines are computations (README lines 13–15, 21–43).
- Licence: KOL23 is read from an author-page draft of 30 August 2021 and cited in that draft's numbering; the published book (2023) may number differently (README Conventions, References; `sources.toml` entry KOL23).
- Licence: CS25 is recorded with licence class operator-local in `sources.toml`; it is cited once, for Theorem 1.1.
- Not tested: KM98, REI83 and HL10 are uncertified and cited by chapter or section only; the classical definitions attributed to them were not compared with their text.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3b92220b45a99ef51adac79f2ea09017d214a9e9", "job": "RT-MinimalModelProgramDictionary~1b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x26"} -->
