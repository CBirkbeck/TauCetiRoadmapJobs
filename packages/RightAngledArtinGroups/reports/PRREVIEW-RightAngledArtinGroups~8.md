# Review of RightAngledArtinGroups (pull request #6806 at a519357)
**Verdict:** needs changes

**Summary.** Changes are still needed, for one reason that is not a mathematical error: §1.1 and PolyhedralAndCubicalComplexesDictionary §9.1 both own the right-angled Artin group, its universal property and its comparison with `TauCeti.ArtinGroup`, and the README still does not name the other roadmap (the description now does, as unresolved). The other finding of the previous review is repaired: the growth-series formula and the hyperbolicity criterion are stated in `Suggested.lean`, and both were recomputed and are correct. One small correction (sources still cited without a locator), no format note. The book and four of the papers could not be read; that is left to the human reviewers.

## R01 (P2) — The right-angled Artin group, its universal property and its comparison with `TauCeti.ArtinGroup` still have two owners, §1.1 here and PolyhedralAndCubicalComplexesDictionary §9.1, and the README names neither the other roadmap nor a decision

An implementer who reaches either section builds the group, and the second finds it built under another name. PolyhedralAndCubicalComplexesDictionary (open, a new roadmap, earlier in the merge order) defines in its §9.1 the presented group on `V` with the relators `⁅s, t⁆` for adjacent `s`, `t`, proves the universal property through `PresentedGroup.toGroup` and the isomorphism with `TauCeti.ArtinGroup` of the Coxeter matrix with entries `1`, `2`, `0`, and lists "right-angled Artin groups" among what it owns. At this head §1.1 (lines 70–85) states the same three things, its `*Needs:*` line (87–88) cites only Mathlib and Tau Ceti, and Scope and ownership (line 385) still reads "**Owned here.** `SimpleGraph.RightAngledArtinGroup`, its universal property"; a search of the README for the other roadmap's name finds nothing. The description now says "Overlap, not resolved", which informs a reviewer but leaves the two texts as they were.

The smallest change, in one of two ways. Either cite PolyhedralAndCubicalComplexesDictionary §9.1 in §1.1 for the definition, the universal property and the comparison with `TauCeti.ArtinGroup` (on the `*Needs:*` line, in Scope and ownership, under "From other roadmaps"), keep what §9.1 does not state (the commuting generators as a named statement, the abelianization, injectivity of `of`, the exponent sums, the free and free abelian cases for arbitrary `V`) and the Lean definitions, which the headlines need, and name that pull request in the description as a dependency. Or, if the two authors agree that this roadmap owns the group, say so in Scope and ownership in one sentence that names PolyhedralAndCubicalComplexesDictionary §9.1 and says that it is to cite §1.1. Either way the README must name the other text.

## C01 — Five sources are cited with no locator

chiswell94 (§4.1, line 332), davisJanuszkiewicz00 (§3.1, line 252), and green90, hermillerMeier95 and the newly added servatius89 (§2.2, lines 209–210) are cited by key alone, so a reader cannot find the statement relied on. The locators added for crispGodelleWiest09 are right (below). A theorem or section number for each of the five would complete the repair; I could read none of them.

## Previous findings

