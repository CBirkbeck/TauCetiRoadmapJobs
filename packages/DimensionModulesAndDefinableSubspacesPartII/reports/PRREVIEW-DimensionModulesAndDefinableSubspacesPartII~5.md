# Review of DimensionModulesAndDefinableSubspacesPartII (pull request #7646 at efb7ff3)
**Verdict:** accepted

**Summary.** Accepted: the deletions leave the retained theorems and their prerequisites intact, and the previous repairs still hold. There is one small correction to the pull-request description and no findings or format notes. The checks pass; no additional question remains for human reviewers.

## C01 — The description omits the removal of the measured-system comparison and comparison Checks.

A reader of the description cannot see the scope reduction since the previous reviewed head. In `TauCetiRoadmap/DimensionModulesAndDefinableSubspacesPartII/README.md`, §10.5 now ends at line 248 without §10.6, §12.4 retains only its dyadic and elementary subquotient Checks, and §13.1 no longer compares one-sided functionals. The direct supplier contracts now name only DimensionModulesAndDefinableSubspaces and RealisationOfMatrixRankFunctionals.

Add a sentence to the description: “This revision removes §10.6, comparing the two completions, and the finite-mass, closed-system and one-sided-functional comparison Checks; ContinuousRankLatticesAndFiltrations and LatticeSystemsWithRealScalingAndPlaces are no longer direct suppliers.” The retained sections are not renumbered.

## Previous findings

- R01 — repaired: §13.2(a), line 473, still restricts the substitution criterion to box formulas and label-increasing substitutions; both output matrices are identities.
- C01 — repaired: the opening `roadmap-summary` block still says “subquotients of positive real length”, matching §§12.3–12.4.
- C02 — repaired: the rewritten `roadmap-summary` block makes no claim that negative values or absence of endpoints are new generalizations.

## Verified sound

Incremental re-review of 71 changed lines since `da570eb`. No target, source or Lean declaration was added. The folder is new to main, so removing its unpublished comparison does not remove a recorded item on main. No remaining target uses §10.6, the removed Checks or their deleted supplier contracts.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §10.5 after comparison removal | Field calculus of 𝔽₂; identity into values shifted by 5 per coordinate | Values 0,1 become 5,6; differences 1=1; distances 1=1; extension fixes both objects | Universal property needs no measured-system comparison | none |
| §12.4 and revised Layer 12 examples | Subgroups above 2(ℤ/4)^ι; arities 0,1,2 | Total subgroup counts 1,3,15; member counts 1,2,5 match 𝔽₂-subspaces; normalized value sets {0}, {0,1}, {0,1,2} | Finite complete examples remain valid | none |
| §12.4 and revised Layer 12 examples | DVR interval π²O ⊆ A ⊆ O, arity one | Old values −2,−1,0; new values 0,1/2,1; endpoint distance 2=2·1 | Discrete complete example remains valid | none |
| §13.1 and revised Layer 13 examples | Constant row volume C=−1, row counts 0,1,2 | Volumes 0,−1,−2; diagonal law −2=(−1)+(−1); equal-row comparison −1≤−1 | Negative values remain allowed without the removed comparison | none |
| §13.1, labelled-column example | 𝔽₂; row (1,1), labels (0,1); identity from label 0 to 1 | Selected rank 1; identity volumes 0≤1; reversed labels require false 1≤0 | Direction and example unchanged | none |
| Previous R01, §13.2(a) | Boxes over ℚ; θ=(1,1), t=(1,0), x=e₂; then θ=t | First: θx=1≠0=tx; second: θx=tx=0 | Serving and equality agree under the retained restriction | none |

Untouched statements and their adversarial rows stand as in the previous review of `da570eb`.

- Sources: reopened LSABC26 `RM/Completion.lean`, `completion` and `ValuedModule.exists_extension_of_denseRange`; `RM/Subquotient.lean`, `rankModule`; `RM/LogVolume.lean`, `LogVolume` and `PPFormula.hom`: five declaration locators, including the changed contexts of sampled §§10.5 and 12.4.
- Library: opened Mathlib `Topology/UniformSpace/UniformEmbedding.lean`, `uniformContinuous_uniformly_extend` (474) and `uniformly_extend_of_ind` (503), and `Topology/UniformSpace/Cauchy.lean`, `IsClosed.isComplete` (448); the narrowed contracts retain their hypotheses.
- Suppliers: reopened 19 sections of DimensionModulesAndDefinableSubspaces and §1.1 of RealisationOfMatrixRankFunctionals at the heads below; no remaining use requires a removed contract.
- Lean: unchanged file and signatures; direct elaboration and targeted build succeeded with seven `sorry` warnings only. The previous binder and one-tactic checks stand.
- Automatic checks: all supplied checks passed, including targeted build, dependency, section and supplier-gap checks; independently reran the first three successfully. No failure was set aside.
- Change audit: exact requested head; no outside-folder changes; zero fingerprint transitions; `core = true`; no citation to this roadmap's §10.6 found on main or in open roadmap pull requests.
- Filed text: none found.

