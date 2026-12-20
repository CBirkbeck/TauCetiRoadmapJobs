# Review of SurfaceSubgroupsOfHyperbolicThreeManifolds (pull request #7242 at 3159cf2)
**Verdict:** needs changes

**Summary.** Changes are needed for two findings, both in the foundations that every later layer builds on: the existence and uniqueness of skew pants in §1.2, and with it the holomorphic family of §1.3, are stated on a domain that contains degenerate half-lengths where they fail; and the formal feet of §2.2 are defined with a sign that makes them exist only when the two feet are already exactly `hl(γ)` apart. All six findings of the previous review are repaired, the seven Lean headlines elaborate, and the sampled locators agree with the sources. There are five small corrections and three format notes; nothing is left for a human to decide.

## R01 (P2) — §1.2 asserts a skew pair of pants for every `(h₀, h₁, h₂)` with `sinh h_i ≠ 0`, and §1.3 a holomorphic family on all of `(ℂ_{Re > 0})^𝒞 × ℂ^𝒞`; both fail where the hexagon degenerates

An implementer would be asked to prove existence and uniqueness at parameters where no skew pants exists, and §§3.8 and 8.3 take their families from this statement.

In §1.2, second bullet (line 188): "for every `(h₀, h₁, h₂) ∈ (ℂ/2πiℤ)³` with `sinh h_i ≠ 0` there is a skew pair of pants with `hl(γ_i) = h_i`, unique up to conjugacy". Take `h = (1 + iπ, 2, 1)`; all three `sinh h_i` are nonzero. The README's own cosine law gives the side between `γ₁` and `γ₂` as `cosh a₀ = (cosh 2 cosh 1 + cosh(1 + iπ))/(sinh 2 sinh 1) = 4.262291/4.262291 = 1`, and likewise `cosh a₁ = −1`, `cosh a₂ = 1`. So the three axes coincide, there are no orthogeodesics `η_i`, and the half-lengths are not defined. In general

    cosh² h₀ + cosh² h₁ + cosh² h₂ + 2 cosh h₀ cosh h₁ cosh h₂ − 1
      = (cosh h₀ + cosh(h₁ − h₂)) (cosh h₀ + cosh(h₁ + h₂)),

which vanishes exactly when `h₀ ≡ ±(h₁ ± h₂) + iπ`; this is the locus where the representation is reducible. It meets `Re h_i > 0`, so the family of §1.3 (line 217), "holomorphic in `(z, w) ∈ (ℂ_{Re > 0})^𝒞 × ℂ^𝒞`, of viable representations", is not viable at such `z`. Kahn–Markovic claim less: their §2.2 (p. 7) gives the unique normalized family only for `|z_C − R/2| < 1` (their `R`) and `R` large, and their §2.1 states no existence theorem for general half-lengths.

The smallest change: in §1.2 add the hypothesis that the displayed expression is nonzero; in §1.3 state the family for `(z, w) ∈ Z × ℂ^𝒞` with `Z` a simply connected open set of half-lengths at which no pants of the decomposition is degenerate, for instance `{|z_C − R| < 1 for all C}` with `R > 2` (there the imaginary part of `h₀ ∓ (h₁ ± h₂)` is below `3 < π`). Simple connectivity is asked because the side lengths `a_i` are branches of `arccosh` with branch points on the degenerate locus, so uniqueness on the whole non-degenerate set would need its own argument. §3.8 uses only the disc `hl = R + tε₀ζ`, and §8.3 changes only `w`, so both are covered. The example `(1 + iπ, 2, 1)` would make a negative-control Check.

## R02 (P2) — The formal feet of §2.2 are defined with the wrong sign, so they exist only when `α₊ − α₋ = hl(γ)` already

Formal feet enter the matching condition of §2.4 and so every good assembly with a hamster wheel; with the definition as written, a good hamster wheel has no formal feet in general.

