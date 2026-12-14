# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at 94f6fb5)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `7ca2867`: the folder is identical to the head the previous review accepted, so this round read the title and the description as they stand now against this head. Every sentence that concerns this folder agrees with it, including the list of new units (106 in 27 suppliers, recounted) and the paragraph on the conflicts with #3027 and #5289. Accepted with no finding and no small correction; four format notes, all carried from the previous review, none blocking, and nothing is left for a human to decide.

## N01 — README.md, §7.6a, line 9333 (untouched text): `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## N02 — README.md, §7.10.3, *Needs:* line (line 9479) and Layer 7 Dependencies (line 9525): the range "§§1.17–1.23 (algebraic stacks, their presentations and descent)" starts one section early

SchemeAndStackFoundations §1.17 is "Categorical and geometric quotients"; stacks begin at §1.18, and the route of §7.10.3 forms no quotient. "§§1.18–1.23" would match the gloss.

## N03 — The same ModularCurves and GroebnerGeometry sections go by two labels within one unit

The *Needs:* lines and the Layer 1 and Layer 3 Dependencies cite ModularCurves §§0.3, 0.5, 0.6, 0.7, 3.5, 7.4, 8.2 and GroebnerGeometry Layers 2 and 4, while the prose of the same units keeps the former labels ("by ModularCurves §0G" in §1.3, line 447). Both suppliers keep a table of former labels, so nothing is broken; the prose could take the new ids when the text is next revised.

## N04 — §7.10.3 is an id that three open pull requests add to this roadmap

#3027, #4856 and #5289 each add a unit numbered 7.10.3 at the end of Layer 7, on different subjects: the second to merge renumbers its addition and its citations (here ShimuraVarietiesPartII §§6.2–6.3 and its supplier contract, and the downstream-consumers sentence of this README). The description now says so.

## Previous findings

- The previous report had no finding (R-numbered) to account for.
- N01 (line 9333, a namespace cited as a declaration) — not repaired; untouched, carried as N01.
- N02 (the range §§1.17–1.23) — not repaired; lines 9479 and 9525 unchanged, carried as N02.
- N03 (two labels for the same supplier sections) — not repaired; untouched, carried as N03.
- N04 (three adders of §7.10.3) — stands; the heads of #3027 and #5289 still add their own §7.10.3, carried as N04.

## Verified sound

The diff since `7ca2867` changes no statement of this folder; the row is the statement the description's sentences on this folder cite.

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.3: for a quasi-separated algebraic stack `𝒳` over a field `k` and `x∈𝒳(k)`, an affine `Y` smooth over `𝒳` with `y∈Y(k)` over `x` | `B(ℤ/2)` over `F_q`, `x` the nontrivial torsor `P=Spec F_{q²}`, `V` the trivial-torsor chart, `Γ={1,φ}`; `𝒳=Spec k` | Fibre of `V` over `x`: `P`, 0 `F_q`-points. `P×P`: 4 `F_{q²}`-points; `(a,b)↦(φa,φb)` fixes 0; `(a,b)↦(φb,φa)` fixes 2. `Spec k`: `Y=Spec k` | Holds; both Checks true; the description's wording (any field, quasi-separated, smooth over `k` when `𝒳` is) equals the README's; none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `7ca2867`.

No section of this folder changed since `7ca2867`; the cross-roadmap citations of the two sections this pull request adds were resolved again at this head (SchemeAndStackFoundations is untouched by the pull request and unchanged on `main` since the merge base):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 | SchemeAndStackFoundations §0.8 (`quasi_sections`) | yes (heading line 699) | yes | unchanged |
| §7.10.3 | SchemeAndStackFoundations §1.14a (`spaceFppfDescent`) | yes (line 3438) | yes | unchanged |
| §7.10.3 | SchemeAndStackFoundations §§1.6–1.9, §§1.17–1.23 | yes | yes, with §1.17 superfluous (N02) | unchanged |
| §7.10.4 | SchemeAndStackFoundations §§1.3, 1.6, 1.7, 1.8, 1.9, 1.12 | yes (§1.7 at line 3038) | yes | unchanged |

