# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 669 changed lines since `30bd232`. I checked every added or changed passage against the supplier sections it cites, on main and at the head of #3027, which also revises several of them: the new Layer 10, the **In standard terms** paragraphs, the opening, the Conventions, and the edits to 5.1, 7.3, 9.1 and 9.2. I also compared the merge-base README with the head layer by layer. Every comparison statement holds on the instances I computed: the trace-form criterion, the Chebotarev construction of 10.2 (c), Weil–Deligne conventions and labelled weights, the Langlands-quotient computation of 10.5 (c), the cocycle/class sandwich of 10.7 and the profinite-ring criterion of 10.8. No layer or item of the merge-base README is removed, and no route section depends on Layer 10. Accepted, with three small corrections and no format notes, none of them blocking. The opening claims compatibility above `ℓ` beyond what 10.5 (a) states. The `Suggested.lean` docstring does not name the new standard-terms readings as unstatable. The description does not name the five new supplier roadmaps. Two points are left for the human reviewers: the scope of the route's main source, and the fact that that source was not read.

## C01 — The opening states local–global compatibility above `ℓ` for every parameter without monodromy whose constituents are induced from unramified characters; 10.5 (a) states less

A reader takes the opening's second paragraph as a summary of Layer 10. It says the representation is compatible with local Langlands "at those above `ℓ` for parameters without monodromy whose irreducible constituents are induced from characters of unramified extensions" (README lines 17–19). For such parameters, 10.5 (a) (lines 1951–1955) states only that `WD(r_A)^{F-ss}` and `ι∘rec^T(Π_w)` agree on the Weil group of an unramified extension. It gives an isomorphism only when `rec^T(Π_w)` is a sum of characters. The mathematics in the opening is true. BaseChangeAndGaloisRepresentationsForUnitaryGroups §15.1 on main adds the irreducible case. AutomorphicGaloisRepresentationsPartII AG2.6 *Full polarized local–global compatibility at `ℓ`* gives the isomorphism on all of `W_{E_w}`. Either repair works: have the opening say "agrees with the local Langlands correspondence on the Weil group of an unramified extension, isomorphically when the parameter is a sum of characters", or strengthen 10.5 (a) to the isomorphism by AG2.6 applied block by block. The route of 10.5 (a) already shows that each block's parameter is a summand of `rec^T(Π_w)`.

## C02 — The `Suggested.lean` docstring lists the four headlines as not statable, but not the standard-terms readings that the opening now gives them

The opening now pairs headlines (1)–(3) with readings in standard terms (10.4, 10.5, 10.6). The module docstring explains why 7.3, 8.2/8.4, 5.9 and 9.1 cannot be stated, but says nothing about these readings. They cannot be stated at the pins either. The pinned Mathlib and Tau Ceti have no automorphic representations of unitary groups, no weak base change to `GL_n`, and no Weil–Deligne representation or `D_pst` of a `p`-adic representation: searching both sources for Weil–Deligne, automorphic-representation and crystalline carriers finds nothing. One sentence in the docstring would record this.

## C03 — The description does not say which supplier roadmaps this roadmap gains

