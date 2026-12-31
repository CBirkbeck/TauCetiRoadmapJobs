# Review of SingularPoissonGeometry (pull request #10052 at 885e64a)
**Verdict:** needs changes

**Summary.** Changes are needed: arbitrary leaves need their intrinsic topology, the global reduction statement lacks connectedness and nonemptiness hypotheses, and the Poisson algebra does not recover the grouping of strata into orbit-type pieces. Five further findings concern an invalid dimension reduction, constant Hilbert generators, a false rotation example, ownership of singular reduction, and a missing headline signature. There are three small corrections and no format notes. Several source texts remain unavailable, including Śniatycki's monograph; their verification needs human follow-up.

## R01 (P1) — General orbits and symplectic leaves do not carry the induced differential structure.

This makes the orbit theorem and the first headline false even on compact manifolds. In `TauCetiRoadmap/SingularPoissonGeometry/README.md`, lines 245–246 and 352–353 require the manifold structure to be “the one induced from S”; the Summary repeats this at line 18. On the torus `S = ℝ²/ℤ²`, the complete field `X = ∂₁ + √2∂₂` has an injectively immersed, dense orbit parametrized by `ℝ`. For the induced differential structure, every locally ambient smooth function vanishing on the orbit vanishes on an ambient neighbourhood. Its Zariski tangent dimension is therefore 2, whereas the orbit's intrinsic tangent dimension is 1.

The same defect reaches the Poisson headline: on `ℝ³/ℤ³`, take `π = (∂₁ + √2∂₂) ∧ ∂₃`. This is a smooth constant Poisson tensor of rank 2; all Hamiltonian derivations are vector fields. Its leaves are dense immersed cylinders, with intrinsic tangent dimension 2 but induced Zariski tangent dimension 3. Use the intrinsic orbit/leaf manifold structure in §§1.5 and 2.4 and the Summary. Retain agreement with the induced structure where it is actually proved for orbit-type strata in Layer 4. This also makes §2.5 agree with `TauCetiRoadmap/LieGroupoidsPoisson/README.md`, §G4.5, lines 1170–1171, which specifies immersed leaves.

## R02 (P1) — Properness of the momentum map does not make a disconnected reduced space connected.

The first global open-piece assertion in §4.5 cannot hold under the stated conventions. The sentence at `TauCetiRoadmap/SingularPoissonGeometry/README.md`, lines 641–642, requires a connected, dense open piece for compact `G` and proper `μ`. Take the trivial group acting on a two-point, zero-dimensional symplectic manifold, with its unique momentum map. The map is proper and the reduced space has two points. Its only orbit-type piece is the entire disconnected space; neither connected stratum is dense.

Nonemptiness is also missing: let `S¹` act trivially on a point and take the constant momentum map `μ = 1`. This is equivariant and proper, but `M₀` is empty and has no open piece. State the global conclusion with the required connectedness and nonempty-level hypotheses, or retain the componentwise formulation for each nonempty connected component. These counterexamples use the README's hypotheses directly; the inaccessible Sjamaar–Lerman text is not evidence for a locator finding.

## R03 (P1) — The reduced Poisson algebra determines connected strata, not their grouping by stabilizer type.

The last conclusion of §4.4(3), `TauCetiRoadmap/SingularPoissonGeometry/README.md`, lines 625–627, claims more than the leaf theorem supplies. Let `G = ℤ₂` act on three points, fixing one and interchanging the other two; use zero-dimensional symplectic forms and the zero momentum map. The reduced space has two points, with different stabilizer types, hence two pieces. Compare the trivial `ℤ₂` action on two points: its reduced space again has algebra `ℝ × ℝ` with zero bracket, but has one orbit-type piece containing both points. The reduced Poisson algebras are identical and the piece partitions differ.

Replace “decomposition into pieces” by “decomposition into strata”, as defined in Conventions 6. The claim that each piece has its induced manifold structure can remain.

## R04 (P2) — The normal slice away from the origin need not have smaller dimension.

The proposed induction for Schwarz's theorem does not decrease its stated induction parameter. In §3.4, `TauCetiRoadmap/SingularPoissonGeometry/README.md`, lines 473–475, the normal space at a nonzero vector is asserted to have smaller dimension than `V`. For `K = ℤ₂` acting by `−1` on `V = ℝ²` and `v = (1,0)`, the orbit is zero-dimensional and its normal space has dimension 2, exactly `dim V`. The same obstruction occurs for fixed vectors of positive-dimensional groups.

Replace this sentence with a valid inductive reduction, specifying the quantity that decreases and how fixed directions and zero-dimensional orbits are handled. The general Schwarz statement should retain its existing scope; this finding concerns the false step in its route, not the unread source's proof.

