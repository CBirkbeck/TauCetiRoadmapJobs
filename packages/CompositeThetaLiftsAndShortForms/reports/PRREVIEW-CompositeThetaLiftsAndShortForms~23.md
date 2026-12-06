# Review of CompositeThetaLiftsAndShortForms (pull request #3533 at a182f34)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 228 changed lines since `c5393aa`. Every changed passage was checked again at this head: the Fitting-ideal readings of 6.1 (c) and (d) against OneSidedPrimeSumBoundsAndAdmissibleData §7.3 (e) and the pinned Tau Ceti, and the new readings in the Conventions, 1.1 (b), 1.2, 1.3, 1.5 (a), 1.7 (f), 2.4, 4.9, 5.1 and 5.6 against the Mathlib declarations and supplier sections they cite. Every statement holds and all six layers keep their ids and subjects, so the folder is accepted with no findings, one small correction and two format notes, none blocking. The correction is that the description still does not mention the Fitting-ideal extension of Layer 6 and lists 5.1's citation of HermitianFormsAndLattices as new; the human reviewers decide the scope and licence questions about [ShortProof].

## C01 — The description does not mention this folder's main change, and its table row for this folder lists as new a citation that is not.

A reader who goes by the description does not learn that this folder now also states its colength bounds through zeroth Fitting ideals. That change retitles 6.1 ("The colength bounds in terms of elementary divisors and Fitting ideals"), adds 6.1 (c) and (d), and adds three citations: OneSidedPrimeSumBoundsAndAdmissibleData §7.3 (e), and Tau Ceti `TauCeti.fittingIdeal` and `Matrix.fittingIdeal_coker_zero_eq_span_det`. The word "Fitting" appears nowhere in the description. Its table of "Sections that cite a general roadmap they did not cite before" gives this folder the row "5.1: HermitianFormsAndLattices", but at the merge base the *Needs:* line of 5.1 already cites HermitianFormsAndLattices §4.12 (a); what 5.1 gains is §5.1 of that roadmap, the class set as a double coset space.

A text that would be right: change the row to "5.1: HermitianFormsAndLattices §5.1", and add a sentence such as: "CompositeThetaLiftsAndShortForms: Layer 6 also reads the colength bounds of 1.8, 1.13, 1.14, 4.1, 4.3 and 4.7–4.9 through zeroth Fitting ideals (6.1 retitled under its number, new (c) and (d)), citing OneSidedPrimeSumBoundsAndAdmissibleData §7.3 (e) and Tau Ceti `TauCeti.fittingIdeal`, `Matrix.fittingIdeal_coker_zero_eq_span_det`."

## N01 — In 6.1, `N` stands for a submodule in some passages and for the level prime in others.

The Method of (c) ("for `N = M′`", line 1622), the *Needs:* line (lines 1672–1675) and the contract from OneSidedPrimeSumBoundsAndAdmissibleData (line 1746) use `N` for a submodule, while statement (c) uses `N` for the level prime (`N^{ℓ(i+1)}`, `N^e`). Writing `M′`, the letter of 6.1's own statement, in the three submodule passages would remove the clash.

## N02 — 6.1 (c) states the general Fitting-ideal comparison without saying at the statement whose it is, unlike (a).

Starting (c) with "By OneSidedPrimeSumBoundsAndAdmissibleData §7.3 (e), …", as (a) does with §7.3 (d), would show at the statement that 6.1 recalls the comparison and does not own it. The Method and the scope section already say so.

## Previous findings

