# Repair report: FIX-PKG-FluidInterfacesAndBoundaryLayersDictionary~2

One review, `REV-PKG-FluidInterfacesAndBoundaryLayersDictionary`: one finding (F01, P2), five small
corrections (C01–C05) and three format notes (N01–N03). All were verified against the sources and
the pins, and all are applied. The review's adversarial table calls F01 "R01" once; it is the
same finding. Only `README.md` and `sources.toml` changed. `Suggested.lean`, `metadata.toml`,
`design/plan.json` and `additions.json` (`{"additions": []}`) are unchanged.

## F01 (P2) — applied

GS26 Theorem 1.6 and Corollary 1.7 (lines 233–242) assume exterior C¹ (d ≥ 3) or Lipschitz (d = 2)
domains. In the §2.4 remarks, "On exterior domains the resolvent problem …" now reads "On exterior
domains that are C¹ domains (Conventions) with d ≥ 3, or Lipschitz domains with d = 2, …"; the
class definition stays (patterns: maintainer section).

## C01 (minor) — applied

KYZ17's ∇^⊥ = (∂₂, −∂₁) (line 35), so its p. 2 operator form gives the counter-clockwise
(−x₂, x₁)/(2π‖x‖²) and its kernel (1.2) the clockwise (x₂, −x₁)/‖x‖². The Conventions row now
lists the kernel, says the operator form has the opposite sign, and reads "their ω in (1.2) is −θ".

## C02 (minor) — applied

Verified: PDE §1.6 proves C¹ domains satisfy its predicate by local-graph comparison, and Tau Ceti
has `TauCeti.exists_isLipschitzDomainWith_of_isBounded_of_contDiff`
(`Analysis/Sobolev/LipschitzDomain/ContDiff.lean:154`). Conventions, Space and measure: new
sentence defining a C¹ domain (PDE §1.6 local graph, C¹ graph function), with the bounded case
being Lipschitz. The declaration was added to the Tau Ceti contracts, and a matching clause to the
PDE contracts.

## C03 (minor) — applied

§1.3: "holds on Ω exactly when it holds for χu with every χ" now reads "if every point of the
closure of Ω has a neighbourhood W with χu ∈ W^(1,1)_0(Ω)^d for all χ ∈ C_c^∞(W), the condition
holds". The proof is a finite cover plus a partition of unity. "Smooth functions" became "smooth
functions on ℝ^d".

## C04 (minor) — applied

§2.3, last Check: "Uniqueness needs more than finitely many complementary components" →
"Finitely many complementary components do not suffice for uniqueness". The body is unchanged. I
recomputed the witness: the slit disc has a connected complement, and ∇^⊥Φ is a nonzero velocity of
w = 0.

## C05 (minor) — applied

EPP25 Theorem 1.4 (lines 181–184) gives infinitely many weak solutions starting from the sheet. In
§3.2 the datum now cites "(EPP25, p. 4)", and the sheet is called stationary "since v ⊗ v = e₁ ⊗ e₁
again (first Check below)". Theorem 1.4 is now cited as the theorem that uses the sheet as initial
datum.

## N01 (format) — applied

In the `sources.toml` version notes, "added in triage, not in the filed list" (KYZ17, DLSz09) and
"added in design for the curvature sign" (SZ08) were dropped. "(doi from the filed target)" (CEG26)
now reads "with the doi recorded here". The same pattern in IM26 now reads "published in Forum
Math. Pi 14 (2026) under the title …".

## N02 (format) — applied

§5.3: after "dist(z, Z(t)) = +∞" a sentence was added. dist is Mathlib's `Metric.infEDist`, which
is +∞ at ∅ (`Metric.infEDist_empty`). The real-valued `Metric.infDist` is 0 there
(`Metric.infDist_empty`), both in `Topology/MetricSpace/HausdorffDistance.lean`. `Metric.infEDist`
was added to the §5.3 Needs line, to the Layer 5 Dependencies and to the Mathlib contracts.

## N03 (format) — applied

`## Downstream consumers` now names a theorem for each subject: CEG26 1.1–1.2; WW24 5.1, 5.6;
DdPMW26 1.1; IM26b 1.7–1.8; IM26 1.2; Zla25 1.1, 1.3; Zla26 1.1; DEJ24 A.3; MZ24 1.1; EPP25 1.4;
GS26 1.1 with Corollaries 1.5 and 1.7. I opened each one in its source. The new locators are in
`sources.toml`.

## Checks run

- **Elaboration**: `lake env lean packages/FluidInterfacesAndBoundaryLayersDictionary/Suggested.lean`
  from the content checkout: exit 0. There are five warnings, all "declaration uses `sorry`" (lines
  87, 136, 149, 181, 229), and no errors. The file itself is unchanged.
- **Signatures**: I put `#check @name` for all 14 declarations in one scratch file and elaborated
  it once (exit 0). Each elaborated type matches its README statement. The binders are as before: `IsLipschitzDomain E'`, boundedness and connectedness on the §1.2
  headline; `0 < α < 1/2` on the gSQG headline; `0 < Uinf`, `0 < ν`, `ContDiff ℝ 3 f` on
  `blasiusProfile_spec`. No section binder is lost, and nothing changed.
- **Dependency check**: the output was

  ```
  depcheck: 33 roadmaps, 127 edges, 0 problem(s)
  ```

  It has no UPWARD, CYCLE or moved line.
- **Scratch package gate** (`gate . FluidInterfacesAndBoundaryLayersDictionary --base HEAD~1` on a
  scratch copy of README.md, Suggested.lean and metadata.toml): every counter is 0 and the result
  is `OK`.
