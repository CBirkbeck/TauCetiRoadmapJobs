<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42216#issuecomment-8070573330 -->
Review (claude) of 547044f

Verdict: needs_changes

**Source independence:** 15 passages compared with 1 source (the docstrings and statements of OAI26lib at the sampled locators, among them the distortion bound, the potent arc, the defect field, the Cartier structure, closure under additive roots, the norm gap and the Tate perturbation), none shared beyond the four words "not necessarily a homomorphism"; largest share OAI26lib, the only source, named on 46 lines; contents compared with the folder structure of OAI26lib: independent (Layers 3 and 4 each draw on two folders, and one folder is divided among Layers 5, 7, 8 and 9).

**Research link:** 9.2 is the potent-arc statement from which the Lean development of the OpenAI collection (OpenAI, 2026) derives the Abhyankar property of log valuations used in its log resolution in positive characteristic; 7.2 ties its hypothesis to inseparable defect as in DefectOfValuedFields §2.5. Rests on the README and on the OAI26lib files read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics, personal-mathematics and importance tests: every headline and central notion is carried by the Lean library of the OpenAI collection (unrefereed; 22 files read). Field: valued fields and algebraic geometry, mathematics. Contact with the pins: unitriangular groups, bounded series, p-bases and spherical completeness are Tau Ceti's.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Statements 8.2(ii), 8.2(iii) and the Cartier presentations of 8.3 use the Cartier coefficients of a p-basis, which the text neither defines nor cites.

   An implementer of 8.2(ii) ("the Cartier coefficients of the p-basis `r` map `W_D(pN)` into `W_D(N)`", line 1466) cannot tell from this README whether `C_e(y)` is the coordinate `c_e^p ∈ L^p` of `y = Σ_e c_e^p r^e` or its p-th root `c_e`; the two give different statements (for `D = 𝔽_p(s)`, `y = s·t^p` in the second Check of 8.2, the coordinate at exponent `(1, 0)` is `t^p`, which lies in `W_D(p)` but not in `W_D(1)`, while its p-th root `t` does). The Conventions define p-monomials, p-sums, p-independence and p-bases (lines 96–102) but no coefficient map, and the term occurs only at lines 1466, 1469, 1479, 1482 and 1503 and in step 2 of the route of 8.3; no `*Needs:*` line of 8.2 or 8.3 names a section that provides it. The intended reading (the p-th root, so that `f = Σ_e C_e(f)^p·x^e`) can be reconstructed from the Check at line 1503 and from the identity in step 2 of 8.3, but a statement should not depend on its Check for its meaning.

   The notion has an owner the design may cite: ResolutionInPositiveCharacteristicPartV §2.1 (an open pull request that adds a new roadmap, earlier in the merge order) defines the Cartier coefficients of a finite p-basis of a field as the p-th roots of the coordinates in the basis of p-monomials, with additivity and `C_e(a^p·f) = a·C_e(f)` in its clause (a). The smallest change: say at first use in 8.2 that the Cartier coefficients are those of ResolutionInPositiveCharacteristicPartV §2.1, add `ResolutionInPositiveCharacteristicPartV §2.1` to the `*Needs:*` lines and Dependencies of 8.2 and 8.3 and to the plan's suppliers, and list it under the supplier contracts. With that reading the instance above gives `C_(1,0)(s·t^p) = t ∈ W_D(1)`, as 8.2(ii) requires.

**Summary.** The design is mathematically careful: every sampled statement survived the instances I computed, every sampled locator names a declaration that exists in the cited file with the hypotheses the README gives, and the supplier sections and library names all resolve. One finding blocks: three statements of Layer 8 are written in terms of "Cartier coefficients", which this text neither defines nor cites, although ResolutionInPositiveCharacteristicPartV §2.1 defines them. There are seven small corrections and four format notes, none blocking.

## C01 — The Summary describes a defect field with two conditions the definition of 7.1 does not ask.

