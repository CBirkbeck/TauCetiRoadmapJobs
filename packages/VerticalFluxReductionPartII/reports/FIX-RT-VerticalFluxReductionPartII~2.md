# FIX-RT-VerticalFluxReductionPartII~2: repair of red-team round 2

Both reviews of round 2 (pass a and pass b, at head 4463964) accept the roadmap with no finding (no R or F item) and no small correction (no C item). They give three format notes: pass a N01, pass b N01 and pass b N02. Two are applied as asked. The third is disputed, and has its own section below. No review raised a finding, so this report has no finding sections. Their "For the human reviewers" sections were read and nothing was changed because of them.

## Format notes applied

- **RT-VerticalFluxReductionPartII~2a/N01** (the nested roadmap named without its folder): applied. In the comparison paragraph of `## Scope and ownership`, "SlopesOfHermitianVectorBundles §3.1" became "RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §3.1". Verified: on content main, the roadmap is the folder `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles`, and no top-level folder has that name. Its heading `### 3.1 Harder–Narasimhan steps` (README line 383 there) states that E_{≥θ} is the largest maximiser of g_θ(V) = deĝ_n(Ē_V) − θ·dim V and that θ ↦ E_{≥θ} is non-increasing. That is the statement the comparison names. Other roadmaps on main already cite it in this form (for example "…/SlopesOfHermitianVectorBundles §2.1"), and the filed "Known sources" paragraph gives the same form. This was the only mention in the README; `Suggested.lean`, the unit and `sources.toml` do not name it.
- **RT-VerticalFluxReductionPartII~2b/N01** (the mesh assumption is on p. 329): applied, together with the same locator in two other places. In the extraction of OAI26TSF, §12.1.1 opens at line 16329, under the marker of page 328, whose running head (line 16315) reads "328". The assumption on maximising pairs at the mesh points of step 1/e_9, with p = B + (1 − t)m and q = B + D − (1 + t)m, is at lines 16383–16385. Those lines come after the marker of page 329 (line 16363), whose running head (line 16364) reads "… 329". Changed: the comparison paragraph of 5.19 now reads "§12.1.1 (p. 328)" → "§12.1.1 (pp. 328–329)". The same repair was made at the References entry of OAI26TSF ("§§12.1 and 12.1.1 (p. 328)" → "(pp. 328–329)") and at the `locator` of OAI26TSF in `sources.toml` ("§12.1 and §12.1.1 (p. 328)" → "(pp. 328–329)"). The page also appears in the `where` field of the 5.19 entry of `design/plan.json`. That field was left alone, because this round may change the plan only by removing a `gaps` entry.

## RT-VerticalFluxReductionPartII~2b/N02 (format note) — disputed

The note says the package's `metadata.toml` has `topic = "math.RA"`, while GlobalAndLocalRegisters and InterpolationAtRetainedPlaces have `math.NT`. It asks for the family's topic to be used here "if one topic is meant for the family".

The family has no single topic. On the board, the package metadata of the roadmaps this one cites give several: ExtractionOfGaussianFlags, ObstructionToMixing and ObstructionToMixingPartII have `math.CO`; GlobalAndLocalRegisters, InterpolationAtRetainedPlaces, ObstructionToMixingPartIII and RestrictionSpacesOfStations have `math.NT`; SimultaneousNearMinimizers has `math.MG`. This roadmap is a Part II, and its base VerticalFluxReduction has `topic = "math.RA"` in its package (board package pull request head 9405f48b). The package report chose `math.RA` to match that base, which still holds. VerticalFluxReductionPartIII's package has `math.NT`, so the two neighbours of this Part disagree with each other as well.

The brief says to choose the topic by what the roadmap builds. This roadmap builds scores, charges and potentials on lattices of subobjects of length categories, supermodular optimisation over those lattices, comparator sweeps and signed shift systems. That is algebra on modular lattices, which is the reading `math.RA` gives. `math.RA` and `math.NT` are both core topics, so `core = true` is right either way, and nothing depends on the choice. `metadata.toml` is unchanged.

## Checks

- **Elaboration**: `lake env lean packages/VerticalFluxReductionPartII/Suggested.lean`, run from the content checkout, exited with code 0 and printed nothing. `Suggested.lean` is unchanged. It still declares nothing: it has the module docstring, one import (`Mathlib.Analysis.Real.Hyperreal`) and an empty namespace. Because there is no declaration, no `#check @name` comparison was needed.
- **Dependency check**: `depcheck: 169 roadmaps, 968 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- **Section check**: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); InterpolationAtRetainedPlaces (#9373 at 88480e4); ActivationOfProjectedProductsPartII (#8982 at 493e61a); ObstructionToMixing (#9253 at b5de37a); ObstructionToMixingPartII (#9331 at d9348c3); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); RestrictionSpacesOfStations (#9131 at cbeab32); SimultaneousFeasibilityOfPrices (#8975 at b287ea0); SimultaneousNearMinimizers (#9204 at bb345ef)` and `sections: 0 finding(s) against 41ded93226f8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- **Manifest**: `sources check` on `packages/VerticalFluxReductionPartII/sources.toml` reports 0 problems.
- **Citation leads**: `roadmaps resolve` on the edited README gives the same 9 leads as before the edit. All of them are board-only suppliers or the unit §4.5, which the package adds. The nested citation of SlopesOfHermitianVectorBundles produces no new lead.

## Adversarial pass on the changed text

The round changed only locators. No statement, hypothesis, definition or Check changed.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 5.19 comparison: where OAI26TSF assumes the mesh optimisers | page markers and running heads around §12.1.1 | §12.1.1 opens at extraction line 16329, on page 328 (head "328", line 16315); the mesh assumption is at lines 16383–16385, after the marker of page 329 at 16363 (head "329", line 16364); §12.2 is on page 330 (marker at 16412) | "p. 328" alone does not cover the assumption; pp. 328–329 does | locator widened in three places |
| Scope comparison with SlopesOfHermitianVectorBundles §3.1 | the folder on content main; the heading and its statement | the folder is nested under RiemannHypothesisForDirichletLFunctions; `### 3.1` states that E_{≥θ} is the largest maximiser of deĝ_n − θ·dim and that it is non-increasing in θ; its Check ℤ ⊕ (ℤ, e^(−c)\|·\|) gives ℚ², ℚe₂, 0 for θ ≤ 0, 0 < θ ≤ c, θ > c, which is non-increasing | the comparison as written is true | the path is now named |

## For the maintainer

- No name that other roadmaps cite has changed. No section id, Lean name, supplier citation or *Needs:* line changed, and the supplier unit (GraphConnectivityAndFlows §4.5) and `additions.json` are unchanged.
- `design/plan.json` still cites "OAI26TSF §12.1.1 (p. 328)" in the `where` field of 5.19. This round may not edit that field. The README and the manifest give pp. 328–329.
- Ownership against open pull requests was not checked again: the edits add no construction.

## Filed text

None touched. The two locator edits affect no numbered filed section: the manuscript comparison and the References are not filed statements. The Scope comparison now names RiemannHypothesisForDirichletLFunctions/SlopesOfHermitianVectorBundles §3.1, the form the filed "Known sources" paragraph uses.
