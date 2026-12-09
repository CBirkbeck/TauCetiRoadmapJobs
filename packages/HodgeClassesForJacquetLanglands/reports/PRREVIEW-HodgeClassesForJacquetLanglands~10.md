# Review of HodgeClassesForJacquetLanglands (pull request #4856 at 1d53fcf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 53 lines changed since `0383a67`. The previous report's one small correction is repaired: the Scope and ownership bullet for GL2AutomorphicRepresentationsAndTransfer now names §R17.3.13. The other changes come from merging `main` (the path of `TauCeti.symPowerRep`, which is right at the new pin, and the generated progress and status files); the supplier section §R17.3.13 was rewritten since the previous head and still states every clause this roadmap's contract relies on. Accepted with one small correction and no format note: the merge moved the Tau Ceti pin to a commit that proves the existence-and-uniqueness statement of §1.3, which `Suggested.lean` still carries with `sorry`. One fact is left for the human reviewers.

## C01 — At the pin this head carries, Tau Ceti proves the existence and uniqueness of the exterior operator that `Suggested.lean` states with `sorry`

An implementer who takes `existsUnique_isExteriorStar` from `Suggested.lean` as open work would redo what the library has. The merge of `main` moved the Tau Ceti pin to `f98bd9c`, where `TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.lean` declares `LinearMap.IsExteriorStar` (the same wedge-pairing identity, for any complementary degrees `k + l` over a commutative ring) and proves `LinearMap.existsUnique_isExteriorStar`. A probe statement with the binders of the roadmap's theorem (a field `E`, `2 + 2 = finrank E U`, `L : ⋀²U → ⋀²U` semilinear) and the library's predicate is closed by `LinearMap.existsUnique_isExteriorStar H vol hkl`; `LinearMap.isExteriorStar_def` unfolds the library's predicate to the body of the roadmap's `IsExteriorStar`.

The item is this roadmap's own and stays: §1.3 would gain the line `` *In Tau Ceti:* `LinearMap.IsExteriorStar`, `LinearMap.existsUnique_isExteriorStar`. `` after its statement, the `sorry` restatement would leave `Suggested.lean`, and the two remaining theorems (§§1.4, 1.7) could be stated on the library's predicate, importing that module. The square of the operator (§1.4) is not at this pin, so `IsExteriorStar.comp_self` stays as it is. The same holds for the README on `main`; nothing in this pull request's own edits causes it, and it can equally be settled in a separate change.

## Previous findings

- The previous report had no finding. Its one small correction (C01, the Scope and ownership bullet without §R17.3.13) is repaired: "rational models with trivial central character, … §§R16.4.4, R16.4.5, R16.6.3, R17.3.1, R17.3.5–R17.3.8, R17.3.13, R17.4.2, R17.4.13 and R17.4.16" (line 2672).

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / supplier side | Result |
| --- | --- | --- | --- | --- |
| Scope bullet, lines 2672–2675 (changed) | each listed section against the supplier at this head | R17.3.13 owns rational models with trivial central character | supplier heading "R17.3.13 Rational models with trivial central character"; its consumer line names this roadmap's §§0.2, 0.5, 10.3, 10.7–10.9 | agrees |
| Contract §R17.3.13, lines 2947–2962, against the supplier as rewritten since `0383a67` | global model; homothety; `K`-invariants with `(π′_f)^K ≠ 0`; split one-dimensional and newvector models; ramified torus line | values `χ_v(det g) ∈ ℚ(π′_v)`; no `K₁`-invariants for ramified `χ_v` | supplier: values in `{±1} ⊂ ℚ`; `diag(u,1) ∈ K₁(𝔭^r)` with `χ_v(u) = −1`; models now taken from AutomorphicFormsOnReductiveGroups §5.7 at `n = 2`, statement unchanged | agrees |
| From Tau Ceti, line 2764 (changed): path of `TauCeti.symPowerRep` | file at the pin; scalar `z`, `d = 0, 1, 2` | `SymmetricPower/Basic.lean`; `Sym^{k_v−2}` at `n = 2` | `symPowerRep` declared there; `symPowerRep_scalar`: `z` acts by `z^d`, so `1, z, z²`; the old path `SymmetricPower.lean` is absent | agrees |
| §1.3 `existsUnique_isExteriorStar` (C01) | probe statement, `k = l = 2`, field `E`, any `σ` | `sorry` in `Suggested.lean` | closed by `LinearMap.existsUnique_isExteriorStar H vol hkl` at the pin | proved at the pin; C01 |
| §1.4 `IsExteriorStar.comp_self` | search of the pinned Tau Ceti | `sorry` | no `IsExteriorStar.comp_self`, `exteriorStar_exteriorStar` or `sesqVolume` under `TauCeti/LinearAlgebra` at `f98bd9c` | still open at the pin |

