# Review of EllipticProblemsOnNonsmoothDomains (pull request #5483 at 328053c)

**Verdict:** needs changes

**Summary.** Changes are needed, on two points; no stated result was found false. Every formula, threshold, index and numerical value recomputed in the README and in `Suggested.lean` came out as written. The findings are that no result carries a source locator a reader can open (chapters and topics only, and the three sources that could be read cover less than the statements they are cited for), and that the theorems of Layers 1 and 2 named in the Summary are statable in their README form at the pins while the Lean file states weaker forms or omits them. There is one small correction and no format note; the human reviewers have three facts to weigh (unread main sources, proof routes the author says follow no source, a licence term).

## R01 (P2) — No result carries a locator that can be opened: sources are cited by chapter or by topic, and the three that could be read cover less than the statements they stand behind

A reader who wants to check, say, the isomorphism of §5.4 is sent to "Kondratiev 1967; Kozlov–Maz'ya–Rossmann 1997" with no theorem, section or page, in an 84-page paper and a 400-page book; the same holds for every result of the roadmap. The README contains no theorem number and no page anywhere (its Summary says the routes cite "by chapter, section or topic"), and the description states that the locators were not checked against the sources.

Where a source could be read, the citation is narrower than the statement:

- Kondratiev 1967 works only in `L²`-based spaces (the norm on p. 212 is `Σ_m ∫ r^{α−2(k−m)}|∂^m u|²`; Kondratiev1967 lines 170–176). Its Theorem 1.1 (pp. 215–216) gives existence and uniqueness in the cone when the line carries no pole, Theorem 3.1 (p. 233) solvability under finitely many conditions on a bounded domain, Theorem 3.2 (p. 234) the passage between two weights. So in §5.4 and §6.1 the "only if" direction and every `p ≠ 2` rest on the second source alone, at a place the README does not name.
- Lockhart–McOwen 1985, Theorems 6.2 and 6.3 (p. 434) and Theorem 9.1 with the paragraph on exterior boundary problems after it (pp. 441–442), give §7.2's Fredholm criterion and index change for ends whose cross-section is a closed manifold, that is `G = S^{d−1}`. Ends with a lateral boundary, and the asymptotics bullet, are not there.
- Kadlec 1964 (theorem on p. 386, summary on p. 393) proves `‖u‖_{W^{2,2}} ≤ C‖f‖` for the Dirichlet problem with Lipschitz coefficients on domains locally similar to convex ones; the constant `1` of §1.3's first two bullets and the Neumann case are not in it.

The smallest repair: at each "Prove (…)" give the theorem, section or equation number of the source (for §§1.2–1.3, 2.1–2.2, 3.1–3.2, 4.1–4.2, 5.1, 5.3–5.4, 6.1–6.3, 6.5–6.6, 7.2–7.3, 8.1–8.2, 9.1–9.3 and 10.1–10.2), and where two sources are cited for one bullet say which gives which part. The locators above can be used as they stand for §5.4, §6.1, §6.2, §7.2 and §1.3.

## R02 (P2) — Kadlec's bound, the Miranda–Talenti estimate and Cordes' theorem are statable in their README form at the pins, but `Suggested.lean` states the first two in weaker forms and omits the third

The Summary names these three as what the roadmap proves on convex domains, and the Lean file is what the finished work is tested against. As it stands, a proof of `kadlec_dirichlet` bounds the `L²` norm of the operator norm of the Hessian, which does not give §1.3's `‖∇²u‖ ≤ ‖f‖` in the Frobenius norm (for `u = sin x sin y` on `(0, π)²` the operator-norm integral is `π²/2 + 2 ≈ 6.93` against `π² ≈ 9.87`, so the two differ); `integral_hessian_sq_le_integral_laplacian_sq` is for `C²` functions on a neighbourhood of `Ω̄`, not for `H² ∩ H¹₀`; and §2.2's strong-solution theorem and §1.3's Neumann bullet have no statement. The module docstring gives as the reason that they need "Sobolev functions on domains with variable coefficients" and "the weak Neumann problem", "which this file does not define".

