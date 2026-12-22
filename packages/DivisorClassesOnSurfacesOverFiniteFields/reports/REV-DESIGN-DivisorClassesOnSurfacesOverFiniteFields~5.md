<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/40568#issuecomment-7930757864 -->
Review (codex) of b69c8d1

Verdict: needs_changes

**Source independence:** 20 passages compared with 8 source keys and the supplier texts; the sampled passages were compared with the source/supplier texts identified above; additional comparisons covered §6.3's span argument, §10.2's package argument, the Jacobian-embedding route, the §9.1 parameter argument and §10.8's conclusion. No copied non-mathematical passage or reused table was established. Largest share: OAI26TCD, 26 of 106 source-key occurrences before References (occurrences, not distinct theorems). Its contents, lines 324–341, were read: Layers 1–5 develop the classical consequences before the planar and geometric joints, and Layer 10 compares statement packages; these are not a one-to-one reproduction of its sections. The needs of §§7.3,8.4,8.5,9.1 force the joint-to-assembly order.

**Research link:** Divisor Tate, Brauer finiteness and function-field BSD are linked in Tate (1966), Milne (1986), Geisser (2021) and Geisser–Suzuki (2020). The read statements of GEI21 Corollary 5.4 and GS20 Corollary 4.5 support that connection; OAI26TCD supplies the separate formal-development programme retained as conditional here.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry. Tate's Séminaire Bourbaki account (1966) and Milne's American Journal of Mathematics 108 (1986) supply classical context; native schemes, cohomology and abelian varieties connect the lowest layers to the pins.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The two supplier results remain proposals rather than available supplier sections.

   The proofs of §§5.2 and 10.2 cannot obtain their advertised inputs from the cited suppliers. In `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md`, the contracts at lines 1889–1906 and 1980–2004 describe the universe comparison and the embedding in a Jacobian. Neither proposed unit is present in `additions/`, and there is no `additions.json`. On main, `TauCetiRoadmap/SchemeAndStackFoundations/README.md:6669` starts §2.25, the last section of Layer 2; `TauCetiRoadmap/JacobianChallenge/README.md:1040` starts §E.7, the last section of Layer E. Neither contains the proposed next section. The descriptions in `design/plan.json` do not supply sections of those roadmaps. The two open versions of SchemeAndStackFoundations §2.26 concern different subjects (C01).

   Re-raised: F02. The response that unit files must wait for the package stage conflicts with this review's explicit requirement that these supplier additions be delivered with the change, and its express rejection of the “outside this folder” response to such a gap. A simulation of a future addition does not make that addition available. Materialize the two already written units and their addition records, retaining their general statements and prerequisites, and cite their exact ids. If the lane actually prevents those authorized deliverables, the maintainer must resolve that delivery restriction; it is not a mathematical reason to accept the unavailable contracts. The intended statements pass the boundary tests below: degree-zero cohomology is preserved by lifting, and in dimension one the Jacobian embedding is biduality.

2. **F02** (P2) The new dual-test comparison has two roadmap owners.

   The repair removes the uncited generic price construction, but its replacement introduces a second planned proof of the same comparison. Section 6.3(i), `packages/DivisorClassesOnSurfacesOverFiniteFields/design/README.md:1060–1063`, proves that, outside number fields, dual testing is membership in a span with the same cardinality bound. Open pull request 7654 states exactly this comparison in `TauCetiRoadmap/PlanarPricesInPositiveCharacteristic/README.md:33–39`, §1.1, including the consequence for asymptotic spans, and explicitly claims it in Scope and ownership. Its additional site parameter changes none of the object here: specialize its sites to ℝ². Both use ArithmeticTensorPricesPartII §8.4. The underlying separation result is already `Submodule.exists_dual_map_eq_bot_of_notMem`, `Mathlib/LinearAlgebra/Dual/Lemmas.lean:351`.

   Give this comparison a single owner in a permitted earlier position and cite it from the other roadmap; retain this roadmap's filed input (P_L) and its particular m = 0 comparison. PlanarPricesInPositiveCharacteristic is not among this design's permitted suppliers, so merely adding an upward citation is not a repair. One repair consistent with the present supply direction is to retain ownership here and have the later planar roadmap cite this section; another requires an explicitly coordinated earlier owner and merge order. The overlap is an equality of statements, not just vocabulary: over 𝔽₂², Q = {e₁}, e₁ passes both tests and e₂ fails both, with e₂* giving pairings 0 and 1. With Q empty, both tests accept exactly 0.

