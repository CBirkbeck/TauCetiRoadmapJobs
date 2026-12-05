# Review of CompositeThetaLiftsAndShortForms (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 228 changed lines since `c5393aa`. Each changed passage was checked. That covers the Fitting-ideal readings of 6.1 (c) and (d), checked against OneSidedPrimeSumBoundsAndAdmissibleData §7.3 (e) and the pinned Tau Ceti, and the new readings of 1.1 (b), 1.3, 1.5 (a), 1.7 (f), 2.4, 5.1 and 5.6, checked against the Mathlib declarations and the supplier sections they cite; every statement holds, and all six layers keep their ids and subjects. Accepted with no findings, one small correction and two format notes, none blocking. The correction: the description never mentions the Fitting-ideal extension of Layer 6 and lists 5.1's citation of HermitianFormsAndLattices as new. The human reviewers decide the scope and licence questions about [ShortProof], which carries most of the locators.

## C01 — The description does not mention this folder's main change, and its table row for this folder lists a citation as new that is not.

A reader who goes by the description will not learn that this folder now also states its colength bounds through zeroth Fitting ideals. That change retitles 6.1, adds 6.1 (c) and (d), and adds three new citations: OneSidedPrimeSumBoundsAndAdmissibleData §7.3 (e), and Tau Ceti `TauCeti.fittingIdeal` and `Matrix.fittingIdeal_coker_zero_eq_span_det`. The word "Fitting" appears nowhere in the description. Its table of "Sections that cite a general roadmap they did not cite before" gives this folder the row "5.1: HermitianFormsAndLattices". But at the merge base the *Needs:* line of 5.1 already cites HermitianFormsAndLattices §4.12 (a); what 5.1 gains is §5.1 of that roadmap, the class set as a double coset space.

A text that would be right: change the row to "5.1: HermitianFormsAndLattices §5.1", and add a sentence such as: "CompositeThetaLiftsAndShortForms: Layer 6 also reads the colength bounds of 1.8, 1.13, 1.14, 4.1, 4.3 and 4.7–4.9 through zeroth Fitting ideals (6.1 retitled, new (c) and (d)), citing OneSidedPrimeSumBoundsAndAdmissibleData §7.3 (e) and Tau Ceti `TauCeti.fittingIdeal`, `Matrix.fittingIdeal_coker_zero_eq_span_det`."

## N01 — In 6.1, `N` stands for a submodule in some passages and for the level prime in others.

Three passages use `N` for a submodule: the Method of (c) ("for `N = M′`", line 1622), the *Needs:* line (lines 1672–1676) and the contract from OneSidedPrimeSumBoundsAndAdmissibleData (lines 1746–1749). Statement (c) itself uses `N` for the level prime (`N^{ℓ(i+1)}`, `N^e`, line 1652). Writing `M′`, the letter of 6.1's own statement, in the three submodule passages would remove the clash. This is the previous review's N02; the change rewrote those lines, so the note now falls on changed text.

## N02 — 6.1 (c) states the general Fitting-ideal comparison without saying whose statement it is, unlike (a).

Line 1647. Starting (c) with "By OneSidedPrimeSumBoundsAndAdmissibleData §7.3 (e), …", as (a) does with §7.3 (d), would show at the statement that 6.1 recalls the comparison and does not own it. The Method and the scope section already say so.

## Previous findings

