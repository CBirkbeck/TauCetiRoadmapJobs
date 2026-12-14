# Review of PPartitionsAndBinomialPosets (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. A Check of §3.2 says the product `𝔹 × 𝔹` is not binomial, but it is the boolean poset of a disjoint union and is binomial; the Summary writes `∂^p = ε ε*`, which under the README's own composition convention is `ε ∘ ε*` and fails on the four-element N-shaped poset; the bijection between standard tableaux and linear extensions of §4.3 is also a target of TableauCombinatorics §2.2 in the same pull request; and the roadmap defines its scope as a run of sections of one textbook, the only source with a locator. There are eight small corrections and two format notes, none blocking; scope and licence questions are left for the human reviewers.

## R01 (P2) — The last Check of §3.2 says `𝔹 × 𝔹` is not binomial; it is binomial, with `B(n) = n!`

A reader takes from this Check that products of binomial posets fail to be binomial for the reason given, and an implementer who tries to prove it as a negative control cannot. In the Check of 3.2 (line 489): "The plain product `𝔹 × 𝔹` is not binomial (the non-example of §3.1 embeds in it)". For `𝔹 = Finset α`, the map `(S, T) ↦ S ⊔ T` is an order isomorphism of `Finset α × Finset α` with the product order onto `Finset (α ⊕ α)`, which is example (b) for the infinite type `α ⊕ α`. Concretely, the two intervals of length 2 that separate `ℕ × ℕ` do not separate here: `[(∅, ∅), ({a}, {b})]` and `[(∅, ∅), ({a, b}, ∅)]` each have 2 maximal chains. An order embedding of `ℕ × ℕ` proves nothing, since it does not carry intervals to intervals.

The smallest repair keeps the point of the Check: "`𝔹 × 𝔹` is binomial with `B(n) = n!`, not `(n!)²`: the 2-interval `[(∅, ∅), ({a}, {b})]` has 2 maximal chains, while in `𝔹 ∗ 𝔹` every 2-interval has 4"; or use `ℕ × ℕ` against `ℕ ∗ ℕ ≃o ℕ` as the pair that shows the equal-grade condition is needed.

## R02 (P2) — The Summary's `∂^p = ε ε*` is false under the README's own convention for composing operators

The Conventions say operators "are composed as functions, `(φ ∘ ψ)(w) = φ(ψ(w))`", and §4.2 accordingly states `∂^p = ε* ∘ ε`, adding "(Stanley's `∂^p = ε ε*`)". The Summary (line 35) gives Stanley's right-operator form with no such note: "`ε² = 1`, `∂^p = ε ε*` with `ε*` the dual evacuation". Read as the README defines products of operators, this says `∂^p = ε ∘ ε*`, which is `∂^(−p)`. The two differ: on the poset `{a < c, b < c, b < d}` (five linear extensions, `p = 4`) I computed, with promotion by sliding and both evacuations by their definitions, `∂⁴ = ε* ∘ ε` on all five extensions and `∂⁴ ≠ ε ∘ ε*`. (The third identity is unaffected: `∂ ∘ ε = ε ∘ ∂⁻¹` holds in either order.)

Write `∂^p = ε* ∘ ε` in the Summary, as §4.2 and the Lean statement do, or say there that the three identities are in Stanley's right-operator notation.

## R03 (P2) — The bijection between standard tableaux and linear extensions of the cell poset is a target here (§4.3) and in TableauCombinatorics §2.2

Two roadmaps of this pull request each ask for the same construction, so an implementer cannot tell which owns it. In 4.3 (lines 665–667): "Prove that `T ↦ T⁻¹` … is a bijection from `TauCeti.StandardYoungTableau λ` onto `LinExt λ.cells`". `TauCetiRoadmap/TableauCombinatorics/README.md`, §2.2 (lines 313–316), has: "Construct the equivalence between standard tableaux of shape μ and the linear extensions of the cells of μ under the product order, in the sense of SymmetricFunctions §5.2 …; it is the inverse of the labelling", and its `Suggested.lean` states it (`nonempty_standardYoungTableau_equiv_linearExtension`). The Scope section here does not mention that roadmap.

