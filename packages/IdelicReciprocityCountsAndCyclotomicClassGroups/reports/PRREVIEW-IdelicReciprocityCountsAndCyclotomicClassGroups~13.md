# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `3bbfe1e`. Every changed line was read against the merge base and this head (the renaming of "odd classes" to "odd cocycles" in 10.1, 10.7, 11.3 and the overview, the rewritten sentence of 10.1 (1), the docstring of `Suggested.lean`), and 10.1 and 10.7 were compared with the declarations of [ShortProof] they cite; no finding remains. Accepted, with two small corrections and one format note, none blocking: the new name calls `Sha_0(O, ν)` odd although it has no parity condition, and the description announces a new title for CrystallineRepresentationsAndKisinModules that this head does not have. The scope of the family's main source and the folder names are left to the human reviewers.

## C01 — The name "odd cocycles" calls `Sha_0(O, ν)` odd, but at `e = 0` the module has no parity condition and contains even homomorphisms

A reader who goes by the name takes `Sha_0(O, ν)` to be `Hom(Cl(E)^−, O/ℓ^ν)`, and 11.3 (a), which identifies it with all of `Hom(Cl(E), O/ℓ^ν)`, then looks wrong. In 10.1 (1), line 1679, the parity condition is imposed only "if `e > 0`", and [ShortProof]'s `New.Selmer.shaOdd`, which the new sentence names, has the conjunct `e ≠ 0 → z (conjGal g) = -z g`. For `E = ℚ(√−3, √229) ⊂ ℚ(μ_687)` and `ℓ = 3`: `ℚ(√229)` has class number 3, its 3-class group injects into `Cl(E)` (the norm composed with extension of ideals is squaring) and is fixed by complex conjugation, so `Sha_0(ℤ_3, 1)` contains a nonzero `χ` with `χ(g^c) = χ(g) ≠ −χ(g)`. The module docstring of `Suggested.lean` (line 45, words not changed here) likewise says "odd under complex conjugation" without restriction.

One clause in 10.1 (1) would settle it, for instance "the word *odd* refers to the condition for `e > 0`; `Sha_0(O, ν)` contains the even homomorphisms as well"; in the docstring, "for `e > 0`" after "odd under complex conjugation".

## C02 — The description says the title of CrystallineRepresentationsAndKisinModules becomes "Crystalline representations and value-field modules over Kummer charts"; at this head the title is unchanged

A reader of the description expects a retitled roadmap and finds none. The description says the title changes "in its README, its `Suggested.lean` and the family index", and again that "Fifteen section headings are retitled, and so is the title". At this head, `TauCetiRoadmap/ShortGRH/CrystallineRepresentationsAndKisinModules/README.md` line 1 reads "# Crystalline representations and Kisin modules", the first line of that folder's `Suggested.lean` docstring has the same title, and the family index (`TauCetiRoadmap/ShortGRH/README.md`, line 362) lists it under that title; the diff retitles Layer 5 and 5.6, 5.8, 5.9 of that roadmap, not its title. The fifteen headings are right (fifteen heading lines change in the diff). The family index changes in three places (lines 134–135, 277, 364), not "four".

Either make the title change in the three files, or replace the bullet by "The title of CrystallineRepresentationsAndKisinModules is unchanged; its Layer 5 and sections 5.6, 5.8, 5.9 are retitled", drop "and so is the title", and write "three places" for the index.

## N01 — Untouched text: README, 11.1 (line 1991) and the table of symbols (line 138) use the letter `A` for unrelated objects

`A_v` is both a place of `Ω` and the group `L_v ∩ Z¹(D_{A_v}, M)` in one sentence, and `A`, `A′` are the images of `H¹_f` in 11.2. Another letter for the groups would remove the clash.

## Previous findings

