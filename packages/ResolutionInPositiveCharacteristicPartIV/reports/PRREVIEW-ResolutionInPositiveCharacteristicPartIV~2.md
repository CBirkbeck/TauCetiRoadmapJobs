# Review of ResolutionInPositiveCharacteristicPartIV (pull request #9179 at 34cbf87)
**Verdict:** accepted

**Summary.** The earlier blocking finding is repaired: the unipotent-descent headline now requires a point over the ground field. The full review found no remaining blocking mathematical or dependency defect. There is one small correction concerning renumbering competing supplier additions, and no format notes. The adaptation of declarations from OAI26lib leaves a licence question for the human reviewers.

## C01 — The competing additions to PadicFunctionalAnalysis §1.5 still need distinct numbers when they merge

The three additions cannot retain the same identifier. In `TauCetiRoadmap/PadicFunctionalAnalysis/README.md`, line 451, pull request #7833 adds “Descent of max-norm distances”, #8480 adds “Distances for weighted max-norms”, and this pull request adds the shear form of orthogonalisation. The second to merge renumbers its addition and its citations; the same applies to the third. The description now records this correctly. When rebasing onto an earlier addition, update this roadmap's references in the Conventions, 8.2, the Layer 8 Dependencies, Scope and ownership, and the supplier contract together.

## Verified sound

Earlier review dispositions:

- R01: repaired. The Summary, lines 29–32, now says “a point with coordinates in `k` and wound stabiliser”. In the earlier counterexample, `w = (X,1)` over `k[X]` is not such a point. Section 5.3(b) and OAI26lib, AR/UnipotentDescent.lean, `entries_mem_of_woundStabilizer`, require exactly this hypothesis.
- C01: the description defect is repaired. Its supplier-addition paragraph now says “These are competing additions to PadicFunctionalAnalysis, not prerequisites of this pull request”. The remaining renumbering obligation is C01 above.
- C02: repaired. The Layer 9 opening, lines 1704–1707, and ownership paragraph, lines 1842–1844, now identify “the statement (AC)_k of ResolutionInPositiveCharacteristicPartIII §4.2”. That section at the open head states the scale hypotheses and Abhyankar conclusion being cited.

