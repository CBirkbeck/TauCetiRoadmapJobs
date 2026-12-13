# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `49e29ba` (0 lines), so this round read the pull request's title and description against this head. Every sentence of the quoted description that concerns this roadmap agrees with the head, and the title's count is consistent with the description's own figures; the part of the description past the cut of the quote was not read. No finding and no small correction; the three format notes of the previous review are carried over, none blocking; one licence question remains for the human reviewers.

## N01 — Two dependencies of the new units are still missing from the dependency lists

The Needs line of §6.30 (line 2768) does not list §1.8, whose CM field `F = F⁺F₀` part `(c)` uses, and Layer 2's Dependencies (line 1112) do not name ReductiveGroupsPartII §RG2.4.4, which §2.21 needs (its Needs line, line 1080, cites it).

## N02 — The AdelicAlgebraicGroups contract still gives the range §§2.1–2.4, of which only §§2.2 and 2.4 are cited by section

No Needs line or route cites AdelicAlgebraicGroups §2.1 or §2.3 by number, while the supplier contract (line 5686) keeps "§§2.1–2.4 and 4.1". The Hypotheses of §6.5 (line 2220) cite "Layer 2" for the split-centre quotient, which is §2.1 there; writing "§2.1" in §6.5, or "§§2.2, 2.4 and 4.1" in the contract, would make the two agree.

## N03 — The EtaleCohomologyFoundations contract does not name §0.8, which the Needs line of §7.10 cites

The Needs line of §7.10 (line 3048) cites EtaleCohomologyFoundations §0.8 for the finite étale trace of the last interface bullet. The supplier contract (line 5711) lists "§§F.1–F.8" and Scope and ownership (line 5634) "§§F.0–F.8", so a reader who goes from the contract to the supplier does not find the trace. Adding "§0.8" to the contract entry would do.

## Previous findings

- none: the previous report (of `49e29ba`) had no finding and no small correction.
- N01, N02, N03 (format notes) — not applied: the folder is unchanged; written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §6.3 (the sentence the description calls corrected): an extension `ϖ` of `ω_{F₀/ℚ}` from `C_ℚ` to `C_F₀`, infinity factor `(z/|z|)^m` | `z = −1`; `z = t > 0`; the trivial character | `ω_∞(−1) = −1` for imaginary quadratic `F₀`, `ϖ_∞(−1) = (−1)^m`, so `m` odd; `ϖ_∞(t) = 1`, norm exponent 0; trivial character restricts to `1 ≠ ω` | agrees with the text and its last Check; extension needs `C_ℚ` closed in `C_F₀`, the hypothesis of LocallyCompactAbelianGroups §1.4 | none |
| §3.20 `(a)` (the unit the description describes): `N = d − r·deg L + r(1 − g)`, `Higgs_{α,L}` empty for `N ≤ 0` | `ℙ¹`, `r = 1`, `d = 0`, `L = O(−m)`; genus 1, `r = 1`, `d = 0`, `L = O` | `ℙ¹`: `N = m + 1 = h⁰(O(m))`. Genus 1: `N = 0`; `V = O` has `H¹ ≠ 0`, `V ≠ O` has `H⁰ = 0`, so no `V` is strongly generated | `N` is `dim Hom(L, V)` when `Ext¹(L, V) = 0`; emptiness at `N = 0` confirmed | none |

The rows for the untouched statements stand as in the previous review, of `49e29ba`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.3 (route and Needs) | LocallyCompactAbelianGroups §1.4 | yes: "1.4 Extension of characters and the dual of a subgroup" | yes | extension of a continuous character from a closed subgroup |
| §7.10a | EtaleDualityAndPerverseSheaves §§6.1–6.4 | yes, four headings; `traceAdditivity` named in §6.4 | yes | correspondences, pushforward and composition, trace classes and local terms |
| §7.10a | EtaleDualityAndPerverseSheaves §6.5 | yes: "6.5 Contraction and Frobenius twisting"; names `fujiwaraVarshavskyTraceFormula` | yes | the trace formula applied with `U = X` |

- Folder against `49e29ba`: 0 lines. Against `main` (merge base `2c00ae5`): 213 insertions, 10 deletions, all in `README.md`; 0 headings removed, 8 added (§§2.18–2.22, 3.20, 6.30, 12.23); no layer removed or retitled; no Lean declaration changed.
- Description, quoted part, read against the head. "Sentences that on `main` name a wrong owner or a supplier declaration that does not exist are corrected, without changing what its sections state": the 10 removed lines are replaced by lines that name LocallyCompactAbelianGroups §1.4 for AdelicAlgebraicGroups §2.4/§2.1 and the sections of EtaleDualityAndPerverseSheaves for `CohCorr` names; no statement differs. The account of the new §3.20 (coherent canonical Higgs sheaves, good-line charts, locally free open, `char ∤ r!` identification with the `GL_r` Hitchin stack of §3.6) matches lines 1708–1720; CountingBundlesAndHallAlgebrasOfCurves cites §3.20 in §§7.1 and 7.3, its Layer 7 dependencies, its contract and its scope, as said. "§1.6, on `main`": "1.6 Inner twists and the quasi-split inner form" exists. "README files (51) and seven Lean files": the pull request changes 51 README files and 7 Lean files in 51 folders.
- Title: 113 = 95 citations + 18 statements of the consumer, the description's own figures; not recounted across the 51 folders.
- Files changed outside the folder since `49e29ba` (six READMEs of the pull request's other folders): none changes an id this README cites; this README cites neither AL.3.10.1 nor AL.0.6.1.
- Dependency check: `depcheck: 36 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` (44 lines, unchanged) declares nothing and elaborates with no error and no warning; there is no declaration for `#check` or the one-tactic probe.
- Seeded sample: no target lies in a changed passage (there is none).
- Overlap facts: no cited id is dropped by an open pull request and none is defined only by an open revision; this pull request drops no id of this roadmap. Three ids this pull request adds to other roadmaps (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are added by other open pull requests too: the second to merge renumbers its addition and its citations. They belong to the reviews of those folders.

Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII; nothing shared.

Source independence: 0 passages compared with 0 sources (changed passages only): the folder has no changed passage. Contents not compared: no layer is added, removed or reordered.

Research link: the README's headline theorems are Ngô's fundamental lemma (2010), the stable–twisted trace comparison for unitary similitude groups (Shin 2011; Caraiani–Scholze) and Scholze's trace characterization of local Langlands for `GL_n`; the new §§2.18–2.22 are harmonic-analysis inputs of Hansen (2026). Rests on the README summary and references.

## Not verifiable

- The description past the cut of the quote (it breaks off in the paragraph on CountingBundlesAndHallAlgebrasOfCurves' `Suggested.lean`), including the table of new units it announces: not read this round.
- The seeded-sample targets (§§1.3, 2.15, 3.14a, 4.3b, 4.7a, 4.8, 6.13, 8.3, 8.8, 8.11, 8.14, 9.1, 10.8, 12.9, 15.3) are unchanged since the head the previous review read and were not re-verified in a review of the change.

Automatic checks set aside as false positives: run by hand without the list of the pull request's own folders, the check on changes outside the roadmap folder reports the 51 other roadmap folders of this pull request; they are the pull request's own and each has its review.

## Source issues

- none

## For the human reviewers

- Licence: Hansen 2026 and Colmez–Dospinescu–Nizioł 2023 (both Forum of Mathematics, Pi, open access) were read from cached cambridge.org copies; the sources service places that host in no licence class, and the roadmap's `sources.toml` records neither work.
