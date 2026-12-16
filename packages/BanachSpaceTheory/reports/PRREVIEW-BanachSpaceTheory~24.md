# Review of BanachSpaceTheory (pull request #6706 at bc395f8)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 47 changed lines since `2eed295`. The new item B7.HermitianNorms, the widened Conventions sentence and the three new references were read against Chen–Moriwaki, Theorem 1.2.54, Gaudron 2008, §§2 and 4, and the pinned Tau Ceti declarations the needs line names; the `√n` bounds, the uniqueness of the least-volume norm over `ℝ` and `ℂ`, the `τ`-invariance and both Checks were recomputed and hold. There is no finding, so the folder is accepted, with two small corrections (both on untouched text, for a separate pull request) and three format notes on the change, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README §7.2 and §5.6, with `Suggested.lean` lines 171, 254, 261 and 270. Four statements restated with `sorry` are already proved by the pinned Tau Ceti

The acceptance test asks for four results that the library already has, and §7.2 has no *In Tau Ceti:* line naming what realises them.

- John's bound `banachMazurDist_euclideanSpace_le_sqrt` is `TauCeti.banachMazurDist_euclideanSpace_le_sqrt_finrank` (`TauCeti/Analysis/InnerProductSpace/JohnEllipsoid.lean`) once `n = finrank 𝕜 E` is substituted.
- `garling_gordon` is `Submodule.exists_isIdempotentElem_ker_eq_norm_le_sqrt_finrank_add`, with the same hypotheses and `IsIdempotentElem P` for `P.comp P = P`.
- `kadec_snobar` is `Submodule.exists_projection_norm_le_sqrt_finrank` composed with the inclusion of the subspace. Both of these are in `TauCeti/Analysis/Normed/Module/KadecSnobar.lean`.
- `exists_lpInftyDualEquiv` is `MeasureTheory.Lp.dualEquiv` at `p = ∞`, `q = 1`, with `MeasureTheory.Lp.dualEquiv_apply` (`TauCeti/MeasureTheory/Function/Lp/Dual.lean`, σ-finite `μ`), up to the order of the factors in the integrand.

The new item's needs line already names the John-ellipsoid declarations. For a separate pull request: keep the four statements in the README, name these declarations on *In Tau Ceti:* lines in §§7.2 and 5.6, and take the four restatements out of `Suggested.lean`.

## C02 — Untouched text: README §1.2 (line 186), §5.6 (lines 1463 and 1484) and the Tau Ceti contracts (lines 2230–2232). Two Tau Ceti names are not declared at the pin

A reader who searches the pinned library for these names finds nothing.

- `TauCeti.exists_sum_smul_norm_sub_lt_of_tendsto_weak` occurs nowhere. `TauCeti/Analysis/LocallyConvex/Mazur.lean` declares `TauCeti.exists_sum_smul_mem_of_tendsto_weak` and `TauCeti.exists_tendsto_sum_smul_of_tendsto_weak`.
- `MeasureTheory.Lp.dualOneEquiv` and the file `MeasureTheory/Function/L1Space/Dual.lean` cited for it do not exist. The pin has `MeasureTheory.Lp.dualEquiv`, for σ-finite measures, with `MeasureTheory.Lp.toDual_surjective` beside it in `TauCeti/MeasureTheory/Function/Lp/Dual.lean`. So the clause "surjectivity is not asserted there" (line 2232) is out of date too.

For a separate pull request: replace the two names and that clause.

## N01 — The subscript of `‖·‖_J` can be read as the John ellipsoid of §7.2, which it is not

The unit ball of `‖·‖_J` (line 1986) is the least-volume ellipsoid containing the unit ball of the norm. That is Löwner's ellipsoid `L(C)` in Gaudron's Définition–Théorème 2.4. John's theorem in §7.2, which the same item uses for `‖·‖_H`, is about the maximal inscribed ellipsoid. The subscript is Chen–Moriwaki's, who call this the John norm. A clause after the definition saying so would remove the ambiguity.

## N02 — The three Tau Ceti declarations the item consumes are not recorded in the supplier contracts

The needs line of B7.HermitianNorms (lines 1999–2002) names `TauCeti.exists_isMaxVolumeEllipsoid`, `ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_one` and `ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_sqrt_finrank_mul_norm_apply`. None of them appears under "From Tau Ceti" or on any *In Tau Ceti:* line. One of two additions would record them: an entry under "From Tau Ceti", or the §7.2 line suggested in C01.

## N03 — The layer guide and the scope paragraph name every other lettered item but not B7.HermitianNorms

