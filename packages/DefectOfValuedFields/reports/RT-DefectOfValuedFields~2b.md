<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/26745#issuecomment-7494524608 -->
Red team round 2 pass b (claude) of 7141fa6

Verdict: accepted

**Source independence:** 24 passages compared with 12 sources, none shared beyond one statement of standard terms (K10a Theorem 1.2); largest share K10a, 75 of 291 locators; contents compared with K10a: independent. Not compared: the seven uncertified texts.

**Research link:** Layers 2, 6, 8 and 9 are the valuation-theoretic input of local uniformization in Knaf–Kuhlmann 2005 and 2009 (via Kuhlmann 2010, 2019); Layers 5 and 7 are the defect classification that Kuhlmann–Rzepka 2023 and Cutkosky–Kuhlmann–Rzepka 2025 tie to Gabber–Ramero's deeply ramified fields. Rests on the README summary and on K10b, K19, KR23, CKR as read.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

No finding (P1 or P2). Two small corrections and two format notes, none blocking. Both findings
of round 1 are repaired at this head, and the repairs introduced no error that I could find.

## Round 1: finding by finding

Round 1 had two findings (pass b: F01, F02), nine small corrections (pass a: C01; pass b:
C01–C08) and four format notes (pass a: N01; pass b: N01–N03).

| Round-1 remark | Status at 7141fa6 | Witness |
|---|---|---|
| F01 (P2), with pass a N01: Ostrowski's defect formula statable and absent | repaired | `Suggested.lean` now has `finrank_eq_finsum_relfinrank_henselization` (Layer 1): `Module.finrank K L = ∑ᶠ W, (henselization K (U W)).relfinrank (henselization K (U W) ⊔ L)` for a choice `U W` over each prolongation. README §1.1: "For `L ⊆ Kᵃ` the degree formula is `finrank_eq_finsum_relfinrank_henselization`"; §1.4: "by the degree formula of §1.1 … with the lemma applied at each `U_W`". The module docstring now ends "Ostrowski's defect formula is carried by `finrank_eq_finsum_relfinrank_henselization` together with `exists_relfinrank_henselization_sup_eq`". Recomputed below (four instances); KN (10) (KN line 212) is this formula. |
| F02 (P2): the step to arbitrary height in §9.3 unsupported | repaired | §6.4 has the bullet "**Fields of definition of finite height**" (K16 Corollaries 3.8, 3.16), and the route of §9.3 reads "arbitrary height by descent to a separably tame field of definition `K₀` of finite height (§6.4, last bullet, with `F₀/K₀` separable and `Γ_{K₀}` cofinal in `Γ_{F₀}`)". Checked against K16 lines 675–693 and 816–828 and K19 lines 887–914: the statement, both cases of the descent (immediate `F₀/K₀`, and `Γ_{F₀} = Γ_{K₀} ⊕ ℤv(x)`), and the use of K19 Lemma 5.4 (K19 line 778, which needs a nontrivial place: it holds in the non-immediate case) agree with the sources. The route of the new bullet replaces the source's appeal to a Gauss-type lemma by the Abhyankar inequality of LocalFieldsRamificationPartII §5.3, which avoids a forward reference to §8.1; recomputed below. |
| pass a C01 = pass b C01: (HR) is not in K11 §7 | repaired | §9.3 Check: "(K11 §5.2, after Theorem 5.10)"; K11 line 1358 opens §5.2, line 1365 is Theorem 5.10, line 1389 the open problem. |
| C02: Gruson's stability attributed to RigidAnalyticGeometry §0.2 | repaired | Scope: "Weak stability, of a field and of the Gauss fraction field of a Tate algebra: RigidAnalyticGeometry §0.2, a different notion"; that section is "0.2 Weak stability and finite normalisation". |
| C03: K19c Example 2.2 | repaired | §5.4: "the proof of the original 'relatively algebraically closed' form used a claim on relative algebraic closure in composita that fails for inseparable algebraic extensions, K19c Example 2.2". |
| C04: CN §2 credited with a route it does not give | repaired | §10.1 "⇐": "(Endler72 Theorem 18.6)" alone; CN Theorem 2.1 is cited only for the statement, which it has (CN line 202). |
| C05: `d ∈ {1, p}` presupposed `e·f ∣ p` | repaired | §1.4 route: "`e` and `f` are powers of `p`, since `Γ_N` is `p′`-divisible and `κ_N` separably closed (§1.3), so `e·f ≤ p` forces `e·f ∈ {1, p}`". |
| C06: the almost setup excluded discrete valuations | repaired | §7.2: "A discrete height-one constituent uses the classical setup `m = V` (GR03 6.1.15; PerfectoidSpaces §P0.1)"; GR03 line 7570 and PerfectoidSpaces §P0.1 (`BasicSetup.classical`) say so; *Needs:*, Layer 7 dependencies and the contract list §P0.1. |
| C07: continuity of roots "in height one" | repaired | Scope: "Krasner's lemma in height one and continuity of roots". |
| C08: delete `IsDefectlessField.isAlgebraicallyMaximal` | disputed by the repair; the reason holds | The proof needs uniqueness of the prolongation over a henselian valuation ring, which is a supplier's target (LocalFieldsRamificationPartII §2.5) and is in neither pinned library (searched for `IsImmediate`, `IsAlgebraicallyMaximal` and for a unique-prolongation statement next to `HenselianLocalRing`: nothing). It is also a headline of the Summary. Not raised again. |
| pass b N01: author order of BCK | repaired | §0.3 and References: "Blaszczok–Cubides Kovacsics–Kuhlmann"; manifest `authors` likewise. |
| pass b N02: sentence coinciding with CKR Theorem 1.3 | repaired | "over a deeply ramified field, a Galois defect extension of prime degree always has independent defect" (Summary, §7.3, both docstrings); CKR line 137 has another order of words. |
| pass b N03: finitely ramified fields not a target | repaired | §2.3, bullet "**Finitely ramified fields**" (Kbook Theorem 11.34, Kbook line 477); §9.1 cites §2.3. Recomputed below. |

