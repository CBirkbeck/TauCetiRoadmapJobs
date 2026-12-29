# Review of RelativeFarguesFontaine (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since `ff00df2`, and no blocking finding remains. The current title and description accurately describe its citation changes. Two earlier small corrections remain in text this pull request does not change; there are no format notes or questions for human decision. Fingerprint classifications could not be verified because the head conflicts with the branch it merges into.

## C01 — Untouched text: README.md §§6.5, 6.15, 6.16 and the DerivedModuleAlgebra contract cite undeclared names

The pointers still send readers searching for declarations that do not exist. In `TauCetiRoadmap/RelativeFarguesFontaine/README.md`, these are `AInf.linear_module_patching` (line 1976), `BKF.reconstruct` (lines 2284 and 2316), `AInf.punctured_spectrum_triviality` and `AInf.analytic_vector_bundle_extension` (line 2320), and `DerivedDeRham.perfectInverseSystemEffectivity` (line 2682). Searches of the supplier Lean files and both pinned libraries find no declarations of those names.

In a separate pull request, cite the existing units by title: AInfCohomology §AI.2.1, *Linear module patching across a principal divisor* and *Kedlaya triviality on the punctured spectrum*; §AI.2.3, *Analytic reconstruction of a finite free BKF module* and *Finite free A_inf modules and bundles on punctured analytic Y*; and DerivedModuleAlgebra §1.E.1, *Effectivity of compatible perfect systems*. The present pull request leaves these passages untouched.

## C02 — Untouched text: README.md §6.10 and the Tau Ceti contract give the wrong completeness lemma name

The reference cannot be followed at the pin. `TauCetiRoadmap/RelativeFarguesFontaine/README.md`, lines 2175 and 2664, names `IsAdicComplete.of_le_of_pow_le`; the actual declaration is `IsAdicComplete.of_pow_le_of_pow_le`, in `TauCeti/RingTheory/AdicCompletion/Pow.lean`, line 77. Its two power-containment hypotheses give the comparison used here, alongside `IsAdicComplete.pow` at line 109. Correct the name in a separate pull request; neither passage is changed by this one.

## Previous findings

The review of `ff00df2` had no findings. Its two small corrections remain nonblocking:

- C01 — not repaired: the undeclared supplier names remain at README lines 1976, 2284, 2316, 2320 and 2682; the corresponding supplier units still exist under titles.
- C02 — not repaired: README lines 2175 and 2664 still say `IsAdicComplete.of_le_of_pow_le`; the pin declares `IsAdicComplete.of_pow_le_of_pow_le`.

## Verified sound

| statement | instances tried | roadmap side (computed) | comparison side (computed) | result | change |
|---|---|---|---|---|---|
| §6.15 specified-lattice recovery, described by the PR's citation-replacement sentence | Geometric point; `T=ℤ_p²`; `B⁺=B⁺_dR`; `Ξ=ξB⁺⊕B⁺` | `B⁺²/Ξ≅C`; dimension 1; lattice gives `O(−1)⊕O` | AInfCohomology §AI.2.3 recovers `Ξ` itself; replacing it by the abstractly isomorphic `B⁺²` gives quotient 0 | Marked lattice distinguishes the modifications | none |

The rows for untouched statements stand as in the previous review, of `ff00df2`.

- Change checked: 0 lines since `ff00df2`; against the merge base, 14 README insertions and 14 deletions, with no headings, layers or Lean declarations added, removed or restated; `core = true` remains present.
- Sources and sample: 0 new source locators or changed sampled targets; the settled source and signature checks were not repeated. The one computation above tests the reconstruction cited in the description.
- Supplier evidence reopened: AInfCohomology §§AI.2.1 and AI.2.3, and DerivedModuleAlgebra §1.E.1; library declarations opened: `IsAdicComplete.of_pow_le_of_pow_le` and `IsAdicComplete.pow`, `TauCeti/RingTheory/AdicCompletion/Pow.lean:77,109`.
- Dependency check: `depcheck: 170 roadmaps, 1177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head all passed, including the targeted build and supplier-gap check. Independent `lake env lean` elaboration passed with 14 warnings, all `declaration uses sorry`; 25 declarations remain unchanged.
- PR text: the citation-replacement sentence matches the 14 edited lines; 80 references still name VectorBundlesAndIsocrystals Layer 0. The stated totals, 91 READMEs and 15 Lean files, match the diff; all changed folders are assigned reviews, and the only other file is the named fingerprint record.
- Filed text: none found.

Overlap check: retained the previous ownership audit and reopened the scopes of FarguesFontaineDiamonds, RelativeFarguesFontainePartII, VectorBundlesAndIsocrystals and AInfCohomology. The fixed-field diamond belongs to FarguesFontaineDiamonds; absolute function theory to Part II; coefficient/curve carriers and slope theory to VectorBundlesAndIsocrystals; BKF reconstruction to AInfCohomology. RelativeFarguesFontaine retains the relative comparisons and modifications. No ownership changed; the current overlap evidence lists no dropped cited id or citation requiring an open revision.

Source independence: changed passages only; 0 passages and 0 sources newly compared, since the folder has no changed wording or source citation. The previous count (FS: 43 of 100 source-key lines) stands; arrangement was not compared again because no layer was added, removed or reordered.

Research link: Layers 6–7 (modifications as B⁺_dR-lattices, G-bundle modifications) are inputs to Fargues–Scholze, Geometrization of the local Langlands correspondence, and restate Scholze–Weinstein (2020) Lectures 12 and 19 and Kedlaya–Liu (2015) §8.9 in relative form; rests on the README's sources and SW pp. 103–105, 178–180.

Scope: mainstream mathematics — arithmetic geometry; Scholze–Weinstein, Annals of Mathematics Studies (Princeton UP, 2020, publisher's page); Fargues–Fontaine, Astérisque 406 (2018, SMF page); Kedlaya–Liu, Astérisque (arXiv record: to appear); Fargues–Scholze (arXiv record: accepted version). No cited work is by the pull request's author; Tau Ceti has adic spaces and Witt vectors.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the head conflicts with the branch it merges into, so no merge-based fingerprint report could be made; the record's kinds were not assessed.
- The earlier review's unverified journal-volume details for Fargues–Scholze and Kedlaya–Liu remain outside this zero-change re-review; their publisher pages were not reopened.

## Source issues

- none

## For the human reviewers

- none
