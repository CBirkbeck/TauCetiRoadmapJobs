# Review of ArakelovDegreesOnArithmeticGaussianGeometries (pull request #7270 at de0636e)
**Verdict:** accepted

**Summary.** Accepted: the folder has not changed since the previous review of this head, and this round read the pull request's title and description, which were rewritten since, against the README and the Lean file. Every sentence of the description now agrees with the head, and the three small corrections of the previous review are repaired. There are no findings, no small corrections and no format notes. Two facts remain for the human reviewers: a supplier that is not yet in the repository, and the closeness of two Lean statements to the Apache-2.0 source.

## Questions for the author

- Carried from the previous review, about untouched text: does 1.2 need mass 1? Its route uses the cocycle identity (any mass), ArithmeticGaussianGeometriesPartII §3.1(b) and §3.2(a), and (R2); if none of these uses the mass, 1.2 could be stated for every mass, as 1.1 is. I did not open LatticeSystemsWithRealScalingAndPlaces §13.3(c), on which §3.1(b) rests, so I cannot say.

## Previous findings

The previous review had no findings. Its three small corrections, all to the description:

- C01 — repaired: "Besides the pull requests below, the README cites ArithmeticGaussianGeometries (§§1.2 and 2.1), which is not yet on main or in an open pull request and must merge first."
- C02 — repaired: the sentence on the degree now ends "by the eight clauses (D1)–(D8) of README 2.1:" followed by the eight clauses in words; the Dependencies paragraph now names the six open suppliers.
- C03 — repaired: "The defect calculus holds over any commutative ring, at mass one beyond restriction and the cocycle identity".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.1 (D8), which the description cites as "the cut of a subspace into its projection and its slice" | zero family at S = (5, 1)·W; S = W ⊕ W | flat S = 0, pr S = W, gdef(pr, S) = log 5: 0 ≥ log(5/4) ≈ 0.223 false; 2·deg W ≥ 2·deg W − 2 log 2 true | description's two lower bounds match (D7), (D8) | none |
| 2.3 lines, "degree bounds for lines" in the summary block | v = (5, 1): d = 1, m = 5, z = 2, n = 2 | −log 5 − 2 log 2 ≤ deg ≤ −log 5 + 2 log 2 = log(4/5) < 0, consistent with (D2) | holds | none |
| Summary block: defect calculus "at mass one beyond restriction and the cocycle identity" | mass m < 1 in 1.3 | lr(r(W^ι)) = card(ι)·m < card(ι) = lr(o^ι), so r(W^ι) ≠ o^ι | agrees with the README: 1.1 any mass, 1.2 and 1.3 mass 1 | none |
| Description: "seven roadmaps as suppliers", "Six are open pull requests" | the `### From TauCetiRoadmap.*` subsections; the open heads | 7 subsections; 6 names found at open heads (ebe5873, 48696c9, 6bd1b31, e54258b, 7cc4237, 48076e1), the seventh nowhere on main or open | true | none |

The rows of the previous review for the statements of the folder stand as in that review, of `de0636e`; no statement changed.

- The description against the head, sentence by sentence: the summary block (objects, clauses, existence, closed convex set, unconditional existence, cocycle identity, lines; the four planned consumers under Downstream consumers; torsion against Mathlib `riesz_extension`; the Zorn step of 5.1 and the trace over finite subgroups of 5.2); the prose paragraph on (D1)–(D8) against README 2.1; the folder's three files; the Dependencies paragraph against the seven supplier subsections; "the Lean imports none of them" (21 Mathlib modules and `TauCeti.InformationTheory.LabelEntropy`); the Validation counts. No sentence is contradicted, and nothing a reader must know is left out: the title and text say that the pull request adds a roadmap, and it changes nothing outside the folder.
- No changed section cites another roadmap, so there is no citation table this round; the supplier sections the description leans on (ArithmeticGaussianGeometriesPartII Layer 3, §§3.2, 5.1, 5.3, 6.2) are present at that roadmap's open head, which is the head the previous review read.
- Elaboration: Suggested.lean elaborates with eight `sorry` warnings and nothing else; no `set_option`.
- Automatic checks: all passed. Dependency check: `depcheck: 47 roadmaps, 160 edges, 0 problem(s)`. No change outside the folder; metadata `topic = "math.NT"`, `core = true`.
- Board record behind the description's "3 independent review rounds and 2 red-team rounds": three package reviews and two red-team rounds are on the board.
- Overlap check: read ArithmeticGaussianGeometriesPartII, EntropyProfilesAndGaussianModelsPartII, GaussianModelsFromPlanarPricesPartII, EntropyProfilesAndGaussianModels, LatticeSystemsWithRealScalingAndPlaces (no roadmap on main is listed); shared: the image defect and gdef, owned by ArithmeticGaussianGeometriesPartII (Layer 3, §5.1) and cited here; nothing else shared.

Source independence: changed passages only; the folder has no changed passage, so no passage was compared this round. The previous review compared 16 passages with 1 source (19 AAC26 files), none shared; largest share AAC26, all 25 locator groups; contents compared with AAC26's folders MDD, LSD and SRI: independent.

Research link: Layers 2, 6 and 7 are the Arakelov-degree framework of the Alpöge–Anonymous–Claude Lean development (2026, project 11: abc, Roth, subspace theorem, class groups), whose LSD/NonemptyArakelovDegree.lean proves existence and MDD/AddBound.lean the degree-defect bounds; the README names its planned consumers. Rests on the README and the files read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance for AAC26 (GitHub, commit 91ea0fd, 29 files read), which carries (D1)–(D8), elimination chains, domination, the cocycle identity, finiteness, both separation theorems and existence; 2.3 and 7.3 are short consequences of those clauses. Field: mathematics. No source author matches the pull request's author.

## Not verifiable

- ArithmeticGaussianGeometries §§1.2 and 2.1: no README of that roadmap is on main or at an open pull-request head; the previous review checked the citations against its accepted design on the board, whose numbering may still change.
- The models the description names under "AI assistance" cannot be checked from the repository.

## Source issues

- none

## For the human reviewers

- ArithmeticGaussianGeometries, cited for §§1.2 and 2.1 (README Conventions, Layer 1, Checks of 3.1), is not on main and has no open pull request; it is a board package with an accepted design. The description now says so.
- Licence: fields of `IsArakelovDegree` (largest-entry and row-cost expressions) and the hypotheses of `exists_invariant_le_of_locallyFinite` (binders `hG`, `c`, `hc`, `γ`, `hγ`) closely follow AAC26 LSD/ArakelovDegree.lean and LSD/GramEqDet.lean (Apache-2.0); declaration names differ.
