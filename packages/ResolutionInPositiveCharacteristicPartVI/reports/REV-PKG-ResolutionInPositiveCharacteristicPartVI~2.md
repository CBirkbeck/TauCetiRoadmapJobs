<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45690#issuecomment-8079232326 -->
Review (claude) of 2f3fdf3

Verdict: accepted

**Source independence:** 19 passages (docstrings and statements) compared with 1 source, OAI26lib, in 10 of its files; none shared beyond hypotheses that can be written one way; largest share OAI26lib, 42 of 45 locators (the other three are the Stacks tags in the section added to SchemeAndStackFoundations, unchanged since the first round, where they were read); contents compared with OAI26lib's folders, which have no table of contents: independent, the order of the layers being forced by the needs lines (1 → 8; 2 → 3 → 4 → 5 → 8; 6 → 7 → 8; 6 → 9 → 10; 7 → 10).

**Research link:** The five statements 4.3, 5.4, 8.4, 10.3 and 10.4 are inputs of the routes, in the formal library of OpenAI (2026), to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in positive characteristic; this rests on the README's Summary and on OAI26lib's AR/FrameRatioCriterion.lean and AR/Newton.lean, which I read. No refereed source states them.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), the only source of the headlines; the field is algebraic geometry and valuation theory; contact with the pins through p-bases, unitriangular groups, bounded series and product seminorms.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted. Both findings of the first round are repaired: clause (c) of the pushout section added to TropicalAndBerkovichArithmetic is now true and proved in the unit, and the Gauss point over a point of a spectrum is defined, proved to be a point and proved continuous in 3.2. I recomputed every passage the repair changed, read the fifteen sampled targets at their locators, and found no new finding. There are one small correction (the route of 9.2 points forward to 9.3 for a lemma that 9.3 cannot supply without a cycle) and three format notes, none blocking.

Source independence: 19 passages (docstrings and statements) compared with 1 source, OAI26lib, in 10 of its files; none shared beyond hypotheses that can be written one way; largest share OAI26lib, 42 of 45 locators (the other three are the Stacks tags in the section added to SchemeAndStackFoundations, unchanged since the first round, where they were read); contents compared with OAI26lib's folders, which have no table of contents: independent, the order of the layers being forced by the needs lines (1 → 8; 2 → 3 → 4 → 5 → 8; 6 → 7 → 8; 6 → 9 → 10; 7 → 10).

Research link: The five statements 4.3, 5.4, 8.4, 10.3 and 10.4 are inputs of the routes, in the formal library of OpenAI (2026), to the emptiness of defect fields and the potent-arc theorem behind its log resolution statement in positive characteristic; this rests on the README's Summary and on OAI26lib's AR/FrameRatioCriterion.lean and AR/Newton.lean, which I read. No refereed source states them.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math), the only source of the headlines; the field is algebraic geometry and valuation theory; contact with the pins through p-bases, unitriangular groups, bounded series and product seminorms.

## The findings and remarks of the first round

| first round | state | the repaired passage |
|---|---|---|
| F01 (P1), clause (c) of TropicalAndBerkovichArithmetic §0.33 false for rings that are not ultrametric | repaired | "(c) Every point of `M(P)` is ultrametric, and the map from `M(P)` to the fibre product over `M(A)` of the subsets of ultrametric points of `M(B)` and of `M(C)` is surjective. If moreover \|n·1\|≤1 for every integer `n` in `B` (or in `C`) … the map from `M(P)` to the fibre product of `M(B)` and `M(C)` over `M(A)` is surjective." The proof sentence that failed is replaced by "`x(n·1) ≤ \|n·(1 ⊗ 1)\| ≤ 1`, the tensor `n·(1 ⊗ 1)` being a sum of terms `±1 ⊗ 1`". The contract sentence of the README says the same. Recomputed below. |
| F02 (P2), the Gauss point attributed to sections that do not state it | repaired | 3.2: "For `x ∈ M(R)`, the *Gauss point* over `x` is `γ(x) : Σ_ν a_ν X^ν ↦ max_ν x(a_ν)`. It is the pull-back, along the coefficient map `R{X_σ} → H(x){X_σ}` … of the Gauss norm of `H(x){X_σ}`, which is multiplicative because the norm of the field `H(x)` is"; continuity and `d = d₁∘γ` follow in the same paragraph. The contract line for RestrictedPowerSeries no longer names a Gauss point. |
| C01, wrong witness in the Check of ProfiniteCohomologyPartII §1.7 | repaired | "`e₀₁(½)` and `e₁₂(½)` lie in `G₃(S)`, their corner entries being `0`, while their product has corner `¼ ∉ S`" |
| C02, `t`-orthogonal bases over a trivially normed field | repaired | 2.3: "which have `t`-orthogonal bases over every complete normed `K`, the trivially normed one included (Tau Ceti `TauCeti.exists_isTOrthogonalBasis_of_dense_span` …)", and both names on the needs line |
| C03, two ownership sentences | repaired | Scope: "*The Cartier frames of an algebra* are ResolutionInPositiveCharacteristicPartV §2.1"; "p-bases of rings … are the section *p-bases of local rings and regularity over a perfect field* that ResolutionInPositiveCharacteristicPartV places at the end of DerivedDeRhamCohomology Layer 0" |
| C04, needs lines without the sections of ResolutionInPositiveCharacteristicPartIV | settled as not actionable; the reason still holds | ResolutionInPositiveCharacteristicPartIV is neither on main nor an open pull request of the roadmap repository; it now has a package submission on the board, whose numbering I compared with the design (below) |
| C05, three ids shared with other open work | settled as not actionable; the reason still holds | the six ids are still the next free ones on main (1.7, R0.23, 0.33, 0.32, 4.2, 0.27); the second to merge renumbers its addition and its citations |
| N01, locators that describe instead of naming | repaired, two places left | see N02 |

