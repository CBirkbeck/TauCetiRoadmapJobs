# Review of HermiteExpansionsOfTemperedDistributions (pull request #3328 at 112ce2f)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the three layers was recomputed (the eigenvalue and the `−1` of the number operator, the coefficient formula on `x² h₀`, the index box of 1.3, the constants `π²/6`, the signs of 3.4 on `δ₀`, the sharpness example of 3.3) and each agrees with its Lean signature; every cited Mathlib and Tau Ceti declaration exists at the pins, and the two results taken from QuantumHarmonicOscillator 4.0 are stated there as cited. There are no small corrections and two format notes, neither blocking. For the human reviewers: Reed–Simon and Simon's article could not be read, and the README credits two public Lean developments whose repositories were not opened.

## N01 — The sentence on a later Tau Ceti definition in the Conventions is tied to a date

In the Conventions, on `complexHermiteSchwartzMap` (README lines 42–43), the text says that Tau Ceti added a definition of the same name and body "after the pins". At the pin there is none (no occurrence in the pinned `TauCeti/`), so the definition here is needed; but the sentence describes a moment and will be untrue after the next pin change. Would "Tau Ceti at the pins has only the real `TauCeti.hermiteSchwartzMap`, so the complex one is defined here" serve?

## N02 — The classical theorems 2.1 and 3.4, and 2.2, carry no source locator

2.1 (completeness of Schwartz space), 2.2 (the oscillator norms define the topology) and 3.4 (a tempered distribution is a derivative of a polynomially bounded continuous function) are textbook theorems, and the README proves them with complete routes but gives no place in the literature; only 2.3, 3.1 and 3.2 are tied to a reference. A locator in Reed–Simon I §V.3 (already in the References) at each of the three would let a reader compare hypotheses. I could not read that book, so I do not propose theorem numbers.

<details><summary>What was checked</summary>

The automatic checks all passed on this head, and the check that every supplier this roadmap cites comes before it in the merge order (no upward citation, no cycle) found no problem among 42 roadmaps and 346 edges. `Suggested.lean` elaborates with `sorry` as its only warning; a copy with each `sorry` replaced by one attempt of `infer_instance`, `rfl` and `simp` leaves all ten theorems open. No earlier review exists.

</details>

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `numberOperator` (Conventions) | `h₀`; variant without `−1`; multiplier growth | `hₙ″ = (x²−2n−1)hₙ` gives `((x²−1)−(x²−2n−1))/2 = n`; variant gives `n + ½`; `fun_prop` proves temperate growth | sound | none |
| `hermiteCoeff`, `complexHermiteSchwartzMap` | conjugation convention; pin | `⟪hₙ, f⟫ = ∫ conj(hₙ) f = ∫ hₙ f` as `hₙ` real; no such name in pinned Tau Ceti | sound | N01 |
| `oscillatorSeminorm` | `k = 0`; `hₙ` | `‖f‖₍₀₎ = ‖f‖₂`; `‖hₙ‖₍ₖ₎ = (n+1)ᵏ` | sound | none |
| 1.1 `hermiteCoeff_numberOperator` | `n = 0`; two integrations by parts | `∫φ f″ = ∫φ″ f`; `c₀(N f) = 0·c₀(f)`; signature `↑n * hermiteCoeff f n` | sound | none |
| 1.2 `hasSum_sq_oscillatorSeminorm` | `f = x² h₀`; `h₀ + 2h₁`, `k = 1` | `x²h₀ = h₀/2 + h₂/√2`, both sides `¼ + 9ᵏ/2`; `1 + 4·2² = 17` | sound | none |
| 1.3 `oscillatorSeminorm_le` | `k = 0`, `k = 1` | `a+b ≤ 2k` gives `a+2 ≤ 2k+2`, `b ≤ 2k`; `∫(1+x²)⁻² = π/2 ≤ π`; `k=1`: `a ≤ 4`, `b ≤ 2` | sound | none |
| 2.1 `completeSpace_schwartzMap` | `E = 0`; `F` not complete; instance search | `𝓢(0, F) ≅ F`, complete iff `F` is; `infer_instance` fails at the pin; no `CompleteSpace 𝓢` in Mathlib or Tau Ceti | sound, not in the libraries | N02 |
| 2.2 `withSeminorms_oscillatorSeminorm` | Cauchy–Schwarz step | `Σ(1+n)^M|cₙ| ≤ (Σ(n+1)⁻²)^{1/2}‖f‖₍M+1₎ = (π/√6)‖f‖₍M+1₎`; `simp`, `rfl` fail | sound | N02 |
| 2.3 `existsUnique_hermiteCoeff_iff` | `c = 0`; `c n = (n+1)⁻¹`; `c = δ_{n,3}` | `f = 0`; `k = 2` gives `n+1` unbounded, both sides false; `f = h₃` | sound, both directions | none |
| 3.1 `exists_temperedDistribution_iff` | `δ₀`; `a n = 2ⁿ`; `a = 0` | `h_{2m}(0)² = C(2m,m)4⁻ᵐπ^{−1/2} ≤ π^{−1/2}`; `Σ2ⁿe^{−√n}` diverges; `T = 0` | sound, both directions | none |
| 3.2 `hasSum_temperedDistribution` | `T(hₙ) = n+1` on `{hₘ}` and `{e⁻ᵐhₘ}` | remainder at `hₘ` is `m+1` for `M ≤ m`, else `0`; second set: `sup_{m≥M} e⁻ᵐ(m+1) → 0` | sound | none |
| 3.3 `exists_Lp_eq_comp_numberOperator` | `δ₀`, `j = 0`, `k = 1` and `k = 0`; `T(hₙ) = (n+1)ʲ`, `k = j` | `Σ|bₙ|² ≤ C²π²/6`; at `k = 0`, `Σhₙ(0)² ≥ Σ(4πm)^{−1/2} = ∞`; `bₙ = 1` not in `ℓ²` | sound, index sharp for every `j` | none |
| 3.4 `exists_continuous_iteratedDeriv` | `δ₀`, `m = 2`; sign count | `∫₀^∞ x f″ = −∫₀^∞ f′ = f(0)`; order `b+1+(2k−b) = 2k+1`; `|Gₐ| ≤ ‖g‖₂|x|^{a+1/2}(2a+1)^{−1/2}` | sound | N02 |
| Pairings in 3.2, 3.3 | library conventions | `toTemperedDistributionCLM f g = ∫ g • f`, `Lp.toTemperedDistribution f g = ∫ g • f`: bilinear, no conjugate | agree with README | none |
| QuantumHarmonicOscillator 4.0 contracts | both cited statements | real `𝓢(ℝ, ℝ)`; `p_{k,m}(hₙ) ≤ C(1+n)ᴺ`; unconditional sum; its route uses no completeness | as cited, no cycle with 2.1 | none |

