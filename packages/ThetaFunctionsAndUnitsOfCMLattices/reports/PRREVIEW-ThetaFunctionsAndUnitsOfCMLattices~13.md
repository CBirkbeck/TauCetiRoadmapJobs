# Review of ThetaFunctionsAndUnitsOfCMLattices (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/ThetaFunctionsAndUnitsOfCMLattices/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 594 changed lines since `c5393aa`. Accepted: the new statements on the formal group law of the model in the parameter `y` (1.4 (g), 3.2 (c), 3.4 (f), 4.2 (e), 4.3 (g), (h), the second clause of 3.6 (b)), the reworked 6.4, 6.5 (d), the division polynomials of 1.6 and the added paragraphs *In standard terms* were recomputed and hold; every library declaration and roadmap section the change names exists where it is cited, and no layer or item of `main` is lost. No finding; one small correction (the description does not name BordismFormalGroups as a new supplier) and two format notes, none blocking. Silverman's book, cited for 1.4 (g), could not be read and is left to the human reviewers.

## C01 — The description does not say that BordismFormalGroups becomes a supplier of the proof layers, nor that 1.4 is retitled

A reader of the description learns of one new supplier of this roadmap, EllipticCohomology Layer 1, "in its comparison layer, Layer 6, on which no section of Layers 1–5 rests". The head also adds BordismFormalGroups §1.1 and §1.3 to the *Needs* lines of 1.4, 3.2, 3.4, 4.2 and 4.3 (and §1.5 to the scope section): the README at the merge base does not contain the name BordismFormalGroups at all, and the description never mentions it. These edges are in Layers 1, 3 and 4, not in the comparison layer. The description names the new title of 6.4 but not that of 1.4 ("The Weierstrass equation, the addition formula for `θ` and the formal group law").

A sentence in the item "The elliptic formal group in its theta parameter" would do: "1.4 is retitled under its number; 1.4 (g), 3.2 (c), 3.4 (f), 4.2 (e) and 4.3 (g) make BordismFormalGroups §1.1 and §1.3 new suppliers of Layers 1, 3 and 4 (the roadmap did not cite BordismFormalGroups before), used only by these statements, which the formal proof does not use."

## N01 — The list of what the library provides still lacks the density of `K` in the finite adeles

The *Needs* of 6.5 names `IsDedekindDomain.FiniteAdeleRing.denseRange_algebraMap`; the list "What the library already provides", which this change extends with the formal-group declarations, has `IsDedekindDomain.FiniteAdeleRing.isCompact_integralAdeles` and not this one. One bullet would keep the two in step.

## N02 — The two retitled headings keep no anchor of their former titles

1.4 and 6.4 change their words under the same numbers; a line `<a id="…"></a>` with the former anchor before each would keep old links valid. No roadmap on `main` or in this pull request links to either anchor, so nothing breaks today.

## Previous findings

The previous review, of `803f4cc`, raised no finding and no small correction. Its format note N01 (the density of `K` missing from the list of library declarations) is not repaired; it is N01 above.

## Verified sound

