# Review of SpecialFunctionsSpheroidal (pull request #3535 at 58959e8)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the Liouville substitution of 2.3 is stated with the exponent `−1/2` where DLMF 30.2.3 and the roadmap's own Mathieu reduction have `−1/4`, so that target is false as written. Every other formula, convention and Check I recomputed agrees with the README, with `Suggested.lean` and with DLMF Chapter 30. There are two small corrections, one format note and one question for the author, none blocking. One point is left to the human reviewers (the author's own earlier formalisation of the same chapter).

## R01 (P1) — The substitution `w = (1 − z²)^{−1/2} u` of 2.3 does not turn 30.2.1 into the Liouville normal form 30.2.2; the exponent is `−1/4`

An implementer who takes the first bullet of 2.3 (line 320) as the target would try to prove an identity that fails. DLMF 30.2.2–30.2.3 read `z = cos t`, `w = (1 − z²)^{−1/4} g(t)`, that is `w = (sin t)^{−1/2} g`. In the variable `t` the equation 30.2.1 is `w″ + cot t · w′ + (λ + γ² sin² t − μ²/sin² t) w = 0`, and `w = (sin t)^a u` leaves the first-order term `(2a + 1) cot t · u′`, which vanishes only for `a = −1/2`. The README's factor `(1 − z²)^{−1/2} = (sin t)^{−1}` has `a = −1` and leaves `−cot t · u′`. The same section already has the right factor twice: the Mathieu bullet uses `w = (sin θ)^{−1/2} u` (line 325), and its negative control says a first-derivative term remains without that factor.

The smallest change is to write `w = (1 − z²)^{−1/4} u` with `z = cos t` in that bullet. (The factor `(1 − z²)^{−1/2}` does give a normal form in the variable `z` itself, but that is not 30.2.2, whose terms `λ + 1/4` and `(μ² − 1/4)/sin² t` belong to the form in `t`.)

## C01 — The bound quoted in 6.1 for `ψ^{(j)}_N`, `j = 2, 3, 4`, gives convergence only for `|z| > 2`, not for `|z| > 1`

The route of 6.1 (line 827) bounds `ψ^{(j)}_N(γz)` by `(2N)!/(N! (γ|z|)^{N+1})` and says this gives the regions. With `N = n + 2k` that bound grows by the factor `(2N+4)!/(N+2)! · N!/(2N)! ≈ 16N² = 64k²` per step, against the coefficient ratio `γ²/(16k²)`, so consecutive terms are in ratio `4/|z|²`: convergence for `|z| > 2` only. The true size is `(2N − 1)!!/|w|^{N+1} = (2N)!/(2^N N! |w|^{N+1})`, which gives the ratio `1/|z|²` that the Check of the same section uses (`𝗒_{N+2}/𝗒_N ∼ 4N²/w²`). Adding the factor `2^{−N}` to the bound makes the sentence true; the stated result is unaffected.

## C02 — In 1.2 the oblate case of the bounded product solutions names the wrong expression

The prolate argument (lines 226–228) rests on `ξη = z/c` and `ξ² + η² = 1 + r²/c²`. For the oblate case the text says "the same argument with `ξ² − η² ↦ −ξ² − η²`" (line 231), but `ξ² − η²` does not occur in that argument. What the argument needs under `ξ ↦ iξ` is `ξ² + η² ↦ η² − ξ²`, and indeed with the oblate map `x² + y² + z² = c²(ξ² + 1)(1 − η²) + c²ξ²η² = c²(1 + ξ² − η²)`, so `η² − ξ² = 1 − r²/c²` and `iξ · η = iz/c`. Would you state these two invariants instead?

## N01 — Several `*Needs:*` lines omit the sections of this roadmap that the route uses

6.2 uses 6.3 (for `K ≠ 0`) and 4.4; 4.5 uses 4.4, 2.1 and 3.3; 6.6 uses 5.2, 6.2 and 6.5; 7.1 uses 5.2, 3.3 and 4.2; 7.2 uses 4.3 and 5.2. The lines name the outside suppliers only, while 3.1 does list 3.2. Listing the internal sections as 3.1 does would let an implementer read the build order from the target.

