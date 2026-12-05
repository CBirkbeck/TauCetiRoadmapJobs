# Review of OneSidedPrimeSumBoundsAndAdmissibleData (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 232 changed lines since `c5393aa`. The new derivation in 6.2 of the prime number theorem for `R_q` from ZerosOfLFunctions §8.7 is correct step by step (classes, main terms, Dirichlet series, the value `c_q = G_q(1)`, the tail integral). The supplier section and the Tau Ceti and Mathlib declarations it names say what the route takes from them. The same holds for the Arakelov degree of 7.2 (e), the Fitting-ideal comparison of 7.3 (e) and the new remarks in 0.2, 1.2, 1.4 and 5.1, which were checked against DeterminantsOfThetaLiftChains §§6.2–6.3, ArakelovGeometryAndAbelianHeights §1.3 and the pinned Tau Ceti. There is no finding: one small correction (a pointer in 0.2 that the change made stale) and six format notes, four of them on untouched text carried over from the previous review. One scope question is left to the human reviewers.

## C01 — 0.2 still says that 6.2 uses the transform of the remainder, which 6.2's derivation no longer does

A reader who follows the pointer looks in 6.2 for a use of the transform and finds none in the derivation that 6.2's *Needs:* line covers. The sentence opening *The transform of the remainder* in 0.2 (line 208) reads "which the criterion and 6.2 use". After the change, the *Needs:* line of 6.2 is "0.1, 2.1, 3.3, 3.7, 4.2, 6.1; ZerosOfLFunctions §8.7 …", with no 0.2, and the new *Proof route* shows itself that `G_q(1)` is real and equal to `c_q` (Step 3). Only the recorded method of [ShortProof], by the Tauberian theorem, still uses the transform. "which the criterion and the method of the formal proof of 6.2 use" would be accurate.

## N01 — In the *Proof route* of 6.2 the letters `ψ`, `a`, `b` and `E` each carry two meanings

In one paragraph (lines 1157–1194), `ψ(t; a, r)` is Chebyshev's function and `ψ` also runs over the characters modulo `q` (line 1181: "the sum over the characters `ψ` modulo `q`", next to `Λ(n)ψ(n)n^{−s}`). In the same paragraph `a`, `b` and `E(t)` mean a residue class, a residue modulo `d` and the exceptional term, while elsewhere in this README they are the data's scales `a = xb`, `b` and the field `E` or the functions `E_ψ`. You could write `Ψ(t; a, r)` (or `ψ_Λ`) for the prime sum and `u` for the residue modulo `d`. ZeroFreeRegionsAndPrimesInShortWindows §4.2 (a) uses the same letters, so whichever choice you make, both sections would follow it.

## N02 — The layer guide gives algebraic numbers "Arakelov degrees"

Line 68 lists "lattices and their Arakelov degrees, norms, Arakelov degrees and Weil heights of algebraic numbers". In 7.2 (e) the degree belongs to the fractional ideal that the number generates. "norms and Weil heights of algebraic numbers and the Arakelov degrees of the ideals they generate" would match 7.2 (e) and the overview's own wording.

## N03 — Untouched text: README table of symbols, line 134, keeps the subscript of `c_ss` unexplained

