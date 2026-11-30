# Review of OneSidedPrimeSumBoundsAndAdmissibleData (pull request #3298 at 7660caf)
Folder: `TauCetiRoadmap/ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 509 changed lines since `30bd232`. I recomputed every statement the change adds (Layer 7, sections 7.1–7.4 with their Checks; the ten *In standard terms* paragraphs; the naming paragraphs of 1.1–1.3; the overview), resolved the new roadmap and library citations, compared Layers 0–6 with the merge base, and ran the dependency check and the elaboration. Accepted, with no finding: the comparisons of 7.1–7.4 hold as stated, the conditional bounds added to 0.1, 0.2, 6.1 and 6.2 follow from 7.4, every Check computes to its stated value, and no layer or item of the README on `main` is removed or renumbered. There is one small correction, to the description, and two format notes; none blocks. Two points are left to the human reviewers.

## C01 — The description does not say that this roadmap gains suppliers

The description lists the new suppliers of several roadmaps one by one, but for this one a reader has only the general sentence that each comparison layer has "a proof route resting on the general roadmaps that own the standard object". The README at the merge base names neither ArakelovGeometryAndAbelianHeights nor DiophantineApproximationAndTranscendence; at this head it cites the first seven times (7.1 and its *Needs:* line, 1.3, the scope section) and the second six times (1.2, 7.2 and its *Needs:* line, the scope section), and the *In standard terms* paragraph of 5.1 cites AdelicUnitaryGroupsAndAlgebraicModularForms §8.6, which this pull request adds.

A sentence such as this would complete the description: "OneSidedPrimeSumBoundsAndAdmissibleData gains two suppliers, both on main and named only by Layer 7 and the paragraphs that refer to it: ArakelovGeometryAndAbelianHeights (§§1.1–1.3) and DiophantineApproximationAndTranscendence (§0.2); its 5.1 also cites the section this pull request adds to AdelicUnitaryGroupsAndAlgebraicModularForms (§8.6)."

## N01 — The symbol `C_q` is reused for an arbitrary constant

In 7.4 (e) (line 1488) and in its echo in 0.2 (line 209) the hypothesis is `|R_q(y)| ≤ C_q·y^{β−1}`, while (c) and (d) introduce `C_q` as the constant those items produce. (e) holds for any constant; "for some constant `C`" would say so.

## N02 — The docstring of `Suggested.lean` does not mention Layer 7

The module docstring lists, layer by layer, what the file does not state (Layers 1–5, 6.1, 6.2 (a), (b), the end theorems), and the list stops at Layer 6. A line saying that the comparisons of Layer 7 are not stated there, and why (for instance that 7.3 and 7.4 rest on the predicates of Layer 1 and on a remainder for imprimitive characters that the file does not define), would keep the list complete.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 7.4 (a); 0.1 *In standard terms* | `q = 1`; general `q`, `d ∤ q` | Sum of constants: `−G_q(1) − 1/φ(q)`; principal term adds `+y/φ(q)`; total `−(y log y)/φ(q) − c_q y`. `q=1`: `1+γ−L′/L(1,χ_K) = −c₁` | holds |
| 7.4 (b), Check 2 | principal `ψ` mod 2; general `q′` | bracket `≤ log y/log p + 2`; total `≤ (log q′/log 2)·log y + 2 log q′ ≤ 2(1+log y) log q′` as `1/log 2 ≈ 1.44`; mod 2: `log 2·(⌊log₂ y⌋ + 2y/2^k)` | holds |
| 7.4 (c) | `y ≥ 2` | RiemannHypothesisStatementsAndConsequences §8.4a (b): remainder `= Σ′ m_ρ y^ρ/(ρ(1−ρ)) + A + B log y + O(1/y)`; (b) adds `O(log y)` | holds |
| 7.4 (d); 0.2, 6.2 *In standard terms* | `β = 1/2`; `β′ > β` | deleted Euler factors vanish only on `Re s = 0`; `|y^ρ| ≤ y^β`; `log y ≤ C y^{1/2}`; `C y^{β−1} ≤ y^{β′−1}` for large `y` | holds |
| 7.4 (e) | one zero of order `m` | kernel `1/(s(s−1))` with `−L′/L`: residue `m y^ρ/(ρ(1−ρ))`, the sign of §8.4a (b) and of 0.2; `∫₁^∞ log y·y^{−1−s}dy` finite for `Re s > 0` | holds |
| 7.4 (f); 4.1 *In standard terms* | `κ ≥ a/x₁ ≥ 1`, `y ≤ a`, `y = 0` | `(y/ν − κ)₊ = κ(y/(κν) − 1)₊`; nonzero only for `ν ≤ y/κ ≤ a`; `y = 0`: both sides `0`; class indicator `φ(q₁)⁻¹Σ ψ̄(u)ψ(ν)` | holds |
| 7.1 (a) | `φ ∈ 𝒪_ῑ·L`, `φ′ ∈ 𝒪_ι·L` | `|ι(conj c)| = |ῑ(c)| ≤ 1`, `e_iᵀGe_j ∈ ℤ`; `ℚ ∩ 𝒪_ι = ℤ_(ℓ)`, intersection over `ℓ` is `ℤ` | holds |
| 7.1 (b); 1.3 *In standard terms* | `F = ℚ`, `y = 1/3`, `L = ℤ`; general `F` | index 3, `δ = log 3`; general: `Σ_ℓ δ_ℓ log ℓ ≤ Σ_𝔮 len_𝔮 f(𝔮) log ℓ = log #` (as `1/e ≤ f`), and `log # ≤ Σ_ℓ δ_ℓ log ℓ·Σ_𝔮 ef = [F:ℚ]Σ δ_ℓ log ℓ` | holds |
| 7.1 (c), Check 1 | `F = ℚ(√2)`, `y = 1+√2`, `G = (1)` | degree `−½Σ_η log|η(y)|² = −log|N(y)| = 0`; covolume `≤ c` iff `c ≥ 2 log(1+√2) ≈ 1.763`; `0 ≥ −c` at `c = 0`: converse fails | holds |
| 7.1 (d), Check 2; 1.4 *In standard terms* | `G = (2)`, `L = ℤ`, `y = 1/3` | `disc(ℤy) = 2/9`, index 3: `log(2/9) + 2 log 3 = log 2 = log disc(L) ≥ 0`; families `1` and `Z(1)/Z(1)` of height `≤ 0` | holds |
| 7.2 (b), (c); 1.2 *In standard terms* | `z = √2`; general `z` | (c): `0 ≤ n_H α + (n_H/n) log|N z| + n_H Σ h_ℓ log ℓ`; `√2`: `c ≥ −½ log 2` (`H = 1/√2`), `habs = ½ log 2 ≥ −c` | holds |
| 7.2 (d), Check | `z = 2, 1/2, m` | `z = a/b`: `H = 1/a`, `α = −log a`, `h_ℓ = v_ℓ(b)`, sum `= −log|z|`; `2`: `c ≥ −log 2`; `1/2`: `c ≥ log 2`; `habs = log 2` for both | holds |
| 7.3 (a), (b), Check 1; 1.1 naming paragraph | `ℤ_p²`, `N = pℤ_p ⊕ ℤ_p`; `z = 0`; `n = 0` | length 1: `diag(p,1)` gives `⊸_p`, not `⊸_1` (`1 > 0`); `z = 0`: zero matrix, `0 | 0`, `len ≤ ∞`; chain of `v+2` gives a f.g. image of length `≥ v+1` | holds |
| 7.3 (c) | `p` a unit; `c = 0`; `c = 3/2` | unit: `len ≤ 0` iff `M = y(M) + M`, always; `l ≤ c` exists iff `l = ⌊c⌋` works (bound increases with `l`) | holds |
| 7.3 (d), Check 2; 1.1 *In standard terms* | `M = O`, `N = zO`; `z = 0`; `𝒪_ι` | `⊸_w` iff some `a` with `z | a | w`, iff `z | w`; `z = 0` forces `w = 0`; ideals `{|ι(w)| ≤ t}`, `t ∈ ℓ^ℚ ∩ [|ι(z)|, 1)`: infinite chain | holds |
| 6.1 *In standard terms* | `#Φ_a, #Φ_b ≤ f`, `x ≤ x₁`, `m ≤ 2√x` | `|rem| ≤ a f C′(x^{−1/2} + 2x₁^{−1/2}) ≤ 3C′ f a x^{−1/2}`; `m|rem| ≤ 6C′ f a` | holds |
| 0.2 *In standard terms* (sample 0.2) | `8 | q₀`, `d ≡ d₀ ≡ 7 (mod 8)` | `d` odd; `gcd(d, q₀) = gcd(d₀, q₀) = 1`, so 7.4 applies | holds |
| 5.1 *In standard terms* | AdelicUnitaryGroupsAndAlgebraicModularForms §8.6 at this head; ThetaLiftChainsAndTheSeesawIdentity §2.1 | §8.6 (a): `φ_ι(h) = ρ_ι(h)⁻¹ι(φ(h))`, isomorphism after `ℂ_p ⊗`, Hecke-compatible; (b): gauge `≤ 1` everywhere iff `φ_ι ∈ S(K, W_ι°)`; `Y_m ⊂ X_m = I_{n_m}` of rank `n_m − 1` | as cited |
| Overview, Layer 7 introduction | against 7.1–7.4 | "`c` at least minus twice the Arakelov degree": `c ≥ log disc(ℤy) = −2·deg`; every other sentence is a statement of 7.1–7.4 with the same hypotheses | consistent |
| Headlines 0.2, 6.2 (c), 6.3 conditional (Lean, unchanged) | elaborated types against the README | `8 ∣ q₀`, `d₀ % 8 = 7`, coprime, `1/2 < β`; `18480 ∣ q₀`, `d ≡ q₀/2 − 1`; `q₀ = 18480N`, `d₀ = 9240N − 1`: match; `simp`, `rfl` close none | stated |
| Headlines 6.3 unconditional, 6.4 | the diff | no hunk touches 6.3 or 6.4; the docstring names them as stated in GeneralizedRiemannHypothesisFromWindowBounds §§5.1–5.3 | unchanged |
| Sample 2.2, 2.3, 3.1–3.5, 3.7, 5.2 (untouched) | the diff | no hunk in them; no added statement cites them except 3.2 (weights `κ ≥ a/x₁ ≥ 1`, used in 7.4 (f): `x₁ | b`, 3.3 (d)) | not affected |

