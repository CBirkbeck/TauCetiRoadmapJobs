<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48158#issuecomment-8136051657 -->
Review (codex) of a1deb5e

Verdict: needs_changes

**Source independence:** 18 prose passages compared with 5 sources; no copied expressive passage or reused table/figure found. OAI26lib has the largest share, 17 of 26 locator-bearing groups before the bibliography, counting a group of adjacent file/declaration locators once and excluding the two provenance mentions in Conventions. Its FunctionFieldBSD directory contents and the OAI26TCD contents were opened. The three layers do not reproduce a run of source chapters: finite-field spectral data supply §2.2 through §1.6; heights form a separate branch needed by the downstream package. The source paper ranges through tensor rank, surfaces and finally §13's BSD argument, rather than these three layers.

**Research link:** The local-factor and height packages feed the function-field Birch–Swinnerton-Dyer comparison in OpenAI (2026), §13, especially Lemmas 13.7 and 13.12. The pairing and finite-generation inputs connect to Lang–Néron as treated by Conrad (2006), §7 and §9. This link is stated in the README and supported by those texts.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried”, covers the unrefereed OpenAI math development's formal packages. The field is arithmetic geometry; the terms and their assembled instances were read. EGA IV, Publications Mathématiques de l'IHÉS 32 (1967), supplies the Picard input. The design connects native schemes, line classes and Tate modules to function-field BSD; no independent personal notion was found.

1. **F01** (P1) The Néron-model and duality interfaces are cited before their supplier sections exist.

   An implementer cannot obtain the interfaces used by the local-factors and height proofs from an eligible supplier. In `packages/NeronModelsAndHeightsPartII/design/README.md`, the needs of §§2.2, 2.8, 3.4 and 3.5, lines 438, 519, 681 and 727, consume NeronModelsAndHeights §§2.2, 2.3 and 3.4 and AbelianDualityAndLifting §2.4. The contracts at lines 873–891 additionally use their additions A2 and 6. Neither supplier has a README on main, at an indexed open roadmap head, or in a board design/package; neither occurs in the merge order. They do exist as triage targets: `packages/NeronModelsAndHeights/target.md`, lines 105–143, proposes the Néron class, identity model and Lie data, and `packages/AbelianDualityAndLifting/target.md`, lines 84–98, proposes the duality class. These proposals are not the cited sections. The author's own design report, `packages/NeronModelsAndHeightsPartII/reports/DESIGN-NeronModelsAndHeightsPartII.md`, lines 137–151, explicitly confirms their triage-only state.

   The obstruction is concrete: step (e3), line 398, requires extension over an arbitrary DVR map satisfying the maximal-ideal condition, and step (1), line 634, requires the identity-model extension property and finite cokernel. Neither is delivered by the named section today. Complete and admit those supplier designs before consuming their sections, retaining their filed ownership and placing them earlier in the supply order. Alternatively, a design-level repair must explicitly plan any genuinely missing bridge under an eligible owner and reconcile it with those filed targets; describing a future section as an existing prerequisite is insufficient. This finding does not ask for any of the seven correctly declared additions to be written at the design stage.

2. **F02** (P2) The characteristic-zero counterexample does not work when p is 2.

   The first Check of §2.1 promises an inertia element moving a primitive p-th root for every prime p (`packages/NeronModelsAndHeightsPartII/design/README.md`, lines 301–305). For p = 2, ζ₂ = −1 belongs to ℚ₂: the extension ℚ₂(ζ₂)/ℚ₂ has degree 1, and every σ fixes ζ₂. Both the residue difference and σ(ζ₂) − ζ₂ are zero, so this instance does not refute the root-of-unity test.

   Restrict this example to odd p, or retain all primes by using ζ₄ at p = 2. In the latter repair, ℚ₂(i)/ℚ₂ is totally ramified of degree 2; conjugation sends i to −i, with difference −2i ≠ 0, while inertia still acts trivially on the algebraic residue field. That gives the advertised negative control without changing the equal-characteristic theorem.

3. **F03** (P2) The local-polynomial definitions omit the filed nonproper commutative groups.

   The scope sentence of §2.2 fixes a base, a place and an **abelian variety** before clauses (a) and (b) (`packages/NeronModelsAndHeightsPartII/design/README.md`, line 317). The filed text, board issue 45399, §2(a)–(b), defines these objects for a map of arbitrary fields and a commutative group over the first field; only §2(c) specializes to an abelian variety at a place of a base. This is also the scope of OAI26lib, `NeronModels/LocalPoly.lean`, the variable `A : AGp (Sp K)` and `IsLocalPoly` (extraction lines 57 and 93), and of target 2.2a in `packages/NeronModelsAndHeightsPartII/design/plan.json`.

   For example, 𝔾ₘ over 𝔽₂(t) has the filed first-cohomology action and local-polynomial predicate, although it is not proper. At the t-adic place its geometric action on H¹ is multiplication by 2, and the predicate gives P(t) = 1 − t; P(1) = 0 is entirely consistent because the positivity theorem is for abelian varieties. Move the base/abelian-variety/place restriction to clause (c), and explicitly give (a)–(b) the arbitrary-field, commutative-group scope already present in the plan. Preserve the hypotheses separately stated in (d) and (g). This restores the filed definition without enlarging the local-factors theorem.

**Summary.** The design needs changes because two essential suppliers have only triage targets, one characteristic-zero Check fails at 2, and the README narrows the filed local-polynomial definitions. The general Frobenius, bad-reduction and height formulas survive the computations below, and the seven declared supplier additions are legitimate design-stage plans. There is one small correction and no format notes.

