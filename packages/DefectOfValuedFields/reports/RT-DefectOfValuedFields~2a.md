<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26745#issuecomment-7494258929 -->
Red team round 2 pass a (claude) of 7141fa6

Verdict: needs_changes

**Source independence:** 24 passages compared with 12 sources (K10a, K10b, K16, K19, KN, KR23, CKR, KK05, CN, D23, Kbook, K11), none shared beyond statements of hypotheses that the mathematics fixes (longest common run 9 words, a noun phrase of standard terms in the hypothesis of K19 Theorem 1.4); largest share K10a, 76 of 313 source mentions; contents compared with K10a (its §§2.1–2.4, 3, 4.1–4.6, 5, 6 against Layers 1, 3, §5.1, §2.5, §§5.2–5.4, §5.5, §3.4, which differ in order, grouping and scope): independent; no table, figure or list of examples taken over. Not compared: the seven uncertified texts.

**Research link:** The headline targets are published theorems of Kuhlmann (2010, 2016, 2019), Knaf–Kuhlmann (2005, 2009), Kuhlmann–Rzepka (2023), Cutkosky–Kuhlmann–Rzepka (2025), Cutkosky–Novacoski (2021) and Datta (2023); Layers 2, 6, 8, 9 feed local uniformization, Layers 5 and 7 deeply ramified fields. Rests on the README summary and on K10b §1.2, KR23 §1, K19 §1 as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of the second bullet of §4.1 rests on "a finite extension of a complete valued field is complete" in arbitrary height, which no target, supplier or pinned declaration provides

   The route (README line 774) reads "any such prolongation makes `L·K̂` complete, as a finite
   extension of the complete `K̂`". Layer 4 is about valued fields of any height, and the bullet is
   used in that generality by §§5.3–5.5 and §9.1. An implementer who reaches this step finds nothing
   to call: the roadmap has no target for it, the *Needs:* line of §4.1 names none, and the pinned
   Mathlib proves completeness of finite-dimensional spaces only over a nontrivially normed field
   (`FiniteDimensional.complete` in `Mathlib/Topology/Algebra/Module/FiniteDimension.lean`, under
   `[NontriviallyNormedField 𝕜]`), that is, in height one. The source does not help: the proof of KN
   Lemma 2.3 asserts the same sentence without argument or reference (KN line 232). I searched the
   suppliers LocalFieldsRamificationPartII and AxKochenErshov and the roadmaps on main for the
   statement and found no owner. In height two the fact is not a formality: `ℚ((t))` with the
   composite valuation of the Check is complete and not henselian, so the usual argument through the
   unique prolongation is not available.

   The statement is true, so the repair is a target, not a change of the mathematics. Add a bullet to
   §4.1: if `(K, V)` is complete with `V` nontrivial (any height) and `E` is a finite-dimensional
   `K`-vector space with a Hausdorff topology for which addition and scalar multiplication
   `K × E → E` are continuous, then every linear isomorphism `Kⁿ → E` is a homeomorphism and `E` is
   complete; hence a finite extension of a complete valued field is complete for every prolongation
   (for trivial `V` the extension is trivially valued and discrete). Route: for `e ≠ 0` and a
   neighbourhood `N` of `0` missing `e`, continuity of scalar multiplication at `(0, 0)` gives `γ`
   and a neighbourhood `N′` with `cN′ ⊆ N` for `v(c) > γ`; the union `B` of these `cN′` over
   `c ≠ 0` is a neighbourhood of `0` stable under `V`, so `λe ∈ B` forces `v(λ) > 0`, and
   `λe ∈ dB` forces `v(λ) > v(d)`; thus `λ ↦ λe` is a homeomorphism onto `Ke`, and the induction on
   the dimension goes through a hyperplane, closed because complete, and the one-dimensional
   Hausdorff quotient. Name Mathlib's `FiniteDimensional.complete` as the height-one case, and let
   the route of the second bullet cite the new bullet. Tested on the instances of the section:
   `K = ℚ((t))`, `L = ℚ(√a)((t))` with either prolongation has the `t`-adic topology and is `K²`,
   complete; for trivial `V` the field `L` is discrete; for `K = ℚ` at `7` (not complete) and
   `L = ℚ(√2)` the conclusion fails, as the hypothesis requires. The nontriviality in the
   vector-space form is needed: `ℚ` with the `7`-adic topology is a Hausdorff topological vector
   space of dimension one over the discrete field `ℚ` and is not complete.