## C01 — Two *Needs:* lines no longer match their routes

After the round-1 moves, the *Needs:* line of §9.1 still lists AxKochenErshov §5.6 (the coarsening
by the convex subgroup of `v(p)`), which the route of §9.1 no longer uses: the argument that needed
it is now the route of §2.3, and §9.1 only cites "finitely ramified fields are defectless (§2.3)".
What §9.1 does use from that roadmap is its Conventions (the definition of a finitely ramified
field), which the line omits. In §9.3 the finite-height step is the proof of K19 Proposition 5.6,
which passes separable defectlessness along a tame extension (K19 lines 879–880, its reference to
K16 Proposition 2.12); in this roadmap that is the tame-lifting bullet of §2.3, and §2.3 is not in
the *Needs:* line of §9.3 (it has §§2.2, 6.1–6.6, 8.1–8.2, 9.1–9.2). An implementer who plans from
the *Needs:* lines would look for the wrong section in the first case and miss one in the second.
Smallest change: in §9.1 replace "AxKochenErshov §5.6" by "AxKochenErshov Conventions"; in §9.3
add §2.3. No cycle arises: both are earlier layers.

## C02 — The Check on problem (HR) first denies what it then calls open

The second Check of §9.3 reads "The tame hypothesis cannot simply be replaced by 'henselian and
perfect': whether it can is Kuhlmann's open problem (HR)". The first clause, read alone, says that
the replacement fails; the source (K11 line 1389) asks whether it holds and gives no
counterexample. A reader could take the first clause for a known negative result. One sentence
would do: "Whether 'tame' can be replaced by 'henselian and perfect' is Kuhlmann's open problem
(HR) (K11 §5.2, after Theorem 5.10); it is not a target here."

## N01 — The manifest's locator for GR03 omits two places the README cites

`sources.toml` lists Propositions 6.3.6, 6.3.11, 6.6.2, Theorems 6.3.20, 6.3.28 and Definition
6.6.1; §7.2 also cites 6.1.15 (added in round 1) and the References cite Theorem 6.6.11(iv).

## N02 — "Route, following GR03" in §7.2

The route is the roadmap's own summary with locators, as elsewhere; "Route (GR03, proof of Theorem
6.3.28):" would say the same without the words "following".

## The adversarial pass

`Suggested.lean` has no `variable` and no `include`; every binder is in the declaration's own
signature. I ran no Lean (this pass is read-only); I compared the elaborated type of each of the
36 named declarations, as the worker's elaboration of this head gives it, with the README
statement, and found no lost binder and no difference of generality. Values are additive unless
marked (mult.); `p` is the residue characteristic exponent.