Give the object one owner. The smallest change is on this side: in 4.3 cite TableauCombinatorics §2.2 for the equivalence, add it to the `*Needs:*` line and to the supplier contracts, and keep here only what is new (promotion and evacuation under the equivalence). TableauCombinatorics names this roadmap only in its scope paragraph and needs nothing from it, so the citation creates no cycle. The other direction (TableauCombinatorics cites §4.3 here) works too.

## R04 (P2) — The roadmap defines its scope as a run of sections of one textbook, which is its only source with a locator

A roadmap's organisation has to come from what its targets need, and it may not present itself as a source's chapter. The Summary opens (lines 3–4): "This roadmap builds the enumerative theory of finite and locally finite partially ordered sets in the second half of Chapter 3 of Stanley's *Enumerative Combinatorics*, volume 1", the scope section owns material by book section and excludes "EC1's exercises", and all 42 lines that carry a source locator cite EC1 (one of them also EC2); the four research papers in the References are cited by no section. Set beside the book's contents the pairs are, in the same order: Layer 1 ↔ §§3.12–3.13; Layer 2 ↔ §3.15, with 2.1, 2.2, 2.3, 2.4 ↔ §§3.15.1, 3.15.2, 3.15.3, 3.15.4; Layer 3 ↔ §§3.18–3.19 (3.1–3.4 ↔ §3.18, 3.5 ↔ §3.19); Layer 4 ↔ §3.20; the sections skipped (§§3.14, 3.16, 3.17) are those other roadmaps own.

The `*Needs:*` lines force part of this: 1.3 before 2.3, 1.2 and 1.4 before 3.5, and the chains 2.1 → 2.2 → 2.3 → 2.4 and 3.1 → 3.2, 3.3 → 3.4, 3.5. They do not force the rest. Layer 4 needs nothing from Layers 1–3 (only SymmetricFunctions §5.2); Layers 2 and 3 are independent of each other; 1.1 is needed by no later section (3.4 uses the pair polynomial of EulerianPosetsAndCdIndex §1.1, not `Z(P, x)`); the Jordan–Hölder part of 1.3 (Cor. 3.13.2) is needed by none.

The smallest reorganisation that makes the plan the roadmap's own: (a) state the scope by its objects and delete the clause that defines it as the second half of the book's chapter, and the exclusion of the book's exercises; (b) place the label-word facts of 1.3 that only 2.3 uses in Layer 2, and rank selection (1.2, 1.4) with its one consumer 3.5, or say in a sentence what later target 1.1 and Cor. 3.13.2 serve; say in one sentence why promotion and evacuation, which depend on nothing else here, belong to this roadmap, or split them off; (c) support the main results from further sources with locators. Two that I read: R. P. Stanley, *Promotion and evacuation* (Electron. J. Combin. 16(2) (2009), #R9; arXiv:0806.4717v2), Theorem 2.1 (p. 4) for Theorem 3.20.1 and Lemma 2.2 (p. 6, stated in a monoid) for the word identities of 4.1; I. M. Gessel, *A historical survey of P-partitions* (arXiv:1506.03508), §7.1, equation (7.1), for the reciprocity of order polynomials of 2.3 and, in the paragraph after it, the graded case of Cor. 3.15.18. The first is already in the References without a locator.

## C01 — The poset in the first Check of §1.2 is `B_3` itself, not "the face poset of a hexagon"

At `S = {1, 2}` the poset `P_S` with `0̂`, `1̂` adjoined is `B_3` again (three atoms, three coatoms): its Hasse diagram between the bounds is a hexagon, but the face poset of a hexagon has twelve proper faces, and the counts `−1 + 6 − 6` in the same sentence (lines 200–201) are those of `B_3`. Say "is `B_3` again" or "whose proper part has a hexagon as Hasse diagram".

## C02 — The module docstring says the flag vectors have no Lean form in an importable file, but the file imports one

`Suggested.lean` (lines 32–36) says the flag vectors of EulerianPosetsAndCdIndex §1.2 "have no Lean form in an importable file and are restated below". `TauCetiRoadmap/EulerianPosetsAndCdIndex/Suggested.lean` declares `flagF` and `flagH` with the same bodies, and this file imports that module (line 5) and already opens `numChains` and `zetaPoly` from it. Use the imported definitions, or correct the sentence to say why they are restated. (The sentence is right for the `(P, γ)`-partitions and linear extensions of SymmetricFunctions §5.2.)

## C03 — The docstring calls the sliding definitions of promotion and evacuation "not statable at the pins"; they need only finite posets

