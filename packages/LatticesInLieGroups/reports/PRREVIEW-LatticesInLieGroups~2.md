# Review of LatticesInLieGroups (pull request #7217 at c4c51e2)
**Verdict:** accepted

**Summary.** Accepted: this head repairs every finding of the previous review that a change in this folder can settle, and the full review found no new finding. The mathematics of all five layers was recomputed (table below), the build is clean, and the dependency and section checks pass. There are five small corrections and two format notes, none blocking. One earlier finding stays deferred to another folder, and two facts are left for the human reviewers.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: the overview now reads "its smallest closed normal subgroup with a semisimple, centre-free quotient without compact factors" (line 10) and "by the smallest closed normal subgroup `M`" (line 44), as in 5.1.
- R02 — not repaired: deferred (D01). The part inside this folder is done: 2.1 now opens "is RandomClosedSetsAndBooleanModels §1.1 (its `fellTopology`)", keeps only what that section lacks, and lists it in the Needs line and the supplier contracts.
- R03 — repaired: `Suggested.lean` now states `isLattice_inf_normal_iff`, `covolume_lowerSemicontinuous`, `isCompact_lattices_covolume_le`, `exists_nhds_conj_inf_eq_bot`, `borel_density`, `auslander` and `isLattice_inf_nilradical`, with `HasNoCompactFactors` as a real definition; the docstring names only the semisimple quotient of 5.1 and 5.4 as unstated.
- R04 — repaired: 1.1 states finite index, commensurability and uniformity as its own for unimodular `G`, and cites BallQuotientsAndComplexHyperbolicLattices §5.1 only for "a discrete subgroup containing a lattice is a lattice and contains it with finite index" (its second item).
- R05 — repaired: "For `G ≠ 1`, `Γ` is irreducible exactly when …", with the Check on the trivial group reworded.
- R06 — repaired: the sketch of the open-and-closed-orbits statement in 1.2 is now an argument by nearby points and the discrete stabilizer, in the roadmap's own order and words.
- C01 — partly: §§1.1 and 5.1 were added; §4.3 is now also used (C01 below).
- C02, C03, C04, C05, C06, C07, C08 — repaired.
- N01, N03 — repaired. N02 — not repaired (N02 below).

## C01 — The downstream-consumers paragraph omits §4.3, which GeometryOfNumbersAndQuadraticArithmetic §4.2 now uses

The paragraph (line 671) lists §§1.1, 1.2, 5.1 and 5.4. At this head GeometryOfNumbersAndQuadraticArithmetic §4.2 also needs §4.3: its arithmeticity target is stated for "every irreducible lattice of Ḡ in the sense of LatticesInLieGroups §4.3", and its Needs lines and supplier contract list §§1.1, 1.2, 4.3, 5.1, 5.4. Add "§4.3 (irreducible lattices and the irreducible decomposition)".

## C02 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.GR"`. The roadmap is group theory and geometry, so by the repository's filing rule it carries `core = true` after its topic, as BallQuotientsAndComplexHyperbolicLattices and RealSemisimpleLieGroups do. Without the key, workers that choose core roadmaps pass it over.

## C03 — The definition of an irreducible lattice in 4.3 is attributed to Morris, Definition 4.3.1, but is a different condition outside the section's hypotheses

Section 4.3 (line 492) defines irreducibility "in a topological group" by density of `ΓN` for every connected closed normal `N ≠ 1`, and `IsIrreducibleLattice` is stated at that generality. Morris asks it for every noncompact closed normal subgroup of the identity component, and that `G` be noncompact. The two agree for connected centre-free semisimple `G` without compact factors: a noncompact closed normal `N` has `N⁰ ≠ 1`, since a discrete normal subgroup is central, and a nontrivial connected closed normal subgroup is noncompact. They differ elsewhere: for `G = SO(3)` every lattice is irreducible by the README's condition and none is by Morris's. Say that the definition is Morris's in the form it takes under the hypotheses of this section, or state it only for such `G`.

