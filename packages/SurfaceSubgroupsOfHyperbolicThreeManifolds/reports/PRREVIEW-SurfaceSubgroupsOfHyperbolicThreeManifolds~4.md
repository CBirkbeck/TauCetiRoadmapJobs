# Review of SurfaceSubgroupsOfHyperbolicThreeManifolds (pull request #7242 at ac011a7)
**Verdict:** needs changes

**Summary.** Changes are needed for six findings. Two concern ownership and the acceptance test: §§3.6 and 6.2 prove results that PlanarQuasiconformalMaps (on main) already owns, and the Ehrenpreis conjecture can be stated at the pins but is missing from `Suggested.lean`. The other four are false mathematical sentences: three Checks (§§2.2, 6.2, 7.3) and one step of the wall-restriction argument in §11.8. The six Lean headlines and the sampled locators in Kahn–Wright, Kahn–Markovic, Cooper–Futer, Baker–Cooper and Bergeron–Wise checked out; there are six small corrections and four format notes, and nothing is left for a human to decide.

## R01 (P2) — §§3.6 and 6.2 prove results that PlanarQuasiconformalMaps, a roadmap on main, owns and names this roadmap as consuming

This leaves two owners for one object, so an implementer would prove twice what main already plans once. In §3.6, lines 560–565, the README proves the removability of a circle itself ("proved here: a homeomorphism that is `W^{1,2}_loc` with the dilatation bound off `ℝ̂` is absolutely continuous on almost every segment…"). In §6.2, lines 893–896, it proves Teichmüller's modulus estimate `log(|z − x|/|y − x|) ≤ 2π m ≤ log(16(|z − x|/|y − x| + 1))`, also as "proved here".

PlanarQuasiconformalMaps already states both:
- §6.1 shows that closed sets of σ-finite length, circles included, are removable.
- §1.3 gives Teichmüller's extremal problem with the bounds `log(1 + P) < 2π mod T(P) < log(16(1 + P))`, which is exactly this estimate with `P = |z − x|/|y − x|`. The lower bound comes from the round annulus in the same section.
- §2.5 carries Mori's theorem and quasisymmetry, the inputs to Kahn–Wright's Theorem 4.7.

Its Scope section says these are "owned here in their general planar form" and that "SurfaceSubgroupsOfHyperbolicThreeManifolds §3.6 (removability of a circle)" uses them. To fix:
- in §3.6, cite PlanarQuasiconformalMaps §6.1 for the last step;
- in §6.2, cite PlanarQuasiconformalMaps §1.3 (and §2.5 for the Hölder bound) instead of proving the estimate;
- add `### From TauCetiRoadmap.PlanarQuasiconformalMaps` to the supplier contracts and the two *Needs:* lines.

## R02 (P2) — The Ehrenpreis conjecture can be stated at the pins but is missing from `Suggested.lean`, and the module docstring gives a reason that does not hold

The docstring, lines 28–30, leaves out "`K`-quasi-Fuchsian groups and the Ehrenpreis conjecture" because quasiconformal maps are said not to be in Tau Ceti or Mathlib. But the pinned Tau Ceti has `TauCeti.IsQuasiregularOn` (`TauCeti/Analysis/Quasiregular/Euclidean.lean`). With `E = ℂ` it is the analytic definition `‖Du‖² ≤ K det Du` a.e., and `TauCeti/Analysis/Quasiregular/Beltrami.lean` links it to the Beltrami bound. A `K`-quasiconformal map is then an injective `K`-quasiregular map. Tau Ceti also has `Subgroup.IsCofinite` for `PSL(2, ℝ)` and `Matrix.ProjectiveSpecialLinearGroup.IsParabolic`.

The following statement of §10.3's Corollary 1.1 elaborates against the pins, with `sorry` the only warning (`upperOpens` is the upper half-plane as an element of `Opens ℂ`):

```lean
theorem ehrenpreis (G₁ G₂ : Subgroup PSL(2, ℝ)) (h₁ : G₁.IsCofinite) (h₂ : G₂.IsCofinite)
    (hp₁ : ∀ g ∈ G₁, ¬ ProjectiveSpecialLinearGroup.IsParabolic g)
    (hp₂ : ∀ g ∈ G₂, ¬ ProjectiveSpecialLinearGroup.IsParabolic g)
    (ht₁ : ∀ g : G₁, IsOfFinOrder g → g = 1) (ht₂ : ∀ g : G₂, IsOfFinOrder g → g = 1)
    {K : ℝ} (hK : 1 < K) :
    ∃ H₁ ≤ G₁, ∃ H₂ ≤ G₂, H₁.relIndex G₁ ≠ 0 ∧ H₂.relIndex G₂ ≠ 0 ∧
      ∃ φ : H₁ ≃* H₂, ∃ f : ℂ → ℂ, IsQuasiregularOn K upperOpens f ∧
        Set.BijOn f upperOpens upperOpens ∧ ∀ (h : H₁) (z w : ℍ), f z = w →
          f (((h : PSL(2, ℝ)) • z : ℍ) : ℂ) = (((φ h : PSL(2, ℝ)) • w : ℍ) : ℂ) := by
  sorry
```

