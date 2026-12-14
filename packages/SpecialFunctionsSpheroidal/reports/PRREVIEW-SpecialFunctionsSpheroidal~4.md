# Review of SpecialFunctionsSpheroidal (pull request #3535 at 3b86b95)

**Verdict:** accepted

**Summary.** Accepted: the change names Tau Ceti's Abel identity, `TauCeti.mul_wronskian_eq_of_sturmLiouville`, wherever the README cited its file alone, which repairs the one format note of the previous review, and drops from `Suggested.lean` three Tau Ceti imports and their `#check` lines that no statement uses. All four Tau Ceti names the README now writes in plain text exist at the pin in the files it gives, with hypotheses that cover the uses in 2.4, 3.1, 3.3 and 6.3; the file elaborates as before. No finding, no small correction and no format note; the point for the human reviewers is unchanged.

## Previous findings

- N01 — repaired: the *Needs:* lines of 2.4, 3.1 and 6.3, the list of inputs and the contract *From Tau Ceti* now read "Abel's identity, TauCeti.mul_wronskian_eq_of_sturmLiouville" beside `TauCeti/Analysis/ODE/Wronskian.lean`; the name resolves at the pin.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.3 `𝒲{S^{m(1)}_n, S^{m(2)}_n} = 1/(γ(z² − 1))`, route by the theorem now named | `p = 1 − z²`, `V = {|z| > 1}` in `ℂ`; `n = 0` at infinity | theorem asks `V` open, preconnected, `p′ = −2z`: all hold; `𝒲{sin x/x, −cos x/x} = (sin² + cos²)/x² = x⁻²`, so `(z² − 1)𝒲 → γ·γ⁻² = 1/γ` | agrees | none |
| 2.4, 3.1 (a) constancy of `(1 − z²)^{m+1} 𝒲{g₁, g₂}` | `m = 0`; `V` the unit disc, resp. `ℂ` | `p′ = −2(m+1)z(1 − z²)^m` is the first-order coefficient of the factor equation times `(1 − z²)^m`; `m = 0`: `p = 1 − z²`; `p(1) = 0` gives constant `0` on `ℂ` | matches the theorem's form `p f″ + p′ f′ + q f = 0` | none |
| 3.1 compact resolvent and eigenbasis (names reformatted) | `(D + c)⁻¹` diagonal on the Ferrers basis, `c > 0` | energy `∑_{N ≥ m} (N(N+1) + c)⁻² ≤ ∑ N⁻⁴ < ∞`, so `hilbertSchmidtEnergy ≠ ⊤`; library conclusion: compact; spectral theorem asks compact and symmetric on a complete space, `L²(−1, 1)` | hypotheses covered | none |
| 3.3 analytic branch of `λ^m_n` (name reformatted) | `E = 𝕜 = ℂ`, `f(γ², λ) = F_j(λ, γ²)` | library asks `f` analytic at `u`, `f u = 0`, `∂f/∂λ ≠ 0`; gives analytic `g` and "near `u`, `f v = 0 ↔ g v.1 = v.2`", the graph statement the route uses | hypotheses covered | none |

