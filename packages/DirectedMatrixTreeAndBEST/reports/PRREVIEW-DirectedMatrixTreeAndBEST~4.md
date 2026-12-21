# Review of DirectedMatrixTreeAndBEST (pull request #6060 at b831d87)

**Verdict:** accepted

**Summary.** Accepted: removing characteristic zero from the eigenvalue form of BEST preserves the stated proof route and agrees with computations in characteristics 2 and 3. The docstring correction is repaired, and elaboration and the automatic checks pass. Three small corrections remain from the previous review, none blocking; there are no format notes. The source-access and formalisation-licence questions remain for human review.

## C01 — The coefficient identity also holds for the empty vertex type

The optional part of the previous C02 remains: README 2.4, line 267, and `Suggested.lean`, line 68, retain nonemptiness. For the empty type the sum is zero, the characteristic polynomial is 1, and its coefficient of X is zero: both sides are 0. The author could drop this harmless restriction.

## C02 — Three ownership notes still describe roadmaps on main as absent from main

In `TauCetiRoadmap/DirectedMatrixTreeAndBEST/README.md`, lines 589–598, SpanningTreesAndShortestPaths, ContinuousTimeMarkovChains and ElectricalNetworksAndRandomWalks retain the parentheses saying they are not on main. Each has a README in its named folder on main. Drop those parentheses; the ownership distinctions can stand. This is the previous C03 in untouched text.

## C03 — Five completed targets still lack their library references

The previous C04 remains in untouched text. README 2.1, 2.2, 3.1, 4.2 and 5.1 should name their implementations, and their admitted copies in `Suggested.lean` can use the library objects instead. At the pin these are `det_submatrix_outLaplacian` and `adjugate_outLaplacian` in `TauCeti/Combinatorics/WeightedDigraph/MatrixTree.lean`, lines 187 and 220; `stationary_iff_eq_arborescenceSum_div` in `WeightedDigraph/MarkovChainTree.lean`, line 80; `exists_isEulerianCircuit_iff` in `Network/Eulerian/Criterion.lean`, line 94; and `card_isEulerianCircuit_head_eq` in `Network/Eulerian/BEST.lean`, line 174 (the last three paths share the `TauCeti/Combinatorics/` prefix). Keep the README statements and add their `*In Tau Ceti:*` references; state remaining targets on the library definitions.

## Previous findings

The review of `4610b53` had no findings. Its four small corrections are accounted for here:

- C01 — repaired: the module docstring explicitly includes the forms of 2.4 and 5.3 and the initial-block count of 5.2.
- C02 — partly repaired: README 5.3 and its Lean theorem no longer require characteristic zero; 2.4 retains the optional nonemptiness restriction (C01 above).
- C03 — not repaired: the three “not on main” parentheses remain at README lines 589–598 (C02 above).
- C04 — not repaired: the five completed statements still lack library references and retain admitted local copies (C03 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 5.3 | One vertex, three labelled loops; F₂ | 2 circuits; roots [0]; 1·2 = 1·2! = 0 | agrees | CharZero removed |
| 5.3 | Directed two-cycle; F₂ | 1 circuit; charpoly X²; 2·1 = 0·1 = 0 | agrees | repeated zero retained |
| 5.3 | Directed triangle; F₃ | 1 circuit; charpoly X³; 3·1 = 0·1 = 0 | agrees | repeated zero retained |
| 5.3 | Bidirected triangle; F₂ | 3 circuits; charpoly X(X−1)²; 3·3 = 1·(1!)³ = 1 | agrees | nonzero control |
| 5.3 | Two parallel arrows each way; F₃ | 2 circuits; charpoly X(X−1); 2·2 = 1·(1!)² = 1 | agrees | parallel arrows |
| 5.3 | Two isolated loop vertices; F₃ | 0 circuits; charpoly X²; 2·0 = 0·1 = 0 | agrees | disconnected control |
| 2.4 coefficient form (C01) | Empty vertex type | Empty sum 0; charpoly 1; (−1)^0·coeff₁(1) = 0 | agrees | optional restriction |
| 2.1 (C03) | One vertex, arbitrary loop weight | Empty minor determinant 1; empty-tree weight 1 | agrees | library reference |
| 2.2 (C03) | One vertex, arbitrary loop weight | adj([0]) = [1]; arborescence column [1] | agrees | library reference |
| 3.1 (C03) | P=[1], π=1 and π=0 | π=1: true ↔ true, ratio 1/1; π=0: false ↔ false | agrees | library reference |
| 4.2 (C03) | One vertex, three loops | 6 circuits exist; degrees 3=3 and reflexive connectivity: true ↔ true | agrees | library reference |
| 5.1 (C03) | One vertex, three labelled loops | 2 circuits with specified first loop = 1·2! | agrees | library reference |

The rows for untouched statements stand as in the previous review, of `4610b53`.

- Source locators newly checked against source text: 0; no locator changed, and Stanley-AlgComb is settled as uncertified. The generalisation follows by casting 5.1 to F and applying 2.4; no division by the vertex count is used.
- Library declarations reopened: the five declarations at the file locations in C03; no new construction or ownership boundary was introduced.
- Lean: direct elaboration passed with ten `sorry` warnings only; a separate `#check @name` probe for all 17 declarations passed. The changed theorem retains finiteness, balance, positive degrees and splitting, with no CharZero binder. No necessary binder was lost.
- Automatic checks: all worker checks passed, including the targeted build and supplier-gap check; no failure was set aside. Rerun dependency output: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`.
- Rerun section output: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Fingerprints: 16 existing units classified, 13 editorial and 3 strengthened; the changed 5.3 is new relative to the merge base and Layer 5 is strengthened. The repair changes no existing editorial unit's requirement.
- PR prose still describes the additions of 2.4, 5.3 and the initial-block count accurately; no section or declaration was removed. The merge-base diff contains only the authorised folders and fingerprint record; the other inter-head changes came from the updated base. Metadata has `core = true`.
- Filed text: none found.

Overlap check: the ownership audit of `4610b53` stands for SpanningTreesAndShortestPaths, ExpanderGraphsPartII, UniformSpanningTreesAndTransferCurrents and LaplacianSpectraAndSpanningTrees; the latter owns the simple-graph eigenvalue formula in 2.3. This repair changes no ownership or cross-roadmap citation. Changed section 5.3 cites only internal 2.4 and 5.1 and Mathlib; no cross-roadmap supplier row is required.

Source independence: changed passages only; 0 passages compared with source text in this round because Stanley-AlgComb is settled as uncertified and EC2 is unavailable. The changed prose removes a hypothesis and clarifies the module's contents; no source material is added. Stanley-AlgComb remains the largest locator share as recorded previously; arrangement unchanged, so not compared again.

Research link: The README's sources give Tutte (1948), Good, and van Aardenne-Ehrenfest and de Bruijn (1951) for the headline theorems; Lyons and Peres (2016), §§4.1 and 4.4, use rooted spanning trees weighted by transition probabilities for uniform spanning trees. Rests on the README and on the Stanley draft's notes to Chapter 10 as read.

Scope: mainstream mathematics — combinatorics; the headline theorems are in R. P. Stanley, *Algebraic Combinatorics* (Springer, Undergraduate Texts in Mathematics, 2013; publisher taken from its DOI record, text read in the author's draft, Theorems 10.2, 10.4, Corollaries 10.5, 10.11) and Lyons–Peres (Cambridge University Press, 2016; title pages read); no cited author is the pull request's author; the pinned Tau Ceti already has the basic objects.

## Not verifiable

- Stanley-AlgComb, Corollary 10.5, p. 194: settled as uncertified for this round; its text is not supplied. The previous report's source verification was not repeated.
- Stanley EC2, Lemma 5.6.5, Corollaries 5.6.6, 5.6.7(b), 5.6.15 and Theorem 5.6.8(b): the volume remains unavailable; no renewed request was made.

## Source issues

- none

## For the human reviewers

- **Not tested.** The five locators into *Enumerative Combinatorics*, vol. 2 (README 2.4, 5.2, 5.3 and References) remain unread; the description says the author lacked the volume. The previous review read the accompanying Stanley draft locators.
- **Not tested.** Stanley-AlgComb, the largest locator share, is settled as uncertified in this round; its wording was not compared again. No layer was added, removed or reordered.
- **Licence.** The description says the new sections were written with the AxiomMath/EnumerativeCombinatorics formalisation (Apache-2.0) at hand; the four added declarations of `Suggested.lean` were not compared with that repository.
