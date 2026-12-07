# Review of LogCalabiYauPairs (pull request #4246 at e237d72)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the folder has no `Suggested.lean`, so none of the roadmap's theorems is stated in Lean and nothing records which headline theorems cannot be stated at the pins. No false mathematics was found: the fifteen sampled sections, the four headline theorems and the ten lattice rows of §8.4 were recomputed and agree with the text. There are four small corrections and one format note, none blocking. Three points are left for a human: the main source (Hacking–Keel) could not be read, the tables of §8.4 restate data from the pull request author's own paper, and the Torelli theorems are stated in every characteristic where the cited sources work over `ℂ`.

## R01 (P2) — The folder has no `Suggested.lean`, so no theorem of the roadmap is stated in Lean and the non-statable headlines are recorded nowhere

An implementer has no formal statement to test the finished work against, and a reader cannot tell which of the four headline theorems fail to be statable today and for want of which carrier. The folder `TauCetiRoadmap/LogCalabiYauPairs/` holds `README.md` and `metadata.toml` only, and the README contains no Lean block, so the prototypes are not embedded in the prose either.

Something is statable. The lattice theorem of §8.3 mentions only a unimodular lattice and a cyclic configuration of vectors, and its first item elaborates against the pinned `TauCeti.IntegralLattice` with `sorry` as the only warning:

```lean
import Mathlib
import TauCeti.LinearAlgebra.IntegralLattice.Unimodular
open TauCeti
theorem cycle_classes_linearIndependent {V : Type} [AddCommGroup V] [Module ℚ V]
    (L : IntegralLattice V) (hL : L.IsUnimodular) (n : ℕ) [NeZero n] (D : ZMod n → L)
    (hD : ∀ i j, L (D i) (D j) = (-2 : ℚ) * (if i = j then 1 else 0)
      + (if j = i + 1 then 1 else 0) + (if j = i - 1 then 1 else 0))
    (hprim : ∀ (k : ℤ) (y : L), (∑ i, D i) = k • y → IsUnit k)
    (heven : ∀ x : L, L (x : V) ((∑ i, D i : L) : V) = 0 → ∃ m : ℤ, L (x : V) (x : V) = 2 * m) :
    LinearIndependent ℤ D := by sorry
```

The smallest change: add `Suggested.lean` with a module docstring that names the four headline theorems of the Summary and, for each, the carrier that is missing at the pins (the sheaf `Ω^p_X(log D)` of a normal crossing pair; the cone complex `Σ(D)`; cycle pairs with their period point; families of plane-marked pairs), and state what is statable. The conclusions of §8.3 (`s²` divides `n`, `𝒯 ≅ δ^⊥/M`) on `TauCeti.IntegralLattice` are the natural candidates; the hypotheses above are the ones §8.3 lists.

## C01 — RootSystems §3.3 does not state the two facts §7.6, §8.4 and §9.2 take from it

RootSystems §3.3 proves that a Coxeter group is finite exactly when its geometric form is positive definite. The route of §7.6 uses two other facts: that the Weyl group of an irreducible simply laced system is transitive on its roots, and that every vector of square `−2` in the lattice spanned by an `A`, `D`, `E` configuration is a root. §8.4 and §9.2 use the second fact and the root counts.

The first follows from RootSystems §4.1 and §4.2 (the Weyl orbits of the simple roots are all roots; in the simply laced case every positive root reaches the greatest root). The second and the counts are in the pinned Tau Ceti: `TauCeti.DynkinType.norm_rootLattice_eq_two_iff` and `TauCeti.DynkinType.representationNumber_rootLattice_two` in `TauCeti/LinearAlgebra/IntegralLattice/RootLattice/Roots.lean`. Would the three `*Needs:*` lines and the RootSystems contract cite these instead of §3.3?

## C02 — In §5.1 the Picard group need not have finite rank, so "the rank of the Picard group drops by one each time" does not bound the number of contractions

For `E × ℙ¹` with `E` of genus one over an uncountable field, `Pic ⊗ ℚ` has infinite dimension. The statement is true with the Picard number (the rank of the group of classes modulo numerical equivalence), which is finite by SchemeAndStackFoundations §5.10. Replacing "the rank of the Picard group" by "the Picard number" in the second item of §5.1 repairs the sentence; §5.10 then belongs on the `*Needs:*` line.

## C03 — §7.6 attributes its definition of `Φ_Y` to a definition that says something else