## C01 — The name of the residue condition describes the inverse action in the opposite direction.

The definition at lines 271–272 and its repetition at lines 424–428 call the condition “acts on residues by the m-th power”, but the displayed condition is σ(x)^m = x on residues. The explicit definition makes the subsequent formulas unambiguous; the name and its use in the Summary nevertheless suggest the opposite automorphism. Over 𝔽₈, let a satisfy a³ + a + 1 = 0. With m = 2, the required action sends a to a⁴ = a² + a, since (a⁴)² = a; the squaring action sends a to a² and its square is a⁴ ≠ a. Call the condition “acts on residues by the inverse of the m-th power”, or use the congruence itself in prose. Keep the displayed formulas unchanged.

## Verified sound

I read all ten numbered README sections, the 22 plan targets and seven planned supplier additions, and compared the five numbered filed sections. There is no earlier review or maintainer note to adjudicate. The design preserves all reduction types, the all-model quantifier in the height definition, and the absence of a flatness assumption on proper models. It introduces no algorithm, sorry-defined data, `set_option`, machine path or replacement copy of an existing main-branch roadmap. Its proposed identifiers in the JSON are planning names, not claims of declarations in a Lean file.

The baseline hashes in the plan agree with the pinned manifest: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. Main was read at `4da5bd1ed3b3`. Three main-branch examples read for context were NeronModelsAndSemistableAbelianVarieties, HeightsRationalPointsAndObstructions and AbelianVarietiesOverFiniteFields; no criticism below depends on their layout.

The README's headline statements are the general Frobenius-polynomial theorem, the local-factors theorem at every place, the equal-characteristic residue tests, and the Mordell–Weil/unique-height/positive-regulator/proper-model package. There is no `Suggested.lean` in this design. Headline coverage, padding, import and binder probes are package-stage checks, not failed requirements of this design. Elaboration: **not available (this lane does not elaborate; say so in the report)**. No Lean process was started and no passing build is claimed.

### Source sample and statuses

All ten requested sample sections were checked. No additional locator marked unverified was found. OAI26lib locators below refer to commit `25d68c071b4859f800ddbe07a3d51f37830104d2`, under `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`; they are declaration/file locators, not printed pages. The source's own carrier and class hypotheses were read, rather than treating its class declarations as unconditional proofs. All five cited works occur in the manifest; the author's entries remain unchanged.

| sample | source opened at locator | comparison |
| --- | --- | --- |
| 1.1 | OAI26lib `FrobeniusPolynomials/Defs.lean`, `fitted`, `ByCounts`, `poly`, `tr`; `Spec.lean`, `arithPoly`, `Result`, `Available`; `API.lean`, `Result.factor`, `eval_one`, `arithPoly_eval_one`, `trace`, `det`, `arith`; `Extension.lean`, `roots_extension`, `tr_extension` | Finite fields, all finite extensions, monicity, nonzero constant term, inverse-Frobenius roots and the abelian-only degree/constant-term clauses agree. The arbitrary fallback in the polynomial definition is not used as a theorem without goodness/availability. `Tate.lean`, `limEquiv` and `map`, confirms the plain inverse-limit convention. |
| 1.6 | OAI26lib `FrobeniusPolynomials/Instance.lean`, instance of `Available`, and `Assembly/BirchSwinnertonDyer.lean`, `FFPoly.Available.functionBSD`; planned addition (1) | The source instance has its own class inputs; the assembly supplies a closed term. The design retains that status and proposes a separate classical Chevalley/Lang route, rather than claiming that the source instance already inhabits the pinned native carriers. |
| 2.1 | OAI26lib `NeronModels/LocalFactors/Residue.lean`, `local_integralClosure`, `residue_action_iff`, extraction lines 75–125; SchemeAndStackFoundations §0.14 | The source's equivalence is exactly the nonunit condition with m ≠ 0 and positive characteristic. The README's additional normal-domain hypothesis supports its constant-field lifting argument. R02 concerns its added characteristic-zero Check; C01 concerns the name, not the equation. |
| 2.2 | OAI26lib `NeronModels/LocalPoly.lean`, `Gal`, `bar`, `H`, `act`, `invSpace`, `IsLocalPoly`; `LocalFactors.lean`, `LocalFactorFacts`, `LocalFactors`; `LocalFactors/Kummer.lean`, `kummer`; `Galois.lean`, torsion descent; `StatementComparison/LocalSetup.lean`, `LocalSetup` | The determinant uses t/q, every eligible prime and every Frobenius lift. `Kummer.lean` requires `DualTheory` and an abelian variety and gives the factor q in equivariance. The source's general definition has the larger domain recorded in R03. The local-facts and local-setup assembly terms preserve the filed statuses. |
| 2.2, proof-internal locators | OAI26lib `KummerCohomology/PicTate.lean`, `toPicQ_bijective`; `LocalFactors/Dual.lean`; `Unram.lean`, `Unram`, `unram_nonempty`; `Dvr.lean`, `constDVR`; `Model.lean`, `Unram.model`; `Reduction.lean`, `reduction`; `Special.lean`, `special_model`; `Count.lean`, `Components.card`; `InertiaInvariants.lean`, `local_poly`, `result`, the instances | These are the claimed Kummer, unramified-ring, specialization, connected-component and determinant steps, with the source's class hypotheses. In particular specialization uses smoothness and invertibility of ℓ, and the finite component quotient disappears only after passage to the rational Tate module. R01 remains a native-roadmap supply obstruction. |
| 2.7 | NeronModelsAndSemistableAbelianVarieties §§2.1, 2.2, 5.0a–5.0c, 5.6 and planned additions (3), (3c), (4); OAI26TCD Lemma 13.12 and proof, printed p. 70 | The formula is evaluated at qT on the reversed geometric polynomial. The supplier formula is for all nonarchimedean local fields and all reduction types. The paper corroborates the invariant-cohomology and polarization step; the roadmap supplies the local-field generalization through its stated additions. |
| 2.8 | OAI26TCD §1.2, printed p. 2, and Lemma 13.12, printed p. 70; ArithmeticGaloisRepresentations §6.3; OAI26lib `LocalPoly.lean`, `IsLocalPoly` | The paper's Euler factor acts on H¹ inertia invariants by geometric Frobenius. Thus the library parameter is t = qT. Both implications use the same inertia group, existence of a lift, and ℓ-independent Euler factors; the twist in the README has the correct direction. |
| 3.3 | OAI26lib `Heights/NeronTateHeight.lean`, `absdeg`, `IsHeight`; `Witness.lean`, `HeightWitness`; `Reg.lean`, `IsRegulator`; OAI26TCD Definition 13.3, printed p. 63 | All good models and every normalized extension class are quantified over. Witness multipliers are positive; the regulator uses bases modulo torsion of equal length and absolute determinant. The paper's real normalization differs by log p, as the README says. |
| 3.4 | OAI26lib `Heights/Weak.lean`, `WeakMW`; `MWSpec.lean`, `MWPackage`; assembly terms `WeakMW.functionBSD`, `MWPackage.functionBSD`; Conrad06 Theorem 7.1 and Corollary 7.2, preprint p. 23 | The weak hypothesis remains a statement over the torus for some n ≥ 2. The full package preserves finite generation, unique height, witness and positive rational regulator. The added T1 route through finite generation over the prime field is supported by HeightsRationalPointsAndObstructions §5.13b; it does not erase the filed T2 route. |
| 3.5 | OAI26lib `Heights/ProperSpec.lean`, `Model`, `ProperHeights`; `ProperProof.lean`, proof of the instance; OAI26TCD Lemma 13.7 and proof, printed pp. 65–67 | Properness alone is the stated model condition; the bound is uniform in points for a fixed model/class and height. The graph argument twists a generically trivial class by a base line bundle, bounds it and its inverse, and divides by the positive witness indices. It does not assume the proper model smooth or flat. |
| 3.6 | OAI26lib `Heights/Weak.lean` for the resulting hypothesis; NeronModelsAndSemistableAbelianVarieties §1.8; HeightsRationalPointsAndObstructions §5.13b; Conrad06 Corollary 7.2, preprint p. 23 | The general connected-Dedekind-base statement is a deduction from the Néron property and finite generation over a field finitely generated over its prime field. The source class itself only asks for the torus case. The n = 1 case is included, n = 0 excluded. |

