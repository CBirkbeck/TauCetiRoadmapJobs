# Review of DimensionModulesAndDefinableSubspacesPartII (pull request #7646 at 9ef71ce)
**Verdict:** accepted

**Summary.** Accepted: the title and description agree with the unchanged roadmap, and the previous description correction is repaired. There are no findings, small corrections or format notes. The checks pass; no additional question remains for human reviewers before final approval.

## Previous findings

- C01 — repaired: the description now names the omitted §10.6 and comparison Checks, identifies the two removed direct suppliers, and says that retained sections keep their numbering.
- R01 (earlier repair) — repaired: §13.2(a), line 473, still restricts the substitution criterion to box formulas with identity output matrices; a serving substitution then equals the matrix.

## Verified sound

Incremental re-review of 0 changed lines since `efb7ff3`. The title, opening `roadmap-summary` block and description prose match the head: a new roadmap, its retained targets, the omissions, and its two direct roadmap suppliers. No mathematical statement, source, layer or Lean declaration changed.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §13.4(d), cited by the description's realization formula | Over 𝔽₂, U(0)=0, U(1)=𝔽₂; scalar triples (v,a,b)=(1,0,1),(0,1,0),(1,1,0) | Image-plus-box dimensions: 1,0,1. Ranks of columns labelled 1 in (v \| 1): 1,0,1. | Equality in all three instances | none |

Untouched statements and their adversarial rows stand as in the previous review of `efb7ff3`.

- Sources: 0 newly changed source locators; the seeded sample and prior source verification stand.
- Suppliers: RealisationOfMatrixRankFunctionals §1.1 reopened at #7014; its label direction, identity and product laws still supply the cited notion. No changed section requires a new citation table.
- Lean: direct elaboration and targeted build passed with seven `sorry` warnings only; the unchanged declarations retain the previous binder and one-tactic checks.
- Automatic checks: all supplied checks passed, including the targeted build, dependency, section and supplier-gap checks; independently reran the first three successfully. No failure was set aside.
- Change audit: exact requested head; folder unchanged since `efb7ff3`; only its README, Suggested.lean and metadata.toml occur in the PR diff; zero fingerprint transitions; `core = true`.
- Filed text: none found.

Dependency-check output:

```text
depcheck: 168 roadmaps, 1163 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at 90ecb53); RealisationOfMatrixRankFunctionals (#7014 at a68f833)
sections: 0 finding(s) against 6535f59b53e9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read the scopes of DimensionModulesAndDefinableSubspaces, RealisationOfMatrixRankFunctionals, LatticeSystemsAtAPlaceAndIntegralStructures, LogVolumesOfLabelledMatricesAndTheirModels and LogVolumesOfLabelledMatricesAndTheirModelsPartII. The base owns calculi and formulas; RealisationOfMatrixRankFunctionals owns label-increasing matrices; this Part II owns calculus completion, subquotients and general log-volume realization. The other three own place-specific constructions and convex specializations. The previous ownership conclusions stand.

Source independence: changed passages only — 0 roadmap passages changed and 0 new source comparisons required. LSABC26 supplies all 20 target source-attribution paragraphs, as recorded previously. No layer was added, removed or reordered; the previous wording, reuse and arrangement checks stand.

Research link: LSABC26's README credits Alpöge et al. (2026) and its LogVolume module connects this realization to arithmetic Gaussian geometry. The roadmap's downstream section supplies convex log-volume models. This connection is supported by the source development and the README, not by an independently verified refereed publication.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”), as applied by the maintainers' explicit ruling on this pull request, admits this arithmetic Gaussian geometry development. LSABC26 is an unrefereed Lean repository, not a journal publication. Its named authors and owner differ from CBirkbeck. The field is algebra; native matrices, completions and the named calculus supplier provide the starting objects.

## Not verifiable

- none for this incremental re-review.

## Source issues

- none

## For the human reviewers

- none
