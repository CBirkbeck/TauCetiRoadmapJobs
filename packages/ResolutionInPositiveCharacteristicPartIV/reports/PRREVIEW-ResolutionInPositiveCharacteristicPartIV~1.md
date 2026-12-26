# Review of ResolutionInPositiveCharacteristicPartIV (pull request #9179 at e0c99e3)
**Verdict:** needs changes

**Summary.** One finding blocks the roadmap. The unipotent-descent headline in the opening Summary leaves out the hypothesis that the point is constant, and as written it is false. The layers, the Lean statements, the supplier citations, the PadicFunctionalAnalysis addition and the sampled locators raised no other finding. There are two small corrections and no format notes. One licence question is left to the human reviewers: the Lean file's declarations follow OAI26lib's.

## R01 (P2) — The Summary's unipotent-descent headline leaves out that the point is constant, and without that hypothesis it is false

The opening is where a mathematician first meets the headline theorems, and it should state each one with the hypotheses that the layers use. The bullet *Unipotent descent* (lines 29–32) ends: "hence a frame carrying a point with wound stabiliser into a subalgebra passing the additive test descends to it modulo constant frames". It does not say where the point lives. In 5.3(b), which this summarises, the point is `w ∈ k^ι`. In 5.3(a) it is `w ∈ C^ι` and the frame must be compatible. The source's docstring for `descendsModuloConstants` (OAI26lib, AR/UnipotentDescent.lean) likewise says "a constant point".

Read with a point of `R^ι`, the sentence fails. Let `k` be infinite of characteristic `p`, `R = k[X]` and `B = k`. By 4.1(a), `B` passes the additive test: `Σ_i P_i(x_i) ∈ k` forces `x` to be constant. Take the standard action of `U_2` with `ρ(0) = 1` and `ρ(1) = 0` (5.1, Checks).
- `w = (X, 1)` has wound stabiliser: a based path fixing it has `g₀₁·1 = 0`.
- `g = e₀₁(−X)` carries `w` to `(0, 1) ∈ B²`.
- For every constant frame `a`, `g·a⁻¹ = e₀₁(−X − a₀₁)` is not a frame over `k`.

Smallest repair: write "a frame carrying a point with coordinates in the ground field and with wound stabiliser into a subalgebra passing the additive test is a frame over it". Alternatively, keep "modulo constant frames" and say "a constant point".

## C01 — PadicFunctionalAnalysis §1.5 is also added, with other content, by two other open pull requests

#7833 (ArithmeticTensorProductFormulaPartIII) adds "1.5 Descent of max-norm distances" to PadicFunctionalAnalysis, and #8480 (ActivationOfProjectedProductsPartIII) adds "1.5 Distances for weighted max-norms". Whichever of the three merges second has to renumber its addition and its citations. In this roadmap those citations are:
- 8.2: the route of (v), its *Needs:* line and its status (lines 1609, 1616, 1631);
- the Layer 8 Dependencies (line 1696);
- the Conventions (lines 139–141);
- Scope and ownership (line 1830);
- the supplier contract (line 1981).

The generated merge-order block of the description lists #7833 and #8480 as revisions whose numbering this roadmap cites and which "must merge first". They are competing additions, not dependencies. If either one merges first, the shear section here moves to the next free id.

## C02 — Layer 9 and Scope and ownership cite Part III's named input in words, without its section

