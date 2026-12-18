# Review of FatouComponentsOfRationalMaps (pull request #7223 at 1f19518)
**Verdict:** needs changes

**Summary.** The roadmap needs changes; there are six findings. On the mathematics: the statements of §§4.4–4.5 about "an attracting petal" fail for petals as §4.3 defines them. §5.4 counts parabolic cycles of components using a critical-point statement that §4.5 never makes. The degree item of §0.2 drops "nonconstant". A Check in §1.3 gives a false diameter bound. On `Suggested.lean`: two headline theorems that can be stated at the pins (§2.1 and §4.6) are missing, and `finsum_localMultiplicity_sub_one` restates Riemann–Hurwitz over the sphere, which pinned Tau Ceti already proves. There are also five small corrections and two format notes. The scope is not in question; the humans only have two prior-art facts to note.

## R01 (P2) — The Fatou-coordinate statements of §4.4 and the petal-basin clause of §4.5 are false for attracting petals as §4.3 defines them

An implementer who takes §4.3's definition literally (any connected open `P` with `g(closure P) ⊆ P ∪ {0}` and `⋂ g^[k](closure P) = {0}`, line 636) cannot prove §4.4 (lines 673–678) as stated: neither uniqueness, nor the half-plane, nor surjectivity holds. Here is a counterexample. Take `g(z) = z/(1 + z)`, which is `w ↦ w + 1` in `w = 1/z`, and `W = {u + iv : u > R, |v| < 1 − 1/u}` with `R` large. Since `1 − 1/(u − 1) < 1 − 1/u`, the closure of `W` translated by 1 lies in `W`, so `P = 1/W` is an attracting petal in the sense of §4.3.

- The Fatou coordinate `α = 1/z` maps `P` onto `W`, which lies in the strip `|Im w| < 1`, so `α(P)` contains no right half-plane.
- `α + 10⁻⁴ sin(2πα)` is a second injective solution of `α(g(z)) = α(z) + 1` and does not differ from `α` by a constant. `W` is convex, and on it `|2π·10⁻⁴ cos 2πw| ≤ 0.17`, so the map is injective.
- The extension to the basin `{z : g^[k](z) ∈ P for some k}` takes values in the strip, so it is not surjective.
- That basin is not a union of Fatou components, which falsifies the clause of §4.5 at line 702.

Milnor's Theorem 7.7 (milnor-1990 line 1487) makes the half-plane claim only "with suitable choice of U", for the petals built in the proof of the flower theorem. The smallest repair is to state §4.4, and the basin clause of §4.5, for an attracting petal that contains, near `0`, a sector about an attracting direction, as the petals of §4.3's Directions item do. For such petals the quotient is the whole cylinder.

## R02 (P2) — §5.4 bounds the cycles of components of parabolic type by a per-component critical-point statement that §4.5 does not make

Without this statement the bound of §5.4, which QuasiconformalDeformationsOfRationalMaps §5.5 consumes, is unsupported. The route of §5.4 (line 913) says that distinct cycles of components "contain critical points in disjoint sets of components (§4.5)". But §4.5 (lines 708–709) gives one critical point for the whole immediate basin of a parabolic cycle, and that basin can contain several cycles of components.

Example: `f(z) = z + z³` at `0` has `n = 2` petals along `iℝ`. They lie in two different invariant components: a conjugation-symmetric component containing both petals would meet `ℝ`, and real points other than `0` escape to `∞`. So §4.5 yields one critical point for two cycles of components, where §5.4 needs one in each; here `±i/√3` are the critical points, one in each component.

The repair is to add the per-petal statement to the critical-point item of §4.5: the Fatou component containing each attracting petal contains a critical point of `f^[qm]`, and hence its cycle of components contains a critical point of `f`. This is Milnor's Corollary 7.10, which §4.5 already cites, and §4.5's own route proves it petal by petal.

## R03 (P2) — The degree item of §0.2 omits the hypothesis that `g` is nonconstant

As stated, the item is false when `U` is the whole sphere. Take `U = V = OnePoint ℂ` and `g ≡ 0`. This `g` is holomorphic with `g(U) ⊆ V` and is proper (a continuous map from a compact space to a Hausdorff space is proper), yet it is constant and not surjective, and every fibre sum is `0`, not positive (line 172). The Tau Ceti theorem the item invokes, `TauCeti.RiemannSurface.isLocallyConstant_fiberMultiplicitySum_of_isProperMap`, assumes `∀ x, ¬ EventuallyConst f (𝓝 x)`. The repair is to add "nonconstant" to the hypotheses of §0.2 (or require `U ≠ OnePoint ℂ`).