### Declarations of `Suggested.lean`

| Declaration (layer; context) | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| `restrictValuation`, its `HasExtension` instance, `baseValueGroup` (0; `K`, `L` fields, `Algebra K L`, `W`) | `K = L`; trivial `W` | `W.valuation` itself; trivial subgroup of the trivial unit group | intended objects | — |
| `ramificationIndex`, `residueDegree` (0) | `ℚ_p(√p)`; unramified quadratic; trivial valuation of degree `n`; infinite index | `(2,1)`; `(1,2)`; `(1,n)`; junk `0`, never `1` | as §0.1 | — |
| `initialIndex` (0) | `ℤ ⊂ ½ℤ`; `ℤ×ₗℤ ⊂ ½ℤ×ₗℤ`; `ℤ[1/2] ⊂ ℤ[1/2]+⅓ℤ`; trivial | `#{0,½} = 2`; only `(0,0)` under `(0,1)`: `1 < e = 2`; `1 < 3`; (mult.) `#{γ ≤ 1}` in the trivial group `= 1` | as §0.2; equals the length of `W/𝔪_V W`, the pinned `Ideal.ramificationIdx` | — |
| `IsImmediate`, `IsUnibranched` (0) | trivial valuation, `L ≠ K`; `ℚ(√2)` at `7` | `f = [L:K] ≠ 1`; two prolongations | as intended | — |
| `henselization`, `inertiaField` (1; `Ω` any field over `K`) | trivial `U = Ω`; `𝔽_p(t)` trivial; `Ω = Fᵃ` over an algebraic `K⟮x⟯` | `K`; `Kˢ`; without `separableClosure ⊓` the first contains `t^{1/p}`; the separable closure of an algebraic `K(x)` in `Fᵃ` is algebraic over `K`, so it cannot contain a transcendental `F` | `Kʰ`, `Kᵘ`; a transcendental `x` is forced in Layer 9 | — |
| `finrank_eq_finsum_relfinrank_henselization` (1; `L ⊆ Kᵃ` finite, `U` a choice) | trivial `V`; `ℚ(√2)` at `7`; `ℚ(∛2)` at `5`; `𝔽_p(t,s)/𝔽_p(t,sᵖ)`; `K` algebraically closed | one `W`, `Kʰ = K`, term `[L:K]`; `1 + 1 = 2`; `X³−2 ≡ (X−3)(X²+3X+4)` mod `5`, discriminant `9−16 ≡ 3`, a non-square: `1 + 2 = 3`; one `W`, `Kʰ/K` separable and `L` purely inseparable: `p = p`; `1 = 1` | true; the index type is finite and every term is `≥ 1`, so no junk `0` | — |
| `exists_relfinrank_henselization_sup_eq` (1) | `ℚ(√2)` at `7`; `𝔽_p(t,s)/𝔽_p(t,sᵖ)`; `p = 1`; `L = Kᵃ` over `ℚ_p` | `1 = 7⁰·1·1`; `p = p¹·1·1`; `1ⁿ = 1`; `relfinrank = 0`, excluded by `hL` | true | — |
| `IsDefectlessIn` and the three field predicates (2) | `ℚ(√2)` at `7`; `𝔽_p(t,sᵖ)`; trivial; characteristic `0` and purely inseparable | `1+1 = 2`; `1 ≠ p`; `1·[L:K]`; only `L = ⊥` | as §2.1 | — |
| `IsAlgebraicallyMaximal`, `IsSeparableAlgebraicallyMaximal` (2) | trivial valuation; `ℚ` at `7` | immediate forces `f = [L:K] = 1`; `ℚ(√2)` immediate at either prolongation: fails | as §2.4 | — |
| `isDefectlessField_iff_henselization` (2) | `ℚ` at `p`; `𝔽_p(t,sᵖ)`; trivial | T/T; F/F at `K(s)` (`[K(s)·Kʰ:Kʰ] = p`, `e = f = 1`); `Kʰ = K` | true (K10a Theorem 1.1) | — |
| `IsDefectlessField.isAlgebraicallyMaximal` (2; `[HenselianLocalRing V]`) | henselian `V`, immediate `W`; perfect hull of `𝔽_p(t)ʰ` | one prolongation, `e·f = 1 = [L:K]`; henselian, not algebraically maximal and not defectless | true | — |
| `IsDependentArtinSchreier`, `not_isDependentArtinSchreier_iff` (5; `[Fact p.Prime] [CharP K p]`) | perfect hull of `k(t)`, `ϑᵖ−ϑ = 1/t`; `k((π))` over `k = 𝔽_p(t,sᵖ)`, `ϑᵖ−ϑ = sᵖ/πᵖ`; `H` all of `Γ_K` | `v(ϑ−cₙ) = −1/p^{n+1}`, range `= ℤ[1/p]^{<0}`, `H = 0`, no least positive class: T/T; range `{m ≤ −1}`, `H = 0×ℤ`, `Γ_K/H ≅ ℤ` has a least positive class, `η = s/π` with `w(ϑ−η) = −1/p > −1`: F/F; excluded by `∃ γ ∉ H` | true; (mult.) the range lies above `H` and the clause `α < β·h` is "no least positive class" | — |
| `henselianLocalRing_and_isDefectlessField_iff` (5) | `𝔽_p((t))`; `𝔽_p(t)` `t`-adic; trivial | T/T; F/F (`Kʰ ≠ K` immediate separable); T/T | true (K10a line 147) | — |
| `IsTameValuedField`, `isTameValuedField_iff` (6; `[HenselianLocalRing V]`) | `ℂ_p`; `ℚ_p`; trivial imperfect `K`; `p = 1` | T/T; `p ∣ e` for `ℚ_p(p^{1/p})` and `ℤ` not `p`-divisible: F/F; inseparable residue extension `K(t^{1/p})/K` and `κ = K` imperfect: F/F; `Coprime n 1`, `δ¹ = γ`: T/T | true (K16 Theorem 3.2) | — |
| `HasIndependentDefect`, `IsDeeplyRamified`, `hasIndependentDefect_of_isDeeplyRamified` (7; `[IsGalois K L]`) | perfect hull of `k(t)`; trivial valuation; prime degree `q ≠ p`; `ℚ_p` | `Σ = ℤ[1/p]^{>0}`, (mult.) below `H = 1`: holds; `Ω_{Kˢ/K} = 0` and no immediate `L` of prime degree (`f = [L:K]`): vacuous; `q = d·e·f = d` a power of `p`: no such `L`; hypothesis false | true (CKR line 137; KR23 line 131 has the clause on `Γ_K/H`) | — |
| `IsWithoutTranscendenceDefect`, three stability theorems (8) | finite `F/K`; `𝔽_p(t,sᵖ)/𝔽_p`; Gauss `K(x)`; `K` trivial, `F = K(x)` `x`-adic | `0 = 0+0`; `2 ≠ 1+0` and `F` not defectless; `1 = 0+1`; `1 = 1+0`, cofinality fails ((mult.) no `α ≤ γ` for `γ < 1`), `F` discrete | true (K10b line 69) | — |
| `IsEliminatingBasis`, `exists_isEliminatingBasis_and_forall_mem_inertiaField` (8) | `F/K` finite; `ℚ(t)(√t)`; trivial `𝔽_p(t)`, `F = K(t^{1/p}, y)` | empty basis: `∃!` forces `Γ_F = Γ_K`, residue extension separable algebraic, `[Fʰ:Kʰ] = f`, unramified; `htf` fails; the valuation on `F` is trivial, `κ_F = F` inseparable over `K`: `hsep` fails, and `F/K(y′)` is inseparable for every `y′` | true (K10b line 126; the residue marks are lost in the extraction of that line) | — |
| `exists_forall_mem_henselization_of_isTameValuedField` (9) | trivially valued tame `K`; residue characteristic `0` | immediate forces `F = κ_F = K`, against `trdeg = 1`: vacuous; any transcendental `x` | true (K19 line 94) | — |
| `module_finite_integralClosure_iff` (10; `[FiniteDimensional K L]`) | `ℚ_p((t))`, `K(√t)`; `𝔽_p(t,sᵖ) ⊂ 𝔽_p(t,s)`; trivial; `ℚ(√2)` at `7` | `D/pD = 𝔽_p` of dimension `1 < 2`: not finite, and `ε = 1 ≠ 2`; not finite, `1 ≠ p`; `D = L`, `ε = e = 1`; finite, `1+1 = 2` | true (CN line 202) | — |
| `essFiniteType_iff` (10) | the same four | F/F; F/F; T/T; T/T | true (D23 line 86) | — |