The assembly declarations read were `FFPoly.Available.functionBSD` (extraction lines 146–155), `WeakMW.functionBSD` (182–187), `MWPackage.functionBSD` (193–201), `LocalFactors.functionBSD` (468–473), and `ProperHeights.functionBSD` and `StatementComparison.LocalSetup.functionBSD` (522–531). They bear out the claimed existence of terms in that development; this is a textual check, not a fresh kernel check or an audit of every transitive dependency.

For the additions, EGA4-4 Corollary 21.4.13, printed p. 361, was read with Proposition 21.4.9 and Corollary 21.4.11, printed pp. 358–360: the quasi-compact/open alternatives and the codimension-one integrality condition in addition (2) are present. MilneADT III, Proposition 9.2, printed p. 295, supports the component exact sequence; Appendix C, Proposition C.12, printed p. 323, gives the biextension extension criterion, which applies to the identity components. Conrad06 Remark 9.9 and Theorem 9.10, preprint p. 34, Theorem 9.15, p. 35, and Corollary 9.17, p. 37, support the Poincaré normalization and the pairing modulo the trace. Over finite constants the trace's rational points are finite. The preprint page numbers, rather than journal pagination, are explicitly distinguished in the manifest.

### Adversarial computations

In this table P is the normalized geometric polynomial or the local polynomial as indicated, and Pᵥ is the usual Euler factor. These computations cover every sampled section, every headline and every mathematical finding. They also test the additions on which those statements depend. Quantified positive integers are not silently allowed to be zero; finite residue fields have q ≥ 2, so q = 1 and the zero ring are outside their hypotheses.