The repaired pattern "a point is at most `‖1‖` on the integers" was searched in the rest of the package: 2.1's route now reads "at most `‖n·1‖ ≤ 1` on the integers", true for the ultrametric `R` of that section; 3.2 says the same of `H(x)`; no other occurrence.

## C01 — The route of 9.2 takes the invertible extension of a motion from 9.3, which itself needs 9.2

The route of 9.2(a) opens "Invert the extension of `τ` to `B(D)` (9.3)" (line 1425). The fact used is that the extension `τ^` of a motion (`τ` on constants, `T ↦ T`) is an isometric automorphism of `B(D)`; it stands only inside step 1 of the route of 9.3, and 9.3 lists 9.2 on its needs line, since its statement is about formal squares. So a reader who follows the pointer finds a section that cannot come before 9.2, and the needs line of 9.2 (9.1 alone) does not show where the lemma comes from. Nothing is false: the lemma does not depend on formal squares (in OAI26lib it is NA/BoundedSeries/Extension.lean: extend, dist_extend, isometry_extend, bijective_extend, used by the private `exists_inverse_extend` of AR/Newton.lean line 315 before `FormalSquare` is used), and ResolutionInPositiveCharacteristicPartIV §2.2 does not state it.

The smallest change: state the lemma once where both sections can cite it, for instance as a clause (c) of 9.1 ("for a contractive ring map `τ : D → B(D)` with constant term the identity, the ring map `τ^ : B(D) → B(D)` that is `τ` on constants and fixes `T` is an isometric automorphism, and `dist(τ^, id) = dist(τ, C)`", with the locator above), and let the route of 9.2(a) and step 1 of 9.3 cite 9.1(c). Both already have 9.1 on their needs lines, so no line changes and no cycle appears.

## N01 — The reference entry lists six files that no section cites

`## References` says "Files cited:" and lists, among others, `LinearAlgebra/Unitriangular/CoefficientReduction`, `Analysis/Nonarchimedean/Tensor/{Seminorm, Pushout}`, `NormedSpace/HahnBanach`, `BerkovichSpectrum/Idempotents` and `RingTheory/Frobenius/NormedLift`; the 28 files the sections cite do not include them (their content went to the supplier sections, which carry no source line). Drop them from the list, or say "files read".

## N02 — One locator in 3.1 still names a file alone

The route of 3.1(a) cites "OAI26lib RT/CompletedClosure.lean" for the norm of an algebraic element over a trivially normed field; the declaration is `norm_eq_one`. (The other unnamed item of 3.1, "the finiteness of lifts", is an instance without a name in the source, so the words are right.)

## N03 — Two Checks cite sections that the needs lines do not mark

The Check of 3.3 uses TropicalAndBerkovichArithmetic §0.11 and the first Check of 10.3 uses ResolutionInPositiveCharacteristicPartIV §7.1; neither is on the section's needs line or in its Dependencies sentence. A parenthesis "(Check only)" in the Dependencies paragraphs would say so.

## Supplier citations

