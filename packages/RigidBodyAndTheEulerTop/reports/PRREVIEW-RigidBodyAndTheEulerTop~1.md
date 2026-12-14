# Review of RigidBodyAndTheEulerTop (pull request #3339 at 429da36)

**Verdict:** accepted

**Summary.** Accepted: every theorem, formula and Check was recomputed (by hand and by exact rational evaluation of the integrals, the amplitude identities, the linearizations and the Lyapunov functions) and none failed; `Suggested.lean` elaborates at the pins with `sorry` as the only warning and states all ten headline theorems. There are four small corrections (a Mathlib name that does not exist at the pin, an overstatement about "every steady rotation", routes that cite 1.1 for facts 1.1 does not state, and a description that still calls the supplier an open pull request) and two format notes, none blocking. Whittaker, which carries half of the source locators, could not be read from a legal place, so its locators are unverified; that, the scope and two licence points are left to the human reviewers.

## C01 — The existence step of 1.1 names a Mathlib declaration that does not exist at the pin, and the supplier contract gives the wrong file for the uniqueness theorem

An implementer who searches for the name in the route of 1.1 (line 84), `IsPicardLindelof.exists_forall_hasDerivWithinAt_Icc_eq`, finds nothing. The pinned Mathlib has `IsPicardLindelof.exists_eq_forall_mem_Icc_hasDerivWithinAt` in `Mathlib/Analysis/ODE/ExistUnique.lean`, which is the statement the route uses. In the contracts "From Mathlib" (lines 505–506), `ODE_solution_unique_of_mem_Icc` is placed in `Mathlib/Analysis/ODE/Gronwall.lean`; at the pin it is in `Mathlib/Analysis/ODE/ExistUnique.lean`.

Replace the name in line 84 and the file in line 506.

## C02 — Layer 2 classifies the rotations about the coordinate axes, not every equilibrium of Euler's equations

The overview says "Together these settle the stability of every steady rotation" (line 17), and the description repeats it ("Together they classify every steady rotation"). With a repeated moment the field has equilibria that are not of the form `Pi.single i Ω`: for `I = (A, A, B)` and `ω = (1, 1, 0)`, `I * ω = A • ω`, so `(I ω) × ω = 0`. That state is a steady rotation about a principal axis of the body, but 2.1–2.3 reach it only after a rotation of the axes in the plane of the equal moments, which the roadmap does not state. The Conventions do define a steady rotation as `Pi.single i Ω`, and the sentence after 2.3 (lines 210–212) is exact as written, so no stated result is affected.

In the overview, "every steady rotation about a coordinate axis" would be exact; or add to 2.3 the remark that for `I j = I i` the field commutes with rotations of the `(i, j)` plane, so `a e_i + b e_j` behaves as `Ω e_i` with `Ω² = a² + b²`.

## C03 — The routes of 3.2 and 3.3 cite 1.1 for two facts that 1.1 does not state

The route of 3.2 says "By 1.1, `h` and `m` are constant along `γ`" (line 295) and "coincide by uniqueness (1.1)" (line 302); 3.3 ends with "1.1 gives equality" (line 350). Target 1.1 is about `eulerPoissonField`; its integrals are the heavy-body energy, the vertical momentum and `|γ|²`, and it mentions neither `eulerField` nor `angularMomentumSq`. The bridge is short, but an implementer has to find it: `ω` solves Euler's equations exactly when `(ω, 0)` solves the Euler–Poisson equations with `c = 0` (the second component of the field at `γ = 0` is `0 × ω = 0`), which gives uniqueness and the constancy of `h`; the constancy of `m` is the computation `2 ⟪L, L × ω⟫ = 0` of the Examples of Layer 1.

Say so in one sentence in 3.2, as the route of 2.1 already does ("as in 1.1 and the Examples of Layer 1"). Relatedly, the scope section says these integrals "for that reason are not targets here" (lines 487–488), pointing at an outside repository that is not a supplier; since 2.1, 3.2 and 3.3 use the integral, "proved inline in the Examples of Layer 1" is the accurate reason.

## C04 — The description calls LyapunovStabilityOfODEs an open pull request; it is on main

