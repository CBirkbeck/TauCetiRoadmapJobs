# Review of AlgebraicModuliForArithmeticGeometry (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 79 lines changed since `94f6fb5`: `main` was merged in with its own §7.10.3 (flatness of the Picard space), and this pull request's two units now follow it as §7.10.4 (étale neighbourhoods of points of decent algebraic spaces) and §7.10.5 (smooth charts through rational points), with their text unchanged and every citation of them moved to the new numbers. Accepted with no finding; one small correction to the description (the conflict with #3027 has no stated order) and three format notes carried from the previous review, none blocking. Nothing is left for a human to decide.

## C01 — The description says where #3027 adds its section but not that the two heads conflict there, nor which is rebased

The conflicts paragraph on this folder ends "#3027 (relative Picard representability) adds its section at the same place as §7.10.6." A trial merge of this head with the head of #3027 (`bc61eb1`) conflicts in this README in one hunk, at the end of Layer 7: #3027 puts its §7.10.6 directly after §7.10.3, where this head puts §§7.10.4–7.10.5. For the other READMEs shared with #3027 the description says which pull request is rebased; here a reader cannot tell. A sentence such as "the two heads conflict there in one hunk; the second to merge keeps the three sections in the order §7.10.4, §7.10.5, §7.10.6" would settle it. No id is shared any more, so no citation changes either way.

## N01 — README.md, §7.6a, line 9333 (untouched text): `AlgebraicGeometry.Scheme.Pullback` is a namespace, not a declaration

At the pin it is the namespace opened in `Mathlib/AlgebraicGeometry/PullbackCarrier.lean`. "Mathlib's fibre products of schemes (`Mathlib/AlgebraicGeometry/Pullbacks.lean`)" would say what is used.

## N02 — README.md, §7.10.5, *Needs:* line (line 9520) and Layer 7 Dependencies (line 9540): the range "§§1.17–1.23 (algebraic stacks, their presentations and descent)" starts one section early

SchemeAndStackFoundations §1.17 is "Categorical and geometric quotients"; stacks begin at §1.18, and the route of §7.10.5 forms no quotient. "§§1.18–1.23" would match the gloss.

## N03 — The same ModularCurves and GroebnerGeometry sections go by two labels within one unit

The *Needs:* lines and the Layer 1 and Layer 3 Dependencies cite ModularCurves §§0.3, 0.5, 0.6, 0.7, 3.5, 7.4, 8.2 and GroebnerGeometry Layers 2 and 4, while the prose of the same units keeps the former labels ("by ModularCurves §0G" in §1.3, line 447). Both suppliers keep a table of former labels, so nothing is broken; the prose could take the new ids when the text is next revised.

## Previous findings

- The previous report had no finding (R-numbered) to account for.
- N01 (line 9333, a namespace cited as a declaration) — not repaired; untouched, carried as N01.
- N02 (the range §§1.17–1.23) — not repaired; now at lines 9520 and 9540, carried as N02.
- N03 (two labels for the same supplier sections) — not repaired; untouched, carried as N03.
- N04 (three adders of §7.10.3) — repaired: `main`'s §7.10.3 stands, this head's units are §§7.10.4–7.10.5, the head of #3027 numbers its unit §7.10.6, and the description says so. What remains is C01.

## Verified sound

The diff since `94f6fb5` changes the numbers of two statements and none of their text; both have a row.