Filed §14(c) restated Part III's named statement. The README now carries it as a citation of its owner, which is right, but it gives no id: see the Layer 9 opening, lines 1703–1707, and Scope and ownership, lines 1842–1844. A reader therefore cannot find the statement. At the head of the pull request that adds ResolutionInPositiveCharacteristicPartIII, it is §4.2, the statement (AC)_k. Add "ResolutionInPositiveCharacteristicPartIII §4.2" in both places. These are prose, not a *Needs:* line.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 frame norm (and Lean `frameNorm`) | `g₀₁ = p⁻¹, g₁₂ = 1, g₀₂ = p⁻³`; `e₀₁(p⁻¹)e₁₂(p⁻¹)`; `n ≤ 1` | `p^(3/2)`; `p` against an entry maximum of `p²`; empty `⨆` is `0`, so `max 1 0 = 1` | Checks true; Lean junk value agrees | none |
| 3.1 distortion | `(0)`; `(1 + t)` with `p = 2` | `(0)`: distortion 1, not p-independent; `1 + (1 + t) = t`, so the ratio is `2` | Checks true, including `p = 2` | none |
| 3.3 (Lean `exists_isPBasis_hasDistortionLE_append`) | `m = 0`, `b < 1`; trivial norm; `(t + t²)` in `𝔽_p((t))` | `c = δ_e0` forces `b ≥ 1`; a dense set in the discrete topology is `F`; terms lie in the cosets `2^(−e)·2^(pℤ)` | holds; same hypotheses as `PMonomialBound.extend_mem` | none |
| 3.5(a)–(e) | `δ ≤ a·max(δ^p, r)` with `p = 2, 3`; source NormedLift and Perturbation | `aδ^p ≤ (aδ)δ < δ`, so `δ ≤ ar`; hypotheses match `dist_le_of_near`, `exists_contractive_perturbation(_over)`, `exists_tate_perturbation` | holds | none |
| 3.5(d) Check | `Y = t + T` over `𝔽_p((t))` | `(t+T)⁻¹ = Σ(−1)^m t^(−1−m)T^m`, coefficient norms `2^(m+1)` | Check true | none |
| 3.6 | `σ(y) = y + T`; constant map; `r = 0` | `r ≤ ‖y‖`; contractive at every radius; at `r = 0` only `m = 0` counts | holds; matches `exists_greatest`, `exists_boundary_rescaling` | none |
| 4.1(a),(b) | `(X^p, −X^p)` at `(X, X)`; `(X^p, aX^p)` over `k(a^(1/p))`, `p = 2, 3` | `0`; `a + a(−1)^p = 0` (p odd), `2a = 0` (`p = 2`); route of (b) checked step by step | hypotheses needed; matches `map_of_isPIndependent` | none |
| 4.2 | `x^p y − x y^p` over `𝔽_p`; `F_A = 1` for `X^p − X` | lines give `T^(p+1)(a^p b − ab^p) = 0`; `(T, T²)` gives `T^(p+2) − T^(2p+1) ≠ 0`; `1^p − 1 = 0` | Checks true; (b) is `eq_zero_of_anisotropic_presentation` | none |
| 4.3 (Lean) | `f = 0`; `f = xy`; `x^p + b^p y^p`, `b ≠ 0` | empty family presents `0`; values `= A`; `(−b)^p + b^p = 0`, `2b² = 0` | holds; `exists_anisotropicPresentation` (infinite `k`, finite `σ`) | none |
| 4.4(b) (Lean) | `U_2`, `χ = g₀₁`, `g₀₁^p`; zero character | `(g₀₁+h₀₁)^p = g₀₁^p + h₀₁^p`; `χ(1) = 2χ(1) = 0` | holds; Lean fields match `CharacterSplitting` | none |
| 5.3(a),(b) (Lean) | trivial `U_2` action; standard `U_2`, `w = (0,1)`, `g = e₀₁(r)` | `g·w = w` for all `r`; `g·w = (r, 1) ∈ B²` iff `r ∈ B` | holds; matches `descendsModuloConstants` | none |
| Summary, unipotent descent | `R = k[X]`, `B = k`, `w = (X, 1)`, `g = e₀₁(−X)` | wound; `g·w = (0, 1)`; `g·a⁻¹ = e₀₁(−X − a₀₁) ∉ U_2(k)` | false without a constant point | R01 |
| 5.4 | contractive map of fields; (c) with orthonormal `b` | `‖f(x)‖ ≤ ‖x‖` and `‖f(x⁻¹)‖ ≤ ‖x⁻¹‖` give isometry; distortion-1 units have p-independent residues | holds; matches `WoundStabilizer.map`, `WoundReduction.map` | none |
| 5.5(a) (Lean) | trivial action with `1 < ‖c‖ ≤ Δ`; `𝔽_p(s)((t)) ⊂ 𝔽_p(u)((t))`, `v = (u/t, 1/t)` | `frameNorm e₀₁(c) = ‖c‖`; `v₁^p − s v₂^p = 0` with `‖v_i‖ = 2` | hypotheses needed; matches `exists_norm_gap_of_residue_pBasis` | none |
| 5.6(b) (Lean) | `K = M`, `a = g`; `g = e₀₁(c)`, `‖c‖ = 1`, `a = 1` | ratio norm 1; `a/g` reduces to `e₀₁(−c̄) ≠ 1` | holds; matches `exists_integral_ratio` | none |
| 6.1 | constant motion; `f ↦ f(t + tT)` on `𝔽_p((t))` | displacement 0; `t⁻¹ ↦ t⁻¹Σ(−1)^m T^m`, every coefficient of norm 2 | Checks true; (a) via `dist = sup ‖a_m f‖/‖f‖` | none |
| 6.4 (Lean) | `F = 𝔽_p((t))` | the diagonal is onto (proper space), so `E = Ω ≅ F`, spherically complete, as diagonal stability requires | consistent; not closable in one tactic | none |
| 7.2 | Hahn `𝔽_p(s)((t^ℝ))`; `𝔽_p((t))` | `p = 1·p` with `m = n = 1`; `p = p·1` with `m = 0 < n = 1`, still defectless | all radii needed | none |
| 7.3 (Lean) | `σ = C(x^(p^e))`; `e = 0` | positive coefficients `0 ≤ c‖x‖^(p^e)`; `hmarker` holds iff the reduction is constant, as `‖μ‖ ≤ 1` | equivalent to `exists_strict_bound_of_frobenius_twist` | none |
| 8.1 | `n = d = r = 1`; `n = 2`, `g = e₀₁(c)` | `w = (−Y₁, 1)` has `w_∗ + w₁Y₁ = 0`; `(w₁, w₂) ↦ (w₁, w₂ − cw₁)` | Checks true; ranks match source `action` | none |
| 8.2 | `𝔽_p(t^p) ⊂ 𝔽_p(t)`; `𝔽_p(s) ⊂ 𝔽_p(s, t)` | basis `1, …, t^(p−1)` of size `p`; `t^(pf+e) = (t^f)^p t^e` and `pf + e ≤ pN` gives `f ≤ N` | holds; (iii), (v) match the source | none |
| 9.1, 9.2 (Lean props) | `n = 0`; spherically complete `F` with all radii | empty family p-independent, so (defect) fails; residue rank `= n` by 3.2(b) | consistent; `isEmpty`, `exists_potent_arc_of_residue_rank_lt` have the same hypotheses | none |
| PadicFunctionalAnalysis §1.5 | `((1,1),(1,1+p))` in `ℚ_p²` | `‖x₂ − x₁‖ = 1/p`; shear `(0, p)`: `max(‖a₁‖, ‖a₁+a₂p‖) ≥ max(‖a₁‖, ‖a₂p‖)` | 1-orthogonal; `C`-orthogonal is `IsTOrthogonalFamily K (1/C)` | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProfiniteCohomologyPartII §1.1 | yes (main) | yes | factorisation with Tau Ceti's group |
| 1.1 | ProfiniteCohomologyPartII §1.3 | yes (main) | yes | uses `UpperUnitriangularGroup.map` |
| 2.1 | RestrictedPowerSeries §0.1 | yes (main) | yes | restricted series subring |
| 2.1 | RestrictedPowerSeries §1.1 | yes (main) | yes | Gauss norm |
| 2.1 | RestrictedPowerSeries §3.3 | yes (main) | yes | reduction to polynomials |
| 2.1 | RestrictedPowerSeries §7.1 | yes (main) | yes | bounded series on the open disc |
| 2.2 | JetSchemesAndArcSpaces §0.2 | yes (main) | yes | infinite-order Hasse–Schmidt maps |
| 3.1 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | p-bases of fields |
| 3.1 | MetricUltraproductsOfNormedRings §6.5 | yes (open head) | yes | (a) valuation p-basis, (b) route |
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes (main) | yes | valuation p-bases |
| 3.2 | MetricUltraproductsOfNormedRings §5.4 | yes (open head) | yes | centre-nested equivalence |
| 3.2 | DefectOfValuedFields §2.3 | yes (main) | yes | maximal fields defectless (comparison) |
| 3.2 | DefectOfValuedFields §2.5 | yes (main) | yes | comparison |
| 4.1 | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | yes (main) | yes | p-polynomials additive |
| 4.1 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes (main) | yes | Tits' lemma (1)⇒(2), descent |
| 4.1 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | p-bases |
| 4.3 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes (main) | yes | shear step (2)⇒(3) |
| 5.2 | AdditivePolynomialsAndWoundUnipotentGroups §5.1 | yes (main) | yes | property (W), pointed form |
| 5.3 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes (main) | yes | Tits' lemma |
| 5.5 | MetricUltraproductsOfNormedRings §1.2 | yes (open head) | yes | reduced product norm |
| 5.5 | MetricUltraproductsOfNormedRings §2.1 | yes (open head) | yes | ring structure |
| 5.5 | AdditivePolynomialsAndWoundUnipotentGroups §6.5 | yes (main) | yes | hypersurface argument (comparison) |
| 5.5 | AdditivePolynomialsAndWoundUnipotentGroups §9.1 | yes (main) | yes | rescaled zero of principal part (comparison) |
| 6.1 | JetSchemesAndArcSpaces §0.2 | yes (main) | yes | Hasse–Schmidt |
| 6.1 | MetricUltraproductsOfNormedRings §6.4 | yes (open head) | yes | specialisation of polynomial norms |
| 6.2 | MetricUltraproductsOfNormedRings §2.4 | yes (open head) | yes | diagonal |
| 6.2 | MetricUltraproductsOfNormedRings §3.1 | yes (open head) | yes | `‖[x]‖ = lim_U ‖x_i‖` |
| 6.2 | MetricUltraproductsOfNormedRings §3.6 | yes (open head) | yes | finite part onto ultraproduct |
| 6.2 | MetricUltraproductsOfNormedRings §6.4 | yes (open head) | yes | (a), (b) |
| 6.2 | MetricUltraproductsOfNormedRings §6.5 | yes (open head) | yes | (d) p-bases pass |
| 6.3 | MetricUltraproductsOfNormedRings §5.3 | yes (open head) | yes | countable saturation (comparison) |
| 6.3 | MetricUltraproductsOfNormedRings §5.4 | yes (open head) | yes | centre-nested completeness |
| 6.4 | MetricUltraproductsOfNormedRings §2.4 | yes (open head) | yes | induced maps |
| 6.4 | MetricUltraproductsOfNormedRings §5.1 | yes (open head) | yes | diagonal choice |
| 6.4 | MetricUltraproductsOfNormedRings §5.5 | yes (open head) | yes | completeness of ultrapowers |
| 6.4 | MetricUltraproductsOfNormedRings §6.1 | yes (open head) | yes | algebraic closedness |
| 7.2 | DefectOfValuedFields §1.1 | yes (main) | yes | fundamental inequality |
| 7.2 | DefectOfValuedFields §2.1 | yes (main) | yes | inseparably defectless |
| 7.2 | DefectOfValuedFields §2.5 | yes (main) | yes | `[K:K^p] = (Γ:pΓ)[κ:κ^p]` criterion |
| 8.1 | AlgebraicModuliForArithmeticGeometry §1.3 | yes (main) | yes | Plücker minors (comparison) |
| 8.1 | GroebnerGeometry §5.2 | yes (main) | yes | maximal minors (comparison) |
| 8.2 | ResolutionInPositiveCharacteristicPartV §2.1 | yes (open head) | yes | Cartier coefficients, (a) |
| 8.2 | PadicFunctionalAnalysis §1.5 | yes (this pull request) | yes | (b) with `C = 1`; see C01 |
| 8.3 | ResolutionInPositiveCharacteristicPartV §2.1 | yes (open head) | yes | Cartier coefficients |