§7.6 defines `Φ_Y` as the classes of `D^⊥` of square `−2` with trivial period whose orthogonal hyperplane meets the interior of `C⁺⁺_D`, citing "Gross–Hacking–Keel, Moduli, Definitions 1.4, 1.6, 1.7". Definition 1.6 there defines roots by parallel transport of the class of an internal `(−2)`-curve in a deformation (GHKmod lines 113–126); the description by the hyperplane is their Theorem 3.1, attributed to Friedman (GHKmod lines 563–565). The definition chosen here is the right one for a statement in every characteristic. A clause saying that it is the characterisation of Theorem 3.1 taken as the definition would stop a reader from looking for it in Definition 1.6.

## C04 — EtaleCohomologyFoundations is consumed in §6.2 and has no entry under the supplier contracts

§6.2 needs, of the compactly supported `ℓ`-adic Euler characteristic, that it is defined, additive over an open set and its closed complement, and equal to `2` on `ℙ¹` and `1` on a rational point. It cites "§F.2.5 (compact supports) and §F.6 (Euler characteristics)", and no `### From TauCetiRoadmap.EtaleCohomologyFoundations` subsection says which of these each section supplies. §F.6 there is headed "Smooth purity, Gysin maps and cycle classes", and its Euler characteristic statement is the comparison with the top Chern number. Adding the subsection, with the three properties and the place of each, closes the gap.

## N01 — Seven locators in the References are cited nowhere in the text

