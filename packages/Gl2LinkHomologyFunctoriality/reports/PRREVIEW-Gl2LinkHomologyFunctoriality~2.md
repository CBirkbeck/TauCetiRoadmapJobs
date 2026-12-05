# Review of Gl2LinkHomologyFunctoriality (pull request #3771 at ea25a12)

**Verdict:** needs changes

**Summary.** Changes are needed: eight findings, all P2. Five are mathematical. The rank-one lemma that drives functoriality (§5.3) is stated without the "no closed components" hypothesis and in the wrong degree. §4.2 gets the cochain degrees of the Lee splitting wrong for `(1,2)` crossings. A bigraded functor is claimed for every coefficient map, but the Lee specialization is ungraded. §3.1 claims single-web complexes for third moves that contain a `(1,1)` crossing. The 2-labelled circle is said to have the trivial Frobenius structure, but its trace is `−1`. The other three: the closed-surface values are claimed beyond what the stated route proves; §0.2 and three Lean statements plan again the circle algebra that EquivariantKhovanovHomology Layer 1 and Foams §2.11 already own; and `circleTrace` has a `sorry` in its body. There are also eleven small corrections and three format notes. Nothing is left for a human to decide.

## R01 (P2) — The rank-one statements of §5.3 are false as written: the tangle must have no closed components, and the morphisms for non-reversible moves live in the degree of the movie, not degree zero

§5.3 feeds the scalar computation of §5.4. As stated, its hypotheses admit cases where the space is not of rank one, so an implementer cannot prove it. The statement (lines 456–458) reads: "if a tangle diagram is isotopic, without fixing its boundary, to a crossingless tangle, the degree-zero endomorphisms of its complex in `K(b)` form a free `ℤ`-module of rank one". The crossingless unknot is such a diagram, with empty boundary. Its complex deloops to `∅{1} ⊕ ∅{−1}`, whose degree-zero endomorphisms are `ℤ ⊕ ℤ` on the diagonal plus `(Λ₂)₂ = ℤe₁` in one off-diagonal entry: rank 3, and rank 2 at `e = 0`. Bar-Natan's base case, Lemma 8.6 (bn line 1534), is for pairings, which have no crossings and no closed components; Ehrig–Tubbenhauer–Wedrich, Lemma 4.6 (etw line 1875), says "trivial tangle".

The second clause (lines 462–463) fails as well. MM12 runs from `∅` through a birth and a first Reidemeister move to the one-crossing unknot diagram, whose complex is homotopy equivalent to `∅{1} ⊕ ∅{−1}`. A degree-zero map `∅ → ∅{±1}` is an element of `Λ₂` of odd degree, so it is zero. The rank-one space sits in degree `−χ = −1`; the proof of their Proposition 4.7 says "in the relevant degrees" (etw line 1888).

The smallest repair: in line 457 say "to a crossingless tangle with no closed components (a pairing)", and in line 461 say "of a pairing" for "of a crossingless web". In line 462, replace "degree-zero morphisms" with "the morphisms of degree `−χ` of the movie".

## R02 (P2) — §4.2 misstates the cochain degrees of Ehrig–Tubbenhauer–Wedrich, Lemma 3.13

The splitting fixes which summand is the simple resolution, so a wrong degree breaks §4.3. Lines 394–397 put the summand for the coloring `(A, B)` "in cochain degree `±|B ∖ A|`". The source states this for `a ≥ b` only (display (3-4), etw lines 1172–1196). Take a `(1,2)` crossing, `A = {λ₁}`, `B = {λ₁, λ₂}`, which is the favourite coloring of §4.3. Then `|B ∖ A| = 1`, but §2.2 makes the `(1,2)` complex a single web in degree `0`, and §4.3 needs degree `0`. The next sentence, "for distinct colorings it is a colored web in degree `0` and one in degree `±1`", contradicts (3-4) as well. For `(1,1)` with `A ≠ B` there is one summand: the merge–split web, its middle edge colored `{λ₁, λ₂}`, in degree `±1`. The oriented smoothing cannot carry different colors on the two strands.

