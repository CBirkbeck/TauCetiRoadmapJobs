# Review of DeterminantsOfThetaLiftChains (pull request #3533 at a182f34)
Folder: `TauCetiRoadmap/ShortGRH/DeterminantsOfThetaLiftChains/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 174 changed lines since `c5393aa`. Accepted, with no findings. The folder's text is the same as at the head the previous review read, and the supplier sections it cites were not changed by the commits since; the proof route of 3.12 was recomputed step by step against those sections (characters, bounds, the factorisation of the kernels, the exchange of integrals, the convolution constant, the limit, the equivariance), and the Gram-determinant convention and the remarks added to 3.6, 3.9, 3.10 and 5.5 were checked against Mathlib and the roadmaps they describe. There are two small corrections (the description still does not say what changed in this folder; the supplier contracts omit what the new text consumes) and one format note, none blocking. One fact about the main source is left for the human reviewers.

## C01 — The description does not say what this pull request changes in this roadmap

A reader of the description learns nothing about this folder: neither the table of new citations, nor the list of derivations written out, nor any other paragraph names it. Four changes are worth a line:

- 3.12 now has a *Proof route* that derives it from 3.9 by Fubini's theorem, with the seesaw named under *In standard terms*;
- the hypothesis of 3.12 on the splitting characters, one sentence on `main` ("on each side of the square the two splitting characters multiply to `ν̃_i⁻¹`"), is now four conditions on eight named characters;
- the Conventions present `vol(u)` as the Gram determinant through Mathlib's `LinearMap.normDet`;
- 3.9, 3.10 and 5.5 say why ThetaLiftsForDefiniteUnitaryGroups §§6.10–6.12, and a deep-level statement without explicit thresholds, do not replace them.

A sentence such as this would do: "DeterminantsOfThetaLiftChains: 3.12 is derived from 3.9 by Fubini's theorem (*Proof route*; the seesaw *In standard terms*), its hypothesis on the splitting characters written out for the eight characters of the square; `vol(u)` is the Gram determinant `LinearMap.normDet u ^ 2`; 3.9, 3.10 and 5.5 say why the published and qualitative forms do not replace them." (The commit hash that the previous review found out of date is no longer in the description.)

## C02 — The supplier contracts omit the suppliers that the new text consumes

`## Exact supplier contracts` (from line 1792) has no `### From Mathlib`, although the Conventions now take `LinearMap.normDet`, `LinearMap.normDet_sq`, `LinearMap.normDet_sq_eq_det_gram` and `Matrix.gram` (lines 139–147) and the route of 3.12 takes `MeasureTheory.integral_integral_swap` (line 1052). The route of 3.12 also consumes sections that "From other roadmaps of the family" (line 1814) does not name:

- WeilRepresentationsOnBanachSpacesOfData §§2.3, 6.4, 6.6 (c), 6.7, 7.2, 7.3, 7.4;
- AdelicUnitaryGroupsAndAlgebraicModularForms §§4.2, 4.3 (c), 5.1, 5.2 (c), (d);
- IdelicReciprocityCountsAndCyclotomicClassGroups §§7.1, 7.6.

A reader who takes the contracts as the list of what the roadmap consumes misses most of the suppliers of Layer 3. A `### From Mathlib` subsection with the five declarations, and these three roadmaps in the family subsection, would close it. (Untouched text: SiegelWeilAndRallisFormulasOnUnitaryGroups §§6.8, 6.9, cited in 3.6, and IntegralRepresentationsOfGeneralLinearGroups §2.4, cited in 3.10, were already missing from the contracts on `main`.)

## N01 — The target "Prove the presentation by bases" in the Conventions sits outside every layer

The sentence (Determinants, lines 142–144) is a statement to prove with no *Needs:* line and no layer, so a reader of the layers does not meet it. It would fit as a Check of the convention or as a clause of 4.4, where `Z` and `Z_j` are used.

## Verified sound

