<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48285#issuecomment-8147087576 -->
Red team round 1 pass a (claude) of 54dc218

Verdict: needs_changes

**Source independence:** 14 passages compared with 5 sources (the 9 locators above and 5 further passages: the definition of fitted polynomials, the route of §2.1, the Check on nonsplit `I_3`, the docstring of `IsHeight`, the route of the unit for §3.9), none shared beyond formulas and a seven-word noun phrase; largest share OAI26lib, 17 of the README's 29 locators; contents compared with OAI26TCD (its fourteen sections; all of this roadmap lies inside its §13, no section-to-layer map): independent; the folder listing of OAI26lib could not be read.

**Research link:** The headline targets are the local-factor and height inputs of the Birch–Swinnerton-Dyer formula over global function fields in OpenAI (2026, preprint and formal library); finite generation is Lang–Néron (Conrad 2006), the pairing by Néron models Milne (2006, III §9, Appendix C). Rests on the README and those texts as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): fitted polynomials, local polynomials and heights by good models are carried by the unrefereed OpenAI collection, which meets the tests of published mathematics, personal mathematics and fit. Field: arithmetic geometry. Refereed background, venues as the manifest records them: Conrad, Enseign. Math. 52 (2006); EGA IV₄, Publ. IHÉS 32 (1967).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The (model) clause of §3.5 embeds `A × D` in a projective space, and the routes of §2.8 and of the added NeronModelsAndSemistableAbelianVarieties §5.9 choose a polarization, but no cited section or pinned declaration makes an abelian variety projective

   An implementer of `properHeights` cannot start its first clause: the route of (model), README line
   819, begins "`P` is the difference of two very ample classes on the projective `A × D`", and the
   Conventions (line 75) make an abelian variety Tau Ceti's `TauCeti.AlgebraicGeometry.AbelianVariety`,
   whose fields are a group object, `IsProper` and `GeometricallyIntegral` (file
   `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean`); projectivity is not among them, and no
   declaration of the pinned Tau Ceti that mentions `AbelianVariety` also mentions `IsProjective` (I
   searched the library for both names together and found none). The filed text could say "projective"
   freely because its abelian varieties are projective by definition (the filed Notation, board issue
   45399: "an abelian variety … if moreover strongly projective"); the package changed the carrier and
   kept the sentence. The `*Needs:*` line of §3.5 (lines 835–839) cites §§3.3 and 3.4,
   NeronModelsAndHeights §§2.2 and 2.3, HeightsRationalPointsAndObstructions §§0.34 and 1.20,
   DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1, the valuative criterion and the *definition*
   `TauCeti.AlgebraicGeometry.IsProjective`; none of these states that `A × D` is projective
   (HeightsRationalPointsAndObstructions §1.20 (c) starts from a proper model that is given). The same
   fact is taken twice more: the route of §2.8 (line 584) uses `Hom(V, ℚ_ℓ) ≅ V(−1)` from
   AbelianSchemesAndArithmeticModuli §A4.15 (2), which is stated "for a polarization `λ` of `A`" defined
   over the subfield, so a polarization of `A` over `K_v` must exist; and the route of the added
   NeronModelsAndSemistableAbelianVarieties §5.9 says "a polarization defined over `K` … identifies it
   with `V_ℓ A(−1)`" with only AbelianSchemesAndArithmeticModuli §A4.1 on its needs line. The owner
   exists on main: AbelianSchemesAndArithmeticModuli §A2.8 (1), "an abelian scheme over a Noetherian
   normal base is projective" (the base `Spec K` is one), with (4) of the same section for very ample
   powers and §A2.5 for the polarization `φ_L` of an ample `L`. Smallest repair: in the route of (model)
   write "projective (AbelianSchemesAndArithmeticModuli §A2.8)", add
   `AbelianSchemesAndArithmeticModuli §A2.8` to the `*Needs:*` line and the Dependencies paragraph of
   §3.5 and to that roadmap's entry under Exact supplier contracts; in §2.8 add
   `AbelianSchemesAndArithmeticModuli §§A2.5 and A2.8` beside §A4.15 (or take the isogeny to the dual of
   AbelianDualityAndLifting §2.4, as §2.2 (d) does, and say so); and in the unit for §5.9 add
   `AbelianSchemesAndArithmeticModuli §§A2.5, A2.8` to its needs line after "a polarization defined over
   `K`". Tested on the instance that exposed it: for `A = D = E` an elliptic curve the class `3·O(0)` is
   very ample by §A2.8 (4), which is exactly what (model) needs and what the cited sections do not give.

