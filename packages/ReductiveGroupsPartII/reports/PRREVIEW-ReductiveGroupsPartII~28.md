# Review of ReductiveGroupsPartII (pull request #3027 at 7a67de5)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 37 lines changed since `f9436a3` found no finding. The change is confined to the two generated files `STATUS.md` and `PROGRESS.md`, which now equal their text on `main`; `README.md` and `Suggested.lean` are unchanged, and the four citations of ReductiveGroups §9D.10 still resolve at this head. No small correction and one format note remain, none blocking. One point is left to a human: Tits's Corvallis article could not be read from a legal copy.

## N01 — A proposed name in the split-case route of RG2.3.5a is in code font

Line 4458 writes `SmoothModel.generalLinear_isReductive` in code font, but neither `Suggested.lean` nor the pinned libraries declare it. Italicise it, as the README does for *SmoothModel.IsReductive.hasConnectedFibres*, or write "the reductivity of the standard `GL_n` model (RG2.3.1)". (Line 3491 of RG2.3.1 has the same name in the same font.)

## Deferred findings

- D01 — stands

## Previous findings

- The previous review (of `f9436a3`) raised no finding. Its remarks:
- C01 — not repaired: deferred (D01)
- N01 (proposed name in code font) — not repaired: line 4458 still reads "(*reductive-model*, `SmoothModel.generalLinear_isReductive`)"; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed (roadmap / independent) | Result | Change |
|---|---|---|---|---|
| RG2.1, `ν : N/T ≃* W(Φ)` with `n U_a n⁻¹ = U_{ν(n)a}` (README line 1215; cited by the changed status text as still open: `ker ν = T`) | `SL₂(ℚ)`; `SL₃(ℚ)`; `n = [[0,1],[−1,0]]` | `SL₂`: `N` monomial, `T` diagonal, `N/T` of order 2 = `|W(A₁)|`; `n` sends upper to lower unipotents, `U_{−a} = U_{s_a a}`; `SL₃`: `N/T ≅ S₃`, 6 = `|W(A₂)|` | agrees; the status text claims surjectivity and `T ≤ ker ν` only, consistent | none |
| RG2.3.5a (b), citation of ReductiveGroups §9D.10 (re-resolved after the merge of `main`) | `κ = 𝔽_3`, `κ′ = 𝔽_9`, `n = 1`; ids on `main` | `U_1(𝔽_3)`: `(9−1)/(3−1) = 4` points; head has §§9D.1–9D.10, `main` §§9D.1–9D.9, §9D.10 "Unitary groups of Hermitian spaces" | agrees; id still free on `main` | none |

The rows of the previous review for untouched statements stand as in the previous review, of `f9436a3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.3.5a | ReductiveGroups §9D.10 | yes, "9D.10 Unitary groups of Hermitian spaces" at this head | yes, as in the previous review; the ReductiveGroups README is unchanged since `f9436a3` | no changed section cites another roadmap; row re-resolved because `main` was merged |

- The change: `git diff f9436a3 HEAD` on the folder touches `STATUS.md` (30 lines) and `PROGRESS.md` (7 lines) only; both are identical to `main` at this head (the two-dot diff against `main` lists `README.md` and `Suggested.lean` alone). They are generated records of the library, with no statement of the roadmap.
- Seeded sample: none of the 15 sampled targets lies in a changed passage; none was re-read.
- Source locators checked against the text: none; the change adds or alters no locator.
- Library declarations opened at the pin: none; the changed files name library declarations as a progress record, not as claims of the README.
- Cross-roadmap citations resolved: ReductiveGroups §9D.10 (4 places, lines 4467, 4471, 4478, 7291); ReductiveGroups and AdelicAlgebraicGroups READMEs are unchanged since `f9436a3`. HermitianFormsAndLattices still cites RG2.3.5a.
- The record: against the merge base the folder has one heading added (RG2.3.5a), none removed, no layer id changed; no Lean declaration removed or added.
- The pull request's text: its sentence on this roadmap ("ReductiveGroupsPartII §RG2.3.5a (b) … and ReductiveGroups §9D.10, also added here") agrees with the head; the change since `f9436a3` alters nothing the title or description describes. Every path the pull request changes against `main` lies under `TauCetiRoadmap/`, in folders that are the pull request's own.
- Automatic checks: all passed, none set aside. Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`, no UPWARD or CYCLE line. Elaboration of `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` with `lake env lean`: 11 `sorry` warnings and nothing else; the file is unchanged, so no `#check` comparison or one-tactic probe was run again.

Overlap check: read AdelicAlgebraicGroups, ReductiveGroups and ReductiveGroupsPartIII (main and open heads); one object shared, the unitary group `U(V)` over a field, owned by ReductiveGroups §9D.10 and cited; the reductive models at almost all places stay with AdelicAlgebraicGroups §1.1, cited. The two ids the overlap facts list as added twice (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7) are not cited by this folder.

Source independence: changed passages only; 0 passages compared with 0 sources, since the change adds no wording to the README or the Lean file (the changed files are generated progress records); largest share of the locators of RG2.3.5a [Tits], 5 of 7, which could not be read; contents not compared, since the change adds, removes and reorders no layer.

Research link: RG2.3.5a gives the reductive models at unimodular Hermitian lattices, the unitary case of the lattice schemes of Bruhat–Tits (1987); the layer's models at points of the building are those Kisin–Pappas (2018) use for integral models of Shimura varieties with parahoric level. Rests on README RG2.3 and its references, and on Bruhat–Tits 1987 §§3 and 5, read.

## Not verifiable

- [Tits] 1.15 (pp. 40–42), 3.8.1 (p. 55), 3.9 (p. 55), 3.10 (p. 56), 3.11 (pp. 56–58): no legal copy was found by the earlier reviews; the passage citing them is unchanged and I looked nowhere else.

## Source issues

- none

## For the human reviewers

- Not tested: [Tits] (Corvallis 1979), the source of 5 of the 7 locators of §RG2.3.5a (README, source parenthesis of RG2.3.5a), could not be read legally; wording and locators were compared with Bruhat–Tits 1987 only.
- The two recorded decisions concern other folders and were not needed here: this folder loses no section, and RG2.3.5a states in full the clauses (a) and (b) that HermitianFormsAndLattices cites.