The rows for the untouched statements stand as in the previous review, of `8a0e6c7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | AsymptoticExpansions §10.3 | yes, on main ("10.3 Regular singularities") | yes | unchanged citation |
| 3.1 | SpecialFunctionsLegendre 1.4, 2.1, 2.4 | yes, on main | yes: recurrences, polynomials, orthogonality | unchanged citation |
| 3.1 | SpecialFunctionsMathieu Conventions | yes, on main | yes: `nthLeast` with the same recursion | unchanged citation |
| 3.1 | AsymptoticExpansions §10.3 | yes, on main | yes | unchanged citation |
| 3.3 | AsymptoticExpansions §10.3 | yes, on main | yes | unchanged citation |
| 6.3 | SpecialFunctionsBessel 3.2 | yes, on main | yes: `𝒲{𝗃_n, 𝗒_n} = z⁻²` (10.50.1) | unchanged citation |

- Source locators checked against the text: none; the diff changes no locator and no statement, and the sampled sections 3.1, 3.3 and 6.3 fall in it through library names and *Needs:* lines only.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`) and elaborated in a scratch file: `TauCeti.mul_wronskian_eq_of_sturmLiouville` (`TauCeti/Analysis/ODE/Wronskian.lean`), `AnalyticAt.exists_analyticAt_eventually_eq_zero_iff` (`TauCeti/Analysis/Analytic/Inverse.lean`), `ContinuousLinearMap.exists_hilbertBasis_forall_hasEigenvector` (`TauCeti/Analysis/InnerProductSpace/Spectrum.lean`), `ContinuousLinearMap.isCompactOperator_of_hilbertSchmidtEnergy_ne_top` (`TauCeti/Analysis/InnerProductSpace/HilbertSchmidt/Columns.lean`): 4 of 4 exist under the names and in the files the README gives.
- Cross-roadmap citations resolved: 6 (table above), all on main.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SpecialFunctionsSpheroidal/Suggested.lean` gives 31 `sorry` warnings and the output of the ten remaining `#check` lines, no error; no `set_option`. The diff touches no declaration, so the elaborated signatures stand; no padding probe was needed.
- Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the roadmap folder changes against the base.
- Pull request text, read against this head: the imports paragraph (Mathlib and the two Tau Ceti modules; the four route inputs not imported and cited by path and name), the Tau Ceti supplier sentence naming the Abel theorem, the pins (Lean 4.37.0-rc1, Mathlib `9a422c5`, Tau Ceti `f98bd9c`, as in the manifest) and the counts (31 admitted theorems, 2 proved checks, 19 owned definitions, 6 local copies: 58 declarations) all agree with the head.
- Automatic checks: one form hit, set aside below; nothing else failed.

Overlap check: read SpecialFunctionsMathieu, SpecialFunctionsLegendre, SpecialFunctionsLame, SpecialFunctionsBessel (as in the previous review; the change touches no owned object and no open pull request changes this folder); nothing shared.

Source independence: changed passages only; 7 passages compared with 1 source (the docstrings of the four Tau Ceti files), none shared beyond declaration names; largest share DLMF, about 70 of 115 locators; the diff adds, removes or reorders no layer, so the contents comparison stands: independent. Osipov–Rokhlin–Xiao, Kristensson, Lebedev, Temme and Courant–Hilbert could not be read.

Research link: Layer 7 is the Slepian–Pollak time–band limiting theory in the form of Osipov–Rokhlin–Xiao (2013); Layers 2–6 are the Meixner–Schäfke theory as in DLMF Chapter 30 (Volkmer) and Falloon–Abbott–Wang (2003). Rests on the README's sources and DLMF §§30.11, 30.15.

## Not verifiable

- Osipov–Rokhlin–Xiao (Springer, 2013): paywalled; its theorem, equation and page locators unchecked, as in the previous reviews.
- Kristensson (Springer, 2010) §§8.6.2–8.6.3; Lebedev §8.6; Temme §10.2.5; Courant–Hilbert Vol. I Ch. IV §8.3: no legal copy read.
- Falloon–Abbott–Wang, journal version: paywalled; only arXiv v1 was read (in an earlier review), so the statement that (5) on p. 5479 of the journal has the wrong denominator is unchecked.

Automatic checks set aside as false positives: the section comment "Library declarations consumed" at the end of `Suggested.lean` was reported as a header with no declaration under it; it is followed by ten `#check` lines that pin library declarations, which the form rules allow.

## Source issues

- **Error** in DLMF at 30.11.6, §30.11(iii): the source says the error term for `j = 1, 2` is of order `z⁻²` times the exponential of `|Im z|`; it should be the exponential of `|Im(γz)|`, since `ψ_n^{(3,4)}(γz)` have that size; affects a stated result.
- **Gap** in DLMF at 30.8.7–30.8.8, §30.8(i): the source says the two coefficient ratios have the stated limits as `k → ∞` with no condition on `γ²`; it should be for `γ² ≠ 0`, since at `γ² = 0` the coefficients and `A_k` vanish; affects a stated result.
- **Gap** in DLMF at 30.11.4, §30.11(i): the source says the sums `A^{±m}_n(γ²)` are nonzero without argument; it should be supported by a proof or reference (for `A^{−m}_n` the value of the entire factor at `1` gives one); affects the proof.

## For the human reviewers

- Licence: the description says much of DLMF Chapter 30 is formalised in the author's own repository `bjbraams/lean-DLMF` (`DLMF/Spheroidal/`, Apache 2.0) and that no code is copied; `TauCetiRoadmap/SpecialFunctionsSpheroidal/Suggested.lean` was not compared with that repository.