- **Citation resolver** (`roadmaps resolve`): it found no unresolved cross-roadmap citation and no
  unresolved Lean name. Lean names outside TauCetiRoadmap were not resolved on this host, so I
  checked the three new library names at the pins by file and line (above).

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §2.4 exterior remark | ℝ³ minus a closed cube (Lipschitz, not C¹); ℝ² minus a closed square; ℝ³ minus a ball | cube: neither C¹ nor d = 2, so the new text claims nothing (GS26 Remark 1.2 shows the estimate fails on general Lipschitz domains, d ≥ 3); square: d = 2 Lipschitz, covered by Theorem 1.6; ball: C¹, covered | agrees with GS26 lines 233–242 | F01 |
| §2.4 "bounded domains of Theorem 1.1" | bounded C¹, d = 3; bounded Lipschitz, d = 2 | p. 4: C¹ gives R(λ)F ∈ W^(1,p), p > d; d = 2 Lipschitz gives p > 2; both embed in continuous functions | holds for both classes | wording |
| Conventions, C¹ domain | unit ball; half-space; unit square; slit disc | ball: graph 1 − √(1 − ‖x′‖²) near the south pole, C¹; half-space: graph 0; square: corner graph abs(x₁), Lipschitz, not C¹; slit disc: fluid on both sides of the slit, no graph chart, neither | determines the class; bounded case Lipschitz by the Tau Ceti theorem | C02 |
| §2.3 setting | exterior of two disjoint closed discs; ℝ² ∖ ({0} ∪ {1/n : n ≥ 1}) | 2 complementary components; infinitely many, though the set is an exterior domain | old parenthetical false, new one true | F01 pattern |
| §1.3 locality | Ω = ∅; Ω = ℝ^d; Ω = (0, 1) with u = 1 and with u = x(1 − x) | ∅: vacuous both ways; ℝ^d: W^(1,1)_0 = W^(1,1), both hold for every u ∈ W^(1,1)_loc; u = 1: χ with χ(0) = 1 has trace 1 at 0, hypothesis fails at 0 and the condition fails; x(1 − x): traces 0, both hold | true | C03 |
| §1.3 locality, partition step | supp χ covered by W₁ … W_n and W₀ = ℝ^d ∖ closure | χ = Σ η_iχ; η₀χ = 0 on Ω; (η_iχ)u ∈ W^(1,1)_0 for i ≥ 1; W^(1,1)_0 is closed under sums | true | none |
| §2.3 last Check label | slit disc | complement connected (1 component, no data); ∇^⊥Φ ≠ 0 with curl 0 in 𝒟′(Ω) and divergence-free extension | label now matches the Check | C04 |
| §3.2 EPP25 sheet | v = e₁ for x₃ ∈ [0, 1/4] ∪ [3/4, 1], −e₁ otherwise, on 𝕋³ | v ⊗ v = e₁ ⊗ e₁; div v = ∂₁v₁ = 0; momentum term ∫ ∂₁φ₁ = 0 on 𝕋³; at x₃ = 1/4, ν = e₃: [v] = −e₁ − e₁ = −2e₁, tangential | stationary vortex-sheet solution | C05 |
| KYZ17 row | unit vortex, α = 0 | kernel: (x₂, −x₁)/‖x‖², clockwise, ω = −θ; operator: (∂₂, −∂₁)(−(2π)⁻¹ log‖x‖) = (−x₂, x₁)/(2π‖x‖²), counter-clockwise, ω = +θ | row now right for both forms | C01 |
| §5.3 empty-corner convention | Z = ∅; Z = {z_*} | `infEDist z ∅ = ∞`, `infDist z ∅ = 0`; Z = {z_*}: both equal ‖z − z_*‖ | the convention is `infEDist`; Checks of §5.3 unchanged (c′·∞ = ∞ for c′ > 0) | N02 |
| consumers' theorem numbers | each source | CEG26 lines 90, 121; WW24 lines 831, 1296 (printed pp. 19, 30); IM26 line 288 (p. 7); IM26b lines 701, 714; Zla25 lines 148, 200; Zla26 line 72; DEJ24 line 1423; MZ24 line 57; EPP25 line 181; GS26 lines 87, 125, 240; DdPMW26 line 201 | all exist as cited | N03 |

## Supplier citations of the changed text

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | PDE §1.6 | yes (main) | yes | the Lipschitz predicate as a local graph over a cylinder; "Prove that C¹ domains satisfy it by the local-graph comparison" |
| Conventions | Tau Ceti `TauCeti.exists_isLipschitzDomainWith_of_isBounded_of_contDiff` | yes (pin, `ContDiff.lean:154`) | yes | `E` finite-dimensional, bounded, Cⁿ graph at each frontier point, n ≥ 1 |
| §5.3 | Mathlib `Metric.infEDist` | yes (pin, `HausdorffDistance.lean:77`, `infEDist_empty` :81) | yes | `Metric.infDist_empty` :480 for the contrast |

## For the maintainer

- F01 pattern, also repaired: in the §2.4 remarks "on those domains" (twice), now "on the bounded
  domains of Theorem 1.1" (GS26 p. 4, lines 119–121, covers both classes), with Corollary 1.5 joined
  to that clause; §2.3 listed "exterior domains" among the domains whose complement has finitely
  many components, which is false (ℝ² ∖ ({0} ∪ {1/n})), and now reads "the exterior of finitely
  many disjoint closed discs".
- No Lean name changed, no target was added or removed, and no supplier addition was made.
  Ownership is as before, and no construction moved. Ownership against the open pull requests was
  not re-checked beyond the resolver run, because the scope did not change.
- No source text is missing and `needs-references.toml` was not written. No passage in the review
  reads as an instruction.
