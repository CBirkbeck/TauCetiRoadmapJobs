# Review of AdditivePolynomialsAndWoundUnipotentGroups (pull request #5442 at 3d88a74)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `7ab7dee`: accepted, with no finding. The change is punctuation in the *Needs:* lines of 6.1, 6.3 and 6.6: a semicolon now separates the library item "Tau Ceti density of separable points" from the roadmap's own sections 6.7, 6.8, 3.8 and 6.9 that follow it, so those sections no longer read as Tau Ceti items. No statement, locator or Lean line changed. There is no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- none: the previous report, of `7ab7dee`, had no finding, small correction or format note to carry.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Tau Ceti density of separable points, as the three *Needs:* lines cite it | `X = 𝔾_a` over `𝔽_p(t)`; `X = {xᵖ = t·yᵖ} ⊂ 𝔾_a²` (not smooth, control) | `X(k_s) = k_s`, infinite, dense in the line; control: `X(k_s) = {0}`, not dense in a curve, and the declaration requires `Smooth f` | holds; library item, correctly separated from the sections after it | none |
| 6.1, third bullet, with 6.7 as cited: `cckp(G)` is the identity component of the largest smooth subgroup of the `p`-torsion of the centre | `G = U_3`, `p` odd; `G = ℤ/p`; `{xᵖ = t·yᵖ}` under `k(t^(1/p))` (control for 6.7) | `Z[p] = Z ≅ 𝔾_a`, smooth connected, so `Z`; `ℤ/p` smooth, identity component `1`; control: `G^sm = 1` over `k`, a line over `k(t^(1/p))`, inseparable | agrees with both Checks of 6.1; 6.7 is separable-only as stated | none |
| 6.6, first bullet, with 6.8 and 6.9 as cited | `G = U_n`; `G = Res_(k′/k) 𝔾_m`, `k′/k` purely inseparable of degree `p` | `R_us,k = U_n = R_u,k(G)_split`; `R_u,k = 1`, so `R_us,k = 1` and the quotient is trivial, with (W) | holds; Con15, Cor. 3.12 states it for smooth connected affine `G` | none |
| Order of work after the change | edges 6.1 → 6.7, 6.3 → 6.7, 6.6 → 6.8, 3.8, 6.9 | *Needs:* of 6.7, 6.8, 6.9 and 3.8 name no section of Layer 6 at or before 6.6 | no cycle | none |

The rows for the untouched statements stand as in the previous review, of `7ab7dee`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1 | ReductiveGroups Layers 3 and 5 | yes, on main | yes: subgroups, quotients and images; unipotent groups | unchanged by the diff |
| 6.1 | SchemeAndStackFoundations §0.11, §1.24 | yes, on main ("0.11 Descent along field extensions …", "1.24 Semilinear automorphisms, Galois descent …") | yes: Galois descent of the Galois-stable subgroup | unchanged by the diff |
| 6.3 | ReductiveGroups Layer 3 | yes, on main | yes | unchanged by the diff |
| 6.6 | ReductiveGroups Layer 4, Layer 5 ('Radical descent and quotient comparison'), Layer 9D, 'Native unipotent radical' | yes, on main (the bold item in Layer 5; "9D.9 Pseudo-reductive groups"; the heading "Native unipotent radical") | yes: the Layer 5 item proves the radical commutes with separable algebraic extensions, which is what 6.6 takes from it; other separable extensions are 6.8 | unchanged by the diff |
| 6.6 | SchemeAndStackFoundations §1.15 | yes, on main ("1.15 Torsors, torsor classes and the multiplicative group") | yes: triviality of the torus torsor over the affine line | unchanged by the diff |

- Source locators checked against the text: 3, for the sampled sections whose *Needs:* lines changed. Con15, Cor. 3.3 (Con15 line 637) for 6.3; Con15, Cor. 3.12 (line 849) and Example 2.9 (line 509) for 6.6. Each supports the statement as written. The changed lines themselves carry no locator.
- Library declarations opened at the pin: 1. `AlgebraicGeometry.Scheme.Hom.denseRange_rationalSections` (`TauCeti/AlgebraicGeometry/Morphisms/Smooth/RationalPoint.lean`): `k` separably closed, `f` smooth, dense range of the rational sections; it is the item the three lines name, and the Tau Ceti contracts list it.
- Sections named after the new semicolons: 6.7, 6.8, 6.9 and 3.8 all exist at this head under those numbers, and the parentheses that follow ("non-algebraic separable extensions", "second bullet") describe what they hold.
- Cross-roadmap citations resolved on main: 5 rows above; the citation tool lists none as unresolved.
- The record: the change since `7ab7dee` touches no heading, no layer and no Lean line; against the merge base the head has the same 9 layers, with four sections added.
- Overlaps: one other open pull request changes this folder (a marking of the core roadmaps) and merges cleanly with this one; no id is dropped on either side. No file outside the pull request's nine roadmap folders changes.
- Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdditivePolynomialsAndWoundUnipotentGroups/Suggested.lean` gives 11 `declaration uses sorry` warnings and nothing else. Automatic checks: all passed at this head; the only note is the bare `import Mathlib`. The pull request's text: its sentence that the *Needs:* of 6.1–6.6 "name the Tau Ceti density of separable points" agrees with the head, and a change of punctuation needs no sentence.

Overlap check: read ReductiveGroups, GroupSchemesOverABase, ReductiveGroupsPartIII; the changed lines name no new object, and none of the three states 3.8 or 6.7–6.9; nothing shared.

Source independence: changed passages only; 3 passages (the *Needs:* lines of 6.1, 6.3 and 6.6) compared with 1 source (Con15), none shared, the lines being lists of section numbers and library items; the arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: Layers 3–6 are the Rosenlicht–Tits theory of wound unipotent groups as in Oesterlé (1984) and Conrad (2015); Layer 9's compactness results feed Conrad's finiteness theorems over function fields (2012); Rosengarten (2023) builds on it. Rests on the README's summary and sources; Con15 and Oes84 were read.

## Not verifiable

- Bor91, 18.2 (6.9) and CGP15, Appendix C and Prop. 1.1.9(1) (6.7, 6.8): cited as attributions, the texts are not available to read; unchanged since the previous review.

## Source issues

- none

## For the human reviewers

- none