The smallest repair: "in cochain degree `±(min(a, b) − |A ∩ B|)`, that is `±|B ∖ A|` for `a ≥ b` and `±|A ∖ B|` for `a < b`", and "for distinct colorings it is the colored merge–split web in degree `±1`".

## R03 (P2) — Bigraded homology and the bidegree `(0, χ(Σ))` are claimed for every `φ : Λ₂ → R`, but they exist only for graded coefficient maps

The summary (lines 20–25), §1.4 (lines 266–268) and §6.2 (lines 507–509) state the bigraded functor for every ring map `Λ₂ → R`. §0.1 itself records that the Lee specialization is not homogeneous (lines 119–120). Over `ℚ` with `e₂ ↦ −1`, the unknot gives `ℚ[x]/(x² − 1)`, where `x` has quantum degree `−2`. The relation equates an element of degree `−4` with one of degree `0`, so no grading makes the `Λ₂`-action homogeneous, and "the quantum-degree-`j` part" is undefined. Foams §1.2 requires a graded coefficient map for graded claims. A consumer reading §6.2 for the Lee theory would expect a bigrading that does not exist.

The smallest repair: in §1.4, define `Kh_gl2ⁱʲ(C; R)` for a graded `R` and a homogeneous `φ` (the `T`-family and the Khovanov specialization). Otherwise define `Kh_gl2ⁱ(C; R)` with its quantum filtration. Restrict "bigraded … of bidegree `(0, χ(Σ))`" in §6.2 and in the summary to that case.

## R04 (P2) — §0.2 and three declarations of `Suggested.lean` plan again the circle algebra that EquivariantKhovanovHomology Layer 1 and Foams §2.11 own

