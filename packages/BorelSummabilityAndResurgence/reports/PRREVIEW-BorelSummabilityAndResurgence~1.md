# Review of BorelSummabilityAndResurgence (pull request #3489 at a708807)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the Malgrange–Ramis characterization of §5.3 never ties the cochain `fᵢ` to the series `a`, so as written it makes every series multisummable. All 22 Lean statements and the other prose targets survived the adversarial pass, and the sampled statements agree with the sources as read in their HAL preprints. There are five small corrections and three format notes, none blocking. The printed page and item numbers of the two Springer volumes could not be checked and are left to the human reviewers.

## R01 (P2) — The Malgrange–Ramis characterization of §5.3 has no condition relating the functions `fᵢ` to the series `a`, so its right-hand side holds for every series

An implementer who states this target as written gets a false theorem. In §5.3 (README lines 614–620) the equivalence reads "`a` has a multisum `F` exactly when there is a finite covering of a full turn by sectors and holomorphic functions `fᵢ` on them, bounded on proper subsectors, every consecutive difference exponentially flat of order `k₀`, …". The right-hand side does not mention `a`. Take `fᵢ = 0` on any covering: every hypothesis holds (all differences are `0`), so the statement gives a multisum to every `a`. That includes `aₙ = (n!)²`, which is not Gevrey of order `1/k₀` and so cannot split as `IsMultisum` requires (§2.1, Proposition 1.2.10), and the Ramis–Sibuya series on a multi-arc whose first arc contains `[π/2, 3π/2]`, which the last Check of Layer 5 (line 672) says is not multisummable.

The source has the missing condition: in the definition the README cites, every component of the sum is asymptotic to the series (the last clause of the multisummability definition 7.2.10, and "asymptotic to" in Remark 7.2.11; read in the HAL preprint as 8.2.10 and 8.2.11). The smallest repair is one clause: "…holomorphic functions `fᵢ` on them, each asymptotic to `a` on its sector, bounded on proper subsectors, …". Poincaré asymptotics is enough, since the Gevrey order `1/k₀` then follows from §2.6. With that clause "bounded on proper subsectors" is implied and may stay or go.

## C01 — The gluing step of §3.2 applies a scalar theorem to a vector-valued function

The proof route of §3.2 (lines 363–369) sets `q(t) = ϕ(t^(1/k))` and invokes AsymptoticExpansions' `rayLaplace_differentiableOn_and_eqOn`. That theorem and `rayLaplace` take `q : ℂ → ℂ` (AsymptoticExpansions `Suggested.lean`, lines 166 and 175), while `exists_isGevreyAsymp_kLaplace` has `ϕ : ℂ → E`. The route therefore needs the reduction that §2.5 states for Watson's lemma: apply each continuous linear functional (it commutes with the Bochner integral where that converges) and conclude with `SeparatingDual.eq_zero_of_forall_dual_eq_zero`. One sentence saying so closes the route.

## C02 — The Summary and "Downstream consumers" give different lists of what the sibling roadmap consumes

The Summary (lines 31–32) says the sibling roadmap on irregular singularities "consumes §§2.1, 2.4, 2.6, 3.1, 5.1 and 5.3". "Downstream consumers" (lines 732–735) says §2.1, §2.6 and §3.1, with §§4.3–4.4 in Checks. At its head the sibling cites §§2.1, 2.6, 3.1, 4.3, 4.4, and §5.3 only in its own Beyond section; it never cites §2.4 or §5.1. Use one list in both places.

## C03 — The path in the fourth Check of Layer 6 is not a path in `ℂ \ Ω`

The Check (lines 715–716) shows that `1/(1 − ξ)` is not `{2}`-continuable with the path `c(t) = 2t`, which "avoids `2` until its end". The definition quantifies over paths with `c(t) ∉ Ω` for every `t ∈ [0, 1]`, and `c(1) = 2 ∈ Ω`, so this path is not tested. The conclusion is true; `c(t) = 3t/2` passes through `1` at `t = 2/3`, stays off `2`, and is a valid witness.

## C04 — The uniqueness route of §5.2 says the two sums agree on the larger arc

The route (lines 606–608) reads "3.4 makes it `k₁`-summable on the arc of level `1`, with the same sum on the arc of level `0`". The first Tauberian theorem of §3.4 gives agreement on the smaller arc ("with the same sum there", line 405); the `k₁`-sum is only defined near the arc of level `1`. The induction uses exactly that, so "with the same sum there" is the correct wording. With it the route is sound: I checked that it ends with the `k_ν`-sum of the zero series, which is `0` by §2.5.

