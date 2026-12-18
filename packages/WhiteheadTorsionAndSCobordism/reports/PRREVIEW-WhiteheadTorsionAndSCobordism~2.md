# Review of WhiteheadTorsionAndSCobordism (pull request #7153 at bef3f02)
**Verdict:** needs changes

**Summary.** Needs changes, for one finding. The four findings of the previous review are repaired and the mathematics of the stated results checks out. The finding is one of ownership: §§4.1–4.2 plan as their own targets the Hilbert cube theory (Z-sets, Anderson's extension theorem, homogeneity, `X × Q` a Q-manifold, cell-like maps between Q-manifolds are near-homeomorphisms) that the open HilbertCubeAndZSets and HilbertCubeManifolds roadmaps of pull request #7209 own, and neither side cites the other. There are five small corrections and one format note, none blocking. Nothing is left for a human to decide beyond one unread source.

## R01 (P2) — §§4.1–4.2 plan Hilbert cube theory that the open HilbertCubeAndZSets and HilbertCubeManifolds roadmaps own

As the texts stand, an implementer finds the same theorems planned twice, in two generalities, with no single owner. §4.1 (lines 338–343) says "Prove: Q is homogeneous; … every homeomorphism between Z-sets of Q extends to a homeomorphism of Q (Anderson's homeomorphism extension theorem); for a finite CW complex X, `X × Q` is a Q-manifold (West)". §4.2 (lines 355–357) rests on "a cell-like map between Q-manifolds is a near-homeomorphism". The Scope (lines 535–536) claims "Hilbert cube manifolds as far as Chapman's theorem needs them".

Pull request #7209 adds, at its head, `TauCetiRoadmap/HilbertCubeAndZSets/README.md`, which owns `Q`, Z-sets in ANRs (§§2.1–2.2), Anderson's homeomorphism extension theorem (§3.1) and the homogeneity of `Q` (§3.2) (its Scope, "This roadmap owns", third bullet). It also adds `TauCetiRoadmap/HilbertCubeManifolds/README.md`, which owns Q-manifolds (§1.1), the corollary of §3.1 that a cell-like map between Q-manifolds is a near-homeomorphism, West's theorem for locally finite simplicial complexes (§4.1) and Edwards's theorem that `X × Q` is a Q-manifold for every compact ANR X (§4.2). Its Scope puts "Chapman's theorem on the topological invariance of Whitehead torsion, handle straightening" outside it, so Chapman's theorem of §4.3 is this roadmap's alone. Neither README cites the other.

Repair: in §§4.1–4.2 cite those sections instead of planning the statements (HilbertCubeAndZSets §§2.2, 3.1 and 3.2; HilbertCubeManifolds §§1.1, 3.1 and 4.2, the last covering finite CW complexes as compact ANRs), list both roadmaps in the supplier contracts and the Needs lines, move the item from "owns" to "does not own" in the Scope, and name #7209 as a dependency in the description. What stays here is what only this roadmap needs: that an elementary collapse times `id_Q` is homotopic to a homeomorphism (§4.2), and §4.3. The Check of §4.1 can stay. If this roadmap is instead meant to merge first, say so in the description and keep §4.1 to the statements, with the other two roadmaps citing them; the choice is the author's, but one owner is needed.

## C01 — The doubling Check of §5.5 needs W orientable

In the second Check of §5.5 (lines 518–520), "For `π₁ W` finite abelian and n even, `τ̄ = τ`" restates its hypotheses without the trivial orientation character of the Check's first sentence. With a nontrivial character the bar is the twisted involution of Conventions 3, and Milnor's own Remark (*Whitehead torsion*, p. 398) gives `π = ℤ/8` with `t* = −t⁻¹` and a unit u of infinite order with `u* = u⁻¹`: there `τ + τ̄ = 0` for `τ = [u] ≠ 0`, so the double of a non-product is a product. Lemma 6.7 (p. 375) is for the untwisted conjugation only. Write "For W orientable with `π₁ W` finite abelian and n even".

## C02 — §5.1 passes from the handle complex to `τ(W, M₀)` without the comparison theorem

§5.1 (lines 398–400) identifies the handle chain complex with the cellular complex of `M₀` with the cores attached and concludes "so that `τ(W, M₀)` is the torsion of the handle chain complex". Conventions 7 defines `τ(W, M₀)` through a smooth triangulation, and W is only homotopy equivalent to `M₀` with cores, so the conclusion needs the theorem that the two torsions agree. That is Milnor, *Whitehead torsion*, §9, pp. 389–393 (the torsion relative to a nice function coincides with the triangulation torsion; the proof triangulates the product regions and uses his Theorem 3.2 and Lemmas 7.3 and 7.5). Add that locator, and add §3.2 and GeometricTopology §11.3 to the Needs line of §5.1.

## C03 — The first Check of §5.2 holds only when the two points are the whole intersection

The Check (lines 432–435) says of two points of opposite sign with different group elements that "no isotopy removes both". With further intersection points this can fail: points `(+, g)`, `(−, h)`, `(−, g)`, `(+, h)` have total `0` and cancel in the other pairing. What the equivariant number forbids is making P disjoint from Q when its total is nonzero. Add "when these are the only intersection points".

## C04 — The sum formula of §3.2 does not introduce L or f

The bullet (lines 280–282) names `K = K₁ ∪ K₂` and maps `fᵢ : Kᵢ → Lᵢ` "restricting compatibly", then states a formula for `τ(f)`. Say that `L = L₁ ∪ L₂` with `L₀ = L₁ ∩ L₂` subcomplexes, that `f : K → L` restricts to homotopy equivalences `fᵢ : Kᵢ → Lᵢ` for `i = 0, 1, 2`, and that `jᵢ : Lᵢ → L` are the inclusions.

## C05 — The Scope calls outside "this roadmap" three statements that open roadmaps now own

Lines 549–554: the lens-space classification up to homeomorphism in dimensions at least five is TopologicalManifolds §7.5 (open, #7231), which cites §4.3 here through its §7.2; the PL s-cobordism theorem is SurgeryTheory §1.4 (open, #7227) and the topological one TopologicalManifolds §7.3. Naming them would let a reader find the owner. Separately, the clause "which need topological handlebody theory (Kirby–Siebenmann)" is attached to the PL theorem as well, which does not need it.

## N01 — The sum and product formulas of §3.2, the three theorems of §3.3 and the statements of Layer 4 carry no theorem number, only a book or article title; the description says why (Cohen and Chapman could not be read). A locator should be added when a copy is at hand.

## Questions for the author

- In the classification of simple homotopy types (§3.3), which action of the homotopy self-equivalences on `Wh(π₁ X)` is meant (presumably `h · x = τ(h) + h_* x`), and from which source? Cohen's book could not be read.

## Earlier findings

- R01 (basis-change sign): repaired. §2.1 now reads "changes `τ(C)` by `(−1)^(i+1) [c′ᵢ/cᵢ]`", with the Check over ℚ (`[a] − [2]`).
- R02 (three false sentences): repaired. §5.5 Check now speaks of the double, torsion `τ + (−1)ⁿ τ̄` (but see C01); §3.3 Check says "a single elementary expansion"; §5.5 realization says "the 2-spheres dual to the belt spheres".
- R03 (lens spaces handed to GeometricTopologyPartII): repaired by option (ii). Scope: "is outside this roadmap and outside GeometricTopologyPartII"; the consumer lines are gone; the Check of §4.3 cites Milnor, Lemmas 12.5–12.6.
- R04 (absent statable headline): repaired. `exists_hCobordism_not_product_of_nontrivial_whiteheadGroup` is stated and elaborates.
- C01–C10, N01–N02: applied (Milnor §4 moved to the third bullet of §2.1; Bass–Heller–Swan route by §§2–4 and Theorem 3; GeneralAlgebraicKTheory §4.6 added; Moraga Ferrándiz "Theorem 1 and footnote 1"; HomotopySpheres no longer called a consumer; Milnor locators added; "Filtered colimits"; the duality bullet of §3.2 states the chain-level form; docstring of `subsingleton_whiteheadGroup_unit`; description; line length; page range pp. 71–84 in both places).
- The questions on Milnor's Theorems 3.14 and 4.8 and on West's theorem were not answered; the second is settled by R01's citation (finite CW complexes are compact ANRs).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `trivialUnit`, `trivialUnitsSubgroup`, `WhiteheadGroup` | Milnor p. 373 definition | `K̃₁(ℤΠ)/image(Π)` = `K₁/⟨±g⟩`; Lean: closure of `ofUnits (s·g)` | same object |
| 1.1 involution | trivial and nontrivial w | Milnor p. 373 (conjugate transpose), Remark p. 398 (`σ* = ±σ⁻¹`) | matches |
| 1.2 `Wh(1) = 0` | `K₁(ℤ) = {±1}`, AlgebraicKTheory §2.3 `kOne_int` | both classes trivial units; `infer_instance`, `simp` fail | true, not padding |
| 1.3 Bass–Heller–Swan | Theorems 1 (p. 62), 2 (p. 63), corollaries and limit remark (p. 63), Theorem 3 (p. 69), Theorem 6 (p. 78) | `T = ℤ`: `K₁(ℤ[t,t⁻¹]) = {±tᵏ}`; ℤ left regular, `K₀(ℤ) = ℤ·[ℤ]` | matches source |
| 1.3 Lean | `infer_instance` | fails | not padding |
| 1.4 unit u | `a + b = N − 1`, `ab = N − 1` | `(a−1)(b−1) = 1`; `u ↦ (√5−3)/2 ≈ −0.382`; Milnor Example 6.6 pp. 374–375 | true |
| 1.4 Lean | `infer_instance` | fails | not padding |
| Conventions 4, 2.1 third bullet | `R --a--> R` in degrees 1, 0 | `(d+δ)_odd`: `[a]`; Milnor: `−[b₀-lift/c₁] = −[a⁻¹] = [a]` | agree |
| 2.1 basis change | `f ↦ 2f` in degree 0 over ℚ | `[a/2] = [a] − [2]`; rule `(−1)^(0+1)[2]` | repaired |
| 2.1 first bullet | `(d+δ)_even ∘ (d+δ)_odd` | `1 + δ²`, unipotent | true |
| 2.2 sum, shift, zero map | Theorem 3.1 p. 365; cone of `0 → C` | `τ(C[1]) = −τ(C)`; cone = C | true |
| 2.3 comparison | `F --2--> F` | `τ = [2]`; Tau Ceti torsion `1/2` (module docstring: inverse of the determinant) | inverse, as stated |
| 3.1 `τ(f)` | Milnor p. 382 | `τ(M_f, X)` carried to `Wh(π₁ Y)` | matches |
| 3.2 composition, subdivision | Lemmas 7.7–7.8 p. 382, Theorem 7.1 p. 378 | `τ(g∘f) = τ(g) + g_*τ(f)` | matches |
| 3.2 duality | two-term complex in degrees λ+1, λ; m = 1, 2 | `(−1)^(m−λ−1)[Āᵀ] = (−1)^(m−1) τ̄`; m=1: `[ā]`, m=2: `−[ā]` | true; Milnor p. 397 |
| 3.3 `D²` Check | point ⊂ `D²` with 3 cells | two cells added, one expansion; `D²/arc ≅ D²` | true |
| 4.1 Check | interior and boundary point of `Iⁿ` | degree argument; push-off | true |
| 4.2 collapse | retraction of an elementary collapse | point-inverse = cone on `φ⁻¹(y)`, contractible | cell-like |
| 4.3 Check | `L(7,1)`, `L(7,2)` | `2 ≡ 3²` mod 7; `(t−1)²` vs `(t−1)(t²−1)`, Lemma 12.6 | true; pp. 405, 406 |
| 5.2 Check | four points `±g, ±h` | total 0, removable in the other pairing | needs "only points" (C03) |
| 5.3 index range | dim n+1 ≥ 6 | `2 ≤ λ ≤ n−2`; `[A] = (−1)^λ τ` | true |
| 5.4 theorem and Lean corollary | Milnor p. 393; `M₀ = ∅`; `S⁵ × [0,1]` | dim ≥ 6 both sides; `∅` excluded by `h₀`; satisfiable | true, nonvacuous |
| 5.5 realization route | dual 2-spheres in level of dim n ≥ 5 | normal bundle rank n−2 ≥ 3, trivial iff `w₂ = 0`, additive over the summand | true; pp. 398–399 |
| 5.5 classification | Milnor 11.3 | `τ₀ − τ₀ = 0`, pp. 399–400 | matches |
| 5.5 duality | dim W = n+1 vs Milnor's n | `(−1)^((n+1)−1) = (−1)ⁿ` | matches p. 394 |
| 5.5 double Check | Lemma 11.4 p. 401; `ℤ/8`, `t* = −t⁻¹` | orientable: `2τ`; twisted: `τ + τ* = 0` | needs orientable (C01) |
| 5.5 Lean non-product | `infer_instance`; `L(5,1) × S²` | not closed; hypotheses satisfiable, `[u]` of infinite order | true |

- Downstream use: s-cobordism corollary (Lean), 7 clauses: compact smooth W of dim n+1 → Mathlib `IsManifold`, `ChartedSpace`, `CompactSpace`, `T2Space`; connected → `ConnectedSpace`; clopen `M₀ ⊂ ∂W` → `ModelWithCorners.boundary`, `Opens`, Tau Ceti `TauCeti.boundaryChartedSpace`; inclusions homotopy equivalences → `ContinuousMap.HomotopyEquiv`; `Wh(π₁ W) = 0` → §1.1, `FundamentalGroup`; product rel `M₀` → `Diffeomorph`, `Set.Icc`; n ≥ 5 → hypothesis.
- Downstream use: s-cobordism theorem (§5.4), 6 clauses: h-cobordism → Conventions 6; `τ(W, M₀)` → §3.1 + GeometricTopology §11.3 + §4.3 or §5.1 (C02); handle decompositions → CerfTheory §§3.2a, 3.5; Whitney trick → §5.2; trading → §5.3; cornered form → CerfTheory §§1.2–1.3.
- Downstream use: consumers at their open heads (PseudoIsotopy §§1.1, 5.1–5.4; SurgeryTheory §§1.1–1.3, 2.1–2.2, 3.1–3.3, 5.1–5.5; TopologicalManifolds §§1.2–1.3, 4.3, 5.4, 5.5): every cited section exists here and states what is used.
- Sources: 34 locators read at the text (Milnor, *Whitehead torsion*: 23; Bass–Heller–Swan: 9; Moraga Ferrándiz: 2), all correct.
- Library: 11 names confirmed at the pin (`TauCeti.AlgebraicK1`, `.mk`, `.ofUnits`, `.map`, `TauCeti.elementarySubgroup`, `TauCeti.boundaryChartedSpace`, `MonoidAlgebra.mapDomainRingHom`, `ModelWithCorners.boundary` by `#check`; `reidemeisterTorsion`, `reidemeisterTorsion_eq_det_zpow` in `Algebra/Homology/ReidemeisterTorsion/Basic.lean`; `cwComplexPreimage`, `cellPreimageEquiv` in `Topology/CWComplex/Classical/Covering.lean`). No Whitehead group or h-cobordism declaration at the pins.
- Cross-roadmap citations: 34 section ids resolved on main (table below).
- Elaboration of `Suggested.lean`: five `sorry` warnings and nothing else. The elaborated types of all 8 declarations match their README statements; the file has no section variables. One-tactic probes (`infer_instance` on the three computations, `simp`) close nothing; `subsingleton_whiteheadGroup_unit` is the case `T = 1` of the next theorem and its docstring now says why it is kept.
- Dependency check: `depcheck: 45 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks all passed. Nothing outside the folder changes. The description agrees with the head.
- Overlap check: read HilbertCubeManifolds and HilbertCubeAndZSets (open, #7209): Z-sets, Anderson's extension theorem, homogeneity, `X × Q`, cell-like near-homeomorphisms shared, owner theirs (R01); Chapman's theorem owner here. SurgeryTheory, TopologicalManifolds, PseudoIsotopy (open): consumers, nothing shared (C05). KirbyCalculus (open), CerfTheory, HomotopySpheres, MorseNovikov (main): nothing shared.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | AlgebraicKTheory §§1.1–1.3, 2.1 | yes | yes | Whitehead's lemma, K₁, filtered colimits |
| 1.2 | AlgebraicKTheory §2.3 | yes | yes | `kOne_int` |
| 1.3 | GeneralAlgebraicKTheory §4.6 | yes | yes | resolution theorem for modules with finite projective resolutions |
| 1.3 | GeneralAlgebraicKTheory §10.5 | yes | yes | fundamental theorem with Nil terms |
| 1.3 | GeneralAlgebraicKTheory §10.12a | yes | yes | polynomial and Laurent invariance of noetherian G₀ |
| 1.3 | AlgebraicKTheory §§2.1–2.3 | yes | yes | |
| 1.4 | AlgebraicKTheory §2.3 | yes | yes | `kOne_divisionRing` |
| 2.1 | AlgebraicKTheory §§1.1–1.3, 2.1–2.2 | yes | yes | |
| 2.3 | AlgebraicKTheory §2.3 | yes | yes | determinant |
| 3.1 | AlgebraicTopology §§4.1–4.3, 4.5, 5.8 | yes | yes | cellular chains, local coefficients, cofibrations, covers |
| 3.2 | AlgebraicTopology §§4.3, 7.1–7.3 | yes | yes | Euler characteristic, product formula |
| 3.3 | AlgebraicTopology §§4.5, 8.5, 8.18 | yes | yes | Whitehead's theorem with local coefficients |
| 3.3 Check | GeometricTopology §11.5 | yes | yes | dunce hat |
| 4.1 | GeometricTopology §11.1 | yes | yes | realizations |
| 4.3 | GeometricTopology §11.3; AlgebraicTopology §8.7 | yes | yes | smooth triangulations, CW type |
| 5.1 | CerfTheory §§3.1, 3.2, 3.2a, 3.5 | yes | yes | handle decompositions, single moves, realization |
| 5.1 | GeometricTopology §§1.3, 1.3.1; AlgebraicTopology §§4.1–4.3 | yes | yes | §11.3 missing from the line (C02) |
| 5.2 | GeometricTopology §§1.5, 3.3 | yes | yes | tubular neighbourhoods, isotopy extension |
| 5.3 | CerfTheory §§3.2a, 3.5 | yes | yes | |
| 5.4 | CerfTheory §§1.2, 1.3, 3.2a | yes | yes | cornered triads, cancellation |
| 5.5 | GeometricTopology §§1.3, 1.5 | yes | yes | |

Source independence: 34 passages compared with 3 sources (Milnor, *Whitehead torsion*; Bass–Heller–Swan; Moraga Ferrándiz), none shared beyond forced formulas; largest share Milnor, *Whitehead torsion*, 19 of 38 locators; contents compared with it (§§1–12): independent (the Whitehead group precedes chain torsion, the reverse of its §3/§6; Layer 4 and the handle theory of §§5.1–5.3 are not in it). Milnor's h-cobordism lectures (6 locators), Cohen and Chapman could not be read.

Research link: Whitehead torsion and the s-cobordism theorem underlie surgery and the classification of manifolds (Milnor 1966, §§10–12); Bass–Heller–Swan 1964 is the origin of the fundamental theorem of K-theory. The open SurgeryTheory, TopologicalManifolds and PseudoIsotopy roadmaps cite Layers 1–5. Rests on the sources as read and on those READMEs.

Scope: mainstream mathematics — headline targets in Milnor, *Whitehead torsion*, Bull. Amer. Math. Soc. 72 (1966) (read at the AMS archive) and Bass–Heller–Swan, Publ. Math. IHÉS 22 (1964) (read on Numdam); Kervaire, Comment. Math. Helv. 40 (1965) and Chapman, Amer. J. Math. 96 (1974), by citation. No source is the author's own.

## Not verifiable

- Milnor, *Lectures on the h-cobordism theorem* (Princeton 1965): no legal copy; the locators of §§5.1–5.4 (Theorems 3.14, 4.8, 6.4, 6.6, 7.6, 7.8, 8.1, 9.1 and their pages) were not checked.
- Cohen, *A course in simple-homotopy theory* (Springer): paywalled; §15 for §2.1, and the formulas of §§3.2–3.3, not checked.
- Kervaire 1965; Chapman 1974 and 1976; Anderson 1967; West 1970: not readable at a legal host; the route of §4.3 was not checked against Chapman.

## Source issues

- **Gap** in Milnor, *Whitehead torsion*, at Lemma 11.4 and the example after it, p. 401: the source says the double of W has torsion 2τ for finite commutative Π in odd dimension, with no orientability hypothesis; it should be assumed orientable, since the Remark on p. 398 gives `ℤ/8` with `u* = u⁻¹`; affects a stated result.
- **Misprint** in BassHellerSwan1964 at §1 Introduction, p. 61: the source says that its graded generalisation of Grothendieck's theorem is Theorem 6 of § 5; it should be § 6 (Theorem 6, p. 78); affects nothing.

## For the human reviewers

- Not tested: Milnor's *Lectures on the h-cobordism theorem* (6 of 38 locators, all of §§5.1–5.4) has no legal copy that was found; its locators rest on those CerfTheory already uses.