As written, two roadmaps own one object: the rank-two circle algebra with its trace, coalgebra and specializations. EquivariantKhovanovHomology (open pull request #3774, `TauCetiRoadmap/EquivariantKhovanovHomology/README.md` at its head) owns the following.

- §1.1 (line 132): `A_{h,t} = R[X]/(X² − hX − t)` with `ε(1) = 0`, `ε(X) = 1`, `FrobeniusExt.isPerfPair_trace` (Gram matrix `[[0,1],[1,h]]`), the coalgebra, neck cutting and `mΔ(1) = 2X − h`, `mΔ(X) = hX + 2t`.
- §1.3 (line 186): `FrobeniusExt.dualNumberCoalgEquiv` onto `TauCeti.Khovanov.coalgebra`.
- §1.6 (line 253): the split case, with Lee's idempotents `(1 ± X)/2`.
- §1.7: the genus-`g` values `2(h² + 4t)^((g−1)/2)`.

This roadmap's `CircleAlgebra R = R[T][X]/(X² − T)` is `A_{0,T}` over `R[T]`, and its `Λ₂` algebra is `A_{e₁,−e₂}`. So `isPerfPair_circleTrace`, `exists_algEquiv_dualNumber` and `exists_algEquiv_prod` are that roadmap's §§1.1, 1.3 and 1.6 at `(h, t) = (0, T), (0, 0), (0, 1)`. Foams §2.11 on main already states the `Λ₂` algebra, its trace and pairing, the dual basis `(x − e₁, 1)` and neck cutting. The trace itself is in Tau Ceti: `AdjoinRoot.lastCoeff` (`TauCeti/Algebra/Algebra/Frobenius/AdjoinRoot.lean`) is `circleTrace` for a monic quadratic. EquivariantKhovanovHomology consumes nothing from this roadmap: its supplier section says no target there uses it. Citing it therefore creates no cycle.

The smallest repair is one owner. The options:

- Cite EquivariantKhovanovHomology §§1.1–1.3 and 1.6–1.7 at `(0, T)` and Foams §2.11 at `N = 2`. Keep in §0.2 only what is new: `specializeT` against those base changes, and the identification with Foams' circle state modules. Add that roadmap to the supplier contracts, and drop the three declarations from `Suggested.lean`.
- Alternatively, if this roadmap is to own the `T`-family algebra, EquivariantKhovanovHomology narrows its Layer 1.

## R05 (P2) — The 2-labelled circle does not carry the trivial Frobenius structure at `σ = 1`: its trace is `−1`

Lines 143–144 say the 2-labelled circle state module is "`Λ₂`, with trivial Frobenius structure in degree `0`". §0.3, item 2 (lines 176–178) promises to record the 2-labelled sphere's sign "explicitly" and does not. Foams §2.11 on main gives the trace of `A_(N,N)` as `ε_σ(1) = (−1)^(N(N−1)/2) σ^N`, which is `−1` at `N = 2`, `σ = 1`; the Check of Foams §1.2 lists the top-Schur traces `1, 1, −1, −1` for `a = 0, …, 3`. Ehrig–Tubbenhauer–Wedrich (2-9) (etw lines 671–678) evaluates the `a`-labelled sphere to `(−1)^(a(a−1)/2)`, again `−1` at `a = 2`. So `ε(1) = −1` and `Δ(1) = −(1 ⊗ 1)`. A sign error here propagates into every comparison that forgets or caps off 2-labelled facets, such as `E^∨` in §7.1.

The smallest repair: "the `2`-labelled circle state module is `Λ₂` with `ε(1) = −1` and `Δ(1) = −(1 ⊗ 1)`", and in item 2, "an undecorated `2`-labelled sphere evaluates to `−1`".

## R06 (P2) — Closed-surface values beyond the standard surfaces are claimed without a route

The summary (lines 37–38) says that "a closed connected surface of odd genus `g` gives `2^g T^((g−1)/2)`, and one of even genus gives `0`". That covers every embedding, but §6.3 proves it only for the standard surface of genus `g`. The last clause of §6.3 (lines 524–525) claims that every closed surface with a component of nonzero Euler characteristic gives `0` at `T = 0`, "by degree". The degree argument sees only `χ(Σ)` of the whole surface. A sphere together with a genus-two surface (linked or not) has `χ = 2 − 2 = 0`, so the map has degree `0` and degree gives nothing. KhovanovHomology §7.9 states only the `χ(Σ) ≠ 0` version.

The smallest repair: restrict the summary to the standard surfaces and the last clause of §6.3 to `χ(Σ) ≠ 0`. Alternatively, add a target, with a route and a source, proving that the value of a closed surface depends only on the genera of its components, for instance through the Lee specialization of Layer 4.

## R07 (P2) — §3.1's claim that moves involving 2-labelled strands have single-web complexes is false for third moves with one 2-labelled strand

Lines 344–345 say that "for moves involving `2`-labelled strands the complexes are single webs and the equivalences are the web isomorphisms of §0.3". Take a third move with strands labelled `1, 1, 2`. The crossing of the two 1-labelled strands contributes the two-term complex of §2.2, so both sides are two-term complexes, and an implementer following the sentence would look for web isomorphisms that do not suffice. Ehrig–Tubbenhauer–Wedrich treat the colored moves through Queffelec–Rose's fork slides and Wu's reduction (etw lines 1089–1094).

The smallest repair: restrict the sentence to moves all of whose crossings involve a 2-labelled strand (first and second moves with a 2-labelled strand, third moves with at least two). Give the third move with exactly one 2-labelled strand its own route, for instance the fork slide those authors cite.

## R08 (P2) — `circleTrace` has `sorry` in its body

`Suggested.lean`, line 73, builds the index `⟨1, by sorry⟩`. The definition then depends on `sorryAx`, and also does through `monic_circleRelation`. I verified this repair at the pins: define `circleTrace R := AdjoinRoot.lastCoeff (monic_circleRelation R)`, importing `TauCeti.Algebra.Algebra.Frobenius.AdjoinRoot`, and prove `monic_circleRelation` by `Polynomial.monic_X_pow_sub_C _ two_ne_zero`, which needs no `[Nontrivial R]`. The definition then depends only on `propext`, `Classical.choice` and `Quot.sound`. To keep the power-basis route instead, the bound closes by `simp [AdjoinRoot.powerBasis', circleRelation]`. If R04's repair removes these declarations, this finding goes with them.

## C01 — `specializeT` and `EquivariantRing₂` are used by no statement of `Suggested.lean`

They are declared at lines 50–55, but no theorem mentions them. The file states that it carries only definitions a statement needs, so these two ask an implementer for nothing. Either drop them from the Lean file (the README keeps them as targets) or use them in a stated comparison.

## C02 — `exists_algEquiv_dualNumber` states only half of §0.2's sentence, and neither specialization statement mentions the roadmap's algebra

§0.2 (lines 138–139) attributes two things to `exists_algEquiv_dualNumber`: at `T = 0` the algebra is `R[ε]`, and the coalgebra is `TauCeti.Khovanov.coalgebra`. The Lean statement gives the algebra isomorphism only. Both it and `exists_algEquiv_prod` are about `R[X]/(X²)` and `R[X]/(X² − 1)` directly, never `CircleAlgebra` or `circleTrace`. If they stay, state them as the specializations `T ↦ 0` and `T ↦ 1` of `CircleAlgebra`, carrying `circleTrace` to the Khovanov counit.

## C03 — The locators of §0.3 cover only items 1 and 2

Line 188 attributes all five relations to Ehrig–Tubbenhauer–Wedrich, Lemmas 2.18, 2.19 and 2.25. Lemma 2.18 is neck cutting and spheres. Lemma 2.19 is the vanishing of decorations outside the box and of labels above `N`. Lemma 2.25 is an annulus relation with sign `(−1)^(b(a−b))`, none of the five items. Dot migration is (2-13), and digon removal uses (2-11) with the blister relation (2-14), Examples 2.21–2.22 (etw lines 694–755). Repoint items 3 and 4.

## C04 — "Blanchet, Figure 17" points at the wrong figure in the version cited

Line 397 cites it. In arXiv:1405.7246v1, the version the References link, Figure 17 shows the surfaces `Z`, `Z′` of the second-move homotopy (bla lines 457–469). The colored decomposition is in the proof of Theorem 4.2 (bla lines 553–575). Cite that, or the published figure with a version note.

## C05 — The second-move sign applies to both orientations

Line 417 restricts "the sign `(−1)^(min(a,b)(a−b))`" to "parallel second moves". Lemma 3.18 applies `ϵ` to second moves of both orientations (R2+ and R2−, etw lines 1361–1405). Would read "for second moves".

## C06 — The Euler-characteristic comparison of §2.3 needs two hypotheses

Lines 322–325 need both. All labels must be `1`: ordinary Khovanov homology is defined only then, and a 2-labelled unknot has a rank-one state module. The diagram must be nonempty for the form "(q + q⁻¹) times the Jones polynomial": the cited `TauCeti.OrientedPDCode.khovanovEulerChar_eq_mul_eval₂_jonesPolynomial` assumes `0 < componentCount`, and the empty diagram has Euler characteristic `1`.

## C07 — §1.3 should name what Tau Ceti already has toward Gaussian elimination

"Mathlib has no such lemma" (line 251) is true. Tau Ceti, however, has the contraction carrier `TauCeti.Contraction`, with its homotopy equivalence, and special cancellations such as `TauCeti.Contraction.ThreeTermCancellationData.toContraction` (`TauCeti/Algebra/Homology/Contraction/ThreeTerm.lean`), which cites the same Lemma 4.2. Would state the general lemma as producing a `TauCeti.Contraction` and list these in the Tau Ceti contracts.

## C08 — §8.3 should cite the Wirtinger presentation GeometricTopology already owns

Lines 643–646 plan to prove that `π₁(S ∖ L)` is generated by meridians. GeometricTopology §4.4 (on main) owns the Wirtinger presentation of the knot group from a diagram. Cite it, and say that the multi-component case is the extension built here.

## C09 — The summary overstates what a simple resolution computes

"every movie map can be computed on a single "simple resolution"" (lines 36–37) overstates §5.4. The simple resolution yields the scalar between two maps already known to be proportional (Lemma 4.10). Would read "the scalar relating the two sides of each movie move can be read off on a single simple resolution".

## C10 — The ladders of §2.2 have two rungs

Lines 295–296 name a single rung label, "`a − b + k`". The ladders of (3-2) have two rungs, labelled `a − b + k` and `k` for `a ≥ b`, reflected for `a < b` (etw lines 1033–1061). The `N = 2` list that follows is correct.

## C11 — The description understates the suppliers

"The main suppliers are Foams (Layers 3-7), … GeometricTopology Layers 1 and 3" leaves out part of what the README consumes. It also uses Foams Layers 0–2 (§§0.8, 1.1–1.2, 2.1, 2.6–2.8, 2.10–2.11), GeometricTopology §4.2, DifferentialGeometry Layer 2 and AlgebraicTopology Layer 1. Would read "Foams (Layers 0–7), …, GeometricTopology Layers 1 and 3 and §4.2, DifferentialGeometry Layer 2 and AlgebraicTopology Layer 1".

## N01 — The README cites open roadmaps by pull-request number

Lines 49–51, 670–674, 678 and 683 do so. Name the roadmaps only.

## N02 — `Suggested.lean` does not use the house import form

It opens with `module` and seven `public import Mathlib.<submodule>` lines. The house form is the single line `import Mathlib`, followed by the Tau Ceti module(s).

## N03 — `monic_circleRelation` has no docstring and is not named in the README

§0.2 says only "monic".

## Questions for the author

- §3.1 cites Queffelec–Rose, Proposition 4.10. The only arXiv version (v1) numbers the integral tangle-invariance result 4.11, and handles fork moves in the proof of Theorem 4.8. Is the published numbering meant? I could not read the published text.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| §0.1 specializations | `x² − e₁x + e₂`; Lee roots | `x² − T`; `x² − 1 = (x−1)(x+1)`; `(1, −1)` gives `e₁ = 0`, `e₂ = −1` | holds |
| §0.2 trace pairing, `Δ` | basis `1, X` | Gram `[[0,1],[1,0]]`, det `−1`; `Δ(1) = 1⊗X + X⊗1`, `Δ(X) = X⊗X + T·1⊗1` | holds |
| §0.2 over `Λ₂` | dual basis | `ε((x−e₁)·1) = 1`, `ε(x(x−e₁)) = ε(−e₂) = 0`; `Δ(x) = x⊗x − e₂·1⊗1` | holds |
| §0.2 genus formula | `g = 0, …, 4` | `h(1) = 2X`, `h(X) = 2T`; `0, 2, 0, 8T, 0`; `2(e₁² − 4e₂)^k ↦ 2(4T)^k` | holds |
| §0.2 2-labelled circle | `σ = 1`, `a = 2` | Foams §2.11 `ε(1) = −1`; ETW (2-9) `(−1)^1 = −1`; README "trivial" | R05 |
| §0.3 neck cutting | `a = x`; wrong dual basis | `0·1 + 1·x = x`; wrong basis gives `e₁ + x` | holds |
| §0.3 spheres | `k = 0, …, 3` dots | `0, 1, e₁, e₁² − e₂ = h_{k−1}(x₁, x₂)` | holds |
| §1.1 envelope | Tau Ceti monoidal `Mat_`, `Karoubi` | `CategoryTheory.Mat_.instMonoidalCategory`, `Karoubi.instMonoidalCategory` present at pin | holds |
| §1.2 Koszul dictionary | `a⊗b ↦ (−1)^(|a||b|) a⊗b` | conjugates ETW's `(−1)^|b| da⊗b + a⊗db` to `da⊗b + (−1)^|a| a⊗db` | holds |
| §1.3 Check | `ℤ →1 ℤ`, `ℤ →2 ℤ` | contractible; homology `ℤ/2` | holds |
| §1.4/§6.2 bigrading | Lee `φ`, unknot | `ℚ[x]/(x² − 1)`: degree `−4` element equals degree `0` element | R03 |
| §2.1 carriers | open models; signs | KhovanovHomology §1.6 defines open models; `crossingSign` at pin | holds |
| §2.2 crossing complexes | `(1,1)`, `(2,1)`, `(2,2)` | (3-2) rungs `(a−b+k, k)`; `(2,1)`, `k=1` has edge `3`; `(2,2)`, `k=1,2` edges `3, 4` | holds; C10 |
| §2.3 Euler characteristic | empty diagram | pinned theorem needs `0 < componentCount`; empty gives `1 ≠ (q+q⁻¹)·1` | C06 |
| §3.1 third move `(1,1,2)` | its crossings | one `(1,1)` crossing: two-term complex on both sides | R07 |
| §3.1 curl Check | positive 1-labelled curl | strand`{1}` ⊕ strand`{−1}` and digon ≅ strand; elimination leaves strand, shift `0` | holds |
| §4.2 degrees | `(1,2)`, `A={λ₁}`, `B={λ₁,λ₂}`; `(1,1)`, `A≠B` | `|B∖A| = 1` vs single term in degree `0`; `A ≠ B`: one web in degree `±1` | R02 |
| §4.3 simple resolution | favourite coloring | Def. 3.16, Ex. 3.17: single colored web, no homological shift | holds |
| §4.4 second-move sign | `(1,1)`, `(1,2)`, `(2,2)` | `ϵ = 1, −1, 1`; source applies it to R2+ and R2− | C05 |
| §5.2 degrees | birth, saddle | `−χ = −1`, `+1`, matching Foams' degrees | holds |
| §5.3 rank one | crossingless unknot; MM12 | `End⁰` rank `3` (`ℤ² ⊕ ℤe₁`); `Hom⁰(∅, ∅{1} ⊕ ∅{−1}) = 0` | R01 |
| §5.4 scalars | `a·u`, `b·u` on simple resolutions over `ℚ` | `(a−b)·u = 0` there with `u ≠ 0` gives `a = b` (Remark 4.21) | holds |
| §6.3 closed surfaces | torus; genus 3; `S² ⊔ Σ₂` | `2`; `8T` of degree `4 = −χ`; `χ = 0`, so degree gives nothing | R06 |
| §7.1 equivalence | BHPW Theorem B | equivalence over any `k` with `h, t`; here `h = e₁`, `t = −e₂` | holds |
| §7.3 Check | saddle on unknot | `Δ(1) = 1⊗X + X⊗1`, quantum degree `−1 = χ` | holds |
| §8.1 `exists_diffeotopy_final_eq` | `−I` on `ℝ³`; Alexander deformation | `det = −1`, excluded by `hf`; `f(tx)/t` smooth at `t = 0` by Hadamard | holds |
| §8.3 flatness | unknot in `S³` | `π₁ = ℤ`, generated by a meridian; MWW Lemma 4.11 proof | holds |
| Lean `isPerfPair_circleTrace` | `R` nontrivial | Gram det `−1`, a unit in `R[T]` | true |
| Lean `exists_algEquiv_prod` | `R` with `2` a unit; `ℤ` | CRT for `(X−1)`, `(X+1)`; over `ℤ`, `(a+bX)²` idempotent forces `b = 0` | true |
| Lean `monic_circleRelation` | one-term probe | `Polynomial.monic_X_pow_sub_C _ two_ne_zero` closes it without `Nontrivial` | R08 |
| Headline: invariance | ETW Theorem 3.5, Remark 3.6 | integral, specified equivalences | holds |
| Headline: functoriality | ETW Theorem 4.5; Blanchet Theorem 5.1 | factors through movie moves; links in `S³ × [0,1]` | holds after R01, R03 |
| Headline: comparison | BHPW Theorem 4.6 | `E^∨⟦T⟧_F ≅ ⟦T⟧`; cubes differ only by edge signs | holds |
| Headline: links in `S³` | MWW Theorem 4.9 | from Theorem 1.1 and Lemmas 4.7, 4.11 | holds |

- Source locators checked against the texts: about 33 in Ehrig–Tubbenhauer–Wedrich (Examples 2.5 and 2.21–2.22, Lemmas 2.18–2.19 and 2.25, Convention 3.1, Definition 3.3, (3-2), (3-3), (3-4), Theorem 3.5, Remark 3.6, Lemmas 3.10 and 3.13–3.15, Definitions 3.11 and 3.16, Example 3.17, Lemmas 3.18 and 3.22, Definitions 4.1–4.2, Proposition 4.3, Theorem 4.5, Lemma 4.6, Proposition 4.7, Lemmas 4.9–4.20, Remarks 4.11 and 4.21). About 22 in Morrison–Walker–Wedrich ((1.1), Theorem 1.1, Lemma 3.1, Proposition 3.2, Theorem 3.3, Corollary 3.4, Lemmas 3.9–3.14, Proposition 3.15, Corollary 3.16, Lemmas 4.1, 4.3, 4.6, 4.7, 4.11, 4.14, Definitions 4.2, 4.4, 4.5, 4.10, 4.13, Theorem 4.9, Proposition 4.15). Four in BHPW (Theorems A and B, Proposition 2.9, Theorem 4.6). Also Bar-Natan 2005, Lemmas 8.6–8.9; Bar-Natan 2007, Lemma 4.2; Blanchet §3, Figure 17 and Theorems 4.2 and 5.1; Mackaay–Stošić–Vaz §7.
- Library declarations opened at the pins: `TauCeti.Diffeotopy` and `.final` (`TauCeti/Geometry/Diffeomorphism/Diffeotopy/Basic.lean`), `TauCeti.Khovanov.coalgebra` and `.isFrobenius` (`TauCeti/KnotTheory/Khovanov/Frobenius.lean`), the monoidal `Mat_` and `Karoubi` instances (`TauCeti/CategoryTheory/Monoidal/Envelope/`), `khovanovEulerChar_eq_mul_eval₂_jonesPolynomial`, `crossingSign`, `ReidemeisterEquiv`, `IsPlanar`, `khovanovComplex`, `khovanovHomology`, `SmoothLinkEmbedding`, `TauCeti.Contraction` and its three-term cancellation, `AdjoinRoot.lastCoeff`; Mathlib `AdjoinRoot.powerBasis'`, `Polynomial.monic_X_pow_sub_C`, `Coalgebra.IsFrobenius`.
- Cross-roadmap citations resolved: Foams §§0.8, 1.2, 2.11, 6.1, 7.2, 7.4 and scope; KhovanovHomology §§1.6, 1.8, 3.6–3.7, 4.2–4.6, 7.1–7.9 and scope; GeometricTopology Layer 3 (§§3.1, 3.4) and §4.4; AlgebraicTopology Layer 1. Open heads read through the roadmaps tool: EquivariantKhovanovHomology §§1.1–1.7, 4.2 and scope; the citations of this roadmap in AnnularKhovanovHomology, SkeinLasagnaModules, KhovanovArcAlgebras and SurfacesInFourManifolds all resolve to sections that exist here.
- Automatic checks: dependency check `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Elaboration of `Suggested.lean` gives six `sorry` warnings and nothing else. The scanner hits (pull-request numbers, the `sorry` in `circleTrace`, the imports) are real: N01, R08, N02.
- Elaborated types of all ten declarations compared with the README: `monic_circleRelation` carries an unneeded `[Nontrivial R]`; the others match their README statements.
- Probes run on copies of the file: `Polynomial.monic_X_pow_sub_C _ two_ne_zero` and `simp [AdjoinRoot.powerBasis', circleRelation]` close their goals; `circleTrace := AdjoinRoot.lastCoeff (monic_circleRelation R)` elaborates and is free of `sorryAx`; `exists_algEquiv_dualNumber` does not close with one tactic.
- Ownership against open pull requests was checked through the roadmaps tool for the five closest open roadmaps above. The fourteen sibling checkouts listed for this job cover unrelated subjects.

Downstream use: the signed movie functor `TD → K` over `Λ₂` (§5.4, the summary's second headline), 6 clauses: tangle diagrams and movies → §§2.1, 5.1 with KhovanovHomology §§1.6, 7.4–7.5; `K(b)` → §1.2 over Foams §7.2; generator maps → §5.2; normalized Reidemeister maps → §§3.1, 4.4; rank-one spaces → §5.3 (not provable as stated, R01); scalars → §§4.3, 5.4.

Downstream use: the comparison `Φ_D : Kh_gl2ⁱʲ(D; R) ≅ Khⁱʲ(D; R)` (§7.2, the third headline), 6 clauses: `D` → `TauCeti.OrientedPDCode` with `TauCeti.PDCode.IsPlanar`; `R` at `e = 0` → §0.1; `Kh_gl2` → §§1.4, 2.1, 2.3; `Khⁱʲ` → `TauCeti.OrientedPDCode.khovanovHomology`; foam/Bar-Natan equivalence → §7.1 with Foams §7.4; formal complexes → KhovanovHomology §§3.6–3.7.

Downstream use: gl(2) homology as a functor on links in abstract `S³` and cobordisms in abstract `S³ × [0, 1]` (§8.3, the fourth headline and SkeinLasagnaModules' input), 7 clauses: abstract `S` → Mathlib manifolds with DifferentialGeometry Layer 2; `L` → `TauCeti.SmoothLinkEmbedding`; `Kh_gl2(S ∖ {p}, L)` → §8.1; flatness → §8.1 (Lemma 4.7), §8.2, and meridian generation in §8.3 with AlgebraicTopology Layer 1; cobordisms in abstract `Y` → §8.3 with KhovanovHomology §7.1; independence of the path → §8.3; target "bigraded `R`-modules" → §1.4 for graded `φ` only (R03). A Lean probe of these statements was not possible: no carrier for foam disk categories or gl(2) homology exists at the pins, as the module docstring says.

Overlap check: read EquivariantKhovanovHomology, AnnularKhovanovHomology, SkeinLasagnaModules, KhovanovArcAlgebras and SurfacesInFourManifolds (open), and Foams, KhovanovHomology and DiagrammaticCoherence (main). Shared objects and their owners:
- the rank-two circle algebra `A_{0,T}` and its specializations: EquivariantKhovanovHomology §§1.1–1.7 and this §0.2, two owners (R04);
- the `Λ₂` circle algebra: Foams §2.11 owns it;
- the Wirtinger presentation: GeometricTopology §4.4 owns the knot case (C08);
- Gaussian elimination over disk categories: this roadmap owns it, and AnnularKhovanovHomology consumes it;
- the BHPW equivalence, the sweep-around move and the functor on abstract `S³`: this roadmap owns them, and SkeinLasagnaModules consumes them.

Source independence: 10 passages compared with 6 sources (Ehrig–Tubbenhauer–Wedrich, Morrison–Walker–Wedrich, BHPW, Bar-Natan 2005 and 2007, Blanchet). None is shared beyond short technical phrases: at most 8 words, in the twelve-word statement of Lemma 4.6. Largest share: Ehrig–Tubbenhauer–Wedrich, about 26 of about 64 locators. Contents compared with its §§2–4: Layers 2–5 follow its §§3.1–4.3, with splits and merges, in an order the *Needs:* lines force (§3.1 on §2.3, §4.4 on §§3.1 and 4.3, §5.2 on §4.4, §5.3 on §5.2, §5.4 on §5.3). Layers 0–1 and 6–8 come from other sources: independent.

Research link: Layers 3–5 are the `N = 2` case of Ehrig–Tubbenhauer–Wedrich's functoriality theorem (2018), which is Blanchet's 2010 theorem for links. Layer 7 is the sl(2)/gl(2) comparison of Beliakova–Hogancamp–Putyra–Wehrli (2019 preprint). Layer 8 is Morrison–Walker–Wedrich's sweep-around move (2022), the input of their skein lasagna invariants. This rests on the README's references and the texts read.

## Not verifiable

- Queffelec–Rose, Proposition 4.10 (§3.1): arXiv 1405.5920 exists only as v1, where the corresponding result is Proposition 4.11. The published Adv. Math. text was not read.
- Carter–Saito, *Knotted surfaces and their diagrams*: cited in the References only; the book was not read.
- Jacobsson §4 (the Check of §5.4): outside the sample, not opened.
- Mackaay–Stošić–Vaz §7: the section heading was confirmed; its content was not compared.

## Source issues

- **Misprint** in mww at Definition 4.2 and Lemma 4.1(1), printed pp. 14–15: the source says the chart space is all diffeomorphisms `B → ℝ³`, and any two generic charts are joined by a continuous family; it should restrict to orientation-preserving diffeomorphisms, since charts of opposite orientation lie in different path components; affects nothing.

## For the human reviewers

- none
