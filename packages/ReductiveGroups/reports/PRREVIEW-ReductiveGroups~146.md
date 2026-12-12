# Review of ReductiveGroups (pull request #2450 at 3c18bfc)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `2bc86d6` (0 lines), so this round read the pull request's title and description against the folder's change and this head. The ReductiveGroups paragraph of the description agrees with the head sentence by sentence, and the sentence the previous review found out of date (the reordering of Layer 7 as a rebase still to come) now says that Layer 7 is in main's sections. No finding: accepted, with one small correction about untouched text and one format note, both carried from the previous review and neither blocking. Nothing is left for a human to decide.

## C01 — Untouched text: Downstream consumers cites QuadraticFormsOverABase, which is neither on main nor in an open pull request

The paragraph on the classical-group consumers of §§9B.5–9B.7 (line 6997) reads "QuadraticFormsOverABase §§1.1–1.3, 2.1–2.2 and 3.1–3.3 (the half-discriminant, the unit criteria for nondegeneracy and the orthogonal group scheme of a form on `Rⁿ`, as in §9B.6)". A reader who looks for that roadmap finds none: main has GlobalQuadraticForms, QuadraticFormInvariants and QuadraticFormInvariantsPartII but no folder of that name, and no open pull request carries one. This pull request did not write the sentence. In a separate pull request, drop the clause, or name the roadmap on main that now states those objects.

## N01 — The third input of §3A.8's reduction does not repeat that `k′/k` is finite and purely inseparable

The bullet (line 2344) reads alone as a statement about any `k′`; Milne's Lemma 7.21 assumes a finite purely inseparable extension, and the bullet relies on the `k′` of the first bullet. "for `k′/k` finite and purely inseparable" would make it readable alone.

## Previous findings

The previous report had no finding (R); its two small corrections and its format note are accounted for here.

- C01 (untouched text, QuadraticFormsOverABase) — not repaired, and not this pull request's to repair: line 6997 is unchanged. Written again as C01.
- C02 (description, Layer 7 reordering) — repaired: the description now reads "Layer 7 is in main's sections: the *Needs:* line of §7.1, the representability sentence and the *Needs:* line of §7.3, and the layer's Dependencies cite §3A.8."
- N01 — not repaired: the third bullet of §3A.8's reduction is unchanged. Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Description: `G/H` quasi-projective with equivariant immersion and linearized ample `O(1)` (§3A.8) | `GL₂`, `H = B`, `m = e₁` in `k²`; `𝔾_m` on `k²` by `(x, ty)`, `m = (1,1)` | `g·e₁ ∈ A·e₁` iff `g₂₁ = 0`: stabilizer `B`, orbit all of `ℙ¹`, closed. Second: stabilizer trivial, orbit `ℙ¹` minus two points, open not closed | head's §3A.8 says "immersion", not closed; description agrees | none |
| Description: §3A.2 over every field, realised by the pinned `isLocallyClosed_orbit`; `orbit_locallyClosed` leaves the Lean file | `μ₃` on `𝔸¹` over `ℝ` at `1`; pinned file's variable blocks | Orbit `{(t−1), (t²+t+1)}`, closed. Declaration sits in the `[Field k]` section, `orbit_inter_closedPoints` in the `[IsAlgClosed k]` one; no `orbit_locallyClosed` in the folder | matches | none |
| Description: which orbit theorems hold over every field | head's Scope paragraph and Layer 3A standing hypotheses | Every-field list: orbit scheme, immersion, projection, local closedness, boundary closed with dimension bound, flatness for geometrically reduced `G`; closed points and closed orbits need `k` closed. Same list in both places and in the description | matches | none |
| Description: Kostant toral scheme points | contracts and §9B.0 at the head | Both name `mapMulEquivOfPresentation` at `kostantToralGroupScheme_eq_hopfSpec`; the former `kostantToralSchemePointMulEquiv` occurs in neither | matches | none |
| Description: citations of §3A.8 from Layer 7 | §7.1 *Needs*, §7.3 sentence and *Needs*, Layer 7 Dependencies | `GL₂/B = ℙ¹`: quasi-projective, hence separated, complete. All four passages cite §3A.8; headings 7.1–7.4 are main's | matches | none |
| Description: Downstream consumers sentence naming §8.4 | QuasicoherentSheavesOnPrestacks §8.4 and its contract at this head | §8.4 exists; its Dependencies cite "ReductiveGroups Layer 1, §3A.8" and SchemeAndStackFoundations §1.29; contract asks `GL_n/H`, equivariant immersion, linearized ample `O(1)` | matches | none |
| Downstream consumers, QuadraticFormsOverABase clause (untouched) | main, the open heads | No such folder on either | dangling | C01 |

