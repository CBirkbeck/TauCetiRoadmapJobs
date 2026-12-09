# Review of ArithmeticGaloisRepresentations (pull request #4811 at fdb3467)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 77 changed lines since `b1afaa5`. Checked: the citations of ClassFieldTheory §7.1 that replace `gap:unit-filtration-reciprocity` in §3.2, in Scope and ownership, in the supplier contracts and in the module docstring of `Suggested.lean`; the library names the change puts into §§1.1 and 2.1; the new supplier contract with SubspaceTheorem; and the pull request's text. Every changed statement is true and every name it cites exists at the pins. No finding; one small correction (three hunks of §2.1 replace Tau Ceti names that exist at the pins, and one of them no longer names the declaration that realises the item) and one format note on untouched text, neither blocking. Nothing is left for a human to decide.

## C01 — §2.1 drops Tau Ceti names that exist at the pins; the valuation of a finite place is `AbsoluteValue.toValuation`, which the head no longer names

In §2.1 *Absolute-value places* (`README.md`, line 1262) the head reads "(a valuation this target defines for every nonarchimedean real absolute value)" where `main` reads "(`AbsoluteValue.toValuation`, defined for every nonarchimedean real absolute value)". The pinned Tau Ceti declares exactly that: `AbsoluteValue.toValuation`, for `w : AbsoluteValue R ℝ` with `IsNonarchimedean w`, a `Valuation R ℝ≥0` with the values of `w` (`TauCeti/RingTheory/Valuation/AbsoluteValue.lean`). A reader of the head is told the valuation is still to be defined and cannot find the declaration that realises it. Restoring `main`'s clause repairs it.

The two other replacements in §2.1 are true as written and need no change, but they too were made for an earlier pin. The names `main` has all exist at this one, without any finiteness of `L/K`: `NumberField.nonempty_setOf_liesOver_infinitePlace` (`[Algebra.IsAlgebraic K F]`; `TauCeti/NumberTheory/NumberField/PlacesOver/InfinitePlace/Basic.lean`), `NumberField.exists_smul_eq_of_liesOver_infinitePlace` (`[IsGalois K F]`; `TauCeti/NumberTheory/NumberField/PlacesOver/Galois.lean`), `AbsoluteValue.isNonarchimedean_iff_of_liesOver` (`TauCeti/Analysis/AbsoluteValue/Nonarchimedean.lean`) and `NumberField.isInfinitePlace_iff_of_liesOver`. The first two state existence and conjugacy for absolute values lying over an infinite place, the objects of §2.1, and are proved from the Mathlib lemmas the head cites, so `main`'s sentence needs no passage "through the bijection". Restoring `main`'s text in these hunks as well would be the smaller change; the description's phrase "declarations that exist at the pins" would then go, since the names on `main` exist there too.

## N01 — Untouched text: the References entry for Neukirch (`README.md`, line 6171) lists only Ch. VII

§2.1 cites Neukirch Ch. I §9 and Ch. II §§3, 6, 8, 9 (lines 1175, 1202, 1227, 1321), but the entry gives only "Ch. VII, §§7–8".

## Previous findings

- The previous review (at `a1addea`) had no finding. Its C01 (the description did not state the changes to §2.1 and the new supplier contract) is repaired: the description now has the paragraph "In ArithmeticGaloisRepresentations, besides the citations of ClassFieldTheory §7.1 …", which names the §2.1 declarations, the §1.2 exterior-power names and the SubspaceTheorem subsection. Its C02 is repaired: lines 231–235 now read "Use Mathlib's exterior-power scalar-extension comparison `exteriorPower.baseChangeEquiv`, its pure-tensor formula `exteriorPower.baseChangeEquiv_tmul_ιMulti`, and Tau Ceti's naturality `TauCeti.exteriorPower.baseChangeEquiv_symm_map`", all three at the pins. Its N01 is not repaired; it lies in untouched text and is repeated as N01.
- The 288 lines by which the folder differs from `a1addea` are, apart from that repair of five lines, sections that came with the merge of `main` (§§1.15–1.17, 6.7, 7.13 and others); they are `main`'s text and are not part of the change.

