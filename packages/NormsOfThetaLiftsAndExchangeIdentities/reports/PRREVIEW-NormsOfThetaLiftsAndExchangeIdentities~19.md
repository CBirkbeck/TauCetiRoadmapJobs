# Review of NormsOfThetaLiftsAndExchangeIdentities (pull request #3533 at 6fbfb6c)
Folder: `TauCetiRoadmap/ShortGRH/NormsOfThetaLiftsAndExchangeIdentities/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 413 changed lines since `c5393aa`. Every changed passage of the README and of `Suggested.lean` was checked against the supplier sections it now cites, and the folder was elaborated. Accepted: the new statement 8.2 (c) is correct as stated. It says that `A_p` times the Katz–Shimura period is a nonzero algebraic number, and its infinity type, CM type and critical indices agree with AutomorphicPadicLFunctionsPartII §0.1 and §5.8 and IdelicReciprocityCountsAndCyclotomicClassGroups §8.5 (c). The redefinitions of the integral measures (6.1) and of the congruence module (8.1) as standard objects are sound, and each keeps the former definition as a presentation to prove. There are two small corrections (a class group restated whose owner is a supplier, and a supplier edge the description leaves out) and two format notes, none blocking; the scope of the family's organising source is left to the human reviewers.

## C01 — 6.1 (a) defines `Cl_Q`, asserts that it is finite and that tame characters of modulus `Q` factor through it, and points to SelmerBoundsForAnticyclotomicTwists §2.3, a consumer; IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 (b), (d), a supplier, already states all three

A reader looking for the owner of the class group of tame level `Q` is sent to a roadmap later in the supply order, and two facts are restated rather than imported. IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 defines `U(1)_S`: the points with integral finite part that are `≡ 1` at the places of `S`. Its (b) proves that `U(1)(𝔸_E)/(rational points · U(1)_S)` is finite. Its (d) proves that the characters of weight `0` with tame part trivial outside `S` are exactly the characters of that group. With `S = Q`, this is the `Cl_Q` of 6.1 (a) together with its sentence "so it factors through `Cl_Q`". This roadmap already takes IdelicReciprocity as a supplier in 8.2. The smallest repair is to cite §7.1 (b), (d) at the definition and on 6.1's *Needs:* line. The pointer to SelmerBoundsForAnticyclotomicTwists §2.3 can stay as a remark.

## C02 — The description does not say that 8.2 (c) adds suppliers to this roadmap

On `main` this roadmap only named AutomorphicPadicLFunctionsPartII ("no statement of this roadmap rests on them"). At this head, 8.2 (c) rests on AutomorphicPadicLFunctionsPartII §0.1 and §5.8 and on IdelicReciprocityCountsAndCyclotomicClassGroups §7.5 (a) and §8.5 (c). The paragraph "NormsOfThetaLiftsAndExchangeIdentities 8.2 (c), new" does not mention these new suppliers, and the table of newly cited general roadmaps does not list this roadmap. A sentence would cover it: "8.2 (c) rests on AutomorphicPadicLFunctionsPartII §0.1, §5.8 and IdelicReciprocityCountsAndCyclotomicClassGroups §7.5 (a), §8.5 (c); it lies in a comparison layer and does not enter the goal."

## N01 — 2.1 (b) relies on the later section 2.2 (c) without saying that 2.1 does not use it

2.1 (b) now says, by 2.2 (c), that `φ_X` is `[U(1)(Ô) : J_X]` times the theta lift of `1`. The *Needs:* line of 2.1 cannot list 2.2 without a cycle. 2.7 marks its own forward reference to 4.2 (a) with "Statements (a)–(c) do not use this". The same clause in 2.1 (b) would tell an implementer that 2.1 does not have to wait for 2.2.

## N02 — 8.2 (c) fixes a sign convention without a Check

The convention is the ideal exponent against the idelic one, which decides the CM type that carries `α`. A Check that the wrong reading fails would pin it. At a place with `c(τ) = z = 2` the ideal exponent is `−4` on the type and `0` on its conjugate, so `α = 4`, `β = 0`, and the place contributes `Ω⁴` to `P_p`. This is the `λ⁻⁴` example of AutomorphicPadicLFunctionsPartII §0.1 and §5.7. Reading the idelic exponent `(4, 0)` of IdelicReciprocity §8.5 (c) as the ideal exponent would leave the type empty and make `χ_p` non-critical.

## Verified sound

| Statement | Instances | README side | Other side (supplier or computation) | Result |
|---|---|---|---|---|
| 8.2 (c) infinity type and criticality | `c = z = 2`; `c = 3`, `z = 2` | ideal exponent `(−(c+z), c−z)`: `(−4, 0)`; `(−5, 1)` | IdelicReciprocity §8.5 (c) idelic `(z+c, z−c)`, negated; AutoPadicLPartII §0.1: `α = 4, β = 0` (its `λ⁻⁴` Check); `α = 5, β = 1` | agree; critical for the type of the Weil data |
| 8.2 (c) period `P_p` | rescale the differential at `τ` by `u` | `P_p ↦ u^{2c(τ)}·P_p` | §5.1: `Ω ↦ uΩ`; exponent `α + β̄ = (c+z) + (c−z) = 2c` | agree |
| 8.2 (c) `A_p·P_p ∈ ℚ̄^×` | `ϑ = 1` | (b): `A_p·L^𝒞(z, ν⁻¹) ∈ ℚ̄^×` | §5.8 with `L = K = E`: `L_𝔣/P_p ∈ ℚ̄`; Euler factors `1 − χ_p(w)` nonzero, as `\|χ_p(w)\| = Nw^{−z}` | quotient nonzero algebraic |
| 8.2 remark: integrality does not transfer | `u = ℓ`, `c(τ) = 2` | each rescaling multiplies `\|ι(L/P_p)\|` by `ℓ⁴` | `n_L·L^alg(p, 1)` integral at every `ι` (6.1 (c)) | remark true |
| 8.2 remark: ordinarity in §8.5 | `ℓ` split, inert in `K` | split: places induced by `Σ`, `Σ̄` lie over `𝔩`, `𝔩̄`, disjoint | `Σ` is the set of `K`-embeddings `ι₀∘g` (OneSided §2.2); inert: same places, not ordinary | remark true |
| 8.1 `Cong_ι` via `ℋ_Z`, `aug_Z` | `ℂ²`, `Z = ℂ(1,1)`, lattice `𝔬²` | `ℋ_Z`: `a ≡ b mod 2`; `𝔭 = 2𝔬(1−pr)`, `I = 2𝔬·pr`; `Ψ = 𝔬²/(𝔬(1,1)+𝔬(1,−1)) ≅ 𝔬/2` | README Check: length `1` at `ℓ = 2`, else `0`; PadicFamilies §1.7 Check gives `ℤ/pⁿ` analogously | agree |
| 8.1 edge cases | `Z = 𝒜(O)`; `Z = 0` | `Z = 𝒜(O)`: `pr = 1`, `𝔭 = 0`, `Ψ = 0` | presentation `𝒜_ι/𝒜_ι = 0`; `Z = 0`: `aug` undefined, `Cong_ι(0) = 0` set by definition | consistent |
| 8.1 lengths over `𝔬_ι` | `𝔬_ι/ℓ𝔬_ι` | ideals `(ℓ^{1/k})` strictly decrease in an infinite chain | value group `ℓ^ℚ`, not discrete | remark true |
| 6.1 (a) group ring | `Cl_Q = ℤ/2`, `Θ = a₁[1] + a_g[g]` | `F(ϑ±) = a₁ ± a_g`; `\|F\|² = ϑ±(ΘΘ*)` with `ΘΘ* = (\|a₁\|²+\|a_g\|²)[1] + 2Re(a₁ā_g)[g]` | `a₁ = (F₊+F₋)/2`, `a_g = (F₊−F₋)/2`: `Θ` determined; `R_Q` stable under conjugation | holds |
| 6.1 (a) all characters of `Cl_Q` are tame | OneSided §3.4 | a character of `Cl_Q`: weight `0`, trivial off `Q`, with `Q ∩ Q̄ = ∅` | tame characters are triples with `Q` in the datum, `ψ_w = 1` allowed on `Q` | holds |
| 6.1 (a) presentation (the definition on `main`) | coefficients | `c_a ∈ R_Q` | on `main`: `c_a ∈ ℂ`, `\|j(c_a)\| ≤ 1` for `l ∤ Nm Q`: the same set; `MonoidAlgebra.lift_single` evaluates `[g]` | equivalent; the record is kept |
| 2.7 paragraph against 4.2 (a) | `#n = 2e`, `k = c` | `γ·P(𝔪) = 1`, `\|P(𝔪)\|² = L_*/C` | 4.2 (a): `\|γ\|² = C/L_*`, class sum `= 1/γ` for all `g` | agree; 4.2 does not need 2.7 |
| 5.2 remark: trivial bound gives (b) | `q = 2`, `\|X\| = q^{−n′−1}` | terms `i = 1, 2, 3` below `1/2`, `1/12`, `1/168` | sum over `i ≥ 1` below `0.6 < 1`, so `F = 0`; WeilRep §9.1 (b): single cosets | holds |
| 7.1 route: `b·b′ = ν_V` | `m = 2, r = 3, t = 15`; `m = 2, r = 4, t = 20` | `υ₁` exponent `⌊(t+k−1)/2⌋ + m/2`: `9`; `12` | `ν_V` exponent `⌊(r+t)/2⌋`: `9`; `12` | agree |
| 7.1 route: `Ỹ ∈ J_M` | `Y ≡ 1 mod ϖ` | lifts `≡ 1` at the chosen places | `J_M`: integral points `≡ 1` at every chosen place (ThetaLiftChains, Conventions) | holds |
| 7.1 *In standard terms*: factors | level `K`, weight of dimension `d` | quotient integral `= (d·[K₀ : K])⁻¹` times the class sum | AdelicUnitary §6.4 (b), (c) | agree |
| 1.2 `H_w = P_w` | `n = 1` | `H_w(X) = 1 − X·T_{w,1}` | WeilRep §9.2: `Σ (−X)^i q^{i(i−1)/2} T_{w,i}`; adjoint and commutation in (a), (c) | agree |
| 4.5 model function | `n = 1` | `m_u(g) = g^{u₁}` | HolomorphicDS §6.3: `∏ Δ_i^{w_i − w_{i+1}}`, `w₂ = 0` | agree |
| 4.6 *Needs:* SiegelWeil §4.6 | ranks | "rank more than twice the source rank" | §4.6: `n′ > 2n` | agree |
| 2.1 (b) `φ_X = [U(1)(Ô) : J_X]·Θ(1)` | one chosen split place of norm `q` | index `q − 1` | factor `∏(q_w − 1)` of 2.3 (b) | consistent |
| 3.4 (b) `𝖺_c` is a theta lift of `1` | full level `K₀`, trivial weight | class sum | AdelicUnitary §6.4 (b) with `K = K₀`, `d = 1`: equal to the quotient integral | holds |
| 1.1 (a) remark | `δ_h(v)(y) ≠ 0` | needs `h⁻¹γy ∈ K_O` | `y ∈ U(E)·h·K_O`, the class of `h` | holds |
| Headline 7.5 (d) (unchanged) | `Suggested.lean` | declared not statable: no theta kernels or algebraic forms on unitary groups | Tau Ceti pin has only theta series of `ℤ`-lattices | docstring still true |