To fix:
- add this headline, or an equivalent form, with its docstring;
- correct the "Not represented" paragraph;
- name the local-to-global theorem there as not statable (it needs skew pants and good assemblies).

The same carrier also makes "`K`-quasi-Fuchsian" expressible, through a `K`-quasiregular homeomorphism of `ℂ` after a Möbius normalisation, if the author wants the `K` form of `exists_isQuasiFuchsianSurfaceSubgroup`.

## R03 (P2) — In §11.8 the one-sided restriction of walls rests on a false step: a parabolic group's orbit cannot be "finitely many points outside a horoball" at its fixed point

The consumer VirtualPropertiesOfThreeManifoldGroups cites this restriction for every coset `P_i s`, so the argument should be right. Lines 2045–2048 say: "Only finitely many `p ∈ P′` have `p o` outside `B`, and those with `p o ∈ B` lie in `O_±` for `B` small". But `P′` fixes `ξ` and preserves every horosphere centred at `ξ`, so all of `P′ o` lies on one horosphere. Either every orbit point is in `B` or none is. Since `o` lies outside the Γ-invariant horoballs, a `B` that misses `CH(Λ(H))` and is small has every `p o` outside it: infinitely many.

The conclusion still holds by another route:
1. Take a closed round disc `N ⊆ Δ_±` with `ξ` in its interior.
2. `P′ o` accumulates only at `ξ`, so all but finitely many `p o` lie in the open half-space over `N`.
3. By §7.3's half-space item, `ψ(p o) ∈ N`, and `Z` lies in the complementary half-space, so those `p ∈ O_±`.

Replace the horoball sentence with this.

## R04 (P2) — The Check of §6.2 is false: `h(γ₀) < h_T` does not let `P` serve as its own umbrella

Line 909 says: "If `h(γ₀) < h_T` the umbrella can be taken to be `P` itself, with `#E = 2 < R²`." With `U = P`, the external boundary `E` is made of the other two cuffs of `P`. Property (2) asks each of them to be below `h_T`, and the height of `γ₀` says nothing about them.

The theorem is applied exactly when they are high. §6.5 builds umbrellas for pants `P ∋ γ` that reach `h_C = h_T + 46 log R` while `γ` is below `h_C`. A typical such `γ` has height about `½ log R < h_T` (Kahn–Wright p. 25: the umbrella is used when `γ₀` is low and `P` goes above the cutoff). Make the hypothesis "if `P` has height less than `h_T`", meaning all three cuffs.

## R05 (P2) — The Check of §2.2 is false: the rungs of the perfect hamster wheel do not have length exactly `R − 2 log sinh 1`

Lines 343–344 claim this exactly, and conclude that "(2.9.1)–(2.9.3) hold with `ε = 0`". The rungs lift the seam of `Q_R` that joins its two cuffs of length `2`. The hexagon law of §1.2 with alternate sides `1, 1, R` gives `cosh(rung) = (cosh R + cosh² 1)/sinh² 1`, so `rung = R − 2 log sinh 1 + 2cosh²(1) e^{−R} + O(e^{−2R})`.

Computed values:

| `R` | rung | `R − 2 log sinh 1` | (rung − target)·e^R |
|---|---|---|---|
| 10 | 9.677337 | 9.677121 | 4.7616 |
| 20 | 19.6771212867 | 19.6771212769 | 4.7622 |

Kahn–Wright's (2.9.1) has the constant `R − 2 log sinh 1`, so the perfect wheel satisfies it with error about `4.76 e^{−R}`. That is below `ε/R` for each fixed `ε > 0` once `R` is large, but not at `ε = 0`. Say so in the Check. The statement about feet two apart is exact.

## R06 (P2) — The third Check of §7.3 is false: with `o` deep in a horoball, the orbit points of `Z` near that cusp are still a bounded distance from `H o`

Lines 1107–1108 say these points "are not within bounded distance of `H o`". Normalise the cusp of `H` to `∞` with `H ∩ P = ⟨a⟩` and let `o` have height `s`. Then:
- every `p o` (`p ∈ P`) has height `s`;
- `p o ∈ Z` forces `v_p + o_z` into the strip `S_c` (§11.7), so `p = a^k p_w` with `p_w` in a finite set `F`;
- hence `d(p o, a^k o) = d(p_w o, o) ≤ max_F d(p_w o, o)`.