**Summary.** One finding (P2), three small corrections and one format note. The six theorems of
`Suggested.lean` are true as typed on every instance I computed, the six supplier additions take the
next free ids of their layers on main and state what the roadmap uses, every source locator I could
open holds, and both mechanical checks pass. The finding is a prerequisite that the heights layer and
two routes take without an owner: projectivity of an abelian variety over a field (equivalently, the
existence of a polarization), which the family's formal library has by definition and the carrier
chosen here (Tau Ceti's `AbelianVariety`, proper and geometrically integral) does not.

## C01 — The Check "Evaluation point" of §2.7 says that NeronModelsAndSemistableAbelianVarieties §5.6 rules out the factor `1 − T/q`, and §5.6 rules out a different one

A reader who opens §5.6 to see the excluded factor finds `1 − qT` (its first Check: arithmetic
Frobenius on the homological invariants), not `1 − T/q`; the Check of §2.8 (line 608) quotes §5.6
correctly for `1 − qT`. In the Check of §2.7 (lines 567–568) write "which is not the factor `1 − T`
of NeronModelsAndSemistableAbelianVarieties §5.6", as the Check of the added §5.9 already does.

## C02 — The last sentence of the route of §3.6 applies HeightsRationalPointsAndObstructions §1.6 at a generality that section does not have, and §3.6 does not list it

§3.6 is stated for every connected Dedekind scheme whose function field is finitely generated over its
prime field; "The same follows for `n` prime to `p` from HeightsRationalPointsAndObstructions §1.6"
(lines 862–863) can only mean the torus, since §1.6 is stated for a global field `K` and `m` prime to
its characteristic. Say so ("For `S = 𝕋_p` and `n` prime to `p` the finiteness of `A(S)/nA(S)` is also
HeightsRationalPointsAndObstructions §1.6"), and either list §1.6 on the `*Needs:*` line of §3.6 or
mark the sentence as a comparison that the route does not use; the supplier contract (line 1131)
already says "§1.6 (weak Mordell–Weil), in the route of §3.6".

## C03 — SchemeAndStackFoundations §3.9 is the id of two different additions

DivisorClassesOnSurfacesOverFiniteFieldsPartIII, earlier in the merge order, adds
SchemeAndStackFoundations §3.9 "Surjectivity of Pic along flat monomorphisms" at its open head; this
package adds §3.9 "Picard groups of faithfully flat families" and cites it five times (lines 121, 741,
901, 918, 997), once in the very sentence after the one that names the other addition by its title
(lines 737–741). The second to merge renumbers its addition and its citations. The earlier repair
answered this as not actionable in the package (the id is the next free one on main), and that reason
holds; the remark is recorded once, for the port.

## N01 — "quasi-projective" for the identity models

The contract and step (1) of §3.4 (lines 723–727, 1008–1011) say "quasi-projective" where
NeronModelsAndHeights §§2.2 (b) (2) and 2.3 say "H-quasi-projective" (finite type with a relatively
ample invertible sheaf); use the supplier's word so that the two texts can be matched.

## Supplier citations of the sections

Read on main, at the open heads of NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFields and
its Parts II and III, and, for AbelianDualityAndLifting (no pull request yet), in its accepted design
on the board.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | yes | yes | `pointOver`, transport `a ↦ a ∘ Spec σ` |
| 1.6 | AbelianVarietiesOverFiniteFields Layer 1 (§1.9, added) | unit; id free (layer ends at 1.8) | yes | (a)–(d) as §1.6 uses them |
| 2.1 | SchemeAndStackFoundations §0.14 | yes | yes | henselian pairs, integral extensions |
| 2.2 | NeronModelsAndHeights §§2.2 and 3.4 | yes | yes | §2.2 (a) `c_v`, (b) (4) with `φ(m_v)R = m_R`; §3.4 (c) local volume |
| 2.2 | AbelianDualityAndLifting §2.4 | yes (design) | yes | existence, isogeny, injective rows, torsion, multiplication |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | `Represents`, rows |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | (b): `Ô_v` complete discrete valuation ring |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§2.1 and 2.2 | yes | yes | identity component; projection faithfully flat with kernel `G⁰`, rational components Galois-fixed |
| 2.2 | NeronModelsAndSemistableAbelianVarieties Layer 5 (§5.8, added) | unit; id free (layer ends at 5.7) | yes | |
| 2.2 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | (c), smooth terms and connected kernel |
| 2.2 | SchemeAndStackFoundations §§0.14, 2.1 and 2.11 | yes | yes | lifting, pullback, Kummer |
| 2.2 | EtaleCohomologyFoundations §F.3a | yes | yes | inertia of a henselian trait |
| 2.7 | NeronModelsAndSemistableAbelianVarieties §§2.1 and 2.2 | yes | yes | |
| 2.7 | NeronModelsAndSemistableAbelianVarieties Layer 5 (§5.9, added) | unit; id free | yes | polarization unowned in its route: R01 |
| 2.7 | RelativeJacobiansAndIntegralCurveModels §4.1 | yes | yes | `A(K)/A₀(K) ≅ Φ(k)` for finite `k`, henselian `R` |
| 2.7 | ArithmeticGaloisRepresentations §6.3 | yes | yes | `H¹_ℓ(A)` the dual of `V_ℓA`, geometric `Φ_v` |
| 2.8 | AbelianDualityAndLifting §2.4 | yes (design) | yes | |
| 2.8 | AbelianSchemesAndArithmeticModuli Layer A4 (§A4.15, added) | unit; id free (layer ends at A4.14) | yes, given a polarization | existence of the polarization: R01 |
| 2.8 | ArithmeticGaloisRepresentations §6.3 | yes | yes | |
| 2.8 | NeronModelsAndSemistableAbelianVarieties §5.6 | yes | yes | independence of `ℓ` |
| 2.8 | EtaleCohomologyFoundations §F.3a | yes | yes | |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | `deg B`, `deg v` |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | |
| 3.4 | NeronModelsAndHeights §§2.2 and 2.3 | yes | yes | §2.3 (b), (c): extension from good groups, finite cokernel |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | yes | yes | |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §2.1 | yes | yes | |
| 3.4 | SchemeAndStackFoundations §3.4 | yes | yes | Pic = Cl on locally factorial schemes |
| 3.4 | SchemeAndStackFoundations Layer 3 (§3.9, added) | unit; id free on main | yes | id shared with another addition: C03 |
| 3.4 | HeightsRationalPointsAndObstructions §5.13b | yes | yes | `finitelyGeneratedField_points_fg` |
| 3.4 | HeightsRationalPointsAndObstructions Layer 1 (§1.20, added) | unit; id free (layer ends at 1.19) | yes | (a), (b), (d) |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §4.4 | yes | yes | (b)–(d): pairing, nondegeneracy, `Reg ≠ 0` |
| 3.5 | NeronModelsAndHeights §§2.2 and 2.3 | yes | yes | |
| 3.5 | HeightsRationalPointsAndObstructions §0.34 | yes | yes | |
| 3.5 | HeightsRationalPointsAndObstructions Layer 1 (§1.20, added) | unit | yes for (bound); not for (model) | (model) needs projectivity: R01 |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | yes | yes | |
| 3.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | yes | yes | connected Dedekind base |
| 3.6 | HeightsRationalPointsAndObstructions §5.13b | yes | yes | §1.6 used in the route, unlisted: C02 |
| AbelianVarietiesOverFiniteFields §1.9 | NeronModelsAndSemistableAbelianVarieties §2.3 | yes | yes | commutative case stated for every smooth connected commutative group over a perfect field |
| AbelianVarietiesOverFiniteFields §1.9 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | (b), (c) |
| AbelianVarietiesOverFiniteFields §1.9 | AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | yes | yes | affine space over a perfect field |
| AbelianVarietiesOverFiniteFields §1.9 | AdelicAlgebraicGroups §2.4 | yes | yes | `#T(𝔽_q) = |det(F* − 1 | X*(T) ⊗ ℚ)|` |
| AbelianVarietiesOverFiniteFields §1.9 | WeightsInEtaleCohomology §2.1 | yes | yes | geometric Frobenius is `π_A⁻¹` on `V_ℓ A` |
| SchemeAndStackFoundations §3.9 | (own §3.4 only) | yes | yes | |
| NeronModelsAndSemistableAbelianVarieties §5.8 | SchemeAndStackFoundations §§0.14, 3.8 and 4.1 | yes | yes | §3.8: `Ω¹_{G/S} ≅ f^*e^*Ω¹` |
| NeronModelsAndSemistableAbelianVarieties §5.9 | ArithmeticGaloisRepresentations §6.3 | yes | yes | |
| NeronModelsAndSemistableAbelianVarieties §5.9 | AbelianSchemesAndArithmeticModuli §A4.1 | yes | pairings yes; polarization no | R01 |
| AbelianSchemesAndArithmeticModuli §A4.15 | EtaleCohomologyFoundations §F.0.4 | yes | yes | topological invariance |
| HeightsRationalPointsAndObstructions §1.20 | AbelianSchemesAndArithmeticModuli §§A2.2, A2.3 | yes | yes | |
| HeightsRationalPointsAndObstructions §1.20 | NeronModelsAndSemistableAbelianVarieties §§1.1, 1.8, 1.9, 2.1, 2.2 | yes | yes | |
| HeightsRationalPointsAndObstructions §1.20 | SchemeAndStackFoundations §3.4 and Layer 3 (§3.9, added) | yes; unit | yes | |

No cycle is created by the additions: none of the roadmaps that the unit for
AbelianVarietiesOverFiniteFields §1.9 cites names AbelianVarietiesOverFiniteFields, and none of those
the unit for HeightsRationalPointsAndObstructions §1.20 cites names
HeightsRationalPointsAndObstructions (searched in the READMEs on main).

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `existsUnique_isFittedToCounts`, uniqueness | roots with `|α| < 1`; `P = 1` | `∏(1 − αⁿ) = Σ_S (−1)^{|S|} α_Sⁿ`; the terms of largest modulus are the single roots of largest modulus, so they are determined and divide out; degree 0 gives the empty product 1 | true | none |
| same, existence | `𝔾_m`; `𝔾_a`; trivial group; elliptic curve; norm-one torus; `ℤ/2` | `1 − q⁻ⁿ` gives `X − 1/q`; counts 1 give `P = 1`; `X² − (a/q)X + 1/q`; `1 − (−1/q)ⁿ` gives `X + 1/q`; `ℤ/2`: left side tends to 1, right side is 2 | true; connectedness needed | none |
| `charpoly_rationalTateModule` | `𝔾_m`, `σ = Frob_q⁻¹` on a large `Ω` | `σ_*ζ = ζ^{1/q}`, so `1/q` on `ℚ_ℓ(1)`, characteristic polynomial `X − 1/q` | agrees with the fitted polynomial | none |
| `isFittedToCounts_abelianVariety` | elliptic curve; `d = 0` | degree `2`, `P(0) = 1/q`; `P = 1`, degree `0`, `P(0) = 1 = q⁰` | true | none |
| §1.1 (d) extension of the field | `q = 2`, `a = 1`, `k′ = 𝔽_4` | `#E(𝔽_4) = 8`; `Σα⁻² = −3/4`; `P_{E′}(1) = 1 + 3/4 + 1/4 = 2 = 8/4` | Check holds | none |
| §1.1 arithmetic polynomial | `𝔾_m` | `P(0)⁻¹·X·P(1/X) = −q(1 − X/q) = X − q`, value `1 − q` at `1` | Check holds | none |
| `residueTests` (b) | `m = 1`; `m = q`; `z = 0` | `r(σ(x)^m) = r(σ(z)^m) = r(z)`; `σ(0)^m = 0` | true both ways | none |
| `residueTests` (c) | `𝔽_q[[t]]`; `O = 𝔽_q`; `𝔽_p + t𝔽_{p²}[[t]]`; `ℤ_p` | `F ∩ C = 𝔽_q` by integral closedness and Hensel, `1 ⊗ φ⁻¹` extends; field case `σ = φ⁻¹`; third: `σ` fixes `𝔽_{p²}` and `ζ^p ≠ ζ`; fourth: inertia moves `ζ_{p²}` | true; both controls fail as claimed | none |
| §2.1 Check, direction | `𝔽_8`, `a³ + a + 1 = 0` | `(a⁴)² = a⁸ = a`; `(a²)² = a⁴ = a² + a ≠ a` | Check holds | none |
| §2.2 (a), action on `H¹` | `𝔾_m`, Kummer class of the coordinate | pulling back along `id × Spec σ` replaces `z` by `σ(z) = z^{1/q}`, class multiplied by `q`; `det(1 − (t/q)q) = 1 − t` | Check holds, convention is the standard one | none |
| §2.2 (c) | `I_n` split; nonsplit; additive; good; `A = 0` | `P(1)c_v = n(q − 1)/q`; `P = 1 + t/q`, `(q + 1)/q = #T(k)/q`; `P = 1`; `#E(k)/q`; `1·1 = 1/1` | consistent | none |
| §2.2 (d) twist | elliptic curve, `σ` geometric | `σ_*` has eigenvalues `α⁻¹`; `q·α⁻¹ = ᾱ`, the eigenvalues on `H¹` | sign and twist correct | none |
| §2.7 (a), (b) | split `I_n`; nonsplit `I_3` over `𝔽_2`; split `I_2` over `ℚ_3`; good | reverse of `X − 1/q` at `qT` is `1 − T`; `(1 + 1/2)·1 = 3/2 = 3/2`; `(2/3)·2 = 4/3 = 4/3`; `1 − aT + qT²` | true | C01 (wording of one Check) |
| §2.8 | split; good | `1 − t/q = P_v(A, t/q)`; `1 − (a/q)t + t²/q` | true | R01 (owner of the polarization) |
| `absDeg` | `ℙ¹` over `𝔽_4` | `log_2 4 = 2`; `O(1)` has degree `2`; a place of degree `3` has weight `log_2 64 = 6` | Check holds | none |
| `IsRegulator` | `n = 0`; `ℤ ⊕ ℤ/2` against `ℤ`, `h = 2ac`; `M = ℚ` | empty determinant `1`; both bases give `2`; no basis | Checks hold | none |
| `mordellWeilPackage` | every good model `G′`, `H′` with a normalized `L′`; dilatation of `N⁰` at a fibre; `A = 0` | `G′ × H′` maps to `N⁰ × M⁰`, `L′` is the pullback of `L` (fibres geometrically integral, kernel `π^*Pic X`, one section normalizes), so every test gives the same degree; `h = 0`, `r = 1` | true | none |
| `properHeights` (extend) | `M` with an extra component over a place; non-flat `M` | closure of the `K`-point is integral, finite and birational over the normal `X`, hence a section; uniqueness by separatedness | true | none |
| `properHeights` (bound) | twist by `π^*O(v)` | degree changes by `deg v` for every section; a vertical class times `π^*O(nD)` has a section nonvanishing along horizontal curves | true, `C` depends on `(M, L)` | none |
| `properHeights` (model) | `A = D = E` | needs a very ample class on `E × E` | true, owner missing | R01 |
| §3.6 | `E₀ × 𝕋_p`; `n = 0` on `E₀ × E₀ → E₀` | all maps `𝔾_m → E₀` constant, `A(𝕋_p) = E₀(𝔽_p)`; the diagonal has infinite order | true | C02 |
| AbelianVarietiesOverFiniteFields §1.9, Möbius step | `f(r) = Σ_m p_{rm}/m` | `Σ_m μ(m)f(rm)/m = Σ_N p_{rN}/N·Σ_{m∣N} μ(m) = p_r` | true | none |
| same, (c) | `P_E = T² − aT + q` | `q⁻¹X²P_E(1/X) = X² − (a/q)X + 1/q` | true | none |
| NeronModelsAndSemistableAbelianVarieties §5.8 | `𝔾_m/ℤ_3`, `n = 2`; `𝔾_m/ℤ_2`, `n = 2`; `𝔾_a/ℤ_p`, `n = p`; non-separated `G` | `{±1} → {1, 2}` bijective; `{±1} → {1}`; `0 → 𝔽_p`; two sections with one reduction lie in one affine étale chart | true; invertibility needed; separatedness not needed | none |
| NeronModelsAndSemistableAbelianVarieties §5.9 | split; nonsplit; good | `det(1 − qT·q⁻¹) = 1 − T`; `1 + T`; `(1 − ᾱT)(1 − αT) = 1 − aT + qT²` | true | R01 (needs line) |
| AbelianSchemesAndArithmeticModuli §A4.15 | action on `Hom(V, ℚ_ℓ)` | `σ ↦ (id × Spec σ)^*` is covariant in `σ`, as is `χ ↦ χ ∘ σ_*⁻¹`; on `𝔾_m` the class scales by `q = χ_cyc(σ)⁻¹` | direction correct | none |
| SchemeAndStackFoundations §3.9 | `id_Y`; two-component fibre; `ℙ¹ × 𝔾_a` | `N = L`; `O(C₁)·C₂ > 0`; `π^*O(1)` nontrivial, trivial on `X_η` | true; integrality needed | none |
| HeightsRationalPointsAndObstructions §1.20 | `A = 0`; `ĥ_L(x) = 1` over `𝔽_4`; constant curve | `0`; `[2]^*L − 2L = 2L`, `⟨x, fx⟩ = 2 log 4`; class pulled back from `Spec k`, pairing `0` | Checks hold | none |

## Headline theorems and padding

Headlines of the Summary: Frobenius polynomials (stated: `existsUnique_isFittedToCounts`,
`charpoly_rationalTateModule`, `isFittedToCounts_abelianVariety`); local factors (not statable, named
in the module docstring with the missing carrier; I confirmed that Mathlib's
`AlgebraicGeometry.Scheme.EllAdicCohomology` is an additive group with no further structure, and that
Tau Ceti's `CategoryTheory.Sheaf.H.pullback` exists at finite level); residue tests (`residueTests`);
heights and Mordell–Weil (`mordellWeilPackage`, `properHeights`; the clause on finite generation is
the declaration `AbelianVariety.finitelyGeneratedField_points_fg` of
HeightsRationalPointsAndObstructions and is cited, not restated). Of the 24 declarations, 6 are
theorems and 18 are definitions with real bodies, each used by a theorem; none is padding. The five
duality predicates have the bodies of DivisorClassesOnSurfacesOverFiniteFieldsPartII, compared line
by line. No `set_option`, no `lemma`, no sorry'd data. I ran no Lean; I compared the type of each
declaration as written with its README statement, and no section binder can be lost, the file having
no `variable` block.

## Mechanical checks

Dependency check: `depcheck: 161 roadmaps, 1051 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:`
line. Section check: `sections: 0 finding(s)`, with the citations of
DivisorClassesOnSurfacesOverFiniteFields and its Parts II and III read at their open heads.

## Verified sound

- Declarations read: 24 of 24. Bold targets and clauses read: all of §§1.1, 1.6, 2.1, 2.2 (a)–(g), 2.7,
  2.8, 3.3–3.6, and the six units under `additions/`.
- Locators verified: 9 of 10 printed locators. EGA4-4: Proposition 21.4.9 on p. 358 (EGA4-4 line
  14692), Corollaire 21.4.11 on p. 360 (line 14771), Corollaire 21.4.13 on p. 361 (line 14791), with
  the hypotheses the unit states. MilneADT: III Proposition 9.2 on p. 295 (line 10583), Proposition
  C.12 on p. 323 (line 11568). Conrad06: Theorem 7.1 and Corollary 7.2 on p. 23 (lines 1079, 1090),
  Remark 9.9 and Theorem 9.10 on p. 34 (lines 1631, 1644). OAI26TCD: §1.2 on p. 2 (line 52),
  Definition 13.3 on p. 63 (line 3145), Lemma 13.7 from p. 65 (line 3226), Lemma 13.12 on p. 70 (line
  3476). OAI26lib: the structure `Result` and the class `Available` of FrobeniusPolynomials/Spec.lean
  agree clause by clause with §1.1 (b) and (c) (lines 29–47).
- Checks tested: 61 (40 in the README, 21 in the units); none false, none vacuous beyond the
  identity-map Check of the unit for SchemeAndStackFoundations §3.9, which stands beside two that can
  fail. The values of the numerical ones are in the table of the adversarial pass.
- Sibling citations checked: 49 rows above; the six added ids are the next free ones of their layers
  on main (1.9, 3.9, 5.8, 5.9, A4.15, 1.20) and none is named in its supplier's README.
- Pinned declarations opened: `Polynomial.Splits.nextCoeff_eq_neg_sum_roots_of_monic`,
  `Matrix.charpolyRev`, `Matrix.reverse_charpoly`, `Matrix.charpoly_inv`,
  `FiniteField.algEquivExtension`, `FiniteField.pow_card_sub_one_eq_one`,
  `IsAdicComplete.henselianRing`, `AlgebraicGeometry.IsProper.eq_valuativeCriterion`,
  `WeierstrassCurve.localPolynomial` (its four values are those of the Checks),
  `TauCeti.AlgebraicGeometry.IsRegular.of_smooth` (smooth over a regular target),
  `TauCeti.IsRegularLocalRing.uniqueFactorizationMonoid`,
  `Scheme.CartierDivisor.weilToLineBundleClassHom_surjective`,
  `Scheme.Hom.pullback_genericFiberι_eq_one_iff`, `TauCeti.GroupScheme.surjective_langMap`,
  `LineBundleClass.eulerDegree`, `AbelianVariety`, `AbelianScheme`, `IsProjective`.
- Ownership: no declaration name of `Suggested.lean` is declared under the same namespace elsewhere;
  the objects (fitted polynomial, local polynomial, height by all good models, residue tests) were
  searched in the roadmaps on main and at the open heads and have no second owner; the overlaps with
  DivisorClassesOnSurfacesOverFiniteFields §§4.3–4.5 and 10.4 are named and cited in Scope and
  ownership.
- Policy: no pull-request number, no machine path, no gap wording, no record line on a unit.
- Filed text: 34 sections compared; departures: none. The three places where the package does not
  repeat the filed wording are carried as the rules allow and I checked each: the second half of
  addition (5) (d) (kernels and positive determinant) is cited to
  DivisorClassesOnSurfacesOverFiniteFields §4.4 (c)–(d), which states both; addition (4) is cited to
  RelativeJacobiansAndIntegralCurveModels §4.1 and NeronModelsAndSemistableAbelianVarieties §2.2,
  which together state the count; the étaleness of `[n]` in clause (3c) is argued in the unit from
  sections on main. Statuses T1, T2 and "proved in the collection's Lean development" are as filed.

## Not verifiable

- The 45 files of OAI26lib other than FrobeniusPolynomials/Spec.lean (the classes `LocalFactors`,
  `MWPackage`, `ProperHeights`, `WeakMW`, `LocalSetup`, their closed terms, and the arguments those
  terms take): only Spec.lean is in the texts I was given, so the statuses "proved in the collection's
  Lean development" of §§2.2 (c), 2.2 (g), 3.4 (b) and 3.5 and the lists of class arguments were not
  checked against the library. They are as filed.
- The end of the proof of OAI26TCD Lemma 13.7 "pp. 65–67": the start is on p. 65; I did not trace its
  last line.
- Whether the printed pagination of Conrad06 in L'Enseignement Mathématique agrees with the author's
  preprint; the README says it cites the preprint's.
- AbelianDualityAndLifting has no README beyond its accepted design on the board; §§1.1 and 2.4 were
  read there.

## Source issues

- none

Source independence: 14 passages compared with 5 sources (the 9 locators above and 5 further passages: the definition of fitted polynomials, the route of §2.1, the Check on nonsplit `I_3`, the docstring of `IsHeight`, the route of the unit for §3.9), none shared beyond formulas and a seven-word noun phrase; largest share OAI26lib, 17 of the README's 29 locators; contents compared with OAI26TCD (its fourteen sections; all of this roadmap lies inside its §13, no section-to-layer map): independent; the folder listing of OAI26lib could not be read.

Research link: The headline targets are the local-factor and height inputs of the Birch–Swinnerton-Dyer formula over global function fields in OpenAI (2026, preprint and formal library); finite generation is Lang–Néron (Conrad 2006), the pairing by Néron models Milne (2006, III §9, Appendix C). Rests on the README and those texts as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…"): fitted polynomials, local polynomials and heights by good models are carried by the unrefereed OpenAI collection, which meets the tests of published mathematics, personal mathematics and fit. Field: arithmetic geometry. Refereed background, venues as the manifest records them: Conrad, Enseign. Math. 52 (2006); EGA IV₄, Publ. IHÉS 32 (1967).

## For the human reviewers

- Licence: `Suggested.lean` models `IsHeight`, `IsRegulator`, `absDeg` and the clauses of the Frobenius theorem on the OpenAI library (github.com/openai/math, lean/OAI/AlgebraicGeometry/FunctionFieldBSD; Spec.lean read), which the manifest records as Apache-2.0.
- Not tested: the folder listing of OAI26lib, the source with the largest share of locators, was not available; the arrangement was compared with the manuscript OAI26TCD only.
- The pull request's author (CBirkbeck) matches no author of a cited source; every cited manuscript and library is OpenAI's.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "54dc21870bfaecc2c4cc7940845e4c65849bb422", "job": "RT-NeronModelsAndHeightsPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
