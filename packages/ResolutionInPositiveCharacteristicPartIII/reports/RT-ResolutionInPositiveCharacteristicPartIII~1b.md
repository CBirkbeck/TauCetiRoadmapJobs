<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45787#issuecomment-8081441876 -->
Red team round 1 pass b (claude) of b190c3e

Verdict: needs_changes

**Source independence:** 9 passages compared with 1 source (the docstrings of the 13 files of OAI26lib opened), none shared; largest share OAI26lib, 25 of 25 source locators; contents compared with OAI26lib's folder layout: independent (each layer draws on several folders, and the order of the layers is forced by the *Needs:* lines of 1.6, 2.3, 3.3, 4.4 and 5.4).

**Research link:** 5.4 is the refinement theorem that OAI26lib (OpenAI, 2026) proves as `exists_refinement` and uses in its graded affine resolution; the README's Summary places it, through ResolutionInPositiveCharacteristicPartII and ResolutionInPositiveCharacteristic, behind the divisor-class and Tate–Shafarevich statements of DivisorClassesOnSurfacesOverFiniteFields. Rests on the README and on the source file read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for openai/math, folder lean/OAI, which carries every headline target (declarations opened at commit 25d68c0; unrefereed). Field: mathematics (valuation theory and resolution of singularities in characteristic p). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The named statement (AC)_k of 4.2 quantifies over every complement of O(R), but the filed statement and the library's declaration are for one fixed complement, so its status is not borne out as written

   A reader of 4.2 is told that (AC)_k "is made for every choice of the complement C of 1.4" and, in the Status line, that it is "proved in the collection's formal development at the declaration above". The two sentences do not fit together. In OAI26lib the scale α_R is one map, chosen once for each R: RingTheory/ValueField/Scale.lean obtains a complement from `exists_isCompl` inside a private existence statement and defines `aboveScale` from its `.choose` (OAI26lib, Scale.lean lines 47–60 and 74 of the file), and `isAbhyankar_of_coarsening` (AlgebraicGeometry/Resolution/Simultaneous/CappedMotion/Abhyankar.lean, lines 89–95 of the file) takes `atScale R` and `aboveScale R` with no complement argument. The filed text has the same form: section 2 of the filed text (board issue 40707) says "fix a complement", and its section 12 is stated for that α_R and β_R. The package's `AbhyankarFromCoarsening` instead binds `∀ (C : Submodule ℝ ℝ*) (hC : IsCompl (bigO R) C)`, which is a stronger proposition than the one the library proves, and `exists_finite_orthogonality_test` and `exists_refinement` take that stronger proposition as their hypothesis. So the filed statement is strengthened, the headline theorems are conditional on more than the filed text makes them conditional on, and ResolutionInPositiveCharacteristicPartVII §7.3, which is to prove (AC)_k along the library, would be asked for more than the library's declaration gives, with nothing in the README saying how to bridge.

   The bridge exists and is short, so the smallest repair keeps the statement and the Lean as they are and adds the derivation to 4.2, with the status corrected to say what the library proves. Let C₀ be one complement of O(R) for which the statement holds (the library's), and C any complement; write α, β for the scales of C and α₀, β₀ for those of C₀. Let v, M, R satisfy the hypotheses for C: β fixes every value of v, and α∘v is Abhyankar. Put v′ = β₀∘v.

   1. Every capped motion for M contracts v′ at its cost, by 4.1(o) and 3.1(b).
   2. β₀ fixes the values of v′, by idempotence (1.4(a)).
   3. α₀∘v′ = α₀∘v by 1.4(c). By 1.4(d) with y = 0, its valuation ring is {f : v(f) ≤ m·R for some m}, which does not mention the complement; so it is the ring of α∘v, and α₀∘v′ is Abhyankar by 1.2(a), n being finite.
   4. The statement for C₀ gives that v′ is Abhyankar.
   5. The values of v lie in C + ℝ·R, a subspace that meets o(R) = ker β₀ in 0: if c + s·R ∈ o(R) ⊆ O(R) then c ∈ C ∩ O(R) = 0 and s·R ∈ o(R) forces s = 0. So β₀ is injective on the value group of v, and v is Abhyankar by 1.2(b).

   I checked the instance that separates the two forms: R = ε, C containing 1 and C₀ containing 1 + ε² (each is outside O(ε), so each lies in some complement; they cannot lie in the same one, their difference being in O(ε)). For the value x = 1: β(1) = 1, while 1 = (1 + ε²) − ε² gives α₀(1) = 1 + ε², s = st(−ε²/ε) = 0 and β₀(1) = 1 + ε² ≠ 1. So a valuation with the value 1 satisfies the hypothesis for C and not for C₀, the library's declaration does not apply to v itself, and steps 1 to 5 are what carry the conclusion: β₀ sends the value 1 to 1 + ε² injectively, and v′ = β₀∘v is the valuation the declaration applies to. The repair, then: in 4.2 add this derivation as a clause ("(AC)_k for one complement of each O(R) implies it for every complement", T1 from 1.2, 1.4, 3.1(b) and 4.1(o), all already on the *Needs:* line except §3.1, which is added), and let the Status line say that the library's declaration proves the form with its one chosen complement, from which the form stated here follows by that clause. The docstring of `AbhyankarFromCoarsening` gets the same sentence. In the report's table of the filed text the row for section 12 then reads `corrected: R01` with both wordings.

**Summary.** One finding (P2), three small corrections and one format note. The finding is in 4.2: the named statement (AC)_k was strengthened at the package stage to quantify over every complement of O(R), while the filed statement and the library's declaration are for one fixed complement, so the status "proved in the collection's formal development at the declaration above" is not borne out for the statement as written. The two forms are equivalent by a four-line argument that this report gives and the README lacks. Everything else read, every line of `README.md`, `Suggested.lean` and the three supplier units, was computed or opened and found sound.

Source independence: 9 passages compared with 1 source (the docstrings of the 13 files of OAI26lib opened), none shared; largest share OAI26lib, 25 of 25 source locators; contents compared with OAI26lib's folder layout: independent (each layer draws on several folders, and the order of the layers is forced by the *Needs:* lines of 1.6, 2.3, 3.3, 4.4 and 5.4).

Research link: 5.4 is the refinement theorem that OAI26lib (OpenAI, 2026) proves as `exists_refinement` and uses in its graded affine resolution; the README's Summary places it, through ResolutionInPositiveCharacteristicPartII and ResolutionInPositiveCharacteristic, behind the divisor-class and Tate–Shafarevich statements of DivisorClassesOnSurfacesOverFiniteFields. Rests on the README and on the source file read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for openai/math, folder lean/OAI, which carries every headline target (declarations opened at commit 25d68c0; unrefereed). Field: mathematics (valuation theory and resolution of singularities in characteristic p). No cited author matches the pull request's author.

## C01 — The unit DefectOfValuedFields §8.5 does not say how it stands to §2.5 and §8.2 of its own roadmap, which already carry half of it in greater generality

A reader of DefectOfValuedFields who reaches the new §8.5 finds a notion defined only for function fields over a trivially valued perfect field, although the notion and half of clause (b) are general and already supported there. For any valued field K of characteristic p with [K : K^p] finite, K has a valuation p-basis exactly when [K : K^p] = (Γ_K : pΓ_K)·[κ_K : κ_K^p]: one direction is §0.3 (a valuation basis gives n = e·f), and for the other, e·f finite gives x_i with values a basis of Γ_K/pΓ_K and units y_j whose residues form a p-basis of κ_K, whose p-monomials are e·f = [K : K^p] valuation-independent elements. By §2.5 on main that equality says that K is inseparably defectless. So "⇐" of (b) is the inseparable form of the generalized stability theorem of §8.2 over the trivially valued perfect k, and (a) is the inequality whose equality case §2.5 states. The unit is true as written and its direct route is complete; this is no finding. It would read as part of the supplier if its opening defined a valuation p-basis for every valued field of characteristic p (its Lean definition `IsValuationPBasis` already does), and one sentence said: for [K : K^p] finite, a valuation p-basis exists exactly when K is inseparably defectless (§§0.3, 2.5), so that (b) says that a function field over a trivially valued perfect field is inseparably defectless exactly when it is without transcendence defect, the "if" being also §8.2.

## C02 — In the Check "The rescaling is needed" of 3.2, the expansion of τ(t) ends in "− …" although the next term is positive

The Check writes τ(t) = t − T/t + T²/t³ − … in characteristic 3. The coefficient of u³ in (1 + u)^(1/2) is 1/16, which is 1 modulo 3 (and (1 + u)^(1/2) = (1 − u + u²)(1 + u³)(1 + u⁹)⋯ in characteristic 3), so the next term is +T³/t⁵. Nothing after it depends on that sign: τ(t³) = τ(t)³ = t³ − T³/t³ + …, τ_3(t³) = −t^(−3) and q³·τ_3(t³) = −t^(33) are right as printed. Write "+ …".

## C03 — ResolutionInPositiveCharacteristicPartII's accepted design describes the direction of supply opposite to this README

*Downstream consumers* says that ResolutionInPositiveCharacteristicPartII "states special cases of seven statements here", with routes and statuses given here, and *Scope and ownership* lists formal motions, orbit valuations, the log-volume calculus, extension data and the refinement theorem as owned here. The design of ResolutionInPositiveCharacteristicPartII on the board (its Scope section) lists the same objects under "This roadmap owns" and says that this roadmap "uses these statements at the generality stated here", naming the realisation of valuation rings, agreement on independent symbols, log volume, shifts, contraction by shifts, orbit valuations and frames carried back. This roadmap is the earlier of the two in the merge order and cites nothing of the other, so it is the owner and nothing changes in its mathematics. The sentence in *Downstream consumers* is a statement about another text that that text does not yet bear out: either word it as what that roadmap is to do ("is to cite", or name only that it takes 5.4 as its first named input, which its design does say), or leave it and expect the package of ResolutionInPositiveCharacteristicPartII to follow.

## N01 — Two of the three supplier ids are taken by other additions as well

DerivedDeRhamCohomology §0.27 is also the id of the section on p-bases of local rings that ResolutionInPositiveCharacteristicPartV adds (at the head of its open pull request), and LocalFieldsRamificationPartII §5.7 is also the id of the section "Overrings and convex subgroups" that ValuationsOfOrderedFields adds. The second to merge renumbers its addition and its citations. The README cites these two units by id in prose in some twenty places (the Conventions, 1.2, 2.4, 3.2, 3.5, 3.6, 4.1, Scope, the contracts) and by layer and title on the *Needs:* lines; after a renumbering the prose ids must follow.

## Declarations of Suggested.lean

31 declarations read (the two unnamed instances and the structure fields included). Context: no file-level `variable` reaches a theorem; the sections `PBases`, `Frames`, `Motions`, `Capped`, `Refinement` carry `{k K} [Field k] [Field K] [Algebra k K]` (or `{K} [Field K]`), all of which every definition there mentions.

| Declaration | README | Binders compared | Result |
|---|---|---|---|
| `value` | 1.1 | `Valuation R Γᵐ⁰`, `WithZero.log`; log 0 = 0 is the README's "0 otherwise" | agrees |
| `IsPL` | 1.5 | six constructors: 0, P, sum, max, ℚ-multiple, agreement on s | agrees |
| `valueFunctions` | 1.5 | range of f ↦ (v ↦ value v f) | agrees with OAI26lib `valuationFunctions` |
| `exists_ultralimit` | 1.6 | `[Algebra.EssFiniteType k K]`, any I, `Ultrafilter I`, s = univ | agrees; true (below) |
| `HasIndependentSymbols`, `symbolTrdeg`, `IsAbhyankar` | 1.2(d) | `v (x i) ≠ 0`; every nonzero P and α in its support; supremum in `ℕ∞`; `Cardinal.toENat (Algebra.trdeg k B)` | agrees; criterion recomputed (below) |
| `pSum`, `HasOrthogonalPMonomials` | 2.1 | exponents `Fin N → Fin p` | agrees |
| `cartierCoeff` | 2.1 | `TauCeti.IsPBasis.fintypeBasis` is a basis over `(frobenius K p).fieldRange` indexed by `Fin N → Fin p` (opened at the pin); p-th root by `rangeRestrictFieldEquiv.symm` | agrees |
| `isAbhyankar_iff_exists_orthogonal_pBasis` | 2.3(ii′) | `[Fact p.Prime] [CharP K p] [PerfectField k]`, `[Algebra.FiniteType k A] [IsFractionRing A K]`, any `Γ₀`, `hv` | agrees |
| `CartierFrame`, `.IsOrthogonal`, `.IsAdapted` | 2.2 | `(r : Cardinal) = Algebra.trdeg k K` (no frame at infinite trdeg, as 2.2 says); d ∈ A, d ≠ 0 | agrees |
| `FormalMotion`, `.coeffMap`, `.Contracts`, `.IsAlgebraic`, `.HasCutoff` | 3.1 | compared field by field with OAI26lib FormalMotion/Basic.lean and Cutoff.lean | agrees with both |
| `CappedMotion` | 4.1 | s = {v trivial on k}, m = id, L = univ; marks bound | agrees with OAI26lib CappedMotion/Basic.lean |
| `Algebra ℝ ℝ*`, `PosSMulMono ℝ ℝ*` | 1.4 | pinned Mathlib declares only `Field`, `LinearOrder`, `IsStrictOrderedRing` on `ℝ*` (Mathlib/Analysis/Real/Hyperreal.lean) | needed, no clash found |
| `bigO`, `aboveScale`, `scaleCoefficient`, `atScale` | 1.4 | `projectionOnto C (bigO R) hC.symm` is the projection onto C along O(R) (Mathlib/LinearAlgebra/Projection.lean); `ArchimedeanClass.stdPart` | agrees |
| `AbhyankarFromCoarsening` | 4.2 | `K : Type u` in the universe of k; `∀ C hC` | agrees with the README; R01 |
| `exists_finite_orthogonality_test` | 4.4 | `k K : Type u`, hAC, perfect, char p, A, M finite | agrees |
| `TropicalBound`, `entries` | 1.5 | eight constructors against ResolutionInPositiveCharacteristicPartV §2.2 | agrees |
| `ExtensionData`, `.Refines` | 5.3 | compared field by field with OAI26lib Extension.lean (lines 53–78 of the file) | agrees |
| `exists_refinement` | 5.4 | `k K ι X : Type u`, `[Finite ι]`, `[Algebra.EssFiniteType k K]` | agrees with README and with OAI26lib `exists_refinement` up to the hypothesis hAC |

Headline theorems of the README: 1.6, 2.3(ii′), 4.4, 5.4. All four are stated; none goes through a stand-in. No declaration is padding: every definition is used by one of the four statements or by `AbhyankarFromCoarsening`, none follows in one tactic, and there is no `example`, `#check`, `set_option` or sorry'd data.

## Adversarial pass

The line is K = k(t), k perfect of characteristic p, unless stated.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions, costs | Taylor shift, f = t^a; shift by t | −a + j + j·c ≤ −a iff c ≤ −1; −1 + c ≤ −1 iff c ≤ 0 | true | none |
| 1.1 Check, coarsening | lexicographic v on k(s, t), first projection w | w(1/t) = 0, v(1/t) = (0, 1) > 0 | true | none |
| 1.2(d) | P = Q_γ a homogeneous part; x = ∅; x = (0) | Q_γ(sym x) = 0 iff v(Q_γ(x)) < γ; r = 0: v(1) ≤ v(c); (0) passes the inequality and is excluded by v(x_i) ≠ −∞ | true both ways | none |
| 1.4(a)–(d) | R = 0; R = ε; x with α(x) > 0, = 0 | α_0 = β_0 = id; β(R) = 0 + 1·R; α(x) > 0 gives x > m·R; x ∈ O(R) gives β(x) = st(x/R)·R | true for every complement | none |
| 1.4 Check, convexity | projection along ℝ(1 + ε) | 1 = (1 + ε) − ε ↦ −ε < 0 | true | none |
| 1.5(a) | φ = 2·id; φ = α_R (not injective) | value_(φ∘v) = φ(value_v); ℚ-linear and monotone | true | none |
| 1.6 | principal U; v_i = −ord_t/(i + 1); a = −b | O_w = O is all the proof uses; r/t with r < 0 gives x^r, x ≠ 0 | true | none |
| 2.1 Checks | p = 2 and odd p, g = −ord_(t−1) | (−1)^p·t + 1 = 1 − t in both; g = −1 < 0 | true | none |
| 2.2 Check, k[t², t³], p = 3 | m = 0, 2, 3, 4, 5, 6, 7 | (e, j) = (0,0), (1,0), (0,1), (2,0), (1,1), (0,2), (2,1); j ≥ 0 always; m = 1 would give j = −1 and is not in A | true | none |
| 2.4(i)–(iii) | b = 0; N = 1; the three Checks | λ ≤ Σv(x) − Σw + b; λ = 0, 1, 0 | true | none |
| 3.2 Check | (1 + u)^(1/2) mod 3 to order 3 | 1 − u + u² + u³; τ_3(t³) = −t^(−3); 36 − 3 = 33 | true but for the sign of the elided term | C02 |
| 3.3(iii) | N shifts | Σm(d_i) ≥ Σm(x_i) − Σc_i − N·b | true | none |
| 3.4 Check, orbit on the line | c ≥ −1; c < −1; c = 0, f = t + t² | −i + j(1 + c) ≤ i·c for j ≤ i; ≤ −i; μ(f) = 0 > −1 | true | none |
| Layer 3 Examples | shift contracts μ at c | (i − j)·w + j·c ≤ i·w iff c ≤ w = max(c, −1) | true | none |
| 3.5(ii) | M = ∅, N = {t}, c = −1 | −1 ≤ 0 − 1; h = 1 | true | none |
| 3.6(i) | valuations not trivial on F; ψ with kernel | the Horner step needs only ν_0 = ν_r on F, which a and 1/a give; evaluation at 0 gives r = 1 > 0 | true; the kernel hypothesis is needed | none |
| 3.6(ii) | s a non-zero-divisor with u(s) = −∞ | impossible: s is a unit of B | true | none |
| 4.2 | R = ε, C ∋ 1, C₀ ∋ 1 + ε², value 1 | β(1) = 1; β₀(1) = 1 + ε² ≠ 1; (C + ℝ·R) ∩ o(R) = 0 | the hypothesis depends on the complement; the form for all complements follows from the form for one by five steps | R01 |
| 4.3(i) | v(s) = −ε, v(t) = −ε² | dims 1 and 2; R = ε²; kernel of α on W is ℚ·ε² | true | none |
| 4.4 | trivial valuation; A = k[t], v = −ord_(t−a) | a PL cost vanishes at the trivial valuation, so every cap contracts it, and every p-basis is orthogonal for it; ord_(t−a)(y) prime to p for finitely many a | consistent | none |
| 5.4 | X = ∅; n = 0; r = 0 | Z = ∅; (∅, 1); h(M) ≤ n | true | none |
| LocalFieldsRamificationPartII §5.7(d) | lexicographic rank two and its projection | 2 = 2 + 0 ≤ 1 + 1 | true | none |
| §5.7(e) | u trivial, t = γ < 1; f = 0 | γ^(j₀); empty supremum is 0 | true | none |
| DerivedDeRhamCohomology §0.27(b) | I² = 0; I = ⊤ | (a + i)^p = a^p + i^p with i^p ∈ I² ; I = ⊤ forces B = 0, excluded by characteristic p | true | none |
| DefectOfValuedFields §8.5(b) | t-adic; f(φ, t); k = 𝔽_p(s) | p = p·1; p < p²; one element at n = 0 | true | C01 |

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LocalFieldsRamificationPartII Layer 5 (its section on the graded ring of a valuation and Gauss valuations) | the unit §5.7 of this package | yes: (a)–(d) | id shared, N01 |
| 1.2 | DefectOfValuedFields §8.1 | main | yes: "without transcendence defect" | |
| 1.3 | ResolutionInPositiveCharacteristicPartV §1.3 | head of its open pull request | yes: clause (c), both conditions | |
| 1.5 | ResolutionInPositiveCharacteristicPartV §2.2 | same head | yes: the relation, (a), (b), the closures of the API | |
| 2.1 | DerivedDeRhamCohomology §0.23 | main | yes | |
| 2.1, 2.2, 2.3, 2.4, 4.1, 4.4, 5.2 | ResolutionInPositiveCharacteristicPartV §2.1 | same head | yes: C_e, clause (a), frames, orthogonality, adapted pairs, clause (c), the API bullet on denominators | frames read for every subalgebra, as 2.2 says |
| 2.3 | DefectOfValuedFields Layer 8 (its section on valuation p-bases of function fields over a perfect field) | the unit §8.5 of this package | yes: (b), (c) | C01 |
| 2.3 | DefectOfValuedFields §8.1 | main | yes | |
| 2.4, 3.2, 4.1 | DerivedDeRhamCohomology Layer 0 (its section on p-bases of fields: Jacobians, Hasse–Schmidt lifts and transcendence bases) | the unit §0.27 of this package | yes: (a); (b), (c); (c) | id shared, N01 |
| 3.1 | JetSchemesAndArcSpaces §0.2 | main | yes: infinite-order Hasse–Schmidt derivations as maps into B⟦u⟧ | |
| 3.4, 5.1, 5.3 | ResolutionInPositiveCharacteristicPartV §2.2 | same head | yes | |
| 3.5, 3.6, 4.1 | LocalFieldsRamificationPartII Layer 5 (the same section) | the unit §5.7 | yes: (a), (b); (e) in 4.1 | |
| 5.4 | ResolutionInPositiveCharacteristicPartV §§2.1 and 2.2 | same head | yes | |
| unit §5.7 | LocalFieldsRamificationPartII §5.1, §5.3 | main | yes: composites and residue valuations; the Abhyankar inequality | |
| unit §5.7 | ClassicalAdicEtaleCohomology §5.3 | main | yes: the Gauss valuation at weight 1 | |
| unit §0.27 | DerivedDeRhamCohomology §0.23 | main | yes | |
| unit §8.5 | DefectOfValuedFields §§0.3, 1.1, 8.1 | main | yes: n = e·f from a valuation basis; the fundamental inequality; Γ_F/Γ_K and κ_F/κ_K finitely generated | |
| unit §8.5 | LocalFieldsRamificationPartII §5.3 | main | yes | |
| unit §8.5 | DerivedDeRhamCohomology §0.23 and Layer 0 (the section on Jacobians, lifts and transcendence bases) | main; the unit §0.27 | yes: clause (c) | |

The comparisons (LocalFieldsRamificationPartII §§5.1–5.2, ValuationsOfOrderedFields §2.3(b), SaturationAndQuantifierElimination §§0.4 and 3.2, AdicSpaces §1.2, DefectOfValuedFields §0.3, PadicDifferentialEquationsAndRigidCohomology §RD.0.48, LocalUniformization §0.2) were each opened; each section exists under that id and states what the README says of it. None is on a *Needs:* line.

## Dependency check

```
depcheck: 140 roadmaps, 695 edges, 0 problem(s)
```

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a)
sections: 0 finding(s) against f810aee44b56 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Verified sound