## R05 (P2) — A Hilbert basis as defined here can contain degree-zero generators.

The formal-substitution argument silently assumes a condition absent from Conventions 7. Section 3.3(2), `TauCetiRoadmap/SingularPoissonGeometry/README.md`, lines 452–454, says that each `σᵢ` has positive degree. For the sign action on `ℝ`, `(1, x²)` is a homogeneous generating family permitted by Conventions 7, but its first degree is 0 and `σ(0) = (1,0)`. Substitution of arbitrary formal series at zero into this tuple is not defined: `Σ t₁ⁿ` would require summing infinitely many constant terms.

For the formal argument, explicitly discard degree-zero generators and choose the resulting formal lift independently of their coordinates, or formulate Taylor substitution at `σ(0)`. This preserves Schwarz's theorem for nonminimal Hilbert bases and the Lean statement's generality.

## R06 (P2) — The rotation-invariant Check is false for `SO(1)`.

In the Check of §3.4, `TauCetiRoadmap/SingularPoissonGeometry/README.md`, line 482, no lower bound on `n` accompanies the claim that every `SO(n)`-invariant smooth function is `F(‖x‖²)`. The group `SO(1)` is trivial, so `f(x) = x` is invariant. Yet `f(1) = 1` and `f(−1) = −1`, while both proposed arguments of `F` equal 1. Require `n ≥ 2`, or use `O(n)`, consistently with the explicit `O(1)` exception in §3.5.

## R07 (P2) — The ownership paragraph makes an earlier supplier depend on this roadmap's singular Poisson algebra.

The proposed supply direction is inconsistent with the existing owner. In `TauCetiRoadmap/SingularPoissonGeometry/README.md`, lines 726–728, the text acknowledges that HamiltonianReduction §R3.2 owns Poisson compatibility, but says “the Poisson algebra in which that statement is made is §§4.1–4.2 here” and assigns its proof again to §4.3(2). On main, `TauCetiRoadmap/SymplecticGeometry/HamiltonianReduction/README.md`, §R3.2, lines 1633–1640, already asks for the singular strata, descended forms and Poisson compatibility for proper actions and locally closed coadjoint orbits. That earlier roadmap cannot require this later roadmap to make its own statement meaningful.

Keep HamiltonianReduction's singular reduction and compatibility as the earlier-owned result. Make §4.3 explicitly the comparison of that result with the Sikorski function algebra constructed here, and cite its compatibility instead of assigning the earlier result a new supplier. Preserve the distinct subcartesian and invariant-theoretic work of this roadmap.

## R08 (P2) — The Hilbert-map embedding headline is statable at the pins but absent from `Suggested.lean`.

The acceptance test omits part of the invariant-theory headline in the Summary, `TauCetiRoadmap/SingularPoissonGeometry/README.md`, lines 22–26, and §3.2. `TauCetiRoadmap/SingularPoissonGeometry/Suggested.lean`, lines 98–123, states finite generation and smooth factorization, but neither properness nor the induced orbit-space embedding. Polynomial evaluation, the action matrices, finite tuples, proper maps and orbit quotients already have native carriers. No subcartesian carrier is needed for these claims.

The orbit-separation clause elaborates with the file's existing definitions and hypotheses:

```lean
theorem probe_separation {K : Type*} [Group K] [TopologicalSpace K]
    [IsTopologicalGroup K] [CompactSpace K] {n k : ℕ}
    (ρ : K →* GL (Fin n) ℝ)
    (hρ : Continuous fun g ↦ (ρ g : Matrix (Fin n) (Fin n) ℝ))
    (σ : Fin k → MvPolynomial (Fin n) ℝ) (hσ : ∀ i, IsInvariantPoly ρ (σ i))
    (hgen : ∀ q, IsInvariantPoly ρ q → q ∈ Algebra.adjoin ℝ (Set.range σ))
    (x y : Fin n → ℝ) :
    (∀ i, MvPolynomial.eval x (σ i) = MvPolynomial.eval y (σ i)) ↔
      ∃ g, (ρ g : Matrix (Fin n) (Fin n) ℝ) *ᵥ x = y := by
  sorry
```

State the Hilbert-map properness and orbit-space embedding headline using these carriers. Its semialgebraic-image clause can cite `TauCeti.IsSemialgebraic.image_eval` and the real projection instance already named by §3.2.

## C01 — The acceptance file includes an API result and a worked-example calculation as targets.

`Smooth.continuous` at `TauCetiRoadmap/SingularPoissonGeometry/Suggested.lean`, line 64, is the elementary continuity API of §1.1; `finrank_cotangent_evenSmooth_vertex`, line 87, is the cone Check and worked example. Neither is one of the README's headline theorems. The cone calculation is nontrivial, but being nontrivial does not turn a worked example into a headline. Keep these statements in the README as a target and a Check, respectively; if retained as sanity checks, identify that role explicitly. Do not require their proofs merely to repair the acceptance file. The one-tactic probes did not close either statement.

