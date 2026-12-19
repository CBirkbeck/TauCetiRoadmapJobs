# Review of EffectiveCountsOfNumberFieldsAndClassGroupTorsion (pull request #7301 at 475656a)
**Verdict:** accepted

**Summary.** Accepted: no finding. The folder is unchanged since the previous review; this round read the pull request's title and description against the head, and every mathematical sentence of them agrees with the README and `Suggested.lean`: the summary block now carries the factor e^(Σ η_l) and the hypothesis η ≥ 0. One format note remains (the sentence on dependencies names no roadmap), not blocking. The three points for the human reviewers stand as before: the ground of scope, the licence of the source the Lean is shaped after, and that the headline count assumes the proposition 𝒮.

## N01 — The description's sentence on dependencies names no roadmap

"Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." announces a list and gives none, and the next sentence says roadmaps on main "are cited by name" without naming one. The four suppliers, all on main, are ArithmeticStatisticsPartI §0.7, ArithmeticStatisticsPartV §3.9, ArithmeticGaloisDuality §R02.3.1 and ArithmeticStatisticsPartIV §3.1 (the last for a convention only); naming them there would let a reader see the supply without opening the README.

## Previous findings

- The previous report had no finding (no R-numbered remark); its two non-blocking remarks are accounted for here.
- C01 — repaired: the summary block now reads "bounds the rigid rational points of height ≤ H, those with no η-small first-order deformation (η ≥ 0), by a tower constant times e^(H/σ(s))·e^(Ση_l)", as 6.3 states.
- N01 — not repaired: "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." still lists nothing; written again above as N01.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| description, summary block: rigid-point bound, against 6.3 and `finite_and_ncard_rigidPoints_le` | ι = ∅, C = ∅, H = 0; y = 0 ∈ ℚ¹ with η < 0 | one point against T₄(σ(s+26))·1·1 ≥ 1; one point against a bound < 1 once η < −log T₄(σ(s+26)) − H/σ(s) | text has both the factor e^(Σ η_l) and η ≥ 0; agrees with 6.3 | none |
| description, paragraph: grid bound, against 4.1 | k = κ = 1; H < log 2 with U = {0, 1, −1} | roots of cX+d have height ≤ 2H: at most 3e^(4H) ≤ e^(98H) = exp(49·2·H); 3 > e^0.98 ≈ 2.66 | "H ≥ 1" and exp(49·(κ+1)^k·H) as in 4.1 | none |
| description, paragraph: rigid count, against 6.3 | constants and hypotheses read side by side | T₄(σ(s+26))·e^(H/σ(s))·e^(Σ η_l); #ι, g ≤ σ(s); η ≥ 0; H ≥ 0 unstated, and for H < 0 the set is empty | agrees | none |
| description: "Two steps are simplified" | routes of 4.1 and 5.1 | 4.1: counted over ℚ, constant 5 against the kept 49; 5.1: pigeonhole in place of the source's lemma | agrees | none |

The rows of the previous review for the statements of the folder stand as in the previous review, of `475656a`: the folder did not change.

- The description's other sentences checked against the head: the folder holds README.md, Suggested.lean and metadata.toml (with `core = true`); the assumption of 𝒮 in Layers 5 and 6, the Witt-vanishing attribution, the planned second and third parts and the generality sentences each match the README (Conventions, 3.1, Downstream consumers, Scope and ownership). The pull request adds the roadmap, removes nothing, and its title says so.
- "Depends on: none" and the merge-order paragraph: the four suppliers are on main; dependency check `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`.
- Section check: `sections: 0 finding(s)`. The other automatic checks passed at this head. No change outside the folder.
- Elaboration of `Suggested.lean`: two `sorry` warnings (the two headline theorems) and nothing else.
- No section, target, source or supplier citation changed, so no source locator, library declaration or cross-roadmap citation was reopened this round.

Overlap check: read SubspaceTheorem, GlobalFields, NumberFieldArithmetic (completed), DiophantineApproximationAndTranscendence, ExplicitConsequencesOfAbcPartII; nothing shared (as in the previous review; the folder and the overlap facts are unchanged).

Source independence: changed passages only: none changed in the folder, so 0 passages compared this round; the previous review's result stands (26 passages against LSABC26, none copied; largest share LSABC26, 19 of 19 locators; contents compared with LSABC26's file tree: independent).

Research link: the count of rigid points is the step on which the Lean developments of Alpöge et al. with Claude (2026) and its rewriting by Sernau with Claude (2026) rest their bounds for number fields unramified outside m, fields of bounded discriminant, Malle's upper bound and class-group torsion; README consumers section and LSABC26 lines 14, 56 and 118.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets published mathematics, since the Alpöge–Anonymous–Claude release (project 11, ExplicitFieldCounting; unrefereed) carries, in its own form over ℚ, the short-vector dichotomy, grid count and rigid-point count that LSABC26 (lsernau/abc-lean, unrefereed) restates. Field: number theory. No cited author matches the pull request's author. Lowest rung: Mathlib heights, Tau Ceti places.

## Not verifiable

- That the release carries each headline in a form equivalent to the roadmap's: not reopened this round; the previous review read six of its files, not their proofs, and the forms differ.
- The description's sentence on AI assistance (which model ported the package, after how many rounds): nothing in the folder records it.

## Source issues

- none

## For the human reviewers

- Scope: decision 1 was applied because the release (ExplicitFieldCounting/BirationalData.lean, ExpConditionCondition.lean) states the dichotomy and both counts over ℚ for families of integer polynomials; the roadmap's forms are those of the rewriting lsernau/abc-lean.
- Licence: `HasShortFamily`, `GrowthScale`, `rigidPoints`, `logTangentNorm` and both theorems of `Suggested.lean` agree in statement and field order with lsernau/abc-lean (Defs.lean, Scale.lean, RigidPoints.lean, Hypersurface.lean), which is Apache-2.0, copyright Anthropic PBC.
- Layers 5 and 6, and every count the continuation deduces, assume the proposition 𝒮 of 3.1; the README says no roadmap plans its proof (scope section), and I found none that does.