The rows for untouched statements stand as in the previous review, of `0383a67`.

- Library declarations opened at the pin (4): `TauCeti.symPowerRep` and `TauCeti.symPowerRep_scalar` (`TauCeti/RepresentationTheory/ClassicalGroups/SymmetricPower/Basic.lean`); `LinearMap.IsExteriorStar`, `LinearMap.existsUnique_isExteriorStar` (`TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.lean`).
- Cross-roadmap citations resolved at this head: GL2AutomorphicRepresentationsAndTransfer §R17.3.13 (read in full again; it now needs AutomorphicFormsOnReductiveGroups §5.7, which exists and is earlier in the merge order); MetaplecticAutomorphicForms §3.45 is present and its statement was not changed.
- Record: against the merge base the folder differs in `README.md` only (37 insertions, 38 deletions); 11 layers, none removed, retitled or added; no heading or Lean declaration removed. `PROGRESS.md`, `STATUS.md` and the `symPowerRep` path are `main`'s, brought in by the merge.
- Dependency check: `depcheck: 34 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration: three `sorry` warnings (lines 76, 87, 101), nothing else. The four elaborated signatures carry every binder of their README statements.
- Changes outside the folder against `main`: only the 36 other roadmap folders this pull request names as its own (37 README files in all). The title and description do not contradict this folder's change: READMEs only, no section or declaration removed, no supplier added or dropped for this roadmap.
- Other open pull requests: the conflicts of #4628 and #4629 with this pull request lie in other folders; no cited id is dropped by an open pull request.
- Source locators: none in the changed passages; the sampled sections are untouched and stand as previously checked.

Overlap check: read MetaplecticAutomorphicForms, AutomorphicLFunctionsAndLocalFactorsPartII, EndoscopicTransferAndUnitaryTraceComparison (the results list is empty) and GL2AutomorphicRepresentationsAndTransfer; the rational models with trivial central character are owned by GL2AutomorphicRepresentationsAndTransfer §R17.3.13 and the unitary stable range for a Hermitian line by MetaplecticAutomorphicForms §3.45; this roadmap cites both and states neither.

Source independence: changed passages only; 2 passages compared with 2 sources (IP23, Wal85): the Scope and ownership bullet and the `symPowerRep` contract line; none shared; largest share IP23, about 127 of 147 locators; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap builds toward Ichino–Prasanna (2023), Hodge classes and the Jacquet–Langlands correspondence, whose main theorem gives a Hodge class realising the correspondence on products of quaternionic Shimura varieties; the changed citations supply the rational models of its §3.2 and the local step of its Lemma 9.1. Rests on the README's summary and IP23.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- This acceptance relies on GL2AutomorphicRepresentationsAndTransfer §R17.3.13 (rewritten since the previous review to rest on AutomorphicFormsOnReductiveGroups §5.7) and MetaplecticAutomorphicForms §3.45 as they stand at this head; both are assessed in those folders' own reviews.
