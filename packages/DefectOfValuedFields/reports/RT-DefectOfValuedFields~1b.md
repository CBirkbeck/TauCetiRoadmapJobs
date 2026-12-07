<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26745#issuecomment-7492226270 -->
Red team round 1 pass b (claude) of 5db2460

Verdict: needs_changes

**Source independence:** 31 passages compared with 14 sources, none shared beyond one 16-word statement of standard terms (CKR Theorem 1.3); largest share K10a, 73 of 291 locators; contents compared with K10a: independent. Not compared: the seven uncertified texts.

**Research link:** Layers 2, 6, 8 and 9 are the valuation-theoretic input of local uniformization in Knaf–Kuhlmann 2005 and 2009; Layers 5 and 7 are the defect classification that Kuhlmann–Rzepka 2023 and Cutkosky–Kuhlmann–Rzepka 2025 relate to Gabber–Ramero's deeply ramified fields. Rests on the README summary and on KK05, KK09, KR23, CKR as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Ostrowski's defect formula, the first headline of the Summary, can be stated at the pins and is not stated in `Suggested.lean`

   The Summary's first headline (README line 13) is the formula `[L : K] = Σ dᵢeᵢfᵢ` over all
   prolongations, together with "each `dᵢ` is a power of `p`". `Suggested.lean` states only the second
   half (`exists_relfinrank_henselization_sup_eq`, one prolongation at a time). Its module docstring
   (lines 50–53) says that every headline is stated and then that this one is not, because it is the
   degree formula of the tensor decomposition, which LocalFieldsRamificationPartII §1.4 owns. That
   section states an isomorphism of algebras (`TauCetiRoadmap/LocalFieldsRamificationPartII/README.md`
   line 407 on), not the degree formula in terms of the decomposition fields of this file; README §1.1
   (line 250) lists `[L : K] = Σᵢ [L_{Wᵢ}ʰ : Kʰ]` as a statement to prove here. So an implementer who
   proves every `sorry` of the file has not proved the formula the roadmap names first.

   Every carrier is already in the file. For a finite `L ⊆ Kᵃ` choose, for each prolongation `W` of `V`
   to `L`, a valuation subring `U_W` of `Kᵃ` restricting to `W`; the local degree `[L·Kʰ : Kʰ]` for
   `Kʰ = henselization K U_W` does not depend on the choice, two such `U_W` being conjugate over `L`.
   A statement of this shape (not elaborated by me: this pass runs no Lean) would do:

   ```lean
   theorem finrank_eq_finsum_relfinrank_henselization {K : Type*} [Field K]
       (V : ValuationSubring K) (L : IntermediateField K (AlgebraicClosure K))
       [FiniteDimensional K L]
       (U : {W : ValuationSubring L // W.comap (algebraMap K L) = V} →
         ValuationSubring (AlgebraicClosure K))
       (hU : ∀ W, (U W).comap (algebraMap L (AlgebraicClosure K)) = W.1) :
       Module.finrank K L =
         ∑ᶠ W, (henselization K (U W)).relfinrank (henselization K (U W) ⊔ L) := by
     sorry
   ```

   Instances computed: `ℚ(√2)/ℚ` at `7`, two prolongations, `√2 ∈ Kʰ` for each, `1 + 1 = 2`; the
   trivial valuation, one prolongation, `Kʰ = K`, the single term is `[L : K]`;
   `𝔽_p(t, s)/𝔽_p(t, sᵖ)`, one prolongation, `Kʰ/K` separable, the term is `p = d·e·f` with
   `d = p`. With Ostrowski's lemma at each `U W` this is `[L : K] = Σ p^{nᵢ}eᵢfᵢ` with `p^{nᵢ} = dᵢ`.
   Smallest repair: add the statement (with README §1.1 naming it), and replace the two sentences of the
   docstring by one that says which statement carries the formula.

