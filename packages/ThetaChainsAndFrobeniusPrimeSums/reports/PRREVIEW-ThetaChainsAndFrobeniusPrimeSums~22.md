# Review of ThetaChainsAndFrobeniusPrimeSums (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaChainsAndFrobeniusPrimeSums/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `2eed295`. I recomputed the corrected spread bound `U_F` of 10.4, which is now exactly the sum of the four brackets of its route (B), and the new bound `U_F ≤ C_*(12y + 5)ℰ + 1 ≤ 13C_*yℰ + 1` in the route of 10.5, which holds since the hypotheses of 10.5 give `y ≥ 400`; the conclusion of 10.5 and the headline statements are unchanged. Accepted: no finding and no small correction; one format note concerns untouched text, and nothing is left for the human reviewers.

## N01 — Untouched text: 9.1, line 375: the list of known ingredients names Gross, who has no entry in the References

The References give Weyl, Carter–Lusztig and Banaszczyk for 9.1 but nothing by Gross (also named for "Gross's model" in the Conventions, line 110). An entry (Gross, *Algebraic modular forms*, 1999) would let a reader find the source. Untouched text: for a separate pull request.

## Previous findings

The previous review, at this same head, raised no finding and no small correction. Its one format note (the uncited Gross of 9.1) lies in untouched text and is kept as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 10.4, `U_F` (changed) | the four brackets of route (B) added | `(2 + m/k) + 1 = 3 + m/k`; `2CmB₀ + CmB₀ = 3CmB₀`; plus `C·A_top·log k + 𝔈₇` | equals the new `U_F` | none |
| 10.4, old against new | `C = |Φ_top| = a = La = B₀ = 1`, `m = 2`, `k = 4` | route's brackets `3.5 + 6 = 9.5`; old formula `2.5 + 2 = 4.5` | old `U_F` was below the route's bound; correction needed | none |
| 10.4 (B), first bracket | 9.1 (d): `μ_max(M_u) ≤ C|Φ_top|aLa`, `μ(M_{u′}) ≥ −C|Φ_top|aLa(1 + m/k)` | difference `≤ C|Φ_top|aLa(2 + m/k)` | as the route states | none |
| 10.4 (B), second bracket | GTDI §8.23 (a): each `E_tot` within `C·m·B₀` of `m·A_top·log(g₀g₁)` | two words differ by `≤ 2CmB₀` | as the route states | none |
| 10.4 (B), third bracket | GTDI §8.23 (b) and 9.4 (c), `A_V = 2e⁴` | `|log T(u) − log T(u′)| ≤ log 2 + 4 ≈ 4.69`; `≤ C·log k` once `C ≥ 4.69/log 2 ≈ 6.8` (`k ≥ 2`) | absorbed in `C_*` | none |
| 10.4 (C), monotonicity step | `U_F ≥ b`; `U_F < b`, with `H = x^{c_H}b` | `U_F·log(1 + H/U_F) ≤ U_F·log(1 + x^{c_H})`; `b·log(1 + H/b) = b·log(1 + x^{c_H})` | `≤ (U_F + b)·log(1 + x^{c_H})` in both cases | none |
| 10.5 route, `U_F` bound (changed) | `La ≤ 2y`, `m ≤ k`, `mB₀ ≤ ℰ`, `A_top ≤ 2|Φ_top|a`, `log k ≤ y`, `𝔈₇ ≤ C(2 + 2y)ℰ + 1` | `8Cy + 3C + 2Cy + C(2 + 2y) = C(12y + 5)`, `+1` | as written | none |
| 10.5, `12y + 5 ≤ 13y` | `y = 4`; `y = 5`; hypothesis `200(1 + C_*)(1 + c_H) ≤ y`, `C_* ≥ 1` | `53 > 52`; `65 = 65`; `y ≥ 400` | needs `y ≥ 5`, implied | none |
| 10.5 route, `𝔈₁ + ⋯ + 𝔈₇` | the seven bounds added | `C(12y + 4) + 1` plus `C·x^{e_Dε}`; `≤ 17(1 + C)y` | as written | none |
| 10.5 route, after `U_F` | `U_F + b ≤ 13Cyℰ + 2ℰ`; `y = 800`, `C_* = c_H = 1`, `Q = 4` | `≤ 15(1 + C)yℰ`; `𝔈₈ ≤ 120Qy²ℰ`; total `y²/200 + 3y³/4 = 3.84·10⁸ ≤ y³ = 5.12·10⁸` | conclusion `x^{3ε}ℰ` unchanged | none |
| 10.5 ledger, "largest term `𝔈₈`" (affected) | `U_F ≤ 13C_*yℰ + 1`, `log(1 + x^{c_H}) ≤ (1 + c_H)y` | `𝔈₈ ≍ y²ℰ = x^{2ε}ℰ` | still true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.4 | FrobeniusRestrictedRieszSums §1.1 | yes | yes | the sum `ℛ` and main term `𝔐` |
| 10.4 | ThetaChainsOnDefiniteUnitaryGroups §2.1 | yes | yes | sizes, `B₀`, `N_c` |
| 10.4 | GluedTargetAndDivisionInequality §8.21 | yes | yes | hypothesis of (b) |
| 10.4 | GluedTargetAndDivisionInequality §8.22 | yes | yes | error `C|Φ_top|aLa + C·m(B₀ + N_c)x^{e_Dε}`, `e_D = 1` |
| 10.4 | GluedTargetAndDivisionInequality §8.23 | yes | yes | (a) per step `≤ C·B₀`; (b) `≤ C(|Φ_top|aLa + mB₀)` |
| 10.4 | GluedTargetAndDivisionInequality §8.24 | yes | yes | discharges §8.21 (b) |
| 10.5 | FrobeniusRestrictedRieszSums §1.8 | yes | yes | sizes (i)–(iv) |
| 10.5 | FrobeniusRestrictedRieszSums §1.9 | yes | yes | hypothesis (i), bound `x^{Cε}·ℰ` |
| 10.5 | ThetaChainsOnDefiniteUnitaryGroups §2.1 | yes | yes | `B₀`, `N_c` |

