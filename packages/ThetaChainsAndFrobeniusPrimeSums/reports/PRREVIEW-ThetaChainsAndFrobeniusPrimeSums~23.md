# Review of ThetaChainsAndFrobeniusPrimeSums (pull request #6707 at 3f4cb23)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaChainsAndFrobeniusPrimeSums/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d76762b`, and this round read the pull request's title and description against the head. Both describe this folder's change correctly: the corrected spread bound `U_F` of 10.4 is the sum of the brackets of its route, and 10.5 bounds it by the same `13C_*yℰ + 1`; I recomputed both. Accepted: no finding; one small correction and one format note, both in text this pull request does not touch, neither blocking; nothing is left for a human to decide.

## C01 — 10.5 cites ThetaChainsOnDefiniteUnitaryGroups §2.3 for the top weights, which §2.3b defines

A reader who follows the pointer in the statement of 10.5 (line 899, "the top weights of ThetaChainsOnDefiniteUnitaryGroups §2.3 satisfy `|a_τ/b − x| ≤ 1`") finds no `a_τ` there: §2.3 defines chain weight data and words by `u(τ)`, `v(τ)`, `e′(τ)`, `e(τ)` and (W1)–(W6). The top entry `a_τ` and its window `a ≤ a_τ ≤ a(1 + θ_a)` are in §2.3b; with `a = x·b` (§2.1) and `θ_a ≤ x^{−2}` they give `0 ≤ a_τ/b − x ≤ x·θ_a ≤ 1/x`, so the bound claimed is true. This pull request makes the same change of pointer in LocalGainOfThetaChains 4.16c, 4.17, 4.17a and 4.17c.

Writing §2.3b in that sentence repairs it; the `*Needs:*` line of 10.5 lists neither section and could take §2.3b too. The text is untouched by this pull request, so this can equally go in a separate one.

## N01 — 9.1 names Gross among the known ingredients, and the References have no entry for him

Line 375 (and "Gross's model" in the Conventions, line 110). An entry (Gross, *Algebraic modular forms*, 1999) would let a reader find the source. Untouched text.

## Previous findings

The previous review, of `d76762b`, raised no finding and no small correction. Its one format note (the uncited Gross of 9.1) is in untouched text and is kept as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 10.4, `U_F` (cited by the description) | the four brackets of route (B) added | `(2 + m/k) + 1 = 3 + m/k`; `2CmB₀ + CmB₀ = 3CmB₀`; plus `C·A_top·log k + 𝔈₇` | equals `U_F` at line 841 | none |
| 10.4 (B), second and third brackets | GluedTargetAndDivisionInequality §8.23 (a), (b) as on main | each `E_tot` within `C·m·B₀` of `m·A_top·log(g₀g₁)`: difference `≤ 2CmB₀`; `h_{u′} − h_u ≤ C(|Φ_top|aLa + mB₀) + A_top·C·log k` | as the route states | none |
| 10.5 route, `𝔈₇` | `mb ≤ a`, `kb′ ≤ a`, `X″ ≤ a`, `ℰ ≥ |Φ_top|a(1 + m²/k)` | `|Φ_top|mb ≤ ℰ`; `|Φ_top|m²(a/k + b′)y ≤ 2yℰ`; `X″ ≤ ℰ`; total `C(2 + 2y)ℰ + 1` | as written | none |
| 10.5 route, `U_F` bound (cited by the description) | `La ≤ 2y`, `m ≤ k`, `mB₀ ≤ ℰ`, `A_top ≤ 2|Φ_top|a`, `log k ≤ y` | `8Cy + 3C + 2Cy + C(2 + 2y) = C(12y + 5)`, `+1`; `12y + 5 ≤ 13y` iff `y ≥ 5`; hypothesis gives `y ≥ 200·2·1 = 400` | `≤ 13C_*yℰ + 1`, line 910 | none |
| 10.5 route, `U_F + b` | `b ≤ ℰ`, `1 ≤ ℰ`, `y ≥ 400` | `13Cyℰ + 1 + ℰ ≤ 13Cyℰ + 2ℰ ≤ 15(1 + C)yℰ` | as written | none |
| 10.5, top weights (C01) | `a = x·b`, `a ≤ a_τ ≤ a(1 + θ_a)`, `θ_a ≤ x^{−2}` | `0 ≤ a_τ/b − x ≤ x·θ_a ≤ 1/x ≤ 1` | bound true; the window is in §2.3b, not §2.3 | pointer (C01) |

