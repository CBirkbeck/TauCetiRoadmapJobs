# Review of TurningPointsAndUniformAiryExpansions (pull request #3471 at e64929a)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired. The route of the connection formulas now uses Tau Ceti's Liouville–Green theorems only to the right of the turning point, where `f > 0`, and handles the oscillatory end by the Airy Wronskian coefficients; every step of the new route was recomputed and holds, and no stated result changed. There is one small correction (a hypothesis left off one clause of a supplier contract) and one format note, neither blocking. Olver's, Wong's and Hall's books still could not be read legally; their locators and the comparison with Olver's contents remain with the human reviewers.

## C01 — The contract for `TauCeti.tendsto_div_liouvilleGreen_atTop` attaches `ξ → ∞` to the uniqueness clause only, but the limit clause needs it too.

In *From Tau Ceti* (lines 903–907) the sentence reads "its uniqueness when `ξ → ∞` at `a₂` and the coefficient of the equation is continuous; and, for such `w₂` and every solution `w`, the limit of `w/(f^{−1/4} e^{ξ})` at `a₂`, half the Wronskian". A reader can take the last clause to hold without `ξ → ∞`, and then it fails: for `w = w₂` and `ξ` bounded, `w₂/(f^{−1/4} e^{ξ}) → e^{−2ξ(a₂)} ≠ 0`, while the Wronskian of `w₂` with itself is `0`. The declaration (`TauCeti/Analysis/ODE/Liouville/Recessive.lean`) carries the hypothesis `Tendsto ξ … atTop`. Layer 6 assumes `∫_{x₀}^x f^{1/2} → ∞` at the right end, so the use in 6.2 is covered. It would be enough to write "and, when `ξ → ∞` at `a₂`, for such `w₂` and every solution `w`, …".

## N01 — The *Needs* line of 6.1–6.3 lists 1.3 and 3.2, while the new route also uses `E = 1` on `ζ ≤ c` (1.1) and `|Ai|, |Bi| ≤ M` (1.2); listing 1.1–1.3 would match it.

## Questions for the author

- Carried from the previous review, the text being unchanged: in 1.3 the README says Olver gives the suprema `μ₁ = μ₂ = 1`, approached at `−∞`. Does Olver state the value `1` or only a bound? Olver's p. 397 could not be read.

## Previous findings

- R01 — repaired: "At the left end, where `f < 0`, the Wronskian coefficients replace the Liouville–Green theorem"; the contracts now say the three declarations are used "on the interval `(x₀, b)` to the right of the turning point only".
- N01 — repaired: *Scope and ownership* now opens "every target above".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.1 route, right end | `Ai(ζ) ∼ (2√π)⁻¹ ζ^{−1/4} e^{−(2/3)ζ^{3/2}}`; `ζ ζ′² = f`; `|ε₂| ≤ (M/E) σ(𝒱_{x,b})`, `M/E = √2 Ai` for `ζ ≥ c` | `2√π ζ′^{−1/2} Ai(ζ) ∼ f^{−1/4} e^{−ξ}`; `ε₂/Ai → 0`; uniqueness theorem needs `f > 0`, `ξ → ∞`, `q` continuous: all hold on `(x₀, b)` | holds | none |
| 6.1 route, parenthesis on existence | Liouville–Green density against `ψ` | `Φ dx = −(ψ ζ^{−1/2} − (5/16) ζ^{−5/2}) dζ`; second term integrable at `∞`, so `Φ` integrable near `b` when `𝒱(H)` is finite | holds | none |
| 6.1–6.2 route, Wronskian coefficients | algebra; `W = Ai(ζ + 0.3)`, `ψ = 0.3`, `ζ = −2` | `W − (p Ai + q Bi) = −5.6·10⁻¹⁷`; `W′ − (p Ai′ + q Bi′) = −1.7·10⁻¹⁶`; `p′`: `0.1510072676` both sides; `q′`: `0.0832887674` both; `π𝒲{Ai,Bi} = 1.0000000000` | identities hold | none |
| 6.1 route, integrability | `|W| ≤ (1 + σ)M`, `π|ζ|^{1/2}M² ≤ λ` | `|p′| ≤ π|ψ|(1 + σ)M² ≤ (1 + σ)λ|ψ||ζ|^{−1/2}`; integral is `(1 + σ)λ 𝒱(H)` at `u = 1` | holds | none |
| 6.1 `gansJeffreys_recessive`, bounds on `α`, `δ` | disc of radius `σ` about `(1, 0)`, 20000 boundary points, `σ = 0.3, 0.7, 1` | `max|α|`: `0.3, 0.7, 1.0`; `max|sin δ|`: `0.3000, 0.7000, 1.0`; `max 2|δ|/π`: `0.194, 0.494, 1.0` | `|α| ≤ σ`, `2|δ|/π ≤ σ` hold | none |
| 6.2 `gansJeffreys_oscillatory` | `sin(x − π/4) = −cos(x + π/4)`; `ε₁ = p Ai + (q − 1) Bi = o(M)`; right end `E M = √2 Bi` | limits `(0, 1)`; `v = −√π ζ′^{−1/2}(Bi + ε₁) ∼ −f^{−1/4} e^{ξ}(1 + ε₁/Bi)`, `|ε₁/Bi| ≤ √2 σ` | holds | none |
| Contract, `tendsto_div_liouvilleGreen_atTop` | `w = w₂`, `ξ` bounded | quotient `→ e^{−2ξ(a₂)} ≠ 0`; Wronskian `0`; declaration assumes `ξ → ∞` | clause needs `ξ → ∞` | C01 |

