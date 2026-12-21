# Review of RankGapsOnThickCrosses (pull request #7685 at 2ce376f)
**Verdict:** accepted

**Summary.** Accepted, with no findings. The sampled statements, the three headlines (the bridge, the
rank-one threshold, regular alphabets) and the supplier additions to SchemeAndStackFoundations,
AlgebraicModuliForArithmeticGeometry and HeightsRationalPointsAndObstructions all held when their
Checks were computed and their locators were checked against the sources. There are three small
corrections and no format notes, and none of them blocks: four supplier ids are also added by other
open pull requests, three Needs lines in the supplier additions cite a whole layer where they use one
section, and the description does not mention the new declarations in a supplier's `Suggested.lean`.
One licence fact is left for the human reviewers.

## C01 — SchemeAndStackFoundations §§0.32, 0.33, 0.34 and 2.26 are also added, with other content, by other open pull requests

The id collisions are §§0.32–0.34 with #4629 (G-rings under strict henselisation, universal
injectivity tested at closed points, weakly normal rings) and §2.26 with #7673 (the ℓ-adic Kummer
sequence). If both pull requests merge as they stand, one of the two citations of each id points at
the wrong section. The rule is that the second to merge renumbers its addition and its citations. The
description's merge-order paragraph already puts both of the other pull requests first. If this one
merges second, the citations to update are:

- in this README: Convention (iii), the Needs lines of §§1.4, 2.5, 2.8, 3.2, 4.1, 4.2, 6.2 and 6.3, and the supplier contracts;
- in AlgebraicModuliForArithmeticGeometry: the routes of §§1.8 and 1.10;
- in HeightsRationalPointsAndObstructions: §2.30;
- inside SchemeAndStackFoundations itself: §0.33 and §0.34 need §0.32, and §2.27 needs §2.26.

## C02 — Three Needs lines in the supplier additions cite a whole SchemeAndStackFoundations layer, though their routes use one section

- AlgebraicModuliForArithmeticGeometry §1.8 (README lines 991–992) cites "SchemeAndStackFoundations Layer 0 (its section on direct images along finite locally free morphisms)".
- AlgebraicModuliForArithmeticGeometry §1.10 (lines 1102–1103) cites both that phrase and "Layer 2 (its section on divisor sequences)".
- HeightsRationalPointsAndObstructions §2.30 (line 1439) cites the same Layer 0 phrase.

Under the repository's rule, `Layer N` asks for every section of that layer, including ones added
later. So §1.8, and through it this roadmap's §§2.6, 3.1, 5.1 and 6.2, waits for all of
SchemeAndStackFoundations Layer 0, even though only one section is used. The routes already name
that section: §1.8's push rule (lines 976–977), §1.10 (lines 1089, 1097 and 1099), and §2.30's
route all cite §0.32 or §2.28 by id. Replacing each whole-layer citation with
`SchemeAndStackFoundations §0.32` (and `§2.28` in §1.10) would make the Needs lines match the routes.
The descriptive parenthesis can stay. If C01 renumbers these sections, these citations follow it.

## C03 — The description says nothing changes in the supplier folders beyond new sections, but a supplier's `Suggested.lean` gains seven declarations

The description says "nothing else in those folders changes", and its validation paragraph reports
that no file changes outside the roadmap folder apart from the new supplier sections. At this head, `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/Suggested.lean`
gains 124 lines. These are five imports, the definitions `ProjectiveParameterSpaces.IsRegularAt` and
`HasBound`, and the five theorems of §1.8(b)–(e) and its iterate rule. Every roadmap that imports
that file has to elaborate against them. A sentence after the list of supplier folders would say
it, for example: "AlgebraicModuliForArithmeticGeometry's `Suggested.lean` gains the signatures of
its new §1.8 (two definitions, five theorems, five imports)."

## Verified sound

