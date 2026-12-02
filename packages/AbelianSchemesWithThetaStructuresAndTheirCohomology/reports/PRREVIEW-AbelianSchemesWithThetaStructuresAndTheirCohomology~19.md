# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3429 at d6db00b)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 13 lines changed since `85c96fe`. The folder's change only re-wraps four passages of `README.md` (Conventions, the opening of Layer 10, 10.2, the list of imported results) and alters no word, which settles the previous format note. The suppliers changed in the same interval (PadicPeriodRings §4.3, CrystallineRepresentationsAndKisinModules §§3.1, 3.2, 3.7, 7.2) still state what this roadmap cites them for, under the same section numbers. No finding, no small correction, no format note; for the humans, the scope of [ShortProof] as before.

## Previous findings

- N01 — repaired: the over-long lines are wrapped ("…with `J` a reflection (3.1), / that is,"; "…(Conventions, 9.7, 9.8, / 10.11): PadicPeriodRings §§4.2–4.3."); the remaining short lines do not affect the rendered text.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions, "Crystalline" = comparison-map predicate of PadicPeriodRings §4.3 on `ℚ̄_ℓ`-representations (re-wrapped; supplier text changed) | trivial `V = ℚ̄_ℓ`; `V = 0`; `ℚ̄_ℓ(1)` | `D_cris = K₀ ⊗ ℚ̄_ℓ`, map is tensor associativity, iso; `0 → 0` iso; `t⁻¹ ⊗ e` fixed, `t` a unit of `B_cris`, map onto | predicate holds with infinite `ℚ_ℓ`-dimension, as the sentence says | none |
| Conventions, "finite dimension over `ℚ̄_ℓ` also gives its potential version", against the supplier's narrowed "potentially crystalline" (one common finite extension) | `χ` ramified of finite order on `ℚ̄_ℓ`, `L` the field fixed by `ker χ` | over `K`: `D_cris = 0`, map `0 → B_cris ⊗ V` not onto; over `L`: `D_cris = L₀ ⊗ ℚ̄_ℓ`, iso; near-`1`: `1 ⊗ v` fixed by open `ker χ`, spans | both sides hold, the unrestricted predicate fails: agrees with §7.2 (g) at this head | none |
| 9.7 (c), 9.8 (b) "`P_w` kills its linear Frobenius", against the supplier's definition of "kills", now under `PotentiallyMaxAdmissible` | `r` crystalline; `N = 0` | crystalline ⇒ `MaxAdmissible` (§7.2 (g)) ⇒ fixed by all `g`, so fixed near `1` ⇒ `PotentiallyMaxAdmissible`; `N = 0`: zero module, `β = 0`, every `P` kills | the hypothesis the supplier now names is implied by (b) | none |
| 10.11 route, reflection along `L ⊆ ℚ̄_ℓ` by §7.2 (f) (supplier paragraph extended to potential crystallinity) | `E = L` finite, `E′ = ℚ̄_ℓ`; trivial `ρ_L = L^m` | `D_cris(ρ_L) ⊗_L ℚ̄_ℓ = E_{w,0} ⊗ ℚ̄_ℓ^m = D_cris(ρ)`; `ℚ̄_ℓ` free over `L`, so faithfully flat | (f) still covers the case used | none |
| `Suggested.lean`, Frobenius' dimension formula (untouched) | elaborated at this head | file identical to `85c96fe`; one warning, `sorry` at 46:8 | as before | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `85c96fe`.

- Change read: four hunks of `README.md` (lines 134–135, 2229–2230, 2283–2284, 2768–2769); each compared word by word with `85c96fe`: line breaks only.
- Seeded sample: none of its targets lies in a changed passage; the diff adds or changes no source locator: 0 locators to check.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §4.2 (line 494), §4.3 (523–560); CrystallineRepresentationsAndKisinModules §3.1 (575–630), §7.2 (f) (1768–1778), §7.2 (g) (1780–1794), §7.3, §7.4 headings: 7. All section numbers and subjects unchanged by the supplier edits.
- Record: no layer, section or item removed, renumbered or retitled; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 42 roadmaps, 354 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: one warning, `declaration uses 'sorry'` at 46:8. No statement changed, so no one-tactic probe was rerun.
- Automatic checks: all passed in the worker's run.
- Pull request text: title and description read against this head; no sentence is contradicted, and the sentence on unqualified "potentially crystalline" covers the supplier change since `85c96fe`. No change outside the folders the pull request owns.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, CohomologyOfFunctorsOnTestRings, ShortGRH (family index), and PadicPeriodRings and CrystallineRepresentationsAndKisinModules for the cited passages; nothing shared: the crystalline predicate is owned by PadicPeriodRings §4.3, the `B_max` criterion and its equivalences by CrystallineRepresentationsAndKisinModules §§3.1, 7.2, and this roadmap only cites them.

Source independence: changed passages only: 4 passages compared with 0 sources (the diff changes line breaks only and adds no source locator), none shared; largest share [ShortProof], one closing line per route section; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 8–10 state, for a moduli-free construction, the Eichler–Shimura congruence relation and Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties, as in Harris–Taylor (2001) and Wedhorn (2000), and Layer 10 compares them with PEL moduli, étale cohomology and Fontaine's crystalline representations. Rests on the README's Origins of 8.3, 9.8, 10.11.

## Not verifiable

- Mumford (1966) and Shimura (1971): not read; no changed or affected passage cites them.
- The sampled targets lie in untouched text the change does not affect and were not read again.
- The supplier statements cited (PadicPeriodRings §4.3, CrystallineRepresentationsAndKisinModules §7.2 (f), (g)) were checked on the instances of the table; their full proofs belong to those folders' own reviews.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1–9 follow [ShortProof] (References), a Lean repository presenting a formal proof of GRH for Dirichlet L-functions, not a refereed publication. Layer 10 rests on published theory through the general roadmaps.
- Licence: the copy of [ShortProof] read in an earlier round carries an Apache 2.0 licence file at its root; whether that covers the declaration names and file paths closing every route section is for a human to read.
- Not tested: [ShortProof], the source with the largest share of locators, was not read this round; its contents were not compared again.
