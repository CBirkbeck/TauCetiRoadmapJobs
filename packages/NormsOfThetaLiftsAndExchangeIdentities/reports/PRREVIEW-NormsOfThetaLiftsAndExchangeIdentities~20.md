# Review of NormsOfThetaLiftsAndExchangeIdentities (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 413 changed lines since `c5393aa`. Every changed passage of the README and the changed docstring of `Suggested.lean` were recomputed against the supplier sections as they stand at this head (several suppliers have changed since the previous review; this folder has not), and the folder was elaborated. Accepted: the new statement 8.2 (c) is correct as stated (infinity type, critical indices, period exponent and non-vanishing all agree with AutomorphicPadicLFunctionsPartII §0.1, §5.8 and IdelicReciprocityCountsAndCyclotomicClassGroups §7.5 (a), §8.5 (c)), and the definitions of 6.1 (a) and 8.1 through Mathlib's group ring and the congruence module of PadicFamilies §1.7 are sound and keep the former definitions as presentations to prove. Two small corrections and two format notes remain from the previous review, none blocking; the standing of the family's organising source is left to the human reviewers.

## C01 — 6.1 (a) defines `Cl_Q`, with its finiteness and the factorisation of tame characters through it, and identifies it only with SelmerBoundsForAnticyclotomicTwists §2.3, a consumer; IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 (b), (d), a supplier, states all three

A reader looking for the owner of the class group of `U(1)` at the tame level `Q` is sent to a roadmap that consumes this one, and two facts are restated where they could be imported. IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 defines `U(1)_S` (integral finite part, `≡ 1` at the places of `S`); its (b) states that `U(1)(𝔸_E)/(rational points · U(1)_S)` is finite, and its (d) that the characters of weight `0` with tame part trivial outside `S` are exactly the characters of that group. With `S = Q` this is the `Cl_Q` of 6.1 (a), line 1441, with its sentence "so it factors through `Cl_Q`". This roadmap already takes that supplier in 8.2. The smallest change: cite §7.1 (b), (d) at the definition and on the *Needs:* line of 6.1; the pointer to SelmerBoundsForAnticyclotomicTwists §2.3 can stay as a remark.

## C02 — The description names 8.2 (c) but not the suppliers this roadmap gains

On `main` the roadmap only named AutomorphicPadicLFunctionsPartII ("no statement of this roadmap rests on them") and did not cite MetaplecticAutomorphicForms. At this head 8.2 (c) rests on AutomorphicPadicLFunctionsPartII §0.1, §5.8 and IdelicReciprocityCountsAndCyclotomicClassGroups §7.5 (a), §8.5 (c); 7.1 and 7.3 name MetaplecticAutomorphicForms §6.15 and §5.1; the *Needs:* lines of 1.2, 4.6, 6.1 and 7.1 gain WeilRepresentationsOnBanachSpacesOfData §9.2 and §6.4, SiegelWeilAndRallisFormulasOnUnitaryGroups §4.6, OneSidedPrimeSumBoundsAndAdmissibleData §3.4 and Mathlib's `MonoidAlgebra`. The paragraph "NormsOfThetaLiftsAndExchangeIdentities 8.2 (c), new" mentions none of them, and the table of sections that newly cite a general roadmap has no row for this roadmap. A sentence would do: "8.2 (c) rests on AutomorphicPadicLFunctionsPartII §0.1, §5.8 and IdelicReciprocityCountsAndCyclotomicClassGroups §7.5 (a), §8.5 (c), in the comparison layer; 7.1 names MetaplecticAutomorphicForms §6.15; 6.1 (a) and 8.1 define the integral measures and the congruence module as the standard objects."

## N01 — 2.1 (b) relies on the later section 2.2 (c) without saying that 2.1 does not use it

