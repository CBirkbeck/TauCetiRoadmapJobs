# Review of ThetaFunctionsAndUnitsOfCMLattices (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/ThetaFunctionsAndUnitsOfCMLattices/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 560 changed lines since `30bd232`. I read the new Layer 6, the eighteen "In standard terms" paragraphs of Layers 1–5 and the revised summary, and recomputed their formulas: the invariants and change of variables of the model, the Klein form and Siegel function identities (numerically, at three values of `τ` and four values of `r`), Weber's cubic, the expansion of the formal-group parameter, the normalisation of the Artin map against Milne, and the Chowla–Selberg identity at `d = 7` and `d = 23`; all of them hold. One finding blocks: the route of 6.6 (b) starts from Lerch's formula for the Hurwitz zeta function at `0`, which no section here, no supplier and no pinned declaration provides. There are three small corrections and one format note, none blocking, and the only point for the human reviewers is that three cited texts could not be read here.

## R01 (P1) — The proof route of 6.6 (b) rests on Lerch's formula, which no section here, no supplier and no pinned declaration provides

As things stand, anyone implementing 6.6 (b) is stuck at the first step of its route. So is DivisibilityOfThetaDerivatives, which at this head quotes 6.6 (b) for the Gamma-value form of `(L′/L)(1, χ_K)` (its README, line 883). The route (README lines 1525–1528) opens with "Lerch's formula for the Hurwitz zeta function at 0, `ζ(0, x) = 1/2 − x` and `(∂/∂s)ζ(s, x)|_{s=0} = log Γ(x) − (1/2)log(2π)`". The *Needs:* line of 6.6 (line 1551) lists 5.1, 5.4, 5.5, ImaginaryQuadraticClassNumber §2.2, the comparison of `Δ` with `Δ(τ)` and the functional equation, but not this formula. Here is where it is missing:

- **Mathlib at the pin** has the Hurwitz zeta function (`HurwitzZeta.hurwitzZeta`, `NumberTheory/LSeries/HurwitzZeta.lean` line 53) and the digamma values the route also uses (`Complex.digamma_one`, `Complex.digamma_one_half`, `Analysis/SpecialFunctions/Gamma/Digamma.lean` lines 56, 59). It has no statement about the derivative in `s` at `0`.
- **Tau Ceti at the pin** has none either.
- **No roadmap on main** states it. AnalyticNumberTheoryPartII has `ζ_H(0, c) = 1/2 − c`, but not the derivative.

The formula itself is right: NIST DLMF (25.11.13) and (25.11.18) give `ζ(0, a) = 1/2 − a` and `ζ′(0, a) = ln Γ(a) − ½ ln(2π)` for `a > 0`. The rest of the route is covered. The root number `1` of `χ_K` is the sign of the quadratic Gauss sum, which Tau Ceti has; CharacterSumsOverFiniteFields §1.4 cites it.

Smallest repair: give Lerch's formula a statement of its own in 6.6. For instance, a (d): "for `0 < x ≤ 1`, `ζ(0, x) = 1/2 − x` and `∂_sζ(s, x)|_{s=0} = log Γ(x) − ½ log(2π)` (NIST DLMF (25.11.13), (25.11.18))", with a route through Mathlib's Hurwitz zeta function, and add it and `HurwitzZeta.hurwitzZeta` to the *Needs:* line. Alternatively, cite a roadmap that owns it, if one is intended.

## C01 — In 6.4 (d), the first argument for the supersingularity clause uses a statement that is neither at the pin nor in a supplier

The route of 6.4 (d) (lines 1397–1402) first derives the last clause from "its inseparable degree is the order of its formal series (the statement on the formal series of an isogeny named in 4.2)", plus the equivalence of supersingularity with height two. 4.2 names that statement (`TauCeti.Isogeny.order_formalSeries`) only on Tau Ceti's main branch, later than the pin. Neither EllipticCurves Layer 1 nor Layer 3 states it or the height-two equivalence. The second argument, which goes through ComplexMultiplicationAndExplicitReciprocity §5.1 (on the *Needs:* line), supports the clause on its own, so nothing stated is unsupported. But a reader takes the first argument for a supplied step. Mark it as an alternative that waits for that declaration, or drop it.

