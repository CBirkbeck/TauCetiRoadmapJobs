# Review of RigidBodyAndTheEulerTop (pull request #3339 at 429da36)

**Verdict:** accepted

**Summary.** Accepted: every stated theorem, formula and Check was recomputed (exact rational evaluation of the integrals, linearizations and Lyapunov functions; numerical integration of Euler's equations against Jacobi's solution in both regimes, its period and the separatrix) and none failed, and `Suggested.lean` elaborates at the pins with `sorry` as the only warning. There are three small corrections (a Mathlib name that does not exist at the pin, an overstatement about "every steady rotation", and a route that cites 1.1 for facts 1.1 does not state) and two format notes, none blocking. Whittaker, which carries half of the source locators, could not be read from a legal place, so its locators are unverified; that and two licence points are left to the human reviewers.

## C01 — The existence step of 1.1 names a Mathlib declaration that does not exist at the pin, and the supplier contract puts the uniqueness theorem in the wrong file

An implementer who searches for the name in the route of 1.1 (line 84), `IsPicardLindelof.exists_forall_hasDerivWithinAt_Icc_eq`, finds nothing. The pinned Mathlib has `IsPicardLindelof.exists_eq_forall_mem_Icc_hasDerivWithinAt` (`Mathlib/Analysis/ODE/ExistUnique.lean`, line 57), which is the statement the route uses. In the contracts "From Mathlib" (lines 505–506), `ODE_solution_unique_of_mem_Icc` is given as in `Mathlib/Analysis/ODE/Gronwall.lean`; at the pin it is in `Mathlib/Analysis/ODE/ExistUnique.lean`, line 252.

Replace the name in line 84 and the file in line 506.

## C02 — The three theorems of Layer 2 classify the rotations about the coordinate axes, not every equilibrium of Euler's equations

The overview says "Together these settle the stability of every steady rotation" (line 17). With a repeated moment the field has equilibria that are not of the form `Pi.single i Ω`: for `I = (A, A, B)` and `ω = (1, 1, 0)`, `I * ω = A • ω`, so `(I ω) × ω = 0`. Such a state is a steady rotation about a principal axis of the body, but not about a coordinate axis, and 2.1–2.3 reach it only after a rotation of the axes in the plane of the equal moments, which the roadmap does not state. (For three equal moments every `ω` is an equilibrium, and the zero state is covered by the Check of 2.1, not by a theorem.)

The sentence after 2.3 (lines 210–212) is exact as written. In the overview, "every steady rotation about a coordinate axis" would be true; or add to 2.3 the one-line remark that for `I j = I i` the field commutes with rotations of the `(i, j)` plane, so the equilibria `a e_i + b e_j` behave as `Ω e_i` with `Ω² = a² + b²`.

## C03 — The routes of 3.2 and 3.3 cite 1.1 for two facts that 1.1 does not state

The route of 3.2 says "By 1.1, `h` and `m` are constant along `γ`" (line 295) and "coincide by uniqueness (1.1)" (line 302); 3.3 ends with "1.1 gives equality" (line 350). Target 1.1 is about `eulerPoissonField`, and its integrals are the heavy-body energy, the vertical momentum and `|γ|²`; it says nothing of `eulerField` nor of `angularMomentumSq`. The bridge is short but an implementer has to find it: `ω` solves Euler's equations exactly when `(ω, 0)` solves the Euler–Poisson equations with `c = 0` (the second component of the field at `γ = 0` is `0 × ω = 0`), which gives uniqueness and the constancy of `h`; the constancy of `m` is the computation `2 ⟪L, L × ω⟫ = 0` of the Examples of Layer 1.

Say so in one sentence in 3.2, as the route of 2.1 already does for `M` ("as in 1.1 and the Examples of Layer 1"). The scope section's phrase that these integrals "for that reason are not targets here" (lines 487–488) points to an outside repository that is not a supplier; since 2.1, 3.2 and 3.3 use the integral, "proved inline in the Examples of Layer 1" is the accurate reason.

## N01 — The overview's hypothesis for Kovalevskaya's integral is wider than the theorem's

The overview has "the centre of mass in the equatorial plane" (line 11); the theorem of 1.2 takes `c = ![c₀, 0, 0]`, and its own Check shows that the stated quantity is not an integral for `c = ![0, c₀, 0]`. Add "on the first axis", as the Lean docstring does.

## N02 — "Maievski's criterion" has no reference

