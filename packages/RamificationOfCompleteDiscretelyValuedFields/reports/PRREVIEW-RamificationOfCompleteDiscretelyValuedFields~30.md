# Review of RamificationOfCompleteDiscretelyValuedFields (pull request #10853 at 0505c8f)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 34 changed lines since `3dfba67`. The change rewrites only the Lean pin of the §4a.2 open-subgroup identity and its docstring; I checked in Lean that the old binder was automatic (for `L` a term of `IntermediateField K (AlgebraicClosure K)`, instance resolution finds `L.instAlgebraSubtypeMem` and `inferInstance` proves the tower over `L`), that the new one is a real condition, that the new hypotheses can all be met and that the README's subfield case is an instance of the new pin, and by hand that the identity holds on the degenerate and worked cases. There is no finding: accepted, with one small correction, not blocking, since the docstring argues the injectivity and the image of `mapOfAlgebra K L` by hand although Tau Ceti proves both in exactly the pin's new encoding. Nothing is left for a human beyond the usual note that *Local Fields* could not be read.

## C01 — The docstring argues the injectivity and the image of `mapOfAlgebra K L` by hand, while Tau Ceti proves both in the encoding the pin now uses

Someone proving the pin could prove again two facts the pinned library already has. The changed docstring (lines 277–279) says that `Field.absoluteGaloisGroup.mapOfAlgebra K L` "is injective with image the open subgroup of `G_K` fixing the image of `L`".

Tau Ceti has both facts in `TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Map.lean`:
- `TauCeti.range_absoluteGaloisGroup_mapOfAlgebra_eq_fixingSubgroup` takes a `K`-embedding `j : L →ₐ[K] AlgebraicClosure K` and the hypothesis that the embedding of the closures restricts to the canonical map on `L` through `j`. It concludes that the range is `j.fieldRange.fixingSubgroup`. With `j = IsScalarTower.toAlgHom K L (AlgebraicClosure K)`, that hypothesis is exactly the pin's new `[IsScalarTower L (AlgebraicClosure K) (AlgebraicClosure L)]`, and `j.fieldRange` is the field in `hLM`.
- `TauCeti.injective_absoluteGaloisGroup_mapOfAlgebra` gives injectivity for algebraic `L/K`, which `hLM` implies.

The library's theorem takes an abstract `L` with its embedding, as the pin now does, which supports the choice of encoding. The smallest repair is to end that sentence with "(Tau Ceti's `TauCeti.injective_absoluteGaloisGroup_mapOfAlgebra` and `TauCeti.range_absoluteGaloisGroup_mapOfAlgebra_eq_fixingSubgroup`)". The README's proof of 4a.2 does the same two steps by hand. It is untouched by this change, so naming the two declarations on its needs line belongs to a later revision.

## Verified sound

**Earlier findings.** The previous report on this folder read another pull request's head, which added §4a.4. It had no findings. Its small corrections and its format note all concern §4a.4, which this head does not have, so there is nothing to carry over.

**Adversarial table.** `G = Gal(M/K)` and `H = Gal(M/L)` act on the integer ring of `M`. `ι` is the embedding of `AlgebraicClosure K` in `AlgebraicClosure L`, and `j` is the embedding of `L` in `AlgebraicClosure K`.