The description says "LyapunovStabilityOfODEs (#2748, open), by brett koonce", and its dependency block lists it as a supplier still to merge. The roadmap is now on the repository's main branch, with sections 1.1, 1.2, 3.1 and 5.3 as this roadmap cites them and with the two copied definitions identical in body. The sentence that would be right: "LyapunovStabilityOfODEs, on main."

## N01 — The overview's hypothesis for Kovalevskaya's integral is wider than the theorem's

The overview has "the centre of mass in the equatorial plane" (line 11); the theorem of 1.2 takes `c = ![c₀, 0, 0]`, and its own Check shows that the stated quantity is not an integral for `c = ![0, c₀, 0]`. Adding "on the first axis", as the Lean docstring does, would align the two.

## N02 — "Maievski's criterion" has no reference

The name is used in the overview, in Layer 4 and in the Lean docstrings without a source; Marsden's text, the source cited for the threshold, does not use it (it speaks of the fast and the slow top). A reference that uses the name, or "the criterion often attributed to Maievski", would do.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 integrals | 30 random rational `(I, c, ω, γ)`; Check `I=(1,1,1)`, `c=e₀`, `γ=e₁` | Lie derivatives of energy, `⟪Iω,γ⟫`, `|γ|²`: `0, 0, 0` exactly; `γ × c = (0,0,−1)` (also by `simp` in Lean) | holds | none |
| 1.1 well-posedness | bound on `ω` | `h ≤ H₀ + |c||γ₀|`, `|γ| = |γ₀|`, `h ≥ (min I/2)|ω|²`; field polynomial | route sound | C01 |
| 1.2 Kovalevskaya | 30 random rational `(C, c₀, state)`; `+` signs; `c` on axis 1; Check at `(1,1,1)` | derivative `0`; `+` signs: equals the README's formula exactly; axis 1: `−46903/10080 ≠ 0`; Check: value `4`, derivative `2·2·(0+2−1) = 4` | holds; controls fail as stated | N01 |
| 2.0 copied definitions | compared with LyapunovStabilityOfODEs 1.1, 1.2 on main | bodies identical; `IsIntegralCurveOn` is `HasDerivWithinAt` on the set at the pin | agrees | C04 |
| 2.1 extreme axes | `I=(5,3,2)`, `i=0`, `Ω=3/2`; `Ω=0` | `I_i D − M = 6ω₁² + 6ω₂²`; Hessian `diag(2·75², 12, 12) = (11250, 12, 12)`; zeros of `V`: `±Ω e_i`, sup-distance `2|Ω|` | holds | none |
| 2.2 middle axis | `I=(5,3,2)`, `i=1`, `Ω=2`; general `(i,j,l)` | Jacobian `[[0,0,2/5],[0,0,0],[2,0,0]]`; block product `Ω²(I_l−I_i)(I_i−I_j)/(I_j I_l) = 4/5`; `μ = √(4/5)`; field at `2e₁` is `0` (Lean `simp`) | holds | none |
| 2.3 repeated moment | `I=(A,A,B)`, `i=0`; `I=(7,7,2)`, `ε=1/10`; all equal | `ω₁′ = νω₀`, `ω₀′ = −νω₁`, `ν=(B−A)ε/A = −1/14`; at `π/|ν|` distance `2|Ω|`; equal moments: field `0` | iff holds both ways | C02 |
| 3.1 Jacobi's solution | `(5,3,2), h=7/2, m=23`; 30 random rational `(I,h,m)`, both orders | `k²=2/3`, `r²=3/5`, `a² = (3/5, 2, 2)`; three squared amplitude identities, `∑Ia²=2h`, `∑I²a²=m`: exact; signs of the three equations checked by hand | holds | none |
| 3.2 uniqueness, period, second regime | `(5,3,2), h=7/2, m=17` with reversed moments | `k²=1/3`, `r²=3/5`, radicands `3, 1, 1/5 > 0`; `k²<1 ⇔ (J₀−J₂)(2hJ₁−m)<0 ⇔ m<2hJ₁`; signs of reversed equations positive on both sides; `rT ∈ 2Kℤ`, `2K` excluded by `sn(3K)=−1` | holds | C03 |
| 3.3 separatrix | general `I`, signs `s₀, s₂` | `I₀b₀ρ=(I₁−I₂)b₁b₂`, `I₁b₁ρ=(I₀−I₂)b₀b₂`, `I₂b₂ρ=(I₀−I₁)b₀b₁` (squares equal); limits `±s₀s₂√(2h/I₁) e₁`; `m=21` for the Check | holds | C03 |
| 4.1 sleeping top stable | 20 random rational `(A,C,a,Ω,K)`; `(1,1,1,3)` | Lie derivative of `V`: `0`; gradient at `x₀`: `0`; transverse determinant `−A(Aλ₁²+CΩλ₁+a) = A(C²Ω²−4Aa)/(4A)`; Check: `λ₁=−3/2`, `λ₂=7/4`, det `5/4` | holds, incl. `a ≤ 0`, `Ω = 0` | N02 |
| 4.2 sleeping top unstable | 40 random rational `(A,C,a,Ω,λ)`; 20 random roots; `(1,1,1,1)`, `(1,1,1,3)`, `Ω=0` | `det(J−λ)` minus the README's formula: `0`; quartic at `μ`: `0` exactly; `λ⁴−λ²+1` at `(√3−i)/2`: `0`; `λ²=−7/2±3√5/2<0`; `λ²(Aλ²−a)²/A²` | holds | none |

