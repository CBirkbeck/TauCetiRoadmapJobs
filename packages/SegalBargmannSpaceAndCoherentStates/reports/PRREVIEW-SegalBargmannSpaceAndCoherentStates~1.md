# Review of SegalBargmannSpaceAndCoherentStates (pull request #3282 at 3dd5988)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every theorem, convention, Check and worked example was recomputed by hand (Taylor-coefficient identities, the kernel and its conjugation, the ladder identities, the coherent-state coefficients and overlaps, the resolution of the identity, the phases of the evolution) and none is false; all Hall locators were read in the text and support what they are cited for; every supplier citation and library name resolves. There are no small corrections and two format notes. Three points are left to the human reviewers: the restriction to one variable and width `t = 1`, the reliance on a single source read, and two external Lean developments that were not opened.

## N01 — Two Mathlib names are given without their namespace

`MemLp.integrable_mul` (2.2, 3.1, supplier contracts) and `integral_mul_deriv_eq_deriv_mul` (3.4, supplier contracts) live in `MeasureTheory` at the pin (`MeasureTheory.MemLp.integrable_mul`, `MeasureTheory.integral_mul_deriv_eq_deriv_mul`); the other cited names resolve as written.

## N02 — The Layer 1 heading of the Lean file differs from the README's

`Suggested.lean` line 40 reads "Layer 1: point evaluations and Taylor coefficients"; the README's Layer 1 is "Taylor coefficients and the reproducing kernel".

## Verified sound

Adversarial table. Notation as in the README; "LHS/RHS" are the two sides computed here.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `fockMeasure`, `bargmannKernel` | compared with SpecialFunctionsAffineHeisenbergGroups `Suggested.lean` lines 805–806, 819–821; Hall Def. 3.3 at `t=1`, Thm 6.2 (6.1) at `ħ=1` | bodies identical character for character; `µ₁ = π⁻¹e^{−|z|²}`; kernel `π^{−1/4}e^{(−z²+2√2xz−x²)/2}` | agree | none |
| 1.1 `memLp_two_fockMeasure_iff` | `G=0`; `G=ζⁿ`; `e^{ζ²/4}`; `e^{ζ²/2}` | `0=0`; `n!·1 = 2∫r^{2n+1}e^{−r²}dr = n!`; series `Σ C(2k,k)16^{−k} = 2/√3`, integral `π⁻¹·√(2π)·√(2π/3) = 2/√3`; density `e^{−2y²}`, terms `~(πk)^{−1/2}`, both divergent | true | none |
| Polarization of 1.1 | `⟨ζᵐ,F⟩`; `⟨ζ³,ζ²⟩` | `m!·a_m(F)`; `0` | true | none |
| 1.2 `fockKernel_spec` | `w=0`, `G=ζ²+3`; `G=ζ`, `w=i`; `F=0`; `F=cK_w`; `G=ζ̄` | `3`; `⟨K_i,ζ⟩ = i`, wrong kernel `e^{ζw}` gives `−i`; `0=0`, `c=0`; `|c|e^{|w|²} = e^{|w|²/2}·|c|e^{|w|²/2}`; `⟨K_w,ζ̄⟩=0 ≠ w̄` | true; conjugate pinned; junk branch of `fockKernel` excluded by `‖K_w‖ = e^{|w|²/2} ≠ 0` | none |
| 2.1 `memLp_mul_iff_memLp_deriv` | `G` constant; `G=ζⁿ`; `G=ζ̄` | `‖ζ‖²=1 = 0+1`; `(n+1)! = n·n! + n!`; `m·m! ≤ (m+1)! ≤ 2m·m!` for `m ≥ 1`; `∫|ζ|⁴dγ = 2 ≠ 0+1` | true | none |
| 2.2 adjointness | `G=1,H=ζ`; `G=ζ,H=ζ²`; weight `2π⁻¹e^{−2|ζ|²}` | `1=1`; `⟨ζ²,ζ²⟩=2 = ⟨ζ,2ζ⟩=2`; `½ ≠ 1` under the wrong weight | true | none |
| 2.3 `deriv_eq_of_forall_integral_conj_pow_mul` | `H=ζ²,K=2ζ`; `H=0,K=ζ̄²` | `n=1`: `2!·1 = 1!·2`; other `n`: `0=0`; antiholomorphic `K` satisfies hypothesis, `K≠0` | true; Lean orientation `deriv H = K` matches | none |
| Layer 2 Example (ladder theorem on `ℂ[ζ]`) | `a=d/dζ`, `b=ζ` against QuantumHarmonicOscillator Layer 1 hypotheses | `⟨aP,Q⟩=⟨P,bQ⟩` is the conjugate of 2.2; `ab−ba=1`; tower `‖ζⁿ‖² = n!‖1‖²` | consistent with 1.1 | none |
| 3.1 `bargmannTransform_spec` | `ζ=x+iy` general; `f=h₀,h₁,h₂`; sign `+ζ²/2` | `∫|K(ζ,u)|²du = e^{2x²−(x²−y²)} = e^{|ζ|²}`; `conj K(ζ̄,u) = K(ζ,u)`; `1, ζ, ζ²/√2`; wrong sign gives `e^{ζ²}`, density `e^{x²−3y²}` | true | none |
| 3.2 `hasSum_coherentState` | `α=0`; general `α,β`; generating function at `x=√2u, t=α` | `ψ₀=h₀`; `e^{√2uα−α²/2}·π^{−1/4}e^{−u²/2} = K(α,u)`; `‖ψ_α‖² = e^{−|α|²}e^{|α|²} = 1`; `2Re(exponent) = −|α−β|²`; `(u+d/du)ψ_α = √2αψ_α` | true; Lean scalar `e^{−|α|²/2}αⁿ/√n!` matches | none |
| 3.3 `inner_eq_integral_coherentState` | `f=g=h₀`; `f=h₀+h₁, g=h₁+ih₂` | `π⁻¹∫e^{−|α|²}dα = 1`; integrand `e^{−|α|²}(1+α)(ᾱ+iᾱ²/√2)`, only `|α|²` term survives, integral `π`, `⟨f,g⟩=1` | true; supplier `bargmann_spec` clause 4 gives the a.e. identification used | none |
| 3.4 `bargmannTransform_ladder` | general Schwartz `ψ`; `ψ=h₀` | `∂_uK=(√2ζ−u)K`, `∂_ζK=(√2u−ζ)K`; `(1/√2)∫(2u−√2ζ)Kψ = ∫(√2u−ζ)Kψ`; `(1/√2)∫√2ζKψ = ζBψ`; `a†h₀ = √2u·h₀ = h₁` | true | none |
| 3.5 `bargmannTransform_evolution` | `f=hₙ`; `t=2π, π, π/2`; `α` general | both sides `e^{−it(n+½)}ζⁿ/√n!`; `−1`; `−i(−1)ⁿ`, `K(ζ,−u)=K(−ζ,u)`; `e^{−3iπ/4}ζ` vs wrong direction `e^{iπ/4}ζ`; `|e^{−it}α|=|α|` | true | none |
| Layer 3 Examples | `Bψ_α`; Heisenberg rotation; Husimi | `e^{|ζ|²/2}e^{−|ζ|²/2−|α|²/2+ζα}`; `e^{it(n−½)}e^{−it(n+½)} = e^{−it}`, and `(Q+iP)/√2 ↦ e^{−it}a` from QuantumHarmonicOscillator 4.2; `∫π⁻¹|⟨ψ_α,f⟩|²dα = ‖f‖²` | true | none |