One finding (P2), one small correction and one format note. Every finding and correction of
round 1 is repaired at this head, and no repair introduced a false statement. The one finding is
a step of a proof plan in §4.1 that neither this roadmap, a supplier nor the pinned libraries
provide at the generality used; no stated result was found false.

## Round 1 at this head

Each item of the two round-1 passes was looked up in the text at this head.

| Round-1 item | Status | The passage at this head |
|---|---|---|
| Pass b, F01 (P2): Ostrowski's formula statable and absent | repaired | `Suggested.lean` now states `finrank_eq_finsum_relfinrank_henselization` (Layer 1); README §1.1: "if, for each prolongation `W` of `V` to `L`, `U_W` is a valuation subring of `Kᵃ` restricting to `W`, then `[L : K] = Σ_W [L·Kʰ : Kʰ]`"; §1.4 combines it with Ostrowski's lemma; the module docstring says which two statements carry the formula. Recomputed below. |
| Pass b, F02 (P2): the step "arbitrary height" of §9.3 | repaired | §6.4 has the bullet "Fields of definition of finite height" (K16 Corollaries 3.8, 3.16, read at K16 lines 675–693 and 816–828), and the route of §9.3 reads "arbitrary height by descent to a separably tame field of definition `K₀` of finite height (§6.4, last bullet, …)", with both cases of K19 Proposition 5.7 (K19 lines 887–914). Recomputed below on the Hahn field of the new Check. |
| Passes a and b, C01: locator of the open problem (HR) | repaired | §9.3 Check: "(K11 §5.2, after Theorem 5.10)"; K11 line 1389 is in §5.2 (lines 1358–1454). |
| Pass b, C02: RigidAnalyticGeometry §0.2 | repaired | Scope: "Weak stability, of a field and of the Gauss fraction field of a Tate algebra: RigidAnalyticGeometry §0.2, a different notion." The section exists on main under the heading "Weak stability and finite normalisation". |
| Pass b, C03: K19c Example 2.2 | repaired | §5.4: "the proof of the original 'relatively algebraically closed' form used a claim on relative algebraic closure in composita that fails for inseparable algebraic extensions". |
| Pass b, C04: route of §10.1 "⇐" | repaired | The route is credited to "(Endler72 Theorem 18.6)" alone. |
| Pass b, C05: `d ∈ {1, p}` in §1.4 | repaired | "for a degree-`p` step `M/N` with `Kᵗ ⊆ N`, `e` and `f` are powers of `p`, since `Γ_N` is `p′`-divisible and `κ_N` separably closed (§1.3), so `e·f ≤ p` forces `e·f ∈ {1, p}`". |
| Pass b, C06: the almost setup for discrete constituents | repaired | §7.2: "A discrete height-one constituent uses the classical setup `m = V` (GR03 6.1.15; PerfectoidSpaces §P0.1)"; §P0.1 of that roadmap has `BasicSetup.classical`. |
| Pass b, C07: continuity of roots in the ownership list | repaired | "Krasner's lemma in height one and continuity of roots". |
| Pass b, C08: delete `IsDefectlessField.isAlgebraicallyMaximal` | disputed by the repair; the reason holds | The proof needs the uniqueness of the prolongation of a henselian valuation subring; the pinned Tau Ceti files that mention both `HenselianLocalRing` and valuations are elliptic-curve files, and no pinned statement gives that uniqueness. The declaration is not a one-step consequence of the pins. Not raised again. |
| Pass a, N01; pass b, N01–N03 | repaired | The docstring sentence is corrected; [BCK] is "Blaszczok–Cubides Kovacsics–Kuhlmann"; the CKR sentence is reordered; §2.3 has the bullet "Finitely ramified fields" and §9.1 cites it. |

New statements introduced by the repairs were tested as any other (tables below): the degree
formula, the finitely ramified bullet of §2.3, the bullet and Check on fields of definition in
§6.4, the two cases of the §9.3 route, and the discrete constituent of §7.2. None is false.

## C01 — The *Needs:* line of §3.4 omits the composite valuations its route uses

