# Review of SimultaneousFeasibilityOfPricesPartII (pull request #8496 at a19e056)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review, in which the roadmap folder has not changed since `2c424ca` and no finding was found. The only change is in the supplier addition, ConvexAnalysisAndDuality §1.5, whose two statements now carry names and are declared in that roadmap's `Suggested.lean`; both declarations elaborate and say what the README says. There are three small corrections (one carried over on the `*Needs:*` line of 3.9, two on the pull request's description) and one format note, none blocking; the questions left for a human are listed at the end, and the first of them has changed, since the base part of the family now has roadmap text in an open pull request.

## C01 — the `*Needs:*` line of 3.9 omits §0.5

Carried over, not repaired. In `TauCetiRoadmap/SimultaneousFeasibilityOfPricesPartII/README.md`, the `*Needs:*` line of 3.9 (line 665) lists Mathlib declarations only, and the Dependencies paragraph of Layer 3 (line 703) says "3.9 uses Mathlib alone". That is true of 3.9(c), but the window and clauses (a), (b) are stated with `M^24`, `T^7`, `T^60`, and their reduction to (c) uses `8M^24 ≤ T^3` and `4M^27·T^9 ≤ T^12`, which come from the scale of §0.5. An implementer scheduling 3.9(a), (b) from that line would not see the edge. Write "*Needs:* §0.5 (for the window and (a), (b)); Mathlib …", and in line 703 "3.9(c) uses Mathlib alone; the window and (a), (b) use §0.5".

## C02 — the description calls everything else named in the README a consumer, and does not say that Layer 0 is also stated by an open pull request

