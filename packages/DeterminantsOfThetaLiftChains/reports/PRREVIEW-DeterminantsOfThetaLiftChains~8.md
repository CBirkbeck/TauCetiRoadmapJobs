# Review of DeterminantsOfThetaLiftChains (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/DeterminantsOfThetaLiftChains/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `3bbfe1e`. Accepted: there are no findings, one small correction and no format notes. The change renames, in the method paragraph and the *Needs:* line of 5.9, the result cited from WeilRepresentationsOnBanachSpacesOfData §7.4 (c) to "the proportionality of periods", which is that section's title at this head; statements 5.9 (a) and (b) are unchanged and agree with the formal theorems of [ShortProof]. The previous review had no findings to repair. One fact about the roadmap's main source is left for the human reviewers.

## C01 — With its new name, the first step of a diagonal turn is described as a rewriting, which §7.4 (c) does not provide

In the method paragraph of 5.9 (line 1379): "By the proportionality of periods, the period is first rewritten as an integral over the group of `Ỹ^{j+1}_j = Y^{j+1}_j`". A reader who opens WeilRepresentationsOnBanachSpacesOfData §7.4 (c) finds no equality of a period with an integral: its conclusion is that the sums of periods are `β·c_o` for one `β`. The formal step has the same shape: if the integrals over the group of the shared space are multiples of one family by constants independent of the twist and the forms, then so are the periods on the path (ShortProof, `New.Data.isProportional_of_columnPeriod`, `New/Determinant/AuxiliaryForms/DiagonalTurns.lean`, source lines 346–354); the third step is the converse passage (`IsProportional.exists_rowPeriod_eq_mul`, line 382). Under the former name the sentence read as naming a technique; under the new one it reads as an application of a stated result.

The sentence would be exact as, for example: "By the proportionality of periods, the proportionality of the periods on the old path is first reduced to that of integrals over the group of `Ỹ^{j+1}_j = Y^{j+1}_j`, …", and likewise "applied again, passes from those integrals to the periods on the new path". No statement of 5.9 is affected.

## Verified sound

| Statement | Instances tried | Roadmap side | Source or supplier side | Result |
|---|---|---|---|---|
| 5.9 method (changed): steps one and three of a diagonal turn | turn at `(j, j)`, `j < m` | both steps cite §7.4 (c), "the proportionality of periods" | `isProportional_of_columnPeriod` (l.349) and `IsProportional.exists_rowPeriod_eq_mul` (l.382) each apply `seesaw_periods` (l.364, l.387) | agrees; wording of step one: C01 |
| 5.9 (a), diagonal turn | `m = 1`, `i = j = 0`; `𝔪 = O_E` | factor `#(O_E/𝔪)^{2n_1}`; at `𝔪 = O_E` factor `1` | `vectorCountBound = (Nm 𝔪)^(2·n_m)` (l.629–633); `1^(2n) = 1` | agrees |
| 5.9 (a), off-diagonal turn | `i < j`, `i > j` | factor `#^{2n_m}` though 5.8 (b) gives factor `1` | 5.8's transfer raised by `mono` with `1 ≤ vectorCountBound` (l.634, 639, 647) | agrees |
| 5.9 (b) | `m = 0`; `m = 2` | `m = 0`: exponent `0`, factor `1`, empty product `1`; `m = 2`: `#^{8n_2}`, four ratios | `vectorCountBound ^ m ^ 2` over `range m ×ˢ range m` (l.654–657); base case `TransfersPeriods.refl` (l.669); `2n_2·4 = 8n_2` | agrees |
| §7.4 (c) as restated in the *Needs:* of 5.9 | `J = ∅`; `W_o = ∅`, `c_o ≠ 0` | `J = ∅`: conclusion vacuous; empty `W_o`: (i) forces `β_r = 0`, conclusion holds with `β = 0` | supplier README §7.4 (c), lines 2024–2033: same data `S, T, S′, T′`, same conditions (i), (ii), same conclusion `β·c_o` | agrees |
| Flip for lines (§6.8) in the *Needs:* of 5.9 | `𝔪 = O_E`; rank `n = 1` | `\|c\|²·#(O_E/𝔪)^n = 1`; at `𝔪 = O_E`, `\|c\| = 1` | `exists_columnLineKernel_eq` (l.414–419): `‖c‖²·card(index → residue ring) = 1`, i.e. `#R^{rk S}` | agrees |
| Theorem C (6.3), headline (untouched, cited by the Lean docstring) | Lean docstring against README 6.3 | `d·(h_main − 3·f·a·(log b)⁴) ≤ c + 2δ`, `n ≥ (1 − 4/b²)·d` | same hypotheses in the module docstring; no carrier at the pins, nothing stated | agrees |

