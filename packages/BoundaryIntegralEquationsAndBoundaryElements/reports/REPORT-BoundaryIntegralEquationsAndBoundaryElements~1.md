Triage (claude) of REPORT-BoundaryIntegralEquationsAndBoundaryElements~1 at 926a13f
Verdict: rejected

## Evidence

What the roadmap asserts. In `TauCetiRoadmap/BoundaryIntegralEquationsAndBoundaryElements/Suggested.lean`
(Layer 1, section `Trace`; the file is unchanged between `3c5c0564d90c` and `926a13f`), the anchor is

    def conormalDerivative (u : W1p volume Ω 2) : HMinusHalf hΩ hb :=
      (innerSL ℝ (W1p.gradient u)).comp (W1p.gradient.comp (HHalf.subtypeL hΩ hb))

under `hΩ : (Ω : Set (Ambient E)).IsLipschitzDomainWith L` and `hb : Bornology.IsBounded Ω`. The
names `HHalf`, `HMinusHalf`, `HHalf.subtypeL` and `traceSpace` in it are not Tau Ceti names: they
are defined a few lines above in the same file, in the namespace
`TauCetiRoadmap.BoundaryIntegralEquationsAndBoundaryElements`, as the orthogonal complement of
`LinearMap.ker (W1p.frontierTrace (p := 2) _ hΩ hb)` in `W1p volume Ω 2`, its strong dual, and the
submodule inclusion. README 1.2 and 1.4 of
`TauCetiRoadmap/BoundaryIntegralEquationsAndBoundaryElements/README.md` say the same.

What I checked myself.

- Every library name the anchor and its local definitions rest on exists in the pinned Tau Ceti
  (`f98bd9c`, the pin of `lake-manifest.json`), with the signature the file uses:
  `TauCeti.W1p.frontierTrace (hp) (hΩ : IsLipschitzDomainWith L) (hb : IsBounded Ω) :
  W1p volume Ω p →L[ℝ] Lp ℝ p (μHE[finrank ℝ E].restrict (frontier Ω))` and
  `TauCeti.W1p.ker_frontierTrace` (`TauCeti/Analysis/Sobolev/LipschitzDomain/Trace/Frontier.lean`),
  `IsLipschitzDomainWith` (`TauCeti/Analysis/Sobolev/LipschitzDomain/Basic.lean`). So no name in
  the anchor is stale against the pin.
- The pinned Tau Ceti has no `HHalf`, `HMinusHalf` or `conormalDerivative` at all (a search of the
  pinned tree finds none; `Trace/HHalf.lean` is not among the files of the pinned `Trace` folder).
  The roadmap therefore could not have used Tau Ceti's names: they were created later, by the
  work that carries out this roadmap. `Suggested.lean` is stated against the pin, and stating the
  simple definitions a headline needs is what that file is for.
- The declarations of Tau Ceti main, read as data in the linked pull request and in
  `TauCeti/Analysis/Sobolev/LipschitzDomain/Trace/HHalf.lean` at the merge commit `2a699e3`:
  `TauCeti.traceSpace mu Ω := (w1p0Submodule mu Ω 2).toSubmoduleᗮ`, `HHalf mu Ω` its carrier,
  `HMinusHalf mu Ω := StrongDual ℝ (HHalf mu Ω)`, and
  `TauCeti.conormalDerivative : W1p mu Ω 2 →L[ℝ] HMinusHalf mu Ω :=
  (W1p.gradient ∘L HHalf.subtypeₗᵢ).gelfandDual ∘L W1p.gradient`, with
  `conormalDerivative_apply : conormalDerivative u v = ⟪∇u, ∇(subtypeₗᵢ v)⟫`.
- The two agree on the roadmap's hypotheses. By the pinned `TauCeti.W1p.ker_frontierTrace`, on a
  bounded Lipschitz domain `ker (frontierTrace) = (w1p0Submodule volume Ω 2).toSubmodule`, so the
  roadmap's `traceSpace hΩ hb` is the same submodule as main's `traceSpace volume Ω`; the duals
  coincide, and the roadmap's body evaluates at `v` to `⟪∇u, ∇(inclusion v)⟫`, which is main's
  `conormalDerivative_apply`. Main's version is the same object stated for any additive Haar
  measure and without the domain hypotheses, and bundled as a continuous linear map in `u`.

What I take from the reporter: only that the merged declaration is the one shown in the pull
request; its account itself says the value of the new declaration "is the pinned body with
main's names", which agrees with the comparison above.

Why this is not an error of the roadmap. The report's kind is `stale-name`, but the names it lists
are the roadmap's own local definitions, not references to a library declaration that is missing
or renamed at the pin. The statement is mathematically right, and it is expressible on the pin as
written. That the implementation in Tau Ceti chose a more general carrier (explicit measure, no
Lipschitz or boundedness hypotheses in the type, an isometric inclusion) is a refinement of the
same definition, an allowed deviation of the implementation, and does not make the pinned
statement wrong. Replacing the local `HHalf`, `HMinusHalf`, `HHalf.subtypeL` (and `ofL2`,
`HHalf.traceL`) of `Suggested.lean` by Tau Ceti's declarations becomes possible only once the pin
of the roadmap repository includes them; that is ordinary maintenance at a pin bump, not a
correction of a wrong statement.

No suspicious instruction was found in the texts read.
