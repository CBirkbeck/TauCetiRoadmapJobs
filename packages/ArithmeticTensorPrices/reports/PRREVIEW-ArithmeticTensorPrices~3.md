# Review of ArithmeticTensorPrices (pull request #7134 at 78f175a)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 2 changed lines since `5cf9e1b`. The change itself is sound: one clause of the scope paragraph that named ReinforcementLearningConvergence (not on main, its pull request closed) is removed, the sentence that remains is true, no statement, citation or Lean declaration changes, and `Suggested.lean` elaborates. One finding remains, in text the change does not touch: this roadmap is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier, so the dependency check reports an upward edge; nothing in this pull request's text needs to change for it, and it closes when that roadmap merges. Two format notes on untouched text, not blocking; the order of the two merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main and takes SpectralPointsOfPlacedTensors, which is not on main, as a supplier.

A roadmap on main may consume only the pinned libraries and roadmaps on main; until SpectralPointsOfPlacedTensors is there, a reader of main who follows the `*Needs:*` lines of Layers 3–9 and 11 (for instance "SpectralPointsOfPlacedTensors 1.2 (flattening ranks of labels)", line 293; lines 324, 332, 345, 366, 374 and twenty more) finds no such folder. The rule exists so that every section a roadmap on main cites can be opened on main; here the check of supplier direction, run at this head, reports exactly one problem, an upward edge from ArithmeticTensorPrices (on main) to SpectralPointsOfPlacedTensors at README lines 293, 324, 332, 345, 366 and 374, and I confirmed it: `TauCetiRoadmap/SpectralPointsOfPlacedTensors/` does not exist on main (84200f8) or at this head; the roadmap is an open pull request, placed directly before this one in the merge order. The edge is not made by this change: the lines are the same at the merge base, and the pull request's stated subject (roadmaps not on main whose pull requests are closed) does not cover it.

The smallest repair changes no text of this folder: the edge disappears when SpectralPointsOfPlacedTensors reaches main, and this pull request merges after it. The alternative, withdrawing the citations and stating sections 1.1–1.4, 4.1, 4.2, 5.1, 6.1, 6.2, 6.4, 8.1, 9.1 and 9.2 of that roadmap here, would plan an open roadmap a second time and is not asked for.

## N01 — Untouched text: `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, the Check of 1.5 (line 121) and the Layer 1 Examples (line 126) write the mesh as (ℤ/17) × 3ℤ, which reads as the cyclic group of order 17. The subgroup (1/17)ℤ × 3ℤ of ℝ² is meant; its dual is the stated 17ℤ × (1/3)ℤ. For a separate pull request.

## N02 — Untouched text: `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, the Check "The term b is needed" of 6.2 (line 452) says "With b = 0 every row is dropped", but b = 0 is not admissible for three rows (6.2 asks |R| ≤ 2^b). "With the threshold a_i ≤ P in place of a_i ≤ P + b" would say what the example shows. For a separate pull request.

## Verified sound

Previous review (of the pull request that added the roadmap): no findings. Its C01 (7.1, the alphabet Check) is repaired on main: line 481 now takes "for each k separately, the k letters Z_l" and concludes "If the alphabet could depend on k, with its size unbounded". Its C02 is repaired: line 914 now lists tree decompositions and point counts of adelic balls under "Also not treated, and owned by no roadmap". Its N01 and N02 are not repaired and lie in untouched text: N01 and N02 above.