In the computations below, Laurent-series examples have `‖t‖ = 1/2`, and p-adic examples have `‖p‖ = 1/p`. Negative controls test a hypothesis by removing it; they are not counterexamples to the stated theorem.

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| Conventions; residue | `0, 1, t, t⁻¹` in `𝔽_p((t))` | Norms `0,1,1/2,2`; extended residues `0,1,0,0`; residue of `t·t⁻¹` is `1`, not `0·0` | Off-ball extension is not claimed multiplicative | none |
| 1.1 frames and multiplication | `U_0,U_1`; `e₀₁(a)e₁₂(b)` in `U_3` | Trivial groups; corner entry `ab`, while reversed product has corner `0` | Column convention and noncommutativity agree | none |
| 1.2 frame norm; Lean `frameNorm` | Entries `g₀₁=p⁻¹,g₁₂=1,g₀₂=p⁻³`; `n≤1` | Norm `max(1,p,1,p^(3/2))=p^(3/2)`; empty supremum `0`, frame norm `1` | Weighted norm, including empty indices, agrees | none |
| 1.2 multiplication and inverse | `e₀₁(p⁻¹)e₁₂(p⁻¹)`; inverse; real `e₀₁(1)²` | Product and inverse norms `p`; largest entry norm `p²`; real square has norm `2>1` | Ultrametric hypothesis is essential | none |
| 1.3 reduction | `e₀₁(p⁻¹)` and `e₀₁(1-p⁻¹)` | Each extended reduction is `1`; product reduces to `e₀₁(1)` | Multiplicativity is correctly restricted to integral frames | none |
| 2.1 bounded series and reduction | Coefficient norms `1-1/(m+2)` in an all-radii field; `ΣT^m` | First series: norm `1`, reduction `0`, not Tate; second: norm `1`, reduction `ΣT^m`, not polynomial | Tate hypothesis distinguishes the kernel and polynomial reduction | none |
| 2.2 motions | `t↦t+tT`; `s↦s+T` over `𝔽_p(s)((t))` | First displacement `1`, reduction constant; second reduction sends `s̄` to `s̄+T` | Strict distance bound is sufficient, not necessary | none |
| 3.1 finite-family distortion | `(0)`; `(1+t)` at `p=2`; empty family | Distortion of `(0)` is `1` but dependent; `1+(1+t)=t` forces bound `≥2`; empty distortion `1` | Nonzero-family qualification is needed | none |
| 3.2 residue and orthonormal p-bases | Hahn `𝔽_p(s)((t^ℝ))`; `𝔽_p((t))` | First: p-ranks `(1,1)`, basis `s` has distortion `1`; second: p-ranks `(1,0)`, value index `p` | All radii excludes the second case | none |
| 3.3 small-distortion extension; Lean theorem | Empty initial family; full initial basis; trivial norm | Constant p-monomial forces `b≥1`; full basis needs `0` new elements; a dense subset in the trivial norm equals the field | Quantifiers and boundary cases agree | none |
| 3.4 dense-subring and residue lifts | `R=F=𝔽_p(s)((t^ℝ))`, generator `s` | `‖s‖=1`, residue `s`, p-rank `1`, distortion `1`; numerator/denominator normalization preserves their quotient | Matches both lifting clauses | none |
| 3.5 perturbation bounds | `δ≤a·max(δ^p,r)`, `aδ<1`, `p=2,3`; `r=0` | For `δ>0`, `aδ^p≤(aδ)δ<δ`, hence `δ≤ar`; at `r=0`, `δ=0` | Bound and uniqueness agree | none |
| 3.5 bounded-series existence | Prescribe `t↦t+T` in `𝔽_p((t))` | Inverse coefficients are `(-1)^m t^(-m-1)`, norms `2^(m+1)`, unbounded | Strict perturbation threshold excludes this prescription | none |
| 3.6 largest contractive radius | `σ(t)=t+T`; constant motion; radius `0` | Contractive radii satisfy `r≤1/2`; constants allow every radius; at `0` positive degrees contribute `0` | Nonconstant and positive-radius clauses agree | none |
| 4.1 anisotropic leading terms | `(X^p,-X^p)` at `(X,X)`; `(X^p,aX^p)` after adjoining `a^(1/p)` | First sum `0` on a nonconstant tuple; second sum at `(a^(1/p),-1)` is `0`, also for `p=2` | Anisotropy and p-independence after extension are necessary | none |
| 4.2 laws in a column kernel | `x^p y-xy^p` over `𝔽_p`; paths `(aT,bT)` and `(T,T²)` | Linear paths give `0`; curved path gives `T^(p+2)-T^(2p+1)≠0` | All based polynomial paths detect finite-field laws | none |
| 4.2 normalization at zero | Constant law `1` with column polynomial `X^p-X` | Column value `1^p-1=0`, but law value `1≠0` | The zero-value hypothesis excludes it | none |
| 4.3 anisotropic presentation; Lean theorem | `f=0`; `f=xy`; `x^p+b^p y^p` | Empty presentation generates `{0}`; `xy` attains every element via `(x,1)`; last polynomial is `(x+by)^p` | Empty case, presentation equivalence and shear agree | none |
| 4.4 character splitting; Lean theorem | `U_2`, characters `g₀₁` and `g₀₁^p`; zero character | Choose `c(g)=g₀₁`, `s(y)=e₀₁(y)`, `P=X` or `X^p`; then `c(s(y))=y`; zero uses empty coordinates | Splitting laws have the stated direction | none |
| 5.1 frame actions | Standard `U_2` action, reverse rank; `g₀₁=T^d,x₁=T^d` | Displacement in coordinate `0` is `T^(2d)`; coordinate `1` displacement is `0`; degree bound `2d` | Triangular convention and degree bound agree | none |
| 5.2 wound stabilisers/reduction | `(0,t)` versus `(0,1)`; `(0,ε)` over `k[ε]/ε²` | First is wound but reduces to `(0,0)`; second has wound reduction; `e₀₁(εT)` fixes the third since `ε²=0` | Reducedness is not silently assumed; based paths detect nilpotents | none |
| 5.3 unipotent descent; Lean theorem | Standard action, constant `w=(0,1)`; previous `w=(X,1)` | `e₀₁(r)w=(r,1)∈B²` iff `r∈B`; previous nonconstant point gives `(0,1)` under `e₀₁(-X)` | Repaired Summary excludes the previous counterexample | earlier R01 repaired |
| 5.4 field change | Contractive field map; residue extension `s↦u^p` | Bounds on `x` and `x⁻¹` force `‖f(x)‖=‖x‖`; residue relation `u^p-s=0` destroys p-independence | Isometry and residue hypothesis match the source | none |
| 5.5 norm gap; Lean theorem | Standard `U_2`, `x=(0,1)`; trivial action | First image is `(g₀₁,1)`, integral exactly when `‖g₀₁‖≤1`; trivial action allows `1<‖g‖≤Δ` | Wound reduction is essential | none |
| 5.5 residue preservation | `s=u^p`, `v=(u/t,1/t)`, `p=2,3` | `v₁^p-sv₂^p=0`; both coordinate norms are `2` | Extension without residue p-independence fails the leading-term test | none |
| 5.6 integral ratio; Lean theorem | `K=M`, choose `a=g`; compare `a=1`, `g=e₀₁(c)`, `‖c‖=1` | First ratio norm `1`; second ratio norm `1` but reduction `e₀₁(-c̄)≠1` | Integral ratio is not confused with congruence to one | none |
| 6.1 potent arcs | Constant map; `t↦t+tT`; rescale by `c` | Displacement `0`; inverse coefficients all have norm `2`, so not Tate; rescaled coefficient norm is `‖a_m‖‖c‖^m` | Potency includes Tate decay and exact radius normalization | none |
| 6.2 metric ultrapowers | Proper field `ℚ_p`; rational approximations to `√2` | Ultrapower of `ℚ_p` is `ℚ_p`; over `ℚ`, positive `|q_i²-2|` tend to `0` | Specialisation is approximate, not an exact rational solution | none |
| 6.3 diagonal data | Constant sequence `z`; rational Cauchy sequence tending to `√2` | Diagonal norms equal `‖z‖`; nested rational balls have intersection empty in `ℚ` | Proper countably complete filter rules out a datum on `ℚ` | none |
| 6.4 ambient-field existence; Lean theorem | Complete proper `F=𝔽_p((t))` | Metric ultrapower gives `E=Ω≅F`; constant norms remain `‖x‖`; ambient algebraically closed field has all positive radii | Simultaneous data are consistent; source construction supplies them | none |
| 7.1 defect fields and coordinate bases | `n=0`; powered coordinate with exponent `0` | Empty p-sum map is Frobenius, injective in a field, so defect fails; `t_i^(p^0)=t_i` | Empty defect field excluded; powered-coordinate indexing agrees | none |
| 7.2 inseparable defect | Hahn example above; `𝔽_p((t))` | Hahn: `p=1·p`; Laurent: `p=p·1`, despite residue p-rank `0<1` | All-radii hypothesis is necessary in both directions | none |
| 7.3 strict bound; Lean theorem | Constant Frobenius-twisted map; `e=0`; marker coefficients | Positive coefficients `0≤(1/2)‖x‖^(p^e)`; `p^0=1`; reduction constant iff positive coefficients have norm `<1` | Lean coefficient form matches the bounded-series statement | none |
| 8.1 Plücker data | `n=d=r=1`; `U_2` dual action | `w=(-Y,1)` gives `-Y+Y=0`, normalized minor `1`; dual sends `(w₁,w₂)` to `(w₁,w₂-cw₁)` | Equations, inverse action and marks agree | none |
| 8.2 monomial grids | `𝔽_p(t^p)⊂𝔽_p(t)`; vertical `t` over `𝔽_p(s)` | Horizontal basis has `p` monomials; `C_e(t^(pf+e))=t^f`; `pf+e≤pN` implies `f≤N` | Window shrinkage and basis size agree | none |
| 8.3(i) existence: denominator step | Grid denominator `J≠0`, `j=cJ`, `‖c‖=‖J‖⁻¹` | `‖j‖=1`; `C_e(j^p x)=jC_e(x)`; summing gives `Σa^eC_e(j^p x)^p=j^p x` | Source construction supplies the finite window containing these terms | none |
| 8.3 Cartier data | Orthonormal basis; norm-one basis `(1,1),(1,1+t)` | Orthonormal coordinates satisfy `max‖c_i‖=‖x‖≤1`; `(0,1)` has coordinates `(-t⁻¹,t⁻¹)`, norm `2`, in the second basis | Orthonormality, not unit norms alone, gives integrality | none |
| 9.1 named emptiness statement | `n=0`; complete algebraically closed ambient field | Defect clause at `n=0` is false; `IsEmpty` therefore true; source proves the general instance without an admitted term | Named proposition retains the filed status | none |
| 9.2 named potent-arc theorem | `n=0`; spherically complete field with all radii | Empty family is p-independent; in the second case residue rank `n`, so `n<n` is false | Both cases are correctly outside the hypothesis | none |
| PadicFunctionalAnalysis §1.5 | `(1,1),(1,1+p)` in `ℚ_p²`; zero family | Shear gives `(1,1),(0,p)`; `max(‖a‖,‖a+bp‖)=max(‖a‖,‖bp‖)`; zero-family bounds are `0≤0` | Exact shear and degenerate case agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProfiniteCohomologyPartII §1.1 | yes (main) | yes | factorisation and elementary frames |
| 1.1 | ProfiniteCohomologyPartII §1.3 | yes (main) | yes | entrywise map and adjacent quotient |
| 2.1 | RestrictedPowerSeries §0.1 | yes (main) | yes | restricted-series subring |
| 2.1 | RestrictedPowerSeries §1.1 | yes (main) | yes | Gauss norm |
| 2.1 | RestrictedPowerSeries §3.3 | yes (main) | yes | Tate reduction; cited as comparison |
| 2.1 | RestrictedPowerSeries §7.1 | yes (main) | yes | bounded series on open discs |
| 2.2 | JetSchemesAndArcSpaces §0.2 | yes (main) | yes | infinite Hasse–Schmidt maps |
| 3.1 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | field p-bases |
| 3.1 | MetricUltraproductsOfNormedRings §6.5 | yes (open head) | yes | finite p-basis distortion; family extension is owned here |
| 3.1 | PadicDifferentialEquationsAndRigidCohomology §RD.0.48 | yes (main) | yes | valuation p-bases |
| 3.2 | MetricUltraproductsOfNormedRings §5.4 | yes (open head) | yes | centre-nested completeness |
| 3.2 | DefectOfValuedFields §2.3 | yes (main) | yes | maximal fields; comparison |
| 3.2 | DefectOfValuedFields §2.5 | yes (main) | yes | inseparable-defect comparison |
| 4.1 | AdditivePolynomialsAndWoundUnipotentGroups §1.1 | yes (main) | yes | p-polynomials are additive |
| 4.1 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes (main) | yes | Tits lemma and separable descent |
| 4.1 | DerivedDeRhamCohomology §0.23 | yes (main) | yes | p-bases |
| 4.3 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes (main) | yes | degree-lowering shear |
| 5.2 | AdditivePolynomialsAndWoundUnipotentGroups §5.1 | yes (main) | yes | pointed property (W) |
| 5.3 | AdditivePolynomialsAndWoundUnipotentGroups §3.6 | yes (main) | yes | Tits lemma |
| 5.5 | MetricUltraproductsOfNormedRings §1.2 | yes (open head) | yes | reduced-product norm |
| 5.5 | MetricUltraproductsOfNormedRings §2.1 | yes (open head) | yes | reduced-product ring |
| 5.5 | AdditivePolynomialsAndWoundUnipotentGroups §6.5 | yes (main) | yes | anisotropic principal part; comparison |
| 5.5 | AdditivePolynomialsAndWoundUnipotentGroups §9.1 | yes (main) | yes | rescaling argument; comparison |
| 6.1 | JetSchemesAndArcSpaces §0.2 | yes (main) | yes | Hasse–Schmidt maps |
| 6.1 | MetricUltraproductsOfNormedRings §6.4 | yes (open head) | yes | specialisation of polynomial norms |
| 6.2 | MetricUltraproductsOfNormedRings §2.4 | yes (open head) | yes | diagonal map |
| 6.2 | MetricUltraproductsOfNormedRings §3.1 | yes (open head) | yes | norm equals ultralimit |
| 6.2 | MetricUltraproductsOfNormedRings §3.6 | yes (open head) | yes | finite-part presentation |
| 6.2 | MetricUltraproductsOfNormedRings §6.4 | yes (open head) | yes | closed conditions and specialisation |
| 6.2 | MetricUltraproductsOfNormedRings §6.5 | yes (open head) | yes | p-bases pass to ultrapowers |
| 6.3 | MetricUltraproductsOfNormedRings §5.3 | yes (open head) | yes | countable saturation |
| 6.3 | MetricUltraproductsOfNormedRings §5.4 | yes (open head) | yes | spherical completeness |
| 6.4 | MetricUltraproductsOfNormedRings §2.4 | yes (open head) | yes | induced maps |
| 6.4 | MetricUltraproductsOfNormedRings §5.1 | yes (open head) | yes | diagonal choice |
| 6.4 | MetricUltraproductsOfNormedRings §5.5 | yes (open head) | yes | completeness of ultrapowers |
| 6.4 | MetricUltraproductsOfNormedRings §6.1 | yes (open head) | yes | algebraic closedness |
| 7.2 | DefectOfValuedFields §1.1 | yes (main) | yes | fundamental inequality |
| 7.2 | DefectOfValuedFields §2.1 | yes (main) | yes | inseparable defect |
| 7.2 | DefectOfValuedFields §2.5 | yes (main) | yes | finite p-degree criterion |
| 8.1 | AlgebraicModuliForArithmeticGeometry §1.3 | yes (main) | yes | signed maximal minors; comparison |
| 8.1 | GroebnerGeometry §5.2 | yes (main) | yes | algebra of maximal minors; comparison |
| 8.2 | ResolutionInPositiveCharacteristicPartV §2.1 | yes (open head) | yes | Cartier coefficients |
| 8.2 | PadicFunctionalAnalysis §1.5 | yes (this head) | yes | exact shear; this addition, C01 |
| 8.3 | ResolutionInPositiveCharacteristicPartV §2.1 | yes (open head) | yes | Cartier coefficients |

