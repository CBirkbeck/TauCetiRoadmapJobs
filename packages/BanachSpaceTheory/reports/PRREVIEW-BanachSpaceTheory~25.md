# Review of BanachSpaceTheory (pull request #6706 at 798eca5)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `2eed295`. The new item B7.HermitianNorms, the widened Conventions sentence and the three new references were read again against Chen–Moriwaki, Theorem 1.2.54, Gaudron 2008, §§2 and 4, and the pinned Tau Ceti declarations the needs line names; the two `√n` bounds, the uniqueness of the least-volume norm, the `τ`-invariance and both Checks were recomputed and hold. There is no finding, so the folder is accepted, with two small corrections (both on untouched text, for a separate pull request) and three format notes on the change, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README §7.2 and §5.6, with `Suggested.lean` lines 171, 254, 261 and 270. Four statements restated with `sorry` are already proved by the pinned Tau Ceti

The acceptance test asks for four results the library already has, and §7.2 carries no *In Tau Ceti:* line naming what realises them.

- `banachMazurDist_euclideanSpace_le_sqrt` is `TauCeti.banachMazurDist_euclideanSpace_le_sqrt_finrank` (`TauCeti/Analysis/InnerProductSpace/JohnEllipsoid.lean`) after substituting `n = finrank 𝕜 E`.
- `garling_gordon` is `Submodule.exists_isIdempotentElem_ker_eq_norm_le_sqrt_finrank_add`, with the same hypotheses (closed `M`, finite-dimensional quotient, `ε > 0`) and `IsIdempotentElem P` for `P.comp P = P`.
- `kadec_snobar` is `Submodule.exists_projection_norm_le_sqrt_finrank` composed with the inclusion of the subspace. Both are in `TauCeti/Analysis/Normed/Module/KadecSnobar.lean`.
- `exists_lpInftyDualEquiv` is `MeasureTheory.Lp.dualEquiv` at `p = ∞`, `q = 1` with `MeasureTheory.Lp.dualEquiv_apply` (`TauCeti/MeasureTheory/Function/Lp/Dual.lean`, σ-finite `μ`), up to the order of the factors in the integrand.

For a separate pull request: keep the four statements in the README, name these declarations on *In Tau Ceti:* lines in §§7.2 and 5.6, and take the four restatements out of `Suggested.lean`.

## C02 — Untouched text: README §1.2 (line 186), §5.6 (lines 1463 and 1484) and the Tau Ceti contracts (lines 2230–2232). Two Tau Ceti names are not declared at the pin

A reader who searches the pinned library for these names finds nothing.

- `TauCeti.exists_sum_smul_norm_sub_lt_of_tendsto_weak` occurs nowhere; `TauCeti/Analysis/LocallyConvex/Mazur.lean` declares `TauCeti.exists_sum_smul_mem_of_tendsto_weak` and `TauCeti.exists_tendsto_sum_smul_of_tendsto_weak`.
- `MeasureTheory.Lp.dualOneEquiv` and the file `MeasureTheory/Function/L1Space/Dual.lean` cited for it do not exist. The pin has `MeasureTheory.Lp.dualEquiv` for σ-finite measures, with `MeasureTheory.Lp.toDual_surjective` beside it, in `TauCeti/MeasureTheory/Function/Lp/Dual.lean`; so the clause "surjectivity is not asserted there" (line 2232) is out of date as well.

For a separate pull request: replace the two names and that clause.

## N01 — The subscript of `‖·‖_J` can be read as the John ellipsoid of §7.2, which it is not

The unit ball of `‖·‖_J` (line 1986) is the least-volume ellipsoid containing the unit ball of the norm: Löwner's ellipsoid `L(C)` in Gaudron's Définition–Théorème 2.4, not the maximal inscribed ellipsoid of §7.2 that the same item uses for `‖·‖_H`. The subscript is Chen–Moriwaki's, who call this the John norm. A clause after the definition saying so would remove the ambiguity.

## N02 — The three Tau Ceti declarations the item consumes are not recorded in the supplier contracts

The needs line of B7.HermitianNorms (lines 1999–2002) names `TauCeti.exists_isMaxVolumeEllipsoid`, `ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_one` and `ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_sqrt_finrank_mul_norm_apply`; none appears under "From Tau Ceti" or on an *In Tau Ceti:* line. An entry under "From Tau Ceti", or the §7.2 line suggested in C01, would record them.

