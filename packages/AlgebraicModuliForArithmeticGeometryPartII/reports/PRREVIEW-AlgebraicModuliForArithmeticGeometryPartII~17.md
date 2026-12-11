# Review of AlgebraicModuliForArithmeticGeometryPartII (pull request #3027 at a918dfc)

**Verdict:** accepted

**Summary.** An incremental re-review of the 63 lines changed since `7633b39`: the branch merged main, which moved the library pins, brought the generated `PROGRESS.md` and `STATUS.md` (identical to main's), and required one import line of `Suggested.lean` to follow a module that the library split. No statement changed, the file elaborates at the new pins with `sorry` as its only warning, and the description still agrees with the head. Accepted; two small corrections, neither blocking (a library file path that the new pin no longer has, and the six supplier contracts inherited from main), no format note; one question of placement remains for the human reviewers.

## C01 — The supplier contract names a Tau Ceti file that the pinned library no longer has

A reader who opens the file named for the two global-generation criteria finds nothing. In `## Exact supplier contracts`, under Tau Ceti (README line 1595), `TauCeti.AlgebraicGeometry.InvertibleSheaf.isGloballyGenerated_iff_forall_isClosed` and `…isGloballyGenerated_iff_nonempty_generatingSections` are located in `TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration.lean`. At the pin this head carries (Tau Ceti `f98bd9c`) that file is a directory, and both theorems are in `TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Basic.lean`; the declarations and their statements are unchanged. The sentence is main's text and main has the same stale path; the pull request did not write it.

The smallest change: write `TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Basic.lean` there. Every other library file the README names (17 Tau Ceti files, and each Mathlib file) exists at the pins.

## C02 — Six statements are still asked of suppliers instead of being stated in them

`## Exact supplier contracts` (README lines 1615, 1617, 1625, 1627, 1629, 1631) keeps six paragraphs of the form "What ⟨Supplier⟩ must provide (gap:…)": two for SchemeAndStackFoundations (the degree witnesses for exceptional divisors; the nef and big criterion on projective schemes) and four for AlgebraicModuliForArithmeticGeometry (reduction of relative numerical triviality to finitely many fibres; the birational comparison of section growth; nonflat descent for Picard sheaves; the Hilbert space of proper subschemes with its tangent space). All six are on main already and this pull request neither adds nor changes them, so they do not block; they are listed once here because the sections that use them rest on statements no roadmap states yet.

The repair, for each: state it in the supplier as a new section at the end of the layer whose subject it is, cite that section from the `*Needs:*` lines here, and replace the paragraph by the ordinary contract line; or state it in this roadmap where it is special to it.

## Previous findings

- The previous report (of `7633b39`) had no finding (no R-numbered point), no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §6.8 point separation (`PointSeparation.angehrnSiuPointSeparation`), the one statement using `Scheme.IsProjectiveOver`, whose module the changed import names | ℙ¹, L = O(a), ℓ = 2; X a point (n = 0); `Proj(Sym 0)` | ℙ¹: threshold `½·1·(1+4−1) = 2`, so a ≥ 3; O(a−2) separates 2 points iff a − 2 ≥ 1. Point: no Z with d ≥ 1, injectivity forces ℓ ≤ 1, section 1 works. `Proj(Sym 0)` empty, excluded by integrality | holds at the new pin; ℙ¹ = `Proj(Sym ℂ²)` satisfies the class as redefined in `ProjectiveOver/Basic.lean` | none |

The rows for the untouched statements stand as in the previous review, of `7633b39`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (no section changed) §1.7a, rechecked | CyclotomicClassGroupsAndStickelberger §4.3 | yes, on main, heading "4.3 Shared abelian arithmetic and the modular residual extension" | yes: the numerical intersection as the coefficient of `n₁⋯n_d` in the Euler characteristic | unchanged since the previous review |

- Folder against `7633b39`: `README.md` unchanged; `Suggested.lean` one line (`import TauCeti.AlgebraicGeometry.ProjectiveSpectrum.ProjectiveOver` becomes `….ProjectiveOver.Basic`); `PROGRESS.md` and `STATUS.md` new, generated, and identical to main's (they are not in the pull request's difference against main).
- Library declarations opened at the pin: 3. `AlgebraicGeometry.Scheme.IsProjectiveOver` (`TauCeti/AlgebraicGeometry/ProjectiveSpectrum/ProjectiveOver/Basic.lean`: a closed immersion over `R` into `Proj(Sym_R M)`, M a finite module); the two global-generation criteria of C01 (`TauCeti/AlgebraicGeometry/LineBundle/GlobalGeneration/Basic.lean`).
- Source locators checked against the text: 0. No target of the seeded sample lies in a changed passage (the only changed passage of the two reviewed files is an import line).
- Cross-roadmap citations resolved: 2 (CyclotomicClassGroupsAndStickelberger §4.3 as above; MultiplierIdealsOfPairsAndPointSeparation at this head, README lines 5, 40 and 710, cites §6.8 here for the form over `ℂ`).
- Automatic checks: all passed; the only note is the bare `import Mathlib`. Dependency check: `depcheck: 28 roadmaps, 129 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` at the new pins gives 19 `sorry` warnings and nothing else; no `set_option`; no declaration lost a section binder (33 elaborated signatures, none changed by the import).
- Outside the folder: against main the pull request changes 132 files in 96 roadmap folders and family indexes, all under `TauCetiRoadmap/` and all its own; nothing outside `TauCetiRoadmap/`. The files outside the folder that changed since `7633b39` and are not the pull request's own come from the merge of main.
- Title and description, read in full on the pull request: the sentences on this folder agree with the head (Layer 6 as a new layer of Part II and why not of the first part; §1.6a and §1.7a; CyclotomicClassGroupsAndStickelberger §4.3 as a new supplier; "None of Part II's sections is removed or renumbered": 0 headings removed, 13 added; the three theorems and two definitions added to `Suggested.lean`). The folder order with the other open pull requests that change this README is stated in the description's generated block.

