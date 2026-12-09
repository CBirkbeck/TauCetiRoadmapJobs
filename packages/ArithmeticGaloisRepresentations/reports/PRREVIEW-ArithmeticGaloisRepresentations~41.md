# Review of ArithmeticGaloisRepresentations (pull request #4811 at a1addea)

**Verdict:** accepted

**Summary.** An incremental re-review of the 32 lines changed since `fd47e42`, of the library pins that the merge of `main` moved, and of the pull request's text. The three small corrections of the previous review are repaired: §2.1 now cites declarations that exist at the pins, with hypotheses that cover the infinite algebraic extensions the target is stated for, and the new supplier contract with SubspaceTheorem says what §§0.1 and 0.2 of that roadmap state. No finding; two small corrections (the description does not mention these edits, and the pin move left three exterior-power names of §1.2 behind) and one format note carried over, none blocking. Nothing is left for a human to decide.

## C01 — The description does not state the changes to §2.1 and the new supplier contract of this roadmap

The description's only sentence about this folder is "One sentence of a module docstring in `ArithmeticGaloisRepresentations/Suggested.lean` replaces a gap token by the citation", and it presents the consumer roadmaps as changed by gap citations only. At this head the folder also changes text that concerns no gap: in §2.1 *Absolute-value places* six library names are replaced or reworded (lines 1176, 1210–1213, 1239–1248), and `## Exact supplier contracts` gains the subsection `### From TauCetiRoadmap.SubspaceTheorem` (line 5629), the one heading the folder adds. A reader of the description does not learn of either.

A sentence such as this would settle it: "In ArithmeticGaloisRepresentations, §2.1 cites, for existence and conjugacy of places over an infinite place and for the finite/infinite dichotomy, declarations that exist at the pins (Mathlib's `NumberField.InfinitePlace.comap_surjective` and `exists_smul_eq_of_comap_eq`, Tau Ceti's `AbsoluteValue.isNonarchimedean_of_liesOver` and `NumberField.InfinitePlace.not_isNonarchimedean`), and the supplier contracts gain a subsection for SubspaceTheorem §§0.1–0.2, which §2.1 already consumed."

## C02 — After the pin move, three exterior-power names in §1.2 (`README.md`, lines 233–235) are in neither library

The head merges the move of the pins, and with it the exterior-power scalar-extension comparison went to Mathlib. `TauCeti.exteriorPower.equivBaseChange`, `TauCeti.exteriorPower.equivBaseChange_symm_tmul_ιMulti` and `TauCeti.exteriorPower.equivBaseChange_map` existed at the previous Tau Ceti pin (`TauCeti/LinearAlgebra/ExteriorPower/BaseChange.lean`) and occur nowhere at this one, so a reader who searches for them finds nothing. The mathematics of the paragraph is unaffected.

At the pins the comparison is Mathlib's `exteriorPower.baseChangeEquiv : S ⊗[R] ⋀[R]^i M ≃ₗ[S] ⋀[S]^i (S ⊗[R] M)` (`Mathlib/LinearAlgebra/ExteriorPower/BaseChange.lean`), in the direction opposite to the old Tau Ceti equivalence; the pure-tensor formula is Mathlib's `exteriorPower.baseChangeEquiv_tmul_ιMulti` (now a formula for the map itself, not its inverse), and naturality is Tau Ceti's `TauCeti.exteriorPower.baseChangeEquiv_symm_map`, still in `TauCeti.LinearAlgebra.ExteriorPower.BaseChange`. Replacing the three names, and "its inverse's pure-tensor formula" by "its pure-tensor formula", makes the sentence true at the pins. The README on `main` has the same sentence, so this can equally be a separate pull request.

## N01 — Untouched text: the References entry for Neukirch (`README.md`, line 5919) lists only Ch. VII

§2.1 cites Neukirch Ch. I §9 and Ch. II §§3, 6, 8, 9, but the entry gives only "Ch. VII, §§7–8".

## Previous findings

- The previous review (at `fd47e42`) had no finding (no R-numbered point). Its small corrections are repaired: C01, line 1176 now reads "(a valuation this target defines for every nonarchimedean real absolute value)"; C02, the four absent names are replaced by `NumberField.InfinitePlace.comap_surjective`, `NumberField.InfinitePlace.exists_smul_eq_of_comap_eq`, `AbsoluteValue.isNonarchimedean_of_liesOver` and `NumberField.InfinitePlace.not_isNonarchimedean`, all at the pins; C03, `### From TauCetiRoadmap.SubspaceTheorem` is added. The repairs introduce no new problem. Its N01 is not repaired and is repeated as N01.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| §2.1: over an infinite place, existence is `InfinitePlace.comap_surjective`, "neither assumes `L/K` finite" | Signature: fields `k`, `K`, `[Algebra k K] [Algebra.IsAlgebraic k K]`, no finiteness. `K = ℚ`, `L = ℚ̄`: algebraic, so the real place of `ℚ` is a restriction | Holds |
| §2.1: over an infinite place, transitivity is `InfinitePlace.exists_smul_eq_of_comap_eq` | Signature: `[IsGalois k K]` only; action `(σ • w) x = w (σ.symm x)`, the README's `w (σ⁻¹ • x)`. `ℚ(√2)/ℚ`: `√2 ↦ −√2` swaps the two real places. `ℚ(2^(1/3))/ℚ`: real and complex place, trivial group, not conjugate; the README assumes `IsGalois` | Holds; hypothesis needed and present |
| §2.1: finite ⇔ `w.under ℚ` is `p`-adic, by `isNonarchimedean_of_liesOver` and `InfinitePlace.not_isNonarchimedean` | `ℚ(i)`, the place over `2`: `w(2) = 1/2 ≤ 1`, nonarchimedean; an infinite place: `v(2) = 2 > 1`, so not nonarchimedean; a restriction of a nonarchimedean value is nonarchimedean | Both directions covered |
| §2.1: a finite place is a valuation `L → ℝ≥0`, defined for nonarchimedean absolute values | `2`-adic: `w(x + y) ≤ max`; the real absolute value: `\|1 + 1\| = 2 > max(1, 1)`, not a valuation | Restriction to nonarchimedean needed and stated |
| Contract, SubspaceTheorem §0.1 with `K = ℚ` | `ℚ(i)`, `𝔓 = (1 + i)`: `e f = 2`, `w = \|·\|_𝔓^(1/2)`, `w(2) = (1/4)^(1/2) = 1/2 = \|2\|_2`; `[F_v : ℚ_p] = e f = 2`, the exponent §2.1 uses | Agree |
| Contract, SubspaceTheorem §0.2: `(g • w) x = w (g⁻¹ • x)`, restriction to `R` unchanged | `(g • (h • w)) x = w(h⁻¹ g⁻¹ x) = ((g h) • w) x`, a left action; with `g` for `g⁻¹` it fails on `S₃`. `g⁻¹ • (r • 1) = r • 1` under `SMulCommClass G R F` | Agree with §2.1's action |

