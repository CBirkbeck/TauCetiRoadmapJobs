# Review of PlanarQuasiconformalMaps (pull request #7223 at 1f19518)
**Verdict:** needs changes

**Summary.** I found no mathematical error: every Check and worked example I recomputed is correct, and the locators I could read (Tao's 246C notes, Milnor, Douady–Hubbard, Bhayo–Vuorinen) support the statements as written. There are three P2 findings. First, five headline theorems that are statable at the pins are missing from `Suggested.lean`, and its docstring does not say why: regularity, removability of sets of σ-finite length, boundary values with the Beurling–Ahlfors extension, solutions on simply connected domains, and the annulus modulus. Second, the quasisymmetric boundary-value theorem and the removability of a circle are also stated as targets by two other open roadmaps. Third, the extremal-ring estimates that the route of §2.5 (Mori's theorem and the distortion bounds) depends on are stated nowhere. There are also eight small corrections and six format notes, none blocking. The human reviewers are asked only about the sources that could not be read.

## R01 (P2) — Five headline theorems that are statable at the pins are missing from `Suggested.lean`, and the docstring does not say why

The overview lists these as headline theorems, but the acceptance test does not state them, so the finished roadmap would not be tested against them. The module docstring (lines 15–17) says only that "the modulus of path families (README Layer 1), maps of the sphere (Layer 3) and the boundary theory (Layer 7) have no declarations here". It names no missing carrier. All of the following carriers exist at the pins. I checked by elaborating each statement against the file's own definitions (`sorry` was the only warning).

- **Regularity** (§2.1, line 246): a.e. differentiability and Lusin's condition (N).
- **Removability of closed sets of σ-finite length** (§6.1, line 810), via Mathlib's `MeasureTheory.Measure.hausdorffMeasure 1`.
- **Simply connected domains** (§3.3, line 528): a solution of the Beltrami equation mapping onto `𝔻`.
- **Boundary values and the Beurling–Ahlfors extension** (§7.2, line 944). This needs a three-line quasisymmetry predicate and the explicit integral of §7.2, and the boundary-value statement has the hypothesis that `f` tends to `∞` at `∞`.
- **The annulus modulus** (§1.2, line 157). This needs about a dozen lines of definition: the arc-length integral is the `lintegral` against `Monotone.stieltjesFunction` of `variationOnFromTo`, using `variationOnFromTo.monotoneOn`.

Three of the probe statements, elaborated against the file's own definitions:

```lean
theorem probe_regularity {Ω : Opens ℂ} {f μ : ℂ → ℂ} (hf : IsQuasiconformalOn Ω f μ) :
    (∀ᵐ z ∂volume.restrict (Ω : Set ℂ), DifferentiableAt ℝ f z) ∧
    ∀ N ⊆ (Ω : Set ℂ), volume N = 0 → volume (f '' N) = 0 := by sorry
theorem probe_removable {Ω V : Opens ℂ} {E : Set ℂ} (hE : IsClosed (E ∩ (Ω : Set ℂ)))
    (hσ : ∃ s : ℕ → Set ℂ, E = ⋃ n, s n ∧ ∀ n, Measure.hausdorffMeasure 1 (s n) < ⊤)
    (hV : (V : Set ℂ) = (Ω : Set ℂ) \ E) {f μ : ℂ → ℂ} (hc : ContinuousOn f Ω)
    (hi : InjOn f Ω) (hf : IsQuasiconformalOn V f μ) : IsQuasiconformalOn Ω f μ := by sorry
theorem probe_simplyConnected {U : Opens ℂ} (hU : IsSimplyConnected (U : Set ℂ))
    (hne : (U : Set ℂ) ≠ univ) {μ : ℂ → ℂ} (hμ : IsBeltramiCoefficientOn U μ) :
    ∃ f : ℂ → ℂ, IsQuasiconformalOn U f μ ∧ f '' U = Metric.ball 0 1 := by sorry
```

**Fix:** state these headlines with `sorry`. For any headline the author still judges not statable (the sphere-valued statements of §§3.2 and 4.3, for example), say in the docstring which carrier is missing.

