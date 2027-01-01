# Review of HolomorphicDiscreteSeriesOfUnitaryGroups (pull request #10852 at d771a4d)
Folder: `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `3dfba67`. Accepted. The change restricts the decay bound of 5.4 (a) from every integer `c ≤ h` to every natural number `c ≤ h`; the old range was false (at `g = 1` the bound read `1 ≤ 2^c`, which fails for `c < 0`), the new one follows from the two bounds the item's method gives, and every use of the item in this roadmap and in its consumers on main takes a positive exponent. The `strengthened` record for 5.4 is right and the description agrees with the head. No finding and no small correction; three format notes on untouched text, none blocking; nothing is left for a human to decide.

## N01 — Untouched text: README, the overview (lines 73–76) and "Results taken from other roadmaps" (lines 2616–2640): two lists of cited roadmaps are incomplete

The overview names RepresentationTheory/LieGroups only "for Layer 9", while the *Needs:* line of 4.1 (line 1066) cites LieGroups §2.2. "Results taken from other roadmaps" has no entry for four roadmaps that *Needs:* lines or comparisons cite: DiscreteSeriesCoefficientsAndAutomorphicMetrics §6.8 (9.8, line 2502), WeilRepresentationsOnBanachSpacesOfData §§1.1, 2.1 and §2.2 (d) (8.1 and 9.9, lines 1912 and 2553), AdelicUnitaryGroupsAndAlgebraicModularForms §1.1 (lines 620 and 704) and RowTowerAndRallisIdentities §5.2a (compared in 9.4, line 2326).

## N02 — Untouched text: README 4.2 (a), line 1086: the Lie module structure needs `LieRing.ofAssociativeRing` as a local instance

At the pin `LieRing.ofAssociativeRing` is a `def` in `Mathlib/Algebra/Lie/OfAssociative.lean`, made an instance only locally there (`attribute [local instance 100]`). A clause saying so would save an implementer a failed elaboration.

## N03 — Untouched text: README 9.4, line 2329: the *Needs:* line omits 5.3

The route of (a) uses `e_λ(g⁻¹) = conj e_λ(g)` and `e_λ(x⁻¹)/e_λ(1) = c_λ(x)`, which rest on 5.3 (a) and (c); the line reads "*Needs:* 5.4, 6.1, 9.3."

## Earlier findings

The previous review, of this same head, had no finding and no small correction. Its format notes N01–N03 concern lines this change does not touch; they were checked again and are carried above as remarks on untouched text.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 5.4 (a) at the merge base, "every integer `c ≤ h`" | `g = 1`, `c = −1`, any gap | left `c_λ(1) = 1` (5.3 (a)); right `(2/‖1‖)^{−1} = 1/2` | false at the base; excluded at the head |
| 5.4 (a) at head, `c = 0` | any `g` | right `(2/‖g‖)^0 = 1`; left `≤ 1` by the first clause | holds |
| 5.4 (a) at head, `c = h` | `g = 1` through the Method | `|det a_1| = 1 ≥ (1/2)² = 1/4`; `|c_λ(1)| = 1 ≤ 1^{−h/2} = 1 ≤ 2^h` | consistent |
| Passing from `c = h` to `0 ≤ c < h` | `‖g‖ ≤ 2`; `‖g‖ > 2` | first case `(2/‖g‖)^c ≥ 1 ≥ |c_λ(g)|`; second `2/‖g‖ < 1`, so `(2/‖g‖)^c ≥ (2/‖g‖)^h` | valid exactly for `0 ≤ c ≤ h` |
| 5.4 (a) at head, compact signature | `G = U(n)`, `‖g‖ = 1` | right `2^c ≥ 1` for `c ∈ ℕ`; for `c = −1` it would be `1/2 < |c_λ(1)| = 1` | holds on `ℕ`, fails below |
| Hypothesis `n ≥ 1` (kept) | `n = 0` | `‖g‖ = 0`, `2/‖g‖` has no value | needed; unchanged |
| 5.4 (c), "every integer `c ≤ 500n³ + A`" (untouched; the description says it is left) | `c = −m < 0` | `‖g‖ ≥ 1` as `‖g⁻¹‖ = ‖g‖`; `(2/‖g‖)^{−m} ≥ 2^{−m}`, so `C_f = 2^m·C_{f,0}` works | true as written |
| 5.5 (e), use of (a) | `c > 8n²` | `c ≥ 9 > 0` for `n ≥ 1` | in the corrected range |
| 9.7 route, line 2417 | `d > 8n²`, large gap `A` | gap `500n³ + A ≥ 500 > 8` at `n = 1`; `500n³ > 8n²` for all `n ≥ 1` | a natural `d ≤` gap exists |
| SecondMomentsOfPoincareSeries, *Needs:* of the Bessel-cut section (main, lines 809–810) | its reading of 5.4 (a) | "a natural number `c ≤ 500r³ + A`" | agrees with the head |
| Fingerprint record, 5.4 `strengthened` | text at base and head | the exponent range, a hypothesis of (a), changes; not a rewording | `strengthened` is right |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | DiscreteSeriesCoefficientsAndAutomorphicMetrics §2.4a (c), (d) | yes, on main | yes, as a comparison | on the Origin line and in the remark after the items, untouched; the *Needs:* line of 5.4 cites no other roadmap |

- Downstream use: the majorant used by SecondMomentsOfPoincareSeries (Bessel-cut section), 3 clauses: gap at least `500r³ + A` → 4.1 (c); natural `c` at most the gap → 5.4 (a) at this head; operator norm → Conventions.
- Source locators checked against the text: 0; the change touches no locator and the seeded sample falls in no changed or affected passage.
- Library declarations opened: `LieRing.ofAssociativeRing`, `Mathlib/Algebra/Lie/OfAssociative.lean` at the pin (N02).
- Citations of 5.4 resolved on main: SecondMomentsOfPoincareSeries (two), AdelicUnitaryGroupsAndAlgebraicModularForms (four), WeilRepresentationsOnBanachSpacesOfData (one, §5.4 (c)); none takes a negative exponent in (a).
- Dependency check: `depcheck: 160 roadmaps, 1125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 3dfba67dd750 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` at 65:8; the file is unchanged and its docstring lists 5.4 (a) among the results not stated there. Every automatic check passed at this head.
- Changes outside the folder: none besides the pull request's own fingerprint record. The description's sentences (the counterexample, the three uses, 5.4 (c) left, one section `strengthened`) agree with the head.
- Filed text: none found.

Overlap check: read DiscreteSeriesCoefficientsAndAutomorphicMetrics (§2.4a), SecondMomentsOfPoincareSeries and AdelicUnitaryGroupsAndAlgebraicModularForms on main; PairsOfFramesAtOnePlace and RemainingAndMainTermsOfSecondMoments state no decay bound for `c_λ`. The decay of the lowest-`K`-type coefficient is owned by DiscreteSeriesCoefficientsAndAutomorphicMetrics §2.4a for the discrete series, with a weaker exponent, and by this roadmap for the explicit function `c_λ`, as the remark in 5.4 says; the others consume 5.4. No open pull request changes this roadmap or drops or defines an id it cites.

Source independence: changed passages only: 1 passage compared (5.4 (a), the words "natural number" for "integer"), with 0 sources opened this round; the phrase is forced by the mathematics. Largest share of pointers: [ShortProof]. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 5.4 bounds Flensted-Jensen's function (Flensted-Jensen 1980; Sun 2007), which 9.3 identifies with the lowest-`K`-type coefficient of the discrete series of `U(p, q)`; the README's stated purpose is the route of [ShortProof] to the Riemann hypothesis for Dirichlet L-functions. This rests on the README's overview and the Origin line of 5.4.

Scope: mainstream mathematics — the change corrects 5.4 (a) and adds no section, target or source. Its Origin sources are Flensted-Jensen, Ann. of Math. 111 (1980), verified in the zbMATH index (DOI 10.2307/1971201), and Sun, Compositio Math. 143 (2007) 201–221, verified on the publisher's page (Cambridge Core).

## Not verifiable

- The Origin sources of 5.4 (Flensted-Jensen 1980; Sun 2007, Thm 1.1) and the [ShortProof] statement behind (a) were not opened in this round: the change touches no locator, and the corrected range was checked by computation.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
