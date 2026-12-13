# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #3027 at f9436a3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 59 lines changed since `382c87f`. Accepted, with no finding, no small correction and one format note, which does not block. The change is confined to the two generated progress files (`STATUS.md`, `PROGRESS.md`), which a merge of `main` brought in and which are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged, and the README still differs from `main` by the same 53 lines the earlier reviews read. The description's sentences about this roadmap agree with this head. Two points are left for the human reviewers, carried from the previous review.

## N01 — In §10.26a (line 4055), "the constituents of `V−(dim V)·1`" has no constituents when `V` is a sum of trivial characters

Carried unchanged. Read as a virtual representation, `V−(dim V)·1` is then zero, so "the largest break" is a maximum over nothing; with `V=1` and `χ` unramified the conclusion `(V⊗χ)^{I_F}=0` would fail. The *Hypotheses* paragraph and the first Check fix the intended reading. Wording such as "the largest break of the constituents of `V` and of the trivial character" would say it in the statement.

## Previous findings

The previous review (of `382c87f`) had no finding and no small correction; its format note is accounted for here.

- N01 (§10.26a, constituents of `V−(dim V)·1`) — not repaired: line 4055 unchanged; raised again as N01.

## Verified sound

| Statement | Instances tried | Values computed (roadmap / supplier or source) | Result | Change |
|---|---|---|---|---|
| §1.1 seven-term sequence `H⁻¹ → H̃^Γ → H^Γ → H⁰(H̃→H) → H¹(H̃) → H¹(H) → H¹(H̃→H)`, which the changed status text cites as "item (4)" | `H̃=H=ℤ/2`, `∂=id`, `Γ=ℤ/2` acting trivially; `H̃=1` | `∂=id`: `ker ∂=1`, `H⁻¹=1`; `ℤ/2→ℤ/2` bijective; `H⁰=1`; `H¹(H̃)=Hom(ℤ/2,ℤ/2)=ℤ/2→H¹(H)=ℤ/2` bijective; `H¹(H̃→H)=1`. `H̃=1`: sequence reduces to `H^Γ=H⁰`, `H¹(H)=H¹` | exact in both; agrees with the normal-subgroup item (`H^i(H̃→H)≅H^i(H/H̃)`, here `H/H̃=1`) | none |
| §1.1 normal-subgroup item `H^i(Γ,H̃→H)≅H^i(Γ,H/H̃)`, `i=0,1`, cited by the changed status text | `H̃=1`; `H̃=H`; `H̃=A₃ ⊂ H=S₃`, `Γ=ℤ/2` trivial action | `H̃=1`: `H^Γ`, `H¹(Γ,H)`. `H̃=H`: both trivial. `A₃⊂S₃`: `Q=ℤ/2`, `H⁰=Q^Γ=ℤ/2`, `H¹=Hom(ℤ/2,ℤ/2)=ℤ/2`; sequence `ℤ/2→ℤ/2` onto, then `H¹(A₃)=1` | consistent with the seven-term sequence in each case | none |
| The status text's item numbers (1)–(5) of §1.1 | against the README's proof paragraph of §1.1 | README: item (1) `H̃=1` collapse, (2) quasi-isomorphism invariance, (4) exact sequence, (5) braided abelian structure; status text uses the same numbers for the same subjects | agree | none |
| Coverage block of `STATUS.md` | layer ids against the README's layer headings | 15 ids, Layers 1–15; README has Layers 1–15, none removed or retitled against the merge base | agree | none |
| §10.26a hypothesis (untouched) | `V=1`, `χ` unramified | `V−(dim V)·1=0`: no constituents; `(V⊗χ)^{I_F}=V≠0` | wording, fixed by the Hypotheses paragraph | N01 |

The rows of the previous review for untouched statements stand as in the previous review, of `382c87f`.

