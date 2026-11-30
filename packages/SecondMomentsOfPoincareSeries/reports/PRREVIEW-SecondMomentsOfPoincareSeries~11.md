# Review of SecondMomentsOfPoincareSeries (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/SecondMomentsOfPoincareSeries/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 399 changed lines since `30bd232`. It checked the new Layer 6, the "In standard terms" paragraphs of 2.1a, 2.2, 2.3, 2.4, 3.3, 5.3 and 5.7, and the corrected sentences of 3.1 against the supplier sections they cite at this head; the mathematics of 6.1–6.4 holds as stated. Changes are needed for one finding: 6.1 (a)–(b) restates and proves again, for `(G^M, J^M)`, the comparison of level algebras with the double-coset ring that AdelicUnitaryGroupsAndAlgebraicModularForms §8.4 (a)–(b) states in general, a section this same pull request adds and 6.2 already cites. There are three small corrections and one format note, none blocking, and one factual note on scope and sources is left to the human reviewers.

## R01 (P2) — 6.1 (a)–(b) is AdelicUnitaryGroupsAndAlgebraicModularForms §8.4 (a)–(b) for `G = G^M`, `K = J^M`, restated and proved again instead of cited

With both texts in place, two roadmaps own one comparison. An implementer would prove it twice, and the two versions can drift apart in convention. 6.2 already treats AdelicUnitaryGroupsAndAlgebraicModularForms §8.4 as the owner: its proof route cites §8.4 (a), line 1725.

The overlap is exact. §8.4 (a) (that README, line 2011) says that `a ∈ ℂ[G]` preserves the `K`-fixed vectors of every representation exactly when `a ⋆ 1_K` is left `K`-invariant, and that `π(a)v = π(a ⋆ 1_K)v` on `K`-fixed vectors. §8.4 (b) (line 2015), for `G` locally profinite and `K` compact open, makes `a ↦ a ⋆ 1_K` a surjective homomorphism onto `ℋ(G, K)`, with `π(a ⋆ 1_K)` equal to the operator of `Σ_D (a ⋆ 1_K)(D)·D` on invariants (AutomorphicFormsOnReductiveGroups §0.6). Two facts reduce 6.1 to that statement:

- For `a ∈ ℂ[G^M]`, `(a ⋆ 1_{J^M})(g) = Σ_{j ∈ J^M} a(gj) = 𝔣_a(g)`, so 6.1's `𝔥(a)` is §8.4 (b)'s image of `a`.
- `a ⋆ 1_{J_M} = (a ⋆ 1_{J^M}) ⊗ 1_{J_ch}`, so the spherical elements away from `M` of 2.1 are exactly §8.4's `𝔄(J^M)` for the group `G^M`.

The proof route of 6.1 (a) (line 1605) is the permutation-module argument of §8.4's own route (line 1994), applied to `G_f/J_M`. 6.1 (c) is this roadmap's own: `𝓗^M` is the image of `𝕋`, and `T_{w,i}` is the image of `J^M d_{w,i} J^M`.

The smallest repair keeps the statements (a)–(c). Write the proof route of (a)–(b) as the two observations above plus §8.4 (a), (b) for `G = G^M` and `K = J^M`. Add AdelicUnitaryGroupsAndAlgebraicModularForms §8.4 (a), (b) to the *Needs:* line of 6.1 (line 1649), and add "6.1" to that roadmap's supplier-contract entry (line 1905).

## C01 — The double-coset ring of 6.1 is called "Mathlib's `HeckeRing`", but at the pin Mathlib has no product on it

