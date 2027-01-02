# Review of SingularPoissonGeometry (pull request #10052 at 4169151)
**Verdict:** needs changes

**Summary.** Changes are needed on ten points. Lean drops the smooth-action hypothesis from the orbit-space theorem, making it false, and the tangent formula used in reduction belongs to a space before quotienting. Other findings concern the curve and degree conventions, the level used for reduction, missing inputs and overlapping ownership in the Schwarz proof, and two headline statements that elaborate at the pins. There are two small corrections and no format notes, with inaccessible texts and the status of the lecture notes left for human review.

## R01 (P1) — The proper-action theorem admits a continuous involution whose smooth invariants cannot separate orbits.

In `TauCetiRoadmap/SingularPoissonGeometry/Suggested.lean`, lines 212–233, `#check @exists_sikorskiSpace_orbitRel_quotient` retains `MulAction G M` and `ProperSMul G M` but drops the group model, `LieGroup` and `ContMDiffSMul`. In `Mathlib/Topology/Algebra/ProperAction/Basic.lean`, lines 55–58, properness concerns only the map `(g,p) ↦ (g • p,p)`. Let the nonidentity element of the group of order two act on the plane by `(x,y) ↦ (x, |x| − y)`. This is a continuous involution. The action map in the properness test is proper since its two restrictions are closed graph embeddings.

For an invariant smooth `f`, the two one-sided x-derivatives of `f(x, |x| − y)` at zero are `fₓ(0,−y) ± fᵧ(0,−y)`. Equality forces `fᵧ(0,z) = 0` for every z. Thus all proposed smooth functions take equal values on the distinct orbits of (0,0) and (0,1). Their initial topology cannot be Hausdorff, contradicting lines 61 and 227–229. Name the instance `[smoothAction : ContMDiffSMul I I' ∞ G M]` at line 218 and put `include smoothAction in` around the theorem. I checked that this restores the group model and both hypotheses. The involution gives a negative Check for §3.5.

## R02 (P2) — The tangent intersection in §4.3 belongs to the fixed-stabilizer model before quotienting.

In `TauCetiRoadmap/SingularPoissonGeometry/README.md`, lines 797–798, “the tangent spaces `ker dμ ∩ (TM)^K` of the pieces” gives the wrong dimension. For circle translations on T⁎S¹ with μ = p, K is trivial, the intersection is the tangent line to the zero section, and the reduced piece is a point. Even the conjugacy locus upstairs can differ from the exact-stabilizer model. For SO(3) on T⁎S² at the zero section, the kernel is the base plane and its SO(2)-fixed subspace is zero, while the conjugacy locus is the entire sphere.

`TauCetiRoadmap/SymplecticGeometry/HamiltonianReduction/README.md` §R3.2, lines 1631–1645, gives descent and compatibility. The range hypothesis in `TauCeti/Geometry/Symplectic/Hamiltonian/MomentMap/OrbitType/Poisson/SmoothFunctions.lean`, lines 114–123, concerns the inclusion of P in M. Use the wording of lines 780–786 throughout. Take P at fixed K and fixed dimension of the K-fixed tangent space, restrict the pullback identity to P, and cite `exists_isSmoothEmbedding_coe_orbitTypeLevelSubMulAction_of_sigmaCompactSpace` in `MomentMap/OrbitType/Stratum.lean`, lines 277–289, for the range. Use boundaryless models and note that the second-countable locally compact M is σ-compact. The quotient model is P/W.

## R03 (P2) — The inhomogeneous generators in §3.1 do admit degree-lowering relations.

The explanation at README lines 444–446 says “no relation `p = Σ rⱼ pⱼ` lowers degrees”. For the very pair displayed there, `x⁴ = x²·x² + 0·(1 + x²)` has invariant nonzero coefficient of degree 2 < 4. The obstruction is that the ideal contains 1, whereas every positive-degree homogeneous generator vanishes at zero. Say that such generators cannot generate this ideal. At line 438 say that averaging preserves each homogeneous subspace. It can lower the degree of a polynomial, as `R(1 + x) = 1` shows.

## R04 (P2) — The derivative convention in §1.4 changes existence on singleton domains.

At README lines 231–235 the equation “`d/dt f(c(t)) = (Xf)(c(t))`” must cover the interval {0}. On the differential subspace ℚ of ℝ, differentiation of local smooth extensions is well defined by density and gives a derivation D with D(id) = 1. Every continuous interval curve in ℚ is constant, so only a singleton domain can work. On that domain Lean's `derivWithin` gives 0, whereas `HasDerivWithinAt` holds with prescribed value 1.

Specify `c(0) = x` and require `HasDerivWithinAt (f ∘ c) (X f (c t)) I t` for each t in I, using any extension outside I. This also resolves the endpoint in the half-line Check. I tested both singleton calculations against `Mathlib/Analysis/Calculus/Deriv/Basic.lean`, lines 191 and 236, and `Mathlib/Analysis/Calculus/FDeriv/Basic.lean`, line 308.

## R05 (P2) — The projective–injective comparison in §3.4 has a different supplier.

