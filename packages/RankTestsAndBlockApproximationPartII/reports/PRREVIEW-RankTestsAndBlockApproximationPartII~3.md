# Review of RankTestsAndBlockApproximationPartII (pull request #8265 at 685ce5e)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the one sentence changed since 7d47d0b, and of the pull request's title and description, found no finding. The changed sentence of the Conventions is now true of the formal library, and the description now names the Lean declaration added to ZeroDimensionalIdeals. There is one small correction (a sentence of the description's Validation paragraph that the supplier additions make false) and one format note carried from the previous review, neither blocking. The licence question of the previous review stays with the human reviewers.

## C01 — The description's Validation paragraph says the diff has no path outside the roadmap folder, but the pull request changes three files in two other folders

The Validation paragraph of the description ends by saying that the diff outside the roadmap's folder has 0 paths. Against the base the pull request also changes `TauCetiRoadmap/DeformationAndDerivedPatchingAlgebra/README.md` (21 lines, the new §7.11), `TauCetiRoadmap/ZeroDimensionalIdeals/README.md` (60 lines, the new §2.5) and `TauCetiRoadmap/ZeroDimensionalIdeals/Suggested.lean` (18 lines, `monomialIdeal_mem_iff_and_annihilator`). The description's own "Supplier additions" paragraph, two paragraphs above, lists them correctly, so the two paragraphs contradict each other.

The text that would be right for that clause: "outside the roadmap's folder the diff changes only the supplier additions named above (three files)".

## N01 — From 5.1 on, `b` is the setup's block size and `ab` a product, while 3.4, 5.2(d) and 5.4 use `a, b` as the indices of a letter

Carried from the previous review, unchanged at this head: in 5.1 (line 504) "for j < m and a < b put … credit(a) = 5dP − 2dab − c" uses the setup's b; 3.4 (line 352) and 5.4 (line 591) bind b as an index in "Σ_(a<h, b<L)", and 5.2(d) avoids the clash with b′. A sentence in 5.1 saying which b is meant, or b′ for the index throughout, would spare the double reading. Wording only.

## Previous findings

- none: the previous report (of 7d47d0b) had no finding. Its small correction C01 (description silent on the Lean declaration added to ZeroDimensionalIdeals) is repaired: the description now reads "with the signature of ZeroDimensionalIdeals §2.5, `monomialIdeal_mem_iff_and_annihilator`, added at the end of its `Suggested.lean`". Its C02 is repaired: line 49 now reads "the library proves consequences of them for A_(m,B) by a count of dimensions (Full.head, Full.info)". Its N01 is not taken up and is written again above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions, "the library proves consequences of them for A_(m,B) by a count of dimensions (Full.head, Full.info)" | OAI26lib Extraction/Corner.lean read: `Full.head`, `Full.info`, `Full.stair`, `Full.tail`; search for a length or an annihilator | `Full.head`: finrank of J/tail₁ = r and a bijective synthesis map, by `finrank_le_finrank_of_surjective` and `injective_iff_surjective_of_finrank_eq_finrank`; `Full.info` (private) feeds `Full.stair`, `Full.tail`; no `Module.length`, no annihilator in the file | true as now written | none |
| 2.3(a) through DeformationAndDerivedPatchingAlgebra §7.11 (cited by the changed sentence) | A = k[ε]/(ε²), M = k and M = A; A_(2,2), r = 1, J = A | length 1 < 1·2, not free; 2 = 1·2, free; dim J = 4 = r·mB, head dim 1, bound 4 ≤ 4·1 ≤ 4 an equality: free of rank 1 | true; §7.11's statement unchanged since 7d47d0b (one route sentence added) | none |
| 2.4 through ZeroDimensionalIdeals §2.5 (cited by the changed sentence), with the Check added there since 7d47d0b | e = (2,2), 𝔞 = (x), N = {(0,0),(0,1)}; f = x and f = y | monomials 1, y: 1·x = x ≠ 0, so the wrong test rejects x ∈ 𝔞; opposite monomials xy, x: xy·x = 0, x·x = 0; x·y = xy ≠ 0 rejects y ∉ 𝔞 | the added Check is true; statement unchanged | none |