- The previous review (of pull request #3415 at `59c91a9`) had no findings.
- Its N01 (the *Origin:* line of 6.1 used none of the forms the family index lists): repaired. The *Origin:* line now reads "the reading of 4.8 and 4.9 (d), and of the colength bounds of …, on the standard notions". The index now allows a comparison-layer *Origin:* that "describe[s] in words the comparison … with no label".
- Its N02 (`N` used for a submodule): not repaired, and now in changed text; carried as N01 above.
- Deferred D01 (the family index should name the image under the Poincaré map): repaired. The index now reads "the chain `Θ_ϑ` applied to the image of a ramified source form under the Poincaré map".

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Conventions: `𝒪_ι` is `ValuationSubring.comap` of `PadicComplexInt p` along `ι` | `z = p^{1/2}`, `z = 1/p` | Mathlib: `comap (A : ValuationSubring L) (f : K →+* L)`, coe `f⁻¹'A`; `|ι(p^{1/2})| = p^{−1/2}` (in), `|ι(1/p)| = p` (out) | holds |
| Conventions, 6.1 (c): colength dividing `z` ⇒ `z ∈ Fitt₀(M/(M∩M′))`, converse over a valuation domain | `ℤ_p`, `M = ℤ_p²`, `M′ = pℤ_p⊕ℤ_p`; `M = ℤ/p²`, `M′ = 0`; `z = 0` | `z = p`: both hold, `z = 1`: both fail; `ℤ/p²`: `Fitt₀ = (p²) ∌ p` and no `c | p` kills `1`; `z = 0`: both hold | agrees with OneSided §7.3 (e) |
| 6.1 (c) for 4.1 (b), 4.3, 1.14: onto up to colength `c` ⟺ `p^l ∈ Fitt₀(M/(Y(M)+p^jM))`, integer `l ≤ c` | `c = 2.5` | `l ∈ {0,1,2}`, as in OneSided §1.1; `Y(M)+p^jM ⊆ M`, so `M ∩ (…) = …`; `L = f(X → O^I)` finitely generated | holds |
| 6.1 (c) for 4.7 (b), (c) | `M = 𝓜_ι` for `ι : ℂ → ℂ_N`; `𝒜′ ⊄ 𝓜_ι` | forward direction needs only finite generation (6.1 (b)); the quotient is by `M ∩ M′` | holds |
| 6.1 (d): `Fitt₀(coker d) = (det d)` | `d = diag(w, w)` | `Fitt₀(O/w ⊕ O/w) = (w²) = (det d)`; Tau Ceti lemma quotients by the range of `mulVecLin`, the column span, as (d) says | holds |
| 6.1 (d) Method: `RQ = 1` ⇒ origin functions `= im Q`, a direct summand | `QR` | `QRQR = Q(RQ)R = QR`; `ψ = Q(Rψ)`; `im Q / Q(im d) ≅ O^n/im d` as `Q` is injective | holds |
| 1.1 (b): `ρ_n = ⊗_{even} Sym^n(St_s) ⊗ ⊗_{odd} Sym^n(St_s^∨)` | `k=1, N=2, n=1`; `k=2, n=2` over `𝔽₂`, `g = [[1,1],[0,1]]` | `g·g⁻¹ = 1 = St⊗St^∨`; `y² ↦ x²+y²` (Sym²) against `x^{[2]}+xy+y^{[2]}` (Γ²); odd `s`: `h^{−T}g^{−T} = (hg)^{−T}`, a left action | holds |
| 1.2 *Needs:* Mathlib names | the three names | `Polynomial.isCoprime_X_sub_C_of_isUnit_sub`, `IsCoprime.pow`, `Finset.prod_dvd_of_coprime` exist with the stated meaning | holds |
| 1.3: Gauss level `t` ⟺ `MvPowerSeries.gaussNorm v c′ f ≤ ρ^t` | `c = 0, t = 1.5`; `t = −1`; `w` a unit | `w² | coeffs` ⟺ `ρ^m ≤ ρ^{1.5}` ⟺ `m ≥ 2`; `t = −1`: every `f` on both sides; unit `w`: `v ≡ 0`, all `f` | holds |
| 1.5 (a): the `η`-form is `p^{#σf}/n!` times the Fock pairing | `σ = {x,y}`, `p = 3`, `f = 1`, `γ = (1,1)` | `η = 9/2` (multinomial `2`); `9·γ!/n! = 9/2`; Fock `⟨xy,xy⟩ = 1` (IntegralRep §1.1 (i): `Σ α!p_αp′_α`) | holds |
| 1.7 (f) remark: `A` is the matrix of `Y_𝔩` in evaluation coordinates | 2.6, 4.1 method, 1.14 | `Y_𝔩 = p^{A_𝔩}T_{𝔩,𝔯(p)}`; `Y∘f = f∘A`, `f = ev⁻¹` ⇒ `A = ev∘Y_𝔩∘ev⁻¹` | holds |
| 2.4 (a): induced prime as the centre of a comap | `E = ℚ(i)`, `p = 5` | comap of `PadicComplexInt` is `𝒪_E` localised at the `w` with `|ι(σ(π_w))| < 1`; centre `w` | holds |
| 2.4 *In standard terms*: `𝓜_ι` ↔ `S(K₀, 𝒪_{ℂ_p}⊗W_ℤ)` | AdelicUnitary §8.6 (b), AutomorphicForms §7.4 | 8.6 (b): `γ_h(φ(h)) ≤ 1` for all `h` ⟺ `φ_ι ∈ S(K, W_ι°)`; 2.4 (d): the same gauge condition at base point `1` | holds |
| 4.9 *In standard terms*: `p^l ∈ Fitt₀((𝓜_ι∩𝒮^ram)/S)` | `S ⊆ 𝓜_ι∩𝒮^ram` | `M ∩ S = S`; `𝒪_ι` a valuation domain, `M` free of finite rank | holds |
| 5.1 (b): the class count is `#cls` of the standard lattice | HermitianFormsAndLattices §5.1 (main) | bijection `U(V)(F)\U(V)(𝔸_f)/K_L ≃ cls(L)`; `K° = K_L` for the standard lattice | holds |
| 5.6: free `K` ⟺ all `Γ_i` of AutomorphicForms §7.5 trivial | `g = γt_ik` | `Γ∩gKg⁻¹ = γΓ_iγ⁻¹`; both conditions equivalent | holds |
| 5.6 (b): delta form has value `v` at `y`, `0` on other classes | `g = y`; `g = γ₀yk` | `γ ∈ Γ∩yKy⁻¹ = {1}` gives `v`; `γ = γ₀⁻¹` gives `γ₀·v`; other classes `0` | holds |
| Conventions: valuation domain = Mathlib `ValuationRing` | `PreValuationRing.cond'` | `∀ a b, ∃ c, a*c = b ∨ b*c = a`; in a domain ⟺ ideals totally ordered | holds |
| `Suggested.lean` docstring on 4.9 | README 4.9 (d), 6.1 (c) | colength dividing `p^l`, `l ≤ err(p)·D_X`; Fitting form equivalent over `𝒪_ι` | agree |
| Headlines 4.9, 5.4, 5.7: not statable | Tau Ceti at the pin | no algebraic modular forms, Hermitian-space group schemes or theta kernels found | docstring holds |
| Seeded 1.2 against Bombieri1973 | Bombieri1973 p. 235, lines 46–53 | zeros of order `≥ m` at the rational points bound their number by the poles divided by `m`: the count of 1.2 | adapted, as the *Origin:* says |
| Description row "5.1: HermitianFormsAndLattices" | 5.1 *Needs:* at `c5393aa` | already cites HermitianFormsAndLattices §4.12 (a); new is §5.1 | C01 |

- Source locators checked against the text: 1 (Bombieri1973 p. 235 for 1.2). The `[ShortProof]` pointers were not opened.
- Library declarations opened at the pins: 10. Mathlib: `ValuationSubring.comap` (RingTheory/Valuation/ValuationSubring), `PadicComplexInt` (NumberTheory/Padics/Complex), `MvPowerSeries.gaussNorm` (RingTheory/MvPowerSeries/GaussNorm), `ValuationRing` and `PreValuationRing` (RingTheory/Valuation/ValuationRing), the three names of 1.2. Tau Ceti: `TauCeti.fittingIdeal` (RingTheory/FittingIdeal/Basic), `Matrix.fittingIdeal_coker_zero_eq_span_det` (RingTheory/FittingIdeal/Determinant). The pinned Mathlib has no Fitting ideals, so Tau Ceti is the owner the README should cite, and it does.
- Cross-roadmap citations resolved: 9. OneSidedPrimeSumBoundsAndAdmissibleData §1.1 and §7.3 (b), (d), (e); AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 and §8.6; IntegralRepresentationsOfGeneralLinearGroups §1.1 (i) (all at this head). HermitianFormsAndLattices §5.1 and AutomorphicFormsOnReductiveGroups §7.4, §7.5 (on main, unchanged by the pull request).
- The record: 6 layers at the merge base and at the head. One heading retitled (6.1); its subject is widened and its items (a) and (b) are kept. No roadmap on main or in an open pull request cites the 6.1 anchor.
- Downstream use: OneSidedPrimeSumBoundsAndAdmissibleData §5.3 uses 4.9, which is unchanged. 6.1 (c) says the colength form is the one used there.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 50 roadmaps, 241 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output. The file declares nothing; the change is to its docstring only.
- Changes outside the folder: none outside `TauCetiRoadmap/ShortGRH/`, whose 24 sibling folders and index are the pull request's own.

Overlap check: read LocalGainOfThetaChains (on main and open), ThetaLiftChainsAndTheSeesawIdentity, OneSidedPrimeSumBoundsAndAdmissibleData and the ShortGRH index (at this head). The shared objects have one owner each: OneSidedPrimeSumBoundsAndAdmissibleData §7.3 owns the comparisons of the colength with elementary divisors, length and Fitting ideals, and this roadmap cites it; Tau Ceti owns Fitting ideals; ThetaLiftChainsAndTheSeesawIdentity owns the chain identity and the Poincaré map. The Hecke-image colength stage of LocalGainOfThetaChains §§4.14–4.16c is a parallel development, recorded under *Not owned here*. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 10 changed passages read (Conventions, 1.1 (b), 1.2, 1.3, 1.5 (a), 1.7 (f), 2.4, 5.1, 5.6, Layer 6); each cites a roadmap section or a library declaration, and none paraphrases a source text. The adjacent source claim of 1.2, compared with Bombieri1973 p. 235, shares no wording. Largest share: [ShortProof], 63 of 71 locators (text not read). No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–5 prove the divisibility (4.9) and size (5.4, 5.7) halves of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData §5.3, a step of the formal proof [ShortProof] of a zero-free half-plane for Dirichlet L-functions. Layer 1 adapts Stepanov's method (Bombieri 1973) and Schur algebras (Green 1980; Benson–Doty 2009); 5.1 adapts Borel 1963. Rests on the README and its References.

## Not verifiable

- The `[ShortProof]` pointers of the sampled targets in affected text (4.1, 4.7, 4.8) were not opened. The repository is neither in the roadmap's sources manifest nor in the sources cache, and the pointers themselves are unchanged.
- The other seeded targets (1.6, 1.12, 2.11, 3.2, 3.7, 4.2, 4.5, 4.6, 5.3, 5.4, 5.7) lie in text the change neither touches nor affects, and were not checked against their sources.
- The description's figures for the umbrella's goal (3,008 and 3,233 items) concern the target list, not this folder, and were not recomputed.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review, which protects other roadmaps from unreviewed edits, flags the files of the 24 sibling roadmap folders under `TauCetiRoadmap/ShortGRH/` and of the family's index there; this pull request adds or revises all of them as its own, each with a review of its own, so none is a change outside its scope.

## Source issues

- none

## For the human reviewers

- Scope: 63 of the 71 source locators in the README point to [ShortProof], an unpublished formal Lean proof in a public GitHub repository (README, References). The four published works are cited only for adapted lemmas.
- Licence: the licence of the [ShortProof] repository was not checked in this review.
- Not tested: [ShortProof], the source with the largest share of the locators, was not read, so neither the wording nor the arrangement was compared with it.
