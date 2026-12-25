# Review of SimultaneousArithmeticRealizationPartIV (pull request #8832 at 25cad9e)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair introduced no new problem. The three citations of SimultaneousFeasibilityOfPricesPartIV §2.4 now carry the section sign, so the section check reads them against the open pull request that adds that roadmap, where clause (c) still states what the route of the data processing inequality 1.1(d) applies; the description names that pull request as a dependency and its paragraph on suppliers is up to date. There are no small corrections and no format notes. The earlier finding on the suppliers that have no text stays deferred, and their place in the merge order is left to the human reviewers.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: the Needs line of 1.1 and both places of the Layer 1 Dependencies read "SimultaneousFeasibilityOfPricesPartIV §2.4"; the Conventions list six sign-less suppliers, without it; the description names #8871 as merging first.
- C01 — repaired: the description reads "Six further suppliers on the README's Needs lines have no pull request yet", names the four accepted designs and the two roadmaps that "stand in no merge order".

## Verified sound

Adversarial pass (the diff changes no statement; the row is for the statement whose citation it changes).

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(d) through SimultaneousFeasibilityOfPricesPartIV §2.4(c), read at that roadmap's open head 28c2280 | f = id; f = 0; hypotheses at (x, −y, f), A = roots(t, 0), G = A + tap(x, 0) | f = id: p = −H₀(s,x) + H₀(s,x) = 0, both sides H(G; x + y); f = 0: 0 ≤ H(G; x + y) − H₀(s,x); G@0 = A + x, so G@0 ≤ A + x ≤ G@0 | the cited clause gives (d); hypotheses covered | none |
| Conventions, list of sign-less suppliers | each of the six names against the Needs lines | 0 sign-less citations of SimultaneousFeasibilityOfPricesPartIV remain; 3 with the sign (line 86, twice in line 132); prose citations at lines 81, 90, 555 already had it | list agrees with the text | none |

The rows for the untouched statements stand as in the previous review, of `8d59c40`.

Supplier citations of the changed passages:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | open head 4300cfd | yes | Reads, tests and recoverability: the relation S ≤ T through reads a test determines, which (a) uses for tap(x, d) ≤ tap(z, d); unchanged line, head as in the previous review |
| 1.1 | SimultaneousFeasibilityOfPricesPartIII §4.13 | open head cd8f9a2 | yes | Clause (c), the triangle, for an exact A with A@0 = A, τ good for G = A + z, x and x′ live at A; (e) applies it at (−x, y, z), giving z + x and z − y; unchanged line, head as in the previous review |
| 1.1 | SimultaneousFeasibilityOfPricesPartIV §2.4 | open head 28c2280 | yes | Lights and data processing for trace prices; clause (c), for a group homomorphism φ, with A exact of depths 0, G good, G@0 ≤ A + x ≤ G@0, y live at A, a bid of A + x@(−1) + (φ∘x)@0 |

- Changed passages: 3 lines of the README (the Conventions paragraph on the numbering of suppliers, the Needs line of 1.1, the Dependencies paragraph of Layer 1); no section, target, source or Lean line added or removed; nothing changed outside the folder.
- Cross-roadmap citations resolved: 3 (the table above; the one the change touches and the two other signed citations of the Needs line of 1.1, read again at their heads). The supplier's head moved from 9e15a1b to 28c2280 since the previous review; its §2.4 keeps its id, title and clause (c), and its Downstream consumers still name this roadmap's bound as the instance of 2.4(c).
- Automatic checks: all passed at this head. My runs: the dependency check prints `depcheck: 129 roadmaps, 614 edges, 0 problem(s)`; the section check prints `sections: 0 finding(s)` and now reads SimultaneousFeasibilityOfPricesPartIV (#8871 at 28c2280) beside PressureLawsAndTaggedPackets (#7656), SimultaneousFeasibilityOfPricesPartIII (#8736), PressureLawsAndTaggedPacketsPartV (#8425) and PressureLawsAndTaggedPacketsPartIV (#8422). The merge order lists SimultaneousFeasibilityOfPricesPartIV (line 552) before this roadmap (line 607).
- Elaboration: `lake env lean` on `Suggested.lean` prints no message; the file is unchanged and declares nothing, so there is no `sorry` warning, no one-tactic probe and no `#check` comparison to make.
- Pull request's text: title and description read against this head; the paragraph on dependencies agrees with the README (six sign-less suppliers, #8871 first) and with the merge order; no sentence contradicted.
- Filed text: 1 section compared (§1 of the filed text, board issue 41550, which 1.1 carries; the change touches its Needs line only); departures: none.
- Overlap check: read SimultaneousFeasibilityOfPricesPartIII, SimultaneousFeasibilityOfPricesPartIV, PressureLawsAndTaggedPacketsPartIV (none on main or by results listed); shared: the trace triangle (owner SimultaneousFeasibilityOfPricesPartIII §4.13(c), cited), data processing for trace prices (owner SimultaneousFeasibilityOfPricesPartIV §2.4(c), cited), kits and Grading (owner PressureLawsAndTaggedPacketsPartIV §§2.2–2.3, cited); nothing else shared.

Source independence: changed passages only: 3 passages compared with 2 sources (OAI26lib, OAI26TSF), none shared (the change is a section sign and a list of roadmap names); largest share OAI26lib, 33 file locators against 21 numbered locators of OAI26TSF; contents not compared again, no layer added, removed or reordered.

Research link: 3.8(e) and 3.10(d) feed the realization theorem, OAI26TSF Theorem 9.27 (OpenAI, 2026, p. 260), a step of that manuscript's proof that Tate–Shafarevich groups of abelian varieties over number fields are finite; rests on the README's Summary and on OAI26TSF Section 9.1, both unrefereed.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: the headlines 3.8(e), 3.10(d) and 4.13(a) are `Receipt.Series.tensor`, `Supplier.ledger` and `Pile.cap` of openai/math at 25d68c0, and 4.13(g) unfolds `Theater.Rolling` with `Pile.cap`. Field: mathematics. The pull request's author (CBirkbeck) matches no source author (OpenAI).

## Not verifiable

- SimultaneousArithmeticRealization and ActivationOfProjectedProducts: no roadmap text on main, at an open head or on the board, so the clauses cited from them were not read (D01).
- SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousFeasibilityOfPrices and ActivationOfProjectedProductsPartII are accepted board designs with no pull request; their texts can change before their pull requests, and this round did not read them again.

## Source issues

- none

## For the human reviewers

- Order (D01): SimultaneousArithmeticRealization and ActivationOfProjectedProducts have no text in the repository or on the board and no line in the merge order; this roadmap stands at line 607, with 50 Needs citations into them.
- Four suppliers (SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII, SimultaneousFeasibilityOfPrices, ActivationOfProjectedProductsPartII) are accepted designs earlier in the merge order with no pull request; 72 Needs citations rest on them in the sign-less form that no check reads.
- Licence: both sources are in openai/math under Apache-2.0 (manifest); the filed text (section "Licence class of the sources", board issue 41550) notes an unfilled copyright placeholder and no copyright line in the Lean files.
