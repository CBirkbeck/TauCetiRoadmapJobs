# Review of RankGapsOnThickCrosses (pull request #7685 at 2ce376f)
**Verdict:** accepted

**Summary.** Accepted, with no blocking findings. The source sample and computed examples support the stated conventions and headline results, and the module, dependency check and section check pass. Three small corrections remain, with no format notes; the external formalisation has not been compiled in this review.

## C01 — Four supplier section numbers collide with other additions

The second to merge must renumber its addition and its citations. In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, #4629 uses §§0.32–0.34 for G-rings under strict henselisation, universal injectivity at closed points and weak normality (lines 2662, 2680, 2706); #7690 uses §0.32 for local rings of flat monomorphisms (line 2661); #7673 uses §2.26 for the ℓ-adic Kummer sequence (line 6696). This head uses those ids for direct images, diagonals, Frobenius and integral étale direct images. Update the citations throughout the four affected folders when their additions are renumbered. The description already places #4629 and #7673 first; include #7690 in that coordination.

## C02 — Three supplier Needs clauses request whole layers for specific inputs

AlgebraicModuliForArithmeticGeometry §1.8, line 991, and §1.10, line 1102, and HeightsRationalPointsAndObstructions §2.30, line 1439, still cite “SchemeAndStackFoundations Layer 0” for the direct-image input. The first two routes and the last statement identify §0.32. Section 1.10 additionally requests Layer 2 for the divisor sequence supplied by §2.28. Using those section citations would avoid making these inputs depend on unrelated sections of the layers. Follow any renumbering in C01.

## C03 — The description omits the supplier's Lean additions

The description says “nothing else in those folders changes”. But `TauCetiRoadmap/AlgebraicModuliForArithmeticGeometry/Suggested.lean` gains 124 lines: five imports, two definitions and five theorems for §1.8. Replace that sentence with: “The supplier READMEs gain new sections; AlgebraicModuliForArithmeticGeometry's Suggested.lean also gains two definitions, five theorem signatures and five imports for §1.8.”

## Verified sound

Previous review: identical head; no R-findings to repair. C01 (“§§0.32, 0.33, 0.34 and 2.26 are also added”) remains, with #7690 now also verified. C02 (“Three Needs lines … cite a whole … layer”) remains at the quoted clauses. C03 (“nothing else in those folders changes”) remains in the description. No repair is claimed for unchanged text.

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
| 3.1 Regularity applied | empty product on an elliptic curve | H¹(O)=k ≠ 0, so O has no bound 0; empty-product formula would demand 0 | holds with nonempty index | none |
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

| 1.4 Frobenius | characteristic 2, smooth surface, e=0,1 | rank 1,4; maximal ideal maps to itself, then its square | holds | none |
| 2.3 Neutral bundles | rank 0; rank 1 with frame e | empty matrix gives rank 0; d₁(se)=d₀(se) gives sections of M | holds | none |
| 2.4 Classes | empty scheme, indices 1 and 2 | matrices isomorphic; recorded ranks 1 ≠ 2 | holds | none |
| 2.9 Looms | q=2, weights (1,−1,−1) | exponent 2−1−1=0; charge g⁰=1 | holds | none |
| 2.10 Point systems | separably closed field, singleton point | complex differentials 0,id,0,id; H⁰=k×, H²=0 | holds | none |
| 4.1 Regularisation | row of n² weights ±1 | a−(n²−a)=2a−n² on both sides | holds | none |
| 6.1 Evaluation | O(1) on ℙ¹, target O | Hom(O(1),O)=0; Hom(k²,k) has dimension 2 | fails as intended | none |

