# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `bdfdddf` (0 lines), so this round read the pull request's title and description against the head. Every sentence about this folder agrees with it (the two units §§7.10.4–7.10.5 after `main`'s §7.10.3, 66 insertions and no deletion against `main`), and the earlier remark on the conflict with #3027 is repaired. Accepted with no finding; one small correction to the description (the count of Lean files) and three format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — The description says the pull request changes eleven Lean files; the head changes twelve

The sentence "The pull request changes 51 README files and eleven Lean files" is out by one, so a reader checking the list of `Suggested.lean` changes against it looks for a file that is not missing. Against `main` the head changes 63 files, all in the 51 folders the pull request names: 51 `README.md` and 12 `Suggested.lean` (ArithmeticLocallySymmetricSpaces, AutomorphicSpectralTheoryPartII, CountingBundlesAndHallAlgebrasOfCurves, GeometricSatakeAndFusionPartII, HodgeClassesForJacquetLanglands, IgusaVarietiesAndTorsionConcentrationPartII, PadicLocalLanglandsForGL2QpPartII, QSeriesPartitionsAndMockModularForms, ReductiveGroupsPartII, ReductiveGroupsPartIII, ScholzeFunctorAndModpCohomologyOfTheLubinTateTower, ShimuraVarietiesPartII). "51 README files and twelve Lean files" would be right. None of the twelve is in this folder, whose `Suggested.lean` is `main`'s.

## N01 — README.md, §7.6a, line 9333 (untouched text): `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## N02 — README.md, §7.10.5, *Needs:* line (line 9520) and Layer 7 Dependencies (line 9540): the range "§§1.17–1.23 (algebraic stacks, their presentations and descent)" starts one section early

SchemeAndStackFoundations §1.17 is "Categorical and geometric quotients"; stacks begin at §1.18, and the route of §7.10.5 forms no quotient. "§§1.18–1.23" would match the gloss.

## N03 — The same ModularCurves and GroebnerGeometry sections go by two labels within one unit

The *Needs:* lines and the Layer 1 and Layer 3 Dependencies cite ModularCurves §§0.3, 0.5, 0.6, 0.7, 3.5, 7.4, 8.2 and GroebnerGeometry Layers 2 and 4, while the prose of the same units keeps the former labels ("by ModularCurves §0G" in §1.3, line 447). Both suppliers keep a table of former labels, so nothing is broken; the prose could take the new ids when the text is next revised.

## Previous findings

