# Review of IdelicReciprocityCountsAndCyclotomicClassGroups (pull request #3415 at 14d8d67)
Folder: `TauCetiRoadmap/ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 11 lines changed since `06d5fff`, and of the pull request's title and description against this head. The new sentence of 10.1 (1) and the docstring bullet of `Suggested.lean` now restrict oddness to `e > 0`, in agreement with the definition and with 11.3 (a); the title of CrystallineRepresentationsAndKisinModules is now changed in the three files the description names, and every count in the description agrees with the diff. Accepted, with no finding, no small correction and one format note carried over; the scope of the family's main source and the folder names are left to the human reviewers.

## N01 — Untouched text: README, 3.1 (line 648) and the table of symbols (line 124) use the letter `A` for unrelated objects

`A_v` is a place of `Ω` above `v` in 3.1 and the group of allowed local cocycles in the table of symbols and the overview (line 29), and `A`, `A′` are images of `H¹_f` in Layer 11. Another letter for the groups would remove the clash.

## Previous findings

- C01 — repaired: 10.1 (1) now says "The word *odd* refers to the condition for `e > 0`: `Sha_0(O, ν)` contains the homomorphisms with `z(g^c) = z(g)` as well"; the docstring bullet says "for `e > 0`, odd under complex conjugation".
- C02 — repaired: the README of CrystallineRepresentationsAndKisinModules, the first line of its `Suggested.lean` docstring and the family index (line 362) now carry "Crystalline representations and value-field modules over Kummer charts"; the index changes in four places (lines 134, 277, 362, 364).
- N01 — not repaired: the letter `A` still names a place of `Ω` and a group of local cocycles; written again above as N01.

## Verified sound

| Statement | Instance | Values computed | Result |
|---|---|---|---|
| 10.1 (1), new sentence on the word "odd" | `E = ℚ(√−3, √229)`, `ℓ = 3`, `ν = 1` | `h(ℚ(√229)) = 3`; `Cl(E⁺)[3] ↪ Cl(E)` (norm∘extension = squaring), fixed by `c`; nonzero `χ ∈ Sha_0` with `χ(g^c) = χ(g) ≠ −χ(g)` | sentence true and not vacuous |
| 10.1 (1), same sentence | `E = ℚ(√−23)`, `ℓ = 3` | `Cl ≅ ℤ/3`, `c` acts by `−1`; `Sha_0 = Hom(ℤ/3, ℤ/3)`, all `χ^c = −χ`; only `0` has `χ^c = χ` | consistent ("contains", not "nonzero") |
| 10.1 (1) against 11.3 (a) and 10.7 (a) | `e = 0` | 11.3 (a): `Sha_0 ≅ Hom(Cl(E), O/ℓ^ν)`, the whole class group; 10.7 (a): length `≤ v_O(h_E)`, with `h_E` not `h_E^−` | agree with the new sentence |
| 10.1 (1) against its supplier | GaloisRepresentationsOfUnitaryEigenforms §9.2, line 1632 at the head | oddness under `g ↦ cgc` "if `e ≠ 0`" there; "if `e > 0`" here, `e ≥ 0` | same condition |
| Docstring bullet of `Suggested.lean` (line 45) | `e = 0` and `e > 0` | `e = 0`: no parity condition, as 10.1 (1); `e > 0`: odd, as 10.1 (1) | docstring equals README |
| Description: headings and counts | diff against the merge base | heading lines retitled below title level: 4 + 3 + 1 + 5 + 2 = 15; titles changed: 1 (two files); `Suggested.lean` files changed: 5; index places: 4 | description agrees |

The rows of the previous review for untouched statements (10.7, 10.7 (a), 10.7 (b), 11.3 (b), the closing remark of 11.3) stand as in the previous review, of `06d5fff`.

- Changed passages: both hunks (README 10.1 (1), four lines; the docstring, two lines) read against `06d5fff`; no statement, hypothesis, formula, *Needs:* line or section number changes.
- Seeded sample: 10.1 falls in the changed passage and was checked as above; the other fourteen targets lie in untouched text.
- Cross-roadmap citations resolved: 1 (GaloisRepresentationsOfUnitaryEigenforms §9.2 at the head); no roadmap on main or in this pull request links to the anchors of the three retitled headings 10.1, 10.7, 11.3, and none still uses "odd classes".
- Record: 11 layers at the merge base and at the head, none removed, retitled or added.
- Lean: `Suggested.lean` declares nothing (its docstring names the five headlines as not statable, as before); `lake env lean` on it prints nothing and exits 0; nothing to probe or `#check`.
- Automatic checks: all passed. Dependency check output: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Changes outside the folder: 14 files, all in the nine sibling folders and the family index, which are the pull request's own.
- Title and description: every sentence about this folder, the table, the counts (fifteen headings, the title, four places in the index, five `Suggested.lean` files) and the statement that it revises names only compared with the diff against the merge base; none contradicted, no change of this folder left unstated.

Overlap check: read GaloisRepresentationsOfUnitaryEigenforms (§9.2), CongruencesOfTwistedThetaLifts and SelmerBoundsForAnticyclotomicTwists at this head; nothing shared. `Sha_e(O, ν)` is this roadmap's (10.1), built on the odd module of GaloisRepresentationsOfUnitaryEigenforms §9.2; the change moves no object.

Source independence: changed passages only; 2 passages compared (the new sentence of 10.1 (1), the docstring bullet) with 1 source ([ShortProof], the definition of `New.Selmer.shaOdd` as the previous review recorded it), none shared; largest share [ShortProof]; no layer added, removed or reordered, so the arrangement was not compared.

Research link: 10.2–10.7 adapt Kolyvagin's method for the Euler system of Gauss sums and Voronoi's congruence to bound class groups and twisted Selmer groups of cyclotomic CM fields; Layer 11 states the route's counts through the Greenberg–Wiles formula, the Bloch–Kato conditions and the Hilbert class field. Rests on the README.

## Not verifiable

- The fourteen sampled targets outside the changed passage were not opened this round: the change does not touch or affect them.
- [ShortProof] was not opened again this round; the comparison with `New.Selmer.shaOdd` rests on the previous review's reading (oddness conjunct only for `e ≠ 0`).
- The part of the description on the regenerated target list (its sizes, the status files) was not checked: it concerns files outside this folder's review.

## Source issues

- none

## For the human reviewers

- Scope: the family's main source, [ShortProof], is a Lean repository at a fixed commit (README, References), not a refereed text; the README says the route proves the Riemann hypothesis for Dirichlet `L`-functions.
- Folder names: the description leaves to the reviewers whether to rename ThetaLiftChainsAndTheSeesawIdentity and CrystallineRepresentationsAndKisinModules; this README cites both by name, so its citations would follow.
- Not tested: wording and arrangement were compared with [ShortProof] only at the docstrings the previous review named.