The following resolves the supplier citations in the changed sections and revised Dependencies paragraphs. Paths are `TauCetiRoadmap/<supplier>/README.md`; grouped ids name each section checked.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 10.1 | DimensionModulesAndDefinableSubspaces §§1.1 and 1.2 | #7645 at 90ecb53 | yes | Calculus laws, pseudometric and continuity |
| 10.2 | DimensionModulesAndDefinableSubspaces §§1.1, 1.2 and 2.1 | #7645 at 90ecb53 | yes | Axioms, metric and strictness |
| 10.3 | DimensionModulesAndDefinableSubspaces §§3.3, 4.1 and 7.3 | #7645 at 90ecb53 | yes | Operations, metric and exact maps |
| 10.4 | DimensionModulesAndDefinableSubspaces §§1.1, 1.3 and 6.1 | #7645 at 90ecb53 | yes | Products and endpoint normalization |
| 10.5 | DimensionModulesAndDefinableSubspaces §§1.2, 3.1, 4.1 and 7.2 | #7645 at 90ecb53 | yes | Continuity, meet distance and reductions |
| 12.1 | DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 3.4 and 4.6 | #7645 at 90ecb53 | yes | Endpoints and mass in each arity |
| 12.2 | DimensionModulesAndDefinableSubspaces §§1.1 and 3.3 | #7645 at 90ecb53 | yes | Composition and congruent matrix operations |
| 12.3 | DimensionModulesAndDefinableSubspaces §§1.1, 2.1, 3.1 and 4.1 | #7645 at 90ecb53 | yes | Inherited calculus and scaled metric |
| 12.4 | DimensionModulesAndDefinableSubspaces §§1.2 and 6.1 | #7645 at 90ecb53 | yes | Completeness and all four dimension-module axioms |
| 12.5 | DimensionModulesAndDefinableSubspaces §7.3 | #7645 at 90ecb53 | yes | Exact maps and their monoid |
| 13.1 | RealisationOfMatrixRankFunctionals §1.1 | #7014 at 88c90c4 | yes | Label-increasing identity and product laws |
| 13.2 | DimensionModulesAndDefinableSubspaces §8.1 | #7645 at 90ecb53 | yes | Formulas and identity-output boxes |
| 13.2 | RealisationOfMatrixRankFunctionals §1.1 | #7014 at 88c90c4 | yes | Label-increasing substitutions |
| 13.3 | DimensionModulesAndDefinableSubspaces §§1.1 and 8.1 | #7645 at 90ecb53 | yes | Calculus axioms and formula operations |
| 13.4 | DimensionModulesAndDefinableSubspaces §§3.2 and 8.1 | #7645 at 90ecb53 | yes | Product criterion and box formulas |
| 13.5 | DimensionModulesAndDefinableSubspaces §§7.3 and 8.1 | #7645 at 90ecb53 | yes | Exact maps and relabelling |
| Checks, Layers 10 and 13 | DimensionModulesAndDefinableSubspaces §§1.2, 4.1, 6.1 and 8.2 | #7645 at 90ecb53 | yes | Dyadic and finite calculi, normalization and formula values |

Dependency-check output:

```text
depcheck: 168 roadmaps, 1163 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 90ecb53); RealisationOfMatrixRankFunctionals (#7014 at 88c90c4)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read DimensionModulesAndDefinableSubspaces, RealisationOfMatrixRankFunctionals, LatticeSystemsAtAPlaceAndIntegralStructures, LogVolumesOfLabelledMatricesAndTheirModels and LogVolumesOfLabelledMatricesAndTheirModelsPartII. The base owns calculi and formulas; RealisationOfMatrixRankFunctionals owns label-increasing matrices; this Part II owns calculus completion, subquotients and general log-volume realization. The other three own place-specific constructions and convex specializations. No surviving consumer requires the deleted comparison.

Source independence: changed passages only — five revised passages (overview, Layer 10 guide, §10.5 attribution, Layer 12 examples and completion ownership) compared with one work, LSABC26, in Completion.lean and Subquotient.lean; no copied expression or reused material. LSABC26 supplies all 20 target source-attribution paragraphs. No layer was added, removed or reordered; the previous arrangement comparison stands.

Research link: LSABC26's README credits Alpöge et al. (2026) and its LogVolume module connects this realization to arithmetic Gaussian geometry. The roadmap's downstream section supplies convex log-volume models. This connection is supported by the source development and the README, not by an independently verified refereed publication.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”), as applied by the maintainers' explicit ruling on this pull request, admits this arithmetic Gaussian geometry development. LSABC26 is an unrefereed Lean repository, not a journal publication. Its named authors and owner differ from CBirkbeck. The field is algebra; native matrices, completions and the named calculus supplier provide the starting objects.

## Not verifiable

- none for this incremental re-review.

## Source issues

- none

## For the human reviewers

- none

