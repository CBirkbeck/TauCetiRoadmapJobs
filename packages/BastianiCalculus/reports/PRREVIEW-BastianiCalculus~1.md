# Review of BastianiCalculus (pull request #8212 at b9e7456)
**Verdict:** needs changes

**Summary.** Changes are needed: the local infinite-product theorem is false, several criteria omit necessary hypotheses, and the smooth exponential law exceeds its cited source. The report also identifies two errors in the ℓ² example, an existing Mathlib result presented as new work, omitted headline signatures, and acceptance-file and ownership defects. There are three small corrections and two format notes. Some primary texts remain unavailable for human verification; the Lean elaboration and dependency checks pass.

## R01 (P1) — Componentwise smoothness at a point does not imply smoothness into an infinite product.

The product criterion in `TauCetiRoadmap/BastianiCalculus/README.md`, §3.4, lines 563–566, and `TauCetiRoadmap/BastianiCalculus/Suggested.lean`, line 468, cannot be proved with these quantifiers. Put `a_j = 1/(j+1)` and `f(x)_j = |x-a_j|`, with source ℝ, target ℝ^ℕ, `s = univ`, and base point zero. Every coordinate is affine on a neighbourhood of zero, hence individually `C^∞` there. Every common neighbourhood contains some `a_j`; its j-th coordinate has left and right derivatives −1 and 1 at that point. Thus no Taylor series of order one exists on a common neighbourhood, as `LC.ContDiffWithinAt` requires.

GN26, Lemmas 1.3.3 (p. 38) and 1.4.6 (pp. 52–53), concern component maps on a common domain, not independently shrinking germs. Keep arbitrary products for the global/common-domain statement, and use a finite index type for this local equivalence. Include the accumulating-corners example as its negative control.

## R02 (P2) — The partial-differential criterion needs continuity of the function at the boundary.

In `TauCetiRoadmap/BastianiCalculus/README.md`, §3.4, lines 574–577, existence and continuous extension of the interior partial differentials do not determine the boundary values of `f`. On `[0,∞)²`, set `f(0,0)=1` and `f=0` elsewhere. Both partial differentials on the interior are zero and extend by zero, but `f(1/n,1/n)=0` does not tend to `f(0,0)=1`. The left side of the claimed equivalence is false and the right side true.

Assume `ContinuousOn f (s ×ˢ t)`. GN26, Proposition 1.4.11 (p. 55), explicitly makes this assumption; Proposition 1.2.8 (p. 32) does too.

## R03 (P2) — Uniform contraction alone gives neither continuous parameter dependence nor a fixed point on an empty domain.

The first bullet of §6.1 in `TauCetiRoadmap/BastianiCalculus/README.md`, lines 772–778, asserts continuous dependence without assuming continuity of `f`. Take `P=U=ℝ` and `f(p,y)=0` for `p<0`, `f(p,y)=1` otherwise. Every fibre has contraction constant zero, while its fixed point is the discontinuous step function. Also, the stated conditions allow `U=∅`, which is closed and convex with dense interior, but has no fixed point.

Require `U.Nonempty` and continuity of `f` on `P ×ˢ U` for the continuity conclusion. GN26, Proposition 2.3.26(a), p. 163, includes both conditions. The stronger differentiability assumptions can supply continuity in the subsequent clauses.

## R04 (P2) — The complex-linearity criterion is false at order zero.

The equivalence in `TauCetiRoadmap/BastianiCalculus/README.md`, §3.5, lines 595–598, allows `n=0`. Complex conjugation on ℂ is continuous, so its left side holds. Its real differential is conjugation, and `D(i)=-i` whereas `i D(1)=i`; the complex-linearity condition on the right fails.

Require `1 ≤ n` and quantify the differential condition over `x ∈ s`. GN26, Lemma 1.4.17, p. 58, uses positive orders and points of the domain. At order zero, both notions simply mean continuity.

## R05 (P2) — The difference-quotient domain need not be locally convex.

The assertion in `TauCetiRoadmap/BastianiCalculus/README.md`, §3.2, lines 516–517, invalidates the stated route to the higher-order non-open-domain characterization. For `s=[0,∞)`, its difference-quotient domain is `D={(x,v,t): x≥0, x+tv≥0}`. Every relative neighbourhood of `(0,0,0)` contains `A=(0,ε,0)` and `B=(0,0,-ε)` for sufficiently small positive ε. Their midpoint has `x+tv=-ε²/4<0`, so no such neighbourhood is convex.

Remove the assertion about local convexity of `s^[1]`. State the higher-order equivalence first on open domains, where `s^[1]` is open. Any further non-open version needs its own valid domain hypotheses and justification; GN26, Lemma 1.4.9, pp. 54–55, supplies the continuous first-order extension, not the local-convexity assertion.

