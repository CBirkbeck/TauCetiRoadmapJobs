# Review of DimensionModulesAndDefinableSubspacesPartII (pull request #7646 at da570eb)
**Verdict:** accepted

**Summary.** Accepted: the box-formula restriction repairs the false substitution criterion, with no new defect in its uses. Both previous corrections to the pull-request description are repaired; there are no remaining findings, small corrections or format notes. The checks pass, and the folder is ready for human final approval with no additional question outstanding.

## Previous findings

- R01 — repaired: README §13.2(a), line 497, now restricts the criterion to box formulas and label-increasing substitutions; both output matrices are identities.
- C01 — repaired: the opening `roadmap-summary` block now says “subquotients of positive real length”, matching §12.3 and §12.4.
- C02 — repaired: the `roadmap-summary` block now attributes negative values and absence of endpoints to allowances retained from the source, rather than to generalizations.

## Verified sound

Incremental re-review of two changed lines since `754ae5c`. No section, target, source or Lean declaration was added. For boxes, the serving equation is θx = tx for every x; evaluating on each standard basis vector gives θ = t over every commutative ring. Conversely, equality supplies the serving equation. The separate label-increasing hypothesis remains essential. The uses in §§13.3–13.4 require no stronger criterion.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §13.2(a), repaired criterion | Boxes over ℚ; θ=(1,1), t=(1,0); x=e₂ | θx=1; tx=0; θ≠t | Both serving and equality fail | Correct restriction |
| §13.2(a), converse | Same boxes; θ=t=(1,1); x=(2,3) | θx=5=tx | Equality gives serving | none |
| §13.2(a), labels and degenerate cases | 𝔽₂, labels 0<1; arities 0,1,2 | 2,803 admissible pairs; 231 serving pairs=231 equal pairs; 0 mismatches | Both directions agree, including empty arities | none |
| §13.2(a), zero ring | Arbitrary finite box arities | θ=t=0; θx=0=tx; label condition vacuous | Criterion remains true | none |
| R01 negative control | Non-box outputs p=1, p′=2; θ=1/2, t=1 over ℚ | p′θ=1=tp, but θ≠t; θ=t instead gives 2≠1 | Excluded by repaired hypothesis | none |

Untouched statements and their adversarial rows stand as in the previous review of `754ae5c`.

- Sources: reopened LSABC26 `RM/LogVolume.lean`, `PPFormula.hom` (lines 79–87), and `RM/Definable.lean`, `PPFormula.box` (lines 70–76); checked the changed criterion against both definitions.
- Description: rechecked positive normalization against §12.3 and the attribution against LSABC26 `LogVolume` and `lattice`; title and summary describe this head.
- Suppliers: resolved both external citations of §13.2 at their current open heads, as listed below; no ownership changes arise from the repair.
- Lean: unchanged signatures; independent direct elaboration and targeted build both succeeded, with exactly seven `sorry` warnings and no errors. The previous signature and padding checks stand.
- Automatic checks: every supplied check passed, including targeted build, dependency, section and supplier-gap checks; independently reran the first three successfully. No failure was set aside.
- Change audit: exact requested head, no outside-folder diff, no existing fingerprint changes, and `core = true`; the worktree remains unchanged.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 13.2 | DimensionModulesAndDefinableSubspaces §8.1 | #7645 at 36ba0f3, README lines 799–823 | yes | Box has no equations and identity output, line 807 |
| 13.2 | RealisationOfMatrixRankFunctionals §1.1 | #7014 at dda98bc, README lines 65–87 | yes | Label-increasing condition, products and identity |

Supplier paths are `TauCetiRoadmap/<supplier>/README.md`.

Dependency-check output:

```text
depcheck: 63 roadmaps, 227 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 36ba0f3); ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31); RealisationOfMatrixRankFunctionals (#7014 at dda98bc)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read DimensionModulesAndDefinableSubspaces and RealisationOfMatrixRankFunctionals, and refreshed the scope sections of LatticeSystemsAtAPlaceAndIntegralStructures, LogVolumesOfLabelledMatricesAndTheirModelsPartII and LogVolumesOfLabelledMatricesAndTheirModels. The base owns labelled formulas, RealisationOfMatrixRankFunctionals owns label-increasing matrices, and this Part II owns their log-volume calculus and realization. The other three own place-specific constructions and convex specializations; the repair changes no ownership.

Source independence: changed passages only — one changed README passage compared with one work, LSABC26, across two source files; no copied expression or reused material. The revised summary attribution was also checked. LSABC26 still supplies all 20 target source-attribution paragraphs. No layer was added, removed or reordered; the previous arrangement comparison stands.

Research link: LSABC26's README credits Alpöge et al. (2026) and its LogVolume module connects this realization to arithmetic Gaussian geometry. The roadmap's downstream section supplies convex log-volume models. This connection is supported by the source development and the README, not by an independently verified refereed publication.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”), as applied by the maintainers' explicit ruling on this pull request, admits this arithmetic Gaussian geometry development. LSABC26 is an unrefereed Lean repository, not a journal publication. Its named authors and owner differ from CBirkbeck. The field is algebra; native matrices, completions and the named calculus supplier provide the starting objects.

## Not verifiable

- none for this incremental re-review.

## Source issues

- none

## For the human reviewers

- none