The Summary (lines 18–21) calls a defect field "a complete field `F` … with a metric ultrapower of `F` inside a complete algebraically closed field". In 7.1 the ambient `Z` is any ultrametric normed field, and `F` is a closure in `Z`, complete only when `Z` is; completeness and algebraic closedness of `Z` enter in 7.1(c), 7.3 and 9.1 as hypotheses. A reader of the Summary alone would state 7.1(a) and 7.2 with hypotheses they do not have. Say "inside an ultrametric field `Z`, which 9.1 takes complete and algebraically closed", and drop "complete" before "field `F`" or attach it to that case.

## C02 — The fourth headline of the Summary omits one hypothesis of 7.3.

The Summary (lines 36–39) gives the strict bound for a twisted motion that is "Tate on the coordinates and with constant reduction on lifts of a residue p-basis". Statement 7.3 also asks for an orthonormal p-basis `b` of `L` of length `n` whose images have reductions that are `p^e`-th power twists of series over `κ_L` (lines 1333–1336), and that `F ⊆ L ⊆ Ω` belong to a defect field in a complete algebraically closed `Z`. Add the clause on `b`, so that the headline is the statement the layer makes.

## C03 — The id expected for the planned section, PadicFunctionalAnalysis §1.5, is taken at the heads of two open pull requests.

On main, Layer 1 of PadicFunctionalAnalysis ends at §1.4, so §1.5 is the next free id there, as the design says. But pull request #7833 (ArithmeticTensorProductFormulaPartIII) adds "1.5 Descent of max-norm distances" and pull request #8480 (ActivationOfProjectedProductsPartIII) adds "1.5 Distances for weighted max-norms" to the same layer (both at line 452 of that README at their heads). The second to merge renumbers its addition and its citations; the package should expect the same and keep the citation by layer and title, as the `*Needs:*` line of 8.2 already does. The plan entry's sentence "no open pull request changes PadicFunctionalAnalysis" is out of date.

## C04 — Two locators point at nothing a reader can find, and the manifest's note on an unreadable file no longer holds.