## Questions for the author

- The Check of 4.4 (line 710) and the description say that Falloon–Abbott–Wang (5), p. 5479, print the denominator of the `γ²`-term of `B` as `(2ν + 4k + 3)(2ν + 4k + 5)`. The arXiv version (math-ph/0212051v1) prints `(2ν + 4k − 1)(2ν + 4k + 3)` in its (4b), in agreement with DLMF 30.8.3, and numbers its equations differently from the locators used here (its normalization is (5), its spherical Bessel equation (14), its joining factor (19)–(20)). Is the misprint in the journal version only? I could not read the journal version (paywalled), so the equation numbers (5), (6), (7), (18), (41), (43) and the pages 5479–5482, 5490–5491 are unchecked.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 coordinates, `prolateMap_bijOn`, `oblateMap_bijOn` | `prolateMap 2 (1.5, 0.5, 0)`; `oblateMap 2 (1, 0.6, 0)`, `(0, 0.6, 0)`; `ξ = 1`, `η = 0` | `(√3.75, 0, 1.5)`, `r₊ = 2`, `r₋ = 4`; `5.12/8 + 1.44/4 = 1`, `2 − 1 = 1`; `ρ = 1.6 ≤ 2`; image sets match DLMF 30.13.2, 30.14.2 | holds | none |
| 1.2 separation, both Lean theorems | Laplacian 30.13.6 / 30.14.6 applied to `w₁w₂ cos mφ` with `e₁`, `e₂` | prolate residue `γ²(η² − ξ²) + κ²c²(ξ² − η²) = 0`; oblate `−κ²c²(ξ² + η²) + κ²c²(ξ² + η²) = 0`; `m²` terms cancel | holds | none |
| 1.2 bounded product, oblate | `ξ ↦ iξ` | `r² = c²(1 + ξ² − η²)`; invariants `iz/c`, `η² − ξ²` | argument holds, wording off | C02 |
| 2.1 exponents, endpoint values | `(m, γ, λ) = (1, 0, 2)`; `m = 0` | `g′ = (1 − z²)⁻²`, primitive `z/(2(1 − z²)) + ½ artanh z ∼ 1/(4(1 − z))`; indicial `r(r + m)` | holds | none |
| 2.2 factor equation, `factorCoeff`, `factorSeries_spec` | recurrence from the equation; `(2, 0.7, 1.3)`, `(0, 6, 0)`, `(0, 2, 0)` | `(m+k)(m+k+1)` coefficient; `g₂ = 2`, `g₄ = 37.3/12`; `1 − 3z² = −2P₂`; odd series `z`, even `g₂ = −1` | holds | none |
| 2.3 Liouville form | `w = (sin t)^a u` in 30.2.1 | first-order term `(2a + 1) cot t`: `0` at `a = −½`, `−cot t` at README's `a = −1` | false as written | R01 |
| 2.3 Mathieu, spherical Bessel | `μ² = ¼`; `γ → 0` in 30.2.4 | `a = λ + ¼ + γ²/2`, `q = γ²/4`; `ζ²f″ + 2ζf′ + (ζ² − λ)f = 0` | holds | none |
| 2.4 regular solution, `F_j` | `t = z − 1`; `(0, 2, γ²)` | equation in `t` as printed; `h′(1) = (λ − m(m+1))/(2(m+1)) = 1`; Abel factor `(1 − z²)^{m+1}` | holds | none |
| 3.1 spectrum, ordering, Lipschitz | `(m, γ²) = (1, ±4)`, `(2, 4, 10)` by tridiagonal matrix | `−1.26588897, 3.65314956, 9.88149342, 17.94014372, 27.96273891`; `5.11855339, …, 32.06570678`; `13.979073449847`; differences `6.384, 4.570 ≤ 8` | holds | none |
| 3.2 `λ^m_n(0) = n(n+1)` | `B_k` at `γ² = 0`; `m = 1`, `N = 0` | `B_0 = n(n+1)`, `A_k = C_k = 0`; `𝖯¹₀ = 0` | holds | none |
| 3.3 derivative in `(−1, 0)`, bounds | `(0,0,2)`, `(1,3,5)`, `(2,2,−3)`, `(0,1,−6)` | `λ = −1.38868567`; `λ − 12 = −2.64596505`; `λ − 6 = 2.55291373`; `λ − 2 = 2.16894941`; all inside the stated intervals | holds | none |
| 3.4 `ℓ₂`, `ℓ₄`, Lean cast | `(0,0)`, `(1,1)`, `(0,2)`, `(2,4)`; second differences | `−2/3, −2/135`; `−4/5, −4/875`; `−10/21`, `0.0101501`; `−46/77`, `−0.00021399`; perturbation `M₀₂² /(−6) = −2/135`; casts are real | holds | none |
| 3.5 large `n` | `(0, ±3)`, `n = 10, 20, 40` | `0.60438, 0.62709, 0.64079`; `−0.08221, −0.08848, −0.09125` | holds | none |
| 4.1 norm, sign, parity, `angularFactor` | `𝖯¹₁(0) = −1`; `𝖯s⁰₀(0.37, 3)` | sign `(−1)^{(n+m)/2}`, floor in the odd case equals `(n+m−1)/2`; `1.0778364153853` | holds | none |
| 4.2 zeros | Legendre 6.2 at `μ = −m` | `N₀ = n − m`; `g(±1) ≠ 0` from 2.1 | holds | none |
| 4.3 orthogonality, Hilbert basis | normalizing constant `(1, 2)` | `√(5·1!/(2·3!)) = √(5/12)`; Lean constant equals norm⁻¹ of 30.4.1 | holds | none |
| 4.4 expansion, recurrence, ratios | `(1,2,3)`, `(0,2,3)` `k = 99`, `(1,3,4)` | `A₀ = 0`, `A₁ = −18/35`; `−0.75377, −0.74629`; 30.8.5 sum `0.142856 ≈ 1/7`; ratio limit `(γ²/4)/(4k²)`; `x = 1` junk of `ferrersP` equals true value | holds | none |
| 4.5 `A^{−m}_n` at the endpoint | `(2, 4, 0)`; `(0, 0, 3)` | `16·45/720 = 1`; sum `0.7081273946908` = `g(1)` `0.7081273946908` | holds | none |
| 5.1 Fourier transform of Ferrers | `(1, 1, z)`; boundary terms | `−4𝗃₁(z)/z` both sides; `−2𝗃₁(2) = −0.8708`; `(−1)^m i^{−m} = i^m` | holds | none |
| 5.2 integral equation, sign | `c = 3`, `n = 0…5` | `κ/iⁿ = 1.42960509, 1.21940294, 0.65547040, 0.19525867, 0.03851155, 0.00588769`, imaginary parts `< 10⁻¹⁶` | holds | none |
| 6.1 definition, convergence | term ratio with README bound and with true size | `4/|z|²` against `1/|z|²` | result holds, bound loose | C01 |
| 6.2 connection, `connectionK` | leading term at `z → 0`, `n − m` even | both sides `√π γ^m a^{−m}_{−R}/(2^{m+1} Γ(m + 3/2) A)`; `(−1)^m` from 30.6.4: `C i^m = (−i)^m` | holds | none |
| 6.3 Wronskian | Abel factor; `𝒲{𝗃, 𝗒} = w⁻²` | `(z² − 1)𝒲` constant, value `γ · (γz)⁻² · z² = 1/γ` | holds | none |
| 6.4 behaviour at infinity | Hankel form; `γ > 1` | quotient `1 + O(u)`, `G(0) = A ≠ 0`; error `z⁻¹(|ψ³| + |ψ⁴|) = O(z⁻² e^{|Im γz|})` | holds as corrected | none |
| 6.5, 6.6 integral representation, `κ` formula | `m = n = 0`, `γ → 0`; `(1, 1)` leading order; sign bookkeeping | `sin(γz)/(γz)` both sides; `𝗃₁(γz)(1 − z⁻²)^{1/2}`; `(−1)^n i^{−n−m} = i^{n−m}` | holds | none |
| 7.1 sinc equation, derivative in `c` | `c = 3`; `c = 2`, `n = 0, 1, 2` | `μ = 0.97582863, 0.70996324, 0.20513868, 0.01820380`; sinc ratio `0.2051386787`; derivatives `−0.25087420, 0.29234934 i, −0.30615254` both ways | holds | none |
| 7.2 sums | `c = 3`, `n < 10` | `∑μ = 1.9098593171 = 6/π`; `∑|κ|² = 4.0000000000` | holds | none |
| 7.3 double orthogonality, Fourier transform | Plancherel constant; `c = 3` | `(2π/c)|κ|⁻² = 1/μ`; `2/(3 · 0.70996) = 0.93901`; `2π/(cκ) = (−i)ⁿ(2π/(cμ))^{1/2}` | holds | none |

