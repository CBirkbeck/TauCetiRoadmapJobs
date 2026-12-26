# Review of SpinGeometry (pull request #9035 at e8a1c23)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 16 lines of §4.5 changed since `b358030`. Both small corrections of the previous review are repaired, and the three citations the repair adds (the orientation-preserving subgroup, the pinned law that twisting commutes with pullback, and TopologicalKTheory T6.4's homotopy invariance) each state what §4.5 uses. No finding and no small correction; two optional format notes carried from the previous review. The title and description describe this folder's change correctly; nothing is left for a human beyond the final approval.

## N01 — Three circles would test the direction of conjugation

The two-circle swap in the first Check of §4.5 (`TauCetiRoadmap/SpinGeometry/README.md`, line 1509) is its own inverse, so it cannot tell `ε ↦ ε ∘ f⁻¹` from `ε ↦ ε ∘ f`. A cyclic permutation `i ↦ i+1` of three circles sends `(−1,+1,+1)` to `(+1,−1,+1)` under the stated action and to `(+1,+1,−1)` under the other. Optional.

## N02 — The existing lists could record §4.5's inputs and consumer

Layer 4's Dependencies (line 1538) and the Tau Ceti supplier list do not name `TauCeti.Diff`, `Diffeomorph.orientationPreservingSubgroup`, `TauCeti.Diffeotopy` or `TauCeti.OrthonormalFrameLift.twistPullbackEquiv`, and Downstream consumers does not name RicciFlatManifoldsAndSpecialHolonomyDictionary §§5.3 and 6.2. An appended sentence in each would do; §4.5's own Needs line already carries every input, so nothing is missing mathematically.

## Previous findings

The previous report, of `b358030`, had no finding (no R item). Its small corrections and format notes:

- C01 — repaired: the Needs line now reads “G4.4's torsor of lifts; Tau Ceti `TauCeti.OrthonormalFrameLift.twistPullbackEquiv` for twisting compatibility with pullback; TopologicalKTheory §T6.4's homotopy invariance for numerable principal bundles”, and the isotopy route credits both.
- C02 — repaired: “orientation-preserving diffeomorphisms (Tau Ceti `Diffeomorph.orientationPreservingSubgroup` of `TauCeti.Diff`)”; the Needs line names both.
- N01 — not repaired (optional): the Check still uses two circles; written again as N01.
- N02 — not repaired (optional): the lists are unchanged; written again as N02.

