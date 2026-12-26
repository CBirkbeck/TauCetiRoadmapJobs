<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45761#issuecomment-8084154411 -->
Red team round 2 pass b (claude) of 40786c4

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (OAI26lib S/Extension.lean: the module docstring against the opening of Layer 6, the two structures and their docstrings against 6.1, the docstring of the theorem against 6.2 and the docstring of `SimultaneousRefinement`, `refines_self` against the Check; Tei03: §2.3 against the definition in the unit on graded rings, Remark 2.1 against the countability sentence of 1.3, Proposition 3.5 against clause (c), the paragraph before Proposition 3.1 against the Abhyankar sentence), none shared; largest share OAI26lib, 46 of the 47 locator citations of the README; contents compared with OAI26lib through the folders its locators name: independent (Layers 1, 3, 4, 5, 7 and 8 each draw on two or more of its folders, and no folder is one layer). Only S/Extension.lean of OAI26lib could be read.

**Research link:** 9.2 derives the graded affine statement to which ResolutionInPositiveCharacteristic reduces log resolution over perfect fields of positive characteristic, an input of DivisorClassesOnSurfacesOverFiniteFields, from two statements of OpenAI's formal library (2026); the unit on graded rings states Teissier's (2003) graded ring of a valuation. Rests on the README's Summary, S/Extension.lean and Tei03 §2.3.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines rest on the unrefereed OpenAI collection (github.com/openai/math, lean/OAI, checked from the cached S/Extension.lean), which meets the published-mathematics and importance tests. Field: commutative algebra and valuation theory. Personal mathematics: no author matches the pull request's. Fit: built on Tau Ceti's p-bases and Mathlib valuations.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Both findings of round 1 are repaired at this head and the repairs introduced no error. Three small corrections and four format notes, none blocking. The three headline statements, the 36 sections with their routes and Checks, and the five supplier units were recomputed; every supplier citation was resolved again against main and the open heads.

## Round 1: each earlier finding at this head

**Pass a, F01 and pass b, F01 (P2), SR_k stated for every field: repaired.** 6.2 now opens "Define: for a perfect field k and a prime p, *SR_k* is this statement", and the Lean definition reads `def SimultaneousRefinement (k : Type u) [Field k] [PerfectField k] (p : ℕ) [Fact p.Prime] : Prop`. The Check *One trivial valuation* says "Cartier frames of A exist, k being perfect", and the new Check *Perfectness is needed* carries the refuting instance. I recomputed it: for k = 𝔽_p(u), K = A = k, a Cartier frame has trdeg(K/k) = 0 coordinates, the empty family is a p-basis exactly when K is perfect (Tau Ceti `TauCeti.isPBasis_empty_iff_perfectRing`, TauCeti/FieldTheory/Frobenius/PBasis.lean), and u has no p-th root. The source has the hypothesis (OAI26lib line 160, in force at `exists_refinement`, line 286). The same binder was added to `ResolvingCentres` and 9.1 ("for a perfect field k and a prime p"); this agrees with ResolutionInPositiveCharacteristicPartV §7.4 and with its declaration `hasResolvingCenter_of_hasFiniteCover`, which carries `[PerfectField k]`. No new error: the two theorems that take these statements as hypotheses already had `[PerfectField k]` in their own signatures, and their elaborated types pass `SimultaneousRefinement k p` and `ResolvingCentres k p` with that instance.

**Pass b, F02 (P2), clause (g) of the unit *p-bases of rings*: repaired.** The third bullet of (g) now reads "a finite family is a p-basis exactly when every assignment of values in κ to its members is the restriction of exactly one `k`-derivation of `R` into `κ`". On R = k[s, t] localised at (s, t): for (s) the extension exists and is not unique (add a multiple of ∂/∂t), so (s) is rejected; for (s, t) it is unique. A further instance, R = k[t] localised at (t), p odd, family (t²): D(t²) = 2t·D(t) is 0 in κ, so the value 1 is not attained, and (t²) is not a p-basis (Jacobian 2t is not a unit). The route sentence was changed to match. No new error.

**Small corrections and format notes of round 1.**

