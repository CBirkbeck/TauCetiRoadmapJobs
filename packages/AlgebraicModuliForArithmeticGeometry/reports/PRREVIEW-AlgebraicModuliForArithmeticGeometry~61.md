# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at e8feaff)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `07d4593`: the folder is byte for byte what the previous review accepted (66 inserted README lines against `main`, §§7.10.4–7.10.5 with their list sentences and two reference entries; `Suggested.lean` untouched), and this round read the pull request's title and description against it. Every sentence of the description that bears on this folder agrees with the head. No finding and no small correction; two format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## N01 — README.md, §7.10.5, *Needs:* line (line 9525) and Layer 7 Dependencies (line 9545): the range "§§1.17–1.23 (algebraic stacks, their presentations and descent)" starts one section early

SchemeAndStackFoundations §1.17 is "Categorical and geometric quotients"; stacks begin at §1.18, and the route of §7.10.5 forms no quotient. "§§1.18–1.23" would match the gloss.

## N02 — Some ModularCurves and GroebnerGeometry sections still go by two labels

The supplier contracts keep "(§0G)" for the relative Grassmannian (line 10372) where the layers write ModularCurves §0.7, and keep GroebnerGeometry "G4" (line 10385) beside "Layers 2 and 4". Both suppliers keep a table of former labels, so nothing is broken; this is `main`'s text and could take the new ids when it is next revised.

## Previous findings

- The previous report had no finding (R-numbered) to account for.
- C01 (the description named #3027 only for the conflict at §7.10.6) — repaired in the description as it is live: "#3027 and #6706 (relative Picard representability) each add the same section at the same place as §7.10.6; each of their heads conflicts with this head there in one hunk".
- N01 (the range §§1.17–1.23) — not repaired; untouched, carried as N01.
- N02 (two labels for the same supplier sections) — not repaired; untouched, carried as N02.

## Verified sound

The folder's diff since `07d4593` is empty and changes no statement; the row is the statement the description's sentences on this folder describe.

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.5: a `k`-point of a quasi-separated algebraic stack lifts to a `k`-point of an affine smooth chart (description: "a `k`-point lies under a `k`-point of an affine scheme smooth over the stack") | `𝒳=B(ℤ/2)` over `ℝ`, `x` the torsor `P=Spec ℂ`; `V=Spec ℝ` trivial chart; `𝒳=Spec k` | Fibre of `V` over `x`: `P`, `P(ℝ)=∅`. `(V×V)_x=P×P`: 4 `ℂ`-points; `(a,b)↦(cb,ca)` fixes 2, `(a,b)↦(ca,cb)` fixes 0. `Spec k`: `Y=Spec k` | Holds; the description's sentence states the same hypotheses and conclusion as the README; none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `07d4593`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.4 | SchemeAndStackFoundations §§1.3, 1.6, 1.7, 1.8, 1.9, 1.12 | yes (headings at lines 2902, 3024, 3038, 3064, 3132, 3325) | yes | supplier's folder not changed by this pull request; no changed section this round |
| §7.10.5 | SchemeAndStackFoundations §0.8, §1.14a, §§1.6–1.9, §§1.17–1.23 | yes (lines 699, 3439, 3024–3132, 3591–4154) | yes, with §1.17 superfluous (N01) | as above |

- **Changed passages.** `git diff 07d4593 e8feaff` on the folder is empty; against `origin/main` the folder differs by 66 inserted README lines and nothing else. No layer or item removed, retitled or renumbered. The files changed outside the folder since `07d4593` (BorelRegulators, ExcursionOperatorsAndSpectralActionPartII) are roadmap folders of this pull request with reviews of their own; neither cites §§7.10.4–7.10.5.
- **The pull request's text** (the quoted description, to its cut). Checked against the head: "gap rational-stack-presentation, declared on AlgebraicModuliForArithmeticGeometry Layer 4 for stacks of finite type over `F_q`" (so on `main`, ShimuraVarietiesPartII lines 1168, 1190, 1452); "becomes a citation of that roadmap's new §7.10.5 at the end of Layer 7" (head, ShimuraVarietiesPartII lines 1180, 1202, 1460; §7.10.5 is the last unit before Layer 7's Examples); the statement and route sentences (quasi-separated stack over any field, §0.8, §1.14a, ending with §7.10.4, Lemma 11.4) match README lines 9503–9525; "SchemeAndStackFoundations … does not state it": no occurrence of "decent" in that README; "AlgebraicModuliForArithmeticGeometry is no longer its supplier" of QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups: `main` has a contract subsection and two gap citations, the head has neither and names this roadmap once, in prose, as the natural place of its own §5.11; "No existing statement of a supplier is moved or renumbered": 0 deletions here; "51 README files and fifteen Lean files": 51 and 15 counted at this head.
- **Seeded sample.** No sampled target falls in a changed passage (there is none). The README flags no locator as unverified.
- **Cross-roadmap citations resolved:** 2 rows above; ShimuraVarietiesPartII cites §7.10.5 at three places, with hypotheses (locally of finite type over `k`) inside those of §7.10.5.
- **Overlaps.** No id cited here is dropped by an open pull request, none this pull request drops, and none of the ids two pull requests add lies in this folder. #5417 merges cleanly; #3027 and #6706 conflict in this README at the end of Layer 7, which the live description states with the resulting order.
- **Automatic checks and elaboration.** Every check of the worker passed. Dependency check: `depcheck: 42 roadmaps, 139 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous reviews did; nothing shared.

Source independence: changed passages only; there are none since `07d4593`, where the two new units stood compared with `stacks_decent_spaces` (6 locators, none shared); arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.5 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

Scope: mainstream mathematics — the pull request adds two units of algebraic geometry to a roadmap on main: §7.10.4 is Stacks Project, Decent Algebraic Spaces, Lemmas 5.1, 11.1, 11.4 (read in the cached chapter); §7.10.5 is the chart step of Kisin–Zhou, arXiv 2103.09945 (preprint; journal not verified). No cited source is the pull request author's.

## Not verifiable

- The description after the cut of its quoted text was not part of this check. The live pull request has since moved to a later head, with a title and description revised for it (186 gaps where the quoted text says 183); the sentences on this folder are the same in both.
- The description's sentences on the other 50 folders and its counts (183 = 136 + 47, 106 units in 27 suppliers) were read only where they bear on this folder; their own reviews check them.
- Laumon–Moret-Bailly, *Champs algébriques* (Springer, 2000), Théorème 6.3: a paywalled book, not read; §7.10.5 does not cite it.
- Kisin–Zhou, Corollary 5.2.7, p. 53, and the Stacks locators of §7.10.4 were not reopened: the text citing them is unchanged since the reviews that read them.

## Source issues

- none

## For the human reviewers

- none
