# Review of AsymptoticExpansions (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `e4921d5`. The one changed clause, in the scope boundary, now attributes `laplace` and `LaplaceConvergent` to Mathlib pull request #40582 instead of to Mathlib. It was checked against that pull request's file, the pinned Mathlib, the two other passages of the README that describe the same object, and the integrability hypotheses of 3.3, 4.2, 5.2 and 5.4 in the README and in `Suggested.lean`. The new clause is true and the old one was not: the pinned Mathlib declares neither name. Accepted with no findings; one small correction about untouched text, which does not block, and nothing for a human to decide.

## C01 — Untouched text: the Mathlib supplier contract says the layers' Laplace integrand has "exactly" the shape of the pull request's `laplace`, but the two differ by `neg_mul`

In `## Exact supplier contracts`, under "From Mathlib" (README lines 1590–1595), `laplace` is quoted with the integrand `Complex.exp ((−s) * t) • f t`, and the next sentence says the layers write their integrals "in exactly this shape, `∫ t in Ioi 0, cexp (−(z * t)) • q t`", so that adopting the API is "a rewrite by definition". An implementer who expects an unfolding will not get one: at the pins, `rfl` between `∫ t in Ioi 0, cexp (-(z * t)) • q t` and `∫ t, cexp ((-z) * t) • q t ∂(volume.restrict (Ioi 0))` runs out of heartbeats in `whnf`, while `simp only [neg_mul]` closes the goal. A wording that would be right: "… in this shape up to `neg_mul`, so that adopting that API when it lands is one rewrite." This passage is outside the change and is for a separate pull request.

## Verified sound

Previous review (same head, accepted, no findings): there is no finding whose repair could be checked. Its one small correction, on the untouched supplier contract, was recomputed here and is kept as C01.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed clause: the pull request's `laplace` is a Lebesgue integral | its definition in `Mathlib/Analysis/LaplaceTransform.lean` at commit 90482cd | `∫ t, exp((−s)·t) • f t ∂μ`, default `μ = volume.restrict (Ioi 0)`: a Bochner integral on the README's domain | holds | none |
| Changed clause: `LaplaceConvergent` is absolute convergence | `q(t) = 2t e^{t²} sin(e^{t²})`, `x = 2`; `u = e^{t²}` up to `10², 10³, 10⁴, 10⁵` | Definition is `Integrable`. Signed integrals 0.285, 0.2933, 0.2987, 0.2976; absolute ones 1.9, 6.1, 23.5, 106.0 | convergent, not `LaplaceConvergent`: the excluded class is nonempty | none |
| Text on `main`: "Mathlib's `laplace` and `LaplaceConvergent`" | pinned Mathlib 1b1ccf4 and Tau Ceti 2fd255d | 0 occurrences of `LaplaceConvergent`, `def laplace`, `HasLaplace`; no Laplace file in `Mathlib/Analysis`; the Mathlib pull request is open | false on `main`, true at head | the change |
| "so Watson's lemma (3.3, 4.2) and Laplace's method (5.2, 5.4) assume absolute convergence" | README 3.3 (line 345); `Suggested.lean` lines 156, 241, 272 | 3.3: `e^{−σt} q` integrable on `(0, ∞)`; 4.2 `hint`, 5.2 `hconv`, 5.4: each `IntegrableOn` | holds | none |
| Hypothesis of 4.2 against `LaplaceConvergent q σ` | real `σ`, `q : ℝ → ℂ`, Lean probe at the pins | `IntegrableOn (ofReal(e^{−σt}) * q t) (Ioi 0)` gives `Integrable (exp((−σ)t) • q t) (volume.restrict (Ioi 0))` by `simpa [IntegrableOn, neg_mul]` | same hypothesis | none |
| Check of 3.3 cited by the clause: `q = (1+t)⁻¹` gives `∑ (−1)^s s! x^{−s−1}` | `x = 10`, four terms | integral 0.0915633; partial sum 0.0914; difference 1.6·10⁻⁴ ≤ next term 2.4·10⁻⁴ | holds | none |
| Three passages on the same object (Conventions 102–105, scope 1508–1513, contract 1590–1595) | read side by side | `main`: two name the pull request, one says "Mathlib's"; head: all three name the pull request | contradiction removed | none |
| Contract's "exactly this shape … by definition" (untouched) | `−(z·t)` against `(−z)·t`, Lean probe at the pins | `rfl`: `whnf` heartbeat timeout; `simp only [neg_mul]`: closes | equal by one rewrite, not definitionally | C01 |

- Record: 13 layers at the merge base, 13 at the head, same titles; the diff removes no heading, item or id and changes no statement and no Lean declaration.
- Source locators: 1 checked against the text (the definitions of `LaplaceConvergent`, `laplace` and `HasLaplace` in Mathlib pull request #40582 at 90482cd). No target of the seeded sample lies in the changed or affected passages; the README flags no locator as unverified.
- Library declarations: the pinned Mathlib and Tau Ceti were searched for `LaplaceConvergent`, `def laplace` and `HasLaplace` (none). `Suggested.lean` lines 150–162, 241 and 272 read for the integrand and the integrability hypotheses.
- Cross-roadmap citations: the changed text cites none. ArithmeticDirichletSeriesPartII (on `main`, README lines 56–58 and 125) plans `HasLaplace` for Tau Ceti, consistent with the name not being in the pinned Mathlib.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AsymptoticExpansions/Suggested.lean` gives 39 `sorry` warnings and nothing else. The file is unchanged and the change touches no headline theorem, so no declaration was probed for padding; two probes (C01 and the 4.2 hypothesis) were elaborated separately.
- Pull request text: the E4 row ("Mathlib's" replaced by "of Mathlib pull request #40582"), "It does not add, remove or restate any target", and the totals (18 READMEs, 60 insertions, 37 deletions) agree with the diff; "No `Laplace` module is listed in `Mathlib.lean`" holds at the pin. The other roadmap folders the pull request changes are its own; nothing else is changed outside this folder.
- Other open pull request on this folder: the description's shared-folder order puts this pull request before it, so an order is stated. Its copy of this folder was not available to read, so its text of this clause was not compared.

Overlap check: read SpecialFunctionsAiry, SpecialFunctionsParabolicCylinder, SpecialFunctionsStruve and ArithmeticDirichletSeriesPartII (all on `main`); nothing shared. The special-function roadmaps consume Watson's lemma from this roadmap (SpecialFunctionsAiry README lines 39–40, 103); ArithmeticDirichletSeriesPartII owns `HasLaplace`, and this roadmap defines no Laplace transform and writes its integrals out. Ownership against the open pull requests was not checked beyond this: the change introduces no object.

Source independence: changed passages only; 1 passage compared with 1 source (the definitions and description of Mathlib pull request #40582), nothing shared beyond the two declaration names; largest share DLMF Chapter 2, named on 116 README lines against 16 for the other references; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the methods of DLMF Chapter 2 (Watson's lemma, Laplace's method, stationary phase, Euler–Maclaurin; Olver 1974, Wong 1989, Bleistein–Handelsman 1975 in the README's references) are what SpecialFunctionsAiry, SpecialFunctionsParabolicCylinder and SpecialFunctionsStruve consume for large-argument expansions. Rests on the README's references and those roadmaps' text.

## Not verifiable

- The sentence "DLMF assumes for 2.3.8 only that the integral converges for large `x`" (untouched): DLMF §2.3 is not among the texts held for this roadmap, and it was not fetched since the change does not touch it.
- The other open pull request's version of this folder: its files were not available here.

## Source issues

- none

## For the human reviewers

- none