`Suggested.lean` defines `promotion`, `evacuation` and `dualEvacuation` as words in the `τ_i`, so `promotion_evacuation` is Lemma 3.20.2 transported along `τ`, and the step that makes it Schützenberger's theorem (the first bullet of 4.2: sliding promotion equals the word `δ_(p−1)`) is not stated. The reason given (lines 38–39) is not a missing carrier: the sliding definition of 4.2 uses covers and least positions in a finite poset, all available at the pin. Either state sliding promotion and its equality with `promotion`, or say in the docstring that the word forms are taken as the definitions and that the equality with sliding is a README target.

## C04 — §3.3 states reduced functions over a commutative semiring; the Lean file states them over a commutative ring

In 3.3 (lines 494–500) reducedness, (3.90) and Theorem 3.18.4(a) are "over every commutative semiring". In `Suggested.lean`, `IsReduced` asks `[AddCommGroup K]` and `IsBinomialPoset.isReduced_mul` asks `[CommRing K]`, and its docstring says "over any commutative ring". Bring the two to one generality.

## C05 — (3.54) is stated only for `S ⊆ [n − 1]`, though it holds for every finite `S` and the source states it for `S ⊆ [0, n]`

In 1.2 (line 180) and in `flagH_eq_mu` the identity `β(S) = −(−1)^(#S) μ(0̂, 1̂)` is restricted to `S ⊆ [n − 1]`. The route's own argument (Hall's theorem on chains with grade set inside `S`) uses no such restriction, and EC1 p. 335 has none. Two instances outside the range, on the two-element chain: `S = {0}` gives `β = 0` and `μ = 0` (a three-element chain); `S = {2}` gives `β = −1` and `−(−1)·(−1) = −1`. State it for every finite `S`.

## C06 — The last sentence of §4.3 deduces a statement that SchurWeyl §7.2 already proves

"Deduce from Theorem 3.20.1 that tableau evacuation is an involution" (lines 670–671) reads as a new target, but RepresentationTheory/SchurWeyl §7.2 asks to prove that Schützenberger evacuation on standard tableaux of straight shape "is an involution preserving shape". Say that the comparison gives a second proof of that statement, so that the owner is clear.

## C07 — `promotionCoxeterMatrix` is used by no statement

`Suggested.lean` defines the Coxeter matrix of `G_p` (line 429), but no theorem mentions it: the homomorphism `G_p →* Equiv.Perm (LinExt P)` of 4.1 is not stated. As it stands the definition asks an implementer for nothing. State the homomorphism (the relations `tau i ∘ tau i = id` and the commutation for `i + 1 < j`, or the lift itself), or drop the definition and keep the target in the README.

## C08 — The description lists (3.51) among printed statements that are false, and gives the roadmap's source as EC1 §§3.12–3.20

Under "Corrections to the book" the description names "(3.51) (only for `n ≥ 2`)". EC1 p. 333 defines `Z(P, n)` as a count of multichains only for `n ≥ 2` and extends it as a polynomial, so there is nothing to correct; the README's Check that the count fails at `n = 1` is right and is not a correction of the book. In the table of new roadmaps, "EC1 §§3.12–3.20" would read "EC1 §§3.12–3.13, 3.15, 3.18–3.20": the README's scope section leaves §§3.14, 3.16 and 3.17 to other roadmaps.

## N01 — A Mathlib pull-request number and a name that exists only in it stand in the README

Lines 91–92 and 741–742 cite "Mathlib's open PR #46603" and `Fintype.linearExtensions`, which is not in the pinned Mathlib; the sentence will be out of date when that pull request merges or closes. Describe the object in prose (bijections `σ : P ≃ Fin p` with `a < b → σ a < σ b`) without the number, and keep code font for names at the pin.

## N02 — Form of `Suggested.lean`

