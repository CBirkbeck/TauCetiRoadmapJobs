# Review of IrregularSingularitiesOfLinearSystems (pull request #3491 at d7f2de6)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired (the gauge of a diagonalizable leading term in §1.2 is now `P T` with constant term `P`, and the Summary's classification sentence carries `G(0) = 1`), and the new open-arc flatness criterion of §2.1, on which six proof routes now rest, was recomputed and is true as stated. There are no small corrections and one format note (punctuation left behind where file names were removed), not blocking. For the humans, as before: the published Loday-Richaud volume and Wasow could not be read, so the page locators into them remain unverified.

## N01 — Removing the file names from the Checks left stray punctuation in four places.

The Check of §1.3 (README line 218) ends "(zero residual,)."; the Checks of §1.5 (line 261), §2.1 (line 312) and §2.8 (line 534) end with a full stop alone on its own line, which renders as "order 7 .". Close each sentence on the line before.

## Previous findings

- R01 — repaired: "`P T`, with `T` the normal-form gauge of `P⁻¹ A P`, is the unique gauge of `A` to `diag(Λ)` with constant term `P`" (§1.2, line 167); recomputed, row below.
- R02 — repaired: "equivalent by a holomorphic gauge `G` with `G(0) = 1` exactly when the Stokes matrices of their sectorial solutions on a common chain of arcs agree" (Summary); the bold title of §4.1 says the same.
- C01 — repaired: §2.1 states the open-arc criterion for `exp(q) z^μ` with `q` a polynomial in `1/z` of degree `r`, with a route; the routes of §§2.4, 2.5, 2.6, 3.1, 3.2 and 4.2 point at it.
- C02 — repaired: no Check cites a file outside the folder; the removal left the punctuation of N01.
- C03 — repaired as far as asked: the docstring of `eulerSeries` names BorelSummabilityAndResurgence §4.4 as owner of the series; the five declarations stay under the heading that marks them as Checks, which is the author's choice.
- C04 — repaired: `monodromy_eq_mul_inv_prod_stokes` no longer has `hA`; the Conventions say the theorem "needs no holomorphy of `A`, since its hypotheses give the holomorphy of `W` and of the `F ν`", which is what the route uses.
- N01 — repaired: the module docstring says the `r`-summability of §5.1 needs the sibling's `k`-summability, absent at the pins.
- N02 — repaired: §3.1 says the term is meant in the wide sense (any two overlapping sectorial solutions) and that the source reserves it for the matrices of §3.2.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.2 diagonalizable target (changed) | `P = [[1,1],[0,1]]`, `D = diag(1,0)`, `T = 1`; uniqueness | `A P − P D = 0`; a gauge `S` with `S(0) = P` gives `P⁻¹S` with constant term `1` for `P⁻¹AP`, unique by §1.2 | true |
| 2.1 open-arc criterion (new) | `q = i/z² − 1/z`; empty arc; arc of length exactly `π/r`; zero of `Re` inside the arc; `r = 1` | `Re q = −1/x` at `φ = 0` with `Re(i) = 0`; `Re q ≤ −c|z|⁻ʳ + K|z|^(1−r)`; simple zero gives `Re > 0` on one side | true both ways; closed-arc form fails for such `q`, as the text says |
| 2.1 "no open arc longer than `π/r`" (changed) | open arc `(−π/2r, π/2r)` shifted; length `π/r + ε` | zeros of `Re(a e^(−irφ))` spaced `π/r`; open arc of length `π/r` between two zeros is flat, any longer one contains a zero | true; sharp |
| 2.4, 2.5, 2.6, 3.1, 3.2, 4.2 routes (changed citations) | `q_i − q_j` with leading coefficient `−(ev i − ev j)/r` | nonzero by distinct `ev`; `Re((ev i − ev j) e^(−irφ)) > 0` on the overlap is `Re(a e^(−irφ)) < 0`; sign agrees with the Stokes arc of the Conventions | uses match the criterion |
| 3.3 monodromy without `hA` (changed) | Euler, `L = 0`; `m = 0`; `A` not holomorphic | `W S₀⋯S_{ν−1} = F_ν E` by identity theorem from `hW`, `hF` alone; Euler: `[[1, −2πi],[0,1]]⁻¹ = [[1, 2πi],[0,1]]`; `m = 0` vacuous (`a 0 = a 0 + 2π`) | true without `hA` |
| Summary classification and 4.1 title (changed) | `A′ = D A D⁻¹`, `D = diag(2,1)` | `G = D`, `G(0) ≠ 1`, `S′₀₁ = −4πi ≠ −2πi`: no longer a counterexample | agrees with §4.1 and its Lean statement |