## C02 — The coadjoint-leaf citation points to the construction rather than the orbit theorem.

The Check in §2.5, `TauCetiRoadmap/SingularPoissonGeometry/README.md`, lines 383–384, cites LieGroupoidsPoisson §G4.6A for the leaves. In `TauCetiRoadmap/LieGroupoidsPoisson/README.md`, lines 1191–1205, §G4.6A constructs the linear bracket; the leaf identification is §G4.6B, lines 1218–1225. Cite §G4.6B there and in the supplier entry, and say that the leaves are the orbits of the connected integrating group, or of `G⁰` for an arbitrary integrating group.

## C03 — The Jacobi theorem's cited namespace is incomplete.

The citations in `TauCetiRoadmap/SingularPoissonGeometry/README.md`, lines 299 and 763, name `TauCeti.SmoothTwoForm.poissonBracket_jacobi`. At the pin, `TauCeti/Geometry/Symplectic/Hamiltonian/Bracket.lean` opens `namespace IsNondegenerate` at line 338 and declares the theorem at line 371. Use `TauCeti.SmoothTwoForm.IsNondegenerate.poissonBracket_jacobi`; its nondegeneracy and closedness hypotheses cover the use here.

## Verified sound

The following table records computations, not a claim that the unavailable source texts were certified. Rows marked with a finding identify failed tests. Standing conventions are included in the tests of the objects they define.

