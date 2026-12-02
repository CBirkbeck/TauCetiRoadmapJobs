# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3429 at e5bfa10)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 5 changed lines since `059d4e2`. The changed sentence of 7.3 (iv) was checked against CrystallineRepresentationsAndKisinModules §3.1 and Layer 7 as this pull request rewrites them, and against PadicHodgeTheory §§3.3–3.5 on main; it is correct. Changes are needed for one finding (P2): the same pull request makes "crystalline" in §3.1 of that roadmap mean the standard predicate, and the definitions of 1.3 here, which still say "crystalline" and cite §3.1, no longer name the predicate the route uses. There are two small corrections and no format note; one point is left for the human reviewers, as before.

## R01 (P2) — The local conditions of 1.3 still say "crystalline" with a citation of CrystallineRepresentationsAndKisinModules §3.1, where this pull request gives that word another meaning

An implementer of 1.3 now finds two predicates behind the citation, and the one the word points to is not defined for the representations of 1.3. The Conventions (line 106) read "crystalline and potentially crystalline representations … are those of CrystallineRepresentationsAndKisinModules §3.1", and 1.3 defines good and finite type by "`r|_{D_A}` is crystalline along every local datum" and "potentially crystalline along every local datum" (lines 221–224, 227), for a bare homomorphism `r : G_E → GL_n(ℚ̄_ℓ)` with continuity stated separately (line 123). At this head §3.1 of that roadmap (its lines 562–579) reserves "crystalline" for the standard predicate, defined for a finite-dimensional continuous `ℚ_p`-representation of `G_K`, with finite coefficient fields by restriction of scalars, and names the route's spanning conditions over `B_max` `MaxAdmissible` and `PotentiallyMaxAdmissible`; it tells the reader not to define a second crystalline predicate through `B_max`, and its sentence that "crystalline" still means the auxiliary predicate covers only Layers 1–6 of that roadmap. The standard predicate does not apply to a non-continuous `r` or to coefficients in `ℚ̄_ℓ`; the route's condition does, and it is what the formal proof uses ([ShortProof], `Lib/GaloisRep/Main/LocalConditions`, `New.GaloisRep.IsGoodAt` is `IsCrystalline (decompRep r A)`, and `New.Period.IsCrystalline` in `Lib/PadicHodge/Crystalline/Basic` is the spanning condition over `B_max`). The limit theorem of that roadmap's 6.4, which 6.2 and 7.3 here apply to the conditions of 1.3, is stated for the auxiliary predicates.

The same wording makes two sentences of the route of 10.3 (b) empty as written (lines 1770–1774): "`ℚ̄_ℓⁿ` is crystalline, or potentially crystalline, in the sense of CrystallineRepresentationsAndKisinModules §3.1 exactly when `V_C` is", and "by its §7.2 (b), (c) crystalline and potentially crystalline in the sense of its 3.1 are Fontaine's notions". With the word as §3.1 now uses it the second compares a notion with itself, while §7.2 (b), (c) at this head state the equivalence of `MaxAdmissible` and `PotentiallyMaxAdmissible` with the standard predicate. The module docstring of `Suggested.lean` (line 20) also still names "crystalline representations defined through `B_max`" as the notion of §3.1.

The smallest repair keeps every statement and names the predicate. In the Conventions: "*crystalline* and *potentially crystalline*, said in Layers 1–9 of a representation along a local datum, mean `MaxAdmissible` and `PotentiallyMaxAdmissible` of CrystallineRepresentationsAndKisinModules §3.1; 10.3 (b) compares them with the standard predicates"; the two bullets of 1.3 and its *Needs:* line (line 249) then cite the auxiliary predicates. In the route of 10.3 (b): "satisfies `MaxAdmissible`, or `PotentiallyMaxAdmissible`, … exactly when `V_C` does" and "by its §7.2 (b), (c) these hold exactly when `V_{C′}` is crystalline, respectively potentially crystalline". The statement of 10.3 (b) ("good at `A` exactly when `r_A` is crystalline") is then right as it stands, with the standard meaning. In the docstring: "the auxiliary `B_max`-admissibility predicates of CrystallineRepresentationsAndKisinModules §3.1".

