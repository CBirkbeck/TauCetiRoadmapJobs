# Review of BorelSummabilityAndResurgence (pull request #3489 at d7b0179)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the Malgrange–Ramis characterization of §5.3 did not tie the cochain to the series) is repaired, and a full second pass over all 23 Lean statements and the prose targets found no false or unsupported statement. The newly stated first Martinet–Ramis Tauberian theorem agrees with the source, including "the same sum", and carries the uniqueness route of §5.2. There are two small corrections and one format note, none blocking. The printed page and item numbers of the two Springer volumes could not be checked and are left to the human reviewers.

## C01 — The file named for Tau Ceti's formal Borel transform is not in the pinned Tau Ceti

Under "Prior formalization" (README lines 866–868) the text reads "Tau Ceti has a formal Borel transform of power series (`TauCeti/RingTheory/PowerSeries/Borel.lean`)". At the pin (Tau Ceti 2fd255d) the directory `TauCeti/RingTheory/PowerSeries/` has no `Borel.lean`; the file exists on Tau Ceti's main branch, where it defines the Hurwitz (binomial) convolution `TauCeti.hurwitzMul` and the factorial-divided series `TauCeti.ePowerSeries`. A reader who looks for it at the pin finds nothing, and every other library claim of the README is a claim at the pin.

The smallest change: say that the file is in Tau Ceti later than the pin (and, if useful, that its Hurwitz product is the coefficient form of the convolution of §4.1), or drop the sentence.

## C02 — The Ramis–Sibuya route of §2.6 uses a scalar residue theorem for `E`-valued Cauchy–Heine integrals

The route (README lines 276–277) takes "the `E`-valued Cauchy–Heine integrals of the flat differences" and needs their variation `f(x) − f(x e^(2πi)) = ϕ(x)`, which the Cauchy–Heine route obtains from the residue theorem. The supplier named for it, `TauCeti.Contour.classicalResidueTheorem_starConvex`, is stated for `f : ℂ → ℂ` (`TauCeti/Analysis/Contour/StarConvex.lean`, line 193). The reduction is the one §2.5 and §3.2 already spell out: apply each continuous linear functional, which commutes with the integral, and conclude with `SeparatingDual.eq_zero_of_forall_dual_eq_zero`. One sentence saying so closes the route; `ramis_sibuya` itself is unaffected.

## N01 — The two prose targets of §2.1 do not state `α < β` and `ρ > 0`

"Agreement with Poincaré expansions" and the derivative criterion (lines 170–176) conclude something on the sector, and the README's own Check (lines 288–291) notes that for `ρ ≤ 0` there is no proper subsector, so `IsGevreyAsymp` says only that `f` is holomorphic. The Lean-named neighbour `IsGevreyAsymp.isGevrey` carries both hypotheses; the two prose targets would too.

## Questions for the author

- In §5.3 the characterization is stated "for a multi-arc with `k₀ > 1/2`" through "a finite covering of a full turn by sectors". `IsMultiArc` allows `β₀ − α₀ ≥ 2π` also when `k₀ > 1/2`; is the covering then meant on the universal cover (sectors of `logSector` type covering `[α₀, β₀]` and the rest of the turn)? The source treats arcs of the circle or of its cover without separating this case, so I could not decide which reading is intended.

## Verified sound

