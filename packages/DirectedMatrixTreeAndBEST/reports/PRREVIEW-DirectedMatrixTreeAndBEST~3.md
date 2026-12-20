# Review of DirectedMatrixTreeAndBEST (pull request #6060 at 4610b53)

**Verdict:** accepted

**Summary.** An incremental re-review of the 143 lines changed since `abb8baf`. Accepted: no finding. The earlier review's remarks on the changed text are repaired: the statements of 2.4, 5.2 and 5.3 now carry locators into the draft of Stanley's *Topics in Algebraic Combinatorics*, which I read at each of them, the Mathlib files are named correctly, the guide to the layers mentions the new forms, and the four names are declared in `Suggested.lean`, which elaborates with `sorry` as its only warning. The four new Lean statements were recomputed by brute force from their definitions and agree with the README. There are four small corrections (two of them on untouched text), none blocking. For the humans: the locators into *Enumerative Combinatorics*, vol. 2, remain unread.

## C01 — The module docstring of `Suggested.lean` says the README's remaining targets are not restated, and the file now restates four of them

The docstring (lines 7–11) says the file states the headline theorems and that "The README's remaining targets, API lists and Checks are not restated." With this change the file also states the two forms of 2.4, the count of 5.2 for sequences beginning with `0ⁿ` and the eigenvalue form of 5.3, none of which is among the four headline theorems of the README's Summary. A reader who trusts the docstring takes them for headlines. One clause would do: say that the file also states the characteristic-polynomial and eigenvalue forms of 2.4 and 5.3 and the count of de Bruijn sequences beginning with `0ⁿ`. (None of the four closes with `simp`, `rfl` or one library lemma, so they are not padding.)

## C02 — Two hypotheses of the new statements are not needed: characteristic `0` in 5.3 and `n ≥ 1` in the first form of 2.4

5.3 (README line 528, and `[CharZero F]` in `card_mul_card_isEulerianCircuit_head_eq_prod_roots`) asks for a field of characteristic `0`. The identity holds over every field in which the characteristic polynomial splits: 5.1 is an identity in `ℕ`, the arborescence sum commutes with the cast to `F`, and 2.4 holds for the cast weights, which are balanced. Over `𝔽₂`, one vertex with three loops: `1 · 2 = 0` on the left and `1 · 2! = 0` on the right. An implementer who needs it in characteristic `p` (the finite-field counts this pull request adds elsewhere) would have to prove it again. Dropping the hypothesis from the sentence and the binder is enough.

The first form of 2.4 (line 266, and `[Nonempty V]` in `sum_arborescenceSum_eq_coeff_charpoly`) holds for `n = 0` too as written: the sum is empty, the characteristic polynomial is `1`, its coefficient of `X` is `0`, and the truncated exponent is `0`. This one is harmless; the author may prefer to keep it.

## C03 — Untouched text: "Scope and ownership", lines 590–599, still calls three roadmaps "not on main" that are on main

SpanningTreesAndShortestPaths ("an open roadmap, not on main"), ContinuousTimeMarkovChains and ElectricalNetworksAndRandomWalks ("a roadmap not on main") all have folders on `main` today. Dropping the three parentheses is enough: each bullet already says that this roadmap does not depend on that one. This is the earlier review's C04, in text this pull request does not change.

## C04 — Untouched text: the pinned Tau Ceti proves five statements the Lean file states with `sorry`, and the README names none of the declarations

At the pin, `TauCeti/Combinatorics/WeightedDigraph/MatrixTree.lean` has `det_submatrix_outLaplacian` and `adjugate_outLaplacian` (the latter entrywise), `TauCeti/Combinatorics/WeightedDigraph/MarkovChainTree.lean` has `stationary_iff_eq_arborescenceSum_div`, `TauCeti/Combinatorics/Network/Eulerian/Criterion.lean` has `exists_isEulerianCircuit_iff`, and `TauCeti/Combinatorics/Network/Eulerian/BEST.lean` has `card_isEulerianCircuit_head_eq`; the definitions `outLaplacian`, `IsArborescence`, `arborescenceSum`, `outDegree` and `IsEulerianCircuit` are there as well (`WeightedDigraph/OutLaplacian.lean`, `Digraph/Arborescence.lean`, `Network/Degree.lean`, `Network/Eulerian/Basic.lean`), and so is the root independence for balanced weights that 2.4's route uses (`arborescenceSum_eq_of_sum_eq_sum` in `WeightedDigraph/Balanced.lean`). The README's items 2.1, 2.2, 3.1, 4.2 and 5.1 keep their statements, as they should, but carry no `*In Tau Ceti:*` line, and `Suggested.lean` restates them on local copies of the definitions, so the four new statements are also about the copies and not about the library's objects. This is as on `main` and is a remark for a later revision: name the declarations in the items, and state what is still open (2.4, 5.2, 5.3) against the library's definitions.