The rows of the previous review for the untouched statements stand as in that review, of `40cef5a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1–6.2 route | SpecialFunctionsAiry §3.2 | yes, on main | yes | `Ai` at `+∞` (9.7.5) in the principal sector |
| 6.1–6.2 route | SpecialFunctionsAiry §3.4 | yes, on main | yes | 9.7.9, 9.7.11 for `Ai(−z)`, `Bi(−z)` |
| 6.1–6.3 *Needs*, Dependencies | SpecialFunctionsAiry §§3.2–3.4 | yes, on main | yes | §3.3 gives `Bi` at `+∞`, used at the right end of 6.2 |
| Contracts, *From other roadmaps* | AsymptoticExpansions §§11.1–11.2, §7.3 | yes, on main | yes | §11.2 is "Recessive and dominant solutions"; now restricted to `(x₀, b)` |

- Previous findings: 1 finding and 1 format note, both repaired.
- Library declarations opened at the pin: `TauCeti.tendsto_div_liouvilleGreen_atTop`, `TauCeti.eqOn_of_isEquivalent_liouvilleGreen_atTop`, `TauCeti.exists_liouvilleGreen_isEquivalent_atTop` (`TauCeti/Analysis/ODE/Liouville/Recessive.lean`), `Real.wronskian_airyAi_airyBi` (`TauCeti/Analysis/SpecialFunctions/Airy/Real.lean`); all exist with the content the README gives, all three Liouville–Green ones with `∀ x ∈ I, 0 < f x`.
- Cross-roadmap citations resolved: 4 (table above), against main.
- Source locators: the diff adds none; DLMF 2.7.26 in the contract was not reopened (the pinned module's own docstring gives the same number).
- Elaboration: `Suggested.lean` elaborates with 24 `sorry` warnings, the output of its nine `#check` lines and no error; the diff changes only its module docstring, so the signatures and the one-tactic probe stand as in the previous review.
- Automatic checks: all passed. Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Pull request text: the Liouville–Green supplier bullet names the three declarations and the Wronskian treatment of the oscillatory side; pins, counts and supplier sections agree with the head.

Overlap check: read SpecialFunctionsAiry and AsymptoticExpansions on main (no open pull request drops a cited id); one shared object, Volterra integral equations, owner AsymptoticExpansions §10.1, of which 3.1 here is the variant with weights and integrable coefficients; nothing else shared, and the change adds no object.

Source independence: changed passages only; 3 passages (the route of 6.1–6.2, the Liouville–Green contract, the module docstring) compared with 1 text (the docstring of the pinned `Recessive.lean`), none shared beyond formulas; largest share Olver, 41 of 60 locators; its text and table of contents could not be read, so wording and arrangement were not compared with it; the diff adds, removes and reorders no layer.

Research link: Olver's turning-point theory with error bounds (Olver 1974/1997), the Chester–Friedman–Ursell method (1957) and Bleistein's expansion (1967); prerequisites of the large-order uniform expansions of Bessel and parabolic cylinder functions (DLMF §10.20, §12.10). Rests on the README's references and downstream consumers and on DLMF §§2.4(v), 2.8(iii).

## Not verifiable

- Every locator into Olver, *Asymptotics and Special Functions* (Chapters 6, 9, 11, 13), including Ch. 13, §§7.2–7.4, pp. 492–494, cited by the changed route: no legal copy. The route was recomputed instead.
- Every locator into Wong, *Asymptotic Approximations of Integrals*, Chapter VII: no legal copy.
- Hall, Theorem 15.8, pp. 320–321: paywalled.
- The printed pages 48 and 58–60 of the NIST Handbook: the online DLMF carries no page numbers.

## Source issues

- none

## For the human reviewers

- Not tested: Olver's book carries 41 of the README's 60 locators and could not be read, so neither the wording nor the arrangement was compared with it.
- Arrangement, from the README's own locators: Layers 1, 3, 4, 5 cite Olver Ch. 11 §§2, 3, 6, 7 in that order and Layers 6, 7 cite Ch. 13 §7, §§8–9; Layers 4–7 are mutually independent, so their order is not forced.
- Licence: the README credits lean-CKMA (the pull request author's project, Apache 2.0) for design ideas and says nothing there is formalized; that repository was not opened.
