# Review of FatouComponentsOfRationalMaps (pull request #7280 at 89e4dea)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the accepted review of `61292a5`, and the title and description remain consistent with its two README corrections. No findings, small corrections or format notes remain. Nothing new requires a human decision beyond final approval.

## Previous findings

- none: the review of `61292a5` had no findings, small corrections or format notes.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §0.1 critical-point count, part of the corrections counted in the description | `f(z) = 1/z³`, with `0 ↔ ∞` | `e(0) = e(∞) = 3`; sum `2 + 2 = 4`; bound `2·3 − 2 = 4` | agrees | none |
| §5.1 rotation-number Check, the other correction counted in the description | `t = √2`, `t′ = √2 + 1`, `A(w) = iw` | Both conjugacy sides equal `i exp(2πi√2)w`; `t′ − t = 1 ∈ ℤ` | agrees | none |
| Description: this folder has two small corrections; 22 roadmap files and six Lean files change overall | Compare merge base `4d6c8b4` with head | This folder: one README, 11 insertions, four deletions; two passages; zero changed headings or Lean declarations. Overall: 22 roadmap files, six Lean files | agrees | none |

The rows for untouched statements stand as in the previous review, of `61292a5`.

- Incremental diff: zero changed folder lines; library pins unchanged; `metadata.toml` retains `core = true`.
- Source locators checked anew: zero; no seeded target or source-bearing passage changed.
- Pinned declarations reopened: `FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`, `TauCeti/Analysis/Complex/RiemannSurface/Differential/Canonical/Degree.lean`, line 110; `FiniteHolomorphicMap.ofMDifferentiable`, `TauCeti/Analysis/Complex/RiemannSurface/Degree.lean`, line 497.
- Fingerprints: the two records are unchanged; §0.1 is strengthened and §5.1 editorial. The latter changes the argument of a Check, not its claim. Both classifications are read as recorded.
- Automatic checks: all passed, including the targeted build, dependency, section and supplier-gap checks; no failed check was set aside.
- Independent reruns: `depcheck: 167 roadmaps, 1133 edges, 0 problem(s)`; `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` exits successfully with 14 `sorry` warnings and no other diagnostics; no Lean statement changed.
- PR text and outside changes: no contradiction or material omission for this folder; all 22 roadmap files belong to the named folders, and the only other PR change is its authorized fingerprint record. Filed text: none found.

Overlap check: the unchanged ownership assessment from `61292a5` stands for QuasiconformalDeformationsOfRationalMaps, PlanarQuasiconformalMaps, ConformalMapping and BlochLandauAndSchottky; no new object or citation is introduced. Critical-point multisets belong to ArithmeticDynamics §0.31, their count to Tau Ceti, and Siegel-disc rotation numbers to this roadmap. The overlap listing reports no dropped cited id or conflicting shared-folder change.

Source independence: changed passages only — zero roadmap passages changed, so zero passages were compared with sources this round. Milnor, *Dynamics in One Complex Variable*, retains the largest share; no layer changed, so arrangement was not compared again.

Research link: Layers 3 and 5 supply the classification of periodic Fatou components and Baker's lemma that McMullen–Sullivan (1998) and Zakeri (2002) use for Sullivan's no-wandering-domains theorem, which QuasiconformalDeformationsOfRationalMaps consumes; this rests on the README and its references.

Scope: mainstream mathematics — Milnor, *Dynamics in One Complex Variable*, 3rd ed., Annals of Mathematics Studies 160, Princeton University Press, 2006, and McMullen–Sullivan, Adv. Math. 135 (1998), 351–395; both verified on the publisher's and journal records. The change adds no section, target or source, and no source author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's historical claim that this roadmap was repaired but not re-reviewed when #7223 merged: that pull request's review history was not read.
- Source locators were not reopened: no source-bearing passage changed in this incremental review.

## Source issues

- none

## For the human reviewers

- none