| # | Statement | Instances | Values on each side | Result | Change |
|---|---|---|---|---|---|
| 1 | Old binders, `L` a term (the defect repaired) | `#synth`, `inferInstance`, `rfl` with reducible and instance transparency | Finds `L.instAlgebraSubtypeMem`. Tower over `L` by `inferInstance`. Not the canonical `AlgebraicClosure.instAlgebra ↥L` (`rfl` fails) | Defect real: every `K`-embedding `ι` was admitted | repaired |
| 2 | New binders, `L` a field with `j` | `#synth`; `fail_if_success inferInstance` | Finds `AlgebraicClosure.instAlgebra L`. Tower over `L` not inferable | The binder says that `ι` is over `L` | none |
| 3 | Consistency and non-vacuity | the `K`-tower; existence of `ι` | `K`-tower follows from the `L`-tower and `IsScalarTower K L K̄` (proved in Lean by three rewrites). `ι` exists since `K̄` is algebraic over `j(L)` | Hypotheses can all hold | none |
| 4 | README case: subfield `L ⊆ K̄` | `L : IntermediateField`, tower stated against the canonical algebra; `hLM'` from `L ≤ M` | `fieldRange_val` turns `L ≤ M` into `hLM`. The pin applies and elaborates | README case covered | none |
| 5 | `L = K`, `ι = τ ∈ G_K` | `u` arbitrary | LHS `τ G_K^u τ⁻¹ = G_K^u`, normal since `O' = τ(O) = O`. RHS `ψ_(K/K)(u) = φ_G(ψ_G(u)) = u`, so `G_K^u` | agree | none |
| 6 | `u = −1` | any `L` | LHS: preimage of `G_K^(−1) = G_K`, all of `G_L`. RHS: `ψ(−1) = −1`, so `G_L^(−1) = G_L` | agree | none |
| 7 | Unramified `L/K` | the unramified cubic extension of `ℚ_2`, `u = 0` | `ψ = id`. `G_K^0 = I_K ⊆ G_L`. `G_L^0 = I_L = I_K` | agree | none |
| 8 | Non-Galois `L` | `ℚ_3(∛3) ⊂ ℚ_3(ζ_3, ∛3)`, `u = 2` | `ψ_G(2) = 3 + 6·(1/2) = 6`, so `G^2 = G_6 = 1`. `φ_H(6) = 3`, so `H^3 = H_6 = 1` | agree | none |
| 9 | Shifted index | `ℚ_3(ζ_3) ⊂ ℚ_3(ζ_9)`, `u = 3/2` | `ψ_G = 5`, so `G_5 ∩ H = 1`. `φ_H(5) = 3`, so `H^3 = 1`. Unshifted `H^(3/2) = H_2 = H` | shift needed, as stated | none |
| 10 | `hO'` needed | `K = Frac W(F̄_p)`, `O'` the trivial valuation subring `AlgebraicClosure L`, `u = 0` | LHS: `G_K^0 = G_K`, so preimage `G_L`. RHS: each finite level is a field, so `G_0 = 1` and `G_L^0 = 1` | identity fails without `hO'`, as the docstring says | none |
| 11 | `ι` not over `L` (excluded now) | `ℚ_3(∛3)`, `ι⁻¹(L) = ℚ_3(ζ_3∛3)` | The image of `G_L` fixes `ℚ_3(ζ_3∛3) ≠ L`. The new binders refuse this `ι`; `fixingSubgroup` is taken of `j(L)` | consistent | none |
| 12 | Docstring: injective, image fixes `j(L)` | Tau Ceti `range_…_eq_fixingSubgroup`, `injective_…_mapOfAlgebra` | Hypothesis `hj` is the new tower over `L`. Injectivity needs `L/K` algebraic, which `hLM` gives | true (by reading); library not named | C01 |

**Supplier citations of the changed section.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4a.2 | no other roadmap | — | — | its needs are 4a.1, 3a.1, 3a.2, Mathlib and Tau Ceti; the README and the needs line are unchanged |