- The record: the merge base and this head have the same layer ids and titles for Layers 0–6; the head adds Layer 7. The 24 deleted lines are reflowed prose in the overview and the Conventions, one sentence of the Conventions narrowed to Layers 0–6, and two scope bullets that now end with `;`. No item, Check or statement is removed.
- Earlier review: it had no finding. Its small correction (the description) and its format note (`C_q`) are not repaired; the folder and the description are unchanged since, and they stand as C01 and N01.
- 12 cross-roadmap citations resolved. On main: ArakelovGeometryAndAbelianHeights §§1.1, 1.2, 1.3 (`deg = log #(L/O_K s) − Σ_σ log‖s‖_σ`, the sum over all embeddings); DiophantineApproximationAndTranscendence §0.2 (`Habs = H_rel^{1/D}`, `mahlerMeasure_inv`, `log M = d·habs`); RiemannHypothesisStatementsAndConsequences §8.4a (a), (b); PositivityOfDirichletSeriesWithKernels §6.4; RieszSumsOverPrimesAndExceptionalZeros §1.4i. At this head: ZeroFreeRegionsAndPrimesInShortWindows §3.5; ThetaLiftChainsAndTheSeesawIdentity §2.1; CongruencesOfTwistedThetaLifts §1.5 (item 3, its "twisted lattice"); AdelicUnitaryGroupsAndAlgebraicModularForms §8.6 (a), (b), re-read because that README changed after the earlier review.
- 12 library declarations opened at the pins. Mathlib: `NumberField.prod_abs_eq_one` (NumberTheory/NumberField/ProductFormula.lean:98), `Algebra.norm_eq_prod_embeddings` (RingTheory/Norm/Transitivity.lean:261), `DirichletCharacter.sum_characters_eq` (NumberTheory/DirichletCharacter/Orthogonality.lean:71), `sum_char_inv_mul_char_eq` (:82), `LFunction_changeLevel` (NumberTheory/LSeries/DirichletContinuation.lean:149), `LFunctionTrivChar_residue_one` (:181), `LFunction_apply_one_ne_zero` (NumberTheory/LSeries/Nonvanishing.lean:412), `Ring.ord_eq_addVal` (RingTheory/OrderOfVanishing/Noetherian.lean:89), `Module.length` (RingTheory/Length.lean:31). Tau Ceti: `Matrix.exists_smith_normal_form_of_isDiscreteValuationRing` (LinearAlgebra/Matrix/SmithNormalForm/Basic.lean:39), `Matrix.det_gram_le_prod_norm_sq` (Analysis/InnerProductSpace/Gram/Hadamard.lean), `Matrix.PosSemidef.det_fromBlocks_le` (Analysis/Matrix/PosSemidef/Determinant.lean:85).
- Overlap check: read RiemannHypothesisStatementsAndConsequences, RieszSumsOverPrimesAndExceptionalZeros, GeneralizedRiemannHypothesisFromWindowBounds, ZeroFreeRegionsAndPrimesInShortWindows, DeterminantsOfThetaLiftChains and the ShortGRH siblings this pull request changes. Riesz remainders of primitive characters: RiemannHypothesisStatementsAndConsequences §8.4a (b), cited here; their extension to imprimitive characters (7.4 (a), (b)) is defined nowhere else (RieszSumsOverPrimesAndExceptionalZeros says its display for imprimitive characters is notation, not a definition), so this roadmap owns it. The colength comparison 7.3 is owned here; CompositeThetaLiftsAndShortForms cites 7.3 (b), (d) and does not restate them. Nothing else shared.
- Dependency check: `depcheck: 44 roadmaps, 365 edges, 0 problem(s)`. The two new suppliers are on main; no *Needs:* line of Layers 0–6 names Layer 7. Outside the folder the pull request changes only README files of the ShortGRH family.
- Automatic checks: all passed. Elaboration of `Suggested.lean` (unchanged by the pull request): three `declaration uses sorry` warnings and nothing else. One-tactic probe on a copy (`simp`, `rfl`, `infer_instance`): closes none of the three theorems. The elaborated signatures show no lost binder.
- Source independence: changed passages only: 8 passages compared with 5 texts (RiemannHypothesisStatementsAndConsequences §8.4a, ArakelovGeometryAndAbelianHeights §§1.1, 1.3, DiophantineApproximationAndTranscendence §0.2, AdelicUnitaryGroupsAndAlgebraicModularForms §8.6, PositivityOfDirichletSeriesWithKernels §6.4), none shared beyond formulas; the changed passages carry no locator into an external text; largest share [ShortProof], which carries nearly all external locators of the README (60 mentions); the added Layer 7 maps onto nothing in it according to the README, and [ShortProof] itself was not opened.
- Research link: the end theorems 6.3–6.4 are the Riemann hypothesis for Dirichlet L-functions and for `ζ`, by the route of [ShortProof] with Landau's theorem (Landau 1905). Layer 7 ties the route's objects to the explicit formula for Riesz remainders, Arakelov degrees and Weil heights. Rests on the README's overview and References.

## Not verifiable

- "[ShortProof] states no such comparison" (Origins of 7.1, 7.2, 7.4) and "[ShortProof] proves the implications 1.1 (f) and 1.1 (g), and states no comparison" (Origin of 7.3): the repository at commit `72fead1` is not among the recorded sources and was not opened; the sentences are negative statements about a whole repository.

## Source issues

- none

## For the human reviewers

- Scope: the route follows [ShortProof], which the References (README line 1582) describe as a Lean formalization of RH and GRH in a GitHub repository at commit `72fead1`; no refereed publication is cited for the route. The change adds only comparisons with standard theory.
- Not tested: [ShortProof], the source with the largest share of locators, was not opened; wording and arrangement were not compared with it. The changed passages carry no locator into it.
