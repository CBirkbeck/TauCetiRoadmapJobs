# Review of AlgebraicWeakFactorizationSystems (pull request #7683 at ced9f0a)

**Verdict:** needs changes

**Summary.** An incremental re-review of the 149 lines changed since `39f634f`. The previous finding is repaired (§2.1.1 and §7.2.2 are back on the statements they name on `main`, and every citation follows), and so are the four small corrections; the mathematics of the changed passages is sound. One new finding blocks: the same commit emptied `Suggested.lean` to a zero-byte file, so the three Lean declarations this roadmap takes over are now stated in neither roadmap, although the README still points at them and the headline of §7.4.1 is statable against Mathlib alone. There is one small correction (the description) and no format note; nothing new is left for a human to decide.

## R01 (P2) — `Suggested.lean` is empty: the three declarations the roadmap takes over, and its module docstring, are stated nowhere

The README sends a reader to this file three times: §2.1.2 (line 225, "in `Suggested.lean`, `AlgebraicWFS L R`"), §2.1.4 (line 251, `AlgebraicWFS.IsAccessible`) and §7.4.1 (line 836, "The first two clauses are `isAccessibleWFS_iff_exists_algebraicWFS` in `Suggested.lean`"). At this head `TauCetiRoadmap/AlgebraicWeakFactorizationSystems/Suggested.lean` has zero bytes, and `TauCetiRoadmap/ModelCategoryTheory/WeakFactorizationSystems/Suggested.lean` no longer declares the three either (its docstring still says that this roadmap's file "imports this file"). So the acceptance test of the roadmap states nothing, the transfer the human reviewers accepted (the three declarations leave the supplier and are stated here) is only half done, and the file also lost the docstring that says which headlines (the Beck theorem §3.2.2, §6.2.3, §7.2.3, §7.3.1, §7.3.3) are not statable at the pins and what each lacks.

The headline is statable without importing another roadmap's module. I put the five small definitions the previous header imported (`IsAccessibleWFS`, `lFun`, `rFun`, `copoint`, `point`, with their bodies as the supplier's file has them) into the namespace `TauCetiRoadmap.AlgebraicWeakFactorizationSystems`, followed by `AlgebraicWFS`, `AlgebraicWFS.IsAccessible` and `isAccessibleWFS_iff_exists_algebraicWFS` exactly as the previous head had them, under `import Mathlib` alone: the file elaborates, with `sorry` in the theorem its only warning.

The smallest repair restores the file of the previous head with two changes: the header imports Mathlib modules instead of the supplier's `Suggested.lean`, and the five definitions are restated in this file's namespace, each docstring saying that it is the definition of WeakFactorizationSystems §3.1.1 (or §3.2.1) restated so that the headline can be written. The docstring's section numbers follow this head: the definition is README §2.1.2 and the liftings along adjoints README §7.2.3.

## C01 — The description says the Lean file takes three declarations and imports the supplier's file; at this head it is empty

"Its Suggested.lean takes AlgebraicWFS, AlgebraicWFS.IsAccessible and isAccessibleWFS_iff_exists_algebraicWFS and imports the supplier's file." Neither half holds at this head. After the repair of R01 the sentence would read: "Its Suggested.lean states AlgebraicWFS, AlgebraicWFS.IsAccessible and isAccessibleWFS_iff_exists_algebraicWFS, with the definitions of WeakFactorizationSystems §3.1.1 and §3.2.1 restated in its own namespace." The section numbers in the description agree with the head.

## Previous findings

- R01 — repaired: line 231 "**2.1.1.** Prove: for an AWFS, the comonad `L` is over the domain", line 772 "**7.2.2.** Prove: for `D` locally presentable, an accessible monad `T`"; the definition is §2.1.2, the adjoint lifting §7.2.3; all citations follow.
- C01 — repaired: §2.1.3 cites "BG, §2.6; GKR, Lemma 3.3, p. 11"; §7.2.3 cites "GKR, Prop. 3.9, p. 13".
- C02 — repaired: §7.4.2 now says "two such operations compose by lifting first against `f` and then against `g`, as in the composite of §3.1.2", with "Prop. 4.2, p. 16".
- C03 — repaired: the needs line of §7.2.3 lists AccessibleLimits §5.1.3; that of §7.4.2 lists §2.1.3, §3.1.2 and WeakFactorizationSystems §3.3.1.
- C04 — repaired: the two old heading anchors stand as lines before `### 2.1` and `### 7.2`.
- N01 — repaired, with a new problem: the import of the supplier's `Suggested.lean` is gone because the whole file is; written again as R01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §2.1.1 and §7.2.2 against `main` | The label's text at the merge base and at the head | §2.1.1: same five lines, needs line now "§1.2.1, §2.1.2". §7.2.2: same statement; source note now ends "follow from §7.2.3". | Ids keep their subjects | none |
| Citations of the renumbered labels | Every `§2.1.1`, `§2.1.2`, `§7.2.2`, `§7.2.3` in the README | §3.1.2 needs §2.1.1 (the `L`, `R` theorem, as before); lines 80, 237, 248, 253, 263, 446 cite the definition §2.1.2; lines 782–879 cite §7.2.3. | All point at the intended statement; no cycle | none |
| §7.4.2, composition of cloven left maps | Identity factorization `f = 𝟙 ≫ f`; order of the two liftings | Cloven left structure on `f`: `f⁻¹`. Composite on `g ∘ f`: `u ↦ u f⁻¹ g⁻¹ = u (g f)⁻¹`. Lifting against `g` first has no map out of `B`. | Agrees with GKR Prop. 4.2; order forced | none |
| §2.1.3 locator | GKR Lemma 3.3 at its printed page | Lemma 3.3 stands on the page headed 11. | Right | none |
| §7.2.3 locator and needs | GKR Prop. 3.9 at its printed page; AccessibleLimits §5.1.3 | Prop. 3.9 on p. 13. §5.1.3: forgetful functors are isofibrations, create limits (algebras) and colimits (coalgebras). | Right; states what the route uses | none |
| `isAccessibleWFS_iff_exists_algebraicWFS` (§7.4.1) | Test file: five definitions restated, the three declarations, `import Mathlib` only | Elaborates; one warning, `sorry` in the theorem. At the head the file has 0 bytes, 0 declarations. | Statable and absent | R01 |

