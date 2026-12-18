# Review of WindingQuotientsAndUniformTorsionBounds (pull request #7206 at 8c84dc3)
**Verdict:** needs changes

**Summary.** The roadmap's stated results hold up under computation. The §4.3 intersection formula agrees with the chord formula combined with Merel's formula, and Oesterlé's table of §4.6 has full rank over 𝔽₃ for every unit u. The 87 rank claims of §5.3, the §5.4 factorisations, Parent's bounds of §6.3 and the proof of record of §4.4 also check out. Two findings remain, both false sentences outside the stated results. The §6.5 Check claiming that `[E.IsElliptic]` cannot be dropped is false: Merel's statement stays true for singular Weierstrass cubics. Three arithmetic claims are also false: the threshold in a §4.4 Check, the inequality closing a §4.5 Check, and a divisibility in the proof sketch of §6.3. There are four small corrections and three format notes, none blocking, and nothing for the human reviewers to decide.

## R01 (P2) — The §6.5 Check saying that `[E.IsElliptic]` cannot be dropped is false: without it the statement stays true

A reader who trusts this Check will believe that the hypothesis carries content in `merel_uniform_boundedness`, and the example given does not support the claim. The Check (line 1389) reads: "The hypothesis `[E.IsElliptic]` cannot be dropped: the nonsingular points of the nodal cubic `y² = x³ + x²` over `ℚ(ζ_m)` contain the `m`-th roots of unity."

Mathlib's `WeierstrassCurve.Affine.Point` and its group law are defined for every Weierstrass curve over a field. When the discriminant vanishes, the nonsingular points form `K^×`, the norm-one torus of a quadratic extension `L/K`, or `K⁺`. Over a number field of degree at most `d`, their torsion is either trivial (the `K⁺` case) or a cyclic group of roots of unity of order `m` with `φ(m) ≤ [L : ℚ] ≤ 2d`. So it is bounded in terms of `d`, and the conclusion of `merel_uniform_boundedness` holds for singular cubics too. The bound is the maximum of `B` and the largest `m` with `φ(m) ≤ 2d`. The nodal example has torsion `μ_m` only over `ℚ(ζ_m)`, which has degree `φ(m)`, unbounded in `m`, so it violates no bound that depends on `d`.

The smallest repair is to replace the bullet with a true one. One option: "Dropping `[E.IsElliptic]` keeps the statement true: the nonsingular points of a singular cubic form `K^×`, a norm-one torus or `K⁺`, whose torsion over fields of degree `≤ d` is bounded. The hypothesis is kept because the theorem is about elliptic curves."

## R02 (P2) — Three arithmetic claims outside the stated results are false

Each one gives a reader a wrong number or a wrong reason; none affects a stated result.

- **§4.4, the second Check (line 976).** It says that `|A||B| ≥ 8p^{3/2}` holds for `A = B = {1, …, p − 1}` "only for `p ≥ 67`: the statement is empty for `p ≤ 61`". At `p = 67`, `(p − 1)² = 4356 < 8·67^{3/2} = 4387.3`; at `p = 71`, `4900 > 4786.1`. It should read "only for `p ≥ 71`: the statement is empty for `p ≤ 67`".
- **§4.5, the first Check (line 1036).** It ends with "`65D⁶ > 2g + 1` always". This fails for large `p`. At `D = 2` and `p = 24967` (prime, `p ≡ 3 mod 4`, `p ≡ 1 mod 3`), the genus of `X₀(p)` is `2080`, so `2g + 1 = 4161 > 4160 = 65·2⁶`. What the Check needs is the converse direction: `p ≥ 65D⁶` forces `D ≤ 2g + 1`, because `2g + 1` is about `p/6`. It should read "if `p ≥ 65D⁶` then `D < 2g + 1`".
- **§6.3, the proof (line 1318).** It says that `p^{n′}P` "reduces injectively into a group of order dividing `ℓ^d − 1`". The group is `𝔾_m(κ(𝔏))`, of order `ℓ^f − 1` with `f = f(𝔏) ≤ d`, and `ℓ^f − 1` divides `ℓ^d − 1` only when `f ∣ d`. For example, `ℓ = 3`, `f = 2`, `d = 3`: `8 ∤ 26`. Parent's own remark after Lemme 1.4 states an inequality here, not a divisibility. It should read "into the multiplicative group of the residue field at `𝔏`, of order `ℓ^f − 1 ≤ ℓ^d − 1`". The conclusion `p^{n−n′} ≤ ℓ^d − 1` stands.

