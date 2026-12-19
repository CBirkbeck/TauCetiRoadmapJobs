# Review of CurvesOverFiniteFields (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `d6ad8f0`, whose review accepted it with no remark, and this round read the pull request's title and description as they stand now against the folder's change and against this head. No sentence of the text is contradicted by this folder, and the folder's change against `main` (six citations of EllipticCurves Layer 3 that now name §3.2, §3.3 or §3.5) is covered by the description's general sentence on single-section citations. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

The previous review (of `d6ad8f0`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

Supplier citations of the folder's change against `main` (the folder has no changed passage since `d6ad8f0`; these are the five README lines and one docstring the pull request changes, with the cited sections read again at this head, where the README of EllipticCurves is unchanged since `d6ad8f0`):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, the `g = 1` item: supersingular is `p ∣ a` | EllipticCurves §3.3 | yes, "The ordinary/supersingular dichotomy" | yes: `IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E` over a finite field | — |
| 2.4 *Needs:*: the trace recursion | EllipticCurves §3.5 | yes, "The zeta function of `E/𝔽_q`" | yes: `t 0 = 2`, `t 1 = a_q`, `t_{n+2} = a_q·t_{n+1} − q·t_n` | — |
| 4.1 and the docstring of `isSupersingular_iff_isSupersingular_weilPolynomial` | EllipticCurves §3.3 | yes | yes, as the first row | docstring only; the statement is unchanged |
| 4.2: `WeierstrassCurve.zetaFunction` | EllipticCurves §3.5 | yes | yes: the zeta function of `E/𝔽_q` and its trace sequence | — |
| LMFDB table, row `ec` `a_p` | EllipticCurves §3.2 | yes, "The Frobenius trace" | yes: `frobeniusTrace E = #F + 1 − #E(F)` | — |

Adversarial table (the diff since `d6ad8f0` changes no statement; the row is a statement the pull request's changed text cites):

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 2.4's point counts through EllipticCurves §3.5's recursion, and §3.3's `p ∣ a` against 1.6's `a = 0 ∨ 2v_p(a) ≥ r` | `y² = x³ − x`/𝔽₃ (`a = 0`); `y² + y = x³ + x + 1`/𝔽₂ (`N₁ = 1`, `a = 2`); `T² − 2T + 8` at `q = 8` | `t₂ = 0 − 3·2 = −6`, `N₂ = 9 + 1 + 6 = 16`; `t₂ = 4 − 4 = 0`, `N₂ = 5`. `3 ∣ 0`, `a = 0`; `2 ∣ 2`, `2·1 ≥ 1`. At `q = 8`: `2 ∣ 2` but `2·1 < 3` | recursion and root formula agree; the two criteria agree for `r ≤ 2` and differ on the polynomial at `r = 3`, as the Conventions say | none |

The rows for untouched statements stand as in the previous review, of `d6ad8f0`.

- Folder against `d6ad8f0`: 0 changed lines. Against the merge base (`05dde72`): 12 lines (five citations in the README, one docstring), the same 4 layers, no heading and no Lean declaration removed or restated.
- Pull request text: the title and the quoted description were read against this head. "the 91 changed READMEs" matches the 91 READMEs the pull request changes against `main`; beside them it changes 17 `Suggested.lean` files, and nothing outside `TauCetiRoadmap/`. The merge base is `05dde72`, as the description says. The description has no entry for this roadmap and needs none: no layer is divided here, and all six changed lines are citations that name a single section, which the opening paragraph's sentence covers. The layer citations of EllipticCurves that remain (the *Needs:* line of 4.1, Layer 4's Dependencies, the supplier contract) each use several sections of Layer 3, so "the rest stay layer citations" holds for them. The list entry "EllipticCurves: 3 → 6" agrees with §§3.1–3.6 at this head.
- Cross-roadmap citations resolved: the six changed ones (EllipticCurves §3.2 once, §3.3 three times, §3.5 twice), each opened at this head.
- Automatic checks on this head: all passed. Dependency check output: `depcheck: 51 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check output: `sections: 0 finding(s) against 05dde72c24b2 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean` at the pins: 22 `declaration uses sorry` warnings and nothing else. The file is unchanged since `d6ad8f0`, so the elaborated signatures are those already compared with the README.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none. The id two pull requests both add (ReductiveGroups §3A.8) is in another folder and this roadmap does not cite ReductiveGroups.
- Overlap check: read AbelianVarietiesOverFiniteFields, HyperellipticCurves, HypergeometricMotives; nothing shared that the change introduces (the changed lines are citations and own nothing).

Source independence: changed passages only; there is no changed passage since `d6ad8f0`, and the six lines the pull request changes are citations of a sibling roadmap's sections that cite no source, so 0 passages were compared with 0 sources; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Serre's bound (Serre 1983) and Ihara's bound (Ihara 1981) for curves over finite fields, in the Weil-polynomial vocabulary of the Honda–Tate classification (Tate 1966; Honda 1968; Waterhouse 1969) that the LMFDB's `av.fq` invariants use; this rests on the README's statement of purpose and references.

Scope: mainstream mathematics — arithmetic geometry; the pull request adds no target. Headlines: Serre, C. R. Acad. Sci. Paris 296 (1983), in Serre's Collège de France publication list; Ihara, J. Fac. Sci. Univ. Tokyo 28 (1981), from citing articles; Waterhouse, Ann. Sci. ÉNS (4) 2 (1969), on Numdam; Stichtenoth, Springer 2009, unopened.

## Not verifiable

- The seeded sample (1.2, 1.4, 1.7, 1.8, 1.10, 1.11, 2.2, 2.3, 2.4, 3.2–3.5, 4.2, 4.3) lies in text unchanged since `d6ad8f0` and was not re-checked against its sources; of it, only the citations in 2.4 and 4.2 that the pull request changes were re-read, against EllipticCurves.
- The locators the README's references call uncertified are untouched and were not reopened.
- The counts the description reports from the repository's section checker over all roadmaps (CYCLE, UNRESOLVED, HELD, NO-NEEDS, UNSECTIONED, SLUG) were not recomputed; none of the lines it singles out is in this folder, and the section check of this roadmap reports nothing.
- The description's entries for other roadmaps were read only where they bear on this folder (EllipticCurves); the description is quoted up to a cut, and what follows the cut was not read.

## Source issues

- none

## For the human reviewers

- none