## R04 (P2) — The first Check of §1.3 states a false bound for the diameter of a hyperbolic ball

The Check (line 338) asserts that the ball of radius `r` about `z` has Euclidean diameter at most `2 tanh(r)(1 − |z|²)`. With `z = 1/2` and `tanh r = 1/2`, the ball meets `ℝ` in `[0, 4/5]`. Its diameter is `0.8`, larger than the claimed `0.75`. In general the ball is the Euclidean disc of diameter `2t(1 − |z|²)/(1 − t²|z|²)`, with `t = tanh r`, which is at least the claimed value. Write "equal to `2 tanh r (1 − |z|²)/(1 − tanh² r · |z|²)`, hence at most `sinh(2r)(1 − |z|²)`"; this still tends to `0`, which is what the Check is for.

## R05 (P2) — Two headline theorems of the Summary can be stated at the pins but are absent from `Suggested.lean`, and its docstring does not mention them

The Summary names the classification of self-maps of a hyperbolic domain (§2.1) and the cycle bounds `2d − 2`, `4d − 4` and `6d − 6` (§4.6) as headline theorems. Neither is stated, so the acceptance test does not test them. Both statements elaborate against the file's own definitions with no new carrier. For §2.1, the four cases are written with `multiplier`, compact sets, `EqOn g^[q] id U` and `IsRotationDomain g U 1 S` for the three model sets. For §4.6:

```lean
theorem ncard_nonrepelling_cycles {f : OnePoint ℂ → OnePoint ℂ}
    (hf : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) f) (hd : 2 ≤ TauCeti.RiemannSurface.degree f) :
    {c : Set (OnePoint ℂ) | ∃ x, 0 < minimalPeriod f x ∧ c = range (fun k : ℕ => f^[k] x) ∧
      ‖multiplier f^[minimalPeriod f x] x‖ ≤ 1}.encard ≤
      (6 * TauCeti.RiemannSurface.degree f - 6 : ℕ) := by
  sorry
```

Add both. If the author holds that either cannot be stated, the module docstring should name it and the missing carrier.

## R06 (P2) — `finsum_localMultiplicity_sub_one` restates Riemann–Hurwitz over the sphere, which pinned Tau Ceti proves

A new roadmap cites what the library already has instead of restating it. In Tau Ceti:

- `TauCeti.RiemannSurface.ramificationDegree` (`Analysis/Complex/RiemannSurface/Ramification.lean`) is, by definition, `∑ᶠ x, (localMultiplicity f x - 1)`, the left side of this declaration (line 69).
- `TauCeti.RiemannSurface.FiniteHolomorphicMap.eulerChar_eq_two_mul_degree_sub_ramificationDegree` (`Analysis/Complex/RiemannSurface/Branch/Sphere.lean`) gives `χ(X) = 2 deg f − R(f)` for a finite holomorphic map from a compact Riemann surface `X` to the sphere.
- `eulerChar_onePoint` gives `χ(OnePoint ℂ) = 2`.
- `FiniteHolomorphicMap.ofMDifferentiable` turns a nonconstant holomorphic self-map of the sphere into such a map.

So `R(f) = 2d − 2` is a few-line specialization. The repair is to cite these declarations in §0.1 and under "From Tau Ceti", and to remove the declaration from `Suggested.lean`. QuasiconformalDeformationsOfRationalMaps does not use it.

## C01 — The third Check of §0.1 compares the wrong maps

The Check (line 159) contrasts `P = X, Q = X` with "the identity map, the sphere map of `P = X, Q = 1`". But `X/X` is the constant `1`, not the identity. The contrast the Check intends needs `P = X², Q = X`: the formula would send `0` to `∞`, while the reduced fraction `X/1` sends `0` to `0`.

## C02 — The last Check of §5.1 is wrong for Siegel discs and unclear about the map it names

For a Siegel disc the rotation number is determined modulo integers, not up to sign. Any two linearizing maps `U → 𝔻` differ by a disc automorphism that fixes `0`, which is a rotation. Only on a Herman ring do `h` and `r/h` give `t` and `−t`. The clause "`w ↦ 1/w̄` composed with conjugation is not holomorphic" is also unclear: `1/w̄` followed by complex conjugation is `1/w`, which is holomorphic. Restrict the sign ambiguity to Herman rings, and either drop the clause or say which map it means (lines 838–841).

