# Review of HilbertModularForms (pull request #5162 at 5556c3e)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1182 changed lines since `d53a00b`. Every added section (§§2.8, 2.9, 3.6, 5.7, 6.5–6.7, 7.8, 7.9), the changed needs paragraph of §2.7 and the new list entries were read in full; their Checks and worked values recompute correctly, every cited Tau Ceti and Mathlib declaration exists at the pins and says what the text says, and the new Dasgupta–Kakde locators match the source. One finding blocks: the cusps of `Γ₁(𝔫)`-level and their constant terms at every cusp now have two owners in this pull request, HilbertModularForms §6.7 (at `U = K₁(𝔫)`) and OrdinaryAutomorphicFormsAndModularityLifting §2.13, and neither cites the other. There are five small corrections (one about untouched Layer 0 text, for a separate pull request) and one format note; nothing is left for a human to decide beyond one licence fact.

## R01 (P2) — The pull request gives the cusps of `Γ₁(𝔫)`-level, with their constant terms at every cusp, two owners: HilbertModularForms §6.7 and OrdinaryAutomorphicFormsAndModularityLifting §2.13, and neither cites the other

An implementer meets two independent constructions of the same cusp set, the same transformation law of constant terms under the upper triangular group and the same kernel description of cusp forms, in two normalisations and with no stated comparison, while the description tells the reader there is only one.

§6.5 identifies the component groups at `K₁(𝔫)` with `Γ₁(𝔫)_{rep c}` (README line 1889), and §6.7 defines `Cusp(U) = B⁺(F)\G_f/U` for every compact open `U` (line 2077), decomposes it as `⊔_i C(Γ_{g_i,U})`, gives `a_0(H, bxu) = ν_k(b)⁻¹ a_0(H, x)` and proves that `S_k(U)` is the common kernel of the constant terms (lines 2103–2168); *Owned here* claims "the cusps of an arbitrary compact open level with their constant terms (§6.7)" (lines 3509–3510). In the same pull request OrdinaryAutomorphicFormsAndModularityLifting §2.13 (its README line 316) claims, "in every weight `k ≥ 1`, the cusps with their enumeration and admissibility, the normalised constant terms at every cusp", with `cusps(Γ_{1,λ}(𝔫)) = Γ_{1,λ}(𝔫)\GL₂⁺(F)/B⁺` (line 320) and the invariance and kernel statements (line 326); its `Γ_{1,λ}(𝔫)` is this roadmap's `Γ₁(𝔫)_𝔟` at `𝔟 = t_λ𝔡`. Neither README cites the other for cusps: that README never names HilbertModularForms, and this one names it only for ordinary and `p`-adic forms (line 3640). The description says the opposite: "HilbertModularForms keeps its own range … and states nothing about `Γ₁`-level cusps."

OrdinaryAutomorphicFormsAndModularityLifting is earlier in the merge order, so it is the owner of the `Γ₁(𝔫)`-level statements. The smallest repair here: add to §6.7 a clause for `U = K₁(𝔫)` stating the comparison with OrdinaryAutomorphicFormsAndModularityLifting §2.13 (`Cusp(K₁(𝔫))` with its `cusps(𝔫)` through `𝔟 = t_λ𝔡`, and `a_0(H, ·)` with its `c_𝒜(0, ·)` up to the explicit normalisation factor between the two slashes), cite §2.13 in §6.7's *Needs* and under *Exact supplier contracts*, and keep the general-`U` statements as this roadmap's, saying in one clause how they differ. Alternatively, one clause in §6.7 can leave the `Γ₁(𝔫)`-level enumeration and normalised constants to that section. Either way the description's sentence changes with it.

## C01 — §2.7's *Needs* line no longer records the transport through §§6.1–6.2 that its definition uses, and listing it would close no cycle

