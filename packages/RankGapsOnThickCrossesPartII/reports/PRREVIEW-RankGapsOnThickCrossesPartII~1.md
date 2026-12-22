# Review of RankGapsOnThickCrossesPartII (pull request #7710 at cda49c5)
**Verdict:** accepted

**Summary.** Accepted, with no finding. The principal law, the detection law, the score gap and bounded exponent carry the hypotheses of the library statements and Part I sections they rest on, and every Check and worked example recomputed here holds. The sampled locators, the manuscript's page locators and every supplier citation check out, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and no format notes, none blocking: the Lean statement is restricted to one universe although the README's Conventions say no statement is, and the three SchemeAndStackFoundations additions share their numbers with additions of other open pull requests. One licence question is left to the human reviewers.

## C01 — The Lean detection law is restricted to one universe, although the Conventions say no statement is

The Conventions (line 55) say that "no universe restriction is part of any statement", and 12.4 is stated for every field k. But `detection_law` and the Layer 10 definitions take `k`, `C`, `ι₀`, `ι`, the twists, the symbols, σ, and the rows, columns and terms of a test in `Type` (`Suggested.lean`, lines 57, 87, 135, 263 and 337–339). So a reader comparing the two finds the Lean statement narrower than the README's. The smallest repair is a clause in the "Formal statements" bullet saying that the Lean file takes these in `Type`, as RankTestsAndBlockApproximation's Conventions ("Universes") say of its own §8.1 declarations, which are restated here. Generalising the binders would also work.

## C02 — The three SchemeAndStackFoundations additions share their numbers with additions of other open pull requests

This pull request adds SchemeAndStackFoundations §0.32 (monomial bases over R-th powers), §0.33 (frames of finite locally free direct images) and §2.26 (the two-lattice sequence). Other open pull requests add different sections under the same numbers:

- **§0.32:** #4629 (G-rings under strict henselization), #7685 (fibres and the projection formula) and #7690 (flat monomorphisms);
- **§0.33:** #4629 and #7685;
- **§2.26:** #7673 (the ℓ-adic Kummer sequence) and #7685 (étale direct images along integral morphisms).

The second to merge renumbers its addition and its citations.

