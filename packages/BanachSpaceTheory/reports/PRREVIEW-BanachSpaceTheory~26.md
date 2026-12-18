# Review of BanachSpaceTheory (pull request #6706 at 9f2dad6)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `798eca5`, so this round read the pull request's title and description against the head. Every sentence that bears on this folder holds (one new section, B7.HermitianNorms; nothing removed or renumbered; no supplier added; `Suggested.lean` unchanged), and the counts the text gives (45 sections, 8 roadmaps, 18 files, 6 Lean files) were recomputed and agree. There is no finding, so the folder is accepted, with two small corrections and three format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — Untouched text: README §7.2 and §5.6, with `Suggested.lean` lines 171, 254, 261 and 270. Four statements restated with `sorry` are already proved by the pinned Tau Ceti

The acceptance test asks for four results the library already has, and §7.2 carries no *In Tau Ceti:* line naming what realises them.

- `banachMazurDist_euclideanSpace_le_sqrt` is `TauCeti.banachMazurDist_euclideanSpace_le_sqrt_finrank` (`TauCeti/Analysis/InnerProductSpace/JohnEllipsoid.lean`) after substituting `n = finrank 𝕜 E`.
- `garling_gordon` is `Submodule.exists_isIdempotentElem_ker_eq_norm_le_sqrt_finrank_add`, with the same hypotheses.
- `kadec_snobar` is `Submodule.exists_projection_norm_le_sqrt_finrank` composed with the inclusion of the subspace. Both are in `TauCeti/Analysis/Normed/Module/KadecSnobar.lean`.
- `exists_lpInftyDualEquiv` is `MeasureTheory.Lp.dualEquiv` at `p = ∞`, `q = 1` with `MeasureTheory.Lp.dualEquiv_apply` (`TauCeti/MeasureTheory/Function/Lp/Dual.lean`, σ-finite `μ`).

For a separate pull request: keep the four statements in the README, name these declarations on *In Tau Ceti:* lines in §§7.2 and 5.6, and take the four restatements out of `Suggested.lean`.

## C02 — Untouched text: README §1.2 (line 186), §5.6 (lines 1463 and 1484) and the Tau Ceti contracts (lines 2230–2232). Two Tau Ceti names are not declared at the pin

A reader who searches the pinned library for these names finds nothing.

- `TauCeti.exists_sum_smul_norm_sub_lt_of_tendsto_weak` occurs nowhere; `TauCeti/Analysis/LocallyConvex/Mazur.lean` declares `TauCeti.exists_sum_smul_mem_of_tendsto_weak` and `TauCeti.exists_tendsto_sum_smul_of_tendsto_weak`.
- `MeasureTheory.Lp.dualOneEquiv` and the file `MeasureTheory/Function/L1Space/Dual.lean` cited for it do not exist. The pin has `MeasureTheory.Lp.dualEquiv` for σ-finite measures, with `MeasureTheory.Lp.toDual_surjective` beside it, in `TauCeti/MeasureTheory/Function/Lp/Dual.lean`; so the clause "surjectivity is not asserted there" (line 2232) is out of date as well.

For a separate pull request: replace the two names and that clause.

## N01 — The subscript of `‖·‖_J` can be read as the John ellipsoid of §7.2, which it is not

The unit ball of `‖·‖_J` (line 1986) is the least-volume ellipsoid containing the unit ball of the norm (Löwner's ellipsoid in Gaudron's Définition–Théorème 2.4), not the maximal inscribed ellipsoid of §7.2 that the same item uses for `‖·‖_H`. A clause after the definition saying so would remove the ambiguity.

## N02 — The three Tau Ceti declarations the item consumes are not recorded in the supplier contracts

The needs line of B7.HermitianNorms (lines 1999–2002) names `TauCeti.exists_isMaxVolumeEllipsoid`, `ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_one` and `ContinuousLinearEquiv.IsMaxVolumeEllipsoid.norm_le_sqrt_finrank_mul_norm_apply`; none appears under "From Tau Ceti" or on an *In Tau Ceti:* line. An entry under "From Tau Ceti", or the §7.2 line suggested in C01, would record them.

## N03 — The layer guide and the scope paragraph name every other lettered item but not B7.HermitianNorms

The guide's sentence on B7 (lines 60–61) and the scope paragraph's list of ids other roadmaps cite (lines 2140–2141) do not mention the new item. Adding it to both would keep them complete.

## Previous findings