- Pass a C01 and pass b C02 (ids on the `*Needs:*` lines): answered `disputed`, and the reason holds. The section check reads each supplier as it is on main, where the five units are not yet; the nine lines keep the layer and the title, and the check reports no finding (output below). Not raised again.
- Pass a C02 and pass b C01 (two adders of one id): a remark with no edit; it stands, with one more adder since then (C01 below).
- Pass a C03: applied; (g) begins "By clause (c) of the section *p-bases of local rings and regularity over a perfect field*, the `k`-derivations of `R` into `κ` form a space of dimension `embdim R + trdeg_k κ`". That clause is there at the open head of ResolutionInPositiveCharacteristicPartV.
- Pass a C04: applied; (e) reads "a p-basis of which the image family of a p-spanning family of `k` is a subfamily".
- Pass a C05: applied; the Conventions, the Scope and the docstrings of `IsMonomialIdeal` and `IsBlowupPoint` name LocalUniformization §2.6 and SchemeAndStackFoundations §4.26, which exist at the open head of ResolutionInPositiveCharacteristic.
- Pass a C06: applied; "it completes LocalFieldsRamificationPartII §5.7 and DefectOfValuedFields §2.7 for function fields".
- Pass a N01, N02, N03 and pass b C03, C04, N02, N03: applied (8.3 lists 4.6 and 6.1; the unit of SaturationAndQuantifierElimination lists §§0.1, 0.4 and 3.1; clause (c) of the unit on graded rings defines the transcendence degree of a ring; 9.1 lists 7.1, 8.1 and §§1.2, 2.3 and 7.4; ResolutionInPositiveCharacteristicPartIII is "the subject of" the route of SR_k; 5.3 defines the conductor; the two Checks of the units of DefectOfValuedFields are reworded).
- Pass b N01 (process wording): applied in the README and the units; one instance remains in the manifest (N03 below).

## C01 — DerivedDeRhamCohomology §0.27 now has three adders, and LocalFieldsRamificationPartII §5.7 two

The unit *p-bases of rings* carries §0.27. ResolutionInPositiveCharacteristicPartV adds *p-bases of local rings and regularity over a perfect field* under the same id (the section this unit builds on), and ResolutionInPositiveCharacteristicPartVII adds *Intersections and the Frobenius chain of a p-independent family* under it too. The unit *graded rings of valuations* carries §5.7, which ValuationsOfOrderedFields adds as *Overrings and convex subgroups*. The second to merge renumbers its addition and its citations. ResolutionInPositiveCharacteristicPartV precedes this roadmap in the merge order, so for §0.27 that is this package.

## C02 — The Check "A homogeneous p-basis is needed" of 4.5 does not say of which algebra its shift is a formal motion

A reader takes the algebra to be k[t], as in the three Checks before it, and then the example is not an instance of the hypothesis of 4.5. For u = t + t² and p odd, the shift of u by 1 has σ_1(t)·(1 + 2t) = 1, so σ_1(t) = 1/(1 + 2t), which is not in k[t]: σ is not a formal motion of k[t]. The Check is right for A = k: the degree weight of k(t) is also a weight of the subalgebra k (the conditions on A hold, the components of a constant being itself in degree 0), every k-algebra map into power series is a formal motion of k, and σ_1(t) is not homogeneous though t is. Adding "as a formal motion of A = k, for the degree weight of k(t)" to the Check (line 387) makes it an instance.

## C03 — The comparison of the Gauss valuation with ClassicalAdicEtaleCohomology §5.3 is carried by the library declaration alone

Section 1 of the filed text (board issue 40703), in its addition on graded rings, says that the case of one variable and weight 0 is the Gauss valuation of ClassicalAdicEtaleCohomology §5.3. Clause (b) of the unit says instead "For `M = ℕ` this is Tau Ceti's `Valuation.gauss`", and the Scope repeats it. The identification is carried and its owner exists at the pin (TauCeti/RingTheory/Polynomial/Gauss/Valuation/Basic.lean, with a radius), so this is no departure; but §5.3 of that roadmap is on main under that number ("Amplitude, tame quotients and Gauss extensions"), LocalFieldsRamificationPartII already lists that roadmap among its suppliers, and DefectOfValuedFields §8.1 cites the Gauss valuation by that section. The unit would read as part of the supplier if it named the section beside the declaration.

## N01 — Five Checks use sections that their `*Needs:*` lines do not list

2.1 (the degree weight "(2.2)"), 6.1 (SR_k of 6.2), 6.2 (DerivedDeRhamCohomology §0.27(f)), 7.1 (ResolutionInPositiveCharacteristic §§3.3 and 4.2, Checks) and 8.2 (8.3). Listing 2.2 under 2.1 would make a cycle; the lines could mark these as used by the Checks only, and 2.1 could take the degree weight from the Checks of ResolutionInPositiveCharacteristicPartV §1.1.

## N02 — The Conventions define two notations that no statement uses

