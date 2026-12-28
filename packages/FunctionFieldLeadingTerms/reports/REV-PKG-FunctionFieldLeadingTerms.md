<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48368#issuecomment-8144107685 -->
Review (claude) of 5469cc1

Verdict: accepted

**Source independence:** 18 passages compared with 2 sources, none shared; largest share OAI26lib, 25 of 27 source lines; contents compared with OAI26lib (its folders; a formal library has no table of contents): independent

**Research link:** The incomplete L-function and the twisted length test are steps of the function-field Birch–Swinnerton-Dyer route of OpenAI (2026): OAI26TCD Theorem 1.2 and Lemma 13.12, and the assembly file of OAI26lib, read at their locators; 4.23 is Grothendieck's cohomological Euler product applied to `V_ℓA`. Rests on the README's Summary and Provenance and on these two sources.

**Scope:** in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the test of published mathematics for OAI26lib (github.com/openai/math, not refereed), which carries the classes, cells and length statements; I read its declarations. Field: arithmetic geometry. The general forms 4.23 and 5.24 rest on DeligneWeightsAndPurity §1.10, whose source line cites Deligne's Weil I; I did not reopen that venue. No author matches the pull request's.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no statement, Check or route sentence that I computed or opened is false, the Lean file elaborates with `sorry` as its only warning, and every supplier section and library declaration it cites exists and states what is used. There is no finding. One small correction (the form of the supplier citations on the `*Needs:*` lines, to be restored at the port) and three format notes are left for the port, none blocking. Three points are for the human reviewers: the ownership of the fraction vocabulary against TransferToTheTorus's triage, the place of TransferToTheTorus in the merge order, and two Lean definitions that agree with the cited formal library.

## C01 — The six family suppliers are cited on the `*Needs:*` lines in a parenthetical form whose section ids no tool reads, so the section-level supplier edges of 18 sections are not recorded.

A scheduler that reads the `*Needs:*` lines learns that 1.26 needs NeronModelsAndHeightsPartII, but not that it needs its §1.1; the same holds for every citation of NeronModelsAndHeights, NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI, AbelianDualityAndLifting and AbelianDualityOnTori (the Conventions bullet "Citations", line 71, announces the form `NeronModelsAndHeightsPartII (its section §1.1, clause (a))`). I checked both halves. The roadmap-level edges are read: with this roadmap placed before NeronModelsAndHeights in a copy of the merge order, the dependency check reports the five later suppliers at the `*Needs:*` lines 357, 408, 441, 517, 647, 685, 774, 1064, 1121 and 1156. The section ids are not: the section check reports nothing for `AbelianDualityOnTori (its sections §§1.3 and 1.13)` although this roadmap has no section 1.13, so the ids are read neither as the supplier's nor as this roadmap's own. The signed form cannot be used today: on a copy with `NeronModelsAndHeightsPartII §1.1` in the `*Needs:*` line of 1.26 the section check answers that no roadmap has that name, the supplier being a package on the board and not yet in the tree.

The smallest change is at the port, when the suppliers (all earlier in the merge order) are in the tree: write each of these citations in the signed form the Dependencies paragraphs already use (`NeronModelsAndHeightsPartII §1.1`, `AbelianDualityOnTori §§1.1, 1.3 and 1.13`, clauses after the id in parentheses), and drop the "Citations" bullet of the Conventions. Nothing changes in any statement.

## N01 — The Conventions bullet "Acceptance test" (line 133) calls the `ℓ`-adic reading of a lead (1.3(b)) one of "the two headline statements", while the Summary lists four headlines of which 1.3(b) is the last equality of the third; the module docstring of `Suggested.lean` says it correctly. Say "the headline 3.22 and the last equality of the third headline".

## N02 — The entry [OAI26lib] of the References lists the files under `AlgebraicGeometry/FunctionFieldBSD` and `LinearAlgebra/DeterminantDerivative.lean`, but not `FrobeniusPolynomials/{Spec, Division, Tate}.lean` nor `NumberTheory/Transcendence/{Deep/ATower, Deep/ATower/Finite, MixedTate/AV/Division}.lean`, which 3.9 and 4.13 cite; the manifest has them. Add them to the entry.

## N03 — Three Checks point at sections their `*Needs:*` lines do not list: the fourth Check of 1.3 at 1.26 and 1.5(b), and the second Check of 4.12 at AbelianSchemesAndArithmeticModuli §A3.2. Each is an illustration, creates no cycle and is not used by the statement; a clause "(used by the Check only)" would say so.

## Verified sound

**Elaboration.** `lake env lean` on `packages/FunctionFieldLeadingTerms/Suggested.lean`, from the content checkout at its pins: two warnings, both `declaration uses 'sorry'` (lines 83 and 102), nothing else. No `set_option`, no sorry'd data, no `lemma`, two imports (`Mathlib.LinearAlgebra.Matrix.Determinant.Basic`, `Mathlib.NumberTheory.Padics.RingHoms`), both present at the pin. The six elaborated signatures were compared with the README: `Fraction` (1.1(a)), `Fraction.eval` (1.1(a), `0` at a pole by division in a field), `Fraction.IsLead` (1.3(a)), `Fraction.IsLead.valuation_eval_probe` (1.3(b), eventually in `m`), `ellLength` (Conventions, `0` on an infinite type through `Nat.card`), `ellLength_twoTerm` (3.22, with `m₀` chosen before `d`). No declaration uses a section variable.

