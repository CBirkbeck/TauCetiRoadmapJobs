# Review of SecondMomentsOfPoincareSeries (pull request #3298 at b61272b)
Folder: `TauCetiRoadmap/ShortGRH/SecondMomentsOfPoincareSeries/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 413 changed lines since `30bd232`. It checked that this head repairs the previous review's finding and its three small corrections, recomputed the statements of the new Layer 6 and of the "In standard terms" paragraphs against the supplier sections they cite at this head, and read the one source file the added text gives a locator into. The finding is repaired: 6.1 (a), (b) is now derived from AdelicUnitaryGroupsAndAlgebraicModularForms §8.4 (a), (b), and the two observations that reduce it to that section are correct. No finding remains; there is one format note, not blocking, and one factual note on scope and sources is left to the human reviewers.

## N01 — The origin of 6.4 cites Petersson (1930) without a section or page

Line 1788. A locator for the unfolding of Poincaré series would let a reader find it. 4.9 and 5.1 cite the same paper in the same way.

## Verified sound

Earlier findings against this head:

- R01 (6.1 (a), (b) restated AdelicUnitaryGroupsAndAlgebraicModularForms §8.4 (a), (b)): repaired. The origin of 6.1 now reads "(a) and (b) are the case `G = G^M`, `K = J^M` of AdelicUnitaryGroupsAndAlgebraicModularForms §8.4 (a), (b)", the proof route is the two observations plus §8.4, and §7.1, §8.4 (a), (b) stand on the *Needs:* line of 6.1 and in the supplier contract "for 6.1".
- C01 (the product on `HeckeRing`): repaired. 6.1 says "Mathlib's `HeckeRing` with Tau Ceti's product `HeckeCosetModule.mul`", and both libraries have supplier-contract entries.
- C02 (suppliers gained, in the description): repaired; the description lists the three new suppliers, the two further sections of AutomorphicFormsOnReductiveGroups and the sections added in the same pull request.
- C03 (the description on the range of the identification of `c_λ`): repaired; it now says "a sufficient condition" and names §9.3 (e).
- N01: not changed; kept above.

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 6.1 route, first observation: spherical elements away from `M` = `𝔄(J^M)` of `G^M` | `σ` of `G^M` inflated to `G_f`; `π` of `G_f` restricted | inflated: `σ^{J_M} = σ^{J^M}`; restricted: `π^{J_M} = (π^{J^M})^{J_ch}`, `a` commutes with `J_ch` | both inclusions hold | none |
| 6.1 route, second observation: `𝔣_a = a ⋆ 1_{J^M}` | `a = [b]`; general `a` | `[b] ⋆ 1 = 1_{bJ^M}`, `𝔣_{[b]}(g) = #{j : gj = b} = 1_{bJ^M}(g)`; `Σ_{b ∈ gJ^M} a(b) = Σ_j a(gj)` | equal | none |
| 6.1 (a) `𝔥` onto, multiplicative, unital | `a = [1]`; `a = [g]`, `[h]` with `g, h` normalising `J^M`; `[g]` not normalising; `G^M = J^M` | `1_{J^M}`, unit; `1_{gJ} ∗ 1_{hJ} = 1_{ghJ}` with `vol = 1`; `1_{gJ}` not left-invariant, so not spherical; `𝕋 = ℂ`, `𝔥` = augmentation | holds, as §8.4 (b) then §SR.1.2 | none |
| 6.1 (b) `π(a)v = 𝔥(a)·v` | §8.4 (a) with the Hecke operator of that roadmap's 1.4 | `π(f)v = Σ_{gK} f(g)π(g)v`; grouped by double cosets: `Σ_D 𝔣_a(D)·Σ_j π(b_j)v` | holds | none |
| 6.1 (c), `T_{w,i}` | `w` split off the level | cosets of `J^M` in `J^M d_{w,i} J^M` ↔ cosets of `GL_r(𝒪_w)` in the double coset of `diag(ϖ_w 1_i, 1)` | holds | none |
| 6.1 double-coset ring at the pins | `𝕋 ⊤ J^M ℂ` | `HeckeRing` is an `abbrev` of a module of finitely supported functions; product and `Ring` instance are Tau Ceti's | as the README now says | none |
| 6.2 (a) "iff" | `V = V′`; two `Ψ` with the same `Ψ^M`, different `Ψ_ch`, equal `dim e₀Ψ_ch^{J_ch}` | trace `= Σ_{Ψ°} 𝔫(Ψ°)·tr(𝔥(a) on (Ψ°)^{J^M})` on each side; `𝔫` equal while `𝔪` differ | holds both ways; "only if" by independence of traces of non-isomorphic simple `𝕋`-modules | none |
| 6.2 (b) | sum over all `q` | `Σ_q Σ 𝔫·dim (Ψ°)^{J^M}_q = Σ 𝔫·dim (Ψ°)^{J^M}`, the trace of the identity in (a) | consistent | none |
| 6.2 (H) | AdelicUnitaryGroupsAndAlgebraicModularForms §8.5 (d) | hypothesis there: each `l_w` of gap `500n³`; module isomorphism over `ℋ(G_f, K)`, finitely many summands | (H) follows for gap `500r³` | none |
| 3.1 sentence on `c_λ`, 6.3 hypothesis | HolomorphicDiscreteSeriesOfUnitaryGroups §9.3 (d), (e) | (d): `c_λ(g) = ⟨υ_λ, π_λ(g)υ_λ⟩` under large gap; (e): also for `h ≥ 120·n·q₀^{3/2}` | sufficient condition, true | none |
| 6.3 (a) | `𝔴 = Π(y)𝔳`; `r ∈ R` | integrand `⟨Π(s⁻¹x)𝔳, Π(y)𝔳⟩ = c_λ(x⁻¹sy)`; `𝔟_x(Π(r)Π(g)𝔳) = W(rg) = π(r)W(g)` | holds | none |
| 6.3 (b) | `h ∈ H` unitary; `ϱ = 1`, `uz = z + t e₁`, `t = i` | `(ρ̄(h)𝔷)ᵀρ(h) = 𝔷ᵀ`; with `h′`: `b = i`, `ν = exp(2i) = ψ`; with `h`: `b = −i`, `ν = ψ⁻¹` | holds | none |
| 6.4 (a) | `u ∈ 𝖴_c(M)`; `g′ι(η) ∉ h_cK(M)` | `h_c⁻¹uh_c ∈ K(M)`, cutoffs sum to `1`: left side `W_i(y)`; both sides `0` off the coset | holds; agrees with ShortProof line 329 | N01 |
| 6.4 (b), (c) | `γ = γ′⁻¹δ` | `h_c⁻¹γ′h_c = (h_c⁻¹δg′ι(η))(h_c⁻¹γg′ι(η))⁻¹ ∈ K(M)`; bound uniform in `g`; regrouping by cosets of `𝖴_c(M)` | holds; (b) agrees with ShortProof line 353 | none |
| 2.4 standard terms | `γ ∈ J^M`; general `γ` | one coset, `p = id`; `⟨z, π(kγ)y⟩ = ⟨π(k)⁻¹z, π(γ)y⟩ = ⟨z, π(γ)y⟩` for `J^M`-fixed `z`, unitary `π` | holds | none |
| 5.3, 5.7 standard terms | `𝒫 = 𝒫^{fill} ∘ coords` | `𝒫 ∘ coords⁻¹ = 𝒫^{fill}`, the series of 6.4 (c); `P = (vol(J_M)ν)^{−1/2}` times it | holds | none |
| Headlines 4.15, 5.6, 5.7 | merge base against head | statements unchanged; `Suggested.lean` unchanged, states none and names the missing carriers | unchanged | none |