2.1 (b), line 392, now says "By 2.2 (c) … `φ_X` is `[U(1)(Ô) : J_X]` times the theta lift of the constant function `1`". The *Needs:* line of 2.1 cannot list 2.2 without a cycle. 2.7 marks its own forward reference to 4.2 (a) with "Statements (a)–(c) do not use this"; the same clause in 2.1 (b) would tell an implementer that 2.1 does not wait for 2.2.

## N02 — 8.2 (c) fixes the ideal exponent against the idelic one without a Check

That convention decides which CM type carries `α`. A Check would pin it: for `c(τ) = z = 2` the ideal exponent is `−4` on the type and `0` on its conjugate, so `α = 4`, `β = 0` and the place contributes `Ω⁴` to `P_p` (the `λ⁻⁴` example of AutomorphicPadicLFunctionsPartII §0.1); reading the idelic exponent `(4, 0)` of IdelicReciprocityCountsAndCyclotomicClassGroups §8.5 (c) as the ideal exponent would leave the type empty and make `χ_p` non-critical.

## Verified sound

The previous review had no findings. Its two small corrections and two format notes are not repaired (the folder is unchanged since the head it read) and are carried above as C01, C02, N01, N02.

| Statement | Instances | README side | Other side (supplier or computation) | Result |
|---|---|---|---|---|
| 8.2 (c) exponents of `χ_p` | `c = z = 2`; `c = 3, z = 2` | idelic `(z+c, z−c)`: `(4, 0)`, `(5, −1)`; ideal `(−(c+z), c−z)`: `(−4, 0)`, `(−5, 1)` | IdelicReciprocity §8.5 (c), `μ = ν⁻¹` of weight `c`, `k = 0`, `j = z`: `(j+e, j−e)`; AutoPadicLII §0.1: `μ_χ = −n` | agree |
| 8.2 (c) criticality | same | sum `−2z = −4` on each pair; negative only on the type; `α = 4, 5`, `β = 0, 1` | §0.1: `α ≥ 1` on `Σ`, `β ≥ 0` on `Σ̄`; needs `z ≤ c(τ)`: Determinants §1.1 (a) has `z ≤ c(τ) ≤ 4b` | critical |
| 8.2 (c) period | scale the differential at `τ` by `u` | `P_p ↦ u^{2c(τ)}·P_p` | §5.8 exponent `α₀ + β̄₀ = (c+z) + (c−z) = 2c`; §5.1 Check: `Ω ↦ uΩ` | agree |
| 8.2 (c) `A_p·P_p ∈ ℚ̄^×` | `ϑ = 1` | (b): `A_p·L^𝒞(z, ν⁻¹) ∈ ℚ̄^×` | §5.8 with `L = K = E`: `L_𝔣(χ_p, 0)/P_p ∈ ℚ̄`; removed factors `1 − χ_p(w)`, `\|χ_p(w)\| = Nw^{−z} < 1`, nonzero | quotient nonzero algebraic |
| 8.2 remark: integrality does not transfer | `u = ℓ^N`, `c(τ) = 2` | `L/P_p` multiplied by `ℓ^{−4N}`, not integral at `ι` for large `N` | `n_L·L^alg(p, 1)` integral at every `ι` (6.1 (c)) | remark true |
| 8.2 remark on §5.7, §8.5 | conductor `≠ (1)`; `= (1)` | factor `χ_p(𝔠)N𝔠 − 1`; second factor `1 − χ_p(𝔠′)` | §5.7: `O_E R[1/(𝔣 N𝔠)]`; `O_E R[1/N(𝔠𝔠′)]`; §8.5: `p ∤ d_L`, `Σ` ordinary | agree |
| 8.1 `Cong_ι(Z) = Ψ_{aug_Z}(𝒜(O)_ι)` | `ℂ²`, `Z = ℂ(1,1)`, lattice `𝔬²` | `ℋ_Z`: `a ≡ b mod 2`; `𝔭 = 2𝔬(1−pr)`, `I = 2𝔬·pr`; `M[𝔭] = 𝔬(1,1)`, `M[I] = 𝔬(1,−1)`; `Ψ ≅ 𝔬/2` | README Check: length `1` at `ℓ = 2`, `0` otherwise; PadicFamilies §1.7 needs only `A` commutative, `λ` onto a domain | agree |
| 8.1 edge cases | `Z = 𝒜(O)`; `Z = 0` | `pr = 1`: `ℋ_Z = 𝔬·1`, `𝔭 = 0`, `Ψ = 0` | presentation `𝒜_ι/𝒜_ι = 0`; PadicFamilies Check `λ = id` gives `0`; `Z = 0` set to `0` by definition | consistent |
| 8.1 remark: lengths over `𝔬_ι` | `𝔬_ι/ℓ𝔬_ι` | ideals `(ℓ^{1/k})`, `k = 1, 2, …`, strictly increasing chain | value group `ℓ^ℚ`, not discrete | infinite length; remark true |
| 8.1 remark: false lifts | `y ∈ e𝒜(O) ∩ Z^⊥` in an eigenspace of a lift | `H_w(X_*(w))y = 0` by 2.2 (e) | 1.3 (a): then `y` is a false lift for `e`, `Z^⊥`; `𝒴_ι(Z, e) ⟂ y` | holds |
| 6.1 (a) group ring | `Cl_Q = ℤ/2`, `Θ = a₁[1] + a_g[g]` | `F(ϑ±) = a₁ ± a_g`; `\|F\|² = ϑ±(ΘΘ*)`, `ΘΘ* = (\|a₁\|²+\|a_g\|²)[1] + 2Re(a₁ā_g)[g]` | `a₁ = (F₊+F₋)/2`, `a_g = (F₊−F₋)/2`; `R_Q` closed under conjugation (`j∘conj` is a ring map) | `Θ` determined; holds |
| 6.1 (a) characters of `Cl_Q` | OneSided §3.4 | weight `0`, tame part `1` off `Q`, `ψ_w = 1` allowed on `Q` | on integral `u`, a character of `Cl_Q` is `∏_{w∈Q} ψ_w(u mod w)` | all are tame with modulus `Q` |
| 6.1 (a) presentation (the definition on `main`) | coefficients | `c_a ∈ R_Q` | `main`: `c_a ∈ ℂ`, `\|j(c_a)\| ≤ 1` for `l ∤ Nm Q`: the same set | equivalent; record kept |
| 2.7 paragraph against 4.2 (a) | `#n = m = 2e`, `k = c` | `γ·P(𝔪) = 1`, `\|P(𝔪)\|² = L_*/C` | 4.2 (a): `\|γ\|² = C/L_*`, class sum at full level equals `1/γ` at every `g` | agree; 4.2 does not need 2.7 |
| 1.2 `H_w = P_w` | `n = 1` | `H_w(X) = 1 − X·T_{w,1}` | WeilRep §9.2: `Σ (−X)^i q^{i(i−1)/2} T_{w,i}`; (c): `B(P_w(X)y, z) = B(y, P_{w̄}(σX)z)`; (a): commutation | agree |
| 5.2 remark: trivial bound | `T_{w,i}` on bounded functions | sum of as many translations as single cosets | WeilRep §9.1 (b): `T_j x = Σ_{gK ⊂ D_j} π(g)x` | holds |
| 4.5 model function | `n = 1` | `m_u(g) = g^{u₁}` | HolomorphicDS §6.3: `∏ Δ_i^{w_i − w_{i+1}}`, `w₂ = 0` | agree |
| 4.6 *Needs:* SiegelWeil §4.6 | ranks | "rank more than twice the source rank" | §4.6 Origin: the same condition; coefficients independent of the function | agree |
| 7.1 route for (e) | `#Γ` terms | `conj(D) = M^{l₁} Σ_i c_{γ_i} Σ_{Y∈Γ} Ξ(gỸ)⟨ζ_i, θ°(gỸ, ·)⟩`; after `g ↦ gỸ⁻¹`: factor `#Γ` | 3.3 (b): descent is the conjugate of `c_γ Σ_Y Θ″(gỸ)θ°(gỸ, h°)`; (e): `M^{l₁}·c_{γ_i}·#Γ·∫` | agree |
| 7.1 *In standard terms* | characters; kernels | `b·b′ = ν_V`; lift `= 𝔠_𝒳 ×` global lift of `conj y` | WeilRep §6.3 (b): `ω_{bb′,a}`; §10.4 (b), §10.7 (e); Metaplectic §5.1, §5.6, §6.15 exist on `main` | agree |
| Headline 7.5 (d) (unchanged) | `Suggested.lean` | declared not statable | no theta kernel or algebraic forms on unitary groups at the pins | docstring still true |