## C01 — The description states changes that this head does not contain

The description says "Put A_max, B_max⁺ and B_max, their structure maps and basic comparison embeddings in PadicPeriodRings §4.1. Update PadicHodgeTheory §0.5 to consume those carriers" and "Use Mathlib BDeRhamPlus and BDeRham directly in ShortGRH … Recast the quotient, completion and fraction-field constructions as presentation theorems". At this head the pull request changes seven files, all under `TauCetiRoadmap/ShortGRH/`; `TauCetiRoadmap/PadicPeriodRings/README.md` and `TauCetiRoadmap/PadicHodgeTheory/README.md` are as on main, and Layer 1 of CrystallineRepresentationsAndKisinModules still builds `A_max`, `B_max`, `B_dR⁺` and `B_dR`. The pull request has since moved to a later head (`17964de`) that changes those two roadmaps; this folder is the same there. For this folder the description would also say what a reader of it needs: "GaloisRepresentationsOfUnitaryEigenforms: one sentence of 7.3 (iv) reworded; no statement, section or supplier changes."

## C02 — "the imported crystalline predicate" in 7.3 (iv) has no referent in this README

The changed sentence (lines 1362–1364) speaks of "the imported crystalline predicate", but this README names no roadmap it is imported from: PadicPeriodRings is not mentioned in it. The import is made in CrystallineRepresentationsAndKisinModules §3.1, from PadicPeriodRings §4.3; on main that section ("Fixed fields, regularity and the fundamental period identity") states the fixed fields and the fundamental exact sequence, §4.2 defines `D_cris`, and neither states a crystalline predicate (the condition `dim_{K_0} D_cris(V) = dim_{ℚ_p} V` is written out only in §3.1 of the sibling). Saying it here would do: "with the standard crystalline predicate, `dim_{K_0} D_cris(V) = dim_{ℚ_p} V` (CrystallineRepresentationsAndKisinModules §3.1)".

## Previous findings

The previous report read this folder in another pull request (at `11fa869`), which has merged; it had no finding. Its small correction concerned that pull request's description and its format note the anchor of the heading of 5.3; neither is touched by this change.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 7.3 (iv), changed sentence: the reading in the terms of 1.3 rests on the comparison of the auxiliary `B_max` criteria and jumps of §3.1 with the standard predicate, in Layer 7 | the cited sections at this head and on main | sibling §3.1 at line 555, Layer 7 "Comparison with the standard theory" at line 1577, §7.2 (b) `MaxAdmissible` ⇔ standard predicate, §7.3 jumps; PadicHodgeTheory §§3.3, 3.4, 3.5 at lines 589, 612, 639 on main | the sentence says what the cited sections state |
| 7.3 (iv), next sentence (untouched, affected): cyclotomic character has jump `−1`, weight `+1` in PadicHodgeTheory | `T = ℤ_p(1)`, `y = 1 ⊗ e` | `(j(g) ⊗ ρ(g))(y) = χ(g)y = χ(g)^{−u}y` gives `u = −1`; PadicPeriodRings §4.2 Check: `D_cris(ℚ_p(1))` generated by `t⁻¹`, filtration jump `−1` | agrees; a jump `u` is a weight `−u` |
| 1.3, good at `A` above `ℓ` (R01) | trivial character, `n = 1`; a module killed by `ℓ`; a non-continuous `r` into `GL_n(ℚ̄_ℓ)` | trivial: `1 ⊗ 1` fixed and spans, `D_cris = K_0`, `1 = 1`, both hold. Torsion: `B_max ⊗ T = 0`, auxiliary holds, standard not defined. Non-continuous or `ℚ̄_ℓ`: auxiliary defined, standard not | the two predicates differ in domain; 1.3 must name the auxiliary one |
| 10.3 (b) route, "by its §7.2 (b), (c) crystalline … in the sense of its 3.1 are Fontaine's notions" (R01) | §3.1 and §7.2 (b), (c) at this head | §3.1: "crystalline" = standard predicate; §7.2 (b): standard ⇔ `MaxAdmissible`; (c): `PotentiallyMaxAdmissible` ⇔ crystalline over some finite `L/K` | the sentence as worded compares a notion with itself |
| 1.3 against [ShortProof] | `IsGoodAt`, `IsFiniteTypeAt`, `IsCrystalline`, `IsAdmissible` at commit `72fead1` | `LocalConditions` lines 85–100: `IsCrystalline (decompRep r A)`, `IsPotentiallyCrystalline (decompRep r A)`; `Crystalline/Basic` lines 102–106: span over `Bmax` of fixed periods is `⊤` | the route's condition is the auxiliary one |