### README statements: new or changed in round 1, and those probed afresh

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1 degree formula, independence of `U_W` | `ℚ(√2)` at `7`, the two `U` over one `W` | conjugate over `L`; the term is `1` for both | holds | — |
| §1.4 route, step `M/N` over `Kᵗ` | `ϑᵖ−ϑ = t⁻¹` over `𝔽_p((t))ᵗ` | `Γ = ℤ_(p)`, `v(ϑ) = −1/p`: `e = p`, `d = 1` | holds | — |
| §0.2 length of `W/𝔪_V W` | chain of final segments of `{γ ≥ 0 : γ < Γ_K^{>0}}` | `ε + 1` segments, length `ε`; `ℚ_p((t))`, `√t`: `W/pW = 𝔽_p`, length `1` | holds; the pinned `Ideal.ramificationIdx` is this length | — |
| §2.3 composition, without henselianity | pairs `(W₁, W̄)` | `Σ e·f = Σ_{W₁} e₁·Σ ē f̄ = Σ e₁f₁ = [L:K]` | holds | — |
| §2.3 finitely ramified fields | `ℚ` at `p`; `ℚ_p((t))` composite; values in `(0, v(p)]` finite | `V[1/p] = ℚ`; coarse residue field `ℚ_p`; `γ − kπ ∈ [0, π)` is `0`, so the convex subgroup of `v(p)` is `ℤπ` | holds; agrees with AxKochenErshov's definition (mixed characteristic) and with `e = 2`, `f = 1`, `[L:K] = 2` of §0.2 | — |
| §2.4 "every finite defectless extension algebraically maximal ⇒ henselian defectless" | first step with defect in a degree-`p` tower over a finite tame `N` | the field below it is finite and defectless over `K` and has an immediate extension | holds | — |
| §4.1 Check, height two | `ℚ((t))`, `a ≡ 1 mod p` non-square | residue root `1` simple, no root; two prolongations to `ℚ(√a)((t))` | holds | — |
| §5.5 "`L̂/K̂` need not be algebraic" | `K = ℚ((t))` composite, `L = Kʰ` | `K̂ = K`; the completion of `Kʰ` contains `ℚʰ((t))`, whose series with coefficients of unbounded degree are transcendental over `ℚ((t))` | holds | — |
| §5.6 Check | `cₙ = Σ t^{−1/pⁱ}` | `(ϑ−cₙ)ᵖ − (ϑ−cₙ) = t^{−1/pⁿ}` | holds | — |
| §5.7 against the Check of §5.2 | `k((π))` example | `I_E = {w ≥ 1}`, `I_Eᵖ = {w ≥ p} ≠ I_E`, `𝔪_W I_E = I_E`: `Ω ≠ 0`, not killed by `𝔪_W`, dependent | consistent | — |
| §6.3 last equivalence, all characteristics | `p = 1`; mixed characteristic | henselian on both sides; separably tame = tame and Theorem 3.2 | holds | — |
| §6.4 separable form, purity and residue fields | trivial `V`; prime-to-`p` torsion `nγ = v(c)` | `Γ_K = 0` pure since `Γ_L` is torsion-free; `ū^{p^m} ∈ κ_K`, a `1`-unit is an `n`-th power in `L`, so `p^mγ ∈ Γ_K` and `γ ∈ Γ_K` | holds | — |
| §6.4 fields of definition | trivial `V`; `ℂ_p`; `k((x^ℚ))`, `k` of infinite transcendence degree; degrees | `K₀ = K`, height `0`; `K₀ = K₁ᵃ ∩ ℂ_p`, height `1`; `K₀ ⊇ k, x^{1/n}`; `[K₁(T)(a):K₁(T)] ≥ [K₀(T)(a):K₀(T)] ≥ [K(T)(a):K(T)]`, ends equal | holds; Abhyankar for `y₁,…,y_n`: `n ≥ rr + n`, so `rr = 0` | — |
| §6.4 Check, Hahn field over trivially valued `𝔽_p(t)` | a separable algebraic `b` | `K(b)` embeds in the purely inseparable `𝔽_p(t)^{perf}`: `b ∈ K` | holds | — |
| §6.5 route | equal characteristic `p`, `Γ_K` not `p`-divisible | `(Kᵗ)^{perf}` separably closed iff `Kˢ = Kᵗ`, which §6.3 excludes | holds | — |
| §7.2 discrete constituent | `ℤ_p ⊂ ℤ_p[√p]`; `Kᵗ` of a discrete field | free of rank `2`; `Γ_{Kᵗ} = ℤ_(p)` nondiscrete, so the degree-`p` inseparable step is in the nondiscrete setup | holds (GR03 lines 7570, 8013) | — |
| §8.2 instance, transcendence degree one over a trivial valuation | nontrivial `W` on `F` | discrete, `1 = 1 + 0` | covered by the theorem | — |
| §8.4 Check, separability | `F = 𝔽_p(t^{1/p}, y)` over `𝔽_p(t)` | `t^{1/p} ∈ F ∩ K^{1/p} ∖ K`: `F/K` not separable, no separating `y′` | holds | — |
| §9.1 completion statement | `K(T)ʰ ⊆ K̂` | `K̂` is the completion of the henselian `K(T)ʰ`, separable-algebraically closed in it (§4.1) | holds (K19 line 250) | — |
| §9.3 route, non-immediate `F₀/K₀` | `Γ_{F₀} ⊆ Γ_F = Γ_K` | quotient by `Γ_{K₀}` torsion-free of rank `1`, finitely generated: `ℤ`; `x` transcendental over `K` by linear disjointness of `F₀` and `K` over `K₀`; `F₀ʰ/K₀(x)ʰ` immediate, `d·e·f = 1` | holds (K19 lines 900–914) | — |
| §9.3 third bullet | `F·Kᵃ/Kᵃ` | value group between `Γ̃_K` and `Γ̃_F`, equal | holds | C02 for the Check |
| Layer 9 example | `y² = x³+1`, `p ≥ 5` | residue roots `±1` simple; genus `1` | holds | — |
| §10.3 | `Γ_K` divisible; `ℚ_p(√p)` | `e = ε = 1`; `e = 2`, not essentially étale | holds | — |

