# Review of IntegralWeylModulesOfGeneralLinearGroups (pull request #3027 at 382c87f)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/IntegralWeylModulesOfGeneralLinearGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `f0da4ff`: the `*Needs:*` line of 0.1 now cites "GroebnerGeometry Layer 5" where it cited "GroebnerGeometry G5", the wording the line has on `main`. The cited layer exists and states what 0.1 uses (flag minors, their diagonal leading terms with coefficient `1`, the standard-monomial basis), and the small correction of the previous review is repaired in the description. There is no finding and no small correction; one format note, not blocking, and nothing for a human to decide.

## N01 — 0.1 and the supplier contracts name one layer of GroebnerGeometry in two ways

The `*Needs:*` line of 0.1 (line 61) says "GroebnerGeometry Layer 5"; the second item of the statement (line 54), the route (line 59), the Dependencies of Layer 0 (line 151) and the supplier contract (line 483) say "G5". Both resolve, since GroebnerGeometry keeps a table of former labels in which G5 is Layer 5, so nothing is wrong; "Layer 5" at the other four places would spare a reader the lookup.

## Questions for the author

- Is 2.1 (c′), the total exponent `D(λ)` dividing `lcm(1, …, w)^{C(N,2)}` with the Chebyshev bound, a statement of [FormalProof]? The Labels paragraph names only 0.3, 3.2 and 3.4 as having parts that are this roadmap's own formulation; 2.1 gives no locator for (c′), and I found no statement of that shape in the source. If it is not, would the `*Origin:*` label of 2.1 say so? (Open since two reviews; the change does not touch it.)

## Previous findings

- The previous review, of `f0da4ff`, had no finding. Its one small correction (the description did not say that this roadmap gains ArakelovGeometryAndAbelianHeights as a supplier) is repaired: the description now reads "IntegralWeylModulesOfGeneralLinearGroups gains ArakelovGeometryAndAbelianHeights as a supplier, through Layer 1A of that roadmap", naming §1A.4 for 3.3, the layer for the label of 3.2 and §1A.5 for that of 3.4, which is what the supplier contract at line 491 and the labels at lines 394 and 415 say. The repair introduced no new problem.

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / source side | Result |
|---|---|---|---|---|
| 0.1 (standard bideterminants: basis, leading monomials, count), whose `*Needs:*` line changed | `N = 2`: one box; a column of two boxes; `λ = (2, 0)` | basis indexed by semistandard fillings, leading coefficient `1`, distinct leading monomials, count = Weyl dimension | one box: `x_11`, `x_21`, 2 = dim; column: `det`, leading term `x_11·x_22`, 1 = dim; `(2,0)`: `x_11²`, `x_11x_21`, `x_21²`, 3 = `(2 − 0 + 1)/1` | agrees |
| 0.1 `*Needs:*`: GroebnerGeometry Layer 5 gives the diagonal leading term | `n = 2`, rows `(0, 1)` and rows `(1, 0)` | main diagonal leads with coefficient `1` for increasing rows | GroebnerGeometry 5.1 and its Check: `z_(0,0)z_(1,1)` leads `det`; for rows `(1, 0)` the coefficient is `−1`, hypothesis "sorted rows" kept in 0.1 ("increasing rows") | agrees |

The rows of the previous review, of `f0da4ff`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | GroebnerGeometry Layer 5 | yes: `## Layer 5: minor, flag-minor and invariant algebras`, §§5.1, 5.3 | yes: flag minors on increasing rows and initial columns, diagonal leading term with coefficient `1` (5.1), standard monomials indexed by semistandard tableaux as a basis (5.3) | the former label G5 is mapped to Layer 5 in GroebnerGeometry's own table |
| 0.1 | ReductiveGroups §10D | yes: `#### 10D. Algebraic Peter–Weyl and polynomial monoid actions` | yes: the polynomial flag-minor algebra is the invariants of the right upper-unipotent action | unchanged citation; the section still stands after the merge of `main` |
| 0.1 | ClassicalGroups §5.1 | yes: `### 5.1 Dimension comparison` | yes: the Weyl dimension as the value of the Schur polynomial at `1`, with `TauCeti.eval_one_diagramSchurPoly_eq_card_boundedSSYT` | unchanged citation |

- Changed passages: one line (the `*Needs:*` line of 0.1); it is word for word the line `main` has, so the pull request's change to this folder against `main` is as before (88 lines, 0 headings removed, 1 added, no Lean declaration changed).
- Cross-roadmap citations resolved at this head: 3 in the changed line (table above); also the headings of ReductiveGroups §§9A, 10B, ClassicalGroups §6.6a and Layer 3, ArakelovGeometryAndAbelianHeights §§1A.4, 1A.5, all present after the merge of `main`.
- Source locators: none added or changed; the seeded sample falls in the changed passage only at 0.1, whose locators are unchanged (its classical sources are under Not verifiable, as before).
- Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: every check of the worker's run passed. Elaboration of `Suggested.lean` (unchanged since `f0da4ff`): nine `sorry` warnings and nothing else; signatures not re-checked with `#check`, no declaration having changed.
- Overlaps: no open pull request conflicts in this folder's files; no id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap.
- Overlap check: read IntegralRepresentationsOfGeneralLinearGroups, TensorInductionAndFiniteGroupInputs, GluedTargetAndDivisionInequality (main); nothing shared. IntegralRepresentationsOfGeneralLinearGroups takes the polynomial model from this roadmap's Conventions and §0.1 by citation and states its own results for products of groups over every commutative ring; the diagonal leading terms and the flag-minor algebra are GroebnerGeometry Layer 5's, cited here.
- Pull request's text: the title and the description do not contradict this head; the change since `f0da4ff` is `main`'s own wording arriving by the merge and needs no sentence.

Source independence: changed passages only; 1 passage compared with 1 text (the changed `*Needs:*` line against GroebnerGeometry Layer 5, a roadmap and no source), none shared; largest share [FormalProof], about 50 of 87 locators, as in the previous review; arrangement not compared, the change adding, removing and reordering no layer.

Research link: Layers 0–3 supply the lattices, branching maps, exponents and slopes that the theta-chain roadmaps use toward Alpöge's 2026 proof of the Riemann hypothesis for Dirichlet L-functions; 1.1 is the integral branching that Hara, Miyazaki and Namikawa (2023) treat for Rankin–Selberg critical values. Rests on the README and on that preprint's §2.3.

## Not verifiable

- De Concini, Eisenbud and Procesi (1980) (label of 0.1, the one sampled section the change touches): paywalled at the publisher; not read.
- The other texts listed as not verifiable in the previous review (Carter–Lusztig 1974, Jantzen 1977 and 2003, Asherova–Smirnov–Tolstoy 1971, the published version of Hara–Miyazaki–Namikawa) stand as there; the change cites none of them.

## Source issues

- none

## For the human reviewers

- none
