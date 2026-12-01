# Review of AsymptoticExpansions (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `e4921d5`. The one changed clause in the scope boundary now says that the Laplace integrals of Layers 3–5 are Lebesgue integrals "as in the `laplace` and `LaplaceConvergent` of Mathlib pull request #40582". This was checked against that pull request's file at its head, against the pinned Mathlib, against the Conventions paragraph and the Mathlib supplier contract that describe the same object, and against the hypotheses of 3.3, 4.2, 5.2 and 5.4 in the README and in `Suggested.lean`. The new text is correct and resolves a real error: the pinned Mathlib has no `laplace` or `LaplaceConvergent`, so the text on `main` ("Mathlib's `laplace`") was false and contradicted the two other passages. There are no findings, one small correction about untouched text that does not block, and nothing for a human to decide.

## C01 — Untouched text: the Mathlib supplier contract says the README's Laplace integrand has "exactly" the shape of the pull request's `laplace`, but the two differ by `neg_mul`

In `## Exact supplier contracts`, under "From Mathlib" (README lines 1590–1595), the pull request's `laplace` is quoted with the integrand `Complex.exp ((−s) * t) • f t`. The text then says that the layers write their integrals "in exactly this shape, `∫ t in Ioi 0, cexp (−(z * t)) • q t`", so that adopting the API is "a rewrite by definition". An implementer who expects adopting `laplace` to be an unfolding will find that it is not. Elaborated at the pins, `rfl` between `∫ t in Ioi 0, cexp (-(z * t)) • q t` and `∫ t, cexp ((-z) * t) • q t ∂(volume.restrict (Ioi 0))` runs out of heartbeats in `whnf`, and `simp only [neg_mul]` proves the equality. (`Suggested.lean` also writes `* q t` for `• q t`, at lines 161 and 246. That difference is definitional for `ℂ` acting on itself.) A wording that would be right: "… in this shape up to `neg_mul`, `∫ t in Ioi 0, cexp (−(z * t)) • q t`, so that adopting that API when it lands is one rewrite." This text is outside the change and is for a separate pull request.

## Verified sound

Previous review (of the other open pull request that changes this folder, at another head; accepted, no findings): there are no findings whose repair this head could show. Its three small corrections concern 4.1a, 13.6a and the boundary sentence's "within §§2.1–2.10" as that pull request extends it. Neither 4.1a nor 13.6a is in this head, so none of the three applies here.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed clause: the pull request's `laplace` is a Lebesgue integral | its definition at head 90482cd | file lines 117–118: `∫ t, exp((−s)t) • f t ∂μ`, default `μ = volume.restrict (Ioi 0)` (Bochner integral); README Conventions use the same domain and measure | holds | none |
| Changed clause: `LaplaceConvergent` is absolute convergence | `q(t) = e^{t²} sin(e^{t²})`, `x = 2`, `u = e^{t²}` up to `10², 10³, 10⁴, 10⁵` | file lines 68–70: `Integrable`. Signed partial integrals 0.4389, 0.4346, 0.4360, 0.4355; absolute ones 0.91, 1.76, 4.79, 17.44 | convergent but not `LaplaceConvergent` at any `σ`: the excluded class exists, as stated | none |
| Text on `main`, "Mathlib's `laplace`" | pinned Mathlib 1b1ccf4 | no `laplace`, `LaplaceConvergent` or `HasLaplace` declared; `Mathlib.lean` imports no Laplace module; Mathlib pull request open, last updated 2026-10-04 | false on `main`, true at head | the change |
| "so 3.3, 4.2, 5.2, 5.4 assume absolute convergence" | README 3.3 and Lean statements 4.2, 5.2, 5.4 | 3.3: `e^{−σt}q` integrable; 4.2 `hint`, 5.2 `hconv`, 5.4 (line 272): each an `IntegrableOn` hypothesis | holds | none |
| Lean hypothesis of 4.2 against `LaplaceConvergent q σ` | real `σ`, `q : ℝ → ℂ` | `‖ofReal(e^{−σt}) q t‖ = e^{−σt}‖q t‖ = ‖exp((−σ)t) • q t‖`; same measure `Ioi 0` | equivalent hypotheses | none |
| Consistency of three passages (affected) | Conventions lines 102–105, scope line 1510, contract lines 1590–1595 | `main`: two name the pull request and one says "Mathlib's". Head: all three name the pull request | contradiction removed | none |
| Contract "exactly this shape … by definition" (untouched) | `−(z t)` against `(−z) t` in a Lean probe at the pins | `rfl`: `whnf` heartbeat timeout; `simp only [neg_mul]`: closes | equal up to one rewrite, not by definition | C01 |

