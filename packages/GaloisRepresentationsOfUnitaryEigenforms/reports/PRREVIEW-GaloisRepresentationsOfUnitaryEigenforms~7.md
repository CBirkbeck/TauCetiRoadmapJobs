# Review of GaloisRepresentationsOfUnitaryEigenforms (pull request #3298 at 7660caf)
Folder: `TauCetiRoadmap/ShortGRH/GaloisRepresentationsOfUnitaryEigenforms/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 669 changed lines since `30bd232`. The folder is unchanged since the previous review, which had no findings, so I re-derived every added or changed statement against the definitions it compares (1.1–1.6, 2.1, 5.1, 9.1–9.3) and against the supplier sections it cites, on main and in this pull request: Layer 10, the **In standard terms** paragraphs, the opening, the Conventions and the edits to 5.1, 7.3, 9.1 and 9.2. Each comparison holds on the instances I computed, no layer or item of the merge-base README is removed, and the four sibling READMEs that changed since the previous review still define every section cited here. Accepted, with three small corrections and no format notes, none blocking; the three are those of the previous review, which this head does not address. Two points are left for the human reviewers: the route's main source is an unrefereed repository, and it was not read.

## C01 — The opening states compatibility with local Langlands above `ℓ` for a class of parameters for which 10.5 (a) gives less than an isomorphism

A reader takes the opening's second paragraph as a summary of Layer 10. It says the representation is "compatible with the local Langlands correspondence … at those above `ℓ` for parameters without monodromy whose irreducible constituents are induced from characters of unramified extensions" (README lines 17–19). For that class, 10.5 (a) states that `WD(r_A)^{F-ss}` and `ι∘rec^T(Π_w)` agree on the Weil group of an unramified extension of `E_w`, and are isomorphic only when `rec^T(Π_w)` is a sum of characters; this is what BaseChangeAndGaloisRepresentationsForUnitaryGroups §15.1 on main supplies (isomorphism for a sum of characters or an irreducible parameter, agreement on `W_{E_{w,N₀}}` otherwise).

The smallest repair is in the opening: "…and at those above `ℓ`, for such parameters, agrees with it on the Weil group of an unramified extension, isomorphically when the parameter is a sum of characters". Strengthening 10.5 (a) instead through AutomorphicGaloisRepresentationsPartII AG2.6 (Full polarized local–global compatibility at `ℓ`) would import that target's hypothesis `ExtremelyRegularIrreducibility n` for `n ≥ 2`, which 10.5 does not now carry.

## C02 — The `Suggested.lean` docstring does not say that the standard-terms readings of the headlines are not statable either

The opening now pairs headlines (1)–(3) with readings in standard terms (10.4, 10.5, 10.6). The module docstring explains why 7.3, 8.2/8.4, 5.9 and 9.1 cannot be stated and is silent on these readings. They are not statable at the pins: neither pinned source has a Weil–Deligne representation of a `p`-adic representation, automorphic representations of unitary groups, or weak base change to `GL_n` (a search of both for Weil–Deligne carriers finds nothing). One sentence in the docstring would record it.

## C03 — The description does not name the supplier roadmaps this roadmap gains

The merge-base README cites none of AutomorphicGaloisRepresentationsPartII, SmoothRepresentationsOfLocalGroups, AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors and SelmerIwasawaCohomology (0 occurrences each at `30bd232`; 19, 6, 7, 5 and 4 at this head). The description lists new suppliers for several sibling roadmaps but for this one says only that each comparison rests on "the general roadmaps that own the standard object". A line under "What changes" would tell its readers, for example: "GaloisRepresentationsOfUnitaryEigenforms Layer 10 adds AutomorphicGaloisRepresentationsPartII, SmoothRepresentationsOfLocalGroups, AutomorphicSpectralTheory, AutomorphicLFunctionsAndLocalFactors and SelmerIwasawaCohomology as suppliers, all on main."

## Verified sound

Previous review (at `6ebb936`): no findings. Its three small corrections are not repaired (the folder has no change since that head) and are restated above as C01–C03 after re-checking each.

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Conventions "semisimple"; 10.1 (a)–(c) | `n = 0`; trivial rank `p` in char `p`; unipotent `ℤ → GL_2(ℚ)` | `n=0`: `A=0`, both hold; rank `p`: `tr(1)=p=0` degenerate yet semisimple; unipotent: `tr(N·a)=0`, degenerate, not semisimple | holds; (c) a true non-example |
| 10.2 (a) vs 1.2, 1.5 | `X` = all data off a finite exceptional set | 1.2 with `O = V`: `X` contains every datum at all but finitely many `w`; bound by `η` is `0 ≤ η` | holds |
| 10.2 (b) | `r` attached (1.5), `r₀` attached almost everywhere | 1.6 (b): equal characteristic polynomials; both trace-nondegenerate (10.1 (b)); 2.1 (b): conjugate | holds |
| 10.2 (c); 1.2 "converse fails" | `w_k` split completely in `E(μ_{ℓ^k})` | `D_A` trivial in `Gal(E(μ_{ℓ^k})/E)`, so `s ∈ H_k`; `O = V∖H_K` nonempty open; only `w_1..w_{K−1}` excepted, finite | holds |
| 10.3 (a) | `N_A = 0`, `N_A ≠ 0` | `r(I_A) = ρ_A(I_A)` finite iff `N=0`; `r(s)`, `ρ_A(s)` equal on `ker N^{k+1}/ker N^k`, same characteristic polynomial | holds |
| 10.3 (b) Weil pairs, recipe | `s` geometric Frobenius, `q_w = ℓ^f` | CrystallineRepresentationsAndKisinModules §7.4: pair `(s,m)` iff `α(s) = −m ≤ 0`; `r_D(s) = s̄φ^f`; PadicHodgeTheory §5.3: `r_D(w)=w̄φ^{−α(w)}` | consistent |
| 10.3 (b) labels; 1.3 In standard terms | jump at coefficient embedding `g` | §7.3 (b): jumps at `γ` = negative of `HT_τ`, `τ=γ⁻¹|_K`, cyclotomic `+1`; so weights in the `−1` convention at `g⁻¹|_K` | consistent |
| 1.3 "asks nothing at other `s`" | `s ∉ D_A`; `s` with no Weil pair | the definition quantifies over `k` with `(j(s),k)` a Weil pair: empty, every `P` kills | holds |
| 1.1 In standard terms; 10.4 (c) weights | general `n`; `n = 1` | `a=−w₀λ`: `{−λ_{n+1−i}+n−i}={j−1−λ_j}`; other: `{λ_i+n−i}`; §16.1 `{i−1−λ_{τ,i}}`; `n=1`: `−κ_v`, `κ_v` | equal to `J_κ` |
| 10.4 (a) weight of `Π` | `ρ(z)=ρ_κ(z̄)` (AdelicUnitaryGroupsAndAlgebraicModularForms §6.1), `π_∞ ≅ V^∨` | dual of dual: highest weight `λ_v` at `Φ_v`; `n=1`: `ρ(z)=Φ_v(z)^{−κ}`, `θ` of type `κ_v` at `Φ_v` as in 1.6 (c) | consistent |
| 6.4 In standard terms vs AG2.0 | `θ(x)=Πσ(x)^{−m(σ)}` on `E^×` | `χ_∞(x)=Πσ(x)^{m(σ)}=Πτ(x)^{−a_τ}`: `a=−m`; `HT_τ={a_{ιτ}}={−n_σ}`; `HT(ε_ℓ)=−1` | consistent |
| 10.4 (b), route | `[E⁺:ℚ] ≥ 2`; places of prime norm | `φ(5040)=1152`, `[E⁺:ℚ] ≥ 576`; a prime-norm place is split in `E/E⁺` (inert has even degree; none ramified) | holds |
| 10.5 (a) blocks vs §15.1, §16.1 | block `(i,j)` | `s_ij+(1−n_i)/2=(d_i−1)/2−j+(1−n)/2`: block parameter a summand of `rec^T(Π_w)`; §15.1 gives agreement on `W_{E_{w,N₀}}` | holds |
| 10.5 (c) hypothesis and conclusion | `GL_2`: trivial; Steinberg | trivial: `ξ=1`, `θ=(|·|⁻¹,1)`, `(q,1)` non-increasing, `rec^T=1⊕|·|⁻¹`, `N=0` ✓; Steinberg: `θ=(1,|·|⁻¹)`, `(1,q)` increasing, excluded | holds; hypothesis needed |
| 10.5 (c) normalisation vs IntegralRepresentationsOfGeneralLinearGroups §6.1 | `ξ_θδ_B^{−1/2}` | `|t_i|^{n−1−i−(n−1−2i)/2}=|t_i|^{(n−1)/2}`; `T⁺`: `|t_0| ≤ … ≤ |t_{n−1}|` contracts upper `N` | consistent |
| Opening lines 17–19 vs 10.5 (a) | parameter = irreducible induced ⊕ character | 10.5 (a): agreement on `W` of an unramified extension only | C01 |
| 10.6 (a) | matched split `w`; step-unramified `w`, `u` split or not over `E′⁺` | matched: `E′_u=E_w`, `Π′_u ≅ Π_w`; inertia ≠ whole group of prime order ⇒ trivial; split `u`: unramified base change; else hypothesis | holds |
| 10.6 (b) vs PotentialAutomorphyInfrastructurePartII §3.5 (1) | cuspidal cyclic base change | §3.5 (1): "a hyperspecial" subgroup at inert `v`, not `K_u`; open stabiliser ⇒ `Z` finite | holds |
| 10.7 (a)–(c) vs 9.2 | `T=∅`; coboundaries | Selmer module = locally constant cocycles; class unramified and trivial inertia action ⇒ `c|_{I_A}=0`; kernel `B¹ ≅ Bⁿ/(Bⁿ)^G` | holds |
| 10.7 (d); 9.3 In standard terms | `a` a unit; `a·c=(g−1)y` | `c−(g−1)y′` valued in `Bⁿ[a]`, zero on inertia, obeys `L`; kernel `(Bⁿ)^G/a(Bⁿ)^G`; unit: `0=0` | holds |
| 10.8; 5.1 sentence | `ℤ_p`, finite ring, zero ring, `𝔽_p⟦t⟧`, `ℤ` | `ℤ_p`, finite (`M=|R|` kills `R`), `0`: yes both ways; `𝔽_p⟦t⟧`: `R/pR=R` infinite, no; `ℤ`: `ℤ→Ẑ` not onto, no | holds both ways |
| 9.1 freeness remark | `M` free over `O[Δ]` | `Σ_g g⁻¹Ψg(he_k)`: only `g=h⁻¹` survives, gives `he_k` | holds |
| 9.1 vs §4.1 Taylor–Wiles data | level `N` | `Nv ≡ 1 mod ℓ^N`, `v` split, one `ṽ` per `v`: `ℓ^N | q_ṽ−1`, none equal or conjugate | holds |
| Headline (1) 7.3 + 10.4 | `n=1`; split, inert, above `ℓ` | as rows above; inert `K_w` hyperspecial, `E/E⁺` unramified | consistent |
| Headline (2) 8.2/8.4 + 10.5 | 8.2 characters `ξ_i` | `rec^T(Π_w) ≅ ⊕ξ_i∘Art⁻¹`, polynomial at `Art_A(x)` is `Π(X−ι(ξ_i(x)))` | consistent |
| Headline (3) 5.9 + 10.6 | cuspidal cyclic base change | 10.6 (b) off finite `Z`; 5.9 itself unchanged | consistent |
| Headline (4) 9.1 | statement unchanged | reading in standard terms added only | consistent |
| Sample: 1.1, 1.4, 6.4, 8.4, 9.3, 10.1, 10.6, 10.8 | changed text only | rows above; 1.4: `P′P=1` makes `P` injective, `r∘φ ↪ r′` | holds |

- Record: the merge-base README has 9 layers; the head keeps all 9 ids and titles and adds Layer 10. The 23 deleted lines are sentences replaced or rewrapped (opening, the "semisimple" row, 5.1, 6.4, 7.3, 9.1, 9.2); no statement is removed or weakened.
- Supplier sections opened on main: AutomorphicGaloisRepresentationsPartII lines 529, 570, 604, 1607, 1642, 1797, 2019, 2234; BaseChangeAndGaloisRepresentationsForUnitaryGroups §§14.1, 15.1, 16.1 (lines 720, 847, 976); EndoscopicTransferAndUnitaryTraceComparison §§6.24, 6.29 (lines 2470, 2561), headings of §§4.9, 10.26, 10.30; PotentialAutomorphyInfrastructurePartII §§3.5, 3.6, 4.1 (lines 536, 556, 763); PadicHodgeTheory §5.3 (line 923); SelmerIwasawaCohomology §2.9 (line 456); headings of SmoothRepresentationsOfLocalGroups §§SR.2.2, SR.3.3, AutomorphicSpectralTheory §§4.14a, 7.0b, AutomorphicLFunctionsAndLocalFactors §AL.R.4, ArithmeticGaloisRepresentations §§2.1, 2.4, 5.1, AutomorphicFormsOnReductiveGroups §7.5.
- Sections opened in this pull request: CrystallineRepresentationsAndKisinModules §§7.2–7.4; IntegralRepresentationsOfGeneralLinearGroups §§6.1, 6.6; AdelicUnitaryGroupsAndAlgebraicModularForms §6.1; the headings of CohomologyOfFunctorsOnTestRings Layer 8, AbelianSchemesWithThetaStructuresAndTheirCohomology §9.8 and Layer 10, AdelicUnitaryGroupsAndAlgebraicModularForms §§1.4, 2.1, 3.1, 3.9. Of the four sibling READMEs changed since `6ebb936`, the two cited here keep every cited heading.
- Cross-roadmap citations: none unresolved on main or at the open heads; no id cited here is dropped by an open pull request.
- Library: Tau Ceti at the pin has `NumberField.Chebotarev.hasDirichletDensity_frobeniusPrimeSet`; the existence form named in 1.2 is absent at the pin, as the README's section on the library says. No Weil–Deligne carrier in either pinned source.
- Automatic checks: all passed. Dependency check: `depcheck: 43 roadmaps, 372 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the family's folders.
- Elaboration: `lake env lean` on `Suggested.lean` gives no output (2.5 s). The file is unchanged and declares nothing, so there is no `#check @name` comparison and no one-tactic probe to run.
- Ownership: Layer 10 compares this roadmap's own notions (1.3, 1.5, 5.1, 9.2) with standard ones and cites the standard theorems where they are stated; it restates none of them as a target.