The guide's sentence on B7 (lines 60–61) does not mention the new item. Neither does the scope paragraph's list (lines 2140–2141), which names B4.C, B4.0, B4.1, B5.LocalHaarDual and B6.Cotype2 as "ids other roadmaps cite". Adding B7.HermitianNorms to both would keep them complete.

## Previous findings

- The previous review, of the same text at the head of the pull request this one is split from, raised no finding.
- Its C01 is repaired. The needs line now reads "for the first clause, Tau Ceti `TauCeti.exists_isMaxVolumeEllipsoid` …, `…norm_le_one` (`‖T‖ ≤ 1`) and `…norm_le_sqrt_finrank_mul_norm_apply`".
- Its C02 and C03 concern untouched text and are not repaired. They stand as C01 and C02 above.
- Its N01 is not repaired and stands as N01.
- Its N02 (record the consumers) no longer applies to this part: no roadmap in this pull request or on `main` cites B7.HermitianNorms.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| First clause over `ℂ`: `‖x‖_H ≤ ‖x‖ ≤ √n‖x‖_H` | `ℓ^∞_n(ℂ)`; `n = 1`, `‖z‖ = c|z|` | polydisc: ellipsoid `B₂`, `‖T‖ = 1`, `‖T⁻¹‖ = √n`, `‖·‖_H = |·|₂/√n`; `n = 1`: `‖T⁻¹‖ = 1`, `‖·‖_H = c|·|`, both equalities | holds | none |
| Route `‖x‖_H = |T⁻¹x|/‖T⁻¹‖` | any `T` with `‖T‖‖T⁻¹‖ ≤ √n`; `n = 0` | `|T⁻¹x| ≤ ‖T⁻¹‖‖x‖`; `‖x‖ ≤ ‖T‖|T⁻¹x| ≤ √n‖x‖_H`; `n = 0` would divide by `‖T⁻¹‖ = 0`, excluded by `n ≥ 1` | holds | none |
| Needs line: the three Tau Ceti inputs | pinned statements | existence over locally compact `𝕜`, equal finrank; `‖T‖ ≤ 1` field; `‖y‖ ≤ √n‖Ty‖` for inner-product source; product `≤ 1·√n` | holds | N02 |
| Unique least-volume `‖·‖_J ≤ ‖·‖` over `𝕜`, `√n` bound | CM Thm 1.2.54; `ℓ¹_n(ℂ)`; `ℓ^∞_2(ℝ)`; `n = 1` | source maximises `det u` over `B_u ⊇ B`; `ℓ¹`: `B_J = B₂`; square: `‖x‖_J = |x|₂/√2 ≤ |x|_∞ ≤ |x|₂`; `n = 1`: `‖·‖_J = ‖·‖` | holds | N01 |
| `τ`-invariance, positive case | coordinate conjugation on `ℓ^∞_n(ℂ)` | `h′(x,y) = conj h(τx,τy)` Hermitian, linear in first slot; `τ² = 1` gives `|det_ℝ τ| = 1`; `|conj x|₂/√n = |x|₂/√n` | holds | none |
| `τ`-invariance, hypothesis needed | `ℂ²`, `max(|z|,2|w|)`, `τ(z,w) = (w̄,z̄)` | `‖·‖_J² = |z|²/2 + 2|w|²` (max `ab`, `a + b/4 = 1`); `‖(1,0)‖_J² = 1/2`, `‖τ(1,0)‖_J² = 2`; `τ` not norm-preserving | hypothesis is needed and present | none |
| Check `ℓ^∞` | `n = 2`, `x = (1,1)`, `x = (1,0)` | `1 ≤ 1 ≤ √2`; `1/√2 ≤ 1 ≤ 1` | true | none |
| Check `ℓ¹` | `x = (1,…,1)` | `T = n^(−1/2)·id`, `‖T‖ = 1`, `‖T⁻¹‖ = √n`, `‖·‖_H = |·|₂`; `|x|₁ = n = √n·√n` | true, equality | none |
| Gaudron sentence, constant `√(2n)` | Gaudron (12); `E = ℂ` | (12): `d(E, ℓ²) ≤ √(2n) = √(dim_ℝ E)`; `n = 1`: `1 ≤ √2` | true, weaker than `√n` | none |
| Conventions sentence, lines 73–74 | the item, lines 1981–1990 | least-volume norm over `𝕜`; first clause and `τ` over `ℂ` | agrees | none |
| §7.2 John bound, `kadec_snobar`, `garling_gordon`, `exists_lpInftyDualEquiv` | pinned declarations; `ℓ¹_n`; `dim F = 1` | `d(ℓ¹_n, ℓ²_n) = √n` attained; Hahn–Banach projection norm `1 = √1`; same hypotheses at pin | proved at the pin | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| B7.HermitianNorms | this roadmap §7.2 (John's theorem over `𝕜`, `d(E,ℓ²_n) ≤ √n`) | yes | yes | same layer |
| B7.HermitianNorms | Tau Ceti `TauCeti.exists_isMaxVolumeEllipsoid` | yes, `JohnEllipsoid.lean` | yes | any locally compact field, equal finrank |
| B7.HermitianNorms | Tau Ceti `ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_one` | yes, structure field | yes | `‖T‖ ≤ 1` |
| B7.HermitianNorms | Tau Ceti `ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_sqrt_finrank_mul_norm_apply` | yes | yes | `RCLike`, inner-product source |

- Source locators checked against the text: 5. Chen–Moriwaki §1.2.8 and Theorem 1.2.54, printed p. 84 (arXiv:1903.10798v1 text, lines 3567–3618). Gaudron 2008: Définition–Théorème 2.4 on p. 30 (lines 322–336); the complex case and (12) on pp. 35–36 (lines 511–540); Définition 4.6 on p. 49 (lines 981–989). None of the seeded sample's sections lies in the changed or affected text.
- Library declarations opened at the pin: `JohnEllipsoid.lean` (structure, existence, `norm_le_sqrt_finrank_mul_norm_apply`, `norm_symm_le_sqrt_finrank`, both distance bounds), `BanachMazur.lean` (`banachMazurDist`), `KadecSnobar.lean`, `Lp/Dual.lean`, `Mazur.lean`. Neither library has a Löwner ellipsoid or a least-volume Hermitian norm.
- Record: the merge base and the head have the same layers, items and Lean declarations. The change adds one heading and 43 lines and widens one line of the Conventions; nothing is removed. `Suggested.lean` is unchanged. This folder is identical at the head of the parent pull request, and the other open pull request touching it merges cleanly.
- Overlap check: read SNumbers, MarcinkiewiczSpaces, VonNeumannAlgebras (on main and open) and TypeCotype (open); the third list is empty. A search of all roadmaps for John–Löwner and least-volume ellipsoids finds only consumers (at open heads). Nothing is shared: BanachSpaceTheory owns the new item.
- Dependency check: `depcheck: 37 roadmaps, 143 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, 24 `sorry` warnings and nothing else. Two signature leads (a lost normed-group binder on `james` and `exists_scalarPlusCompact`) were dropped: in the second the space is bound inside the existential, and the first carries the binder.
- Pull request's text: "One section each in … BanachSpaceTheory (Hermitian norms close to a given norm)" matches the change. The item's sources (John 1948, Gaudron 2008, Chen–Moriwaki 2019/2020) predate the date given, and the item is stated in their generality. No section is removed or renumbered, no supplier is added and no `Suggested.lean` declaration changes.
- Downstream use: not rerun (a review of a change). The item has 3 clauses: Hermitian norm within `√n` → pinned John-ellipsoid declarations; least-volume norm with uniqueness and bound → this item (Chen–Moriwaki Theorem 1.2.54); `τ`-invariance → this item, from uniqueness.

Source independence: changed passages only; 6 passages compared with 2 sources (Chen–Moriwaki, Gaudron 2008). Nothing is shared beyond the 3-word run "bounded above by", which the mathematics forces; the Gaudron sentence summarises the French and does not translate it. Largest share in the changed text: Chen–Moriwaki, 3 of 7 locators. Arrangement not compared: no layer is added, removed or reordered. John 1948 could not be read.

Research link: B7.HermitianNorms is the John–Löwner comparison that Gaudron (2008) and Chen–Moriwaki (2020) use to pass from normed to Hermitian adelic vector bundles in slope theory. This rests on the README's references and on the two texts read.

## Not verifiable

- F. John 1948 (Courant anniversary volume): no legal open copy is known. It is cited only for the real maximal ellipsoid.

Automatic checks set aside as false positives: none (every check passed).

## Source issues

- **Misprint** in Chen–Moriwaki (arXiv:1903.10798v1) at Theorem 1.2.54, p. 84: the source says the closing two-sided bound holds for the arbitrary Hermitian norm `‖·‖_h`; it should be for `‖·‖_J`, as the proof states on p. 85; affects nothing.

## For the human reviewers

- none
