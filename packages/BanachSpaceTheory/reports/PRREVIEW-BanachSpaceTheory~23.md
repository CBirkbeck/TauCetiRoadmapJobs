# Review of BanachSpaceTheory (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `8703658`. The change adds the item B7.HermitianNorms with three references and widens one sentence of the Conventions; its statements were read against Chen–Moriwaki, Theorem 1.2.54, and Gaudron 2008, §§2 and 4, and the two-sided bounds, the uniqueness of the least-volume inner-product norm over `ℝ` and `ℂ`, the invariance under a conjugate-linear involution and both Checks were recomputed and hold. No finding: accepted, with three small corrections and two format notes, none blocking. One correction concerns the change (the pinned Tau Ceti already has the inputs of the item's first clause, which its needs line does not name); the other two concern untouched text and belong in a separate pull request. Nothing is left for a human to decide.

## C01 — The inputs of the first clause of B7.HermitianNorms are declarations of the pinned Tau Ceti, which the needs line does not name

An implementer reading "*Needs:* John's theorem over `𝕜` and `d(E,ℓ²_n) ≤ √n` of this layer" (README line 1999) would take both as open work of §7.2. At the pin they are proved: `TauCeti.exists_isMaxVolumeEllipsoid` gives a `ℂ`-linear `T : ℓ²_n → E` with `‖T‖ ≤ 1` (`ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_one`) and `|y| ≤ √n·‖T y‖` (`ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_sqrt_finrank_mul_norm_apply`), all in `TauCeti/Analysis/InnerProductSpace/JohnEllipsoid.lean`. With `‖x‖_H = |T⁻¹x|/√n` this is the first clause: `‖x‖_H ≤ ‖x‖ ≤ |T⁻¹x| = √n·‖x‖_H`. Neither pinned library has the least-volume norm, its uniqueness or the clause on `τ`, which remain the item's work.

The smallest change: name the three declarations in the needs line as the inputs of the first clause.

## C02 — Untouched text: README §7.2 and §5.6 with `Suggested.lean` lines 171, 254, 261 and 270. Four statements restated with `sorry` are proved by the pinned Tau Ceti

The acceptance test asks for four results the library has, and §7.2 carries no line naming what realises them. John's bound `banachMazurDist_euclideanSpace_le_sqrt` is `TauCeti.banachMazurDist_euclideanSpace_le_sqrt_finrank` (`TauCeti/Analysis/InnerProductSpace/JohnEllipsoid.lean`) after substituting `n = finrank 𝕜 E`. `garling_gordon` is `Submodule.exists_isIdempotentElem_ker_eq_norm_le_sqrt_finrank_add`, with the same hypotheses and conclusion, and `kadec_snobar` is `Submodule.exists_projection_norm_le_sqrt_finrank` composed with the inclusion of the subspace (both in `TauCeti/Analysis/Normed/Module/KadecSnobar.lean`). `exists_lpInftyDualEquiv` is `MeasureTheory.Lp.dualEquiv 𝕜 μ ∞ 1` with `MeasureTheory.Lp.dualEquiv_apply` (`TauCeti/MeasureTheory/Function/Lp/Dual.lean`, for σ-finite `μ` and `q ≠ ∞`), up to the order of the factors in the integrand.

For a separate pull request: keep the four statements in the README, name these declarations on *In Tau Ceti:* lines, and take the four restatements out of `Suggested.lean`.

## C03 — Untouched text: README §1.2 (line 186) and §5.6 (lines 1463, 1484, 2227). Two Tau Ceti names are not declared at the pin

A reader who searches the pinned library for them finds nothing. `TauCeti.exists_sum_smul_norm_sub_lt_of_tendsto_weak` occurs nowhere; `TauCeti/Analysis/LocallyConvex/Mazur.lean` declares `TauCeti.exists_sum_smul_mem_of_tendsto_weak` and `TauCeti.exists_tendsto_sum_smul_of_tendsto_weak`. `MeasureTheory.Lp.dualOneEquiv` and the file `MeasureTheory/Function/L1Space/Dual.lean` cited for it do not exist; the pin has `MeasureTheory.Lp.dualEquiv` in `TauCeti/MeasureTheory/Function/Lp/Dual.lean`, for σ-finite measures, and `MeasureTheory.Lp.toDual_surjective` beside it, so the clause "surjectivity is not asserted there" (line 2229) is out of date as well. For a separate pull request: replace the two names and the clause.

## N01 — The subscript of `‖·‖_J` can be read as the John ellipsoid of §7.2, which it is not