- **Changed passages.** `git diff 7ca2867 94f6fb5` on the folder is empty; the two commits since change only `TauCetiRoadmap/AutomorphicSpectralTheory/README.md` and `TauCetiRoadmap/GanGrossPrasadUnitaryGroups/README.md`, both folders of this pull request with reviews of their own. Against `main` the folder differs by 66 insertions and 2 deletions in `README.md` (§§7.10.3–7.10.4, one sentence each in the Layer 7 Dependencies and the downstream consumers, two reference entries); no layer or item removed, retitled or renumbered against the merge base (`66d1f26`); `Suggested.lean`: 0 declarations removed, added or restated. `main`'s copy of the folder is unchanged since the merge base.
- **The pull request's text.** Title: 149 = 128 citations + 21 consumer statements, as the description's bullets add up. "51 README files and eight Lean files": 59 files changed, 51 `README.md` and 8 `Suggested.lean` in 51 folders, nothing outside `TauCetiRoadmap/`. "106 new units in 27 supplier roadmaps": the description's list of new units has 27 rows and 106 ids, with "AlgebraicModuliForArithmeticGeometry: §7.10.3, §7.10.4" among them. The ShimuraVarietiesPartII bullet on this folder (the gap declared on Layer 4 for stacks of finite type over `F_q`, as `main`'s ShimuraVarietiesPartII lines 1168, 1190 and 1452 have it; the new §7.10.3 at the end of Layer 7, any field, quasi-separated; the route through SchemeAndStackFoundations §§0.8 and 1.14a ending in the new §7.10.4; Stacks Lemma 11.4; §1.7 of the supplier defining points) agrees with the README sentence by sentence. The Sources bullet (§7.10.4 cites the Stacks Project chapter Decent Algebraic Spaces, which the references gain) agrees with the head. The conflicts paragraph agrees with a trial merge of each head: #3027 (`a51df65`, its §7.10.3 on relative representability of Picard sheaves) conflicts in this README in one hunk, at the end of Layer 7; #5289 (`a5f76ee`, its §7.10.3 on flatness of the Picard space) in three, at the end of Layer 7, in the Layer 7 Dependencies and in the downstream consumers. No section, headline or declaration of this roadmap is removed and no supplier of it is added or dropped, so nothing is left unstated.
- **Source locators checked against the text:** none reopened this round; the six of `stacks_decent_spaces` (Lemmas 5.1, 11.1, 11.4, Definitions 6.1, 11.2, Example 6.2) stand as checked on the same text in the previous review.
- **Seeded sample.** No sampled target lies in a changed passage (there is none); the README flags no locator as unverified.
- **Cross-roadmap citations resolved:** the four rows above; ShimuraVarietiesPartII cites §7.10.3 at its lines 1180, 1202 and in its supplier contract, GanGrossPrasadUnitaryGroups declares no `gap:` token, and no `gap:rational-stack-presentation` remains in the tree.
- **Library declarations opened at the pin:** none this round; no statement or library citation of the folder changed.
- **Changes outside the folder.** Against `main`, only the 50 other folders the pull request names as its own.
- **Automatic checks and elaboration.** Every check passed. Dependency check: `depcheck: 24 roadmaps, 103 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous reviews did; nothing shared. No open pull request drops an id this roadmap cites or cites an id it drops; the shared new id is N04.

Source independence: changed passages only; the folder has no changed passage since `7ca2867`, so 0 passages to compare; arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.3 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

## Not verifiable

- The description's sentences on the other 50 folders were read only where they bear on this one; their own reviews check them.
- Laumon–Moret-Bailly, *Champs algébriques* (2000), Théorème 6.3: a paywalled book, not read; §7.10.3 does not cite it.
- Kisin–Zhou, Corollary 5.2.7, p. 53, was not reopened: the text citing it is unchanged since the reviews that read it.

## Source issues

- none

## For the human reviewers

- none