**Summary.** Four of the five previous findings are repaired in their mathematical substance. The two proposed supplier additions still have no deliverable units, and the new comparison of dual tests with spans duplicates a target of another open roadmap. There are two blocking findings, one small correction concerning colliding supplier numbers, and no format notes.

## C01 — The proposed universe-comparison number collides with two unrelated additions.

The next merger must not silently make §10.2 cite a different construction. Pull request 7673 has `TauCetiRoadmap/SchemeAndStackFoundations/README.md:6697`, §2.26, on the ℓ-adic Kummer sequence; pull request 7685 has the same file at line 6855, §2.26, on étale direct images along integral morphisms. Neither is the universe comparison proposed here. The second and later changes to merge renumber their additions and all their citations. These are numbering collisions, not dependencies on those revisions.

## Verified sound

The review compared the five previous findings individually. Findings are identified below by the F identifiers used in the previous repair, whose earlier adversarial table called them R identifiers.

| Previous finding | Current passage | Result |
|---|---|---|
| F01, differential normalization | §5.3, lines 903–913: “ω extends to a generator of the line bundle det ω_𝒜” and independence “among the forms that generate … over the same U” | Repaired. GS20 §2, printed p. 5, and Proposition 4.2 retain precisely this condition. |
| F02, supplier units | Contracts, lines 1889–1906 and 1980–2004: “Addition §2.26” and “Addition §E.8” | Not repaired; R01. The mathematical descriptions are present; the supplier units are not. |
| F03, roots of unity | §3.3(c), lines 523–526: “every root of unity ζ” and line bundles “on X_(k_n)” | Repaired. The finite-extension argument now supplies every root-of-unity part, not only eigenvalue 1. |
| F04, generic prices | §6.3: “These are the objects, words, dual tests and asymptotic order … of ArithmeticTensorPricesPartII §8.4” | Previous ownership defect repaired. The newly added comparison has the separate overlap R02. |
| F05, package compatibility | §10.1: “proj_n(pullZ(f)(x))” is the finite-level pullback; “the coefficient maps are pullback of units”; c₁ is fixed by its projections | Repaired. Compared with OAI26CC, TateDivisorsSurface.lean, Adic.smul, compat, limit, pullZ_proj, Kummer.transition, canonical, picIso_cl and c1_proj. |

The unchanged computed rows of the preceding adversarial table were retained as prior evidence, rather than treating its prose summaries as computations. The present table recomputes the seeded sample, the repairs and the headline normalizations. No proof of a named planar, resolution or joint input is being certified.