In 8.3 (line 1525) the source is cited "at the lines the filing gives", but the README gives no lines and a reader does not have the filing. The file can be read: AR/CartierFrame.lean declares `CartierFrame` (OAI26lib line 49 of that file's text), `CartierFrame.InSpan`, `CartierFrame.exists_integral_coordinates` (statement (ii)), `CartierFrame.exists_cover_of_finite` (statement (i), with `[CompleteSpace Z]` and a complete coordinate basis, as the README has it) and `CartierFrame.nonempty`. Name these and drop the clause; the `version_note` of the manifest, which says the service refuses the file, should be brought up to date at the same time. In 7.2 (lines 1300–1302) the locator is "the statement that (defect) is the residue p-rank defect": the file has no such theorem; what it has is the structure field `DefectField.defect` and, for the completed fields, `fullResidueRank_iff`. Name the field.

## C05 — 3.5(d) speaks of a p-spanning family of a ring, a notion the Conventions define for fields only; and the Scope sentence on p-bases of rings overlooks an open definition.

The last sentence of 3.5(d) (lines 557–558) is about "a ring of characteristic `p`" and "a p-spanning family" of it, while the Conventions (lines 96–99) define p-sums and p-spanning families for a field. The statement is true as meant (I checked the induction modulo `T^(p^m)`, which needs only `p = 0` in the source ring), so either define p-sums for a commutative ring with `p = 0` in that sentence or restrict it to fields, which is all 3.5 uses. Relatedly, the Scope paragraph (lines 1686–1690) says p-bases of rings "are planned by ResolutionInPositiveCharacteristicPartII"; the open pull request of ResolutionInPositiveCharacteristicPartV already adds DerivedDeRhamCohomology §0.27, which defines p-independent, p-spanning and p-basis families of a commutative ring with `p = 0`. If the ring form is kept in 3.5(d), that section is where it is defined; citing it makes that pull request a dependency, to be named as such.

## C06 — Statements 5.6(a) and 5.2(c) hold by unfolding the definitions.

5.6(a), that `M` is closed under additive roots modulo the unit ball in itself (line 1027), is immediate because every `z_i` lies in `M`, as its route says; 5.2(c) restates the definition through the inclusion of polynomials in power series. As targets they ask an implementer for nothing. 5.2(c) is a filed statement and stays; mark both as sanity checks of the definitions (5.6(a) could move to the Checks of 5.6, where the case `K = M` already stands).

## C07 — The Cartier frames from which 8.3 distinguishes its Cartier data are defined in ResolutionInPositiveCharacteristicPartV §2.1.

The Conventions (lines 112–113) and 8.3 (line 1523) say the Cartier data "are not the Cartier frames of an algebra of ResolutionInPositiveCharacteristicPartII". That roadmap is a planned part with no text a reader can open; the definition a reader can find is ResolutionInPositiveCharacteristicPartV §2.1 (a p-basis of `K` inside `A` with a denominator). Point there, and keep the mention of Part II as the planned user if wanted.

## N01 — Process words in the README.

The status lines read "Status (as filed)", and lines 117, 408, 534, 976, 1326 and 1559–1560 speak of "the filing" and of "§§7 and 9 of the filing". A reader of the roadmap has no filing; "Status:" alone, with the section numbers translated to this README's, says the same.

## N02 — `NormedField.valuation` is multiplicative.

7.2 (line 1296) calls it "the valuation of `−log‖·‖`"; at the pin it is the valuation with values in `ℝ≥0` given by the norm itself (`Mathlib/Topology/Algebra/Valued/NormedValued.lean`). Its valuation ring, residue field and value group are the ones the statement uses.

## N03 — The second Check of 9.2 uses 3.2(b), which its `*Needs:*` line does not list.

List 3.2 or mark it as used by the Check only.

## N04 — "A pointwise limit of functions" in 6.1.

Line 1077 could be read as a limit of a sequence; the notion cited (MetricUltraproductsOfNormedRings §6.4, and the source's `SpecializesPolynomialNorms`) is membership in the closure for pointwise convergence, that is, approximation on every finite set of polynomials. "Lies in the closure, for pointwise convergence, of the functions …" removes the doubt.

## Questions for the author

- The Conventions say that the formal motions of ResolutionInPositiveCharacteristicPartII are infinite-order Hasse–Schmidt derivations in the sense of JetSchemesAndArcSpaces §0.2. I could not open a text of that part that defines them; is the sentence meant as a statement about its filing?
- The residue ring of a normed field is used as a field in 3.2, 5.4 and 7.1 (p-independence in `κ_F`). Which pinned declaration is intended to give the quotient of `Subring.unitClosedBall` by `TauCeti.unitBallIdeal` its field structure? It bears on how the package states 7.1.

## Verified sound

**Adversarial table** (sampled targets, headline theorems, and the targets a remark touches).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 frame norm | `ℚ_p`, `U_3` with `(p⁻¹, 1, p⁻³)`; `e₀₁(p⁻¹)e₁₂(p⁻¹)`; `ℝ`, `e₀₁(1)²`; `n ≤ 1`; ratio rule | `max(1, p, 1, p^(3/2)) = p^(3/2)`; corner `p⁻²`, norm `max(p, p, p) = p` against largest entry `p²`; `‖e₀₁(2)‖ = 2 > 1`; norm `1`; `‖y/z‖ ≤ max(‖y/x‖, ‖x/z‖) = ‖x/z‖` when `‖x/y‖ ≤ 1` | holds; (d) needs ultrametricity, (c) needs `‖1‖ ≤ 1` | none |
| 2.1 bounded series | `Σ T^m`; `‖a_m‖ = 1 − 1/(m+2)`; `C(p⁻¹)·C(p)` | norm `1`, not restricted; `‖f‖ = sup = 1`, `red(f) = 0`; `red(C(p)) = 0`, so the extension by zero gives `0 ≠ red(1) = 1` | holds; (b) correctly separates the Tate case | none |
| 3.1 distortion | empty family; `(0)`; `(t)`, `(1 + t)` in `𝔽_p((t))`, `p = 2` and odd; trivial norm | `1`; `1` and not p-independent; `1` (cosets `2^(−e)·2^(pℤ)`); p-sum `1 − (1 + t) = −t` of norm `1/2` against a term of norm `1`, so `≥ 2`; `≤ 1` | holds; agrees with MetricUltraproductsOfNormedRings §6.5 on p-bases (`λ_e(y) = c_e^p`) | none |
| 3.3 small distortion (headline) | `m = n`; trivially normed `𝔽_p(s)`; `(t + t²)` in `𝔽_p(t)`; `𝔽_p(t, s)` | nothing to add, distortion `≤ b ≤ a`; every p-basis has distortion `1`; norms `2^(−e)‖c_e‖^p` distinct, distortion `1`; a finite bound would make two elements p-independent in `𝔽_p((t))`, of p-rank `1` | consistent; completeness needed | none |
| 3.5 perturbation | chain `δ ≤ a·max(δ^p, r)` with `aδ < 1`; empty p-basis; `Y = 0`, `r = 1`; `Y = t + T` | `δ > ar` would give `1 ≤ aδ^(p−1) ≤ aδ < 1`; `δ ≤ δ^p` forces `δ = 0`; `a²r = 1` and no ring map of a field kills `t`; `t⁻¹ ↦ Σ (−1)^m t^(−1−m) T^m`, norms `2^(m+1)` | holds; matches the source's hypotheses `a·dist < 1`, `a²r < 1`, `‖Y_i‖ ≤ ‖x_i‖` | none |
| 3.6 contractive radius | `r = 0`; `σ(y) = y + T`; positivity of the largest radius | `0⁰ = 1` gives `‖y‖ ≤ ‖y‖`; weight `r ≤ ‖y‖`; 3.1(c) gives finite `a`, 3.5(c) and the uniqueness of 3.5(d) give contractivity once `a²·(relative error) < 1` | holds | none |
| 4.2 kernel of a column map | `x^p y − xy^p` over `𝔽_p` on lines and on `(T, T²)`; constant law `1` with `X^p − X`; base-`(D+1)` path | `T^(p+1)(a^p b − ab^p) = 0`; `T^(p+2) − T^(2p+1) ≠ 0`; `1^p − 1 = 0`; exponents `Σ e_s (D+1)^s` distinct for `e_s ≤ D` | (a) holds over every field; `F_k(0) = 0` needed | none |
| 4.4 splittings | zero character; `g ↦ g₀₁`, `g ↦ g₀₁^p` on `U_2`; retraction onto `ker c` | empty presentation; `c(s(y)) = y`, `ker c = 1`; `c(π(g)·s(c(π(g)))⁻¹) = c(π(g)) − c(π(g)) = 0`, identity on `ker c` since `s(0) = 1` | holds | none |
| 5.3 unipotent descent (headline) | trivial action of `U_2`; standard action, `w = (0, 1)` | `e₀₁(X)` fixes every tuple, so no wound stabiliser and `e₀₁(r)` need not be over `B`; `g·w = (r, 1) ∈ B²` gives `r ∈ B` | consistent | none |
| 5.4 change of field | `(X^p, aX^p)` over `k(a^(1/p))`, `p = 2` and odd; contractive field maps | zero `(a^(1/p), −1)`: `a + a(−1)^p = 0` in both parities; `‖f(x)‖ ≤ ‖x‖` and `‖f(x⁻¹)‖ ≤ ‖x‖⁻¹` give an isometry | holds; p-independence of the image needed | none |
| 5.5 norm gap (headline) | standard `U_2`, `x = (0, 1)`; `x = (1, π)`, `‖π‖ < 1`; mixed degrees `a z₁^p + b z₂^(p²)` | `g·f(x) = (c, 1)` integral iff `c` integral; residue `(1, 0)` is not wound and `e₀₁(c)` with `1 < ‖c‖ ≤ ‖π‖⁻¹` keeps `g·x` integral; dividing by `z₂^(p²)` gives the zero `(w, 1)` of the reduced leading terms | consistent; the scaling in the route is weighted | none |
| 5.6 integral ratios | `K = M`; `g = e₀₁(c)`, `‖c‖ = 1` | `a = g`, ratio `1`; `‖e₀₁(−c)‖ = 1`, reduction `e₀₁(−c̄) ≠ 1` | holds; (a) is immediate (C06) | C06 |
| 6.1 potent arcs | constant motion; `f ↦ f(t + tT)`; `c ≤ 0`; a field that is not ultrametric | displacement `0`; `t⁻¹ ↦ t⁻¹Σ(−T)^m`, coefficient norms `2`, not Tate; condition trivial; a bounded derivation of a subfield of `ℂ` is `0`, so (c) is vacuous there | (a) is an equivalence: `sup ‖a_m(f)‖/‖f‖ = 1` | N04 |
| 6.2 metric ultrapowers | `E → E^U`; `ℚ_p → ℂ_p`; `ℚ → ℝ` | identity; `ℚ_p^U = ℚ_p` and `ℂ_p` is not spherically complete; `‖√2² − 2‖ = 0 = lim ‖q_m² − 2‖` with every term positive | holds | none |
| 6.3 diagonal data | centre-nested balls; `ℚ`; nested `D_m` | the diagonal of `(c_k − c_m)_k` is `y − c_m`, so `‖y_i − c_m‖ ≤ r_m` for `Φ`-most `i`, countably many conditions at one `i`; `ℚ` would be spherically complete; `x_k ∈ D_m` for `k ≥ m` | holds | none |
| 6.4 ambient field | `F = 𝔽_p((t))` | proper, the diagonal is onto, `E = Ω ≅ F`; `Z` algebraically closed, complete, value group `ℝ_(>0)` | matches the source statement | none |
| 7.2 defect clause | Hahn field `𝔽_p(s)((t^ℝ))`; `𝔽_p((t))`; `n = 0` | `m = n = 1`, equality `p = 1·p`; `n = 1`, `m = 0`, yet `p = (Γ : pΓ)·1`, defectless; perfect `F`, clause fails, defectless | holds with all radii; fails without, as the Check says | N02 |
| 7.3 strict bound (headline) | constant twisted motion; `y = w^(p^m)` | all hypotheses hold, conclusion for every `c`; `τ(y) = Σ_j τ_j(w)^(p^m) T^(j·p^m)`, no terms in degrees `1 … p^m − 1` | consistent; statement equals the filed one | C02 |
| 8.2 monomial grids | `𝔽_p(t^p) ⊆ 𝔽_p(t)`; `𝔽_p(s) ⊆ 𝔽_p(s, t)`, `y = s·t^p` | `p` reduced monomials; coordinate at `(1, 0)` is `t^p ∉ W_D(1)`, its p-th root `t ∈ W_D(1)` | (ii) true for the p-th root reading only | R01 |
| 8.3 Cartier data | `Y_1 = (1, 1)`, `Y_2 = (1, 1 + t)` in `𝔽_p((t))²` | `(0, 1) = −t⁻¹Y_1 + t⁻¹Y_2`, coordinates of norm `2` | (ii) needs orthonormality; definition matches the source structure field by field | R01, C04 |
| 9.1, 9.2 named statements | `n = 0`; spherically complete `F` | the empty family is p-independent, so no defect field of p-degree `0` and the hypothesis of 9.2 fails; residue p-rank `n` by 3.2(b) | consistent with 7.1 and 7.2 | N03 |
| PadicFunctionalAnalysis §1.5 (planned) | `((1, 1), (1, 1 + p))` over `ℚ_p`; a dependent family `(x₁, x₁)`; a null vector | shear `((1, 1), (0, p))`, `max(‖a₁‖, ‖a₁ + a₂p‖) ≥ max(‖a₁‖, ‖a₂p‖)`; shear `(x₁, 0)` is orthogonal; zero-norm members are allowed | holds; `1/C` matches `t` in `TauCeti.IsTOrthogonalFamily` | C03 |

**Sources.** I read 22 files of OAI26lib through the sources service and checked every declaration the fifteen sampled sections name: all exist in the cited files (1.2: 10 of 10; 2.1: 15; 3.1: 5; 3.5: 8; 3.6: 5; 4.2: 2 and the 10 of 4.1 and 4.3; 4.4: 6; 5.4: 3; 5.6: 2 and the 5 of 5.3; 6.1: 4; 6.2: 5; 6.3: 5; 6.4: 1; 7.1 and 7.2: 13; 8.3: 2). Hypotheses agree with the README where I compared them in full: 3.5 (`a·dist g f < 1`, `a²r < 1`, the map `e`, the norm bound of (d)), 3.6 (constant term, polynomial values on the p-basis, the scalar of norm the largest radius), 4.2 (`k` infinite in the source; the README's (a) is its own generalisation and holds), 4.4, 5.4, 5.5, 5.6, 6.1, 6.2, 6.4, 7.1 and 8.3. The one locator the author flagged as unverified, AR/CartierFrame.lean, could be read and bears out 8.3 (C04).

**Library.** Opened at the pins: `TauCeti.upperUnitriangularGroup`, `TauCeti.UpperUnitriangularGroup.map`, `map_apply`, `TauCeti.upperUnitriangularGroupEquivFun` (`TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/Basic.lean`); `PowerSeries.HasGaussNorm.subring`, `TauCeti.PowerSeries.HasGaussNorm.norm_le_iff`, `isometry_inclusion_isRestrictedSubring` (`TauCeti/RingTheory/PowerSeries/Bounded.lean`), `TauCeti.PowerSeries.not_isRestricted_mk_one` (`…/Restricted.lean`); `Subring.unitClosedBall`, `TauCeti.unitBallIdeal` (both ask `NormOneClass`, as the Conventions say); `TauCeti.IsPIndependent`, `TauCeti.IsPBasis`, `TauCeti.pMonomial`, `TauCeti.exists_isPIndependent_subset_adjoin_eq`, `TauCeti.exists_isPBasis_of_isPIndependent`, `TauCeti.IsPBasis.finrank_fieldRange_frobenius`; `TauCeti.SphericallyCompleteSpace`; `Submodule.exists_infDist_eq_dist_of_sphericallyComplete`, `TauCeti.exists_basis_isTOrthogonalFamily_one_of_sphericallyComplete`, `TauCeti.IsTOrthogonalFamily`, `TauCeti.IsTOrthogonalFamily.finCons`, `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq`. Mathlib, the names that are not everyday carriers, each found at the pin: `isUltrametricDist_iff_forall_norm_natCast_le_one`, `NormedField.valuation`, `Subfield.topologicalClosure`, `LinearMap.exists_extend`, `Module.forall_dual_apply_eq_zero_iff`, `LinearMap.continuous_of_finiteDimensional`, `spectralNorm.normedField`, `Filter.hyperfilter`, `CountableInterFilter`.

**Suppliers.** Every cited section exists and states what is used: MetricUltraproductsOfNormedRings §§1.2, 2.1, 2.4, 3.1, 3.6, 3.7, 5.1, 5.3, 5.4, 5.5, 6.1, 6.3, 6.4, 6.5 (at the head of its open pull request; a new roadmap, earlier in the merge order); DefectOfValuedFields §§1.1, 2.1, 2.3, 2.5 and its Conventions; DerivedDeRhamCohomology §0.23; PadicDifferentialEquationsAndRigidCohomology §RD.0.48; ProfiniteCohomologyPartII §§1.1, 1.3; RestrictedPowerSeries §§0.1, 1.1, 3.3, 7.1; AdditivePolynomialsAndWoundUnipotentGroups §§1.1, 3.6, 5.1, 6.5, 9.1; JetSchemesAndArcSpaces §0.2; AlgebraicModuliForArithmeticGeometry §1.3; GroebnerGeometry §5.2 (all on main). No citation is upward; ResolutionInPositiveCharacteristicPartII, PartIII, PartVI and PartVII appear in prose only, as neighbours and consumers.

**Planned additions.** `shear-orthogonalisation`: PadicFunctionalAnalysis is on main; Layer 1 "Bounded operators and finite modules" exists and holds §1.3, whose subject the statement extends; the statement is general (complete, respectively spherically complete, coefficient field; seminormed space); the library has the two ingredients but not the shear form with a kept segment; the README lists it under its supplier as a section the package adds. Sound, with C03 on the id. `distortion-of-finite-families` and `perturbation-along-p-bases`: stated here as 3.1 and 3.5, each with a sentence saying it belongs with Layer 6 of MetricUltraproductsOfNormedRings, which is still a pull request; 3.1 extends §6.5 there (families that need not span; fields of infinite p-rank in (c)) and restates none of it.

**Dependency check.**

    candidate: ResolutionInPositiveCharacteristicPartIV is not in the merge order yet; checked as if placed after MetricUltraproductsOfNormedRings (the intake inserts it when its design is accepted)
    depcheck: 134 roadmaps, 642 edges, 0 problem(s)

**Section check.**

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against c298bc8b5225 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

**Duplication.** No roadmap on main or open states potent arcs, wound stabilisers, anisotropic presentations, monomial grids, contractive radii, diagonal data or the shear form (searched by object). The two objects with another owner are cited, not restated: the distortion of a p-basis and the specialisation of polynomial norms (MetricUltraproductsOfNormedRings §§6.5, 6.4). The Cartier coefficients are the exception (R01).

Overlap check: read MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristicPartV, AdditivePolynomialsAndWoundUnipotentGroups, PadicFunctionalAnalysis; shared objects: distortion of a finite p-basis and specialisation of polynomial norms, owner MetricUltraproductsOfNormedRings (cited here); Cartier coefficients and Cartier frames of an algebra, owner ResolutionInPositiveCharacteristicPartV §2.1 (not yet cited: R01, C07); Tits' lemma and property (W), owner AdditivePolynomialsAndWoundUnipotentGroups (cited); orthogonal bases, owner PadicFunctionalAnalysis with the pinned library (cited, with the planned §1.5).

**Organisation.** The nine layers are named by their mathematics and differ from the filed order (the additive algebra is placed before the ultrapowers). The dependency lines force 1 → 2 → 3, 4 → 5, {2, 3, 6} → 7 → 8 and 9 last; they leave the place of Layer 6 relative to Layers 4 and 5 free, and no layer is named after a source's division.

**Downstream use.**

- Downstream use: DE_p (9.1), 12 clauses: prime `p` → Conventions; complete, algebraically closed, ultrametric, characteristic `p` field `Z` → Mathlib; subfields and closure → Mathlib `Subfield.topologicalClosure`; perfect ground field → Mathlib `PerfectRing`; all radii → Conventions; p-basis → Tau Ceti `TauCeti.IsPBasis`; residue field → Tau Ceti unit ball and open-ball ideal (see the second question); p-independence → `TauCeti.IsPIndependent`; no potent arc → 6.1; metric ultrapower → 6.2 with MetricUltraproductsOfNormedRings Layer 3 and §2.4; diagonal datum and stability → 6.3; markers → 7.1.
- Downstream use: PA_p (9.2), 6 clauses: complete ultrametric `F` of characteristic `p` → Mathlib; perfect `k` with all radii → Mathlib, Conventions; p-basis `x` → Tau Ceti; density of `k(x)` → Mathlib; residue hypothesis → `TauCeti.IsPIndependent`, read by 7.2; potent arc of radius `1` → 6.1.
- Downstream use: the strict bound 7.3 (used by ResolutionInPositiveCharacteristicPartVI), 7 clauses: defect field → 7.1; complete `L` between `F` and `Ω` → Mathlib; orthonormal p-basis → 3.1; bounded series and Tate series → 2.1 with Tau Ceti and Mathlib; twisted contractive map → 2.2 wording; reductions → 2.1; conclusion in the norm of `B(L)` → 2.1.

Source independence: 15 passages compared with 1 source (the docstrings and statements of OAI26lib at the sampled locators, among them the distortion bound, the potent arc, the defect field, the Cartier structure, closure under additive roots, the norm gap and the Tate perturbation), none shared beyond the four words "not necessarily a homomorphism"; largest share OAI26lib, the only source, named on 46 lines; contents compared with the folder structure of OAI26lib: independent (Layers 3 and 4 each draw on two folders, and one folder is divided among Layers 5, 7, 8 and 9).

Research link: 9.2 is the potent-arc statement from which the Lean development of the OpenAI collection (OpenAI, 2026) derives the Abhyankar property of log valuations used in its log resolution in positive characteristic; 7.2 ties its hypothesis to inseparable defect as in DefectOfValuedFields §2.5. Rests on the README and on the OAI26lib files read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions", meets the published-mathematics, personal-mathematics and importance tests: every headline and central notion is carried by the Lean library of the OpenAI collection (unrefereed; 22 files read). Field: valued fields and algebraic geometry, mathematics. Contact with the pins: unitriangular groups, bounded series, p-bases and spherical completeness are Tau Ceti's.

Filed text: 14 sections compared, with the preamble, the Needs additions and the end goal; departures: none. Notes on four rows: §14(c) is carried as a citation of its owner, ResolutionInPositiveCharacteristicPartIII (the filed text gives it as that part's §12), in the introduction of Layer 9; the filed addition to PadicDifferentialEquationsAndRigidCohomology §RD.0.48 is carried as the citation of MetricUltraproductsOfNormedRings §6.5 for the definition and as 3.1(b), (c) and 3.3 for the rest, because a second definition of the distortion in a roadmap on main would give the object two owners; the filed addition to PadicFunctionalAnalysis §1.3 is planned as a new section at the end of the same layer; the filed citations of Part II's additions on p-bases of rings are replaced by arguments written out (7.3 step 2, 4.1(b)) and by 3.5(d), that part being no roadmap this one may consume. Statuses are carried as filed, including "proved in the collection's Lean development" for 9.1 and 9.2. What the design adds beyond the filed text (3.1(d), 3.4(b), 3.5, 3.6, 4.2(a), 5.6(a), 6.1(a)–(c), the general form of 7.2, clause (c) of the planned section, the Checks) was reviewed above and is true on the instances computed.

## Not verifiable

- The truth of the statements marked T2 (3.3, 3.4(a), 3.5(c), 3.6, 4.1(b), 4.3, 4.4(b), 5.3(a), 5.5, 5.6(b), 6.4, 7.3, 8.1(b), 8.2) beyond the instances computed and the agreement of their hypotheses with the source statements: the source is a formal development that was read as text and not built.
- That the declarations behind 9.1 and 9.2 are closed terms: nothing was elaborated in this lane.
- The files of OAI26lib outside the sample (among them FR/ResidueBasis, FR/AlmostOrthogonal, UT/Basic, UT/Congruence, UT/Degree, AR/FrameAction, AR/CoarseReduction, AR/Plucker, AR/MonomialGrid, AR/StrictDisplacement, AR/BasisDescent, AR/RationalPotency, NA/NormedSpace/Basis): not opened this round.
- What the README says of ResolutionInPositiveCharacteristicPartII, PartIII, PartVI and PartVII: these parts have filed texts on the board and no design, so the sentences about what they prove or define could be compared with their filings only.
- Ownership against open pull requests was checked by searching the READMEs at their heads; the companion Lean file does not exist at this stage, so no name clash could be checked, and this lane does not elaborate.

## Source issues

- none

## For the human reviewers

- **Licence.** OAI26lib is under Apache-2.0 with the copyright placeholder unfilled and no copyright line in its Lean files (filed text, licence field); the package's Lean file will restate its definitions. A human should read the licence before the port.
- **Not tested.** The filed status "proved in the collection's Lean development" for 9.1 and 9.2 rests on reading two declarations (in AR/BasisDescent.lean and AR/RationalPotency.lean); no build confirms it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "547044fc9178012df452705369cf7dd31b89aee6", "job": "REV-DESIGN-ResolutionInPositiveCharacteristicPartIV", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