| statement | instances tried | values computed on the two sides | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(d), Frobenius convention | 𝔾ₘ over 𝔽₂, extensions of degrees 1 and 2 | P = X − 1/2; product 1 − (1/2)ⁿ = 1/2, 3/4; counts 1/2, 3/4. Reverse = 1 − X/2; arithmetic polynomial = X − 2, whose value at 1 is −1, not #𝔾ₘ(𝔽₂) = 1. | Correct; the arithmetic point-count clause is restricted to abelian varieties. | None. |
| 1.1 and 1.6, unipotent and zero cases | 𝔾ₐ/𝔽₂ and the zero group | Normalized counts are 2/2 = 1 and 4/4 = 1; rational Tate module is 0, charpoly 1, empty root product 1. For the zero group the count is 1/1 = 1. Trace of 1 is 0. | Correct. | None. |
| 1.1(b),(d), abelian signs and extension | E/𝔽₂ with trace 1, e.g. y² + xy = x³ + x² + 1 | #E(𝔽₂) = 2; P = X² − X/2 + 1/2, P(1) = 1 = 2/2. Over 𝔽₄ the arithmetic trace is −3, P = X² + 3X/4 + 1/4, P(1) = 2 = 8/4. Geometric trace after extension is (1/2)² − 2(1/2) = −3/4. | Correct. | None. |
| 1.6 and addition (1), multiplicativity | 𝔾ₘ × E over 𝔽₂ with the preceding E | Product polynomial has degree 3 and constant term −1/4. At 1 it is (1/2)·1 = 1/2; normalized count is (1·2)/2² = 1/2. | Correct; degree 2d is not claimed here. | None. |
| 1.1 goodness and fitted fallback | Constant ℤ/2; α₂ over 𝔽₂ | For ℤ/2, d = 0 and counts are 2 for all n, whereas any fitted root product tends to 1, so none exists. For α₂, geometric point count = 1 and P = 1 fits, but smoothness fails. | The definition has a fallback; the theorem does not infer goodness from fittedness. | None. |
| 2.1(a),(b), 2.2(f),(g) | 𝔽₂[[t]], ζ ∈ 𝔽₄ with ζ² + ζ + 1 = 0 | Geometric σζ = ζ²; (σζ)² − ζ = ζ⁴ − ζ = 0. Reduction gives the same zero. For inertia, σζ − ζ = 0. | Correct in both directions. | None. |
| 2.1 and 2.2(g), direction of action | 𝔽₂[[t]], a ∈ 𝔽₈ of order 7, m = 2 | Inverse action σa = a⁴: (σa)² − a = a⁸ − a = 0. Forward action σa = a²: (σa)² − a = a⁴ − a ≠ 0. | Formula correct; name misleading. | C01. |
| 2.1 characteristic-zero Check | ℤ₂, ζ₂ = −1 | [ℚ₂(ζ₂):ℚ₂] = 1; every σ has σζ₂ − ζ₂ = 0. With ζ₄ = i instead, conjugation gives −2i ≠ 0, with zero residue. | Original Check fails. | R02. |
| 2.1(c), normality and m | 𝔽₂ + t𝔽₄[[t]]; separately p = 3, m = 2 | In the first fraction field every σ fixes ζ ∈ 𝔽₄, but ζ² − ζ = 1. In the second example σ(−1)² = 1 ≠ −1 = 2. | The two negative controls work. | None. |
| 2.2(a),(b), filed domain | 𝔾ₘ/𝔽₂(t) at t = 0 | H¹ has geometric eigenvalue 2; det(1 − (t/2)σ) = 1 − t and P(1) = 0. This defines a local polynomial but is not an abelian-variety positivity example. | Filed definition applies; README scope excludes it. | R03. |
| 2.2(c)–(e), 2.7, 2.8; additions (3),(4) | Split multiplicative I₃ at q = 2 | Identity Tate eigenvalue = 1/2; invariant H¹ eigenvalue = 1. P(t) = 1 − t/2; Pᵥ(T) = 1 − T. P(1)c = (1/2)·3 = 3/2; #N(k)/#Lie(k) = 3/2. | Scaling, component factor and twist agree. | None. |
| Same local formulas, nonsplit case | Nonsplit I₃ at q = 2 | Identity torus has 3 points, Tate eigenvalue −1/2, rational component number 1. P = 1 + t/2, Pᵥ = 1 + T; both normalized volumes = 3/2. | Correct; geometric components are not all counted as rational. | None. |
| Same local formulas, additive and good cases | Additive identity component 𝔾ₐ at q = 3; preceding good E at q = 2 | Additive: Vℓ = 0, P = 1, #N(k)/3 = c = P(1)c. Good: P = 1 − t/2 + t²/2, Pᵥ = 1 − T + 2T²; Pᵥ(1/2) = 1 = #E(𝔽₂)/2. | Correct at bad as well as good places. | None. |
| 2.7 mixed characteristic | Split I₂ over ℚ₃ | Pᵥ(1/3)·2 = (2/3)·2 = 4/3; #N(𝔽₃)/#Lie(𝔽₃) = 4/3. | Local-field generality retained. | None. |
| 2.2 zero-dimensional case | Zero abelian variety | P = Pᵥ = 1, c = 1, point and Lie cardinalities = 1, volume = 1. | No 0/0. | None. |
| Addition (3c), invertible torsion | 𝔾ₘ over ℤ₃, n = 2; failure without invertibility over ℤ₂ | Over ℤ₃, reduction identifies {1,−1} with {1,2}, both of cardinality 2. Over ℤ₂ with n = 2, {1,−1} maps to the singleton {1}. | Invertibility is essential and present. | None. |
| Addition (3b), polarization twist | Split multiplicative invariant line, q = 2 | V has eigenvalue 1/2 and V(−1) has eigenvalue 2·(1/2) = 1, as H¹ does. Inertia's twist factor is 1. | Correct, with polarization defined over the field of equivariance. | None. |
| 3.3(a), absolute degree | ℙ¹ over 𝔽₄, O(1), and a place of relative degree 3 | deg B = 2; absdeg O(1) = 2·1 = 2. At the place, qᵥ = 4³ = 64 and log₂ qᵥ = 6 = 2·3. | Correct conversion from relative degree. | None. |
| 3.3(b), normalized extension | Zero groups over ℙ¹/𝔽₄ | Trivial class gives pullback degree 0 = h(0,0). Twisting by O(1) would give 2, but fails the zero-section triviality condition. | The normalization excludes this wrong model. | None. |
| 3.3(c), positive witnesses | Pairings h(a,b) = 2ab and h′(a,b) = 3ab on ℤ²; m = 2,n = 3 | At (2,3), h = 12 and h′ = 18; difference −6 = mn(h(1,1)−h′(1,1)). Positive witnesses distinguish them; m = 0 would give 0 = 0 for both. | Positivity prevents vacuous uniqueness. | None. |
| 3.3(d), regulators | ℤ ⊕ ℤ/2 with h((a,u),(b,v)) = 2ab; rank 0 | Changing a basis sign changes determinant 2 to −2 but absolute value remains 2; changing torsion lifts changes no entry. Empty determinant = 1. A zero rank-one pairing instead has regulator 0. | Correct basis and nondegeneracy controls. | None. |
| 3.4, finite trace and rank zero | Constant E/𝔽₂ with two rational points over 𝔽₂(t); constant E over 𝔽₂(E) | First group has order 2, free rank 0, regulator 1. In the second, the generic identity map has multiples [n] of degree n², so it is not torsion; constant points still have height 0 and finite order. | Correct; “constant abelian variety” does not mean all its function-field points are torsion. | None. |
| Addition (5), height scaling | A symmetric class L with canonical height ĥ_L(x) = 1 and its polarization f | The diagonal Poincaré class is 2L, so ĥ_P(x,fx) = 2. Over constants 𝔽₄ the λ-pairing is 2 log 4 and the absolute pairing is 4 = (2 log 4)/log 2. | The factor 2 and the logarithm conversion agree. | None. |
| 3.5, proper versus flat | Zero pair, model X; then X disjoint union a vertical reduced point | Both models have one section and h = absdeg = 0, so C = 0. The second model is not flat. | The flatness-free statement survives. | None. |
| 3.5 and addition (5)(c), uniformity | Twist a proper model class by O(v), absolute deg v = 6 | Every section's degree changes by 6, independent of the section; after scaling points by n the error contribution is 6/n², tending to 0. | Bound depends on model/class, not point; limit unchanged. | None. |
| 3.6 and 3.4(a) | Constant E/𝔽₂ over 𝔾ₘ; constant E over S = E | Over 𝔾ₘ sections have order-2 group: quotient size 2 for even n, 1 for odd n. Over E, n = 0 gives an infinite quotient containing [m] for all m, while n = 1 gives size 1. | Correct general theorem and boundary restriction. | None. |
| Addition (2), vertical classes | X → S is the identity on a normal base; X = S × 𝔾ₐ | A pulled-back class E restricts generically to 0 and is recovered by the zero section: 0*π*E = E. For E = O(1) on ℙ¹/𝔽₄, degree is 2, not 0. | Pullback from the base is the conclusion; triviality needs rigidification. | None. |