| Statement | Instances tried | Values computed on the two sides | Result / change |
|---|---|---|---|
| 1.1, twisted Frobenius | ℙ¹/𝔽₂, ℓ = 3 | HZ = ℤ₃; cl O(1) = 1; twisted F(1) = 1. Untwisted F(1) = 2, so its fixed submodule is 0. | Twist and geometric convention agree. |
| 1.1, dimension zero | Spec 𝔽₄ over 𝔽₂ | Geometric fibre has two points; H² = 0; class image = 0; invariants = 0. | Agrees. |
| 1.2, integral predicate | ℙ²; Enriques surface, p odd and ℓ = 2 | ℙ²: class span = invariants = ℤ_ℓ. Enriques torsion: cl ω has order 2 and lies in the invariant span; omitting torsion loses ℤ/2. | Integral target retains torsion. |
| 1.3, constants | ℙ¹ over 𝔽_(q²), viewed over 𝔽_q | F(a,b) = (b,a); invariants ℤ_ℓ(1,1); projection to one component sends (1,1) to 1. | Both directions of integral comparison agree. |
| 1.4, degree | Closed points of degrees 2 and 3 | deg(Q − P) = 3 − 2 = 1; class image = ℤ_ℓ. Hypothetically all degrees even: image at ℓ = 2 is 2ℤ₂. | Degree-one divisor, not rational point, is required. |
| 2.1, pole | ℙ²; two disjoint copies | P₂ = 1 − qT, pole order 1 = ρ; for two copies P₂ = (1 − qT)², order 2 = ρ. | Component additivity agrees. |
| 2.1, generalized eigenvectors | J = [[1,1],[0,1]] | dim ker(J − 1) = 1; multiplicity of 1 = 2. | Semisimplicity clause is substantive, not a dimension tautology. |
| 2.3, Artin–Tate | ℙ²; E × E′ with distinct traces a,b | ℙ²: both sides 1. Product: determinant −1, absolute determinant 1, α = 1; left = (a − b)²/q, right = #Br/q. | Exponent and absolute determinant agree. |
| 3.3(c), repaired target | Nonsplit quadric | F = [[0,1],[1,0]], F² = I; eigenvectors (1,1),(1,−1). Original-field span is the first line; quadratic-extension span is all ℚ_ℓ². | Correct extension field is essential. |
| 3.3(c), Jordan control | J = [[−1,1],[0,−1]] | J² = [[1,−2],[0,1]] ≠ I over ℚ_ℓ, also for ℓ = 2. | Fⁿ = I excludes the nontrivial Jordan block. |
| 3.4, one-cycles | ℙ³; e = 2 | H²(1) and H⁴(2) each have dimension 1; η sends plane class to line class. For e = 2, η⁰ is identity. | Correct degree and twist. |
| 4.2, Ш | A = 0; constant elliptic curve over 𝔽_q(t) | Zero coefficient group gives kernel 0 and cardinal 1; constant case Br(E × ℙ¹) = Br(E) = 0, so #Ш = 1. | All-place normalization agrees. |
| 4.4, regulator | Rank 0; rank 1, height h > 0 | Empty determinant = 1; replacing a rank-one basis by its negative changes h to −h but abs(det) stays h; logarithmic rescaling multiplies it by log q. | Nonzero, basis-independent normalization. |
| 4.5, BSD | Constant E/𝔽₂ of trace 1 | N₀ = 2, χ = 1, rank = 0, Reg = 1, c_v = 1; L(1) = 2/2² = 1/2; RHS with #Ш = 1 is 1/2. | q^χ sign agrees; inverse sign would force #Ш = 4. |
| 5.3, repaired volume | Same E, U = 𝔸¹; ω₀ versus tω₀ | Allowed ω₀: (N₀/q)/q⁻¹ = 2; formula q(N₀/q) = 2. Excluded tω₀ gives 4. | F01 repaired. |
| 5.3, allowed change of form | U = 𝔾_m, ω₀ and tω₀ | abs(t)_0 abs(t)_∞ = q⁻¹q = 1; both volumes N₀²/q = 2. | Independence now true on its domain. |
| 5.3–5.4, zero variety | A = 0 | Lie quotient volume = 1; Ш cardinal = 1; L = 1; order 0; RHS 1. | No 0/0 or vanishing leading coefficient. |
| 6.1, spectral input | Two sites distance d > 0; triangular flattening | Two sites: F(w) = 2, d log₂2 = d. Flattening at one triangular vertex: F(w) = (2,2,1), logs = (1,1,0). | Flattening cannot realize three positive distances. |
| 6.3, new comparison | Q = {e₁} in 𝔽₂²; Q empty | e₂* annihilates e₁ with value 0 and pairs 1 with e₂; empty Q has span {0}. | Mathematics agrees; ownership R02. |
| 6.3, m = 0 | z ≤ s | Packet (1,z) produces z^⊗n with one word; 1 ≤ 2^(εn). | Extra covering case is automatic. |
| 6.3, false price candidate | π = 0, distinct sites distance 1 | Four generic laws give 0 = 0 or 0 ≤ 0; wire law asks 0 = 1. | (P_L) is not a tautology or inferred existence. |
| 8.4, Frobenius charges | p = 2, n = 5, P = 2 | P⁻¹ = 3 mod 5; 2·3 = 1 mod 5; surface pushforward rank multiplier P² = 4. | Inverse charge and rank agree with §3.5.1 of source. |
| 9.1, surface assembly | q = 4, t = 16, A = C = 1 | d = 2⁵⁶, R = 2⁵², s = 2⁸; qR = 2⁵⁴ ≤ d; s/R = 2⁻⁴⁴ ≤ t⁻¹⁰ = 2⁻⁴⁰. | Parameter inequalities agree. |
| 10.1, pullback | Identity on ℙ¹, n = 1 | proj₁(1) = 1 mod ℓ; zero pullback gives 0, identity gives 1. | Repaired projection law excludes zero. |
| 10.1, coefficient map | Primitive ℓ²-th root ζ, identity map | Canonical map gives ζ; trivial map gives 1 ≠ ζ. At n = 0, μ₁ = 0. | Unit-pullback and level-zero laws agree. |
| 10.3, divisor headline | Empty scheme and ℙ¹ | Empty: image = fixed space = 0; ℙ¹: image = fixed module = ℤ_ℓ, rationally ℚ_ℓ. | Low dimensions retained. |
| 10.5 and 10.8, BSD headline | A = Spec K | Points rank 0, torsion cardinal 1, Ш cardinal 1, polynomials 1, continuation (1,1), order 0, c = 1. | Existential data and universal formula have the expected values. |
| Proposed universe comparison | Separably closed point | H⁰(G) = G, H⁰(G↑) = G↑; Hⁱ = 0 on both sides for i > 0. | Statement survives boundary test; delivery R01. |
| Proposed Jacobian embedding | g = 1; product abelian surface | g = 1: biduality, dimensions 1 = 1. Surface: Γ² ≥ 10 gives genus ≥ 6, hence dimension 2 < dim Jac Γ. | Closed immersion, not an isomorphism in general. |

