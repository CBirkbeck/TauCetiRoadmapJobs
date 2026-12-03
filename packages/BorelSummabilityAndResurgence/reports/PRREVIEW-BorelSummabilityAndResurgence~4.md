# Review of BorelSummabilityAndResurgence (pull request #3489 at 343fdbe)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 33 lines changed since `8f9ca18`, all in the README, and the changes are correct. The previous report had no finding; its one small correction (the change of path in the Cauchy–Heine continuation of §2.6) is repaired, and the supplier contract for Cauchy's theorem now lists §2.6. There is no finding, no small correction and no format note. The printed page and item numbers of the two Springer volumes remain for the human reviewers.

## Previous findings

- none: the previous report (of `8f9ca18`) had no finding. Its other remark at this head:
- C01 (earlier) — repaired: "The change of path in the continuation and the variation are reduced to the scalar theorems as in 2.5 … Cauchy's theorem for `t ↦ ℓ(ϕ(t))/(t − x)` gives the change of path" (lines 278–284); `*Needs:*` and the Tau Ceti contract name `cauchyTheorem_starConvex` for §2.6.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.6 route: change of path and variation of the `E`-valued Cauchy–Heine integral by scalar reduction | `E = ℂ²` with coordinate functionals; residue at `t = x`; endpoint `t = 0` | `ℓ(g_γ(x) − g_γ′(x)) = 0` for all `ℓ` gives equal integrals; `(2πi)⁻¹ · 2πi · Res = ℓ(ϕ(x))`; closed curve truncated at `ε`, flat `ϕ` makes the closing arc `→ 0` | route sound; both cited theorems are scalar (`f : ℂ → ℂ`), as the route now uses them | none |
| Tau Ceti contract: Cauchy's theorem used in §§2.6 and 6.2 | the `*Needs:*` line of 2.6; the `#check` in `Suggested.lean` | `*Needs:*` (lines 290–293) names both theorems; `#check @TauCeti.Contour.cauchyTheorem_starConvex` resolves (line 443) | contract and layer agree | none |
| Prior formalization (bullet on the formal Borel transform removed) | the pin's `TauCeti/RingTheory/PowerSeries/` | no `Borel.lean` at the pin; the README no longer names it; the description says "after the pin (not named in the README)" | README and description consistent | none |

All other statements stand as in the previous review, of `8f9ca18`.

- Source locators checked against the text: 0 new (the diff changes no locator; the seeded sample falls in the changed passages only at the route of §2.6, which cites the proof on pp. 27–29 as before).
- Library declarations opened at the pin: `TauCeti.Contour.cauchyTheorem_starConvex` (`TauCeti/Analysis/Contour/StarConvex.lean`, line 115) and `TauCeti.Contour.classicalResidueTheorem_starConvex` (same file, line 193), both for `f : ℂ → ℂ` on an open star-shaped set with a closed piecewise `C¹` curve.
- Cross-roadmap citations in the changed passages: none.
- Elaboration: `Suggested.lean` (unchanged since `8f9ca18`) elaborates with 23 `sorry` warnings and no error; no `set_option`, no sorried data. No statement changed, so signatures and the one-tactic probe stand as before.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- No file changed outside the roadmap folder. The pull request's title and description describe the head: suppliers unchanged ("Cauchy's theorem and the residue theorem on star-shaped domains, used in §§2.6, 4.3, 6.2"), 44 declarations, 23 theorems.
- Automatic checks: one form hit, set aside below.

Overlap check: read IrregularSingularitiesOfLinearSystems, AsymptoticExpansions, AnalyticCombinatoricsSingularityAnalysis, FractionalCalculusAndMittagLeffler, SpecialFunctionsStruve, SpecialFunctionsAiry (scopes as in the previous review; the change adds no object); `rayLaplace` and its gluing are owned by AsymptoticExpansions §4.3 and consumed here; `logSector`, Gevrey asymptotics, Cauchy–Heine, Ramis–Sibuya and `k`-summability are owned here and consumed by IrregularSingularitiesOfLinearSystems; nothing else shared.

Source independence: changed passages only: 1 passage (the route of §2.6) compared with 1 source (LodayRichaud2016, HAL preprint), none shared; largest share Loday-Richaud, 65 of 77 source mentions; the diff adds, removes or reorders no layer, so the contents comparison stands as before: independent. The printed volumes could not be read.

Research link: The targets are Ramis's `k`-summability, the Martinet–Ramis Tauberian theorems (1989), Balser's decomposition (1992) and Malgrange–Ramis multisummability (1992), which Loday-Richaud (2016) uses for the summability of formal solutions of linear differential equations; Layer 6 is the entry to Écalle's resurgence as in Delabaere (2016). Rests on the README and the Loday-Richaud preprint.

## Not verifiable

- Printed page numbers and item numbers of Loday-Richaud, LNM 2154, and Delabaere, LNM 2155: the publisher's site is paywalled; checked earlier in the authors' HAL deposits only.
- The description's sentence that Tau Ceti has the formal Borel transform after the pin (`TauCeti/RingTheory/PowerSeries/Borel.lean`): the file is absent at the pin, and only the pin was read.

Automatic checks set aside as false positives: the section comment "Supplier contracts" in `Suggested.lean` has no declaration under it because it heads the `#check` lines that pin library declarations, which the form allows.

## Source issues

- **Misprint** in Delabaere2016 (HAL preprint v3) at Theorem 3.2, preprint page 34: the source says the sum set consists of `ω₁ + ω₂` with both `ω₁` and `ω₂` taken in `Ω₁`; it should be `ω₁ ∈ Ω₁`, `ω₂ ∈ Ω₂`; affects nothing.

## For the human reviewers

- **Not tested.** The Springer volumes (LNM 2154, 2155) could not be read. Wording and arrangement were compared with the authors' HAL preprints only; printed pages and item numbers of Loday-Richaud §5.3 are unverified.
- **Licence.** README "Prior formalization" names the author's repository lean-CKMA (Apache 2.0, commit f2c08ab). Its `CKMA/Analysis/Asymptotics/BorelLaplace.lean` shares no declaration name or statement with `Suggested.lean`; the README's description of it is accurate.