- R01 — not repaired: line 385 still "**Owned here.** `SimpleGraph.RightAngledArtinGroup`, its universal property"; the README does not name PolyhedralAndCubicalComplexesDictionary. Raised again as R01.
- R02 — repaired: `growthSeries` (a copy of GrowthOfGroups §2.1) and `growthSeries_mul_sum_cliques` are declared; `Group.IsHyperbolic` and `isHyperbolic_iff` as well; the docstring's "Not stated here" keeps only decidability and the bound for `Group.asdim`.
- C01 — repaired: §4.2 reads "hyperbolic, in the sense of CoarseGeometryOfGroupsDictionary §4.1"; that section is on the `*Needs:*` line, in Scope and under "From other roadmaps".
- C02 — repaired: lines 363–364, 374–375 and 434–435 cite AsymptoticDimension §§4.1, 4.2.
- C03 — repaired: the description names CoarseGeometryOfGroupsDictionary and AsymptoticDimension as on main, GrowthOfGroups and HyperbolicGroups as open, and the overlap with PolyhedralAndCubicalComplexesDictionary §9.1.
- C04 — repaired: `metadata.toml` has `core = true`.
- C05 — partly repaired: crispGodelleWiest09 now has §2.1, Definitions 2 and 3, the paragraph after Example 4, Proposition 7, Lemma 1; chiswell94, green90, hermillerMeier95 have none. Raised again as C01.
- C06 — repaired: the docstring of `exists_injective_hom_induce` says it is "a consequence of `exists_leftInverse_hom_induce`".
- N01 — repaired: line 37 reads "**RootSystems**, a sub-roadmap of RepresentationTheory"; that folder is on main under RepresentationTheory.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.1 `growthSeries_mul_sum_cliques` (Lean form) | `V = ∅`; one vertex; two non-adjacent vertices; one edge | `1·1 = 1`; `S(1−X) = 1+X`; sum `(1+X)(1−3X)`, `S = (1+X)/(1−3X)`; sum `(1−X)²`, `S = ((1+X)/(1−X))²`; `|V| − |K|` never truncates | sound; README and Lean agree | none |
| `growthSeries` (copy) | against GrowthOfGroups `Suggested.lean` | there `mk fun n ↦ (sphereGrowth P n : ℤ)` with `sphereGrowth P n = Nat.card {g // P.wordLength g = n}`: same body unfolded | sound | none |
| `Group.Generators.IsHyperbolicWith`, `Group.IsHyperbolic` (copies) | Gromov's inequality `(x|z)_w ≥ min((x|y)_w, (y|z)_w) − δ` rewritten in distances; against HyperbolicGroups `Suggested.lean` | `d(x,z)+d(w,y) ≤ max(d(x,y)+d(w,z), d(y,z)+d(w,x)) + 2δ` with `d(g,h) = |g⁻¹h|`; bodies identical to the originals | sound | none |
| 4.2 `isHyperbolic_iff` | `V = ∅`; one vertex; one edge; infinite `V` with `⊥` | trivial group, `Fin 0` family, `δ = 0`, and `Γ = ⊥`; `ℤ` 0-hyperbolic; `ℤ²`: `n`-square gives `4n ≤ 2n + 2δ`, false; infinite rank not finitely generated, so `[Finite V]` is needed and present | sound | none |
| 4.2 asymptotic dimension bound (prose) | 4-cycle; edgeless `n ≥ 1` | `2 ≤ asdim(F₂×F₂) = 2`; bound `1 = asdim Fₙ` | sound; supplier sections now cited | none |
| 1.1 ownership | PolyhedralAndCubicalComplexesDictionary §9.1 at its open head | same presentation, same universal property, same Coxeter matrix `1`, `2`, `0` | two owners | R01 |
| 2.1 locators in crispGodelleWiest09 | Definitions 2 and 3, text between; paragraph after Example 4; Proposition 7; Lemma 1 | push rule lies between the two definitions; invariance under commutations and trivial pairs after Example 4; Proposition 7 recovers a word; Lemma 1 credits its reference [25], Servatius | sound | none |

The rows of the previous review for the untouched statements (1.1–1.3, 2.1–2.3, 3.1–3.3, the Summary headlines) stand as in the previous review, of `3323f87`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | GrowthOfGroups §2.1 | yes, at the head of its open pull request | yes: `P.growthSeries` with coefficients the sphere counts | copy in Lean agrees |
| 4.1 | GrowthOfGroups §2.2 | yes, same head | yes: product and free-product formulas | used by the path Check |
| 4.2 | CoarseGeometryOfGroupsDictionary §4.1 | yes, on main | yes: hyperbolic group through the word metric of a finite generating set; its Scope identifies HyperbolicGroups §4.1 with it | none |
| 4.2 | HyperbolicGroups §4.3 | yes, at the head of its open pull request | yes: `FreeGroup α` hyperbolic for finite `α` | none |
| 4.2 | HyperbolicGroups §6.2 | yes, same head | yes: no injective `Multiplicative (ℤ × ℤ) →* G` | none |
| 4.2 | AsymptoticDimension §4.1 | yes, on main | yes: `Group.asdim`, monotone along injective homomorphisms | none |
| 4.2 | AsymptoticDimension §4.2 | yes, on main | yes: `Group.asdim (Multiplicative (Fin n → ℤ)) = n`, free groups `1` | none |

