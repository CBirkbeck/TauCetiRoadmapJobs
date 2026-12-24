# Review of ArithmeticTensorProductFormulaPartX (pull request #8408 at 79e6dc6)
**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 18 lines changed since `a9fe7aa`: six *Needs:* lines and two Dependencies paragraphs now name PressureLawsAndTaggedPacketsPartII, and one sentence says which roadmap owns the Remark of 1.2; each new citation resolves at that roadmap's open head and states what is used, and no cycle arises. The description was read against this head: one sentence of its validation line no longer matches (one small correction). Two format notes are carried over unchanged; one licence fact stays with the human reviewers.

## C01 — The validation line says the diff outside the folder is empty, and the pull request changes CATZeroSpaces

The Validation paragraph of the description says that the diff has no path outside the roadmap folder ("… diff has 0 path(s)"), which reads as if nothing but the roadmap folder changes. Against the base the pull request also changes `TauCetiRoadmap/CATZeroSpaces/README.md` (144 lines added, none removed) and `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` (55 added, none removed), as the description's own paragraph on supplier additions says. Text that would be right: "outside this folder and the supplier additions to CATZeroSpaces described above, the diff has 0 paths".

The rest of the description matches the head: the additions are §5.3 at the end of Layer 5 and §§6.4–6.5 at the end of Layer 6, one definition (`wedgeOfRays`) and three theorems appended, one sentence in each of the two Dependencies paragraphs, three Mathlib entries and a ContinuumRandomTrees subsection, no old line changed; this roadmap cites them in 3.1, 3.2, 3.4 and 3.10; PressureLawsAndTaggedPacketsPartII §§1.1 and 1.13 are on the *Needs:* lines of 1.1, 1.2, 1.5, 2.1, 2.4 and 2.5; the consumers the summary names are those of Downstream consumers.

## N01 — The Check of 3.10 rests on a later section

"The cross pair is needed" (line 632) applies 3.10 to the tripod's tree distance, which is the pair distance of a modular price only by 4.1. It could be stated as an instance of CATZeroSpaces §5.3 for the tree distance, or keep its place and say that the price is the one 4.1 gives.

## N02 — The "Clause labels" convention speaks of roadmaps that are not yet written

"The roadmaps that use this one … cite it in a numbering of their own, §1–§13" (line 19): no roadmap on main or in an open pull request cites this one by section. Would "The consumers named below were planned against a numbering §1–§13; its sections are these: …" read better a year from now?

## Deferred findings

- D01 — stands
- D02 — resolved: this head adds to CATZeroSpaces a Dependencies sentence for 5.3, one for 6.4 and 6.5, three Mathlib entries and a ContinuumRandomTrees subsection.

## Previous findings

The previous report had no finding (no R01). Its small corrections and format notes:

- C01 — repaired: the description now names PressureLawsAndTaggedPacketsPartII as an open supplier that merges first, the two comparison-only roadmaps, and the CATZeroSpaces additions section by section.
- C02 — not repaired: deferred (D01)
- C03 — repaired: "*Needs:* PressureLawsAndTaggedPacketsPartII §1.13; …" on 1.1, 1.2, 1.5, 2.1, 2.5; "PressureLawsAndTaggedPacketsPartII §1.1" on 2.4; both Dependencies paragraphs agree.
- C04 — repaired: "PressureLawsAndTaggedPacketsPartII §1.13(b) explains the same equivalence beside its definition, with ε = 1/(2c); the Remark, with its status T1, is this roadmap's statement, and 1.7 rests on it."
- C05 — repaired: deferred (D02), now resolved at this head as stated above.
- N01 — not repaired: line 632 unchanged; carried as N01.
- N02 — not repaired: line 19 unchanged; carried as N02.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 Remark, with its new sentence on §1.13(b) | ε = 1/(2c) at n = c, 2c − 1, 2c; ε < 1/c; c′ = max(c, ⌈1/ε⌉) | n/(2c) = 1/2, (2c−1)/(2c) < 1, 1 against ⌊n/c⌋ = 1, 1, 2; εn ≤ ⌊n/c⌋ once n(1/c − ε) ≥ 1; ⌊n/c′⌋ ≤ εn | both arguments hold; the sentence describes §1.13(b) correctly | none |
| 1.1 definitions against §1.13(a) | height of 3/4, 5 | 4·3/4 = 3 ∈ ℤ, k = 2; 5 ≤ 8, k = 3; same clauses both sides | agree | none |
| 1.5(a), 2.1(b), 2.5 against §1.13(c)–(e) | finite S; table on {x, y} with two step lengths r ≠ r′ | one value d(x, y) against two: no modular prices, as both texts say | agree | none |
| 2.4 laws against §1.1(i), (ii) | 0·x; t·shift_r | 0·a(v) = a(0) = 0; (t(x₁ + r), t·y) on both sides | agree | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `a9fe7aa`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.13 | yes (open head b8bf580) | yes | clause (a): heights, pure kernels of height k, mixtures, closeness, approximation |
| 1.2 | PressureLawsAndTaggedPacketsPartII §1.13 | yes | yes | clause (b), with the comparison with ⪯₂ at ε = 1/(2c) |
| 1.5 | PressureLawsAndTaggedPacketsPartII §1.13 | yes | yes | clause (c), finite S, trivial absolute value |
| 2.1 | PressureLawsAndTaggedPacketsPartII §1.13 | yes | yes | clause (d), modular tables |
| 2.4 | PressureLawsAndTaggedPacketsPartII §1.1 | yes | yes | sites, core, shift, site_a, Step, Mix, laws (i), (ii) |
| 2.5 | PressureLawsAndTaggedPacketsPartII §1.13 | yes | yes | clause (e) |