Downstream use (statements taken from the four bullets of the overview; the README names no downstream consumer):

- Downstream use: every rotating solution is Jacobi's (3.2), 6 clauses: Euler's field → `eulerField` (2.1); solution on `ℝ` → Mathlib `HasDerivAt`; `h`, `m` → `rotationalEnergy`, `angularMomentumSq`; Jacobi's curve → `eulerJacobi` on `TauCeti.Real.jacobiSn/Cn/Dn`; period → `eulerPeriod` on `TauCeti.Real.legendreK`; least period → Mathlib `Function.Periodic`. Stated in Lean, elaborates.
- Downstream use: the sleeping top (4.1, 4.2), 4 clauses: field → `eulerPoissonField` (1.1); stability → `IsLyapunovStable` (2.0, LyapunovStabilityOfODEs 1.2); state → `(Pi.single 2 Ω, Pi.single 2 1)`; threshold → hypothesis. Stated in Lean, elaborates.
- Downstream use: stability of the axes (2.1–2.3), 3 clauses: field → `eulerField`; stability → `IsLyapunovStable`; eigenvalue → Mathlib `fderiv`. Stated in Lean, elaborates.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.0 | LyapunovStabilityOfODEs 1.1, 1.2 | yes, on main | yes | definitions identical in body |
| 2.1 | LyapunovStabilityOfODEs 1.2, 3.1 | yes | yes | `C¹` field, finite dimension, `V` differentiable on a ball, zero at `x₀`, positive elsewhere, `fderiv ℝ V x (f x) ≤ 0` |
| 2.2 | LyapunovStabilityOfODEs 5.3 | yes | yes | `f` on `n → ℝ`, matrix of the derivative, eigenvalue with positive real part |
| 2.3 | LyapunovStabilityOfODEs 1.1, 1.2 | yes | yes | definitions only |
| 4.1 | LyapunovStabilityOfODEs 1.2, 3.1 | yes | yes | applied on `(Fin 3 → ℝ) × (Fin 3 → ℝ)` |
| 4.2 | LyapunovStabilityOfODEs 1.2, 5.3 | yes | yes | after transport to `Fin 3 ⊕ Fin 3 → ℝ`; Mathlib also has the isometry `IsometryEquiv.sumArrowIsometryEquivProdArrow` |