The name is used in the overview, in Layer 4 and in the Lean docstrings, with no source for it; Marsden's text, the cited source for the threshold, does not use it (it speaks of the fast and the slow top). Give a reference that uses the name, or introduce it as "the criterion often attributed to Maievski".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 integrals | three random rational `(I, c, ω, γ)`; Check `I=(1,1,1)`, `c=e₀`, `γ=e₁` | Lie derivatives of energy, `⟪Iω,γ⟫`, `|γ|²`: `0, 0, 0`; of `|Iω|²` with gravity: `1549/100` (nonzero); `γ × c = −e₂` | holds | none |
| 1.1 well-posedness | bound on `ω` | `h ≤ H₀ + |c||γ₀|`, `|γ| = |γ₀|`; field polynomial | route sound | C01 (name) |
| 1.2 Kovalevskaya | three random rational `(C, c₀, state)`; `+` signs; `c` on axis 1; ratio `3:3:1`; Check at `(1,1,1)` | derivative `0`; `+` signs: equals README formula exactly; axis 1: `42847/648`; `3:3:1`: `3173/729`; Check: value `4`, derivative `4` | holds; controls fail as stated | N01 |
| 2.0 copied definitions | compared with LyapunovStabilityOfODEs 1.1, 1.2 at its open head | bodies identical; `IsIntegralCurveOn` is `HasDerivWithinAt` on `Ici 0` at the pin | agrees | none |
| 2.1 extreme axes | `I=(5,3,2)`, `i=0`, `Ω=3/2`; `Ω=0`; `I=(7,7,2)`, `i=2` | `I_i D − M = 6ω₁² + 6ω₂²`; gradient `0`; Hessian `diag(11250, 12, 12)`; Lie derivative `0`; zeros `±Ω e_i`, sup-distance `2|Ω|` | holds | none |
| 2.2 middle axis | `I=(5,3,2)`, `Ω=2`; all six orderings by hand | Jacobian `[[0,0,2/5],[0,0,0],[2,0,0]]`; block product `Ω²(I_l−I_i)(I_i−I_j)/(I_j I_l) = 4/5`; `μ = √(4/5)` | holds | none |
| 2.3 repeated moment | `I=(7,7,2)`, `Ω=1`, `ε=1/10`, four orientations; all equal | precession residual `< 2·10⁻¹⁷`; `ν = −1/14`; reaches `−Ω e_i + ε e_l` at `π/|ν|`; equal moments: field `0` | iff holds both ways | C02 |
| 3.1 Jacobi's solution | `(5,3,2), h=7/2, m=23`; `m=21.001`; `m=34.99`; `(7,4,1), h=2, m=20`; `s=±1`; flipped sign | `k²=2/3`, `r²=3/5`; three amplitude identities residual `≤ 10⁻¹⁶`; integrated solution vs formula `< 10⁻¹⁴`; energy `3.5`, `m=23`; flipped sign: `2.57` | holds | none |
| 3.2 uniqueness, period, second regime | `(5,3,2), h=7/2, m=17, 14.01, 20.99`; half period; time reversed | `k²=1/3`, `r²=3/5`; reversed-moment curve vs integration `< 2·10⁻¹⁴`; time reversed `1.88`; return after `4K/r`: `10⁻¹⁴`; after `2K/r`: `0.87`–`2.75` | holds | C03 |
| 3.3 separatrix | `(5,3,2), h=7/2`, four sign pairs; middle sign `+` | vs integration `6·10⁻¹⁵`; energy `3.5`, `m=21`; limit at `−∞`: `s₀s₂·1.5275 = s₀s₂√(7/3)`; wrong sign `2.42` | holds | C03 |
| 4.1 sleeping top stable | `(A,C,a,Ω) = (1,1,1,3), (2,1,−1,0), (1,3,0,1), (3,1,1,7), (1,1,−2,½), (5,1,1,5)` | `λ₁=−3/2`, `λ₂=7/4`, block determinant `5/4`; gradient `0`, Lie derivative `0`, `6×6` Hessian positive definite in all six | holds, incl. `a ≤ 0`, `Ω = 0` | N02 |
| 4.2 sleeping top unstable | four random rational parameter sets; `(1,1,1,1)`, `(2,3,5,1)`, `(1,1,1,0)`, `(1,1,1,3)` | characteristic polynomial minus README formula: `0`; root `μ` residual `< 2·10⁻¹⁵`, `Re μ = 0.866, 1.39, 1`; above threshold `λ² = −7/2 ± 3√5/2 < 0` | holds | none |