| Statement | Instances tried | Values computed | Result; change |
| --- | --- | --- | --- |
| §7.10.4: every point `x` of a decent algebraic space has an affine étale `(U,u)` with `u` alone over `x` and `κ(x)≅κ(u)` | Folded line `L`, the `ℚ`-point `t²=2`; `𝔸¹_ℚ/ℤ`, generic point | With `s=t²`: residue field of `s=2` in `Spec ℚ[s,s⁻¹]` is `ℚ`, degree 1; preimage in `𝔸¹_ℚ` is `t²=2`, residue field `ℚ(√2)`, degree 2. `𝔸¹_ℚ/ℤ`: no monomorphism from a field (Example 6.2) | Holds; both Checks true; text identical to `94f6fb5`; none |
| §7.10.5: for a quasi-separated algebraic stack `𝒳` over a field `k` and `x∈𝒳(k)`, an affine `Y` smooth over `𝒳` with `y∈Y(k)` over `x` | `B(ℤ/2)` over `F_q`, `x` the nontrivial torsor `P=Spec F_{q²}`, `Γ={1,φ}`; `𝒳=Spec k` | Fibre of the trivial-torsor chart over `x`: `P`, 0 `F_q`-points. `P×P`: 4 `F_{q²}`-points; `(a,b)↦(φa,φb)` fixes 0; `(a,b)↦(φb,φa)` fixes 2. `Spec k`: `Y=Spec k` | Holds; both Checks true; its "§7.10.4" (route and *Needs:*) is the decent-space unit, now before it; none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `94f6fb5`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §7.10.4 | SchemeAndStackFoundations §§1.3, 1.6, 1.7, 1.8, 1.9, 1.12 | yes (headings at lines 2902, 3024, 3038, 3064, 3132, 3324) | yes | supplier untouched by the pull request |
| §7.10.5 | SchemeAndStackFoundations §0.8 (`quasi_sections`) | yes (heading line 699, name line 742) | yes | unchanged |
| §7.10.5 | SchemeAndStackFoundations §1.14a (`spaceFppfDescent`) | yes (heading line 3438, name line 3448) | yes | unchanged |
| §7.10.5 | SchemeAndStackFoundations §§1.6–1.9, §§1.17–1.23 | yes | yes, with §1.17 superfluous (N02) | unchanged |
| §7.10.3 | SchemeAndStackFoundations §1.14a (Artin's bootstrap), §4.1 (lifting through a smooth morphism), §4.4 (hulls) | yes (headings at lines 3438, 7117, 7295) | yes: `artinBootstrap`; `smooth_lifting_torsor` and the lifting criterion; `IsHull` with Schlessinger's theorem | `main`'s unit, carried by the merge; supplier untouched by the pull request |
| §7.10.3 | DeformationAndDerivedPatchingAlgebra §1.10 (faithfully flat local extension with prescribed residue field), §2.5 (relations of a hull bounded by a complete obstruction space), §3.3 (flat quotient by a fibre nonzerodivisor) | yes (headings at lines 194, 423, 564) | yes: §1.10 gives the extension for every `K/k`; §2.5 gives `r ≤ dim V`; §3.3 Targets state that a fibre nonzerodivisor lifts with `A`-flat quotient | `main`'s unit, carried by the merge; supplier untouched by the pull request |
| §7.10.3 | AdicSpacesPartIII R2.1 (*adic-local-flatness-criterion*) | yes (heading line 3256, statement line 3466) | yes: flatness of `M` from flatness of every `M/I^n M`, with no Noetherian hypothesis | `main`'s unit, carried by the merge; supplier untouched by the pull request |

- **Changed passages.** Against `94f6fb5` the folder changes by 48 insertions and 31 deletions, all in `README.md`: `main`'s §7.10.3 with its entries (Layer 7 Dependencies, downstream consumers, supplier contracts, the Ekedahl–Hyland–Shepherd-Barron reference) arrives through the merge and is `main`'s text line for line; the decent-space unit keeps the number 7.10.4 and moves before the smooth-chart unit, which becomes 7.10.5; the Dependencies sentence reads "§§7.10.4–7.10.5 also use …" and the consumers sentence names §7.10.5. Against `main` the folder differs by 66 insertions and no deletion: the two units at the end of Layer 7 after `main`'s last unit, one line under each of the Layer 7 Dependencies and the downstream consumers, two reference entries. `main`'s README uses neither id elsewhere (its one match is "Lemma 17.10.4" of the Stacks project). No layer or item removed, retitled or renumbered against the merge base (`72435ad`); `Suggested.lean` unchanged.
- **`main`'s §7.10.3** is not part of this pull request's change: its statement was not reviewed here, but its supplier citations were resolved (the three rows above); nothing in §§7.10.4–7.10.5 cites it.
- **Citations of the renumbered units.** ShimuraVarietiesPartII cites AlgebraicModuliForArithmeticGeometry §7.10.5 at its lines 1180, 1202 and 1460 (supplier contract); no README of the tree or of an open head cites §7.10.3 or §7.10.4 of this roadmap for the smooth charts; EnriquesSurfacesAndIntegralNonexistence cites §7.10.3 for Picard flatness, which is what that number now states.
- **The pull request's text** (the live description, read at the pull request's current head `1296292`, which changes neither this folder nor ShimuraVarietiesPartII against `bdfdddf`). The ShimuraVarietiesPartII bullet names "§7.10.5 at the end of Layer 7" with the route ending in "the new §7.10.4"; the list of new units has "AlgebraicModuliForArithmeticGeometry: §7.10.4, §7.10.5" (27 rows; title 149 = 128 + 21); the Sources bullet names §7.10.4 for the Stacks chapter; the paragraph on this folder (main's §7.10.3 stands, the units follow as §§7.10.4–7.10.5, both sentences kept, citations name §7.10.5) agrees with the head; its last sentence is C01. 59 files changed against `main`, 51 `README.md` and 8 `Suggested.lean`, all in the 51 folders the pull request names as its own.
- **Source locators checked against the text:** 6 of `stacks_decent_spaces`, reopened: Lemma 5.1 (03JX) line 427, p. 9; Definition 6.1 (03I8) line 567, p. 12; Example 6.2 (03ID) line 587, p. 13; Lemma 11.1 (03K4) line 1214 and Definition 11.2 (0EMW) line 1225, p. 26; Lemma 11.4 (0BBP) line 1251, p. 27. All as cited.
- **Seeded sample.** No sampled target lies in a changed passage; the README flags no locator as unverified.
- **Library declarations opened at the pin:** none this round; no library citation changed.
- **Automatic checks and elaboration.** Every check of the worker passed. Dependency check: `depcheck: 24 roadmaps, 104 edges, 0 problem(s)`, no UPWARD or CYCLE line. `Suggested.lean` elaborates with five `sorry` warnings (lines 48, 73, 87, 119, 131) and nothing else.

Overlap check: read SchemeAndStackFoundations, FunctorOfPoints, FunctionFieldArithmeticPartII and ResolutionOfSingularitiesCharacteristicZero as the previous reviews did; nothing shared. No open pull request drops an id this roadmap cites or cites an id it drops, and no id of this folder has two adders; #3027 conflicts in this README in one hunk (C01), #5417 merges cleanly.

Source independence: changed passages only; the two units' text is identical to `94f6fb5`, where it was compared with `stacks_decent_spaces` (6 locators, none shared); 0 new passages; arrangement not compared, since no layer is added, removed or reordered.

Research link: §7.10.5 is the rational-point form of the Laumon–Moret-Bailly chart theorem that Kisin and Zhou (arXiv 2103.09945, Corollary 5.2.7) use to build curves over `F_q` through points of Shimura varieties for ℓ-independence of Frobenius conjugacy classes, planned in ShimuraVarietiesPartII §6.3; rests on the README and the Kisin–Zhou text read.

## Not verifiable

- The description's sentences on the other 50 folders were read only where they bear on this one; their own reviews check them.
- Laumon–Moret-Bailly, *Champs algébriques* (2000), Théorème 6.3: a paywalled book, not read; §7.10.5 does not cite it.
- Kisin–Zhou, Corollary 5.2.7, p. 53, was not reopened: the text citing it is unchanged since the reviews that read it.

## Source issues

- none

## For the human reviewers

- none
