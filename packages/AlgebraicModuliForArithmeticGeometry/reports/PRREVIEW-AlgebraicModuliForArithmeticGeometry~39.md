# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at 6844336)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `49e29ba`: the folder is unchanged, and this round read the pull request's title and description against the head. Every sentence they give on this folder (the new §§7.10.3–7.10.4, their route and sources, the conflicts with #5289 and #3027) and the shared counts (113 closures, 85 units in 26 suppliers, 51 READMEs and seven Lean files) agree with the head. Accepted with no finding and no small correction; three format notes are carried from the previous review, none blocking, and nothing is left for a human to decide.

## N01 — README.md, §7.6a, line 9333 (untouched text): `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## N02 — README.md, §7.10.3, *Needs:* line (line 9479) and Layer 7 Dependencies (line 9525): the range "§§1.17–1.23 (algebraic stacks, their presentations and descent)" starts one section early

SchemeAndStackFoundations §1.17 is "Categorical and geometric quotients"; algebraic stacks begin at §1.18, and the route of §7.10.3 forms no quotient. "§§1.18–1.23" would match the gloss.

## N03 — The same ModularCurves and GroebnerGeometry sections go by two labels within one unit

The *Needs:* lines and the Layer 1 and Layer 3 Dependencies cite ModularCurves §§0.3, 0.5, 0.6, 0.7, 3.5, 7.4, 8.2 and GroebnerGeometry Layers 2 and 4, while the prose of the same units keeps the former labels ("by ModularCurves §0G" in §1.3, line 435; §0F, §0C and §0E in §3.5; §4C in §5.2; "§§0C, 0E, 0F, 0G, 4C, 7B, 7D, 9D and 9E" in the supplier contract). Nothing is broken: both suppliers keep a table of former labels under which each resolves. The prose could take the new ids when the text is next revised.

## Previous findings

- The previous report had no finding (R-numbered) to account for.
- N01 (line 9333, a namespace cited as a declaration) — not repaired; untouched, carried as N01.
- N02 (the range §§1.17–1.23) — not repaired; lines 9479 and 9525 unchanged, carried as N02.
- N03 (two labels for the same supplier sections) — not repaired; untouched, carried as N03.

## Verified sound

The diff is empty and changes no statement; the row is the statement the description's sentences on this folder describe.

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.3: a `k`-point `x` of a quasi-separated algebraic stack lies under a `k`-point of an affine scheme smooth over it | `𝒳=B(ℤ/2)` over `F_q`, `x` the torsor `P=Spec F_{q²}`; charts: trivial torsor, and `x` itself | Trivial-torsor chart: fibre `Isom(triv,P)=P`, 0 `F_q`-points. Chart `x`: fibre `Aut(P)=ℤ/2`, 2 `F_q`-points. `P×P` under `(a,b)↦(φb,φa)`: 2 fixed pairs | Agrees with the README Checks and with the description ("a `k`-point lies under a `k`-point of an affine scheme smooth over the stack"); none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `49e29ba`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.3 | SchemeAndStackFoundations §0.8 (`quasi_sections`) | yes (on `main`; that folder is unchanged by this pull request) | yes: §0.8 proves `quasi_sections` | untouched since `49e29ba` |
| §7.10.3 | SchemeAndStackFoundations §1.14a (`spaceFppfDescent`) | yes | yes: §1.14a proves `spaceFppfDescent` | untouched |
| §7.10.3 | SchemeAndStackFoundations §§1.6–1.9, §§1.17–1.23 | yes | yes, with §1.17 superfluous (N02) | untouched |
| §7.10.4 | SchemeAndStackFoundations §§1.3, 1.6, 1.7, 1.8, 1.9, 1.12 | yes | yes: étale atlases, presentations, points, fibre products, `QuasiSeparatedSpace`, the two non-scheme examples | untouched |

- **Changed passages.** None: `git diff 49e29ba 6844336` is empty on the folder. Against `main` the folder differs by 66 insertions and 2 deletions, §§7.10.3–7.10.4 with their list entries, as at `49e29ba`.
- **The record.** No layer or item removed, retitled or renumbered against the merge base; `Suggested.lean` unchanged (0 declarations removed, added or restated).
- **The pull request's text.** Title and the full live description read against the head. Title and first paragraph: 113 = 95 citations + 18 consumer statements. The units table has 26 supplier rows and 85 units (counted), with the row "AlgebraicModuliForArithmeticGeometry | §7.10.3, §7.10.4". The pull request changes 51 README files and 7 Lean files in 51 folders, and nothing outside `TauCetiRoadmap/`. The ShimuraVarietiesPartII bullet states §7.10.3 and §7.10.4 as the README does (quasi-separated stack over any field; SchemeAndStackFoundations §0.8 and §1.14a; Decent Algebraic Spaces, Lemma 11.4). The Sources bullet's exception for §7.10.4 holds (the references gain that chapter); the Kisin–Zhou locator of §7.10.3 (Corollary 5.2.7, p. 53) is one the consumer's README gives (ShimuraVarietiesPartII §6.3, "Proof of Corollary 5.2.7, pp. 52–53"). The conflict sentence was recomputed by merging this head with the heads of #5289 (`770c4ff`) and #3027 (`a4a420e`), both open: #5289 conflicts in three hunks of this README (end of Layer 7, the Layer 7 Dependencies, the downstream consumers), #3027 in one (end of Layer 7), as the description says.
- **Changes outside the folder since `49e29ba`.** Six READMEs of the pull request's own folders (ArithmeticLocallySymmetricSpaces, AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, GeometricSatakeAndFusionPartII, ModularityAndLanglandsExtensions, ShimuraData); they add or remove no heading and do not mention this roadmap.
- **Seeded sample.** No sampled target lies in a changed passage (there is none); the README flags no locator as unverified. No source locator was reopened.
- **Cross-roadmap citations resolved:** SchemeAndStackFoundations §§0.8, 1.3, 1.6–1.9, 1.12, 1.14a, 1.17–1.23 on `main`; ShimuraVarietiesPartII §§6.3–6.4 and its supplier contract cite §7.10.3 at this head, and no `gap:rational-stack-presentation` remains in the tree.
- **Library declarations opened at the pin:** none new.
- **Automatic checks and elaboration.** Every check passed. Dependency check: `depcheck: 36 roadmaps, 151 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous review did; nothing shared. No open pull request drops an id this roadmap cites or cites an id it drops. §7.10.3 is added by #3027, #4856 and #5289, each on its own subject: the second to merge renumbers its addition and its citations, as the description says.

Source independence: changed passages only; the folder has no changed passage, so 0 passages to compare; arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.3 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

## Not verifiable

- Laumon–Moret-Bailly, *Champs algébriques* (2000), Théorème 6.3: a paywalled book, not read; §7.10.3 does not cite it.
- The Stacks tags of §7.10.4 (03I8, 03JX, 03K4, 0EMW, 0BBP, 03ID) were not reopened this round: the text citing them is unchanged since the reviews that read it.

## Source issues

- none

## For the human reviewers

- none