- Read: all 1118 lines of the README, all 462 lines of `Suggested.lean`, the three units and their three Lean files, `additions.json`, the filed text whole.
- Declarations read: 31 of `Suggested.lean` and 7 of the units (`exists_gaussValuation_weight`, three for §0.27, `IsValuationPBasis`, `exists_isValuationPBasis_iff`; each true as typed, the boundary cases f = 0, I = ⊤ and n = 0 computed above).
- Targets read: all 24 numbered sections, every clause; the rows of the adversarial table carry the computed values.
- Checks tested: the 62 Checks and the 5 Examples paragraphs recomputed; all hold (C02 is a sign in an elided term); none is vacuous, and the negative controls (the min convention, x = (0), projection along a non-convex line, the kernel hypothesis of 3.6(i), the contraction hypothesis of 4.2, perfectness at n = 0) each fail where they say.
- Locators verified: 13 files of OAI26lib opened at commit 25d68c0 (Extension, CappedMotion/Basic, CappedMotion/Abhyankar, CappedMotion/Orthogonality, FormalMotion/Basic, FormalMotion/Cutoff, CartierFrame/Basic, FieldValues, SymbolHeight, Costs, LogValuation/Abhyankar, LogValuation/Chain, ValueField/Scale); the declaration names the README gives for these files are there and state what the sections say, with the one difference of R01. The other files the README names (25 source lines in all) were not opened.
- Library names: every Mathlib and Tau Ceti name of the contracts opened at the pins (among them `Valuation.IsTrivialOn`, `FiniteArchimedeanClass.closedBall` and `ball`, `ArchimedeanClass.stdPart`, `Submodule.projectionOnto`, `Submodule.exists_isCompl`, `Hyperreal.coeRingHom`, `Hyperreal.archimedeanClassMk_epsilon_pos`, `Algebra.FiniteType.isNoetherianRing`, `TauCeti.IsPBasis`, `TauCeti.IsPBasis.fintypeBasis`, `TauCeti.IsPBasis.derivationEquiv`, `TauCeti.isPBasis_iff_linearIndependent_and_span_D`); no target of the roadmap is proved at the pins.
- Sibling citations checked: 19 rows above and 7 comparisons.
- Units: each is at the end of its layer in the form of the last unit there (a bold label after `**5.6**`, headings after `### 0.26` and `### 8.4`), carries no record line and no source, and derives from the sections on its needs line; none is stated already on main, at the open heads or at the pins (the section that ResolutionInPositiveCharacteristicPartV adds to DerivedDeRhamCohomology shares the square-zero lifting step in its route and states none of the three clauses of §0.27).
- Ownership: Cartier frames, tropical bound pairs and domination are cited from ResolutionInPositiveCharacteristicPartV; no declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap (the namespace differs from that roadmap's for `pSum`, `cartierCoeff`, `CartierFrame`, `TropicalBound`). The one overlap with open work is C03.
- Policy: the pull request changes only the package folder; no `lemma`, no `set_option`, no pull-request number, no process narrative, no machine path in the README, the Lean file or the units.
- Filed text: 18 sections and the preamble compared; departures: R01 (section 12, strengthened; made at the package stage). The route of section 1 through ResolutionInPositiveCharacteristicPartV §1.3 in place of the addition to SaturationAndQuantifierElimination was settled by a finding of the design rounds and is not raised again.

## Not verifiable

- The steps "taken by statement" in 3.2, 3.4(ii), 4.1(i), 5.1(i) and 5.2 (the rescaling, the multiplicativity of the orbit maximum, the seed and recurrence, windows and stabilisation, the determinant expansion): the files Rescaling, Orbit, FiniteTests, OrbitCutoff and OrbitTransfer were not opened, and nothing of the library was built.
- That `isAbhyankar_of_coarsening` is a closed term in the import closure of the library's affine resolution theorem: the import graph was not traversed.
- The claims about ResolutionInPositiveCharacteristicPartIV and PartVII rest on their designs on the board, which are not yet packages.

## Source issues

- none

## For the human reviewers

- **Decision coverage.** Decision 1 describes the OpenAI collection as "tensor geometry and what is built on it"; the headline declarations here lie under its resolution and ring-theory folders. I applied the decision by the source, as the design rounds did.
- **Licence.** `Suggested.lean` follows openai/math, folder lean/OAI/AlgebraicGeometry/Resolution/Simultaneous (Extension.lean, FormalMotion/Cutoff.lean, CappedMotion/Basic.lean), in declaration names, field order and statements; the filed text gives Apache-2.0 with an unfilled copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "b190c3ea0209137db41ff99521da87c14a15e0fe", "job": "RT-ResolutionInPositiveCharacteristicPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