The merge-base README cites none of AutomorphicGaloisRepresentationsPartII, SmoothRepresentationsOfLocalGroups, AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors and SelmerIwasawaCohomology. Layer 10 and its **In standard terms** paragraphs now cite all five, alongside the heavier use of EndoscopicTransferAndUnitaryTraceComparison and PotentialAutomorphyInfrastructurePartII. All of them are on main, and the dependency check is clean. The description says only that each comparison rests on "the general roadmaps that own the standard object". One line under "What changes" would tell its readers. For example: "GaloisRepresentationsOfUnitaryEigenforms Layer 10 adds AutomorphicGaloisRepresentationsPartII, SmoothRepresentationsOfLocalGroups, AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors and SelmerIwasawaCohomology as suppliers."

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Conventions "semisimple"; 10.1 (a)–(c) | trivial rank `n`, char 0; `ℤ` by `[[1,m],[0,1]]` over `ℚ`; trivial rank `p`, char `p`; `n = 0` | `tr(1)=n≠0`: non-degenerate, semisimple; unipotent: `tr(N·N)=tr(N)=0`, degenerate, not semisimple; rank `p`: `tr(1)=p=0`, degenerate yet semisimple | holds; (c) is a true non-example |
| 10.2 (a), (b) vs AG2.0 `IsAttached` (line 604) | AG's `ι` equals this roadmap's `ι⁻¹` | AG: `ι_AG det(X−r(Frob))=P_v(π_v)` off a finite set ⇒ `det(X−r(s))=ι(P_w)`; conjugates keep char polys, inertia triviality | holds |
| 10.2 (c) | `w_k` split completely in `E(μ_{ℓ^k})`, `q_{w_k}` prime | data at `w_k` lie in `H_k`; `∩H_k=Gal(Ω/E(μ_{ℓ^∞}))`, infinite index, empty interior; `O=V∖H_K` open, misses `w_k`, `k≥K` | holds |
| 10.3 (a) | `N_A=0` vs `N_A≠0` | `r=exp(t_ℓN)` on open part of `I_A`: infinite unipotent image iff `N≠0`; `r(s)`, `ρ_A(s)` agree on `ker N^{k+1}/ker N^k` | holds |
| 10.3 (b) Weil pair vs CRKM 7.4, PadicHodgeTheory §5.3 | `s` geometric Frobenius, `q_w=ℓ^f` | `α(s)=−f`, Weil pair `(s,f)`, `r_D(s)=s̄φ^f`; §5.3 Check `ℚ_p(1)`: arithmetic `↦p`, geometric `↦p⁻¹`, as `ℓ≠p` | consistent |
| 10.3 (b) labels vs CRKM 7.3 (b), (c) | jump at `γ=g`, label `τ=g⁻¹|_K` | CRKM: jump `u` = HT weight `−u` (cyclotomic `+1`) = weight `u` (cyclotomic `−1`) at `g⁻¹|_K` | consistent |
| 1.1 In standard terms; 10.4 (c) weights | `n=2`, `λ_v=(λ₁,λ₂)`; `n=1` | `a=−w₀λ` at `Φ_v`: `{1−λ₂, −λ₁}={i−1−λ_i}`; other: `{λ₁+1, λ₂}`; §16.1 gives `{i−1−λ_{τ,i}}`; `n=1`: `−κ_v` = 6.4 (e) `−n_τ` | consistent |
| 10.4 (b): `P_w(BC(Π)_w;X)=P_w` | split `w∤ℓ`, Satake `α_i` | `t_j=q^{j(n−j)/2}e_j(α)` ⇒ `H_{q,n}(t)=Π(X−q^{(n−1)/2}α_i)`, AG2.0 specialization identical | holds |
| 10.4 route: `[E⁺:ℚ]≥2` for §16.1, §6.29 | `E ⊇ ℚ(ζ_5040)` | `φ(5040)=8·6·4·6=1152`, so `[E⁺:ℚ]≥576` | holds |
| 10.5 (c) hypothesis | `GL_2` Steinberg; trivial rep; `n=1` tame `χ` | St: `ξ=(|·|,|·|⁻¹)`, `θ=(1,|·|⁻¹)`, `|θ(ϖ)|=(1,q)` increasing, excluded; trivial: `rec^T=1⊕|·|⁻¹`, `N=0`; `n=1`: `χ` | holds; hypothesis needed |
| 10.5 (c) normalisation vs IRGL §6.1 | `ξ_θδ_B^{−1/2}` | `Πθ_i|t_i|^{n−1−i}·Π|t_i|^{i−(n−1)/2}=Πθ_i|t_i|^{(n−1)/2}`, IRGL's normalised principal series; `U_t=e_{I₁}ρ(t)=e_{N(𝒪)}ρ(t)` | consistent |
| 10.5 (a) blocks vs §16.1, §15.1 | block `(i,j)` | `s_ij+(1−n_i)/2=(d_i−1)/2−j+(1−n)/2`: block parameter is a summand of `rec^T(Π_w)` | holds |
| Opening (lines 17–19) vs 10.5 (a) | `rec^T` = induced irreducible ⊕ character | 10.5 (a): agreement on `W` of unramified extension only; opening says "compatible"; §15.1 irreducible case, AG2.6 full | C01 |
| 10.5 (b) | `s∈I_A`; `w∤ℓ`, `s` any in `W_A` | inertia agreement gives equal char polys, Cayley–Hamilton; off `ℓ` char poly of `r(s)` = of `ρ_A(s)` = of `ρ_A^{F-ss}(s)` | holds |
| 10.5 (d) vs IRGL §6.6 (d) | `c` split, roots `x_{ψ_j}` distinct from `x_{χ_l}` | label = product of `χ∘det` on `GL_1`s and `GL_{t_l}`s, distinct characters, so §6.6 (d) applies, then (c) | holds |
| 10.6 (a) | matched split `w`; step-unramified `w` | matched ⇒ splits completely, `E′_u=E_w`, `Π′_u≅Π_w` unramified, Hecke poly `P`; inertia in `Gal` of prime order ≠ whole ⇒ trivial | holds |
| 10.6 (b) vs PAI-II §3.5 (1) | inert unramified `u` | §3.5 (1): vector fixed by some hyperspecial subgroup, not `K_u`; open stabiliser contains `Π_{u∉S}K_u`, `S` finite ⇒ `Z` finite | holds |
| 10.7 (a)–(c) | `T=∅`; `B=0`; coboundaries | class 0 unramified, so `B¹⊆Z¹_ℒ`; kernel of `c↦[c]` is `B¹≅Bⁿ/(Bⁿ)^G`; `len H¹_ℒ ≤ len Sel − len B¹` | holds |
| 10.7 (b) vs SelmerIwasawaCohomology §2.9 | `Σ=S∪T∪{ℓ,∞}` | §2.9: `Σ` must contain ramified primes; `ρ` unramified off `S`; conditions unramified off `Σ` | consistent |
| 10.7 (d); 9.3 In standard terms | `a` a unit; LES of `0→B[a]→B→B→0` | unit: both sides 0, kernel `(Bⁿ)^G/a(Bⁿ)^G=0`; `δ(x)` values `(g−1)y` vanish on inertia, obey relations | holds |
| 10.8; 5.1 sentence | `ℤ_p`, `ℤ`, `ℚ`, `𝔽_p⟦t⟧`, zero ring | `ℤ_p`: both; `ℤ`: `ℤ→Ẑ` not onto, no; `ℚ`: every `L` works, no; `𝔽_p⟦t⟧`: `R/pR=R` infinite, no; `0`: yes | holds both ways |
| 9.1 added freeness remark | `M` free over `O[Δ]`, basis `e_k` | `Ψ`= coefficient of 1: `Σ_g g⁻¹Ψg(h e_k)=h e_k`, identity | holds |
| 9.1 vs PAI-II §4.1 | datum of level `N` | `Nv≡1 mod l^N`, `v` split ⇒ `q_ṽ=Nv`, `ℓ^N | q_ṽ−1`; one `ṽ` per `v` ⇒ none equal or conjugate | holds |
| 6.4 In standard terms vs AG2.0 `r_{l,ι}(χ)` | `(θ,n)`, `a_τ=−n_τ` | AG: `HT_τ={a_{ιτ}}={−n_σ}`; `r(Frob_geom)=ι(θ(ϖ_w))` with geometric `Art` | consistent |
| 1.3, 1.4 In standard terms | finite type | off `ℓ`: finite inertia image ⟺ `N=0`; above: pcris ⟺ de Rham and `N=0` (PadicHodgeTheory §5.3) | holds |
| Headline (1) 7.3 + 10.4 | `n=1`; split, inert, above `ℓ` | `n=1`: `r=r(χ)`, `χ(x)=Π(x/x̄)`, matches 1.6 (c); inert `K_w` hyperspecial since `E/E⁺` unramified | holds |
| Headline (2) 8.2/8.4 + 10.5 | as rows above | 8.2 character `Πξ_i(t_i)|t_i|^{n−1−i}` = IRGL `ξ_θ` with `θ=ξ` | consistent |
| Headline (3) 5.9 + 10.6 | cuspidal vs isobaric `BC` | 10.6 (b) needs cuspidal cyclic BC; 5.9 needs none | consistent |
| Headline (4) 9.1 | unchanged statement | reading in standard terms added only | consistent |
| Sample 5.1, 7.3, 9.1, 9.3, 10.6, 10.8 | changed text | see rows above; 10.6 *Origin* gives no locator ("as in 5.9") | holds |

