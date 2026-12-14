# Review of TemperedDistributionsHomogeneousAndPrincipalValue (pull request #5880 at 9018b18)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 79 lines changed since `d5ba371`; the four remarks of the previous review (two small corrections, two format notes) are all repaired, and each new citation was resolved against the cited roadmap and states what the text says of it. No statement changed; `Suggested.lean` elaborates with 25 `sorry` warnings and nothing else. One small correction on the description, not blocking. The questions left to the human reviewers are those of the previous review: none of the four cited books could be read legally.

## C01 — The description places HilbertTransformOnTheLine in "Downstream consumers and Scope" only, but 3.1 now cites its §1.1

A reader of the description's *Open PRs* list takes the two named sections as the only places where the open roadmap HilbertTransformOnTheLine appears. The convolution bullet of 3.1 (README line 336) now also reads "the odd-difference form of HilbertTransformOnTheLine §1.1". The citation is a comparison, not a use: the bullet itself proves the odd-difference value and the truncated limit, and §1.1 of that roadmap, at its open head, states the same integral `π⁻¹ ∫_0^∞ (f(x − t) − f(x + t))/t dt` for Schwartz functions and hands the identity to this roadmap.

The smallest change: in the description, "Named in 3.1 (§1.1, for comparison), Downstream consumers and Scope, not consumed: #5883 HilbertTransformOnTheLine …".

## Previous findings

The previous review had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: **Not owned here** now names RelativisticQuantumFieldTheory §6.7 and NoncompactQuantumSymmetry M4.Riesz with their carriers; the `x₊^λ` bullet of *Beyond this roadmap* points to §6.7 for compact tests.
- C02 — repaired: the theorem bullet of 4.2 now reads "for `R > 0` in the form stated at the end of the polynomial case below", which is where Zayed's form stands.
- N01 — repaired: the two roadmaps are named WaveEquationsOnLorentzianManifolds and RieszDistributionsAndFractionalIntegralsOnMatrixCones; both are open roadmaps under those names.
- N02 — repaired: no docstring of `Suggested.lean` says "Copied from" or "to be moved"; the provenance stays in the README's *Prior formalization*.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 3.1 convolution, against HilbertTransformOnTheLine §1.1 | `φ = e^{−π(x−1)²}`, `x = 0.5` | `∫_0^∞(φ(x−t)−φ(x+t))/t dt = −1.9151316498`; times `π⁻¹`: `−0.6096053375`, that roadmap's odd-difference value | agrees | none |
| Scope: planar constant, NoncompactQuantumSymmetry M4.Riesz | `n = 2`, `s = 0.3`, `α = 2 − 2s = 1.4` | *Powers* of 2.3: `π^{α−1}Γ((2−α)/2)/Γ(α/2) = 3.6430553179`; `π^{1−2s}Γ(s)/Γ(1−s) = 3.6430553179`; exponent `|ξ|^{α−2} = |ξ|^{−2s}` | agrees | none |
| Scope: convention of RelativisticQuantumFieldTheory §6.7 against 2.2 | `u(a·)(φ) = a^{−n}u(φ(a⁻¹·))`, `λ = a⁻¹` | 2.2: `u(φ(λ·)) = λ^{−n−γ}u(φ)`; §6.7: `λ^{−n−a}u(φ)` | same convention | none |
| Scope: residues of `t₊^ν` against the residues of 2.3 | `n = 1`, `z = −1 − 2k`, `k = 0, 1, 2`; `|x|^z = x₊^z + x₋^z` | 2.3: `2√π/(4^k k! Γ(k+½)) = 2, 1, 0.0833333`; from §6.7: `2/(2k)! = 2, 1, 0.0833333` | agrees | none |
| 4.2 theorem, locator sentence | the bullet pointed to | last sentence of the polynomial-case bullet: exponential type at most `2πR` with polynomial growth on `ℝ` | pointer correct | none |