The remaining statements (§§0.1, 0.3, 1.2, 1.3, 1.5, 1.6, 2.1, 2.2, 2.5, 3.1–3.5, 5.1–5.4, 6.1, 6.2,
6.6, 7.1, 7.3, 8.1, 8.3, 9.2, 10.1, 10.2) were recomputed on the instances their Checks name; the
values agree with those the README prints (for example §1.2: `Γ_{𝔽_p(tᵖ,sᵖ)} = pℤ`, both steps of
index `p`, top step `e = f = 1`; §3.2: `Λ(√p, ℚ) = {n ≤ 0}`, `Λ(0, ℚ) = ℤ`; §5.1: `X³−X−3`,
discriminant `4 − 243 = −239`; §2.5: `p² > p·1`).

## Headline theorems and padding

Headlines of the Summary: Ostrowski's lemma and defect formula; the henselization criterion;
henselian defectless ⇒ algebraically maximal; the characteristic-`p` characterization of henselian
defectless fields; the characterization of tame fields; independence of an Artin–Schreier defect
extension by its distance; independent defect over deeply ramified fields; the generalized
stability theorem (three forms); inertial generation; henselian rationality over tame fields; the
integral-closure criterion; essential finite generation. Each is stated in `Suggested.lean` on the
roadmap's carriers (15 theorems); the module docstring names none as not statable, correctly. No
declaration is padding: the 21 definitions are each used by a stated theorem, and no theorem
follows from a pinned declaration.