## R02 (P2) — The quasisymmetric boundary-value theorem and the removability of a circle each have two owners among the open roadmaps

As it stands, the same theorem would be proved twice, and a consumer cannot tell which section to cite.

- **Boundary values.** §7.2 (line 953) proves that a `K`-quasiconformal self-map of `ℍ` fixing `∞` has `M(K)`-quasisymmetric boundary values. GeometricallyFiniteKleinianGroups, at the head of #7236, `TauCetiRoadmap/GeometricallyFiniteKleinianGroups/README.md` line 1357, lists the same statement in §10.4 as an item to prove ("boundary values"). It adds `M(K) → 1` as `K → 1` and gives its own route.
- **Removability of a circle.** §6.1 (line 810) proves removability of closed sets of σ-finite length, which includes circles. SurfaceSubgroupsOfHyperbolicThreeManifolds, at the head of #7242, README lines 560–564 (§3.6), proves removability of a circle for quasiconformal homeomorphisms "here".
- Neither of those roadmaps names PlanarQuasiconformalMaps, and neither is in the merge order yet.

**Fix:** the planar theory, in its general form, is this roadmap's. Keep §§6.1 and 7.2 as the owners and add to §7.2's boundary-value item the clause `M(K) → 1` as `K → 1` that GeometricallyFiniteKleinianGroups uses, with its locator. Name GeometricallyFiniteKleinianGroups §10.4 and SurfaceSubgroupsOfHyperbolicThreeManifolds §3.6 in the Scope section as consumers of §§7.2 and 6.1. The other two pull requests would then cite these sections. If one of them merges first, this roadmap cites it instead.

## R03 (P2) — The route of §2.5 rests on the Grötzsch and Teichmüller extremal-ring estimates, which no target or supplier states

Mori's theorem with the constant `16`, circular distortion and quasisymmetry (§2.5) are reached through these bounds, so an implementer of §2.5 has an unowned prerequisite. The route (lines 395–397) bounds the modulus of a ring separating `{z₀, z₁}` from `{z₂, ∞}` above and below "by functions of `|z₁ − z₀|/|z₂ − z₀|` (Grötzsch and Teichmüller extremal rings)". §2.5's *Needs:* line is §§1.3 and 2.4. §1.3 states the annulus modulus, the canonical map, monotonicity, Grötzsch's inequality and nested rings, but no bound on the modulus of a ring separating two given pairs of points. Neither TeichmullerGeometry nor QuasiregularMaps states one either, and I found no such statement in another roadmap.

**Fix:** add a target to §1.3 stating:
- Grötzsch's extremal problem: `𝔻 ∖ [0, r]` has the largest modulus among rings in `𝔻` that separate `{0, r}` from the circle (Tao, *246C notes 2*, Theorem 38, already in the references);
- Teichmüller's extremal problem: `ℂ ∖ ([−1, 0] ∪ [P, ∞))` has the largest modulus among rings that separate `{−1, 0}` from `{P, ∞}`;
- the two-sided bounds on these moduli that the route uses, for instance `log(1/r) < 2π · mod(𝔻 ∖ [0, r]) < log(4/r)`, which is where the `16` comes from.

Then cite it on §2.5's *Needs:* line.

## C01 — The Stoilow statement in `Suggested.lean` does not tie the coefficient to `g`

`exists_quasiconformal_holomorphic_factorization` (lines 72–76) asserts that some `μ` and some `φ` with `IsQuasiconformalOn Ω φ μ` exist. §4.2 (lines 632–633) asks for `μ_φ = μ_g`, and the Lean statement leaves that out, so it does not pin down which quasiconformal map is meant.

**Fix:** add `SolvesBeltramiOn Ω g μ` to the conclusion. It can be satisfied, because `TauCeti.IsQuasiregularOn` gives a weak derivative with `‖Du‖²` locally integrable, and it forces `μ = μ_g` almost everywhere where `g_z ≠ 0`.

## C02 — §4.1 defines pullbacks on the sphere only for quasiconformal and holomorphic maps, but §4.3 pulls back by quasiregular maps of the sphere