2. **F02** (P2) The step "arbitrary height" in the route of §9.3 is not the reduction of the source, and no target of the roadmap makes it work

   The route (README lines 1560–1563) passes from finite to arbitrary height "by descent to a subfield
   of finite transcendence degree over the prime field (finite height, LocalFieldsRamificationPartII
   §5.3)". The finite-height case needs the smaller base field to be a tame (separably tame) field. The
   only tool in the roadmap that makes a subfield of a tame field tame is §6.4, and it needs the residue
   field of the large field to be algebraic over that of the subfield. A subfield of finite
   transcendence degree over the prime field has a residue field of finite transcendence degree, so for
   a tame `K` whose residue field has infinite transcendence degree over its prime field (a Hahn field
   `k((x^ℚ))` with `k` algebraically closed of infinite transcendence degree) no such subfield meets the
   hypothesis of §6.4, and the route stops there.

   The source does something else. K19 Proposition 5.7 (K19 lines 887–893) descends to a separably tame
   subfield `K₀` of finite rank with `κ_{K₀} = κ_K` and `Γ_K/Γ_{K₀}` torsion-free, over which the
   function field is defined with the same degree over `K₀(T)`; it takes this from K16 Corollaries 3.8
   and 3.16 (K16 lines 675–681 and 816), which are derived from K16 Lemma 3.7, that is, from §6.4. The
   README cites neither corollary anywhere, and the *Needs:* line of §9.3 has nothing that supplies
   them.

   Smallest repair: state the two corollaries as a bullet of §6.4 (for a valued function field `F` with
   transcendence basis `T` over a tame, respectively separably tame, field `K` there are a tame,
   respectively separably tame, subfield `K₀` of finite height with `κ_{K₀} = κ_K` and `Γ_K/Γ_{K₀}`
   torsion-free and a function field `F₀` over `K₀` with `F = K·F₀` and
   `[F₀ : K₀(T)] = [F : K(T)]`; K16 Corollaries 3.8, 3.16), and in the route of §9.3 replace the clause
   by "arbitrary height by descent to such a `K₀` (§6.4; K19 Proposition 5.7)". Tested on the instance
   above: `K₀` then has residue field `k`, so §6.4 applies.

Two findings (both P2), eight small corrections and three format notes. No stated result was found
false; the two findings concern a headline that the acceptance file omits although it can be stated,
and one step of a proof plan that no target of the roadmap supports.

## C01 — The open problem (HR) is in K11 §5.2, not §7

The Check of §9.3 (line 1581) sends the reader to K11 §7, which is the section on languages and has
other open problems. (HR) follows the henselian rationality theorem in §5.2 (K11 line 1389; §5.2
begins at line 1358, §6 at 1455, §7 at 1630). Write "K11 §5.2, after Theorem 5.10".

## C02 — RigidAnalyticGeometry §0.2 has weak stability only; Gruson's stability is not there, and it is not "a different notion"