The route of §3.4 (lines 705–707) proves henselianity by descending a failure of Hensel's lemma
"to a subfield of finite rank and one of its rank-one constituents". That uses the coarsening of
a valuation and the fact that a composite is henselian exactly when both constituents are (§1.5
of this roadmap; LocalFieldsRamificationPartII §5.1) and finite height
(LocalFieldsRamificationPartII §5.3). The *Needs:* line lists "§§2.4, 3.3; AxKochenErshov
§§2.1–2.3" only, and the Dependencies paragraph of Layer 3 has neither. No cycle arises (Layer 1
and the supplier precede Layer 3); add §1.5 and LocalFieldsRamificationPartII §§5.1, 5.3 to both
lines.

## N01 — "belongs to them" in the Downstream consumers gives the valuative characterization of deeply ramified fields to roadmaps that do not exist

Line 1736 says of "roadmaps on deeply ramified, semitame and roughly deeply ramified fields" that
the valuative characterization "belongs to them", while the scope section (line 1802) says,
correctly, that no roadmap treats it. Say in the first place too that it is outside this roadmap
and owned by no roadmap yet.

## The adversarial pass

`Suggested.lean` has no `variable` and no `include`; every binder is in the declaration's own
signature. I compared the elaborated type of each of the 36 named declarations with its README
statement, one by one: each agrees, and none lacks a hypothesis (I ran no Lean; nothing in the
file changed in this pass). Values are additive unless marked (mult.).

### Declarations of `Suggested.lean`

