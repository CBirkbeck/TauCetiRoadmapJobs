# Review of SingularPoissonGeometry (pull request #10052 at 400e1e6)
**Verdict:** needs changes

**Summary.** Changes are needed on six points. The sign conversion reverses both factors in a contraction, the flow statement needs a boundary convention, and the open-set Schwarz theorem does follow from the global one. The Whitney extension theorem still has two owners, and two families of Lean statements have broader hypotheses than their prose counterparts. There is one small correction and one format note, with inaccessible source texts and the status of the lecture notes left for human review.

## R01 (P2) — Reversing both the Hamiltonian field and the leaf form preserves the contraction.

The two substitutions in Conventions 5, README lines 92–104, cannot implement the stated change to `−df` on the same leaf. In the plane of §2.1, lines 341–342, take `f = y`. Then `X_y = ∂_x` and `ω = dx ∧ dy`. Contracting `−∂_x` into `−ω` gives `dy`, whereas the displayed convention requires `−dy`.

Distinguish the comparisons. With the form fixed, reverse the field. With the field fixed, reverse the form. Say which datum is fixed when translating a leaf formula. This is an incompatibility between the equations in the README itself.

## R02 (P2) — The half-line refutes the manifold assertion if the model allows boundary.

An implementer using the `IsManifold` of §1.1, lines 145–148, for “on a manifold every derivation” in §1.4, line 247, gets the opposite answer from lines 254–256. Mathlib's `Geometry/Manifold/IsManifold/Basic.lean`, lines 777–781 and 803–806, admits every model with corners as a manifold, including the one-dimensional half-space of `Geometry/Manifold/Instances/Real.lean`, lines 202–209. At zero, `d/dx` gives the curve `t ↦ t` only for nonnegative times.

The same distinction affects maximality in §1.5, lines 267–272 and 281–285. If boundary is allowed, [0,∞) in ℝ is connected with locally induced smooth structure and full tangent line even at zero. It fails to be open in the translation orbit ℝ. Specify boundaryless manifolds in these assertions and the slice applications, as in the Lean orbit theorem, lines 232–239. The smooth dependence needed here and in §2.3 is available as `TauCeti.contMDiffOn_flowOf` in `TauCeti/Geometry/Manifold/Flow/Basic.lean`, lines 599–605.

## R03 (P2) — The invariant-open-set version of Schwarz's theorem follows by localization.

“The second is not a consequence of the first” in §3.4, lines 549–551, confuses a global lift of the original function with a local use of the global theorem. The example gives a lift on `(0,∞)` and rules out extending that lift across zero.

For each orbit in U, take a smooth invariant cutoff supported in U and equal to one on an invariant neighbourhood of that orbit, by compactness and averaging. Extend the product with f by zero and apply global Schwarz. By §3.2 the neighbourhood maps to a relatively open set in σ(V). Choose ambient open sets meeting σ(V) in these sets and glue the lifts on their union by §1.2. This gives precisely the neighbourhood in Lean lines 222–223. Keep both statements and replace the non-implication with this deduction.

## R04 (P2) — The compact scalar Whitney theorem is still a special case of the other roadmap's target.

The qualification in §3.3(4), lines 525–533, and the ownership claim at lines 1044–1045 still schedule the same extension twice. In #7211, `TauCetiRoadmap/MotivicEtaleKTheory/README.md` §3.5, lines 362–364, set U = ℝⁿ, take A compact and E = ℝ. Its estimates on every compact subset include the estimate on A itself, which conversely implies all the others. Both conclusions realize every prescribed derivative on A.

On main, line 728 of that README only requests the general result. Give it one earlier home, for example a supplier addition beside the smooth calculus in DifferentialGeometry, and cite that section for the application at lines 603–607. Coordinate that same citation with #7211. The proof of Borel's lemma from the pinned parameter theorem is independent of this overlap.

## R05 (P2) — Five Lean theorems apply to generators excluded by the definition of Hilbert map.

Conventions 7, lines 112–115, requires homogeneous generators for §§3.2 and 3.4, lines 479 and 545. The signatures at `Suggested.lean` lines 157–192 and 197–224 only require invariance and generation. For the sign action on ℝ, the single generator `1 + x²` satisfies both Lean premises since subtracting 1 recovers x². It is inhomogeneous, and its value at zero is 1, so the centered substitution of §3.3 cannot be applied to it directly.