- Source locators checked against the text: the 15 sampled sections and 9.2 were read in 18 files of OAI26lib at commit 25d68c0 (FR/NormedLift, FR/AlmostOrthogonal, NA/BoundedSeries/Perturbation, NA/ContractiveRadius, NA/PotentArc, RT/AdditivePolynomial, RT/AnisotropicPresentation, UT/Character, AR/FrameAction, AR/UnipotentDescent, AR/WoundReduction, AR/DefectField, AR/StrictDisplacement, AR/Plucker, AR/MonomialGrid, AR/CartierFrame, AR/BasisDescent, AR/RationalPotency). The theorem, hypotheses and statement agree at every one of them.
- Library declarations opened at the pins: Tau Ceti `IsPBasis`, `IsPIndependent` (FieldTheory/Frobenius); `IsTOrthogonalFamily`, `IsTOrthogonalFamily.finCons`, `exists_isTOrthogonalFamily_span_image_Iio_eq`, `exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete`, `Submodule.exists_infDist_eq_dist_of_sphericallyComplete` (Analysis/Normed/Module/Bases); `SphericallyCompleteSpace`; `UpperUnitriangularGroup.map`; `isMaximal_unitBallIdeal`, `maximalIdeal_unitClosedBall`. In all, 23 README names exist. Neither pin has "defectless", which confirms that 7.2 cannot be stated.
- Cross-roadmap citations resolved: 44 *Needs:* items naming 12 roadmaps. Ten of those roadmaps are on main. MetricUltraproductsOfNormedRings and ResolutionInPositiveCharacteristicPartV were read at the heads of their pull requests, and PadicFunctionalAnalysis §1.5 at this head. Every item was found and states what the section uses.
- Automatic checks: all passed at this head. My own runs gave `depcheck: 142 roadmaps, 724 edges, 0 problem(s)` and `sections: 0 finding(s) against f4e66f83ce6e`; no supplier gap.
- Elaboration: `lake env lean` on `Suggested.lean` gives the 8 `sorry` warnings and nothing else. The one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `constructor <;> simp`, an explicit empty witness) closed none of the 8 theorems. I compared the elaborated signatures of all 31 declarations with the README statements: no binder is lost, and the only extra hypothesis is `[CharP L p]` in 5.5, which already follows from the other hypotheses.
- Filed text: 17 sections compared; departures: none.
- Downstream use: DE_p (9.1, `EmptinessOfDefectFields`), 9 clauses: prime `p` → Mathlib `Nat.Prime`; `Z` normed, ultrametric, complete, algebraically closed, characteristic `p` → `NormedField`, `IsUltrametricDist`, `CompleteSpace`, `IsAlgClosed`, `CharP`; the defect field → 7.1 `DefectField` (`PerfectRing`, `Subfield.topologicalClosure`, `TauCeti.IsPBasis`, the residue field of `Subring.unitClosedBall`, 6.1, 6.2, 6.3, `Subring.closure`); emptiness → `IsEmpty`.
- Downstream use: PA_p (9.2, `PotentArcTheorem`), 8 clauses: `F` complete, ultrametric, characteristic `p` → Mathlib classes; `k` perfect → `PerfectRing`; all radii → norm equation in `k`; `x` a p-basis → `TauCeti.IsPBasis`; `k(x)` dense → `Subfield.closure`, `Dense`; residue rank `< n` → `TauCeti.IsPIndependent` on the residue field (Conventions); potent arc of radius 1 → 6.1 `IsPotentArc`; one universe.
- Downstream use: the strict bound 7.3, used in ResolutionInPositiveCharacteristicPartVI Layer 10, 10 clauses: `Z` → Mathlib classes; the defect field → 7.1; complete `L` with `F ⊆ L ⊆ Ω` → `Subfield`, `CompleteSpace`; orthonormal `b` → `TauCeti.IsPBasis`, norm 1, 3.1 `HasDistortionLE` 1; `σ` into `B(L)` → `PowerSeries.HasGaussNorm.subring` (in Lean, coefficient bounds on `L⟦X⟧`); the constant term → `PowerSeries.constantCoeff`; Tate on the `t_i` → `PowerSeries.IsRestricted`; reduction at the markers → 2.1 (in Lean, coefficients of norm `< 1`); twisted reduction at the `b_i` → `residue`; the bound `c < 1` → coefficients of positive degree.