| Declaration (layer) | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `restrictValuation`, instance, `baseValueGroup` (0) | trivial `W`; `ℚ_p(√p)` | value group `1`, base group `1`; base group `ℤ` inside `½ℤ` | intended objects | — |
| `ramificationIndex`, `residueDegree` (0) | trivial valuation, `[L:K] = n`; `ℚ_p(√p)`; unramified quadratic; infinite index | `(1, n)`; `(2, 1)`; `(1, 2)`; junk `0` | as §0.1 | — |
| `initialIndex` (0) | `ℤ ⊂ ½ℤ`; `ℤ×ₗℤ ⊂ ½ℤ×ₗℤ`; `ℤ[1/2] ⊂ ℤ[1/2]+⅓ℤ`; `Γ_K = 0` | `2`; `1` (only `(0,0)` under `(0,1)`); `1`; `1` (`Γ_L` torsion and torsion-free) | as §0.2; equals the length of `W/𝔪_V W` in each case (`𝔪_V W = 𝔪_W`, resp. `0` for trivial `V`) | — |
| `IsImmediate`, `IsUnibranched` (0) | trivial valuation, `L ≠ K`; `ℚ(√2)` at `7`; transcendental `F/K` | `f = [L:K] ≠ 1`; two prolongations; `finrank = 1` forces equal residue fields, an infinite residue extension gives `0 ≠ 1` | correct | — |
| `henselization`, `inertiaField` (1) | `U = Ω` trivial; `𝔽_p(t)` trivial; `x` algebraic over `K` with `Ω = Fᵃ`, `trdeg F/K = 1` | stabilizer everything: `K`; inertia trivial: `Kˢ`, and `t^{1/p}` excluded by `separableClosure ⊓`; the field is algebraic over `K(x)`, so cannot contain `F` | correct; an algebraic `x` cannot satisfy the conclusion of the Layer 9 theorem | — |
| `finrank_eq_finsum_relfinrank_henselization` (1) | `L = ⊥`; trivial `V`; `ℚ(√2)` at `7`; `ℚ(∛2)` at `5`; `𝔽_p(t,s)/𝔽_p(t,sᵖ)` | `1 = 1`; one `W`, `Kʰ = K`, sum `[L:K]`; `1 + 1 = 2`; `X³−2 ≡ (X−3)(X²+3X+4)` mod `5`, discriminant `−7 ≡ 3` a non-square: `1 + 2 = 3`; one `W`, `p = p` | true; finitely many prolongations and every term `≥ 1`, so no junk value occurs | — |
| `exists_relfinrank_henselization_sup_eq` (1) | `ℚ(√2)` at `7`; `𝔽_p(t,s)/𝔽_p(t,sᵖ)`; `L = Kʰ`; `p = 1` | `1 = 7⁰·1·1`; `p = p¹·1·1`; `1 = p⁰·1·1`; `1ⁿ = 1` | true | — |
| `IsDefectlessIn` and the three field predicates (2) | `ℚ(√2)` at `7`; `𝔽_p(t,sᵖ)` in `𝔽_p(t,s)`; trivial | `1·1 + 1·1 = 2`; `1 ≠ p`; `1·[L:K]` | correct | — |
| `IsAlgebraicallyMaximal`, separable form (2) | trivial valuation; `ℚ` at `7` | immediate forces `[L:K] = 1`; `ℚ(√2)` immediate at either prolongation: fails | correct | — |
| `isDefectlessField_iff_henselization` (2) | `ℚ` at `p`; `𝔽_p(t,sᵖ)`; trivial | T/T; F/F (`K(s)·Kʰ/Kʰ` of degree `p`, `e = f = 1`); `Kʰ = K` | true (K10a Theorem 1.1) | — |
| `IsDefectlessField.isAlgebraicallyMaximal` (2) | henselian `V`, immediate `W` | one prolongation, `e·f = [L:K] = 1` | true | — |
| `IsDependentArtinSchreier`, `not_isDependentArtinSchreier_iff` (5) | perfect hull of `k(t)`, `ϑᵖ−ϑ = 1/t`; `k((π))` over `k = 𝔽_p(t,sᵖ)`, `ϑᵖ−ϑ = sᵖ/πᵖ`; trivial valuation | `v(ϑ−cₙ) = −1/p^{n+1}`, range the negatives of `ℤ[1/p]`, `H = 0`, quotient dense: both sides true; range `{(m,n) : m ≤ −1}`, forced `H = 0×ℤ`, `Γ_K/H ≅ ℤ`: right side false, and `w(ϑ − s/π) = −1/p > −1`: left side false; `f = p`, hypothesis impossible | true; both directions of "`δ = H⁻` ⇔ set form and no least positive class" rederived (the separating element is `−γ/2`) | — |
| `henselianLocalRing_and_isDefectlessField_iff` (5) | trivial; `𝔽_p(t)` `t`-adic; `𝔽_p((t))` | T/T; F/F (`Kʰ` immediate separable); T/T | true (K10a Theorem 1.2) | — |
| `IsTameValuedField`, `isTameValuedField_iff` (6) | `p = 1`; trivially valued imperfect `K`; `ℚ_p`; `ℂ_p` | `Coprime n 1`, `δ¹ = γ`: T/T; inseparable residue extension, `κ = K` imperfect: F/F; `ℤ` not `p`-divisible: F/F; T/T | true (K16 Theorem 3.2, K16 line 567) | — |
| `HasIndependentDefect` (7) | Artin–Schreier case | `Σ = −v(ϑ−K)`, "above `H`" additively is `α < h` (mult.); agrees with the Layer 5 theorem on both examples | as KR23 (3) (KR23 lines 131–135) | — |
| `IsDeeplyRamified` (7) | trivial valuation; `ℚ_p` | `Ω_{Kˢ/K} = 0`: true; false | GR03 Definition 6.6.1 as quoted in KR23 (4) and CKR (7) | — |
| `hasIndependentDefect_of_isDeeplyRamified` (7) | prime degree `q`; trivial valuation; `p = 1` | `q = d·e·f = d` forces `q = p`; `f = q ≠ 1`: no such `L`; `d = 1`: no such `L` | true (CKR Theorem 1.3, CKR line 137, no hypothesis on `ζ_p`) | — |
| `IsWithoutTranscendenceDefect` and the three stability theorems (8) | `F/K` finite; `𝔽_p(t,sᵖ)/𝔽_p`; Gauss `K(x)`; `K` trivial, `F = K(x)` `x`-adic | `0 = 0 + 0`; `2 ≠ 1 + 0`; `1 = 0 + 1`; `1 = 1 + 0` and `Γ_K = 0` not cofinal (mult. `α ≤ γ` fails for `γ < 1`) | true (K10b Theorem 1.1, K10b lines 69–73) | — |
| `IsEliminatingBasis`, `exists_isEliminatingBasis_and_forall_mem_inertiaField` (8) | `ρ = τ = 0`; `F` trivially valued, `F/K` separable; `ℚ(t)(√t)`; trivially valued `𝔽_p(t)(t^{1/p}, y)` | `Γ_F = Γ_K`, separable residue extension, `d = 1`: `F ⊆ Kᵘ`; `ρ = 0`, `y` a separating basis, `K(T)ᵘ = K(T)ˢ ⊇ F`; `htf` fails (`ℤ/2`); `hsep` fails and the conclusion fails | true (KK05 Theorem 3.4, KK05 lines 301–310) | — |
| `exists_forall_mem_henselization_of_isTameValuedField` (9) | trivially valued tame `K`; residue characteristic `0` | immediate forces `F = K`, against `trdeg = 1`: vacuous; any transcendental `x` | true (K19 Theorem 1.2, K19 lines 94–100) | — |
| `module_finite_integralClosure_iff` (10) | `ℚ_p((t))`, `K(√t)`; `𝔽_p(t,sᵖ) ⊂ 𝔽_p(t,s)`; trivial; `ℚ(√2)` at `7` | `ε = 1 < e = 2`: F/F; defect `p`: F/F; `D = L`: T/T; T/T | true (CN Theorem 2.1, CN lines 202–205) | — |
| `essFiniteType_iff` (10) | the same four | F/F; F/F (`[LKʰ:Kʰ] = p ≠ 1·1`); T/T; T/T (`[LKʰ:Kʰ] = 1`) | true (D23 Theorem 1.2 (ii) ⇔ (iii), D23 lines 80–88) | — |