- The previous review (at `8ccf5b3`) had no findings. The folder's two files are identical at that head and at this one; what changed since is in other folders of the family and in the family index, so the citations into them were resolved again at this head.
- Its C01 (the description omits the Fitting-ideal extension and misreports the 5.1 citation): not repaired; the description's text on this folder is the same. Carried as C01.
- Its N01 (`N` for a submodule and for the level prime in 6.1): not repaired. Carried as N01.
- Its N02 (6.1 (c) does not name the owner at the statement): not repaired. Carried as N02.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Conventions: `𝒪_ι` is `ValuationSubring.comap` of `PadicComplexInt p` along `ι` | `z = p^{1/2}`, `z = 1/p` | Mathlib `comap (A) (f : K →+* L)`, `coe_comap : f⁻¹' A`; `|ι(p^{1/2})| = p^{−1/2} ≤ 1` (in), `|ι(1/p)| = p` (out); value `1/2`: not discrete | holds |
| Conventions, 6.1 (c): colength dividing `z` ⇒ `z ∈ Fitt₀(M/(M∩M′))`, converse over a valuation domain | `ℤ_p`: `M = ℤ_p²`, `M′ = pℤ_p⊕ℤ_p`; `M = O`, `M′ = zO`; `z = 0` | `Fitt₀ = (p)`: `p` in both, `1` in neither; `Fitt₀(O/zO) = zO`, colength divides `w` iff `z | w`; `z = 0`: zero matrix, both hold | agrees with OneSided §7.3 (e) |
| 6.1 (c) for 4.1 (b), 4.3, 1.14: onto modulo `p^j` up to colength `c` ⟺ `Y(M) ⊆ M` and `p^l ∈ Fitt₀(M/(Y(M)+p^jM))`, integer `0 ≤ l ≤ c` | `c = 2.5`; `c < 0` | `l ∈ {0,1,2}` on both sides; `c < 0`: no `l` on either side; OneSided §1.1 definition has `y(M) ⊂ M`; `L = f(X → O^I)` finitely generated, `X`, `I` finite | holds |
| 6.1 (c) for 4.7 (b) last statement, 4.7 (c), 4.8, 4.9 (d) | `M` = forms integral at `1`; `M′` = preimage under `Up^i`, `𝒜′`, `S` | only the forward direction is asserted; needs `M` finitely generated (6.1 (b): free of rank `D_X`); 4.9 (d) has `S ⊆ 𝓜_ι ∩ 𝒮^ram`, so `M ∩ S = S` | holds |
| 6.1 (d): `Fitt₀` of origin functions modulo the edge restriction is `(det d) ∋ w^l` | `d = diag(w, w)`; `d = 1` | `Fitt₀(O/w ⊕ O/w) = (w²) = (det d)`; `d = 1`: quotient `0`, ideal `(1)`; Tau Ceti lemma: `(ι → R) ⧸ range A.mulVecLin`, the column span, `= span {A.det}` | holds |
| 6.1 (d) Method: `RQ = 1` ⇒ origin functions `= im Q`, a direct summand | `(QR)²`, `ψ` an origin function | `QRQR = Q(RQ)R = QR`; `ψ = Q(Rψ) ∈ im Q`, `Qφ` origin by 1.8 (c); `im Q/Q(im d) ≅ O^n/im d` as `Q` is injective | holds |
| 1.1 (b): `ρ_n = ⊗_{even} Sym^n(St_s) ⊗ ⊗_{odd} Sym^n(St_s^∨)` | composition `g∘h` on `x_c`; `k = 2`, `n = 2`, `g = [[1,1],[0,1]]` | `g(h(x_c)) = Σ_b (gh)_{bc}x_b`: left action; `g ↦ (g⁻¹)ᵀ` multiplicative; `y² ↦ x² + 2xy + y²`, coefficient `2` (symmetric, not divided, power) | holds |
| 1.2 *Needs:* the three Mathlib names | opened at the pin | `Polynomial.isCoprime_X_sub_C_of_isUnit_sub (h : IsUnit (a − b))`, `IsCoprime.pow`, `Finset.prod_dvd_of_coprime` (pairwise coprime, each divides `z`) | as described |
| 1.3: Gauss level `t` ⟺ `MvPowerSeries.gaussNorm v c′ f ≤ ρ^t` | `c = 0`, `t = 1.5`; `t = −1`; `w` a unit; zero coefficient | `m ≥ ⌈1.5⌉ = 2` ⟺ `ρ^m ≤ ρ^{1.5}`; `t = −1`: every `f` both sides; unit `w`: `v ≡ 0`, every `f`; `v(0) = 0`; supremum over finitely many nonzero terms | holds |
| 1.5 (a): the `η`-form is `p^{#σ·f}/n!` times the Fock pairing | `σ = {x, y}`, `p = 3`, `f = 1`, `γ = (1,1)` | `η = 9/2` (multinomial `2`); `9·γ!/n! = 9/2`; Fock `⟨xy, xy⟩ = 1!·1! = 1` (IntegralRepresentations §1.1 (i)) | holds |
| 1.7 (f) remark: `A` is the matrix of `Y_𝔩` in evaluation coordinates | 4.1 Method, 1.14 | `Y∘f = f∘A` with `f` the inverse of evaluation gives `A = ev∘Y_𝔩∘ev⁻¹`; double-coset sum as in AutomorphicForms §7.4 | holds |
| 2.4 (a): induced prime as the centre of a comap | `E = ℚ(i)`, `p = 5`, `σ` with `ι(σ(2+i))` of absolute value `< 1` | the comap is `𝒪_E` localised at `(2+i)`; its centre is `(2+i)`, the prime where `ι∘σ` is integral | holds |
| 2.4 *In standard terms*: `𝓜_ι` ↔ `S(K₀, 𝒪_{ℂ_p} ⊗ W_ℤ)` | AdelicUnitary §8.6 (a), (b) at this head | (b): `γ_h(φ(h)) ≤ 1` for all `h` ⟺ `φ_ι ∈ S(K, W_ι°)`; 2.4 (d): gauge `≤ 1` at base point `1` is the same condition | holds |
| 4.9 *In standard terms*: `p^l ∈ Fitt₀((𝓜_ι ∩ 𝒮^ram)/S)`, "equivalently" | `𝒪_ι` | valuation domain, module free of finite rank (6.1 (b)): both directions of §7.3 (e) apply | holds |
| 5.1 (b): the class count is the class set of the standard lattice | HermitianFormsAndLattices §5.1 on `main` | `g ↦ [g·L]` is a bijection `U(V)(F)\U(V)(𝔸_f)/K_L ≃ cls(L)`; `K° = K_L` for the standard lattice | holds |
| 5.6: free `K` ⟺ every `Γ_i` of AutomorphicForms §7.5 trivial | `g = γt_ik` | `Γ ∩ gKg⁻¹ = γ(Γ ∩ t_iKt_i⁻¹)γ⁻¹ = γΓ_iγ⁻¹`: trivial for all `g` iff for all `i` | holds |
| 5.6 (b): delta form is `v` at `y`, `0` on other classes | `g = y`; `g` outside `ΓyK` | `y⁻¹γy ∈ K` ⇒ `γ ∈ Γ ∩ yKy⁻¹ = 1`, value `v`; outside: empty sum `0` | holds |
| Conventions: valuation domain = Mathlib `ValuationRing` | `PreValuationRing.cond'` | `∀ a b, ∃ c, a*c = b ∨ b*c = a`: of two elements one divides the other, as the text says | holds |
| `Suggested.lean` docstring on 4.9 | README 4.9 (d), 6.1 (c) | README: colength dividing `p^l`, `l ≤ err(p)·D_X`, Fitting form equivalent over `𝒪_ι`; docstring says the same | agree |
| Headlines 4.9, 5.4, 5.7 not statable | pinned libraries | no algebraic modular forms on a unitary group of a Hermitian space, no theta kernel; the file declares nothing | docstring holds |
| Seeded 1.2 against Bombieri1973 | Bombieri1973 line 48 (§ on Stepanov's construction) | a function vanishing to order `≥ m` at the rational points bounds their number by its poles over `m`; 1.2 is the polynomial form | adapted, as *Origin:* says |
| Seeded 5.1 against Borel1963 | Borel1963 lines 39, 47 (introduction, on §5) | finiteness of the double cosets, with the classes in a genus as the example; 5.1 gives an explicit bound | adapted, as *Origin:* says |
| Description row "5.1: HermitianFormsAndLattices" | 5.1 *Needs:* at `c5393aa` | already cites HermitianFormsAndLattices §4.12 (a); new is §5.1 | C01 |

- Source locators checked against the text: 2 (Bombieri1973 for 1.2, Borel1963 for 5.1, both *Origin:* lines in untouched sentences of changed sections). The `[ShortProof]` pointers were not opened.
- Library declarations opened at the pins: 11. Mathlib: `ValuationSubring.comap` (RingTheory/Valuation/ValuationSubring), `PadicComplexInt` (NumberTheory/Padics/Complex), `MvPowerSeries.gaussNorm` (RingTheory/MvPowerSeries/GaussNorm), `ValuationRing`, `PreValuationRing` (RingTheory/Valuation/ValuationRing), `Polynomial.isCoprime_X_sub_C_of_isUnit_sub` (Algebra/Polynomial/RingDivision), `IsCoprime.pow`, `Finset.prod_dvd_of_coprime` (RingTheory/Coprime/Lemmas). Tau Ceti: `TauCeti.fittingIdeal`, `TauCeti.fittingIdeal_eq_minorsIdeal_ker` (RingTheory/FittingIdeal/Basic), `Matrix.fittingIdeal_coker_zero_eq_span_det` (RingTheory/FittingIdeal/Determinant). The pinned Mathlib has no Fitting ideals.
- Cross-roadmap citations resolved: 10. At this head: OneSidedPrimeSumBoundsAndAdmissibleData §1.1 and §7.3 (b), (d), (e), §5.3; AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (a), (b) and §8.6 (a), (b) (its changes since the previous review lie outside these sections); IntegralRepresentationsOfGeneralLinearGroups §1.1 (i). On `main`, unchanged by the pull request: HermitianFormsAndLattices §5.1, §4.12; AutomorphicFormsOnReductiveGroups §7.4, §7.5.
- The record: 6 layers at the merge base and at the head; one heading retitled under its number (6.1), its subject widened and its items (a), (b) kept; no Lean declaration removed, added or restated.
- Downstream use: OneSidedPrimeSumBoundsAndAdmissibleData §5.3 uses 4.9 (d) in the colength form, which is unchanged; 6.1 (c) says so and recovers it from the Fitting form over `𝒪_ι`.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 51 roadmaps, 246 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; the file has the single import `Mathlib`, no declaration, no `sorry`, no `set_option`.
- Changes outside the folder: none outside `TauCetiRoadmap/ShortGRH/`, whose 24 sibling folders and index are the pull request's own.

Overlap check: read LocalGainOfThetaChains (open), ThetaLiftChainsAndTheSeesawIdentity, OneSidedPrimeSumBoundsAndAdmissibleData and the ShortGRH index (at this head). Each shared object has one owner: OneSidedPrimeSumBoundsAndAdmissibleData §7.3 owns the comparisons of the colength with elementary divisors, length and Fitting ideals, and this roadmap cites it; Tau Ceti owns Fitting ideals; ThetaLiftChainsAndTheSeesawIdentity owns the chain identity and the composite lift. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 11 changed passages read (Summary, Conventions, 1.1 (b), 1.2, 1.3, 1.5 (a), 1.7 (f), 2.4, 5.1, 5.6, Layer 6); each cites a roadmap section or a library declaration and paraphrases no source text; the *Origin:* lines of 1.2 and 5.1, compared with Bombieri1973 and Borel1963, share no wording. Largest share: [ShortProof], 63 of 71 locators (text not read). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–5 prove the divisibility (4.9) and size (5.4, 5.7) halves of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData §5.3, a step of the formal proof [ShortProof] of a zero-free half-plane for Dirichlet L-functions; Layer 1 adapts Stepanov's method (Bombieri 1973) and Schur algebras (Green 1980; Benson–Doty 2009), 5.1 adapts Borel 1963. Rests on the README and its References.

## Not verifiable

- The `[ShortProof]` pointers of the sampled targets in changed or affected text (1.1, 1.2, 1.13, 4.3, 4.8, 5.1) were not opened: the repository is not among the texts held for this roadmap, and the pointers themselves are unchanged.
- The other seeded targets (1.4, 1.6, 2.1, 2.2, 3.4, 3.5, 3.7, 4.5, 5.7) lie in text the change neither touches nor affects and were not checked against their sources.
- The description's figures for the umbrella's goal (3,008 and 3,233 items) concern the target list, not this folder, and were not recomputed.

## Source issues

- none

## For the human reviewers

- Scope: 63 of the 71 source locators in the README point to [ShortProof], an unpublished formal Lean proof in a public GitHub repository (README, References). The four published works are cited only for adapted lemmas.
- Licence: the licence of the [ShortProof] repository was not checked in this review.
- Not tested: [ShortProof], the source with the largest share of the locators, was not read, so neither the wording nor the arrangement was compared with it.