The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." With the sentence before it, the two PressureLaws roadmaps are now covered, but SimultaneousFeasibilityOfPrices is neither on main, nor in the merge order of the description, nor a consumer: the README says of each of the nineteen sections of Layer 0 that it "belongs in SimultaneousFeasibilityOfPrices, Layer k". That roadmap is now the open pull request #8975, whose Layers 1 to 5 carry the same sections under the ids 1.1–1.7, 1.21, 2.8–2.10, 3.11–3.12, 4.14–4.17 and 5.18–5.20. The description names #8975 only for the shared ConvexAnalysisAndDuality folder, so a reader does not learn that the two pull requests state the same vocabulary. Replace the sentence by, for instance: "Layer 0 carries the statements that belong in SimultaneousFeasibilityOfPrices (open as #8975, Layers 1–5), in full, so that roadmap is not a prerequisite; DiscreteTimeFinance is compared only; every other roadmap named is a consumer or an end goal."

## C03 — The description says that the pull request changes no path outside the roadmap's folder, and the head changes two

The Validation sentence of the description ends by saying that the diff outside the folder "has 0 path(s)". A reader takes from it that nothing but this roadmap changes, and so does not look at the supplier. The pull request changes two files outside the roadmap's folder, `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md` (50 lines added) and `TauCetiRoadmap/ConvexAnalysisAndDuality/Suggested.lean` (18 lines added), as the paragraph on the supplier addition in the same description says. Write "the diff outside this folder is the supplier addition to ConvexAnalysisAndDuality (2 files) and nothing else".

## N01 — the supplier has no consumer line for the new section

Carried over, not repaired. `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md` gains §1.5, but its "## Downstream consumers" does not name SimultaneousFeasibilityOfPricesPartII. One line there would do: SimultaneousFeasibilityOfPricesPartII §0.17(d) uses the first statement of 1.5.

## Previous findings

The previous report had no finding (no R-numbered remark); its three small corrections and one format note are accounted for here.

- C01 (0.21 names SimultaneousFeasibilityOfPrices, Layer 1, as the home of stitching) — not repaired, and no longer raised: the text is unchanged, but the open SimultaneousFeasibilityOfPrices now states stitching as §1.21 of its Layer 1, so the pointer holds.
- C02 (the `*Needs:*` line of 3.9 omits §0.5) — not repaired: "*Needs:* Mathlib `Finset.expect`, …" and "3.9 uses Mathlib alone" stand; C01 above.
- C03 (a sentence of the description false of the README) — partly repaired: the sentence before it now covers the open prerequisites; the base part is still called a consumer; C02 above.
- N01 (no consumer line in the supplier) — not repaired: "## Downstream consumers" of ConvexAnalysisAndDuality does not name this roadmap; N01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| ConvexAnalysisAndDuality `exists_simplex_dotProduct_nonneg` (§1.5, first statement) | s = {(−1, 0)}; s = {(−2, 1), (1, −2)} not convex; empty s; route with g_i < 0 | p = (0, 1) gives 0, and −p₁ ≤ 0 for all p; nonconvex forces p₂ ≥ 4p₂, p = 0; a = (u+1)/g_i < 0 gives f = u+1 > u | Lean hypotheses (Fintype, Nonempty, Convex, Disjoint from the open orthant) equal the README's; true | none |
| ConvexAnalysisAndDuality `exists_simplex_dotProduct_pos` (§1.5, strict statement) | segment (1, −1) to (−1, 2); lexicographic cone, not compact; route with f = 0 | positive iff 1/2 < p₁ < 2/3, (3/5, 2/5) gives 1/5 at both ends; cone needs a < 1 and a = 1; 0 = f x < u < 0 | Lean has IsCompact, Convex, Disjoint from the closed orthant, as the README; true | none |
| 0.17(d)(i), which cites §1.5 | ι = the trades of a book (finite, nonempty since T ≤ #b), s the excess vectors, convex by 0.17(b) | not Solved means no (p, h) has every excess negative: s avoids the open orthant; the weights w are the p of §1.5 | the first statement covers the use | none |

The rows of the previous review, of `2c424ca`, stand for every untouched statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.17 | ConvexAnalysisAndDuality §1.5 | added by this pull request, at this head | yes | the first statement, now named `exists_simplex_dotProduct_nonneg`; no consumer line in the supplier (N01) |

- Change since `2c424ca`: 0 lines in the folder; outside it, 6 lines of `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md` (two bullets of §1.5 gain a title and a name) and 18 lines of its `Suggested.lean` (two theorems at the end of the file). No old line of the supplier's Lean file changes; the supplier's whole change against main is §1.5 (50 lines) and the two declarations.
- Elaboration: `Suggested.lean` of this roadmap, two `sorry` warnings and no error; `Suggested.lean` of ConvexAnalysisAndDuality, `sorry` warnings only, the two new declarations at lines 756 and 765 among them.
- Library: `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed` give the two statements by the route of §1.5, which I followed step by step; a search of the pinned Tau Ceti for the conclusion's shape found no declaration stating either.
- Automatic checks at this head: all pass (the targeted build, the dependency check with 0 problems, the section check with 0 findings, the supplier-gap check with 0 gaps); the section check read PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV at their open heads.
- The description's claims about the other pull requests, read at their heads: #8975 has "1.5 Alternatives for convex sets" with the same two Lean declarations, identical line for line; #8982 has "1.5 Fourier–Motzkin elimination" and "1.6 Cuts of a convex body by hyperplanes". The summary block names the end goals and the chain as the README's Summary gives them.
- The layers named in Layer 0 ("belongs in SimultaneousFeasibilityOfPrices, Layer 1" to "Layer 5"), not verifiable in the previous review, now agree with the layers of that roadmap at its open head.
- Filed text: no section compared (the folder is unchanged); departures: none.

Overlap check: read SimultaneousFeasibilityOfPrices (open), SimultaneousFeasibilityOfPricesPartIV (open), ConvexAnalysisAndDuality (main and this head); the sections of Layer 0 are shared with SimultaneousFeasibilityOfPrices, which the README names as their owner (see the first bullet for the human reviewers); ConvexAnalysisAndDuality §1.5 is added under the same id by three open pull requests, and the second to merge renumbers its addition and its citations, as the description says for #8982.

Source independence: changed passages only — the two titled bullets of ConvexAnalysisAndDuality §1.5 and two docstrings, which cite no source and were compared with none; the arrangement was not compared again, no layer being added, removed or reordered.

Research link: the inventory theorem is one hypothesis on the way to TateShafarevichFiniteness, RankAndOrderOfVanishing and ZerosOfEllipticLFunctions; those end goals rest on OAI26TSF, a machine-written preprint that has not been refereed.

Scope: in scope by a maintainers' decision — decision 1, on roadmaps drawn from the openai/math releases, applies to this folder; the pull request's author is not an author of either source.

## Not verifiable

- That the bank of a ready expedition satisfies the twelve laws of 0.12, and that SimultaneousArithmeticRealizationPartV needs exactly 5.17(e): not read again in this round.
- The description's sentence on the rounds of review that preceded the port ("1 independent review round and 2 red-team rounds"): a statement about the process, not about the head.
- The description's account of what #8975 and #8982 will do when rebased: a statement about future changes of other pull requests.

## Source issues

- none

## For the human reviewers

- Layer 0 carries nineteen sections that the README says belong in SimultaneousFeasibilityOfPrices. That roadmap is now open as #8975 and states them as its Layers 1–5. Decide which pull request merges first and whether Layer 0 then becomes citations.
- The merge order lists SimultaneousFeasibilityOfPrices before this roadmap, while the description's shared-folder order puts #8975 after this pull request in ConvexAnalysisAndDuality.
- Both sources are machine-written and unrefereed; the filing gives the repository's licence as Apache-2.0. `spinBackground` and `smoothedMarginal` generalise OAI26lib's `Window.back` and `Window.marg`; confirm the licence covers that reuse.
- The arrangement of Layers 1–5 follows the folder order of OAI26lib. The statements are re-expressed, but whether that arrangement is acceptable is a judgement for a person.
- The only machine-checkable content is 3.9(c); the four headline results cannot be stated in Lean until the Layer 0 vocabulary exists, as the module docstring says.