- Change: one item of 10.4 and one line of the route of 10.5; no heading, layer, section or Lean declaration is removed, added or renumbered against the merge base. The record is kept.
- Seeded sample: 10.4 and 10.5 fall in the changed text and were checked there, with 9.1 (d), 9.2 (b)–(c), 9.4 (c) and 9.6 as the route uses them. The other sampled targets are untouched and unaffected; their locators are links into the formal proof.
- Affected text: every mention of `U_F`/`u_F` (lines 29, 278, 544–551, 841–874, 905–911) agrees with the new formula; `Suggested.lean` does not mention it.
- Supplier sections: 9 citations resolved on `main` (the pull request does not change GluedTargetAndDivisionInequality or FrobeniusRestrictedRieszSums).
- Overlap: #3027 carries the same two lines word for word (its lines 1033 and 1117), and a trial merge of the two heads shows no conflict in this folder. No open pull request drops an id this roadmap cites.
- Dependency check: `depcheck: 39 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folders named as the pull request's own; the family's index files are unchanged.
- Lean: `Suggested.lean` is unchanged; `lake env lean` gives only the two `sorry` warnings (lines 111, 122). The automatic checks all passed.
- Description: "10.4: the spread bound `U_F` is the sum of the bounds of its route, `(3 + m/k)` and `3C·m·B₀`; 10.5 bounds it by the same `13C_*yℰ + 1`" matches lines 841 and 910; "No section is added, renumbered or relabelled" holds for this folder.

Overlap check: read GluedTargetAndDivisionInequality, ThetaChainsOnDefiniteUnitaryGroups and FrobeniusRestrictedRieszSums (on main); the changed object `U_F` is this roadmap's own, defined in 10.4; nothing shared.

Source independence: 2 passages compared with 0 sources (changed passages only): both are this roadmap's own arithmetic and cite no source, none shared; largest share [FormalProof]; contents not compared, since the change adds, removes and reorders no layer.

Research link: Layers 9–10 are the last stage of Alpöge's proof of the Riemann hypothesis for Dirichlet L-functions ([Announcement], [FormalProof]), applying Bost's slope inequality (Bost 1996) to the theta chain; this rests on the README's overview and References.

## Not verifiable

- The formal proof's own form of the spread bound (the declarations named on 10.4's provenance line) was not compared: no local copy read, and that line is untouched. The corrected `U_F` follows from the route's own brackets.

## Source issues

- none

## For the human reviewers

- none