The entry calls `c_ss` "the constant of the chain identity", so nothing explains the subscript (it is [ShortProof]'s `New.Data.seesawConst`). "(written `c_ss` as in [ShortProof])" would explain it, or the symbol could be renamed. This note is carried from the previous review.

## N04 — Untouched text: README 7.4 (e), line 1613, reuses `C_q` for an arbitrary constant

In (c) and (d), `C_q` is the constant the item produces. In the hypothesis of (e), "`|R_q(y)| ≤ C_q·y^{β−1}` for all large `y`", any constant is meant, and "for some constant `C`" would say so.

## N05 — Untouched text: the module docstring of `Suggested.lean` is silent on Layer 7

The docstring lists, layer by layer, what the file does not state, and says nothing of the comparisons of Layer 7, which now include 7.2 (e) and 7.3 (e). One line for Layer 7 would complete the list.

## N06 — Untouched text: README 3.7, line 814, gives the letter `m` two meanings within three lines

The modulus `q₀d` is "written `m` there", and the next sentence uses `m` for the number of lifts. "its modulus" in place of the first `m` would remove the clash.

<details><summary>What was checked</summary>

- The previous review (of `59c91a9`) had no finding and no small correction. Two of its six format notes are repaired. Its note on the *Needs:* line of 6.2 is repaired: that line no longer cites RiemannHypothesisStatementsAndConsequences §8.4a. Its note on the family index is repaired: `TauCetiRoadmap/ShortGRH/README.md` line 140 now reads "applied to the image of a ramified source form under the" Poincaré map. The other four stand in untouched text and are N03–N06.
- Every changed passage: the overview, the layer guide, the Conventions sentence on *Proof route* paragraphs, the table of symbols, the remarks in 0.2, 1.1, 1.2, 1.4 and 5.1, the Layer 1 and Layer 7 introductions, 6.2 (Origin, *Proof route*, *In standard terms*, *Needs:*), 7.2 (Origin, (e), its route, the closing paragraph, *Needs:*), 7.3 (Origin, (e), its route, the closing paragraph, the Checks, *Needs:*), and Scope and ownership.
- Against the merge base, all 8 layers are kept, no heading is removed or added, two lettered statements are added (7.2 (e), 7.3 (e)) and none is removed. `Suggested.lean` is unchanged and elaborates with three `sorry` warnings and nothing else.
- The automatic checks all passed. The dependency check reports 50 roadmaps, 240 edges and no problem. The pull request changes no file outside the ShortGRH family's folders and index.
- The pull request's title and description agree with this folder's change: the row "6.2: ZerosOfLFunctions", the listing of 7.2 and 7.3 among the comparison-layer derivations, and the claims that no proof-layer section or lettered statement is removed and that this `Suggested.lean` is unchanged.
- Not verifiable: the description's umbrella counts, which are generated outside this folder. The negative statement in 7.3's Origin that [ShortProof] "states no comparison" was read only in the two [ShortProof] files that define the predicate and its Fitting-ideal lemmas, not in the whole repository.

</details>

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 0.2, new remark on the weight `Λ` (lines 227–230) | real zero `σ₀ ∈ (β,1)` of a real `ψ`; complex `ρ`; split prime `p` | `Λ`-weight residue `Σ ord E_ψ/(φ s(1−s)) > 0` at real `s`, excluded by positivity; `λ`-weight residue can be negative; `χ_K(p^k) = 1` gives `λ = 0` | holds |
| 1.1 remark, 7.3 (e) first sentence | `ℤ_p`, `M = ℤ_p²`, `N = pℤ_p ⊕ ℤ_p`; `M = 0`; `z = 0`; `M = O`, `N = zO` | `Fitt₀ = pℤ_p` contains `p`, not `1`, like `⊸_p` and not `⊸_1`; `Fitt₀(0) = O`; `0 ∈ Fitt₀`; `Fitt₀(O/zO) = zO`, so `z | w` | holds |
| 7.3 (e) second sentence | `N = y(M) + p^nM ⊂ M` | `M ∩ N = N`; the definition in 1.1 is (e) at `z = p^l`, `0 ≤ l ≤ c`; the converse needs a valuation domain | holds |
| 7.3 (e) route against Tau Ceti `fittingIdeal_eq_minorsIdeal_ker`, `Submodule.minorsIdeal_eq_span_det` | `k = 0`, `F = Oⁿ`, standard basis | minors of size `finrank − 0 = n` of `ker π`, which equals the span of the `n × n` determinants with rows in `𝒦`, as stated | agree |
| 1.2 remark, sign of `d_T(b + fa(log b)⁴ − h_main)` | 4.2 (f) `h_main ≥ x⁴fa`; 3.3 (a) `(log b)¹⁰⁰ ≤ x`; `a = xb`; 5.4 `d_T > 0` | `≤ d_T·fa(1 + x^{0.04} − x⁴) < 0`, as `x ≥ 64¹⁰⁰` | holds |
| 1.2 and 1.4 against DeterminantsOfThetaLiftChains §6.2 (a), (c) and §6.3 (head) | letters; quantifiers | §6.2 (c): height `≤ d(b + fa(log b)⁴ − h_main)`, `d = d_T`; §6.3: `d(h_main − 3fa(log b)⁴) ≤ c + 2δ` carries `d_T·h_main` | agree |
| 1.4 remark, `ξ_ι = 1` | constant family `1` | `Z(1)/Z(1) = 1`; by 1.2 (f) height `≤ c` forces `c ≥ 0`, so no `−d_T h_main` term | holds |
| 5.1, new sentence | the relation "allowed" | 5.1's second bullet allows `ξ` at `ℓ` prime to `Nm Q(ξ)`, matching the sentence | agree |
| 6.2 route, Step 1, against ZerosOfLFunctions §8.7 (main) and Tau Ceti `RayClass/Rat.lean` | `K = ℚ`, `𝔪 = (r)∞` | `#Cl = φ(r)`; the class of `(n)` is `absNorm` mod `r`; weight at `(p^k)` is `log p = Λ(p^k)`; exceptional terms `O(t^β)`, `β < 1` | agree |
| Step 1, absorption | `(1 − β₁)log t ≥ c₀√log t` | `t^{β₁} = t·e^{−(1−β₁)log t} ≤ t·e^{−c₀√log t}` | holds |
| Step 2, identity for `𝓔_q` | `q = 1`, `d = 3` | `𝓔₁ = ψ(t) − ψ(t;1,3) + ψ(t;2,3) − t`; main terms `t − t/2 + t/2 − t = 0`; `3 | n` keeps weight `Λ(n)` | holds |
| Step 3, Dirichlet series | principal `ψ`; `ψχ_K` | `φ⁻¹[1/(s−1) + Σ(E′_{ψχ}/E_{ψχ} − E′_ψ/E_ψ)] − s/(φ(s−1)) = φ⁻¹[Σ(…) − 1] = G_q(s)` of 0.1 | agree |
| Step 3, tail integral | `t = e^{w²}`, `W = √log y` | `∫_W^∞ 2w e^{−c₀w} dw = (2/c₀²)(1 + c₀W)e^{−c₀W}`, below `(log y)^{−B}` eventually | agree |
| 6.2 route conclusion against [ShortProof] `eventually_abs_primeRemainder_le` | quantifiers | both: every `B ∈ ℕ`, `d` prime `≠ 2`, `q` coprime to `d`, `|R_q(y)| ≤ (log y)^{−B}` eventually; [ShortProof] proves it by the Tauberian route | agree |
| 6.2 library names | 8 Mathlib, 2 Tau Ceti | all exist as described; `differentiable_LFunction`, `LFunction_apply_one_ne_zero` need `χ ≠ 1`, and are applied only to nonprincipal characters | agree |
| 7.2 (e) | `z = 2`, `1/2`, `1 + i ∈ ℚ(i)` | `deg^_n`: `−log 2`, `log 2`, `−½log 2`; least `c` for `2`, `1/2`: `−log 2`, `log 2`; `habs(1+i) = ½log 2 ≥ −½log 2` | holds |
| 7.2 (e) route against ArakelovGeometryAndAbelianHeights §1.3, Mathlib `FractionalIdeal.absNorm_span_singleton` | standard metric | `deg^(𝔞) = −log N(𝔞)`; `deg^_n = deg^/[K:ℚ]`; `absNorm(spanSingleton x) = |norm x|` | agree |
| C01: 0.2 line 208 against 6.2 *Needs:* | pointer | 6.2 *Needs:* has no 0.2; the route proves `G_q(1) = c_q` itself | stale pointer |
| Record against the merge base | layers, headings, letters | 8 and 8 layers; headings 0 removed, 0 added; 7.2 (e), 7.3 (e) added; none removed | kept |
| Headlines 0.2, 6.2 (c), conditional 6.3 (`Suggested.lean`, unchanged) | elaboration; elaborated types | three `sorry` warnings (lines 83, 97, 106), nothing else; 8 elaborated types match the README; no lost binder | stated |

- Locators checked: 4 cross-roadmap sections (ZerosOfLFunctions §8.7; ArakelovGeometryAndAbelianHeights §§1.1, 1.3 on main; DeterminantsOfThetaLiftChains §§6.2, 6.3 at head), ZeroFreeRegionsAndPrimesInShortWindows §4.2 (a) at head, and 3 [ShortProof] files at `72fead1` (`New/Reduction/Lattices/Colength.lean`, `Lib/General/Algebra/FittingIdealsAndLengths.lean`, `New/Reduction/Zeros/PrimeNumberTheorem.lean`). The definition of `ColengthDvd` there matches 1.1.
- Library declarations opened at the pins. Mathlib: `DirichletCharacter.sum_characters_eq` (`NumberTheory/DirichletCharacter/Orthogonality.lean`), `DirichletCharacter.LSeries_twist_vonMangoldt_eq` (`NumberTheory/LSeries/Dirichlet.lean`), `LFunction_eq_LSeries`, `differentiable_LFunction`, `differentiable_LFunctionTrivChar₁`, `LFunctionTrivChar₁_apply_one_ne_zero` (`NumberTheory/LSeries/DirichletContinuation.lean`), `LFunction_apply_one_ne_zero` (`NumberTheory/LSeries/Nonvanishing.lean`), `Chebyshev.psi_le_const_mul_self` (`NumberTheory/Chebyshev.lean`), `FractionalIdeal.absNorm_span_singleton` (`RingTheory/FractionalIdeal/Norm.lean`). Tau Ceti: `TauCeti.GlobalNumberFields.ratModulusEquivZMod`, `coe_ratModulusEquivZMod_idealClass` (`NumberTheory/NumberField/Global/RayClass/Rat.lean`), `TauCeti.fittingIdeal`, `TauCeti.fittingIdeal_eq_minorsIdeal_ker` (`RingTheory/FittingIdeal/Basic.lean`), `Submodule.minorsIdeal_eq_span_det` (`RingTheory/FittingIdeal/Determinant.lean`). No PNT in progressions with an error term and no Fitting ideals of modules are in Mathlib or elsewhere in Tau Ceti at the pins.
- Cross-roadmap citations: none of the README's citations is unresolved; all 219 unresolved names are [ShortProof] `New.` declarations. No open pull request drops an id this README cites, and this pull request drops none.
- Dependency check: `depcheck: 50 roadmaps, 240 edges, 0 problem(s)`, with no UPWARD and no CYCLE line. ZerosOfLFunctions and ArakelovGeometryAndAbelianHeights are on main. Automatic checks: all passed.
- Downstream use: the input of 6.2 (b), `|R_q(y)| ≤ (log y)^{−B}` at `q = q₀, 1`, has 5 clauses. PNT in progressions → ZerosOfLFunctions §8.7; ray class group of `ℚ` → Tau Ceti `ratModulusEquivZMod`; `Σ Λψ n^{−s} = −L′/L` → Mathlib `LSeries_twist_vonMangoldt_eq`; `E_ψ(1) ≠ 0` → Mathlib `LFunction_apply_one_ne_zero`, `LFunctionTrivChar₁_apply_one_ne_zero`; Chebyshev bound → Mathlib `Chebyshev.psi_le_const_mul_self`.
- Overlap check: read ZeroFreeRegionsAndPrimesInShortWindows (head), CompositeThetaLiftsAndShortForms (head scope), the ShortGRH index (head), DeterminantsOfThetaLiftChains (head), ZerosOfLFunctions and ArakelovGeometryAndAbelianHeights (main); searched the open roadmaps, including the RiemannHypothesisForDirichletLFunctions family of the large open revision, for colength or Fitting-ideal comparisons and for a PNT for `R_q`, and found none. The derivation of the PNT for `R_q` from ZerosOfLFunctions §8.7 is written both in 6.2's *Proof route* and in ZeroFreeRegionsAndPrimesInShortWindows §4.2 (a), which refers to this roadmap's §6.2 for it. `R_q` is this roadmap's (0.1), so this roadmap is the owner, and any trimming belongs to that folder. Nothing else is shared.
- Source independence: changed passages only; 9 passages compared with 3 sources ([ShortProof] files, ZerosOfLFunctions §8.7, ArakelovGeometryAndAbelianHeights §1.3), none shared. Largest share of the locators is [ShortProof], whose files and declarations close 30 sections; the published sources (Landau 1905, Behrend 1946, Shapira 2006, Alon and Shapira 2006, Washington 1997) carry the rest. No layer is added, removed or reordered, so the arrangement was not compared.
- Research link: the end theorems 6.3–6.4 are the Riemann hypothesis for Dirichlet L-functions and for `ζ`, reached by the route of [ShortProof] with Landau's theorem (Landau 1905). Layer 7 ties the route's objects to Arakelov degrees, Weil heights, Fitting ideals and the explicit formula for Riesz sums. This rests on the README's overview and References.

## Not verifiable

- The description's umbrella counts (3,008 and 3,233 items): generated outside this folder.
- That [ShortProof] states no comparison of the colength predicate with lengths, elementary divisors or Fitting ideals (7.3 Origin): read in the two files that define the predicate and its Fitting-ideal lemmas only.

## Source issues

- none

## For the human reviewers

- Scope: the route follows [ShortProof], a Lean formalisation in a public repository (folder `grh` of lsernau/grh-lean at `72fead1`); the README cites no refereed publication for the route itself (README, References).