Orbit points in horoballs at other cusps of `H` lie within `s + C` of `H o`. So `U ∩ V` is `H`-finite for every base point. The condition "`o` at distance at least `1` from the horoballs" is a convenience of the argument written in §7.3, not a necessity. Either drop the Check, or say that it is the argument, not the conclusion, that uses the condition.

## C01 — The description says the count holds "up to commensurability", which the head contradicts

The head (§8.5, and the docstring of `CommensurabilityClasses`) says commensurability alone gives infinitely many classes, and counts up to commensurability *and conjugacy in Γ*. The description should say: "and the lower bound holds for classes up to commensurability and conjugacy in `Γ`."

## C02 — The description leaves out §11.8 and its suppliers

It never mentions Cooper–Futer's surfaces of one immersed slope (§11.8, `exists_quasiFuchsian_immersedSlope`), built through Baker–Cooper's prefabricated manifolds. It also never names, outside the generated block, the suppliers this adds: ResidualFinitenessAndSubgroupSeparability §§7.2, 10.2 and CharacteristicSubmanifoldsOfThreeManifolds §§1.4, 6.3. A sentence such as this would cover it: "Through Baker–Cooper's prefabricated manifolds it also gives, for every slope, a cusped quasi-Fuchsian surface all of whose cusps go to multiples of that slope (Cooper–Futer, Theorem 7.3), using subgroup separability of free groups and the enclosing theorem."

## C03 — §3.2 names `ε₀` but never assumes `ε < ε₀`

Kahn–Wright's Theorem A.14 (p. 56) assumes `R > R₀` and `ε < ε₀`. In lines 429–434 the condition `ε < ε₀` is missing, and without it the bound `Kε` need not hold. Two smaller points in the same lines: the well-matched condition there is "`R, B, ε`" with the `B` quantified next (the README writes `(R, C, ε)`), and the sequence in `ℍ³` is *semi-linear*, not linear.

## C04 — §6.5 sets `h_T = 6 log R`, but §6.3 states Theorem 4.15 for `h_T > 6 log R`

Line 918 has `h_T > 4 log R + 2 log R`, and line 957 sets `h_T = 6 log R`, so the choice misses the strict hypothesis. Kahn–Wright make the same choice (§5.4, p. 45). Either state Theorem 4.15 with `≥`, or take `h_T = 7 log R` and `h_C = h_T + 46 log R`. The margin of §6.5's Check is unchanged.

## C05 — The first Check of §11.7 holds for surfaces of one immersed slope, not for those of §11.6

Line 1903 says: "With one slope only … all walls are parallel to `v_α`". The walls counted include the translates of the wall of `H_α` at all of its cusps. A surface from §11.6 can have longitudinal cusps at other slopes on the same cusp, as §11.8 itself notes. So the Check is true only when `H_α` has property (b) of §11.8. Say "with one surface of immersed slope `α` (§11.8)".

## C06 — `MeasureTheory.Measure.addHaar_thickening` does not exist in Mathlib at the pin

It is cited on the *Needs:* line of §5.2 (line 787) and in the supplier contracts (line 2154), and no declaration of that name exists. The input the route actually uses is a coarea formula. Tau Ceti has one for BV functions (`TauCeti.totalVariationOn_eq_lintegral_perimeter`), and GeometricMeasureTheory Layer 2 plans the Lipschitz one. Name what is used, or describe the step in prose.

## N01 — `Suggested.lean` imports another roadmap's module

Line 10 imports `TauCetiRoadmap.CoarseGeometryOfGroupsDictionary.Suggested`, and line 58 defines `limitSet` through it, though lines 42–46 say the block is "copied verbatim" from GeometricallyFiniteKleinianGroups. That roadmap's copy has the body `{x | ∃ y : Ĉ, AccPt x (𝓟 (MulAction.orbit Γ y))}` and imports no roadmap. Using that body removes the import.

## N02 — Pull-request numbers and process wording in the text

Pull-request numbers appear in the README supplier contracts ("TauCetiRoadmap pull request 7236", and likewise 7159, 7168, 7244, 7235, 7164, 7202, 7208, 7204 at lines 2168–2241) and in the `Suggested.lean` docstring (line 45). The Scope section also says "as agreed with …" (line 2109).

## N03 — Some Dependencies paragraphs do not match the *Needs:* lines

- Layer 3 (lines 644–645) lists GeometricallyFiniteKleinianGroups §10.3, which no *Needs:* line uses. It omits §§1.2 and 10.1 of that roadmap, GromovHyperbolicGroups §3.2, and TeichmullerGeometry §§5.2 and 7.4.
- Layer 11 omits BallQuotientsAndComplexHyperbolicLattices §6.3 and GeometricTopology §7.1.
- Layer 1 names layers in words ("the first layer of …") and omits FuchsianOrbifolds §1.3.

## N04 — A supplier is listed under Downstream consumers

