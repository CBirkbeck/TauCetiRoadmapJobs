# Review of ReductiveGroups (pull request #2450 at 3a2488b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 49 lines changed since `ca60629`, with a first reading of the pull request's title and description against this head. The three passages on the pinned orbit library (the scope paragraph, the contract *Native orbit geometry*, the introduction of Layer 3A) now place each pinned theorem over the field it is proved over, and every placement agrees with the library at the pin; the description agrees with the head, including its account of the conflict with #4172. No finding: accepted, with two small corrections (both carried, mostly about untouched text) and one format note, none blocking. Nothing is left for a human to decide.

## C01 — The pinned library proves local closedness of orbits over every field, as the reworded passages now say, yet four places still present it as a target of §3A.2

A reader meets, in one sentence of the scope paragraph (line 160), that "the local closedness of the orbit … hold[s] over every field" at the pin and that "3A.2 owns the local closedness of orbits over a field that is not algebraically closed", and cannot tell whether anything remains to prove. The same tension is in the introduction of Layer 3A (line 1873, "The targets of this layer are local closedness of orbits over an arbitrary field (§3A.2)", two sentences after the reworded one), in §3A.2 itself (untouched; "The target here is the same statement over every field `k`", and `orbitBaseChangeIso` described as comparing orbit schemes "under extension of algebraically closed fields" where the contract now correctly says every extension of fields), and in `Suggested.lean`, whose docstring of `StructureAcceptance.orbit_locallyClosed` calls the pinned theorem "the case of an algebraically closed `k`".

At the pin `TauCeti.SchemeAction.isLocallyClosed_orbit` (GroupAction/LocallyClosed.lean) is stated for any `[Field k]` with `G` and `X` locally of finite type and quasi-compact, which is exactly the headline; the previous review closed the headline with one `exact` of it.

Smallest change here: end the scope sentence with "3A.2 is the item this local closedness realises". The rest follows the README's practice for its record and may go in a separate pull request: in §3A.2 name the declaration on an *In Tau Ceti:* line and write "every extension of fields" for `orbitBaseChangeIso`, take the restatement out of `Suggested.lean`, and correct its docstring.

## C02 — Untouched text: `TauCeti.UniversalEnvelopingAlgebra.kostantToralSchemePointMulEquiv` is not in the pinned Tau Ceti

The supplier contracts (line 1064) and §9B (line 4770) cite it as pinned; the name occurs nowhere in the library at the pin. Name the declaration that realises the comparison of convolution points with scheme points, or state the comparison as a target. This may go in a separate pull request.

## N01 — The third input of §3A.8's reduction does not repeat that `k′/k` is finite and purely inseparable

The bullet reads as a statement about any `k′`; Milne's Lemma 7.21 assumes a finite purely inseparable extension, and the bullet relies on the `k′` of the first bullet (line 2324). Adding "for `k′/k` finite and purely inseparable" makes it readable alone.

## Previous findings

The previous report had no finding (R); its small corrections and format note are accounted for here.