## C04 — Three clauses of the overview's Borel-density headline have no Lean statement, and the docstring does not say so

The overview's bullet includes that `ρ(g)` lies in the Zariski closure of `ρ(D)` (and `ρ(D)` is Zariski dense in `ρ(G)`), that the centralizer of a lattice is the centre, and that a lattice has finite index in its normalizer. `Suggested.lean` states the invariant-subspace forms (`invariant_of_hasFiniteCovolume`, `borel_density`) only, and its docstring names 5.1 and 5.4 as the only unstated headlines. Either add the centralizer statement, which is one line on existing carriers (`Subgroup.centralizer Γ = Subgroup.center G` under the hypotheses of `borel_density`), or let the docstring say that the subspace form stands for the Zariski and centralizer forms.

## C05 — The scope list leaves arithmeticity and the rank-one cusps without an owner, though this pull request gives them one

The last scope bullet (line 712) lists "superrigidity and arithmeticity" and "the structure of cusps in real rank one" as not part of this roadmap and names no roadmap. At this head GeometryOfNumbersAndQuadraticArithmetic §4.2 states Margulis's arithmeticity theorem and the rank-one cusp structure as its targets. Name it for those two items, so a reader does not take them for unplanned.

## N01 — Seven names in code font are declared nowhere

`isClosed_orbit_iff_isProperMap`, `isClosed_orbit_inf`, `exists_smallest_closed_orbit_subgroup` (1.2), `mem_zariskiClosure_of_hasFiniteCovolume` (4.1), `Lie.radical`, `Lie.amenableRadical` (5.1) and `isLattice_map_semisimpleQuotient` (5.4) are not in `Suggested.lean`, so a reader cannot tell them from the declared names beside them. Say that they are proposed names, or write them in prose.

## N02 — Chapter-level locators to Raghunathan stand for several results each

"Raghunathan, Chapter I" still stands for six statements and "Chapter VIII" for three. Theorem numbers would let a reader find them; 5.22, 5.24 and 8.24 are already given through Shah.

## Questions for the author

- Does Furstenberg 1976 treat positively diagonalizable elements and closed subgroups of finite covolume in an arbitrary locally compact group, as the attribution in 4.1 suggests? The paper is behind the publisher's wall and was not read.
- Which statement of Kleinbock–Shah–Starkov §1.3f does 5.4 rely on? No legal copy of the handbook chapter was found.

## Verified sound