## R06 (P2) — Smoothness does not remove the hypotheses from the cited exponential law.

In `TauCetiRoadmap/BastianiCalculus/README.md`, §5.5, line 754, “for `k = ℓ = ∞` always” claims an isomorphism beyond the cited theorem. GN26, Corollary 1.7.35, p. 111, gives an unconditional topological embedding, but requires either local compactness of `t` or the specified `k_ℝ` condition for an isomorphism. Passing to infinite differentiability does not discharge that condition in the source.

Retain local compactness for the smooth isomorphism too. Alternatively, state and supply the source's `k_ℝ` version, adjusting the scope exclusion at line 1008. The unconditional embedding can stay.

## R07 (P2) — Two ordered-interval hypotheses become vacuous when the endpoints are reversed.

The first FTC bullet in `TauCetiRoadmap/BastianiCalculus/README.md`, §1.2, lines 269–271, omits `a≤b` while using `Icc a b`. Take `a=1`, `b=0`, `γ(t)=t`, and the proposed derivative `γ'(t)=0`. Its hypotheses hold on the empty interval, but the asserted integral is zero and the asserted endpoint difference is −1. The Lean theorem at line 139 already includes `hab : a ≤ b`.

The same issue affects the uniform-limit bullet in §1.1, lines 247–249: with these endpoints, `γ_n(t)=n` converges uniformly to zero on the empty `[a,b]`, but its oriented integrals are `-n` and do not converge. Add `a≤b` to these two statements, or use the unordered interval throughout their hypotheses.

## R08 (P2) — The displayed ℓ² differential is wrong in coordinate zero.

In the Check of §4.1, `TauCetiRoadmap/BastianiCalculus/README.md`, lines 627–630, coordinates are indexed by ℕ. For `k=j=1`, the zeroth coordinate of the displayed map is identically zero: `0⁻¹ sin(0·x₀)=0`. Its derivative on `e₀` is therefore zero. The displayed differential instead gives `0⁰ sin'(0)=1` in that coordinate.

Either index the example by positive integers or replace every frequency `n` by `n+1`, including the test point and derivative formulas. This preserves the intended counterexample without invoking division by zero.

## R09 (P2) — The overview's ℓ² counterexample needs a positive finite order.

The headline in `TauCetiRoadmap/BastianiCalculus/README.md`, line 30, says the displayed map is not Fréchet `C^k` without restricting `k`, although the conventions allow zero. At `k=0`, the coordinatewise sine map is 1-Lipschitz, since `|sin a-sin b|≤|a-b|`, and hence is Fréchet `C^0`. Both notions of order zero hold.

Say “for every finite integer `k≥1`,” as the Check in §4.1 and `exists_lcContDiff_not_contDiff` already do.

## R10 (P2) — The convexity comparison is already a pinned Mathlib theorem.

The target at `TauCetiRoadmap/BastianiCalculus/README.md`, §0.1, lines 149–152, and `TauCetiRoadmap/BastianiCalculus/Suggested.lean`, line 48, duplicates `convex_RCLike_iff_convex_real` in `Mathlib/Analysis/RCLike/Lemmas.lean`, line 20. The library statement has the same scalar-tower assumptions and conclusion, and even allows `AddCommMonoid` rather than `AddCommGroup`. Replacing the admitted proof with `exact convex_RCLike_iff_convex_real` elaborates.

Cite that declaration in the supplier contracts and use it for §0.1's remaining comparisons; remove this new target and its admitted restatement. The separating-dual wrapper has a different interface and is not this duplication.

## R11 (P2) — The parameter-dependent and integral headline theorems are statable but absent from the acceptance file.

The module docstring of `TauCetiRoadmap/BastianiCalculus/Suggested.lean`, lines 25–28, excludes §5.3 and the parameter theorems of §6.1 without identifying a missing carrier. Their objects already exist in the file: `LC.ContDiffOn`, `LC.iteratedFDerivWithin`, weak integrals, neighbourhoods, and continuous linear equivalences. Both an implicit-function signature with a locally convex parameter space and a differentiation-under-the-integral signature elaborated against these definitions and the pins.

For example, under the real locally convex hypotheses on `E`, Banach hypotheses on `F`, and `k : ℕ∞`, this signature elaborates:

```lean
theorem implicit_probe (hk : 2 ≤ k) {U : Set E} {V : Set F}
    (hU : IsLocallyConvexSet ℝ U) (hd : U ⊆ closure (interior U)) (hV : IsOpen V)
    {f : E × F → F} (hf : LC.ContDiffOn ℝ k f (U ×ˢ V)) {x₀ : E} {y₀ : F}
    (hx : x₀ ∈ U) (hy : y₀ ∈ V) (hz : f (x₀, y₀) = 0) (e : F ≃L[ℝ] F)
    (he : LC.fderivWithin ℝ (fun y => f (x₀, y)) V y₀ = (e : F →L[ℝ] F)) :
    ∃ U₀ ∈ 𝓝[U] x₀, ∃ V₀ ∈ 𝓝 y₀, U₀ ⊆ U ∧ V₀ ⊆ V ∧
      ∃ g : E → F, LC.ContDiffOn ℝ k g U₀ ∧ MapsTo g U₀ V₀ ∧
        ∀ x ∈ U₀, ∀ y ∈ V₀, f (x, y) = 0 ↔ y = g x := by
  sorry
```

State the missing headline theorems at the README's real/complex generality. For the exponential law, whose function-space topology is substantial new construction, the docstring should identify that missing carrier rather than merely list an omitted section.

## R12 (P2) — The acceptance file contains a forbidden option override.

`TauCetiRoadmap/BastianiCalculus/Suggested.lean`, line 637, wraps the right-shift theorem in `set_option linter.concreteInstances false in`. Acceptance statements must elaborate under the default options; this rule also covers linter overrides. Remove it and, if necessary, restate the topology-parametric theorem using an abstract carrier identified with the finitely supported sequences. Keep the theorem's generality.

## R13 (P2) — Admitted construction laws occur inside definitions and instances.

The acceptance file puts unfinished construction obligations inside `def` and `instance` bodies, rather than reserving admissions for theorem statements. In `TauCetiRoadmap/BastianiCalculus/Suggested.lean`, these are the Mackey-completeness instance at line 164, model product at 699, normed-model conversion at 716, model equivalence at 729, pregroupoid at 747, and restriction instance at 758. In particular, the groupoid used by subsequent headline statements depends on the admitted pregroupoid laws.

The underlying maps and the groupoid property are explicit: this is not an accusation that arbitrary maps have been invented. Nevertheless, the rule excludes admissions in these bodies. Give the retained constructions complete bodies; express any unproved mathematical laws as theorem targets, and use those named laws in the constructions. Proposition-valued instance targets can likewise be stated as theorems.

## R14 (P2) — The text assigns downstream ownership to a roadmap that is not present.

`TauCetiRoadmap/BastianiCalculus/README.md`, lines 975–980 and 999–1000, says LocallyConvexManifolds defines the manifold predicates and owns the ensuing bundles, forms, Lie groups and mapping manifolds. No roadmap of that name was found on main, in the indexed open roadmap heads, or among the board packages; the roadmap lookup also returns no such roadmap. Thus those sentences present planned work as an existing owner.

Describe LocallyConvexManifolds as a planned continuation outside this roadmap, and retain the concrete list of interfaces it would consume from §§7.1–7.3. Apply the same qualification in the opening overview and pull-request description. No new supplier dependency is needed.

## C01 — Several integration locators point to different statements.

In `TauCetiRoadmap/BastianiCalculus/README.md`, line 238, continuous-linear-map compatibility is GN26, Exercise 1.1.3(a), p. 27, not Lemma 1.1.4, which concerns derivatives. At lines 239–240, the convex-hull inclusion is Exercise 1.1.3(d), p. 28; keep Lemma 1.1.9, p. 22, for the seminorm estimate. In §1.2 the two FTC locators are interchanged: integration of a derivative is Proposition 1.1.5, p. 21; differentiation of the primitive is Proposition 1.1.12, p. 24. Swap them also in the Lean docstrings at lines 137 and 146.

## C02 — The sequential-completeness wrapper is an immediate library application.

`SequentiallyCompleteSpace.completeSpace` in `TauCetiRoadmap/BastianiCalculus/Suggested.lean`, line 93, closes with `exact UniformSpace.complete_of_cauchySeq_tendsto SequentiallyCompleteSpace.cauchySeq_tendsto`; this was elaborated. Its README item already names that library theorem. Mark the wrapper as a sanity check or keep the comparison as a README Check rather than an admitted headline target.

## C03 — The opening overstates Mathlib's restriction to normed spaces.

The description says “Mathlib's calculus stops at normed spaces”; `TauCetiRoadmap/BastianiCalculus/README.md`, line 3, makes the same general claim. The pinned `Mathlib/Analysis/Calculus/FDeriv/Defs.lean`, line 122, defines `HasFDerivAt` for topological vector spaces, as the roadmap itself acknowledges at lines 42–43. Say that Mathlib's higher `ContDiff` calculus uses normed spaces. The title and description otherwise correctly identify this as a new roadmap and describe its stronger within-set chart property.

## N01 — Replace pull-request history with stable references.

In `TauCetiRoadmap/BastianiCalculus/README.md`, lines 135–138 and 1028, use module or repository references in place of pull-request numbers and merge history; retain the attribution to the external library and Lean Pool.

## N02 — Distinguish proposed API names from declarations in the acceptance file.