## C01 — The second Check of §3.2 does not illustrate the exclusion of `ℓ = 2`

The Check pairs "`ℓ = 2` is excluded: `1 < ℓ − 1` fails" with "multiplication by `2` on an elliptic curve shows that a quotient map with finite kernel does not give a saturated image". Multiplication by `ℓ` has non-saturated cotangent image for every `ℓ`, odd ones included. Its kernel is finite, not connected, so it falls outside the connected-kernel statement of §3.2 altogether. As written, the Check suggests a reason for excluding `ℓ = 2` that it does not supply. EllipticCurveModularityPartII §6.0d frames the same example correctly, as the reason connectedness is assumed. Would "the first bullet shows that a finite kernel is excluded in every characteristic; the bound `e < ℓ − 1` is what fails at `ℓ = 2`" fit?

## C02 — In the proof of §4.4, "two halves of `A`" does not satisfy `A₁ + A₂ ⊂ A`

If `A₁` and `A₂` are the two halves of `A = [a, a + m)`, their sums start near `2a + m/2`, outside `A`. That would break the no-wrap-around claim and the support of `f` on `A`. The construction that works takes intervals of lengths `⌈m/2⌉` and `⌊m/2⌋ + 1`, the first starting at `0` and the second at `a`: their sumset is `A`, and the product of their lengths is at least `m²/4`. Replacing the parenthesis with that description fixes it.

## C03 — In `Suggested.lean`, `merel_uniform_boundedness` follows in one term from `torsion_card_le`

The term `⟨_, fun K _ _ hK E _ => torsion_card_le d K hK E⟩` closes `merel_uniform_boundedness`, as a probe against the elaborated module confirmed. Once §6.4 is proved, this acceptance test asks for nothing more. §6.5 says that this proof deliberately goes through §6.2 and not §6.3, so the declaration is worth keeping. Saying so in its docstring would tell an implementer which route the test is meant to check.

## C04 — The pull request's description does not name five of the suppliers

The description names EisensteinIdealAndRationalTorsion, EllipticCurveModularityPartII, AdelicImagesAndModularCurves, CanonicalModelsAndGonality, ModularCurves, ModularCurvesPartII, RelativeJacobiansAndIntegralCurveModels, NeronModelsAndSemistableAbelianVarieties, KatoEulerSystems, ModularSymbolsPadicLFunctions and CharacterSumsOverFiniteFields. The README also takes sections from JacobianChallengePartII (§§1.2, 2.2), EllipticCurves (Layers 2–4), ModularIwasawaMainConjecturesPartII (§8.7a), HeightsRationalPointsAndObstructions (§§1.0, 1.7) and ModularForms (Layers 3, 5). Adding these five names to the sentence beginning "The roadmap cites those sections, together with" makes the list complete.

## N01 — Six declarations of `Suggested.lean` are not named in the README

`epsilon`, `oesterleMatrix`, `oesterleTable`, `oesterleMatrix_rank`, `primeOrderBound` and `parentBound` do not appear in the README; §4.6, §5.5 and §6.4 describe these objects in prose. Naming them where the objects are introduced would let a reader match the two files.

## N02 — Each `M_d` in the table of §4.6 is the least prime with the required property; saying so would turn the table into a definition

For every `3 ≤ d ≤ 25`, computation shows that `M_d` is the least prime `M > 2d` for which the matrix has rank `d` over `𝔽₃` for every `u`. A Check (or a definition of `M_d` as that least prime) would record this and tie the table to the mathematics rather than to its source.

## N03 — Several `*Needs:*` lines end with a stray semicolon

Examples are §§0.1, 0.2, 0.4, 1.2, 2.1, 4.1, 4.3, 4.4, 6.4 and 6.5.

## Questions for the author