- The previous review read this same head and had no finding. Its C01 (the name at `e = 0`) and N01 (the letter `A`) stand unrepaired, the head being the same; they are C01 and N01 above. C02 is new: the previous review did not compare the description's sentence on the title with the head.

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| 10.1 (1), `Sha_0` and the word "odd" (changed name) | `E = ℚ(√−3, √229)`, `687 = 3·229`, `229 ≡ 1 mod 4`; `ℓ = 3`, `ν = 1` | `h(ℚ(√229)) = 3`; `Cl(E⁺)[3] ↪ Cl(E)` (norm∘extension = squaring), fixed by `c`; `χ^c = χ ≠ −χ` | even cocycles in the module: C01 |
| 10.1 (1), new sentence naming `New.Selmer.shaOdd` | [ShortProof] at `72fead1`, `Lib/GaloisRep/Main/SelmerModules` line 183, namespace `New.Selmer` (lines 149–210) | carrier: vanishing on `shaLocalSet` (inertia if `e = 0`, else `D_A ∩ ker χ_ℓ`), oddness only for `e ≠ 0`, Selmer module unramified outside `ℓ` | name and definition agree with 10.1 (1) |
| 10.7, headline (5) (retitled) | `New.exists_length_shaOdd_le`, `Lib/Cyclotomic/OddSha` line 645; `E = ℚ(i)`, `N = 4`, `t = 1` | source: `X ≠ 0`, `X ≤ 2^(4(N+t+3)^27)·classNumber E`, all `e < t`, all `n`, roots of unity for characters mod `N`; instance: length `0 ≤ v_O(X)`, `X ≤ 2^{4·8^27}` | README statement equals the source's; holds |
| 10.7 (a) | line 317 of the same file; `E = ℚ(√−23)`, `ℓ = 3` and `ℓ = 2` | `Hom(ℤ/3, ℤ/3^ν)` has length `1 ≤ v_3(3) = 1`; `Hom(ℤ/3, ℤ/2^ν) = 0 ≤ v_2(3) = 0` | holds |
| 10.7 (b) | `New.OddPart.nsmul_shaOdd_eq_zero_of_isStickelbergerBound`, line 535 | source: `e ≠ 0`, `IsStickelbergerBound N e X`, killer `4·φ N·(4·X·X)` | equals `4φ(N)·4X_e²` |
| 11.3 (b) (retitled; origin line changed) | `ℓ` odd, `e = 1, 2` | odd coboundary `b` has `b^c = b = −b`, so `2b = 0`, `b = 0`; class with `[z^c] = −[z]` contains `(z − z^c)/2`; `c` acts by `(−1)^e·(−1)`: `+1` at `e = 1`, `−1` at `e = 2` | bijection and sign as stated |
| 11.3 closing remark (changed line 2199) | `ℚ(√−23)`, `ℓ = 3` | `−23 ≡ 1 mod 3`, `3 = 𝔭𝔭̄`; `x² + xy + 6y² = 3` has no solution, `[𝔭]` generates `Cl ≅ ℤ/3`; `Ш¹_S = 0`, `Sha_0 = ℤ/3` | holds |
| Description, title of CrystallineRepresentationsAndKisinModules | head, three files | README line 1, `Suggested.lean` docstring line 1, index line 362: all "Crystalline representations and Kisin modules"; index hunks: 3 | contradicted: C02 |

- Changed passages: all 50 changed lines read against the merge base; each is the noun "classes" → "cocycles" except the sentence of 10.1 (1); no statement, hypothesis, formula, *Needs:* line or section number changes.
- Source locators checked against the text: 15 declarations of [ShortProof] cited by 10.1 and 10.7 located (`Lib/GaloisRep/Main/SelmerModules` lines 163, 174, 183, 234, 245, 254; `Lib/Cyclotomic/Stickelberger` line 47; `Lib/Cyclotomic/Voronoi` line 136; `Lib/Cyclotomic/OddSha` lines 317, 414, 535, 554, 571, 593, 645); four statements read in full.
- Seeded sample: 10.1, 10.7 and 11.3 fall in changed passages and were checked as above; the other twelve targets lie in untouched, unaffected text.
- Cross-roadmap citations resolved: GaloisRepresentationsOfUnitaryEigenforms §9.2 at the head (parity only for `e ≠ 0`); CongruencesOfTwistedThetaLifts 4.1 at the head uses "odd cocycles" and cites 10.7 and 11.3 by number; no other roadmap, on main or open, uses the former name for this module or links to a retitled heading.
- Record: 11 layers at the merge base and at the head, none removed, retitled or added; 10.1, 10.7, 11.3 keep ids and subjects.
- Lean: `Suggested.lean` declares nothing (docstring names all five headlines as not statable, unchanged); `lake env lean` on it prints nothing and exits 0; nothing to probe or `#check`.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: 14 files, all in the nine sibling folders and the family index, which are the pull request's own.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms (§9.2), CongruencesOfTwistedThetaLifts (4.1) and SelmerBoundsForAnticyclotomicTwists at this head, and searched every roadmap on main and at the open heads (ArithmeticGaloisDuality, EulerSystemsCyclotomicMainConjecture and BernoulliBoundsForClassGroupEigenspaces included) for the renamed term; nothing newly shared. `Sha_e(O, ν)` is this roadmap's (10.1), built on the odd module of GaloisRepresentationsOfUnitaryEigenforms §9.2; the renaming moves no object.

Source independence: changed passages only; 7 passages compared (overview sentence on (5), Layer 10 introduction, 10.1 (1), origin and method of 10.7, origin and closing remark of 11.3, the docstring bullet) with 1 source ([ShortProof], docstrings of `shaOdd`, `shaLocalSet`, `exists_length_shaOdd_le`, `length_shaOdd_zero_le_addVal_classNumber`), none shared beyond phrases the mathematics forces; largest share [ShortProof], on 47 lines of the README; no layer added, removed or reordered, so the arrangement was not compared.

Research link: 10.2–10.7 adapt Kolyvagin's method for the Euler system of Gauss sums and Voronoi's congruence to bound class groups and twisted Selmer groups of cyclotomic CM fields; Layer 11 states the route's counts through the Greenberg–Wiles formula, the Bloch–Kato conditions and the Hilbert class field. Rests on the README.

## Not verifiable

- The twelve sampled targets outside the changed passages (1.2, 2.4, 3.3, 4.1, 4.6, 5.1, 5.2, 6.1, 7.6, 8.2, 10.2, 10.3) were not opened this round: the change does not touch or affect them.
- Whether the description quoted to this review is the live one was not checked.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the README says the route proves the Riemann hypothesis for Dirichlet `L`-functions.
- Folder names: the description leaves to the reviewers whether to rename ThetaLiftChainsAndTheSeesawIdentity and CrystallineRepresentationsAndKisinModules; this README cites both by name, so its citations would follow.
- Not tested: wording and arrangement were compared with [ShortProof] only at the four docstrings named above.
