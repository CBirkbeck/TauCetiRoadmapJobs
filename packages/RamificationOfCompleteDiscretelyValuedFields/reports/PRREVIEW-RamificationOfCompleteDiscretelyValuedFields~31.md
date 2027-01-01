# Review of RamificationOfCompleteDiscretelyValuedFields (pull request #10853 at baaf981)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 36 changed lines since `3dfba67`. The change rewrites only the Lean pin of the §4a.2 open-subgroup identity and its docstring. I checked in Lean that the old tower binder over `L` was automatic and the new one is a real condition, that the pin's hypotheses are exactly those of the two Tau Ceti theorems the docstring now names, and by hand that the identity holds on degenerate and worked cases. The previous review's one small correction is repaired. There is no finding, no small correction and no format note: accepted. Nothing is left for a human beyond the note that *Local Fields* could not be read.

## Verified sound

**Earlier remarks.** The previous review had no finding. Its small correction C01 asked the docstring to name the library's injectivity and image theorems; the docstring (lines 279–281) now reads "(Tau Ceti's `TauCeti.injective_absoluteGaloisGroup_mapOfAlgebra` and `TauCeti.range_absoluteGaloisGroup_mapOfAlgebra_eq_fixingSubgroup`)". Repaired: both names exist under that namespace in `TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Map.lean`, and rows 3 and 4 below check that the pin's binders give their hypotheses.

**Adversarial table.** `G = Gal(M/K)`, `H = Gal(M/L)`; `ι` is the embedding of `AlgebraicClosure K` in `AlgebraicClosure L`, `j` the embedding of `L` in `AlgebraicClosure K`.

| # | Statement | Instances | Values on each side | Result | Change |
|---|---|---|---|---|---|
| 1 | Old binders, `L` a term of `IntermediateField` | `#synth Algebra L (AlgebraicClosure L)`; `inferInstance` for the tower | Prints `L.instAlgebraSubtypeMem`; the tower over `L` is proved by `inferInstance` | Old binder was no condition | repaired by the change |
| 2 | New binders, `L` a field with `j` | same `#synth`; `fail_if_success infer_instance` | Prints `AlgebraicClosure.instAlgebra L`; tower not inferable | Binder says `ι` is over `L` | none |
| 3 | Docstring: image fixes `j(L)` | hypothesis `hj` of the Tau Ceti range theorem with `j = IsScalarTower.toAlgHom K L K̄` | `ι (j x) = algebraMap L L̄ x` proved from the pin's tower by `IsScalarTower.algebraMap_apply … .symm`; conclusion `j.fieldRange.fixingSubgroup`, the field of `hLM` | true | none |
| 4 | Docstring: injective | `[Algebra.IsAlgebraic K L]` of the Tau Ceti theorem | Proved from `j` injective by `Algebra.IsAlgebraic.of_injective` | true | none |
| 5 | `L = K`, `ι = τ ∈ G_K` | any `u` | LHS `τ G_K^u τ⁻¹ = G_K^u` (`O' = τ(O) = O`, `A` henselian); RHS `φ_G(ψ_G(u)) = u`, `G_K^u` | agree | none |
| 6 | `u = −1` | any `L` | LHS preimage of `G_K`, all of `G_L`; RHS `ψ(−1) = −1`, `G_L^(−1) = G_L` | agree | none |
| 7 | Non-Galois `L` | `ℚ_3(∛3) ⊂ ℚ_3(ζ_3, ∛3)`, `G = S_3`, `G_1 = G_3 = C_3`, `G_4 = 1`; `u = 1/4, 1, 2` | `ψ_G = 1/2, 2, 6`: `G^u ∩ H = 1, 1, 1`; `φ_H = 1/4, 1, 3`: `H^v = H_(1/2), H_2, H_6 = 1, 1, 1`; `u = 0`: `H` both sides | agree | none |
| 8 | Shift `ψ_(L/K)` needed | `ℚ_3(ζ_3) ⊂ ℚ_3(ζ_9)`, `u = 3/2` | `ψ_G(3/2) = 5`, `G_5 ∩ H = 1`; `φ_H(5) = 3`, `H^3 = H_5 = 1`; unshifted `H^(3/2) = H_2 = C_3` | agree; unshifted form fails | none |
| 9 | `hO'` needed | `K = Frac W(F̄_p)`, `O' = AlgebraicClosure L`, `u = 0` | LHS preimage of `G_K^0 = G_K` is `G_L`; RHS trivial valuation gives `G_L^0 = 1` | hypothesis used, as the docstring says | none |
| 10 | `ι` not over `L` | `L = ℚ_3(∛3)`, `ι⁻¹(L) = ℚ_3(ζ_3∛3)` | Image of `G_L` fixes `ℚ_3(ζ_3∛3) ≠ j(L)`; new tower binder fails for this `ι` | excluded | none |
| 11 | Sample: graded norms, norm-kernel components (3a.3, untouched) | Serre 1961 n° 3.4 Prop. 6, 7; n° 3.5 Prop. 8(i)–(iii); n° 2.3 Prop. 3 | Found at printed pp. 132, 134, 135, 120 (serre1961 lines 1092, 1152, 1187, 630); exact sequences and `V⁰ = I·U_L` as stated | hold | none |
| 12 | Sample: residue closure of the completed `K^ur` (4a.3, untouched) | Brinon–Conrad Exercise 1.4.4(2), (3) | Printed p. 10 (brinon-conrad lines 375–386): unique valuation, completion with algebraically closed residue field | holds | none |

