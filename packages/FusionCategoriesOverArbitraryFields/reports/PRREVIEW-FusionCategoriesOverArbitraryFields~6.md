# Review of FusionCategoriesOverArbitraryFields (pull request #7101 at f9d31ad)
**Verdict:** accepted

**Summary.** Accepted: both corrections of the previous review are made, the new source locators are right, and no blocking finding remains. There is one small correction (the "general C₂ converse" that §§3.2–3.3 now claim is never stated) and one format note, neither blocking. The CatLib permission question remains for a human to decide.

## C01 — The "general C₂ converse" is claimed as a target but never stated

§3.2 (`TauCetiRoadmap/FusionCategoriesOverArbitraryFields/README.md`, line 245), §3.3 (line 261) and the supplier contracts (line 339) say that a "general `C₂` converse" is owned here, without saying of what it is the converse. An implementer working in characteristic 3 cannot tell whether this is the classification of `D_Q^±` over the perfect field, which §3.3 already states, or the pointed classification over the algebraic closure, which ConcreteFusionCategories §0.1 supplies only in characteristic zero. The second is the missing input. [EG] recalls it without proof in §4.2.1, p. 14, just before Theorem 4.3; Example 3.11 and the proof of Theorem 4.3 use it.

One sentence in §3.2 would settle it: "Over an algebraically closed field `K` of characteristic different from two, every fusion category with simple classes `1, Z` and `Z² = 1` is equivalent to exactly one of `Vec_{C₂}` and `Vec_{C₂}^ω` ([EG] §4.2.1, p. 14)." The proof is short: for a normalized 3-cocycle the pentagon at `(g,g,g,g)` gives `ω(g,g,g)² = 1`, and normalized coboundaries take the value 1 at `(g,g,g)`, so the sign is a complete invariant.

## N01 — An instruction to an editor in §3.3

"Keep the converse … as the target here; use ConcreteFusionCategories §0.1 only for …" (lines 261–263) reads as an editing instruction and repeats lines 245–248. Stating the fact once, in §3.2 or in the supplier contracts, would be enough.

## Previous findings

- C01 — repaired: §3.2, lines 235–236, cites "[EG] §3.7, Example 3.11 (arXiv v2, p. 11), and the proof of Theorem 4.3 (p. 15)"; the Source lines of §§3.2 and 3.3 agree.
- C02 — repaired: lines 247–248, 252, 262–263, 266 and 338 limit ConcreteFusionCategories §0.1 to characteristic zero; the general case is assigned to §§3.2–3.3. Its statement is C01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §3.2 two signs over the closure | K̄ of characteristic 0, 3 and 2; generator g | Pentagon at (g,g,g,g): ω(g,g,g)²=1. Solutions: 2 (±1), 2 (±1), 1. Coboundary at (g,g,g): 1. | Two classes exactly when characteristic is not 2. | C01 asks for the statement. |
| §§3.2–3.3 classification, positive characteristic | k=𝔽₃ | Br(𝔽₃)=0, so Q=k; n=1, dim End(X)=1; signs give 2 categories. | Agrees with D_k^±. | none |
| §§3.2–3.3 classification, nontrivial Q in characteristic 3 | k = perfect closure of 𝔽₃((t)), Q=(−1,t) | Invariant 1/2 times 3^m is 1/2 mod 1, so Q stays division; X²=4·1, dim End(X)=4. | The positive-characteristic claim is not vacuous. | none |
| §3.3 classification over ℝ | Q=ℝ, Q=ℍ | Two signs each: 2 classes with n=1 and 2 with n=4. EG Example 3.11: X⊗X=4·1, End(X)=ℍ. | Agrees with the source. | none |
| §3.2 locator and hypothesis | EG Example 3.11, both associators | Forms: Br₂(K) for each sign; nontrivial associator needs characteristic not 2; for ℝ, 1+1 forms per sign. | Source supports the sentence. | Previous C01 repaired. |

