# Review of LinearityOfBraidAndArtinGroups (pull request #7219 at df0b47e)
**Verdict:** needs changes

**Summary.** The mathematics holds wherever I computed it: Paris's recursion for `T i β`, the braid relations in types A₂–A₆, D₄, D₅ and E₆, the agreement with Krammer's formulas, Lemma 3.2 for `Δ`, Bigelow's kernel element under Tau Ceti's Burau convention, the PSL(2, ℤ) argument on three strands, and the closed-set action and its equivariance in A₂, A₃ and D₄. There is one finding. `Suggested.lean` replaces the faithfulness headline of the Lawrence–Krammer representation with an existence statement that forgets which representation is meant. In type A the actual headline can be stated at the pins with one explicit matrix definition. There are also four small corrections and two format notes. Nothing is left for a human to decide.

## R01 (P2) — `Suggested.lean` states the faithfulness headline only through an existence statement, though in type A it can be stated as written

The README's second headline (lines 21–24, and the corollary of 4.4 at lines 538–539) says that a particular representation is injective under a positive evaluation. In type A that representation is `σ_k ↦` Krammer's matrices of 2.3. The acceptance test (`exists_injective_braidGroup_of_hasPositiveEvaluation`, lines 71–76) only asks for *some* injective homomorphism `TauCeti.BraidGroup n →* GL (Fin (n * (n - 1) / 2)) R`. It never mentions the matrices of 2.3, so it neither checks that they define a representation nor that this representation is faithful. The module docstring (lines 14–16) records the choice but does not claim the headline is unstatable, and it is statable. The representation is data whose construction is a theorem, so it cannot be a `def`. It can still be pinned by its values on generators, which determine it.

I wrote this in a scratch copy against the pinned Mathlib and Tau Ceti, with `krammerMatrix n q t k` a ten-line `if`-chain over the seven cases of 2.3 on the index type `{p : Fin n × Fin n // p.1 < p.2}`. I checked its entries against Krammer's formulas for `n ≤ 6`. It elaborates with only the `sorry` warning:

```lean
theorem krammer_faithful (n : ℕ) {R : Type*} [CommRing R] (q t : Rˣ)
    (h : HasPositiveEvaluation q t) :
    ∃ ρ : TauCeti.BraidGroup n →* GL {p : Fin n × Fin n // p.1 < p.2} R,
      (∀ k : Fin (n - 1), ((ρ (TauCeti.BraidGroup.sigma k) : GL _ R) : Matrix _ _ R) =
        krammerMatrix n (q : R) (t : R) k) ∧ Function.Injective ρ
```

The smallest repair has three parts:

- Add `krammerMatrix`, which has a real body.
- State the existence of `ρ` with these generator values for all units `q`, `t` (2.2 Relations and 2.3).
- State the injectivity of that `ρ` under `HasPositiveEvaluation q t` (4.4).

The present existence statement can stay as a corollary. The general simply laced statement can stay in the README, with one sentence in the docstring saying why it is not stated: positive roots and the polynomials `T i β` have no carrier at the pins.

## C01 — Two of the Layer 1 declarations in `Suggested.lean` ask an implementer for nothing beyond the library and the README

`generalLinearGroup_map_injective` (line 29) closes with the single term `Units.map_injective (Matrix.map_injective hf)`, from `Mathlib/Algebra/Group/Units/Hom.lean` and `Mathlib/LinearAlgebra/Matrix/Defs.lean`; I checked this on a scratch copy. `not_hasPositiveEvaluation_of_finite` (line 50) is the README's non-example from 1.2.

Neither is a headline. If they are kept as sanity checks on `HasPositiveEvaluation`, which is a reasonable use for the second one, they should be marked as such. Otherwise they belong in the README as Checks. The supplier contract's sentence "§1.1 supplies it" (line 709) could name the two Mathlib lemmas instead.

`hasPositiveEvaluation_real` states only `q = 1 / 2`, while 1.2 states every `0 < q < 1` with `t` transcendental over `ℚ(q)`. Its docstring could say that it is the instance used in 5.2 and 5.3.

## C02 — "The strand inclusion is injective by GarsideTheory §6.1" needs an identification that nobody states

