# Review of OneSidedPrimeSumBoundsAndAdmissibleData (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 478 changed lines since `c5393aa`. Every passage the diff adds or changes was checked: the rewriting of 1.1 on the zeroth Fitting ideal with the determinant criterion and its new statements (h)–(j) and four Checks, the *Proof route* of 6.2 from the prime number theorem in ray classes, the new 7.2 (e), the index 7.3, the additions to 0.2, 1.2, 1.3 (c), 1.4, 5.1 and 5.3, and the docstring of `Suggested.lean`; the statements are true as written and every cited section and declaration is where it is cited. There is no finding; one small correction and four format notes, none blocking. Two points are left to the human reviewers: the decision on Fitting ideals as applied to 7.3, and the scope question of the route's source.

## C01 — The equivalence with lengths over a discrete valuation ring rests on a section that no *Needs:* line lists

On `main`, 7.3 (a), (b) proved "`M ⊸_z N` exactly when `len_O(M/(M ∩ N)) ≤ v_O(z)`" from 1.1 (g) and a chain argument, with Mathlib alone. At this head the statement stands in the paragraph *In standard terms* of 1.1 (lines 351–356), 7.3 points to that paragraph as the place where the comparison is made, and its proof is "`len_O(Q) = v_O(Fitt₀(Q))` … (PadicMeasuresIwasawaAlgebras §6.5a)" with (i) and (j). The *Needs:* line of 1.1 (line 382) lists Tau Ceti, Mathlib and the Smith normal form, and that of 7.3 lists 1.1 only, so an implementer of the comparison does not learn from either line that it uses §6.5a.

The section exists on `main` and states `length(Y) = v(Fitt⁰(Y))` for finitely generated modules over a discrete valuation ring, so the citation is sound. Adding "PadicMeasuresIwasawaAlgebras §6.5a (for the paragraph *In standard terms*)" to the *Needs:* line of 1.1 would do.

## N01 — In the *Proof route* of 6.2 the letters `ψ`, `a`, `b` and `E` each carry two meanings

In lines 1250–1286 `ψ(t; a, r)` is Chebyshev's function and `ψ` also runs over the characters modulo `q`; `a` and `b` are a residue class and a residue modulo `d`, and `E(t)` the exceptional term, while elsewhere they are the scales of the data, the field `E` and the functions `E_ψ`. `Ψ(t; a, r)` for the prime sum and `u` for the residue modulo `d` would separate them.

## N02 — The layer guide gives algebraic numbers "Arakelov degrees"

Lines 69–70 list "norms, Arakelov degrees and Weil heights of algebraic numbers"; in 7.2 (e) the degree belongs to the fractional ideal that the number generates. "norms and Weil heights of algebraic numbers and the Arakelov degrees of the ideals they generate" would match 7.2 (e).

## N03 — The module docstring of `Suggested.lean` is silent on Layer 7

The docstring, which this change rewrites for Layer 1, lists layer by layer what the file does not state and says nothing of Layer 7, which includes 7.2 (e). One line for Layer 7 would complete the list.

## N04 — Untouched text: three points of notation in the table of symbols, 3.7 and 7.4 (e)

The table of symbols leaves the subscript of `c_ss` unexplained ("written `c_ss` as in [ShortProof]" would do); 3.7, line 904, writes the modulus `q₀d` as `m` three lines before `m` is the number of lifts; 7.4 (e) reuses `C_q` for an arbitrary constant. They are for a separate pull request.

## Previous findings

- The previous review (of `803f4cc`) had no finding and no small correction.
- N01 of that review (letters in the *Proof route* of 6.2) — not repaired: the paragraph is unchanged; N01 above.
- N02 (layer guide, "Arakelov degrees … of algebraic numbers") — not repaired; N02 above.
- N05 (docstring silent on Layer 7) — not repaired; N03 above.
- N03, N04, N06 (`c_ss`, `C_q` in 7.4 (e), `m` in 3.7) — not repaired, in text the change does not touch; N04 above.