Deligne, Corollaire (3.2.13); Friedman, Lemmas 1.2 and 1.5; Gross–Hacking–Keel, Moduli, Lemma 5.10; Liedtke, Theorems 4.4 and 4.6. Cite them where they are used (Theorem 4.4 is the ruledness statement of the contract named in §5.3, item 4) or drop them from the list.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.3 residue and weight filtration | `g·dx/x∧dy/y` on `V(xy)`; `η = y·dx/x` | Residues `g(0,y)dy/y` and `−g(x,0)dx/x`; `Res(dη) = −dy`, coefficient-first gives `dy`. Deligne (3.1.5), (3.1.5.2) read. | agrees | none |
| §1.4 independence (headline 1) | `ℙ²` and `ℙ¹×ℙ¹` for `𝔾_m²`; `z dz` on `𝔾_m` | `h⁰(Ω¹(D))`: `18−10 = 8` and `3+3 = 6`; `h⁰(Ω¹(log D)) = 2` both; `z dz = −dw/w³`. | agrees | none |
| §2.2 discrepancies | origin with `V(xy)`, `V(x)`, `2V(x)`; cusp | `−1`, `0`, `−1` then `2−1−2−1 = −2`; cusp `4−6 = −2`. | agrees | none |
| §2.4 crepant maps | Cremona; `z ↦ 1/z`; equal discrepancies | `dx/x∧dy/y` fixed; `dz/z ↦ −dz/z`; quotient of forms has no zero or pole, so lies in `k`. Kollár–Xu Definition 9 read. | agrees | none |
| §3.3 subdivisions | real curve `y² = (x²+1)²(x+2)` | Nodes only at `x = ±i` (`t ↦ −t` identifies points iff `(t²−2)²+1 = 0`); centre `Spec ℂ`. dFKX Paragraph 9, Remark 10 read. | agrees | none |
| §3.4 independence (headline 2) | `x + sin(2πx)/(4π)`; valuation formula | Derivative `≥ 1/2`, fixes `ℤ`, moves `1/4`; `min v(f_i) − min v(h_l) = v(D′_j)` recomputed with a local generator. dFKX Proposition 11 read. | agrees | none |
| §4.1 blow-ups | triangle vertex; side point | `D′ = π^*D − (m−1)E`, `K′+D′ = π^*(K+D)`; squares `(0,1,1)`, `e = 1`. | agrees | none (source unread) |
| §4.3 toric models | `(ℙ², L+C)`; `(ℙ¹)³` centre | Squares `0, 2, −1, −2`; `τ² = −1`, `τ·D = (0,0,1,0)`; after contraction `(0,2,0,−2)`; `e = 12−9−2 = 1`. | agrees | none (source unread) |
| §4.5 mutation | `v = e_1`, `m = e_2^*`, `w = (0,−1)` | `μ^trop(w) = (1,−1)`; valuation of `z_1/(1+cz_2)` is `0−(−1) = 1`; matches ClusterAlgebras §3.3 at `c = 1`. | agrees | none |
| §5.1 contraction | Stacks 0C2N; Liedtke 4.2 | Lemma 54.16.9 has noetherian base, finite type, curve in a fibre, projective case (Stacks0C2N line 2274). | agrees | C02 |
| §5.2 minimal rational surfaces | `F_N`; termination of "add `K`" | `K² = −4N+4(N+2) = 8`; `K·σ_0 = N−2`; a component `C` with `K·C<0` has `C² ≥ 0`, so the process stops. Liedtke 4.5 (2), 7.5 read. | agrees | none |
| §5.3 boundary | `E×ℙ¹`; sequence `0→ω→𝒪→𝒪_D→0` | `h⁰(𝒪_D) = 1` when `H¹(𝒪) = 0`; `2g−2+b = 0` gives the three types. | agrees | none |
| §6.1 gluing isomorphism | `p = 1`, `q = 2`; real points of degree two | `λ = 1/2`, reversed `2`; `(z²+4)/(z²+1)` has values `4`, `1`, so `λ = 4`. Friedman 1.6 gives `λ^{-1}` (Friedman line 205). | agrees | none |
| §6.3 minimal pairs | all cases on `ℙ²`, `F_0`, `F_2`, `F_N` | `D² = 9` or `8` in each line; `e = 0,1,2,0,1,2,3,2`; list equals Friedman 2.4 (Friedman lines 458–481). | agrees | none |
| §7.2–§7.4 coordinates and product formula | collinear points on the triangle; two points on one side | `b = 3−1+1−1 = 2 = −κ²`; `t = (−α/γ, −β/α, −γ/β)`, product of `−1/t_i` is `1`; `t_1/t_2`. Mizuno 3.8 read. | agrees | none |
| §7.3 period point | GHK Definition 1.5; corner blow-up | `φ = λ∘restriction`, no inverse (GHKmod lines 96–101); rays `(2,1),(1,2)` refine with determinants `1,1,1,1`. | agrees | none |
| §7.6 cones and reflections | `H′ = A + ½(A·C)C`; `A_1⊕A_1` | `H′·C = 0`; `χ(𝒪(E)) = 1`, `χ(𝒪(±α)) = 0`; `(a+b)² = −4`. GHK 2.13–2.15, 3.2–3.4 read. | agrees | C01, C03 |
| §7.7 Torelli (headline 3) | swap `x ↔ y` on the triangle; torsor | `det = 1−abc`; parameters `(1/b, 1/a, 1/c)`; `N′ = N/V(ℤ^m)` equals the group of §7.5. GHK Theorem 1.8 read. | agrees | none |
| §7.5 orbits | Hirzebruch fan `(1,0),(0,1),(−1,2),(0,−1)` over `ℝ` | Adjacent determinants `1`; `m_3 = (−2,−1)`, product of the two scalings `a^{-2} > 0`; `Ext¹(ℤ/2, ℝ^×)` of order two. | agrees | none |
| §8.3–§8.4 lattices | all ten rows, by script | Squares after blow-up, `V(d) = 0`, bases in `ker V`, `b(d,·) = 0`, Gram determinants `1,2,3,4,5,6,7,8,2,1`, edge lists equal; `n/s²` matches. | agrees | none |
| §8.5 nodal specialisation | `y² = x³−3t⁴x+2t⁶+t²` | `Δ = 27t⁴(4t⁴+1)`; `J = −4t⁸/(4t⁴+1)`, degree `8`; `(4,2,4)`, `e_0 = 5`; `10−8−2 = 9−4−5 = 0`; `∑e_P = 10−|H|+d`. | agrees | none |
| §9.1 characteristic three | pencil `Y²Z−X³`, `Z³` | Cusp at `x³ = −t`; line `Z = 0` has square `1−3 = −2`; residual `2e_1+2e_2+2e_3−e_4−…−e_8` is effective. Liedtke 5.1, 5.2 read. | agrees | none |
| §9.6 rank and degree kernel | `F = 𝒪`, `G = 𝒪(h)`; `r = 3` | `χ(F,G) = 3`, `χ(G,F) = 0`, `det((1,0),(1,3)) = 3`; `m = 6`, `rank L = 4`. | agrees | none |
| §10.1–§10.3 families (headline 4) | `r = 1`; translation by `t` | `a·(e_i−e_1) = 0`, `a·(h−3e_1) = 0`; `ℓ(a)` changes by `9t−rt`. JacobianChallengePartII §2.4 read. | agrees | none |
| §11.1 topology | line, smooth cubic, triangle | `coker q_C = 0, ℤ/3, ℤ²`; `H_2(U) = 0, ℤ², ℤ`; rank of `H⁰(nodes) → H¹_c(C°)` is `2`. | agrees | none |
| §11.2–§11.3 chain formula | `dx/x∧dy/y` on `V(xy)`; path `p → q` | Tube gives `(2πi)²`; boundary of tube `s_p − s_q`; `exp(−∫dz/z) = z(p)/z(q)`; residues at a node give one constant `c_Ω`. | agrees | none |
| R01 | probe statement of §8.3 | Elaborates against `TauCeti.IntegralLattice`, `sorry` the only warning. | statable | add the file |

