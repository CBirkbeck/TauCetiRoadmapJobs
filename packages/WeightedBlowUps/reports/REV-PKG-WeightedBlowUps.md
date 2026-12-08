<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27554#issuecomment-7509499306 -->
Review (claude) of b813be1

Verdict: accepted
Conditional on the announced gaps: `ssf-finite-flat-quotient-coarse`, `ssf-graded-algebras-on-stacks`, `eit-m-graded-unit-degrees`

**Source independence:** 36 passages compared with 7 sources (Abramovich–Temkin–Włodarczyk, Quek, Abramovich–Quek, Abramovich–Hassett, Brenner–Schröer, Quek–Rydh, Alper), none shared beyond statements the mathematics forces; largest share abramovich-quek2024, 31 of about 113 locators (quek2022 28, abramovich-temkin-wlodarczyk2024 25); contents compared with abramovich-quek2024 (§2 local aspects, §3 canonical aspects, §§4–5 resolution): independent, only Layer 7 draws on it and its order 7.1 → 7.2 → 7.3 is forced by its dependency lines; compared also with abramovich-temkin-wlodarczyk2024 (§2 valuative ideals and centres before §3 blow-ups, the reverse of Layers 1–4 before 5–6): independent.

**Research link:** Layers 1–6 are the foundations of the weighted resolution of singularities of Abramovich–Temkin–Włodarczyk (2024) and Quek (2022); Layer 7 those of Abramovich–Quek (2024); Layer 2 the weighted projective and cyclotomic stacks of Abramovich–Hassett (2011). Rests on the README's Summary and on the four texts, which I read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted, conditional on its three declared supplier gaps
(`ssf-finite-flat-quotient-coarse`, `ssf-graded-algebras-on-stacks`, `eit-m-graded-unit-degrees`).
I found no false statement, no missing hypothesis and no unowned prerequisite: every sampled
locator is at the place cited and supports the statement, every cited supplier section and library
declaration exists where it is cited, `Suggested.lean` elaborates with `sorry` as its only warning,
and none of its five theorems is padding. There are three small corrections (a Check whose example
does not show what it is offered for, a proof route that stops one step short, and a consumer
section described as something it is not) and three format notes; none blocks.

There are no findings.

## C01 — The example in the second Check of 0.5 does not show that `A₊` fails to commute with base change: in it the extended ideal is already `(x)`

A reader who recomputes the Check (second Check of 0.5, line 291) finds the two ideals equal and
cannot tell what the Check is for. With `A = K[u][x, y, z]/(yz − ux)` and the stated `ℤ²`-grading,
`yz` is relevant (in `A_{yz}` the units `y`, `z` have degrees `e₁`, `e₂`), so `yz = ux ∈ A₊`; over
`K(u)` the element `u` is a unit, hence `x ∈ A₊·(A ⊗ K(u))`, and since the irrelevant ideal upstairs
is `(x)` the extension of `A₊` equals it. What the example does show is the second half of the
sentence: `x` is not relevant in `A` (in `A_x` only the degrees `ℤ(e₁ + e₂)` occur among units) and
becomes relevant after base change. The first half is true, but needs another witness. One that
works with the definition of 0.5: `A = k[a]` with the trivial grading by `ℤ`, where the relevant
elements are the nilpotent ones, so `A₊ = 0`; over `B = k[a]/(a²)` the element `a` is nilpotent,
hence relevant, and the irrelevant ideal is `(a) ≠ 0 = A₊·B`, while the radicals agree (both `(a)`).
The smallest change: say that the Brenner–Schröer example shows a non-relevant element becoming
relevant (and that there the extended ideal is already `(x)`), and give the one-line witness above
for the failure of the ideal itself. The source has the same slip (see Source issues).

## C02 — The route of 0.1 for the submonoid proves Noetherianity of `A_{sat N}`, not of `A_N`

An implementer following the last sentence of the route (line 132) obtains the wrong ring when `N`
is not saturated. Gordan's lemma applied to "the preimage of the saturation of `N`" gives finite
generation of `A_{sat N}`; for `A = k[x]` with `x` of degree `1` and `N = ⟨2, 3⟩ ⊆ ℤ`,
`A_{sat N} = k[x]` while `A_N = k[x², x³]`. The statement is true and one more sentence closes the
route: every homogeneous element of `A_{sat N}` has a power in `A_N`, so `A_{sat N}` is integral,
hence finite, over `A_N`, and Artin–Tate (with `A₀` Noetherian and `A_{sat N}` of finite type over
`A₀`) makes `A_N` of finite type over `A₀`. Tested on the instance above: `k[x]` is finite over
`k[x², x³]`, which is of finite type over `k`. (Alternatively: the preimage of `N` itself in `ℕ^I`
is a fibre product of finitely generated commutative monoids, hence finitely generated.) The source
makes the same reduction without comment (see Source issues).