Names such as `LC.contDiffGroupoid_prod` and `LC.contDiffWithinAt_prod_iff` in `TauCetiRoadmap/BastianiCalculus/README.md`, lines 906 and 563, are not declared in `Suggested.lean`. State these API targets in prose or identify their names explicitly as proposals; do not add padding declarations to satisfy the names.

## Verified sound

The following computations include negative controls; a row marked with a finding is evidence of failure, not a certification of that target. Scalars are real unless specified. “Both” in a value cell reports the two sides of the indicated equivalence or comparison.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §0.1 convexity comparison | Unit disk; circle in ℂ | Midpoint of 1 and −1 is 0: disk contains it, circle does not; real and complex-order tests agree | Comparison true; duplicate | R10 |
| §0.1 separation | Usual ℝ; indiscrete ℝ | Identity functional sends 1 to 1; indiscrete case only continuous linear functional is 0 | Hausdorffness matters | None |
| §0.2 locally convex subset | Complement of open third quadrant | Two permitted points have midpoint `(−ε/2,−ε/2)`, excluded | Definition separates wrong model | None |
| §0.2 dense interior and feasible span | Half-line at 0; horizontal segment | Feasible spans are ℝ and `ℝ×{0}` respectively; interiors nonempty and empty | Required distinction holds | None |
| §0.2 permanence | Two half-lines; intersection with `(−1,1)` | Product is quadrant; intersection is `[0,1)`; both locally convex with dense interior | Consistent | None |
| §0.3 sequential completeness | Partial sums of `2⁻ⁿeₙ` in c₀₀ | Tail norm tends to 0; coordinatewise limit has infinitely many nonzero coordinates | Cauchy, no limit in c₀₀ | None |
| §0.3 countable-uniformity comparison | ℝ; new class wrapper | Both completeness properties hold; exact library application closes wrapper | Padding only | C02 |
| §1.1 weak integral definition and uniqueness | `γ(t)=2`, interval `[0,3]` | `φ(6)=6φ(1)=∫φ(2)`; wrong value 0 fails identity functional | Normalization correct | None |
| §1.1 linearity, reversal, additivity | Constants 2 and 3; endpoints 0,1,3 | Integrals 6 and 9; sum 15; reversal −6; split `2+4=6` | Consistent | C01 locators |
| §1.1 linear maps and seminorm bound | `T(z)=3z`, constant 2 on `[0,3]` | `T(6)=18=∫6`; `abs(6)=3·2` | Consistent | C01 locators |
| §1.1 failure of existence | Disjoint bump curve in c₀₀ | Integral coordinates `1,1/8,1/64,…`; no finitely supported vector has them | Genuine nonexistence | None |
| §1.1 completion and parameter continuity | `γ_p(t)=p`, `[0,1]` | Integral `p`; bump coordinates instead converge to `(8⁻ⁿ)` in c₀ | Consistent | None |
| §1.1 uniform limits | `a=1,b=0,γ_n=n,γ=0` | Empty-domain uniform condition true; integrals `−n` diverge | False as written | R07 |
| §1.2 FTC | `γ=t²`, `[0,1]`; reversed empty interval | `∫2t=1=1−0`; reversed witness `∫0=0≠−1` | Missing ordering hypothesis | R07 |
| §1.2 primitive derivative | Constant curve 2 | Primitive `2(t−a)`; derivative `2=γ(t)` | Consistent | C01 locator |
| §1.3 Lipschitz criterion | `γ=t²`, `[0,1]` | Secant slope `s+t≤2`; seminorm Lipschitz constant 2 | Consistent | None |
| §1.3 Mackey counterexample | Bump curve in c₀₀ | Slope bound `8⁻ⁿ4ⁿ⁺¹‖β'‖∞=4·2⁻ⁿ‖β'‖∞`; integral still infinite support | Incomplete example valid | None |
| §1.3 Banach-disk characterization | ℝ with disk `[−1,1]` | Minkowski gauge `abs`; bounded `[-R,R]` lies in complete normed disk | Sample agrees; KM97 text unavailable | None |
| §2.1 directional derivative | `xy²/(x²+y²)` at 0 | Directions `(1,0),(0,1)` give 0,0; `(1,1)` gives 1/2 | Directional derivatives not additive | None |
| §2.1 normed comparison | `f=x²,x=1,v=2` | Both line-derivative predicates give 4; definitions coincide | Native specialization | None |
| §2.2 series definition | `f=x²` | `p₀=x²,p₁(v)=2xv,p₂(v,w)=2vw,p₃=0` | Derivative recursion correct | None |
| §2.2 order zero and locality | `abs`; restriction to a singleton | Order-zero continuity true; every order within singleton true with higher terms 0 | Degenerate cases intended | None |
| §2.2 boundary regularity | `sqrt` on `[0,∞)` | Difference quotient at 0 is `1/sqrt(t)→∞`; no finite first derivative | Interior smoothness insufficient | None |
| §2.2 restriction and congruence | `x²` near 0, altered outside `[−1,1]` | Local series remains `x²,2x,2,0`; restriction keeps it | Consistent | None |
| §2.3 uniqueness | Horizontal segment; half-line | Vertical coefficient arbitrary on segment; right derivative of `x²` at 0 is forced to 0 | Dense interior needed | None |
| §2.3 canonical iterates | `x²` at 1 | Orders 0,1,2,3 evaluated on ones: `1,2,2,0` | Recursion and factorial convention agree | None |
| §2.4 Fréchet-to-Bastiani comparison | `x²` on ℝ and `[0,∞)` | Same Taylor terms `x²,2x,2`; same continuous joint evaluations | Consistent | None |
| §2.4 curve comparison | `γ=t²` on `[0,1]` | `Dγ(t)(v)=2tv`; ordinary derivative `2t=Dγ(t)(1)` | Consistent | None |
| §3.1 mean value theorem | `x²`, endpoints 1,3 | Difference 8; integral `∫₀¹4(1+2t)dt=8` | Weak FTC normalization agrees | None |
| §3.1 linearity criterion | `xy²/(x²+y²)` | Direction values `0+0≠1/2`; joint continuity would force equality | Rejects directional-only model | None |
| §3.1 continuity requirement | `x³y/(x⁶+y²)` | All derivatives at origin 0; values on `y=x³` equal 1/2 | Discontinuous example rejected | None |
| §3.1 boundary extension and recursion | `x²` on half-line | Interior derivatives `2x,2` extend with values 0,2 at boundary | Includes zeroth-order continuity | None |
| §3.2 slope extension | `x²` | Quotient `2xv+tv²`; value at `t=0` is `2xv` | First-order formula agrees | None |
| §3.2 domain geometry | Half-line, points A and B of R05 | Endpoint constraints 0 and 0; midpoint constraint `−ε²/4` | Not locally convex | R05 |
| §3.3 chain rule | Diagonal followed by multiplication, at x=1 | Composite derivative 2; two partial contributions `1+1=2` | Formula agrees | None |
| §3.3 Faà di Bruno | `g=f=x²`, second derivative at 1 | Composite gives 12; partitions give `2·2²+2·2=12` | Coefficients agree | None |
| §3.4 finite products and sums | `(x²,3x)` | Differential `(2xv,3v)`; sum differential `(2x+3)v` | Common finite neighbourhood exists | None |
| §3.4 infinite product germs | `f_j=abs(x−1/(j+1))` | Every germ smooth at 0; common neighbourhood has slopes −1 and 1 at a corner | False local equivalence | R01 |
| §3.4 multilinear maps | Real multiplication at `(1,2)`, direction `(3,4)` | Derivative `3·2+1·4=10`; second derivative symmetric | Consistent | None |
| §3.4 partial differentials | Boundary-point spike on quadrant | Interior partials 0,0 extend; boundary value 1 versus approaching values 0 | Missing continuity | R02 |
| §3.5 subspace corestriction | `f(t)=(t²,0)` in ℝ² | Differential `(2tv,0)` lies in closed horizontal subspace; corestricted derivative `2tv` | Consistent | None |
| §3.5 complex scalars | Conjugation; `n=0` and `n=1` | Continuous at order 0; `D(i)=−i≠iD(1)` | Order-zero equivalence false | R04 |
| §4.1 smooth comparison | Polynomial `x²` | Both calculi give derivatives `2x,2,0`; both smooth | Consistent | None |
| §4.1 finite-order gap | Positive-frequency sine example | At `x_N=πe_N/(2N)`, kth derivative changes in norm by 1; `‖x_N‖→0` | Intended positive-index witness works | R08 indexing |
| §4.1 displayed derivative | `k=j=1,n=0,v=e₀` | Actual derivative coordinate 0; displayed coordinate 1 | False Check formula | R08 |
| Overview's finite-order gap | `k=0` | Sine is 1-Lipschitz; Bastiani and Fréchet `C⁰` both true | Order needs restriction | R09 |
| §4.1 L¹ counterexample | Spikes `γ=π1_A/2`, `η=1_A/μ(A)` | `‖γ‖₁→0`; `(Dsin(γ)−Dsin(0))η` has norm 1 | No operator-norm continuity | None |
| §4.2 finite-dimensional comparison | Scalar `x²`; zero-dimensional source | Both give `2x,2,0`; zero-dimensional maps constant and smooth | Consistent | None |
| §5.1 Schwarz | `x³y` at `(1,1)` | Hessian entries `6,3,3,0`; swapping arguments preserves value | Symmetry agrees | None |
| §5.2 Taylor remainder | `x²` at x=1, increment 2, k=2 | `9=1+4+∫₀¹8(1−t)dt=9`; second-form remainder 0 | Factorials and signs agree | None |
| §5.3 differentiation under integral | `exp(xt)`, interval `[0,1]` | `g(0)=1`; `g'(0)=∫₀¹t dt=1/2` | Statement and probe agree | R11 signature absent |
| §5.4 mixed orders | `abs(x)y` | All y-derivatives exist; x-slopes at `(0,1)` are −1 and 1 | `C^{0,∞}`, not `C^{1,0}` | None |
| §5.4 mixed-order comparisons | `f(x,y)=xy` | Mixed derivative `d₁d₂=1=d₂d₁`; total second derivative sums two cross terms | Order conventions agree | None |
| §5.5 compact-open topology | `f_n(x)=x/n` on compact K | Zeroth seminorm `sup_K abs(x)/n`; first `1/n`; higher 0 | Both compact-open descriptions converge | None |
| §5.5 exponential law, compact case | `f(x,t)=xt`, `t∈[0,1]` | Curry/uncurry both evaluate to `xt`; derivative in x is function `t↦t` | Supported conditional law | R06 unconditional clause |
| §5.5 smooth isomorphism hypotheses | GN26, Corollary 1.7.35 | Source: compactness or kℝ premise; roadmap: neither premise at ∞ | Unsupported stronger assertion | R06 |
| §6.1 fixed points | Parameter step, contraction constant 0 | Fixed points 0 for p<0, 1 otherwise; jump size 1 | Continuity false | R03 |
| §6.1 fixed-point existence | `U=∅`, `P=ℝ` | Domain conditions true; number of fixed points 0 | Nonemptiness missing | R03 |
| §6.1 inverse with parameters | `f(p,y)=y+p` | Fibre derivative 1; inverse `y=z−p`; both composites identity | Statement expressible at pins | R11 |
| §6.1 implicit function | `f(p,y)=y−p²` | `D_yf=1`; zero set exactly `y=p²`; parameter derivative `2p` | Statement expressible at pins | R11 |
| §6.1 invertibility control | `f=x³` at zero | Derivative 0; inverse quotient `h^(−2/3)` unbounded | Excludes singular derivative | None |
| §6.2 noninjectivity | `x_n=ε^(2⁻ⁿ)` | `x_n−x_(n+1)²=0`; `x≠0`; first finitely many coordinates tend to 0 | Failure on every neighbourhood | None |
| §6.2 left-shift ODE | Flat positive-side curve and zero curve | Both initial jets 0; derivative coordinate n equals coordinate n+1; positive-side zeroth coordinate >0 | Nonuniqueness witness works | None |
| §6.2 right-shift ODE | Initial `e₀` | Forced coordinates `1,t,t²/2,…`; infinitely many nonzero for t≠0 | No c₀₀-valued solution | None |
| §7.1 models and products | Identity, half-line, two half-lines | Ranges ℝ, `[0,∞)`, quadrant; interior nonempty; only first is boundaryless | Definitions distinguish models | R13 construction admissions |
| §7.1 normed conversion | Same half-line partial equivalence | Forward and inverse maps unchanged; both composites pointwise identity | Comparison carrier appropriate | R13 construction admissions |
| §7.2 groupoid at zero | Half-line square homeomorphism | Both map and inverse continuous; at order 1 inverse slope diverges | Order-zero and positive orders differ | None |
| §7.2 smooth groupoid | `x+x²` on half-line | Derivative `1+2x`; inverse derivative at 0 is 1 | Map and inverse smooth | R13 law admissions |
| §7.2 normed comparison | Identity model; polynomial diffeomorphism | Same coordinate representatives; smooth membership true in both groupoids | Correct comparison form | None |
| §7.3 chart property | `abs` to half-line within `[0,∞)` | Mathlib sees identity germ; any C¹ extension has derivative 1 and negative values to the left | Stronger property intentional | None |
| §7.3 invariance and neighbourhood comparison | Identity models; translations | Coordinate changes preserve derivative 1; a neighbourhood restriction keeps the same germ | Consistent | None |
| Acceptance definitions | Six admitted bodies | Explicit maps/property present; six bodies still contain `sorry` | Acceptance rule unmet | R13 |
| Acceptance options | Right-shift theorem | One `set_option` scope; required count zero | Acceptance rule unmet | R12 |
| Downstream ownership | LocallyConvexManifolds | Claimed owner: one; matching main/open/package roadmap: zero | Planned owner presented as existing | R14 |

