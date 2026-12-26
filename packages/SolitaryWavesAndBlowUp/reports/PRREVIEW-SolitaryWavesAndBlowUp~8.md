# Review of SolitaryWavesAndBlowUp (pull request #8073 at 2b27fe4)
**Verdict:** scope check

Scope: POSSIBLY OUT OF SCOPE — The additions fail the published-mathematics and personal-mathematics tests: §§6.5–6.6 attribute their new targets to Richard J. Reyes's own repository, owned by the pull-request author, rickyjreyes. No refereed source was established for these general reductions and the arbitrary-measure extension. This concerns the additions, not the accepted roadmap on main. The maintainers' exception for two named formal developments does not cover this repository.

The field is mathematical analysis: metric-space stability, strict subadditivity and an integrated polynomial bound. In `TauCetiRoadmap/SolitaryWavesAndBlowUp/README.md`, lines 1520–1526 and 1545–1547, the sources are Reyes's [OrbitalStabilityCriterion.lean](https://github.com/rickyjreyes/math/blob/b59519cbaa8936bee3f3184973503e2cf151aff9/lean/MathProofs/OrbitalStabilityCriterion.lean) and [VariationalBinding.lean](https://github.com/rickyjreyes/math/blob/b59519cbaa8936bee3f3184973503e2cf151aff9/lean/MathProofs/VariationalBinding.lean). Both citations name personal GitHub code, with no refereed venue identified; the source service could not retrieve their texts. Searches for the theorem names and Reyes with orbital stability/Wave Confinement found no refereed publication supporting the added targets.

For fit, §6.5 links the reductions to §6.1's Cazenave–Lions constrained-minimizer argument; §6.6 names cubic–quintic energies. These identify a mathematical purpose but do not establish published support for the additions as stated. Their lowest rung directly meets pinned Mathlib: `MetricSpace` in `Mathlib/Topology/MetricSpace/Defs.lean`, line 71, and `integral_mono_ae` in `Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`, line 673. The named source author and repository owner match the contributor; neither source is one of the two developments covered by the maintainers' decision. Detailed review stops at scope.

## For the human reviewers

- Do these additions belong in the project despite their stated provenance in the contributor's own code and the absence of established refereed support for the new targets?
