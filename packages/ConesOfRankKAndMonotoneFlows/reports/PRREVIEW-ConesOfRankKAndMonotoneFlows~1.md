# Review of ConesOfRankKAndMonotoneFlows (pull request #3295 at 7b609ce)

**Verdict:** needs changes

**Summary.** Two findings, both about how the headlines are stated. First, Theorems A and B of Feng–Wang–Wu (README 3.2 and the trichotomy of 3.3) can be stated at the pins: take the flow extension on ω(x) as a hypothesis. The module docstring's reason for omitting them therefore does not hold. Second, the summary's statement of Sánchez's theorem leaves out that the ω-limit set is nonempty, and as written it is false: an unbounded solution of a linear field is a counterexample. The statements, routes and Checks of the layers survived every test below. There are five small corrections (one is the pull-request description, whose main-theorem sentence drops "pseudo-ordered") and one format note. One point is left for the human reviewers: the Sánchez paper could not be read.

## R01 (P2) — Theorems A and B of Feng–Wang–Wu, the first headline of the summary, are statable at the pins but absent from Suggested.lean

Only the corollary of the trichotomy (`isOrderedWrt_omegaLimit`) is stated, so the order structure of ω-limit sets that Layer 3 is built for has no formal acceptance test. The module docstring (lines 15–17 of Suggested.lean) leaves out the trichotomy and the theorem on orbit closures because they "use the flow on an ω-limit set that PoincareBendixson 1.1 constructs". That flow does not have to be constructed to be named. A hypothesis `ψ : Flow ℝ ↥(omegaLimit atTop φ {x})` with `(ψ t p : D) = φ t p` for `t ≥ 0` determines it uniquely: for `t < 0`, `ψ t` is the inverse of `φ (−t)` on ω(x). With such a `ψ`, the orbit closure of 3.2 and the α-limit sets of 3.3 (`omegaLimit atBot ψ {p}`) are Mathlib objects. I elaborated the two statements below against the pinned Mathlib and Tau Ceti, after the file's own definitions, and got only `sorry` warnings.

The smallest change is to add them (the names are suggestions), mention them in 3.2 and 3.3, and drop them from the docstring's list of statements that are not stated:

```lean
theorem isOrderedWrt_closure_orbit (hC : IsClosed C) (h0 : (0 : E) ∈ C)
    (hneg : ∀ v ∈ C, -v ∈ C) (hφ : IsStronglyMonotoneWrt φ C) (x : D) {K : Set D}
    (hK : IsCompact K) (hxK : ∀ t, φ t x ∈ K) (hx : IsPseudoOrdered φ C x)
    (ψ : Flow ℝ (omegaLimit atTop φ {x}))
    (hψ : ∀ (t : AddSubmonoid.nonneg ℝ) (p : omegaLimit atTop φ {x}), (ψ t p : D) = φ t p)
    (p : omegaLimit atTop φ {x}) :
    IsOrderedWrt C (closure ((fun q : omegaLimit atTop φ {x} ↦ ((q : D) : E)) '' ψ.orbit p)) := sorry

theorem omegaLimit_trichotomy (hC : IsClosed C) (h0 : (0 : E) ∈ C)
    (hneg : ∀ v ∈ C, -v ∈ C) (hφ : IsStronglyMonotoneWrt φ C) (x : D) {K : Set D}
    (hK : IsCompact K) (hxK : ∀ t, φ t x ∈ K) (hx : IsPseudoOrdered φ C x)
    (ψ : Flow ℝ (omegaLimit atTop φ {x}))
    (hψ : ∀ (t : AddSubmonoid.nonneg ℝ) (p : omegaLimit atTop φ {x}), (ψ t p : D) = φ t p) :
    let ι : omegaLimit atTop φ {x} → E := fun q ↦ ((q : D) : E)
    IsOrderedWrt C (range ι) ∨
    ((∀ p q, p ≠ q → ι p - ι q ∉ C) ∧ ∀ p (t : ℝ), ψ t p = p) ∨
    ∃ B : Set (omegaLimit atTop φ {x}), IsOrderedWrt C (ι '' B) ∧ (∀ t : ℝ, ψ t '' B = B) ∧
      B ≠ univ ∧ ∀ p ∉ B, omegaLimit atBot ψ {p} ⊆ B ∧ omegaLimit atTop ψ {p} ⊆ B ∧
        ∀ q ∈ omegaLimit atBot ψ {p}, ∀ t : ℝ, ψ t q = q := sorry
```