- Source locators checked against the text: 2, both in the added 6.4 (ShortProof line 329, `tsum_cutBessel_classUnipotent`; ShortProof line 353, `exists_tsum_enorm_cutBessel_le`, in `New/Spanning/Unfolding/PoincareSeries.lean` at the commit the README names). The sampled targets 1.1, 3.4, 3.9, 3.10, 3.11, 4.4, 4.13 and 5.4 are untouched and unaffected by the change; 2.1, 2.3, 2.4, 3.1, 5.3, 6.1 and 6.3 were read where the change touches them, and the changed text of those gives no new source locator.
- Library declarations opened at the pins: Mathlib `HeckeRing` (`Mathlib/NumberTheory/HeckeRing/Defs.lean:189`); Tau Ceti `HeckeCosetModule.mul` (`TauCeti/NumberTheory/HeckeRing/Multiplication.lean:97`) and `HeckeCosetModule.instRingHeckeRing` (`TauCeti/NumberTheory/HeckeRing/Associativity.lean:484`).
- Cross-roadmap citations resolved at this head or on `main`: AdelicUnitaryGroupsAndAlgebraicModularForms §1.4, §7.1 (line 1391), §8.4 (a), (b) (line 1992), §8.5 (d) (line 2127); HolomorphicDiscreteSeriesOfUnitaryGroups §9.3 (d), (e); ThetaLiftChainsAndTheSeesawIdentity §2.5, §2.7, §2.19, §4.2; SmoothRepresentationsOfLocalGroups §SR.1.2, §SR.1.3; AutomorphicFormsOnReductiveGroups §0.6, §3.5; GanGrossPrasadUnitaryGroups §1.2, §2.1; BaseChangeAndGaloisRepresentationsForUnitaryGroups §13.8a; FiniteReductiveGroups §5.2. All 18 are present under the titles cited.
- The roadmap as a record: the head lacks none of the merge base's 5 layers and retitles none; it adds Layer 6. No item is removed.
- Supplier order: the dependency check prints `depcheck: 43 roadmaps, 365 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Every supplier named is on `main`.
- Overlap check: read RemainingAndMainTermsOfSecondMoments, PairsOfFramesAtOnePlace, HolomorphicDiscreteSeriesOfUnitaryGroups; nothing of Layer 6 shared. The comparison of the universal level algebra with the Hecke algebra of a level is owned by AdelicUnitaryGroupsAndAlgebraicModularForms §8.4, which 6.1 now cites and its scope section names as owner. BesselPoincareSeriesAndGramBounds, RowTowerAndRallisIdentities and ThetaLiftsForDefiniteUnitaryGroups, open under another pull request, were not among the heads available to read: ownership against them was not checked this round.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: exit 0, no messages. The file declares nothing, so the one-tactic probe and the `#check @name` comparison have nothing to act on.

