# Review of ZeroDimensionalIdeals (pull request #5534 at 4a1df4c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 59 changed lines since `4bff01e`. The new §3.3 (the signature of `u ↦ trace(h u²)` on a finite-dimensional commutative algebra over a real closed field) and its Lean statement were checked on the zero algebra, `R[ε]/(ε²)`, `R[i]` and a four-dimensional quotient, its route against the pinned declarations it names, and its place among the neighbouring roadmaps; nothing false was found, so the folder is accepted. There are three small corrections (one on the new text, two on untouched text) and four format notes, none blocking. The Basu–Pollack–Roy locator could not be read against the book, which is left to the human reviewers.

## C01 — §3.3 does not say how it stands to the one-variable Hermite theorem of RealRootCountingAndIsolation §4.3

With §3.3 stated over every real closed field, the signature clause of RealRootCountingAndIsolation §4.3 (`TauCetiRoadmap/RealRootCountingAndIsolation/README.md`, line 509: the signature of `Her(f, g)` is the Tarski query, over a real closed field) is the case `A = R[X]/(f)`, `h = g` of §3.3, once Hermite's matrix is read as the Gram matrix of the trace form in the power basis (its §4.1). A reader of either roadmap cannot tell which statement to use or whether one is meant to be derived from the other; the scope section of this README names Tau Ceti's Sturm–Tarski theorem for the same purpose but not that section.

The two do not coincide (that section gives both indices of inertia, with the count of non-real roots, for a matrix; §3.3 gives the signature for any finite algebra), so neither is a restatement. One sentence under "Scope and ownership" would settle it, for example: "The one-variable case of 3.3, with both indices of Hermite's matrix, is RealRootCountingAndIsolation §4.3; no statement here uses it."

## C02 — Untouched text: `README.md`, 2.2 and 2.3 take the ideal over the algebraically closed field itself, narrower than Cox's statements

Layer 2 opens with "the points are taken over `K` itself" (line 201) and 2.2, 2.3 assume `K` algebraically closed, while Cox's Theorem 1.1 and formula (1.2) are for any field with the points over its algebraic closure (Cox2020 lines 13–40). The README does not say at these locators that it is narrower. Naming Cox's setting at the two locators would do; this text is not part of the change.

## C03 — Untouched text: `README.md`, 2.3, "with Cox's sign convention" reads as if the displayed formula used it

The parenthesis at line 254 follows the monic product `∏ (X − C (f a)) ^ μ(a)`, whereas Cox's (1.2) is for `det(m_f − x I)`. "Cox states it for `det(m_f − X)`, see Conventions" would read correctly; this text is not part of the change.

## N01 — An unbalanced code span in the first sentence of §3.3

Line 414 reads "and `A) a finite-dimensional commutative": the closing backtick is a parenthesis, so the code spans of the whole paragraph render inverted. It should be `` `A` a finite-dimensional ``.

## N02 — The Dependencies paragraph of Layer 3 stops at 3.2