- The sphere item of §4.1 (line 608) covers `g` that is "quasiconformal or holomorphic and nowhere locally constant".
- The composition formula (line 604) is stated only for `f` quasiconformal.
- §4.3 integrates `g^*μ` for `g` quasiregular between open subsets of the sphere, and its route (line 686) uses `μ_{g^[n+1]} = (g^[n])^*μ_g` with `g` quasiregular.

**Fix:** add "or quasiregular and nowhere locally constant" to the sphere item, and state `μ_{f ∘ g} = g^*μ_f` for quasiregular `f`. The latter follows from §4.2's factorization and `μ_{h ∘ φ} = μ_φ` for holomorphic `h`. Alternatively, cite §4.2 in the route.

## C03 — The contract for QuasiregularMaps §2.10 (line 1092) claims both inclusions; §2.10 proves one

The contract says the quasiconformal maps of TeichmullerGeometry §7.4 "are the injective quasiregular maps with the same `K`". QuasiregularMaps §2.10 proves only that such a map is an injective `K`-quasiregular map. The converse is this roadmap's own §4.2 ("An injective `K`-quasiregular map is `K`-quasiconformal", line 639).

**Fix:** write that the quasiconformal maps of §7.4 are injective `K`-quasiregular maps.

## C04 — Three route inputs that Tau Ceti already proves are not cited

- **§1.2** (lines 174–178): the route uses the Schwarz–Christoffel map with prevertices `−1/κ, −1, 1, 1/κ` onto a rectangle. This is `TauCeti.bijOn_sub_schwarzChristoffelPrimitive_div_rectangle` (`TauCeti/Analysis/Complex/Conformal/SchwarzChristoffel/Polygon/Rectangle.lean`), whose image is `(−K, K) × (0, K′)`. §1.2's *Needs:* line cites `Complex.cpow` and `intervalIntegral` instead.
- **§6.3, analytic boundaries** (line 897): the route reflects across real-analytic curves. The *Needs:* line cites only reflection across the real axis (`Reflection/Principle.lean`). The input is the charted reflection `TauCeti.exists_differentiableOn_eqOn_chartedReflection_of_symmetric` (`Reflection/Arc.lean`; ConformalMapping §4.2).
- **§6.3, `C¹` item** (line 888): the case `|f_z̄| ≤ k |f_z|` on the whole domain is `TauCeti.isQuasiregularOn_of_forall_norm_conjWirtingerDeriv_le` (`TauCeti/Analysis/Quasiregular/Beltrami.lean`), together with injectivity.

**Fix:** add these declarations to the *Needs:* lines and to the Tau Ceti contracts.

## C05 — The last item of §3.4 is true only on smaller discs

Line 560 says that the family `t ↦ φ_{tμ}` on `|t| < 1/‖μ‖_∞` is "of this kind". But the holomorphic-dependence item assumes `‖μ_t‖_∞ ≤ k < 1` on all of `T`, and on that disc the supremum of `‖tμ‖_∞` is `1`. The conclusion still holds on the whole disc, because holomorphy is local.

**Fix:** say "on each disc `|t| ≤ r/‖μ‖_∞` with `r < 1`".

## C06 — Several targets have no locator

- §2.3 (line 323), §3.1 and the first three items of §3.3 (line 517) cite no source.
- The Shishikura and Sullivan citations of §4.3 (line 666) give no theorem number. Shishikura's statement is Lemma 1, the "fundamental lemma for qc-surgery" (§3, p. 7).

**Fix:** add the theorem or section numbers.

## C07 — Two Checks describe their sets loosely

- §6.1 (line 835) says that the Cantor shear `(x, y) ↦ (x + c(y), y)` is conformal off "the product of the Cantor set with `ℝ`". The shear is conformal off `ℝ × C`, the points whose ordinate lies in the Cantor set. The same applies at line 863.
- §2.1 (line 283) calls `|z|^(2α − 2)` "integrable in the plane". It is locally integrable, not integrable at infinity.

## C08 — The description says more about QuasiregularMaps than the head does

The description says that `QuasiregularMaps` "lists it among its downstream consumers as using its §§2.4, 2.7, 2.9, 2.10, 5.1 and 5.2, and says that the dimension-two comparison of a later roadmap takes the Stoilow factorization from `PlanarQuasiconformalMaps` §4.2".