The unit ball of `‖·‖_J` (README line 1986) is the least-volume ellipsoid containing the unit ball of the norm, Löwner's ellipsoid `L(C)` of Gaudron's Définition–Théorème 2.4, whereas John's theorem in §7.2 is about the maximal inscribed one. The subscript is Chen–Moriwaki's, who call it the John norm. A clause saying so after the definition would remove the ambiguity.

## N02 — The list of downstream consumers does not name the two roadmaps that use the new item

SlopesOfHermitianVectorBundles 6.1 and HeightsRationalPointsAndObstructions §5.17d.1 cite B7.HermitianNorms; a line for them under "Downstream consumers" would record it.

## Previous findings

- The previous review raised no finding. Its C01 (the least-volume norm stated over `ℂ` only) is repaired: the item now reads "for every normed `𝕜`-space `V` of finite dimension `n ≥ 1`" and the Conventions say "the least-volume inner-product norm bounded above by a given norm is over `𝕜` and the rest over `ℂ`". Its C02 and C03 concerned untouched text and no longer apply: this head's B6.Cotype2 uses the `n`-fold family and limits the two-point family to constant `1`, and `kadec_snobar` is over `𝕜`. Its N01 stands as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| HermitianNorms, first clause: `‖x‖_H ≤ ‖x‖ ≤ √n‖x‖_H` over `ℂ` | `ℓ^∞_n(ℂ)`; `n = 1`, `‖z‖ = c·|z|` | polydisc: inscribed ellipsoid `B₂`, `‖T‖ = 1`, `‖T⁻¹‖ = √n`, `‖·‖_H = |·|₂/√n`; `n = 1`: `‖·‖_H = c|·|`, both equalities | holds | C01 |
| Route `‖x‖_H = |T⁻¹x|/‖T⁻¹‖` | any `T` with `‖T‖‖T⁻¹‖ ≤ √n` | `|T⁻¹x| ≤ ‖T⁻¹‖‖x‖`; `‖x‖ ≤ ‖T‖|T⁻¹x| = ‖T‖‖T⁻¹‖‖x‖_H ≤ √n‖x‖_H` | holds | none |
| Unique least-volume `‖·‖_J ≤ ‖·‖` over `𝕜`, `√n` bound | CM Theorem 1.2.54; `ℓ¹_n`, `ℓ^∞_n` over `ℂ`; `ℓ^∞_2(ℝ)`; `n = 1` | source maximises `det u` over `B_u ⊇ B` (least volume); `ℓ¹`: `B_J = B₂`, `|x|₁ ≤ √n|x|₂`; real square: `‖x‖_J = |x|₂/√2`, `|x|₂/√2 ≤ |x|_∞ ≤ |x|₂`; `n = 1`: `‖·‖_J = ‖·‖` | holds over `ℝ` and `ℂ` | N01 |
| `τ`-invariance of `‖·‖_J` | coordinate conjugation on `ℂ^n`; `ℓ^∞_n` | `h′(x,y) = conj h(τx,τy)` Hermitian; `‖τx‖_J ≤ ‖τx‖ = ‖x‖`; `τ² = 1` gives `|det_ℝ τ| = 1`, equal volume; `|conj x|₂/√n = |x|₂/√n` | holds | none |
| Check `ℓ^∞` | `n = 2`, `x = (1,1)` | `‖x‖_H = √2/√2 = 1`, `|x|_∞ = 1`, `|x|₂ = √2`: `1 ≤ 1 ≤ √2` | true | none |
| Check `ℓ¹` | `x = (1,…,1)` | `T = n^(−1/2)·id`, `‖T‖ = 1`, `‖T⁻¹‖ = √n`, `‖·‖_H = |·|₂`; `|x|₁ = n = √n·√n` | true, equality | none |
| Gaudron sentence, constant `√(2n)` | Gaudron (12); `E = ℂ` | (12): `d ≤ √(2n)`, `2n = dim_ℝ E`; `n = 1`: `d = 1 ≤ √2` | true, weaker than `√n` | none |
| Conventions sentence, lines 73–74 | the item | least-volume norm over `𝕜`, first clause and `τ` over `ℂ` | agrees with the item | none |
| §7.2 John's bound over `𝕜` (the item's input) | pinned `banachMazurDist_euclideanSpace_le_sqrt_finrank`; `ℓ¹_n` | `d(ℓ¹_n, ℓ²_n) = √n`, bound attained; pin states it for `RCLike 𝕜` | holds; proved at the pin | C02 |
| `kadec_snobar`, `garling_gordon`, `exists_lpInftyDualEquiv` | pinned declarations read; `dim F = 1` | Hahn–Banach projection of norm `1 = √1`; pin's statements have the same hypotheses | proved at the pin | C02 |

