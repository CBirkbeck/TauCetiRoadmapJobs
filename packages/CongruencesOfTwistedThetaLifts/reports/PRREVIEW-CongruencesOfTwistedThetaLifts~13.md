# Review of CongruencesOfTwistedThetaLifts (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/CongruencesOfTwistedThetaLifts/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 611 changed lines since `30bd232`. The new Layer 8 (8.1–8.9), the comparison added to the Conventions, the eleven paragraphs headed "In standard terms", the corrected method sentence of 4.1 and the remarks added to 4.1, 4.2 and 5.3 were recomputed statement by statement and read against the supplier sections they cite, at this head and on main; every identification and implication holds as stated, and every layer and item of the merge-base README is kept under its id. Accepted, with two small corrections (one imprecise sentence in 8.8 (b) and 4.3, one omission in the pull request's description) and two format notes, none blocking. One scope fact about the family is listed for the human reviewers; the change does not alter it.

## C01 — The sentence on what Taylor–Wiles places record leaves out the prime-norm condition

8.8 (b) (line 2134) says that Taylor–Wiles places "record only `ℓ^ν | q_{w_j} − 1` and that no two of the places are equal or conjugate", and the paragraph "In standard terms" of 4.3 (line 1125) opens the same way. Taylor–Wiles places are Frobenius data (4.3; GaloisRepresentationsOfUnitaryEigenforms §9.1), and a Frobenius datum is at a place of prime norm (Conventions, line 106). That is the one condition 8.8 (a) must assume of a Taylor–Wiles datum, whose places only split over `F` with `Nv ≡ 1` modulo `ℓ^ν` (PotentialAutomorphyInfrastructurePartII §4.1). A reader who compares the two notions from (b) alone misses the condition under which the passage from data to places works. Adding "that the places have prime norm" to both sentences makes them exact.

## C02 — The description does not say that this roadmap gains six suppliers

The description lists the suppliers gained by SecondMomentsOfPoincareSeries, AbelianSchemesWithThetaStructuresAndTheirCohomology, CompositeThetaLiftsAndShortForms and ThetaFunctionsAndUnitsOfCMLattices, and for the others says only that each comparison rests "on the general roadmaps that own the standard object". For this folder the head cites six roadmaps that the README at the merge base does not name, all on main. A sentence such as this would state it: "CongruencesOfTwistedThetaLifts gains, for Layer 8 and the paragraphs that cite it, the suppliers ArithmeticGaloisRepresentations §7.4, CrystallineRepresentationsAndKisinModules §7.2, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.26, GlobalGaloisDeformations §8.6, PotentialAutomorphyInfrastructurePartII §§3.3, 4.1 and ProfiniteCohomology §9.6."

## N01 — Two new source citations carry no locator

In the paragraph "In standard terms" of 6.5 (lines 1531–1532), "(Bellaïche and Chenevier (2009); Urban (2001))" would read better with the results meant: Theorem 1.5.5 of the first and Theorem 3.5 of the second. The *Origin* of 8.1 (line 1805) would likewise take the theorem of Chenevier and Harris (2013) that gives `r^c ≅ r^∨ ⊗ ε^{1−n}`.

## N02 — 8.5 (b) could name Mathlib for `Ext¹_{O[G]}(O, B^d) = H¹(G, B^d)`

The identification at line 2017 is Mathlib's `groupCohomologyIsoExt` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean`, line 202). Naming it there and in the supplier contracts would tell an implementer where it comes from.

## Verified sound