## C05 — The first Martinet–Ramis Tauberian theorem is statable with the file's own definitions, and only its corollary is stated

`Suggested.lean` states the second Tauberian theorem, which §3.4 derives from the first, but not the first (lines 403–405). The first is what §5.2 and §5.4 use, including its clause that the two sums agree. With `IsGevrey` and `IsKSumOn` it is a few lines: from `0 < k₁ < k₂`, `α₁ ≤ α₂`, `β₂ ≤ β₁`, `π / k₂ ≤ β₂ − α₂`, `IsGevrey (1 / k₂) a` and `IsKSumOn k₁ α₁ β₁ a f`, conclude `IsKSumOn k₂ α₂ β₂ a f`. The author would decide whether it belongs in the file; the module docstring already names it as not stated.

## N01 — Four sentences describe a state of work rather than the mathematics

Lines 764 and 856 say what Tau Ceti contains "after the pin" (at the pin there is no `TauCeti/RingTheory/PowerSeries/Borel.lean` and no asymptotic-expansion predicate, so neither sentence can be checked there). Line 770 and the References (lines 882–889) say "not read" and "Not available". A reader a year on gains nothing from these; "cited by title" alone carries the information.

## N02 — The *Needs:* line of §5.2 omits §3.1

The route passes to a common ramification, which is the ramification statement of §3.1 (line 336); line 610 lists 2.5, 3.4 and 5.1 only.

## N03 — The Dependencies line of Layer 3 omits AsymptoticExpansions §4.3

Line 451 lists Layers 1–2, Tau Ceti and Mathlib; the *Needs:* line of §3.2 (line 374) consumes AsymptoticExpansions §4.3.

## Questions for the author

