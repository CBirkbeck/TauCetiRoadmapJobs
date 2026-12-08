# Review of GenericQuantumGroupTensorCategories (pull request #4750 at 4cf915f)

**Verdict:** accepted

**Summary.** Accepted: no finding, no small correction and no format note. This is an incremental re-review of the 2 lines changed since `e6bd923`: the only change removes a trailing blank in the supplier contract for RepresentationTheory/SemisimpleAlgebras, and the description now labels the older build result as historical, so both remarks of the previous report are repaired. The point left for the human reviewers is unchanged: Jantzen, Lusztig and Kassel could not be read.

## Previous findings

The previous report (of `e6bd923`) had no finding (no R01); its small correction and format note, at this head:

- C01 — repaired: the description now reads "historical head `919e04ccbfd2adc0efd368de5a91493a6cd5bc5c` [CI] passed", and its last paragraph says the CI of this head is pending.
- N01 — repaired: "coefficient consequence is proved here." (supplier contract for RepresentationTheory/SemisimpleAlgebras, line 302) ends at the full stop.

The repair changed no mathematics and introduced no new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 simultaneous density for a finite family of pairwise nonisomorphic split simples (the "consequence proved here" of the changed supplier contract) | `A₁`: `V(0)`, `V(1)`; two isomorphic copies; non-split `ℂ` over `ℝ[i]` | image in `End V(0)⊕End V(1)` has dimension `1+4=5`, five independent coefficients `1,a,b,c,d`; isomorphic pair: diagonal image, dimension `d²` not `2d²`; non-split: image dimension 2, not 4 | true as stated; "pairwise nonisomorphic" and "split" are both needed and both stated | none |

The rows for the untouched statements stand as in the previous review, of `e6bd923`.

- The diff: one line of the README, a trailing blank removed (line 302); `Suggested.lean` and every statement are byte-for-byte as the previous review read them. Changes outside the folder: none.
- Seeded sample: none of the six sampled sections (0.1, 0.2, 1.1, 1.2, 2.1, 2.2) contains a changed passage; the change adds or alters no source locator. The README flags no locator as unverified.
- Cross-roadmap citation resolved for the changed passage: RepresentationTheory/SemisimpleAlgebras Layer 3 on main ("the double-centralizer (density) theorem": the module-internal surjection `R → End_D M` and the Jacobson–Chevalley corollaries for one simple module), which agrees with the contract: the general refinement there, the finite-family consequence in 2.1 here. No cross-roadmap citation and no Lean name of the README is unresolved.
- Library declarations opened at the pin (cited by 2.1 beside the changed contract): `jacobson_density` and `Module.Finite.toModuleEnd_moduleEnd_surjective`, both in `Mathlib/RingTheory/SimpleModule/Basic.lean`.
- Dependency check: `depcheck: 48 roadmaps, 180 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap stands directly after QuantumGroupsAtRootsOfUnity in the merge order.
- Automatic checks at this head: all passed (the bare `import Mathlib` is a note about form only).
- Elaboration of `TauCetiRoadmap/GenericQuantumGroupTensorCategories/Suggested.lean`: no error, no warning. The file declares nothing, so there is no signature to compare with `#check` and no one-tactic probe to run; the headline theorems (0.1, 2.1, 2.2) remain not statable at the pins and named in the module docstring, as in the previous review.
- The pull request's text: read against this head. The title, the suppliers, the dependency block, the note on HopfBraidingAndDoubles and the last follow-up paragraph ("this source revision is README whitespace only") agree with the folder's change; no sentence is contradicted.
- Overlap check: read HopfBraidingAndDoubles, QuantumGroupsAtRootsOfUnity and RepresentationTheory/SemisimpleAlgebras for the changed passage; the diff adds no object, and the other closest roadmaps (QuasiHopfAlgebrasAndTwists, ConcreteFusionCategories, NonsymmetricTannakaReconstruction, TensorFibreFunctorsAndReconstruction, PivotalSpherical, PresentationsOfMonoidalCategories, KacMoodyPartII) stand as read in the earlier reviews; shared: coend reconstruction and the R-form of a braided fiber functor are owned by NonsymmetricTannakaReconstruction (cited); the completed R-matrix, ribbon structure and generic semisimplicity by QuantumGroupsAtRootsOfUnity (cited); the double-centralizer theorem by RepresentationTheory/SemisimpleAlgebras (cited); `O_q` of a general datum, its decomposition and comodule equivalence are owned here only.

Source independence: changed passages only; 1 changed passage (a trailing blank removed, no word changed), so no passage was put beside a source text this round; largest share EGNO, 13 of 13 claim-level locators, and contents compared with EGNO: independent, both as in the earlier reviews (the diff adds, removes and reorders no layer). Jantzen, Lusztig and Kassel could not be read.

Research link: Layer 2 is the quantum function algebra of Etingof–Gelaki–Nikshych–Ostrik 2015 (Definition 5.8.5) with the coquasitriangular structure of their Definition 8.3.19, extended to arbitrary fields and reductive data, on the generic representation theory of Lusztig 1993 and Jantzen 1996 as the README cites them; rests on the README and on EGNO as read in an earlier review.

## Not verifiable

- Kassel, *Quantum Groups*, Proposition XV.2.2, pp. 371–372; Jantzen, *Lectures on Quantum Groups*, Introduction pp. 2–3 and Chapters 5, 7, 8, 8A; Lusztig, *Introduction to Quantum Groups*, Chapter 4 and 24.1.6: no legal open copy was found (earlier review); they stand in the References only, and no changed passage rests on them.
- HopfBraidingAndDoubles and QuantumGroupsAtRootsOfUnity were not reopened from a checkout this round: the change does not touch what the README takes from them.

## Source issues

- none

(No source was reopened this round; the three EGNO items of an earlier review stand as recorded there.)

## For the human reviewers

- **Not tested.** Jantzen, Lusztig and Kassel could not be read; wording and arrangement were compared with EGNO only (earlier review), which carries all 13 claim-level locators of the README.
- **Licence.** EGNO and its corrections were read from the first author's own page (the publisher-permitted final version); the README's References give the corrections' URL there.
