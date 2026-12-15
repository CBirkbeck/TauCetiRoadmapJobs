# Review of LatticePackingsAndPerfectForms (pull request #6292 at c7f9a4f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 260 changed lines since `c50442c`. The change adds §§5.8–5.10: coset theta series with a polynomial coefficient, their inversion law with the sign `(−1)^ν`, and cusp forms on `Γ₀(N)` with the lattice's character at every level. It also adds pointers in 5.6, the summary, the scope, the ordering and the contracts. I recomputed every formula and constant of the new sections and evaluated every Check numerically. All twenty ThetaSeries sections cited and all new Mathlib and Tau Ceti names exist at the pins and say what is used. The dependency check and the elaboration pass. There is no finding: three small corrections (one about untouched text) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — §5.10 can be stated at the pins, but `Suggested.lean` does not state it

`Suggested.lean` states the level-one case as `exists_cuspForm_harmonicTheta` (5.6), and its module docstring lists "harmonic theta modularity" among the headlines. 5.10 is now the general form, and it is the statement GrossZagierAndArithmeticHeightsPartII §12.5 consumes, so the acceptance test does not cover the new contract. Every carrier exists at the pins:

- the file's own `PosDefForm.harmonicTheta`, `IsHarmonic` and `stdLattice`;
- Tau Ceti's `ZLattice.IsEven`, `ZLattice.level`, `ZLattice.IsEven.nebentypus` and `TauCeti.cuspFormCharSpace`;
- Mathlib's `CuspForm` and `MulChar.toUnitHom`.

I appended the statement below to a copy of `Suggested.lean`, with two extra imports (`TauCeti.NumberTheory.ModularForms.ThetaSeries.Nebentypus`, `TauCeti.NumberTheory.ModularForms.DiamondOperators`). It elaborates, and the only new message is the `sorry` warning. If 5.10 is meant as a headline, would the author add it beside `exists_cuspForm_harmonicTheta`?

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

## C02 — §§5.8–5.10 cite no source

5.10 is a classical theorem, but neither it nor 5.8–5.9 names a text, so a reader cannot check the statement against the literature. The neighbouring 5.6 cites Venkov, Theorem 16.1 (p. 59), which treats even unimodular lattices only. Nothing is wrong in substance: the statements and routes follow from ThetaSeries Layers 1–7, and I recomputed them. Adding at 5.10 the locator of a text that states the theorem with a harmonic coefficient would let a reader check it. I did not open such a text, so I name none.

## C03 — Untouched text: §5.7 and the *From Tau Ceti* table name a declaration the pin does not have

Three places cite `TauCeti.ModularForm.mvPolynomialEquivModularForms` in `TauCeti/NumberTheory/ModularForms/LevelOne/GradedRing.lean`: the *Needs:* line of 5.7, its row in Layer 5's Dependencies, and the *From Tau Ceti* table. Neither the name nor the file exists in the pinned Tau Ceti or Mathlib, so an implementer of Venkov's route looks for it in vain. The pin does have:

- Mathlib's `discriminantEquiv` and `ModularForm.rank_eq_one_add_rank_cuspForm`, in `LevelOne/DimensionFormula.lean`;
- Tau Ceti's `existsUnique_finsupp_E₄_discriminant`, in `LevelOne/E4Discriminant.lean`, for weights divisible by `4`.

Name the ones the route uses, or describe the graded ring in prose. The text is on `main` and the change does not touch it, so this belongs in a separate pull request.

## N01 — The *Needs:* line of 5.10 omits 0.5 and ThetaSeries §3.3