The rows for untouched statements stand as in the previous review, of `fd47e42`.

- Seeded sample: none of the fifteen sampled targets lies in the changed passages (§2.1 *Absolute-value places*, the SubspaceTheorem contract) or depends on them; not re-verified. The changed passages add no source locator; the README flags none as unverified.
- Library declarations opened at the pins: 12. Mathlib `NumberField.InfinitePlace.comap_surjective` and `exists_smul_eq_of_comap_eq` (`Mathlib/NumberTheory/NumberField/InfinitePlace/Ramification.lean`), `AbsoluteValue.under` and `AbsoluteValue.LiesOver` (`Mathlib/Analysis/Normed/Ring/WithAbs.lean`), `exteriorPower.baseChangeEquiv` (`Mathlib/LinearAlgebra/ExteriorPower/BaseChange.lean`); Tau Ceti `AbsoluteValue.isNonarchimedean_of_liesOver` (`TauCeti/Analysis/AbsoluteValue/Nonarchimedean.lean`), `NumberField.InfinitePlace.not_isNonarchimedean` (`TauCeti/NumberTheory/NumberField/InfinitePlace/Basic.lean`), `Rat.AbsoluteValue.IsStandard` and `AbsoluteValue.IsEquiv.eq_of_isStandard` (`TauCeti/Analysis/AbsoluteValue/Equivalence.lean`), `Valuation.toAbsoluteValue` (`TauCeti/RingTheory/Valuation/AbsoluteValue.lean`), `NumberField.existsUnique_finitePlace_rpow_inv_eq_of_liesOver` (`TauCeti/NumberTheory/NumberField/PlacesOver/FinitePlace.lean`), `NumberField.FinitePlace.relativeAbsValue` (`TauCeti/NumberTheory/NumberField/PlacesOver/Relative.lean`). The other Mathlib names of the *Needs:* line of §2.1 were found by name at the new pin.
- Pins: the head merges the move of the Tau Ceti and Mathlib pins; the two changed import lines of `Suggested.lean` (`…RamificationGroup.Basic`, `…Point.Galois.Basic`) come from `main` and name modules that exist at the new pin. Names in the README that the move left behind: the three of C02; no other was found among the names the citation search could not resolve (the rest are this roadmap's proposed names, as in earlier rounds).
- Cross-roadmap citations resolved: 2. SubspaceTheorem §0.1 (classification over a finite and an infinite place; "nonarchimedean exactly when `v` is finite") and §0.2 (the action of a group with `MulSemiringAction G F`, and `(g • w).under R = w.under R`), read on `main`, which the head's copy equals; the roadmap is on `main`, so it is a legitimate supplier of a roadmap on `main`.
- Record: against the merge base the folder changes 67 lines; no layer, heading, item or Lean declaration removed or retitled; one heading added (the SubspaceTheorem contract); against the merge base `Suggested.lean` changes one docstring sentence only.
- Pull request text: title and the sentence on this folder's Lean file agree with the head; what the description omits is C01. Read in the live description as well as in the quoted copy, which is cut. Every changed file of the pull request lies under `TauCetiRoadmap/`, in folders the pull request owns.
- Dependency check: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean` at the new pins: 20 `declaration uses sorry` warnings, nothing else. Automatic checks: all passed. No Lean statement changed, so no signature was re-compared.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties (scopes as read in the earlier rounds; the change bears on none of them); the classification of absolute values over a place and the group action on absolute values are owned by SubspaceTheorem §§0.1–0.2 and cited here, §2.1 owning only the `ℚ`-normalised places, their valuation rings and decomposition groups; nothing shared. No open pull request drops an id this README cites, this pull request drops none, and the open pull requests that conflict with this one do so in other folders only.

Source independence: changed passages only; 3 changed passages (the valuation clause and the infinite-place sentence of §2.1, the SubspaceTheorem contract) compared with SubspaceTheorem §§0.1–0.2 and with no source (they add no locator), none shared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language (Frobenius polynomials, Weil–Deligne representations, conductors, image conditions) in which Serre's modularity conjecture (Serre 1987; Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021) are stated; rests on the README's summary and its sources.

## Not verifiable

- Neukirch, *Algebraic Number Theory*, Ch. II, §§3, 8 and 9 (the locator of the §2.1 target, untouched) is not among the texts held and was not read.
- That the conflicting open pull requests do not conflict inside this folder is taken from the computed overlap list, not from merging the heads by hand.

## Source issues

- none

## For the human reviewers

- none
