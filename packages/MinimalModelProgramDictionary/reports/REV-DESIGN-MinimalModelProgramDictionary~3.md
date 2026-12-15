<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35004#issuecomment-7734380492 -->
Review (claude) of cde303d

Verdict: accepted

**Source independence:** 37 passages compared with 13 sources, none shared beyond lists of conditions that the definitions force; largest share KOL23, 36 of 191 locators; contents compared with KOL23: independent (its chapters 1, 2, 3, 4, 6, 10 and 11 feed 0.5, 0.6, 1.5, 3.4, 6.1, 8.1 and Layer 9, in an order of the roadmap's own; the order 9.2 → 9.3 → 9.4 is forced by the needs lines of 9.3 and 9.4).

**Research link:** the definitions are those in which BCHM (2006), Birkar (2011), Hacon–Witaszek (2020) and Bhatt et al. (2020) state the relative program, Hu–Keel (2000) Mori dream spaces, Donovan–Wemyss (2013) contraction algebras, Kuznetsov–Shinder (2023) Fano degenerations and Kollár (2023) KSB moduli; rests on those sources, read here.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: both findings of the second round (the D-flop sentence of 2.4 and the slc pairs over discrete valuation rings of 9.1 and 9.3) are repaired, and the repaired passages survive recomputation, including the new genus-2 negative control and the new Check over `k[t]_(t)`. No statement of the design was found false. There are two small corrections (the Mori fibre space structure of 2.5 is stated for dlt pairs while 4.1 uses it for arbitrary pairs and its cited source has lc pairs; the comparison of 9.2 with KOL23 1.41 holds in one direction only) and one format note, none blocking.

Source independence: 37 passages compared with 13 sources, none shared beyond lists of conditions that the definitions force; largest share KOL23, 36 of 191 locators; contents compared with KOL23: independent (its chapters 1, 2, 3, 4, 6, 10 and 11 feed 0.5, 0.6, 1.5, 3.4, 6.1, 8.1 and Layer 9, in an order of the roadmap's own; the order 9.2 → 9.3 → 9.4 is forced by the needs lines of 9.3 and 9.4).

Research link: the definitions are those in which BCHM (2006), Birkar (2011), Hacon–Witaszek (2020) and Bhatt et al. (2020) state the relative program, Hu–Keel (2000) Mori dream spaces, Donovan–Wemyss (2013) contraction algebras, Kuznetsov–Shinder (2023) Fano degenerations and Kollár (2023) KSB moduli; rests on those sources, read here.

## C01 — The Mori fibre space structure of 2.5 is defined only for ℚ-factorial dlt pairs, while 4.1 uses it for every pair and the cited definition has log canonical pairs

A reader who runs 4.1 on a pair that is lc and not dlt finds that the run cannot end at a fibration. 2.5 (line 821) opens "For a pair (Y, Δ_Y) that is ℚ-factorial and dlt" and cites BCHM, Definition 3.10.6, which is stated for a log canonical pair with X ℚ-factorial (BCHM line 1878). 4.1 (line 1037) takes any pair with X ℚ-factorial and K_X + Δ ℝ-Cartier, and lets a run terminate when "the contraction of some … negative extremal ray is a Mori fibre space structure (2.5)".

The instance: on ℙ²_k let L be a line tangent to a smooth conic C and Δ = L + ½C. Two blow-ups at the point of tangency give discrepancies −1/2 and 1 − (1 + ½ + ½) = −1, after which the support is snc with coefficients 1, ½, ½, 1; so the pair is lc, and it is not dlt because the divisor with a = −1 has its centre where L ∪ C is not snc. K + Δ has degree −3 + 1 + 1 = −1, so it is not nef, the only extremal ray is contracted by ℙ² → Spec k, and no step exists. Under 2.5 as written that contraction is not a Mori fibre space structure, so this pair has no terminating run, whereas it is a Mori fibre space in the sense of BCHM 3.10.6 (ρ = 1, −(K + Δ) ample, ℙ² ℚ-factorial).

The smallest change, offered: let 2.5 define the structure for a ℚ-factorial pair with K_Y + Δ_Y ℝ-Cartier (recording that BCHM states it for lc pairs), and add "(Y, Δ_Y) is ℚ-factorial and dlt" to senses (e) and (f) of 3.1, where BMP23 Definition 2.37 (a) and BIR12 Definition 2.2 ask for it. On the instance the zero-step run then terminates, and (e), (f) and 4.2 (which assumes dlt) are unchanged.

## C02 — The sentence of 9.2 comparing stable pairs with Δ = 0 to the stable varieties of KOL23 1.41 holds in one direction only

9.2 (line 1806) asks to prove that "the stable pairs with Δ = 0 are KOL23 1.41's stable varieties", and its route (ℚ-Cartier from ℝ-Cartier, projective from proper with an ample sheaf) proves that such a pair is a stable variety. Read as an identification it fails: KOL23 1.41 asks Y to be reduced and proper (KOL23 line 1361), while 9.2, following KOL23 2.1.1, asks pure dimension and geometric reducedness. The disjoint union of a smooth curve of genus 2 and a smooth surface with ample canonical class satisfies 1.41 and is not pure dimensional. Say "is a stable variety in the sense of KOL23 1.41, which asks neither pure dimension nor geometric reducedness".

## N01 — The supplier contracts do not list the sections the last repairs made into users

Under "From TauCetiRoadmap.SchemeAndStackFoundations", §0.21 is listed for the Conventions only and §2.21 for 0.2 only, although 9.1 and 9.3 now need both; §0.6 lacks 5.3; under AlgebraicModuliForArithmeticGeometryPartII, §1.7 lacks 5.3; DeformationAndDerivedPatchingAlgebraPartII §K0.7 is listed for 0.2 and not for 9.1. The needs lines themselves are complete.

## Questions for the author

- 2.3, 2.4 and 3.1 (d) still cite KM98 by chapter. KM98 could not be opened; 2.4 no longer depends on it (the repaired sentence carries its proof). Does KM98 Chapter 3 state the terminal minimal model of 3.1 (d) without ℚ-factoriality, as (d) says?
- 9.1 declares that a codimension-one point whose local ring contains no field is never a node. For the families of 9.3 this costs nothing (the codimension-one points of mixed characteristic are generic points of reduced fibres, where the total space is regular). Is the two-dimensional regular-quotient form of a node in mixed characteristic meant to stay outside the roadmap?

## Repairs of the second round

Each repaired passage was read at the head reviewed and recomputed.

| remark | state | repaired passage |
|---|---|---|
| F01 D-flop again a flopping contraction | repaired | 2.4: "Prove that when K_Y is ℚ-Cartier (for instance when Y is Gorenstein, as Z below is), a D-flop f⁺ : X⁺ → Y is again a flopping contraction", with the proof through f^*K_Y and the Check "The hypothesis on K_Y is needed" |
| F02 slc over discrete valuation rings | repaired | 9.1: "Let X be a reduced Noetherian excellent scheme … on which 2 is invertible, with a dualizing complex"; 9.3 (a): "A scheme X of finite type over C gets the dualizing complex ω•_X normalised relative to O_C"; 9.3 (b): "for every excellent discrete valuation ring R" |
| C01 invariants of 6.2 | repaired | (iv): "x = z₁z₃, y = z₂z₄, z = z₂z₃ and w = z₁z₄ … [z₁ : z₂] = [x : z]" |
| C02 characteristic 2 in 8.1 | repaired | "For char k ≠ 2 it is a ℚ-Gorenstein smoothing … In characteristic 2 the partial derivatives are (y, x, 0)" |
| C03 forward use in 2.5 | repaired | the two predicates are 3.1 (e) and (f); 3.1 needs 2.5; Layer 2 has no forward use |
| C04 pullback on classes | repaired | 5.2 (a): "the cone is formed from divisors, with no map from N¹(X_i) to N¹(X)"; 5.3 closing remark on the negativity lemma |
| C05 statements by unfolding | repaired | 3.1 and 4.2 (i) say they are sanity checks |
| C06 properness of locally stable pairs | repaired | 9.2: "X of finite type …"; properness is in the stable pairs; new Check |
| N01, N02 | repaired | "a unit a of κ(x)[[y₁, y₂]]"; the ample model of 3.4 gives the property of E first |

The pattern of F01 (a property of X asserted of X⁺ without a hypothesis on the base) was searched for in 2.1 (iii), 3.1, 4.1 and 6.3: no further instance. The pattern of F02 (a notion applied outside the setting that defines it) gives C01.

## Adversarial table

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.4, D-flop under K_Y ℚ-Cartier | Atiyah flop; proof step by step | K_Z = 0; rK_X and f^*(rK_Y) agree off Exc(f) of codimension ≥ 2 on normal X, so are equal; same for X⁺; degree 0 on contracted curves; O_Y = f⁺_*O since Y is normal | holds | none |
| 2.4, negative control | genus-2 C₁, C₂; A = O(p), L = O(w) | ring of the cone over (C₂, w): generators of degrees 1, 2, 5 and one relation of degree 10, so ω is the ring shifted by 10 − 8 = 2, free on a generator of degree −2; ω_(X₁/C₁) = π₁^*A⁻², K_(X₁) = π₁^*(K − 2p) of degree 0 on Z₁; s ∈ H⁰(A) is a section of π₂^*L⁻¹ on X₂ with zero divisor the strict transform, so D⁺ has degree +1; Cl of the cone over (C₁, p) is Pic/ℤp, nK ∼ mp forces m = 2n; p ↦ K − 2p is non-constant into the Jacobian, torsion is countable | X₁ flopping, X₂ the D-flop, K_(X₂) not ℚ-Cartier | none |
| 9.1, d_j − δ(x) = dim O_(X,x) | X reduced with two components through x | each component Z through x has dim O_(Z,x) = d_j − δ(x) (δ drops by one), so all are equal and equal dim O_(X,x); H^(−dim)(ω•_x[−δ(x)]) = H^(−d_j)(ω•)_x | holds | none |
| 9.1, main case | X of finite type over k, pure of dimension n | δ(x) = trdeg κ(x) (Stacks 48.21.2), n at generic points, so ω_X = H^(−n) | holds | none |
| 9.3 (a), hypotheses of 9.1 | X flat over C, reduced pure-dimensional fibres | O_X ⊂ O of the generic fibres, so reduced; generic points lie over generic points; δ = 0 + fibre dimension, one value on a connected X | holds | none |
| 9.3, Check over R = k[t]_(t) | Spec R[x, y]/(xy − t) | k[x, y] with g(xy), g(0) ≠ 0, inverted; (x, y) of height 2, residue field k; kernel of x ↦ t⁻¹, y ↦ t² is (x²y − 1), height 1, image k(t); x, y a regular system of parameters at (x, y), X₀ = V(x) + V(y) | maximal ideals of heights 2 and 1; (X, X₀) lc by 0.4 (iv) | none |
| 9.3 (b), excellent test rings | R of mixed characteristic over S with 2 invertible | fraction field of characteristic 0, so excellent; residue characteristic ≠ 2 | only equal characteristic p > 2 is restricted | none |
| 9.2, properness Check | V(xy − c), char ≠ 2 | c = 0: one node; c ≠ 0: ≅ G_m, smooth, not proper | locally stable, not stable | none |
| 9.2, stable varieties | genus-2 curve ⊔ surface with K ample | reduced, proper, slc, K ample: satisfies KOL23 1.41; not pure dimensional | one direction only | C02 |
| 6.2 (iv)–(v) | weights (1, 1, −1, −1) | all four monomials of weight 0; xy = z₁z₂z₃z₄ = zw; [x : z] = [z₁ : z₂], [x : w] = [z₃ : z₄]; vertex fibre {z₃ = z₄ = 0, |z₁|² + |z₂|² = τ}/S¹ | agrees with (i) | none |
| 8.1, first Check | xy − z² − c, char 2 and char ≠ 2 | char 2: partials (y, x, 0), singular at (0, 0, √c); char ≠ 2: (y, x, −2z) vanish only at the origin, not on the fibre for c ≠ 0 | holds as restricted | none |
| 5.3 (iii) | Atiyah flop, A′ ample on X⁺ | sections of O_X(m g^*A′) and O_(X⁺)(mA′) agree off codimension 2; D′ + εA′ ample for nef D′; [g^*(D′ + εA′)] = [g^*D′] + ε[g^*A′] | g^*Nef ⊆ Mov | none |
| 2.5 with 4.1 | (ℙ², L + ½C), L tangent to C | discrepancies −1/2, −1; lc, not dlt; deg(K + Δ) = −1; one ray, contracted to a point | no terminating run as written | C01 |
| 3.1 (e), (f) | (ℙ², three lines), Y = Bl at a node | Y ⇢ ℙ² contracts E: (e) excludes, (f) allows with coefficient one; K_Y + Δ_Y ≡ 0 so no Mori fibre space structure either way | senses differ as stated | none |
| Headline 1 / 0.3 (i) | ℙ¹, f = id, B = 0 and [0] − [∞]; blow-up of 𝔸² | both ∼ 0, only B = 0 pushes forward to 0; a = 1; with the twisted complex a = 2 | holds | none |
| Headline 2 / 2.4 (i)–(iv) | charts of Bl_(x,z) Z | z = xu, y = uw; x = zv, w = vy; (x, z)O_X = O(−F), degree of O(1) on ℓ is 1, F·ℓ = −1; div(x) = P + P′ | holds | none |
| Headline 3 / 4.2 (ii) | A = 4H − E | (K + tA)·E = t − 1, ·(H − E) = 3t − 2: λ₀ = 1; (K + A) = H kills E only; on ℙ², (4t − 3)H: λ₁ = 3/4; K + λ₀A₁ = H nef | holds | none |
| Headline 4 / 5.1 | xy = z² over ℝ, χ(2L) = ±x | u² = x for χ₊; for χ₋, x = −u′², and w(1, 0)² = −1 has no real solution | not isomorphic | none |
| 0.1 (ii), (iii), (v) | Q = V(xy − z²), √2·L; discrete valuation ring O_(X,x) | (V ⊗ ℝ) ∩ W = V; dim O_(Y,y) + trdeg ≤ 1 with dim O_(Y,y) ≥ 1, so finite fibres; 2L = div(x) | holds | none |
| 0.6 | xy in 𝔸²; xy − zw; x² + y² + z² + t^m; y² − x³ | ranks 2 = dim Y (dim X = 1), 4, 3, 1 | printed condition of the draft excludes the curve node | none |
| 2.1 (iii), 2.3 Check | Atiyah flop; (−1, −1)-curve | D⁺ is f⁺-ample, and the strict transform of −D⁺ on X is −D, which is f-ample; −2 = K·C − 2, so K·C = 0 | holds | none |
| 2.2 | Bl_p ℙ² → ℙ²; small resolution | K·E = −1, ρ = 1, Exc = E; Exc a curve of codimension 2 | holds | none |
| 3.2 | crossing point of V(xy); origin of (𝔸², 0) | (1 − 2 + 1)E = 0, crepant; (K_Y + E)·E = −2 | holds | none |
| 3.4 | K + Δ ample; ℙ¹; Bl_p of a surface with K ample | R^(m) the section ring of an ample sheaf; Proj of k is empty; H⁰(mK_Y) = H⁰(mK_X) | holds | none |
| 6.1 | xy = zw, g = z − w; x² + y² + z² + t^m in char 2 | xy = z², an A₁ point; (x + y + z)² + t^m, partials in x, y, z vanish, singular on x + y + z = t = 0 for every m ≥ 3 | holds | none |
| 6.4 | Atiyah: N_R ≅ I = (x, z) | End(I) = R; I·I⁻¹ = (x², xw, xz, zw)/x = (x, w, z, y) = m; A_con = k | holds | none |
| 7.1, 7.2 | ℙ³, quadric, cubic, X₂,₂, quartic, (ℙ¹)³, X₂,₃ | 64, 54, 24, 32, 4, 48, 6; bounds 4, 3.78, 2.88, 3.17, 1.59, 3.63; 32 and 48 not multiples of 27 | indices 4, 3, 2, 2, 1, 2; d = 3, 4, 6; g = 3, 4 | none |
| 7.3 | O(a), O(1) ⊕ O(−1), O ⊕ O | slope a, χ(O(a + m)) = a + m + 1; slope 1 > 0; rank-one subsheaf of slope 0 is an ideal sheaf of codimension ≥ 2, p ≤ p(O) | holds | none |
| 7.4 | genus 4, U on Q ∩ C; O ⊕ ω | det U = O(−1) = O(2 + 3 − 6) = ω; μ(O) = 0 > −(2g − 2)/2 | holds | none |
| 8.2 | 1/4(1, 1); 1/3(1, 1); A₁ | d = 1, n = 2, a = 1; −1 on (x, y, z) is i on (u, v); σ ↦ −σ; dn² = 3 forces 1/3(1, 2); embedding dimensions 4 and 3 | holds | none |
| 9.4 | n = 1; ℙ¹ with four points of weight 2/3; weight 1/2 | 2g − 2; −2 + 8/3 = 2/3; 1/2 in neither set | holds | none |

## Supplier citations of the sections the repairs changed

The dependency check prints:

    candidate: MinimalModelProgramDictionary is not in the merge order yet; checked as if placed after AlgebraicFoliations (the intake inserts it when its design is accepted)
    depcheck: 30 roadmaps, 126 edges, 0 problem(s)

No UPWARD and no CYCLE line.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.1, 9.3 | SchemeAndStackFoundations §0.21 | yes, main | yes | heading "Regular maps, G-rings, J-2 rings, excellent rings and schemes"; `excellent_examples` lists Dedekind domains of characteristic zero |
| 9.1, 9.3 | SchemeAndStackFoundations §2.21 | yes, main | yes | `NormalizedDualizing`, `shift_unique`, `NormalizedDualizing.localization_shift`; "For a DVR `A`, `A[1]` is normalised" |
| 9.1, 9.3 | SchemeAndStackFoundations §2.19 | yes, main | yes | `upperShriek f` for f separated of finite type between Noetherian schemes |
| 9.1 | SchemeAndStackFoundations §0.17, §0.20 | yes, main | yes | Serre's conditions; Nagata rings |
| 9.1 | DeformationAndDerivedPatchingAlgebraPartII §K0.7 | yes, main | yes | "Catenarity from dualizing complexes": the dimension function drops by one at an immediate specialization |
| 9.2, 9.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes, main | yes | (iv) relative criterion and f-ampleness on affine opens; (v) real classes over a field |
| 9.3 | SchemeAndStackFoundations §2.20, §2.6, §4.15 | yes, main | yes | headings and subjects confirmed |
| 5.3 | SchemeAndStackFoundations §0.6 | yes, main | yes | `coherent_hartogs`; reflexive sheaves determined off codimension ≥ 2 |
| 5.3 | AlgebraicModuliForArithmeticGeometryPartII §1.7 | yes, main | yes | (iv), nef plus ample is ample through the relative Kleiman criterion |
| 2.4 | SchemeAndStackFoundations §0.3; AlgebraicVectorBundles §4.1 | yes, main | yes | relative Proj and O(1); total spaces, Check only |
| 3.1 | AlgebraicModuliForArithmeticGeometryPartII §1.5, §3.3 | yes, main | yes | relative nefness; semiample sheaves |
| 6.2 | HamiltonianReduction §R1.3, §R3.0a | yes, main | yes | "Moment maps and their operations"; the regular level |
| 8.1 | SchemeAndStackFoundations §0.6, §0.17, §2.6, §2.19, §2.20 | yes, main | yes | headings confirmed |
| 2.1 | AlgebraicFoliations §7.5 | yes, at the head of the open pull request that adds the roadmap | yes | "Discrete valuation rings and the canonical class" |

Overlap check: read LogCalabiYauPairs, AlgebraicModuliForArithmeticGeometryPartII, MultiplierIdealsOfPairsAndPointSeparation, AlgebraicFoliations and AbundanceStatement; discrepancies and lc, dlt, klt are stated in narrower forms by LogCalabiYauPairs §§2.2–2.3 and MultiplierIdealsOfPairsAndPointSeparation §9.10a, this roadmap owns the general form and keeps them as agreement Checks; nothing else shared. A search of the roadmaps on main and at the open heads for Mori dream spaces, Cox rings, demi-normal schemes, slc pairs, contraction algebras of curves, Mukai bundles, dlt modifications, flopping contractions, Mori fibre spaces, compound Du Val points, T-singularities, terminalizations, divisorial contractions and Gieseker or slope stability of sheaves found no second owner (the hits for "contraction algebra", "Gieseker" and "log minimal model" are a different notion, a named theorem and a reference title).

## Verified sound

- Sources, the sampled targets read at their locators: KOL23 1.38 (p. 30), 1.41 (pp. 31–32), 2.1–2.3 (p. 68), 2.44 (p. 92), 3.1 (p. 123), 10.40 (p. 371), 11.9–11.10 (p. 404), 11.11 (p. 405); BMP23 Remark 2.23, Definitions 2.24, 2.28, 2.31, 2.37, 2.39, 2.40, Remark 2.38 (pp. 19–23); BCHM 3.6.4 (p. 33), 3.6.6–3.6.7 (p. 35), 3.10.1 (p. 46), 3.10.4, 3.10.6 (p. 47), 3.10.9 (pp. 48–49); HK00 1.8 (p. 4), 1.9–1.11 (p. 5); BIR12 2.1–2.2 (p. 4); HW23 Corollary 4.7 (p. 22); BW25 §1.5 (pp. 5–6); KS25 §1.1 (p. 1), Definitions 1.1–1.3 (p. 3), Conventions (p. 9); VDB04 §3.4 (p. 11), Lemma 3.4.3 (p. 12), (3.10) (p. 14), (3.11) (p. 15); DW16 2.9 (p. 12), 2.12 (p. 13), Lemma 3.9 (p. 18), Example 3.10 (p. 19); CS25 Theorem 1.1; Stacks Lemma 48.2.7 (0AWF), Definition 48.20.5 (0AUA), Lemma 48.21.2 (0AWM), Section 48.22 (0AWH), Lemma 48.22.3 (0AWK). Every number and page is as cited. The author flagged no locator as unverified.
- Library: the 24 Tau Ceti declarations and 15 Mathlib declarations of the supplier contracts were looked up at the pins, each by its name in the file the contracts give; all are there.
- No supplier gap, no machine path, no LaTeX delimiter, no pull-request number or round label in the README; `plan.json` parses with 10 layers, 39 targets, 141 tests and no gaps; its entries for 2.4, 2.5, 3.1, 9.1 and 9.3 agree with the README.
- Elaboration: not available (this lane does not elaborate), and a design has no `Suggested.lean`; the padding probe and the check of headline statements in Lean belong to the package stage. The four headline statements of the Summary are made by 0.3, 2.4, 4.2 and 5.1 with the same hypotheses.
- Downstream use: a klt pair (BMP23 Definition 2.28), 7 clauses: normal integral scheme → Conventions, `TauCeti.AlgebraicGeometry.IsNormalScheme`, `AlgebraicGeometry.IsIntegral`; excellent → SchemeAndStackFoundations §0.21; dualizing complex → §2.21; effective ℝ-divisor → 0.1; K_X + Δ ℝ-Cartier → 0.2, 0.1; exceptional divisors over X → 0.3; a(E, X, Δ) > −1 and ⌊Δ⌋ = 0 → 0.3, 0.4.
- Downstream use: the D-flop of a flopping contraction is a flopping contraction when K_Y is ℚ-Cartier, 7 clauses: projective contraction → Conventions, `TauCeti.AlgebraicGeometry.IsProjective`; small, birational → 1.1; K_X ℚ-Cartier with K_X ≡_Y 0 → 0.2, AlgebraicModuliForArithmeticGeometryPartII §0.7, §1.5; −D ample over Y → Conventions; strict transform D⁺ ample → 0.1, 1.1, 2.1; K_Y ℚ-Cartier → 0.2, 0.1; K_(X⁺) = (f⁺)^*K_Y → 0.2 (fixed choices), 0.1 (iii).
- Downstream use: a stable family over a reduced base (9.3 (b)), 5 clauses: flat with reduced (S₂) geometric fibres → SchemeAndStackFoundations §0.17; excellent discrete valuation ring over S → Mathlib `IsDiscreteValuationRing`, SchemeAndStackFoundations §0.21; ω•_(X_R) normalised relative to O_R → 9.3 (a), Stacks 48.20.5, SchemeAndStackFoundations §2.19; (X_R, X_c) slc → 9.1 (its hypotheses checked in 9.3 (a)); K_(X_R/R) ample → Conventions, AlgebraicModuliForArithmeticGeometryPartII §1.7 (iv).
- Downstream use: a run of the program ending in a Mori fibre space (4.1), 5 clauses: ℚ-factorial pair projective over S → 0.1, Conventions; negative extremal ray and its contraction → 1.4; divisorial contraction or extremal flip → 2.2, 2.1; K + Δ nef → AlgebraicModuliForArithmeticGeometryPartII §1.5; Mori fibre space structure → 2.5, for dlt pairs only (C01).

## Not verifiable

- KM98, REI83 and HL10 are recorded as uncertified; their locators (Chapters 3, 5, 6 and Lemma 2.45; §0; §1.2) were not checked.
- Outside the sample and not read in this round: HAS03 §2, HP10, KOL97, ADHL, BGLM24, AAB25, LM22, OHT22 Definition 3.1, KOL23 2.18, 3.26, 3.40, 4.20–4.78 and 6.10–6.27, BMP23 Definition 2.27 and HW23 p. 21. The second round read most of them and reported them as cited.
- Ownership against open pull requests was checked by searching their READMEs for the objects listed in the overlap check.

## Source issues

- **Misprint** in KOL23 at Definition 10.40, p. 371: the source says an ordinary double point has quadratic part of rank equal to the dimension of the hypersurface; it should be the dimension of the ambient smooth variety; affects nothing.
- **Misprint** in KOL23 at Definition 2.1, p. 68: the draft asks properness of X both for locally stable pairs (2.1.1) and again as the extra condition for stable ones (2.1.4); it should ask it in (2.1.4) only; affects nothing.
- **Error** in BMP23 at the remark after Definition 2.28, p. 21: the source says the round-down of the boundary vanishes automatically for terminal pairs; it should assume dimension at least two, since a curve with a reduced point is terminal; affects nothing.

## For the human reviewers

- Scope: a "dictionary" roadmap of definitions with Checks that proves no theorem of its sources; the sources are refereed papers, their arXiv versions and Kollár's 2023 book in its 2021 author-page draft (`sources.toml`, KOL23).
- Licence: CS25 is recorded with licence class `operator-local` although an arXiv identifier is given (`sources.toml`, CS25).
- Not tested: KM98 underlies 2.3, 3.1 (d) and 6.1 by chapter only and could not be read.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "cde303ddaa5260483c04c96cc7ae361131584eab", "job": "REV-DESIGN-MinimalModelProgramDictionary~3", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