Earlier findings at this head: R01 repaired ("each asymptotic to `a` on its sector (Poincaré asymptotics suffices …)", lines 621–622); C01 repaired (functional reduction, lines 370–373); C02 repaired (Summary and Downstream consumers both give §§2.1, 2.6, 3.1 and Checks from §§4.3, 4.4, which is what the sibling's README cites); C03 repaired (`c(t) = 3t/2`, line 723); C04 repaired ("with the same sum there", line 612); C05 repaired (`isKSumOn_of_isGevrey_of_isKSumOn` stated); N01 partly (the "not read" notes are gone; removing "after the pin" left the claim of C01 above); N02 and N03 repaired (lines 615, 456).

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `IsGevrey`, `isGevrey_mul_deriv` | `s < 0`; `A ≤ 0`; `2ⁿ`, `1/n!` | `i! j! ≥ n!/2ⁿ`; `A = 0` forces `aₙ = 0`, `n ≥ 1`; square of `1/n!` is `2ⁿ/n!` | true for all real `s` | none |
| 1.1 composition control | `exp(eˣ − 1)`, order `−1` | `B₁₀ = 115975`, `B₁₀^(1/10) = 3.21`, unbounded | `s ≥ 0` needed | none |
| 1.2 radius iff | Euler `k = 1`; `(n!)^(1/2)` at `k = 2, 3` | `(−1)ⁿ⁻¹/n`, `log 1.4 = 0.33647`; ratio tends to `√2`; `n^(n/6)` growth | true, `k > 0` in scope | none |
| 2.1 definitions, `.isGevrey` | `β ≤ α`; `ρ ≤ 0`; `A < 0`; source has `N ≥ 1` only | no proper subsector; odd `N` bound negative; `N = 0` follows from `N = 1` since `\|x\| < ρ′` | consistent with source 1.2.7 | N01 |
| 2.2 `isGevreyAsymp_mul_deriv` | `s = 0`; empty sector | convergent case, product bounded for `\|x\| ≥ 1/(2A)`; `cexp(−ζ) deriv f` holomorphic on open strip | true | none |
| 2.3 zero iff, truncation | Euler, `x = 0.1, 0.05, 0.02` | `N = 3, 7, 18`; errors `1.5633e−3, 4.2050e−7, 6.8822e−17`; bounds `0.0686, 1.73e−3, 2.79e−8` | true; README values confirmed | none |
| 2.5 `watson_lemma`, uniqueness | `W`-map; `K ≤ 0`; opening `π/2`, `k = 1` | `arg W ∈ (−π/2, π/2)`, `\|W\| > ρ^(−k)`; `e^(−100) = 3.7e−44 ≤ 1.95e−31` | matches source (opening exactly `π/k`, global bound) | none |
| 2.6 Cauchy–Heine | source items 1–5 | coefficients `(2πi)⁻¹∫ϕ t^(−n−1)`, variation `ϕ`, Gevrey clause | matches source | C02 |
| 2.6 `ramis_sibuya` | `p = 2`; overlaps `j, j+2`; shifted overlaps | `(α_{j+2}, β_j) ⊂` sector `j+1`; total span `< 4π`, so only one shift by `2π` | true; boundedness replaces the source's expansions | none |
| 3.1 definitions, ramification | `x = t^r` | sum `f(rζ)`, arc `[α/r, β/r]`, width `π/(rk)` | matches source | none |
| 3.2 `kLaplace`, Borel–Laplace | monomial; `δ > π`; `A < 0`; two normalizations at `k = 2, n = 5` | `Γ(1+n/k) e^(nζ)`; entire `ϕ` gives convergent `a`; `0.07612+0.09592i` vs `x⁵ = 0.002136+0.030122i` | true | none |
| 3.2 level-one identities | `ζ = −1 + 1.2i`, `θ = 0, 0.5, 0.3` | `0.1733684400+0.2558426971i` both sides; `0.3550173062−0.1452600220i` both sides | true | none |
| 3.3 Nevanlinna iff | `⇐` from 3.2; Euler `θ = 0, π` | sector `(θ − π/2k − δ′, θ + π/2k + δ′)` contains the closed arc; branch point `−1` on the ray | matches source | none |
| 3.4 first Tauberian | `I₂ = I₁`; `I₂` longer than `π/k₂`; source wording | subarcs of length `π/k₂` each lie in a subarc of `I₁` of length `π/k₁`; sums agree on a sector about `I₂` | true; same `f` as in source | none |
| 3.4 second Tauberian | `S = ∅`; Leroy | free interval of centres has length `π/k₁ − π/k₂ > 0`; Leroy summable only for `\|θ\| < π/4 mod π` | true | none |
| 4.1 `hasSum_minor_mul` | `a = b = (1, 1, 0, …)`; Euler squared | `2 + ξ`; `ξ − ξ² + 5ξ³/6 − 2ξ⁴/3`; `0.228143` at `0.3` | true | none |
| 4.2 `rayLaplace_borelConv` | `A < 0`; numeric at `θ = 0.2` | `0.0244206+0.0129367i` both sides (7 digits by my quadrature) | true | none |
| 4.3 jump across a pole | Euler `θ = π`; orientation against source (1.3) | `0.8503366632i = 2πe^(−2)i`; `−0.3201585918+0.4797639542i` both sides; `E⁺ − E⁻ = 2πi e^(1/x)` | true, sign as in source | none |
| 4.4 Euler | ODE in `z`; formal equation | `E′ = −1 + e^z E`; `(m−1)a_{m−1} + a_m = 0` for `m ≥ 2`; `E(10) = 2.0146` | true | none |
| 4.5 late terms | `c = 1, ω = −1` | `1, −1, 2, −6, 24, −120` equals `eulerCoeff` | true | none |
| 5.1–5.2 `IsMultisum`, uniqueness | induction with the first Tauberian; `r ≠ r′` | `v₀ + ⋯ + v_j` is `k_{j+1}`-summable on arc `j+1`; last sum is the sum of `0`, which is `0` | true | none |
| 5.3 characterization, products | `fᵢ = 0`; common ramification | with "asymptotic to `a`", `fᵢ = 0` forces `a = 0`; `ramify (rm)` of a splitting is a splitting | true as repaired | question |
| 5.4 `rsCoeff`, `ramisSibuya_series` | `n ≤ 8`; `k < 1`, `= 1`, `> 1` | `0, 1, 0, 2, −7, 24, −118, 720, −5046`; odd coefficients `(m−1)!`; `[0, π] ⊆` arc of width `π/k` | true | none |
| 6.1 `IsOmegaContinuable` | `Ω = ∅, {1}, {2}`; source uses the punctured disc | path `3t/2` meets `1` at `t = 2/3`, stays off `2` | matches source | none |
| 6.2 entire convolution | `exp ∗ 1/(1−ξ)`; `1/(1−ξ)` squared | `0.41230` at `0.3`; `−2 log(1−ξ)/(2−ξ) = 0.638532` at `0.4`; residue `2 log(−1) ≠ 0` at `2` | true | none |

- Headline theorems (Summary): Watson uniqueness, Borel–Laplace, Nevanlinna, the Euler series and its jump, the Ramis–Sibuya series, entire germs on continuable germs; all are stated in `Suggested.lean`.
- Source locators checked against the text: 31 in Loday-Richaud and 7 in Delabaere, as statements, in the authors' HAL preprints (all 15 sampled sections; §6.2 has a proof route and no locator).
- Library declarations opened at the pin: 6 files or declarations (`TauCeti.ContinuesAlong`, `TauCeti/Analysis/Complex/Conformal/Continuation/Basic.lean` line 408; the star-shaped Cauchy and residue theorems, `TauCeti/Analysis/Contour/StarConvex.lean` lines 115 and 193; `Monodromy.lean` present; `RingTheory/PowerSeries/Borel.lean` absent); the 17 pinned names of the supplier contracts all elaborate.
- Cross-roadmap citations resolved: AsymptoticExpansions §§1.3–1.6, 3.3, 4.2, 4.3, 10.4, 13.6 on main; the local copies of `rayLaplace` and `rayLaplaceDomain` agree with its `Suggested.lean` lines 166–171; `rayLaplace_differentiableOn_and_eqOn` is at line 175 with `q : ℂ → ℂ`.
- Duplication: no Gevrey, summability or resurgence declaration in the pinned Mathlib or Tau Ceti; none of the 44 declarations has a library match.
- Elaboration: `Suggested.lean` elaborates with 23 `sorry` warnings and no error; `#check @name` on all 44 declarations shows `[CompleteSpace E]` and every stated hypothesis in each signature, nothing changed; no `set_option`, no sorried data.
- One-tactic probe (`rfl`, `simp`, `simp_all`, `infer_instance`, `trivial`): none of the 23 theorems closes.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no change outside the roadmap folder; the description agrees with the head (44 declarations: 19 own definitions, 2 local copies, 23 theorems).

Overlap check: read IrregularSingularitiesOfLinearSystems, AsymptoticExpansions, AnalyticCombinatoricsSingularityAnalysis, FractionalCalculusAndMittagLeffler, SpecialFunctionsBessel, SpecialFunctionsAiry, SpecialFunctionsStruve; `rayLaplace` and its gluing are owned by AsymptoticExpansions §4.3 and consumed here; `logSector`, Gevrey asymptotics, Cauchy–Heine, Ramis–Sibuya and `k`-summability are owned here and consumed by IrregularSingularitiesOfLinearSystems (which says so); nothing else shared.

Source independence: 26 passages compared with 2 sources (HAL preprints), none shared; largest share Loday-Richaud, 65 of 77 source mentions; contents compared with Loday-Richaud: independent (Layer 2 joins its Chapter 1 §§1.2–1.4 with Chapter 5 §§5.1–5.2; Layer 5 takes Chapter 7 in the order 7.5, 7.2–7.3, 7.1; Layers 4 and 6 follow neither book). The printed volumes could not be read.

Research link: The targets are Ramis's `k`-summability, the Martinet–Ramis Tauberian theorems (1989), Balser's decomposition (1992) and Malgrange–Ramis multisummability (1992), which Loday-Richaud (2016) uses for the summability of formal solutions of linear differential equations; Layer 6 is the entry to Écalle's resurgence as in Delabaere (2016). Rests on the README and the Loday-Richaud preprint.

## Not verifiable

- Printed page numbers and item numbers of Loday-Richaud, LNM 2154, and Delabaere, LNM 2155: the publisher's site is paywalled. Statements were checked in the authors' HAL deposits (hal-01011050; hal-01067086v3), where Loday-Richaud's chapters are numbered one higher and the items of §5.3 differently.
- The locators "Definition 5.3.3 (i), p. 148" and "Definition 5.3.6 (i), p. 152" of §1.2: the preprint has the sentence in clause (i) of its definitions of Borel–Laplace summability; the printed numbers could not be read.
- The numerical claims "errors below `10⁻⁵¹`" and "residuals below `10⁻⁴¹`" in the Checks of Layers 3 and 4: recomputed in double precision only (agreement to 10–13 digits).

Automatic checks set aside as false positives: the section comment "Supplier contracts" in `Suggested.lean` has no declaration under it because it heads the `#check` lines that pin library declarations, which the form allows.

## Source issues

- **Misprint** in Delabaere2016 (HAL preprint v3) at Theorem 3.2, preprint page 34: the source says the sum set consists of `ω₁ + ω₂` with both `ω₁` and `ω₂` taken in `Ω₁`; it should be `ω₁ ∈ Ω₁`, `ω₂ ∈ Ω₂`; affects nothing.

## For the human reviewers

- **Not tested.** The Springer volumes (LNM 2154, 2155) could not be read. Wording and arrangement were compared with the authors' HAL preprints only; printed pages and item numbers of Loday-Richaud §5.3 are unverified.
- **Licence.** README "Prior formalization" names the author's repository lean-CKMA (Apache 2.0, commit f2c08ab). Its `CKMA/Analysis/Asymptotics/BorelLaplace.lean` shares no declaration name or statement with `Suggested.lean`; the README's description of it is accurate.
