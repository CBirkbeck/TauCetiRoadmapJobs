# Review of HeightsRationalPointsAndObstructions (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 256 changed lines since `8703658`. The thirteen added sections (5.9b.1–5.9b.2, 5.17a.1, 5.17c.1–5.17c.7, 5.17d.1, 5.17f.1–5.17f.2), the changed scope, supplier-contract and dependency sentences and the added references were read in full; they are word for word the text the previous review read, so the work of this round was to recompute the added statements on instances, to open every cited supplier section again at this head (`main` has been merged since), and to read five of the cited sources at their locators. No finding. One format note remains, not blocking; nothing is left for a human to decide.

## N01 — The code-font names of the added sections are proposed names that `Suggested.lean` does not declare

Examples: `projectiveCycleHeight_eq_chowSphericalHeight` (5.9b.1), `fekete_superadditive_error` (5.17d.1), `symmetricPower_maxSlope_bounds` (5.17f.2). A reader cannot tell a proposal from a declaration; a proposed name would be written in prose, or declared.

## Previous findings

- C01 — repaired: the description now reads "ArakelovGeometryAndAbelianHeights and HeightsRationalPointsAndObstructions (slopes of Hermitian vector bundles, heights; in the latter also Bergman kernels and their asymptotics and the change of metric in arithmetic intersection numbers)".
- N01 — not repaired: the proposed names remain in code font without a declaration (N01 above).

