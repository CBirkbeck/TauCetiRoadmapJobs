# Review of AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (pull request #3488 at 8afd90e)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review, and no new one arose. The Bernstein–Walsh inequality of 2.2 is now derived from Bernstein's lemma of ChebyshevSeriesAndRationalApproximation §5.1, which is named as its owner; the new derivation (the identity `|z − 1| + |z + 1| = |w| + |w|⁻¹` and the limit `ρ ↓ |w|`) is correct, and the four small corrections and two format notes of the previous review are also repaired. There is one small correction, not blocking, and no format note. As before, none of the five cited books could be read legally, so the source locators (including the new description of Conway's Lemma 5.9) are left to the human reviewers.

## C01 — The route for the maximum principle in 1.1 says `U^μ → −∞` at infinity, which fails for `μ = 0`

The statement (line 148) now reads "a finite measure carried by a nonempty compact set `L`", which still admits `μ = 0`. The statement is true in that case (`U^μ = 0 ≤ M` on `L` forces `M ≥ 0`), but the route's last step, "on the unbounded one, where `U^μ → −∞`", does not apply: `U^μ(z) = −μ(ℂ) log |z| + o(1)` tends to `−∞` only when `μ(ℂ) > 0`. An implementer following the route needs the case split. It would be enough to add "for `μ ≠ 0`; the case `μ = 0` is immediate" to that clause, or to assume `μ ≠ 0` in the statement (the only consumer, 1.3, applies it to a probability measure).

## Previous findings

