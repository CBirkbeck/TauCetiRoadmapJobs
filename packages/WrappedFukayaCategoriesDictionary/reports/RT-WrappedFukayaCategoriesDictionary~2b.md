<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/35349#issuecomment-7751577589 -->
Red team round 2 pass b (claude) of cae774a

Verdict: accepted

**Source independence:** 11 passages compared with 8 sources (GPS20, GPS24a, GPS24b, HS26, Gui23, NS20, Syl19, HTT), none shared beyond formulas, standard names and runs of at most 6 words; largest share GPS24a, 81 of 326 locators; contents compared with GPS24a (its §§1–12 against Layers 1–10): independent, no run of layers maps onto a run of its sections.

**Research link:** The vocabulary is that of Ganatra–Pardon–Shende (2020, 2024) on Liouville sectors, sectorial descent and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, of Nadler–Shende (2020) on sheaf quantization and of Côté–Kuo–Nadler–Shende (2022) on perverse microsheaves; this rests on the README's Summary and Downstream consumers and on those texts as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Four small corrections (C01–C04) and one format note (N01), none blocking.
The four findings of round 1 are repaired at this head, and the repairs introduced no error that I
could find. The second pass numbering (S01, …) is unused because there is no new finding.

Source independence: 11 passages compared with 8 sources (GPS20, GPS24a, GPS24b, HS26, Gui23, NS20, Syl19, HTT), none shared beyond formulas, standard names and runs of at most 6 words; largest share GPS24a, 81 of 326 locators; contents compared with GPS24a (its §§1–12 against Layers 1–10): independent, no run of layers maps onto a run of its sections.

Research link: The vocabulary is that of Ganatra–Pardon–Shende (2020, 2024) on Liouville sectors, sectorial descent and `Perf W(T*M, Λ)^op ≃ Sh_Λ(M)^c`, of Nadler–Shende (2020) on sheaf quantization and of Côté–Kuo–Nadler–Shende (2022) on perverse microsheaves; this rests on the README's Summary and Downstream consumers and on those texts as read.

## Round 1 findings at this head

- **Pass a F01 and pass b F02 (the unit E2.10 claimed hypercompleteness on manifolds, and rested on
  presentability of `Cat∞` and on the unit on stalks without a supplier): repaired.** The unit in
  `packages/WrappedFukayaCategoriesDictionary/additions/cat-valued-sheafification.md` no longer
  mentions hypercompleteness or a stalkwise criterion. It now states "The ∞-category `Cat∞` (§E0.5)
  is presentable in the sense of §E0.8, and so is the functor ∞-category `Fun(Cᵒᵖ, Cat∞)`", gives
  HTT Propositions A.3.7.6 and 5.5.3.6 for it, and its route ends with
  "`Map(F^sh_x, D) ≃ Map(F^sh, x_*D) ≃ Map(F, x_*D) ≃ Map(F_x, D)` … so the unit is an equivalence
  on stalks". The README contract (lines 1924–1933) says the same and closes with "No target here
  uses a criterion by which stalks detect equivalences of `Cat∞`-valued sheaves"; the last Check of
  §10.1 (lines 1482–1488) now cites NS20 Remark 6.1 only for the failure in `Pr^L`. I re-derived
  each step of the new route (table below) and opened its suppliers on main: HTT Proposition
  A.3.7.6 is the equivalence "presentable ⇔ nerve of the fibrant-cofibrant objects of a
  combinatorial simplicial model category" (HTT line 42342, PDF page 929, printed 911); HTT
  Proposition 5.5.3.6 (HTT line 21995, PDF page 485, printed 467); GeneralizedCohomology §2.11
  builds the marked categorical model with its simplicial structure and proves "local
  presentability and accessible model recognition" (its README lines 1457–1470); §E3.2 of
  EnhancedDerivedSheaves has *accessibleLocalization* for a small set of maps in a presentable
  category and *localization_mapEquiv*. One citation inside the route is imprecise (C04).
- **Pass b F01 (§3.3, "up to the sign of `I₁`" false for a disconnected boundary): repaired.**
  Lines 524–528 now read "the condition is that of §3.1 up to a locally constant sign: … `dI₁(C)`
  has constant sign on each connected component of `∂X` … `εI₁|_(∂X)` is an `α`-defining function,
  where `ε = ±1` records that sign on each component", and the new Check (lines 531–536) computes
  the instance that refuted the old sentence: on `T*[0, 1]`, `(dp ∧ dq)(∂_q, −∂_p) = 1` at `q = 0`
  and `(dp ∧ dq)(−∂_q, ∂_p) = 1` at `q = 1`, so `dI₁(C) = −1` and `+1`. I recomputed both values.
  The companion sentence of §3.1 (lines 469–470) now says "only up to a sign on each component of
  `∂Q`".