## C02 — The Origin of 6.5 cites Milne's Theorem 9.17, which uses the reciprocal Artin map, without saying so

6.5 (line 1453) cites Milne, *Complex Multiplication*, 9.17, and states its result for the arithmetic Artin map. Milne writes `art` for the reciprocal of the reciprocity map (MilneCM, p. 78, "More preliminaries from algebraic number theory"). His Theorem 9.17 (pp. 80–81) gives `σA` the lattice `f𝔞` with `f = N_Φ(s)` and `art(s) = σ` in his sense, where this section has `κ^{−1}𝒪_K` with `art_K(κ) = σ`. The two agree because Milne's `s` is `κ^{−1}`. A reader checking the locator otherwise sees opposite exponents. One clause would settle it: "(Milne's `art` is the reciprocal of `art_K`, so his `s` is `κ^{−1}`)". This is the translation the Conventions of ComplexMultiplicationAndExplicitReciprocity make.

## C03 — The description does not name the suppliers this roadmap gains

The description says each new layer has "a proof route resting on the general roadmaps that own the standard object", but it does not say what this roadmap now consumes. Its *Needs:* lines gain:

- EllipticCurves Layers 1 and 3;
- ComplexMultiplicationAndExplicitReciprocity §§2.2 and 5.1;
- ShimuraVarieties §5.10;
- ModularCurvesPartII §§1.1, 1.2 and 1.4;
- ImaginaryQuadraticClassNumber §2.2.

All of them are on main. One line under "Roadmaps" would tell a reader of the supply graph, for example: "ThetaFunctionsAndUnitsOfCMLattices now consumes EllipticCurves Layers 1, 3; ComplexMultiplicationAndExplicitReciprocity §§2.2, 5.1; ShimuraVarieties §5.10; ModularCurvesPartII §§1.1, 1.2, 1.4; ImaginaryQuadraticClassNumber §2.2".

## N01 — The summary's "In standard terms" paragraph calls a value of a series the multiplication by `π_p`

In the summary's "In standard terms" paragraph (lines 59–61), "`T(π_pz)` is the multiplication by `π_p` of that formal group written in the parameter `T`" names the value `T(π_pz)` rather than the series. 6.4 (e) says it exactly. It would read "the series `g_p` with `T(π_pz) = g_p(T)` is the multiplication by `π_p` ...".

## Questions for the author

- 6.6 cites Selberg and Chowla for the Chowla–Selberg formula without a place. ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.5 cites their (2), p. 110, as the identity written as a product over the classes with values of `Γ`, which is the form of 6.6 (b). Is that the locator you mean? I could not open the paper (no open copy).

## Verified sound

