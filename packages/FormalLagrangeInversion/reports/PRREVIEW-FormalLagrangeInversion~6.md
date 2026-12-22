# Review of FormalLagrangeInversion (pull request #6060 at 2b09c67)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `b831d87`. Both changes are correct: the proof of `isUnit_coe_lagrangeSolution` is now `(by simp [coeff_one_lagrangeSolution])`, and `Suggested.lean` elaborates at the pins with `sorry` as its only warning (65 of them), which repairs the one finding of the previous review; the *Needs:* line of 7.4 now names Tau Ceti's `SimpleGraph.rootedForests`. No finding remains. Two small corrections and one format note, all on untouched text and none blocking, are carried over; the unread locators of Stanley EC2 and Pitman are left to the human reviewers as before.

## C01 — Untouched text: `Suggested.lean`, `eq_powOf_iff` and `powOf_neg_mul_powOf` follow in one step from their neighbours

As the previous reviews recorded: the first (line 165) closes by `rw [← logOf_powOf hf a]; exact (logOf_inj hg (constantCoeff_powOf hf a)).symm`, the second (line 188) by `rw [← powOf_add hf, neg_add_cancel, powOf_zero]`, so neither asks an implementer for anything beyond its neighbours. They would sit with the proved sanity checks, or say in their docstrings which target they are corollaries of.

## C02 — Untouched text: README 5.3 (line 640) and 4.5 (line 487) cite Gessel without the restriction under which he states the result

Gessel's Lemma 4.5.2 assumes the sum is `−k < 0` (Gessel2016 line 1693), while 5.3 is stated for all `k, n ≥ 0`; his Theorem 2.1.1 is over an integral domain containing `ℚ` with `n ≠ 0`, a qualifier 4.1, 4.2 and 4.4 carry and 4.5 does not. Adding "for `k ≥ 1`" and "over an integral domain containing `ℚ`, for `n ≠ 0`; in general by the route below" makes the two citations say what the source proves.

## N01 — Untouched text: one docstring and two section comments of `Suggested.lean`

The docstring of `logOf_powOf` also asserts the uniqueness that is `eq_powOf_iff`; the comments "Layer 5: the cycle lemma, plane trees and forests" (line 530) and "Layer 7: tree series" (line 656) carry other titles than the README's "the cycle lemma and plane trees" and "tree series and forest counts".

## Previous findings

- R01 — repaired: line 497 reads `(by simp [coeff_one_lagrangeSolution])`; the file elaborates with exit 0, 65 `sorry` warnings and no other warning; the statement of `isUnit_coe_lagrangeSolution` is unchanged.

The previous report's other remarks at this head:

- C01 — repaired: the *Needs:* line of 7.4 reads "Tau Ceti `TauCeti.IsArborescence`, `SimpleGraph.spanningTrees`, `SimpleGraph.rootedForests`; Mathlib `Relation.ReflTransGen`, …".
- C02 — not repaired, untouched text (C01 here).
- C03 — not repaired, untouched text (C02 here).
- N01 — not repaired, untouched text (N01 here).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 4.5 `isUnit_coe_lagrangeSolution` (proof changed, statement not) | `φ = 1`; `φ = 1 + X`; zero ring; negative control `φ = 2` over `ℤ` (not a unit, excluded by `u : R⟦X⟧ˣ`) | `f = X`, inverse `X⁻¹`; `f = X + X² + …`, coefficient of `X` is `φ(0) = 1`; everything a unit; `f = 2X`, not a unit of `ℤ⸨X⸩` | holds; the unit hypothesis is needed | none |
| 7.4 `bijOn_forestEdges`, whose *Needs:* line changed | `V = {1,2,3}`, `R = {1,3}`; `R = V` | parent of `2` is `1` or `3`, edge sets `{12}`, `{23}`, the two members of `rootedForests R` on `K₃`; `p ≡ none`, target `{∅}` | holds | none |

The rows for the untouched statements stand as in the previous review, of `b831d87`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | DirectedMatrixTreeAndBEST 1.2 | yes, on `main` and at this head | yes: arborescences converging to a root | realised by `TauCeti.IsArborescence` |
| 7.4 | LaplacianSpectraAndSpanningTrees 2.1 | yes, on `main` | yes: `rootedForests G R`, acyclic edge sets with every vertex joined to exactly one vertex of `R` | realised by Tau Ceti `SimpleGraph.rootedForests`, now named on the line |

- Source locators checked against the text: none in the changed lines (the diff changes no source line); the seeded sample falls in no changed passage.
- Library declarations opened at the pin: Tau Ceti `SimpleGraph.rootedForests` (`TauCeti/Combinatorics/SimpleGraph/RootedForest.lean`), the name the *Needs:* line of 7.4 gains; `Suggested.lean` pins it by `#check`.
- Cross-roadmap citations resolved: 2 (the table above).
- Elaboration: `Suggested.lean` exit 0, 65 `sorry` warnings, no other warning and no error.
- Dependency check: `depcheck: 78 roadmaps, 277 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD block)`.
- Record and fingerprints: no heading and no declaration removed (7 layers kept, 0 retitled); 5.2 and Layer 7 recorded as strengthened, the other units as editorial, none unclassified; the 6 lines change one *Needs:* line of the new section 7.4 and one proof term. Outside the folders of the pull request: no change.
- The pull request's text: the bullet for this roadmap ("§§7.4–7.6 …, and the word expansion of §5.2 as a named theorem. New supplier: DirectedMatrixTreeAndBEST (§§1.2, 2.1)") agrees with the head; "Every new or edited `Suggested.lean` elaborates at the pins" holds for this folder.
- Filed text: none found.

Overlap check: read RandomMappingsAndFunctionalGraphs, FiniteOperatorCalculus (open), BellPolynomialsAndRiordanArrays, ExponentialFormulaAndLabelledStructures, DirectedMatrixTreeAndBEST (main); nothing shared; the diff adds no object.

Source independence: changed passages only; 2 passages compared with 0 sources (a *Needs:* line of declaration names and a proof term, neither with a source counterpart), none shared; largest share Stanley EC2, unreadable; the diff adds, removes and reorders no layer, so contents were not compared.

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
