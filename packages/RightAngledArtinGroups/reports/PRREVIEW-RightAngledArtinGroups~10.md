# Review of RightAngledArtinGroups (pull request #6806 at bd2cd65)
**Verdict:** needs changes

**Summary.** Changes are still needed: §1.1 and PolyhedralAndCubicalComplexesDictionary §9.1 continue to own the same group, universal property and Artin-group comparison. The locator additions introduce no verified new mathematical defect, but their source passages could not be read. One small correction remains, with no format notes; the source-access limitations and unresolved ownership are recorded for human reviewers.

## R01 (P2) — The group, its universal property and its Artin-group comparison still have two owners

An implementer would build the same interface twice. In `TauCetiRoadmap/RightAngledArtinGroups/README.md`, §1.1, lines 70–78, still requests all three constructions, and line 388 still claims ownership. In pull request #6414, `TauCetiRoadmap/PolyhedralAndCubicalComplexesDictionary/README.md`, §9.1, lines 1188–1206, states the identical presentation, universal property and comparison using matrix entries 1, 2 and 0. That roadmap is earlier in the merge order. The description's “Overlap, not resolved” accurately acknowledges the problem but does not resolve it.

Cite PolyhedralAndCubicalComplexesDictionary §9.1 as the supplier of these three items in §1.1, its needs and the ownership and supplier contracts, and declare that dependency in the description. Keep the additional algebraic targets that it does not supply and the simple Lean definitions needed to state the headline theorems.

## C01 — The growth-series citation still lacks a locator

In `TauCetiRoadmap/RightAngledArtinGroups/README.md`, §4.1, line 335, “prove (chiswell94)” gives no theorem, section or equation number; the reference at lines 445–446 gives only the article's page range. A locator for the formula would let a reader find the supporting statement. This is the remaining direct-locator correction from the previous review; the article was not accessible.

## Previous findings

- R01 — not repaired: §1.1, lines 70–78, and “Owned here” at line 388 retain all three shared items; the README still does not name PolyhedralAndCubicalComplexesDictionary.
- C01 — partly repaired: §§2.2 and 3.1 now give locators for Green, Hermiller–Meier and Davis–Januszkiewicz. Chiswell remains unlocated; Servatius is cited indirectly through Crisp–Godelle–Wiest, Lemma 1. The added locators remain unverified.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 presentation (R01) | Empty graph; two vertices, with and without an edge | Empty: trivial group; edgeless pair: F₂; edge: ℤ². Both roadmaps give these identical presentations. | Same object owned twice | R01 |
| §1.1 universal property (R01) | Send two generators to (12), (23) in S₃ | Products are (123) and (132): edgeless presentation permits the map, edge presentation forbids it, in both roadmaps. | Same universal property | R01 |
| §1.1 Artin comparison (R01) | Diagonal, adjacent and distinct nonadjacent pairs | Matrix entries 1, 2, 0 give relators 1, ab(ba)⁻¹, 1 respectively; ab(ba)⁻¹ = aba⁻¹b⁻¹. | Same comparison | R01 |
| §2.2 reduced/geodesic and word-length clauses | Edge a—b versus edgeless pair; word aba⁻¹ | Edge: reduces to b, length 1, two letters cancel; edgeless: length 3, no cancellation. | Consistent with affected targets | None |
| §2.2 normal form, cited by changed text | Edge a—b; words aba and aab | Both have exponent vector (2,1), length 3; one commuting exchange relates them. With no edge, distinct reduced words remain distinct. | Agrees with Crisp–Godelle–Wiest Lemma 1 | None |
| §2.2 syllables versus letters | Edgeless pair; word aaab⁻¹ | Letter length 4; syllables a³ and b⁻¹: count 2, weighted length 3+1=4. | Distinction is meaningful; new source wording unverified | None |
| §3.1 doubled graph and embedding | One vertex; D∞ = ℤ ⋊ C₂ | s_true=(1,1), s_false=(0,1); β(a)=(1,0), reversed product=(-1,0); conjugation by (0,1) negates translation. | Convention and inversion action agree | None |
| §3.1 semidirect product and index | Empty vertex set; one vertex; one edge | Quotients are 1, C₂, C₂²; indices 1=2⁰, 2=2¹, 4=2². | Samples agree; new Davis–Januszkiewicz locator unverified | None |
| §4.1 formula (C01) | Empty graph; one vertex | Empty: 1·1=1. One vertex: clique sum 1−2z/(1+z)=(1−z)/(1+z)=1/S. | Citation correction does not change the formula | C01 |

Untouched-statement rows stand as in the previous review, of `a519357`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §4.1 | GrowthOfGroups §2.1 | Yes, #6804 at 78d08c8 | Yes: sphere-count growth series | Existing citation rechecked |
| §4.1 | GrowthOfGroups §2.2 | Yes, same head | Yes: direct- and free-product formulas | Existing citation rechecked |
| §4.2 | CoarseGeometryOfGroupsDictionary §4.1 | Yes, on main | Yes: hyperbolicity through a finite generating set | Section-check false positive |
| §4.2 | HyperbolicGroups §4.3 | Yes, #6802 at 99dd46a | Yes: finite-rank free groups are hyperbolic | Existing citation rechecked |
| §4.2 | HyperbolicGroups §6.2 | Yes, same head | Yes: no injective homomorphism from ℤ² | Existing citation rechecked |
| §4.2 | AsymptoticDimension §4.1 | Yes, on main | Yes: subgroup monotonicity for finitely generated groups | Section-check false positive |
| §4.2 | AsymptoticDimension §4.2 | Yes, on main | Yes: asdim ℤⁿ=n | Section-check false positive |

