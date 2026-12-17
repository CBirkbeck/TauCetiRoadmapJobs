# Review of ArithmeticTensorPricesPartII (pull request #6991 at e66ad7d)

**Verdict:** accepted

**Summary.** Possibly out of scope: the headline theorems are stated only in a machine-written formal library and in unrefereed 2026 preprints; no refereed source states them. Accepted: no finding. The folder is unchanged since the previous review, so this round read the pull request's title and description against the head; the mathematics raised nothing new, and the previous small correction (the sentence on the crossing rule) is repaired. There are two small corrections, both to sentences of the description, and one format note; none blocks. The scope question is left to the human reviewers.

## C01 — The description says later work on curvature can cite the existence theorems; the README gives it the wire laws and the metric theorem

A reader of "Why Tau Ceti wants it" would look in Layers 8 and 9 for what a curvature roadmap is to cite. The paragraph speaks of "these existence theorems" and ends: "Later work on curvature of price spaces can cite them." In the README (Downstream consumers, line 961) the continuation on "insertion of a party, curvature of price spaces and CAT(0) extensions of price systems can cite 6.1 and 6.2", that is, the wire laws and the tensor-free metric theorem, which are not existence statements; the existence theorems are given to SpectralPointsOfPlacedTensors (9.3(c)) and ArithmeticTensorPrices (9.2).

The sentence would be right as: "Later work on curvature of price spaces can cite the wire laws and the metric theorem (6.1, 6.2)."

## C02 — The description's statement of the metric theorem drops two hypotheses without which it fails, and its conclusion is about finite subsets

The description says: "every closed, insertion-stable class of such pseudometrics with a non-tree member contains the Euclidean plane." In 6.2 (lines 569–577) the class is also stable under pull-back along maps of finite sets and under multiplication by positive reals, and the conclusion of (a) is that every finite subset of ℝ² with the Euclidean distance lies in it. As the description has it the statement is false: the pulled-back Euclidean distances of finite planar configurations of diameter at most 1 form a closed class, stable under insertion of a point on a segment, whose members satisfy both laws, and the square of side 1/2 in it violates the four-point condition (0.707 + 0.707 > 0.5 + 0.5); it does not contain the unit square (diameter 1.414).

The sentence would be right as: "every class of such pseudometrics that is closed and stable under pull-back, positive multiples and insertion of a point on a segment, and has a non-tree member, contains every finite subset of the Euclidean plane."

## N01 — The dates of two preprints in References differ from their title pages

References gives ATG and ACT as "preprint, 11 December 2026" (lines 1048–1049); the title page of each reads December 9, 2026 (ATG line 7, ACT line 7), and 11 December is the date in the repository's folder names. Either date identifies the text; say which is meant, for example "dated 9 December 2026, release of 11 December 2026".

## Previous findings

- (no R-numbered finding in the previous report)
- C01 of the previous report — repaired: the description now reads "Separately it refutes the two-error crossing rule; with the metric theorem the refutation gives, on every finite planar set of at least two points, a modular functional whose wire pseudometric is the Euclidean distance", which is 8.2(b) with its route (8.1, 5.4(e), 6.2(a)).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.2(a) as the description states it (closed, insertion-stable, non-tree member) | planar configurations of diameter ≤ 1; square of side 1/2; unit square | 0.707 + 0.707 = 1.414 > 1 = 0.5 + 0.5, non-tree; unit square has diameter 1.414 > 1, not a member | description's form fails; README's form (with pull-back and scaling) excludes the instance | C02 |
| 6.2(a) as the README and `IsWireMetricClass.dist_mem` state it | same class under `smul_mem` with s = 2 | square of side 1/2 scaled by 2 is the unit square, so the instance is not scaling-stable | consistent | none |
| 8.2(b) as the description states it | S of 1 point; S the unit square | one point: no wire, statement needs ≥ 2 points as written; square: 1.414 + 1.414 = 2.828 > 2 | matches line 729 | none |
| 9.3(b), (c) as the description states them | unit square, three corners | wire distance √2 on the diagonal; V₁ of three corners = half perimeter = 1.707 | matches lines 921–922 | none |

