# Review of GroebnerGeometry (pull request #5534 at 4a1df4c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 46 lines changed since `5c5bd4f`, all of them in §1.11. Accepted: the previous finding is repaired. §1.11 now states a leading-term division step as a relation on pairs of polynomials over a commutative ring, its well-foundedness, and that every maximal chain ends in a remainder; the program, the list encoding and the word "executable" are gone, so the scope sentence and Convention 8 hold again. I recomputed the statement and its three Checks and found nothing false. There are one small correction and three format notes, none blocking; two of them concern text this pull request did not write. One note is left for the human reviewers.

## C01 — Untouched text: §2.3 (lines 460, 462) and the Tau Ceti supplier list (lines 1467, 1469) name two declarations that are not at the pin

`AddMonoidAlgebra.isIntegralElem_single_one_iff` occurs nowhere in the pinned Tau Ceti or Mathlib; the integrality of monomials is `AddMonoidHom.isIntegralElem_mapDomainRingHom_single_coeff` and its neighbours in `TauCeti/Algebra/MonoidAlgebra/IsIntegral.lean`. `AddSubmonoid.nsmulSaturation_inf_closure_eq` is the beginning of the pinned name `AddSubmonoid.nsmulSaturation_inf_closure_eq_self_of_isIntegrallyClosed_addMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Saturation.lean`). Carried from the previous review; the pull request did not write these lines, and this is for a separate change.

## N01 — Untouched text: in §1.1 (line 157), "contraction to the variables `e τ`" uses the direction of `e` from §1.7, not §1.1's `e : σ → τ`

With §1.1's `e : σ → τ` the variables are the image `e σ`. Carried from the previous review; the pull request did not touch the line.

## N02 — The second Check of §1.11 (line 397) names no monomial order

"Over `ℤ`, dividing `2x³` by `{x² − y}` gives `2xy`" holds for every order with `x² > y` (lex `x > y`, every degree order). For lex `y > x` the leading term of `x² − y` is `−y`, so the divisor is not monic and lies outside the section's hypothesis. "In the same order" would say which case is meant.

## N03 — `## Downstream consumers` (line 1326) does not name the roadmap that §1.11 was added for

MultivariateSignDetermination §1.2 cites §1.11; a sentence in that list saying so would let a reader of this roadmap find the consumer. Optional.

## Previous findings

- R01 — repaired: §1.11 is now "Leading-term reduction and division chains": a step on pairs `(p,r)`, "the step relation is well founded", "Every maximal chain from `(f,0)` ends at `(0,r)` with `MonomialOrder.IsRemainder m f G r`". No list encoding, no "Implement".

The previous C01 (field and `Fin n` narrower than Convention 1) is repaired: §1.11 opens "Let `R` be a commutative ring, `σ` a finite type of variables", and the `ℤ` instance is now a Check. The previous C02 and N01 are in untouched text and stand as C01 and N01 above.

## Verified sound