## C03 — Three claims carry locators that do not contain them

- **§4.2, extension of `|φ|` (line 611).** Milnor's Theorem 6.7 in the cited arXiv version gives only the local theorem; the Caution after it says that `φ` need not extend, and nothing about `|φ|`. Either cite a place that proves the extension, or say it follows from `|φ(z)| = |φ(f^[k] z)|^(n^(−k))`.
- **§4.1, Parameters item (line 593).** This is Milnor's Remark 6.2, which the locator list (Theorem 6.1, Corollaries 6.4 and 6.5) omits.
- **§3.2, "the constant belongs to `J`" (line 511).** This clause is not in Zakeri §2, which shows only that the limits are constant. It is the README's own claim, proved by its route; say so.

## C04 — The deck-group item of §1.1 restates ConformalMappingPartII §1.6

ConformalMappingPartII §1.6 states that the deck transformations of a pointed cover `F` of a plane domain are holomorphic disc automorphisms acting freely, with quotient `Ω`. Since `π = m⁻¹ ∘ F`, the two covers have the same deck group, so the item at lines 239–242 re-plans that section. Cite ConformalMappingPartII §1.6 on the *Needs:* line of §1.1 and keep only what is new here: that `U` is simply connected exactly when the deck group is trivial.

## C05 — `juliaSet` in `Suggested.lean` is used by no statement

`juliaSet` (line 42) appears in no theorem of this file or of QuasiconformalDeformationsOfRationalMaps' file, so it is a definition that no headline needs. Remove it, or use it, for example by stating the `ψ(0) ∈ F` step of §5.2 with it.

## N01 — Three library locations in the supplier contracts are wrong

`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq` is declared in `Mathlib/Analysis/Analytic/IsolatedZeros.lean`, not `Uniqueness.lean`. `RatFunc` is declared in `Mathlib/FieldTheory/RatFunc/Defs.lean`. `PoincareDisc.instMetricSpace` is `TauCeti.PoincareDisc.instMetricSpace` (lines 997–1003 and 1035–1036).

## N02 — §5.1 cites no source

§5.1 (line 799) defines the five types with no locator. Milnor's Lemma 8.1 (Siegel disk), the definition that opens §12 (Herman ring) and the discussion after Theorem 13.1 give them.

## Questions for the author