### README targets (statements beyond those above)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.2 agreement with Mathlib | pinned `Ideal.ramificationIdx`; `ℚ_p((t))`, `√t`; no least positive element; trivial `V` | the pin defines it as the length of `S_q/pS_q`; `W/pW` of length `1`; `𝔪_V W = 𝔪_W`, length `1 = ε`; `W = L`, length `1` | holds | — |
| §0.2 comparison with PadicallyClosedFields §0.3 | `v(p)` generating `Δ_K ≅ ℤ` with least positive `π` | `[Δ_L : Δ_K] = #{γ : 0 ≤ γ < π} = ε` | holds; that roadmap defines its initial index as the index inside `Δ` | — |
| §0.3 | `1, √p`; `1, 1+√p`; `ℚ(√2)` at `7` with one `W` | values `0, ½` in distinct cosets; `v(1 − (1+√p)) = ½ > 0`; at most `e·f = 1` independent elements, no basis, and `[L:K] ≠ e·f` | the three conditions agree | — |
| §1.1 independence of the choice of `U_W` | two choices over `W` | conjugate by `σ ∈ Aut(Kᵃ/L)`; `henselization K (σU) = σ(henselization K U)`, `σL = L` | holds | — |
| §2.2 second paragraph, both directions | `M/K` finite, prolongations of `V` to `M·L` | `Σ e f = Σᵢ eᵢfᵢ·[ML:L] = [ML:K]`; conversely each inner sum is `≤ [M:L]` and the total is `[M:K]` | holds (K10a Corollary 2.2) | — |
| §2.3 composition | pairs `(W₁, W̄)` | `Σ e f = Σ_{W₁} e₁ Σ ē f̄ = Σ e₁f₁ = [L:K]` | holds without henselianity | — |
| §2.3 finitely ramified | `ℚ` at `p`; `ℚ_p((t))` composite; a field of characteristic `p` | `V[1/p] = ℚ`, induced `p`-adic; values in `(0, (0,1)]` only `(0,1)`, coarse `t`-adic with residue field `ℚ_p`; excluded by mixed characteristic | holds (Kbook Theorem 11.34, line 477); consistent with §0.2 (`K(√t)`: `e = 2`, `f = 1`, defectless, `ε = 1`) | — |
| §2.4 second bullet, converse | tower of degree-`p` steps over a finite tame `N` | `N` algebraically maximal, so the first step is not immediate, `d·e·f = p` gives `d = 1`, the step is defectless over `K`, induction | holds (K10a Corollary 2.10, line 493) | — |
| §3.1 | `ℚ`: `0⁻ + 0⁺`; `ℤ×ₗℚ`, `H = 0×ℚ` | `0⁻`; `H⁻ + H⁻ = {m ≤ −2}` | holds | — |
| §3.3 fourth bullet | degree bound | the sources assume degree `< p = char κ` (K10a lines 821–824, 852–855) | as stated | — |
| §4.1 Checks | `ℚ((t))`, `a ≡ 1 mod p` non-square, `p` odd | residue roots `±1` simple, no root; two prolongations to `ℚ(√a)((t))` | hold; the route of the second bullet | S01 |
| §5.1 | `v(a) < 0`; `= 0`; `> 0`; `X³−X−3` over `ℚ` | `v(ϑ) = v(a)/p`; `0`; one root of value `v(a)`, `p−1` of value `0`; values `−3, −3, 21, −27` at `±1, ±3`, discriminant `4 − 243` | holds | — |
| §5.1 route for unibranchedness | `ϑ ∈ Kʰ ∖ K`, coset `α + Δ` cofinal below `0`, `v(d) = −α`, `v(ϑ − c) ∈ α + Δ` | `v(d(ϑ−c) − η) = (−(p−1)α + δ)/p > Δ` since `−α > Δ` | route closes | — |
| §5.3 | condition `(p−1)v(b) + v(η) > pε` | forces `v(b) > v(η)`, so `v((η/b)ᵖ) < 0` and `v(ϑ) = v(η) − v(b)` | consistent with §5.1 | — |
| §5.6 Check | `cₙ = Σ t^{−1/pⁱ}` | `cₙᵖ − cₙ = t⁻¹ − t^{−1/pⁿ}`, `v(ϑ − cₙ) = −1/p^{n+1}` | holds | — |
| §5.7 | the dependent example of §5.2 | `I_E = π W_H`, `I_Eᵖ = πᵖ W_H ≠ I_E`, `𝔪_W I_E = I_E` | consistent: dependent, `Ω ≠ 0`, not killed by `𝔪_W` | — |
| §6.4 fields of definition | trivial `V`; `k((x^ℚ))`, `k` of infinite transcendence degree; separably tame, nontrivial | `K₀ = K`; `K₀ ⊇ k, x^{1/n}`: `Γ = ℚ`, residue field `k`, height one; `K₁` contains a nonzero value, so `κ_{K₀} = κ_K` | holds; `[F₀:K₀(T)]` squeezed between `[K₁(T)(a):K₁(T)]` and `[F:K(T)]` | — |
| §6.5 route | nontrivially valued, `Γ_K` not `p`-divisible or `κ_K` imperfect | `Kᵗ ≠ Kˢ` (else separably tame, §6.3), so the perfect hull of `Kᵗ` is not separably closed | holds; uses nontriviality | — |
| §7.3 route | `K′ = K(ζ_p)`; trivial valuation | `[K′:K]` divides `p−1`, `K′ ⊆ Kᵗ`; no immediate extension of prime degree | closes without the valuative characterization | — |
| §8.2 instance | transcendence degree one over a trivially valued field | nontrivial on `F`: `rr = 1`; trivial on `F`: residue degree `1`; both without transcendence defect | holds | — |
| §8.4 second Check | Gauss over trivial | valuation of `F` trivial, `1 = 0 + 1`, `κ_F/κ_K` inseparable | holds | — |
| §9.1 | separable `F ⊆ K̂`, `K` henselian | `K(T)ʰ ⊆ K̂` dense, separable-algebraically closed in `K̂` | holds (K19 Theorem 2.3) | — |
| §9.3 route, non-immediate `F₀/K₀` | `Γ_{F₀} ⊆ Γ_K`, `κ_{F₀} = κ_{K₀}` | `Γ_{F₀}/Γ_{K₀}` torsion-free of rank `1`, finitely generated: `≅ ℤ`; `e = f = 1` over `K₀(x)`, which is separably defectless by §8.2 (cofinality holds) | closes (K19 lines 899–914) | — |
| Layer 9 example | `u² = s³ + 1`, `p ≥ 5` | residue roots `±1` simple | holds | — |
| §10.3 second bullet | Gauss valuation over algebraically closed `K` | `Γ_F = Γ_K` divisible, `F` defectless by §8.2 | holds | — |

