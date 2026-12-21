# Review of ArithmeticTensorPrices (pull request #7134 at 4279a1f)
**Verdict:** needs changes

**Summary.** The previous supplier finding remains: ArithmeticTensorPrices is on main but consumes SpectralPointsOfPlacedTensors, which is not on main. The rewritten description resolves the previous correction by naming the fingerprint record; the files are unchanged. There are no small corrections and two carried format notes, neither blocking. The inherited merge-order question remains for the human reviewers.

## R01 (P2) — ArithmeticTensorPrices still consumes a supplier that is absent from main.

A roadmap on main must have its roadmap suppliers available on main. In `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, the needs of 3.4, line 293, still include “SpectralPointsOfPlacedTensors 1.2 (flattening ranks of labels)”; further supplier citations occur at lines 324, 332, 345, 366 and 374. The supplier is absent from both active and completed roadmaps on main at c1c913c5 and from this head. Its open pull request #6836 has §1.2 “Labels and wires”, including the flattening-rank formula, and §6.1 “Wire systems, supplies and the upper price”. The dependency check therefore still reports the upward edge. Rewriting the description does not repair it.

The smallest repair remains to merge this pull request after SpectralPointsOfPlacedTensors reaches main. The edge predates this change; duplicating that supplier here is not a repair.

## N01 — The mesh notation can be read as a quotient group.

In `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, the Check of 1.5, line 121, and the Layer 1 Examples, line 126, write (ℤ/17) × 3ℤ. Writing (1/17)ℤ × 3ℤ would identify the intended subgroup of ℝ² unambiguously. Carried from the previous review; untouched text.

## N02 — The trimming example would be clearer as a change of threshold.

In `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, line 452, “With b = 0 every row is dropped” tests a threshold outside the hypothesis |R| ≤ 2^b. “With the threshold a_i ≤ P in place of a_i ≤ P + b” would express the intended negative control. Carried from the previous review; untouched text.

## Previous findings

- R01 — not repaired: README line 293 still cites SpectralPointsOfPlacedTensors 1.2; the supplier remains absent from main at c1c913c5. Repeated as R01.
- C01 — repaired: the description now explicitly names `goals/fingerprint-changes/closed-roadmap-references.toml` and its editorial records for EllipticSystemsAndElasticity 4.4 and TimeHarmonicScattering 1.2.
- N01 and N02 — unchanged; carried above without escalation.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Description's softmax distinction, README 8.1 and line 916 | c = (0,0), w = 1, β = ln 2 | soft₁(c) = log₂(1+1) = 1; softMaximum = ln 2/ln 2 = 1; vector softmax = (1/2,1/2) | distinction holds | none |
| 3.4, supplier citation touched by R01 | binary label on two parties; Z = I₂, G = E = 0; p = 2, b = 0, q = 1 | flattening = I₂; rank Z = 2; 3.3(b) lower bound = 2 | numerical case holds; supplier absent on main | R01 |
| 1.5 mesh notation, N01 | Γ = (1/17)ℤ × 3ℤ; Y = (0,1) | Γ* = 17ℤ × (1/3)ℤ; distance(Y,Γ) = 1 > 4/8; (0,1/3)·Y = 1/3 | intended mesh holds | N01 |
| 6.2 trimming example, N02 | P = 1; three entries 1/4; a = 2 | total = 3/4 > 1/2; 3 > 2⁰; 2 ≤ 1 + log₂ 3 | b = 0 inadmissible; valid b keeps all rows | N02 |

Untouched-statement rows otherwise stand as in the previous review, of `4279a1f`.

- Change: 0 lines since 4279a1f; only the title and description are reconsidered. No section, target, source, heading or Lean declaration changed.
- Source locators: 0 new; all fifteen seeded targets are unchanged and retain the previous review's treatment.
- Library definition opened: `TauCeti.softMaximum`, `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean:51`, at the pin.
- Supplier passages reopened: SpectralPointsOfPlacedTensors §§1.2 and 6.1 at #6836; absence on main independently confirmed.
- Description: its ArithmeticTensorPrices substitution matches the diff exactly; the other nine table entries match their textual diffs; the added fingerprint record contains exactly the two named editorial entries. No Lean file changes or unauthorized outside changes.
- Elaboration and targeted build: `lake env lean` and `lake build TauCetiRoadmap.ArithmeticTensorPrices.Suggested` both exit 0, with ten sorry warnings only. Section check: 0 findings. Dependency check: one upward edge, R01.
- Automatic text and supplier-gap checks: no substantive failure beyond R01; the rerun also flags nine expressly included roadmap folders, set aside below.
- Filed text: none found.

Overlap check: the previous audit of ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, BilinearComplexityAndBorderRank, LowRankRandomizedAndTensorApproximation and GlobalFields stands for unchanged objects. Soft maxima on real vectors belong to Tau Ceti; their extension belongs here; widths of sets belong to SpectralPointsOfPlacedTensors, width functions here. No ownership changes in this re-review.

depcheck output:

    UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#515) at README lines [293, 324, 332, 345, 366, 374]
    depcheck: 66 roadmaps, 234 edges, 1 problem(s)

section check output:

    sections: 0 finding(s) against 2c403a8d8899 (CYCLE, UNRESOLVED and HELD block)

Source independence: changed passages only: 0 source passages compared; the rewritten PR text describes edits and checks and introduces no source-based mathematical statement. Largest share remains ATG, 10 of 19 locator sentences as recorded previously; arrangement not reconsidered because no layer changed.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings); Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). Rests on the README and on ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for ATG, ACT and OAI26lib (OpenAI mathematics collection, unrefereed, read in the cache). Field: number theory and tensor rank, mathematics. The pull request's author matches no cited author. This change adds no section, target or source.

## Not verifiable

- Ban93, Weil1974, Cassels1967 remain uncertified; no changed passage depends on them.
- The description's historical, repository-wide check runs were not independently reproduced for the other nine roadmaps; their folder reviews are separate.

Automatic checks set aside as false positives: the check of changes outside the roadmap folder flags the other nine roadmap folders expressly included in this pull request, each with its own review; these are authorized parts of the pull request, not supplier additions.

## Source issues

- none

## For the human reviewers

- Merge order: main's ArithmeticTensorPrices cites SpectralPointsOfPlacedTensors (README lines 293–658 and others), which is still an open pull request. Whether this one-sentence cleanup may merge before that supplier is yours to decide; the change does not create the edge.
