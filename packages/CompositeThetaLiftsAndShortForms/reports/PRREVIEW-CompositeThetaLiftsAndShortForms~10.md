# Review of CompositeThetaLiftsAndShortForms (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 142 changed lines since `30bd232`. Accepted, with no findings. I recomputed every added statement and checked it against the cited supplier sections and the formal statements. These are the reading of the colength through elementary divisors and lengths (Summary, Conventions, 4.9, Layer 6) and the Satake-parameter reading of 3.5 (a). Every layer and item of the README on `main` is kept. There are two small corrections, one of them on untouched text, and two format notes; none blocks. The scope and licence questions about the formal proof the family follows are left to the human reviewers.

## C01 — The description does not say that this roadmap gains a supplier, AdelicUnitaryGroupsAndAlgebraicModularForms.

A reader of the pull request cannot tell from its text that this roadmap's supply changes. The method and *Needs:* line of 6.1 and the new entry under "From other roadmaps" (line 1694) cite AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (a), (b). The README at the merge base does not cite that roadmap at all. The README also newly cites ThetaLiftChainsAndTheSeesawIdentity §2.10 (a), but that roadmap was already a supplier. The description speaks of the comparison layers only in general terms ("a proof route resting on the general roadmaps that own the standard object") and names no supplier added to any roadmap. A sentence such as "CompositeThetaLiftsAndShortForms gains AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (a), (b) as a supplier, cited only by its Layer 6" would state it.

## C02 — Untouched text: the bullet on ThetaLiftsForDefiniteUnitaryGroups §2.2 under *Not owned here* says that the *Needs:* line of 3.5 names its case as background, but that line cites WeilRepresentationsOnBanachSpacesOfData §9.3.

The new paragraph *In standard terms* of 3.5 sends the reader to this bullet ("see Not owned here", line 1028). Its last clause (lines 1656–1657) does not match the *Needs:* line of 3.5 (lines 1030–1038). That line has no background entry and cites WeilRepresentationsOnBanachSpacesOfData §9.3 for the operator identity. For a separate pull request: replace "its *Needs:* line therefore names that case as background and does not cite §2.2" with "its *Needs:* line takes that case from WeilRepresentationsOnBanachSpacesOfData §9.3 and does not cite §2.2".

## N01 — The *Origin:* line of 6.1 uses none of the five forms that the family index prescribes.

The family index (`TauCetiRoadmap/ShortGRH/README.md`, lines 200–204) lists those forms. OneSidedPrimeSumBoundsAndAdmissibleData §7.3 writes "this roadmap's own formulation:" for a section of the same kind, and the same words would fit here.

## N02 — In the *Needs:* line of 6.1 and in the contract from OneSidedPrimeSumBoundsAndAdmissibleData, `N` names a submodule.