| Statement | Instances tried | Roadmap side | Independent side | Result | Change |
|---|---|---|---|---|---|
| 1.4: translation by `P_C = (0,0)` and `𝔶_C` | chord through `(x,y)`, `(0,0)` on `y² + a₁xy = x³ + x` | `(x,y) ↦ (1/x, −(y+a₁x)/x²)`; `y(Q+P_C) = (1−a₁ξ)λ/ξ²` | third abscissa `(x³+x)/x² − x = 1/x`; negation gives `−(y+a₁x)/x²`; at `(ξ/λ, −1/λ)`: `(1−a₁ξ)λ/ξ²` | agrees | none |
| 1.4 (g): `y = 𝔶_C(ξ̂)`, `x = λ_C(ξ̂)/ξ̂`, `ξ̂′ = 1 − a₁ξ̂ − 2ξ̂λ_C(ξ̂)`, `log_{Ê_C}(ξ̂) = z` | series to `z⁸` for `a₁ = 0, 1, 2, −3, 1/2`, from `x′ = 2y+a₁x`, `y′ = 1+3x²−a₁y` | four identities | all four differences vanish to the computed order for the five values; by hand `x′u − xu′ = x − x³ = u² − a₁xu − 2x³` | holds | none |
| 1.4: `𝔶_C(ξ) = ξ + ξ⁵ + 2a₁ξ⁶ + 3a₁²ξ⁷ + …` | `a₁ = 1, 2, −3, 1/2` | coefficients `1, 2a₁, 3a₁²` in degrees 5–7 | computed `(1,2,3)`, `(1,4,12)`, `(1,−6,27)`, `(1,1,3/4)` | agrees | none |
| 1.4: `Ê^y_C` to degree 5 and `𝔵_C` | `a₁ = 0, 1, 2, −3`, from `y(z₀+z₁)` | `Z₀+Z₁−a₁Z₀Z₁+3(Z₀⁴Z₁+Z₀Z₁⁴)+6(Z₀³Z₁²+Z₀²Z₁³)`; `𝔵_C = Z²+a₁Z³+a₁²Z⁴` | computed coefficients `−a₁` at `(1,1)`, `3` at `(1,4)`, `6` at `(2,3)`, none in degrees 3, 4; `𝔵_C`: `1, a₁, a₁²` | agrees | none |
| 1.4: worked example `a₁ = 0` | series of `y² = x³ + x` | `x = z²+z⁶/5`, `y = z+3z⁵/5`, `ξ̂ = z−2z⁵/5`, `log = ξ+2ξ⁵/5` | computed `1/5`, `3/5`, `−2/5`, `2/5`; `−2/5+1 = 3/5`, `−2/5+2/5 = 0` | agrees | none |
| 1.4: `−x(z)/y(z)` is `ξ̂(−z)`, not `ξ̂` | five values of `a₁`; `ξ(−Q)` at `Q = φ_C(z)` | `ξ̂(−z)` | series difference `0` to `z⁷`; by hand `ξ(−φ_C(z)) = (1/x)·(−x²/y) = −x/y` | agrees | none |
| 1.4 (g): invariant derivation `(1+3𝔵_C²−a₁Z)·d/dZ` | implicit differentiation of the cubic; library definition | `dx/(2y+a₁x) = dy/(1+3x²−a₁y)` | `(2y+a₁x)dy = (3x²+1−a₁y)dx`; `FormalGroup.invariantDerivation` is `F_X(0,T)·d/dT`; computed `∂Ê^y/∂Z₀(0,Z) = 1 − a₁Z + 3Z⁴ + …` | agrees | none |
| 1.4: direction of `𝔶_C • Ê_C`; exponential after the change | `FormalGroup.changeCoordinate`, `FormalGroup.exp_smul` at the pin | `𝔶_C(Ê_C(𝔶_C⁻¹Z₀, 𝔶_C⁻¹Z₁))`; exponential `𝔶_C(ξ̂) = y` | library: `φ(F(φ⁻¹X, φ⁻¹Y))`; `(φ•F).exp = φ(exp_F(u⁻¹X))`, here `u = 1` | agrees | none |
| 1.6: `Φ₂`, `ΨSq₂` of `(c,0,0,1,0)` | Mathlib `Φ_two`, `ΨSq_two`, `Ψ₂Sq` | `(X²−1)²`, `X(4X²+c²X+4)`; `b = (c², 2, 0, −1)` | `X⁴ − b₄X² − 2b₆X − b₈ = X⁴−2X²+1`; `4X³+b₂X²+2b₄X+b₆ = 4X³+c²X²+4X` | agrees | none |
| 1.1 *In standard terms*: degree of `z ↦ az` | `Λ = Λ′ = ℤ[i]`, `a = 1+i` | `[Λ′ : aΛ] = |a|²·area(Λ)/area(Λ′)` | index `2`, `|a|² = 2` | agrees | none |
| 3.1 *In standard terms*: annihilators of `t_i`, `t_{i+1}+t` | `2 = 𝔭𝔭̄`, `ω ∈ 𝔭`, `ω̄ ∈ 𝔭̄`; `t_{i+1}+t = (1+2^{i+1})t_{i+1}` | `(2^{i+1})`, `(2^{i+2})`, divisible by both primes above 2 | `Ann(t) ∈ {𝔭, 𝔭̄, (2)}`, the first two excluded by `ωt, ω̄t ∉ Λ`; `1+2^{i+1}` prime to 2 | agrees | none |
| 3.2 (c): integrality over `𝒪`, `𝒪[[ξ̂]] = 𝒪[[y]]` | `|ι(a₁)| ≤ 1`; series in `ℤ[a₁]` | coefficients in `𝒪`; same ring | `𝔶_C ∈ ξ + ξ²ℤ[a₁][[ξ]]` has an inverse over `ℤ[a₁]`; 3.2 (a) | holds | none |
| 3.4 (f): `h_a` a homomorphism, unique with linear coefficient `ι(a)` | substitution `Z_i = y_C(z_i)`; `TauCeti.FormalGroupHom.coeffOneEquiv` | both sides `y_{C′}(a(z₀+z₁))` | `coeffOneEquiv : FormalGroupHom F G ≃ R` over a `ℚ`-algebra, inverse `c ↦ exp_G(c·log_F)` | holds | none |
| 3.5 *In standard terms*: the closure of `{(ι(α), ι(αᾱ))}` | `p` split; `p` inert or `d` | `{(a, ab)}`, `a, b ∈ ℤ_p`; `{(δ, N(δ))}` | split: `(α, ᾱ)` dense in `ℤ_p²` (Chinese remainder); non-split: conjugation continuous, graph of `N` on a compact set | agrees | none |
| 4.1 *In standard terms* | `p` split, inert, `p = d` | uniformiser, `v(π_p) = 1/e`, `q_p` residue cardinality, `ρ_p` | `(e, q_p)` = `(1, p)`, `(1, p²)`, `(2, d)`; roots of `π_pX + X^{q_p}`: valuation `v(π_p)/(q_p−1) = ρ_p` | agrees | none |
| 4.2 (e): `o(p) = p^h`, `h ≤ 2` | `FormalGroup.height`, `height_eq_top_iff`, `height_eq_natCast_iff` (needs `CharP K p`, commutativity) | `h` the height of the reduction, `∞` iff `[p] = 0` | definition: `⊤` if `[p] = 0`, else `log_p` of the order; (b): `o(p) ≤ p·p = p²` | holds | none |
| 4.3 (h): `o(π_p) = q_p`, heights | split, inert, `p = d`; `p = 2` (`q_p − 1 = 1`) | `o(p) = p` split, `p²` otherwise | `g_p = π_pZ + b₁Z^{q_p} + (deg ≥ 2q_p−1)`: order `q_p`; `p = d`: `o(d) = o(−1)·o(π_d)² = d²` | holds | none |
| 6.4 (f): `o(π_p) = q_p` from Deuring's criterion | split, inert, `d` | height 1 ordinary, 2 supersingular | split `p¹ = q_p`; inert `p² = q_p`; `d`: `o(π_d)² = d²`, `o(π_d) = d = q_d` | holds | none |
| 6.5 (d): the neighbourhood `2n·κ⁻¹Ô` | `K = ℚ`-shaped instance `κ = 1`, `x = 1/2`, `n = 2`, `M = 8` | `xw₀ − κ⁻¹x ∈ 2nκ⁻¹Ô` | `w₀ − 1 ∈ 8Ô`, `x·8Ô = 4Ô = 2n·Ô` | holds | none |
| `Suggested.lean`, `norm_discriminant_eq_one_of_cm` (unchanged) | elaborated signature | README 2.2 (d) with the conditions of 1.3 as hypotheses | all eleven hypotheses present in the elaborated type; no binder lost | agrees | none |