<details><summary>What was checked</summary>

- The automatic checks all passed. The check that every supplier this roadmap names is on `main` or earlier in the merge order, so that supply runs in one direction, read 45 roadmaps and 193 edges and reports no problem: no upward citation and no cycle. `Suggested.lean` elaborates with three `sorry` warnings (lines 85, 99, 108) and nothing else; its declarations are unchanged, only the docstring differs from `main`.
- The record against the merge base: 8 layers at both ends; Layer 1, 1.1 and 7.3 keep their numbers and subjects under new titles; no Lean declaration is removed or restated. The statements of 7.3 (a)–(d) and its two Checks on `main` are all stated in 1.1 at this head ((h), the paragraph *In standard terms*, the first two Checks); see the last section.
- Other roadmaps that cite the changed sections: CompositeThetaLiftsAndShortForms cites §1.1, §1.1 (b), (c), (e), (i), (j) and the paragraph *In standard terms*, all present; the family index cites §7.3 as an index, which it is. No roadmap in the repository cites a letter of 7.3 or the dropped term "onto `M` modulo `p^n` up to colength `c`".
- No file outside the folders of the ShortGRH family and its index is changed.
- The title and the visible part of the description agree with this folder's change (the row "6.2: ZerosOfLFunctions"; 7.2 among the derivations written in comparison layers; the bounds for quotients identified with the zeroth Fitting ideal where they are introduced).
- Seeded sample: of its targets, 1.2, 1.4, 5.3, 6.2, 7.2 and 7.3 fall in the change; the passages added to them carry no new locator into [ShortProof], and their citations of other roadmaps and of the libraries were resolved (table below). The other targets of the sample lie in text the change neither touches nor affects.