**Supplier citations of the changed section.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4a.2 | no other roadmap's section | — | — | its needs line (unchanged) lists 4a.1, 3a.1, 3a.2 and Mathlib and Tau Ceti declarations |

- Downstream use: the open-subgroup identity (README 4a.2, third bullet), 8 clauses: `K`, `O` → Mathlib `ValuationSubring`, `AlgebraicClosure`; `O ∩ K` complete DVR, perfect residue field → `IsDiscreteValuationRing`, `IsAdicComplete`, `PerfectField`; `L` with `j`, image in `M` → `Algebra`, `IsScalarTower`, `AlgHom.fieldRange`, `FiniteGaloisIntermediateField`; `ι` over `L` → the algebra and two tower binders; `ι⁻¹(O') = O` → `ValuationSubring.comap`; `G_L → G_K` → `Field.absoluteGaloisGroup.mapOfAlgebra`; `G_K^u`, `G_L^v` → §4a.1 `absoluteUpperRamificationGroup`; `ψ_(L/K)` at `M` → §3a.2 `herbrandFun`, `inverseHerbrandFun`.
- Lean: `lake env lean` on `Suggested.lean` gives nine `declaration uses sorry` warnings and nothing else; `#check @comap_mapOfAlgebra_absoluteUpperRamificationGroup` shows every binder in the signature, matching the README; one probe file (rows 1–4); `rfl` and `simp` do not close the pin's conclusion.
- Library declarations opened at the pins, 5: Tau Ceti `TauCeti.injective_absoluteGaloisGroup_mapOfAlgebra`, `TauCeti.range_absoluteGaloisGroup_mapOfAlgebra_eq_fixingSubgroup`, `TauCeti.absoluteGaloisGroup_mapOfAlgebra_commutes`, `TauCeti.algebraMap_algebraicClosure_bijective` (`FieldTheory/Galois/AbsoluteGaloisGroup/Map.lean`, read; its object file is not built at the pin, so rows 3–4 prove their hypotheses rather than apply them); Mathlib `Field.absoluteGaloisGroup.mapOfAlgebra`.
- Source locators checked against the text, 10: Serre 1961 n° 3.1 Prop. 4 and Remarque (p. 128, lines 942–950), n° 3.4 Prop. 6, 7, n° 3.5 Prop. 8, n° 2.3 Prop. 3; Serre 1960 n° 1.2 Def. 2 (p. 8), n° 1.4 Prop. 10 (p. 11), n° 2.5 Prop. 10 (p. 19), n° 5.1 (p. 35); Brinon–Conrad Ex. 1.4.4 (p. 10).
- Automatic checks: all passed in the worker's run; my runs give `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)` and `sections: 0 finding(s) against 3dfba67dd750`; nothing outside the folder changes but the pull request's own fingerprint record; `metadata.toml` has `core = true`.
- Fingerprints: §4a.2 is recorded `strengthened` and read so; right, since the signature to prove has other types and hypotheses. README unchanged; no layer or item removed.
- Overlap check: read LocalFieldsRamification, FieldOfNorms, PadicExtensionFamilies, FilteredLocalGaloisGroups, LocalFieldsRamificationPartII; nothing shared beyond what the README's scope already assigns (§4a.2 owns the identity for non-Galois `L/K`, LocalFieldsRamification the Galois local-field case). The pin's name occurs in no other roadmap on main or at an open head; the two other open pull requests that change this folder merge cleanly with this head.
- Filed text: none found.

**Pull request text.** Title and description read against the head: it says it corrects a roadmap on main, changes one pin and its docstring, leaves the README alone; the quoted binders, "nine `sorry` warnings", the `#synth` outputs and the `strengthened` record all agree with what I ran.

Source independence: changed passages only; 3 passages (the docstring's new sentences on the embedding, the image, and instance resolution) compared with 1 source, Serre 1961 n° 3.1, p. 128: none shared; largest share Serre, *Local Fields* (uncertified, unread); arrangement not compared, no layer added, removed or reordered.

Research link: §4a.2's identity `G_K^u ∩ G_L = G_L^(ψ_(L/K)(u))` is the absolute form of Herbrand's theory (Serre, Bull. SMF 89, 1961, n° 3.1, Proposition 4 and the Remarque; Serre, *Local Fields* IV). FieldOfNorms, FilteredLocalGaloisGroups and PadicExtensionFamilies use it (README Downstream consumers; serre1961).

Scope: mainstream mathematics — headlines rest on Serre, *Local Fields* (Springer GTM 67, 1979, DOI 10.1007/978-1-4757-5673-9; text unread) and Serre, Bull. SMF 89 (1961) 105–154 (venue read on its Numdam copy); number theory; no cited source is the author's; the change adds no section, target or source.

## Not verifiable

- Serre, *Local Fields*, IV §1, Proposition 2, cited in an unchanged line of the changed docstring: uncertified, not read. The finite-level identity was checked on the instances of rows 7 and 8 instead.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- **Not tested.** Serre, *Local Fields*, the source with the largest share of the README's citations, is uncertified and unread, so wording and arrangement were not compared with it. The change adds no passage citing it.
