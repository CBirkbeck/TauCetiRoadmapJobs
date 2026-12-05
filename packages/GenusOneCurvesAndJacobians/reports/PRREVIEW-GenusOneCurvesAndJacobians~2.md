# Review of GenusOneCurvesAndJacobians (pull request #3790 at 8a705ce)

**Verdict:** needs changes

**Summary.** Changes are needed for five findings, all P2. In §1.2 the composition law of the curve isomorphisms ι_γ has its order reversed. The Checks of §2.1 and §2.5 compute a wrong sign and a wrong Jacobian. The homogeneous j-degree formula of §5.4 drops the degrees of closed points, so it fails over ℚ. And `Suggested.lean` leaves out the K-point coset theorem of the second headline, which can be stated at the pins. There are also eight small corrections and three format notes; nothing is left for a human to decide.

## R01 (P2) — The composition law in §1.2 has the order reversed: ι_γ ∘ ι_δ equals ι_{δγ}, not ι_{γδ}.

An implementer who states the law as written (§1.2, line 220: "ι_{γδ} = ι_γ ∘ ι_δ with the composition order of the left twisted action") gets an identity between maps on different curves. The twisted action is a left action, `(γδ)⋆g = γ⋆(δ⋆g)` (ArithmeticStatisticsPartI §0.3). So ι_γ ∘ ι_δ has source `C_{δ⋆(γ⋆g)} = C_{(δγ)⋆g}`, while ι_{γδ} has source `C_{(γδ)⋆g}`. Witness: take γ = [[1,1],[0,1]] and δ = [[1,0],[1,1]], both of determinant 1. Then `ι_γ(ι_δ(x : y : z)) = (x + y : x + 2y : z)`, which is ι_{δγ}, whereas ι_{γδ} is `(x : y : z) ↦ (2x + y : x + y : z)`. For g = x⁴ − y⁴ the two source quartics `g(2x + y, x + y)` and `g(x + y, x + 2y)` already differ at (0, 1): 0 against −15.

The correct law is `ι_{γδ} = ι_δ ∘ ι_γ`, so γ ↦ ι_γ reverses composition. Replacing the clause by that is the whole repair.

## R02 (P2) — The first Check of §2.5 gives −x⁴ − y⁴ the wrong Jacobian: its invariants are (12, 0), so its Jacobian is E_{12,0}, not E_{−12,0}.

As written, the Check contradicts the theorem of §2.5 and the section's third Check. That Check correctly gives x⁴ + y⁴ and its negative the same invariants (12, 0). A reader who tests Weil's theorem on this example gets a curve that is not even ℝ-isomorphic to the Jacobian. With a = e = −1 we get `I = 12ae = 12` and `J = 0`, so the Jacobian is `E_{12,0} : Y² = X³ − 324X`. By the criterion of §0.2, `E_{−12,0} : Y² = X³ + 324X` would be isomorphic to it only if u⁴ = −1, which has no real solution.

`E_{−12,0}` is the Jacobian of x⁴ − y⁴ (as §2.4 correctly uses). In the Check at line 422, replace it by `E_{12,0} : Y² = X³ − 324X`. The rest of the Check (`C_g(ℝ) = ∅`, `[C_g] ≠ 0`) then holds.

## R03 (P2) — The second Check of §2.1 has the wrong sign: (X, Y) ↦ (−X, iY) pulls ω_E back to iω_E, not −iω_E.

This Check is the witness for the convention that the automorphism (x, y) ↦ (u²x, u³y) scales ω_E by u⁻¹, and with the wrong value it pins the opposite convention. The computation is `α^*(dX/(2Y)) = d(−X)/(2iY) = (−1/i)·dX/(2Y) = i·ω_E`. Equivalently, α is the map with u = −i (u² = −1, u³ = i), and u⁻¹ = i. Replace "−i ω_E" by "i ω_E" at line 297. The Check's conclusion (α fixes O and is not a translation) is unaffected.

## R04 (P2) — The homogeneous j-degree formula in §5.4 omits the degrees of closed points, so its "equality holds" is false over a field that is not algebraically closed.