"For z ∈ (K^×)^I and a ∈ ℤ^I, z^a = ∏ z_i^(a_i); ⟨a, w⟩ = Σ a_i·w_i" (line 23): neither Laurent monomials nor the pairing occur again in the README.

## N03 — One process phrase is left in the manifest

`sources.toml`, entry Tei03, `cited_for`: "a section written for this roadmap". The README no longer says this of any section.

## N04 — A Check that could fail would serve 1.4 better than its "Equality case"

"for v = u every hypothesis holds and the conclusion is trivial" tests nothing. One that tests the independence of the symbols: on k[s, t] let u be the degree valuation and v the monomial log valuation in the coordinates (s, τ), τ = t − s, with v(s) = 1 and v(τ) = 0. Then v ≤ u on k[s, t], v(s) = u(s) = 1 and v(t) = max(1, 0) = 1 = u(t), with r = 2 = trdeg_k gr_u k(s, t); but v(t − s) = 0 < 1, so the v-symbols of s and t coincide, and indeed v(t − s) = 0 ≠ 1 = u(t − s).

## Declarations of `Suggested.lean`

42 declarations with their fields; 19 named ones outside the restated supplier block. Context: every section has `variable {k K : Type u} [Field k] [Field K] [Algebra k K]`; no `include`; the recorded elaboration shows no lost binder.

| declaration | README | context and binders read | compared with | result |
|---|---|---|---|---|
| `IsMonomialIdeal`, `IsLocalizationOf`, `IsDominatedBy`, `IsPrincipalOver`, `IsUnitFor`, `IsSmoothOff`, `IsBlowupPoint`, `cutIdeal`, `Resolves`, `IsGrading`, `IsFiniteHomogeneousSpan`, `GAR` | Conventions; 9.2 | `Subalgebra k K`; `GAR (k : Type u) [Field k]` quantifies `K J : Type u` | the file of ResolutionInPositiveCharacteristic at its open head | 11 identical; `IsMonomialIdeal` identical up to explicit binders |
| `TropicalBound` | 1.5 | `[AddCommGroup Γ] [LinearOrder Γ] [Module ℚ Γ]`; eight constructors | README rules: (0,0), parameters, entries, sums, maxima, nonnegative rationals, negation of coincident pairs, weakening on Y | agrees; identical to Part V's |
| `Weight`, `Weight.IsHomogeneous` | 2.1 | 13 fields, values in `ℝ*ᵐ⁰` | the ten conditions of 2.1 | agrees; identical to Part V's |
| `Weight.exists_of_grading` | 2.2(b) | `{J : Type*} [Finite J]`, `IsFractionRing A K`, `IsGrading A P` in the signature | J = ∅: P_0 = A, trivial weight, both sides hold for every f ∈ A; f = 0: both sides true | true as typed, at the README's generality |
| `pSum`, `cartierCoeff`, `CartierFrame`, `CartierFrame.IsOrthogonal` | 3.1, 3.2 | `[Fact p.Prime] [ExpChar K p]`; `card_eq : (r : Cardinal) = Algebra.trdeg k K` | `TauCeti.IsPBasis.fintypeBasis_apply`: the basis vector at e is `∏ i, b i ^ (e i : ℕ)` | agrees |
| `CartierFrame.IsAdapted` | 3.2 | `m : K → Γ₀`, `g : Valuation K Γ₀`, any `Γ₀` | Part V's has `ℝ*ᵐ⁰` only | more general here, as 3.2 says |
| `FormalMotion`, `.Contracts`, `.IsAlgebraic`, `.HasCutoff` | 4.1 | `Contracts`: `m (coeff j (σ f)) * exp (j • c) ≤ m f`; `HasCutoff`: `∃ N` before `∀ x ∈ s` | Taylor shift on k[t]: cost 1 holds, cost 2 fails at t; quantifier order as in the README | agrees |
| `ExtensionData`, `ExtensionData.Refines` | 6.1 | cutoff on `Set.univ`; entries over `h ∈ A` with `WithZero.log 0 = 0` | OAI26lib lines 53–78 | agrees |
| `SimultaneousRefinement` | 6.2 | `[PerfectField k]`, `K ι X : Type u`, `[CharP K p] [Algebra.EssFiniteType k K]`, `A.FG`, `IsFractionRing A K`, `[Finite ι]` | X = ∅; one point over perfect k; char k ≠ p (no K, vacuous) | no instance refutes it |
| `MarkedAlgebra`, `.HasResolvingCenter`, `.IsCentred`, `.Centred`, `.depth`, `.parameters`, `.tilt` | 7.1–7.3 | `IsCentred`: `0 < ArchimedeanClass.mk (log (x f))` and `x f ≤ 1` on A | trivial valuation: `mk 0 = ⊤`, centred, depth 0; `tilt x 0 = 0` | agrees; identical to Part V's |
| `ValuationFamily`, `.entries`, `.HasCommonMaxFormulas`, `.HasFiniteCover` | 8.1 | finite cover as `∃ (ι : Type) (_ : Finite ι) (F : ι → CartierFrame k A.A p)` | tilt family on k[t]: frame ((t), 1) | agrees; identical to Part V's |
| `exists_valuationFamily_hasFiniteCover` | 8.3 | `[PerfectField k] [CharP K p] [Algebra.EssFiniteType k K]`, `hSR` | K = A = k perfect, G = M = {1}: trivial family, frame (∅, 1) | true in the instance |
| `ResolvingCentres` | 9.1 | `[PerfectField k]`, `[CharP K p] [Algebra.EssFiniteType k K]` | Part V's `hasResolvingCenter_of_hasFiniteCover` | same hypotheses |
| `gar_of_simultaneousRefinement_of_resolvingCentres` | 9.2 | `[PerfectField k] [CharP k p]`, conclusion `GAR k` | `Resolves` depends on S, M and a only through spans over rings containing A, so the marked algebra's boundary M and the span a agree | agrees |