In 3.3, line 393, GarsideTheory §6.1 gives the injectivity of `A(M.restrict T) →* A(M)`. `TauCeti.BraidGroup.strandIncl` is defined on `ArtinGroup (CoxeterMatrix.A n)`, a different matrix from `(CoxeterMatrix.A (n + 1)).restrict T`, and neither roadmap identifies the two maps.

The README already contains a shorter route. By the strand-inclusion statement of 2.3, the image of the included element under `lawrenceKrammerBraid n` preserves the span of the `x_(i,j)` with `j ≤ 5`, and acts there as its image under `lawrenceKrammerBraid 5`, which the previous bullet shows is not the identity. Either cite that, or add the sentence that identifies `strandIncl` with the parabolic inclusion.

## C03 — The scope paragraph places the Burau–Alexander polynomial in the wrong section of GeometricTopology

Lines 676–678 say that GeometricTopology §4.5.1 owns Squier's form, and that "the Alexander polynomial through the Burau representation is also there". On main, `TauCeti.MarkovBraid.burauAlexander` is treated in GeometricTopology §4.4 (The Alexander module and the Alexander polynomial), not in §4.5.1. The sentence should name §4.4.

## C04 — The module docstring does not name the Garside normal-form headline as unstated

The third headline of the overview (lines 25–27, 5.1) is absent from `Suggested.lean`, and the docstring (lines 8–17) does not say why. The pins have no `inf` or `sup` for braids: Tau Ceti has no Garside material, and GarsideTheory is a roadmap. Say so in the docstring.

Once R01 is repaired, the theorem could also be stated with `inf` and `sup` defined through the positive submonoid generated by the `sigma i`. That choice is the author's.

## N01 — README and `Suggested.lean` share no names

The README writes `lawrenceKrammer`, `lawrenceKrammerBraid` and `bigelow` in code font as if they were declarations (2.2, 2.3, 3.3). None is declared in `Suggested.lean`. Conversely, none of the eleven declarations of `Suggested.lean` is named in the README. Mark the README names as proposed names, and name each Lean declaration at its target.

## N02 — Two reference entries are incomplete or unused

