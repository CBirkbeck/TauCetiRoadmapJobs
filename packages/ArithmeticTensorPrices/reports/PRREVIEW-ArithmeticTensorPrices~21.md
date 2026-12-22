# Review of ArithmeticTensorPrices (pull request #7134 at 82b40e5)
**Verdict:** needs changes

**Summary.** The one finding of the previous review remains: ArithmeticTensorPrices is on main and consumes SpectralPointsOfPlacedTensors, which is not on main. The folder is unchanged since the head last reviewed, and the title and description agree with this head. There are no small corrections and two carried format notes, neither blocking. The inherited merge-order question remains for the human reviewers.

## R01 (P2) — ArithmeticTensorPrices still consumes a supplier that is absent from main.

A roadmap on main may name as suppliers only roadmaps that are on main, so an implementer who schedules 3.4 from its needs finds a section that main does not have. In `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, the needs of 3.4, line 293, still read “SpectralPointsOfPlacedTensors 1.2 (flattening ranks of labels)”, and further citations of that roadmap stand at lines 324, 332, 345, 366 and 374. SpectralPointsOfPlacedTensors is in neither the active nor the completed roadmaps of main at d6212b7; it is the open pull request #6836 (head ccb2323), whose README has “1.2 Labels and wires” and “6.1 Wire systems, supplies and the upper price”. The dependency check reports the edge as upward.

This pull request does not create the edge: main's text has it, and the one sentence changed here is not among those lines. The smallest repair is unchanged from the previous review: no change of text, and a merge after SpectralPointsOfPlacedTensors reaches main. Restating the cited sections here would plan an open roadmap a second time and is not a repair.

## N01 — The mesh notation can be read as a quotient group.

In `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, the Check of 1.5, line 121, and the Layer 1 Examples, line 126, write (ℤ/17) × 3ℤ. Writing (1/17)ℤ × 3ℤ would name the intended subgroup of ℝ² unambiguously. Carried; untouched text.

## N02 — The trimming example would be clearer as a change of threshold.

In `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, line 452, “With b = 0 every row is dropped” uses a threshold outside the hypothesis |R| ≤ 2^b. “With the threshold a_i ≤ P in place of a_i ≤ P + b” would state the intended negative control. Carried; untouched text.

## Previous findings

- R01 — not repaired: README line 293 still reads “SpectralPointsOfPlacedTensors 1.2 (flattening ranks of labels)”; that roadmap is absent from main at d6212b7 and open as #6836. Written again as R01.
- N01 and N02 — unchanged (lines 121, 126 and 452); carried above as format notes.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Scope sentence changed by the pull request (line 916) against 8.1 | c = (0, 0), w = 1 | soft maximum log₂(2⁰ + 2⁰) = 1; `TauCeti.softMaximum` at ln 2: ln 2 / ln 2 = 1; vector softmax (1/2, 1/2) | a number against a vector: the distinction holds | none |
| 3.4, whose supplier citation R01 concerns | binary label on two parties, Z = I₂, G = E = 0; p = 2, b = 0, q = 1 | flattening of Z = I₂, rank 2; lower bound of 3.3(b) = 2 | the numerical case holds; the supplier is absent from main | R01 |
| 1.5 mesh (N01) | Γ = (1/17)ℤ × 3ℤ, Y = (0, 1) | Γ* = 17ℤ × (1/3)ℤ; distance(Y, Γ) = 1 > 1/2; (0, 1/3)·Y = 1/3 | the intended mesh holds | N01 |
| 6.2 trimming example (N02) | P = 1, three entries 1/4, a = 2 | total 3/4 > 1/2; 3 > 2⁰; 2 ≤ 1 + log₂ 3 | b = 0 is inadmissible; an admissible b keeps all rows | N02 |

The rows for untouched statements stand as in the previous review, of `4279a1f`.

- Change: 0 lines in the folder since 4279a1f; against main, one sentence of Scope and ownership (line 916). No section, target, source, heading or Lean declaration changed; `metadata.toml` has `core = true`.
- Source locators: 0 new; the fifteen sampled targets are unchanged and keep the earlier treatment.
- Library declaration opened: `TauCeti.softMaximum`, `TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean`, at the pin.
- Cross-roadmap citations resolved: SpectralPointsOfPlacedTensors §§1.2 and 6.1 at #6836 (ccb2323), absent from main; StructuredBlockOperators, named by the changed sentence, is the open pull request #260, whose README states softmax on finite matrices (its lines 29, 68, 168).
- Description against the head: its eleven table rows match the eleven README diffs (12 files, 36 insertions, 73 deletions, with the record file); the record file holds exactly the three editorial entries the description names (EllipticSystemsAndElasticity 1.2 and 4.4, TimeHarmonicScattering 1.2); no Lean file changes. No sentence contradicted.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticTensorPrices/Suggested.lean` exits 0 with ten `sorry` warnings and nothing else. Section check: 0 findings. Dependency check: one upward edge (R01). Fingerprints: no unit of this folder changes.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, GlobalFields; nothing shared beyond what the previous audit settled (soft maxima on real vectors: Tau Ceti; their extension: this roadmap; widths of sets of sites: SpectralPointsOfPlacedTensors; width functions: this roadmap). The four open pull requests that also change this roadmap (#5447, #7654, #7719, #7833) merge cleanly with this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (changed sentence) | StructuredBlockOperators (no section, a remark, not a need) | open pull request #260 | yes: softmax and row normalisation on finite matrices | not a supplier citation |

Dependency check output:

    UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#520) at README lines [293, 324, 332, 345, 366, 374]
    depcheck: 81 roadmaps, 300 edges, 1 problem(s)

Section check output:

    sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)

Source independence: changed passages only: 0 passages compared with 0 sources, since no passage changed since 4279a1f and the one sentence changed against main states no source's mathematics; largest share ATG, 10 of 19 locator sentences as recorded before; contents not compared again, no layer added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings); Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026). Rests on the README and on ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for ATG, ACT and OAI26lib (OpenAI mathematics collection, unrefereed, read in the cache). Field: number theory and tensor rank, mathematics. The pull request's author matches no cited author. This change adds no section, target or source.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are cited by locator only (uncertified); no changed passage rests on them.
- The description's repository-wide check runs for the other ten roadmaps were not reproduced; each of those folders has its own review.

## Source issues

- none

## For the human reviewers

- Merge order: main's ArithmeticTensorPrices cites SpectralPointsOfPlacedTensors (README lines 293, 324, 332, 345, 366, 374), still the open pull request #6836. Whether this one-sentence cleanup may merge before that supplier is yours to decide; the change does not create the edge.
