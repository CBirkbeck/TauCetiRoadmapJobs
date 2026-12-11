# Review of ArithmeticLocallySymmetricSpaces (pull request #4856 at 1aad0c0)

**Verdict:** accepted

**Summary.** An incremental re-review of the 41 lines changed since `7b11bca`, together with the pull request's title and description as they stand now. The change repairs the previous small correction: `Suggested.lean` states existence and conjugacy of Cartan involutions on Tau Ceti's predicate `TauCeti.IsCartanInvolution` instead of a second copy of it, and ALS.0.1 keeps its statements and names the eight library declarations that realise part of it; every name resolves at the pin and says what the README says of it. The title and description agree with this head. Accepted with no finding and no small correction; one format note is carried over, not blocking, and nothing is left for a human to decide.

## N01 — The KTheoryLowDegrees entry under *Exact supplier contracts* still says "to a finite field"

The contract entry (README lines 5023–5024) reads "homomorphisms from arithmetic subgroups of `Res_{F/ℚ} PGL_n` to a finite field of characteristic `p`", while the scope paragraph (line 4811) and KTheoryLowDegrees §11.6 say the additive group of a finite field. Write "to the additive group of a finite field" there as well.

## Previous findings

The previous report (of `7b11bca`) had no finding (R); its small correction and its format note are accounted for here.

