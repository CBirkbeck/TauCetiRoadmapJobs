# Review of AlgebraicGromovWittenTheory (pull request #1998 at 5aa032e)

**Verdict:** accepted

**Summary.** Accepted: a full re-read of the folder found no false statement, no unsupported result and no unsound dependency; every Check was recomputed and every source locator of the sample (and the rest of the paper locators) was read at its place. There are four small corrections (an ambiguous supplier sentence, two locator labels, an unclear sentence in 0.2, and the stable-type hypothesis of the divisor and dilaton equations left implicit) and three format notes, none blocking. Two licence facts are left for the human reviewers.

## Previous findings

- The previous review, of `fcd2977`, raised no finding. Its one earlier repaired point (the third Check of §1.2, README lines 222–225: "changes the period of `Qⁿ` from `n` to `2n` and leaves its exponent and coefficient fixed") is unchanged at this head and still true: `n ≤ 3/2 ⇔ 2n ≤ 3 ⇔ n ∈ {0,1}`.

## C01 — The supplier sentence "Layer 3 proves the valuative theorem for stable maps" stands inside the StableReduction contract, where it reads as a claim about that roadmap

In the supplier contracts, in the StableReduction bullet (line 1355), a reader takes "Layer 3" to be StableReduction Layer 3. That layer is prestable, semistable and pointed curves, and StableReduction's own scope section says it does not prove separatedness or properness of a moduli object for stable maps and leaves the valuative theorem to a separate roadmap. The intended meaning is this roadmap's §3.3, as §3.3 itself says ("Use StableReduction Layer 9 and map stabilization in Layer 11"). Writing "Layer 3 of this roadmap (§3.3) proves the valuative theorem for stable maps from these" removes the ambiguity.

## C02 — Two locators carry the wrong label

In §4.5 (line 601), "Behrend 1997 (invariants), Props. 6–9": in arXiv v1 item 6 is a Theorem (behrend-1997 line 198), item 7 a Lemma (line 334), and only 8 and 9 are Propositions (lines 407, 444); the compatibilities are proved in the section "Checking the Axioms", pp. 7–15. "Thm. 6, Lemma 7 and Props. 8–9" would be right.

In §8.1 (line 936), "Source: Fulton–Pandharipande (48)–(49)" is given for the small product, but (48)–(49) define the product with all parameters (fulton-pandharipande lines 1949–1960); the three-point product is §10, (65)–(66), p. 47 (lines 2668–2702). §8.3 already cites (48)–(49) correctly for the big product.

## C03 — The criterion of §0.2 does not say which class is pushed forward

Line 145: "pairing `ev^*γ` with any proper pushforward of a complementary Chow class has degree zero." As written the pushforward has no map and `ev^*γ` is paired with a class on another space. The statement that §5.3 uses is: for `γ` numerically trivial on `X` and every `α` in the rational Chow group of the stable-map stack of dimension `codim γ`, `deg(ev^*γ ∩ α) = deg(γ · ev_*α) = 0`. Saying it that way gives an implementer the exact quantifier.

## C04 — The divisor equation of §6.3 is displayed without the stable-type hypothesis that §6.1 spells out

§6.1 states its exceptional case and §6.2 says "with the exact stable-type hypotheses"; §6.3 (lines 765–771) displays the equation with neither, relying on the Conventions paragraph on stable types. A reader who takes the display at face value in class zero gets a wrong value: for an elliptic curve `E`, `⟨τ₀(pt)⟩_{1,0} = −1/24` by the roadmap's own first Check of §4.3, while the displayed right side is `(pt·0)·⟨ ⟩_{1,0} = 0` (the type `(1,0,0)` does not exist); likewise `⟨H,1,H⟩_{0,0} = 1` on `ℙ¹` with `H·0 = 0`. The same holds for the dilaton equation: on `ℙ¹`, `⟨τ₁(1)⟩_{1,0} = χ(ℙ¹)/24 = 1/12` (Kontsevich–Manin 1998, (9)), while `2g−2+n = 0`. Adding "when the type `(g,n,β)` exists" to §6.3, and one of these values as a negative-control Check in §6.2 or §6.3, would make the two sections as explicit as §6.1.

## N01 — Code-font names that are declared nowhere