Earlier remarks at this same head: the correction asking the description to mention the corrected method sentence of 4.1 is repaired (the description now lists "CongruencesOfTwistedThetaLifts 4.1: a method line said that the cocycles single out representatives of classes …"); the remark on the prime-norm condition (C01), the one on the six suppliers (C02) and the two format notes are not repaired and are kept.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| Conventions: weak versus literature attachment | GRoUE §10.2 (b), (c) read; literature notion (all but finitely many places) against §10.2 (prime-norm places) | all but finitely many places ⊇ all but finitely many prime-norm places, so (b) applies: attached = conjugates of `r₀` | holds |
| 1.1 In standard terms | GRoUE §10.3 (a), (b), (d); SelmerBounds §6.1 (a) both directions | finite type ⇔ `r(I_A)` finite, resp. potentially crystalline; converse of §6.1 (a) needs potentially crystalline, as the paragraph assumes | holds |
| 1.2 In standard terms, 8.1 (a) | `R = 1 ⊕ χ`, `t′ = 2`; `cyc` in place of `χ`; `t′ = 0` | `R^c = 1 ⊕ χ`, `R^∨ ⊗ χ = χ ⊕ 1`: equal; `R^∨ ⊗ cyc = cyc ⊕ cyc² ≠ 1 ⊕ χ`; `t′ = 0`: `R^c ≅ R^∨` | holds |
| 8.1 (b) | pairing `⟨R(g)v₁, R(g^c)v₂⟩ = χ(g)^{t*}⟨v₁, v₂⟩` | `⟨v₁, R(g^c)v₂⟩ = χ(g)^{t*}⟨R(g)⁻¹v₁, v₂⟩`: `v₂ ↦ ⟨·, v₂⟩` intertwines `R^c`, `R^∨ ⊗ χ^{t*}`; agrees with ArithmeticGaloisRepresentations §7.4 | holds |
| 8.1 (c), 2.1 In standard terms | `n = 1`; constant form, `n = 2` | `n = 1`: `H_{w̄} = X − t₁⁻¹`, `R^c ≅ R^∨`; `n = 2`: `1 ⊕ χ` against `(1 ⊕ cyc) ⊗ cyc⁻¹ = χ ⊕ 1` | holds |
| 8.1 Check | `[[1, z(g)], [0, χ(g)]]` | commute ⇔ `z(g)(χ(h) − 1) = z(h)(χ(g) − 1)` ⇒ split; span is 3-dimensional, `tr(E₁₂X) = 0` on upper triangular `X` | holds |
| 8.2 (a), (b) | `q = 2`, `f = 2`, `Q = 4`; `q = 2`, `f = 1` | exponents `a₀`, `2a₀` mod 3, two embeddings of `𝔽₄` over `𝔽₂`; `Q − 1 = 1`: every `a` an exponent, `Kum` trivial | holds |
| 8.2 (c) | `c = X² + X + 1` over `𝔽₂`; control `c = X − ω` (not over `k_w`) | `a = 1, 2` give the same product `(X − T(ω))(X − T(ω²))`; control gives different polynomials | holds; hypothesis needed |
| 8.3 (a), (b); 1.3, 2.8 In standard terms | ranks and traces; roles of 1.3 (4) | ranks `r_O + t_O = n_O`; trace `ψ_ϑ tr R + Σ_{e<t_O} χ^e` on both sides; `ψ_ϑ` invertible, so `tr R = tr R′` | holds |
| 6.9 In standard terms | 8.3 with `O ↔ V′` exchanged (6.8: `μ_O = μ_{V′}ϑ`, `R` for `(V′, z)`) | `t_{V′} = n_O − r_O = t_O`; twist becomes `χ_O`; `ψ_ϑ` character for `Q(ϑ)` with no place above `ℓ` (4.1 (4)) | holds |
| 8.4 (a), (b); 1.5 In standard terms | coboundary `(ρ(g) − 1)y₀` at `γ`; `μ = 0` | `(ζ − 1)y₀ = 0 ⇒ y₀ = 0`: injective; representative `z − ∂((ζ − 1)⁻¹z(γ))`; `μ = 0`: both lengths `0` | holds |
| 8.4 (c), (d); 6.5 In standard terms | idele `x` supported above `ℓ`; `x` a unit at `w ∉ Q ∪ Q̄` | `x/x̄` supported above `ℓ`, resp. unit and `≡ 1` at `Q`: `η = 1`; `ψR = R` on `D_v`, `v ∣ ℓ`; 6.5: `t′ = t_V` odd, `t* = t′ − 1` | holds |
| 8.5 (a); 3.1 In standard terms | `c̃(h(g − 1))`; `G` trivial | `c(hg) − c(h) = ρ(h)c(g)`: `O[G]`-linear; `G = 1`: `I = 0`, no nonzero cocycle | holds |
| 8.5 (b) | `a ∈ 𝔨` on `B^d ⊕ O·1̃`; `Y = ∅` | `v + λ1̃ ↦ λc̃(a)`; coboundary `c̃(a) = ρ(a)y₀ = 0`; `Y = ∅`: `𝔨 = O[G] ⊄ I`, so the hypothesis is needed | holds |
| 8.5 (c) | `𝔐 = ⊕ ϖ^{a_i}Oe_i` | `𝔐 ∩ ϖ^{μ₂}N ⊆ ϖ^{μ₁}𝔐` for `μ₂ ≥ max a_i + μ₁`; `u(g) ≡ u(h)` mod `ϖ^{μ₂}` gives `c(g) = c(h)` | holds |
| 8.6 (a), (b); 4.1, 4.3 In standard terms | `e = 0`; `ν = 0`; `ℓ = 2` | `e = 0`: no nonzero coboundary, map injective; `ν = 0`: zero modules; `ℓ = 2`: `(z + z^c)/2` undefined, (b) rightly assumes `ℓ` odd | holds |
| 8.6 (c) | `e = 1` | `(c·z)(g) = χ(c)z(cgc) = −z^c(g)`; `+` part is where `c` acts by `(−1)^e`, as Idelic §11.3 (b) (`−` part: `(−1)^{e+1}`) | holds |
| 8.6 Check; 4.1 method sentence | odd coboundary; `cyc(G_E) ⊇ 1 + ℓ^{k₀}ℤ_ℓ` | `z = z^c = −z ⇒ 2z = 0 ⇒ z = 0` (`ℓ` odd); `(1 + ℓ^{k₀})^e − 1 ≠ 0` of finite valuation: nonzero coboundary for large `ν` | holds |
| 4.1 In standard terms (`e = 0`) | Idelic §11.3 (a), (c) | `Sha_0 = Hom(Cl(E), O/ℓ^ν)`; `e > 0`: length between `len Ш¹^−` and that plus `Σ_{v∣ℓ} len H⁰(E_v, M_e)` | holds |
| 8.7 (a), (b); 4.2 Kummer remark | `E = F(√−1) = F(√−3)`; `c` on `M_e^*`; `ℓ = 2` | discriminants prime to 3, resp. 2: `E/F` unramified at finite places; `c = −1` on `Hom(M_e, μ)`; `ℓ = 2`: `−1 = 1`, oddness needed; `n·ψ_𝔴(g)/ℓ^ν = 𝔴(g)(n)` | holds |
| 8.8 (a) | `ℓ = 3`, `ν = 1`, `Nv = 7`, `v` split | `q_ṽ = 7 ≡ 1` mod 3; one `ṽ` per `v`: distinct, not conjugate; `Nv ≡ 1` mod `ℓ` excludes `v ∣ ℓ` | holds |
| 8.8 (b), 4.3 In standard terms | definition in the Conventions and GRoUE §9.1 | three conditions (prime norm, distinct and non-conjugate, congruence); the sentence lists two | C01 |
| 8.9 (a), (b); 5.3 sentence | `Y_u = ∅`; two systems, `n = 1` | both algebras `0`; span `ℤ̄_ℓ(1,1) + ℤ̄_ℓ(a,b)`, `a ≠ b`: open; indicator `(𝔣 − a′)/(a − a′)` scaled by `ℓ^k` into the image | holds |
| 8.9 (c) | `n = 2`; congruent `x₀`, non-congruent `x` | coefficients `−t₁`, `q·t₂`: `X² − (q + 1)X + q`; indicator: factor `x″ = x₀` vanishes, value `1`; `𝔡_π(x) = 0`, value `0` | holds |
| Summary paragraph on the standard theory | against 8.3 (a), 8.4 (c), (d) | (5): complement of `χ^e`, `e < t`, up to `ψ_ϑ`; (2), (3): bounds for relaxed Bloch–Kato groups of twisted lattices | holds |
| Headlines 2.8, 4.3, 6.5, 6.9, 7.3 | `Suggested.lean` docstring | five headlines unchanged by the diff; each named as not statable, with the missing carrier | unchanged |

