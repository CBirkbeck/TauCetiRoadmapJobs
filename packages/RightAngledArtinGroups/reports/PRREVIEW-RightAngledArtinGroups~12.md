# Review of RightAngledArtinGroups (pull request #6806 at 63b42fc)
**Verdict:** accepted

**Summary.** Accepted: this folder is ready for a human's final approval. The 43 lines changed since the previous review restrict four sentences of the opening to their real hypotheses (finite `Γ`, `N ≥ 1`, finite `V`) and complete two proof sketches and three Checks; each was recomputed and is true, and no Lean statement changed. There are no findings, no small corrections and no format notes; two facts about sources are left for the human reviewers, as before.

## Previous findings

- none: the previous report, of `9896313`, had no finding, small correction or format note to account for.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.1 Check: `pos` minus `neg` at `v` in `Γ.piling l` is the exponent sum of `v` in `l` | 20000 random words of length ≤ 12 on random graphs with ≤ 5 vertices; the two worked pilings | 0 violations. Edgeless, `v₀ v₁ v₀⁻¹`: `[pos, zero, neg]`, `[zero, pos, zero]`, difference 0 at `v₀`, 1 at `v₁`. Path, `v₀ v₂⁻¹ v₁ v₂ v₀`: 2, 1, 0. | True, now quantified over words | None |
| §2.3 sketch: no torsion gives `IsMulTorsionFree` | Pinned definition; commuting `a`, `b` with `aⁿ = bⁿ` | The class asks `a = b` only for commuting `a`, `b`; then `(a b⁻¹)ⁿ = aⁿ b⁻ⁿ = 1`. Mathlib's `isMulTorsionFree_iff_not_isOfFinOrder` is this equivalence. | Sketch reaches the stated class | None |
| §2.3 sketch: powers of a word with all cyclic permutations reduced are reduced | A subword `x u x⁻¹` of `lⁿ` of length ≤, =, > `|l| + 1` | ≤ `|l|`: lies in a cyclic permutation. `|l| + 1`: last letter is `x`, not `x⁻¹`. Longer: `u` holds `x`, whose vertex is not adjacent to itself. | True | None |
| §2.3 Check: the Coxeter group has torsion for nonempty `V` | Map to `ZMod 2`: `of v ↦ 1`, others `↦ 0` | Commutators `↦ 0`, squares `↦ 2 = 0` or `0`; image of `of v` is `1 ≠ 0`, and its square is trivial. `V` empty: trivial group, no torsion. | True, with the hypothesis the text now states | None |
| §3.1 Check: index 4 for two non-adjacent vertices | `W → (ZMod 2)²`, `s (v, a) ↦ e v` | Relators `↦ 0`; `β (of v) ↦ 2 e v = 0`; onto, so index ≥ 4. `s (v, true) = β (of v) s (v, false)` and `E` normalises the range, so `W = range · E`, index ≤ 4. | True; agrees with `2 ^ 2` | None |
| §3.3 sketch: `N` is normal | Path `u = x₀, …, xₘ = v`; `g = of v * (of w)⁻¹` | `∏ (of xᵢ)⁻¹ of xᵢ₊₁` telescopes to `(of u)⁻¹ of v`; each factor equals `of xᵢ₊₁ (of xᵢ)⁻¹ ∈ N`. With `(of u)^{±1} = n (of v)^{±1}`: conjugate of `g` is `n g n⁻¹`. | True; both signs now covered | None |
| Summary: Coxeter index, finite `V` | `V` empty; one vertex | Empty: both groups trivial, index `1 = 2⁰`. One vertex: `ℤ` in the infinite dihedral group, index 2. | Agrees with §3.1 and `index_range_eq_two_pow` | None |
| Summary: invariants for finite `Γ` | `V` empty; one vertex | Empty: sum is the empty clique's term 1, `S = 1`; trivial group hyperbolic and `Γ = ⊥`. One vertex: `(1 + X) − 2X`, `S = (1 + X)/(1 − X)`. | Agrees with §§4.1, 4.2, both for a fintype `V` | None |

The rows for untouched statements stand as in the previous review, of `9896313`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, §1.1 | PolyhedralAndCubicalComplexesDictionary §9.1 | Yes, at its open head 03c1044 (unchanged) | Yes: presentation on any type, universal property, comparison with `TauCeti.ArtinGroup` | Not cited by a changed section; re-resolved |
| §4.1 | GrowthOfGroups §§2.1, 2.2 | Yes, at its open head 6836cf3 | Yes: headings "The growth series", "Products" | Head moved; headings re-read |
| §4.2 | HyperbolicGroups §§4.3, 6.2 | Yes, at its open head fcd0495 | Yes: "Examples and non-examples", "Centralizers and abelian subgroups" | Head moved; headings re-read |
| §4.2 | CoarseGeometryOfGroupsDictionary §4.1 | Yes, on main | Yes: "Hyperbolic groups" | Unchanged |
| §4.2 | AsymptoticDimension §§4.1, 4.2 | Yes, on main | Yes: the asymptotic dimension of a group; free abelian and free groups | Unchanged |