- Record: the head removes no layer, item, heading or id. All 13 layers of the README at the merge base are present with the same titles, and no statement changes.
- Source locators: the changed text cites one source, Mathlib pull request #40582 (`Mathlib/Analysis/LaplaceTransform.lean` at its head 90482cd, lines 68–70 and 117–123), and both locators were read. No target of the seeded sample falls in the changed or affected passages, and the README flags no locator as unverified.
- Library declarations checked at the pins: the pinned Mathlib has no `laplace`, `LaplaceConvergent` or `HasLaplace` (searched all of `Mathlib/` and `Mathlib.lean`). `Suggested.lean` lines 149, 161, 241, 246, 272 and 285 were read for the integrand form and the integrability hypotheses.
- Cross-roadmap citations: the changed text cites no roadmap. ArithmeticDirichletSeriesPartII (on `main`, README lines 57 and 142) plans `HasLaplace` in Tau Ceti after the same pull request at the same commit, which agrees with the description given here.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AsymptoticExpansions/Suggested.lean` exits 0 with 39 `sorry` warnings and nothing else. The file is unchanged by the pull request and the change touches no headline theorem, so no declaration was probed for padding. The Lean probe of C01 was the only other elaboration.
- Pull request text: the E4 row ("Mathlib's" replaced by "of Mathlib pull request #40582") and "It does not add, remove or restate any target" match this folder's diff. The totals of 60 insertions, 37 deletions and 18 READMEs match the diffstat. The claim that `Mathlib.lean` lists no Laplace module holds at the pin.
- Other open pull request on this folder: the one listed in the description's merge order changes this folder but not line 1510, and its head still has the old wording. It will take the new clause when it is rebased onto this one, as the description's merge order says. Its heads conflict with this one only outside this folder.

Overlap check: read SpecialFunctionsAiry, SpecialFunctionsParabolicCylinder, SpecialFunctionsStruve and ArithmeticDirichletSeriesPartII (on `main`), and PositivityOfDirichletSeriesWithKernels, AnalyticNumberTheoryPartIII, ZerosOfLFunctions and LiCoefficientsArithmeticFormula (open). The object of the change is the Laplace integral and its convergence predicate, and nothing is shared. The three special-function roadmaps consume Watson's lemma and Laplace's method from this roadmap. ArithmeticDirichletSeriesPartII owns `HasLaplace`, and PositivityOfDirichletSeriesWithKernels consumes it, while this roadmap defines no Laplace transform and writes its integrals out.

Source independence: changed passages only. 1 passage (the changed clause) was compared with 1 source (the module docstring and the docstrings of `LaplaceConvergent` and `laplace` in Mathlib pull request #40582), and they share nothing beyond the declaration names. The largest share of locators is DLMF Chapter 2, named on 116 lines of the README against 23 for all other references together. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Watson's lemma, Laplace's method and the other methods of DLMF Chapter 2 (Olver 1974; Wong 1989; Bleistein–Handelsman 1975) are the general tools that the special-function roadmaps (SpecialFunctionsAiry, SpecialFunctionsParabolicCylinder, SpecialFunctionsStruve) consume for their large-argument expansions. This rests on the README's references and on the consumer roadmaps' own text.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