## R02 (P2) — The summary's "Sánchez's form" omits that the ω-limit set is nonempty, and is false as written

A reader who takes the overview as the statement of the corollary gets a false theorem. In the summary, lines 37–41, the hypothesis reads: "a solution with compact ω-limit set free of equilibria has its velocity in `C` at some time". A counterexample in `ℝ³`:

- Take `C = {x² + y² ≥ z²}`. It is a cone of rank 2 and the closure of its interior. Its complementary cone `{x² + y² ≤ z²}` is 1-solid, by the `z`-axis.
- Take `F = A = diag(1, 1, −1)`. It is `C¹`, and it is `C`-cooperative because `e^(At) (C \ {0}) ⊆ interior C` for `t > 0` (the Check of 2.1).
- The solution `γ t = (e^t, 0, 0)` has velocity `(e^t, 0, 0) ∈ C`. Its ω-limit set is empty, hence compact and free of equilibria, and it is not a periodic orbit.

5.2 and `exists_periodic_of_isCooperativeOn` both assume the ω-limit set nonempty. The repair is to write "a solution with nonempty compact ω-limit set free of equilibria".

## C01 — The remark in step 2 of the route of 3.3 calls the source's Lemma 4.6 false, but in the setting of 3.3 the added hypothesis is automatic

Lines 403–406 say that Feng–Wang–Wu's second assertion "is false without" `b₂ ∉ O(b₁)`. Under the standing hypothesis of 3.3 that `x` is pseudo-ordered, 3.2 orders `Ō(b₁)`. So `b₂ ∈ O(b₁)` would give `b₁ ∼ b₂`, against the first assertion. The lemma fails only when `x` is not pseudo-ordered. One instance is the unordered periodic circle of the Check of 3.1, with `a₁ = (0, 1)`, `a₂ = (0, −1)` and `tₖ = 2πk`. What the source's proof actually omits is a check that `ψ (±G) b₁ ≠ b₂` before Remark 3.2 is applied. Suggested wording: "The second assertion uses `b₂ ∉ O(b₁)`, which follows from the first assertion and 3.2; the source applies Remark 3.2 to `ψ (±G) b₁` and `b₂` without noting that they differ."

## C02 — A Check of 3.3 places the limit cycle of the Check of 5.1 in "the plane z = 0"

Line 461. The field of 5.1 lives on `ℂ × ℝ` with coordinates `(z, w)`, and there `z = 0` is the `w`-axis. The limit cycle lies in the plane `w = 0`, as 5.1 says.

## C03 — 4.2 calls the λ-independent pointwise condition "R. A. Smith's condition when λ > 0"

Lines 551–553. Feng–Wang–Wu, Remark 6.2(i) (p. 19), give Smith's condition as the integral inequality `B(x − y, F x − F y + λ (x − y)) ≤ −ε ‖x − y‖²` with `λ, ε > 0`, and 5.2 states it correctly in that form. A strict pointwise inequality gives no uniform `ε` on a non-compact `S`, so the two conditions are not the same. Suggested wording: "…this is the hypothesis of the second bullet; R. A. Smith's condition is the stronger uniform integral form recorded in 5.2."

## C04 — The summary's first headline drops the standing hypothesis 0 ∈ C

Line 20 takes `C` to be "a closed symmetric set". The Conventions (line 83) and every Lean statement of Layers 2–3 also assume `0 ∈ C`, and "ordered" needs it: a nonempty set can be ordered only if `0 ∈ C`. Write "a closed symmetric set containing 0".

