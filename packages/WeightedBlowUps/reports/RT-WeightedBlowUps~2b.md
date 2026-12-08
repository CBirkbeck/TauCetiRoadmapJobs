<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/27554#issuecomment-7512543606 -->
Red team round 2 pass b (claude) of 59ae19d

Verdict: accepted

**Source independence:** 14 passages compared with 5 sources (the definitions of 0.5, the route and Checks of 0.1 and the base-change Check of 0.5 with Brenner–Schröer §2 and §3 opening; 3.1, the definition of `γ_R` in 5.3 and the summary's valuative criterion with Quek §2.2; the Rees convention, the chart of 6.1, the root stacks of 6.1, the strict transform of 6.3 and the blow-up of 5.4 with Abramovich–Temkin–Włodarczyk §§3.3–3.5; 2.3 with Abramovich–Hassett §§2.2–2.3; 7.4 with Abramovich–Quek Example 2.10; two docstrings of `Suggested.lean`), none shared beyond a formula, a standard name or a definition of a dozen words; largest share abramovich-temkin-wlodarczyk2024, 33 of about 125 locators; contents compared with abramovich-temkin-wlodarczyk2024 (§2 valuative ideals and centres, §3 Proj, Rees algebras, local equations, toric picture): independent (graded rings, the stack-theoretic Proj and Rees algebras come first here, centres last; Layers 0, 2 and 7 have no counterpart there).

**Research link:** Layers 3–6 are the Rees algebras, valuative `ℚ`-ideals, centres and stack-theoretic weighted blow-ups in which Abramovich–Temkin–Włodarczyk (2024) and Quek (2022) state weighted resolution of singularities; Layer 7 is the multi-weighted blow-up of Abramovich–Quek (2024); Layer 0 the multigraded spectra of Brenner–Schröer (2003). Rests on the README summary and these four texts as read.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Accepted; three small corrections and one format note, none blocking. Every finding of round 1 is
repaired at this head, and no repair introduced an error. No new finding (no S-numbered remark).

Source independence: 14 passages compared with 5 sources (the definitions of 0.5, the route and Checks of 0.1 and the base-change Check of 0.5 with Brenner–Schröer §2 and §3 opening; 3.1, the definition of `γ_R` in 5.3 and the summary's valuative criterion with Quek §2.2; the Rees convention, the chart of 6.1, the root stacks of 6.1, the strict transform of 6.3 and the blow-up of 5.4 with Abramovich–Temkin–Włodarczyk §§3.3–3.5; 2.3 with Abramovich–Hassett §§2.2–2.3; 7.4 with Abramovich–Quek Example 2.10; two docstrings of `Suggested.lean`), none shared beyond a formula, a standard name or a definition of a dozen words; largest share abramovich-temkin-wlodarczyk2024, 33 of about 125 locators; contents compared with abramovich-temkin-wlodarczyk2024 (§2 valuative ideals and centres, §3 Proj, Rees algebras, local equations, toric picture): independent (graded rings, the stack-theoretic Proj and Rees algebras come first here, centres last; Layers 0, 2 and 7 have no counterpart there).

Research link: Layers 3–6 are the Rees algebras, valuative `ℚ`-ideals, centres and stack-theoretic weighted blow-ups in which Abramovich–Temkin–Włodarczyk (2024) and Quek (2022) state weighted resolution of singularities; Layer 7 is the multi-weighted blow-up of Abramovich–Quek (2024); Layer 0 the multigraded spectra of Brenner–Schröer (2003). Rests on the README summary and these four texts as read.

## Round 1 findings at this head

Ids are those of the round 1 repair report.

- **1a/F01 = 1b/C01 (route of 0.1 through the saturation): repaired.** The route now reads "The
  submonoid of `ℕ^I × ℕ^J` on which `(n, c) ↦ φ(n)` and `(n, c) ↦ ψ(c)` agree is finitely generated
  (Gordan's lemma, Mathlib `AddSubmonoid.fg_eqLocusM`), so its projection `φ⁻¹(N)` to `ℕ^I` is
  finitely generated" (README lines 138–141), with the Check on `⟨2, 3⟩` (lines 154–157). Recomputed:
  the equaliser monoid `{n = 2c₁ + 3c₂}` is free on `(2, 1, 0)`, `(3, 0, 1)`, its projection is
  `⟨2, 3⟩`, and the generators are `x²`, `x³`. The Mathlib theorem exists at the pin (the additive
  form of `Submonoid.fg_eqLocusM`, `Mathlib/GroupTheory/Finiteness.lean`): source a canonically
  ordered, well-quasi-ordered monoid, target cancellative; `ℕ^I × ℕ^J → M` meets both.
- **1a/F02 = 1b/F01 (non-isomorphism of the stacks in a docstring): repaired.** "For `R ≠ 0` and
  positive weights the weighted projective stacks `𝒫(d w)` and `𝒫(w)` are not isomorphic when
  `d ≥ 2`, their generic stabilisers being `μ_{d·gcd(w)}` and `μ_{gcd(w)}`" (`Suggested.lean` lines
  89–90). On `R = 0` and on `w = 0` the sentence now says nothing; on `w = (1, 2)`, `d = 2` the
  least stabiliser orders are `2` and `1`.
- **1a/C01 (HypergeometricMotives §6.3): repaired.** The roadmap is named nowhere in the README; the
  last Check of 2.2 (lines 574–576) and the last consumer bullet (lines 1419–1421) keep
  HyperellipticCurves §0.2 and NeronModelsAndSemistableAbelianVarieties §4.8, both of which build
  Mathlib's `Proj` of a weighted ring (read on main).
- **1a/C02 = 1b/C02 (Quek locators in 6.3): repaired.** The coarse-space item cites
  "(Abramovich–Temkin–Włodarczyk, §3.4)" (line 1147) and the last item
  "(Abramovich–Temkin–Włodarczyk, §3.4; Quek, text after Lemma 4.2, Lemma 4.3)" (lines 1160–1161).
  §3.4 of the first source states both the coarse space and `v(E) = (x_i^{1/w_i})`
  (`abramovich-temkin-wlodarczyk2024` lines 533–536).
- **1a/C03 (gerbe "banded by `μ_d`"): repaired.** The summary has "is a relative gerbe with
  relative inertia `μ_d`" (lines 24–25), as do the module docstring (lines 32–33), the theorem
  docstring (line 91) and the Check on `𝒫(2, 4) → 𝒫(1, 2)` (line 567); 2.2 states the same (lines
  553–554).
- **1a/N01 (numbering of two references): repaired.** "(cited in the published numbering)" and
  "(cited in the book numbering, which agrees with arXiv v1 for §1.5 and §§2.1–2.3)" (lines 1637,
  1639–1640).
- **1b/C03 (`[AddGroup.FG M]` on the submonoid theorem): repaired.** The binder is gone
  (`Suggested.lean` lines 76–79); README 0.1 states the theorem "for a grading by any abelian group
  `M`" and the route begins with `M′ = ⟨N⟩` (lines 125, 134–136). Checked on `M = ℚ`, `A = k[t]`
  with `t` of degree `1/2`, `N = ⟨1/3⟩`: `A_N = k[t²]`.
- **1b/N01 (Dependencies paragraphs): repaired.** "0.5 needs 0.1–0.3" (line 335); Layer 4 lists
  Layer 0 and SchemeAndStackFoundations §4.11 (line 883); Layer 5 lists §6.1 of
  IntegralClosureOfIdealsAndReductionsPartII (line 1043); Layer 6 reads "Layers 1–5" (line 1246).
- **1b/N02 (negative control for finite generation of `M`): repaired.** The Check on `k[ℚ]` (lines
  158–164). Recomputed: with `s = t^{1/n!}`, `s − 1` divides `sⁿ − 1`; a relation
  `s′^a − 1 = (s′^{an} − 1)h` in a Laurent ring would give exponent spread `a ≥ an`, impossible for
  `n ≥ 2`; the homogeneous ideals are `0` and `A`.

## C01 — The Check of 0.5 on base change of `A₊` gives an example in which `A₊` does commute with the base change

The Check (lines 313–315) says that the ideal `A₊` does not commute with base change, only its
radical, and offers `A = K[u][x, y, z]/(yz − ux)` with the base change to `K(u)`. A reader who
computes the two ideals there finds them equal, so the example shows only what its last clause says
(a non-relevant element can become relevant) and not the sentence it is attached to. Computation:
in `A`, `xz`, `xy` and `yz` are relevant (`A_{xz} = K[x^{±1}, z^{±1}, y]` has the units `x`, `z` of
degrees `e₁ + e₂`, `e₂`) and `x` is not, so `A₊ = (yz, xy, xz)`, as the source also records; over
`K(u)` the ring is `K(u)[y, z]` with `x = yz/u`, whose irrelevant ideal is `(yz) = (x)`; and the
extension of `(yz, xy, xz)` is `(yz, y²z/u, yz²/u) = (yz)`. The two agree.

The general sentence is true, and one changed example makes the Check test it. Take `M = ℤ² + ℤ·(½, ½)`,
`A = K[u][x, y, z, w]/(x² − yz − uw)` with `x` of degree `(½, ½)`, `y`, `z` of degrees `e₁`, `e₂`,
`w` of degree `e₁ + e₂`, so `A₀ = K[u]`, and the base change `u ↦ 0`. Over `K` the ring is
`K[x, y, z, w]/(x² − yz)` and `x` is relevant (inverting `x` inverts `y` and `z`). In `A` the
elements of degree `(½, ½)` are the `h(u)·x`, none relevant (the quotient of `A_{hx}` by `(y, z)` is
a nonzero ring graded in degrees `ℤ·(½, ½)`, so every homogeneous unit of `A_{hx}` has such a
degree), and the only other degree below `(½, ½)` is `0`, where the relevant elements are the
nilpotent ones, that is `0`; so `A₊` vanishes in that
degree and its image does not contain `x`; the radicals agree since `x² = yz` and `yz` is relevant
in `A`. Either use this example for the first sentence, or keep the present example and reword the
Check to what it shows ("a non-relevant element can become relevant after base change; here the
extended ideal is still the irrelevant ideal").

## C02 — The last statements of 6.2 and 6.3 use valuative `ℚ`-ideals on an integral `Y` that is not assumed Noetherian

In 6.2, "for `Y` integral and `k ≥ 1`, `I_{x,w} = R_γ`" (line 1118), and in 6.3, "for `Y` integral
and `k ≥ 1` … the preimage (5.2) of `γ`" (lines 1158–1159), refer to `R_γ` and to preimages, which
5.1–5.3 define on integral Noetherian schemes only (the Zariski–Riemann space of
AdicCoefficientsAndComparisonsPartII §PA.1 is that of a quasi-compact quasi-separated pointed
scheme). A regular scheme is locally Noetherian, not Noetherian, and 6.3 says in its first item that
`Y` need not be quasi-compact; on the affine line with infinitely many doubled origins, which is
integral and regular, neither statement has a meaning as written. Write "for `Y` integral
Noetherian and `k ≥ 1`" in both places; 6.5 already assumes it.

## C03 — In 6.4 the Tau Ceti declaration `TauCeti.Toric.Fan.starSubdivisionAlong` is listed with the gloss "the regular case", which does not say what it covers

The *Needs:* line of 6.4 (line 1185) lists the declaration after the star subdivision at
`v = Σ w_i e_i`. At the pin (`TauCeti/Geometry/Toric/Algebraic/Fan/StarSubdivision.lean`) it takes a
regular fan and one of its cones `σ` and subdivides at the sum of the primitive generators of the
rays of `σ`: it is the subdivision at `v` only for `w = (1, …, 1)`, the fan of the ordinary blow-up.
An implementer reading "the regular case" may take it for the subdivision at any `v` in a regular
fan, which is ConeComplexesAndSubdivisions §3.3's. Say "(the case `w = (1, …, 1)`)".

## N01 — In 5.1 the points of `ZR(Y)` are valuation rings together with a centre

Line 894 says the points are "the valuation rings of `K` with a centre on `Y`";
AdicCoefficientsAndComparisonsPartII §PA.1.3–PA.1.4 has pairs of a valuation ring and a morphism
`Spec 𝒪 → Y`, which the ring determines only for separated `Y`. Add "with a chosen centre", or
"(for separated `Y`)".

## Verified sound

Counts: 5 declarations of `Suggested.lean` read (every line); 39 README targets read (0.1–7.5, every
line of the README); 92 Checks read, of which 41 recomputed in this pass (those in the tables
below); 27 source locators opened in 4 cached sources; 16 supplier roadmaps opened (13 on main, 3 at
their open heads), 34 cited sections found under their headings and 21 read for the statement; 19
Tau Ceti and 9 Mathlib names opened at the pins.

**Dependency check.** Output: `depcheck: 45 roadmaps, 162 edges, 0 problem(s)`. No UPWARD, CYCLE or
`moved:` line. The suppliers not on main (IntegralClosureOfIdealsAndReductionsPartII,
LocalUniformization, ConeComplexesAndSubdivisions) are earlier in the merge order;
ToricWeakFactorization, which is later, is named only under what the roadmap does not treat.

**The pull request** changes only `packages/WeightedBlowUps/` (README, `Suggested.lean`, the gap list
of `design/plan.json`, `metadata.toml`, `sources.toml`, two reports). No machine path, pull-request
number or process word in the README, the Lean file or the manifest; `theorem` only; no
`set_option`; imports are `import Mathlib` and three existing `TauCeti.*` modules.

**Elaborated signatures.** No Lean was run (read-only pass). The elaborated types of the five
theorems, as recorded for this head, were compared with the README statements: the file has no
`variable` line, every binder is in its signature, `isNoetherianRing_subring_of_fg` has no
`AddGroup.FG` binder and `isNoetherianRing_tfae` has it; nothing changed.

**Running table: `Suggested.lean`.**

| Declaration (section; context) | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| `isNoetherianRing_tfae` (0.1; `AddCommGroup M`, `AddGroup.FG M`, `GradedRing 𝒜`) | `M` finite; `M = ℚ` (excluded); `k[x, y]`, degrees `1, −1` | `M` finite: chain condition makes `A₀` and each `A_m` Noetherian over `A₀` (`NA ∩ A_m = N`), so `A` is a finite `A₀`-module. `ℚ`: chain condition holds, `A` not Noetherian, so the binder is needed. `1, −1`: `A₀ = k[xy]`, generators `x, y` | true | none |
| `isNoetherianRing_subring_of_fg` (0.1; no finiteness of `M`) | `N = ⟨2, 3⟩`; `ℚ`-graded `k[t]`, `N = ⟨1/3⟩`; `N` not finitely generated in `ℤ²` | `k[x², x³]`; `k[t²]`; `k + x·k[x, y]` not Noetherian. `Subring.closure (⋃_{m∈N} A_m) = ⊕_{m∈N} A_m` since `0 ∈ N`, `N + N ⊆ N` | true | none |
| `exists_iso_weightedProj_smul` (2.2; `w : Fin (n+1) → ℕ`, `0 < d`) | `w` with a zero entry; `d = 0`; `(1, 2)`, `d = 2` | the degree `dm` piece for `d w` is the degree `m` piece for `w`, the others are `0`, for every `w`; `d = 0`: left side empty; `Proj k[x₀², x₁] = ℙ¹` on both sides | true | none |
| `exists_proj_coeffSubalgebra_iso_proj_reesAlgebra` (4.5; `SetLike.GradedMonoid I`, finite generation) | `I_n = A` for `n ∈ ⟨2, 3⟩`, else `0` (not decreasing); weights `(1, 2)`; `I_n = 0` for `n ≥ 1` | `e = 2`: `I_{2r} = A = I₂^r`, both sides `Spec A`; `e = 1` would fail at `d = 1` (`I₁ = 0`, left side `Spec A`, right side empty), so "multiples of some `e`" is needed. `(1, 2)`: `I_{2r} = (x², y)^r`, `I₂ ≠ I₁²`. Zero family: both empty. The library lemma used gives `𝒜(m e′) = (𝒜 e′)^m` for all `e ∣ e′`, `m ≠ 0`, under finite type over `𝒜 0` | true | none |
| `isIntegral_coeffSubalgebra_iff` (5.3; `IsDomain A`, finite generation) | `A` a field, `I_n = A` on `⟨2, 3⟩`; `I_n = 0` for `n ≥ 1`; `(x², y²)`, `f = xy·t` and `x·t`; an `m`, `g` with `I_e = 0` | field: only `V = K`, right side `1 ≤ 1`, left side `K[t]` integral over `K[t², t³]`. Zero family: right side forces `f_n = 0`, closure of `A` in `A[t]` is `A`. `xy·t`: `v(xy) ≥ min(v(x²), v(y²))`; `x·t`: order valuation gives `1 < 2`, both sides fail. `g ≠ 0` in `I_m` gives `g^e ∈ I_e^m`, so `I_e ≠ 0`. Multiplicative `v(f)^m ≤ v(g)^n` is additive `m·v(f) ≥ n·v(g)` | true | none |

**Running table: README targets** (values computed in this pass).

| Target | Instances and values | Result |
|---|---|---|
| 0.1 | Checks 1–4 recomputed: `A_ℕ = k[xy, x]`; `⟨2, 3⟩`; `k[ℚ]`; `k + x·k[x, y]` | sound |
| 0.2, 0.3 | homogeneous ideals of `R[x^{±1}]` are `I₀R[x^{±1}]`; `(A ⊗_{A₀} B)₀ = B`; `ℤ[i]/2 = 𝔽₂[ε]/(ε²)` with trivial action; tameness asks finite presentation, as the supplier's `IsTame` does | sound |
| 0.4 | `ℤ[x^{±1}]`, `deg x = d`: `⊕_{α∈dℤ} ℤ v^α ≅ A`; `M = ℤ/2`: the point `r² = 1` | sound |
| 0.5 | `ℕ`-grading: a homogeneous unit of positive degree would have an inverse of negative degree, so relevant = positive degree or nilpotent, and `A₊` has the radical of `⊕_{n≥1} A_n`; doubled origin for degrees `1, −1`; gluing with `n = 0` fails; base-change Check: C01 | sound, C01 |
| 1.1–1.5 | `𝒪_X[T]`, `deg T = 1, 2`: `X`, `Bμ₂`; diagonal: `s^d`, `s^{−e}` and `g^{−d}` are images, `s` integral; finiteness of 1.4 by graded Nakayama; `k[u, z]`: `𝔸¹`; `B𝔾_m`, `Sym ℒ` | sound |
| 2.1–2.3 | least stabiliser orders `gcd(w)` and `d·gcd(w)`; `P(2, 3)`: sixth Veronese `k[a³, b²]`; `P(1, 1, 2)`; a separated stack with stabilisers `μ_n` has finite inertia; `ℤ/2 ≇ μ₂` over `𝔽₂` | sound |
| 3.1–3.5 | `⌈√m⌉ + ⌈√n⌉ ≥ ⌈√(m+n)⌉` and `⌈√(rd)⌉ ≠ r⌈√d⌉`; `t⁻¹ = g t^{n−1}/f`; degree `n` of `I^ext/(u)` is `I_n/I_{n+1}`; closure is decreasing; finiteness over a reduced Nagata ring (also when `I₁` vanishes on a component: `k × k`, `I_n = k × 0`) | sound |
| 4.1–4.7 | `u` a nonzerodivisor on each chart; `(x^{⌈n/2⌉})`: `[𝔸¹_u/μ₂]`; total against strict transform of a line; `(m/ℓ)P ⊇ ((m+1)/ℓ)P`; charts at vertices cover (a lattice point of `KmP` is a vertex plus a lattice point of `(Km − 1)P` for `K` large); `𝔞₆ = (x², xy², y³)` | sound |
| 5.1–5.4 | `(x^{1/2}, y^{1/3})`: `I_γ = (x, y)`, `I_{6γ} = (x³, x²y, y²)`, equal to `I_{(2,3),6}` of 6.2; `A[f t²]` is not decreasing but its closure is `R_γ`; `k[X², Y²] ⊆ k[X, Y]` | sound |
| 6.1–6.5 | generators `x_i t^j`; `I_{cw,m} = I_{w,⌈m/c⌉}`; `ℤ[X]/I_{w,m}` is finite free, so all subquotients are `ℤ[X]/(X)`; monomial prime filtration over `ℤ`; `a + a^p + a^{p+1}`: derivative `(1 + a)^p`, value `−1` at `−1`; smoothness over a perfect field also where some `x_j` is a unit with `dx_j = 0` (there the blow-up is `Y`); determinants `1`, `2` for `(1, 2)`; `ℓ = 6`, `w = (3, 2)`; Noetherian hypothesis: C02 | sound, C02 |
| 7.1–7.5 | degree of `x_i ↦ x′_i ∏ x′_ρ^{b_ρ u_{ρ,i}}` is `0`; `(x², y³, z³)`: one exceptional facet; vertex `(2, 0, 0)` of `(x², y²z, z³)` on four facets, stabiliser `s³t = 1`; containment in a principal ideal on the complement of `V(J_Σ)` extends (no variable divides every `x′_σ`); `x² + z ↦ u₁²u₂²(x′²u₁⁴ + z′)`; `k[a, c]/(ac)`; `b̃ = ℓ/gcd(ℓ, N)` unchanged under `ℓ ↦ rℓ`; `n = 1`: `b̃ = d`, `t⁻¹ ↦ x′` | sound |

**Suppliers, resolved at main or at the open heads.** SchemeAndStackFoundations §§0.3, 0.20,
1.13–1.23, 1.22a, 4.11, with `relativeProj_veronese`, `StackInGroupoids.ofSheaf`,
`QCoh.presentationEquiv`, `stack_presentation`, `setoid_criterion`, `SmoothLocal`,
`IsProperStack` with `.baseChange`, `UniversallyClosedStack`, `rootStack`, `actionQuotient`,
`quotientStack_algebraic`, `IsCoarseModuliSpace`, `IsGeometricQuotient`, `finite_quotient_coarse`,
`IsTame` with `.geometric_fibres`, and the Checks cited from §§0.3, 1.21 and 1.23; StableReduction
§2.5 (Veronese invariance and base change for every graded quasi-coherent algebra);
EquivariantIntersectionTheory Conventions 2–3, §§0.1, 0.3, 1.4, 3.2; GroupSchemesOverABase §§1.1,
1.4, 1.6; AlgebraicVectorBundles §4.1; AlgebraicModuliForArithmeticGeometry §4.1 (`IsGerbe`,
`relativeGerbe`); FunctionFieldArithmeticPartII §2.1; GroebnerGeometry §4.2;
DerivedDeRhamCohomology §1.16 (degree `−i` term `F^i`, `t` of degree `1`); WeilConjectures §6.2;
AdicCoefficientsAndComparisonsPartII Layer PA.1; IntegralClosureOfIdealsAndReductionsPartII §§5.2,
6.1, 6.2, 6.4, 6.7, 7.2–7.4, 11.4 (which names finitely generated graded subalgebras of `R[t]`),
12.10; LocalUniformization §§1.1, 1.2 (truncation clause); ConeComplexesAndSubdivisions §§1.4,
3.1–3.3, 7.1, 7.2 (with the multiplicity-2 Check); HyperellipticCurves §0.2.

**Declared gaps.** The three slugs stand in the plan's `gaps` and in the supplier contracts with the
same suppliers and sections. Each is real: §1.23 states `finite_quotient_coarse` for a finite
group; §0.1 of EquivariantIntersectionTheory has `homogeneousUnitDegrees 𝒜 : AddSubgroup ℤ`; §1.22
has modules, not graded algebra objects. Each `needs` is one statement with its hypotheses.

**Libraries at the pins.** Opened: `TauCeti.GradedAlgebra.exists_grade_mul_eq_pow`,
`TauCeti.coeffSubalgebra` and `.grade`, `reesAlgebra.grade`, `reesAlgebra_eq_coeffSubalgebra`,
`AlgebraicGeometry.Proj.toSpecCoeff`, `.isPullback_baseChange`, `CategoryTheory.CommMon.relativeSpec`,
`relativeProj`, `relativeProjToBase`, `relativeProjTwistingSheaf`, `isProper_relativeProjToBase`,
`GradedQuasicoherentAlgebra`, `gradedRelativeSpec`, `IdealSheafData.reesAlgebra`,
`isEffectiveCartier_comap_blowupToBase`, `TauCeti.puncturedAffineSpace`,
`TauCeti.Comodule.isInternal_weightSpace`,
`TauCeti.DiagonalizableGroup.linearlyReductiveAffineGroupSchemeProperty_groupScheme`,
`TauCeti.Toric.Fan.starSubdivisionAlong`; Mathlib `AddSubmonoid.fg_eqLocusM`,
`Algebra.FiniteType.isNoetherianRing`, `GradedRing.GradeZero.isNoetherianRing`,
`SetLike.GradeZero.instAlgebraSubtypeMemOfNat`, `MvPolynomial.weightedGradedAlgebra`,
`Polynomial.isIntegral_iff_isIntegral_coeff`, `IsLocalization.integralClosure`,
`TensorProduct.toIntegralClosure_bijective_of_smooth`, `Scheme.Hom.normalization`. Neither library
has algebraic stacks, quotient stacks, gerbes, coarse moduli spaces or Zariski–Riemann spaces, as
the module docstring says, and neither has an invariance of `Proj` under Veronese subrings, so the
two `Proj` theorems restate nothing.

**Headlines and padding.** The four headline groups are each stated (0.1 both parts, the Veronese
invariance of 2.2, the affine form of 4.5, the ring form of 5.3) or named in the module docstring
with the missing carrier. None of the five theorems follows from one library lemma; no definition,
`example` or sorry'd data.

**Ownership.** Searched by object on main and at the heads of the open roadmap pull requests:
weighted projective stacks, weighted and multi-weighted blow-ups, the stack-theoretic Proj,
idealistic exponents, cyclotomic stacks, the multigraded homogeneous spectrum, and the five Lean
names. No second owner; the three open roadmaps that mention weighted blow-ups
(IntegralClosureOfIdealsAndReductionsPartII, LocalUniformization, ConeComplexesAndSubdivisions) do
so as a consumer or in a reference, and state none of these objects.

**Sources.** Opened: Brenner–Schröer §2 opening, Lemmas 2.1, 2.4 (statement), 2.7, Definition 2.2,
Example 2.8, Propositions 2.5, 3.1, 3.2 and the doubled-origin example; Abramovich–Temkin–Włodarczyk
§§3.2–3.5, Definition 3.3.1 with the note after it, Lemma 3.4.1; Quek Definitions 2.5, 2.7, the
definition of `γ_R`, Corollary 2.11, Notation 2.12; Abramovich–Hassett Definitions 2.1.1, 2.1.2,
2.3.1, Lemmas 2.1.3, 2.3.6. Each supports the statement it is cited for (the Check of C01 apart).

## Not verifiable

- Olsson §10.2.7, Mumford–Fogarty–Kirwan and Włodarczyk's Oberwolfach text: uncertified, no text.
- The locators not reopened in this pass (most of Abramovich–Quek, Quek §4, Alper, Quek–Rydh) rest
  on round 1, which opened them.
- Elaboration: no Lean was run; the elaborated types are those recorded for this head.
- Whether each supplier's own statement is true was not re-derived.

## Source issues

- **Gap** in brenner-schroer2003 at Example 2.8, printed page 9: the source says the example shows that the ideal generated by the relevant elements behaves badly under base change; it should note that the two ideals it lists agree after extension, both being generated by `x`; affects nothing.

## For the human reviewers

- **Licence.** `quek-rydh-weighted-blowups` is an unpublished manuscript (README References, lines 1646–1647); six targets (1.1–1.4, 3.3, 4.2) cite it for proof routes, each written out in the README.
- **Scope.** The README leaves out cobordant blow-ups and weighted normal cones as "treated only in an unpublished manuscript and a preprint" (lines 1484–1486) while taking routes from the same manuscript.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "59ae19da6205ac839d2b6e4f65b266630496df6d", "job": "RT-WeightedBlowUps~2b", "model": "fable", "worker": "chris-x26"} -->
