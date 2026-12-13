# Review of ReductiveGroupsPartII (pull request #3027 at f9436a3)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 8 lines changed since `382c87f` found no finding. The change renumbers the four citations of the unitary-group section of ReductiveGroups from §9D.1 to §9D.10; at this head §9D.10 is "Unitary groups of Hermitian spaces" and states what RG2.3.5a uses for both fibres, and the description names the same id. No small correction and one format note remain, none blocking. One point is left to a human: Tits's Corvallis article could not be read from a legal copy.

## N01 — A proposed name in the split-case route of RG2.3.5a is in code font

Line 4458 writes `SmoothModel.generalLinear_isReductive` in code font, but neither `Suggested.lean` nor the pinned libraries declare it. Italicise it, as the README does for *SmoothModel.IsReductive.hasConnectedFibres*, or write "the reductivity of the standard `GL_n` model (RG2.3.1)". (Line 3491 of RG2.3.1 has the same name in the same font.)

## Deferred findings

- D01 — stands

## Previous findings

- The previous review (of `382c87f`) raised no finding. Its remarks:
- C01 — not repaired: deferred (D01)
- N01 (proposed name in code font) — not repaired: line 4458 still reads "(*reductive-model*, `SmoothModel.generalLinear_isReductive`)"; written again as N01.
- N02 (other adders of ReductiveGroups §9D.1) — repaired: the README cites "ReductiveGroups §9D.10" at lines 4467, 4471, 4478 and 7291; `main` now has §§9D.1–9D.9, and no other open pull request adds a §9D.10.

## Verified sound

| Statement | Instances tried | Values computed (roadmap / independent) | Result | Change |
|---|---|---|---|---|
| RG2.3.5a (b), generic fibre by ReductiveGroups §9D.10 (citation changed) | `ℚ_3(i)/ℚ_3`, `n = 1`; `n = 2`; split `K × K` as control | §9D.10: any field, separable quadratic field extension, `n ≥ 1`; `U(V)_K ≅ GL_n`, dimension 1 and 4; split case is not a field extension, routed by RG2.3.1 instead | agrees | none |
| RG2.3.5a (b), special fibre by §9D.10 (citation changed) | `κ = 𝔽_3`, `κ′ = 𝔽_9`; `κ = 𝔽_2`, `κ′ = 𝔽_4`; ramified `ℚ_3(√−3)` as control | `U_1`: `(9−1)/(3−1) = 4` and `(4−1)/(2−1) = 3` points, norm-one tori; ramified: `κ′ = κ`, §9D.10 not applicable, as the Check says | agrees | none |
| The id cited, old against new | §9D.1 and §9D.10 of ReductiveGroups at this head, on `U(2)` | §9D.1 is "Groups of multiplicative type over a base": `U(2)` has dimension 4 and derived group `SU(2)`, not of multiplicative type; §9D.10 states `U(V)` connected reductive | the new id is the right one | none |
| Scope clause, "§9D.10 for the unitary group … a connected reductive form of `GL_n`" (changed) | `n = 1`, `K = ℚ(i)` | §9D.10: "form of `GL_n` split by `K`"; `U(1)(ℚ) ∋ (3+4i)/5`, `9/25 + 16/25 = 1` | agrees | none |

The rows of the previous review for untouched statements stand as in the previous review, of `382c87f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| RG2.3.5a | ReductiveGroups §9D.10 | yes, "9D.10 Unitary groups of Hermitian spaces", added by this pull request at the end of Layer 9D | yes: `U(V)` connected reductive, a form of `GL_n`, for a separable quadratic field extension of any field, `n ≥ 1`, no restriction on the characteristic | the id was §9D.1 at `382c87f`; on `main` §§9D.1–9D.9 are taken |
| RG2.3.5a | ReductiveGroups layer 6 | yes, "Layer 6: reductive and semisimple groups" | yes: the predicates connected reductive and semisimple | unchanged item of the changed *Needs:* line |
| RG2.3.5a | AdelicAlgebraicGroups §1.1, *Reductive models outside finitely many places*, *Uniqueness of integral models up to enlarging `S`* | yes, both items of "1.1 Affine points and integral models" | yes | pointer only; unchanged |
| Scope and ownership, ReductiveGroups paragraph | ReductiveGroups §9D.10 | yes, as above | yes: its own scope paragraph says the unitary groups over a separable quadratic field extension "are §9D.10's" | none |

- Seeded sample: none of the 15 sampled targets lies in a changed passage; none was re-read.
- Source locators checked against the text: none; the change adds or alters no locator.
- Library declarations opened at the pin: none; the change names none.
- Cross-roadmap citations resolved: 4 rows above, against ReductiveGroups and AdelicAlgebraicGroups at this head. No "§9D.1" remains in the folder. One consumer read: HermitianFormsAndLattices still cites RG2.3.5a (a) and (b).
- The record: the change since `382c87f` removes, adds and renumbers no heading and touches no Lean declaration; against the merge base the folder has one heading added (RG2.3.5a) and none removed.
- The pull request's text: the description's sentence on this roadmap names "ReductiveGroups §9D.10, also added here", which is what the head cites; the title is unaffected by the change.
- Automatic checks: all passed, none set aside. Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/ReductiveGroupsPartII/Suggested.lean` with `lake env lean`: 11 `sorry` warnings and nothing else. The file is unchanged since `382c87f`, so no `#check` comparison or one-tactic probe was run again. Every path the pull request changes against `main` lies under `TauCetiRoadmap/`, in folders that are the pull request's own.

Overlap check: read AdelicAlgebraicGroups, ReductiveGroups and ReductiveGroupsPartIII (main and open heads); one object shared, the unitary group `U(V)` over a field, owned by ReductiveGroups §9D.10 and cited; the reductive models at almost all places stay with AdelicAlgebraicGroups §1.1, cited. The two ids the overlap facts list as added twice (AlgebraicModuliForArithmeticGeometry §7.10.3, AutomorphicLFunctionsAndLocalFactors §AL.3.9.7) are not cited by this folder.

Source independence: changed passages only; 3 passages (the two §9D.10 sentences of the route of RG2.3.5a and the scope clause) differ from `382c87f` in the section number alone, so no wording was added to compare with a source; largest share of the locators of RG2.3.5a [Tits], 5 of 7, which could not be read; contents not compared, since the change adds, removes and reorders no layer.

Research link: RG2.3.5a gives the reductive models at unimodular Hermitian lattices, the unitary case of the lattice schemes of Bruhat–Tits (1987); the layer's models at points of the building are those Kisin–Pappas (2018) use for integral models of Shimura varieties with parahoric level. Rests on README RG2.3 and its references, and on Bruhat–Tits 1987 §§3 and 5, read.

## Not verifiable

- [Tits] 1.15 (pp. 40–42), 3.8.1 (p. 55), 3.9 (p. 55), 3.10 (p. 56), 3.11 (pp. 56–58): no legal copy was found by the earlier reviews; the passage citing them is unchanged and I looked nowhere else.

## Source issues

- none

## For the human reviewers

- Not tested: [Tits] (Corvallis 1979), the source of 5 of the 7 locators of §RG2.3.5a (README, source parenthesis of RG2.3.5a), could not be read legally; wording and locators were compared with Bruhat–Tits 1987 only.
- The two recorded decisions concern other folders and were not needed here: this folder loses no section, and RG2.3.5a states in full the clauses (a) and (b) that HermitianFormsAndLattices cites.
