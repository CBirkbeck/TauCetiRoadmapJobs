# Review of TraceInequalitiesAndQuantumEntropy (pull request #2975 at 3bad7e0)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of the 4 lines changed since `0c9fa0c`; the previous review had no finding, and its one format note is applied correctly: the scope sentence on trace superadditivity now states its hypotheses (`f` convex on `[0, ∞)` with `f(0) ≤ 0`, `A` and `B` positive semidefinite) and names its owner, and the statement was recomputed and follows from the cited majorization as the sentence says. Five of the seven cited books still could not be read, which is reported to the human reviewers.

## Previous findings

The previous report (of `0c9fa0c`) was an acceptance with no finding; its one format note is accounted for here.

- N01 — repaired: Scope and ownership (lines 724–727) reads "for `f` convex on `[0, ∞)` with `f(0) ≤ 0` and `A`, `B` positive semidefinite … the Rotfel'd–Thompson majorization of EigenvalueAndSingularValueInequalities, Section 4.1, summed against the convex `f`". The repair introduces no new problem.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| Scope: `Tr f(A) + Tr f(B) ≤ Tr f(A + B)`, `f` convex, `f(0) ≤ 0`, `A, B ≥ 0` | `f = t²`, `A = B = 1` (1×1) | `1 + 1 = 2 ≤ 4` | true | none |
| same, non-commuting | `f = t²`, `A = e₁e₁ᵀ`, `B` projector on `(e₁+e₂)/√2` | eigenvalues of `A + B`: `1 ± 1/√2`; left `2`, right `2.914 + 0.086 = 3` | true | none |
| same, `f(0) < 0` | `f = −t − 2`, `A = B = 1` | `−3 − 3 = −6 ≤ −4` | true | none |
| same, hypothesis `f(0) ≤ 0` needed | `f = 1`, `A = B = 1`; `A = B = 0`, any `f` | `2 > 1`; `2n·f(0) ≤ n·f(0)` iff `f(0) ≤ 0` | hypothesis sharp, and stated | none |
| same, derivation from the cited majorization | `(λ(A), λ(B)) ≺ (λ(A+B), 0)`; instance `(1, 1, 0, 0) ≺ (1.707, 0.293, 0, 0)`: partial sums `1 ≤ 1.707`, `2 ≤ 2` | convex `f` gives `Tr f(A) + Tr f(B) ≤ Tr f(A+B) + n·f(0) ≤ Tr f(A+B)` | the sentence's route is sound | none |
| cited supplier statement | EigenvalueAndSingularValueInequalities 4.1 on main: for positive semidefinite `G`, `H`, `(λ(G), λ(H))` is majorized by `(λ(G + H), 0)` | same hypotheses (positive semidefinite) as the scope sentence; its own route uses the concave case with `n f(0)` | states what is cited | none |

The rows for the untouched statements stand as in the previous review, of `0c9fa0c`.

- Source locators checked against the text: 0; the changed sentence cites no source, and no section of the seeded sample is touched by the diff.
- Library declarations opened at the pin: 0 new; the diff changes no Lean statement and names no library declaration.
- Cross-roadmap citations resolved on main: 1, EigenvalueAndSingularValueInequalities, Section 4.1 (heading "4.1 Sums", the Rotfel'd–Thompson majorization bullet, README lines 354 and 366–367 on main).
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line. The new citation stands under "Not owned here" and points to a roadmap on main.
- Elaboration of `Suggested.lean`: exit 0, 36 `sorry` warnings and nothing else; the file is unchanged since `0c9fa0c`, so the signature comparison and the one-tactic probe of the previous review stand.
- Pull request text against the head: the description's last bullet ("trace superadditivity is not a target here") still agrees with the head; 36 theorems, six local definitions, three imports and the supplier list unchanged; no change outside the folder.
- Automatic checks: all pass except the one set aside below.

Overlap check: read OperatorMonotoneFunctionsAndMatrixMeans, EigenvalueAndSingularValueInequalities, OperatorAlgebraDynamics; nothing shared. The change adds no object; the Rotfel'd–Thompson majorization is owned by EigenvalueAndSingularValueInequalities, Section 4.1, and is only pointed to.

Source independence: changed passages only; 1 passage compared with 0 sources (it cites none; it was set beside the wording of EigenvalueAndSingularValueInequalities 4.1 and shares only the name of the majorization); largest share Watrous, 21 of about 74 locators, unchanged; the diff adds, removes and reorders no layer, so the arrangement was not compared again. Not read: Bhatia, Simon, Bratteli–Robinson, Bengtsson–Życzkowski, Hiai's book.

Research link: Layers 2–3 are the Lieb, Ando and data-processing theorems that the README's closing section names as inputs to Petz recovery, the Fawzi–Renner bounds and the multivariate trace inequalities of Sutter, Berta and Tomamichel; Hiai (2018) extends the divergence theory to von Neumann algebras. Rests on the README and on Hiai's paper.

## Not verifiable

- Bhatia, *Matrix Analysis* (about 19 locators): paywalled; no legal copy.
- Simon, *Loewner's Theorem on Monotone Matrix Functions* (about 12 locators): paywalled.
- Hiai, *Quantum f-Divergences in von Neumann Algebras*: no legal copy.
- Bengtsson–Życzkowski (6 locators): no open copy.
- Bratteli–Robinson (Lemma 6.2.21, Prop 6.2.22, p. 278): paywalled.
- Tropp, journal numbering and pages 181, 182, 194: only the arXiv version was read.

Automatic checks set aside as false positives: the section comment "Supplier names cited in the README" in `Suggested.lean` was reported as heading no declaration; it heads the `#check` lines that pin library names, which is the permitted use.

## Source issues

- none

## For the human reviewers

- **Not tested.** Five of the seven cited books (Bhatia, Simon, Hiai, Bengtsson–Życzkowski, Bratteli–Robinson; about 49 of 74 locators) could not be read legally; wording and locators were not compared with them. Watrous, the largest share, was read at every locator in an earlier review.
- **Licence.** Watrous was read from the author's own page, Tropp and Hiai's paper from arXiv; nothing is reused beyond statements and locators.