| Statement | Instances tried | Computed left side | Computed right side | Result / change |
|---|---|---|---|---|
| §1.1 generated structure | Generator `x³` on ℝ | `G(x³)` has derivative 0 at 0 | Identity has derivative 1 | Smooth inverse fails as required |
| §1.1 topology and continuity | Discrete two-point space; constants-only structure | All functions give discrete topology | Constants give indiscrete topology | Initial-topology law distinguishes them |
| §1.1 subspace construction | `[0,∞) ⊂ ℝ` | Restrictions include `x`, exclude `√x` | Derivative of `√x` diverges at 0 | Agrees |
| §1.1 products | Two copies of ℝ | Coordinate generators `(x,y)` | Smooth local functions on ℝ² | Agrees |
| §1.1 quotient construction | Irrational translation action on T² | Invariant smooth functions are constants | Initial and orbit-quotient topologies are indiscrete | Agrees |
| §1.1 manifold comparison | ℝ with its usual charts | Smooth pullbacks include pullback of identity | Pullback is the map itself | Both implications agree |
| §1.1 algebra and composition | Constants; `f=x`, `g=x²` | `g∘f=x²`, `f+g=x+x²`, `fg=x³` | All are smooth | Agrees |
| §1.2 subcartesian/local closure | ℚ and `[0,∞)` in ℝ | ℚ has no compact neighbourhood; half-line does | Locally closed: false / true | Agrees |
| §1.2 products/open restrictions | `[0,∞) × ℝ`; `(0,∞)` | Closed half-plane; open half-line | Locally compact subcartesian models | Agrees |
| §1.2 bump functions | `0 ∈ (−1,1)` | `χ(x)=s(¾−\|x\|)/(s(¾−\|x\|)+s(\|x\|−¼))` | 1 for `\|x\|≤¼`, 0 for `\|x\|≥¾` | `s(t)=exp(−1/t)` for `t>0`, otherwise 0 |
| §1.2 partitions | Cover of two discrete points by singletons | Functions `(1,0)` and `(0,1)` | Sum `(1,1)`, subordinate supports | Agrees |
| §1.2 closed-set extension | `{0,1} ⊂ ℝ`, values `(a,b)` | `a+(b−a)x` restricts to `(a,b)` | Prescribed pair | Agrees |
| §1.3 derivation/cotangent duality | `C∞(ℝ)`, point 0 | `D(f)=c f′(0)` kills constants and `𝔪²` | Dual of `𝔪/𝔪²=ℝ·[x]` | Dimension 1 on both sides |
| §1.3 chain rule | `D=d/dx`, `F(t)=t²`, `f=x³` | `D(x⁶)=6x⁵` | `2x³·3x²=6x⁵` | Agrees |
| §1.3 restriction/local extension | Cross, `D=x∂x` | `D(xy)=xy` restricts to 0 | Ideal preservation | Agrees |
| §1.3 ambient tangent criterion | Cross and cusp at 0 | Vanishing functions have zero linear part | Tangent spaces ℝ² | Agrees |
| §1.3 structural dimension | Cross: vertex / nonvertex | Tangent dimensions 2 / 1 | Minimum local ambient dimensions 2 / 1 | Agrees |
| §1.3 cone tangent | Rays `(1,0,0),(0,0,1),(1,1,1)` | Their span has dimension 3 | Every vanishing function annihilates all three | Cotangent dimension 3 |
| §1.4 integral curve | `∂x` on `[0,∞)`, initial 0 | `c(t)=t`, domain `[0,∞)` | Domain not open | Derivation, not vector field |
| §1.4 flow criterion | `x∂x` on `[0,∞)` | `c(t)=eᵗx`, domain ℝ | Time maps invert via `e⁻ᵗ` | Agrees |
| §1.4 cross fields | `x∂x`, `y∂y`, `∂x` | First two preserve `xy=0`; `∂x(xy)=y` | At `(0,1)`, last value 1 | Last is not a derivation on cross |
| §1.5 orbit partition | All fields on half-line and cross | 2 orbits / 5 orbits | Endpoint+interior / vertex+four half-axes | Agrees |
| §1.5 completion/integrality | Singleton irrational constant field on T² | Flow pushforward fixes field; span dimension 1 | Intrinsic orbit dimension 1 | Local completeness holds |
| §1.5 induced structure | Same dense torus orbit | Induced Zariski dimension 2 | Intrinsic dimension 1 | Fails: R01 |
| §1.5 maximality | `∂x` on ℝ, connected open interval | Orbit ℝ; interval open in ℝ | Tangent span ℝ at each point | Agrees in intrinsic structure |
| §1.5 regular locus | Cross | Tangent dimension jumps only at 0 | Complement of 0 open dense | Agrees |
| §2.1 Hamiltonian signs | `{x,y}=1` | `X_y=∂x`, `X_x=−∂y` | `ι_X(dx∧dy)=dy, dx` respectively | Agrees |
| §2.1 antihomomorphism | `f=x²/2`, `g=y²/2` | `X_{xy}=x∂x−y∂y` | `−[−x∂y,y∂x]=x∂x−y∂y` | Agrees |
| §2.1 cotangent bivector | Standard symplectic plane | `{x²,y}(0)=0` | `[x²]=0` in `𝔪/𝔪²` | Well-definedness agrees |
| §2.1 Casimir and rank | so(3)*, origin / `(0,0,r)` | `{‖x‖²,xᵢ}=0`; ranks 0 / 2 | Casimir condition; dimensions 0 / 2 | Agrees |
| §2.1 locality | Functions agreeing near a point in ℝ² | Their derivatives agree at that point | Coordinate bracket values agree | Agrees |
| §2.2 closed Poisson subspace | `{x=0}` in symplectic plane | `{x,y}=1` on subspace | Ideal condition requires 0 | Correct negative control |
| §2.2 positive example | `{u=0}`, bracket `{v,u}=u` | All restricted brackets vanish | Zero Poisson bracket | Agrees |
| §2.2 quotient | Sign action on symplectic plane | `{x²,xy}=2x²` invariant | Descended `{u,v}=2u` | Agrees |
| §2.3 flow preserves bracket | `X_y=∂x`, `φ_t(x,y)=(x+t,y)` | `{x+t,y}=1` | `{x,y}∘φ_t=1` | Agrees |
| §2.3 pushforward | `g=xy`, same translation | Pushforward `X_g=(x−t)∂x−y∂y` | `X_{g∘φ_−t}` has same expression | Agrees |
| §2.3 local completeness | Same field near a compact chart | Cutoff Hamiltonian equals translated Hamiltonian locally | Local fields agree | Agrees |
| §2.4 partition/rank headline | Constant rank-two tensor on T³ | Dense cylinders, intrinsic dimension 2 | Rank 2; induced dimension 3 | Induced claim fails: R01 |
| §2.4 leaf form | so(3)* at `(0,0,r)`, `r>0` | Area on `−r∂₂,r∂₁` equals `r²` | `(1/r)·r²=r={x₁,x₂}` | Sign and factor agree |
| §2.4 maximality/invariance | Half-plane `{u≥0}`, `{v,u}=u` | One interior leaf; boundary point leaves | Rank 2 inside, 0 on boundary | Agrees |
| §2.4 Casimirs | Same half-plane | Interior constant; continuity fixes boundary values | Constants on all leaves | Agrees |
| §2.5 manifold comparison | Symplectic plane; zero bracket on ℝ | Whole plane / point leaves | Ordinary symplectic foliation | Agrees subject to R01 |
| §2.5 coadjoint Check | `G=O(2)`, `𝔤*=ℝ`, nonzero `a` | Lie–Poisson leaves `{a}` and `{−a}` | Full-group orbit `{a,−a}` | Use supplier's `G⁰`: C02 |
| §3.1 Hilbert finiteness | Trivial group, dimension 0 / 1 | Invariant algebras ℝ / ℝ[x] | Generators empty / `{x}` | Agrees |
| §3.1 nonabelian action | S₃ permuting ℝ³ coordinates | Elementary symmetric generators of degrees 1,2,3 | Symmetric-polynomial algebra | Agrees |
| §3.1 Reynolds route | Sign action, polynomial `x+x²` | Average `x²` | Projection fixes invariant `x²` | Agrees |
| §3.1 sign invariants | `−1` on ℝ² | Generators `x²,xy,y²`; `x²y²−(xy)²=0` | One quadratic relation | Agrees |
| §3.1 weighted circle | Weights `(1,−1)` | `X²+Y²=\|z₁\|²\|z₂\|²` | `ab` | Agrees |
| §3.2 separation | Sign action on ℝ, `x=1,y=−1` | Squared values both 1 | Same orbit | Agrees |
| §3.2 properness/closed image | Same action | Preimage of `[0,R]` is `[−√R,√R]` | Compact; image `[0,∞)` closed | Agrees; signature missing R08 |
| §3.2 cone image | `(u,v,w)=(0,0,1)` | Lift `(x,y)=(0,1)` | `(x²,xy,y²)=(0,0,1)` | Agrees, including `u=0` |
| §3.2 semialgebraic image | Weights `(1,−1)`, `(z₁,z₂)=(1,i)` | `(a,b,X,Y)=(1,1,0,1)` | `X²+Y²=ab=1` | Agrees |
| §3.3 Borel realization | Formal jet `1+3t+2t²` | Polynomial's Taylor coefficients `(1,3,2,0,…)` | Prescribed coefficients | Agrees for test jet |
| §3.3 formal invariant lift | `σ=x²`, `f=e^(x²)` | Taylor series `Σ x^(2j)/j!` | `Φ(σ)` for `Φ=Σ tʲ/j!` | Agrees |
| §3.3 constant generator | `σ=(1,x²)` | First generator degree 0 | Claimed positive degree | Fails: R05 |
| §3.3 density | Taylor truncations of `e^(x²)` | All fixed derivative orders converge on compact intervals | Smooth invariant limit `e^(x²)` | Agrees |
| §3.4 Schwarz headline | Sign action, `f=e^(x²)` | `F(t)=eᵗ` gives `F(x²)=f(x)` | Smooth factorization | Agrees |
| §3.4 open-set variant | Sign action, `U=ℝ∖{0}`, `f=1/x²` | `F(t)=1/t` on `(0,∞)` | `F(σ(x))=1/x²` | Neighbourhood version needed |
| §3.4 induction | Sign action on ℝ² at `(1,0)` | Orbit tangent dimension 0; normal dimension 2 | `dim V=2` | No decrease: R04 |
| §3.4 rotation Check | `SO(1)`, `f(x)=x` | Values at ±1: 1,−1 | Both squared norms equal 1 | Fails: R06 |
| §3.4 insufficient generator | `(1,0)` and `(1/√2,1/√2)` | Equal squared norms 1 | Products `xy=0` and `1/2` | Correct negative control |
| §3.5 quotient topology/charts | `O(1)` on ℝ | Hilbert chart `[0,r²)` | Relative open subset of `[0,∞)` | Agrees |
| §3.5 functions/partitions | Height quotient `S²/SO(2)` | Height image `[−1,1]` | Closed differential interval | Agrees |
| §3.5 finite quotient singularity | Sign on ℝ²; reflection on ℝ | Vertex dimension 3 / boundary point dimension 1 | Cone singularity / half-line boundary | Neither is a manifold near vertex |
| §3.6 orbit-type pieces | Circle on S² | Two fixed points and free locus | Quotient endpoints and open interval | Three strata |
| §3.6 minimality/vector fields | Same interval | Every vector field vanishes at endpoints | Orbits are endpoints and interior | Agrees |
| §3.7 diffeology comparison | Sign action on ℝ | `x²` pulls back smoothly; `\|x\|` does not | Same smooth real functions in both quotients | Agrees |
| §4.1 reduced algebra | Positive circle weight on ℂ, zero level | `Z={0}`, invariant functions modulo vanishing ideal = ℝ | Functions on point | Agrees |
| §4.1 closedness | Same action | `ρ(Z)={0} ⊂ [0,∞)` | Closed subset and point quotient | Agrees |
| §4.2 Poisson ideal | Weights `(1,−1)` | `{μ,X}={μ,Y}=0` | Zero on zero level | Agrees |
| §4.3 restriction/related fields | Cone away from vertex | Rank 2; restricted bracket nondegenerate | Descended stratum form | Comparison needed: R07 |
| §4.3 local extension | Smooth cone point off vertex | Embedded local chart functions extend locally | Tangent span dimension 2 | Agrees |
| §4.4 vector fields | Sign action on symplectic plane | Invariant lift flows fix origin and descend | Open time domains downstairs | Agrees |
| §4.4 leaf-stratum headline | Weights `(1,−1)` | Leaf dimensions 0 and 2 | Vertex and punctured cone strata | Agrees |
| §4.4 recovery of pieces | Three-point and two-point ℤ₂ actions | Same reduced algebra ℝ×ℝ, bracket 0 | Two pieces versus one piece | Fails: R03 |
| §4.5 Casimirs | Cone | Constant on connected punctured cone; continuity fixes vertex | Locally constant everywhere | Agrees |
| §4.5 global connected piece | Trivial action on two points | Reduced space has two components | Claimed connected open piece | Fails: R02 |
| §4.5 empty reduction | Circle on point, `μ=1` | Zero level empty | Claimed unique open piece | Fails: R02 |
| §4.5 componentwise density | Disjoint union of two cones | One punctured-cone stratum per component | Closure is that component | Agrees |
| §4.6 smooth-point criterion | Cone vertex / nonvertex | Stratum not a neighbourhood / is a neighbourhood | Singular / symplectic neighbourhood | Agrees |
| Worked cone brackets | `u=x²,v=xp,w=p²` | Brackets `2x²,4xp,2p²` | `2u,4v,2w` | Agrees |
| Worked radial reduction | `e=\|q\|²/2,f=\|p\|²/2,h=q·p` | Brackets `h,−2e,2f` | Stated brackets | Agrees |
| Worked weighted-circle brackets | `s,X,Y` | `{X,Y}=2s`, `{s,X}=−2Y`, `{s,Y}=2X` | Stated brackets | Agrees |
| Worked spherical pendulum | `a=σ₁,b=σ₂,c=σ₃` | Brackets `1−a²,2b,−2ac` | Stated brackets | Agrees with ACG Table 2 |
| Worked pendulum Casimir | `C=(1−a²)c−b²` | `{C,a}={C,b}={C,c}=0` | Casimir condition | Agrees |
| Worked pendulum canonical chart | `p=b/(1−a²)`, `\|a\|<1` | `{a,p}=1` | Canonical cotangent bracket | Denominator positive |
| Lean `evenSmooth` / evaluation | `x²`, `x`, constants | `x²` invariant, `x` not; evaluation of constant `c` is `c` | Defining predicate and algebra map | Agrees |
| Lean cotangent theorem | Even quadratic jets | Independent classes `x²,xy,y²`; `𝔪²` has no quadratic terms | Dimension 3 | Correct worked example; C01 |
| Lean finite generation | `n=0`; trivial action `n=1` | Empty generators / coordinate generator | All invariant polynomials generated | No vacuous compactness loss |
| Lean Schwarz | `n=k=0`; redundant tuple `(1,x²)` | Constant factorization / `F(a,b)=eᵇ` | Required equality holds | Homogeneity unnecessary in signature |

