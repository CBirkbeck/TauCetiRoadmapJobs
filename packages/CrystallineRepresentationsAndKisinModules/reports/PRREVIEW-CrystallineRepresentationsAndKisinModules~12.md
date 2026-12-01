# Review of CrystallineRepresentationsAndKisinModules (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `1baa1ad`, and this round read the pull request's title and description against the head. Every sentence of the description about this roadmap (the six comparisons of Layer 7, the five suppliers gained with their sections, the further sections of PadicPeriodRings, the docstring of `Suggested.lean`, the counts of 22 roadmaps, 122 sections and 243 paragraphs) agrees with the head. Accepted, with one small correction and one format note carried over from the previous review (untouched text), neither blocking. One point is left for the human reviewers: Fontaine's three papers were not opened.

## C01 — The paragraph "In standard terms" of 4.1 cites PadicHodgeRegulators §1.1 for stability under corestriction, which that section does not state

In 4.1 the paragraph still ends (lines 917–918) "(d) describes the image of `H¹_f(K, T)` modulo `p^m` and its stability under corestriction (PadicHodgeRegulators §1.1)". On main, §1.1 of that roadmap is "The Bloch–Kato local conditions H¹_e, H¹_f, H¹_g"; corestriction is its §1.7, "Twists, restriction and corestriction for the Bloch–Kato maps". Citing "§§1.1, 1.7" there makes the pointer resolve.

## N01 — The row of the notation table for `ι` (line 96) gives the inclusion of `B_cris` in `B_max`, while `ι` is also a finite index set (3.3 (a), 3.5 (a), 4.1 (b)) and the isomorphism `ℂ ≃ ℚ̄_ℓ` of 6.4; "(Layer 7 only)" in that row would remove the clash.

## Previous findings

The previous review had no finding (R); its small correction and format note are accounted for here.

- C01 (r11) — not repaired: lines 917–918 still cite PadicHodgeRegulators §1.1 for corestriction. C01 above.
- N01 (r11) — not repaired: line 96 unchanged. N01 above.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Other side (computed) | Result |
|---|---|---|---|---|
| 7.1: `φ(B_max) ⊆ B_cris ⊆ B_max` (cited by the description's line on 7.1 and 7.2) | `n = p`; `p = 2, n = 2`; `φ(ξ/p)` | `ξ^n/n! = (p^n/n!)(ξ/p)^n`, `v_p(p^n/n!) = n − (n − s_p(n))/(p − 1)`: `p − 1` for `n = p`; `1` for `p = n = 2` | `φ(ξ) = ξ^p + pa`, so `φ(ξ/p) = (p − 1)!·ξ^p/p! + a ∈ A_cris` | holds |
| Description, 7.3: "jumps are the multiplicities of the Hodge–Tate weights" | `V = ℚ_p(1)` | 7.3 (b): `jump(T, u)` = multiplicity of weight `−u`; `ℚ_p(1)` has jump `−1` | weight `+1` for the cyclotomic character (PadicHodgeTheory convention, as 3.4 says) | agrees, sign carried by 7.3 (b) |
| Description, 7.5: cocycle in `Z_f(T)` iff class in `H¹_f` | `T = ℤ_p(1)`, `K/ℚ_p` finite | 7.5 (b): `rk Z_f(T) = 1 − 0 + [K : ℚ_p]` | 4.2 (a): `1 + [K : ℚ_p]·1` | agrees |
| Description: suppliers on the *Needs:* lines of Layer 7 | the six *Needs:* lines of 7.1–7.6 at the head; the *Needs:* lines at the merge base | PadicHodgeTheory §§0.1, 0.3, 0.5, 3.3, 3.5, 5.3; FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.P7.1, R07.P7.2; SelmerIwasawaCohomology §4.9; PadicHodgeRegulators §§1.1, 1.5; ArithmeticGaloisRepresentations §1.5; PadicPeriodRings §§1.5, 3, 4.1–4.3 new | the description's list: the same sections; base *Needs:* lines name only PadicPeriodRings §§1.1, 1.2 and one roadmap of the family | agrees |
| Description: 22 roadmaps, 122 sections, 243 paragraphs "In standard terms" | counted at the head over the family's folders | 22 folders with a last layer of that title; 122 `###` sections in them (6 here); 243 paragraphs opening "In standard terms" (18 here) | 22, 122, 243 | agrees |

The rows for the untouched statements stand as in the previous review, of `1baa1ad`.

- Source locators: none checked this round (no passage of the folder changed; the seeded sample falls in no changed passage).
- Library declarations opened at the pin: none (no Lean statement touched; `Suggested.lean` unchanged, no declaration).
- Cross-roadmap citations resolved: PadicHodgeRegulators §§1.1, 1.7 on main (for C01); the citations of this roadmap's §§7.1–7.4 in AbelianSchemesWithThetaStructuresAndTheirCohomology, CongruencesOfTwistedThetaLifts and PadicComparisonForFunctorCohomology at this head, which the description lists, all resolve to Layer 7 as it stands.
- Automatic checks: all passed on this head. Direction check output: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message; the file has no declaration, so there is no signature to compare with `#check @` and nothing for the one-tactic probe. Its docstring names 7.2 (b), 7.4 (c) and 7.5 (a) as not statable, as the description says.
- Record: against the merge base, 0 headings removed, 7 added (Layer 7 and 7.1–7.6); Layers 1–6 keep their ids and titles.
- Outside the folder: every file the pull request changes lies in the family's folders or is the family's index, each named as the pull request's own; nothing elsewhere. The changes since `1baa1ad` in the other folders touch no citation of this roadmap.
- Title and description: read in full up to the cut; "Kisin module" is among the names whose definition says what it means here and in the literature, which 5.6 does (lines 1246–1250); no sentence is contradicted by the head, and no change to this folder is left unstated.

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts, SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory as in the previous review; the folder is unchanged and adds no object. Shared objects: Colmez's `A_max`, `B_max` — owner PadicHodgeTheory §0.5, cited by 7.1; Fontaine's `A_cris`, `B_cris`, `D_cris`, `B_dR` — owner PadicPeriodRings §§1.5, 3, 4.1–4.3, cited; `H¹_f` — owner SelmerIwasawaCohomology §4.9 and PadicHodgeRegulators §1.1, cited by 7.5; `Z_f(T)` and its comparison with `H¹_f` — owner this roadmap (3.1, 4.1, 7.5).

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources this round. Largest share of the README's attributions: Fontaine's three 1994 papers, 13 of 44 Origin lines, not opened. No layer added, removed or reordered since `1baa1ad`, so the arrangement was not compared again.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations and `D_pst` recipe (Astérisque 223, 1994), Colmez's `B_max` (1998; the equivalence is Caruso 2019, Thm 4.3.6), the Bloch–Kato `H¹_f` (1990) and the Breuil–Kisin embedding (Kisin 2006). Rests on the README's References and on Caruso's text.

## Not verifiable

- Colmez (1998), Fontaine (1994, three papers), Berger (2004), Liu (2007): not opened; no changed passage cites them.
- The part of the pull request's description after the cut in the copy read (it breaks off inside the paragraph on the suppliers of CohomologyOfFunctorsOnTestRings).

Automatic checks set aside as false positives: a run of the checks on this folder alone reports the family's other folders and its index as changes outside the folder; they are the pull request's own.

## Source issues

- none

## For the human reviewers

- Not tested: Fontaine's three Astérisque 223 papers carry the largest share of the README's attributions (13 of 44 Origin lines) and were not opened.