</details>

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 1.1 (h), converse over a valuation domain | `A` with rows in `𝒦`, `det A ∣ z` | columns of `Aᵀ` are rows of `A`, image in `𝒦`; (f) gives `O^n ⊸_z 𝒦`; (d) with `f(e_k) = Φ_k` gives `M ⊸_z N` | holds |
| 1.1 (i) | any ring; valuation domain; `z = 0` | `Fitt₀ = (det of matrices with rows in 𝒦)`; `det A ∣ z ⇒ z ∈ (det A)`; converse: least-valuation determinant divides `z`; zero matrix for `z = 0` | holds |
| 1.1 (j) and `Fitt₀(Q) ⊂ Fitt₀(Q₀)` | `Q = O/(a)`, `Q₀ = (b)/(a)`, `b ∣ a` | `Fitt₀(Q) = (a)`, `Fitt₀(Q₀) = (a/b) ⊃ (a)` | holds |
| First Check, `ℤ_p²`, `N = pℤ_p ⊕ ℤ_p` and `p⁻¹ℤ_p ⊕ pℤ_p` | `z = p`, `z = 1` | `M ∩ N = pℤ_p ⊕ ℤ_p` in both; `Fitt₀ = (p)`; `diag(p, 1)`; length 1 | true |
| Third Check, `k[x, y, t]` | `Q = O/𝔪²`, `Q₀ = 𝔪/𝔪²`; family `(x, y, t)` | `Fitt₀(Q) = 𝔪² ∋ x²`; `Fitt₀(k³) = 𝔪³ ∌ x²`; rows in `𝔪`, `det ∈ 𝔪³`, divisors of `x²` have degree ≤ 2 | true; two variables would not separate (`𝔪²` both) |
| Fourth Check, `𝒪_ι²`, `N = ϖ𝒪_ι ⊕ 𝔪` | `v(ϖ) = 1/2`, value group `ℚ` | `Fitt₀ = ϖ·𝔪 = {v > 1/2}`; `diag(ϖ, z/ϖ)` has `v(z/ϖ) > 0`; any admissible `det` has `v > 1/2` | true |
| 1.1 (e), second part | `r = 0, 1, 2` | `r = 0`: `M ⊸_1 M`; `r = 2`: first part with `f = y₁`, `N = y₂(M)`, `a = pⁿ` gives `p^{l₁+l₂}` | holds |
| 1.1 *In standard terms*, lengths | finitely generated `M`; `z = 0`; non-torsion quotient | `z ∈ I ⇔ v(z) ≥ v(I) = len`; `z = 0`: both hold; non-torsion: `Fitt₀ = 0`, `len = ∞`, only `z = 0` | holds |
| 1.3 (c) with its equivalence | `M` finitely generated; `M` arbitrary | (i): matrix with `det ∣ ℓ^j`, `|ι(det)| ≥ ℓ^{−j} ≥ ℓ^{−e_ℓ}`; arbitrary `M`: pass to the span of the family by (j) | holds |
| 1.2, 1.4: `b_vol < 0` | `x = 2.5·10⁷` (least allowed by `m ≥ 10⁴`) | `b + f·a(log b)⁴ ≤ f·a(1 + x^{0.04}) ≈ 2.98·f·a`; `h_main ≥ x⁴·f·a ≈ 3.9·10²⁹·f·a` | negative |
| 5.3 method (b) | module of integral ramified forms | free of finite rank over `𝒪_ι` (CompositeThetaLiftsAndShortForms §2.4 (e)), so (i) applies; (d) carries it to the image | holds |
| 6.2 route, Step 2 | `n ≡ 1 (q)`, `d ∣ n`; `n ≡ a_b` | `λ_q = Λ(n)(1 − 0)` counted in `ψ(t; 1, q)` only; main terms `t/φ(q) − 0 − t/φ(q) = 0` as `Σ(b/d) = 0` | holds |
| 6.2 route, Step 3, Dirichlet series | `Re s > 1` | `φ⁻¹[1/(s−1) + Σ_ψ(E′_{ψχ}/E_{ψχ} − E′_ψ/E_ψ)] − s/(φ(s−1)) = φ⁻¹[Σ − 1] = G_q(s)` of 0.1 | agree |
| 6.2 route, tail integral | `c₀ = 0.7`, `y = 50` | numerical `∫ = 2.43750707`; closed form `(2/c₀²)(1 + c₀√log y)e^{−c₀√log y} = 2.43750708` | agree |
| 6.2 route against ZerosOfLFunctions §8.7 | `K = ℚ`, moduli `q`, `qd` | §8.7: `rayClassPsi = x/#Cl − exceptional + O(x·exp(−c₀√log x))`, `c₀` absolute at `ℚ`, exceptional `O(x^β)`, `β < 1` | as cited |
| 0.2, added remark on the weight `Λ` | pole at a zero `ρ`; real `ρ ∈ (β, 1)` | transform of `C·e^{(β−1)v} − R` has residue `m/(φ·ρ(ρ−1))`, no twisted term; at real `ρ` it is negative, against a nonnegative integrand | consistent |
| 7.2 (e) | `z = 2`; `z = 1 + i` | `deg^_n(2ℤ) = −log 2`, Check of 7.2: height at most `c` iff `c ≥ −log 2`; `(1+i)`: `−½ log 2` as in the supplier's Check | agree |
| 7.3 index | three bullets | 1.1 (g), (h), (i), (j) and the paragraph *In standard terms* exist and state what is listed | resolves |