At the head, `TauCetiRoadmap/QuasiregularMaps/README.md` gains only the ownership paragraph (lines 1709–1714). Its consumer paragraph (lines 1604–1606) still says the dimension-two comparison consumes "Layers 2–4", and no consumer entry names this roadmap.

**Fix:** reduce the sentence to "names `PlanarQuasiconformalMaps` as the owner of the planar theory beyond its §2.10", or add the consumer lines.

## N01 — None of the eleven declarations of `Suggested.lean` is named in the README

A reader cannot match §2.3's uniqueness or §5.1's integral to `exists_conformal_comp_of_same_dilatation` or `qcVectorField`. Naming each declaration in its section would fix this.

## N02 — The docstring miscounts the definitions with real bodies

The docstring says "Two definitions have real bodies", but all four do, including `IsBeltramiCoefficientOn` and `IsQuasiconformalOn`.

## N03 — Layer 7's Dependencies paragraph (line 983) does not match its *Needs:* lines

It names Layer 6, which no *Needs:* line of Layer 7 cites, and omits QuasiregularMaps §2.7, which §7.2 needs.

## N04 — `\overline{ℍ}` in §6.1's reflection item (line 822) means the lower half-plane

The notation usually denotes the closure of `ℍ`. Writing "the lower half-plane" would avoid the ambiguity.

## N05 — §5.1's uniqueness item needs the polynomial-growth form of Liouville

The *Needs:* line cites `Differentiable.apply_eq_apply_of_bounded`. The uniqueness item needs `Differentiable.exists_eq_polynomial_eval_of_isBigO_pow` (`Mathlib/Analysis/Complex/Liouville.lean`).

## N06 — The Gehring–Lehto theorem has no reference entry

It is cited by name in the route of §2.1 (line 268) but does not appear in the references.

## Questions for the author