The contract at README lines 1055–1058 sends the comparison needed at lines 563–567 to SpectralManifolds §3.6. `TauCetiRoadmap/SpectralManifolds/README.md`, lines 705–721, supplies the real nuclear Fréchet interface and mentions “nuclear-space consequences” for the projective product. It does not state the comparison with the injective product. Completeness alone would be insufficient. On ℓ² the sum of the first n diagonal basis tensors has projective norm n and injective norm 1.

Keep that interface and add LocallyConvexDuality §5.2 to the needs at lines 600–601 and the contracts. `TauCetiRoadmap/LocallyConvexDuality/README.md`, lines 1221–1235 and 1493–1505, explicitly supplies the canonical isomorphism for one nuclear factor and a Hausdorff locally convex second factor. For the open mapping theorem used at line 559 cite SpectralManifolds §3.2.

## R06 (P2) — Two roadmaps claim the same Whitney extension theorem.

“Whitney's extension theorem … is a target here” in §3.4, lines 573–577, duplicates #7211, `TauCetiRoadmap/MotivicEtaleKTheory/README.md` §3.5, lines 362–364. Take its open set to be ℝⁿ, its relatively closed set to be the given compact set and its target to be ℝ. Taking the closed set to be {0} also gives the realization in §3.3(1). On main, line 728 only requests the theorem, so citing the revision as an existing supplier would leave a gap.

Give the general theorem one earlier home, for example a supplier addition to DifferentialGeometry alongside its smooth calculus, and cite that unit for the compact application here. Coordinate the same reference with #7211. The factorial calculation in §3.3 can stay as a derivation using the pinned parameter theorem.

## R07 (P2) — The duality argument for Glaeser's lemma lacks its closed-range input.