Overlap check: read ResolutionInPositiveCharacteristicPartVII, ResolutionInPositiveCharacteristicPartVI, MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristicPartII and ResolutionInPositiveCharacteristicPartIII (open; no roadmap on main is listed as closest). The distortion of a finite p-basis is shared with MetricUltraproductsOfNormedRings, whose §6.5 owns it and is cited; 3.1 and 3.5 extend it here and say they belong there. Part VII restates 3.5(b) and (c) as citations of this roadmap, which owns them. Nothing else is shared. By object search, potent arcs, diagonal data, wound reduction, anisotropic presentations and retract subgroups occur only in this roadmap and its consumers Parts VI and VII.

Source independence: 19 passages compared with 1 source, OAI26lib. They are its docstrings and statements at 3.3, 3.5, 3.6, 4.1–4.4, 5.3–5.6, 6.1, 7.1–7.3, 8.1, 8.2, 9.1, 9.2 and the Summary. The longest shared run is five words, forced by the terms ("point with wound stabiliser into"). OAI26lib has the largest share of the locators, being the only source: all 36 locator groups. Contents compared with OAI26lib's folder structure: independent. Layers 3 and 4 each draw on two folders, AR is divided among Layers 5, 7, 8 and 9, and the order follows the *Needs:* lines.