Line 459 says what 3.1 and 3.2 use; a sentence for 3.3 (it uses the routes of 3.1 and 3.2 and Tau Ceti's algebraic closedness of `R[i]`) would complete it.

## N03 — Untouched text: `README.md`, 3.1 and References, the proof of Cox's Theorem 4.1 is on p. 6 only

Lines 329 and 803 give "proof pp. 6–7"; the proof ends on p. 6 (Cox2020 line 285).

## N04 — Untouched text: `README.md`, the Check of 4.2 on "Sturmfels's degree-8 eliminant" has no locator

Line 536 attributes the polynomial to the book without a page or example number.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.3 signature of `u ↦ trace(h u²)` (README and `sigPos_sub_sigNeg_traceForm_compl₂_lmul`) | `A = 0`; `A = R`, `h = c`; `R[ε]/(ε²)`, `h = 1, ε`; `R[i]`, `h = 1, i, 0`; `R × R`, `h = (1, −1)` | 0 = 0 (no algebra map); form `c u²`, sign c = sign c; `2a²` → 1 = 1, form 0 → 0 = 0; `diag(2,−2)`, `[[0,−2],[−2,0]]`, 0 → 0 = 0 (no map); `a² − b²` → 0 = 1 − 1 | holds | none |
| 3.3 on a four-dimensional quotient, agreement with 3.2 | `R[x,y]/(x²−y, y²−1)`, `h = x`, `x − 2` | local factors `R, R, R[i]`: signs `+,−`, pair 0 → 0; signs `−,−`, pair 0 → −2; 3.2's Check gives `(2,2)`, `(1,3)` | agree | none |
| 3.3 route: the factor `R[i]` | image `u + vi` in basis `1, i` | Gram `[[2u, −2v], [−2v, −2u]]`, determinant `−4(u² + v²)`; zero form when `u = v = 0`, else type `(1,1)` | signature 0 in both cases | none |
| 3.3 route: residue fields and weights | a subfield of `R[i]` containing `R` and `u + vi`, `v ≠ 0`; local factor of length `e` | contains `v⁻¹((u+vi) − u) = i`, so it is `R[i]`; trace on the factor is `e · trace(κ/R)`, `e ≥ 1`, positive in characteristic 0 | holds | none |
| 3.3 route: generality of the named inputs | each declaration at the pin | `sigPos_lift_radical`, `sigPos_comp_of_surjective`: any linearly ordered field, finite dimension; `trace_eq_add_of_exact`: any commutative ring; `isAlgClosed_quadraticAlgebra`: `[Field R] [IsRealClosed R]` | cover the use | none |
| 3.3 Lean statement against the README | elaborated type; the quadratic form at `u` | binders `Field`, `LinearOrder`, `IsStrictOrderedRing`, `IsRealClosed`, `Module.Finite` all kept; `simp; ring_nf` proves the form is `trace(h * u²)` | same generality | none |
| 3.3 Checks | `R[ε]/(ε²)`; `R[i]`, `h = i` | 1 and 0 (a count with multiplicity would give 2 for `h = 1`); `[[0,−2],[−2,0]]`, type `(1,1)` | true, and the first separates a wrong variant | none |
| 3.3 specialisation to 3.2 | `R = ℝ`, `A = MvPolynomial σ ℝ ⧸ I` | `Ideal.zeroLocusEquivAlgHom I : zeroLocus K I ≃ (MvPolynomial σ k ⧸ I →ₐ[k] K)` with value `aeval a p` on classes | 3.2 is the case | none |
| 3.3 against RealRootCountingAndIsolation §4.3 | `A = R[X]/(f)`, `h = g` | §4.3: signature of `Her(f, g)` is `TaQ(g, f)`; §3.3: signed count of roots of `f` in `R` | same number, different carriers | C01 |

- Source locators checked against the text: 0 of the change's 1 (Basu–Pollack–Roy, Theorem 4.100, not readable); the route of 3.3 was checked as mathematics instead, and Cox2020 Theorem 5.3 (lines 444–470), which 3.2 cites for the real case, was reread beside it.
- Library declarations opened at the pin: 9. Mathlib `IsRealClosed` (`Mathlib/FieldTheory/IsRealClosed/Basic.lean`, a class on `[Field R]`), `sigPos`, `exists_finrank_eq_sigPos_and_posDef`, `QuadraticForm.sigPos_of_equiv_weightedSumSquares` (`Mathlib/LinearAlgebra/QuadraticForm/Signature.lean`), `IsArtinianRing.quotNilradicalPowEquivPi`; Tau Ceti `TauCeti.RealClosure.isAlgClosed_quadraticAlgebra` (`TauCeti/FieldTheory/RealClosure/AlgebraicClosed.lean`), `LinearMap.trace_eq_add_of_exact` (`TauCeti/LinearAlgebra/Trace/Exact.lean`), `Ideal.zeroLocusEquivAlgHom` (`TauCeti/RingTheory/MvPolynomial/ZeroLocus.lean`), `QuadraticForm.sigPos_lift_radical` and `sigNeg_lift_radical` (`TauCeti/LinearAlgebra/QuadraticForm/Signature.lean`). All exist with the names and files the README gives. No declaration of either library states the theorem of 3.3 (searched for trace forms together with `sigPos`/`sigNeg`).
- Cross-roadmap citations: the changed section cites no other roadmap. MultivariateSignDetermination §2.2 of this pull request cites §3.3 for the signed count of algebra maps over a real closed field, which is what §3.3 states.
- Overlap check: read GroebnerEliminationAndBezout, GroebnerGeometry, ToricIdealsAndMarkovBases, RealRootCountingAndIsolation, PolynomialRemainderSequencesAndResultants; one neighbour: the one-variable Hermite theorem, owned by RealRootCountingAndIsolation §4.3, of which §3.3 is the general-algebra form without the separate indices (C01); nothing else shared. The other open pull request that changes this folder merges cleanly with this one.
- Record: the README at the merge base has 5 layers and the head keeps all of them with their titles; no heading or Lean declaration is removed; §3.3 takes the next free id of Layer 3 and stands after 3.2.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside its four roadmap folders.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (13 theorems). One-tactic probe on the new theorem: `simp` leaves the goal and `rfl` fails. Headline theorems: the 12 of the earlier review and 3.3, all stated; the module docstring's "every headline theorem of the README is stated here" still holds.
- The pull request's text: its sentence on this folder (§3.3 over arbitrary ordered real closed fields, nonreduced algebras and the zero algebra included) agrees with the head. The automatic checks all passed on this head. The earlier review had no finding; its two small corrections and two format notes stand in untouched text (C02, C03, N03, N04).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | no other roadmap (its own §§3.1–3.2, Mathlib and Tau Ceti) | — | — | nothing to resolve |

Downstream use: the signed count `#{φ(h) > 0} − #{φ(h) < 0}` as a signature over a real closed field (consumer: MultivariateSignDetermination §2.2), 5 clauses: ordered real closed `R` → Mathlib `IsRealClosed` with `LinearOrder`, `IsStrictOrderedRing`; finite commutative `R`-algebra `A` → `Module.Finite R A`; weighted form → `Algebra.traceForm`, `LinearMap.compl₂`, `Algebra.lmul`; signature → Mathlib `sigPos`, `sigNeg`; algebra maps as points → Tau Ceti `Ideal.zeroLocusEquivAlgHom`.

Source independence: changed passages only; 3 passages (the statement of 3.3, its route, its docstring) compared with 1 source (Cox2020, Theorem 5.3 and proof), none shared beyond formulas; largest share of the change's locators Basu–Pollack–Roy, 1 of 1, whose text could not be read; the change adds no layer, so the arrangement was not compared.

Research link: Layer 3 is the trace-form count of real solutions (Pedersen–Roy–Szpirglas, as surveyed by Cox 2020), now over every real closed field, the form in which Basu–Pollack–Roy (2006) use it for multivariate sign determination; rests on the README's References and Cox2020 lines 383–397.

## Not verifiable

- Basu–Pollack–Roy, *Algorithms in Real Algebraic Geometry*, second edition, §4.6, Theorem 4.100, pp. 151–152 (the locator of 3.3): the Springer copy is paywalled, and the edition one of its authors posts on her university page did not answer (and numbers its theorems differently from the 2006 printing). The statement and the route of 3.3 were verified by computation, independently of the book.

## Source issues

- none

## For the human reviewers

- **Not tested.** The only source the change cites, Basu–Pollack–Roy (2006), Theorem 4.100, pp. 151–152 (`TauCetiRoadmap/ZeroDimensionalIdeals/README.md`, lines 436 and 793–794), could not be read: wording and locator of §3.3 were not compared with it.