- Source verification: 15 seeded sections examined; full text available for ACG portions of §§2.2, 4.1 and 4.2; eight ACG locator groups read, with published pagination unverified against the author's differently paginated copy.
- Pinned declarations opened: 20 relevant declarations and instances, including Mathlib `Ideal.Cotangent` (`Mathlib/RingTheory/Ideal/Cotangent.lean:45`), `ContMDiff.continuous` (`Mathlib/Geometry/Manifold/ContMDiff/Defs.lean:631`), and `Algebra.IsInvariant` (`Mathlib/RingTheory/Invariant/Defs.lean:34`).
- Tau Ceti inputs opened include `haarAverageMap`/`isProj_haarAverageMap` (`TauCeti/RepresentationTheory/Compact/Invariants.lean:123`), Hadamard factorization (`TauCeti/Analysis/Calculus/Hadamard/Basic.lean:176`), bracket/Jacobi, semialgebraic image/projection, and both diffeology comparisons.
- Ownership: four direct suppliers resolved on main; five closest open/main roadmap scopes compared; additional algebraic Poisson and Borel-jet owners inspected; no second copy or outside-folder change found; `core = true` is appropriate.
- Automatic checks: all reported passing; independent dependency and section checks also passed; no failed check was set aside.
- Lean: direct elaboration succeeded with four `sorry` warnings; all nine declarations inspected with `#check @name`, with no missing hypotheses; four `rfl`/`simp`/`infer_instance` probes closed none; the Hilbert-separation signature elaborated.
- History and description: this is a new folder, with no base-layer deletion or fingerprint classification to audit; the description matches the base-to-head scope; the earlier review made no full mathematical review.
- Filed text: none found.