- Library declarations opened at the pin, 30: Tau Ceti `WeierstrassCurve.formalGroup`, `formalW`, `eq_subst_formalW_of_wEquation`, `map_formalGroup`, `map_formalW`, `formalInvariantDifferentialDenom` and the two statements on it (`AlgebraicGeometry/EllipticCurve/FormalGroup/`); `FormalGroup.changeCoordinate`, `map_smul`, `exp_smul`, `exp`, `eq_exp_of_subst_log_eq_X`, `toPowerSeries_eq_subst_exp`, `invariantDerivation`, `map_invariantDerivation`, `derivative_subst_exp`, `nsmulSeries`, `map_nsmulSeries`, `height`, `height_eq_natCast_iff`, `height_eq_top_iff`, `height_smul`, `TauCeti.FormalCoordinate`, `TauCeti.FormalGroupHom`, `TauCeti.FormalGroupHom.coeffOneEquiv` (`RingTheory/FormalGroup/`, `RingTheory/PowerSeries/`); Mathlib `WeierstrassCurve.Φ`, `ΨSq`, `Φ_two`, `ΨSq_two` (`AlgebraicGeometry/EllipticCurve/DivisionPolynomial/Basic.lean`). Each says what the README takes from it.
- Cross-roadmap citations resolved on `main`, 8: BordismFormalGroups §1.1, §1.3, §1.5 (first paragraph: height, `height_smul`); EllipticCurves Layer 1 items (i), (ii) and Layer 3; EllipticCohomology Layer 1 (height one and two strata); ModularCurvesPartII §1.3; ComplexMultiplicationAndExplicitReciprocity §5.1. The citations of this roadmap's §1.4, §3.2 (c), §3.4, §4.3 in DivisibilityOfThetaDerivatives and the family index at this head match the head.
- Record against the merge base: six layers, none removed, retitled or added; 6.4 keeps its items (a)–(e) under their letters and gains (f); 1.4 and 6.4 are retitled under their numbers; no other roadmap cites §6.4.
- Source locators checked against a text, 0: the change adds one locator, Silverman IV.1 and IV.2 for 1.4 (g), moved from 6.4, and the book is not open. The seeded sample in changed passages (1.1, 3.1, 3.2, 4.2, 6.4) was checked by computation, in the rows above.
- Dependency check: `depcheck: 45 roadmaps, 197 edges, 0 problem(s)`; no UPWARD or CYCLE line. BordismFormalGroups, EllipticCohomology and EllipticCurves are on `main`.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: the `sorry` warning at line 47 only. The file is unchanged since the merge base, so the one-tactic probe was not repeated.
- The pull request's text: the full description was read; its item on the elliptic formal group and its sentences on 6.4 (f), 6.5 (d) agree with the head, except for what C01 says it leaves out.
- Downstream use: units of the discriminant (headline (1), 2.2 (d)), 4 clauses: period pair and `℘`, `g₂` → Mathlib `PeriodPair`; CM conditions → hypotheses of the statement (1.3); `ι : ℂ → ℂ_p` → Mathlib `ℂ_[p]`; conclusion → 2.2 (d). Unchanged by this pull request.