Its route takes `μ = min A⁻¹` from the dual form of 0.5, and its second Check uses TS 3C (`Θ_A(i) ≥ 1`). Both are reached only through 5.8. Add them to the *Needs:* line and to the 5.10 row of the Dependencies table.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
| --- | --- | --- | --- |
| 5.8 parity `θ_{A,−v,P} = (−1)^ν θ_{A,v,P}`, so `Θ_{A,P} = 0` for odd `ν` | `A₂`, `P = x₁x₂(x₁+x₂)` | exact shell sums `|a|,|b| ≤ 10`: `Θ` coefficients `q⁰…q⁶` all `0` | Pass |
| 5.8 `q_N`-support `m ≡ N A[w]/2 (mod N)` | `A₂`, `w = (2/3, −1/3)`, `N = 3` | `N A[w]/2 = 1`; nonzero exponents `1, 4, 7` with coefficients `−2/9, 16/9, −40/9` | Pass |
| 5.8 level description (`N A⁻¹` even integral) against TS 2E | `2I₂`, `A₂`, `[[2,1],[1,4]]` | levels `4, 3, 7`; TS 2.5 states the same Gram-inverse criterion | Pass |
| 5.8 Check 1 | `2I₂`, `Re(x₁+ix₂)⁴`; `x₁²−x₂²`, `x₁x₂` | `/4`: `0,1,−4,0,16,−14,0,0,−64,81,56` at `q⁰…q¹⁰`, as stated; the other two give `0` to `q¹²` | Pass |
| 5.8 Check 2 | `2I₂`, `P = A[x]` | `8,16,0,32,80` at `q¹…q⁵`, as stated; `tr(A⁻¹·2A) = 2n` | Pass |
| 5.9 inversion with `(−1)^ν`, no integrality | `A = [[1.3,.4],[.4,.9]]`, `v = (.2,.37)`, `τ = .3+.8i`; `P = x₁`, `P = 1` | `ν=1`: both `0.108481+0.001816i`; `ν=0`: both `0.787740−0.345227i` | Pass |
| 5.9 constants | 5.5's `(σ/i)^{−k}σ^{−ν}` at `σ = −1/τ`; `k=1, ν=3` | `i^k(−τ)^{k+ν} = (−i)^k(−1)^ν τ^{k+ν}`; `(−i)^ν(τ/i)^{k+ν} = iτ⁴ = (−i)(−1)τ⁴` | Pass |
| 5.9 coset form, `e(w·Ax) = 1` | `w = A⁻¹z`, `x ∈ ℤⁿ` | `w·Ax = zᵀx ∈ ℤ`; `A[w,δ]` changes by integers when `δ` changes modulo `ℤⁿ` | Pass |
| 5.9 Check | `A₂`, `w`, `P₃`, `S` | `(i/√3)(e(2/3)−e(−2/3)) = 1`; numerical `θ_w∣[4]S / θ_w = 1.0000`; three vectors of norm `2/3`, `P = −2/27` each | Pass |
| 5.10 splitting display | 5.9 at `v = y/c`, `σ = (cτ+d)/c` | `c^ν((cτ+d)/c)^{k+ν} = c^{−k}(cτ+d)^{k+ν}`; Gauss sum as TS 6A; matches line 1559 | Pass |
| 5.10 `Γ(N)` phase | `cosetGaussSum_eq_of_mem` phase plus `dA[m]/(2c)`, `m = −aw+ℓ` | sum `= bc(aA[w] − 2A[w,ℓ] − dA[ℓ])/(2c)`, an integer when `N ∣ b` | Pass |
| 5.10 coset series on `Γ(N)`, odd `ν` | `A₂`, `w`, `P₃`: `!![4,3;9,7]`, `!![−2,−3;3,4]`; `[[2,1],[1,4]]`, `w = (4/7,−1/7)`, `P = x₁`: four `Γ(7)` matrices | all slash ratios `1.0000`; `T` gives `e(1/3)`, as does `!![1,1;3,4] ∈ Γ₁(3)` | Pass |
| 5.10 coset series on `Γ(N)`, even `ν` | `2I₂`, `P₄`, `w = (½,0), (½,½)`; `!![5,4;16,13]`, `!![−3,4;−4,5]`, `!![1,0;4,1]` | all ratios `1.0000` | Pass |
| 5.10 Check 1 | `2I₂`, `P₄`, weight `5` | `!![3,2;4,3]`: `−1.0000`; `!![1,0;4,1]`: `1`; `−I·!![1,0;−4,1]`: `−1 = χ(−1)` | Pass |
| 5.10 Check 2 | `2I₂`, `A[x]`, `!![1,0;4,1]`, `τ = i` | `Θ∣[3]M = −0.286832−0.075457i` on both sides; `Θ_A(i) = 1.00748` | Pass |
| 5.10 Check 3 | `[[2,1],[1,4]]`, `P_u`, `u = e₁` | `P_u = 2x₁²+2x₁x₂−3x₂² = 2Re(x²)`; `/4`: `1,−3,0,5,0,0,−7,−3,9,0,−6`, as stated; `!![3,1;14,5]`: `−1.0000` | Pass |
| 5.10 Check 4 | `A₂`, `w`, `P₃` | fixed by both `Γ(3)` matrices; `T` multiplies by `−0.5+0.866i = e(1/3)` | Pass |
| 5.10 degenerate cases | `n = 0`; `N = 1`; `ν = 0` | `n=0`: constant `P`, weight `0`; `N=1`: even unimodular, trivial `χ` (5.6); `ν=0`: `c` times TS 7C–7E | Pass |
| 5.6, summary, downstream paragraph | GZPartII §12.5 contract | rank `2n−4`, `k = n−2`, `ν = 2`, weight `n`; `χ = ((−D)^{n−2}/·) = χ_F^n`, level `D` | Pass |
| C01 probe | statement above, in a copy of `Suggested.lean` | elaborates; 54 messages, all `sorry` (53 of the file, 1 of the probe) | Statable |
| C03 lead | grep of pinned Tau Ceti and Mathlib | `mvPolynomialEquivModularForms`: 0 hits; `LevelOne/GradedRing.lean` absent; 4 occurrences in the README at the merge base | Untouched text |
| Headline theorems of `Suggested.lean` | file unchanged since the merge base | `lake env lean` exits 0, 53 messages, all `sorry` | Pass |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.8 | ThetaSeries §2.1 (2A) | yes | yes | evenness, full dual lattice |
| 5.8 | ThetaSeries §2.5 (2E) | yes | yes | level via `N · Gram⁻¹` even integral |
| 5.8 | ThetaSeries §2.7 (2G) | yes | yes | finite coset shells, support congruence |
| 5.8 | ThetaSeries §3.1 (3A) | yes | yes | `thetaCoset`, convergence, holomorphy |
| 5.8 | ThetaSeries §3.3 (3C) | yes | yes | `q_N`-expansion of coset series |
| 5.9 | ThetaSeries §1.1 (1A) | yes | yes | `+` phase for every Schwartz `f`, needed for odd `ν` |
| 5.9 | ThetaSeries §2.3 (2C) | yes | yes | covolume of dual, finite discriminant group |
| 5.9 | ThetaSeries §4.1 (4A) | yes | yes | translation, period `N` |
| 5.9 | ThetaSeries §4.2 (4B) | yes | yes | scalar inversion, the case `ν = 0` |
| 5.9 | ThetaSeries §4.3 (4C) | yes | yes | translate and vector-valued inversion |
| 5.10 | ThetaSeries §2.4 (2D) | yes | yes | level of the rational model |
| 5.10 | ThetaSeries §6.1 (6A) | yes | yes | vanishing, completing the square, `N ∣ c` |
| 5.10 | ThetaSeries §6.3 (6C) | yes | yes | `k` even when `N ∣ 2` |
| 5.10 | ThetaSeries §6.5 (6E) | yes | yes | closed form, `a` odd positive, `gcd(a,c) = 1` |
| 5.10 | ThetaSeries §6.6 (6F) | yes | yes | `χ_L(a) = (D_L/a)`, `χ_L(−1) = (−1)^k`, `toUnitHom` |
| 5.10 | ThetaSeries §7.1 (7A) | yes | yes | reductions in `Γ₀(N)` and `Γ(N)` |
| 5.10 | ThetaSeries §7.2 (7B) | yes | yes | coset splitting, method carried over |
| 5.10 | ThetaSeries §7.3 (7C) | yes | yes | `ν = 0` case; Check 2 |
| 5.10 | ThetaSeries §7.4 (7D) | yes | yes | bundled forms, two spellings |
| 5.10 | ThetaSeries §7.5 (7E) | yes | yes | `cosetGaussSum`, class of `−γ` |