| Statement | Instances tried | Roadmap side | Library, source or supplier side | Result |
|---|---|---|---|---|
| Conventions: `vol(u) = det(u*u)`; Gram determinant of `u(y)` is `vol(u)` times that of `y` | `u: ℂ→ℂ²`, `1↦(1,1)`, `y=(3)`; `u: ℂ²→ℂ`, `(x,y)↦x`; source `0` | `vol=2`; `Gram(u(y))=18=2·9`; `det diag(1,0)=0`, Gram of images `(1,0;0,0)` has det `0`; empty det `1` | `normDet_sq`: `↑(normDet²)=det(adjoint∘u)`, needs `FiniteDimensional` source and target; `normDet_sq_eq_det_gram` for an orthonormal basis | agrees; general basis `B`: `det(B*u*uB)=|det B|²·det(u*u)` |
| 3.12 hypothesis: four conditions on eight characters | grid square of 5.3 (b) with corner rank `N₀`, block `t`; `N₀=5, t=5` | `υ₁`-exponents: `a₁a₂`: `5+5`; `a′₁a′₂`: `5+5`; `b₁b′₁`: `8+2`; `b₂b′₂`: `7+3` | all `= N₀+t = n/2`; each product is `(μ⁰_{a+1}μ⁰_{b+1}ϑ^{b+1})·υ₁^{n/2} = γ` | the four conditions hold in the squares where 4.3 and 5.8 use 3.12 |
| 3.12 route, step 1 | ranks through `A`: `u₁+u₂=n`; through `U₁`: `a+a′=n` | condition `ã·υ^{−r}·ã′·υ^{−r′}=ν̃⁻¹` gives `αα′=ν⁻¹υ₁^{n/2}` | IRCCCG §7.6 (b): base change of `υ₁` is `υ²`; §7.1 (a): base change injective; `n=2a′+2t` even | agrees |
| 3.12 route, step 3 (bound) | `M=0` in WRBSD §6.6 (c), transposed case, pair `(W, A)`; left-invertible case, pair `(A′, W)` | `|θ| ≤ D₁·M_N(w)·ht(g)^B`, uniform in `h` | §6.6 (c): `|θ|·ht(h)^M ≤ C·M_N(v)·ht(g)^B`; `ht=1/λ≥1` (AUGAMF §4.2), so `ht(g₁⊕g₂) ≤ max ≤ ht(g₁)ht(g₂)` | agrees |
| 3.12 route, step 4 (kernels of the sum) | columns split with common `b₁`, then twist `b₁=b₂ν₀` on `(U₂,A)`; rows split with common `b′₁`, twist `b′₂=b′₁ν₀` on `(A′,U₂)` | `ν₀(det g₂)·θ^{W,A}_{γ,b₁}=θ_{a₁,b₁}θ_{a₂,b₂}`; `ν₀(det g₂)·θ^{A′,W}_{b′₁,γ}=θ_{b′₁,a′₁}θ_{b′₂,a′₂}` | §6.7 (a): `θ_{aμ,bμ′}(g,h)=μ(det h)μ′(det g)⁻¹θ_{a,b}`: factors `ν₀(det g₂)⁻¹` and `ν₀(det g₂)` on the single kernels | agrees, both sides |
| 3.12 route, steps 5–6 (types, constant) | `(U₁,A)`: `e₁→e`; `(U₂,A)`: `ē₂→ē`; `α=conj β₁`, `β=β₂`, `F←conj F`, `F′←G` in AUGAMF §5.2 (d) | `J=r·ρ`, `r=∫∫β₁β₂·conj ē(u₁⁻¹u₂)/ē(1)`, `ρ=∫F·G=∫_{[U₂]}f₂·Θ_i(z)f₁` | §5.2 (d) factor `∫∫conj α·β·conj e(x⁻¹y)/e(1)`; `⟨conj F,G⟩=∫FG`; `ē` cusp kernel by the exchanged half-edge (WRBSD §7.2 (1)); §7.3 (c) with `y=f₂`, `z=F` | agrees |
| 3.12 route, step 7 (limit) | `ρ≡0`; `ρ≠0` at one index | `J(x_∞)=κ·ρ` for one `κ` | `ρ≡0`: all `J(v_{Q_k})=0`, limit `0`; otherwise `r(Q_k)` converges at that index; a line in a product of copies of `ℂ` is closed | agrees |
| 3.12 route, steps 8–9 | `f₂ = conj` of the difference; `k̃∈K₀` of `A`, `k̃′∈K₀` of `A′` | difference has `∫|D|²=0`; `Θ_i(kz)=γ(det k̃)⁻¹Θ_i(z)`, `Θ′_i(yk′)=γ(det k̃′)⁻¹Θ′_i(y)` | §6.7 (b): `θ[δ_{kz_j}](g,h)=a_j(det k̃)⁻¹θ[δ_{z_j}](g,hk̃)`; first-space law gives `a′_j(det k̃′)⁻¹`; `υ₁(det k̃)=1`, `ν(det k̃)=χ(det k)` (IRCCCG §7.6 (d)) | agrees; square law of 3.11 with constant `κ/c_i` |
| 3.12 route, step 2 against 3.9 (seeded sample) | `(W,V,V′)=(W,A,A′)`, `e=t`, `α=b₁`, `α′=b′₁` | `2q+2≤n≤2μ(τ)+2q`, `neg(W)=neg(A)+neg(A′)`, `n=a+a′`, `a=a′+2t` | hypotheses of 3.9: the same four; conclusion `|c|²=C·L_*(…,ν,e)≠0`, `x` and `C` free of `𝔪`, `ν` | 3.9 applies as cited |
| 3.6 *Needs* (seeded sample): the functional equation "a consequence of Hecke's" | conductor norm `∏q_w²`; `k₀=0` | `|L^S(1−z)|∏q^{1/2−z}=C(z)|L^S(z)|∏q^{z−1/2}` | SWARFOUG §6.9 route: `|L(1−x)|=C(x)|L(x)|∏q^{2x−1}`, `C(x)=|D_E|^{x−1/2}∏Γ_ℂ(x+μ)/Γ_ℂ(1−x+μ)>0` for `x<1+min μ`; `k₀=0`: empty range | agrees |
| 3.9 remark on ThetaLiftsForDefiniteUnitaryGroups §§6.10–6.12 | hypotheses and conclusion of §6.11, §6.12, §6.10 on `main` | `c` unique and nonzero; `2(p+q)+1<a′`; recursion through a constant, `ν^T`, `L^T`, `c_T`, `c(G₁)`; compact case `a′≥2` | §6.11: "unique `c`… `c ≠ 0`", `2(p+q)+1<a′`; §6.12: `c(G)=C·ν^T(𝔟𝔠)·c_T(G)·L^T(ε₀,ν)·c(G₁)`; §6.10: `a′≥2` | agrees |
| 3.9, 3.10 remarks on NormsOfThetaLiftsAndExchangeIdentities §4.2 (a) | `V′=0`: `b=0`, `l=0`, `d=e` | `|c|²=C/L_*(…,α⁻¹υ₁^{b+d},d)` | §4.2 (a): `|γ|²=C/L_*(places of 𝔪, α⁻¹υ₁^e, e)`, method line cites §3.10 | agrees |
| 5.5 origin | thresholds of 5.5 (a) | `ρ^{3n+2}≤|𝔟|_τ`, `ρ≥β^{20A(f+1)}`, `β≥M·C_cusp², 2000(n+L+1)⁶, f` | 5.5 (a): the same inequalities; `‖ω_τ‖²≤β`; `vol≤β^γ·|pairing|` | agrees |
| 3.12 *In standard terms* | seesaw pairs `(U(U₁)×U(U₂)⊂U(W), U(A)⊂U(A)×U(A))` | steps 4–5 are the seesaw identity in this case | MetaplecticAutomorphicForms §6.15 on `main`: iterated theta pairings equal under absolute integrability | agrees; no dependency |
| Theorem C (6.3), headline | conclusion of 3.12 at the merge base and at the head | `∑Ψ′Θ′_i=(κ/c_i)∑ΨΘ_i`, `|c_i|²=C·L_*` | identical words at `c5393aa` | unchanged; not statable at the pins (module docstring) |