The pinned native `Ideal.Cotangent` is the quotient `I ⧸ (I • ⊤)` and assumes neither locality nor Noetherianity in its definition. `IsManifold` supplies compatibility of charts, not Hausdorffness, connectedness or nonemptiness. The README separately supplies Hausdorffness and second countability, but not the hypotheses missing in R02. Mathlib's `ContMDiff.continuous` is a manifold theorem, not a duplicate of the new Sikorski statement. Tau Ceti's finite-group invariant theorem requires `[Finite G]`; its abstract graded finiteness theorem requires homogeneous-component closure and ideal contraction. Neither already states the compact-group headline.

Dependency-check output:

```text
depcheck: 165 roadmaps, 1143 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Supplier citations, including each external citation on a changed section's Needs line:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | LieGroupoidsPoisson §G4.1 | main | yes | Smooth-manifold Lie/derivation pattern; singular carrier is new |
| 2.5 | LieGroupoidsPoisson §G4.1 | main | yes | Bivector bracket and conventions |
| 2.5 | LieGroupoidsPoisson §G4.5 | main | yes | Intrinsic immersed leaves; R01 concerns this roadmap's stronger claim |
| 2.5 Check | LieGroupoidsPoisson §G4.6A | main | no | Orbit theorem is §G4.6B; C02 |
| 3.4 | SmoothBundlesConnections §B1.4 | main | yes | Compact stabilizer and normal slice; no assertion that its dimension decreases |
| 3.5 | SmoothBundlesConnections §B1.4 | main | yes | Proper-action tubes `G×_H B` |
| 3.6 | SmoothBundlesConnections §B1.4 | main | yes | Slices and homogeneous-space quotient infrastructure |
| 3.7 | Orbifolds §1.4 | main | yes | Proper locally free action presentation |
| 3.7 | Orbifolds §2.6 | main | yes | Coarse diffeology and quotient smoothness |
| 4.3 | HamiltonianReduction §R3.2 | main | yes | Pieces and descended forms; ownership conflict R07 |
| 4.3 | SmoothBundlesConnections §B1.4 | main | yes | Tubes and compact-stabilizer averaging |
| 4.5 | HamiltonianReduction §R3.1 | main | yes | Proper Hamiltonian slice normal form |
| 4.5 | HamiltonianReduction §R3.2 | main | yes | Singular pieces and local charts |
| Ownership | HamiltonianReduction §R3.0b | main | regular case | Shifting formula there; singular application is explicitly in §R3.2 |
| Ownership | FormalConnectionsOpers §7.1 | main | yes | Algebraic brackets and cotangent Lie–Rinehart algebroids; not a supplier here |

Downstream use: symplectic-leaf theorem, 5 clauses: locally closed subcartesian carrier → §§1.1–1.2; Hamiltonian fields → §§1.4, 2.1, 2.3; orbit manifold → §1.5 with R01; symplectic form and tangent image → §2.4; maximality → §§1.5, 2.4. Its absent general carriers are also absent from the pinned libraries and the supplier's acceptance file; the module docstring correctly defers this headline.

Downstream use: compact invariant theory and orbit-space charts, 5 clauses: invariant polynomials and finite generation → §3.1 and its Lean theorem; proper orbit-separating Hilbert map → §3.2, with R08 in Lean; smooth factorization → §3.4 and its Lean theorem; semialgebraic image → `TauCeti.IsSemialgebraic.image_eval`; proper-action chart → SmoothBundlesConnections §B1.4 and §3.5.

Downstream use: singular reduction as Poisson reduction, 6 clauses: proper Hamiltonian action → Conventions 6 and pinned momentum maps; reduced function algebra → §4.1; descended bracket → §4.2; pieces/forms → HamiltonianReduction §R3.2, with R07; leaves equal connected strata → §§4.3–4.4; locally constant Casimirs → §4.5. The stronger grouping claim fails by R03. General reduced-space and leaf carriers are not yet available for a native Lean headline.

Overlap check: read Orbifolds (main and #6810), HamiltonianSystems (#480), GeometricQuantization (main and #6810), LieGroupoidsPoisson (main and #6810), SymplecticGeometry (main and #2696), and HamiltonianReduction (main); orbifold presentations/coarse diffeology belong to Orbifolds, smooth Poisson leaves to LieGroupoidsPoisson, Hamiltonian manifold operations to the pinned Tau Ceti library, and singular pieces/forms/compatibility to HamiltonianReduction (R07). GeometricQuantization's quantization targets are outside this roadmap. FormalConnectionsOpers §7.1 owns algebraic cotangent algebroids, not the Sikorski tangent construction. Searches of open roadmaps and board packages found no other owner of Sikorski spaces or compact-group Schwarz factorization; the Borel hypersurface-jet targets in CompressibleEulerEquationsPartII and LinearHyperbolicCauchyProblems have different parameterized statements.

Source independence: 8 passages compared with 1 full source (ACG), including the quotient definition, reduction route, invariant generators, Casimirs and worked example; no copied prose established. Śniatycki has the largest share: 39 of 66 explicitly named locator groups before References, counting repetitions. The publisher's chapter contents are available: Layer 1 combines Chapters 2–3, Layer 2 separates Poisson geometry, Layer 3 combines invariant theory with Chapter 4 material, and Layer 4 uses Chapter 6; this is not a one-to-one chapter plan. The dependencies §§1.3→1.4→1.5→2.4 and §§3.2→3.4→3.5→4.1 explain the ordering. Detailed wording and subsection-level arrangement against Śniatycki remain unverified. [Publisher's contents](https://www.cambridge.org/core/books/differential-geometry-of-singular-spaces-and-reduction-of-symmetry/7D73498C35A5975594605428DA8F9267).

Research link: singular symplectic reduction is the research theorem of Sjamaar–Lerman (1991); its abstract explicitly connects their stratified Hamiltonian dynamics to Arms–Cushman–Gotay's Poisson reduction. The roadmap supplies this differential-space interpretation and its invariant theory. [Annals abstract](https://annals.math.princeton.edu/1991/134-2/p05).

Scope: mainstream mathematics — differential/symplectic geometry: Śniatycki (Cambridge, 2013), Pflaum (Springer LNM 1768, 2001), Schwarz (Topology 14, 1975), Arms–Cushman–Gotay (Springer MSRI 22, 1991), Sjamaar–Lerman (Annals 134, 1991); venues verified through publisher catalogues, Schwarz's bibliography and ACG's title page.

Scope evidence: the headline objects are mathematical differential spaces, invariant algebras and symplectic quotients. None of the cited authors is Tobias Diez, and no contributor-owned manuscript or formalization is cited. The lowest layer is defined directly on Mathlib topology and smooth calculus, with Tau Ceti's Hadamard and Hamiltonian infrastructure supplying inputs. The maintainer's instruction to perform the full review is respected. Venue evidence: [Śniatycki](https://www.cambridge.org/core/books/differential-geometry-of-singular-spaces-and-reduction-of-symmetry/7D73498C35A5975594605428DA8F9267), [Pflaum](https://link.springer.com/book/10.1007/3-540-45436-5), [Schwarz's bibliography](https://people.brandeis.edu/~schwarz/pub.html), [ACG author copy](https://www.pims.math.ca/~gotay/ACG.pdf), and [Sjamaar–Lerman](https://annals.math.princeton.edu/1991/134-2/p05). Field's secondary statement is bibliographically identified as Imperial College Press, 2007, through [the book catalogue](https://books.google.com/books?id=V69gDQAAQBAJ); its publisher endpoint refused access.

## Filed text

Filed text: none found.

## Not verifiable

- Śniatycki, Chapters 2–4 and 6: the source service returned no legal full text from the Cambridge DOI; sampled §§1.1–1.3, 3.5, 4.2 and 4.4, the orbit theorem and the claimed p. 24 error remain uncertified; only publisher metadata and chapter contents were read.
- Sjamaar–Lerman: the DOI resolved to JSTOR without readable full text; locators in §§3.2, 4.1, 4.3 and 4.4, and the global theorem's exact source hypotheses, were not verified.
- Pflaum: the initial lookup was rate-limited; the DOI retry was classified as paywalled/uncertified; Theorems 4.4.2–4.4.3 were not read.
- Field: World Scientific returned HTTP 403; Theorem 6.6.1 and Remark 6.6.3 were not read.
- Schwarz and Mather: the source service classified their journal articles as paywalled/uncertified; no alternative copies were fetched.
- Sikorski's 1972 book: bibliographic lookup returned no legal text; the historical reference was not inspected.
- ACG: theorem/equation numbering and the author's printed pages were read, but the README's published-page locators were not checked against the journal-volume layout.

## Source issues

- **Error** in ACG at §5, equations (10)–(11), author-copy printed p. 14: the source says the displayed relation and `σ₃ ≥ 0, σ₅ ≥ 0` characterize the image; it should require `σ₃ ≥ σ₂²`, since `(0,1,0,0,0,0)` passes the displayed tests but cannot be an image; affects nothing.

## For the human reviewers

- Śniatycki is the largest source. Its full text and detailed subsection contents could not be read; wording independence and the seeded theorem locators remain unverified. Publisher chapter contents alone do not settle those checks.
- Legal source access is also needed to finish the listed checks against Sjamaar–Lerman, Pflaum, Field and Schwarz. None of the eight findings relies on assuming what those unavailable texts say.