- Source locators checked against the text: 6. Chen–Moriwaki §1.2.8 and Theorem 1.2.54, printed p. 84 (arXiv:1903.10798v1, lines 3567–3620 of the cached text); Gaudron 2008, Définition–Théorème 2.4 (p. 30, lines 322–336), the complex case with (12) (pp. 35–36, lines 511–540), Définition 4.6 (p. 49, lines 981–989). None of the seeded sample's sections lies in the changed or affected text except §7.2 as the item's input, which was read against the pinned declarations.
- Library declarations opened at the pin: `TauCeti/Analysis/InnerProductSpace/JohnEllipsoid.lean` (`IsMaxVolumeEllipsoid`, `exists_isMaxVolumeEllipsoid`, `norm_le_sqrt_finrank_mul_norm_apply`, `norm_symm_le_sqrt_finrank`, `banachMazurDist_euclideanSpace_le_sqrt_finrank`), `TauCeti/Analysis/Normed/Module/KadecSnobar.lean` (two theorems), `TauCeti/MeasureTheory/Function/Lp/Dual.lean` (`dualEquiv`, `dualEquiv_apply`, `toDual_surjective`), `TauCeti/Analysis/LocallyConvex/Mazur.lean`. Neither pinned library has a least-volume (Löwner) ellipsoid or norm, so the new statement duplicates nothing.
- Cross-roadmap citations: the changed section cites no other roadmap (its needs line is internal to B7), so there is no citation table. Its two consumers in this pull request were read: SlopesOfHermitianVectorBundles 6.1 uses the bounds on `‖·‖_H` and the clause on `τ`; HeightsRationalPointsAndObstructions §5.17d.1 uses the least-volume norm, its `√n` bound and its invariance. The item states all three.
- Record: merge base and head have the same headings, layers, items and Lean declarations; one heading added, one line of the Conventions changed, 43 lines added. `Suggested.lean` is unchanged.
- Pull request's text: the description does not name this folder; its sentence that existing roadmaps receive sections stated in the generality of their sources covers the change and holds for it (Theorem 1.2.54 is over `ℝ` and `ℂ`, as the item now is).
- Overlap check: read SNumbers, MarcinkiewiczSpaces, BochnerSpaces (open and on main); the third list is empty; a search of all roadmaps for John and Löwner ellipsoids finds only consumers; nothing shared: BanachSpaceTheory owns the new item. Another open pull request touches this folder and merges cleanly with this one.
- Automatic checks: all passed. Dependency check: `depcheck: 37 roadmaps, 162 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: exit 0, 24 `sorry` warnings and nothing else; no `set_option`. The probe statements for C02 were not elaborated (the object files of the two Tau Ceti modules are not built here); C02 rests on reading the declarations.
- Downstream use: not rerun (a review of a change); the item's statement, 3 clauses: Hermitian norm within `√n` → pinned John ellipsoid declarations (C01); least-volume norm, uniqueness and bound → this item, Chen–Moriwaki Theorem 1.2.54; `τ`-invariance → this item, from uniqueness.

Source independence: changed passages only; 6 passages compared with 2 sources (Chen–Moriwaki, Gaudron 2008), none shared beyond a run of 4 words the mathematics forces; the Gaudron sentence summarises and does not translate. Largest share in the changed text: Chen–Moriwaki, 3 of 7 locators. Arrangement not compared: no layer added, removed or reordered. John 1948 could not be read.

Research link: B7.HermitianNorms is the John–Löwner comparison by which Gaudron (2008) and Chen–Moriwaki (2020) pass from normed to Hermitian adelic vector bundles in slope theory; HeightsRationalPointsAndObstructions §5.17d.1 uses it for Chen's convergence of maximal slopes. Rests on the README's references and on the two texts read.

## Not verifiable

- F. John 1948 (Courant anniversary volume): no legal open copy; cited only for the real maximal ellipsoid.

Automatic checks set aside as false positives: none failed. Two leads were dropped: the report of a lost normed-group binder on the two existence theorems (approximation property, scalar-plus-compact), where the space and its instances are bound inside the existential.

## Source issues

- **Misprint** in Chen–Moriwaki (arXiv:1903.10798v1) at Theorem 1.2.54, p. 84: the source says the final two-sided bound holds for the arbitrary norm `‖·‖_h`; it should be for `‖·‖_J`, as the proof shows (p. 85); affects nothing.

## For the human reviewers

- none