- §2.1 cites Ahlfors, *Lectures*, Chapter II, Sections B and C, and the references list Sections A to C. Does Chapter II of the second edition have a Section C? I could not read the book legally.
- The existing-formalization paragraph names `mrmt_holomorphic_dependence_principal`. The Li–Luo paper (arXiv:2609.16027) names `mrmt_exists`, `mrmt_unique_normalized` and `qc_analytic_iff_geometric`, but not this one. Where in the repository is it?

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 1.1 Check: point family | `ρ_ε = (|z−z₀| log(1/ε))⁻¹` on `ε<|z−z₀|<1` | path integral `∫_ε^1 dr/(r log(1/ε)) = 1`; `∫ρ² = 2π/log(1/ε) → 0` | holds | none |
| 1.2 annulus modulus (headline) | `r=1`, `R=e`, `ρ=1/(|z| log(R/r))` | joining length ≥ 1; `∫ρ² = 2π/log(R/r) = 2π`; separating family `log(R/r)/2π` | holds | R01 (absent from Lean) |
| 1.2 rectangle | `ρ=1/a` on `R` | `∫ρ² = ab/a² = b/a`; image `Kx+iy` gives modulus `Ka/b` | holds | C04 route citation |
| 1.3 Grötzsch (headline) | `{1<|z|<2}`, `{2<|z|<4}` ⊂ `{1<|z|<4}` | `log2/2π + log2/2π = log4/2π` | equality | none |
| 2.1 regularity (sample, headline) | `z+az̄`; `z|z|^(α−1)` | `J=1−|a|²`; image of unit square has area `1−|a|²`; `μ=((α−1)/(α+1))z/z̄`, `K=1/α` | holds | R01, C07 |
| 2.1 Cantor shear | `(x,y)↦(x+c(y),y)` | `f_z̄ = i c′(y)/2 = 0` a.e.; vertical line functions not AC | holds | C07 (ordering of the set at 6.1) |
| 2.2 inverse, quotient (sample) | `f=z+az̄`, `g=id` | formula `−(f_z/f̄_z)a = −a`; direct `f⁻¹=(w−aw̄)/(1−|a|²)` has `μ=−a` | agree | none |
| 2.2 dilatation bound | `a=μ_g`, `b=μ(g)f̄_z/f_z` | `g^*μ=(a+b)/(1+āb)`; modulus ≤ `(|a|+|b|)/(1+|a||b|)` | holds | none |
| 2.3 uniqueness (sample, headline) | `u=f²` | `u_z̄=2ff_z̄=μ·2ff_z`; `u∘f⁻¹=w²`; Lean: not closed by one tactic | holds | none |
| 2.4 geometric (sample, headline) | `Kx+iy`; `z̄` in Lean `SolvesBeltramiOn` | modulus ×K, `μ=(K−1)/(K+1)`; for conj: `(U1+iUi)/2=1`, `(U1−iUi)/2=0`, `1=μ·0` fails | holds | none |
| 2.5 Mori | `K=1`; `z|z|^(1/K−1)`; Koebe | `|z₁−z₂|≤16|z₁−z₂|`; `|f(z)|=|z|^(1/K)`; Koebe ratio `((1+r)/(1−r))²` | holds; BV09 §1 confirms 16 | R03 |
| 2.6 limits | `x+iy+(2n)⁻¹sin nx` | `f_z=1+c/4`, `f_z̄=c/4`, `|μ|≤1/3`; `sup|f_n−id|=1/2n`; derivative `1+cos(nx)/2 ≥ 1/2` | holds | none |
| 3.1 chart change | `g(ζ)=f(1/ζ)` | `g_ζ̄=f_z̄·(−1/ζ̄²)`, `g_ζ=f_z·(−1/ζ²)`, so `μ_g=μ_f(1/ζ)ζ²/ζ̄²` | holds | C06 (no locator) |
| 3.2 normalized solution (sample, headline) | `μ=a` on `𝔻`, `0` outside | pieces agree at `z̄=1/z`; outer map injective as `|a/(zw)|<1`; `φ(1)=1` | holds | none |
| 3.2 symmetry | `g=1/conj(φ(1/z̄))` | `μ_g(z)=conj(μ(1/z̄))z²/z̄²`; `g` fixes `0,1,∞` | matches hypothesis | none |
| 3.3 domains (sample) | `μ=0`; `U=ℂ` | `f^0=id`; a map of `ℂ` onto `𝔻` contradicts Tao Prop. 37 | holds | R01, C06 |
| 3.4 parameters | `μ_t=t`; `μ_n=1−1/n` | `(z+tz̄)/(1+t)` holomorphic in `t`; `x+iy/(2n−1)`, limit not injective | holds | C05 |
| 4.1 pullback (sample) | `z²`, `μ=c`; `iz`; `2z` | `cz̄/z`; factor `conj(i)/i=−1`; factor `1` | holds | C02 |
| 4.2 Stoilow (sample, headline) | `(z+az̄)²`; `z̄²`; constant `g` in Lean | `φ=z+az̄`, `h=w²`; `g_z=0≠g_z̄`; Lean has `1≤K`, so `φ=id`, `μ=0` | holds | C01 |
| 4.3 conjugation (sample, headline) | `z²`, `μ=cz/z̄` | `g^*μ=c(z²/z̄²)(z̄/z)=cz/z̄`; `α=(1+c)/(1−c)`; `φ(z²)=φ(z)²` | holds | C02, C06 |
| 4.3 bounded visits | iterates of `z+az̄`, `a` real | dilatation `((1+a)/(1−a))ⁿ → ∞`; hypothesis fails | consistent | none |
| 5.1 kernel and `v_μ` (sample, headline) | partial fractions; `μ=1_𝔻`; `μ=z/z̄` | residues `ζ−1, −ζ, 1`; `T1_𝔻=ζ̄` / `1/ζ` gives `ζ̄−ζ`, `1/ζ−ζ`; `∂̄(ζ log|ζ|²)=ζ/ζ̄` | holds; `TauCeti.cauchyTransform = π⁻¹∫(w−z)⁻¹f` matches | N05 |
| 5.1 inversion, conformal change | `h(w)=1/w` | `(v∘h)/h′=−w²v(1/w)`; `∂̄ = μ(1/w)(−1/w̄²)/(−1/w²) = μ(1/w)w²/w̄²` | holds | none |
| 5.2 first variation (sample, headline) | `μ=1_𝔻`, complex `t` | `(ζ+tζ̄)/(1+t)=ζ+t(ζ̄−ζ)+O(t²)`; outside `ζ+t(1/ζ−ζ)` | agrees with 5.1 | none |
| 5.1 uniqueness in Lean | `v − qcVectorField μ` | entire (Weyl, `HasWeakConjWirtingerDerivOn.differentiableOn`); `o(|ζ|²)` gives degree ≤1; zeros at `0,1` give `0` | holds | none |
| 6.1 removability (headline) | `x+iy` / `x+2iy` | below: `f_z=3/2`, `f_z̄=−1/2`, `μ=−1/3`, `K=2` | holds | R01, R02 |
| 6.2 Rickman (sample, headline) | `C=closed 𝔻`, `Φ=z|z|^(α−1)` outside | continuous on `|z|=1`, injective, `μ_Φ=0` on `𝔻`; DH85 Lemma 2 hypotheses identical | holds | none |
| 6.2 in Lean | `C.piecewise μ ν` | measurable (`C` closed); bound `max(k_μ,k_ν)<1` | holds | none |
| 6.3 interpolation (sample) | `a₁=a₂=id`; Dehn twist | `H=id`; `re^{i(θ+2πτ)}`; θ-derivative `(1−τ)a₁′+τa₂′>0` | holds | C04 |
| 7.1 extension (sample) | `z exp(i/(1−|z|))` | `|f|=|z|`, argument → ∞ along radii: no boundary limit | holds | none |
| 7.2 Beurling–Ahlfors (sample, headline) | `h=x, 2x, x³`; affine `A, B` | `F=z, 2z`; ratio `(3s²+3s+1)/(3s²−3s+1)`; extension of `A∘h∘B` is `aF(cz+d)+b` | holds | R01, R02 |

