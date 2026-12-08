# Review of DimensionalStability3Plus1 (pull request #3910 at d332e5a)

**Verdict:** accepted

**Summary.** Accepted: the 38 changed lines alter citations and one remark, no statement, and no finding remains. The new year for Ehrenfest (1918, communicated 26 May 1917) and the new account of Tangherlini's abstract are both right, read at the Academy's archive and on the publisher's page; but Ehrenfest's orbit discussion is in his §1 and Appendix I, not in the §2 the README cites, and the repair withdrew a correct derivation of the sharp constant `−k²/4`. Four small corrections and two format notes, none blocking; the scope and licence questions stay with the human reviewers.

## C01 — Ehrenfest's §2 is about the rotation–translation dualism; the orbit stability cited in 1.1–1.3 is in his §1 and Appendix I

A reader who opens the paper at "§2" (the Source lines of 1.2 and 1.3, lines 25 and 30, and "§1–2" in 1.1, line 20) finds the count of rotations against translations and the electric and magnetic field components in `R_n`, with no orbit in it. The planetary motion is §1, "Gravitation and planetary motion", printed pages 200–202: the potential `−κMm/((n−2) r^(n−2))`, the radial equation, and the table on page 201 (circular trajectories stable for `n = 2, 3`, unstable for `n > 3`); the discussion of the radial equation it refers to is Appendix I, pages 205–206. Write "§1 (pp. 200–202) and Appendix I (pp. 205–206)" in the three Source lines. The year, the volume, the page range and the communication date in the reference list agree with the printed article and with the Academy's citation ("Proceedings, 20 I, 1918, pp. 200–209").

## C02 — The sharp constant `−k²/4` of 3.4 does follow from a supplier this roadmap already uses, so "not derived in this roadmap; it needs a primary citation" sends the reader away for nothing

The sentence at line 75 now says the constant "is quoted from standard hydrogen theory and is not derived in this roadmap; it needs a primary citation before use". The value is right (for `u = e^(−k|x|/2)`: `∫|∇u|² = (k²/4)‖u‖²`, `∫u²/|x| = (k/2)‖u‖²`, form `−(k²/4)‖u‖²`), and the derivation the earlier text gave was right too: HardyAndRellichInequalitiesInSeveralVariables 1.1 allows `p = 1`, and at `p = 1, s = 0, n = 3` its constant is `p/(n + s − p) = 1/2`, so for `u²` one gets `∫u²/|x| ≤ ½∫|∇(u²)| ≤ ‖u‖ ‖∇u‖`, hence `T − kW ≥ T − k‖u‖√T ≥ −(k²/4)‖u‖²`. Restoring "the sharp bound is `−(k²/4)‖u‖²`, from HardyAndRellichInequalitiesInSeveralVariables 1.1 at `p = 1, s = 0, n = 3` applied to `u²`" makes the remark self-supporting again; no outside citation is needed.

## C03 — "the all-coupling statement for `-β / r²`" in the Source line of 3.3 names the wrong potential

Statement 3.3 is about the scaling functional of `−k/r^(d−2)` in every `d ≥ 3`; `−β/r²` is its `d = 4` instance (and the three-dimensional potential of the Landau–Lifshitz citation in 3.2). Write "the all-coupling statement for `−k/r^(d−2)`" (line 70). The rest of the line is accurate: the abstract on the publisher's page proposes stable bound orbits or "states" as a postulate, says it excludes `n > 3`, and mentions the `n`-dimensional Schrödinger hydrogen atom only as briefly considered; it has no coupling-uniform statement.

## C04 — The description still gives the derivation of the sharp constant that the head withdrew

The description says Layer 3.4 "adds the sharp-constant remark `-(k²/4)‖u‖²` from `HardyAndRellichInequalitiesInSeveralVariables` 1.1 (`p=1, s=0, n=3`)"; the head says the constant is not derived here. If C02 is applied the sentence is true again as it stands; otherwise it should read "notes the sharp constant `−k²/4` without derivation". The description also leaves out that the Tangherlini §2 and §3 locators were dropped (1.2, 3.1, 3.3 now cite the abstract or no external source) and that Ehrenfest is dated 1918.

