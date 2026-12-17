# Review of ReductiveGroupsPartII (pull request #6701 at 11b3c3e)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 16 changed lines since `ecfde0d`. The change restates four theorems of `Suggested.lean` (the two forms of Lang's theorem over `[Finite F]` with `Nat.card F`, and the two Haar-measure statements with `[MeasurableSpace …] [BorelSpace …]` binders) and leaves the README as it is on `main`; I checked each restated signature against its README statement, derived the earlier form from the new one in Lean, and read the description against the head. The previous review's one finding is repaired: RG2.3.5a is no longer added here. Accepted, with no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review read `6e8ac8e`, where the folder differed from `main` by 113 lines.

- **R01** (RG2.3.5a restates HermitianFormsAndLattices §4.6): repaired. The README at this head is the README at the merge base (no line differs), so RG2.3.5a is not added, and the description now says "ReductiveGroupsPartII §RG2.3.5a, the integral models of stabilizers of hermitian lattices" stays in #3027, where "#3027 makes §4.6 cite §RG2.3.5a".
- **C01** (unused hypothesis in RG2.3.5a), **C04** (the id ReductiveGroups §9D.10) and **N01** (a proposed name in code font): no longer apply; the section they concern is not in this head.
- **C02** (description: "Each section states a published theorem"): repaired by the same removal; the one section the sentence did not cover is no longer part of this pull request.
- **C03** (description silent on the four restated statements): repaired. The description now says "It also restates four theorems of ReductiveGroupsPartII's `Suggested.lean`, and adds no section to that roadmap", and names the four with what changed.

## Verified sound

| Statement | Instances tried | Values computed (text / independent) | Result | Change |
|---|---|---|---|---|
| `Lang.lang_surjective` (RG2.3.7 *lang-theorem* (a)) | `𝔾_m` over `𝔽_2`; `𝔾_a` over `𝔽_q`; trivial group; `μ₂` over `𝔽_3` | `g ↦ g⁻¹g² = g` onto; `g ↦ g^q − g` onto `F̄`; onto; `g ↦ g² = 1` misses `−1`, excluded by geometric connectedness | agrees with README | none |
| `[Finite F]`, `Nat.card F` against `[Fintype F]`, `Fintype.card F` | `𝔽_2`, `𝔽_9`; infinite `F` | `Nat.card = Fintype.card = 2`, `9`; infinite `F` excluded by `Finite` (no junk `Nat.card = 0` reachable) | same statement; old form derived from new in Lean | none |
| `Lang.lang_proAlgebraic_surjective` | constant system; index set one point | reduces to the finite-type theorem; only the two binders changed | same statement | none |
| `LocalIntegration.modularCharacter_eq_adjointModulus` | `𝔾_m` over `ℚ_3`; upper Borel of `GL_2` over `ℚ_3` | adjoint action trivial, factor `1`, abelian so `μ.map(·g) = μ`; README Check gives `1/3`, `1/9` for the two Borel elements, unchanged | agrees with README ("on the Borel space of points") | none |
| `[MeasurableSpace] [BorelSpace]` against `letI := borel _` | any `H` | `BorelSpace.measurable_eq` forces the σ-algebra to equal `borel _`; conversely `⟨rfl⟩` is a `BorelSpace` instance for `borel _` | same statement; old form derived from new in Lean | none |
| `Decomposition.modularCharacter_eq_one` | `𝔾_m`; Borel of `GL_2` | abelian: right invariant; Borel has modulus `≠ 1`, not reductive, excluded by `hH` | agrees with README | none |
| One-tactic probe | Lang without the two hypotheses, `simp`; unimodularity without `hH`, `infer_instance` | `simp` made no progress; instance not found | not padding | none |

- Elaborated types: `#check @` of the four restated declarations on a scratch copy shows `[Finite F]`, `Nat.card F`, and the `MeasurableSpace`/`BorelSpace` binders in every signature; no binder lost. Two scratch `example`s prove the pre-change forms (`[Fintype F]` with `Fintype.card F`; `letI … := borel _`) from the new ones.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` gives 11 `sorry` warnings and no error.
- Dependency check: `depcheck: 39 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The roadmap as a record: the README is identical at the merge base and at this head (7 layers, no heading or anchor changed).
- Automatic checks: all passed; the note on the bare `import Mathlib` is no remark. No file outside the ten folders the pull request owns changes.
- Supplier citations: the changed passages are four Lean signatures and cite no other roadmap, so there is no citation table. README passages that name the four declarations (RG2.3.7; RG2.4 *iwasawa-integration-and-unimodularity*; the summary) were read against the new signatures and agree.
- Seeded sample: none of its targets lies in a changed or affected passage; not re-checked in this review of the change.
- Description against the head: the paragraph on this roadmap is accurate; `Suggested.lean` here is byte-identical to its version at #3027's head `5181fd7`; "15 files" and "five `Suggested.lean` files" agree with the diff.

Overlap check: read AdelicAlgebraicGroups, ReductiveGroups, ReductiveGroupsPartIII; nothing shared by the change. #3027 changes this roadmap too (the same 16 Lean lines, and RG2.3.5a in the README); its conflicts with this pull request lie in other folders, and the description's shared-folder paragraph names it.

Source independence: changed passages only; 4 changed signatures compared with 0 sources (they contain no prose; the docstring lines are untouched), none shared; contents not compared, since no layer is added, removed or reordered.

Research link: the README's purpose is Bruhat–Tits theory (Bruhat–Tits 1972, 1984), parahoric models and the Cartan, Iwasawa and Iwahori decompositions; the restated theorems are Lang's theorem (Milne) and unimodularity of reductive p-adic groups (Cartier 1979), used by Kisin–Zhou (2025) and Lipnowski–Tsimerman (2018). Rests on the README's references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's reference list gives them: Bruhat–Tits, Publ. Math. IHÉS 41 (1972) and 60 (1984); Cartier, Proc. Sympos. Pure Math. 33 (AMS 1979); Milne's Algebraic Groups (CUP 2017). Venues read from the README, not re-verified at the publishers.

## Not verifiable

- [Milne AG] Prop. 27.54, Cor. 27.55 (v2.00 pp. 487–488) and [Cartier] §4.1 p. 144, in the docstrings of the restated theorems: the docstring lines are untouched by the change and were not re-read against the texts in this review.

## Source issues

- none

## For the human reviewers

- none