Downstream use (an incremental review, one consumer interface touched): SelmerBoundsForAnticyclotomicTwists §5.2 (a) reads 6.1 as a presentation by points with coefficients integral away from `Nm Q`. That form is now the presentation theorem of 6.1 (a), so it is unchanged for the consumer.

Overlap check: read DeterminantsOfThetaLiftChains, ThetaLiftChainsAndTheSeesawIdentity and the ShortGRH index on `main`; SeesawForThetaChains at its open head; ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, ThetaKernelsForUnitaryDualPairs and CongruenceModulesOfThetaLifts on `main`. Three objects are shared, each with one owner. The global seesaw identity belongs to MetaplecticAutomorphicForms §6.15 and is only named here. The congruence module of an augmentation belongs to PadicFamilies §1.7 and is cited. The exchange identity belongs to DeterminantsOfThetaLiftChains and is cited. Nothing is owned twice. The class group `Cl_Q` is C01.

Source independence: changed passages only. Nineteen changed passages were compared with the fourteen supplier sections they restate (project texts). No literature text was compared, since the diff adds no literature locator. No wording is shared beyond formulas and standard names. The largest share of locators is Rallis1984b, 1 of the manifest's 1 locator, cited by 2.3, which is untouched. Contents were not compared, since no layer is added, removed or reordered.

