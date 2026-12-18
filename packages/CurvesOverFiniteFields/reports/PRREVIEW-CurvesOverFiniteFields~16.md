# Review of CurvesOverFiniteFields (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `161049f`, whose review accepted it with no remark, and this round read the pull request's title and description against the folder's change and against this head. No sentence of the text is contradicted by this folder, and the folder's change against `main` (six citations of EllipticCurves Layer 3 that now name §3.2, §3.3 or §3.5) is covered by the description's general sentence on single-section citations. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

The previous review (of `161049f`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

Supplier citations of the folder's change against `main` (the folder has no changed passage since `161049f`; these are the five README lines and one docstring the pull request changes, with the cited sections read again at this head, where the README of EllipticCurves is unchanged since `161049f`):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, the `g = 1` item: supersingular is `p ∣ a` | EllipticCurves §3.3 | yes, "The ordinary/supersingular dichotomy" | yes: the geometric definition and `IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E` over a finite field | — |
| 2.4 *Needs:*: the trace recursion | EllipticCurves §3.5 | yes, "The zeta function of `E/𝔽_q`" | yes: `t 0 = 2`, `t 1 = a_q`, `t_{n+2} = a_q·t_{n+1} − q·t_n` | — |
| 4.1 and the docstring of `isSupersingular_iff_isSupersingular_weilPolynomial` | EllipticCurves §3.3 | yes | yes, as the first row | docstring only; the statement is unchanged |
| 4.2: `WeierstrassCurve.zetaFunction` | EllipticCurves §3.5 | yes | yes: the zeta function of `E/𝔽_q` with its count identity `#E(𝔽_{qⁿ}) = deg(1 − π_qⁿ)` | — |
| LMFDB table, row `ec` `a_p` | EllipticCurves §3.2 | yes, "The Frobenius trace" | yes: `frobeniusTrace E = #F + 1 − #E(F)` on `pointCount` | Tau Ceti `WeierstrassCurve.frobeniusTrace_eq_card_point` (`AlgebraicGeometry/EllipticCurve/PointCount.lean`) |

Adversarial table (the diff since `161049f` changes no statement; the row is a statement the pull request's changed text cites):

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 2.4 with EllipticCurves §3.5's recursion, and 4.1's `p ∣ a` criterion (§3.3) against 1.6's `a = 0 ∨ 2v_p(a) ≥ r` | `y² = x³ − x`/𝔽₃ (`a = 0`); `y² + y = x³ + x + 1`/𝔽₂ (`N₁ = 1`, `a = 2`) | `t₂ = 0·0 − 3·2 = −6`, `N₂ = 10 + 6 = 16 = (3+1)²`, as `π² = −3` gives; `t₂ = 4 − 4 = 0`, `N₂ = 5`, roots `1 ± i` with squares `±2i`. `3 ∣ 0` and `a = 0`; `2 ∣ 2` and `2·1 ≥ 1` | recursion and root formula agree; both supersingularity criteria hold on both curves; starting at `t₀ = 1` would give `N₂ = 13` and `7` | none |

The rows for untouched statements stand as in the previous review, of `161049f`.

- Folder against `161049f`: 0 changed lines. Against the merge base (`05dde72`): 12 lines (five citations in the README, one docstring), the same 4 layers, no heading and no Lean declaration removed or restated.
- Pull request text: the title and the quoted description were read against this head. "the 91 changed READMEs" matches the 91 READMEs the pull request changes against `main`; beside them it changes 17 `Suggested.lean` files, and nothing outside `TauCetiRoadmap/`. The description has no entry for this roadmap and needs none: no layer is divided here, and all six changed lines are citations that name a single section, which the opening paragraph's sentence covers. The layer citations of EllipticCurves that remain (the *Needs:* line of 4.1, Layer 4's Dependencies, the supplier contract) each use several sections of Layer 3, so "the rest stay layer citations" holds for them. The list entry "EllipticCurves: 3 → 6" agrees with §§3.1–3.6 at this head.
- Cross-roadmap citations resolved: the six changed ones (EllipticCurves §3.2 once, §3.3 three times, §3.5 twice), each opened at this head.
- Library declarations opened at the Tau Ceti pin: `WeierstrassCurve.frobeniusTrace_eq_card_point` (`AlgebraicGeometry/EllipticCurve/PointCount.lean`; it carries `[Finite F] [W.IsElliptic]`).
- Automatic checks on this head: all passed. Dependency check output: `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: 22 `declaration uses sorry` warnings and nothing else. The file is unchanged since `161049f`, so the elaborated signatures are those already compared with the README.
- Overlaps: one other open pull request changes this roadmap and the two heads merge cleanly; no cited id is dropped by an open pull request, none is defined only by an open revision, and this pull request drops none. The ids two pull requests both add (IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11; ReductiveGroups §3A.8) are in other folders and this roadmap cites none of them.
- Overlap check: read AbelianVarietiesOverFiniteFields, HyperellipticCurves, HypergeometricMotives, WeilConjectures; nothing shared that the change introduces (the changed lines are citations and own nothing).

Source independence: changed passages only; there is no changed passage since `161049f`, and the six lines the pull request changes are citations of a sibling roadmap's sections that cite no source, so 0 passages were compared with 0 sources; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Serre's bound (Serre 1983) and Ihara's bound (Ihara 1981) for curves over finite fields, in the Weil-polynomial vocabulary of the Honda–Tate classification (Tate 1966; Honda 1968; Waterhouse 1969) that the LMFDB's `av.fq` invariants use; this rests on the README's statement of purpose and references.

Scope: mainstream mathematics — arithmetic geometry; the pull request adds no target. Headlines: Serre, C. R. Acad. Sci. Paris 296 (1983), in Serre's Collège de France publication list; Ihara, J. Fac. Sci. Univ. Tokyo 28 (1981), from citing articles; Waterhouse, Ann. Sci. ÉNS (4) 2 (1969), on Numdam; Stichtenoth, Springer 2009, unopened.

Scope check in full (the previous report carried no `Scope:` line). The field: the headline targets (the Riemann hypothesis for function fields in Weil-polynomial form, Serre's and Ihara's bounds, the maximal-curve criterion) are theorems of arithmetic geometry. Published mathematics: venues as in the line above; the central notions (Weil polynomials and numbers, the real Weil polynomial) are Waterhouse's Chapter 2, and the LMFDB knowls are cited as locators for conventions only. Personal mathematics: no cited article or book lists `roed-math` as an author, and the three cited repositories belong to `formal-arithmetic-geometry` and `AxiomMath`; no statement rests on a manuscript of the pull request's author. Importance and fit: the bounds are the standard improvements of the Hasse–Weil bound (Stichtenoth §5.3), and the lowest rung is polynomial combinatorics on Mathlib's `ℤ[X]` and Tau Ceti's function-field library.

## Not verifiable

- The seeded sample (1.1–1.7, 1.10, 1.11, 2.3, 2.4, 3.2, 3.5, 4.2, 4.3) lies in text unchanged since `161049f` and was not re-checked against its sources; of it, only the citations in 2.4 and 4.2 that the pull request changes were re-read, against EllipticCurves.
- The locators the README's references call uncertified (Stichtenoth, Serre 1983, Ihara, Tate, Honda and the like) are untouched and were not reopened; the texts of Serre 1983, Ihara 1981 and Stichtenoth were not read, only their bibliographic data.
- The description is quoted up to a cut; what follows the cut was not read this round.

## Source issues

- none

## For the human reviewers

- none
