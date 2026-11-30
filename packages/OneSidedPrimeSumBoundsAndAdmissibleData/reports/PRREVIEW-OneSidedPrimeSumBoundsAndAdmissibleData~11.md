# Review of OneSidedPrimeSumBoundsAndAdmissibleData (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 509 changed lines since `30bd232`. I checked every statement and paragraph the change adds: Layer 7 (7.1–7.4 with their Checks), the ten *In standard terms* paragraphs, the naming paragraphs of 1.1–1.3 and the overview. I recomputed each statement on explicit instances, resolved the new roadmap and library citations, compared Layers 0–6 with the merge base, and ran the dependency check and the elaboration. Accepted, with no finding. The comparisons of 7.1–7.4 hold as stated: index and covolume against the Arakelov degree, the constant-family height against the norm and the Weil height, the colength against length and elementary divisors, and `R_q` against Riesz remainders with the explicit formula. So do the conditional bounds added to 0.2, 6.1 and 6.2, and every Check of Layer 7 computes to the stated value. Nothing in Layers 0–6 is removed or renumbered. There is one small correction, to the description, and one format note; neither blocks. Two points are left to the human reviewers.

## C01 — The description does not say that this roadmap gains suppliers

The description says only, in general, that each comparison layer has "a proof route resting on the general roadmaps that own the standard object". A reader therefore cannot tell that this roadmap's citation graph grows. In this folder it gains three citations:

- ArakelovGeometryAndAbelianHeights §§1.1–1.3, on main (7.1 and its *Needs:*, line 1309);
- DiophantineApproximationAndTranscendence §0.2, on main (1.2, line 332; 7.2 and its *Needs:*, line 1368);
- AdelicUnitaryGroupsAndAlgebraicModularForms §8.6, a section that this same pull request adds (the *In standard terms* paragraph of 5.1).

A sentence such as this would make the description complete: "OneSidedPrimeSumBoundsAndAdmissibleData Layer 7 newly cites ArakelovGeometryAndAbelianHeights §§1.1–1.3 and DiophantineApproximationAndTranscendence §0.2, and its 5.1 cites AdelicUnitaryGroupsAndAlgebraicModularForms §8.6, added here."

## N01 — The symbol `C_q` is reused for an arbitrary constant

