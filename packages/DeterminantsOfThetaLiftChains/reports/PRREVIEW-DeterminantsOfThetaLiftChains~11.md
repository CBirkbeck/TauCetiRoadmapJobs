# Review of DeterminantsOfThetaLiftChains (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/DeterminantsOfThetaLiftChains/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 174 changed lines since `c5393aa`. Accepted, with no findings. The new proof route of 3.12 holds step by step against the supplier sections it cites: the character bookkeeping of steps 1, 4 and 9, the bound of step 3, the factor of step 6 and the limit of step 7. The four conditions on splitting characters that now make the hypothesis of 3.12 explicit hold in the grid squares where 5.8 applies it. The Gram-determinant convention and the remarks added to 3.6, 3.9, 3.10 and 5.5 agree with Mathlib and with the roadmaps they describe. There are two small corrections: the description does not say what changed in this folder, and the supplier contracts omit the suppliers the new text consumes. There is one format note. One fact about the roadmap's main source is left for the human reviewers.

## C01 — The description says nothing about the change to this roadmap, and it names a commit that is not this head

None of the description's lists covers this roadmap: the table of new citations of general roadmaps, the list of derivations written out, and the account of the Crystalline step. So a reader of the description does not learn four things:

- 3.12 now has a *Proof route* from 3.9 by Fubini's theorem, with the seesaw named under *In standard terms*.
- The hypothesis of 3.12 on the splitting characters is now written out for the eight characters of the square, one condition for each of its four spaces.
- The Conventions present `vol(u)` through Mathlib's `LinearMap.normDet`.
- 3.9, 3.10 and 5.5 gain paragraphs explaining why ThetaLiftsForDefiniteUnitaryGroups §§6.10–6.12, and a deep-level statement without explicit thresholds, cannot replace them.

The first paragraph also says the pull request is "at `67bfd4d`". That commit is not in the history of `8ccf5b3`, although this folder's text is the same at both. A line such as the following would cover the folder: "DeterminantsOfThetaLiftChains: 3.12 is derived from 3.9 by Fubini's theorem (*Proof route*; the seesaw *In standard terms*), its hypothesis on the splitting characters written out for the eight characters of the square; `vol(u)` is the Gram determinant `LinearMap.normDet u ^ 2`; 3.9, 3.10 and 5.5 say why the published and qualitative forms do not replace them." The hash would be updated or dropped.

## C02 — The supplier contracts omit the suppliers that the new text consumes

`## Exact supplier contracts` starts at line 1792 and has no `### From Mathlib`. Yet the Conventions now take `LinearMap.normDet`, `LinearMap.normDet_sq`, `LinearMap.normDet_sq_eq_det_gram` and `Matrix.gram` (lines 139–147), and the proof route of 3.12 takes `MeasureTheory.integral_integral_swap` (line 1052). The route of 3.12 also consumes sections of three family roadmaps that "From other roadmaps of the family" (line 1814) does not name:

- WeilRepresentationsOnBanachSpacesOfData §§2.3, 6.6 (c), 6.7, 7.2, 7.3;
- AdelicUnitaryGroupsAndAlgebraicModularForms §§4.2, 4.3 (c), 5.1, 5.2 (c), (d);
- IdelicReciprocityCountsAndCyclotomicClassGroups §§7.1, 7.6.

Two family suppliers were already missing at the merge base: SiegelWeilAndRallisFormulasOnUnitaryGroups §§6.8, 6.9 (cited in 3.6) and IntegralRepresentationsOfGeneralLinearGroups §2.4 (cited in 3.10). A reader who takes the contracts as the list of what this roadmap consumes misses most of the suppliers of Layer 3. The fix is a `### From Mathlib` subsection with the five declarations, and these five roadmaps added to the family subsection.

## N01 — The new "Prove the presentation by bases" target in the Conventions sits outside every layer

This sentence (Determinants, lines 142–144) has no *Needs:* line and the progress tools do not reach it. It would fit as a Check of the convention, or as a clause of 4.4, where `Z` and `Z_j` are used.

## Verified sound

