# Review of TemperedDistributionsHomogeneousAndPrincipalValue (pull request #5880 at d5ba371)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, convention and numerical Check was recomputed (the Riesz constants and residues, the transform of `p.v. 1/x`, the Sokhotski–Plemelj limits, the strip integrals, the comb) and each agrees with the README and with `Suggested.lean`, which elaborates with 25 `sorry` warnings and nothing else. There are two small corrections and two format notes, none blocking. None of the four cited books could be read legally, so the locators and the comparison of wording and arrangement with Grafakos are left to the human reviewers, together with two questions on reuse and on Tau Ceti work after the pin.

## C01 — Two roadmaps on main state parts of Layer 2's subject and the scope section names neither

A reader of *Scope and ownership* and *Beyond this roadmap* concludes that homogeneity of distributions and the half-line powers have no other home. RelativisticQuantumFieldTheory §6.7 (README lines 1979–1984 and 2003–2008) defines homogeneous distributions of complex degree on compactly supported tests, with the same convention `u(φ(λ·)) = λ^{−n−a} u(φ)`, and constructs the meromorphic family `t_+^ν` with `Res_{ν=−1−k} t_+^ν = (−1)^k δ^{(k)}/k!`; yet *Beyond this roadmap* lists "the distributions `x₊^λ` on the line, with their poles at the negative integers" as outside with no owner. NoncompactQuantumSymmetry M4.Riesz (README line 2351) proves the planar Fourier form of `|z|^{−2+2s}` with `c_s = C π^{1−2s} Γ(s)/Γ(1−s)`, which is the *Powers* constant of 2.3 at `n = 2`, `α = 2 − 2s` (`π^{α−1} Γ((2−α)/2)/Γ(α/2)`, the same value). Nothing is owned twice, since the carriers differ (`𝓓′` and a planar quadratic form against `𝓢′(V, ℂ)`), and the conventions agree.

The smallest change: one sentence under **Not owned here** naming RelativisticQuantumFieldTheory §6.7 (homogeneous distributions on compact tests, the family `t_+^ν` and its residues) and NoncompactQuantumSymmetry M4.Riesz (the planar case), and in *Beyond this roadmap* the `x₊^λ` bullet pointing to the former.

## C02 — In 4.2 the locator of the theorem points to the wrong bullet

The Paley–Wiener–Schwartz bullet (line 480) cites Zayed "for `R > 0` in the form of the next bullet", but the next bullet is the consumed bounded case of Phragmén–Lindelöf. The form meant, exponential type at most `2πR` with polynomial growth on `ℝ`, is in the last sentence of the fourth bullet (line 488). Write "in the form stated after the polynomial case below".

## N01 — Two roadmaps are named by the titles of their pull requests

Lines 674–677 of the README write "the roadmap of the pull request *Add WaveEquationsOnLorentzianManifolds roadmap …*" and the same for the matrix-argument Riesz distributions. A reader after the merges finds no such pull request; name the roadmaps (WaveEquationsOnLorentzianManifolds, RieszDistributionsAndFractionalIntegralsOnMatrixCones).

## N02 — Docstrings of `Suggested.lean` carry provenance and process phrases