§5.3 lets p run over monic irreducible polynomials, weighted by deg(p). Read in that convention, the sum `Σ_{p ∈ ℙ¹} min(3 v_p(I), v_p(Δ))` at line 699 lacks the weight. Witness over ℚ: g = x³y − (t² + 1)xy³ − (t² + 1)y⁴ with (α, β) = (2, 0). Then I = 3(t² + 1), J = 27(t² + 1), `Δ = (t² + 1)²(4t² − 23)`, and `j_g = 6912(t² + 1)/(4t² − 23)` has degree 2.

The formula as written gives 12 − (2 at t² + 1, plus 6 at ∞) = 4. With the weight deg(t² + 1) = 2 it gives 12 − (4 + 6) = 2.

Repair: write `Σ_p deg(p)·min(3 v_p(I), v_p(Δ))` over the closed points, or let p run over ℙ¹(k̄). The Lean statement `ratFuncMapDegree_jMap` uses the gcd form and is unaffected.

## R05 (P2) — Suggested.lean leaves out the part of the second headline that can be stated at the pins: the coset theorem of §3.2, and the point form of π = [2] ∘ φ_O.

The Summary includes "π(C_g(K)) is the coset of 2E(K) cut out by the quartic's cubic invariant" in the second headline. The module docstring names as not statable only Weil's theorem, the scheme C_g and the Weierstrass surface. The coset statement needs nothing beyond the file's own `coveringX`, `coveringY` and Mathlib's points, and the following elaborates against the file at the pins:

```lean
theorem coveringImage_coset {K : Type*} [Field K] (h2 : (2 : K) ≠ 0) (h3 : (3 : K) ≠ 0)
    (g : BinaryQuartic K) (hΔ : disc g ≠ 0)
    (hsol : ∃ x y z : K, (x, y) ≠ (0, 0) ∧ z ^ 2 = eval g x y) :
    ∃ P₀ : (curveIJ (invI g) (invJ g)).toAffine.Point,
      {P | ∃ x y z : K, (x, y) ≠ (0, 0) ∧ z ^ 2 = eval g x y ∧
        ((z = 0 ∧ P = 0) ∨ ∃ h, P = .some (coveringX g x y z) (coveringY g x y z) h)} =
      {P | ∃ Q, P = P₀ + 2 • Q} := by
  sorry
```

There is a second gap. `coveringX_linearFactorForm_eq_double` states only the X-coordinate of the §2.3 identity, and [−2] ∘ φ_O satisfies that too. The point identity, `.some (coveringX …) (coveringY …) h = 2 • .some (9 * X) (27 * z) h'`, also elaborates. It is the statement that fixes the sign that §3.1's Check π_g(1 : 0 : 1) = −P relies on (at I = 3, J = 0, X = 2 both Y-coordinates are −105z/32).

Repair: add the coset theorem, and if wanted its μ-fibre form with Tau Ceti's `WeierstrassCurve.Affine.μ`. Then state the doubling identity on points rather than on X-coordinates, and correct the docstring accordingly.

## C01 — The README and the description say that EllipticSurfacesAndUniruledness consumes this roadmap; at its head it does not.

The README says so at lines 45–47 ("and consumes the j-map of a quartic family and its degree") and under Downstream consumers at lines 905–907 (it "consumes §0.1, … §§5.2–5.6 … and §6.3"). The description has "that roadmap consumes the j-invariant and `ratFuncMapDegree` from this one".

At its head, EllipticSurfacesAndUniruledness puts the binary-quartic Jacobian and the quartic j-map under "Not owned here". It says its §4.1 uses only j ∈ k(t) and its own `ratFuncMapDegree`, has no supplier contract for this roadmap, and lists this roadmap as a consumer of its Layer 3. Since §6.3 here consumes its §3.3, the two sentences describe a supply in both directions. Delete the consumer claims (README and description), or say only that its §4.1 applies to the j-maps computed here.

## C02 — Four declarations of Suggested.lean ask an implementer for nothing.

