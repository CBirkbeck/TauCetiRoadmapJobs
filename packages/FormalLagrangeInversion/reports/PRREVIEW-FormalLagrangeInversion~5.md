# Review of FormalLagrangeInversion (pull request #6060 at b831d87)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 24 lines changed since `4610b53`. The changes themselves are correct: the edge-set bijection of 7.4 is now stated on Tau Ceti's `SimpleGraph.rootedForests`, the supplier contracts say so, the hidden markers are gone, and the description names the new supplier. One finding remains, and it is not in the changed lines: `Suggested.lean` still elaborates with a warning that is not `sorry` (line 497), which the build rule does not allow; the repair is one word. There are three small corrections and one format note, none blocking, and one unread locator is left to the human reviewers.

## R01 (P2) — `Suggested.lean` does not build with `sorry` as its only warning: the proof of `isUnit_coe_lagrangeSolution` (line 497) gives "`simp` already closes the goal"

The roadmap's Lean file must elaborate at the pins with no warning other than `sorry`, and at this head it does not: elaborating `TauCetiRoadmap/FormalLagrangeInversion/Suggested.lean` exits 0 with 65 `sorry` warnings and one more, at line 497, column 8, for the `simpa [coeff_one_lagrangeSolution] using (PowerSeries.isUnit_iff_constantCoeff.mp u.isUnit)` in the proof of `isUnit_coe_lagrangeSolution`. The line is the same on `main` and this pull request does not touch it; the previous review recorded it as a small correction, and it is raised as a finding here because the build of the file is the one check whose failure always asks for changes, whoever wrote the line.

Replace that argument by `(by simp [coeff_one_lagrangeSolution])`, as the linter's own hint gives it. The statement does not change.

## C01 — The *Needs:* line of 7.4 does not name the Tau Ceti declaration its first bijection is now stated on

`bijOn_forestEdges` (`Suggested.lean`, line 771) now has `(⊤ : SimpleGraph V).rootedForests R`, Tau Ceti's `SimpleGraph.rootedForests`, as its target, and the supplier contracts say so; the *Needs:* line of 7.4 (README, line 853) lists Tau Ceti `TauCeti.IsArborescence` and `SimpleGraph.spanningTrees` only. Add `SimpleGraph.rootedForests` there, beside `SimpleGraph.spanningTrees`. Nothing is false: the line cites LaplacianSpectraAndSpanningTrees 2.1, which that declaration realises.

## C02 — Untouched text: `Suggested.lean`, `eq_powOf_iff` and `powOf_neg_mul_powOf` follow in one step from their neighbours

As the previous review recorded: the first closes by `rw [← logOf_powOf hf a]; exact (logOf_inj hg (constantCoeff_powOf hf a)).symm`, the second by `rw [← powOf_add hf, neg_add_cancel, powOf_zero]`. They would sit with the proved sanity checks, or say in their docstrings which target they are corollaries of.

## C03 — Untouched text: README 5.3 (line 640) and 4.5 (line 487) cite Gessel without the restriction under which he states the result

Gessel's Lemma 4.5.2 assumes the sum is `−k < 0` (Gessel2016 line 1693), while 5.3 is stated for all `k, n ≥ 0`; his Theorem 2.1.1 is over an integral domain containing `ℚ` with `n ≠ 0`, a qualifier 4.1, 4.2 and 4.4 carry and 4.5 does not. Adding "for `k ≥ 1`" and "over an integral domain containing `ℚ`, for `n ≠ 0`; in general by the route below" makes the two citations say what the source proves.

## N01 — Untouched text: one docstring and two section comments of `Suggested.lean`

The docstring of `logOf_powOf` (line 158) also asserts the uniqueness that is `eq_powOf_iff`; the comments "Layer 5: the cycle lemma, plane trees and forests" and "Layer 7: tree series" carry other titles than the README's "the cycle lemma and plane trees" and "tree series and forest counts".

## Previous findings

The previous report (of `4610b53`) had no finding. Its remarks at this head:

- C01 — repaired: the description's bullet for this roadmap now ends "New supplier: DirectedMatrixTreeAndBEST (§§1.2, 2.1)."
- C02 — repaired: `bijOn_forestEdges` has the target `(⊤ : SimpleGraph V).rootedForests R`, and the contract reads "7.4 uses Tau Ceti's `SimpleGraph.rootedForests`"; the *Needs:* line of 7.4 was not brought along (C01 here).
- C03 — not repaired: line 497 still reads `simpa [coeff_one_lagrangeSolution] using …`, and the warning is printed at this head (R01 here).
- C04 — not repaired, untouched text (C02 here).
- C05 — not repaired, untouched text (C03 here).
- N01 — repaired: no hidden marker remains; Drmota and Comtet are no longer cited; Pitman is cited by "(10.1) and (10.3)" with the page "of the author's online version".
- N02 — not repaired, untouched text (N01 here).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 7.4 `bijOn_forestEdges`, on Tau Ceti's `SimpleGraph.rootedForests` | `V = ∅`; `R = ∅`, `V ≠ ∅`; `V = {1,2,3}`, `R = {1,3}`; `R = V` | one `p`, target `{∅}`; both sides empty; parent of `2` is `1` or `3`, edge sets `{12}`, `{23}`; `p ≡ none`, target `{∅}` | holds | none |
| The copy of 7.3 against Tau Ceti's declaration on `⊤` | all `V`, `R`, in Lean | `ext F; simp [copy]` proves the two Finsets equal: both are the acyclic `F ⊆ edgeFinset` with every vertex joined to exactly one vertex of `R` | equal | none |
| 7.5 forest polynomial (source line changed) | `V = {1,2,3}`, `R = {1}`; `R = {1,2}` | star and two paths: `x₁² + x₁x₂ + x₁x₃ = x₁(x₁+x₂+x₃)`; `3 → 1`, `3 → 2`: `x₁ + x₂ = (x₁+x₂)σ⁰` | holds | none |
| 7.5 sum over root sets of size `k` (Pitman's second formula) | `n = 3`, `k = 1, 2`, `x = 1` | `9 = C(2,0)·3²`; `6 = C(2,1)·3` | holds | none |

The rows for the untouched statements stand as in the previous review, of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | DirectedMatrixTreeAndBEST 1.2 | yes, on `main` and at this head | yes: arborescences converging to a root | realised by `TauCeti.IsArborescence` |
| 7.4 | LaplacianSpectraAndSpanningTrees 2.1 | yes, on `main` | yes: `rootedForests G R`, acyclic edge sets with every vertex joined to exactly one vertex of `R` | realised by Tau Ceti `SimpleGraph.rootedForests`, on which the Lean statement now stands |
| 7.5 | DirectedMatrixTreeAndBEST 2.1 | yes, on `main` and at this head | yes: principal minors of the out-degree Laplacian | only the source line of 7.5 changed |

- Source locators checked against the text: Pitman's preprint at the author's page (the forest volume formula, line 6237, and the identity for root sets of size `k` after it, line 6244) supports both statements for which 7.5 cites him, in the same order as the cited (10.1) and (10.3); the preprint numbers them (417) and (419), so the cited numbers and page 209 were not confirmed.
- Library declarations opened at the pin: Tau Ceti `SimpleGraph.rootedForests`, `SimpleGraph.spanningTrees`, `SimpleGraph.mem_rootedForests` (`TauCeti/Combinatorics/SimpleGraph/RootedForest.lean`).
- Elaboration: `Suggested.lean` exit 0, 65 `sorry` warnings and the warning of R01. `#check @bijOn_forestEdges`: binders `{V} [Fintype V] [DecidableEq V] (R : Finset V)`, target `↑(⊤.rootedForests R)`, as README 7.4 states it. One-tactic probe on it (`rfl`, `simp`, `simp` with the definitions unfolded, `decide`): does not close.
- Dependency check: `depcheck: 66 roadmaps, 233 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Record: no heading and no declaration removed since `4610b53`; 7 layers kept. Fingerprints: 5.2 and Layer 7 recorded as strengthened, the other units as editorial; the 24 lines change source lines, contract lines and References only, and no unit is unclassified.
- Outside the folders of the pull request: no change.
- The pull request's text: the bullet for this roadmap agrees with the head (sections 7.4–7.6, the word expansion of 5.2, the new supplier); "Where a page or section of a second source was not checked against the text, it is left out or the References say so" agrees with the removal of the Drmota and Comtet locators.
- Filed text: none found.

Overlap check: read RandomMappingsAndFunctionalGraphs, FiniteOperatorCalculus (open), BellPolynomialsAndRiordanArrays, ExponentialFormulaAndLabelledStructures, DirectedMatrixTreeAndBEST (main); nothing shared; the diff adds no object.

Source independence: changed passages only; 2 passages compared with 1 source (Pitman's preprint against the source line and References entry of 7.5), none shared; largest share Stanley EC2, unreadable; the diff adds, removes and reorders no layer, so contents were not compared.

Research link: the forest polynomial and the counts by numbers of children are Stanley EC2 §5.3 and Pitman's forest volume formula (Pitman 2006), which Pitman uses for random forests and the additive coalescent; the README's sources and Pitman's preprint. RandomMappingsAndFunctionalGraphs uses 7.2 and 7.3.

Scope: mainstream mathematics — the additions are in Stanley, *Enumerative Combinatorics* 2 (Cambridge University Press, as the README gives it; not read), Pitman, *Combinatorial Stochastic Processes* (Springer LNM 1875, 2006; author's preprint read) and Gessel, *J. Combin. Theory Ser. A* 144 (2016; arXiv version read). None is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Pitman, (10.1) and (10.3), p. 209 of the author's online version (7.5, References): the address the README gives is on a host that could not be shown to be the author's page and was not read; the published book is paywalled. The two statements were read in the author's preprint, whose numbering differs.
- Stanley EC2, §5.3: Propositions 5.3.1 and 5.3.2, Theorem 5.3.4, Corollary 5.3.5, (5.40), (5.46), (5.47) (7.4, 7.5, 7.6): no legal copy found; neither edition was read.
- Pitman, (1.56), p. 29 (7.6), and journal pages 243–244 of Gessel: only the preprint and the arXiv version were read.
- The Axiom repository named under *Prior formalization*: not opened.

Automatic checks set aside as false positives: the check that every backticked name of the roadmap's own is declared in the Lean file flagged a Mathlib lemma on the finiteness of substitution sums whose name ends in a prime, which exists at the pin (`Mathlib/RingTheory/PowerSeries/Substitution.lean`) and is pinned by `#check`.

## Source issues

- none

## For the human reviewers

- **Not tested.** Stanley EC2 carries 7.4–7.6 (and the largest share of the README's locators) and could not be read in either edition: its numbers, pages, wording and arrangement were not compared.
- **Licence.** The README (*Prior formalization*) names AxiomMath/EnumerativeCombinatorics (stated Apache-2.0, commit 21382f1) as prior work for 7.4–7.6; the repository was not opened, so the new declarations were not compared with it.
- **Licence.** The References entry for Pitman gives an address on `bibserver.berkeley.edu` as "the author's online version"; that the host is the author's own could not be established, and the text there was not read.
