# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at a3c0f35)

**Verdict:** accepted

**Summary.** An incremental re-review of 55 changed lines since `6844336`: the only change in the folder is the generated `PROGRESS.md` and `STATUS.md` that the merge of `main` brought in, identical to `main`'s; `README.md` and `Suggested.lean` are unchanged. The title and description, rewritten since the last review (139 closures, 106 units in 27 suppliers), agree with the head in every sentence on this folder and in the shared counts. Accepted with no finding and no small correction; three format notes are carried from the previous review, none blocking, and nothing is left for a human to decide.

## N01 — README.md, §7.6a, line 9333 (untouched text): `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## N02 — README.md, §7.10.3, *Needs:* line (line 9479) and Layer 7 Dependencies (line 9525): the range "§§1.17–1.23 (algebraic stacks, their presentations and descent)" starts one section early

SchemeAndStackFoundations §1.17 is "Categorical and geometric quotients"; algebraic stacks begin at §1.18, and the route of §7.10.3 forms no quotient. "§§1.18–1.23" would match the gloss.

## N03 — The same ModularCurves and GroebnerGeometry sections go by two labels within one unit

The *Needs:* lines and the Layer 1 and Layer 3 Dependencies cite ModularCurves §§0.3, 0.5, 0.6, 0.7, 3.5, 7.4, 8.2 and GroebnerGeometry Layers 2 and 4, while the prose of the same units keeps the former labels ("by ModularCurves §0G" in §1.3, line 447; §0F, §0C and §0E in §3.5; §4C in §5.2; "§§0C, 0E, 0F, 0G, 4C, 7B, 7D, 9D and 9E" in the supplier contract). Nothing is broken: both suppliers keep a table of former labels under which each resolves. The prose could take the new ids when the text is next revised.

## Previous findings

- The previous report had no finding (R-numbered) to account for.
- N01 (line 9333, a namespace cited as a declaration) — not repaired; untouched, carried as N01.
- N02 (the range §§1.17–1.23) — not repaired; lines 9479 and 9525 unchanged, carried as N02.
- N03 (two labels for the same supplier sections) — not repaired; untouched, carried as N03.

## Verified sound

The diff changes no statement of the README or of `Suggested.lean`; the row is the statement the changed `STATUS.md` cites as "the full §4.22 target".

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §4.22 `hopfInclusion_faithfullyFlat`: an injective map `A→B` of commutative Hopf algebras over a field is faithfully flat | char `p`: `k[t^p,t^-p]⊂k[t,t^-1]` (`G_m→G_m/μ_p`); `k[x^p]⊂k[x]` (`G_a/α_p`); control `k[x]⊂k[x,x^-1]` | First two: `B` free of rank `p` on `1,…,t^(p-1)` (resp. `x^i`), kernel nonreduced. Control: `(x)B=B`, flat but not faithfully; `Δx=x⊗1+1⊗x` versus `x⊗x`, not a Hopf map | README, Lean signature and docstring agree (any field, no reducedness); the Hopf hypothesis is what excludes the control; none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `6844336`.

No section of the README changed; the cross-roadmap citations of §§7.10.3–7.10.4, the sections this pull request adds, were resolved again at this head (`main` is merged in, and SchemeAndStackFoundations changed only in its generated status files):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 | SchemeAndStackFoundations §0.8 (`quasi_sections`) | yes (line 699; `quasi_sections` at line 742) | yes | unchanged since `6844336` |
| §7.10.3 | SchemeAndStackFoundations §1.14a (`spaceFppfDescent`) | yes (line 3438) | yes | unchanged |
| §7.10.3 | SchemeAndStackFoundations §§1.6–1.9, §§1.17–1.23 | yes | yes, with §1.17 superfluous (N02) | unchanged |
| §7.10.4 | SchemeAndStackFoundations §§1.3, 1.6, 1.7, 1.8, 1.9, 1.12 | yes | yes | unchanged |

- **Changed passages.** `git diff 6844336 a3c0f35` on the folder: `PROGRESS.md` (+9) and `STATUS.md` (+18, −28), both generated, both identical to `main`'s. `README.md` and `Suggested.lean` unchanged; against `main` the folder still differs by 66 insertions and 2 deletions in `README.md` (§§7.10.3–7.10.4 with their list entries).
- **The record.** No layer or item removed, retitled or renumbered against the merge base (`66d1f26`); `Suggested.lean`: 0 declarations removed, added or restated.
- **The pull request's text.** Title and the full live description read against the head. 139 = 121 citations + 18 consumer statements. The units table has 27 supplier rows and 106 units (counted, ranges expanded), with the row "AlgebraicModuliForArithmeticGeometry | §7.10.3, §7.10.4". The pull request changes 51 README files and 7 Lean files in 51 folders, nothing outside `TauCetiRoadmap/`. The ShimuraVarietiesPartII bullet states §7.10.3 and §7.10.4 as the README does. The conflict sentence was recomputed by merging this head with #5289 (`faf2a9e`) and #3027 (`9b33c79`), both open: #5289 conflicts in three hunks of this README (end of Layer 7, the Layer 7 Dependencies, the downstream consumers), #3027 in one (end of Layer 7), as the description says. The live head of the pull request has moved to `0feb0f4`; this folder is identical there.
- **Changes outside the folder.** Against `main`, only the 50 other folders of this pull request. What `6844336..a3c0f35` changes elsewhere is the merge of `main`.
- **Seeded sample.** No sampled target lies in a changed passage; the README flags no locator as unverified. No source locator was reopened.
- **Library declarations opened at the pin** (Tau Ceti `f98bd9c`): `TauCeti/Algebra/AlgebraicGroup/CommHopfAlgCat/Injective.lean` has `faithfullyFlat_of_injective_of_isGeometricallyReduced` and `faithfullyFlat_of_injective_of_charZero` only. The unconditional `faithfullyFlat_of_injective` that `STATUS.md` links is on Tau Ceti's main (`70fb755`), not at the pin, so §4.22 and its `sorry` statement stand as they are; at the next pin bump §4.22 names the declaration and `Suggested.lean` drops the statement.
- **Cross-roadmap citations resolved:** SchemeAndStackFoundations §§0.8, 1.3, 1.6–1.9, 1.12, 1.14a, 1.17–1.23 at this head; ShimuraVarietiesPartII cites §7.10.3, and no `gap:rational-stack-presentation` remains in the tree.
- **Automatic checks and elaboration.** Every check passed. Dependency check: `depcheck: 35 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous reviews did; nothing shared. No open pull request drops an id this roadmap cites or cites an id it drops. §7.10.3 is added by #3027, #4856 and #5289, each on its own subject: the second to merge renumbers its addition and its citations, as the description says.

Source independence: changed passages only; the README and `Suggested.lean` have no changed passage, so 0 passages to compare; arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.3 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

## Not verifiable

- Laumon–Moret-Bailly, *Champs algébriques* (2000), Théorème 6.3: a paywalled book, not read; §7.10.3 does not cite it.
- The Stacks tags of §7.10.4 (03I8, 03JX, 03K4, 0EMW, 0BBP, 03ID) were not reopened this round: the text citing them is unchanged since the reviews that read it.
- The prose of the generated `STATUS.md` and `PROGRESS.md` describes Tau Ceti's main at `70fb755`, later than the pin; it was not checked declaration by declaration.

## Source issues

- none

## For the human reviewers

- none