The rows of the previous review for the untouched statements stand as in that review, of 7d47d0b.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (Reading the library) | DeformationAndDerivedPatchingAlgebra §7.11 | yes, added by this pull request | yes | the length test with its local and algebra forms; used in 2.3 and 2.5 |
| Conventions (Reading the library) | ZeroDimensionalIdeals §2.5 | yes, added by this pull request | yes | membership test, annihilator and free-module form; used in 2.4 |

- Source locators checked against the text: 1 (OAI26lib, Extraction/Corner.lean: `Full.head` at line 86 of the worker's extraction of that file, `Full.info` at line 130, with `Full.stair` and `Full.tail`); the sampled sections are untouched by the diff.
- Library declarations opened at the pins: `TauCeti.finrank_eq_length_mul_finrank_residueField` (TauCeti/RingTheory/Length.lean), named by the route sentence that §7.11 gained since 7d47d0b; it exists.
- Cross-roadmap citations resolved: 2 rows above; both supplier folders' changes since 7d47d0b (one route sentence in §7.11, one sentence of a Check in §2.5) leave the statements this roadmap uses as they were. Against the base the supplier folders gain only the two sections and the one declaration; no list line is added.
- Automatic checks: all passed at this head. Dependency check: `depcheck: 146 roadmaps, 756 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with RankTestsAndBlockApproximation read at the head of the open pull request that adds it. No supplier gap. No fingerprint of a unit on main changes.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and nothing else; the file is unchanged since 7d47d0b.
- The pull request's text: title, summary block and prose read against the head. The end goal, the chain through TwistedBundlesAndHermitianPencilsPartIV and PartV, the field hypothesis (at least 2d elements), the error 1/N, the comparison with the manuscript (README Scope table: algebraic closure of a finite field, Zariski closure) and the "Supplier additions" paragraph agree with the head; one clause does not (C01).
- Filed text: one paragraph compared (the changed sentence of the Conventions, which the filed text of board issue 40600 does not state); departures: none.

Overlap check: read TwistedBundlesAndHermitianPencilsPartIV, RankTestsAndBlockApproximation, RankGapsOnThickCrossesPartII, TwistedBundlesAndHermitianPencilsPartV, MultivariateSignDetermination, ZeroDimensionalIdeals, ComprehensiveGroebnerSystemsAndCovers as the previous review did; the change adds no object; corners, codes and extractors: owner this roadmap; tuples, nearness, approximability: owner RankTestsAndBlockApproximation; nothing else shared.

Source independence: changed passages only: 1 passage compared with 1 source (OAI26lib, Extraction/Corner.lean), none shared; largest share OAI26lib, 31 of 32 locators, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the extraction theorem is the linear algebra of Section 11 of OpenAI, *The Tate conjecture for divisors in positive characteristic* (2026, unrefereed preprint), whose formal proof of the Tate conjecture for divisors over finite fields and of Birch–Swinnerton-Dyer over function fields uses it; README Summary and OAI26TCD, abstract and §11.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets published mathematics, personal mathematics and fit: corners, codes, extractors, goodness and extraction are openai/math's (commit 25d68c0; unrefereed; owner OpenAI, not the author). Field: linear and commutative algebra. Statements 1.1 and 6.4 weaken its infinite-field hypothesis by Mathlib's avoidance lemma, keeping its forms as stated cases.

## Not verifiable

- The live description on GitHub was not read; the title and description were checked as quoted for this review.

## Source issues

- none

## For the human reviewers

- Licence: the definitions of `Suggested.lean` (`Setup`, `Corner`, `Code`, `Iter`, `Frames`, `Agrees`, `Extractor`, with their field names) agree with openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests/Codes.lean and Extraction/Corner.lean (`synth`); that repository's LICENSE is Apache-2.0, the files carry no header.