- Source locators checked against the text: the pointer line of 5.9, three declarations in [ShortProof] `New/Determinant/AuxiliaryForms/DiagonalTurns.lean` at commit 72fead1 (source lines 414, 631, 654), and the two seesaw steps (lines 349, 382). The other 14 targets of the seeded sample lie in sections the change neither touches nor affects.
- Supplier sections resolved at this head: WeilRepresentationsOnBanachSpacesOfData §6.8 (line 1574) and §7.4 (line 2000, titled "Edge families and the proportionality of periods"); internal 3.12, 5.1, 5.3, 5.8.
- README at the merge base against this head: the heading lists are identical apart from a two-line shift; 6 layers, none removed, added or retitled; 5.9 (a), (b) unchanged.
- Coverage of the renaming: no other use of "seesaw" in this README names §7.4 (c); line 901 and the reference at line 1705 are Kudla's seesaw identity; the remaining hits are the folder name ThetaLiftChainsAndTheSeesawIdentity and the formal proof's own declaration names.
- Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so there is no signature to compare and nothing to probe for padding.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Changes outside the folder: all within the ShortGRH family (the nine sibling folders and the family index), the pull request's own.
- Pull-request text: the table row "the seesaw for periods (7.4 (c)) → the proportionality of periods … DeterminantsOfThetaLiftChains" and "No statement of a section, no hypothesis, formula or section number" agree with the diff; this folder's `Suggested.lean` does not change.

Overlap check: read SeesawForThetaChains, ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, SiegelWeilAndRallisFormulasOnUnitaryGroups, NormsOfThetaLiftsAndExchangeIdentities, WeilRepresentationsOnBanachSpacesOfData, ThetaLiftChainsAndTheSeesawIdentity; the one object the change touches, the proportionality of periods, is owned by WeilRepresentationsOnBanachSpacesOfData §7.4 (c) and cited here; SeesawForThetaChains §6.14 owns the seesaw identity of the literature, a different statement; nothing else shared by the change.

Source independence: changed passages only; 2 passages (the method paragraph of 5.9 and the opening of its *Needs:* line) compared with 1 source, [ShortProof] (module docstring of DiagonalTurns.lean, source lines 8–14); longest shared run 3 words ("a theta kernel"); largest share ShortProof, about 44 of 67 locators; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Theorem C is the lower bound in the route of [ShortProof] (grh-lean, proof credited to Alpöge, 2026) to the Riemann hypothesis for Dirichlet L-functions; Layers 2 and 3 build on the Rallis inner product and Siegel–Weil formulas (Rallis 1984; Gan, Qiu and Takeda 2014) and Kudla's seesaw (1984). Rests on the README's Summary and References.

## Not verifiable

- The declarations of [ShortProof] `Lib/Weil/Seesaw.lean` and `Lib/Weil/DualPair/Flip.lean` named in the *Needs:* line of 5.9 (untouched by the change): those two files were not among the texts available to this review; `seesaw_periods` was checked only through its two applications in DiagonalTurns.lean and the flip through `exists_columnLineKernel_eq`.

Automatic checks set aside as false positives: the scan for TeX-only syntax flagged line 329 twice; that line continues a code span opened on line 328 (the Hecke polynomial `H_w(X)`), so the exponent and subscript are inside code.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof] (README References), an unpublished 2026 formal Lean proof (grh-lean, commit 72fead1), cited at about 44 of 67 locators; the changed section 5.9 is marked "particular to this proof" and cites no refereed source.
