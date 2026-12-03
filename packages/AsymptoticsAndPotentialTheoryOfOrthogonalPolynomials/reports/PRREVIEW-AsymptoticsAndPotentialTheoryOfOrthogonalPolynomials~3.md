# Review of AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (pull request #3488 at 53b3dc8)

**Verdict:** accepted

**Summary.** Accepted: the three changed lines repair the one small correction of the previous review, and no new problem arose. The route for the maximum principle for potentials in 1.1 now restricts `U^μ → −∞` at infinity to `μ ≠ 0` and settles `μ = 0` directly, which is correct. There are no findings, no small corrections and no format notes. As before, none of the five cited books could be read legally, so the source locators are left to the human reviewers.

## Previous findings

- C01 — repaired: 1.1 now reads "on the unbounded one, where `U^μ → −∞` when `μ ≠ 0`. For `μ = 0` the potential is `0`, and `M ≥ 0` because `L` is nonempty."

The previous report had no finding (R) and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 maximum principle, route at infinity, `μ ≠ 0` | arcsine law on `[−1, 1]` at `z = 2, 10, 10³, 10⁶, 3i` | `U^μ(z) = −0.623811, −2.300076, −6.907755, −13.815511, −1.125299`; `−log |z| = −0.693147, −2.302585, −6.907755, −13.815511, −1.098612`: tends to `−∞` | true | none |
| 1.1 maximum principle, case `μ = 0` | `μ = 0`, `L = {0}`; `M = −1`, `M = 0`, `M = 3` | `U^μ ≡ 0`; hypothesis `0 ≤ M` on `L ≠ ∅` fails for `M = −1`, holds for `0, 3`; conclusion `0 ≤ M` on `ℂ` then holds | true | none |
| 1.1 maximum principle, statement against the route | arcsine law at `z = 0.5` (on `L`) | `U^μ(0.5) = 0.693147 = log 2 = M`; off `L` all values above are `≤ M` | true | none |

The rows for the statements this change does not touch stand as in the previous review, of `8afd90e`.

- Source locators checked against a text: 0; the changed passage cites Conway, Chapter 19, Lemma 5.9 and Proposition 5.10, a book that is not legally readable here, and changes neither locator.
- Library declarations opened: none; the change names no declaration and touches no Lean statement.
- Cross-roadmap citations resolved: none in the changed passage; no id this roadmap cites is dropped by an open pull request, and no other open pull request changes this roadmap.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration: `Suggested.lean` (unchanged since `8afd90e`) elaborates with 25 `declaration uses sorry` warnings and nothing else; no `set_option`, no sorried definition, no private path, nothing changed outside the folder.
- Automatic checks: all pass except the one set aside below.
- Pull request text: read against this head; the change alters a proof route only, and no sentence of the title or description is made wrong by it.
- Overlap check: read OrthogonalPolynomialsOnTheUnitCircle and ChebyshevSeriesAndRationalApproximation (open), ZerosOfOrthogonalPolynomials (main) as far as the changed passage bears on them; nothing shared by the changed passage (the maximum principle for potentials is stated only here); the shared objects and owners stand as in the previous review.

Source independence: changed passages only; 0 passages compared with 0 of 5 sources, because no text could be read (the changed sentence is the roadmap's own case split, not a description of a source); largest share Borodachov–Hardin–Saff, 23 of about 65 source citations, as in the previous review; the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 1–3 state the `n`th-root theory of Stahl–Totik (1992), the Erdős–Turán criterion (1940) and the Blatt–Saff–Simkani zero theorem as in Borodachov–Hardin–Saff (2019); Layer 1 is the energy and equilibrium input that DiophantineApproximationAndTranscendencePartII §§3.7 and 5 consume. This rests on the README's references and that roadmap's README.

## Not verifiable

- Conway 1995, Chapter 19, Lemma 5.9, p. 232 and Proposition 5.10, p. 233: whether the lemma is the continuity step as 1.1 describes it; the book is paywalled and no local copy is held.
- Borodachov–Hardin–Saff, Stahl–Totik, Ismail, Andrews–Askey–Roy: every locator, as in the previous review; no legal copy.
- The two misprints the README reports in Ismail p. 117, (4.8.9) and (4.8.10): what the book prints could not be read.
- The files named for lean-DLMF: the repository was not opened.

Automatic checks set aside as false positives: the section header at the end of `Suggested.lean` with no declaration under it introduces fifteen `#check` lines that pin library declarations named in the README, which is the permitted use of `#check`.

## Source issues

- none

## For the human reviewers

- **Not tested.** None of the five cited books was legally readable; no locator, wording or arrangement was compared with a text. Borodachov–Hardin–Saff has the largest share (23 of about 65 citations, all in Layer 1 and 3.3).
- **Licence.** The README's Scope says targets 4.1, 4.3 and 4.4 can be ports from lean-DLMF, the pull request author's own repository, stated as Apache-2.0. Its declarations were not compared with `Suggested.lean`.
- **Scope.** DiophantineApproximationAndTranscendencePartII (README line 13) says ClassicalArithmeticCompletion "is to be extended" by energy and equilibrium measures; this roadmap owns that extension instead of a Part II of that roadmap. No other roadmap, open or on main, owns it.
