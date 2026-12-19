# Review of RightAngledArtinGroups (pull request #6806 at 3323f87)
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons, neither a mathematical error: every statement, Check and proof sketch was recomputed and is correct. The group of §1.1, its universal property and its comparison with `TauCeti.ArtinGroup` are also stated and owned by PolyhedralAndCubicalComplexesDictionary §9.1, an open roadmap earlier in the merge order, and neither text names the other; and the growth-series formula of §4.1, a headline, is statable at the pins with one three-line definition but is absent from `Suggested.lean`. There are six small corrections and one format note, none blocking. The book and three of the papers could not be read, so their locators are unverified; that and the arrangement against the book's contents are left to the human reviewers.

## R01 (P2) — The right-angled Artin group, its universal property and its comparison with `TauCeti.ArtinGroup` have two owners: §1.1 here and PolyhedralAndCubicalComplexesDictionary §9.1, and neither names the other

An implementer who reaches either section builds the group; whoever comes second finds it built under another name, and a consumer has to reconcile the two. PolyhedralAndCubicalComplexesDictionary (open, a new roadmap, earlier than this one in the merge order) defines in its §9.1 the presented group on `V` with the relators `⁅s, t⁆` for adjacent `s`, `t`, proves the universal property through `PresentedGroup.toGroup`, proves the isomorphism with `TauCeti.ArtinGroup` of the Coxeter matrix with entries `1`, `2`, `0`, and has the edgeless and complete graphs as Checks; its Scope and ownership lists "right-angled Artin groups" among what it owns. §1.1 here (lines 69–84) states the same definition, the same universal property, the same isomorphism and the same two examples, and the Scope bullet at line 369 says "**Owned here.** `SimpleGraph.RightAngledArtinGroup`, its universal property". The README never names PolyhedralAndCubicalComplexesDictionary. A third open roadmap, RightAngledArtinGroupsAndSpecialCubeComplexes, already has to record in its conventions that "the two suppliers define the same `PresentedGroup`".

The smallest change: in §1.1 cite PolyhedralAndCubicalComplexesDictionary §9.1 for the definition, the universal property and the comparison with `TauCeti.ArtinGroup` (on the `*Needs:*` line, in Scope and ownership, and under "From other roadmaps"), keep what §9.1 does not have (the commuting generators as a named statement, the abelianization, injectivity of `of`, the exponent sums, the free and free abelian cases for arbitrary `V`), keep the Lean definitions, which the headlines need in order to be stated, and name that pull request in the description as a dependency. If the two authors agree instead that this roadmap is the owner, say so in Scope and ownership and have §9.1 there cite §1.1; what cannot stay is two texts that each own the group in silence.

## R02 (P2) — The growth-series formula of §4.1 is a headline that can be stated at the pins, and `Suggested.lean` does not state it

The acceptance test then lacks the roadmap's one quantitative invariant. The module docstring gives as the reason that "`growthSeries` is defined only in GrowthOfGroups §2.1" (lines 26–27), but that definition is three lines on Mathlib's `Group.Generators.wordLength`, the kind of simple definition the file already keeps for pilings. Appended to a copy of the file, this elaborates with `sorry` as its only warning:

```lean
/-- Spherical growth series (copy of GrowthOfGroups §2.1). -/
noncomputable def growthSeries {G ι : Type*} [Group G] (P : Group.Generators G ι) :
    PowerSeries ℤ :=
  PowerSeries.mk fun n ↦ (Nat.card {g : G // P.wordLength g = n} : ℤ)

theorem growthSeries_mul_sum_cliques (Γ : SimpleGraph V) [Fintype V] [DecidableEq V]
    (P : Group.Generators (RightAngledArtinGroup Γ) V) (hP : P.val = of Γ) :
    open Classical in
    growthSeries P * (Finset.univ.filter fun K : Finset V ↦ Γ.IsClique (K : Set V)).sum
        (fun K ↦ (-2 * PowerSeries.X) ^ K.card * (1 + PowerSeries.X) ^ (Fintype.card V - K.card)) =
      (1 + PowerSeries.X) ^ Fintype.card V := by
  sorry
```

The smallest change: add the definition, marked as a copy of GrowthOfGroups §2.1, and the theorem, and drop the growth series from the "Not stated here" paragraph. The hyperbolicity criterion of §4.2 would go the same way if the four-point inequality for word lengths is written out, as the Lean file of HyperbolicGroups does for its own definition; I did not elaborate that one. `Group.asdim` has no short body, and the docstring is right to leave the bound of §4.2 out.

