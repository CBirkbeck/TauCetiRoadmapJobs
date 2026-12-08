# Review of SelmerIwasawaCohomology (pull request #4656 at f740ae1)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `18b4017`: accepted. The one finding of the previous review is repaired: the three citations of PadicPeriodRings that stopped at "4.1–4.3" now list §§1.1–1.9, 2.1–2.8, 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4, which at this head are the sections that hold the period carriers, functors and fixed fields. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

- R01 — repaired: the Dependencies of Layer 4, the regulator sentence under Downstream consumers and the contract "From NeronModelsAndSemistableAbelianVarieties" now read "PadicPeriodRings §§1.1–1.9, 2.1–2.8, 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4". The repair introduces no new problem.
- N01 (format note) — repaired: the contract "From PadicPeriodRings" writes `O_C` in a code span again, and the fragment "`2`–3" is gone from all three sentences.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 4 Dependencies (line 2999) | each cited range against PadicPeriodRings headings at this head | 1.1–1.9, 2.1–2.8, 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 all exist; carriers Layer 5, functors Layer 6, fixed fields §7.1 | resolves; gloss now matches | none |
| Downstream consumers, regulator sentence (line 3007) | same list | identical to the row above | resolves | none |
| Contract "From NeronModels…" (line 3118) | same list; supplier §5.3 at this head | supplier cites §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4, a subset of this list | consistent | none |
| Contract "From PadicPeriodRings" (line 3110) | clauses against layer titles | Layers 1–2 Tate/Tate–Sen; 3 de Rham; 4 envelope; 5–6 carriers and functors; §§7.1–7.3, 7.4 as titled | every clause matches; only the code span changed | none |
| §4.26 route (line 2718), which the changed contract serves | "§§6.1–6.3, 7.1–7.4" against headings | §6.1 invariant modules; §7.3 predicates; §7.4 fundamental exact sequence | agrees with the three repaired lists | none |

The rows for all other statements stand as in the previous review, of `18b4017`: the diff changes no statement.

- Source locators checked against the text: 0; the four changed lines are cross-roadmap citations and one code span, and no target of the seeded sample lies in them.
- Library declarations opened: 0; `Suggested.lean` is unchanged by the pull request.
- Cross-roadmap citations resolved: 7 section ranges of PadicPeriodRings (33 sections of Layers 1–7, each present at this head), plus NeronModelsAndSemistableAbelianVarieties §5.3 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P2–R07.P5a as cited in the changed sentences. No old-numbered period-ring citation remains in the README.
- Record comparison: against the merge base `e13c39f` the folder changes by 6 lines each way; no layer, heading, item or Lean declaration is removed, retitled or renumbered. All 47 files the pull request changes outside the folder lie in roadmap folders it owns.
- Dependency check: `depcheck: 45 roadmaps, 201 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass at this head. `lake env lean` on `Suggested.lean`: six `sorry` warnings and nothing else.
- Pull request text: the paragraph on this roadmap (three old-numbered citations corrected in the Layer 4 dependencies, the downstream-consumer prose and the Néron contract; the `O_C` code span restored; README only) matches the diff. "Eight layers with 42 numbered sections" of PadicPeriodRings: counted 6+9+8+3+3+6+3+4 = 42 at this head.

Overlap check: read PadicPeriodRings (this head), ArithmeticGaloisDuality (main), EulerSystemsAndKolyvaginSystems (main), ModularIwasawaMainConjectures (main); nothing shared: the change moves no object and alters only section numbers. The other open pull requests that touch this pull request's files conflict in other folders, not in this one; no id this README cites is dropped by any of them, and this pull request drops no id of this roadmap.

Source independence: changed passages only; 4 changed passages compared with 0 sources (they are cross-roadmap citations and a code span, with no source wording), none shared; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap builds Selmer groups, Selmer complexes and Iwasawa cohomology with control and duality theorems, in the form used by Mazur–Rubin (2013), Nekovář (2006) and Bloch–Kato for Euler-system bounds and main conjectures. Rests on the README overview and its references.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
