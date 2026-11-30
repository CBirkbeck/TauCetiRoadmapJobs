# Review of CongruencesOfTwistedThetaLifts (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 611 changed lines since `30bd232`. The new Layer 8 (8.1–8.9), the comparison added to the Conventions and the eleven paragraphs headed "In standard terms" were checked statement by statement against their suppliers, at this head and on main. Every identification and implication holds as stated, and every layer and item of the merge-base README is kept under its id. Accepted, with three small corrections (one slip in 8.8 (b) and 4.3, two omissions in the pull request's description) and two format notes, none blocking. One scope fact about the roadmap is listed for the human reviewers; the change does not alter it.

## C01 — The passage on what Taylor–Wiles places record leaves out the prime-norm condition

8.8 (b) (line 2134) says that Taylor–Wiles places "record only `ℓ^ν | q_{w_j} − 1` and that no two of the places are equal or conjugate". The paragraph "In standard terms" of 4.3 (line 1125) says the same. But Taylor–Wiles places are Frobenius data, so their places have prime norm (4.3's statement; the Conventions; GaloisRepresentationsOfUnitaryEigenforms §9.1). That is exactly the condition 8.8 (a) has to assume of a Taylor–Wiles datum. A reader comparing the two notions from (b) alone would miss the one condition that the passage from data to places needs. Adding "that the places have prime norm" to both sentences would make them exact.

## C02 — The description names one corrected sentence; this roadmap corrects a second

The description says "One existing sentence is corrected: in WeilRepresentationsOnBanachSpacesOfData 6.15 (c) …". At this head, 4.1's method sentence is also corrected (line 981). It used to say that the vanishing conditions "single out representatives", which is false for the even classes: they contain every coboundary. It now says that for `ℓ` odd and `e > 0` the odd classes contain exactly one cocycle of each class of their image, while the even classes contain every coboundary (8.6). Text that would be right: "Two existing sentences are corrected: in WeilRepresentationsOnBanachSpacesOfData 6.15 (c) …; and in CongruencesOfTwistedThetaLifts 4.1 the method sentence now says that the vanishing conditions single out representatives only for the odd classes (`ℓ` odd, `e > 0`), the even classes containing every coboundary."

## C03 — The description does not say that this roadmap gains six suppliers

The description says only that each comparison rests "on the general roadmaps that own the standard object". For this folder, the head cites six roadmaps that the README at the merge base does not cite, all of them on main. A sentence such as this would state it: "CongruencesOfTwistedThetaLifts gains, for Layer 8 and the paragraphs that cite it, the suppliers ArithmeticGaloisRepresentations §7.4, CrystallineRepresentationsAndKisinModules §7.2, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.26, GlobalGaloisDeformations §8.6, PotentialAutomorphyInfrastructurePartII §§3.3, 4.1 and ProfiniteCohomology §9.6."

## N01 — Two new source citations carry no locator

The sentence in the paragraph "In standard terms" of 6.5 (lines 1530–1532) would read better as "(Bellaïche and Chenevier (2009), Theorem 1.5.5; Urban (2001), Theorem 3.5)", the results that bound a reducibility or congruence ideal by Selmer lengths. 8.1's *Origin* (line 1805) would likewise take the theorem of Chenevier and Harris (2013) that states `r^c ≅ r^∨ ⊗ ε^{1−n}`.

## N02 — 8.5 (b) could cite Mathlib for `Ext¹_{O[G]}(O, B^d) = H¹(G, B^d)`

The identification at line 2017 is Mathlib's `groupCohomologyIsoExt` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean`, line 202, `Ext` in `Rep k G` with `k = O`). Naming it there, and in the supplier contracts, would tell an implementer where the identification comes from.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions: weak versus literature attachment | literature notion against GRoUE §10.2 (prime-norm places); §10.4 needs `ζ_5040 ∈ E` | almost all places ⊇ almost all prime-norm places, so §10.2 (b) applies; Conventions put `μ_5040 ⊂ E` | holds |
| 1.1 In standard terms | SB §6.1 (a), both directions; continuous `R`, compact `I_A` | trivial on an open subgroup of `I_A` ⇔ `R(I_A)` finite; relations on `Z_f` ⇔ `H¹_f` for potentially crystalline | holds |
| 1.2 In standard terms, 8.1 (a) | `t′ = 2`, `R = 1 ⊕ χ`; wrong twist `cyc`; `t′ = 0` | `R^c = 1 ⊕ χ ≅ R^∨ ⊗ χ = χ ⊕ 1`; `R^∨ ⊗ cyc = cyc ⊕ 1 ≇ R^c`; `t′ = 0`: `R^c ≅ R^∨` | holds |
| 8.1 (b) | pairing with `⟨R(g)v₁, R(g^c)v₂⟩ = χ(g)^{t*}⟨v₁, v₂⟩` | `⟨v, R(g^c)v₂⟩ = χ(g)^{t*}⟨R(g)⁻¹v, v₂⟩`, so `v₂ ↦ ⟨·, v₂⟩` intertwines `R^c` and `R^∨ ⊗ χ^{t*}` | holds |
| 8.1 (c), 2.1 In standard terms | `n = 1` | `R^c ≅ R^∨`, i.e. `R(g^c) = R(g)⁻¹`, matching `H_{w̄} = X − t₁⁻¹` of the 2.1 Check | holds |
| 8.1 Check | `[[1,a],[0,x]]`, `[[1,b],[0,y]]` | commute ⇔ `a(y−1) = b(x−1)`; `tr(E₁₂·[[a,b],[0,d]]) = 0` | holds |
| 8.2 (a), (b) | `q = 2`, `f = 2`, `Q = 4` | exponents `a₀` and `2a₀` mod 3 (Frobenius of `𝔽₂` on `𝔽₄`); two embeddings of `𝔽₄` over `𝔽₂` | holds |
| 8.2 (c) | `c = X² + X + 1`; control `c = X − ζ` (not over `k_w`) | `a = 1, 2` both give `(X − ω)(X − ω²)`; the control gives `X − ω` versus `X − ω²` | holds; hypothesis needed |
| 8.3 (a), (b); 1.3 and 2.8 In standard terms | ranks; traces | `r_O + t_O = n_O` on both sides; trace `ψ_ϑ tr R + Σ_{e<t_O} χ^e`; `ψ_ϑ` invertible, so cancels | holds |
| 6.9 In standard terms | roles in 8.3 | 8.3's `O ↦ V′` and `V′ ↦ O`; `t_{V′} = t_O`, `χ_{V′} ↦ χ_O`, `μ_O = μ_{V′}ϑ` | holds |
| 8.4 (a), (b); 1.5 In standard terms | `μ = 0`; SB §6.1 (b) hypotheses | `B = 0`, both lengths `0`; `S_Q` finite and contains the places above `ℓ` | holds |
| 8.4 (c), (d); 6.5 and 6.9 In standard terms | anticyclotomic `ψ` of modulus `Q`, `Q` prime to `ℓ` | `η(x/x̄) = 1` for `x` supported above `ℓ`, so `ψ|_{D_v} = 1`; main summand of finite type above `ℓ` | holds |
| 8.5 (a); 3.1 In standard terms | `G = ℤ/2`, `ℓ` odd; `u` trivial, then `u` = sign | trivial: `𝔨 = I`, Ribet cocycles `0`; sign: `I ∩ (1+s)O = 0`, every cocycle Ribet | holds |
| 8.5 (b) | action of `a ∈ 𝔨` on `B^d ⊕ O·1̃` | `v + λ1̃ ↦ λc̃(a)`; sign alone: `aug(1+s) = 2`, so `𝔨 ⊄ I` and the hypothesis is needed | holds |
| 8.5 (c) | `𝔐 = ⊕ ϖ^{a_i}O e_i` | `𝔐 ∩ ϖ^{μ₂}F ⊆ ϖ^{μ₁}𝔐` once `μ₂ ≥ max a_i + μ₁` | holds |
| 8.6 (a), (b); 4.1 and 4.3 In standard terms | `ℓ = 3`, `μ₉ ⊂ E`, `e = 1` | `cyc ≡ 1 mod 9`: coboundaries `0` for `ν ≤ 2`, nonzero at `ν = 3` when `μ_27 ⊄ E`; all vanish on `G_ν` | holds |
| 8.6 (c) | `e = 1` | `c·z = χ(c)z(c·c) = −z^c`; `+` part is where `c` acts by `−1`, as Idelic §11.3 (b) | holds |
| 8.6 Check | `ℓ = 3`, `e = 3` | `(1 + 9a)³ ≡ 1 mod 27`: no nonzero coboundary for `ν ≤ 3`, so "large `ν`" is needed | holds |
| 8.7 (a), (b) | `E = F(√−1) = F(√−3)`; `ℓ = 2` | discriminants `−4`, `−3` coprime: `E/F` unramified; `c = −1` on `M_e^*`; `ℓ = 2`: `−1 = 1`, so oddness needed | holds |
| 8.8 (a) | `ℓ = 3`, `ν = 1`, `v` split with `Nv = 7` | `ṽ` of norm `7 ≡ 1 mod 3`; one `ṽ` per `v`: distinct, not conjugate | holds |
| 8.8 (b), 4.3 In standard terms | definition in GRoUE §9.1 | three conditions (prime norm, distinct and non-conjugate, congruence); text lists two | C01 |
| 8.9 (a), (b); 5.3 sentence | `n = 1`, two systems | `T_{w,1}` translation by `ϖ_w`; span `ℤ̄_ℓ(1,1) + ℤ̄_ℓ(a,b)`, `a ≠ b`: open | holds |
| 8.9 (c), coefficients | `n = 2`, `i = 1`; constant form | coefficient `−t₁`; `X² − (q+1)X + q = (X − 1)(X − q)` | holds |
| 8.9 (c), indicator | congruent `x₀`; non-congruent `x` | factor `x″ = x₀` is `0`, value `1`; `𝔡_π(x) = 0`, value `0` | holds |
| 4.1 In standard terms (`e = 0`) | `E = ℚ(√−23)`, `ℓ = 3` (Idelic §11.3) | `Hom(Cl(E), ℤ/3) = ℤ/3`; `Ш¹ = 0` | holds |
| 4.1 method sentence (changed) | `ℓ` odd, `e > 0` | odd coboundary `z = z^c = −z` gives `z = 0`; even classes contain every coboundary (row 8.6 (a)) | holds |
| 4.2 Kummer remark | ProfiniteCohomology §9.6 | `δ⁰(a) = [g ↦ gα/α]`; `ψ_𝔴` vanishes off `G_ν ⊂ G_E` | holds |
| 6.5 In standard terms | `t′ = t_V` | `t_V` odd ≥ 1, so `t* = t′ − 1`; Urban2001 line 1065: Selmer length ≥ `v(Eis)` | holds |
| Headlines 2.8, 4.3, 6.5, 6.9, 7.3 | `Suggested.lean` docstring | five headlines unchanged; each named there as not statable, with the missing carrier | unchanged |

- Source locators checked: BellaicheChenevier2009 line 1462 (Theorem 1.5.5, p. 35); Urban2001 lines 183 and 1057–1065 (Theorems 1.1, 3.5); Minguez2008 line 73 (Théorème 1, Corollaire 6.3, for 2.8).
- Library opened at the pins: Mathlib `groupCohomologyIsoExt` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean:202`); Tau Ceti `TauCeti.kummerMap` (named in `TauCeti/FieldTheory/GaloisCohomology/Steinberg.lean:36`).
- Cross-roadmap citations resolved: 31 sections. At this head: GaloisRepresentationsOfUnitaryEigenforms §§1.2, 1.3, 1.5, 1.6, 2.1, 7.4, 9.1, 10.1–10.4, 10.7; IdelicReciprocityCountsAndCyclotomicClassGroups §§1.3, 1.4, 4.5, 11.1, 11.3; SelmerBoundsForAnticyclotomicTwists Conventions, §§1.1, 6.1; CrystallineRepresentationsAndKisinModules §7.2; AdelicUnitaryGroupsAndAlgebraicModularForms §§3.1, 6.3. On main: ArithmeticGaloisRepresentations §7.4, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.26, PotentialAutomorphyInfrastructurePartII §§3.3, 4.1, GlobalGaloisDeformations §8.6, ProfiniteCohomology §9.6.
- Record: the merge base has Layers 1–7. The head keeps every id and heading and adds Layer 8. The 9 deleted lines are rewrapped sentences plus the corrected 4.1 method sentence. No other roadmap cites a Layer 8 id.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 391 edges, 0 problem(s)`. The new edge 8.4 → SelmerBoundsForAnticyclotomicTwists §6.1 → §§1.2, 1.3 here is acyclic at section level.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the diff) exits 0 with no messages. The file has no declarations, so there was nothing for `#check` or the one-tactic probe.
- Sampled targets 2.3, 2.6, 3.2, 3.3, 3.5, 4.4, 5.4 and 7.1 lie in text the diff neither touches nor affects; 2.8, 3.1, 4.3, 6.5, 6.9, 8.8 and 8.9 were checked as above.
- Overlap check: read CongruenceModulesOfThetaLifts, HeckeIdealsAndTaylorWilesRelations, SelmerLengthBoundsAndLocalLifting and LengthBoundsInPadicFamilies (at the head of #3027), plus GaloisRepresentationsOfUnitaryEigenforms, SelmerBoundsForAnticyclotomicTwists and the ShortGRH index. Layer 8 compares only this roadmap's own notions (1.2, 1.3, 1.5, 3.1, 4.1–4.3, 5.3) and cites the standard objects from their owners; 8.8 (a) cites the remark of GaloisRepresentationsOfUnitaryEigenforms §9.1, and no #3027 roadmap mentions this one; nothing shared.

Source independence: changed passages only; 7 passages compared with 3 sources (BellaicheChenevier2009 lines 1455–1480, Urban2001 lines 183–198 and 1057–1070, Minguez2008 lines 73–86), none shared. Largest share of citations: [ShortProof], a code repository (53 of 69); largest published share: BellaicheChenevier2009 (4 of 16). Contents: the added Layer 8 is a set of comparison sections placed last, matching no source's table of contents; compared with BellaicheChenevier2009 ch. 1: independent.

Research link: Layer 8 compares the route's objects with the conjugate self-dual Galois representations of unitary groups (Chenevier and Harris 2013), Bloch–Kato Selmer groups and Taylor–Wiles data. 6.5 is stated as an analogue of the Ribet-method bounds of Bellaïche and Chenevier (2009, Theorem 1.5.5) and Urban (2001, Theorem 3.5). Rests on README 6.5, 8.1, 8.8 and BellaicheChenevier2009 line 1462, Urban2001 line 1065.

## Not verifiable

- Chenevier and Harris (2013), cited in 8.1's *Origin*: not in the sources cache and not fetched. 8.1 (c) rests on GaloisRepresentationsOfUnitaryEigenforms §10.4, which was checked instead.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit, cited 53 times. The family index (`TauCetiRoadmap/ShortGRH/README.md`, lines 14–24) describes it as a formal proof of the Riemann hypothesis. The headline theorems are marked "particular to this proof".
