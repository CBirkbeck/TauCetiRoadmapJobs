# Review of BorelSummabilityAndResurgence (pull request #3489 at 8f9ca18)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 46 lines changed since `d7b0179`, and the changes are correct. The previous report had no finding; its two small corrections, its format note and its question about §5.3 are all answered at this head, and the new hypothesis of §5.3 agrees with the source. There is one new small correction (a clause of the new proof-route text in §2.6) and no format note; nothing blocks. The printed page and item numbers of the two Springer volumes remain for the human reviewers.

## C01 — In the Ramis–Sibuya route of §2.6, the continuation of the `E`-valued Cauchy–Heine integral is not a norm estimate

The new sentence (README line 278) reads "The continuation, the expansion and the Gevrey bound are norm estimates of the `E`-valued integrals." The expansion and the Gevrey bound are; the continuation is obtained, as the same paragraph says two sentences earlier, by deforming the segment, and the equality of the integrals over the two paths is Cauchy's theorem for `t ↦ ϕ(t)/(t − x)`. The Tau Ceti statements the roadmap cites for this are scalar: `TauCeti.Contour.cauchyTheorem_starConvex` and `TauCeti.Contour.classicalResidueTheorem_starConvex` are both stated for `f : ℂ → ℂ` (`TauCeti/Analysis/Contour/StarConvex.lean`, lines 107, 115 and 193). An implementer reading the sentence would look for an `E`-valued change of path that the suppliers do not give.

The reduction the paragraph already uses for the variation covers it: apply `ℓ`, which commutes with both integrals, use the scalar theorem, and conclude with `SeparatingDual.eq_zero_of_forall_dual_eq_zero`. The smallest change is to move "the continuation" from the first sentence to the second ("The change of path in the continuation and the variation are reduced to the scalar theorems as in 2.5 …"). `ramis_sibuya` itself is unaffected.

## Previous findings

- none: the previous report (of `d7b0179`) had no finding. Its other remarks at this head:
- C01 (earlier) — repaired: "Formalized in Tau Ceti, outside the pinned revision, and named here only: the formal Borel transform of power series" (lines 875–877); no file of the pin is named.
- C02 (earlier) — repaired: "each continuous linear functional `ℓ` commutes with the integral (`ContinuousLinearMap.intervalIntegral_comp_comm`) … `SeparatingDual.eq_zero_of_forall_dual_eq_zero` gives the variation of `gⱼ`" (lines 279–283); see C01 above for one clause.
- N01 (earlier) — repaired: both prose targets of §2.1 now begin "for `α < β` and `ρ > 0`" (lines 170, 174).
- Question on §5.3 (earlier) — answered: "for a multi-arc with `k₀ > 1/2` and `β₀ − α₀ < 2π` (arcs of the circle, as in the source …)" (lines 626–627).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 Poincaré agreement, derivative criterion (hypotheses added) | `ρ ≤ 0`; `β ≤ α`; fixed `N` | `ρ = 0`: no proper subsector, defining bound empty; `β ≤ α`: sector empty; fixed `N`: remainder `≤ C Aᴺ (N!)ˢ |x|ᴺ = o(|x|ᴺ⁻¹)` | true with `α < β`, `ρ > 0`, as `IsGevreyAsymp.isGevrey` | none |
| 2.6 route: variation of `E`-valued Cauchy–Heine integral | `E = ℂ²`, coordinate functionals; integrability on `]0, x₀]`; `x` on the segment | `ℓ(g(x) − g(x e^(2πi)) − ϕ(x)) = 0` for all `ℓ` gives equality; integrand bounded near `t = 0` (flat `ϕ`, `x ≠ 0`) so interval integrable; needs `CompleteSpace E`, present in `ramis_sibuya` | route sound for the variation; change of path also needs the reduction | C01 |
| 5.3 characterization (hypothesis `β₀ − α₀ < 2π` added) | `k₀ = 1`; `k₀ = 0.6`; `k₀ = 1/2`; source's standing assumption | admissible lengths `[π, 2π)`; `[5.236, 6.283)`; at `1/2` empty (`2π ≤ · < 2π`), consistent with strict `k₀ > 1/2`; source assumes `k > 1/2` so arcs are proper arcs of the circle | consistent, supported by the source | none |
| Prior formalization: Hurwitz product | `bₙ = aₙ/n!` | `∑ aᵢ/i! · cⱼ/j! = (1/n!) ∑ C(n,i) aᵢ cⱼ` | true | none |

All other statements stand as in the previous review, of `d7b0179`.