- Source locators: all 15 seeded sections, plus 3.5, 3.6, 5.3, 5.5, 5.6, 6.3, 6.4, 7.3 and 9.2, checked against OAI26lib at commit 25d68c0; declarations and surrounding hypotheses read, including the proof steps used in 4.2 and 8.3. These are Lean-file locators, with no printed theorem or page numbers. No locator is marked unverified in the README.
- Pinned library: 15 principal declarations checked, including `upperUnitriangularGroup` and `UpperUnitriangularGroup.map` (TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/Basic.lean:123,244), `HasGaussNorm.subring` and `norm_le_iff` (TauCeti/RingTheory/PowerSeries/Bounded.lean:63,135), `IsPIndependent` (TauCeti/FieldTheory/Frobenius/PIndependent.lean:184), `IsPBasis` and `finrank_fieldRange_frobenius` (TauCeti/FieldTheory/Frobenius/PBasis.lean:97,398), unit-ball and orthogonality declarations named in the contracts. None supplies a sorried headline already.
- Supplier citations: 44 numbered external items on Needs lines, covering 12 roadmaps, resolved above; the additional Check references to MetricUltraproductsOfNormedRings §§3.7 and 6.3 and the Part III §4.2 consumer reference also resolve. The PadicFunctionalAnalysis shear addition preserves the existing text and supplies the exact spherical case used by 8.2.
- Automatic checks: all passed at this head, including the targeted build, dependency check, section check and supplier-gap check; none set aside. Independent dependency and section runs returned the output below. The outside-folder diff, excluding the two authorised folders, is empty; metadata has `core = true`; no fingerprint transition is due for this new roadmap.
- Elaboration: `lake env lean` on Suggested.lean succeeded with exactly eight `sorry` warnings. A scratch copy tried `rfl`, `simp`, `infer_instance` and `assumption` on every admitted theorem; none closed. All 30 named declarations were checked with `#check @name`; no needed binder disappeared. In 5.5, the explicit characteristic of the target field follows from the field map and agrees with the prose.
- Filed text: 14 numbered sections compared, together with scope, conventions and ownership (17 sections in total); departures: none. The source-proved but locally unasserted statuses of filed §14(a),(b) are retained in 9.1,9.2; §14(c) is carried by the citation of ResolutionInPositiveCharacteristicPartIII §4.2. The filed end goals are retained in the opening and PR description.

