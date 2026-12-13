# Review of OrthogonalPolynomialsOnTheUnitCircle (pull request #3502 at c75fecf)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 44 lines changed since `6519e83`: the small correction and the two format notes of the previous review are repaired, the new step of the route of 4.4 (a zero at the origin) and the new sentences on trace-class determinants were recomputed and hold, and every library file and roadmap section the new text names exists and says what is claimed. There are two small corrections, both in sentences the change rewrote (what the roadmap on asymptotics and potential theory assigns to a circle roadmap, and that the pinned Tau Ceti already proves Fatou's theorem on the half-plane), and no format note; neither blocks. Four of the five book sources remain unreadable, which is for the human reviewers to weigh.

## C01 — The roadmap on asymptotics and potential theory assigns the circle objects, not the theorems listed, to a circle roadmap

In *Downstream consumers* (README lines 790–793) "these" are Rakhmanov's theorem, the Szegő mapping and the Geronimus relations, and the transfer of Szegő asymptotics to `[−2, 2]`, and the sentence says AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials "assigns these to a roadmap on orthogonal polynomials on the circle (its *Beyond this roadmap*)". A reader would conclude that this roadmap was handed those theorems and, since it lists them in its own *Beyond this roadmap*, that nobody has them.

The cited section, on main, says something narrower: Rakhmanov's theorem, Denisov's extension, the Killip–Simon sum rules and Szegő asymptotics outside the support "need orthogonal polynomials on the unit circle, Verblunsky coefficients and the Szegő function, which belong to a roadmap on orthogonal polynomials on the circle". What it assigns is the three objects, which Layers 1–4 here do supply; it does not mention the Szegő mapping or the Geronimus relations. The smallest change: "…start from Layers 2–4; that roadmap's *Beyond this roadmap* lists Rakhmanov's theorem and Szegő asymptotics outside the support as needing the orthogonal polynomials, Verblunsky coefficients and Szegő function of a roadmap on the circle, which are 1.1–1.2 and 4.3 here."

## C02 — The half-plane form of Fatou's theorem is proved in the pinned Tau Ceti, not only planned

The entry on Rakhmanov's theorem in *Beyond this roadmap* (README lines 1002–1005) says the boundary values of bounded holomorphic functions on the disc are not in the pinned libraries and that DiracScatteringAndNonlinearFourierTransform §§2.4–2.5 "plans them on the upper half-plane". Both clauses are true, but a reader sizing the missing work would take the half-plane theorem as still to be built. The pinned Tau Ceti proves it: `TauCeti.ae_tendsto_nontangentialFilter_upperHalfPlaneBoundaryFun` (`TauCeti/Analysis/Complex/UpperHalfPlane/Poisson/Boundary/Function.lean`) gives the nontangential limit almost everywhere for a bounded holomorphic function on the half-plane, with `F = P[F*]` in the same file, and `TauCeti.tendsto_I_mul_one_add_div_one_sub_nontangentialFilter` (`…/UpperHalfPlane/Nontangential/Cayley.lean`) shows that a radius of the disc ends nontangentially under the inverse Cayley transform. No statement on the disc was found at the pin (the radial limits of `TauCeti/Analysis/Complex/Conformal/RadialLimit.lean` need an integrable derivative), so "do not have" stands.

The smallest change, in the manner of the strong-theorem entry above it: say that the pinned Tau Ceti has the half-plane theorem and the Cayley lemma on radii, and that what is missing is the statement on the disc obtained by composing them.

## Previous findings

The previous review had no finding; its small correction and format notes are accounted for here.