`MbarMap`, `Mpre`, `MbarMapCoarse`, `StableCurves.Mbar` and `RelativeSpaceOfMaps` are in code font but exist neither in `Suggested.lean` nor at the pins (the last two are proposed names of SchemeAndStackFoundations §4.15 and VirtualFundamentalClassPartII §9.1). One sentence saying that they are proposed names would let a reader tell them from the Tau Ceti declarations in the supplier contracts, which all exist.

## N02 — The `*Needs:*` of §2.3 and the Dependencies of Layer 2 disagree

§2.3 constructs stabilization but its `*Needs:*` (line 328) names only StableReductionPartII §§3.1–3.3, 3.11, while the layer's Dependencies (line 344) names StableReduction Layer 9 and omits the Layers 2–3 and SchemeAndStackFoundations §§1.18–1.20, 4.1, 4.14 that §2.1 uses. Listing the stabilization input (StableReduction §9.2, or the forgetting morphism of SchemeAndStackFoundations §4.15) in §2.3 would align them.

## N03 — "at positive Novikov order zero"

Summary, item 4 (lines 42–43): "specializes to the numerical Chow ring at positive Novikov order zero" is unclear; §8.2 says it plainly ("its Novikov-order-zero specialization is the ordinary product").

## Verified sound

| Statement | Instances | Roadmap side | Independent value | Result |
|---|---|---|---|---|
| §0.2 numerical descent (sample) | `γ` numerically trivial, `α` of dimension `codim γ` | degree zero | `deg(ev^*γ ∩ α) = deg(γ·ev_*α) = 0`; projection formula is VirtualFundamentalClass §2.5 (`f_*(f^*c ∩ α) = c ∩ f_*α`) | true; wording C03 |
| §1.1 classes and ample degree (sample) | `ℙ¹×ℙ¹`, `A=(1,1)`, bound 2; nef `(1,0)` | six classes; infinite slice | `a+b ≤ 2`: `(0,0),(1,0),(0,1),(2,0),(1,1),(0,2)` = 6; `(1,0)·(0,m) = 0` for all `m` | true |
| §1.1 Check, nonsplit quadric | `h₁²=Q₁`, `h₂²=Q₂`, `h₁h₂=p`, `Q₁,Q₂ ↦ s` | `H⋆H=2p+2s`, `H⋆p=sH`, `p⋆p=s²`, both associations `2s²+2sp` | `(h₁+h₂)² = Q₁+Q₂+2p`; `(h₁+h₂)h₁h₂ = Q₁h₂+Q₂h₁`; `(2p+2s)⋆p = 2s²+2sp = sH⋆H` | true |
| §1.2 Novikov ring (sample) | `ℙ¹`, `H = ℕ`, `N = deg` | `ℚ⟦Q⟧`; `δ_H(Q²)=2Q²` | pinned structure: `finite_lt` holds for every function `ℕ → ℚ`; `degreeDerivation` multiplies `Q^β` by `ℓ(β) = 2` | true |
| §1.3 independence of ample class (sample) | two ample `A, B` | comparable, cofinal | Kleiman (AlgebraicModuliForArithmeticGeometryPartII §1.7(iii)): both positive on the compact slice of the closed cone, so `c₁ω_A ≤ ω_B ≤ c₂ω_A` | true |
| §1.4 parameter topology (sample) | `(1−Q^βt)⁻¹`; `δ_H(Q²t³)` | `Q^{mβ}`; `2Q²t³` | geometric series; coefficientwise derivation; Mathlib `continuous_subst` has `[DiscreteUniformity R]` as the README says | true |
| §2.1 prestable stack | `(0,0)`, `(1,1)`; `r` extra marks | dimension `−3`, `1`; charts smooth of relative dimension `r` | `3g−3+n`; behrend-1997 lines 92–100 | true |
| §2.2 stable open locus (sample) | — | Behrend Lemma 1 | behrend-1997 line 86: stable curves form an open substack of the prestable stack | true |
| §2.3 Checks | `12‖3`; `(1,·)` with marked rational tail; `12‖∅‖34` | contracted to `Mbar 0 3`; marked at node; `12‖34` | special points on contracted components: 2, 2, 2 | true |
| §3.4 Checks | `(0,1,ℙ¹,1)`, `(0,3,ℙ¹,1)` | `≅ ℙ¹`; birational to `(ℙ¹)³` | vdim `−2+1+2 = 1`, `−2+3+2 = 3`; `⟨pt,pt,pt⟩_{0,1} = 1` | true |
| §3.5 gluing degrees (sample) | self-gluing `(0,3,0) → (1,1,0)`; `(1,1)×(1,1) → (2,0)`; `12‖34` | 2; 2; 1 | nodal cubic has automorphism group of order 2; swap of equal labels; none | true |
| §4.1 Checks | `ℙ¹` degree 1; `g=1`, `g=2` constant to a curve | ranks `3`; `1,1`; `1,2` (rank `−1`) | `h⁰(𝒪(2)) = 3`; `h⁰(𝒪), h¹(𝒪) = 1, g`; `d(1−g) = −1` | true |
| §4.2 global resolution (sample) | `ω_π(Σs_i) ⊗ f^*A^{⊗3}` | fibrewise ample; two-term resolution | behrend-1997 lines 165–187 (Prop. 5); VirtualFundamentalClassPartII §9.4 states exactly this hypothesis | true |
| §4.3 virtual dimension (sample) | general; `E` at `(1,1,0)`; `(0,0,ℙ²,1)`; CY3 | `(1−g)(d−3)+n+c₁·β`; `−λ₁`, `−1/24`; 2; 0 | `3g−3+n + d(1−g)+c₁·β`; `c₁(E^∨⊠T_E) = −λ₁` (km-1998 line 137); `−1+0+3 = 2`; `0` | true |
| §5.4 codimension and comparison | codim on `Mbar g n`; `ℙ¹`, `τ₁(H),H,1`; `ℙ²` degree 3, `g=1` | `c+d(g−1)−c₁·β`; `1−0 = 1`; locus 11, vdim 10 | `3g−3+n−vdim+c`; string gives `⟨H,H⟩_{0,1} = 1`, `g^{H1} = 1`; `1 + 10`, `0+1+9` | true |
| §6.2 dilaton (sample) | point, `⟨τ₁⟩_1`; `ℙ¹` `(1,0,0)` | `(2g−2+n)` factor; stable types assumed | km-1998 line 280; kock-psi-notes line 1608; `1/24`; excluded case gives `1/12 ≠ 0` | true under the convention; C04 |
| §6.3 divisor (sample) | `E`, `(1,0,0)`; `ℙ¹`, `(0,2,0)` | display with `τ_{−1} = 0` | km-1998 lines 238–245, eq. (12), same form; excluded cases `−1/24`, `1` | true under the convention; C04 |
| §6.4 scalar splitting | `a = ev_*A₁`, `b = ev_*A₂` complementary | `Σ g^{ef}(a,T_e)(T_f,b)` | `deg Δ^!(A₁×A₂) = deg(a·b)`; perfect pairing on `N^*(X)` expands it; `ℙ¹`: `g = [[0,1],[1,0]] = g⁻¹` | true |
| §6.4/Layer 6 example, nonseparating | `E`, class 0 | `Δ·Δ = 0`, contraction gives `2 pt` | `χ(E) = 0`; `Σ g^{ef}T_eT_f = 1·pt + pt·1` | true; shows Künneth is needed |
| §6.5 recursion | point, `n = 4` | `∫ψ₁ = 1 = 1·1·1` | `S₁={4}` term 1; `S₁=∅` unstable; kock-psi-notes lines 467–471, 2159–2168 | true |
| §7.1 potential (sample) | point; `Q=0`; `ℙ²` degree 2 | `t³/6`; cubic; `N₂ = 1` | only `n=3` survives at `β=0` by dimension; `3d−1 = 5` points; fulton-pandharipande lines 1917–1945 | true |
| §7.2 WDVV (sample) | — | `Σ F_{abe}g^{ef}F_{fcd}` symmetric under `b↔c` | fulton-pandharipande lines 2007–2014, 1973; uses only separating splitting, so §6.4's scalar formula suffices | true |
| §8.1/8.3 products | `ℙ¹`, `ℙ^r`, divisor slice | `H⋆H = Q`; `H^{r+1} = Q`; `Qe^{t_H}` | fulton-pandharipande lines 2703–2712; divisor equation, `β=0` extra terms vanish by dimension | true |
| §8.4 grading | degrees `2−deg T_a`, `2c₁·β` | product of degree zero | dimension axiom: `deg out + Σ deg t + deg Q = deg a + deg b` | true |
| §9.1 connection (sample) | point; `ℙ¹` at origin | `∂_t+z⁻¹`; `z⁻¹[[0,Q],[1,0]]` | `C_H(1)=H`, `C_H(H)=Q`; iritani-2008 lines 310–317 has `ℏ∂+p∗`, same sign | true |
| §9.2 curvature (sample) | — | `z⁻¹(∂_aC_b−∂_bC_a)+z⁻²[C_a,C_b]` | direct expansion; converse: `c⋆(a⋆b) = a⋆(c⋆b)` with commutativity | true |
| §9.3 pairing | point; `ℙ¹` | 1; `exp(−2t/z)` unsigned; `−z⁻¹+z⁻¹ = 0` | `e^{t/z}e^{−t/z}`; `(−z⁻¹H,1)+(1,z⁻¹H)`; iritani-2008 line 395 | true |
| §9.4 solution | point; `ℙ¹` | `(−1)^m z^{−m}/m!`; `−z⁻¹[[0,Q],[1,0]]` | `exp(−t/z)`; first-order term `−z⁻¹C_H(0)`; iritani-2008 lines 335–336, 387–390 | true |
| §10.1 Rees check | one parameter | `t²(z∂)²+4zt(z∂)+2z²` | `Dt² = t²D+2zt`; `D²t² = t²D²+4ztD+2z²` | true |
| §10.3 small connection | `ℙ¹`; `ℙ¹×ℙ¹` | `Q+z⁻¹QH`; both orders `z⁻²Q₁h₂` | `δ_H Q = Q`; `δ_{h₂}Q₁ = 0`, `h₁⋆h₁⋆h₂ = Q₁h₂` | true |
| §10.5 divisor slice | `ℙ¹`, `Q²` | `e^{2t}Q²`; `∂_tφ = φδ_H` | `2e^{2t}Q²` both sides; iritani-2008 lines 214–239, 322–323 | true |
| Headlines 1–6 in `Suggested.lean` | pins | none statable; each named with its missing carrier | pinned Tau Ceti has no algebraic stacks, no stack Chow groups, no numerical Chow ring | correct to state none |