In 7.4 (e) (line 1488), and in its echo in 0.2 (line 209), the hypothesis is written `|R_q(y)| ≤ C_q·y^{β−1}`. But `C_q` was fixed in (c) and (d) as the constants those items produce, while (e) holds for any constant. Writing "for some constant `C`" would remove the ambiguity.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 7.4 (a) / 0.1 *In standard terms* | `q = 1`; general `q` with `d ∤ q` | `q=1`: constants `(1+γ) − L′/L(1,χ_K) = −c₁` ✓; no `ψχ_K` principal (CRT `n≡1 (q)`, `χ_K(n)=−1`); `y/φ(q)` cancels via `G_q(1)` | holds |
| 7.4 (b) | principal `ψ` mod 2, `y = 1, 2` | `y=1`: `log 2` both sides; `y=2`: `(1+1)log 2` vs `⌊1⌋+2·2/4 = 2` ✓; bound `2(1+log y)log 2` ✓ | holds |
| 7.4 (c) | `y ≥ 2`, `q′ = q, qd` | §8.4a (b): `E_ψ(y)=A+B log y+O(1/y)`; (b) adds `≤2(1+log y)log(qd)` ⇒ `≤ C_q log y` | holds |
| 7.4 (d) | `β = 1/2`; zeros of `L(ψ°)` vs `L(ψ)` | Euler factors vanish only on `Re s = 0`, so `Re ρ ≤ β`; `|y^ρ| ≤ y^β`; `Σ1/|ρ(1−ρ)| < ∞`; `log y ≤ C y^{1/2}` | holds |
| 7.4 (e) | residue at a zero of order `m` | kernel `1/(s(s−1))`: `−m/(ρ(ρ−1)) = m/(ρ(1−ρ))`, as in §8.4a (b) and 0.2; convergence iff `Re s > β` | holds |
| 7.4 (f) / 4.1 *In standard terms* | `κ ≥ a/x₁ ≥ 1`, `y ≤ a` | `(y/ν−κ)₊ = κ(y/(κν)−1)₊`; `ν ≤ y/κ ≤ a`; class indicator `φ(q₁)⁻¹Σψ̄(u)ψ`; inert `p`: `λ₁(p^e)=2log p` (odd `e`), `0` (even) | holds |
| 7.1 (a) | `φ ∈ 𝒪_ῑL`, `φ′ ∈ 𝒪_ιL` | `conj(c) ∈ 𝒪_ι` since `|ι(c̄)| = |ῑ(c)| ≤ 1`; `e_iᵀGe_j ∈ ℤ`; `ℚ ∩ ⋂_ℓ ℤ_(ℓ) = ℤ` | holds |
| 7.1 (b) | `F=ℚ`, `y=1/3`, `L=ℤ`; general `F` | index `3`: `u=(3)` gives `δ=log 3`, none smaller (`|ι(det u)| ≤ 1/3` at `ℓ=3`); `Σδ_ℓ log ℓ ≤ log# ≤ [F:ℚ]δ` | holds |
| 7.1 (c), Check 1 | `F=ℚ(√2)`, `y=1+√2`, `G=(1)` | `|η(y)|² = 3±2√2`; covolume `≤ c` iff `c ≥ 2log(1+√2) ≈ 1.763`; `deĝ 𝒪_F = 0 ≥ −c` at `c = 0` ⇒ converse fails ✓ | holds |
| 7.1 (d), Check 2; 1.4 *In standard terms* | `G=(2)`, `y=1/3` | `disc(ℤy)=2/9`, index `3`: `log(2/9)+2log 3 = log 2 = log disc ℤ ≥ 0`; families `1`, `Z(1)/Z(1)` have height `≤ 0` | holds |
| 7.2 (b), (d), Check | `z = 2, 1/2, m` | `z=2`: `H=1/2`, `c=−log 2`; `z=1/2`: `h₂=1`, `c=log 2`; `habs = log 2` both; (b) for `z=2`: `0 = log 2 − log 2` | holds |
| 7.2 (c); 1.2 *In standard terms* | `z = √2` | (c): `c ≥ −½ log 2`, attained by `H = 1/√2`, `Hz = 1`; `habs(√2) = ½ log 2 ≥ −c`; (f) via geometric mean | holds |
| 7.3 (a), (b), Check 1 | `ℤ_p²`, `N = pℤ_p ⊕ ℤ_p`; `z = 0` | length `1`: `⊸_p` via `diag(p,1)`, not `⊸_1` (`1 > v(1) = 0`); `z=0`: `v=∞`, zero matrix `det 0 | 0` | holds |
| 7.3 (c) | `p` a unit; `p = 0` | unit: `v(p)=0`, both sides always true; `p=0` excluded (`v(0)=∞`) | holds |
| 7.3 (d), Check 2; 1.1 *In standard terms* | `M=O`, `N=zO`; `z=0`; `𝒪_ι` | `⊸_w` iff `z | w`; `z=0` forces `w=0` ✓; `{|ι(w)| ≤ t}`, `t ∈ ℓ^ℚ ∩ [|ι(z)|,1)`: infinite chain | holds |
| 1.3 *In standard terms* | `F=ℚ` | `disc(ℤy) ≤ e^c`, `[ℤy : ℤy∩L] ≤ e^δ`; Check 2 values `2/9`, `3` | holds |
| 0.2 *In standard terms* | `d ≡ d₀ (q₀)`, `8 | q₀`, `(d₀,q₀)=1` | `d` odd and `d ∤ q₀`; `C y^{β−1} ≤ y^{β′−1}` for large `y` when `β′ > β` | holds |
| 5.1 *In standard terms* | ThetaLiftChains §2.1; Adelic §8.6 at head | `Y_m` standard definite of rank `n_m − 1` ✓; §8.6 (a) `φ_ι = ρ_ι(h)⁻¹ι(φ(h))`, (b) gauge `≤ 1` ⇔ values in `W_ι°` ✓ | holds |
| 6.1 *In standard terms* | `#Φ_a, #Φ_b ≤ f`, `x ≤ x₁`, `m ≤ 2√x` | `|rem| ≤ a f C′(x^{−1/2}+2x₁^{−1/2}) ≤ 3C′fa x^{−1/2}`; `m|rem| ≤ 6C′fa ≤ fa(log b)⁵` | holds |
| 6.2 *In standard terms* | `q₀=18480`, `φ(q₀)=3840` | `C x^{−1/2} ≤ 3843·x^{−1/2+6ε}` once `x^{6ε} ≥ C/3843` ⇒ (b), (c) | holds |
| Headlines 0.2, 6.2 (c), 6.3 (Lean, untouched) | elaborated types vs README | `8|q₀`, `d₀%8=7`, coprime, `β>1/2`; `18480|q₀`, `d≡q₀/2−1`; `q₀=18480N`, `d₀=9240N−1`: match; `simp` closes none | stated |
| Headlines 6.3 unconditional, 6.4 | diff hunks | no hunk touches 6.3/6.4; docstring names them as stated in GeneralizedRiemannHypothesisFromWindowBounds §§5.1–5.3 | unchanged |
| Sample 2.1, 2.2, 3.3 (b), 4.2 (a) (untouched) | `q₀=18480`, `d=9239` | `9239 ≡ 7 (8)`; `f = Tφ(q₀) = 3840T`; `r` odd, `m` even ⇒ `k = r+1−m` even; `#Φ_a = T` | consistent |
| Sample 3.1, 3.4, 3.5 (untouched) | `m=2, L=7, κ≡1, M=e^{140}`; weights; `n=1,H=2,L=1,o=2` | `log N₋ ∈ [85.7, 92.7] ⊂ [14, 336]`; `−κ₀−jΔ = −κ_j`; size `≥ 1/2`, one element | consistent |
| Sample 3.2, 3.6 (untouched) | the change does not touch or cite them | no statement of the change depends on them | not affected |

