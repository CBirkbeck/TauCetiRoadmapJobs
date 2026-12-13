# Review of GroebnerGeometry (pull request #5534 at c9802d9)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `4a1df4c`: the second Check of §1.11 now names its monomial order, and the list of downstream consumers names MultivariateSignDetermination §1.2. Accepted: the previous review had no finding, both changes are correct, and neither introduces a problem. I recomputed the changed Check and read the consumer line against the section it describes. One small correction and one format note remain, both in text this pull request did not write and neither blocking. One note is left for the human reviewers.

## C01 — Untouched text: §2.3 (lines 460, 462) and the Tau Ceti supplier list (lines 1469, 1471) name two declarations that are not at the pin

`AddMonoidAlgebra.isIntegralElem_single_one_iff` occurs nowhere in the pinned Tau Ceti or Mathlib; the integrality of monomials is `isIntegralElem_mapDomainRingHom_single_iff` and `AddMonoidHom.isIntegralElem_mapDomainRingHom_single_coeff` in `TauCeti/Algebra/MonoidAlgebra/IsIntegral.lean`. `AddSubmonoid.nsmulSaturation_inf_closure_eq` is the beginning of the pinned name `nsmulSaturation_inf_closure_eq_self_of_isIntegrallyClosed_addMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Saturation.lean`). Carried from the previous two reviews; the pull request did not write these lines, and this is for a separate change.

## N01 — Untouched text: in §1.1 (line 157), "contraction to the variables `e τ`" uses the direction of `e` from §1.7, not §1.1's `e : σ → τ`

With §1.1's `e : σ → τ` the variables are the image `e σ`. Carried; the pull request did not touch the line.

## Previous findings

The previous report, of `4a1df4c`, was an acceptance with no finding (no R01). Its other remarks at this head:

- C01 (two declaration names not at the pin) — not repaired, untouched text: stands as C01 above.
- N01 (direction of `e` in §1.1) — not repaired, untouched text: stands as N01 above.
- N02 (the second Check of §1.11 named no order) — repaired: "Over `ℤ` in the same lexicographic order, dividing `2x³` by `{x² − y}` gives `2xy`."
- N03 (the consumer of §1.11 not listed) — repaired: "MultivariateSignDetermination §1.2 uses §1.11 to identify quotient coordinates with the coefficients of a terminal remainder."

## Verified sound

| Statement | Instances tried | Statement side | Other side (computed or library) | Result |
|---|---|---|---|---|
| §1.11 Check 2 (changed): over `ℤ`, lex `x > y`, `2x³` by `{x² − y}` | by hand; the excluded order lex `y > x` | `2xy` | leading term of `x² − y` is `x²`, monic; `2x³ − 2x(x² − y) = 2xy`; `x² ∤ xy`, so `r = 2xy`. Lex `y > x`: leading term `−y`, not monic, now excluded by the wording | holds |
| §1.11 Check 1 (the order Check 2 refers to) | by hand | `xy + y`, lex `x > y` | `x³ + y − x(x² − y) = xy + y`; neither `x²` nor `y²` divides `xy` or `y` | holds; "the same lexicographic order" has one referent |
| Consumer line (added): MultivariateSignDetermination §1.2 uses §1.11 | read §1.2 and its supplier list at this head | "identify quotient coordinates with the coefficients of a terminal remainder" | §1.2: "every maximal leading-term division chain gives those same coefficients", *Needs:* GroebnerGeometry §1.11; §1.11 ends: terminal remainder = normal form, whose coefficients are the quotient coordinates (`basisQuotient_repr_mk`) | true |

Rows for untouched statements stand as in the previous review, of `4a1df4c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.11 (Check changed) | no other roadmap (own §§1.1–1.2, Mathlib, Tau Ceti) | — | — | unchanged *Needs:* line |
| Downstream consumers (line added) | MultivariateSignDetermination §1.2 (a consumer in this pull request, not a supplier) | yes, at this head | yes: §1.2's *Needs:* cites §1.11 for the terminal-remainder coefficients | no supplier edge is created |

- Source locators checked against the text: 0. The changed passages cite no source; no target of the seeded sample other than §1.11 falls in them, and §1.11 has no locator.
- Library declarations opened at the pin, 2: `MonomialOrder.IsGroebnerBasis.basisQuotient_repr_mk` and `IsGroebnerBasis.isRemainder_iff_eq_normalForm` (`TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean`); plus the two absent names of C01, searched in both pinned libraries.
- Cross-roadmap citations resolved, 2: MultivariateSignDetermination §1.2 and its `From GroebnerGeometry` entry both cite §1.11 for what it states.
- Record: against the merge base the folder has 32 insertions and 0 deletions, one heading added (§1.11); no layer or item removed, renumbered or retitled. The added consumer line sits inside `## Downstream consumers`, states no result, proof or instruction, and changes no old line.
- Dependency check: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing is changed outside the four roadmap folders of the pull request.
- Elaboration: `Suggested.lean` (unchanged) elaborates with 11 `sorry` warnings and nothing else; no `set_option`. Every automatic check passed; none set aside.
- Pull request text: the sentence on GroebnerGeometry §1.11 ("states well-founded leading-term division over a commutative ring and identifies the terminal remainders of a Gröbner-basis division") agrees with the head; the description says the pull request adds one roadmap and changes three suppliers. Nothing to correct for this folder.

Overlap check: read GroebnerEliminationAndBezout (open), ZeroDimensionalIdeals and ToricIdealsAndMarkovBases (main); nothing shared with the changed passages. The one other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 2 passages (the Check of §1.11 and the consumer line) which cite no source, compared with 0 sources (Cox–Little–O'Shea, Chapter 2, §3, the natural comparison, is not readable); largest share MillerSturmfels, not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the SAGBI criterion and lifted-relation presentation of Bruns–Conca–Lembo (2025); Layer 5 the flag-minor degeneration of Kogan–Miller (2003) and the results of Reichstein (2003) and Thiéry–Thomassé (2006); Layer 6 the tree degenerations of Speyer–Sturmfels (2003). Rests on the README's sources.

## Not verifiable

- Cox–Little–O'Shea, Chapter 2, §3 (uncertified): not read, so the wording of §1.11 was not compared with it.

## Source issues

- none

## For the human reviewers

- Not tested: Cox–Little–O'Shea and MillerSturmfels could not be read legally; §1.11's wording was not compared with a textbook's account of the division algorithm.
