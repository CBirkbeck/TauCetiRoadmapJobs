# Review of IrregularSingularitiesOfLinearSystems (pull request #3491 at 2b6e9b2)

**Verdict:** accepted

**Summary.** Accepted: the change since the previous review is punctuation only, in four Checks (§§1.3, 1.5, 2.1, 2.8), and it repairs the one format note of that review without touching any statement; the values of the four Checks were recomputed and agree with the text. There are no findings, no small corrections and no format notes. For the humans, as before: the published Loday-Richaud volume and Wasow could not be read, so the page locators into them remain unverified.

## Previous findings

- N01 — repaired: "(zero residual)." (§1.3, line 218); "holds through order 7." (§1.5, line 260); "(`24.2`, `801` at `Re ζ = −5, −10`)." (§2.1, line 310); "at `n = 11, 21, 41, 59`." (§2.8, line 531). No stray punctuation remains.

The previous review had no finding (R) and no small correction (C) open; its accounts of the earlier R01, R02 and C01 to C04 stand, since the change touches none of those passages.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §1.3 Check: `z^m` solves `X^(r+1) t′ = m X^r t` (line changed) | `r = 0, 1, 2`; `m = −2, 0, 3` | `X^(r+1) · m X^(m−1) = m X^(m+r) = m X^r · X^m`; residual `0` in all nine cases, `m = 0` gives `0 = 0` | true |
| §1.5 Check: splitting of `diag(2, −1) + z[[1,2],[3,4]] + z²[[0,1],[−1,0]]`, `r = 1` (line changed) | recursion `z² t′ = (A₀₀ − A₁₁) t + A₀₁ − A₁₀ t²` to order 3 | `t₀ = 0`, `t₁ = −2/3`, `t₂ = (4t₁ − 1)/3 = −11/9`, `t₃ = (5t₂ + 4/3)/3 = −43/27` | agrees with the stated coefficients |
| §2.1 Check: flatness of `exp(1/z) z^(0.3 + 0.2i)` (line changed) | `φ = π`, `Re ζ = −5`; `φ = π/2`, `Re ζ = −5, −10` | `exp(−148.41 − 1.5 − 0.628 + 100) = 1.1·10⁻²²`; `exp(5 − 1.5 − 0.314) = 24.2`; `exp(10 − 3 − 0.314) = 801` | true |
| §2.8 Check: `z³ f′ = f + z`, Gevrey order `1/2` and not `1/3` (line changed) | `f₁ = −1`, `fₙ = (n − 2) fₙ₋₂`; `n = 11, 21, 41, 59`; `n = 10³ + 1, 10⁵ + 1, 10⁷ + 1` | `|f_{2k+1}| = (2k − 1)!! = (2k)!/(2ᵏ k!)`; ratios `0.1496, 0.0916, 0.0553, 0.0420`; logs `−1323.7, −55051.1, 2.171·10⁶` | true |

The change alters no statement. The rows for the untouched statements stand as in the previous review, of `d7f2de6`.

- Source locators: the change adds, removes and alters none; none of the seeded sample's locators lies in a changed line.
- Library declarations: none added or changed; the `#check` lines of `Suggested.lean` elaborate.
- Cross-roadmap citations: none in the changed lines; no citation of the README is found nowhere on main or at the open heads.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration: `Suggested.lean` (unchanged since `d7f2de6`) elaborates with 20 `sorry` warnings, no error and no other warning.
- Pull-request text against the head: 17 + 3 theorems, 20 `sorry`, 40 declarations, the suppliers and the pins agree; the change is punctuation and leaves no sentence of the title or description wrong or incomplete.
- Nothing changed outside the folder; no heading, layer or declaration added, removed or renumbered.

Overlap check: read BorelSummabilityAndResurgence, AsymptoticExpansions, PainleveEquations, SpecialFunctionsHeun, QDifferenceIsomonodromy, TurningPointsAndUniformAiryExpansions; `logSector`, Gevrey asymptotics, `k`-summability and the Euler series: BorelSummabilityAndResurgence; `HasAsymptoticExpansion` and the rank-one second-order theory: AsymptoticExpansions; rank-two family statements: PainleveEquations; general `n`: this roadmap. The change adds no object; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 4 passages (the four Check lines) compared with 0 sources, since the change is punctuation and adds no wording; largest share Loday-Richaud, 31 of 39 mentions; contents not compared again, since the diff adds, removes and reorders no layer. The published volume and Wasow were not read.

Research link: The headline targets are the Malgrange–Sibuya classification and the single-level summability of formal solutions as in Loday-Richaud 2016, with the sectorial lifting that Sabbah 2013 uses for the Riemann–Hilbert correspondence; rests on the README's references and the two texts read.

## Not verifiable

- Loday-Richaud, LNM 2154 (2016): the published text is behind a paywall; the author's 2014 HAL preprint was read in the earlier reviews, with chapters numbered one higher. Page 103 (§§2.1, 2.6) and "the remark after" Theorem 3.5.14 (§3.1) are unverified as locators; their content is in the preprint.
- Wasow, *Linear Turning Point Theory* (1985): paywalled; cited by locator only (untouched by this change).

Automatic checks set aside as false positives: the section comment "Supplier contracts from Mathlib" of `Suggested.lean` was flagged as a header with no declaration under it; it heads the `#check` lines that pin library declarations, which is their permitted use.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators (Loday-Richaud, LNM 2154) was read only in the author's 2014 HAL preprint, whose numbering and section structure differ; wording and arrangement were compared with that preprint, not the published volume.
- **Licence.** The README's "Prior formalization" names the author's repository lean-CKMA (Apache 2.0) and says none of the material is formalized there; the repository was not opened.
- **Scope.** PainleveEquations §4.1 on main owns the rank-two family versions of §§1.3, 2.3–2.6, 4.1–4.2; this roadmap states general `n` and says so in "Not owned here". Whether that split is the wanted one is yours to confirm.
