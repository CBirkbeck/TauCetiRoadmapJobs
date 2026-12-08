# Review of TensorFibreFunctorsAndReconstruction (pull request #4749 at 6bc4629)

**Verdict:** accepted

**Summary.** Accepted: the previous report had no finding, and its one small correction is repaired at this head. The supplier contract for QuasiHopfAlgebrasAndTwists now names what Layers 1–2 construct from functorial data (quasi-bialgebra and quasi-antipode structures), so the sentence no longer reads as if this roadmap built the explicit twisted double; the new wording agrees with 2.1. There are no small corrections and no format notes. Two points are left to the human reviewers, as before.

## Previous findings

- C01 — repaired: "Layers 1–2 here construct quasi-bialgebra and quasi-antipode structures from functorial data; the algebraic definitions are not repeated." The repair introduces no new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract sentence "Layers 1–2 here construct quasi-bialgebra and quasi-antipode structures from functorial data" (cites 2.1) | 2.1 at this head; `G` trivial; forgetful functor on `Vec_G^ω`, `G=ℤ/2` | 2.1 builds coproduct, counit, `Φ` and `(S,α,β)` on `End(F)`; trivial `G`: `End(F)=k`, `Φ=1`; `Vec_{ℤ/2}^ω`: `End(F)=k^G`, dim 2, `Φ=ω` | sentence matches 2.1 | none |
| Same sentence against "These two sections are consumed in 2.3 only" | referent of the constructed objects | named objects are structures on `End(F)` (dim 2 for `Vec_{ℤ/2}^ω`), not the supplier's `D^ω(G)` (dim `|G|²`=4), which 2.3 only compares with | no ambiguity left | none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `3c2bbad`.

- Source locators checked against the text: 0 new (the diff changes one sentence of a supplier contract and adds no locator).
- Library declarations opened at the pin: none (the diff changes no library citation).
- Cross-roadmap citations resolved: QuasiHopfAlgebrasAndTwists at its open head still has Layers 0–2 (quasi-bialgebras, quasi-antipodes, twists), §3.1 "The quasi-hexagon equations" and §4.2 "The twisted finite-group double", as the contract cites them.
- Dependency check output: `depcheck: 51 roadmaps, 206 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: no message; the file is a docstring and an empty namespace (unchanged), so no `#check` comparison and no one-tactic probe apply. Nothing changes outside the folder.
- Pull request text: the title and description agree with this head; the last follow-up paragraph states this change (the contract sentence, README only). No correction.
- Overlap check: read QuasiHopfAlgebrasAndTwists, FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres; the explicit `D^ω(G)` and its centre equivalence, owner QuasiHopfAlgebrasAndTwists §4.2; the comparison of it with the reconstructed `End(F)`, owner this roadmap 2.3; the finite centre, owner TensorMoritaAndCentres §3.1.
- Source independence: changed passages only; 1 passage (the contract sentence) compared with 1 source (EGNO §§5.12–5.13), none shared; largest share EGNO as in the previous reviews; the diff adds, removes or reorders no layer, so the arrangement was not compared again.
- Research link: Layers 1–2 are the quasi-Hopf reconstruction and integrality theorem of Etingof–Ostrik (2004), as presented in Etingof–Gelaki–Nikshych–Ostrik (2015) §§5.12–5.13, 6.1; Layers 3–4 are the weak Hopf algebras of Böhm–Nill–Szlachányi (1999) and Szlachányi's (2001) reconstruction over a separable base. Rests on the README's sources and EGNO's bibliographical notes.

## Not verifiable

- The printed pages of [BNS] and [Sz]: only the arXiv versions were read (earlier review); theorem numbers are from those.
- The volume and page range of the journal reference for [Majid] (45 (1998), 1–9): the arXiv record confirms the journal only; the published article was not opened.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in EGNO at Exercise 7.23.12 (hint), printed p. 188: the source says any separability idempotent of the base lifts the coproduct to a weak Hopf one; it should be a nondegenerate one, making the contraction from the dual of the base to the base an isomorphism; affects the proof; corrected in print at the authors' corrections list of November 8, 2026, entries for p. 188.

## For the human reviewers

- **Scope.** This is one of seven companion roadmaps by one author. It depends, one way only, on four open pull requests (#4742, #3786, #4748, #4743); the order in which the family merges is a decision across pull requests.
- **Licence.** The README overview (lines 24–27) carries an authorship paragraph naming an AI drafting assistant ("sol 6.1"); whether a README carries such a statement is a project decision. EGNO and its corrections list were read on the first author's page.