The rows of the previous review for untouched statements stand as in that review, of `d76762b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 10.4 | FrobeniusRestrictedRieszSums §1.1 | yes | yes | the restricted sum and its main term |
| 10.4 | ThetaChainsOnDefiniteUnitaryGroups §2.1 | yes | yes | ranks, scales, `B₀`, `N_c` |
| 10.4 | GluedTargetAndDivisionInequality §8.21 | yes | yes | the slope of the target |
| 10.4 | GluedTargetAndDivisionInequality §8.22 | yes | yes | the division inequality |
| 10.4 | GluedTargetAndDivisionInequality §8.23 | yes | yes | (a) and (b) read at this head |
| 10.4 | GluedTargetAndDivisionInequality §8.24 | yes | yes | the maximal slope of the target |
| 10.5 | FrobeniusRestrictedRieszSums §1.8 | yes | yes | the error bracket |
| 10.5 | FrobeniusRestrictedRieszSums §1.9 | yes | yes | hypothesis (i) |
| 10.5 | ThetaChainsOnDefiniteUnitaryGroups §2.1 | yes | yes | `a = x·b`, `B₀`, `N_c` |
| 10.5 | ThetaChainsOnDefiniteUnitaryGroups §2.3 (in the statement) | yes | no: `a_τ` is in §2.3b | C01 |

- Change since `d76762b`: none in the folder. Against the merge base: two lines of the README (the `𝔈₈` item of 10.4, one line of the route of 10.5); no heading, layer, section or Lean declaration removed, added or renumbered. The record is kept.
- Title and description against the head: the bullet "ThetaChainsAndFrobeniusPrimeSums 10.4: the spread bound `U_F` is the sum of the bounds of its route, `(3 + m/k)` and `3C·m·B₀`; 10.5 bounds it by the same `13C_*yℰ + 1`" matches lines 841 and 910. "No section is added, renumbered or relabelled" holds for this folder. The title names corrections in the family and in DiamondsAndVStacks, which is what the 16 changed files are; the thirteen roadmap folders changed are each named in the description; three `Suggested.lean` files change, as it says. The paragraph on LocalGainOfThetaChains 4.16c (c), 4.17, 4.17a and 4.17c matches the four lines changed there since `d76762b`.
- Seeded sample: no sampled target lies in a changed passage this round (the diff is empty); 10.4 and 10.5 were recomputed because the description cites them.
- Cross-roadmap citations resolved at this head: 10 (the table); the pull request does not change FrobeniusRestrictedRieszSums or GluedTargetAndDivisionInequality, and its two lines in ThetaChainsOnDefiniteUnitaryGroups (3.3) touch none of §§2.1, 2.3, 2.3b.
- Overlap: one other open pull request (#3027, same author) changes this roadmap; it is reported to carry the same two lines, and the description's merge-order block lists it. No open pull request drops an id this roadmap cites; this one drops none.
- Dependency check: `depcheck: 42 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folders named as the pull request's own; the family's index files are unchanged.
- Lean: `Suggested.lean` is unchanged; `lake env lean` gives only the two `sorry` warnings (lines 111 and 122). The automatic checks all passed; a bare `import Mathlib` is noted by them as form only.

Overlap check: read GluedTargetAndDivisionInequality, ThetaChainsOnDefiniteUnitaryGroups and FrobeniusRestrictedRieszSums (on main, and at this head); the object `U_F` is this roadmap's own, defined in 10.4; nothing shared.

Source independence: 2 passages compared with 0 sources (changed passages only): both are this roadmap's own arithmetic and cite no source, none shared; largest share [FormalProof]; contents not compared, since the change adds, removes and reorders no layer.

Research link: Layers 9–10 are the last stage of Alpöge's proof of the Riemann hypothesis for Dirichlet L-functions ([Announcement], [FormalProof]), applying Bost's slope inequality (Bost 1996) to the theta chain; this rests on the README's overview and References.

Scope: mainstream mathematics — the pull request revises a roadmap on main and adds no section, target or source (two corrected lines, 10.4 and 10.5), so the check of what it adds passes without more. The headline targets rest on [FormalProof] and [Announcement] (Alpöge, 2026), a Lean formalization and an announcement, not refereed venues; no venue was verified this round.

## Not verifiable

- The formal proof's own form of the spread bound (the declarations named on 10.4's provenance line) was not compared: no local copy read, and that line is untouched. The corrected `U_F` follows from the route's own brackets.
- That #3027 carries the same two lines was not re-read at its head this round; it rests on the previous review.

## Source issues

- none

## For the human reviewers

- none