## N03 — The layer guide and the scope paragraph name every other lettered item but not B7.HermitianNorms

The guide's sentence on B7 (lines 60–61) and the scope paragraph's list of "ids other roadmaps cite" (lines 2140–2141: B4.C, B4.0, B4.1, B5.LocalHaarDual, B6.Cotype2) do not mention the new item. Adding it to both would keep them complete.

## Previous findings

- The previous review, of this same text (the folder has not changed since the head it read), raised no finding.
- Its C01 and C02 concern untouched text, are not repaired, and stand as C01 and C02 above.
- Its N01, N02 and N03 are not repaired and stand under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| First clause over `ℂ`: `‖x‖_H ≤ ‖x‖ ≤ √n‖x‖_H` | `ℓ^∞_n(ℂ)`; `n = 1`, `‖z‖ = c|z|` | polydisc: `T = id`, `‖T‖ = 1`, `‖T⁻¹‖ = √n`, `‖·‖_H = |·|₂/√n`; `n = 1`: `‖·‖_H = c|·|`, both sides equal | holds | none |
| Route `‖x‖_H = |T⁻¹x|/‖T⁻¹‖` | any `T` with `‖T‖ ≤ 1`, `‖T⁻¹‖ ≤ √n`; `n = 0` | `|T⁻¹x| ≤ ‖T⁻¹‖‖x‖`; `‖x‖ ≤ ‖T‖|T⁻¹x| ≤ ‖T⁻¹‖‖x‖_H ≤ √n‖x‖_H`; `n = 0` gives `0/0`, excluded by `n ≥ 1` | holds | none |
| Needs line: three Tau Ceti inputs | statements at the pin | existence: locally compact field, equal finrank; field `‖T‖ ≤ 1`; `‖x‖ ≤ √(finrank)·‖Tx‖` for `RCLike`, inner-product source | as described | N02 |
| Unique least-volume `‖·‖_J ≤ ‖·‖` over `𝕜`, `‖x‖ ≤ √n‖x‖_J` | CM Thm 1.2.54; `ℓ¹_n(ℂ)`; `ℓ^∞_2(ℝ)`; `n = 1` | source: unique maximiser of `det u` over `B_u ⊇ B`; `ℓ¹`: `‖·‖_J = |·|₂`; square: `|x|₂/√2 ≤ |x|_∞ ≤ |x|₂`; `n = 1`: `‖·‖_J = ‖·‖` | holds | N01 |
| `τ`-invariance | coordinate conjugation on `ℓ^∞_n(ℂ)` | `h′(x,y) = conj h(τx,τy)` is Hermitian; `‖τx‖_J ≤ ‖τx‖ = ‖x‖`; `τ² = 1` gives `|det_ℝ τ| = 1`; `|x̄|₂/√n = |x|₂/√n` | holds | none |
| `τ`-invariance needs `τ` norm-preserving | `ℂ²`, `max(|z|,2|w|)`, `τ(z,w) = (w̄,z̄)` | `‖(z,w)‖_J² = |z|²/2 + 2|w|²`; `‖(1,0)‖_J² = 1/2`, `‖τ(1,0)‖_J² = 2`; `τ` not isometric | hypothesis needed and present | none |
| Check `ℓ^∞` | `n = 2`: `x = (1,1)`, `(1,0)` | `1 ≤ 1 ≤ √2`; `1/√2 ≤ 1 ≤ 1` | true | none |
| Check `ℓ¹` | `x = (1,…,1)` | `T = n^(−1/2)·id`: `‖T‖ = 1`, `‖T⁻¹‖ = √n`, `‖·‖_H = |·|₂`; `|x|₁ = n = √n·√n` | true, equality | none |
| Gaudron sentence, constant `√(2n)` | Gaudron (12); `E = ℂ` | (12): `d(E, ℓ²) ≤ √(2n) = √(dim_ℝ E)`; `n = 1`: `1 ≤ √2` | true, weaker than `√n` | none |
| Conventions sentence, lines 73–74 | the item, lines 1981–1990 | least-volume norm stated for `𝕜`; first clause and `τ` for complex `E` | agrees | none |
| §7.2 John bound, `kadec_snobar`, `garling_gordon`; §5.6 `exists_lpInftyDualEquiv` | pinned declarations; `ℓ¹_n`; `dim F = 1` | `d(ℓ¹_n, ℓ²_n) = √n` attained; Hahn–Banach projection of norm `1 = √1`; same hypotheses at the pin | proved at the pin | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| B7.HermitianNorms | this roadmap §7.2 (John's theorem over `𝕜`, `d(E,ℓ²_n) ≤ √n`) | yes | yes | same layer; no other roadmap is cited |
| B7.HermitianNorms | Tau Ceti `TauCeti.exists_isMaxVolumeEllipsoid` | yes | yes | locally compact field, equal finrank |
| B7.HermitianNorms | Tau Ceti `ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_one` | yes, structure field | yes | `‖T‖ ≤ 1` |
| B7.HermitianNorms | Tau Ceti `ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_sqrt_finrank_mul_norm_apply` | yes | yes | `RCLike`, inner-product source |

- Source locators checked against the text: 5. Chen–Moriwaki §1.2.8 and Theorem 1.2.54 on printed p. 84 (arXiv:1903.10798v1 text, lines 3567–3618); Gaudron 2008, Définition–Théorème 2.4 on p. 30 (lines 322–336), the complex case and (12) on pp. 35–36 (lines 511–540), Définition 4.6 on p. 49 (lines 981–989). None of the seeded sample's sections lies in the changed or affected text.
- Library declarations opened at the pin: `JohnEllipsoid.lean` (the structure, existence, `norm_le_sqrt_finrank_mul_norm_apply`, `norm_symm_le_sqrt_finrank`, `banachMazurDist_euclideanSpace_le_sqrt_finrank`), `KadecSnobar.lean` (both theorems), `Lp/Dual.lean` (`dualEquiv`, `dualEquiv_apply`, `toDual_surjective`), `Mazur.lean`. Neither pinned library has a Löwner ellipsoid or a least-volume inner-product norm.
- Record: merge base and head have the same layers, items and Lean declarations; the change adds one heading and 43 lines, widens one Conventions line and removes nothing. `Suggested.lean` is unchanged. Nothing outside the folders this pull request owns is changed.
- Overlap check: read SNumbers, MarcinkiewiczSpaces, TypeCotype and VonNeumannAlgebras; the third list is empty; nothing shared. A search of all roadmaps for Löwner and least-volume ellipsoids finds no other owner (IsotropicConvexBodies and OptimalTransport on `main` only use John's theorem); BanachSpaceTheory owns the new item. The one other open pull request by another author that touches this folder merges cleanly with it.
- Dependency check: `depcheck: 38 roadmaps, 143 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, 24 `sorry` warnings and nothing else. The two signature leads (a normed-group binder on `james` and `exists_scalarPlusCompact`) are in the unchanged Lean file and are not defects: the binder is present in the first and bound inside the existential in the second.
- Pull request's text: "One section each in … BanachSpaceTheory (Hermitian norms close to a given norm)" matches the change; no section removed or renumbered, no supplier added, no `Suggested.lean` declaration changed.
- Downstream use: not rerun (a review of a change). The item's 3 clauses: Hermitian norm within `√n` → pinned John-ellipsoid declarations; least-volume norm, uniqueness and bound → this item (Chen–Moriwaki, Theorem 1.2.54); `τ`-invariance → this item, from uniqueness.

Source independence: changed passages only; 6 passages compared with 2 sources (Chen–Moriwaki, Gaudron 2008), none shared beyond the three-word run "bounded above by", which the mathematics forces; largest share in the changed text Chen–Moriwaki, 3 of 7 locators; arrangement not compared (no layer added, removed or reordered). John 1948 could not be read.

Research link: B7.HermitianNorms is the John–Löwner comparison by which Gaudron (2008) and Chen–Moriwaki (2020) pass from normed to Hermitian adelic vector bundles in slope theory; it rests on the README's references and on the two texts read.

## Not verifiable

- F. John 1948 (Courant anniversary volume): no legal open copy known; cited only for the real maximal ellipsoid, which Gaudron's Définition–Théorème 2.4 also states.

Automatic checks set aside as false positives: none (every check passed).

## Source issues

- **Misprint** in Chen–Moriwaki (arXiv:1903.10798v1) at Theorem 1.2.54, p. 84: the source says the closing two-sided bound holds for the arbitrary Hermitian norm `‖·‖_h`; it should be for `‖·‖_J`, as the proof states on p. 85; affects nothing.

## For the human reviewers

- none
