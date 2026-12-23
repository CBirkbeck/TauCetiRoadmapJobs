# Review of TwistedBundlesAndHermitianPencilsPartV (pull request #8268 at 8aa181b)
**Verdict:** accepted

**Summary.** Accepted: no finding. This head repairs the one finding of the previous review (the citations of RankTestsAndBlockApproximationPartII in 11.2 now carry the section sign and are read at that roadmap's open head) and its three repairable small corrections. The mathematics holds up on a second sample: all fifteen sampled statements match the formal library at the cited commit, every cited supplier section exists at main or at its open head and states what is used, and the six sections added to SchemeAndStackFoundations are correct as stated. There is one small correction, on the pull request's description, and no format note; nothing is left for a human to decide.

## Deferred findings

- D01 — stands

## C01 — The description's validation lines speak of a `sorry` warning and of definitions and theorems in the Lean file, which declares nothing

The description says "the targeted Lake build succeeds with `sorry` as the only warning" and "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti". At this head `Suggested.lean` holds its module docstring and an empty namespace; elaborating it prints nothing, so there is no `sorry` warning and no declaration. A reader who goes by these two lines expects statements to check and finds none. The paragraph above them already says the right thing ("`Suggested.lean` states none and its docstring records what each lacks"). Text that would be right: "the targeted Lake build succeeds with no warning; the Lean file declares nothing, and its docstring says what each headline lacks".

## Earlier findings

- R01 — repaired: the *Needs:* line of 11.2 and the Layer 3 Dependencies now read "RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4"; the section check reads that roadmap at the head of its open pull request and reports nothing.
- C01 — not repaired: deferred (D01)
- C02 — repaired: Conventions (iv) now reads "has a base B, an affine k-scheme smooth of relative dimension 1", as TwistedBundlesAndHermitianPencilsPartIII §20.1 defines it.
- C03 — repaired: the Summary now reads "every root datum z of order n on Spec k … carrying c_Δ·α along z", the quantifiers of 11.2(b); the module docstring follows.
- C04 — repaired: 0.1 and the contract now say that the regular resolutions are constructed in "the step of its route on regular resolutions" and are "not among the stated rules"; that step is there, for a coherent module over a noetherian base.

## Verified sound

Adversarial pass (the fifteen sampled targets, the headlines, and the supplier additions):

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 | ℙ¹, L = K = O(1), b = 0, M = O(−1), f_e the e-th Frobenius; f = id | f_e^*M = O(−p^e), regular at C iff C ≥ p^e − 1; identity gives C = b | holds; C depends on f | none |
| 1.1(ii) | product path, j = p^a + 1; a = 0 | τ ↦ τ^(p^a) ≠ 0 mod τ^(p^a + 1); a = 0 forces j = 1, ρ = id | holds; bound sharp | none |
| 3.1 (headline) | p = 2, q = 3, r = 1, d = 2, χ(E) = 5; n ≥ 3, i < p^q; k = 𝔽₂(s) | Σ_(i<8)(5 − 2i) = −16 ≤ 384; np^q − i ≥ 2p^q + 1; fibre of F_*O of dimension 4, not 2 | holds; perfectness needed | none |
| 4.1 (headline) | Δ = O_C, m = 1, A = O_C; layers i < mp^q; C = ℙ¹_𝔽₄ over 𝔽₂ | section 1 survives at deg A = 0; (mp^q − 1)deg Δ + p^q deg A ≤ −p^q; k-degrees −2, −4 against 2g_C − 2 = −2 | strictness and passage to H⁰(C, O) needed | none |
| 6.3 | n = 1, V = O, T = 1 | g = 1 only; T′ = 1 restricts to tl of the pull-back of O_D | matches | none |
| 7.1 | n = 3, r = 2, v = (2, 1); ceiling variant | u = (1, 0), w = (1, 2), L₁⁴L₂²·L₁⁻³ = L₁L₂²; ceiling gives u = 2 = r, w = −2 | holds; floor needed | none |
| 8.1 | ℙ¹, H = L₁ = O(1); bundles ⊕O(a_i); N = 0 | O regular at −1, O(−1) at 0, not at −1: cost exactly 1; Σv_ic_i ≤ (N − 1)Σc_i; empty clause | holds | none |
| 8.2 | c = 2, n = 3, t = 2, d = 7; n = 0; p = 2, n = 4; n = 1 | (c+1)(nt+1) − (d + tnc) = c + nt + 1 − d = 2; p^q ≡ 1 mod 0 forces q = 0; 2^q ≢ 1 mod 4; t = p^q − 1 | holds; vacuous cases right | none |
| 8.3 | d₁ = −g₀ − t₀ − D; 𝔽₂, ℙ¹, O → O(1), three rational points | tensor rule gives regularity at d₁ + D + t₀ = −g₀, so generated and acyclic at 0; each of x, y, x + y vanishes at one point | holds; infinite k needed | none |
| 8.4 | rank of the jet Frobenius; closed fibre | p^q (jet) · p^(2q) (surface) = p^(3q); E′ restricted to X is V(G ⊗ T^(−p^q)) | multiplicity #I·p^(3q) | none |
| 9.2 | t = d₁ − c, closed fibre S ⊗ C ⊗ H^t | S^∨ ⊗ H^(−t) regular at c + t = d₁; S ⊗ H^t of bound max(c − t, c + t) = c + abs(t) | D₁ independent of a, j, u | none |
| 10.1 | r = 3, g = 1, N = 2; ℙ¹, N = 1; deg A = r + g | rank 9, deg 2·4·3 − 18 = 6, r·deg V = 18 = 9·2; deg 0; A(−ry − z) of degree g − 1 has χ = 0, so h⁰ = 0, h⁰(A(−ry)) = 1 | holds | none |
| 10.3 | χ of the payload on D | y·χ(E) + rk E·p^a·deg V ≤ y·rk E·(χ(H^(b′+g₀)) + c) | C independent of a, y, j, m | none |
| 11.1 (headline) | p = 2, r₀ = 3, β = 2, N = 1, h = 2; general h ≥ 2 | A = 15, r = 16, 16² ≤ 2^15, 768 ≤ 2^15; A = 9 fails (768 > 512); r ≤ p·h^t ≤ h^(t+p), 3r^(N+1) ≤ r^(N+2) as r > 8 | summand p needed | none |
| 11.2 (headline) | Extract(k), k algebraically closed | RankTestsAndBlockApproximationPartII §6.4 asks #k ≥ 2d, true for infinite k; §§4.1–4.4 over every field | compression unconditional | none |
| 12.1 | N = 1; x = 0; x < 0 | H²(X, D; ℤ/1) = 0, 0 = 0; g⁰ = 1, 0·u = 0; abs(x) kills what x kills | holds | none |
| 12.3 (headline) | ℓ = p; t = 0; sufficiently divisible n | excluded by Excl(k); b = 1 suffices; boards for multiples of n₀ | quantifiers match Excl(k) | none |
| 12.4 | the formal library's closed term | seven arguments: ExpansionLaw, PushLaw, Coding.Theorem, MasterGap, Fld.Generic, Compression, GeometricDeformation | matches (1)–(7) | none |
| SSF §0.32 | Spec k[τ]/(τ^j), j ≤ p^a; j = p^a + 1; a = 0 | Σc_mτ^m ↦ c₀^(p^a); τ ↦ τ^(p^a) ≠ 0; I = 0, ρ = i⁻¹ | holds; sharp | none |
| SSF §2.26 | 𝔽₂ triple of points; ℙ², A = O(1); non-rational points | no morphism bijective at all three; x₀, x₁, x₂ cover, two forms share a zero; coefficients spread over a k-basis give Q_i over k | infinite field and δ + 1 needed | none |
| SSF §2.27 | V(t²) ⊂ 𝔸¹ × ℙ¹, O(1); elliptic O → O(P) → κ(P) | h⁰ = 2 + 2 = 4; h⁰(O(P)) = 1, section vanishes at P, H¹(O) ≠ 0 | H¹ hypothesis needed | none |
| SSF §3.9 | ℙ¹, E = O ⊕ O(5); A = O(1); r = 1, 2 | H⁰(E(−6)) = 0, H⁰(E(−5)) ≠ 0; syz = O(−1), dual degree 1; O(−z); determinant O(−2z) | holds | none |
| SSF §3.10 | elliptic, L = O, δ = 0; deg L + δ = g − 2; descent step | O(P − Q) has h⁰ = h¹ = 0; χ = −1 forces H¹ ≠ 0; degree ≥ g while e > δ, so h⁰ ≥ 1 | bound sharp | none |
| SSF §4.26 | k[τ]/(τ²), a = (3 5; 7 −3), (3 5; 7 4); r = 1 | 1 − 44τ² = 1; 1 + 7τ; End⁰ = 0, E′ = Λ′ | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry Layer 1 (regularity, uniform constants) | yes, §1.8 at the open head of RankGapsOnThickCrosses | yes, rules (a)–(d); resolutions in its route, as the text now says | |
| 0.1 | SchemeAndStackFoundations §2.6 | yes, main | yes | |
| 1.1 | SchemeAndStackFoundations §0.29 | yes, main | yes | |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius through a thickening) | yes, added here | yes | |
| 1.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles, thickenings and fibres) | yes, open head of RankGapsOnThickCrosses | yes | |
| 1.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes, open head | yes, paths and jets | |
| 1.2 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | |
| 1.2 | RankGapsOnThickCrosses §1.2 | yes, open head | yes | |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIV §§1.1, 1.2 and 3.1 | yes, open head | yes; the four push laws word for word | |
| 3.1 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | |
| 3.1 | RankGapsOnThickCrosses §1.2 | yes | yes, x a nonzerodivisor, rank d | |
| 3.1 | SchemeAndStackFoundations Layer 0 (fibres, projection formula) | yes, open head of RankGapsOnThickCrosses | yes | |
| 3.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | yes | yes | |
| 3.1 | SchemeAndStackFoundations Layer 2 (divisor sequences) | yes, open head of RankGapsOnThickCrosses | yes | |
| 3.1 | SchemeAndStackFoundations §§2.6 and 3.3 | yes, main | yes | |
| 3.1 | AlgebraicModuliForArithmeticGeometry Layer 1 | yes | yes | |
| 3.1 | NashBlowups §5.3 | yes, main | yes | |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIV §3.2 | yes | yes; the four dilation laws word for word | |
| 4.1 | TwistedBundlesAndHermitianPencilsPartIII §20.2 | yes | yes | |
| 4.1 | RankGapsOnThickCrosses §§1.1 and 1.2 | yes | yes | |
| 4.1 | SchemeAndStackFoundations Layer 0 (two sections) | yes | yes | |
| 4.1 | SchemeAndStackFoundations Layer 2 (divisor sequences) | yes | yes | |
| 4.1 | SchemeAndStackFoundations §§2.6, 3.1, 3.2 and 3.3 | yes, main | yes | |
| 4.1 | SchemeAndStackFoundations Layer 3 (negative twists and kernel bundles) | yes, added here | yes | |
| 4.1 | AlgebraicModuliForArithmeticGeometry Layer 1 | yes | yes | |
| 6.1 | RankGapsOnThickCrosses §§2.2 and 2.3 | yes | yes | |
| 6.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | yes | yes, (a) | |
| 6.2 | RankGapsOnThickCrosses §§2.2, 2.3 and 2.8 | yes | yes, (L1), (L2) for integral universally injective maps, n invertible | |
| 6.2 | RankGapsOnThickCrosses Conventions (iii) | yes | yes | |
| 6.2 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | |
| 7.2 | RankGapsOnThickCrosses §2.2 | yes | yes | |
| 7.3 | TwistedBundlesAndHermitianPencilsPartIV §2.2 | yes | yes, g^n = 1, g restricted to D is 1, roots for every r prime to n | |
| 8.1 | AlgebraicModuliForArithmeticGeometry Layer 1 | yes | yes, tensor rule (c) | |
| 8.2 | RankGapsOnThickCrosses §2.3 | yes | yes | |
| 8.2 | SchemeAndStackFoundations Layer 0 (two sections) | yes | yes | |
| 8.3 | TwistedBundlesAndHermitianPencilsPartIII §20.1 | yes | yes | |
| 8.3 | AlgebraicModuliForArithmeticGeometry Layer 1 | yes | yes, (b) and (c) | |
| 8.3 | SchemeAndStackFoundations Layer 2 (general position; generation along thickenings) | yes, added here | yes | |
| 8.4 | TwistedBundlesAndHermitianPencilsPartIV §§2.1, 2.2 and 2.3 | yes | yes, templates (a, b ≥ 1, b·a ≤ λ), covering, sampling with multiplicity #I·p^(3q) | |
| 8.4 | RankGapsOnThickCrosses §§2.3 and 2.6 | yes | yes | |
| 8.4 | SchemeAndStackFoundations §0.29 | yes | yes | |
| 8.4 | SchemeAndStackFoundations Layer 0 (two sections) | yes | yes | |
| 9.1 | SchemeAndStackFoundations §2.6 | yes | yes | |
| 9.1 | SchemeAndStackFoundations Layer 2 (unit loci); Layer 4 (fixed determinant) | yes, added here | yes | |
| 9.1 | SchemeAndStackFoundations Layer 0 (Frobenius on line bundles) | yes | yes | |
| 9.2 | RankGapsOnThickCrosses §§2.6 and 3.1 | yes | yes, (i) | |
| 10.1 | SchemeAndStackFoundations §§3.2 and 3.3 | yes, main | yes | |
| 10.1 | SchemeAndStackFoundations Layer 3 (two sections) | yes, added here | yes | |
| 10.2 | RankGapsOnThickCrosses §1.2 | yes | yes | |
| 10.3 | TwistedBundlesAndHermitianPencilsPartIV §§1.1 and 2.1 | yes | yes | |
| 10.3 | RankGapsOnThickCrosses §§2.6 and 3.1 | yes | yes | |
| 10.3 | SchemeAndStackFoundations §3.3 | yes | yes | |
| 10.3 | SchemeAndStackFoundations Layer 2 (top cohomology) | yes, open head of RankGapsOnThickCrosses | yes | |
| 10.3 | AlgebraicModuliForArithmeticGeometry Layer 1 | yes | yes | |
| 11.1 | TwistedBundlesAndHermitianPencilsPartIV §2.4 | yes | yes, Avail(k) word for word | |
| 11.1 | TwistedBundlesAndHermitianPencilsPartII Conventions (i) | yes, open head | yes | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIV Conventions (v); §§0.3, 2.4, 3.1, 3.2, 12.1 | yes | yes, Extract(k); Comp(k) from the four named statements; the geometric form | |
| 11.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | yes | yes | |
| 11.2 | TwistedBundlesAndHermitianPencils Conventions (iii); §4.4 | yes, open head | yes | |
| 11.2 | RankGapsOnThickCrossesPartII §15.2 | yes, open head | yes | |
| 11.2 | RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4 | yes, open head | yes: §§4.1–4.4 over every field, §6.4 for #k ≥ 2d | |
| 12.1 | TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4 | yes | yes, β_ζ(v) = exp_ζ(π v) | |
| 12.1 | TwistedBundlesAndHermitianPencilsPartIV §§0.3, 0.4 and 0.7 | yes | yes | |
| 12.1 | RankGapsOnThickCrosses §§1.3 and 2.8 | yes | yes | |
| 12.2 | TwistedBundlesAndHermitianPencils §§3.1, 4.3 and 4.4 | yes | yes | |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIV §§0.3 and 12.1 | yes | yes | |
| 12.2 | TwistedBundlesAndHermitianPencilsPartIII §§24.1 and 24.2 | yes | yes | |
| 12.2 | RankGapsOnThickCrosses §§1.3 and 2.8 | yes | yes | |
| 12.2 | RankGapsOnThickCrossesPartII §§15.2 and 15.3 | yes | yes; bounded exponent: for every c some κ, x ≠ 0 with abs(x) ≤ κ | |
| 12.3 | TwistedBundlesAndHermitianPencils §§3.1, 4.1, 4.3, 4.4 and 4.5 | yes | yes, Excl(k), Excl(p) | |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | yes | yes | |
| 12.3 | TwistedBundlesAndHermitianPencilsPartIII §25.1 | yes | yes | |
| 12.3 | RankGapsOnThickCrosses §§1.2 and 1.4 | yes | yes | |
| 12.3 | RankGapsOnThickCrossesPartII §15.3 | yes | yes | |
| 12.4 | RankGapsOnThickCrossesPartII §§8.3, 14.3, 15.1 and 15.3 | yes | yes, as named inputs and 15.3(i) | |
| 12.4 | RankTestsAndBlockApproximation §§6.2 and 8.7 | yes, open head | yes | |
| 12.4 | PlanarPricesInPositiveCharacteristic §6.4 | yes, open head | yes | |
| 12.4 | TwistedBundlesAndHermitianPencils §§3.1 and 4.5 | yes | yes | |
| 12.4 | TwistedBundlesAndHermitianPencilsPartIV §12.1 | yes | yes | |
| 12.4 | TwistedBundlesAndHermitianPencilsPartIII §25.1 | yes | yes | |