TamenessAndTheCoveringTheorem appears there (line 2093) but supplies §§3.3 and 8.4. The sentence would sit better under Scope and ownership.

## Questions for the author

- In §11.3, the route of the first item assumes that `N₊` and `N₋` lie in different components of `Ω(H)`. The hypothesis only puts `u⁻¹Λ(H)` inside the chordal `δ`-neighbourhood of `ℝ̂`, and a Jordan curve there may be inessential in the annulus. Should the hypothesis also ask that `u⁻¹Λ(H)` separate the two complementary discs (it is homotopic to `ℝ̂` in the neighbourhood, which §3.9 provides for good groups)? I could not settle whether the statement holds without it.

## Verified sound

Abbreviations: KW Kahn–Wright, KM Kahn–Markovic (surface subgroup paper), KME the Ehrenpreis paper, KMC *Counting essential surfaces*, CF Cooper–Futer, BC Baker–Cooper (AGT 2015), BW Bergeron–Wise.

| statement | instances tried | values computed | result |
|---|---|---|---|
| 1.2 hexagon and pentagon laws | perfect pants `h_i = R`; KW Lemmas A.27–A.28 (p. 67–68) | `cosh a = cosh R(1+cosh R)/sinh²R`, `sinh(a/2) = 1/(2 sinh(R/2))`; same formulas and orientation convention as KW | holds |
| 1.4 Lemmas A.8–A.10, (A.3.1) | KW §A.3 p. 52; `g ∈ PSL(2,ℂ)` | `(gu)→(gv) = u⁻¹g⁻¹gv = u→v`; frame `(q, γ′, v)` as KW | holds |
| 1.5 Checks | `χ` of `H_R`; KW §2.6 p. 11 | degree-`R` cover `χ = −R = 2 − (R+2)`; KW prints degree `2R` (misprint) | holds |
| 3.2 Theorem A.14 | KW p. 55–56 | KW: `R > R₀, ε < ε₀`; README omits `ε < ε₀` | C03 |
| 3.7 Theorem 2.2 | KW p. 15 | quantifiers `∃R₀ ∀K>1 ∃ε ∀R>R₀` agree | holds |
| 4.3 Check | KW (3.3.4) p. 22 | `16·4π²ε⁴/(32π²ε⁴) = 2`, KW claims limit `1` | Check true |
| 5.2 Check | torus `ℂ/(2πiℤ+Rℤ)` | band area `πR`, boundary `4π`, ratio `4/R` | holds |
| 6.4 Lemma 5.8, Thms 5.9, 5.11 | KW pp. 42–45 | `|x|<2e^{−h}`, `|θ|≤2e^{−h}`; fraction `CRe^{2(h⁺−h)}`; `R^{Numb+2}e^{−(2−K)(h_C−h_T)}` | holds |
| 6.5 | `K = 3/2`, `Numb = 17` | `(2−K)·46 log R ≥ 23 log R`; `R^{19−23} = R^{−4}`; `h_T = 6 log R` vs `> 6 log R` | C04 |
| 9.1 Lemma 3.2 | KME p. 13; §2.4 | `|Π(γ)| ≍ Re^R`; `∂̂` mass `3×` | holds |
| 9.2 Theorem 3.1 | KME p. 14 | `(e^{2R}/R)·Re^R/3 ≍ e^{3R}`; `|K⁺/K⁻−1| < Ce^{−qR}` | holds |
| 10.1 Theorem 2.2 | KME p. 6 | KME prints `ε > 1`; README `ε > 0` is the meaning | holds |
| 10.3 Thm 1.1, Cor 1.1 | KME pp. 1–2; Check | `√K` maps through common cover `O₂`; `d_Sχ(S) = d_Tχ(T)` | holds |
| 11.1 Lemmas 2.1, 2.4 | CF pp. 4–6; equidistant surface | curvature `tanh r → 0, 1` as `r → 0, ∞` | holds |
| 11.3 §3.1 defs, Lemmas 3.3–3.6 | CF pp. 9–10; Fuchsian `H` | `−i, i` meridional; axis longitudinal; `i, 2i` skirting | holds (see Question) |
| 11.5 Proposition 4.2 | CF pp. 13–15; `V = Δ = ∅` | hypotheses match plus compact `∂Y`; surface = midsurface | holds |
| 11.6 §4.2, Remarks 4.10–4.12 | CF pp. 16–19 | `5η/4 < τ`, `κ(η/4)`, `R(η/4)`, `t(Q) ≤ η/4 + η`; selection `Th_{η/2}` as CF p. 18 | holds |
| 11.8 Thm 7.3, Def 7.1, Prop 7.2 | CF pp. 21–27; BC Defs 1.1, 2.1–2.7, 3.6 | `(M1)–(M4)`, cover `⟨3α₁, α₂⟩`, `(W4)` ample spiders | holds; R03 for restriction step |
| `exists_isQuasiFuchsianSurfaceSubgroup` | `Γ = PSL(2,ℤ[i])`; `Γ = 1` | torsion via Selberg, `H ≤ Γ′ ≤ Γ`; `Γ = 1` has covolume `∞` | holds |
| `ubiquity` | `U = Ĉ`; `U` = nbhds of `C` and `C′ ⊂` disc | vacuous clause; `z` in `C′`, `w` outside: same side of `Λ(H)` near `C` | holds |
| `exists_separating` | `z = 0, w = ∞`, `C` unit circle | `U = {½<|z|<2}` separates; `z = w` excluded | holds |
| `surfaceSubgroup_count` | `g−1 = n(g₀−1)` | `(n!)^{2g₀−2}/(2n) ≥ (c₁g)^{2g}` for `c₁ < 1/(e(g₀−1))`; `Nat.card` junk `0` blocked by `Finite` | holds |
| `exists_quasiFuchsian_pow_mem` | `H = ⟨g⟩` | `Λ` is one point, not a Jordan curve | not trivial |
| `exists_quasiFuchsian_immersedSlope` | `m = 0` | `(γhγ⁻¹)ⁿ = 1` impossible (parabolic, infinite order), so common power, same fixed point, in `P_α` | equals (a), (b) |
| `IsQuasiFuchsian` | `PSL(2,ℤ)`; `⟨PSL(2,ℤ), z↦−z⟩`; infinite-index normal | first passes; second swaps sides; third not FG | determines object |
| 2.2 Check | `R = 10, 20, 40` | rung − target `= 4.762e^{−R}` | R05 |
| 6.2 Check | `h(γ₀) = 0`, other cuff `≥ h_C` | `U = P` puts a cuff above `h_T` in `E` | R04 |
| 7.3 Check | `o` at height `s` in cusp of `H` | `d(p o, a^k o) ≤ max_F d(p_w o, o)` | R06 |
| 11.8 restriction | `P′` fixing `ξ` | `P′o` on one horosphere: all in `B` or none | R03 |
| 3.6 / 6.2 vs PlanarQuasiconformalMaps | §6.1, §1.3 there | same removability; `log(1+P) < 2π mod T(P) < log(16(1+P))` | R01 |
| 10.3 in Lean | probe against pins | elaborates; only `sorry` warning | R02 |
| 8.4 Check | genus of `S_n` | `2−2g_n = 2n(2−2g₀)`, `g_n = 2n(g₀−1)+1`; KMC p. 19 prints `n(2g₀−1)` | Check true |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | GeometricallyFiniteKleinianGroups Conventions, §§1.4, 2.1, 4.4, 10.1, 10.4 | yes | yes | carriers, `tr²` types, `Λ`, cusp groups |
| Conventions | HomogeneousDynamicsOnHyperbolicManifolds §§1.4, 4.4 | yes | yes | frames, `a_t`, `ht` |
| Conventions | GromovHyperbolicGroups §3.4; CoarseGeometryOfGroupsDictionary §1.3 | yes | yes | quasi-geodesics |
| Conventions | TeichmullerGeometry §7.4 | yes | yes | quasiconformal maps |
| 1.1 | GeometricallyFiniteKleinianGroups §§1.2, 1.4 | yes | yes | planes, complex length |
| 1.3 | TeichmullerGeometry §§7.2, 7.3 | yes | yes | twist, FN homeomorphism |
| 1.4 | HomogeneousDynamicsOnHyperbolicManifolds §1.4 | yes | yes | |
| 1.5 | TeichmullerGeometry §7.3; FuchsianOrbifolds §1.3 | yes | yes | coarse quotient atlas |
| 2.1 | GeometricallyFiniteKleinianGroups §1.4 | yes | yes | |
| 3.5 | GromovHyperbolicGroups §§3.2, 3.4, 4.3; GeometricallyFiniteKleinianGroups §1.2 | yes | yes | Morse lemma, local-to-global, boundary extension |
| 3.6 | GeometricallyFiniteKleinianGroups §§5.1, 10.1, 10.4 | yes | yes | three §10.4 items exist |
| 3.6 | GromovHyperbolicGroups §4.3; TeichmullerGeometry §§5.2, 7.4 | yes | yes | DE naturality in §5.2 |
| 3.8 | GeometricallyFiniteKleinianGroups §9.2 | yes | yes | `K ≤ (1+|t|)/(1−|t|)` |
| 4.1 | HomogeneousDynamicsOnHyperbolicManifolds §§7.6, 7.7 | yes | yes | `≍ e^{4R}/R`, `CRe^{−2h}` |
| 4.2 | HomogeneousDynamicsOnHyperbolicManifolds §7.5 | yes | yes | |
| 4.3 | HomogeneousDynamicsOnHyperbolicManifolds §§7.5, 7.6 | yes | yes | unnormalised measure, `32π²` |
| 4.4 | HomogeneousDynamicsOnHyperbolicManifolds §§6.3, 7.1, 7.2 | yes | yes | dim-3 count deduced here |
| 5.1 | AmenableGroups §8.2 | yes | yes | mention only |
| 5.4 | BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | Selberg's lemma |
| 5.4 | HomogeneousDynamicsOnHyperbolicManifolds §§1.4, 1.5 | yes | yes | `ι₃`, finite generation |
| 6.1 | HomogeneousDynamicsOnHyperbolicManifolds §§7.5, 7.6 | yes | yes | |
| 6.2 | TeichmullerGeometry §7.4 | yes | yes | but see R01 |
| 6.4 | HomogeneousDynamicsOnHyperbolicManifolds §7.6 | yes | yes | (iii) |
| 7.3 | GeometricallyFiniteKleinianGroups §§3.1, 3.3, 4.3, 5.1, 5.2, 5.3, 10.1 | yes | yes | |
| 7.3 | GromovHyperbolicGroups §§4.3, 8.1 | yes | yes | |
| 7.3 | CATZeroCubeComplexes §§8.1, 9.2, 9.3 | yes | yes | wall-form criterion |
| 7.3 | RelativelyHyperbolicGroupsAndDehnFilling §12.3 | yes | yes | |
| 8.1 | TamenessAndTheCoveringTheorem §3.3 | yes | yes | pleated-surface existence item |
| 8.3 | GromovHyperbolicGroups §3.4; GeometricallyFiniteKleinianGroups §3.1 | yes | yes | |
| 8.4, 8.5 | GeometricallyFiniteKleinianGroups §5.2; GromovHyperbolicGroups §8.3 | yes | yes | commensurator |
| 9.1, 9.5 | HomogeneousDynamicsOnHyperbolicManifolds §7.2 | yes | yes | Connection Lemma |
| 9.2 | HomogeneousDynamicsOnHyperbolicManifolds §§7.4, 7.7 | yes | yes | |
| 10.1 | GromovHyperbolicGroups §§8.1, 8.3; TeichmullerGeometry §5.2 | yes | yes | |
| 10.3 | TeichmullerGeometry §7.4 | yes | yes | |
| 11.1 | GeometricallyFiniteKleinianGroups §3.1; GeometricTopology §7.1 | yes | yes | |
| 11.2 | GeometricallyFiniteKleinianGroups §3.1 | yes | yes | Carathéodory |
| 11.3 | GeometricallyFiniteKleinianGroups §§3.1, 10.1; GromovHyperbolicGroups §3.2 | yes | yes | |
| 11.4 | GeometricallyFiniteKleinianGroups §§4.3, 4.4, 5.3, 5.4, 10.1, 10.3 | yes | yes | |
| 11.4 | RelativelyHyperbolicGroupsAndDehnFilling §3.4; TamenessAndTheCoveringTheorem §8.4 | yes | yes | |
| 11.5 | GeometricTopology §8.1 | yes | yes | Alexander's theorem |
| 11.6 | GeometricConvergenceOfHyperbolicManifolds §§4.2, 4.3; BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | (F1)–(F5) from §4.3 |
| 11.7 | RelativelyHyperbolicGroupsAndDehnFilling §§6.1, 12.2, 12.3 | yes | yes | |
| 11.7 | CATZeroCubeComplexes §§8.1, 8.2; GeometricallyFiniteKleinianGroups §§4.4, 5.3 | yes | yes | strips in §5.3 |
| 11.8 | ResidualFinitenessAndSubgroupSeparability §§7.2, 10.2 | yes | yes | |
| 11.8 | CharacteristicSubmanifoldsOfThreeManifolds §§1.4, 6.3 | yes | yes | enclosing theorem |
| 11.8 | GeometricallyFiniteKleinianGroups §§3.3, 4.1, 4.3, 10.1; GeometricTopology §8.1; BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | |
| Lean `limitSet` | CoarseGeometryOfGroupsDictionary §5.1 | yes | yes | see N01 |

