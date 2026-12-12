# Review of EnriquesSurfacesAndIntegralNonexistence (pull request #5289 at cc53cfa)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review. The folder has not changed since `06d96a8` (0 lines); the commits since then change only AdicCoefficientsAndComparisonsPartII and PadicDifferentialEquationsAndRigidCohomology, which this roadmap does not cite. This round read the title and the description as they stand now against this head: the count in the title (36 = 32 + 2 + 2), the file counts and every sentence about this roadmap agree with the head. There is no finding and no small correction; two format notes are carried over, neither blocking. One question of scope, on unchanged text, stays with the human reviewers.

## N01 — Carried over, untouched text: §8.2a attributes `χ(L)=χ(L⊗ω_Y)` to the curve H

In the route of §8.2a (line 1764), "H makes h²(L) and h²(L⊗ω_Y) vanish and χ(L)=χ(L⊗ω_Y)" reads as if H gave the equality of Euler characteristics. H gives the two vanishings; the equality is Riemann–Roch with ω_Y numerically trivial (`χ(L⊗ω_Y) − χ(L) = L·K_Y = 0`). Splitting the sentence would make this clear.

## N02 — AlgebraicModuliForArithmeticGeometry §7.10.3 is added by three open pull requests

This pull request, #4856 and #3027 each add a §7.10.3 at the end of the same layer; each that merges after another renumbers its addition and its citations (here: §§2.3, 8.2, the Layer 8 Dependencies and two list entries). The description says so.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding and no small correction; its two format notes are accounted for.

- N01 — not repaired: line 1764 is unchanged. Written again as N01.
- N02 — stands as a note: the addition of §7.10.3 is still shared, now with #3027 as well. Written again as N02.

## Verified sound

### Adversarial table

The folder's diff since `06d96a8` is empty, so it changes no statement; the rows are for statements of this roadmap that the description's sentences cite, and for the description's own counts.

| Statement | Instances tried | Values computed on each side | Result; change |
| --- | --- | --- | --- |
| §8.4, which the description says derives one-relation regularity and Witt flatness | A = W[[T₁,…,T₁₂]]/(f), f = 2u + g, g ∈ (2,T)·(T) + (T)² | u a unit: f ∉ m², so A regular of dimension 13 − 1 = 12; 2 ≠ 0 in the domain A unless f = unit·2, excluded by the lift of §8.3a | Regular, flat, dimension 12; none |
| §8.4: absolute ramification index at least two | W-algebra map A → V, V a DVR, T_j ↦ m_V | 2u = −g ∈ m_V², so v(2) ≥ 2; V = W gives v(2) = 1, impossible | No W-point, hence no W₂-lift from one; none |
| §8.2 with AlgebraicModuliForArithmeticGeometry §7.10.3 ("applies the unit with b₁ = 0 and h¹(O) = h²(O)") | classical, μ₂ and α₂ Enriques surfaces in characteristic two | (h¹,h²) = (0,0), (1,1), (1,1); dim Pic = 0 = h¹ − h² in all three | Hypothesis of §7.10.3 met; none |
| Description: "35 new units in 12 supplier roadmaps" | sum of its table | 11 + 6 + 3 + 3 + 2 + 1 + 2 + 1 + 1 + 3 + 1 + 1 = 35, in 12 rows | Agrees; none |
| Title: 36 closures | the description's bullets | 32 citations (26 new units + 6 on `main`) + 2 stated in this roadmap + 2 settled in AdicCoefficientsAndComparisonsPartII = 36 | Agrees; none |
| Description: files changed | the pull request's diff against `main` | 24 README files; three `Suggested.lean` files (BreuilKisinModules, this roadmap, ModpRepresentationsOfGL2OverLocalFields) | Agrees; none |

The rows of the previous review, of `06d96a8`, for statements this change does not touch stand as written there.

### Supplier citations of the changed sections

No section of this folder changed, so there is no row; the table of the previous review, of `06d96a8`, stands. The two READMEs changed since then (AdicCoefficientsAndComparisonsPartII, PadicDifferentialEquationsAndRigidCohomology) are cited nowhere in this README.

### Counts

- Title and description against this head, read in the live text (33,025 characters, in full): the sentences about this roadmap checked one by one. It cites SmallRamificationAndAbelianVarietyBaseCasesPartII §§3.3 and 4.2 (§3.13 and the supplier contracts); AlgebraicModuliForArithmeticGeometryPartII §§0.3, 1.1, 1.3, 2.5, 3.7, 4.8–4.10; AlgebraicModuliForArithmeticGeometry §7.10.3 (heading present in that folder at this head); FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.6.12 in §8.2; §8.2a is the one heading added and *Supplier extension contracts* the one removed; §§4.5, 4.7 and 5.2 cite NeronModelsAndSemistableAbelianVarietiesPartII §2.9; pins Mathlib `9a422c5` and Tau Ceti `f98bd9c` in the README and the module docstring; no supplier citation of PadicHodgeTheory; the two supplier paragraphs the description calls stale are still as it says (D01).
- The description's sentences on what changed since `06d96a8`, spot-checked: AdicCoefficientsAndComparisonsPartII cites LefschetzPencilsAndVanishingCycles §§0.13 and 0.16 (both headings on `main`), keeps exactly two declarations (against SchemeAndStackFoundations and CrystallineCohomology), names `integralClosure.isFractionRing_of_finite_extension`, and extraction line numbers remain only from Layer PA.5 on; PadicDifferentialEquationsAndRigidCohomology changed by 13 lines, all on NoncommutativeAndEquivariantIwasawa §§F.6.1–F.6.2.
- Record: against the merge base, 9 layers kept, none retitled; `Suggested.lean`: two docstring lines changed, no declaration.
- Elaboration of `Suggested.lean`: 4 `declaration uses sorry` warnings (lines 51, 69, 117, 123), 0 errors.
- Automatic checks: all passed; the one note is the bare `import Mathlib`. Dependency check: `depcheck: 35 roadmaps, 158 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. No `gap:` token and no "must provide" in the README.
- Overlap check: read EnriquesSurfaces, K3Surfaces, NeronModelsAndSemistableAbelianVarietiesPartII; nothing shared with the changed passages (there are none). No open pull request drops an id this README cites; the description's merge-order block names the other pull requests that change this folder.
- Source locators: none checked; no locator lies in a changed passage, and no target of the seeded sample does.

Source independence: changed passages only; 0 passages compared (the folder is unchanged since `06d96a8`); largest share SCH23, as in the earlier reviews; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layer 8 and the integral endpoint carry Schröer's theorem that there is no Enriques surface over ℤ (SCH23, 2020) and the W₂ nonlifting of supersingular and exceptional Enriques surfaces (Schröer, DI21, 2019, §§3–7; Ekedahl–Shepherd-Barron, ESB21). Rests on the README's summary and on DI21 §§1–6, read in an earlier review.

## Not verifiable

- CDL2021, BM1977 and Fontaine are waived, CD89 and LLR04 uncertified; no locator into them is changed.
- The seeded sample was not read: none of its fifteen targets lies in a changed passage.
- The description's sentences about the other 23 folders were spot-checked only where the commits since `06d96a8` bear on them; each of those folders has a review of its own.

## Source issues

- none

## For the human reviewers

- Scope, unchanged text: README line 5 says both nonexistence theorems rest on two classification results beyond SCH23; the Layer 5 exclusions are called "a new proof target", with no source cited that proves them.