Research link: 2.3 and 8.2 tie the norms of theta lifts from `U(1)` to critical Hecke L-values (the Rallis inner product formula: Rallis 1984b, J.-S. Li 1992; T. Yang 1997). 8.2 (c) ties them to Katz–Shimura algebraicity (Katz 1978, through AutomorphicPadicLFunctionsPartII §5.8). The cost of one lift feeds Theorem C of the family's route to RH for Dirichlet L-functions. Rests on the README.

- Cross-roadmap citations resolved at this head or on `main`: 34 sections in 15 roadmaps (those named in the table, the overlap line and the remarks).
- Library declarations opened at the pin: `MonoidAlgebra.lift` and `MonoidAlgebra.lift_single` (Mathlib/Algebra/MonoidAlgebra/Basic.lean), both confirmed by `#check`.
- The README at `c5393aa` and at the head match layer by layer: no heading, layer or lettered item was removed or renumbered. The old definitions of 6.1 (a) and 8.1 are kept as presentations to prove. The old remark of 8.2 that no comparison was made is superseded by (c).
- Dependency check: `depcheck: 50 roadmaps, 242 edges, 0 problem(s)` (no UPWARD or CYCLE line).
- Automatic checks: all passed at this head. A re-run here flagged only the check of files outside the folder, set aside below. No file outside `TauCetiRoadmap/ShortGRH/` changes.
- Elaboration: `lake env lean` of `Suggested.lean` exits 0 with no messages. The file declares nothing, so no `#check` of its signatures was needed. Its only change is a docstring sentence, which is consistent with 7.1 and 7.3.

## Not verifiable

- The [ShortProof] declaration pointers moved from 1.2 into WeilRepresentationsOnBanachSpacesOfData §9.2 were not checked against the external repository, which was not fetched.
- Kings–Sprang (KS-v4), the source of AutomorphicPadicLFunctionsPartII §§0.1–5.8: not read. 8.2 (c) was checked against that roadmap's statements only.

Automatic checks set aside as false positives: the check for files changed outside the roadmap folder, run for this folder alone, lists the files of the other ShortGRH roadmaps and the family index. This pull request revises those files as its own, and nothing outside `TauCetiRoadmap/ShortGRH/` changes.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap follows [ShortProof], a formal proof in a GitHub repository (`lsernau/grh-lean` at a fixed commit) that the family index presents as a route to RH for Dirichlet L-functions. It is not a refereed publication (README, References).
