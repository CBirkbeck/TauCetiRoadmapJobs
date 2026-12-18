# Review of LatticesInLieGroups (pull request #7217 at e13ed23)
**Verdict:** needs changes

**Summary.** Changes are needed, for six findings:

- The overview's semisimple-quotient headline names the *largest* closed normal subgroup with a semisimple, centre-free quotient without compact factors. That subgroup is always G, so the headline would make every lattice uniform; §5.1 correctly says *smallest*.
- Layer 2 restates the Fell topology, which RandomClosedSetsAndBooleanModels already owns on main. An open roadmap also plans the Chabauty space of closed subgroups.
- Five headlines can be stated at the pins but are missing from `Suggested.lean`: Kazhdan–Margulis, Borel density, Auslander, Chabauty's compactness theorem and the normal-subgroup criterion. The docstring wrongly calls the first three unstatable.
- The citation of BallQuotientsAndComplexHyperbolicLattices §5.1 claims a generality that section does not state.
- The irreducibility criterion of 4.3 fails for the trivial group.
- One proof sketch in 1.2 follows Shah's proof clause by clause.

There are eight small corrections and three format notes. One licence fact is left for the human reviewers.

## R01 (P2) — The overview's semisimple-quotient headline uses the largest closed normal subgroup with a semisimple, centre-free quotient without compact factors; that subgroup is G itself, so the headline asserts that every lattice is uniform

A reader who takes the overview at its word gets M = G and Ḡ trivial for every G. The overview says "its largest closed normal subgroup with a semisimple, centre-free quotient" (README line 10) and "by the largest closed normal subgroup M with Ḡ semisimple, centre-free and without compact factors" (line 44).

The trivial quotient qualifies: the roadmap's own Check in 5.1 takes Ḡ trivial for G = SO(3) × ℝ. So "largest" always gives M = G. For G = SL₂(ℝ) and Γ = SL₂(ℤ), the two candidates are {±1} and G. With M = G, the clause "M ∩ Γ is a uniform lattice in M" says that SL₂(ℤ) is uniform, which the third Check of 1.2 refutes. Section 5.1 (line 512) and Shah's statement of Theorem 1.14 (Shah1994 line 501) both take the smallest such subgroup.

Repair: replace "largest" by "smallest" in both places.

## R02 (P2) — Layer 2's topology on closed sets is already owned by RandomClosedSetsAndBooleanModels §1.1 on main, and the Chabauty space of closed subgroups is planned a second time by GeometricConvergenceOfHyperbolicManifolds §§1.1–1.2 (open pull request #7235)

Two owners of one object lead to two incompatible topologies on `Closeds X` and two proofs of the same compactness theorem.

`TauCetiRoadmap/RandomClosedSetsAndBooleanModels/README.md` (lines 130–152, on main) already covers the first three bullets of 2.1:

- it defines `fellTopology` on `Closeds E` with the same subbasis as 2.1;
- it states Kuratowski convergence as `tendsto_fell_iff`, the sequential form included through VariationalAnalysisAndMetricRegularity §1.1;
- it states that the topology is compact, Hausdorff and second countable for a locally compact, second countable Hausdorff space (`compactSpace_t2Space_secondCountable_fell`).

Its `Suggested.lean` declares all three (lines 201–224).

GeometricConvergenceOfHyperbolicManifolds at #7235 (README lines 132–191) states the same objects again:

- the same topology on `Closeds X`, through the embedding into the Vietoris hyperspace of `OnePoint X`;
- its compactness, Hausdorffness and metrizability, and the Kuratowski criterion;
- that the closed subgroups form a closed subset, hence a compact Hausdorff space;
- continuity of conjugation.

This is the content of 2.1 and of the first two bullets of 2.2.

Repair:

- **In 2.1:** cite RandomClosedSetsAndBooleanModels §1.1 for the topology, its compactness and Hausdorffness in the second countable case, and Kuratowski convergence. Keep here what it lacks: compactness for every X, the `OnePoint` embedding, and the closed hit and miss sets. Add it to 2.1's Needs line and to the supplier contracts; it is on main, so there is no ordering problem.
- **For the space of closed subgroups:** one of the two open roadmaps should own it and the other cite it. This roadmap is the general theory and sits earlier in the merge order, so it is the natural owner; the other pull request would then cite 2.2.