Citations of the sections the repair changed (2.1, 2.3, 3.2, 5.3, and the two changed units), resolved on main at dde383d.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | TropicalAndBerkovichArithmetic §§0.1, 0.12, 0.13, 0.14, 0.15 | yes | yes | §0.12: restriction `M(completion) → M(A)` a homeomorphism; §0.15: a bounded map `A → H(x)` realises `x` |
| 2.1 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | yes | yes | read in the first round, unchanged |
| 2.3 | AdicSpacesPartII §R0.5; AdicSpacesPartII Layer R0 (§R0.23, added) | yes; R0.23 next free after R0.22 | yes: (d) | |
| 2.3 | PadicFunctionalAnalysis §§2.2 and 2.4 | yes | for nontrivially normed `K`, as the route now says | the general case is the Tau Ceti theorem |
| 2.3 | Tau Ceti `TauCeti.exists_isTOrthogonalBasis_of_dense_span`, `TauCeti.exists_isTOrthogonalFamily_span_image_Iio_eq` | yes, `TauCeti/Analysis/Normed/Module/Bases/CountableType.lean` | yes | `[NormedField K] [CompleteSpace K]`, ultrametric seminormed `E` |
| 3.2 | TropicalAndBerkovichArithmetic §§0.7, 0.8 | yes | yes | compact source, Hausdorff target |
| 3.2 | TropicalAndBerkovichArithmetic §0.9 | yes | yes | `M(f)(x)(a) = x(f(a))` for bounded `f`, continuous |
| 3.2 | TropicalAndBerkovichArithmetic §0.11 | yes | yes | every point of `M(K)` is the norm, any normed field |
| 3.2 | TropicalAndBerkovichArithmetic §0.15 | yes | yes | `H(x)` for a commutative normed ring |
| 3.2 | TropicalAndBerkovichArithmetic §§0.15a, 0.16 | yes | yes | amalgamation; ℓ¹ pushouts of Banach rings, surjective onto the fibre product |
| 3.2 | TropicalAndBerkovichArithmetic Layer 0 (§0.33, added) | this package's unit; 0.33 next free after 0.32 | yes: (c), second clause | `R{X_σ}` ultrametric |
| 3.2 | RestrictedPowerSeries §§0.1, 0.2, 1.1 | yes | yes | §0.2: `restrictedMap` for `‖φ a‖ ≤ C‖a‖` between ultrametric rings; §1.1: Gauss norm multiplicative when the norm of `R` is |
| 3.2 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | yes | yes | |
| 5.3 | AdicSpacesPartII §R0.5; Layer R0 (§R0.23, added) | yes | yes: (a), (b) | |
| TropicalAndBerkovichArithmetic §0.33 | §0.1, §0.12, §0.15, §0.16 (its own) | yes | yes | §0.16 is stated for Banach rings; the unit passes to it through the completion comparison of §0.12, which is on its needs line |
| TropicalAndBerkovichArithmetic §0.33 | AdicSpacesPartII §R0.5 | yes | yes | |
| TropicalAndBerkovichArithmetic §0.33 | Mathlib `isUltrametricDist_iff_forall_norm_natCast_le_one` | yes, `Mathlib/Analysis/Normed/Field/Ultra.lean` | yes | `NormedDivisionRing` |
| ProfiniteCohomologyPartII §1.7 | 1.1, 1.3 (its own) | yes | yes | 1.7 next free after 1.6 |
| Scope | ResolutionInPositiveCharacteristicPartV §2.1 | yes, at the head of its open pull request: "2.1 Cartier frames" | yes | |
| Layers 1–10 (Dependencies) | ResolutionInPositiveCharacteristicPartIV §§1.1–1.3, 2.1, 2.2, 3.1, 3.2, 3.4, 3.5, 5.1, 5.2, 5.4, 5.5, 5.6, 7.1, 7.3, 8.1, 8.3 | yes: accepted design on the board, and its package submission, whose layer headings and 33 numbered section headings equal the design's | yes | clauses reread in the package text: §1.2(c), §2.1(a),(b), §3.5(c),(d), §5.1(a), §5.2(c) and its Checks, §5.5(b), §5.6(a),(b), §7.1(b) and its Check on p-degree `0`, §7.3, §8.3 |
| 4.1 | MetricUltraproductsOfNormedRings §§1.5, 2.4, 2.5, 3.1, 3.4, 5.5 | yes, at the head of its open pull request | yes | bodies opened this round: uniform families, diagonal and families of homomorphisms, `‖1‖` and the ultrametric inequality along a filter, `‖[x]‖ = lim_U ‖x_i‖`, fields, completeness along countably incomplete filters |
| 2.2 | SchemeAndStackFoundations Layer 0 (§0.32, added) | this package's unit; 0.32 is the id the README cites in its text | yes: (b) | every idempotent of `S ⊗_K T` lies in `S_s ⊗_K T`, any field `K`, any commutative `K`-algebras; 2.2 is its case in characteristic `p` |
| 3.3 | TropicalAndBerkovichArithmetic §0.25 | yes | yes | idempotents ↔ clopen subsets by `e ↦ {x : x(e) = 1}` for a separated complete commutative Banach ring with `‖1‖ ≤ 1`; the `R` of 3.3 is complete, ultrametric, with `‖1‖ ≤ 1` |
| 3.3 | TropicalAndBerkovichArithmetic Layer 0 (§0.33, added) | this package's unit | yes: (b) | for the given pushout `R`, the map `b ⊗ c ↦ i(b)j(c)` from `C ⊗_H D` with the product seminorm is isometric with dense image, which is what the route uses with 2.3 |
| 4.1 | RestrictedPowerSeries §§0.1, 1.1 | yes | yes | §0.1: the subring of restricted series in several variables over an ultrametric ring; §1.1: its norm is the Gauss norm |
| 4.2 | TropicalAndBerkovichArithmetic Layer 0 (§0.33, added) | this package's unit | yes: (a) | the pushout of two copies of `M` over `H` among complete ultrametric rings with `‖1‖ ≤ 1` |
| 4.2 | DerivedDeRhamCohomology Layer 0 (§0.27, added) | this package's unit; 0.27 next free after 0.26 | yes: (a) | its last sentence is the case used: one ring map into power series with given constant term and given values on a p-basis |
| 4.3 | TropicalAndBerkovichArithmetic Layer 0 (§0.33, added) | this package's unit | yes: (a) | the pushout of `C_k` and `D` over `H` |
| 4.3 | DerivedDeRhamCohomology Layer 0 (§0.27, added) | this package's unit | yes: (a) | the two perturbations agree on `H`, having the same constant term and the same values on the p-basis `b` |
| 5.1 | PadicFunctionalAnalysis §1.3 | yes | in part, and the rest is on the same needs line | §1.3 proves distance attainment over a discretely valued field and records orthogonal bases over a spherically complete one; the best approximation in a finite-dimensional space over a spherically complete field, which 5.1(b) uses, is Tau Ceti `TauCeti.sphericallyCompleteSpace_of_finiteDimensional` and `Submodule.exists_infDist_eq_dist_of_sphericallyComplete` (`TauCeti/Analysis/Normed/Module/Bases/Orthogonal.lean`), opened at the pin |
| 5.4 | DefectOfValuedFields §4.1; DefectOfValuedFields Layer 4 (§4.2, added) | §4.1 yes; §4.2 this package's unit, 4.2 next free after 4.1 | yes | §4.1: the completion is henselian in height one (second bullet), Krasner's lemma over a henselian field in any height; §4.2: the closure `K̄` of a subfield separably closed in a henselian field is separably closed in it, as step 2 of 5.4 uses |
| 5.4 | DerivedDeRhamCohomology Layer 0 (§0.27, added) | this package's unit | yes: (c) | a finite p-basis of `H` that is p-independent in an algebraic extension `L` is a p-basis of `L`; step 1 of 5.4 reproves this case with (b)'s degree count |
| 5.4 | PadicDifferentialEquationsAndRigidCohomology §RD.0.33 | yes | yes | the completion of an algebraically closed nonarchimedean field is algebraically closed, every characteristic; read in the first round, unchanged |
| 6.1 | AdditivePolynomialsAndWoundUnipotentGroups §§1.1, 1.5 | yes | yes | §1.1: with `p = 0` in `R`, additive = p-polynomial, any set of variables; §1.5: over a field the derivative of `ev(f)` is the constant `a_0`, so separable exactly when `a_0 ≠ 0` |
| 7.1 | DerivedDeRhamCohomology §0.23 | yes | yes | p-bases, `[k : k^p] = p^r` and finiteness of a p-basis exactly when `[k : k^p]` is finite: the p-rank `ρ` of the jet count, with its infinite case |
| 7.3 | DerivedDeRhamCohomology §0.23 | yes | yes | a finite p-basis, whose p-monomials are a `k^p`-basis; step 4 iterates this to the `p^m`-monomials over `k^(p^m)`, `(p^m)^ρ` of them |
| 9.2 | DerivedDeRhamCohomology Layer 0 (§0.27, added) | this package's unit | yes: (a) | existence and uniqueness of the ring map out of `L` into power series with prescribed values on the p-basis `a` |
| DefectOfValuedFields §4.2 | LocalFieldsRamificationPartII §4.1 | yes | yes | continuity of roots of monic polynomials, stated there for every valued field with no height hypothesis; Krasner's lemma in any height is the unit's own §4.1 |

