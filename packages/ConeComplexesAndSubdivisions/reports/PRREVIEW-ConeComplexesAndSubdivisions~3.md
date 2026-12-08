# Review of ConeComplexesAndSubdivisions (pull request #4702 at b098b63)

**Verdict:** accepted

**Summary.** Accepted: the roadmap is ready for a human's final approval. This is an incremental re-review of the 7 lines changed since `23fc4cc`: the new Check of 3.2 and the corrected attribution to Karu in 11.2 are both right, and the description now lists its suppliers correctly. One small correction (a clause of the description that says more than the README does about two consumers' gaps) and one format note carried from the previous review remain; neither blocks. One fact is left to the human reviewers, as before: an outside Lean project already proves a Knudsen–Mumford–Waterman theorem for cone complexes.

## C01 — The description says the normal fans "fill toric gaps" of two roadmaps; the README gives them only the combinatorial part of each gap

A reader of the description would take the two gaps as closed by this roadmap. The summary block says "The normal fans and support functions fill toric gaps in MixedHodgeModulesAndIrregularHodgeTheory and KloostermanMomentsAndPotentialAutomorphy". The README (Downstream consumers, and Scope and ownership) says that 7.1, 7.4 and 8.3 are "the combinatorial half" of the gap toric-normal-fan, whose divisor half "stays with" AnalyticToricGeometryPartII, and that 7.1–7.2 are the normal fan and support function "used in" the gap toric-polytope-projective-embedding. Text that would be right: "The normal fans and support functions supply the combinatorial half of toric gaps in …".

## N01 — In 2.1 (line 335) `Fan.ofCone σ_a` drops the `TauCeti.Toric` namespace and the two proof arguments of the library declaration; `TauCeti.Toric.Fan.ofCone` would match the supplier contracts.

## Previous findings

The previous review, of `23fc4cc`, had no finding (no R-numbered point). Its small corrections and format note:

- C01 — repaired: "the primitive `x = (3,2) = 2·(1,0) + 1·(1,2)` has `a = (2,1)`, and the cones `⟨(3,2), (1,2)⟩` and `⟨(1,0), (3,2)⟩` have multiplicities … 4 … and … 2 …, neither smaller than `mult(σ)`."
- C02 — repaired: "attributing this case of a one-dimensional base to Kempf–Knudsen–Mumford–Saint-Donat; Abramovich–Rojas, the proof of Theorem 0.6, citing Chapter III, Theorem 4.1".
- C03 — repaired: the description now reads "They are ScatteringDiagrams §1.1, ConvexAnalysisAndDuality (Conventions, §2.1) and TopologicalCombinatorics §1.1, all on main, and UnimodularTriangulationsAndKnudsenMumfordWaterman (Conventions, §3.1 and the route of §4.2), an open pull request".
- N01 — not repaired: line 335 still has `Fan.ofCone σ_a`; repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed (roadmap ↔ check) | Result |
|---|---|---|---|
| 3.2 Check 3 (changed) | `σ = ⟨(1,0),(1,2)⟩`, `x = (3,2)` | `2·(1,0) + 1·(1,2) = (3,2)`, gcd(3,2) = 1, not a box point (coefficients 2, 1 ≥ 1); `det((3,2),(1,2)) = 4`, `det((1,0),(3,2)) = 2`; `mult(σ) = det((1,0),(1,2)) = 2` | holds |
| 3.2 index formula (cited by the Check) | same x, j = 1 and j = 2 | `a_1·mult = 2·2 = 4`, `a_2·mult = 1·2 = 2`: equal to the two determinants; all generators primitive, so index = multiplicity | holds |
| 3.2 Check 3 against Checks 1–2 and 3.1 | box point `(1,1)`; `(0,2)` in `⟨(1,0),(−1,4)⟩` | `(1,1)`: index `1 = ½·2 < 2`; `(3,2)`: 4 and 2, no decrease; consistent with "`a_j < 1` only for box points" | consistent |
| 11.2 attribution (changed) | Karu, paragraph after Conjecture 1.5, printed p. 113; §2.2 | the paragraph cites the book with no chapter (karu2000 lines 115–116); §2.2 says "Main Theorem of Chapter 2" (line 189); Chapter III, Theorem 4.1 is now only on the Abramovich–Rojas citation | holds |
| `exists_projective_semistable_subdivision` (11.2, text beside the change) | elaborated at this head | statement unchanged since `23fc4cc`; elaborates with `sorry` only | holds |