## N01 — Two sentences leave work open in the text: "exact lemma names to be checked in Lean before use" (2.2, line 50) and "it needs a primary citation before use" (3.4, line 75)

A README is read as timeless. For 2.2 the names the earlier text gave exist at the pin and can simply be restored: `Real.sin_lt` (Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean) and `Real.continuous_sinc` (Mathlib/Analysis/SpecialFunctions/Trigonometric/Sinc.lean, with `Real.sinc 0 = 1`). For 3.4 see C02.

## N02 — 4.2 still cites "Landau–Lifshitz (1977), §35, p. 114" while 3.1, 3.2, 3.4 and the reference list now give "Vol. 3, §35, pp. 114–116"

One form throughout (line 90).

## Questions for the author

- Does Martini–Shcherba state both bounds, `6` and `8`, with their equality cases, in §1 on printed page 70? The publisher's page again returned a server error, so I could not open it.
- Does §35 of the 1977 edition end on page 116? I could not read the book; the content attributed to it (critical `γ = 1/4` for `−β/r²` in three dimensions) agrees with the Hardy constant `(3 − 2)²/4` in the units `ħ = 2m = 1`.

## Previous findings

- N01 — repaired: "S. Gołąb, *Quelques problèmes métriques de la géométrie de Minkowski* (in Polish, French summary), Trav. Acad. Mines Cracovie (Prace Akademii Górniczej w Krakowie) 6 (1932), 1–79".

The previous report's questions on the year of Ehrenfest's volume and on Tangherlini §3 are answered by this head (1918, verified; the §3 locator is withdrawn).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2–1.3 (Source lines changed): `G'(r₀) = (d−4) k r₀^(−d)`, negative iff `d < 4` | `k = r₀ = 1`, `d = 3, 4, 5` with `L² = k r₀^(4−d)` | `d=3`: `−3 + 2 = −1`; `d=4`: `G ≡ 0`, `G' = 0`; `d=5`: `−3 + 4 = 1`. Ehrenfest p. 201: stable `n = 3`, unstable `n > 3` | true; source agrees, at §1 not §2 | C01 |
| 3.3 `bddBelowAllCouplings_iff` (Source line changed) | `d = 3, 4, 5`, `T = W = 1` | `d=3`: min `−k²/4` at `λ = k/2`; `d=4`: `(1 − k)λ²`, unbounded for `k = 2`; `d=5`: `λ² − kλ³ → −∞` | true; abstract supports only the selection of `n = 3` | C03 |
| 3.4 sharpness remark for `coulombForm_three_ge` (changed) | `u = e^(−k r/2)`; supplier 1.1 at `p=1, s=0, n=3` on `u²` | `T = k²N/4`, `W = kN/2`, form `−k²N/4`; constant `1/2`: `W ≤ ‖u‖√T`, `s² − k‖u‖s ≥ −k²‖u‖²/4` | true; derivable from the supplier | C02 |
| 3.2 Source (changed): critical `γ = 1/4` for `−β/r²`, `d = 3` | Hardy constant at `n = 3`, `ħ = 2m = 1` | `(n−2)²/4 = 1/4`, so `β ≤ 1/4`; at `n = 4`: `1`, as 3.4 states | consistent; book not read | none |
| 2.2 (Source line changed): `2n sin(π/n) < 2π`, limit `2π` | `n = 3, 6`; `n → ∞` | `5.196 < 6.283`; `6 < 6.283`; `2π · sinc(π/n) → 2π · 1` | true; both lemmas exist at the pin | N01 |

The rows for the untouched statements stand as in the previous review, of `3308720`; the diff changes no statement.