- The previous review, of `798eca5`, raised no finding (no R01).
- C01 — not repaired: `Suggested.lean` lines 171, 254, 261, 270 still restate four results the pinned Tau Ceti proves; untouched text, carried as C01.
- C02 — not repaired: README lines 186, 1463, 1484, 2230–2232 still name two Tau Ceti declarations absent at the pin; untouched text, carried as C02.
- N01, N02, N03 — not repaired: lines 1986, 1999–2002, 60–61 and 2140–2141 read as before; carried under the same numbers.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| B7.HermitianNorms, first clause: `‖x‖_H ≤ ‖x‖ ≤ √n‖x‖_H` (the section the description names) | `ℓ^∞_2(ℂ)` at `(1,1)`, `(1,0)`; `ℓ¹_3(ℂ)` at `(1,1,1)`; `n = 1` | `ℓ^∞`: `‖·‖_H = |·|₂/√2`: `1 ≤ 1 ≤ √2`; `0.707 ≤ 1 ≤ 1`. `ℓ¹`: `‖·‖_H = |·|₂`: `√3 ≤ 3 = √3·√3`. `n = 1`: all equal | holds; `√n` attained | none |
| Needs line of the item: three Tau Ceti inputs | `JohnEllipsoid.lean` at the pin | `exists_isMaxVolumeEllipsoid` (theorem), `norm_le_one` (structure field, `‖T‖ ≤ 1`), `norm_le_sqrt_finrank_mul_norm_apply` (theorem) all declared | as cited | N02 |

The rows for the other statements stand as in the previous review, of `798eca5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| B7.HermitianNorms | this roadmap §7.2 (John's theorem over `𝕜`) | yes | yes | no other roadmap is cited; no section changed this round |

- The diff since `798eca5`: 0 lines in the folder; the nine files changed outside it lie in folders this pull request owns, each with a review of its own; nothing else outside the folder is changed.
- Pull request's text against the head: title and description give 45 sections in 8 roadmaps (recount of added section headings: 31 + 3 + 3 + 2 + 2 + 2 + 1 + 1 = 45), 18 files (diff against `main`: 18), six changed `Suggested.lean` files (6). For this folder: "One section each in … BanachSpaceTheory (Hermitian norms close to a given norm)" matches the one added heading; 46 insertions and 1 deletion, no heading or Lean declaration removed, no supplier added. No sentence is contradicted by the head and no change of this folder is left unstated.
- Library declarations opened at the pin: `JohnEllipsoid.lean`, `KadecSnobar.lean`, `Lp/Dual.lean`, `Mazur.lean` (for C01, C02 and the table).
- Record: merge base and head have the same layers, items and Lean declarations; one heading added, nothing removed.
- Overlap check: read SNumbers, MarcinkiewiczSpaces and VonNeumannAlgebras; the third list is empty; nothing shared. The other open pull request by another author that touches this folder merges cleanly; the open pull request this one is a part of carries the same section and the description states the relation.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, 24 `sorry` warnings and nothing else.
- Seeded sample: none of its sections lies in changed text (there is none); not re-read.

Source independence: changed passages only; no passage changed since `798eca5`, so none compared this round (the previous review compared 6 passages with 2 sources, none shared); arrangement not compared (no layer added, removed or reordered).

Research link: B7.HermitianNorms is the John–Löwner comparison by which Gaudron (2008) and Chen–Moriwaki (2020) pass from normed to Hermitian adelic vector bundles in slope theory; it rests on the README's references and on the two texts read.

Scope: mainstream mathematics — Enflo, Acta Math. 130 (1973); James, Trans. AMS 113 (1964); Argyros–Haydon, Acta Math. 206 (2011); Pisier, Bull. AMS 49 (2012); Megginson, Springer GTM (1998); Chen–Moriwaki, Springer LNM (2020); venues verified from Crossref records of their DOIs. No cited author is the pull request's author; Tau Ceti already proves parts of B1–B7.

## Not verifiable

- F. John 1948 (Courant anniversary volume): no legal open copy known; cited only for the real maximal ellipsoid, which Gaudron's Définition–Théorème 2.4 also states.

Automatic checks set aside as false positives: none (every check passed).

## Source issues

- **Misprint** in Chen–Moriwaki (arXiv:1903.10798v1) at Theorem 1.2.54, p. 84: the source says the closing two-sided bound holds for the arbitrary Hermitian norm `‖·‖_h`; it should be for `‖·‖_J`, as the proof states on p. 85; affects nothing.

## For the human reviewers

- none