- In the proof of §4.5, "When `p` divides `r` the second path is taken through `(r − 1 : r)`, which is a unit residue": Parent §5.2 has no such case. When `p ∣ r`, `(1 : r)σ = (−r : 1)` is still an element of the form `(a : 1)`, and I could not find which step fails there. Which collision or non-unit does this sentence avoid? I could not reconstruct the paths of Parent's Figure 1 in enough detail to decide.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §0.2 completion along `d·s` | `d = 2` over `𝔽₂`; Milne JV Prop. 3.2 | invariants of `𝔽₂[[t₁,t₂]]` are `𝔽₂[[t₁+t₂, t₁t₂]]`; mixed point is a completed product | holds | none |
| §0.3 cotangent formula | `d = 2, 3`; Parent Lemme 4.15 | `t₁dt₁+t₂dt₂ = σ₁dσ₁ − dσ₂`; `Σt_i²dt_i ≡ dσ₃` mod `(σ)Ω`; signs `a₁dσ₁ − a₂dσ₂ + …` agree | holds | none |
| §0.4 fibre formula | `K = ℚ(i)`, `ℓ = 2, 3, 5` | `(e,f) = (2,1)`, `(1,2)`, `(1,1)²`; `Σef = 2` each | holds | none |
| §1.2 four reduction bounds | `ℓ = 3`, `f = 1` | `(1+√3)² = 7.46 → 7`; additive `≤ 4`; nonsplit `∣ 8`; split `∣ 2` | holds | none |
| §1.3 thresholds | `ℓ = 3`, `d = 3,4,5`; `ℓ = 2`, `d = 3` | `38.39→41`, `100→101`, `275.18→277`, `14.66→17`; `X₁(7)`: `2³ ≡ 1` mod 7 | holds | none |
| §1.4 Parent's quotient lemma | Parent Lemme 1.4, Prop. 2.1; `k = n = 1` | `P` in `𝔾_m` gives cusp `∞`; Tate `u^N = q` gives `N ∣ m`, cusp `0` | holds | none |
| §2.1 winding element at `p = 11` | Merel Lemme 3 against `−(1/5)` times DKSS Prop. 6.11(i) | both give `e•ξ(k) = 0,0,1/5,1/5,0,0,−1/5,−1/5,0,0`; `n₁₁ = 5` | holds | none |
| §2.2 and §3.3 ranks of `𝕋e` | `p = 11,13,17,19,23,37,43,73` | ranks `1,0,1,1,2,1,2,3`; span of `T₁e,T₂e,T₃e` at 73 has rank 2 | holds | none |
| §2.4 rule for `t₁` (DKSS Prop. 5.1) | `p = 43`, `t₀ = T₃` | nonic `= (X+2)(X²−2)(sextic)`; `a₃(43a) = −2`; so `t₁ = T₃ + 2` | holds | none |
| §3.2 Check on `ℓ = 2` | multiplication by `ℓ` | image `ℓ·Cot` is non-saturated for `ℓ = 3` as well | Check misleading | C01 |
| §3.2 integral cotangent | Parent Thm. 4.9 over `ℤ[1/2N]`; NeronModels §6.4d with `e = 1 < ℓ − 1` | odd `ℓ` gives `1 < ℓ − 1`; `ℓ = 2` gives `1 < 1`, false | holds | none |
| §3.3 condition 3 | `T_sT_i = T_{si} + sT_{i/s}` | coefficient of `T_{sk}{0,∞}` is `λ_k`; Parent §4.12 gives the same argument | holds | none |
| §3.4 Check at `N = 11`, `ℓ = 3` | `#X₀(11)(𝔽₃) = 3+1−a₃` | `= 5 = #X₀(11)(ℚ)` | holds | none |
| §4.1 Merel's formula at `r = 2` | rows `(w:t)` | `(0:1),(0:2),(0:1),(1:2)`; difference from the direct form is `{0,1} = 0` | holds | none |
| §4.2 chord formula | ranks of the `(p−1)²` matrix | `0` at `p = 5,7,13`; `2,4,4` at `p = 11,23,37` (`= 2g`); `ξ(2)•ξ(3) = −1` at 11 | holds | none |
| §4.3 first formula | `p ∈ {11,13,17,23,37,43}`, `n ≤ 8`, all `k`, against `−Σ` chord | 0 mismatches | holds | none |
| §4.4 statement (`exists_mul_eq_neg_one_of_intervals`) | brute force over all interval pairs, `q ≤ 289` | largest `|A||B|/q^{3/2}` with no solution: `1.056` (`q = 25`), `1.162` (`q = 256`), against `8` and `8√2` | holds | none |
| §4.4 proof of record | constants | `ε = p²/(32(p−1)q)`; at `p = 2`, `1/p − p^{−3/2} = 0.146 > 1/32` | holds | none |
| §4.4 dyadic Kloosterman input | `max |S(1,n;2^k)|`, `k ≤ 14` | `k = 5`: `14.78 ≤ 16`; `k = 14`: `362.0386 ≤ 362.0387` | holds | none |
| §4.4 Check on `A = B` | `(p−1)²` against `8p^{3/2}` | `p = 67`: `4356 < 4387`; `p = 71`: `4900 > 4786` | false | R02 |
| §4.4 "two halves" | `A = [10,20)` | halves' sums lie in `[25,34]`, outside `A` | slip | C02 |
| §4.5 constants | `D = 2`; `p = 2`, `D = 3` | `64(520/519)²(2080/2076)² = 64.49 < 65`; `128(1+10⁻³) < 129` | holds | none |
| §4.5 Check "`65D⁶ > 2g+1`" | `D = 2`, `p = 24967` | `2g+1 = 4161 > 4160` | false | R02 |
| §4.6 Lemma 6.7 | `(3,29,179)`, `(3,29,181)`, `(3,29,191)`, `(4,37,307)`, `(5,41,419)`; `(3,29,173)` | 0 mismatches; 2 mismatches at 173, as the Check says | holds | none |
| §4.6 table (`oesterleMatrix_rank`) | all 23 pairs, every `u` | rank `d` over `𝔽₃` in every case; each `M_d` is the least such prime | holds | N02 |
| §5.1 Check | `d = 25, 26` | `65·52⁶ = 1.285e12 < 2.542e12`; `65·50⁶ = 1.016e12 > 8.47e11` | holds | none |
| §5.3 ranks | the 28 + 37 + 22 pairs | `A⁽²⁾` has rank `d` over `𝔽₃` except at `(3,43)`, `(3,73)`, `(4,109)`; `A⁽³⁾(4,109)` has rank 4; rank 2 over `ℚ` at 43 and 73 | holds | none |
| §5.4 data | products and squarefreeness | both factorisations multiply out; `gcd(P, P′) = 1`; `Q(2) = 0 = a₅(73a) − 2`; genus 9 by Riemann–Hurwitz | holds | none |
| §5.5 `oesterle_bound`, `prime_le_thirtySeven` | `d = 1..5` | bounds `38.39`, `38.39`, `38.39`, `100`, `275.2`; true maxima 7, 13, 13 for `d ≤ 3` | holds | none |
| `merel_prime_bound` | `d = 2` | `37 < 2¹² = 4096` | holds | none |
| §6.1 Abramovich | Thm. 0.1; `N = 11, 22, 23` | `(7/800)(N²/2)∏ = (7/1600)N²∏`; `0.525`, `1.575`, `2.31` | holds | none |
| §6.2 `primePower_torsion_bounded` | `d = 1`, `p = 2` | least `n₀ = 4` (order 8 occurs, 16 does not); Kamienny–Mazur §1 gives the same argument | holds | none |
| §6.3 `parent_bound` | `d = 1`; Parent Cor. 1.8 | `8320`, `16640`, `188082`, the same formulas; true maxima 7, 9, 8 | holds | none |
| §6.3 proof, "dividing `ℓ^d − 1`" | `ℓ = 3`, `f = 2`, `d = 3` | `8 ∤ 26` | false | R02 |
| `torsion_card_le` | `d = 1` | 12 primes `≤ 37`; bound `188082²·16640²·8320²⁰ ≥ 16` | holds | none |
| §6.5 `merel_uniform_boundedness` | singular cubics; one-term probe | torsion lies in roots of unity with `φ(m) ≤ 2d`; probe closes from `torsion_card_le` | holds; Check false | R01, C03 |
| `[E.IsElliptic]` and `d = 0` binders | elaborated `#check` of all 14 declarations | no section binder lost; `finrank ≤ 0` makes every `d = 0` case vacuous | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | RelativeJacobiansAndIntegralCurveModels §1.6 | yes | yes | `Sym^r_S` over any base, as an algebraic space |
| 0.3 | RelativeJacobiansAndIntegralCurveModels §§1.7, 2.2 | yes | yes | Abel maps; rigidified Jacobian |
| 0.3 | JacobianChallengePartII §§1.2, 2.2 | yes | yes | `Pic⁰` abelian scheme; degree-`d` Abel–Jacobi |
| 0.4 | RelativeJacobiansAndIntegralCurveModels §1.6 | yes | yes | |
| 0.4 | ModularCurvesPartII §13.2 | yes | yes | divisor norm of a field extension |
| 1.1 | ModularCurves Layer 10; AdelicImagesAndModularCurves §6.3 | yes | yes | |
| 1.2 | EllipticCurves Layers 3, 4 | yes | yes | Hasse bound; reduction types and components |
| 1.3 | EllipticCurves Layer 3 | yes | yes | Hasse bound over any finite field (`frobeniusTrace_sq_le_four_mul_card`), giving `#E(𝔽_{ℓ^f}) ≤ (ℓ^{f/2} + 1)²` |
| 1.5 | EllipticCurves Layer 3 | yes | yes | Hasse bound over a residue field of `Q^f` elements, `f ≤ D` |
| 1.2 | NeronModelsAndSemistableAbelianVarieties §§2.2, 6.5–6.6 | yes | yes | |
| 1.2, 1.5 | RelativeJacobiansAndIntegralCurveModels §4.2 | yes | yes | both named theorems present |
| 1.3 | ModularCurves §§10.1–10.3, 10.5; ModularCurvesPartII §6.3 | yes | yes | |
| 1.4 | ModularCurvesPartII §§2.1–2.7, 3.1–3.7, 4.1, 5.2–5.3 | yes | yes | |
| 1.4 | EisensteinIdealAndRationalTorsion §7.1 | yes | yes | prime level, étale `H` |
| 1.4 | NeronModelsAndSemistableAbelianVarieties §§1.2–1.3, 2.2; ModularCurves §0.10 | yes | yes | |
| 1.5 | NeronModelsAndSemistableAbelianVarieties §6.5 | yes | yes | |
| 2.1 | ModularSymbolsPadicLFunctions §§0.2, 0.6–0.8, 1.1 | yes | yes | Drinfeld–Manin splitting is §0.8 |
| 2.1 | ModularCurvesPartII §§6.1, 7.2, 13.2, 14.12 | yes | yes | |
| 2.1 | EisensteinIdealAndRationalTorsion §§1.4, 4.1 | yes | yes | same path `∞ → 0` |
| 2.2 | ModularCurvesPartII §§7.5–7.6, 9.4, 13.3, 13.6, 16.2 | yes | yes | |
| 2.2 | HeightsRationalPointsAndObstructions §1.0 | yes | yes | quotient by an abelian subvariety |
| 2.2, 2.3 | EllipticCurveModularityPartII §§6.0d, 6.0e | yes | yes | |
| 2.2 | ModularForms Layers 3, 5 | yes | yes | |
| 2.3 | ModularCurvesPartII §§16.2, 16.5–16.6; HeightsRationalPointsAndObstructions §1.7 | yes | yes | |
| 2.4 | ModularCurvesPartII §§6.1, 13.2–13.4, 13.6, 16.2, 17.2 | yes | yes | `(T_p)_* = F + ⟨p⟩_*V` |
| 2.4 | KatoEulerSystems §7.9; ModularIwasawaMainConjecturesPartII §8.7a | yes | yes | `modularAbelianVariety_selmer_finite` |
| 2.4 | ModularSymbolsPadicLFunctions §§0.5–0.8; ModularCurves Layer 10 | yes | yes | |
| 2.4 | RelativeJacobiansAndIntegralCurveModels §4.2 | yes | yes | torsion injectivity over `ℤ_(l)`: all torsion for odd `l` (`e = 1 < l − 1`), odd-order torsion for `l = 2` |
| 3.1 | ModularCurvesPartII §§4.8, 5.2–5.3, 6.1, 7.2, 7.5–7.6, 13.2, 13.6, 13.7 | yes | yes | perfect over `ℚ` (§7.6) |
| 3.1, 3.5 | JacobianChallengePartII §1.2 | yes | yes | |
| 3.2 | NeronModelsAndSemistableAbelianVarieties §§1.2–1.3, 6.4d | yes | yes | `e < p − 1` |
| 3.4 | ModularCurvesPartII §9.8 | yes | yes | `w_N` extended over `ℤ` |
| 3.4, 3.5 | RelativeJacobiansAndIntegralCurveModels §4.2 | yes | yes | |
| 3.5 | ModularCurves §§10.1–10.5; ModularCurvesPartII §§4.8, 6.1, 13.2–13.3, 13.6, 13.7 | yes | yes | |
| 4.1 | ModularSymbolsPadicLFunctions §§0.2–0.3; ModularCurvesPartII §14.12 | yes | yes | Manin's presentation over `ℤ[PSL₂]` |
| 4.2 | ModularCurvesPartII §§6.1, 14.11 | yes | yes | |
| 4.4 | CharacterSumsOverFiniteFields §§5.5, 7.3, 7.5 | yes | yes | §7.5 dyadic bound added by this pull request |
| 5.4 | ModularSymbolsPadicLFunctions §§0.2, 0.3, 0.5 | yes | yes | |
| 6.1 | CanonicalModelsAndGonality §§1.7, 7.4, 8.6–8.7 | yes | yes | both named theorems present |
| 6.1 | ModularCurvesPartII §§5.2–5.3, 6.1; AdelicImagesAndModularCurves §6.3 | yes | yes | |
| 6.4, 6.5 | EllipticCurves Layer 2 | yes | yes | |