| statement | instances tried | values computed (README / here) | result | change |
|---|---|---|---|---|
| 1.1 Flags | ℙ², `(x, y, w)` and `(x, y, y)` | coordinates have no common zero; `(x, y, y)` vanishes at `(0:0:1)` / same | holds | none |
| 1.2 Panels | ℙ², `H = O(a)`, `a = 1, 2` | rank of `[y:w]` is `deg O(a)\|_D = a²`: 1 (no panel), 4 / same; fields match OAI26lib `Panel` | holds | none |
| 1.3 Tilts (Checks) | char 3 squaring; `t ↦ t+1` on 𝔸¹_𝔽₃; conic involution; Frobenius `T₁` | `(y+w)² − y² − w² = 2yw`; `(t+1)³−(t+1)−1 = t³−t−1`; `u ↦ −u` fixes no `u⁴ = ±1`; ranks 4, 2 | holds | none |
| 1.5 Families of germs | `Spec ℚ`, `x=y=w=1`; 𝔸²_𝔽₃, `t ↦ 2t³` | `z = 2`, normalised `x=y=w=1/2`; `2·2t³ = t³`; `T♮x = 2t³ ≠ t³` / same | holds | none |
| 2.1 Cochain rings | the three identities; opposite naming | `δ²δ¹=δ¹δ¹`, `δ²δ⁰=δ⁰δ¹`, `δ¹δ⁰=δ⁰δ⁰` (`δʲδⁱ=δⁱδʲ⁻¹`, `i<j`); matches OAI26lib `TBRings` | holds | none |
| 2.2 Twisted lines | frame `e ↦ ue` | `L_M ↦ L_M·d₀u/d₁u = L_M·(∂u)⁻¹`; consistent with `T′ = T·∂u` in 2.7 / same | holds | none |
| 2.5 Direct images | identity; `Spec k ⊔ Spec k → Spec k` | `f_*A = A`; rank `2·#I` / degree-2 finite flat gives `2·#I`; OAI26lib `ClassPush` rank | holds | none |
| 2.6 Bounds (Check) | ℙ¹, `O(−1)`; elliptic `O(P)` | ready iff `t ≥ −1`; bound `max(0, −2) = 0`; `h⁰(O(P)) = 1`, not generated / same | holds | none |
| 2.7 Bridge (headline) | `Spec ℝ`; ℙ¹ root gerbe; `n = 3` weight | `ℝ^×/N(ℂ^×) = {±1}`; class `−1 mod n` both ways, AMAG §4.20 gives `+1` to root gerbe; `ζ` acts as `ζ` | holds | none |
| 2.8 Lifting, levels | `D → D₂`, `n = 2`; `N = 1` | `(1+ε/2)² = 1+ε`; only level `(1,1,1)`, `1^x = 1 = curv 1`; fields match OAI26lib `Level` | holds | none |
| 3.1 Regularity applied | `α` empty | unit class bound is that of `O_X` (ℙ²: `−2`) ≠ `0·(b+c)`; OAI26lib needs `[Nonempty α]` | holds | none |
| 3.2 Trades | identity; Frobenius of 𝔸¹, `S` a point | cost 0, bonus 1; `P = Spec k[t]/(tᵖ)`, length `p`, `χ` times `p`; `trade_radicial` hypotheses match | holds | none |
| 3.3 Motions | identity; tilt of scale `r`, `#J = 2` | `A = D`; rank times `r⁴` / push along a rank-`r²` tilt at each of 2 positions: `(r²)² = r⁴` | holds | none |
| 4.2 Regular alphabets (headline) | `q=2, x=3, c=0`, `n = 12, 13`; ℙ² example | `1729 > 1728`, `2029 ≤ 2197`; row weight `a − (n²−a) = 2a − n²`; OAI26lib bound `n³ − c` | holds | none |
| 5.1 Threshold (headline) | 2×2 rank one over local ring; `e = 1`; `g = 1` | `((a,b),(c,d))`, `ad=bc`, `a` unit = `(1, c/a)ᵀ(a, b)`; `h¹(O_C(−dD))` grows; `Slab.Threshold` matches | holds | none |
| 5.2 Barrier | `g = 1`, `A = A′ = O_X` | `g = curv 1` has generic line, so hypothesis excludes it; `O_X` has sections on every `D_n` | holds | none |
| 6.2 Split evaluation, supply | ℙ¹_{𝔽_{p²}} over 𝔽_p; conic `xy = 0`; two points | `(ω^{pⁿ})^{pⁿ} − ω = 0`; `H⁰(O) = k`; kernels `W`, `V`; `ρ = (q^m)^{−2}` matches `Supply.lean` | holds | none |
| 6.3 Shadows, vacuum | `V^{⊕2}` | `nh⁰(V^{⊕2}) = 2h⁰/2rk = nh⁰(V)`; `VacuumLaw` needs `[Nonempty ι]` = positive rank / same | holds | none |
| 6.4 Correction | ℙ¹_𝔽₂, three points | `X`, `Y`, `X+Y` vanish at `(0:1)`, `(1:0)`, `(1:1)` respectively / same | holds | none |
| 7.1 Charged data | pair warp `s = (0, i)`; empty `ι` | `sign(0)+sign(i) = 0`; `0 ≤ 0`; `nh = h/card ι` in `GapData.lean` | holds | none |
| 7.2 Comparisons | ℙ², `D` a line, `n = 2` | `χ(O_{2D}) = χ(O_D) + χ(O_D(−1)) = 1 + 0 = 1`; `h¹_n(A(t)) = h²(A(t−n))` for `n ≥ t+b+C` | holds | none |
| SSF §0.32 (C01, C02) | `k[s,t]/(s,t)²`; `𝔸²∖0`; `ℤ[t]`, `G = ℤ/2` | socle dimension 2, so `ω_f` needs 2 generators; sections `k[y] ⊊ k[y,y⁻¹]`; both sides `𝔽₂[t]` | holds | none |
| SSF §0.33 (C01) | `t ↦ tᵖ` on 𝔸¹; `k[ε]` section | `(u−t)ᵖ = uᵖ − tᵖ = 0`, order exactly `p`; lengths 1, 2 | holds | none |
| SSF §0.34 (C01) | 𝔸¹ over `k` perfect, over `𝔽₂(s)`; ℙ¹ char 2 | `F⁻¹V(t) = V(tᵖ)`; fibre dimensions `p`, 4 (basis `1, s, t, st`); `F*O(1) = O(2)` | holds | none |
| SSF §2.26 (C01) | `Spec k ⊔ Spec k → Spec k` at `k̄` | stalk is product over 2 lifts; universally injective has one lift (StacksEtale 03QP, 04FZ, 04C2) | holds | none |
| SSF §2.28 (C02) | ℙ², line, `n = 2` | `χ(O_{2D}) = 1`, sum of layers `χ(O_D(−j))`, `j = 0, 1` | holds | none |
| AMAG §1.8 (C02, C03) | ℙ¹: `O(5)`; Koszul, `x², y²`; `F_*O(1)`, char 2 | least bound `max(−6, 4) = 4`; degree 6 spans 6 of 7 (no `x³y³`); `F_*O(1) ≅ O ⊕ O` (degree 0) | holds | none |
| AMAG §1.9 | ℙ², `M = O`; ℙ¹, `O(a)` | need `2 − C ≤ −1`, so `C ≥ 3`; `H⁰(O(a+n)) = 0` iff `n ≤ −(b+2)` | holds | none |
| AMAG §1.10 (C02) | ℙ², `t = x`, `X₄`, `i = 1` | `h¹(O_{X₄}) = h²(O(−4)) = 3`; `h¹(O_{X₄}(1)) = h²(O(−3)) = 1` | holds | none |
| HRPO §2.30 (C02) | `Bμ_n × X`, degree `d`; empty cover | weight `i` kept (not `d·i`); rank `d·r`; empty source: `0 = 0·r` | holds | none |