- R01 — repaired: 2.2 opens "Bernstein's lemma on the Bernstein ellipses … is owned by the roadmap ChebyshevSeriesAndRationalApproximation, §5.1, and consumed here. This subsection owns only its pointwise form"; route, *Needs:*, scope and description agree.
- C01 — repaired: README lines 57–58 and the module docstring now call the prose targets "supporting results and corollaries"; the docstring list includes the maximum principle (1.1) and the Green function of `[−1, 1]` (2.1).
- C02 — repaired: *Not owned here* now records DiophantineApproximationAndTranscendencePartII §3.7 as "the case `c = 0`, `r = 1` of 1.4 with the uniqueness and minimal energy of 1.2", a consumer of 1.2 and 1.4.
- C03 — repaired: the affine law is cited to ClassicalArithmeticCompletion §6.18; `Real.besselJ`, `Real.positiveZero`, `Real.besselJZero` are cited to the Conventions of SpecialFunctionsBessel, §10.1 for the properties, in the README and the three docstrings.
- C04 — repaired: "carried by a nonempty compact set `L`"; the continuity step (Conway's Lemma 5.9) is now a named target and on the *Needs:* line. The repaired route leaves the case `μ = 0` untreated (C01 above).
- N01 — repaired: the predicate is `HasRegularNthRootAsymptotics`, the theorem `hasRegularNthRootAsymptotics_of_ae_rnDeriv_pos`; no `IsRegular` remains in either file.
- N02 — repaired: the commit hash is gone and the two sentences now say "outside the pinned revision" and "not in the pinned revision".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.2 Bernstein–Walsh, new route | `z = 2, i, −i, −3 + 0.5i, 0.3, 10⁻⁹i`; `T₅` at `−3 + 0.5i`; `p = 0` | `(w + w⁻¹)/2 − z`: `≤ 1.3·10⁻¹⁶`; `|w| = 3.732051, 2.414214, 2.414214, 5.923873, 1, 1.000000001`; `3647.53 ≤ 7295.06`; `0 ≤ 0` | true | none |
| 2.2 ellipse identification `z ∈ E_ρ ⟺ |w| < ρ` | same six points | `|z−1| + |z+1|` = `|w| + |w|⁻¹`: `4 = 4`; `2.828427` twice; `6.092682` both; `2 = 2` (so `|w| = 1` gives `z ∈ [−1,1]`) | true; algebra: `(|w−1|² + |w+1|²)/(2|w|)` | none |
| 2.2 new Check | `z = 2`, `z = i` | `4`, `|w| = 2 + √3`, `(2+√3) + (2−√3) = 4`; `2√2 = 2.828427`, `(1+√2) + (√2−1) = 2√2` | true as written | none |
| 2.2 against the supplier's statement | Chebyshev roadmap §5.1 at its open head | `E_ρ = {‖z−1‖ + ‖z+1‖ < ρ + ρ⁻¹}`, `1 < ρ`, `natDegree ≤ d`, bound `ρ^d M`: as quoted here; `d = deg p`, `M = ‖p‖`, `ρ ↓ |w|` gives the target | matches | none |
| 1.1 maximum principle, statement | `μ = 0`, `L = ∅` (excluded now); `μ = 0`, `L = {0}`; arcsine law at `0.5 + 0.01i`, `0.5 + 0.3i`, `1.05`, `−1 − 0.2i` | hypothesis forces `M ≥ 0 = U`; `0.681601, 0.358847, 0.378222, 0.238834`, all `≤ log 2 = 0.693147` | true | none |
| 1.1 continuity step (Lemma 5.9 as described) | `L = [−1,1]`, 10⁵ random `z`, `w ∈ L`, `κ` nearest | `|w − κ|/|w − z| ≤ 1.0000` (bound `2`); split: ball part `≤ μ(B) log 2 + ∫_B`, outside part continuous; needs only no atom at `a` | true | none |
| 1.1 maximum principle, route at infinity | `μ = 0` | `U^μ ≡ 0`, does not tend to `−∞` | route incomplete for `μ = 0` | C01 |
| 3.2 `HasRegularNthRootAsymptotics` and Erdős–Turán (renamed) | Legendre, `n = 10, 40, 400` | `‖Pₙ‖^{1/n} = 0.528823, 0.507167, 0.500716 → 1/2 = d([−1,1])`; elaborated types unchanged apart from the names | true | none |

The rows for the statements this change does not touch stand as in the previous review, of `177ecb7`.

- Source locators checked against a text: 0; the changed locators (Conway, Chapter 19, Lemma 5.9, p. 232, Proposition 5.10, p. 233; Chapter 21, 8.2, p. 339) are in a book that is not legally readable here.
- Library declarations: the 15 `#check` lines elaborate; `Complex.norm_le_of_forall_mem_frontier_norm_le` is no longer named in either file, consistently with the new route of 2.2.
- Cross-roadmap citations resolved: ChebyshevSeriesAndRationalApproximation §5.1 at its open head (`bernsteinEllipse`, `norm_eval_le_of_mem_bernsteinEllipse`; that README does not cite this roadmap, so no cycle); ClassicalArithmeticCompletion §§6.18, 6.19, 6.40 and SpecialFunctionsBessel Conventions and §10.1 on main; DiophantineApproximationAndTranscendencePartII §3.7 on main.
- Dependency check: `depcheck: 34 roadmaps, 257 edges, 0 problem(s)`; no upward or cyclic edge. The new supplier is an open pull request that adds a new roadmap, and the description lists it as merging first.
- Elaboration: `Suggested.lean` elaborates with 25 `declaration uses sorry` warnings and nothing else; no `set_option`, no sorried definition, no private path, nothing changed outside the folder.
- Automatic checks: all pass except the one set aside below.
- Pull request text: read against this head; it states the new supplier, the pointwise form of 2.2 and the unit-circle consumer, and the counts (25 theorems, 8 owned definitions) agree.
- Overlap check: read ChebyshevSeriesAndRationalApproximation (open), SpecialFunctionsBessel, ZerosOfOrthogonalPolynomials, SpecialFunctionsOrthogonalPolynomialsGeneral, ClassicalArithmeticCompletion and DiophantineApproximationAndTranscendencePartII (main) for the changed passages; shared: Bernstein's lemma on `E_ρ`, owner ChebyshevSeriesAndRationalApproximation §5.1, cited here; the unit-circle energy statement, owner DiophantineApproximationAndTranscendencePartII §3.7 as a special case, recorded here; the capacity, owner ClassicalArithmeticCompletion.

Source independence: changed passages only; 0 passages compared with 0 of 5 sources, because no text could be read (the one new passage that describes a source is the account of Conway's Lemma 5.9 in 1.1); largest share Borodachov–Hardin–Saff, 23 of about 65 source citations, as in the previous review; the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layers 1–3 state the `n`th-root theory of Stahl–Totik (1992), the Erdős–Turán criterion (1940) and the Blatt–Saff–Simkani zero theorem as in Borodachov–Hardin–Saff (2019); Layer 1 is the energy and equilibrium input that DiophantineApproximationAndTranscendencePartII §§3.7 and 5 consume. This rests on the README's references and that roadmap's README.

## Not verifiable

- Conway 1995, Chapter 19, Lemma 5.9, p. 232 and Proposition 5.10, p. 233: whether the lemma is the continuity step as 1.1 now describes it. The step as described is true (table above), but the book is paywalled and no local copy is held.
- Conway 1995, Chapter 21, 8.2, p. 339: the change from "Theorem 8.2" to "8.2, the maximum principle" could not be compared with the book.
- Borodachov–Hardin–Saff, Stahl–Totik, Ismail, Andrews–Askey–Roy: every locator, as in the previous review; no legal copy. This includes whether Stahl–Totik's Definition 1.1.1 uses the outer capacity of the carriers (3.1).
- The two misprints the README reports in Ismail p. 117, (4.8.9) and (4.8.10): what the book prints could not be read.
- The statement that Tau Ceti has a real-valued logarithmic potential and a confined logarithmic energy outside the pinned revision: only the pin was searched, and it has neither.
- The files named for lean-DLMF: the repository was not opened.

Automatic checks set aside as false positives: the section header at the end of `Suggested.lean` with no declaration under it introduces fifteen `#check` lines that pin library declarations named in the README, which is the permitted use of `#check`.

## Source issues

- none

## For the human reviewers

- **Not tested.** None of the five cited books was legally readable; no locator, wording or arrangement was compared with a text. Borodachov–Hardin–Saff has the largest share (23 of about 65 citations, all in Layer 1 and 3.3).
- **Licence.** The README (line 742) says targets 4.1, 4.3 and 4.4 can be ports from lean-DLMF, the pull request author's own repository, stated as Apache-2.0. Its declarations were not compared with `Suggested.lean`.
- **Scope.** DiophantineApproximationAndTranscendencePartII (README line 13) says ClassicalArithmeticCompletion "is to be extended" by energy and equilibrium measures; this roadmap owns that extension instead of a Part II of that roadmap. No other roadmap, open or on main, owns it.
