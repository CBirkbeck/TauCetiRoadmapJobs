# Review of AuxiliaryAlgebraAndAnalysisForThetaLifts (pull request #3298 at 53ce722)
Folder: `TauCetiRoadmap/ShortGRH/AuxiliaryAlgebraAndAnalysisForThetaLifts/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 284 changed lines since `30bd232`. Checked: the new Layer 4 (4.1, 4.2), the "In standard terms" paragraphs of 1.2 and 2.2, and the rewritten summary, conventions and lists. All of it is correct on small and degenerate cases (C₂, C₃, C₆ at ℓ = 2 and 3, GL₂(ℚ_p), and the ℂ((t)) example), every cited supplier section on main says what it is cited for, and no layer or item of the README on main is lost. Changes are needed for one finding, which is not about the mathematics: the branch also edits the umbrella generator, its tests and README, and `umbrellas/GRH.toml`, which lie outside the roadmap folders. There are three small corrections and one format note, none blocking. Left for the human reviewers: approval of the infrastructure files, and the cited texts of the new layer that could not be read legally.

## R01 (P2) — The pull request edits four files outside the roadmap folders: the umbrella generator, its tests and README, and the GRH umbrella file

A roadmap reviewer's approval should cover roadmap content only. Here it would also approve a change to the generator in `.github/scripts/`, which CODEOWNERS assigns to the humans team. CONTRIBUTING.md says that "a roadmap pull request touches only its own directory under `TauCetiRoadmap/`". Against the merge base, the branch changes `.github/scripts/gen_umbrella.py`, `.github/scripts/test_gen_umbrella.py`, `.github/scripts/README.md` and `umbrellas/GRH.toml` (285 insertions and 23 deletions, all in commit `53ce722`). The change adds the key `exclude_layers` and sets it to the exact title of this roadmap's new Layer 4. The two parts therefore have to merge in a fixed order: without the key, the next regeneration of the GRH umbrella would bring the suppliers of Layer 4 into its goal.

The smallest change is to put the generator, its tests and README, and the `exclude_layers` line of `umbrellas/GRH.toml` in a pull request of their own, approved by the infrastructure owners and merged first. The description of this pull request would then name that one as a prerequisite. This README needs no change for it.

## C01 — The description says that one existing sentence is corrected, but this roadmap corrects another

The description reads "One existing sentence is corrected: in WeilRepresentationsOnBanachSpacesOfData 6.15 (c) …". In this roadmap, the remark after 2.2's "In standard terms" paragraph (README line 291) is also corrected. On main it derives (c) from AutomorphicFormsOnReductiveGroups §3.5 "over a non-archimedean local field". The head restricts that to characteristic `0`, the only case §3.5 covers, because it is stated at the finite places of a number field. The text would be right as: "Two existing sentences are corrected: in WeilRepresentationsOnBanachSpacesOfData 6.15 (c) …; and in AuxiliaryAlgebraAndAnalysisForThetaLifts 2.2 the remark that derives (c) from AutomorphicFormsOnReductiveGroups §3.5 is restricted to local fields of characteristic 0, where that section applies."

## C02 — The docstring of `Suggested.lean` still says there are seven results, one for each section, but the README now has nine sections

Lines 8–9 of `Suggested.lean` say that the overview singles out "seven results, one for each section". After this change, sections 4.1 and 4.2 have no counterpart in the file, and the docstring does not say why. One option is to add a sentence saying that the comparison sections of Layer 4 relate 1.2 and 2.2 to the standard theory and are not among the headline results. The other is to state 4.1 (a), which can be stated at the pins: projectivity over `MonoidAlgebra (ZMod ℓ) Δ` with Mathlib's `Module.Projective`.

## C03 — In 2.2's "In standard terms", 2.2 (a) is called a statement about the algebra of Hecke functions, but it is about double cosets

Lines 287–288 say that, when some double coset is not a finite union of cosets, "(a)–(c) are statements about the algebra `𝓗(G, K; A)` of 4.2 (a)". Part (a), that `ᵗg ∈ KgK`, does not mention the algebra. Only (b) and (c), the adjoints and the commutation of the operators `T_f`, are about the algebra and its action. "(b) and (c)" would be accurate.

## N01 — The *Needs:* line of 4.1 (line 490) omits pinned declarations that its proof route uses

The route uses four results without naming them:
- that `End(P_T)` is local: Tau Ceti `FGModuleCat.isLocalRing_end_of_indecomposable`;
- the change of finite field on the Grothendieck groups of projective and of finite modules: Tau Ceti `RingHom.finiteProjectiveModulesK0Extend` and `RingHom.finiteModulesK0Restrict`;
- the decomposition into indecomposables: Tau Ceti `TauCeti.exists_indecomposable_iso_biproduct`;
- Jordan–Hölder: Mathlib `CompositionSeries.jordan_holder`.

Naming them would show an implementer that these steps are already available.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.2, "In standard terms" | `Δ = C₆`, `z` of order 3, `ℓ = 2`, `R = 𝔽₂` | `𝒞` = modules with factors `T₁` (2-dim); `φ(P_{T₁}) = φ(T₁)² = 1`, so `φ(T₁) = 1` | holds |
| 2.2, "In standard terms": `T_f` is the right action of `[Kg⁻¹K]` | `F^×`, `χ(ϖ) = 2`, `f = 1_{ϖO^×}` | `T_f v = 2v`; SR.1.2 action of `[Uϖ⁻¹U]` gives `2v`, of `[UϖU]` gives `v/2` (SR's own Check) | agrees |
| 2.2, closing remark restricted to characteristic 0 | AFRG §3.5 holds at finite places of number fields | extensions of `ℚ_p` are such completions (Krasner); `𝔽_p((t))` is not | restriction correct |
| 4.1 (a), over `𝔽_ℓ` | `C₂`, `ℓ = 2`: regular module; trivial module | regular: `τ` = coefficient of 1, sum = id; trivial: sum = `2τ = 0`, and dimension 1 is not projective | iff holds both ways |
| 4.1 (a), over `k` | `C₃`, `ℓ = 2`, `k = 𝔽₄`, generator acting by `ω` | `τ = 3⁻¹·id = id`, sum `= 3·id = id`; `C₃` has odd order, so the module is projective | holds |
| 4.1 (b) | `C₂ = ⟨z⟩`, `ℓ = 3`: sign module; regular module | sign: `z − 1 = −2` is bijective; regular: `z` fixes `1 + z`, and `z` = id on the trivial factor | iff holds |
| 4.1 (b), with `R` not a field | `R = ℤ/6`, `ℓ = 2`, `C₃` acting on `𝔽₄` | `End = 𝔽₄`; image of `R` is `𝔽₂ = k`; the 2-dim simple has `z ≠ 1` | holds |
| 4.1 (c) | `C₆`, `z` of order 3, `ℓ = 2`; `k = 𝔽₂`, `𝔽₄` | `C_{𝔽₂} = diag(2,2)`, `C_z = [2]`; `C_{𝔽₄} = 2I₃`, `C_z = 2I₂`; determinants 4, 2, 8, 4 | nonzero, block diagonal |
| 4.1 (c), change of field | `k = 𝔽₂ ⊂ k₁ = 𝔽₄`, `C₃` | `Ext(T₁) = T_ω ⊕ T_{ω²}`; `Res(Ext(T₁)) = 2T₁ = [k₁ : k]·T₁` | as the route says |
| 4.1 (d) | `C₂`, `z` the generator, `ℓ = 2` | `Irr_z = ∅`, `𝒞 = {0}`; both sides hold trivially | holds |
| 4.1, closing remarks | `z = 1`; `C₃` at `ℓ = 2` | `𝒞 = {0}`; `τ = 3⁻¹ = 1` mod 2, `C_k = I` | true |
| 4.1, remark on blocks | `𝔽₂[C₆] = 𝔽₂[C₂] × 𝔽₄[C₂]` | `z − 1` is 0 on the first block and the unit `ω − 1` on the second | true |
| 4.2 (a) | `n = 1`, `F = ℚ_p`; trivial valuation `O = F` | `G/K = ℤ`, so `∗` is convolution on `ℤ` with unit `δ₀`; for `O = F`, `𝓗 = A` | holds |
| 4.2 (b) | `GL₂(ℚ_p)`, `f = 1_{K diag(p,1) K}` | `h_f = [K diag(p,1) K]`; `T_f` = sum over `p + 1` cosets = right action of `[K diag(p⁻¹,1) K]` | holds |
| 4.2 (c) | `A = ℂ`, `μ(K) = 1` | `∫ f π v dμ = Σ_{xK} μ(xK) f(x) π(x) v = T_f v` | holds |
| 4.2 (d) | structure constants; Boolean semiring | coefficient `#{yK ⊆ KgK : y⁻¹h ∈ Kg′K}` lies in `ℕ`; equalities there hold in every semiring | holds |
| 4.2 (d), transpose route | `θ(g) = ᵗg` | `(f∗f′)∘θ = (f′∘θ)∗(f∘θ)` via `g = ᵗx·ᵗh⁻¹`; `ᵗ(KgK) = KgK` | holds |
| 4.2 (e) | `GL₂(ℚ_p)`, `g = diag(p,1)` | `f* = 1_{K diag(p⁻¹,1) K} = 1_{p⁻¹·K diag(p,1) K}`, so `T_{f*} = π(p⁻¹)·T_p` | standard adjoint |
| 4.2, example over `ℂ((t))` | `n = 2`, `diag(t,1)` | cosets in `KgK` ↔ lines in `ℂ²` ↔ `ℙ¹(ℂ)`: infinitely many | true |
| 1.1 (a), (b) (sample, unchanged) | `B = ℤ`, `A = ℚ`, `Λ = ℤ[C₂]`, `t` acting by swap | `w = 1 + 2t`: `χ = X² − 2X − 3`; `F = −3`, `v = 1 − 2t` | holds |
| 1.3 (sample, unchanged) | `κ = 2`, `T = {0, 1}`, `g = X`, `d = 1`, `f = X² − X` | the monomial `X²` has cost `1 ≥ d` | holds |
| 2.1 (sample, unchanged) | `U = ℝ`, `𝒜 = {±1}`, `ℓ_a(v) = av` | `a₁ = 1`, `z₁ = 1`; `|ℓ₋₁(z₁)| = 1 ≤ 1` | holds |
| 3.1 (sample, unchanged) | `n = 1`, `A = a`, `Re a > 0`, shift `c` | `∫ exp(−a|x|² + a·x̄·c) dx = π/a`; a one-sided shift adds no factor | holds |
| 3.2 (b) (sample, unchanged) | `#ι = 1`, `G = S = 1`, `c = 0` | `π⁶/6! ≈ 1.335 > 1`; `π⁷/7! ≈ 0.599 ≤ 1` | bound sharp at 7 |
| `Suggested.lean` docstring (C02) | count of sections | the README at the head has 9 sections; the docstring says 7, one for each section | out of date |