The excluded noncommutative groups S₃ and Q₈ do not instantiate any of the commutative-group predicates. A nonreduced base thickening is also excluded from the normal-base Picard statement and the smooth projective base-curve statements; it is not silently excluded from the henselian smooth-group torsion statement. In that latter setting, for 𝔾ₐ over 𝔽₃[ε]/(ε²) and n = 2, multiplication by 2 is invertible on both ring and residue field, so both 2-torsion groups are zero. Nonzero constant terms exclude the spurious extra zero root in fitted polynomials. For the constant polynomial 1, Mathlib's `nextCoeff` is explicitly 0, avoiding natural-subtraction artifacts.

### Ownership, pinned declarations and supply

Object searches were made in the pinned libraries, main roadmaps, indexed open heads and board packages. No main-branch NeronModelsAndHeightsPartII folder was found, so this is not a second copy. The overlap data had no conflicting head and no removed cited id. Its three reports about SchemeAndStackFoundations §3.9 concern alternative open revisions; the author explicitly identifies the DivisorClassesOnSurfacesOverFiniteFieldsPartIII revision, pull request 8864, in the design report at lines 147–151. At that head, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, line 7341, states surjectivity of Picard pullback along a flat monomorphism with noetherian source and locally noetherian factorial target. These hypotheses cover the use in §3.4. That open revision must remain the identified prerequisite at the port.

The seven gap entries name real main-branch suppliers and existing layers. Their mathematical scopes are appropriate: (1) extends abelian finite-field Frobenius theory to smooth connected commutative groups; (2) is the general faithfully flat Picard restriction statement; (3c) generalizes abelian-DVR torsion specialization to smooth commutative groups over henselian local rings; (3) supplies the identity-component formula in every reduction type; (3b) adds separably closed fields and equivariance with a defined polarization; (4) counts rational components for arbitrary abelian varieties; (5) supplies the degree-normalized pairing and model comparisons over finite constants. No unit files are due yet. Their remaining dependence on the triage-only suppliers is included in R01, rather than treating the seven entries themselves as unowned gaps.

The key existing declarations opened at the pins were the following. Paths in the first table are relative to the pinned Mathlib repository, those in the second to the pinned Tau Ceti repository.

