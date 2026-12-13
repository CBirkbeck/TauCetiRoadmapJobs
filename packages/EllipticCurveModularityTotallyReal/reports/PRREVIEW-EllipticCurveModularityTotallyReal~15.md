# Review of EllipticCurveModularityTotallyReal (pull request #5277 at 9d22877)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 527 changed lines since `d2ef351`. Every passage the diff adds or changes was read (§§2.2, 2.4, 2.5, the scope, the supplier contracts and the references), each supplier section the new routes cite was opened at this head, Wiles' theorem was read at its locator, and the two findings of the previous review were checked: both are repaired. One finding remains, a one-word one: the twist that §2.2 uses to normalise the determinant of the witness is by the wrong character (the square root instead of its inverse), so the determinant it states is not the one obtained. There are no small corrections and two format notes; two questions are left to the humans who approve.

## R01 (P2) — In §2.2 (b), twisting `r′` by the square root of `ε₅ det r′` does not give determinant `ε₅⁻¹`; the inverse square root does

Everything after this sentence in the route of (b) uses `det r′ = ε₅⁻¹` (it gives `μ² = 1` at the places of nonzero monodromy and the shape `(1 ∗; 0 ε₅⁻¹)` away from 5), and an implementer who twists as written does not have it. The route says (lines 636–637) "twisting `r′` by its square root, as Kisin twists his witness in the proof of Theorem (3.5.5), gives `det r′ = ε₅⁻¹`". Put `η = ε₅ det r′`, of 5-power order, with square root `η^{1/2}`. Then `det(r′ ⊗ η^{1/2}) = η · det r′ = ε₅⁻¹η²`, which is `ε₅⁻¹` only when `η = 1`; and `det(r′ ⊗ η^{−1/2}) = η⁻¹ det r′ = ε₅⁻¹`. For instance, if `det r′ = ε₅⁻¹ν` with ν of order 5, the twist as written has determinant `ε₅⁻¹ν²`.

The smallest repair: "twisting `r′` by the inverse of its square root". The rest of the sentence stands: `η^{−1/2}` has 5-power order, so it is trivial modulo 5 and totally even, and the twist is modular with the same reduction, potential ordinarity and monodromy.

## N01 — §2.4, the weight-two member (lines 820–821): "the cuspidal representation of a specialisation of parallel weight two" means a classical one

Wiles' theorem gives classical specialisations at all but finitely many arithmetic points, and there are infinitely many of weight two; "of a classical specialisation of parallel weight two" would say which is taken.

## N02 — Wiles88, the locator "§1.4, p.545" (lines 837 and 1673): §1.4 opens on p.544

The definition of Λ-adic forms over a finite extension of the fraction field of Λ runs over pp.544–545 (Wiles88 lines 693–740); "§1.4, pp.544–545" would cover it.

## Previous findings

