# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a2703e5`, so this round read the pull request's title and description, as they now stand, against the folder's change from `main` and against this head. Every sentence that concerns this roadmap agrees with the head, and the description states each change of the folder a reader must know of. No finding and no small correction; one format note, carried from the previous review, not blocking. The licence question of the earlier reviews remains for the human reviewers.

## N01 — The same supplier sections are still cited under their former ids on some lines

Unchanged since the previous review. Some lines cite AutomorphicSpectralTheory as `AS.6.9`, `AS.6.10`, `AS.6.18`–`AS.6.19`, `AS.4` and `AS.6` (in §§2.1, 2.10, 2.17, 6.17, 6.19 and Scope and ownership), "ClassFieldTheory §2.4", and "PerfectoidSpaces Layers 1–2, 5 and 7" and "DiamondsAndVStacks §6.9", while other lines cite the same sections by the ids their headings carry. A reader who searches AutomorphicSpectralTheory for "AS.6.10" finds no heading; it is "6.10 Weighted orbital integrals". They would read uniformly as `§6.9`, `§6.10`, `§§6.18–6.19`, `Layer 4`, `Layer 6`, `§C.4`, `Layers P1–P2, P5 and P7` and `§D6.9`.

## Previous findings

- The previous report, of `a2703e5`, had no finding (R) and no small correction.
- C01 (of an earlier report) — not repaired: deferred (D01).
- N01 — not repaired: the former ids stand on the same lines; written again above as a format note.

## Deferred findings