- §1.2 cites "the remark after Definition 5.3.1, p. 145" and "Definition 5.3.5, p. 151" for "Gevrey of order `1/k` exactly when the Borel series converges". In the HAL preprint that sentence is clause (i) of the two definitions of Borel–Laplace summability (preprint 6.3.4 and 6.3.6), not in or after the definitions of the transforms (6.3.1, 6.3.5). Does the printed volume have it where cited, or should the locators be Definitions 5.3.4 and 5.3.6? I could not read the printed volume.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `IsGevrey`, `isGevrey_mul_deriv` | `s < 0`; `A < 0`; `C < 0`; `2ⁿ`, `1/n!` | `(i!j!)^s ≤ (n!)^s 2^(n\|s\|)`; `(n+1)^(1+s) ≤ Bⁿ`; `A<0` forces odd terms `0`; `C<0` fails at `n=0` | true for all real `s` | none |
| 1.1 composition control | `exp(eˣ−1)`, order `−1` | `B₁₀^(1/10)=3.21`, `B₂₀^(1/20)=4.85`, unbounded | `s ≥ 0` needed | none |
| 1.2 `isGevrey_iff_radius_borelTransform_pos` | Euler at `k=1`; `(n!)^(1/2)` at `k=2,3` | `log 1.4 = 0.3364722`; roots `1.3836, 1.3964, 1.4041` and `2.302, 2.602, 2.934` | true, `k>0` in scope | none |
| 2.1 `IsGevreyAsymp`, `IsExpFlat`, `.isGevrey` | `β ≤ α`; `ρ ≤ 0`; `A ≤ 0`; `N = 0` | no proper subsector, predicate reduces to holomorphy; `‖aₙ‖ ≤ C Aᴺ (N!)^s (1 + A r (N+1)^s)` | `α<β`, `ρ>0` present where needed | none |
| 2.2 `isGevreyAsymp_mul_deriv` | degenerate sector; `s = 0` | conclusion vacuous with hypothesis; `d/dx = e^(−ζ) d/dζ` | true | none |
| 2.3 zero iff, optimal truncation | Euler, `B = e`, `x = 0.1, 0.05, 0.02` | `N = 3, 7, 18`; errors `1.563e−3, 4.205e−7, ≈6.6e−17`; bounds `0.0686, 1.73e−3, 2.79e−8` | true; `N=0` case gives `C e` | none |
| 2.4 `exists_isGevreyAsymp` | opening `= π/k`; opening `π+2ε` for Euler | source has `\|Δ\| ≤ π/k`, finite radius; control fails by the jump `2πi e^(1/x)` | matches source | none |
| 2.5 `watson_lemma`, uniqueness | `exp(−1/x)` on `\|arg\|<π/4` and `<π/2`; `K<0` | `\|W\|>ρ^(−k)`, `arg W ∈ (−π/2, π/2)`; `e^(−100)=3.7e−44 ≤ 1.95e−31` | matches source (opening exactly `π/k`, global bound) | none |
| 2.6 `ramis_sibuya` | `p=2`; triple overlaps; shifted overlaps `i+2π` vs `j`; `fⱼ = 1/x` | derived differences are sums of given flat ones on contained arcs; `β_{p−1} < α₀+4π`; unbounded control fails | true for all `k>0`; boundedness needed | none |
| 2.6 Cauchy–Heine | source items 1–5 | coefficients `(2πi)⁻¹∫ϕ t^(−n−1)`, variation `ϕ`, Gevrey part | matches source | none |
| 3.1 definitions, ramification | `x = t^r` | `g(ζ) = f(rζ)`; arc `(β−α)/r ≥ π/(rk)`; `((rN)!)^(1/(rk)) ≤ B^N (N!)^(1/k)` | consistent with `IsMultisum` | none |
| 3.2 `kLaplace`, Borel–Laplace | monomial; L-R normalization at `k=2,n=5`; `A<0`; `δ>π` | `Γ(1+n/k) e^(nζ)`; `x³ = 0.0761+0.0959i`, `x⁵ = 0.00214+0.0301i`; entire `ϕ` forces convergent `a` | true | C01 |
| 3.3 `isKSummable_iff_isKBorelSummable` | Euler `θ=0`, `θ=π`; convergent `a`; `k<1/2` | arc length exactly `π/k`; `log(1+ξ)` holomorphic on right half-plane | matches source equivalence | none |
| 3.4 second Tauberian | `S = ∅`; `k₁ ≤ 1/2`; Leroy | summability is `2π`-periodic in `θ`; glued sum single-valued by Watson; Leroy summable only for `\|θ\|<π/4 mod π` | true | C05 |
| 4.1 `hasSum_minor_mul` | `a=b=(1,1,0,…)`; Euler squared | `2 + ξ`; `ξ − ξ² + 5ξ³/6 − 2ξ⁴/3`; `0.2281428` both sides | true | none |
| 4.2 `rayLaplace_borelConv` | `A<0`; `δ>π`; numeric | domain star-shaped; `0.0244206+0.0129367i` both sides | true | none |
| 4.3 jump across a pole | Euler `θ=π`; orientation; arc decay | `2πe^(−2)=0.850337`; `−0.3201586+0.4797640i`; `cos` concave between endpoints since `2ε<π` | true, sign as stated | none |
| 4.4 Euler series and equation | `z`-form of the equation; direction `π` | `E′(z) = −1 + e^z E`, so `E − e^(−z)E′ = e^(−z)`; overlaps of opening `π+η` force `f₊=f₋` | true | none |
| 4.5 late terms | `c=1, ω=−1` | `1, −1, 2, −6, 24, −120` equals `eulerCoeff` | true | none |
| 5.1–5.2 `IsMultisum`, uniqueness | route by first Tauberian; different `r, r′` | `v₀+…+v_j` is `k_{j+1}`-summable on arc `j+1`; final sum of `0` is `0` | true | C04, N02 |
| 5.3 characterization | `fᵢ = 0` | right side holds for every `a` | false as written | R01 |
| 5.3 `IsMultisum.mul` | common ramification `R`; `R k₀ > 1/2` | source: algebra (7.2.14) plus equivalence (7.5.3) | true | none |
| 5.4 `rsCoeff`, `ramisSibuya_series` | `n ≤ 8`; operator to degree 30; `k<1`, `=1`, `>1` | `0,1,0,2,−7,24,−118,720,−5046`; `0,4,2,10,−3,0,…`; Leroy `= ramify 2 eulerCoeff` | true | none |
| 6.1 `IsOmegaContinuable` | `Ω=∅`, `{1}`, `{1/2}`, `{2}` | source asks punctured disc disjoint from `Ω`; `c(1)=2 ∈ Ω` | matches source | C03 |
| 6.2 entire convolution | `exp ∗ 1/(1−ξ)`; `1/(1−ξ)` squared | `0.4122704`; `−2 log(1−ξ)/(2−ξ) = 0.638532` at `0.4`; residue at `2` nonzero | true | none |

