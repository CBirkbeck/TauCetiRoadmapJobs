# Review of OneSidedPrimeSumBoundsAndAdmissibleData (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 232 changed lines since `c5393aa`. The folder's text is the one the previous review read, and every changed passage was recomputed here: the derivation in 6.2 of the prime number theorem for `R_q` from ZerosOfLFunctions §8.7 (classes, main terms, the Dirichlet series against `G_q` of 0.1, the value `c_q = G_q(1)`, the tail integral), the Arakelov degree of 7.2 (e), the Fitting-ideal comparison of 7.3 (e), and the new remarks of 0.2, 1.1, 1.2, 1.4 and 5.1, each against the supplier section or pinned declaration it names. There is no finding: one small correction (a pointer in 0.2 that the change made stale, carried from the previous review) and six format notes, four of them on untouched text. One scope question is left to the human reviewers.

## C01 — 0.2 still says that 6.2 uses the transform of the remainder, which 6.2's derivation no longer does

A reader who follows the pointer looks in 6.2 for a use of the transform and finds it only in the recorded method of [ShortProof], not in the derivation that 6.2's *Needs:* line covers. The sentence opening *The transform of the remainder* in 0.2 (line 208) reads "which the criterion and 6.2 use". After the change, the *Needs:* line of 6.2 has no 0.2, and Step 3 of the new *Proof route* proves by itself that `G_q(1)` is real and equal to `c_q`. "which the criterion and the method of the formal proof of 6.2 use" would be accurate.

## N01 — In the *Proof route* of 6.2 the letters `ψ`, `a`, `b` and `E` each carry two meanings

In one paragraph (lines 1157–1194) `ψ(t; a, r)` is Chebyshev's function and `ψ` also runs over the characters modulo `q` (line 1181), and `a`, `b`, `E(t)` are a residue class, a residue modulo `d` and the exceptional term, while elsewhere in the README they are the scales `a = xb`, `b` and the field `E` or the functions `E_ψ`. `Ψ(t; a, r)` for the prime sum and `u` for the residue modulo `d` would separate them.

## N02 — The layer guide gives algebraic numbers "Arakelov degrees"

Line 68 lists "norms, Arakelov degrees and Weil heights of algebraic numbers"; in 7.2 (e) the degree belongs to the fractional ideal that the number generates. "norms and Weil heights of algebraic numbers and the Arakelov degrees of the ideals they generate" would match 7.2 (e).

## N03 — Untouched text: README table of symbols, line 134, leaves the subscript of `c_ss` unexplained

The entry calls `c_ss` "the constant of the chain identity"; "(written `c_ss` as in [ShortProof])" would explain the subscript.

## N04 — Untouched text: README 7.4 (e), line 1613, reuses `C_q` for an arbitrary constant

In (c) and (d) `C_q` is the constant the item produces; in the hypothesis of (e) any constant is meant, and "for some constant `C`" would say so.

## N05 — Untouched text: the module docstring of `Suggested.lean` is silent on Layer 7

The docstring lists, layer by layer, what the file does not state, and says nothing of the comparisons of Layer 7, which now include 7.2 (e) and 7.3 (e). One line for Layer 7 would complete the list.

## N06 — Untouched text: README 3.7, line 814, gives the letter `m` two meanings within three lines

The modulus `q₀d` is "written `m` there", and the next sentence uses `m` for the number of lifts. "its modulus" in place of the first `m` would remove the clash.

<details><summary>What was checked</summary>

- The previous review (of `8ccf5b3`) had no finding. Its one small correction (the pointer in 0.2, "which the criterion and 6.2 use") is not repaired, the folder being unchanged since that head, and is C01 here; its six format notes stand unchanged and are N01–N06.
- Every changed passage: the overview, the layer guide, the Conventions sentence on *Proof route* paragraphs, the table of symbols, the remarks in 0.2, 1.1, 1.2, 1.4 and 5.1, the Layer 1 and Layer 7 introductions, 6.2 (Origin, *Proof route*, *In standard terms*, *Needs:*), 7.2 (Origin, (e), its route, the closing paragraph, *Needs:*), 7.3 (Origin, (e), its route, the closing paragraph, the Checks, *Needs:*), and Scope and ownership.
- Against the merge base all 8 layers are kept, no heading is removed or added, two lettered statements are added (7.2 (e), 7.3 (e)) and none is removed. `Suggested.lean` is unchanged and elaborates with three `sorry` warnings and nothing else.
- The automatic checks all passed. The dependency check reports no problem. The pull request changes no file outside the ShortGRH family's folders and index.
- The seeded sample falls in the change at 1.1, 6.2 and 7.3; the change adds or alters no locator into [ShortProof] there, and the cross-roadmap and library citations it adds were all opened.
- The pull request's title and description agree with this folder's change: the row "6.2: ZerosOfLFunctions", the listing of 7.2 and 7.3 among the comparison-layer derivations, the citation of §7.3 (e) by CompositeThetaLiftsAndShortForms 6.1, and the claims that no proof-layer section or lettered statement is removed and that this `Suggested.lean` is unchanged.
- Not verifiable: the description's umbrella counts, which are generated outside this folder; the sentence of 7.3's Origin (untouched) that [ShortProof] states no comparison.