The rows of the previous review for untouched statements stand as in that review, of `39f634f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1.2 | WeakFactorizationSystems §3.1.1 | yes | yes | `Lfun`, `Rfun`, copoint, point |
| §2.1.3 | WeakFactorizationSystems §3.1.2 | yes | yes | Realization criterion by (co)algebra structures |
| §7.2.3 | AccessibleLimits §§3.2.2, 5.1.3, 6.1.1, 7.1.2, 7.1.3 | yes | yes | Strict against pseudopullback; creation of limits and colimits; accessibility; adjoint functor theorems; complete iff cocomplete |
| §7.2.2 | AccessibleLimits §§5.1.3, 6.1.1, 7.1.3, 7.1.4 | yes | yes | Unchanged but for its number |
| §7.4.2 | WeakFactorizationSystems §§3.3.1, 3.3.2, 4.2.3 | yes | yes | Categories of cloven maps; images of their forgetful functors; lifted systems. The composition law is now stated in §7.4.2 itself |

- Source locators checked against the text: GKR Lemma 3.3 (p. 11), Prop. 3.9 (p. 13), Prop. 4.2 with its proof (pp. 16–17), arXiv v1; BG §2.6 as read for the previous review.
- Cross-roadmap citations resolved at this head: 13, in the five rows above; all found.
- Lean: `Suggested.lean` elaborates trivially (an empty file, no warning); the test statement of R01 elaborates with `sorry` its only warning. No padding probe: there is no declaration.
- Dependency check: `depcheck: 88 roadmaps, 366 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9283149f72fa (CYCLE, UNRESOLVED and HELD block)`. Sign check of the needs lines: 0 problems.
- Record against `main`: eight layers, none removed or retitled; §2.1.1 and §7.2.2 keep their statements. Fingerprint record: the 95 units of this folder are recorded as strengthened and read so; none is called editorial.
- Changes outside the folders the pull request owns: none.
- Seeded sample: of the fifteen sampled sections the change touches 2.1, 2.2 and 4.2 (needs lines), 7.2 and 7.4; these were read. The others are untouched.
- Filed text: none found.

Overlap check: read WeakFactorizationSystems, AccessibleLimits and ModelCategories; AWFS, their double categories and their liftings are owned here; accessible weak factorization systems, cloven maps and `Lfun`, `Rfun` stay with WeakFactorizationSystems (the repair of R01 restates five of its small definitions in Lean only, citing their owner).

Source independence: changed passages only — 3 passages compared with 1 source (GKR), none shared beyond a phrase of eight words the mathematics forces; largest share BG, 76 of about 104 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The added targets are Bourke–Garner (2016) Thm 6, Props 13 and 16, and Garner–Kędziorek–Riehl (2020) Props 3.5, 3.9, 4.1–4.5, the algebraic route to lifting accessible model structures; Rosický (2017) Thm 4.3 gives the comparison. README references and the three texts read.

Scope: mainstream mathematics — category theory; headline targets in Bourke–Garner, J. Pure Appl. Algebra 220 (2016); Garner–Kędziorek–Riehl, J. Topol. 13 (2020) 59–76; Rosický, Appl. Categ. Structures 25 (2017) 187–196 (the last two verified in Crossref's records). The pull request's author co-wrote the second, a refereed article.

## Filed text

Filed text: none found.

## Not verifiable

- Garner, *Understanding the small object argument*, Thm 4.4, cited in §6.2.3: not reopened; the passage is untouched since the previous review.

Automatic checks set aside as false positives: the scan for leftover anchor tags flags the two lines that keep the old anchors of the renamed headings 2.1 and 7.2; they are the kept anchors a renamed heading is meant to carry, not residue.

## Source issues

- none

## For the human reviewers

- The decision on the transfer of Layer 5 of ModelCategoryTheory/WeakFactorizationSystems was applied: the nine statements and the two Checks stand here under the numbers it gives; no remark is raised on the transfer. The three Lean declarations it names are not yet stated here (R01).