The rows for every other statement stand as in the previous review, of `23fc4cc`.

- Source locators checked against the text this round: 2 (Karu, paragraph after Conjecture 1.5 and §2.2; Danilov §8.2 located at danilov1978 line 1083).
- Library declarations opened this round: none new; the diff touches no library name. The three `TauCeti.*` imports resolve (the file elaborates).
- Cross-roadmap citations resolved this round: the four suppliers named in the description, against main (ScatteringDiagrams §1.1, ConvexAnalysisAndDuality Conventions and §2.1, TopologicalCombinatorics §1.1: headings present) and against the open head of UnimodularTriangulationsAndKnudsenMumfordWaterman (Conventions, §3.1, §4.2 present; its only roadmap supplier is TopologicalCombinatorics, as the description says).
- Pull request text: title and description read against the head. Adds a new roadmap (1921 lines, 64 headings, 20 declarations): stated. Folder contents, the three named theorems, the list of layers' subjects, "the Lean imports none of them" (imports: `Mathlib` and three `TauCeti.*` modules), suppliers and the open dependency: all agree with the head. One clause overstates (C01).
- Automatic checks: all passed on a rerun. Dependency check: `depcheck: 44 roadmaps, 191 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 215, 238, 266, 278) and nothing else; the file is unchanged since `23fc4cc`, so the `#check @` comparison and the one-tactic probe of the previous review stand.
- Overlap check: read UnimodularTriangulationsAndKnudsenMumfordWaterman, ConnectedLayerFamilies, IntegerHullsAndChvatalGomoryCuts, AnalyticToricGeometry, ScatteringDiagrams, ConvexAnalysisAndDuality (scopes as in the previous review; the change touches no owned object; no open pull request changes this roadmap or drops an id it cites). Shared: the KMW theorem, canonical triangulations and index reduction, owned for one polytope by UnimodularTriangulationsAndKnudsenMumfordWaterman and for complexes with cellwise lattices by this roadmap; rational-normal polyhedra and common refinements, owned by ScatteringDiagrams; support functions and normal cones, owned by ConvexAnalysisAndDuality.

Source independence: changed passages only: 2 passages compared with 2 sources (danilov1978 §8.2, karu2000 p. 113), none shared; largest share hpps2021, 21 of about 135 source mentions; contents compared with hpps2021 in the previous review: independent (the diff adds, removes and reorders no layer).

Research link: Layers 9–11 state the combinatorial theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973, Chapter III) behind semistable reduction, in the complex form of Karu (2000, Conjecture 1.5 over a one-dimensional base) and Adiprasito–Liu–Temkin (2019, Step 1 of Theorem 3.3); Layers 1, 5, 6 are the complexes of Abramovich–Caporaso–Payne (2015) and Abramovich–Temkin (2019, Lemma 3.4.1). Rests on the README and those sources, read there.

## Not verifiable

- kkms1973 (Chapter III, Theorem 4.1, cited in 11.2 through Abramovich–Rojas): paywalled, recorded uncertified; checked only as cited by Abramovich–Rojas and Karu.
- The description's account of earlier review rounds ("1 independent review round and 2 red-team rounds"): no record of it is among the files of this review.
- Ownership against open pull requests was checked through the roadmap search tools at their heads, not from checkouts.

## Source issues

- none

(None new this round; the four issues of the previous review, in acp2015, abramovich-rojas1998 and hpps2021, are recorded there.)

## For the human reviewers

- UnimodularTriangulationsAndKnudsenMumfordWaterman's Scope (at its open head) reports that the outside "Resolution" Lean project proves a KMW theorem for finite complexes of rational cones, the subject of 11.1–11.2. This README does not mention it; `Suggested.lean` was not compared with it.