</details>

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 0.2, new remark on the weight `Λ` | real `s ∈ (β,1)`; split prime `p` | `Λ`-weight: residue `Σ ord E_ψ/(φ s(1−s)) ≥ 0`, no twisted term; `χ_K(p^k)=1` gives `λ_q(p^k) = Λ·(1−1) = 0` | holds |
| 1.1 remark and 7.3 (e), first sentence | `ℤ_p`, `M=ℤ_p²`, `N=pℤ_p⊕ℤ_p`; `M=0`; `z=0`; `M=O`, `N=zO` | `Fitt₀=(p)`: contains `p`, not `1`, as `⊸_p` holds and `⊸_1` fails; `Fitt₀(0)=O`, empty det `1`; `0∈Fitt₀`; `Fitt₀(O/zO)=zO` | holds |
| 7.3 (e), converse over a valuation domain | `z = Σ c_j det A_j` | least-valuation `det A` divides the others, so `det A | z`; (d) converse then gives `M ⊸_z N` for all families | holds |
| 7.3 (e), endomorphism form | `N = y(M)+p^nM` | `N ⊂ M` so `M∩N = N`; definition of 1.1 is (e) at `z = p^l`, `0 ≤ l ≤ c` | holds |
| 7.3 (e) route against Tau Ceti `fittingIdeal_eq_minorsIdeal_ker`, `Submodule.minorsIdeal_eq_span_det` | `k=0`, `F=Oⁿ` | `Fitt₀ = (ker π).minorsIdeal(n)` = span of `b.det v`, `v_i ∈ ker π`: the `n×n` determinants with rows in `𝒦`; any commutative ring | agree |
| 1.2 and 1.4 remarks, sign of `d_T(b + fa(log b)⁴ − h_main)` | 4.2 (f), 3.3 (a), `a = xb`, `f ≥ 1`, 5.4 | `≤ d_T·fa(1/x + x^{0.04} − x⁴) < 0`, as `x ≥ (log b)^{100} ≥ 64^{100}` | holds |
| 1.2, 1.4 against DeterminantsOfThetaLiftChains §6.2 (a), (c), §6.3 (head) | statement | §6.2 (c): height `≤ d(b + fa(log b)⁴ − h_main)`; §6.3: `d(h_main − 3fa(log b)⁴) ≤ c + 2δ`, `d = d_T` | agree |
| 1.4 remark, `ξ_ι = 1` | constant family `1` | `Z(1)/Z(1) = 1`; 1.2 (f): height `≤ c` forces `c ≥ 0` | holds |
| 6.2 Step 1 against ZerosOfLFunctions §8.7 and Tau Ceti `RayClass/Rat.lean` | `K=ℚ`, modulus `(r)∞` | `Cl ≅ (ℤ/r)^×`, `φ(r)` classes; class of `I` is `absNorm I` mod `r`; weight `log p` at `(p^k)`; §8.7: exceptional terms `O(x^β)`, `β<1` | agree |
| Step 1, absorption | `(1−β₁)log t ≥ c₀√log t` | `t^{β₁} = t·e^{−(1−β₁)log t} ≤ t·e^{−c₀√log t}` | holds |
| Step 2, identity for `𝓔_q` | `q=1`, `d=3` | `ψ(t) − ψ(t;1,3) + ψ(t;2,3) − t`; main terms `t − t/2 + t/2 − t = 0`; `3|n`: weight `Λ(n)`, `χ_K = 0` | holds |
| Step 3, `R_q` as an integral | definition of 0.1 | `∫_1^y 𝓔 t^{−2} = Σλ(n)(1/n − 1/y) − (log y)/φ(q)` | agree |
| Step 3, Dirichlet series | one principal `ψ`; no principal `ψχ_K` | `φ⁻¹[1/(s−1) + Σ(E′/E_{ψχ} − E′/E_ψ)] − s/(φ(s−1)) = φ⁻¹[Σ(…) − 1] = G_q(s)` | agree |
| Step 3, `ψχ_K` not principal | `n ≡ 1 (q)`, nonresidue mod `d` | `ψ(n)χ_K(n) = −1 ≠ 1`; exists as `d` is odd and prime to `q` | holds |
| Step 3, tail integral | `t = e^{w²}`, `W = √log y` | `∫_W^∞ 2w e^{−c₀w} dw = (2/c₀²)(1 + c₀W)e^{−c₀W}`; below `(log y)^{−B}` eventually | agree |
| 6.2 library names | 8 Mathlib, 2 Tau Ceti | all exist; `differentiable_LFunction`, `LFunction_apply_one_ne_zero` take `χ ≠ 1`, used for nonprincipal characters only | agree |
| 7.2 (e) | `z = 2`, `1/2`, `1+i` | `deg^_n`: `−log 2`, `log 2`, `−½log 2`; least `c` by (d): `−log 2`, `log 2`; `habs(1+i) = ½log 2 ≥ −½log 2` | holds |
| 7.2 (e) against ArakelovGeometryAndAbelianHeights §1.3, Mathlib `FractionalIdeal.absNorm_span_singleton` | standard metric | §1.3: `deg^(𝔞) = −log N(𝔞)`, `deg^_n = deg^/[K:ℚ]`; `s = z`: `log 1 − Σ_η log|η(z)| = −log|N(z)|` | agree |
| C01: 0.2 line 208 against 6.2 *Needs:* | pointer | *Needs:* of 6.2 lists no 0.2; only the method paragraph uses the transform | stale pointer |
| Record against the merge base | layers, headings, letters | 8 and 8 layers; 0 headings removed, 0 added; 7.2 (e), 7.3 (e) added | kept |
| Headlines 0.2, 6.2 (c), conditional 6.3 (`Suggested.lean`, unchanged) | elaboration | three `sorry` warnings (lines 83, 97, 106), nothing else | stated |

