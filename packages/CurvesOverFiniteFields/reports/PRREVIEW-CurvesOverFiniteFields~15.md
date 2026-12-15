# Review of CurvesOverFiniteFields (pull request #4629 at 161049f)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `279a23c`, whose review accepted it with no remark, and this round read the pull request's title and description against the folder's change and against this head. No sentence of the text is contradicted by this folder, and the folder's change (six citations of EllipticCurves Layer 3 that now name §3.2, §3.3 or §3.5) is covered by the description's general sentence on single-section citations. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

The previous review (of `279a23c`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

Supplier citations of the folder's change against `main` (the folder has no changed passage since `279a23c`; these are the five README lines and one docstring the pull request changes, with the cited sections read at this head, where EllipticCurves' Layer 3 is the same text as at `279a23c`):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, the `g = 1` item (README line 152): supersingular is `p ∣ a` | EllipticCurves §3.3 | yes, "The ordinary/supersingular dichotomy" | yes: `IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E` over a finite field | — |
| 2.4 *Needs:* (line 810): the trace recursion | EllipticCurves §3.5 | yes, "The zeta function of `E/𝔽_q`" | yes: `t 0 = 2`, `t 1 = a_q`, `t_{n+2} = a_q·t_{n+1} − q·t_n` | — |
| 4.1 (lines 957–958) and the docstring of `isSupersingular_iff_isSupersingular_weilPolynomial` | EllipticCurves §3.3 | yes | yes, as the first row | docstring only; the statement is unchanged |
| 4.2 (line 983): `WeierstrassCurve.zetaFunction` | EllipticCurves §3.5 | yes | yes: the zeta function of `E/𝔽_q` and its point-count form | — |
| LMFDB table, row `ec` `a_p` (line 1233) | EllipticCurves §3.2 | yes, "The Frobenius trace" | yes: `frobeniusTrace E = #F + 1 − #E(F)` on `pointCount`, with no `[IsElliptic]` hypothesis | Tau Ceti `WeierstrassCurve.frobeniusTrace_eq_card_point` (`AlgebraicGeometry/EllipticCurve/PointCount.lean`) |

Adversarial table (the diff since `279a23c` changes no statement; the row is a statement the pull request's changed text cites):

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| LMFDB row `ec` `a_p`: EllipticCurves §3.2's `frobeniusTrace` is `q + 1 − N_1` of 4.1 | `y² = x³ − x`/𝔽₃; `y² + y = x³ + x + 1`/𝔽₂ | `x³ − x = 0` for all three `x`: 3 affine points + 1, `N₁ = 4`, `a = 0`, `0 ≤ 12`; no affine point, `N₁ = 1`, `a = 2`, `4 ≤ 8` | both conventions give the same `a`; counting affine points only would give `a = 1` and `a = 3` (`9 > 8`) | none |

The rows for untouched statements stand as in the previous review, of `279a23c`.

- Folder against `279a23c`: 0 changed lines. Against the merge base: 12 lines (five citations in the README, one docstring), the same 4 layers, no heading and no Lean declaration removed or restated.
- Pull request text: the title and the description's prose were read in full (including the part past the quoted cut) against this head. "against `main` it changes 88 READMEs" matches the 88 changed READMEs; beside them the pull request changes 11 `Suggested.lean` files, all in its own roadmap folders, and nothing outside `TauCetiRoadmap/`. The description has no entry for this roadmap and needs none: no layer is divided here, and all six changed lines are citations that name a single section, which the opening paragraph's sentence covers. The layer citations of EllipticCurves that remain (the *Needs:* line of 4.1, Layer 4's Dependencies, the supplier contract) each use several sections (§§3.2, 3.3, 3.4, 3.5), so "the rest stay layer citations" holds for them.
- Cross-roadmap citations resolved: the six changed ones (EllipticCurves §3.2 once, §3.3 three times, §3.5 twice). EllipticCurves changed elsewhere in the pull request since `279a23c` (Layers 4, 6, 7 and its contracts); its Layer 3 did not.
- Library declarations opened at the Tau Ceti pin: `WeierstrassCurve.frobeniusTrace_eq_card_point` (`AlgebraicGeometry/EllipticCurve/PointCount.lean`).
- Automatic checks on this head: all passed. Dependency check output: `depcheck: 33 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: 22 `declaration uses sorry` warnings and nothing else. The file is unchanged since `279a23c`, so the elaborated signatures are those already compared with the README.
- Overlaps: one other open pull request changes this roadmap and the two heads merge cleanly; no cited id is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none. The ids two pull requests both add (IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11; ReductiveGroups §3A.8) are in other folders and this roadmap cites none of them.
- Overlap check: read AbelianVarietiesOverFiniteFields, HyperellipticCurves, HypergeometricMotives, WeilConjectures; nothing shared that the change introduces (the changed lines are citations and own nothing).

Source independence: changed passages only; there is no changed passage since `279a23c`, and the six lines the pull request changes are citations of a sibling roadmap's sections that cite no source, so 0 passages were compared with 0 sources; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Serre's bound (Serre 1983) and Ihara's bound (Ihara 1981) for curves over finite fields, in the Weil-polynomial vocabulary of the Honda–Tate classification (Tate 1966; Honda 1968; Waterhouse 1969) that the LMFDB's `av.fq` invariants use; this rests on the README's statement of purpose and references.

## Not verifiable

- The seeded sample (1.1–1.4, 1.8, 1.9, 2.1, 2.4, 3.1–3.3, 3.5, 4.1–4.3) lies in text unchanged since `279a23c` and was not re-checked against its sources; of it, only the citations in 2.4, 4.1 and 4.2 that the pull request changes were re-read, against EllipticCurves.
- The locators the README's references call uncertified (Stichtenoth, Serre 1983, Ihara, Tate, Honda and the like) are untouched and were not reopened.

## Source issues

- none

## For the human reviewers

- none
