# Review of LubinTateFormalModulesAndQuasiCanonicalLifts (pull request #4687 at 3b31ce5)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `608f067` (0 lines) and the pull request's title and description were read against this head. The description's sentence on this roadmap (the citations of ModularCurves Layers 0B–0C add §0.10) agrees with the four changed citations. There are no findings; one small correction: the description's closing paragraph says that the heads of #4186, #4189 and #4349 conflict with this one and carry a different §0.10, which those heads no longer do. Nothing is left for a human to decide.

## C01 — The description's Context paragraph says three other pull requests conflict with this one and carry another text of §0.10; their heads now contain this head

A reader of the description would expect a conflict in ModularCurves and LFunctions, and would look for a rebase that has already happened. The paragraph reads: "Pull requests #4186, #4189 and #4349 also change ModularCurves and LFunctions, and their heads conflict with this one: in ModularCurves they carry a different text of §0.10". At the time of this review the heads of the three (`3ef2d35`, `fe91d5c` and `fd1185e`) each have `3b31ce5` as an ancestor, a trial merge of each with this head is clean, and each agrees with this head byte for byte in `TauCetiRoadmap/ModularCurves/`, `TauCetiRoadmap/LFunctions/` and `TauCetiRoadmap/LubinTateFormalModulesAndQuasiCanonicalLifts/`.

The smallest change: replace the two sentences on the conflict and the two on the rebase by one, for example "#4186, #4189 and #4349 are stacked on this pull request and carry its text of `LFunctions` and `ModularCurves` unchanged; they merge after it."

## Previous findings

- none: the previous report (of `608f067`) has no finding, no small correction and no format note. Its repaired point (§0.10 in Layer 2's Dependencies and the scope bullet) still reads "ModularCurves §§0B, 0.10;" and "ModularCurves §§0B, 0C, 0.10, 2B, 7C, 7D, 7E, 7F."

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §2.1: `0 → G[π^m] → G[π^(m+n)] → G[π^n] → 0` exact (*Needs* ModularCurves §§0B, 0.10), the statement the description's sentence on this roadmap concerns | `ℤ₃`, `f = 3X + X³`, `m = n = 1` | `f∘f = 9X + 30X³ + 27X⁵ + 9X⁷ + X⁹`, rank `9 = 3²`; `A_2` free on `1, X, X²` over `A_1 = ℤ₃[Y]/(f(Y))`, `Y = f(X)`; kernel `A_2/(Y) = ℤ₃[X]/(f)`, rank 3; `3·3 = 9` | holds |
| ModularCurves §0.10 as cited from §2.1, Layer 2's Dependencies, the scope bullet and the supplier contract | README of ModularCurves at this head, §0.10; `G = G[π^(m+n)]`, `C = G[π^m]` over `Spec R` | closed finite locally free normal subgroup, normal automatically for commutative `G`; fppf quotient, exact sequence, representability for `G` affine; Check `𝔾_m/μ_p`: `𝔽_p[t^{±1}]` free of rank `p` over `𝔽_p[t^{±p}]` | citation fits |
| Description: "citations of ModularCurves Layers 0B–0C add §0.10, where the fppf quotient now is" | the folder's diff against the base | 4 insertions, 4 deletions, each adding §0.10 beside §0B (README lines 684, 933, 2347, 2584); ModularCurves §0.2 at this head says the quotient "is §0.10's" | agrees |
| Description, Context paragraph on #4186, #4189, #4349 | trial merge of each head with `3b31ce5`; diff of the three folders | each head contains `3b31ce5`; merges clean; 0 lines differ in ModularCurves, LFunctions and this folder | contradicted: C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `608f067`.

- Change since `608f067`: 0 lines in the folder; outside it, 4 lines of `TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md` (§0.10 added to two citations of ModularCurves), a folder of this pull request with a review of its own. ModularCurves is unchanged since `608f067`, so the four citations resolve as before.
- The pull request's text: the title names LFunctions and ModularCurves, the two roadmaps whose statements change; for this roadmap the description states the whole change (a revision of a roadmap on main, 8 lines, no section, headline or declaration removed, no supplier added: ModularCurves was already one). One sentence group is out of date: C01.
- Record: the merge-base README has 10 layers; the head keeps every id and title; no heading and no Lean declaration removed, added or restated.
- Overlap check: read AnticyclotomicLocalUnits, FiniteFlatGroupsAndIntegralPadicHodgeTheory, BordismFormalGroups; the one object the change concerns, the fppf quotient by a closed finite locally free subgroup, is owned by ModularCurves §0.10 (its affine sheaf by Tau Ceti) and cited from here; nothing else shared by the change. No cited id is dropped by an open pull request; the nine other open pull requests that touch this folder merge cleanly with this head.
- Dependency check: `depcheck: 45 roadmaps, 197 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 8 warnings, each `declaration uses sorry`, nothing else. No file outside the roadmap folders this pull request owns is changed.
- Source locators checked in this round: 0 (no passage changed; the sampled targets lie in text the previous reviews read). Library declarations opened: 0 new; the five fppf-quotient names §0.10 lists are unchanged from the previous review.

Source independence: changed passages only: no passage changed since `608f067`, so 0 passages compared; the 8 lines against the base are cross-roadmap citations with no source wording; largest share Y95, 24 of 96 locators by pattern count; contents not compared (no layer added, removed or reordered).

Research link: Layers 5–7 build the quasi-canonical lifts of Gross (1986) and Yu (1995); Layers 8–9 build the towers and formal traces used by Burungale, Kobayashi and Ota (2021) for Rubin's conjecture on local units. Rests on the README's summary and references.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