- Folder against the merge base: `README.md` only, 152 insertions and 22 deletions; no heading, layer, lettered statement or Lean declaration removed, added or retitled; 6 layers kept. The folder is identical at the head the previous review read; of the files changed since, the cited sections of AdelicUnitaryGroupsAndAlgebraicModularForms (§§4.2, 4.3 (c), 5.1, 5.2), IdelicReciprocityCountsAndCyclotomicClassGroups (§§7.1, 7.6) and NormsOfThetaLiftsAndExchangeIdentities (§§4.2, 4.3) are untouched. No file outside the pull request's own ShortGRH folders changed.
- Previous review's remarks: C01 partly repaired (the out-of-date commit hash is gone; the folder's change is still not described), C02 not repaired, N01 not repaired; none was a finding.
- Library declarations opened at the pin (5): `LinearMap.normDet`, `LinearMap.normDet_sq`, `LinearMap.normDet_sq_eq_det_gram` (Mathlib/Analysis/InnerProductSpace/NormDet.lean), `Matrix.gram` (Mathlib/Analysis/InnerProductSpace/GramMatrix.lean), `MeasureTheory.integral_integral_swap` (Mathlib/MeasureTheory/Integral/Prod.lean).
- Cross-roadmap citations resolved at this head or on `main` (29): WRBSD §§2.3 (a), (b), 6.4, 6.6 (c), 6.7 (a), (b), (c), 7.2 (1), (4), 7.3 (a), (c), 7.4; AUGAMF §§4.2, 4.3 (c), 5.1, 5.2 (c), (d); IRCCCG §§7.1 (a), 7.6 (b), (d); SWARFOUG §6.9; NOTLAEI §4.2 (a); ThetaLiftsForDefiniteUnitaryGroups §§6.10, 6.11, 6.12; MetaplecticAutomorphicForms §6.15. Internal references checked: 3.9, 3.11, 5.3 (b), 5.5 (a).
- Source locators checked (1): Gan, Qiu and Takeda (2014), Theorem 7.3 (GanQiuTakeda2014 line 1693: the first term identity for complementary dimensions `m + m′ = 2d(n)`), as cited in the origins of 3.9 and 3.10.
- Seeded sample: 3.6, 3.9 and 3.12 fall in the changed passages and are in the table; the other sampled sections are untouched and unaffected.
- Automatic checks: all passed. Dependency check: `depcheck: 51 roadmaps, 245 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, no output. The file declares nothing (every headline is named in the docstring as not statable, for lack of the automorphic and theta carriers), so there is no signature to compare and no one-tactic probe to run.

Overlap check: read NormsOfThetaLiftsAndExchangeIdentities, ThetaLiftChainsAndTheSeesawIdentity, WeilRepresentationsOnBanachSpacesOfData, SiegelWeilAndRallisFormulasOnUnitaryGroups (this pull request), ThetaLiftsForDefiniteUnitaryGroups and MetaplecticAutomorphicForms (main). Shared objects touched by the change: the seesaw identity, owner MetaplecticAutomorphicForms §6.15, named only under *In standard terms*; the proportionality of periods, owner WRBSD §7.4; the complementary-space identity, whose published form ThetaLiftsForDefiniteUnitaryGroups §6.11 owns, 3.9 being this roadmap's variant as on `main`; the Gram determinant, Mathlib `LinearMap.normDet`, cited. Nothing else shared; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only. 8 passages compared (the Determinants paragraph, the proof route of 3.12, its *In standard terms*, its origin, the remarks of 3.9 and 3.10, the *Needs* sentence of 3.6, the origin of 5.5) with 3 texts (GanQiuTakeda2014 §7.2, the ShortProof repository README, the docstrings of Mathlib's `NormDet.lean`); none shared beyond "the determinant of the Gram matrix", which the mathematics forces. Largest share: ShortProof, 54 of about 75 source citations. The arrangement was not compared: the change adds, removes or reorders no layer.

Research link: Theorem C is the lower bound in the route of [ShortProof] (grh-lean, proof credited to Alpöge, 2026) to the Riemann hypothesis for Dirichlet L-functions; Layers 2 and 3 build on the Rallis inner product formula (Rallis 1984), the regularised Siegel–Weil formula (Kudla and Rallis 1994; Ichino 2004; Gan, Qiu and Takeda 2014) and Kudla's seesaw (1984). Rests on the README's Summary and References.

## Not verifiable

- The [ShortProof] declarations `New.Space.height_sum_le` and `New.Rows.inf_le_firstMinimum_sum`, newly named in the *Needs* of 3.12: the text of [ShortProof] held here is its repository README only. The inequality they are cited for was checked directly (table, step 3).
- Kudla (1984), Kudla and Rallis (1994) and Ichino (2004), named in the origin of 3.12 without locators: not among the texts held.

## Source issues

- none

## For the human reviewers

- Scope: the roadmap's main source is [ShortProof] (README References), an unpublished 2026 formal Lean proof (grh-lean, commit 72fead1), with 54 of about 75 source citations; the new proof route of 3.12 is the roadmap's own derivation, with no refereed source.