Seeded source locators (OAI26lib at commit 25d68c0; definitions and their standing binders included):

| target | source locator | comparison |
|---|---|---|
| 1.2 | UT/Norm.lean, `norm_le_iff_upper`, `norm_mul_le_max`, `norm_inv`, `norm_div_eq_of_le_one` | Weighted exponents, lower bound one and ultrametric hypotheses agree |
| 2.1 | NA/BoundedSeries/CoefficientReduction.lean, `reduceCoeff_eq_zero`, `IsTate.reduceCoeff_eq_zero`, `IsTate.reduceCoeff`, `exists_reduceCoeff` | Coefficientwise kernel differs from the norm-open ball until Tate decay is imposed |
| 3.2 | FR/ResidueBasis.lean, `isOrthonormalPBasis_spherical`, `pRank_residue_eq` | Spherical completeness and all radii are retained |
| 3.3 | FR/AlmostOrthogonal.lean, `PMonomialBound.extend_mem`, `exists_isPBasis_pMonomialBound_mem` | Completeness, finite rank, dense set and strict slack agree |
| 4.1 | RT/AnisotropicPresentation.lean, `eq_zero_of_columnMap_eq_zero`, `map_of_isPIndependent` | Based polynomial paths and preservation of p-independence agree |
| 4.2 | RT/AnisotropicPresentation.lean, `eq_zero_of_anisotropic_presentation` | Infinite-field natural-law clause agrees; all-fields clause has the separate polynomial-path argument |
| 4.4 | UT/Character.lean, `RetractSubgroup`, `CharacterSplitting`, `exists_splitting` | Naturality, additivity on the subgroup and both section identities agree |
| 5.1 | AR/FrameAction.lean, `FrameAction`, `degree_act`, `reduceCoeff_act` | Triangular displacement and uniform weighted-degree bound agree |
| 5.2 | AR/FrameAction.lean, `WoundStabilizer`, `WoundReduction`, `woundStabilizer_iff_polynomial_series` | Based paths, integral tuple and residue condition agree |
| 5.4 | AR/WoundReduction.lean, `WoundStabilizer.map`, `WoundReduction.map`, `isPIndependent_map_residue` | Infinite residue/base field and finite p-basis conditions agree |
| 7.2 | AR/DefectField.lean, `DefectField`; DefectOfValuedFields §2.5 | Source supplies the rank defect; supplier supplies the finite p-degree defect criterion |
| 8.1 | AR/Plucker.lean, `Word`, `action`, `exists_integral_coordinates` | Tensor indices, inverse dual action, normalized minor and relation-spanning hypothesis agree |
| 8.2 | AR/MonomialGrid.lean, `MonomialGrid`, `coeff_mem_window`, `exists_cartier_denominator`, `exists_orthonormal_frame` | Vertical windows, Cartier shrinkage, denominator and scalar hypotheses agree |
| 8.3 | AR/CartierFrame.lean, `CartierFrame`, `exists_cover_of_finite` | Complete coordinate basis, finite covering set and Cartier presentations agree |
| 9.1 | AR/BasisDescent.lean, `DefectField.isEmpty` | Complete algebraically closed characteristic-p field and arbitrary finite p-degree agree |