**Padding probe, both sorried theorems.** On a scratch copy each `sorry` was replaced by `first | rfl | simp | infer_instance | (intros; simp_all) | exact?`: both are left with unsolved goals. Neither restates a definition, mirrors a Check or treats a boundary case. The four definitions have real bodies and each is used by a stated theorem.

**Headline theorems** (from the Summary): (1) rationality and independence of `ℓ` on every base, 4.23: not statable, named in the docstring with the missing carriers (Frobenius on Tate modules of fibres, Euler products over closed points, compactly supported `ℓ`-adic cohomology with Frobenius); (2) the length of a twisted square, 3.22: stated, `ellLength_twoTerm`; (3) the étale twisted length test, 5.24: not statable, named in the docstring, its last equality 1.3(b) stated; (4) the formal library's route, 4.15(a) and 5.20(b): not statable, named in the docstring. I confirmed the absences at the pin: Tau Ceti's only compact-support cohomology is singular (`TauCeti/AlgebraicTopology/Singular/Twisted/CompactSupport/Relative.lean`), and no declaration for fitted Frobenius polynomials, pockets or frames exists there.

**Backticked names of this roadmap's own** in the README: `Fraction`, `Fraction.eval`, `Fraction.IsLead`, `Fraction.IsLead.valuation_eval_probe`, `ellLength`, `ellLength_twoTerm`; all six are declared.

**Library declarations opened at the pin** (name; file; line): `HasUniqueDiv` (Mathlib/Algebra/Group/Monoid.lean, 572; injectivity of `n • ·` for `n ≠ 0`, on an additive monoid); `PowerSeries.xLogDeriv`, `signedLogDerivCoeff`, `signedLogDerivCoeff_mul`, `_inv`, `_one`, `_prod`, `PowerSeries.eq_of_X_mul_derivative_eq_mul` (TauCeti/RingTheory/PowerSeries/Derivative.lean, 390, 410, 428, 441, 435, 456, 258; `signedLogDerivCoeff n u = (−1)^n · coeff (n+1) (xLogDeriv u)`, so `gh_(n+1) = (−1)^n` times it, as 1.1 says); `Matrix.charpolyRev`, `Matrix.eval_charpolyRev` (Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean, 290, 327); `RingHom.map_det` (Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean, 320); `Matrix.mul_coeff_charpolyRev_eq_neg_sum` (TauCeti/LinearAlgebra/Matrix/Charpoly/Newton.lean, 220); `Matrix.mk_trace_pow_succ_mul_charpolyRev` (TauCeti/LinearAlgebra/Matrix/Charpoly/Zeta.lean, 99); `Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd` (Mathlib/Algebra/Polynomial/Div.lean, 555); `Padic.valuation_ratCast` (Mathlib/NumberTheory/Padics/PadicNumbers.lean, 1077); `PadicInt.valuation` (Mathlib/NumberTheory/Padics/PadicIntegers.lean, 343, `ℕ`-valued); `PadicInt.toZModPow` (Mathlib/NumberTheory/Padics/RingHoms.lean, 446); `AddCommGroup.zmodModule` (Mathlib/Algebra/Module/ZMod.lean, 44); `CategoryTheory.GrothendieckTopology.Point`, `Point.sheafFiber` (Mathlib/CategoryTheory/Sites/Point/Basic.lean, 72, 277); `CategoryTheory.ObjectProperty.IsConservativeFamilyOfPoints` (Mathlib/CategoryTheory/Sites/Point/Conservative.lean, 53); `AlgebraicGeometry.Scheme.smallEtaleTopology` (Mathlib/AlgebraicGeometry/Sites/Etale.lean, 51); `AlgebraicGeometry.Scheme.pointSmallEtale`, `isConservative_pointSmallEtale`, `isConservativeFamilyOfPoints_pointSmallEtale'` (Mathlib/AlgebraicGeometry/Sites/EtalePoint.lean, 64, 124, 148); `CategoryTheory.Sheaf.IsLocallyConstantIn`, `IsLocallyConstantIn.exists_sheafFiber_iso` (TauCeti/CategoryTheory/Sites/LocallyConstant/Basic.lean, 101, 141); `RingHom.fromSpecEquivOfRangeEq`, `AlgEquiv.fromSpecFixedFieldEquiv` (TauCeti/AlgebraicGeometry/RationalPoint/FixedField.lean, 111, 215); `TauCeti.natCard_fixedField_zpowers_frobeniusAlgEquivOfAlgebraic_pow` (TauCeti/FieldTheory/Finite/SepClosedSubfield.lean, 184); `nonempty_sections_of_finite_inverse_system` (Mathlib/CategoryTheory/CofilteredSystem.lean, 110); `surjective_of_mkQ_comp_surjective` (Mathlib/RingTheory/AdicCompletion/Functoriality.lean, 446); `Module.free_of_finite_type_torsion_free'`, `Submodule.smithNormalForm` (Mathlib/LinearAlgebra/FreeModule/PID.lean, 360, 507); `Module.finBasis` (Mathlib/LinearAlgebra/Dimension/Free.lean, 343); `Matrix.length_quotient_span_range_eq_addVal_det` (TauCeti/RingTheory/DiscreteValuationRing/Length.lean, 303; rows of the matrix, colength `addVal (det M)`); `TauCeti.TateModule`, `TauCeti.TateModule.proj_surjective`, `nonempty_linearEquiv_of_natCard`, `proj_eq_zero_iff` (TauCeti/Algebra/Module/Torsion/TateModule.lean, 137, 560, 733, 765); `TauCeti.AlgebraicGeometry.AbelianScheme` (TauCeti/AlgebraicGeometry/AbelianScheme/Basic.lean, 72); `Matrix.charpoly_inv` (Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean, 313). None is missing; the namespaces are those the README writes.