- R01 (alternative (b) of §2.2: the component above 5 and the level away from 5 with no provider) — repaired, apart from the slip of R01 above. The component: "the Barsotti–Tate lifts of the trivial representation form one ordinary component and at most one nonordinary one, whatever the residue field (LocalGaloisDeformationRings §4.16, for the duals)", with the base change making `r̄` trivial above 5; §4.16 states exactly this for `ζ_p ∈ K`. The level: the statement of (b) now asks that the witness have "nonzero monodromy at every other finite place where r has", and the route lowers the level at the places W where only the witness is special, by a twist of the coefficients by characters of order 5 on the definite quaternion algebra and a base change of degree 5 at W; each step was recomputed (table below). §2.5 chooses the switch curve close to E also at the places of potentially multiplicative reduction, which gives the new clause.
- R02 (weight change of §2.4 cited from PadicFamilies §5.10) — repaired. π′ is now "its cuspidal representation of parallel weight one, with `rec(π′_v) ≅ (ρ|W_{F_v})^∨` at every place", the family is that of Wiles' Theorem 1.4.1, read at its locator (it is stated for a p-stabilised newform of any level and character, and its proof treats weight one), and PadicFamilies §5.10 is named only for what it does not state. The duals are now consistent: ρ lifts `E[3]`, and the reduction of `ρ^∨` is `r̄`.
- C01 (description) — repaired: the description gives §2.4 with R17.5.13, R17.5.8, R17.5.10, Wiles' theorem and PotentialAutomorphyInfrastructure §2.3, says that alternative (b) is stated in this roadmap, and names LocalGaloisDeformationRings §4.16 as a supplier this pull request adds to it.
- N01 (last Check of §2.4) — repaired: "is needed for the passage through an ordinary family".
- The question on the determinant of the witness — answered by the twist of §2.2 (b); see R01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.2 (b), determinant of the witness | `det r′ = ε₅⁻¹ν`, ν of order 5 | `η = ν`; twist by `η^{1/2}`: `ε₅⁻¹ν²`; twist by `η^{−1/2}`: `ε₅⁻¹` | false as written | R01 |
| §2.2 (b), component above 5, crystalline place | completion with residue field `𝔽₂₅`, r and r′ nonordinary; r̄ trivial | `det r̄ = ε̄₅⁻¹ = 1` gives `ζ₅ ∈ K_v`; §4.16(2): at most one nonordinary component for every residue field; (1): one ordinary | same component | none |
| §2.2 (b), place of nonzero monodromy above 5 | duals `μ(ε ∗; 0 1)`, `μ′(ε ∗; 0 1)` | `det = ε` gives `μ² = 1`; `μ ≡ 1` mod 5 and `−1 ≢ 1`: `μ = μ′ = 1`; one ring of §5.22 | holds | none |
| §2.2 (b), W: `Nw ≡ 1 mod 5` | r′ special at w, r̄ trivial | reduction of `(1 ∗; 0 ε₅⁻¹)` trivial gives `ε̄₅(Frob_w) = 1`, `Nw ≡ 1`; `k_w^×` cyclic of order divisible by 5 | holds | none |
| §2.2 (b), twisted coefficients | level with trivial stabilisers, `χ_w` of order 5 | values of `χ_w` are 5th roots of unity, `≡ 1` modulo the uniformiser; forms are functions on a finite set: same reduction, same operators away from W; `χ_w(a/d)` trivial on scalars | 𝔪 occurs | none |
| §2.2 (b), g at w | Iwahori eigencharacter `(χ_w, χ_w⁻¹)`, `χ_w² ≠ 1` | Jacquet module has `χ₁, χ₂` restricting to `χ_w, χ_w⁻¹`; ratio ramified, so irreducible principal series, N = 0; Steinberg twists and characters have equal diagonal characters | principal series | none |
| §2.2 (b), base change at W | `K_w(ϖ^{1/5})/K_w`, `μ₅ ⊂ K_w` | cyclic of degree 5, totally tamely ramified; norms of units reduce into `(k_w^×)⁵`, on which `χ_w` is trivial | unramified above W | none |
| §2.2 (b), ordinarity of g above 5 | level `GL₂(𝒪_v)`, weight two | Frobenius roots α, β with `v(α)+v(β) = v(q_v) > 0`, both ≥ 0: `α+β` unit ⇔ one root a unit; `T_v(g) ≡ T_v(r′)` mod 𝔪 | matches r | none |
| §2.2 (b), Kisin's condition | projective image `PGL₂(𝔽₅) ≅ S₅`, `det = ε̄₅⁻¹` | sign = character of `L(√5)/L`, nontrivial; `[L(ζ₅):L] = 4`; `S₅^ab` of order 2 | holds (unchanged) | none |
| §2.4, Wiles' theorem | F totally real, weight one, level 𝔫 prime to p, ρ unramified above p | roots of `x² − c(𝔭,f)x + χ(𝔭)` are Frobenius eigenvalues, roots of unity; stabilised form of level `𝔫∏𝔭`; Theorem 1.4.1 lifts it at the same level, cuspidal | applies | none |
| §2.4, congruence | integral closure of Λ in a finite extension | finite over a complete local ring and a domain, so local: all specialisations congruent modulo its maximal ideal; weight-two points `(2, ζ)` infinitely many, almost all classical | holds | N01 |
| §2.4, duals | 11a1, p = 3, good place v | weight-one eigenvalue = trace of ρ at arithmetic Frobenius = trace of `ρ^∨` at geometric Frobenius; weight two: trace of `ρ_{π₂,ι}` at geometric Frobenius; ρ lifts `E[3]`, `ρ^∨` lifts `r̄` | consistent | none |
| §2.4 Check, supersingular at 3 | E/ℚ good supersingular at 3 | inertia through `ω₂, ω₂³`, irreducible at 3; eigenvalue 0 at 3: no ordinary stabilisation | holds for the family route | none |
| §2.5, local conditions | v above 5 and v of potentially multiplicative reduction | `v(j) < 0` open; finitely many places; Y is `ℙ¹_K`; IG.2.7 gives the Hilbert point | E′ special wherever E is | none |
| §2.5, mod-three image | `SL₂(𝔽₃)` on `𝔽̄₃²` | order 24; line stabilisers of order 6 or dividing 4 | irreducible (unchanged) | none |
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
| §2.2 (b) | GL2ModularityLifting §5.6 | yes | yes: every point on the component of a modular point | the component is now fixed by LocalGaloisDeformationRings §4.16 and §5.22 |
| §2.2 (b) | GL2ModularityLifting §5.7 | yes | yes: cited only as the potentially Barsotti–Tate case with residue field `𝔽₅` at nonordinary places | |
| §2.2 (b) | GL2ModularityLifting §5.20 | yes | yes: definite algebra ramified at Σ (above p allowed), level neat at an auxiliary place, trivial stabilisers, Kisin's condition | the character at W and the operators `T_v` above 5 are added in the route here |
| §2.2 (b) | LocalGaloisDeformationRings §4.16 | yes | yes: `ζ_p ∈ K`, trivial residual data: one ordinary component, at most one nonordinary, every residue field, also for the dual lifts | new supplier, on `main` |
| §2.2 (b) | GL2AutomorphicRepresentationsAndTransfer R16.2.1, R16.3.1 | yes | yes: the classification and `rec(I(χ₁,χ₂)) = χ₁ ⊕ χ₂`, N = 0 | the passage from the Iwahori eigencharacter to the principal series is by the Jacquet module |
| §2.2 (b) | AutomorphicGaloisRepresentations §§4.4, 4.7 | yes | yes: the Weil–Deligne parameter away from λ; the full parameter at v above p | unit `T_v` ⇔ ordinary follows from §4.7 and weak admissibility |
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
| §2.4 | GL2AutomorphicRepresentationsAndTransfer R17.5.8, R17.5.10 | yes | yes: cusp form with `rec(π_v)` the dual of ρ on the Weil group, holomorphic of parallel weight one | π′ is now the form of ρ only |
| §2.4 | GL2AutomorphicRepresentationsAndTransfer R16.6.3–R16.6.4 | yes | yes: weight conversion | |
| §2.4 | GL2ModularityLifting §5.3 | yes | yes | |
| §2.4 | ArithmeticGaloisRepresentations §§1.7, 1.9, 5.3 | yes | yes: semisimplification, reduction, recognition by Frobenius polynomials | PadicFamilies §5.10 is no longer cited as an input; the family is Wiles' (Wiles88, Theorem 1.4.1) |
| §2.4 | PotentialAutomorphyInfrastructure §2.3 | yes | yes: descent along a soluble extension of totally real fields, irreducible restriction | |
| §2.4 | AutomorphicGaloisRepresentationsPartII AG2.P | yes | yes |  |
| §2.4 | AutomorphicGaloisRepresentations §3.10 | yes | yes |  |
| §2.4 | ArithmeticGaloisRepresentations §§4.1, 6.1–6.2 | yes | yes: oddness, the Tate module, the Weil pairing |  |
| §2.5 | InverseGaloisAndArithmeticFundamentalGroups IG.2.7 | yes | yes: Hilbert points in prescribed local opens at finitely many places | now also at the places of potentially multiplicative reduction |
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