## Verified sound

| Statement | Instances and computed values | Result |
| --- | --- | --- |
| §1.1, exterior powers: `B ⊗_A ⋀^r_A M ≅ ⋀^r_B (B ⊗_A M)` is Mathlib's `exteriorPower.baseChangeEquiv`, with "its pure-tensor formula" | Pinned type `S ⊗[R] ⋀[R]^i M ≃ₗ[S] ⋀[S]^i (S ⊗[R] M)`: the README's direction. Formula: `s ⊗ ιMulti m ↦ s • ιMulti (1 ⊗ m_j)`, for the map itself. `M = A²`: `r = 2` gives rank 1 both sides, `r = 3` gives 0 | Holds |
| §1.1: naturality is `TauCeti.exteriorPower.baseChangeEquiv_symm_map` | Opened: the inverse comparison intertwines `map n (f.baseChange A)` and `(map n f).baseChange A`; `f = id` gives `x = x` | Holds |
| §2.1: over an infinite place, existence and conjugacy are Mathlib's `comap_surjective` and `exists_smul_eq_of_comap_eq`, "neither assumes `L/K` finite" | Signatures: `[Algebra.IsAlgebraic k K]`, resp. `[IsGalois k K]`. `ℚ(√2)/ℚ`: two real places, swapped by `√2 ↦ −√2`. `ℚ(2^(1/3))/ℚ`: one real, one complex, trivial group; not Galois, excluded | Holds |
| §2.1 *Needs*: `isNonarchimedean_of_liesOver`, `InfinitePlace.not_isNonarchimedean` | `ℚ(i)` over `2`: `w(2) = 1/2 ≤ 1`; an infinite place: `v(2) = 2 > 1 = max(v 1, v 1)` | Both exist; both directions covered |
| §2.1: a finite place is a valuation `L → ℝ≥0` | Pinned `AbsoluteValue.toValuation` needs `IsNonarchimedean w`; the real absolute value has `\|1 + 1\| = 2 > 1`, no valuation | True; the name is missing (C01) |
| §3.2: `a(χ) = characterConductorExp (χ ∘ artinMap)` by ClassFieldTheory §7.1 | Tame quadratic over `ℚ_p`: `u = 0`, trivial on `U^1` not `U^0`, both `1`. `ℚ₂(i)/ℚ₂`: `u = 1`, `G^1 ≠ 1 = G^2`, trivial on `1 + 4ℤ₂`, both `2 = 1 + u`. Unramified: both `0` | Holds |
| Contract, ClassFieldTheory §7.1: `normResidue_map_unitFiltration`, `map_artinMap_unitFiltration_eq_upper`, every `n ≥ 0`, either characteristic | Both stated in ClassFieldTheory's README §7.1 and its `Suggested.lean` for `IsNonarchimedeanLocalField K`, `n : ℕ`. "Closure of the image": the image is compact in a Hausdorff group, so closure = image. `n = 0`: units onto inertia | Agree |
| *Needs* of §3.2: RamificationOfCompleteDiscretelyValuedFields §4a.1 agrees on a local field with ClassFieldTheory's absolute filtration | §4a.1's local-field bullet and that roadmap's Scope paragraph state the agreement with "ClassFieldTheory Layer 7's" filtration; ClassFieldTheory takes no input from it | Agree; no cycle |
| Contract, SubspaceTheorem §§0.1–0.2 | Unchanged since the previous review. `ℚ(i)`, `𝔓 = (1 + i)`: `e f = 2`, `w(2) = (1/4)^(1/2) = 1/2 = \|2\|_2`. `(g • (h • w)) x = w(h⁻¹g⁻¹x) = ((gh) • w) x`, a left action | Agree |

