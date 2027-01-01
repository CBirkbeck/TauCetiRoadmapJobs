# Review of HolomorphicDiscreteSeriesOfUnitaryGroups (pull request #10852 at d771a4d)
Folder: `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `3dfba67`. Accepted. The change restricts the decay bound of 5.4 (a) to natural exponents `0 ≤ c ≤ h`. This removes a false case: at `g = 1`, `c_λ(1) = 1 > 2^c` for every `c < 0`. The bound holds on the new range, and the new text matches the formal statement it is adapted from. Every use of the item, in this roadmap and in its consumers on main, takes a positive exponent, and the `strengthened` classification of 5.4 is right. There is no finding and no small correction. Three format notes on untouched text are carried over from the previous review, none blocking, and nothing is left for a human to decide.

## N01 — Untouched text: README, the overview (lines 73–76) and "Results taken from other roadmaps" (lines 2616–2640): two lists of cited roadmaps are incomplete

The overview names RepresentationTheory/LieGroups only "for Layer 9", but 4.1 also has LieGroups §2.2 on its *Needs:* line (line 1066). "Results taken from other roadmaps" leaves out four citations. The first is DiscreteSeriesCoefficientsAndAutomorphicMetrics §6.8, on the *Needs:* line of 9.8. The second is WeilRepresentationsOnBanachSpacesOfData §§10.3 and 10.7 (d), in 9.9. The third is RowTowerAndRallisIdentities §5.2a, compared in 9.4. The fourth is AdelicUnitaryGroupsAndAlgebraicModularForms §1.1, on the *Needs:* lines of 2.6 and 2.8.

## N02 — Untouched text: README 4.2 (a), line 1086: `LieModule ℂ (Matrix n n ℂ) M` elaborates at the pin only after `LieRing.ofAssociativeRing` is made a local instance

At the pin, `LieRing.ofAssociativeRing` is a `def` (`Mathlib/Algebra/Lie/OfAssociative.lean`), and Mathlib makes it an instance only locally, with `attribute [local instance 100]`. One clause saying this would save an implementer a failed elaboration.

## N03 — Untouched text: README 9.4, line 2329: the *Needs:* line omits 5.3

The route uses `e_λ(x⁻¹)/e_λ(1) = c_λ(x)`, which comes from 5.3 (a) and (c), but the line reads "*Needs:* 5.4, 6.1, 9.3."

## Earlier findings

The previous review of this folder had no finding. It was written for another pull request's head. Its one small correction, C01, was about that pull request's description, so it has no counterpart here. Its format notes N01–N03 are not repaired: this change does not touch the lines they concern. They are carried over above as N01–N03, as remarks on untouched text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 5.4 (a) at main, "every integer `c ≤ h`" | `g = 1`, `c = −1`, any signature and gap | left: `c_λ(1) = 1` (5.3 (a)); right: `‖1‖ = 1`, `(2/1)^{−1} = 1/2` | false at main; the head excludes `c < 0` |
| 5.4 (a) at head, `c = 0` | any `g ∈ G` | right: `(2/‖g‖)^0 = 1`; left: `≤ 1` by the first clause | holds |
| 5.4 (a) at head, `U(1, 1)`, `λ₁ − λ₂ = h = 2`, `g = exp X`, `|x| = 2` | coefficient `cosh(|x|)^{−(h+1)}` (DiscreteSeriesCoefficientsAndAutomorphicMetrics, example after §2.4b) | `‖g‖ = e² ≈ 7.389`; left: `cosh(2)^{−3} ≈ 0.0188`; right: `c = 2`: `0.0733`, `c = 1`: `0.271` | holds |
| Passing from `c = h` to `0 ≤ c < h` | `‖g‖ ≤ 2` and `‖g‖ > 2` | `‖g‖ ≤ 2`: `(2/‖g‖)^c ≥ 1 ≥ |c_λ|`; `‖g‖ > 2`: `(2/‖g‖)^c ≥ (2/‖g‖)^h` | valid for `0 ≤ c ≤ h` only, as the head states |
| `|det a_g| ≥ (‖g‖/2)²` (Method of 5.4) | `U(1, 1)`, `g = exp X`, `|x| = t = 2` | `|det a_g| = cosh² 2 ≈ 14.15`; `(‖g‖/2)² = e⁴/4 ≈ 13.65` | holds |
| 5.4 (a) at head, compact signature (all signs equal), `n = 2` | `G = U(2)`, any `h ∈ ℕ` | `‖g‖ = 1`, right side `2^c ≥ 1 ≥ |c_λ|`; with `c = −1` it would be `1/2 < 1` | holds on `ℕ` |
| 5.4 (a), hypothesis `n ≥ 1` (kept) | `n = 0` | `‖g‖ = 0`, so `2/‖g‖` is undefined; `c_λ = 1` | the hypothesis is needed and stays |
| 5.4 (c), every integer `c ≤ 500n³ + A` (untouched; the description discusses it) | `c = −m < 0`; `‖g‖ ≥ 1` on `G` since `‖g⁻¹‖ = ‖g‖` | `(2/‖g‖)^{−m} = (‖g‖/2)^m ≥ 2^{−m}`, so `C_{f,−m} = 2^m·C_{f,0}` works | true as written; rightly left unchanged |
| 9.7, use of 5.4 (a), line 2416 | `n = 1`, large gap `A`, so the gap is `500 + A` | a natural `d` with `8 < d ≤ 500 + A` exists (`d = 9`) | inside the corrected range |
| SecondMomentsOfPoincareSeries, *Needs:* of the Bessel-cut section (main, lines 809–810) | its reading of 5.4 (a) | "a natural number `c ≤ 500r³ + A`" | agrees with the head |
| [ShortProof] `New.DiscreteSeries.norm_dsCoeff_le_pow`, `Lib/DiscreteSeries/FlenstedJensen/SquareIntegrability` at the pinned commit | its binders | `{h : ℕ} (hg : l.HasGap h) {c : ℕ} (hc : c ≤ h)`, `[Nonempty n]` | the head now states what the formal proof proves |
| Fingerprint record, 5.4 `strengthened` | text at main and at head | the exponent range changes what is required; `editorial` would carry a completion over to another statement | `strengthened` is right; this is not a rewording |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | DiscreteSeriesCoefficientsAndAutomorphicMetrics §2.4a (c), (d) | yes, on main | yes: the bound `exp(−(h/8)·min(d(g)², d(g)/√(2q₀)))` for `h ≥ 120·n·q₀^{3/2}`, and for one vector `h > max(8nq₀, npq + 1)` | a comparison on the Origin line and in the remark after the items, not a need; untouched; the *Needs:* line of 5.4 cites no other roadmap |

- Downstream use: the majorant of SecondMomentsOfPoincareSeries (Bessel-cut section), 3 clauses: gap at least `500r³ + A` → 4.1 (c) (large gap); natural `c` at most the gap → 5.4 (a) at this head; operator norm → Conventions.
- Source locators checked against the text: 0. The change touches no README locator, and the seeded sample falls in no changed or affected passage. The [ShortProof] file of the changed item was read at its pinned commit.
- Library declarations opened: `LieRing.ofAssociativeRing` in `Mathlib/Algebra/Lie/OfAssociative.lean` at the pin (N02).
- Citations of 5.4 resolved on main: AdelicUnitaryGroupsAndAlgebraicModularForms (four places), SecondMomentsOfPoincareSeries (two), NormsOfThetaLiftsAndExchangeIdentities (one), WeilRepresentationsOnBanachSpacesOfData (one, §5.4 (c)). None takes a negative exponent in 5.4 (a), and no open pull request cites 5.4 otherwise.
- Section check: `sections: 0 finding(s) against 3dfba67dd750 (CYCLE, UNRESOLVED and HELD block)`. The content repository's parser reads the needs of 5.4, 9.7, 9.8 and 9.9 as they are written.
- Dependency check: `depcheck: 154 roadmaps, 1088 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at 65:8. The file is unchanged, and its docstring names 5.4 (a) among the headlines that are not statable at the pins.
- Changes outside the folder: none besides the pull request's own record file. All automatic checks passed at this head.
- Filed text: none found.