| Statement | Instances tried | Roadmap side | Independent side | Result | Change |
|---|---|---|---|---|---|
| 6.1 (a) `η(l) = s₂l + (π/A)l̄`, formula for `s₂` | `ℤ[i]` (`A = 1`); `τ = (1+√−7)/2`; `τ = 0.13+1.37i` | `ℤ[i]`: `s₂ = 0`, `η(l) = πl̄` | `η(1) = (π²/3)E₂(i) = π`, `η(i) = −πi`; other `τ`: decomposition residual `< 1e−9` | holds | none |
| 6.1 (a) `s₂(cΛ) = c⁻²s₂(Λ)` and its example | `iΛ = Λ`; `ρΛ = Λ` | `s₂ = −s₂`, `s₂ = ρs₂` | both force `s₂ = 0`, matching the `ℤ[i]` value | holds | none |
| 6.1 (b) `σ_Λ = σ_W·exp(−s₂z²/2)`; 1.2 IST | `(a, b) = (0,0), (1,0), (0,1), (1,1)` | sign `(−1)^{a+b+ab}` is `ε` | parities even, odd, odd, odd; factor `exp((π/A)l̄(z + l/2))` recovered | holds | none |
| 6.1 (c), 1.2 IST: addition, duplication, `(σ′/σ)′` | exponent count | both sides `exp(−s₂(u²+v²))`; `exp(−2s₂z²)` | `(σ_Λ′/σ_Λ)′ = −℘ − s₂` from `ζ_W′ = −℘` | holds | none |
| 6.2 (a), 1.3/1.4 IST: `θ = σ_{W,t}·exp(−s₂z²/2)` | `ζ_W` odd, at `z = −t` | `ζ_W(t) = η(2t)/2 = s₂t + (π/A)t̄` | exponent `−(π/A)t̄z − s₂tz − s₂z²/2 = −ζ_W(t)z − s₂z²/2` | holds | none |
| 6.2 (b) invariants of `W_C` | `a₁ = 0.3+0.7i`, `2.1−1.2i`, `0` | `b₂ = a₁²`, `b₄ = 2`, `b₆ = 0`, `b₈ = −1`, `c₄ = a₁⁴−48`, `Δ = a₁⁴−64` | residuals `< 1e−12`; `j = 1728g₂³/Δ`; `a₁ = 0`: `g₂ = −4`, `j = 1728` | holds | none |
| 6.2 (b) substitution `X = x+e`, `Y = y+a₁x/2` | expansion | equals `y² + a₁xy − x³ − x` | `x²`: `a₁²/4 − 3e = 0`; `x`: `−3e² + g₂/4 = −1`; constant `0` | holds | none |
| 6.2 (c) `ψ_C = φ_C + P_C`, group law, differential | `−P_C = P_C` | law `Q + Q′ + P_C`, neutral `P_C` | `ψ(z+z′) = ψ(z) + ψ(z′) − P_C`; `x′ = 2y + a₁x` gives `dz` | holds | none |
| 6.2 (d) `P_C` generates `W_C[2]` over `𝒪_K/2` | `d = 7`: `ωω̄ = 2` | one generator | `𝒪_K/2 ≅ 𝔽₂×𝔽₂`, unit group `{(1,1)}`; `𝔭 = (2, ω) ≠ 𝔭̄` | holds | none |
| 6.3 (a), 3.1/2.3 IST: `𝔨(u; L) = σ_L[u]` | 3 `τ` × `r = (1/3,1/5), (0,½), (½,½), (¼,0)` | equal | difference `< 1e−9` in all 12 cases | holds | none |
| 6.3 (b): `g_r = 2πi·e^{πiτ/6}∏(1−qⁿ)²𝔨`; `g_r¹² = σ_L[u]¹²Δ(L)` | same 12 cases; Tau Ceti's `siegelFunction` product | equal | relative error `< 1e−9`; quasi-period factors of the `q`-product match `σ_W` | holds | none |
| 6.3 (c), 2.2 IST: `s(u) = 8Δ/℘″³`, Weber's cubic | 3 random `(e₁, e₂)`; `ℤ[i]` | `e₁ = −48`, `e₂ = 768 − j`, `e₃ = −2¹²` | residuals `< 1e−12`; `ℤ[i]`: `8, 8, −64`, `(X−8)²(X+64)` | holds | none |
| 6.3 (d), (e); 3.1 IST: `ι`-adic absolute values | rule of 3.1 (a) at `v = t` | phases are roots of unity | `σ[t]⁴ = 2/℘″(t) = 1`; `\|ι(Δ)\| = 1` gives equal twelfth roots | holds | none |
| 6.4 (a), (b); 3.2/3.3/3.6 IST: `ξ̂`, `y = 𝔶_C(ξ̂)` | translation by `(0,0)` on `W_C` | `x(Q+P_C) = 1/x`, `y(Q+P_C) = −(y+a₁x)/x²` | `−x̃/ỹ = x/(y+a₁x) = z + O(z²)` | holds | none |
| 6.4 expansion of `𝔶_C` | recursion for `λ_C` | `ξ + ξ⁵ + 2a₁ξ⁶ + 3a₁²ξ⁷` | `λ` coefficients `1, a₁, a₁², a₁³, a₁⁴+1, a₁⁵+3a₁, a₁⁶+6a₁²` give the same | holds | none |
| 6.4 (c), 3.4 IST: `h_a` is a homomorphism | `C′ = C`, `α`, `β ∈ 𝒪_K` | `[αβ] = [α]∘[β]` | `y(αβz) = [α](y(βz))`, `y((α+β)z) = Ê^y([α]y, [β]y)` | holds | none |
| 6.4 (d), 4.2/4.3 IST: `o(p)`, heights, Deuring | `d = 7`: `p = 2` split, `3` inert, `7` | `o(p) = p` split, `p²` otherwise | `o(2) = 2`, `o(3) = 9`, `o(7) = o(√−7)² = 49`; ordinary only at split | holds | C01 (route) |
| 6.4 (e) `g_p = 𝔱_p∘[π_p]∘𝔱_p⁻¹` | `T = 𝔱_p(y)` | conjugate | `g_p(𝔱_p(y)) = T(π_pz) = 𝔱_p(y(π_pz))` | holds | none |
| 6.5 (a), 5.2/5.3 IST: normalisation | `σ = Frob_𝔭` (arithmetic), `κ` a uniformiser at `𝔭` | `Λ_{C^σ} ∼ 𝔭⁻¹` | ComplexMultiplicationAndExplicitReciprocity §2.2: lattice `a⁻¹I` under arithmetic `Art(a)`; Milne 9.17 (reciprocal `art`) with `s = κ⁻¹` | holds | C02 |
| 6.5 (b) `β = (ϱκ)⁻¹`, ideal of `β` | `σ = id`, `κ = 1`, `C^σ = C` | `β ∈ K^×` | `Ω_κ = Ω₀`, `β = ϱ⁻¹`; `ϱ⁻¹κ⁻¹𝒪_K = Ω′⁻¹Λ_{C^σ} = 𝔠²/N(𝔠)` | holds | none |
| 6.6 (a), 5.1 IST: Epstein form of the constant | `A = \|c\|²Im τ`, `Δ(cL₀) = c⁻¹²(2π)¹²Δ(τ)` | `2π(γ − log 2 − ½log Im τ − (1/12)log\|Δ(τ)\|)` | from 5.1's `π(2γ − log(AΔ^{1/6}/π²))`; `F′(1) = k(V + π log k)` | holds | none |
| 6.6 (b), 5.4 IST: `(L′/L)(1, χ_K)` | `d = 7` | formula: `0.015636` | direct sum to `1.4·10⁷` terms: `0.015637` | holds | R01 (route) |
| 6.6 (b) product form | `d = 7` (`h = 1`), `d = 23` (`h = 3`) | `d^{−h/2}∏Γ(a/d)^{χ(a)}`: `4.164107`, `45.07824` | `∏ 4π Im τ_𝒞\|Δ(τ_𝒞)\|^{1/6}`: `4.164107`, `45.07824` | holds | R01 |
| 6.6 (c), 5.5 IST | `d = 7` | `π·exp(γ − L′/L)·2π/√7 = 13.08193` | `π·7^{−1/2}∏Γ(a/7)^{χ(a)} = 13.08193`; periods of `uω` form `uΛ`, area `\|u\|²A` | holds | none |
| Lerch's formula (input of 6.6 (b)) | NIST DLMF (25.11.13), (25.11.18) | as the route writes it | same; absent from both pins and from every supplier | true, unowned | R01 |
| 5.4 (b) against 6.6 (b) | `d = 7`, `Λ = ℤτ + ℤ` | `log(A/π) + ⅙log\|Δ\| = 1.426502` | `γ + log(2π/√7) − L′/L = 1.426502` | holds | none |
| Headline 2.2 (d) in `Suggested.lean` (unchanged) | elaborated type | the conditions of 1.3 as hypotheses | `ωΛ ⊂ Λ` is equivalent to `𝒪_KΛ ⊂ Λ`; `ω̄ = (1 − i√d)/2` | matches | none |