- Source locators checked against the text: 4, all in crispGodelleWiest09 (arXiv version), all correct.
- Library declarations opened at the pin: `Group.Generators` (`Mathlib/GroupTheory/Generators.lean`), `Group.Generators.wordLength`, `IsGeodesic` (`Mathlib/Geometry/Group/WordMetric.lean`), `wordProd` (`Mathlib/Geometry/Group/WordProd.lean`); `wordLength` is `ℕ`-valued, so the casts to `ℝ` are as written.
- Cross-roadmap citations resolved: 7 (table above), and RootSystems under RepresentationTheory on main.
- Dependency check: `depcheck: 52 roadmaps, 176 edges, 0 problem(s)`. Section check: seven `UNRESOLVED` lines (GrowthOfGroups §§2.1, 2.2; CoarseGeometryOfGroupsDictionary §4.1; HyperbolicGroups §§4.3, 6.2; AsymptoticDimension §§4.1, 4.2), each "no roadmap has that name".
- Elaboration of `Suggested.lean`: 22 `sorry` warnings, nothing else. `#check` of the five new declarations against the README: `[Fintype V]` in 4.1 and `[Finite V]` in 4.2 present, no binder lost.
- One-tactic probe on the two new theorems (`rfl`, `simp`, `infer_instance`, `exact?`): neither closes.
- The copies are declared in this roadmap's namespace, so no fully qualified name coincides with one of GrowthOfGroups or HyperbolicGroups.
- Overlap check: read GrowthOfGroups, HyperbolicGroups, AsymptoticDimension, CoarseGeometryOfGroupsDictionary and PolyhedralAndCubicalComplexesDictionary (LamplighterGroups, ThompsonGroupF and EndsOfGroups as in the previous review); shared: the right-angled Artin group with its universal property (PolyhedralAndCubicalComplexesDictionary §9.1, earlier in the merge order: R01); hyperbolic groups as a notion, owner CoarseGeometryOfGroupsDictionary §4.1, now cited.

Source independence: changed passages only; 3 passages compared with 1 source (crispGodelleWiest09), none shared; largest share clayMargalit17, about 17 of 28 locators; its text and contents could not be read, and the change adds, removes or reorders no layer.

Research link: Haglund–Wise's special cube complexes and their embeddings into right-angled Artin groups (named in the abstract of Crisp–Godelle–Wiest 2009) and Davis–Januszkiewicz 2000; the open roadmap RightAngledArtinGroupsAndSpecialCubeComplexes consumes §§1.1–2.3 and 3.1. Rests on those two texts as read, not on the README.

Scope: mainstream mathematics — geometric group theory; Bell–Clay in Clay–Margalit (Princeton UP, 2017), Crisp–Godelle–Wiest (J. Topol. 2, 2009), Davis–Januszkiewicz (J. Pure Appl. Algebra 153, 2000), Chiswell (Bull. LMS 26, 1994); DOIs of the last two resolve to Elsevier and Wiley, the third read on arXiv; no author matches.

## Not verifiable

- clayMargalit17 (every theorem, exercise and section locator of Office Hour 14): no legal copy found.
- davisJanuszkiewicz00, chiswell94, hermillerMeier95, green90: paywalled or with no open copy, as in the previous review; the statements were checked by computation.
- servatius89 (the normal form of §2.2): not read; only the attribution to it in Lemma 1 of crispGodelleWiest09 was checked.
- The description's sentence that Theorem 14.4 of the book "appears letter by letter" in §2.2: not checkable without the book.

Automatic checks set aside as false positives: the seven unresolved-citation lines of the section check. CoarseGeometryOfGroupsDictionary and AsymptoticDimension are on main but not on this branch, which was cut before they arrived; GrowthOfGroups and HyperbolicGroups are open pull requests that add new roadmaps and that the description declares. Each cited section was opened and exists.

## Source issues

- **Misprint** in crispGodelleWiest09 at reference [25] of the arXiv version: the source says Servatius's paper in J. Algebra 126 appeared in 1987; it should be 1989; affects nothing.

## For the human reviewers

- Not tested: clayMargalit17 carries about 17 of the README's 28 locators and could not be read, so neither the wording nor the arrangement was compared with Office Hour 14.
- Ownership: PolyhedralAndCubicalComplexesDictionary §9.1 (open) and this roadmap §1.1 both define the right-angled Artin group; the description records the overlap as unresolved. Which of the two owns the group is a decision between their authors (R01).