## C01 — §4.2 states "is hyperbolic" without saying whose notion it is, and Scope leaves hyperbolic groups to HyperbolicGroups, while CoarseGeometryOfGroupsDictionary §4.1 on main owns them

The `*Needs:*` line of §4.2 (line 349) cites HyperbolicGroups §§4.3 and 6.2, which are theorems (free groups of finite rank are hyperbolic; no subgroup `ℤ²`), and those two are rightly cited there, since no roadmap on main states them. The definition the statement itself uses is not cited. On main, CoarseGeometryOfGroupsDictionary §4.1 defines hyperbolic groups and its Scope and ownership says that HyperbolicGroups §4.1 "is 4.1" and is owned there. Adding CoarseGeometryOfGroupsDictionary §4.1 to the `*Needs:*` line and to the list of supplier contracts, and rewording the Scope bullet at line 377 so that it leaves the notion to that roadmap and the two theorems to HyperbolicGroups, would settle it.

## C02 — The lower bound of §4.2 uses AsymptoticDimension §4.1, which its `*Needs:*` line does not list

`Group.asdim` is defined in AsymptoticDimension §4.1, and the step from a subgroup `ℤᵏ` to `k ≤ Group.asdim` is the monotonicity under injective homomorphisms proved there; §4.2 of that roadmap, the only section cited, gives `Group.asdim (Multiplicative (Fin n → ℤ)) = n`. Cite AsymptoticDimension §§4.1 and 4.2 at lines 349, 359 and 415.

## C03 — The description is out of date on AsymptoticDimension and does not name the overlap of R01

"… AsymptoticDimension (branch `asymptotic-dimension`), which have their own pull requests in this series and are not on `main` yet": AsymptoticDimension is on main, with a Downstream consumers entry for this roadmap. The text that would be right names only GrowthOfGroups and HyperbolicGroups as open suppliers, AsymptoticDimension and (after C01) CoarseGeometryOfGroupsDictionary as suppliers on main, and, after R01, PolyhedralAndCubicalComplexesDictionary.

## C04 — `metadata.toml` lacks `core = true`

The roadmap is group theory (`topic = "math.GR"`), so it is core; ThompsonGroupF and AsymptoticDimension on main carry the line. Without it, workers that choose their own roadmap pass this one over. Add `core = true` after the topic.

## C05 — Four sources are cited with no locator

crispGodelleWiest09 at line 165, chiswell94 at line 327, and green90 and hermillerMeier95 at line 205 are cited by key alone, so a reader cannot find the statement relied on. For the first, in the arXiv version (0802.1771v1), the piling is Definition 2 with the paragraph after it, the invariance under the relations is the paragraph after Example 4, and the recovery of the element from its piling is Proposition 7, all in §2.1; that text attributes the normal form of §2.2 to Servatius (its Lemma 1), a reference the README could add. Check the numbering against the published version before citing it. I could not read the other three.

## C06 — `exists_injective_hom_induce` follows from `exists_leftInverse_hom_induce` in one line

A homomorphism with a left inverse is injective, so the first statement asks an implementer for nothing beyond the second. If it is kept as the plain form of Theorem 14.1 for readers, its docstring could say that it is a consequence of the next one; or the two could be one statement with `Function.Injective φ` among the conclusions.

## N01 — The overview names a roadmap RootSystems, which has no folder on main