## Dependency check

    depcheck: 51 roadmaps, 233 edges, 0 problem(s)

No UPWARD or CYCLE line. No supplier gap is declared and none is needed.

## Copyright, licences and scope

Wording: 24 passages put beside 12 sources: K16 Corollaries 3.8 and 3.16 with their proofs (§6.4),
K19 Theorems 1.2, 1.3, 2.2, 2.3, Lemma 5.4 and the proof of Proposition 5.7 (§§9.1, 9.3), K11 §5.2
(§9.3 Check), Kbook Theorem 11.34 (§2.3), GR03 6.1.15, Theorem 6.3.28 and Definition 6.6.1 (§§7.2,
7.3), KR23 (2), (3) and Proposition 3.7 (§§5.6, 5.2), K10b Theorems 1.1 and 1.3 (§§8.2, 8.4 and
three docstrings), CN Theorem 2.1, D23 Theorem 1.2, K10a Theorem 1.2 and Lemma 2.25, CKR Theorem
1.3, KN (9), (10). The roadmap restates, reorders and in several places corrects; the new route of
§6.4 argues differently from the source's proof. The one near-coincidence is the 18-word statement
of K10a Theorem 1.2 in the docstring of `henselianLocalRing_and_isDefectlessField_iff`, all
standard terms in the only natural order, which round 1 already recorded as forced.