- Where in the no-wandering-domains repository is `exists_wandering_injective_package` (line 1107)? Its landing page lists other declarations (`montel_caratheodory_sphere`, `hyperbolicDistDisk_schwarzPick`, `sullivan_no_wandering_domains`). I did not search its source, so I could not confirm the name or what it states.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 formula; `existsUnique_continuous_eq_eval_div`, `mdifferentiable_and_degree_of_eq_eval_div` | `P=0,Q=1`; `P=1,Q=X²`; `P=X²,Q=1` | constant `0`, degree `0 = max(0,0)`; `0↦∞, ∞↦0`, degree 2; `∞↦∞`, degree 2 | holds; uniqueness by density of `{Q ≠ 0}` | none |
| 0.1 third Check | `X/X`, `X²/X` | `X/X` is constant `1`; `X²/X` gives `0↦∞` against `X/1`, `0↦0` | mislabelled | C01 |
| 0.1 `finsum_localMultiplicity_sub_one` | `z²`, `1/z²`, a Möbius map | `R = 2, 2, 0 = 2d − 2`; equals Tau Ceti's `R(f)` with `χ(ℙ¹)=2` | true; duplicates library | R06 |
| 0.2 degree item | `U=V=ℙ¹, g≡0`; `z²` on `𝔻` | constant proper map, image `{0} ≠ V`; fibre sum 2 everywhere | fails in degenerate case | R03 |
| 0.2 Checks | `z²` on `𝔻∖{0}`; `V = D(1,1/2)` | covering of degree 2; `V` avoids `0, ∞`, two components of degree 1 | holds | none |
| 1.2 Schwarz–Pick dichotomy | `z²` on `𝔻`; `z²` on `𝔻∖{0}`; inclusion `𝔻∖{0}⊆𝔻` | `g′(0)=0`, strict; `d(g z, g(−z)) = 0`, covering; strict | holds (Milnor 2.2 and lifting) | none |
| 1.2 Check `D(0,2)` | `π(z)=2z` | `d(0,1) = artanh(1/2)`; `R = 2`, density `1/2` | holds | none |
| 1.3 first Check | `z=1/2, tanh r=1/2` | ball meets `ℝ` in `[0, 4/5]`, diameter `0.8 > 0.75` claimed | false | R04 |
| 1.3 normality | `z/(n+1)`; `(z+a_n)/(1+a_n z)`, `a_n→1` | limit `0 ∈ U`; limit `1 ∈ ∂U` | holds (Milnor 2.5) | none |
| 2.1 four cases | `z²` on `𝔻`; `(z+½)/(1+z/2)`; `−z`; `e^{2πi√2}z` on annulus; `z²` on `𝔻∖{0}` | (a) multiplier 0; (b) `g′(1)=1/3, g′(−1)=3`; (c) `q=2`; (d); (b) | exclusive, holds | none |
| 2.2 boundary fixed point | `(z+½)/(1+z/2)` on `𝔻` | orbits tend to `1`, attracting there; `−1` repelling | holds (Addendum 4.4) | none |
| 2.3 snail (Lean) | `z/2`, `2^{−t}`; `z/(1+z)`, `1/(1+t)`; `−z` | `λ=1/2`; `g(p(t)) = 1/(2+t)`, `λ=1`; `p(t+2)=p(t)` contradicts `p→0` | holds | none |
| 3.1 images (Lean) | `z²`; `z²−1` | degrees 2, 2, `δ` sum `2`; `U₀→U₋₁` degree 2, `U₋₁→U₀` degree 1, preimage `1+1=d` | holds | none |
| 3.2 limit functions | `z²`, `K=[1/2,2]` | periodic `𝔻` has limit `0 ∈ F`; `f^n(K)` near `0` and near `∞` | holds | none |
| 3.3 Baker (Lean) | Herman's `f₁ = z−1+e^{−z}+2πi` | `g(2πik)=2πik`, `g′(2πik)=0`; `f₁(U_k) ⊆ U_{k+1}` (Bergweiler §4.5) | consistent | none |
| 4.1 Koenigs (Lean) | `z/(2−z)`, `φ=z/(1−z)` | `φ(g z) = z/(2−2z) = φ/2`, `φ′(0)=1` | holds | none |
| 4.2 Böttcher (Lean) | `zⁿ, φ=ζz`; `2z², φ=2z` | `(ζz)ⁿ = ζzⁿ` iff `ζ^{n−1}=1`; `φ(g) = 4z² = φ²` | holds | none |
| 4.3 flower Checks | `z/(1+z)`; `z+z³`; `−z+z²` | disc is `Re w > 1/(2r)`; attracting directions `iℝ`; `g₁∘g₁ = z−2z³+z⁴` | holds | none |
| 4.4 Fatou coordinates | `z/(1+z)`, petal `1/W`, `W={u>R, |v|<1−1/u}` | `α(P)=W` in a strip; `α+10⁻⁴sin2πα` second univalent solution | false for general petals | R01 |
| 4.5 critical points, used by 5.4 | `z+z³` at `0` | two invariant components containing `±i/√3`; §4.5 gives one point for both | gap | R02 |
| 4.6 counts | `z²`; `z²+¼` | two attracting cycles; parabolic `½` plus `∞`: `2 = 2d−2` | holds (Milnor 10.4, 10.6) | none |
| 4.7 Siegel/Cremer | `λz+z²`, `t` rational | parabolic, in `J`, neither type | holds (Milnor 8.1) | none |
| 5.1 types and Checks | Blaschke `z(z−½)/(1−z/2)`; Herman `r/h`; Siegel | multiplier `−1/2`; `r/h` gives `−t`; Siegel `t` fixed mod 1 | Check partly wrong | C02 |
| 5.2 classification (Lean) | `z²`; `z²+¼`; `z²−1`, `p=2`; Möbius rotation; Lattès | superattracting; parabolic `x₀=½`, multiplier 1; superattracting; not hyperbolic; no component | holds (Milnor 13.1) | none |
| 5.3 boundaries | Herman ring, complement `E₁ ⊔ E₂` | `∂U = ∂E₁ ⊔ ∂E₂`, each a nondegenerate continuum since `J` is perfect | holds (Milnor 12.7) | none |
| `multiplier` (Lean) | `z²` at `∞` and at `1` | chart `invChart`: `w²`, derivative `0`; `affineChart`: `2` | agrees with ArithmeticDynamics §0.33 | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | ArithmeticDynamics §0.18 | yes | yes | `RationalMap`, degree, `toRatFunc` injective on degree ≥ 1 |
| 0.1 | ArithmeticDynamics §0.19 | yes | yes | `toEnd` on `ℙ K (Fin 2 → K)` |
| 0.1 | ArithmeticDynamics §0.21 | yes | yes | units are `PGL(2, K)` |
| 0.1 | ArithmeticDynamics §0.31 | yes | yes | `criticalPoints`, `2d − 2` in characteristic 0 |
| 0.1 | ArithmeticDynamics §0.33 | yes | yes | multiplier at a fixed point, chart `1/z` at `∞` |
| 0.1, 3.1, 3.2, 4.5, 4.7, 5.3 | ArithmeticDynamics §2.18 | yes | yes | `classicalFatou`, transport by uniform equivalence |
| 0.1, 4.1, 4.2, 4.5–4.7, 5.1 | ArithmeticDynamics §2.23a | yes | yes | classes of cycles, `e_f` |
| 0.1, 3.1–3.3, 5.1 | ArithmeticDynamics §2.28a | yes | yes | components, `U_n`, wandering |
| 1.3, 3.3, 5.2, 5.3 | ArithmeticDynamics §2.8 | yes | yes | spherical Montel on plane domains; sphere domains via charts |
| 4.5, 4.6 | ArithmeticDynamics §2.14 | yes | yes | cycle multiplier |
| 3.1, 4.5, 5.2 | ArithmeticDynamics §2.28 | yes | yes | complete invariance, iterates, Möbius conjugation |
| 3.1, 4.5, 5.2, 5.3 | ArithmeticDynamics §2.47 | yes | yes | `J` nonempty and perfect |
| 5.3 | ArithmeticDynamics §2.35 | yes | yes | repelling cycles dense in `J` |
| 4.2 | ArithmeticDynamics §3.18 | yes | yes | Böttcher coordinate of `z^d + c` at `∞` |
| 1.1 | ConformalMappingPartII §1.1 | yes | yes | `PointedCover.exists_cover` |
| 1.1 | ConformalMappingPartII §1.2 | yes | yes | rotation uniqueness; disc lifting (general lifting via Tau Ceti) |
| 1.2 | ConformalMappingPartII §§1.3, 1.4, 1.5 | yes | yes | conformal radius, extremality, monotonicity |