Line 36: RootSystemsPartII and ReflectionInvariantTheory are on main; a folder RootSystems is neither there nor among the completed roadmaps. Name the roadmap that is there.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 definition, universal property, Checks | path `0–1–2`; 4-cycle; `V = ∅`; `⊥`, `⊤` | path: `⟨a,c⟩ × ⟨b⟩ = F₂ × ℤ`; 4-cycle: `F₂ × F₂`; empty: trivial; Tau Ceti relator for entry `2` is `st(ts)⁻¹` | sound | R01 (ownership) |
| 1.2 maps, induced subgraphs, retraction, `mul_comm_iff` | `V = ∅`, one vertex; path with edgeless spanning subgraph; map collapsing an edge | `⊤ = ⊥` on `≤ 1` vertex, group abelian; `F₃ → F₂ × ℤ` onto, kills `[a,b]`; collapsed edge maps to equal generators | sound | C06 |
| 1.3 joins, disjoint unions | `s = ∅`; 4-cycle as join of two non-edges | `G ≅ 1 × G`; `F₂ × F₂` | sound | none |
| 2.1 pilings, `piling_eq_iff` | the three Checks, pushed step by step with the Lean `pilingPush` | path word: `([pos,pos],[pos],[zero,zero])` both sides; 5-cycle word reduces to `1`; edgeless: `[pos,zero,neg]`, `[zero,pos,zero]` | sound; agrees with crispGodelleWiest09 Definition 2 | C05 |
| 2.2 reduced words, normal form | `v₀v₁v₀⁻¹`, `v₀v₂v₀⁻¹` on the path; complete graph; `xxx⁻¹` | not reduced / reduced; reduced iff no vertex with both signs; `u = []` detects `xx⁻¹`; length of the 2.1 word `3` | sound | none |
| 2.3 torsion, powers | `ℤ`; `l = ab` commuting; pinned `IsMulTorsionFree` | index `N`; `(ab)ⁿ` reduced; class asks roots only for commuting pairs, so it is "no finite order" | sound | none |
| 3.1 Davis–Januszkiewicz | one vertex; one edge; two non-adjacent vertices; relations of `W` under the sketch's inverse map | `D∞`, index 2; `D∞ × D∞`, index 4; `χ(W) = 1 − 4/2 + 3/4 = −1/4`, `4·(−1/4) = −1`; `(of v · e_v)² = 1` | sound | none |
| 3.2 squares in `B₃` | matrices `A`, `B` of the sketch | `ABA = BAB = [[0,1],[−1,0]]`; `A² = [[1,2],[0,1]]`, `B² = [[1,0],[−2,1]]`; exponent sum of `(σ₀σ₁σ₀)⁴` is 12 | sound | none |
| 3.3 kernel | one vertex; one edge; 4-cycle; two non-adjacent vertices; `V = ∅` | kernel trivial, generator set empty; `⟨vw⁻¹⟩`; `bd⁻¹ = (bc⁻¹)(ac⁻¹)⁻¹(ad⁻¹)`; not f.g.; `Connected` excludes empty | sound | none |
| 4.1 growth series | one vertex; non-edge; edge; path | `1−X`; `(1+X)(1−3X)`; `(1−X)²`; `(1+X)(1−X)(1−3X)`; `1/S_ℤ − 1 = −2z/(1+z)` | sound | R02 |
| 4.2 hyperbolicity, asdim | `V = ∅`; edge; 4-cycle; edgeless `n ≥ 1` | trivial group hyperbolic and `Γ = ⊥`; `ℤ²` excluded; asdim 2; bound 1 = exact | sound | C01, C02 |
| Summary headlines against layers | each bullet against its section | same hypotheses; index bullet is for finite `V` as §3.1 says | sound | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | GrowthOfGroups §2.1 | yes, at the head of its open pull request | yes: `growthSeries : PowerSeries ℤ`, finite index type | declared in the description |
| 4.1 | GrowthOfGroups §2.2 | yes, same head | yes: product and free-product formulas | used by the path Check |
| 4.2 | HyperbolicGroups §4.3 | yes, at the head of its open pull request | yes: `FreeGroup α` hyperbolic for finite `α` | notion itself: C01 |
| 4.2 | HyperbolicGroups §6.2 | yes, same head | yes: no injective `Multiplicative (ℤ × ℤ) →* G` | none |
| 4.2 | AsymptoticDimension §4.2 | yes, on main | partly: `asdim ℤⁿ = n`; monotonicity and `Group.asdim` are its §4.1 | C02 |