- Headline theorems (Summary): Watson uniqueness, Borel–Laplace and Nevanlinna, Euler summability and the jump, Ramis–Sibuya multisummability, entire germs on continuable germs: all stated in `Suggested.lean`.
- Source locators checked against the text: 44 in Loday-Richaud and 7 in Delabaere, as statements, in the HAL preprints.
- Library declarations opened at the pin: 17 (the 13 Mathlib and 4 Tau Ceti names of the supplier contracts all resolve; `TauCeti.ContinuesAlong` at `TauCeti/Analysis/Complex/Conformal/Continuation/Basic.lean` line 408; the two star-shaped theorems at `TauCeti/Analysis/Contour/StarConvex.lean` lines 115 and 193).
- Cross-roadmap citations resolved: AsymptoticExpansions §§1.3–1.6, 3.3, 4.2, 4.3, 10.4, 13.6 on main; the local copies of `rayLaplace` and `rayLaplaceDomain` agree with its `Suggested.lean` lines 166–171 token for token.
- Duplication: no Gevrey, Borel-summation or resurgence declaration in the pinned Mathlib or Tau Ceti; none of the 43 declarations has a library match.
- Elaboration: `Suggested.lean` elaborates with 22 `sorry` warnings and no error; `#check @name` on all declarations shows `[CompleteSpace E]` and every stated hypothesis in each signature; no `set_option`, no sorried data.
- One-tactic probe (`simp`, `rfl`, `simp_all`): none of the 22 theorems closes.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no change outside the roadmap folder.

Overlap check: read IrregularSingularitiesOfLinearSystems, AsymptoticExpansions, AnalyticCombinatoricsSingularityAnalysis, FractionalCalculusAndMittagLeffler, SpecialFunctionsAiry; `rayLaplace` and its gluing are owned by AsymptoticExpansions §4.3 and consumed here; `logSector` is owned here and copied by IrregularSingularitiesOfLinearSystems; nothing else shared.

Source independence: 24 passages compared with 2 sources (HAL preprints), none shared; largest share Loday-Richaud, 64 of 75 source mentions; contents compared with Loday-Richaud: independent (Layer 2 joins its Chapter 1 §§1.2–1.4 with Chapter 5 §§5.1–5.2; Layer 5 takes Chapter 7 as 7.5, 7.2–7.3, 7.1). The printed volumes could not be read.

Research link: The targets are Ramis's `k`-summability, the Martinet–Ramis Tauberian theorems (1989), Balser's decomposition (1992) and Malgrange–Ramis multisummability (1992), which Loday-Richaud (2016) uses for the summability of formal solutions of linear differential equations; Layer 6 is the entry to Écalle's resurgence as in Delabaere (2016). Rests on the README and the Loday-Richaud preprint.

## Not verifiable

- Printed page numbers and item numbers of Loday-Richaud, LNM 2154, and Delabaere, LNM 2155: both are behind the publisher's paywall. Statements were checked in the authors' HAL deposits (hal-01011050; hal-01067086v3), where Loday-Richaud's chapters are numbered one higher and items of §5.3 are numbered differently.
- The numerical claims "errors below `10⁻⁵¹`" and "residuals below `10⁻⁴¹`" in the Checks of Layers 3 and 4: recomputed in double precision only (agreement to 15 digits).
- The statement about lean-CKMA under "Prior formalization": the repository was not opened.

Automatic checks set aside as false positives: the section comment "Supplier contracts" in `Suggested.lean` has no declaration under it because it heads the `#check` lines that pin library declarations, which the form allows.

## Source issues

- **Misprint** in Delabaere2016 (HAL preprint v3) at Theorem 3.2, preprint page 34: the source says the sum set consists of `ω₁ + ω₂` with both `ω₁` and `ω₂` taken in `Ω₁`; it should be `ω₁ ∈ Ω₁`, `ω₂ ∈ Ω₂`; affects nothing.

## For the human reviewers

- **Not tested.** The Springer volumes (LNM 2154, 2155) could not be read. Wording and arrangement were compared with the authors' HAL preprints only; printed pages and item numbers of §5.3 of Loday-Richaud are unverified.
- **Licence.** README "Prior formalization" names the author's repository lean-CKMA (Apache 2.0, commit f2c08ab) and says it has no Lean formalization of these results; I did not open it.
