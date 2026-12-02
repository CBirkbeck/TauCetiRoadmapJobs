# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `3bbfe1e`. Every changed line was checked against the merge base and this head: the renaming of "odd classes" to "odd cocycles", the rewritten sentence of 10.1 (1) and the docstring of `Suggested.lean`. The citations the change touches, the record of layers, the direction of supply and the description were checked too, and no finding remains. Accepted, with one small correction and one format note on untouched text, neither blocking. The small correction is that the new name is not accurate at `e = 0`, where the module has no parity condition. The scope of the family's main source, and the folder names that the description leaves open, are for the human reviewers.

## C01 — The new name "odd cocycles" calls `Sha_0(O, ν)` odd, but at `e = 0` the module has no parity condition and can contain nonzero even homomorphisms

A reader who goes by the name will take `Sha_0(O, ν)` to be `Hom(Cl(E)^−, O/ℓ^ν)`, and 11.3 (a), which identifies it with all of `Hom(Cl(E), O/ℓ^ν)`, then looks wrong. In 10.1 (1), line 1677, the parity condition applies only "if `e > 0`". [ShortProof]'s `New.Selmer.shaOdd`, which the new sentence names, guards its oddness conjunct by `e ≠ 0`. So at `e = 0` every everywhere unramified homomorphism is in the module, and some of these are even. Take `E = ℚ(√−3, √229) ⊂ ℚ(μ_687)` and `ℓ = 3`. Then `ℚ(√229)` has class number 3, and its 3-class group injects into `Cl(E)`, because the kernel of extension of ideals is killed by 2. Complex conjugation fixes that image. So `Sha_0(ℤ_3, 1)` contains a nonzero `χ` with `χ(g^c) = χ(g) ≠ −χ(g)`. The module docstring of `Suggested.lean` (line 45, words unchanged by this pull request) also says without restriction that these cocycles are "odd under complex conjugation".

One clause in 10.1 (1) would settle it, for instance: "the word *odd* refers to the condition for `e > 0`; `Sha_0(O, ν)` contains the even homomorphisms as well". In the docstring, "for `e > 0`" would go after "odd under complex conjugation".

## N01 — Untouched text: README, 11.1 (line 1991) and the table of symbols (line 138) use the letter `A` for unrelated objects

`A_v` is both a place of `Ω` and the group `L_v ∩ Z¹(D_{A_v}, M)` in one sentence, and `A`, `A′` are the images of `H¹_f` in 11.2. Another letter for the groups (say `𝒜`, `𝒜′`) would remove the clash.

## Previous findings

- The previous review (of the head `11fa869`) had no finding.
- Its N01 (the letter `A`) is not repaired. It lies in untouched text, so it is N01 above.
- Its deferred D01 concerns SelmerBoundsForAnticyclotomicTwists §6.2 (b) and 11.2 (a). That folder's change here is renaming only, and 11.2 is unchanged, so D01 stands as deferred.

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| 10.1 (1), `Sha_0` and the word "odd" (changed name) | `E = ℚ(√−3, √229) ⊂ ℚ(μ_687)`, `ℓ = 3`, `O = ℤ_3`, `ν = 1` | `h(ℚ(√229)) = 3` (three cycles of reduced forms of discriminant 229); `Cl(E⁺)[3] ↪ Cl(E)`, fixed by `c`; nonzero `χ` with `χ^c = χ ≠ −χ` | module contains even cocycles: C01 |
| 11.3 (a) and 10.7 (a) on the same field | same | length of `Sha_0(ℤ_3,1)` is `dim_{𝔽_3} Cl(E)/3 ≥ 1`; `v_3(h_E) ≥ 1` from the injection | consistent; the identification includes even homomorphisms |
| 10.7, headline (5) (renamed) | `E = ℚ(i)`, `N = 4`, `t = 1`, so only `e = 0` | `Cl = 1`: length `0 ≤ v_O(X)`; `0 < X ≤ 2^{4·8^{27}}·1` | holds |
| 10.7 (a) | `E = ℚ(√−23) ⊂ ℚ(μ_23)`; `ℓ = 3`, `ν = 1, 2`; `ℓ = 2` | `Hom(ℤ/3, ℤ/3^ν)` length `1 ≤ v_3(3) = 1`; `Hom(ℤ/3, ℤ/2^ν) = 0 ≤ v_2(3) = 0` | holds |
| 11.3 closing remark (changed line 2199), `Sha_0` larger than `Ш¹_S` | `ℚ(√−23)`, `ℓ = 3`, `ν ≥ 1` | `−23 ≡ 1 mod 3`, so `3 = 𝔭𝔭̄`; `x² + xy + 6y² = 3` has no solution, so `[𝔭]` generates `Cl ≅ ℤ/3`; `Ш¹_S = 0`, `Sha_0 = ℤ/3` | holds |
| 10.1 "In standard terms" and 11.3 (b): sign on the odd part | `e = 1`, `e = 2` | `c·[z] = (−1)^e[z^c] = (−1)^{e+1}[z]`: `+1` for `e = 1` (fixed part), `−1` for `e = 2` | agrees with lines 1696 and 2203 |
| 10.1 (1), new sentence naming the formal module | [ShortProof] at `72fead1`, `Lib/GaloisRep/Main/SelmerModules` | `def shaOdd : Submodule …`; conjunct `e ≠ 0 → z (conjGal g) = -z g`; its docstring: for `e = 0`, all everywhere unramified homomorphisms | name right; supports C01 |
| 11.3, "odd cocycles vanish above `ℓ` only on elements with trivial cyclotomic character" (`e > 0`) | definition 10.1 (1); GaloisRepresentationsOfUnitaryEigenforms §9.2 | both impose vanishing on `D_A ∩ ker χ_ℓ` for `e ≠ 0`, on `I_A` for `e = 0` | agrees |