5.3 (line 629) attributes the final theorem to "(Krammer; Bigelow)" without locators. The locators are Krammer, Theorem 4.6, and Bigelow 2001, Theorem 1.1; the reference entry for Bigelow 2001 (line 775) also lacks its arXiv id, math/0005038. The entry for Paris's survey (lines 796–799) lists locators that the body never cites.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 GL map injective | reduction `ℤ → ZMod 2` on `GL (Fin 1)`; injective `f` | `-1 ↦ 1`; closes by `Units.map_injective (Matrix.map_injective hf)` | holds | C01 |
| 1.2 positive evaluations | `(ℚ, 1/2, 2)`, `(ℚ, 1/2, 4)`, `(ℝ, 1/2, liouvilleNumber 3)`, finite `R`, zero ring | `2·(1/2) = 1` in `R₀`, so `ev t = 0` is impossible; `ev(t² − 2t + q) = 1/2`; `t^k = 1` gives `0 = 1` | holds | none |
| 2.1 positive roots | A₂–A₆, D₄, D₅, E₆; `M 0 1 = 4` | `|Φ⁺|` = 3, 6, 10, 15, 21, 12, 20, 36; Gram entry for 4 is 0 (`Integral.lean`); orbit of 4 vectors versus 8 roots | holds | none |
| 2.2 recursion and relations | every choice of `j` in A₂–A₆, D₄, D₅, E₆ | `T` independent of `j`; all braid relations of `ψ`, `φ` hold; A₂ columns `(tq²,0,0)`, `(0,1−q,1)`, `(tq²(q−1),q,0)`; D₄: `T c β = q²(q−1)²` | holds | none |
| 2.3 Krammer's formulas | `n = 2…6`, every `k` and `(i,j)` | Paris's `ψ` in the basis `q^(−j)e` equals Krammer §3; `T` claims hold; `Δ x_(n+1−j,n+1−i) = tq^(i+j−1)x_ij`; `Δ² = t²q^(2n)` | holds | none |
| 2.3 checks | `n = 3` columns of `σ₁`, `σ₂`; strand inclusion for `n ≤ 5` | columns as printed; `det σ₁ = −tq³`; restriction equals the matrices for `n` | holds | none |
| 3.1 strand inclusion | `n = 2`; the last-row argument | `(1,1)ᵀ` and `(1,t)` fixed, determinant `−t`; `t^(n+1)·r = 0` forces `r = 0` | holds | none |
| 3.2 three strands | `t = −1` quotient; conjugation by `P`, `D` | `S₀S₁S₀ = S₁S₀S₁ = [[1,−2],[1,−1]]`; `a² = b³ = −I`; images `[[0,1],[−1,0]] = −S` and `[[1,1],[−1,0]] = R⁻¹`; `Δ₃⁴ ↦ I` | holds | none |
| 3.3 Bigelow's element | Tau Ceti `burau` over `ℤ[t^±]` on 5 and 6 strands; LK₅ at `q = 1/2`, `t = 3` | `u`, `v` matrices commute; commutator ↦ `I`; six-strand word ↦ `I`; LK₅(commutator) ≠ `I` (100 entries differ); 10, 16, 21, 40, 122, 118 and 44 letters | holds | C02 |
| 4.1 Krammer's criterion | one generator; trivial `ρ`; one-point `U` | `σ•C₁ = {1} ⊆ C_s`, `σ•C_s ⊆ C_s`; both negative checks satisfy the other hypotheses and `ρ` is not injective | holds | none |
| 4.2 action on subsets | A₂, A₃, D₄; every subset; random positive vectors at `q₀ = 1/2` | zero set of `φ₀ i v` equals `σ i ∗ A` in every sample; `∗` satisfies the braid relations on 8, 64 and 4096 subsets | holds | none |
| 4.3 closed sets | A₂ (7 closed), A₃ (40), D₄ (888) | stability, and `C(σ i ∗ A) = L(σ i κ(C A))` for every closed `A` and every `i`; A₃: `σ₂ ∗ A = {(2,3),(1,4)}` is closed and not an inversion set | holds | none |
| 4.4 faithfulness | one generator; `(ℚ, 1/2, 4)` | `C 1 = ℝ>0`, `C s = {0}`; `tq² = 1` with `1/4 ∈ R₀`, so no positive evaluation | holds | none |
| 5.1 exponents of `t` | B₃: `σ₁`, `σ₁⁻¹`, `σ₁σ₂`, `σ₁σ₂²`, `σ₁²`, `Δ`, `σ₁σ₂⁻¹`, `σ₂σ₁²σ₂`; B₄: three braids | exponent ranges (0,1), (−1,0), (0,1), (0,2), (0,2), (1,1), (−1,1), (0,2), (0,1), (0,1), (−1,1) all equal `(inf, sup)`; Lemma 3.1 holds for `n = 3, 4, 5` | holds | none |
| 5.2 spherical types | `B` empty; B₂ → A₃; every listed type | ranks n(n+1)/2, n(n−1), 36, 63, 120, n(2n−1), 36, 30, 120, m(m−1)/2 equal the target root counts | holds | none |
| 5.3 braid groups | `n ≤ 1`, 2, 3, 5 | `d` = 0, 1, 3, 10; `σ₁ ↦ t/4`; `Δ₃² ↦ t²/64` | holds | none |
| headline: faithfulness (Lean) | the existence statement against 4.4 | forgets the matrices; the pinned-generator form elaborates in scratch | weaker than the headline | R01 |
| headline: Burau (Lean) | `burau_injective_of_le_three`, `not_injective_burau` | `t = T 1` over `ℤ[t^±]`, `n ≤ 3`; every ring and unit for `n ≥ 5`, zero ring included | match 3.2 and 3.3 | none |
| headline: linearity (Lean) | `exists_injective_artinGroup_real` and `_complex`, `exists_injective_braidGroup_real` and `_complex` | `[Finite M.Group]` is spherical type; rank `n(n−1)/2`; `n = 0`: both sides trivial | match 5.2 and 5.3 | none |
| headline: Garside normal form | Lean | absent; no `inf` or `sup` at the pins | not statable as is | C04 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.1 | GarsideTheory §5.1 | this pull request | yes: `κ`, `lg`, weak order | |
| 2.1 | RootSystems §1.1 | main | yes: roots as the orbit | |
| 2.1 | RootSystems §1.2 | main | yes: `geometric_sign_criterion` | |
| 2.1 | RootSystems §1.4 | main | yes: `integral_geometric_realization` | |
| 2.2 | GarsideTheory §5.1 | this pull request | yes: universal property of `A⁺(M)` | |
| 2.3 | GarsideTheory §6.3 | this pull request | yes: `Δ_n` | |
| 3.2 | GarsideTheory §6.3 | this pull request | yes: centre `⟨Δ₃²⟩` | |
| 3.2 | NoncongruenceModularForms §0.3 | main | yes: ping-pong injectivity for `⟨S̄⟩`, `⟨R̄⟩` | generator of order 3 used up to inversion |
| 3.3 | GarsideTheory §6.1 | this pull request | parabolic injectivity yes; identification with `strandIncl` no | C02 |
| 4.1 | GarsideTheory §5.1 | this pull request | yes: `A⁺(M)`, `κ`, `lg` | |
| 4.1 | GarsideTheory §5.2 | this pull request | yes: cancellation | |
| 4.1 | GarsideTheory §5.3 | this pull request | yes: `L`, its product rule, `L x = 1` iff `x = 1` | |
| 4.1 | GarsideTheory §6.1 | this pull request | yes: group of fractions | |
| 4.2 | GarsideTheory §5.1 | this pull request | yes | |
| 4.3 | GarsideTheory §5.3 | this pull request | yes: lemma on greatest elements | |
| 4.4 | GarsideTheory §6.1 | this pull request | yes: group of fractions | |
| 5.1 | GarsideTheory §3.2 | this pull request | yes: `inf`, `sup`, `inf(g⁻¹) = −sup g`, right normal form | |
| 5.1 | GarsideTheory §5.1 | this pull request | yes: `rev` | |
| 5.1 | GarsideTheory §6.3 | this pull request | yes: Garside structure of `B_n` | |
| 5.2 | GarsideTheory §6.4 | this pull request | yes: foldings into simply laced types | |
| Scope | GeometricTopology §4.5.1 | main | Squier's form yes; Burau–Alexander is in §4.4 | C03 |