- Source locators: Crisp–Godelle–Wiest, Lemma 1, rechecked; the three newly located source groups were inaccessible, as recorded below.
- Pinned library definitions opened: `PresentedGroup` and `PresentedGroup.toGroup` (`Mathlib/GroupTheory/PresentedGroup.lean`, lines 45, 166); `wordLength` and `IsGeodesic` (`Mathlib/Geometry/Group/WordMetric.lean`, lines 62, 70); `artinRelation`, `ArtinGroup`, `ArtinGroup.lift` (`TauCeti/GroupTheory/Coxeter/Artin.lean`, lines 105, 132, 219).
- Supplier citations: seven resolved above; the additional HyperbolicGroups §4.1 citation in the Lean docstring also resolves. Changed §§2.2 and 3.1 cite only internal sections and pinned libraries.
- Dependency check: `depcheck: 62 roadmaps, 220 edges, 0 problem(s)`; no upward edge or cycle. The full gate's default order additionally reports `NOT IN ORDER: RightAngledArtinGroups (insert it after its last supplier)`; the supplied candidate order contains it after its suppliers.
- Section check: three unresolved-citation lines, reproduced below; no other blocking line. Other full-gate scanners and the supplier-gap check pass; no changes outside this folder.
- Targeted build and direct elaboration pass with 22 `sorry` warnings only. A copy with `#check @name` for all 36 declarations also elaborates; affected signatures match the README, including the standard-family hypothesis in §2.2 and finiteness for the index in §3.1. No binder or statement changed.
- PR title and description match this addition, its suppliers and the unresolved ownership; the 14-line update removes no section, target or declaration. No new description correction.

Section-check output:

```text
UNRESOLVED: TauCetiRoadmap/RightAngledArtinGroups/README.md:366: CoarseGeometryOfGroupsDictionary §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RightAngledArtinGroups/README.md:367: AsymptoticDimension §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RightAngledArtinGroups/README.md:367: AsymptoticDimension §4.2: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GrowthOfGroups (#6804 at 78d08c8); HyperbolicGroups (#6802 at 99dd46a)
sections: 3 finding(s) against b6636c4de357 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: re-read PolyhedralAndCubicalComplexesDictionary, GrowthOfGroups, HyperbolicGroups, CoarseGeometryOfGroupsDictionary and AsymptoticDimension; the shared group interface belongs to the earlier PolyhedralAndCubicalComplexesDictionary §9.1 (R01); growth series, hyperbolic-group results and asymptotic dimension retain the cited suppliers. The unchanged closest-roadmap comparisons with LamplighterGroups, ThompsonGroupF and EndsOfGroups stand as in the previous review.

Source independence: changed passages only; the three newly cited source texts could not be read, so no new wording comparison with them is certified. One affected normal-form passage was compared with crispGodelleWiest09, Lemma 1; no copied expression identified. Largest share remains clayMargalit17 (approximately 17 of 28 citation groups in the previous audit); its text and contents remain unavailable. No layer was added, removed or reordered, so arrangement was not reviewed again.

Research link: Haglund–Wise's special cube complexes and their embeddings into right-angled Artin groups (named in the abstract of Crisp–Godelle–Wiest 2009) and Davis–Januszkiewicz 2000; the open roadmap RightAngledArtinGroupsAndSpecialCubeComplexes consumes §§1.1–2.3 and 3.1. Rests on those two texts as read, not on the README.

Scope: mainstream mathematics — geometric group theory; Bell–Clay in Clay–Margalit (Princeton UP, 2017), Crisp–Godelle–Wiest (J. Topol. 2, 2009), Davis–Januszkiewicz (J. Pure Appl. Algebra 153, 2000), Chiswell (Bull. LMS 26, 1994); DOIs of the last two resolve to Elsevier and Wiley, the third read on arXiv; no author matches.

## Not verifiable

- green90, Definition 3.5, Theorem 3.9 and Corollary 3.13: the sources service found no legal copy; the new locators and their supporting statements remain unverified.
- hermillerMeier95, §3, Propositions 3.1–3.3: the service reached the paywalled Elsevier DOI page; the author's-copy numbering was not checked.
- davisJanuszkiewicz00, §1, unnumbered Theorem and formula (4): the service classified the publisher as paywalled; the new locator was not checked.
- clayMargalit17, Office Hour 14: no legal copy supplied by the service; the inherited wording/arrangement limitation and the description's “letter by letter” claim remain unverified.
- chiswell94: the Wiley DOI page returned HTTP 403. servatius89: the service classified the publisher as paywalled; only its attribution in Crisp–Godelle–Wiest, Lemma 1, was checked.

Automatic checks set aside as false positives: the section check's three unresolved citations, because CoarseGeometryOfGroupsDictionary §4.1 and AsymptoticDimension §§4.1–4.2 were opened on main and supply the stated inputs.

## Source issues

- **Misprint** in crispGodelleWiest09 at reference [25] of the arXiv version: the source says Servatius's paper in J. Algebra 126 appeared in 1987; it should be 1989; affects nothing.

## For the human reviewers

- Not tested: clayMargalit17 carries about 17 of the README's 28 locators and could not be read, so neither the wording nor the arrangement was compared with Office Hour 14.
- Ownership: PolyhedralAndCubicalComplexesDictionary §9.1 (open) and this roadmap §1.1 both define the right-angled Artin group; the description records the overlap as unresolved. Which of the two owns the group is a decision between their authors (R01).