- Record: the merge-base README (`30bd232`) has 9 layers; the head keeps all 9 ids and titles and adds Layer 10. The 23 deleted lines are rewrapped or replaced sentences; no statement is weakened.
- Supplier sections opened on main: AutomorphicGaloisRepresentationsPartII lines 529, 570, 604, 1607, 1642, 1797, 2019, 2234; BaseChangeAndGaloisRepresentationsForUnitaryGroups §§14.1, 15.1, 16.1 (lines 720, 847, 976); EndoscopicTransferAndUnitaryTraceComparison §§6.24, 6.29 (lines 2470, 2561); PotentialAutomorphyInfrastructurePartII §§3.4–3.6, 4.1; SmoothRepresentationsOfLocalGroups §§SR.2.2, SR.3.3 (the Harish-Chandra hypothesis is owned there, line 2524); PadicHodgeTheory §5.3; ArithmeticGaloisRepresentations §§2.1, 2.4; SelmerIwasawaCohomology §2.9.
- Sections opened in this pull request: CrystallineRepresentationsAndKisinModules §§7.2–7.4; IntegralRepresentationsOfGeneralLinearGroups §§6.1, 6.6; the headings of CohomologyOfFunctorsOnTestRings Layer 8 and AbelianSchemesWithThetaStructuresAndTheirCohomology Layer 10.
- Cross-roadmap citations of the changed text: about 45 ids, all resolved on main. The ids in roadmaps that #3027 also revises (BaseChange §§14.1–16.1, EndoscopicTransfer §§4.9, 6.24, 6.29, 10.26, 10.30, AutomorphicSpectralTheory §§4.14a, 7.0b, AL.R.4, SR.2.2, SR.3.3, AutomorphicFormsOnReductiveGroups §7.5) are all kept at #3027's head.
- Library: `TauCeti/RingTheory/Semisimple/Trace/Basic.lean` has `IsSemisimpleModule.nonempty_linearEquiv_of_trace_eq` (equal traces ⇒ isomorphic). That is not 10.1, which has no counterpart at the pins. No Weil–Deligne, automorphic-representation or crystalline carrier exists in either pinned source.
- Automatic checks: all passed. Dependency check output: `depcheck: 45 roadmaps, 396 edges, 0 problem(s)`. This roadmap is on main; all new suppliers are on main.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (2.6 s). The file is unchanged and declares nothing, so there was no `#check @name` pass to run and no one-tactic probe to try.
- Ownership: Layer 10's objects are comparisons of this roadmap's own notions (1.3, 1.5, 5.1, 9.2) with standard ones. This roadmap owns them, and it cites the standard theorems where they are stated.