- Seeded sample: 1.2, 1.4, 2.3, 3.2, 3.3, 3.4, 3.6, 4.2, 5.3, 5.4, 5.5, 6.2 and 6.5 fall in the change (rows above). 2.1 and 4.1 are untouched and unaffected.
- Source locators checked against the text: MilneCM Theorem 9.10 and Remark 9.11 (p. 78), the definition of `art` (p. 78), and Theorem 9.17 (pp. 80–81); NIST DLMF (25.11.13), (25.11.18). Three cited texts could not be read (below).
- Library declarations opened at the pins:
  - Tau Ceti: `TauCeti.ModularForm.siegelFunction` (`NumberTheory/ModularForms/SiegelFunction/Basic.lean` 84), `TauCeti.ModularForm.prod_X_sub_C_siegelFunction_pow_twelve` (`…/JInvariant.lean` 252), `UpperHalfPlane.weierstrassCurve_Δ_periodPair` (`Analysis/SpecialFunctions/Elliptic/Uniformization.lean` 190), `WeierstrassCurve.formalGroup` (`AlgebraicGeometry/EllipticCurve/FormalGroup/Basic.lean` 58), `PowerSeries.order_subst` (`RingTheory/PowerSeries/Substitution.lean` 194), `TauCeti.NumberField.classNumber_eq_LFunction_one_of_discr_ne` (`NumberTheory/NumberField/Quadratic/DedekindZeta.lean` 288).
  - Mathlib: `DirichletCharacter.IsPrimitive.completedLFunction_one_sub` (`NumberTheory/LSeries/DirichletContinuation.lean` 291), `WeierstrassCurve.VariableChange` (`AlgebraicGeometry/EllipticCurve/VariableChange.lean` 57), `IsDedekindDomain.FiniteAdeleRing` (`RingTheory/DedekindDomain/FiniteAdeleRing.lean` 95), `Complex.digamma_one`, `Complex.digamma_one_half` (`Analysis/SpecialFunctions/Gamma/Digamma.lean` 56, 59).
  - Searched and absent at both pins: the derivative of the Hurwitz zeta function at `0`, and the Weierstrass sigma and zeta functions.