Overlap check: read CongruencesOfTwistedThetaLifts, BaseChangeAndGaloisRepresentationsForUnitaryGroups (main; #3027 drops no id cited here), IdelicReciprocityCountsAndCyclotomicClassGroups; CongruenceModulesOfThetaLifts, HeckeIdealsAndTaylorWilesRelations and UniformWildKernelBounds by scope only. Shared objects: Galois representations of definite unitary groups through `GL_n`, owned by BaseChangeAndGaloisRepresentationsForUnitaryGroups §16.1 and cited here; the comparison of 9.2's modules of cocycles with Selmer groups, owned here (10.7); Taylor–Wiles data, owned by PotentialAutomorphyInfrastructurePartII §4.1 and cited in 9.1.

Source independence: changed passages only. 12 changed passages compared with 8 supplier roadmaps they refer to (AG2.0, AG2.5, AG2.6, §§14.1, 15.1, 16.1, §6.29, §3.5, §5.3, §2.9, §§7.2–7.4, §6.1): no shared wording beyond formulas and section titles. No external source text was compared: the change names external sources only in the *Origin* of 10.6 (Arthur–Clozel 1989; Labesse 2011), without locators. Largest share of locators: [ShortProof], some 45 section references, not read; Layer 10 never cites it. Arrangement: the one added layer follows this roadmap's own items and the dependency 10.1 → 10.2, 10.3 → 10.4 → 10.5: independent.

Research link: Layer 10 identifies the route's representations, local conditions and Selmer modules with the standard objects of Harris–Taylor (2001), Labesse (2011) and Barnet-Lamb–Gee–Geraghty–Taylor (2014), from which 5.9, 7.3, 8.2 and 8.4 are adapted. This rests on the README's *Origin* lines and its supplier sections.

## Not verifiable

- Arthur and Clozel (1989) and Labesse, *Changement de base CM et séries discrètes* (2011), named in the *Origin* of 10.6 without a locator: not read; no statement of the change rests on a passage of them beyond what EndoscopicTransferAndUnitaryTraceComparison §§6.24, 6.29 state.
- Sample targets 2.2, 3.3, 4.2, 4.4, 5.2, 5.8 and 8.1 are untouched and unaffected by the change; their locators into [ShortProof] were not checked.
- [ShortProof] (a public repository at a fixed commit) was not read.
- The route of 10.5 (d) was checked against the statements of IntegralRepresentationsOfGeneralLinearGroups §6.6 (d) and 8.4, not against §4.4 (d) line by line.

## Source issues

- none

## For the human reviewers

- Scope: the route's main source, [ShortProof], is a GitHub repository at a fixed commit (README References, line 2153), not a refereed text; the opening (untouched) presents it as a proof of the Riemann hypothesis for Dirichlet `L`-functions. Layer 10 rests on published theory.
- Not tested: [ShortProof], the source with the largest share of locators (some 45), was not read, so wording and arrangement were not compared with it. The reviewed change cites it nowhere.