- Downstream use: separation in wall form (§§7.2–7.3, for CubulatedHyperbolicGroupsAreVirtuallySpecial), 7 clauses: lattice → Tau Ceti `Subgroup.IsCofiniteKleinian`; points of `Ĉ` → Mathlib `OnePoint ℂ`; quasi-Fuchsian surface subgroup → `IsQuasiFuchsian` (GeometricallyFiniteKleinianGroups §10.1) and Tau Ceti `SurfaceGroup.Orientable`; components of `Ω(H)` → limit set (CoarseGeometryOfGroupsDictionary §5.1) and Mathlib `connectedComponentIn`; `H`-wall → CATZeroCubeComplexes §8.1; `ΛU` in `∂Γ = Ĉ` → GeometricallyFiniteKleinianGroups §5.2; undistorted → GromovHyperbolicGroups §8.1 with GeometricallyFiniteKleinianGroups §5.1. `exists_separating` elaborates; the wall form is named not statable (convex hulls).
- Downstream use: the surface subgroup theorem for every lattice (§§5.4, 6.5, for VirtualPropertiesOfThreeManifoldGroups), 5 clauses: lattice → `Subgroup.IsCofiniteKleinian`; torsion → BallQuotientsAndComplexHyperbolicLattices §6.3 with HomogeneousDynamicsOnHyperbolicManifolds §§1.4–1.5; counts → HomogeneousDynamicsOnHyperbolicManifolds §§7.5–7.7; matching → §5.3 and Mathlib `Finset.all_card_le_biUnion_card_iff_exists_injective`; `K`-quasi-Fuchsian → GeometricallyFiniteKleinianGroups §10.1, statable at the pins through Tau Ceti `IsQuasiregularOn` (R02).
- Downstream use: the peripheral hypothesis (§11.7), 5 clauses: cusp groups `ℤ²` → GeometricallyFiniteKleinianGroups §4.4; surfaces with slope → §11.6; undistortion → Hruska via RelativelyHyperbolicGroupsAndDehnFilling §6.1; restricted walls → §7.3 with GeometricallyFiniteKleinianGroups §5.3; properness → CATZeroCubeComplexes §8.2 and RelativelyHyperbolicGroupsAndDehnFilling §12.3.
- Source locators checked against the text: about 90, in KW, KM, KME, KMC, CF, BC and BW (arXiv versions; printed page numbers agree with the arXiv pagination).
- Library declarations opened at the pins: Tau Ceti `Subgroup.IsCofiniteKleinian`, `Subgroup.IsTorsionFreeKleinian` (`…/Hyperbolic/Kleinian/`), `Matrix.ProjectiveSpecialLinearGroup.IsParabolic`, `TauCeti.SurfaceGroup.Orientable`, `Subgroup.IsCofinite` (`TauCeti/Analysis/Complex/Fuchsian/Covolume.lean`), `TauCeti.IsQuasiregularOn` (`TauCeti/Analysis/Quasiregular/Euclidean.lean`), `TauCeti.totalVariationOn_eq_lintegral_perimeter`; Mathlib `Finset.all_card_le_biUnion_card_iff_exists_injective` (`Mathlib/Combinatorics/Hall/Basic.lean`), `Subgroup.Commensurable`; `MeasureTheory.Measure.addHaar_thickening` absent.
- Cross-roadmap citations resolved: 47 rows above, against main (TeichmullerGeometry, FuchsianOrbifolds, BallQuotientsAndComplexHyperbolicLattices, GeometricTopology, CoarseGeometryOfGroupsDictionary, AmenableGroups, PlanarQuasiconformalMaps) and the open heads of the nine roadmap pull requests this one depends on.
- Elaboration: `lake env lean` of a copy of `Suggested.lean` with `#check @name` for all 17 declarations: only `sorry` warnings. Each elaborated type matches its README statement, no section variable is lost, and no change was needed. The Ehrenpreis probe of R02 elaborates.
- Dependency check: `depcheck: 47 roadmaps, 157 edges, 0 problem(s)`, so no upward or cyclic supply.
- Automatic checks: the import rule's hit is real (N01); the bare `import Mathlib` is a note only; the unresolved Mathlib name lead is real (C06).
- Overlap check: read GeometricallyFiniteKleinianGroups, VirtualPropertiesOfThreeManifoldGroups, HyperbolizationOfHakenManifolds, TamenessAndTheCoveringTheorem, CubulatedHyperbolicGroupsAreVirtuallySpecial (open); TeichmullerGeometry, PlanarQuasiconformalMaps, GeometricTopology (main); HomogeneousDynamicsOnHyperbolicManifolds (results). Shared: removability of circles and Teichmüller's modulus bounds, owner PlanarQuasiconformalMaps (R01). Nothing else is shared: GeometricallyFiniteKleinianGroups names this roadmap as owner of Kahn–Markovic, and HomogeneousDynamicsOnHyperbolicManifolds puts the good-pants constructions outside itself.