- Downstream use: word problem (`piling_eq_iff`, Summary and RightAngledArtinGroupsAndSpecialCubeComplexes' needs), 4 clauses: graph → Mathlib `SimpleGraph`; words → Conventions; piling → §2.1; element → §1.1 (`wordElt`). In Lean: stated.
- Downstream use: Davis–Januszkiewicz embedding (Summary; same consumer), 5 clauses: graph on `V × Bool` → §3.1; Coxeter group → Mathlib `CoxeterMatrix.Group` with `coxeterMatrix`; values of `β` → §3.1; injectivity → §3.1; index → §3.1 with `Fintype V`. In Lean: stated.
- Downstream use: growth-series formula (Summary), 4 clauses: standard family → Conventions; growth series → GrowthOfGroups §2.1; cliques → Mathlib `SimpleGraph.IsClique`; finiteness → `Fintype V`. In Lean: absent though statable (R02).
- Source locators checked against the text: 3, all in crispGodelleWiest09 (Definition 2, the paragraph after Example 4, Proposition 7); the README gives none for it (C05).
- Library declarations opened at the pin: 11 (`TauCeti.ArtinGroup`, `.gen`, `.lift`, `.exponentSum`; `TauCeti.BraidGroup`, `.sigma`; `TauCeti.injective_freeGroup_lift_transvection_two`; Mathlib `Group.Generators`, `.wordProd`, `.IsGeodesic`, `IsMulTorsionFree`). No right-angled Artin group in either library.
- Cross-roadmap citations resolved: 5 (table above), plus the neighbours AutomorphismsOfFreeGroups and ReflectionInvariantTheory on main.
- Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`. Section check: five `UNRESOLVED` lines, for GrowthOfGroups §§2.1, 2.2 (line 332) and AsymptoticDimension §4.2, HyperbolicGroups §§4.3, 6.2 (line 349), each "no roadmap has that name".
- Elaboration of `Suggested.lean`: 20 `sorry` warnings, nothing else. `#check`-level comparison of the 31 declarations with the README: no binder lost, generality equal.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on all 20 theorems: none closes.
- Overlap check: read GrowthOfGroups, LamplighterGroups, ThompsonGroupF (open and main), QuasiIsometries, DehnFunctions, EndsOfGroups, AsymptoticDimension, CoarseGeometryOfGroupsDictionary, and by search PolyhedralAndCubicalComplexesDictionary, RightAngledArtinGroupsAndSpecialCubeComplexes, CATZeroCubeComplexes; shared: the right-angled Artin group with its universal property (PolyhedralAndCubicalComplexesDictionary §9.1, earlier in the merge order: R01); hyperbolic groups as a notion (CoarseGeometryOfGroupsDictionary §4.1: C01).

Source independence: 5 passages compared with 1 source (crispGodelleWiest09), none shared; largest share clayMargalit17, about 17 of 24 locators; its text and contents could not be read, so contents were not compared; the README's own locators put Theorems 14.4–14.5 in Layer 2 before Theorem 14.3 in Layer 3.

Research link: Haglund–Wise's special cube complexes and their embeddings into right-angled Artin groups (named in the abstract of Crisp–Godelle–Wiest 2009) and Davis–Januszkiewicz 2000; the open roadmap RightAngledArtinGroupsAndSpecialCubeComplexes consumes §§1.1–2.3 and 3.1. Rests on those two texts as read, not on the README.

Scope: mainstream mathematics — geometric group theory; Bell–Clay in Clay–Margalit (Princeton UP, 2017), Crisp–Godelle–Wiest (J. Topol. 2, 2009), Davis–Januszkiewicz (J. Pure Appl. Algebra 153, 2000), Chiswell (Bull. LMS 26, 1994); DOIs of the last two resolve to Elsevier and Wiley, the third read on arXiv; no author matches.

## Not verifiable

- clayMargalit17 (every theorem, exercise and section locator of Office Hour 14): no legal copy found by the sources service.
- davisJanuszkiewicz00 (the graph, the index, the remark that the paper uses the inverse product and finite `V`): paywalled; the statement itself was checked algebraically.
- chiswell94 (the formula of §4.1): the publisher refused; the formula was checked on four graphs and against the free-product rule.
- hermillerMeier95 and green90 (the normal form of §2.2): paywalled, and a thesis with no open copy found.
- The description's sentence that Theorem 14.4 of the book "appears letter by letter" in §2.2: not checkable without the book.

Automatic checks set aside as false positives: the five unresolved-citation lines of the section check. The branch predates AsymptoticDimension's arrival on main, and GrowthOfGroups and HyperbolicGroups are open pull requests that add new roadmaps and that the description declares; each cited section was opened and exists.

## Source issues

- **Misprint** in crispGodelleWiest09 at reference [25] of the arXiv version: the source says Servatius's paper in J. Algebra 126 appeared in 1987; it should be 1989; affects nothing.

## For the human reviewers

- Not tested: clayMargalit17 carries about 17 of the README's 24 locators and could not be read, so neither the wording nor the arrangement was compared with Office Hour 14.
- Ownership: PolyhedralAndCubicalComplexesDictionary §9.1 (open, draft) and this roadmap §1.1 both define the right-angled Artin group; a third open roadmap consumes this one's Lean definition. Which of the two owns the group is a decision between their authors (R01).