- Cross-roadmap citations resolved: the 6 above at the open head of the pull request that adds PressureLawsAndTaggedPacketsPartII; its *Needs:* lines for §§1.1 and 1.13 name PressureLawsAndTaggedPackets, ArithmeticTensorPrices and ArithmeticTensorProductFormulaPartII only, so no cycle; it is earlier in the merge order. CATZeroSpaces §§5.3, 6.4, 6.5 reread at this head; §6.5 now names `WithLp ((2 : ℝ≥0) : ℝ≥0∞) (I →₀ Y)` and the instance `Fact (1 ≤ (2 : ℝ≥0))`, which agrees with `GroveSpace` and the scoped instance in this roadmap's `Suggested.lean`.
- Automatic checks: all passed. Dependency check rerun: `depcheck: 121 roadmaps, 551 edges, 0 problem(s)`. Section check rerun: `sections: 0 finding(s) against c99ab60ec787 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `Suggested.lean` (unchanged since `a9fe7aa`) gives 8 warnings, all "declaration uses `sorry`", and no error.
- Outside the two folders the pull request changes nothing; `metadata.toml` has `core = true`.
- Description: every sentence of the prose and of the summary block read against this head; one mismatch (C01).
- Filed text: changed passages compared (the *Needs:* lines of the sections carrying §§1, 3, 4, 5 of the filed text, board issue 40876, and one sentence of the Remark); departures: none.

Overlap check: read PressureLawsAndTaggedPacketsPartII (§§1.1, 1.13, Downstream consumers, Scope) and ArithmeticTensorProductFormulaPartV (its CATZeroSpaces §5.3); the definitions of ⪯, respecting prices, modular tables, sites, Step and Mix are owned by PressureLawsAndTaggedPacketsPartII and recalled here, their theory and the Remark of 1.2 are owned here; the id CATZeroSpaces §5.3 is shared with ArithmeticTensorProductFormulaPartV (D01). The other owners stand as in the previous review.

Source independence: changed passages only: the one added sentence cites no source and was compared with PressureLawsAndTaggedPacketsPartII §1.13(b), none shared; largest share OAI26lib, 30 of 31 locator lines; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: 4.2 is the scene hypothesis of the product formula in OpenAI's 2026 formal assemblies for zeros of elliptic L-functions, rank against order of vanishing, and finiteness of Tate–Shafarevich groups; OAI26RHE Theorem 3.43 (§3.3) states the manuscript's form on products of stars. Rests on the README's Summary and on OAI26RHE and OAI26lib, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): modular comparison, modular prices and the star-scene theorem (1.6, 4.1, 4.2) are carried by openai/math lean/OAI/NumberTheory (RankCircuits/Modular, EllipticRank/Star), meeting published mathematics, personal mathematics and fit; field: mathematics (number theory, metric geometry); author CBirkbeck matches no source author (OpenAI).

## Not verifiable

- Nothing new: the items of the previous review (the library's proofs behind the T2 routes, read at their statements) stand; no source locator changed.

## Source issues

- none

## For the human reviewers

- Licence: in `Suggested.lean`, `HasEuclideanCharts`, `IsRichSpace`, `HasHeight`, `IsCloseToMultiple` and `ModularLE` follow nearly clause for clause `Flats`, `Rich` (EllipticRank/Star/Growth/Fire.lean) and `Small`, `Error`, `Comparison` (RankCircuits/Modular/Comparison.lean) of openai/math, Apache-2.0; the names differ.