| declaration | file and line | what it supplies, and its boundary |
| --- | --- | --- |
| `Polynomial.aroots` | `Mathlib/Algebra/Polynomial/Roots.lean:496` | Roots after coefficient extension; multiplicities retained. |
| `Polynomial.reverse`, `coeff_zero_reverse` | `Mathlib/Algebra/Polynomial/Reverse.lean:216`, line 223 | Actual reversal and constant coefficient = leading coefficient; not inversion of roots without the constant-term factor. |
| `Polynomial.nextCoeff` | `Mathlib/Algebra/Polynomial/Degree/Defs.lean:309` | Definition explicitly returns zero in degree zero. |
| `Polynomial.Splits.nextCoeff_eq_neg_sum_roots_of_monic` | `Mathlib/Algebra/Polynomial/Splits.lean:427` | Negative root sum, with splitting and monicity. |
| `Matrix.charpolyRev`, `reverse_charpoly`, `charpoly_inv` | `Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean:290`, lines 292 and 313 | det(1 − XM), reversal, and inverse formula under invertibility. |
| `LinearMap.charpoly`, `LinearMap.det` | `Mathlib/LinearAlgebra/Charpoly/Basic.lean:42`; `Mathlib/LinearAlgebra/Determinant.lean:164` | Characteristic polynomial uses a finite free basis. The total determinant defaults to 1 without a finite basis; the local-polynomial predicate explicitly requires finite-dimensional cohomology, so this fallback cannot establish its theorem vacuously. |
| `Matrix.det`, `Module.Basis`, `Submodule.torsion` | `Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean:62`; `Mathlib/LinearAlgebra/Basis/Defs.lean:88`; `Mathlib/Algebra/Module/Torsion/Basic.lean:203` | Finite alternating determinant; basis as an equivalence with finitely supported coordinates; torsion killed by a non-zero-divisor, which over ℤ is ordinary torsion. |
| `integralClosure`, `AlgebraicClosure` | `Mathlib/RingTheory/IntegralClosure/Algebra/Basic.lean:223`; `Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean:127` | Native integral-element subalgebra and algebraic closure. Locality of the integral closure is a theorem to prove, not a field of its definition. |
| `FiniteField.algEquivExtension` | `Mathlib/FieldTheory/Finite/Extension.lean:129` | Finite extension of the specified nonzero degree; field size prevents n = 0 in the design. |
| `FiniteField.pow_card_sub_one_eq_one` | `Mathlib/FieldTheory/Finite/Basic.lean:218` | Nonzero finite-field elements are roots of unity. |
| `IsAlgClosed.lift` | `Mathlib/FieldTheory/IsAlgClosed/Basic.lean:365` | Algebraic-extension embedding into an algebraically closed field; the README separately argues surjectivity. |
| `HenselianLocalRing`, `IsAdicComplete.henselianRing` | `Mathlib/RingTheory/Henselian.lean:94`, line 153 | Henselian local predicate and henselian pair from adic completeness; used at the maximal ideal. |
| `CategoryTheory.Sheaf.H` | `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60` | Ext definition, requiring the sheafification/Ext instances; it does not itself supply all pullbacks. |
| `AlgebraicGeometry.Scheme.smallEtaleTopology` | `Mathlib/AlgebraicGeometry/Sites/Etale.lean:51` | Native small étale site. |
| `CategoryTheory.GrpObj`, `CategoryTheory.IsCommMonObj` | `Mathlib/CategoryTheory/Monoidal/Grp.lean:43`; `Mathlib/CategoryTheory/Monoidal/Mon.lean:1219` | Group and commutativity structures; smoothness, separatedness and finite type are separate hypotheses. |
| `AlgebraicGeometry.IsProper.eq_valuativeCriterion` | `Mathlib/AlgebraicGeometry/ValuativeCriterion.lean:331` | Properness criterion with quasi-compactness, quasi-separatedness and local finite type. |
| `AddCommGroup.fg_of_descent` | `Mathlib/GroupTheory/Descent.lean:110` | Additive counterpart of the displayed multiplicative theorem; includes finite quotient, descent inequalities and Northcott. With n ≥ 2, b = n² ≥ 4 > a = 2. |
| `WeierstrassCurve.localPolynomial` | `Mathlib/AlgebraicGeometry/EllipticCurve/LFunction.lean:43` | The four elliptic local factors; these are cited comparisons, not new targets. |

| declaration | file and line | what it supplies, and its boundary |
| --- | --- | --- |
| `TauCeti.TateModule` | `TauCeti/Algebra/Module/Torsion/TateModule.lean:137` | Compatible torsion sequence, with the level-zero condition and multiplication transition. |
| `TauCeti.AlgebraicGeometry.AbelianVariety` | `TauCeti/AlgebraicGeometry/AbelianVariety/Basic.lean:78` | Native proper geometrically integral group object. |
| `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree` | `TauCeti/AlgebraicGeometry/LineBundle/Degree.lean:160` | Euler-characteristic difference, used on the proper curve in this design. |
| `TauCeti.AlgebraicGeometry.IsProjective` | `TauCeti/AlgebraicGeometry/Morphisms/Projective.lean:37` | Closed immersion into a projective bundle of a finite-type quasi-coherent module; not an unspecified projectivity predicate. |
| `TauCeti.AlgebraicGeometry.IsRegular.of_smooth` | `TauCeti/AlgebraicGeometry/Scheme/Regular/Scheme.lean:92` | Regularity over a regular base. |
| `TauCeti.GroupScheme.surjective_langMap` | `TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.lean:105` | Geometrically connected, locally finitely presented commutative groups over finite fields. |
| `AlgebraicGeometry.Scheme.Hom.pullback_genericFiberι_eq_one_iff` | `TauCeti/AlgebraicGeometry/SpecialFiber/Picard.lean:68` | Vertical-component description over a DVR with the stated noetherian/factorial/integral hypotheses; not the entire faithfully flat family theorem of addition (2). |

Cross-roadmap resolutions were made at main unless an open head is explicitly named here. The relevant input groups are recorded compactly; this is a design, so no supplier-addition unit citation table is required.