- Source locators checked against the text: 14 (Tao Definition 22, Propositions 27, 31 and 37, Theorems 33, 34 and 38, Exercise 36(ii); Milnor Corollaries B.4 with the following remark, and B.5; DH85 §I.5, Lemma 2, p. 303; BV09 §1; Shi87 Lemma 1; Li–Luo §1), all supporting the statements as written.
- Library declarations opened at the pins: 22 Tau Ceti declarations and the two Schwarz reflection files, among them `IsQuasiregularOn` (`Analysis/Quasiregular/Euclidean.lean`, with `1 ≤ K`), `HasWeakConjWirtingerDerivOn` (`Wirtinger/Weak.lean`, distributional), `HasWeakFDerivOn`, `cauchyTransform`, the Weyl lemma, `riemannMapping`, the Carathéodory theorem, `IsJordanCurve`, the `OnePoint` instances, `ratFuncEquiv`, `beurlingL2` and `beurlingLp`, `IsACLOn`, and the three uncited ones of C04. Eleven Mathlib declarations were opened (the eight the README cites, `Monotone.stieltjesFunction`, `variationOnFromTo.monotoneOn` and `Differentiable.exists_eq_polynomial_eval_of_isBigO_pow`). All exist.
- Cross-roadmap citations resolved: 20 (table below); TeichmullerGeometry `measurable_riemann_mapping` (its `Suggested.lean`) uses the same Wirtinger formulas and the same `W^{1,2}_loc` class as `SolvesBeltramiOn`.
- `#check` comparison: the elaborated types of the 11 declarations were compared with the README statements. No section binder was lost. One clause is missing (C01).
- One-tactic probe (`rfl`, `simp`, `infer_instance`, an anonymous constructor): none of the seven theorems closes.
- Elaboration: `lake env lean` on `Suggested.lean` gives seven `sorry` warnings and nothing else. The statability probes of R01 elaborate likewise.
- Dependency check with the candidate merge order: `depcheck: 43 roadmaps, 146 edges, 0 problem(s)`. PlanarQuasiconformalMaps is the last line, after TeichmullerGeometry and QuasiregularMaps.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | TeichmullerGeometry §7.4 | yes | yes | weak Wirtinger derivatives, quasiconformal maps |
| Conventions | QuasiregularMaps §§2.9, 2.10 | yes | yes | `IsQuasiregularOn`; `|f_z̄| ≤ k|f_z|` |
| 2.1 | TeichmullerGeometry §7.4 | yes | yes | `K(f⁻¹)=K(f)` |
| 2.1 | QuasiregularMaps §2.4 | yes | yes | `J ≥ 0`, `J ∈ L¹_loc` |
| 2.1 | QuasiregularMaps §2.10 | yes | yes | quasiconformal ⇒ injective quasiregular |
| 2.1 | QuasiregularMaps §5.1 | yes | yes | ACL, on `EuclideanSpace ℝ (Fin 2)` |
| 2.1 | QuasiregularMaps §5.2 | yes | yes | `ACL^p = W^{1,p}_loc` |
| 2.2 | TeichmullerGeometry §7.4 | yes | yes | composition law |
| 2.4 | QuasiregularMaps §5.2 | yes | yes | ACL from the modulus condition |
| 2.6 | TeichmullerGeometry §7.4 | yes | yes | definition |
| 3.1 | TeichmullerGeometry §7.4 | yes | yes | chart invariance |
| 3.2 | TeichmullerGeometry §7.4 | yes | yes | `measurable_riemann_mapping` |
| 3.4 | TeichmullerGeometry §7.4 | yes | yes | one parameter; compactness |
| 4.2 | QuasiregularMaps §§2.9, 2.10 | yes | yes | |
| 5.2 | TeichmullerGeometry §7.4 | yes | yes | normalized solution |
| 6.1 | QuasiregularMaps §§5.1, 5.2 | yes | yes | |
| 6.3 | QuasiregularMaps §2.7 | yes | yes | `C¹` with `‖df‖² ≤ K J` |
| 7.2 | QuasiregularMaps §2.7 | yes | yes | |
| Supplier contracts | QuasiregularMaps §2.10 | yes | partly | converse not there (C03) |
| Scope | QuasiregularMaps §§5.1–5.3 | yes | yes | |