The header imports four other roadmaps' `Suggested` modules (lines 5–8) beside the Mathlib and Tau Ceti modules; two signatures carry a `letI` (`chainCount_succ_eq_numChains`, `flagH_eq_mu`), where an instance binder would do; `flagF_submodule` and `flagH_submodule` take `[Fintype F]` beside `[Field F]`, where `[Finite F]` with `Nat.card F` is the usual form; `orderPoly_eval` and `IsBinomialPoset.bijOn_phi` have no docstring; and the local `IsReduced` hides Mathlib's `IsReduced` (reduced rings) inside the namespace.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `Z(P, x)`, Prop. 3.12.1 | point; 2-antichain; empty; 3-chain; `B_3`; digon | `Z = 1`; `2`; `0`; `3 + 3(x−2) + C(x−2, 2)`, `Z(2) = 3`, `Z(3) = 6`, `Z(1) = 1`; digon `2x² − 2x + 1`, `Z(2) = 5` | agrees with EC1 p. 333 | none |
| 1.1 Lean `stanleyZeta_eval_one` | empty chain term `j = 0` | `−1 + 1` cancels; remaining terms `(−1)^(#C−1)` | matches README | none |
| 1.2 flag vectors, (3.53), (3.54) | `B_3`, `S = {1}`, `{1,2}`; 3-chain; 2-chain with `S = {0}`, `{2}`; `S = ∅` | `β = 2`, `1`; `0`; `β = 0, μ = 0`; `β = −1, μ = −1`; `β = 1, μ = −1` | true; holds for all finite `S` | C01, C05 |
| 1.3 label words, Cor. 3.13.2 | 2-chain; 3-antichain | words `01` / `10`, descent sets `∅` / `{0}`; `β({1}) = 2` from `102`, `201` | agrees with EC1 pp. 336–337, 346 | none |
| 1.4 Thm. 3.13.3 | `n = 2`, `S = {1}`; `n = 3`, `S = {1}` | `α = Q + 1`, `β = Q`; `α = Q² + Q + 1`, `β = Q + Q²` (inv 1 and 2) | agrees | none |
| 2.1 Lemma 3.15.4, Thm. 3.15.5 | 2-chain natural and reversed; 2-antichain | `1/((1−x_t)(1−x_s x_t))`; numerator `x_t`; sum of two terms `= 1/((1−x_s)(1−x_t))` | agrees; exponent bookkeeping `s_i`, `s_(j+1)` rederived | none |
| 2.2 Thm. 3.15.7 (comaj), 3.15.8 | chain `a<b<c`, `γ = (1,2,0)`; `{a<c, b<c}`; 2-antichain; `p = 0` | `W = x`, not `x²`; `W = 1 + x²`, `a(2) = 3`; `Σ m² x^m = (x+x²)/(1−x)³`; `1 ≠ x` | true with `p ≥ 1` for 3.15.8 | none |
| 2.3 Lemma 3.15.9, Thm. 3.15.10, (3.67), Cor. 3.15.12 | 2-chain; point; `p = 0`; lemma of QuasipolynomialsAndEhrhartTheory §1.1 at `f = 1`, `f = m` | both sides `x_s x_t²/((1−x_t)(1−x_s x_t))`; `x/(1−x)`; `1 = 1`; `x = x`, `−x = −x`; `C(m,2) = C(−m+1, 2)` | true; Cor. 3.15.12 holds at `p = 0` too | none |
| 2.4 Cor. 3.15.13, Thm. 3.15.16, Cor. 3.15.18 | `{a<c, b}`; `{a<c, b<c}`; `{a<b<d, c<d}`; `{a<b} ⊔ {c}`; `p`-chain | `W = 1+x+x²`, degree `3 − 1`; `1 + x²` palindromic; `1 + x² + x³` not palindromic, δ-chain fails; `Ω(−2) = −2 ≠ −1`; `Ω(−p) = (−1)^p` | agrees; height convention consistent with comaj | none |
| 3.1 binomial posets, (3.89) | `ℕ × ℕ`; disjoint chains over `0̂`; `𝔹`, `n = 2` | 2 and 1 maximal chains; no infinite chain; `2·1·1 = 2` | agrees with Def. 3.18.2 | none |
| 3.2 examples | Veronese of `𝔹`, `k = 2`; `𝔹(2)`; `𝔹 × 𝔹` | `1`, `6`; `3 = [2]_2!`; both 2-intervals have 2 maximal chains, `≃o Finset (α ⊕ α)` | last Check false | R01 |
| 3.3 Thm. 3.18.4, Prop. 3.18.5 | `𝔹`; `ℕ`; `ℕ × ℕ` | `μ(n) = (−1)^n`; `1, −1, 0`; `ζ² = 4` and `3` | agrees; inverse reduced by recursion over any ring | C04 |
| 3.4 chain enumeration | `ℕ`; `𝔹` | `c(n) = 2^(n−1)`; `d = 1,0,1,1,2,3`; `c = 1,1,3,13,75`; `d = 1,0,1,1,7` | agrees with Examples 3.18.6–3.18.11 | none |
| 3.5 Lemmas 3.19.1–3.19.2, Prop. 3.19.4 | `k = 1`; `k = 2`, `n = 3`; `q = 1`, `k = 2`; `n = 1`, `n = 0` | Gauss sum `= 1`; `−(q+q²) + (1+q+q²) = 1`; `x + x²/2 − 2x³/6 − 5x⁴/24`; `μ = −1` gives `1`; `n = 0` fails, so `n ≥ 1` needed | true; cleared form rederived from the series | none |
| 4.1 `τ_i`, Lemma 3.20.2 | `j = 0, 1, 2` in a free product | `1`; `τ_0² = 1`; `(τ_0τ_1)³ = τ_0τ_1τ_0 · τ_1τ_0τ_1`; `δ_2γ_2 = γ_2δ_2⁻¹` | agrees with EC1 p. 376 | none |
| 4.2 Thm. 3.20.1; Lean `promotion`, `evacuation`, `dualEvacuation` | nine posets with 3–5 elements, all linear extensions | sliding equals word for `∂`, `ε`, `ε*`; `ε² = 1`, `∂^p = ε* ∘ ε`, `∂ ∘ ε ∘ ∂ = ε` hold; `∂^p = ε ∘ ε*` fails on N | Lean and §4.2 true; Summary's form not | R02 |
| 4.3 tableau evacuation | `λ = (2,1)` | `τ_0 = id`, `ε = τ_1` exchanges the two tableaux | agrees; equivalence also in TableauCombinatorics §2.2 | R03, C06 |
| Headline: reciprocity (`prod_X_mul_ratGF_complLabel`, `orderPoly_complLabel`) | as 2.3 | as 2.3 | stated, elaborates | none |
| Headline: binomial calculus (`isReduced_mul`, `phi_mul`, `bijOn_phi`, `sum_gaussPoly_periodicDescentPoly`) | as 3.3, 3.5 | as 3.3, 3.5 | stated, elaborates | C04 |
| Headline: Schützenberger (`words_relations`, `promotion_evacuation`) | as 4.1, 4.2 | as 4.2 | stated in word form | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | EulerianPosetsAndCdIndex §1.1 | yes | yes | `c_k`, `Z(a, b; x)`, values at `±m`, Hall |
| 1.1 | EulerianPosetsAndCdIndex §2.6 | yes | yes | monotone maps `Fin m → P` number `Σ W_i m^i` |
| 1.2 | EulerianPosetsAndCdIndex §§1.1, 1.2 | yes | yes | `α`, `β` by grade sets |
| 1.2 | GradedPosetsAndGeometricLattices §1.1 | yes | yes | lengths of maximal chains of intervals |
| 1.2 | MobiusFunctionsOfLattices §6.2 | yes | yes | its route computes `β([n−1]) = (−1)^n μ` |
| 1.3 | SymmetricFunctions §5.2 | yes | yes | labelled posets, linear extensions |
| 1.3 | MobiusFunctionsOfLattices §6.3 | yes | yes | flag h-vector of lower sets by descent sets |
| 1.3 | PermutationStatistics §§1.1, 2.1 | yes | yes | zero-indexed `descentSet`, `β_n(S)` |
| 1.3 | EulerianPosetsAndCdIndex §1.2 | yes | yes | |
| 1.4 | GradedPosetsAndGeometricLattices §1.4 | yes | yes | finite-dimensional `V` |
| 1.4 | MatricesOverFiniteFields §§1.2–1.3 | yes | yes | complete and partial flag counts |
| 1.4 | SieveMethodsAndRookTheory §1.4 | yes | yes | (2.20) in `ℤ[q]` |
| 1.4 | PermutationStatistics §§1.1, 1.2, 5.1 | yes | yes | `List.qMultinomial` |
| 1.4 | EulerianPosetsAndCdIndex §1.2 | yes | yes | |
| 2.1 | SymmetricFunctions §5.2 | yes | yes | fundamental theorem over linear extensions |
| 2.2 | PermutationStatistics §1.1 | yes | yes | |
| 2.2 (route) | OrderAndChainPolytopes §2.1 | yes | yes | natural labellings only, shifted by one |
| 2.3 | QuasipolynomialsAndEhrhartTheory §1.1 | yes | yes | `invVars`, `frac`, Lemma 3.15.11 over a commutative ring |
| 2.3 | HadamardProductsAndDFiniteSeries §2.3 | yes | yes | `K` a field; used over `ℚ` |
| 2.4 | GradedPosetsAndGeometricLattices §1.1 | yes | yes | characterization of posets with a grading |
| 3.1 | GradedPosetsAndGeometricLattices §1.1 | yes | yes | uniqueness, `grade = height` |
| 3.2 | GradedPosetsAndGeometricLattices §1.1 | yes | yes | construction from covers |
| 3.2 | MatricesOverFiniteFields §§1.1–1.2 | yes | yes | interval–quotient isomorphism holds for any module (Tau Ceti `Submodule.iccOrderIsoQuotientOfMapEq`) |
| 3.4 | EulerianPosetsAndCdIndex §1.1 | yes | yes | |
| 3.5 | PermutationStatistics §§1.1, 1.2, 5.1 | yes | yes | |
| 4.1 | SymmetricFunctions §5.2 | yes | yes | |
| 4.3 | SchurWeyl §7.2 | yes | yes | in the RepresentationTheory family; evacuation of standard tableaux, with its involution |