- `disc_mul_twentySeven`, `syzygy` and `Δ_curveIJ` close by unfolding the definitions and `ring`, for instance `simp only [disc, invI, invJ]; ring`.
- `ratFuncMapDegree_eq_finrank` is `(RatFunc.finrank_eq_max_natDegree f).symm`, a theorem Mathlib already has, and it needs no nonconstancy hypothesis (`hf` is unused).

The first two also restate targets of ArithmeticStatisticsPartI §0.3 and ArithmeticStatisticsPartII §1.5. Mark the four as sanity checks of the local copies, or keep them in the README as Checks. Convention 11 already cites the Mathlib theorem.

## C03 — The docstring of j_curveIJ promises an equivalence that the statement does not contain.

The docstring says that ellipticity of `E_{I(g),J(g)}` is equivalent to Δ(g) ≠ 0. The theorem instead assumes `[IsElliptic]` and proves only the two j formulas, and under that instance `h2` and `h3` are automatic, since `Δ(E) = 2⁴3¹²Δ(g)` is then nonzero. Either drop the clause from the docstring, or state the equivalence (the third API bullet of README §0.1) as its own theorem.

## C04 — §§4.2 and 4.5 use E_{A,B} for y² = x³ + Ax + B, which convention 5 calls E_{−A/27, −B/27}.

By convention 5, `E_{A,B}` is `Y² = X³ − 27AX − 27B`. Under that reading the Check at line 628 ("E_{−3A, −27B} scaled by u = 2, which is E_{A,B} scaled by u = 3") is false: E_{A,B} scaled by 3 is E_{81A, 729B}. The same notation appears at lines 547 and 616. Writing "the curve y² = x³ + Ax + B" in place of `E_{A,B}` makes all three sentences true.

## C05 — The integer bounds α, β of §5.1 are natural numbers in Lean.

§5.1 allows integers α, β (line 635), but `natDegree_invariants_le` takes `α β : ℕ`. So bounds with β < 0 are not covered, for example α = 4, β = −1 (deg a_i ≤ 4 − i). Either say "natural numbers" in the README, or state the Lean theorem with integer bounds on `Polynomial.degree`.

## C06 — Several locators do not point to what they are cited for.

- [CF] Lemma 5 is on p. 5, not p. 4 (§1.2, line 239).
- [CF] Theorem 13, cited for §3.2, states z ∘ q = δ and describes the image of q. It supports the μ-step of the proof, not the coset statement about π_g, which has no locator.
- Fisher's degree-two Weierstrass model in §6 is x³z + a₂x²z² + a₄xz³ + a₆z⁴, without the factor 4 that line 615 attributes to "[Fi], §6". The quartic with the factor 4 is the projection quartic of ArithmeticStatisticsPartII §1.7.
- [AKM] is cited eight times with no theorem or section number.
- §§5.1–5.3, 5.5, 5.6 and 6.2 carry no locator. Give one, or say that the statement is elementary and proved here.

## C07 — §5.5 describes an implementation rather than mathematics.

Lines 721–724 ("decidable by normalization (decide over ZMod p, norm_num over ℚ) … the only remaining computation") are guidance on tactics. Together with the section title "Certificates", they present a coprimality lemma as a computational certificate. Keep the lemma (`deg(N/D) = max(deg N₁, deg D₁)` when N₁ and D₁ are coprime) and drop the sentence.

## C08 — It is unclear which way the ArithmeticStatisticsPartII §1.14 supplier entry points.

Line 952 has "From §1.14: genus one stabilizer schemes (consumer of §§2.5, 4.2, 4.4 here)". That reads as §1.14 consuming this roadmap, which would be an upward edge from a roadmap on main. In fact no *Needs:* line here uses §1.14, and the *Needs:* of ArithmeticStatisticsPartII §1.14 do not cite this roadmap. Delete the entry, or name the target here that uses §1.14.

## N01 — Suggested.lean imports four `Mathlib.*` submodules; the required form is the single line `import Mathlib` followed by the `TauCeti.*` module.

## N02 — The README cites EllipticSurfacesAndUniruledness by pull-request number ("open PR 3789" thirteen times, plus the URLs at lines 46, 902 and 978), and so do the Suggested.lean docstrings (lines 24, 155–156, 201, 207); cite it by name and section.