The rows for the untouched statements stand as in the previous review, of `2bc86d6`.

- The pull request's text: title and the description's prose read against the folder's change (333 lines against the merge base `d39b787`: 0 headings removed or added, one Lean declaration removed, no layer removed, retitled or added) and against the head. Each sentence of the ReductiveGroups paragraph was matched to a hunk: the Mathlib and Tau Ceti contract additions, the reworded paragraph on the pinned orbit theorems, Scope and ownership, Layer 3A's standing hypotheses and list of targets, §3A.2's *In Tau Ceti* line, §3A.6, §9B.0, How to read the build, §§7.1 and 7.3, the Dependencies of Layers 3A and 7, and Downstream consumers. None contradicted, no change left unstated. The description says the pull request revises two roadmaps on main and that one `Suggested.lean` declaration leaves.
- Seeded sample: §§1.1, 7.1, 7.2, 7.3, 7.4, 8.1 and 8.2 fall in no passage changed since `2bc86d6`; the locators of §§7.1 and 7.3 were checked against Milne and Conrad–Feng in the previous review and that text is unchanged. No locator newly opened this round.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, unchanged): `TauCeti.SchemeAction.isLocallyClosed_orbit`, `isOpen_orbitClosure_preimage_orbit` and `orbit_inter_closedPoints` in `TauCeti/AlgebraicGeometry/GroupAction/LocallyClosed.lean`; `mapMulEquivOfPresentation` present.
- Cross-roadmap citations resolved: QuasicoherentSheavesOnPrestacks §8.4 at this head; one untouched citation dangling (C01).
- Record: no heading, layer or item removed or retitled against the merge base; §3A.2 keeps its statement and names its declarations.
- Overlap check: read GroupSchemesOverABase, FlagVarieties, ChevalleyGroups; shared object: representability of `G/H`, owned here for affine groups of finite type over a field (Layer 3 and §3A.8), as in the previous review. No cited id is dropped by an open pull request and this one drops none. Trial merges at the live heads: #4396, #4628 and #4629 conflict in this README; #4355, #3027 and #5417 merge cleanly. #4628 contains #4396 and carries the same README, so its conflict is the one the description orders (#4396 first, then this pull request); #4629 is named among those where whichever merges second is rebased.
- Dependency check: `depcheck: 35 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the pull request's three roadmap folders the diff against main is empty.
- Automatic checks: all passed at this head. Elaboration: `lake env lean` on `Suggested.lean` gives 12 `sorry` warnings and nothing else; no `set_option`, no sorried data; the elaborated signatures show no lost binder. No declaration is added or restated, so the one-tactic probe had nothing to try.

Source independence: changed passages only; the folder has no changed passage since `2bc86d6`, so 0 passages compared this round (the previous review compared 11 with 2 sources, none shared); largest share milne, 78 of the README's locators of the form "Milne, <item> <number>"; contents not compared, since the change adds, removes or reorders no layer.

Research link: §3A.8 is Chevalley's theorem on homogeneous spaces in the form of Milne 2017, Theorem 7.18 and Proposition 7.20, which QuasicoherentSheavesOnPrestacks §8.4 uses for Ben-Zvi–Francis–Nadler's perfectness of `[X/G]` in characteristic zero (2010). Resting on the README's downstream-consumer sentence and that roadmap's supplier contract.

## Not verifiable

- none

## Source issues

- **Misprint** in milne at Lemma 7.23, p. 144: the source says that if the quotient of `S` by the smaller relation is an algebraic scheme then so is a quotient written with `G`; it should be the quotient of `S` by `R`; affects nothing.

## For the human reviewers

- none