The rows for the untouched statements stand as in the previous review, of `d5ba371`; the diff changes no statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | AutomorphicSpectralTheory §1.6 | yes, on main (earlier in the merge order) | yes: the target `euclidean_paley_wiener` there maps smooth functions supported in the closed radius-`R` ball onto the entire functions with `sup e^{−R‖Re λ‖}(1+‖λ‖)^N|ĥ(λ)| < ∞` for every `N`; with `λ = 2πiζ`, `|Re λ| = 2π|Im ζ|`, so both halves give what the sufficiency route of 4.2 uses (radius `ε` for `𝓕 ρ`, radius `R + ε` for `F 𝓕 ρ`) | untouched by the diff; the contract line under `From AutomorphicSpectralTheory` agrees with it |
| 3.1 | HilbertTransformOnTheLine §1.1 | yes, at the head of its open pull request | yes: principal value of a Schwartz function equals the odd-difference integral; identity left to this roadmap | comparison only (C01) |
| Downstream consumers | HilbertTransformOnTheLine, ConjugateFunctionAndFiniteHilbertTransform, RadonTransform | yes, open heads | yes: the first two leave the identity of 3.1 here, the third the Riesz family of 2.3; none lists this roadmap as a supplier | "no route uses them" confirmed in each scope section |
| Scope | RelativisticQuantumFieldTheory §6.7 | yes, on main | yes: degree-`a` homogeneity on compact tests, `t_+^ν`, `Res_{ν=−1−k} = (−1)^kδ^{(k)}/k!` | scope only |
| Scope | NoncompactQuantumSymmetry M4.Riesz | yes, on main | yes: quadratic form with `c_s = C π^{1−2s}Γ(s)/Γ(1−s)` for the kernel `C|z−w|^{−2+2s}` | scope only |
| Scope | HilbertTransformOnTheLine Layers 1 and 3 | yes, open head | yes: Layer 1 the principal value, Layer 3 the `Lᵖ` theory | scope only |
| Scope | WaveEquationsOnLorentzianManifolds, RieszDistributionsAndFractionalIntegralsOnMatrixCones | yes, open roadmaps | named as different objects, nothing used | scope only |

- Source locators checked against the text: 0; the diff changes no locator (Grafakos (5.1.3), (5.1.4) and Zayed, Theorem 12.28 are kept as they were), and none of the four books is readable legally.
- Library declarations opened at the pins: none new; the diff touches docstrings only in `Suggested.lean`, no signature and no proof.
- Cross-roadmap citations resolved this round: 10 (table above), all present. Dependency check output: `depcheck: 28 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier, which is no defect.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TemperedDistributionsHomogeneousAndPrincipalValue/Suggested.lean` gives 25 `sorry` warnings and no error or other warning. No `set_option`, no `lemma`, no sorry'd data.
- Changes outside the folder against the pull request's base: none (the files listed as changed since `d5ba371` come from the merge of main).
- Description against the head: suppliers, the five open roadmaps named, the counts of theorems, lemmas and definitions and the five Tau Ceti imports agree with the head, apart from C01.
- Overlap check: read the scope sections of HilbertTransformOnTheLine, ConjugateFunctionAndFiniteHilbertTransform and RadonTransform at their open heads this round; FourierTransformPositivityInversionAndClassicalPairs, HermiteExpansionsOfTemperedDistributions, DispersiveHarmonicAnalysis as in the previous review; HeisenbergImprimitivity not read beyond its title. Nothing shared: `p.v. 1/x` and `H φ = π⁻¹(p.v. 1/x ∗ φ)` are owned here (the two Hilbert-transform roadmaps say so), the Riesz family is owned here (RadonTransform says so), the comb and Paley–Wiener–Schwartz are handed here by FourierTransformPositivityInversionAndClassicalPairs.
- Source independence: changed passages only; 0 passages compared with 0 sources, since the changed passages add no wording taken from a source and Grafakos, Serov, Zayed and Bracewell are unreadable legally; largest share Grafakos, 30 of 40 locators; contents not compared with Grafakos (table of contents not read); the diff adds, removes and reorders no layer.
- Research link: textbook distribution theory (Grafakos 2014, Serov 2017, Zayed 1996): the Riesz family and `p.v. 1/x` are the model kernels of Calderón–Zygmund theory and of Riesz potentials, which the README's *Beyond this roadmap* and *Downstream consumers* name; no single research article is the goal. Rests on the README.

## Not verifiable

- Grafakos, *Classical Fourier Analysis*, 3rd ed.: all 30 locators; the Springer DOI resolves only to a paywalled page.
- Serov, *Fourier Series, Fourier Transform and Their Applications to Mathematical Physics*: 6 locators; the Springer DOI resolves only to a paywalled page.
- Zayed, *Handbook of Function and Generalized Function Transformations*: Theorems 12.17 and 12.28; no legal copy found.
- Bracewell, *The Fourier Transform and Its Applications*, 2nd ed., p. 214; no legal copy found.

Automatic checks set aside as false positives: a section comment of `Suggested.lean` reported as having no declaration under it heads the block of `#check` lines that pin the library declarations the README names, which the form allows.

## Source issues

- none

## For the human reviewers

- **Not tested.** Grafakos carries 30 of the 40 locators and could not be read: neither the wording nor the arrangement of the layers was compared with it, nor any locator with any of the four books.
- **Licence.** The README's *Prior formalization* says the definitions of 1.1, 2.2 and of exponential type are in lean-SFIT (Apache 2.0, the pull request author's own repository); the docstrings of `Suggested.lean` no longer say so.
- **Scope.** The description reports that Tau Ceti after the pin has `principalValueInv` defined by the symmetric integral and the Sokhotski–Plemelj limits; at the pin there is no such file. 3.1 and 3.3 then become citations when the pin moves, with another definition.