Source independence: 10 passages compared with 6 sources (KW Theorem 4.1 and §2.9, Lemma A.27, Theorem A.1; CF Proposition 4.2, Claim 4.3, Definition 3.5, proof of Theorem 7.3; KM Theorem 3.2; KME Corollary 1.1). None is shared beyond statements and formulas the mathematics forces. Largest share is Kahn–Wright, about 91 of 217 source mentions. Contents compared with Kahn–Wright: independent. Layers 2–6 draw on its §§2–5 and Appendix A but neither one to one nor in its order (Appendix A is Layer 3, before counting), and the order is the one the *Needs:* lines force (§3.7 needs §2.4, §4.3 needs §§1.2 and 2.1, §5.4 needs §§3.7 and 4.3, §6.5 needs §§5.3 and 6.4).

Research link: Layers 3–7 are Kahn–Markovic's surface subgroup theorem (2012), its cusped and ubiquitous forms (Kahn–Wright 2021; Cooper–Futer 2019), and the walls that Bergeron–Wise (2012) turn into cubulations, the route to Agol's virtual Haken theorem (2013). Layers 9–10 are the Ehrenpreis conjecture (Kahn–Markovic 2015). This rests on the README Summary, KW §1 and BW §5.

Scope: mainstream mathematics — Kahn–Markovic, Ann. of Math. 175 (2012) and 182 (2015); Kahn–Markovic, Geom. Topol. 16 (2012); Kahn–Wright, Duke Math. J. 170 (2021); Cooper–Futer, Geom. Topol. 23 (2019); Bergeron–Wise, Amer. J. Math. 134 (2012). Texts read on arXiv; publisher pages not opened. No cited author matches the PR author.