- Source locators checked against the text: 29 (Paris 2002: 15, Krammer: 8, Bigelow 1999: 2, Cohen–Wales: 2, Birman–Brendle: 1, Geneste–Hée–Paris: 1), plus Bigelow 2001, Theorem 1.1.
- Library declarations opened at the pins: 31, among them `Matrix.GeneralLinearGroup.map` (`Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Defs.lean`), `TauCeti.KnotTheory.burau`, `burau_mulVec_one`, `vecMul_burau_geom`, `submatrix_burau_strandIncl`, `col_burau_strandIncl_last` (`TauCeti/KnotTheory/Burau/Basic.lean`), `CoxeterMatrix.integralGramMatrix`, `CoxeterSystem.reflectionRepresentation` and `CoxeterSystem.reflectionRoots` (`TauCeti/GroupTheory/Coxeter/Geometric/Integral.lean`), and `TauCeti.BraidGroup.strandIncl` and `TauCeti.BraidGroup.pureSubgroup`.
- Cross-roadmap citations resolved: 21, against GarsideTheory at this head and RootSystems, NoncongruenceModularForms and GeometricTopology on main.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line. GarsideTheory is added by this pull request and is not yet in the merge order.
- Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else. `#check @name` on all eleven declarations in one scratch file: each elaborated type matches its README statement and no binder was lost.
- One-tactic probe: `generalLinearGroup_map_injective` closes in one term; `not_hasPositiveEvaluation_of_finite` closes with neither `simp` nor `grind`.
- Ownership against the 412 open roadmap pull requests was checked by object (Lawrence–Krammer, Krammer, Bigelow, Burau faithfulness and kernel, linearity of Artin groups, Birman–Murakami–Wenzl): no other owner.
- Downstream use: braid groups are linear (5.3), 5 clauses: `TauCeti.BraidGroup n` → Tau Ceti; `GL (Fin d) ℝ` → Mathlib; the homomorphism → 2.3; injectivity → 4.4 with 1.2 and Mathlib `transcendental_liouvilleNumber`; reindexing to `Fin (n(n−1)/2)` → 1.1 and the count of 2.1.
- Downstream use: Artin groups of spherical type are linear (5.2), 6 clauses: `M`, `Finite M.Group` → Mathlib; `TauCeti.ArtinGroup M` → Tau Ceti; embedding into a simply laced type → GarsideTheory §6.4; representation → 2.2; injectivity → 4.4 with 1.2; reindexing → 1.1.
- Downstream use: Burau is not injective for `n ≥ 5` (3.3), 5 clauses: `burau` → Tau Ceti; Bigelow's element in the kernel → computation in 3.3; element ≠ 1 → 2.3; included element ≠ 1 → GarsideTheory §6.1 plus an unstated identification, or 2.3 (C02); kernel preserved → 3.1 with Tau Ceti `submatrix_burau_strandIncl`, `col_burau_strandIncl_last` and `vecMul_burau_geom`.