Ten docstrings end "Copied from `SFIT/…`" and five say "to be moved as it stands" (and the module docstring repeats both). The README's *Prior formalization* section already records the provenance; a docstring would state the mathematics only.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 operations | `τ_y δ_x`; `g = φ = e^{−πx²}`, `a = 2`; pinned `compCLM_delta` | `φ(x+y)`; `∫e^{−5πx²} = 5^{−1/2} = 0.4472136`; pullback carries `|det|⁻¹` | agrees | none |
| 1.2 translation, modulation | `e^{−π(x−0.7)²}` at `ξ = 0.3`; `u = 1` | `e^{−0.42πi}e^{−0.09π} = 0.187441 − 0.730034i`; `𝓕(e^{2πi⟨x,y⟩}) = δ_y` | agrees | none |
| 1.2 dilation (consumed) | `a = −2`, `ξ = 0.3`; Tau Ceti rule `|det e|⁻¹`, inverse adjoint | `e^{−π·0.0225}/2 = 0.4658773` | agrees | none |
| 1.3 convolution, product | `u = δ_y`, `u = 1`, `u = 1_{[0,∞)}` with Gaussians | `g(x−y)`; `𝓕g(0)δ₀`; both sides `0.0216070 − 0.0580590i` | agrees | none |
| 2.1 embedding | `g = 1`, `k = 0, 1`; `log|x|`, `k = 1` | junk `0`; `∫(1+x²)⁻¹ = π`; `4G = 3.6638624` | agrees | none |
| 2.2 homogeneity under `𝓕` | `δ₀`, `1`; `n = 0`; `n = 2`, `z = −0.3+0.7i`, `t = 1.9` | degrees `−n ↔ 0`; `n = 0`: both sides `γ = 0 ∨ u = 0`; `3.66915 + 0.23803i` | agrees | none |
| 2.3 `rieszDistribution`, integrability exponent | `k = ⌈Re z⌉₊ + n`, `n ≥ 0`, `Re z > −n` | `2k > Re z + n` in every case; `n = 0`: all `u_z = 0` (`Γ(0)⁻¹ = 0`, `0^z = 0`) | agrees | none |
| 2.3 `𝓕 u_z = u_{−n−z}` | Gaussians at `(3, −1.2−0.4i, 1/2)`; `u_{−1/2}` on `ℝ`; `Re z ≤ −n`, `≥ 0` by definition | both `9.4321624 + 1.3160166i`; without `π^{(z+n)/2}`: `3.17204+1.22148i` vs `4.77237−0.43220i` | agrees | none |
| 2.3 endpoint, powers | `n = 1, 2, 3`; `(n, α) = (3, 1)`, `(2, 1+0.5i)`, `(3, 1.7)` | `u₀ = 1, π, 2π`; `1/π`; `0.0935055 + 0.9956188i`; `1.4656175` | agrees | none |
| 2.3 residues | `k` general; `n = k = 1`, `φ = e^{−πx²}` | `π^k · 2(−1)^k/k! · π^{k+n/2}(−1)^k(4π²)^{−k}/Γ(k+n/2)`; `−2π = φ″(0)` | agrees | none |
| 3.1 `p.v. 1/x`, three forms | `φ = e^{−π(x−1)²}`; asymmetric cut | `1.2537978936`; `1.2483668501` (`ε = 10⁻²`); `1.2837514992 = pv + φ(0) log 2` | agrees | none |
| 3.1 convolution | Gaussian at `x = 0.5, 1.3` | `1.9151316498`, `0.8807118121`; `Hφ(0.5) = 0.6096053375` | agrees | none |
| 3.2 `𝓕(p.v. 1/x) = −iπ sgn` | `x e^{−πx²}`; `e^{−π(x−1)²}`; oddness fixes `c = iπ` | `−i` both sides; `π·erf(√π) = 3.1033001509`; Heaviside `0.0216070 − 0.1995481i` | agrees | none |
| 3.3 Sokhotski–Plemelj | same `φ` | `πφ(0) = 0.1357605282`; `−2π∫_0^∞φ = −6.2448928045`; `2π∫_{−∞}^0φ = 0.0382925027` | agrees | none |
| 4.1 entire transform | `δ_y`, `∂_jδ₀`, `1_{[−1,1]}`, `u = 1` | `e^{−2πi⟨y,ζ⟩}`; `2πiζ_j`; `sin(2πζ)/(πζ)`; `δ₀` not a function | agrees | none |
| 4.2 Paley–Wiener–Schwartz | `sin(2πRζ)/(πζ)` at `0.3+2i`; `𝓕δ_{R+1}`; `R = 0`, `1+ζ²`; `R < 0` | `0.07870`; ratio `e^{20π} = 1.94·10²⁷`; `δ₀ − (4π²)⁻¹δ₀″`; both sides force `F = 0` | agrees | none |
| 4.2 polynomial Phragmén–Lindelöf | Taylor division `m = ⌈max N 0⌉₊`; `R < 0` | `G` bounded on `ℝ`, `N′ = m+1`; `R < 0` gives `F = 0` by Liouville | agrees | none |
| 4.3 strip | `sech(πx)`, `a = 0.4, 0.49`; `y = 0.3, 0.45, 0.49` | `5.1607636477`, `62.1805502781`; `4y/sin(2πy)`: `1.2617546691`, `5.8249223595`, `31.2149033754` | agrees | none |
| 5.1 smooth representative | `R < 0`; `sin(2πRx)`; `sgn` | empty ball gives `f = 0`; `sup|f′| = 2πR`; transform has support `ℝ` | agrees | none |
| 5.2 comb | `ℤ`; `2ℤ`; basis `(1,0),(1/2,1)`; exponent `−1` | `1.3047346738` both; `1.2909944508` both, `0.5005315` with `L` for `L*`; `1.6939875355`; `23.18031` | agrees | none |
| C01 constants | `n = 2`, `α = 2−2s` | `π^{α−1}Γ((2−α)/2)/Γ(α/2) = π^{1−2s}Γ(s)/Γ(1−s)` | agrees | sentence in scope |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | RieszPotentialTheory §1.2 | yes, on main | yes: `∫|x|^{α−n}φ = A(n,α)⁻¹∫|ξ|^{−α}𝓕φ`, `0 < α < n`, Schwartz `φ`, `n ≥ 1` | `A(3,1) = π⁻¹` matches |
| 4.1 | FourierTransformPositivityInversionAndClassicalPairs §3.3 | yes, at the head of its open pull request | yes: entire extension for integrable compact support; `f = 0` on nontrivial `V` | named as a dependency in the description |
| 4.2 | AutomorphicSpectralTheory §1.6 | yes, on main | yes: Euclidean Paley–Wiener, onto, with `e^{−R‖Re λ‖}(1+‖λ‖)^N` for every `N` | `λ = 2πiζ` gives `2πR|Im ζ|` |
| 5.2 | ThetaSeries §1.1 | yes, on main | yes: `Σf(v+ℓ) = covol⁻¹Σ𝓕f(m)e(⟨v,m⟩)` | same phase as Tau Ceti's lemma |