The diff changes no statement; the row is for the statement the changed sentence cites.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Scope paragraph, line 916: softmax on vectors (StructuredBlockOperators) is another object than soft_w of 8.1; soft_w is `TauCeti.softMaximum` at β = (ln 2)/w | c = (2, 0), w = 2; m = 1; w → 0 | soft₂ = 2·log₂(2+1) = 3.170; ln(e^(2β)+1)/β = 2·ln 3/ln 2 = 3.170; softmax(2,0) = (0.881, 0.119), a vector | holds | none |
| 8.1 sampled: locator ACT Section A1 (p. 6), natural logarithms | — | ACT line 264, printed p. 6: w·log Σ e^(a_j/w) for w > 0, soft₀ = max; base 2 here rescales by ln 2 | agrees | none |
| R01: supplier edge to SpectralPointsOfPlacedTensors | main at 84200f8; this head; open heads | folder absent on main and at head; present at the open head with 6.1 "Wire systems, supplies and the upper price" | upward | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope paragraph (line 916) | GeometryOfNumbersAndQuadraticArithmetic 4.4 | yes, main | yes | "Packing, covering and transference"; Banaszczyk Theorem 2.1 |
| Scope paragraph (line 916) | DiophantineApproximationAndTranscendence 0.4 | yes, main | yes | "Dirichlet and Kronecker approximation" |
| Scope paragraph (line 916) | GlobalFields 3.3, 4.2 | yes, main | yes | 3.3 adelic Minkowski lemma and strong approximation; 4.2 has the constant (2/π)^(r₂)·D_K^(1/2) |
| Scope paragraph (line 916) | SpectralPointsOfPlacedTensors 6.1 | open head only | yes | "a number w ≥ 0 is a width of A ⊆ X"; not on main (R01) |
| Scope paragraph (line 916) | StructuredBlockOperators (no section) | open draft head only | yes | rowwise softmax on finite matrices; a remark on a neighbour, not a supplier |

- Source locators checked against the text: 1 (ACT Section A1, p. 6; the sampled target 8.1, the only one the changed passage cites). The other fourteen sampled targets lie in untouched, unaffected text.
- Library declarations opened at the pins: `TauCeti.softMaximum` (TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean, `Real.log (expPartition β x) / β`; scale 0 gives the zero function, which 8.1 does not use), `Finset.log_sum_exp_eq_add_log_sum_exp_sub` (TauCeti/Analysis/SpecialFunctions/Log/SumExp.lean).
- Cross-roadmap citations resolved: 5 in the changed line (table above). ReinforcementLearningConvergence is on neither main nor an open pull request (its pull request is closed); the removed clause was its only mention in the folder.
- Record: 12 layers at the merge base, 12 at the head, no heading or Lean declaration removed, added or restated.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with ten `declaration uses 'sorry'` warnings and nothing else.
- Outside the folder: the pull request's other changes are the nine sibling roadmap folders it names as its own; nothing else.
- Pull request text: the row for this roadmap quotes the old and the new sentence exactly; "none was a supplier, a *Needs:* entry or a Lean declaration" holds for this folder.
- Automatic checks: all pass except the dependency check (R01). The open pin-bump revision that also changes this roadmap merges cleanly with this head.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation, GlobalFields; shared: soft maxima → Tau Ceti `TauCeti.softMaximum` with the extension to −∞ and w = 0 owned here (Part II cites 8.1); widths of sets → SpectralPointsOfPlacedTensors 6.1, width functions → 8.4 here; adelic Minkowski lemma → GlobalFields 3.3, 4.2; nothing owned twice.

depcheck output:

    UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#497) at README lines [293, 324, 332, 345, 366, 374]
    depcheck: 40 roadmaps, 132 edges, 1 problem(s)

Source independence: changed passages only: 1 passage compared with 1 source (ACT, Section A1), none shared; largest share ATG, as counted when the roadmap was added (10 of 19 locator sentences); contents not compared, since the diff adds, removes and reorders no layer.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings); Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). Rests on the README and on ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for ATG, ACT and OAI26lib (OpenAI mathematics collection, unrefereed, read in the cache). Field: number theory and tensor rank, mathematics. The pull request's author matches no cited author. This change adds no section, target or source.

## Not verifiable

- Ban93, Weil1974, Cassels1967: recorded as uncertified, not in the cache; the changed passage does not rest on them.

## Source issues

- none

## For the human reviewers

- Merge order: main's ArithmeticTensorPrices cites SpectralPointsOfPlacedTensors (README lines 293–658 and others), which is still an open pull request. Whether this two-line cleanup may merge before that supplier is yours to decide; the change does not create the edge.