Overlap check: read MultiplierIdealsOfPairsAndPointSeparation (this head), DynamicalDegreesOfRationalMaps and LogCalabiYauPairs (main); nothing changed since the previous review. Owners: pairs, multiplier ideals of pairs, Nadel vanishing and point separation are owned here and cited by MultiplierIdealsOfPairsAndPointSeparation; the numerical intersection by CyclotomicClassGroupsAndStickelberger §4.3.

Source independence: changed passages only; the README has no changed passage and the Lean change is an import line, so 0 passages were compared; largest share in Layer 6 KOL97 (SCH23 over the whole README), as in the previous review; no layer was added, removed or reordered since `7633b39`, so the arrangement was not compared again.

Research link: Layer 6 states Kollár's algebraic form (KOL97, 1997, §§5–7) of the Angehrn–Siu theorem (AS95, 1995) on separation of points by adjoint bundles, an effective result toward Fujita's conjecture; Layers 2–4 give Schröer's descent (SCH23, 2023); Layers 1 and 5 feed the mixed-characteristic MMP (BMP23, HW23). Rests on the README and AS95 line 60.

## Not verifiable

- LAZ04-II 9.4.17, cited beside KOL97 in §6.3: settled as uncertified, not read; KOL97 Theorem 2.16 carries the statement.

Automatic checks set aside as false positives: none.

## Source issues

- **Gap** in KOL97 at Lemma 6.6.1, p. 35 (KOL97 lines 1588–1593), used for Theorems 5.8–5.9: the source takes a proper scheme, but its proof writes N as ample plus effective. It should assume X projective, as Theorem 6.4 does; affects nothing.

## For the human reviewers

- Layer 6 (pairs, multiplier ideals of pairs, Angehrn–Siu over ℂ; README from line 1154) joins a roadmap titled for numerical Picard groups and contraction descent; the family roadmap that held this material now cites it here. Whether it belongs here or in a further Part is yours to decide.
- The two recorded decisions for this pull request name no section of this folder; nothing here was settled by them. The family's citation of §6.8 for the complex case of 9.12c was checked: §6.8 states it.