- Source sample: all 15 named sections read against the cited OAI26lib definitions/statements, with LIE08 Definitions 2.2.1.6, 3.1.1.1, Remark 3.1.1.2 and Lemma 3.1.1.12 for the bridge; direct-image arguments in Lemma 3.1.3.5 and Proposition 4.1.1.1; Stacks tags 04C2, 04FZ, 03QP. OAI26TCD Lemmas 5.3–5.5 and display (5.2), printed pp.26–28, are counterparts, not proofs of these different statements.
- Pinned library witnesses: TauCeti/Algebra/CrossedProduct/Comparison.lean:274, `brauerCohomologyEquiv`; TauCeti/LinearAlgebra/Matrix/Rank.lean:330, `rank_le_iff_forall_det_submatrix_eq_zero`; TauCeti/Topology/Sheaves/Godement/Basic.lean:250, `godement`, on topological spaces. No algebraic-geometric Godement or twisted-module carrier was found by object search in the pinned algebraic-geometry directories.
- Headlines: bridge, rank-one threshold, regular alphabets; the barrier is also named in the Lean docstring. All require the missing étale cochain or twisted-bundle carriers. The empty module has zero declarations to probe with one tactic or `#check`; the extracted word “sheaf” is prose, not a declaration.
- Automatic checks: worker reports all passed, including targeted build and supplier-gap check; independent `lake env lean` exited 0 without output. No automatic failure was set aside. Metadata has `topic = "math.AG"` and `core = true`; the outside-folder diff excluding the four named folders is empty.
- Dependency check: `depcheck: 69 roadmaps, 253 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Record and fingerprints: new folder at the merge base; no existing unit removed and no changed fingerprint unit reported for this folder.
- Filed text: none found.

Overlap check: read TwistedBundlesAndHermitianPencils and PressureLawsAndTaggedPackets, the two names in the closest-roadmap lists; the main and by-results lists are empty. No shared owned object: the former owns ℓ-adic Kummer and Brauer-eigenvector theory, the latter analytic zeta-function estimates. The étale Godement input belongs to SchemeAndStackFoundations §2.27, regularity to AlgebraicModuliForArithmeticGeometry §1.8, and weighted twisted modules to HeightsRationalPointsAndObstructions §2.6a. The cochain presentation and its comparisons belong here.

Downstream use: bridge, 8 clauses: cochain rings → §2.1 and SchemeAndStackFoundations §2.27; curvature → §2.2; banded gerbe and class → §2.7(i), AlgebraicModuliForArithmeticGeometry §§4.1–4.3, 4.20; weight and constant rank → §2.7(ii), HeightsRationalPointsAndObstructions §2.6a; direct image → §2.5 and its §2.30; generic line → §2.2; field comparison → SchemeAndStackFoundations §2.15 and `TauCeti.brauerCohomologyEquiv`; sign → §2.7's inverted-band root-gerbe Check.

Downstream use: threshold, 6 clauses: proper integral Cohen–Macaulay X and integral Cartier D → §5.1; opposite charges and product → §2.3; bounds → §2.6 and AlgebraicModuliForArithmeticGeometry §1.8; negative vanishing → its §1.9; thickening filtration → SchemeAndStackFoundations §2.28; rank-one conclusion and generic line → §5.1 and §2.2. The matrix equality is explicit in §5.1 and both nonzero-section hypotheses are present.

Downstream use: regular alphabets, 6 clauses: board → §§1.2–1.4; level and badness → §2.8; finite-range alphabet and row → §4.1; Frobenius direct image → §1.4 and SchemeAndStackFoundations §0.34; batch and balanced weights → §2.9; uniform n₀ before alphabet, then sufficiently large e → §§4.1–4.2 and §3.3 compression.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SchemeAndStackFoundations §0.9 | yes | yes | spreading out of finite-presentation data |
| 1.4 | SchemeAndStackFoundations §0.29 | yes | yes | relative Frobenius rank; absolute Frobenius a universal homeomorphism |
| 2.5 | SchemeAndStackFoundations §0.32 | yes, added here | yes | fibres, affine projection formula, rank, `ω_f` |
| 6.2 | SchemeAndStackFoundations §0.32 | yes, added here | yes | fibres, affine projection formula, rank, `ω_f` |
| 6.3 | SchemeAndStackFoundations §0.32 | yes, added here | yes | fibres, affine projection formula, rank, `ω_f` |
| 3.2 | SchemeAndStackFoundations §0.33 | yes, added here | yes | diagonal a surjective closed immersion with nilpotent ideal |
| 1.4 | SchemeAndStackFoundations §0.34 | yes, added here | yes | (a)–(e), the cartesian square (b) used in 4.2 |
| 4.1 | SchemeAndStackFoundations §0.34 | yes, added here | yes | (a)–(e), the cartesian square (b) used in 4.2 |
| 4.2 | SchemeAndStackFoundations §0.34 | yes, added here | yes | (a)–(e), the cartesian square (b) used in 4.2 |
| 6.2 | SchemeAndStackFoundations §0.34 | yes, added here | yes | (a)–(e), the cartesian square (b) used in 4.2 |
| 6.3 | SchemeAndStackFoundations §0.34 | yes, added here | yes | (a)–(e), the cartesian square (b) used in 4.2 |
| 1.5 | SchemeAndStackFoundations §2.5 | yes | yes | Godement on spaces, `noetherianSpace_vanishing` |
| 7.2 | SchemeAndStackFoundations §2.5 | yes | yes | Godement on spaces, `noetherianSpace_vanishing` |
| 6.2 | SchemeAndStackFoundations §2.6 | yes | yes | Serre vanishing, finiteness on proper schemes |
| 2.7 | SchemeAndStackFoundations §2.3 | yes | yes | torsors and their classes |
| Convention (iii) | SchemeAndStackFoundations §2.11 | yes | yes | `finite_pushforward_exact`, integral base change |
| 2.7 | SchemeAndStackFoundations §2.15 | yes | yes | `etale_galois_comparison` |
| 2.5 | SchemeAndStackFoundations §2.26 | yes, added here | yes | exactness, lifts, finite stalk formula, counit |
| 2.8 | SchemeAndStackFoundations §2.26 | yes, added here | yes | exactness, lifts, finite stalk formula, counit |
| 2.1 | SchemeAndStackFoundations §2.27 | yes, added here | yes | resolution, δ-functor isomorphism, local triviality, point systems |
| 2.3 | SchemeAndStackFoundations §2.27 | yes, added here | yes | resolution, δ-functor isomorphism, local triviality, point systems |
| 2.7 | SchemeAndStackFoundations §2.27 | yes, added here | yes | resolution, δ-functor isomorphism, local triviality, point systems |
| 2.10 | SchemeAndStackFoundations §2.27 | yes, added here | yes | resolution, δ-functor isomorphism, local triviality, point systems |
| 2.2 | SchemeAndStackFoundations §2.27 | yes, added here | yes | exactness of the Godement complex of `𝔾_m` (cocycles of `C²` are local curvatures), functorial pull-back, `H¹(X, 𝔾_m)` in the Check |
| 3.2 | SchemeAndStackFoundations §2.28 | yes, added here | yes | divisor sequence, filtration, `χ` along nilpotent ideal |
| 5.1 | SchemeAndStackFoundations §2.28 | yes, added here | yes | divisor sequence, filtration, `χ` along nilpotent ideal |
| 5.2 | SchemeAndStackFoundations §2.28 | yes, added here | yes | divisor sequence, filtration, `χ` along nilpotent ideal |
| 6.3 | SchemeAndStackFoundations §2.28 | yes, added here | yes | divisor sequence, filtration, `χ` along nilpotent ideal |
| 7.2 | SchemeAndStackFoundations §2.28 | yes, added here | yes | divisor sequence, filtration, `χ` along nilpotent ideal |
| 7.2 | SchemeAndStackFoundations §2.29 | yes, added here | yes | top cohomology, `χ` under injections, generic bijections |
| 2.6 | AlgebraicModuliForArithmeticGeometry §1.8 | yes, added here | yes | (b)–(e) and iterates, constants independent of rank |
| 3.1 | AlgebraicModuliForArithmeticGeometry §1.8 | yes, added here | yes | (b)–(e) and iterates, constants independent of rank |
| 5.1 | AlgebraicModuliForArithmeticGeometry §1.8 | yes, added here | yes | (b)–(e) and iterates, constants independent of rank |
| 6.2 | AlgebraicModuliForArithmeticGeometry §1.8 | yes, added here | yes | (b)–(e) and iterates, constants independent of rank |
| 5.1 | AlgebraicModuliForArithmeticGeometry §1.9 | yes, added here | yes | `i < e`, `n ≤ −(b + C)`, dual's regularity |
| 5.2 | AlgebraicModuliForArithmeticGeometry §1.9 | yes, added here | yes | `i < e`, `n ≤ −(b + C)`, dual's regularity |
| 6.3 | AlgebraicModuliForArithmeticGeometry §1.9 | yes, added here | yes | `i < e`, `n ≤ −(b + C)`, dual's regularity |
| 7.2 | AlgebraicModuliForArithmeticGeometry §1.9 | yes, added here | yes | `i < e`, `n ≤ −(b + C)`, dual's regularity |
| 6.3 | AlgebraicModuliForArithmeticGeometry §1.10 | yes, added here | yes | (a)–(c), `m₀` chosen before `M` |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.1 | yes | yes | gerbes |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.2 | yes | yes | bandings |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.3 | yes | yes | neutralisations |
| 2.7 | AlgebraicModuliForArithmeticGeometry §4.20 | yes | yes | class in `H²`; root gerbe of `O(1)` has class 1 mod `n` |
| 2.8 | EtaleCohomologyFoundations §F.0.4 | yes | yes | topological invariance including cohomology |
| 2.7 | HeightsRationalPointsAndObstructions §2.6a | yes | yes | weight-`i` modules, pull-back, tensor, dual |
| 2.7 | HeightsRationalPointsAndObstructions §2.30 | yes, added here | yes | weight kept, rank `d·r`, projection formula, base change |
| 1.4 | JacobianChallengePartII §0.0 | yes | yes | finite-stage descent of invertible sheaves, maps, equalities |

## Not verifiable

- OAI26lib was read at the cited commit, not compiled; closed external proof terms were not independently kernel-checked.
- LIE08 numbering was read in the cached arXiv v4 text; the published text was not compared line by line. Its venue was verified on the publisher's record.
- Source reading sampled declarations and proof passages; it did not audit every dependency of the external formal library.

## Source issues

- none

Source independence: 20 selected passages compared across OAI26lib, LIE08 and OAI26TCD, including the cochain definitions, threshold route, supply, correction and Lean docstring; no copying beyond mathematical formulas and standard terms identified. OAI26lib occurs in all 28 numbered sections' Locator paragraphs and is the dominant source. Its folder structure and OAI26TCD's contents were compared: the layering is justified by the dependencies from bounds through compression, threshold, supply and comparison, rather than a reproduction of the manuscript's sections.

Research link: the README connects the threshold and supply machinery to the proposed rank gap and surface Tate programme; OAI26TCD §§5.1–5.3 contains its manuscript counterparts. The bridge connects to Lieblich's twisted-sheaf treatment of the period-index problem, Compositio Mathematica 144 (2008), 1–31, verified on the [publisher's record](https://www.cambridge.org/core/journals/compositio-mathematica/article/twisted-sheaves-and-the-periodindex-problem/37FEECA08722B5BF91AA247D95E71B6E).

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by…”). Boards, the cochain model, the threshold and regular alphabets are carried by github.com/openai/math (declarations read), which meets the published, personal and importance tests. Field: algebraic geometry. The bridge's twisted modules rest on Lieblich, Compos. Math. 144 (2008), venue verified on the publisher's record. No cited author matches CBirkbeck.

## For the human reviewers

- none.