- Source locators: Milne, *Arithmetic Duality Theorems*, I 2.10–2.12 (pp. 32–34), read; it supports the sentence in the method of 1.2. Serre Thm 35, Tits §3.3.3 and Tamagawa (1963), cited in 1.2, 2.2, 4.1 and 4.2, could not be read.
- Library declarations opened at the pins:
  - `Rep.projective_of_id_mem_range_norm_linHom`: TauCeti/RepresentationTheory/NormSplit/Basic.lean:127, the direction "id is a norm and `P` projective over `k` ⇒ `P` projective".
  - `TauCeti.exists_isProjectiveCover_of_finite`: TauCeti/Algebra/Module/ProjectiveCover/Existence.lean:195.
  - `littleWedderburn`: Mathlib/RingTheory/LittleWedderburn.lean:169.
  - `TauCeti.cartanMap`: TauCeti/Algebra/Category/ModuleCat/CartanMap/Basic.lean:414.
  - `HeckeCosetModule.mul_comm_of_antiInvolution`: TauCeti/NumberTheory/HeckeRing/Commutativity.lean:459.
  - `HeckeRing.GLn.commSemiringHeckeRing`: TauCeti/NumberTheory/HeckeRing/GLn/TransposeAntiInvolution.lean:112.
  - The five names of N01.
