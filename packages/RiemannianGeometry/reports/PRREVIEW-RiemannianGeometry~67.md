# Review of RiemannianGeometry (pull request #10440 at 775fb18)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `9f7510f`. The change replaces the fragment of the two links labelled GeneralizedCohomology G4.0b, one in the projective-examples block of §1.3 and one in the supplier contracts; the old fragment matches no heading of the GeneralizedCohomology README and the new one is the anchor of its heading `### 4.0 Quaternionic bundle and manifold adapters (G4.0)`, the section that holds G4.0b and states the smooth HP^d carrier, the Hopf submersion and the homogeneous-space diffeomorphism that §1.3 consumes. No statement, *Needs:* line, source or Lean declaration changes, and the fingerprint change of §1.3 is rightly recorded as editorial. Accepted: no finding, no small correction and no format note; for the human reviewers there is only the untested largest-share source, which the change does not touch.

## Previous findings

The previous report, on another pull request that changes this folder, had no finding. Its format note on §1.4 concerns a section that pull request adds and this head does not have; its note on the unsourced sections R4.10, R5a.4, R5a.5 and R5d lies in text this change neither touches nor affects, and was not examined again.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Link target of both G4.0b citations | GitHub anchor of the old and of the new fragment against the headings of `TauCetiRoadmap/GeneralizedCohomology/README.md` | old `g4-generalized-lerayhirsch-…`: no heading (Layer 4's anchor begins `layer-4-`); new: anchor of `### 4.0 … (G4.0)`, computed `40-quaternionic-bundle-and-manifold-adapters-g40`, one heading | resolves | none |
| §1.3: HP^d as S^(4d+3)/Sp(1) and as Sp(d+1)/(Sp(d)×Sp(1)), consumed from G4.0b | d = 0, 1, general | sphere: 4d+3−3 = 4d; Lie: (d+1)(2d+3) − d(2d+1) − 3 = 4d; d=0: point both sides; d=1: 10−3−3 = 4 = dim S⁴; G4.0b's API gives 4r(N−r) = 4d at r=1, N=d+1 | agree with G4.0b | none |
| §1.3: `K = 1+3Σ_k⟨X,J_kY⟩²` on HP^d, range [1,4], HP¹ constant 4 | Y = J₁X; Y ⟂ X, J_kX; d = 1 | Y=J₁X: 1+3 = 4; Y ⟂ all J_kX: 1; Bessel: Σ ≤ 1; d=1: horizontal space is span(X, J₁X, J₂X, J₃X), so Σ = 1 and K ≡ 4 | consistent | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | GeneralizedCohomology G4.0b | yes: the block G4.0b of `### 4.0 Quaternionic bundle and manifold adapters (G4.0)` | yes: smooth structure on HPⁿ, the projection from S^(4n+3) a smooth submersion and Sp(1) quotient, HPⁿ ≃ Sp(n+1)/(Sp(n)×Sp(1)) as smooth manifolds, last-coordinate-line base point | the supplier's text names RiemannianGeometry R1 as consumer; link now lands on this heading |
| 1.3 | ComplexKahlerGeometry K7.1 | yes (`### 7.1 Projective charts and orientation (K7.1)`) | yes: the chart-built smooth carrier on `Projectivization ℂ (Fin (n+1) → ℂ)` | citation untouched |
| 1.3 | TopologicalKTheory T6.6 | yes (item 6 of `## T6. Equivariant K-theory and associated-bundle products`) | yes: the block subgroup U(r−1)×U(1) and the homogeneous quotient diffeomorphism | citation untouched |
| 1.3 | SmoothBundlesConnections B1.5 | yes (`### B1.5 Ehresmann connections and Ehresmann's fibration theorem`) | yes: the horizontal distribution as the metric orthogonal complement of B1.0's kernel distribution `ker(dπ)`, with horizontal and vertical projections summing to the identity | citation untouched |
| 1.3 | SmoothBundlesConnections B2.1 | yes (`### B2.1 Associated bundles and complex structures`) | yes: smooth finite-rank exterior-power bundles, used for Λ² in the curvature operator | citation untouched |

- Change read: two lines of `TauCetiRoadmap/RiemannianGeometry/README.md` (§1.3, projective metric examples; `## Exact supplier contracts`), each a link fragment only; no heading, layer, item or Lean declaration removed, added or restated; `metadata.toml` has `core = true`. Nothing else in the README links to GeneralizedCohomology with a fragment.
- Fingerprint record: one unit, `RiemannianGeometry.1.3`, recorded and read as editorial; the text of §1.3 at the base and at this head differs only in the link target, so nothing more is required of the unit.
- The pull request's text against this head: the title and the two sentences of the description say what the diff does (both links, the missing fragment, §4.0 holding G4.0b); no sentence is contradicted.
- Changes outside the folder: none besides the pull request's own fingerprint record.
- Dependency check: `depcheck: 165 roadmaps, 1145 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9f7510f0781b (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed, none set aside, no supplier gap. Elaboration of `TauCetiRoadmap/RiemannianGeometry/Suggested.lean`: 30 `sorry` warnings and nothing else.
- Source locators: the changed text cites none. Of the seeded sample only §1.3 holds changed text; its one locator near the change (O'Neill 1966, Theorem 2 and Corollary 1) is in an uncertified source and was not opened.
- Filed text: none found.

Overlap check: read Surfaces, RiemannianManifoldsWithConvexBoundary, RicciFlow (their scope sections on main); nothing shared: none owns or names a quaternionic projective carrier, and the change adds no object. The open lists name only pull requests that change other folders; three open pull requests also change this folder, each merging cleanly with this one.

Source independence: changed passages only; the change is two link targets and adds no prose, so 0 passages compared with 0 sources; largest share of the README's locators milnor-morse-theory, as the earlier review counted it (uncertified, text not read); no layer added, removed or reordered, so contents not compared.

Research link: the roadmap's headlines are the Morse index theorem, Bonnet–Myers and Cartan–Hadamard, the three closed geodesics on S² in Taimanov's form (1992), and Bochner vanishing with the curvature-operator form that Petersen–Wink (2019) extend; rests on the README's summary and its reference list.

Scope: mainstream mathematics — a correction of two links that adds no section, target or source. The roadmap is graduate Riemannian geometry (math.DG): Milnor, Morse Theory (Princeton University Press, 1963); O'Neill (Michigan Math. J. 13, 1966); Taimanov (Izv. RAN Ser. Mat. 56, 1992). Venues as the README's reference list gives them, not re-opened.

## Filed text

Filed text: none found.

## Not verifiable

- oneill-submersion (the locator of §1.3 next to the changed sentence), milnor-morse-theory, lee-irm, fulton-harris: settled as uncertified, text not read; none is cited by the changed lines.

## Source issues

- none

## For the human reviewers

- **Not tested.** milnor-morse-theory has the largest share of the README's locators and is uncertified (text not read). The two changed lines cite no source, so no wording or arrangement was compared against it.