The line in question is 1626 of 6.1. A reader who opens `Mathlib/NumberTheory/HeckeRing/Defs.lean` (`HeckeRing`, line 189) finds only the module of finitely supported combinations of double cosets. Its docstring says the convolution product and the ring structure are "developed in later files". At the pins those files are Tau Ceti's: `HeckeCosetModule.mul` in `TauCeti/NumberTheory/HeckeRing/Multiplication.lean` (line 97) and the `Mul (𝕋 Δ H R)` instance. AutomorphicFormsOnReductiveGroups §0.6 and SmoothRepresentationsOfLocalGroups §SR.1.2 both name Tau Ceti's product. Neither declaration appears under the supplier contracts. A possible wording: "Mathlib's `HeckeRing` with Tau Ceti's product `HeckeCosetModule.mul`". The two declarations could also be listed under "From Tau Ceti", with a "From Mathlib" entry.

## C02 — The description does not say which suppliers this roadmap gains

The description says only that each comparison layer has "a proof route resting on the general roadmaps that own the standard object". For this roadmap that means new supplier entries:

- SmoothRepresentationsOfLocalGroups (§SR.1.2, §SR.1.3).
- GanGrossPrasadUnitaryGroups (§1.2, §2.1). On `main`, 3.1 said explicitly that it is not cited as a supplier.
- BaseChangeAndGaloisRepresentationsForUnitaryGroups (§13.8a).
- AutomorphicFormsOnReductiveGroups §0.6 and §3.5.

It also gains citations of sections that this pull request adds to other roadmaps: HolomorphicDiscreteSeriesOfUnitaryGroups §9.3, AdelicUnitaryGroupsAndAlgebraicModularForms §§8.4–8.5 and ThetaLiftChainsAndTheSeesawIdentity §4.2. One sentence under "Roadmaps" or "What changes" would cover it, for example: "SecondMomentsOfPoincareSeries Layer 6 adds SmoothRepresentationsOfLocalGroups, GanGrossPrasadUnitaryGroups and BaseChangeAndGaloisRepresentationsForUnitaryGroups as suppliers and cites the new HolomorphicDiscreteSeriesOfUnitaryGroups §9.3, AdelicUnitaryGroupsAndAlgebraicModularForms §§8.4–8.5 and ThetaLiftChainsAndTheSeesawIdentity §4.2."

## C03 — The description says that large gap is "the range in which the family proves" the identification of `c_λ`, but the head proves it for a smaller gap too

The sentence is in the description's list of corrected sentences: "SecondMomentsOfPoincareSeries 3.1: … stated for parameters of large gap, the range in which the family proves it". HolomorphicDiscreteSeriesOfUnitaryGroups §9.3 (e) at this head (line 2233) gives `c_λ(g) = ⟨υ_λ, π_λ(g)υ_λ⟩` for every gap `h ≥ 120·n·q₀^{3/2}`, "with or without a large gap". The README sentence of 3.1 is a correct sufficient condition. Only the description overstates. A possible wording: "… is stated for parameters of large gap (HolomorphicDiscreteSeriesOfUnitaryGroups §9.3 (d); its §9.3 (e) also covers smaller gaps)".

## N01 — The origin of 6.4 cites Petersson (1930) without a section or page

