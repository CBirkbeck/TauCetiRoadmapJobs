# Review of FourierTransformPositivityInversionAndClassicalPairs (pull request #5743 at 2788164)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the antiderivative in the route of 2.4) is repaired, and so are its four small corrections and three format notes; the repairs introduce no false statement. The new route of 3.3 for Banach-valued functions was checked by elaborating its vector step, and every roadmap section the changed passages cite exists and says what is attributed to it. One small correction and one format note remain, neither blocking. The source locators are still unverified, since none of the four cited books can be read legally; that and the questions of the previous review are left to the human reviewers.

## C01 — Scope says the one-dimensional cases are "cited there", but 2.2 and 3.3 do not cite them

*Scope and ownership* now says of Tau Ceti's transform of the upper half-plane Poisson kernel that it is "the case `n = 1` of `fourier_poissonKernel`, which is cited there, not reproved" (line 579), and the same of the entire extension on `ℝ` for 3.3 (line 596). A reader who follows "there" to 2.2 or 3.3 finds neither module: the statements, routes and *Needs:* lines of both sections name neither `TauCeti/Analysis/Complex/UpperHalfPlane/Poisson/Fourier.lean` nor `TauCeti/Analysis/Fourier/PaleyWiener.lean`, which appear only in Scope and in "From Tau Ceti". The routes of 2.2 and 3.3 also prove every dimension at once and never use the case `n = 1`.

Either add one clause to the bullets of 2.2 and 3.3 naming the module that already has the case `n = 1`, or reword the two Scope sentences to say what is true at this head, for instance "which Tau Ceti already has; the route of 2.2 covers every `n` and does not use it".

## N01 — Line 29 of `Suggested.lean` (the module docstring, at "applied to `integrable_fourier_of_nonneg`); the ball") is 138 characters long; break it at 100.

## Previous findings

- R01 — repaired: the route of 2.4 now reads `∫ g_a = (1/π) arctan(tan(πa/2) tanh(πx/2))|_{−∞}^{∞}`, which evaluates to `a`.
- C01 — repaired: 1.2 says "Once the first bullet gives integrability of `𝓕 f`, this is Mathlib's inversion theorem `MeasureTheory.Integrable.fourierInv_fourier_eq`"; *Needs:*, contracts and the Lean docstring follow.
- C02 — repaired: 3.3 now gets `𝓕 f = 0` from `ℓ(𝓕 f ξ) = 0` by `SeparatingDual.eq_zero_of_forall_dual_eq_zero` and applies Tau Ceti's `E`-valued uniqueness theorem; no separability is used.
- C03 — repaired: Conventions say "The dual lattice `L*` is Tau Ceti's (`TauCeti/Algebra/Module/ZLattice/Dual.lean`), Mathlib's dual submodule of `L` for the inner product"; the module is listed under "From Tau Ceti".
- C04 — repaired, with the pointer of C01 above: Scope names both modules and both one-dimensional statements, and says what remains new (dimension `n`, the semigroup law, the compact-support theorem).
- N01 — repaired: Scope reads "ScalarDiffractionAndFourierOptics §4.3 computes the transform of the indicator of a disc in `ℝ²`"; the companion roadmaps are now named with their sections.
- N02 — repaired: the docstrings no longer carry "Copied from", "Proved." or "to be moved"; the module docstring says the two identities "carry their proofs".
- N03 — repaired: every Stein–Shakarchi locator now gives its chapter (Chapter 5, and Chapter 6 for Exercise 6).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.4 route, `∫ g_a` by primitive | `a = 0.3, −0.5, 0.9` | `(1/π)(2 arctan tan(πa/2))` = `0.3, −0.5, 0.9`; the earlier `(2/π)` form gave `0.6, −1.0, 1.8` | agrees with the theorem | none |
| 1.2 inversion at continuity points | Mathlib lemma's elaborated type | needs `Integrable f`, `Integrable (𝓕 f)`, `ContinuousAt f v`, `CompleteSpace E`; all supplied by the first bullet with `E = ℂ` | follows from the cited lemma | none |
| 3.3 vector-valued step | scratch theorem: `Integrable f`, `𝓕(ℓ ∘ f) = 0` for all `ℓ` ⇒ `𝓕 f = 0`, `E` any complete space; `E = 0` | elaborates with the two named lemmas, no separability instance; `E = 0`: `f = 0` | route sound | none |
| 3.3 scalar step applied to `ℓ ∘ f` | supports | `supp(ℓ ∘ f) ⊆ supp f`, `supp 𝓕(ℓ ∘ f) = supp(ℓ ∘ 𝓕 f) ⊆ supp 𝓕 f`: both compact | hypotheses of scalar case hold | none |
| Conventions, dual lattice | definition at the pin; `L = cℤ` | `ZLattice.dual L = BilinForm.dualSubmodule (innerₗ E) L`; `(cℤ)* = c⁻¹ℤ`, `ℤ* = ℤ` | as described | none |
| Scope, case `n = 1` of 2.2 | Tau Ceti statement, `y > 0` | `𝓕(P_{iy})(ξ) = e^{−2πy|ξ|}` as a function on `ℝ`; equals `fourier_poissonKernel` at `n = 1`, `t = y` | as described | C01 (pointer) |
| Scope, entire extension on `ℝ` | Tau Ceti definition and two theorems | `F(z) = ∫_{−t}^{t} φ(s) e^{isz} ds` entire for every `φ`; `F(x) = 𝓕(φ 1_{(−t,t]})(−x/2π)` for `t ≥ 0` | as described | C01 (pointer) |

