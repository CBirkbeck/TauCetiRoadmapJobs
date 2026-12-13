# Review of EllipticCurveModularityTotallyReal (pull request #5277 at de6de70)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 454 changed lines since `d2ef351`. Every passage the diff adds or changes was read (§§2.2, 2.4, 2.5, 4.3, the scope and the supplier contracts, the locators), each supplier section it cites was opened at this head, and the two findings of the previous review were checked. Changes are needed: two findings, both about routes that the previous repair introduced. The five-adic alternative (b) of §2.2, now stated here with a witness, uses two inputs that no cited section gives (which local component the witness lies on, and the matching of levels away from 5 when the witness is special above 5); and the passage from parallel weight one to weight two in §2.4 cites PadicFamilies §5.10 for a family through a weight-one form of arbitrary tame level, which §5.10 does not state. There are one small correction (the description) and one format note; two questions are left to the humans who approve.

## R01 (P2) — Alternative (b) of §2.2 places the witness on the component of r, and matches its level away from 5, with inputs that no cited section provides

The mod-five seed §2.5, and through §3.2 the endpoint, now rest on (b) alone, and an implementer who follows its route is stuck at two steps.

First, the route says (lines 632–634) that after the soluble base change "`r′` lies at every place above 5 on the component of r on which the proof patches, crystalline and ordinary or not". At a place where r and r′ are crystalline and not ordinary this needs the nonordinary locus of the Barsotti–Tate ring to be one component. Among the sections in the *Needs:* line (GL2ModularityLifting §§5.1, 5.3, 5.6, 5.7, 5.20, 5.22) only §5.7 touches this, and it keeps the residue field `𝔽_p` at nonordinary places because Kisin's connectedness result needs it; the route's own last sentence restricts §5.7 to that case. In the application the base is `L = K(ζ_{3p} + ζ_{3p}⁻¹)` with `p > 100`, whose residue fields above 5 are in general larger than `𝔽₅`, and `A_t` may be potentially supersingular there. The statement that is needed exists on `main` and is not cited: LocalGaloisDeformationRings §4.16 (trivial residual data over a field containing `ζ_p`: one ordinary component and at most one nonordinary component, for every residue field). This roadmap names LocalGaloisDeformationRings nowhere.

Second, the route says (lines 635–636) "its level away from 5 is matched to that of r by level lowering and level raising as in the proof of Kisin's Theorem (3.5.5)". That proof uses Kisin's Lemmas (3.5.2) and (3.5.3), and both assume the form unramified at the primes above p (Kisin09, the statements of the two lemmas, pp. 1167–1168; Kisin09 lines 3882–3883 and 3905–3907). Under (b) the witness has nonzero monodromy above 5 exactly where r has, so when E has potentially multiplicative reduction at a place above 5 (which §2.5 allows and its first paragraph treats) the base change of `r′` is special there and neither lemma applies as stated. No section is cited for the lowering or the raising; GL2ModularityLifting §5.19 cites SerreWeightAndLevelOptimisation §6.9 for its own raising, and §6.10 of that roadmap states the quadratic tower of Kisin's Lemma (3.5.3).

