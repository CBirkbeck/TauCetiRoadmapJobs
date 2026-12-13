# Review of GroebnerGeometry (pull request #5534 at 5c5bd4f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 34 changed lines since `4bff01e`. The change is the one new section §1.11, read in full with the sections and pinned declarations it cites, the scope and conventions it touches, and the consumer that cites it. Needs changes, one finding: §1.11 plans an executable procedure (a list encoding, a merge routine, a division loop), which this roadmap's own scope section and Convention 8 exclude, and what remains of it once the procedure is set aside is already proved at the pin. There are two small corrections (one in untouched text) and one format note in untouched text; one question of policy is left to the human reviewers.

## R01 (P1) — §1.11 is a specification of a program, which the roadmap's scope excludes, and its mathematical content is already at the pin

After this change the README says two incompatible things. Its scope section (line 1389, unchanged) reads "Executable procedures, their programs and complexity bounds are outside this roadmap; its completion statements (§§1.4, 3.7) are existence and termination theorems", and Convention 8 (line 115) is headed "Mathematics, not algorithms". The new §1.11 (lines 370–402) is titled "Executable division", fixes a data representation ("a list of pairs `(a, c)` … sorted in strictly descending order for a supplied executable comparison"), and instructs "Implement the subtraction of a monomial multiple by shifting the exponents and scaling the coefficients, then merging the sorted lists and dropping zero coefficients". That is a program and its correctness proof, not a statement about polynomials; a roadmap states mathematics, and the background of an algorithm, not the algorithm.

