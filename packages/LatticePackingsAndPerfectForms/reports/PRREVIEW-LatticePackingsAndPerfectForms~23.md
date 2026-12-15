# Review of LatticePackingsAndPerfectForms (pull request #6292 at 08ac3b5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 260 changed lines since `c50442c`. The folder is unchanged since the head the previous review read, and I checked it again independently: every formula and constant of the new §§5.8–5.10 was rederived by hand, every Check and the three transformation laws were evaluated numerically, the twenty ThetaSeries sections and the Mathlib and Tau Ceti declarations they cite were opened at this head and at the pins, and the dependency check and the elaboration were run. There is no finding: two small corrections (one about untouched text) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — §5.10 can be stated at the pins, but `Suggested.lean` states only its level-one case

`Suggested.lean` has `exists_cuspForm_harmonicTheta` for 5.6, and its module docstring lists "harmonic theta modularity" among the headlines. 5.6 now calls 5.10 its general form, and 5.10 is what GrossZagierAndArithmeticHeightsPartII §12.5 consumes, so the acceptance test does not cover the statement another roadmap relies on. Every carrier exists: the file's own `PosDefForm.harmonicTheta`, `PosDefForm.IsHarmonic` and `PosDefForm.stdLattice`; Tau Ceti's `ZLattice.IsEven`, `ZLattice.level`, `ZLattice.IsEven.nebentypus` and `TauCeti.cuspFormCharSpace`; Mathlib's `CuspForm` and `MulChar.toUnitHom`.

I appended the statement below to a copy of the file, with the two imports `TauCeti.NumberTheory.ModularForms.ThetaSeries.Nebentypus` and `TauCeti.NumberTheory.ModularForms.DiamondOperators`. It elaborates, and the only new message is its `sorry` warning. Would the author add it beside `exists_cuspForm_harmonicTheta`, or say in the docstring that 5.10 is specified in the README only?

```lean
theorem exists_cuspForm_harmonicTheta_level {n k ν : ℕ} (A : PosDefForm n)
    (hA : ZLattice.IsEven (PosDefForm.stdLattice A))
    (hE : Even (Module.finrank ℝ (PosDefForm.FormSpace A))) (hn : n = 2 * k) (hν : 0 < ν)
    (P : MvPolynomial (Fin n) ℝ) (hP : PosDefForm.IsHarmonic A P)
    (hhom : P ∈ MvPolynomial.homogeneousSubmodule (Fin n) ℝ ν) :
    ∃ f : CuspForm ((CongruenceSubgroup.Gamma1 (ZLattice.level (PosDefForm.stdLattice A))).map
        (Matrix.SpecialLinearGroup.mapGL ℝ)) ((k : ℤ) + ν),
      f ∈ TauCeti.cuspFormCharSpace ((k : ℤ) + ν) (MulChar.toUnitHom (hA.nebentypus ℂ hE)) ∧
      ∀ τ, f τ = PosDefForm.harmonicTheta A P τ := sorry
```

## C02 — Untouched text: §5.7 and the *From Tau Ceti* table name a graded-ring declaration under a name and a file the pins do not have

The *Needs:* line of 5.7 (line 1421), its row in Layer 5's Dependencies (line 1640), the *From Tau Ceti* paragraph (line 2304) and its table (line 2362) cite `TauCeti.ModularForm.mvPolynomialEquivModularForms` in `TauCeti/NumberTheory/ModularForms/LevelOne/GradedRing.lean`. Neither that name nor that file is in the pinned Tau Ceti, so an implementer of Venkov's route searches for it in vain. The object is in the pinned Mathlib: `ModularForm.mvPolynomialEquiv`, the isomorphism of `MvPolynomial (Fin 2) ℂ` with the graded ring of level-one forms, in `Mathlib/NumberTheory/ModularForms/LevelOne/GradedRing.lean`. Naming that declaration, under **M** and in the *From Mathlib* table, would repair the four places. The text is on `main` and this change does not touch it, so this belongs in a separate pull request.

## N01 — The *Needs:* line of 5.10 omits 0.5 and ThetaSeries §3.3