- Source locators checked against the texts: 18 OAI26TCD statements (printed pages 19–28, equal to PDF pages), 6 LIE08 statements (arXiv v4 numbering), 5 StacksEtale tags, and 40 OAI26lib files with the declarations named in the Locator lines; no discrepancy found.
- Library declarations opened at the pins: Tau Ceti `brauerCohomologyEquiv` (Algebra/CrossedProduct/Comparison.lean:274), `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` (LinearAlgebra/Matrix/Rank.lean:330), `GeometricPoint.ofPoint` (Sites/Etale/GeometricPoint.lean:199), `Scheme.IsCohenMacaulay` (Scheme/CohenMacaulay.lean:134); Mathlib `finrank_of_isPullback`, `finrank_SpecMap_algebraMap` (FlatRank.lean:165, 135), `FinitePresentation.of_finite_of_flat_of_rankAtStalk_constant` (LocalProperties/Invertible.lean:39), `projective_of_finitePresentation` (Flat/EquationalCriterion.lean:286), `universallyInjective_eq_diagonal` (UniversallyInjective.lean:60).
- Cross-roadmap citations resolved: 32 rows below, covering 5 supplier roadmaps; every cited section exists at this head and states what is used.
- Dependency check: `depcheck: 68 roadmaps, 250 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line). Merge order places AlgebraicModuli… (45), EtaleCohomologyFoundations (56), JacobianChallengePartII (87) and HeightsRational… (168) before this roadmap (169).
- Section check: `sections: 0 finding(s) against 784cd2cc8ac9` (exit 0).
- Elaboration: this roadmap's `Suggested.lean` elaborates with no output, as an empty namespace. AlgebraicModuli…'s `Suggested.lean` elaborates with `declaration uses sorry` as the only warning, the five new theorems included. No trial `#check` statement was written: the docstring's reasons hold at the pins, because Tau Ceti's Godement construction is on topological spaces only, neither pin has a twisted module, and no supplier `Suggested.lean` declares either.
- Filed text: none found.
- Overlap check: read TwistedBundlesAndHermitianPencils and PressureLawsAndTaggedPackets (the main and by-results lists are empty); nothing shared. The first owns ℓ-adic Kummer theory of Brauer groups and cites this cochain model; the second concerns zeros of Dedekind zeta functions.

