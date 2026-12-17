# Review of Poincare3D (pull request #7019 at 56298b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `cb36662`. The one changed line adds "MinimalSurfaces §6.3b (for 9.5)" to the Dependencies paragraph of Layer 9. This repairs the format note of the previous review. §6.3b exists on main and at this head, it states the branched minimal immersions that 9.5 uses, and this pull request changes only its *Needs* line, not its statement. The Dependencies paragraph now covers every external item of the *Needs* lines of 9.1–9.6. Accepted: no finding, no small correction and no format note. The build, the dependency check and the description's row on Poincare3D agree with the head, and nothing is left for a human to decide.

## Previous findings

- The previous report (of the earlier pull request, at `f370337`) had no finding.
- Its N01 is repaired. The paragraph now reads "Layer 1; AlgebraicTopology based-loop inputs; DifferentialGeometry smoothing; Riemannian area calculus; PDE/GMT weak compactness; MinimalSurfaces §6.3b (for 9.5)." (README line 1146). The repair introduces no new problem.
- Its C01 asked for a sentence in the description of that earlier pull request, which has since merged. That text is not part of this pull request, which says it leaves out items about the titles and descriptions of merged pull requests. Nothing in this folder is affected.
- Deferred D01 still stands, but it lies outside this folder. The Downstream consumers paragraph of MinimalSurfaces (its README line 2732) still opens by saying that no roadmap on main consumes that sub-roadmap, although Poincare3D 9.5 on main cites its §6.3b. That folder has its own review.

## Verified sound

**Adversarial table.** The diff changes no statement. The rows cover the changed Dependencies paragraph, the statement it cites (9.5) against the supplier section it names, the locators of 9.5, and the headline theorems, which are unchanged.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 9 Dependencies (changed line) against the *Needs* lines of 9.1–9.6 | union of the external items of the six *Needs* lines | AlgebraicTopology 8.11a; DifferentialGeometry Whitney; RiemannianGeometry area; GMT 1–2; PDE §§1.4, 1.6; MinimalSurfaces §6.3b (in 9.5 only, lines 1071, 1073, 1099); local 1.1 | every item now has an entry; "(for 9.5)" is exact, since 9.6 reaches §6.3b only through 9.5 | none |
| 9.5 inequality `A′ ≤ −4π − (ρ/2)A`, embedded slice | `S²×S¹`, sphere radius `r`, Ricci flow: `r² = r₀² − 2t`, `ρ = R = 2/r²`, `Ric(n,n) = 0` | `A = 4πr²`, `A′ = −8π`; right side `−4π − (1/r²)·4πr² = −8π` | holds with equality: the constant `−4π` and the factor `1/2` are both sharp | none |
| 9.5 inequality, branched sphere | `z ↦ z²` onto the same slice, branch points `0, ∞` of order 1 | area `8πr²`; Gauss–Bonnet `∫K = 4π + 2π(1+1) = 8π`; `A′ = −(2/r²)·8πr² = −16π`; right side `−4π − 8π = −12π` | `−16π ≤ −12π`: branch points only strengthen it, as "branch contributions accounted for" says | none |
| 9.5 definitions against §6.3b's range `m ≥ 3` | closed `M` with `π₂ ≠ 0`, by dimension | dim 1: `π₂(S¹) = 0`; dim 2: `S²`, `ℝP²` have `π₂ = ℤ` (9.5's own surface case); dim ≥ 3: §6.3b, with `Σ = ℂP¹` connected and without boundary | every case is covered by exactly one definition | none |
| 9.5 surface case | round `S²`: identity and `z ↦ z²` | identity is conformal and harmonic with no branch point, area `4π`; `z²` has branch set `{0, ∞}`, area `8π`; least nontrivial area is `4π` (area ≥ |deg|·4π) | consistent with "zeros of its differential" | none |
| 9.5 locators, Morgan–Tian Lemmas 18.10–18.11 | Clay edition and arXiv v2 | Clay: Lemma 18.10 p. 424, Lemma 18.11 and Claim 18.12 p. 426; arXiv v2: pp. 407, 408, 409; numbering agrees | hypotheses (compact, `π₂ ≠ 0`) and conclusions match the README | none |
| Headlines 13.1, 14.1, 15.1, 15.2 (unchanged) | `ℝP³`, `S²×S¹`, `ℝ³`, the empty type | `π₁ = ℤ/2`, `ℤ` excluded by `SimplyConnectedSpace`; `ℝ³` excluded by `CompactSpace`; empty excluded by simple connectedness, admitted by 14.1 | elaborated types match the README; no binder lost | none |

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 9 Dependencies (for 9.5) | MinimalSurfaces §6.3b | yes, "6.3b Branched minimal immersions of Riemann surfaces", on main and at this head | yes: nonconstant weakly conformal harmonic maps of a connected Riemann surface without boundary into a Riemannian `m`-manifold, `m ≥ 3`, with branch set and local form `u_z = z^k ψ` | this pull request only appends "2.1 and the Examples of MS8 (Checks only)" to §6.3b's *Needs* line; the statement is unchanged |