Downstream use: conjugation of a nonconstant quasiregular self-map of the sphere with invariant `μ` to a rational map (§4.3; QuasiconformalDeformationsOfRationalMaps, straightening and Sullivan's theorem), 5 clauses: quasiregular map of the sphere → §4.2, sphere item; Beltrami coefficient on the sphere → Conventions; `g^*μ = μ` → §4.1 (quasiregular case missing from its sphere item, C02); `φ_μ` → §3.2 via TeichmullerGeometry §7.4; rational map → `TauCeti.RiemannSurface.MeromorphicFunction.ratFuncEquiv`.

Downstream use: `φ_{tμ}(ζ) = ζ + t v_μ(ζ) + O(|t|²)` (§5.2; QuasiconformalDeformationsOfRationalMaps Layer 3), 4 clauses: `μ ∈ L^∞` → Mathlib `MeasureTheory.Lp`; `φ_{tμ}` → §3.2; `v_μ` → §5.1, `qcVectorField`; holomorphy in `t` → §3.4. In Lean: `hasDerivAt_normalized_solution`.

Downstream use: Rickman's lemma (§6.2; the straightening of QuasiconformalDeformationsOfRationalMaps), 4 clauses: quasiconformal on `U` → `IsQuasiconformalOn`; compact `C` → Mathlib `IsCompact`; agreement on `C` → `EqOn`; `DΦ = Dφ` a.e. on `C` → the coefficient `C.piecewise μ ν` of `isQuasiconformalOn_piecewise_of_eqOn_compact`.

Overlap check: read QuasiregularMaps (main, and #5316), TeichmullerGeometry (main), ConformalMapping (main, completed), GeometricallyFiniteKleinianGroups (#7236), SurfaceSubgroupsOfHyperbolicThreeManifolds (#7242), and QuasiconformalDeformationsOfRationalMaps and FatouComponentsOfRationalMaps (this pull request). Who owns each shared object:
- weak Wirtinger derivatives, the definition of a quasiconformal map, and the measurable Riemann mapping theorem on `ℂ` → TeichmullerGeometry §7.4 (cited);
- the `n`-dimensional modulus → planned QuasiregularMaps Part II (excluded here);
- the Schwarz–Christoffel rectangle → Tau Ceti / ConformalMapping Layer 6 (C04);
- quasisymmetric boundary values and removability of a circle → two owners (R02);
- pullbacks, `φ_μ`, `v_μ`, Stoilow, gluing → this roadmap (QuasiconformalDeformationsOfRationalMaps cites them).

Source independence: 11 passages compared with 6 sources (DH85, Tao *246C notes 2*, Milnor, BV09, Shi87, Li–Luo), none shared beyond wording the mathematics forces (the hypotheses of DH85 Lemma 2; BV09's ten-word fact about the constant `16`). The largest share is Ahlfors, *Lectures on Quasiconformal Mappings*, with 12 of 47 citations. Its contents could not be read; compared with the chapter list the README gives, the arrangement is independent: Layers 4 and 6 have no Ahlfors chapter, and Layer 7 (Ch. IV) comes after Layers 3 and 5 (Ch. V).

Research link: Layers 3–6 are the planar inputs that QuasiconformalDeformationsOfRationalMaps uses for Sullivan's no-wandering-domains theorem (Sullivan 1985) and for Douady–Hubbard straightening (1985). §6.2 is Douady–Hubbard 1985, §I.5, Lemma 2, which they use for the uniqueness of the mating. This rests on the README overview and on DH85, which I read.

Scope: mainstream mathematics — planar quasiconformal maps (math.CV). The refereed sources are Douady–Hubbard, Ann. Sci. ÉNS (4) 18 (1985), and Shishikura, Ann. Sci. ÉNS (4) 20 (1987), both verified on Numdam; Ahlfors, *Lectures* (AMS University Lecture Series 38, 2006); Lehto–Virtanen (Springer Grundlehren 126, 1973); Beurling–Ahlfors (Acta Math. 96, 1956). The last three were not opened; their venues are as cited. No source author matches the pull request's author.

## Not verifiable

- Ahlfors, *Lectures on Quasiconformal Mappings* (AMS, paywalled): the locators of §§1.1–1.3, 2.1, 2.2, 2.4, 2.5, 3.2, 3.4, 5.1, 5.2, 7.1 and 7.2.
- Lehto–Virtanen (Springer, paywalled): the locators of §§1.1–1.3, 2.1, 2.2, 2.4–2.6, 4.2, 6.1 and 7.1.
- Astala–Iwaniec–Martin (Princeton University Press): §§2.1, 4.2. Branner–Fagella (Cambridge University Press): §§4.1, 4.3, 6.3.
- McMullen, *Riemann Surfaces, Dynamics and Geometry*: the sources service refused the URL, because the `~ctm` directory does not name the author. The cached McMullen text is the Math 213b course, not this one. This leaves Theorems 5.27 and 5.28 and §5.9 unchecked (§§3.2, 5.1, 5.2).
- Ahlfors–Bers 1960 (Ann. of Math., JSTOR), Theorems 10 and 11 (§3.4); Beurling–Ahlfors 1956 (the DOI resolves to a paywalled Springer page) (§7.2); Sullivan 1985 (§4.3).

Automatic checks set aside as false positives:
- the TeX scanner flagged line 790, a code span that continues onto the next line;
- the machine-path scanner flagged the McMullen URL at line 1123, whose `~ctm` is the author's web directory;
- the merge-order gate reported the roadmap as missing from the order, but it is the last line of the candidate order and the dependency check against that order finds no problem;
- the check that a pull request changes nothing outside the roadmap folder under review reported changes elsewhere, but the only ones are the five other roadmap folders that this pull request adds or changes itself. Each of those has its own review, so nothing outside this pull request's own work is touched.

## Source issues

- none

## For the human reviewers

- Not tested: Ahlfors, *Lectures on Quasiconformal Mappings* (12 of 47 citations, the largest share), Lehto–Virtanen, Astala–Iwaniec–Martin, Branner–Fagella and McMullen's notes could not be read legally. Wording and arrangement were not compared against them, apart from the chapter list the README itself gives.