Line 1743 gives "Weak stability and Gruson's stability of the fraction field of a Tate algebra" to
RigidAnalyticGeometry §0.2 and calls it a different notion. That section
(`TauCetiRoadmap/RigidAnalyticGeometry/README.md` line 185, "Weak stability and finite
normalisation") treats `TauCeti.IsWeaklyStable` and the weak stability of the Gauss fraction field;
Gruson's name does not occur in that README. Stability in Gruson's sense is the defectless property
(§2.1 says so, line 426), and his theorem on Tate algebras is an instance of §8.2. Write "Weak
stability, of a field and of the Gauss fraction field: RigidAnalyticGeometry §0.2, a different
notion", and, if wanted, name Gruson's theorem among the instances of §8.2.

## C03 — K19c Example 2.2 does not show that the original form of K10a Lemma 4.13 fails

§5.4 (lines 935–936) says that the "relatively algebraically closed" form of the lemma fails for
inseparable `K/K₀` and cites the example. K19c says that the proof was faulty and that the corrected
statement is weaker (K19c lines 61–64); the example refutes the field-theoretic assertions used in
that proof when the algebraic extension is not separable (K19c lines 129–133), not the lemma. Write
"whose proof of the 'relatively algebraically closed' form rests on a field-theoretic claim that
fails for inseparable extensions (K19c Example 2.2)".

## C04 — CN §2 only quotes the finiteness theorem; the route of §10.1 "⇐" is Endler's

The route for "⇐" in §10.1 (line 1611) is credited to "CN §2; Endler72 Theorem 18.6". CN §2 states
the theorem with a reference to Endler and gives no argument (CN lines 199–212). An implementer who
opens CN for the approximation argument finds nothing; the only source of the route is the
uncertified Endler72. Cite Endler72 alone for the route, or write the route out as the roadmap's own
(the standard valuation basis with values in `[0, Γ_K^{>0})` and the approximation theorem for the
semilocal Prüfer domain `D`).

## C05 — The route of §1.4 gets `d ∈ {1, p}` from `d·e·f = p`, which presupposes that `e·f` divides `p`

Line 343: "a degree-`p` step has `d·e·f = p`, so `d ∈ {1, p}`". Before the lemma `d` is only the
rational number `p/(e·f)`. What makes it an integer for a step above `Kᵗ` is §1.3: `Γ_{Kᵗ}` is
`p′`-divisible and `κ_{Kᵗ}` separably closed, so `e` and `f` are powers of `p`, and `e·f ≤ p`
leaves `e·f ∈ {1, p}`. One clause naming §1.3 at this point closes the step (§1.3 is already in the
*Needs:* line).

## C06 — The almost setup cited for §7.2 excludes discrete valuations, which occur in the height-one step

§7.2 cites PerfectoidSpaces §P0.3 for "the basic setup of a valuation ring". That setup assumes a
maximal ideal that is not finitely generated
(`TauCetiRoadmap/PerfectoidSpaces/README.md` lines 405–409). The height-one constituents met in the
induction include discrete ones (the `p`-adic valuation of a number field), for which GR03 uses the
classical setup `𝔪 = V` (GR03 6.1.15, line 7570) and Proposition 6.3.6 is the ordinary statement
that the integral closure is finite projective. PerfectoidSpaces has that setup in §P0.1 (line 254).
Add §P0.1 to the *Needs:* line and to the supplier contract, with a clause that the discrete case
uses the classical setup and Mathlib's `IsIntegralClosure.finite`.

## C07 — "Continuity of roots in height one" in the ownership list contradicts §4.1

Lines 1735–1736 list "Krasner's lemma and continuity of roots in height one" as
LocalFieldsRamificationPartII's; §4.1 (line 770) and the supplier contract (line 1833) say, as that
roadmap does, that continuity of roots is stated for every valued field, and the fourth bullet of
§4.1 uses it in arbitrary height. Write "Krasner's lemma in height one and continuity of roots".

## C08 — `IsDefectlessField.isAlgebraicallyMaximal` follows in a few lines from uniqueness of the prolongation

For henselian `V` and a finite `L`, `V` has one prolongation `W` (LocalFieldsRamificationPartII
§2.5), so `IsDefectlessIn V L` reads `e(W/V)·f(W/V) = [L : K]`, and `IsImmediate K W` gives
`[L : K] = 1`, that is `L = ⊥`. As an acceptance test the declaration asks an implementer for nothing
beyond that supplier statement. Delete it from `Suggested.lean`; README §2.4 keeps the statement and
the name becomes a proposed name there (or drop the name).

## N01 — Author order of [BCK]

The paper is by Blaszczok, Cubides Kovacsics and Kuhlmann (BCK line 8); §0.3 (line 206) and the
References give "Cubides Kovacsics–Kuhlmann–Blaszczok".

## N02 — One sentence coincides with the source's

The bold sentence of §7.3 (lines 1315–1316) and the docstring of
`hasIndependentDefect_of_isDeeplyRamified` are word for word CKR Theorem 1.3 (CKR line 137, 16
words). The words are all standard terms, so this is no finding; a reordering ("over a deeply
ramified field, a Galois defect extension of prime degree always has independent defect") would
remove the coincidence.

## N03 — "Finitely ramified fields are defectless" is used in §9.1 and is not a target

§9.1 (lines 1491–1493) proves it inside a route. It would sit naturally as a bullet of §2.3, with
PadicallyClosedFields §0.3 (the henselian `p`-valued case, its README line 125) cited as the special
case another roadmap states.

## Adversarial pass

`Suggested.lean` has no `variable` and no `include`: every binder is in the declaration's own
signature, so no declaration can lose a section binder.
Values are additive unless marked (mult.).

### Declarations of `Suggested.lean`

| Declaration (layer) | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `restrictValuation`, its `HasExtension` instance, `baseValueGroup` (0) | `K = L`; trivial `W` | restriction is `W.valuation`; `valueGroup` is the closure of the nonzero values, already a group for a field; trivial `W`: the trivial subgroup of the trivial group | intended objects | — |
| `ramificationIndex` (0) | `ℚ_p(√p)/ℚ_p`; unramified quadratic; trivial valuation; infinite index | `2`; `1`; `1`; `0` (`Subgroup.index`) | matches §0.1 | — |
| `residueDegree` (0) | same; transcendental residue extension | `1`; `2`; `[L : K]`; `0` | matches §0.1 | — |
| `initialIndex` (0) | `ℤ ⊆ ½ℤ`; `ℤ×ₗℤ ⊆ ½ℤ×ₗℤ`; `ℤ[1/2] ⊆ ℤ[1/2]+⅓ℤ`; `Γ_K = 0` | `#{0, ½} = 2`; only `(0,0)` below `(0,1)`: `1`; `1`; all `γ ≥ 0` of a torsion-free torsion group: `1` | matches §0.2 and the length of `W/𝔪_V W` (`1` for `V = K`) | — |
| `IsImmediate`, `IsUnibranched` (0) | trivial valuation, `L ≠ K`; `ℚ(√2)/ℚ` at `7` | `f = [L : K] ≠ 1`: not immediate; two prolongations: not unibranched | as intended | — |
| `henselization`, `inertiaField` (1) | `U = Ω` trivial; `K = 𝔽_p(t)` trivial | every automorphism stabilizes `U`: `K`; inertia subgroup trivial: `Kˢ`; without `separableClosure ⊓` the first would contain `t^{1/p}` | `Kʰ`, `Kᵘ` | — |
| `exists_relfinrank_henselization_sup_eq` (1) | `ℚ(√2)` at `7`; `𝔽_p(t,s)/𝔽_p(t,sᵖ)`; trivial; `p = 1`; `L = Kᵃ` over `ℚ_p` | `1 = 7⁰·1·1`; `p = p¹·1·1`; `[L:K] = p⁰·1·[L:K]`; `n` arbitrary, `1ⁿ = 1`, so `[LKʰ:Kʰ] = e·f`; `relfinrank = 0`, excluded by `hL` | true | — |
| `IsDefectlessIn`, `IsDefectlessField`, separable and inseparable forms (2) | `ℚ(√2)` at `7`; `𝔽_p(t,sᵖ)`; trivial | `1 + 1 = 2`; `1 ≠ p` in `𝔽_p(t,s)`; `1·[L:K]` | as §2.1 | — |
| `IsAlgebraicallyMaximal`, `IsSeparableAlgebraicallyMaximal` (2) | trivial valuation; `ℚ` at `7` | `f = [L:K]`, immediate forces `L = ⊥`: holds; `ℚ(√2)` with either prolongation is immediate: fails | as §2.4 | — |
| `isDefectlessField_iff_henselization` (2) | `ℚ` at `p`; `𝔽_p(t,sᵖ)`; trivial | both sides true (discrete, characteristic `0`); both false (`E = K(s)`, `E·Kʰ/Kʰ` of degree `p`, `e = f = 1`); `Kʰ = K` | true | — |
| `IsDefectlessField.isAlgebraicallyMaximal` (2) | henselian `V`, immediate `W` | one prolongation, `e·f = [L:K] = 1` | true, by unfolding and uniqueness | C08 |
| `IsDependentArtinSchreier`, `not_isDependentArtinSchreier_iff` (5) | perfect hull of `k(t)`, `ϑᵖ−ϑ = 1/t`; `k((π))` over `k = 𝔽_p(t,sᵖ)`, `ϑᵖ−ϑ = sᵖ/πᵖ`; trivial valuation | `v(ϑ−K) = ℤ[1/p]^{<0}`, `H = 0`, quotient dense, no `η`: both sides true; `v(ϑ−K) = {m ≤ −1}`, `H = 0×ℤ`, `Γ_K/H ≅ ℤ` has a least positive class, `v(ϑ−s/π) = (−1/p, ·)`: dependent, right side false; `himm` impossible | true; orientation (mult.): range above `H`, clause `α < β·h` is "no least positive class" | — |
| `henselianLocalRing_and_isDefectlessField_iff` (5) | `𝔽_p((t))`; `𝔽_p(t)` `t`-adic; trivial | T/T; left false (not henselian), right false (`Kʰ` immediate separable); T/T | true (K10a line 147) | — |
| `IsTameValuedField`, `isTameValuedField_iff` (6) | `ℂ_p`; `ℚ_p`; trivial `𝔽_p(t)`; residue characteristic `0` henselian | T/T; `ℚ_p(p^{1/p})` has `p ∣ e`, `ℤ` not `p`-divisible: F/F; `E = K(t^{1/p})` residue inseparable, `κ` imperfect: F/F; `p = 1`: coprimality and `δ¹ = γ` hold, defectless: T/T | true | — |
| `HasIndependentDefect`, `IsDeeplyRamified`, `hasIndependentDefect_of_isDeeplyRamified` (7) | perfect hull of `k(t)`; trivial valuation; `ℚ_p` | `Σ = ℤ[1/p]^{>0}` (mult. below `H = 1`), deeply ramified: holds; `Ω_{Kˢ/K} = 0`, no immediate proper extension: vacuous; not deeply ramified: hypothesis false. Prime degree `q` with `d = q` forces `q = p` | true (CKR line 137, no hypothesis on `ζ_p`) | — |
| `IsWithoutTranscendenceDefect` and the three stability theorems (8) | `F/K` finite; `𝔽_p(t,sᵖ)/𝔽_p`; Gauss `K(x)`; `K` trivial, `F = K(x)` `x`-adic | `0 = 0 + 0`, conclusion is "finite extensions of defectless fields are defectless"; `2 ≠ 1 + 0`, and `F` is not defectless; `1 = 0 + 1`; `1 = 1 + 0`, `Γ_K = 0` not cofinal (mult. `α ≤ γ` fails for `γ < 1`), `F` discrete anyway | true (K10b Theorem 1.1); `hcof` is cofinality | — |
| `IsEliminatingBasis`, `exists_isEliminatingBasis_and_forall_mem_inertiaField` (8) | `ρ = τ = 0`, `F/K` finite; `ℚ(t)(t^{1/2})`; trivial `𝔽_p(t)`, `F = K(t^{1/p}, y)`; `xᵢ = 0` | empty basis, `Γ_F = Γ_K`, residue extension separable, `F ⊆ Kᵘ`; `htf` fails (`ℤ/2`); `hsep` fails; excluded by the transcendence basis | true | — |
| `exists_forall_mem_henselization_of_isTameValuedField` (9) | `K` trivial and tame; residue characteristic `0` | `W` immediate forces `F = K`, against `trdeg = 1`: vacuous; any transcendental `x` works | true (K19 Theorem 1.2) | — |
| `module_finite_integralClosure_iff` (10) | `ℚ_p((t))`, `L = K(√t)`; `𝔽_p(t,sᵖ) ⊆ 𝔽_p(t,s)`; trivial; `ℚ(√2)` at `7` | `ε = 1 < e = 2`, `√t/pⁿ ∈ D` for all `n`: not finite; defect `p`, not finite; `D = L`, `ε = e = 1`; finite, `ε = e = 1` twice | true (CN line 202) | — |
| `essFiniteType_iff` (10) | same four | F/F; F/F (`[LKʰ:Kʰ] = p ≠ 1`); T/T; T/T | true (D23 line 86) | — |

### README targets (statements beyond those above)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.2 `ε = 1` without least positive element; `ε = e` for `ℤ` | `ℤ[1/2] + ⅓ℤ`; `(1/e)ℤ` | halving gives `α` with `3α ≤ 3γ`; `e` elements in `[0, 1)` | holds | — |
| §0.2 agreement with Mathlib | pinned `Ideal.ramificationIdx` is the length of `S_q/pS_q`; `ℚ_p((t))`, `√t` | chain of ideals above `𝔪_V W` has `ε` steps; `W/pW` is the residue field, length `1` | holds | — |
| §0.3 valuation bases | `1, √p`; `1, 1+√p`; immediate base change | `min` holds; `v(√p) = ½ > 0`; cosets and residues unchanged when `Γ_F = Γ_K`, `κ_F = κ_K` | holds | — |
| §1.1 degree formula and defect | `ℚ(√2)` at `7`; trivial | `2 = 1 + 1`; `g = 1`, `d = 1` | holds | R01 |
| §1.2 towers, not composita | `𝔽_p(tᵖ,sᵖ) ⊆ 𝔽_p(t,sᵖ), 𝔽_p(t+s,sᵖ) ⊆ 𝔽_p(t,s)`, `v(s) > 1` | value groups `pℤ ⊆ ℤ`, both steps `e = p`; top step degree `p`, `e = f = 1` | holds | — |
| §1.3 tame lifting | `L₀ = L ∩ Kᵗ` | `(Γ_L^{p′} : Γ_{L₀}^{p′})` is the `p`-part of `(Γ_L : Γ_{L₀})`, which is all of it | holds | — |
| §1.4 route | degree-`p` step over `Kᵗ` | `e`, `f` powers of `p` by §1.3, `e·f ≤ p` | holds once §1.3 is named | C05 |
| §1.5 coarsening | `ℚ_p((t))`, `√t`; `V̄` trivial | `e′ = 2`, `ē = 1`, `f = f̄`; `d = d·1` | holds | — |
| §1.6 immediate base change | `ℚ(√2)`, `F = ℚ_7` | hypothesis fails (`e·f = 1 ≠ 2`), `F·L = F` | holds | — |
| §2.2 route, inseparable form | `β^{pⁿ} = Σ cⱼhⱼ^{pⁿ}` | `β ∈ K(cⱼ^{1/pⁿ})·Kʰ` | holds | — |
| §2.3 composition | prolongations of `V` as pairs | `Σ e·f = Σ_{W₁} e₁·Σ ē f̄ = Σ e₁f₁` | holds | — |
| §2.5 `p`-degree criterion | `𝔽_p(t)`; `𝔽_p(t,s)` | `p = p·1`; `p² > p·1` | holds | — |
| §3.1 cuts | `ℚ`: `0⁻ + 0⁺`; `ℤ×ₗℚ`, `H = 0×ℚ`; `nΛ = Λ` | `0⁻`; `{m ≤ −2} ≠ {m ≤ −1}`; chain `Λ ⊆ 2Λ ⊆ nΛ` or its reverse | holds | — |
| §3.2 `∼_K` | `z = √p`, `y = 0` over `ℚ` | `Λ(z) = {n ≤ 0}`, `Λ(y) = ℤ`, `v(z−y) = ½` | the README's restriction is needed (K10a line 717, KR23 line 500) | — |
| §3.3 second bullet and third Check | `z = ϑ + t^{1/ℓ}` | `pℓ` distinct conjugates, value `1/ℓ ∉ ℤ[1/p]` | holds | — |
| §3.5 invariance of distance | `y ∈ Kʰ` with `v(a−y) ∈ Γ_K` above `Λ(a,K)` | `v(y−c) < v(a−y)` for all `c`, else `v(a−y) ∈ Λ(a,K)` | route closes | — |
| §4.1 second bullet | `ℚ((t))`, `a ≡ 1 mod p` non-square | two prolongations to `ℚ(√a)((t))` | KN line 230 fails as printed; the README's form holds | — |
| §4.1 Krasner | `σ` over `K(β)` | `v(σα − α) ≥ v(β − α) > v(α − α′)` | holds | — |
| §5.1 values of roots, all characteristics | `v(a) < 0`; `= 0`; `> 0`; `X³−X−3` over `ℚ` | `v(ϑ) = v(a)/p`; `0`; one root of value `v(a)`, `p−1` of value `0`; no rational root, discriminant `−239` | holds (K10a line 895 is the v1 wording) | — |
| §5.2 set form and cut form | both examples above; `x = −γ/2` | below `H`, above `{α < H}` when `γ + H` is least positive | holds | — |
| §5.3 deformation | `(ϑ − η/b)ᵖ = ϑ` | `v(ϑ)/p > ε − v(b)` iff `(p−1)v(b) + v(η) > pε` | holds | — |
| §5.5 quotient | `𝔽_p(t,sᵖ)` | `d = p`, `d_c = 1`, `p/1` | holds | — |
| §5.6 Check | `cₙ = Σ t^{−1/pⁱ}` | `(ϑ−cₙ)ᵖ − (ϑ−cₙ) = t^{−1/pⁿ}`, value `−1/p^{n+1}` | holds | — |
| §5.6 tame lifting without `ζ_p` | any generator `a` | `dist E = dist(a,K) − v(σa−a)` by KR23 Theorem 3.4 (line 914), invariant by §3.5 | holds | — |
| §5.7 ideals | `Γ_K/H ≅ ℤ` | `𝔪_{W_H}ᵖ ≠ 𝔪_{W_H}` | clause on `Γ_K/H` is needed and present | — |
| §6.2 | `Γ̃/Γ_P` prime to `p`, `Γ_P/Γ_K` `p`-primary | `γ/p ∈ Γ_P` | holds | — |
| §6.3 fourth Check | `𝔽_p(t)` with `v`, `w` | `Kʰ = Kˢ` by F. K. Schmidt, `K` not henselian for `v` | holds; K16 line 722 lacks "henselian" | — |
| §6.4 both Checks | `𝔽_p(t) ⊆ 𝔽_p(t^{1/p})`; Hahn field | `κ_K ≠ κ_L`; finite subextensions embed in `𝔽_p(t)^{perf}` | holds; KK09 line 441 lacks "nontrivial" | — |
| §6.5 route | perfect hull of `Kᵗ` | separably closed iff `Kˢ = Kᵗ` | holds | — |
| §7.2 Check | `𝔽_p(t^{1/p})/𝔽_p(t)` | `d(Xᵖ − t) = 0`, kernel of rank `1` | holds | C06 |
| §8.3 | `F = K(T)` | `d(L/K)/d(L(T)/K(T)) = 1` | holds | — |
| §8.4 second Check | Gauss valuation over a trivial valuation | trivial on `F`, `κ_F = F`, `1 = 0 + 1` | holds | — |
| §9.1 | finitely ramified `K` | coarse valuation of residue characteristic `0`, induced one discrete of characteristic `0`, §2.3 composition | holds | N03 |
| §9.3 route | Hahn field with large residue field | no subfield of finite transcendence degree meets §6.4 | step unsupported | R02 |
| Layer 9 example | `y² = x³ + 1`, `p ≥ 5` | discriminant `−27`, residue roots `±1` simple | holds | — |
| §10.3 | `Γ_K` divisible | `nγ = nα` gives `γ = α`, `e = ε = 1` | holds | — |

## Dependency check

    depcheck: 49 roadmaps, 217 edges, 0 problem(s)

No UPWARD or CYCLE line. Every supplier named (LocalFieldsRamificationPartII, AxKochenErshov,
RigidAnalyticGeometry, ClassicalAdicEtaleCohomology, PadicallyClosedFields, PerfectoidSpaces,
DerivedModuleAlgebra, and the six roadmaps cited for comparison or scope) is on main.

## Copyright, licences and scope

Wording: I put 31 passages of 14 sources beside the README and the docstrings (the statements listed
under Locators, and the prose of §§3.2, 4.1, 5.2, 6.3, 6.4, 6.5, 9.3 and 10.2 against K10a, KN, KR23,
K16, KK09, RS, K19 and D23). The README restates, reorders and in nine places corrects its sources;
no passage follows a source clause by clause. One sentence of 16 standard words coincides with CKR
Theorem 1.3 (N02); K10a Theorem 1.2 shares its terms, which the mathematics forces.

Arrangement: K10a has the largest share, 73 of 291 citations. Its sections are 1, 2.1–2.4, 3,
4.1–4.6, 5, 6.1–6.2. The roadmap uses them as §§1.2–1.6 ↔ 2.1, §2.5 ↔ 3, §§3.1–3.3 ↔ 2.2–2.3,
§3.4 ↔ 6, §5.1 ↔ 2.4, §§5.2–5.4 ↔ 4.1–4.5, §5.5 ↔ 5: K10a's §3 and §6 are moved ahead of its §2.4
and §4, its §2 is spread over three layers, and every layer also draws on other sources (sixteen
further texts in all). Inside Layer 5 the order §5.1 → §5.5 is the order of K10a §§2.4, 4, 5; the
*Needs:* lines of §§5.2–5.5 force it (each needs its predecessor), and §§5.6–5.7 come from KR23 and
CKR. Reuse: no table, figure or list of examples is taken over; examples are cited by number.

Source independence: 31 passages compared with 14 sources, none shared beyond one 16-word statement of standard terms (CKR Theorem 1.3); largest share K10a, 73 of 291 locators; contents compared with K10a: independent. Not compared: the seven uncertified texts.

Research link: Layers 2, 6, 8 and 9 are the valuation-theoretic input of local uniformization in Knaf–Kuhlmann 2005 and 2009; Layers 5 and 7 are the defect classification that Kuhlmann–Rzepka 2023 and Cutkosky–Kuhlmann–Rzepka 2025 relate to Gabber–Ramero's deeply ramified fields. Rests on the README summary and on KK05, KK09, KR23, CKR as read.

## Verified sound

- **Declarations read:** all 36 of `Suggested.lean` (21 definitions, one instance, 14 theorems),
  every line. One `import Mathlib` and one Tau Ceti module, which exists at the pin; no
  `set_option`, no `lemma`, no sorry'd data, no line over 100 characters. Every definition has a real
  body on pinned carriers. The Lean statements agree with the README at the README's generality.
- **Targets read:** the whole README (1927 lines; Conventions, 47 sections of Layers 0–10, scope,
  contracts, references).
- **Library declarations:** 35 names of the supplier contracts resolved at the pins, among them
  `Ideal.ramificationIdx` (the length form, as the README says), `Algebra.IsTranscendentalSeparable`,
  `Algebra.H1Cotangent.exact_δ_mapBaseChange`, `TauCeti.ConvexSubgroup`,
  `TauCeti.linearDisjoint_fieldRange_of_isIntegrallyClosedIn` (hypotheses as the contract states
  them). The pinned Mathlib and Tau Ceti contain no declaration on defect, defectless fields, the
  initial index, immediate extensions or deeply ramified fields.
- **Locators:** 292 located in the 20 texts (helpers located them; none points to a missing item or
  to another subject). I read 36 of them myself, including every headline theorem (K10a Theorem 1.2,
  K10b Theorem 1.1 through the stated hypotheses, K16 Theorems 3.2 and 3.10, K19 Proposition 5.7,
  KR23 (2)–(3), Theorems 1.10 and 3.4, Proposition 3.8, CKR Theorem 1.3, CN Theorem 2.1, D23
  Theorem 1.2, GR03 6.1.15, 6.3.6, 6.3.28) and every place where the README says that a source is
  wrong (all confirmed, see Source issues).
- **Checks tested:** the README has 102 Check bullets. Those that are computations were recomputed
  (the table above shows the values); none is false, and none is vacuous: each names the wrong
  variant it excludes. The Checks that cite a source example (K10a Examples
  4.17–4.20, K11 Examples 3.14, 3.17, Theorem 3.26, RS Example 4.1) were located, not recomputed.
- **Sibling citations:** 62 section citations in 15 roadmaps on main located (helper), of which I
  read LocalFieldsRamificationPartII §1.4, PerfectoidSpaces §§P0.1 and P0.3, RigidAnalyticGeometry
  §0.2 and PadicallyClosedFields §0.3 myself. The ids exist with the cited content, apart from C02
  and C06.
- **Ownership:** searched by object (defect, defectless, initial index, deeply ramified, henselian
  rational, transcendence defect, algebraically maximal, immediate) in the roadmaps on main. No
  other roadmap defines them; AxKochenErshov §2.3 owns "algebraically maximal" in prose only and is
  cited; the stability of analytic fields, the initial index of `p`-valued fields and the normed
  valuation bases are special cases stated elsewhere and compared, as the scope section says. No
  declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap.
  The same search over the heads of the open roadmap pull requests finds these words only in
  roadmaps that are also on main (EtaleCohomologyFoundations, AdicCoefficientsAndComparisonsPartII,
  ClassicalAdicEtaleCohomology, PerfectoidSpaces, PadicDifferentialEquationsAndRigidCohomology,
  InverseGaloisAndArithmeticFundamentalGroups, K2SymbolsBrauer, AxKochenErshov), as users of the
  notions; "henselian rational", `IsImmediate` and `IsAlgebraicallyMaximal` occur nowhere else. No
  open pull request changes this roadmap or drops an id it cites.
- **Policy:** the pull request changes only the package folder; no pull-request numbers, process
  narrative or machine paths in the README or the Lean file; every target has a locator.

## Not verifiable

- The seven sources recorded as uncertified (Endler72 (17.5), Theorems 18.2 and 18.6; Ostrowski35;
  ZariskiSamuelII; BourbakiAC6; Warner89 Theorems 31.21, 32.19, 32.20; Delon81; KV14 Theorem 9.1,
  Corollary 7.7, Lemma 10.1, Theorems 11.1 and 14.5): cited by locator, no text.
- The author's corrected version of K10a, which the README uses for Lemmas 2.27 and 2.31: the text
  available to me is the arXiv v1. I checked the corrected statements mathematically (table, §5.1),
  not against that version.
- The shift between the arXiv and the journal numbering of K10a §4, and the print numbering of GR03.
- Elaboration: this pass runs no Lean, so the file's elaboration was not rerun and the statement
  proposed in R01 is not elaborated.
- The completeness of a finite extension of a complete valued field of arbitrary height, used in
  the route of the second bullet of §4.1, rests on Warner89, which I could not read.

## Source issues

- **Error** in K10a at Lemma 2.17(1): the source says `z ∼_K y` gives equal lower cut sets and equal distances of `z` and `y`; it should assume `v(z − K) ⊆ vK` (fails for `z = √p`, `y = 0` over `ℚ`); affects a stated result.
- **Error** in KR23 at Lemma 2.2(1): the source says `z ∼_K y` gives `v(z − K) = v(y − K)`, equal distances and `y ∼_K z`; it should assume `v(z − K) ⊆ vK`, as when `K(z)|K` is immediate and `z ∉ K`; affects a stated result.
- **Misprint** in K10a at Lemma 2.25: the source says the distance of `cz` equals `vc` plus the distance of `cz`; it should be `vc` plus the distance of `z`, for `c ≠ 0`; affects a stated result.
- **Error** in K10a at Lemma 2.27 (arXiv v1): the source says `va ≥ 0` implies `vϑ = va`; it should be that for `va > 0` exactly one root has value `va` and the other `p − 1` have value `0`; affects a stated result.
- **Error** in KN at Lemma 2.3: the source says the extension of the valuation from the completion of `K` to its compositum with a finite `L` is unique; it should be unique among those restricting to the given valuation of `L` (two exist over `ℚ((t))` of rank two); affects a stated result.
- **Misprint** in KN at Lemma 2.10, last line of the proof: the source says the product is the defect for `v` times the residual defect; it should be the defect for the coarsening `w` times the residual defect; affects nothing.
- **Error** in KK09 at Proposition 2.16: the source says the residue fields of `K` and `L` agree; it should assume a nontrivial valuation on `K`, the perfectness of the residue field coming from Proposition 2.14 (fails for trivially valued `𝔽_p(t) ⊆ 𝔽_p(t^{1/p})`); affects a stated result.
- **Error** in K16 at Theorem 3.10: the source says, with no henselian hypothesis, that being separably tame is equivalent to the absolute ramification field being separably closed; it should assume `K` henselian, as Lemma 2.17(a) does; affects a stated result.
- **Error** in RS at Theorem 4.14 and Theorem 1.2: the source says every henselian field all of whose algebraic extensions are defectless is roughly tame; it should assume a nontrivial valuation, as Theorem 1.1 does (fails for trivially valued imperfect fields); affects a stated result.
- **Misprint** in KR23 at equation (2) of §1: the source says `Σ_σ` runs over all nonzero `f`; it should exclude `f` with `σf = f`, which contribute the value `∞` to a set called a final segment of the value group; affects nothing.

## For the human reviewers

- **Licence.** `Kbook` is an unpublished book draft (version of 14 July 2011), held locally by the operator and cited at 11 places in Layers 1, 2 and 9; each of those results also carries a published locator except the route of §9.1 (Theorem 11.34).
- **Licence.** The README uses the author's corrected version of K10a (24 February 2020) for Lemmas 2.27 and 2.31; the manifest records it as held locally, and it is not the published article.
- **Not tested.** Seven cited works are recorded as uncertified and were not read: Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81, KV14. Endler72 is the only source of the route of §10.1 "⇐".
- **Scope.** `Completed/LocalFieldsRamification/README.md` line 77 assigns "tame and defectless extensions of general valued fields" to LocalFieldsRamificationPartII; that roadmap states no defect target (searched), and this roadmap claims them. Which text is corrected is not this package's to settle.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5db2460c9b78f7127a9e4db9be431bf8bcb5bf85", "job": "RT-DefectOfValuedFields~1b", "model": "fable", "worker": "chris-x26"} -->