State §§3.2 and 3.4 for arbitrary finite invariant polynomial generating families. Keep the homogeneous choice for the degree arguments. Polynomial expressions in both directions transport separation, properness and the lifts, as in [Michor §3.7, p. 16](https://www.mat.univie.ac.at/~michor/tgbook.pdf). For the open version take the inverse image of the lift's domain under the change of generators.

## R06 (P2) — The differential-space comparison in Lean also applies to degenerate two-forms.

The standing hypotheses at README lines 775–778 restrict §4.1 to symplectic actions. The elaborated theorem at `Suggested.lean` lines 285–294 takes only `h : σ.IsEquivariantMomentMap μ` beyond the action and manifold data. In `TauCeti/Geometry/Symplectic/Hamiltonian/EquivariantMomentMap/Basic.lean`, lines 302–305, and `TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap.lean`, lines 184–189, this means smooth components, the contraction identity and equivariance. A trivial group on ℝ² with zero form and zero map satisfies these conditions, and the quotient is the whole plane. The zero form is degenerate.

Record the stronger comparison at lines 794–806. For this part alone a smooth proper action and an equivariant moment map for a smooth two-form suffice. The zero set is closed and invariant, so the same gluing proof works. Retain the symplectic hypotheses for the bracket and Casimir theorems.

## C01 — The tensor argument on the sphere needs a restriction step.

In §3.4, lines 581–588 and 646–648, (a) covers Euclidean open sets, while [Michor, Corollary 3.16, pp. 25–26](https://www.mat.univie.ac.at/~michor/tgbook.pdf) uses functions on the sphere. For positive dimension, pull back along `x ↦ x/‖x‖` on the punctured space, apply the punctured key lemma with the flat parameter using (a)–(c), cut off near the compact sphere image away from zero, then restrict and average over the involution. This preserves flatness and explains how the stated inputs suffice.

## N01 — Some Lean names have no matching pointer in the README.

For example, §1.2 could name `SikorskiSpace.IsChart` (line 85 of `Suggested.lean`), and §§3.1–3.2 could attach `IsInvariantPoly`, `hilbertMap_eq_iff` and the other signature names to their statements.

## Verified sound

| Statement | Instances tried | Computed on the construction | Computed on the asserted side | Result | Change |
|---|---|---|---|---|---|
| Conventions 5 | Plane, f=y | ι(−∂ₓ)(−ω)=dy | −df=−dy | Opposite | R01 |
| 1.1 SikorskiSpace, generation | Empty family on two points, n=0 | Two open sets, all constants | Local constants on indiscrete pair are constant | Equal | — |
| 1.1 Smooth, subspaces, products | Cubic coordinate on ℝ times ordinary ℝ | Pullbacks x³,y smooth, derivative of F(x³,y) in x at zero is 0 | Inverse needs derivative 1 on a horizontal slice | One way | — |
| 1.1 quotient | Collapse ℚ, identity on ℝ | Constant pullbacks after collapse, arbitrary smooth pullbacks for identity | Two initial opens versus extra quotient opens, ordinary bumps work for identity | Both directions | — |
| 1.2 IsChart, extension | Half-line, ℚ, cubic chart on standard ℝ | x² extends, √x has infinite right slope, ℚ has no compact neighbourhood | Half-line closed, ℚ not locally closed, x cannot factor smoothly through x³ | Correct | — |
| 1.2 partitions | Two identical open sets covering ℝ, empty space | Weights 1/2+1/2=1, empty family has no points to test | Unit on ℝ, unique function on ∅ | Equal | — |
| 1.3 point derivations | Cross, cusp, cone | d(xy)=0 at origin, cusp coefficients t²,t³ vanish, three independent cone rays | Dimensions 2,2,3 respectively, cross off zero has dimension 1 | Equal | — |
| 1.3 chain rule and extension | x∂ₓ on cross, f=x² at (2,0) | 2x²=8, x∂ₓ(xy)=xy | 2x·x=8, ∂ₓ(xy)=y fails on vertical axis | Equal | — |
| 1.3 evenSmooth and evalVertex | Simultaneous sign reversal | x excluded, x²,xy,y² vanish at zero, products in 𝔪² vanish through degree three | Three independent quadratic classes generate by Schwarz and Hadamard, finrank 3 | Sanity check | — |
| 1.4 integral curves | ℚ, D(x)=1 | Every interval curve constant, singleton admits derivative 1 | Within-derivative predicate true, selected derivative 0 | Correct choice | — |
| 1.4 flows | Half-line at zero | Translation domain [0,∞), scaling flow eᵗx defined for all t | Both are derivations, only scaling gives a local group at zero | Boundary matters | R02 |
| 1.5 maximality | Translation on ℝ, half-line with boundary | Tangent at 0 spans ℝ by right differentiation | Orbit is ℝ, every open interval at 0 contains negative points | Fails with boundary | R02 |
| 1.5 orbits and regularity | Cross, irrational line in torus | Four half-axes plus origin, irrational line has zero period kernel | Five orbits, regular dimensions 1 off origin, line dimension 1 versus ambient 2 | Equal | — |
| 2.1 bracket, sharp, commutator | Canonical x,y and xy | Xₓ=−∂ᵧ, Xᵧ=∂ₓ, [Xₓ,Xₓᵧ]=∂ᵧ | π♯dx=∂ᵧ, −X_{x,xy}=∂ᵧ | Equal | — |
| 2.1 Casimir | so(3)* at (0,0,r) | Squared length bracket zero, xy block entries r,−r | Rank 2 for r≠0, rank 0 at zero | Equal | — |
| 2.2 subspaces and quotients | Plane, affine bracket, sign quotient | {x,y}=1 on x=0, {v,u}=0 on u=0 | First ideal fails, second descends, {x²,xy}=2x² invariant | Both tests | — |
| 2.3 Poisson flow | f=xy, g=x, h=y | φ=(eᵗx,e⁻ᵗy), pulled-back bracket eᵗe⁻ᵗ=1 | Original bracket 1, pushed Xₓ=−e⁻ᵗ∂ᵧ=X_{e⁻ᵗx} | Equal | — |
| 2.4 leaves, maximality | Half-plane and constant torus bivector | u(t)=u₀e⁻ᵗ for f=v, torus stabilizer {0}×ℤ | Positive half-plane rank 2, boundary points rank 0, torus leaves ℝ×S¹ | Equal | — |
| 2.4 leaf form | North pole r>0 | Oriented area on (−r∂₂,r∂₁) equals r² | Dividing by r gives r={x₁,x₂} | Equal | — |
| 2.5 smooth comparison | O(2), disconnected symplectic pair | Abelian Lie algebra gives rank 0, full orbit of 1 is {−1,1} | Identity-component orbit {1}, two connected components give two symplectic leaves | Equal | — |
| 3.1 Hilbert finiteness | V=0, signs on ℝ², S₃ permuting coordinates | Constants, even total degree, symmetric polynomials | 0 generators, 3 quadratics, elementary symmetric generators of degrees 1,2,3 | Equal | — |
| 3.1 Reynolds induction | Sign on line, p=x⁴ | R(1+x)=1, R(x²)=x² | x⁴=x²·x², coefficient degree 2<4, (1+x²)−x²=1 | Equal | — |
| 3.1 rotational generators | x=(1,0,2), y=(0,3,4) | (2,4,25,0,1,3) | 0²+3²=1·(25−16)=9 | Equal | — |
| 3.2 linearAction and descent | S₃ permutations of (1,2,3), compare (1,2,4) | Permutations give (6,11,6), other triple gives (7,14,8) | Same orbit for permutation, different sums exclude second orbit | Both directions | — |
| 3.2 compactness | Positive scalars acting on ℝ | All invariant polynomials constant, preimage of the image point is ℝ | Three orbits, preimage noncompact | Noncompact action excluded | — |
| 3.2 separation and properness | Sign action, σ=1+x² | σ(±2)=5, σ(3)=10, preimage of [1,5] is [−2,2] | Equal exactly up to sign, closed quotient image [1,∞), generator inhomogeneous | Lean broader | R05 |
| 3.2 semialgebraic image | Sign cone, circle weights (1,−1) | (0,2) gives (0,0,4), (1,i) gives (1,1,0,1) | uw=v²=0, X²+Y²=ab=1, negative u excluded | Equal | — |
| 3.3 Borel and formal Schwarz | 3t²x, even series with basis (1,x²) | ∂ₓ∂ₜ²=6, Σa₂ₙx²ⁿ | 2!·3=6, substitution in Σa₂ₙsⁿ at s=x² | Equal | — |
| 3.3 density | Exponential partial sums on [−1,1] | jth derivative truncates at N−j | Error ≤e/(N−j+1)! tends to zero for fixed j | Equal | — |
| 3.3(4) Whitney | A=[0,1], F₀=x, F₁=1 or 0, higher entries zero | Linear remainder 0 or y−x | Normalized error 0 or 1 for both specifications | Same extension test | R04 |
| 3.4 global Schwarz | Sign action, f=x⁴, σ=1+x² | f(2)=16, σ(2)=5 | (5−1)²=16, σ(0)=1 | Lean broader | R05 |
| 3.4 open Schwarz | Punctured line and empty U | 1/x² at 2 gives 1/4, empty image ∅ | 1/t at 4 gives 1/4, W=∅ works for ∅ | Local lifts glue | R03 |
| 3.4 compactness and parameters | Reflection, t=−1, u crosses 0 | Proposed separate lifts jump from 0 to 1/e | Both pull back to 0, joint lift identically 0 | Distinguishes | — |
| 3.4 polar map | d=(1,2), t=2, y=(3,4) | B=(4,6,16), A=(-2,-3,4) | B after A=(4,6,16), at t=0 all components zero | Equal | — |
| 3.4 flat parameter | n=1, unit sphere {−1,1} | x/abs(x) gives ±1, retraction fixes both points | Sign-invariant data agree there, σ(S⁰)={1}, cutoff avoids 0 | Restriction works | C01 |
| 3.4 Glaeser and slice | ν(x)=x² at p=1, also p=0 | Centered series 2h+h² or h² | Left inverse derivative 1/2 at 1, closed even-series image at 0 | Equal | — |
| 3.4 special cases | SO(1), torus, simultaneous signs | ±1 both square to 1, z=(1,i) gives radii (1,1) | x distinguishes ±1, xy distinguishes (1,1),(1,−1) despite equal norm | Wrong generators fail | — |
| 3.5 quotient charts | Rotations of plane and sphere | Disk radius 2 maps to [0,4), heights to [−1,1] | Squared radius and height give ordinary restricted germs by Schwarz | Equal | — |
| 3.5 smooth-action hypothesis | (x,y)↦(x,abs(x)−y) | Squaring gives identity, one-sided derivatives differ by 2fᵧ(0,−y) | Invariance forces constant on vertical axis, orbits of (0,0),(0,1) distinct | Excluded | — |
| 3.6 orbit strata | Rotating sphere and sign cone | Endpoints fixed, interior free, cone vertex fixed | Three interval strata and two cone strata, lower dimensions 0 | Equal | — |
| 3.7 diffeology | Sign line | s↦s pulls back to x², √s pulls back to abs(x) | First smooth, second fails on quotient plot x↦[x] | Both directions | — |
| 4.1 algebra and local lifts | Point, trivial circle, μ=1 | Z₁=point, Z₀=∅ | ℝ/0=ℝ, ℝ/ℝ=0, empty local condition automatic | Equal | — |
| 4.1 Lean comparison | Trivial group on plane, σ=μ=0 | ι₀σ=d0=0, whole plane at zero | Identity chart and all ordinary smooth functions, rank σ=0 | Lean broader | R06 |
| 4.2 Poisson reduction | Rotation of plane at zero | Invariant lifts r² and 1 have bracket 0 | Reduced point bracket 0, noninvariant x,y would give 1 | Equal | — |
| 4.3 tangent comparison | T*S¹ translations, SO(3) on T*S² | Fixed kernel dimensions 1 and 0 | Quotient dimension 0 in first, upstairs conjugacy locus dimension 2 in second | Different spaces | — |
| 4.3 restriction | Trivial group on plane | Local coordinate lifts x,y give {x,y}=1 | Descended form dx∧dy gives bracket 1, fields span dimension 2 | Equal | — |
| 4.4 leaves and pieces | Sign action on three points fixing one, trivial action on two | Both algebras ℝ², both brackets zero | Two point leaves each, respectively two pieces and one | Equal | — |
| 4.5 Casimirs | Sign cone, C=u or constant 7 | {u,v}=2u equals 2 at u=1, {7,v}=0 | u varies, 7 constant across vertex and open leaf | Equal | — |
| 4.5 connectedness, dense stratum | Trivial action on two points, transposition, empty level | Quotients have 2,1,0 components | Open strata counts 2,1,0, each nonempty component has one | Equal | — |
| 4.6 smooth locus | Cone vertex and (1,0,0) | Cotangent dimensions 3,2 and ranks 0,2 | Point stratum has empty interior, complement open symplectic | Both directions | — |
| Cone and radial models | q=(1,0), p=(2,0) | (u,v,w)=(1,2,4), brackets (2,8,8) | (e,f,h)=(1/2,2,2), 4ef=h²=4, {e,f}=2 | Equal | — |
| Circle reduction | z₁=1, z₂=i | μ=0, (s,X,Y)=(1,0,1) | {X,Y}=2, {s,X}=−2, {s,Y}=0, rank 2 | Equal | — |
| Spherical pendulum | Equator, σ₂=2, ℓ=0, and poles at rest | σ₃=4, brackets (1,4,0), pole brackets (0,0,0) | Casimir 4−4=0, conjugate momentum 2, pole rank 0 | Equal | — |

- All 23 numbered sections and 15 sampled sections examined. [Arms–Cushman–Gotay](https://www.pims.math.ca/~gotay/ACG.pdf), nine locator groups in author pagination, (2) p. 3, Theorem 1 and (3)–(5) p. 4, Proposition 2 pp. 8–10, Corollary 2 and Theorem 2 p. 11 for proper actions at attained values, §§4–5 pp. 12–15, Table 2 p. 17, Appendix p. 19.
- [Michor](https://www.mat.univie.ac.at/~michor/tgbook.pdf), 17 numbered units, Corollary 2.10 p. 10, §§3.2, 3.4–3.7, 3.10–3.16, 3.18–3.21 pp. 11–32. Compact Lie case after passing to the image, §3.7 global, §3.4 compact scalar jets.
- Mathlib, 10 representative declarations at 3b556f8 in `RingTheory/Derivation/Basic.lean` 50, `RingTheory/Ideal/Cotangent.lean` 40, `Analysis/Calculus/Deriv/Basic.lean` 191,236, `Analysis/Calculus/FDeriv/Basic.lean` 308, `LinearAlgebra/Basis/VectorSpace.lean` 293, `RingTheory/MvPolynomial/Homogeneous.lean` 45,536 and `GroupTheory/GroupAction/Defs.lean` 286,348.
- Tau Ceti, 12 representative declarations at cfcbe3f in `RingTheory/Poisson/Basic.lean` 60,123,250,290, `RingTheory/Poisson/Reduction.lean` 76,116, `Geometry/Symplectic/Hamiltonian/Reduction/SingularPoisson/SmoothFunctions.lean` 126,140,258,467,572,591. The quotient equivalence is linear, with bracket transport separately.
- 16 external section citations on Needs lines resolved below. Targeted build and supplier-gap check passed. `depcheck: 160 roadmaps, 1124 edges, 0 problem(s)` and `sections: 0 finding(s) against bedeb343ae3f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Direct Lean elaboration gave only 10 sorry warnings. All 19 declarations checked with `#check @name`. Both Sikorski instances on Smooth, the one on IsChart and the smooth action survive. The apparent twentieth declaration in “structure of” at line 38 is docstring text. Lean 59 introduces the new Sikorski carrier locally. None of 10 admissions closed with simp, rfl or infer_instance.
- New folder only, no fingerprint transitions. Geometry has `core = true`. Description includes all seven suppliers. No removed base items.
- Filed text: none found.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | LieGroupoidsPoisson §G4.1 | main 1010–1027 | yes | Bivector, bracket, Jacobi |
| 2.5 | LieGroupoidsPoisson §G4.5 | main 1153–1176 | yes | Immersed leaves and positive leaf form |
| 3.4 | SmoothBundlesConnections §B1.4 | main 482–500 | yes | Compact stabilizer and slice |
| 3.4 | NoncommutativeGeometry §N1.Tensor | main 65–103 | yes | Real projective completion, map and Fréchet completeness |
| 3.4 | SpectralManifolds §3.2 | main 571–580 | yes | Surjective continuous linear maps of F-spaces are open |
| 3.4 | SpectralManifolds §3.6 | main 705–721 | yes | Real nuclearity criteria and closed subspaces |
| 3.4 | LocallyConvexDuality §5.2 | main 1221–1235 | yes | One nuclear factor and a Hausdorff locally convex factor |
| 3.5 | SmoothBundlesConnections §B1.4 | main 482–500 | yes | Invariant balls and tubes |
| 3.6 | Orbifolds §3.1 | main 587–610 | yes | Compact actions, arbitrary isotropy, frontier condition |
| 3.6 | SmoothBundlesConnections §B1.4 | main 494–500 | yes | Slice by compact stabilizer |
| 3.7 | Orbifolds §1.4 | main 238–246 | yes | Locally free proper action |
| 3.7 | Orbifolds §2.6 | main 523–545 | yes | Coarse quotient plots |
| 4.3 | HamiltonianReduction §R3.2 | main 1631–1645 | yes | Proper action, singleton orbit locally closed |
| 4.3 | SmoothBundlesConnections §B1.4 | main 482–500 | yes | Averaging and tube |
| 4.5 | HamiltonianReduction §R3.1 | main 1533–1548 and following model | yes | Local form at zero |
| 4.5 | HamiltonianReduction §R3.2 | main 1631–1645 | yes | Stratified charts and frontier |
| Conventions 5 | LieGroupoidsPoisson §G4.6A | main 1191 | yes | Positive linear Poisson bracket |
| 2.5 | LieGroupoidsPoisson §G4.6B | main 1218 | yes | Connected group orbits |
| 3.4 | SpectralManifolds §10.6 | main 1836–1844 | yes | Scope exclusion for geometric triples |
| 4.4 | HamiltonianReduction §R3.2 | main 1631–1645 | yes | Pieces via §4.3 |
| Scope | HamiltonianReduction §R3.0b | main 1377 | with §R3.2 | Singular case of shifting at 1641–1643 |
| Scope | FormalConnectionsOpers §7.1 | main 1969–1976 | yes | Exclusion of algebraic comparison |

**Earlier findings at 4169151**

| Earlier id | Passage at this head | Assessment |
|---|---|---|
| R01 | Lean 238–241, “include smoothAction in” | Repaired. The hypothesis excludes the involution of README 704. |
| R02 | 866–871, “The range of the tangent map of `P → M`” | Repaired. The fixed kernel occurs before taking the quotient, as in `MomentMap/OrbitType/Stratum.lean` 277–289. |
| R03 | 448–460, “preserves each space of homogeneous polynomials” | Repaired. The induction now uses the homogeneous ideal and explains the unit ideal example. |
| R04 | 233–237, “`c(0) = x`” and “`HasDerivWithinAt`” | Repaired. This includes all derivatives on a singleton. |
| R05 | 651, “SpectralManifolds §3.2, §3.6” and “LocallyConvexDuality §5.2” | Repaired. The open mapping and tensor comparison inputs are supplied. |
| R06 | 531, “this compact, scalar-valued case” | Partly repaired. Borel has a separate proof. The compact case still overlaps #7211, now R04. |
| R07 | 628–634, “extend it to all finitely supported rows” | Repaired. Finite relations and `LinearMap.exists_extend` give a preimage. |
| R08 | Lean 285–293, “D.smooth = (h.reducedSmoothFunctions 0 : Set (Q → ℝ))” | Repaired. Local lifts and charts are present. R06 concerns the hypotheses. |
| R09 | Lean 212–224, “hilbertMap σ '' U ⊆ W” | Repaired. The open statement now has its own domain. |
| R10 | 783, “`Z_c = μ⁻¹(G·c)`” | Repaired. The whole orbit preimage is used. |
| C01 | 799–802, “single smooth function” | Repaired. Gluing is now justified separately from the Appendix convention. |
| C02 | 1008, “identity component `G⁰`” | Repaired. O(2) now yields point leaves. |

Downstream use: symplectic leaves (Summary 16–21), 6 clauses: locally closed subcartesian carrier → §§1.1–1.2; bracket with Hamiltonian vector fields → §§1.3–1.4, 2.1; local completeness → §2.3; connected immersed orbits → §1.5; tangent image and unique compatible symplectic form → §2.4(1–2); maximality → §2.4(3). Lean 36–44 identifies the missing singular flow, orbit and Poisson differential space structures.

Downstream use: invariant theory and proper orbit spaces (Summary 22–26), 7 clauses: compact continuous representation and finite generation → §3.1 and Lean 125; separation and properness → §3.2 and Lean 157, 170; closed semialgebraic image → Lean 182 and `TauCeti.IsSemialgebraic.image_eval` in `Geometry/RealAlgebraic/Semialgebraic/Image.lean` 198; global and invariant-open smooth lifts → §§3.3–3.4 and Lean 197, 212 subject to R03–R05; proper smooth action and slice → Conventions 6 and SmoothBundlesConnections §B1.4; quotient topology and pullbacks → §§1.1, 3.5; locally closed semialgebraic charts → §3.5 and Lean 249.

Downstream use: singular Poisson reduction (Summary 27–40), 7 clauses: proper symplectic action with equivariant μ → Layer 4 and `IsEquivariantMomentMap`; zero quotient, charts and local lifts → §§3.5, 4.1 and Lean 285 subject to R06; algebra and bracket → §§4.1–4.2 and `reducedSmoothFunctionsPoissonBracket`; pieces with descended forms → HamiltonianReduction §R3.2; local extension and Poisson inclusion → §4.3; leaves equal connected strata → §4.4 with the missing singular flows named at Lean 36–44; locally constant Casimirs → §4.5 and Lean 301.

The following comparison elaborated under the binders of Lean 269–277. Only the Casimir conclusion uses symplecticity and preservation of the form.

```lean
theorem downstreamComparison (h : σ.IsEquivariantMomentMap μ) (hσ : σ.IsSymplectic)
    (ha : ∀ g : G, SmoothForm.mpullback (fun x : M ↦ g • x)
      (ContMDiffSMul.contMDiff_const_smul (I := I) g) σ = σ) :
    let Q := MulAction.orbitRel.Quotient G (h.orbitPreimageSubMulAction 0)
    ∃ D : SikorskiSpace Q, D.smooth = (h.reducedSmoothFunctions 0 : Set (Q → ℝ)) ∧
      ∀ F : h.reducedSmoothFunctions 0,
        (∀ H, h.reducedSmoothFunctionsPoissonBracket 0 hσ ha F H = 0) →
        IsLocallyConstant (F : Q → ℝ) := by
  obtain ⟨D, hD, _⟩ := exists_sikorskiSpace_reducedSmoothFunctions h
  exact ⟨D, hD, isLocallyConstant_of_reducedSmoothFunctionsPoissonBracket_eq_zero h hσ ha⟩
```

Overlap check: read Orbifolds (main and #6810), GeometricQuantization (#6810), HamiltonianSystems (#480), LieGroupoidsPoisson (main and #6810), IntegrableSystems (#6682), HamiltonianReduction and ConvexityToric (main). No results-list entries. Orbifolds supplies compact stratification and coarse quotient plots, LieGroupoidsPoisson smooth leaves and the positive linear bracket, HamiltonianReduction reduction and strata, ConvexityToric Kirwan theory with connected fibres at the pin. Prequantum lifts, smooth dynamics and integrability share no singular theorem. The singular comparisons and compact invariant theory belong here. Main 17c6c1f, 487 open heads, board packages and both pins revealed one competing extension theorem (#7211, R04), no second folder, conflicting edits or lost ids.

Source independence: 31 passages compared against 2 full texts (ACG and Michor), including the quotient construction, polynomial generators, cutoff, gluing and Casimir docstring. No copied prose, tables or lists found. Śniatycki has the largest share, 39 of 76 explicitly author-named locator groups before References. The [Cambridge contents](https://www.cambridge.org/core/books/differential-geometry-of-singular-spaces-and-reduction-of-symmetry/7D73498C35A5975594605428DA8F9267) show independent organization at chapter level. Layer 1 combines Chapters 2 and 3, Layer 2 builds leaves from §§1.5 and 2.3, Layer 3 combines Chapter 4 with invariant theory for §3.5, which §4.1 needs for the Chapter 6 application. Detailed subsection order and wording in Śniatycki and the other unavailable texts below remain unverified.

Research link: [Sjamaar and Lerman (1991), abstract](https://annals.math.princeton.edu/1991/134-2/p05), build Hamiltonian dynamics on stratified spaces using the reduced Poisson algebra of Arms, Cushman and Gotay (1991). [Arms, Cushman and Gotay, §4](https://www.pims.math.ca/~gotay/ACG.pdf), apply compact invariant theory to functions on orbit spaces.

Scope: mainstream mathematics — symplectic geometry. Publisher listings confirm [Śniatycki](https://www.cambridge.org/core/books/differential-geometry-of-singular-spaces-and-reduction-of-symmetry/7D73498C35A5975594605428DA8F9267) (Cambridge 2013), [Schwarz](https://www.sciencedirect.com/author/7201633538/gerald-w-schwarz) (Topology 14, 1975), [Pflaum](https://link.springer.com/book/10.1007/3-540-45436-5) (Springer 2001), [Sjamaar–Lerman](https://annals.math.princeton.edu/1991/134-2/p05) (Annals 134, 1991). [ACG title page](https://www.pims.math.ca/~gotay/ACG.pdf) gives Springer MSRI 22, 1991. No author or repository owner matches tobiasdiez. §1.1 directly uses Mathlib topology and calculus.

## Not verifiable

- Śniatycki, Chapters 2–4 and 6. Cambridge chapter records did not expose the numbered statements, the sign attribution or the claim attributed to p. 24.
- Sjamaar–Lerman, §§1–6. The Annals abstract and JSTOR record do not give the precise properness and connectedness assumptions or the cited arguments in Layers 3–4.
- Pflaum, Theorems 4.4.2–4.4.3, Poénaru, LNM 510, and Tougeron, pp. 68–78. Springer and title lookups yielded no readable full texts.
- Field, Theorem 6.6.1 and Remark 6.6.3. World Scientific denied access (HTTP 403).
- Trèves, Proposition 43.9 and Theorems 51.5–6, and Sikorski (1972). Title searches did not return the cited books.
- Schwarz (1975) and Mather (1977). Journal records did not expose the articles. Michor supplies the global Schwarz argument.
- ACG. The author's pagination could not be matched against the printed proceedings.
- §§2.1, 2.3–2.5 and 4.6 include deductions from earlier statements or the libraries without separate printed locators. Only the deductions were tested for those clauses.

Automatic checks set aside as false positives: The local bindings at `Suggested.lean` lines 148, 165 and 188 install `linearAction ρ` from lines 141–143. A freely supplied instance could define a different orbit relation from the one induced by ρ.

## Source issues

- **Misprint** in ACG at Theorem 1 following (3), author-copy p. 4: the source says the second representative extends gμ; it should be a representative extending hμ, the second input; affects nothing.
- **Error** in ACG at §5 (10)–(11), author-copy p. 14: the source says the equation with σ₃, σ₅ nonnegative characterizes the image; it should be the equation with σ₃ ≥ σ₂² and σ₅ ≥ 0, excluding (0,1,0,0,0,0); affects nothing.
- **Error** in Michor at Remark 3.3(2), p. 13: the source says polynomial maps over ℂ have algebraic images; it should be constructible images, as (x,y) ↦ (x,xy) omits exactly the punctured vertical axis; affects nothing.
- **Misprint** in Michor at Remark 3.5, p. 14: the source says the two norms for jets on a 1-regular compact set are equal; it should be equivalent norms because one includes the remainder term; affects nothing.
- **Gap** in Michor at Lemma 3.14, p. 22: the source says the rescaled coordinates at t′ belong to Δ, using negative powers even at t′ = 0; it should be a separate argument at zero, where y′ = 0 and the segment lies on the axis; affects the proof.
- **Gap** in Michor at Lemma 3.14, p. 24: the source says prescribing the outer values on the cone gives a smooth ambient extension; it should be a smooth blend of H and h ∘ β₀ using a first-coordinate cutoff between 1/2 and 1, where the required values agree; affects the proof.
- **Misprint** in Michor at notation before §3.17, p. 26: the source says series begin in degree one and the augmentation ideal begins in degree two; it should be degree zero for the ring and degree one for the ideal; affects nothing.
- **Gap** in Michor at the proof of §3.15, p. 27: the source says invariant functions on an open slice admit extensions to the representation; it should be agreement on a smaller ball after multiplication by an invariant bump supported in the slice; affects the proof.
- **Gap** in Michor at the proof of §3.15, pp. 27–28: the source says the open slice images furnish domains for gluing throughout the punctured ambient space; it should be relative opens lifted to ambient opens, with the complement of the closed image added to the cover; affects the proof.
- **Misprint** in Michor at Lemma 3.20, p. 30: the source says the generator ring is on ℝᵏ and the outer germs are based at zero; it should be the invariant ring on the ℝᑫ slice and outer germs at μ(0) before centering; affects the proof.
- **Misprint** in Michor at the proof of Lemma 3.20, p. 31: the source says the derivative composite fixes ℝᵏ and A is locally invertible; it should be the identity on ℝˢ and a local left inverse of A; affects the proof.

## For the human reviewers

- Can the dominant source, Śniatycki (README 1153–1154), be checked for wording and subsection order in Chapters 2–4 and 6? Only chapter-level contents were accessible.
- Can the inaccessible primary locators above be checked in print, particularly Sjamaar–Lerman for §§4.3–4.5 and Field and Pflaum for §3.4?
- Michor's author copy (README 1166–1169) is marked as a March 2005 draft. I found no explicit reuse licence or copied exposition. Does the attribution suffice for the proof outline in §3.4?
