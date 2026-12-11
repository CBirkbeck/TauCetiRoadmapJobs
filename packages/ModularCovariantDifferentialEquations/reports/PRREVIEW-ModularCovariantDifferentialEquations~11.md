# Review of ModularCovariantDifferentialEquations (pull request #5350 at 6988e2a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `6ae34b1`, all in the README. Both remarks of the previous review are repaired: the description now says what the pull request changes on `main`, and the two leftover phrasings in §3.6 and in the dependency paragraph are corrected; the repairs introduce no new problem and touch no statement. No finding, no small correction and no format note remains, so this folder is ready for a human's final approval; two points are left for the human reviewers.

## Previous findings

- C01 — repaired: the description opens "This pull request extends ModularCovariantDifferentialEquations on main with §3.6, …, one sentence in the opening summary and the `exists_weak_frame` declaration", and says no section is removed or renumbered and no supplier added.
- N01 — repaired: the dependency paragraph reads "§3.6 consumes §§1.3, 2.1 and 3.1 plus its owned high-weight existence construction"; the *Needs* line of §3.6 reads "implementation targets of this roadmap".

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Dependency sentence "§3.6 consumes §§1.3, 2.1 and 3.1" against the text of §3.6 | each cited section looked for in the construction | §2.1 and §3.1: the iterates and Wronskian W_F; §1.3: finite cusp principal parts before the Δ shift; all three headings exist | true; no edge added or dropped (the *Needs* line's §§1.1–1.2 are prerequisites of §1.3) |
| Weight arithmetic of §3.6 (cited by the changed *Needs* line) | d=2, w=0, k=12 | need 12m−12 ≥ 4 and 12m−14 ≥ 4, so m=2, K=24; differences 12=4·3+6·0 and 10=4·1+6·1; column weights 12−24+12=0 and 10−24+14=0 | true; 2 is the only even non-negative integer not of the form 4a+6b, and the bound ≥ 4 excludes it |
| Check of §3.6 (same paragraph as the changed line) | trivial character, w=0, F=E₄, m=1, (a,b)=(2,0) | K=12, K−k=8=4·2; weight 8−12+4=0; G₀=E₄³/Δ=j | true |
| Boundary sentence on PrincipalPartsOfVectorValuedModularForms §1.2a | that roadmap at its open head | §1.2a is "Three-puncture special realization with no apparent pole"; §1.2e consumes the unit-circle frame | resolves; §3.6 is not fed by it, so no cycle |

The rows for the untouched statements (`exists_weak_frame` at d=0 and d=1, the parity hypothesis, the index convention, the growth clause, the determinant identity) stand as in the previous review, of `6ae34b1`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.6 (*Needs*, changed wording) | no other roadmap; §§1.1–1.3, 2.1, 3.1 of this roadmap and Mathlib `E₄`, `E₆`, `discriminant_ne_zero` | yes | yes | only the phrase about implementation targets changed |
| Dependencies paragraph (not a *Needs* item) | PrincipalPartsOfVectorValuedModularForms §1.2a | yes, at its open head | named as what §3.6 does not feed; no supplier edge | unchanged boundary sentence |

- Changed passages read in full: 2 (the *Needs* line of §3.6, the dependency paragraph); the seeded sample falls in them at §3.6 only (it cites 1.3, 2.1 and 3.1, whose headings are unchanged).
- Source locators: none added or changed; the Knopp–Mason locators of §3.6 stand as checked in the previous review.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ModularCovariantDifferentialEquations/Suggested.lean`: seven `sorry` warnings, nothing else. The file is byte-identical to the one the previous review probed, so the one-tactic probe and the signature comparison stand. Automatic checks: all passed on this head.
- Dependency check: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Record: against the merge base, one heading added (§3.6), none removed or retitled, one declaration added, none removed; nothing changed outside the folder. The one other open pull request touching this folder (a metadata marking of core roadmaps) merges cleanly with this head.
- The pull request's text: title and description read against this head; no sentence contradicted and no change left unstated.
- Overlap check: read VectorValuedModularFunctions, PrincipalPartsOfVectorValuedModularForms, ModularFormsPartII, ModularRepresentationCertificates; the compatible-weight frame is owned here and consumed by PrincipalPartsOfVectorValuedModularForms §1.2e; the Riemann–Hilbert frame, index and obstruction theorems are owned there; nothing owned twice.
- Source independence: changed passages only; 2 passages compared with 1 source (KnoppMason2009), none shared (neither changed phrase restates the source); largest share Gannon2013, 11 of 15 lines naming a source; no layer added, removed or reordered, so the contents were not compared again.
- Research link: §3.6 rests on the existence theorem of Knopp–Mason (2009), Theorem 3.11, and feeds the principal-part surjectivity step of the vector-valued theory in Gannon (2013); Layers 2–3 are the modular Wronskian of Gannon's Lemma 2.2. Rests on the two texts as read and on the README.

## Not verifiable

- The published version of Knopp–Mason: the README cites the arXiv v1 preprint only; its numbering was not compared with a journal version.
- The description's statements about the hosted build and about who selected the scope and how the text was drafted: not checkable against the files.

## Source issues

- none

## For the human reviewers

- Sourcing: §3.6 cites only the preprint arXiv:0910.3976v1 for its existence input; the frame assembly (derivatives, E₄/E₆/Δ weight adjustment) is the roadmap's own argument with no published source (README §3.6 and References).
- Scope: §3.6 makes this roadmap the owner of the matrix-valued Poincaré series construction and its convergence proof (Knopp–Mason §§3.1–3.3), a substantial analytic target stated in one paragraph inside a roadmap about differential operators.