The repair introduced no new problem: it changes attributions only, no statement, no Check and no supplier edge (TopologicalKTheory T6.4 was already in Layer 4's Dependencies and in the supplier contract).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §4.5 subgroup, with its new citation | `orientationPreservingSubgroup hn o`, n = ∞; f, h preserving; n = 0 | Type is `Subgroup (TauCeti.Diff I M n)`; carrier: orientation preserved at every x; closed under product, inverse (needs n ≠ 0; smooth n=∞ ≠ 0) | The cited declaration is the stated subgroup of the ambient group; none |
| §4.5 isotopies: twisting commutes with pullback | Cocycles εᵢⱼ (signs), gᵢⱼ; continuous g; pinned statement | `(g*s).twist(g*Q) ≃ g*(s.twist Q)`; on cocycles (εᵢⱼ∘g)(gᵢⱼ∘g) on both sides | The pinned equivalence is the compatibility used; none |
| §4.5 isotopies: restriction to the ends | M = S¹; f_t(θ)=θ+ta sin θ, abs(a)<1; difference class d of F*P and pr*P | H¹([0,1]×S¹;ℤ/2)=ℤ/2=H¹(S¹;ℤ/2); i₀*pr*=i₁*pr*=id, pr* bijective by T6.4, so i₀*=i₁*; i₀*d=0 ⇒ d=0 ⇒ i₁*d=0 | f*P ≃ P; none |
| T6.4 applies to the double covers | [0,1]×M, M a manifold (paracompact); M empty | Every open cover of a paracompact Hausdorff space is numerable; μ₂-bundle over X×I restricts isomorphically to X×{0}, X×{1}; empty M: H¹=0 both sides | Hypothesis of T6.4 met; none |

The rows of the previous review for the untouched statements stand as in the previous review, of `b358030`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.5 | TopologicalKTheory §T6.4 | `TauCetiRoadmap/TopologicalKTheory/README.md`, T6 item 4, “Continuous principal-bundle foundation” (on main; untouched by this pull request) | Yes: a numerable principal bundle over X×I, X arbitrary, has isomorphic restrictions to X×{0} and X×{1}; hence f₀*P≃f₁*P for homotopic maps | Applied with structure group μ₂; cited as T6.4 elsewhere in this README in the same way |

- Previous points: C01 and C02 repaired; N01 and N02 carried as format notes.
- Pinned declarations opened: `Diffeomorph.orientationPreservingSubgroup` (TauCeti/Geometry/Manifold/Orientation/Preserving.lean, root namespace `Diffeomorph`, as the README writes it); `TauCeti.OrthonormalFrameLift.twistPullbackEquiv` (TauCeti/Topology/VectorBundle/OrthonormalFrame/Twist.lean); `TauCeti.Diff` (TauCeti/Geometry/Diffeomorphism/Group.lean); `TauCeti.Diffeotopy` (TauCeti/Geometry/Diffeomorphism/Diffeotopy/Basic.lean).
- Cross-roadmap citations resolved: 1 (the table above). Seeded sample: none of its 15 targets lies in or cites the changed passages; no source locator is added or changed.
- Dependency check: `depcheck: 168 roadmaps, 948 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks at this head: all passed, the targeted build and the supplier-gap check included. Independent elaboration of `TauCetiRoadmap/SpinGeometry/Suggested.lean` exits with the `sorry` warning only; the Lean file and `metadata.toml` (`core = true`) are unchanged since `b358030`.
- Changes outside the folder, the pull request's own folders and record file excluded: none. Fingerprints: no unit of this folder changes fingerprint.
- Pull request's text: the title names the roadmap the pull request adds; the description lists `TauCetiRoadmap/SpinGeometry` among the supplier additions as “new sections at the end of a layer” with nothing else changed there. The head agrees: 59 inserted lines, 0 deleted, one heading added (§4.5 at the end of Layer 4), no declaration changed, no supplier added to this folder.
- Overlap check: read SpinRepresentations, SeibergWittenTheory, SpectralManifolds; nothing shared (owners as in the previous review; the other open pull request changing this folder merges cleanly with this one and leaves it as on main).
- Filed text: none found.

Source independence: changed passages only — 3 passages compared with 0 sources (the changed lines cite library declarations and a roadmap section, no source), none shared; largest share nicolaescu, 42 of 56 citation clusters, as in the previous review; contents not compared again (no layer added, removed or reordered).

Research link: The README develops the spin and Dirac geometry of Lawson–Michelsohn (1989). The new section supplies spin-preserving diffeomorphisms and isotopy invariance used for G₂ homotopy and moduli quotients in RicciFlatManifoldsAndSpecialHolonomyDictionary §§5.3 and 6.2, which cite Crowley–Goette–Nordström (2025), Section 1.1. This connection is stated in those READMEs.

Scope: mainstream mathematics — spin geometry: Kirby, The Topology of 4-Manifolds, Springer LNM 1374 (1989), title page verified; Lawson–Michelsohn, Spin Geometry, Princeton University Press 1989, not opened; the added notion is Crowley–Goette–Nordström's equivalence, Invent. Math. 239 (2025), verified on arXiv and publisher record; no cited author matches the PR author.

## Not verifiable

- Lawson–Michelsohn and Atiyah–Bott–Shapiro remain settled as uncertified; no changed passage cites them.
- Husemoller, Ch. 4 §9, which TopologicalKTheory T6.4 cites for homotopy invariance, was not opened: the citation checked here is of the roadmap section, which states the result.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