- Downstream use: Excl(p) from its inputs (12.3, the end goal of the Summary), 9 clauses: k algebraic over 𝔽_p → TwistedBundlesAndHermitianPencils §4.1; integral surface Y and curve D → its Conventions (ii); X, g, D → TwistedBundlesAndHermitianPencilsPartIII §25.1; board of scale p^n with tilt F_n → RankGapsOnThickCrosses §1.4(ii); endomorphism of the pair → TwistedBundlesAndHermitianPencils §4.3; the bound → its §4.4 through 12.2; bounded exponent → RankGapsOnThickCrossesPartII §15.3; injectivity → TwistedBundlesAndHermitianPencils §3.1; compression → 11.2 and TwistedBundlesAndHermitianPencilsPartIV §12.1.
- Downstream use: Avail(k) for Part IV (11.1), 8 clauses: panel → RankGapsOnThickCrosses §1.2; path, smooth total space → Part III §20.1; trivial along D → Part II Conventions (i); Gerb(X) → RankGapsOnThickCrosses §2.2; admissible → Part IV §2.2; templates with allowance and limit → Part IV §2.1; sampling → Part IV §2.3; c ≥ 3 and A → 11.1.
- Downstream use: unconditional Comp(k) (11.2(b)), 8 clauses: deformation data, sufficiency → Part III §§24.1–24.2; root datum → TwistedBundlesAndHermitianPencils Conventions (iii); curve-zero α → its §4.4; carrying a pair class → Part IV §0.3; twisted bundles of an index and a charge → RankGapsOnThickCrosses §2.3; compressed of degree A → RankGapsOnThickCrossesPartII §15.2; the three endpoint statements → 11.1, 3.1, 4.1; Extract(k) → Part IV Conventions (v) with RankTestsAndBlockApproximationPartII §§4.1–4.4 and 6.4. None is statable at the pins: no panel, path, Gerb or board in either library, as the module docstring says, and no roadmap on main declares these carriers.
- Source locators checked against the text: the 15 sampled targets (0.1, 1.1, 3.1, 6.3, 7.1, 8.1, 8.2, 8.3, 9.2, 10.1, 10.3, 11.1, 11.2, 12.1, 12.4) in OAI26lib at 25d68c0: RegularPull (regular_pull_fixed, regular_twist_pull), Frob, Retreat (exists_retreat, with j ≤ p^a), PushSpec (PushLaws, PushGood), PushProof (laws under a perfect field), Root (Return, Matches, match_line), Compare (lattice_round, Cost.Le, Cost.box, budget with D = c + 1, compare_jet with d₁ = −g − t − D), Proof (shifted, scale with A = (t + l)·d, abundant), Spec (Samples, Abundant, Available), JacobianSampling/Theorem (exists_sampler with C = N·g), Tame (tame), Assembly/TateSurface (the six closed terms; the exclusion term takes seven arguments), BoundedGerbeExponent/Arithmetic (br_kill, bound_of_exponent, exclusion_of_boundedExponent) and UniformBound; and 9 page locators of OAI26TCD (display (12.1) p. 56, Lemma 12.1 p. 57, Definition 12.2 p. 59, Remark 12.3 and the closing proof p. 61, Lemma 10.3 p. 49, Proposition 10.7 p. 51, Theorem 2.7 p. 9, Theorem 3.11 p. 21). The README flags no locator as unverified.
- Library declarations opened at the pin: 19 names of the README and of the supplier additions found by name and file (among them `exists_nat_pow_near` in Mathlib's Algebra/Order/Archimedean/Basic.lean, `iterateFrobenius_naturality` and `iterateFrobenius_add` in Tau Ceti's AlgebraicGeometry/Frobenius/Iterate.lean, `exists_comp_SpecMap_quotient_mk_eq_iterateFrobenius` in Frobenius/Thickening.lean, `vectorBundleDegree` in VectorBundle/Degree.lean, `exists_groundField_nonspecial_twist` in Curves/NonspecialTwist.lean). `Suggested.lean` declares nothing, so there was no signature to compare and no one-tactic probe to run.
- Cross-roadmap citations resolved: the 80 rows above, at main or at the open heads of the eight cited roadmaps that are still pull requests, and the consumer citations of DivisorClassesOnSurfacesOverFiniteFields §§7.3, 8.4, 8.5, 9.1, 10.3, 10.5, 10.7 and 10.8 at its open head.
- Automatic checks, rerun: dependency check `depcheck: 95 roadmaps, 413 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 64174d6fef27`, now reading RankTestsAndBlockApproximationPartII among the eight roadmaps not on main; every other check passed. `lake env lean` on `Suggested.lean`: no output, exit 0; no `set_option`, no sorry'd data; `metadata.toml` has `topic = "math.AG"` and `core = true`, right for algebraic geometry. No fingerprint changes; nothing changed outside the folder but the six supplier sections.
- Supplier additions: SchemeAndStackFoundations §§0.32, 2.26, 2.27, 3.9, 3.10 and 4.26 are unchanged since the previous review; each is at the end of its layer, general, without record lines, and its route was rechecked (table above).
- Filed text: 13 sections compared (§§1–13 of board issue 40793, with the additions written in their Needs and the end goal); departures: none. 3.1, 4.1, 8.1, 8.3 and 12.1 are stated more generally with the filed form kept ("in particular"), the filed addition on regularity under a fixed pull-back is 0.1 with a sentence naming its home, and 11.2 is beyond the filed text and sound. The passages this head changes (Conventions (iv), the Summary's compression headline, 0.1, the citation form of 11.2) agree with the filed §§1, 4 and 12.
- Overlap check: read TwistedBundlesAndHermitianPencilsPartIV, RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartIII and TwistedBundlesAndHermitianPencilsPartII; no roadmap on main is close. The availability, good-pushes and vanishing statements are stated by Part IV as named statements that it does not assert and whose proofs it leaves to Part V (its Conventions (vi)); the extraction statement is RankTestsAndBlockApproximationPartII's. Templates, admissibility and sampling are Part IV's, and panels, boards and twisted lines RankGapsOnThickCrosses's, all cited here. Nothing is owned twice.

Source independence: 15 sampled statements, 5 docstrings of the formal library and the comparison paragraph compared with OAI26lib and OAI26TCD; none shared beyond titles and standard names; largest share OAI26lib, 26 of 36 locators; contents compared with OAI26lib's folders and OAI26TCD §12: independent (the section numbers are the filed ones, and the layer order is forced by the *Needs:* lines 6.2 → 1.2, 7.3 → 6.3, 8.4 → 8.2 and 8.3, 11.1 → 7.3–10.3, 12.2 → 11.2).

Research link: the endpoint statements and the exclusion statement are the last steps of the formal route to the Tate conjecture for divisors on surfaces over finite fields in OpenAI (2026), OAI26TCD §12 and OAI26lib Assembly/TateSurface.lean, and through DivisorClassesOnSurfacesOverFiniteFields to function-field BSD; this rests on the README's Summary and on the source files read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": the five headlines are closed declarations of the OpenAI collection (Assembly/TateSurface.lean), built on its rank-test (tensor) inputs; field: algebraic geometry; sources by OpenAI, not the pull request's author; neither source refereed.

## Not verifiable

- The open pull request that the overlap data lists first among the other adders of SchemeAndStackFoundations §0.32 has no checkout here; this bears on D01 only.
- RankGapsOnThickCrossesPartII §§8.3, 14.3 and 15.1 and RankTestsAndBlockApproximation §8.7 were read at their headings and at their place in RankGapsOnThickCrossesPartII §15.3 only; 12.4 uses them as named inputs.

## Source issues

- none

## For the human reviewers

- none