- Cross-roadmap citations resolved on main, 13 of 13: ModularCurvesPartII §§1.1, 1.2, 1.4, 1.4a (its Legendre orientation is the one 6.1 uses); EllipticCurves Layer 1 items (i), (ii) and Layer 3; ImaginaryQuadraticClassNumber §2.2 and §3.2 (its last target, and the `g_r` convention); ShimuraVarieties §5.10; ComplexMultiplicationAndExplicitReciprocity §§2.2 and 5.1; AbelianSchemesWithThetaStructuresAndTheirCohomology §1.1 (also at this head). The consumer DivisibilityOfThetaDerivatives cites §§6.1, 6.2, 6.4, 6.5 and 6.6 at this head, all present.
- Record: the README at `30bd232` has Layers 1–5. The head keeps every id, subject and item and adds Layer 6. Removed lines: one sentence of the layer guide, the two "nothing below uses it" clauses, the Layer 4 sentence calling `T` a Lubin–Tate parameter (now restricted to the first two terms), and five reference lines extended.
- Automatic checks: one TeX-syntax hit and the 21 sibling folders, both set aside (below). Dependency check output: `depcheck: 45 roadmaps, 390 edges, 0 problem(s)`. No *Needs:* line of Layers 1–5 cites Layer 6.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by this change) gives only the warning that the declaration at line 47 uses `sorry`. The elaborated signature of `norm_discriminant_eq_one_of_cm` carries every hypothesis of README 2.2 (d); nothing changed. The one-tactic probe was not run: the declaration is the unit-discriminant theorem and is untouched.
- Ownership: the new carriers (the Klein form `𝔨`, `σ_{W,t}`, `Ê^y_C`, the scale `Ω_κ`) compare this roadmap's own objects. No roadmap on main or at an open head defines Klein forms. Searching main and the open heads for Chowla–Selberg, Lerch, Kronecker's limit formula and Epstein's zeta function found no second owner of what Layer 6 states.

