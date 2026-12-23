Triage (claude) of REPORT-IntervalArithmeticAndVerifiedEnclosures~1 at 732b716
Verdict: confirmed

## Evidence

What the roadmap asserts. `TauCetiRoadmap/IntervalArithmeticAndVerifiedEnclosures/Suggested.lean`
(Layer 5, section `LinearSystems`) defines

    def intervalMatrix {m k : ℕ} (J : Fin m → Fin k → NonemptyInterval ℝ) :
        Set (Matrix (Fin m) (Fin k) ℝ) := {M | ∀ i j, M i j ∈ J i j}

and `README.md` gives the same name as the name of the library definition: Conventions, "Boxes
and interval matrices" ("read through `intervalMatrix J`") and §5.2, **Definitions**
(`intervalMatrix`, `intervalMulVec`, `pointMatrix`). The name is also a component of the pinned
§6.2 name `exists_mem_intervalMatrix_eq_add_mulVec`. Between the commit the reporter read
(`4fa5cbed3b1e`) and main (`732b716`) the roadmap's `README.md` and `Suggested.lean` are
unchanged (only `STATUS.md`, `PROGRESS.md` and `metadata.toml` differ), so the anchor is still
there as reported.

Checked myself.

- The pinned Tau Ceti (rev `f98bd9c3c208`) declares, in namespace `TauCeti`, at
  `TauCeti/LinearAlgebra/RootSystem/KostantPartition/IntervalMatrix.lean` line 54,

      def intervalMatrix (N : ℕ) : Matrix (Fin (N - 1)) (PositiveInterval N) ℤ

  the type-A 0/1 matrix whose column `(i, j)` is the simple-root coefficient vector of
  `e_i - e_j`. It is an integer matrix, not a set of real matrices: unrelated to the roadmap's
  object. It is the realisation of `intervalMatrix N` of TensorProductCombinatorics §2.6
  (`TauCetiRoadmap/TensorProductCombinatorics/Suggested.lean`, `def intervalMatrix (N : ℕ)`),
  which IntegerPolyhedraAndTotalUnimodularity also cites; that roadmap has the prior claim to
  the name. The declaration is still present on Tau Ceti's main (same file, line 55).
- Tau Ceti declarations are root-level in `namespace TauCeti`, so the roadmap's definition
  under its README name would be `TauCeti.intervalMatrix`, a duplicate declaration. The name
  cannot be realised; a namespace or a primed variant would be needed, and the roadmap gives
  none.
- `Suggested.lean` itself is not broken: its declarations live in
  `TauCetiRoadmap.IntervalArithmeticAndVerifiedEnclosures` and it does not import the
  Kostant-partition module, so the file elaborates. The defect is the name it and the README
  fix for the library, not a statement: no mathematical content changes.
- The replacement, read in the merge commit `4a58a7ef67ce` of the linked pull request
  (TauCeti #55821), file `TauCeti/Numerics/Interval/Matrix.lean` line 89:

      variable {ι κ α : Type*} [Preorder α]
      def matrixBox (J : ι → κ → NonemptyInterval α) : Set (Matrix ι κ α)

  in `namespace TauCeti`, with `mem_matrixBox : M ∈ matrixBox J ↔ ∀ i j, M i j ∈ J i j`. At
  `ι = Fin m`, `κ = Fin k`, `α = ℝ` this is the roadmap's set, so the rename loses nothing and
  the library form is more general. The same file has `TauCeti.intervalMulVec` (name kept) and
  `Matrix.pointMatrix` (in namespace `Matrix`, same short name).
- Later Tau Ceti files already use the new name: `TauCeti/Numerics/Interval/MeanValue/Matrix.lean`,
  `.../Newton/Multivariate.lean` and `.../Krawczyk.lean` contain
  `matrixBox_eq_add_mulVec`-names, and the roadmap's own `STATUS.md` records "The README's
  `intervalMatrix` appears in the library as `matrixBox`" and cites
  `exists_mem_matrixBox_eq_add_mulVec_of_convex`.

Taken from the reporter: only the pointer to the clash and to the pull request; both were
verified as above. Its remark that `det_ne_zero_and_sub_mem_of_mapsTo_interior` has no
occurrence is right (checked in `Suggested.lean`).

## Correction

A rename only; every statement keeps its content, hypotheses and generality.

- `TauCetiRoadmap/IntervalArithmeticAndVerifiedEnclosures/Suggested.lean`, Layer 5: the
  definition of the set of real matrices with entries in an interval matrix is named
  `matrixBox` instead of `intervalMatrix` (same signature and body). Every use follows:
  the header's Conventions paragraph; `mulVec_mem_box_intervalMulVec` and
  `spectralRadius_lt_one_of_intervalMulVec` (5.2); `verified_linearSystem` (5.3);
  `intervalNewtonSet` and `intervalNewton` (6.2); `krawczyk` (6.3).
- Same file, Layer 6 (6.2): the interval mean value theorem is named
  `exists_mem_matrixBox_eq_add_mulVec` instead of `exists_mem_intervalMatrix_eq_add_mulVec`,
  with `∃ M ∈ matrixBox J` in its conclusion.
- `TauCetiRoadmap/IntervalArithmeticAndVerifiedEnclosures/README.md`: Conventions, "Boxes and
  interval matrices": an interval matrix `J` is read through `matrixBox J`; §5.2
  **Definitions**: (`matrixBox`, `intervalMulVec`, `pointMatrix`); §6.2 **Interval mean value
  theorem**: (`exists_mem_matrixBox_eq_add_mulVec`). The prose term "interval matrix" stays.
- Optional, same edit: say once in the Conventions that the name `intervalMatrix` belongs to
  the type-A matrix of TensorProductCombinatorics §2.6, which is why the set is called
  `matrixBox`, parallel to `box`.