**Sources: the sampled targets**, each read in the text of OAI26lib at commit 25d68c0 (line numbers of the worker's extractions).

| target | what was opened | result |
|---|---|---|
| 1.2 | LFunctions/Det.lean: `det` (20, `ofPoly A.charpolyRev`), `eval_det` (23), `ghost_det` (32, `ghost n = −tr(A^n)` for `0 < n`) | as stated |
| 1.3 | LFunctions/Defs.lean `IsLead` (80, in powers of `1 − X`); Lead.lean `exists_lead` 25, `IsLead.mul` 51, `IsLead.inv` 63, `unique_cross` 88, `Cross.eval_eq` 102; Padic.lean `IsLead.padic` 64, `padic_rat` 74, `padic_poly` 85 (`P ≠ 0`, `c ≠ 0`, `∃ C`, eventually) | as stated, same hypotheses |
| 2.7 | CompactSupportCohomology/CellTrace.lean: `Fix` 31, `FiberModel` 36, `CompactModel` 46, `Cells` 61 (fields `good`, `free`, `d`, `nat`, `d_phi`, `present`, `vanish`, `finite`, `fixed_finite` with `0 < r`, `trace` with the sign `−C1 + C2`), `CellTheory` 87 (`ℓ ≠ p`); Coast.lean `Coast` 63; Assembly/BirchSwinnertonDyer.lean: `BridgeTheory.functionBSD` 162, `BoundsTheory.functionBSD` 170, `SkeletonTrace.functionBSD` 332, `CellTheory.functionBSD` 339 | as stated |
| 2.8 | IntegralCellularCohomology/FixEquiv.lean `fixEquiv` 50 (`i : K →+* k p`, `Nat.card K = p^r`) | as stated |
| 2.25 | CompactSupportCohomology/BuildSkeleton.lean, header (14–15: the two cells) and `skeleton` 159 (`ℓ ≠ p`); CellTheory.lean, the instance at 77 | the README's description of the library's cells holds; 2.25(a)–(d) are the roadmap's own statements |
| 3.9 | IntegralCellularCohomology/Lattice.lean: `IsLattice` 29, `of_ses` 41, `coord` 115, `coord_hom` 122, `ztr_eq` 137; Moment.lean `Coordinates` 39, `coordinates` 45, `Coordinates.trace` 53 | as stated |
| 3.10 | LeadingCoefficient/DetSquare.lean: `redMat` 88, `InvCost` 180 (`A·B = B·A = ℓ^t`), `invCost_of_det` 186, `InvCost.of_le` 200, `len_red_ker` 204, `len_square` 262 (cost `n/2`, additive `u`, `v`, no lift) | as stated |
| 3.22 | IntegralCellularCohomology/Twist.lean: `estimate` 35 (bound `m²/2` from `padic_poly` at `c = 1`, `m ≥ 2K`), `cost` 48, `ratio_value` 53 | the steps 3.22 generalises |
| 4.12 | IntegralCellularCohomology/Kummer.lean: `Ready` 74, `ready` 76 (`TameTheory`, `ℓ ≠ p`, `A.AbVar`), `lattice` 84, `compact` 101, `fiber` 112 | as stated |
| 4.14 | Moment.lean: `ratio` 77, `moment` 82 (`FFPoly.Available`, `ℓ ≠ p`, `A.Good`) | as stated |
| 4.15 | IntegralCellularCohomology/Rational.lean: `rational` 31 (a prime `ℓ > p`, cells, coordinates, `moment`, `descend`), the instance of `GmRational` 46; Special.lean `GmRational` 20, `GmSign` 25; Assembly `GmRational.functionBSD` 421, `GmSign.functionBSD` 412 (five class arguments) | as stated |
| 5.16 | LeadingCoefficient/Tests.lean: `T` 30, `TΦ` 32, `twist` 34, `probe` 37, `Tame` 41, `pass` 46 | as stated |
| 5.17 | SelmerComplexes/FrameOps.lean: `fib` 21, `shift` 28, `fib_exact` 47, `good_of_acyclic` 57, `Good.shift_neg_one` 63, `good_fib` 69, `both` 72, `good_both` 97 | as stated |
| 5.20 | LeadingCoefficient/TwistTheory.lean `TwistTheory` 18 (fields `tame`, `length`, the quantifier "eventually in `m`, for all `D`"); Twist.lean `instTwistTheory` 90 (`TameTheory`, `CellTheory`, `FFPoly.Available`); Assembly `TwistTheory.functionBSD` 349 | as stated |
| 5.24 | the roadmap's own theorem; its source line names `TwistTheory` as the class of which it is the étale form | locator holds |

OAI26TCD: Theorem 1.2 on the page headed 2 (OAI26TCD line 78), Definition 13.5 on the page headed 64 (line 3199), Lemma 13.12 and its proof on the page headed 70 (lines 3476–3500); the Provenance paragraph reports them correctly (`N(t)` independent of `ℓ ≠ p`, in `ℤ[t]`, inverse roots of absolute value `q`; Kummer sequence and curve trace formula).

**Adversarial pass.** Every value below was recomputed by me.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(b) ghost components | `(1, 1 − aX)`; `(1 − aX, 1)` | `S = Σ a^j X^j`, `X·S′/S = aX/(1 − aX)`: `gh_n = a^n`; second: `−a^n`; `gh_0 = 0` | holds; sign pinned | none |
| 1.1(b) Newton's recurrence | `L = (1 + X, 1)`, `n = 1` | `gh_n = (−1)^(n−1)`; `2·s₂ = gh₁s₁ + gh₂s₀ = 1 − 1 = 0` | holds | none |
| 1.1(c), (d) | `(1 − X^p, 1)` over `𝔽_p` | `X·S′ = −pX^p = 0`, all `gh_n = 0`, not cross-equal to `1`; `p·1 = 0` so `𝔽_p` is not a ring of (d) | hypothesis needed, stated | none |
| 1.2 | swap matrix; `[[0,1],[0,0]]`; `(a)`; empty | `1 − X²`, `X·P′/P = −2X²/(1 − X²)`: `gh₁ = 0`, `gh₂ = −2 = −tr(A²)`; nilpotent: `P = 1`, traces `0`; `(1 − aX, 1)`: `gh₁ = −a` | holds | none |
| 1.3(a) | `((1 − X)², 1 − 2X)`; `(1, 1 − X)` | `Q(1) = −1`: lead `(2, −1)`; lead `(−1, 1)`, and `−1` if read in powers of `X − 1` | holds | none |
| 1.3(b), Lean `valuation_eval_probe` | `(1 − 3X, 1)`, `ℓ = 2`; `(1 − 4X, 1)`, `ℓ = 3`; `(1, 1 − X)`; `((1 − X)², 1 − 2X)` | `−2(1 + 3·2^(m−1))`: `v = 3` at `m = 1`, `1` for `m ≥ 2`; `−3(1 + 4·3^(m−1))`: `v = 1`; `1/(−ℓ^m)`: `v = −m = 0 + (−1)·m`; `ℓ^(2m)/(−1 − 2ℓ^m)`: `v = 2m` | eventually true, false for all `m`; negative `r` right | none |
| 1.3(c) | `P = (X − c)^k R` | `v = k·m + k·v(c) + v(R(c)) ≤ (k + 1)m` once `m ≥ k·v(c) + v(R(c))` | holds | none |
| 1.4 | `ℚ ⊂ ℚ₁₁`, `X² − X − 1`; `𝔽_p ⊂ 𝔽_p(t)`, `(1 − tX^p, 1)` | `4² = 16 ≡ 5 mod 11`; `(1 − αX)(1 − βX) = 1 − X − X²`, `gh_n = −(α^n + β^n)`; second: all `gh_n = 0`, series not over `𝔽_p` | holds; characteristic zero needed | none |
| 1.26 | `E` over `Spec 𝔽_p`; `U = Spec 𝔽_(p²)` | `(1, 1 − (a/p)X + X²/p)`: `gh_n = α^(−n) + β^(−n)`; morphisms from `Spec 𝔽_p`: `0`, from `Spec 𝔽_(p²)`: `2` | holds | none |
| 1.5 | `E × 𝕋_p`; `p = 2`, `y² + xy = x³ + x² + 1` | `gh_n = (p^n − 1)(α^n + β^n)/p^n`; values at `1`: `#E/p` and `#E`, lead `(0, 1/p)`; curve: points `(0,1)` and `∞`, `a = 1`, `gh₁ = 1/2` | holds, `1/p > 0` | none |
| 2.6 | `ℤ/4`, `ℤ/4 ⊕ ℤ/2`; `A ↦ A[ℓ]` | `tr₂ = 0` (not killed by `2`); `tr₄(id) = 0` (not free); `ℤ/ℓ → ℤ/ℓ → ℤ/ℓ` with zero second map | junk values as stated | none |
| 2.7(d) (trace) | constant `ℤ/ℓ^k` | `p^r − 1` fixed points of trace `1`; `H¹_c` with Frobenius `1`, `H²_c` with `p`: `−1 + p^r` | sign right | none |
| 2.7(g) chart condition | `k` of characteristic `3`, `ℤ/2`, disks `T ↦ X²` | `H¹_c` of the pocket of order `4`, `H¹` of the fibre from `ℙ¹` to the disks of order `2` | no isomorphism; the condition is needed | none |
| 2.8 | `p = 2`, `r = 1, 2` | `{1}`; `𝔽₄^×` and `{x : x⁴ = x, x ≠ 0}`, three each | holds | none |
| 2.25 | `Z = {1}`; `p = 2`, `Z = {1, T² + T + 1}`; `Z = ∅`; `ℓ = p` | `C₁ = coker(A → A²) ≅ A`, `C₂ = A(−1)`, `d = 0`; ranks `3, 3` (`χ = (2 − 3) − 2`), `tr(φ | C₂) = 2`, `tr(φ² | C₂) = 12`, `−tr C₁ + tr C₂ = 2^r − 1 = 1, 3`; `C₂ = 0` cannot map onto `A(−1)`; `H¹(𝔸¹, ℤ/p)` infinite | holds; hypotheses needed | none |
| 2.25(c) freeness | `M = ⊕ ℤ/ℓ^(a_i)` | `M[ℓ]` has one `ℤ/ℓ` per summand, `ℓ^(k−1)M` one per `a_i = k`: equal iff all `a_i = k` | holds | none |
| 3.9 | `H_n = ℤ/ℓ` constant; `diag(1,1)`, `diag(1, 1 + ℓ^r)` | kernel of `H_(n+1) → H₁` is `0 ≠ H_n`; traces `2` and `2 + ℓ^r`, equal mod `ℓ^r` | criterion fails where it should | none |
| 3.10(a), (b) | `A = (ℓ)`; `A = (ℓ⁵)`, `n = 2`; square `A = (ℓ)`, `B = (1)`, `u = ℓ`, `v = id` | kernel of length `1`; kernel of length `2 ≠ 5`, no cost `2`; `1 − 0 = 1 − 0`; the route's identity `u∘a = b∘v` follows from `ϖ^t(uA′ − B′v) = 0` times `ϖ^(n−2t)` | holds | none |
| 3.10(c) | `x ↦ x^p` on `𝔽_p⟦t⟧/t^n`, `n ≥ 2` | image contains `1`, not `t` | linearity needed | none |
| 3.22, Lean `ellLength_twoTerm` | `ι = {∗}, κ = ∅, F₁ = (1)`; `ι = ∅, κ = {∗}, F₂ = (1)`; `d = (ℓ)`, `F₁ = F₂ = (1)`; `d = 0`, `F₁ = (1)`, `F₂ = (1 + ℓ)` | `m − 0 = m − 0`; `0 − m = 0 − m`; `1 − 1 = m − m`; `1 − z(1 + ℓ) = −ℓ(1 + ℓ^(m−1) + ℓ^m)` of valuation `1` for `m ≥ 2`: `m − 1 = m − 1` | holds; `m₀` depends only on `F₁`, `F₂` | none |
| 4.12 | `E × 𝕋_p` | stalks `(ℤ/ℓ^n)²`, rank `2 = 2·dim E` | holds | none |
| 4.13, 4.14 | `p = 2`, `a = 1`, `ℓ = 3` | `t = a/p = 1/2 ≡ 2 mod 3`; moment at `r = 1`: `(p − 1)a/p` on both sides | geometric convention | none |
| 4.15 | `E × 𝕋_p` | numerator `1 − (a/p)T + T²/p` on `H¹_c = V_ℓE`, denominator `1 − aT + pT²` on `H²_c = V_ℓE(−1)` | agrees with 1.5 | none |
| 4.23 | `Spec k`; `𝔸¹`; arithmetic convention; variable | `(1 − (a/q)T + T²/q)⁻¹`, `gh₁ = a/q`; `gh_n = α^n + β^n`, `(1 − aT + qT²)⁻¹` on `H²_c`; `gh₁ = a ≠ a/q`; `det(1 − Tα⁻¹) = det(1 − (T/q)ᾱ)`, so `T = q^(1−s)` and `T = 1` is `s = 1` | holds | none |
| 5.16 | `ar = 0`, `geo = ℤ` in degree `0` or `1` | `H¹ = ℤ/ℓ^(m²)`, kernel of `−ℓ^m` of length `m`: value `m`; in degree `1`: value `−m` | holds | none |
| 5.17 | `F` with `ar = geo = ℤ`, `res = Φ = id` | Weil complex `ℤ → ℤ` with zero differential; `H²(W ⫽ n) = ℤ/n`, `H²(ar ⫽ n) = 0` (fibre convention of CrystalsAndSyntomicWindowsPartVI §1.1) | not good, `fib(id_F)` good | none |
| 5.18(d), 5.19 | cospan `U = 0`, `L_v = D_v = ℤ`; `Y = ℤ/ℓ^(2n)` | `H¹(C) = ℤ²`, total complex acyclic; `H¹` of the fibre of `ℓ^n` is `ℤ/ℓ^n` | `i ≥ 2` and "onto" needed | none |
| 5.20 | `(1 − X, 1)` | lead `(1, 1)`, value `m` | agrees with 5.16 | none |
| 5.24 | `𝔽₃`, `y² = x³ − x`, `ℓ = 2`; `ℙ¹` | four points, `a = 0`; `3 + z² = 4(1 + 2^(m−1) + 2^(2m−2))`, `1 + 3z² = 4(1 + 3·2^(m−1) + 3·2^(2m−2))`, both of valuation `2` for `m ≥ 2`, lengths `2, 2`, value `0`; lead `(0, 1/3)`, `v₂ = 0`; `H⁰_c(ℙ¹, E[ℓ^n]) ≠ 0` | holds; affineness needed | none |
| 5.24, route step 4 | `P¹/im d⁰` | `ℓy ∈ im d⁰ ⇒ d¹y = 0 ⇒` class in `H¹(T)[ℓ] = 0` | torsion-free, hence free | none |
| Conventions, lengths | `A₃ → S₃ → C₂` | orders `3, 6, 2`: `0, 1, 1` at `2`; `1, 1, 0` at `3` | holds | none |

**Supplier citations.** The suppliers on the content repository's main were read there. NeronModelsAndHeights was read in its accepted package on the board's main; NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindowsPartVI and AbelianDualityAndLifting at the heads of their packages under review; CrystalsAndSyntomicWindows and AbelianDualityOnTori in their accepted designs (see Not verifiable); DivisorClassesOnSurfacesOverFiniteFieldsPartIII in its accepted package.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | RepresentationTheory/SchurWeyl §7.8 | yes | yes | `r·c_r = −Σ c_(r−j)·p_j`, every commutative ring |
| 1.4 | PadicDifferentialEquationsAndRigidCohomology §RD.6.24 | yes | yes | fields `k ⊆ L`, `Q(0) = 1` |
| 1.26 | NeronModelsAndHeightsPartII §1.1 (a) | yes | yes | fitted polynomials, trace, `0` in degree `0` |
| 1.26 | AbelianDualityAndLifting §1.1 and Conventions | yes | yes | commutative groups, Cartesian arrows |
| 1.26 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | clause (c): finitely many points over a finite ring |
| 1.27 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | clause (c): windows |
| 1.27 | AbelianDualityAndLifting §1.1 (a3), (b) | yes | yes | dual pairs; projective ones are the library's |
| 1.27 | NeronModelsAndHeights §1.1 (b), §2.2 (a) | yes | yes | the window of `Line_p`; Néron models of a commutative group |
| 1.5 | NeronModelsAndHeights §1.1 | yes | yes | |
| 1.5 | NeronModelsAndHeightsPartII §1.1 | yes | yes | |
| 1.5 | AbelianDualityAndLifting §1.1 | yes | yes | |
| 2.6 | AbelianDualityOnTori §1.2 (a) | yes | yes | lisse: finite locally constant |
| 2.7 | CrystalsAndSyntomicWindowsPartVI §1.1 (e) | yes | yes | banks, cospans, pockets, `C` |
| 2.7 | CrystalsAndSyntomicWindows §1.1 (a) | yes | yes | the design writes `k`, `ℓ` for `k_p`, `L_p^g` |
| 2.7 | AbelianDualityOnTori §§1.1, 1.3, 1.13 | yes | yes | §1.13 over `𝔽_p`; the `k_p` form is 2.25(d) |
| 2.7 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.T2 | yes | yes | `Dᵇ_ctf`, every `r ≥ 1` |
| 2.7 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3.0, F.3 | yes | yes | |
| 2.7 | EtaleDualityAndPerverseSheaves §0.6 | yes | yes | clause (b), `d ≥ 1`, affine |
| 2.7 | SchemeAndStackFoundations §2.11 | yes | yes | finite pushforward |
| 2.7 | DefectOfValuedFields §4.1 | yes | yes | |
| 2.8 | CrystalsAndSyntomicWindows §1.1 (a) | yes | yes | `φ = a⁻¹` |
| 2.8 | EtaleCohomologyFoundations §F.10.1 | yes | yes | |
| 2.25 | NeronModelsAndHeights §1.1 (b) | yes | yes | torus as the complement of the ends |
| 2.25 | CrystalsAndSyntomicWindows §1.1 (a) | yes | yes | |
| 2.25 | CrystalsAndSyntomicWindowsPartVI §1.1 (e) | yes | yes | |
| 2.25 | AbelianDualityOnTori §§1.3, 1.13 | yes | yes | route followed over `k_p` |
| 2.25 | EtaleCohomologyFoundations §§0.7, F.2.5, F.3, F.6, F.10.2 | yes | yes | §F.6: purity for a smooth pair, used at a point of a curve |
| 2.25 | DefectOfValuedFields §4.1 | yes | yes | |
| 3.9 | AbelianDualityOnTori §1.2 (a) | yes | yes | |
| 3.9 | InverseGaloisAndArithmeticFundamentalGroups §IG.0.3 | yes | yes | its paragraph on `ℤ_p`-local systems (`T_(n+1)/p^n ≅ T_n`) |
| 3.9 | EtaleCohomologyFoundations §F.4.1 | yes | yes | remark only |
| 4.12 | AbelianDualityOnTori §§1.1, 1.3, 2.7 | yes | yes | §1.3 (b)–(e); §2.7 (b) |
| 4.12 | CrystalsAndSyntomicWindowsPartVI §1.1 (f) | yes | yes | |
| 4.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | |
| 4.12 | AbelianSchemesAndArithmeticModuli §A0.1 | yes | yes | |
| 4.13 | NeronModelsAndHeightsPartII §§1.1, 1.6 | yes | yes | (b)(iv) with `σ(x)^q = x`, met by `φ^r` on `K` of order `p^r` |
| 4.13 | AbelianDualityAndLifting §2.3 | yes | yes | its clause "(étale multiplication)" |
| 4.13 | AbelianDualityOnTori §§1.3, 2.7 | yes | yes | |
| 4.13 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | yes | yes | clauses (a), (c) |
| 4.14 | NeronModelsAndHeightsPartII §1.6 | yes | yes | every good group |
| 4.15 | FunctionFieldArithmetic §§5.1, 5.7 | yes | yes | remark only |
| 4.15 | NeronModelsAndHeightsPartII §1.1 | yes | yes | |
| 4.15 | DeligneWeightsAndPurity §1.10 | yes | yes | one sentence on coefficient sheaves |
| 4.15 | EtaleCohomologyFoundations §§F.4.1, F.4.2, F.4.4, F.4.5, F.10.2b | yes | yes | |
| 4.15 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | |
| 4.23 | DeligneWeightsAndPurity §§0.10, 1.10 | yes | yes | §1.10 states the coefficient form in one sentence; 4.23 verifies its hypothesis for `V_ℓA` |
| 4.23 | EtaleCohomologyFoundations §§F.4.1, F.4.5, F.10.1, F.10.2b | yes | yes | |
| 4.23 | AbelianSchemesAndArithmeticModuli §§A0.1, A3.2, A4.1, A6.11 | yes | yes | |
| 4.23 | WeightsInEtaleCohomology §2.1 | yes | yes | |
| 4.23 | NeronModelsAndHeightsPartII §§1.1, 1.6 | yes | yes | |
| 4.23 | AbelianDualityAndLifting §1.1 (a3) | yes | yes | |
| 5.16 | CrystalsAndSyntomicWindowsPartVI §1.1 (a) | yes | yes | frames, `Φ∘res = res` |
| 5.17 | CrystalsAndSyntomicWindowsPartVI §1.1 (a), (c) | yes | yes | two cases of goodness |
| 5.18 | CrystalsAndSyntomicWindowsPartVI §1.1 (c)–(i) | yes | yes | |
| 5.19 | AbelianDualityOnTori §2.7 (b) | yes | yes | Kummer sequence of pockets |
| 5.19 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | |
| 5.20 | CrystalsAndSyntomicWindowsPartVI §1.1 | yes | yes | |
| 5.20 | AbelianDualityOnTori §1.3 | yes | yes | clause (d) |
| 5.20 | NeronModelsAndHeightsPartII §1.6 | yes | yes | |
| 5.24 | EtaleCohomologyFoundations §§F.2.5, F.3, F.3.0, F.4.4, F.4.5, F.10.2, F.10.2b, F.10.3 | yes | yes | §F.10.3: bounded finite-projective representative |
| 5.24 | EtaleDualityAndPerverseSheaves §0.6 | yes | yes | |
| 5.24 | AbelianSchemesAndArithmeticModuli §§A0.1, A3.2 | yes | yes | |
| 5.24 | DeligneWeightsAndPurity §0.8 | yes | yes | |

**Duplication audit.** By object, at the pins: Mathlib has `RatFunc.eval` (evaluation of an element of the fraction field), not pairs of polynomials with constant term one up to cross-equality; Tau Ceti has the logarithmic-derivative and Newton identities the README cites and does not restate, and no fraction, lead, inversion-cost or trace-sum declaration. Searches of the roadmaps on main and at the open heads for "incomplete L-function", "inversion cost" and "determinant fraction" find nothing; "ghost component" finds only the `p`-typical Witt-vector roadmaps, another object. 2.8 is the case `𝕋_p` of `RingHom.fromSpecEquivOfRangeEq` with the cardinality of the fixed field; the README says so and keeps the filed statement. The complete L-function with all Euler factors is DivisorClassesOnSurfacesOverFiniteFields §4.3; this roadmap's 4.23 is the incomplete product of an abelian scheme over any separated scheme of finite type, a different object. `additions.json` is empty and the package changes no other folder. No open pull request changes this roadmap, drops an id it cites or is a second copy of it.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFields, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, EtaleCohomologyFoundations, ClassicalAdicEtaleCohomology; the L-function with all Euler factors and the Birch–Swinnerton-Dyer predicate → DivisorClassesOnSurfacesOverFiniteFields Layer 4; the sheaf of points of a group and windows → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1, 1.2; compact supports, finiteness and Frobenius → EtaleCohomologyFoundations; nothing else shared.

**Supplier order.** Dependency check:

    depcheck: 167 roadmaps, 1057 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
    sections: 0 finding(s) against 9ce5d6fa47f2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

All suppliers are on main or earlier in the merge order (AbelianDualityAndLifting, NeronModelsAndHeights, NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnTori stand directly before this roadmap). No `gap:` token, no "must provide" line. The forward needs inside the roadmap (2.7 → 2.25, 4.15 → 4.23) create no cycle: 2.25 needs only 2.6, and 4.23 needs nothing of 4.15. The notions moved down from TransferToTheTorus (fractions and their operations 1.1(a), leads 1.3(a), trace sums and L-fractions 1.26, families over windows 1.27) are recorded in the package's own report; TransferToTheTorus has no design and no line in the merge order, and appears in the README only as a consumer.

**Downstream use.**

- Downstream use: the class of rationality on the torus (1.5(a), the filed headline that FunctionFieldLeadingTermsPartIII and PartIV consume), 7 clauses: prime `p` → Mathlib; family over the window of the line → 1.27(a) with NeronModelsAndHeights §1.1 (b); dual pair → AbelianDualityAndLifting §1.1 (b); Néron models → NeronModelsAndHeights §2.2 (a); fraction over `ℚ` and `gh_n` → 1.1(a); `IsL` and the trace sum over `GaloisField p n` → 1.26(a); `tr(A_x)` → NeronModelsAndHeightsPartII §1.1 (a).
- Downstream use: the class of the twisted length test (5.20(a)), 8 clauses: primes `p`, `ℓ ≠ p` → Mathlib; abelian scheme over `𝕋_p` → Conventions with AbelianDualityAndLifting §1.1 (a3); condition `D` and its geometric local groups → CrystalsAndSyntomicWindowsPartVI §1.1 (g); the frame of `D` → CrystalsAndSyntomicWindowsPartVI §1.1 (h); tame at `ℓ`, twist, probe, passing the test → 5.16; `IsL` → 1.26; the value `L(1 + ℓ^m)` → 1.1(a); `padicValRat` → Mathlib.
- Downstream use: the length identity for two-term complexes (3.22, used by the probe calculus of PartIII and by 5.24), 5 clauses: matrices over `ℤ_ℓ` → Mathlib `Matrix`, `ℤ_[ℓ]`; reduction modulo `ℓ^n` → Mathlib `PadicInt.toZModPow`; kernel and cokernel → Mathlib `LinearMap.ker`, `Submodule.mkQ`; `len_ℓ` → `ellLength`; valuation of the determinants → Mathlib `PadicInt.valuation`. It is in `Suggested.lean` and elaborates as written, with no hypothesis beyond the README's.

Neither class is statable at the pins (frames, pockets, conditions and Frobenius polynomials of fibres are absent there), as the module docstring says; I found no supplier on main that now declares these carriers.

**Completeness.** Every section has a `*Needs:*` line, a status and a source line or a derivation from cited sections; every layer ends with Examples and Dependencies; the layers are numbered by what the later ones need (Layer 3 needs 2.6 and, for 3.22, 1.2 and 1.3; Layer 4 needs Layers 1–3; Layer 5 needs Layer 4), and Layers 1 and 2, which the dependency lines leave free, follow no source's order. No process words, pull-request numbers, dates or machine paths in the README, the Lean file or the manifest. `metadata.toml` has `topic = "math.NT"` and `core = true`. Both cited works are in the manifest.

Filed text: 26 sections compared (the scope, statuses, ownership and notation paragraphs, §§1–21 and the end goal of board issue 45410); departures: none. The filed citations of TransferToTheTorus §1(a)–(c) are carried as statements of this roadmap (1.1(a), 1.3(a), 1.26, 1.27), that roadmap having no place before this one; the filed route of §7(e) through EtaleCohomologyFoundations §F.10.4 is carried as corrected (F04 of the design's repair, whose report is under `packages/FunctionFieldLeadingTerms/reports/`), through 2.25; the filed statuses of §§5, 7, 13–15 and 20 are unchanged, and the general forms 1.1(d), 3.10(c), 3.22, 4.12(e), 4.13(b), 4.14(b), 4.23, 5.20(c), 5.24 stand beside the filed statements, which remain targets.

Source independence: 18 passages compared with 2 sources, none shared; largest share OAI26lib, 25 of 27 source lines; contents compared with OAI26lib (its folders; a formal library has no table of contents): independent

Research link: The incomplete L-function and the twisted length test are steps of the function-field Birch–Swinnerton-Dyer route of OpenAI (2026): OAI26TCD Theorem 1.2 and Lemma 13.12, and the assembly file of OAI26lib, read at their locators; 4.23 is Grothendieck's cohomological Euler product applied to `V_ℓA`. Rests on the README's Summary and Provenance and on these two sources.

Scope: in scope by a maintainers' decision — Decision 1, "Roadmaps whose headline targets and central notions", meets the test of published mathematics for OAI26lib (github.com/openai/math, not refereed), which carries the classes, cells and length statements; I read its declarations. Field: arithmetic geometry. The general forms 4.23 and 5.24 rest on DeligneWeightsAndPurity §1.10, whose source line cites Deligne's Weil I; I did not reopen that venue. No author matches the pull request's.

## Not verifiable

- CrystalsAndSyntomicWindows and AbelianDualityOnTori as packages: the board holds their accepted designs, and I could read no package text of either (the first has a package review asking for changes, whose text is not in this checkout). Their cited sections (§1.1 (a); §§1.1, 1.2, 1.3, 1.13, 2.7) were read in the designs and state what is used; ids or wording may differ at their package heads.
- NeronModelsAndHeightsPartII, CrystalsAndSyntomicWindowsPartVI and AbelianDualityAndLifting were read at the heads of packages still under review; a repair there can move a clause.
- The six OAI26lib files outside the sample that 4.13 and 3.9(b) cite (FrobeniusPolynomials/{Spec, Division, Tate}, MixedTate/AV/Division, ShLattice, ATower/Finite) were located in the cache but not compared line by line.
- The venue of the source of DeligneWeightsAndPurity §1.10 (Deligne, Weil I) was not reopened in this round.
- The check of every cited library name by elaboration was not available: the object files of several cited Tau Ceti modules are not built in the checkout. The names were resolved by reading the pinned sources (file and line above).

Automatic checks set aside as false positives: the six cross-roadmap citations reported as found nowhere (NeronModelsAndHeights §1.1, NeronModelsAndHeightsPartII §1.1, CrystalsAndSyntomicWindows §1.1, CrystalsAndSyntomicWindowsPartVI §1.1, AbelianDualityAndLifting §1.1, AbelianDualityOnTori §1.2) are packages on the board earlier in the merge order, read as said above; the two Lean names reported as found nowhere (`Fraction.IsLead`, `Fraction.IsLead.valuation_eval_probe`) are this roadmap's own declarations; the same-name lead `RatFunc.eval` for `Fraction.eval` is another object.

## Source issues

- none

## For the human reviewers

- **Ownership.** TransferToTheTorus's triage (`packages/TransferToTheTorus/target.md`, "Boundary with FunctionFieldLeadingTerms") says it owns fractions, leads, `IsL` and families; this package states them (1.1(a), 1.3(a), 1.26, 1.27) because that roadmap has no design or merge-order line.
- **Merge order.** The accepted design of CrystalsAndSyntomicWindows lists TransferToTheTorus as a supplier (an addition to SchemeAndStackFoundations §4.1); TransferToTheTorus will consume this roadmap, which consumes CrystalsAndSyntomicWindows §1.1. Its place in the order is undecided.
- **Licence.** `Fraction.eval` and `Fraction.IsLead` agree in name, binders and body with `PolyFrac.eval`, `PolyFrac.IsLead` of github.com/openai/math, `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/LFunctions/Defs.lean`; `valuation_eval_probe` has the statement of `IsLead.padic` (`LFunctions/Padic.lean`). The repository states Apache-2.0.
- **Licence.** The manifest records github.com/openai/math as `author-page` for both sources (OAI26lib, OAI26TCD).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5469cc106ac3d6a6d2d1dcda4fa0d096bdb4e3f7", "job": "REV-PKG-FunctionFieldLeadingTerms", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
