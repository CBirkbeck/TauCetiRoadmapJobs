# Review of EtaleDualityAndPerverseSheaves (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 49 lines changed since `3bddf73`: the folder gains the generated `STATUS.md` and `PROGRESS.md`, byte for byte as on main, through a merge of main; `README.md` and `Suggested.lean` are unchanged. Accepted, with no finding. The merge also moved the library pins, and the pinned Tau Ceti now proves the two §0.1 statements that `Suggested.lean` still carries with `sorry` (one small correction, not blocking); one format note is carried from the previous review. One point stays with the human reviewers: the Deligne–Lusztig paper has no legal open copy.

## C01 — The two §0.1 statements of `Suggested.lean` are theorems of the pinned Tau Ceti since the pin moved

An implementer who takes `uniformizerQuotient_selfInjective` and `finiteModule_eval_bijective` as open targets is asked for nothing: on a copy of the file importing `TauCeti.Algebra.Module.Injective.PrincipalIdealRing` and `TauCeti.Algebra.Module.Injective.Bidual`, the first closes with `Module.Injective.quotient_self (by simpa using pow_ne_zero m hπ.ne_zero)` (the hypothesis `0 < m` is not used: for `m = 0` the quotient is the zero ring) and the second with `Module.bijective_dual_eval R M`, through the instance `Module.IsReflexive.of_injective_of_finite`. Both elaborate with no error. The folder's own `STATUS.md` says the same ("§0.1 … is done"), while §0.1 of the README (line 39) names no declaration. The pinned Tau Ceti also has the similitude determinants of §8.1 in `TauCeti/LinearAlgebra/BilinearForm/Similitude.lean` (`LinearMap.BilinForm.det_eq_pow_of_isAlt_of_compl₁₂_self_eq_smul`, `…algebraMap_det_eq_neg_one_pow_mul_pow_of_compl₁₂_self_eq_smul`, the two parity theorems) and the graded datum of §8.2 in `TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`; those are not one-step restatements of the Lean statements here (perfect pairing against nondegenerate form, and the middle-degree formulas are not yet stated for the datum).

The smallest repair: in §0.1, after the statements, a line `*In Tau Ceti:*` naming `Module.Injective.quotient_self`, `TauCeti.quotientMaximalIdealPow_injective` and `Module.IsReflexive.of_injective_of_finite`, and the two theorems leave `Suggested.lean` (its docstring then no longer lists §0.1 among the stated results); §8.1 and §8.2 would take the same line for the declarations above, their statements staying as they are. The same holds of the roadmap on main, so this can equally be done in a later revision.

## N01 — The Check of the quotient formula has every term equal to zero, so it does not see the factor `|Π|⁻¹`

In the second Check of lefschetzDevissage in §7.6 (line 7493), `Lef(1, X/Π) = ½(Lef(1, X) + Lef(−1, X))` reads `0 = ½(0 + 0)`, which also holds without the `½`. A Check that would fail for the unnormalised sum: `Π = ℤ/2` exchanging the two points of `X`, where `X/Π` is a point and `1 = ½(2 + 0)`.

## Previous findings

- The previous report (of `3bddf73`) was an acceptance with no finding. Its R01 line (FiniteReductiveGroups 3.4 stating the stabilizer lemma twice) stays repaired: 3.4 reads "This is EtaleDualityAndPerverseSheaves §7.6: (a)–(c) are *lefschetzGroupActions* …" (lines 1238–1242).
- N01 of the previous report (not a finding) is unchanged and is written again above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| uniformizerQuotient_selfInjective (§0.1), cited by the new status text as done | `O = ℤ_p`, `m = 1`; `m = 0`; negative control `I = ⊥`, `R = ℤ` | `m = 1`: `𝔽_p`, a field, injective; `m = 0`: `span{1} = ⊤`, zero ring, injective; `ℤ`: `2ℤ → ℤ`, `2 ↦ 1` has no extension (`2x = 1`) | true; proved at the pin by `Module.Injective.quotient_self` (`I ≠ ⊥`) | C01 |
| finiteModule_eval_bijective (§0.1) | `R = ℤ/4`, `M = ℤ/2`; negative control `R = ℤ`, `M = ℤ/2` | `Hom(ℤ/2, ℤ/4) = ℤ/2`, bidual `ℤ/2`, eval bijective; over `ℤ` the dual is `0`, eval not injective (`ℤ` not self-injective) | true; proved at the pin (`Module.IsReflexive.of_injective_of_finite`) | C01 |
| Similitude determinant `det φ = (−1)^{m₋} s^b` (§8.1), as the status text states it | `b = 1`, `B(x,y) = xy`, `φ = −1`, `c = 1`, `s = 1` and `s = −1`; hyperbolic plane, `φ = diag(a, c/a)` | `s = 1`: `m₋ = 1`, `(−1)¹·1 = −1 = det`; `s = −1`: `m₋ = 0`, `(−1)⁰·(−1) = −1`; alternating: `det = c = c^{2/2}` | agrees with form_similitude_det_symm and _alt | none |
| Reciprocity `det F_i · det(1 − X F_j) = (−1)^{b_i} det(q^d X − F_i)` (§8.2), status text against poincareReciprocityExport | `d = 1`, `i = 0`, `j = 2`, `F₀ = 1`, `F₂ = q` | status form: `1·(1 − qX)` and `−(qX − 1)`; Lean form: `(1 − qX)·1` and `(−qX)(1 − 1/(qX)) = 1 − qX` | the two forms agree | none |
| `Δ² = q^{dχ}`, `dχ` even (§8.2) | curve of genus `g` (`d = 1`); `d = 2`; char 2 control `d = 1`, `b₁ = 1` | `χ = 2 − 2g`, `dχ` even; `Δ = 1·q^{−g}·q = q^{1−g}`, `Δ² = q^{2−2g} = q^{dχ}`; `d = 2`: `2χ` even; control: `χ = 1`, `dχ` odd, excluded by `2 ≠ 0` | holds | none |