- Source locators checked against the text: 1 (the standing assumption of the Malgrange–Ramis approach and the multi-arc definition, LodayRichaud2016 lines 7155–7162 and 7277–7278 of the HAL preprint, there numbered Definition 8.2.9 and §8.3; and Theorem 8.5.3, line 7720, "Assume `k₁ > 1/2`"). The seeded sample falls in the changed passages only at 2.1, 2.6 and 5.3.
- Library declarations opened at the pin: `ContinuousLinearMap.intervalIntegral_comp_comm` (`Mathlib/MeasureTheory/Integral/IntervalIntegral/Basic.lean`, line 866; needs `CompleteSpace E`, `CompleteSpace F` and interval integrability); `SeparatingDual.eq_zero_of_forall_dual_eq_zero` (`Mathlib/Analysis/LocallyConvex/SeparatingDual.lean`, line 92); `TauCeti.Contour.cauchyTheorem_starConvex` and `classicalResidueTheorem_starConvex` (`TauCeti/Analysis/Contour/StarConvex.lean`, lines 115, 193, scalar); `TauCeti/RingTheory/PowerSeries/` at the pin has no `Borel.lean`, as the README now says.
- Cross-roadmap citations in the changed passages: AsymptoticExpansions §1.3 (unchanged, on main).
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and no error; the added `#check @ContinuousLinearMap.intervalIntegral_comp_comm` resolves. No statement changed, so signatures and the one-tactic probe stand as before; no `set_option`, no sorried data.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- No file changed outside the roadmap folder. The pull request's title and description still describe the head (no supplier added: the new Mathlib lemma falls under the Mathlib supplier already listed; 44 declarations, 23 theorems).
- Automatic checks: one form hit, set aside below.

Overlap check: read IrregularSingularitiesOfLinearSystems, AsymptoticExpansions, AnalyticCombinatoricsSingularityAnalysis, FractionalCalculusAndMittagLeffler, SpecialFunctionsStruve, SpecialFunctionsAiry (scopes as in the previous review; the change adds no object); `rayLaplace` and its gluing are owned by AsymptoticExpansions §4.3 and consumed here; `logSector`, Gevrey asymptotics, Cauchy–Heine, Ramis–Sibuya and `k`-summability are owned here and consumed by IrregularSingularitiesOfLinearSystems; nothing else shared.

Source independence: changed passages only: 3 passages compared with 1 source (LodayRichaud2016, HAL preprint), none shared; largest share Loday-Richaud, 65 of 77 source mentions; the diff adds, removes or reorders no layer, so the contents comparison stands as before: independent. The printed volumes could not be read.

Research link: The targets are Ramis's `k`-summability, the Martinet–Ramis Tauberian theorems (1989), Balser's decomposition (1992) and Malgrange–Ramis multisummability (1992), which Loday-Richaud (2016) uses for the summability of formal solutions of linear differential equations; Layer 6 is the entry to Écalle's resurgence as in Delabaere (2016). Rests on the README and the Loday-Richaud preprint.

## Not verifiable

- Printed page numbers and item numbers of Loday-Richaud, LNM 2154, and Delabaere, LNM 2155: the publisher's site is paywalled. The changed passage of §5.3 was checked in the author's HAL deposit (hal-01011050), where the chapters are numbered one higher.
- That the formal Borel transform is in Tau Ceti after the pin: only the pin was read in this round (the file is absent there); the previous review read it on Tau Ceti's main branch.

Automatic checks set aside as false positives: the section comment "Supplier contracts" in `Suggested.lean` has no declaration under it because it heads the `#check` lines that pin library declarations, which the form allows.

## Source issues

- **Misprint** in Delabaere2016 (HAL preprint v3) at Theorem 3.2, preprint page 34: the source says the sum set consists of `ω₁ + ω₂` with both `ω₁` and `ω₂` taken in `Ω₁`; it should be `ω₁ ∈ Ω₁`, `ω₂ ∈ Ω₂`; affects nothing.

## For the human reviewers

- **Not tested.** The Springer volumes (LNM 2154, 2155) could not be read. Wording and arrangement were compared with the authors' HAL preprints only; printed pages and item numbers of Loday-Richaud §5.3 are unverified.
- **Licence.** README "Prior formalization" names the author's repository lean-CKMA (Apache 2.0, commit f2c08ab). Its `CKMA/Analysis/Asymptotics/BorelLaplace.lean` shares no declaration name or statement with `Suggested.lean`; the README's description of it is accurate.
