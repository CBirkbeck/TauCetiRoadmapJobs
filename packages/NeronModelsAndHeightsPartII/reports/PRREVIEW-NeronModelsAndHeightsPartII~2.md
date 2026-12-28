# Review of NeronModelsAndHeightsPartII (pull request #9835 at ec8eeec)
**Verdict:** accepted

**Summary.** Accepted, with no blocking findings. Four small corrections concern the description and supplier section-number collisions; there are no format notes for this folder. The source comparisons, computed cases, elaborated signatures and dependency checks support the stated generality. Attribution for the definitions adapted from the OpenAI formal library remains for human review.

## C01 — The summary block attributes the whole conditional BSD input to these two roadmaps

The description's `roadmap-summary` block says “with NeronModelsAndHeights, this part proves the input that finiteness of one primary part of Ш(A/K) implies the formula”. This overstates the deliverable: the Summary of `TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md`, lines 6–9, identifies three statements through which the formal proof passes. The source's `Assembly/BirchSwinnertonDyer.lean`, declaration `KatoTrihan.functionBSD`, also consumes `SpreadKT` and the duality theory. Replace the quoted clause with “with NeronModelsAndHeights, this part supplies the Néron-model, local-factor and height statements used in that input”.

## C02 — The finite-generation supplier uses Lang–Néron

The `roadmap-summary` block says “finite generation comes from HeightsRationalPointsAndObstructions, bypassing Lang–Néron”. Its cited supplier, `TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md` §5.13b, line 2690 at this head, explicitly derives finite generation from §1.10, Lang–Néron. Conrad06, Theorem 7.1 and Corollary 7.2, p. 23 of the author's preprint, confirm that route. Write “finite generation comes from HeightsRationalPointsAndObstructions §5.13b via Lang–Néron; the formal library records a separate descent route”. The distinction is already made in this README's §3.4, lines 756–775.

## C03 — The description leaves its promised four-item list unwritten

The description ends its overview with “the roadmap builds four things:” and immediately switches to the folder inventory. Supply the four promised items: Frobenius polynomials, residue tests and local factors, heights and regulators with finite generation, and heights on proper models. These are the targets of README §§1.1–1.6, 2.1–2.8, 3.3–3.4 and 3.5.

## C04 — Two supplier section numbers collide with other open additions