## R03 (P2) — Five headlines that are statable at the pins are absent from `Suggested.lean`, and the docstring's reason for three of them is wrong

`Suggested.lean` is the acceptance test, so a finished roadmap could pass it without Kazhdan–Margulis, Borel density or Chabauty's theorem. The module docstring (lines 22–25) calls 3.2, 4.2 and 5.3 unstatable because "the pins have no radical, compact part or semisimple quotient of a Lie group". The pins do provide what these statements need:

- **Kazhdan–Margulis (3.2) and Borel density (4.2)** need only a connected Lie group with semisimple Lie algebra and no compact factors.
  - Mathlib has the Lie algebra of a Lie group, `GroupLieAlgebra`, with its `LieRing` and `LieAlgebra` instances (`Mathlib/Geometry/Manifold/GroupLieAlgebra.lean`), at exactly the smoothness `minSmoothness ℝ 3` the file uses.
  - Mathlib also has `LieAlgebra.IsSemisimple` and `killingForm`.
  - "No compact factors" is then a one-line predicate: no nonzero ideal on which the Killing form is negative definite.
- **Auslander's theorem**, in the generality 5.3 states it (any closed connected solvable normal R), needs no Lie algebra at all.
- **The radical of a Lie group** is one line, contrary to the docstring: Tau Ceti's `LieSubalgebra.integralLeafSubgroup` (`TauCeti/Geometry/Lie/InvariantVectorField/Foliation.lean`) applied to Mathlib's `LieAlgebra.radical` of the left-invariant derivations.
- **Chabauty's theorem (2.3)**, that is, lower semicontinuity of covolume on 𝒟_U and compactness of {Γ ∈ 𝒟_U : covol(Γ) ≤ c}, uses only carriers the file already has.
- **The normal-subgroup criterion `isLattice_inf_normal_iff` (1.2)** likewise uses only existing carriers. Both are headlines of the overview, and neither is stated or named in the docstring.

Written against the pins, all of these statements (and the one-line radical) elaborate with `sorry` as the only warning. Two of them:

```lean
theorem auslander [ConnectedSpace G] (R : Subgroup G) [R.Normal] (hR : IsClosed (R : Set G))
    (hRc : IsConnected (R : Set G)) [Group.IsSolvable R] (H : Subgroup G) (hH : IsClosed (H : Set G))
    (hH0 : Group.IsSolvable (Subgroup.connectedComponentOfOne H)) :
    Group.IsSolvable (Subgroup.connectedComponentOfOne
      ((H.map (QuotientGroup.mk' R)).topologicalClosure)) := by sorry
def HasNoCompactFactors : Prop := ∀ I : LieIdeal ℝ (GroupLieAlgebra 𝓘(ℝ, E) G),
    (∀ x ∈ I, x ≠ 0 → killingForm ℝ (GroupLieAlgebra 𝓘(ℝ, E) G) x x < 0) → I = ⊥
theorem kazhdan_margulis [ConnectedSpace G] [LieAlgebra.IsSemisimple ℝ (GroupLieAlgebra 𝓘(ℝ, E) G)]
    (h : HasNoCompactFactors (E := E) G) : ∃ U ∈ 𝓝 (1 : G), ∀ Γ : Subgroup G, DiscreteTopology Γ →
      ∃ g : G, ∀ γ ∈ Γ, g * γ * g⁻¹ ∈ U → γ = 1 := by sorry
```

Repair:

- State 2.3's two theorems, `isLattice_inf_normal_iff`, Auslander's theorem, Kazhdan–Margulis and the subspace form of Borel density, with the no-compact-factors predicate as the one definition they need.
- Correct the docstring so that it names only what remains unstated (the semisimple quotient of 5.1 and 5.4) and why. Mostow's nilradical theorem of 5.2 should be named there too if it is not stated.

## R04 (P2) — BallQuotientsAndComplexHyperbolicLattices §5.1 is cited for the finite-index, commensurability, conjugation and uniformity statements "for every unimodular second countable locally compact group", but only its overgroup statement is general

The finite-index calculus of 1.1 is treated as supplied, but most of it is not stated in that generality anywhere. The roadmap says these statements are "BallQuotientsAndComplexHyperbolicLattices §5.1, stated there for every unimodular second countable locally compact group" (README lines 125–127), and its supplier contract repeats this (line 703).

