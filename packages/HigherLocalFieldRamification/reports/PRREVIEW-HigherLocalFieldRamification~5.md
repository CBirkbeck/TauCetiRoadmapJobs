# Review of HigherLocalFieldRamification (pull request #9705 at afb6f2c)
**Verdict:** accepted

**Summary.** Accepted: the description now records the vector-index correction requested previously, and its account of this folder agrees with the head. There are no findings, small corrections or format notes in this incremental review of unchanged files. The previous source-access limitations and the request for specialist confirmation of the corrected co-Epp theorem remain for human review.

## Previous findings

- R01 — repaired: README 2.2, lines 407–415, retains the rational degree quotient, tower multiplicativity and the linear-disjointness qualification for the compositum formula; its Check remains at lines 425–429.
- R02 — repaired: README 0.2, lines 144–147, retains the `ℤ/p^M`-span and the `𝔽_9` counterexample to multiplication descending from `W_M(𝔽_q)`.
- R03 — repaired: README 0.2, lines 141–143, retains weighted homogeneity of weight `p^n`, ordinary degree at most `p^n`, and the valuation bound for `a ≤ 0`.
- N01 — repaired: README 2.1, 2.4 and References retain the explicit unverified-source qualifications.
- C01 — repaired: description point 9 now names the degree quotient with rational coordinates and limits the compositum formula to linear disjointness, including separable extensions.

## Verified sound

The first row uses the fields of README 1.3 and 2.2 with `p = 3`: `K₀ = 𝔽₃((u))((s))((t))`, `K = K₀(θ)`, `θ³ = t + su³`, and `M = K(s^{1/3})`.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Description point 9; README 2.2, degree quotient and tower law | `K₀ ⊂ K ⊂ M`, `p = 3` | Level degrees `(1,1,3)`, `(3,9,3)`, `(3,9,9)` give `(1,1,3)·(3,3,1/3) = (3,3,1)` | Rational coordinate and multiplicativity match the description | None |
| Description's Lean paragraph; README 2.3, elementary Herbrand function | `r = 1`, `p = 2`, `α = 1`; inputs `0,1,3` | Images `0,1,2`; inverse `y` below `1`, `1+2(y−1)` above, returns `0,1,3` | Both branches and inverse agree | None |

Rows for untouched statements stand as in the previous review, of `afb6f2c`.

- Change: 0 folder lines changed; title and description checked against the 738-line addition, all four Lean declarations, the supplier list and the two declared companion folders; no change outside those three folders.
- Sources: 0 new locators or source passages checked; no added section, target or source requires repeating the seeded sample.
- Signatures: all four elaborated types compared with the unchanged definitions and README; no lost binder. Fresh `lake env lean` elaboration passed with exactly two `sorry` warnings.
- Automatic checks: the worker’s checks all passed, including the targeted build and supplier-gap check. The generic gate rerun found only the order and companion-folder flags explained below; all its remaining checks passed. Fresh targeted build passed with only the two expected `sorry` warnings.
- Dependency check: `depcheck: 168 roadmaps, 1152 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s) against 539f589b7ccd (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Filed text: none found.

Overlap check: unchanged from the previous review, which read LocalAnabelianGeometryPartII (main and open), FieldOfNorms (open), HigherLocalClassFieldTheoryFesenko and HigherLocalClassFieldTheoryKato; Fesenko owns the higher topology, FieldOfNorms classical field-of-norms theory, and this roadmap higher-dimensional standardization and filtration. No new overlap is reported at this head.

Source independence: changed passages only; 0 roadmap passages changed, 0 source comparisons repeated. The previous comparison stands: largest share Abrashkin2007, 38 of 54 bracketed source citations. No layer was added, removed or reordered, so arrangement was not compared again; the published text remains unverified.

Research link: the co-Epp theorem, the `J(N)`-filtration and the P-topology are the inputs of Abrashkin's higher field-of-norms functor and analogue of the Grothendieck conjecture (Abrashkin 2007, §§4–9, read in the preprint; Abrashkin 2004, §2); the README's Summary names LocalAnabelianGeometryPartIII as the consumer.

Scope: mainstream mathematics — number theory. Abrashkin, J. Algebraic Geom. 16 (2007), DOI resolves to the AMS (text not readable); Abrashkin, J. Théor. Nombres Bordeaux 16 (2004), read on Numdam. Cited authors do not match the contributor. Lowest rung: higher local fields of HigherLocalClassFieldTheoryFoundations.

## Filed text

Filed text: none found.

## Not verifiable

- Carried from the previous review: the paywalled published Abrashkin 2007 text, including its second formula in §3.2 (a), p. 689, and printed page numbers; the previous comparison used arXiv:math/0503200v1.
- Carried from the previous review: Hyodo 1986, Ax 1970 and Abrashkin 2002, Prop. 10; no legal text was available in that review.
- Carried from the previous review: the complete induction of the corrected separable co-Epp theorem through cases (a0)–(c).

Suppliers must precede their consumers: the supplied candidate order includes HigherLocalFieldRamification at position 682, and the explicit order verification found zero problems. Changes outside the declared folders would exceed the review’s scope; the four flagged files belong to LocalAnabelianGeometryPartII and LocalAnabelianGeometryPartIII, both expressly included in this pull request’s own scope.

## Source issues

- none

## For the human reviewers

- The counterexample in README 1.3 contradicts Abrashkin's unrestricted separable-standardization assertion (Theorem 1, Prop. 3.1). Specialist confirmation of the corrected theorem and its induction remains appropriate.
- The published Abrashkin 2007 text, carrying 38 of 54 bracketed source citations, was unreadable; comparison used [arXiv:math/0503200v1](https://arxiv.org/abs/math/0503200v1), whose numbering differs.
- The description's point 2 says the route for group invariance (README 2.4) is the contributor's own; the first-residue-field statement is stated without proof in Abrashkin 2004 §2.2 and rests on the unread Abrashkin 2002.
