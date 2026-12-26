Triage (claude) of REPORT-ReductiveGroups~1 at b6a30ae
Verdict: confirmed

## Evidence

What the roadmap asserts. The anchor is in `TauCetiRoadmap/ReductiveGroups/README.md`, Layer 3A,
§3A.2, second paragraph (README lines 1982–1984 at `b6a30ae`; the sentence is unchanged from the
commit the reporter read). That paragraph sets the target "over every field `k`", for `G` and `X`
locally of finite type over `k` with quasi-compact underlying spaces and `x ∈ X(k)`, and says
"Smoothness and affineness of `G`, separatedness of `X` and algebraic closedness of `k` are not
assumed". The head of Layer 3A says "`G` need not be smooth, reduced or connected". The anchor
then asks, with no further hypothesis, for the reduced locally closed subscheme on `O_x` "with the
restricted action and its comparison with the orbit scheme after base change to `k̄`". Read in
place it asserts, for every such `G`, that the action of `G` on `X` restricts to the reduced
subscheme on `O_x`. The first paragraph of §3A.2 says correctly that the orbit scheme "is reduced
when `G` is reduced"; nothing restricts the anchor to that case. `Suggested.lean` pins only the
local closedness (`StructureAcceptance.orbit_locallyClosed`), which the report does not touch.

What I checked by hand.

- The counterexample. Let `k` have characteristic `p`, `G = αₚ = Spec k[t]/(tᵖ)` acting on
  `X = 𝔾ₐ = Spec k[s]` by translation, `x = 0`. `αₚ` has one point, so `O_x = {0}` and the reduced
  subscheme on it is `Y = Spec k[s]/(s)`. The action restricted to `G × Y` is the morphism
  `αₚ → 𝔾ₐ` given on rings by `s ↦ t`. It factors through `Y` only if `s ↦ 0`, and `t ≠ 0` in
  `k[t]/(tᵖ)`. So there is no restricted action. This `G` and `X` satisfy every hypothesis of
  §3A.2 (finite type, quasi-compact, any `k` of characteristic `p`, closed or not), so the anchor
  is false as written. The orbit scheme here is the scheme image of the closed immersion
  `αₚ → 𝔾ₐ`, namely `Spec k[s]/(sᵖ)`, which is not reduced.
- The criterion. Let `j : Y → X` be the reduced subscheme on `O_x` and `Õ` the orbit scheme (the
  locally closed scheme image of `μ_x`), over any field `k`. If `Õ` is reduced, then `Y = Õ` as
  subschemes of `X`, and `G` acts on `Õ`. Conversely, if `G × Y → X` factors through `Y`: `x`
  factors through `Y` (it is a morphism from the reduced `Spec k` landing in `O_x`), so
  `μ_x : G → X` factors through `Y`, as `g ↦ g·x`; the composite `G → Y → Õ` is the schematically
  dominant `G → Õ`, so the closed immersion `Y → Õ` is schematically dominant, hence an
  isomorphism, and `Õ` is reduced. So the action restricts if and only if the orbit scheme over
  `k` is reduced. A reduced `G` suffices (a schematically dominant image of a reduced scheme is
  reduced), also over an imperfect `k`.
- The comparison. `Y → Õ` is always a surjective closed immersion (same underlying set `O_x`, `Y`
  reduced), i.e. `Y` is the reduction of `Õ`. The orbit scheme commutes with extension of the
  field, so after base change to `k̄` the map `Y_k̄ → Õ_k̄` is still a surjective closed immersion
  onto the orbit scheme of `X_k̄`. It is an isomorphism exactly when `Õ` is reduced over `k`.
  `Y_k̄` itself need not be reduced when `k` is imperfect, so "comparison" in the anchor cannot be
  read as an isomorphism in general, and `Y_k̄` is not in general the reduced subscheme on the
  orbit over `k̄`.

What I read in the libraries.

