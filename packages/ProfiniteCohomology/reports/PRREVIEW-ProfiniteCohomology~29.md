# Review of ProfiniteCohomology (pull request #1813 at ec5c0ab)
**Verdict:** accepted

**Summary.** An incremental re-review of the 53 lines changed since `4936ba9`: accepted. The previous report had no finding; its three small corrections and its question on the Serre locator are all taken up at this head (the `*Needs:*` line and route of 11.9, the statement of 11.9 in `Suggested.lean`, the wording of the Serre entry, the citation narrowed to Proposition 3), and the repairs introduce no new problem. No finding, no small correction, no format note; nothing is left for a human beyond the final approval and the one unread source.

## Previous findings

The previous report (of `4936ba9`) had no finding (no R-numbered remark). Its other remarks, for the record:

- C01 — repaired: the `*Needs:*` line of 11.9 now lists §9.4, `IsGalois.normalBasis` and `TauCeti.absoluteGaloisGroupEquivFixingSubgroup`, and says that §11.6 serves the first Check only; steps 1 and 3 name the three inputs where they are used.
- C02 — repaired: `Suggested.lean` states `cohomologicalDimensionAt_absoluteGaloisGroup_le_one_of_charP` under Layer 11; the module docstring and the README overview say "two families" and name 11.9; 11.9 names the declaration.
- C03 — repaired: the Serre entry of the References reads "a compact exposition of the same material".
- Question (Serre, II §2.2) — answered: 11.9, the References and the Lean docstring cite Proposition 3 alone.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `cohomologicalDimensionAt_absoluteGaloisGroup_le_one_of_charP` (Lean, new) against 11.9 | `K = 𝔽_p`; `K` separably closed; `K = 𝔽_p((t))`; `ℚ_p` (excluded by `CharP K p`) | `cd_p Ẑ = 1 ≤ 1`; `cd_p 1 = 0`; `H²(G_K, ℤ/p) = coker ℘ on H¹(Kˢ) = 0`; `cd_p G_{ℚ_p} = 2`, hypothesis needed | true; README generality = elaborated type (`p`, `Fact p.Prime`, `K : Type u`, `Field K`, `CharP K p`; `cd_p` unfolds to `TauCeti.cohomologicalDimensionAt.{u}`) | none |
| the same, one-tactic probe | `simp`, `rfl`, `infer_instance`, `exact?` on a scratch copy | each fails (`simp` no progress; `rfl` not defeq; `exact?` finds nothing) | not padding, not proved at the pin | none |
| 11.9 step 1 as reworded (stages are `Hⁱ(Gal(L/K), L)`) | `L = K`; `L/K` quadratic | 9.4: `(Kˢ)^{U_L} = L`, `G_K ⧸ U_L ≃ₜ* Gal(L/K)`, every open normal subgroup a level; `Hⁱ(1, K) = 0`; `L ≅ K[C₂]`, `Hⁱ(C₂, L) ≅ Hⁱ(1, K) = 0` | true; 9.4 states what step 1 uses | none |
| 11.9 step 3 as reworded (`G_{K'} ≃ₜ* P`) | `K = 𝔽_p`, `P = ℤ_p ≤ Ẑ` | `K' = ⋃ 𝔽_{p^m}`, `p ∤ m`; `fixingSubgroup(K') = P`; declaration gives `AbsoluteGaloisGroup L ≃ₜ* σ.fieldRange.fixingSubgroup` for any `L/K` embedded in `Kˢ` | true; the declaration states what step 3 uses | none |

The rows for the statements this change does not touch stand as in the previous review, of `4936ba9`.

- Library declarations opened at the pins: 3. `TauCeti.absoluteGaloisGroupEquivFixingSubgroup` (`TauCeti/FieldTheory/Galois/AbsoluteGaloisGroup/Extension.lean`), Mathlib `IsGalois.normalBasis` (`Mathlib/FieldTheory/Galois/NormalBasis.lean`, a `Module.Basis Gal(L/K) K L`), `TauCeti.cohomologicalDimensionAt` through the file's `cd_p`.
- Duplication: no declaration of the pinned Tau Ceti bounds `cohomologicalDimensionAt p (absoluteGaloisGroup K)` under `CharP K p` (the four files that mention both are the algebraic-extension and local-field statements); the new Lean name is declared nowhere else.
- Source locators checked against the text: 0 of 1 (Serre, II §2.2, Proposition 3; below). Seeded sample: none of its targets lies in the changed passages.
- Cross-roadmap citations in the changed text: none (11.9 cites this roadmap's own §§9.1, 9.4, 10.1, 10.3, 10.4, 11.6 and library declarations), so the table of supplier citations has no row. Citations of §11.9 from HigherLocalClassFieldTheoryFoundations and LocalFieldsRamificationPartII at this head still resolve.
- Record: no layer or item removed, retitled or renumbered; `metadata.toml` has `core = true` (as on main; algebra, `math.GR`).
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 76eb366d317c (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean`: `sorry` the only warning (three declarations).
- Pull request text: its paragraph on `ProfiniteCohomology` §11.9 agrees with this head (one new section, Proposition 3, no supplier added or dropped, nothing removed).
- Overlap check: read ProfiniteProPGroups, LocalGaloisGroups, QuadraticFormInvariants, ArithmeticGaloisDuality, ClassFieldTheory; nothing shared. The other open pull request that changes this roadmap (StableSetsOfPrimes) merges cleanly with this head.

Source independence: changed passages only; 2 passages (the reworded steps 1 and 3 of 11.9, the Lean docstring) and 1 source (Serre, *Galois Cohomology*), whose text could not be read, so the wording was not compared with it; the text is in the README's own vocabulary and declaration names; no layer added, removed or reordered, so the arrangement was not compared.
Research link: Layers 9 to 12 are the Galois cohomology used by local class field theory and duality (Serre 1997; Neukirch–Schmidt–Wingberg 2008), per the README's summary; 11.9 is the input of Serre's section theorem in LocalFieldsRamificationPartII §3.5 and of Bloch–Kato's computation in HigherLocalClassFieldTheoryFoundations §2.2.
Scope: mainstream mathematics — the added statement is Serre, *Galois Cohomology* (Springer, 1997), II §2.2, a refereed monograph; publisher and year as the README's References and the sources manifest record them, the text itself not read; no notion of the contributor's own; one step above pinned Tau Ceti declarations.

## Not verifiable

- Serre, *Galois Cohomology*, II §2.2, Proposition 3 (11.9, the References, the Lean docstring): the manifest records the book as uncertified and no legal copy was read; the statement was checked by computation and against the pinned libraries instead.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folders flagged the record file under `goals/fingerprint-changes/`; the repository's own rules require that file whenever an existing section's text changes, and its entry for this roadmap (`editorial`) is right: against main the existing sections change only in the overview and the References, and 11.9 is new.

## Source issues

- none

## For the human reviewers

- **Not tested.** The one source of the changed passage, Serre's *Galois Cohomology* (source id `SerreGC`), could not be read: the wording of 11.9 and its locator (II §2.2, Proposition 3) were not compared with it.