## C05 — The pull-request description's statement of the main theorem omits "pseudo-ordered", and two layer bullets do not match the head

- The first paragraph says that "an ω-limit set of a bounded forward orbit that contains no equilibrium is a periodic orbit". Without "pseudo-ordered" this is false. In the README's own example in 4.2, `F (u, v) = (α u, G v)`, the subspace `u = 0` carries the flow of an arbitrary globally Lipschitz `G`. Take `G` on `ℝ³` with an invariant torus carrying an irrational flow: its ω-limit sets contain no equilibrium and are not periodic orbits. Suggested text: "…an ω-limit set of a bounded pseudo-ordered forward orbit that contains no equilibrium is a periodic orbit".
- The Layer 3 bullet's "injectivity of a projection onto a `k`-dimensional subspace on a limit set without ordered pairs" is wrong. In the head the projection is injective on ordered sets, and that is stated in 1.2 and 4.3, not in Layer 3. Suggested text: "Layer 3, the order structure of limit sets: non-wandering points, ordered orbit closures (Theorem A) and the trichotomy (Theorem B)".
- The Layer 4 bullet should also name 4.1, the semiflow on an orbit closure, and 4.3, the reduction of a compact ordered invariant set to a flow on a `k`-dimensional space.

## N01 — None of the 22 theorem names of Suggested.lean, nor `IsCooperativeOn` or `IsOrderedWrt`, appears in the README

The docstrings carry section numbers, so a statement can be matched to its section. But a reader who searches the README for a Lean name finds nothing. Name each theorem where its statement is, for example `exists_periodic_isIntegralCurve_range_eq` in 5.1 and `IsCooperativeOn` at the definition of cooperativity in 4.2.

## Questions for the author