Downstream use: the bridge (§2.7, Summary headline 1; input of TwistedBundlesAndHermitianPencilsPartIV), 10 clauses: `X` noetherian, `n` invertible → hypotheses; `g ∈ Gerb(X)`, `g^n = 1` → §§2.1–2.2; objects `T` (curvature `g`, `T^n = 1`) and morphisms `u` → §§2.1–2.2; gerbe → AlgebraicModuliForArithmeticGeometry §4.1; band `μ_n` → §4.2 there; class in `H²(X, μ_n)` → §4.20 there with SchemeAndStackFoundations §2.27 and Mathlib `CategoryTheory.Sheaf.H`; twisted bundles of charge `g^a` → §2.3; locally free twisted modules of weight `a`, constant rank → HeightsRationalPointsAndObstructions §2.6a; their direct images → §2.5 with HeightsRationalPointsAndObstructions §2.30; Brauer class at the generic point → SchemeAndStackFoundations §2.15 and `TauCeti.brauerCohomologyEquiv`, generic line → §2.2.

Downstream use: the rank-one threshold (§5.1, Summary headline 2; used by §5.2 and RankGapsOnThickCrossesPartII), 10 clauses: `X` integral, proper over a field → Mathlib `IsIntegral`, `IsProper`; Cohen–Macaulay of pure dimension `e ≥ 2` → Tau Ceti `Scheme.IsCohenMacaulay`, AlgebraicModuliForArithmeticGeometry §1.9; `L` ample → `LineBundleClass.IsAmple`; `s` a nonzerodivisor, `D`, `dD` → SchemeAndStackFoundations §2.28; `g`, generic line → §2.2; `A`, `B` of charges `g`, `g⁻¹` → §2.3; `E`, `F` neutral on `dD` with `E ⊗ F = (A ⊗ B)|_{dD}` over `C¹(dD)` → §§2.1, 2.3 and SchemeAndStackFoundations §2.27 (functoriality); bound `b` → §2.6 and AlgebraicModuliForArithmeticGeometry §1.8 `HasBound`; nonzero section → §2.3 (`V(E)`); threshold `C` with `2b + C ≤ d` → §5.1's definition.