## Dependency check

    depcheck: 51 roadmaps, 233 edges, 0 problem(s)

No UPWARD or CYCLE line. The merge order lists this roadmap directly after
LocalFieldsRamificationPartII and AdicCoefficientsAndComparisonsPartII; every other roadmap it
names is on main.

## Verified sound

- **Declarations read:** all of `Suggested.lean` (21 definitions, 15 theorems and one anonymous
  instance), every line; the 15 theorems carry `sorry`, no definition does. One `import Mathlib` and one Tau
  Ceti module; no `set_option`, no `lemma`, no `True` placeholder, no line over 100 characters, no
  process words, no machine path.
- **Targets read:** the whole README (1975 lines: Conventions, 47 sections of Layers 0–10 with
  the two bullets added by the repairs, scope, contracts, references).
- **Headline theorems:** the Summary names twelve (Ostrowski's formula; the henselization
  criterion; henselian defectless ⇒ algebraically maximal; the characteristic-`p`
  characterization; tame fields; independent Artin–Schreier defect; deeply ramified fields; the
  stability theorem; inertial generation; henselian rationality; finiteness of the integral
  closure; essential finite type). Each is stated on the roadmap's carriers; none is forced
  through a stand-in (the Artin–Schreier statement uses the set form, whose equivalence with the
  distance form §5.2 proves and I rederived). No declaration is padding.