- Source locators checked against the text: 3 of 8 (Marsden1992 lines 604–637, 897–900, 7492–7495: §1.3 p. 10, §1.5 p. 16, §10.1 p. 194); the five Whittaker locators and Kowalevski were not readable.
- Library declarations opened at the pin: 19 Tau Ceti (`TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Basic.lean` lines 62–72, 97, 108, 153, 169, 188, 284–296, 317–344; `EllipticIntegral/Legendre.lean` lines 95, 338) and 14 Mathlib (`LinearAlgebra/CrossProduct.lean` 69–95, `Analysis/ODE/ExistUnique.lean` 57, 252, `Analysis/ODE/Basic.lean` 44, `Analysis/Calculus/MeanValue.lean` 751, `LinearAlgebra/Pi.lean` 506, `LinearAlgebra/Matrix/PosDef.lean` 176, hyperbolic derivatives); one name absent (C01).
- Cross-roadmap citations resolved: LyapunovStabilityOfODEs 1.1, 1.2, 3.1, 5.3 (open head; hypotheses in the contract match its statements), EllipticIntegrals 7.7, SpecialFunctionsJacobiElliptic 3.4, OneStepMethodsForODEs 6.2, LieGroupoidsPoisson G4.6, SymplecticGeometry/IntegrableSystems: all present with the cited content.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. LyapunovStabilityOfODEs is an open pull request adding a new roadmap, named in the description.
- Automatic checks: all passed. Elaboration of `Suggested.lean` at the pins: exit 0, ten `sorry` warnings, nothing else. The 24 elaborated signatures were compared with the README statements: same hypotheses and generality, no lost binder.
- Padding probe, by reading: none of the ten theorems restates a definition or follows from one library lemma; all 14 definitions occur in a theorem statement. All ten headline theorems are stated; none is unstatable.
- No change outside the roadmap folder; no `set_option`, no sorry'd data, single `import Mathlib` plus one existing Tau Ceti module.
- No object of this roadmap (Euler or Euler–Poisson field, Kovalevskaya's integral, Jacobi's solution of the top, sleeping top) occurs in the pinned Mathlib, its Archive, the pinned Tau Ceti, or any roadmap on main or open.

Overlap check: read NBodyProblemAndCentralConfigurations, LyapunovStabilityOfODEs, EvolutionaryGameTheory, EllipticIntegrals, SpecialFunctionsJacobiElliptic, SpecialFunctionsLame; shared objects: forward solutions and Lyapunov stability, owner LyapunovStabilityOfODEs 1.1–1.2 (cited and copied here in this roadmap's namespace, as the other two open consumers do); the real Jacobian functions, owner EllipticIntegrals Layer 7 (consumed from the pinned Tau Ceti). Nothing else shared.

Source independence: 7 passages compared with 1 source (Marsden1992), none shared (longest common run 4 words); largest share Whittaker, 5 of 10 locators, text and table of contents not readable; contents compared with Marsden1992: independent (Layer 2 draws on §1.3 and §1.5, Layer 4 on §10.1, no run of sections); by section numbers alone the Whittaker locators (§74, §69, §85 for Layers 1, 3, 4) are not in the source's order.

Research link: Layers 2 and 4 are worked instances of the energy–Casimir method (Arnold 1966, 1969) and the sleeping-top threshold is the fast–slow transition treated as a Hamiltonian Hopf bifurcation by Lewis, Ratiu, Simo and Marsden 1992; rests on Marsden1992 §1.5 and §10.1. 1.2 is Kowalevski 1889 (README).

## Not verifiable

- Whittaker, *Analytical Dynamics*, §69 pp. 144–147, §74 pp. 164–166, §85 (iv) pp. 206–207 (cited in 1.2, 3.1, 3.2, 4.1, 4.2): the archive.org scan the README links is on a host the sources service does not class as legal; no other place was tried.
- Kowalevski 1889 (cited in 1.2, no locator beyond the article): the DOI resolves to a paywalled page; recorded as uncertified.
- The descriptions of physlib and atlas-lean at the commits the README names: only the present head of atlas-lean's `PhyslibExt/Mechanics/RigidMotionPorts.lean` and a directory listing of physlib were read; the three atlas-lean statements the README names are there as described.

## Source issues

- **Misprint** in Marsden1992 at §1.3, p. 10 (line 608): the source says the squared length of the body angular momentum is the first component squared three times; it should be the sum of the squares of the three components; affects nothing.

## For the human reviewers

- **Scope.** The headline theorems are classical (Jacobi's solution, Kowalevski 1889, the sleeping-top criterion); the cited sources are a 1917 treatise and 1992 lecture notes. The README names no current-research consumer; the link above rests on Marsden's text.
- **Licence.** Whittaker is linked at archive.org (README, References); the sources service could not classify that host, so its status is unsettled.
- **Licence.** The README (Scope, "Prior formalization") says an implementer "may reuse or adapt" atlas-lean, which it describes as Apache-2.0 with a notice on use for training models. `Suggested.lean` shares no declaration name with the atlas-lean file read.
- **Not tested.** Whittaker has the largest share of the locators (5 of 10); neither its text nor its table of contents was read, so wording and arrangement were not checked against it.