- Downstream use: 0.2 (the criterion), 6.2 (c) and 6.3 in `Suggested.lean`, unchanged: weight, `G_q`, `c_q`, `R_q` → 0.1 and its four definitions; hypotheses `8 ∣ q₀`, `d₀ ≡ 7 (mod 8)`, `18480 ∣ q₀`, `d ≡ q₀/2 − 1` → 0.2, 2.1; conclusions → Mathlib `DirichletCharacter.LFunction`.
- Source locators checked: 0 new (the change adds none into a source text).
- Library declarations opened at the pins: Tau Ceti `TauCeti.fittingIdeal`, `TauCeti.fittingIdeal_eq_minorsIdeal_ker` (`RingTheory/FittingIdeal/Basic.lean`), `Submodule.minorsIdeal_eq_span_det` (`RingTheory/FittingIdeal/Determinant.lean`), `TauCeti.GlobalNumberFields.ratModulusEquivZMod`, `coe_ratModulusEquivZMod_idealClass` (`NumberTheory/NumberField/Global/RayClass/Rat.lean`); Mathlib `DirichletCharacter.sum_characters_eq`, `LSeries_twist_vonMangoldt_eq`, `LFunction_eq_LSeries`, `differentiable_LFunction`, `differentiable_LFunctionTrivChar₁`, `LFunction_apply_one_ne_zero`, `LFunctionTrivChar₁_apply_one_ne_zero`, `Chebyshev.psi_le_const_mul_self`, `FractionalIdeal.absNorm_span_singleton`, `Ring.ord_eq_addVal`: 15, all present with the statements used.
- Cross-roadmap citations resolved: ZerosOfLFunctions §8.7, PadicMeasuresIwasawaAlgebras §6.5a, AInfCohomology §AI.1.3 and §AI.6.7 (the two named items), ArakelovGeometryAndAbelianHeights §1.1, §1.3 (all on `main`); DeterminantsOfThetaLiftChains §6.2 (a), (c), §6.3, CompositeThetaLiftsAndShortForms §§1.14, 4.3, 4.7, 4.9 (d), ZeroFreeRegionsAndPrimesInShortWindows §4.2 (a) (at this head).
- Dependency check: `depcheck: 45 roadmaps, 193 edges, 0 problem(s)`.
- Elaboration: `sorry` the only warning. Signatures compared with 0.2, 6.2 (c) and 6.3: unchanged, no binder lost.
- Overlap check: read ZeroFreeRegionsAndPrimesInShortWindows, CompositeThetaLiftsAndShortForms and the ShortGRH index, at this head; the prime number theorem for `R_q` is owned here (6.2), and the bound for `𝓔_q` that ZeroFreeRegionsAndPrimesInShortWindows §4.2 (a) states is a step of the route of 6.2, which names that section; the determinant criterion and its forms on `Fitt₀` are owned here (1.1) and cited by CompositeThetaLiftsAndShortForms; nothing else shared.
- Source independence: changed passages only; 6 passages (the *Proof route* and Checks of 1.1, the *Proof route* of 6.2, 7.2 (e), the additions to 1.2 and 1.4) compared with 0 source texts, as they carry no locator into a source, and with the supplier sections they cite, none shared; largest share of the locators is [ShortProof], not read this round; no layer is added, removed or reordered, so the arrangement was not compared.
- Research link: the end theorems 6.3–6.4 are the Riemann hypothesis for Dirichlet L-functions and for `ζ`, reached by the route of [ShortProof] with Landau's theorem (Landau 1905); 6.2 now also rests on the prime number theorem in ray classes with an error term. Rests on the README's overview and References.

## Not verifiable

- The part of the description after the heading at which the quoted text is cut, where the changes of the reviewers' list are set out roadmap by roadmap: whether it names the new titles of Layer 1, 1.1 and 7.3 here could not be read.
- "[ShortProof] proves (a)–(g) and states no comparison with the Fitting ideal" (1.1, method) and "the form in which [ShortProof] states it" (1.3 (c)): no copy of [ShortProof] at commit `72fead1` is held among the operator's local texts, where I looked; the unchanged pointer lines of 1.1 and 1.3 name the declarations.

## Source issues

- none

## For the human reviewers

- Decision applied (colength as the zeroth Fitting ideal, identified where introduced): 7.3 is now an index; its statements (a)–(d) and Checks of `main` stand in 1.1, and the term "onto `M` modulo `p^n` up to colength `c`" is replaced by explicit conditions in 1.1 (e), (g), (i).
- Scope: the route follows [ShortProof], a Lean formalisation in a public repository; the README cites no refereed publication for the route itself (README, References).
- Not tested: [ShortProof], the source with the largest share of the locators, was not read this round; wording and arrangement were not compared with it (the change adds no locator into it and no layer).