| Statement | Instances tried | Roadmap side | Library, source or supplier side | Result |
|---|---|---|---|---|
| Conventions: `vol(u) = det(u*u)`, Gram presentation by bases | `u: ℂ→ℂ²`, `1↦(1,1)`; basis `y=(2)`; `u: ℂ²→ℂ`, `(x,y)↦x`; source `0` | `vol=2`; `Gram(u(y))=8=2·4`; `det diag(1,0)=0`; empty `=1` | `normDet=√2`, `normDet²=2`; Gram of images `0` and `1` (`normDet_sq_eq_det_gram`, needs `FiniteDimensional V` for `normDet_sq`) | agrees; the wrong variant `normDet` (√2) is excluded by `det(u*u)` |
| 3.12 hypothesis: four conditions on eight characters | grid square of 5.3, `U₁=(a,b+1)`, `U₂=(a+1,b)`, ranks `N,N,N±t`; `N=7,t=5`; `N=8,t=5` | `υ₁`-exponents through `A, A′, U₁, U₂`: `4+3, 3+4, 6+1, 6+1`; `4+4, 4+4, 7+1, 6+2` | each sum `= N = n/2`, so all four products `= χ_hχ_vυ₁^{n/2} = γ` with `ν=(χ_hχ_v)⁻¹` (5.3 (b), IRCCCG §7.6 (b)) | consistent; the four conditions hold where 5.8 (a) uses 3.12 |
| 3.12 route, steps 1 and 4 (characters) | `ν₀=b₁/b₂`; both sides at `g₁⊕g₂` | `ν₀(det g₂)·b₁(det g₁g₂)⁻¹ = b₁(det g₁)⁻¹b₂(det g₂)⁻¹`; A′ side `b′₁(det g₁)b′₂(det g₂)γ(det h)⁻¹` | WRBSD §6.7 (a), (c): twist by `μ(det h)μ′(det g)⁻¹`; product kernels share one character on the common space | agrees |
| 3.12 route, step 3 (bound) | `zᵀ` left invertible, `M=0` in §6.6 (c); `y` left invertible | `|θ| ≤ D₁·M_N(w)·ht(g)^B`, uniform in `h` | §6.6 (c) exchanged form: `|θ|·ht(h)^0 ≤ C·M_N·ht(g)^B`; `ht=1/λ ≥ 1` (AUGAMF §4.2), so `ht(g₁⊕g₂) ≤ max ≤ product` | agrees |
| 3.12 route, step 6 (constant) | `α=conj β₁`, `β=β₂`, `F←conj F`, `F′←G` in AUGAMF §5.2 (d) | `r=∫∫β₁(u₁)β₂(u₂)conj ē(u₁⁻¹u₂)/ē(1)`, `ρ=∫F·G` | §5.2 (d) factor `∫∫conj α·β·conj e(x⁻¹y)/e(1)`; `⟨conj F,G⟩=∫F·G`; `ē` is a cusp kernel (§7.2, condition 1, groups exchanged) | agrees |
| 3.12 route, step 7 (limit) | `ρ≡0`; `ρ≠0` at one index | `J(x_∞)=κρ` | `ρ≡0`: `J(v_{Q_k})=0→0`, any `κ`; else `r(Q_k)` converges at that index; a line in `ℂ^I` is closed | agrees |
| 3.12 route, steps 8–9 (types, equivariance) | `Θ_i(z)`: `e₁→e→e₂`; `Θ′_i(y)`: `e₁→e′→e₂`; `k̃∈K₀` | `Θ_i(kz)=γ(det k̃)⁻¹Θ_i(z)=χ_i(det k)Θ_i(z)` | WRBSD §6.7 (b): factor `a_j(det k̃)⁻¹`, `a₁a₂=γ`; `υ₁(det k̃)=1`, `ν(det k̃)=χ(det k)` (IRCCCG §7.6 (d)) | agrees; square law of 3.11 with constant `κ/c_i` |
| 3.6 *Needs*: FE "a consequence of Hecke's functional equation" | conductor norm `∏q_w²`; `z=1`; `k₀=0` | `|L(1−z)|∏q^{1/2−z}=C(z)|L(z)|∏q^{z−1/2}` | Hecke: `|L(1−z)|=|D_E|^{z−1/2}∏Γ_ℂ(z+μ)/Γ_ℂ(1−z+μ)·∏q^{2z−1}|L(z)|`; `k₀=0`: empty range (SWARFOUG §6.9) | agrees |
| 3.9 remark on ThetaLiftsForDefiniteUnitaryGroups §§6.10–6.12 (main) | recursion to the compact case | `c` unique and nonzero; modulus undetermined | §6.11 unique `c≠0`; §6.12 `c(G)=C·ν^T(𝔟𝔠)·c_T(G)·L^T(ε₀,ν)·c(G₁)`; §6.10 `a′≥2`, only uniqueness | agrees |
| 3.9, 3.10 remarks on NOTLAEI §4.2 (a) | `(I_m,I_m)` in 3.10 | `b=0`, `l=0`, `d=e=m/2`, `s₀=e≥1`; `|c|²=C/L_*(…,α⁻¹υ₁^{b+d},d)` | §4.2 (a): `|γ|²=C/L_*(…,α⁻¹υ₁^e,e)`; side of the trivial group is `1` | agrees |
| 5.5 origin (seeded sample) | thresholds of (a) | `ρ^{3n+2}≤|𝔟|_τ`, `β^{20A(f+1)}≤ρ`, `β≥M·C_cusp², 2000(n+L+1)⁶, f`; `β` controls `ω` and pairing | 5.5 (a): the same five inequalities; `‖ω_τ‖²≤β`, `vol≤β^γ·|pairing|` | agrees |
| 3.12 *In standard terms* | seesaw pairs `(U(U₁)×U(U₂)⊂U(W), U(A)⊂U(A)×U(A))` | the swap of steps 5–6: `∫_{[A]}Lf₁·Lf₂=∫_{[U₁×U₂]}f₁f₂·I` | MetaplecticAutomorphicForms §6.15 (main): global see-saw under absolute integrability | agrees; no dependency created |
| 3.11 Check (seeded sample; target of step 9) | `R=𝔽₃`, `n=2`, `a=b=1`, `χ=1` | partner must take `1` and `0` at `(0,1)` | `1⁻¹`, `diag(2,1)⁻¹=diag(2,1)`: last rows `(0,1)`, first columns `(1,0)ᵀ`, `(2,0)ᵀ` | true |
| Theorem C (6.3), headline | conclusion of 3.12 at merge base and head | `∑Ψ′Θ′_i=(κ/c_i)∑ΨΘ_i`, `|c_i|²=C·L_*` | the same words at `c5393aa`; 4.3 (a), 5.8 (a) use only this conclusion | unchanged; not statable at the pins (docstring) |