- Source locators checked against the text: Ehrenfest, the Academy's digital library copy, all ten printed pages (200–209): §1 pp. 200–202, table p. 201, §2 from p. 202, Appendix I pp. 205–206, communication date on p. 200; Tangherlini, the abstract on the publisher's page and the DOI record (Nuovo Cimento 27, issue 3, 636–651, 1963).
- Library declarations opened at the pin: `Real.sin_lt` (Mathlib/Analysis/SpecialFunctions/Trigonometric/Bounds.lean), `Real.sinc`, `Real.sinc_zero`, `Real.continuous_sinc` (Mathlib/Analysis/SpecialFunctions/Trigonometric/Sinc.lean).
- Cross-roadmap citations resolved at the heads: HardyAndRellichInequalitiesInSeveralVariables 1.1 (allows `p ≥ 1`, constant `(p/|n+s−p|)^p`) and 1.3; BertrandsTheoremAndTheKeplerProblem 1.2; LyapunovStabilityOfODEs 1.2; QuantumFoundations §8.1. None unresolved, no dropped id, no other open pull request changing this folder.
- Dependency check: `depcheck: 47 roadmaps, 200 edges, 0 problem(s)`; no UPWARD or CYCLE line (the roadmap is not in the merge order yet and is placed after its last supplier).
- Automatic checks: one hit, the open-work sentence of 2.2 (N01); it is real. `Suggested.lean` elaborates with `sorry` as the only warning (15 warnings, no other message); the diff changes one section comment in it, so the signatures and the one-tactic probe stand as before.
- Changes outside the folder: none. Title and description read against the head: C04.
- Overlap check: read HardyAndRellichInequalitiesInSeveralVariables, NBodyProblemAndCentralConfigurations, BertrandsTheoremAndTheKeplerProblem, RigidBodyAndTheEulerTop (the main and results lists are empty); stability at a minimum of the effective potential: SymplecticGeometry IntegrableSystems §4.2; instability at a maximum: BertrandsTheoremAndTheKeplerProblem 1.2; several-variable Hardy: HardyAndRellichInequalitiesInSeveralVariables 1.1; the stability predicate: LyapunovStabilityOfODEs 1.2; nothing else shared.

Source independence: changed passages only; 6 passages compared with 2 sources (Ehrenfest §1 and Appendix I against the Source lines of 1.1–1.3 and the reference; Tangherlini's abstract against the Summary and the Source lines of 3.3 and 4.1), none shared beyond the five-word name of the postulate; Martini–Shcherba, Gołąb and Landau–Lifshitz could not be read; largest share Ehrenfest, 5 of 15 locators; contents not compared (no layer added, removed or reordered).

Research link: none found. The README calls the results classical (Ehrenfest 1918, Tangherlini 1963, Landau–Lifshitz §35) and names no later research that uses its targets. Rests on the README.

## Not verifiable

- Martini–Shcherba, Colloq. Math. 131 (2013), §1 at p. 70: the publisher's page returned a server error again; the statement cited was verified in the survey in the previous review.
- Landau–Lifshitz, 3rd ed. (1977), §35 at pp. 114–116: no legal copy found.
- Tangherlini 1963 beyond its abstract (paywalled), and Gołąb 1932 itself (no legal copy found; the README now says its page range is taken from indexes).
- The external formalization named under Provenance was not opened; no statement of the review relies on it.

## Source issues

- none

## For the human reviewers

- **Scope.** Most Lean statements are elementary calculus on real scalars; the sources are two physics papers (1918, 1963), a textbook section and a 1932 paper used for two examples. No later theory using the targets is named.
- **Scope.** "3 + 1" is a physical reading: the README takes the temporal axis "by construction" (Summary, Conventions, Scope and ownership); the mathematical content is `d = 3` among `d ≥ 3`.
- **Licence.** The README's Provenance section says the scalar layers were formalized in an outside repository of the author's; its licence was not read and the Lean file was not compared with it.
- **Licence.** Ehrenfest was read in the digital library of the Royal Netherlands Academy, the Proceedings' publisher; the sources service puts that host in no licence class.
- **Not tested.** Tangherlini is cited from its abstract only (the README says so in 3.3, 4.1, 4.2); Martini–Shcherba, Gołąb and Landau–Lifshitz could not be read, so wording was compared with Ehrenfest and that abstract alone.