- The record: the merge base and the head have the same layer ids and titles, Layers 0–6, and the head adds Layer 7. The deleted lines are reflowed prose in the overview and the Conventions and two scope bullets ended with `;`. No item, Check or statement is removed.
- 12 cross-roadmap citations resolved, on main and at the head of the open revision that touches them. On main: ArakelovGeometryAndAbelianHeights §§1.1, 1.2, 1.3 (normalisation: sum over embeddings, `deg = −Σ_σ log‖s‖_σ`); DiophantineApproximationAndTranscendence §0.2 (`Habs`, `H_rel`, `mahlerMeasure_inv`, `log M = d·habs`); RiemannHypothesisStatementsAndConsequences §8.4a (a), (b); PositivityOfDirichletSeriesWithKernels §6.4; ZeroFreeRegionsAndPrimesInShortWindows §3.5; ThetaLiftChainsAndTheSeesawIdentity §2.1; CongruencesOfTwistedThetaLifts §1.5. At this head: AdelicUnitaryGroupsAndAlgebraicModularForms §8.6 (a), (b). Every one of these headings is also present at the head of the open revision that touches them.
- 16 library declarations opened at the pins:
  - Mathlib: `NumberField.prod_abs_eq_one` (ProductFormula.lean:98), `Algebra.norm_eq_prod_embeddings` (Norm/Transitivity.lean:261), `DirichletCharacter.sum_characters_eq` (Orthogonality.lean:71), `sum_char_inv_mul_char_eq` (:82), `LFunction_changeLevel` (DirichletContinuation.lean:149), `LFunctionTrivChar_residue_one` (:181), `LFunction_apply_one_ne_zero` (Nonvanishing.lean:412), `Ring.ord_eq_addVal` (OrderOfVanishing/Noetherian.lean:89), `Module.length` (Length.lean:31), and four `Behrend` declarations (Behrend.lean:111, 134, 163, 246).
  - Tau Ceti: `Matrix.exists_smith_normal_form_of_isDiscreteValuationRing` (SmithNormalForm/Basic.lean:39), `det_gram_le_prod_norm_sq` (Gram/Hadamard.lean:115), `PosSemidef.det_fromBlocks_le` (PosSemidef/Determinant.lean:85).
- Overlap check: read GeneralizedRiemannHypothesisFromWindowBounds, RiemannHypothesisStatementsAndConsequences, RieszSumsOverPrimesAndExceptionalZeros, FrobeniusRestrictedRieszSums, ZeroFreeRegionsAndPrimesInShortWindows and DeterminantsOfThetaLiftChains, and the ShortGRH siblings changed by this pull request.
  - Riesz remainders: RiemannHypothesisStatementsAndConsequences §8.4a owns those of primitive characters, which this roadmap cites. The extension to imprimitive characters (7.4 (a), (b)) is stated nowhere else, so this roadmap owns it.
  - Colength comparison: owned here (7.3). CompositeThetaLiftsAndShortForms Layer 6 cites 7.3 (b), (d) consistently and does not restate them.
  - Nothing else is shared.
- Dependency check: `depcheck: 45 roadmaps, 389 edges, 0 problem(s)`. No Layer 0–6 *Needs:* line cites Layer 7.
- Automatic checks: all passed. Elaboration: `lake env lean` of `Suggested.lean` (unchanged by the pull request) gives three `declaration uses 'sorry'` warnings only. One-tactic probe: `simp` leaves goals in all three theorems. The worker's elaborated signatures show no lost binder.
- Source independence: changed passages only. 12 passages compared with 4 texts: ArakelovGeometryAndAbelianHeights §1.3, DiophantineApproximationAndTranscendence §0.2, RiemannHypothesisStatementsAndConsequences §8.4a (b) and AdelicUnitaryGroupsAndAlgebraicModularForms §8.6. No wording is shared. The changed passages carry no locator into an external text. Largest share: [ShortProof], about 32 of 37 external locators. The added layer was compared with that source's arrangement: the README says [ShortProof] states no comparison, so Layer 7 maps onto nothing there. I did not open [ShortProof] itself.
- Research link: the end theorems 6.3–6.4 are the generalized Riemann hypothesis for Dirichlet L-functions and Riemann's hypothesis. Layer 7 relates the route's objects to the explicit formula for Riesz remainders and to Arakelov degrees and Weil heights. This rests on the README's overview and References ([ShortProof]; Landau 1905).

## Not verifiable

- The provenance sentences "[ShortProof] states no such comparison" (7.1, 7.2, 7.4 Origins) and "[ShortProof] proves the implications 1.1 (f) and 1.1 (g)" (7.3 Origin): I did not open the repository at commit `72fead1`.

## Source issues

- none

## For the human reviewers

- Scope: the route this roadmap plans follows [ShortProof]. The README's References (line 1582) describe it as a Lean formalization of the Riemann hypothesis and GRH, in a GitHub repository (commit `72fead1`). No refereed publication is cited for the route. The change adds only comparisons with standard theory.
- Not tested: the source with the largest share of locators, [ShortProof], was not opened in this review. The changed passages carry no locator into it.