- Downstream use: classification of periodic components (5.2, from the Summary and the consumer QuasiconformalDeformationsOfRationalMaps §5.5), 6 clauses. Rational map → Tau Ceti `OnePoint.instChartedSpace`, `TauCeti.RiemannSurface.degree`. Fatou component → ArithmeticDynamics §§2.18, 2.28a (`fatouSet`, `IsFatouComponent`). `f^[p](U) = U` → §3.1. Multiplier → `multiplier` (`mfderiv`). Five types → §5.1. Route → §§2.1–2.3, 4.5 and ArithmeticDynamics §§2.8, 2.47.
- Downstream use: Baker's lemma (3.3, consumed by QuasiconformalDeformationsOfRationalMaps §§3.1–3.3), 4 clauses. Wandering → ArithmeticDynamics §2.28a with §3.1. Simply connected → Mathlib `IsSimplyConnected`. Injective → §0.2. Route → §§3.1, 3.2, ArithmeticDynamics §2.8 and Tau Ceti `TauCeti.isSimplyConnected_iff_filledHull_subset`.
- Downstream use: cycle bounds of §5.4 (consumed by QuasiconformalDeformationsOfRationalMaps §5.5), 3 clauses. Siegel-disc cycles → §4.6. Attracting and superattracting cycles of components → §4.5. Parabolic cycles of components → none (R02).
- Source locators checked against the text: 36 in milnor-1990 (App. E; 2.2, 2.4–2.6; 3.3, 3.4; 4.3–4.6; 6.1, 6.2, 6.4–6.7; 7.2–7.10; 8.1; 10.1–10.7; 11.4; 12.7; 13.1–13.3), zakeri-2002 §§1–2, and bergweiler-1993 §4.5.
- Library declarations opened at the pin: 35. All README Mathlib and Tau Ceti names exist; 23 of them were confirmed by `#check` (`Matrix.GeneralLinearGroup.contMDiff_smul_coe`, `OnePoint.instContMDiffConstSMul`, `TauCeti.RiemannSurface.MeromorphicFunction.ratFuncEquiv`, …). The rest were read in source, their object files being absent: `TauCeti.PointedCover` lemmas, `TauCeti.hurwitz`, `TauCeti.hurwitz_injOn`, `TauCeti.riemannMapping`, `sphereRatFunc`, the automorphism classification, and `TauCeti.isSimplyConnected_iff_filledHull_subset`. Also read: `ramificationDegree`, `eulerChar_eq_two_mul_degree_sub_ramificationDegree`, `ofMDifferentiable`.
- Cross-roadmap citations resolved: 14 sections of ArithmeticDynamics and 5 of ConformalMappingPartII on main; §1.6 of the latter read for C04.
- Dependency check output: `depcheck: 43 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with nine `sorry` warnings and nothing else. Its file has no `variable` block, so no binder can be lost; `#check` types match the README. The probe statements for §§2.1 and 4.6 also elaborate.

