<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45690#issuecomment-8076897430 -->
Review (claude) of 0b6c81b

Verdict: needs_changes

**Source independence:** 16 passages compared with 2 sources (docstrings and statements in 14 files of OAI26lib, and Stacks Section 10.48), none shared beyond a statement of hypotheses that can be written one way; largest share OAI26lib, 40 of 43 locators; contents compared with OAI26lib's folders: independent, the order of the layers being forced by the needs lines (1 → 8; 2 → 3 → 4 → 5 → 8; 6 → 7 → 8; 6 → 9 → 10; 7 → 10).

**Research link:** The five statements 4.3, 5.4, 8.4, 10.3 and 10.4 are inputs of the routes, in the formal library of OpenAI (2026), to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in positive characteristic; this rests on the README's Summary and on OAI26lib's AR/FrameRatioCriterion.lean and AR/FrameFactorization.lean, which I read. No refereed source states them.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), the only source of the headlines; the field is algebraic geometry and valuation theory; contact with the pins through p-bases, unitriangular groups, bounded series and product seminorms.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Clause (c) of TropicalAndBerkovichArithmetic §0.33 is false for coefficient rings that are not ultrametric, and the Check of the same section is a counterexample

   The section added to TropicalAndBerkovichArithmetic (`additions/tba-nonarchimedean-pushouts.md`) says that no ultrametric inequality is asked of `A`, `B` or `C`, and then states in (c) that `M(P)` is the spectrum of the ℓ¹ completed tensor product of §0.16, so that `M(P)` maps onto the fibre product of `M(B)` and `M(C)` over `M(A)`. Take the instance of its own first Check, `A = B = C = ℤ` with the usual absolute value. The Check computes `P = ℤ` with the trivial absolute value, correctly: `|n|_π = 1` for `n ≠ 0`. Then `M(P)` consists of the multiplicative seminorms on `ℤ` that are at most `1` on every integer, so it does not contain the usual absolute value, whose value at `2` is `2`. The ℓ¹ pushout is `ℤ` with the usual absolute value, whose spectrum does contain that point, and the fibre product of `M(ℤ)` with itself over `M(ℤ)` is `M(ℤ)`. So the two spectra differ and the map of (c) is not surjective. The step of the proof that fails is "a multiplicative seminorm bounded by the ℓ¹ seminorm takes values at most `|1| ≤ 1` on the integers": a point `x` has `x(n) ≤ ‖n·1‖`, and `‖n·1‖` is `n` here, not `‖1‖`. The same false sentence stands in the README's supplier contract for §0.33 (under `### From TauCetiRoadmap.TropicalAndBerkovichArithmetic`, lines 1794–1799): "for contractive ring maps `A → B`, `A → C` of seminormed commutative rings with `‖1‖ ≤ 1` … its spectrum maps onto the fibre product".

   An implementer of the supplier section would be asked to prove a false statement, and the route of 3.2, which takes the surjectivity from (c), would rest on it. The smallest change: state (c) under the hypothesis that `‖n·1‖ ≤ 1` for every integer `n` in `B` or in `C` (for instance one of them ultrametric), replace the proof sentence by "`x(n ⊗ 1) ≤ ‖n·1‖_B·‖1‖_C ≤ 1`, so `x` is ultrametric", and add the same hypothesis to the contract sentence in the README. Tested on the refuting instance: `ℤ` with the usual absolute value has `‖2‖ = 2` and is excluded. The uses in this roadmap survive: in 3.2 the pushout is of `R{X_σ}` and a completed algebraic closure of `C` over `C`, in 3.3, 4.2 and 4.3 of fields over a field, all ultrametric. Clauses (a) and (b) need no ultrametric hypothesis and stay as they are.

