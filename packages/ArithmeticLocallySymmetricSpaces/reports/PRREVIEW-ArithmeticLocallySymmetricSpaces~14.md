# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at 7b11bca)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has 0 changed lines since `ec19fa8`, so this round read the pull request's title and description against the head and re-ran the build at the pins, which the merge of `main` moved (Tau Ceti `2fd255d` → `f98bd9c`, Mathlib `1b1ccf4` → `9a422c5`). The title and description agree with this head for this roadmap, and the previous review had no finding. Accepted with one small correction (the new Tau Ceti pin defines the Cartan-involution predicate that `Suggested.lean` defines again, and proves several ALS.0.1 items) and one format note carried over, neither blocking; nothing is left for a human to decide.

## C01 — The pinned Tau Ceti now has the Cartan-involution predicate of ALS.0.1 and proves four of its items, which the README and `Suggested.lean` do not say

At the pin this head carries (Tau Ceti `f98bd9c`), `TauCeti/Algebra/AlgebraicGroup/CartanInvolution.lean` defines `TauCeti.IsCartanInvolution` for an automorphism `θ : H ≅ H` of a real commutative Hopf algebra: `θ` is an involution and the image of `{p : H →ₐ[ℝ] ℂ | ∀ h, p h = star (p (θ h))}` in `H → ℂ` is compact. `Suggested.lean` (line 45) defines `IsCartanInvolution` with the same two clauses (its membership condition `p (θ h) = star (p h)` is the same after applying `star`). A scratch copy of the file with `TauCeti.Algebra.AlgebraicGroup.CartanInvolution` imported proves `IsCartanInvolution θ ↔ TauCeti.IsCartanInvolution θ` for every `H : TauCeti.FiniteTypeCommHopfAlgCat ℝ` in six lines, so an implementer would now meet two predicates for one object, and the ALS.0.1 paragraph "`Suggested.lean` defines `IsCartanInvolution` on Tau Ceti's finite-type coordinate Hopf algebras" (README line 831) no longer says where the predicate lives. The same pin proves:

- the `GL_n` and transpose-stable-subgroup item of the API (README lines 821–823) and the first Check: `TauCeti.GeneralLinear.isCartanInvolution_inverseTransposeCoordinateIso`, `TauCeti.GeneralLinear.isCartanInvolution_inverseTransposeQuotientIso`;
- the product item (lines 823–824): `TauCeti.isCartanInvolution_tensorProductCongr_iff`;
- the `SL_2` Check: `TauCeti.SpecialLinear.isCartanInvolution_innerConjugationIso_S_inv`;
- the first half of the compact-identity Check and the `GL_2` non-example: `TauCeti.isCartanInvolution_refl_iff`, `TauCeti.GeneralLinear.not_isCartanInvolution_refl`.

Existence for every connected reductive real group and conjugacy by a real point are not in the library at this pin, so the two `sorry` theorems stay. The smallest repair, as this pull request already made in HodgeClassesForJacquetLanglands and ReductiveGroupsPartIII: in `Suggested.lean`, import that module, drop the local definition and state `IsCartanInvolution.exists` and `IsCartanInvolution.conj` on `TauCeti.IsCartanInvolution` (both types elaborate on `θ : H.obj ≅ H.obj`); in ALS.0.1, keep every statement and add an *In Tau Ceti:* line with the declarations above, and reword the sentence at line 831. The text is the same on `main`, where the pin moved under it; if it is repaired here, the description's "README files (37) and three Lean files" becomes four and needs a sentence for this folder.

## N01 — The KTheoryLowDegrees entry under *Exact supplier contracts* still says "to a finite field"

The contract entry (README line 5010) reads "homomorphisms from arithmetic subgroups of `Res_{F/ℚ} PGL_n` to a finite field of characteristic `p`", while the scope paragraph (line 4796) and KTheoryLowDegrees §11.6 say the additive group of a finite field. Write "to the additive group of a finite field" there as well.

## Previous findings

The previous report (of `ec19fa8`) had no finding (R); its one format note is accounted for here.

