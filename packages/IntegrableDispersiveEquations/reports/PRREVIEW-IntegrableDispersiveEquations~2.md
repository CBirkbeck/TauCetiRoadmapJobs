# Review of IntegrableDispersiveEquations (pull request #4346 at 35e8c11)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair is mathematically right. The four new theorems of `Suggested.lean` (the trace formulas and the conserved quantities of every order, the Marchenko reconstruction of the KdV solution, the evolution of the Zakharov–Shabat coefficients along NLS) and their eight definitions were recomputed against the README, exactly or numerically, and agree. There is one small correction and no format note, neither blocking. The questions left for a human are those of the previous review: most sources could not be read.

## C01 — The module docstring calls the reconstruction of NLS an intermediate step, while the README's summary lists it as a headline theorem

In the docstring of `Suggested.lean` (lines 41–45) "the reconstruction of NLS (§§8.3–9.2)" stands among "the intermediate steps of the inverse problems", and line 9 says that the file states "the headline theorems of the README's summary". The summary's last bullet is §9.2 itself ("the solution is reconstructed from scattering data that evolve by explicit factors"), and the file states §9.1 only. A reader of the docstring would conclude that every headline of the summary is stated, and cannot tell why §9.2 is not, now that `zsA` and `zsB` exist.

It would be enough to say on line 9 that the file states the headlines "except those listed below", and to name §9.2 there as a headline that is not stated, with what it lacks: the norming constants `C_j = b_{ζ_j}/a′(ζ_j)` and the reduced equation of §8.3 with the adjoint `Ω_x*`. Alternatively the defocusing case, which has no discrete data, could be stated with `ρ = zsB/zsA`; that is the author's choice.

## Questions for the author

- (Carried over; §5.1 is unchanged.) (D1) asks that `R` be continuous on `ℝ \ {0}`. Does Marchenko's Theorem 3.5.1 assume continuity on the whole line, and does its sufficiency proof (pp. 295–300) use continuity at `0`? I could not read the book.
- (Carried over; §6.1 is unchanged.) Is the exponent in Zakharov and Faddeev's (5) `e^{8ik³t}` on the page? The sign is not legible in the text I could read.

## Previous findings

- R01 — repaired: `Suggested.lean` now has `integral_sigma_eq_trace_formula`, `integral_sigma_eq_of_isSchwartzKdVSolution`, `exists_isMarchenkoSolution_of_isSchwartzKdVSolution` and `zsData_of_isSchwartzNLSSolution`, with `sigmaPoly`, `marchenkoKernel`, `IsMarchenkoSolution`, `IsZSJost`, `zsJost`, `zsA`, `zsB`; the cases `n = 1` and `H₃` are marked as instances.
- C01 (previous) — repaired: the summary reads "for Schwartz data of the focusing equation whose coefficient `a` has no real zeros and only simple zeros", which is condition (A) of §8.2 and the hypothesis of §9.2.
- C02 (previous) — repaired: the docstring says "`isJostVolterra_poschlTeller` is a sanity check of `volterraKernel` and of the two Volterra equations (§2.2, Checks), not a headline theorem"; the description says the same.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `sigmaPoly` (§7.1) | `n = 2, 3, 4, 5` by hand; `q = −2κ²sech²(κx)`, `κ = 1, 3/2` | `σ₂ = −q′`, `σ₃ = q″ − q²`, `σ₄ = −q‴ + 4qq′`, `σ₅` as in §7.1; `∫σ₂ = ∫σ₄ = ∫σ₆ = 0` | agrees with the README recursion; the `m = 0` and `m = n + 1` terms vanish | none |
| `integral_sigma_eq_trace_formula` (§7.2) | solitons `κ = 1, 3/2`, `n = 0…3`, exact rational arithmetic; expansion of both sides of §3.3 | `κ = 1`: `−4, −16/3, −64/5, −256/7`; `κ = 3/2`: `−6, −18, −486/5, −4374/7`, both sides; reflection coefficient `−(−1)ⁿ2^{2n}/π` | holds; elaborated in `ℝ`, sum and integral scoped as intended | none |
| `integral_sigma_eq_of_isSchwartzKdVSolution` (§7.3) | `n = 3` against the `H₃` instance on solitons | `−∫σ₇ = ∫(q″² + 10qq′² + 5q⁴) = 256/7` (`κ = 1`), `4374/7` (`κ = 3/2`); equals `(−1)^{n+1}2^{2n+2}κ^{2n+1}/(2n+1)` | holds; `H₃` is the instance `n = 3` | none |
| `marchenkoKernel`, `IsMarchenkoSolution`, `exists_isMarchenkoSolution_of_isSchwartzKdVSolution` (§6.2) | `u₀ = −2 sech²x`, `(x, y, t) = (0.3, 0.3, 0.2)`, `(−1, 0.5, −0.4)` | `f₊(x, i) = ½ sech x`, `c² = 2`, `F = 2e^{8t − x}`; residual `≤ 2e-15` including `y = x`; `−2 d/dx K(x, x) = −1.5728955 = −2 sech²(x − 4t)` | holds; `K(x, x)` is fixed since `K(x, ·)` is required integrable | none |
| `IsZSJost`, `zsJost`, `zsA`, `zsB` (§8.1–8.2) | `q = 0`; `q = 0.7 − 0.4i` on `[0, 1]`, `ξ = 0.9`, `σ = ±1`; derivative check against (ZS) | `q = 0`: `a = 1`, `b = 0`; `σ = 1`: `a = 1.25888 + 0.17684i`, `b = 0.72866 − 0.29176i`; `σ = −1`: `a = 0.76597 − 0.15514i`, `b = −0.57918 + 0.23190i`; closed forms agree to `1e-14`; `|a|² − σ|b|² = 1` | holds | none |
| `zsData_of_isSchwartzNLSSolution` (§9.1) | linear limit; dictionary `u = √2 q`, `μ = σ` | `b ≈ σ conj ∫q e^{2iξy}dy`, mode `k = −2ξ` evolves by `e^{−4iξ²t}`, conjugate `e^{4iξ²t}`; `i∂ₜq + ∂ₓ²q = 2σ|q|²q` | holds; no condition (A) needed for these two laws | none |
| Summary, NLS bullet against §9.2 | the two hypotheses side by side | summary: no real zeros, only simple zeros; §8.2 (A): no zeros on `ℝ`, simple zeros in `ℂ₊` | same hypothesis | C01 |

