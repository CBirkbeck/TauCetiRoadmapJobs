# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3429 at 62d7d92)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `d6db00b`, with the pull request's title and description read against this head. The folder is unchanged, and the supplier passages edited since (the Frobenius-injectivity route of PadicPeriodRings §4.1, the route of CrystallineRepresentationsAndKisinModules §7.2 (e)) leave every statement this roadmap cites as it was. No finding; one small correction, on the description, which does not say that this roadmap gains PadicPeriodRings as a direct supplier; no format note. For the humans, the scope of [ShortProof] as before.

## C01 — The description does not say that this roadmap now takes "crystalline" from PadicPeriodRings §§4.2–4.3 directly

A reader of the description learns that CrystallineRepresentationsAndKisinModules §3.1 imports the predicate and that "affected consumers" were updated, but not which consumers gained a supplier. In this folder the merge base's README does not mention PadicPeriodRings at all; the head cites PadicPeriodRings §§4.2–4.3 in four places (Conventions, line 134; the *Needs* of 9.7, line 2123, and of 10.11, line 2659; the list of imported results, line 2769), and the Conventions paragraph changes the meaning of "Crystalline" in 9.7, 9.8 and 10.11 from the `B_max` definition of CrystallineRepresentationsAndKisinModules §3.1 to the comparison-map predicate.

A sentence in the bullet on ShortGRH's consumers would settle it, for example: "AbelianSchemesWithThetaStructuresAndTheirCohomology now reads 'crystalline' (Conventions, 9.7, 9.8, 10.11) as the predicate of PadicPeriodRings §4.3 and cites PadicPeriodRings §§4.2–4.3 as a new direct supplier; no section, statement or `Suggested.lean` declaration of it is added or removed."

## Previous findings

- None: the previous report (of `d6db00b`) had no finding, small correction or format note; its N01 of the round before stays repaired, the folder being byte-identical to `d6db00b`.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions, "Crystalline" = predicate of PadicPeriodRings §4.3 on `ℚ̄_ℓ`-representations (cited text unchanged; supplier §4.1 route changed) | trivial `V = ℚ̄_ℓ`; `V = 0` | `D_cris = K₀ ⊗ ℚ̄_ℓ`, `α_cris` is tensor associativity, iso; `0 → 0` iso | holds with infinite `ℚ_ℓ`-dimension, as the supplier's §4.3 (lines 541–560) says | none |
| 9.7 *Needs*, CrystallineRepresentationsAndKisinModules §7.2 (g): comparison map iso ⇔ `MaxAdmissible` | `V = ℚ_ℓ(1)`, basis `e` | fixed period `t⁻¹ ⊗ e`; `1 ⊗ e = t·(t⁻¹ ⊗ e)`; after `φ ⊗ 1`: `1 ⊗ e = (ℓt)·(ℓ⁻¹t⁻¹ ⊗ e)`, coefficients in `B_cris` | both sides hold; the converse uses only `φ(B_max) ⊆ B_cris` | none |
| Conventions, "finite dimension over `ℚ̄_ℓ` also gives its potential version", against §7.2 (g) and the edited route of §7.2 (e) | `χ` ramified of finite order, `L` fixed by `ker χ` | over `K`: `D_cris = 0`, map not onto; over `L`: `D_cris = L₀ ⊗ ℚ̄_ℓ`, iso; one period `1 ⊗ v` fixed by `G_L` spans | potential predicate and near-`1` criterion agree; plain predicate fails | none |
| `Suggested.lean`, Frobenius' dimension formula (untouched) | elaborated at this head | one warning, `sorry` at 46:8; file identical to `d6db00b` | as before | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `d6db00b`.

- Change read: the folder's diff since `d6db00b` is empty; outside it, three README hunks (PadicPeriodRings §4.1 route and References; CrystallineRepresentationsAndKisinModules §7.2 route of (e); IdelicReciprocityCountsAndCyclotomicClassGroups, a class of lattices), none in a passage this roadmap cites.
- Seeded sample: no target lies in a changed passage; 0 source locators to check.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §4.2 (line 500), §4.3 (529–566); CrystallineRepresentationsAndKisinModules §3.1 (575), §7.2 (1700; (f) 1769, (g) 1781), §7.3 (1805), §7.4 (1852): 7, numbers and subjects unchanged.
- Record: against the merge base, 0 headings and 0 Lean declarations removed or added; 10 layers kept with their titles.
- Dependency check: `depcheck: 42 roadmaps, 354 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: one warning, `declaration uses 'sorry'` at 46:8. No statement changed, so no one-tactic probe was rerun.
- Automatic checks: all passed in the worker's run.
- Pull request text: title and every sentence of the description read against the folder's 55-line change from the merge base and against this head; none is contradicted (the Brinon route, the removal of the circular dependency and the Colmez citations describe sibling folders as they stand); one omission, C01. No change outside the folders the pull request owns.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, CohomologyOfFunctorsOnTestRings, ShortGRH (family index), and PadicPeriodRings and CrystallineRepresentationsAndKisinModules for the cited passages; nothing shared: the crystalline predicate is owned by PadicPeriodRings §4.3, the `B_max` criterion and its equivalences by CrystallineRepresentationsAndKisinModules §§3.1, 7.2, and this roadmap only cites them.

Source independence: changed passages only: 0 passages compared with 0 sources (the folder did not change), none shared; largest share [ShortProof], one closing line per route section; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 8–10 state, for a moduli-free construction, the Eichler–Shimura congruence relation and Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties, as in Harris–Taylor (2001) and Wedhorn (2000), and Layer 10 compares them with PEL moduli, étale cohomology and Fontaine's crystalline representations. Rests on the README's Origins of 8.3, 9.8, 10.11.

## Not verifiable

- Mumford (1966) and Shimura (1971): not read; no changed or affected passage cites them.
- The sampled targets lie in untouched text and were not read again.
- The supplier statements cited (PadicPeriodRings §4.3, CrystallineRepresentationsAndKisinModules §7.2 (f), (g)) were checked on the instances of the table; their proofs, including the new Frobenius-injectivity route, belong to those folders' own reviews.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1–9 follow [ShortProof] (References), a Lean repository presenting a formal proof of GRH for Dirichlet L-functions, not a refereed publication. Layer 10 rests on published theory through the general roadmaps.
- Licence: the copy of [ShortProof] read in an earlier round carries an Apache 2.0 licence file at its root; whether that covers the declaration names and file paths closing every route section is for a human to read.
- Not tested: [ShortProof], the source with the largest share of locators, was not read this round; its contents were not compared again.