- C01 — repaired: "the orbit scheme, its immersion and the projection onto it, the local closedness of the orbit and the closedness and dimension bound of its boundary, and the flatness … hold over every field", in all three passages.
- C02 — repaired: the description now says "#4172 … rewrites four passages of Layer 7 that this pull request also changes … Whichever of the two merges second is rebased onto the other".
- C03 — not repaired (untouched text; the repair made it visible in the scope sentence): "3A.2 owns the local closedness of orbits over a field that is not algebraically closed". Written again as C01.
- C04 — not repaired (untouched text): the contracts still cite `TauCeti.UniversalEnvelopingAlgebra.kostantToralSchemePointMulEquiv`. Written again as C02.
- N01 — not repaired: the third bullet of §3A.8's reduction is unchanged. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contract: local closedness, closed boundary, boundary dimension over every field | μ₃ on 𝔸¹ over ℝ, x = 1; pinned section `Field` of LocallyClosed.lean | Orbit {(t−1), (t²+t+1)}, closed; boundary ∅, dim ⊥ < 0. Three declarations under `[Field k]` only | matches | none |
| Contract: closed points of an orbit need k algebraically closed | same μ₃ example over ℝ | Orbit has 2 closed points; μ₃(ℝ)·1 = {1}, 1 point: fails over ℝ. Declaration under `[IsAlgClosed k]` | matches | none |
| Contract: closed-orbit existence over closed k | ClosedOrbit.lean variable line; Proper.lean | All of ClosedOrbit.lean under `[IsAlgClosed k]`; `exists_isProper_orbit_subset_orbitClosure` carries `[IsAlgClosed k]` itself | matches | none |
| Contract: `isProper_orbitToBase_iff`, proper X, every field | 𝔾_m on ℙ¹ at [1:1] and at [1:0] | Orbit 𝔾_m: not closed, not proper. Orbit a point: closed, proper. Hypotheses `[Field k]`, `[IsProper X.hom]` | matches | none |
| Contract: orbit scheme smooth for geometrically reduced G, every field | μ_p on 𝔾_m by multiplication, char p | Orbit scheme μ_p = Spec k[t]/(t−1)ᵖ, not smooth; G not reduced. `smooth_orbitToBase` needs `GeometricallyReduced G.hom` | matches | none |
| Contract: `smooth_toOrbit_iff`, geometrically reduced G | 𝔾_m on 𝔸¹ by t·x = tᵖx at x = 1, char p and char 0 | char p: stabilizer μ_p not smooth, t ↦ tᵖ not smooth. char 0: both smooth | matches | none |
| Contract: char-zero instances | `smooth_toOrbit_of_charZero`, `smooth_stabilizer` | `[CharZero k] [IsAffine G.left]`, G locally of finite type; no closedness of k | matches | none |
| Contract: `orbitBaseChangeIso` for every extension of fields | ℝ → ℂ, μ₃ example | Spec ℝ[t]/(t³−1) ⊗ ℂ = three points = orbit of 1 under μ₃ over ℂ. Variables `[Field k] [Field K]` only | matches | none |
| Contract: `smooth_orbitClosureToBase_of_isClosed`, reduced G, closed k | Smooth.lean section `AlgClosed` | `[IsAlgClosed k]`, `[IsReduced G.left]`, closed orbit | matches | none |
| Scope sentence and Layer 3A introduction | the nine declarations above | Same split as the contract; tail "3A.2 owns …" sits beside "hold over every field" | accurate, tail unclear | C01 |
| `StructureAcceptance.orbit_locallyClosed` (cited by the changed text) | pinned `isLocallyClosed_orbit` | Same hypotheses and conclusion over any field | asks nothing | C01 |

The rows for untouched statements stand as in the previous review, of `ca60629`.

- Source locators checked against the text: 0 new; the changed passages cite library declarations only. The seeded targets §§1.1, 8.1 and 8.2 lie outside the changed passages and were verified at `ca60629`.
- Library declarations opened at the pin: 17 in Tau Ceti's GroupAction directory (LocallyClosed.lean, ClosedOrbit.lean, Stabilizer.lean, Orbit/Proper.lean, Orbit/Smooth.lean, Orbit/Stabilizer.lean, Orbit/BaseChange.lean, Orbit/Flat.lean), each with its variable block.
- Cross-roadmap citations resolved: none added or changed by the diff.
- The pull request's text: the paragraph on ReductiveGroups was read sentence by sentence against the diff from the merge base (§3A.8, the contracts, the scope, Layer 3A's introduction and Dependencies, §3A.6, How to read the build, the Borel and parabolic items and the Dependencies of Layer 7, Downstream consumers); no sentence is contradicted. The four passages it says #4172 rewrites were confirmed in that head's README.
- Overlap check: read GroupSchemesOverABase, FlagVarieties, ClassicalGroupsPartII, NilpotentOrbits, ChevalleyGroups at the previous head; the diff changes no ownership. Shared object: representability of `G/H`, owned here for affine groups (§3A.8), GroupSchemesOverABase §4.1 citing it. No id this README cites is dropped by an open pull request, and this pull request drops none. The other open heads that change this README: #4186, #4189 and #4349 carry the same README as #4355, and #4628 the same as #4396, both of which the description's order names with #4172, #3027 and #4629. This head merges with main without conflict.
- Record: no heading, layer or item removed or retitled; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 30 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the pull request's three roadmap folders the diff against main is empty.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `Suggested.lean` gives 13 `sorry` warnings and nothing else.

Source independence: changed passages only; 3 passages compared with 1 text (the docstrings of the pinned orbit library, the only text the changed passages draw on), none shared beyond declaration names; largest share milne, about 100 of about 140 author-attributed locators, as counted at `ca60629`; contents not compared, since the change adds, removes or reorders no layer.

Research link: §3A.8 is Chevalley's theorem on homogeneous spaces in the form of Milne 2017, Theorem 7.18 and Proposition 7.20, which QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's perfectness of `[X/G]` in characteristic zero (2010). Resting on the README's downstream-consumer sentence and that roadmap's supplier contract.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
