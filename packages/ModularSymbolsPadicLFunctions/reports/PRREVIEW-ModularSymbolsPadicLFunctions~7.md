# Review of ModularSymbolsPadicLFunctions (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in this folder since `18b4017`, together with a first reading of the pull request's title and description against this folder's change. The six citations of PadicPeriodRings, read again against that roadmap as this head has it (it changed since `18b4017`), each still point to the section that states what is cited, and the description says of this folder what the head does. There is no finding, no small correction and no format note; one decision of the human reviewers was applied.

## Previous findings

- none: the previous report, of `18b4017`, carried no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| §3.0 decency: de Rham kernel of `H¹(ℚ_p, ad ρ_f) → H¹(ℚ_p, B_dR ⊗ ad ρ_f)`, citing PadicPeriodRings §§3.1–3.3 (lines 1807, 2531, 2701) | `V = ℚ_p` over `K = ℚ_p`, `p` odd and `p = 2` | `dim H¹ = 2` (also for `p = 2`: `ℤ_2^× ≃ ±1 × ℤ_2`); kernel `= H¹_f`, dim `0 + 1 = 1`, since `φ = p⁻¹ ≠ 1` on `D_cris(ℚ_p(1))`. Supplier: action §3.1, topology §3.2, `g(t) = χ(g)t` §3.3 | Pass |
| Supplier-table row for PadicPeriodRings (line 2730) and the lists of lines 1734, 2049 | the 19 cited section ids at this head | 3 + 3 + 6 + 3 + 4 = 19 headings exist; §4.1/4.3 envelope and `A_cris`, §5.1 `φ(t) = pt`, §6.1 `D_cris`, `D_dR`, §7.1 fixed fields `K₀`, `K` | Pass |
| Description's migration table against this folder's 6 replaced lines | old §1.5; old §§3, 4.1–4.3 | table: §1.5 → §§3.1–3.3; §3 → §§4.1–4.3; §4.1 → §§5.1–5.6; §4.2 → §§6.1–6.3; §4.3 → §§7.1–7.4. Head lines: the same five ranges | Pass |

The rows for untouched statements stand as in the previous review, of `18b4017`.

- Source locators checked against a text: 0. The folder did not change, so no sampled target contains a changed passage; the seeded sample falls in none.
- Cross-roadmap citations resolved: the 6 citations of PadicPeriodRings (lines 1734, 1807, 2049, 2531, 2701, 2730) against `TauCetiRoadmap/PadicPeriodRings/README.md` at this head, which changed by 193 insertions and 89 deletions since `18b4017`; 6 of 6 correct. Sections opened: §§3.1–3.3, 4.1, 4.3, 5.1, 6.1, 7.1 and all layer and section headings (8 layers, 42 sections).
- Record of the roadmap: against the merge base `e13c39f` the folder differs by 6 replaced lines of the README; no layer, section or item removed, renumbered or retitled; `Suggested.lean` unchanged.
- Dependency check output: `depcheck: 46 roadmaps, 175 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: the two `sorry` warnings (lines 75 and 100), no error.
- Files changed outside the folder: none outside the other roadmap folders this pull request owns (the three-dot diff against main, with those folders excluded, is empty).
- Pull request text: title and description read against this folder's change and the head. Checked: merge base `e13c39f`; 8 layers and 42 numbered sections in PadicPeriodRings; main's README there has top-level sections 0–4; the migration table gives this folder's new numbers; consumer repairs in Needs lists, dependency summaries, supplier tables and prose are what this folder shows; no Lean declaration of this folder changed. No sentence is contradicted and nothing a reader of this folder must know is left out.
- Open pull requests changing this roadmap: two tree-wide revisions (citation ids; sectioning) keep the old PadicPeriodRings numbers on these six lines at their heads; the description's audit table names both and says they keep the migrated numbers when they rebase, which is the order the human reviewers' decision gives.

Overlap check: read PadicFamilies, ModularIwasawaMainConjectures, ModularForms; nothing shared (no object moved: the period rings and period functors stay owned by PadicPeriodRings and are cited, not restated).

Source independence: changed passages only; 0 passages changed in the folder since `18b4017`, so 0 passages compared with 0 sources; largest share [PS], 66 of about 153 locators as counted when the roadmap was reviewed in full; contents not compared (no layer added, removed or reordered).

Research link: The README's layers reach the Pollack–Stevens construction of p-adic L-functions by overconvergent modular symbols (2011), their critical-slope sequel (2013), Bellaïche's critical p-adic L-functions and Pollack's supersingular decomposition; PadicFamilies and ModularIwasawaMainConjectures consume them. Rests on the README's summary and references.

## Not verifiable

- none in the changed or affected passages (they carry no source locator).

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new numbering of PadicPeriodRings was applied: this folder's six citations were checked by subject under the new numbers (README lines 1734, 1807, 2049, 2531, 2701, 2730), and the old numbers were not asked for.