- C01 — repaired: "The pinned libraries have no such determinant; RandomMatrices §8.3 plans the trace functional and the Fredholm determinant of trace-class operators on Tau Ceti's operator-ideal carriers", with what the strong theorem still needs named.
- N01 — repaired: "A zero at the origin is dropped: the factor `z` has modulus one on the circle, so dividing it out leaves `w` unchanged and lowers `m`", and reflection is now of "a nonzero zero `a`".
- N02 — repaired: 2.2 cites "Simon, §2, the paragraph before Theorem 2.3" for uniqueness; 2.3 splits its locator the same way (uniqueness from the paragraph, existence from Theorem 2.3).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.4 route, zero at the origin (`det_toeplitzSection_mul_exp_of_polynomial`) | `p = z(z − 2)`, `m = 2`, against `q = z − 2`, `m = 1` | `w = |z − 2|⁻²` for both; `L̂(0) = −log 4`; `D₁ = 1/3`, `D₁ e^{−L̂(0)} = 4/3`; `exp ∑ k|L̂(k)|² = 1/(1 − ¼) = 4/3`; sizes `n ≥ 1` contain `n ≥ 2` | holds | none |
| 4.4 route, reflection of a nonzero zero | `a = ½`, `z = 1, i, −1` | `|z − a|` = 0.5, 1.1180, 1.5; `|1 − conj(a) z|` = 0.5, 1.1180, 1.5; degree unchanged since `a ≠ 0` | holds | none |
| *Beyond*, Hankel operators Hilbert–Schmidt for `L` real bounded, `∑|k||L̂(k)|² < ∞` | the class itself; `w = |z − a|⁻²`, `|a| > 1` | `e^{±L}` bounded and in `H^{1/2}` (exp is Lipschitz on the range of `L`); Hankel matrix `ŵ(i+j+1)` has HS norm² `∑ k|ŵ(k)|²` | true for the class named | none |
| *Beyond*, determinant of `T(w)T(w⁻¹)` equals `exp ∑ k|L̂(k)|²` | `w = |z − a|⁻²`, `a = 2` | `L̂(k) = 1/(k aᵏ)`; `∑ k|L̂(k)|² = −log(1 − |a|⁻²)`; value `4/3`, equal to the constant of 4.4 at size 1 | consistent with 4.4 | none |
| *Beyond*, Widom's identity at the pin | `TauCeti.zeroExtendedFiniteSection_toeplitz_mul` | `Tₙ(ab) = Tₙ(a)Tₙ(b) + Pₙ C_a C_{b(−t)} Pₙ + Wₙ C_{a(−t)} C_b Wₙ`; classical Hankel matrix `â(i+j+1)` | as the README describes | none |
| *Beyond*, Fatou on the disc absent at the pin | pinned Tau Ceti and Mathlib searched by object | half-plane: nontangential limits a.e. for bounded holomorphic `F`; disc: only radial limits under an integrable derivative | "do not have" true; half-plane form proved | C02 |
| *Downstream consumers*, what the asymptotics roadmap assigns | its *Beyond this roadmap* on main | assigns OPUC, Verblunsky coefficients, Szegő function; names Rakhmanov, Denisov, Killip–Simon, Szegő asymptotics as needing them; no Szegő mapping | overstated | C01 |
| *Scope*, real-line orthogonal polynomials at the pin | `TauCeti/Analysis/OrthogonalPolynomials/` (`Basic`, `System`, `Recurrence`) | `pairing (μ : Measure ℝ) (p q : ℝ[X]) : ℝ`; `monic μ n`; `IsOrthogonal`; `recA`, `recB`, `recC` | real measures and real polynomials only, as stated | none |
| 2.2 uniqueness, 2.3 finite theorem (locators) | Simon, §2 | the space of sequences and injectivity are in the paragraph before Theorem 2.3 (simon lines 256–264); Theorem 2.3 states surjectivity (line 265) | locators exact | none |

The rows of the previous review for the statements this change does not touch stand as in the previous review, of `6519e83`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | NevanlinnaPickInterpolation §§2.3–2.4 | on main | yes | unchanged citation in a section whose locator changed; §2.3 existence, §2.4 finite Blaschke products |
| 2.3 | NevanlinnaPickInterpolation §§2.3–2.4 | on main | yes | as above |
| 2.3 | PositiveDefiniteSequencesAndToeplitzForms §5.3 | on main | yes | "Uniqueness for singular sections" |
| Downstream consumers | AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, *Beyond this roadmap* | on main | partly | assigns the circle objects, not the theorems listed (C01) |
| Scope and ownership | AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials (ownership of `n`-th root asymptotics and regularity) | on main | yes | its Layer 3, §3.2, for measures on `ℝ` |
| Beyond this roadmap | RandomMatrices §8.3 | on main | yes | trace functional, exterior powers, determinant series, continuity in trace norm on the operator-ideal carriers |
| Beyond this roadmap | DiracScatteringAndNonlinearFourierTransform §§2.4–2.5 | on main | yes | §2.4 Fatou for Poisson integrals, §2.5 boundary function of bounded holomorphic functions on the half-plane (C02 on "plans") |

