# Review of ThetaChainsOnDefiniteUnitaryGroups (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaChainsOnDefiniteUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `2eed295`. The change rewrites, in the opening of 3.3, the gloss of the continuity property of ThetaKernelsForUnitaryDualPairs §4.4a: instead of continuity of the orbit maps into `L²`, it now gives property (5) as §4.4a states it (the theta function of `ω(g, h)φ` depends continuously on `(g, h)` at every point). I read the new gloss against §4.4a, resolved the ten supplier citations of 3.3, read the pull request's text against the change, and ran the dependency check and the elaboration; there is no finding and no small correction. Accepted, with one non-blocking format note on untouched text; nothing is left for a human beyond two standing facts at the end.

## N01 — Untouched text: ImaginaryQuadraticClassNumber §3.1 is cited under its former label H3.1 in three places

In the README of this folder, the route of 2.6 (line 1057), the Layer 2 Dependencies (line 1552) and the supplier contract under "From TauCetiRoadmap.ImaginaryQuadraticClassNumber" (line 2528) cite "H3.1", while the `*Needs:*` line of 2.6 (line 1097) cites §3.1. All resolve, since the supplier's Conventions map H3.1 to §3.1, but a reader meets two ids for one section. Writing §3.1 in the three places, in a separate pull request, would make them agree.

## Verified sound

| Statement | Instances tried | Values computed (this README / the cited text) | Result |
|---|---|---|---|
| 3.3, opening: the gloss of the continuity property of §4.4a (the changed lines) | §4.4a, Characterisation, property (5), at this head | 3.3: theta function of `ω(g,h)φ` continuous in `(g,h)` at every point; §4.4a (5): `(g,h) ↦ Σ_ξ (ρ(w)ω′(g,h)φ)(ξ)` continuous for all `φ`, `w` | agree |
| The new gloss against the Check "the role of (5)" of §4.4a | `c : 𝔸_E^1 → ℂ^1` discontinuous, trivial on `E^1` and the split `E_v^1`; twist `(c∘det h)·ω` | theta function of the twist at `w` with `θ(w) ≠ 0` is `c(det h)·θ(w)`: discontinuous, so (5) excludes it | consistent |
| Old gloss (`L²` orbit maps) against the new one, as hypotheses of uniqueness | `ω′ = c·ω`, `c` a function on the group | `L²`: `c = ⟨ω′φ, ωφ⟩/‖φ‖²` continuous; theta form: `c` a quotient of theta values where they do not vanish | both force `c` continuous; no statement of 3.3 changes |
| `ω` itself satisfies (5) | `φ` Schwartz, `w ∈ 𝕎(𝔸)` | `ρ(w)ω(g,h)φ` Schwartz, continuous in `(g,h)` in the Schwartz topology; the sum over `X(F)` is a continuous functional | holds |
| Hypothesis `dim V, dim W ≥ 1` of the characterisation, for the pair of step `j` | `j = 1`; 2.1: `k, m` even, `m ≥ 2`, `m + 3 ≤ k`, `N_j = k + j(t+1)` | `N_0 = k ≥ 6`, `N_1 = k + t + 1 ≥ 8` | holds |
| 3.3 split law beside §4.4a (4) (the clause next to the change, unchanged) | `χ_V = χ_W = μ_j(ξ)`, `V = X_{j−1}^*` | §4.4a last Check: `r·χ̃_W(det g)⁻¹χ̃_V(det h)`, `det g` on `X₁`; 3.3: `r·μ̃(det g)^{−1}μ̃(det h)`, `det g` on `X_{j−1}` | agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | ThetaKernelsForUnitaryDualPairs §4.4a | yes | yes | Characterisation, properties (1)–(5); (5) is the continuity the new gloss states; this pull request does not change §4.4a |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §2.5 | yes | yes | (f): the Weil representation of the homomorphism pair with the split law; its own gloss of the continuity is still the `L²` form, which characterises the same `ω` (table above) |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §0.1 | yes | yes | "Definite dual pairs" |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §0.2 | yes | yes | "Splitting data" |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §0.3 | yes | yes | "The Weil representation of a definite pair, test vectors and lattice vectors" |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §1.2 | yes | yes | "The class-set formula and the lift of algebraic modular forms" |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §1.7 | yes | yes | "The kernel as a Fock pairing" |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §1.8 | yes | yes | "The theta line of a self-dual lattice" |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §2.2 | yes | yes | "Split places: Satake parameters and Hecke equivariance" |
| 3.3 | AdelicAlgebraicGroups §4.2 | yes | yes | "Strong approximation and arithmetic closures": `G(F)G(F_S)` dense for simply connected absolutely almost simple `G` with noncompact `G_S` ([Rapinchuk], Thm 2.3); `SU` at a split place qualifies |

- Previous review (same head): no finding to repair. Its format note on the H3.1 label holds at this head on untouched text and is N01 above.
- Source locators checked against the text: none. The changed lines carry no source locator; of the sampled targets the change touches only 3.3, whose sources (Kashiwara–Vergne, [FormalProof]) stand in untouched text.
- Cross-roadmap citations resolved: the ten of the `*Needs:*` line of 3.3, at this head.
- Library declarations opened: none; the change names none.
- Automatic checks: all passed (the only note is the full `import Mathlib`, never a remark). Dependency check: `depcheck: 39 roadmaps, 144 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gave no message. The file is unchanged and declares nothing (its docstring names the headlines as not statable), so there is no signature to compare and no declaration to probe.
- Record: no layer, heading or item removed, renumbered or retitled; Layers 2 and 3 of the README at the merge base are kept with their subjects. No supplier added or dropped; no gap.
- Overlap check: read ThetaChainsAndFrobeniusPrimeSums, SeesawForThetaChains, GluedTargetAndDivisionInequality, LocalGainOfThetaChains, RowTowerAndRallisIdentities, CongruenceModulesOfThetaLifts; nothing shared: the change adds no object. No open pull request drops an id this README cites; the other open pull request that changes this folder carries the same correction and the description states the order (whichever merges second is rebased on the first).
- The pull request's text: "property (5) of ThetaKernelsForUnitaryDualPairs §4.4a in ThetaChainsOnDefiniteUnitaryGroups 3.3" and "No section is added, renumbered or relabelled" match this folder's change. The description has no summary block.
- Source independence: changed passages only; 1 passage compared with its one cited text (ThetaKernelsForUnitaryDualPairs §4.4a, a roadmap of this project), no external source's wording shared; largest share [FormalProof], not counted again this round; arrangement not compared, since the change adds, removes and reorders no layer.
- Research link: the step operator of 3.3 and the chain lift are steps of Alpöge's formal proof of the Riemann hypothesis for Dirichlet L-functions (2026, `Announcement`), built on Gross's algebraic modular forms (1999) and the theta correspondence for compact pairs (Kashiwara–Vergne 1978). This rests on the README.

## Not verifiable

- none for the changed lines. The sources of 3.3 (Kashiwara–Vergne, settled as uncertified; [FormalProof]) lie in untouched text and were not read in this round.

## Source issues

- none

## For the human reviewers

- Standing, not changed by this pull request: the source with the largest share of locators, [FormalProof], is a Lean formalisation announced in 2026 (`Announcement`), not a refereed publication.
- Standing, not changed by this pull request: [FormalProof] states no licence; the README cites its file paths and declaration names only.
