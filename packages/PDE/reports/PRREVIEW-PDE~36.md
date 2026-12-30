# Review of PDE (pull request #10409 at e71ca44)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `48c660c`. The change rewrites the Mihlin–Hörmander sentence of §2.3; each new assertion was computed or opened at the pin: the counterexample symbol `𝓕 1_{[1,2]}` satisfies the one-derivative bounds and has a kernel that jumps, `N > n + δ` derivatives do give a standard kernel of exponent `δ`, and Mathlib's multiplier on tempered distributions is `0` for a symbol without temperate growth. No finding; two small corrections and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The pinned Tau Ceti already proves the multiplier theorem as §2.3 now states it, and the section does not name the declaration

A reader of §2.3 takes the `Lᵖ` bound for `⌊n/2⌋ + 1` derivatives to be open, while `TauCeti.exists_eLpNorm_fourierMultiplierCLM_le_of_norm_iteratedFDeriv_le` (`TauCeti/Analysis/Fourier/MihlinHormander.lean`) proves it at the pin in the form the new text asks for: `2N > n`, `1 < p < ∞`, the `L²` multiplier `MeasureTheory.Lp.fourierMultiplierCLM` with a symbol in `L^∞`, and the bound `‖T_m f‖_p ≤ C A ‖f‖_p` for `f ∈ L²`. The statement stays; add after it a line `*In Tau Ceti:*` naming that declaration (and, for symbols of temperate growth, `TauCeti.exists_fourierMultiplierCLM_eq_and_norm_le_of_norm_iteratedFDeriv_le`). The statement that `N > n + δ` derivatives give a standard kernel was not found at the pin and stays a target.

## C02 — The *Needs:* line of §2.3 still lists Mathlib's `FourierMultiplier` for the multiplier theorem, which the new text says not to use, and omits what the new route uses

The line (README line 1406) reads "for Mihlin–Hörmander: the `Lᵖ` bounds, Mathlib `FourierMultiplier` and Plancherel". After the change the operator is the `L²` multiplier, not Mathlib's multiplier on tempered distributions, and with `⌊n/2⌋ + 1` derivatives the kernel is not a standard kernel, so "the `Lᵖ` bounds" of this section (stated for Calderón–Zygmund operators with a standard kernel) do not apply: the route needs the weak-type and `Lᵖ` theorem under Hörmander's integral condition. Both exist at the pin: `MeasureTheory.Lp.fourierMultiplierCLM` (`TauCeti/Analysis/Fourier/L2Multiplier/Basic.lean`) and `TauCeti.exists_eLpNorm_le_of_hormander` (`TauCeti/MeasureTheory/Integral/CalderonZygmund/InnerProductSpace.lean`). The line would read: "for Mihlin–Hörmander: Tau Ceti's `L²` Fourier multiplier, the Calderón–Zygmund theorem under Hörmander's integral condition and Plancherel".

## N01 — Untouched text: two line numbers in the Mathlib contract bullet (README lines 242–243) are off by one at the pin

`UpperSemicontinuous` is at line 316 of `Mathlib/Topology/Semicontinuity/Defs.lean`, not 317, and `EReal` at line 36 of `Mathlib/Data/EReal/Basic.lean`, not 35. The name and the file alone would stay true. For a separate pull request.

## Previous findings

