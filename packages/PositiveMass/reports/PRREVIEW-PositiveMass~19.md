# Review of PositiveMass (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `cb36662`. The folder is the same as at the head the previous review read: five citations of VariationalMethods move from "V2.3, V5.1" to §2.3 and §5.1 (in 3.0, the Layer 3 Dependencies, Scope and ownership, and the supplier contract). Both sections were opened again on main; they carry those numbers and state what PositiveMass uses, the 𝕜-linear forcing map and the compact shifted inverse `j ∘ S_α`. No statement, heading, layer or Lean declaration changes. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- The previous review had no finding, no small correction and no format note; the folder has not changed since the head it read.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.0, changed sentence: `L = aΔ⁺ + V` realized through UO-D06 and VariationalMethods §5.1 | `S¹` of length 2π, a = 2, V = 3, α = 0 | eigenvalues `2m² + 3`; `j∘S₀ e^{imθ} = e^{imθ}/(2m²+3)` → 0, compact; λ₁ = 3 = `a·μ₁(Δ⁺ + 3/2)` = 2·(3/2), constant eigenfunction | holds | none |
| 3.0 with a negative potential | `S¹`, a = 1, V = −3, shift α = ω = 4 | `A + 4` has eigenvalues `m² + 1 ≥ 1`; inverse compact and positive; λ₁ = −3 | §5.1's shift α ≥ ω covers it | none |
| 3.0, conformal law (untouched sentence of the changed section) | round `S³` (a₃ = 8, Scal = 6) and round `S⁴` (a₄ = 6, Scal = 12), φ ≡ c | k = 3: `Scal(c⁴g) = 6c⁻⁴ = λ₁φ^(−4)`; k = 4: `Scal(c²g) = 12c⁻² = λ₁φ^(−2)` | holds in both | none |
| Contract line, VariationalMethods §2.3: `S_α` is 𝕜-linear, `a_α(S_α h, v) = ⟨h, j v⟩` | V = H = ℂ, j = id, `a u v = conj(u)v`, α = 0 | `conj(S₀(ih))·v = conj(ih)·v` gives `S₀(ih) = ih = i·S₀h`: linear, not conjugate-linear | agrees with §2.3 and its first Check | none |
| Contract line, VariationalMethods §5.1: `j∘S_α` compact when the inclusion is | weighted ℓ² pair of §5.1's Check; ℓ² with j = id, a the inner product | `S_α eₙ = eₙ/((n+1)²+α)` → 0, compact; with j = id, `S₀ = id`, not compact | the compact-inclusion hypothesis is needed and is stated | none |
| Description row: "Five citations … read §2.3 and §5.1, the ids that roadmap uses" | the folder's diff; VariationalMethods on main | 5 lines changed, each one citation; "V2.3"/"V5.1" occur 0 times at the head; VariationalMethods has headings 2.3 and 5.1 and no V-ids | agrees | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.0 (line 548) | VariationalMethods §5.1 | yes, "5.1 The compact-pair specialization"; main and this head identical | yes: the operator of a compact form pair on UO-D06's closed-form operator, and the compact self-adjoint shifted inverse `j ∘ S_α` for every α ≥ ω | |
| 3.0 *Needs:* (line 556, unchanged) | VariationalMethods §2.3, §5.1 | yes, "2.3 Energy space and forcing maps" | yes: the H-forcing map `S_α : H →L[𝕜] V` with `a_α(S_α h, v) = inner h (j v)` | |
| Layer 3 Dependencies (line 729) | VariationalMethods §2.3, §5.1 | yes | yes | same use as 3.0 |
| Scope and ownership (line 1128) | VariationalMethods §2.3, §5.1 | yes | yes: §5.1 is the compact specialization of the form realization | |
| Supplier contract (lines 1225–1227) | VariationalMethods §2.3 and §5.1 | yes | yes: 𝕜-linearity of `S_α`; "`j ∘ S_α` … compact since `j` is" | |
| 3.0, same sentence (untouched) | UnboundedOperators UO-D06 | yes, "4.7 Closed forms and the Friedrichs extension (UO-D06)" | yes; VariationalMethods §5.1 builds on the same section | |
| 3.0 (untouched) | ComplexKahlerGeometry K5a; RiemannianGeometry R5c item 1 | yes, both on main | as in the previous review; not affected by the change | |

