# Review of DeterminantsOfThetaLiftChains (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/DeterminantsOfThetaLiftChains/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `3bbfe1e`. Accepted. There are no findings, no small corrections and no format notes. Section 5.9 now calls the result it cites "the proportionality of periods", which matches the retitled WeilRepresentationsOnBanachSpacesOfData §7.4 (c) at this head. In [ShortProof], both outer steps of a diagonal turn apply that result, and statements 5.9 (a) and (b) agree with the formal theorems. One fact about the roadmap's main source is left for the human reviewers.

## Verified sound

| Statement | Instances tried | Roadmap side | Source or supplier side | Result |
|---|---|---|---|---|
| 5.9, method (changed): the first and third steps of a diagonal turn | turn at `(j, j)`, `j < m` | both steps cited as WeilRepresentationsOnBanachSpacesOfData §7.4 (c), now "the proportionality of periods" | `isProportional_of_columnPeriod` (DiagonalTurns.lean l.345) and `IsProportional.exists_rowPeriod_eq_mul` (l.378) both apply `seesaw_periods` (Seesaw.lean l.653) | agrees |
| 5.9 (a), diagonal turn | `m = 1`, `i = j = 0` | factor `#(O_E/𝔪)^{2n_1}`; `\|c\| = R^turn_00` up to a norm power | `vectorCountBound = #R^(2·n_m)` (PathData.lean l.506); constant `c/c_line` with `‖c_line‖²·#R^{rk S} = 1`, a norm power | agrees |
| 5.9 (a), turn off the diagonal | `i < j < m`; `𝔪 = O_E` | factor `#^{2n_m}`, which is `1` at `𝔪 = O_E` | 5.8 gives factor `1`, raised by `mono` because `1 ≤ #^{2n_m}` (l.635, l.643); `1` at `𝔪 = O_E` | agrees |
| 5.9 (b) | `m = 0`; `m = 2` | `m = 0`: factor `#^0 = 1`, empty product `1`; `m = 2`: factor `#^{8n_2}`, four ratios | `TransfersPeriods.refl`; induction over the `m²` turns gives `vectorCountBound^4 = #^{8n_2}` and `HasAbsUpToNormPower.prod` (l.650) | agrees |
| §7.4 (c) as restated in the *Needs:* of 5.9 | `J = ∅`; `W_o = ∅` with `c_o ≠ 0` | `J = ∅`: the conclusion is vacuous; empty `W_o`: (i) forces `β_r = 0`, and the conclusion holds with `β = 0` | supplier lines 2024–2033: same maps `M: S′ → T` and `N: S → T′`, same kernel identity (ii) | agrees |
| §6.8 (c), the flip for lines, in the *Needs:* of 5.9 | `𝔪 = O_E`; rank `n` | `\|c\|²·#^n = 1`; at `𝔪 = O_E`, `\|c\| = 1` and `D̂ = D` | `exists_columnLineKernel_eq` (l.410): `‖c‖²·#R^{rk S} = 1`; supplier: `\|c\|²·#R_𝔪^{\|n\|} = 1` | agrees |
| Theorem C (6.3), headline (untouched) | method arithmetic, `L = (log b)⁴`; Lean docstring | `c + 2δ ≥ d·h_main − d(b + faL) − db ≥ d(h_main − 2faL)` when `2b ≤ faL`; the stated bound with `3faL` is weaker | docstring has the same hypotheses (`n ≥ (1 − 4/b²)d`, index `≤ δ`, covolume `≤ c`); not statable, carriers missing | agrees |

- Source locators checked against the text: the pointer line of 5.9 (3 declarations at DiagonalTurns.lean l.410, 627, 650) and the four [ShortProof] declarations in its *Needs:* line (Seesaw.lean l.472, 620, 653; Flip.lean l.579), all at commit 72fead1. The other 14 targets of the seeded sample are in sections the change does not touch or affect.
- Supplier sections resolved: WeilRepresentationsOnBanachSpacesOfData §6.8 and §7.4, both at this head and on main; internal sections 3.12, 5.1, 5.3 and 5.8.
- Library declarations opened at the pin, as named in the Lean docstring: `NumberField.IsCMField` (NumberTheory/NumberField/CMField.lean:70), `NumberField.AdeleRing` (NumberTheory/NumberField/AdeleRing.lean:56), `IsDedekindDomain.FiniteAdeleRing` (RingTheory/DedekindDomain/FiniteAdeleRing.lean:95) and `Matrix.unitaryGroup` (LinearAlgebra/UnitaryGroup.lean:105).
- The README at the merge base against this head: 6 layers, with no heading removed, added or retitled. Items 5.9 (a) and (b) are unchanged, no id is dropped, and no other open pull request changes this roadmap.
- Coverage of the renaming: the README has no other use of "seesaw" for §7.4 (c). Line 901 refers to Kudla's seesaw identity of the literature. None of the 15 headings that the pull request retitles elsewhere is cited here.
- Elaboration of `Suggested.lean`: exit 0 and no output. The file declares nothing, so there were no signatures to compare with `#check`.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Pull-request text: the table row for this folder (the seesaw for periods → the proportionality of periods) and "No statement, hypothesis, formula, section number or citation in a dependency statement" agree with the diff. This folder's `Suggested.lean` does not change.

Overlap check: read SeesawForThetaChains, ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, SiegelWeilAndRallisFormulasOnUnitaryGroups, NormsOfThetaLiftsAndExchangeIdentities, WeilRepresentationsOnBanachSpacesOfData and ThetaLiftChainsAndTheSeesawIdentity. The one object the change touches, the proportionality of periods, is owned by WeilRepresentationsOnBanachSpacesOfData §7.4 (c) and cited here. SeesawForThetaChains §6.14 owns a seesaw identity of the literature's kind, which is a different statement. Nothing else the change affects is shared.

Source independence: changed passages only. Two passages (the method paragraph of 5.9 and the opening of its *Needs:* line) were compared with 1 source, [ShortProof] (the DiagonalTurns.lean module docstring and the docstrings of Seesaw.lean). The longest shared run is 6 words, "the lift and the transposed lift", the standard name of the two objects. The source with the largest share of the locators is ShortProof, with 44 of about 67. Arrangement was not compared, because the change adds, removes or reorders no layer.

Research link: Theorem C is the lower bound in the route of [ShortProof] (grh-lean, Alpöge's proof, 2026) to the Riemann hypothesis for Dirichlet L-functions. Layers 2 and 3 rest on the Rallis inner product and Siegel–Weil formulas (Rallis 1984; Kudla and Rallis 1994; Gan, Qiu and Takeda 2014) and on Kudla's seesaw (1984). This rests on the README's Summary and References.

## Not verifiable

- none

Automatic checks set aside as false positives: the TeX-syntax scan flagged line 329 twice. That line continues a code span opened on line 328 (the Hecke polynomial `H_w(X)`): a code span may run over a line break, so the exponent and subscript on line 329 are inside code.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof] (README References), an unpublished 2026 formal Lean proof (grh-lean, commit 72fead1, Apache 2.0), cited at 44 of about 67 locators. The changed section 5.9 is marked "particular to this proof" and cites no refereed source.