Lines 337–338 ask for "the unique `α′_±` with `α′_+ − α_+ = α′_− − α_−` of modulus less than `1` and `α′_+ − α′_− = hl(γ)`". If both feet move by the same amount `d`, then `α′_+ − α′_− = α_+ − α_−`, so the second condition holds only when `α_+ − α_− = hl(γ)`, and then every `d` works. For `α_+ = 0`, `α_− = −R − 0.1`, `hl(γ) = R` there is no solution. Kahn–Wright §2.9 (p. 14) move the feet in opposite directions: `α′_+ − α_+ = α_− − α′_−`, which here gives `d = −0.05`, `α′_+ = −0.05`, `α′_− = −R − 0.05`, uniquely. Replace the first condition by `α′_+ − α_+ = α_− − α′_−`.

## C01 — "`(R, 0)`-good" in the Checks of §§2.4 and 3.3 names a class that the definitions make empty

Goodness is defined by strict inequalities (`|hl(γ_i) − R| < ε`, §2.1), so no representation is `(R, 0)`-good, and the Check of §2.2 itself now says that the perfect hamster wheel satisfies (2.9.1) only up to about `4.76 e^{−R}`. In the first Check of §2.4 (line 408) say "is `(R, ε)`-good for every `ε > 0`"; in the Check of §3.3 (line 472) say that the five comparisons of Theorem A.25 are exact for the perfect wheel.

## C02 — In §8.4, "not commensurable, even after conjugation in `Γ`" reads as false for conjugate subgroups

Lines 1232–1236: two distinct conjugates `H` and `γHγ⁻¹` of a maximal quasi-Fuchsian surface subgroup are distinct maximal subgroups that become equal after conjugation. What the argument proves, and what §8.5 uses, is: if `γH₁γ⁻¹` is commensurable with `H₂` and both are maximal, then `γH₁γ⁻¹ = H₂`; so maximal subgroups that are not conjugate in `Γ` are inequivalent. Say that.

## C03 — The constant of Lemma 2.6 in §11.2 is not the source's

Line 1573 has `R̂ = π/sinh(ε/4) + 2` "by comparing areas". Cooper–Futer's Lemma 2.6 (p. 7) has `R̂ = π/sinh(ε/4) + ε/2`, and the area argument gives `+2` only for `ε ≤ 4`. Write `ε/2`.

## C04 — §8.3 describes Lemmas 3.1–3.3 of the counting paper as three bilipschitz lemmas; the third is not one

Lines 1204–1205. Lemmas 3.1 and 3.2 are the bilipschitz statements. Lemma 3.3 (p. 12) bounds, for a sparsely bent pleated plane with bending angles in `[π/4, 3π/4]`, the distance from points of the bending lines and of other geodesics to the two boundary components of the convex hull; it is the input to Theorem 3.3. Say so, so that the route for Theorem 3.3 has its lemma.

## C05 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.GT"`. The roadmap is geometry and topology, a core area, and the roadmaps it sits beside on main (GeometricTopology, TeichmullerGeometry, PlanarQuasiconformalMaps) carry the key. Without it the roadmap is passed over by workers that choose core roadmaps.

## N01 — Three sentences say that a layer follows a source

"following the appendix of Kahn–Wright" (line 49), "This layer follows Kahn–Wright, Appendix A" (line 419), "This layer follows Cooper–Futer §§2–4" (line 1524). The layers are not arranged as those sources are, so the wording undersells them; "the route is that of …" under Route choices already says what is meant.

## N02 — The Dependencies paragraph of Layer 11 cites whole layers of a supplier

Line 2125 has "GeometricallyFiniteKleinianGroups Layers 3, 4, 5 and 10", while the *Needs:* lines of §§11.1–11.8 use §§3.1, 3.3, 4.1, 4.3, 4.4, 5.3, 5.4 and 10.1 only.

## N03 — Two helper definitions of the Lean file are not named in the README