They need one four-line definition on carriers the file already imports. The following elaborated against the file (with `sorry` the only warning):

```lean
noncomputable def hessEntry (Ω : Opens (EuclideanSpace ℝ (Fin d))) (w : Wkp volume Ω 2 2)
    (i j : Fin d) (x : EuclideanSpace ℝ (Fin d)) : ℝ :=
  (Wkp.iteratedGradient 1 w x : EuclideanSpace ℝ (Fin d) →L[ℝ] EuclideanSpace ℝ (Fin d))
    (EuclideanSpace.single i 1) j
-- Kadlec, sharp form: conclusion of `kadlec_dirichlet` with
--   ∫ x in (Ω : Set _), ∑ i, ∑ j, hessEntry Ω w i j x ^ 2 ≤ ‖f‖ ^ 2
-- Miranda–Talenti on H² ∩ H¹₀: for `w` with `Wkp.firstOrder 1 w = (u : W1p volume Ω 2)`, `u : W1p0 volume Ω 2`,
--   ∫ x in (Ω : Set _), ∑ i, ∑ j, hessEntry Ω w i j x ^ 2 ≤ ∫ x in (Ω : Set _), (∑ i, hessEntry Ω w i i x) ^ 2
-- Cordes: for measurable `a` with the bounds of §2.2 and `∀ x, IsCordes (a x) ε`,
--   ∃! w, (∃ u : W1p0 volume Ω 2, Wkp.firstOrder 1 w = u) ∧
--     ∀ᵐ x ∂(volume.restrict (Ω : Set _)), ∑ i, ∑ j, a x i j * hessEntry Ω w i j x = f x
```

The Neumann bullet of §1.3 elaborates likewise with `u : W1p volume Ω 2` and the hypothesis `∀ v : W1p volume Ω 2, ⟪W1p.gradient u, W1p.gradient v⟫_ℝ = ⟪f, W1p.value v⟫_ℝ`. The smallest repair is to state these four with such a definition (the present `kadlec_dirichlet` and the `C²` form then follow from them and can stay as corollaries or go), and to correct the docstring's reason. Nothing in the README changes except the sentences that say the Lean form is the weaker one.

## C01 — Six declarations are algebra on bare scalars and ask an implementer for a few lines each

`vertexExponent_mul_add`, `vertexExponent_strictMono`, `one_le_vertexExponent_iff`, `half_lt_vertexExponent_three_iff`, `frobSq_smul_sub_one` and `frobenius_smul_sub_one_le` mention no object of the roadmap beyond a real number or a matrix: each is a manipulation of one square root or of `γ²|a|² − 2γ tr a + d` (the last of the four is the README Check `d = 3`, `μ = 3/4` turned into an equivalence). The README already says they are "the algebra". They do not test the theory of §6.3 or §2.2, and a reader counting 41 targets is misled about how much of the roadmap the file covers. Would you mark them in their docstrings as sanity checks of the two definitions, or keep them in the README only? None of them is wrong.

## Questions for the author