## Adversarial table

| statement | instances | values computed | result |
|---|---|---|---|
| TropicalAndBerkovichArithmetic §0.33, opening | `z = Σ b_i ⊗ c_i`, `w = Σ b′_k ⊗ c′_k`; `1 ⊗ 1` | terms of `zw` bounded by `\|b_i\|\|c_i\|·\|b′_k\|\|c′_k\|`; `\|1 ⊗ 1\|_π ≤ \|1\|·\|1\| ≤ 1`; a seminorm with `\|1\| ≤ \|1\|²` has `\|1\| ∈ {0} ∪ [1, ∞)` | true |
| §0.33(c), first clause | `A = B = C = ℤ`, usual absolute value | `\|n\|_π = 1` for `n ≠ 0` (some term of a decomposition is nonzero, so `≥ 1`; `n = Σ ±1 ⊗ 1`, so `≤ 1`); `M(P)` = the `\|·\|_p^s` (`s > 0`), the trivial one and those with kernel `pℤ`; these are the ultrametric points of `M(ℤ)`; `\|2\|_∞ = 2 > 1` excluded on both sides | true; the refuting instance of the first round now agrees |
| §0.33(c), first clause, proof | `y`, `z` ultrametric over one point of `M(A)`; `x` from §0.16 | `x(n·1) = y(n·1) ≤ 1`, so `x(Σ b_i ⊗ c_i) ≤ max y(b_i)z(c_i) ≤ max \|b_i\|\|c_i\|` | true |
| §0.33(c), second clause | `B` ultrametric with `\|1\| ≤ 1`; `C = ℤ` usual | every ℓ¹ point has `x(n·1) ≤ \|n·1_B\|·\|1_C\| ≤ 1`; a point `z` of `M(C)` over `y` has `z(n·1_C) = y(n·1_B) ≤ 1`, so `\|·\|_∞` on `ℤ` lies over no point of `M(B)` | true |
| §0.33, first Check | `A = B = C` ultrametric | `\|a\|_π ≤ \|a\|·\|1\|`; `\|Σ b_i c_i\| ≤ max \|b_i\|\|c_i\|`, so `\|a\|_π = \|a\|` | true |
| §0.33(b), Check | `K → K × K` diagonal | image closed and proper; the two projections agree on it and differ at `(1, 0)` | true |
| 3.2, Gauss point | `R = ℤ` `p`-adic, `x = \|·\|_p^s`; `f = (p + X)(p − X) = p² − X²` | `γ(x)(p ± X) = max(p^(−s), 1) = 1`; `γ(x)(f) = max(p^(−2s), 1) = 1 = 1·1`; `γ(x)(X) = 1 ≠ 0` = value of the point at the origin | multiplicative; the Check is true |
| 3.2, continuity of `γ` | `f = Σ a_ν X^ν`, `ε > 0` | `0 ≤ max_ν x(a_ν) − max_(‖a_ν‖≥ε) x(a_ν) < ε` for every `x`, the dropped terms having `x(a_ν) ≤ ‖a_ν‖ < ε` | uniform limit of continuous functions |
| 3.2, surjectivity | pushout of `β : C → R{X_σ}` and `C →` completed algebraic closure | both `M(C)` and the spectrum of the closure are one point (§0.11), every point of `M(R{X_σ})` restricts to the norm of `C`; fibre product `= M(R{X_σ})`; (c) second clause applies as `‖n·1‖ ≤ 1` in `R{X_σ}` | true |
| 3.2, `d = d₁∘γ` | `f : R → M`, `i` isometric, `j : N → L` | a contractive map of fields is isometric (`‖j(a)‖ ≤ ‖a‖`, `‖j(a)⁻¹‖ ≤ ‖a⁻¹‖`); `‖j i f_*(Σ a_ν X^ν)‖ = max ‖f(a_ν)‖ = γ(x_f)(Σ a_ν X^ν)` | true |
| 2.1 route and Check | `R = ℤ`, `p`-adic | `‖n·1‖ = \|n\|_p ≤ 1`; points: `\|·\|_p^s` with `s ≥ 1`, kernel `pℤ`; kernel `qℤ` (`q ≠ p`) gives value `1 > p⁻¹` at `p`, excluded | true |
| 2.3 route | `K = 𝔽_p` trivially normed | the Tau Ceti theorem asks `NormedField K`, `CompleteSpace K` only | provider exists |
| ProfiniteCohomologyPartII §1.7, Checks | `S = ½ℤ`; `S = 2ℤ` | `g = e₀₁(½)e₁₂(½)` has entries `½, ½, ¼`: in `G₂(S)`; `g₀₁h₁₂ = ¼ ∉ S`; `e₀₁(½)e₁₂(½)` has corner `¼`; `(gh)₀₂ = 4 + 4 + 4 = 12 ≡ 8` | true |
| 3.3 route | `f′` with `f′∘i = f∘j` on `C`, `f′∘j = f∘j` | `f′(e) = Σ f(j t_k)f(j b_k) = Σ f(i t_k)f(j b_k) = f(e)` when `f(j t_k) = f(i t_k)` | true |
| 4.1 | `n ≤ 1`; step 4 | every frame is `1`, norm `1 ≠ δ`; in an ultraproduct `‖[b]‖ = lim r_m = r`, `‖[v]‖ = δ` | consistent with OAI26lib lines 67–75 and 285–289 |
| 4.3 | source signature | subfields `H, D` of `Z`, `H ≤ C i ≤ D`, completeness of all, all radii and infinite residue ring of `D`, finite separable `D/C i`, `Finite σ`, `Finite τ`, eventual p-basis with bound `a` | agrees with OAI26lib lines 589–605, with the README and with the Lean statement |
| 5.1(a) | root `s` of `T^(p^n) + Σ G_i(1)T^(r_i) − c` | `u = s^(p^n)`: `c − Σ G_i(u) = c − Σ s^(r_i)G_i(1) = u` | true |
| 5.3, "for every `ε > 1`" | `p = 2`, `K` the perfect closure of `𝔽₂((t))`, `M = K(c)`, `c² − c = t⁻¹`, `g = e₀₁(c)` | `f′(c) − f(c) ∈ {0, 1}`: hypothesis holds; `a_n = Σ_(k≤n) t^(−1/2^k)` has `‖c − a_n‖ = ‖t‖^(−1/2^(n+1)) → 1` from above; an `a ∈ K` with `‖c − a‖ ≤ 1` would need the exponents `−1/2^k` for all `k` | true, and `ε = 1` cannot be claimed |
| 6.1(c) | `A = (1, X)`, `B = (0, c)` and the reverse | `y_(A·B) = c⁻¹(T^p) = y_B(y_A)`; reverse: `(c⁻¹(T))^p = (c^(p))⁻¹(T^p)`; in general `c_A^(q_B)(y_A^(q_B)) = (c_A(y_A))^(q_B) = T^(q_A q_B)` | true |
| 6.2, `‖α_A(f)‖ = ‖f‖^q` | `‖a_m‖ = 1 − 1/(m + 2)`, `A = (0, X + X^p)` | coefficient of `T^m` in `Σ a_k(T + T^p)^k` is `a_m` plus terms of norm `≤ ‖a_k‖ < ‖a_m‖`, `k < m`: supremum `1` | true; OAI26lib `norm_twistedMap` |
| 7.1 | `k = 𝔽_p`, `n = N = 2`, `d = 0`; `k = 𝔽_p(s)` | `J = 2·2·2 = 8`, `Λ = p⁸`; `J = 8p²`; source `m·(n·(n·(p^m)^ρ))` | agrees with OAI26lib lines 62–69 |
| 7.2 | `e₀₁(T + T^p)`, `t = 1, 2`; `e₀₁(T²)` | `dec_1 = e₀₁(T)`, `H = e₀₁(T)`; `dec_2 = 1`, `H = v`, degree `p ≤ p²`; index `2` is no multiple of `p^t` for `p^t > 2` | true |
| 7.3 | `e₀₁(T^p)` over `𝔽_p`, `m = p` | twist `0` forces `deg c ≤ 1` and `T^p = E₀₁ + H₀₁` with `T^(p+1) ∣ E₀₁`, `deg H₀₁ ≤ 1`: impossible; twist `1`: `E = 1`, `H = v`, weighted degree `p ≤ p`; `J(p, 2, 𝔽_p, p) = 4p` | true |
| 7.4 | `v = e₀₁(y)`, `y = Σ (−1)^i T^(p^i)`, standard action of `U₂`, `w = (x₀, x₁)`, `x₁ ≠ 0`, `A = (0, X + X^p)` | `α_A(v) = e₀₁(T)`; `v⁻¹·(C∘w) = (x₀ − y x₁, x₁)` over `P_A`; `e = 1`, `B` the identity: `v⁻¹` over `P_A` | consistent |
| 8.1 | source signature | domain `R`, denominators in `B`, `y ∈ B[X, y^p]` with coefficients eventually in `I`, `z ∈ R[X, y]` with coefficients in `B` | agrees with OAI26lib lines 183–186 (`IsDomain` at line 133) |
| 9.2 | constant motion | `β = ι_*`, `χ = C`, `Y′ = C(Y)`: `β∘C = C∘ι = χ`, `β(1)·Y′ = C(Y) = χ(Y)`, `C(a_i) = Σ β(C(c_j))Y′_j`, `c₀ = 0`; in the source the constructed square has no constant term (`forms_lin`, line 406) | true, "one can be chosen with `c_0 = 0`" supported |
| 9.3 | source signature | Tate subrings `A`, `B`, reflection of membership, the two distances `< 1`, `β(A) ⊆ B`, `χ(L) ⊆ B`, scales | agrees with OAI26lib lines 415–421 |
| 10.1, 10.2 | source structure `Motion`; route of 10.2 | fields: integral substitution, motion with trivial reduction, Tate on the `X_i`, ratio with constant term `1`, norm `≤ 1`, `ratio⁻¹·τ(g)` over the Tate ring; `(vh)⁻¹τ(g) = h⁻¹(v⁻¹τ(g))` over `T_A′`, `red(vh) = red(v)·red(v)⁻¹e(y) = e(y)` | agrees with OAI26lib lines 54–63, 397–398, 409–417 |
| DerivedDeRhamCohomology §0.27(a) | `x^e·x^(e′)` with a carry; tower | `g` of the product is `(lift of f(Π x_i^carry))^p·y^rem`, and `Π y_i^carry` is such a lift; for `j ∈ J^(p^k)`, `j^p ∈ J^(p^(k+1))` | true |
| DefectOfValuedFields §4.2 | degrees; `ℚ ⊆ ℚ_p` | `[K̄(β) : K̄] ≤ deg g = deg f = [K̄(x) : K̄]` with `x ∈ K̄(β)`; `p² < 1 + p² < (p + 1)²`; "fourth bullet" and "first Check" of §4.1 counted: correct | true |
| AdicSpacesPartII §R0.23(a), (b) | one step; `v ≠ 0` | `‖u − λ(u)λ(v_j)⁻¹v_j‖ ≤ max(‖u‖, ‖v_j‖·\|λ(u)\|/\|λ(v_j)\|) ≤ ‖u‖` by the choice of `j`; `‖v‖‖w‖ ≤ max \|c_i\|‖v‖‖w_i‖ ≤ max ‖v_i‖‖w_i‖` | true |
| SchemeAndStackFoundations §0.32 | `K[x]/(x²)`; `ℚ(i) ⊗ ℚ(i)` | `a + bx` has minimal polynomial `(X − a)²` for `b ≠ 0`; `(i ⊗ i)² = 1`, so `e = (1 − i ⊗ i)/2` is idempotent | true |
| `frameNorm`, `HasSeparatedBranches` (Lean) | `n = 0`; `C = ⊤` | `frameNorm 1 = 1` closes by `simp [frameNorm]`; over `⊤` every frame has separated branches (the maps agree everywhere) | definitions behave as the README says |
| hypothesis `IsSeparable H z → z ∈ H` (Lean) | `z` transcendental over `H` | `minpoly = 0`, not separable: no condition | agrees with "separable over `H`" |