Line 1784. A locator for the unfolding of Poincaré series would let a reader find it. 4.9 and 5.1 cite the same paper the same way.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 6.1 (a) `𝔥` well defined, onto, multiplicative | `a = [1]`; `a = Σ_j [b_j]` over `J^MgJ^M`; `a = [g]` with `g` not normalising `J^M` | `𝔣_{[1]} = 1_{J^M}`, the unit; `Σ_j[b_j] ↦ 1_{J^MgJ^M}`; `𝔣_{[g]} = 1_{gJ^M}` not left-invariant, so `[g]` not spherical | holds | cite AdelicUnitaryGroupsAndAlgebraicModularForms §8.4 (R01) |
| 6.1 (b) `π(a)v = 𝔥(a)·v` | regroup `Σ_g a(g)π(g)v` by cosets `gJ^M` | `Σ_{gJ^M} 𝔣_a(g)π(g)v = Σ_D 𝔣_a(D)·Σ_j π(b_j)v`, the §0.6 action | holds | none |
| 6.1 last paragraph | `vol(J^M) = 1` | `∫_{J^MgJ^M} π(g′)v = Σ_j π(b_j)v`; SR.1.2 (line 869): `1_{UgU} ↦ [UgU]` algebra isomorphism; convention of SR line 118 agrees | holds | C01 (product is Tau Ceti's) |
| 6.1 (c), `T_{w,i}` | `J^M` at a split place `= GL_r(𝒪_w)` | cosets of `J^M d J^M` ↔ cosets of `GL_r(𝒪_w)` in the double coset of `diag(ϖ_w 1_i, 1)` | holds | none |
| 6.2 (a) "iff" | `V = V′`; `𝒮_V = {Ψ₁}`, `𝒮_{V′} = {Ψ₂}`, `Ψ₁^M ≅ Ψ₂^M`, different `Ψ_ch` with equal `dim e₀Ψ_ch^{J_ch}` | trivially equal; `𝔫` equal and traces equal although `𝔪` differ, as the closing sentence of 6.2 says | holds both ways | none |
| 6.2 (a) "only if" | linear independence of traces | `(Ψ°)^{J^M}` nonzero, finite-dimensional, simple and pairwise non-isomorphic (SR.1.3 *corner-irreducibles*, line 967); density theorem | holds | none |
| 6.2 (b) | sum over all `q` | `Σ_q Σ 𝔫·dim (Ψ°)^{J^M}_q = Σ 𝔫·dim (Ψ°)^{J^M}`, the trace of the identity in (a) | consistent | none |
| 6.2 (H) gap | `Δ = 2r⁸` against `500r³ + 10r⁵` | `r = 2`: `512 < 4320`, fails; data `r ≥ 2·10⁵`: holds; stated "on the data" | holds as scoped | none |
| 6.2 (H) source | AdelicUnitaryGroupsAndAlgebraicModularForms §8.5 (d) | gap `500n³` of `l_w`, i.e. `|λ_a − λ_b| ≥ 500n³`, the same as 2.1's gap; iso as `ℋ(G_f, K)`-modules, finitely many summands | holds | none |
| 2.2 standard terms against BaseChange… §13.8a | `r` even; `r` odd with consecutive gaps `100r⁴` | `r` even: §13.8a silent and 2.2 holds; `r` odd: a `J^M`-fixed, `c_w`-isotypic vector with one cuspidal `c_w` is a type vector, so `𝔪_V = 𝔪_{V′}` | holds | none |
| 2.3 standard terms | sum over `q` | (b) is the sum over all `q` of (a) for `Y₀`, `W_j` | holds | none |
| 2.4 standard terms | `γ ∈ J^M`; general `γ` | count 1, `p = id`; `⟨z, π(kγ)y⟩ = ⟨π(k)⁻¹z, π(γ)y⟩ = ⟨z, π(γ)y⟩` for `J^M`-fixed `z` | holds | none |
| 3.1 `c_λ` sentence | HolomorphicDiscreteSeriesOfUnitaryGroups §9.3 (d), (e) | (d) large gap `500n³ + A`: `c_λ = ⟨υ, π(g)υ⟩`; (e) also for gap `≥ 120 n q₀^{3/2}` | true, as a sufficient condition | C03 (description only) |
| 3.1 Relation to the library, 6.3 (b) | `ϱ = 1`, `uz = z + t e₁`, `t = i` | `h′`: `b = t = i`, `ν = exp(2i) = ψ`; `h`: `b = t̄ = −i`, `ν = exp(−2i) = ψ⁻¹`; GanGrossPrasad §1.1 forms linear first | holds | none |
| 6.3 (a) | `x = y = 1`; `𝔴 = Π(y)𝔳` | integrand `⟨Π(s⁻¹x)𝔳, Π(y)𝔳⟩ = c_λ(x⁻¹sy)`; `𝔟_1(𝔳) = ∫ c_λ(s)π(s)⁻¹v ds = W(1)` of 3.8 | holds | none |
| 6.3 (b) | `h ∈ H` unitary | `(ρ̄(h)𝔷)ᵀρ(h) = 𝔷ᵀρ(h)⁻¹ρ(h) = 𝔷ᵀ`; GanGrossPrasad §2.1 algebraic model is `Hom_H(ρ_V ⊗ ρ_W, ν)`, no inverse | holds | none |
| 6.3 other convention | `c_λ(g) = ⟨Π(g)𝔳, 𝔳⟩` | `⟨𝔳̄, Π̄(g)𝔳̄⟩_{ℋ̄} = conj⟨𝔳, Π(g)𝔳⟩ = ⟨Π(g)𝔳, 𝔳⟩` | holds | none |
| 6.4 (a) | `u = 1` term; `g′ι(η) ∉ h_cK(M)` | `Σ_u β_c(u_∞y) = 1` from 4.6 (d) with weight `β⁰_c`; both sides `0` off the coset | holds; matches ShortProof `tsum_cutBessel_classUnipotent` (`finiteEquiv` conjugates by `ι(η)⁻¹`) | none |
| 6.4 (b), (c) | `γ = γ′⁻¹δ` | `h_c⁻¹γ′h_c = (h_c⁻¹δg′ι(η))(h_c⁻¹γg′ι(η))⁻¹ ∈ K(M)`; 4.9 (a) at `d = c`, `s = 1`; other cutoffs give the same sum by Tonelli | holds; matches ShortProof `exists_tsum_enorm_cutBessel_le` | N01 |
| 5.3 and 5.7 standard terms | `𝒫 = 𝒫^{fill} ∘ coords` | `𝒫 ∘ coords⁻¹ = 𝒫^{fill}` = series of 6.4 (c); `P = (vol(J_M)ν)^{−1/2}·` that series | holds | none |
| Headlines 4.15, 5.6, 5.7 | merge base against head | statements unchanged; Suggested.lean states none and its docstring names the missing carriers | unchanged | none |
| Sample 5.1 origin | Godement exp. 10, §4 | §4 "Séries de Poincaré" (godement1958 line 541); Théorème 5 (line 544), 5 bis (line 666): Poincaré series of integrable functions converge, bounded when `K`-finite | supported | none |
| Sample 2.1a standard terms; 4.1, 4.2, 4.9 as inputs of 6.4 | 6.1 (c); 4.2 cutoff sums; 4.9 (a) | `𝓗^M` = image of `𝕋`; `Σ_{𝖴⁰_c(M)} β⁰_c = 1`; bound `C` per `(c, s)` | used as stated | none |

- Source locators checked against the text: 3 (Godement exp. 10 §4, Théorème 5 and Théorème 5 bis). Muić (2009) and Petersson (1930) could not be read legally (below). The other sampled targets (1.1, 3.2, 3.10, 3.13, 4.8, 4.14, 5.4, 5.5) are untouched and unaffected by the change, so they were not reviewed again.
- Declarations opened: Mathlib `HeckeRing` (`Mathlib/NumberTheory/HeckeRing/Defs.lean:189`; no product at the pin); Tau Ceti `HeckeCosetModule.mul` (`TauCeti/NumberTheory/HeckeRing/Multiplication.lean:97`). In ShortProof `Unfolding/PoincareSeries.lean` at the pinned commit, `tsum_cutBessel_classUnipotent`, `exists_tsum_enorm_cutBessel_le`, `cutBessel`, `finiteEquiv` and `poincareSeries` agree with 5.1 and 6.4 (a), (b).
- Cross-roadmap citations resolved at this head and on `main`: HolomorphicDiscreteSeriesOfUnitaryGroups §9.3 (d), (e); AdelicUnitaryGroupsAndAlgebraicModularForms §7.1, §8.4 (a), (b), §8.5 (d), §8.8; ThetaLiftChainsAndTheSeesawIdentity §4.2; AutomorphicFormsOnReductiveGroups §0.6, §3.5; SmoothRepresentationsOfLocalGroups SR conventions (line 118), §SR.1.2, §SR.1.3; GanGrossPrasadUnitaryGroups §1.1, §1.2, §2.1; BaseChangeAndGaloisRepresentationsForUnitaryGroups §13.8a; FiniteReductiveGroups §5.2. That is 17 sections, all present with the content cited. HolomorphicDiscreteSeriesOfUnitaryGroups §9.3, AdelicUnitaryGroupsAndAlgebraicModularForms §§8.4–8.5 and ThetaLiftChainsAndTheSeesawIdentity §4.2 exist only in this pull request, which merges them together.
- The roadmap as a record: the head lacks none of the merge base's 5 layers and changes no title. No item is removed. The only changed sentences are 3.1 (narrowed to a large gap, as supported), 3.1 Relation to the library (the convention made exact), the overview's last sentence and four supplier-contract lines, all extended.
- Supplier order: the dependency check prints `depcheck: 45 roadmaps, 389 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Every supplier named is on `main`. ThetaLiftChainsAndTheSeesawIdentity §4.2 at this head lists this roadmap's 5.1, 5.3 and 6.4 on its *Needs:* line while this roadmap names §4.2 in 5.3's standard reading. This roadmap's edge points to its supplier, so the reverse edge is a matter for that folder's review.
- Overlap check: read RemainingAndMainTermsOfSecondMoments, HolomorphicDiscreteSeriesOfUnitaryGroups, PairsOfFramesAtOnePlace, BesselPoincareSeriesAndGramBounds, RowTowerAndRallisIdentities and ThetaLiftsForDefiniteUnitaryGroups. None of them shares an object of Layer 6. BesselPoincareSeriesAndGramBounds 5.13c (d) states a different result, the rank-one Bessel form of a gapped discrete series on lowest-`K`-type vectors. Outside these lists, the comparison of 6.1 (a)–(b) is owned by AdelicUnitaryGroupsAndAlgebraicModularForms §8.4 (R01).
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean` (`lake env lean`): exit 0 with no messages. The file is unchanged and declares nothing, so the `#check @name` comparison has nothing to compare.

Source independence: 9 changed passages compared with 2 texts read (Godement exp. 10 §4; the ShortProof file `Unfolding/PoincareSeries.lean`): none shared. Largest share of locators: [ShortProof], about 47 of 67. Contents of the added Layer 6 compared with [ShortProof]'s file list: independent, since only 6.4 has a counterpart (`Unfolding/PoincareSeries.lean`). Wording compared on changed passages only.

Research link: Layer 6 places the route's objects in the standard theory: Hecke algebras of a level (SmoothRepresentationsOfLocalGroups), Bessel models of Gan–Gross–Prasad, Flensted-Jensen's (1980) discrete series coefficients, the comparison of cuspidal multiplicities of inner forms (Arthur–Clozel 1989; Labesse 1999), and Poincaré series (Petersson 1930; Godement 1958). The route itself is that of [ShortProof]. This rests on the README's Summary and Origin lines.

## Not verifiable

- Muić (2009), Math. Ann. 343 (5.1 origin): the sources service resolved the citation only to the publisher's paywalled page.
- Petersson (1930), Math. Ann. 103 (origins of 4.9, 5.1 and 6.4): the sources service resolved the citation only to the publisher's paywalled page.
- [ShortProof] beyond `Unfolding/PoincareSeries.lean`: the other files named in the changed text were not opened.

## Source issues

- none

## For the human reviewers

- Scope: the route's principal source is [ShortProof], the formal-proof repository `lsernau/grh-lean` (README, References). It is not a refereed publication, and its licence was not checked in this review. The change adds no new published source.
- Not tested: for [ShortProof], the source with the largest share of locators, one file was read. Its full file list was not compared beyond the added Layer 6.