### Source sample

The fifteen sampled targets were read with the following direct evidence. Source numbering refers to the cached versions recorded in the manifest, not presumed published renumbering. The extra FunctionFieldBSD.lean source was fetched legally from the author's repository at the manifest's commit under the existing OAI26CC key; its existing manifest entry was preserved.

| Target | Locator read | Outcome |
|---|---|---|
| 1.1 | OAI26TCD Theorem 1.1, p. 1; EtaleCohomologyFoundations §§0.9, F.4.4–F.4.6 | Twisted cycle map, finite generation and continuous action agree. |
| 1.2 | CTS09 §2, final paragraph, p. 5, lines 199–208; MotivesAndAlgebraicCycles §7.2 | Rational divisor Tate implies the integral versions; the general integral Tate claim is not asserted. |
| 1.4 | OAI26TCD Corollary 14.1 proof, p. 74; FunctionFieldArithmetic §0.2; EtaleCohomologyFoundations §0.11 | Degree-one divisor and trace supply the claim; no rational-point hypothesis. |
| 2.1 | MIL86 Proposition 0.3, p. 300, Remark 8.5, p. 347; MOR19 Proposition 4.1(i),(iv), pp. 24–25 | Independence, pole order and generalized-eigenvalue distinction agree. Older alternate scan locators have the limits below. |
| 2.3 | MIL88 Proposition 6.4 and Remarks 6.5, 6.7, pp. 94–95; OAI26TCD Corollary 14.1 proof, pp. 75–76 | Surface exponent, discriminant and torsion terms agree with the readable expression in OAI26TCD; MIL88's displayed formula is absent from the extraction. |
| 3.3 | OAI26TCD Corollary 14.1, pp. 74–75, especially lines 3741–3744; GEI21 Corollary 5.4, pp. 21–22 | Finite-extension consequence now included; SurfaceTate remains a hypothesis. |
| 3.4 | MIL86 Remark 8.7, p. 348; GEI21 Corollary 5.4; OAI26TCD Corollary 14.1 | Degree 2e−2, twist e−1 and ample-class argument agree. |
| 4.2 | OAI26TCD Proposition 13.2 proof, p. 63, lines 3124–3132; native Sha definition | Henselization/completion local conditions and torsion argument are stated there. |
| 4.4 | OAI26TCD §1.2, p. 2; HeightsRationalPointsAndObstructions §§0.21, 1.10, 1.11 | Natural logarithms and empty determinant agree; finite trace points explain finite generation and the torsion kernel. |
| 4.5 | GS20 Proposition 4.4 and Corollary 4.5, pp. 10–11; OAI26TCD formula (1.1), p. 2 | Positive χ exponent and the (log q)^r conversion agree. |
| 5.3 | GS20 §2, pp. 5–6, Propositions 4.1–4.4, pp. 8–10 | Corrected differential condition and volume cancellation verified. KT03 remains uncertified. |
| 6.1 | OAI26TCD Definition 2.18 and Theorem 2.20, p. 15 | Positive scale on a positive-diameter placement agrees; existence remains an input. |
| 8.4 | OAI26TCD Theorem 3.11, p. 21, §3.5.1, p. 22 | Uniformity, common Frobenius power, inverse charge and P² rank agree. |
| 10.1 | OAI26CC TateDivisorsSurface.lean, Adic and Kummer, lines 173–279 | All restored compatibility fields match their mathematical meanings. |
| 10.5 | OAI26CC FunctionFieldBSD.lean, Comparator.birch_swinnerton_dyer, lines 725–752 of its extraction | Packages precede bases; restrictions precede universal dual/height/local-factor choices; nonzero coefficient and punctured limit retained. |