Downstream use: reciprocity `x_P · R_(P,γ̄) = (−1)^p R_(P,γ)(1/x)` (Summary, first main theorem), 7 clauses: finite poset → Mathlib; injective labelling → hypothesis; linear extensions → SymmetricFunctions §5.2; `N_w`, `D_w` → §2.1; descent set → PermutationStatistics §1.1; `1/x` → QuasipolynomialsAndEhrhartTheory §1.1; `R` is the value of `F` → §2.3 with HadamardProductsAndDFiniteSeries §2.3. In Lean: `prod_X_mul_ratGF_complLabel` elaborates.

Downstream use: `R(P, K) ≃ K⟦x⟧` for a binomial poset (Summary, second main theorem), 5 clauses: least element, local finiteness, grading → Mathlib; infinite chain and `B` → §3.1; reduced functions → §3.3; `ℚ`-algebra → hypothesis; `φ` → §3.3. In Lean: `phi_mul`, `bijOn_phi` elaborate; `phi` needs a chosen element `t n` of each grade, which the prose `f(n)` hides.

Downstream use: `ε² = 1`, `∂^p = ε* ∘ ε`, `∂ ∘ ε ∘ ∂ = ε` (Summary, third main theorem), 4 clauses: linear extensions → SymmetricFunctions §5.2; `τ_i` → §4.1; `∂`, `ε`, `ε*` → §4.2 (word forms in Lean, sliding forms in the README only, C03); word identities → §4.1.