- Source locators checked against the text: 36, in 9 texts (Deligne, GHK Moduli, GHK I, Friedman, dFKX, Kollár–Xu, Liedtke, Mizuno, Stacks).
- Library declarations opened at the pin: 16 (among them `FiniteLocallyFreeSheaf.relativeDifferentials`, `isIso_blowupToBase_iff`, `relativePicardFppfSheaf`, `SmoothPair.AlgebraicChart`, `pullbackDeterminantIso`, `IsProper.eq_valuativeCriterion`); all exist.
- Cross-roadmap citations resolved on main: about 75 sections in 28 roadmaps; all exist; one cites a section for facts stated elsewhere (C01), one lacks a contract (C04).
- Dependency check: `depcheck: 51 roadmaps, 262 edges, 0 problem(s)`; every supplier is on main.
- Elaboration: no `Suggested.lean` to elaborate; one probe statement elaborated (R01).
- Downstream use: dihedral Torelli (§7.7), 6 clauses: cycle pair → §6.1; isometry → `TauCeti.IntegralLattice`; `C⁺⁺`, `Δ_Y` → §7.6; period → §7.3; orientation and `δ` → Conventions, §7.7; torsor group → §7.5.
- Downstream use: reconstruction (§10.2), 5 clauses: base and curve → §10.1; relative Picard sheaf → `relativePicardFppfSheaf`; Abel bijection → §10.1 with JacobianChallengePartII §2.4; blow-up of sections → §7.5; uniqueness → §10.2 (iv).
- Downstream use: product formula (§7.4), 4 clauses: fan and centres → Layer 7 preamble; `ker V` → §7.2; positive characters → §7.4; `λ` → §6.1.

Overlap check: read K3Surfaces, LogPluricanonicalForms, MultiplierIdealsOfPairsAndPointSeparation; the discrepancy is owned by MultiplierIdealsOfPairsAndPointSeparation §9.10a in characteristic zero and restated here without the hypothesis, with agreement as a target; `logCanonical` is cited; the ruledness contract is the one K3Surfaces names; nothing else shared.

Source independence: 30 passages compared with 9 sources, none shared; largest share Hacking–Keel, about 24 of 112 locators, whose text and contents could not be read; contents compared with Gross–Hacking–Keel, Moduli (16 locators): independent.

Research link: Layers 6–8 state the Torelli theorems of Gross–Hacking–Keel (2015) and the anticanonical pairs of Friedman (2015); Layers 1–4 the log Calabi–Yau and cluster framework of Hacking–Keel (2018); §8.4 the classification of Mizuno (2024). Rests on the README's sources and the texts read.

## Not verifiable

- Hacking–Keel, *Mirror symmetry and cluster algebras* (ICM 2018): no legal copy reached (publisher page refused; an author page was unreachable). Its locators in §2.1, §2.4, §3.1–§3.5, §4.1–§4.5, §6.5 were not checked; this includes the sampled §4.1 and §4.3.
- Looijenga 1981, Chapter I, (5.2) and (5.3) (§7.3, §7.7): paywalled.
- Looijenga 1982 (appendix to Naruki) and Mérindol §4.6 as sources of the wall theorem (§9.3, §10.2): the first not found; the second fetched and not read at its locator.
- Kollár–Mori 2.25, 2.29, 2.34, 2.37, 2.45 (§2.2, §2.3, §3.2); Demazure II–IV (§9.1, §9.2); Sakai §4 (§8.4): no legal copy.
- The two supplier contracts written as gaps (ruledness; toric schemes over a field) match the contracts of K3Surfaces and AnalyticToricGeometryPartII on main; no plan file was available to compare them with.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Not tested.** Hacking–Keel (ICM 2018) carries the largest share of locators (about 24 of 112) and could not be read: wording and arrangement were not compared with it.
- **Licence.** The tables of §8.4 restate fans and multiplicities from Mizuno, Selecta Math. 30 (2024), Theorem 3.31 and Appendix A; the pull request's author is that paper's author. One row was compared (Mizuno line 822).
- **Scope.** §7.7 states the Torelli theorems over an algebraically closed field of any characteristic; Gross–Hacking–Keel, Theorem 1.8, is proved over `ℂ`. The README gives its own route.
- **Scope.** The contributing guide allows Lean prototypes inside the README in place of `Suggested.lean`; this folder has neither. R01 asks for the file.
