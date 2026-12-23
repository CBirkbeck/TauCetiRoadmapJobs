Triage (claude) of REPORT-LowRankRandomizedAndTensorApproximation~1 at e31128f
Verdict: confirmed

## Evidence

**What the roadmap asserts.** `TauCetiRoadmap/LowRankRandomizedAndTensorApproximation/Suggested.lean`
has a section "Local copies of definitions owned elsewhere". In it the file declares, in its own
namespace, a structure `CoordTensor F ι` (fields `dim`, `coeff`), `tensorRank` (both "copied
verbatim from AsymptoticSpectra 3.1"), and, with the field `F` explicit and `[Field F]`,
`IsBorderDecomp F t h r` and `borderRank F t := sInf {r | ∃ h, IsBorderDecomp F t h r}` ("copied
verbatim from BilinearComplexityAndBorderRank 2.1"). The Layer 4 headline
`topBorderRank_le_borderRank` (README 4.3) is stated as
`topBorderRank T ≤ borderRank 𝕜 (⟨n, T⟩ : CoordTensor 𝕜 ι)`, so its right-hand side is the border
rank of the file's private structure. The file imports no `TauCeti.LinearAlgebra.CoordTensor`
module. The file is unchanged between the commit the reporter read and `e31128f` (its only commit
is the one that added the roadmap, of 3 December 2026).

**What I checked in the pinned Tau Ceti** (`lake-manifest.json` pins `f98bd9c`, of 7 December 2026):

- `TauCeti/LinearAlgebra/CoordTensor/Basic.lean` declares `TauCeti.CoordTensor F ι` with the same
  two fields `dim : ι → ℕ` and `coeff : (∀ p, Fin (dim p)) → F`, `TauCeti.CoordTensor.HasDecomposition`
  and `TauCeti.CoordTensor.tensorRank t = sInf {r | t.HasDecomposition r}`, whose unfolded set is
  the one in the roadmap's local `tensorRank` (factor matrices `A p` with `r` columns and
  `t.coeff = fun x => ∑ i, ∏ p, A p (x p) i`), over `[CommSemiring F] [Fintype ι]`.
- `TauCeti/LinearAlgebra/CoordTensor/BorderRank.lean` (added to Tau Ceti on 6 December 2026, after
  the roadmap was written) declares `TauCeti.CoordTensor.HasBorderDecomposition t h r`, whose body
  is token for token the body of the roadmap's `IsBorderDecomp` (factor matrices over `F[X]`,
  coefficient `t.coeff x` at degree `h`, zero coefficients below `h`), and
  `TauCeti.CoordTensor.borderRank t = sInf {r | ∃ h, t.HasBorderDecomposition h r}`. The carrier is
  `[CommSemiring F] [Fintype ι]` and `F` is implicit (dot notation on `t`).

So the definitions the file copies are already in the Tau Ceti it is pinned to, under other names
(`HasBorderDecomposition` for `IsBorderDecomp`; `t.borderRank` for `borderRank F t`), with the same
bodies and a more general carrier. The pinned headline is therefore a statement about a private
duplicate of a library structure, not about the library's border rank: a proof of it as written
does not give the library statement without transporting along the two structures, and the
spelling `borderRank 𝕜 t` does not elaborate against `TauCeti.CoordTensor.borderRank`, where the
field is not an explicit argument. That is contrary to the contract of `Suggested.lean` (stated
against the pinned Tau Ceti, with only the definitions it needs and imports of the Tau Ceti
modules it uses). The mathematics of 4.3 is not in question: the defect is the name and the
carrier of the statement, which is what `stale-name` reports.

The same holds for the two other copies in that section that the report does not name:
`CoordTensor` and `tensorRank`, used by `isRankLE_iff_tensorRank_le` and `tensorRank_wTensorOf`
(README 4.1, 4.2). The copies `toMatrix` and `IsSubspaceEmbedding` are not concerned by this
report and I did not check them.

**What I take from the reporter.** The linked pull request (read as data; merged) states that it
proves `TauCeti.topBorderRank_le_borderRank` in the form
`topBorderRank T ≤ (⟨n, T⟩ : CoordTensor F ι).borderRank`, over a more general carrier than
`RCLike`. That file is newer than the pin and I did not read its Lean source or elaborate anything;
the verdict does not depend on it, only on the pinned declarations above. I did not elaborate the
corrected statements below either: no Lean command is part of this job.

Note for the person correcting: the owning roadmap `BilinearComplexityAndBorderRank` still writes
`IsBorderDecomp F t h r` and `borderRank F t` in its own README and `Suggested.lean`; this report
is only about the consumer's copies.

## Correction

In `TauCetiRoadmap/LowRankRandomizedAndTensorApproximation/Suggested.lean`:

- Section "Local copies of definitions owned elsewhere": drop the local `CoordTensor`,
  `tensorRank`, `IsBorderDecomp` and `borderRank`; import
  `TauCeti.LinearAlgebra.CoordTensor.BorderRank` (it re-exports `…CoordTensor.Basic`) and add
  `#check` lines for `TauCeti.CoordTensor.tensorRank`, `TauCeti.CoordTensor.HasBorderDecomposition`
  and `TauCeti.CoordTensor.borderRank` to the pins at the top of the namespace. Adjust the header
  paragraph that lists the local copies accordingly (only `toMatrix` and `IsSubspaceEmbedding`
  remain there).
- Layer 4, `topBorderRank_le_borderRank` (README 4.3): restate the conclusion as
  `topBorderRank T ≤ (⟨n, T⟩ : TauCeti.CoordTensor 𝕜 ι).borderRank`, hypotheses unchanged
  (at least one party).
- Layer 4, `isRankLE_iff_tensorRank_le` (4.1) and `tensorRank_wTensorOf` (4.2): restate with
  `(⟨n, T⟩ : TauCeti.CoordTensor F ι).tensorRank` and
  `(⟨n, wTensorOf a b⟩ : TauCeti.CoordTensor F (Fin 3)).tensorRank`, otherwise unchanged.

In `TauCetiRoadmap/LowRankRandomizedAndTensorApproximation/README.md`:

- 4.3, first bullet, and the import list "From BilinearComplexityAndBorderRank", §2.1: say that
  approximate decompositions and the border rank are Tau Ceti's
  `TauCeti.CoordTensor.HasBorderDecomposition` and `TauCeti.CoordTensor.borderRank` (the
  realization of BilinearComplexityAndBorderRank §2.1), used by name, not "copied verbatim"; the
  attainment of the border rank stays an import from that roadmap's §2.1.
- Conventions (Tensors), 4.1, and the import list "From AsymptoticSpectra", §3.1: likewise,
  `CoordTensor` and `tensorRank` are Tau Ceti's `TauCeti.CoordTensor` and
  `TauCeti.CoordTensor.tensorRank` (the realization of AsymptoticSpectra §3.1), used by name.

No item is deleted: 4.1, 4.2 and 4.3 keep their statements, restated on the library's objects.