## Verified sound

- Elaboration: `lake env lean` on `packages/ResolutionInPositiveCharacteristicPartVI/Suggested.lean` gives four warnings, all "declaration uses `sorry`" (lines 172, 196, 223, 244), nothing else. No `set_option`, no sorried data, 253 lines; the file is unchanged since the first round.
- One-tactic probe on all four sorried theorems with `simp`, `rfl`, `infer_instance`, `trivial`, `exact?` and `aesop`: none closes. No padding.
- Headline theorems of the Summary: algebraic frames (5.4: `exists_algebraic_frame`, `exists_algebraic_frame_of_isAlgClosed`) and frame gaps (4.3: `not_strictAnti_of_frame_gap`), with 4.2 (`norm_frame_ratio_le_one`), are stated; 8.4, 10.3 and 10.4 are named in the module docstring as not statable. Checked at the pins: no additive substitutions, coefficientwise reduction of bounded series, motions, defect fields or Cartier data in Mathlib or Tau Ceti. The Lean `FrameAction` has the six fields of the source's structure (OAI26lib AR/FrameAction.lean lines 43–55) and of ResolutionInPositiveCharacteristicPartIV §5.1.
- Backticked names the README gives this roadmap: 13 of 13 declared. Library names added by the repair opened at the pins (table above); the others were opened in the first round and the text naming them is unchanged.
- Sample of sources, fifteen targets read in OAI26lib (commit 25d68c0): 1.1 (UT/Superdiagonal.lean lines 33–37, 81–100, 126, 161–166), 2.1 (NA/BerkovichSpectrum/SpectralRadius.lean lines 110–113; AR/BranchDistance.lean lines 323–325), 2.2 (NA/Tensor/Idempotent.lean lines 101–103), 3.3 (AR/BranchDistance.lean lines 563–585), 4.1 (AR/FrameRatios.lean lines 67–75, 285–289), 4.3 (lines 589–605), 6.2 (AS/Integral.lean lines 31–35, 159, 346, 362, 371; AS/Reduction.lean lines 45, 56, 109–111, 117), 7.1 (AR/Decimation.lean lines 45–69, 104), 7.2 (lines 183–187, 216–218, 238–239, 252–253, 283–285), 7.3 (AR/JetCancellation.lean lines 40–41, 331–336), 8.1 (RT/PowerSeries/PolynomialReduction.lean lines 34–38, 69–70, 183–186), 9.2 (AR/Newton.lean lines 58–60, 236–245, 298–310, 351–355), 9.3 (lines 415–421), 10.1 (AR/FrameRatioCriterion.lean lines 54–63, 113–114, 337–338, 397–398), 10.2 (lines 409–417). Hypotheses and conclusions agree with the README in each. The author flagged no locator as unverified.
- Locator names: every declaration name on the 42 OAI26lib locators was searched in the file it is attributed to: 128 names found, none missing.
- Needs against Dependencies: for each of the 33 sections, the cross-roadmap citations of its text were compared with its needs line and its Dependencies sentence (115 citations): nothing missing but the Check-only and comparison citations of N03 and of 5.1, 7.1 and 7.2 (comparisons, named in the supplier contracts as such).
- Supplier additions: six units, ids still the next free ones on main; none carries a record line, a gap, or a source line beyond the Stacks tags the README's references give. No `gap:` token and no "must provide" anywhere in the package. No process words, pull-request numbers, machine paths or LaTeX delimiters in the README, the Lean file or the units.
- Dependency check: `depcheck: 135 roadmaps, 665 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Section check: 0 findings against main at dde383d, the citations of MetricUltraproductsOfNormedRings being read at the head of the open pull request that adds it.
- Duplication audit: no target of the README is stated by Mathlib, Tau Ceti or a roadmap I could read; searches by object over main and the open heads for additive substitutions, branch distances, polynomial translation ratios, formal additive homomorphisms of `U_n`, Tate subrings at `p`, contractive pushouts and the Gauss point over a spectrum point found no other owner. Second copy: none (the roadmap is not on main). No open pull request changes this roadmap or drops an id it cites. The ids only open work defines are the three of C05 of the first round.
- Overlap check: read MetricUltraproductsOfNormedRings, ResolutionInPositiveCharacteristicPartV, AdditivePolynomialsAndWoundUnipotentGroups, and ResolutionInPositiveCharacteristicPartIV in its package text; shared objects: the distortion of a finite p-basis, owned by MetricUltraproductsOfNormedRings §6.5 and ResolutionInPositiveCharacteristicPartIV §3.1; additive series, owned by AdditivePolynomialsAndWoundUnipotentGroups §1.6; Cartier frames of an algebra and p-bases of local rings, owned by ResolutionInPositiveCharacteristicPartV; lifts to bounded series along a p-basis of distortion one, owned by ResolutionInPositiveCharacteristicPartIV §3.5(d), of which DerivedDeRhamCohomology §0.27(a) is the form without norms, as the scope section says. CompactOperators and MotivesAndAlgebraicCyclesPartII, the remaining names of the lists, were not read in full: the searches by object over main found none of this roadmap's objects in them.
- Downstream use: 4.3 (from the Downstream consumers and the filed "Why it matters"), 9 clauses: complete algebraically closed `Z` → Mathlib; complete subfields → Mathlib `IsComplete`; all radii, infinite residue ring → Tau Ceti unit ball; finite separable `D/C_i` → Mathlib; orthonormal p-basis and distortion → ResolutionInPositiveCharacteristicPartIV §3.1; p-spanning → DerivedDeRhamCohomology §0.23; frame action and wound reduction → ResolutionInPositiveCharacteristicPartIV §§5.1, 5.2; separated branches → 3.1; conclusion → Mathlib `StrictAnti`. Stated in Lean; a scratch statement over `C = ⊤` elaborated against it.
- Downstream use: 5.4, 7 clauses: spherically complete `D` → Tau Ceti; contractive `f` → Conventions; p-spanning `b` → DerivedDeRhamCohomology §0.23; orthonormal p-basis `x` → ResolutionInPositiveCharacteristicPartIV §3.1; `H` → Mathlib `Subfield.closure`; wound reduction → ResolutionInPositiveCharacteristicPartIV §5.2; algebraic entries → Mathlib `IsAlgebraic`. Stated in Lean.
- Downstream use: 8.4, 8 clauses: motion with trivial reduction → ResolutionInPositiveCharacteristicPartIV §2.2; scales and shifts → hypotheses in the statement; integral additive substitution, `P_A`, `α_Ā` → 6.1, 6.2; frame norm → ResolutionInPositiveCharacteristicPartIV §1.2; `red` → its §2.1; polynomial translation ratio → 7.1; wound reduction → its §5.2; spherical completeness → Tau Ceti. Not statable at the pins.
- Downstream use: 10.3 and 10.4, 6 clauses: defect field and complete coordinate basis → ResolutionInPositiveCharacteristicPartIV §7.1; Cartier data, basis change, data, Plücker action → its §§8.1, 8.3; `T_A`, `P_Ā`, reduction → 6.2; formal additive homomorphism and `Λ` → 7.1; `dist(τ, C)` → its §2.2; wound reduction → its §5.2. Not statable at the pins.
- Summary and end goal: the first paragraph names the two end goals and the chain as the filed "Why it matters" gives them; DivisorClassesOnSurfacesOverFiniteFields, read at the head of its open pull request, states both given named inputs.
- Core key: `metadata.toml` has `topic = "math.AG"` and `core = true`.
- Filed text: 16 sections compared (§§1–16 of board issue 40830, with its scope, conventions and "Why it matters"); departures: none. The one statement that differs from the filed wording is clause (c) of the filed addition to TropicalAndBerkovichArithmetic, which the repair's report records as `corrected: F01`; I checked it against that finding: the filed clause is the one the first round refuted on `ℤ`, and the new clause is true (table above). Filed §13(ii) and (iii), §14, §15 and §16 were reread beside 9.2, 9.3, 10.1–10.4: same hypotheses, same statuses.

## Not verifiable

- ResolutionInPositiveCharacteristicPartIV is an accepted design and an open package submission on the board, not yet a roadmap the tools read; I checked the cited sections in the package text, which a repair may still change.
- The proofs inside OAI26lib were not built or checked; statements and hypotheses were read.
- LeanSearch returned errors for the library near-match list; the duplication audit rests on Loogle's leads and on searches of the pinned sources by object.
- Automatic checks set aside as false positives: the citation lead that no roadmap ResolutionInPositiveCharacteristicPartIV exists (it is on the board, earlier in the merge order); the leads that ProfiniteCohomologyPartII §1.7 and TropicalAndBerkovichArithmetic §0.33 do not exist (they are this package's additions); the leads on `FrameAction.WoundStabilizer` and `FrameAction.WoundReduction` (declared in the package's Lean file).

## Source issues

- none

## For the human reviewers

- Licence: the four theorems of `packages/ResolutionInPositiveCharacteristicPartVI/Suggested.lean` have the names, and nearly the binder names and statements, of declarations of github.com/openai/math (lean/OAI/AlgebraicGeometry/Resolution/Arcs/FrameRatios.lean and AlgebraicFrames.lean), Apache-2.0 with an unfilled copyright placeholder.
- Order: ResolutionInPositiveCharacteristicPartIV, the main supplier, is still only on the board (accepted design, package submitted); this package's needs lines leave its sections to the Dependencies paragraphs until the tools can read it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "2f3fdf37f55cc637d9ef8965f5fb1457641ec8cb", "job": "REV-PKG-ResolutionInPositiveCharacteristicPartVI~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
