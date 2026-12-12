# Review of AdelicAlgebraicGroups (pull request #3027 at 61d121e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 143 lines of this folder that changed since `a918dfc`. All of them arrive from `main` through a merge: the text that splits the number-field case of the archimedean statement into a new §1.7 and moves *local-congruence-levels*, unchanged, from §1.5 to a new §5.5 is `main`'s own, and the pull request's own change to the folder is the same 682 lines as before (one sentence of the reading guide merged with `main`'s wording). The verdict is accepted, with no finding, no small correction and no format note: the moved and new passages agree with the sections that cite them, the new locator was read at the text, and the pull request's own sections cite nothing that moved. Nothing is left for the human reviewers.

## Previous findings

- The previous report raised no finding. Its C01 (the description named three of the six sections this roadmap gains) is repaired: the description now lists "stabilizers of lattices, §1.5a; the measure of a top form … §2.6; … §3.4a; … §4.1a; … §4.2a; class-set integration and the mass, §4.5a".

## Verified sound

| Statement | Instances tried | Values on each side | Result; change |
|---|---|---|---|
| 1.7 *Archimedean points of a group over a number field* (new on `main`) | `G_m` over `ℚ(i)`; `G_m` over `ℚ(√2)` | `(Res G_m)(ℝ) = ℂ^×`, one component, `= G(F_∞)`; `ℝ^× × ℝ^×`, four components, identity component of index 4 | finite in both; Borel §1.4 (2), printed p. 8, gives `G′_∞ ≅ G_∞` (borel line 144); none |
| 1.2 *Archimedean points are a Lie group with finitely many components* (needs reduced to §1.1) | `𝐇 = G_m`, `μ_3`, `O_2` over `ℝ` | `ℝ^×`: 2 components; `μ_3(ℝ) = {1}`; `O_2(ℝ)`: 2 | statement is over `ℝ` only, so §1.4 is no longer used; §1.7 needs §1.2 and §1.4, no cycle; none |
| 5.5 *local-congruence-levels* (moved from 1.5, text unchanged but for the cited ids) | `N𝒪_v = ϖ_vⁿ𝒪_v`, `n > 0`; `N = 𝒪_F` | `[[1,1],[0,1]]`: `c = 0`, `d − 1 = 0`, `b = 1 ∉ N𝒪_v`: level-one, not principal; `[[1,0],[1,1]]`: `c = 1 ∉ N𝒪_v`: neither; `N = 𝒪_F`: all three `GL₂(𝒪_v)` | Checks true; needs §1.2, §1.6 (the inclusion `ι_v`), §5.2; §1.6 names it in Checks only; none |
| 5.4 index and Hecke-coset targets (needs gain §5.5) | `K₀(N)`, `𝔭^e ∥ N` | `[GL₂(Ô_F) : K₀(N)] = ∏ q_𝔭^{e−1}(q_𝔭 + 1)`; for `N = 𝔭`: `q + 1 = |ℙ¹(𝔽_q)|` | both name the local factors of §5.5 in their routes, and §5.5 needs only §5.2, so the forward reference makes no cycle; none |