## C03 — HypergeometricMotives §6.3 does not build a weighted projective scheme as a `Proj`, and its variety is not an open subscheme of a `P(w)`

The last Check of 2.2 (line 554) and the last item of "Downstream consumers" (line 1397) send a
reader to HypergeometricMotives §6.3 for a weighted projective scheme built as Mathlib's `Proj` of
a weighted polynomial ring, "an open subscheme of some `P(w)`". That section, as it is on main,
defines a point-set carrier: the solutions of `∑ x_i = ∑ y_j`, `λ ∏ x_i^{p_i} = ∏ y_j^{q_j}` with
all coordinates nonzero, modulo simultaneous scaling. That is a subvariety of codimension two of the
torus of an ordinary projective space, so it is locally closed in `P(1, …, 1)`, not open in any
`P(w)` by that description, and no `Proj` of a weighted ring occurs. The other two citations hold
as written (HyperellipticCurves §0.2: "Mathlib's `Proj` of the graded ring `R[x, y, z]` with weights
`1, g+1, 1`"; NeronModelsAndSemistableAbelianVarieties §4.8: "Construct the weighted projective
scheme by its graded `Proj`"). The smallest change: drop HypergeometricMotives §6.3 from the two
sentences, or say what it is (a subvariety of the torus of ordinary projective space, to which 2.2
does not apply).

## N01 — In 1.2 the letter `e` is the gcd of the nonvanishing degrees in the second item and `deg g` in the fourth

Line 371 sets `e = deg g` two items after `μ_e` was the stabiliser; another letter for one of them
would spare the reader a second look.

## N02 — The notation `J̄^ℓ` of 6.5 is used before it is said to mean `ℓ·J̄`

5.1 introduces the monoid of valuative `ℚ`-ideals additively with multiplication by `ℚ_{>0}`; 6.5
(line 1181) then writes powers. One clause ("written `J^ℓ` for `ℓ·J`, as for `(f^a)`") fixes it.

## N03 — Two manifest entries describe less, or more, than the README cites

`abramovich-quek2024` has the single locator `§2.1.1`, while the README cites Lemma A.1, §§2.1–2.4
and §3.1 (its `cited_for` lists them); `quek2022` lists 3.4 under Proposition 2.9, where the README
cites IntegralClosureOfIdealsAndReductionsPartII §11.4 and not Quek. Neither changes a statement.

## Questions for the author

- In 1.1 the route uses that a `𝔾_m`-torsor over `T` *is* `Spec_T ⊕_{n∈ℤ} L^{⊗n}`, functorially
  (an equivalence of groupoids), and cites GroupSchemesOverABase §1.6 and SchemeAndStackFoundations
  §1.15. As I read them, §1.6 states the set of torsor classes and §1.15 the bijection `picEquiv` on
  classes with its two maps. Is the groupoid-level equivalence meant to be read off `picEquiv`'s
  construction, or should 1.1 list it as a step of its own? I did not read enough of §1.15's API to
  decide, so this is a question and not a remark.

## Verified sound

**Elaboration.** `lake env lean` on `packages/WeightedBlowUps/Suggested.lean` from the content
repository: exit code 0, five warnings, all `declaration uses 'sorry'` (lines 64, 74, 89, 106, 123).
No `set_option`, no `lemma`, no sorry'd data, no definitions; imports are `import Mathlib` and the
three Tau Ceti modules that hold `TauCeti.coeffSubalgebra`, `reesAlgebra.grade` and
`AlgebraicGeometry.Proj.toSpecCoeff`, each used.

**Binders.** I compared the elaborated type of each of the five theorems with its README statement:
`[AddGroup.FG M]`, `[IsNoetherianRing A]`, `N.FG`, `0 < d`, `(coeffSubalgebra I).FG`,
`[IsDomain A]` and `[SetLike.GradedMonoid I]` are all present in the elaborated types; nothing was
lost and nothing changed.

**One-tactic probe.** Each of the five theorems was tried, on a copy, with `rfl`, `simp`,
`infer_instance`, `trivial` and `exact?`: all 25 attempts fail. None restates a definition, mirrors
a Check or treats a boundary case. No padding.

**Headline theorems** (from the Summary) against `Suggested.lean`:

| Headline | In `Suggested.lean` |
|---|---|
| Noetherian criterion for `M`-graded rings, with the submonoid statement | `isNoetherianRing_tfae`, `isNoetherianRing_subring_of_fg` |
| `Proj_X(R)` is the coarse space of `𝒫roj_X(R)`; `P(w)` of `𝒫(w)`; `μ_d`-gerbe | named as not statable (no algebraic stacks, quotient stacks, gerbes or coarse spaces at the pins: I searched both pinned libraries for these carriers and found none) |
| `P(d w) ≅ P(w)` | `exists_iso_weightedProj_smul` |
| classical weighted blow-up is the blow-up of `I_d` | affine form `exists_proj_coeffSubalgebra_iso_proj_reesAlgebra`; the global form named as not statable (Tau Ceti's `AlgebraicGeometry.Scheme.IdealSheafData.reesAlgebra`, file `TauCeti/AlgebraicGeometry/IdealSheaf/ReesAlgebra.lean`, has components `Iⁿ` only: confirmed) |
| the model `[(𝔸^{k+1}_S ∖ V(x′))/𝔾_m]` over any base | named as not statable |
| valuative criterion for integrality over `⊕ I_n tⁿ` | `isIntegral_coeffSubalgebra_iff` |
| idealistic exponents ↔ integrally closed Rees algebras | named as not statable (no Zariski–Riemann space at the pins: confirmed) |

**Adversarial pass.** Values computed on each side.

| Statement | Instances | Values | Result |
|---|---|---|---|
| 0.1 TFAE (`isNoetherianRing_tfae`) | zero ring; `M = 0`; `k[x, y]`, degrees `1, −1` | zero ring: all three true. `M = 0`: homogeneous ideals are all ideals, (i) ⇔ (ii) is a tautology and (iii) reads `A` Noetherian. `k[x, y]`: `A₀ = k[xy]`, `A = A₀[x, y]`: all true | holds |
| 0.1 submonoid (`isNoetherianRing_subring_of_fg`) | `N = ℕ ⊆ ℤ` on `k[x, y]`; `N = ⟨2, 3⟩` on `k[x]`; non-f.g. `N = {0} ∪ {a ≥ 1, b ≥ 0}` | `Subring.closure(⋃_{m∈N} A_m)`: `k[xy, x]`; `k[x², x³]`; `k + x·k[x, y]` with `x k[x,y]/x² k[x,y] ≅ x·k[y]` of infinite dimension | closure equals `⊕_{m∈N} A_m` (`0 ∈ N` gives `1`); Noetherian in the two f.g. cases, not in the third: hypothesis `N.FG` needed and present; route: C02 |
| 0.2 Checks | `R[x, x⁻¹]`; coarsening `ℤ → ℤ/d` on `R[x]` | homogeneous ideals of `R[x^{±1}]` are `I[x^{±1}]`; degree-zero part of the `ℤ/d`-grading is `R[x^d]` | holds |
| 0.3 base change of `A₀`; images of intersections | `ℤ/2`-graded `ℤ[x]` mod 2; `ℤ/2` on `ℤ[i]` | `(𝔽₂[x])₀ = 𝔽₂[x²] = ℤ[x²] ⊗ 𝔽₂`; constant group: invariants `ℤ`, mod 2 `𝔽₂[ε]/(ε²)`; `(I + J)₀ = I₀ + J₀` for homogeneous ideals | holds; contrast with constant groups correct |
| 0.4 change of group | `ℤ[x^{±1}]`, `deg x = d`, `r = x`; `M = ℤ/2`, `k[r^{±1}]` | first: `A/(x−1) = ℤ`, `⊕_{α≡0 (d)} ℤ v^α = ℤ[v^{±d}] ≅ A`; injectivity in general by the telescoping `z_{α+ka} = r^k z_α` with finite support; second: `Spec k → 𝔾_m`, the point `r² = 1` | isomorphism exactly under "unit and infinite order" |
| 0.5 relevant elements, `ℕ`-graded case | degree-0 non-nilpotent `f`; nilpotent `f`; `deg f > 0` | units of an `ℕ`-graded nonzero ring have degree 0 (index infinite); `A_f = 0` has `0` as unit of every degree; `f` a unit of degree `d`, `⟨d⟩` of finite index | holds |
| 0.5 Check 2 | `K[u][x, y, z]/(yz − ux)` | `A₊·(A ⊗ K(u)) ∋ yz/u = x`, equal to the irrelevant ideal `(x)` upstairs | C01 |
| 1.1 functor of points | `R = 𝒪_X`; `𝒪_X[T]`, `deg T = 1, 2` | `W = ∅`; `X`; `Bμ_{2,X}`; generation condition equivalent to Quek–Rydh's "surjective for sufficiently divisible `n`" (at a point some `R_n ⊗ L^{−n} → 𝒪` is onto) | holds |
| 1.2 stabilisers, DM, finite diagonal | degrees `(1, 2)` at `x₀ = 0`; degrees `(2, 3)` at a point with both nonzero; `p = 2` | `μ₂`; `μ_{gcd(2,3)} = μ₁`; `μ₂` over `𝔽₂` not étale. Diagonal: `s^d = φ(f⁻¹ ⊗ f)`, `s^{−deg g} = φ(g ⊗ g⁻¹)`, so `s^{±1}` integral and `1/f, 1/g` in the image adjoined `s` | holds |
| 1.3 coarse space | `𝒪_X[T]`, `deg T = 2`; degree-one generation | `(R_f/(f−1))_{[0]} ≅ (R_f)₀` by the bijection of 0.4; `Bμ₂ → X` not an isomorphism; trivial stabilisers give an algebraic space, its own coarse space | holds, given the gap |
| 1.4 properness, functoriality | `k[u, z]`, `deg u = 0` | `𝒫roj = Spec k[u]`, not proper: coherence of `R₀` needed; finiteness of `𝒫roj(S) → 𝒫roj(R)`: `S/R₊S` has nilpotent `S₊`, finite over `S₀`, hence over `R₀`, graded Nakayama | holds |
| 1.5 over a stack | `B𝔾_m`, `Sym ℒ` | lifts of `M` are `(L, M ≅ L)`: equivalence with `B𝔾_m` | holds |
| 2.2 Veronese (`exists_iso_weightedProj_smul`) | `d = 1`; `d = 0`; `w` with zero entries; `w = 0`; `(1, 2)`, `(2, 4)` | `d·w`-degree `m` part is the `w`-degree `m/d` part if `d ∣ m`, else `0`: the `w`-grading is the regraded `d`-th Veronese of the `d w`-grading, for any `w ∈ ℕ^{n+1}`; `w = 0`: both `Proj` empty; `d = 0`: left side empty, right side not for `w > 0`, `R ≠ 0` | holds; `0 < d` needed and present; positivity of `w` rightly not assumed |
| 2.2 gerbe, representability | `(2, 4)` over `(1, 2)`; `n = 0`, `w = (d)` | generic stabilisers `μ_{d·gcd(w)}` against `μ_{gcd(w)}`; `𝒫(d) = Bμ_d`, a space iff `d = 1` | holds |
| 3.3 extended Rees algebra | zero, unit, `I_n = (x^{⌈n/2⌉})` | `𝒪[u]`; `𝒪[t^{±1}]`; `k[u, x′]`, `x′ = xt²`, `xt = x′u`, `x = x′u²`; `(I^ext/u)_n = I_n/I_{n+1}`, and `0` for `n < 0`; `f = 1`: `(I_•)_1 ∌ t⁻¹` | holds |
| 3.4 closure, decreasing property | equation for `f t^{n+1}` | coefficients `c_i ∈ I_{i(n+1)} ⊆ I_{in}` give an equation for `f tⁿ`; smooth base change applied to `ℛ → ℛ ⊗_A A′` with `B = A[t]` matches Mathlib's `TensorProduct.toIntegralClosure_bijective_of_smooth` | holds |
| 4.4 flat base change, strict transform | `(x, y)` on `𝔸²`, line `y = 0` | `𝒫roj(g^*I_•)` total transform, `Bl_{(x)}𝔸¹ = 𝔸¹` strict transform; `Z ⊆ V(I₁)`: both sides empty | holds |
| 4.5 (`exists_proj_coeffSubalgebra_iso_proj_reesAlgebra`) | `I_n = (x^{⌈n/2⌉})`; weights `(1, 2)`; `I_n = 0` for `n ≥ 1`; non-decreasing `I_n = A` (`n` even), `0` (odd); `d = 0` | `e = 2`, `I_{2r} = (x)^r`; `I₂ = (x², y) ≠ I₁²`, `I_{2r} = (x², y)^r` since `⌊a/2⌋ + b ≥ r` when `a + 2b ≥ 2r`; both `Proj` empty; `Proj A[t²] = Spec A = Proj A[t]` with `e = 2`; `d = 0` would give `Proj A[t] = Spec A` | holds; `0 < d` needed and present |
| 4.6 monomial Rees algebras | `(x², y³)^{1/6}` | `𝔞₆ = (x², xy², y³)` (`3 + 4 ≥ 6`; `xy`: `5 < 6`); vertices `(2, 0)`, `(0, 3)` give `μ₃`, `μ₂` | holds |
| 5.1 valuative `ℚ`-ideals | `(x^{1/2})` on `𝔸¹`; `(x^{1/2}, y^{1/3})` on `𝔸²` | `I_{mγ} = (x^{⌈m/2⌉})`; `I_γ = (x, y)`, `I_{6γ}`: `a/3 + b/2 ≥ 1`, so `x³, x²y, y²` in and `xy` out (`5/6`) | holds |
| 5.2 preimage | `x ↦ x²` | `((x²)^{1/2}) = (x)` | holds |
| 5.3 (`isIntegral_coeffSubalgebra_iff`) | `I_n = (x^{⌈n/2⌉})`, `f = xt²`, `f = t`; `I = (x, y)`, `v(x) = 1`, `v(y) = 2`, `f = xt`; all `I_n = 0`; `V = K`; non-decreasing `A[t²]`, `f = t` | `xt²`: `m = 2`, `g = x`, `2·1 ≥ 2·1`; `t`: needs `0 ≥ v(g)` with `v(g) ≥ 1`, fails, and `t` is not integral; `xt`: `g = x`, `m = 1` works, `g = y` does not (existential needed); zero case: both sides say `f ∈ A`; trivial valuation: `1 ≤ 1`; `t` over `A[t²]`: `m = 2`, `g = 1`, and `t` is integral. Multiplicative form `v(f)^m ≤ v(g)^n` matches additive `m·v(f) ≥ n·v(g)` | holds; `γ_{R,v} = v(I_e)/e` since `g^e ∈ I_e^m` |
| 5.4 smooth pullback | `k[X², Y²] ⊆ k[X, Y]`; invertible `(f)` on normal `Y` | `(X², Y²)` closed below, not above (`XY`); `R_{v(f)} = ⊕ f^m t^m` | holds |
| 6.1 model | `k = 0`; `k = 1`; `w = (1, 2)` over `𝔽₂`; `c·w` | zero Rees algebra, `B_w = ∅`; `[𝔸¹_u/μ_w]`; stabiliser `μ₂` at `u = x′₁ = 0`; `c w·b ≥ m ⇔ w·b ≥ ⌈m/c⌉` | holds |
| 6.2 Checks | `𝔽_p(s)`, `x = a^p − s`; `x = a + a^p + a^{p+1}`; weights `(2, 3)` | all partials of `a^p − s − u^p x′` vanish at `u = 0`; `dx = (1 + a)^p da`, `x(−1) = −1`, slice singular at `(−1, −1)`; `I_{x,w,6} = (x³, x²y, y²)` | holds |
| 6.5 centres | `(x², y³)`; `(x^{1/2}, y^{1/2})` | `ℓ = 6`, `w = (3, 2)`; `ℓ = 1/2`, `w = (1, 1)` | holds |
| 7.1–7.3 | `(x², y²z, z³)`; `A = k[a, c]/(ac)`, `I = (a + cx)` | `u₁ = (3, 2, 2)`: values `6, 6, 6`; `u₂ = (1, 0, 2)`: `2, 2, 6`; cone of `(2,0,0)` has rays `e_y, e_z, u₁, u₂`, stabiliser `{s³t = 1}`; `c(a + cx′u) = c²x′u`, and `a·h(0) = c²x′` impossible modulo `a` | holds |
| 7.4 | `w = (2, 4)`; `n = 1`, `w = (2)` | `ℓ = 4`, `𝔞 = (x², y)`, normal `(1, 2)`, `b = 2`; `𝔞 = (x)`, no exceptional ray, `𝔸¹ ≠ [𝔸¹/μ₂]`; 7.5 gives `b̃ = d/gcd(d, 1) = d` | holds; `n ≥ 2` needed and present |
| Conventions, Rees and twisting | `x′_i = x_i t^{w_i}`; `𝒫(d) = Bμ_d` | `deg u = −1`, `t·u = t⁻¹u`, the source's action is the inverse (`abramovich-temkin-wlodarczyk2024` line 530); `R(d)₀ = R_d`, EquivariantIntersectionTheory convention 3 has the generator of `A(1)` in degree `−1`: same | consistent across 3.3, 4.1, 6.1, 7.3 |

**Sources: the sample.** All read at their locators; every one supports the statement as written.

- 0.2: Brenner–Schröer §2, opening paragraph (`brenner-schroer2003` line 236).
- 1.1: Abramovich–Temkin–Włodarczyk §3.1 (`abramovich-temkin-wlodarczyk2024` line 489); Quek §4.1
  (a), (c) (`quek2022` lines 792, 797); Abramovich–Hassett Definition 2.1.1; Quek–Rydh Proposition
  1.5.1 (`quek-rydh-weighted-blowups` line 342). Olsson §10.2.7 not read (attribution only).
- 1.2: ATW §3.5 (`abramovich-temkin-wlodarczyk2024` line 552); Quek, proof of Lemma 4.1 (`quek2022` line 889); Quek–Rydh Proposition 1.6.1 (i).
- 1.3: Quek–Rydh Proposition 1.6.1 (iii); ATW §3.1; Quek §4.1 (b).
- 1.5: Quek §4.1 (line 786, base an algebraic stack); ATW, openings of §2 and §3 (lines 374, 487).
- 2.2: Abramovich–Hassett, text after Definition 2.1.1 (coarse space, `P(dρ) ≃ P(ρ)`, gerbe banded
  by `μ_d`, the two representability criteria).
- 3.3: Quek–Rydh Remark 3.2.4 (line 1293); Abramovich–Quek Remark 3.5 (`abramovich-quek2024` line 960).
- 4.4: Quek §4.1 (d), (e); ATW, note after Definition 3.3.1 (line 516); Abramovich–Quek Remark 2.21.
- 4.5: Abramovich–Quek Remark 3.11 (line 1197); ATW §3.4 (line 533).
- 4.6: Abramovich–Quek Definition 3.4, §3.1.1, Remark 3.5.
- 5.1, 5.2: ATW §2.1, Definition 2.2.1 (1)–(3) and the two paragraphs after it; Quek §2 opening.
- 5.3: Quek Definition 2.5, Definition 2.7, Lemma 2.8, Proposition 2.9, Corollary 2.11 (stated
  there for varieties over a field, as the README says); ATW §2.3.
- 5.4: ATW Definition 3.3.1 (2); Quek §4.3.
- 7.4: Abramovich–Quek Example 2.10 (stated there for all `n`; the README's `n ≥ 2` is right).

Outside the sample I also opened Brenner–Schröer Lemmas 2.1, 2.4, 2.7, Example 2.8, Propositions
2.5, 3.1, 3.2; Abramovich–Hassett Definitions 2.1.2, 2.3.1, Lemmas 2.1.3, 2.3.6, §1.5; ATW
Definitions 2.4.1, 2.4.3, Lemma 2.4.4, Remark 2.4.2, Lemma 3.4.1; Abramovich–Quek Lemma A.1,
Remark 2.19; Alper Theorem 4.16 (i)–(iii): all as cited. No locator the author flagged as
unverified remains.

**Library declarations opened at the pins.** Tau Ceti: `TauCeti.coeffSubalgebra` and
`TauCeti.coeffSubalgebra.grade` (`RingTheory/GradedAlgebra/CoeffSubalgebra/Basic.lean`),
`reesAlgebra.grade`, `reesAlgebra_eq_coeffSubalgebra` (`RingTheory/ReesAlgebra/Grading.lean`),
`TauCeti.GradedAlgebra.exists_grade_mul_eq_pow` (`RingTheory/GradedAlgebra/Veronese.lean`; its
statement is `𝒜 (m * e′) = 𝒜 e′ ^ m` for `e ∣ e′`, `m ≠ 0`, as the README says),
`AlgebraicGeometry.Proj.toSpecCoeff`, `AlgebraicGeometry.Proj.isPullback_baseChange`
(`AlgebraicGeometry/ProjectiveSpectrum/BaseChange.lean`), `CategoryTheory.CommMon.relativeSpec`,
`relativeProj`, `relativeProjToBase`, `relativeProjTwistingSheaf`, `isProper_relativeProjToBase`
(hypotheses: finite type and `A₀` finite, as 1.4 uses), `QuasicoherentAlgebra`,
`GradedQuasicoherentAlgebra`, `gradedRelativeSpec`, `IdealSheafData.reesAlgebra`, `blowup`,
`blowupToBase`, `isEffectiveCartier_comap_blowupToBase`, `puncturedAffineSpace`,
`TauCeti.Comodule.isInternal_weightSpace`,
`TauCeti.DiagonalizableGroup.linearlyReductiveAffineGroupSchemeProperty_groupScheme`,
`TauCeti.Toric.Fan`, `starSubdivisionAlong`: all exist. Mathlib, by `#check`:
`GradedRing.GradeZero.isNoetherianRing` (it needs `CanonicallyOrderedAdd ι`, as the README says),
`SetLike.GradeZero.instAlgebraSubtypeMemOfNat`, `TensorProduct.toIntegralClosure_bijective_of_smooth`,
`IsLocalization.integralClosure`, `Polynomial.isIntegral_iff_isIntegral_coeff`,
`AlgebraicGeometry.Scheme.Hom.normalization`, `HomogeneousLocalization.Away`,
`AddSubgroup.FiniteIndex`, `IsRegularLocalRing`, `RingTheory.Sequence.IsRegular`,
`AlgebraicGeometry.Flat`, `LaurentPolynomial`, `MvPolynomial.weightedGradedAlgebra` (a `def`),
`AddGroup.FG`, `AddSubmonoid.FG`, `Subalgebra.FG`, `ValuationSubring.valuation`: all exist. The only
near-match, `is_noetherian_subring_closure`, is for a finite generating set and does not give 0.1.
No pinned declaration states any of the five theorems.

**Cross-roadmap citations resolved** (on main unless marked open): SchemeAndStackFoundations §§0.3,
0.20, 1.13, 1.15–1.23, 1.22a, 4.11 with `actionQuotient`, `quotientStack_algebraic`, `rootStack`,
`Stacks.QCoh`, `QCoh.presentationEquiv`, `IsCoarseModuliSpace`, `IsTame` and its
`.geometric_fibres`, `finite_quotient_coarse` (finite groups only: the gap is real),
`UniversallyClosedStack`, `IsProperStack` and its `.baseChange`, `SmoothLocal`,
`stack_presentation`, `setoid_criterion`, `Stacks.points`, `StackInGroupoids.ofSheaf`,
`relativeProj_veronese`, `IsGeometricQuotient`, and the Checks of §§0.3, 1.21, 1.23 that the README
quotes; GroupSchemesOverABase §§1.1, 1.4, 1.6; EquivariantIntersectionTheory Conventions 2–3, §§0.1
(for `ℤ` only: the gap is real), 0.3, 1.1, 1.4, 3.2; AlgebraicVectorBundles §4.1;
AlgebraicModuliForArithmeticGeometry §4.1 (`IsGerbe`, `relativeGerbe`);
FunctionFieldArithmeticPartII §2.1; GroebnerGeometry §4.2; DerivedDeRhamCohomology §1.16 (`F^i` in
degree `−i`, `deg t = 1`: the reversal stated in 3.3 is right); WeilConjectures §6.2;
AdicCoefficientsAndComparisonsPartII Layer PA.1, items 1.1–1.5; StableReduction §2.5;
HyperellipticCurves §0.2; NeronModelsAndSemistableAbelianVarieties §4.8; and, at their open heads,
IntegralClosureOfIdealsAndReductionsPartII §§5.2, 6.1, 6.2, 6.4, 6.7, 7.2–7.4, 11.4 (it does state
the finitely generated graded subalgebras of `R[t]`), 12.10; LocalUniformization §§1.1, 1.2 (the
truncation clause is there); ConeComplexesAndSubdivisions §§1.4, 3.1–3.3, 7.1, 7.2. The two names
an automatic search could not find, `IsTame.geometric_fibres` and `StackInGroupoids.ofSheaf`, are
both in SchemeAndStackFoundations (§1.23 and §1.18).

**Supplier order.** The dependency check reports `depcheck: 47 roadmaps, 208 edges, 0 problem(s)`:
no UPWARD or CYCLE line. Every supplier is on main or earlier in the merge order; none is on the
list of roadmaps never to cite. The proposed roadmaps under "Downstream consumers" and "Not in this
roadmap" are named as proposed and given no ownership.

**Declared gaps.** The three gaps appear with the same slugs in the plan and under "Exact supplier
contracts", each with a named supplier and section, a single precise need, and nothing the supplier,
Mathlib or Tau Ceti already provides (SchemeAndStackFoundations §1.23 proves
`finite_quotient_coarse` for finite groups; §1.22 has no algebra objects; EquivariantIntersectionTheory
§0.1 is for `ℤ`-gradings).

**Duplication and ownership.** A search of all roadmaps on main and at the open heads for weighted
projective stacks, the stack-theoretic Proj, idealistic exponents, valuative `ℚ`-ideals, cyclotomic
stacks, multi-weighted blow-ups, extended Rees algebras of filtrations and good moduli spaces finds
no other owner: IntegralClosureOfIdealsAndReductionsPartII and LocalUniformization each list weighted
blow-ups as outside their scope, ConeComplexesAndSubdivisions cites Abramovich–Quek only for fans.
The Veronese invariance and base change of the relative Proj are cited to their owners
(StableReduction §2.5; SchemeAndStackFoundations §0.3), not restated; the two Veronese statements of
`Suggested.lean` are consequences on specific carriers that neither states. No open pull request
changes this roadmap, drops an id it cites or defines one it cites.

Overlap check: read ToricWeakFactorization, LocalUniformization, EquivariantIntersectionTheory, ConeComplexesAndSubdivisions, StackPointsAndResidualGerbes, SchemeAndStackFoundations; nothing shared (gradings as `𝔾_m`-actions, unit degrees and change of group: EquivariantIntersectionTheory, cited; root stacks, coarse spaces, relative Proj: SchemeAndStackFoundations, cited; star subdivisions and normal fans: ConeComplexesAndSubdivisions, cited; monomial valuations: LocalUniformization, cited).

**Completeness.** Every layer ends with its dependencies; every target has its hypotheses and a
locator or a written-out route; the `*Needs:*` lines list what the statements use. No process
words, pull-request numbers, LaTeX delimiters or machine paths in the README, the Lean file or the
manifest. All thirteen works of the References are in the manifest.

Downstream use: blow-up of a reduced centre on a regular Noetherian scheme or Deligne–Mumford stack is regular, proper and birational, with the centre becoming `v(E)` (WeightedResolutionCharacteristicZero, from "Downstream consumers"), 8 clauses: regular scheme → Mathlib; valuative `ℚ`-ideal → 5.1 with AdicCoefficientsAndComparisonsPartII PA.1; centre → 6.5; Rees algebra `R_J̄` → 5.3, 6.2; `𝒫roj` → 1.1; regular atlas, smooth over a perfect field → 6.2; proper, isomorphism off `V(x)` → 4.1, 4.4; `f⁻¹J̄ = v(u)` → 6.3; stack base → 4.7, 6.5 with the gap on graded algebras.
Downstream use: the coarse space of `Bl_{x,w}Y` is the blow-up of `I_{x,w,d}` and is the toric star subdivision on `𝔸ⁿ` (WeakFactorizationOfBirationalMaps, same place), 5 clauses: weighted regular parameters → 6.2; coarse space → 1.3 with the gap on finite flat quotients; `e` and `I_{rd} = I_d^r` → 3.2, 6.3; blow-up of an ideal → Tau Ceti `IdealSheafData.blowup`, 4.3; toric scheme of the star subdivision → WeilConjectures §6.2, ConeComplexesAndSubdivisions §3.3, 6.4.
Downstream use: `isIntegral_coeffSubalgebra_iff` (the headline of Layer 5 in ring form), 5 clauses: domain, `FractionRing` → Mathlib; `⊕ I_n tⁿ` → `TauCeti.coeffSubalgebra`; finite generation → `Subalgebra.FG`; valuation rings over `A` → `ValuationSubring`; the inequality → `ValuationSubring.valuation`. It is in `Suggested.lean` and elaborates with no hypothesis beyond the README's.

Source independence: 36 passages compared with 7 sources (Abramovich–Temkin–Włodarczyk, Quek, Abramovich–Quek, Abramovich–Hassett, Brenner–Schröer, Quek–Rydh, Alper), none shared beyond statements the mathematics forces; largest share abramovich-quek2024, 31 of about 113 locators (quek2022 28, abramovich-temkin-wlodarczyk2024 25); contents compared with abramovich-quek2024 (§2 local aspects, §3 canonical aspects, §§4–5 resolution): independent, only Layer 7 draws on it and its order 7.1 → 7.2 → 7.3 is forced by its dependency lines; compared also with abramovich-temkin-wlodarczyk2024 (§2 valuative ideals and centres before §3 blow-ups, the reverse of Layers 1–4 before 5–6): independent.

Research link: Layers 1–6 are the foundations of the weighted resolution of singularities of Abramovich–Temkin–Włodarczyk (2024) and Quek (2022); Layer 7 those of Abramovich–Quek (2024); Layer 2 the weighted projective and cyclotomic stacks of Abramovich–Hassett (2011). Rests on the README's Summary and on the four texts, which I read.

## Not verifiable

- `olsson2016` §10.2.7, `mumford-fogarty-kirwan1994` (Definition 0.6, Theorem 1.1, Amplification
  1.3) and `wlodarczyk2023`: recorded as uncertified, texts not read. Each is cited for attribution
  only; no statement rests on them (the geometric quotient of 0.5 is routed through
  SchemeAndStackFoundations §1.17).
- The journal numbering of Brenner–Schröer was not compared with the arXiv numbering the README
  cites; the README and the manifest both say the arXiv numbering is used.
- Ownership was checked against the roadmaps on main and the open heads the search tools index; I
  did not read the packages of other board branches beyond their index, which lists none on this
  subject.

## Source issues

- **Gap** in brenner-schroer2003 at Example 2.8: the source says the ideal of relevant elements misbehaves under base change and offers this example; it should note that here the extended ideal already equals the irrelevant ideal `(x)`, only relevance of `x` changes; affects nothing.
- **Gap** in brenner-schroer2003 at Lemma 2.4, proof of the last assertion, printed page 8 of the arXiv version: the source says one may assume the submonoid saturated; it should add that the ring of the saturation is integral, hence finite, over the ring of the submonoid, then Artin–Tate; affects the proof.
- **Error** in abramovich-quek2024 at Example 2.10: the source says the weighted blow-up of affine `n`-space is the multi-weighted blow-up of the stated monomial ideal for all `n`; it should be for `n ≥ 2`, since for `n = 1` there is no exceptional ray; affects nothing.

## For the human reviewers

- Scope: `quek-rydh-weighted-blowups` is an unpublished manuscript (2022, two sections incomplete, on an author's page); the README cites it for proof routes only in 1.1–1.4, 3.3 and 4.2, each statement also having a published locator or a written route.
- Licence: every read source is recorded with licence class `operator-local`; `abramovich-hassett2011` was read in the copy on its second author's page. I could not classify these beyond what `packages/WeightedBlowUps/sources.toml` records.
- Not tested: three uncertified sources (`olsson2016`, `mumford-fogarty-kirwan1994`, `wlodarczyk2023`) were not read; they carry attributions only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b813be14dffaccd6a3485a0b941342854440a9f6", "job": "REV-PKG-WeightedBlowUps", "model": "fable", "worker": "chris-x29"} -->