2. **F02** (P2) The Gauss point over a point of `M(R)`, and its continuity, are attributed to two sections of RestrictedPowerSeries that state neither

   The route of 3.2 ends: "`d` is `d₁` at the Gauss point over a point of `R`, which depends continuously on it (RestrictedPowerSeries §§0.1 and 1.1)" (line 439), and the supplier contract reads "§§0.1 and 1.1: restricted series of radius one in several variables, their Gauss norm, completeness and the Gauss point" (line 1847). I opened both sections on main. §0.1 defines restrictedness and the subring of restricted series; §1.1 states that the norm of the subring is the Gauss norm, that it is attained, and that it is multiplicative when the norm of `R` is. Neither names a Gauss point, a map `M(R) → M(R{X_σ})`, or its continuity; the words "Gauss point" do not occur in that README. The only Gauss points in the tree I found are those of TropicalAndBerkovichArithmetic §1.1, over a complete field in one variable. The continuous function `d` that 3.2 asserts is defined through this map, so the definition of the object of 3.2 rests on something no cited section, Mathlib or Tau Ceti declaration provides.

   The smallest change is to state it in 3.2, where it is used: for `x ∈ M(R)`, the Gauss point over `x` is `Σ a_ν X^ν ↦ max_ν x(a_ν)`; it is the pullback, along `R{X_σ} → H(x){X_σ}`, of the Gauss norm, which is multiplicative because the norm of the field `H(x)` is (RestrictedPowerSeries §1.1; TropicalAndBerkovichArithmetic §§0.9 and 0.15); and `x ↦ max_ν x(a_ν)` is continuous because `x(a_ν) ≤ ‖a_ν‖ → 0`, so near any point the maximum is over finitely many `ν`, or the value is uniformly small. Then the contract line for RestrictedPowerSeries says "their Gauss norm and its multiplicativity over a field", and 3.2 adds TropicalAndBerkovichArithmetic §0.9 to its needs.

**Summary.** The package carries the filed text faithfully, its Lean file elaborates with `sorry` as the only warning, and all fifteen sampled targets agree with the source at their locators. Changes are needed for two findings: clause (c) of the pushout section the package adds to TropicalAndBerkovichArithmetic is false in the generality stated (the section's own Check on `ℤ` refutes it), and the route of 3.2 takes the Gauss point over a point of a spectrum from two sections of RestrictedPowerSeries that do not state it. There are five small corrections and one format note, none blocking.

Source independence: 16 passages compared with 2 sources (docstrings and statements in 14 files of OAI26lib, and Stacks Section 10.48), none shared beyond a statement of hypotheses that can be written one way; largest share OAI26lib, 40 of 43 locators; contents compared with OAI26lib's folders: independent, the order of the layers being forced by the needs lines (1 → 8; 2 → 3 → 4 → 5 → 8; 6 → 7 → 8; 6 → 9 → 10; 7 → 10).

Research link: The five statements 4.3, 5.4, 8.4, 10.3 and 10.4 are inputs of the routes, in the formal library of OpenAI (2026), to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in positive characteristic; this rests on the README's Summary and on OAI26lib's AR/FrameRatioCriterion.lean and AR/FrameFactorization.lean, which I read. No refereed source states them.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), the only source of the headlines; the field is algebraic geometry and valuation theory; contact with the pins through p-bases, unitriangular groups, bounded series and product seminorms.

## C01 — In the Check of ProfiniteCohomologyPartII §1.7, the witness for "`G₃(S)` is not closed under products" does not lie in `G₃(S)`

The first Check of `additions/pcii-superdiagonal-quotients.md` takes `S = ½ℤ` and `g = h = e₀₁(½)e₁₂(½)`, and concludes from `(gh)₀₂ = ¾ ∉ S` that `G₃(S)` is not closed under products. But `g₀₂ = ½·½ = ¼ ∉ ½ℤ`, so `g` and `h` are not in `G₃(S)` and the computation says nothing about it. The conclusion is true with another witness: `e₀₁(½)` and `e₁₂(½)` have corner `0`, lie in `G₃(S)`, and their product has corner `¼ ∉ S`. Replace the last clause by that pair. The first half of the Check (`(gh)₀₂ − g₀₂ − h₀₂ = ¼ ∉ S` for `g, h ∈ G₂(S)`) is correct and is what shows that multiplicative closure is needed.

## C02 — The route of 2.3 cites, for `t`-orthogonal bases, a section stated over nontrivially normed fields, while 2.3 allows the trivial norm

2.3 is stated for every complete ultrametric normed field `K` of characteristic `p`, and AdicSpacesPartII §R0.23(d), which the same route uses, says "trivially valued allowed". The step "closed subspaces of countable type … have `t`-orthogonal bases (PadicFunctionalAnalysis §§2.2 and 2.4)" cites §2.4, which reads "over an arbitrary complete nontrivially normed ultrametric field". The declaration that covers every complete normed field, `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` (in `TauCeti/Analysis/Normed/Module/Bases/CountableType.lean`, under `[NormedField K] [CompleteSpace K]`), is already in the README's Tau Ceti contracts but not on the needs line of 2.3. Add it there and name it in the route, so that the trivially normed case of 2.3 has a provider.

## C03 — Two ownership sentences name ResolutionInPositiveCharacteristicPartII for objects that ResolutionInPositiveCharacteristicPartV states