No new assertion of a planar input, resolution statement or joint theorem was substituted for the filed conditional statements. KT03 and GAB83 are settled dispositions, not fresh missing-source requests. The manifest's warning that KAH23's published numbering was not checked does not affect citations explicitly made to its arXiv v3 numbering.

### Changed supplier citations

Each file below is `TauCetiRoadmap/<name>/README.md`; line numbers refer to the copies opened in this review. These checks establish that the supplier states the input, not that it has already proved it in Lean.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3 | NeronModelsAndSemistableAbelianVarieties §1.11 | yes | yes | Line 555: invariant-differential lattice, rank g and generic comparison. |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §2.2 | yes | yes | Line 663: finite component group and rational components. |
| 5.3 | NeronModelsAndSemistableAbelianVarieties §2.3 | yes | yes | Line 731: Chevalley decomposition over a perfect field; residue fields here are finite. |
| 5.3 | ReductiveGroupsPartII §RG2.3.7 | yes | yes | Line 4871: Lang and rational-point surjectivity with connected kernel. |
| 5.3 | SchemeAndStackFoundations §2.6 | yes | coherent cohomology input | Line 4913; the specific adelic volume computation is GS20 Proposition 3.2. |
| 5.3 | SchemeAndStackFoundations §3.3 | yes | Riemann–Roch input | Line 6861; not itself the local Haar formula. |
| 6.3 | SpectralPointsOfPlacedTensors §1.1 | yes | yes | Pull request 6836, line 39: grouping and restriction compatibility. |
| 6.3 | SpectralPointsOfPlacedTensors §1.2 | yes | yes | Same head, line 58: labels and wires, including colocation. |
| 6.3 | SpectralPointsOfPlacedTensors §1.3 | yes | yes | Same head, line 79: placed tensors, products and grouping. |
| 6.3 | ArithmeticTensorPricesPartII §8.4 | yes | yes | Pull request 6991, line 777: short entries, words, orders and price laws. Its plane existence is characteristic zero only. |
| 10.2 | EtaleCohomologyFoundations §0.9 | yes | yes | Kummer first Chern class with its trace normalization. |
| 10.2 | SchemeAndStackFoundations §2.1 | yes | yes | Line 4650: cohomology pullback requires the specified constant-sheaf comparison. |
| 10.2 | SchemeAndStackFoundations Layer 2, universe comparison | proposed only | no available unit | R01. A left adjoint and a universe comparison are different inputs. |

Section 3.3's changed Needs line adds its own §2.1, not an external supplier. Section 10.1's other changed inputs are pinned library declarations, listed next.

Pinned declarations opened directly include:

| Declaration | File and line at pin | What it supplies |
|---|---|---|
| CategoryTheory.Sheaf.H | Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60 | Ext from the constant lifted integer sheaf; no automatic coefficient-universe invariance. |
| AlgebraicGeometry.Scheme.smallEtaleTopology | Mathlib/AlgebraicGeometry/Sites/Etale.lean:51 | Small étale topology. |
| ContinuousCohomology.tateShafarevich | Mathlib/RepresentationTheory/Homological/ContCohomology/Sha.lean:72 | Intersection of restriction kernels for a representation and family of fields. |
| Submodule.exists_dual_map_eq_bot_of_notMem | Mathlib/LinearAlgebra/Dual/Lemmas.lean:351 | Separating functional with projective quotient; quotients of vector spaces qualify. |
| TauCeti.CoordTensor | TauCeti/LinearAlgebra/CoordTensor/Basic.lean:99 | Dimensions and coefficient arrays; zero dimensions allowed. |
| TauCeti.asymptoticSpectrum | TauCeti/Algebra/Order/AsymptoticSpectrum/Spectrum.lean:32 | Addition, multiplication, unit and monotonicity laws; not Euclidean wire existence. |

The broader earlier declaration audit is not represented as a fresh opening of every declaration in this round. Likewise the mechanical citation audit is not a substitute for a semantic reading of every unchanged supplier proof route.