- Source sample: all 15 requested targets examined; GN26's numbered results were read for the calculus targets, native Mathlib definitions for §§2.1 and 7.1–7.3; KM97's additional equivalence remains unverified.
- Pinned interfaces opened include 19 named declarations across Mathlib convexity, TVS derivatives, multilinear calculus, completeness, models/groupoids, chart invariance, and Tau Ceti local-convexity/separation/Whitney interfaces; decisive exact locations appear below and in the remarks.
- Signatures: `#check @name` elaborated for 101 actual named declarations; the apparent 102nd item was prose parsed as a declaration named `in`. The 18 suspected binder losses introduced no additional discrepancy: required theorem hypotheses remained present.
- Proof probes: all admitted theorems tried with `simp`, `rfl`, or `infer_instance`; exact-library probes settled the convexity duplicate and completeness wrapper; two omitted-headline signatures elaborated.
- Checks: original Lean elaboration exited successfully with only `sorry` warnings; dependency and section checks reported zero problems; no failed targeted build or supplier-gap check was reported. Real textual failures are addressed above.
- Ownership: both closest roadmaps read on main and at #6810; the Banach-disk supplier and direct-sum citation resolved; no second copy or conflicting revision found; no change outside this new folder.
- Metadata: `topic = "math.FA"`, `core = true`; no existing section fingerprint changed.
- Filed text: none found.