- Source locators checked against the text: 41, in 8 sources (Behrend 1997 Lemma 1, Props. 2, 3, 5, pp. 5–7; Behrend 1999 Thms. 1, 9; Behrend–Manin §2 p. 12, Defs. 1.1–1.12, Props. 2.4–2.5, Def. 3.2, Thm. 3.6, Def. 3.13, Thm. 3.14, Cor. 4.8; Fulton–Pandharipande §2.3, §§3–5.1, Thm. 1, Props. 5–6, (45)–(52), Thm. 4, §10; Kontsevich–Manin 1998 (1)–(2), Thm. 1.2, Cor. 1.3, (5), Lemmas 1.5.2–1.5.3, §2.1; Kontsevich–Manin 1994 2.2.3–2.2.7, 2.3.8; Kock 1.3.1, 1.5.2, 4.3.1, 5.4.1; Iritani (2.5) remark, Def. 2.2, (2.8)–(2.9), Prop. 2.3). All agree except the two labels of C02.
- Library declarations opened at the pin: 22. Tau Ceti: `NovikovSeries` (`RingTheory/NovikovSeries/Basic.lean:92`), `instCommRing` (`Multiplication.lean:435`), `single_mul_single` (`:181`), `periodFiltration` (`Topology.lean:93`), `CompleteSpace` (`:263`), `IsTopologicalRing` (`TopologicalRing.lean:157`), `degreeDerivation` (`Derivation.lean:70`), `continuous_degreeDerivation` (`:135`), `mapRingHom` (`Functoriality.lean:184`), `continuous_mapRingHom` (`:302`), `rescaleContinuousAlgEquiv` (`Equiv.lean:192`), `gradeBy` (`Grading.lean:92`), `gradeBy.gradedMonoid` (`:165`), `PrestableMap` (`AlgebraicGeometry/Curves/StableMaps/Basic.lean:73`), `IsContractedComponent` (`Contracted.lean:95`), `isStable_iff_weightedLogCanonicalDegree_pos` (`DualGraph/Basic.lean:121`), `clutch`, `selfClutch` (`DualGraph/Clutching.lean:77, 177`), `DegreeDecoration.StabilizationStep` (`DualGraph/Contraction.lean:165`), `exists_iso_of_reflTransGen_of_isStable` (`DualGraph/Stabilization.lean:64`). Mathlib: `continuous_coeff` (`RingTheory/MvPowerSeries/PiTopology.lean:114`), `continuous_subst` (`Substitution.lean:324`, discrete uniformity assumed), `hasSubst_of_constantCoeff_zero` (`:182`), `isUnit_iff_constantCoeff` (`Inverse.lean:136`).
- Cross-roadmap citations resolved on main: 30 section or layer ids in 10 roadmaps (MotivesAndAlgebraicCycles §§0.5, 3.1; AlgebraicModuliForArithmeticGeometryPartII §§1.1–1.4, 1.7(iii); SchemeAndStackFoundations §§1.18–1.21, 1.23, 4.1, 4.14–4.15, Layer 5; StableReduction Layers 2–3, 9–11, §10.3; StableReductionPartII §§3.1–3.3, 3.11; VirtualFundamentalClass §§2.2, 2.3, 2.5, 7.3, 9.2, Layers 2, 3, 6–9; VirtualFundamentalClassPartII §§6.2, 9.1–9.5; AlgebraicVectorBundles L1A–L2B; DerivedModuleAlgebra §§0.4, 0.25; EnhancedDerivedSheaves §0.3, E1.8). All exist with the cited subject; the one misleading sentence is C01.
- Automatic checks: all passed at this head, the targeted build included. Dependency check output: `depcheck: 22 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AlgebraicGromovWittenTheory/Suggested.lean` exits with no output. The file has the single `import Mathlib`, one docstring and no declaration, so the `#check` comparison and the one-tactic probe have nothing to act on; no `set_option`, no sorry'd data.
- Pull-request text: title and prose agree with this head (a new roadmap; virtual class and mapping-space obstruction theory imported; numerical Chow for the quantum operations). No correction.
- Overlap check: read GromovWittenTheory, VirtualFundamentalClassPartII, StableReduction, VirtualFundamentalClass, StableReductionPartII, AnalyticStableMaps, EquivariantIntersectionTheory; nothing shared. GromovWittenTheory owns the symplectic invariants on `H^*(X;ℚ)`; VirtualFundamentalClassPartII owns the general obstruction theory and names this roadmap for the prestable-curve stack and the stable-map stack; StableReduction's scope leaves the moduli object and its properness to this roadmap.
- Source independence: 17 passages compared with 8 sources, none shared beyond formulas and standard names; largest share iritani-2008, 10 of 51 locators; contents compared with iritani-2008 (and with fulton-pandharipande, 9 of 51): independent, Layers 9–10 do not follow Iritani's §§2.1–2.3 and no run of layers follows Fulton–Pandharipande's §§1–10.
- Research link: the headline targets are the virtual class of Behrend 1997 and Behrend–Fantechi 1997, the axioms, splitting and WDVV of Kontsevich–Manin 1994 and Behrend–Manin 1996, the descendant comparison of Kontsevich–Manin 1998, and the quantum `D`-module of Iritani 2008 used for mirror theorems; rests on the README's References and the texts read.

## Not verifiable

- Fulton, *Intersection Theory*: not open access; cited in References without a locator.
- Dubrovin 1996 and Behrend–Fantechi 1997: cited in References without a locator in the layers, so nothing to check.

## Source issues

- **Gap** in km-1998 at Theorem 1.2, p. 3: the source says the comparison of the two cotangent lines is given by a sketch, with the virtual-class step deferred to a later work of one author; it should be a proof using pullback of virtual classes to the boundary strata; affects the proof.

## For the human reviewers

- **Licence.** `kock-psi-notes` is an unpublished set of notes read from its author's page (README §§6.1, 6.2, 6.5); each statement it supports is also cited to Kontsevich–Manin 1994 or 1998.
- **Licence.** The pull-request description discloses that the roadmap and its text were drafted with OpenAI Codex under the author's direction.