## Adversarial pass: record

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(a)–(c) | c ∈ k^×; ℤ[t] ⊂ ℚ(t) | v(c) ≤ 0 and v(c⁻¹) ≤ 0 give 0; v(p) = −1 | hold | none |
| 1.2, 1.3 | L = {0}, U = {1/m}; ℤ² lex; O ⊇ k of rank two | ε between; a·ε + b·ε²; x(s) = −ε, x(t) = −ε², same values as Part V §1.3 | hold | none |
| 1.3(b) against Part V §1.3(c) | R = O | x(f) ≤ 0 and f ∉ O give x(f⁻¹) = 0 with f⁻¹ ∈ O, so f ∈ O | the Scope's remark is right | none |
| 1.4 | route step by step; v(s) = 1, v(t) = 1/2 against degree | graded map well defined since u ≤ γ gives v ≤ γ and u < γ gives v < γ; least-degree relation has constant term mapping to 0; r = 1 < 2 | holds; bound needed; with v(s) = 1, v(t − s) = 0 the symbols of s and t coincide and v ≠ u | N04 |
| 1.5 | x² on 𝕍; entry (0, 1) | φ(2) = 4 against 2·φ(1) = 2; (0, −1) underivable | hold | none |
| 2.1 API and uniqueness | f + g of one degree; recursion for g_d; second weight with λ | comp_D(f + g) = f + g ≠ 0 forces W = D; N steps with N·δ_min > W(g) − r; c·t^r·λ(t^(n−r)g) on both sides of the product rule | hold | none |
| 2.2(a)–(c) | J = ∅; χ = a + b√2; χ = a + b; monoid of finitely supported ℝ → ℕ | trivial weight; lead(s + t) = t; s + t homogeneous in no P_d; dimension = continuum, non-strict lemma needed | hold | none |
| 2.3 | k[t], m = {t²} | G = {1, t, t²}; k[t²] ≠ k[t] | holds | none |
| 3.1 | n = 0; k[t]; cusp, p = 2 | C_∅(f) = f^(1/p); C_0(t²) = t ∉ A; t²·t^j ∈ A | hold | none |
| 3.2, 3.3 | (t), (1 + t), p = 2; multiplying an entry by a^p | parities differ; 1 + (1 + t) = t of value −1; factor a^(p·e_i) passes into c_e | hold | none |
| 3.4 | (o), (i), (ii), (iii) rederived; y = (1 + t), (t^(p+1)); x = (1 + t); N = 0 | J_x(z) = J_y(z)·J_x(y); λ ≤ Σv(x) − Σw + b; induction on \|e\|_max with C_(e−1_i)(∂_i f) = e_i·C_e(f); λ = −1, 0, 1; λ(∅, ∅) = 0 | hold | none |
| 3.5, 3.6 | (s + t², t), p = 2; t² + t³ on the cusp | (s + t²) + t² = s of weight 1 < 2; components t², t³; q ∋ t³, ∌ t² | hold | none |
| 4.1 | Taylor shift; contraction on fractions; cutoffs at smaller cost | deg σ_j f ≤ deg f − j; σ_j(f)·b = σ_j(a) − Σ_(r<j) σ_r(f)σ_(j−r)(b); (r − j)c ≤ (r − j)c′ | hold | none |
| 4.2 | δ-bounds; cusp shifts by 1 and t^8 | δ(C_e) ≤ ⌈2/p⌉ + 1 = 2; r = 0: 2p ≤ 2pj; r ≥ 1: 2p²r ≤ 2pj; t^(−4) ∉ A; t^(2+10m) ∈ A | holds | none |
| 4.3, 4.4 | shift of t by t²; shift of 1 + t by t, p = 2; q = 0; b < 0 | −2 + 1 = −1; σ_1 t = t gives 0 > −1; identity motion; order one forces b ≥ 0 | hold | none |
| 4.5 | q = 1, 1 + t, 0; u = t + t², p odd | degree 1; σ_1 t = 1 + t; constant map; σ_1 t = 1/(1 + 2t) ∉ k[t] | statement holds; one Check names no algebra | C02 |
| 4.6, 4.7 | (1, 2) and (1, 1)(1, 1) at p = 2; (a) and (b) rederived | 2 and ⊥; comp of a_u·σ_u f_d is σ_u f_d·comp_(cost(u)−cost(w))(a_u), the same for every d; R·deg w ≥ R·deg u | hold | none |
| 5.1 | Taylor shift with cost c; multiplicativity of the maximum | max(1, c)·deg; composite of the motions in distinct variables is a ring map into K[[T_1, …, T_r]], and the Gauss argument applies where the maximum is attained | holds; the round 1 question on (ii) is answered yes | none |
| 5.2, 5.3 | X = [0, ∞), c(x) = x; frames (t, t), (t, 1) | entry (1, max(1, x)) and (x, x); g contracted at x since jx ≤ j·max(1, x); m(t) = 1 ≠ 2 | hold; 5.3 route is an outline | none |
| 6.1, 6.2 | g = m; L = {t}, g = 2·deg; X = ∅; K = A = k over 𝔽_p(u); one valuation with transcendence defect on k(s, t) | entry; 2 ≠ 1; Z = ∅; no frame; g = the monomial valuation with g(s) = g(t) = −1 is ≥ m on k[s, t] and g(f) is an integer multiple of m(s) | statement not refuted; perfectness needed | none |
| 7.1–7.4 | cusp; M = {1}; −ε·ord_t; W + x at 1 + t; v(t) = 2 | depth ε; 1 against 1 − ε; 2 > 1 at t | hold | none |
| 8.1, 8.4 | tilt family on k[t] | (1 − depth)·deg on K; r_x(f) = −deg f·depth | hold | none |
| 8.2 | steps 1–5; cusp at depth 0 and at −ε·ord_t; a frame on (t^b), b odd | G p-spans A as k = k^p; x(t) = 0; every homogeneous denominator is c·t^a with a ≥ 2 | holds | none |
| 8.3 | steps 1–7 against 4.2–4.7, 5.1–5.3, 1.4, 1.5(a), 7.4 | W(d^(2p)) + c = W(x_i); v ≥ m(x) on A and v = m(x) on G give v ≤ W on A; entries at h = 0 are (0, 0) | holds given SR_k | none |
| 9.1, 9.2 | M = {1}; J = ∅; cusp | S = {1}; trivial weight; I = a | hold given the inputs | none |
| worked example | cusp, p = 2 | depth = −2x(t); mark gap 3x(t) ≤ 2x(t); list {t^a} ⊂ A | holds | none |
| unit, SaturationAndQuantifierElimination §3.5 | L or U empty; (iii) with δ below b/\|e(g)\| | dense without endpoints; \|δ·e(g)\| < b | holds | none |
| unit, LocalFieldsRamificationPartII §5.7 | (a) three bullets; (b) unique sums; graded domains; (c) coarsening; ℤ/2 | least-degree components multiply; f_m·g_n is the only term of least value at χ^(m+n); w(a) < w(b) gives v(a) < v(b); (1 + χ)(1 − χ) = 0 | holds | C03 |
| unit, DerivedDeRhamCohomology §0.27 | (a) empty family; local test; (d) square-zero kernel; (e) k → R agreeing on a p-spanning family; (g) on (s), (s, t), (t²); k[η]/(η²); R = k | reduced iff Frobenius injective; (ĉ + a)^p = ĉ^p; (s) not unique, (s, t) unique, (t²) not onto; (η) p-spans with 1 > 0 members; ∅ p-spans k | holds | none |
| units, DefectOfValuedFields §§2.7, 8.5 | (a) units; (b) count; (c) a/b ↦ a·b^(p−1); (d); k = 𝔽_p(u) | relation of degree δ is a line element times a relation in κ; p^(ρ+τ); (u, t) has 2 > 1 members | hold | none |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | SaturationAndQuantifierElimination §§0.4 and 3.1 | main | yes | Keisler's theorem; `orderedGroup`, `orderedGroupStructure` |
| 1.2 | SaturationAndQuantifierElimination Layer 3 (countable ordered groups in saturated divisible groups) | unit §3.5; id free on main after 3.4 | yes | clauses (i), (iii) |
| 1.3 | LocalFieldsRamificationPartII §5.3 | main | yes | rr + trdeg of residue fields ≤ trdeg |
| 1.4 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7; id free on main after 5.6 | yes | (a) |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | open head 7146d9a | yes | (a), (b) and the closure API |
| 2.1 | ResolutionInPositiveCharacteristicPartV §1.1 | open head | yes | (a)–(c), API |
| 2.2 | ResolutionInPositiveCharacteristic §4.1 | open head 02752b8 | yes | ℕ^J-gradings |
| 2.2 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | graded-domain clause of (b) |
| 3.1 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | (a), (d), API |
| 3.2 | ResolutionInPositiveCharacteristicPartV §2.1 | open head | yes | (c) |
| 3.2 | DefectOfValuedFields §0.3 | main | yes | valuation bases |
| 3.2 | DefectOfValuedFields Layer 2 (valuation p-bases) | unit §2.7; id free on main after 2.6 | yes | the definition |
| 3.3 | DefectOfValuedFields Layer 2 (valuation p-bases) | unit §2.7 | yes | (a) |
| 3.3 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a); C01 |
| 3.3 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | (a) |
| 4.1 | JetSchemesAndArcSpaces §0.2 | main | yes | infinite order as maps into power series |
| 4.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a), (d), (f) |
| 4.5 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a); (d) in a Check |
| 7.1 | ResolutionInPositiveCharacteristicPartV §1.2 | open head | yes | (a), (b) |
| 7.2 | ResolutionInPositiveCharacteristicPartV §1.3 | open head | yes | (a)–(c), the depth-0 criterion |
| 7.3 | ResolutionInPositiveCharacteristicPartV §1.4 | open head | yes | (a)–(c) |
| 7.4 | ResolutionInPositiveCharacteristicPartV §1.4 | open head | yes | (d) |
| 8.1 | ResolutionInPositiveCharacteristicPartV §2.3 | open head | yes | (a), (b) |
| 8.2 | ResolutionInPositiveCharacteristic §3.3 | open head | yes | regular iff formally smooth over perfect k |
| 8.2 | ResolutionInPositiveCharacteristicPartV §1.3 | open head | yes | centre, depth 0 |
| 8.2 | DerivedDeRhamCohomology Layer 0 (p-bases of rings) | unit §0.27 | yes | (a), (f), last clause of (g) |
| 8.3 | LocalFieldsRamificationPartII Layer 5 (graded rings of valuations) | unit §5.7 | yes | (c) for A = K |
| 8.4 | ResolutionInPositiveCharacteristicPartV §2.4 | open head | yes | (a), (b) |
| 9.1 | ResolutionInPositiveCharacteristicPartV §§1.2, 2.3 and 7.4 | open head | yes | §7.4 for perfect k of prime characteristic |
| 9.2 | ResolutionInPositiveCharacteristic §§3.3, 4.1 and 4.2 | open head | yes | `GAR` identical in both files |
| SaturationAndQuantifierElimination 3.5 | SaturationAndQuantifierElimination §§0.1, 0.4 and 3.1 | main | yes | realising finitely satisfiable partial types over countable sets |
| LocalFieldsRamificationPartII 5.7 | LocalFieldsRamificationPartII §5.3 | main | yes | `algebraicIndependent_of_valuation_independent` |
| DerivedDeRhamCohomology 0.27 | DerivedDeRhamCohomology §0.23 | main | yes | p-bases of fields |
| DerivedDeRhamCohomology 0.27 | the section *p-bases of local rings and regularity over a perfect field* of the same layer | open head of ResolutionInPositiveCharacteristicPartV | yes | its (a), (b), (c) are what the unit recalls |
| DefectOfValuedFields 2.7 | DefectOfValuedFields §§0.3 and 2.5 | main | yes | §2.5: the degree criterion for finite p-degree |
| DefectOfValuedFields 2.7 | LocalFieldsRamificationPartII §5.7; DerivedDeRhamCohomology §0.23 | unit; main | yes | lines over the residue field |
| DefectOfValuedFields 8.5 | DefectOfValuedFields §§2.5, 2.7 and 8.1 | main; unit | yes | §8.1: finite generation without transcendence defect |
| DefectOfValuedFields 8.5 | LocalFieldsRamificationPartII §§5.3 and 5.7; DerivedDeRhamCohomology §0.27 | main; units | yes | (c); (f) |