In `## Scope and ownership`, line 1706 says "*Formal motions and the Cartier frames of an algebra* are ResolutionInPositiveCharacteristicPartII's". The Cartier frames of an algebra are ResolutionInPositiveCharacteristicPartV §2.1 (its heading "2.1 Cartier frames"; ResolutionInPositiveCharacteristicPartIV's scope section says the same). Line 1702 says "ResolutionInPositiveCharacteristicPartII plans the same facts for p-bases of rings"; the ring form on the board is the section ResolutionInPositiveCharacteristicPartV adds to DerivedDeRhamCohomology Layer 0, "p-bases of local rings and regularity over a perfect field", whose clause (a) lifts through square-zero extensions by the route of §0.27(a) here. ResolutionInPositiveCharacteristicPartII is on the board only as a filed target, with no design. Point both sentences at ResolutionInPositiveCharacteristicPartV, and say of formal motions that they are outside this roadmap and planned.

## C04 — The `*Needs:*` lines omit every section of ResolutionInPositiveCharacteristicPartIV and cite the six added sections by layer

The Conventions say so openly (the bullets "Sections added to suppliers" and "Needs lines and Dependencies"), and each layer's Dependencies paragraph carries the exact ids, so no supplier edge is lost: the dependency check and the section check both pass. But a reader who schedules from the needs lines sees, for 10.3, only "10.1", although the statement is about the Cartier data, the Plücker action and wound reduction of ResolutionInPositiveCharacteristicPartIV §§5.2, 8.1 and 8.3; and for 1.1 the whole of "ProfiniteCohomologyPartII Layer 1 (… which this roadmap adds)", a phrase that will read as history once the section is there. When ResolutionInPositiveCharacteristicPartIV has a README the section check can read, and when the six sections are applied, put the ids on the needs lines (`ResolutionInPositiveCharacteristicPartIV §§5.2, 8.1 and 8.3`; `ProfiniteCohomologyPartII §1.7`) and drop the two Conventions bullets.

## C05 — Three of the ids the package gives its added sections are also taken by other open work

AdicSpacesPartII §R0.23 is, at the head of pull request 4629 of the roadmap repository, "pseudoaffinoid algebras over a complete discrete valuation ring". SchemeAndStackFoundations §0.32 is taken by pull requests 4629, 7685, 7690, 7710 and 8268 and by the board packages RankGapsOnThickCrosses, RankGapsOnThickCrossesPartII, ResolutionInPositiveCharacteristic and TwistedBundlesAndHermitianPencilsPartV, each for another statement. DerivedDeRhamCohomology §0.27 is taken by ResolutionInPositiveCharacteristicPartV (pull request 7897) for "p-bases of local rings and regularity over a perfect field". I read each title: none is the statement added here. The second to merge renumbers its addition and its citations. For DerivedDeRhamCohomology the two sections share a route (the `p`-th power of a lift does not depend on the lift); whichever merges second would cite the first for it.

## N01 — Five locators name a file or describe a declaration instead of naming it

2.2 cites "the separable decomposition of an idempotent" (it is `exists_separable_decomposition`), 8.3 "the approximation theorem" (`exists_polynomial_approximation_in_extension`), 9.2 "FormalSquare, its existence, and the improvement statement", and 5.1 and 8.1 cite files alone (5.1: `Confined`, `confined_of_isAlgClosed`, `confined_of_spanning`). Name the declarations, as the other sections do.

## Questions for the author

- The filed §2(a) lists "submultiplicative for algebras" among the properties of the product seminorm, and 5.3 and TropicalAndBerkovichArithmetic §0.33 use `B ⊗_A C` as a seminormed ring. I found the seminorm on modules in AdicSpacesPartII §R0.5 and a submultiplicativity statement under a commuting contractive action in `TauCeti/RingTheory/Huber/BanachModule/ProductSeminorm.lean`, but did not check that it covers the tensor product of two seminormed `A`-algebras. Which section or declaration is meant?

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ProfiniteCohomologyPartII Layer 1 (§1.7, added) | yes: next free id after 1.6 | yes | C01 on its Check |
| 2.1 | TropicalAndBerkovichArithmetic §§0.1, 0.12, 0.13, 0.14, 0.15 | yes | yes | spectrum, completion with same spectrum, existence, spectral maximum, `H(x)` |
| 2.1 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | yes | yes | every characteristic |
| 2.2 | SchemeAndStackFoundations Layer 0 (§0.32, added) | yes: next free id after 0.31 | yes | |
| 2.3 | AdicSpacesPartII §R0.5 | yes | yes | product seminorm |
| 2.3 | AdicSpacesPartII Layer R0 (§R0.23, added) | yes: next free id after R0.22 | yes | (d) |
| 2.3 | PadicFunctionalAnalysis §§2.2, 2.4 | yes | for nontrivially normed `K` only | C02 |
| 3.2 | TropicalAndBerkovichArithmetic §§0.7, 0.8, 0.15a, 0.16 | yes | yes | |
| 3.2 | TropicalAndBerkovichArithmetic Layer 0 (§0.33, added) | yes: next free id after 0.32 | (c) false as stated | R01 |
| 3.2 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | yes | yes | |
| 3.2 | RestrictedPowerSeries §§0.1, 1.1 | yes | no: no Gauss point | R02 |
| 3.3 | TropicalAndBerkovichArithmetic §0.25 | yes | yes | separated complete, `‖1‖ ≤ 1` |
| 3.3 | TropicalAndBerkovichArithmetic Layer 0 (§0.33, added) | yes | yes: (a), (b) | |
| 4.1 | MetricUltraproductsOfNormedRings §§1.5, 2.4, 2.5, 3.1, 3.4, 5.5 | yes, at its board package and open head | yes | §5.5(a) opened; the others by heading |
| 4.1 | RestrictedPowerSeries §§0.1, 1.1 | yes | yes | Gauss norm multiplicative |
| 4.2, 4.3 | TropicalAndBerkovichArithmetic Layer 0 (§0.33, added) | yes | yes: (a) | |
| 4.2, 4.3, 9.2 | DerivedDeRhamCohomology Layer 0 (§0.27, added) | yes: next free id after 0.26 | yes: (a) | C05 |
| 5.1 | PadicFunctionalAnalysis §1.3 | yes | yes | with the two Tau Ceti declarations |
| 5.3 | AdicSpacesPartII §R0.5; Layer R0 (§R0.23, added) | yes | yes: (a), (b) | |
| 5.4 | DefectOfValuedFields §4.1; Layer 4 (§4.2, added) | yes: 4.2 next free | yes | |
| 5.4 | DerivedDeRhamCohomology Layer 0 (§0.27, added) | yes | yes: (c) | |
| 5.4 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | yes | yes | |
| 6.1 | AdditivePolynomialsAndWoundUnipotentGroups §§1.1, 1.5 | yes | yes | separable iff `a₀ ≠ 0` |
| 7.1, 7.3 | DerivedDeRhamCohomology §0.23 | yes | yes | p-bases, p-rank |
| TropicalAndBerkovichArithmetic §0.33 | AdicSpacesPartII §R0.5 | yes | yes | |
| DefectOfValuedFields §4.2 | LocalFieldsRamificationPartII §4.1 | yes | yes | Krasner, continuity of roots |
| Layers 1–10 (Dependencies) | ResolutionInPositiveCharacteristicPartIV §§1.1–1.3, 2.1, 2.2, 3.1, 3.2, 3.4, 3.5, 5.1, 5.2, 5.4, 5.5, 5.6, 7.1, 7.3, 8.1, 8.3 | yes, in its accepted design on the board; earlier in the merge order | yes | lettered clauses checked: §1.2(c), §2.1(a),(b), §3.2(a), §3.5(b),(c),(d), §5.1(a), §5.2(c), §5.5(b), §5.6(a),(b), §7.1(b), §8.3(ii) |

## Adversarial table

| statement | instances | values | result |
|---|---|---|---|
| 1.1 | `S = ℤ ⊆ ℚ`, `d = 1`, `g = h = e₀₁(½)e₁₂(½)` | `g₀₂ = ¼`; `(gh)₀₁ = 1`; `(gh)₀₂ − g₀₂ − h₀₂ = ¼ ∉ ℤ` at distance 2; diagonal: `1 − 2 = −1 ∈ S` | true; range `≤ d` sharp |
| 1.2 | `ℤ[1/p] ⊆ ℚ_p`; `ℤ ⊆ ℚ_p`, `g = e₀₁(p⁻¹)` | first: `‖e₀₁(c − x)‖ = 1`; second: `‖p⁻¹ − m‖ = p` for every `m` | true; hypothesis needed |
| ProfiniteCohomologyPartII §1.7 | `S = 0`; `S = 2ℤ`; `S = ½ℤ` | `G_d(0) = U^(d−1)`; `(gh)₀₂ = 12 ≡ 8`; `g₀₂ = ¼ ∉ ½ℤ` | statement true; Check slip C01 |
| 2.1 | `R = ℤ`, `p`-adic norm, `a = p` | points `|·|_p^s` (`s ≥ 1`) and kernel `pℤ`; values `p^(−s)`, `0`; `inf ‖pⁿ‖^(1/n) = p⁻¹` at `s = 1` | true |
| 2.1 seminormed | `ℚ_p ⊗_ℚ ℚ_p`, `z = a ⊗ 1 − 1 ⊗ a` | `|z|_π ≤ |a − a_m| → 0`, `z ≠ 0` | not separated, as said |
| 2.2 | `𝔽_(p²) ⊗ 𝔽_(p²)`; `K(t^(1/p)) ⊗ K(t^(1/p))` | pure idempotents: `x = c`, `y = c⁻¹`, so `0` and `1 ⊗ 1`; nontrivial ones have `r = 2`; second ring local | true |
| 2.3 | `K → K × K` diagonal; `L ⊗_K L` finite | `(1, 0)` not in the image, image not dense; finite-dimensional so complete | true; density needed |
| SchemeAndStackFoundations §0.32 | `ℚ(i) ⊗ ℚ(i)`, `e = (1 − i ⊗ i)/2`; `K[x]/(x²)`; `S = 0` | `(i ⊗ i)² = 1`, so `e² = e`; `a + bx` has minimal polynomial `(X − a)²` for `b ≠ 0`, `S_s = K`; `Spec 0` empty | true |
| AdicSpacesPartII §R0.23 | `𝔽_p` trivial, `‖1‖ = 2`; `ℚ ⊆ ℚ_p`; projection lemma with `k = 1` | `|1 ⊗ 1|_π = 4`; `|z|_π = 0`, `z ≠ 0`; `‖u − λ(u)λ(v_j)⁻¹v_j‖ ≤ max(‖u‖, ‖v_j‖·|λ(u)|/|λ(v_j)|)` | true |
| TropicalAndBerkovichArithmetic §0.33 (a), (b) | `A = B = C` ultrametric; `K → K × K` | `|a|_π = |a|`; not dense, two projections agree after both coprojections | true |
| TropicalAndBerkovichArithmetic §0.33 (c) | `A = B = C = ℤ`, usual absolute value | `P = (ℤ, trivial)`; `|·|_∞(2) = 2 > 1`, so `|·|_∞ ∉ M(P)` but lies in the fibre product | false: R01 |
| 3.1 | `ℚ_p(√p)/ℚ_p`, `p` odd, `e₀₁(1/√p)`, `e₀₁(√p)`; `𝔽_p((t))(t^(1/p))` | ratio norms `‖2/√p‖ = p^(1/2)` and `max(1, p^(−1/2)) = 1`; one embedding | true |
| 3.3 | `H = C = D`; the route with `f′∘i = f∘j`, `f′∘j = f∘j` | `f′(e) = Σ f(j t_k) f(j b_k) = f(e)` when `f(j t_k) = f(i t_k)` | true |
| 4.2 | `H = M`; `x` empty, standard action of `U₂`, `g = e₀₁(c)` | wound reduction forces `y₁` a unit and `o = y₀ + c·y₁` integral, so `c = o/y₁ − y₀/y₁ ∈ O_M + H` and `f(c) − f′(c) = f(o/y₁) − f′(o/y₁)` is integral | consistent |
| 4.3 | `n ≤ 1` | all ratios `1 < Δ`, so `[D : C_i] = 1` | consistent, not vacuous |
| 5.1 | `K` algebraically closed; empty family; `n = 0` | root `s` gives `u = s^(p^n) = c − Σ G_i(u)`; `u = c` forces `‖y − c‖ ≤ 1`; `G_i(u) = G_i(0) = 0` | true |
| 5.4 | step 1 on `𝔽_p(t) ⊆ 𝔽_p(t^(1/p))` | `L^p(t) = 𝔽_p(t) ≠ L` | true; p-independence in `L` needed |
| DefectOfValuedFields §4.2 | `ℚ ⊆ ℚ_p`, `1 + p²`; degrees in the last step | `p² < 1 + p² < (p + 1)²`; `[K̄(β) : K̄] ≤ deg g = [K̄(x) : K̄]` | true |
| DerivedDeRhamCohomology §0.27 | `K[ε]/(ε²)`, `y = t + ε`; `K × K → K`; `K(t^(1/p))/K`; tower `J^(p^k)/J^(p^(k+1))` | lift `c ↦ c + c′ε`; no lift; `t ∈ L^p`; `j^p ∈ J^(p^(k+1))` | true |
| 6.1 | `(0, X + X^p)`; `(0, X + tX^p)·(1, X)` both orders | `y_A = Σ (−1)^i T^(p^i)`, `y + y^p = T`; `T + t^pT^p` against `T + tT^p` | true |
| 6.2 | `‖a_m‖ = 1 − 1/(m + 2)`; `X + tX^p` | `‖f‖ = 1`, `red f = 0`; `deg c̄ = 1 ≠ p` | true |
| 7.1 | `e₀₁(T²)`, `p` odd; `𝔽_p`, `n = N = 2`, `d = 0`; `𝔽_p(s)` | `2TS + S²`; `J = 2·2·2 = 8`, `Λ = p⁸`; `J = 8p²` | true; agrees with `jetCount` |
| 7.2 | `e₀₁(T + T^p)`, `t = 1` and `t = 2` | `dec₁ = e₀₁(T)`, `H = e₀₁(T)`; `dec₂ = 1`, `H = v`, degree `p ≤ p²` | true |
| 7.3 | `e₀₁(T^p)` over `𝔽_p`, `m = 1`, `m = p` | `A = id` works for `m = 1`; `m = p` needs twist `1 ≤ 4p` | true |
| 7.5 | `z = Σ (−1)^i T^(p^i)`; `z = Σ T^m` | `z + z^p = T`, `z ∈ P_A` for `A = (0, X + X^p)`; `(1 − T)z = 1` | true |
| 8.1 | `y = Σ c^(p^i)X^(p^i)`, `z = y^p/c^p` | coefficients `c^(p^(i+1) − p)`: `1` at `i = 0`, in `(c)` after | true |
| 8.2 | `z = C(a)`, `‖a‖ > 1` | `−a + a^(1−p)a^p = 0`, `‖P₁‖ = ‖a‖^(1−p) < 1` | true |
| 8.4, 10.1, 10.4 | constant motion | `τ(g)/C(g) = 1`, `red = 1`, `deg c_B = 1 ≤ Λ` | consistent |
| 9.1(b) | `K` perfect, `A = (0, X + X^p)` | `y_A = T − y_A^p`; `y_A` not Tate | true |
| 9.3 step 4 | `y + f(x − y)` | `‖x − y − f(x − y)‖ ≤ s‖x − y‖` | true |
| `frameNorm` (Lean) | `i < j` in `Fin n`, natural subtraction; empty supremum | exponent `1/(j − i)` with `j − i ≥ 1`; `sSup ∅ = 0`, `max 1 0 = 1` | agrees with ResolutionInPositiveCharacteristicPartIV §1.2 |
| `IsPBasisOfDistortionLE` (Lean) | a p-sum equal to `0` | every term has norm `≤ a·0`, so `c_e = 0` as `x_i ≠ 0` | p-independence follows, as the docstring says |

## Verified sound

- Elaboration: `lake env lean` on `packages/ResolutionInPositiveCharacteristicPartVI/Suggested.lean` gives four warnings, all "declaration uses `sorry`" (lines 172, 196, 223, 244), and nothing else. No `set_option`, no sorried data, 253 lines.
- One-tactic probe on all four sorried theorems with `simp`, `rfl`, `infer_instance` and `trivial`: none closes. No padding.
- Headline theorems of the Summary: algebraic frames (5.4, stated as `exists_algebraic_frame` and `exists_algebraic_frame_of_isAlgClosed`), frame gaps (4.3, `not_strictAnti_of_frame_gap`), with 4.2 (`norm_frame_ratio_le_one`); the factorisation 8.4 and the statements 10.3 and 10.4 are named in the module docstring as not statable, with their missing carriers (motions with trivial reduction, coefficientwise reduction, twisted maps on bounded series, defect fields, Cartier data). I agree: none of these is at the pins.
- Elaborated types of the 13 declarations compared with the README: 4.2, 4.3 and 5.4 agree hypothesis by hypothesis (completeness, all radii, infinite residue ring, `CharP`, finiteness of `ι`, the universe of the test fields); no declaration lost a binder.
- Every backticked name the README gives this roadmap is declared (13 of 13).
- Library names opened at the pins, all found: Mathlib `spectralNorm.normedField`, `spectralNorm_extends`, `spectralNorm_unique`, `smoothingSeminorm`, `Choose.choose_modEq_prod_range_choose`, `Ideal.exists_pow_inf_eq_pow_smul`, `PrimeSpectrum.isOpenMap_comap_algebraMap_tensorProduct_of_field`, `AlgebraicGeometry.GeometricallyConnected`, `IsJacobsonRing`, `MvPowerSeries.IsRestricted`, `PowerSeries.trunc`, `PowerSeries.expand`, `Polynomial.evalRingHom`, `iterateFrobenius`, `Module.finrank_mul_finrank`, `rank_mul_rank`, `algebraicClosure`, `IntermediateField.fixedField`, `Filter.hyperfilter`, `Matrix.cramer`, `IsAdicComplete`, `HenselianLocalRing`; Tau Ceti `TauCeti.IsPIndependent`, `TauCeti.IsPBasis`, `TauCeti.pMonomial`, `TauCeti.IsPBasis.finrank_fieldRange_frobenius`, `TauCeti.sphericallyCompleteSpace_of_finiteDimensional`, `Submodule.exists_infDist_eq_dist_of_sphericallyComplete`, `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq`, the five `TauCeti.Huber.BanachModule.productSeminorm` declarations (the cross norm under `NontriviallyNormedField` and `CompleteSpace`, as the README says), `IsIdempotentElem.exists_isIdempotentElem_eq_tmul_one` (algebraically closed `k`), `TauCeti.UpperUnitriangularGroup.adjacentHom`, `superdiagonalSubgroup`, `PowerSeries.HasGaussNorm.subring`, `Subring.unitClosedBall`, `TauCeti.unitBallIdeal`, `TauCeti.SphericallyCompleteSpace`.
- Sample of sources, all fifteen targets read at their locators in OAI26lib (commit 25d68c0): 1.1 (UT/Superdiagonal.lean lines 33–37, 81–100, 126, 161–166), 2.1 (NA/BerkovichSpectrum/SpectralRadius.lean line 110; AR/BranchDistance.lean line 323), 2.2 (NA/Tensor/Idempotent.lean line 101), 2.3 (line 141, with the standing hypotheses of lines 133–137), 3.3 (AR/BranchDistance.lean lines 574–585), 5.1 (FR/Confinement.lean lines 33–40, 47, 260–269), 5.4 (AR/AlgebraicFrames.lean lines 335–348, 368–375), 6.2 (AS/Integral.lean lines 31–35 and the nine declarations named; AS/Reduction.lean), 7.1 (AR/Decimation.lean lines 45–69, 104), 7.4 (AR/PolynomialFactors.lean lines 321–330), 7.5 (lines 396, 503–507), 8.3 (AR/AdditiveRelations.lean lines 582–588), 8.4 (AR/FrameFactorization.lean lines 428–445), 10.2 (AR/FrameRatioCriterion.lean lines 409–416), 10.3 (lines 465–466). Hypotheses and conclusions agree with the README in each. The author flagged no locator as unverified. Stacks tags 05DV, 037S, 037T and 037W read in the chapter Commutative Algebra: they are Section 10.48, Lemma 10.48.2, Definition 10.48.3 and Lemma 10.48.6, as cited.
- Supplier additions: six units, one per `gaps` entry of the plan; each carries the next free id of its layer on main and the form of the layer's last unit; none is stated already on main, in Mathlib or in Tau Ceti (searched by object: idempotents of tensor products, p-rank in extensions, lifting along a p-basis, projection lemma, pushouts for the product seminorm); none carries a record line or a gap. No `gap:` token and no "must provide" anywhere in the package.
- Dependency check: `depcheck: 138 roadmaps, 685 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`, with the citations of MetricUltraproductsOfNormedRings read at the head of the open pull request that adds it.
- Duplication audit: the notions restated in the Lean file are in another namespace and are said, in the README and the docstring, to be ResolutionInPositiveCharacteristicPartIV's; no target of the README is stated by Mathlib, Tau Ceti or a roadmap I could read. Second copy: none (the roadmap is not on main). No open pull request changes this roadmap or drops an id it cites.
- Overlap check: read MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristicPartV, AdditivePolynomialsAndWoundUnipotentGroups; shared objects: the distortion of a finite p-basis, owned by MetricUltraproductsOfNormedRings §6.5 and used here through ResolutionInPositiveCharacteristicPartIV §3.1; additive series `Σ a_iT^(p^i)`, owned by AdditivePolynomialsAndWoundUnipotentGroups §1.6 and cited in 7.1; Cartier frames of an algebra and p-bases of local rings, owned by ResolutionInPositiveCharacteristicPartV (§2.1 and its section for DerivedDeRhamCohomology), which the scope section attributes elsewhere (C03).
- Downstream use: 4.3 (from the Downstream consumers and the filed "Why it matters"), 9 clauses: complete algebraically closed `Z` → Mathlib; complete subfields → Mathlib `IsComplete`; all radii, infinite residue field → Tau Ceti unit ball; finite separable `D/C_i` → Mathlib; orthonormal p-basis and distortion → ResolutionInPositiveCharacteristicPartIV §3.1; p-spanning → DerivedDeRhamCohomology §0.23; frame action and wound reduction → ResolutionInPositiveCharacteristicPartIV §§5.1, 5.2; separated branches → 3.1; conclusion → Mathlib `StrictAnti`. Stated in Lean.
- Downstream use: 5.4, 7 clauses: spherically complete `D` → Tau Ceti; contractive `f` → Conventions; p-spanning `b` → DerivedDeRhamCohomology §0.23; orthonormal p-basis `x` → ResolutionInPositiveCharacteristicPartIV §3.1; `H` → Mathlib `Subfield.closure`; wound reduction → ResolutionInPositiveCharacteristicPartIV §5.2; algebraic entries → Mathlib `IsAlgebraic`. Stated in Lean.
- Downstream use: 8.4, 8 clauses: motion with trivial reduction → ResolutionInPositiveCharacteristicPartIV §2.2; scales and shifts → hypotheses in the statement; integral additive substitution, `P_A`, `α_Ā` → 6.1, 6.2; frame norm → ResolutionInPositiveCharacteristicPartIV §1.2; `red` → its §2.1; polynomial translation ratio → 7.1; wound reduction → its §5.2; spherical completeness → Tau Ceti. Not statable at the pins, as the docstring says.
- Downstream use: 10.3 and 10.4, 6 clauses: defect field and complete coordinate basis → ResolutionInPositiveCharacteristicPartIV §7.1; Cartier data, basis change, data, Plücker action → its §§8.1, 8.3; `T_A`, `P_Ā`, reduction → 6.2; formal additive homomorphism and `Λ` → 7.1; `dist(τ, C)` → its §2.2; wound reduction → its §5.2. Not statable at the pins.
- Wording: 16 passages set beside the source (the docstrings of the declarations above and of `Confined`, `idempotent_descends`, `exists_integral_ratio_of_entries`, `exists_stabilizer_factor`, `exists_frame_factorization`, and the Lean docstrings of 4.2, 4.3 and 5.4): none follows the source's sentences.
- Core key: `metadata.toml` has `topic = "math.AG"` and `core = true`, as it should.
- Filed text: 16 sections compared (§§1–16 of board issue 40830, with its scope, conventions and "Why it matters"); departures: none. Each filed statement is carried with its hypotheses and status (§1 → 1.1, 1.2; §2 → 2.1–2.3 and three added sections; §3 → 3.1–3.3; §4 → 4.1, 4.2; §5 → 4.3; §6 → 5.1, 5.2; §7 → 5.3, 5.4; §8 → 6.1, 6.2; §9 → 7.1–7.3; §10 → 7.4, 7.5; §11 → 8.1–8.3; §12 → 8.4; §13 → 9.1–9.3; §14 → 10.1, 10.2; §15 → 10.3; §16 → 10.4). The five filed additions are written as sections at the ends of the layers the filed text names (the rule on placement gives them new ids), and the filed citation of "Part II's addition to DerivedDeRhamCohomology §0.23" is carried as DerivedDeRhamCohomology §0.27, that roadmap having no text to cite; the package's report records this as a supplier gap is recorded. Clause (c) of the filed addition to TropicalAndBerkovichArithmetic is the statement R01 finds false; its repair will read `corrected: R01`.

## Not verifiable

- ResolutionInPositiveCharacteristicPartIV has an accepted design on the board and no package yet; I checked the cited sections in the design, which a package may still renumber.
- MetricUltraproductsOfNormedRings §§1.5, 2.4, 2.5, 3.1 and 3.4: headings read in its board package, bodies not opened (§5.5 was).
- The proofs inside OAI26lib were not built or checked; statements and hypotheses were read.
- Automatic checks set aside as false positives: the citation lead "no roadmap ResolutionInPositiveCharacteristicPartIV on main or in an open pull request" (it is an accepted design on the board, earlier in the merge order); the leads that ProfiniteCohomologyPartII §1.7 and TropicalAndBerkovichArithmetic §0.33 do not exist (they are the package's own additions); the leads on `FrameAction.WoundStabilizer` and `FrameAction.WoundReduction` (declared in the package's Lean file).

## Source issues

- none

## For the human reviewers

- Licence: the four theorems of `packages/ResolutionInPositiveCharacteristicPartVI/Suggested.lean` have the names, and nearly the binder names and statements, of declarations of github.com/openai/math (lean/OAI/AlgebraicGeometry/Resolution/Arcs/FrameRatios.lean and AlgebraicFrames.lean), Apache-2.0 with an unfilled copyright placeholder.
- Order: ResolutionInPositiveCharacteristicPartIV, the main supplier, is an accepted design with no package; this package's citations follow that design's numbering.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "0b6c81b57735a44a6357c4e637700316952bae5e", "job": "REV-PKG-ResolutionInPositiveCharacteristicPartVI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