Downstream use: Merel's theorem (§6.5, `merel_uniform_boundedness`), 7 clauses: number field of degree `≤ d` → Mathlib `NumberField`, `Module.finrank`; elliptic curve → `WeierstrassCurve`, `IsElliptic`; torsion points → `Affine.Point`, `IsOfFinAddOrder`; finiteness → Tau Ceti `MordellWeil/FinitelyGenerated`; prime divisors bounded → §5.5; `p`-power exponents bounded → §6.2 (or §6.3); two cyclic factors → EllipticCurves Layer 2.

Downstream use: Oesterlé's theorem as `C(d, p)` (§5.5), 8 clauses: `X₁(p)` over `ℤ[1/p]` and its cusps → ModularCurves Layer 10 and §1.3; `X₁(p)^{(d)}(ℚ)` → RelativeJacobiansAndIntegralCurveModels §1.6 and §0.4; `C(d, p)` → §1.1; rigidity → §0.1; finite winding quotient → §§2.2–2.3; criterion at `ℓ = 3` → §§3.3–3.4; independence → §§4.5–4.6; the remaining pairs → §§5.3–5.4 (via §§2.4 and 3.5). Not statable at the pins, since there is no integral modular curve carrier in Mathlib, in Tau Ceti or in any `Suggested.lean` on main; the module docstring says so.

