# Review of ModularDataClassificationCertificates (pull request #4815 at ff16016)

**Verdict:** needs changes

**Summary.** Needs changes: the new section 3.3 is the only change, and it does not yet state a theorem. For 3 ≤ r ≤ 12 its target is written over a list L_r that the section never fixes, rests on bounds and coverage statements that have no value, no source and no proof route, and the section itself says the finiteness it presupposes is unproved (R01); its last subsection plans a certificate format and a checker rather than mathematics (R02). There is one small correction and one format note, neither blocking. The scope questions of the earlier rounds stay with the human reviewers, with one more about 3.3.

## R01 (P1) — For 3 ≤ r ≤ 12 the target of 3.3 is not a determinate statement, and the section says itself that it may fail

An implementer cannot tell what is to be proved, and the roadmap would carry a target nobody knows to be true. The displayed target (lines 329–330) is `FullAdmissible a ↔ ∃b∈L_r, RawEquivalent a b`, where L_r is only "a finite family … of exact raw rank-r inputs" still to be specified (lines 326–327). I tried the three readings the text allows. With L_r the Appendix G list of 3.2, the only list the README names: 3.2 says the forward direction is not to be inferred "from numerical II.1/II.4 alone", and 3.3 says "T7 may require additional rank-r numerical members" (line 421), so the README does not assert it. With L_r left to be chosen among finite families: the target is exactly the statement that the FullAdmissible rank-r inputs form finitely many raw classes, and the closing paragraph (line 443) requires that this be proved "before asserting finite raw-list feasibility" and provides for the case that it fails ("infinitely many pairwise raw-inequivalent admissible images would be" an obstruction). With L_r empty the forward direction is false already at r = 1 (the datum S = T = (1) has the lifts s ↦ ζ₄^(−α), t ↦ ζ₁₂^α, and (−i·ζ₁₂)³ = −1 = (−i)²). So no reading gives a statement the README stands behind.

The inputs are in the same state. T1 asks for a finite set K_r of conductors and T4 for bounds B_(r,branch), with no value, no source and no route for either; the *Sources* line (lines 359–361) cites only the propositions that define the predicate, and the section says that none of them, nor Appendix G, proves the target (lines 337–339). The table's supplier column sends T1 and T2 to §2.1 ("complete prime-power/CRT and congruence models", line 390), but §2.1 states that "no classification of all irreducibles is used" and that the Nobs–Wolfart classification inputs "are outside this restricted target" (lines 143, 172–173): T2 for all r ≤ 12 and all covered levels is that classification, owned by no section. Every milestone has to rest on the library, an earlier unit or a cited one, and every item has to be unambiguous; "each is an independent OPEN provider" (line 351) is a list of things nobody states.

The ranks one and two are sound and can stay as targets: there L_1 and L_2 are the lists of 3.1, and the iff follows from 3.1 once every member is shown FullAdmissible and FullAdmissible is shown to imply the core, the integer Verlinde witnesses and the balancing identity (both already asked for in the first two table rows). For 3 ≤ r ≤ 12 the smallest change that makes the text true is one of two. Either state each provider as a theorem: name L_r (for instance the Appendix G list, with the statement that no further numerical member exists), give K_r and the fusion bounds as explicit sets with the argument or source that proves them, and say which section owns the complete list of irreducible representations of `SL₂(ℤ/n)` in dimension ≤ 12. Or say, in the ownership paragraph and in a sentence of 3.2, that the classification of FullAdmissible data without realization for 3 ≤ r ≤ 12 is outside this roadmap, and keep from 3.3 only the true remarks on why 3.2 does not give it (that `N|n|12N` bounds no conductor, that repeated t-eigenvalues leave continuous basis parameters, that parameter redundancy is not an infinite family).

## R02 (P2) — The subsection on certificates and the provider T5 plan a checker and its data format, not mathematics

A roadmap states mathematics; executable procedures, certificates and implementations are outside it, and this subsection (lines 425–443) contains no mathematical statement an implementer could prove. It prescribes the fields of a "candidate certificate" (line 428), a checker with the contract `checkCandidate(cert)=true → FullAdmissible(cert.input)` (line 438), "global certificates" for enumeration coverage, a rule on which proof technology may be used, and what a build does or does not establish (line 443). T5 and T6 in the table likewise ask for "complete bounded integer enumeration" and "kernel-checkable branch certificates" (lines 393–394) instead of the statements those computations would establish.