## Not verifiable

- Fenchel, *Elementary Geometry in Hyperbolic Space*, §VI.2 (cited beside KW Lemmas A.27–A.28 in §1.2): no legal copy fetched. KW's own statement was checked instead.
- Baker–Cooper, J. Topol. 1 (2008), Theorems 2.9 and 5.3, and Baker–Cooper, AGT 13 (2013), Theorem 0.1: not fetched. The last was checked through CF Theorem 5.7.
- Hruska, Corollaries 1.3 and 1.6 and Theorem 10.5 (§11.7); Müller–Puchta; Masters, Lemma 2.4; Tukia–Väisälä; Douady–Earle; Lehto–Virtanen; Ahlfors: outside the sample, not opened.

Automatic checks set aside as false positives: the TeX-syntax scanner's 75 hits are all inside code spans that wrap across a line break (CommonMark joins them into one span). Re-reading with paragraphs joined finds no TeX outside code.

## Source issues

Source ids: KahnWright = Kahn–Wright (arXiv 1809.07211v2), KMCounting = *Counting essential surfaces* (arXiv 1012.2828v1), KMEhrenpreis = Kahn–Markovic's Ehrenpreis paper (arXiv 1101.1330v4), BergeronWise = Bergeron–Wise (arXiv 0908.3609v3); pages are those printed in these versions.