The rows for the statements the change does not touch stand as in the previous review, of `73f68e2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | LocallyCompactAbelianGroups §4.5 | yes | yes | lattice form over the annihilator `H^⊥`; the Euclidean dual lattice is its image |
| 2.2 | SpecialFunctionsBessel §§1.3, 2.3, 5.1 | yes (main) | yes | §5.1 owns DLMF 10.32.1–10.32.11; 10.32.10 at `ν = −1/2`, `z = 2·abs(t)` with `K_{1/2}` of 10.39.2 gives `√π e^{−z}` |
| 2.4 | SpecialFunctionsGamma §2.1 | yes (main) | yes | DLMF 5.12.7 for `Re a` above the absolute value of `Re b`; here `Re c = Re ν/2 > 0 = Re b`, and `(2/π)·4^{c−1} = 2^{ν−1}/π` |
| 2.4 | AnalyticNumberTheoryPartIII §8.1 | yes (main) | yes | rectangle with finitely many poles in its interior; `i(1 ± a)` lie in `[−X, X] × [0, 2]` for `−1 < a < 1` |
| Downstream consumers | TemperedDistributionsHomogeneousAndPrincipalValue §4.1 | yes (open) | yes | its *Needs:* cites §3.3 for the entire extension and the compact-support theorem |
| Downstream consumers | FourierCosineSineAndHankelTransforms §§1.1, 1.2, 1.5, 4.3 | yes (open) | yes | cites §1.1, §1.3, §2.2, §§2.1–2.2 respectively |
| Downstream consumers | RadonTransform §2.2 | yes (open) | yes | cites §3.3 for the entire extension of `𝓕(ℓ ∘ f)` |
| Scope and ownership | ScalarDiffractionAndFourierOptics §4.3 | yes (open) | yes | the Airy pattern: disc indicator through the radial transform |
| Beyond this roadmap | TemperedDistributionsHomogeneousAndPrincipalValue §§4.2, 5.2 | yes (open) | yes | Paley–Wiener–Schwartz on the line; the Dirac comb |

- Source locators checked against the text: 0 of the 6 changed (the Stein–Shakarchi chapter numbers); no legal copy.
- Library declarations opened at the pin: `MeasureTheory.Integrable.fourierInv_fourier_eq`, `ContinuousLinearMap.integral_comp_comm` (`Mathlib/MeasureTheory/Integral/Bochner/ContinuousLinearMap.lean`), `SeparatingDual.eq_zero_of_forall_dual_eq_zero` (`Mathlib/Analysis/LocallyConvex/SeparatingDual.lean`); Tau Ceti `ZLattice.dual`, `MeasureTheory.Integrable.ae_eq_zero_of_fourier_eq_zero` (stated for `E`-valued `f`), `TauCeti.fourier_upperHalfPlanePoissonKernel_mul_I`, `TauCeti.differentiable_paleyWienerFunction`, `TauCeti.paleyWienerFunction_ofReal_eq_fourier`.
- Cross-roadmap citations resolved: 6 sections of 4 roadmaps on main, 9 sections of 4 open roadmaps at their heads (table).
- Elaboration: `Suggested.lean` gives 17 `sorry` warnings and no other warning or error; the three new `#check` lines resolve. No statement changed, so the elaborated types stand as compared in the previous review.
- Dependency check output: `depcheck: 28 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Nothing changed outside the roadmap folder.
- Pull request text against this head: 17 `sorry` theorems, 5 prose headlines, 10 bullets marked consumed, the ten Tau Ceti modules, the pins (Lean 4.37.0-rc1, Mathlib `9a422c5`, Tau Ceti `f98bd9c`) and the three consuming roadmaps all agree; `TauCeti/Analysis/Bochner/Fourier/Criterion.lean` is indeed absent at the pin.
- Overlaps: no other open pull request changes this roadmap and none drops an id it cites.

Overlap check: read TemperedDistributionsHomogeneousAndPrincipalValue, FourierCosineSineAndHankelTransforms, RadonTransform, ScalarDiffractionAndFourierOptics (open) at the sections cited, and, as in the previous review, HilbertTransformOnTheLine, MellinTransformOnWeightedSpaces (open), SamplingAndDiscreteFourierAnalysis, HardyAndRellichInequalitiesInSeveralVariables, DiracScatteringAndNonlinearFourierTransform (main); nothing shared. The first three consume §§1.1, 1.3, 2.1, 2.2, 3.3 and record those results as consumed; Paley–Wiener–Schwartz on the line and the Dirac comb are owned by TemperedDistributionsHomogeneousAndPrincipalValue §§4.2, 5.2 and only named here.

Source independence: changed passages only; 0 passages compared with 0 sources (none of the four cited books is legally readable); largest share Grafakos, 15 of 27 locators; contents not compared with Grafakos (no layer added, removed or reordered).

Research link: 2.2 supplies the Poisson-kernel transform used in the Fefferman–Stein maximal-function equivalences of RealVariableHarmonicAnalysis §3.1, and 1.2 the integrability step in Wendland's characterisation of integrable positive definite functions in ScatteredDataKernelInterpolation §1.2; rests on the README's Downstream consumers and those two roadmaps on main.

## Not verifiable

- Stein–Shakarchi, *Fourier Analysis: An Introduction*: the chapter numbers added to six locators (Chapter 5 for Lemma 2.4, Exercise 2, Exercise 21, Problem 3(c), Theorem 4.1) could not be read against the text; no legal copy.
- Grafakos, Serov and Oberhettinger (Springer, paywalled): as in the previous review; their locators did not change.

## Source issues

- none

## For the human reviewers

- Not tested: Grafakos has the largest share of the locators (15 of 27); neither its text nor its table of contents could be read, so wording and arrangement were not compared with it or with the other three books.
- Scope: about half of the Grafakos and Stein–Shakarchi locators are exercises or problems (for example Grafakos Exercises 2.2.6, 2.2.7, 2.2.11, 2.2.13, 2.4.4, 2.4.6; README sections 1.1–3.3). All four sources are published books; two roadmaps on main consume 1.2 and 2.2.
- Licence: the README's *Prior formalization* credits lean-SFIT (Apache 2.0 according to the README; the repository is under the pull request author's account) for the definition and proofs of 1.1; the docstring no longer says the definition is copied from it.
- Licence: the README's *Prior formalization* names atlas-lean, whose licence it describes as Apache-2.0 with a notice restricting use for model training; nothing in the folder is stated to be taken from it.