Downstream use: Parent's bound (§6.3, `parent_bound`), 5 clauses: reduction types → §1.2 (EllipticCurves Layer 4, NeronModelsAndSemistableAbelianVarieties §2.2); quotient lemma → §1.4; criterion at level `p^{n′}` → §§3.3–3.4; independence → §4.5; inverses in intervals → §4.4 (CharacterSumsOverFiniteFields §§5.5, 7.3, 7.5).

- About 60 source locators were checked against the texts of DKSS (arXiv v2), Parent 1999 (arXiv), Parent 2000 (Numdam), Merel 1996 (author's page), Kamienny–Mazur 1995 (Numdam), Abramovich (arXiv) and Milne's *Jacobian varieties* (author's page).
- Library declarations opened at the pins: 11 Mathlib files (among them `Ideal.sum_ramification_inertia`, `MvPolynomial.esymmAlgEquiv`, `Submodule.eq_bot_of_le_smul_of_le_jacobson_bot`, `ZMod.dft`, `IsLocalRing.CotangentSpace`, `WeierstrassCurve.IsElliptic`) and 9 Tau Ceti declarations (`maninSymbol`, its two relations, `span_maninSymbol_eq_top`, `periodMap_injective`, `dedekindSum`, `kloostermanSum`, `hasse_bound`, the Mordell–Weil finite-generation file).
- Cross-roadmap citations: 16 supplier roadmaps, all on main (12 of them also listed earlier in the merge order); every cited section exists.
- Dependency check: `depcheck: 42 roadmaps, 148 edges, 0 problem(s)`.
- `Suggested.lean` elaborates with 9 `sorry` warnings and nothing else. `#check @` was run on all 14 declarations and compared with the README; the one-term probe of C03 elaborated.
- Python computations: the §4.3 formula against the chord formula (6 primes); Merel's Lemme 3 at `p = 11`; the §4.6 lemma (6 triples) and the table (23 pairs, every `u`, plus minimality); 87 + 6 rank claims of §5.3; the §5.4 polynomials; interval brute force for 15 moduli; the dyadic Kloosterman bound for `k ≤ 14`.
- Overlap check: read EisensteinIdealAndRationalTorsion, EllipticCurveModularityPartII, EllipticCurvePeriodsAndModularParametrizations and EllipticCurveModularity. Shared objects: the winding element at prime level (owner EisensteinIdealAndRationalTorsion §4.1, cited); the winding quotient of the new part (owner EllipticCurveModularityPartII §6.0d, cited); formal immersion of `X₀(N)` itself into new optimal quotients (owner EisensteinIdealAndRationalTorsion §7.9; §3.3 here is a different statement, for symmetric powers). No open pull request among those given treats these objects.

Source independence: 9 passages compared with 4 sources (DKSS, Parent 1999, Merel 1996, Milne), none shared beyond forced statements and formulas; largest share DKSS, on 23 of the 33 Source lines; contents compared with DKSS and with Parent 1999 (§§2–5): independent. The order of Layers 1–4 matches Parent §§2–5, but each layer's scope differs (X_H, the Oesterlé formulas and the congruence criterion come from DKSS and Parent 2000), and the order is forced by §3.4 needing §§1.3–1.4, §3.3 needing §2.2, and §4.5 needing §3.3. The §4.6 table coincides with the least admissible primes (N02).

Research link: the headline targets are Merel's uniform boundedness theorem (Merel 1996), Oesterlé's bound as proved by Derickx–Kamienny–Stein–Stoll (2023), Parent's effective bounds (1999) and the Kamienny–Mazur reduction (1995); this rests on the README's sources, read at their locators.

Scope: mainstream mathematics — Merel, Invent. Math. 124 (1996); Parent, J. reine angew. Math. 506 (1999); Derickx–Kamienny–Stein–Stoll, Algebra Number Theory 17 (2023); Kamienny–Mazur, Astérisque 228 (1995); Parent, Ann. Inst. Fourier 50 (2000). Venues read from Numdam, the msp.org issue listing and the De Gruyter and MR records; no author matches the pull request's.

## Not verifiable

- Rebolledo (Clay Math. Proc. 8): the only copy found is on a third party's page. Its locators in §§0.2, 0.4, 1.2, 3.3, 3.4, 4.2, 4.4, 4.5, 5.5 and 6.2 were not checked; each of these targets is also covered by a source that was checked.
- Bosch–Lütkebohmert–Raynaud §9.3, Deligne–Rapoport VII, Merel 1994, Manin 1972, Mazur 1977 and 1978, Kamienny 1992, Frey 1994 and Kato Cor. 14.3 were not fetched (paywalled or not needed for the sample). The statements they back were checked through the suppliers or through the texts above.

Automatic checks set aside as false positives: the TeX-syntax hit on README line 1173. There, `X_{H,ℚ}` sits inside a code span; it was flagged because the preceding code span runs across the line break from line 1172, which a line-by-line scan does not follow. The rendered text is correct.

## Source issues

- **Misprint** in DKSS at Proposition 5.3 (arXiv v2, p. 19): the source says the tuples `(d₁ = 1, d₂, …, d_m)` represent pairwise distinct elements of `H`; it should say pairwise distinct cosets of `H` in `(ℤ/p)^×/{±1}`, as Lemma 5.5 uses them; affects nothing.
- **Misprint** in Parent1999 at the remark after Proposition 1.3 (arXiv, p. 2): the source bounds the nonsplit case by `2(1 + 3^d)`; it should read `2(1 + l^d)`, since `l = 5` when `p = 3`; affects nothing.
- **Misprint** in Parent1999 at Proposition 1.7 (arXiv, pp. 4 and 24): the source states the hypothesis as `pⁿ ≥ C²(sd)⁶` in §1.2 and as `pⁿ > C²(sd)⁶` in §5; it should use one sign (equality cannot occur, since `65` and `129` are not prime powers); affects nothing.

## For the human reviewers

- none