The second to merge must renumber its addition and its citations. In `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §3.9 denotes different additions in #8224 (line 7265), #8268 (line 7367), #8864 (line 7341), #9800 (line 7421), and this PR (line 7421). In `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, §A4.15 is “The vector extension of a biextension” in #9836, line 2388, and the étale-cohomology comparison here, at the same line. Follow the already stated shared-folder merge order, retaining each addition under a distinct number and updating this README's §§2.8 and 3.4 and its supplier contracts.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Conventions: geometric Frobenius and transport | Gₘ/𝔽₃, ℓ = 2 | σ on V₂ is 1/3; inverse is 3; σ(ζ)³ = ζ | inverse convention agrees | none |
| Native points and generic-fibre maps | identity maps; zero group | transport(id)(x) = x; generic pullback of identity = identity; zero point group has one element | native carriers agree | none |
| Good commutative groups | Gₐ, Gₘ; μ₂/𝔽₂; constant S₃ | first two smooth connected; μ₂ tangent dimension 1 but dimension 0; S₃ noncommutative | wrong inputs excluded | none |
| 1.1(a), fitted counts | Gₘ/𝔽₃, extensions n = 1, 2 | P = X−1/3; products 2/3, 8/9; counts 2/3, 8/9 | equal | none |
| 1.1(a), zero roots and dimensions | Gₐ/𝔽₃; trivial group; candidate P = X | normalized counts 3ⁿ/3ⁿ = 1; 1/1 = 1; X also gives 1 but P(0) = 0 | P = 1; false candidate excluded | none |
| 1.1(b), abelian degree and constant term | E: y² = x³−x²+x+1 over 𝔽₃; A = 0 | #E = 5; P = X²+X/3+1/3; degree 2, constant 1/3; zero gives degree 0, constant 1 | equal to 2d, 3⁻ᵈ | none |
| 1.1(c), 1.6, existence and uniqueness | Gₘ × E; disconnected constant C₂ | P is product; P(1) = 10/9 = #G/9; C₂ counts 2, root-products tend to 1 | connectedness excludes C₂ | none |
| 1.1(d), reversal and arithmetic sign | Gₘ/𝔽₃; E/𝔽₃ | arithmetic polynomials X−3, X²+X+3; values at 1 are −2, 5 | positive point count asserted only for abelian varieties | none |
| 1.1(d), extension and trace | same E over 𝔽₉ | arithmetic trace 1−6 = −5; #E(𝔽₉) = 15; geometric P = X²+5X/9+1/9, P(1) = 15/9 | root powers agree | none |
| RationalTateModule, rationalTateMap | finite C₂; ℚ₂/ℤ₂; identity | V₂(C₂) = 0; V₂(ℚ₂/ℤ₂) = ℚ₂; induced identity = identity | plain inverse limit behaves correctly | none |
| charpoly_rationalTateModule | Gₘ/𝔽₃, ℓ = 2; Gₐ, ℓ = p | charpoly X−1/3 = P; Gₐ(Ω)[p] = Ω infinite | prime-to-characteristic hypothesis necessary | none |
| 2.1(a)–(c), residueTests | 𝔽₂[[t]], a³+a+1 = 0 in 𝔽₈ | σ(a) = a⁴; σ(a)² = a; arithmetic candidate gives a⁴ = a²+a ≠ a | both tests select inverse Frobenius | none |
| 2.1, field and exponent cases | O = 𝔽₄; m = 1, 2, 4 | maximal ideal 0; m = 1 identity works; m = 2 moves constants; fourth-root map passes m = 4 | field case and q-powers agree | none |
| 2.1, missing-hypothesis controls | ℤ₂ with i; 𝔽₂+t𝔽₄[[t]] | inertia sends i to −i, both reduce to 1; fixed ζ∈𝔽₄∖𝔽₂ has ζ² ≠ ζ | mixed characteristic and nonnormal examples excluded | none |
| 2.2(a)–(b), local predicate | algebraically closed local field, q = 1; zero A | trivial action gives (1−t)²ᵍ; zero-dimensional determinant gives 1 | general predicate makes no positivity promise | none |
| 2.2(c), volumes, all reductions | qᵥ = 3; split I₂, nonsplit I₄, additive | P(1)cᵥ: (2/3)2 = 4/3; (4/3)2 = 8/3; 1·cᵥ = cᵥ; fibre counts give same ratios | equal | none |
| 2.2(c), abelian hypothesis | local Gₘ | H¹ eigenvalue q; P(t) = 1−t; P(1) = 0 | excluded from abelian positivity theorem | none |
| 2.2(d), Tate/cohomology twist | elliptic arithmetic eigenvalues α, β, αβ = q | V geometric eigenvalues α⁻¹, β⁻¹; qα⁻¹ = β, qβ⁻¹ = α | H¹ eigenvalues agree | none |
| 2.2(e1)–(e5), (f)–(g) | 𝔽₃[[t]], unramified constants; finite component C₂ | R/(t) = 𝔽̄₃; uniformizer t; V₂(C₂) = 0; σ on residue has cube equal identity | unramified and identity-component reductions agree | none |
| 2.7(a), local polynomial | Gₘ, nonsplit torus, Gₐ | reverse(P)(qT): 1−T, 1+T, 1 | matches the three local factors | none |
| 2.7(b), rational versus geometric components | nonsplit I₅ over 𝔽₂ | fixed subgroup of C₅ under −1 has size 1; #N⁰(𝔽₂) = 3; (3/2)1 = 3/2 | geometric count 5 would fail | none |
| 2.8, Euler-factor rescaling | E/𝔽₃ with trace −1; split multiplicative | Pᵥ(T) = 1+T+3T²; Pᵥ(t/3) = 1+t/3+t²/3; split gives 1−t/3 | agrees with local P(t) | none |
| Duality predicates supporting heights | Spec k; elliptic Poincaré class; pulled-back O(1) from parameter | Spec k represents only 0; Poincaré rows distinguish 0 and nonzero points; parameter O(1) is not based | zero or unnormalized families excluded | none |
| 3.3(a), absDeg | ℙ¹/𝔽₄, O(1), degree-three place | log₂4 = 2; absdeg O(1) = 2; log₂64 = 6 = 2·3 | normalization agrees | none |
| 3.3(b), IsHeight | A = D = 0 over ℙ¹/𝔽₄ | normalized L gives h(0,0) = 0; O(1) would give 2 but zero restriction is nontrivial | normalization excludes wrong height | none |
| 3.3(c), IsHeightWitness and uniqueness | positive multipliers m = 2, n = 3 | two heights differ by d; 6d = 0 in ℚ implies d = 0 | no vacuity for witnessed height | none |
| 3.3(d), IsRegulator | ℤ⊕C₂, ℤ, h((a,b),c)=2ac; rank zero; ℚ | two torsion lifts give determinant 2; opposite basis gives −2; absolute values 2; empty determinant 1; ℚ has no finite ℤ-basis | agrees in all cases | none |
| 3.4(a), weak Mordell–Weil | constant E over Gₘ/𝔽₃; n = 1, 2 | sections = E(𝔽₃), size 5; both quotients trivial | finite; stronger theorem supplies hypothesis | none |
| 3.4(b), mordellWeilPackage | zero dual triple; constant E with base E | h = 0, witness = identity, regulator 1; diagonal has infinite order, constant points are finite torsion | zero case and trace quotient agree | none |
| 3.5, properHeights | zero dual triple; twist by degree-three place over 𝔽₄ | M = X, C = 0; twist shifts every degree by 6; normalized extra term 6/n² tends to 0 | bound uniform in points | none |
| 3.5, nonflat models | disjoint vertical point added to a proper model | generic fibre unchanged; no section of connected X enters the vertical component; section set unchanged | flatness unnecessary | none |
| 3.6, section finiteness | S = E, constant E; S = Spec ℤₚ | n = 1 quotient 0; n = 0 quotient contains ℤ·diagonal; E(ℤₚ) uncountable, K not finitely generated | excluded hypotheses distinguish failures | none |
| Supplier AVFF 1.9 | norm-one torus over 𝔽₃ | eigenvalue −1/3; normalized counts 4/3 and 8/9; products 1+1/3 and 1−1/9 | equal | none |
| Supplier SSF 3.9 | ℙ¹×Gₐ → ℙ¹; reducible fibre control | pullback O(1) becomes trivial generically; intersecting components C₁,C₂ give C₁·C₂ > 0 | integral-fibre hypothesis separates vertical classes | none |
| Supplier NM 5.8 | Gₘ/ℤ₃, n = 2; Gₐ/ℤₚ, n = p | {±1} reduces bijectively to {1,2}; additive p-torsion 0 reduces to 𝔽ₚ if invertibility omitted | claimed range valid | none |
| Supplier NM 5.9 and ASAM A4.15 | split multiplicative; good elliptic | q·(1/q) = 1; good eigenvalues qα⁻¹ = β, qβ⁻¹ = α | same twist as §§2.7–2.8 | none |
| Supplier HRPO 1.20 | quadratic height with ĥ(x) = 1; constants 𝔽₄ | ĥ(2x)−2ĥ(x) = 2; pairing 2 log 4; absolute-degree pairing 4, multiplied by log 2 | no missing factor of two | none |