- Downstream use: eigenvalues `λ^m_n(γ²)` simple, ordered, analytic, 4 clauses: spectrum → `spheroidalSpectrum`; index → local `nthLeast` (SpecialFunctionsMathieu Conventions); entire solution → `factorSeries`; derivative → `spheroidalPs`.
- Downstream use: `𝖯s^m_{m+i}` a Hilbert basis of `L²(−1, 1)`, 3 clauses: space → Mathlib `Lp` on the restricted measure; functions → `spheroidalPs`; normalization → 30.4.1 in 4.1.
- Downstream use: time–band limiting, 4 clauses: kernel → Mathlib `Real.sin`; eigenvalue → `concentration` through `integralEigenvalue`; bounds and ordering → 7.1; extension to `ℝ` → `angularFactor` at `m = 0`.
- Source locators checked against the text: DLMF 30.1.1–30.1.2, 30.2.1–30.2.4 and §30.2(iii), 30.3.1–30.3.4, 30.3.6, 30.3.8–30.3.9, 30.4.1–30.4.9, 30.6.1–30.6.4, 30.8.1–30.8.8, 30.11.1–30.11.12, 30.13.1–30.13.14, 30.14.1–30.14.8, 30.15.1–30.15.8, §30.16 example, 10.54.2; Falloon–Abbott–Wang arXiv v1 §§2.1, 2.3, 2.4 and Appendix B for content.
- Library declarations opened at the pin: the three Tau Ceti theorems (`TauCeti/Analysis/Analytic/Inverse.lean`, `TauCeti/Analysis/InnerProductSpace/Spectrum.lean`, `TauCeti/Analysis/InnerProductSpace/HilbertSchmidt/Columns.lean`) and the seven Mathlib declarations pinned by `#check`, all elaborated; no Ferrers, spherical Bessel or spheroidal declaration in either pinned library.
- Cross-roadmap citations resolved on main: SpecialFunctionsLegendre 1.1, 1.3, 1.4, 1.5, 2.1, 2.4, 3.3, 4.1, 4.5, 6.2; SpecialFunctionsBessel 3.1, 3.2, 5.4 (also at its open revision); AsymptoticExpansions 10.2, 10.3; SpecialFunctionsHeun Layer 7 Examples; SamplingAndDiscreteFourierAnalysis 6.1; SpecialFunctionsMathieu Conventions, 1.2; OperatorTheory/UnboundedOperators 4.8; DiracScatteringAndNonlinearFourierTransform 2.7. The nine local copies agree with the suppliers' definitions.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SpecialFunctionsSpheroidal/Suggested.lean` gives 31 `sorry` warnings and nothing else; the elaborated types of all 61 declarations were compared with the README, no binder lost. One-tactic probe (`rfl`, `simp`, `infer_instance`) closes none of the 31 admitted theorems; the two proved statements are marked as sanity checks.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no change outside the roadmap folder.
- Pull request text: counts (31 theorems, 2 sanity checks, 19 owned definitions, 9 local copies), suppliers, imports and the DLMF corrections agree with the head.