## Checks run

Dependency check: `depcheck: 143 roadmaps, 712 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (pull request 7897 at 7146d9a); ResolutionInPositiveCharacteristic (pull request 7690 at 02752b8)`; `sections: 0 finding(s) against d16eb7115d11`.

## Headline theorems and padding

Headlines: 2.2(b), 8.3 and 9.2. All three are stated (`Weight.exists_of_grading`, `exists_valuationFamily_hasFiniteCover`, `gar_of_simultaneousRefinement_of_resolvingCentres`), and the module docstring says that all are statable. Every other declaration is a definition one of the three mentions, directly or through `GAR`, `SimultaneousRefinement` or `ResolvingCentres`. None follows by one tactic or one library lemma, restates a definition, mirrors a Check or treats a boundary case. No `set_option`, no `lemma`, no sorry'd data, no placeholder.

## Verified sound

- Declarations read: 42, against the recorded elaboration; the 7 declarations of the five unit files against the suppliers' files on main (`IsSaturated`, `orderedGroup`, `orderedGroupStructure`, `IsInseparablyDefectlessField`, `IsWithoutTranscendenceDefect`, `UniqueSums`).
- Targets read: 36 sections, the worked example, the five units; 70 Checks of the README and 18 of the units recomputed.
- Shared declarations: 31 compared with the files of ResolutionInPositiveCharacteristic (12) and ResolutionInPositiveCharacteristicPartV (28) at their open heads; identical text for text except `IsMonomialIdeal` (binders written out, against the first) and `CartierFrame.IsAdapted` (more general here). No fully qualified name is shared.
- Sibling citations checked: 38 rows above; and, outside the `*Needs:*` lines, LocalUniformization §§0.1, 1.2 (main) and 2.6 (open head of ResolutionInPositiveCharacteristic), SchemeAndStackFoundations §4.26 (same head), PadicDifferentialEquationsAndRigidCohomology §RD.0.48, NashBlowups §§5.1–5.3, EnhancedDerivedSheaves §E1.6, ValuationsOfOrderedFields §4.2, DivisorClassesOnSurfacesOverFiniteFields (its Summary states both end goals given named inputs).
- Unit placement: ids 3.5, 5.7, 0.27, 2.7 and 8.5 follow the last units 3.4, 5.6, 0.26, 2.6 and 8.4 on main, and no README of a supplier on main mentions any of them; the unit for LocalFieldsRamificationPartII is a bold label like 5.6. No unit has a record line or a gap.
- Duplication by object: main and the open heads were searched for the graded ring of a valuation, valuation p-bases, p-bases of rings, embeddings into saturated divisible groups, formal motions and Cartier frames; the only other statements are those this README cites (PadicDifferentialEquationsAndRigidCohomology §RD.0.48, ResolutionInPositiveCharacteristicPartV). The pinned Tau Ceti has the Abhyankar inequality (TauCeti/RingTheory/Valuation/Abhyankar.lean) and no graded ring of a valuation; its formal Taylor expansion (TauCeti/RingTheory/Derivation/FormalFlow.lean) is for characteristic zero.
- Pinned declarations opened: `TauCeti.IsPBasis`, `TauCeti.IsPBasis.fintypeBasis`, `TauCeti.IsPBasis.fintypeBasis_apply`, `TauCeti.isPBasis_empty_iff_perfectRing`, `TauCeti.IsPIndependent.ne_zero`, `TauCeti.pMonomial`, `TauCeti.IsPBasis.coordDerivation`, `TauCeti.IsPBasis.kaehlerBasis`, `TauCeti.IsPBasis.derivationEquiv`, `TauCeti.isPBasis_iff_linearIndependent_and_span_D`, `Valuation.centerIdeal`, `Valuation.isPrime_centerIdeal`, `Valuation.gauss`, `Valuation.le_gauss_iff`; Mathlib `Module.Free.exists_linearMap_injective_of_lift_rank_lt`, `Module.Free.exists_linearMap_injective_of_linearIndependent_of_lift_rank_le`, `Real.rank_rat_real`, `HahnSeries.orderTop`, `HahnSeries.leadingCoeff`, `WithZero.log`, `WithZero.exp`, `RingHom.rangeRestrictFieldEquiv`, `Algebra.EssFiniteType`, `UniqueSums`, `LocalSubring.exists_le_valuationSubring`.
- Locators verified: 7. OAI26lib S/Extension.lean: `ExtensionData` (line 53), `Refines` (line 74), `refines_self` (line 80), the perfectness variable (line 160), `exists_refinement` (line 286); Tei03 §2.3 (line 497, printed page 11) and Proposition 3.5 (line 929, printed page 19; its hypotheses, read at lines 888–913, ask only that the valuation ring dominate R and that the rational rank be finite, so the unit's use for R the valuation ring itself is covered).
- Library near-matches: none of the 19 declarations is in the pinned Mathlib or Tau Ceti; the one same-name hit, `IsAlgebraic`, is Mathlib's unrelated predicate.
- Policy: the pull request changes only the package folder, its units and its reports. No machine path, pull-request number, gap or HTML comment in the README, the Lean file or the units.
- Filed text: 11 sections and 4 additions compared; departures: none. Sections 1(a), 2, 3 and 8 are carried as citations of ResolutionInPositiveCharacteristicPartV; section 4 and section 9 carry "k perfect" again (rows `corrected` and `cited` of the round 1 repair, checked against pass a F01 and pass b F01); clause (g) of the addition on p-bases is carried as corrected (pass b F02, checked above); the transcendence-defect clause of the addition on graded rings stands in the unit for DefectOfValuedFields §8.5(a), LocalFieldsRamificationPartII being earlier than DefectOfValuedFields; the routes of 1.4, 4.2–4.4 and 5.2, which the filed text gives as outlines held elsewhere, are complete here and were rederived (table above).

Source independence: 9 passages compared with 2 sources (OAI26lib S/Extension.lean: the module docstring against the opening of Layer 6, the two structures and their docstrings against 6.1, the docstring of the theorem against 6.2 and the docstring of `SimultaneousRefinement`, `refines_self` against the Check; Tei03: §2.3 against the definition in the unit on graded rings, Remark 2.1 against the countability sentence of 1.3, Proposition 3.5 against clause (c), the paragraph before Proposition 3.1 against the Abhyankar sentence), none shared; largest share OAI26lib, 46 of the 47 locator citations of the README; contents compared with OAI26lib through the folders its locators name: independent (Layers 1, 3, 4, 5, 7 and 8 each draw on two or more of its folders, and no folder is one layer). Only S/Extension.lean of OAI26lib could be read.

Research link: 9.2 derives the graded affine statement to which ResolutionInPositiveCharacteristic reduces log resolution over perfect fields of positive characteristic, an input of DivisorClassesOnSurfacesOverFiniteFields, from two statements of OpenAI's formal library (2026); the unit on graded rings states Teissier's (2003) graded ring of a valuation. Rests on the README's Summary, S/Extension.lean and Tei03 §2.3.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines rest on the unrefereed OpenAI collection (github.com/openai/math, lean/OAI, checked from the cached S/Extension.lean), which meets the published-mathematics and importance tests. Field: commutative algebra and valuation theory. Personal mathematics: no author matches the pull request's. Fit: built on Tau Ceti's p-bases and Mathlib valuations.

## Not verifiable

- The locators into OAI26lib other than those into S/Extension.lean (38 of the 39 files named): the texts are not held here. This covers `affine_resolution`, the three declarations named in 9.1, the sentence of the Conventions that the library's value field is a copy of `Hyperreal`, and the outline of 5.3, which was read and not reconstructed.
- Elaboration: no Lean was run in this pass. The signatures were read from the recorded elaboration of `Suggested.lean`; the unit files were read against the suppliers' declarations, and the package's report says each supplier file elaborates with its unit appended.
- The words "tensor geometry and what is built on it" of maintainers' decision 1 against this subject: the repository is the one named; whether these files are built on its tensor geometry was not read.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` uses declaration names of openai/math, lean/OAI (`ExtensionData`, `Refines`, `FormalMotion`, `HasCutoff`, `CartierFrame`); fields and statements are rewritten (compared with S/Extension.lean only). `sources.toml` gives that copy the licence class `author-page`.
- Not tested: OAI26lib has 46 of 47 locator citations; only S/Extension.lean was readable, so wording and arrangement were compared with that file and the folder names alone.
- Ownership: ResolutionInPositiveCharacteristicPartV's Scope gives the statement of simultaneous refinement to Parts III and IV, and ResolutionInPositiveCharacteristicPartVII's Conventions cite formal motions and orthogonal p-monomials as Part III's; this README states them (6.2, 4.1, 3.2), as its filed text does.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "40786c4624c3a51865decf53aabddb0ab1f40372", "job": "RT-ResolutionInPositiveCharacteristicPartII~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