Overlap check: read TwistedBundlesAndHermitianPencils, PlanarPricesInPositiveCharacteristic, RankTestsAndBlockApproximation, ArithmeticTensorPricesPartII, SpectralPointsOfPlacedTensors, ArithmeticTensorPrices, LefschetzPencilsAndVanishingCycles and MordellLawrenceVenkateshPartII; dual tests versus spans have the competing owners in R02; generic dual-test prices belong to ArithmeticTensorPricesPartII, placed tensors to SpectralPointsOfPlacedTensors, geometric prices to ArithmeticTensorPrices, and pencils to LefschetzPencilsAndVanishingCycles. RankTestsAndBlockApproximation expressly excludes the manuscript's simultaneous-approximation and rank-test form used here (its Scope, line 922); TwistedBundlesAndHermitianPencils uses the strong-Brauer/exclusion route, not the transition-bundle joint of §8.4. No shared Hodge–Deligne-system target was found with MordellLawrenceVenkateshPartII. No second copy of this roadmap on main was established.

### Mechanical checks and statement-file scope

Dependency output:

```text
candidate: DivisorClassesOnSurfacesOverFiniteFields is not in the merge order yet; checked as if placed after ArithmeticTensorPricesPartII (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 274 edges, 0 problem(s)
```

Section output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorPricesPartII (#6991 at 571f6d5); SpectralPointsOfPlacedTensors (#6836 at ccb2323)
sections: 0 finding(s) against c3f1592440b9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE output. These passes do not materialize the two units in R01. No tool, merge-order file, design statement or source-manifest entry was edited.

This is a design and contains no Suggested.lean. Elaboration: **not available (this lane does not elaborate)**. There are no sorried declarations here to probe, no imports to validate, and no Lean binder-retention test was performed. This is not a claim of a passing package acceptance test. The overview's four headlines are divisor/one-cycle Tate, the one-surface Brauer/pole/Artin–Tate consequence, global function-field BSD, and the surface theorem from the planar input and three joints. The statement-file headlines are separately retained in §§10.3, 10.5 and 10.8. External Comparator names are source locators, not claimed pinned declarations.

Downstream use: surface divisor Tate, 7 clauses: finite field and geometric closure → Conventions and §1.1; ℓ invertible → §1.2; dimension ≤ 2 including empty → §§1.3–1.4; planar input → §§6.1–6.2; three joints → §§7.3,8.4,8.5; assembly → §9.1; existential canonical packages → §§10.1–10.3, with the universe input blocked by R01.

Downstream use: divisor and one-cycle Tate, 5 clauses: finite-field surface hypothesis → §1.2; arbitrary dimension → §3.1; finitely generated fields and smooth varieties → §3.2; integral divisors and root-of-unity semisimplicity → §3.3 and MotivesAndAlgebraicCycles §7.2; degree 2e−2 and twist e−1 → §3.4 and DeligneWeightsAndPurity §9.6.

Downstream use: function-field BSD, 9 clauses: base, constants, completions → §§4.1,10.4; all-place Ш → §4.2; all local factors and continuation → §4.3; finite generation and regulator → §4.4; components and χ → §4.5; Ш finiteness → §§5.1–5.2, blocked by R01's Jacobian input; leading coefficient → corrected §5.3 and §5.4; package-level universal choices → §§10.4–10.5; separate formal antecedents and deduction → §§6.3,10.6–10.8. The filed formal route is not replaced by the published conditional route.

### Filed text

The comparison is with the filed text, board issue 40539. Its fourteen numbered sections are accounted for as follows; this table records mathematical carriage, not a claim to have rebuilt the external development.

| Filed section | Current location | Status |
|---|---|---|
| 1 | §10.1; native projectivity and line bundles in conventions/contracts | Reworded; restored adic and Kummer laws repair F05. |
| 2 | §10.2 | Reworded; existence and uniqueness retained, delivery gap R01. |
| 3 | §10.4 | Reworded: completion, degree, dual, height, local-factor, continuation, volume and restriction predicates. |
| 4(a)–(c) | §§6.1–6.2 | Reworded/cited: ArithmeticTensorPrices §§8.5,9.2,9.3. |
| 4(d) | §6.3 | Reworded: (P_L) retained as an input; added generic comparison has R02. |
| 5 | §10.6 | Reworded: (R), (R₀) and implication retained. |
| 6 | §§7.1–7.3 | Reworded: rank-test joint remains named input. |
| 7 | §§8.1–8.4 | Reworded: geometric joint remains named input. |
| 8 | §8.5 | Reworded: rank-test construction remains named input. |
| 9 | §§1.3–1.4,9.1,10.2 | Moved: assembly and low-dimensional cases. |
| 10 | §1.2 | Cited: MotivesAndAlgebraicCycles §7.2, with explicit comparison. |
| 11 | §§6.2,9.1,10.3 | Carried by composition of the geometric-to-spectral input and assembly. |
| 12 | §10.7(a),(b) | Reworded: transcribed formal joints; (c) is an added published route. |
| 13 | §10.8 | Reworded: (P_L), (R) and formal joints retained. |
| 14 | Layers 2–5 | Reworded/cited; root-of-unity consequence now in §3.3(c). |

Filed text: 14 sections compared; departures: none.

### Beyond the filed text

Layers 1–5 expand the classical general library and give the separate published conditional BSD route; §3.5 supplies the repaired lifting route, §5.3 spells out the volume normalization, §6.3 adds the dual-test comparisons, and the contracts propose the two general supplier additions. The extra Checks and the extension-field description in §3.3(c) do not replace filed targets.

Source independence: 20 passages compared with 8 source keys and the supplier texts; the sampled passages were compared with the source/supplier texts identified above; additional comparisons covered §6.3's span argument, §10.2's package argument, the Jacobian-embedding route, the §9.1 parameter argument and §10.8's conclusion. No copied non-mathematical passage or reused table was established. Largest share: OAI26TCD, 26 of 106 source-key occurrences before References (occurrences, not distinct theorems). Its contents, lines 324–341, were read: Layers 1–5 develop the classical consequences before the planar and geometric joints, and Layer 10 compares statement packages; these are not a one-to-one reproduction of its sections. The needs of §§7.3,8.4,8.5,9.1 force the joint-to-assembly order.

Research link: Divisor Tate, Brauer finiteness and function-field BSD are linked in Tate (1966), Milne (1986), Geisser (2021) and Geisser–Suzuki (2020). The read statements of GEI21 Corollary 5.4 and GS20 Corollary 4.5 support that connection; OAI26TCD supplies the separate formal-development programme retained as conditional here.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's publication, personal-mathematics and fit tests. The field is arithmetic geometry. Tate's Séminaire Bourbaki account (1966) and Milne's American Journal of Mathematics 108 (1986) supply classical context; native schemes, cohomology and abelian varieties connect the lowest layers to the pins.

## Not verifiable

- KT03 remains uncertified, and GAB83 waived. Their full texts were not verified or requested again.
- The MIL88 extraction omits the displayed formula of Proposition 6.4; its hypotheses and Remarks 6.5 and 6.7 are readable. The formula was compared with the readable statement in OAI26TCD. The older alternative TAT66/MIL75 scan locators were not freshly certified formula by formula in this round.
- No external Lean development was built or its proof terms audited. The comparator statements were read as source text. A source's theorem claim is not an independently checked proof.
- Exhaustive fresh semantic certification of every unchanged supplier citation and every unchanged pinned declaration was not completed. The changed-section table, fresh source sample, prior computed adversarial rows and mechanical checks above describe the evidence actually obtained; this report does not assert complete recertification of all unaffected proof routes.
- Elaboration, the one-tactic probe and mechanical binder checks are unavailable in this design lane.

Automatic checks set aside as false positives: the two open revisions defining §2.26 do not provide the proposed universe comparison; their shared number gives C01, not a dependency on either revision. External Comparator identifiers are source locators. The missing supplier units themselves are not set aside.

## Source issues

- none

## For the human reviewers

- The lane restriction asserted for F02 conflicts with the required supplier-unit delivery. Resolve which stage may create the units; R01 records the unavailable mathematical interfaces, not a request to redesign their statements.
- OAI26CC and OAI26lib are external formalizations. The comparator header names OpenAI and Apache-2.0. When Suggested.lean is written, assess any reuse of declaration names, binders and expressions against that licence.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "b69c8d13c9ce7a4c67527044b8cd82830c281d40", "job": "REV-DESIGN-DivisorClassesOnSurfacesOverFiniteFields~5", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
