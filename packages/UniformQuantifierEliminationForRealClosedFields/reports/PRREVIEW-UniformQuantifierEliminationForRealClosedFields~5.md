# Review of UniformQuantifierEliminationForRealClosedFields (pull request #4759 at 4d94259)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 143 lines changed since `9993a66`: the change replaces two Mathlib names by their current ones, cites three Tau Ceti declarations the new pin has (the evaluation through `MvPolynomial.optionEquivLeft`, the semialgebraic subsets of the line, the semialgebraic o-minimal structure), names two neighbouring roadmaps in the scope and adds two open-access secondary sources; no statement changed, every new citation was opened and holds, and `Suggested.lean` elaborates with its eleven `sorry` warnings only. There are no findings, one small correction (the open-access locator for closures is a statement about `ℝ`) and no format notes. The questions left for a human are those of the previous reviews.

## C01 — The open-access locator for closures (Marker 2000, p. 21) is a statement over the reals, not over a real closed field

A reader sent to that page for 5.3 finds less than the reference list announces. In the References, the entry for Marker's MSRI article describes p. 21 as "projections and closures of semialgebraic sets over a real closed field, through definability; 5.2, 5.3", and the Closure item of 5.3 cites "open access: Marker 2000, p. 21" for the closure over every ordered real closed field. On that page (marker-2000 lines 249–262, running head 21) the projection sentence does name real closed fields, without proof, but the closure paragraph takes a semialgebraic subset of `ℝⁿ` and writes the ε-formula for the real field only.

The definability argument is the same over any real closed field once Theorem 3.5 (p. 24) is available, so the smallest change is to say so: in the References entry, "p. 21 (projections over a real closed field, stated; closures over `ℝ`, by a definability argument that Theorem 3.5 makes valid over every real closed field; 5.2, 5.3)", and in 5.3 "open access, over `ℝ`: Marker 2000, p. 21".

## Previous findings

- The previous report (of `9993a66`) had no finding, no small correction and no format note; its one earlier point (C01 of the review before it, the citation sentence of 1.2) stays repaired: the sentence is untouched by this change.

## Source issues

- none

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.2 substitution (`IsUniformlySemialgebraic.comp_aeval`; statement unchanged, witness now `aeval q (p i)`, lemma `MvPolynomial.comp_aeval_apply`) | `p = X² − 2`, `q = X + 1`, `y = 3` | `aeval y (aeval q p) = 4² − 2 = 14`; `aeval (i ↦ aeval y (q i)) p = 14`; lemma with `φ = aeval y` gives exactly this | holds; elaborates | none |
| 4.2 route identity, now Tau Ceti's `MvPolynomial.optionEquivLeft_elim_aeval` over `ℤ`, point in `R` | `f = X_none · X_a + 3`, `x a = 2`, `t = 5`; `σ` empty, `f = X_none²` | left `5·2 + 3 = 13`; right: `C(X_a) T + 3 ↦ 2T + 3`, at `5` gives `13`; empty `σ`: `t²` on both sides | the declaration states the identity the route uses (`R := ℤ`, `A := R`) | none |
| 3.1 `tarskiQuery_map_eq_integralNormalization` (proof only: the library lemma lost its nonvanishing hypothesis) | `p = 0` in the library lemma | `integralNormalization 0 = 0`, `tarskiQuery 0 r = 0 = tarskiQuery 0 q` | library lemma true without the hypothesis; the roadmap's statement unchanged | none |
| 5.4 and Scope: one-variable condition and the o-minimal structure | `{x : x² < 2}` over `ℚ` and over the real algebraic numbers | over `ℚ` not a finite union of points and intervals with endpoints in `ℚ ∪ {±∞}`; over a real closed field the interval `(−√2, √2)` | `isSemialgebraic_fin_one_iff` needs and has `[IsRealClosed R]`; `OMinimalStructure.semialgebraic` has `[HasSemialgebraicProjections R]`, as the README says | none |
| Scope: `TaQ(g, f)` as signature of Hermite's and of the Bézout matrix | `f = (x − 1)(x + 2)(x² + 1)`, `g = x` | `TaQ = sign(1) + sign(−2) = 0`; RealRootCountingAndIsolation §4.3 Check: signature `0`; PolynomialRemainderSequencesAndResultants §6.2 Check: signature `0` | the scope sentence describes both sections correctly, argument order included | none |
| 5.3 closure, open-access locator | Marker 2000 p. 21 | closure paragraph is for `A ⊆ ℝⁿ`; projection sentence names real closed fields | locator narrower than described | C01 |

The rows for the untouched statements stand as in the previous review, of `9993a66`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | RealRootCountingAndIsolation §4.3 | yes, on main ("4.3 Inertia and signature over a real closed field") | yes: signature of `Her(f, g)` is `TaQ(g, f)` over a real closed field | named as not used |
| Scope and ownership | PolynomialRemainderSequencesAndResultants §6.2 | yes, on main ("6.2 Signature and the Cauchy index") | yes: prose corollary, signature of the Bézout matrix of `f` and `f′ q % f` is the Tarski query | named as not used |
| Scope and ownership | ShimuraVarieties §3.4b | yes, on main ("3.4b O-minimal structures and definable maps") | yes: `OMinimalStructure` and the semialgebraic structure on `ℝ` | ownership statement, not a supplier |
| 5.2 (line rewrapped) | K3BlochGroups §5.8 | yes, on main ("5.8 A real detector for the universal torsion class") | yes: quantifier elimination, completeness and model completeness for real closed ordered fields | unchanged in content |