- Feng–Wang–Wu, Remark 6.2(iii), refer to Sánchez's pointwise condition as (7) of his Proposition 7, but 4.2 cites "Sánchez's condition (8), p. 1989". Which numbering is right? Sánchez's text is paywalled and I could not check it.
- 5.2 says that Sánchez's Proposition 3 (p. 1984) needs `H ∩ C = {0}`, which his hypotheses do not give. Do his Definitions 1–2 (p. 1980) contain anything that would exclude the `ℝ⁴` cubic cone of the Check of 1.2, such as a different notion of solidity or a condition on the boundary of the cone? I verified the counterexample itself (rank 2; 2-solid with 2-solid complementary cone; every plane meets `{f = 0}`), but not Sánchez's definitions.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `IsConeOfRank` (Def 2.1 FWW) | axes of ℝ²; upper half plane; `{x²+y²≥z²}`; `{0}`; `E` | `(1,0)−(0,1)=(1,−1)` off axes; `−1·(0,1)` leaves half plane; plane `z=0` ⊄ `{x²+y²≤z²}` | holds; rank-0 ↔ `{0}` ✓ |
| 1.2 solid/complemented; `isComplementedOfRank_of_closure_interior_eq` | `k=n`; `k=0`; ℝ⁴ cubic cone | `k=n`: `closure ∅=∅`, 0-solid, `H=⊥`; `k=0`: `closure(int{0})=∅≠{0}`; cubic: `closure(int C)={Q≤0}≠C` | consistent; `int(closure Cᶜ)=(closure int C)ᶜ` |
| 1.2 projection bound | `{x²+y²≥z²}`, vertical `Θ` | `‖Θv‖²=x²+y² ≥ ‖v‖²/2`, equality on `x²+y²=z²` | `m=1/√2` ✓ |
| 1.2 corank one; `isCompl_of_subset…` | `dim E=k+1`; infinite-dim `E` | line through `v∉C` meets `C` in `0`; `W→E/H` injective, equal dims ⇒ onto | both true |
| 1.3 `isConeOfRank_union_neg` | `K=ℝ²₊`; half plane; `E=ℝ, K=[0,∞)` | antidiagonal meets `K∪−K` in `0`; half plane gives `ℝ²` (rank 2); `int(ℝ)∋0` | salience needed, `\{0}` needed ✓ |
| 1.3 quadratic cones | `Q=xy`; `k=0`; `H=⊥` | antidiagonal `Q=−t²`, diagonal `t²`; `k=0` gives `{0}`; `H=⊥`: `int=E∋0`, `Q 0=0` | ✓; equality only for `H≠⊥` ✓ |
| 2.1 monotone/strongly monotone | `diag(1,1,−1)` on `{x²+y²≥z²}`; identity flow | `e^{2t}(x²+y²) > x²+y² ≥ z² ≥ e^{−2t}z²`; identity ⇒ `C∖0` clopen in `E∖0` | ✓ |
| 2.2 pseudo-ordered, Theorem D | `(1,0,0)`, `(0,0,z)`; eventually periodic case | `(e^t−1)²≥0`; `0≥d²` false; equal times ⇒ ω(x) inside unordered orbit | ✓; fills source gap |
| 3.1 Prop 3.1 | `(u,iv)` on ℂ², `x=(0,1)`; periodic-case set `A` | orbit differences `(0,d)`, `0≥‖d‖` false; `A` invariant under `±` periods | `x≠φTx` needed ✓ |
| 3.2 Theorem A | route vs FWW p. 9; ψ-form probe | FWW `T=t₁−t₂<0`, README `t₂−t₁`; probe elaborates | true; statable (R01) |
| 3.3 trichotomy, corollary | single equilibrium; rotation about `x`-axis | (1),(2) both hold; `(0,½,−√3/2)`: `¼≥¾` false | ✓; `b₂∉O(b₁)` automatic (C01) |
| 4.1 `IsStronglyMonotoneOn` | `S={p}`, `F p=0`; `int C=∅`; linear `F` | `u0=v0` vacuous; no related distinct pair survives; equals `e^{At}(C∖0)⊆int C` | ✓ |
| 4.2 criteria | `diag(1,1,−1)`, `Q=z²−x²−y²`; Sánchez example | `−(1+λ)(dx²+dy²)−(1−λ)dz²<0` for `|λ|<1`; `(L+λ)‖dv‖²−(α+λ)‖du‖²<0`, `−α<λ<−L` | ✓; FWW `λP` should be `2λP` |
| 4.2 `isCooperativeOn_of_polar_neg` | `Q(w0)=0` and `<0` | `a'=2B(w,Aw)<0` at `a=0`; `w≠0` by linear uniqueness; first-hitting argument | true |
| 4.3 `exists_lipschitzWith_projection_conj` | `dim W<k`; `k=n`; `(fz,−μw)` | smaller `W` forces `W₀∩H≠0`; `Θ=id`; `Ĝ=f` on `w=0` | true; `dim W=k` forced |
| 5.1 headline | plane, `C=E`; ℝ³, `C=E`; `int C=∅` | `H=⊥`, planar PB 5.5; rank 3 excluded; vacuous | ✓; step 4: `Θ(γs)=Θw ⇒ γs−w∈H∩C={0}` |
| 5.2 `exists_periodic_of_isCooperativeOn` | `n=2`; `F(γτ)=0` | `C=E`, `closure ∅` 0-solid; constant tail ⇒ `Ω={γτ}` a zero | ✓ |
| Summary Sánchez form | `A=diag(1,1,−1)`, `γ=(e^t,0,0)` | velocity in `C`; `Ω=∅` compact, no zeros; not periodic | false as written (R02) |
| 5.2 `omegaLimit_eq_orbit` | linear diag flow | bounded orbits on `z`-axis, not pseudo-ordered | vacuous there, consistent |
| 5.2 `exists_periodic_of_polar_neg` | `((i+(1−r)/(1+r²))z, −μw)` | `B ≤ (L−λ)‖dz‖²+(λ−μ)dw²<0`, `L<λ<μ`; Ω unit circle `w=0` | ✓ |
| PR description main sentence | `(αu, Gv)`, `G` with irrational torus | bounded, no equilibria, ω = torus | false without "pseudo-ordered" (C05) |

