# Review of ThetaChainsOnDefiniteUnitaryGroups (pull request #6707 at d76762b)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaChainsOnDefiniteUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `2eed295`. In the opening of 3.3 the change replaces a gloss of the continuity property of ThetaKernelsForUnitaryDualPairs §4.4a as continuity of the orbit maps into `L²`, which is not that property, with property (5) as §4.4a states it: the theta function of `ω(g, h)φ` depends continuously on `(g, h)`. I checked this against §4.4a, along with the ten supplier citations of 3.3, the pull request's text and the build, and found no finding and no small correction. Accepted, with one non-blocking format note on untouched text carried over from the previous review; nothing new is left for a human beyond two standing facts at the end.

## N01 — Untouched text: ImaginaryQuadraticClassNumber §3.1 is still cited under its former label H3.1 in three places

In the README of this folder, the route of 2.6 (line 1057), the Layer 2 Dependencies (line 1552) and the supplier contract under "From TauCetiRoadmap.ImaginaryQuadraticClassNumber" (line 2528) cite "H3.1", while the `*Needs:*` line of 2.6 (line 1097) cites §3.1. All of them resolve, because the supplier's Conventions map H3.1 to §3.1. Still, a reader meets two ids for one section. Writing §3.1 in the three places, in a separate pull request, would make them agree.

## Verified sound

| Statement | Instances tried | Values computed (this README / the cited text) | Result |
|---|---|---|---|
| 3.3, opening: the gloss of the continuity property of §4.4a (the changed lines) | §4.4a, Characterisation, property (5), at this head and on main | 3.3: theta function of `ω(g,h)φ` continuous in `(g,h)` at every point; §4.4a (5): `(g,h) ↦ Σ_ξ (ρ(w)ω′(g,h)φ)(ξ)` continuous for every `φ`, `w` | agree |
| The same gloss against the Check "the role of (5)" of §4.4a | `c` a discontinuous character of `𝔸_E^1`, trivial on `E^1` and on the split `E_v^1`; twist `(c∘det h)·ω` | theta function at a `w` with `θ ≠ 0` equals `c(det h)·θ(w)`, discontinuous: (5) excludes the twist, as the new gloss says | consistent |
| Old gloss (continuity of orbit maps into `L²`) against the new one, as hypotheses of uniqueness | `ω′ = c·ω` with `c` a function on the group | `L²`: `c = ⟨ω′φ, ωφ⟩/‖φ‖²` is continuous; theta form: `c` is a quotient of theta values near a point where they do not vanish | both force `c` continuous; the result is unchanged |
| `ω` itself satisfies (5) | `φ` Schwartz, `w ∈ 𝕎(𝔸)` | `ρ(w)ω(g,h)φ` is Schwartz and varies continuously in `(g,h)`, so the lattice sum is continuous | holds |
| The characterisation's hypothesis `dim V, dim W ≥ 1` for the pair of step `j` | `j = 1`; 2.1 ranks `k ≥ m + 3`, `m ≥ 2` | `dim X_0 = N_0 = k ≥ 5` (`k` even, so `≥ 6`), `dim X_1 = k + t + 1 ≥ 8` | holds |
| 3.3 split law beside §4.4a (4) (the clause next to the change, unchanged) | `χ_V = χ_W = μ_j(ξ)`, `V = X_{j−1}^∨` | §4.4a: `χ̃(det_V g)χ̃(det h)` with `det_V g = det(g)^{−1}`; 3.3: `μ̃(det g)^{−1}μ̃(det h)` | agree |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.3 | ThetaKernelsForUnitaryDualPairs §4.4a | yes | yes | Characterisation, properties (1)–(5); (5) is the continuity of the theta function that the new gloss states; this pull request does not change §4.4a |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §2.5 | yes | yes | (f) the Weil representation of the homomorphism pair with the split law; its own gloss of the continuity is still the `L²` form, which characterises the same `ω` (table above) |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §0.1 | yes | yes | "Definite dual pairs"; unchanged |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §0.2 | yes | yes | "Splitting data"; unchanged |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §0.3 | yes | yes | "The Weil representation of a definite pair, test vectors and lattice vectors"; unchanged |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §1.2 | yes | yes | "The class-set formula and the lift of algebraic modular forms"; unchanged |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §1.7 | yes | yes | "The kernel as a Fock pairing"; unchanged |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §1.8 | yes | yes | "The theta line of a self-dual lattice"; unchanged |
| 3.3 | ThetaLiftsForDefiniteUnitaryGroups §2.2 | yes | yes | "Split places: Satake parameters and Hecke equivariance"; unchanged |
| 3.3 | AdelicAlgebraicGroups §4.2 | yes | yes | strong approximation for simply connected absolutely almost simple `G` with noncompact `G_S` (Rapinchuk, Thm 2.3); `SU` at a split place qualifies |