- Folder against the merge base: `README.md` only, 174 lines (152 insertions, 22 deletions); no heading, layer, lettered statement or Lean declaration removed or added; 6 layers kept. No file outside the pull request's own ShortGRH folders changed.
- Previous review (r10, of pull request #3415): no findings, corrections or notes to account for.
- Library declarations opened at the pin: `LinearMap.normDet`, `LinearMap.normDet_sq`, `LinearMap.normDet_sq_eq_det_gram` (Analysis/InnerProductSpace/NormDet.lean), `Matrix.gram` (Analysis/InnerProductSpace/GramMatrix.lean), `MeasureTheory.integral_integral_swap` (MeasureTheory/Integral/Prod.lean, `[SFinite μ] [SFinite ν]`).
- Cross-roadmap citations resolved at this head or on main (31): WRBSD §§2.3 (a), (b), 6.4, 6.6 (c), 6.7 (a), (b), (c), 7.2 (1), (4), 7.3 (a), (c), 7.4; AUGAMF §§4.2, 4.3 (c), 5.1, 5.2 (c), (d); IRCCCG §§7.1 (a), 7.6 (b), (d); SWARFOUG §6.9; NOTLAEI §§4.2 (a), 4.3 (a); ThetaLiftsForDefiniteUnitaryGroups §§6.10, 6.11, 6.12; MetaplecticAutomorphicForms §6.15; GeometryOfNumbersAndQuadraticArithmetic Layer 0 (no ownership of the Gram presentation).
- Internal references checked: 1.2 (c), 3.9, 3.10, 3.11, 4.2, 4.3 (a), 5.3 (a), (b), 5.5 (a), 5.8 (a).
- Source locators checked: Gan, Qiu and Takeda (2014), Theorem 7.3 (GanQiuTakeda2014 line 1693: the first term identity, `m + m′ = 2d(n)`), as cited in 3.9 and 3.10.
- Automatic checks: all passed. Dependency check: `depcheck: 50 roadmaps, 238 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so there is no signature to compare and no padding probe.

Overlap check: read NormsOfThetaLiftsAndExchangeIdentities, ThetaLiftChainsAndTheSeesawIdentity, WeilRepresentationsOnBanachSpacesOfData, SiegelWeilAndRallisFormulasOnUnitaryGroups (main), ThetaLiftsForDefiniteUnitaryGroups (main, changed by an open pull request), SeesawForThetaChains (open). The change touches four shared objects:

- the seesaw identity: owner MetaplecticAutomorphicForms §6.15, named only under *In standard terms*;
- the proportionality of periods: owner WRBSD §7.4;
- the complementary-space identity: ThetaLiftsForDefiniteUnitaryGroups §6.11 owns its form, and 3.9 is this roadmap's variant, as on main;
- the Gram determinant: Mathlib `LinearMap.normDet`, cited.

Nothing else is shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 8 passages compared (the Determinants paragraph, the 3.12 proof route, its *In standard terms*, its origin, the 3.9 and 3.10 remarks, the 3.6 *Needs* sentence, the 5.5 origin) with 3 texts (GanQiuTakeda2014 §7.2, ShortProof README, the Mathlib `NormDet.lean` docstring). The longest shared run is 5 words, "the determinant of the Gram matrix", which the mathematics forces. Largest share: ShortProof, 52 of about 73 source citations. The arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: Theorem C is the lower bound in the route of [ShortProof] (grh-lean, proof credited to Alpöge, 2026) to the Riemann hypothesis for Dirichlet L-functions. Layers 2 and 3 build on the Rallis inner product formula (Rallis 1984), the regularised Siegel–Weil formula (Kudla and Rallis 1994; Ichino 2004; Gan, Qiu and Takeda 2014) and Kudla's seesaw (1984). This rests on the README's Summary and References.

## Not verifiable

- The [ShortProof] declarations `New.Space.height_sum_le` (`Lib/Weil/DualPair/KernelDecay.lean`) and `New.Rows.inf_le_firstMinimum_sum`, newly named in the *Needs* of 3.12: the cached text of [ShortProof] is its repository README only.
- Kudla (1984) and Ichino (2004), named in the origin of 3.12 without locators (unchanged citations): not in the sources cache.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof] (README References), an unpublished 2026 formal Lean proof (grh-lean, commit 72fead1). It accounts for 52 of about 73 source citations, and the new proof route of 3.12 is this roadmap's own derivation, with no refereed source.