`surfaceSubgroupsUpTo` and `ConjInΓ` appear in `Suggested.lean` and nowhere in §8.2 or §8.5.

## Earlier findings

- R01 of the previous review (two owners for the removability of circles and Teichmüller's modulus bounds): repaired. §3.6 now ends "the removability of `ℝ̂`: of the line `ℝ`, a closed set of σ-finite length (PlanarQuasiconformalMaps §6.1), and of the point `∞` (PlanarQuasiconformalMaps §3.1, isolated points)", and §6.2 cites PlanarQuasiconformalMaps §§1.3 and 2.4.
- R02 (Ehrenpreis missing from the Lean file): repaired. `ehrenpreis` is stated and elaborates; the docstring's list of unstated headlines now names the local-to-global theorem.
- R03 (horoball step of §11.8): repaired. The text now takes "a closed round disc `N ⊆ Δ_±` with `ξ` in its interior" and uses the half-space item of §7.3.
- R04 (Check of §6.2): repaired: "If `P` has height less than `h_T` (all three of its cuffs do)".
- R05 (Check of §2.2): repaired: `ℓ = R − 2 log sinh 1 + 2 cosh²(1) e^{−R} + O(e^{−2R})`; recomputed, `ℓ(10) = 9.677337`.
- R06 (third Check of §7.3): repaired: "The distance of `o` from the horoballs serves the argument of the fourth item, not its conclusion."
- C01–C06, N01–N04 and the question on §11.3: all taken up (description; `ε < ε₀` and semi-linear in §3.2; `h_T = 7 log R`; the Check of §11.7; the Tau Ceti coarea declaration, which exists at the pin; no roadmap import; no pull-request numbers; the separation hypothesis in §11.3).

## Verified sound

Abbreviations: KW Kahn–Wright, KM Kahn–Markovic (surface subgroup paper), KME the Ehrenpreis paper, KMC *Counting essential surfaces*, CF Cooper–Futer, HR Hruska.

| statement | instances tried | values computed | result |
|---|---|---|---|
| 1.1 complex distance, `N¹(√γ)` | axis of `z ↦ 4z`; `w = iπ`; KW §§2.1, 3.3 (p. 20), 5.1 | area `2π log 4 = 8.71`; `β` is `α` reversed; torsor `ℂ/(2πiℤ + hl ℤ)`; `n₁ = n₀ − x` on `γ⁻¹` | holds |
| 1.2 existence of skew pants | `h = (1 + iπ, 2, 1)` | `cosh a₀ = 4.262291/4.262291 = 1`, `cosh a₁ = −1`, `cosh a₂ = 1` | R01 |
| 1.3 viable, `s(C)`, families | KM Def. 2.1, §2.2 (pp. 6–7) | `s(C)` formula as KM; KM's domain `|z − R/2| < 1`, README's `Re z > 0` | R01 |
| 2.2 formal feet | `α₊ = 0`, `α₋ = −R − 0.1`, `hl = R`; KW §2.9 | README: no solution; KW: `d = −0.05` | R02 |
| 2.4 well-matched, good | KW §2.10 (p. 15); `ε = 0` | `|α₀ − α₁ − (1 + iπ)| < ε/R`, bend `≤ 100ε` agree; strict `<` at `ε = 0` empty | holds; C01 |
| 3.7 Theorem 2.2 | KW p. 15 | `∃R₀ ∀K>1 ∃ε ∀R>R₀` on both sides | holds |
| 5.2 Cheeger | torus `ℂ/(2πiℤ + Rℤ)`; discs vs bands | band `4π/(πR) = 4/R`; disc `2/r ≥ 4/R` for `r ≤ √R ≤ R/2`; `|T| ≥ 0.866a² > 0.637a²` | holds |
| 5.4 closed theorem | KM Thms 1.1–1.3, 3.1 (pp. 1–2, 30) | `(1 + ε)`-qc, `π₁`-injective, `1 + K₀ε`, labels with `KRe^{−qR}` | holds |
| 6.4 bald spot | KW Lemma 5.8, Thms 5.9, 5.11 (pp. 42–45) | `|x| < 2e^{−h}`, `|θ| ≤ 2e^{−h}`; `CRe^{2(h⁺−h)}`; `R^{Numb+2}e^{−(2−K)(h_C−h_T)}` | holds |
| 6.5 cusped theorem | `K ≤ 3/2`, `Numb = 17`, `h_T = 7 log R` | `(2−K)·46 ≥ 23`; `R^{19−23} = R⁻⁴ < R⁻³` of KW Thm 5.2; `W = 53` | holds |
| 7.1 step 2 | `h(γ) ≤ log R`, `h = 3 log R` | `R e^{2(log R − 3 log R)} = R⁻³` against `δ²/(2R)` | holds |
| 7.3 walls | four wall conditions; closed `H` and cusp `P` | `U ∩ V`, frontier `H`-finite; hull depth in horoballs bounded, so separating translates cross near `o` or `p o` | holds |
| 8.3 bending | KMC Thms 3.1–3.4, Lemma 3.3 (pp. 10–15) | `|θ_C| < 3π/4`; `K(τ) = (ε̂ + |τ|)/(ε̂ − |τ|)`; Lemma 3.3 is a hull estimate | holds; C04 |
| 8.4 maximal subgroups | KMC §4.1 (pp. 16–18); genus | `s(C)` near `1 + iπ/2`; `χ = 2n(2 − 2g₀)`, `g_n = 2n(g₀ − 1) + 1` | holds; C02 |
| 9.3 inefficiency | `θ = 0, π/2, π`; KME §4 (pp. 24–31) | `2 log sec(θ/2) = −log((1 + cos θ)/2)`: `0`, `0.693`, `∞`; bounds `I/2 + log 2`, `I/2 + 1` | holds |
| 10.3 Ehrenpreis | KME Thm 1.1, Cor. 1.1 (pp. 1–2) | `√K · √K = K` through `O₂`; degrees in ratio `|χ(T)| : |χ(S)|` | holds |
| 11.2 combination | CF Thm 2.5, Lemma 2.6 (pp. 6–7); `m = 0` | hypotheses (1)–(5) agree; `R̂ = π/sinh(ε/4) + ε/2` in CF | holds; C03 |
| 11.7 peripheral walls | HR Cors 1.3, 1.6, Thm 10.5; disc over `D_±` | (1) ⇔ (3) in Cor. 1.6; `R′² + s² < (R′ + d)²` iff `R′ > (s² − d²)/(2d)` | holds |
| 11.8 restriction | `P′ ∩ H = 1`, fixed point `ξ` | `ξ ∉ Λ(H)`; all but finitely many `p o` over `N ∋ ξ`, so in `O_±` | holds |
| `exists_isQuasiFuchsianSurfaceSubgroup` | torsion; `Γ = 1` | `H ≤ Γ′ ≤ Γ`; trivial group not cofinite | holds |
| `ubiquity` | `U = Ĉ`; `z ∉ U` | clause vacuous; `z ∉ U` gives `z ∈ Cᶜ ∩ Ω(H)` | holds |
| `exists_separating` | `z = 0`, `w = ∞` | `C` unit circle, `U = {½ < |z| < 2}` | holds |
| `surfaceSubgroup_count` | `g − 1 = n(g₀ − 1)` | `(n/e)^{2(g−1)} = ((g−1)/(e(g₀−1)))^{2(g−1)}` beats `(c₁g)^{2g}` for `c₁ < 1/(e(g₀−1))` | holds |
| `ehrenpreis` | `E = ℂ` in `IsQuasiregularOn` | `‖Du‖² ≤ K det Du` is `(|f_z| + |f_z̄|)/(|f_z| − |f_z̄|) ≤ K` | holds |
| `exists_quasiFuchsian_pow_mem` | `H = ⟨g⟩` | limit set one point, not a Jordan curve | not trivial |
| `exists_quasiFuchsian_immersedSlope` | `m = 0` | `(γhγ⁻¹)ⁿ = 1` impossible for parabolic `h` | holds |
| 2.2 Check | `R = 10` | `ℓ = 9.677337`, target `9.677121`, difference `· e^R = 4.7616`, `2cosh²1 = 4.7622` | holds |
| 3.5 Check | `z ↦ z|z|^{K−1}` at `(0, t, −1)` | ratio `t^K > (1 + τ)t` for large `t` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions | GeometricallyFiniteKleinianGroups Conventions, §§1.4, 2.1, 4.4, 10.1, 10.4 | yes | yes | Tukia–Väisälä item read with "tends to the identity" |
| Conventions | HomogeneousDynamicsOnHyperbolicManifolds §§1.4, 4.4 | yes | yes | `ht` defined in §4.4 |
| Conventions | GromovHyperbolicGroups §3.4; CoarseGeometryOfGroupsDictionary §1.3; TeichmullerGeometry §7.4 | yes | yes | |
| 1.1, 2.1 | GeometricallyFiniteKleinianGroups §§1.2, 1.4 | yes | yes | |
| 1.3, 1.5 | TeichmullerGeometry §§7.2, 7.3; FuchsianOrbifolds §1.3 | yes | yes | |
| 1.4 | HomogeneousDynamicsOnHyperbolicManifolds §1.4 | yes | yes | |
| 3.5 | GromovHyperbolicGroups §§3.2, 3.4, 4.3; GeometricallyFiniteKleinianGroups §1.2 | yes | yes | |
| 3.6 | GeometricallyFiniteKleinianGroups §§5.1, 10.1, 10.4 | yes | yes | (5) ⇒ (1); three §10.4 items present |
| 3.6 | GromovHyperbolicGroups §4.3; TeichmullerGeometry §§5.2, 7.4 | yes | yes | conformal naturality in §5.2 |
| 3.6 | PlanarQuasiconformalMaps §§3.1, 6.1 | yes | yes | isolated points; σ-finite length |
| 3.8 | GeometricallyFiniteKleinianGroups §9.2 | yes | yes | `K ≤ (1 + |t|)/(1 − |t|)` |
| 4.1 | HomogeneousDynamicsOnHyperbolicManifolds §§7.6, 7.7 | yes | yes | (ii); `≍ e^{4R}/R`, `CRe^{−2h}` |
| 4.2, 4.3 | HomogeneousDynamicsOnHyperbolicManifolds §§7.5, 7.6 | yes | yes | unnormalized measure, `32π²`; (iii) |
| 4.4 | HomogeneousDynamicsOnHyperbolicManifolds §§7.1, 7.2 | yes | yes | `n = 3` correlation asymptotic |
| 5.2 | GeometricMeasureTheory §2.4 | yes | yes | weighted coarea, locally Lipschitz form |
| 5.4 | BallQuotientsAndComplexHyperbolicLattices §6.3; HomogeneousDynamicsOnHyperbolicManifolds §§1.4, 1.5 | yes | yes | Selberg for finitely generated subgroups of `GL` |
| 6.1, 6.4 | HomogeneousDynamicsOnHyperbolicManifolds §§7.5, 7.6 | yes | yes | |
| 6.2 | PlanarQuasiconformalMaps §§1.3, 2.4; TeichmullerGeometry §7.4 | yes | yes | `log(1 + P) < 2π mod T(P) < log(16(1 + P))`; factor `K` on ring domains |
| 7.3 | GeometricallyFiniteKleinianGroups §§3.1, 3.3, 4.3, 5.1, 5.2, 5.3, 10.1 | yes | yes | (2) of §4.3; finite-volume item of §5.3 |
| 7.3 | GromovHyperbolicGroups §§4.3, 8.1 | yes | yes | |
| 7.3 | CATZeroCubeComplexes §§8.1, 9.2, 9.3 | yes | yes | `H`-wall, geometric walls, wall-form criterion |
| 7.3 | RelativelyHyperbolicGroupsAndDehnFilling §12.3 | yes | yes | both hypotheses as stated there |
| 8.1 | TamenessAndTheCoveringTheorem §3.3 | yes | yes | |
| 8.3 | GromovHyperbolicGroups §3.4; GeometricallyFiniteKleinianGroups §3.1 | yes | yes | |
| 8.4, 8.5 | GeometricallyFiniteKleinianGroups §5.2; GromovHyperbolicGroups §8.3 | yes | yes | commensurator is the limit-set stabilizer |
| 9.1, 9.5 | HomogeneousDynamicsOnHyperbolicManifolds §7.2 | yes | yes | Connection Lemma |
| 9.2 | HomogeneousDynamicsOnHyperbolicManifolds §§7.4, 7.7 | yes | yes | |
| 10.1 | GromovHyperbolicGroups §§8.1, 8.3; TeichmullerGeometry §5.2 | yes | yes | first item of §8.3 with `L = G` |
| 10.3 | TeichmullerGeometry §§4.5, 7.4 | yes | yes | discrete faithful cocompact holonomy |
| 11.1 | GeometricallyFiniteKleinianGroups §3.1; GeometricTopology §7.1 | yes | yes | |
| 11.2 | GeometricallyFiniteKleinianGroups §3.1 | yes | yes | |
| 11.3 | GeometricallyFiniteKleinianGroups §§3.1, 10.1; GromovHyperbolicGroups §3.2 | yes | yes | |
| 11.4 | GeometricallyFiniteKleinianGroups §§4.3, 4.4, 5.3, 5.4, 10.1 | yes | yes | |
| 11.4 | RelativelyHyperbolicGroupsAndDehnFilling §3.4; TamenessAndTheCoveringTheorem §8.4 | yes | yes | torsion-free, infinite covolume |
| 11.5 | GeometricTopology §8.1 | yes | yes | Alexander's theorem |
| 11.6 | GeometricConvergenceOfHyperbolicManifolds §§4.2, 4.3; BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | item 3 of §4.3 |
| 11.7 | RelativelyHyperbolicGroupsAndDehnFilling §§6.1, 12.3; CATZeroCubeComplexes §§8.1, 8.2; GeometricallyFiniteKleinianGroups §§4.4, 5.3 | yes | yes | strips in §5.3 |
| 11.8 | ResidualFinitenessAndSubgroupSeparability §§7.2, 10.2 | yes | yes | |
| 11.8 | CharacteristicSubmanifoldsOfThreeManifolds §§1.4, 6.3 | yes | yes | |
| 11.8 | GeometricallyFiniteKleinianGroups §§3.3, 4.1, 4.3, 10.1; GeometricTopology §8.1; BallQuotientsAndComplexHyperbolicLattices §6.3 | yes | yes | parabolic points not conical in §4.1 |

- Downstream use: separation in wall form (§§7.2–7.3, for CubulatedHyperbolicGroupsAreVirtuallySpecial), 7 clauses: lattice → Tau Ceti `Subgroup.IsCofiniteKleinian`; points of `Ĉ` → Mathlib `OnePoint ℂ`; quasi-Fuchsian surface subgroup → GeometricallyFiniteKleinianGroups §10.1 and Tau Ceti `TauCeti.SurfaceGroup.Orientable`; components of `Ω(H)` → Mathlib `connectedComponentIn`; `H`-wall → CATZeroCubeComplexes §8.1; `ΛU` in `∂Γ = Ĉ` → GeometricallyFiniteKleinianGroups §5.2; undistorted → GromovHyperbolicGroups §8.1. `exists_separating` elaborates; the wall form is named not statable.
- Downstream use: the surface subgroup theorem for every lattice (§§5.4, 6.5, for VirtualPropertiesOfThreeManifoldGroups), 5 clauses: lattice → `Subgroup.IsCofiniteKleinian`; torsion → BallQuotientsAndComplexHyperbolicLattices §6.3; counts → HomogeneousDynamicsOnHyperbolicManifolds §§7.5–7.7; matching → §5.3 and Mathlib `Finset.all_card_le_biUnion_card_iff_exists_injective`; `K`-quasi-Fuchsian → GeometricallyFiniteKleinianGroups §10.1, named not statable there and here alike.
- Downstream use: the peripheral hypothesis (§11.7), 5 clauses: cusp groups → GeometricallyFiniteKleinianGroups §4.4; surfaces with slope → §11.6; undistortion → Hruska via RelativelyHyperbolicGroupsAndDehnFilling §6.1; restricted walls → §7.3 with GeometricallyFiniteKleinianGroups §5.3; properness → CATZeroCubeComplexes §8.2 and RelativelyHyperbolicGroupsAndDehnFilling §12.3.
- Source locators checked against the text this round: about 60, in KW, KM, KME, KMC, CF and HR (the arXiv versions the References name).
- Library declarations opened at the pins: Tau Ceti `TauCeti.IsQuasiregularOn` (`TauCeti/Analysis/Quasiregular/Euclidean.lean`), `Subgroup.IsCofinite` (`TauCeti/Analysis/Complex/Fuchsian/Covolume.lean`), `Matrix.ProjectiveSpecialLinearGroup.IsParabolic` (`…/ProjectiveSpecialLinearGroup/FinTwo.lean`), `Subgroup.IsCofiniteKleinian`, `Subgroup.IsTorsionFreeKleinian`, `UpperHalfPlane.instMulActionPSL2`, `OnePoint.instMulActionPSL`, `LocallyLipschitzOn.lintegral_perimeter_eq_setLIntegral_enorm_fderiv` (`TauCeti/Analysis/BoundedVariation/Coarea.lean`); Mathlib `Finset.all_card_le_biUnion_card_iff_exists_injective`, `UpperHalfPlane.upperHalfPlaneSet`.
- Cross-roadmap citations resolved: 40 rows above, against main and the heads of the nine open roadmaps this one depends on; every cited section id exists.
- Elaboration: `lake env lean` of `Suggested.lean`: seven `sorry` warnings and nothing else. Each elaborated type was compared with its README statement; no section variable is lost. One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`) on a copy: none of the seven closes. The three copied definitions agree with GeometricallyFiniteKleinianGroups's file word for word.
- Dependency check: `depcheck: 53 roadmaps, 183 edges, 0 problem(s)`.
- Section check: 77 lines, all of the form "`<Supplier> §x`: no roadmap has that name", for the nine open suppliers and PlanarQuasiconformalMaps. With those ten READMEs added to a copy of the tree it reports `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED`, and a deliberately wrong id is then reported.
- Nothing changes outside the roadmap folder. The title and description agree with the head.
- Overlap check: read GeometricallyFiniteKleinianGroups, VirtualPropertiesOfThreeManifoldGroups, HyperbolizationOfHakenManifolds, TamenessAndTheCoveringTheorem, CubulatedHyperbolicGroupsAreVirtuallySpecial (open); TeichmullerGeometry, PlanarQuasiconformalMaps, GeometricTopology (main); HomogeneousDynamicsOnHyperbolicManifolds (results). Walls of quasi-Fuchsian subgroups, peripheral walls and Cooper–Futer's Theorem 7.3 are also written out in VirtualPropertiesOfThreeManifoldGroups §0.7, which says they belong to this roadmap's Layers 7 and 11: owner this roadmap. Removability and modulus bounds: owner PlanarQuasiconformalMaps, now cited. Nothing else is shared.

Source independence: 16 passages compared with 7 sources (KW §2.10, Theorems 4.1, 5.9, A.1 and §5.4; KM Definition 2.1, Theorems 1.3 and 3.2; KMC Theorem 3.1 and §4.1; KME Definition 4.1, Lemmas 4.2 and 4.8, Corollary 1.1; CF Theorem 2.5; HR Corollary 1.6). None is shared beyond statements and formulas the mathematics forces. Largest share Kahn–Wright, 92 of about 225 source mentions. Contents compared with Kahn–Wright: independent. Its Appendix A is Layer 3, before its §3 (Layer 4); its §2 is spread over Layers 1 and 2 and its §5 over Layers 5 and 6; the order is the one the *Needs:* lines force (§3.7 needs §2.4, §5.4 needs §§3.7 and 4.3, §6.5 needs §§5.3 and 6.4).

Research link: Layers 3–7 are Kahn–Markovic's surface subgroup theorem (2012), its cusped and ubiquitous forms (Kahn–Wright 2021; Cooper–Futer 2019) and the walls that Bergeron–Wise (2012) turn into cubulations, on the way to Agol's virtual Haken theorem. Layers 9–10 are the Ehrenpreis conjecture (Kahn–Markovic 2015). This rests on the README Summary and on KW §1.

Scope: mainstream mathematics — Kahn–Markovic, Ann. of Math. 175 (2012) and 182 (2015), and Geom. Topol. 16 (2012); Kahn–Wright, Duke Math. J. 170 (2021); Cooper–Futer, Geom. Topol. 23 (2019); Bergeron–Wise, Amer. J. Math. 134 (2012). Venues verified from Crossref and arXiv journal references. No cited author matches the pull request's author.

## Not verifiable

- Fenchel, *Elementary Geometry in Hyperbolic Space*, §VI.2; Kourouniotis; Tan (cited beside KM in §§1.2–1.3): no legal copy was fetched, so what they prove about the domain of complex Fenchel–Nielsen coordinates was not read. R01 rests on the computed instance and on KM's own statement.
- Baker–Cooper's three papers, Müller–Puchta, Masters, Tukia–Väisälä, Douady–Earle, Ahlfors: outside this round's sample, not opened.

Automatic checks set aside as false positives: the 77 unresolved-citation lines of the section check name sections of roadmaps that are open pull requests, or that reached main after this branch left it; each cited section exists at those heads, and the check is clean once they are present.

## Source issues

Source ids: KahnWright = arXiv 1809.07211v2, KMCounting = arXiv 1012.2828v1, KMEhrenpreis = arXiv 1101.1330v4; pages are those printed in these versions.

- **Misprint** in KahnWright at §5.4, p. 45: the source says `h_T = 6 log R`; Theorem 4.15 assumes `h_T > 6 log R`, so it should be a larger `h_T` or `≥` there; affects the proof.
- **Error** in KMCounting at §1, p. 1: the source says `s₁` counts surface subgroups modulo commensurability, which is infinite; it should be modulo commensurability and conjugacy; affects a stated result.
- **Error** in KMCounting at §4.2, p. 19: the source says `g_n = n(2g₀ − 1)`; it should be `2n(g₀ − 1) + 1`, by Euler characteristic; affects the proof.
- **Error** in KMCounting at Theorem 4.3, p. 19: the source says maximal degree-`n` covers number `(n!)^{g₀−2}(1 + o(1))`; pairs of them then fall short of `(c g_n)^{2g_n}`, and the exponent should be `2g₀ − 2`; affects the proof.
- **Misprint** in KMEhrenpreis at §1, p. 1: the source says the model pants have cuffs of length `R`; with its §2's `hl(C) = R` they have length `2R`; affects nothing.

## For the human reviewers

- none