Pinned declaration witnesses: `Mathlib/Analysis/RCLike/Lemmas.lean:20` (`convex_RCLike_iff_convex_real`); `Mathlib/Analysis/Convex/Topology.lean:280`; `Mathlib/Analysis/Calculus/LineDeriv/Basic.lean:74`; `Mathlib/Analysis/Calculus/FDeriv/Defs.lean:122`; `Mathlib/Topology/UniformSpace/Cauchy.lean:911`; `Mathlib/Analysis/LocallyConvex/Bounded.lean:569`; `Mathlib/Geometry/Manifold/IsManifold/Basic.lean:164`, `:304`, `:634`; `Mathlib/Geometry/Manifold/ContMDiff/Defs.lean:82`, `:101`. Tau Ceti's polynormability equivalence and separating-dual instance were read at the pin, not inferred from the README.

Supplier citations:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | LocallyConvexDuality §1.4 | Yes, main README line 424 | Yes: Banach disks on the span, gauge norm and completeness | Mackey-completeness equivalence remains owned here; it is not attributed to the supplier |
| 6.2 | LocallyConvexDuality §3.2 | Yes, main README line 848 | Yes: direct-sum topology, continuous coordinates, completeness | Context for the example; Lean theorem instead assumes the needed continuity explicitly |
| Scope and supplier contracts | LocallyConvexDuality §§1.4, 3.2 | Yes | Same two interfaces | No upward edge |