- **Changed passages.** All 50 changed lines were read against the merge base. Every change is the renaming, except the sentence of 10.1 (1). No statement, hypothesis, formula, *Needs:* line or section number changes, and headlines (1)–(4) are untouched. For this roadmap the former titles survive only in the generated `umbrellas/GRH-targets.md` (lines 3717 and 3723), as the description says.
- **Citations resolved:**
  - GaloisRepresentationsOfUnitaryEigenforms §9.2 at the head (line 1616; the parity condition only for `e ≠ 0`).
  - ClassFieldTheory §13.1 on main (line 1551) and ArithmeticGaloisDuality §R02.4.2 on main (line 2693).
  - This README's citations of CrystallineRepresentationsAndKisinModules (§§3.1–3.7, 4.1–4.5, 7.2, Layer 7) and of WeilRepresentationsOnBanachSpacesOfData (§§3.1, 9.2) name none of the 15 headings this pull request retitles.
  - No roadmap, on main or in an open pull request, links to an anchor of this README, and no open pull request drops an id it cites.
- **Record.** The merge base and the head both have 11 layers, none removed, retitled or added. The three retitled subsections, 10.1, 10.7 and 11.3, keep their ids and subjects.
- **Description against the head.** 15 headings retitled (counted in the diff); five `Suggested.lean` files changed, here the docstring only; the family index changed in three places; `New.Selmer.shaOdd` was already cited by 10.1 (line 1702). No sentence is contradicted.
- **Lean.** `Suggested.lean` declares nothing; its docstring names all five headlines as not statable, which is unchanged. `lake env lean` on it gives no output and exits 0. There is no declaration to probe or to `#check`, and no library declaration needed opening.
- **Automatic checks.** All passed on the worker's run. The dependency check printed `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`, so there is no upward or cyclic line.
- **Changes outside the folder.** 14 files, all in the nine other folders of the family and in the family index, which this pull request owns.

Overlap check: read ArithmeticGaloisDuality, EulerSystemsCyclotomicMainConjecture, BernoulliBoundsForClassGroupEigenspaces, GaloisRepresentationsOfUnitaryEigenforms, CongruencesOfTwistedThetaLifts, SelmerBoundsForAnticyclotomicTwists; nothing newly shared, since the renaming moves no object. The module `Sha_e` is owned by this roadmap (10.1), built on the odd module owned by GaloisRepresentationsOfUnitaryEigenforms (§9.2). The twisted `Ш¹` groups are owned by BernoulliBoundsForClassGroupEigenspaces and ArithmeticGaloisDuality, and this roadmap cites them. Outside the family, no other roadmap uses "odd cocycles".

Source independence: changed passages only. 7 passages were compared (the overview's sentence on (5), the Layer 10 introduction, 10.1 (1), the origin and method of 10.7, the origin and closing remark of 11.3, and the docstring bullet) against 1 source, [ShortProof]'s docstrings of `New.Selmer.shaOdd` and `New.Selmer.shaLocalSet`. They share nothing beyond a three-word phrase that the mathematics forces. The largest share is [ShortProof], named 47 times in the README (46 at the merge base; the added mention names a declaration that 10.1 already cites). No layer is added, removed or reordered, so the arrangement was not compared.

Research link: 10.2–10.7 adapt Kolyvagin's Euler system of Gauss sums (Rubin 1991, 2000) and Voronoi's congruence (Ireland–Rosen 1990) to bound class groups of cyclotomic CM fields. Layer 11 states the route's counts through the Greenberg–Wiles formula, the Bloch–Kato conditions and the Hilbert class field (ClassFieldTheory §13.1). This rests on the README.

## Not verifiable

- The seeded sample (1.1 to 11.1) falls in no changed or affected passage, so none of its locators was opened this round.
- [ShortProof] was read only in `Lib/GaloisRep/Main/SelmerModules` (the declaration and docstrings of `shaOdd` and `shaLocalSet`).

Automatic checks set aside as false positives: the check that a pull request changes no file outside the roadmap folder under review, which keeps a pull request from editing other roadmaps without saying so, reports the family's 14 other changed files (in its nine other folders and its index) when it is rerun on this folder alone. The pull request owns all of them, so the rule is not broken here, and the worker's own run on the whole pull request did not report them.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (References, line 2301), not a refereed text. The README says the route proves the Riemann hypothesis for Dirichlet `L`-functions (Summary, line 3).
- Folder names: the description leaves to the reviewers whether to rename ThetaLiftChainsAndTheSeesawIdentity and CrystallineRepresentationsAndKisinModules. This README cites both by name (lines 53 and 56, and 970–2122), so its citations would follow a rename.
- Not tested: the wording and arrangement were compared with [ShortProof] only for the two docstrings named above.
