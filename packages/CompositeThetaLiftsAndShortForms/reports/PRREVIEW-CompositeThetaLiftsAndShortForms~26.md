# Review of CompositeThetaLiftsAndShortForms (pull request #3533 at 0773b4c)
Folder: `TauCetiRoadmap/ShortGRH/CompositeThetaLiftsAndShortForms/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 506 changed lines since `c5393aa`. Every changed statement was recomputed (the bounds of 1.14, 4.1, 4.3, 4.7, 4.8 and 4.9 on the zeroth Fitting ideal, the new 2.4 (e) with its proof route, the paragraphs *In standard terms* of 1.8, 1.14 and 4.9, the identifications added in 1.1, 1.3, 1.5, 1.7, 5.1 and 5.6) and every citation they make was resolved at this head and at the pins: the mathematics is correct. One finding blocks: section 6.1 no longer carries the two lettered statements (a), (b) that it has on `main`, only pointers to where their content now stands. There is no small correction and one format note; the human reviewers decide whether the family's convention of index sections covers 6.1, and the scope and licence questions about [ShortProof].

## R01 (P1) — Section 6.1 keeps its number but loses its statements (a) and (b), which `main` has; pointers to 2.4 (e), 4.9 and the supplier replace them.

A roadmap on `main` is also the record of what it states under each id: a reader, or another roadmap, that looks up 6.1 (a) or 6.1 (b) finds no statement at this head.

On `main` (the README at `c5393aa`), 6.1 states "(a) *Elementary divisors.*" (over a valuation domain, for a submodule `M′` of a free module `M` of finite rank, the bound by `z` holds exactly when `M` has a basis `ε′_i` and elements `α_i` with `α_1⋯α_n | z` and `α_iε′_i ∈ M′`) and "(b) *The divisibility at each prime.*" (`𝓜_ι` and `𝓜_ι ∩ 𝒮^ram` are free of ranks `D_X` and `dim_ℂ 𝒮^ram`; the bound of 4.9 (d) holds exactly when there are a basis and `α_i` with `Σ_i v_p(ι(α_i)) ≤ l` and `α_iε′_i ∈ S`; the same in 4.8). At this head 6.1 (lines 1644–1656) has an *Origin*, four bullets and a *Needs:* line; the bullets read "*Elementary divisors:* OneSidedPrimeSumBoundsAndAdmissibleData §1.1, paragraph *In standard terms*" and "*The divisibility at each prime:* 2.4 (e), and the paragraph *In standard terms* of 4.9". The content is all still in the README (2.4 (e) states the freeness with its proof, the 4.9 paragraph states the reading), so nothing mathematical is lost; what is lost is the statement under its id, and a map from an old id to a new place does not stand in for it.

The smallest repair keeps the new layering and restores the two letters: in 6.1, write (a) and (b) again as statements in the head's terms, each naming where it is proved. For instance: "(a) *Elementary divisors.* Over a valuation domain `O`, for `M` free with a basis and `M′ ⊆ M`: `z ∈ Fitt₀(M/M′)` exactly when there are a basis `ε′_1, …, ε′_n` of `M` and `α_i ∈ O` with `α_1⋯α_n | z` and every `α_iε′_i ∈ M′` (OneSidedPrimeSumBoundsAndAdmissibleData §1.1 (i) and its paragraph *In standard terms*)." and "(b) *The divisibility at each prime.* `𝓜_ι` and `𝓜_ι ∩ 𝒮^ram` are free of ranks `D_X` and `dim_ℂ 𝒮^ram` (2.4 (e)); in 4.9 (d), `p^l ∈ Fitt₀((𝓜_ι ∩ 𝒮^ram)/S)` exactly when there are a basis `ε′_i` of `𝓜_ι ∩ 𝒮^ram` and `α_i ∈ 𝒪_ι` with `Σ_i v_p(ι(α_i)) ≤ l` and every `α_iε′_i ∈ S`; in 4.8 the same with `𝓜_ι` and `S ∩ 𝓜_ι` (4.9, *In standard terms*)." The proofs stay in 2.4 and 4.9; the other two bullets can stay as they are.

## N01 — The *Needs:* line of 1.3 lists Mathlib `MvPowerSeries.gaussNorm`, which only the new comparison sentence uses.

The root lemma and its route do not use the Gauss norm; only the sentence identifying the Gauss levels with its closed balls does (line 243). Marking the entry "(for the comparison only)" would keep an implementer of 1.3 from reading it as a prerequisite.

## Previous findings

- The previous review (at `2580282`) had no findings and no small corrections.
- Its N01 (`N` for a submodule and for the level prime in 6.1) and N02 (6.1 (c) not naming its owner): the passages are gone at this head (6.1 has no statement (c), and its *Needs:* line and the contract from OneSidedPrimeSumBoundsAndAdmissibleData no longer use `N` for a submodule), so neither applies.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| Conventions: over a valuation domain, `z ∈ Fitt₀(M/(M∩M′))` iff the determinant criterion (supplier §1.1 (i)) | `𝒪_ι`: `M = O²`, `M′ = 𝔪⊕𝔪`; DVR `ℤ_p`, `M′ = pℤ_p ⊕ ℤ_p`; `z = 0` | `Fitt₀ = 𝔪² = 𝔪`: `p ∈ 𝔪`, matrix `diag(p^{1/2}, p^{1/2})`, `1 ∉ 𝔪`; `(p)`, length 1; `z = 0` both hold | holds |
| Conventions: `𝒪_ι = ValuationSubring.comap (PadicComplexInt p) ι`, not discrete | `p^{1/k}`, `k = 1, 2, 3` | `v_p = 1, 1/2, 1/3`; chain of ideals between `p𝒪_ι` and `𝒪_ι` infinite; both declarations at the pin | holds |
| 1.1 (b): `ρ_n = ⊗_{s even} Sym^n(St_s) ⊗ ⊗_{s odd} Sym^n(St_s^∨)` | `k = 1`, `n = 1`; `k = 2`, `n = 1`, one even letter | `g ↦ ι_s(g)` (even), `ι_s(g)⁻¹` (odd); `x_c ↦ Σ_b g_{bc}x_b` is the matrix `g` on the basis `x_b` | holds |
| 1.2 (sampled): `X^E | Φ(X + ι(y))` for all `y ∈ W` ⇒ `E·q ≤ deg Φ`; the three Mathlib lemmas of its *Needs:* | `W = R = 𝔽_q`, `Φ = (X^q − X)^E`; `R = 0` | degree `Eq`, equality; no nonzero `Φ` over the zero ring; lemmas found with the stated content | holds |
| 1.3: Gauss level `t` iff `gaussNorm v c′ f ≤ ρ^t` | one term `a·x^γ`, `ord_w a = m`; `w` a unit; `a = 0` | `ρ^{m + c·γ} ≤ ρ^t` iff `m ≥ t − c·γ` iff `m ≥ ⌈t − c·γ⌉₊`; `v = 0` on both sides in the last two | holds |
| 1.5 (a): the form is `p^{#σ·f}/n!` times the Fock pairing | `σ = {x, y}`, `p = 2`, `f = 1`, `n = 1`; `γ = x^a y^b` general | `η(x) = 4/1·1 = 4 = 4·1!/1!`; `p^{#σ f}/multinomial = p^{#σ f}·γ!/n!`; Fock `⟨x^γ, x^γ⟩ = γ!` in the supplier's §1.1 (i) | holds |
| 1.8 *In standard terms*: quotient of the origin functions by the edge restriction has `Fitt₀ = (det d)` | `d = diag(w, 1)`, `Q = R = 1`; `d = 1` | cokernel `O/w`, `Fitt₀ = (w) = (det d)`; `d = 1`: quotient `0`, ideal `(1)`; `RQ = 1` gives `Q` injective with image the origin functions | holds |
| 1.13 (sampled, new paragraph): the power of `w` of (b) lies in that `Fitt₀` | `det d | w^L` | `(det d) ∋ w^L` | holds |
| 1.14: `p^l ∈ Fitt₀(L/(Y(L) + p^mL))`, `0 ≤ l ≤ (3c_div + θm)·|X|·|I|`; *In standard terms* | `m = 0`; `A = diag(α_j)`, `α_1 = 0`, `α_2 = p^{1/2}`, `m = 1`; general `f` | `m = 0`: quotient `0`, `l = 0`; generators `p`, `p^{1/2}`, product `p^{3/2} | p^2`; `Y(L) + p^mL = f(A(·) + p^m(·))`, surjection, `fittingIdeal_le_of_surjective` | holds |
| 2.4 (e): `𝓜_ι`, `𝓜_ι ∩ 𝒮^ram` free of ranks `D_X`, `dim 𝒮^ram`; bases are `ℂ`-bases | `D_X = 2`, `𝒮^ram = ℂ·(1, p^{1/2})`; `𝒮^ram = 0`; `𝒮^ram = 𝒮` | matrix columns `(1, p^{1/2}), 0` = `U₁·diag(1, 0)·U₂`, basis `(1, p^{1/2})`, rank 1; rank 0; rank `D_X` | holds |
| 4.1 (b), 4.3 (a), (b): bounds on `Fitt₀(𝓜_ι/(Y(𝓜_ι) + p^{j}𝓜_ι))` | `j₀ = 0`; `|X|·|I|` against `D_X`; two factors | `l = 0`; classes × dimension of the weight = `D_X`; exponents add by the supplier's §1.1 (e), `Fitt₀` by (i) | holds |
| 4.7 (b), (c): `N^ℓ`, `N^{ℓ(i+1)}`, `N^e` in `Fitt₀` | `𝓕 = 0`; `𝓕` all forms integral at `δ₀^∨` in adapted coordinates; `i = 0` | `Fitt₀(0) = (1)`; `∏_c 𝒪/N^{deg c}`, ideal `(N^ℓ)`; `i = 0` gives `N^ℓ`, agreeing with the first clause; submodules by the supplier's (j) | holds |
| 4.8 (sampled), 4.9 (d): `p^l ∈ Fitt₀`; passage from `𝓜_ι` to `𝓜_ι ∩ 𝒮^ram` | a family in `𝓜_ι ∩ 𝒮^ram`, matrix `A` over `𝒪_ι` | `Aφ` stays in `𝓜_ι ∩ 𝒮^ram` and lies in `S`: criterion restricts; 2.4 (e) gives finite generation for (i) | holds |
| 4.9 *In standard terms*: basis form, normalised length `≤ l`, length over a DVR | `M = 𝒪_ι`, `S = p^{1/2}𝒪_ι`, `l = 1`; DVR `ℤ_p[√p]`, `S = (√p)` | `α = p^{1/2}`, `v = 1/2 ≤ 1`, normalised length `1/2`; length `1 ≤ l·v_O(p) = 2` | holds |
| 5.1 (b) (sampled, new sentence): `Γ\G_f/K°` is the class set of the standard lattice | `n = 1`, `E` of class number one in the relevant sense | one class on both sides; HermitianFormsAndLattices §5.1 states the bijection `U(V)(F)\U(V)(𝔸_f)/K_L ≃ cls(L)` | holds |
| 5.6 (b), new parenthesis: at a free level the delta form is `v` at `y`, `0` on other classes | `g = y`; `g = γ₀yk`; `g ∉ ΓyK` | only `γ = 1`: value `v`; `γ = γ₀⁻¹`: value `γ₀·v`; empty sum `0` | holds |
| 6.1 on `main` against the head (R01) | items of 6.1 at `c5393aa` and at the head | `main`: (a), (b) with statements; head: no lettered statement, four pointers | R01 |

- Downstream use: Theorem A (b) of OneSidedPrimeSumBoundsAndAdmissibleData §5.3, 4 clauses: `𝒪_ι`-submodule `S` of the integral ramified forms → 4.9 (d); `ℓ^j` in `Fitt₀` of the quotient, `j ≤ err_ℓ·dim 𝒮` → 4.9 (d) with 2.4 (e) for finite generation; valuation `≥ gain − err` → 4.9 (d); `Σ err_ℓ log ℓ ≤ u_E` → 4.9 (c).
- Source locators checked against the text: 2 (Bombieri 1973 for the origin of 1.2, `Bombieri1973` line 48; Borel 1963, Theorem 5.1 and Proposition 2.3, for the origin of 5.1, `Borel1963` lines 608 and 318).
- Library declarations opened at the pins: Mathlib `Polynomial.isCoprime_X_sub_C_of_isUnit_sub`, `IsCoprime.pow`, `Finset.prod_dvd_of_coprime`, `MvPowerSeries.gaussNorm`, `PadicComplexInt`, `ValuationSubring.comap`, `ValuationRing`; Tau Ceti `TauCeti.fittingIdeal`, `TauCeti.fittingIdeal_le_of_surjective`, `Matrix.fittingIdeal_coker_zero_eq_span_det`.
- Cross-roadmap citations resolved at this head or on main: OneSidedPrimeSumBoundsAndAdmissibleData §1.1 (a)–(j) and its paragraph *In standard terms*, §5.3; AdelicUnitaryGroupsAndAlgebraicModularForms §6.6 (a), (b), §8.6 (a), (b); ThetaLiftChainsAndTheSeesawIdentity §2.8, §2.10 (a); AutomorphicFormsOnReductiveGroups §7.4, §7.5; HermitianFormsAndLattices §4.12, §5.1; IntegralRepresentationsOfGeneralLinearGroups §1.1 (i); AInfCohomology §AI.6.7 (normalised length, `val(p) = 1`). No roadmap other than the family index cites 6.1 of this roadmap, and none cites 6.1 (a) or (b).
- The record: 6 layers at the merge base and at the head; headings 4.3, 4.7 and 6.1 retitled under their numbers with their subjects; 2.4 gains (e); 6.1 loses (a), (b) (R01). No Lean declaration removed, added or restated.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 49 roadmaps, 224 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with no output; single import `Mathlib`, no declaration, no `sorry`, no `set_option`. The three headlines are named in the docstring as not statable, for lack of the carriers (algebraic forms on the definite unitary group, theta kernels), which neither pinned library has.
- Changes outside the folder: none outside `TauCetiRoadmap/ShortGRH/`, whose sibling folders and index are the pull request's own. Title and description, as far as readable: the paragraph on this roadmap ("6.1 … lists where these comparisons are made and has no lettered statement of its own") and the table row for 5.1 agree with the head.

Overlap check: read LocalGainOfThetaChains (open), ThetaLiftChainsAndTheSeesawIdentity, OneSidedPrimeSumBoundsAndAdmissibleData and the ShortGRH index (at this head). Each shared object has one owner: OneSidedPrimeSumBoundsAndAdmissibleData §1.1 owns the bounds on `Fitt₀`, the determinant criterion and their readings on elementary divisors and lengths, and this roadmap cites it; Tau Ceti owns Fitting ideals; ThetaLiftChainsAndTheSeesawIdentity owns source forms, the chain identity and the composite lift; this roadmap owns `𝓜_ι` and its freeness (2.4). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 6 changed passages (1.2 *Needs*, 1.3, 1.8, 1.14, 2.4 (e), 5.1) compared with 2 sources (Bombieri 1973, Borel 1963) and with the docstrings of the cited Tau Ceti and Mathlib declarations, none shared; largest share [ShortProof], 47 of 51 section-level attributions (text not read); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 1–5 prove the divisibility (4.9) and size (5.4, 5.7) halves of Theorem A of OneSidedPrimeSumBoundsAndAdmissibleData §5.3, a step of the formal proof [ShortProof] of a zero-free half-plane for Dirichlet L-functions; Layer 1 adapts Stepanov's method (Bombieri 1973) and Schur algebras (Green 1980; Benson–Doty 2009), 5.1 adapts Borel 1963. Rests on the README and its References.

## Not verifiable

- The sampled targets 1.2, 1.9, 1.13, 2.5, 2.6, 2.8, 2.9, 3.1, 3.2, 3.6, 4.6, 4.8, 5.1, 5.3, 5.7 point to [ShortProof], which is not among the texts held for this roadmap; those in changed passages (1.2, 1.13, 2.8, 4.8, 5.1) were recomputed and checked against their suppliers instead, the others lie in untouched text.
- That [ShortProof] proves, of 2.4 (e), exactly the description of `𝓜_ι` (the declarations `New.Columns.sourceFormOfValues`, `New.Columns.range_sourceFormOfValues`): not read.
- The description of the pull request was available only up to the middle of its section "What changes"; its section "The six further changes of the reviewers' list", to which the paragraph on this roadmap refers, was not read, so whether it names the new statement 2.4 (e) and the retitled 4.3 and 4.7 was not checked.

## Source issues

- none

## For the human reviewers

- Record: the family index (`TauCetiRoadmap/ShortGRH/README.md`, lines 251–259), changed in this pull request, allows a comparison section to be an index that "states nothing of its own" and names 6.1 of this roadmap; R01 applies the rule that an item on `main` keeps its statement.
- Scope: 47 of the 51 section-level source attributions of the README point to [ShortProof], an unpublished formal Lean proof in a public GitHub repository (README, References); the four published works are cited for adapted lemmas only.
- Licence: the licence of the [ShortProof] repository was not checked in this review.
- Not tested: [ShortProof], the source with the largest share of the locators, was not read, so neither the wording nor the arrangement was compared with it.