## N03 — Bookkeeping gaps in the supplier contracts and Needs lines.

- The Tau Ceti contracts omit `WeierstrassCurve.toAbelianVariety` (E_{I,J} as an abelian variety, which "jacobian C ≅ E" in §§2.2 and 2.5 needs) and `WeierstrassCurve.quadraticTwistOf` (cited in §0.2).
- `ker_μ_eq` is `WeierstrassCurve.Affine.ker_μ_eq`.
- The *Needs:* line of §4.5 lists "[Fi], §6", which is a source rather than a supplier.

## Questions for the author

- Which results of [AKM] support §§2.3–2.5, 3.1, 3.2, 4.2, 4.4 and 6.3? The article is behind a paywall and the citations carry no theorem or section number, so I could not check any of them.

## Verified sound

| Statement | Instances | README side | Computed | Result |
|---|---|---|---|---|
| §0.1 Δ, j of E_{I,J} (`Δ_curveIJ`, `j_curveIJ`) | x³y − xy³; x⁴ + x²y² + y⁴ | (3,0,4), j = 1728; (13,70,144), j = 35152/9 | Δ(E) = 2⁴3⁹·108 = 2⁴3¹²·4; 6912·27/108 = 256·27/4 = 1728; 256·2197/144 = 35152/9 | agrees |
| §0.2 isomorphism criterion, β_u | (3,0) vs (12,0); β_u pullback | not ℚ-isomorphic, ℚ(√2)-isomorphic; β_u^*ω = uω | u⁴ = 4: no rational u, u = √2; d(X/u²)/(2Y/u³) = u·ω | agrees |
| §1.1 smoothness | x⁴ − y⁴; (x² − y²)² | HC Δ = 2⁴·(−256); singular | 2⁻⁸disc₄(4g) = 2⁴Δ(g); Δ((x²−y²)²) = 0 | agrees |
| §1.2 composition of ι_γ | γ = [[1,1],[0,1]], δ = [[1,0],[1,1]] | ι_{γδ} = ι_γ ∘ ι_δ | ι_γι_δ = (x+y : x+2y : z) = ι_{δγ}; ι_{γδ} = (2x+y : x+y : z) | R01 |
| §1.2 ι_γ^*ω_g, s_λ^*ω_g, π_g ∘ s_λ | general γ, λ | ω_{γ⋆g}; λω; β_λ ∘ π_{λ²g} | YdX − XdY = detγ(ydx − xdy), z·detγ; g₄(λ²g) = λ⁴g₄, both sides (3λ²g₄/4z², 27λ³g₆/8z³) | agrees |
| §2.1 translations (sample; [Fi] Lemma 2.4, p. 4) | (−X, iY) on Y² = X³ − X | −iω_E | d(−X)/(2iY) = iω_E; u = −i, u⁻¹ = i | R03 |
| §2.2 twisting lemma ([Fi] Lemma 2.5, pp. 4–5) | ψ' = τ_R ∘ ψ | μ independent of ψ | ψ'⁻¹(P + ψ'(Q)) = ψ⁻¹(P + ψ(Q)); source has α, α⁻¹ swapped | agrees |
| §2.3 linear-factor form (sample; [Fi] Prop 2.3 p. 4, §6 p. 25) | q_O; I = 3, J = 0, X = 2 | I(q_O) = I; π = [2]φ_O | I = −3·(−I/3); X: (9X⁴+6IX²+8JX/3+I²)/4z² both; Y: −105z/32 both | agrees |
| §2.4 isomorphism at a zero (sample; [Fi] Prop 2.3) | x⁴ − y⁴ over ℚ(i) | E_{−12,0}, differences in E[2] | ι_γ^*ω_{q_O} = ω_g gives ψ^*ω = ω_g/6; E[2] = (0,0), (±18i,0) | agrees |
| §2.5 Weil (sample; [CFS] Thm 2.8(iii) p. 6) | c₄ = 2⁴I, c₆ = 2⁵J; −x⁴ − y⁴ | E_{−12,0} for −x⁴ − y⁴ | CFS curve = E_{16I,64J} ≅ E_{I,J} by β_2; I(−x⁴−y⁴) = 12, E_{12,0} | R02 |
| §3.1 covering map | q(P); (X:Y:Z) | (6g₄z : 27g₆ : 8z³); π(1:0:1) = −P | all weight 6; g₄(1,0) = 4ξ/3, g₆(1,0) = −8η/27 → (ξ, −η); π^*ω = 2·(1/6) = 1/3 | agrees |
| §3.2 coset and cubic invariant (sample; [CF] Thm 13 p. 10) | P = (−3,12) on x³ − 43x + 42 | (I,J) = (43/27, −42/27); class (−1,−1,1) | 144 = 144; values (−4,−9,4) with roots (1,6,−7); CF Thm 13 gives z ∘ q = δ only | agrees; C06 |
| §4.1 plane cubics (sample; [CFS] Def 2.3, Thm 2.8 pp. 5–6) | z = 1 chart; M = λ·1 | three forms agree; factor det M | (xdy − ydx)/U_z = dx/U_y via Euler; M^*ω_U = λ³ω_{U∘M} | agrees |
| §4.2 Jacobian of a cubic | Weierstrass cubic; Fermat | I(F) = c₄, J(F) = 2c₆; c₆ = 5832 | F = 4(x³z+Axz³+Bz⁴): I = −48A, J = −1728B; (36x, 216y) gives ω_U/6 | agrees; C04 notation |
| §4.3 quadric intersections (sample; [CFS] Def 2.4 pp. 5–6) | N of the Check; (2,3,1,4) | det N = 11; 2⁻⁸Δ(F_Q) | det N = 11; c₄(Q) = 2⁻⁴·2⁴I(F); Δ(Q) = 2⁻¹²·16Δ(F); 3-cycle is even | agrees |
| §4.4 Jacobian of Q^h | generic h | F as printed; (16I, 64J); ω_{Q^h} = ω_h/2 | det(λA₁+μA₂) = 2μ·det₃, matches; I = 16I(h), J = 64J(h); (ydx − xdy)/2z | agrees |
| §5.1 isobaric bounds (sample; no locator) | x⁴ + tx²y² + y⁴, (1,0) | deg I, J, Δ = 2, 3, 4 ≤ 2, 3, 6 | top quartic x²y² has Δ = 0; weights of ace 0+2+4 = 6 | agrees |
| §5.2 generic fibre (sample; no locator) | x⁴ + ty⁴; x⁴ + txy³ | j = 1728; j = 0 | I = 12t, Δ = 256t³, 256·1728t³/256t³; I = −3·0·t = 0 | agrees |
| §5.3 degree of a rational function (sample; no locator) | 16(t²+12)³/(t²−4)²; (t−1)/(t−1) | 6; 0 | poles 2 + 2 + (6 − 4) = 6; constant 1; Mathlib lemma holds for all f | agrees |
| §5.4 j-degree headline (`ratFuncMapDegree_jMap`) | x³y − txy³ − ty⁴; s = t² + 1 family | 1; homogeneous form equality | max(3,3) − 2 = 1; unweighted 12 − 8 = 4 ≠ 2 = actual | gcd form agrees; R04 |
| §5.5 coprimality (sample; no locator) | N = 0; 3t/(t²(4t−27)) | deg = max(deg N₁, deg D₁) | N₁ = 0 forces D₁ constant: 0 = 0; G = t, N₁ = 3 | agrees; C07 |
| §5.6 specialization (sample; no locator) | x³y + sx²y² − ty⁴, s ↦ 0 | degree 2 drops to 0 | I = s², Δ = t(4s³ − 27t); φ(D₀) = −27t² ≠ 0; 0 ≤ 2 | agrees |
| §6.1 minimalization (sample; [Mi] III, [Si] VII.1) | (t⁴,t⁶); (1,1) at weight 1 | (1,1), d = 0; not minimal at ∞ | reflect gives s⁴, s⁶; v_p(u) ≥ 1 forces p⁴ ∣ A', p⁶ ∣ B' | agrees |
| §6.2 index (sample; no locator) | x⁴ + tx²y² + y⁴; x⁴ + t⁴y⁴ | d = 1, 2+2+8; d = 0 | deg D₀ = 4, v_∞ = 8; I₂, I₂, I₂* (v_∞(A,B,Δ) = 2,3,8); (−324t⁴, 0) → (−324, 0) | agrees |
| §6.3 χ = d headline (sample; [Mi], [AKM]) | x⁴ + ty⁴; x³y + tx²y² − y⁴ | III, III*; 3I₁ + I₃*, deg j 6 | v(A,B,Δ) = (1,∞,3), (3,∞,9); v_∞(Δ) = 9 with v_∞(A,B) = 2,3; 3 + 3 = 6 | agrees |
| Lean `natDegree_invariants_le` | α = 4, β = −1 | integers allowed | Lean binders `α β : ℕ` | C05 |
| Lean padding probe | four declarations | sorried targets | simp only + ring closes three; `RatFunc.finrank_eq_max_natDegree` closes one, hf unused | C02 |
| Lean Layer 6 (`exists_isMinimalShortData`, `isMinimalShortData_unique`) | (α+2β+1)/2 in ℕ | ⌈(α+2β)/2⌉ | 2m ≤ 4⌈m/2⌉, 3m ≤ 6⌈m/2⌉; uniqueness uses no h2, h3 | agrees |

- Source locators checked against the text: 16. Fisher: Lemmas 2.4–2.5, Proposition 2.3, Proposition 5.19, Lemma 5.21, Proposition 5.23, the §5.4 differentials, §6. Cremona–Fisher–Stoll: Definitions 2.2–2.4, Theorem 2.8, Lemma 3.11. Cremona–Fisher: §1, Lemma 5, Theorem 13. Bhargava–Shankar: Theorem 3.2, p. 23. All correct except the C06 items.
- Library declarations opened at the pin: 18 in Mathlib (`RatFunc.finrank_eq_max_natDegree`, `num_div_denom`, `intDegree`, `WeierstrassCurve.IsMinimal`, `IsShortNF`, `variableChange_j/c₄/c₆`, `exists_variableChange_of_j_eq`, `Affine.Point`, `slope`, `addY`, `Polynomial.reflect`, `natDegree_map_le`, `ProjGenLinGroup`, `QuadraticMap.Anisotropic`, `not_anisotropic_iff_exists`, `Module.finrank_mul_finrank`). 21 in Tau Ceti, including `shortCurve`, `smul_shortCurve`, `projModel`, `toAbelianVariety`, `pointAddEquivPicZero`, `invariantDifferential`, `pullbackDifferential_mulByIntIsogeny_invariantDifferential`, `Affine.μ`, `ker_μ_eq`, `exists_smul_eq_minimal`, `degreeOneEquivPicZero`, `genus_eq_of_sq_eq`, `quadraticTwistOf`.
- Cross-roadmap citations resolved, all present: on main ArithmeticStatisticsPartI §0.3, ArithmeticStatisticsPartII §§1.5–1.7 and 1.14, HyperellipticCurves conventions 1–4 and §§0.1–0.6, SchemeAndStackFoundations §§0.11, 3.2, 3.6, JacobianChallenge Layers B and D, EllipticCurves Layers 0.5, 4, 5, 7 (also at its open revision), AlgebraicCurves §§9.1–9.3, 10.5, NeronModelsAndSemistableAbelianVarietiesPartII §§2.1, 4.17; at the open head EllipticSurfacesAndUniruledness Conventions 9–10 and §§3.2–3.7.
- Dependency check output: `depcheck: 51 roadmaps, 230 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: two failures, both real and about form: pull-request numbers (N02) and imports (N01). None set aside.
- Elaboration: `lake env lean` on `Suggested.lean` gives only `sorry` warnings. In a probe copy, the coset statement and the point form of the doubling identity elaborate. The elaborated types of all 29 declarations match their README statements except C05; no section binder is lost.

Downstream use: Weil's theorem for binary quartics (§2.5; first headline), 7 clauses: K with 2, 3 invertible → convention 1; g → ArithmeticStatisticsPartI §0.3 `BinaryQuartic`; Δ(g) ≠ 0 → ArithmeticStatisticsPartI §0.3; C_g smooth projective geometrically integral → §1.1 over HyperellipticCurves §§0.2–0.3; `jacobian C_g` → SchemeAndStackFoundations §3.6; E_{I,J} as an abelian variety → Tau Ceti `WeierstrassCurve.shortCurve`, `WeierstrassCurve.toAbelianVariety` (N03); descent of the isomorphism → §2.2 with SchemeAndStackFoundations §0.11.

Downstream use: degree of the j-map (§5.4; third headline; `ratFuncMapDegree_jMap`), 6 clauses: k, 2, 3 ≠ 0 → hypotheses; g over k[t] → `BinaryQuartic k[X]`; Δ ≠ 0 → `disc`; j_g → `jMap` (§5.2); degree → `ratFuncMapDegree` (EllipticSurfacesAndUniruledness Convention 10, local copy); gcd → Mathlib `EuclideanDomain.gcd`.

Downstream use: χ(O_{X_g}) = d(g) (§6.3), 6 clauses: k algebraically closed of characteristic not 2, 3 → §6.3; X_g → NeronModelsAndSemistableAbelianVarietiesPartII §4.17; its Jacobian fibration → the same §4.17; minimal data and d(g) → §§6.1–6.2; data to surface → EllipticSurfacesAndUniruledness §3.3; χ = d → EllipticSurfacesAndUniruledness §§3.4, 3.7.

Overlap check: read EllipticSurfacesAndUniruledness (open), EllipticCurves (main and its open revision), ArithmeticStatisticsPartII, ArithmeticStatisticsPartI, ArithmeticStatisticsPartVI; shared objects and owners: `ratFuncMapDegree`, `HasWeightAtMost` and minimality on ℙ¹ → EllipticSurfacesAndUniruledness Conventions 9–10 and §3.2 (local copies here); BinaryQuartic, I, J, Δ → ArithmeticStatisticsPartI §0.3; g₄, g₆, `curveIJ`, q_O, `quarticOfPoint`, cubic invariant → ArithmeticStatisticsPartII §§1.5–1.6; WC(E/K) → EllipticCurves Layer 7; none owned twice.

Source independence: 13 passages compared with 4 sources (Fi, CFS, CF, BS), and none shares wording beyond formulas and forced definitions. The largest share of locators is Fi's, 18 of 53. Its contents (§§2–10) compared with Layers 0–6: independent.

Research link: Layers 2–4 are Weil's theorem in the form Fisher (2008) proves and Cremona–Fisher–Stoll (2010) use for minimising and reducing n-coverings in explicit n-descent. Layer 3 is the 2-covering behind the orbit parametrisation of Cremona–Fisher (2009) and Bhargava–Shankar (2015). This rests on the README and on [CFS] §§1–2 and [BS] §3.1.

## Not verifiable

- [Si] Silverman, *The Arithmetic of Elliptic Curves* (§§0.1, 0.2, 2.2, 5.4, 6.1): book behind a paywall; the sources service found no legal copy.
- [Mi] Miranda, *The Basic Theory of Elliptic Surfaces* (§§5.4, 6.1, 6.3): no legal copy found; one attempt at the author's own page timed out.
- [AKM] An et al., J. Number Theory 90 (2001) (eight citations): only a paywalled page; the citations also carry no locator.
- [We] Weil, Arch. Math. 5 (1954) (§2.5): only a paywalled page.
- [Ca] Cassels, *Lectures on Elliptic Curves* §8 (§2.3): book; no legal copy found.

## Source issues

- **Misprint** in Fi at Lemma 2.5, proof, printed p. 5: the source writes the torsor action with the isomorphism α : C → E and its inverse interchanged, α(P + α⁻¹Q); it should be α⁻¹(P + α(Q)); affects nothing.

## For the human reviewers

- none