- **Misprint** in KahnWright at §2.6, p. 11: the source says `H_R` is the cyclic cover of degree `2R` given by the preimage of `⟨2R⟩`; it should be degree `R` and `⟨R⟩`, which gives `R` inner cuffs and outer cuffs of degree `R`; affects nothing.
- **Error** in KahnWright at Theorem 3.3, pp. 20–22: the source says `C_count(ε) → 1`; its formula `16C₁/(32π²ε⁴)` with `C₁ ~ 4π²ε⁴` tends to `2`; affects nothing.
- **Gap** in KahnWright at the proof of Theorem 4.13, p. 37: the source takes the second outer cuff of height at most `0.75 log R` but bounds its weight with `½ log R`; it should give `R^{14.5}` and `Numb ≥ 16.5`; affects a stated result.
- **Misprint** in KahnWright at §5.4, p. 45: the source says `h_T = 6 log R`; Theorem 4.15 assumes `h_T > 6 log R`, so it should be `≥` there or a larger `h_T`; affects the proof.
- **Error** in KMCounting at §1, p. 1: the source says `s₁` counts surface subgroups modulo commensurability, which is infinite; it should be modulo commensurability and conjugacy; affects a stated result.
- **Error** in KMCounting at §4.2, p. 19: the source says `g_n = n(2g₀ − 1)`; it should be `2n(g₀ − 1) + 1`; affects the proof.
- **Error** in KMCounting at Theorem 4.3, p. 19: the source says maximal degree-`n` covers number `(n!)^{g₀−2}(1+o(1))`; it should be `~ 2n(n!)^{2g₀−2}` (Müller–Puchta); affects the proof.
- **Misprint** in KMEhrenpreis at Theorem 2.2, p. 6: the source says "let `ε > 1`"; it should be `ε > 0`; affects nothing.
- **Misprint** in KMEhrenpreis at §1, p. 1: the source says the model pants have cuffs of length `R`; with §2's `hl = R` they have length `2R`; affects nothing.
- **Gap** in BergeronWise at the proof of Corollary 5.2, p. 7: the source says pointwise convergence of limit circles to `C` makes them separate the two boundary circles of a neighbourhood; it needs the curves homotopic to `C` in that neighbourhood; affects the proof.

## For the human reviewers

- none