- Previous review (of the same folder in another pull request's head): no finding. Its N01 (the H3.1 label) holds at this head on untouched text and is N01 above. Its N02 (topical source lines) and its question on 3.7 do not apply: this head, which is `main`'s text, has neither passage.
- Source locators checked against the text: none. The changed lines carry no source locator. 3.3 is the one sampled target the change touches, and its sources (Shimura, Kashiwara–Vergne, Howe, [FormalProof]) are in untouched text.
- Cross-roadmap citations resolved: the ten of the `*Needs:*` line of 3.3, at this head (§4.4a also on `main`); same wording at the head of the other open pull request that carries this correction, which does not conflict in this folder.
- Library declarations opened: none; the change names none.
- Automatic checks: all passed (the only note was the full `import Mathlib`, which is never a remark). Dependency check: `depcheck: 38 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gave no message. The file is unchanged and declares nothing, and its docstring still names the four headlines as not statable, so there is no signature to compare and no declaration to probe.
- Record: no layer, heading or item removed, renumbered or retitled; the two layers of the README at the merge base are kept with their subjects. No supplier added or dropped; no gap.
- Overlap check: read ThetaChainsAndFrobeniusPrimeSums, SeesawForThetaChains, GluedTargetAndDivisionInequality, LocalGainOfThetaChains, RowTowerAndRallisIdentities, CongruenceModulesOfThetaLifts. Nothing is shared: SeesawForThetaChains and LocalGainOfThetaChains give the chain to this roadmap, and the change adds no object. No open pull request drops an id this README cites.
- The pull request's text: the description's line "property (5) of ThetaKernelsForUnitaryDualPairs §4.4a in ThetaChainsOnDefiniteUnitaryGroups 3.3" and "No section is added, renumbered or relabelled" match this folder's change. The description has no summary block.
- Source independence: changed passages only; 1 passage of prose changed, compared with its one cited text (ThetaKernelsForUnitaryDualPairs §4.4a, a roadmap of this project). It repeats that roadmap's own gloss and no external source's wording. Largest share [FormalProof] (52 bracketed citations, 78 file locators). Arrangement not compared: the change adds, removes and reorders no layer.
- Research link: the step operator of 3.3 and the chain lift are steps of Alpöge's formal proof of GRH for Dirichlet L-functions (2026; README summary and `Announcement`), built on Gross's algebraic modular forms (1999), theta correspondence for compact pairs (Kashiwara–Vergne 1978; Howe) and Shimura's CM theta functions. This rests on the README.

## Not verifiable

- none for the changed lines. The source origins of 3.3 (Shimura, Kashiwara–Vergne, Howe, [FormalProof]) lie in untouched text and were not read in this round.

## Source issues

- none

## For the human reviewers

- Standing, not changed by this pull request: the source with the largest share of locators, [FormalProof], is a Lean formalisation announced in 2026 (`Announcement`), not a refereed publication.
- Standing, not changed by this pull request: [FormalProof] states no licence; the README cites its file paths and declaration names only.