- C01 — repaired: `Suggested.lean` imports `TauCeti.Algebra.AlgebraicGroup.CartanInvolution`, drops its own predicate and states both theorems on `TauCeti.IsCartanInvolution`; ALS.0.1 has an *In Tau Ceti:* line and the sentence after it is reworded. No new problem.
- N01 — not repaired: the contract entry still reads "to a finite field of characteristic `p`". Repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| `IsCartanInvolution.exists` on `TauCeti.IsCartanInvolution` | `GL_n`, `θ` = inverse transpose; `𝔾_m`, `θ(t) = t⁻¹`; `𝔾_m`, `θ = id` | twisted points `U(n)`, compact; `{z : z z̄ = 1} = U(1)`, compact; `ℝˣ`, not compact, so the witness must be inversion | true on instances; elaborates; not in the library at the pin |
| `IsCartanInvolution.conj` | `𝔾_m` (abelian, inner conjugation trivial); `SO(2)`, `θ = id` and `θ` = inversion; `SL_2`, `θ = ad(J)` | `𝔾_m`: only `t⁻¹` is Cartan, `g = 1`; `SO(2)`: inversion gives `{z = z̄} = ℝˣ`, not Cartan, so only `id`; `SL_2`: `SU(2)` | consistent: uniqueness holds where conjugation is trivial |
| *In Tau Ceti:* line of ALS.0.1, eight names | each declaration opened at Tau Ceti `f98bd9c` | predicate: involution and compact image of `{p : p h = star (p (θ h))}`, on every `CommHopfAlgCat ℝ`; `GL_n`: `U(n)`; fixed points `GLOrthogonal`; quotient by a transpose-stable Hopf ideal; product iff; `SL_2`: conjugation by `S⁻¹ = (0,1;−1,0)`, `SU(2)`; identity iff real points compact; `GL_n`, `n ≠ 0`: `t·1` unbounded | each says what the README says of it |
| "are not among them" (existence, conjugacy, restriction of scalars, Killing criterion, uniqueness for compact `G(ℝ)`) | search of the six library files under `Algebra/AlgebraicGroup` that mention the predicate | no existence statement on `reductiveCommHopfAlgProperty`, no conjugacy by a real point, no uniqueness of the identity | true at the pin |
| "Shared algebraic Cartan comparison" (seeded sample; cites the changed predicate) | `GL_n`, `ρ` = standard, `b = 1` | `ρ(θ(g)) = (gᵗ)⁻¹`, twisted points in `U(b) = U(n)`: Cartan on both sides | unchanged statement; the predicate it names is the library's, equivalent to the dropped one (previous review) |
| Description: "82 new units in 23 supplier roadmaps" | the table's rows | 3+2+3+14+11+1+5+1+1+8+7+2+1+2+4+1+1+1+1+7+2+2+2 = 82, 23 rows | agrees |
| Description: "closes 94", "88 gap declarations", "6 declarations closed by statements of the consumer" | arithmetic of the text | 80 + 8 = 88; 88 + 6 = 94 | agrees with itself and the title |
| Description: "README files (48) and six Lean files" | files changed from the merge base `cc01c42` | 54 files: 48 `README.md`, 6 `Suggested.lean` (this roadmap's among them), none outside the 48 roadmap folders | agrees |
| Description, the ArithmeticLocallySymmetricSpaces paragraph and row | folder diff against the merge base | 3 headings added (ALS.4.14, ALS.4.15, ALS.6.5), 0 removed; 1 Lean declaration removed (`IsCartanInvolution`), 2 kept on Tau Ceti's predicate; *In Tau Ceti:* line present | agrees |

The rows for the untouched statements stand as in the previous review, of `7b11bca`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| ALS.0.1 | AdelicAlgebraicGroups AA.3.7 | yes, `### 3.7 Subgroup containment and orbit maps` | yes: the algebraic Cartan datum with `ρ(θ(g)) = b⁻¹ρ(g⁻¹)ᵀb` and its existence for connected reductive `ℚ`-groups | *Needs:* line untouched by the change |
| ALS.0.1 | RepresentationTheory/LieGroups, Layer 9 | yes, `## Layer 9: the Cartan, Iwasawa, and KAK decompositions` | yes | *Needs:* line untouched by the change |

- Library declarations opened at the pin (Tau Ceti `f98bd9c`), by name and file: `TauCeti.IsCartanInvolution`, `TauCeti.isCartanInvolution_refl_iff`, `TauCeti.isCartanInvolution_tensorProductCongr_iff` (`Algebra/AlgebraicGroup/CartanInvolution.lean`); `TauCeti.GeneralLinear.isCartanInvolution_inverseTransposeCoordinateIso`, `TauCeti.GeneralLinear.not_isCartanInvolution_refl` (`GeneralLinear/CartanInvolution.lean`); `TauCeti.GeneralLinear.isCartanInvolution_inverseTransposeQuotientIso` (`GeneralLinear/CartanInvolution/Subgroup.lean`); `TauCeti.GeneralLinear.toConv_comp_inverseTransposeCoordinateIso_eq_self_iff` (`GeneralLinear/InverseTranspose.lean`); `TauCeti.SpecialLinear.isCartanInvolution_innerConjugationIso_S_inv` (`SpecialLinear/CartanInvolution.lean`). 8 of 8 exist under the namespaces the README gives.
- Elaboration of `Suggested.lean`: exit 0, two warnings, both `declaration uses 'sorry'` (lines 46 and 53). The two elaborated types quantify over `H : TauCeti.FiniteTypeCommHopfAlgCat ℝ` with the reductivity hypothesis, as the README states; no binder lost.
- Padding: neither theorem closes in one tactic; no existence or conjugacy statement for the predicate is in the library at the pin (fourth row).
- Dependency check: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`. The automatic checks all passed.
- Record kept: against the merge base, 0 headings removed, 3 added, 9 layers unchanged; ALS.0.1 keeps every statement and Check.
- Seeded sample: only "Shared algebraic Cartan comparison" touches a changed passage (fifth row); no source locator lies in the changed lines.
- Pull request text: title and the quoted description read against the head and the folder's change; no sentence contradicted, no change of this folder left unstated.
- Overlap check: read PotentialAutomorphyInfrastructure, AdelicAlgebraicGroups, AutomorphicFormsOnReductiveGroups; nothing newly shared. The eight open revisions conflict with this pull request only in other folders; no id this roadmap cites is dropped, and none it defines is dropped.

Source independence: changed passages only; 3 passages compared (the *In Tau Ceti:* line, the reworded paragraph of ALS.0.1, the module docstring) with 1 source (Mil17 §1, as the library file cites it), none shared: they name library declarations; largest share ACC+23, 71 of 253 bracketed locators as counted at `dcd4f41`; no layer added, removed or reordered, so contents were not compared.

Research link: ALS.4.15 and ALS.6.5 are the boundary comparison (Lemma 5.9(3)) and the small-rank low-degree vanishing (Remark 9.3) that Calegari–Geraghty (2018) use for modularity lifting beyond Taylor–Wiles; ALS.4.14 is Kostant's theorem (1961) as used for boundary cohomology by Harder–Raghuram (2015). Rests on the README's sources and on CG18 and HR15, read.

## Not verifiable

- none this round (no source locator lies in a changed passage).

## Source issues

- none

## For the human reviewers

- none
