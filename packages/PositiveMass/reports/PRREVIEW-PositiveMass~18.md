# Review of PositiveMass (pull request #7019 at 56298b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `cb36662`. Five citations of VariationalMethods move from letter ids to §2.3 and §5.1 (in 3.0, the Layer 3 Dependencies, Scope and ownership, and the supplier contract). Both sections exist on main, under those numbers, and state what PositiveMass uses: the 𝕜-linear forcing map, and the compact shifted inverse `j ∘ S_α`. No statement, heading, layer or Lean declaration changes. This repairs the one format note left open by the previous review. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

- The previous review had no finding and no small correction.
- N01 (VariationalMethods cited as "V2.3, V5.1" at lines 548, 729, 1128 and 1226–1227): repaired. The head reads "VariationalMethods §5.1 with ComplexKahlerGeometry K5a's closed-base domain comparison" (548), "VariationalMethods §2.3, §5.1" (729, 1128), and "VariationalMethods §2.3: …" and "VariationalMethods §5.1: …" (1226–1227). No "V2.3" or "V5.1" is left in the folder.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.0, changed sentence: `L = aΔ⁺ + V` is realized through UO-D06 and VariationalMethods §5.1 | `S¹` of length 2π, a = 1, V = 1, α = 0 | form `∫u′v′ + uv` on H¹; `S₀ e^{imθ} = e^{imθ}/(m²+1)`; `j∘S₀` eigenvalues → 0, so compact; λ₁ = 1, constant; next eigenvalue 2, multiplicity 2 | holds; agrees with 3.0's Check "V constant c" | none |
| 3.0, indefinite potential through the shift | `S¹`, a = 1, V = −3, ω = α = 4 | `A + 4` has eigenvalues m² + 1 ≥ 1, and `S₄ = (A+4)⁻¹` is compact; λ₁ = −3 with a constant eigenfunction | §5.1's admissible shift α ≥ ω covers V < 0 | none |
| 3.0, conformal law (untouched sentence of the changed section) | round `S³`: a₃ = 8, Scal = 6; also φ ≡ c | λ₁ = 6, φ = 1: Scal = 6 = λ₁φ^(−4). For φ ≡ c, `Lφ = 6c`, and `Scal(c⁴g) = 6c⁻⁴ = λ₁c⁻⁴` | holds | none |
| Contract, VariationalMethods §2.3: `S_α` is 𝕜-linear with `a_α(S_α h, v) = ⟨h, j v⟩` | V = H = ℂ, j = id, `a u v = conj(u) v`, α = 0 | `S₀h = h`; `a(S₀(ih), v) = −i·conj(h)v = ⟨ih, v⟩`, so linear, not conjugate-linear | agrees with §2.3 and its first Check | none |
| Contract, VariationalMethods §5.1: the shifted inverse `j∘S_α` is compact when the inclusion is | weighted pair of the §5.1 Check; ℓ² with j = id, a = inner product | `S_α e_n = e_n/((n+1)²+α)` → 0, compact; with j = id, `S₀ = id`, not compact | the compact-inclusion hypothesis is needed and stated | none |
| Previous N01 | search of the head | "V2.3"/"V5.1": 7 mentions in 5 places at the merge base, 0 at the head; §2.3/§5.1 at lines 548, 556, 729, 1128, 1226, 1227 | repaired | none |
| Description row for PositiveMass: "Five citations … read §2.3 and §5.1" | the folder diff | 5 changed lines, each a VariationalMethods citation; 0 headings, 0 Lean declarations, no statement changed | agrees | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.0 (line 548) | VariationalMethods §5.1 | yes, `### 5.1 The compact-pair specialization`, main and this head identical | yes: the operator of a compact form pair, and its compact self-adjoint shifted inverse `j ∘ S_α` | |
| 3.0 *Needs:* (line 556, unchanged) | VariationalMethods §2.3 | yes, `### 2.3 Energy space and forcing maps` | yes: the H-forcing map `S_α : H →L[𝕜] V` | |
| Layer 3 Dependencies (line 729) | VariationalMethods §2.3, §5.1 | yes | yes | same use as 3.0 |
| Scope and ownership (line 1128) | VariationalMethods §2.3, §5.1 | yes | yes: §5.1 is the compact specialization of the form realization | |
| Supplier contract (line 1226) | VariationalMethods §2.3 | yes | yes: `a_α(S_α h, v) = inner h (j v)`, 𝕜-linear, inner product conjugate-linear in the first slot on both sides | |
| Supplier contract (line 1227) | VariationalMethods §5.1 | yes | yes: "`j ∘ S_α` … compact since `j` is" | |
| 3.0, same line (untouched citation) | UnboundedOperators UO-D06 | yes, `### 4.7 Closed forms and the Friedrichs extension (UO-D06)` | yes: the coercive solution map over `RCLike 𝕜` and the closed-form operator | VariationalMethods §5.1 cites the same section as UnboundedOperators §4.7 |
| 3.0 (line 548) and *Needs:* (line 557), both unchanged citations | ComplexKahlerGeometry K5a | yes, `### 5.7 Laplace-type estimates, spectral theory and the real Hodge theorem (K5a)` on main, the same at this head | yes: on a compact boundaryless base, L²-weak solutions gain two derivatives and the weak domain is H², with Gårding and a compact dense `J : H¹ → L²` | K5a's spectral part assumes P nonnegative; `Δ⁺ + V/a + c` with `c ≥ max(−V/a)` is, with the same domain |
| 3.0 (untouched citation) | RiemannianGeometry R5c item 1 | yes, R5c "Scalar principal eigenfunction", item 1 | yes: simplicity of μ₁ and a smooth positive eigenfunction; R5c covers closed manifolds | |