Overlap check: read SpecialFunctionsMathieu, SpecialFunctionsLegendre, SpecialFunctionsLame, RegularSturmLiouvilleProblems, SpecialFunctionsBessel (open revision), TurningPointsAndUniformAiryExpansions, ExponentialRieszBasesAndKadec, EllipsoidalFiguresOfEquilibrium; nothing shared.

Source independence: 9 passages compared with 2 sources (DLMF Chapter 30, Falloon–Abbott–Wang arXiv v1), none shared beyond formulas; largest share DLMF, about 70 of 115 locators; contents compared with DLMF Chapter 30: independent (coordinates moved first, §30.4(iii) in Layer 2, §§30.4 and 30.8 merged, Layers 2.4, 3.1 and 5 the roadmap's own). Osipov–Rokhlin–Xiao, Kristensson, Lebedev, Temme and Courant–Hilbert could not be read.

Research link: Layer 7 is the Slepian–Pollak time–band limiting theory in the form of Osipov–Rokhlin–Xiao (2013); Layers 2–6 are the Meixner–Schäfke theory as in DLMF Chapter 30 (Volkmer) and Falloon–Abbott–Wang (2003). Rests on the README's sources and DLMF §§30.11, 30.15.

## Not verifiable

- Osipov–Rokhlin–Xiao (Springer, 2013): paywalled; Theorems 2.3, 2.5, 7.3, 7.6, 7.8, 7.9, 7.11, 7.12, Corollary 7.3, equations (2.7)–(2.16), (3.45)–(3.55), (7.39)–(7.40), (7.74), (7.115)–(7.118) and their pages unchecked. The statements cited to it were checked by computation instead.
- Kristensson (Springer, 2010) (8.18)–(8.19), §§8.6.2–8.6.3: paywalled.
- Lebedev §8.6, Temme §10.2.5, Courant–Hilbert Vol. I Ch. IV §8.3: no legal copy found.
- Falloon–Abbott–Wang, journal version: paywalled; only arXiv v1 read, whose equation numbers and pages differ.
- Printed pages of the NIST Handbook (pp. 266, 699, 700, 703): only the online DLMF 1.2.8 was read.
- The four numerical Checks of 1.2 and the integrals over `ℝ` in the Check of 7.3 were not recomputed.

Automatic checks set aside as false positives: the section comment "Library declarations consumed" at the end of `Suggested.lean` was reported as a header with no declaration under it; it is followed by ten `#check` lines that pin library declarations, which the form rules allow.

## Source issues

- **Error** in DLMF at 30.11.6, §30.11(iii): the source says the error term for `j = 1, 2` is of order `z⁻²` times the exponential of `|Im z|`; it should be the exponential of `|Im(γz)|`, since `ψ_n^{(3,4)}(γz)` have that size; affects a stated result.
- **Gap** in DLMF at 30.8.7–30.8.8, §30.8(i): the source says the two coefficient ratios have the stated limits as `k → ∞` with no condition on `γ²`; it should be for `γ² ≠ 0`, since at `γ² = 0` the coefficients and `A_k` vanish; affects a stated result.
- **Gap** in DLMF at 30.11.4, §30.11(i): the source says the sums `A^{±m}_n(γ²)` are nonzero without argument; it should be supported by a proof or reference (for `A^{−m}_n` the value of the entire factor at `1` gives one); affects the proof.

## For the human reviewers

- Licence: the description says much of DLMF Chapter 30 is formalised in the author's own repository `bjbraams/lean-DLMF` (`DLMF/Spheroidal/`, Apache 2.0) and that no code is copied; `TauCetiRoadmap/SpecialFunctionsSpheroidal/Suggested.lean` was not compared with that repository.