- N01 — not repaired: the folder is unchanged; the contract entry still reads "to a finite field of characteristic `p`". Repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| `IsCartanInvolution` of `Suggested.lean` against `TauCeti.IsCartanInvolution` at `f98bd9c` | every finite-type `H`; `GL_n`, `θ` = inverse transpose; `GL_n`, `θ = id`, `n ≠ 0` and `n = 0` | scratch `iff` elaborates; twisted points `U(n)`, compact, both sides; `GL_n(ℝ) ∋ t·1` unbounded, not Cartan, both; `n = 0`: one point, Cartan, both | same predicate (C01) |
| ALS.0.1 Check `SL_2`, `θ = ad(J)`, `J = (0,1;−1,0)` | `g ∈ SL_2(ℂ)` | `J ḡ J⁻¹ = (ḡᵗ)⁻¹` on determinant one, so `g = θ(ḡ)` iff `g ∈ SU(2)`; Tau Ceti: `specialUnitaryGroup (Fin 2) ℂ` | agrees; proved at the pin (C01) |
| `IsCartanInvolution.exists`, `.conj` | search of Tau Ceti `f98bd9c` for an existence or conjugacy theorem on `reductiveCommHopfAlgProperty` | none: only `GL_n`, `SL_n`, transpose-stable quotients, products, the identity, Deligne-torus conjugation | still open targets; not padding |
| Description: "closes 54 … 49 of the new units and 5 of sections that `main` already had", "26 consumer roadmaps" | `gap:` tokens per README, merge base against head | 54 tokens removed, over 26 READMEs | agrees |
| Description: "55 new units in 12 supplier roadmaps" | the table's rows | 3+3+13+10+1+2+8+7+2+4+1+1 = 55, 12 rows | agrees |
| Description: "README files (37) and three Lean files" | files changed from the merge base `b1afaa5` | 40 files: 37 `README.md`, `Suggested.lean` of HodgeClassesForJacquetLanglands, ReductiveGroupsPartIII, ShimuraVarietiesPartII | agrees |
| Description, this roadmap's row: §ALS.4.14, §ALS.4.15, §ALS.6.5; KTheoryLowDegrees cited for the first time | headings at head; README at merge base | three headings at lines 3646, 3681, 4608, 0 removed; `KTheoryLowDegrees` 0 occurrences at base, 5 at head | agrees |

The rows for the untouched statements stand as in the previous review, of `ec19fa8`.

- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `TauCeti.IsCartanInvolution`, `twistedRealPoints`, `isCartanInvolution_refl_iff`, `isCartanInvolution_tensorProductCongr_iff` (`Algebra/AlgebraicGroup/CartanInvolution.lean`); the `GeneralLinear` and `SpecialLinear` theorems named in C01; no `inverseAdjoint` datum exists there, as the module docstring says.
- Elaboration of `Suggested.lean` at the new pins: exit 0, two warnings, both `declaration uses 'sorry'`. The three elaborated signatures are as before; no binder lost. The scratch equivalence was elaborated after building the one Tau Ceti module it imports.
- One-tactic probe: not repeated for the two theorems (unchanged; neither is in the library at the new pin).
- Dependency check: `depcheck: 34 roadmaps, 162 edges, 0 problem(s)`. The automatic checks all passed.
- Record kept: against the merge base, 0 headings removed, 3 added, 9 layers unchanged; `Suggested.lean` identical to `main`'s.
- Files: 40 changed in the pull request, all inside its listed roadmap folders.
- Seeded sample: no target lies in a changed passage (nothing changed); for "Shared algebraic Cartan comparison" the predicate it uses was compared with the library (first row).
- Pull request text: title and the whole live description read. The sentences that concern this roadmap (the new-units row, the first-cited list, the paragraphs on AutomorphyLiftingBeyondTaylorWiles and GL2ModularityLiftingPartII naming ALS.6.5 and ALS.4.15) agree with the head; both consumers cite those units.
- Overlap check: read PotentialAutomorphyInfrastructure, AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups; nothing newly shared. The eight open revisions conflict with this pull request only in other folders, and the description states the order for each.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared; largest share ACC+23, 71 of 253 bracketed locators as counted at `dcd4f41`; no layer added, removed or reordered, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961) as used for boundary cohomology by Harder–Raghuram (2015). Rests on the README's sources and on CG18 and HR15, read.

## Not verifiable

- none this round (no locator lies in a changed passage).

## Source issues

- none

## For the human reviewers

- none