Overlap check: read DiscSelfMapsAndDenjoyWolff, ConformalMapping (completed), ConformalMappingPartII, BlochLandauAndSchottky and ArithmeticDynamics.
  - The deck group of a pointed cover is owned by ConformalMappingPartII §1.6 (C04).
  - The Fatou set, its components and the Böttcher coordinate of `z^d + c` are owned by ArithmeticDynamics and cited here.
  - DiscSelfMapsAndDenjoyWolff §4.4 (the interior case on `𝔻`) is a special case of §2.1 here, not a shared object; that roadmap excludes iteration on other hyperbolic domains and Koenigs linearization.
  - Nothing else is shared.

Source independence: 19 passages compared with 3 sources (milnor-1990, zakeri-2002, bergweiler-1993). No wording is shared beyond forced phrases; the longest run is 7 words, in the §3.3 route against zakeri-2002 line 42, "the union of the bounded components of". The largest share is milnor-1990, 16 of 23 section locators. Contents compared with milnor-1990: independent. Layers 0 and 3 have no Milnor chapter, Layer 4 merges §§6–8 and 10, and the snail lemma of §13 sits in Layer 2. The order of Layers 1, 2, 4, 5 is forced by the *Needs:* lines of §§2.1, 4.5 and 5.2.

Research link: Layers 3 and 5 give the classification of periodic Fatou components and Baker's lemma, the inputs that McMullen–Sullivan (1998, Lemma 6.11) and Zakeri (2002, §§1–2) use for Sullivan's no-wandering-domains theorem; QuasiconformalDeformationsOfRationalMaps consumes them for it. This rests on the README and zakeri-2002.

Scope: mainstream mathematics — Milnor, *Dynamics in One Complex Variable* (arXiv preprint read; its header records the Vieweg 1999 book); McMullen–Sullivan, Adv. Math. 135 (1998) (DOI resolves to the Elsevier journal page); Bergweiler, Bull. AMS 29 (1993) (journal header on the arXiv copy). No source author matches the pull request's author.

## Not verifiable

- McMullen, *Riemann Surfaces, Dynamics and Geometry*, Theorem 5.20 and Lemma 5.34: no legal copy reachable; the course-notes host path does not name the author.
- McMullen and Sullivan, Lemma 6.11: the DOI resolves only to a paywalled page (recorded as uncertified).
- Baker, Kotus and Lü (1992): cited for attribution only; not opened.

Automatic checks set aside as false positives: the machine-path scanner flagged the public web address of McMullen's course notes in the references (a user directory on a university web server), which is a URL, not a local path.

## Source issues

- **Misprint** in milnor-1990 at Lemma 13.2, printed page 13-2: the source says the path is defined on the open interval `(0, ∞)`, but the proof starts the orbit at `p(0)`; it should start at a point of the domain, or take `[0, ∞)`; affects nothing.

## For the human reviewers

- Prior art: the README (line 1100) cites no-wandering-domains by Ziang Li and Yusheng Luo; its repository page states the Apache-2.0 licence. No declaration of `Suggested.lean` shares a name with those listed there.
- Prior art not cited here: the open DiscSelfMapsAndDenjoyWolff README records lean-CKMA (Apache-2.0), with Koenigs linearization (`CKMA.exists_koenigsCoordinate_of_norm_lt_one`) and Böttcher files. I have not checked them.
