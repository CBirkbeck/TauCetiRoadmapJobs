# Review of AuxiliaryAlgebraAndAnalysisForThetaLifts (pull request #3533 at a8751b2)
Folder: `TauCetiRoadmap/ShortGRH/AuxiliaryAlgebraAndAnalysisForThetaLifts/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `0773b4c` (0 lines), so this round read the pull request's title and description against this head. Accepted with no finding: the table row and the paragraph for this folder say what the head does (1.1 cites IntegralHeckeAndGaloisDeterminants, 1.2 and 4.1 (c) cite ModularInduction, ModularCharactersAndBlocks is no longer cited, 1.1 is retitled under its number). No small correction; the two format notes of the previous review, on untouched text, stand and do not block. For the human reviewers: Serre (1977) and Amitsur (1980) could not be read.

## N01 — The Origin of 1.1 would be clearer as "equation (1.5), p. 14" of Chenevier

"2014, (1.5)" (line 97) is Amitsur's formula, Chenevier's equation (1.5) on p. 14. Chenevier also has a section 1.5, and IntegralHeckeAndGaloisDeterminants §0.5 cites his §1.10 for the same formula, so the bare "(1.5)" can be read as a section. Untouched text.

## N02 — Untouched text: the Origins of 2.2 and 4.2 cite Tamagawa (1963) without a theorem or page

A theorem or page number would let a reader find the commutativity statement that is meant.

## Previous findings

The previous review (of `0773b4c`) had no finding (no R-numbered remark) and no small correction. Its format notes:

- N01 — not repaired: the Origin of 1.1 still reads "2014, (1.5)"; stands as N01.
- N02 — not repaired: the Origins of 2.2 and 4.2 are unchanged; stands as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.1 (c) (cited by the description: derived from ModularInduction §1.3, §4.6): `det C_k ≠ 0`, `det C_k = det C_z·det C_1` | `S₃` over `𝔽₃`; `ℤ/6` over `𝔽₃`, `z` of order 2 | `S₃`: `P_1 = 2[1]+[sgn]`, `P_sgn = [1]+2[sgn]`, `C = (2 1; 1 2)`, `det = 3`; `6·ℤ²` inside the image of index 3. `ℤ/6`: `C = diag(3,3)`, `C_z = (3)`, `C_1 = (3)`, `9 = 3·3` | true; agrees with §4.6 of the supplier (multiplier `|G|`, its Check on `S₃`) |
| 1.1 (b) (cited by the description: IntegralHeckeAndGaloisDeterminants) | `n = 1`; `n = 2`, `x = diag(1,0)`, `y = diag(0,1)` | `n = 1`: `c_1` linear, a `B`-combination of elements of the image of `B` stays there. `n = 2`: `det(x+y) = 1 = 0 + 0 + 1·1 − tr(xy) = 1 − 0`; `tr(s_i s_j) ∈ B` by linearity as `S` spans | true; the word terms of length ≥ 2 use lower coefficients only |
| Description, table row and paragraph for this folder | *Needs:* lines at the merge base and at this head | base: 1.1, 1.2 Mathlib only, 4.1 ModularCharactersAndBlocks §1.1, §2.3; head: 1.1 IntegralHeckeAndGaloisDeterminants §0.2, §0.5; 1.2 ModularInduction §0.4, §1.3, §4.7; 4.1 ModularInduction §1.3, §4.6; ModularCharactersAndBlocks on 0 lines; 1 heading retitled (1.1); 0 Lean declarations removed, added or restated | description agrees with the head |

The rows for the untouched statements (1.2, 1.3, 2.1, 2.2, 3.1, 3.2, 4.2) stand as in the previous review, of `0773b4c`.

- The change since `0773b4c`: none in the folder (README and `Suggested.lean` identical), so the 12 signatures, the one-tactic probe and the seeded sample stand as reviewed.
- Pull request text: the title, the opening paragraphs ("the 25 roadmaps of the family": this folder and the 24 others the pull request changes), the table row and the paragraph for this folder were read against the head and against the folder's change from the merge base (406 lines, 4 layers kept, none retitled or added). No sentence is contradicted; no removed section, removed declaration, added or dropped supplier is left unstated. The quoted description is cut before its end; what follows the cut was not read.
- Cross-roadmap citations resolved on main (6): ModularInduction §0.4 (The universal property), §1.3 (Induction), §4.6 (The modular Artin theorem, multiplier `|G|`), §4.7 (unspecified multiplier, torsion-free form); IntegralHeckeAndGaloisDeterminants §0.2, §0.5 (Amitsur's formula for determinants).
- Source locators checked against the text: none this round (no passage changed). Library declarations opened at the pins: none new.
- Dependency check: `depcheck: 46 roadmaps, 201 edges, 0 problem(s)`; no UPWARD or CYCLE line. Elaboration of `Suggested.lean`: 12 `sorry` warnings, no error, no other warning. Every automatic check of the worker passed. Outside the 25 folders of the family and the family index the pull request changes nothing; the family index's entry for this roadmap is unchanged since `0773b4c`.
- Overlap check: read ShortGRH (the family index), CongruencesOfTwistedThetaLifts and GaloisRepresentationsOfUnitaryEigenforms; nothing shared. No open pull request changes this roadmap or drops an id it cites.
- Record against the merge base: 4 layers at the base and at the head, none removed, retitled or added.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder did not change), none shared; largest share [ShortProof], 7 of 13 locators, as in the previous review; the arrangement was not compared, no layer being added, removed or reordered. Serre (1977) and Amitsur (1980) could not be read.

Research link: the roadmap collects auxiliary inputs of [ShortProof], the formal proof of a zero-free half-plane for Dirichlet L-functions: 1.1 rests on Amitsur's formula (Amitsur 1980; Chenevier 2014), 1.2 and 4.1 on the modular Artin theorem and the Cartan map (Serre 1977), 2.2 on Gelfand's trick (Tits 1979). Rests on the README and on Chenevier.

## Not verifiable

- Amitsur, *On the characteristic polynomial of a sum of matrices* (1980), in the Origin of 1.1: paywalled and not in the sources cache (untouched text).
- Serre, *Linear Representations of Finite Groups* (1977), Theorem 35, in the Origins of 1.2 and 4.1: a paywalled book, not in the sources cache (untouched text).
- Tits (1979, 3.3.3) and Tamagawa (1963), in the untouched Origins of 2.2 and 4.2: not in the sources cache, not read.
- The part of the pull request's description after the cut of the quoted text.

Automatic checks set aside as false positives: a rerun of the checks for this folder alone reports the other 24 folders of the family as changes outside the folder; they are the pull request's own.

## Source issues

- none

## For the human reviewers

- **Not tested:** Serre (1977, Theorem 35), cited in the Origins of 1.2 and 4.1, and Amitsur (1980), cited in the Origin of 1.1, could not be read legally; their wording was compared only through Chenevier (2014) and the supplier roadmaps.
- The recorded decisions of the human reviewers for this pull request name other roadmaps of the family; the folder did not change this round, and no remark here depends on them.