See lines 1607–1609 and 1669–1672. Everywhere else `N` is the level prime (in Layer 1, the number of letters). Writing `M′`, as in the statement of 6.1, would avoid a third meaning.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Summary (1), parenthetical: colength ⇔ sublattice with elementary divisors of total valuation ≤ `err(p)·dim` | `M = 𝒪_ι²`, `S = span(pε₁, p^{1/2}ε₂)` | total valuation `3/2`; colength divides `p²` (yes, `diag(p, p^{1/2})`), `p` (no: product of divisors has valuation `3/2 > 1`) | both sides agree |
| Summary paragraph, Layer 6 intro, Conventions: over a DVR, colength `| z` ⇔ length `≤ v(z)` | `ℤ_p²`, `N = pℤ_p ⊕ ℤ_p`; `z = p`, `z = 1` | length `1`; `diag(p,1)` works for `p`; for `1` a unit matrix cannot reach `N`; `1 ≤ 1`, `1 > 0` | agree (OSPSB §7.3 (b)) |
| Layer 6 intro: `𝒪_ι/p𝒪_ι` has infinite length | ideals `p^{j/k}𝒪_ι`, `0 ≤ j ≤ k` | `k + 1` distinct ideals for each `k`; `v_p(ι(p^{1/k})) = 1/k` | holds |
| Conventions gloss at `z = 0` | zero matrix; all `α_i = 0` | `det = 0 | 0`; `∏α_i = 0 | 0`, `α_iε′_i = 0 ∈ M′`; DVR `v(0) = ∞` | both true |
| 6.1 (a), degenerate ranks and units | `n = 0`; `z` a unit | empty family, `det = 1 | z`, empty product `1 | z`; unit `z`: `M′ = M` on both sides | agree (OSPSB §7.3 (d)) |
| 6.1 (b) / 4.9: `∏α_i | p^l` ⇔ `Σ v_p(ι α_i) ≤ l` | `err(p) = 0` (`l = 0`); `α_i = 0` | `l = 0` forces units, `S` everything; `α = 0`: `v = ∞ > l`, `0 ∤ p^l` | agree |
| 6.1 method: `𝓜_ι ∩ 𝒮^ram` free, basis from Smith form | `D_X = 2`, `𝒮^ram = ℂ·(p,1)`, chosen basis `(p², p)` | `C = U₁·diag(p,0)`, `U₁ = [[p,1],[1,0]]`; column `(p,1)` = saturated generator, not `(p²,p)` | saturation correct |
| 6.1 method: an `𝒪_ι`-basis of `𝓜_ι` is a `ℂ`-basis | relation `Σc_ib_i = 0` | divide by `c_j` of largest `|ι(c_j)|`: `𝒪_ι`-relation with coefficient `1`, contradiction | holds |
| 6.1 method: integral representatives, gauge constant on classes | AUGAMF §6.6 (b), (a) | `γ_f g ∈ G_f^{(p)}`; gauge invariant under rationals and `G_f^{(p)} ⊇ K° ⊇ K₀`; at `k ∈ G_f^{(p)}`, `≤ 1` ⇔ coordinates in `𝔬_ι` | holds |
| 6.1, DVR paragraph | `ℤ_p`, `M = ℤ_p/p²`, `M′ = 0`, `z = p` | length `2 > 1`; `a·1̄ = 0` needs `p² | a`, so `a ∤ p` | both false, agree |
| 3.5, *In standard terms*: exponent identity | `n_e = 2`, `t = 1`; general | `z^{t+1}·N𝔩^{(n_e−1)/2} = z³ = N𝔩^{(n_{e+1}−1)/2}`; in general `z^{n_e+t}` on both sides | holds |
| 3.5: reciprocal roots = `N𝔩^{(n−1)/2}` × Satake parameters | `n = 2`, `λ_i = q^{i(n−i)/2}e_i(α)` | `U`: `q^{1/2}(α₁+α₂)`; `U²`: `q·α₁α₂` = products of `q^{1/2}α_j` | holds (WRBSD §9.3) |
| 3.5: extra parameters = roots of `R` ÷ `N𝔩^{(n_{e+1}−1)/2}` | formal `R = ∏_{k≤t}(1 − q^k z^{n_e}χU)` | `q^k z^{n_e}χ / z^{n_e+t} = χ·q^{k−t/2}`; TLFDUG §2.2 segment `χ q^{(d−n−1)/2−i}`, `d − n = t + 1` | agree |
| 3.5 (a): rescaling `z^{t+1}` has no character factor | formal `exists_heckePolyOp_lift` | rescaling exactly `z^{t+1}·U`; both sides use one character, so `q^kαβ⁻¹ = z^{t+1}` | "parameters of `φ`" correct |
| 2.4 (d) (sampled): `𝓜_ι` is an `𝒪_ι`-module | AUGAMF §6.6 (a); formal `integralSourceForms` | `γ(cξ) = |ι(c)|γ(ξ)`, ultrametric; formal: comap of gauge `≤ 1` | matches |
| 4.8 (sampled), read by 6.1 (b) | formal `exists_colengthDvd_gaugeLe_compositeLift` | `l ≤ allowedLoss·finrank`, colength of `S` in integral forms `| p^l`, `φ ∈ S ∩ ramified`; 6.1 uses `S ∩ 𝓜_ι` | matches |
| 4.9 (headline 1) | formal `exists_err_gaugeLe_compositeLift` (d) | `S ≤ 𝓜_ι ⊓ 𝒮^ram`, colength `| p^l`, `l ≤ err·finrank` = README (d) | matches; not statable at the pins (docstring) |
| 5.4, 5.7 (headlines 2, 3) | Suggested.lean docstring | unchanged; named as not statable (no adelic unitary groups or automorphic forms at the pins) | no change needed |

