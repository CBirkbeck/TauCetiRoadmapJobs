# Review of SegalBargmannSpaceAndCoherentStates (pull request #3282 at 9e20527)

**Verdict:** accepted

**Summary.** Accepted: no finding. All ten theorems, the conventions, every Check and every worked example were recomputed against the new carriers (Tau Ceti's complex Gaussian law and its Hermite generating function) and none is false; every Hall locator was read in the text and supports its use; every supplier section and library name resolves at main, at the open head or at the pin. There is one small correction (a file pointer) and three format notes, two of them carried over from the previous review; none blocks. Three points are left to the human reviewers.

## C01 — The supplier contracts place `TauCeti.hermiteSchwartzMap` in a file that does not exist at the pin

A reader who opens the path given in the Tau Ceti supplier list ("`TauCeti.hermiteSchwartzMap` (`.../Function/Schwartz.lean`)", README line 569) finds no such file. At the pin the declaration is in `TauCeti/Analysis/SpecialFunctions/Hermite/Function/Schwartz/Basic.lean` (there is a directory `Schwartz/` with `Basic.lean`, `Complex.lean`, `Seminorm.lean`, and no `Schwartz.lean`). Write `.../Function/Schwartz/Basic.lean`.

## N01 — Two Mathlib names are still given without their namespace

`MemLp.integrable_mul` (2.2, 3.1, supplier contracts) and `integral_mul_deriv_eq_deriv_mul` (3.4, supplier contracts) are `MeasureTheory.MemLp.integrable_mul` and `MeasureTheory.integral_mul_deriv_eq_deriv_mul` at the pin; without `open MeasureTheory` neither resolves. The other twenty cited names resolve as written.

## N02 — The Layer 1 heading of the Lean file still differs from the README's

`Suggested.lean` line 33 reads "Layer 1: point evaluations and Taylor coefficients"; the README's Layer 1 is "Taylor coefficients and the reproducing kernel".

## N03 — The name of 1.1 refers to a measure the file no longer declares

`memLp_two_fockMeasure_iff` keeps `fockMeasure` in its name, while the statement is now about `TauCeti.Probability.properComplexGaussianScalar` and `fockMeasure` is a declaration of SpecialFunctionsAffineHeisenbergGroups only. A name on the measure actually used (for instance with `properComplexGaussianScalar`) would be findable; the author's choice.

## Verified sound

Previous review (head 3dd5988): it had no finding and no small correction. Its two format notes are not repaired: N01 (the two namespaces; "*Needs:* 1.1, 2.1; Mathlib `MemLp.integrable_mul`" is unchanged) and N02 (the Lean Layer 1 heading); both are repeated above.

Adversarial table. Notation as in the README.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: `γ`, kernel `G_ζ` | Tau Ceti density vs supplier's `fockMeasure`; `TauCeti.coherentState` vs supplier's `bargmannKernel`; Hall Def. 3.3 at `t=1` | `exp(−‖z‖²)/π` = `π⁻¹·exp(−‖ζ‖²)`; `1/√√π = π^{−1/4}`, same exponent `−u²/2+√2ζu−ζ²/2`; `µ₁ = π⁻¹e^{−|z|²}` | agree | none |
| Conventions: `hₙ` normalisation | `∫He_n(√2u)²e^{−u²}du` | `(1/√2)·√(2π)·n! = √π·n!`, so `‖hₙ‖=1`; matches `hermiteFunction_def` | true | none |
| 1.1 `memLp_two_fockMeasure_iff` | `G=0`; `ζⁿ`; `e^{ζ²/4}`; `e^{ζ²/2}` | `0=0`; `n!·1 = Γ(n+1)`; series `(1−1/4)^{−1/2}=2/√3`, integral `π⁻¹·√(2π)·√(2π/3)=2/√3`; density `e^{−2y²}`, both sides infinite | true | none |
| Polarization of 1.1 | `⟨ζᵐ,F⟩`; `⟨ζ³,ζ²⟩` | `m!·a_m(F)`; `0` | true | none |
| 1.2 `fockKernel_spec` | `w=0, G=ζ²+3`; `G=ζ, w=i`; `F=0`; `F=cK_w`; `G=ζ̄`; `G=ζ, |w|=1` | `3`; `i` (kernel `e^{ζw}` gives `−i`); `0=0` with `c=0`; `|c|e^{|w|²} = e^{|w|²/2}·|c|e^{|w|²/2}`; `0 ≠ w̄`; `1 < e^{1/2}` | true; junk branch of `fockKernel` excluded by `‖K_w‖=e^{|w|²/2}≠0` | none |
| 2.1 `memLp_mul_iff_memLp_deriv` | `G=1`; `G=ζⁿ`; `G=ζ̄` | `1=0+1`; `(n+1)! = n·n!+n!`; `m·m! ≤ (m+1)! ≤ 2m·m!`; `∫|ζ|⁴dγ=2 ≠ 0+1` | true | none |
| 2.2 adjointness | `G=1,H=ζ`; `G=ζ,H=ζ²`; weight `2π⁻¹e^{−2|ζ|²}` | `1=1`; `2=2`; `½≠1`; both series `Σ(n+1)!·conj(aₙ(G))·aₙ₊₁(H)` | true | none |
| 2.3 `deriv_eq_of_forall_integral_conj_pow_mul` | `H=ζ²,K=2ζ`; `H=0,K=ζ̄²` | `n=1`: `2!·1 = 1!·2`, else `0=0`; antiholomorphic `K` meets hypothesis, `K≠0=H′` | true; orientation `deriv H = K` | none |
| Layer 2 Examples | `a=d/dζ, b=ζ` on `ℂ[ζ]`; `G′=αG`; `(ζ−λ)G=0` | conjugate of 2.2 gives `⟨aP,Q⟩=⟨P,bQ⟩`; `ab−ba=1`; `G=G(0)e^{αζ}=G(0)K_ᾱ`; `G=0` | consistent with 1.1, 1.2 | none |
| 3.1 `bargmannTransform_spec` | `ζ=x+iy`; `f=h₀,h₁,h₂`; kernel sign `+ζ²/2` | `∫|G_ζ|²du = e^{2x²−(x²−y²)} = e^{|ζ|²}`; `conj G_ζ̄(u)=G_ζ(u)`; `1, ζ, ζ²/√2`; wrong sign: `e^{ζ²}`, density `e^{x²−3y²}` | true | none |
| 3.2 `hasSum_coherentState` | `α=0`; general `α,β`; generating function | `ψ₀=h₀`; `Σhₙ(u)αⁿ/√n! = π^{−1/4}e^{−u²/2}e^{√2uα−α²/2}=G_α(u)`; `‖ψ_α‖²=e^{−|α|²}e^{|α|²}=1`; `2Re(exponent)=−|α−β|²`; `(u+d/du)ψ_α=√2αψ_α` | true; Lean scalar matches | none |
| 3.3 `inner_eq_integral_coherentState` | `f=g=h₀`; `f=h₀+h₁, g=h₁+ih₂` | `π⁻¹∫e^{−|α|²}dα=1` (`(2π)⁻¹` gives `½`); integrand `e^{−|α|²}(1+α)(ᾱ+iᾱ²/√2)`, only `|α|²` survives, integral `π`, `⟨f,g⟩=1` | true | none |
| 3.4 `bargmannTransform_ladder` | Schwartz `ψ`; `ψ=h₀` | `∂_uK=(√2ζ−u)K`, `∂_ζK=(√2u−ζ)K`; `(1/√2)∫(2u−√2ζ)Kψ=∫(√2u−ζ)Kψ`; `(1/√2)∫√2ζKψ=ζBψ`; `a†h₀=h₁`, `Bh₁=ζ` | true | none |
| 3.5 `bargmannTransform_evolution` | `f=hₙ`; `t=2π, π, π/2`; general `α` | both sides `e^{−it(n+½)}ζⁿ/√n!`; `−1`; `−i(−1)ⁿ` with `G_ζ(−u)=G_{−ζ}(u)`; `e^{−3iπ/4}ζ` vs wrong `e^{iπ/4}ζ`; `|e^{−it}α|=|α|`; Lean cast `↑(t·(↑n+1/2))` | true | none |
| Layer 3 Examples | `Bψ_α`; rotation; Husimi | `e^{|ζ|²/2}e^{−|ζ|²/2−|α|²/2+ζα}=e^{−|α|²/2}K_ᾱ(ζ)`; `e^{it(n−½)}e^{−it(n+½)}=e^{−it}`; `∫π⁻¹|⟨ψ_α,f⟩|²dα=‖f‖²` | true | none |
| C01: file of `hermiteSchwartzMap` | pinned Tau Ceti tree | declared in `.../Hermite/Function/Schwartz/Basic.lean`; no `Schwartz.lean` | pointer wrong | C01 |

Supplier citations.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.3, Layer 3 Examples | SpecialFunctionsAffineHeisenbergGroups 3.4 (`bargmann_spec`, `fockSpace_spec`) | yes, on main | yes: isometry into `L²(fockMeasure)`, a.e. kernel formula for every `f`, `B hₙ = fockMonomial n`; density and kernel equal Tau Ceti's | — |
| Scope | SpecialFunctionsAffineHeisenbergGroups Examples to 3.4, 4.1 | yes | yes: `U(g)h₀`, rotation `R(α)F(ζ)=F(e^{iα}ζ)` | not used in a route |
| Conventions, 3.5, Layer 2 and 3 Examples | QuantumHarmonicOscillator Conventions, 1.1, 1.2, 4.2 | yes, at its open head (a new roadmap) | yes: `U hₙ=e^{−it(n+½)}hₙ` exists and is unique; ladder hypotheses `⟨ax,y⟩=⟨x,by⟩`, `ab−ba=1`; `heisenberg_rotation` | its scope names this roadmap without consuming it |
| Scope | ThetaKernelsForUnitaryDualPairs §3.45 (ii), (iv) | yes, on main | yes: `det_J^{−1/2}·G∘k⁻¹`; `⟨F,z^κ⟩=κ!π^{−|κ|}conj(f_κ)` | boundary only |
| Scope | WeilRepresentationsOnBanachSpacesOfData §10.3 | yes, on main | yes: `ℬ_ι`, `ℬ¹_ι`, map `𝔟`, density, orthonormal monomials; no Taylor criterion or sharp bound | boundary only |
| Scope | QuantumFoundations §4.2, §9.2; MetaplecticAutomorphicForms §1.2 | yes, on main | yes | boundary only |

Downstream use: reproducing formula `G(w)=⟨K_w,G⟩` with the sharp bound, 5 clauses: entire `G` → Mathlib `Differentiable ℂ`; `L²(γ)` → Tau Ceti `properComplexGaussianScalar`, Mathlib `Lp`; `K_w` → 1.2 `fockKernel`; inner product → Mathlib `L2`; equality case → 1.2 with `norm_inner_eq_norm_iff`. Stated in Lean (`fockKernel_spec`).
Downstream use: resolution of the identity, 4 clauses: `f,g∈L²(ℝ)` → Mathlib `Lp`; `ψ_α` → 3.1 `coherentState` on `TauCeti.memLp_two_coherentState`; integrability over `ℂ` → 3.3 via 3.1 and SpecialFunctionsAffineHeisenbergGroups 3.4; constant `π⁻¹` → Check of 3.3. Stated in Lean.
Downstream use: `B` intertwines the ladder operators, 3 clauses: complex Schwartz `ψ` → Mathlib `SchwartzMap`; `B` at every point → 3.1 `bargmannTransform`; `d/dζ`, `ζ` → Mathlib `deriv`. Stated in Lean; elaboration needed no hypothesis the README lacks.

- Source locators checked against the text: 14 of 14, all Hall2000 (lines 146–170, 471–475, 482–504, 535–541, 1085–1097, 1104, 1169–1187, 1198–1215, 1438, 1477–1482, 1487–1490, 2840–2896, 2929, 3038).
- Library declarations opened at the pin: 20 Mathlib names elaborated with `#check` (two need `MeasureTheory.`, N01) and `RKHS`; 18 Tau Ceti declarations read in the source (generating function, Hermite `Lp` and Hilbert basis, ladder operators, complex Gaussian density and moments, Fock model `denseRange_polyVector`, `innerSL_polyVector_monomial`, `innerSL_polyVector_X_mul`, `ReproducingModel.innerSL_heisenbergRep_vacuum`).
- Pinned Tau Ceti searched by object for a Bargmann transform, a Hilbert space of entire functions and normalised coherent states in `L²(ℝ)`: none beyond the generating function and the Gaussian reproducing integrals the README names.
- Cross-roadmap citations resolved: 7 roadmaps, table above.
- Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/SegalBargmannSpaceAndCoherentStates/Suggested.lean`: ten `sorry` warnings and nothing else; the 13 elaborated types were compared with the README statements, no binder lost, same generality.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) on a copy: none of the ten theorems closes. All headline results of the Summary are stated; none absent or stood in for.
- The automatic checks all passed; the title and description were read against the head (new roadmap, 10 theorems, 3 definitions, three Tau Ceti modules, one open supplier) and agree with it.

Overlap check: read QuantumHarmonicOscillator, HermiteExpansionsOfTemperedDistributions, FractionalFourierTransform, SpecialFunctionsAffineHeisenbergGroups, OrthogonalL2Bases, WeilRepresentationsOnBanachSpacesOfData (and ThetaKernelsForUnitaryDualPairs §3.45); the Fock measure, Bargmann kernel and Bargmann isometry are owned by SpecialFunctionsAffineHeisenbergGroups 3.4 and realised by Tau Ceti declarations (cited, no longer copied); the several-variable Hilbert space of entire functions by WeilRepresentationsOnBanachSpacesOfData §10.3 (cited as boundary); the Heisenberg rotation by QuantumHarmonicOscillator 4.2 (cited); the other two state nothing on these objects; the Taylor criterion, the kernel bound, the ladder domains, the pointwise transform and the coherent states in `L²(ℝ)` have no other owner.

Source independence: 14 locators and 7 further passages (statements of 1.2, 2.2 and 3.3, the route of 3.1, the introduction of Layer 2, the note to 3.5, the docstring of `bargmannTransform_spec`) compared with 1 source, none shared; largest share Hall2000, 14 of 14 locators; contents compared with Hall2000: independent (three layers against ten sections; 1.1, 2.1, 2.3, 3.2 and 3.5 have no counterpart there, Hall §§4, 5, 7–9 are not used, and the order Layer 1 before Layer 2 is forced by the *Needs:* lines of 2.1–2.3 on 1.1).

Research link: The targets are the one-variable theory of Bargmann (1961) and Klauder's resolution of the identity (1960) as presented in Hall (2000) §§2–3, 6, 10.2, which uses them for quantization, Toeplitz operators and phase-space densities; rests on the README's references and Hall2000.

## Not verifiable

- Bargmann (1961) and Klauder (1960): cited through Hall only, by the README's own statement; not read, and no locator into either is used.
- The two external Lean developments under "Related formal work" (the phase-retrieval repository and physlib) were not opened; the README's description of them was not checked.
- The description's statement that Tau Ceti main, after the pinned commit, has a Bargmann map on its Fock model: the pin has none, and main was not read.

## Source issues

- **Misprint** in Hall2000 at Theorem 6.2, Point 1, p. 23: the source says the transform is a holomorphic function of `z` in real `d`-space; it should be complex `d`-space; affects nothing.
- **Misprint** in Hall2000 at the proof of Theorem 6.2, p. 23: the source says the kernel's exponent is minus the whole bracket `z² + 2√2xz − x²`; it should be `−z² + 2√2xz − x²`, as in (6.1); affects nothing.
- **Misprint** in Hall2000 at §10.2, (10.9), p. 56: the source says the left side is the coherent state evaluated at `z`; it should be evaluated at the real variable `x`; affects nothing.
- **Misprint** in Hall2000 at §3.2, Step 2, p. 9: the source says the boundary term of the `n = 0` integral has exponent `−A²/2`; it should be `−A²/t`; affects nothing.

## For the human reviewers

- Sources: the one source read is Hall's lecture notes (Contemp. Math. 260; arXiv:quant-ph/9912054v2). Bargmann (1961) and Klauder (1960) are cited through it. Targets 2.1, 2.3, 3.2 and 3.5 carry "proved here" and no locator.
- Library drift: the description says Tau Ceti main, after the pin, has `TauCeti.Fock.bargmann`; the roadmap's `bargmannTransform` (`TauCetiRoadmap/SegalBargmannSpaceAndCoherentStates/Suggested.lean` line 106) is a separate definition. Their relation at the next pin was not checked.
- Licence: the two external Lean repositories the README names (phase retrieval, physlib) were not opened; no declaration here was compared with them.
- Order: the supplier QuantumHarmonicOscillator is still an open pull request adding a new roadmap; it is used in Examples of Layers 2 and 3 and for the hypothesis of 3.5, and merges first.