The rows for the untouched statements stand as in the previous review, of `a918dfc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 *Archimedean points are a Lie group with finitely many components* | ReductiveGroups, layer 1 | yes | yes | the closed embedding `G → GL_n` of Layer 1; unchanged need |
| 5.5 *local-congruence-levels* | GlobalNumberFields, layer 4 | yes | yes | Layer 4, finite adeles; unchanged need |
| 1.5 *Unimodularity and compact open levels* | ReductiveGroupsPartII, RG2.1 and RG2.4 | yes | yes | RG2.1 has the relative Weyl group `N(S)(K)/Z(S)(K)` and relative roots used by the product over `W`; RG2.4 states `Decomposition.modularCharacter_eq_one` (nonarchimedean unimodularity); unchanged needs |
| 1.6 *Local components and product levels* | GlobalNumberFields, layer 4 | yes | yes | Layer 4 develops the placewise projections, elements supported at one place and the unit group of the finite adeles; unchanged need |
| 1.6 *Local components and product levels* | ReductiveGroupsPartII, §RG2.3.1 | yes | yes | RG2.3.1 defines *reductive-model* and says its integral points are hyperspecial, the predicate §1.6 uses at `O = 𝒪_v`; unchanged need |
| 3.4 *Adelic reduction and arithmetic quotients* | AnalyticNumberTheoryPartII, §5.3k and §5.3m | yes | yes | §5.3k states the quotient measure on `H\G` under matching modular characters, with composition in stages; §5.3m states the Siegel-set covering for `GL₂` and `gl2_classNumber` (`h_F` classes for `GL₂(Ô_F)`); the *Needs* line only moved |
| 5.4 *`GL₂` over a number field: levels, arithmetic groups and components* | GlobalNumberFields, layers 1, 2, 4 and 7 | yes | yes | Layer 1: surjectivity of the total sign homomorphism; Layer 2: ray class groups, `narrowModulus`, the narrow class group; Layer 4: valuations of finite ideles and ideals; Layer 7: `rayClassQuotient` with its kernel |
| 5.4 *`GL₂` over a number field: levels, arithmetic groups and components* | ReductiveGroups, layer 6 | yes | yes | Layer 6 has the simply connected predicate and `SLₙ` as the simply connected form, which the strong-approximation step for `SL₂` uses; unchanged need |

- The pull request's own change to the folder, compared line by line before and after the merge: 682 lines at both heads, identical except the sentence of the reading guide on *Needs* clauses, which now carries `main`'s "and a bare `§k.n`". `Suggested.lean` is unchanged since `a918dfc` and identical to `main`'s.
- Source locators read at the text: 1 (Borel §1.4 (2), printed p. 8). Seeded sample: of the sampled sections, 1.5 (an item leaves it for 5.5; its remaining items are unchanged), 1.7 and 3.4 (a *Needs* line moved to the end of its item) fall in changed passages; the others are untouched.
- Internal citations of the moved items resolved: 9 (§1.2 → §1.7; §1.6 Checks, §5.2, two targets of §5.4, the reading guide, two rows of the consumer table and the Tau Ceti contract row all name §5.5 or §5.2 as the head has them). The pull request's own sections cite §1.5 only for *Compact open subgroups and product levels* and the unimodularity items, which stay in §1.5.
- Consumers at this head: AutomorphicLFunctionsAndLocalFactors and GL2AutomorphicRepresentationsAndTransfer cite §5.5 for the single-place embedding and local factors; no roadmap cites the slug *local-congruence-levels* under §1.5.
- Library declarations opened at the pins: 4 (`TauCeti.PointTopology.isOpenEmbedding_mapValue_integer`, `TauCeti.PointTopology.isCompact_range_mapValue_integer`, `TauCeti.HopfAlgebra.congruenceSubgroup`, `TauCeti.GeneralLinear.mem_congruenceSubgroup_iff`); all exist.
- Record: against the merge base no layer, heading or Lean declaration is removed or retitled; the six added headings are those of the previous review.
- Dependency check: `depcheck: 37 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. Elaboration of `TauCetiRoadmap/AdelicAlgebraicGroups/Suggested.lean` exits 0 with 19 warnings, all ``declaration uses `sorry` ``.
- Title and description, read against this head: the sentence naming this roadmap and the entry for §1.5 are true of the head; §1.7 and §5.5 are `main`'s, so the description rightly does not claim them. No file outside the roadmap folders the pull request owns is changed by it.

Overlap check: read OrbitMeasuresOnAdelicGroups, ReductiveGroupsPartII and GlobalFields as in the previous review; the change bears on none of them, and the owners stand: top-form measures, the Tamagawa measure and number of `M ⋉ N` and `τ(G_m)`: AdelicAlgebraicGroups 2.6 and 3.4a; class-set integration and the mass: AdelicAlgebraicGroups 4.5a; analytic charts: ReductiveGroupsPartII RG2.0, cited.

Source independence: changed passages only: 2 passages compared with 1 source (Borel), none shared; the only new locator in the changed lines is Borel's; no layer is added, removed or reordered, so the arrangement was not compared.

Research link: 2.6, 3.4a and 4.1a are the Tamagawa measures and numbers of Weil (1961), Ono (1963) and Oesterlé (1984), with `τ(G_m) = 1` from Tate (1950); 4.2a is the Kneser–Platonov strong approximation theorem as in Rapinchuk (2014); 4.5a is the mass of Gross (1999). Rests on the README's citations and on Oesterlé and Rapinchuk as read.

## Not verifiable

- [Milne], §4, p. 42 (5.5): the item and its locators are moved unchanged, and the locator was not read again.
- The counts the description gives for the whole pull request were not recounted.

## Source issues

- none

## For the human reviewers

- none
