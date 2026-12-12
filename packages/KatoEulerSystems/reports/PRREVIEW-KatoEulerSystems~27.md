# Review of KatoEulerSystems (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 6 lines changed since `61d121e` finds no defect. The three changed lines are text of `main` that the branch merged: three `*Needs:*` lines (0.1, 0.2, 4.7) now cite `ModularCurves` by the numbers its headings carry (§§2.1, 5.2, 2.5 in place of 2A, 5B, 2E), and each cited section states what is used. The pull request's own change to this folder is still exactly §4.1a with its Dependencies entry and its two References. The small correction of the previous review is settled by the description as it stands; one format note is carried; nothing is left for a human to decide.

## N01 — Untouched text: in "From EtaleCohomologyFoundations and Polylogarithms" (line 3314), `ClassicalAlgebraic.finiteTrace` is in code font, but no declaration of that name exists at the pins.

EtaleCohomologyFoundations §0.8 gives it as a proposed name, so a reader who searches the libraries finds nothing. Writing it in prose ("the finite trace of EtaleCohomologyFoundations §0.8") would do; it is text of `main` and can go in a separate pull request.

## Previous findings

- The previous review (of `61d121e`) had no finding (no R item).
- C01 of the previous review — repaired: the description's merge-order block lists #5337 under "Also changed by" for this folder and says "whichever of the two merges second is rebased onto the first". The conflict attributable to this pull request is still the one Dependencies line of Layer 4.
- N01 of the previous review — not repaired: "the trace `ClassicalAlgebraic.finiteTrace` of a finite locally free map on abelian étale sheaves" (line 3314, untouched text of `main`); carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 0.1, rational Siegel unit and its smoothing (its *Needs:* line changed) | `c = 5`, `c = 7` with the index fixed; Kato 1.4 reread | definition `[c-g]/(c² − 1)`; smoothing `c²g − g = 24g`, `48g`; dividing by 24, 48 gives g both times; Kato2004 line 253 has `c²·g − g_(cα,cβ)` | agree | none |
| 0.1 → `ModularCurves` §2.1 (new id) | degree of `[c]`, used for the norm identity of theta units | §2.1: `[n]` finite locally free of rank `n²` for `n ≠ 0` over every base; Kato 1.10 uses degree `a²` (line 334) | states what is used | none |
| 0.1, 0.2 → `ModularCurves` §5.2 (new id) | `N ≥ 3`, full-level curve with ordered basis | §5.2 "Full ordered bases and fixed pairing": representability of the naive full-level problem by `Y_full(N)` for `N ≥ 3`; former label 5B maps to 5.2 in the supplier's table | same section as before | none |
| 4.7 → `ModularCurves` §2.5 (new id) | `det ρ_(E,p)` against the cyclotomic character | §2.5 item 7: `e_N(aP+bQ, cP+dQ) = e_N(P,Q)^(ad−bc)`, with `e_N` valued in `μ_N`; so σ acts on `μ_N` by `det ρ(σ)` | states what is used | none |
| Dependencies of Layer 4 (the pull request's own line) | trial merge with #5337 at `7c3a59e`, and of `main` with it | this head: 4 conflict hunks in the README; `main` alone: 3 (the three lines changed here); the fourth is the Dependencies line | one hunk is this pull request's; order rule stated in the description | none |
| Headlines `ellipticCyclotomicFiniteGeneration`, `ellipticCharacterPoints_finite` | elaborated at this head | two `sorry` warnings (lines 50, 75), nothing else; binders `1 ≤ m`, `NeZero m`, `IsCyclotomicExtension {m} ℚ K`, `Differentiable ℂ F`, `F 1 ≠ 0` present | as before | none |

The rows of the previous review for untouched statements stand as in that review, of `61d121e`.

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | PadicFamilies §4.0.1 | yes, "Geometric classes, moments and norm relations" | yes: the theta unit, its uniqueness, the smoothed Siegel units | citation unchanged |
| 0.1 | ModularCurves §2.1 | yes, "Group homomorphisms, multiplication maps, and their degree" | yes: `[n]` and its degree `n²` | was §2A; same section |
| 0.1 | ModularCurves §5.2 | yes, "Full ordered bases and fixed pairing" | yes: the fine full-level curve with universal ordered basis for `N ≥ 3` | was §5B; same section |
| 0.1 | ModularCurvesPartII §§3.14, 8.1–8.5 | yes: "Open modular uniformization with the specified level"; 8.1–8.5 from "Canonical generic models and coefficient descent" to "Generic base change and level compatibility" | yes: the uniformization and the level maps with their base change | citation unchanged |
| 0.2 | PadicFamilies §4.0.1 | yes | yes, as in the previous review | citation unchanged |
| 0.2 | ModularCurves §5.2 | yes | yes: ordered bases with fixed Weil pairing | was §5B; same section |
| 0.2 | ModularCurvesPartII §§5.12, 5.15 | yes: "The cyclotomic structure of `X_H`", "Level maps between coarse curves" | yes, as in the previous review | citation unchanged |
| 4.7 | NoncommutativeAndEquivariantIwasawa §4.0 | yes, "Local elliptic image theorems" | yes: openness of the image at p | citation unchanged |
| 4.7 | AdelicImagesAndModularCurves §4.3 | yes, "Surjectivity for almost all `ℓ`" | yes: `ρ_(E,ℓ^∞)(G_K) = GL₂(ℤ_ℓ)` for all but finitely many ℓ, E without CM | citation unchanged |
| 4.7 | ModularCurves §2.5 | yes, "Cartier–Nishi duality and the Weil pairing" | yes: `e_N` into `μ_N` and the determinant law (item 7) | was §2E; same section |
| 4.7 | EllipticCurves Layers 4 and 6 | yes | as on `main` | citation unchanged |
| 4.7 | EllipticCurveModularity R29.4–R29.6 | yes | yes: local factors, parametrisation, continuation; used by the consistency remark alone | citation unchanged |

- The folder at this head equals the folder on `main` (`77325ae`) plus the pull request's change (55 insertions, 1 deletion in `README.md`: §4.1a, the `5.1` in the Dependencies of Layer 4, two References), line for line the change read at `61d121e`. The 6 changed lines are `main`'s.
- Source locators checked against the text: 4, for the sampled 0.1, where the change falls (Kato2004 1.3 on pp. 121–122, 1.4 on p. 122, Remark 1.5 on pp. 122–123, 1.10 from p. 124; lines 180–335). The rest of the seeded sample meets no changed passage.
- Cross-roadmap citations resolved: 12 (the table above), all on `main`; the suppliers' folders cited there are unchanged by this pull request. The body of 0.1, 0.4 and 4.7 still writes §5B, §§2A, 5B and §2E; these resolve through the supplier's table of former labels.
- Record against the merge base: 8 layers at the merge base and at the head, same ids and titles; §4.1a is the only new id.
- Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; nothing shared. No id this README cites is dropped by an open pull request; the open revision #5337 neither owns nor drops §4.1a.
- Dependency check: `depcheck: 36 roadmaps, 167 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `declaration uses sorry` warnings, nothing else.
- Pull-request text, read in the live description: "KatoEulerSystems §4.1a in 13.1" and "its 14.1 of KatoEulerSystems §7.9" agree with the head (BernoulliBoundsForClassGroupEigenspaces 13.1 cites §4.1a, 14.1 cites §7.9; both sections exist).

Source independence: changed passages only; the 3 changed lines are citation lists with no prose, compared with 1 source (Kato2004 1.3–1.5, against 0.1): none shared. Largest share Kato2004, as on `main`; arrangement not compared, since no layer is added, removed or reordered.

Research link: §4.1a is the splitting theorem of Brown–Ghate (2003), and of Ribet (1981) in weight two, for the endomorphism algebra of a modular motive at ordinary places; with 4.1 (Momose 1981, Ribet 1985, Loeffler 2017) it gives the admissibility hypothesis of Kato (2004), Theorems 12.4 and 14.2. Rests on the README and the sources read.

## Not verifiable

- Ribet, Math. Ann. 253 (1980), Theorem 5.1, and Momose 1981, Theorem 4.1: not opened; the README cites them "as stated in Brown–Ghate, Theorem 2.3.6" (as in the previous review).

## Source issues

- **Misprint** in BrownGhate2003 at Example 4.3.4, p. 1674: the source says the square of the fifth coefficient of the weight-three level-38 form is −8; it should be `a₅ = −1` (so `a₅² = 1`), −8 being `a₃²`; affects nothing.

## For the human reviewers

- none