Overlap check: read CongruencesOfTwistedThetaLifts, BaseChangeAndGaloisRepresentationsForUnitaryGroups (main and #3027), IdelicReciprocityCountsAndCyclotomicClassGroups, CongruenceModulesOfThetaLifts, HeckeIdealsAndTaylorWilesRelations, UniformWildKernelBounds (main and #3292). Shared objects: Galois representations of definite unitary groups, owned by BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 and cited here; the comparison of 9.2's cocycle Selmer modules with Selmer groups, owned here (10.7) and cited by CongruencesOfTwistedThetaLifts and IdelicReciprocityCountsAndCyclotomicClassGroups; Taylor–Wiles data, owned by PotentialAutomorphyInfrastructurePartII §4.1 and by HeckeIdealsAndTaylorWilesRelations in their own forms, and cited, not restated, in 9.1.

Source independence: changed passages only. 14 changed passages were compared with the 9 supplier roadmaps they restate (no shared wording beyond formulas and section titles). No external source passage was compared: the change names external sources only in 10.6's *Origin* (Arthur–Clozel 1989; Labesse 2011, without a locator), and those were not read. The largest share of locators belongs to [ShortProof] (44, one per section), which was not read and which Layer 10 never cites. Arrangement: the one added layer follows this roadmap's own items (1.1–1.5, 7.3, Layer 8, 5.1, 9.2) and the dependency 10.2, 10.3 → 10.4 → 10.5, so it is independent.

Research link: Layer 10 identifies the route's Galois representations, local conditions and Selmer modules with the standard objects of Chenevier–Harris (2013), Barnet-Lamb–Gee–Geraghty–Taylor (2014), Harris–Taylor (2001) and Labesse (2011), from which 6.4, 7.3, 8.2, 8.4 and 5.9 are adapted. This rests on the README's *Origin* lines.

## Not verifiable

- Arthur and Clozel (1989) and Labesse, *Changement de base CM et séries discrètes* (2011), are cited without a locator in the *Origin* of 10.6 ("as in 5.9"). Their texts were not read: the manifest records none, and nothing in the change rests on a passage of them.
- Sample targets 4.1, 4.3, 5.3, 5.4, 5.6, 5.7, 5.8, 5.10 and 7.2 are untouched and unaffected by the change. Their source locators were not checked.
- [ShortProof] (the repository `lsernau/grh-lean` at a fixed commit) was not read.

## Source issues

- none

## For the human reviewers

- Scope: the opening (README line 3, untouched) says the Riemann hypothesis for Dirichlet `L`-functions follows from this argument. The route's main source is [ShortProof], a GitHub repository at a fixed commit (line 2153), not a refereed text. Layer 10 rests on published theory.
- Not tested: [ShortProof], the source with the most locators (44), was not read, so wording and arrangement were not compared with it. Layer 10 cites it nowhere.