Overlap check: read DivisibilityOfThetaDerivatives, ImaginaryQuadraticClassNumber, EllipticFunctionsLiouvilleTheory; nothing shared. The formal group law of a Weierstrass curve, changes of coordinate, the exponential and the height belong to the pinned Tau Ceti, EllipticCurves and BordismFormalGroups and are cited; `Ê^y_C` is their value at the curve of this roadmap and is defined once, in 1.4, which DivisibilityOfThetaDerivatives cites. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 7 passages compared (1.4 (g) and its route, 3.2 (c), 3.4 (f), 4.2 (e) and its route, 4.3 (g), the 1.6 definition) with the docstrings of the pinned library declarations they name and with BordismFormalGroups §1.1, §1.3, §1.5; none shared. Silverman IV.1–IV.2 could not be read. Largest share [ShortProof], as before; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 3–6 put the route's integrality statements on the formal group of a CM elliptic curve: heights and Deuring's criterion (Deuring; Blake, Thm 1.1), Lubin–Tate formal complex multiplication, Siegel units (Kubert–Lang), the main theorem of complex multiplication (Shimura 1971; Milne 2020) and the Chowla–Selberg formula (Selberg–Chowla 1967). Rests on the README's summary and its *Origin* lines.

## Not verifiable

- Silverman, *The Arithmetic of Elliptic Curves*, IV.1 and IV.2 (1.4 (g)): no open copy; the statements were checked by computation and against the library instead.
- Kubert and Lang, *Modular Units* (the sentence added to 3.1 on units when two primes divide the annihilator): no open copy; the annihilators it names were computed.
- Shimura 1971, Selberg–Chowla 1967, Siegel 1961, Lubin–Tate: cited by sections the change leaves as they were; no open copy.

## Source issues

- none

## For the human reviewers

- The decision on the elliptic formal group in its theta parameter was applied: 1.4, 3.2, 3.4, 4.2, 4.3 now state it where the objects are introduced, and 6.4 (a)–(e) keep their letters and point there. The head does nothing beyond it.
- Silverman IV.1–IV.2, the source of 1.4 (g), and Kubert–Lang, Shimura 1971, Selberg–Chowla 1967 and Siegel 1961 could not be read; wording was compared with the library and the cited roadmaps only.