Overlap check: read ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties (on main, and its open revision #3027), DivisibilityOfThetaDerivatives, ImaginaryQuadraticClassNumber, SpecialFunctionsJacobiElliptic. Shared objects:

- the class-mean Chowla–Selberg formula: owner ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.5. This roadmap's 5.4 (b) is kept with its own route and says so; the Gamma-value form of 6.6 (b) is stated nowhere else, including at #3027's head.
- Siegel functions and Weber's cubic: owner ImaginaryQuadraticClassNumber §3.2 and Tau Ceti, cited.
- the formal group of `W_C` (6.4): owner here; DivisibilityOfThetaDerivatives 6.1 consumes it.
- SpecialFunctionsJacobiElliptic: nothing shared.

Source independence: changed passages only. 9 passages compared with 2 sources: 6.5 (a), its route and its Origin against MilneCM 9.10, 9.17 and p. 78; the Lerch step of 6.6 against NIST DLMF 25.11; and, for reuse, 6.1, 6.2 (b), 6.3 (b), 6.4 (d) and 6.5 against the supplier texts they cite. None shared beyond forced formulas. Largest share: [ShortProof], 24 of about 55 locators. Contents: the added Layer 6 has no counterpart in [ShortProof] (its sections state results [ShortProof] does not prove) and follows the order of this roadmap's own Layers 1–5: independent. Not readable: Shimura 1971, Selberg–Chowla 1967, Siegel 1961.

Research link: Layer 6 states the route's results in the classical theory of CM elliptic curves: Klein forms and Siegel units (Kubert–Lang), the main theorem of complex multiplication (Shimura 1971, Thm 5.4; Milne 2020, Thm 9.17), and the Chowla–Selberg formula (Selberg–Chowla 1967), which the family's zero-free-region argument uses through Layers 1–5. Rests on the README's summary and MilneCM.

## Not verifiable

- Shimura, *Introduction to the Arithmetic Theory of Automorphic Functions* (1971), Thm 5.4 (cited in 6.5): a book with no open copy.
- Selberg and Chowla, *On Epstein's zeta-function*, J. reine angew. Math. 227 (1967) (cited in 6.6): the publisher's page has no open licence, and the sources service found no legal copy.
- Siegel, *Lectures on Advanced Analytic Number Theory* (TIFR, 1961), Ch. I, Thm 1 (cited in 6.6): the publisher's host could not be reached (certificate mismatch, then time-out) on two attempts.
- Silverman, *The Arithmetic of Elliptic Curves*, IV.1–IV.2 (6.4), and Kubert–Lang, *Modular Units* (6.3): books with no open copy. Their statements were checked by computation instead.

Automatic checks set aside as false positives: the TeX-syntax hit on the Taylor-series line of the Conventions (line 93, untouched) is inside a code span that wraps onto the next line, which a line-by-line scan does not see. The 21 files reported outside the folder are the other roadmap folders this pull request revises, which are its own.

## Source issues

- none

## For the human reviewers

- Three texts cited by the new layer could not be read here: Shimura 1971 (6.5), Selberg–Chowla 1967 and Siegel 1961 (6.6). The new wording was therefore compared only with MilneCM and NIST DLMF; the new mathematics was checked by computation.
