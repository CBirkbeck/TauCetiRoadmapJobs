# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #4856 at 8a7eb93)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `05a3627`, so this round read the pull request's title and description, as they now stand, against the folder's change from `main` and against this head. Every sentence that concerns this roadmap agrees with the head, and the description states each change of the folder a reader must know of. No finding and no small correction; one format note, carried from the previous review, not blocking. The licence question of the earlier reviews remains for the human reviewers.

## N01 — The same supplier sections are still cited under their former ids on some lines

Unchanged since the previous review. Some lines cite AutomorphicSpectralTheory as `AS.6.9`, `AS.6.10`, `AS.6.18`–`AS.6.19`, `AS.4` and `AS.6` (in §§2.1, 2.10, 2.17, 6.17, 6.19 and Scope and ownership), "ClassFieldTheory §2.4", and "PerfectoidSpaces Layers 1–2, 5 and 7" and "DiamondsAndVStacks §6.9", while other lines cite the same sections by the ids their headings carry. A reader who searches AutomorphicSpectralTheory for "AS.6.10" finds no heading; it is "6.10 Weighted orbital integrals". They would read uniformly as `§6.9`, `§6.10`, `§§6.18–6.19`, `Layer 4`, `Layer 6`, `§C.4`, `Layers P1–P2, P5 and P7` and `§D6.9`.

## Previous findings

- The previous report, of `05a3627`, had no finding (R) and no small correction.
- C01 (of an earlier report) — not repaired: deferred (D01).
- N01 — not repaired: the former ids stand on the same lines; written again above as a format note.

## Deferred findings

- D01 — stands
- D02 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §2.19 (inversion and stable orbital integrals), second Check; the description names §§2.18–2.22 as new units | `SL₂(ℚ₃)`, `γ = [[0,−1],[1,0]]`, `x = diag(3,1)` | `xγx⁻¹ = [[0,−3],[1/3,0]] = γ′`; `γ² = −1`, so `γ⁻¹ = −γ`, `γ′⁻¹ = −γ′`, same `x`; `ℚ₃(i)` unramified, `3` not a norm: two rational classes | agrees with the README | none |
| §2.19, first Check (torus) | `G = GL₁`, `t = 2`, `f(2) = 1`, `f(1/2) = 0` | `SO_t(f^∨) = f(t⁻¹) = 0 = SO_{t⁻¹}(f)`; `SO_{t⁻¹}(f^∨) = f(t) = 1 = SO_t(f)`; the wrong rule gives `0 = 1`; `t = −1`: `t² = 1`, both sides equal | agrees | none |

The diff since `05a3627` changes no statement; the rows of the untouched statements stand as in the previous review, of `05a3627`.

No section changed this round, so the table of supplier citations of changed sections has no row; the citation the description rests on was resolved again:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§6.3, 6.30, Scope, contracts | LocallyCompactAbelianGroups §1.4 | yes, on main | yes: restriction of characters to a closed subgroup of a locally compact abelian group is surjective | no section changed this round |

The description (read in full as it stands on the pull request, about 66,000 characters) against this head, for this roadmap:

| Description says | Head shows | Result |
|---|---|---|
| title: 187 declared gaps closed | its own counts: 140 citations + 47 statements of the consumer = 187 | consistent |
| sentences that on main name a wrong owner or section, or a supplier declaration that does not exist, are corrected, without changing what the sections state | 17 old lines changed against `main`; §6.3 route and *Needs:* cite LocallyCompactAbelianGroups §1.4; Scope names it as owner beside AdelicAlgebraicGroups Layer 2; the AdelicAlgebraicGroups contract lists §§2.1, 2.2, 2.4, 4.1 without character extension; the LocallyCompactAbelianGroups contract is present; `CohCorr` occurs 0 times | agrees |
| CountingBundlesAndHallAlgebrasOfCurves cites the new §3.20 (canonical Higgs sheaves, good-line charts, locally free open, identification with the Hitchin stack of §3.6) | "3.20 The stack of canonical Higgs sheaves and its locally free open"; "3.6 The Hitchin moduli stack, base and fibration"; Downstream consumers names that roadmap for §3.20 | agrees |
| new units of this roadmap: §§2.18–2.22, 3.20, 4.12, 4.13, 4.15, 4.16, 6.30, 6.31, 11.5, 11.6, 11.15, 12.23 | the 16 headings added against `main`, the same list; none removed or retitled | agrees |
| the added section on relatively compact support is §2.22, §2.17 being main's own | "2.17 Twisted weighted orbital terms and weighted distributions"; "2.22 Orbital integrals on a maximal torus have relatively compact support" | agrees |
| §4.13 cites Yun, Proposition 2.6.1, and §11.5 Kaletha, both added to the references | both reference entries present | agrees |
| §1.6 "on main"; §§10.6, 11.0g, 11.0h cited by other roadmaps | "1.6 Inner twists and the quasi-split inner form", "10.6 The additive Langlands–Jacquet quotient", "11.0g …", "11.0h …" exist; none among the added headings | agrees |
| LocallyCompactAbelianGroups and AutomorphicFormsOnReductiveGroups are cited for the first time by this roadmap | the README on `main` names neither; the head names both | agrees |
| the other open pull request changing §7.10a, §8.2 and the contract conflicts there; the second to merge keeps one wording | the overlap facts list that conflict in this README; an order is stated; this head merges with `main` without conflict | agrees |
| the pull request changes 51 README files and fifteen Lean files | `git diff --name-only origin/main...HEAD`: 66 files, 51 `README.md`, 15 `Suggested.lean`; nothing outside `TauCetiRoadmap/` | agrees |

- Folder since `05a3627`: 0 lines. Against `main`: `README.md` only, 353 insertions and 17 deletions; 16 headings added, none removed or retitled; no layer removed, retitled or added; `Suggested.lean` unchanged.
- Seeded sample: no target has a changed line since `05a3627`; no source locator was added or changed, so none was re-read.
- Cross-roadmap citations resolved this round: LocallyCompactAbelianGroups §1.4 (on main); GanGrossPrasadUnitaryGroups, as consumer, cites §§4.13, 4.15, 4.16, 6.31, 11.6, 11.15 of this roadmap, all present.
- Library declarations opened: none; `Suggested.lean` declares nothing.
- Dependency check: `depcheck: 42 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no error and no warning (it states no theorem; its docstring says why).
- Overlap facts: no cited id is dropped by an open pull request and this pull request drops none; the ids that two pull requests add to one supplier (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11: the second to merge renumbers its addition and its citations) are not cited by this README. Two roadmap names the citation search reports as Lean names found nowhere (`TauCetiRoadmap.RepresentationTheory.InductionRestriction`, `….SemisimpleAlgebras`) are folders on main, cited as roadmaps.
- Scope check made in full this round (the previous report has no `Scope:` line): venues of four headline sources read from Crossref records by DOI; no cited author or repository owner matches the pull request's author; the suppliers named in the summary are on main.

Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, ModularityAndLanglandsExtensions; nothing shared.

Source independence: 0 passages compared (changed passages only: the folder has no changed passage since `05a3627`); contents not compared: no layer is added, removed or reordered.

Research link: the README's headline theorems are Ngô's fundamental lemma (2010), the stable–twisted trace comparison for unitary similitude groups (Shin 2011; Caraiani–Scholze) and Scholze's trace characterization of local Langlands for `GL_n`; the units this pull request adds are the Jacquet–Rallis transfer and unitary classification inputs of Beuzart-Plessis–Chaudouard–Zydor (2020). Rests on the README summary and references.

Scope: mainstream mathematics — number theory (Langlands programme). Headlines: Ngô, Publ. Math. IHÉS 111 (2010); Shin, Ann. of Math. 173 (2011); Scholze, Invent. Math. 192 (2013); Caraiani–Scholze, Ann. of Math. 186 (2017); all four venues verified from their Crossref DOI records. No source is the pull request author's own.

## Not verifiable

- The seeded-sample targets are unchanged since the head the previous review read and were not re-verified in a review of the change.
- The description's sentences about the other roadmap folders of the pull request were not checked here beyond the file counts and the sections of this roadmap they cite; each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- Licence: Hansen 2026 and Colmez–Dospinescu–Nizioł 2023 (both Forum of Mathematics, Pi, open access) were read in an earlier round from cached cambridge.org copies; the sources service places that host in no licence class, and the roadmap's `sources.toml` records neither work.
