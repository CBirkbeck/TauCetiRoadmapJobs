# Review of CrystallineRepresentationsAndKisinModules (pull request #3298 at 9b3fcb6)
Folder: `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 7 lines changed since `11d52a8` (the first bullet of "Owned here"), and a check of the pull request's title and description against this head. The rewritten bullet now agrees with 1.1, 1.3 and 7.1: Layer 1 owns the constructions and their properties, and the rings are Mathlib's and those of PadicHodgeTheory §0.5; every name and section it cites resolves. Accepted, with one small correction and one format note carried over from the previous review (untouched text), neither blocking. One point is left for the human reviewers: Fontaine's three papers were not opened.

## C01 — The paragraph "In standard terms" of 4.1 cites PadicHodgeRegulators §1.1 for stability under corestriction, which that section does not state

In 4.1 the paragraph still ends (lines 917–918) "(d) describes the image of `H¹_f(K, T)` modulo `p^m` and its stability under corestriction (PadicHodgeRegulators §1.1)". On main, §1.1 of that roadmap defines the three conditions, the conditions on `T` and `V/T`, and functoriality in `V`; corestriction and Shapiro's isomorphism for `H¹_f` are its §1.7 (b), (d). Citing "§§1.1, 1.7" there makes the pointer resolve.

## N01 — The row of the notation table for `ι` (line 96) gives the inclusion of `B_cris` in `B_max`, while `ι` is also a finite index set (3.3 (a), 3.5 (a), 4.1 (b)) and the isomorphism `ℂ ≃ ℚ̄_ℓ` of 6.4; "(Layer 7 only)" in that row would remove the clash.

## Previous findings

The previous review had no finding (R); its small corrections and format note are accounted for here.

- C01 (r8) — not repaired: lines 917–918 still cite PadicHodgeRegulators §1.1 for corestriction. C01 above.
- C02 (r8) — repaired: the bullet now reads "the construction over `ℂ_p` of `A_max`, `B⁺`, `B_max`, `B_dR⁺` and `B_dR` from `A_inf` … the rings themselves are … Mathlib's `BDeRhamPlus` and `BDeRham` of `O_C`, and the rings … of PadicHodgeTheory §0.5 (7.1)". No new problem.
- N01 (r8) — not repaired: line 96 unchanged. N01 above.

## Verified sound

| Statement | Instances tried | Roadmap side (computed) | Library or supplier side (computed) | Result |
|---|---|---|---|---|
| "Owned here", first bullet: `A_inf` is `W(O♭)` of Mathlib's `PreTilt` (1.1) | the bullet against 1.1 and the pin | 1.1 (line 121) defines the tilt as Mathlib's `PreTilt`, `A_inf` its Witt vectors | `PreTilt` at `Mathlib/RingTheory/Perfection.lean:623` | agrees |
| Same bullet: `B_dR⁺`, `B_dR` are Mathlib's `BDeRhamPlus`, `BDeRham` of `O_C` | the bullet against 7.1 (c) and the pin | 7.1 (lines 1616–1617): `ker θ`-adic completion of `A_inf[1/p]` is `BDeRhamPlus`, `B_dR` is `BDeRham`, identity on `A_inf[1/p]` | `Mathlib/RingTheory/Perfectoid/BDeRham.lean:75`, `:88` | agrees |
| Same bullet: `A_max`, `B⁺`, `B_max` are `A_max`, `B_max⁺`, `B_max` of PadicHodgeTheory §0.5 | the bullet against 7.1 (a), (d) and §0.5 on main | 7.1 (lines 1611, 1626): `B⁺ = A_max[1/p]`, `B_max = B_max⁺[1/log[ε]]` | §0.5 (line 178): `A_max` the `p`-completion of `A_inf[ξ/p]`, `B_max⁺ = A_max[1/p]`, `B_max = B_max⁺[1/t]` | agrees; `t = log[ε]` |
| Same bullet against the last bullet of "Owned here" and "Exact supplier contracts" | two owners for one ring? | Layer 1: constructions and properties; Layer 7: the comparison; contracts (lines 1912, 1936, 1942) take the rings from Mathlib and PadicHodgeTheory | — | one owner for each ring |

The rows for the untouched statements stand as in the previous review, of `11d52a8`.

- Source locators: none in the changed passage; the seeded sample does not fall in it.
- Library declarations opened at the pin: 3 (`PreTilt`, `BDeRhamPlus`, `BDeRham`, files and lines in the table).
- Cross-roadmap citations resolved: 1 (PadicHodgeTheory §0.5, "Maximal periods, logarithms and semistable periods", on main).
- Automatic checks: all passed on this head. Direction check output: `depcheck: 42 roadmaps, 352 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the pins: exit 0, no message; the file has no declaration, so there is no signature to compare with `#check @` and nothing for the one-tactic probe.
- Record: the diff adds, removes and reorders no layer or item (0 headings removed against the merge base, Layer 7 added).
- Outside the folder: the pull request changes 26 files, the READMEs of the 22 roadmap folders it names and four `Suggested.lean` files among them; no file directly in the family's folder and none elsewhere.
- Title and description: "22 roadmaps" agrees with the 22 folders changed; the bullet on this roadmap (five suppliers named only by Layer 7, the further sections of PadicPeriodRings, the docstring's 7.2 (b), 7.4 (c), 7.5 (a)), the example for Layer 7 and "four `Suggested.lean` files change, in their module docstrings only" (this one: 6 added docstring lines) agree with the head. The change since `11d52a8` rewords an ownership bullet and changes nothing the text describes. The description is cut in the copy read inside "How it was checked"; what follows was not checked.

Overlap check: read WachLatticesOverTheCyclotomicTower, SelmerLengthBoundsAndLocalLifting, PhiGammaModulesAndIwasawaCohomology, CongruenceModulesOfThetaLifts, SelmerBoundsForAnticyclotomicTwists, PadicPeriodRings, PadicHodgeTheory as in the previous review; the change adds no object. Shared objects: Colmez's `A_max`, `B_max` — owner PadicHodgeTheory §0.5, cited by 7.1 and now by the ownership bullet; Fontaine's `A_cris`, `B_cris`, `D_cris`, `B_dR` — owner PadicPeriodRings §§1.5, 3, 4.1–4.3, cited; `Z_f(T)` and its comparison with `H¹_f` — owner this roadmap (3.1, 4.1, 7.5).

Source independence: changed passages only. 1 passage (the first bullet of "Owned here") compared with 1 source (Caruso 2019, arXiv v1): none shared; the bullet is ownership bookkeeping with no source counterpart. Largest share of the README's attributions: Fontaine's three 1994 papers, 13 of 44 Origin lines, not opened. The diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layer 7 identifies the route's objects with Fontaine's crystalline representations and `D_pst` recipe (Astérisque 223, 1994), Colmez's `B_max` (1998; the equivalence is Caruso 2019, Thm 4.3.6), the Bloch–Kato `H¹_f` (1990) and the Breuil–Kisin embedding (Kisin 2006). Rests on the README's References and on Caruso's text.

## Not verifiable

- Colmez (1998), Fontaine (1994, three papers), Berger (2004), Liu (2007): not opened; the changed text attributes no statement to them.
- The part of the pull request's description after the cut in the copy read (inside "How it was checked").

## Source issues

- none

## For the human reviewers

- Not tested: Fontaine's three Astérisque 223 papers carry the largest share of the README's attributions (13 of 44 Origin lines) and were not opened; the changed passage cites no source.