- **Locators opened this round (60, in 13 texts):** K16 Theorems 3.2, 3.10 (statement head),
  Lemma 3.7, Corollaries 3.8, 3.16; K19 Theorems 1.2, 1.3, 1.4, 1.6, 2.2, 2.3, Lemmas 4.6, 4.7,
  5.4, Propositions 4.8, 4.9, 5.2, 5.3, 5.7; K10a Corollaries 2.2, 2.10, Lemmas 2.18, 2.21, 2.22,
  2.24, 3.1, 3.7, Theorems 3.5, 5.1, 5.2, Proposition 4.2; KN Lemmas 2.2, 2.3, Propositions 1.1,
  1.2, Theorems 1.3, 1.4, 1.5; KR23 (2), (3), (4), Theorems 1.2, 1.10, 3.4, 3.5, Propositions
  1.14, 3.7, 3.8; CKR Theorems 1.2, 1.3, (6); K10b Theorems 1.1, 1.3, Corollary 1.4; KK05 Theorem
  3.4; CN Theorem 2.1; D23 Theorem 1.2; Kbook Theorem 11.34; K11 §5.2; RS §4 (core field). Each
  supports the statement made from it. The cached text of K10b has lost the bars of residue
  fields, so its Theorem 1.3 reads as if `F/K` were separable; KK05 Theorem 3.4 has the residue
  extension, as the README does.
- **Checks tested:** the computational Checks of §§0.2, 0.3, 1.1, 1.3, 1.4, 2.6, 3.1, 4.1, 5.1,
  5.2 (all four), 5.6, 6.2, 6.4 (third), 8.2, 8.4, 9.1, 10.1, 10.2 were recomputed (values in the
  tables); none is false and none is vacuous.
- **Sibling citations:** all 15 roadmaps named are on main. Opened myself: AxKochenErshov
  Conventions, Layer 1, §§2.1–2.3, 3.5 Checks, 5.6; PadicallyClosedFields §§0.1–0.3;
  LocalFieldsRamificationPartII §§1.1, 2.7, 2.8, 4.1, 5.3 and the labels of §§1.3, 2.4–2.6, 3.5,
  5.2 (bold run-in headings there); PerfectoidSpaces §P0.1; RigidAnalyticGeometry §§0.2, 8.2
  step (iii). The other cited sections were located by heading. No cited id is missing, and no
  open pull request changes this roadmap or drops an id it cites.
- **Pinned declarations opened:** `Ideal.ramificationIdx` (the length of `S_q/pS_q`, junk `0`),
  `Ideal.sum_ramification_inertia_eq_finrank` (domain, finite, flat),
  `ValuationSubring.decompositionSubgroup` (stabilizer), `ValuationSubring.inertiaSubgroup`
  (kernel of the action on the residue field), `IntermediateField.relfinrank`,
  `Algebra.EssFiniteType` (localization of a finitely generated subalgebra),
  `MonoidWithZeroHom.valueGroup`, `Valuation.HasExtension`, `Algebra.IsTranscendentalSeparable`,
  `Algebra.isSeparable_iff_isTranscendentalSeparable_and_isAlgebraic`, `FiniteDimensional.complete`
  (normed fields only: S01), `TauCeti.ConvexSubgroup` (order-convex subgroups of a partially
  ordered group), `TauCeti.Ring.IsJapanese` (inseparable extensions included).