- Source sample: all 10 requested sections compared; 13 numbered printed locators opened across OAI26TCD, EGA4-4, MilneADT and Conrad06, plus the OAI26lib definitions, specifications and closed terms below.
- OAI26lib: 17 files opened at 25d68c0, including FrobeniusPolynomials/{Defs,Spec,API,Extension}, NeronModels/{LocalPoly,LocalFactors}, LocalFactors/{Residue,Unram,Galois}, StatementComparison/LocalSetup, Heights/{NeronTateHeight,Witness,Reg,Weak,MWSpec,ProperSpec}, and Assembly/BirchSwinnertonDyer; source status is checked as text, not by rebuilding it.
- Pinned library inspection: 10 definitions/results opened include Mathlib's EllAdicCohomology (AlgebraicGeometry/Sites/ElladicCohomology.lean:74), Matrix.reverse_charpoly and Matrix.charpoly_inv (LinearAlgebra/Matrix/Charpoly/Coeff.lean:292,313); Tau Ceti's TateModule (Algebra/Module/Torsion/TateModule.lean:137), eulerDegree (AlgebraicGeometry/LineBundle/Degree.lean:160), regularity under smooth maps (AlgebraicGeometry/Scheme/Regular/Scheme.lean:92), factoriality (RingTheory/RegularLocalRing/UniqueFactorization.lean:117), Weil-to-Pic surjectivity (AlgebraicGeometry/CartierDivisor/Factorial.lean:258), the DVR Picard kernel (AlgebraicGeometry/SpecialFiber/Picard.lean:68) and Lang surjectivity (AlgebraicGeometry/GroupScheme/Lang/Surjective.lean:105).
- Elaboration: Suggested.lean and the separate check of all 24 elaborated signatures succeed with exactly six sorry warnings; no binder was lost. None of the six admitted theorems closes under the rfl/simp/infer_instance probe. No matching headline theorem was found in the pinned libraries.
- Cross-roadmap citations: 34 grouped Needs citations resolved in the table below; the six added supplier sections were read where used. Ownership searches used the roadmap catalogue and the pinned sources; the closest-scope comparisons are recorded below.
- Automatic checks at this head: all passed, including targeted build, dependency, section and supplier-gap checks. Independent dependency and section reruns pass; the diff outside this folder and the five named supplier folders is empty; core = true is present; no fingerprint change is required.
- Filed text: 5 numbered sections of board issue 45399 compared, including all seven supplier statements under §1, statuses, comparisons, exclusions and the end goal; departures: none. The correspondence is recorded below.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.1 | #8589, b7db0ce | yes | point transport |
| 1.6 | AbelianVarietiesOverFiniteFields §1.9 | this head | yes | good-group polynomial, torsion and Tate realization |
| 2.1 | SchemeAndStackFoundations §0.14 | main | yes | henselian integral algebras and lifting |
| 2.2 | NeronModelsAndHeights §§2.2 and 3.4 | #9780, 2acd001 | yes | Néron mapping clause (4), components, volume |
| 2.2 | AbelianDualityAndLifting §2.4 | #9810, 0da11d3 | yes | duality, torsion rows and isogeny |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | #8589 | yes | representing predicate |
| 2.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | #8864, f01f9a3 | yes | base, completed local field |
| 2.2 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2 and 5.8 | main; 5.8 this head | yes | identity component, quotient and torsion reduction |
| 2.2 | ReductiveGroupsPartII §RG2.3.7 | main | yes | Lang surjectivity with connected kernel |
| 2.2 | SchemeAndStackFoundations §§0.14, 2.1 and 2.11 | main | yes | henselian lifting, pullback, Kummer |
| 2.2 | EtaleCohomologyFoundations §F.3a | main | yes | specialization and inertia |
| 2.7 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2 and 5.9 | main; 5.9 this head | yes | special-fibre Tate invariants |
| 2.7 | RelativeJacobiansAndIntegralCurveModels §4.1 | main | yes | surjection onto rational components |
| 2.7 | ArithmeticGaloisRepresentations §6.3 | main | yes | Euler factor on linear dual |
| 2.8 | AbelianDualityAndLifting §2.4 | #9810 | yes | duality comparison |
| 2.8 | AbelianSchemesAndArithmeticModuli §§A2.5, A2.8 and A4.15 | main; A4.15 this head | yes | polarization, projectivity, equivariant comparison |
| 2.8 | ArithmeticGaloisRepresentations §6.3 | main | yes | Pᵥ with geometric Frobenius |
| 2.8 | NeronModelsAndSemistableAbelianVarieties §5.6 | main | yes | independence of ℓ, every reduction type |
| 2.8 | EtaleCohomologyFoundations §F.3a | main | yes | inertia convention |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | #8864 | yes | absolute base and place degrees |
| 3.3 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | #8589 | yes | dual triple |
| 3.4 | NeronModelsAndHeights §§2.2 and 2.3 | #9780 | yes | good identity models and finite-index sections |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2 | #8589 | yes | native duality predicate |
| 3.4 | NeronModelsAndSemistableAbelianVarieties §2.1 | main | yes | identity component |
| 3.4 | SchemeAndStackFoundations §§3.4 and 3.9 | main; 3.9 this head | yes | divisors and generic Picard kernel |
| 3.4 | HeightsRationalPointsAndObstructions §§1.20 and 5.13b | main; 1.20 this head | yes | degree pairing and finite generation |
| 3.4 | DivisorClassesOnSurfacesOverFiniteFields §4.4 | #8015, a9f7fc6 | yes | kernels, ranks and regulator |
| 3.5 | NeronModelsAndHeights §§2.2 and 2.3 | #9780 | yes | identity models |
| 3.5 | HeightsRationalPointsAndObstructions §§0.34 and 1.20 | main; 1.20 this head | yes | model heights and bounded difference |
| 3.5 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | #8864 | yes | regular proper base curve |
| 3.5 | AbelianSchemesAndArithmeticModuli §A2.8 | main | yes | projectivity over a field |
| 3.5 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | very ample powers and fixed twists |
| 3.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | main | yes | abelian-scheme Néron property |
| 3.6 | HeightsRationalPointsAndObstructions §5.13b | main | yes | finite generation over a finitely generated field |