- Changed passages: one sentence of 7.3 (iv), 3 lines for 2; `Suggested.lean` unchanged; no heading, layer, statement or *Needs:* line changes; the 10 layers of the merge base keep their ids and titles.
- Source locators checked against the text: 2 files of [ShortProof] at commit `72fead1`, 4 declarations read (for 1.3, which is in the seeded sample and is affected by the change).
- Cross-roadmap citations resolved: CrystallineRepresentationsAndKisinModules §§3.1, 6.4, 7.2, 7.3 and Layer 7 at this head; PadicHodgeTheory §§3.3–3.5, 5.3 and PadicPeriodRings §§4.2, 4.3 on main.
- Untouched passages read as affected by the change to §3.1 of the sibling: Conventions (line 106), 1.3, 1.4, the overview (lines 69, 88), the route and statement of 10.3, the docstring of `Suggested.lean`.
- Files changed outside the folder: 6, all in the family (the index and five files of four sibling roadmaps); nothing outside `TauCetiRoadmap/ShortGRH/`.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 356 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (exit 0). The file declares nothing (one `import Mathlib`, a docstring, a namespace), so there is no `#check @name` comparison and no one-tactic probe; the headlines (7.3; 8.2 and 8.4; 5.9; 9.1) are named in the docstring as not statable, unchanged from main.

Overlap check: read CongruencesOfTwistedThetaLifts, BaseChangeAndGaloisRepresentationsForUnitaryGroups and IdelicReciprocityCountsAndCyclotomicClassGroups as in the previous reviews; the change shares nothing new. The crystalline predicate and the auxiliary `B_max` predicates are owned by CrystallineRepresentationsAndKisinModules §3.1 (with PadicPeriodRings for `D_cris`) and cited here; the local conditions of 1.3 are owned here. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 1 passage compared with 1 source (the changed sentence of 7.3 (iv) has no source locator; it was compared with the docstrings of [ShortProof] `Lib/GaloisRep/Main/LocalConditions`), nothing shared. Largest share of locators: [ShortProof], some 45 section references. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layer 10 identifies the route's representations, local conditions and Selmer modules with the standard objects of Harris–Taylor (2001), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014), from which 5.9, 7.3, 8.2 and 8.4 are adapted. This rests on the README's *Origin* lines and its supplier sections.

## Not verifiable

- The seeded sample other than 1.3 and the changed passage of 7.3 (1.1, 1.2, 3.1, 4.3, 5.2, 5.8, 6.2, 6.3, 7.1, 7.2, 8.3, 9.3, 10.5) lies in untouched text the change does not affect and was not checked again.
- [ShortProof] was read only at the four declarations named above; its proofs were not read.
- The description's statements about the sibling roadmaps were not checked beyond the sections cited here; each sibling has its own review.

## Source issues

- none

## For the human reviewers

- Scope: the route's main source, [ShortProof], is a GitHub repository at a fixed commit (README, References), not a refereed text; the opening presents it as a proof of the Riemann hypothesis for Dirichlet `L`-functions. Layer 10 rests on published theory.
- Not tested: [ShortProof], the source with the largest share of locators (some 45), was read only at four declarations; wording elsewhere and the arrangement were not compared with it.