Source independence: changed passages only; 4 passages (6.4 (a), (b), their proof route, and the definition of `𝒱_a`) compared with 1 source text read, the [ShortProof] file `New/Spanning/Unfolding/PoincareSeries.lean`: none shared. Largest share of the locators: [ShortProof], nearly all of them. The change adds one layer, of which only 6.4 has a counterpart in that source, so the arrangement is independent; the other files of [ShortProof] and its file list were not read.

Research link: Layer 6 places the route's objects in the standard theory: Hecke algebras of a level, Bessel models (Gan–Gross–Prasad), Flensted-Jensen's discrete series coefficients, cuspidal multiplicities of inner forms (Arthur–Clozel 1989; Labesse 1999) and Poincaré series (Petersson 1930; Godement 1958). The route is that of [ShortProof]. Rests on the README's Summary, Origin lines and References.

## Not verifiable

- Petersson (1930), Math. Ann. 103 (origin of 6.4): no legal copy was read; the text is behind the publisher's paywall.
- [ShortProof] beyond `New/Spanning/Unfolding/PoincareSeries.lean`: not opened; the changed text gives locators into that file only.

## Source issues

- none

## For the human reviewers

- Scope: the route's principal source is [ShortProof], the formal-proof repository `lsernau/grh-lean` (README, References). It is not a refereed publication, and its licence was not checked in this review. The change adds no new published source.
- Not tested: for [ShortProof], the source with the largest share of locators, one file was read; its file list was not compared with the roadmap's arrangement beyond the added Layer 6.