The rows for the statements this change does not touch stand as in the previous review, of `2980059`.

- Source locators checked against the text this round: 0; the change adds or alters no locator. The sampled sections 6.2 and 7.2 changed only by a sentence naming the new Lean declarations.
- Library declarations opened at the pins: none needed by the change; a search of the pinned Mathlib and Tau Ceti for Marchenko, Zakharov–Shabat and Jost objects finds only the Marchenko–Pastur law (unrelated).
- Cross-roadmap citations: the change adds none; FourierRestrictionSpacesAndKdV and DiracScatteringAndNonlinearFourierTransform on main still leave inverse scattering outside their scope.
- Dependency check: `depcheck: 50 roadmaps, 220 edges, 0 problem(s)`; no upward or cyclic line. No file changed outside the folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 21 `sorry` warnings and nothing else.
- One-tactic probe on the four new theorems: none closes with `rfl` or `simp`. Their elaborated signatures were compared with §6.2, §7.2, §7.3 and §9.1; no hypothesis is lost and the generality agrees.
- Pull-request text: the title and description agree with this head (21 theorems, the every-order statements, the Marchenko reconstruction, the laws for `a` and `b`, the sanity check named as such, the focusing hypothesis).

Overlap check: read FourierRestrictionSpacesAndKdV (main and its open revision), SolitaryWavesAndBlowUp, CriticalDispersiveScattering (main and open), GeometricWaveEquations, TurningPointsAndUniformAiryExpansions, DiracScatteringAndNonlinearFourierTransform; nothing shared.

Source independence: changed passages only: 9 passages (the summary bullet, four README sentences, the module docstring, four declaration docstrings) are pointers to declarations and restatements of the README's own formulas; no source was opened this round and no layer was added, removed or reordered; largest share Marchenko (1986), 34 of about 134 citations, contents not read.

Research link: the headline targets are the theorems of Gardner, Greene, Kruskal and Miura (1974), Zakharov and Shabat (1972), Faddeev (1964), Marchenko (1986), Deift and Trubowitz (1979) and Zakharov and Faddeev (1971). The README names as consumers Riemann–Hilbert steepest-descent asymptotics, soliton resolution and low-regularity conservation laws. Rests on the README's references and consumers section.

## Not verifiable

- As in the previous review: of the thirteen sources only Zakharov and Faddeev (1971) could be read legally, so the locators into the other twelve and the README's corrections to them remain unverified. The change touches none of them.
- The sign of the exponent in Zakharov and Faddeev's (5): not legible in the text layer.

## Source issues

- none

## For the human reviewers

- **Not tested.** Marchenko (1986) has the largest share of the locators (34 of about 134) and could not be read: wording and arrangement were not compared with it.
- **Not tested.** The README records about twenty errors or misprints in published sources (README §§1.1, 2.2, 3.1, 3.2, 4.1, 4.2, 4.3, 5.2, 6.1, 6.4, 7.1, 7.3, 8.2, 8.3, 8.4, 9.3, 9.4). Only the one concerning Zakharov and Faddeev (1971) was set beside its source, in part.
- **Licence.** Zakharov and Shabat (1972) is on the journal's own archive host, which the sources service does not classify; whether that host is a legal place to read from is not settled here.