“By duality in the reflexive Fréchet space `C∞`” at README lines 587–589 leaves open why the jet image is closed. [Michor, Lemma 3.19, p. 29](https://www.mat.univie.ac.at/~michor/tgbook.pdf) passes to the transpose and uses the topology of point-supported distributions. The inputs at lines 600–604 give neither this transposition theorem nor the description of that dual. Reflexivity alone cannot do it. The diagonal operator with entries 1/n on ℓ² has dense image missing the vector (1/n).

One short proof uses §3.3(1). Center ν at its value at the base point. Each output coefficient of formal substitution is a finite linear combination of input coefficients. A jet in the closure satisfies every finite linear relation among these rows, so its coordinates define a linear functional on their span. Extend it to all finitely supported rows by `LinearMap.exists_extend` (`Mathlib/LinearAlgebra/Basis/VectorSpace.lean`, line 293). Its values on the basis give a formal preimage, realized by Borel's lemma. This proves closedness in the coefficientwise topology with an explicit input to cite.

## R08 (P2) — The identification of the reduced differential structure with the pinned algebra is statable.

The headline at README lines 27–40 and §4.1, lines 735–741, requires local invariant lifts to give exactly the pinned algebra on the quotient, with locally closed charts. The Casimir theorem at Lean lines 260–268 assumes membership in that algebra and says nothing about the induced smooth structure. Neither singular flows nor a new stratum carrier are needed for this comparison. The following signature elaborated in `section Reduction` with the existing imports. Add this comparison and name it in the README. Equality of the smooth functions lets §4.2 use the pinned bracket directly.

```lean
theorem comparison (h : σ.IsEquivariantMomentMap μ) (hσ : σ.IsSymplectic)
    (ha : ∀ g : G, SmoothForm.mpullback (fun x : M ↦ g • x)
      (ContMDiffSMul.contMDiff_const_smul (I := I) g) σ = σ) :
    let Q := MulAction.orbitRel.Quotient G (h.orbitPreimageSubMulAction 0)
    ∃ D : SikorskiSpace Q, D.smooth = (h.reducedSmoothFunctions 0 : Set (Q → ℝ)) ∧
      (∀ f : Q → ℝ, f ∈ D.smooth ↔ ∀ q : Q, ∃ g : M → ℝ, ContMDiff I' 𝓘(ℝ) ∞ g ∧
        (∀ a : G, ∀ x, g (a • x) = g x) ∧ ∀ᶠ r in 𝓝 q,
          ∀ z : h.orbitPreimageSubMulAction 0, Quotient.mk _ z = r → f r = g z) ∧
      T2Space Q ∧ SecondCountableTopology Q ∧
      ∀ x : Q, ∃ U, IsOpen U ∧ x ∈ U ∧ ∃ (n : ℕ) (e : U → Fin n → ℝ),
        SikorskiSpace.IsChart U e ∧ IsLocallyClosed (Set.range e) := by sorry
```

## R09 (P2) — The Schwarz signature omits the invariant open sets used for slice charts.

README §3.4, lines 522–525, includes invariant open U, and §3.5, lines 624–630, uses a slice ball. Lean lines 195–204 require a globally smooth input. For the sign action on the punctured line, `1/x²` lifts to `1/t` for t > 0 but has no continuous extension at zero. Add the open-set clause with the lift defined on a neighbourhood of the image. This version elaborated with the same representation and generators.

```lean
theorem openSchwarz
    {K : Type*} [Group K] [TopologicalSpace K] [IsTopologicalGroup K] [CompactSpace K]
    {n k : ℕ} (ρ : K →* GL (Fin n) ℝ)
    (hρ : Continuous fun g ↦ (ρ g : Matrix (Fin n) (Fin n) ℝ))
    (σ : Fin k → MvPolynomial (Fin n) ℝ) (hσ : ∀ i, IsInvariantPoly ρ (σ i))
    (hgen : ∀ q, IsInvariantPoly ρ q → q ∈ Algebra.adjoin ℝ (Set.range σ))
    (U : Set (Fin n → ℝ)) (ho : IsOpen U)
    (hu : ∀ g : K, ∀ x ∈ U, (ρ g : Matrix (Fin n) (Fin n) ℝ) *ᵥ x ∈ U)
    (f : (Fin n → ℝ) → ℝ) (hf : ContDiffOn ℝ ∞ f U)
    (hi : ∀ g : K, ∀ x ∈ U, f ((ρ g : Matrix (Fin n) (Fin n) ℝ) *ᵥ x) = f x) :
    ∃ V F, IsOpen V ∧ hilbertMap σ '' U ⊆ V ∧ ContDiffOn ℝ ∞ F V ∧
      ∀ x ∈ U, f x = F (hilbertMap σ x) := by sorry
```

## R10 (P2) — The algebra at an arbitrary value uses the preimage of its coadjoint orbit.

README line 720 fixes `Z = μ⁻¹(0)`. Lines 725–732 then describe the algebra “at every value `c`” using `Z/G` and `I_Z^G`. For the trivial circle action on a point with μ = 1 from line 857, c = 1 gives a point with algebra ℝ. The zero level is empty with the zero algebra.

Use `Z_c = μ⁻¹(G·c)` in both places and specialize to `Z = Z₀` afterwards. See `TauCeti/Geometry/Symplectic/Hamiltonian/Reduction/SingularPoisson/SmoothFunctions.lean`, lines 126–145 and 572–591, where the domain uses `orbitPreimageSubMulAction c` and the ideal uses the range of the coadjoint orbit map.

## C01 — The Appendix of Arms–Cushman–Gotay gives the global restriction convention.

At README lines 739–741 the Appendix reference appears to support the gluing argument. In the [author copy](https://www.pims.math.ca/~gotay/ACG.pdf), the Appendix, p. 19, defines smoothness by a single extension. Move that pointer to the global definition. The local-to-global argument follows from §§1.2 and 3.5, with the invariant partition construction also in the proof of Proposition 2, pp. 8–10.

## C02 — The last worked example should retain the identity component from §2.5.

“Coadjoint orbits” at README line 928 is ambiguous for a disconnected integrating group. For O(2), the full orbit of 1 is {−1,1}, whereas the Lie algebra is abelian and the leaves are points. Write “coadjoint orbits of G⁰” as in lines 416–417.

## Verified sound

| Statement | Instances tried | Computed on the construction | Computed on the asserted side | Result | Change |
|---|---|---|---|---|---|
| 1.1 generation, products, subspaces | Empty generators on two points, product with ℝ | Two opens, only constants on first factor | Product functions depend only on the real coordinate, singleton slice has ordinary smooth functions | Equal | — |
| 1.1 SikorskiSpace, Smooth | Generate ℝ by x³ | x³ pulls back smoothly, inverse cube root is continuous | Every smooth G(x³) has derivative 0 at zero, identity has derivative 1 | One direction only | — |
| 1.1 quotient | Collapse ℚ, compare identity on ℝ | Collapse gives only constants by density, identity gives x | Two initial opens versus additional quotient opens, real bumps separate in identity case | Criterion distinguishes both | — |
| 1.2 IsChart, local closedness | ℚ, half-line, cube chart on ordinary ℝ | ℚ misses irrational limits in every interval, half-line closed, cube embedding bijective | No compact neighbourhood in ℚ, compact [0,1] at zero, cube fails inverse germ derivative test | Distinct | — |
| 1.2 extension and bumps | Half-line, empty cover of ∅ | x extends by x, √x has difference quotient 1/√x | Derivative 1 versus unbounded quotient, empty partition imposes zero equations | Equal | — |
| 1.3 cotangent and chain rule | ℝⁿ for n = 0,1,2 and F(x)=x² | Coordinate classes number 0,1,2, derivative at 3 is 6 | Dual ranks 0,1,2, Leibniz gives 3+3 | Equal | — |
| 1.3 ambient derivations | Cross and cusp at zero | d(xy) = 0 there, d(xy) = dy at (1,0) | Cross dimensions 2,1. Cusp coefficients of t²,t³ force both partials zero, dimension 2 | Equal | — |
| 1.3 evenSmooth, evalVertex | Sign action on plane | x excluded, x²,xy,y² evaluate to 0, constant 1 to 1 | Products in the squared ideal vanish through degree 3, three independent quadratics generate by Schwarz and Hadamard | Rank 3 | — |
| 1.4 maximal interval | D on ℚ, c(0)=0 | D(id)=1, every continuous interval image a point | Singleton within derivative predicate accepts 1, total derivative returns 0 | Different | R04 |
| 1.4 vector fields | Half-line, cross | Translation at 0 lasts [0,∞), scaling lasts ℝ | Scaling inverse e⁻ᵗ, ∂ₓ(xy)=y versus x∂ₓ(xy)=xy | Translation fails, scaling works | — |
| 1.5 orbits and regular points | Cross, half-line | Four open rays and vertex, one ray and endpoint | Five versus two orbits, cross tangent jumps from 1 to 2 only at vertex | Equal | — |
| 1.5 maximality | Torus velocity (1,√2) | Periods require t,√2t integral, only 0 | Intrinsic dimension 1, dense subspace tangent dimension 2, open time interval maps to open arc intrinsically | Correct topology | — |
| 2.1 Poisson structure | Plane, {x,y}=1 | P x y=1, Xₓ(y)=−1, Xᵧ(x)=1 | π♯dx=∂ᵧ, [Xₓ,Xₓᵧ]=∂ᵧ=−Xₓ | Signs agree | — |
| 2.1 Casimir and rank | so(3)* at (0,0,r) | Bracket matrix has entries ±r, squared norm brackets vanish | Rank 2 for r≠0, 0 otherwise, radial differential killed | Equal | — |
| 2.2 subspaces and quotients | Canonical plane, {v,u}=u, simultaneous signs | {x,y} restricts to 1, {v,u} to 0 at u=0 | First ideal fails, second descends, {x²,xy}=2x² is invariant | Both directions | — |
| 2.3 flow and pushforward | Xᵥ on {u≥0} | φₜ(u,v)=(e⁻ᵗu,v), {v,e⁻ᵗu}=e⁻ᵗu | {v,u}∘φₜ=e⁻ᵗu, pushforward of Xᵤ is eᵗXᵤ=X_(u∘φ₋ₜ) | Equal | — |
| 2.4 leaves | Half-plane, irrational torus bivector | Interior rank 2, boundary rank 0, torus periods {0}×ℤ | Open leaf and singleton leaves, dense ℝ×S¹ leaves of dimension 2 | Equal | — |
| 2.4 leaf form | North pole r>0 | X₁=−r∂₂, X₂=r∂₁, oriented area r² | Area divided by r gives r={x₁,x₂}, zero orbit has zero form | Equal | — |
| 2.5 comparison and worked example | O(2) on its dual at 1, two symplectic points | Zero Lie bracket gives zero Hamiltonian fields, two point components give two leaves | G⁰ orbit {1}, full orbit {−1,1} | Clarify abbreviation | C02 |
| 3.1 IsInvariantPoly, Hilbert | Zero representation space, signs on plane | Constants need 0 generators, x changes sign, x²,xy,y² do not | Even exponents or two odd exponents give the three generators, (xy)²=x²y² | Equal | — |
| 3.1 degree | Sign line | R(1+x)=1, generators differ by 1 | x⁴=x²·x² has coefficient degree 2<4 | Counterexample | R03 |
| 3.1 rotations | x=(1,0,2), y=(0,3,4) | Six generators give (2,4,25,0,1,3) | 0²+3²=1·(25−16)=9 | Equal | — |
| 3.2 linearAction, Hilbert map, descent and separation | S₃ acting on (1,2,3) | Six permutations give (6,11,6), (1,1,4) gives (6,9,4) | Roots of t³−6t²+11t−6 are exactly 1,2,3 | Both directions | — |
| 3.2 properness and closed embedding | x² and 1+x² | [0,4] pulls back under x² to [−2,2] | Images [0,∞), [1,∞) closed, inverse orbit given by √t or √(t−1) | Polynomial generator changes agree | — |
| 3.2 semialgebraic image | Sign cone, weights (1,−1) | (0,2) maps to (0,0,4), (1,i) to (1,1,0,1) | uw=v²=0, X²+Y²=ab=1, (−1,0,0) fails positivity | Equal | — |
| 3.3 Borel and formal invariants | Σ m! tᵐ, exp(x²), tuple (1,x²) | m=2 coefficient 2 gives derivative 4, successive coefficient ratio m+1 | Derivatives (m!)², radius 0, removing constant gives coefficients 1,1,1/2 in x² | Equal | R06 ownership |
| 3.3 density | Exponential partial sums on [−1,1] | j-th derivative truncates at N−j | Tail ≤ e/(N−j+1)! for N≥j, sign average gives cosh | Tends to 0 | — |
| 3.4 compact image and parameters | Product of signs acting by first sign, reflection on w | Image order 2, (u,w)↦uw² lifts to ut | Zero lift at t=−1 can jump from 0 to e⁻¹, joint lift 0 exists | Separate choices insufficient | — |
| 3.4 tensor comparison | ℝ⊗F, diagonal sum of n tensors in ℓ² | Scalar factor gives original norm, diagonal trace norm n | Scalar factor unchanged, diagonal operator norm 1 | Nuclearity matters | R05 |
| 3.4 Whitney extension | Compact {0}, coefficient 2t² | Prescribed second derivative 4 | Whitney jet (0,0,4,0,…) extends by 2t² | Same theorem | R06 |
| 3.4 polar step | d=(2,3), t=2, y=(1,1) | B=(4,4,8), A gives (−2,1,−1) | B after A=(4,4,8), t=0 gives origin | Equal | — |
| 3.4 jet image | ν(t)=t², diagonal 1/n on ℓ² | Odd coefficients all zero, even coefficients unrestricted | Closed coordinate subspace, versus truncations converging to (1/n) with preimage (1,1,…) outside ℓ² | Duality input needed | R07 |
| 3.4 slice re-expression | Sign line, slice at 1 | ν−1=2t+t², stabilizer trivial | Local inverse √(1+s)−1 has derivative 1/2, product of derivatives 1 | Equal | — |
| 3.4 global and open Schwarz | Sign line, punctured line, empty open | x⁴ lifts to t², x⁻² lifts to 1/t for t>0 | Second lift diverges at 0, empty domain allows zero lift | Different domains | R09 |
| 3.4 radial tests | SO(1), SO(2), signs on plane, coordinate tori | ±1 have same radius, SO(1) leaves both fixed, SO(2) exchanges them | xy=±1 at (1,±1), both squared radii 2. Independent rotations retain both coordinate norms | Radial distinction | — |
| 3.5 quotient topology | Involution of R01 | At x=0 the orbits through y=0,1 are {0}, {−1,1} | Every invariant smooth function gives one value for both | Fails in Lean | R01 |
| 3.5 charts | O(1), SO(2) on S², real translations | Slice (−2,2) maps to [0,4), heights range [−1,1] | Norm cut t<4, two poles fixed, translation quotient singleton in ℝ⁰ | Equal | — |
| 3.6 strata | Connected rotations on S², signs on plane | Two poles and principal type, vertex and punctured cone | Interval has 3 flow orbits, cone 2 strata, endpoints fixed | Equal | — |
| 3.7 diffeology | Sign line | Pullbacks of t and √t are x² and abs(x) | First smooth, second has slopes ±1, same test on quotient plots | Both directions | — |
| 4.1 induced functions | Trivial group on plane, zero level | Local coordinate x extends globally, abs(x) fails at zero | Pinned membership yes for x, no for abs(x), products x·y=xy | Statable comparison | R08 |
| 4.1 value | Trivial circle on point, μ=1 | At c=1, Z_c has one point, constants form ℝ | Z₀ empty, 1=0 on its quotient | Different | R10 |
| 4.1 extension pointer | Closed {0,1} in ℝ | Values (a,b) lift by a+(b−a)x | Restriction returns (a,b), two local lifts glue | Pointer only | C01 |
| 4.2 bracket and lift independence | Circle on T⁎S¹ × ℝ² with μ=p | {x+p,y}=1, {p,y}=0 | At p=0 reduced {x,y}=1, vanishing ideal maps to 0 | Equal | — |
| 4.3 comparison | Zero sections of T⁎S¹ and T⁎S² | Fixed kernel dimensions 1 and 0, conjugacy loci dimensions 1 and 2 | Both quotients have dimension 0 | Different spaces | R02 |
| 4.3 local extension and span | Free circle with spectator plane | Lifts x,y have bracket 1 | Restricted fields −∂ᵧ,∂ₓ span rank 2 | Equal | — |
| 4.4 leaves versus pieces | Involution fixing one of three points, trivial action on two points | Both algebras ℝ² with zero bracket | Two leaves each, piece counts 2 and 1 | Grouping differs | — |
| 4.5 Casimir | Two disjoint planes, F=0,1 respectively | All brackets vanish, x has bracket 1 with y | F locally constant on both, x varies. Off-algebra zero convention excluded | Equal | — |
| 4.5 components | Two points exchanged, two fixed, empty level | Quotient cardinalities 1,2,0 | One open stratum per nonempty component, 1,2,0 total | Hypotheses matter | — |
| 4.6 smooth locus | Cone vertex and u>0 | Cotangent ranks 3 and 2, bracket ranks 0 and 2 | Vertex stratum has empty interior, complement open symplectic | Both directions | — |
| Worked cone and radial reduction | x=1,p=2, collinear q,p | u,v,w=1,2,4 give brackets 2,8,8 and uw−v²=0 | e,f,h=1/2,2,2 give h,−2e,2f=2,−1,4 and 4ef=h²=4 | Equal | — |
| Worked weights | z₁=1,z₂=i | μ=0, s=1,X=0,Y=1, all three commute with μ | Brackets 2s,−2Y,2X=2,−2,0 and s²=X²+Y²=1 | Equal | — |
| Worked pendulum | Equator with vertical unit covector, zero poles | (0,1,1) gives brackets 1,2,0 and Casimir 0 | Conjugate bracket 1, poles give three zero brackets, tangent rank 3 | Equal | — |

- 15 sampled sections examined. [ACG](https://www.pims.math.ca/~gotay/ACG.pdf), 9 locator groups in the author pagination, (2) p. 3, Theorem 1 and (3)–(5) p. 4 for attained values, Proposition 2 pp. 8–10, Corollary 2 and Theorem 2 p. 11 for proper actions at attained values (empty quotient automatic), §4 pp. 12–13, §5 pp. 14–15, Table 2 p. 17, Appendix p. 19.
- [Michor](https://www.mat.univie.ac.at/~michor/tgbook.pdf), 10 groups, Corollary 2.10 p. 10, 3.2 pp. 11–12, 3.4–3.6 pp. 13–16, 3.7(3–4) p. 16, 3.10 p. 17, 3.11 pp. 17–18, 3.12–3.14 pp. 18–24, 3.15–3.16 pp. 25–28, 3.18–3.20 pp. 28–31, 3.21 p. 32. The proof works with compact Lie groups after passing to the image. The punctured-space step uses zero fixed subspace.
- 6 Mathlib sites at `3b556f8` include `Topology/Algebra/ProperAction/Basic.lean` 55, `Analysis/Calculus/Deriv/Basic.lean` 191, 236, `Analysis/Calculus/FDeriv/Basic.lean` 308, `LinearAlgebra/Basis/VectorSpace.lean` 293 and `Geometry/Manifold/IntegralCurve/Basic.lean` 67.
- 8 Tau Ceti sites at `cfcbe3f` include `Geometry/Manifold/ContMDiff/Borel.lean` 139–153, `Geometry/Lie/Subgroup/Embedded.lean` 308 and, under `Geometry/Symplectic/Hamiltonian`, `Reduction/SingularPoisson/SmoothFunctions.lean` 126, 467, 572, `MomentMap/OrbitType/Poisson/SmoothFunctions.lean` 93, 114 and `MomentMap/OrbitType/Stratum.lean` 277.
- 14 direct section citations to 6 roadmaps resolved, with two partial matches. New folder only, 3 files, `math.SG` and `core = true`, zero fingerprint transitions. Title and description identify the addition, suppliers and existing reduced algebra.
- Targeted build and supplier-gap check passed. Direct `lake env lean` gave only 8 `sorry` warnings. Compared `#check @name` for all 17 declarations. The words “structure of” at line 36 are in the module docstring. Both chart and map predicates retain their instances, the Casimir theorem retains properness and smoothness, and R01 loses smoothness. No admission closed by `rfl`, `simp` or `infer_instance`, no matching single library result found. One declared sanity check.
- `depcheck: 160 roadmaps, 1123 edges, 0 problem(s)` and `sections: 0 finding(s) against bedeb343ae3f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`
- Filed text: none found.

| Earlier finding | Passage at this head | Status |
|---|---|---|
| R01 | “homogeneous invariants of positive degree”, 439–443 | Repaired induction. See current R03 for the added example. |
| R02 | “Its image `ρ(K)` is compact”, 529–537 | Repaired by the closed matrix image. |
| R03 | “three functional-analytic inputs”, 553–567 | Partly repaired. Joint surjectivity and averaging are stated. See current R05 for the comparison. |
| R04 | “Tau Ceti already has the bracket”, 753–763, “on the manifold models `P/W`”, 780–786 | Repaired ownership. See current R02 for the subsequent application. |
| R05 | “`MulAction.orbitRel`”, Lean 139–150 | Repaired with the representation action. |
| R06 | “Orbifolds §3.1 proves”, 656–671 | Repaired for compact stabilizer slices. |
| R07 | “`X_f = {·, f} = −P f`”, 312, and `quotient`, `restrict`, 343–349 | Repaired. |
| R08 | “vanishes off `U`”, 139–143 | Repaired in both directions. |
| R09 | “the conclusion can fail”, 856–858 | Repaired with both two-point actions. |
| R10 | “realize each `m! Φₘ`”, 494–496 | Repaired with the parameter theorem. |
| R11 | “`F : h.reducedSmoothFunctions 0`”, Lean 264 | Repaired on the bundled algebra. |
| R12 | “`∃ D : SikorskiSpace`”, Lean 225–232 | Partly repaired. Chart and pullback present, smooth action lost, current R01. |
| C01 | “the reduced Poisson algebra that Tau Ceti already has”, description | Repaired, all six suppliers named. |
| C02 | “the identity component `G⁰`”, 853 | Repaired, pinned chamber theorem at 852. |
| N01 | “for background”, 933 | Repaired. |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.5 | LieGroupoidsPoisson §G4.1 | main 1010–1027 | yes | Bivector and sharp sign |
| 2.5 | LieGroupoidsPoisson §G4.5 | main 1153–1173 | yes | Immersed leaves with forms |
| 3.4 | SmoothBundlesConnections §B1.4 | main 482–500 | yes | Slice after Lie image reduction |
| 3.4 | NoncommutativeGeometry §N1.Tensor | main 65–105 | yes | Real projective completion, map, completeness |
| 3.4 | SpectralManifolds §3.6 | main 705–721 | partly | Real interface. Comparison in LocallyConvexDuality §5.2, R05 |
| 3.5 | SmoothBundlesConnections §B1.4 | main 482–500 | yes | Tubes for smooth proper actions |
| 3.6 | Orbifolds §3.1 | main 585–610 | yes | Compact actions, unrestricted stabilizers |
| 3.6 | SmoothBundlesConnections §B1.4 | main 482–500 | yes | Compact slice group |
| 3.7 | Orbifolds §1.4 | main 238–247 | yes | Proper action with finite stabilizers |
| 3.7 | Orbifolds §2.6 | main 523–546 | yes | Coarse diffeology |
| 4.3 | HamiltonianReduction §R3.2 | main 1631–1645 | partly | Descent and compatibility. Fixed tangent range in the pin, R02 |
| 4.3 | SmoothBundlesConnections §B1.4 | main 482–500 | yes | Tubes and compact averaging |
| 4.5 | HamiltonianReduction §R3.1 | main 1533–1550 | yes | Local normal form at zero |
| 4.5 | HamiltonianReduction §R3.2 | main 1631–1645 | yes | Stratified charts at the closed orbit {0} |
| Conventions 5 | LieGroupoidsPoisson §G4.6A | main 1191 | yes | Positive linear bracket |
| 2.5 Check | LieGroupoidsPoisson §G4.6B | main 1218 | yes | Identity component |
| 3.4 scope | SpectralManifolds §10.6 | main 1836 | yes | Compact geometric triples |
| 4.4 | HamiltonianReduction §R3.2 | main 1631–1645 | yes | Via §4.3, connected components of pieces |
| Scope | HamiltonianReduction §R3.0b | main 1377 | with §R3.2 | Singular shifting at 1641–1643 |
| Scope | FormalConnectionsOpers §7.1 | main 1969–1976 | yes | Algebraic Lie–Rinehart comparison excluded |

Downstream use: symplectic leaves (Summary lines 16–21), 6 clauses: locally closed subcartesian carrier → §§1.1–1.2; bracket and Hamiltonian vector fields → §§1.4, 2.1 with R04; local completeness → §2.3; connected immersed partition → §1.5; sharp image and unique closed compatible form → §2.4(1–2); maximality → §§1.5, 2.4(3). Lean lines 34–42 identify the missing singular flows and orbits.

Downstream use: compact invariants and proper quotients (Summary lines 22–26), 7 clauses: continuous compact representation and homogeneous generators → §3.1 and Lean 123; separation and properness → §3.2 and Lean 155, 168; closed embedding and semialgebraicity → Lean 180 and `TauCeti.IsSemialgebraic.image_eval`; smooth factorization → §§3.3–3.4 and Lean 195 with R05–R07, R09; smooth proper action and tube → Conventions 6 and SmoothBundlesConnections §B1.4; quotient topology and smooth pullback → §§1.1, 3.5; locally closed semialgebraic charts → §3.5 and Lean 225 with R01. Polynomial changes of generators at line 542 account for Lean's inhomogeneous tuples.

Downstream use: singular reduction (Summary lines 27–40), 7 clauses: proper symplectic action and equivariant μ → Layer 4 and `IsEquivariantMomentMap`; zero-level quotient and locally closed charts → §§3.5, 4.1 with R08, R10; algebra, multiplication and bracket → §§4.1–4.2 and `reducedSmoothFunctionsPoissonBracket`; pieces and descended forms → HamiltonianReduction §R3.2; Poisson restriction and local extension → §4.3 with R02; singular Hamiltonian flows and leaves equal connected strata → §4.4, missing flow carrier named at Lean lines 34–42; locally constant Casimirs → §4.5 and Lean 260.

Overlap check: read Orbifolds (main, #6810), GeometricQuantization (#6810), HamiltonianSystems (#480), LieGroupoidsPoisson (#6810 and main), IntegrableSystems (#6682), HamiltonianReduction and ConvexityToric (main). The third list was empty. Orbifolds owns compact stratification and coarse presentations, LieGroupoidsPoisson smooth leaves, HamiltonianReduction strata and forms, ConvexityToric the convexity theory with Kirwan connectedness at the pin. Prequantization, Banach dynamics and regular integrability share no singular target. The search across main, open heads, packages and both pins found the Whitney overlap with MotivicEtaleKTheory (#7211), R06. No second copy, dropped id or conflicting folder edit.

Source independence: 26 passages compared with 2 full texts, ACG and Michor, including the quotient, rotational generators, Hilbert image, formal invariants, Schwarz docstring and pendulum. No shared exposition or reproduced table found. Śniatycki accounts for 39 of 72 explicitly author-named locator groups before References. The [Cambridge contents](https://www.cambridge.org/core/books/differential-geometry-of-singular-spaces-and-reduction-of-symmetry/7D73498C35A5975594605428DA8F9267) show Layer 1 combining Chapters 2–3, Layer 2 separating the leaf theorem, Layer 3 combining invariant theory with Chapter 4 and Layer 4 drawing on Chapter 6. The chains §§1.3→1.4→1.5→2.4 and §§3.2→3.4→3.5→4.1 force the order. Independent at chapter level. Detailed contents and wording of Śniatycki and the inaccessible texts below remain untested.

Research link: [Sjamaar and Lerman (1991), abstract](https://annals.math.princeton.edu/1991/134-2/p05), use the Poisson algebra of Arms, Cushman and Gotay (1991) in stratified Hamiltonian dynamics. [Arms, Cushman and Gotay, §4](https://www.pims.math.ca/~gotay/ACG.pdf), use compact invariant theory to describe smooth orbit functions.

Scope: mainstream mathematics — symplectic geometry. Publisher records for [Śniatycki](https://www.cambridge.org/core/books/differential-geometry-of-singular-spaces-and-reduction-of-symmetry/7D73498C35A5975594605428DA8F9267) (Cambridge 2013), [Pflaum](https://link.springer.com/book/10.1007/3-540-45436-5) (Springer 2001), [Schwarz](https://www.sciencedirect.com/author/7201633538/gerald-w-schwarz) (Topology 14, 1975), [Sjamaar–Lerman](https://annals.math.princeton.edu/1991/134-2/p05) (Annals 134, 1991) and the [ACG title page](https://www.pims.math.ca/~gotay/ACG.pdf) (Springer MSRI 22, 1991). No author or repository owner matches tobiasdiez. §1.1 starts with Mathlib topology and calculus.


## Not verifiable

- Śniatycki, Chapters 2–4 and 6. Cambridge supplied chapter metadata only. The numbered results for §§1.1–1.5, 3.5–3.6, 4.2 and 4.4, including the p. 24 attribution, remain unchecked against the book.
- Sjamaar–Lerman, §§1–6. The Annals abstract and JSTOR DOI did not give the full statements for §§3.2, 3.6 and 4.1–4.5, particularly the properness and connectedness hypotheses.
- Pflaum, Theorems 4.4.2–4.4.3, and Poénaru, LNM 510. No readable text from Springer for §§3.1–3.4.
- Field, Theorem 6.6.1 and Remark 6.6.3. World Scientific returned HTTP 403 for §§3.3–3.4.
- Trèves, Proposition 43.9 and Theorem 51.6. The lookup for §3.4 returned a book review, with no access to the book.
- Schwarz and Mather. Journal DOI records gave no accessible articles for §3.4 or the splitting excluded from scope. Michor gives the global proof.
- Sikorski. No readable 1972 edition was returned by the title lookup.
- ACG. The author copy uses separate page numbers. The proceedings pagination could not be cross-checked.
- §§2.3–2.5 and 4.6 give deductions from earlier sections and supplier results. No separate printed locators were given for the flow argument, maximality, smooth comparison or smooth-point criterion.

Automatic checks set aside as false positives: The three local action bindings at `Suggested.lean` lines 146, 163 and 186 install the named `linearAction ρ` from line 139. An independent instance argument would allow the orbit relation to come from a different action.

## Source issues

- **Misprint** in ACG at Theorem 1 after (3), author-copy p. 4: the source says the second extension lifts gμ; it should be the lift of hμ, the second argument of (3); affects nothing.
- **Error** in ACG at §5, (10)–(11), author-copy p. 14: the source says the equation and nonnegativity of σ₃ and σ₅ suffice; it should be σ₃ ≥ σ₂² and σ₅ ≥ 0, since (0,1,0,0,0,0) otherwise passes without a preimage; affects nothing.
- **Error** in Michor at Remark 3.3(2), p. 13: the source says complex polynomial images are algebraic sets; it should be constructible sets, since (x,y) ↦ (x,xy) misses the punctured vertical axis; affects nothing.
- **Misprint** in Michor at Remark 3.5, p. 14: the source says the two jet norms coincide on 1-regular compact sets; it should be equivalence of norms, since one adds a remainder seminorm; affects nothing.
- **Misprint** in Michor at the notation preceding 3.17, p. 26: the source says the homogeneous expansions start at degree one and the augmentation ideal above degree one; it should be degree zero for expansions and positive degree for the ideal; affects nothing.
- **Gap** in Michor at the proof of 3.15, p. 27: the source says a smooth invariant on the open slice extends to the full representation; it should be an extension after shrinking the slice and using an invariant cutoff; affects the proof.
- **Gap** in Michor at the proof of 3.15, pp. 27–28: the source says the slice images are open and glues there to obtain a function on the punctured ambient space; it should be relative openness followed by ambient neighbourhoods and a partition including the complement of the closed image; affects the proof.
- **Misprint** in Michor at Lemma 3.20, p. 30: the source says the generators are for the polynomial ring on ℝᵏ and the outer germs are at zero; it should be the slice invariants on ℝᑫ and outer germs at μ(0), or centered arguments; affects the proof.
- **Misprint** in Michor at the proof of Lemma 3.20, p. 31: the source says the derivative composite is the identity on ℝᵏ and A has a local inverse; it should be the identity on ℝˢ and a local left inverse; affects the proof.

## For the human reviewers

- Can the wording and detailed arrangement be checked against Śniatycki, Chapters 2–4 and 6? Cambridge exposed only the chapter list for the source with the largest share of citations.
- Can the primary locators for stratification and reduction in Sjamaar–Lerman and the invariant-theory references listed above be checked in accessible editions?
- README lines 1075–1077 cite Michor's author-hosted lecture notes, marked as a draft. The proof at §3.4 uses Chapter 3. I found no copied passage or explicit reuse licence.