- Source locators checked against the text: 2 (the two reworded Simon locators), both exact; no new locator into an unread source was added.
- Library declarations and files opened at the pin: `TauCeti/Analysis/OrthogonalPolynomials/{Basic,System,Recurrence}.lean`, `TauCeti/Analysis/OperatorIdeal/Family/Schatten.lean`, `TauCeti/Analysis/Fourier/Hardy/Widom.lean`, `TauCeti/Analysis/Fourier/Hardy/Hankel/Classical.lean`, `TauCeti/Analysis/Complex/UpperHalfPlane/Poisson/Boundary/Function.lean`, `…/Nontangential/Cayley.lean`, `…/Nontangential/Fatou/Measure.lean`, `TauCeti/Analysis/Complex/Conformal/RadialLimit.lean`; no archimedean trace-class determinant at the pin (the Fredholm determinant there is nonarchimedean).
- Cross-roadmap citations resolved: the seven rows above; "no roadmap states the disc form" checked by searching every roadmap on main and at the open heads for Fatou's theorem, radial and nontangential limits: only the half-plane statements of DiracScatteringAndNonlinearFourierTransform and pointwise radial limits elsewhere.
- Dependency check output: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder against the base.
- Elaboration: `Suggested.lean` is unchanged since `6519e83`; it elaborates with 26 `sorry` warnings and no error.
- The pull request's text against this head: it names RandomMatrices §8.3, the Tau Ceti real-line implementation and the linked roadmap on asymptotics, as the head does; the counts and imports are unchanged; StationaryTimeSeriesAndLinearPrediction and JacobiOperatorsAndIndeterminateMomentProblems are still open pull requests as it says. No correction.
- The diff changes no layer, heading or Lean declaration, so the arrangement and the headline list stand as reviewed.
- The three misprints in Simon's survey recorded by the previous review stand; none was found in this round.

Overlap check: read NevanlinnaPickInterpolation, PositiveDefiniteSequencesAndToeplitzForms, AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials, DiracScatteringAndNonlinearFourierTransform, StationaryTimeSeriesAndLinearPrediction, SpecialFunctionsOrthogonalPolynomialsGeneral; nothing shared (no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only; 3 passages compared with 1 source (Simon), none shared; largest share Simon, as in the previous review (57 of 138 named locators); arrangement not compared again, since the diff adds, removes and reorders no layer. Golinskii, Khrushchev, Ismail and Nikolski could not be read.

Research link: Layers 2–4 are the base of the theory surveyed by Simon (2005) that Rakhmanov's theorem, the Szegő mapping, the Killip–Simon and Denisov–Rakhmanov theorems and Toeplitz-determinant asymptotics for the circular unitary ensemble build on; rests on the README's *Beyond this roadmap* and *Downstream consumers* and on Simon §§7–11.

## Not verifiable

- Golinskii 2020, Khrushchev 2008, Ismail 2005 and Nikolski 2020: no legal copy could be read, as in the previous review; the change adds no locator into them, and the reworded route of 4.4 was checked as mathematics and by computation.
- Böttcher–Silbermann 2006, §10.4 (paywalled): that its proof uses trace-class determinants was not read; the identity the new sentence attributes to the general theorem was checked on the Bernstein–Szegő case only.

Automatic checks set aside as false positives: a section comment in `Suggested.lean` was reported as heading no declaration; it heads the block of `#check` lines that pin the library declarations of the supplier contracts, which is what such lines are for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Golinskii (32 mentions), Khrushchev (29), Nikolski (14) and Ismail (6) could not be read; wording and arrangement were compared with Simon's survey only (57 mentions, the largest share).
- **Scope.** The README keeps a section "Beyond this roadmap" (line 981) listing the general strong Szegő theorem, Rakhmanov's theorem and the Szegő mapping as outside this roadmap; whether such a section belongs in a README is yours to decide.