## Previous findings

The previous review (of `abb8baf`) had no finding; its small corrections and format note:

- C01 — repaired: 2.4, 5.2 and 5.3 cite "Stanley, Lemma 9.9, p. 177", "Corollary 10.5, p. 194", "Corollary 9.10(a), p. 178", "Corollary 10.11, p. 198", each with its restriction, beside the volume 2 locators.
- C02 — repaired: "From Mathlib" gives `Charpoly/Basic.lean` for `Matrix.charpoly`, `Charpoly/Coeff.lean` for the minors lemma with `k ≤ card n`, and `Algebra/Polynomial/Splits.lean` for the two splitting declarations.
- C03 — repaired: the guide now says Layer 2 has "the form by the characteristic polynomial of the Laplacian" and Layer 5 "gives the eigenvalue form of the BEST theorem".
- C04 — not repaired: lines 590–599 still say "an open roadmap, not on main" and "a roadmap not on main"; untouched text, C03 above.
- N01 — repaired: the four names are declared in `Suggested.lean` (lines 67, 76, 143, 169) and elaborate.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.4 `sum_arborescenceSum_eq_coeff_charpoly` (Lean, line 67) | 25 random integer weights in `[−3, 3]`, loops included, `n = 1..5`; `n = 0` | `∑ τ = (−1)^(n−1)·coeff 1` in all 25; `n = 0`: `0 = 1·0` | agrees with README | C02 (`Nonempty` not needed) |
| 2.4 `card_mul_arborescenceSum_eq_prod_roots` (line 76) | balanced triangle with loops; de Bruijn graph on 4 vertices; two isolated loops; one vertex | `X³−6X²+12X`, `τ = 4`, `3·4 = 12`; `X(X−2)³`, `τ = 2`, `4·2 = 8`; `X²`, `2·0 = 0`; `X`, `1·1 =` empty product | agrees; `r : V` gives nonemptiness | none |
| 5.3 `card_mul_card_isEulerianCircuit_head_eq_prod_roots` (line 143) | one vertex, three loops, over `ℚ` and `𝔽₂`; de Bruijn graph on 4 vertices; disconnected with `hpos` | `1·2 = 1·2!`; in `𝔽₂` `0 = 0`; `4·2 = 8·(1!)⁴`; disconnected: no circuit, `τ = 0`, double root `0` | agrees | C02 (`CharZero` not needed) |
| 5.2 `card_isDeBruijn_initial` (line 169), enumerated from the Lean predicate with indices `j mod kⁿ` | `(k, n)` = (1,1), (1,2), (1,3), (2,1), (2,2), (2,3), (2,4), (3,1), (3,2), (4,1) | `B₀ = 1, 1, 1, 1, 1, 2, 16, 2, 24, 6`; `kⁿ·B₀ = 1, 1, 1, 2, 4, 16, 256, 6, 216, 24 = (k!)^(k^(n−1))` | agrees; the wrap matters only for `k = 1`, `n ≥ 2` | none |
| 2.4 corollary in prose, new locator Corollary 9.10(a) | read at Stanley-AlgComb line 5279 | connected loopless graph, `κ = μ₁⋯μ_{p−1}/p`; the README says "for connected graphs" | supports | none |
| 2.4 first bullet, new locator Lemma 9.9 | read at Stanley-AlgComb line 5258 | field, zero row and column sums, coefficient of `x` in `det(M − xI)` is `−p·det M₀`; sign agrees with `(−1)^(n−1)` for `det(xI − M)` | supports, with the stated restriction | none |
| 5.3 and 2.4 second bullet, new locator Corollary 10.5 | read at Stanley-AlgComb lines 5672–5682 | connected balanced digraph; second formula `ε = μ₁⋯μ_{p−1}/p · ∏(outdeg − 1)!`, "Lemma 9.9 applies" | supports | none |
| 5.2, new locator Corollary 10.11 | read at Stanley-AlgComb line 5809 | `B₀(n) = 2^(2^(n−1) − n)`, binary; `n = 3`: `2`, as enumerated | supports | none |