| Statement | Instances tried | Statement side | Other side (computed or library) | Result |
|---|---|---|---|---|
| §1.11: each step strictly lowers `withBotDegree p` | divisor step; transfer step; `p` a single term | degree drops | `g` monic, so `c x^(a−b) g` has leading term `c x^a`; difference has degree `< a` or is `0` (`⊥`); transfer removes `c x^a` | holds |
| §1.11: well-founded; maximal chains end at `(0,r)` | `f = 0`; zero ring; `G = ∅` | chain ends with `p = 0` | `f = 0`: no step, `r = 0`; zero ring: no nonzero `g`, `f = 0`; `G = ∅`: all terms transferred, `r = f` | holds |
| §1.11: terminal `r` satisfies `IsRemainder m f G r`, any divisor choice | `x³ + y` by `{x² − y, y² − 1}`; `f = 0` | degree bound and support condition | every `a ≤ deg f`, so `deg g + deg q_g ≤ deg f`; `f = 0`: `⊥ ≤ ⊥`; transferred `x^a` has no `b ≤ a`, matching `¬ m.degree b ≤ c` | holds |
| §1.11: Gröbner case equals normal form; coordinates | pinned statements | "§1.2 identifies all terminal remainders with the normal form" | `isRemainder_iff_eq_normalForm`: `IsRemainder f G r ↔ r = normalForm f`; `basisQuotient_repr_mk`: `repr (mk f) c = (normalForm f).coeff c`; monic gives unit leading coefficients | holds |
| Check 1: `x³ + y` by `{x² − y, y² − 1}`, lex `x > y` | by hand | `xy + y` | `x³ + y − x(x² − y) = xy + y`; `xy`, `y` divisible by neither `x²` nor `y²`; `r = xy + y` | holds |
| Check 2: over `ℤ`, `2x³` by `{x² − y}` | lex `x > y`; lex `y > x` | `2xy` | `2x³ − 2x(x² − y) = 2xy`, `x² ∤ xy`, `r = 2xy`; with `y > x` leading term `−y`, not monic | holds where the hypothesis does (N02) |
| Check 3: divide by `{1}`, by `∅` | `f = x + 1` | `0`; `f` | exponent `0 ≤ a` always, each term cancelled, `r = 0`; no divisor, `r = x + 1` | holds |
| Scope sentence (line 1385) and Convention 8 against §1.11 | read all three | "Executable procedures … are outside this roadmap" | §1.11 holds no encoding, routine or "executable" | consistent |

Rows for untouched statements stand as in the previous review, of `5c5bd4f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.11 | no other roadmap (own §§1.1–1.2, Mathlib, Tau Ceti) | — | — | §§1.1, 1.2 state remainders and normal forms |

- Source locators checked against the text: 0. §1.11 cites no source; no target of the seeded sample falls in the changed passages.
- Library declarations opened at the pin, 7: `MonomialOrder.withBotDegree`, `leadingTerm` (`Mathlib/RingTheory/MvPolynomial/MonomialOrder.lean`), `div_set` (`Mathlib/RingTheory/MvPolynomial/Groebner.lean`), `IsRemainder`, `exists_isRemainder` (`Groebner/Basic.lean`), `IsGroebnerBasis.basisQuotient_repr_mk`, `IsGroebnerBasis.isRemainder_iff_eq_normalForm` (`Groebner/NormalForm.lean`). `RemainderStep` (`Groebner/Completion.lean`) is the completion step on finite sets, so the division-step relation is not at the pin.
- Cross-roadmap citations resolved, 2: MultivariateSignDetermination §1.2 and its supplier list (this pull request) cite §1.11 for "every maximal leading-term division chain gives those same coefficients", which §1.11 states.
- Record: against the merge base the folder has 30 insertions and 0 deletions, one heading added (§1.11, after §1.10, before the layer's Examples, next free id, with a `*Needs:*` line and no record line); no layer or item removed or renumbered.
- Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the four roadmap folders of the pull request.
- Elaboration: `Suggested.lean` (unchanged) elaborates with 11 `sorry` warnings and nothing else; no `set_option`. Every automatic check passed; none set aside.
- Pull request text: the description's sentence "GroebnerGeometry §1.11 states well-founded leading-term division over a commutative ring and identifies the terminal remainders of a Gröbner-basis division" agrees with the head.

Overlap check: read GroebnerEliminationAndBezout (open), ZeroDimensionalIdeals and ToricIdealsAndMarkovBases (main); nothing shared with §1.11. The one other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 1 passage (§1.11) which cites no source, compared with 0 sources (Cox–Little–O'Shea, Chapter 2, §3, the natural comparison, is not readable); largest share MillerSturmfels, not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the SAGBI criterion and lifted-relation presentation of Bruns–Conca–Lembo (2025); Layer 5 the flag-minor degeneration of Kogan–Miller (2003) and the results of Reichstein (2003) and Thiéry–Thomassé (2006); Layer 6 the tree degenerations of Speyer–Sturmfels (2003). Rests on the README's sources.

## Not verifiable

- Cox–Little–O'Shea, Chapter 2, §3 (uncertified): not read, so the wording of §1.11's division step was not compared with it.

## Source issues

- none

## For the human reviewers

- Not tested: Cox–Little–O'Shea and MillerSturmfels could not be read legally; §1.11's wording was not compared with a textbook's account of the division algorithm.
