# Review of Poincare3D (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `cb36662`. The one changed line adds "MinimalSurfaces §6.3b (for 9.5)" to the Dependencies paragraph of Layer 9; the folder is identical to the head the previous review read. §6.3b exists on main and at this head and states the branched minimal immersions that 9.5 uses, the paragraph now covers every external item of the *Needs* lines of 9.1–9.6, and the locators of 9.5 (Morgan–Tian, Lemmas 18.10 and 18.11) were read again in the source. Accepted: no finding, no small correction and no format note; the build and the dependency check pass, the description's row on this roadmap is true at the head, and nothing is left for a human to decide.

## Previous findings

- The previous report (at `56298b1`) had no finding, no small correction and no format note. This head changes nothing in the folder since then.
- The format note of the review before it stays repaired: the paragraph reads "Layer 1; AlgebraicTopology based-loop inputs; DifferentialGeometry smoothing; Riemannian area calculus; PDE/GMT weak compactness; MinimalSurfaces §6.3b (for 9.5)." (README line 1146).

## Verified sound

**Adversarial table.** The diff changes no statement. The rows cover the changed Dependencies paragraph, the statement it cites (9.5) against the supplier section and the source, and the unchanged headline theorems.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 9 Dependencies (changed line) against the *Needs* lines of 9.1–9.6 | union of external items of the six *Needs* lines (README lines 956, 987, 1028, 1063, 1098, 1133) | AlgebraicTopology 8.11a; DifferentialGeometry Whitney; RiemannianGeometry area; GMT Layers 1–2; PDE §§1.4, 1.6; MinimalSurfaces §6.3b only in 9.5; local 1.1 | every item has an entry; "(for 9.5)" exact, 9.6 reaches §6.3b only through 9.5 | none |
| 9.5 inequality `A′ ≤ −4π − (ρ/2)A`, embedded slice | `S²×S¹`, slice of radius `r` under Ricci flow: `r² = r₀² − 2t`, `R = 2/r²`, `Ric(n,n) = 0`, `ρ = R` | `A = 4πr²`, `A′ = −8π`; right side `−4π − (1/r²)·4πr² = −8π` | equality: constant `−4π` and factor `1/2` both sharp | none |
| 9.5 inequality, branched sphere | `z ↦ z²` onto the same slice; branch points `0, ∞` | area `8πr²`, `A′ = −(2/r²)·8πr² = −16π`; right side `−4π − 8π = −12π` | `−16π ≤ −12π`; branch points only strengthen it | none |
| 9.5 inequality, "any scalar lower bound ρ" | `ρ = 0 ≤ R` and `ρ = −1` on the same slice | right side `−4π` and `−4π + 2πr²`; left side `−8π` | holds: lowering ρ weakens the bound, as monotonicity in ρ requires | none |
| 9.5 against §6.3b's range `m ≥ 3` | closed `M` with `π₂ ≠ 0`, by dimension | dim 1: `π₂(S¹) = 0`; dim 2: `S²`, `ℝP²` (9.5's own surface clause); dim ≥ 3: §6.3b with `Σ = ℂP¹`, connected, no boundary | each case covered by exactly one definition | none |
| 9.5 locators, Morgan–Tian Lemmas 18.10, 18.11 | arXiv v2 text (MT06 lines 17655–17660, 17718–17723, 17740–17762) | 18.10: compact, `π₂ ≠ 0`, positive `e₀`, attained by a branched minimal sphere not nullhomotopic; 18.11 and Claim 18.12: `−4π − ½R_min·W₂` | hypotheses and conclusions match the README; the README's ρ is the source's `R_min` or any smaller number | none |
| Headlines 13.1, 14.1, 15.1, 15.2 (unchanged) | `ℝP³`, `S²×S¹`, `ℝ³`, the empty type | `π₁ = ℤ/2`, `ℤ` excluded by `SimplyConnectedSpace`; `ℝ³` by `CompactSpace`; empty excluded by simple connectedness, admitted by 14.1 (empty atlas) | elaborated types equal the README statements; no binder lost | none |

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 9 Dependencies (for 9.5) | MinimalSurfaces §6.3b | yes: "6.3b Branched minimal immersions of Riemann surfaces", on main and at this head (its README line 1428) | yes: nonconstant weakly conformal harmonic maps of a connected Riemann surface without boundary into a Riemannian `m`-manifold, `m ≥ 3`, with branch set `{du = 0}` | this pull request only appends "2.1 and the Examples of MS8 (Checks only)" to §6.3b's *Needs* line; its statement is unchanged |

