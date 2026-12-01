# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `c985849`, with the pull request's title and description read against this head. Accepted, with no findings and no small corrections: the folder is unchanged, the three renamings made elsewhere in the family since `c985849` touch no name or section this roadmap cites, and the description's account of this roadmap agrees with the head. The previous report's small correction is withdrawn, since it was mistaken (see Previous findings). One format note, not blocking; the scope of the family's main source is left to the human reviewers.

## N01 — Layer 11 uses the letter `A` for unrelated objects

Unchanged since the previous two reviews: in 11.1 (line 1990) one sentence writes `A_v` for the place of `Ω` and for the group `L_v ∩ Z¹(D_{A_v}, M)`, as 4.5 does; in 11.2 and in the table of symbols (line 138) the images of `H¹_f` are `A` and `A′`, while `A` elsewhere is a place of `Ω`. Another letter for the images (say `𝒜`, `𝒜′`) would remove the clash.

## Deferred findings

- D01 — stands

## Previous findings

- none: the previous report, of `c985849`, had no finding (no R01). Its small correction and format note at this head:
- C01 (the description's list of sections cited for the first time omits ClassFieldTheory §13.1) — not repaired, and withdrawn: the README at the merge base `30bd232` already cites "ClassFieldTheory §§11.1, 12.1, 13.1" on the *Needs:* line of 2.3 (its line 569, and §13.1 in the proof route at its line 530), so §13.1 is not cited for the first time and the description's sentence is right as it stands. Nothing is asked of the author.
- C02 of the review before (SelmerBoundsForAnticyclotomicTwists §6.2 (b) restates 11.2 (a)) — not repaired: deferred (D01); that roadmap's README is unchanged since `c985849`.
- N01 (the letter `A`) — not repaired: written again as N01.

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| 11.3 (a), cited text of ClassFieldTheory §13.1: `Sha_0(O, ν) ≅ Hom(Cl(E), O/ℓ^ν)`, length `≤ v_O(h_E)` | `E = ℚ(√−23)`, `h = 3`, `ℓ = 3`, `O = ℤ_3`, `ν = 1, 2` | `Hom(ℤ/3, ℤ/3^ν)` has length `min(1, ν) = 1`; `v_3(3) = 1`: `1 ≤ 1` | holds |
| same, ramified `O` | `O = ℤ_3[√−3]`, `v_O(3) = 2`, `ν = 1` | `(O/3)[3] = O/3`, length `2 = min(1,1)·v_O(ℓ)`; `v_O(h_E) = 2`: `2 ≤ 2` | holds |
| same, `ℓ = 2` and trivial class group | `ℚ(√−5)`, `h = 2`, `O = ℤ_2`, `ν = 2`; `ℚ(i)`, `h = 1` | `Hom(ℤ/2, ℤ/4) = ℤ/2`, length `1 ≤ v_2(2) = 1`; `0 ≤ 0` | holds |
| 11.3 (a), sign of `χ(Art_E(a))` | `a` a uniformiser at `𝔭`, units elsewhere | 2.1 (a): `Art(a) = Frob_𝔭⁻¹`, so `χ = −χ(Frob_𝔭)`; `d(a) = 𝔭`: minus the value at `[𝔭]` | holds |

The rows for the untouched statements stand as in the previous review, of `c985849`.

- Changed passages: none in the folder (`git diff c985849..11fa869` on it is empty). Outside it the head changes 8 files, all in roadmap folders of the family or the family's index: three renamings ("even cocycles", "reduced theta function", "`ℤ`-adically profinite").
- Text the change could make wrong: this README names none of the three renamed notions (every "profinite" in it is a profinite group; no "even classes", no "sigma function"). Its citations of GaloisRepresentationsOfUnitaryEigenforms resolve at this head with their subjects: §§1.1–1.3 (lines 144, 177, 208), §5.1 (line 692), §6.4 (line 1164), §9.2 (line 1616), §10.7 (line 2041).
- Description against the head and the merge base: title's count of 22 roadmaps equals the folders the pull request changes; the summary line for Layer 11 matches the headings 11.1–11.3; the supplier sentence checked item by item: PadicHodgeRegulators absent at the base; ArithmeticGaloisDuality §§R02.1.2, R02.1.3, R02.2.3a, R02.3.1, R02.4.2, D7.7.2 and ProfiniteCohomology §§5.4, 8.3, 8.5, 9.5, 9.6 absent at the base and cited at the head; ClassFieldTheory §13.1 already cited at the base. The follow-up sentence that the odd classes are cocycles agrees with 10.1.
- Record: the README at `30bd232` has 10 layers; the head keeps all 10 and adds Layer 11; no heading removed.
- Library: `Suggested.lean` is unchanged and declares nothing (all five headlines are named in its docstring as not statable); `lake env lean` on it: no output, exit 0. No declaration to probe or compare by `#check`.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`.
- Changes outside the folder: none outside the 22 roadmap folders of the family and the family's index.
- Overlap check: read ArithmeticGaloisDuality, EulerSystemsCyclotomicMainConjecture, BernoulliBoundsForClassGroupEigenspaces, GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts, SelmerBoundsForAnticyclotomicTwists (the last three for what changed in them since `c985849`); nothing newly shared; the owners stand as in the previous review (the cup criterion 11.2 (a): this roadmap, D01).

Source independence: changed passages only; the folder has no changed passage, so there is none to compare with a source (0 passages, 0 sources); largest share [ShortProof], 42 of about 145 locators, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 11 states the route's counts in the standard theory: the Greenberg–Wiles formula (via ArithmeticGaloisDuality §R02.5.1), the Bloch–Kato local conditions (Bloch–Kato 1990, via PadicHodgeRegulators §§1.5–1.6), local Tate duality (Milne 2006) and Hilbert class fields; the roadmap serves the family's route to the Riemann hypothesis for Dirichlet `L`-functions. Rests on the README and the cited roadmaps.

## Not verifiable

- Serre, *Galois Cohomology* (1997), II §5.2 Thm 2 and §5.7, cited for the origin of 11.2: no legal open copy; not read (untouched text; as in the previous review).
- The seeded sample of sources falls in no changed passage, so no source locator was opened in this round.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the README says the route proves the Riemann hypothesis for Dirichlet `L`-functions. Layer 11 itself rests on published theory.
- Not tested: the wording and arrangement of the roadmap were not compared with [ShortProof] in this round or the previous two; the added layer has no counterpart in it.