The merge order puts #7685 first, and its §2.26 is the section this README cites by title in the Conventions, 14.3 and 15.1. Until the renumbering, "SchemeAndStackFoundations §2.26" therefore names a different section in each of the two parts. When this pull request takes its new numbers, the citations of §§0.32, 0.33 and 2.26 move with them: the Layer 0 opening, the routes of 8.2, 8.5 and 15.1, the Layer 8 and Layer 15 Dependencies, Scope and ownership, and the supplier contracts. At that point the first part's additions that are cited here by title (the Frobenius section, étale direct images and divisor sequences) can be cited by their numbers.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 9.4 Digits | R = 2, #I = 2, b = 0; band vertical orders | matching 4·2 = 8, reverse needs 8·#α = 4, impossible; Rj + p₂ − Rc(p) ≥ Rb ⟺ j ≥ b + c(p) | holds; library digitMargin_match has the same direction | none |
| 9.5 Scalar spaces and rows | g = w; g = 6n² + n³ | allowance h·w·2d = dim of the band; library finrank_veil gives h·g·#Mark_d = h·g·2d | holds | none |
| 10.3 Recovery | σ = ∅, q ≥ 2; σ = {∗}, v = 0, H = V = 0 | σ = ∅: no words b, one family, vacuous; σ = {∗}: tests pass, conclusion x_i ∈ 0 fails at x_i = 1 | holds; Lean equals library Recovery | none |
| 10.4 Vacuum structures | C = k[ε]/(ε²), q = 2, v = 1 | span n = 1: C ⊆ C; n = 2: k ⊆ k; evaluation n = 2: cε ∈ k forces c = 0 | holds; constant family with σ ≠ ∅ not charged | none |
| 10.5 Defects and domination | toy stage C = k, 𝔞 = 0 | dim_n: 1 ≤ 1, 0 ≤ 1; pd 0 ≤ 0; gd 0 ≤ 0; Lean `Dominates` matches library Better clause by clause | holds | none |
| 11.1 Constraint system | 𝔽₃, C = k[ε]/(ε³); 𝔽₂, q = 4, ε² = 0 | ν₀w = w + v, u₀⁻¹w = w + 2v; q = 4: u₀² = 1; bags for weights 1, 2: rooms 3, 2, 1, 1 | holds | none |
| 11.2 The test | toy, ι a point | 6 cross, 2 pair, 1 full check: raw 10; padding 2 and 1; answers 1; ranks 11 and 10 | holds | none |
| 12.2 Vacuum bound | toy; C = k, H = V = k, σ = ∅ | 1 + 0 + 1 ≤ 2 (equality); σ = ∅ span clause k ⊆ 0 fails | holds | none |
| 12.3 Domination | toy; C = k[ε]/(ε²), H = k·1 | 10 ≤ 10; letters of price ≥ 1: 2 = dim(H + 𝔞); price ≥ 2: 1 = dim H | holds; library baseline_le | none |
| 12.4 Detection law (headline) | toy; quantifier order | score 10 + ρ³ = 1 gives 11 = vacuum score; ∃T before ∀ι₀, ι; Lean is library UniformGap | holds | none |
| 13.1 Symbols and stage | Inf_Q on e^A; 𝔞^q | Inf_Q(e^A) = c_Q^A·e^(qA) = 0 in ℬ_(qA,w); (e^(qA)) = 0; library μ = x^T, axis_Y^T, 1 | holds | none |
| 14.1 Geometric gap law | merged margins, full warp | w ≥ 2q(b+1) + qA fits weight ≤ 2q; q·1 + q·(−1) = 0; library needs ι₀ nonempty, derived from ρ ≤ nh⁰ | holds | none |
| 15.2 Frames, letters, carriers | k = K(s), char 2; h ≤ l | ρ₁ = 4·2 = 8, basis s^a u^b v^c; positions killed h(h+1)/2; library hit uses r·p^(2e) | holds; README's ρ_e corrects library | none |
| 15.9 Pressing | library Room, press | d(Rm+6) ≤ n^50, Rw + Rm ≤ n^50, (Rm + n^50 + n^30)^c ≤ n^K; compression at (RqA, n^50, n^30) | holds | none |
| 15.10 Choice of scale | n = 6, m = d = 3, w = 6 | 6n² + n³ = 432 ≤ 1296; Rm(6n²+n³)2d·n^20 ≤ R·n^26 ≤ R² as R ≥ n^40 | holds | none |
| 8.3 Expansion law (headline) | 𝔽₄, c_T = ω; char 3 | e(T*x) = ω·x^r against inflation x^r; β₃(1 − t) = (1 − t)³; Frobenius c_F = 1 | holds; filed form is the c_T = 1 clause | none |
| 8.5 Principal law (headline) | conic, n = 1; genus g; double line | H¹ = 0, H⁰ constants; dim 𝒥₁/(M + 𝒱) = g; χ = 1 through §2.26 | holds; library PartsSystem matches (i)–(v) | none |
| 14.3 Score gap (headline) | scale; density | [n^40, n^41] has ratio n ≥ q; n³ ≤ q^s once n^37 ≥ q^m; library ρ = q^(−2m), δ = ρ^(q+1) | holds | none |
| 15.1 Push law (headline) | Spec k → Spec k[ε]; Frobenius of 𝔸² | no basis (stalk killed by ε); x^a y^b, a, b < p, rank p²; f = id gives F = E | holds | none |
| 15.3 Bounded exponent (headline) | N = 1; κ's dependence | only level (1, 1, 1), bad nowhere; n from RankTests §8.7(b) depends on n₀, q, δ, K₀, #Col, dim C | holds | none |
| 0.1 Factoring through free modules | elliptic curve, L = O(P); ℙ¹ | O regular at 1; t = 1 not onto; t = 2 kernel O(−2P) regular at 3, not 2; ℙ¹ form = Σ g_i h_i | holds with the unshifted regularity of the supplier | none |
| C01: 12.4 against the Lean | universes of the binders | README: no universe restriction; Lean: k, C, ι₀, ι, Row, Col, Term in `Type` | Lean narrower | C01 |