- Source locators checked against the text: 8 (Wiles88: ordinary and Λ-stabilised forms and Theorem 3, pp.530–532; p-stabilised newforms in weight one, p.538; §1.2, pp.536–537; §1.4, pp.544–545; Theorem 1.4.1, p.546, and the end of its proof, p.551; Kisin09, proof of Theorem (3.5.5), the twist, line 4038). Sampled targets 2.2, 2.4 and 2.5 fall in the changed passages; in the other sampled targets the diff against `main` only removes extraction line numbers, checked by the previous review, and nothing in them changed since.
- Library declarations opened at the pin: 0 new (no changed passage names one).
- Cross-roadmap citations resolved: 70 rows above; the new or changed ones (LocalGaloisDeformationRings §4.16, GL2AutomorphicRepresentationsAndTransfer R16.2.1 and R16.3.1, AutomorphicGaloisRepresentations §§4.4 and 4.7, ArithmeticGaloisRepresentations §§1.7, 1.9, 5.3, GL2ModularityLifting §§5.3, 5.6, 5.20, 5.22) were opened at this head; since the head of the previous review only this README changed, so its other rows stand. None found nowhere; no cited id is dropped by an open pull request, and this pull request drops no id of this roadmap.
- Record against `main`: 4 layers, 0 removed or retitled; 1 heading added (the LocalGaloisDeformationRings contract); 0 Lean declarations changed.
- Dependency check: `depcheck: 36 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every supplier named is on `main`.
- Automatic checks: all passed. `Suggested.lean` elaborates with two `declaration uses sorry` warnings (lines 58 and 80) and nothing else; the pull request does not change it.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared beyond the imports recorded in the scope. Wiles' lifting theorem through weight one and the five-adic theorem with a witness are stated by no other roadmap, on `main` or open (searched for the theorem number, for Λ-adic families through weight one and for the witness); PadicFamilies §5.10 and NoncommutativeAndEquivariantIwasawa §F.5 state families only at tame level equal to the conductor, classical from weight two. The open pull request that conflicts with this one does so in other folders; the id added twice, SmoothRepresentationsOfLocalGroups §SR.5.4, is not cited here (the second to merge renumbers its addition and its citations).
- Downstream use: the endpoint §4.4, 4 clauses: non-CM descent → §4.1; local comparison → §4.2; CM branch → §4.3 with ComplexMultiplicationAndExplicitReciprocity §1.4; seed over L → §3.2 through §2.5, §2.2 (b) (GL2ModularityLifting §§5.3, 5.6, 5.20, 5.22, LocalGaloisDeformationRings §4.16) and §2.4 (GL2AutomorphicRepresentationsAndTransfer R17.5.8, R17.5.10, R17.5.13, Wiles88 Theorem 1.4.1, PotentialAutomorphyInfrastructure §2.3).

Source independence: changed passages only; 5 passages (§2.2 statement of (b), its three route paragraphs, the §2.4 step) compared with 3 sources (Wiles88, Kisin09, FLHS15), none shared: the lowering of the level in §2.2 is not Kisin's route, and the §2.4 step restates Wiles' theorem in one sentence of its own; largest share LeHung26, 18 of 51 linked locators; contents not compared, since no layer is added, removed or reordered.

Research link: The endpoint extends Freitas–Le Hung–Siksek 2015 (real quadratic fields) to all totally real fields through the prime switch of Le Hung 2026 and OpenAI 2026, with the lifting theorems of Breuil–Diamond 2014 and Kisin 2009 and Wiles' 1988 ordinary families; over ℚ it recovers Breuil–Conrad–Diamond–Taylor 2001. Rests on the README and on LeHung26, FLHS15, Kisin09, Wiles88 as read.

## Not verifiable

- Dieulefait–Freitas, Lemma 4.2, as FLHS15 quote it: not among the texts recorded for this roadmap; untouched by the change since the previous review.
- Wiles88 is an OCR of a scan: the statement of Theorem 1.4.1 and the page numbers were read, the displayed formulas of its proof only in part (Wiles88 lines 785–806, 956–1024).

## Source issues

- none

## For the human reviewers

- Scope: the most cited source, LeHung26, is a discussion draft of 7 October 2026 whose Theorem 1.1 rests on OpenAI26, also an unrefereed 2026 preprint; its §3.4 takes the mod-five seed from FLHS15, Theorem 3, with no witness condition.
- Published theorem in question: alternative (b) of §2.2 adds a witness hypothesis to FLHS15, Theorem 2 at p = 5 (published), and its route lowers the level of the witness by an argument written in this roadmap, not taken from a source.
- Licence: OpenAI26 is read from a file in a public code repository; no licence is stated in the copy read.