The previous review had no blocking finding. Between the head it read and this one the pull request's own change to the folder is the same text; the folder's other differences come from `main`.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.9b.1 | AlgebraicModuliForArithmeticGeometry §1.6 | yes | yes | Chow forms of effective cycles, multihomogeneous in `r+1` blocks, unique up to scalar |
| 5.9b.1 | DiophantineApproximationAndTranscendence §1.3a | yes | yes | `h_sph`, invariance under `K^×` (i), multiplicativity (ii) |
| 5.9b.1 | ComplexComparisonPartII C5.4 | yes | yes | integration over analytic cycles |
| 5.9b.2 | ArakelovGeometryAndAbelianHeights §§1.1, 1.2, 1.3, 1.5, 1.6 | yes | yes | hermitian bundles, quotient metrics, `deĝ`, additivity, finite extension |
| 5.9b.2 | AlgebraicModuliForArithmeticGeometry §1.1 | yes | yes | `P_S(E) = Proj Sym E` in the quotient convention, as the section uses it |
| 5.9b.2 | ComplexComparisonPartII C5.4 | yes | yes | `chernFubiniStudyIntersection` is stated inside C5.4 |
| 5.17a.1 | ComplexComparisonPartII C5.4 | yes | yes | integration over analytic cycles |
| 5.17c.1 | ComplexComparisonPartII C1.6 | yes | yes | `cartanSerreFiniteness` |
| 5.17c.2 | ComplexComparisonPartII C5.4a, C5.4b, C5.4f, C7.9, C7.13 | yes | yes | C7.9: closed in `L²`, separable, continuous evaluations, `Σ_k|σ_k(z)|² = sup`; C7.13 writes `H(Ω, mφ)` |
| 5.17c.3 | ComplexComparisonPartII C7.7 | yes | yes | Green function, `c_D(p)`, Ohsawa–Takegoshi with Błocki's constant; its disc value `c = 1/r` agrees with the Check |
| 5.17c.3 | ClassicalArithmeticCompletion §6.20 | yes | yes | `cr(Ω,p) = 1/|φ′(p)|` for the normalised Riemann map |
| 5.17c.5 | ComplexComparisonPartII C1.4 | yes | yes | `weightedDolbeaultEstimate` |
| 5.17c.6 | ComplexComparisonPartII C5.4f, C5.4g | yes | yes | singular metrics, curvature currents, multiplier ideals |
| 5.17c.7 | AlgebraicModuliForArithmeticGeometry §1.6 | yes | yes | `bigLineBundle` |
| 5.17c.7 | ComplexComparisonPartII C1.9, C5.4f, C7.16, C7.17, C7.18 | yes | yes | C5.4f (d) gives the direct implication with the same reading of big through C1.9; C7.18 generates `s`-jets |
| 5.17d.1 | ArakelovGeometryAndAbelianHeights §§1.12, 1A.3, 1A.4, 1A.5 | yes | yes | 1A.3 (vi) `−h_Ē(x) ≤ μ^_{n,max}`; 1A.4 maximum over an orthogonal sum; 1A.5 (b) |
| 5.17d.1 | BanachSpaceTheory B7.HermitianNorms | yes | yes | least-volume hermitian norm, factor `√n`, invariance under a conjugate-linear involution |
| 5.17d.1 | AlgebraicModuliForArithmeticGeometry §1.5 | yes | yes | `hilbertPolynomial` |
| 5.17f.1 | ArakelovGeometryAndAbelianHeights §§1.1, 1.2, 1.5a, 1.5b, 1.6a, 1.12, 1A.1, 1A.2, 1A.3, 1B.5 | yes | yes | 1A.1 `h_Ē = log H_Ξ`, `h_{Ē_V} = h_Ē`; 1A.2 (i); 1A.3 (iii), (vi); 1B.5 invariance of `μ^_{n,max}` |
| 5.17f.1 | DiophantineApproximationAndTranscendence §2.5 | yes | yes | `absoluteAdelicMinima` with Roy and Thunder's bound stands under the heading of §2.5 |
| 5.17f.2 | ArakelovGeometryAndAbelianHeights §§1.2, 1.2a, 1.5, 1.5a, 1.5b, 1.6a, 1A.1, 1A.2, 1A.3, 1A.4, 1A.5, 1B.5 | yes | yes | 1.2a (i), (iii), (iv), (v) with `Σ m!/α! = r^m`; 1A.1 `h(Sym^m φ) ≤ m·h(φ)`; 1.6a symmetric-power slope |
| Scope and ownership | ComplexComparisonPartII C7.9, C7.13; DiophantineApproximationAndTranscendence §2.5 | yes | yes | added clauses; the space `H(Ω, φ)` and the product of the minima are left to them |
| Scope and ownership | FiniteFlatGroupsAndIntegralPadicHodgeTheory; CrystallineCohomology §CR.4.7; ArakelovGeometryAndAbelianHeights §§1.8–1.10, 1.12–1.14; HeightsAndUnits; DiophantineApproximationAndTranscendence; SelmerIwasawaCohomology §2.12a; SubspaceTheorem §6.2; EtaleCohomologyFoundations; AffineMorseLefschetz | yes | yes | carried unchanged from the merge base on the changed line; ids exist |
| Exact supplier contracts | ClassicalArithmeticCompletion §§6.20, 7.23, 7.24, 7.42 | yes | yes | §6.20 added; the others carried unchanged |
| Exact supplier contracts | DiophantineApproximationAndTranscendence §§0.2–0.3, 1.3a, 1.5, 2.5, 2.8; HeightsAndUnits §§0.1, 1.1, 2.1 | yes | yes | §§1.3a and 2.5 added; the others carried unchanged |
| Exact supplier contracts | SchemeAndStackFoundations §§0.8–0.9, 1.13–1.17, 2.3, 2.11, 2.15, 2.22, 3.1–3.7; AlgebraicModuliForArithmeticGeometry §§1.1, 1.5, 1.6, 7.2–7.3, 7.6.1–7.6.1a, 9.4 | yes | yes | §§1.1, 1.5 and the use of 1.6 for Chow forms and `bigLineBundle` added |
| Exact supplier contracts | ComplexComparisonPartII C1.3, C1.4, C1.6, C1.9, C5.3, C5.4, C5.4a, C5.4b, C5.4f, C5.4g, C7.7, C7.9, C7.13, C7.16–C7.18, C3.2d.3, C6.2–C6.3 | yes | yes | the sentence on C7.9 repeats what C7.9 states |
| Exact supplier contracts | BanachSpaceTheory B7.HermitianNorms | yes | yes | added |
| Exact supplier contracts | ClassFieldTheory Layers 5, 10, 13; ArithmeticGaloisDuality R02.3, R02.3.2, R02.4, R02.4.4, D7.6; GlobalQuadraticForms Layer 5; StableReduction Layer 2; EtaleCohomologyFoundations §§0.7, 0.9, 0.10, F.0.2, F.2.2, F.2.6, F.7; AffineMorseLefschetz A5; IntegralLattices Layer 1; SuccessiveMinima 0.2.1, 1.11; GeometryOfNumbersAndQuadraticArithmetic §1.3.3; InverseGaloisAndArithmeticFundamentalGroups §2.4 | yes | yes | carried unchanged from the merge base on the changed line; ids exist |
| Number-field heights, arithmetic divisors and slopes | ArakelovGeometryAndAbelianHeights §§1.1–1.6, 1.2a, 1.5a, 1.5b, 1.6a, 1.8–1.10, 1A.1–1A.5, 1B.5 | yes | yes | the added sentences name what 5.9b.2, 5.17d.1, 5.17f.1 and 5.17f.2 use |
| Layer 5 Dependencies | AbelianSchemesAndArithmeticModuli §§A6.3–A6.5; JacobianChallenge Layer F; SchemeAndStackFoundations §§1.14, 5.1–5.6, 5.12 | yes | yes | carried unchanged; the added clause names contracts listed under the supplier contracts |

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 5.9b.1 `projectiveCycleHeight_eq_chowSphericalHeight` | `[1:1] ∈ ℙ¹_ℚ`; `ℙ¹ ⊂ ℙ¹` | Point: `½log2 = (½log2 − ½) + ½`. `ℙ¹`: `½ = −½ + (2/2)·1·1` | holds |
| 5.9b.1 `chowSphericalIntegral_hyperplaneSection` | `d = 0`, point `[a]`; `Y = ℙ¹`, `s = (1,0)` | Point: `log‖a‖ − ½H_n` both sides. `ℙ¹`: `−½ = −½ + ½ − ½` | holds |
| 5.9b.2 `projectiveSpaceHeight_hermitian` | `N = 1`, generator `u` | `|ξ(u)|/‖ξ‖^∨ = ‖u‖_σ`, height `−Σ_σ log‖u‖_σ/[K:ℚ] = deĝ_n(J̄)`, plus `0` | holds |
| 5.9b.2 `projectiveSpaceHeight_value` | `N = 1, 2, 3`; closed form | `0`, `½`, `5/4`; `Σ_{m<N} H_m = N·H_N − N`; `½ ≤ 0.693`, `5/4 ≤ 1.648` | holds |
| 5.17a.1 `arithmeticIntersection_changeMetric` | `d = 0`; `f = t`; `f = −t` on `r` factors of `Ō(1)` on `ℙ^{r−1}` | `deĝ` shifts by `Σ_σ f(σ)`; `[K:ℚ]·t·deg`; `−r·[K:ℚ]·t` since `c₁` is unchanged | holds |
| 5.17c.1 density of a measure | `O(n)` on `ℙ¹`; point mass, `dim H⁰ ≥ 2` | constant `n + 1`, integral `n + 1`; a section vanishing at the point has norm `0` | holds; hypothesis needed |
| 5.17c.2 weighted Bergman space | disc radius `r`; `O(k)` on `ℙ¹`, `k ≥ 0`, `k < 0` | `1/(πr²)` at centre; `k + 1`; `0` | holds |
| 5.17c.3 `suita_inequality` | disc radius `r` at centre | `c² = 1/r² = π·1/(πr²)` | equality, as stated |
| 5.17c.4 `bergmanDensity_localUpperBound` | Fock space on `ℂ`; unit disc; model integral | `n/π` against `c₁/dλ = 1/π`; `n⁻¹/(π(1−|z|²)²) → 0`; `π^d/∏λ_j` gives `∏λ_j/(π^d c)` | holds |
| 5.17c.5 `bergmanDensity_leadingOrder` | `O(1)` on `ℙ¹`, `dV = ω_FS` | `(n+1)/n → 1 = (c₁/1!)/dV` | holds |
| 5.17c.6 `bergmanDensity_singular_offAnalytic` | `S = ∅`, `dV = ω^d/d!` | `(c₁^d/d!)/(ω^d/d!) = c₁^d/ω^d`, the limit of 5.17c.5 | consistent |
| 5.17c.7 `big_iff_singularMetric` | `O(1)`, `O` on `ℙ¹`; `O(H+E)` on the blow-up of `ℙ²` | big and positive; not big; `L·E = 0 − 1 = −1`, `(H − δE) + (1+δ)E` | holds |
| 5.17d.1 `maxSlope_firstMinimum` | `ℤ`; `O_K`, `K = ℚ(i)`; right inequality by Jensen | `0 ≤ 0 ≤ 0`; `−log 2 ≤ −½log2 ≤ −½log2`; `−(1/n)Σ log‖s‖_σ ≥ −½log Σ‖s‖²_σ + ½log n` | holds |
| 5.17d.1 Check on `ℙ¹_ℤ` | monomial norms, `n → ∞` | `k!(n−k)!/(n+1)!`; slope `½log((n+1)·binom(n,k))`; limit `½log 2` | holds |
| 5.17d.1 `fekete_superadditive_error` | statement against Chen, Corollary 3.2 | same hypotheses: `n_0`, `l ≥ 2`, `f(n)/n → 0`, `a_n ≤ αn` | agrees |
| 5.17f.1 `absoluteSiegel_harmonic`, `firstAbsoluteMinimum_maxSlope` | rank one; `ℤ²`; `ℤ ⊕ (ℤ, e^(−c)|·|)` | equalities; `1 ≤ 1 ≤ e^{1/4} ≈ 1.284 ≤ 1.414`; `λ^abs = e^{−c}`, `μ̂_max = c`, `μ̂ = c/2` gives `e^{−c/2} < 1` | holds; `μ̂_max` needed below |
| 5.17f.1 route, height of `ℙ(E_K)` | 5.9b.2 with `J̄ = Ē^∨`, `N = r` | `−r·μ̂ + (r/2)(H_r − 1) = r·(−μ̂ + ½(H_r − 1))`; after the shift `−r·[K:ℚ]·η < 0` | holds |
| 5.17f.2 `symmetricPower_maxSlope_bounds` | `ℓ = 0`; rank one; `Sym²ℤ²` | `0 ≤ 0 ≤ 0`; equalities; `0 ≤ ½log2 ≤ 8·log 2` | holds |
| 5.17f.2 `absoluteSiegel_basis` and the collected constant | general `r` | `Σe_i ≤ r·h = −deĝ_n + (r/2)(H_r − 1)`; codimension `r−j+1`; `½ + ½ + (r−1)/2 + r/2 = r + ½ ≤ 2r` | holds |