- Source locators checked: 5 declarations in four files of [ShortProof] at `72fead1`: `New.IsValuationPair.smith_normal_form` (IntegralLattices line 261), `exists_heckePolyOp_lift` (ValuationAtNonSplitPrimes line 479), `exists_colengthDvd_gaugeLe_compositeLift` and `exists_err_gaugeLe_compositeLift` (LocalDivisibility lines 411, 498), `integralSourceForms` (MarkedPrimes line 78).
- Cross-roadmap citations resolved (9): OneSidedPrimeSumBoundsAndAdmissibleData §1.1 (f), §7.3 (b), (d); AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (a), (b) (on `main` and at this head); ThetaLiftChainsAndTheSeesawIdentity §2.10 (a); AutomorphicFormsOnReductiveGroups §7.5 (`main`); WeilRepresentationsOnBanachSpacesOfData §9.3 *In standard terms* and §10.7 (b); ThetaLiftsForDefiniteUnitaryGroups §2.2 (`main`).
- Library declarations opened: Mathlib `NumberField.IsCMField` (`NumberTheory/NumberField/CMField.lean:70`). Tau Ceti `Matrix.exists_smith_normal_form_of_isDiscreteValuationRing` (`LinearAlgebra/Matrix/SmithNormalForm/Basic.lean:39`, DVR only) and `Matrix.exists_mul_mul_eq_diagonal` (`.../Diagonal.lean:44`, PID only). Neither pin has the Smith form over a non-discrete valuation ring, so the background entry in the *Needs:* line of 6.1 stands.
- The record: the merge-base README has Layers 1–5. The head keeps every id and subject and adds Layer 6. The six removed lines are all re-wrapped and extended, and no item is removed.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` exits with status 0 and prints nothing. The file declares nothing, so there were no `#check` signatures to compare.
- Nothing outside the roadmap folders of the family changed.
- Overlap check: read OneSidedPrimeSumBoundsAndAdmissibleData, ThetaLiftChainsAndTheSeesawIdentity, DeterminantsOfThetaLiftChains (on `main`) and LocalGainOfThetaChains (open). The colength and its comparison with elementary divisors and length are owned by OneSidedPrimeSumBoundsAndAdmissibleData §1.1, §7.3 and cited here. Nothing else is shared with Layer 6.

Source independence: changed passages only. I compared 7 passages with 1 external source ([ShortProof], three files) and 4 supplier roadmaps (OSPSB §1.1/§7.3, AUGAMF §6.6, WRBSD §9.3, TLFDUG §2.2). Nothing is shared beyond formulas and supplier statements recalled with their citation. The largest share is [ShortProof], 57 of 61 locators. The added Layer 6 has no counterpart in it (it is not part of the formal proof), so its arrangement is independent.

Research link: Layers 1–5 are the divisibility and size half of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData. That theorem belongs to the formal proof [ShortProof] (2026) of a zero-free half-plane for Dirichlet L-functions. Its inputs include Stepanov's method (Bombieri 1973), class numbers of genera (Borel 1963) and Schur algebras (Green 1980; Benson–Doty 2009). This rests on the README and its References.

## Not verifiable

- The seeded targets 1.1, 1.7, 2.1, 2.7, 2.9, 3.1, 3.3, 3.7, 4.6, 5.5, 5.6 and 5.7 lie in untouched text that the change does not affect. By the rules of a review of a change they were not re-checked.

Automatic checks set aside as false positives: the scan for TeX-only syntax flagged five spots on README lines 381 and 533 (untouched 1.7 (f) and 1.12 (a)). All five are inside code spans that continue across a line break, and Markdown renders them as code.

## Source issues

- none

## For the human reviewers

- Scope: 57 of the README's 61 locators point to [ShortProof]. That is an unpublished formal Lean proof in a GitHub repository (`lsernau/grh-lean`, commit `72fead1`), and it is the route this family follows. The four published works are cited for adapted lemmas only.
- Licence: I read four files of that repository. Three of them I fetched through the sources service as the owner's own page, which is how the family's other manifests classify it. I did not check the repository's licence.
