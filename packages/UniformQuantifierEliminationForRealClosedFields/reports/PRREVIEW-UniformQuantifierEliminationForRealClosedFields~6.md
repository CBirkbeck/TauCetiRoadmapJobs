# Review of UniformQuantifierEliminationForRealClosedFields (pull request #4759 at b51f37a)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 15 lines changed since `4d94259`: the change is the repair of the one small correction of the previous review, in the words that review proposed, and it is right against Marker's article at p. 21; no statement and no line of `Suggested.lean` changed, and the file elaborates with its eleven `sorry` warnings only. There are no findings, no small corrections and no format notes. The questions left for a human are those of the previous reviews.

## Previous findings

- The previous report (of `4d94259`) had no finding. Its small correction C01 — repaired: 5.3 now reads "open access, over `ℝ`: Marker 2000, p. 21", and the References entry "projections over a real closed field, stated; closures over `ℝ`, by a definability argument that Theorem 3.5 makes valid over every real closed field". The repair introduced no new problem.

## Source issues

- none

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.3 closure (`IsSemialgebraic.closure_of_isRealClosed`; statement unchanged, its open-access locator reworded) | `{x : x² < 2}` over the real algebraic numbers; `σ` empty; Marker's ε-formula over a non-archimedean real closed `R` | closure `[−√2, √2]`, a sign condition `x² ≤ 2`; one-point space: closures of `∅` and the point are themselves; `Σ(xᵢ−yᵢ)² < ε` ⇒ `|xᵢ−yᵢ| < √ε` (root exists in `R`), box of radius `δ` ⇒ sum `< nδ²` | the ε-formula defines the order-topology closure over every real closed field, so the new wording of the References entry is true; Lean has `[OrderTopology R] [Finite σ]` as the README says | none |
| References, Marker 2000 p. 21 | the page (marker-2000 lines 237–262, running head 21) | projection sentence: "in the reals (or more generally in a real closed field)", no proof; closure paragraph: `A ⊆ ℝⁿ` | both halves of the new description agree with the page; Theorem 3.5 is on p. 24 (line 398) | none |

The rows for the untouched statements stand as in the previous review, of `4d94259`.

- Source locators checked against the text: 2 (Marker 2000, p. 21 for projections and for closures; Theorem 3.5, p. 24), in the SLMath library's copy of the chapter. The seeded sample falls in the changed passages only at 5.3; the other sampled sections are untouched.
- Library declarations opened at the pin: `TauCeti.IsSemialgebraic.preimage_eval` (TauCeti/Geometry/RealAlgebraic/Semialgebraic/Basic.lean), the one supplier of the *Needs* line of 5.3; it is there, over a general ordered commutative ring.
- Cross-roadmap citations: the changed passages (the Closure item of 5.3 and one References entry) cite no other roadmap, so there is no supplier-citation table; the README has no cross-roadmap citation that resolves nowhere.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings, no error and no other warning; no `set_option`; the file is byte-identical to the one the previous review read, so the comparison of elaborated types and the one-tactic probe stand.
- Dependency check output: `depcheck: 28 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line. Against the base, the pull request changes nothing outside the folder.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.
- The pull request's title and description were read against this head: the change touches nothing they describe (the description names Marker's article as the open-access account of the first-order forms of 4.2, 5.2, 5.3, 5.4, 6.1, 6.2, which still holds); pins, suppliers, counts and imports are as at `4d94259`.

Overlap check: read RealRootCountingAndIsolation, PolynomialRemainderSequencesAndResultants and RealAlgebraicGeometry on main as in the previous review, with MultivariateSignDetermination and PositivstellensatzAndHilbertSeventeenth; the change moves no ownership: Hermite's and the Bézout signature forms of the Tarski query are RealRootCountingAndIsolation's and PolynomialRemainderSequencesAndResultants', named here as not used; first-order quantifier elimination, completeness and model completeness are K3BlochGroups §5.8's, cited; nothing else shared.

Source independence: changed passages only: 2 passages compared with 1 source (marker-2000), none shared (the reworded lines are the reviewer's own description of the page, not the source's sentences); largest share Bochnak–Coste–Roy, whose text and table of contents could not be read; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: the headline targets are the Tarski–Seidenberg and transfer theorems of Bochnak–Coste–Roy 1998 and Basu–Pollack–Roy 2006, by the monic reduction of Cohen–Mahboubi 2012 (read); the README's consumers are semialgebraic cohomology over real closed fields (MotivesAndAlgebraicCycles §7.6a, after Benoist–Wittenberg). Rests on the README and that one text.

## Not verifiable

- All locators of Bochnak–Coste–Roy, Basu–Pollack–Roy and Marker's 2002 book, including Proposition 2.2.2 (p. 27) and Corollary 3.3.19 (p. 98) in the changed item of 5.3: paywalled, recorded as uncertified or not readable, as in the previous reviews.
- The description's sentences that every locator was checked against the printed page in local copies, and that Tau Ceti's main branch of 13 December has nothing further.

Automatic checks set aside as false positives: one name the README was said to present as its own undeclared declaration is Mathlib's evaluation lemma for `MvPolynomial.finSuccEquiv`, whose name ends in a prime; the README lists it under Mathlib and the Lean file pins it with `#check`, which elaborates.

## For the human reviewers

- **Scope.** Targets 4.2, 5.2, 6.1 and 6.2 are, as the README says (Scope and ownership), forms or corollaries of the first-order theorems K3BlochGroups §5.8 owns on main; this roadmap plans a second, algebraic proof of them.
- **Licence.** The README (Prior formalization) names the author's own repository lean-POLY at commit ee86ee8 as proving most of Layers 1–6; its licence was not read and the Lean statements were not compared with it.
- **Licence.** The link to Marker's MSRI article points at the SLMath library's copy of the book chapter (the institute that edits the series); the sources service classed the host as institutional.
- **Not tested.** Bochnak–Coste–Roy has the largest share of the citations; its text and table of contents could not be read, so wording and arrangement were not compared with it. The same holds for Basu–Pollack–Roy and Marker's 2002 book.
