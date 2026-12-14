# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at 7ca2867)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `a3c0f35`: the folder is identical to the head the previous review accepted, so this round read the title and the description as they stand now (149 closures, 106 units in 27 suppliers, 51 README files and eight Lean files) against this head. Every sentence that concerns this folder agrees with it, and the counts that can be recomputed from the tree agree too. Accepted with no finding and no small correction; four format notes, three carried from the previous review, none blocking, and nothing is left for a human to decide.

## N01 — README.md, §7.6a, line 9333 (untouched text): `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## N02 — README.md, §7.10.3, *Needs:* line (line 9479) and Layer 7 Dependencies (line 9525): the range "§§1.17–1.23 (algebraic stacks, their presentations and descent)" starts one section early

SchemeAndStackFoundations §1.17 is "Categorical and geometric quotients"; stacks begin at §1.18, and the route of §7.10.3 forms no quotient. "§§1.18–1.23" would match the gloss.

## N03 — The same ModularCurves and GroebnerGeometry sections go by two labels within one unit

The *Needs:* lines and the Layer 1 and Layer 3 Dependencies cite ModularCurves §§0.3, 0.5, 0.6, 0.7, 3.5, 7.4, 8.2 and GroebnerGeometry Layers 2 and 4, while the prose of the same units keeps the former labels ("by ModularCurves §0G" in §1.3, line 447). Both suppliers keep a table of former labels, so nothing is broken; the prose could take the new ids when the text is next revised.

## N04 — §7.10.3 is an id that three open pull requests add to this roadmap

#3027, #4856 and #5289 each add a unit numbered 7.10.3 at the end of Layer 7, on different subjects: the second to merge renumbers its addition and its citations (here ShimuraVarietiesPartII §§6.2–6.3 and its supplier contract, and the downstream-consumers sentence of this README).

## Previous findings

- The previous report had no finding (R-numbered) to account for.
- N01 (line 9333, a namespace cited as a declaration) — not repaired; untouched, carried as N01.
- N02 (the range §§1.17–1.23) — not repaired; lines 9479 and 9525 unchanged, carried as N02.
- N03 (two labels for the same supplier sections) — not repaired; untouched, carried as N03.

## Verified sound

The diff since `a3c0f35` changes no statement; the row is the statement the description's sentences on this folder cite.

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.3: for a quasi-separated algebraic stack `𝒳` over a field `k` and `x∈𝒳(k)`, an affine `Y` smooth over `𝒳` with `y∈Y(k)` over `x` | `B(ℤ/2)` over `F_q`, `x` the nontrivial torsor `P=Spec F_{q²}`; `𝒳=Spec k`; `𝔸¹_ℚ/ℤ` with `k=ℚ(t)` | Trivial-torsor chart: fibre `Isom(triv,P)=P`, 0 `F_q`-points. Chart `x`: fibre `Aut(P)=ℤ/2`, 2 `F_q`-points. `Spec k`: `Y=Spec k`. `𝔸¹_ℚ/ℤ`: atlas `𝔸¹` has the `ℚ(t)`-point | Statement holds; a fixed chart can fail, as the Check says; description's wording (any field, quasi-separated, smooth over `k` when `𝒳` is) equals the README's; none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `a3c0f35`.

No section changed since `a3c0f35`; the cross-roadmap citations of the two sections this pull request adds were resolved again at this head (SchemeAndStackFoundations is identical to `main`'s):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 | SchemeAndStackFoundations §0.8 (`quasi_sections`) | yes (heading line 699, `quasi_sections` line 742) | yes | unchanged |
| §7.10.3 | SchemeAndStackFoundations §1.14a (`spaceFppfDescent`) | yes (line 3438, statement line 3448) | yes | unchanged |
| §7.10.3 | SchemeAndStackFoundations §§1.6–1.9, §§1.17–1.23 | yes | yes, with §1.17 superfluous (N02) | unchanged |
| §7.10.4 | SchemeAndStackFoundations §§1.3, 1.6, 1.7, 1.8, 1.9, 1.12 | yes (§1.7 at line 3038) | yes | unchanged |

- **Changed passages.** `git diff a3c0f35 7ca2867` on the folder is empty. Against `main` the folder differs by 66 insertions and 2 deletions in `README.md`: §§7.10.3–7.10.4, one sentence each in the Layer 7 Dependencies and the downstream consumers, two reference entries. No layer or item removed, retitled or renumbered against the merge base (`66d1f26`); `Suggested.lean`: 0 declarations removed, added or restated.
- **The pull request's text.** Title: 149 = 128 citations + 21 consumer statements, as the description's own bullets add up. "51 README files and eight Lean files": the tree has 51 changed `README.md` and 8 changed `Suggested.lean` in 51 folders, nothing outside `TauCetiRoadmap/`. The ShimuraVarietiesPartII bullet on this folder (new §7.10.3 at the end of Layer 7, any field, quasi-separated, route through SchemeAndStackFoundations §§0.8 and 1.14a ending in the new §7.10.4, Stacks Lemma 11.4, §1.7 of the supplier defining points) agrees with the README sentence by sentence. It states that the roadmap is revised and what is added; no section, headline or declaration is removed and no supplier of this roadmap is added or dropped, so nothing is left unstated.
- **Source locators checked against the text:** 6, all in `stacks_decent_spaces`: Lemma 5.1 (03JX, line 427), Definition 6.1 (03I8, line 567), Example 6.2 (03ID, line 587), Lemma 11.1 (03K4, line 1214), Definition 11.2 (0EMW, line 1225), Lemma 11.4 (0BBP, line 1251); each tag stands at the number the README gives.
- **Seeded sample.** No sampled target lies in a changed passage (there is none); the README flags no locator as unverified.
- **Cross-roadmap citations resolved:** the four rows above; ShimuraVarietiesPartII cites §7.10.3 at its lines 1180, 1202 and 1460, and no `gap:rational-stack-presentation` remains in the tree.
- **Library declarations opened at the pin:** none this round; no statement or library citation changed.
- **Changes outside the folder.** Against `main`, only the 50 other folders the pull request names as its own.
- **Automatic checks and elaboration.** Every check passed. Dependency check: `depcheck: 29 roadmaps, 124 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous reviews did; nothing shared. No open pull request drops an id this roadmap cites or cites an id it drops; the shared new id is N04.

Source independence: changed passages only; the folder has no changed passage since `a3c0f35`, so 0 passages to compare; arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.3 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

## Not verifiable

- The description beyond the point where the quoted text is cut (the end of the ArithmeticLocallySymmetricSpaces paragraph, the table of units, any sentence on conflicts with #3027 and #5289) was not read this round; "106 new units in 27 supplier roadmaps" was therefore not recounted.
- Laumon–Moret-Bailly, *Champs algébriques* (2000), Théorème 6.3: a paywalled book, not read; §7.10.3 does not cite it.
- Kisin–Zhou, Corollary 5.2.7, p. 53, was not reopened: the text citing it is unchanged since the reviews that read it.

## Source issues

- none

## For the human reviewers

- none
