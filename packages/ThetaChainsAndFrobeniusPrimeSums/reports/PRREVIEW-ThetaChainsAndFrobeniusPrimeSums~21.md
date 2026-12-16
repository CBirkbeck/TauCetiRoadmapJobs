# Review of ThetaChainsAndFrobeniusPrimeSums (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaChainsAndFrobeniusPrimeSums/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `2eed295`. I checked the corrected spread bound `U_F` of 10.4, which is now exactly the sum of the four brackets in its route, 10.4 (B) (the old constants undercounted them). I also checked its new bound `U_F ≤ C_*(12y + 5)ℰ + 1 ≤ 13C_*yℰ + 1` in the route of 10.5, which holds because the hypotheses of 10.5 force `y ≥ 400`; the conclusion of 10.5 and the headline statements are unchanged. Accepted: there is no finding and no small correction, one format note concerns untouched text, and nothing is left for the human reviewers.

## N01 — Untouched text: 9.1, line 375: the list of known ingredients names Gross, who has no entry in the References

The References give Weyl, Carter–Lusztig and Banaszczyk for 9.1 but not Gross (also named for "Gross's model" in the Conventions, line 110). An entry (Gross, *Algebraic modular forms*, 1999) would let a reader find the source. This is untouched text and belongs in a separate pull request.

## Previous findings