BallQuotientsAndComplexHyperbolicLattices §5.1 (its README lines 338–354, the same on main) works in G = PU(1,n):

- its first bullet (finite index, commensurability) is about that G;
- its third bullet (conjugates, "G being unimodular") is about that G too;
- only its second bullet is stated for a general unimodular second-countable locally compact L: a discrete subgroup containing a lattice is a lattice and contains it with finite index;
- invariance of uniformity is not stated there at all.

Repair:

- State in 1.1, as this roadmap's own and for unimodular lcsc G, that a subgroup of finite index in a lattice is a lattice (Morris, Corollary 4.1.14(2), for the book's groups), that commensurable discrete subgroups are lattices together, and that uniformity passes both ways.
- Cite BallQuotientsAndComplexHyperbolicLattices §5.1 only for the overgroup statement, and narrow line 703 accordingly. Conjugates are already a bullet of 1.1.

## R05 (P2) — The irreducibility criterion of 4.3 is false for the trivial group

The criterion reads "Γ is irreducible exactly when no subgroup of finite index in Γ is a product Γ₁ × Γ₂ of lattices in the factors of a direct product decomposition G = G₁ × G₂ with both factors nontrivial" (lines 461–464). Take G = 1 and Γ = 1:

- the definition (line 459, "and G ≠ 1") makes Γ not irreducible;
- the right-hand side holds vacuously, since there is no decomposition with both factors nontrivial.

Repair: "for G ≠ 1, Γ is irreducible exactly when …". The existing Check on the trivial group can then say that the criterion excludes it.

## R06 (P2) — The proof sketch of `isClosed_orbit_inf` (1.2, lines 163–166) follows Shah's proof of Lemma 2.2 clause by clause

The roadmap may not carry a source's expression, and Shah's thesis states no open licence. Shah1994 lines 778–785 (Lemma 2.2, printed pp. 17–18) has the same sequence: a neighbourhood Ω with the same three conditions in the same order (ΩΩ⁻¹ meets the stabilizer trivially, Fz ∩ Ωz = (F ∩ Ω)z, Hz ∩ Ωz = (H ∩ Ω)z), the same identity for F ∩ H ∩ Ω, openness of the orbits, and closedness as the complement of the union of the others. The shared runs are the formulas and the phrase "neighbourhood Ω of the identity"; the connecting words are exchanged.

Repair: replace the sketch with a route in the roadmap's own terms, for example:

> For every z ∈ Fz ∩ Hz: by the first item the orbit maps of F and H at z are homeomorphisms onto the closed orbits, and G_z is discrete. So a point of Fz ∩ Hz near z is fz = hz with f ∈ F and h ∈ H near the identity. Then h⁻¹f ∈ G_z is near the identity, hence trivial, and the point lies in (F ⊓ H)z. Each (F ⊓ H)-orbit is therefore open in Fz ∩ Hz, and, the orbits partitioning it, also closed.

## C01 — The downstream-consumers paragraph names only §1.2 and §5.4, while GeometryOfNumbersAndQuadraticArithmetic §4.2 also uses §§1.1 and 5.1

The paragraph is at lines 626–628. At this head GeometryOfNumbersAndQuadraticArithmetic cites §§1.1, 1.2, 5.1 and 5.4 (its README lines 1277 and 3154). Add §1.1 (finite index, products, compact kernels) and §5.1 (the semisimple quotient).

## C02 — Finite generation of uniform lattices is attributed to a corollary that proves it only for the book's groups, and by another route

Section 1.2 (lines 204–207) states finite generation for compactly generated G and attributes it to Morris, Corollary 4.7.5. That corollary concerns the book's standing groups (linear, semisimple, finitely many components) and is proved through coarse fundamental domains (Proposition 4.7.4), not by the argument given.

The argument given is correct in the stated generality: with s_i k_{i−1} = k_i γ_i one gets γ = k_n γ_n ⋯ γ_1, and k_n ∈ Γ ∩ K ⊆ Γ ∩ K⁻¹SK. Say that Morris covers the semisimple case, or cite a source for the general form.

## C03 — Some targets carry no locator, and Chabauty 1950 is cited without its theorem

Three targets have no source locator:

- section 2.2 as a whole;
- section 5.1 as a whole;
- in 1.2, the statement that H ⊓ Γ is a uniform lattice in H when Γ is uniform and HΓ is closed.