- Source locators checked against the text: 8. Marker 2000 (the MSRI article, printed pp. 15–35): p. 21 (lines 237–262), Theorem 3.5 on p. 24 (line 398), Corollary 3.6 and Corollary 3.7 on p. 25 (lines 429, 437), §4 beginning on p. 25 with the elementary-inclusion sentence (lines 441–458) and continuing on p. 26. Basu 2014 (arXiv:1409.1534v1): §2.1 and Theorem 2.1 on p. 5 (lines 215–226), over the survey's fixed real closed field. The journal link for Cohen–Mahboubi resolves to that article (LMCS volume 8, issue 1, 2012); the cached text is arXiv:1201.3731v2 with the journal's pagination.
- Library declarations opened at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`): `MvPolynomial.comp_aeval_apply` (Mathlib/Algebra/MvPolynomial/Eval.lean; the `bind₁` forms are deprecated in its favour), `MvPolynomial.optionEquivLeft_elim_aeval` (TauCeti/Algebra/MvPolynomial/Equiv.lean), `TauCeti.isSemialgebraic_fin_one_iff` and `TauCeti.OMinimalStructure.semialgebraic` (TauCeti/Geometry/RealAlgebraic/Semialgebraic/OMinimal.lean), `TauCeti.IsSemialgebraicOn` (TauCeti/Geometry/RealAlgebraic/Semialgebraic/Function.lean), `Polynomial.tarskiQuery_integralNormalization` (TauCeti/Geometry/RealAlgebraic/SignDetermination/Defs.lean). Each is where the README says and states what it is cited for.
- Cross-roadmap citations resolved: 4 (table above); none is reported as found nowhere. Six of this roadmap's own names reported as occurring nowhere in the pinned libraries are declared in `Suggested.lean`.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings, no error and no other warning; no `set_option`; `import Mathlib` followed by eleven Tau Ceti modules. No statement changed (two proofs and two docstrings did), so the comparison of elaborated types and the one-tactic probe stand as in the previous reviews; the removed `#check` pinned a Mathlib lemma the route no longer uses.
- Dependency check output: `depcheck: 29 roadmaps, 122 edges, 0 problem(s)`; no UPWARD or CYCLE line. Against the base, the pull request changes nothing outside the folder.
- Overlaps: no other open pull request changes this roadmap; no cited id is dropped or defined only by an open revision.
- The pull request's title and description were read against this head: the pins, the supplier list (`MvPolynomial.comp_aeval_apply`, `OMinimal.lean`, `Function.lean`, `MvPolynomial.optionEquivLeft_elim_aeval`), the two open-access accounts with the sections they support, the two roadmaps named in the scope, the counts (42 Lean-named statements, 11 admitted, 20 proved, 10 derived, 3 definitions) and the eleven Tau Ceti imports agree with it.

Overlap check: read RealRootCountingAndIsolation (§4.3, scope), PolynomialRemainderSequencesAndResultants (§6.2) and RealAlgebraicGeometry on main, with MultivariateSignDetermination and PositivstellensatzAndHilbertSeventeenth as in the previous reviews; Hermite's and the Bézout signature forms of the Tarski query are RealRootCountingAndIsolation's and PolynomialRemainderSequencesAndResultants', named here as not used; o-minimal structures are ShimuraVarieties §3.4b's and the semialgebraic one is Tau Ceti's, cited; first-order quantifier elimination, completeness and model completeness are K3BlochGroups §5.8's, cited; nothing else shared.

Source independence: changed passages only: 8 passages compared with 2 sources (marker-2000, basu-2014), none shared (the longest common runs are standard names of theorems); largest share Bochnak–Coste–Roy, whose text and table of contents could not be read; the change adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: the headline targets are the Tarski–Seidenberg and transfer theorems of Bochnak–Coste–Roy 1998 and Basu–Pollack–Roy 2006, by the monic reduction of Cohen–Mahboubi 2012 (read); the README's consumers are semialgebraic cohomology over real closed fields (MotivesAndAlgebraicCycles §7.6a, after Benoist–Wittenberg). Rests on the README and that one text.

## Not verifiable

- All locators of Bochnak–Coste–Roy, Basu–Pollack–Roy and Marker's 2002 book, including those in the changed items of 4.1, 4.2, 5.2, 5.3, 6.1 and 6.2: paywalled, recorded as uncertified or not readable, as in the previous reviews.
- The description's sentences that every locator was checked against the printed page in local copies, and that Tau Ceti's main branch of 13 December has nothing further.

Automatic checks set aside as false positives: one name the README was said to present as its own undeclared declaration is Mathlib's evaluation lemma for `MvPolynomial.finSuccEquiv`, whose name ends in a prime; the README lists it under Mathlib and the Lean file pins it with `#check`, which elaborates.

## For the human reviewers

- **Scope.** Targets 4.2, 5.2, 6.1 and 6.2 are, as the README says (Scope and ownership), forms or corollaries of the first-order theorems K3BlochGroups §5.8 owns on main; this roadmap plans a second, algebraic proof of them.
- **Licence.** The README (Prior formalization) names the author's own repository lean-POLY at commit ee86ee8 as proving most of Layers 1–6; its licence was not read and the Lean statements were not compared with it.
- **Licence.** The new link to Marker's MSRI article points at the SLMath library's copy of the book chapter (the institute that edits the series); the sources service classed the host as institutional.
- **Not tested.** Bochnak–Coste–Roy has the largest share of the citations; its text and table of contents could not be read, so wording and arrangement were not compared with it. The same holds for Basu–Pollack–Roy and Marker's 2002 book.