Rows for untouched statements stand as in the previous review, of ae18db9. No theorem signature was added or changed.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | SemisimpleAlgebras §6.1 | yes, main | yes | Existence and uniqueness of the central division representative. |
| 3.2 | SemisimpleAlgebras §6.2 | yes, main | yes | Finite separable splitting fields. |
| 3.2 | PivotalSpherical §8.1 | yes, main | yes | Twisted graded category over any commutative ring; cohomologous cocycles give equivalent categories. |
| 3.2 | ConcreteFusionCategories §0.1 | yes, main | yes, in characteristic zero as now stated | Conventions fix an algebraically closed field of characteristic zero; §0.1 proves the converse classification. |
| 3.3 | SemisimpleAlgebras §6.1 | yes, main | yes | Uniqueness up to algebra equivalence. |
| 3.3 | ConcreteFusionCategories §0.1 | yes, main | yes, in characteristic zero as now stated | Same as in 3.2. |

- Source locators checked against the text: 4, all in EG, arXiv v2: Example 3.11 in §3.7 (p. 11), §4.2.1 (p. 14), Theorem 4.3 (statement pp. 14–15), its proof (p. 15). The seeded sample falls in the change only at 3.2 and 3.3.
- Library declarations opened: none new; the change names none.
- Cross-roadmap citations of the changed sections: 6 resolved, in the table above.
- Automatic checks at f9d31ad: all passed for the worker. Dependency check rerun with the candidate merge order: `depcheck: 70 roadmaps, 257 edges, 0 problem(s)`, no UPWARD or CYCLE line. No supplier gap reported.
- Section check rerun: `sections: 0 finding(s) against 81c55ecbdd6b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; BasedRingsAndFusionGradings read at the head of #6418, 831061e.
- Elaboration: Suggested.lean and a copy with `#check @name` for all 13 declarations elaborate; six `sorry` warnings only. The file is unchanged since ae18db9, and the elaborated types keep the binders reported as possibly lost.
- Title and description agree with the folder: three added files, six theorems, the corrected locator, the characteristic-zero limit. No file outside the folder changes.
- Filed text: none found.

Overlap check: read the scope or conventions and searched the text of BasedRingsAndFusionGradings, FusionArithmeticAndLifting, PivotalSpherical, TypeAFusionReconstruction, PresentationsOfMonoidalCategories and ConcreteFusionCategories for the C₂ pointed classification. Characteristic zero belongs to ConcreteFusionCategories §0.1, the graded carrier to PivotalSpherical §8.1; none states the converse in positive characteristic, so its ownership here has no competitor.

Source independence: changed passages only: 4 passages (§3.2 twice, §3.3, supplier contracts) compared with 1 source, EG, none shared. EG has the largest share of the locators, as in the previous review. Arrangement not compared again: no layer was added, removed or reordered.

Research link: the headline targets are Theorem 4.3 of Etingof–Gelaki (2012) on categorifications of the weak fusion rings `R_m`, summarised in Etingof–Gelaki–Nikshych–Ostrik (2015) §4.16; they belong to the theory of forms and descent of tensor categories. Rests on EG as read here and both texts as read for the previous review.

Scope: mainstream mathematics — Etingof–Gelaki, Int. Math. Res. Not. 2012, no. 13, 3040–3063 (publisher's DOI record) carries every headline; Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys Monogr. 205, 2015 (DOI record; authors' final version read) defines weak based rings. No cited author matches the pull request's author.

## Not verifiable

- CatLib at commit 828e6f1: not reopened in this review; the previous review could not open it, so the source comparison and redistribution permission remain unverified.
- EG journal pagination: the text read is arXiv v2, which the README names for its page numbers.
- The description's account of the hosted checks and of its own file comparisons was not checked.

## Source issues

- none

## For the human reviewers

- Licence: the README's [CatLib] reference names Ce Shen's file at 828e6f1, acknowledges overlapping carriers and the unit-support functional, and says redistribution permission is unverified. Its source and licence could not be independently inspected.