Set the procedure aside and nothing is left for an implementer. The three mathematical claims of the third paragraph are: a remainder for the set underlying `G` exists; for a Gröbner basis with unit leading coefficients it equals the normal form; the coefficients of the normal form at standard monomials are the coordinates in `basisQuotient`. At the pin these are `MonomialOrder.exists_isRemainder` (cited in §1.1), `MonomialOrder.IsGroebnerBasis.isRemainder_iff_eq_normalForm` and `MonomialOrder.IsGroebnerBasis.basisQuotient_repr_mk` (both in `TauCeti/RingTheory/MvPolynomial/Groebner/NormalForm.lean`, the second and third named in §1.11's own *Needs:* line), and §1.2 already records the normal-form theory with the sentence "This roadmap restates none of it."

The smallest repair that keeps a §1.11: state the mathematics of the division step and drop the program. For instance: for a finite family `G` of monic polynomials, define the top-reduction step on pairs (pending dividend `p`, partial remainder `r`): if the leading monomial `x^a` of `p ≠ 0` is divisible by the leading monomial of some `g ∈ G`, replace `p` by `p − c x^(a−b) g`; otherwise move the leading term of `p` to `r`. Prove that the leading exponent of `p` strictly decreases, so the relation is well founded; that every chain from `(f, 0)` ends at `(0, r)` with `MonomialOrder.IsRemainder m f G r`, whichever divisor is chosen at each step; and conclude from §1.2 that `r` is the normal form when `G` is a Gröbner basis. No list encoding, no merge routine, no "Implement", no "executable" in the title; the two Checks can stay as they are (both are true: see the table). The scope sentence at line 1389 then remains true. Alternatively remove §1.11 and let the consuming roadmap cite §1.2 and the three pinned declarations; whether that roadmap may itself carry the list encoding is a question for its own review.

## C01 — §1.11 is stated over a field and on `Fin n`, narrower than the roadmap's own convention for division

Convention 1 (lines 75–79) says division with remainder "is stated over a commutative ring for divisors whose nonzero members have unit leading coefficients", and that the variable type is any finite `σ`. §1.11 opens "Over a field with decidable coefficient equality" and fixes `a : Fin n → ℕ`, although its divisors are monic and no inverse is ever taken: over `ℤ`, dividing `2x³` by `x² − y` (lex, `x > y`) gives `2x³ − 2x(x² − y) = 2xy`, a remainder, with integer coefficients throughout. The pinned declarations it cites are stated for `[CommRing R]` and a general `σ` (`NormalForm.lean`, the section opened at its `variable [CommRing R]` line). In whatever form the section is kept after R01, state it over a commutative ring with monic divisors and a finite variable type. The closing clause "the reductions of `1`, of any product of standard monomials, and of any input polynomial" lists one consumer's three uses of a single fact; "of any polynomial" says the same.

## C02 — Untouched text: §2.3 (lines 464, 466) and the Tau Ceti supplier list (lines 1471, 1473) name two declarations that are not at the pin

`AddMonoidAlgebra.isIntegralElem_single_one_iff` occurs nowhere in the pinned Tau Ceti or Mathlib; the integrality of monomials is `AddMonoidHom.isIntegralElem_mapDomainRingHom_single_coeff` and its neighbours in `TauCeti/Algebra/MonoidAlgebra/IsIntegral.lean`. `AddSubmonoid.nsmulSaturation_inf_closure_eq` is the beginning of the pinned name `AddSubmonoid.nsmulSaturation_inf_closure_eq_self_of_isIntegrallyClosed_addMonoidAlgebra` (`TauCeti/Algebra/MonoidAlgebra/Saturation.lean`). The pull request did not write these lines; this is for a separate change.

## N01 — Untouched text: in §1.1 (line 157), "contraction to the variables `e τ`" uses the direction of `e` from §1.7, not §1.1's `e : σ → τ`

With §1.1's `e : σ → τ` the variables are the image `e σ`. Carried from the previous review; the pull request did not touch the line.

## Verified sound

| Statement | Instances tried | Statement side | Other side (computed or library) | Result |
|---|---|---|---|---|
| §1.11 Check 1: `x³ + y` by `[x² − y, y² − 1]`, lex `x > y` | run the step by hand | `xy + y` | `x³ + y − x(x² − y) = xy + y`; `xy` divisible by neither `x²` nor `y²`, moved; `y` likewise; remainder `xy + y` | holds |
| same, "Gröbner basis" side | S-polynomial | normal form `xy + y` | `y²(x² − y) − x²(y² − 1) = x² − y³ → y − y³ → 0`; standard monomials `1, x, y, xy`; `xy + y` supported there | holds |
| §1.11 Check 2: divide by `[1]`, by `[]` | `f = 0`, `f = x + 1` | `0`; `f` | every exponent `≥ 0`, each term cancelled, `0`; no divisor, every term moved, `f` | holds |
| §1.11: result satisfies `IsRemainder` | `f = 0`; `f = x³ + y` | degree bound, support condition | each subtracted multiple `c x^(a−b) g` has `deg g + (a − b) = a ≤ deg f`; `f = 0`: quotients `0`, `⊥ ≤ ⊥` (`withBotDegree`); `Groebner/Basic.lean`, `IsRemainder` | holds |
| §1.11: equals `normalForm`; coordinates in `basisQuotient` | pinned statements | "If `G` is a Gröbner basis of `I`" | `isRemainder_iff_eq_normalForm`: `m.IsRemainder f G r ↔ r = h.normalForm hG f`; `basisQuotient_repr_mk`: `repr (mk f) c = (normalForm f).coeff c`; both `[CommRing R]`, unit leading coefficients | holds; already at the pin (R01) |
| §1.11 generality | `ℤ[x, y]`, `2x³` by `x² − y` | "Over a field" | `2x³ − 2x(x² − y) = 2xy`, no inverse used | narrower than Convention 1 (C01) |
| Scope, line 1389, against §1.11 | read both | "Executable procedures … are outside this roadmap" | §1.11 title and "Implement the subtraction …" | contradiction (R01) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.11 | no other roadmap (own §§1.1–1.2, Mathlib, Tau Ceti) | — | — | §§1.1, 1.2 exist at lines 132, 176 and state remainders and normal forms |

- Source locators checked against the text: 0. §1.11 cites no source; no target of the seeded sample falls in the changed or affected passages.
- Library declarations opened at the pin, 5: `MonomialOrder.IsRemainder` and `IsGroebnerBasis` (`Groebner/Basic.lean`), `IsGroebnerBasis.basisQuotient_repr_mk`, `IsGroebnerBasis.isRemainder_iff_eq_normalForm`, `IsGroebnerBasis.normalForm` (`Groebner/NormalForm.lean`); `RemainderStep` (`Groebner/Completion.lean`) is the completion step, not a division step, so the reduction relation proposed in R01 is not at the pin.
- Cross-roadmap citations resolved: the consumer MultivariateSignDetermination (§1.2 and its supplier list, this pull request) cites GroebnerGeometry §1.11; no other roadmap, open or on main, states an executable division (searched the open heads and main).
- Record: the README at the merge base against the head: 34 insertions, 0 deletions, no layer or item removed or renumbered; §1.11 is placed after §1.10, before the layer's Examples, with the next free id.
- Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the three roadmap folders of the pull request.
- Elaboration: `Suggested.lean` (unchanged) elaborates with 11 `sorry` warnings and nothing else; no `set_option`. Every automatic check passed; none set aside.
- Pull request text: the description's sentence on GroebnerGeometry §1.11 ("executable division by a supplied finite monic Gröbner basis and agreement with the existing normal form") agrees with the head.
- Previous review (of another pull request's head): no finding to account for; its format note on §1.1 stands unrepaired in untouched text and is N01 above.

Overlap check: read GroebnerEliminationAndBezout (open), ZeroDimensionalIdeals and ToricIdealsAndMarkovBases (main); nothing shared with §1.11. The one other open pull request that changes this folder merges cleanly with this one.

Source independence: changed passages only; 1 passage (§1.11) which cites no source, compared with 0 sources (Cox–Little–O'Shea, Chapter 2, §3, the natural comparison, is not readable); largest share MillerSturmfels, not readable; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the SAGBI criterion and lifted-relation presentation of Bruns–Conca–Lembo (2025); Layer 5 the flag-minor degeneration of Kogan–Miller (2003) and the results of Reichstein (2003) and Thiéry–Thomassé (2006); Layer 6 the tree degenerations of Speyer–Sturmfels (2003). Rests on the README's sources.

## Not verifiable

- Cox–Little–O'Shea, Chapter 2, §3 (uncertified): not read, so the wording of §1.11's division step was not compared with it.

## Source issues

- none

## For the human reviewers

- Scope: §1.11 plans an executable routine while the README's line 1389 excludes executable procedures; the pinned Tau Ceti does hold computable modules elsewhere. Whether roadmaps may plan such routines is a policy decision.
- Not tested: Cox–Little–O'Shea and MillerSturmfels could not be read legally; §1.11's wording was not compared with a textbook's account of the division algorithm.