- Locators checked: ZerosOfLFunctions §8.7 and ArakelovGeometryAndAbelianHeights §1.3 on main; DeterminantsOfThetaLiftChains §§6.2, 6.3 and ZeroFreeRegionsAndPrimesInShortWindows §4.2 at head (its overview and closing section describe 6.2 as this head has it).
- Library declarations opened at the pins. Mathlib: `DirichletCharacter.sum_characters_eq` (`NumberTheory/DirichletCharacter/Orthogonality.lean`), `DirichletCharacter.LSeries_twist_vonMangoldt_eq` (`NumberTheory/LSeries/Dirichlet.lean`), `LFunction_eq_LSeries`, `differentiable_LFunction`, `differentiable_LFunctionTrivChar₁`, `LFunctionTrivChar₁_apply_one_ne_zero` (`NumberTheory/LSeries/DirichletContinuation.lean`), `LFunction_apply_one_ne_zero` (`NumberTheory/LSeries/Nonvanishing.lean`), `Chebyshev.psi_le_const_mul_self` (`NumberTheory/Chebyshev.lean`), `FractionalIdeal.absNorm_span_singleton` (`RingTheory/FractionalIdeal/Norm.lean`). Tau Ceti: `ratModulusEquivZMod`, `coe_ratModulusEquivZMod_idealClass` (`NumberTheory/NumberField/Global/RayClass/Rat.lean`), `fittingIdeal`, `fittingIdeal_eq_minorsIdeal_ker` (`RingTheory/FittingIdeal/Basic.lean`), `Submodule.minorsIdeal_eq_span_det` (`RingTheory/FittingIdeal/Determinant.lean`).
- Cross-roadmap citations added by the change: 4 roadmaps, all resolved; no open pull request drops an id this README cites, and this pull request drops none.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD and no CYCLE line. Automatic checks: all passed. Elaboration: `sorry` the only warning. The elaborated signatures are those of main (file unchanged), so the one-tactic probe was not rerun.
- Downstream use: the input of 6.2 (b), `|R_q(y)| ≤ (log y)^{−B}` at `q = q₀, 1`, 5 clauses: PNT in progressions → ZerosOfLFunctions §8.7; ray classes of `ℚ` → Tau Ceti `ratModulusEquivZMod`; `Σ Λψ n^{−s} = −L′/L` → Mathlib `LSeries_twist_vonMangoldt_eq`; `E_ψ(1) ≠ 0` → Mathlib `LFunction_apply_one_ne_zero`, `LFunctionTrivChar₁_apply_one_ne_zero`; Chebyshev bound → Mathlib `Chebyshev.psi_le_const_mul_self`.
- Overlap check: read ZeroFreeRegionsAndPrimesInShortWindows (head), CompositeThetaLiftsAndShortForms (head, its 6.1 cites §7.3 (e) here), the ShortGRH index (head); the derivation of the prime number theorem for `R_q` is written here and referred to from ZeroFreeRegionsAndPrimesInShortWindows; `R_q` is defined in 0.1, so this roadmap is the owner. Nothing else shared.
- Source independence: changed passages only; 9 passages compared with 3 sources (ZerosOfLFunctions §8.7, ArakelovGeometryAndAbelianHeights §1.3, DeterminantsOfThetaLiftChains §§6.2–6.3), none shared; largest share of the locators is [ShortProof], whose text was not reread this round (the change adds no locator into it); no layer is added, removed or reordered, so the arrangement was not compared.
- Research link: the end theorems 6.3–6.4 are the Riemann hypothesis for Dirichlet L-functions and for `ζ`, reached by the route of [ShortProof] with Landau's theorem (Landau 1905); Layer 7 ties the route's objects to Arakelov degrees, Weil heights, Fitting ideals and the explicit formula for Riesz sums. Rests on the README's overview and References.

## Not verifiable

- The description's umbrella counts (3,008 and 3,233 items): generated outside this folder.
- That [ShortProof] states no comparison of the colength predicate with lengths, elementary divisors or Fitting ideals (7.3 Origin, untouched wording): its text was not read this round.

## Source issues

- none

## For the human reviewers

- Scope: the route follows [ShortProof], a Lean formalisation in a public repository; the README cites no refereed publication for the route itself (README, References).