Arrangement: K10a has the largest share (75 of 291 source mentions). Its sections 2.1–2.4, 3, 4, 5,
6 are used in Layers 1, 3, 2 (§2.5), 5 (§§5.1–5.5) and 3 (§3.4), in another order and split among
other sources; inside Layer 5 the order §5.1 → §5.5 is forced by the *Needs:* lines (each of
§§5.2–5.5 needs its predecessor). No layer maps onto a run of sections of one source. Reuse: no
table, figure or list of examples is taken over.

Source independence: 24 passages compared with 12 sources, none shared beyond one statement of standard terms (K10a Theorem 1.2); largest share K10a, 75 of 291 locators; contents compared with K10a: independent. Not compared: the seven uncertified texts.

Research link: Layers 2, 6, 8 and 9 are the valuation-theoretic input of local uniformization in Knaf–Kuhlmann 2005 and 2009 (via Kuhlmann 2010, 2019); Layers 5 and 7 are the defect classification that Kuhlmann–Rzepka 2023 and Cutkosky–Kuhlmann–Rzepka 2025 tie to Gabber–Ramero's deeply ramified fields. Rests on the README summary and on K10b, K19, KR23, CKR as read.

## Verified sound

- **Declarations read:** all of `Suggested.lean`, every line: 21 definitions, one instance, 15
  theorems (each with `sorry` in its proof; no definition has one). `import Mathlib` and one Tau
  Ceti module, `TauCeti.Algebra.Order.Group.ConvexSubgroup`, which exists at the pin; no
  `set_option`, no `lemma`, no `variable`, no line over 100 characters, no sorry'd data. Every Lean
  name occurs in the README; the README's generality equals the Lean's.
- **Targets read:** the whole README (1975 lines; Conventions and the 47 sections of Layers 0–10,
  scope, contracts, references).
- **Round 1:** 15 remarks checked one by one (table above): 14 repaired, one disputed with a
  reason that holds.
- **Locators verified by me this round:** 36, in 13 texts (those of the wording comparison, and
  K16 Theorem 3.10, KK09 Propositions 2.14 and 2.16, K19 Propositions 5.6 and 5.8, GR03
  Propositions 6.3.6 and 6.3.11). Each supports its statement, or is one of the places where the
  README says the source needs a hypothesis (confirmed, see Source issues).
- **Checks tested:** the README has 103 Check bullets. The computational ones were recomputed (the
  tables show the values); none is false, none is vacuous (each names the variant it excludes). The
  Checks that only point to a source's example were not recomputed.
- **Pinned declarations:** `Ideal.ramificationIdx` is the length of `S_q/pS_q`
  (`Mathlib/RingTheory/RamificationInertia/Ramification.lean`), as §0.2 needs;
  `Ideal.sum_ramification_inertia_eq_finrank` holds for a finite flat algebra over a domain;
  `IntermediateField.relfinrank A B` is `[B : A ⊓ B]`; `TauCeti.ConvexSubgroup` is a structure over
  a partially ordered group. The other library names of the contracts (about 100) resolve at the
  pins. The pins have no declaration on defect, defectless fields, the initial index, immediate
  extensions, algebraic maximality or deeply ramified fields.