The route of 5.10 takes `μ = min A⁻¹` from the dual form of 0.5, and its second Check uses `Θ_A(i) ≥ 1` from ThetaSeries §3.3 (3C). Both now reach 5.10 only through 5.8. Adding them to the *Needs:* line and to the 5.10 row of the Dependencies table (the second marked as used by the Check only) would make the line complete.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
| --- | --- | --- | --- |
| 5.8 parity and vanishing for odd `ν` | `A₂`, `P = x₁x₂(x₁+x₂)`, `τ = .17+.9i` | `|Θ_{A₂,P}(τ)| = 1.2e−24`; `x ↦ −x` pairs terms | Pass |
| 5.8 support `m ≡ N A[w]/2 (mod N)` | general `w ∈ A⁻¹ℤⁿ`; `A₂`, `w = (2/3, −1/3)` | `A[w+x] ≡ A[w] (mod 2)`; `A₂[w] = 2/3`, `N A[w]/2 = 1`, first exponent `1` | Pass |
| 5.8 Check 1 | `2I₂`, `Re(x₁+ix₂)⁴`; `x₁²−x₂²`; `x₁x₂` | `/4`: `0,1,−4,0,16,−14,0,0,−64,81,56` at `q⁰…q¹⁰`; others `0` to `q¹¹` | Pass |
| 5.8 Check 2 | `2I₂`, `P = A[x]` | `0,8,16,0,32,80` at `q⁰…q⁵`; `tr(A⁻¹·2A) = 2n` | Pass |
| 5.9 inversion, no integrality | `A = [[1.3,.4],[.4,.9]]`, `v = (.2,.37)`, `τ = .3+.8i`, `P = Re ℓ^ν`, `ℓ` isotropic for `A⁻¹`, `ν = 0…4` | `ν=1`: both `0.100765+0.004866i`; `ν=3`: both `−0.030399+0.014413i`; `ν=0,2,4` agree to 1e−15 | Pass |
| 5.9 constant | 5.5 at `σ = −1/τ`, rank `2k` | `(σ/i)^{−k}σ^{−ν} = i^k(−τ)^{k+ν} = (−i)^k(−1)^ν τ^{k+ν}` | Pass |
| 5.9 coset form | `w = A⁻¹z`, `u = δ + x` | `w·Au = A[w,δ] + zᵀx`, `zᵀx ∈ ℤ`; `A⁻¹[y] = A[u]` | Pass |
| 5.9 Check | `A₂`, `w`, `P₃`, `S` | `(1/√3)(−i)(−1)(−i√3) = 1`; numerical slash ratio `1.0000`; three vectors of norm `2/3`, `P = −2/27` each, sum `−2/9` | Pass |
| 5.10 splitting display | 5.9 at `v = y/c`, `σ = (cτ+d)/c` | `c^ν σ^{k+ν}(−i)^k = ((cτ+d)/(ic))^k (cτ+d)^ν`; `e(v·y′) = e(A[y,m]/c)`; `e^{πiσA[m]} = e(dA[m]/(2c)) e^{πiτA[m]}` | Pass |
| 5.10 `Γ(N)` phase | `cosetGaussSum_eq_of_mem` phase plus `dA[m]/(2c)` at `m = −aw+ℓ` | `c`·phase `= bc(aA[w]/2 − A[w,ℓ] − dA[ℓ]/2)`, using `ad − 1 = bc` | Pass |
| 5.10 on `Γ₀(N)` | `2I₂`, `P₄`, weight 5: `!![3,2;4,3]`, `!![1,0;4,1]`, `!![5,1;4,1]`, `!![7,5;4,3]`, `!![−1,0;4,−1]` | ratios `−1, 1, 1, −1, −1`; `(−4/3) = −1`, `χ(−1) = −1` | Pass |
| 5.10 Check 3 | `[[2,1],[1,4]]`, `u = e₁` | `P_u = (2x₁+x₂)² − A[x] = 2x₁²+2x₁x₂−3x₂²`; `/4`: `0,1,−3,0,5,0,0,−7,−3,9,0,−6`; `!![3,1;14,5]`: `−1.0000`; `!![2,1;7,4]`: `1.0000 = (−7/4)` | Pass |
| 5.10 coset series on `Γ(N)`, odd `ν` | `A₂`, `w`, `P₃`: `!![4,3;9,7]`, `!![−2,−3;3,4]`, `!![1,0;3,1]`, `!![7,3;9,4]`; `[[2,1],[1,4]]`, `w = (4/7,−1/7)`, `P = x₁`: `!![1,0;7,1]`, `!![−6,7;−7,8]` | all ratios `1.0000`; `T` and `!![1,1;3,4] ∈ Γ₁(3)` give `−0.5+0.866i = e(1/3)` | Pass |
| 5.10 coset series, even `ν` | `[[2,1],[1,4]]`, `w = (4/7,−1/7)`, `P_u`: `!![1,0;7,1]`, `!![−6,7;−7,8]`, `T⁷` | ratios `1.0000` | Pass |
| 5.10 Check 2 | `2I₂`, `A[x]`, `!![1,0;4,1]`, `τ = i` | both sides `−0.286832−0.075457i`; `Θ_A(i) = 1.00748` | Pass |
| 5.10 every cusp | bound for `c > 0` | `(det A)^{−1/2} c^{−k}·c^{2k} = (det A)^{−1/2} c^k`; `A[m] ≥ min A⁻¹` on `A⁻¹ℤⁿ ∖ 0` | Pass |
| 5.10 degenerate cases | `n = 0`; `N = 1`; `ν = 0`; `N ∣ 2` with `−I` | constant, weight `0`; 5.6 with trivial `χ`; `c`·TS 7C–7E; `2w ∈ ℤⁿ` gives `θ_w = (−1)^ν θ_w` | Pass |
| 5.6 (changed sentence) | Venkov, Theorem 16.1 | venkov2001 line 8251: even unimodular, weight `n/2 + deg P`, cuspidal for `deg P > 0`; next page head reads 60, so p. 59 | Pass |
| Downstream paragraph | GrossZagierAndArithmeticHeightsPartII contract | rank `2n−4`, `k = n−2`, `ν = 2`, weight `n`; `((−D)^{n−2}/·) = χ_F^n`; level `D` | Pass |
| C01 probe | statement above on a copy of `Suggested.lean` | exit 0; 54 messages, all `sorry` (53 of the file) | Statable |
| C02 | pinned Tau Ceti and Mathlib | `mvPolynomialEquivModularForms`: 0 hits; Mathlib `ModularForm.mvPolynomialEquiv` at `LevelOne/GradedRing.lean`; 4 occurrences at the merge base | Untouched text |
| Headline theorems of `Suggested.lean` | file unchanged since the merge base | `lake env lean` exits 0 with 53 `sorry` warnings, no error | Pass |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.8 | ThetaSeries §2.1 (2A) | yes | yes | evenness, dual a full lattice |
| 5.8 | ThetaSeries §2.5 (2E) | yes | yes | level by `N · Gram⁻¹` even integral |
| 5.8 | ThetaSeries §2.7 (2G) | yes | yes | finite coset shells, support congruence |
| 5.8 | ThetaSeries §3.1 (3A) | yes | yes | theta and coset series, convergence, holomorphy |
| 5.8 | ThetaSeries §3.3 (3C) | yes | yes | `q_N`-expansion of coset series |
| 5.9 | ThetaSeries §1.1 (1A) | yes | yes | `+` phase for every Schwartz `f` and every `v` |
| 5.9 | ThetaSeries §2.3 (2C) | yes | yes | covolume of the dual, finite discriminant group |
| 5.9 | ThetaSeries §4.1 (4A) | yes | yes | translation, period `N` |
| 5.9 | ThetaSeries §4.2 (4B) | yes | yes | scalar inversion, compared at `ν = 0` |
| 5.9 | ThetaSeries §4.3 (4C) | yes | yes | inversion at a translate, vector-valued law |
| 5.10 | ThetaSeries §2.4 (2D) | yes | yes | rational model and its level |
| 5.10 | ThetaSeries §6.1 (6A) | yes | yes | vanishing and completed square for `N ∣ c` |
| 5.10 | ThetaSeries §6.3 (6C) | yes | yes | used through 7E: `k` even when `N ∣ 2` |
| 5.10 | ThetaSeries §6.5 (6E) | yes | yes | closed form; `a` odd positive, `gcd(a,c) = 1`, `N ∣ c` |
| 5.10 | ThetaSeries §6.6 (6F) | yes | yes | `χ_L(a) = (D_L/a)`, quadratic, `χ_L(−1) = (−1)^k`, `toUnitHom` |
| 5.10 | ThetaSeries §7.1 (7A) | yes | yes | reductions in `Γ₀(N)` and in `Γ(N)` |
| 5.10 | ThetaSeries §7.2 (7B) | yes | yes | coset splitting with no level condition |
| 5.10 | ThetaSeries §7.3 (7C) | yes | yes | case `ν = 0`; Check 2 |
| 5.10 | ThetaSeries §7.4 (7D) | yes | yes | bundled form, two spellings |
| 5.10 | ThetaSeries §7.5 (7E) | yes | yes | coset Gauss sums, surviving class `−γ` |