- Source locators checked against the text: 24, in FengWangWu2017 (arXiv:1603.05129v1, the only version): Definitions 2.1–2.3, §2 p. 5, Remark 3.2, Proposition 3.1, Theorems A–D, Lemmas 4.1, 4.2, 4.3(ii), 4.6, 4.7, Propositions 4.4, 4.5, 4.8, Theorem 5.1, Remark 5.2, §6, Proposition 6.1, Remark 6.2.
- Library declarations opened at the pins (18): `Submodule.projectionOnto` (LinearAlgebra/Projection.lean:125), `convexHull_eq_union` (Analysis/Convex/Caratheodory.lean:106), `geometric_hahn_banach_point_closed` (Analysis/LocallyConvex/Separation.lean:223), `ODE_solution_unique_of_mem_Icc_left` (Analysis/ODE/ExistUnique.lean:209), `LipschitzOnWith.extend_finite_dimension` (Analysis/Normed/Module/FiniteDimension.lean:208), `IsCompact.exists_isMinOn`, `IsCompact.elim_finite_subcover`, `Submodule.finrank_sup_add_finrank_inf_eq` (LinearAlgebra/FiniteDimensional/Lemmas.lean:53), `Flow.restrict`, `Flow.restrictNonneg`, `Flow.orbit`, `Flow.forwardOrbit` (Dynamics/Flow.lean:178–244), `ConvexCone.Pointed`/`Salient` (Geometry/Convex/Cone/Basic.lean:277, 298), `QuadraticMap.polar`, `IsIntegralCurveOn` (Analysis/ODE/Basic.lean:44); Tau Ceti `TauCeti.flowOfLipschitz` (Dynamics/Flow/OfLipschitz.lean:59, needs `CompleteSpace`), `TauCeti.eq_flowOfLipschitz` (:106), `TauCeti.hasDerivAt_flowOfLipschitz` (:96).
- Cross-roadmap citations resolved: PoincareBendixson 1.1, 1.2, 2.1, 2.3, 3.1, 5.3, 5.5 at its open head; each says what is cited.
- Dependency check: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no change outside the folder.
- Automatic checks: all passed. Elaboration with `lake env lean`: only `sorry` warnings (22 theorems). The elaborated types were compared with the README. The four definitions that lose `[NormedSpace ℝ E]` use only subtraction and interior, so nothing is lost.
- Probes: the ψ-form Theorems A and B elaborate. The one-tactic probes (`simp`, `exact?`) close no declaration from the library; `exact?` finds only the sorried declarations themselves.
- Bibliographic data checked on Crossref: Sánchez, J. Differential Equations 246(5) (2009) 1978–1990; Feng–Wang–Wu, SIAM J. Math. Anal. 49(1) (2017) 142–161.
- Ownership: searched all open heads and main for cones of rank k, strongly monotone/monotone semiflows, cooperative systems, Kamke/Hirsch, pseudo-ordered and Poincaré–Bendixson. Only PoincareBendixson shares objects.

Overlap check: read PoincareBendixson, LyapunovStabilityOfODEs, EvolutionaryGameTheory, KreinRutmanAndPositiveOperators. Shared: limit sets and chain transitivity of semiflows, solutions confined to a compact set, and the planar theorems, all owned by PoincareBendixson and cited here. Generalized Krein–Rutman theory for rank-k cones is excluded here, and KreinRutmanAndPositiveOperators owns only convex cones. Nothing else is shared.