| consumed subject | resolved sections | result |
| --- | --- | --- |
| Bases, places, point transport, dual triples | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 and Conventions (pull request 8864); DivisorClassesOnSurfacesOverFiniteFieldsPartII §§1.1–1.2 (8589) | Sections exist; finite constant fields, completions, point action and representing Poincaré classes have the required scope. |
| Statement-file normalization and comparison boundaries | DivisorClassesOnSurfacesOverFiniteFields §§4.3–4.5, 10.4 and 10.6 (8015); TwistedBundlesAndHermitianPencils Conventions (i) (7673) | Usual Euler factors, real regulators and statement-file objects are imported; this design's additional predicates and comparisons are distinguished at lines 821–829. |
| Henselian algebra, cohomology pullback, Kummer and Picard excision | SchemeAndStackFoundations §§0.14, 2.1, 2.11, 3.4; §3.9 at the 8864 revision | Existing sections and the explicitly identified revision support their respective steps; (2) is a further general kernel theorem, not a duplicate of generic Picard surjectivity. |
| Néron models, components, Chevalley and local Tate modules | NeronModelsAndSemistableAbelianVarieties §§1.1, 1.8–1.10, 2.1–2.3, 5.0a–5.0c, 5.6 | §1.8 covers abelian schemes over connected Dedekind schemes; §5.0a's abelian-DVR scope is narrower than addition (3c), and §5.6 alone does not state the proposed identity-component formula. |
| Abelian Frobenius, tori and unipotent groups | AbelianVarietiesOverFiniteFields §1.2; WeightsInEtaleCohomology §2.1; AdelicAlgebraicGroups §2.4; ReductiveGroupsPartII §RG2.3.7; AdditivePolynomialsAndWoundUnipotentGroups §§4.2–4.3 | Arithmetic/geometric conventions match; Lang gives surjectivity on rational points; perfect-field unipotent splitting gives affine-space counts. |
| Polarizations and H¹ comparison | AbelianSchemesAndArithmeticModuli §§A1.5, A2.3, A3.5, A4.1, A4.4 | Cube and diagonal formula, Weil pairing and the algebraically closed comparison are supplied. Addition (3b) explicitly retains the polarization's field of definition. |
| Factoriality and canonical heights | PurityForFlatCohomology §7.4; HeightsRationalPointsAndObstructions §§0.10, 0.18–0.21, 0.34, 1.6, 1.10–1.11, 5.13b | Regular local rings are factorial; normalization weights are relative residue degrees; finite generation over a finitely generated prime-field extension and the finite-trace specialization cover the height argument. |
| Euler and trait conventions | ArithmeticGaloisRepresentations §6.3; EtaleCohomologyFoundations §F.3a | Geometric Frobenius on H¹ invariants and inertia as the kernel of residue action match the local comparison. |
| Formal-shape model/duality interfaces | NeronModelsAndHeights §§2.2, 2.3, 3.4, addition A2; AbelianDualityAndLifting §2.4, addition 6 | Proposed by triage, not delivered sections: R01. |

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartII, TwistedBundlesAndHermitianPencils, TateShafarevichFiniteness, NeronModelsAndSemistableAbelianVarieties and PurityForFlatCohomology. Bases belong to DivisorClassesOnSurfacesOverFiniteFieldsPartIII; dual representing data to its Part II; the usual function-field Euler/regulator/BSD statement to DivisorClassesOnSurfacesOverFiniteFields; cohomology/Kummer conventions to the cited foundational suppliers of TwistedBundlesAndHermitianPencils; Néron models and ordinary local-factor theory to NeronModelsAndSemistableAbelianVarieties; regular-local factoriality to PurityForFlatCohomology. This design owns the normalized fitted/local-polynomial and all-good-model height predicates and their comparisons. TwistedBundlesAndHermitianPencilsPartII's surface constructions and TateShafarevichFiniteness's number-field reduction have no shared owned target. No additional closest-by-results entry was supplied.

### Mechanical dependency checks

The dependency command returned:

```text
candidate: NeronModelsAndHeightsPartII is not in the merge order yet; checked as if placed after DivisorClassesOnSurfacesOverFiniteFieldsPartII (the intake inserts it when its design is accepted)
depcheck: 170 roadmaps, 1034 edges, 0 problem(s)
```

The section command returned:

```text
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:438: AbelianDualityAndLifting §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:438: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:438: NeronModelsAndHeights §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:519: AbelianDualityAndLifting §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:681: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:681: NeronModelsAndHeights §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:683: SchemeAndStackFoundations §3.9: mentioned in the README, never defined
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:727: NeronModelsAndHeights §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:727: NeronModelsAndHeights §2.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartII (#8589 at b7db0ce); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 9 finding(s) against 4da5bd1ed3b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every `*Needs:*` line and the three layer dependency paragraphs was read. No upward edge or cycle was found among the resolved prerequisites. Absence from the order at the design stage is not a finding. The eight unresolved references to triage-only roadmaps are the single supply issue R01; they are not eight mathematical defects. The planned sections named by layer and addition number were treated as planned providers, not missing sections.

### Downstream use

The statements selected are the local-factors package, the Mordell–Weil/height package and heights on proper models. They are named in the Summary and in the FunctionFieldLeadingTerms consumer entry at lines 791–794, and correspond to the filed §§2, 4 and 5.

Downstream use: local factors, 7 clauses: base/place/completion → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1; H¹/action/invariants → §2.2(a); existence of geometric lift → §2.1(c) and §2.2(g); polynomial predicate and unique polynomial → §2.2(b),(c), §1.6 and addition (1); Néron model and its extension property → NeronModelsAndHeights §2.2, blocked by R01; volume and rational components → additions (3),(3c),(4) and §2.2(c); Euler normalization → §2.8 and ArithmeticGaloisRepresentations §6.3.

Downstream use: Mordell–Weil and unique rational height with positive regulator, 6 clauses: base and dual triple → DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 and PartII §1.2; finite generation → HeightsRationalPointsAndObstructions §5.13b; every-good-model normalized height → §3.3(b), §3.4(b) and addition (2); finite-index witness → §3.3(c), §3.4 steps (1)–(3), with NeronModelsAndHeights §2.3 blocked by R01; uniqueness → positive multipliers in §3.3(c); regulator and positivity → §3.3(d), addition (5)(d) and §3.4 step (5).

Downstream use: heights on every proper model, 4 clauses: dual triple and rational height → §3.3 and §3.4; existence of a proper model carrying the class → §3.5 and the quasi-projective identity-model input blocked by R01; extension of every rational point to a section → the valuative criterion over the regular base curve; a constant independent of the section → §3.5's graph argument and addition (5)(c), with normalization absdeg = λ/log p. Flatness is not an extra clause.

These lines identify planned providers without claiming that R01 has been discharged. No substitute Lean encodings of their missing formal interfaces were manufactured.

### Filed text

The comparison is with board issue 45399, including the supplier additions inside its §1. No filed status was weakened. “Proved in the collection's Lean development” remains a statement about the explicitly identified source development and its objects, while T1/T2 describe the roadmap proof routes.

| filed section, board issue 45399 | design location | disposition |
| --- | --- | --- |
| §1, Frobenius polynomial, available class, consequences, additions (1)–(5), (3b),(3c) | §1.1, §1.6, Exact supplier contracts and seven plan gap entries | Reworded; the hypothesis and source closed-term status remain, with a new classical proof target. Supplier ownership is retained; eligibility is R01. |
| §2(a)–(g), local data, polynomial, headline, comparison, route and local setup | §2.2; comparisons expanded in §§2.7–2.8 | NOT CARRIED at the filed generality in (a)–(b): R03. All remaining clauses, including the conditional duality comparison and source statuses, are retained. |
| §3(a)–(d), absolute degree, height, witness and regulator | §3.3 | Reworded, with all model/class quantifiers, positive witnesses, torsion quotients and empty determinant preserved. |
| §4(a)–(c), weak hypothesis, Mordell–Weil package and proof route | §3.4 and the added proof in §3.6 | Reworded; the torus hypothesis and T2 source route remain beside the new T1 route. The model over the line stays attributed to TransferToTheTorus. |
| §5(a)–(c), proper models, extension and uniform bound | §3.5 | Reworded; no flatness added, the bound remains model-dependent and uniform in the section. |

Filed text: 5 sections compared; departures: R03.

### Beyond the filed text

The design adds §1.6 as a separate classical proof target, §2.1's general henselian-domain residue theorem and negative controls, the standalone local-field formulation §2.7, the explicit equivalence §2.8, §3.6's general finite-generation theorem for sections, and the alternative T1 height route with additional Checks. EGA4-4, MilneADT and Conrad06 support the expanded supplier contracts. These additions were reviewed as mathematics, including R02 and C01; none replaces a filed headline.

### Wording, arrangement and scope

Source independence: 18 prose passages compared with 5 sources; no copied expressive passage or reused table/figure found. OAI26lib has the largest share, 17 of 26 locator-bearing groups before the bibliography, counting a group of adjacent file/declaration locators once and excluding the two provenance mentions in Conventions. Its FunctionFieldBSD directory contents and the OAI26TCD contents were opened. The three layers do not reproduce a run of source chapters: finite-field spectral data supply §2.2 through §1.6; heights form a separate branch needed by the downstream package. The source paper ranges through tensor rank, surfaces and finally §13's BSD argument, rather than these three layers.

Besides the sampled mathematical statements, the prose comparisons included the opening description against MWSpec, the Frobenius convention against API, addition (2) against EGA21.4.13, the biextension paragraph against Milne C.12, and the polarization/height paragraph against Conrad9.9–9.10. The mathematical hypotheses and formulas necessarily coincide; their explanatory wording and selection are independently composed. No source-derived Lean declarations are submitted by this design.

Research link: The local-factor and height packages feed the function-field Birch–Swinnerton-Dyer comparison in OpenAI (2026), §13, especially Lemmas 13.7 and 13.12. The pairing and finite-generation inputs connect to Lang–Néron as treated by Conrad (2006), §7 and §9. This link is stated in the README and supported by those texts.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried”, covers the unrefereed OpenAI math development's formal packages. The field is arithmetic geometry; the terms and their assembled instances were read. EGA IV, Publications Mathématiques de l'IHÉS 32 (1967), supplies the Picard input. The design connects native schemes, line classes and Tate modules to function-field BSD; no independent personal notion was found.

## Not verifiable

- This lane does not elaborate Lean. Source assembly terms were inspected as text; their entire transitive proof dependency graph was not rebuilt or independently kernel-checked.
- The promised sections of NeronModelsAndHeights and AbelianDualityAndLifting cannot be resolved as roadmap sections because only their filed and triage targets exist. Their mathematical intent was readable; their supply status is R01, not a missing source request.
- The pull-request author's personal identity is not supplied for this board design, so an author-name comparison beyond the named sources and indexed roadmap owners is not possible. The central formal-development source is covered by the explicit maintainers' decision.

Automatic checks set aside as false positives: `UNRESOLVED: TauCetiRoadmap/NeronModelsAndHeightsPartII/README.md:683: SchemeAndStackFoundations §3.9: mentioned in the README, never defined`. The section is present at the explicitly identified pull request 8864 head, `TauCetiRoadmap/SchemeAndStackFoundations/README.md:7341`, with the needed flat-monomorphism Picard theorem. No other unresolved line was set aside. No cited text remains inaccessible after the source-service fetches.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "a1deb5e6b82c5206dcde4bf3f232c4a953d30545", "job": "REV-DESIGN-NeronModelsAndHeightsPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