- Source locators checked against the text: 3 of 10 (Marsden1992 lines 629–637, 883–900, 7492–7496: §1.3 p. 10, §1.5 p. 16, §10.1 p. 194); the five Whittaker locators and Kowalevski 1889 were not readable.
- Library declarations opened at the pin: 19 Tau Ceti (`TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Basic.lean`, `EllipticIntegral/Legendre.lean`; argument order `jacobiSn k u`, `dn′ = −k² sn cn`) and 15 Mathlib (`LinearAlgebra/CrossProduct.lean`, `Analysis/ODE/ExistUnique.lean`, `Analysis/ODE/Basic.lean`, `Analysis/Calculus/MeanValue.lean`, `LinearAlgebra/Pi.lean`, `LinearAlgebra/Matrix/PosDef.lean`, `Topology/MetricSpace/Isometry.lean`, hyperbolic derivatives); one name absent (C01).
- Cross-roadmap citations resolved on main: LyapunovStabilityOfODEs 1.1, 1.2, 3.1, 5.3; EllipticIntegrals 7.7; SpecialFunctionsJacobiElliptic 3.4; OneStepMethodsForODEs 6.2; LieGroupoidsPoisson G4.6; SymplecticGeometry/IntegrableSystems Layer 2. All present with the cited content.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean` at the pins: ten `sorry` warnings, nothing else. Signatures checked with `#check @name` on a scratch copy: same hypotheses and generality as the README, no lost binder.
- Padding probe, by reading: none of the ten theorems restates a definition or follows from one library lemma; all 14 definitions occur in a theorem statement and have real bodies. All ten headline theorems are stated; none is unstatable.
- No change outside the roadmap folder; no `set_option`, no sorry'd data.
- By-object search (rigid body, Euler top, Euler–Poisson, Kovalevskaya, sleeping or Lagrange top) of the pinned Tau Ceti, the roadmaps on main and the open roadmaps: no other owner; OneStepMethodsForODEs 6.2 has the free body in a Check only.

Overlap check: read EllipticIntegrals, SpecialFunctionsJacobiElliptic, NBodyProblemAndCentralConfigurations, BertrandsTheoremAndTheKeplerProblem; shared objects: forward solutions and Lyapunov stability, owner LyapunovStabilityOfODEs 1.1–1.2 (cited and copied here in this roadmap's namespace, as NBodyProblemAndCentralConfigurations does); the real Jacobian functions, owner EllipticIntegrals Milestone 7 (consumed from the pinned Tau Ceti). Nothing else shared.

Source independence: 7 passages compared with 1 source (Marsden1992), none shared; largest share Whittaker, 5 of 10 locators, text and table of contents not readable; contents compared with Marsden1992: independent (Layer 2 draws on §1.3 and §1.5, Layer 4 on §10.1, no run of sections); by section numbers alone the Whittaker locators (§74, §69, §85 for Layers 1, 3, 4) are not in the source's order.

Research link: Layers 2 and 4 are worked instances of the energy–Casimir method (Arnold 1966, 1969), and the sleeping-top threshold is the fast–slow transition, a Hamiltonian Hopf bifurcation studied by Lewis, Ratiu, Simo and Marsden 1992; rests on Marsden1992 §1.5 and §10.1. 1.2 is Kowalevski 1889 (README).

## Not verifiable

- Whittaker, *Analytical Dynamics*, §69 pp. 144–147, §74 pp. 164–166, §85 (iv) pp. 206–207 (cited in 1.2, 3.1, 3.2, 4.1, 4.2): the archive.org scan the README links is on a host the sources service does not class as legal; no other place was tried.
- Kowalevski 1889 (cited in 1.2): paywalled, recorded as uncertified.
- The README's descriptions of physlib and atlas-lean ("Prior formalization") and the description's list of outside repositories searched: these repositories were not read in this review.

## Source issues

- **Misprint** in Marsden1992 at §1.3, p. 10: the source says the squared length of the body angular momentum is the square of the first component three times; it should be the sum of the squares of the three components; affects nothing.
- **Misprint** in Marsden1992 at §5.2, equation (5.2.2), p. 106: the source says the sum in the kinetic energy runs over the indices 0 to 3; it should be 1 to 3; affects nothing.

## For the human reviewers

- **Scope.** The headline theorems are classical (Jacobi's solution, Kowalevski 1889, the sleeping-top criterion); the sources are a 1917 treatise and 1992 lecture notes. The README names no downstream consumer; the research link above rests on Marsden's text.
- **Licence.** Whittaker is linked at archive.org (README, References); the sources service could not classify that host, so its status is unsettled.
- **Licence.** The README (Scope, "Prior formalization") says an implementer "may reuse or adapt" atlas-lean, which it describes as Apache-2.0 with a notice on use for training models. That repository was not read here.
- **Not tested.** Whittaker has the largest share of the locators (5 of 10); neither its text nor its table of contents was read, so wording and arrangement were not checked against it.