Downstream use: regular alphabets (§4.2, Summary headline 3; used by RankGapsOnThickCrossesPartII), 8 clauses: board over a perfect field of characteristic `p` → §§1.3–1.4 and Mathlib `PerfectField`; `c ∈ ℤ`, "for all large `n`" → Convention (iv); levels `L`, `L′` bad wherever `L` is → §2.8; families `G_z` of charge `g^z` → §2.3; `E_z` whose bundles are direct images along the absolute `p^e`-Frobenius → SchemeAndStackFoundations §0.34; batch at `L′` with bound and weights → §2.9; class of a row as `F_f|_{D_h}` → §2.4; regularisation at `n` with bound `n³ − c` → §4.1.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SchemeAndStackFoundations §0.9 | yes | yes | spreading out of finite-presentation data |
| 1.4 | SchemeAndStackFoundations §0.29 | yes | yes | relative Frobenius rank; absolute Frobenius a universal homeomorphism |
| 2.5, 6.2, 6.3 | SchemeAndStackFoundations §0.32 | yes, added here | yes | fibres, affine projection formula, rank, `ω_f`; C01 |
| 3.2 | SchemeAndStackFoundations §0.33 | yes, added here | yes | diagonal a surjective closed immersion with nilpotent ideal; C01 |
| 1.4, 4.1, 4.2, 6.2, 6.3 | SchemeAndStackFoundations §0.34 | yes, added here | yes | (a)–(e), the cartesian square (b) used in 4.2; C01 |
| 1.5, 7.2 | SchemeAndStackFoundations §2.5 | yes | yes | Godement on spaces, `noetherianSpace_vanishing` |
| 6.2 | SchemeAndStackFoundations §2.6 | yes | yes | Serre vanishing, finiteness on proper schemes |
| 2.7 | SchemeAndStackFoundations §2.3 | yes | yes | torsors and their classes |
| Convention (iii) | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact`, integral base change |
| 2.7 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_galois_comparison` |
| 2.5, 2.8 | SchemeAndStackFoundations §2.26 | yes, added here | yes | exactness, lifts, finite stalk formula, counit; C01 |
| 2.1, 2.3, 2.7, 2.10 | SchemeAndStackFoundations §2.27 | yes, added here | yes | resolution, δ-functor isomorphism, local triviality, point systems |
| 2.2 | SchemeAndStackFoundations §2.27 | yes, added here | yes | exactness of the Godement complex of `𝔾_m` (cocycles of `C²` are local curvatures), functorial pull-back, `H¹(X, 𝔾_m)` in the Check |
| 3.2, 5.1, 5.2, 6.3, 7.2 | SchemeAndStackFoundations §2.28 | yes, added here | yes | divisor sequence, filtration, `χ` along nilpotent ideal |
| 7.2 | SchemeAndStackFoundations §2.29 | yes, added here | yes | top cohomology, `χ` under injections, generic bijections |
| 2.6, 3.1, 5.1, 6.2 | AlgebraicModuliForArithmeticGeometry §1.8 | yes, added here | yes | (b)–(e) and iterates, constants independent of rank |
| 5.1, 5.2, 6.3, 7.2 | AlgebraicModuliForArithmeticGeometry §1.9 | yes, added here | yes | `i < e`, `n ≤ −(b + C)`, dual's regularity |
| 6.3 | AlgebraicModuliForArithmeticGeometry §1.10 | yes, added here | yes | (a)–(c), `m₀` chosen before `M` |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.1 | yes | yes | gerbes |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.2 | yes | yes | bandings |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.3 | yes | yes | neutralisations |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | yes | yes | class in `H²`; root gerbe of `O(1)` has class 1 mod `n` |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | yes | yes | topological invariance including cohomology |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | yes | yes | weight-`i` modules, pull-back, tensor, dual |
| 2.7 | HeightsRationalPointsAndObstructions §2.30 | yes, added here | yes | weight kept, rank `d·r`, projection formula, base change |
| 1.4 | JacobianChallengePartII §0.0 | yes | yes | finite-stage descent of invertible sheaves, maps, equalities |
| AMAG §1.8 | SchemeAndStackFoundations §2.6 | yes | yes | finiteness of `H⁰` over the base |
| AMAG §1.8 | SchemeAndStackFoundations Layer 0 | yes (§0.32 meant) | yes | whole layer cited; C02 |
| AMAG §1.9 | SchemeAndStackFoundations §2.20 | yes | yes | `cm_serre_duality` |
| AMAG §1.10 | SchemeAndStackFoundations Layers 0 and 2 | yes (§§0.32, 2.28 meant) | yes | whole layers cited; C02 |
| HRPO §2.30 | AlgebraicModuliForArithmeticGeometry §§4.1, 4.2 | yes | yes | gerbes and bandings |
| HRPO §2.30 | SchemeAndStackFoundations Layer 0 | yes (§0.32 meant) | yes | whole layer cited; C02 |