No section of the README changed since `382c87f`. The table covers the sections this pull request changes against the merge base; every heading was resolved again at this head.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.5 | AdelicAlgebraicGroups Layer 2 (in the *Hypotheses* line) and §2.4 | yes, "Layer 2: characters, quotient measures and Tamagawa measures"; "2.4 Gauge forms and Tamagawa normalization" | yes | heading resolved at this head; content as read in the previous review |
| §6.5 | ReductiveGroupsPartII §§RG2.1.5, RG2.5.1–RG2.5.2 | yes: "arithmetic invariants: π₁, z-extensions and the Kottwitz homomorphism", "the dual group and its Galois action", "the L-group and its functoriality" | yes | resolved |
| §7.10 | EtaleCohomologyFoundations §§0.8, F.2.1–F.2.7, F.3.0, F.3, F.4.0–F.4.6 | yes: "0.8 Algebraic proper supports and finite traces", F.2.1 to F.2.7, F.3.0, F.3, F.4.0 to F.4.6 | yes | resolved |
| §7.10 | AbelianSchemesAndArithmeticModuli §A4.1 | yes, "A4.1 The integral Tate module" | yes | resolved |
| §1.3 | ReductiveGroups Layers 2, 4, 6, 7, 8 and §7.5 | yes, five layer headings and "7.5 Centralizers of semisimple elements" | yes | resolved |
| §7.10a | EtaleDualityAndPerverseSheaves §§6.1–6.5 | yes: "6.1 Scheme correspondences and their fixed schemes" to "6.5 Contraction and Frobenius twisting" | yes | resolved |
| §8.2 | SchemeAndStackFoundations §0.29 | yes, "0.29 Scheme Frobenius" | yes | resolved |
| §10.1 | ArithmeticGaloisRepresentations §§2.5, 2.7 | yes, "2.5 Local factors", "2.7 Local constants" | yes | resolved |
| §10.1 | ClassicalArithmeticCompletion §7.12b | yes, "7.12b Weil local constants" | yes | resolved |
| §10.1 | GL2AutomorphicRepresentationsAndTransfer §R16.0.1 | yes, "R16.0.1 The finite-place local Langlands interface" | yes | resolved |
| §10.1 | AutomorphicLFunctionsAndLocalFactors §§AL.1.2.1, AL.1.2.3, AL.1.3.1–AL.1.3.5 | yes, each heading | yes | resolved |
| §10.1 | ClassFieldTheory Layers 7, 9 | yes, "the absolute local Artin map, its normalizations, and conductors", "the local Weil group" | yes | resolved |
| §10.25 | SmoothRepresentationsOfLocalGroups §SR.5.2 | yes, "SR.5.2 Integral blocks, Whittaker projectives and families" | yes | resolved |
| §10.25 | ArithmeticGaloisRepresentations §§2.5, 2.6, 2.7 | yes, with "2.6 Monodromy filtration and purity" | yes | resolved |
| §10.25 | ClassicalArithmeticCompletion §7.12b | yes | yes | resolved |
| §10.25 | GL2AutomorphicRepresentationsAndTransfer §R16.0.1 | yes | yes | resolved |
| §10.26a | ClassicalArithmeticCompletion §7.12b | yes | yes | resolved |
| §10.26a | ArithmeticGaloisRepresentations §2.7 and Layer 3 | yes, "Layer 3: Artin and Swan conductors" | yes | resolved |
| §10.26a | ClassFieldTheory Layers 7, 9 | yes | yes | resolved |
| §10.27 | ArithmeticGaloisDuality §R02.4.6 | yes, "R02.4.6 All-place kernels, Grunwald–Wang and character roots" | yes | resolved |
| §10.27 | ClassFieldTheory Layer 11 | yes, "Layer 11: the global class formation and global Artin reciprocity" | yes | resolved |
| §10.27 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1–AL.1.3.5, AL.1.6.1, AL.3.2.3, AL.3.3.2, AL.3.6.2, AL.3.7.1, **Representation prerequisites**, **Archimedean GLₙ parameters** | yes, each heading; "Archimedean GLₙ parameters" is the unit that roadmap's own *Needs:* lines cite under "Representation prerequisites" | yes | resolved |

- Change since `382c87f`: `STATUS.md` (50 lines) and `PROGRESS.md` (9 lines) only; both are identical to `main`'s files. `README.md` and `Suggested.lean`: empty diff. Against `main` the folder differs by the README's 53 lines alone, with no heading removed or retitled and §10.26a added.
- Cross-roadmap citations resolved: 22 rows in 12 roadmaps, every heading found at this head.
- Library declarations opened at the pin: `TauCeti.CrossedModule.H0.toFixedPoints_bijective` and `mulEquivOfIsGroupExtension` (`TauCeti/RepresentationTheory/Homological/ContCohomology/Nonabelian/CrossedModule/H0.lean`); the status text describes a later library revision than the pin, as a generated file does.
- Source locators checked against the text: 0 new; no seeded target lies in a changed passage, since no line of the README changed.
- Description read as it stands on the pull request: the sentences on §10.26a (finite extensions of `ℚ_p`), on §1.3, on §§7.10a and 8.2, on LocalFactorsOfTwistsAndTypes consuming §2.16, and on the four former `CohCorr` lines agree with this head (no line of the README names `CohCorr`).
- Trial merges of this README: with the supplier-gap pull request, three hunks holding the description's four lines (two of the four lie in one hunk); with the two tree-wide pull requests on section ids and section division, none.
- Changes outside the folder: 139 files against the merge base, all in the pull request's own roadmap folders or the two family index folders; nothing outside `TauCetiRoadmap/`.
- Overlap check: read AutomorphicSpectralTheory, IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII; nothing shared by the change. The pull request drops no id of this roadmap and this README cites none that an open pull request drops or that only an open revision defines; the two ids that several pull requests add to other roadmaps are not cited by this README.
- Automatic checks: the worker's run passed every check. Dependency check output: `depcheck: 36 roadmaps, 173 edges, 0 problem(s)`. Elaboration: `lake env lean` on `TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/Suggested.lean` gives no output; the file is unchanged and declares nothing (its docstring names every headline as not statable), so there is nothing to `#check` or probe.

Source independence: changed passages only; 0 passages compared, since the change is two generated progress files that cite no source and are `main`'s own text. Largest share of the linked locators: Shin, *Galois representations arising from some compact Shimura varieties*, 29 of 455; contents not compared, since the change adds, removes and reorders no layer.

Research link: §10.26a is Deligne–Henniart's twist formula for local constants (1981). §10.27 uses it in Henniart's highly ramified argument, by which the trace-defined local Langlands correspondence for `GL_n` (Scholze, cited in §10.1) is shown to match pair `ε`-factors. Rests on README §§10.1 and 10.27 and on DeligneHenniart1981 lines 19–30.

## Not verifiable

- Jacquet–Shalika 1985, cited in an untouched paragraph of §10.27 (line 4083): the linked copy is on a personal web space whose owner the link does not establish as an author, so it was not opened.

## Source issues

- none

## For the human reviewers

- Record: §1.3 on `main` has the centralizer facts as its own targets; this head keeps the statements and consumes them from ReductiveGroups §7.5 (line 142). No recorded decision names this handover; the description states it. ReductiveGroupsPartIII §4.1 still cites §1.3 for the reductivity.
- Licence: the README links Jacquet–Shalika, *A lemma on highly ramified ε-factors* (§10.27, line 4083; References), to a Columbia mathematics web space under `~hj`; whether that is an author's page was not settled, and the copy was not read.