- Source locators checked against the text: 16 of 16, all in Hall2000 (lines 146–170, 471–475, 482–504, 535–540, 1085–1097, 1169–1187, 1198–1215, 1477–1482, 1487–1490, 2851–2864, 2880–2896, 2929, 2988–2989, 3038–3039).
- Library declarations opened at the pin: 23 Mathlib names elaborated with `#check` (all found; two under `MeasureTheory`, see N01); Tau Ceti `hermiteFunction`, `hermiteFunctionLp`, `coeFn_hermiteFunctionLp`, `hermiteHilbertBasis`, `coe_hermiteHilbertBasis`, `hermiteAnnihilationCLM`, `hermiteCreationCLM`, `hermiteAnnihilationCLM_apply_hermiteSchwartzMap`, `hermiteSchwartzMap` and `Polynomial.hasSum_hermite_generating_function` (`RingTheory/Polynomial/Hermite/GeneratingFunction.lean` line 80) read in the source.
- Pinned Mathlib and Tau Ceti searched for a Bargmann transform, coherent states and a Gaussian space of entire functions: none (Mathlib has only the abstract `RKHS`, as the README says).
- Cross-roadmap citations resolved: SpecialFunctionsAffineHeisenbergGroups 3.4, its Examples and 4.1 (`fockSpace_spec`, `bargmann_spec` in its `Suggested.lean` lines 832–845); ThetaKernelsForUnitaryDualPairs §3.45 (i), (ii), (iv); QuantumFoundations §4.2, §9.2; MetaplecticAutomorphicForms §1.2; QuantumHarmonicOscillator Conventions, 1.1, 1.2, 4.2 at its open head.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/SegalBargmannSpaceAndCoherentStates/Suggested.lean`: ten `sorry` warnings and nothing else. The elaborated type of each of the 15 declarations was compared with its README statement: same hypotheses and generality, no binder lost, nothing changed.
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the ten theorems closes. All ten README headline results are stated; none is absent or stood in for.
- The automatic checks all passed on this head; the description was read against the head (new roadmap, 10 theorems, 5 definitions, one open supplier) and agrees with it.

Overlap check: read QuantumHarmonicOscillator, FractionalFourierTransform, OrnsteinUhlenbeckSemigroup, ThetaKernelsForUnitaryDualPairs, SpecialFunctionsAffineHeisenbergGroups, OrthogonalL2Bases, QuantumFoundations; the Fock measure, Bargmann kernel and Bargmann isometry are owned by SpecialFunctionsAffineHeisenbergGroups 3.4 (cited, definitions copied under this roadmap's own namespace); the Fock model in any dimension by ThetaKernelsForUnitaryDualPairs §3.45 (cited); the Heisenberg rotation by QuantumHarmonicOscillator 4.2 (cited); FractionalFourierTransform only remarks on the Bargmann form of its transform and states no target on it; the reproducing kernel, the ladder domains, the pointwise transform and the coherent states in `L²(ℝ)` have no other owner.

Source independence: 16 locators and 6 further passages (the statements of 1.2, 2.2, 3.1 and 3.3, the introduction of Layer 2, the note to 3.5) compared with 1 source, none shared (longest common run four words); largest share Hall2000, 16 of 16 locators; contents compared with Hall2000: independent (Layers 1, 2, 3 draw on its §§2–3, §6.1, §6.2 and §10.2 but 1.1, 2.1, 2.3, 3.2 and 3.5 have no counterpart there, and the order Layer 1 before Layer 2 is forced by the *Needs:* lines of 2.1–2.3 on 1.1).

Research link: The targets are the one-variable Segal–Bargmann theory of Bargmann (1961) and Klauder's coherent-state resolution of the identity (1960), as surveyed in Hall (2000) §§3, 6, 10.2, which uses them for quantization, Toeplitz operators and phase-space densities; rests on the README's references and Hall2000.

## Not verifiable

- Bargmann (1961) and Klauder (1960): cited through Hall only, by the README's own statement; not read, and no locator into either is used.
- The two external Lean developments named under "Related formal work" in the README (the phase-retrieval repository and physlib) were not opened; the README's description of them and the statement that nothing is taken from them were not checked.

## Source issues

- **Misprint** in Hall2000 at Theorem 6.2, Point 1, p. 23: the source says the transform is a holomorphic function of `z` in real `d`-space; it should be complex `d`-space; affects nothing.
- **Misprint** in Hall2000 at the proof of Theorem 6.2, p. 23: the source says the kernel's exponent is minus the whole bracket `z² + 2√2xz − x²`; it should be `−z² + 2√2xz − x²`, as in (6.1); affects nothing.
- **Misprint** in Hall2000 at §10.2, (10.9), p. 56: the source says the left side is the coherent state evaluated at `z`; it should be evaluated at the real variable `x`; affects nothing.
- **Misprint** in Hall2000 at §3.2, Step 2, p. 9: the source says the boundary term in the `n = 0` integral has exponent `−A²/2`; it should be `−A²/t`; affects nothing.

## For the human reviewers

- Scope: 1.2 cites Hall, Theorem 3.4, which holds for every dimension `d` and width `t`; the roadmap states `d = 1`, `t = 1` only, and its scope section excludes several variables. No roadmap on main states the `d`-variable kernel.
- Sources: the one source read is Hall's lecture notes (Contemp. Math. 260; arXiv:quant-ph/9912054v2). Bargmann (1961) and Klauder (1960) are cited through it. Targets 2.1, 2.3, 3.2, 3.5 carry "proved here" and no locator.
- Licence: `fockMeasure` and `bargmannKernel` in `TauCetiRoadmap/SegalBargmannSpaceAndCoherentStates/Suggested.lean` (lines 31–38) are copied from the project's own SpecialFunctionsAffineHeisenbergGroups. The two external Lean repositories the README names were not opened.
- Order: the supplier QuantumHarmonicOscillator is still an open pull request adding a new roadmap; it is used in one Example of Layer 2, one of Layer 3 and for the hypothesis of 3.5, and merges first.
