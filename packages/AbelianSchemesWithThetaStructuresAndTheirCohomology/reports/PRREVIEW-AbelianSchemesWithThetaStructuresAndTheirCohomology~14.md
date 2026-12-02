# Review of AbelianSchemesWithThetaStructuresAndTheirCohomology (pull request #3429 at e5bfa10)
Folder: `TauCetiRoadmap/ShortGRH/AbelianSchemesWithThetaStructuresAndTheirCohomology/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 6 changed lines since `059d4e2`. The one changed passage, the sentence of the Conventions that says what "crystalline" means, was read against 9.7, 9.8, 10.11, the list of results taken from other roadmaps, and the suppliers it names at this head. It now gives "crystalline" a meaning that 9.7 (b) and 9.8 (b) cannot have, since their representations are on `ℚ̄_ℓ^m` and the route proves the `B_max` condition for them: one finding (P2), repaired by rewriting that sentence. Two small corrections (the description, and the list of results taken from other roadmaps) and one format note on untouched text do not block; for the humans, the scope of [ShortProof] as before.

## R01 (P2) — The Conventions now define "crystalline" by a predicate that does not apply to the representations of 9.7 (b) and 9.8 (b), where the word must still mean the `B_max` condition

The changed sentence (Conventions, lines 133–136) reads: "'Crystalline' is in the sense of the imported PadicPeriodRings §4.3 predicate." A reader of 9.7 (b) ("each `V_i` is crystalline, `r` is crystalline", line 2111) and of 9.8 (b) ("the restriction of `ρ` to the decomposition group of `A` is crystalline", line 2153) is sent by it to a predicate whose domain does not contain these objects, and 10.11 loses its content.

How I know. PadicPeriodRings §4.3 defines its predicate "by dimension equality with `dim_{ℚ_p}V`" for a finite-dimensional continuous `ℚ_p`-representation `V` of `G_K` (§4.2, §4.3 of its README). In 9.7 the group `Γ` is a topological group with a map to `Gal(ℚ̄_ℓ/ℚ_ℓ)` of open image and `r` acts on `ℚ̄_ℓ^N`; in 9.8 `ρ` acts on `ℚ̄_ℓ^m`. For `N = 1` and the trivial action, `ℚ̄_ℓ` has infinite dimension over `ℚ_ℓ`, so the predicate is not defined, while the `B_max` condition holds (the fixed vectors contain `1 ⊗ ℚ̄_ℓ`, which spans). The suppliers at this head say the same: CrystallineRepresentationsAndKisinModules §3.1 states that crystalline hypotheses "on general coefficient modules … refer to `MaxAdmissible`", PadicComparisonForFunctorCohomology §7.6 (a), which 9.8 feeds into 9.7 (b), now concludes that condition, and the source of 9.7 (b) does too ([ShortProof], `Lib/Shimura/Eigenspace.lean` line 219, with `Lib/PadicHodge/Crystalline/Basic.lean` lines 102–106). Inside the roadmap, the *Needs:* line of 9.7 (line 2119), the Origin of 10.11 ("between the notions of its §3.1 and Fontaine's", lines 2600–2602), its proof route (vectors of `B_max ⊗ ρ` fixed by `D_A`, line 2607) and "Conversely, (a)–(c) give (b) and (c) of 9.8" (line 2644) all take the word in 9.7 and 9.8 in the `B_max` sense; with the new sentence 10.11 would translate Fontaine's notion into itself, on an object (`ρ` on `ℚ̄_ℓ^m`) to which it does not apply before the descent that 10.11 itself performs.

The smallest change is to that sentence alone, for instance: "In 9.7 and 9.8 'crystalline' is the auxiliary admissibility condition for `B_max` of CrystallineRepresentationsAndKisinModules §3.1 (the fixed vectors of `B_max ⊗ T` span it), which is defined for the groups over `Gal(ℚ̄_ℓ/ℚ_ℓ)` and the coefficients `ℚ̄_ℓ` that occur there. For a continuous representation of the Galois group of a finite extension of `ℚ_ℓ`, after descent of the coefficients to a finite extension, its §7.2 (b), (d), (f) prove the condition equivalent to the crystalline predicate of PadicPeriodRings §4.3; 10.11 states 9.8 (b), (c) with that predicate."

## C01 — The description says the pull request moves `A_max`, `B_max⁺`, `B_max` into PadicPeriodRings §4.1 and updates PadicHodgeTheory §0.5; this head changes neither roadmap

The description's second bullet reads "Put A_max, B_max⁺ and B_max, their structure maps and basic comparison embeddings in PadicPeriodRings §4.1. Update PadicHodgeTheory §0.5 to consume those carriers", and its opening says the change "gives the period rings a single owner roadmap in PadicPeriodRings". At this head the pull request changes seven files, all under `TauCetiRoadmap/ShortGRH/`; the README of PadicPeriodRings contains neither `A_max` nor `B_max`, and CrystallineRepresentationsAndKisinModules 1.3 still identifies its rings with "the rings `A_max`, `B⁺_max` and `B_max` of PadicHodgeTheory §0.5" (its line 216). A reader of this roadmap who follows the description to PadicPeriodRings §4.1 for `B_max` finds nothing.

The text that would be right drops that bullet and the clause on a single owner (and "and period rings" from the title), or says that they belong to a separate change; for this folder it would say: "AbelianSchemesWithThetaStructuresAndTheirCohomology: one sentence of the Conventions on the meaning of 'crystalline' is reworded; no section, statement or `Suggested.lean` declaration changes."

## C02 — The list "Results taken from other roadmaps" does not name PadicPeriodRings §4.3, which the Conventions now cite

The changed sentence cites PadicPeriodRings §4.3, a roadmap this README did not name before; the list at the end (lines 2728–2760), which gives each supplier with the places that use it, has entries for CrystallineRepresentationsAndKisinModules §3.1 and §§7.2–7.4 but none for PadicPeriodRings. If the repaired sentence keeps the citation, add to the entry on the comparison with Fontaine's theory (lines 2753–2756): "the crystalline predicate of that comparison (Conventions, 10.11): PadicPeriodRings §4.3 (Fixed fields, regularity and the fundamental period identity)".

## N01 — Untouched text: ragged line breaks in `README.md` at line 531 ("integral lattice whose dual" alone), lines 697–698, line 2225 ("is," alone) and line 2278; carried over, for a separate pull request

## Previous findings

The previous review read another pull request's head (the folder as it was before it merged to `main`) and had no finding.

- C01 of that review concerned the description of that earlier pull request; it does not apply to this one.
- N01 — not repaired, in untouched text the change does not affect: N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions, "crystalline" (changed) against 9.7 (b) | `N = 1`, trivial action of `Γ = G_{ℚ_ℓ}` on `ℚ̄_ℓ` | `B_max` condition: fixed vectors ⊇ `1 ⊗ ℚ̄_ℓ`, span all: holds. §4.3 predicate: `dim_{ℚ_ℓ} ℚ̄_ℓ = ∞`, outside its domain | convention does not apply | R01 |
| Same, after descent (CrystallineRepresentationsAndKisinModules §7.2 (f)) | trivial `E`-line `V`, `[E : ℚ_ℓ] = d`, `K = ℚ_ℓ` | `D_cris(V) = E`, `dim_{K_0} = d = dim_{ℚ_ℓ} V`: crystalline; `W = V ⊗_E ℚ̄_ℓ`: fixed vectors span | equivalence holds on that domain, as "proved equivalent in its §7.2" says | none |
| 9.7 (b), `N = 0` (eigenquotient may be zero) | `r` on `ℚ̄_ℓ^0` | `B_max ⊗ 0 = 0`, spanned by the empty set: holds; `dim D_cris = 0 = dim V` | both notions hold | none |
| 9.8 (b) against its inputs | PadicComparisonForFunctorCohomology §7.6 (a) at this head; [ShortProof] `Lib/Shimura/Eigenspace.lean` 219 | §7.6 (a) concludes the `B_max` condition for `Vⁿ(Y)`; source lemma concludes the same for `ℚ̄_ℓ^N` (admissible along the trivial filter, `Basic.lean` 102–106) | 9.8 (b) is the `B_max` condition | R01 |
| 10.11 (a), which the changed text cites ("10.11 states 9.8 using the imported predicate") | `ρ_L` on `L^m`, `D_A = G_{E_w}` | 10.11 (a): `dim_{E_{w,0}} D_cris = dim_{ℚ_ℓ} ρ_L`; §4.3: `dim_{K_0} D_cris(V) = dim_{ℚ_p} V`, `K_0 = E_{w,0}` | same predicate | none |
| Frobenius' dimension formula (`Suggested.lean`, headline 1.2 (a), (c); unchanged) | `V = ℂ`, `L = ℤ + iℤ`, `B(u, v) = π ū v`, `E_B(1, i) = 1` | `L^⊥ = L`, index `1`; `Θ` is spanned by one theta function, `1² = 1` | agrees | none |

- Change read: the 3 changed lines of the Conventions; affected untouched text read: Summary (4), 9.7, 9.8, 10.11, 10.12 (a), the list of results taken from other roadmaps, the docstring of `Suggested.lean`.
- Seeded sample: of its targets only 9.8 lies in affected text; its source pointer was opened ([ShortProof] `Lib/Shimura/Eigenspace.lean` lines 73, 108–112, 219; `Lib/PadicHodge/Crystalline/Basic.lean` lines 102–106, 166). Source locators checked: 2.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §§4.1–4.3 (on `main`, unchanged by this pull request), CrystallineRepresentationsAndKisinModules §3.1 and §7.2 (a)–(f), PadicComparisonForFunctorCohomology §7.6, the family index: 6.
- Record: no layer, section or item removed, renumbered or retitled (0 headings changed); `Suggested.lean` unchanged, its one elaborated type compared with README 1.2 (no binder lost).
- Dependency check: `depcheck: 42 roadmaps, 353 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings is on `main` and earlier in the merge order.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses 'sorry'` at line 46.
- Automatic checks: all passed in the worker's run.
- Other changes of the pull request: six files, all in sibling folders of the family or its index, the pull request's own; nothing outside `TauCetiRoadmap/ShortGRH/`.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, CohomologyOfFunctorsOnTestRings, ShortGRH (family index), and CrystallineRepresentationsAndKisinModules and PadicPeriodRings for the changed sentence; nothing shared: the crystalline predicate is owned by PadicPeriodRings §4.3, the `B_max` condition and its comparison by CrystallineRepresentationsAndKisinModules §3.1, §7.2, and this roadmap only cites them.

Source independence: changed passages only: 1 passage compared with 1 source ([ShortProof], the two files above), none shared; largest share [ShortProof], one closing line per route section; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 8–10 state, for a moduli-free construction, the Eichler–Shimura congruence relation and Galois representations in the cohomology of Kuga–Sato varieties over unitary Shimura varieties, as in Harris–Taylor (2001) and Wedhorn (2000), and Layer 10 compares them with PEL moduli, étale cohomology and Fontaine's crystalline representations. Rests on the README's Origins of 8.3, 9.8, 10.11.

## Not verifiable

- Mumford (1966) and Shimura (1971): not read; no changed or affected passage cites them.
- The sampled targets other than 9.8 lie in untouched text the change does not affect and were not read again.
- The description's statements about the sibling folders were read only where this roadmap depends on them.

## Source issues

- none

## For the human reviewers

- Scope: Layers 1–9 follow [ShortProof] (References), a Lean repository presenting a formal proof of GRH for Dirichlet L-functions, not a refereed publication. Layer 10 rests on published theory through the general roadmaps.
- Licence: the copy of [ShortProof] read carries an Apache 2.0 licence file at its root; whether that covers the declaration names and file paths closing every route section is for a human to read.
- Not tested: [ShortProof], the source with the largest share of locators, was read this round only at the pointers of 9.7 and 3.1 of the supplier; its contents were not compared again.