Downstream use (review of a change; one consumer interface touched): SelmerBoundsForAnticyclotomicTwists §5.2 reads 6.1 as a presentation by points with coefficients integral away from `Nm Q`: 1 clause → the presentation theorem of 6.1 (a); its *Needs:* lists §§2.5, 2.7, 4.2, 6.1 of this roadmap, all present.

Overlap check: read DeterminantsOfThetaLiftChains, ThetaLiftChainsAndTheSeesawIdentity and the ShortGRH index at this head; ThetaLiftsForDefiniteUnitaryGroups, PadicFamilies and MetaplecticAutomorphicForms on `main`. Shared objects, each with one owner: the global seesaw identity, MetaplecticAutomorphicForms §6.15 (named here); the congruence module of an augmentation, PadicFamilies §1.7 (cited); the exchange identity, DeterminantsOfThetaLiftChains §3.10 (cited); the Hecke polynomials at split places, WeilRepresentationsOnBanachSpacesOfData §9.2 (cited). The class group `Cl_Q` is C01.

Source independence: changed passages only; 20 changed passages compared with 16 supplier sections (project texts), none shared beyond formulas and standard names; no literature locator is added by the diff; largest share Rallis1984b, 1 of 1 manifest locator (2.3, untouched); contents not compared, as no layer is added, removed or reordered.

