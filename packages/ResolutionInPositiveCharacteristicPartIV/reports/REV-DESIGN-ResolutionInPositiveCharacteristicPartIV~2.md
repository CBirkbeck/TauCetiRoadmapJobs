<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42216#issuecomment-8074744153 -->
Review (claude) of 0b96e7b

Verdict: accepted

**Source independence:** 13 passages compared with 1 source (the module and declaration docstrings of OAI26lib beside the README's wording in 2.2, 3.4, 3.5, 4.4, 5.6, 6.1, 6.2, 6.4, 7.1, 8.1, 8.2, 8.3 and 9.1), none shared beyond the four words "not necessarily a homomorphism"; largest share OAI26lib, the only source, with every locator; contents compared with the folder structure of OAI26lib: independent (Layers 3 and 4 each draw on two folders, and one folder is divided among Layers 5, 7, 8 and 9).

**Research link:** 9.2 is the potent-arc statement from which the Lean development of the OpenAI collection (OpenAI, 2026) derives the Abhyankar property of log valuations used in its log resolution in positive characteristic; 7.2 ties its hypothesis to inseparable defect as in DefectOfValuedFields §2.5. Rests on the README and on the OAI26lib files read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics, personal-mathematics and importance tests: every headline and central notion is carried by the Lean library of the OpenAI collection (unrefereed; 22 files read). Field: valued fields and algebraic geometry, mathematics. Contact with the pins: unitriangular groups, bounded series, p-bases and spherical completeness are Tau Ceti's.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: the one finding of the first round (the Cartier coefficients were neither defined nor cited) is repaired, and nothing I computed or read this round makes a stated result false or unsupported. All fifteen sampled sections were read against the source files at their locators and agree with them, hypotheses included; the dependency check and the section check are clean. There are three small corrections and three format notes, none blocking.

## The finding of the first round

**F01 (P2), Cartier coefficients neither defined nor cited: repaired.** The Conventions now read "For a finite p-basis `x` the *Cartier coefficients* are those of ResolutionInPositiveCharacteristicPartV §2.1: `C_e(y)` is the `p`-th root of the coordinate of `y` at `x^e` in the basis of p-monomials over `F^p`, so that `y = Σ_e C_e(y)^p·x^e`; each `C_e` is additive, with `C_e(c^p·y) = c·C_e(y)`", and 8.2(ii) reads "The Cartier coefficients `C_e` of the p-basis `r` (Conventions, from ResolutionInPositiveCharacteristicPartV §2.1: `y = Σ_e C_e(y)^p·r^e`) map `W_D(pN)` into `W_D(N)`". I opened ResolutionInPositiveCharacteristicPartV §2.1 at the head of the open pull request that adds it: it defines `C_e(f)` as the p-th root of the coordinate, and its clause (a) has additivity, `C_e(a^p·f) = a·C_e(f)` and `C_e(x^(e′)) = δ`. The `*Needs:*` lines of 8.2 and 8.3, the Dependencies of Layer 8, the Scope and a new contract subsection all cite it. The source agrees with the reading: `IsPBasis.coeff` in FR/PBasis.lean is the inverse of `pSum`, and `pSum` raises its coefficients to the p-th power (OAI26lib, FR/PBasis.lean: pSum, IsPBasis.coeff). On the first round's instance, `D = 𝔽_p(s) ⊆ L = 𝔽_p(s, t)`, `y = s·t^p`: `C_(1,0)(y) = t ∈ W_D(1)`, as (ii) asks.

The pattern (a term used in a statement with neither a definition nor an owner) was looked for in the rest of the text: coarse reduction, based paths, wound stabiliser, descent diagram, frame action, window, powered coordinates, marks, potent extension and diagonal datum are each defined where first used; valuation p-bases, property (W), Hasse–Schmidt derivations, specialisation of polynomial norms and centre-nested completeness are cited. One term of a route, not of a statement, is left (N02).

The small corrections and notes of the first round: C01, C02, C04, C05, C06, C07, N01, N02, N03, N04 are applied as its repair report says (I read each passage). C03 is applied in the README and the plan; the manifest still carries the old id (C03 below).

## C01 — The remark that the definition of a defect field "does not ask that `Z` have characteristic `p`" is at odds with the carrier the Conventions name.

The status line of 7.2 says "The definition in 7.1 does not ask that `Z` have characteristic `p`; the statement does", and 7.1(b), (c), 8.3 and the Summary add "if `Z` has characteristic `p`" as a hypothesis. But the definition asks that `(t_i)` be a p-basis of `F`, and the Conventions define p-bases for a field of characteristic `p`, as Tau Ceti `TauCeti.IsPBasis`, whose signature at the pin is `IsPBasis (p : ℕ) [Fact p.Prime] {k : Type*} [Field k] [ExpChar k p]` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`). So a defect field in the sense of this README exists only when `F`, hence `Z`, has characteristic `p`, and an implementer who follows the remark cannot write the structure against the named carrier. The remark describes the source's structure, whose p-sums are defined over any commutative ring. No stated result changes. Say instead that the p-basis clause forces characteristic `p` on `Z` with the carriers used here (the source's own structure does not ask it), so that the hypothesis "of characteristic `p`" in 7.1(b), (c), 7.2 and 8.3 is a reminder; the first Check of 7.1 (no defect field of p-degree `0`) uses it, since it needs the empty family of `κ_F` to be p-independent.

## C02 — The closedness step in the route of 7.1(c) names a source declaration where a pinned one provides it.

The route of 7.1(c) says the p-sums form "a finite-dimensional space over the complete field `D̂^p`, hence closed (OAI26lib, FR/Completion.lean: isClosed_range_pSum)". A declaration of the source is a locator, not something an implementer can use; the fact is Mathlib's `Submodule.isClosed_of_finiteDimensional` (`Mathlib/Topology/Algebra/Module/FiniteDimension.lean`), which applies because `D̂^p` is complete and nontrivially normed (`k` has all radii). Name it in the route and under "From Mathlib", as 3.1(c) already does for the continuity of coordinates.

## C03 — The manifest still names the id `§1.5` that the README no longer uses.

After the first round the README cites the planned section of PadicFunctionalAnalysis by its layer and title everywhere, because two open pull requests each add a `1.5` to that layer. The last entry of `cited_for` in `packages/ResolutionInPositiveCharacteristicPartIV/sources.toml` still reads "PadicFunctionalAnalysis §1.5 (added)". Write it as the README does ("PadicFunctionalAnalysis Layer 1, shear form of orthogonalisation (added)").

## N01 — Three Checks cite sections of MetricUltraproductsOfNormedRings that their `*Needs:*` lines and Dependencies do not list.

The Checks of 6.2 use §§3.7 and 5.5, and the Check of 6.4 uses §§3.7 and 6.3(a). Mark them in the Dependencies of Layer 6 as used by the Checks only, as was done for the second Check of 9.2.

## N02 — "Cartier supports" in the route of 8.2(i) is not defined.

The sentence "a large power of `p` separates the Cartier supports of distinct reduced monomials" would read without a new term as: for a large power `q` of `p`, distinct reduced monomials have nonzero coordinates at different `q`-monomials of `r` over `L^q`.

## N03 — The plan's entry for the shear form names two pull requests by number.

The `detail` of the first `gaps` entry of `design/plan.json` identifies the two open additions of a `1.5` by pull-request number; the names of the roadmaps that add them (ArithmeticTensorProductFormulaPartIII, ActivationOfProjectedProductsPartIII), which it also gives, suffice.

## Verified sound

**Adversarial table** (the sampled targets, the headlines, every passage the repair changed, and the sections the first round had no row for).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions, Cartier coefficients (repaired) | `𝔽_p(t)`, `x = (t)`, `y = t^(p+1)`; `y = s·t^p` in `𝔽_p(s, t)`, `x = (s, t)`; empty p-basis of a perfect field | `C_1 = t`, others `0`, `Σ C_e^p x^e = t^p·t`; `C_(1,0) = t`; `C_∅(y) = y^(1/p)` | agrees with ResolutionInPositiveCharacteristicPartV §2.1(a) and with the source's `coeff` | none |
| 1.1 frames | `e₀₁(a)e₁₂(b)` and `e₁₂(b)e₀₁(a)` in `U_3` | corner `ab` against `0`; commutator `e₀₂(ab)` | holds | none |
| 1.3 reduction | `e₀₁(p⁻¹)`, `e₀₁(1 − p⁻¹)` over `ℚ_p` | `‖1 − p⁻¹‖ = p > 1`, both reduce to `1`, product `e₀₁(1)` reduces to `e₀₁(1)` | Check true; multiplicativity needs integrality | none |
| 2.2 motions | `f ↦ f(t + tT)` on `𝔽_p((t))`; `f ↦ f(s + T, t)` on `𝔽_p(s)((t))`; integral `x` with `dist < 1` | coefficient of `T^m` is `Σ a_i·C(i, m)·t^i`, norm `≤ ‖f‖`, `‖σ(t) − t‖ = ‖t‖`; Hasse derivatives of `a_i(s)` have trivial norm `≤ 1`, `red(σ(s)) = s + T`; `‖σ(x) − x‖ < 1` | both Checks true; statement holds | none |
| 3.1 distortion | empty family; `(0)`; `(1 + t)`; trivial norm | `‖c^p‖ ≤ a‖c^p‖`, distortion `1`; terms `e ≥ 1` vanish, distortion `1`, not p-independent; p-sum `1 − (1 + t)` of norm `1/2` against a term of norm `1`; nonzero p-sums have norm `1` | holds; matches `PMonomialBound` | none |
| 3.2 residue p-bases | `𝔽_p((t))`; Hahn field `𝔽_p(s)((t^ℝ))`; route step 3 | ranks `1` against `0`, no all radii; `K^p = 𝔽_p(s^p)((t^ℝ))`, `K = ⊕_(e<p) s^e K^p`; `‖y − t^(−p)w‖ = ‖t‖^(−p)·‖t^p y − w‖ < ‖y‖` | holds | none |
| 3.4 dense subring | `n = 0`; unit `u`, `a/b` with `‖u − a/b‖ < 1`, `‖c‖ = ‖b‖⁻¹`; `n` lifts in a field with `[F : F^p] = pⁿ` | empty basis; `ca`, `cb ∈ R` of norm `1`, `ū = (ca)‾/(cb)‾`; `pⁿ` independent p-monomials span | holds without completeness, as the source has it | none |
| 3.5 perturbation, with the ring clause of (d) (repaired) | `δ ≤ a·max(δ^p, r)`, `aδ < 1`; `Y = 0`, `r = 1`; `S = 𝔽_p(s, t)`, `z = (t)` | `δ > ar` gives `1 ≤ aδ^(p−1) < 1`; `a²r = 1`, no ring map of a field kills `t`; Taylor map in `s` and `C` agree on `t` and differ, `z` not p-spanning; `(u + T^(p^m)v)^p = u^p + T^(p^(m+1))v^p` | holds; hypotheses equal the source's (`a·dist < 1`, `a²r < 1`, `‖Y_i‖ ≤ ‖x_i‖`, `[CommRing R] [CharP R p]`) | none |
| 4.1 anisotropic presentations | `(X^p, −X^p)`, `x = (X, X)`; `(X^p, aX^p)` over `k(a^(1/p))`; route of (b) | sum `0` with nonconstant `x`; zero `(a^(1/p), −1)` in both parities; `ℓ_r(y^(p^i)) = ℓ_(r−i)(y)^(p^i)`, image zero has `t`-th entry `ℓ(x_t) ≠ 0` | holds | none |
| 4.2(a), every field | `k = 𝔽_p`, path `x_s ↦ T^((D+1)^s)`; `x^p y − xy^p` on `(T, T²)`; `P = (X^p − X)`, `F = 1` | distinct monomials go to distinct powers, 4.1(a) uses only anisotropy over `k`; `T^(p+2) − T^(2p+1) ≠ 0`; `1^p − 1 = 0` | (a) holds over finite fields; the filed statement is (b) | none |
| 4.3 presentations | `f = 0`; `f = xy`; `f = x^p + b^p y^p`, `p = 2` and odd | empty family; values `ab` are all of `A`; `(−b)^p + b^p = 0`, shear gives `X^p`, values `f(z, 0) = z^p` | Checks true | none |
| 4.4 splittings | zero character; `g ↦ g₀₁`, `g ↦ g₀₁^p` on `U_2`; the retraction | `c = ()`, `s = 1`; `c(s(y)) = y`, `ker c = 1`; `c(π(g)·s(c(π(g)))⁻¹) = 0`, `χ = Σ P_i(0) = 0` on `ker c` | holds; structure fields equal the source's | none |
| 5.1 frame actions | standard action, rank `n − 1 − i` and rank `i`; weights | `(g·x)_i − x_i = Σ_(j>i) g_ij x_j`; `g₀₁x_1` of larger rank; a monomial of weight `W` has degree `≤ W·d` | holds | none |
| 5.2 wound stabilisers; (c) (repaired) | trivial action, `n ≥ 2`; `U_2` on a field; `(0, p)` over `ℚ_p` | `e₀₁(X)` fixes all; `a·x_1 = 0` in `R[X]` forces `a = 0` iff `x_1 ≠ 0`; residue `(0, 0)` | Checks true | none |
| 5.3 unipotent descent (headline) | (b) from (a) with `C = k`, `R₀ = S₀ = B`; trivial action with `R = k[X]`, `B = k` | additive test holds since `c(a) ∈ B`; compatibility is `1`; `B = k` passes the test by 4.1(a), `e₀₁(X)` is not over `B` | consistent | none |
| 5.5 norm gap (headline) | trivial action; coarse reduction as a residue ring | `e₀₁(c)`, `1 < ‖c‖ ≤ Δ`; classes with `limsup ≤ 1` modulo `limsup < 1` | consistent with the first round's rows | none |
| 5.6 integral ratios; (a) (repaired) | `K = M`; `g = e₀₁(c)`, `‖c‖ = 1` | every `z_i ∈ M`, distance `0`; `‖e₀₁(−c)‖ = 1`, reduction `e₀₁(−c̄) ≠ 1` | holds; definition equals `ClosedUnderAdditiveRoots` | none |
| 6.1 potent arcs (repaired wording) | radius `1` on `F`; `T ↦ cT`; `f ↦ f(t + tT)` | `dist(a, C) = sup ‖a_m(f)‖/‖f‖`, last condition says `≥ 1`; weights `‖a_m(f)‖r^m`; `t⁻¹ ↦ t⁻¹Σ(−T)^m`, norms `2` | (a)–(c) hold; closure form equals the ε-form of MetricUltraproductsOfNormedRings §6.4 | none |
| 6.2 metric ultrapowers | `E → E^U`; `ℚ_p → ℂ_p`; `ℚ → ℝ` | identity; `ℂ_p` not spherically complete; `‖√2² − 2‖ = 0 = lim ‖q_m² − 2‖` | holds | none |
| 6.4 ambient field (repaired locator) | `F = 𝔽_p((t))` | diagonal onto (proper space), `E = Ω ≅ F`; `Z` complete, algebraically closed | statement equals `exists_metricUltrapower` | none |
| 7.1 defect fields | `n = 0`; `(t; Ω)`; route of (c) | empty family p-independent, no defect field; `Ω` has p-basis `t` by 6.2(d); `k = k^p ⊆ D̂^p`, so `k[t]` and `D = D^p(X)` lie in the p-sums | holds; definition equals the source structure field by field | C01, C02 |
| 7.2 defect clause (repaired wording) | Hahn field; `𝔽_p((t))`; `m ≤ n` | `m = n = 1`, defectless, clause fails; clause holds yet `p = (Γ : pΓ)·1`; inequality `p^m ≤ pⁿ` | holds with all radii | C01 |
| 7.3 strict bound (headline) | constant twisted motion; `y = w^(p^m)` | every hypothesis holds, conclusion for every `c`; no coefficients in degrees `1 … p^m − 1` | consistent; equals the filed statement | none |
| 8.1 Plücker data | `n = d = r = 1`; `n = 2` marks; no relations (`r = 0`) | `w = (−Y_1, 1)`: `w_∗ + w_1Y_1 = 0`, `ℓ_a = ℓ_1 w_a`; `w_1(Y_1 + cY_2) + (w_2 − cw_1)Y_2 = w_1Y_1 + w_2Y_2`; empty determinant `1`, spanning says `ℓ = 0` | holds; ranks equal the source's (`Fin.val`, `∗ ↦ 0`) | none |
| 8.2 monomial grids | `𝔽_p(t^p) ⊆ 𝔽_p(t)`; `𝔽_p(s) ⊆ 𝔽_p(s, t)`; all axes vertical; `N = 0` in (ii); scaling in (v) | `p` reduced monomials; parameters `(s, 1)` p-span `D`, `t^b` independent; `D` must be perfect and then no `r_i` is algebraic over `D`; `C_(j,0)(c) = c_j ∈ D`; `Y_i = y_i + Σ a_ij c_i c_j⁻¹ y_j` | (i)–(v) hold and equal the source statements | N02 |
| 8.3 Cartier data | `R = D ∩ k[X]`; step 2; `(1, 1)`, `(1, 1 + t)` | `R[t] = k[t]`; `‖j·C_e(x)‖ = ‖C_e(x)‖ ≤ ‖x‖^(1/p) ≤ 1`; `(0, 1) = t⁻¹(Y_2 − Y_1)` | holds; structure equals `CartierFrame` field by field, `d ≥ np + p + 1` | none |
| 9.1, 9.2 named statements | `n = 0`; spherically complete `F` | hypothesis of 9.2 fails, 9.1 holds outright; residue rank `n` by 3.2(b) | hypotheses equal `DefectField.isEmpty` and `exists_potent_arc_of_residue_rank_lt` | none |
| planned section, shear form | `((1, 1), (1, 1 + p))` over `ℚ_p`; trivially normed `K`, two vectors | shear `((1, 1), (0, p))`; for `a ≠ a′`, `max(‖x_2 − ax_1‖, ‖x_2 − a′x_1‖) ≥ ‖x_1‖`, so the distance is attained | holds; hypotheses equal those of `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` (`[NormedField K] [CompleteSpace K]`, seminormed ultrametric `E`) | none |

**Sources: the seeded sample.** All fifteen sampled sections were read against OAI26lib at the cited files, and each named declaration exists there with the hypotheses the README gives: 2.2 (NA/ContractiveHom.lean, NA/ContractiveHom/Metric.lean: `ContractiveHom`, `dist_le_iff`, `dist_le_one`); 3.1 (FR/MonomialBound.lean, FR/OrthonormalBasis.lean, FR/PBasis.lean, FR/Completion.lean); 3.4 (FR/ResidueBasis.lean, all five declarations; `exists_isOrthonormalPBasis_dense` has exactly the hypotheses of (a), with no completeness); 3.5 (FR/NormedLift.lean, all seven, and `exists_tate_perturbation`); 4.4 (UT/Character.lean, six); 5.6 (AR/UnipotentDescent.lean, AR/WoundReduction.lean); 6.1 (NA/PotentArc.lean, four); 6.2 (NA/Saturation/Ultrapower.lean, NA/Saturation/PBasis.lean, five); 6.4 (`exists_metricUltrapower`; `exists_diagonalStable_internal`, `exists_diagonalStable`, `diagonalFilter`, `ultrapowerDiagonal`); 7.1 and 7.2 (AR/DefectField.lean: the structure, the derived notions, `CoordinateBasis.exists_orthonormalPBasis` under `[CharP Z p]` and spherical completeness, `CoordinateBasis.pBasis_completedField` under `[CompleteSpace Z]`, the field `defect`, `fullResidueRank_iff`); 8.1 (AR/Plucker.lean: ten names, `exists_integral_coordinates` with the five hypotheses of (b)); 8.2 (AR/MonomialGrid.lean: ten names); 8.3 (AR/CartierFrame.lean: five names); 9.1 (AR/BasisDescent.lean: `DefectField.isEmpty`, under `[CharP Z p] [CompleteSpace Z] [IsAlgClosed Z]`, no `sorry` or `axiom` in the file). Also read for 9.2: AR/RationalPotency.lean. No locator was flagged as unverified by the author this round; the one of the first round (AR/CartierFrame.lean) is read and bears out 8.3.

**Library, at the pins.** `TauCeti.isMaximal_unitBallIdeal` and `TauCeti.maximalIdeal_unitClosedBall` (`TauCeti/Analysis/Normed/Ring/UnitBall.lean`, for `[NormedField K] [IsUltrametricDist K]`), `TauCeti.unitBallIdeal` (same file, with `NormOneClass`), `TauCeti.IsPBasis` (`TauCeti/FieldTheory/Frobenius/PBasis.lean`, with `[ExpChar k p]`), `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` (`TauCeti/Analysis/Normed/Module/Bases/CountableType.lean`), `TauCeti.IsTOrthogonalFamily`, `TauCeti.IsTOrthogonalFamily.finCons` (`…/Bases/TOrthogonal.lean`), `TauCeti.exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete`, `Submodule.exists_infDist_eq_dist_of_sphericallyComplete` (`…/Bases/Orthogonal.lean`), `TauCeti.PowerSeries.not_isRestricted_mk_one`, `TauCeti.PowerSeries.HasGaussNorm.isometry_inclusion_isRestrictedSubring`; Mathlib `NormedField.valuation` (`Mathlib/Topology/Algebra/Valued/NormedValued.lean`, the norm as a valuation into `ℝ≥0`), `Submodule.isClosed_of_finiteDimensional`. The other names were opened in the first round and no pin has moved in the plan's baseline.

**Suppliers.** Resolved again this round: ResolutionInPositiveCharacteristicPartV §2.1 (open, a new roadmap, earlier in the merge order); MetricUltraproductsOfNormedRings §§1.2, 2.1, 2.4, 3.1, 3.6, 3.7, 5.1, 5.3, 5.4, 5.5, 6.1, 6.3, 6.4, 6.5 (open, a new roadmap; §6.4 has the ε-form of specialisation and §6.5 the distortion of a finite p-basis with coordinates over `K^p`, so 3.1 agrees with it on p-bases); DefectOfValuedFields §§1.1, 2.1, 2.3, 2.5 (on main; §2.5 states the criterion `[K : K^p] = [Γ : pΓ]·[κ : κ^p]` used in 7.2); PadicFunctionalAnalysis Layer 1 (on main, ending at §1.4). The remaining cited sections were resolved in the first round and the automatic resolution finds none missing. No citation is upward. ResolutionInPositiveCharacteristicPartII, PartIII, PartVI and PartVII are packages on the board and appear in prose only.

**Planned additions.** `shear-orthogonalisation`: supplier on main, layer exists, statement general, not stated by the supplier (no shear in its README), by another roadmap or by the library, listed under its supplier as a section the package adds, cited by layer and title. `distortion-of-finite-families` and `perturbation-along-p-bases`: sections 3.1 and 3.5 of this roadmap, each saying it belongs with Layer 6 of MetricUltraproductsOfNormedRings, which is still a pull request. Every `gap:` prerequisite of the plan names one of the three entries.

**Dependency check.**

    candidate: ResolutionInPositiveCharacteristicPartIV is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
    depcheck: 136 roadmaps, 671 edges, 0 problem(s)

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
    sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Duplication.** Searched by object in the open roadmaps, on main and in the pinned Tau Ceti: potent arcs, wound stabilisers, monomial grids, anisotropic presentations, diagonal data, defect fields, contractive radii, retract subgroups, the norm gap, orthonormal p-bases, the shear form. No other roadmap and no library file states them (the hits are other notions under the same words: diagonal data of Shimura varieties, Cartier duals, Riemannian distortion). The Cartier coefficients are cited from their owner.

Overlap check: read MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristicPartV, AdditivePolynomialsAndWoundUnipotentGroups, PadicFunctionalAnalysis; shared objects: the distortion of a finite p-basis and specialisation of polynomial norms, owner MetricUltraproductsOfNormedRings (cited); Cartier coefficients and the Cartier frames of an algebra, owner ResolutionInPositiveCharacteristicPartV §2.1 (cited); Tits' lemma and property (W), owner AdditivePolynomialsAndWoundUnipotentGroups (cited); orthogonal bases, owner PadicFunctionalAnalysis with the pinned library (cited, with the planned section).

**Organisation.** Nine layers named by their mathematics; the README does not say it follows a source; the order differs from the filed text's four layers and from the source's folders (one folder is divided among Layers 5, 7, 8 and 9).

**Lean form.** A design has no Lean file; this lane does not elaborate, and nothing was elaborated.

**Downstream use.**

- Downstream use: DE_p (9.1), 12 clauses: prime → Conventions; complete, algebraically closed, ultrametric `Z` of characteristic `p` → Mathlib; subfields and closure → Mathlib `Subfield.topologicalClosure`; perfect ground field → Mathlib `PerfectRing`; all radii → Conventions; p-basis → `TauCeti.IsPBasis`; residue field → `Subring.unitClosedBall`, `TauCeti.unitBallIdeal`, `TauCeti.isMaximal_unitBallIdeal`; p-independence → `TauCeti.IsPIndependent`; no potent arc → 6.1; metric ultrapower → 6.2 with MetricUltraproductsOfNormedRings Layer 3 and §2.4; diagonal datum and stability → 6.3; markers → 7.1.
- Downstream use: PA_p (9.2), 6 clauses: complete ultrametric `F` of characteristic `p` → Mathlib; perfect `k` with all radii → Mathlib, Conventions; p-basis → Tau Ceti; density of `k(x)` → Mathlib; residue hypothesis → `TauCeti.IsPIndependent`, read by 7.2; potent arc of radius `1` → 6.1.
- Downstream use: the strict bound 7.3 (used by ResolutionInPositiveCharacteristicPartVI), 7 clauses: defect field → 7.1; complete `L` between `F` and `Ω` → Mathlib; orthonormal p-basis → 3.1; bounded and Tate series → 2.1; twisted contractive map → 2.2; reductions → 2.1; conclusion in the norm of `B(L)` → 2.1.
- Downstream use: Cartier data exist (8.3(i), used by ResolutionInPositiveCharacteristicPartVI), 6 clauses: complete coordinate basis → 7.1; frame and orthonormal vectors → 1.1, 8.2(v) with the planned section of PadicFunctionalAnalysis; Plücker data → 8.1; orthonormal p-basis in the span → 3.4(a); Cartier presentations → 8.2(ii), (iii) with ResolutionInPositiveCharacteristicPartV §2.1; covering → 8.2 windows.

Source independence: 13 passages compared with 1 source (the module and declaration docstrings of OAI26lib beside the README's wording in 2.2, 3.4, 3.5, 4.4, 5.6, 6.1, 6.2, 6.4, 7.1, 8.1, 8.2, 8.3 and 9.1), none shared beyond the four words "not necessarily a homomorphism"; largest share OAI26lib, the only source, with every locator; contents compared with the folder structure of OAI26lib: independent (Layers 3 and 4 each draw on two folders, and one folder is divided among Layers 5, 7, 8 and 9).

Research link: 9.2 is the potent-arc statement from which the Lean development of the OpenAI collection (OpenAI, 2026) derives the Abhyankar property of log valuations used in its log resolution in positive characteristic; 7.2 ties its hypothesis to inseparable defect as in DefectOfValuedFields §2.5. Rests on the README and on the OAI26lib files read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics, personal-mathematics and importance tests: every headline and central notion is carried by the Lean library of the OpenAI collection (unrefereed; 22 files read). Field: valued fields and algebraic geometry, mathematics. Contact with the pins: unitriangular groups, bounded series, p-bases and spherical completeness are Tau Ceti's.

Filed text: 14 sections compared, with the preamble, the Needs additions and the end goal (board issue 40713); departures: none. Rows that are not `same`: §3(a) and §7(iv) cite p-bases of fields (DerivedDeRhamCohomology §0.23) where the filed text cites an addition of Part II on rings, with the arguments written out, as the first round recorded; §3(c) is carried as the citation of `TauCeti.SphericallyCompleteSpace` with the equivalence of MetricUltraproductsOfNormedRings §5.4; the filed addition to PadicFunctionalAnalysis §1.3 is the planned section at the end of the same layer; §7(ii) stays as 4.2(b), beside the added 4.2(a) over every field, which I checked on `𝔽_p`; §12(ii) and §13 follow the Cartier coefficients and the Cartier frames of an algebra to ResolutionInPositiveCharacteristicPartV §2.1, where the board placed that text; §13's "Cartier frame of `(X; D)`" is named "Cartier data" here, the statements unchanged; §14(c) is carried as the citation of its owner, ResolutionInPositiveCharacteristicPartIII. Statuses are as filed, "proved in the collection's Lean development" for 9.1 and 9.2 included. The end goal of the filed "Why it matters" is the opening of the Summary.

## Not verifiable

- The truth of the statements marked T2 beyond the instances computed and the agreement of their hypotheses with the source: the source is a formal development read as text, not built.
- That the declarations behind 9.1 and 9.2 are closed terms: I read their statements and found no `sorry` or `axiom` in the two files, but nothing was elaborated in this lane.
- The files of OAI26lib outside this round's sample and the first round's (among them FR/AlmostOrthogonal, UT/Degree, AR/FrameAction, AR/CoarseReduction, AR/StrictDisplacement, NA/NormedSpace/Basis): not opened this round.
- What the README says of ResolutionInPositiveCharacteristicPartII, PartIII, PartVI and PartVII: these are packages on the board with filed texts and no design, so those sentences could be compared with their filings only.
- No companion Lean file exists at this stage, so no name clash with another roadmap's declarations could be checked.

## Source issues

- none

## For the human reviewers

- **Licence.** OAI26lib is under Apache-2.0 with the copyright placeholder unfilled and no copyright line in its Lean files (filed text, licence field); the package's Lean file will restate its definitions.
- **Not tested.** The filed status "proved in the collection's Lean development" for 9.1 and 9.2 rests on reading the two declarations (AR/BasisDescent.lean, AR/RationalPotency.lean); no build confirms it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0b96e7bc0da22d5b171027577128dc331267564f", "job": "REV-DESIGN-ResolutionInPositiveCharacteristicPartIV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