The mathematical content is already elsewhere: that a listed b is FullAdmissible is the membership target, and the exclusions are statements "no FullAdmissible input of rank r has conductor N and level tuple (n_α) outside …". State those (they belong with R01's first option) and drop the certificate fields, the checker interfaces and the sentences on proof technology and builds; how a finite verification is carried out in Lean is the implementer's choice.

## C01 — Neither the opening summary nor the Lean file's module docstring mentions the target of 3.3

The README's summary (lines 3–12) still ends with "Numerical admissibility alone does not give higher-rank exhaustiveness", and the module docstring of `Suggested.lean` lists what is not statable for §§1.2, 2 and 3 without the new parameterized target, so a reader of either does not learn that 3.3 exists or why it has no Lean statement. Whatever of 3.3 remains a target after R01 (at least the ranks one and two with the full predicate) needs one sentence in the summary and one in the docstring: it is not statable at the pins because FullAdmissible needs the norm, indicator, level and Galois carriers the docstring already names.

## N01 — Section 3.3 is written in the vocabulary of the work's history and of the tooling

"OPEN", "source-only/UNRUN", "kernel receipts", "a hosted build", "Original public-roadmap scope retained", "the existing roadmap retains its canonical scope", "this extension", "new providers" and "prohibited by TauCeti policy" describe a process, not mathematics, and will mean nothing to a reader a year from now; `checker_sound` is in code font though nothing declares it; "r1/r2", "r3–11" and "rank12" are shorthand for "ranks one and two" and so on. Say what each statement assumes and what it proves.

## Questions for the author

- Does the signed-permutation Galois clause of Proposition II.4 bound the conductor N in terms of r, as the Galois-group argument does in the rank-finiteness theorem for modular categories (Bruillard–Ng–Rowell–Wang, 2016)? If it does, T1 has a route and a source and should cite them; if not, the paragraph after the table should say where that argument fails for numerical data. I did not check this: the text of Ng–Rowell–Wen v2 could not be obtained during this review, and the 2016 paper is not among the README's sources.
- Is the Appendix G list for 3 ≤ r ≤ 11 claimed by its source to contain every solution of II.1 and II.4 found by the search, realized or not? If so, what in the source's search is not a proof for numerical data is the precise content of T1–T5 and could be said in one sentence each.

## Previous findings

- N01 (of the review of `8669313`, repaired there) — repaired: "The source uses `s_source=s⁻¹`; inverting a symmetric matrix preserves symmetry and leaves the diagonal t-matrix unchanged." Unchanged at this head; the previous report had no finding and no small correction.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.3 target, 3 ≤ r ≤ 12 | L_r = Appendix G list; L_r any finite family; L_r = ∅ | first: disowned by 3.2 and line 421; second: equals finiteness of raw classes, declared unproved at line 443; third: false at r = 1 | no reading is a statement the text asserts | R01 |
| 3.3 target, r = 1 | a with CoreConditions; lifts of S = T = (1), c = 0 | `a = rankOneDatum` by 3.1; ρ_α(s) = ζ₄^(−α), ρ_α(t) = ζ₁₂^α; α = 1: s² = −1, (st)³ = (−i·ζ₁₂)³ = −1; level 12/gcd(α,12), N = 1 divides it | iff holds with L_1 = {rank-one datum}, given the II.1/II.4 membership check | keep (R01) |
| 3.3 target, r = 2 | FullAdmissible ⇒ items 1–10 of II.1 ⇒ core, integer Verlinde (item 7 bullet), balancing (item 10) | forward direction is 3.1's eight-member theorem; d = −1 member: column 1 ratios S₀₁/d₁ = 1, S₁₁/d₁ = 1, real and ≥ 1 | iff holds with L_2 the eight members, given membership | keep (R01) |
| T2 supplier "§2.1: complete … congruence models" | §2.1 lines 141–143, 167–173 | §2.1: "no classification of all irreducibles is used"; Hauptsatz 2 inputs "outside this restricted target" | supplier column names a section that disclaims the object | R01 |
| "T1 … not a declared consequence of `N\|n\|12N`" | N arbitrary, n = N | `N\|n\|12N` holds for every N with n = N: no bound on N follows | true | none |
| "A central phase on U can leave both conjugated generator matrices unchanged" | U ↦ e^{iφ}U | (e^{iφ}U) M (e^{iφ}U)† = U M U† for M = ρ(s), ρ(t) | true | none |
| "Parameter redundancy is not an infinite numerical family" | rank-one model, U ∈ U(1) | image of the circle of U is the single raw datum | true | none |

The rows for the untouched statements stand as in the previous review, of `8669313`.

- Source locators checked against the text: none this round (see Not verifiable); 3.3's locators (Propositions II.1 items 1–10 and II.4 items 1–13, Definition II.5/(41), §III, §VI, Appendix G) repeat those of 1.2, 2.1 and 3.2, which the earlier reviews passed. The abstract of Ng–Rowell–Wen v2 was read on its arXiv page: modular data up to rank 12 including all from modular tensor categories, possible exceptions at rank 12 and levels 5, 7, 14, as 3.2 and 3.3 say.
- Library declarations opened at the pin: none; the diff touches no Lean statement and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: 3.3 cites no other roadmap (its Needs line names §§1.1–1.2, 2.1 and 2.2 of this README), so there is no table of supplier citations; BraidedFusionAndModularData, cited by the untouched sections, is still an open new-roadmap pull request and the description names it.
- Dependency check: `depcheck: 33 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line; no file changed outside the folder; the automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with five `sorry` warnings and nothing else.
- Pull request text: read against this head; the description's second and third paragraphs state the addition of 3.3 and that `Suggested.lean` keeps its targets; no sentence is contradicted by the head.
- Overlap check: read BraidedFusionAndModularData, ModularRepresentationCertificates (no roadmap on main is close); the categorical S-matrix, Verlinde formula, Gauss sums and `SL₂(ℤ)` projective relations are owned by BraidedFusionAndModularData and cited; ModularRepresentationCertificates owns generator-level witnesses and states that it duplicates no classification target; numerical admissibility, raw equivalence, the lifts and the lists are this roadmap's; nothing else shared.
- Source independence: changed passages only: 6 passages of 3.3 read (the target, the rank table, the provider table, the paragraph after it, the proof order, the certificate subsection) against 0 source texts, because the text of Ng–Rowell–Wen v2 could not be obtained this round; the passages are the roadmap's own planning prose and take over no table or list; largest share Ng–Rowell–Wen v2 as before; no layer added, removed or reordered, so the contents were not compared again.
- Research link: Layer 3 states the lists of Ng–Rowell–Wen (2023, modular data up to rank 12), 2.2 the reductions of Alekseyev–Bruns–Palcoux–Petrov (2023; J. Math. Phys. 2026); 2.1 uses Ng–Wang–Wilson (Proc. AMS 2023) for symmetric bases; rests on the README and the three texts. The new 3.3 is stated in no source the README names.

## Not verifiable

- The locators of 3.3 into Ng–Rowell–Wen v2 (Propositions II.1 and II.4, Definition II.5/(41), §III, §VI, Appendix G): the 828-page text could not be obtained through the sources service during this review (the request did not complete); only the abstract page was read.
- Whether finiteness of the FullAdmissible raw classes of a given rank is known: no source was found in the README, and the rank-finiteness literature was not read.
- Nobs–Wolfart (Hauptsatz 1 and 2, §6, Satz 8): not read, as before.
- The published (Proceedings of the AMS) numbering of Ng–Wang–Wilson against arXiv v1: the journal text was not read; the README ties its locators to v1.
- Table VII against §VI.B, Appendix G for ranks 3–12 and §§IV–V of Ng–Rowell–Wen v2, as in the earlier reviews.
- Neither Ng–Rowell–Wen v2 nor Ng–Wang–Wilson is in the roadmap's source manifest.

## Source issues

- none

## For the human reviewers

- Scope: 3.3 sets as a target the classification of all numerically admissible data of ranks 3–12 without realization; no source in the README states or proves it, and the section calls its inputs open (README 3.3).
- Scope: the headline lists come from a computer search (GAP); Ng–Rowell–Wen v2 is an arXiv preprint of 828 pages, most of it tables, and states completeness in its abstract and introduction, not as a numbered theorem.
- Scope: the lists L_r of 3.2 are defined by reference to Appendix G of that preprint; a formalisation would transcribe several hundred pages of its tables. The preprint's licence was not examined.
- Scope: at rank 12 the source's own completeness is conditional (levels 5, 7, 14, bounded search); the roadmap states the restricted theorem only (README 3.2).
- Scope: 2.1 owns irreducibility and invariance of the selected Weil models, which the source takes from Nobs–Wolfart (Hauptsatz 1, §6, Satz 8); that text, in the reference list, was read by neither the author nor this review.
- Not tested: the wording of 3.3 was not compared with the text of Ng–Rowell–Wen v2, the source with the largest share of the locators, which could not be obtained this round.
