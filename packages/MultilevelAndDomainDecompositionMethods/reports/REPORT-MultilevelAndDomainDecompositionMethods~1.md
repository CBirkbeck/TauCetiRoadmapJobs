Triage (claude) of REPORT-MultilevelAndDomainDecompositionMethods~1 at 612ea58
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/MultilevelAndDomainDecompositionMethods/Suggested.lean`,
Layer 7 (section `AbstractSchwarz`), pins

    theorem norm_sweep_schwarz_sq_le {Rt : ∀ i, Vi i →L[ℝ] V} {C₀ ω : ℝ}
        {ε : Matrix (Fin N) (Fin N) ℝ} (hC₀ : 0 < C₀) (h₀ : IsStableDecomposition Rt C₀)
        (hε : IsStrengthenedCauchySchwarz Rt ε) (hω : IsLocallyStable Rt ω) (hω2 : ω < 2) :
        ‖sweep (schwarzOp Rt)‖ ^ 2 ≤ 1 - (2 - ω) / ((2 * max 1 ω ^ 2 * ‖ε‖ ^ 2 + 1) * C₀ ^ 2) ∧
          1 - (2 - ω) / ((2 * max 1 ω ^ 2 * ‖ε‖ ^ 2 + 1) * C₀ ^ 2) < 1

for any finite-dimensional real inner product space `V` (the section's `variable` line has no
`Nontrivial V`). `TauCetiRoadmap/MultilevelAndDomainDecompositionMethods/README.md` §7.3 states the
same bound and adds: "The hypothesis `C₀ > 0` excludes only the zero space, where `C₀ = 0` is
allowed and Lean's `x/0 = 0` makes the bound `1`." The file and the README are unchanged between
the commit the reporter read (`38f836c0405e`) and main (`612ea58`); only `metadata.toml` differs.

**Counterexample, worked by hand against the definitions of the file.** Take `V` the zero space
(e.g. `EuclideanSpace ℝ (Fin 0)`), `N = 0`, any `Vi 0`, `Rt 0 = 0`, `C₀ = 1/10`, `ω = 1`, and `ε`
the empty `0 × 0` matrix.

- `hC₀`: `0 < 1/10`.
- `IsStableDecomposition Rt C₀`: the only `u` is `0`; `w = 0` gives `0 = ∑ i, Rt i (w i)` and
  `0 ≤ C₀² · 0`. This holds for every real `C₀`, in particular for every positive one, so
  `0 < C₀` does not exclude the zero space.
- `IsStrengthenedCauchySchwarz Rt ε`: both clauses quantify over `Fin 0`, so it holds vacuously.
- `IsLocallyStable Rt ω`: `0 < 1`, and `‖Rt 0 u‖² = 0 ≤ ‖u‖²`.
- `hω2`: `1 < 2`.
- Left side: `sweep (schwarzOp Rt) = (1 - P 0) * 1` is an operator on the zero space, so
  `‖sweep (schwarzOp Rt)‖² = 0`.
- Right side: `‖ε‖ = 0` for the empty matrix, `max 1 ω = 1`, so the bound is
  `1 − (2 − 1)/((0 + 1) · (1/100)) = 1 − 100 = −99`.

The first conjunct reads `0 ≤ −99`, which is false. The pinned statement is therefore false, and
the README sentence quoted above is wrong: positivity of `C₀` does not characterise nonzero `V`.

**The corrected statement, checked.** On a nontrivial `V`, pick `v ≠ 0`. A stable decomposition
`v = ∑ Rt i (w i)` with `∑ ‖w i‖² ≤ C₀² ‖v‖²` and `C₀ = 0` forces `w = 0`, hence `v = 0`; so
`C₀ ≠ 0` and `C₀² > 0` follow from `IsStableDecomposition` alone. Only `C₀²` enters the bound, so
`0 < C₀` is then redundant, and `(2 − ω)/((2 ω̃² ‖ε‖² + 1) C₀²) > 0` gives the second conjunct.
The first conjunct on a nontrivial space is Toselli–Widlund, Theorem 2.9 (p. 44, proof to p. 46),
which the README already cites; the source's spaces are finite element spaces, i.e. nonzero.

**From the reporter (read as data).** The merged declaration `TauCeti.norm_sweep_schwarz_sq_le`
(file `TauCeti/Analysis/InnerProductSpace/SubspaceCorrection/MultiplicativeSchwarz.lean` at Tau
Ceti commit `2767d06791f6`, newer than the roadmap's pin, where the name does not occur) has
`[Nontrivial V]`, no `0 < C₀`, the same three assumptions with `ω < 2`, and the same two-part
conclusion; I read its statement and the start of its proof (it derives `C₀ ≠ 0` from
nontriviality as above) and found no `sorry` in the file. It also weakens `FiniteDimensional` to
`CompleteSpace`; that is a generalisation the roadmap need not adopt. I did not elaborate the
reporter's formal refutation; the verdict rests on the hand computation above.

## Correction

Layer 7, target 7.3, in two files; nothing is deleted.

- `TauCetiRoadmap/MultilevelAndDomainDecompositionMethods/Suggested.lean`, theorem
  `norm_sweep_schwarz_sq_le`: add the instance hypothesis `[Nontrivial V]` to this theorem (not to
  the section's variables, so the other Layer 7 statements keep their generality). With it the
  statement is true as written. The hypothesis `hC₀ : 0 < C₀` then becomes redundant and may be
  dropped, as in the merged Tau Ceti declaration; keeping it is harmless. The docstring should say
  "on a nonzero space, under Assumptions 2.2–2.4 with `ω < 2`" in place of "with `ω < 2` and
  `C₀ > 0`".
- `TauCetiRoadmap/MultilevelAndDomainDecompositionMethods/README.md` §7.3, item "The multiplicative
  bound": state the bound for `V ≠ 0` under Assumptions 2.2–2.4 with `ω < 2`, and replace the last
  sentence by the true remark: on the zero space a stable decomposition holds for every `C₀`, so
  the bound can be negative there (e.g. `C₀ = 1/10`, `ω = 1`, no local spaces: the bound is `−99`
  while `‖E‖ = 0`) and the zero space must be excluded by hypothesis; on a nonzero space a stable
  decomposition forces `C₀ ≠ 0`, so no separate positivity hypothesis on `C₀` is needed. A check
  line recording this zero-space negative control may be added to the §7.3 Checks; the existing
  checks (the two lines of §7.1, the `ω = 2` control) are on nonzero spaces and stay as they are.