Source independence: 10 passages compared with 1 source (definitions of 1.1 and 2.1, the relation of the Conventions, the routes of 3.1, 3.2, 3.3 steps 2 and 6 and 4.2, the 5.1 docstring, the scope paragraph). The only shared runs are forced formulas and a definition of at most 6 words (FengWangWu2017 lines 26–27). Largest share FengWangWu2017, 24 of about 40 locators. Contents compared with FengWangWu2017: independent. Layers 1–2 add the roadmap's own convex-cone and quadratic families; Theorem D sits in Layer 2; Layer 4 (FWW §6, Sánchez, and the reduction from FWW §4's proof) precedes Layer 5 (FWW §5); the order 3.1 → 3.2 → 3.3 is forced by their Needs lines. Sánchez 2009 (15 locators) was not readable.

Research link: Layer 5's headline is Theorem C of Feng–Wang–Wu (SIAM J. Math. Anal. 2017), stated for vector fields. It extends Sánchez's Poincaré–Bendixson theorem for cones of rank 2 (J. Differential Equations 2009) and R. A. Smith's theorem (1980, 1987). The line of research continues in Feng–Wang–Wu 2019 and Niu–Xie 2021, which are in the README References. Rests on the README and FengWangWu2017 §1, §6.

## Not verifiable

- Sánchez 2009, J. Differential Equations 246, 1978–1990: Elsevier, paywalled per the sources service (uncertified). Definitions 1–6, Propositions 1, 2, 3, 7, Theorem 1, §3, conditions (8)–(9) and the example on p. 1989 were not checked against the text.
- Hirsch–Smith, Theorem 3.17: cited only as the reference in Feng–Wang–Wu's proof of Theorem B; I checked that they cite it there, but did not read the text.
- R. A. Smith 1980, 1987; Krasnosel'skij–Lifshits–Sobolev; Fusco–Oliva; H. L. Smith 1995: no statement of the README rests on their text; not read.
- Feng–Wang–Wu 2019, Niu–Xie, Weiss–Margaliot: listed in References with locators, but no statement cites them; not read.

## Source issues

- **Misprint** in FengWangWu2017 at the proof of Theorem A, p. 9: the source sets the return time to t₁ − t₂, which is negative since t₂ > t₁; it should be t₂ − t₁; affects nothing.
- **Gap** in FengWangWu2017 at the proof of Theorem D, p. 16: the contradiction is drawn from two later orbit points being related without checking that they differ; the equal case (an eventually periodic orbit) needs its own argument; affects the proof.
- **Gap** in FengWangWu2017 at the proof of Lemma 4.6, pp. 13–14: Remark 3.2 is applied to the time-Γ image of b₁ and b₂ without showing that they differ; this follows from Theorem A and the unrelatedness of b₁ and b₂; affects the proof.
- **Misprint** in FengWangWu2017 at Proposition 6.1, p. 18: the strict quadratic inequality is required for all x, y ∈ S, which fails at x = y; it should be required for x ≠ y; affects a stated result.
- **Misprint** in FengWangWu2017 at the proof of Proposition 6.1, p. 19: the displayed derivative is taken of V plus 2λV; it should be the derivative of V plus 2λV, i.e. e^(−2λt) times the derivative of e^(2λt)V; affects nothing.
- **Gap** in FengWangWu2017 at the proof of Proposition 6.1, p. 19: strict decrease of e^(2λt)V along the difference uses that the two solutions never meet, which is not shown; affects the proof.
- **Misprint** in FengWangWu2017 at Remark 5.2, p. 17: says any two points of ω(x) have difference interior to C; it should say any two distinct points; affects nothing.
- **Misprint** in FengWangWu2017 at Remark 6.2(iii), p. 19: the matrix condition has coefficient λ on P; for the stated inequality it should be 2λ; affects nothing.
- **Misprint** in FengWangWu2017 at reference [29], p. 21: gives Sánchez's paper as J. Differential Equations 216 (2009), 1170–1190; it is volume 246 (2009), 1978–1990; affects nothing.

## For the human reviewers

- Sánchez 2009 (about 15 of 40 locators, second only to Feng–Wang–Wu) could not be read legally: the sources service found only a paywalled page. Its locators, and the claim in README 5.2 of a gap in its Proposition 3, have not been checked against the text.