- The change is one line of the README. `Suggested.lean` is unchanged. Outside the folder, only this pull request's own roadmap folders change. Headings, layers and items match the merge base (15 layers at both). No Lean declaration is added, removed or restated.
- Seeded sample: every sampled target (1.2, 2.1, 4.1, 4.2, 7.2, 9.1, 9.2, 9.4, 9.6, 10.1, 11.2, 12.1, 14.1, 14.2, 15.1) lies in untouched text that the change does not affect. The README flags no locator as unverified. The affected statement 9.5 has its locators checked in both editions (table).
- Library at the pin: `ContinuousMap.HomotopyEquiv.NonemptyDiffeomorphSphere` in `Mathlib/Geometry/Manifold/PoincareConjecture.lean`, and the `proof_wanted` statements `SimplyConnectedSpace.nonempty_homeomorph_sphere_three` and `SimplyConnectedSpace.nonempty_sdiffeomorph_sphere_three` in Mathlib's `Wanted/Geometry/Manifold/PoincareConjecture.lean`. The citation resolver could not find these two names because a `proof_wanted` declares nothing. The README says exactly that (lines 1688–1693).
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings only (lines 37, 48, 69, 75). `nonempty_homeomorph_sphere_three` is derived from 13.1 and 14.1. Running `#check @` on all five declarations from a separate probe file shows each type equal to its README statement.
- Dependency check: `depcheck: 42 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line. MinimalSurfaces is on main and was already a supplier of 9.5 there, so the change adds no edge. All automatic checks passed.
- Pull request text: the Poincare3D row ("The Dependencies paragraph of Layer 9 names MinimalSurfaces §6.3b for 9.5, as the *Needs* line of 9.5 does") is true at the head. So are "Nothing here changes what a target states" and the "14 changed READMEs", which include this one. No section, headline or supplier is removed or added here.
- Other open pull requests: the meta pull request marking core roadmaps also changes this folder; the two heads merge cleanly, and its copy of the Layer 9 paragraph is main's line.
- Downstream use: not required for a review of a change. The statements that 9.5 feeds (9.6 and the extinction of Layer 11) are untouched.

Overlap check: read SingularRicciFlows, RicciFlow, RiemannianGeometry (on main), DiffeomorphismGroupsOfThreeManifolds and MeanCurvatureFlowDictionary (open). Branched minimal immersions are owned by MinimalSurfaces §6.3b (RiemannianGeometry defers to it for their second variation). Least sphere area is owned by Poincare3D 9.5, which SingularRicciFlows cites. The least-area annuli of DiffeomorphismGroupsOfThreeManifolds §5.2 live in covers of `M`, not between ramps in `M×S¹`, so they are another object. MeanCurvatureFlowDictionary's "§6.3b" is Varifolds' section. Nothing else is shared.

Source independence: changed passages only. The changed line is a list of supplier sections with no source wording. The statement it cites, 9.5, was compared with Morgan–Tian Lemmas 18.10–18.11 and Claim 18.12 (1 passage, 1 source): they share formulas only, no wording. The largest share of source mentions is Morgan–Tian, 32 of about 79 mentions by name. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: the roadmap carries out Perelman's proof of the Poincaré conjecture (preprints 2002–03) as Morgan and Tian (2007) write it. 9.5, the item the changed line cites, is their Lemmas 18.10–18.11, the `π₂` step of finite extinction, and SingularRicciFlows also consumes it. This rests on the README's summary and references and on Morgan–Tian Chapter 18, read in both editions.

Scope: mainstream mathematics — Morgan and Tian, *Ricci Flow and the Poincaré Conjecture*, Clay Mathematics Monographs 3 (AMS and Clay Mathematics Institute, 2007), states every headline target; the series, volume and publishers were read on the published text's own cover; Perelman's arXiv preprints are taken up by that monograph and by Kleiner–Lott, Geometry & Topology 12 (2008).

## Not verifiable

- Nothing the change touches. Hildebrandt (1969), cited in untouched 9.3, is paywalled and settled as cited by its locator alone.

## Source issues

- none

## For the human reviewers

- none