- Downstream use: `Hφ = π⁻¹(p.v. 1/x ∗ φ)` for Schwartz `φ` (named by HilbertTransformOnTheLine as owned here), 4 clauses: `p.v. 1/x` → 3.1 `principalValueInv`; `∗` → Tau Ceti `TemperedDistribution.schwartzConvolution` (`u(g(x − ·))`); odd-difference value → `schwartzConvolution_principalValueInv_apply`; truncated limit → same.
- Downstream use: `𝓕 u_z = u_{−n−z}` for all complex `z` (README consumers: Riesz potentials of complex order), 4 clauses: `u_z` → 2.3 `rieszDistribution`; integrability → Tau Ceti singular weights and 2.1; strip identity → RieszPotentialTheory §1.2; continuation → `differentiable_rieszDistribution_apply`.
- Downstream use: Paley–Wiener–Schwartz on the line, 4 clauses: support → Mathlib `Distribution.dsupport`; entire extension → 4.1; smooth case → AutomorphicSpectralTheory §1.6; growth form → `norm_le_of_hasExponentialTypeLE_of_polynomial` with Tau Ceti's bounded case.
- Source locators checked against the text: 0 of 40 (Grafakos 30, Serov 6, Zayed 3, Bracewell 1); none of the four books is readable legally.
- Library declarations opened at the pins: 19, among them `TemperedDistribution.compCLM`, `compCLM_delta`, `compCLM_toEquiv`, `fourier_compCLMOfContinuousLinearEquiv` and `_eq_smul` (`TemperedDistribution/ChangeOfVariables.lean`, `LinearEquiv.lean`), `schwartzConvolution`, `integral_smul_schwartzConvolution` (`Regularization.lean`), `norm_le_mul_exp_abs_im_of_forall_pos_norm_le_exp` (`PhragmenLindelof/Basic.lean`), `SchwartzMap.tsum_eq_tsum_dual_fourier` (`Poisson/Lattice.lean`), `exists_iteratedLineDerivOp_eq_and_norm_le_of_isVanishingOn_fourier` (`Bernstein.lean`), `ae_eq_fourierInv_convolution_of_isVanishingOn` (`Convolution.lean`), `dsupport_fourier_subset_singleton_zero_iff_mem_polynomialFunctions` (`Polynomial.lean`), Mathlib `TemperedDistribution.lineDerivOp_fourier_eq`, `ProbabilityTheory.cauchyPDFReal`.
- Duplication by object at the pins: no translation or modulation rule on `𝓢′` (only on `𝓢`, `SchwartzMap.fourier_compSubConstCLM_apply`), no transform of a regularization, no homogeneity predicate, no principal value file, no lattice comb, no half-plane polynomial Phragmén–Lindelöf (the pinned polynomial versions are for vertical strips).
- Cross-roadmap citations resolved: 4 consumed and 7 named for scope (HilbertTransformAndLittlewoodPaleyTheory §2.2, PDE §7.1, DiracScatteringAndNonlinearFourierTransform §§2.6, 2.7, LocallyCompactAbelianGroups §§4.3, 4.5), all present; the dependency check reports 0 problems, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TemperedDistributionsHomogeneousAndPrincipalValue/Suggested.lean` gives 25 `sorry` warnings and no error; the 45 elaborated types were compared with the README (the binders reported as dropped are not needed by the declarations that lack them).
- One-tactic probe: none of the 25 sorried theorems closes with `simp`, `rfl`, `infer_instance` or `simp` with the roadmap's definitions unfolded. The four proved lemmas are declared as such in the module docstring.
- Description against the head: 26 named theorems, 6 prose headlines, 5 consumed bullets, 3 proved helper lemmas, 12 definitions and 5 Tau Ceti imports, as stated.
- Overlap check: read FourierTransformPositivityInversionAndClassicalPairs, HilbertTransformOnTheLine, HermiteExpansionsOfTemperedDistributions, FractionalFourierTransform, DispersiveHarmonicAnalysis; HeisenbergImprimitivity not read beyond its title. Nothing shared: the first hands the comb and Paley–Wiener–Schwartz to this roadmap, the second hands it `p.v. 1/x` and `Hφ = π⁻¹(p.v. 1/x ∗ φ)`; the neighbouring units of RelativisticQuantumFieldTheory §6.7 and NoncompactQuantumSymmetry M4.Riesz are on other carriers (C01).
- Source independence: 0 passages compared with 0 sources, since Grafakos, Serov, Zayed and Bracewell are all unreadable legally; largest share Grafakos, 30 of 40 locators; contents not compared with Grafakos (table of contents not read). By the locators alone the layers do not run along its sections: Layer 4 rests on Theorem 2.3.21, Layer 2 on Exercise 2.3.9 and §2.4, Layer 3 on §5.1, Layer 5 on Exercise 2.3.11 and Theorem 3.2.8.
- Research link: textbook distribution theory (Grafakos 2014, Serov 2017, Zayed 1996): the Riesz family and `p.v. 1/x` are the model kernels of Calderón–Zygmund theory and of Riesz potentials, which the README's *Beyond this roadmap* and *Downstream consumers* name; no single research article is the goal. Rests on the README.

## Not verifiable

- Grafakos, *Classical Fourier Analysis*, 3rd ed.: all 30 locators (Proposition 2.3.22, Theorems 2.3.20, 2.3.21, 2.4.6, 3.2.8, Definition 2.4.5, the exercises of §2.3, (5.1.1)–(5.1.12)); the Springer DOI resolves only to a paywalled page.
- Serov, *Fourier Series, Fourier Transform and Their Applications to Mathematical Physics*: 6 locators (Definitions 18.6, 18.25, 21.5, Lemma 21.6, Examples 18.12, 18.26, 21.8, Exercises 18.6, 18.8); the Springer DOI resolves only to a paywalled page.
- Zayed, *Handbook of Function and Generalized Function Transformations*: Theorems 12.17 and 12.28; no legal copy found.
- Bracewell, *The Fourier Transform and Its Applications*, 2nd ed., p. 214; no legal copy found.
- The description's statement that `Suggested.lean` cannot import the wave-front-set modules beside `import Mathlib` was not tested.

Automatic checks set aside as false positives: a section comment of `Suggested.lean` reported as having no declaration under it heads the block of `#check` lines that pin the library declarations the README names, which the form allows.

## Source issues

- none

## For the human reviewers

- **Not tested.** Grafakos carries 30 of the 40 locators and could not be read: neither the wording nor the arrangement of the layers was compared with it, nor any locator with any of the four books.
- **Licence.** `Suggested.lean` says ten declarations are copied from lean-SFIT (`SFIT/Fourier/Basic/Distribution.lean`, `ExponentialType.lean`), which the README gives as Apache 2.0 and the pull request's author's own repository.
- **Scope.** The description reports that Tau Ceti after the pin has `principalValueInv` defined by the symmetric integral and the Sokhotski–Plemelj limits; at the pin there is no such file. 3.1 and 3.3 then become citations when the pin moves, with another definition.