Overlap check: read RightAngledArtinGroups, SoergelBimodules, GeometricTopology, SurfaceBundlesAndMappingClassGroupsOfSpheres and RootSystems. The only object shared is the Burau representation. It is a Tau Ceti declaration, with link invariants owned by GeometricTopology §§4.4 and 4.5.1, and this roadmap owns only its kernel. GeometricTopology §4.5.7 concerns Burau at `ζ = exp(πi/3)` on the cubic quotient, which is not shared. Nothing else is shared.

Source independence: 21 passages compared with 7 sources, none shared beyond formulas and braid words; largest share Paris 2002, 15 of 29 locators; contents compared with Paris 2002 (§§2–5): independent. Layers 1, 3 and 5 have no counterpart there, and Layer 4 puts the criterion first. The order Layer 2 before Layer 4 is forced by the needs line of 4.4.

Research link: Layers 2 and 4 are the faithfulness theorems of Krammer (2002) and Bigelow (2001) for braid groups, and of Cohen–Wales (2002) and Digne (2003) for spherical Artin groups, in the form Paris (2002) uses to prove that Artin monoids inject in their groups. This rests on the README's summary, Paris 2002 §1 and Geneste–Hée–Paris §1.3.

Scope: mainstream mathematics — Krammer, Ann. of Math. 155 (2002), and Bigelow, Geom. Topol. 3 (1999), verified from the journal headers of the texts read; Paris, Comment. Math. Helv. 77 (2002), and Cohen–Wales, Israel J. Math. 131 (2002), verified from the publisher's and Caltech's records found by search.

## Not verifiable

- Digne, J. Algebra 268 (2003): not opened. The README cites it for attribution only, through Geneste–Hée–Paris.
- The numbering of Paris 2002, Krammer and Bigelow 2001 was checked on their arXiv versions only, not against the printed journal versions.

## Source issues

- **Misprint** in bigelow99 at §3, p. 403: the source says the kernel element is a word of length 120; as written it has 122 letters and freely reduces to 118; affects nothing.
- **Misprint** in paris02 at Lemma 3.6, proof, Case 3 (arXiv p. 7): the source says the second condition is on `⟨α_s, β⟩`; it should be `⟨α_t, β⟩ = b > 0`; affects nothing.
- **Misprint** in paris02 at Lemma 3.7, proof, Case 8 (arXiv p. 8): the source says the second condition is on `⟨α_s, β⟩`; it should be `⟨α_t, β⟩ = −b < 0`; affects nothing.
- **Misprint** in paris02 at Lemma 3.3, proof (§6, arXiv p. 14): the source says the second pairing is `⟨α_t, β⟩ = c`; it should be `⟨α_r, β⟩ = c > 0`; affects nothing.
- **Misprint** in paris02 at Lemma 3.5, proof, Case 2 (arXiv p. 6): the source says depth at least 3 cannot occur and then assumes depth at least 4; it should exclude depth at most 3 only; affects nothing.

## For the human reviewers

- none