- Source locators checked against the text: BellaicheChenevier2009 line 1462 (Theorem 1.5.5); Urban2001 lines 1057–1065 (Theorem 3.5); Minguez2008 line 73 (Théorème 1, for 2.8). Sampled targets 1.1, 1.5, 2.8, 4.2, 4.3, 5.3 are in the table; 3.7 was read for 8.5 (b) (hypothesis 1 gives the block sum with `ξ_0 = 1`); 3.5, 3.6, 4.4, 5.5, 6.3, 6.7, 7.1, 7.2 lie in text the diff neither touches nor affects, and their only source is the formal proof.
- Library opened at the pins: Mathlib `groupCohomologyIsoExt` (`Mathlib/RepresentationTheory/Homological/GroupCohomology/Basic.lean:202`); Tau Ceti `kummerMap` (`TauCeti/FieldTheory/GaloisCohomology/Kummer.lean:250`).
- Cross-roadmap citations resolved: 30 sections. At this head: GaloisRepresentationsOfUnitaryEigenforms §§1.2, 1.3, 1.6, 2.1, 7.4, 9.1, 10.1–10.4, 10.7; IdelicReciprocityCountsAndCyclotomicClassGroups §§1.3, 1.4, 4.5, 11.1, 11.3; SelmerBoundsForAnticyclotomicTwists Conventions, §§1.1, 6.1; CrystallineRepresentationsAndKisinModules §7.2; AdelicUnitaryGroupsAndAlgebraicModularForms §§3.1, 6.3. On main: ArithmeticGaloisRepresentations §7.4, FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.26, PotentialAutomorphyInfrastructurePartII §§3.3, 4.1, GlobalGaloisDeformations §8.6, ProfiniteCohomology §9.6.
- Record: the merge base has Layers 1–7; the head keeps every id and heading and adds Layer 8. The 9 deleted lines are 8 rewrapped sentences and the corrected method sentence of 4.1. No other roadmap cites a Layer 8 id of this roadmap. No file outside the family's folders changes.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 391 edges, 0 problem(s)`. The six roadmaps named in C02 are all on main.
- Elaboration: `lake env lean` on `Suggested.lean` (unchanged by the diff) exits 0 with no message. The file declares nothing, so there is nothing for `#check` or the one-tactic probe.
- Pull request text: title and description read against the head; "No `Suggested.lean` or `metadata.toml` is touched" and the entry on 4.1 hold for this folder; C02 is the one omission.
- Overlap check: read GaloisRepresentationsOfUnitaryEigenforms, SelmerBoundsForAnticyclotomicTwists and the ShortGRH index (on main and at this head), and the scope of CongruenceModulesOfThetaLifts, LengthBoundsInPadicFamilies and SelmerLengthBoundsAndLocalLifting (open); Layer 8 compares only this roadmap's own notions (1.2, 1.3, 1.5, 3.1, 4.1–4.3, 5.3) and cites each standard object, and the comparisons of attachment, local conditions, crystalline relations and odd classes, from its owner; nothing shared.