- Seeded sample: of the fifteen sampled targets only "1.1 Continuous representations" contains a changed passage (the exterior-power paragraph), which carries library names and no source locator; they were opened at the pins. The other fourteen lie in untouched text the change does not affect; not re-verified. The changed passages add no source locator; the README flags none as unverified.
- Library declarations opened at the pins: 13. Mathlib `exteriorPower.baseChangeEquiv`, `exteriorPower.baseChangeEquiv_tmul_ιMulti` (`Mathlib/LinearAlgebra/ExteriorPower/BaseChange.lean`), `NumberField.InfinitePlace.comap_surjective`, `exists_smul_eq_of_comap_eq` (`Mathlib/NumberTheory/NumberField/InfinitePlace/Ramification.lean`); Tau Ceti `TauCeti.exteriorPower.baseChangeEquiv_symm_map`, `AbsoluteValue.toValuation`, `AbsoluteValue.isNonarchimedean_of_liesOver`, `AbsoluteValue.isNonarchimedean_iff_of_liesOver`, `NumberField.InfinitePlace.not_isNonarchimedean`, `NumberField.isInfinitePlace_iff_of_liesOver`, `NumberField.nonempty_setOf_liesOver_infinitePlace`, `NumberField.exists_smul_eq_of_liesOver_infinitePlace`, `AbsoluteValue.IsEquiv.eq_of_isStandard`. The pins at the merge base and at the head are the same.
- Cross-roadmap citations resolved: 4. ClassFieldTheory §7.1 (heading "7.1 Local reciprocity and conductor comparisons", with both named theorems; `main` already has them, so the gap was stale), RamificationOfCompleteDiscretelyValuedFields §4a.1 (on `main`, unchanged by this pull request), SubspaceTheorem §§0.1 and 0.2 (on `main`). All three suppliers are on `main`.
- Record: against the merge base no layer, heading, item or Lean declaration is removed or retitled; one heading is added (`### From TauCetiRoadmap.SubspaceTheorem`); no section tag is touched. `Suggested.lean` changes one docstring sentence, which no longer says the reciprocity has no carrier; no statement changes, so no signature was re-compared and no one-tactic probe was run.
- Pull request text: the title, the sentence on this folder's Lean file and the paragraph on this folder agree with the head (the remark on one phrase is in C01). Every file the pull request changes lies under `TauCetiRoadmap/`, in folders the pull request owns.
- Dependency check: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean`: 20 `declaration uses sorry` warnings, nothing else. Automatic checks: all passed.

Overlap check: read ArtinRepresentations, PotentialAutomorphyInfrastructurePartII, NeronModelsAndSemistableAbelianVarieties; each consumes this roadmap (conductors of §§3.2–3.6, §§7.4 and 7.9, §§6.1–6.2) and none states unit-filtration reciprocity or the character-conductor comparison; nothing shared. Unit-filtration reciprocity is owned by ClassFieldTheory §7.1 and cited here; §3.2 owns only the comparison of the representation-theoretic conductor with `characterConductorExp`. No open pull request drops an id this README cites, this pull request drops none, and the open pull requests that conflict with this one do so in other folders only.

Source independence: changed passages only; 5 changed passages (the exterior-power sentence of §1.1, the two sentences of §2.1, the comparison sentence of §3.2, the ClassFieldTheory contract, the SubspaceTheorem contract) compared with ClassFieldTheory §7.1 and SubspaceTheorem §§0.1–0.2 and with no source (they add no locator), none shared; arrangement not compared (no layer added, removed or reordered).

Research link: the roadmap supplies the Galois-representation language (Frobenius polynomials, Weil–Deligne representations, conductors, image conditions) in which Serre's modularity conjecture (Serre 1987; Khare–Wintenberger 2009) and automorphy lifting (Clozel–Harris–Taylor 2008; Boxer–Calegari–Gee–Pilloni 2021) are stated; rests on the README's summary and its sources.

## Not verifiable

- Serre, *Local Fields*, VI §2 and XV §2 (the locators beside the changed sentence of §3.2 and in ClassFieldTheory §7.1) are cited by locator only; the text is not held and was not read.
- That the conflicting open pull requests do not conflict inside this folder is taken from the computed overlap list, not from merging the heads by hand.

## Source issues

- none

## For the human reviewers

- none