- Source locators checked against the text this round: 9, in five sources (gaudronremond2013 lines 322–353: Théorème 3.1 and Lemme 3.2 with its proof; chen2010 lines 668–674, 2265–2270, 2332, 2396–2397; hsiaomarinescu2014 lines 405–413; berman2004 line 104; bbwn2011 lines 137–150).
- Seeded sample: one of the fifteen targets lies in the change. 5.17f.1: supported (gaudronremond2013 lines 326–353 have both displays, the constant `(H_n − 1)/2` and the two steps of the route). The other fourteen lie in untouched text; of these the change relies on 5.9b, 5.17a, 5.17b, 5.17c and 5.17f, whose definitions and named results (`projectiveCycleHeight`, `arithmeticIntersection`, `adelicIntersection_uniformBound`, `bergmanDensity_uniform`, `successiveMinima_inequality`, `pointwiseNonnegative_cycleNonnegative`) were read and are used with their stated normalisations. The README flags no locator as unverified.
- Cross-roadmap citations resolved at this head: every row of the table above; none of the six roadmaps the added sections cite names this roadmap.
- Record: no heading, layer, item or Lean declaration of the README at the merge base is removed or retitled; 13 headings are added, each under a new id; `Suggested.lean` is unchanged.
- Dependency check: `depcheck: 37 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `declaration uses sorry` warnings and no error. The file is unchanged by the pull request, so the signature comparison and the one-tactic probe were not repeated.
- Automatic checks: the worker's run passed every check.
- Pull request text: the sentences about this roadmap (the list of the largest additions, BanachSpaceTheory as a new supplier for §5.17d.1, §5.9b.1 as the general theorem behind ChowFormsAndHeightsOfSubvarieties 6.1) agree with the head. The other open pull requests that touch this pull request conflict in other folders only, and the ids two pull requests both add lie in other roadmaps.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeights and SingularHermitianMetricsAndL2Methods; nothing shared. The space `H(Ω, φ)` and the Ohsawa–Takegoshi theorem are owned by ComplexComparisonPartII (C7.9, C7.7) and cited here; the product of the absolute minima by DiophantineApproximationAndTranscendence §2.5 and cited here; the roadmaps of the RiemannHypothesisForDirichletLFunctions family that speak of Bergman densities cite §§5.17c.1–5.17c.7.

Source independence: 6 passages compared with 5 sources, none shared beyond formulas and hypotheses that can be written one way only (changed passages only); largest share of the added locators chen2010, 8 of about 45; contents not compared, since no layer is added, removed or reordered. Not read: bgs1994, philippon1991, Soulé 1991, Bost–Künnemann, Zhang 1995, Demailly's texts.

Research link: §§5.9b.1–5.17f.2 state the slope-method and Bergman-kernel theorems of Zhang 1995, Bost 2001, Gaudron 2008, Chen 2010, Gaudron–Rémond 2013, Berman 2004 and Hsiao–Marinescu 2014, which the README's finiteness route (Zhang's successive minima, Bogomolov, Vojta–Rémond) uses. Rests on the README's sections and the sources read.

## Not verifiable

- bgs1994 (5.9b.1, 5.9b.2, 5.17a.1) and philippon1991 (5.9b.1): not readable legally; the identities were recomputed on the instances of the table instead.
- Soulé 1991, Bost–Künnemann 2010, Zhang 1995, Błocki 2013, Suita 1972, Guan–Zhou 2015, Tian 1990, Zelditch 1998, Catlin 1999, Kobayashi 1959, Aronszajn 1950, Demailly's three texts, Bost 1996 and 2001, Chambert-Loir 2011: not fetched in this review.
- gaudron2008 (5.17f.2): the cached text is an OCR in which the statement of Théorème 7.1 is not legible; its proof (lines 2142–2146) has the lower bound by Lemme 7.3 as the route says, and the upper bound was recomputed.
- sombra2005 §3 (the bound `(N/2)·log N` of 5.9b.2): the OCR's formulas are not legible; the bound follows from the stated value and `H_N ≤ 1 + log N`.

## Source issues

- **Misprint** in chen2010 at Proposition 9.6, p. 39 (arXiv:0706.2649v1): the source says the middle term is minus half the logarithm of a supremum, over nonzero sections, of the sum of squared norms; it should be the infimum of that sum (equivalently the supremum of minus half its logarithm); affects nothing.

## For the human reviewers

- none