The rows of the previous review for untouched statements stand as in that review, of `abb8baf`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 (prose, not `*Needs:*`) | LaplacianSpectraAndSpanningTrees 2.3 | yes, on main | yes: the eigenvalue form `nN = ν₁⋯ν_{n−1}` for simple graphs | ownership statement, not a supplier |

- Source locators checked against the text: 4 (Lemma 9.9 p. 177, Corollary 9.10(a) p. 178, Corollary 10.5 p. 194, Corollary 10.11 p. 198), page numbers read from the running heads of the draft.
- Library declarations opened at the pin: the ten Tau Ceti declarations and definitions of C04, in the files named there; no declaration at the pin states the coefficient form, the eigenvalue forms or the count with a prescribed initial block.
- Lean: `Suggested.lean` elaborates, 10 `sorry` warnings and nothing else; no `set_option`, no sorry'd data. The elaborated types of the four new declarations were compared with the README: same hypotheses and generality. One-tactic probe of the four (`simp`, `rfl`, `exact?`): none closes.
- Record: no layer, section or item removed or retitled; 2.4 and 5.3 stand at the ends of Layers 2 and 5.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 04537b094da9`.
- The repository's fingerprint check has entries for this roadmap (Layer 2, Layer 5 and 5.2 as `strengthened`, the other 13 sections as `editorial`) and reports no problem with the record file.
- Pull request text: "§§2.4, 5.3 (eigenvalue forms), and the de Bruijn sequences beginning with `0ⁿ`", "No section is removed or renumbered" and "EC2 was not read" all hold at this head for this folder.

Overlap check: read SpanningTreesAndShortestPaths, ExpanderGraphsPartII, UniformSpanningTreesAndTransferCurrents and LaplacianSpectraAndSpanningTrees as far as the changed passages bear on them; the undirected eigenvalue form for simple graphs is owned by LaplacianSpectraAndSpanningTrees 2.3, which 2.4 cites and does not restate; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 4 passages compared with 1 source (Stanley-AlgComb: the two bullets of 2.4 with Lemma 9.9 and Corollary 10.5, the corollary in prose with Corollary 9.10(a), the paragraph of 5.2 with Corollary 10.11), none shared; largest share of the README's locators Stanley-AlgComb; *Enumerative Combinatorics*, vol. 2, could not be read; arrangement not compared (no layer added, removed or reordered).

Research link: The README's sources give Tutte (1948), Good, and van Aardenne-Ehrenfest and de Bruijn (1951) for the headline theorems; Lyons and Peres (2016), §§4.1 and 4.4, use rooted spanning trees weighted by transition probabilities for uniform spanning trees. Rests on the README and on the Stanley draft's notes to Chapter 10 as read.

Scope: mainstream mathematics — combinatorics; the headline theorems are in R. P. Stanley, *Algebraic Combinatorics* (Springer, Undergraduate Texts in Mathematics, 2013; publisher taken from its DOI record, text read in the author's draft, Theorems 10.2, 10.4, Corollaries 10.5, 10.11) and Lyons–Peres (Cambridge University Press, 2016; title pages read); no cited author is the pull request's author; the pinned Tau Ceti already has the basic objects.

## Not verifiable

- Stanley, *Enumerative Combinatorics*, vol. 2, Lemma 5.6.5, Corollaries 5.6.6, 5.6.7(b), 5.6.15 and Theorem 5.6.8(b): the volume is not in the sources cache and is behind a paywall; each statement now has a second locator that was read.
- LeanSearch did not answer for any declaration; duplication was checked by reading the pinned Tau Ceti files instead.

Automatic checks set aside as false positives: the report of a file changed outside the roadmap folders, which is the pull request's record of fingerprint changes under `goals/fingerprint-changes/`, a file the repository's own rules require of a revision of existing sections.

## Source issues

- none

## For the human reviewers

- **Not tested.** The five locators into *Enumerative Combinatorics*, vol. 2 (README 2.4, 5.2, 5.3 and the References) could not be read; the pull request's description says its author did not have the volume either. Each now stands beside a locator that was read.
- **Licence.** The description says the new sections were written with the AxiomMath/EnumerativeCombinatorics formalisation (Apache-2.0) at hand; the four new declarations of `Suggested.lean` were not compared with that repository.