The dependency-check output was `depcheck: 163 roadmaps, 1089 edges, 0 problem(s)`. The section-check output was `sections: 0 finding(s) against 8c4420fa5c26 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. It resolved open suppliers to #8589 at b7db0ce, #9810 at 0da11d3, #9780 at 2acd001, #8864 at f01f9a3 and #8015 at a9f7fc6. No UPWARD or CYCLE line occurred. The citation of NeronModelsAndSemistableAbelianVarieties §2.10 follows #9780, explicitly named in the description's dependencies and merge order.

Earlier review: the previous report accepted this identical head and had no findings to repair. Its C01 (“this part proves the input”), C02 (“bypassing Lang–Néron”), C03 (“builds four things:”) and C04 (colliding §3.9/§A4.15) remain; the corrections above retain their verified substance. Its C05 (“SchemeAndStackFoundations Layer 3”) and N01 (EGA IV₄ missing from References) remain in the separately reviewed supplier files, HeightsRationalPointsAndObstructions §1.20 and SchemeAndStackFoundations §3.9; they are not counted again as remarks on this folder. The earlier limitation concerning FunctionFieldLeadingTerms has changed: its package README is now available and its §§1.26 and 4.13 explicitly consume this roadmap's trace and Frobenius theorem.

Headline coverage: §§1.1/1.6 are stated by existsUnique_isFittedToCounts, charpoly_rationalTateModule and isFittedToCounts_abelianVariety; §2.1 by residueTests; §3.4 by mordellWeilPackage, with finite generation cited to its existing owner; §3.5 by properHeights. The module docstring names §§2.2(c), 2.2(d) and 2.8 as not statable at the pins. EllAdicCohomology is an additive group defined from sheaf cohomology, with no rational coefficient module or Frobenius action; constructing those is substantial work. There is no replacement theorem on arbitrary stand-in data.

Downstream use: Frobenius theorem, 5 clauses: finite-field group/counts → §1.1 and native Over/GrpObj; fitted polynomial → §1.1(a); existence and uniqueness → §1.6 and AbelianVarietiesOverFiniteFields §1.9; Tate module and automorphism → RationalTateModule and transportHom; trace under extension → §1.1(d). FunctionFieldLeadingTerms §§1.26 and 4.13 use precisely that trace and its Tate realization.

Downstream use: local factors and the volume identity, 8 clauses: base/places/completions → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; abelian variety → Tau Ceti AbelianVariety; H¹ and action → §2.2(a), finite-level pullback from SchemeAndStackFoundations §2.1; residue and geometric-Frobenius tests → §§2.1 and 2.2(g); local polynomial → §2.2(b)–(c); special-fibre formula → §2.7 and NeronModelsAndSemistableAbelianVarieties §5.9; components and volume → NeronModelsAndHeights §§2.2 and 3.4; standard Euler-factor comparison → §2.8. The rational cohomology carrier is the explicitly recorded Lean limitation.

Downstream use: unique height, positive regulator and proper-model bound, 8 clauses: base → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; dual triple → DivisorClassesOnSurfacesOverFiniteFieldsPartII §1.2; finite generation → HeightsRationalPointsAndObstructions §5.13b; degree normalization → §3.3(a) and LineBundleClass.eulerDegree; every-good-model height and witness → §§3.3(b)–(c), 3.4; regulator positivity → §3.4 and DivisorClassesOnSurfacesOverFiniteFields §4.4; existence/extension of proper models → §3.5; bound uniform in sections → §3.5 and HeightsRationalPointsAndObstructions §1.20(c). All three height clauses occur in the elaborated signatures, with the constant quantified after the model and before its sections.

Filed correspondence (board issue 45399): §1(a)–(d) → §1.1; supplier statements (1), (2), (3), (3b), (3c), (5) → the six additions with the ids above; addition (4) → RelativeJacobiansAndIntegralCurveModels §4.1 and NeronModelsAndSemistableAbelianVarieties §2.2, applied in §2.7(b); §2(a)–(g) → §2.2, with its Comparison in §2.8; §3(a)–(d) → §3.3; §4(a)–(b) → §3.4; §5 → §3.5. The kernel/determinant part of addition (5)(d) is cited to DivisorClassesOnSurfacesOverFiniteFields §4.4(c)–(d), as settled in the package reviews. T1/T2, hypothesis and closed-term statuses remain distinct. Beyond the filed text: §§1.6, 2.1, 2.7 and 3.6, the separate supplier-based T1 height route, the general EGA descent form beside the filed special case, native Lean signatures and additional Checks.

Overlap check: read NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, AbelianDualityAndLifting, DivisorClassesOnSurfacesOverFiniteFieldsPartII, CrystalsAndSyntomicWindowsPartV, TwistedBundlesAndHermitianPencils, TateShafarevichFiniteness and ResolutionInPositiveCharacteristic. Models, components and volumes belong to NeronModelsAndHeights; base curves to DivisorClassesOnSurfacesOverFiniteFieldsPartIII; duality to DivisorClassesOnSurfacesOverFiniteFieldsPartII and AbelianDualityAndLifting; the fitted polynomial's general theorem to the added AbelianVarietiesOverFiniteFields §1.9, applied here; CrystalsAndSyntomicWindowsPartV cites this application. General height nondegeneracy belongs to DivisorClassesOnSurfacesOverFiniteFields §4.4; this roadmap adds its absolute-degree, every-model formulation. The three closest roadmaps on main introduce no second owner of these targets. No second copy of this folder or dropped cited id was found.

Source independence: 21 passages compared with 5 sources, including the defining predicates and five further passages on conventions, extension, unramified constants, height normalization and proper-model bounds; no copied exposition found. Largest share: OAI26lib, 17 of 25 source-citation groups outside the bibliography and general provenance note, counting a multi-file locator as one group. Its FunctionFieldBSD directory structure and OAI26TCD §13 were compared with the layers: no one-to-one chapter plan. The dependency of §2.2 on §1.6 forces finite-field polynomials before local factors; the height layer has its own model and degree inputs.

Research link: These are the local-factor, volume and regulator terms of function-field BSD in OpenAI (2026), §1.2 and Lemmas 13.7 and 13.12. Finite generation uses Lang–Néron, Conrad (2006), Theorem 7.1/Corollary 7.2; normalization uses Remark 9.9/Theorem 9.10. This connection is explicit in the README and those texts.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the unrefereed OpenAI development and its BSD inputs. The field is arithmetic geometry; the lowest rung uses native schemes, line bundles and Tate modules. EGA IV₄ (IHÉS 32, 1967) and Conrad (Enseign. Math. 52, 2006) supply published background. No cited author matches CBirkbeck.

Venue evidence: EGA4-4's title page identifies IHÉS 32 (1967); the [journal archive](https://selfranga-prod11.ethz.ch/view/ens-001/2006/52) identifies Conrad's article in volume 52 (2006). MilneADT's title page identifies the 2006 second edition and the Academic Press first edition (1986). The special scope decision, rather than a claim of refereeing, covers OAI26lib and OAI26TCD.

## Not verifiable

- OAI26lib was not rebuilt; the cited definitions, specification classes and closed terms were inspected, with selected route files, rather than a transitive proof audit.
- TransferToTheTorus has a filed specification but no package README in the supplied board snapshot; its declared use was checked against that specification.
- LeanSearch returned HTTP 500 in the supplied near-match evidence; direct pinned-source and roadmap-object searches were used instead.

## Source issues

- none

## For the human reviewers

- Assess attribution for Suggested.lean's IsHeight and IsRegulator, adapted from OAI26lib's FunctionFieldBSD/Heights/NeronTateHeight.lean and Reg.lean at 25d68c0. The [OpenAI repository](https://github.com/openai/math) identifies its licence as Apache-2.0; the native-carrier adaptation is visible at lines 227 and 266.
