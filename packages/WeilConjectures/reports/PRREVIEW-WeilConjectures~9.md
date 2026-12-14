# Review of WeilConjectures (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed sentence, in the Tau Ceti paragraph of the supplier contracts (README line 2030), cites the genus-one zeta milestone as EllipticCurves §3.5 instead of EllipticCurves Layer 3; §3.5 is created by this pull request's division of that layer and, at this head, states the count identity, the trace recurrence, rationality, the functional equation in `ℚ(T)` and the Riemann hypothesis that the eleven listed Tau Ceti declarations realise. Accepted: no finding, no small correction, no format note, and nothing left for a human to decide. Also checked: the four untouched citations of EllipticCurves Layer 3, the pull request's text, the automatic checks, the dependency check and the elaboration.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| Changed sentence → EllipticCurves §3.5 (ii), trace recurrence (`frobeniusPowTrace_add_two`) | `y² = x³ − x` over `𝔽₅` | affine points 1+1+2+2+1 = 7, plus ∞ = 8, `a = −2`; `t₂ = (−2)(−2) − 5·2 = −6`; `N₂ = 25 + 1 + 6 = 32` | agree |
| §3.5 (i), count identity (`coeff_finrank_logOf_zetaFunction`, `frobeniusPowTrace_finrank`) | `y² = x³ − x` over `𝔽₃` | 3 affine points plus ∞ = 4, `a = 0`; `t₂ = 0 − 3·2 = −6`; `N₂ = 9 + 1 + 6 = 16 = #E[4]` | agrees with §3.5's Check |
| §3.5 functional equation (`mobiusAutOf_zetaRatFunc`) | `(1+2T+5T²)/((1−T)(1−5T))`, `T ↦ 1/(5T)` | numerator → `(5T²+2T+1)/(5T²)`; denominator → `(5T−1)(T−1)/(5T²)`; ratio unchanged | invariant |
| §3.5 Riemann hypothesis | roots of `1 + 2T + 5T²` | `T = (−1 ± 2i)/5`, `|T|² = 5/25 = 1/5` | `|T| = 5^(−1/2)` |
| §5.19 (affected: cites EllipticCurves Layer 3), point-count convention | same curve over `𝔽₅`, affine-only count | with ∞: `N₁ = 8`, `a = −2`; affine only: 7, first log coefficient 7 ≠ 8 | the convention Check is true |
| `functional_equation_of_smooth_proper` (headline, WC.6) | `ℙ¹/𝔽₃`, `d = 1`, `χ = 2` | `Z(1/(3T)) = 3T²/((3T−1)(T−1)) = 3T²·Z`; `Δ = 3` fits, `Δ = −3` gives `−3T²Z` | holds, Δ = 3 |
| `weilConjectures_smooth_proper` (headline, WC.7) | elliptic curve over `𝔽₅` above | `P = (1−T, 1+2T+5T², 1−5T)`; root moduli `1`, `5^(−1/2)`, `5⁻¹` | holds |
| `normalized_integral_zeta_presentation` (headline, WC.1) | `𝔸¹/𝔽_q` | `N_r = q^r`, `Z = 1/(1 − qT)`; `U = 1`, `V = 1 − qT`, constant terms 1, coprime | holds |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Exact supplier contracts, Tau Ceti paragraph (changed line 2030) | EllipticCurves §3.5 | yes, at this head (`#### 3.5 The zeta function of E/𝔽_q`); on main Layer 3 has no sections | yes: (i) count identity, (ii) trace sequence `t₀ = 2`, `t₁ = a_q` with its recurrence, (iii) rationality, the functional equation for the rational function, RH | added by this pull request, which divides EllipticCurves Layer 3 into §§3.1–3.6 |
| §5.19 *Needs:* (line 980, untouched, affected) | EllipticCurves Layer 3 | yes | yes: a layer citation reaches every section | — |
| WC.5 Dependencies (line 1172, untouched, affected) | EllipticCurves Layer 3 | yes | yes | — |
| Scope and ownership (line 1934, untouched, affected) | EllipticCurves Layer 3 | yes | yes: Hasse and zeta span §§3.4–3.5 | rightly a layer citation |
| Supplier table row (line 1989, untouched, affected) | EllipticCurves Layer 3 | yes | yes | rightly a layer citation |

Overlap check: read CurvesOverFiniteFields, WeightsInEtaleCohomology, MotivicStructuresInModuliOfCurves; nothing shared. The other open pull request that changes this roadmap (#5417) merges cleanly with this one.

Source independence: changed passages only; the one changed sentence cites no source and restates no source's text, so 0 passages compared with 0 sources. Largest share: Deligne (Weil I, Weil II, SGA 4½), about 77 of about 150 locator mentions by a rough count. Arrangement not compared: no layer added, removed or reordered.

Research link: WC.7's headline is Deligne's theorem (Weil I, 1974; Weil II, 1980); WC.5's polynomial-count criteria are tools of Bergström–Faber–Payne (2024) for moduli of stable curves, consumed by MotivicStructuresInModuliOfCurves. Rests on the README's References and that consumer's README.

- Previous review: accepted with no finding, so nothing to re-check. Since the head it read, this folder is unchanged; EllipticCurves §3.5 changed only in its *Needs:* line (§1.12 added), which leaves what this roadmap cites as it was.
- Seeded sample: none of the fifteen targets lies in the changed sentence or in text it affects, so no source locator was rechecked; the README flags no locator as unverified.
- Library declarations confirmed at the Tau Ceti pin: 11, in `TauCeti.AlgebraicGeometry.EllipticCurve.Isogeny.Frobenius.Zeta` (8) and `…Frobenius.PowTrace` (3).
- Cross-roadmap citations resolved: 5 (EllipticCurves §3.5 once, Layer 3 four times), at this head.
- Automatic checks: all pass. Dependency check: `depcheck: 29 roadmaps, 132 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean TauCetiRoadmap/WeilConjectures/Suggested.lean` gives six `declaration uses sorry` warnings (lines 70, 80, 94, 105, 122, 145) and nothing else; the file is unchanged since the merge base, and the elaborated signatures show no lost binder.
- Pull request text: the description's sentence that citations naming a single section's object now name that section covers this folder's one change; "EllipticCurves: 3 → 6" matches §§3.1–3.6 at this head. All 87 changed files are READMEs of folders the pull request owns.
- Downstream use: not required for a review of the change; no statement changed.

## Not verifiable

- None: no locator lies in the changed or affected text.

## Source issues

- none

## For the human reviewers

- none