- Previous findings: none to carry (the previous report, of another pull request at `cbcf644`, had none).
- Library declarations opened at the pins: 11 of Mathlib (`Real.fourier_comp_linearIsometry`, `ModularForm.slash_neg_one`, `OnePoint.isZeroAt_iff_exists_SL2Z`, `UpperHalfPlane.IsZeroAtImInfty`, `MulChar.toUnitHom`, `ModularGroup.S`, `CongruenceSubgroup.Gamma`/`Gamma0`/`Gamma1`, `discriminantEquiv`, `CuspForm.rank_eq_zero_of_weight_lt_twelve`), and 13 of Tau Ceti (`ZLattice.cosetGaussSum`, `_eq_zero`, `_eq_of_mem`, `ZLattice.IsEven.cexp_pi_mul_I_mul_norm_add_sq`, `modFormCharSpace`, `cuspFormCharSpace`, both `_iff_nebentypus`, `TauCeti.char_neg_one_of_cuspFormCharSpace_ne_bot`, `ZLattice.IsEven.nebentypus`, `IsEven.thetaSeries_slash_of_mem_Gamma0`, `IsEven.thetaCoset_slash_of_mem_Gamma`, `existsUnique_finsupp_E₄_discriminant`); files as the contract rows say.
- Cross-roadmap citations resolved: 20 ThetaSeries sections (table); GrossZagierAndArithmeticHeightsPartII §12.5 and its *From LatticePackingsAndPerfectForms* contract; SiegelModularForms §5.3 (5.6 and 5.10 for `g = 1`). The overlap tool's lead on SuccessiveMinima §1.5 (untouched line 804) resolves on `main`, where 1.5 is the inline label of `exists_successiveMin_witnesses`. The other open pull request changing this roadmap merges cleanly with this one.
- Merge base against head: 0 layers or headings removed or retitled, 3 sections added at the end of Layer 5; the two contract rows whose text changed keep their content and add 5.10. Nothing changed outside the pull request's folders; `Suggested.lean` and `metadata.toml` are unchanged.
- Overlap check: I read ThetaSeries (on `main` and at this head), GeometryOfNumbersAndQuadraticArithmetic, SiegelModularForms and LFunctions, and searched SphericalCodesAndKissingNumbers, OrthogonalTamagawaAndLatticeMass, IntegralLattices and HKZAndSlideReducedBases. Nothing is shared: ThetaSeries lists theta series with spherical coefficients as not its target; GeometryOfNumbersAndQuadraticArithmetic owns only the ternary half-integral-weight case; SiegelModularForms cites 5.6 and 5.10; the harmonic theta kernel of LFunctions is the number-field one. Neither Tau Ceti nor Mathlib has a theta series with a harmonic coefficient at the pins.
- Dependency check, run this round: `depcheck: 27 roadmaps, 116 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. Elaboration, run this round: `lake env lean` on `Suggested.lean` exits 0 with 53 messages, all `sorry`. The automatic checks' one note is set aside below.
- Source independence: changed passages only. The change cites no source locator. I compared 6 passages (the 5.8 definition, the 5.9 inversion, the 5.10 statement, its splitting and `Γ(N)` bullets, and the Checks of 5.8) with 2 texts, venkov2001 §16 (Theorem 16.1, p. 59) and Tau Ceti's `CosetGaussSum.lean` docstring: none shared. The largest share of the README's parenthetical locators belongs to venkov2001, tied with Bhargava (5 each). The arrangement was not compared, since no layer was added, removed or reordered.
- Research link: Venkov 2001's design theorem (Layer 5), the eight-dimensional perfect forms of Dutour Sikirić–Schürmann–Vallentin 2007 (Layer 4) and the rank-24 bound of Cohn–Kumar–Miller–Radchenko–Viazovska 2017 (4.11). The new 5.10 is the cuspidality input of Bruinier–Howard–Kudla–Rapoport–Yang 2020, Propositions 5.2.1–5.2.2, used in GrossZagierAndArithmeticHeightsPartII §12.5. This rests on the README's references and that roadmap's README.

## Not verifiable

- 14 of the 15 seeded targets (0.1, 0.3, 0.5, 1.4, 1.6, 1.8, 2.1, 4.1, 4.5, 4.6, 6.2, 6.3, 6.4, 7.3) lie in untouched text that the change does not affect, so their locators were not checked; 5.9 was checked by computation.
- 5.8–5.10 cite no source, so their statements were checked by computation and against ThetaSeries and Tau Ceti, not against a text.
- The copy of the pull request's description I read is cut off after its list of citations in other roadmaps; any later text was not read.
- The `q`-expansions of the Checks were computed only up to `q¹²`.

Automatic checks set aside as false positives: the scanner for TeX syntax flagged line 1559 of the README. That line is a formula inside a fenced code block nested in a list item of 5.10's route, so it renders as code.

## Source issues

- none

## For the human reviewers

- none