Source independence: changed passages only; 3 passages compared with 3 sources (BellaicheChenevier2009 lines 1458–1470, Urban2001 lines 1055–1067, Minguez2008 lines 70–76), none shared; largest share of the locators [ShortProof], a code repository (53 lines of citations), largest published share BellaicheChenevier2009 (4 citations); contents: the added Layer 8 follows the roadmap's own notions in the order of Layers 1 to 5 and matches no source's table of contents: independent.

Research link: Layer 8 relates the route's objects to the conjugate self-dual Galois representations of unitary groups (Chenevier and Harris 2013), Bloch–Kato Selmer groups and Taylor–Wiles data; 6.5 is stated as an analogue of the Ribet-method bounds of Bellaïche and Chenevier (2009) and Urban (2001). Rests on README 6.5, 8.1, 8.4, 8.8 and Urban2001 line 1065.

## Not verifiable

- Chenevier and Harris (2013), cited in the *Origin* of 8.1: not among the texts held; 8.1 (c) rests on GaloisRepresentationsOfUnitaryEigenforms §10.4 and on 2.1 (b), which were read instead.
- Ownership against open pull requests was checked only for the roadmaps named in the overlap line.

## Source issues

- none

## For the human reviewers

- Scope (unchanged by this pull request): the README's main reference is [ShortProof], a Lean repository at a fixed commit (README References), and its Summary opens with the Riemann hypothesis for Dirichlet `L`-functions; the *Origin* lines of the headline theorems 4.3 and 6.9 read "particular to this proof".
- Not tested: the wording of Layers 1–7 against [ShortProof], the source with the largest share of the locators, was outside this review of the change; Layer 8 is stated not to be part of that proof.