- §5.1, §5.4 and §6.1 state the weighted theory for every `1 < p < ∞` and cite Kozlov–Maz'ya–Rossmann 1997 for it, once as "on the model problem in `L^p`". I recall that monograph as working in the `L²`-based spaces `V^l_{2,β}` throughout, with the `L^p` theory in Maz'ya–Plamenevskii's papers and in Maz'ya–Rossmann 2010. Is the `p ≠ 2` case in the 1997 book, and where? I could not read the book.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 approximation, `exists_contDiff_convex_inner_approx` | `d = 0`; route inequalities | `d = 0`: `g = 0` works (`Ωᶜ = ∅`, infDist `0`); `g_0 ≤ g ≤ g_0 + 2ε/ρ`, `g ≤ R/(R+δ) + 2ε/ρ < 1` | true | none |
| 1.2 boundary identity (sample) | disc `1 − r²`; disc Neumann `3x − x³ − xy²`; annulus | `16π − 8π = 8π`; `16π − 12π = 4π`; `2π(0 − 1) = −2π` with `𝓗 = −1` on inner circle | both sides agree | none |
| 1.3 Kadlec, `kadlec_dirichlet` | disc `f = 1`; `sin x sin y` on `(0,π)²` | `π/2 ≤ π`; Frobenius `π² = π²`; operator norm `π²/2 + 2 < π²` | true; Lean weaker | R02 |
| 2.1 Miranda–Talenti (sample) | `d = 1`; annulus `(r−1)(2−r)²` | `d = 1` equality; nonconvex: `∫|∇²u|² = ∫(Δu)² + 2π` | true; Lean `C²` only | R02 |
| 2.2 Cordes (sample) | `a = 0`, `d = 0` in `frobSq_smul_sub_one`; `diag(1,4)`; `d=3,b=4` | `d = d`, `0 = 0`; `25/17 = 1 + 8/17`; roots of `(d−2)b²−2b−d` are `−1`, `d/(d−2)`; `α = 3/5 > 1/2` | true | R02, C01 |
| 2.2 identity, `laplacian_add_proj_rpow` | `d = 1` | both sides `α(α−1)(1+b)|x|^{α−2}` | true | none |
| `integrableOn_hessian_sq_norm_rpow_iff` | `α = 1`, `α = 2`, `d = 2, 3` | exponent `2α − 4 + d > 0`; `α = 1`: integrable iff `d > 2` = `1 > 2 − d/2` | true | none |
| 3.1 singular functions and Lean iffs | `ω = π`, `π/2`, `3π/2`, `2π/3`; `p = 1` | `∫ r^{p(a−2)+1}`: finite iff `a > 2 − 2/p`; `a = 2/3`: `p < 3/2`; `a = 3/2`: `p < 4`; dual: `a < 1` | true | none |
| 3.2 decomposition (sample) | Green on `r = ε` | `2c a ∫_0^ω sin²(aθ) = c a ω = πc`; symbol `(1+iξ)² − (ka)²` vanishes only at `ξ = 0`, `ka = 1` | true | none |
| 4.1 Neumann and mixed (sample) | rotated sector; `ω = 3π/2` change | `cos(aθ′+π/2) = −sin aθ′`; `Im(e^{iπ/4}z^b) = r^b sin(bθ′+π/4)` zero at `−ω/2`, `∂_θ = 0` at `ω/2`; exponents `1/3, 1, 5/3` | true | none |
| 4.2 coefficients | D–D; flat change | `(λω)^{−1} = 1/π`; `2/π` | agree with 3.2 | none |
| 5.1 Hardy, `kondratiev_hardy` | `d = 0, 1`; `d=3,γ=0`; `d=2,γ=0` | `d = 0`: `u = 0`; constant `4`; plane: right side fixed, left `≈ 2π log R` | true | none |
| 5.2 Mellin (sample) | `r^a e^{−r}`; supplier sign | `aΓ(a−λ) − Γ(a+1−λ) = λΓ(a−λ)`; supplier's `mellin(xf′)(w) = −w·mellin f(w)` at `w = −λ` gives `λũ` | true | none |
| 5.3 pencils (sample), three `sector_*_pencil_iff` | `λ = 0` in each; complex `λ` | Dirichlet `Bθ` forces `B = 0`; mixed `B = 0`; Neumann constant, `k = 0`; `G = S^{d−1}`: `j`, `2−d−j` | true | none |
| 5.4 model problem (sample) | sector `β = 1`, half-plane `β = 0` | line `1 − β`; `0` free of `kπ/ω`, `k ≠ 0`; `1` carries `y` | true | R01 |
| 6.1 Fredholm (sample) | polygon, `β_j = 0` | `kπ/ω_j = 1` forces `ω_j = π` | true | R01 |
| 6.2, 6.3 and four `vertexExponent_*` | L-shape; `d = 0`; `d = 3, μ = 3/4` | index `0 → −1`; `d = 0`: both sides true; `λ⁺ = 1/2`; circular cone `P_{1/2}(cos α) = 0` at `α = 2.28132` (`130.710°`) | true | C01 |
| 6.4 cross-section (sample) | `ω = 3π/4` mixed; hemisphere | `μ = 4/9 < 1`, `λ_* = 2/3`; `j`, `2−d−j` | true | none |
| 6.5 polygons `W^{2,p}` (sample) | square, hexagon, L-shape | `w = −π^{−1}Im(z² log z) − r²/4 + r² cos 2θ/4` vanishes on both sides; indices `0`, `−6` for `p > 4`; `0, −1, −2` at `p = 3/2, 3` | true | none |
| 6.6 mixed index | square with two changes; mixed `3π/2` at `p = 2` | `0, −2, −4` at `p = 4/3, 4`; mode `y·w(log r)`: `H²` norm sees only `w′, w″` | true | none |
| 7.1 weights (sample) | dictionary; `d=3,l=2,β=1` | `−(δ−j)p − d = p(β−l+j)` iff `δ = l−β−d/p`; `δ = −1/2`, `−1 < −1/2 < 0` | agrees with supplier's `ρ^{−δp−n}` | none |
| 7.2 conical ends (sample) | half-space | eigenvalues `k`, `2−d−k`, `k ≥ 1`; sign of jump: larger `β_∞`, smaller domain | true | R01 |
| 7.3 plane | `δ ∈ (k, k+1)`, `(−k−1, −k)`; disc exterior | kernel `2k+1`, dual weight `−δ` gives cokernel `2k+1`; jump `2` at `0` | true | none |
| 8.1 dihedral angle (sample) | `ω = 3π/2`, `π/2` | `s < 5/3`; line `1 − δ`, strip `|1−δ| < π/ω` free of `±kπ/ω` | true | none |
| 9.1 interface (sample) | `r^{1/2}` | `1/2 > 1 − β` iff `β > 1/2`; `∂_d χ(|x|) = 0` at `x_d = 0` | true | none |
| 10.1, three `stokes_streamFunction_*` | determinant; `λ = 1`; `λ = 0`; `λ = −1` | `q·det = 4λ² sin²ω − 4 sin²λω`; `8 sin ω (sin ω − ω cos ω)`; `sin²ω − ω² < 0`; clamped L-shape roots `0.5951563938`, `0.7590419588`; free `0.5444837368`, `0.9085291898` | true | none |
| 10.2, `exists_moffatt_angle` | `ω_M`; `146.4°`, `146.2°`; `ω = π/2` | `x* = 4.493409`, `cos x* = −0.217234`, `ω_M = 2.553566 = 146.3085°`, `x*/ω_M = 1.75966`; roots `1.72832`, `1.78915`; none; `2.739593 + 1.119025i`, `4.808251 + 1.463928i`; `e^{π/1.119} = 16.57`; max of `sin x/x` on `[2π, ∞)` is `0.12837` | true | none |