For 2.3, the relevant statement in Chabauty 1950 is Théorème 1, p. 148: under a common open V and bounded covolume, a subsequence converges to a lattice G with G ∩ V = {e} and m(G) ≤ lim inf. It is stated for σ-compact unimodular groups satisfying his axiom (M).

## C04 — `isClosed_setOf_inter_eq_singleton` holds by unfolding the definitions

This is `Suggested.lean` line 117. For 1 ∈ U, the set {H | H ∩ U = {1}} is the complement of {H | (H ∩ (U ∖ {1})).Nonempty}, which is the preimage of a generating open set of `fell` (U ∖ {1} is open by T₁). As a target it asks an implementer for little. Either mark it as a sanity check of the definition, or let the 2.3 statements of R03 replace it.

## C05 — The overview's Chabauty headline needs an *open* neighbourhood

The overview (line 24) speaks of "a fixed neighbourhood of the identity", but the set is closed only for an open one, as 2.3 assumes. In ℝ with U = [−1, 1], the subgroups (1 + 1/n)ℤ meet U only in 0 and converge to ℤ, which meets U in {−1, 0, 1}. Say "a fixed open neighbourhood".

## C06 — Two Needs lines omit a section their routes use

- **In 1.2:** `exists_smallest_closed_orbit_subgroup` argues by the dimension of closed subgroups and the openness of identity components, which is RepresentationTheory/LieGroups §2.2. The Needs line of 1.2 (line 209) does not list it.
- **In 5.1:** the section proves that G ⧸ `Lie.radical G` is a Lie group, which needs the smooth quotient by a closed subgroup of RepresentationTheory/LieGroups §6.2. That section is cited neither in 5.1 nor in the supplier contracts.

## C07 — The `Suggested.lean` docstring undercounts the definitions with real bodies

Line 13 says that three definitions have real bodies; `IsPositivelyDiagonalizable` is a fourth.

## C08 — The pull request's description misstates what GeometryOfNumbersAndQuadraticArithmetic now cites from this roadmap

The description says that §4.2's "needs and supplier contracts now cite `LatticesInLieGroups` for the closed-orbit theorem and the compactness criterion". At this head they cite §§1.1, 1.2, 5.1 and 5.4, and the contract (its README line 3154) does not mention the compactness criterion. Suggested text: "now cite `LatticesInLieGroups` §§1.1, 1.2, 5.1 and 5.4 for the calculus of lattices, the closed-orbit theorem and the semisimple quotient."

## N01 — README names do not match the declared Lean names

The README names `TopologicalSpace.fell X` (line 231) and `Subgroup.HasFiniteCovolume H` / `Γ.HasFiniteCovolume` (lines 98, 105). `Suggested.lean` declares `fell` and `HasFiniteCovolume` in `TauCetiRoadmap.LatticesInLieGroups`, so a reader searching for the README's names finds nothing. Use the declared names.

## N02 — Chapter-level locators to Raghunathan stand for several results each

"Raghunathan, Chapter I" stands for six different results and "Chapter VIII" for three. Theorem numbers would help. For instance, ComplexKahlerGeometry §8.2 already cites Raghunathan Theorem 1.13, p. 23, for the closed-orbit statement, and Shah cites 5.22 for the irreducible decomposition.

## N03 — A Check could show why the smallest closed-orbit subgroup of 1.2 needs a Lie group

Take G = ℝ × ℚ_p, Γ = ℤ[1/p] embedded diagonally, and L = ℝ × {0}. Each ℝ × p^kℤ_p has a closed orbit through the identity coset, since its product with Γ is G. Their intersection ℝ × {0} does not, since the image of Γ in ℚ_p is dense, so there is no smallest such subgroup.

## Questions for the author

- Does Furstenberg 1976 treat positively diagonalizable elements, and closed subgroups of finite covolume in an arbitrary locally compact group, as the attribution in 4.1 suggests? The paper could not be opened: its DOI did not resolve.
- Which statement of Kleinbock–Shah–Starkov §1.3f does 5.4 rely on? No legal copy of the handbook chapter was found.

## Verified sound