- Pinned Tau Ceti (`f98bd9c` of `lake-manifest.json`):
  `TauCeti/AlgebraicGeometry/GroupAction/Orbit/Scheme.lean` defines `orbitScheme`, `orbitι`,
  `toOrbit` over any field `k` with exactly the finiteness hypotheses of §3A.2 (algebraic
  closedness is used only for `exists_orbitTranslation_eq`), with the instance
  `IsReduced (orbitScheme G x)` under `IsReduced G.left`; `Orbit/Action.lean` has the action
  `orbitModObj : ModObj G (orbitOver G x)` on the orbit scheme, for every `G`; `Orbit/BaseChange.lean`
  has `orbitOverBaseChangeIso`. There is no `Orbit/Reduced.lean` at the pin, and none of the four
  declarations the report names exists there.
- The diff of TauCeti pull request 69184, read as data. `Orbit/Reduced.lean` states, over any
  field `k` under the same finiteness hypotheses, for an immersion `j : Y ⟶ X` from a reduced `Y`
  with range the orbit: `exists_isThickening_comp_orbitInclusion_pullback` (after any field
  extension, the base change of `j` factors through the orbit scheme of the base change by a
  thickening), `exists_iso_comp_orbitInclusion_pullback` (an isomorphism when `orbitScheme G x`
  is reduced), and `isReduced_orbitScheme_iff :
  IsReduced (orbitScheme G x) ↔ ∃ a : G ⊗ Y ⟶ Y, a ≫ j = G ◁ j ≫ γ[G, X]`. Its proof is the
  argument above. `TauCeti.Examples.FrobeniusKernelOrbit.not_exists_restriction_to_one` states,
  for `k` of characteristic `p`, that no `a : αₚ ⊗ 𝟙_ ⟶ 𝟙_` satisfies
  `a ≫ 1 = αₚ ◁ 1 ≫ γ[αₚ, 𝔾ₐ]` for the translation action; this is the counterexample above.
  The diff contains no `sorry`. I did not elaborate it; the verdict rests on the hand check.

What I take from the reporter: only the names of the declarations and the pull request; the
statements were read in the diff and the mathematics checked independently. The kind
`missing-hypothesis` is right: the rest of the sentence (the reduced subscheme, its immersion over
`k`, a comparison with the orbit scheme after base change) holds for every `G` once the
comparison is a thickening.

A side remark for whoever corrects the item, not part of the report: at the pin the orbit scheme
and its action already exist over every field, while the supplier contract *Native orbit geometry*
and the first paragraph of §3A.2 still describe them as available over an algebraically closed
field only.

## Correction

One item changes: `TauCetiRoadmap/ReductiveGroups/README.md`, Layer 3A, §3A.2, second paragraph,
the sentence beginning "Construct the reduced locally closed subscheme on `O_x`". Nothing in
`Suggested.lean` changes, and no other layer cites the restricted action.

The sentence should say, in substance:

- Construct the reduced locally closed subscheme `Y` on `O_x` and its immersion into `X` over `k`.
- It is the reduction of the orbit scheme of `x` over `k`: the immersion factors through the orbit
  scheme by a surjective closed immersion (a thickening). After base change to `k̄` (or any field
  extension) the base change of `Y`, which need not be reduced over an imperfect `k`, still maps
  to the orbit scheme of the base-changed action by a thickening, compatibly with the immersions
  into `X_k̄`.
- The action of `G` restricts to `Y` if and only if the orbit scheme over `k` is reduced, for
  instance when `G` is reduced; the thickenings above are then isomorphisms and `Y` is the orbit
  scheme. For a nonreduced `G` the action that always exists is the one on the orbit scheme, not
  on `Y`.

A check worth adding to the Checks of §3A.2: in characteristic `p`, `αₚ` translating `𝔾ₐ` has at
`x = 0` the orbit `{0}`, reduced subscheme the rational point `0`, orbit scheme
`Spec k[s]/(sᵖ) ≅ αₚ`, and the action `αₚ × {0} → 𝔾ₐ`, `s ↦ t`, does not factor through the
point.