- Downstream use: the open-subgroup identity (README 4a.2, third bullet), 8 clauses: `K`, `O ⊆ K̄` → Mathlib `ValuationSubring`, `AlgebraicClosure`; `O ∩ K` a complete DVR with perfect residue field → `IsDiscreteValuationRing`, `IsAdicComplete`, `PerfectField`; `L` with `j` into `M` → `Algebra`, `IsScalarTower`, `AlgHom.fieldRange`, `FiniteGaloisIntermediateField`; `ι` over `L` → `[Algebra K̄ L̄]` and the two towers; `ι⁻¹(O') = O` → `ValuationSubring.comap`; `G_L → G_K` → `Field.absoluteGaloisGroup.mapOfAlgebra`; `G_K^u`, `G_L^v` → §4a.1 `absoluteUpperRamificationGroup`; `ψ_(L/K)` at `M` → §3a.2 `herbrandFun`, `inverseHerbrandFun`, with `IntermediateField.fixingSubgroup`, `IntermediateField.restrict`, `ValuationSubring.decompositionSubgroup`.
- Lean: `lake env lean` on `Suggested.lean` gives nine `declaration uses sorry` warnings and nothing else (lines 62, 111, 130, 151, 197, 215, 239, 263, 297); `#check @comap_mapOfAlgebra_absoluteUpperRamificationGroup` shows every binder in its own signature, matching the README statement, none lost; 2 probe files for rows 1–4; row 12 decided by reading the two Tau Ceti declarations at the pin, whose module is not built there; no single tactic or library lemma closes this deep equality of infima over all finite Galois levels.
- Library declarations opened at the pins, 6: Mathlib `Field.absoluteGaloisGroup` and `Field.absoluteGaloisGroup.mapOfAlgebra` (`FieldTheory/AbsoluteGaloisGroup.lean`; the latter needs only `Algebra K L`, `Algebra K̄ L̄` and the `K`-tower); Mathlib's intermediate-field instance `Algebra S E` for `[Algebra L E]` (`FieldTheory/IntermediateField/Basic.lean`); Tau Ceti `TauCeti.absoluteGaloisGroup_mapOfAlgebra_commutes`, `TauCeti.injective_absoluteGaloisGroup_mapOfAlgebra`, `TauCeti.range_absoluteGaloisGroup_mapOfAlgebra_eq_fixingSubgroup` (`FieldTheory/Galois/AbsoluteGaloisGroup/Map.lean`).
- Source locators checked, 4: the docstring's Serre 1961, n° 3.1, Proposition 4 and the Remarque after it (Kawada's extension of the functions to any finite extension), printed p. 128 (serre1961 lines 924–950); seeded sample, all in untouched text, spot-checked: n° 3.4, Propositions 6 (p. 132) and 7 (p. 134), n° 3.5, Proposition 8(i)–(iii) (p. 135) (serre1961 lines 1072–1192); all hold.
- Automatic checks: the worker's run and my run of the gate passed every check; `depcheck: 154 roadmaps, 1083 edges, 0 problem(s)` (no UPWARD, CYCLE or `moved:` line); `sections: 0 finding(s) against 3dfba67dd750`; nothing changed outside the folder but the pull request's own fingerprint record; `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Fingerprints: §4a.2 is recorded `strengthened` and the check reads it so; right, since the Lean statement to prove has other types and hypotheses and a proof of the old pin does not give the new one; README text unchanged, no layer removed or retitled.
- Overlap check: read LocalFieldsRamification (Completed), FieldOfNorms, PadicExtensionFamilies, FilteredLocalGaloisGroups, LocalFieldsRamificationPartII; the first four consume or cite §4a.2 as the README states it (FilteredLocalGaloisGroups §2.0 reads `G_L` through `mapOfAlgebra` along an `L`-embedding, as the corrected pin does, and its `Suggested.lean` does not use the pin); §4a.2 owns the identity for non-Galois `L/K`, LocalFieldsRamification the Galois local-field case (through Tau Ceti); nothing else shared. The two other open pull requests changing this roadmap (the braid-computation suppliers one and LocalDifferentsThroughEmbeddingsPartII) change no line of `Suggested.lean` and merge cleanly with this head.
- Filed text: none found.

**Pull request text.** I checked every sentence of the title and description against the head and my probes, including `#synth` in the old and new settings, the elaborated binders, "nine `sorry` warnings", "No other roadmap uses the pin's name" (true on main) and "the image of `G_L` is then the subgroup fixing a `K`-conjugate of `L`". All of them hold, and the description states that it revises a roadmap on main, changes one pin and nothing else.

**Scope line.** The earlier report's `Scope:` line concerned §4a.4, which is not in this head. The line below is written from this head's own sources.

Source independence: changed passages only. I compared 3 passages (the changed docstring's new sentences on the embedding, on the image and on instance resolution) with 1 source, Serre 1961 at n° 3.1, p. 128: nothing shared, and the new sentences describe the Lean encoding, which no source has. The largest share of the README's source mentions is Serre, *Local Fields* (13 of 38; it is uncertified and unread). Arrangement was not compared, since no layer is added, removed or reordered.

Research link: §4a.2's open-subgroup identity `G_K^u ∩ G_L = G_L^(ψ_(L/K)(u))` is the absolute form of Herbrand's theory (Serre, Bull. SMF 89, 1961, n° 3.1, Proposition 4 and Kawada's Remarque; Serre, *Local Fields* IV). FieldOfNorms uses it for arithmetically profinite extensions, FilteredLocalGaloisGroups for filtered local Galois groups, and ArithmeticGaloisRepresentations for Swan conductors. (README Downstream consumers; serre1961.)

Scope: mainstream mathematics — headlines rest on Serre, *Local Fields* (Springer GTM 67, 1979, DOI 10.1007/978-1-4757-5673-9; text unread) and Serre, Bull. SMF 89 (1961) 105–154 (venue read on its Numdam copy); number theory; no cited source is the author's; the change adds no section, target or source.

## Not verifiable

- Serre, *Local Fields*, IV §1, Proposition 2, cited in an unchanged line of the changed docstring: settled as uncertified, so it was not read. The finite-level identity was checked through the instances in rows 8 and 9 instead.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- **Not tested.** Serre, *Local Fields*, the source with the largest share of the README's citations, is uncertified and unread, so the wording and arrangement checks were not made against it. The change adds no passage citing it.