The rows for the untouched statements stand as in the previous review, of `e045dc5`.

- Source locators checked against a text: 2 in the changed passages (LodayRichaud2016 line 3094 for the flat arcs of length `π/k`; lines 3304–3313 for the wide and the restrictive sense of "Stokes matrix"), both in content in the 2014 preprint; page 103 of the published volume remains unverified.
- Library declarations: none added or changed by the diff; the `#check` lines elaborate.
- Cross-roadmap citations in changed passages: BorelSummabilityAndResurgence §2.6 (routes of §§2.5, 4.2) and §4.4 (docstring of `eulerSeries`), both present at that roadmap's open head; no citation found nowhere.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings, no error and no other warning; the elaborated type of `monodromy_eq_mul_inv_prod_stokes` was compared with §3.3 (no `hA`, `0 < R`, chain, `hF`, `hlast`, `hS`, `hW`, `hW0`).
- Padding: the one changed theorem lost a hypothesis only; it did not close in one tactic before and its statement is not weaker.
- Pull-request text against the head: 17 + 3 theorems, 20 `sorry`, ten prose headlines (the §2.1 one is now the open-arc criterion, still one), suppliers and pins all agree; no sentence is contradicted by the change.
- Nothing changed outside the folder; no layer added, removed or reordered.

Overlap check: read BorelSummabilityAndResurgence, AsymptoticExpansions, PainleveEquations, SpecialFunctionsHeun, QDifferenceIsomonodromy, TurningPointsAndUniformAiryExpansions; `logSector`, Gevrey asymptotics, `k`-summability and the Euler series: BorelSummabilityAndResurgence; `HasAsymptoticExpansion` and the rank-one second-order theory: AsymptoticExpansions; rank-two family statements: PainleveEquations; general `n`: this roadmap. The change adds no object.

Source independence: changed passages only; 3 passages (the open-arc criterion, its route, the clause on the wide sense in §3.1) compared with 1 source (the 2014 preprint of Loday-Richaud), none shared; largest share Loday-Richaud, 31 of 39 mentions; contents not compared again, since the diff adds, removes and reorders no layer. The published volume and Wasow were not read.

Research link: The headline targets are the Malgrange–Sibuya classification and the single-level summability of formal solutions as in Loday-Richaud 2016, with the sectorial lifting that Sabbah 2013 uses for the Riemann–Hilbert correspondence; rests on the README's references and the two texts read.

## Not verifiable

- Loday-Richaud, LNM 2154 (2016): the published text is behind a paywall; the author's 2014 HAL preprint was read instead, with chapters numbered one higher. Page 103 (the locator of the new open-arc criterion and of §2.6) and "the remark after" Theorem 3.5.14 (§3.1) are unverified as locators; their content is in the preprint.
- Wasow, *Linear Turning Point Theory* (1985): paywalled; cited by locator only (untouched by this change).
- The numerical values of the Checks whose file pointers were removed were not recomputed beyond those of the previous review.

Automatic checks set aside as false positives: the section comment "Supplier contracts from Mathlib" of `Suggested.lean` was flagged as a header with no declaration under it; it heads the `#check` lines that pin library declarations, which is their permitted use.

## Source issues

- none

## For the human reviewers

- **Not tested.** The source with the largest share of locators (Loday-Richaud, LNM 2154) was read only in the author's 2014 HAL preprint, whose numbering and section structure differ; wording and arrangement were compared with that preprint, not the published volume.
- **Licence.** The README's "Prior formalization" names the author's repository lean-CKMA (Apache 2.0) and says none of the material is formalized there; the repository was not opened.
- **Scope.** PainleveEquations §4.1 on main owns the rank-two family versions of §§1.3, 2.3–2.6, 4.1–4.2; this roadmap states general `n` and says so in "Not owned here". Whether that split is the wanted one is yours to confirm.