- The change is one line of the README; `Suggested.lean` is unchanged. Headings, the 15 layers and all items equal the merge base. Outside the folder only this pull request's own roadmap folders change.
- Seeded sample: of the fifteen sampled targets only 9.5 lies in text the change affects; its two locators were read in the source (table). The others (2.4, 4.1, 4.2, 5.2, 6.1, 9.1, 9.3, 9.4, 10.1, 10.2, 11.1, 14.1, 14.2, 15.2) are untouched and unaffected. The README flags no locator as unverified.
- Source locators checked against the text: 3 (Lemma 18.10, Lemma 18.11, Claim 18.12). Cross-roadmap citations resolved: 1 (MinimalSurfaces §6.3b, on main and at this head).
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings only (lines 37, 48, 69, 75); `nonempty_homeomorph_sphere_three` (line 58) is proved from 13.1 and 14.1. The five elaborated types were compared with the README statements.
- The two names the citation resolver does not find, `SimplyConnectedSpace.nonempty_homeomorph_sphere_three` and `SimplyConnectedSpace.nonempty_sdiffeomorph_sphere_three`, are `proof_wanted` statements of Mathlib, which declare nothing; the README says so. Untouched text.
- Dependency check: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line. MinimalSurfaces is on main and already supplied 9.5 there, so the change adds no edge. All automatic checks passed.
- Pull request text: the Poincare3D row ("The Dependencies paragraph of Layer 9 names MinimalSurfaces §6.3b for 9.5, as the *Needs* line of 9.5 does") and "Nothing here changes what a target states" are true of this folder at the head. No section, headline or supplier is added or removed here. The meta pull request that marks core roadmaps also changes this folder; the heads merge cleanly and the description says so.
- Outside this folder, for the review of MinimalSurfaces: its Downstream consumers paragraph still opens "No roadmap on main consumes this sub-roadmap", although Poincare3D 9.5 on main cites its §6.3b.
- Downstream use: not required for a review of a change; the statements 9.5 feeds (9.6, the extinction of Layer 11) are untouched.

Overlap check: read MinimalSurfacesInThreeManifolds, DiffeomorphismGroupsOfThreeManifolds, MeanCurvatureFlowDictionary (open) and SingularRicciFlows, RicciFlow, RiemannianGeometry (main). Branched minimal immersions: owner MinimalSurfaces §6.3b. Filling area, discs under `π₂ = 0` and least sphere area: owner Poincare3D 9.2, 9.3, 9.5, which MinimalSurfacesInThreeManifolds cites by section (its §§3.1, 4.2, 4.3) and generalizes, and SingularRicciFlows cites. Nothing else shared.

Source independence: changed passages only. The changed line is a list of supplier sections and has no source wording. The statement it cites, 9.5, was compared with Morgan–Tian Lemmas 18.10–18.11 and Claim 18.12 (1 passage, 1 source): formulas shared, no wording. Largest share of the locators: Morgan–Tian. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap carries out Perelman's proof of the Poincaré conjecture (preprints 2002–03) as Morgan and Tian (2007) write it; 9.5, which the changed line cites, is their Lemmas 18.10–18.11, the `π₂` step of finite extinction. Rests on the README's summary and references and on Morgan–Tian Chapter 18 as read.

Scope: mainstream mathematics — Morgan and Tian, *Ricci Flow and the Poincaré Conjecture*, Clay Mathematics Monographs 3 (AMS and Clay Mathematics Institute, 2007), states every headline target; the series, volume and publishers were read on the published text's own cover; Perelman's arXiv preprints are taken up by that monograph and by Kleiner–Lott, Geometry & Topology 12 (2008).

## Not verifiable

- Nothing the change touches. Hildebrandt (1969), cited in untouched 9.3, is paywalled and cited by its locator alone.

## Source issues

- none

## For the human reviewers

- none