Overlap check: read EulerianPosetsAndCdIndex, MobiusFunctionsOfLattices, OrderAndChainPolytopes, and this pull request's TableauCombinatorics, GradedPosetsAndGeometricLattices, PermutationStatistics; flag vectors and the pair zeta polynomial: owner EulerianPosetsAndCdIndex §§1.1–1.2 (cited; restated in Lean, C02); R-labelings and lower-set flag vectors: owner MobiusFunctionsOfLattices Layer 6 (cited); the series of the order polynomial for natural labellings: owner OrderAndChainPolytopes §2.1 (cited; the labelled form is here); standard tableaux as linear extensions: two owners, here and TableauCombinatorics §2.2 (R03); differential posets: left to the open roadmap DifferentialPosets, nothing shared.

Dependency check: `depcheck: 24 roadmaps, 101 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmaps of this pull request that name this one (EulerianPosetsAndCdIndex §1.2 and scope, MobiusFunctionsOfLattices scope, GradedPosetsAndGeometricLattices, PermutationStatistics, QuasipolynomialsAndEhrhartTheory, MatricesOverFiniteFields, TableauCombinatorics) do so in scope and consumer paragraphs, not in a `*Needs:*` line.

Source independence: 20 passages compared with 1 source (EC1: the 15 sampled sections at their locators and 5 further passages, the routes of 1.1 and 2.1, the definition of 3.1, the sliding definition of 4.2 and the docstrings of Layer 2), none shared beyond formulas and standard names (the README's conventions are order-preserving and zero-indexed, the book's are not); largest share EC1, 42 of 42 lines with a locator; contents compared with EC1 Chapter 3: Layers 1–4 follow §§3.12–3.13, 3.15, 3.18–3.19, 3.20 in order, 2.1–2.4 one to one with §§3.15.1–3.15.4 (R04).

Research link: Layer 2 is Stanley's theory of P-partitions (memoir of 1972; Gessel's survey, 2015, §7.1), behind Ehrhart reciprocity and quasisymmetric functions; Layer 3 is Stanley's binomial posets (1976); Layer 4 is Schützenberger's promotion and evacuation (1972; Stanley 2009, Theorem 2.1). Rests on the README's References and on the two texts read.

- Source locators checked against the text: about 50 of EC1 (every proposition, lemma, theorem, corollary, example and equation number of the 15 sampled sections, and pp. 336, 346, 367–369); 1 not readable (EC2).
- Library declarations opened at the pin: 14 of Mathlib (among them `IncidenceAlgebra.mu_apply`, `mu_mul_zeta`, `zeta_mul_mu`, `algebraRight` in `Mathlib/Combinatorics/Enumerative/IncidenceAlgebra.lean`; `CoxeterMatrix.IsLiftable`, `CoxeterSystem.lift` in `Mathlib/GroupTheory/Coxeter/Basic.lean`; `GaloisField.card`; `MvPowerSeries.invOfUnit`; `fwdDiff`; `Nat.stirlingSecond`), 5 of Tau Ceti (`TauCeti.StandardYoungTableau`, `strictMono_toTableau`, `qFactorial`, `gaussianBinomial`, `Submodule.iccOrderIsoQuotientOfMapEq`).
- Duplication by object: the pinned Mathlib and Tau Ceti have no zeta polynomial, order polynomial, P-partition, binomial poset, promotion or evacuation; Mathlib's `LinearExtension` (Szpilrajn) is another object.
- Cross-roadmap citations resolved: 27 rows above, all found at this head.
- Elaboration: `Suggested.lean` elaborates with 31 `sorry` warnings and nothing else; no `set_option`, no sorry'd data.
- Signatures: `#check` of 44 declarations on a scratch copy, each compared with its README statement; definitions drop only section instances their types do not mention (`flagF`, `IsBinomialPoset`), no theorem loses a hypothesis; the one mismatch is C04.
- Padding probe: each sorried theorem tried with `rfl` and `simp` on a scratch copy; none closes.
- Automatic checks: the three that failed are form (N01, N02); outside the pull request's own folders the diff is empty.

