# Review of AdditivePolynomialsAndWoundUnipotentGroups (pull request #5442 at 7ab7dee)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `cd5c015`: accepted, with no finding. Section 6.9 now takes a smooth connected affine group scheme of finite type, which is what its three locators in Mil15 and its suppliers cover, and its two uses (6.6 and 8.3) are about affine groups; the existence theorem carries Borel's 18.2 as an attribution beside Mil15, Theorem 18.65; the example in 5.1 points to the Check that defines Rosenlicht's group. There is no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- R01 — repaired: "Let `G` be a smooth connected affine group scheme of finite type over `k`" (6.9, line 1360); "for affine `G`" is gone after the Tau Ceti declaration, and "such groups" for `f : G → H` now means affine ones.
- C01 — repaired: "(Mil15, Theorem 18.65; Bor91, 18.2, attribution)" (6.9, line 1361), in the form the README uses for texts cited by locator only; [Bor91] is in the References.
- N01 — repaired: "Rosenlicht's group (the first Check below) lies in `𝔾_a²`" (5.1, line 916); the first Check of 5.1 is the one headed Rosenlicht's group.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 6.9, existence of a `k`-torus `T` with `T_(k̄)` maximal, `G` smooth connected affine | `G = 1`; `G` unipotent; `G = Res_(k′/k) 𝔾_m`, `k′/k` purely inseparable of degree `p` | `T = 1`; `T = 1`, `G_(k̄)` has no torus; `T = 𝔾_m`, `G_(k̄) = 𝔾_m × 𝔾_a^(p−1)`, torus rank 1 | holds; hypotheses equal Mil15's (connected group variety, affine by its standing convention) | none |
| 6.9, maximal among `k`-tori ⇒ maximal over every `K/k` | step of Mil15 18.66 for affine `G`; abelian variety (control, now excluded) | `G/T` without torus ⇒ `(G/T)_(k̄)` unipotent holds for affine groups; for an abelian variety `T = 1` and `G_(k̄)` is not unipotent, and the statement no longer covers it | holds as stated | none |
| 6.9, image of `T` under surjective `f : G → H` | `G = 𝔾_m × 𝔾_a → 𝔾_m` (projection); `G → 1` | `f(T) = 𝔾_m`, maximal; `f(T) = 1`, maximal in the trivial group | holds; both groups affine | none |
| 6.9 as used by 6.6 (second bullet) and 8.3 | the groups there | `k`-groups, affine by the Conventions (line 57): inside the new hypothesis | covered | none |
| 5.1, last bullet: a smooth connected subgroup of a group with (S) need not have (S) | `U = {yᵖ = x − axᵖ} ⊂ 𝔾_a²`, `a ∉ kᵖ` | `𝔾_a²` has (S); `U` has (W) by 3.6 (principal part `yᵖ + axᵖ` without nontrivial zero), `U ≠ 1`, so not (S); the pointer lands on that Check | holds | none |

The rows for the untouched statements stand as in the previous review, of `cd5c015`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | ReductiveGroups Layer 3; AnabelianGeometryAndNonabelianChabauty, Layer 2, 'Unipotent groups and their homogeneous quotients in characteristic zero', (a) | yes, on main | yes; the citations are unchanged, only the pointer inside the last bullet changed | — |
| 6.9 | ReductiveGroups Layers 3, 4 and §7.1 | yes, on main ("7.1 Borel subgroups and maximal tori" under "Layer 7: structure theory") | yes: affine groups of finite type, which is now the generality of 6.9 | — |

- Source locators checked against the text: 3. Mil15, Prop. 18.64, Theorem 18.65 and Prop. 18.66 (Mil15 lines 13403–13423, printed pp. 329–330): the standing hypothesis there is a connected group variety over an arbitrary field, and the proof of 18.65 is two lines with a pointer to Springer, so a second locator is in place. Of the seeded sample, 5.1 and 6.9 fall in the changed text; 5.1's changed bullet has no locator.
- Library declarations opened at the pin: 1. `TauCeti.HopfIdeal.exists_isMaximalTorus` (`TauCeti/Algebra/AlgebraicGroup/Torus/Existence.lean`), a statement about Hopf ideals, so about affine groups, as 6.9 now says.
- Cross-roadmap citations resolved on main: 2 rows above; the citation tool lists none as unresolved.
- The record: the change since `cd5c015` touches no heading, no layer and no Lean line; against the merge base the head still has the same 9 layers, with four sections added.
- Overlaps: one other open pull request changes this folder (a marking of the core roadmaps) and merges cleanly with this one; no id is dropped on either side.
- Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdditivePolynomialsAndWoundUnipotentGroups/Suggested.lean` gives 11 `declaration uses sorry` warnings and nothing else. Automatic checks: all passed at this head; the only note is the bare `import Mathlib`.
- The pull request's text: its sentence on 6.9 ("maximal tori over any field and their images (Mil15, Theorem 18.65, Props. 18.24 and 18.66)") and its paragraph on the example moved to 5.1 agree with the head; the added attribution changes nothing they state.

Overlap check: read ReductiveGroups, GroupSchemesOverABase, ReductiveGroupsPartIII; 6.9 names ReductiveGroups Layer 7 as the layer where it would belong, and none of the three states it; nothing shared.

Source independence: changed passages only; 2 passages (the statement of 6.9, the last bullet of 5.1) compared with 1 source (Mil15), none shared; the arrangement was not compared, since the change adds, removes or reorders no layer. Bor91 is cited by locator only and was not read.

Research link: Layers 3–6 are the Rosenlicht–Tits theory of wound unipotent groups as in Oesterlé (1984) and Conrad (2015); Layer 9's compactness results feed Conrad's finiteness theorems over function fields (2012); Rosengarten (2023) builds on it. Rests on the README's summary and sources; Con15 and Oes84 were read.

## Not verifiable

- Bor91, 18.2 (6.9, the existence of a maximal torus defined over `k`): cited as an attribution; the text is not available to read, so the number was not checked against it. The statement was checked against Mil15, Theorem 18.65.
- CGP15, Appendix C and Prop. 1.1.9(1) (6.7, 6.8): cited as attributions, the text is not available to read; unchanged since the previous review.

## Source issues

- **Gap** in Mil15 at Theorem 18.65, printed p. 329: the source says the existence of a geometrically maximal torus follows in the nilpotent case from its 17.55 and defers the general case to a later version; it should be a proof, for which it points to Springer 1998, 13.3.6; affects the proof.

## For the human reviewers

- none