Downstream use: the adjoint `H²`-regularity hypothesis of GalerkinMethodsAndLagrangeFiniteElements §6.3 on convex domains (from the README's Downstream consumers), 5 clauses: bounded convex `Ω` → §1.3; Lipschitz uniformly elliptic `A`, transposed → §1.3 variable coefficients (no symmetry assumed); weak solution in `H¹₀` → PDE §4.2; `w ∈ H²` with first-order part `z` → §1.3, Tau Ceti `Wkp.firstOrder`; bound by `Creg‖g‖` → §1.3's constant. In Lean only the case `A = I` is stated, in the operator norm (R02); the consumer's predicate lives in another roadmap's file and is not importable.
Downstream use: the decomposition on polygons (§3.2, from the Summary), 6 clauses: polygon and corners → Conventions; cutoffs `η_j` → Conventions; dual functions `z_j` → §3.2; weak solution → PDE §4.2; `u_R ∈ H² ∩ H¹₀` → Tau Ceti `Wkp`, `W1p0`; coefficient formula → §3.2. Not statable: no polygon carrier, as the docstring says.
Downstream use: Kondratiev's Fredholm criterion (§6.1, from the Summary), 5 clauses: domain with conical points → §6.1; `(L, B)` with the Lopatinskii–Shapiro condition → GeneralEllipticBoundaryProblems §§1.1–1.2; pencil → §5.3; spaces `V^l_{p,β⃗}` → §5.1; Fredholm → Mathlib `ContinuousLinearMap.IsFredholm`. Not statable: no weighted spaces, as the docstring says.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | FunctionSpacesOnDomainsAndBoundaries §1.2, §5.1, §7.3 | yes | yes | `H^s(Ω) = W^{s,2}(Ω)` for every `s ≥ 0` is §7.3's last sentence |
| Conventions | PDE §1.6, §1.8, §4.2, §4.5, §9.1 | yes | yes | §9.1 defines `C^{1,1}` domains by §1.6's predicate |
| 1.1 | PDE §1.6 | yes | yes | extension and Rellich |
| 1.2 | GeometricMeasureTheory §6.2 | yes | yes | compactly supported `C¹` fields; the `W^{1,1}` extension is the route's |
| 1.3 | PDE §1.5, §1.6, §4.2, §4.5, §5.6 | yes | yes | §5.6 gives classical solvability on `C^{2,α}` domains |
| 1.3 | GeneralEllipticBoundaryProblems §3.2, §5.2, §8.1, §8.2 | yes | yes | §3.2 regularity bullet; §5.2 index `0` |
| 2.1 | PDE §4.2 | yes | yes | |
| 2.2 | PDE §1.5; §5.7 (Check) | yes | yes | §5.7's field with `γ = 3/5`, `n = 3` gives `b = 4` |
| 3.1 | FunctionSpacesOnDomainsAndBoundaries §1.1, §1.2; PDE §5.2 (Check) | yes | yes | slit-disc Check is in PDE §5.2 |
| 3.2 | PDE §1.6, §4.2, §5.7 | yes | yes | |
| 3.2 | FunctionSpacesOnDomainsAndBoundaries §1.2; GeometricMeasureTheory §6.2 | yes | yes | |
| 4.2 | PDE §1.8, §4.5, §5.7 | yes | yes | |
| 4.2 | GeneralEllipticBoundaryProblems §8.1; GeometricMeasureTheory §6.2 | yes | yes | |
| 5.1 | HardyHilbertAndCarlemanInequalities §2.2 | yes | yes | `ε = s/p`: constants `(p/|s−p+1|)^p` both ways |
| 5.1 | PDE §1.4 | yes | yes | |
| 5.2 | SpecialFunctionsAffineHeisenbergGroups §1.1 | yes | yes | both named statements there |
| 5.3 | GeneralEllipticBoundaryProblems §1.1, §1.2, §4.2, §11.1 | yes | yes | |
| 5.3 | AutomorphicSpectralTheory §0.16 | yes | yes | |
| 5.3 | RiemannianGeometry R5c; PositiveMass §1.2 (Check) | yes | yes | exceptional set `{j} ∪ {2−n−j}` |
| 5.4 | GeneralEllipticBoundaryProblems §4.2 | yes | yes | local form |
| 6.1 | GeneralEllipticBoundaryProblems §5.1; PDE §1.6 | yes | yes | |
| 6.3 | RiemannianGeometry R5c; PDE §4.2 | yes | yes | min–max and positive first eigenfunction |
| 6.4 | RiemannianGeometry R5c; GeneralEllipticBoundaryProblems §11.2; PDE §1.6 | yes | yes | §11.2 covers general boundary operators |
| 6.5 | PDE §4.2, §5.7 | yes | yes | |
| 6.6 | PDE §4.5 | yes | yes | |
| 7.1 | PositiveMass §1.1; PDE §1.6 | yes | yes | weight `ρ^{−δp−n}` |
| 7.2 | PositiveMass §1.4 | yes | yes | index jumps; boundary conditions retained |
| 7.3 | PositiveMass §1.1, §1.4 (Check); PDE §4.5 | yes | yes | |
| 8.1 | PDE §4.2, §5.1 | yes | yes | §5.1 is cited for the method; the statement is proved in 8.1 |
| 8.1 | FunctionSpacesOnDomainsAndBoundaries §1.2, §7.2 | yes | yes | |
| 8.2 | PDE §4.2, §4.5; FunctionSpacesOnDomainsAndBoundaries §1.2 | yes | yes | |
| 9.1 | PDE §4.5, §5.1; FunctionSpacesOnDomainsAndBoundaries §1.2, §7.2 | yes | yes | |
| 9.2 | PDE §4.5, §4.6, §5.7 | yes | yes | |
| 9.2 | GeneralEllipticBoundaryProblems §8.1; FunctionSpacesOnDomainsAndBoundaries §1.2, §5.3 | yes | yes | |
| 9.3 | PDE §4.5 | yes | yes | |
| 10.1 | EllipticSystemsAndElasticity §4.1, §4.2, §5.2, §5.3 | yes | yes | `κ = (λ+3μ)/(λ+μ) = 3 − 4ν` |
| 10.1 | GeneralEllipticBoundaryProblems §9.1 | yes | yes | |
| 10.2 | EllipticSystemsAndElasticity §10.1, §10.3; GeneralEllipticBoundaryProblems §9.2 | yes | yes | |
| Scope | EllipticSystemsAndElasticity §7.2; GeneralEllipticBoundaryProblems Layer 10; AsymptoticExpansions §8.2; CapacityAndFinePotentialTheory Layer 12; NewtonianPotentialAndKelvinTransform §3.2 | yes | yes | not suppliers |
| Downstream consumers | GalerkinMethodsAndLagrangeFiniteElements §6.3 and three others | yes | yes | hypothesis and wording as quoted |

Dependency check output: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. All ten suppliers are on main.

Overlap check: read GeneralEllipticBoundaryProblems, EllipticSystemsAndElasticity, FunctionSpacesOnDomainsAndBoundaries (on main), PDE, ClassicalSolutionsOfLinearElasticity and HalfSpaceElasticityAndHertzContact (open heads); nothing shared: each leaves corners, mixed-problem regularity, weighted spaces and exterior domains outside in its Scope, and no other roadmap states Kadlec's, Cordes', Kondratiev's or Moffatt's results.

Source independence: 9 passages compared with 3 sources (Kondratiev1967, LockhartMcOwen1985, Kadlec1964), none shared; largest share Grisvard1985, about 12 of about 40 source citations; contents compared with Grisvard1985: not done, no legal copy could be read.

Research link: Layers 5–9 state the corner and edge theory of Kondratiev (1967), Dauge (1988), Kozlov–Maz'ya–Rossmann (1997) and Maz'ya–Rossmann (2010); Layer 1 supplies the `H²` regularity on convex polygons and polyhedra that finite element error analysis assumes. Rests on the README's Summary, its Downstream consumers and Kondratiev1967 §§1 and 3.

- Source locators checked against the text: 9 (Kondratiev 1967 norm p. 212, Theorems 1.1, 3.1, 3.2; Lockhart–McOwen 1985 Theorems 1.3, 6.2, 6.3, 9.1 and pp. 441–442; Kadlec 1964 theorem p. 386 and summary p. 393). The README itself gives none to check.
- Library declarations opened at the pins: `TauCeti.Wkp`, `Wkp.firstOrder`, `Wkp.iteratedGradient` (`Analysis/Sobolev/Wkp/Basic.lean`), `TauCeti.IteratedGradient` (operator norm), `Wkp.denseRange_restrictL_ofTestFunctionₗ_top_of_isLipschitzDomainWith`, `ContinuousLinearMap.index`, `ContinuousLinearMap.index_add_of_isCompactOperator` (used in three Tau Ceti files), `TauCeti.MemWeightedLp`, `TauCeti.MemWeightedSobolev` (weight `‖x‖^{−δp−n}`), Mathlib `setOfPred_gauge_lt_one_eq_self_of_isOpen`, `ContinuousLinearMap.IsFredholm`; the 38 `#check` lines of the file elaborate.
- No Tau Ceti or Mathlib file at the pins mentions Kadlec, Miranda–Talenti, Cordes, Kondratiev, Grisvard or Moffatt; the near-match list for the 52 declarations has no same statement.
- Cross-roadmap citations resolved: 88 section citations (counted per citing section) in 10 suppliers, all found on main and all stating what is used; 5 further roadmaps named in Scope and 4 in Downstream consumers.
- Automatic checks: all passed on this head; none set aside.
- Elaboration: `Suggested.lean` gives 41 `sorry` warnings and nothing else; the elaborated types of all 52 declarations were compared with the README statements, and no section binder is lost.
- One-tactic probe (`simp` with the definition unfolded) on 8 declarations (`mixedSingular_ofReal`, the four `vertexExponent_*`, `frobSq_smul_sub_one`, `sectorDirichletSingular_eq_zero_of_arg`, `stokes_streamFunction_zero_eq_zero`): none closes. Four scratch statements elaborated (R02).
- The description's counts hold: 11 definitions, 41 theorems, ten layers, the supplier sections as listed.

## Not verifiable

- Grisvard 1985 (Layers 1–4, §6.5, §6.6): no legal copy found; the chapter citations were not checked.
- Kozlov–Maz'ya–Rossmann 1997 and 2001, Maz'ya–Rossmann 2010, Maugeri–Palagachev–Softova 2000: books with no legal copy found.
- Dauge 1988 and 1989, Talenti 1965: publisher paywall; the author's page for Dauge 1988 did not answer.
- Nirenberg–Walker 1973, Savaré 1998, Kellogg–Osborn 1976: publisher paywall. McOwen 1979, Moffatt 1964, Williams 1952: no legal copy found.
- So of the sampled targets, 1.2, 2.1, 2.2, 3.2, 4.1, 5.2, 5.3, 6.4, 6.5, 7.1, 8.1 and 9.1 were checked by computation only; 5.4, 6.1 and 7.2 also against Kondratiev 1967 and Lockhart–McOwen 1985.
- §6.2's `H²` line when an integer eigenvalue lies on the closed line (attributed to Dauge 1988): checked only on the mixed corner `ω = 3π/2` by the mode computation in the table.

## Source issues

- none

## For the human reviewers

- **Not tested.** Grisvard 1985 has the largest share of the citations and Kozlov–Maz'ya–Rossmann 1997 the next; neither text nor table of contents could be read, so wording and arrangement were not compared with them.
- **Scope.** The description says seven proof routes follow no cited source (§3.1 dyadic argument, §6.2 two steps, §8.1 modes, §8.2 gnomonic chart, §10.1 Airy argument, §10.2 cut-off stream function and the bound on `sin x/x`). The statements are in the refereed literature; these routes are the author's.
- **Licence.** Kadlec 1964 was read from the Czech Digital Mathematics Library, whose terms allow personal use only; it was used to check the citation and nothing of it is reproduced.