Overlap check: read PairsOfFramesAtOnePlace, SecondMomentsOfPoincareSeries, RemainingAndMainTermsOfSecondMoments (main) and DiscreteSeriesCoefficientsAndAutomorphicMetrics (main, §2.4a). The only object near the changed item is the decay of the lowest-`K`-type coefficient. DiscreteSeriesCoefficientsAndAutomorphicMetrics §2.4a owns it for the discrete series, with a weaker exponent, and this roadmap owns it for the explicit function `c_λ`, as the remark in 5.4 says. The other three consume 5.4 and state no decay bound of `c_λ` of their own. No open pull request changes this roadmap, drops an id it cites, or defines one it cites.

Source independence: changed passages only. One passage changed (5.4 (a), two lines) and was compared with one source, the [ShortProof] statement and docstring of `norm_dsCoeff_le_pow`. They share only the words the mathematics forces ("natural number `c ≤ h`"). Largest share of pointers: [ShortProof]. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 5.4 bounds Flensted-Jensen's function (Flensted-Jensen 1980; Sun 2007), which 9.3 identifies with the lowest-`K`-type coefficient of the discrete series of `U(p, q)`. The README's stated purpose is the route of [ShortProof] to the Riemann hypothesis for Dirichlet L-functions, where this decay bounds the kernels `e_λ`. This rests on the README's overview and the Origin line of 5.4.

Scope: mainstream mathematics — the change corrects 5.4 (a) and adds no section, target or source. Its Origin sources are Flensted-Jensen, Ann. of Math. 111 (1980), verified in the zbMATH index (DOI 10.2307/1971201), and Sun, Compositio Math. 143 (2007) 201–221, verified on the publisher's page (Cambridge Core).

## Not verifiable

- The Origin sources of 5.4 (Flensted-Jensen 1980; Sun 2007, Thm 1.1) were not opened. The change touches no locator, and the corrected range was checked by computation and against [ShortProof].

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