- Cross-roadmap citations resolved on main: seven sections.
  - ModularCharactersAndBlocks §1.1, §2.3 (scalar extension to `k̄` is a bijection on simples) and §3.1 (`det C ≠ 0` over a splitting system).
  - SmoothRepresentationsOfLocalGroups §SR.1.1, §SR.1.2 (basis `[UgU]`, right action `Σ h(U, gU)ρ(g)⁻¹v`, structure constants equal to Shimura's) and §SR.4.1 (raw transform injective and multiplicative when `q` is a unit).
  - AutomorphicFormsOnReductiveGroups §3.5 (finite places of a number field, complex coefficients).
- The README as a record: the merge base has Layers 1–3 with seven sections. The head keeps every id, title and statement, and adds Layer 4 (4.1, 4.2). No item is reduced to a declaration name.
- Duplication: the pins have only one direction of Higman's criterion, no non-singularity of Cartan matrices over finite fields, and no spherical Hecke algebra of `GL_n` over a local field. Searching the open heads and main finds no other owner of these objects.
- Overlap check: read ShortGRH (the family index), GaloisRepresentationsOfUnitaryEigenforms and CongruencesOfTwistedThetaLifts (the closest on main), and at this head the siblings IdelicReciprocityCountsAndCyclotomicClassGroups, IntegralRepresentationsOfGeneralLinearGroups and AdelicUnitaryGroupsAndAlgebraicModularForms.
  - Higman's criterion is owned here. IdelicReciprocityCountsAndCyclotomicClassGroups §4.1 cites 1.2 for it, and GaloisRepresentationsOfUnitaryEigenforms §9.1 cites only the library's direction.
  - The convolution algebra of the `K`-bi-invariant functions, acting by sums over cosets, is owned here (4.2 (a)–(c)). IntegralRepresentationsOfGeneralLinearGroups 7.7 defines it inline over `ℂ` without citing 4.2, which is for that roadmap's review.
  - AdelicUnitaryGroupsAndAlgebraicModularForms 8.4 treats level algebras of unitary groups: a different object.
  - Nothing else is shared.
- Dependency check: `depcheck: 45 roadmaps, 388 edges, 0 problem(s)`. All three new suppliers are on main.
- Elaboration of `Suggested.lean` (unchanged since the merge base): 12 warnings that a declaration uses `sorry`, and no errors. Of the automatic checks, only the check for changes outside the roadmap folders failed, and it is real (R01).

Source independence: changed passages only. Six passages were compared: the Milne sentence of 1.2 against Milne I 2.10, and, for reuse, the routes of 4.1 (c) and 4.2 (b), (d), the definition of the Cartan matrix in 4.1 and the paragraph on 2.2 in standard terms against ModularCharactersAndBlocks §2.3 and §3.1, SmoothRepresentationsOfLocalGroups §SR.1.2 and §SR.4.1, and AutomorphicFormsOnReductiveGroups §3.5. They share nothing beyond formulas and standard names. The largest share of the locators is [ShortProof], with 7 of 13. In the contents, Layer 4 has no counterpart in [ShortProof]'s list of files and follows no source's arrangement: independent. Serre (1977), Tits (1979) and Tamagawa (1963) could not be read.

Research link: Layers 1–3 are auxiliary inputs of [ShortProof], the formal proof of the Riemann hypothesis for Dirichlet L-functions that the ShortGRH family follows. Layer 4 relates 1.2 to Brauer's theory of the Cartan matrix (Serre 1977, Thm 35) and 2.2 to the spherical Hecke algebra and Gelfand's trick (Tits 1979; Tamagawa 1963). This rests on the README.

## Not verifiable

- Serre, *Linear Representations of Finite Groups* (1977), Theorem 35, cited in 1.2 and 4.1: the publisher's copy is paywalled, and the sources service records it as uncertified.
- Tits, *Reductive groups over local fields* (Corvallis 1979), 3.3.3, cited in 2.2 and 4.2: the DOI resolves only to a paywalled landing page, and the service found no open copy.
- Tamagawa, *On the zeta functions of a division algebra* (Ann. Math. 1963), cited in 2.2 and 4.2: JSTOR only, paywalled. The citation also has no theorem or page locator.
- The sampled sections 1.1, 1.3, 2.1, 3.1 and 3.2 are untouched by the change, so their sources were not opened. Their statements were checked by computation (table).

## Source issues

- none

## For the human reviewers

- **Approval:** the pull request edits `.github/scripts/gen_umbrella.py`, its tests and its README. CODEOWNERS assigns `/.github/` to the humans team, so their approval is needed besides a roadmap reviewer's (R01).
- **Not tested:** the cited sources of the new Layer 4 (Serre 1977, Thm 35; Tits 1979, 3.3.3; Tamagawa 1963) are paywalled, so the wording of 4.1 and 4.2 was not compared with them.