The previous review of this folder read another pull request (#6706 at `e91680b`) and had no finding. Of its remarks, in text this change does not touch: C01 (five theorems restated with `sorry` in `Suggested.lean`) is repaired on `main`: the file no longer declares them and §§1.5, 1.6 and 5.4 carry *In Tau Ceti:* lines; N01 (line numbers) stands, N01 above; N02 (a section added by two pull requests) no longer applies.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.3: `m = 𝓕 1_{[1,2]}`, `n = 1`, satisfies the bounds for `|α| ≤ 1` | `m(ξ) = (e^{−2πiξ} − e^{−4πiξ})/(2πiξ)`; `ξ → 0`, `ξ → ∞` | `|m| ≤ min(1, 1/(π|ξ|))`; `|m′| ≤ 3π` near `0`, `|m′| ≤ 3/|ξ| + 1/(πξ²)` at infinity, so `|m′| ≤ C/|ξ|`; `m″ = O(1/|ξ|)` only | true; second-order bound fails, consistent with the next row | none |
| §2.3: its kernel is `1_{[1,2]}(x − y)`, not a standard kernel | `x − y = 1 − ε`, `x − y′ = 1 + ε` | `𝓕⁻¹(𝓕g·𝓕f) = g ∗ f`; left side of smoothness bound `1`, right side `A(2ε)^δ/(1 − ε)^{1+δ} → 0`; size bound holds with `A = 2` | true | none |
| §2.3: that kernel satisfies Hörmander's integral condition | `k = 1_{[1,2]}`, shift `y` | `∫_{|x| ≥ 2|y|} |k(x − y) − k(x)| dx ≤ min(2|y|, 2)` | true | none |
| §2.3: bounds for `|α| ≤ N`, `N > n + δ`, `0 < δ ≤ 1` give a standard kernel of exponent `δ` | dyadic pieces `K_j = 2^{jn}Φ_j(2^j·)`, `|Φ_j|, |∇Φ_j| ≤ C(1 + |x|)^{−N}`; `n = 1`, `sign ξ`; `N = n + 1`, `δ = 1` | size: `Σ 2^{jn}min(1, (2^j|x|)^{−N}) ≈ |x|^{−n}` iff `N > n`; smoothness: `Σ 2^{j(n+δ−N)}|h|^δ|x|^{−N}` converges iff `N > n + δ`; Hilbert kernel `1/(π(x − y))`, `δ = 1`; at `N = n + δ` the sum diverges logarithmically | true as stated (sufficient condition) | none |
| §2.3: `L²` norm of the multiplier is `‖m‖_∞`; bounded extension from `L² ∩ Lᵖ` | `m ≡ 1`; `m = sign ξ`; `p = 1, ∞` | identity, norm `1`; `H` up to a unimodular constant, norm `1`; `L² ∩ Lᵖ` dense in `Lᵖ` for `p < ∞`; endpoints excluded by `1 < p < ∞` | true | none |
| §2.3: Mathlib's multiplier on tempered distributions is `0` without temperate growth, as for `sign ξ` | pin | `SchwartzMap.smulLeftCLM g` is `if hg : g.HasTemperateGrowth then … else 0`; the tempered multiplier is `𝓕⁻ ∘ smulLeftCLM ∘ 𝓕`; `sign` is discontinuous at `0`, temperate growth requires smoothness | true | none |
| §2.3: operator with `N > n + δ` is a Calderón–Zygmund operator | definition of §2.3 | `L²` bound `‖m‖_∞`; convolution kernel `k(x − y)`, so the bound in both variables follows from the one for `k`; off-diagonal representation by convolution | consistent with the section's definition | none |
| Check of §2.3 (untouched, cited by the change): `sign ξ` satisfies the bounds with one derivative away from `0` | `n = 1` | `⌊1/2⌋ + 1 = 1`; `m′ = 0` on `ℝ ∖ {0}` | agrees with the new text | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.3 | no other roadmap (this roadmap's §§2.1, 2.2; Mathlib; Tau Ceti) | — | — | the change adds, drops or alters no cross-roadmap citation |

- Library declarations opened at the pin: Mathlib `SchwartzMap.smulLeftCLM` (`Analysis/Distribution/SchwartzSpace/Basic.lean`), `TemperedDistribution.smulLeftCLM`, `SchwartzMap.fourierMultiplierCLM`, `TemperedDistribution.fourierMultiplierCLM` (`Analysis/Distribution/FourierMultiplier.lean`); Tau Ceti `exists_eLpNorm_fourierMultiplierCLM_le_of_norm_iteratedFDeriv_le`, `exists_fourierMultiplierCLM_eq_and_norm_le_of_norm_iteratedFDeriv_le`, `exists_eLpNorm_le_of_hormander`, `HasStandardKernel`, `MeasureTheory.Lp.fourierMultiplierCLM`; `UpperSemicontinuous`, `EReal`.
- Source locators: the change adds none and alters none (Grafakos, Theorem 6.2.7, and Stein, *Singular Integrals*, IV §3, Theorem 3, stand as on `main`). No target of the seeded sample lies in or is affected by the changed passage; the README flags no locator as unverified there.
- Record of the README at the merge base: no layer, section or item removed, renumbered or retitled; `Suggested.lean` unchanged. Consumers of PDE §2.3 on `main` read (RealVariableHarmonicAnalysis, EllipticSystemsAndElasticity): each use is of symbols smooth and homogeneous of degree `0` away from the origin, which satisfy the bounds to every order, so no citation is affected.
- Fingerprint record: one unit, `PDE.2.3`, recorded `strengthened`; the new text adds a statement to prove (the standard kernel for `N > n + δ`) and changes the operator's definition, so the kind is right.
- Pull request text against the head: the title and both sentences of the description agree with the diff (one section reworded, no heading, declaration or supplier added or removed).
- Dependency check: `depcheck: 165 roadmaps, 1143 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 48c660cd03f8 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PDE/Suggested.lean` exits 0 with `declaration uses sorry` (22) the only warning; the build of the three modules `TauCetiRoadmap.PDE.Suggested`, `TauCetiRoadmap.EllipticSystemsAndElasticity.Suggested`, `TauCetiRoadmap.RealVariableHarmonicAnalysis.Suggested` completes. No signature changed, so the `#check @name` comparison was not rerun.
- Other pull requests on this folder: #3027 conflicts with this head in `TauCetiRoadmap/PDE/README.md` among many files and states no order with this one (it is the later to rebase; nothing asked here); #6810 merges cleanly. No id cited or dropped is affected.
- Filed text: none found.

Overlap check: read CapacityAndFinePotentialTheory, EllipticSystemsAndElasticity, RealVariableHarmonicAnalysis; nothing shared in the changed text (the Euclidean Calderón–Zygmund class and the multiplier theorem are owned by PDE §2.3, which the other two cite).

Source independence: changed passages only. 1 passage (the rewritten sentence of §2.3) compared with 0 sources: neither Grafakos nor Stein is readable here (see below); the passage states a counterexample and a hypothesis `N > n + δ` in the roadmap's own form and was compared with the module docstring of the pinned `TauCeti/Analysis/Fourier/MihlinHormander.lean`, with which it shares no sentence. Largest share of the README's locators: Gilbarg–Trudinger. Contents not compared: no layer added, removed or reordered.

Research link: §2.3 is the Calderón–Zygmund and multiplier theory (Mihlin 1956; Hörmander 1960; Stein 1970) under the `W^{2,p}` estimates of Layer 5 (Gilbarg–Trudinger, Theorem 9.9) and under RealVariableHarmonicAnalysis and EllipticSystemsAndElasticity; rests on the README's overview and references.

Scope: mainstream mathematics — the change is a correction and adds no target outside the multiplier theorem of Stein, *Singular Integrals* (Princeton University Press, 1970) and Grafakos, *Classical Fourier Analysis* (Springer, GTM 249, 2014); venues as the standard bibliographic record gives them, not re-read on publishers' pages. No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Grafakos, *Classical Fourier Analysis*, Theorem 6.2.7 and Theorem 5.3.3, and Stein, *Singular Integrals*, Chapter IV, §3, Theorem 3: no legal open copy and no text held locally; the locators are untouched by this change and were not read against the text.

Automatic checks set aside as false positives: the targeted build, which stopped on a compiled file of the pinned Tau Ceti (`TauCeti/Analysis/Normed/Module/Dual/Norming`) missing from the build directory, not on any roadmap file; once the imported Tau Ceti modules were built, the same build of the three modules completed and `Suggested.lean` elaborated with `sorry` as the only warning.

## Source issues

- none

## For the human reviewers

- none