- **Pass b F03 (two passages following their source clause by clause): repaired.** §3.1 (lines
  440–446) now opens "are the boundaryless spaces that Liouville sectors fill out. The data are …
  The condition is: whenever `A ⊆ X` agrees, off some compact set, with the conical set swept out
  by a compact `K ⊆ ∂∞X` …"; against GPS20 Remark 2.8 (GPS20 lines 475–481) the longest shared run
  is 4 words. §6.6 (lines 1002–1007) now opens with the characterisation of `D_p` and then fixes
  `ℓ`; against GPS24a §5.3 (GPS24a lines 2570–2579) no run of prose words longer than 4 is shared.
  The rewriting of §6.6 dropped two words of mathematics (C03).
- **Pass a C01, C02, C03 and pass b C01, C02, N01, N02: applied.** The full library name
  `TauCeti.SymplecticForm.isLiouvilleCompletion_closedBall` stands at lines 127, 141 and 1781 (the
  theorem is in `namespace SymplecticForm` of `TauCeti/Geometry/Symplectic/Liouville/Ball.lean`);
  Downstream consumers says "would consume" throughout and "no roadmap of the repository states
  them"; the module docstring of `Suggested.lean` gives the induced-structure reason; §2.1 says
  "The first three statements below hold for every metric; the last two use …" (see C01 for the
  fifth); the §5.4 locator names Lemma A.1; the `*Needs:*` lines of §1.3 and §3.3 list their
  forward references as used by a remark only.
- **Pass a N01 (order of `*Needs:*` and Checks in the additions): left as it was**, with the reason
  that both units follow the last unit of their layer. I opened those units on main:
  EnhancedDerivedSheaves E2.9 and DGAInfinity §2.4 both put `*Needs:*` before the Checks. The
  reason holds.

## C01 — The closedness of the subcritical part does not use the continuity of the metric

§2.1 says that the last two "Prove" items use the hyperbolicity of the zeros and so assume a
continuous metric (lines 291–293), and `IsWeinstein.isClosed_subcritical` carries
`[IsContinuousRiemannianBundle …]`. The route given for the fifth item (lines 314–316) uses only
what holds for every metric: let `x` be a limit of points `x_m` of the stable set of `p`; by the
third item `x` lies in the stable set of some zero `q`; if `q ≠ p`, the first exits of the
trajectories of `x_m` from a small compact ball around `q` accumulate at a point `y ≠ q` of its
boundary whose backward trajectory stays in the ball, so `y` lies in the unstable set of `q` and,
being in the compact skeleton, in the stable set of a zero `q′` with `φ(q′) > φ(q)`; a properly
embedded cocore of `q` has closed image, which would contain `q′`, whose backward trajectory is
constant. Only the monotonicity of `φ`, the finiteness of the zeros and the compactness of the
skeleton enter. So the hypothesis asks an implementer for something the statement does not need.
Would either say "the first three and the fifth hold for every metric; the fourth uses …" and drop
the instance from the Lean statement, or keep the instance and say that it is kept only so that the
fifth item can be combined with the fourth.

## C02 — "With the previous item the skeleton is then mostly Lagrangian" skips the embeddedness of the top stable sets

Mostly Lagrangian (§1.5) asks that the critical part be a Lagrangian submanifold of the complement
of the subcritical part. The fourth item of §2.1 gives each stable set of index `n` only as the
image of an injective immersion of `ℝⁿ`, and the fifth gives the closedness of the lower part, so
"with the previous item" (line 314) does not yet give a submanifold: an injectively immersed `ℝⁿ`
can accumulate on itself or on another one. Here it cannot, by the argument of the route applied
once more: a limit `x` of points of the stable set of `p` that is not a limit in the immersed
topology produces a point `y ≠ q` in the unstable set of the zero `q` whose stable set contains
`x`; for `q = p` this gives a chain of flow lines from `p` back to `p`, impossible since `φ`
increases strictly; for `q ≠ p` of index `n` it contradicts the cocore hypothesis for `q`. One
sentence to this effect after "so that zero has index `< n`" makes the conclusion follow from what
is stated.

## C03 — In §6.6 the Lagrangian at the zero of the handle lost "`Z`-invariant, through the zero"