- **Changed and affected passages.** Five lines: in 3.0 (548), the Layer 3 Dependencies (729), Scope and ownership (1128) and the supplier contract (1226–1227). Affected: 3.0's *Needs:* line (556), which already wrote §2.3, §5.1; and Yamabe's use of PositiveMass 3.0 on main, which still holds because 3.0's statement is unchanged. None of the seeded sample (0.1–8.4) falls in a changed or affected passage, so none of it was checked again.
- **Record.** 9 layers at the merge base and at the head; no layer, heading, item or Lean declaration was removed or retitled. `Suggested.lean` is unchanged since the merge base.
- **Cross-roadmap citations resolved: 8.** VariationalMethods §2.3 and §5.1 (main and this head, identical text); UnboundedOperators UO-D06; ComplexKahlerGeometry K5a (heading 5.1); RiemannianGeometry R5c item 1; Yamabe, EinsteinConstraintEquations and PositiveScalarCurvature citing PositiveMass. Library declarations opened: 0, since the change touches no Lean name.
- **Automatic checks.** Every check passed. The one note, a bare `import Mathlib`, is a point of form. **Dependency check:** `depcheck: 41 roadmaps, 140 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line.
- **Elaboration.** `lake env lean` on `TauCetiRoadmap/PositiveMass/Suggested.lean` exits 0, with `sorry` warnings only at `:128` and `:154`.
- **Pull request text.** The title's "fifteen roadmaps" matches the 15 rows of the table and the 15 folders changed. "14 changed READMEs" matches the diff (16 files: 14 READMEs and 2 `Suggested.lean`). The PositiveMass row and "Nothing here changes what a target states" agree with the head.
- **Outside the folders the pull request owns:** no change. One other open pull request (marking the core roadmaps) changes this folder too, and the two merge cleanly.
- **Downstream-use check:** not run, since this is a review of a change and no statement changed.

Overlap check: read Yamabe, EinsteinConstraintEquations, RiemannianGeometry/Surfaces and PositiveScalarCurvature (main), VariationalMethods and UnboundedOperators (for the changed citations), and RiemannianGeometry and GeometricCurrents as in the previous review. Nothing is shared. The first four cite PositiveMass as the owner of AE ends, the ADM mass, 3.0 and 3.1. The form realization belongs to VariationalMethods and UnboundedOperators, and PositiveMass consumes it.

Source independence: changed passages only. The 5 changed lines were compared with 0 sources: each replaces a roadmap id inside a citation and carries no source wording, so nothing is shared. The largest share of the README's source mentions is Cecchini–Zeidler's, about 25 of 64. The arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layer 8 states the Riemannian positive mass theorem of Schoen–Yau (1979, 2017) and Witten (1981), and the spin version with arbitrary other ends of Cecchini–Zeidler (2024). The Yamabe roadmap on main applies PositiveMass 3.0, 8.1 and 8.3 to the Yamabe problem (Lee–Parker 1987). This rests on the README overview and references, and on the Yamabe README.

Scope: mainstream mathematics — Cecchini–Zeidler, Trans. Amer. Math. Soc. 377 (2024), verified from the arXiv record's journal reference. Schoen–Yau and Witten (Comm. Math. Phys. 65, 1979; 80, 1981) and Lee–Parker (Bull. Amer. Math. Soc. 17, 1987) are as the README records them: their publisher pages refused access this round.

## Not verifiable

- Schoen–Yau 1979, §3–§5, and Schoen–Yau, *On the structure of manifolds with positive scalar curvature*: no readable legal copy, and the README marks both uncertified. They lie in untouched text.
- The publisher pages for Lee–Parker 1987 (AMS) and Schoen–Yau 1979 (Project Euclid) refused access this round, so their venues were not fetched again.

## Source issues

- none

## For the human reviewers

- none