- Previous review (of this same folder text, at `c7f9a4f`): no finding to repair. Its small corrections are unrepaired, the folder being unchanged: the missing Lean statement of 5.10 (C01 here), the graded-ring name in untouched text (C02 here, now with the Mathlib declaration that has the object), the *Needs:* line (N01 here). Its remark that 5.8–5.10 cite no source is not raised again: the three sections derive their statements from the cited ThetaSeries sections and 5.5 in a visible route, which I rederived.
- Source locators checked against the text: 1 (Venkov, Theorem 16.1, p. 59, in the changed passage of 5.6). The other seeded targets lie in untouched text the change does not affect.
- Library declarations opened at the pins: Mathlib `Real.fourier_comp_linearIsometry` (`Analysis/Fourier/FourierTransform.lean`), `ModularForm.slash_neg_one`, `OnePoint.isZeroAt_iff_exists_SL2Z`, `UpperHalfPlane.IsZeroAtImInfty`, `MulChar.toUnitHom`, `ModularGroup.S`, `CuspForm.discriminantEquiv`, `ModularForm.mvPolynomialEquiv`; Tau Ceti `ZLattice.cosetGaussSum`, `cosetGaussSum_eq_zero`, `cosetGaussSum_eq_of_mem` (`Algebra/Module/ZLattice/CosetGaussSum.lean`), `ZLattice.IsEven.cexp_pi_mul_I_mul_norm_add_sq`, `modFormCharSpace`, `cuspFormCharSpace`, both `_iff_nebentypus`, `char_neg_one_of_cuspFormCharSpace_ne_bot`, `ZLattice.IsEven.nebentypus`, `existsUnique_finsupp_E₄_discriminant`.
- Cross-roadmap citations resolved: 20 ThetaSeries sections (table); GrossZagierAndArithmeticHeightsPartII §12.5 and its contract for this roadmap; SiegelModularForms §5.3; SuccessiveMinima §1.5 (untouched line 804) resolves on `main` as the label of `exists_successiveMin_witnesses`.
- Merge base against head: 0 layers or headings removed or retitled, 3 sections added at the end of Layer 5; `Suggested.lean` unchanged; every changed file of the pull request lies in a folder it names as its own. The other open pull request that touches this roadmap merges cleanly with this one.
- Pull request text: title counts (17 roadmaps, 57 sections) agree with its table; the paragraph on this roadmap, the SiegelModularForms and ThetaSeries sentences agree with the diff at this head.
- Overlap check: read ThetaSeries, SphericalCodesAndKissingNumbers, OrthogonalTamagawaAndLatticeMass, IntegralLattices, HKZAndSlideReducedBases and SiegelModularForms; nothing shared. ThetaSeries declares theta series with spherical coefficients not its target; SiegelModularForms §5.3 (pluriharmonic, degree `g`) cites 5.6 and 5.10 for `g = 1`; the pinned Mathlib and Tau Ceti have no theta series with a harmonic coefficient.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`, no UPWARD, CYCLE or `moved:` line. Elaboration: exit 0, 53 `sorry` warnings.
- Source independence: changed passages only; 6 passages compared (the 5.8 definition, the 5.9 inversion and its Check, the 5.10 statement, its splitting and its `Γ(N)` step) with 2 texts, venkov2001 §16 and the docstrings of Tau Ceti's `CosetGaussSum.lean`: none shared. The change adds no source locator; the arrangement was not compared, no layer being added, removed or reordered.
- Research link: Venkov 2001 (shells of extremal lattices as designs, Layer 5), Dutour Sikirić–Schürmann–Vallentin 2007 (eight-dimensional perfect forms, Layer 4), Cohn–Kumar–Miller–Radchenko–Viazovska 2017 (rank 24). The new 5.10 is the cuspidality input of the unitary Borcherds-product divisor in GrossZagierAndArithmeticHeightsPartII §12.5. Rests on the README's references and that roadmap's contract.

## Not verifiable

- Fourteen of the fifteen seeded targets (0.1, 1.1, 1.2, 1.4, 1.5, 1.7, 1.8, 1.9, 2.2, 3.3, 4.1, 5.5, 6.1, 7.4) lie in text the change neither touches nor affects; their source locators were not reread. 5.5 has no source locator; its formula was checked numerically through 5.9.
- 5.8–5.10 cite no published text, so they were checked by derivation and computation, not against a source.
- The `q`-expansions of the Checks were computed to `q¹²` only, and the slash identities at one point `τ` each.

Automatic checks set aside as false positives: the scan for TeX syntax flagged the displayed splitting formula of 5.10 (line 1559). That line is inside a fenced code block nested in a list item of the route, so it renders as code.

## Source issues

- none

## For the human reviewers

- none
