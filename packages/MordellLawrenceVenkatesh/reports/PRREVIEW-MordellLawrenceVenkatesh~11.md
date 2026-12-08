# Review of MordellLawrenceVenkatesh (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `18b4017`, with the pull request's title and description read against this head. The folder's one change against main, the supplier contract citing PadicPeriodRings §§6.1–6.3, 7.1–7.3 on the carriers of §§3.1–3.3, 5.1–5.6, still matches PadicHodgeTheory §3.3 and PadicPeriodRings as they stand after the supplier edits made since; the description states nothing this head contradicts. Accepted with no finding and no small correction; two format notes carried over on untouched text, neither blocking; nothing for a human to decide.

## N01 — Untouched text: the heading of Layer LV.7 and the title of §7.9 are the title of LV20 §6

`README.md`, lines 1759 and 1869: "Rational points on the base of an abelian-by-finite family" is word for word the title of Section 6 in the contents of LV20 (LV20 line 25). A title naming the mathematics, for example "Finiteness of rational points with few short Frobenius orbits", would be the roadmap's own. For a separate pull request.

## N02 — Untouched text: five targets have no `*Needs:*` line

`README.md`, §§0.22, 0.23, 9.10, 10.3 and 10.4 end at their locator with no line saying what they use. For a separate pull request.

## Previous findings

- The previous report (of `18b4017`) had no finding (no R01) and no small correction.
- Its format notes N01 and N02 — not repaired (untouched text; the folder did not change): written again as N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Supplier contract (line 2773): PadicHodgeTheory §3.3 supplies period functors from PadicPeriodRings §§6.1–6.3, 7.1–7.3 on carriers of §§3.1–3.3, 5.1–5.6 | each cited id at this head, after 270 changed supplier lines since `18b4017` | PadicHodgeTheory §3.3 still opens with "PadicPeriodRings §§6.1–6.3, 7.1–7.3's `D_dR,D_cris,D_st`"; PadicPeriodRings §6.1 needs §§3.1–3.3, 5.1, 5.5; §7.1 needs §§2.8, 3.1–3.3, 5.1–5.6; all 15 headings present | Holds | none |
| Same contract: exactness and strictness on de Rham objects, tensors, duals, determinants, de Rham finite induction, unramified crystalline induction | PadicHodgeTheory §3.3 third paragraph at this head | "exact on de Rham objects and preserves tensors, duals and determinants"; induction from `F'` to `F` is restriction of scalars of `D_dR`; crystalline analogue requires `F'/F` unramified: same hypotheses as the contract | Holds | none |
| PadicPeriodRings §§6.1, 7.1 (cited): scalar fields of the functors, now over a general perfect-residue base | `V = 0`; `V = ℚ_p`, `K/K₀` ramified; `K` finite over `ℚ_p` (this roadmap's case) | 0 for all three (§6.3 Check); `D_dR = K`, `D_cris = K₀` (§7.1 fixed fields), distinct for `e > 1`; finite `K/ℚ_p` has finite, hence perfect, residue field, so is covered | Consistent | none |
| Description: "eight layers with 42 numbered sections" and the list of eight layer titles | recount on PadicPeriodRings at this head | 6+9+8+3+3+6+3+4 = 42; the eight `## Layer k` headings agree word for word with the list (Layers 1 and 2 were retitled since `18b4017`, and the list has the new titles) | Holds | none |
| Description: migration rows old §4.2 → §§6.1–6.3, old §4.3 → §§7.1–7.3 (the rows this folder's line follows) | merge-base README of PadicPeriodRings against head | base §4.2 "The general-base invariant functors", §4.3 "Fixed fields, regularity and the fundamental period identity"; head §6.1–6.3 functors, §7.1 fixed fields, §7.2 regularity, §7.3 predicates | Holds | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `18b4017`.

- Cross-roadmap citations resolved: 15 PadicPeriodRings section ids and PadicHodgeTheory §3.3 (read in full) at this head; the supplier diff since `18b4017` retitles PadicPeriodRings Layers 1, 2 and §§1.3, 1.4, 7.3 but renumbers nothing.
- Record: against the merge base `e13c39f` the folder differs in one README line; no layer, item or id removed or renumbered; `Suggested.lean` identical.
- Pull request text against the head: the Lean diff of the whole pull request (five `Suggested.lean` files) is docstring and comment text only, as the description says; the merge base is `e13c39f`, as it says; the Colmez example is cited in PadicPeriodRings §5.6 (p. 24, before Proposition III.2.1); no `DerivedModuleAlgebra §1.T.1` citation remains in PadicPeriodRings; the old README had top-level sections 0–4; the immutable Tau Ceti revision `f98bd9c` is linked there three times. "Updates the affected roadmap and Suggested.lean citations" covers this folder's one line. No sentence contradicted, no change of this folder left unstated.
- Changes outside the folder: every changed path of the pull request lies in a roadmap folder that is the pull request's own.
- Dependency check: `depcheck: 46 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/MordellLawrenceVenkatesh/Suggested.lean`: one `declaration uses sorry` (59:8), nothing else. Automatic checks: all passed.
- Source locators checked: 0 new (the folder did not change; the seeded sample lies wholly in untouched text and was not re-verified).

Overlap check: read GaloisSectionsPadicPeriodMaps, MappingClassGroupsAndCanonicalRepresentations, MordellLawrenceVenkateshPartII; nothing shared (no ownership changed; no open pull request drops an id this roadmap cites; the one other open pull request touching the folder, the pin bump, merges cleanly with this one).

Source independence: changed passages only; 0 passages compared (the folder did not change since `18b4017`; its one line against main is a list of another roadmap's section numbers); largest share LV20, 111 of about 147 locators by a pattern count; no layer added, removed or reordered, so contents were not compared again.

Research link: Layers LV.2–LV.4 and LV.7 are the period-map method and Proposition 5.3 of Lawrence–Venkatesh (2020, LV20); LV.8–LV.10 prove full monodromy of the Kodaira–Parshin family, their Theorem 8.1, giving a second proof of Mordell's conjecture. Rests on the README summary and LV20 §§1, 5–8.

## Not verifiable

- GX13, BO78 and Fal83 locators: in untouched text, outside this incremental re-review; not re-opened.
- The description's audit of 406 open pull requests and its count of 2,326 resolved citations: not recomputed; neither describes this folder.

## Source issues

- none

## For the human reviewers

- The decision on the new PadicPeriodRings numbering was applied: this folder's one citation was checked by subject under the new numbers (§§6.1–6.3, 7.1–7.3 functors and predicates; §§3.1–3.3, 5.1–5.6 carriers), and no old number was asked for.