After the change the paragraph ends "finite-level comparison; §5.2." (line 663), and the Layer 6 sentence stands outside it (lines 665–666). But the definition of `M_k(𝔫,η;R)` still reads "Transport both laws to tuples through §6.1–§6.2" (lines 618–619). Moving the whole Layer 6 sentence out was needed only because "Layer 6" includes §6.5. Listing §§6.1–6.2 creates no cycle: §6.1 rests on §§1.2, 1.5, and §6.2 needs §§0.3, 2.3, 2.5, 3.3, 6.1, none of which needs §2.7 or §6.5. Would end the line "finite-level comparison; §§5.2, 6.1–6.2." The open tree-wide pull requests (#4172 and the others of C03) instead move this transport into a new Layer 6 section. Whichever merges second reconciles the two.

## C02 — §7.9 defines an integral lattice of forms and its Hecke algebra, which §5.7 assigns to other roadmaps

§7.9 (lines 2603–2604) defines `S_{𝒪_L}`, the cusp forms with all `c(𝔪, ·)` in `𝒪_L`, proves it is a lattice, and defines `𝕋_{𝒪_L}`. §5.7's *Scope* bullet (lines 1627–1630) says that "integral lattices … are those of NoncommutativeAndEquivariantIwasawa §F.5 and of IntegralIwasawaTheory §9.3". On parallel weight `k ≥ 2` the two sentences claim the same object. Would either say in §7.9 that on that range `S_{𝒪_L}` is the `ψ`-part of the supplied positive-coefficient lattice (and cite it), or narrow §5.7's sentence to the lattices those roadmaps build.

## C03 — Eight open pull requests conflict with this one in this README, and each adds a different §6.5

#4172, #4186, #4189, #4349, #4355, #4396, #4628 and #4629 change `TauCetiRoadmap/HilbertModularForms/README.md` and `TauCetiRoadmap/AdelicAlgebraicGroups/README.md`, and their heads do not merge with this one. Each adds a HilbertModularForms §6.5 "Finite nebentypus on classical tuples" (the tuple transport of §2.7 moved into Layer 6) and an AdelicAlgebraicGroups §5.4 "Local factors of congruence levels", while this pull request adds a different §6.5 here and the AdelicAlgebraicGroups §5.4 that §§6.5–6.6 cite. The second to merge renumbers its addition and its citations. The description notes the overlap but not which is rebased on which. Would state the order.

## C04 — Two sentences of the description do not match the head

"HilbertModularForms … states nothing about `Γ₁`-level cusps": §6.5's `K₁(𝔫)` clause and §6.7 cover them (R01). "HilbertModularForms 6.5–6.7 cite AdelicAlgebraicGroups 5.4 (new here) beside sections it already cited": §6.7 cites AdelicAlgebraicGroups §§3.1 and 3.6, not §5.4, and §§6.5–6.6 also cite its §5.2. This roadmap cited none of §§3.1, 3.6, 5.2 before, and GlobalNumberFields Layer 1 (§§2.8, 6.5) and IntegralIwasawaTheory §9.3 (§5.7) are new citations too. Would read: "HilbertModularForms §§6.5–6.6 newly cite AdelicAlgebraicGroups §§5.2 and 5.4 (5.4 new here), §6.7 its §§3.1 and 3.6, §§2.8 and 6.5 GlobalNumberFields Layer 1, and §5.7 names IntegralIwasawaTheory §9.3."

## C05 — Untouched text: Layer 0 (§§0.1–0.3) names none of the Tau Ceti declarations that now realise it

At the pin, `TauCeti/NumberTheory/ModularForms/Hilbert/Domain.lean` has `TauCeti.HilbertModularForm.UpperHalfSpace`, `gl2Pos`, `entry`, `det₀`, `NumberField.InfinitePlace.toGLReal` and the action on `UpperHalfSpace`. `Holomorphy.lean` has `IsHolomorphic`, `tracePairing` and `expTrace`. `Slash.lean` has `Weight`, `IsParallel`, `top`, `m`, `slashFactor` and the `SlashAction`. The new §6.7 already uses `gl2Pos` as `GL₂⁺(F)`. §§0.1–0.3 would each gain an *In Tau Ceti:* line naming them, in a separate pull request; this does not block.

## N01 — §3.6's second Check uses §§1.4, 4.3, 5.2 and 7.2, which its *Needs* line (line 1131) does not list; marking them "used by the Check only" would keep the dependency record exact.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.7 *Needs* (changed) | graph with §§6.1–6.2 added | 6.1 → 1.2, 1.5; 6.2 → 0.3, 2.3, 2.5, 3.3, 6.1; none reaches 2.7 or 6.5 | no cycle; edge unrecorded | C01 |
| §2.8 signs, `χ([(x)]) = ∏ sgn_w` | ℚ(√5), 𝔫=(3) | w order 8 in 𝔽₉^×, w⁴≡−1; units ≡1 mod 3 have norm +1; #Cl=8·4/16=2; nontrivial χ: sgn −1 at both | holds | none |
| §2.8 parity obstruction | ℚ(√5), 𝔫=(2); 𝔽₂; ℚ(√6) | w³=2+√5≡1, N=−1 ⇒ 1=−1; ψ([(√6)])=−1 ⇒ odd k₀, matching §5.2's Check | holds | none |
| §2.9 criterion and rate | μ=w/√5; μ=1/√5 at (it,it²) | conjugates 0.7236, 0.2764, Tr 1 ⇒ δ=1, rate e^{−2πt}; e^{2π(t²−t)/√5}→∞ | holds | none |
| §3.6 determining set, `B` | ℚ(√5), 𝔫=(5w−2); weight 0; odd weight | dim M₂=1+2=3; norms ≤4: 𝒪, (2) ⇒ B≥4; weight 0 needs constants; odd weight: space 0 | holds | none |
| §3.6 unit law, k=(2,4) | ε=w² | ∏ε^{k+m−1}=N(ε)^{k₀−1}∏ε^{−m}=σ_{w₁}(ε)^{−1}≠1; normalized coefficient invariant | holds | none |
| §5.7 product ⋆ | 𝔟=𝔡 over ℚ(√5), E₂⋆E₂ | (𝒪): 120+120=240; (2): 2·600+120²=15600=240·65 (E₄); without constants 0, 14400 | holds | none |
| §5.7 `T_𝔮` constants | E₂ at (2); weight 0; 𝔮∣𝔫 cosets (1 b;0 δ) | 1+4=5, 600=5·120; (N𝔮+1)/N𝔮 ⇔ central law; (N𝔠/N𝔟)N𝔮N(δ)⁻¹=1 | holds | none |
| §5.7 `V_𝔮` vs §7.1 | 𝔮=(π), π≫0 | N(π)⁻¹ f∣diag(1,π)⁻¹ = ∏σ(π)^{−m} f(πz), §7.1's formula | holds | none |
| §6.5 products | k,k′; parallel 2 at g_c | exponent gap 1−d; ∣t_c∣N(rep c)²=N(rep c); d₁+d₂ symmetric ⇒ associative | holds | none |
| §6.5 central action | a∈F^×; w∈Z_U, U=GL₂(𝒪̂) | ∣N(a)∣^{−(k₀−2)}N(a)^{k₀−2}=sgn N(a)^{k₀}; ⟨w⟩=(−1)^{k₀} kills odd k₀ | holds | none |
| §6.5 `K₁(𝔫)` laws | ℚ(√5), 𝔫=(3), γ=w·1 | η₃(d)=1 iff d square; component law −f, scalar law (−1)^{k₀}f: agree iff k₀ odd | holds | none |
| §6.6 cosets, change of level | GL₂(𝒪̂)⊇K₀(2); K₀(3)⊇K₁(3) | index 5, units equal ⇒ ×5; 8/8 ⇒ ×1; K₁ at 𝔮∣𝔫: b≡0 mod ϖ, index N𝔮 | holds | none |
| §6.6 adjoint factor | U=K₀, g=diag(1,ϖ)⁻¹; k₀=4, N𝔭=4 | ∣det g∣=N𝔭; 16·ρ(ϖ)=⟨ϖ⟩⁻¹ ⇒ ⟨[𝔭]⟩⁻¹T_𝔭, as §5.5 | holds | none |
| §6.7 class invariant | ℚ(√10): 1, diag(t,1), diag(1,t), diag(t⁻¹,t) | (1,1), ([𝔭],1), ([𝔭],[𝔭]), (1,[𝔭]); 4 cusps = h⁺h | holds | none |
| §6.7 weight-0 `∣det x∣_f^{−1}` | γ=diag(2,1) | 1∣₀γ=N(det γ)^{−1} cancels ∣det γ∣_f^{−1}; constant 1 gives 1/4≠1 | holds | none |
| §6.7 at `U = K₁(𝔫)` | against OAF §2.13, 𝔟=t_λ𝔡 | both: cusps = Γ\GL₂⁺/B⁺, B⁺-law, kernel criterion; no citation either way | two owners | R01 |
| §7.8 old plane | basis (ιf, V_𝔭f) | U(ιf)=aιf−eV_𝔭f, U(V_𝔭f)=ιf ⇒ (a 1; −e 0), charpoly X²−aX+e (Tau Ceti, c=1) | holds | none |
| §7.8 Checks | E₂ at (2); 31.1-a at (2) | (X−1)(X−4), f₄: constant 0, c((2))=480; X²+3X+4, disc −7, ∣α∣=2 | holds | none |
| §7.8 depth | e=3, 𝔭∤𝔪 | minimal polynomial X²(X²−aX+ε); kernel spanned by x₀−ax₁+εx₂ | holds | none |
| §7.9 pairing | S₂(31.1); M₂(𝒪) over ℚ(√5); V=0 | 𝕋=ℂ, S_ℤ=ℤf, (m,nf)↦mn; T_𝔪↦σ₁(𝔪) ↔ E₂/120; zero algebra, no characters | holds | none |
| §7.9 integral duality | 𝕋_{𝒪_L}⊗ℂ; double dual | flatness ⇒ injective into End_ℂ(S); f.g. torsion-free over Dedekind ⇒ reflexive | holds | C02 |
| DK-BS locators (§§2.8, 5.7) | (90)–(91) p. 45; §7.2.6 p. 46; (92) p. 47; (97) p. 48 | printed pages match; sign law, level raising, `T_q` constants match U, V, T^χ | verified | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | GL2AutomorphicRepresentationsAndTransfer R16.1, finite-level comparison | yes, R16.1.6 on main | yes: K_f-fixed adelic functions, central character | citation unchanged |
| §2.8 | GlobalNumberFields Layers 1, 2, 7, 9 | yes (Completed) | yes: signs, moduli/ray class groups, ray-class dictionary, characters | |
| §5.7 | NoncommutativeAndEquivariantIwasawa §F.5 | yes, on main | yes: hilbertQExpansion, ideal dictionary, Hecke operators, k≥2 | comparison only |
| §6.5 | AdelicAlgebraicGroups §4.2 | yes | yes: SL₂ strong approximation | |
| §6.5 | AdelicAlgebraicGroups §5.2 | yes, *number-field-congruence-levels* | yes: K(𝔫)⊆K₁(𝔫)⊆K₀(𝔫) | |
| §6.5 | AdelicAlgebraicGroups §5.4 | yes, added in this pull request | yes: Γ_{g,U} laws, component bijection, ray class at K(𝔫) | |
| §6.5 | GlobalNumberFields Layers 1, 7 | yes | yes: sign surjectivity, `rayClassQuotient` | |
| §6.5 | GL2AutomorphicRepresentationsAndTransfer R16.1.6 | yes | yes: restriction isomorphism | |
| §6.6 | AdelicAlgebraicGroups §5.4 | yes | yes: *Changing the level at one prime*, q+1 / q cosets | K₁ case derived here |
| §6.7 | AdelicAlgebraicGroups §3.1 | yes | yes: G(𝔸)=P(𝔸)K, GL₂ with K_v=GL₂(𝒪_v) | finite part |
| §6.7 | AdelicAlgebraicGroups §3.6 | yes | yes: finitely many Γ-classes of parabolics | alternative route |

- Previous review (of pull request #1724, accepted) left no open finding; nothing to re-check.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with eleven `declaration uses sorry` warnings and nothing else; the change touches no Lean. Gate: every check passed.
- Dependency check: `depcheck: 34 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the three folders.
- Library: all 131 cited Mathlib and Tau Ceti names exist at the pins; about 60 signatures opened (for example `residueSignRayClass`, `rayClassQuotient_ofCompletion_neg_one`, `map_det_principalLevel`, `invariantsHecke_comp`, `stabilizerWeightedPairing_heckeOperator`, `exists_raisesDegree_mul_integralGL`, `degeneracyHeckeMatrix`, `sturm_bound_finiteIndex`, `bounded_cusp_support_is_positive`) and agree with the README's descriptions.
- Source locators: five in Dasgupta–Kakde, *On the Brumer–Stark Conjecture*, arXiv v3 (§7.2.4–§7.2.8, pp. 45–48), and Dembélé–Voight (7.10) p. 37, (7.13)–(7.14) p. 38, checked against the text; of the seeded sample, §§2.7, 5.7, 6.5, 6.6, 7.8 fall in changed text (rows above), the others in untouched text.
- Overlap check: read BianchiModularForms, HilbertModularSurfaces, SiegelModularForms, LFunctions, ModularForms, MaassForms (main), PadicFamilies §5.9a, IntegralIwasawaTheory §9.3, NoncommutativeAndEquivariantIwasawa §F.5, OrdinaryAutomorphicFormsAndModularityLifting §§2.13–2.15; shared: `Γ₁(𝔫)`-level cusps and constants with OrdinaryAutomorphicFormsAndModularityLifting §2.13 (owner it, earlier in order: R01); integral lattice with IntegralIwasawaTheory §9.3 / §F.5 (C02); HilbertModularSurfaces defers cusps here.
- Source independence: 9 passages compared with 3 sources (changed passages only: §§2.8, 5.7 prose against Dasgupta–Kakde arXiv:2010.00657 §7.2; added text against arXiv:2010.00650 and Dembélé–Voight), no run of 8 shared words; largest share dembele-voight, about 20 locator mentions; arrangement not compared, no layer added, removed or reordered.
- Research link: the new sections are the classical inputs (nebentypus signs, normalised expansions, Hecke and level-raising constant terms, integral Hecke duality) that Dasgupta–Kakde, *On the Brumer–Stark Conjecture* (2020), §7.2, use for group-ring-valued Hilbert modular forms; rests on the README and that source.

## Not verifiable

- The description's statements about `gen_umbrella.py`, `check_roadmap_topics.py` and `check_roadmap_areas.py` outputs: tool runs outside the head.
- Agreement of arXiv:2010.00657v3's numbering with the published version: only the arXiv text was read; the README says its locators are those of v3.

## Source issues

- none

## For the human reviewers

- **Licence.** The description says the list of sections came from surveying an external Lean repository (liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull request 12); this pull request adds no Lean, and the README names only Mathlib and Tau Ceti declarations.