## Not verifiable

- LIE08: the published Compositio version was not read. Its numbering was checked in arXiv v4, as the README states, and the venue in the arXiv record's journal reference.
- OAI26lib was not compiled. "Proved in OAI26lib" statuses were checked by reading the named declarations at commit 25d68c0, not by building them.
- OAI26lib files outside the sample (for example the motion and shore files behind §§3.3 and 7.2) were not all read. Those sections were checked by computation only.

## Source issues

- none

## Filed text

Filed text: none found.

Source independence: 69 passages compared with 4 sources (18 OAI26TCD statements, 6 LIE08, 5 StacksEtale tags, docstrings and statements of 40 OAI26lib files), none shared beyond what the mathematics forces; largest share OAI26lib, about 70 of 91 locators; contents compared with OAI26lib's folders and OAI26TCD §§3–5: independent (no layer maps onto one folder or section; the order of Layers 5–7 is forced by the needs of §§5.2, 6.3 and 7.2).

Research link: Layers 3–7 are the estimates behind the uniform rank gap that OpenAI (2026), The Tate conjecture for divisors in positive characteristic, uses (its Lemmas 5.3–5.5). §2.7 ties the cochain model to twisted sheaves on `μ_n`-gerbes, as in Lieblich (2008) on the period-index problem. This rests on the README's Summary and on both texts, which were read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"). Boards, the cochain model, the threshold and regular alphabets are carried by github.com/openai/math (declarations read), which meets the published, personal and importance tests. Field: algebraic geometry. The bridge's twisted modules rest on Lieblich, Compos. Math. 144 (2008), venue verified on the arXiv record. No cited author matches CBirkbeck.

## For the human reviewers

- **Licence.** AlgebraicModuliForArithmeticGeometry's new `HasBound` shares its name and notion (regular and dual regular at `b`) with OAI26lib CoherentSheaves/Bound.lean (Apache-2.0 per the sources manifest). Carriers and form differ: a `def` on `X.Modules` here, a `structure` with a vector-bundle field there.