| statement | instances tried | values computed (each side) | result, change |
|---|---|---|---|
| 1.1 finite covolume, `hasFiniteCovolume_iff_isLattice` | ℤ, {0} in ℝ; G in itself for ax+b; trivial G | ℝ/ℤ mass 1; ℝ/{0} infinite; point mass 1 with Δ ≠ 1; finite covolume of discrete Γ forces Δ = 1, so Haar μ is right invariant | holds |
| 1.1 towers | ℤ² ≤ ℝ×ℤ ≤ ℝ²; {0} ≤ ℤ ≤ ℝ | circle × circle, product finite; ℤ/{0} infinite, so {0} fails | holds |
| 1.1 finite index | Γ = ⊔ r_iΓ′, D fundamental for Γ | G = ⊔ D r_i γ′; measure n·μ(D) by right invariance | holds; Morris 4.1.14(2), 4.1.15 read |
| 1.1 compact kernels | ℝ → ℝ/√2ℤ, Γ = ℤ | image {n mod √2} dense; kernel not compact | Check true |
| 1.2 orbit maps, open-closed orbits | Shah Lemmas 2.1, 2.2 | fw = hw with f, h near 1 gives h⁻¹f ∈ G_w near 1, so f = h ∈ F ∩ H | holds; new sketch own |
| 1.2 smallest closed-orbit subgroup | Lie G; ℝ × ℚ_p, Γ = ℤ[1/p], L = ℝ×0 | Lie: F₁⁰ ⊆ F_∞, union of open F₁⁰-orbits; (ℝ×p^kℤ_p)Γ = G, LΓ = ℝ×ℤ[1/p] not closed | holds for Lie G; Check true |
| 1.2 compactness criterion, `isUniformLattice_iff` | C = ∅; H = ℝ, Λ = {0}; SL₂(ℤ) with diag(2⁻ⁿ, 2ⁿ) | both sides true; right side true, ℝ not compact (Λ no lattice); [[1, 2^(−2n)],[0,1]] → 1 | holds; a lattice needs a Haar measure at the pin, so μ = 0 is excluded |
| 1.2 closed-orbit theorem | N, A in SL₂(ℝ) | N ∩ Γ ≅ ℤ, horocycle closed; A ∩ Γ = {±1}, AΓ closed, no lattice | holds; converse fails as the Check says |
| 1.2 `isLattice_inf_normal_iff`, `isLattice_map_of_isClosed_mul` | ℤ² ⊂ ℝ², N = ℝ×0 and the √2-line | ℤ, closed, image ℤ; {0}, dense, image ℤ+√2ℤ | equivalence holds both ways |
| 2.1 Fell topology | {n}, [−n,n] in ℝ; T₁ X | {n} → ∅; ∅ clopen in Vietoris (Mathlib `isClopen_singleton_empty`); ∅ isolated ⇔ X compact | Checks true; cited section states what 2.1 says |
| 2.2 closed subgroups | aℤ in ℝ; (1/n)ℤ; U = (−ε, ε) | [0, ∞] via aℤ ↦ a; limit ℝ not discrete; {aℤ : a ≥ ε} ∪ {{0}} closed | holds |
| 2.3 `covolume_lowerSemicontinuous`, `isCompact_lattices_covolume_le` | nℤ → {0}; ℤ(1,0)+ℤ(0,n); pinched surfaces with thick base point | ∞ ≤ lim n; limit ℤ×0, ∞ ≤ lim n; limit covolume smaller, allowed by ≤ lim inf | holds; sublevel sets closed in compact 𝒟_U |
| 2.3 lattices of ℝⁿ open | L, H near L, ε < (min L)/3 | multiples of a vector shorter than ε land in ε < ‖x‖ < 2ε, outside L + B_ε | open; holds |
| 3.1 `exists_zassenhaus_nhds` | ℝ; conjugated SL₂(ℤ); dense free subgroup of SO(3) | abelian; c = 0 forced, upper unipotents commute; not nilpotent, not discrete | holds |
| 3.2 Kazhdan–Margulis, `exists_pos_le_covolume` | trivial G; SO(3)×SL₂(ℝ), C_n×SL₂(ℤ); (2,3,7) | U = {1}, covolume c > 0; covolume ∝ 1/n → 0 (compact factor); 2π(1−1/2−1/3−1/7) = π/21 | holds; trivial group consistent |
| `HasNoCompactFactors` | 𝔰𝔬(3)⊕𝔰𝔩₂; 𝔰𝔩₂; 0 | ideal 𝔰𝔬(3) negative definite, fails; 𝔰𝔩₂ indefinite, holds; vacuous | equals "compact part zero" for semisimple 𝔤 |
| 4.1 `invariant_of_hasFiniteCovolume`, Zariski closure | SL₂(ℤ); SO(2), D = 1; ρ(−1) = −1 on ℝ, G = {±1} | only 0, ℝ²; rotations excluded; vector 1 D-fixed, not G-fixed | holds; aⁿℓ converges to a fixed line in both cases |
| 4.2 `borel_density`, consequences | SL₂(ℤ); SO(3), Γ = 1; universal cover of SL₂(ℝ) | centralizer {±1}, normalizer itself; not dense (compact); Γ ∩ Z of finite index in Z ≅ ℤ | holds; closure of ρ(D) a monoid suffices |
| 4.3 irreducible lattices, `exists_irreducible_decomposition` | G = 1; SL₂(ℤ[√2]); Γ ∩ N | ι empty, ⊥ = ⊤; projections injective, dense; Γ ∩ N discrete normal, so central, so trivial | holds; C03 on the attribution |
| 5.1 radical, nilradical, semisimple quotient | SL₂⋉ℝ²; SO(3)×ℝ; GL₂⁺; U(2); ax+b | M = {±1}⋉ℝ²; M = G; M = ℝ^×·1; M = G; Mathlib's max nilpotent ideal 0, nilradical = translations | holds; M is the smallest such subgroup (R, M₁, then centre) |
| 5.2 Mostow, `isLattice_inf_nilradical` | Heisenberg; Sol; ax+b; SL₂(ℤ) | centre ℤ in ℝ; Γ ∩ ℝ² = ℤ², image ℤ; {a = 1} has infinite quotient mass; non-uniform, not solvable | holds |
| 5.3 `auslander` | SO(3)⋉ℝ³; irrational line in ℝ²; H = SL₂⋉ℝ² | closure has torus or point as component; closure ℝ, solvable, not discrete; H⁰ not solvable | holds |
| 5.4 lattice in the semisimple quotient | SO(3)×ℝ, Γ = ⟨(k,1)⟩; SL₂(ℤ)⋉ℤ²; universal cover | Γ ∩ R = 1, Γ uniform in M₁ = G; fibres tori; fibres points | holds; each step of the route recomputed |
| overview headlines | each bullet against its section | same hypotheses in 1.2, 2.2–2.3, 3.1–3.2, 4.1–4.3, 5.2–5.4 | agree; "smallest", "open" now right |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | LieGroups §§0.1, 0.2, 1.1 | yes, main | yes: `GroupLieAlgebra` identification, exp, Ad | the nested roadmap RepresentationTheory/LieGroups |
| Conventions | RealSemisimpleLieGroups §0.3 | yes, main | yes: compact and noncompact ideals | |
| 1.1 | ProbabilisticAndMetricNumberTheory §4.9a | yes, main | yes | |
| 1.1 | AnalyticNumberTheoryPartII §5.3k | yes, main | yes: quotient measure under the modular condition | |
| 1.1 | BallQuotientsAndComplexHyperbolicLattices §5.1 | yes, main | yes: its second item, for general unimodular second countable L | |
| 1.2 | LieGroups §2.2 | yes, main | yes: closed subgroups are Lie subgroups | the nested roadmap RepresentationTheory/LieGroups |
| 2.1 | RandomClosedSetsAndBooleanModels §1.1 | yes, main | yes: `fellTopology`, `tendsto_fell_iff`, compactness in the second countable case | |
| 2.3 | ProbabilisticAndMetricNumberTheory §4.9b | yes, main | yes: `mahler_relativelyCompact_iff` | |
| 3.1 | LieGroups §§0.2, 1.3, 3.3 | yes, main | yes | the nested roadmap RepresentationTheory/LieGroups |
| 3.2, 4.2 | RealSemisimpleLieGroups §§0.1, 0.3 | yes, main | yes | |
| 4.2 | LieGroups §§0.2, 1.1, 4.3, 4.4, 5.2, 7.4 | yes, main | yes | the nested roadmap RepresentationTheory/LieGroups |
| 5.1 | LieGroups §§1.1, 2.2, 4.1, 4.4, 5.1, 5.2, 6.2, 7.4 | yes, main | yes; §6.2 gives the smooth quotient by a closed subgroup | the nested roadmap RepresentationTheory/LieGroups |
| 5.1 | RealSemisimpleLieGroups §0.3 | yes, main | yes | |
| 5.2 | LieGroups §5.3 | yes, main | yes | the nested roadmap RepresentationTheory/LieGroups |
| Scope | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes, this head | yes | deferral; C05 |
| Scope | AdelicAlgebraicGroups Layer 3; BallQuotientsAndComplexHyperbolicLattices §§4.4, 6.3, Layer 6 | yes, main | yes | deferrals |
| Downstream | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes, this head | uses §§1.1, 1.2, 4.3, 5.1, 5.4 | C01 |