- **Sibling citations:** all 14 cited roadmaps are on main, and every cited section exists there
  under its number (LocalFieldsRamificationPartII §§1.1–1.5, 2.1–2.8, 3.2, 3.5, 4.1, 5.1–5.3;
  AxKochenErshov Conventions, Layer 1, §§2.1–2.3, 3.5, 5.6; RigidAnalyticGeometry §§0.2, 8.2 step
  (iii); ClassicalAdicEtaleCohomology §5.3; PadicallyClosedFields §§0.1–0.3; PerfectoidSpaces
  §§P0.1, P0.3, P0.10–P0.12, P0.19–P0.20; DerivedModuleAlgebra §0.4; the six comparison sections).
  Read in full this round: LocalFieldsRamificationPartII §§1.4, 5.3, 6.3, AxKochenErshov
  Conventions, PadicallyClosedFields §0.3, PerfectoidSpaces §P0.1.
- **Ownership:** searched by object (defectless, henselian rational, initial index, transcendence
  defect, independent defect, deeply ramified, algebraically maximal) in the roadmaps on main, in
  the 45 open roadmap folders supplied, and in both pinned libraries. No second owner. The new
  bullet of §6.4 is not LocalFieldsRamificationPartII §6.3: that descends a finite extension of a
  `{p}`-closed field to a subfield of finite transcendence degree and keeps neither the residue
  field nor tameness. No open pull request changes this roadmap or drops an id it cites. No
  declaration has the fully qualified name of a declaration of another roadmap.
- **Policy:** the pull request changes only the package folder; no pull-request number, process
  narrative, machine path or extraction line number in the README, the Lean file or the manifest;
  every target has a locator; the roadmap is new (not on main), so nothing of a record is removed.

## Not verifiable

- The seven uncertified sources (Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89,
  Delon81, KV14): cited by locator, no text. Endler72 Theorem 18.6 is the only source of the route
  of §10.1 "⇐"; KV14 carries steps of §9.2.
- The author's corrected version of K10a, used for Lemmas 2.27 and 2.31: the text at hand is arXiv
  v1. The corrected statement of Lemma 2.27 was checked by computation, not against that version.
- Elaboration: no Lean was run in this pass.
- The Checks that cite a source's example without a computation (K10a Examples 4.17–4.20, K11
  Examples 3.14, 3.17 and Theorem 3.26, RS Example 4.1 beyond the computation shown above).

## Source issues

- **Error** in K16 at Theorem 3.10: the source says, for every nontrivially valued field of characteristic `p`, that being separably tame is equivalent to the absolute ramification field being separable-algebraically closed; it should assume `K` henselian; affects a stated result.
- **Error** in KK09 at Proposition 2.16: the source says the residue fields of `K` and `L` coincide, citing its result on perfect residue fields; it should assume the place nontrivial on `K`, as Proposition 2.14 does; affects a stated result.
- **Misprint** in KK09 at Proposition 2.16, proof: the source says the perfectness of the residue field comes from Lemma 2.14; it should be Proposition 2.14; affects nothing.
- **Misprint** in K10a at Lemma 2.25, second displayed line: the source says the distance of `cz` is `vc` plus the distance of `cz`, for every `c ∈ K`; it should be `vc` plus the distance of `z`, for `c ≠ 0`; affects a stated result.
- **Misprint** in KR23 at equation (2) of §1: the source says the set is formed over all nonzero `f`; it should exclude `f` fixed by `σ`, which contribute the value `∞` to a set called a final segment of the value group; affects nothing.

## For the human reviewers

- **Licence.** `Kbook` is an unpublished book draft (version of 14 July 2011), recorded in `packages/DefectOfValuedFields/sources.toml` as held locally; Theorem 11.34 (§2.3, finitely ramified fields) has no published locator beside it.
- **Licence.** The README uses the author's corrected version of K10a (24 February 2020) for Lemmas 2.27 and 2.31; it is not the published article and its text was not available to this pass.
- **Not tested.** Seven cited works are recorded as uncertified and were not read: Endler72, Ostrowski35, ZariskiSamuelII, BourbakiAC6, Warner89, Delon81, KV14.
- **Scope.** `Completed/LocalFieldsRamification/README.md` line 77 assigns "tame and defectless" extensions of general valued fields to LocalFieldsRamificationPartII, which states no defect target; this roadmap owns them. Which text is adjusted is not this package's to settle.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "7141fa6fc3afbcb5763c91210987de574dbbe1d9", "job": "RT-DefectOfValuedFields~2b", "model": "fable", "worker": "chris-x29"} -->
