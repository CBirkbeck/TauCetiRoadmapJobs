# Review of GroebnerGeometry (pull request #5534 at c9802d9)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `c9802d9`: the folder is as the previous review accepted it, and this round read the pull request's title and description against the head. Accepted: there is no finding; what the description says about this folder (a new §1.11 on leading-term division over a commutative ring, with the terminal remainders of a Gröbner-basis division identified) is what the head contains, and its other statements about sections, suppliers and the three changed Lean files agree with the head. One small correction and one format note remain, both in text this pull request did not write and neither blocking. One note is left for the human reviewers.

## C01 — Untouched text: §2.3 (lines 460, 462) and the Tau Ceti supplier list (lines 1469, 1471) name two declarations that are not at the pin

A reader who searches for them finds nothing. `AddMonoidAlgebra.isIntegralElem_single_one_iff` occurs nowhere in the pinned Tau Ceti or Mathlib; the integrality of monomials is `isIntegralElem_mapDomainRingHom_single_iff` and `AddMonoidHom.isIntegralElem_mapDomainRingHom_single_coeff` in `TauCeti/Algebra/MonoidAlgebra/IsIntegral.lean`. `AddSubmonoid.nsmulSaturation_inf_closure_eq` is the beginning of the pinned name `nsmulSaturation_inf_closure_eq_self_of_isIntegrallyClosed_addMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Saturation.lean`). Carried from the previous reviews; the pull request did not write these lines, and this is for a separate change.

## N01 — Untouched text: in §1.1 (line 157), "contraction to the variables `e τ`" uses the direction of `e` from §1.7, not §1.1's `e : σ → τ`

With §1.1's `e : σ → τ` the variables are the image `e σ`. Carried; the pull request did not touch the line.

## Previous findings

The previous report, of `c9802d9` (this same head), was an acceptance with no finding (no R01). Its other remarks at this head:

- C01 (two declaration names not at the pin) — not repaired, untouched text: stands as C01 above.
- N01 (direction of `e` in §1.1) — not repaired, untouched text: stands as N01 above.

## Verified sound

| Statement | Instances tried | Statement side | Other side (computed or library) | Result |
|---|---|---|---|---|
| §1.11 (the section the description cites), Check 2: over `ℤ`, lex `x > y`, `2x³` by `{x² − y}` | by hand | `2xy` | leading term `x²`, monic; `2x³ − 2x(x² − y) = 2xy`; `x² ∤ xy`, so the term moves to `r`: `r = 2xy` | holds |
| §1.11, Check 1: lex `x > y`, `x³ + y` by `{x² − y, y² − 1}` | by hand | `xy + y` | `x³ + y − x(x² − y) = xy + y`; neither `x²` nor `y²` divides `xy` or `y` | holds |
| §1.11, Check 3: division by `{1}` and by `∅` | by hand | `0`; the dividend | leading exponent of `1` is `0 ≤ a` for every `a`, so every step subtracts the leading term: `r = 0`. With `∅` every term moves to `r`: `r = f` | holds |
| Description: "GroebnerGeometry §1.11 states well-founded leading-term division over a commutative ring and identifies the terminal remainders of a Gröbner-basis division" | read against §1.11 at this head | as quoted | §1.11: `R` a commutative ring, the step relation "is well founded", "§1.2 identifies all terminal remainders with the normal form" | agrees |

Rows for the other statements stand as in the previous review, of `c9802d9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed since `c9802d9`) §1.11 | no other roadmap (own §§1.1–1.2, Mathlib, Tau Ceti) | — | — | *Needs:* line unchanged |
| Downstream consumers | MultivariateSignDetermination §1.2 (a consumer in this pull request, not a supplier) | yes, at this head | yes: its *Needs:* line cites GroebnerGeometry §1.11 for the terminal-remainder coefficients | no supplier edge is created |

- Source locators checked against the text: 0. Nothing changed since `c9802d9`; §1.11 carries no source locator, and no other target of the seeded sample lies in a changed passage.
- Library declarations opened at the pin, 2: `MonomialOrder.IsGroebnerBasis.basisQuotient_repr_mk` and `MonomialOrder.IsGroebnerBasis.isRemainder_iff_eq_normalForm` (`TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean`); the two absent names of C01 searched again in both pinned libraries.
- Cross-roadmap citations resolved, 2: MultivariateSignDetermination §1.2 and its `From GroebnerGeometry` entry cite §1.11 for what it states.
- Record: against the merge base the folder has 32 insertions and 0 deletions, one heading added (§1.11) and one line added to the downstream consumers; no layer or item removed, renumbered or retitled; no Lean declaration changed.
- Dependency check: `depcheck: 35 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing is changed outside the four roadmap folders of the pull request.
- Elaboration: `Suggested.lean` (unchanged) elaborates with 11 `sorry` warnings and nothing else; no `set_option`. Every automatic check passed; none set aside.
- Pull request text, read against the head: the title names the roadmap the pull request adds (MultivariateSignDetermination is not on main; the other three folders are); the description names the three supplier additions by section, and each exists (GroebnerGeometry §1.11, ZeroDimensionalIdeals §3.3, RealRootCountingAndIsolation §2.4, with §§2.2, 4.1, 4.3 present); "all three changed suggested Lean files" matches the diff (this folder's `Suggested.lean` is unchanged); the `1 + 2sr` bound is the one MultivariateSignDetermination §3.2 states. No sentence is contradicted by the head, and no removal, renumbering or supplier change of this folder is left unstated.

Overlap check: read GroebnerEliminationAndBezout (open), ZeroDimensionalIdeals and ToricIdealsAndMarkovBases (main); nothing shared with the changed passages. The two other open pull requests that change this folder merge cleanly with this one.

Source independence: changed passages only; 0 passages changed since `c9802d9`, compared with 0 sources (Cox–Little–O'Shea, Chapter 2, §3, the natural comparison for §1.11, is not readable); largest share MillerSturmfels, not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the SAGBI criterion and lifted-relation presentation of Bruns–Conca–Lembo (2025); Layer 5 the flag-minor degeneration of Kogan–Miller (2003) and the results of Reichstein (2003) and Thiéry–Thomassé (2006); Layer 6 the tree degenerations of Speyer–Sturmfels (2003). Rests on the README's sources.

## Not verifiable

- Cox–Little–O'Shea, Chapter 2, §3 (uncertified): not read, so the wording of §1.11 was not compared with it.

## Source issues

- none

## For the human reviewers

- Not tested: Cox–Little–O'Shea and MillerSturmfels could not be read legally; §1.11's wording was not compared with a textbook's account of the division algorithm.
