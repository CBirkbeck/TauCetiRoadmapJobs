# Review of ZeroDimensionalIdeals (pull request #5534 at c9802d9)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review accepted, and this round read the pull request's title and description against it. Every sentence of the description that bears on this folder agrees with the head (§3.3 over ordered real closed fields, nonreduced algebras and the zero algebra included, one added Lean statement), and no finding remains, so the folder is accepted. Two small corrections and two format notes of the previous review stand in untouched text, none blocking. The Basu–Pollack–Roy locator of §3.3 is still left to the human reviewers.

## C01 — Untouched text: `README.md`, 2.2 and 2.3 take the ideal over the algebraically closed field itself, narrower than Cox's statements

Layer 2 opens by taking the points "over `K` itself" (lines 201–202) and 2.2, 2.3 assume `K` algebraically closed, while Cox's Theorem 1.1 and formula (1.2) are for any field with the points over its algebraic closure (Cox2020 lines 13–40). The README does not say at these locators that it is narrower. Naming Cox's setting at the two locators would do.

## C02 — Untouched text: `README.md`, 2.3, "with Cox's sign convention" reads as if the displayed formula used it

The parenthesis at line 254 follows the monic product `∏ (X − C (f a)) ^ μ(a)`, whereas Cox's (1.2) is for `det(m_f − x I)` (Cox2020 lines 37–40). "Cox states it for `det(m_f − X)`, see Conventions" would read correctly.

## N01 — Untouched text: `README.md`, 3.1 and References, the proof of Cox's Theorem 4.1 is on p. 6 only

Lines 329 and 809 give "proof pp. 6–7"; the proof ends on p. 6 (Cox2020 line 285).

## N02 — Untouched text: `README.md`, the Check of 4.2 on "Sturmfels's degree-8 eliminant" has no locator

Line 537 attributes the polynomial to the book without a page or example number.

## Previous findings

The previous review, of the same head `c9802d9`, had no finding (no R item) and accepted the folder. Its small corrections and format notes at this head, the folder being unchanged:

- Its C01, C02 — not repaired; written again as C01, C02 above.
- Its N01, N02 — not repaired; written again as N01, N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.3, signature of `u ↦ trace(h u²)` equals `#{φ(h) > 0} − #{φ(h) < 0}` (the statement the description cites), with `sigPos_sub_sigNeg_traceForm_compl₂_lmul` | `R[ε]/(ε²)`, `h = 1`, `h = ε`; `R[i]`, `h = i`, general `h = u + vi`; `A = 0`; `R × R`, `h = (1, −1)`, `h = (1, 1)` | Gram `[[2,0],[0,0]]` → 1 = 1 − 0; zero form → 0 = 0; `[[0,−2],[−2,0]]` → 0 = 0, det `−4(u² + v²)`; empty → 0 = 0; `diag(1,−1)` → 0 = 1 − 1; `diag(1,1)` → 2 = 2 | holds | none |
| Description: "§3.3 states the weighted trace-signature theorem for arbitrary ordered real closed fields … includes nonreduced algebras and the zero algebra" | README lines 413–424; the Lean binders | `[Field R] [LinearOrder R] [IsStrictOrderedRing R] [IsRealClosed R]`, `[Module.Finite R A]`, no reducedness or `Nontrivial`; README says both cases are included | agrees | none |
| Description: "Checked all three changed suggested Lean files" | the pull request's diffstat | three `Suggested.lean` changed (this folder, RealRootCountingAndIsolation, MultivariateSignDetermination); GroebnerGeometry changes its README only | agrees | none |

The rows for the untouched statements stand as in the previous review, of `c9802d9`.

- The pull request's text: the title names the added roadmap; the description names the three revised supplier folders and, for this one, §3.3. Checked at this head: GroebnerGeometry §1.11, RealRootCountingAndIsolation §§2.2, 2.4, 4.1, 4.3 exist under those ids; MultivariateSignDetermination states the `1 + 2sr` bound (README §3.2) and declares `tarskiQuery` through `charpoly` sign variations, `exists_adapted_rows_succ` and `weightedQuery_eq_polynomial_tarskiQuery`. No sentence contradicted; for this folder no section, layer or declaration is removed or renumbered, and no roadmap supplier is added.
- Source locators checked against the text: 3 (Cox2020 Theorem 1.1 and (1.2), lines 13–40; end of the proof of Theorem 4.1, line 285), for the carried remarks. The seeded sample falls in no changed passage (0 changed lines).
- Library declarations opened at the pin: 4 (`Ideal.zeroLocusEquivAlgHom`, `TauCeti/RingTheory/MvPolynomial/ZeroLocus.lean`; `TauCeti.RealClosure.isAlgClosed_quadraticAlgebra`, `TauCeti/FieldTheory/RealClosure/AlgebraicClosed.lean`; `LinearMap.trace_eq_add_of_exact`, `TauCeti/LinearAlgebra/Trace/Exact.lean`; `IsArtinianRing.quotNilradicalPowEquivPi`, `Mathlib/RingTheory/Artinian/Module.lean`).
- Cross-roadmap citations: no changed section cites another roadmap (nothing changed), so no citation table; MultivariateSignDetermination §2.2 cites this roadmap's §3.3, which exists and states the signature identity it uses.
- Overlap check: read GroebnerEliminationAndBezout, GroebnerGeometry, ToricIdealsAndMarkovBases, RealRootCountingAndIsolation; the one-variable Hermite theorem is owned by RealRootCountingAndIsolation §4.3 and the general-algebra signature by §3.3 here, as the Scope says; nothing else shared. The two other open pull requests that change this folder merge cleanly with this one.
- Record: against the merge base no layer, heading or Lean declaration is removed or renumbered; one heading (3.3) and one declaration added.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside its four roadmap folders.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (13 theorems). The automatic checks all passed on this head.

Source independence: changed passages only; 0 passages changed since the previous review, so none compared; no layer added, removed or reordered, so the arrangement was not compared again; the previous review's comparison stands.

Research link: Layer 3 is the trace-form count of real solutions (Pedersen–Roy–Szpirglas, as surveyed by Cox 2020), now over every real closed field, the form in which Basu–Pollack–Roy (2006) use it for multivariate sign determination; rests on the README's References and Cox2020 lines 383–397.

## Not verifiable

- Basu–Pollack–Roy, *Algorithms in Real Algebraic Geometry*, second edition, §4.6, Theorem 4.100, pp. 151–152 (the locator of 3.3): the Springer copy is paywalled and no legal copy with the 2006 numbering was read. The statement of 3.3 was verified by computation (table above). The description's sentence that the page locators were verified against the 2006 edition could not be checked for the same reason.

## Source issues

- none

## For the human reviewers

- **Not tested.** Basu–Pollack–Roy (2006), Theorem 4.100, pp. 151–152, the only source §3.3 cites (`TauCetiRoadmap/ZeroDimensionalIdeals/README.md`, lines 436 and 799–800), could not be read: wording and locator of §3.3 were not compared with it.