- **Changed and affected passages.** Five lines: 3.0 (548), the Layer 3 Dependencies (729), Scope and ownership (1128), the supplier contract (1226–1227). Affected: 3.0's *Needs:* line, which already wrote §2.3, §5.1, and Yamabe's use of PositiveMass 3.0 on main, whose statement is unchanged. None of the seeded sample falls in a changed or affected passage.
- **Record.** 9 layers at the merge base and at the head; no layer, heading, item or Lean declaration removed or retitled; `Suggested.lean` unchanged since the merge base.
- **Cross-roadmap citations resolved: 5** (VariationalMethods §2.3, §5.1; UnboundedOperators UO-D06; ComplexKahlerGeometry K5a; RiemannianGeometry R5c), each on main. Library declarations opened: 0, since the change touches no Lean name.
- **Automatic checks.** Every check passed; the bare `import Mathlib` is a point of form and is not raised. **Dependency check:** `depcheck: 42 roadmaps, 135 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- **Elaboration.** `lake env lean` on `TauCetiRoadmap/PositiveMass/Suggested.lean` exits with `sorry` warnings only, at `:128` and `:154`.
- **Pull request text.** The PositiveMass row and "Nothing here changes what a target states" agree with the head. The description is written for the pull request's later head `2793730`, where the folder of PositiveMass is the same as here: its row for PolynomialsOverFiniteFields and its sentence that SolvingPolynomialEquationsByRadicals is left out hold there (17 files in 15 folders) and not at `635f4b1`, so no remark is made.
- **Outside the folders the pull request owns:** no change. One other open pull request (marking the core roadmaps) changes this folder, and the two merge cleanly.
- **Downstream-use check:** not run: a review of a change, and no statement changed.

Overlap check: read Yamabe, EinsteinConstraintEquations, RiemannianGeometry/Surfaces and PositiveScalarCurvature as in the previous review, and VariationalMethods and UnboundedOperators for the changed citations; nothing shared. The form realization belongs to VariationalMethods and UnboundedOperators, and PositiveMass consumes it.

Source independence: changed passages only. The 5 changed lines were compared with 0 sources: each replaces a roadmap id inside a citation and carries no source wording, so nothing is shared. Largest share of the README's source mentions: Cecchini–Zeidler, about 25 of 64. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 8 states the Riemannian positive mass theorem of Schoen–Yau (1979, 2017) and Witten (1981), and the spin version with arbitrary other ends of Cecchini–Zeidler (2024). The Yamabe roadmap on main applies PositiveMass 3.0, 8.1 and 8.3 to the Yamabe problem (Lee–Parker 1987). This rests on the README overview and references, and on the Yamabe README.

Scope: mainstream mathematics — Cecchini–Zeidler, Trans. Amer. Math. Soc. 377 (2024), verified from the arXiv record's journal reference. Schoen–Yau and Witten (Comm. Math. Phys. 65, 1979; 80, 1981) and Lee–Parker (Bull. Amer. Math. Soc. 17, 1987) are as the README records them: their publisher pages refused access this round.

## Not verifiable

- Schoen–Yau 1979, §3–§5, and Schoen–Yau, *On the structure of manifolds with positive scalar curvature*: no readable legal copy, and the README marks both uncertified. They lie in untouched text.
- The seeded sample (0.1–8.3) was not checked again against its sources: none of it lies in a changed or affected passage.

## Source issues

- none

## For the human reviewers

- none