| statement | instances tried | values computed (each side) | result, change |
|---|---|---|---|
| 1.1 finite covolume, towers | ℤ² ≤ ℝ×ℤ ≤ ℝ²; {0} ≤ ℤ ≤ ℝ; ax+b in itself | two circles, product finite; ℤ/{0} infinite so {0} fails in ℝ; point has mass 1 while Δ ≠ 1 | holds; Checks true |
| 1.1 `hasFiniteCovolume_iff_isLattice` | trivial G; ℤ ⊂ ℝ | point: Dirac ↔ lattice; covol 1 on both sides; finite covolume forces Δ = 1 (Tau Ceti FiniteCovolume.lean) | holds |
| 1.1 compact kernels | ℝ → ℝ/√2ℤ, Γ = ℤ | image {n mod √2} dense, not discrete; kernel √2ℤ not compact | Check true |
| 1.1 overgroups, finite index | BallQuotients §5.1 bullets | bullet 2 general L; bullets 1, 3 PU(1,n); uniformity absent | R04 |
| 1.2 compactness criterion | C = ∅; compact G, finite Γ; H = ℝ, Λ = {0} | ∅: both true; G(Γ∖1)G⁻¹ compact, misses 1; ℝ not compact, right side true | holds; negative Check correct |
| 1.2 `isUniformLattice_iff` | SL₂(ℤ), conjugates by diag(2⁻ⁿ, 2ⁿ) | [[1,1],[0,1]] ↦ [[1, 2^(−2n)],[0,1]] → 1, not uniform | Check true |
| 1.2 closed-orbit theorem | upper unipotent N, diagonal A in SL₂(ℝ) | N ∩ Γ ≅ ℤ, closed horocycle; A ∩ Γ = {±1}, AΓ closed (Morris Ex. 4.4#4) | holds; Checks true |
| 1.2 `isLattice_inf_normal_iff` | ℤ² ⊂ ℝ², N = ℝ×0, N = √2-line | ℝ×0: N ∩ Γ = ℤ, NΓ closed, image ℤ; √2-line: all three fail, image ℤ+√2ℤ | equivalence holds |
| 1.2 smallest closed-orbit subgroup | Lie G; ℝ × ℚ_p | Lie: F₁⁰ ⊆ F_∞, union of open F₁⁰-orbits closed; ℝ×ℚ_p: ∩(ℝ×p^kℤ_p) = ℝ×0 not closed | holds as stated (Lie); N03 |
| 1.2 `isClosed_orbit_inf` | Shah Lemma 2.2 | open-and-closed orbits verified; sketch parallels Shah's proof step by step | R06 |
| 2.1 Fell topology | {n}, [−n,n], (1/n)ℤ in ℝ; T₁ X | {n} → ∅ (Vietoris: ∅ isolated); ∅ isolated ⇔ compact K meets all nonempty closed ⇔ K = X | Checks true; R02 |
| 2.2 `ClosedSubgroup ℝ` | aℤ, (1/n)ℤ, nℤ | aℤ ↦ a, ℝ ↦ 0, {0} ↦ ∞ onto [0,∞]; (1/n)ℤ → ℝ; nℤ → {0} | Checks true |
| 2.2 `isClosed_setOf_inter_eq_singleton` | U = (−ε, ε) ⊂ ℝ | set = {aℤ : a ≥ ε} ∪ {{0}} = complement of the hit set of U∖{0} | holds by unfolding; C04 |
| 2.3 covolume l.s.c., compactness | 𝒟_U in ℝ; ℤ(1,0)+ℤ(0,n) in ℝ² | covol a → ∞ at {0}; limit ℤ×0 has covol ∞ ≥ lim n | holds; Checks true; absent from Lean (R03) |
| overview 𝒟_U | U = [−1, 1] ⊂ ℝ | (1+1/n)ℤ ∈ 𝒟_U converge to ℤ ∉ 𝒟_U | needs open U; C05 |
| 3.1 Zassenhaus | ℝ; conjugated SL₂(ℤ); dense free subgroup of SO(3) | abelian; [[1, 2^(−2n)b],[0,1]] commute; closure of ⟨Γ ∩ U⟩ = SO(3), not nilpotent | holds; Checks true |
| 3.2 Kazhdan–Margulis | SO(3)×SL₂(ℝ) with C_n×SL₂(ℤ); (2,3,7) | covol = vol SO(3)·(π/3)/n → 0; 2π(1−1/2−1/3−1/7) = π/21 | holds; Checks true; R03 |
| 4.1 invariance | −1 on ℝ, G = {±1}; SO(2); diag(e^t, e^(−t)), D = {0} | 1 is D-fixed, not G-fixed; rotations excluded; D = {0} has infinite covolume | holds; negative Checks correct |
| 4.1 Zariski closure | ρ(t) = e^t on ℝ, D = ℤ | closure of {eⁿ} in End ℝ is ℝ ∋ 0, a monoid; in 4.2 det ρ = 1 so a group | holds as used |
| 4.2 Borel density, consequences | SL₂(ℤ); universal cover of SL₂(ℝ) | centralizer {±1}, normalizer SL₂(ℤ); centre ℤ, Γ ∩ Z of finite index | holds; Checks true; R03 |
| 4.3 irreducible lattices | G = 1; SL₂(ℤ[√2]) | G = 1: definition false, criterion's right side vacuously true; ±σ₁(γ) = ±1 ⇒ γ = ±1 | R05; Check on SL₂(ℤ[√2]) true |
| 5.1 semisimple quotient | SL₂⋉ℝ², GL₂⁺, U(2), universal cover | M = {±1}⋉ℝ²; M = ℝ^×·1; M = U(2); M = centre ℤ | 5.1 correct; overview's "largest" gives M = G (R01) |
| 5.2 Mostow | Sol = ℝ ⋉_A ℝ²; ax+b | nilradical ℝ² (ad eigenvalues ±log λ ≠ 0), Γ ∩ ℝ² = ℤ²; {a = 1}: quotient mass ∞ | holds; Checks true |
| 5.3 Auslander | E(3)⁰ lattices; irrational line in ℝ²; H = SL₂⋉ℝ² | image finite (Bieberbach); closure ℝ, solvable, not discrete; H⁰ not solvable | holds; Checks true; R03 |
| 5.4 lattice in semisimple quotient | SO(3)×ℝ, Γ = ⟨(k,1)⟩; SL₂⋉ℝ² | Γ ∩ ℝ = {1}, Γ uniform in M₁ = G; fibres ℝ²/ℤ² | holds; Checks true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProbabilisticAndMetricNumberTheory §4.9a | yes, main | yes: topology of G/Γ, `lattice_unimodular`, `lattice_invariant_probability_unique` | |
| 1.1 | AnalyticNumberTheoryPartII §5.3k | yes, main | yes: quotient measure under the modular condition, stages, inversion | inversion stated for discrete Γ; 1.1 inverts itself |
| 1.1 | BallQuotientsAndComplexHyperbolicLattices §5.1 | yes, main | only the overgroup statement | R04 |
| 2.3 | ProbabilisticAndMetricNumberTheory §4.9b | yes | yes: `mahler_relativelyCompact_iff` | |
| 3.1 | LieGroups §§0.2, 1.3, 3.3 (folder RepresentationTheory) | yes | yes | |
| 3.2, 4.2 | RealSemisimpleLieGroups §§0.1, 0.3 | yes | yes: Cartan decomposition with existence, compact and noncompact ideals | |
| 4.2 | LieGroups §§0.2, 1.1, 4.3, 4.4, 5.2, 7.4 (folder RepresentationTheory) | yes | yes: integration, normal subgroups, ker Ad = Z(G), compact simply connected group | |
| 5.1 | LieGroups §§1.1, 2.2, 4.1, 4.4, 5.1, 5.2, 7.4 (folder RepresentationTheory) | yes | yes | quotient Lie group needs §6.2 (C06) |
| 5.1 | RealSemisimpleLieGroups §0.3 | yes | yes | |
| 5.2 | LieGroups §5.3 (folder RepresentationTheory) | yes | yes: global coordinates on simply connected nilpotent groups | |
| Scope | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes, head and main | yes: `borel_density_unipotent_generated` | deferral, not supply |
| Scope | AdelicAlgebraicGroups Layer 3 | yes | yes | |
| Scope | BallQuotientsAndComplexHyperbolicLattices §§4.4, 6.3, Layer 6 | yes | yes | |
| Downstream | GeometryOfNumbersAndQuadraticArithmetic §4.2 | yes, head | uses §§1.1, 1.2, 5.1, 5.4 | C01 |

- Downstream use: `isLattice_map_semisimpleQuotient` (5.4, consumed by GeometryOfNumbersAndQuadraticArithmetic §4.2), 8 clauses. Connected Lie group → Mathlib `LieGroup`, `ConnectedSpace`. Lattice → Tau Ceti `Subgroup.IsLattice`. 𝔤, rad 𝔤 → Mathlib `GroupLieAlgebra`, `LieAlgebra.radical`. 𝔰 → RealSemisimpleLieGroups §0.3. q by Ad → RepresentationTheory/LieGroups §1.1 with 5.1. Ḡ closed in GL(𝔰) → 5.1 with RepresentationTheory/LieGroups §2.2. G ⧸ R a Lie group → 5.1 (route needs §6.2, C06). q(Γ) a lattice with proper fibration → 5.4 with 1.2.
- Downstream use: the closed-orbit theorem and the smallest closed-orbit subgroup (1.2, consumed by GeometryOfNumbersAndQuadraticArithmetic `finiteVolumeOrbitEnvelope`), 6 clauses. lcsc G → Conventions. Γ discrete → `DiscreteTopology`. H closed → `IsClosed`. H ⊓ Γ a lattice in H → Tau Ceti `IsLattice` on `subgroupOf`. HΓ closed with properness → `isClosed_mul_of_isLattice_inf`, `exists_isCompact_of_isLattice_inf`. Smallest F → 1.2 with dimension from RepresentationTheory/LieGroups §2.2 (C06).
- Downstream use: Borel density (4.2, consumed by LocalRigidityOfRepresentations at its open head), 5 clauses. Semisimple without compact factors → Mathlib `GroupLieAlgebra`, `LieAlgebra.IsSemisimple`, RealSemisimpleLieGroups §0.3. D of finite covolume → `HasFiniteCovolume`. Continuous ρ → Mathlib. Generation by exp 𝔭 → 4.2 with RealSemisimpleLieGroups §0.1. Invariance → 4.1. Statable but not stated in Lean (R03).
- Overlap check: read BallQuotientsAndComplexHyperbolicLattices (main), RealSemisimpleLieGroups, AdelicAlgebraicGroups, LocalRigidityOfRepresentations, GeometricConvergenceOfHyperbolicManifolds and HomogeneousDynamicsOnHyperbolicManifolds, and, by object search, RandomClosedSetsAndBooleanModels, GeometryOfNumbersAndQuadraticArithmetic and ComplexKahlerGeometry. What they share with this roadmap:
  - The Fell topology on closed sets: owner RandomClosedSetsAndBooleanModels §1.1 (R02).
  - The Chabauty space of closed subgroups: also in GeometricConvergenceOfHyperbolicManifolds §§1.1–1.2 (R02).
  - The Zassenhaus neighbourhood in GL_N(ℂ): BallQuotientsAndComplexHyperbolicLattices §4.4, cited.
  - Borel density for unipotent-generated algebraic groups: GeometryOfNumbersAndQuadraticArithmetic §4.2, cited as its owner.
  - Lattices in nilpotent groups: used as cited Raghunathan inputs by ComplexKahlerGeometry §8.2, not owned there, so no conflict.
- Source locators checked against the text:
  - Morris, 12: Definitions 4.1.9, 4.1.16, 4.3.1; Propositions 4.1.18, 4.3.3, 4.4.6, 4.6.3; Corollaries 4.4.3, 4.5.2–4.5.6, 4.7.5; Theorem 4.5.1; Exercise 4.4#9.
  - Shah1994, 3: Lemmas 2.1, 2.2, and the proof of Theorem 1.14 with its citation of Raghunathan 8.24 and 5.22.
  - Chabauty1950, 1: Théorème 1.
- Library declarations opened at the pins:
  - Tau Ceti: `MeasureTheory/Group/Lattice.lean`, `ModularCharacter/FiniteCovolume.lean`, `Geometry/Lie/InvariantVectorField/Foliation.lean`, `Geometry/Lie/Adjoint/Module.lean`.
  - Mathlib: `GroupLieAlgebra.lean`, `VietorisTopology.lean`, `ClosedSubgroup.lean`, `Commensurable.lean`, `Conservative.lean`, `ExteriorAlgebra/Basic.lean`, `Compactness/Compact.lean` (`compactSpace_generateFrom`), `Lie/Solvable.lean`, `ModularCharacter.lean`, `OpenMapping.lean`, `Lie/TraceForm.lean`.
- Cross-roadmap citations resolved: 14 (the table above), against main and, for GeometryOfNumbersAndQuadraticArithmetic, this head.
- Automatic checks and elaboration:
  - The worker's automatic checks all passed.
  - Dependency check: `depcheck: 45 roadmaps, 154 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
  - `Suggested.lean` elaborates with 11 `sorry` warnings and nothing else.
  - `#check @` of all 15 declarations matches the README statements. The binders dropped from `HasFiniteCovolume`, `chabauty` and `IsPositivelyDiagonalizable` are unused by their bodies, and every theorem using them carries them.
  - The one-tactic probe was done by reading: C04. `isUniformLattice_iff` is the case C = univ of `isCompact_closure_image_iff`, kept as Morris's Corollary 4.4.3 (no remark).

## Not verifiable

- Raghunathan 1972, Springer: paywalled (DOI prefix 10.1007); every "Chapter" locator unchecked.
- Borel 1960, Mostow 1954 and 1962, Siegel 1945 (Annals), Auslander 1963 (Amer. J. Math., JSTOR): no legal copy found.
- Kazhdan–Margulis 1968 and Mal'cev 1949: no legal copy found.
- Fell 1962: the publisher's page refused access.
- Furstenberg 1976: the DOI did not resolve.
- Kleinbock–Shah–Starkov 2002 (Handbook, Elsevier): no legal copy found.
- Benedetti–Petronio 1992 and Zassenhaus 1938: paywalled.

## Source issues

- **Error** in Shah1994 at Lemma 2.2, printed p. 17: the source says a smallest closed subgroup containing L with closed orbit through x exists in every locally compact second countable G; it should be restricted to Lie groups, since it fails for G = ℝ × ℚ_p, Γ = ℤ[1/p] diagonal, L = ℝ × 0; affects a stated result.
- **Misprint** in Shah1994 at Lemma 2.2, printed p. 17: the source says "cloded subgroups"; it should be closed subgroups; affects nothing.
- **Misprint** in Morris at Exercise 4.4#3, printed p. 55: the source writes the hypothesis as H/Γ being a lattice in H; it should be Γ ∩ H being a lattice in H; affects nothing.
- **Misprint** in Morris at the proof of Theorem 4.5.1(1), printed p. 61: the source says u is ρ(Γ)-invariant; it should be the vector v; affects nothing.
- **Misprint** in Morris at the proof of Lemma 4.6.1, printed p. 60: the source defines A_ε by a point a but states the condition on x; it should use one letter; affects nothing.
- **Misprint** in Morris at the proof of Proposition 4.7.4, printed p. 64: the source concludes that ⟨S⟩ equals the tile F; it should be ⟨S⟩ = Λ; affects nothing.

Source independence: 16 passages compared with 3 sources (Morris, Shah1994, Chabauty1950).

- One proof sketch follows Shah's proof of Lemma 2.2 clause by clause (R06).
- The route of 4.3 follows Morris's proof of Proposition 4.3.3 step by step in its notation, and Morris's text carries a CC0 public-domain dedication (its printed p. 43).
- The largest share of the locators is Raghunathan's, 15 of about 44.
- Contents compared with Raghunathan's chapter list as the README gives it: independent. The layers draw on Chapters I, VIII, XI, V, II and III out of order. Its text was not read.

Research link: Layers 1, 4 and 5 are the lattice theory that Shah (1994, proof of Theorem 1.14) and Kleinbock–Shah–Starkov (2002, §1.3) use to reduce unipotent dynamics on G/Γ to the semisimple quotient, consumed here by GeometryOfNumbersAndQuadraticArithmetic §4.2; Kazhdan–Margulis (1968) is the lower bound on covolumes; README motivation and Shah1994 line 514.

Scope: mainstream mathematics — Raghunathan, Discrete Subgroups of Lie Groups (Springer Ergebnisse 68, 1972; publisher from its DOI), Chabauty (Bull. SMF 78, 1950; read on Numdam), Auslander (Amer. J. Math. 85, 1963; DOI resolves to JSTOR); Borel, Kazhdan–Margulis and Mostow as the README gives them, not opened.

## For the human reviewers

- Licence: the route of 4.3 (README lines 468–475) follows Morris's proof of Proposition 4.3.3 step by step, in Morris's notation. Morris's arXiv v6 text carries a CC0 public-domain dedication (its printed p. 43), so no finding was raised.
- Not tested: Raghunathan 1972, the source with the largest share of the locators, could not be read. Wording and arrangement were not checked against it, only against its chapter list as the README gives it.
