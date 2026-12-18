# Review of EllipticCurveModularity (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 22 lines changed since `161049f`: `Suggested.lean` now imports Tau Ceti's module for the attachment predicate, states its six attachment headlines on `WeierstrassCurve.IsNewformOf` and drops its own definition, and the README's sentence listing the file's definitions says so. That repairs the small correction of the previous review, the file elaborates, and the pull request's title and its entry for this roadmap agree with the head. There is no finding. One small correction (the commits the file's docstring names do not contain the module it now imports) and three format notes remain, none blocking; one question for the author; nothing for the human reviewers to decide.

## C01 — The docstring of `Suggested.lean` dates its statements to a Tau Ceti commit that does not contain the module the file now imports

A reader who checks the file against the commits its docstring names cannot build it. Line 24 of `TauCetiRoadmap/EllipticCurveModularity/Suggested.lean` reads "At Mathlib `1b1ccf4` and Tau Ceti `2fd255d`, …", and line 1618 of the README says "The library reference points are Mathlib `1b1ccf4` and Tau Ceti `2fd255d`". The new import, `TauCeti.AlgebraicGeometry.EllipticCurve.Modularity.Newform`, is not in the tree of Tau Ceti `2fd255d`; it is in the pinned `f98bd9c` (the manifest pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`), and so are the five declarations of the *In Tau Ceti:* line of §R29.3.2.

Both sentences would name the pins, `9a422c5` and `f98bd9c`, or say "the pinned Mathlib and Tau Ceti" without a commit.

## N01 — The three attachment headlines keep the prefix `IsNewformOf.` in the roadmap's namespace, where no predicate of that name is left

`IsNewformOf.coeff_int`, `IsNewformOf.localPolynomial_eq`, `IsNewformOf.coeff_eq` and `IsNewformOf.exists_entire_completed_LSeries` are now `TauCetiRoadmap.EllipticCurveModularity.IsNewformOf.*`, while their hypothesis is a `WeierstrassCurve.IsNewformOf`, so `h.coeff_int` does not resolve. The README still writes `IsNewformOf E F` (lines 375, 465, 526, 604, 1544) for the predicate that line 517 names in full; a clause at line 465 saying that this is Tau Ceti's `WeierstrassCurve.IsNewformOf` would do.

## N02 — Untouched text: three links into ModularForms in the README point at headings that no longer exist

Lines 492, 588 and 1377: the anchors `#layer-5-strong-multiplicity-one-and-the-eigenform-characterization`, `#layer-8g-galois-stability-the-character-field-and-rationality` and `#layer-7-l-functions` match no ModularForms heading. Its Layers 5, 7 and 8 are "cross-level strong multiplicity one", "sharp L-series convergence" and "weight-one arithmetic and Galois stability".

## N03 — Untouched text: "Scope and ownership" in the README names a consumer that is not a roadmap

Line 1611, "EllipticCurves Layer 7 and RankZeroOneBSD": no roadmap of that name is on `main` or in the merge order; RankZeroOneBSDPartII is, and line 1499 already cites it.

## Questions for the author

- Another open pull request, "prove modularity over ℚ in EllipticCurveModularity through the primes three and five", is reported to conflict with this one in `TauCetiRoadmap/EllipticCurveModularity/README.md` and six other READMEs. Does the description say which of the two is rebased on the other? The part of the description I could read names no order for it (it does for the two clashes with the pull request that adds units to EllipticCohomology and HermitianKTheoryOfPoincareCategories), and I had no checkout of the other head to confirm the conflict.

## Previous findings

The previous report had no finding (R); its small correction and format notes are accounted for here.

- C01 (previous) — repaired: "It defines `GQ`, `lCoeff`, `coeff` and `HasRationalCyclicSubgroup` to state those theorems, and states attachment with Tau Ceti's `WeierstrassCurve.IsNewformOf`"; the file's own `IsNewformOf` is gone. The repair brings out C01 and N01 above.
- N01 (previous) — not repaired: the three ModularForms anchors stand at lines 492, 588 and 1377; carried as N02.
- N02 (previous) — not repaired: "consumers include EllipticCurves Layer 7 and RankZeroOneBSD"; carried as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Attachment predicate as the Lean file now uses it (`E.IsNewformOf F`, §R29.3.2) | pinned body against the dropped one; nontrivial character; arbitrary level | pin: `F.χ = 1 ∧ ∀ᶠ ℓ, ℓ.Prime → (qExpansion 1 F).coeff ℓ = E.LFunction ℓ`; dropped: same with `coeff F ℓ`, `lCoeff E ℓ`, which unfold to these; `χ ≠ 1` fails clause one | same predicate; no statement changes meaning | none |
| `IsNewformOf.coeff_int` (R29.3) | n = 0, 1; 11a1 at n = 2 | 0 (cusp form), 1 (normalised), −2: integers; elaborated hypothesis is `E.IsNewformOf F` with `E : WeierstrassCurve ℚ` | holds as stated; only the hypothesis's carrier changed | none |
| `IsNewformOf.localPolynomial_eq` (R29.4) | 11a1 with M = 11 at ℓ = 11 and ℓ = 2 | ℓ ∣ M: `1 − X` (a = 1, split multiplicative); ℓ ∤ M: `1 + 2X + 2X²` (a = −2) | both sides agree | none |
| `IsNewformOf.coeff_eq`, `modularity` | n = 0, 1; 11a1 | `coeff F 0 = 0 = E.LFunction 0` (an `ArithmeticFunction`); `coeff F 1 = 1 = a₁(E)`; N = 11 exists for 11a1 | no junk-value mismatch at 0 | none |
| `IsNewformOf.exists_entire_completed_LSeries`, `exists_entire_completed_LSeries` | 11a1 (w = 1), 37a1 (w = −1) | sign in {±1} both ways; agreement asked only for `Re s > 3/2`, where the series converges | unchanged but for the hypothesis's carrier | none |

The rows of the previous review, of `161049f`, stand for the untouched statements.

- Changed passages: one sentence of the README ("Suggested Lean forms", lines 1770–1772); in `Suggested.lean` one import added, one definition removed, six statements restated on the pinned predicate (hypothesis or conclusion). No section, target, source, layer or supplier citation is added or changed, so there is no table of supplier citations.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`), all in `TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.lean`: `WeierstrassCurve.IsNewformOf`, `isNewformOf_iff`, `IsNewformOf.level_eq_and_coe_eq`, `IsNewformOf.qExpansion_coeff_eq`, `IsNewformOf.eq`, `isNewformOf_congr`: 6; Mathlib `WeierstrassCurve.LFunction` (`Mathlib/AlgebraicGeometry/EllipticCurve/LFunction.lean`): 1. That file is absent from the tree of Tau Ceti `2fd255d` (C01).
- Source locators: none in the changed passages; no target of the seeded sample lies in them.
- Elaboration: `Suggested.lean` gives 12 `sorry` warnings and nothing else; no `set_option`, no sorry'd data; the elaborated types of the six restated theorems carry `E.IsNewformOf F` and lose no binder. No restated theorem is one tactic from the library (none of the pinned file's theorems gives integrality, a bad Euler factor or existence). All automatic checks passed; the one note (a bare `import Mathlib`) is form and is not raised.
- Dependency check: `depcheck: 42 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: the title and the entry "EllipticCurveModularity: R29.1 → 4, R29.3 → 5 … Its `Suggested.lean` states its headlines on that predicate, `WeierstrassCurve.IsNewformOf`, and drops its own `IsNewformOf`, which unfolds to the same predicate; the README's sentence that lists the definitions of `Suggested.lean` says so" agree with the head (nine headings gain the ids R29.1.1–R29.1.4 and R29.3.1–R29.3.5; one Lean definition removed; no layer removed or retitled). The opening paragraph's merge base `05dde72`, its date 2026-12-16 and its count of 91 changed READMEs agree with the branch; its account of the reported cycle agrees with the README (§R29.3.2's *Needs:* cites R29.4 for the 37a1 Check only; the bold §R28.6.2 stands on a line of its own in Layer R29.4's source paragraph). Every file the pull request changes lies in one of its own roadmap folders.
- Overlaps: no cited id is dropped and none is defined only by an open revision; the core-roadmap marking merges cleanly; the reported conflict is the question above. The ids two pull requests add to one supplier lie in other folders (ReductiveGroups, IgusaVarietiesAndTorsionConcentrationPartII), each with a review of its own.

Overlap check: read EllipticCurveModularityPartIIGL2TypeAbelianVarieties, AlgebraicModularFormsAndSerreWeights, EllipticCurveModularityTotallyReal; the change adds no object and nothing is owned twice (the attachment predicate is this roadmap's own item §R29.3.2, realised in the pinned Tau Ceti and now used from there).

Source independence: changed passages only: 2 changed passages (one README sentence, the Lean statements' hypotheses) hold declaration names, no source prose; compared with 0 sources, none shared. No layer added, removed or reordered, so the arrangement was not compared again.

Research link: The headline is the modularity theorem for elliptic curves over ℚ with its equivalent forms (newform of level N_E, J₀ quotient, parametrisation, functional equation), as in Serre 1987 §4.6 and Darmon–Diamond–Taylor 2007 §3.6; existence is the `K=ℚ` case of EllipticCurveModularityTotallyReal §4.4. Rests on the README and that supplier's text.

Scope: mainstream mathematics — number theory; the pull request revises a roadmap on main and adds no section, target or source. The attachment relation and the newform formulation are Serre, Duke Math. J. 54 no. 1 (1987), §4.6 (journal and year read from the article's first page); no cited author is the pull request's author; the pinned Tau Ceti already has the predicate.

## Not verifiable

- The counts of `check_sections.py` lines in the description's opening paragraph (10 CYCLE, 701 UNRESOLVED, … against the merge base): the script is part of the pull request and was not run.
- The part of the description after the cut of the quoted text: not read.
- The conflict with the other open pull request in this README: no checkout of that head was available.

## Source issues

- none

## For the human reviewers

- none