The previous review (of the parent pull request #3027, at `f0da4ff`) raised no finding. Its remarks, against this head:

- C01 (the description did not mention the corrected `U_F` of 10.4): repaired. This description says that in 10.4 "the spread bound `U_F` is the sum of the bounds of its route, `(3 + m/k)` and `3C·m·B₀`; 10.5 bounds it by the same `13C_*yℰ + 1`", and the head agrees (lines 841, 910).
- N01 (the `*Sources:*` lines of 9.1, 9.3, 9.4): not applicable as written. This head has no `*Sources:*` lines, because that text is #3027's. What survives on `main` is the uncited Gross of 9.1, now N01 under "Untouched text".
- N02 and N03 (the `*Needs:*` line and the proof file of 9.4a): not applicable. This head has no section 9.4a.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 10.4, `U_F` (changed) | the four brackets of route (B): 9.1 (d); GTDI §8.23 (a) over `m` steps, two words; §8.23 (b) with 9.4 (c); `𝔏_{u′} ≤ 𝔈₇` | `(2 + m/k) + 1 = 3 + m/k`; `2CmB₀ + CmB₀ = 3CmB₀`; plus `C·A_top·log k + 𝔈₇` | new `U_F` equals the sum; old one short by `C|Φ_top|aLa + 2CmB₀` | none |
| 10.4, old against new | `C = |Φ_top| = a = La = B₀ = 1`, `m = 2`, `k = 4` | new bracket part `3.5 + 6 = 9.5`, old `2.5 + 2 = 4.5` | the old `U_F` did not cover the route's bound; the correction is needed | none |
| 10.4 (B), the 9.1 (d) bracket | `μ_max(M_u) ≤ C|Φ_top|aLa`, `μ(M_{u′}) ≥ −C|Φ_top|aLa(1 + m/k)` | difference `≤ C|Φ_top|aLa(2 + m/k)` | as the route states | none |
| 10.4 (B), the level-prime term | 9.4 (c): `A_V = 2e⁴` | `|log T(u) − log T(u′)| ≤ log 2 + 4 ≈ 4.69 ≤ C·log k` for `k ≥ 3`, `C ≥ 4.27` | covered by `C = C_*` | none |
| 10.5 route, `U_F` bound (changed) | `La ≤ 2y`, `m ≤ k`, `mB₀ ≤ ℰ`, `A_top ≤ 2|Φ_top|a`, `log k ≤ y`, `𝔈₇ ≤ C(2 + 2y)ℰ + 1` | `8Cy + 3C + 2Cy + C(2 + 2y) = C(12y + 5)`, `+1` | as written | none |
| 10.5, `12y + 5 ≤ 13y` | `y = 4`; `y = 5`; the hypothesis `200(1 + C_*)(1 + c_H) ≤ y` | `53 > 52`; `65 = 65`; `y ≥ 400` | needs `y ≥ 5`, which the hypotheses imply | none |
| 10.5 route, after `U_F` | `U_F + b ≤ 13C_*yℰ + 1 + b`; `y = 800`, `C_* = c_H = 1`, `Q = 4` | `≤ 15(1 + C_*)yℰ`; `𝔈₈ ≤ 120Qy²ℰ`; total `y²/200 + 3y³/4 = 3.84·10⁸ ≤ y³ = 5.12·10⁸` | the conclusion `x^{3ε}ℰ` is unchanged | none |
| 10.5 ledger, "largest term `𝔈₈`" (affected) | `U_F ≤ 13C_*yℰ + 1`, `log(1 + x^{c_H}) ≤ (1 + c_H)y` | `𝔈₈ ≍ y²ℰ = x^{2ε}ℰ` | still true | none |
| 10.10 headline, weights (unchanged) | `ω₀ = 3/4`, order `o` | `(1/4)/(1 + (3/4)(o − 1)) = 1/(3o + 1)`; trivial character `1` | agrees with FRRS §1.9 | none |
| 10.10 headline, `G_1` (unchanged) | level `1`: `Σ_{n≤y}Λ(n)/n = log y − γ + o(1)`, `ψ(y) ~ y` | main terms `y(log y − γ) − y − y log y + (1 + γ)y = 0` | normalisation right | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.4 | FrobeniusRestrictedRieszSums §1.1 | yes | yes | defines `ℛ(a, τ, w)` and `𝔐(a, w)` |
| 10.4 | ThetaChainsOnDefiniteUnitaryGroups §2.1 | yes | yes | `La := log(a·rd_E) ≤ 2x^ε`, `B₀`, `N_c` |
| 10.4 | GluedTargetAndDivisionInequality §8.21 | yes | yes | hypothesis `H₀ ≥ μ_max(R_0)` of (b) |
| 10.4 | GluedTargetAndDivisionInequality §8.22 | yes | yes | `C|Φ_top|aLa + C·m(B₀ + N_c)x^{e_Dε}`, `e_D = 1` |
| 10.4 | GluedTargetAndDivisionInequality §8.23 | yes | yes | (a) per step `≤ C·B₀`; (b) words differ by `≤ C(|Φ_top|aLa + mB₀)` |
| 10.4 | GluedTargetAndDivisionInequality §8.24 | yes | yes | (b) discharges §8.21 (b) under `κ_W = 1` |
| 10.5 | FrobeniusRestrictedRieszSums §1.8 | yes | yes | sizes (i)–(iii) of the budget table |
| 10.5 | FrobeniusRestrictedRieszSums §1.9 | yes | yes | hypothesis (i), with `B₀`, `N_c` form, `C = 3` |
| 10.5 | ThetaChainsOnDefiniteUnitaryGroups §2.1 | yes | yes | `B₀ = f·m·b·x^ε`, `N_c = |𝒯|kbx^{2ε}/|A|²` |

- Change: one item (10.4) and one route (10.5), 2 lines; no heading, layer, section or Lean declaration is removed, added or renumbered against the merge base. The record is kept.
- Seeded sample: 10.4 and 10.5 fall in changed text and were checked there. 9.4, 9.5, 10.0–10.3 and 10.6–10.11 are untouched and not affected. Their source locators are links into the formal proof, which this change does not touch.
- Affected text: every mention of `U_F`/`u_F` (lines 29, 278, 544–551, 841–874, 905–911) and the `Suggested.lean` docstring of 10.4/10.5 are still consistent. No other roadmap on `main` or in an open pull request mentions this `U_F`. The other parts of the pull request leave untouched the sections this roadmap cites (BernoulliBoundsForClassGroupEigenspaces §6.17, DiscreteSeriesCoefficientsAndAutomorphicMetrics §8.3).
- Overlap: #3027 changes lines 841 and 910 of this folder identically (its lines 1034, 1118), so the two heads do not conflict here. No open pull request drops an id this roadmap cites.
- Dependency check: `depcheck: 38 roadmaps, 148 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Nothing changes outside the folders the brief names, and the family index files are unchanged.
- Lean: `Suggested.lean` is unchanged. `lake env lean` gives only the two `sorry` warnings (lines 111, 122). The headlines 10.10 and 10.11 are stated, and the docstring names 10.4 and 9.6 as not statable, with the missing carriers.
- Automatic checks: every check passed. The only note was the bare `import Mathlib`, which is not a remark.
- Description: its sentence on 10.4/10.5 matches the head. "No section is added, renumbered or relabelled" holds for this folder.

Overlap check: read GluedTargetAndDivisionInequality, ThetaChainsOnDefiniteUnitaryGroups and FrobeniusRestrictedRieszSums (on main and at #3027), and CongruenceModulesOfThetaLifts (#4629). The changed object `U_F` is this roadmap's own, defined in 10.4, and none of them states it. Nothing is shared.

Source independence: 2 changed passages compared (the definition of `U_F` in 10.4 and the line of the route of 10.5). Both are this roadmap's own arithmetic and cite no source, so no wording is shared (changed passages only). The largest share of locators is [FormalProof], 55 citations. Contents were not compared, because the change adds, removes and reorders no layer.

Research link: Layers 9–10 are the last stage of Alpöge's proof of the Riemann hypothesis for Dirichlet L-functions, announced 20 November 2026 ([Announcement], [FormalProof]). They apply Bost's slope inequality (Bost 1996; Gaudron–Rémond 2014) and Harish-Chandra's formal degrees (1966). This rests on the README's overview and References.

## Not verifiable

- The formal proof's own form of the spread bound (in the declarations named by 10.4's provenance line) was not compared: no local copy, and that line is untouched. The corrected `U_F` follows from the route's own brackets.

## Source issues

- none

## For the human reviewers

- none