Research link: 9.1 and 9.2 are the steps from which the OpenAI collection's Lean library (OpenAI, 2026) derives the Abhyankar statement behind its log resolution in positive characteristic. That resolution is an input to function-field BSD in DivisorClassesOnSurfacesOverFiniteFields. 7.2 ties 9.2's hypothesis to inseparable defect (DefectOfValuedFields §2.5). This line rests on the README and the source files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics and importance tests: every headline and central notion is a declaration of github.com/openai/math, lean/OAI (unrefereed; 19 files read). Field: mathematics (normed fields of characteristic `p`). Personal mathematics: the source's owner is OpenAI, not the author CBirkbeck. Lowest rung: Tau Ceti's unitriangular group, bounded series and p-bases.

## Not verifiable

- I did not rebuild the OpenAI library. The statuses of 9.1 and 9.2 ("proved in OAI26lib") rest on reading `DefectField.isEmpty` and `exists_potent_arc_of_residue_rank_lt` at commit 25d68c0. Both have tactic proofs, and neither file contains `sorry`; I did not kernel-check their import closure.

## Source issues

- none

## For the human reviewers

- Licence: in `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartIV/Suggested.lean`, the names, fields and statements of `RetractSubgroup` (with `Character` and `Splitting`), `FrameAction`, `DiagonalDatum`, `DefectField`, `IsPotentArc`, `ClosedUnderAdditiveRoots` and `exists_strict_bound_of_frobenius_twist` follow OAI26lib (openai/math, Apache-2.0, copyright placeholder unfilled).