Dependency-check output:

```text
depcheck: 157 roadmaps, 812 edges, 0 problem(s)
```

Section-check output:

```text
sections: 0 finding(s) against e199baaf6eb7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Headline coverage: the overview names completeness-free mean value/chain/symmetry/Taylor theorems and difference quotients; the normed and finite-dimensional comparisons; Banach-fibre inverse/implicit theorems and failure examples; and the manifold model/groupoid/local-invariance interface. The guide also identifies the exponential law as a principal target. Most have signatures; the parameter and integral omissions are R11, while the function-space topology needed for the exponential law is not yet defined.

Downstream use: Banach-fibre implicit functions, six clauses: locally convex parameter set with dense interior → §0.2; Banach fibre → Mathlib's normed/complete structures; `C^k`, `k≥2` → §2.2; partial differential and its invertibility → §2.3 and `ContinuousLinearEquiv`; neighbourhood graph → §6.1; `C^k` solution map → §6.1 using §5.4. The signature probe retained all these clauses; omission from the acceptance file is R11.

Downstream use: smooth transition-map groupoid, five clauses: model carrier and range → §7.1; regularity of representatives → §2.2; composition → §3.3 and local convexity from §7.1; inverses and restrictions → native `Pregroupoid.groupoid` and §7.2; equality with the normed smooth groupoid → §§4.1 and 7.2. The groupoid's construction-law admissions are R13.

Downstream use: chartwise smooth maps as a local invariant property, five clauses: source/target models → §7.1; finite-order extensions → §7.3; image in the target range → explicit eventual membership in §7.3; invariance under transition maps → §3.3 and §7.2; lifting to charted spaces → native `StructureGroupoid.LocalInvariantProp` and `LiftPropWithinAt`. The proposed consuming roadmap has not been filed (R14).

Overlap check: read LocallyConvexDuality and HolderMapsBetweenManifolds on main and at pull request #6810; the results/headings list contained no further roadmap. Banach disks and locally convex direct sums belong to LocallyConvexDuality (§§1.4, 3.2); this roadmap cites them. Hölder regularity and finite-dimensional manifold Hölder spaces belong to HolderMapsBetweenManifolds and are excluded here. Bastiani calculus, its weak integrals and its general function-space topology have no competing owner in those scopes.

Source independence: 20 prose passages compared with GN26, Nee06 and pinned Mathlib, including the sampled definitions and five additional passages on slope extensions, normed comparison, symmetry, mixed derivatives and chart properties; no copied prose identified. GN26 has 70 of 72 locator-bearing bracket groups. Its contents were read: the roadmap separates integration, Taylor-series foundations, normed comparisons and manifold interfaces by their dependencies rather than reproducing a run of source chapters. §§1.2→3.1, 2.2→4.1 and 5.4→6.1 explain the principal ordering constraints. External lc-analysis uses different predicate names and recursive definitions; its stated Apache-2.0 licence was checked in its LICENSE.

Research link: Neeb (2006), §§I.2–I.3 and the introduction, explicitly uses locally convex calculus for infinite-dimensional manifolds and Lie groups, and §I.2.6 discusses Banach-fibre implicit functions. GN26 assembles that theory; the roadmap's overview names the same applications. This link rests on the sources read, independently of the absent proposed consumer.

Scope: mainstream mathematics — Functional analysis and infinite-dimensional Lie theory: Bastiani, Journal d’Analyse Mathématique 13 (1964); Bertram–Glöckner–Neeb, Expositiones Mathematicae 22 (2004); Neeb, Japanese Journal of Mathematics 1 (2006), verified on publisher/journal pages. GN26 is an unpublished synthesis supported by that refereed literature.

Scope evidence: the field is pure analysis and differential geometry. The central definitions and calculus appear in [Bastiani's published article](https://link.springer.com/article/10.1007/BF02786619), [BGN04's published article](https://www.sciencedirect.com/science/article/pii/S0723086904800069), and [Neeb's journal survey](https://www.ms.u-tokyo.ac.jp/~toshi/jjm/JJM_HP/contents/abstract/1-2/JJM0606-AB.pdf); the read preprint of Nee06, Definition I.2.1, Proposition I.2.3 and Remark I.2.6, supplies explicit corroboration. [GN26](https://arxiv.org/abs/2602.12362) is a book manuscript, not a published monograph. Its authors, the other cited authors, and external repository owner Gabriel Larotonda are distinct from the PR author tobiasdiez; no target depends on the contributor's personal manuscript. The lowest layer uses pinned convexity, TVS derivatives, continuous multilinear maps and charted-space infrastructure directly. No special scope decision is needed.

## Not verifiable

- KM97, Lemma 2.2 and Theorem 2.14: the AMS DOI endpoint returned HTTP 403; the full Banach-disk characterization in §1.3 was not checked against that text.
- Ham82, §I.5.5: the AMS endpoint returned HTTP 403; the cited function-space non-surjectivity example was not checked in the original text.
- BGN04, Bas64 and Kel74: the source service reached paywalled publisher records; their original texts were not read. GN26 and Nee06 were used for the overlapping statements, not as evidence of those originals' exact numbering.
- Glo02: the publisher page was accessible, but the source service did not authorize fetching from that host; Mil84 retrieval failed with HTTP 429. Neither original text was inspected.
- The external lc-analysis README and licence were read, but its complete proof tree and the historical Lean Pool import were not audited; no claim of successful external compilation is made.

Automatic checks set aside as false positives: the undeclared-identifier check includes existing Mathlib declarations `Convex.closure_interior_eq_closure_of_nonempty_interior`, `Convex.convex_isRCLikeNormedField`, and `IsOpen.contDiffOn_iff`; their pinned declarations were opened. The explicit proposed `LC` names are addressed in N02.

## Source issues

- **Misprint** in GN26 at Proposition 1.2.6, proof, p. 32: the source says continuity of the derivative makes the derivative a C¹ curve; it should be the original curve is C¹; affects nothing.
- **Error** in GN26 at Lemma 1.4.5, p. 52: the source says positive-order interior derivatives extending continuously characterize Cᵏ without continuity of the function; it should be add continuity of the function, excluding arbitrary boundary values; affects nothing.
- **Error** in GN26 at Theorem 1.6.14, p. 73: the source says the integral remainder formula applies for k=0, although it contains (k−1)!; it should be restrict that formula to k≥1; affects nothing.
- **Misprint** in GN26 at Proposition 1.6.15, proof, p. 74: the source says h(t,s) uses the derivative at x+sy, independent of t; it should be use the derivative at x+sty; affects the proof.
- **Misprint** in GN26 at Corollary 1.7.35, p. 111: the source says the smooth currying map has an inner C^ℓ function space, with ℓ unspecified; it should be an inner C^∞ function space; affects nothing.

## For the human reviewers

- KM97's Banach-disk equivalence and Ham82's cited non-surjectivity example remain unchecked in their original texts. Decide whether to obtain those texts before final approval; their unavailability is not counted as a finding.