The rows of the previous review for the untouched statements stand as in the previous review, of `e66ad7d`. No section changed, so there is no new row of the table `| section | cites | found | states what is used? | note |`; its 48 rows stand likewise.

- Changed lines in the folder since `e66ad7d`: 0; files changed outside the folder: 0.
- Description sentences read against the head, 21 (summary block 9, prose 12): two are corrected above; the others match the README Summary and lines 7–12, 211–215, 323–325, 407, 433, 455, 550, 607, 729, 916–922, 961–966, 1005 and the six import lines of Suggested.lean (Mathlib and Tau Ceti modules only, no roadmap module). "ArithmeticTensorPrices constructs no geometric price" matches ArithmeticTensorPrices on main (its Scope and ownership: "No geometric price is constructed here").
- Validation paragraph of the description recomputed at this head: all automatic checks pass (no `set_option`, no sorry'd data, README identifiers missing from the Lean 0, outside-folder paths 0, no gap); elaboration of Suggested.lean: no error, 16 `declaration uses sorry` warnings and nothing else.
- Dependency check: `depcheck: 40 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Suppliers named in the description's merge order: SpectralPointsOfPlacedTensors is an open pull request adding that roadmap (its sections 5.1, 6.1, 8.1, 9.2 exist at its head); ArithmeticTensorPrices, AsymptoticSpectra, CATZeroSpaces, SubspaceTheorem are on main, GlobalNumberFields under Completed on main.
- Source locators checked this round: the title pages of ATG, ACT, OAI26 and FritzVS2 (venue and date), for the scope tests.

Overlap check: read ArithmeticTensorPrices, SpectralPointsOfPlacedTensors, BilinearComplexityAndBorderRank and ContinuousRankLatticesAndFiltrationsPartII (as in the previous review; the overlap report lists no changed, dropped or doubly added id); nothing shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared this round; the previous review's comparison (136 cached texts of 5 sources, none shared; largest share OAI26lib, 33 of 35 Locator lines; contents compared with OAI26lib's module tree: independent) stands. No layer was added, removed or reordered.

Research link: the roadmap adds arithmetic prices to Strassen's asymptotic spectrum of tensors (Strassen 1988, as SpectralPointsOfPlacedTensors cites it); 5.2 has the shape of Fritz's Vergleichsstellensatz (FritzVS2, Theorem 2.4). The existence theorems appear only in OpenAI's unrefereed 2026 preprints ATG, ACT, OAI26 and in OAI26lib. Rests on the README and the sources read.

Scope: POSSIBLY OUT OF SCOPE — the field is mathematics (tensors, number fields, metric geometry), but the published-mathematics test fails: the headline targets are carried by OAI26lib (a machine-written formalisation repository) and by ATG, ACT, OAI26 (OpenAI preprints of 2026 hosted in that repository, unrefereed by the README's own References); FritzVS2 was read as arXiv:2112.05949v5, with no journal venue verified, and is only a lead for 5.2. No refereed source found for any headline target or for the notions of price used.

## Not verifiable

- The proofs of the inputs (a)–(e) of 8.1, the route steps the "Route detail" lines assign to OAI26lib theorems, and whether OAI26lib builds at the cited commit: as in the previous review, not rechecked this round.
- The generated merge-order block's phrase that the pull request depends on no other author's open pull request: the author of the supplier's pull request was read from its head commit only.

## Source issues

- none

## For the human reviewers

- Scope: 33 of 35 Locator lines point to OAI26lib, which the README calls machine-written and unrefereed (References, line 1047); ATG, ACT and OAI26 are unrefereed 2026 OpenAI preprints. No refereed source states the headline theorems.
- 8.1 gives its inputs (a)–(e) with locators and no route (Conventions, line 38), so the failure of the two-error crossing rule, and everything in Layers 8 and 9 that uses it, rests on OAI26lib's machine proofs.
- Licence: References gives OAI26lib as Apache-2.0. `CrossingRule` in Suggested.lean has the name, the binder names A, D, C, w and the shape of the definition in openai/math, lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal/PatchCrossing.lean; `ProductFormulaAt` shares its name with ExtendedRiemannHypothesis/Price/ProductFormula.lean.