The diff changes no statement; the rows for the untouched statements stand as in the previous review, of `3bddf73`.

- Source locators checked against the text: 0 new. The diff changes no locator, and none of the 15 seeded targets (§§2.6, 2.8, 2.10, 2.12, 3.5, 4.2, 4.4, 5.4, 5.6, 6.3, 6.4, 6.5, 7.3, 7.5, 8.1) lies in a changed passage: the changed files are the two generated ones. The README flags no locator as unverified.
- Library declarations opened at the pins (Tau Ceti `f98bd9c`): `Module.Injective.quotient_self` and `Module.Baer.quotient_self` (`TauCeti/Algebra/Module/Injective/PrincipalIdealRing.lean`), `Module.IsReflexive.of_injective_of_finite` (`…/Injective/Bidual.lean`), `TauCeti.quotientMaximalIdealPow_injective` (`TauCeti/Algebra/Module/DiscreteValuationRing/Injective.lean`), six theorems of `TauCeti/LinearAlgebra/BilinearForm/Similitude.lean`, `TauCeti.GradedFrobeniusDuality` and its theorems (`TauCeti/LinearAlgebra/Graded/FrobeniusDuality.lean`). All but the first file are absent at the previous pin (`2fd255d`).
- One-tactic probe: 2 of the 7 `sorry` theorems close from the pinned Tau Ceti (C01); the other five were not found to.
- Cross-roadmap citations resolved: none new (no changed section cites another roadmap, so the report has no citation table); FiniteReductiveGroups 3.4 at this head still cites §7.6 as the single owner.
- Record: `README.md`, `Suggested.lean` and `metadata.toml` are identical to `3bddf73`; 9 layers as at the merge base, 0 headings removed, §7.6 the one heading added against main. `STATUS.md` and `PROGRESS.md` are identical to main's.
- Dependency check: `depcheck: 37 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed in the worker's run. Elaboration of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/Suggested.lean` with `lake env lean` at the new pins: 7 `sorry` warnings, no error. Every file the pull request changes against main lies under `TauCetiRoadmap/`, in a folder it owns.
- Description: read against this head. It names §7.6 as the addition to this roadmap and DeligneLusztigTheory and FiniteReductiveGroups as its consumers; the merge of main changes nothing it describes.

Overlap check: EtaleCohomologyFoundations, LefschetzPencilsAndVanishingCycles and ClassicalAdicEtaleCohomology stand as read in the previous reviews; the changed passages are generated files and share nothing with them. No id this README cites is dropped by an open pull request, and no open pull request changes this folder with a conflicting head.

Source independence: changed passages only. The 49 added lines are the two generated files, taken unchanged from main; 0 passages compared with a source; no layer was added, removed or reordered, so the contents were not compared.

Research link: §7.6 is the Lefschetz-number calculus of Deligne–Lusztig 1976 §3 (as in Serre 1977 and Dudas–Michel 2015 §13) on which Deligne–Lusztig induction rests; the roadmap's headlines (decomposition theorem; Fujiwara–Varshavsky trace formula, Varshavsky 2023, Hansen–Kaletha–Weinstein 2022) serve geometric Satake and local Langlands. Rests on the README and the three sources read.

## Not verifiable

- Deligne-Lusztig-1976, Proposition 3.3, Theorem 3.2 with the first step of its proof, and Proposition 6.4: the paper has no legal open copy (JSTOR only). The locators were checked in an earlier review through the attributions in Serre-1977 and Illusie-Zheng-2013; the text is unchanged.

## Source issues

- none

## For the human reviewers

- Deligne-Lusztig-1976 (Ann. of Math. 103) has no legal open copy; its four locators in §7.6 of `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md` (lines 7431, 7481, 7510, 7606) were checked only through Serre-1977 and Illusie-Zheng-2013.
- The decisions of the human reviewers recorded for this pull request concern the RiemannHypothesisForDirichletLFunctions family; nothing in this folder falls under them, and none was needed here.