The rewritten description (lines 1005–1007) says "At the zero of either handle, take a Lagrangian
transverse to `Λ` to which the handle's Morse function restricts with a nondegenerate local
minimum there". An arbitrary Lagrangian germ with that property does not sweep out a properly
embedded `ℝⁿ` in the symplectization; the Lagrangians of a coupled handle are germs of
`Z`-invariant Lagrangians through the zero (§2.2, lines 366–367; GPS24a (5.5), where `L_(k,ℓ)` is
a linear subspace invariant under `Z_k`), and GPS24a §5.3 takes "another" such Lagrangian "passing
through the critical point" (GPS24a line 2574). Write "take a `Z`-invariant Lagrangian through the
zero, transverse to `Λ`, …; its flow-out is `D_p`".

## C04 — E2.10 cites §E3.1 for a left Kan extension that §E3.1 does not state

The route of the addition writes "`h_U ⊗ D` for the presheaf left Kan extended from the value D at
U (§E3.1)". The target of EnhancedDerivedSheaves §E3.1 is the relative left Kan extension "along a
full inclusion" of a full subcategory, and `{U} → Cᵒᵖ` is a full inclusion only when `U` has no
endomorphism but the identity: true on the open sets of a space, which is all that §10.1 uses,
but not on the small site of E2.10's statement. The general absolute Kan extensions are the ones
the opening paragraph of Layer E3 says are supplied by BordismFormalGroups F6.5 ("the absolute Kan
extensions, adjunction pairings and accessible presheaf localizations"). Cite that (for instance
"the absolute left Kan extension along `{U} → Cᵒᵖ` supplied to Layer E3 by BordismFormalGroups
F6.5"), and keep "§E3.1, dually" for the right Kan extension along the neighbourhoods of `x`, which
is along a full inclusion. An implementer who opens §E3.1 for the first use finds a statement that
does not apply.

## N01 — The stable manifold theorem cited in §2.1 is local

HeegaardFloer §1.0a constructs local stable and unstable manifolds at hyperbolic zeros; the route
of the fourth item of §2.1 says it "gives the immersed `ℝ^k`". Would read "gives the local stable
disc, and its images under the backward flow exhaust the stable set".

## Supplier citations

Every section of the README is new with this pull request, so every cross-roadmap citation is
listed. "Found" means that I resolved the heading or numbered label in the roadmap's README on main
at this pass; the last column says what I read there. All 24 roadmaps are on main; none is later in
the merge order.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions 1, 2; §§1.1, 1.3, 3.1, 3.5, 8.1 | DGFloer §§6.0, 6.2, 6.3 | yes | yes | §6.0 has `ι_{X_H} ω = dH`; §6.2 the completion; §6.3 the cotangent bundle with primitive `−p dq` |
| Conventions 1 | ContactGeometry §6.4 | yes | yes | "The Liouville boundary interface", the `ω = −dλ` adapter |
| Conventions 2, 5; §§5.2, 6.3 | FukayaTheory Conventions | yes | yes | input order and `−dH` sign stated there |
| Conventions 3; §9.5 | CotangentLagrangian §1.2 | yes | yes | Liouville and canonical forms |
| Conventions 6; §9.1 | EnhancedDerivedSheaves E1.3, E1.4 | yes | yes | *enhancedDerived* stable; *enhancedPullback*, *enhancedPushforward* |
| Conventions 6; §9.1 | TopologicalSheafCohomology §0.1 | yes | yes | constant-ring adapter |
| §1.2 | ContactGeometry §§4.1, 4.3 | yes | yes | symplectization; collars |
| §1.3 | ContactGeometry §2.2 | yes | yes | flows of contact vector fields |
| §§1.4, 2.3 | ContactGeometry Layer 2, §§5.3, 5.4 | yes | yes | |
| §§1.5, 5.1 | CotangentLagrangian §2.3 | yes | yes | tangent-image predicates |
| §2.1 | MorseTheory §§1.2, 3.2; CerfTheory §3.1 | yes | yes | Hessians, exhaustions, gradient-like fields |
| §2.1 | HeegaardFloer §1.0a | yes | yes, locally | local stable manifolds at hyperbolic zeros (N01) |
| §2.2 | GeometricTopology §1.3; CerfTheory §3.2; ContactGeometry §5.3 | yes | yes | |
| §3.5 | GeometricTopology §1.3 | yes | yes | gluing along the boundary |
| §4.1 | ContactGeometry §§5.3, 5.6 | yes | yes | unit conormals in §5.6 |
| §§5.1, 5.2, 5.4 | CharacteristicClasses §3.2; AlgebraicTopology §8.8c | yes | yes | |
| §5.2 | FukayaTheory FK1.1 | yes | yes | heading "1.1 Geometric and orientation carriers (FK1.1)", relative spin structures |
| §5.3 | ContactGeometry §5.1 | yes | yes | conformal symplectic normal bundle |
| §5.4 | CalibratedGeometry §5.2 | yes | yes | `U(n)/O(n)` and the unoriented comparison |
| §5.4 | TopologicalKTheory T1.6a | yes | yes | numbered item 6 of T1; "stable real and complex Grassmannians BO and BU as the rank-colimits" (its README lines 872–878), fixed-rank classification over paracompact Hausdorff bases |
| §5.4 | GeneralizedCohomology §§2.4, 2.8, 4.0, 4.5, 5.4 | yes | yes | stable category; Γ-space machine; `Sp(n)`; stable `BSp`; `ko`, `ku` |
| §6.1 | CotangentLagrangian §2.2; HeegaardFloer §5.1 | yes | yes | |
| §6.2 | HeegaardFloer §§4.1, 5.1–5.2; HamiltonianFloerOperations §2.2; FukayaTheory FK2.1, FK2.1a | yes | yes | FK2.1 and FK2.1a are the headings 2.1 and 2.1a |
| §§6.3, 6.5, 8.2 | HeegaardFloer §5.2; FukayaTheory Layer 9 | yes | yes | |
| §§6.5, 6.7, 6.8, 8.2 | DGAInfinity §§2.3, 5.2, 7.3 | yes | yes | |
| §6.6 | ContactGeometry §§3.2, 5.3 | yes | yes | Darboux |
| §7.1 | DGAInfinity §§2.3–2.4 | yes | yes | |
| §7.1 | DGAInfinity §2.5 | addition of this package | yes | id 2.5 is free: the layer ends with §2.4, and the only "2.5" of that README is a section of a source (its line 1319) |
| §8.1 | DGFloer §6.2; ContactGeometry §5.3; CotangentLagrangian §2.2 | yes | yes | |
| §9.1 | Hyperfunctions §0.1 | yes | yes | supported cohomology |
| §10.1 | EnhancedDerivedSheaves E0.5, Layer E2 | yes | yes | |
| §10.1 | EnhancedDerivedSheaves E2.10 | addition of this package | yes | E2.10 is free: Layer E2 ends with E2.9 |
| §§10.1, 10.2 | GeneralizedCohomology §§2.8, 2.11 | yes | yes | stable quotient `C/D` with its universal property (its README lines 1691–1694, 1901–1902) |
| §§10.2, 10.3 | ContactGeometry §1.2, Layers 4–5 | yes | yes | |
| §10.4 | EtaleDualityAndPerverseSheaves §2.1 | yes | yes | heart of a t-structure; §3.5 is named only as not needed |
| Downstream consumers | DGAInfinity §5.5; EnhancedDerivedSheaves E0.8 | yes | yes | |
| Scope and ownership | Hyperfunctions Layer 3a; SchemeAndStackFoundations §1.18; RealAnalyticGeometry | yes | yes | named as not used; RealAnalyticGeometry says subanalytic sets are outside it (its README line 8) |
| addition 2.5 | DGAInfinity Conventions 5, 8; §§0.2, 2.3 | yes | yes | Koszul signs; the `A∞` convention; tensor coalgebras; functors |
| addition E2.10 | EnhancedDerivedSheaves §§E0.2, E0.3, E0.4, E0.5, E0.8, E2.7, E3.2 | yes | yes | equivalence criterion; functor ∞-categories; limits and weak contractibility; `Cat∞` and Yoneda; presentability; *accessibleLocalization*, *localization_mapEquiv* |
| addition E2.10 | EnhancedDerivedSheaves §E3.1 | yes | for the right Kan extension only | C04 |
| addition E2.10 | GeneralizedCohomology §G2.11 | yes | yes | the supplier writes its own citations of this section as "§G2.11"; the heading is "2.11 … (G2.11)" |

Dependency check, output of the command for this roadmap:

    depcheck: 33 roadmaps, 132 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. Inside EnhancedDerivedSheaves the new unit of Layer E2 uses
Layer E3; the Dependencies of Layer E2 on main already list Layer E3, and those of Layer E3 list
only E0 and E1, so no cycle of layers arises.

## Record of the pass

### Declarations of `Suggested.lean`

Context: `section Skeleton` has `E H M`, a normed real space, a model with corners and a charted
space; `section Weinstein` adds `[FiniteDimensional ℝ E]` and `[IsManifold I ∞ M]`; `section
Inertia` has a real vector space `V`. I compared the elaborated types supplied to this pass with
the README; I ran no Lean. `IsWeinstein` does not keep `[FiniteDimensional ℝ E]` (its fields do not
use it); the three theorems carry it with `[T2Space M]` and `[I.Boundaryless]`, as "Hausdorff,
without boundary, finite-dimensional" in §2.1.

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `liouvilleSkeleton` (real body) | `ℂ` radial; symplectization `ℝ × Y`; `T*ℝ` | `{0}`; `∅` (every forward trajectory leaves compacts); the whole zero section (compact `K` chosen per point), which is why §1.1 says `T*ℝ` is not a Liouville manifold | agrees with `⋂ φ_(−t)(X₀)` on a completion | none |
| `IsWeinstein` | `ℂⁿ`, `φ = |z|²`; `T*S¹` of §2.1 | `dφ(Z) = |z|²`, `|Z|² = ¼|z|²`, `|dφ|² = 4|z|²`, `δ = 4/17`; `dφ(Z) = p²(1 − ε cos θ) + cε sin²θ ≥ 0` | `Z` is the unique smooth complete field: `TauCeti.IsLiouvilleCompletion` extends `TauCeti.IsLiouvilleDomain` (nondegeneracy, a smooth Liouville field) and asks completeness | none |
| `IsWeinstein.skeleton_eq` | `ℂⁿ`; `T*S¹`; a point; a metric chosen point by point | `{0} = W^s(0)`; zero section `= {(0,0)} ∪ W^s(π,0)`; `{pt}`; the `ω`-limit argument uses `δ|Z|² ≤ dφ(Z)`, finiteness of zeros and continuity of the flow only | true | none |
| `IsWeinstein.exists_isotropic_immersion` | linear model `Z = Ax`, `dφ = Hx`; `T*S¹` at `(π, 0)`; index `0` | `xᵀ(HA + AᵀH)x ≥ δ′|x|²`, so no imaginary eigenvalue (`v*(HA + AᵀH)v = 0` if `Av = iμv`) and the stable dimension is the index of `H`; `θ̇ ≈ −ε(θ − π)`, `ṗ = (1 + ε)p`, stable dimension `1 = ` index; image a point | true; continuity of the metric at `p` is what gives `|Hx|² ≥ c|x|²` | none |
| `IsWeinstein.isClosed_subcritical` | `T*S¹`; `n = 0`; a flow line from an index-`n` zero to another zero | `{(0,0)}` closed; empty union; hypothesis fails (closed image would contain the second zero) | true, also without continuity | C01 |
| `inertiaForm`, `inertiaIndex` | `(ℝ∂_ξ, ℝ∂_x, ℝ(∂_x − ∂_ξ))`, `σ(∂_ξ, ∂_x) = 1`; `λ₁ = λ₃` | `q = ab + bc − ca`, matrix `½[[0,1,−1],[1,0,1],[−1,1,0]]`, trace `0`, determinant `−2/8`, eigenvalues `½, ½, −1`, `τ = +1`; `q = σ(x₁ − x₃, x₂)`, `τ = 0` | the bilinear form of the Lean body has diagonal `q` | none |
| `inertiaIndex_eq_signature_lerayForm` | `(ℝe₀, ℝe₁, ℝ(e₀ + e₁))`, `σ(e₀, e₁) = 1`; general transverse case | `q = ab − bc − ca`, determinant of `[[0,1,−1],[1,0,−1],[−1,−1,0]]` is `2`, eigenvalues `2, −1, −1` (halved), `τ = −1`; `e₁ = −e₀ + (e₀ + e₁)`, `Ty = ce₀`, `½σ(ce₁, ce₀) = −c²/2`. General: with `x₂ = a + c`, `q = σ(x₃′, x₁′) + σ(a, c)`; polar form of `y ↦ σ(a, c)` is `2σ(a, y′)`, radical `(λ₁ ∩ λ₂) ⊕ (λ₂ ∩ λ₃) = R ⊆ λ₂ ⊆ R^σ` | true; the pinned `lerayGraphForm` is `½B(y, Ty)` with `Ty ∈ L₀`, `y + Ty ∈ L₂`, and the arguments `h₁`, `h₂.ge`, `h₃` match `lerayForm` (Lagrangian, isotropic, Lagrangian) | none |
| `inertiaIndex_modEq` | pairwise transverse lines; `λ₁ = λ₂ = λ₃`; `V = 0` | `±1 ≡ 1`; `0 ≡ n + 3n`; `0 ≡ 0`; radical `= {x₂ − x₃ ∈ λ₁, x₃ − x₁ ∈ λ₂, x₁ − x₂ ∈ λ₃}`, image of `(a, b, c) ↦ (b + c, a + c, a + b)`, rank `3n − Σ dim` | true | none |

Headline theorems (the three facts of the Summary): the Weinstein skeleton (three theorems), the
inertia index (two theorems), and microstalk integrality with the zero-section microstalk. The
third is named in the module docstring as not statable, with the missing carrier (unbounded derived
sheaves with `RΓ_Z`); its linear-algebra core is `inertiaIndex_modEq`. No declaration follows from
one tactic or restates a definition; the pinned libraries have no skeleton, Weinstein predicate or
inertia index (Tau Ceti's Leray files define the form and no signature).

### README targets, Checks and the additions

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Conventions 1–3 | `ℂ`; `T*ℝ` | `ι_Z(dx ∧ dy) = ½(x dy − y dx)`; `ι_(p∂_p)(dq ∧ dp) = −p dq`; contact form `±dx` at `p = ±1` | ok | none |
| §1.3 `[Z, X_I] = (α − 1)X_I` | general; `I = y` | `ι_([Z,X_I])ω = L_Z dI − dI = (α − 1)dI`; `[Z, ∂_x] = −½∂_x` | ok | none |
| §1.5 stratified ⇒ mostly Lagrangian | two axes in `ℂ`; accumulating Legendrian | lower part `{0}` closed, top strata open in their union; fails without the closure condition | ok | none |
| §2.1 `T*S¹` Check | `Z = ε sin θ ∂_θ + p(1 − ε cos θ)∂_p` | divergence `1`; `ι_Z(dp ∧ dθ) = p(1 − ε cos θ)dθ − ε sin θ dp = p dθ − ε d(p sin θ)`; indices `0`, `1` | ok | none |
| §2.1 `|z|⁴` Checks | standard and `8|z|²g_std` metrics | `dφ(Z) = 2|z|⁴` against `δ|z|²/4`; `|Z|² = |dφ|² = 2|z|⁴`, `δ = ½` | ok | none |
| §2.2 | `Z = 2x∂_x − y∂_y` | `λ = 2x dy + y dx`, `dλ = dx ∧ dy`, `dφ(Z) = 4x² + 2y²` | ok | none |
| §3.1 Checks 1, 2, 4 | half-plane; `T*[0, 1]`; `λ + dg` | `X_y = ∂_x` inward; `ω(∂_q, −∂_p) = 1`, `Z(−p) = −p`; field `Z + ∂_x` near `0` | ok | none |
| §3.3 Prove and first Check (repaired) | `T*[0, 1]`, `I₁ = p` | `dI₁(C) = −1` at `q = 0`, `+1` at `q = 1`; `εp` is the lift of the outward field | ok | none |
| §3.4 first Check | `I = y + g` | `Z(I ∘ pr₁) − ½I ∘ pr₁ = (Z_X g − ½g)(x₀)` | ok | none |
| §4.1 stop removal | identity `(X, 𝔣) → (X, 𝔣′)` | condition `𝔣′ ∩ (∂∞X)° ⊆ 𝔣` is `𝔣′ ⊆ 𝔣`; `𝔣 = ∅ ≠ 𝔣′` fails | ok, same direction in §§6.4, 6.7 | none |
| §4.3 | `𝔤 = ∅`, `Y = ℂ`; `(ℂ, {±∞})` | `𝔣 × {0}`; `∂∞(𝔠_(X,𝔣) × ℝ)`; `(x, y)` with `x ∈ ℝ·𝔣`, `y ∈ 𝔠_Y` has class in `𝔣 × 𝔠_Y` | ok, agrees with GPS24a (1.5), (1.9) | none |
| §5.2 Klein bottle | vertical polarization | obstruction `w₁(TL) + w₁(det T*Q) = 2w₁ = 0` | ok | none |
| §5.4 connectivity | `U(m)/O(m) → U/O` | five lemma: isomorphism on `π_i` for `i < m`, onto for `i = m`; `m = 1`: `π₂` is `0 → ℤ/2`, not onto | ok | none |
| §5.4 rank one, `S²`, realification | `π₂BU → π₁(U/O)` | `×2`, cokernel `ℤ/2 = π₁BO`; `2 ↦ 4`; `π₀` of the cofibre of realification is `ℤ/2`; `π₂ cofib(c)` is the extension of `ℤ/2` by `ℤ`, `= ℤ` | ok | none |
| §5.4 last Check | torus `(S¹)^(m+1) → U/O` | `w = ∏(1 + a_i)`, `w_(m+1) = a₁⋯a_(m+1) ≠ 0`; rank `m + 1 = d` works | ok | none |
| §§6.3, 6.5, 6.8 directions | `c ∈ HF(L₁, L₀)`, `a ∈ HF(L₀, K)` | `a ∘ c ∈ HF(L₁, K)`; `O_P(p′, p) = CF(L_(p′), L_p)` for `p′ > p` contains `C_P` | ok, agrees with GPS20 Definitions 3.25, 3.35, (3.70) | none |
| §7.1 fifth Check | `L = {p = −sin q}`, `K` a fibre | tangent `∂_(q₁), ∂_(p₂)`; `Z = −∂_(p₁) + s∂_(p₂)`; rescaled `((π/2, −1/s), (0, 1)) → 𝔠_X × ∂∞K` | ok | none |
| §7.1 support of the isotopy | GPS24a §7.2, after (7.9) | the source's region, a neighbourhood of `((L ∩ X₀) × ∂∞K) ∪ (∂∞L × (K ∩ Y₀))` far out, has classes in `∂∞(X × Y)` near `𝔠_X × ∂∞K` and `∂∞L × 𝔠_Y`, since the backward flow of `X₀` shrinks to `𝔠_X` | the README's form follows | none |
| §8.2 | `z³ − 3z` | critical values `∓2`; fibre over `0` is `{0, ±√3}`; cycles `{0, √3}`, `{−√3, 0}` | ok | none |
| §9.1–9.2 Checks | `k_ℝ`, `k_([0,∞))`, `k_((0,∞))` on `ℝ` | `fib(k → k²) = k[−1]`; `fib(k → k) = 0`; `fib(0 → k) = k[−1]`; conormals `ξ ≥ 0` and `ξ ≤ 0` | ok | none |
| §9.5 | `k_ℝ` with `∓x²/2`; `k_([0,∞))`; `k_N` of codimension `c` | shifts `½(1 + 1 − 0) = 1` on `k[−1]`, `½(−1 + 1) = 0` on `k`; `½(0 + 1 − 1) = 0`; `τ = c − n`, `d_p = c`, shift `0`; invariance `½(τ₀ − τ₁) + ½(τ₁ + n − d) = ½(τ₀ + n − d)` | ok, with Gui23 Proposition 1.4.1 and (1.4.4), `s = d + ½n + ½τ` | none |
| §10.2 `D(ℤ)` | k-invariants; existence of the null-homotopy to `B³(ℤ/2)` | `H³(K(ℤ,1); ℤ/2) = 0`, `H⁴(K(ℤ,2); ℤ/2) ∋ ι² ≠ 0`; the fibre of `2c₁ : BU → K(ℤ,2)` has `H³(−; ℤ/2) = H³(ℝP^∞)`, and the class restricts to `0` on `BO(1)` because `BO → BU → B(U/O)` is null and `H¹(ℝP^∞; ℤ) = 0` | ok: given a grading the null-homotopies exist | none |
| §§10.3–10.4 shifts | `k_N[dim N]`; `k₀` on `ℂ`; a line in `ℂ²` | `ω_p⁻¹ = k[dim N + c]`, `[−n]` gives `k`; `d_p = 2`, `k[1][−1]`; `k[2][−2]` | ok | none |
| addition E2.10, skyscraper | right Kan extension at `U` | comma category `{V ∋ x, V ⊆ U}` has initial object `U` if `x ∈ U` (value `D`), is empty otherwise (value `Δ[0]`) | ok | none |
| addition E2.10, skyscraper is a sheaf | covering sieve `S` of `U ∋ x` | restriction to `S` is right Kan extended from `S_x`, nonempty and closed under `∩`; limit of the constant `D` is `D`; `U = ∅` with the empty sieve gives `Δ[0]` | ok | none |
| addition E2.10, locality | `D ∈ {Δ[0], Δ[1]}` | `core Fun(D, F(U)) → core Fun(D, lim_S F)` for both `D` is `F(U) → lim_S F` an equivalence | ok | none |
| addition E2.10, Checks | one-point space; `{a, b}` discrete; `{0, 1} → Δ[1]` | only `F(∅)` changes; `F^sh({a, b}) = A × B`, `Δ[0] → Δ[1] × Δ[1]` not an equivalence; cores `2` and `2`, arrows `2` and `3` | ok | none |
| addition 2.5, `k = l = 1` | DG functor out of `A ⊗ B` | `(id ⊗ g)(f ⊗ id) = (−1)^{|f||g|}(f ⊗ id)(id ⊗ g)`, `F^(1,1) = 0` | ok | none |

## Verified sound

- Declarations read: 9 of 9 in `Suggested.lean` (4 definitions, 5 theorems), with the module
  docstring. No `lemma`, no `set_option`, no sorry'd data, no `#eval`; imports by module.
- README read whole (1994 lines), and both units under `additions/` with `additions.json`. Targets
  and "Prove" items read: all 40 sections of Layers 1–10. No pull-request number, machine path or
  process word in the README, the Lean file or the additions.
- Checks read: all; recomputed where a value can be computed (the tables above carry the values;
  about 60 Checks). None false, none vacuous.
- Supplier citations: 24 roadmaps on main, every section named in a `*Needs:*` line, a contract or
  the two additions resolved at this pass (table above); the two new ids are free and each unit
  follows the form of the last unit of its layer.
- Pinned declarations opened at this pass: `TauCeti.IsLiouvilleCompletion`,
  `TauCeti.IsLiouvilleDomain`, `TauCeti.flowOf`, `TauCeti.IsExactLiouvilleEmbedding` with
  `isExactLiouvilleEmbedding_id` and `.comp`, `TauCeti.IsLinearAtInfinity`,
  `LinearMap.BilinForm.lerayForm`, `lerayGraphForm`, `lerayForm_mk_eq_lerayGraphForm`,
  `TauCeti.SymplecticForm.IsLagrangian` and `.orthogonal`, Mathlib `sigPos` (declared at the root)
  and `QuadraticForm.sigPos_add_sigNeg_add_radical`. Another 20 names of the two contract lists
  were found by name in the files the README gives.
- Source locators: 128 numbered items located in the texts (GPS20 43, GPS24a 50, GPS24b 9, Gui23 8,
  GiP17 5, AS10 3, HTT 2, Syl19 2 and Sei01 4, HS26 §2.3, GS26 §8.3). Read in full against the
  README: GPS20 Example 2.7, Remarks 2.8, 2.29–2.30, (2.10), Convention 3.1, Definitions 3.25,
  3.34–3.36, (3.70), Lemma 3.42; GPS24a §5.3 (after Figure 9), Lemma 7.2 and §7.2 to (7.9);
  GPS24b §5.3; Gui23 (1.4.1)–(1.4.4), Proposition 1.4.1, Example 1.4.5; HS26 §2.3; NS20 Remark
  6.1; Syl19 Definition 2.3; HTT Propositions A.3.7.6 and 5.5.3.6 with their printed pages.
- Ownership: no roadmap on main, and none of the 35 open heads given to this pass, states Liouville
  sectors, stops, wrapped categories, microsupport, Maslov coverings, the inertia index of three
  Lagrangians, `Cat∞`-valued sheafification or `A∞`-functors with two entries; no `Suggested.lean`
  there declares `IsWeinstein`, `inertiaIndex` or `liouvilleSkeleton`.

## Not verifiable

- KS90 (uncertified): Definition 5.1.2, Theorem 6.1.2, Proposition 7.5.3, §A.3 and Theorem A.3.2
  were compared only with Gui23's restatements.
- CKNS, Sei00, Eli18 and Lyu15 locators were not opened again at this pass; both passes of round 1
  read them, and no sentence that cites them changed except the §5.4 locator (pass b N01).
- GPS24a §8.3 was not read; the support statement of §7.1 was checked against §7.2 only (table).
- Ownership against open pull requests other than the 35 heads given was not checked.

## Source issues

- **Error** in HS26 at §2.3 (the paragraph defining Weinstein manifolds): the source says the ideal boundary of a Weinstein manifold is connected; it should be restricted to dimension at least four, the cylinder `T*S¹` having two boundary circles; affects nothing.
- **Misprint** in NS20 at Remark 6.1 (p. 27): the source says the comparison induced by pullback along the discrete space goes from sheaves on the discrete space to sheaves on the manifold; it should go the other way; affects nothing.

## For the human reviewers

- **Scope.** The roadmap proves no research theorem by design (README lines 8–10); the five consumers of "Downstream consumers" exist nowhere on main, at an open head or on the board.
- **Licence.** Gui23 and NS20 are cited as arXiv preprints only (References); HTT is cited by the pagination of the author's PDF of 9 April 2017, as EnhancedDerivedSheaves does.
- **Not tested.** KS90 is uncertified: its five locators were compared only with Gui23's restatements.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "cae774a1acfd07c37517be43f86244d80e880440", "job": "RT-WrappedFukayaCategoriesDictionary~2b", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
