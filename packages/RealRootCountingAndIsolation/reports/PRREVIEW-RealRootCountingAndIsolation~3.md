# Review of RealRootCountingAndIsolation (pull request #4758 at 1e06659)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 62 lines changed since `1e7361a` finds that the one finding, the two small corrections and the format note of the previous review are all repaired, and that the repairs introduce no new problem. The corrected isolation statement of 6.4, the Bernstein form of `V_{a,b}` for `a ≠ b` and the four new Checks were recomputed and are true. There are no small corrections and no format notes. As before, none of the six cited books could be read from a legal place, so the locators, the textbook-only sources and the author's own prior formalization are left to the human reviewers.

## Previous findings

- R01 — repaired: 6.4 now reads "each open interval of it with `V = 1` contains exactly one real root of `f`, each open interval with `V = 0` contains none", the other roots being points of the subdivision; `x` on `[−1, 1]` is a negative control.
- C01 — repaired: 5.2 and `intervalSignVariations_eq_signVariations_of_eq_sum` now assume `a ≠ b`; the proof route says "The cancellation uses `a ≠ b` and no order of `a, b`", with two Checks at `a = 3`, `b = 1`.
- C02 — repaired: the description says "Three open PRs border it" and has an entry for PolynomialRemainderSequencesAndResultants, Layer 6 (rank in 6.1, signature in 6.2), against 4.4 here.
- N01 — repaired: *Scope* names RouthHurwitzAndStablePolynomials §4.1, PositiveOperatorsAndMuntzTheorems §3.2 and PolynomialRemainderSequencesAndResultants §6.1 and §6.2; the docstring of `homographicTransform` names the first as well.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.2 Bernstein form of `V_{a,b}`, now for `a ≠ b` | 3616 random `f` of degree `0`–`5` given by Bernstein coefficients `c` of degree `deg f`, rational `a ≠ b` in both orders; `f = 0` | transform equals `cᵢ C(n, i)` coefficient by coefficient and `V = Var(c)` in all; `f = 0`: `c₀ = 0`, both sides `0` | true | none |
| 5.2 Check, `f = x³ − (9/4)x² − 3x + 25/4`, `a = 3`, `b = 1` | Bernstein coefficients `4, −3, −1, 2` on `(3, 1)` | they give the same `f`; transform `4, −9, −3, 2`; `V = 2`; on `(1, 3)` transform `2, −3, −9, 4` | true | none |
| 5.2 Check, `x` with `a = 3`, `b = 1` | values at the ends, transform | `f(3), f(1) = 3, 1`; transform `3 + y`; `V = 0` | true | none |
| 6.4 prose target on isolation | `x` on `[−1, 1]`, `N = 1`; `x³ − x` on `[−2, 2]`, `N = 1` | transforms `−1` and `y`: `V = 0, 0`, root `0` a subdivision point; `−6, 4, 2, 0` and `0, −2, −4, 6`: `V = 1, 1`, roots `−1`, `1`, and `0` a subdivision point | true | none |
| 6.4 proof route for the prose target | parity of 5.2 over `ℝ` with `V ≤ 1` | `V = 1 = r + 2k` forces `r = 1`; `V = 0` forces `r = 0`; ends of the intervals lie in `K` | true | none |
| *Scope*, Bézout rank and signature | PolynomialRemainderSequencesAndResultants at its open head | §6.1 has the rank `deg f − deg gcd(f, g)`; §6.2 the signature as Cauchy index and the Tarski-query corollary | resolves | none |

The rows of the previous review, of `1e7361a`, for the untouched statements stand as they are there.

- Source locators checked against the text: 0 (no cited text could be read; the diff adds one locator, below).
- Library declarations opened at the pins: none new; the diff cites no new library declaration.
- Cross-roadmap citations resolved: 3 at open heads (RouthHurwitzAndStablePolynomials §4.1 with its `mobiusTransform`; PositiveOperatorsAndMuntzTheorems §3.2 with the Pólya–Schoenberg bound; PolynomialRemainderSequencesAndResultants §6.1 and §6.2). They stand in *Scope* as neighbours, not as suppliers.
- Automatic checks: all passed. Dependency check output: `depcheck: 46 roadmaps, 164 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 41 `sorry` warnings, no error, nothing else. The one restated declaration, `intervalSignVariations_eq_signVariations_of_eq_sum`, has `hab : a ≠ b` in its own signature over a linearly ordered field, as 5.2 says; no other signature changed.
- One-tactic probe of the restated theorem on a copy (`rfl`, `simp`, `simp` with the three definitions unfolded): none closes it.
- The pull request's title and description were read against this head: no sentence contradicts it (seven layers, `a ≠ b` in Layer 5, the isolation target with open intervals, three bordering pull requests, 41 admitted targets).
- No file outside the roadmap folder is changed.

Overlap check: read UniformQuantifierEliminationForRealClosedFields, PolynomialRemainderSequencesAndResultants, RouthHurwitzAndStablePolynomials, PositiveOperatorsAndMuntzTheorems, RealAlgebraicGeometry, RealSurfacePeriodIndex as in the previous review, and again the three the diff names; the Bézout matrix is owned by HypergeometricMotives §3.8 (copied here and cited); the rank and signature of the Bézout matrix are owned by PolynomialRemainderSequencesAndResultants §6.1 and §6.2, which *Scope* now says; the Möbius transform of RouthHurwitzAndStablePolynomials §4.1 is an instance of `homographicTransform`, owned here under another name; nothing else shared.

Source independence: changed passages only; 0 passages compared with 0 sources, because none of the six cited texts could be read; largest share Basu–Pollack–Roy, 44 of about 60 locators; the diff adds, removes and reorders no layer, so the arrangement was not compared again: not established as independent, no dependence seen.

Research link: Layers 5–7 state the correctness of the Descartes and continued-fraction methods of real root isolation (Basu–Pollack–Roy 2006, §10.2; Akritas 1989; Mignotte 1992) and Layer 4 Hermite's root count (Bochnak–Coste–Roy 1998); this rests on the README's references alone, the texts were not read, and the README names no later theory that uses them.

## Not verifiable

- The locator the diff adds in 6.4, that Basu–Pollack–Roy's Algorithm 10.4 (p. 374) tests the sign of `f` at each midpoint: the text could not be read.
- Basu–Pollack–Roy, every other locator; Bochnak–Coste–Roy, Mignotte, Prestel–Delzell (paywalled publisher only); Akritas, McNamee (no legal copy found): as in the previous review.
- The README's two reports of errors in sources (the endpoint condition of Basu–Pollack–Roy's Theorem 10.44, the squarefreeness in McNamee's Theorem 3.3.3): the counterexamples were recomputed in the previous review, the printed statements were not read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Basu–Pollack–Roy carries 44 of about 60 locators and could not be read, nor could the five other books: wording and arrangement were not compared with any source, and no page or theorem number was confirmed.
- **Scope.** All six sources are textbooks or monographs (1989–2007) and the headline theorems are classical; the README names no downstream consumer and no research article. PolynomialRemainderSequencesAndResultants (open) names Hermite's root count as a use of its Layer 6.
- **Licence.** The README (`## Prior formalization`) says most of Layers 1–7 is formalized in the author's own repository `bjbraams/lean-POLY` (Apache-2.0, commit `41d413c`, `POLY/RealRoots/`); the Lean statements here were not compared with those files.
