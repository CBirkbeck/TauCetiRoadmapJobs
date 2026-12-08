# Review of TensorFibreFunctorsAndReconstruction (pull request #4749 at 3c2bbad)

**Verdict:** accepted

**Summary.** Accepted: the previous report had no finding, and its one small correction and one format note are both repaired at this head. The supplier contract for QuasiHopfAlgebrasAndTwists now lists §§3.1 and 4.2 with what each supplies, and the added sentences agree with those sections as they stand at that roadmap's open head. One small correction remains (a pronoun whose referent the inserted sentences changed); it does not block. Two points are left to the human reviewers, as before.

## C01 — After the insertion, "construct these from functorial data" reads as if Layers 1–2 here built the explicit twisted double

In the contract "From QuasiHopfAlgebrasAndTwists" (lines 343–351), the sentence "Layers 1–2 here construct these from functorial data; the algebraic definitions are not repeated" used to follow the list of quasi-bialgebras, quasi-antipodes, finite rigid modules and twist equivalences. It now follows "These two sections are consumed in 2.3 only", so "these" points at §§3.1 and 4.2, that is at the directly constructed `D^ω(G)` and the quasi-R dictionary. Layers 1–2 here construct neither: 2.3 compares the reconstructed `End(F)` with a double built independently in the supplier, and that independence is the point of 2.3.

Either move the sentence back to directly after the first one ("Layers 0–2 supply …"), or name its object: "Layers 1–2 here construct quasi-bialgebra and quasi-antipode structures from functorial data; …".

## Previous findings

- C01 — repaired: "Section 3.1 supplies the correspondence between quasi-R-matrices and braidings of the module category … Section 4.2 supplies the directly constructed `D^ω(G)`, its dimension `|G|²` and the equivalence … consumed in 2.3 only." (The insertion displaced a pronoun: C01 above.)
- N01 — repaired: "[Majid] S. Majid, *Quantum double for quasi-Hopf algebras*, Letters in Mathematical Physics 45 (1998), 1–9; arXiv:q-alg/9701002v2, Proposition 3.3", with no blank line before it.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract sentence on QuasiHopfAlgebrasAndTwists §3.1 (cited by 2.3) | supplier §3.1 at its open head; `Φ=1` | supplier proves `τ∘R` is a braiding, recovers `R` from the regular module, "requires finite-dimensional `H`"; at `Φ=1` it is the ordinary R-matrix dictionary | sentence matches the supplier | none |
| Contract sentence on §4.2 (cited by 2.3) | supplier §4.2 at its open head; `G` trivial; `G=ℤ/2`; `G=S₃`, `ω=1` | supplier constructs `D^ω(G)` directly, proves `dim=|G|²` and `Rep_fd(D^ω(G)) ≃ Z(Vec_G^ω)`; dimensions 1, 4, 36 (S₃ simples 1,1,2,3,3,2,2,2: squares sum 36) | sentence matches the supplier | none |
| "These two sections are consumed in 2.3 only" | every mention of QuasiHopfAlgebrasAndTwists §3 or §4 in the README | only the *Needs:* line of 2.3 names §§3.1, 4.2; other layers cite Layers 0–2 | true | none |
| "Layers 1–2 here construct these from functorial data" | referent before and after the insertion | before: quasi-bialgebras, quasi-antipodes (2.1 reconstructs them from `F`); after: §§3.1, 4.2, which 2.3 consumes and does not construct | ambiguous | C01 |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `3a94625`.

- Source locators checked against the text: 0 new (the diff adds a journal reference only; Proposition 3.3 of Majid was read in the previous review). The arXiv record of q-alg/9701002 states acceptance by Lett. Math. Phys.
- Library declarations opened at the pin: none (the diff changes no library citation).
- Cross-roadmap citations resolved: 2 in the changed passage (QuasiHopfAlgebrasAndTwists §3.1 "The quasi-hexagon equations" and §4.2 "The twisted finite-group double", at its open head); TensorMoritaAndCentres §3.1 still present at its open head. QuasiHopfAlgebrasAndTwists §4.2 still names this roadmap's 2.3 as owner of the reconstructed-model comparison, "not used here".
- Dependency check output: `depcheck: 50 roadmaps, 194 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: no message; the file is a docstring and an empty namespace (unchanged), so no `#check` comparison and no one-tactic probe apply. Nothing changes outside the folder.
- Pull request text: the title and description agree with this head; the last paragraphs state this change (contract sentence, journal citation, README only). No correction.
- Overlap check: read QuasiHopfAlgebrasAndTwists, FiniteTensorAndExactModuleCategories, TensorMoritaAndCentres; the explicit `D^ω(G)` and its centre equivalence, owner QuasiHopfAlgebrasAndTwists §4.2; the comparison of it with the reconstructed `End(F)`, owner this roadmap 2.3 (stated so on both sides); the finite centre, owner TensorMoritaAndCentres §3.1.
- Source independence: changed passages only; 1 passage (the contract sentences) compared with 2 sources (Majid, EGNO), none shared; largest share EGNO as in the previous reviews; the diff adds, removes or reorders no layer, so the arrangement was not compared again.
- Research link: Layers 1–2 are the quasi-Hopf reconstruction and integrality theorem of Etingof–Ostrik (2004), as presented in Etingof–Gelaki–Nikshych–Ostrik (2015) §§5.12–5.13, 6.1; Layers 3–4 are the weak Hopf algebras of Böhm–Nill–Szlachányi (1999) and Szlachányi's (2001) reconstruction over a separable base. Rests on the README's sources and EGNO's bibliographical notes.

## Not verifiable

- The printed pages of [BNS] and [Sz]: only the arXiv versions were read (earlier review); theorem numbers are from those.
- The volume and page range of the new journal reference for [Majid] (45 (1998), 1–9): the arXiv record confirms the journal only; the published article was not opened.

Automatic checks set aside as false positives: none.

## Source issues

- **Error** in EGNO at Exercise 7.23.12 (hint), printed p. 188: the source says any separability idempotent of the base lifts the coproduct to a weak Hopf one; it should be a nondegenerate one, making the contraction from the dual of the base to the base an isomorphism; affects the proof; corrected in print at the authors' corrections list of November 8, 2026, entries for p. 188.

## For the human reviewers

- **Scope.** This is one of seven companion roadmaps by one author. It depends, one way only, on four open pull requests (#4742, #3786, #4748, #4743); the order in which the family merges is a decision across pull requests.
- **Licence.** The README overview (lines 24–27) carries an authorship paragraph naming an AI drafting assistant ("sol 6.1"); whether a README carries such a statement is a project decision. EGNO and its corrections list were read on the first author's page.