- The previous report had no finding (R-numbered) to account for.
- C01 (the conflict with #3027 had no stated order) — repaired: the description now reads "the two heads conflict there in one hunk, and the second to merge keeps the three sections in the order §7.10.4, §7.10.5, §7.10.6".
- N01 (line 9333, a namespace cited as a declaration) — not repaired; untouched, carried as N01.
- N02 (the range §§1.17–1.23) — not repaired; untouched, carried as N02.
- N03 (two labels for the same supplier sections) — not repaired; untouched, carried as N03.

## Verified sound

The folder is unchanged since `bdfdddf`, so no statement changed; the rows are the two statements the description cites, with their Checks recomputed.

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.4: every point `x` of a decent algebraic space has an affine étale `(U,u)` with `u` alone over `x` and `κ(x)≅κ(u)` | Folded line `L`, the `ℚ`-point `t²=2`; `𝔸¹_ℚ/ℤ`, generic point | `ℚ[s,s⁻¹]/(s−2)=ℚ`, degree 1; `ℚ[t]/(t²−2)=ℚ(√2)`, degree 2, so the atlas fails and the open subscheme works. `𝔸¹_ℚ/ℤ`: no field monomorphism (Example 6.2) | Holds; description's gloss (Lemma 11.4, same residue field) matches; none |
| §7.10.5: quasi-separated algebraic stack `𝒳` over a field `k`, `x∈𝒳(k)`: affine `Y` smooth over `𝒳` with `y∈Y(k)` over `x` | `B(ℤ/2)` over `F_q`, `x` the nontrivial torsor `P=Spec F_{q²}`, `Γ={1,φ}`; `𝒳=Spec k` | Trivial-torsor chart: fibre `P`, 0 `F_q`-points. `P×P`: 4 `F_{q²}`-points; `(a,b)↦(φa,φb)` fixes 0; `(a,b)↦(φb,φa)` fixes 2 (`a=φb`). `Spec k`: `Y=Spec k` | Holds; description's statement (any field, quasi-separated, smooth over `k` when `𝒳` is) equals the README's; none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `bdfdddf`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.4 | SchemeAndStackFoundations §§1.3, 1.6, 1.7, 1.8, 1.9, 1.12 | yes (§1.7 at line 3038, §1.9 at line 3132 reopened) | yes | supplier untouched by the pull request |
| §7.10.5 | SchemeAndStackFoundations §0.8 (`quasi_sections`) | yes (heading line 699) | yes | unchanged |
| §7.10.5 | SchemeAndStackFoundations §1.14a (`spaceFppfDescent`) | yes (heading line 3438) | yes | unchanged |
| §7.10.5 | SchemeAndStackFoundations §§1.6–1.9, §§1.17–1.23 | yes (§1.17 line 3590, §1.18 line 3708) | yes, with §1.17 superfluous (N02) | unchanged |

- **Changed passages.** None: the folder at this head is identical to `bdfdddf`. Against `main` it differs by 66 insertions and no deletion, all in `README.md`: §§7.10.4–7.10.5 at the end of Layer 7 after `main`'s §7.10.3, one line under each of the Layer 7 Dependencies and the downstream consumers, two reference entries. No layer or item removed, retitled or renumbered; `Suggested.lean` unchanged. The ten files changed outside the folder since `bdfdddf` all lie in folders the pull request names as its own; none is a supplier of §§7.10.4–7.10.5 or cites them.
- **The pull request's text** (the full description as it stands at this head, 65,164 characters). Title: 150 = 129 + 21, as the description's own bullets count. On this folder: the ShimuraVarietiesPartII bullet ("new §7.10.5 at the end of Layer 7", quasi-separated stack over any field, route by SchemeAndStackFoundations §0.8 and §1.14a ending in the new §7.10.4, Lemma 11.4); the list of new units ("§7.10.4, §7.10.5", 27 rows for "27 supplier roadmaps"); the sources sentence (§7.10.4 cites the Decent Algebraic Spaces chapter, which the references gain); the paragraph on `main`'s §7.10.3 and #3027; "No existing statement of a supplier is moved or renumbered" (0 deletions here). All agree with the head. The description opens with no summary block. One sentence fails: C01.
- **Cross-roadmap citations resolved:** ShimuraVarietiesPartII cites this roadmap's §7.10.5 (lines 1180, 1202 and its supplier contract); EnriquesSurfacesAndIntegralNonexistence cites §7.10.3 for Picard flatness, `main`'s unit; no README cites §7.10.4 from outside. SchemeAndStackFoundations is not changed by the pull request.
- **Source locators checked against the text:** none new; the six of `stacks_decent_spaces` stand as read at `bdfdddf` (text identical).
- **Seeded sample.** No sampled target lies in a changed passage; the README flags no locator as unverified.
- **Library declarations opened at the pin:** none this round; no library citation changed.
- **Automatic checks and elaboration.** Every check of the worker passed. Dependency check: `depcheck: 25 roadmaps, 104 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous reviews did; nothing shared. No open pull request drops an id this roadmap cites or cites an id it drops, and no id of this folder has two adders; #3027 conflicts in this README at the end of Layer 7, with the order stated in the description; #5417 merges cleanly.

Source independence: changed passages only; 0 passages changed since `bdfdddf`, where the two units were compared with `stacks_decent_spaces` (6 locators, none shared); arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.5 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

## Not verifiable

- The description's sentences on the other 50 folders, and its counts of units and gap declarations (106 units, 107 and 22 citations), were read only where they bear on this folder; their own reviews check them.
- The trial merge with the head of #3027 was not repeated: that the two heads conflict in this README is taken from the overlap computation at the open heads; the "one hunk" stands as verified at `bdfdddf`.
- Laumon–Moret-Bailly, *Champs algébriques* (2000), Théorème 6.3: a paywalled book, not read; §7.10.5 does not cite it.
- Kisin–Zhou, Corollary 5.2.7, p. 53, was not reopened: the text citing it is unchanged since the reviews that read it.

## Source issues

- none

## For the human reviewers

- none