- Downstream use: lattices and the semisimple quotient (5.4, for GeometryOfNumbersAndQuadraticArithmetic §4.2), 8 clauses: connected Lie group → Mathlib `LieGroup`, `ConnectedSpace`; lattice → Tau Ceti `Subgroup.IsLattice`; rad 𝔤 → Mathlib `LieAlgebra.radical`; noncompact part → RealSemisimpleLieGroups §0.3; q → 5.1 with RepresentationTheory/LieGroups §1.1; Ḡ closed in GL(𝔰) → 5.1; M smallest → 5.1; q(Γ) a lattice, proper map with compact M-orbits → 5.4 with 1.2, 4.2, 5.2, 5.3. Not stated in Lean; the docstring's reason (no compact and noncompact parts at the pins) holds.
- Downstream use: the closed-orbit theorem and the smallest closed-orbit subgroup (1.2, for GeometryOfNumbersAndQuadraticArithmetic `finiteVolumeOrbitEnvelope`), 6 clauses: second countable locally compact G → Conventions; Γ discrete → `DiscreteTopology`; H closed → `IsClosed`; H ⊓ Γ a lattice in H → `IsLattice` on `subgroupOf`; HΓ closed with properness → `isClosed_mul_of_isLattice_inf`, `exists_isCompact_of_isLattice_inf`; smallest F → 1.2 with RepresentationTheory/LieGroups §2.2.
- Downstream use: Borel density and irreducible lattices (4.2, 4.3, for GeometryOfNumbersAndQuadraticArithmetic §4.2 and the open LocalRigidityOfRepresentations), 5 clauses: semisimple without compact factors → `LieAlgebra.IsSemisimple` on `GroupLieAlgebra`, `HasNoCompactFactors`; D of finite covolume → `HasFiniteCovolume`; continuous ρ → Mathlib; invariance → `borel_density`; irreducible factors → `IsIrreducibleLattice`, `exists_irreducible_decomposition`.
- Overlap check: read BallQuotientsAndComplexHyperbolicLattices, RealSemisimpleLieGroups, RepresentationTheory/LieGroups (main), LocalRigidityOfRepresentations, GeometricConvergenceOfHyperbolicManifolds, HomogeneousDynamicsOnHyperbolicManifolds (open), and by object RandomClosedSetsAndBooleanModels and GeometryOfNumbersAndQuadraticArithmetic. Fell topology: owner RandomClosedSetsAndBooleanModels §1.1, cited. Chabauty space of closed subgroups: also in GeometricConvergenceOfHyperbolicManifolds §§1.1–1.2 (D01). Zassenhaus neighbourhood in GL_N(ℂ): BallQuotientsAndComplexHyperbolicLattices §4.4, cited. Borel density for unipotent-generated algebraic groups, arithmeticity, rank-one cusps: GeometryOfNumbersAndQuadraticArithmetic §4.2. LocalRigidityOfRepresentations cites §§4.2–4.3 and plans none of it.
- Source locators checked against the text: Morris 14 (Definitions 4.1.16, 4.3.1; Corollaries 4.1.14, 4.4.3, 4.5.2–4.5.6, 4.7.5; Remarks 4.1.15, A7.2; Exercises 4.1#15, 4.4#9; Propositions 4.3.3, 4.4.6, 4.6.3; Theorem 4.5.1); Shah1994 3 (Lemmas 2.1, 2.2; statement and proof of Theorem 1.14 with its citations of Raghunathan 5.22, 5.24, 8.24); Chabauty1950 2 (Lemme 4 and Théorème 1, both on printed p. 148); delaHarpe2008 4 (§II, Proposition 2(i), (ii), (v), (vi) with the comments, §III).
- Library declarations opened at the pins: Tau Ceti `MeasureTheory/Group/Lattice.lean` (`Subgroup.IsLattice` bundles a right invariant Haar measure), `MeasureTheory/Group/ModularCharacter/FiniteCovolume.lean`, `Geometry/Lie/InvariantVectorField/Foliation.lean`; Mathlib `Algebra/Lie/Nilpotent.lean` (`LieAlgebra.maxNilpotentIdeal` is the largest ideal nilpotent as a module, zero for ax+b), `Topology/Sets/VietorisTopology.lean`, `Topology/Algebra/Group/OpenMapping.lean`, `Topology/Compactness/Compact.lean`, `GroupTheory/Commensurable.lean`, `Topology/Algebra/Group/Subgroup.lean`.
- Automatic checks: all passed. Dependency check: `depcheck: 52 roadmaps, 182 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. No change outside the two folders of the pull request.
- Elaboration: `Suggested.lean` elaborates with 20 `sorry` warnings and nothing else. The elaborated types of all 28 declarations were compared with the README; the binders dropped from `HasFiniteCovolume`, `chabauty`, `HasNoCompactFactors` and `IsPositivelyDiagonalizable` are unused by their bodies and carried by every theorem using them.
- Padding, by reading: no declaration restates a definition or follows from one library lemma; `isUniformLattice_iff` is the case C = G of the compactness criterion, kept as Morris's Corollary 4.4.3.

## Not verifiable

- Raghunathan 1972 (Springer): paywalled; every "Chapter" locator unchecked, 5.22, 5.24 and 8.24 checked only as Shah cites them.
- Borel 1960, Mostow 1954 and 1962, Siegel 1945, Auslander 1963, Fell 1962, Furstenberg 1976: behind publisher or JSTOR walls; not read.
- Kazhdan–Margulis 1968, Mal'cev 1949, Zassenhaus 1938, Benedetti–Petronio 1992, Kleinbock–Shah–Starkov 2002: no legal copy found.
- Ownership against open pull requests was checked for the roadmaps named in the overlap line; the other open heads were searched by object name only.

## Source issues

- **Error** in Shah1994 at Lemma 2.2, printed p. 17: the source says a smallest closed subgroup containing L with closed orbit exists in every locally compact second countable G; it should be restricted to Lie groups (fails for ℝ × ℚ_p, Γ = ℤ[1/p], L = ℝ × 0); affects a stated result.
- **Misprint** in Shah1994 at Lemma 2.2, printed p. 17: the source says "cloded subgroups"; it should be closed subgroups; affects nothing.
- **Misprint** in Morris at Exercise 4.4#3, printed p. 55: the source writes the hypothesis as H/Γ being a lattice in H; it should be Γ ∩ H being a lattice in H; affects nothing.

Source independence: 17 passages compared with 4 sources (Morris, Shah1994, Chabauty1950, delaHarpe2008), none shared; the route of 4.3 follows Morris's proof of Proposition 4.3.3 in its order, and Morris's text is dedicated to the public domain; largest share Raghunathan, 15 of about 46 locators; contents compared with Raghunathan's chapter list as the README gives it: independent (Chapters I, VIII, XI, V, II, III, out of order); its text was not read.

Research link: Layers 1, 4 and 5 are the lattice theory that Shah (1994, proof of Theorem 1.14) and Kleinbock–Shah–Starkov (2002, §1.3) use to reduce unipotent dynamics on G/Γ to the semisimple quotient, consumed by GeometryOfNumbersAndQuadraticArithmetic §4.2; Kazhdan–Margulis (1968) bounds covolumes below; README and Shah1994 line 514.

Scope: mainstream mathematics — Raghunathan, Discrete Subgroups of Lie Groups (Springer Ergebnisse 68, 1972); Chabauty (Bull. Soc. Math. France 78, 1950; read on Numdam); Morris, Introduction to Arithmetic Groups (Deductive Press 2015; arXiv text read); Auslander, Borel, Mostow, Kazhdan–Margulis as the README gives them, not opened. Authors unrelated to the pull request's author.

## For the human reviewers

- Licence: the route of 4.3 (README lines 504–511) follows Morris's proof of Proposition 4.3.3 step by step; Morris's arXiv v6 text carries a public-domain dedication, so no finding was raised.
- Not tested: Raghunathan 1972, the source with the largest share of the locators, could not be read; wording and arrangement were checked only against its chapter list as the README gives it.
