# Review of EquivariantIntersectionTheory (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 66 lines changed since `cd123f8`: accepted, with no finding. The two repairs asked of the pull request are made (the description now gives the generality of §1.5, and the `Suggested.lean` docstring names 1.5 among the targets not statable), and the citations of SchemeAndStackFoundations §5.13 that arrived with the merge of main are correct. Two small corrections and one format note remain, none blocking; nothing is left for a human to decide.

## C01 — The pinned Tau Ceti now proves the nine Layer 0 statements that `Suggested.lean` still states with `sorry`

The merge of main moved the Tau Ceti pin, and at the new pin every theorem of `Suggested.lean` is in the library, so the file's opening sentence ("states the roadmap's headline theorems against the pinned Mathlib, each with `sorry`") describes statements that are no longer open, and the Layer 0 items of the README do not say what realises them. At the pin: `TauCeti.GradedAlgebra.mem_homogeneousUnitDegrees_iff` and `eq_map_mulLeft_of_isUnit_mem` (`TauCeti/RingTheory/GradedAlgebra/Homogeneous/Units.lean`), `LaurentPolynomial.isUnit_iff` for a ring without zero divisors (`TauCeti/Algebra/Polynomial/Laurent/Units.lean`), `exists_isUnit_mem_of_connected` (`.../Homogeneous/Generator.lean`), `awayGrading` with its `GradedAlgebra` instance (`.../GradedAlgebra/Localization/Away.lean`), `homogeneousUnitDegrees_weightedHomogeneousSubmodule` and `homogeneousUnitDegrees_awayGrading_weightedHomogeneousSubmodule_of_prime` (`TauCeti/RingTheory/MvPolynomial/WeightedHomogeneous/HomogeneousUnits.lean`), `depressedDiscr_mem` and `depressedDiscr_prime` (`TauCeti/RingTheory/Polynomial/Resultant/GenericDepressed/Basic.lean`; the latter over a domain with `2 ≠ 0` and `m` invertible, which covers characteristic zero).

The items stay in the README with their statements. The smallest change: add to each of 0.1–0.5 a line `*In Tau Ceti:*` with these names, and drop the restatements from `Suggested.lean`, its docstring saying that Layer 0 is realised in the library. This can be a separate pull request.

## C02 — Untouched text: "No roadmap on main cites this one" (README, Downstream consumers, line 593) is false on main

Carried from the previous review. On main, AbelianSchemesAndArithmeticModuli (§§1.1, 1.4), GroupSchemesOverABase (1.1, 1.3), StableReductionPartII (§§1.4, 2.1, 2.2, 2.4) and VirtualFundamentalClass cite this roadmap, and with this pull request ProjectiveModelsAndPeriodBoundsOnShimuraVarieties 9.1 uses §1.5. Replace the sentence by these roadmaps and the sections each cites; a separate pull request would do.

## N01 — No Check of §1.5 tests the two hypotheses that make it true

Carried from the previous review. Both Checks still pass if the invertibility of `|G|` is dropped or "inertia group" is read as "stabiliser". Two that would fail: in characteristic `p`, `ℤ/p` on `ℙ¹` by `t ↦ t + 1` acts trivially on the fibre of `O([∞])` at `∞`, yet that sheaf has degree `1 ∉ pℤ`; and for `t ↦ −t` over a field with a non-square `a`, the closed point `t² = a` is fixed with trivial inertia group.

<details><summary>What was checked</summary>

The worker's automatic checks all pass at this head and none was set aside. The dependency check reports no upward or cyclic edge. `Suggested.lean` changed in its module docstring only; it elaborates with nine `sorry` warnings and no error. Since `cd123f8` the pull request's own change to the folder is that docstring; the other changed lines (the §5.13 citations in 2.1, 2.2, the Layer 2 dependencies, the scope table and the supplier contracts, and the generated progress and status files) are main's, taken by the merge. The description was read against the head: its sentence on §1.5 now gives the section's generality.

</details>

## Previous findings

The previous review had no finding (R); its small corrections and format note are accounted for here.