- Source locators checked: the 15 sampled sections against 36 OAI26lib files at commit 25d68c0, by declaration name, plus PrincipalLaw, MasterGap, supply and master_gap; 14 OAI26TCD locators against the printed pages; the claims η = c/2 (p. 35) and ρ = q^(−2m) were confirmed in the text.
- Library declarations opened at the pins: Mathlib `LaurentSeries`, `PowerSeries`, `PiTensorProduct`, `Basis.piTensorProduct`, `LinearMap.finrank_range_add_finrank_ker`, `Submodule.finrank_sup_add_finrank_inf_eq`, `Finset.all_card_le_biUnion_card_iff_exists_injective`, `Module.free_of_flat_of_isLocalRing`; Tau Ceti `TauCeti.IsStrictlyHenselianLocalRing`, `AlgebraicGeometry.Scheme.Modules.isIso_pushforwardBaseChange_app_of_isAffineHom`, `finrank_relativeFrobenius_of_smoothOfRelativeDimension`, `relativeFrobenius_fst`; all in the files named.
- Cross-roadmap citations resolved: 42 rows below, all found and all stating what is used.
- Automatic checks: all passed at this head. The dependency check (71 roadmaps, 261 edges, 0 problems) and the section check (0 findings) were rerun here.
- Elaboration: `Suggested.lean` gives one warning, `sorry` at `detection_law`. The elaborated types of its 27 declarations were compared with README 10.1–10.5 and 12.4; they agree except for the universe restriction of C01. The restated RankTestsAndBlockApproximation §8.1 declarations are identical, field by field, to that roadmap's `Suggested.lean` at its head.
- Headlines and padding: four headlines; only the detection law is statable at the pins, and the docstring names the others with what each lacks. Tau Ceti has the topological Godement sheaf only, not small-étale cochains. No declaration closes in one tactic.
- Filed text: §§8–16 and the six framing paragraphs compared; departures: none. The rows corrected: FT1, FT2 and FT4 were checked on instances: 𝔽₄ with c_T = ω; K(s) with rank 8; RankGapsOnThickCrosses §2.5 assumes Y nonempty.

Overlap check: read RankGapsOnThickCrosses, RankTestsAndBlockApproximation, TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic and ArithmeticTensorProductFormula (no roadmap on main is listed). The objects shared, and their owners:

- boards, the cochain model, levels, vacuum bases, evaluation-goodness and the ahead condition: RankGapsOnThickCrosses, cited;
- slots, detector tests, scores, vaults and the detector exclusion: RankTestsAndBlockApproximation, cited (its §8.1 is restated in Lean only, under this roadmap's namespace);
- Euclidean price systems: PlanarPricesInPositiveCharacteristic §6.4(c), cited;
- the exclusion statement: TwistedBundlesAndHermitianPencils §4.5, not stated here.

Nothing is shared with ArithmeticTensorProductFormula. Searches of open and merged roadmaps for the detection law, vacuum structures, the principal law, the two-lattice sequence, Laurent jets, bounded exponent, the score gap and the push law found no second owner.

Downstream use: the detection law (12.4, `detection_law`), 8 clauses:

- field k → Mathlib `Field`;
- C finite-dimensional commutative k-algebra → Mathlib `FiniteDimensional`;
- stage → 10.1 `Stage`;
- detector test and score → RankTestsAndBlockApproximation §8.1, restated;
- slot on nonempty finite ι₀, ι → RankTestsAndBlockApproximation §8.1 `Slot`;
- vacuum structure of density ρ > 0 → 10.3–10.4;
- charged family → 10.4 `Stage.Charged`;
- domination → 10.5 `Stage.Dominates`.

The Lean statement elaborates as written.

Downstream use: bounded exponent 15.3(ii) (for the proposed TwistedBundlesAndHermitianPencilsPartV), 7 clauses:

- board over an algebraically closed k → RankGapsOnThickCrosses §1.3;
- level, badness and charge → RankGapsOnThickCrosses §2.8;
- family of index [r] → RankGapsOnThickCrosses §2.3;
- compressed of degree c → 15.2 with RankTestsAndBlockApproximation §§1.1 and 1.3 and SchemeAndStackFoundations §0.29 and its Frobenius section;
- score gap → 14.3;
- no working detector → RankTestsAndBlockApproximation §8.7(b);
- recipe exclusion over k → RankTestsAndBlockApproximation §§4.1 and 6.2(a) with PlanarPricesInPositiveCharacteristic §6.4(c).

It is not statable at the pins, as the docstring says.

Downstream use: the score gap 14.3, 6 clauses:

- board → RankGapsOnThickCrosses §1.3;
- band → 8.1;
- detector test → RankTestsAndBlockApproximation §8.1;
- tilt of scale R over k → RankGapsOnThickCrosses §1.3;
- round gap, rows and vacuum pushes → 14.2 with RankGapsOnThickCrosses §§2.5 and 6.4 and the Frobenius section;
- δ = ρ^(q+1) → RankGapsOnThickCrosses §6.2(iii).

It is not statable at the pins, as the docstring says.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | AlgebraicModuliForArithmeticGeometry Layer 1, regularity section | yes, §1.8 at the RankGapsOnThickCrosses head | yes | unshifted L-regularity, bounds, generation rule (b), tensor rule (c) |
| 0.1 | SchemeAndStackFoundations §2.6 | yes, main | yes | finiteness of H⁰ over A |
| 8.1 | RankGapsOnThickCrosses §1.1 | yes | yes | flags |
| 8.2 | SchemeAndStackFoundations §0.32 | yes, this head | yes | clauses (ii) and (iii) |
| 8.3 | RankGapsOnThickCrosses §§1.2, 1.3, 2.1 | yes | yes | rank d of [y : w]; tilts fix the marks; cochains at geometric points |
| 8.4 | RankGapsOnThickCrosses §2.3 | yes | yes | products of sections |
| 8.5 | RankGapsOnThickCrosses §§1.2, 2.3 | yes | yes | marks are the zeros of yw on D |
| 8.5 | SchemeAndStackFoundations §2.6 | yes, main | yes | Serre vanishing for (iii) |
| 8.5 | SchemeAndStackFoundations §2.26 | yes, this head | yes | noetherian X, U affine, f_s a nonzerodivisor |
| 9.1 | RankTestsAndBlockApproximation §8.1 | yes | yes | defined there for finite-dimensional C; the band is |
| 9.1 | RankGapsOnThickCrosses §2.9 | yes | yes | warps, scale, weight |
| 9.3 | RankGapsOnThickCrosses §§2.3, 2.6, 6.3, 7.1 | yes | yes | bounds, nh^i, graph bundles |
| 9.3 | SchemeAndStackFoundations §2.6 | yes, main | yes | finiteness, vanishing above dimension 1 |
| 9.5 | RankTestsAndBlockApproximation §8.2 | yes | yes | words as Kronecker products |
| 9.5 | RankGapsOnThickCrosses §6.4 | yes | yes | correctable at t |
| 10.1 | RankTestsAndBlockApproximation §8.1 | yes | yes | slots, tags |
| 11.2 | RankTestsAndBlockApproximation §8.1 | yes | yes | terms and coefficients of a test |
| 12.4 | RankTestsAndBlockApproximation §8.1 | yes | yes | rank and score |
| 13.1 | RankGapsOnThickCrosses §1.3 | yes | yes | q ≥ 2 a power of char k |
| 13.2 | RankGapsOnThickCrosses §§1.3, 6.3 | yes | yes | evaluation-goodness, rigidity for m ≤ 4 |
| 13.2 | SchemeAndStackFoundations Layer 2, divisor sequences | yes, §2.28 at the RankGapsOnThickCrosses head | yes | sequence on (a + b)D |
| 14.1 | RankGapsOnThickCrosses §§2.9, 6.3, 7.1 | yes | yes | vacuum base, charged data, ahead |
| 14.2 | RankGapsOnThickCrosses §§1.3, 2.5, 2.8, 6.4 | yes | yes | §2.5 assumes Y nonempty |
| 14.2 | RankTestsAndBlockApproximation §8.1 | yes | yes | detector test over the band |
| 14.2 | SchemeAndStackFoundations Layer 0, Frobenius section | yes, §0.34 at the RankGapsOnThickCrosses head | yes | (b) cartesian square |
| 14.3 | RankGapsOnThickCrosses §§2.8, 2.9, 3.1, 3.3, 4.1, 4.2, 5.2, 6.1–6.4, 7.2 | yes | yes | §6.2(iii) supply; §4.2 bound n³ − c |
| 14.3 | SchemeAndStackFoundations §2.11 and Layer 2, étale direct images | yes; the latter §2.26 at the RankGapsOnThickCrosses head | yes | the facts (EB) |
| 14.3 | EtaleCohomologyFoundations §F.0.4 | yes, main | yes | topological invariance |
| 15.1 | RankGapsOnThickCrosses §§2.1–2.3, 2.5 | yes | yes | direct image of classes |
| 15.1 | SchemeAndStackFoundations Layer 2, étale direct images | yes, at the RankGapsOnThickCrosses head | yes | finite_pushforward_stalk |
| 15.1 | SchemeAndStackFoundations §0.33 | yes, this head | yes | f finite, flat, locally of finite presentation |
| 15.2 | RankGapsOnThickCrosses §§1.2, 2.3, 2.8 | yes | yes | calm classes |
| 15.2 | RankTestsAndBlockApproximation §§1.1, 1.3 | yes | yes | repertoires, approximability |
| 15.2 | SchemeAndStackFoundations §0.29 and the Frobenius section | yes, main and the RankGapsOnThickCrosses head | yes | relative Frobenius rank; fibre formula (c) |
| 15.3 | RankGapsOnThickCrosses §2.8 and RankTestsAndBlockApproximation §§4.1, 6.2, 8.7 | yes | yes | 8.7(b) assumes the recipe exclusion over k̄ |
| 15.3 | PlanarPricesInPositiveCharacteristic §6.4 | yes | yes | (c) over every field |
| 15.4 | RankGapsOnThickCrosses §1.3 | yes | yes | T⁻¹(D_n) = D_(rn), cartesian square; U_n finite, flat, of rank R² as a base change |
| 15.6 | RankTestsAndBlockApproximation §8.2 | yes | yes | vault and good at n |
| 15.7 | RankGapsOnThickCrosses §2.3 | yes | yes | regauging: an invertible A with d₁(A)·E = F·d₀(A) is an isomorphism E → F |
| 15.7 | RankTestsAndBlockApproximation §8.2 | yes | yes | reads affinely: u·1 + Σ v(a)·L(z, a); here u = ℓ_W, v(λ) = π_w(ω(λ)) |
| 15.8 | RankTestsAndBlockApproximation §§1.7, 8.2 | yes | yes | lightness; working detector, 0 < \|d\| < 2^n |
| 15.9 | RankGapsOnThickCrosses §2.8 and RankTestsAndBlockApproximation §1.7 | yes | yes | lightness |

## Not verifiable

- none

## Source issues

- **Gap** in OAI26lib at JetCompression/Spec.lean, HitsCarrier: the source fixes the size of the pushed index at r·p^(2e) over every field of prime characteristic, so over an imperfect field with [k : k^p] = 2 no push has that size and hits hold vacuously; it should be r·p^(2e)·[k : k^p]^e, or perfect fields only; affects nothing.

Source independence: 23 passages compared with 2 sources: the 15 sampled sections and 6 further passages against OAI26lib's code and docstrings, and the two statements of the manuscript comparison against OAI26TCD Theorem 5.1 and Corollary 7.2. Nothing is shared beyond forced terms; those two statements keep the theorems' clause order, with every clause reworded. Largest share: OAI26lib, 37 of about 55 locators. Contents compared with OAI26lib's module tree: independent, since each layer draws on several modules, in the order the *Needs:* lines force.

Research link: the end goals are the Tate conjecture for divisors on surfaces over finite fields and, over global function fields, finiteness of Ш with the Birch and Swinnerton-Dyer formula (README Summary; TwistedBundlesAndHermitianPencils Summary). The headline targets are steps OpenAI (2026; OAI26TCD Theorem 5.1 and Corollary 7.2, and OAI26lib) take towards them. This rests on the README and on OAI26TCD, which I read.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, commit 25d68c0, unrefereed). I opened its PrincipalLaw, DetectionLaw, MasterGap and boundedExponent, which rest on the collection's rank test. Field: algebraic geometry and linear algebra. Authors: OpenAI; none matches CBirkbeck.

## For the human reviewers

- **Licence:** The Layer 10 declarations of `Suggested.lean` and `detection_law` agree in names, binder names and statements with OAI26lib FrobeniusGraphDetection/Test.lean and Spec.lean (openai/math, Apache-2.0, copyright placeholder unfilled). Whether attribution is owed is for the project to decide.