Independent check output:

```text
depcheck: 151 roadmaps, 784 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad); ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against f4e66f83ce6e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The headline inventory is 3.3, 4.3, 4.4(b), 5.3(a), 5.5(a), 5.6(b), 6.4, 7.2, 7.3 and 8.3(i), together with the two named propositions 9.1 and 9.2. Suggested.lean states the eight statable theorems and defines both propositions. Its docstring identifies the missing valued-field defect carrier for 7.2 and the missing Plücker frame action for 8.3(i). Object searches of the pins found no such carriers; the residue helper extends the native residue map outside the unit ball and does not duplicate that map's domain.

Downstream use: DE_p (9.1), 9 clauses: prime → `Nat.Prime`; normed, ultrametric, complete, algebraically closed, characteristic-p ambient field → the five Mathlib classes; degree → `Fin n`; defect data → 7.1 `DefectField`, using 6.1–6.3 and native p-bases/unit balls; emptiness → `IsEmpty`. The proposition is declared at the pins, not replaced by a stand-in.

Downstream use: PA_p (9.2), 8 clauses: complete ultrametric characteristic-p field → Mathlib classes; perfect ground field → `PerfectRing`; all radii → the norm equation on `k`; finite p-basis → `TauCeti.IsPBasis`; dense generated field → `Subfield.closure` and `Dense`; residue rank deficiency → `TauCeti.IsPIndependent` on the unit-ball residue field; radius-one potent arc → 6.1 `IsPotentArc`; universe → the common `Type u`. Its source theorem has these hypotheses.

Downstream use: strict displacement (7.3, consumed by ResolutionInPositiveCharacteristicPartVI Layer 10), 10 clauses: ambient field → Mathlib classes; defect field → 7.1; intermediate complete field → `Subfield` and `CompleteSpace`; orthonormal p-basis → native `IsPBasis`, unit norms and 3.1; twisted bounded map → coefficient bounds on `PowerSeries`; constant term → `PowerSeries.constantCoeff`; Tate coordinates → `PowerSeries.IsRestricted`; constant marker reduction → positive coefficients of norm `<1`; twisted basis reduction → `residue` and p-power witnesses; uniform `c<1` → the coefficient conclusion. Comparing the elaborated signature introduced no extra mathematical hypothesis.

Overlap check: read ResolutionInPositiveCharacteristicPartVII (#9143), ResolutionInPositiveCharacteristicPartVI (#9165), MetricUltraproductsOfNormedRings (#7675), ResolutionInPositiveCharacteristicPartII (#9181) and ResolutionInPositiveCharacteristicPartIII (#9170); no main-roadmap closest match was listed. MetricUltraproductsOfNormedRings §6.5 owns finite p-basis distortion; 3.1 and 3.5 explicitly extend it here to finite families and perturbation. Parts VI and VII cite this roadmap for frames, wound reduction, potent arcs and defect fields; VII owns the proofs of the named propositions. Parts II and III own formal motions and the algebraic/valuation constructions distinguished in the Conventions. Searches across main, open heads and board packages found no competing owner of these new objects; the other occurrences of “diagonal datum” concern Shimura data.

Source independence: 20 passages compared with one source, OAI26lib; no copied expository passage found. OAI26lib has the largest share, all 36 explicit file/declaration locator groups. Its module organisation was compared with the roadmap: independent. UT and NA supply Layers 1–2, FR and RT are combined in Layers 3–4, and AR is split among Layers 5, 7, 8 and 9. The stated dependencies force norms before the norm gap, p-bases before Cartier data, and defect data before the named emptiness proposition.

Research link: The README connects these normed-field and unipotent results to the OpenAI collection's log-resolution route (OpenAI, 2026), then to the conditional function-field BSD statement of DivisorClassesOnSurfacesOverFiniteFields. Section 7.2 identifies the residue-rank condition with inseparable defect. This connection rests on the README, the downstream roadmap and the source declarations read, not on a refereed publication of the new engine.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) covers the unrefereed OpenAI/math source and the published-mathematics, personal-mathematics and importance tests. The field is mathematics: normed fields, unipotent algebra and resolution. Source owner OpenAI does not match CBirkbeck. The lowest rung uses pinned unitriangular groups, bounded series and p-bases.

## Beyond the filed text

The additional explicit prerequisites are perturbation and its largest contractive radius (3.5–3.6), the all-fields polynomial-path argument in 4.2(a), the residue lift in 3.4(b), and the general field form of 7.2. They expand the filed proof routes without replacing the filed targets. The shear addition is the general statement requested by filed §3 of board issue 40713, now in PadicFunctionalAnalysis §1.5; the distortion extension is retained here under the supplied ownership arrangement.

## Not verifiable

- OAI26lib was read as source text, not rebuilt. `DefectField.isEmpty` and `exists_potent_arc_of_residue_rank_lt` have proof bodies at the pinned source commit; their complete import closures were not independently kernel-checked. The 39 retrieved source files contain no `sorry` or `axiom` command.

## Source issues

- none

## For the human reviewers

- Licence: assess the adaptation of OAI26lib declarations in `TauCetiRoadmap/ResolutionInPositiveCharacteristicPartIV/Suggested.lean`: retract characters, frame actions, diagonal and defect data, and the strict-bound theorem follow openai/math's UT/Character, AR/FrameAction, NA/Saturation/Diagonal, AR/DefectField and AR/StrictDisplacement files.
