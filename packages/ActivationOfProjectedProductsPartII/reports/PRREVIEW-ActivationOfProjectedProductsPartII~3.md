# Review of ActivationOfProjectedProductsPartII (pull request #8982 at 493e61a)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 8 lines changed since 29bf8e5 found no finding. The two repairs are right: 3.11 no longer waits for 3.10, which neither its statement nor its route uses, and SimultaneousArithmeticRealizationPartIII is listed as a present consumer with the sections its text cites. There is one small correction, to the description (it says Part I has no open pull request, while its own lists name one), and one format note carried over; neither blocks. Nothing is left for a human to decide beyond the final approval.

## C01 — The description says Part I is in no open pull request and in neither list, but both lists name its pull request

The description's Dependencies paragraph says of ActivationOfProjectedProducts: "it comes earlier in the merge order but is neither on main nor in an open pull request, so neither list below names it", and that its citations "have no text to resolve against until it reaches main". A maintainer reading this looks for a supplier with no text and finds a contradiction two paragraphs down: the list of suppliers that merge first opens with ActivationOfProjectedProducts and its pull request, and the merge-order chain places that pull request before this one. Part I is an open roadmap now; at its head the sections cited here exist under the ids used (1.1, 1.2, 2.4, 2.5, 3.6, 3.7, 3.8, 4.9, 4.11, 5.12), and I read the clauses the changed Dependencies paragraph of Layer 3 names (1.1(d), 1.1(i), 1.2(c), 1.2(iii), 5.12(a)) there.

A wording that would be right: "ActivationOfProjectedProducts (Part I of this family) is a prerequisite as well: it is an open pull request, named in both lists below. The README cites its sections clause by clause in the Dependencies paragraphs of all four layers and in its own subsection of the supplier contracts, not on the `*Needs:*` lines."

## N01 — In 3.13(c) "interior points p, q" and "p, q, r" do not say of which cones

Unchanged from the previous review (line 449): 3.13(b) writes "interior points p of cone(K) and q of cone(L)"; would the same wording be acceptable in the last two clauses of (c)?

## Deferred findings

- D01 — stands

## Previous findings

- The previous report had no finding (no R01); its small corrections and format note are accounted for here.
- C01 — partly repaired: the validation sentence now reads "outside this folder only the supplier additions to `TauCetiRoadmap/ConvexAnalysisAndDuality` change"; the sentence on Part I is now contradicted by the description's own lists (C01 above).
- C02 — not repaired: deferred (D01)
- C03 — repaired: "ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII, SimultaneousArithmeticRealizationPartIII and SimultaneousArithmeticRealizationPartIV use the sections named for them below"; Part III "uses 1.1–1.4, 2.6, 2.8, 2.9, 3.10–3.12 and 4.14–4.16".
- C04 — repaired: "*Needs:* §§2.6, 2.7 and 2.8; ConvexAnalysisAndDuality §1.6; Mathlib `Convex.closure_interior_eq_closure_of_nonempty_interior`", and the Dependencies paragraph of Layer 3 agrees.
- N01 — not repaired: written again as N01 above.

## Verified sound

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.11(a) trichotomy (cited by the changed `*Needs:*` line), through ConvexAnalysisAndDuality §1.6 as it stands (P convex with interior, closedness dropped) | K = [−1,1] with f∘dir(s) = s; f = e_∗; f = −e_∗; P = (−1,1], g = x | pieces [−1,0], [0,1], both with interior: split; constant 1: side(f) empty, K ⊆ side(−f), f ≠ 0: none; constant −1: all; (−1,0] ∪ [0,1] = P | exactly one alternative; no cone, hull or sandwich of 3.10 enters; §1.6 covers a sector | none |
| Layer 3 needs after the change | edges 3.10 → 3.12, 3.10 → 3.13, 3.11 → 3.12 → 3.13; 3.11 ↛ 3.10 | 3.12(a) uses the hull 3.10(b); 3.13(b) uses 3.10(c), (d); 3.11 route cites 2.6(b), (c), 2.7(c), rule move of 2.8 only | acyclic; every use listed | none |

The rows for the untouched statements stand as in the previous review, of 29bf8e5.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.11 | ConvexAnalysisAndDuality §1.6 | yes, this pull request | yes: P convex with nonempty interior in a finite-dimensional normed space, nonconstant affine g; pieces with interior cover P and have the stated interiors | id moves at the rebase (D01) |

- The changed Downstream consumers lines against SimultaneousArithmeticRealizationPartIII at its open head: its text cites §§1.1, 1.2, 1.3, 1.4, 2.6, 2.8, 2.9, 3.10, 3.11, 3.12, 4.14, 4.15, 4.16 of this roadmap and its supplier subsection lists the same thirteen with the subjects line 616 gives; it cites no 1.5, 1.18, 2.7 or 3.13.
- ActivationOfProjectedProducts read at its open head: the ten section ids cited exist; clauses 1.1(d), 1.1(i), 1.2(c), 1.2(iii), 5.12(a) read.
- ConvexAnalysisAndDuality: against main the pull request adds one block, the two sections at the end of Layer 1; since 29bf8e5 its §1.6 dropped the closedness of P, and the covering still holds (a point of P is a limit of points of the interior off the hyperplanes, finitely many pieces, each the trace on P of a closed set).
- Filed text: one section compared (filed §11, board issue 41536, whose needs read "§§6–8, 10 (the second addition)", the addition being ConvexAnalysisAndDuality §1.6); departures: none.
- Automatic checks: all passed at this head. Dependency check rerun: "depcheck: 163 roadmaps, 884 edges, 0 problem(s)". Section check rerun: "sections: 0 finding(s)", read against the six open heads it names. The supplier-gap check passed.
- Elaboration: `Suggested.lean` (unchanged since 29bf8e5) elaborates with the one `sorry` warning.
- Overlaps: LowRankRandomizedAndTensorApproximation §3.6, named as compared only, is defined by the open pull request of PressureLawsAndTaggedPacketsPartIV, which the description's merge order names. metadata: `topic = "math.NT"`, `core = true`, unchanged.

Overlap check: read ActivationOfProjectedProductsPartV, ActivationOfProjectedProducts and SimultaneousArithmeticRealizationPartIII; nothing shared (each hands the objects of this roadmap to it by section, and Part I's sections are cited here, not restated).

Source independence: changed passages only: 4 passages compared with 0 sources (the changed lines are a `*Needs:*` line, a Dependencies sentence and two consumer sentences, with no source text behind them), none shared; largest share OAI26lib as in the previous review; the arrangement was not compared again, no layer being added, removed or reordered.

Research link: 4.15(c) is the activation inequality that the OpenAI collection (2026) takes as data for zeros of elliptic L-functions, rank equal to order of vanishing and finiteness of Ш (OAI26TSF Assumption 8.62, Proposition 8.43, read; README Summary). Layers 1–3 are the angular calculus of its §§8.3.1–8.3.3.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: OAI26lib (openai/math, commit 25d68c0, read) carries capacity, the pivot, the sector sandwich, the projection and the inequality; 3.10(e) is their polyhedral form by Fourier–Motzkin elimination (Ziegler, Springer GTM 152, 1995, not read). Field: mathematics (number theory); no cited author matches CBirkbeck.

## Not verifiable

- Zie95 Lecture 1: settled as uncertified, not read (untouched by the change).
- ActivationOfProjectedProductsPartIV, named in the route of 4.15 and under Downstream consumers: not reread in this round; the changed lines do not cite it.

## Source issues

- none

## For the human reviewers

- none