- Source locators checked against the text: 2 (ChiharaFuruyaKoshikawa2017 lines 47–71 for Theorem 1, lines 37–43 for the expansion); the journal locator of Simon's article agrees with ChiharaFuruyaKoshikawa2017 line 1194; the Reed–Simon page agrees with arXiv:1002.0454v1 line 180, second-hand.
- Library declarations opened at the pin: 31 Mathlib names of the supplier contracts (for example `SchwartzSpace/Basic.lean:507, 522–532, 729, 739`, `TemperedDistribution.lean:117, 127, 160, 169`, `WithSeminorms.lean:349, 659, 906, 993`) and 9 Tau Ceti names (`Function/Basic.lean:36`, `Oscillator.lean:88`, `Schwartz.lean:131`, `Operator.lean:149`, `Lp.lean:48`, `Orthonormal.lean:99`, `HilbertBasis.lean:101`, `Parseval.lean:59, 64`); all present.
- Cross-roadmap citations resolved: QuantumHarmonicOscillator 4.0 (open, both declarations in its README and `Suggested.lean`), QuantumFoundations §9.2, PseudodifferentialOperators §3.1, ComplexKahlerGeometry §5.2, completed OrthogonalL2Bases.
- Elaboration: `Suggested.lean` elaborates, ten `sorry` warnings only; the fourteen elaborated types were compared with the README statements, no binder lost, nothing changed.
- One-tactic probe: ten theorems, none closed; no padding.
- Supplier order: 42 roadmaps, 346 edges, no upward citation and no cycle; no change outside the folder.
- The pull request's text against the head: ten theorems, four definitions, the supplier and the boundaries are as described; "sharp in `k`" holds for every `j`.
- Duplication by object: completeness of Schwartz space, the N-representation, Hermite coefficients of tempered distributions and the structure theorem are stated by no roadmap on main or open, and by neither pinned library.

Overlap check: read QuantumHarmonicOscillator, FractionalFourierTransform, SegalBargmannSpaceAndCoherentStates, OrnsteinUhlenbeckSemigroup, LocallyConvexDuality, OrthogonalL2Bases, HeisenbergImprimitivity, SpecialFunctionsAffineHeisenbergGroups; nothing shared. The Schwartz-seminorm growth of `hₙ` and the real expansion are owned by QuantumHarmonicOscillator 4.0 and cited here; FractionalFourierTransform's number operator is the `2π`-normalised one (`−(4π)⁻¹ψ″ + πx²ψ − ½ψ`), a different operator, and that roadmap excludes tempered distributions.

Source independence: 7 passages compared with 2 sources (ChiharaFuruyaKoshikawa2017, arXiv:1002.0454v1), none shared; largest share ChiharaFuruyaKoshikawa2017, 2 of 4 locators; contents compared with ChiharaFuruyaKoshikawa2017 (an introduction followed by Bargmann-transform computations): independent. Reed–Simon I and Simon's article could not be read.

Research link: Simon's N-representation (Simon 1971; Reed–Simon 1980, §V.3), the sequence-space model of `𝓢` and `𝓢′` used for Hermite expansions of distributions (Chihara–Furuya–Koshikawa 2017) and for white-noise and stochastic distributions (Catuogno–Olivera 2010); rests on the README's References and on the two arXiv texts read.

## Not verifiable

- Reed–Simon, *Methods of Modern Mathematical Physics I*, §V.3, p. 143: the book is not openly available; the page is confirmed only second-hand (arXiv:1002.0454v1 line 180).
- Simon, J. Math. Phys. 12 (1971), 140–148: behind a paywall; its four statements were read as reported in ChiharaFuruyaKoshikawa2017, Theorem 1.
- The README's statement that Tau Ceti gained `complexHermiteSchwartzMap` after the pins: only the pinned Tau Ceti was read.
- Ownership against open pull requests was checked through the search of all open heads; the contents of the two public Lean developments named in the Scope were not opened.

## Source issues

- **Misprint** in ChiharaFuruyaKoshikawa2017 at Theorem 1, fourth item, p. 2: the source says the functional sums coefficients indexed by the dimension letter `n` against `(φ, hα)`; it should be the coefficients `aα` of the given sequence; affects nothing.

## For the human reviewers

- **Licence.** The Scope (README lines 424–441) credits two public Lean developments, `gaussian-field` (Apache-2.0) and `countably-infinite-dimension-strong-meyer-spaces` (MIT), and says nothing is taken from them; I did not open either repository to compare declarations.
- **Not tested.** Reed–Simon I §V.3 and Simon (1971) could not be read; wording and arrangement were compared only with arXiv:1702.07067v2 and arXiv:1002.0454v1.