## Not verifiable

- EC2 Prop. A1.2.9 (cited in 4.3): volume 2 has no legal copy that I could read; not looked for beyond the sources service.
- Stanley 1972 (Mem. Amer. Math. Soc. 119), Stanley 1976 (J. Combin. Theory Ser. A 20) and Schützenberger 1972 (Discrete Math. 2): listed in the References without a locator and not read.
- The Provenance table (file names of the Axiom repository) and the claim that its definitions differ from the README's: not opened.

## Source issues

- **Misprint** in EC1 at §3.19, the display before Proposition 3.19.4, p. 372: the source says the sum is over permutations in `S_n` with descent set `S`, for any set `S` of positive integers; it should be descent set `S ∩ [n − 1]`; affects nothing.
- **Gap** in EC1 at Theorem 3.15.8, (3.65), p. 345: the source says the series of `Ω_(P,ω)(m)` over `m ≥ 0` times `(1 − x)^(p+1)` is the `(P, ω)`-Eulerian polynomial, with no condition on `p`; it should be for `p ≥ 1` (the empty poset gives `1` against `x`); affects nothing.

## For the human reviewers

- Scope: every source locator of the README (42 lines) is to one textbook, Stanley EC1 §§3.12–3.20; the Summary defines the roadmap as the second half of its Chapter 3 (README lines 3–4); see R04.
- Licence: the README and the description say the roadmap was written from the book and from the Apache-2.0 repository AxiomMath/EnumerativeCombinatorics (commit 21382f1), cited file by file under "Provenance"; `Suggested.lean` was not compared with that repository.
- Not tested: EC2 (Prop. A1.2.9, cited once in 4.3) could not be read; EC1 was read in the author's version of 15 July 2011, not the printed second edition.