Research link: 2.3 and 8.2 tie norms of theta lifts from `U(1)` to critical Hecke L-values (Rallis inner product formula: Rallis 1984, J.-S. Li 1992, T. Yang 1997); 8.2 (c) ties the route's algebraic part to Katz–Shimura algebraicity (Katz 1978; AutomorphicPadicLFunctionsPartII §5.8). Rests on the README.

- Cross-roadmap citations resolved at this head or on `main`: 31 sections in 14 roadmaps (those of the table, the remarks and the overlap line).
- Library declarations opened at the pin: `MonoidAlgebra.lift`, `MonoidAlgebra.lift_single` (Mathlib/Algebra/MonoidAlgebra/Basic.lean).
- README at `c5393aa` against the head: no heading, layer or lettered item removed or renumbered; the former definitions of 6.1 (a) and 8.1 are kept as presentations to prove.
- Seeded sample: of its targets, 1.4, 4.6, 7.1 and 7.3 fall in changed text and were checked (rows above); the others are untouched and carry no changed locator.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head.
- Elaboration: `lake env lean` of `Suggested.lean` gives no message. The file declares nothing, so there is no signature to compare; its only change is a docstring sentence consistent with 7.1 and 7.3.

## Not verifiable

- The [ShortProof] declaration pointers (the external repository of the formal proof) were not opened; no changed passage adds one.
- KS-v4, the source behind AutomorphicPadicLFunctionsPartII §§0.1–8.5, was not read: 8.2 (c) was checked against that roadmap's statements only.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap follows [ShortProof], a formal proof in a public repository that the family index presents as a route to RH for Dirichlet L-functions; it is not a refereed publication (README, References).