The smallest repair: add LocalGaloisDeformationRings §4.16 to the route and to *Needs:* (with the base change chosen so that `r̄` is trivial at the places above 5, as §5.19's is); and name, in the route and in *Needs:*, the sections that lower and raise the level of `r′` away from 5 (SerreWeightAndLevelOptimisation §§6.9–6.10 and the section of its Layer 2 that is meant), saying how they are applied when `r′` is special above 5, for instance on the quaternion algebra of GL2ModularityLifting §5.20 ramified at those places; or state that lemma here. List both in the contract paragraph "From TauCetiRoadmap.GL2ModularityLifting" or in new paragraphs for the two roadmaps.

## R02 (P2) — The weight change of §2.4 cites PadicFamilies §5.10 for an ordinary family through a weight-one form, which §5.10 does not state

§2.4 is the only source of residual modularity for `E[3]` in a cohomological weight, so §2.2 at ℓ = 3, §2.5 and the endpoint depend on this step. The step says (lines 772–774) "Hida theory puts it in an ordinary family whose member of parallel weight two is a classical eigenform (PadicFamilies §5.10)". PadicFamilies §5.10 gives the families `M(𝔫, χ)` only for a totally odd character χ whose conductor is the tame level 𝔫, asks classicality only at integers `k ≥ 2`, and says that the weight-one specialisation is not required to be classical; nothing in it (or in §§5.11–5.15, or in NoncommutativeAndEquivariantIwasawa §F.5, from which it imports the families) says that an ordinary p-stabilised form of parallel weight one is the weight-one member of a family. Both restrictions bite here. For E = 11a1 over ℚ the lift ρ of the dual of `E[3]` is ramified at 11 while `det ρ`, the lift of `ε̄₃⁻¹`, is unramified at 11; over `K′` the form π′ has tame level divisible by the places above 11 and a character unramified there, so no `M(𝔫, χ)` of §5.10 has its level and character. BLGG13II, proof of Theorem 3.1.1, which the step cites, gives the passage in the three words "By Hida theory" (BLGG13II lines 135–136), so the source supplies no route either.

The step also speaks of "a cuspidal automorphic representation … of parallel weight one … whose attached representation" (lines 767–769) for an arbitrary π′; GL2AutomorphicRepresentationsAndTransfer R17.5.10 says it constructs no attachment in weight one, and the only π′ used comes from a finite-image ρ with `rec(π′_v) ≅ (ρ|W_{F_v})^∨`.

The smallest repair: state the missing input as part of the step, with its own inputs, and narrow π′ to the form of a totally odd finite-image ρ (R17.5.8, R17.5.10). Either (i) the theorem that an ordinary p-stabilised cuspidal eigenform of parallel weight one, of any tame level and character, is the weight-one specialisation of an ordinary `Λ`-adic eigenform whose weight-two member is classical, with a route (product with a `Λ`-adic Eisenstein family congruent to 1, the ordinary projector, lifting of the eigensystem) and the sections that give each piece, saying what §5.10 supplies and what is new; or (ii) a route without families: the product of the weight-one form with a form congruent to 1 modulo a prime above p, of parallel weight at least one, and the lifting of the resulting eigensystem to an eigenform, each cited or stated. Under (ii) the extension `K′` may no longer be needed, and the last Check of §2.4 would then change with it.

## C01 — The description gives §2.4's inputs as they were at an earlier head and does not name the new supplier or alternative (b)

"its §2.4 now proves the residual modularity of `E[3]` in parallel weight two from GL2AutomorphicRepresentationsAndTransfer R17.5.13 and R17.5.14": at this head §2.4 does not cite R17.5.14; it uses R17.5.8, R17.5.10 and R17.5.13 over a soluble extension (GL2ModularityLifting §5.3), states the weight change itself with PadicFamilies §5.10, and descends by PotentialAutomorphyInfrastructure §2.3. PadicFamilies is a supplier this pull request adds to the roadmap (a new contract heading), and the part of the description that could be read does not say so; nor does it say that the five-adic case is alternative (b) of §2.2, stated in this roadmap with a witness, and not a case of GL2ModularityLifting §5.19. A sentence for each would make the description agree with the head.

## N01 — §2.4, last Check (line 804): "The extension `K′` is needed for the passage to weight two" holds for the passage through an ordinary family

Over ℚ the classical passage (a weight-one Eisenstein series congruent to 1 modulo 3) needs no extension. "is needed for the passage through an ordinary family" would say what the Check computes.

## Questions for the author

- In (b), is "modular `r′`" meant with determinant `ε_ℓ⁻¹` times a finite-order character that is then twisted away, as Kisin does before patching? The Conventions make a modular `r′` of type `(2,0)`, with finite-order central character; the route does not say where the determinants of r and `r′` are matched. Nothing was found false: for `r′ = H¹(E′)` the determinants agree.

## Previous findings

- R01 (five-adic `𝔽₅`-model case cited from GL2ModularityLifting §5.19, which excludes it) — partly repaired. The statement is repaired: "(a) the projective image of `r̄` is isomorphic neither to `PSL₂(𝔽₅)` nor to `PGL₂(𝔽₅)`, or (b) … is the reduction of a modular `r′`", with "Alternative (b) is not a case of §5.19, and it is stated here", and the contract paragraph now restates §5.19 as it is. The route of (b) has two inputs without a provider: R01 above.
- R02 (weight change in §2.4 with no input named) — partly repaired. The step is now stated with its hypotheses ("Let F be totally real, p odd and π′ a cuspidal automorphic representation … unramified at every place above p") and its inputs are listed; the input cited for the family, PadicFamilies §5.10, does not state it: R02 above.
- C01 (description) — not repaired: the sentence on §5.19 is unchanged and the sentence on §2.4 is out of date; C01 above.
- N01 ("transported by duality") — repaired: "`det H¹(E) = ε_ℓ⁻¹` follows by duality".
- N02 (line numbers of a text extraction as locators) — repaired: no such locator remains; "Locators refer to the exact versions linked below."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.2 (b), component above 5 | L with residue field `𝔽₂₅` at v, r and r′ crystalline nonordinary | §5.7 gives one nonordinary component only for `K₀ = ℚ_p`; LocalGaloisDeformationRings §4.16 gives it for every residue field; not cited | input uncited | R01 |
| §2.2 (b), semistable place | r = `μ(ε ∗;0 1)`, r′ = `μ′(ε ∗;0 1)`, `r̄` trivial at v | `μ² = μ′²`, `μ ≡ μ′ ≡ 1` mod 5, so `μ/μ′ ∈ {±1}` and ≡ 1: `μ = μ′`; same ring of §5.22 | holds | none |
| §2.2 (b), level away from 5 | E potentially multiplicative at v above 5 | witness special at v after base change; Kisin (3.5.2), (3.5.3) assume unramified above p | outside the cited lemmas | R01 |
| §2.2 Check, Kisin's condition | projective image `PGL₂(𝔽₅) ≅ S₅`, `det = ε̄₅⁻¹` | sign character = character of `L(√5)/L`, nontrivial; `[L(ζ₅):L] = 4`; `S₅^ab` of order 2, no `C₄` quotient | holds | none |
| §2.2 Check, `E[5]` maximal | `√5 ∉ L`; `√5 ∈ L` | 480/4 = 120 (`PGL₂`); det in `{±1}`: 2·120 = 240, scalars `λ² = ±1`: `±1, ±2`, 240/4 = 60, square determinants: `PSL₂` | holds; (a) fails in both | none |
| §2.2, ℓ ≠ 5 and (a), against §5.19 | `r = H¹(E)`, `det r = ε⁻¹` | `r^∨ ≅ r ⊗ ε`, `det = ε` (ψ = 1), weights `{0,1}` with ε of weight 1; (a) is §5.19's hypothesis word for word | agree | none |
| §2.4, soluble extension | ρ of finite image, `L_v` the local field cut out by ρ at v above 3 | §5.3 gives `K′_w ≅ L_v`, linearly disjoint: `ρ(G_{K′}) = ρ(G_K)`, ρ trivial on `G_{K′_w}`; Satake parameters 1, 1; trace 2, a 3-adic unit | holds | none |
| §2.4, family through π′ | E = 11a1, ℓ = 3 | conductor of ρ divisible by 11; `det ρ` unramified at 11; §5.10 needs cond χ = tame level and `k ≥ 2` | not supplied | R02 |
| §2.4 Check, supersingular at 3 | E/ℚ good supersingular at 3 | inertia acts by `ω₂, ω₂³`: irreducible on `G_{ℚ₃}`; `π_3` supercuspidal, `U₃`-eigenvalue 0 | holds for the family route | N01 |
| §2.5, local conditions | v above 5; `v(j) < 0`; `j̄ = 0` (the supersingular value in characteristic 5); `j̄ ≠ 0` | each condition open in j; Y is `ℙ¹_K`, weak approximation; IG.2.7 gives a Hilbert point in prescribed opens | holds | none |
| §2.5, mod-three image | `SL₂(𝔽₃)` on `𝔽̄₃²` | order 24; line stabilisers of order 6 or dividing 4 | irreducible; §2.4 applies to E′ | none |
| §4.3 against ComplexMultiplicationAndExplicitReciprocity §1.4 | `y² = x³ − x` over ℚ | `[α] = i`, `T = ℚ(i)`, kernel `G_{ℚ(i)}`; part 4 states definition over KT and the action outside `G_{KT}` | agree | none |
| `three_five_switch`, `realCyclotomic_isCMField` | unchanged by the diff | elaborated types as before; binders `NumberField K`, `IsElliptic`, `2 < n` present | unchanged | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.2 | EllipticCurveModularityImaginaryQuadratic §§1.1–1.3 | yes | yes: the parameter open, the principal function, the covers with their dihedral symmetry | untouched but for locators |
| §1.2 | ModularCurves §0E | yes, as Layer 0.5 (its table of former labels maps 0E to 0.5) | yes: effective descent of projective relative curves with a descended relatively ample bundle | untouched but for locators |
| §1.2 | EllipticCurves Layer 5 | yes | yes: twists | untouched but for locators |
| §1.2 | JacobianChallenge Layers D–F | yes | yes: the Jacobian scheme, abelian varieties, Abel–Jacobi | untouched but for locators |
| §1.3 | EllipticCurveModularityImaginaryQuadratic §4.1 | yes | yes: `characterSystem θ` is defined there | untouched but for locators |
| §1.4 | EtaleCohomologyFoundations §0.11 | yes | yes: smooth trace and curve duality | untouched but for locators |
| §1.4 | EllipticCurveModularityImaginaryQuadratic §4.1 | yes | yes: `characterSystem θ`, `character_system_properties` | untouched but for locators |
| §1.4 | FaltingsFinitenessAndIsogenyTheorems R28.4 | yes | yes: semisimplicity of `V_ℓ(A)` | untouched but for locators |
| §1.4 | AbelianSchemesAndArithmeticModuli A4.1, A6.11 | yes | yes: the integral Tate module; integral characteristic polynomials independent of ℓ | untouched but for locators |
| §1.4 | NeronModelsAndSemistableAbelianVarieties §§5.1, 5.3 | yes | yes: Néron–Ogg–Shafarevich; the p-adic comparison at the residue prime | untouched but for locators |
| §1.4 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes | yes: the raw compatible-system carrier in any rank over any number field, with restriction, dual and Tate twist | stated under a heading on minimal lifts |
| §1.4 | AutomorphicGaloisRepresentationsPartII AG2.P | yes | yes: period and comparison interfaces | untouched but for locators |
| §1.4 | ArithmeticGaloisRepresentations §4.1 | yes | yes: complex conjugation and oddness | untouched but for locators |
| §1.5 | EllipticCurveModularityImaginaryQuadratic §§3.1, 4.3, 4.4 | yes | yes: `integral_regular_module_etale`, `characterLattice θ`, `prime_switch_congruences` | untouched but for locators |
| §1.5 | ArithmeticGaloisRepresentations §§1.2, 1.5, 1.6, 1.7, 1.9 | yes | yes: coefficient extension, descent of coefficients, lattices, semisimplification, reduction | untouched but for locators |
| §1.6 | EllipticCurveModularityImaginaryQuadratic §4.2 | yes | yes: the four named statements are in the item 4.2 | untouched but for locators |
| §1.6 | EllipticCurves Layer 5 | yes | yes: twists | untouched but for locators |
| §1.6 | ArithmeticGaloisRepresentations §6.1 | yes | yes: the Tate module | untouched but for locators |
| §2.1 | AutomorphicGaloisRepresentations §§3.10, 3.14 | yes | yes: the Hilbert constructor; determinant, total oddness, absolute irreducibility | untouched but for locators |
| §2.1 | ArithmeticGaloisRepresentations §5.3 | yes | yes: `GaloisRep.iso_of_frobenius_charpoly_eq` | untouched but for locators |
| §2.1 | PotentialModularityAndCompatibleSystems §§1.1, 1.6 | yes | yes: weakly compatible families; regularity, purity and automorphy | untouched but for locators |
| §2.1 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes | yes: the carrier, as for §1.4 | untouched but for locators |
| §2.2 | GL2ModularityLifting §5.19 | yes | yes, for ℓ ≠ 5 and under (a), applied to `r^∨` | |
| §2.2 (b) | GL2ModularityLifting §5.1 | yes | yes: the witness of the potentially Barsotti–Tate case | |
| §2.2 (b) | GL2ModularityLifting §5.3 | yes | yes: soluble extension with prescribed completions, descent | |
| §2.2 (b) | GL2ModularityLifting §5.6 | yes | yes: every point on the component of a modular point | which component: R01 |
| §2.2 (b) | GL2ModularityLifting §5.7 | yes | only with residue field `𝔽_p` at nonordinary places | R01 |
| §2.2 (b) | GL2ModularityLifting §5.20 | yes | yes: Taylor–Wiles systems under Kisin's condition, algebra ramified above p | |
| §2.2 (b) | GL2ModularityLifting §5.22 | yes | yes: the domain of lifts `μ(ε ∗; 0 1)` | |
| §2.2 | NeronModelsAndSemistableAbelianVarieties §§3.10, 5.1, 5.3, 6.10 | yes | yes: semistable reduction after an extension, the comparisons, the compatible system | unchanged by this pull request |
| §2.2 | AbelianSchemesAndArithmeticModuli §§A6.2, A6.22 | yes | yes: faithfulness on Tate modules, coefficient Hom spaces | unchanged by this pull request |
| §2.2 | AutomorphicGaloisRepresentations §3.10 | yes | yes | unchanged by this pull request |
| §2.3 | EllipticCurveModularityImaginaryQuadratic §0.2 | yes | yes: `fixed_pairing_twist`, `fixed_pairing_twist_rational` | untouched but for locators |
| §2.3 | ModularCurves Layers 3 and 5B | yes; 5B as Layer 5.2 by the table of former labels | yes: moduli problems; full ordered bases with fixed pairing | untouched but for locators |
| §2.3 | ModularCurvesPartII §4.10 | yes | yes: `fixedPairingGeometricConnectedness` | untouched but for locators |
| §2.3 | InverseGaloisAndArithmeticFundamentalGroups IG.2.4, IG.2.6, IG.2.7 | yes | yes: Hilbert irreducibility, full-group specialization, weak approximation with local conditions | untouched but for locators |
| §2.3 | ArithmeticGaloisRepresentations §6.2 | yes | yes: Weil pairing and determinant | untouched but for locators |
| §2.4 | GL2AutomorphicRepresentationsAndTransfer R17.5.13 | yes | yes: totally odd finite-image lift through the solvable image | |
| §2.4 | GL2AutomorphicRepresentationsAndTransfer R17.5.8, R17.5.10 | yes | yes: cusp form with `rec(π_v)` the dual of ρ on the Weil group, holomorphic of parallel weight one | no attachment for a general weight-one form: R02 |
| §2.4 | GL2AutomorphicRepresentationsAndTransfer R16.6.3–R16.6.4 | yes | yes: weight conversion | |
| §2.4 | GL2ModularityLifting §5.3 | yes | yes | |
| §2.4 | PadicFamilies §5.10 | yes | no: families for cond χ = 𝔫, classical members at `k ≥ 2` only | R02 |
| §2.4 | PotentialAutomorphyInfrastructure §2.3 | yes | yes: descent along a soluble extension of totally real fields, irreducible restriction | |
| §2.4 | AutomorphicGaloisRepresentationsPartII AG2.P | yes | yes |  |
| §2.4 | AutomorphicGaloisRepresentations §3.10 | yes | yes |  |
| §2.4 | ArithmeticGaloisRepresentations §§4.1, 6.1–6.2 | yes | yes: oddness, the Tate module, the Weil pairing |  |
| §2.5 | InverseGaloisAndArithmeticFundamentalGroups IG.2.7 | yes | yes: Hilbert points in prescribed local opens, for a variety with weak approximation | |
| §3.1 | EllipticCurveModularityImaginaryQuadratic §§5.1, 7.1, 7.4 | yes | yes: `nonCM_elliptic_large_residual_primes`, `character_geometric_irreducibility`, `simultaneous_specialization` | untouched but for locators |
| §4.1 | PotentialAutomorphyInfrastructure §2.3 | yes | yes: `soluble_base_change_and_descent` | untouched but for locators |
| §4.1 | AutomorphicGaloisRepresentationsPartII AG2.0, AG2.P | yes | yes: `IsAttached` is defined in AG2.0 | untouched but for locators |
| §4.1 | AutomorphicGaloisRepresentations §3.10 | yes | yes | untouched but for locators |
| §4.1 | GL2AutomorphicRepresentationsAndTransfer R16.6.3–R16.6.4 | yes | yes: weight conversion | untouched but for locators |
| §4.2 | AutomorphicGaloisRepresentations §§3.10, 3.14, 4.4, 4.7 | yes | yes: compatibility away from λ, the coefficient-prime theorem | untouched but for locators |
| §4.2 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes | yes | untouched but for locators |
| §4.2 | GL2AutomorphicRepresentationsAndTransfer R16.2, R16.3.2, R16.3.5, R16.3.6, R16.4.4 | yes | yes: local representations and newvectors, Steinberg, conductors, archimedean factors, strong multiplicity one | untouched but for locators |
| §4.2 | ArithmeticGaloisRepresentations Layers 2–3, §6.2 | yes | yes: Weil–Deligne representations, conductors, determinant | untouched but for locators |
| §4.2 | NeronModelsAndSemistableAbelianVarieties §§5.6, 6.10 | yes | yes: the Euler polynomial at bad places, the compatible system | untouched but for locators |
| §4.2 | EllipticCurves Layers 4, 4.5a | yes | yes: reduction types and the Tate curve; invariants over a Dedekind domain | untouched but for locators |
| §4.3 | ComplexMultiplicationAndExplicitReciprocity §1.4 | yes | yes: parts 2–4 | |
| §4.3 | ComplexMultiplicationAndExplicitReciprocity §4.1 | yes | yes: the Hecke character of a CM abelian variety and the rank-one components of its Tate module |  |
| §4.3 | ShimuraVarieties §5.3 | yes | yes: CM abelian varieties with their algebra action | untouched but for locators |
| §4.3 | EllipticCurves Layer 0.5 | yes | yes: base change and Galois actions | untouched but for locators |
| §4.3 | AbelianSchemesAndArithmeticModuli §§A6.2, A6.22 | yes | yes | untouched but for locators |
| §4.3 | AutomorphicGaloisRepresentations §§3.10, 3.13 | yes | yes: §3.13 is geometric characters and algebraic Hecke characters | untouched but for locators |
| §4.3 | AutomorphicGaloisRepresentationsPartII AG2.0 | yes | yes | untouched but for locators |
| §4.3 | GL2AutomorphicRepresentationsAndTransfer R16.2.13, R17.4.16 | yes | yes: archimedean cases; quadratic automorphic induction with parameters, central character, cuspidality | untouched but for locators |
| §4.3 | ArithmeticGaloisRepresentations §5.3 | yes | yes | untouched but for locators |

- Source locators checked against the text: 9 (Kisin09 (3.5.4), Theorem (3.5.5) and proof, Lemmas (3.5.2)–(3.5.3); BLGG13II Theorem A and proof of Theorem 3.1.1; LeHung26 Remark 1.3 item 3 and Proposition 3.1; FLHS15 Theorem 1, Lemma 4.2, Theorem 6). Sampled targets 2.2 and 2.5 fall in the changed passages; in the other sampled targets the diff only removes extraction line numbers.
- Library declarations opened at the pin: 0 new (no changed passage names one).
- Cross-roadmap citations resolved: 67 rows above (every section the diff touches, those where it only removes extraction line numbers included); none found nowhere, no cited id dropped by an open pull request, no id of this roadmap dropped.
- Record against `main`: 4 layers, 0 removed or retitled; 1 heading added (the PadicFamilies contract); 0 Lean declarations changed.
- Dependency check: `depcheck: 36 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every supplier named is on `main`.
- Automatic checks: all passed. `Suggested.lean` elaborates with two `declaration uses sorry` warnings (lines 58 and 80) and nothing else; it is unchanged by the pull request.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared beyond the imports recorded in the scope. Alternative (b) and the weight-one step are stated by no other roadmap, on `main` or open (searched for the family through a weight-one form and for a witness form of the five-adic theorem). The open pull request that conflicts with this one does so in other folders; the id added twice, SmoothRepresentationsOfLocalGroups §SR.5.4, is not cited here (the second to merge renumbers its addition and its citations).
- Downstream use: the endpoint §4.4, 4 clauses: non-CM descent → §4.1; local comparison → §4.2; CM branch → §4.3 with ComplexMultiplicationAndExplicitReciprocity §1.4; seed over L → §3.2 through §2.5, §2.2 (b) and §2.4, whose routes are R01 and R02.

Source independence: changed passages only; 6 passages (§2.2 statement and route of (b), §2.4 step, §2.5 first paragraph, the GL2ModularityLifting and ComplexMultiplicationAndExplicitReciprocity contract paragraphs) compared with 4 sources (Kisin09, BLGG13II, FLHS15, LeHung26), none shared; largest share LeHung26, 18 of 49 linked locators; contents not compared, since no layer is added, removed or reordered.

Research link: The endpoint extends Freitas–Le Hung–Siksek 2015 (real quadratic fields) to all totally real fields through the prime switch of Le Hung 2026 and OpenAI 2026, with the lifting theorem of Breuil–Diamond 2014 and Kisin 2009; over ℚ it recovers Breuil–Conrad–Diamond–Taylor 2001. Rests on the README and on LeHung26, FLHS15, Kisin09 as read.

## Not verifiable

- The end of the description, after the point in its Notes for review where the copy read is cut; C01 is about the part read.
- The theorem that an ordinary form of parallel weight one lies in an ordinary family (Wiles, 1988) and Dieulefait–Freitas, Lemma 4.2: not among the texts recorded for this roadmap, not read; R02 names no locator in them.
- Whether a section of SerreWeightAndLevelOptimisation Layer 2 states level lowering by soluble base change for a form special above p: Layer 2 was not read section by section; §§6.9–6.10 were.

## Source issues

- none

## For the human reviewers

- Scope: the most cited source, LeHung26, is a discussion draft of 7 October 2026 whose Theorem 1.1 rests on OpenAI26, also an unrefereed 2026 preprint; its §3.4 takes the mod-five seed from FLHS15, Theorem 3, with no witness condition.
- Published theorem in question: alternative (b) of §2.2 adds a witness hypothesis to FLHS15, Theorem 2 at p = 5 (published), because GL2ModularityLifting §5.19 holds that the argument of FLHS15 §2 covers Taylor–Wiles places only.
- Licence: OpenAI26 is read from a file in a public code repository; no licence is stated in the copy read.