- C01 (description, generality of §1.5) — repaired: the description now reads "in EquivariantIntersectionTheory §1.5 for a finite group of order invertible in the base field acting on a projective scheme, and for invertible sheaves".
- C02 (docstring omits 1.5) — repaired: "and 1.5 (descent to the quotient by a finite group) … 1.5 lacks in addition the quotient `X/G` of a projective scheme by a finite group (§1.17)".
- C03 (Downstream sentence) — not repaired: line 593 still reads "No roadmap on main cites this one."; written again as C02.
- N01 (Checks of §1.5) — not repaired: the two Checks of §1.5 are unchanged; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.2, homotopy invariance cited as `chow_affine_bundle` of SchemeAndStackFoundations §5.13 | `pr : X × 𝔸¹ → X`; `𝔾_m` on `𝔸¹`, weight 1 | §5.13: `p^* : CH_k(X) ≅ CH_{k+r}(E)`, constant rank `r`; `r = 1`: `CH_k(X) ≅ CH_{k+1}(X × 𝔸¹)`; `A^*_{𝔾_m}(𝔸¹) = A^*_{𝔾_m}(pt) = ℤ[t]` | §5.13 owns the isomorphism; §5.2 only surjectivity | none |
| 2.1, independence of `(V, U)` needing §5.13 | `𝔾_m` on a point, `i = −1`, `l = 2, 3` | `A_0(ℙ¹) = ℤ`, `A_1(ℙ²) = ℤ`; the double fibration compares through vector bundles, needing injectivity of `p^*` | needs line now lists the owner | none |
| Docstring: 1.5 not statable | `Suggested.lean` imports; pin | file imports Mathlib only; linearised sheaves, `actionQuotient`, `Stacks.QCoh`, the quotient of §1.17 are README names of SchemeAndStackFoundations §§1.13, 1.17, 1.21, 1.22 | reason holds | none |
| Layer 0 theorems against the pin | nine theorems of `Suggested.lean` | each has a library declaration at the pin (files in C01); `depressedDiscr_prime`: domain, `2 ≠ 0`, `m` a unit ⊇ `CharZero` field | realised in the library | C01 |
| Downstream sentence | roadmaps on main | four roadmaps on main cite this one | false, untouched | C02 |

The rows for untouched statements stand as in the previous review, of `cd123f8`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | SchemeAndStackFoundations §§5.1, 5.2, 5.13 | yes, on main | yes | §5.13 "Homotopy invariance for vector bundles" owns `chow_affine_bundle`; §5.2 flat pullback, localisation |
| 2.2 | SchemeAndStackFoundations §§5.2–5.6, 5.13 | yes, on main | yes | §5.2 `localization_exact`, §5.4 projective bundles, §5.13 the isomorphism for finite locally free sheaves of constant rank |
| Layer 2 Dependencies, scope table, supplier contracts | SchemeAndStackFoundations §5.13 | yes, on main | yes | same section |

- Source locators checked against the text: none new; the change adds no source locator.
- Library declarations opened at the pin: 9 (the files named in C01).
- Cross-roadmap citations resolved on main: SchemeAndStackFoundations §5.13 (and §5.2, which hands `chow_affine_bundle` to §5.13); this pull request does not change that roadmap.
- Dependency check, verbatim: `depcheck: 37 roadmaps, 164 edges, 0 problem(s)`.
- Automatic checks at this head: all pass.
- Elaboration: `lake env lean` on `Suggested.lean`: nine `sorry` warnings, no error.
- Record check: against the merge base the head removes no heading and no Lean declaration and adds §1.5.

Overlap check: read VirtualFundamentalClassPartII, VirtualFundamentalClass, SchemeAndStackFoundations (main), WeightedBlowUps; nothing shared. The open pull request that marks the core roadmaps merges cleanly with this one.

Source independence: changed passages only; 2 passages compared (the amended docstring bullet, the §5.13 citation sentences) with 0 sources, the change citing none; largest share eg1998, 11 of 32 source citations in the layers; arrangement not compared, no layer being added, removed or reordered.

Research link: Layers 2–3 build the equivariant Chow groups of Edidin–Graham 1998, used by Arsie–Vistoli 2004 and Edidin–Hu 2025 for stacks of hyperelliptic curves, and recover `Pic M_{1,1} = ℤ/12` (Fulton–Olsson 2010). §1.5 is the finite-group case of Kempf's descent lemma (Drezet–Narasimhan 1989; Alper 2013, Theorem 10.3). Rests on the README, eg1998 and Alper 2013.

## Not verifiable

- Drezet–Narasimhan 1989, printed page 63 of Théorème 2.3: as in the previous review, only the HAL text with its own pagination was read; untouched by this change.

## Source issues

- **Misprint** in Drezet–Narasimhan 1989 at Théorème 2.3 (HAL text, page 11): the statement introduces the equivariant bundle under one letter and asserts descent for a bundle under another letter; it should be the first letter in both places; affects nothing.

## For the human reviewers

- none