- Source locators: none added or changed by the diff; the changed Checks and sketches carry no locator.
- Library declarations opened at the pin: `IsMulTorsionFree` (`Mathlib/Algebra/Group/Monoid.lean`, field `eq_of_pow_eq_pow_of_commute`) and `isMulTorsionFree_iff_not_isOfFinOrder` (`Mathlib/GroupTheory/OrderOfElement.lean`).
- Cross-roadmap citations resolved: the eight sections of the table above, at main and at the present open heads.
- Dependency check: `depcheck: 148 roadmaps, 758 edges, 0 problem(s)`; no upward edge, no cycle.
- Section check: three UNRESOLVED lines (below), no other blocking line. The supplier-gap check and the other scanners pass; nothing changes outside the folder.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else; the diff does not touch it, and the opening's new hypotheses equal those of `exists_injective_hom_pow` (`N ≠ 0`), `index_range_eq_two_pow` (`Fintype V`), `growthSeries_mul_sum_cliques` (`Fintype V`) and `isHyperbolic_iff` (`Finite V`).
- Pull request text: the title and description agree with this head; the change alters nothing they describe.
- Filed text: none found.

Section-check output:

```text
UNRESOLVED: TauCetiRoadmap/RightAngledArtinGroups/README.md:385: CoarseGeometryOfGroupsDictionary §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RightAngledArtinGroups/README.md:386: AsymptoticDimension §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RightAngledArtinGroups/README.md:386: AsymptoticDimension §4.2: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PolyhedralAndCubicalComplexesDictionary (#6414 at 03c1044); GrowthOfGroups (#6804 at 6836cf3); HyperbolicGroups (#6802 at fcd0495)
sections: 3 finding(s) against b6636c4de357 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read PolyhedralAndCubicalComplexesDictionary, GrowthOfGroups, HyperbolicGroups, CoarseGeometryOfGroupsDictionary and AsymptoticDimension; the group, its universal property and the Artin-group comparison belong to PolyhedralAndCubicalComplexesDictionary §9.1 and are cited, not restated; growth series, hyperbolic groups and asymptotic dimension keep their cited owners. The change adds no object; the comparisons with LamplighterGroups, ThompsonGroupF and EndsOfGroups stand as in the earlier reviews.

Source independence: changed passages only; the 7 changed passages (four sentences of the opening, two proof sketches, three Checks) cite no source and were compared with crispGodelleWiest09 §2.1 for the piling Check, none shared. Largest share remains clayMargalit17 (about 17 of 30 citation groups), whose text and contents could not be read. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Haglund–Wise's special cube complexes and their embeddings into right-angled Artin groups (named in the abstract of Crisp–Godelle–Wiest 2009) and Davis–Januszkiewicz 2000. Rests on those two texts as read, not on the README.

Scope: mainstream mathematics — geometric group theory; Bell–Clay in Clay–Margalit (Princeton UP, 2017), Crisp–Godelle–Wiest (J. Topol. 2, 2009), Davis–Januszkiewicz (J. Pure Appl. Algebra 153, 2000), Chiswell (Bull. LMS 26, 1994), DOIs resolved earlier; the growth formula's locator is the arXiv preprint of Athreya–Prasad beside Chiswell; no author matches.

## Filed text

Filed text: none found.

## Not verifiable

- clayMargalit17, chiswell94, green90, hermillerMeier95, davisJanuszkiewicz00, servatius89: untouched by this change and unreadable as in the previous review.

Automatic checks set aside as false positives: the section check's three unresolved citations, because CoarseGeometryOfGroupsDictionary §4.1 and AsymptoticDimension §§4.1–4.2 are on main, were opened there and state what §4.2 uses; the branch was cut before they were added.

## Source issues

- none

## For the human reviewers

- Not tested: clayMargalit17 carries about 17 of the README's 30 locators and could not be read, so neither the wording nor the arrangement was compared with Office Hour 14.
- Sources: the locator for the growth formula of §4.1 is an arXiv preprint (athreyaPrasad14, arXiv:1409.4142v1); its refereed origin, chiswell94, could not be read, and the attribution rests on a second preprint (pilakkatRajendran26).