- D01 — stands
- D02 — stands

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §6.30 (a)–(b) and its first Check (the unit the description's paragraph on this roadmap names) | `K = ℚ(i)`, `K⁺ = ℚ`; units `a+bi` of `ℤ₂[i]`; `−1 ∈ ℚ^×` | `N(a+bi) = a²+b² ≡ 1 mod 4`, so kernel on `ℤ₂^×` is `1+4ℤ₂`, `ω₂(−1) = −1`; `ω_∞(−1)·ω₂(−1) = (−1)(−1) = 1`; `(z/abs z)^m` on `ℝ^×` is `sgn^m = sgn` iff `m` odd | agree with the README | none |
| §6.3 / §6.30 route: extension of characters from a closed subgroup (LocallyCompactAbelianGroups §1.4) | `ℤ ⊂ ℝ`, `n ↦ e^{2πiθn}`; negative control non-abelian `A₃ ⊂ S₃` | extends as `x ↦ e^{2πiθx}`; on `S₃` the abelianization is `ℤ/2`, so an order-3 character of `A₃` has no extension: commutativity is used, and the idele class groups are abelian | agree | none |
| §3.20 (a), the chart rank `N = d − r·deg L + r(1−g)` | `g = 1`, `r = 1`, `V = O(D)` of degree `d`, `L = O(−n x₀)` | `N = d+n`; `d+n ≥ 1`: `h⁰(V⊗L⁻¹) = d+n`, `h¹ = 0`; `d+n = 0`: trivial bundle has `h¹ = 1`, a nontrivial one `h⁰ = 0` and is not generated, so the chart is empty, as stated for `N ≤ 0` | agree | none |

The diff since `a2703e5` changes no statement; the rows of the untouched statements stand as in the previous review, of `a2703e5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§6.3, 6.30, Scope, contracts | LocallyCompactAbelianGroups §1.4 | yes, on main: "1.4 Extension of characters and the dual of a subgroup" | yes: for closed `H` in an LCA group restriction of duals is surjective and open, so characters extend | no section changed this round; resolved again because the description rests on it |

The description (read in full as it stands on the pull request, 65,003 characters) against this head, for this roadmap:

| Description says | Head shows | Result |
|---|---|---|
| title: 154 declared gaps closed | its own counts: 129 citations + 25 statements of the consumer = 154; 107 + 22 = 129 | consistent |
| sentences that on main name a wrong owner or section, or a supplier declaration that does not exist, are corrected, without changing what the sections state | 17 old lines changed against `main`; §6.3 route and *Needs:* cite LocallyCompactAbelianGroups §1.4; Scope names it as owner beside AdelicAlgebraicGroups Layer 2; its contract names §6.3 and §6.30; AdelicAlgebraicGroups contract lists §§2.1, 2.2, 2.4, 4.1 without character extension; `CohCorr` occurs 0 times | agrees |
| new §3.20: coherent canonical Higgs sheaves, good-line charts, locally free open, and over finite fields with `char ∤ r!` the identification with the `GL_r` Hitchin stack of §3.6 | §3.20 (a)–(d) and its Hypotheses line | agrees |
| new units of this roadmap: §§2.18–2.22, 3.20, 4.12, 4.13, 4.15, 4.16, 6.30, 6.31, 11.5, 11.6, 11.15, 12.23 | the 16 headings added against `main`, the same list; none removed or retitled | agrees |
| the added section on relatively compact support is §2.22, §2.17 being main's own | "2.17 Twisted weighted orbital terms and weighted distributions"; "2.22 Orbital integrals on a maximal torus have relatively compact support" | agrees |
| §4.13 cites Yun, Proposition 2.6.1, and §11.5 Kaletha, both added to the references | both reference entries present (arXiv:0901.0900v3, arXiv:1204.0132v2) | agrees |
| §1.6 "on main"; §§11.0g, 11.0h cited by other roadmaps | "1.6 Inner twists and the quasi-split inner form", "11.0g …", "11.0h …" exist; none among the added headings | agrees |
| the other open pull request changing §7.10a, §8.2 and the contract conflicts there; the second to merge keeps one wording | the overlap facts list that conflict in this README; an order is stated | agrees |
| the pull request changes 51 README files and twelve Lean files | `git diff --name-only origin/main...HEAD`: 63 files, 51 `README.md`, 12 `Suggested.lean`; nothing outside `TauCetiRoadmap/` | agrees |

- Folder since `a2703e5`: 0 lines. Against `main`: `README.md` only, 353 insertions and 17 deletions; 16 headings added, none removed or retitled; no layer removed, retitled or added; `Suggested.lean` unchanged.
- Seeded sample: no target has a changed line since `a2703e5`; no source locator was added or changed, so none was re-read.
- Changes of the pull request's own commits since `a2703e5` (seven sibling folders): of these this README names only GanGrossPrasadUnitaryGroups and IgusaVarietiesAndTorsionConcentrationPartII, as consumers; their changes remove or retitle no heading, and the sections of this roadmap they cite (§§4.12, 4.13, 4.15, 4.16, 6.31, 11.5, 11.6, 11.15) exist.
- Cross-roadmap citations resolved this round: LocallyCompactAbelianGroups §1.4 (on main, `026e48a`); GanGrossPrasadUnitaryGroups §§3.6, 6.3a, 6.4, 6.5 (at this head).
- Library declarations opened: none; `Suggested.lean` declares nothing.
- Dependency check: `depcheck: 30 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no error and no warning (it states no theorem; its docstring says why).
- Overlap facts: no cited id is dropped by an open pull request and this pull request drops none; the two ids that two pull requests add to one supplier (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4: the second to merge renumbers its addition and its citations) are not cited by this README. Two roadmap names the citation search reports as Lean names found nowhere (`TauCetiRoadmap.RepresentationTheory.InductionRestriction`, `….SemisimpleAlgebras`) are folders on main, cited as roadmaps.

Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, ModularityAndLanglandsExtensions; nothing shared.

Source independence: 0 passages compared (changed passages only: the folder has no changed passage since `a2703e5`); contents not compared: no layer is added, removed or reordered.

Research link: the README's headline theorems are Ngô's fundamental lemma (2010), the stable–twisted trace comparison for unitary similitude groups (Shin 2011; Caraiani–Scholze) and Scholze's trace characterization of local Langlands for `GL_n`; the units this pull request adds are the Jacquet–Rallis transfer and unitary classification inputs of Beuzart-Plessis–Chaudouard–Zydor (2020). Rests on the README summary and references.

## Not verifiable

- The seeded-sample targets are unchanged since the head the previous review read and were not re-verified in a review of the change.
- The description's sentences about the other roadmap folders of the pull request were not checked here beyond the file counts; each folder has a review of its own.

## Source issues

- none

## For the human reviewers

- Licence: Hansen 2026 and Colmez–Dospinescu–Nizioł 2023 (both Forum of Mathematics, Pi, open access) were read in an earlier round from cached cambridge.org copies; the sources service places that host in no licence class, and the roadmap's `sources.toml` records neither work.