- **Ownership:** searched by object (defectless, deeply ramified, initial index, henselian
  rational, valuation basis, transcendence defect, and the Lean names of the file) over main and
  the open roadmap heads. The words occur only in roadmaps on main that use the notions as
  hypotheses, which §§2.6, 7.3 and 10.3 compare; "henselian rational" occurs nowhere else. No
  `Suggested.lean` on main declares one of this file's names.
- **Policy:** the pull request changes only the package folder (README, Lean file, metadata,
  manifest and three reports).

## Not verifiable

- Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81, KV14: recorded as
  uncertified; their locators were not opened. Endler72 Theorem 18.6 is the only source of the
  route of §10.1 "⇐", whose approximation step in the semilocal ring `D` I did not recheck.
- The author's corrected version of K10a (24 February 2020), used for Lemmas 2.27 and 2.31: the
  cached text is arXiv v1. I checked the corrected statements by computation (§5.1 rows).
- GR03 Theorems 6.3.20, 6.3.28, Propositions 6.3.6, 6.3.11 and the route of §7.2: not reopened in
  this round; round 1 opened them.
- KN Theorem 1.5 beyond its first display, KN Lemmas 2.15, 2.16, 2.21, 2.22 and the proof in KN
  §2.5 (§8.3): not opened in this round.
- Elaboration: no Lean was run in this pass; that the file elaborates was not re-tested here.

## Source issues

- **Error** in KN at Lemma 2.3: the source says the valuation of the completion extends uniquely to its compositum with every finite extension; it should say uniquely among extensions restricting to the given valuation of that extension (`ℚ((t))`, composite valuation, `ℚ(√a)`); affects a stated result.
- **Gap** in KN at Lemma 2.3, first line of the proof: the source says a finite extension of a complete valued field is complete, with no argument or reference in arbitrary rank; it should cite or prove the statement on finite-dimensional topological vector spaces; affects the proof.
- **Misprint** in KR23 at equation (2) of §1, printed page 3: the source says the set runs over all nonzero elements of the extension; it should exclude those fixed by the automorphism, which contribute the value infinity; affects nothing.
- **Misprint** in Kbook at Theorem 11.34, last line of the proof: the source says the conclusion follows by "Theorem ??", an unresolved reference; it should name the theorem on defectlessness of composite valuations; affects nothing.

Source independence: 24 passages compared with 12 sources (K10a, K10b, K16, K19, KN, KR23, CKR, KK05, CN, D23, Kbook, K11), none shared beyond statements of hypotheses that the mathematics fixes (longest common run 9 words, a noun phrase of standard terms in the hypothesis of K19 Theorem 1.4); largest share K10a, 76 of 313 source mentions; contents compared with K10a (its §§2.1–2.4, 3, 4.1–4.6, 5, 6 against Layers 1, 3, §5.1, §2.5, §§5.2–5.4, §5.5, §3.4, which differ in order, grouping and scope): independent; no table, figure or list of examples taken over. Not compared: the seven uncertified texts.

Research link: The headline targets are published theorems of Kuhlmann (2010, 2016, 2019), Knaf–Kuhlmann (2005, 2009), Kuhlmann–Rzepka (2023), Cutkosky–Kuhlmann–Rzepka (2025), Cutkosky–Novacoski (2021) and Datta (2023); Layers 2, 6, 8, 9 feed local uniformization, Layers 5 and 7 deeply ramified fields. Rests on the README summary and on K10b §1.2, KR23 §1, K19 §1 as read.

## For the human reviewers

- **Licence.** `Kbook` (Kuhlmann, *Valuation theory*, Chapter 11, draft of 14 July 2011) is an unpublished book draft held locally; `packages/DefectOfValuedFields/README.md` cites it at twelve places, each beside a published source except the finitely ramified bullet of §2.3 (Theorem 11.34).
- **Licence.** The README uses the author's corrected version of K10a (24 February 2020) for Lemmas 2.27 and 2.31 (References); that text is not the published article and was not available to this pass.
- **Not tested.** Seven cited works are recorded as uncertified and were not read: Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81, KV14.
- **Scope.** `Completed/LocalFieldsRamification/README.md` line 77 assigns "tame and defectless" extensions of general valued fields to LocalFieldsRamificationPartII; that roadmap states no defect target, and this roadmap claims them.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7141fa6fc3afbcb5763c91210987de574dbbe1d9", "job": "RT-DefectOfValuedFields~2a", "model": "fable", "worker": "chris-x26"} -->
