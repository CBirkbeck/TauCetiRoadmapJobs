<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48262#issuecomment-8146146029 -->
Review (codex) of e6d4688

Verdict: accepted

**Source independence:** 22 passages compared with 3 sources—the fifteen sampled sections, five further sections, provenance and the localization addition; no copied prose, table or figure found. Largest share OAI26lib: 23 of 25 target/provenance/addition attribution blocks, excluding bibliography and supplier references. Its module organization and imports were compared; Heights spans Layers 1–2 and SelmerComplexes spans Layers 1–3. Dependencies 2.8 on 1.3/1.5, 3.12 on 2.8/2.24 and 4.17 on 4.14/4.16 force the relevant order. The organization is independent of a source chapter sequence.

**Research link:** The arithmetic and depth packages serve function-field Birch–Swinnerton-Dyer and the Tate conjecture for divisors. OpenAI (2026), OAI26TCD §13, connects heights, cohomology and formal-group calculations to the leading term; Milne (2006), Arithmetic Duality Theorems III §9, supplies the classical localization background. This follows the README's motivation and the opened sources.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these packages. The field is arithmetic geometry; the opened declarations and assembly terms establish their BSD/Tate use. Native cohomology and matrix Lang supply lower rungs. No further unsupported central notion was found.

**Summary.** The design is accepted: the previous blocking citation defect is repaired, and the renewed mathematical and source checks found no further finding. The fifteen sampled targets, the three headline results, both planned additions and all twenty-two filed sections were checked. There are no small corrections or format notes. Six supplier designs remain unreadable in the supplied checkouts and lookups; the report distinguishes that limitation from a verified missing result, and does not claim that the aggregate section check passed.

## Previous finding

**F01 — repaired.** In the planned connected Néron localization addition, `packages/FunctionFieldLeadingTermsPartII/design/README.md`, lines 1547–1548, the repaired passage reads: “SchemeAndStackFoundations §§0.14 and 1.15, and SchemeAndStackFoundations Layer 2 (its section on cohomology of henselian local rings with arbitrary coefficients).” Both kinds of supplier reference now carry the supplier's name. The receiving Néron roadmap's own sections and Layer 6 in the preceding sentence remain correctly local to that addition.

The named henselian comparison is present in pull request 8864, `TauCetiRoadmap/SchemeAndStackFoundations/README.md`, §2.27, lines 6746–6773. It uses the inverse-image sheaf on the closed point, including for non-torsion coefficients. It does not replace the stalk of the points sheaf by the points of the special fibre. For example, on a henselian DVR the degree-zero comparison for the multiplicative points sheaf gives the DVR's units on both sides, not just the residue field's units. This validates the repaired edge and its use. The same mixed layer/section citation pattern was sought throughout the remaining Needs paragraphs and supplier contracts; no further instance requiring repair was found.

The earlier zero-family and outside-open repairs remain intact. At lines 458–461 the zero family has zero section and rational-point groups, whereas its row extension is the multiplicative group. In the localization addition, lines 1519–1526, the full image is `L_U(A)` and only its subgroup trivial outside `U` is identified with Ш. The computations below test both distinctions.

## Verified sound

The review covered four layers, twenty-five numbered sections, forty-one plan targets and forty-three plan tests, including the two declared planned additions. Unchanged material was compared with the preceding review's rows carrying computed values; sampled targets, the repaired passage, its supplier route and headline quantifiers were checked again. No route-specific exclusion of primes, computational algorithm, second plan of an existing roadmap, hidden instruction, sorry'd data or `set_option` was found in the design files. This is a design: its two additions are plans, not requests for missing units to be written before the package stage.

The headline results are the arithmetic package of 3.9/3.12, existence of height calibrations in 2.7/2.24, and the depth package of 4.13/4.21, with the arbitrary-slack form 4.25. The arithmetic integer is chosen before the quantifier over positive `n`. The killing clause quantifies over every prime, including `p`, and does not acquire the finite-generation hypothesis of eventual goodness. The source's conditional instances remain beside the additional native routes; no native statement is attributed to an unconditionally compiled source theorem that was only conditional.

### Source verification

All fifteen sampled targets were checked in the cached source at the manifest's OAI26lib commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. Paths in this table are relative to that source's `lean/OAI/AlgebraicGeometry/FunctionFieldBSD`. These are source-code locators, not printed-page locators. The cited definitions and declarations exist at those paths; the numerical line references below identify the opened text. No author-marked unverified locator was found.

| Sampled target | Source opened | Hypotheses and conclusion checked |
|---|---|---|
| 1.3 Maps of conditions; boundary against cup | `SelmerComplexes/ConditionMap.lean`, `Preserves`, `Exact`, `Exact.boundary`, `Exact.cup_boundary`, lines 41–43 and 114–177 | Preservation, exact pockets and both local rows are needed. The boundary is negative. Cup comparison requires the indicated three good frames and nonzero natural `n`. |
| 1.26 Families over the torus window | `DualAbelianFamily.lean`, `Family`, `aη`, `dη`, their composition identities, `Pη`, `isDual`, lines 22–49 | Dual projective abelian schemes, generic fibres, Néron models and cartesian arrows are data. Generic duality is the fibrewise dual-pair condition. Uniqueness of the factor uses the open immersion's monomorphism property. |
| 2.6 Rational points | `Heights/Rat.lean`, `mappingA`, `mappingD`, `secA`, `secD`, `ratA`, `ratD`, lines 19–58 | The restriction bijections use the Néron mapping property and the cartesian arrows; they are not asserted for arbitrary group schemes. |
| 2.7 Height calibrations | `Heights/CalibrationSpec.lean`, calibration structure and class, lines 24–48 | Four laws retained. Additivity and Frobenius invariance apply over the geometric condition; the toric law applies to every multiplicative point. Existence requires `IsHeight` and near zero; the global-surjectivity clause has its own general quantifiers. |
| 2.8 Bands, strips and local lifts | `SelmerComplexes/Calibration.lean`, band and strip constructions, lines 26–84; condition, exactness and lifts, lines 98–143 | The integral valuation on the kernel is onto. Both arithmetic and geometric strips are used. Local lifts have the claimed sum of orders. |
| 2.24 Calibration class holds | `Heights/CalibrationProof.lean`, local valuation through `calibrate` and instance, lines 105–206; `Heights/NeronTateHeight.lean`, `IsHeight`, lines 41–54 | The formal instance has identity-model and rigidity arguments. The README preserves it as such in 2.7(c); 2.24 is a separate outlined native route. `IsHeight` uses good models; it does not require the separate resolution-dependent quasi-projectivity clause. |
| 3.9 Package and arithmetic class | `SelmerComplexes/Package.lean`, lines 24–44; `Arithmetic.lean`, lines 21–27 | Exact sequence, torsion-free degree zero, vanishing, Splits and one integer for all `n`. The class requires finite generation of the dual rational points and the three condition hypotheses. |
| 3.10 Ш from the frame | `SelmerComplexes/Sha.lean`, end kernel and `Condition.sha`, lines 23–61 | The source instance takes `ShaOpen`. The two completions and the restriction outside the window give the stated subgroup; the full `H¹(U,A)` is not identified with Ш. |
| 3.11 Assembler | `SelmerComplexes/Assembler.lean`, lines 23–100 | Goodness, high-degree vanishing, torsion-free localization kernel, three transport bijections and Splits are retained. The resulting dual is the transported negative of `d`. |
| 3.12 Instance | `SelmerComplexes/Proof.lean`, lines 38–58; `Assembly/BirchSwinnertonDyer.lean`, lines 317–330 | The five class inputs and the negative sign are present. The assembly supplies closed terms on its own objects; the design does not equate these with native carriers. |
| 4.14 Deep-cell index | `SelmerFiltrations/Index.lean`, lines 20–21, 38–61 and 94–152 | Finite residue field, positive level, smoothness, separated base and `3c < j`. Finite type and separatedness of the group are part of the imported group convention, not omitted hypotheses. |
| 4.16 Lie Euler characteristic | `SelmerFiltrations/Euler.lean`, lines 65–108 | Positive depth, both slack bounds and finite tangent quotients. The window has `2j−1` coefficients. |
| 4.18 Soundness and geometric bijectivity | `SelmerFiltrations/Sound.lean`, lines 21–90 | Strict depth bounds give soundness. Multiplication is bijective on the geometric groups only when the integer is prime to `p`. |
| 4.20 Quadratic-depth killing | `SelmerFiltrations/SelmerFiltrations.lean`, `room`, `kill`, `killed_end`, lines 22–86 | Positive natural `C`, eventual `m`, every prime, positive initial index; the exponent is the natural square root. The source assumes its Néron class. |
| 4.21 Depth instance | Same file, lines 88–96; assembly, lines 402–405 | Eventual goodness and killing remain separate clauses. The native route uses DVR points, without importing resolution-dependent quasi-projectivity. |

The planned connected-localization addition was checked against MilneADT I, Proposition 3.8, printed p. 46; II, Lemma 5.5 and (5.5.1), pp. 201–202; III, Proposition 9.2 and proof, pp. 295–296. The complete-curve proposition alone does not state the entire open-curve result: the README supplies the open-curve derivation from localization, the component sequence and henselian lifting. The source's finite-field and connectedness assumptions are used, not discarded.

The provenance comparison was checked against OAI26TCD, December 19, 2026 edition: Definition 13.3, p. 63; §13.2.1 and Definition 13.5, p. 64; Definition 13.6 and Lemma 13.7 with proof, pp. 65–67; and the deformation discussion beginning §13.3, p. 67. In particular, geometric Frobenius and mod-`n` cup products here are distinguished from the manuscript's arithmetic Frobenius and integral Weil-étale differential. The logarithmic degree normalization and the location of the connected-model image are described accurately.

### Adversarial computations

The rows cover every sampled target, the headline results and the changed addition, with further controls for all the numbered sections. A zero group has cardinality one. Calculations in the constant elliptic example use `E: y² = x³−x` over `𝔽₃`: its rational points are the origin and `(0,0),(1,0),(2,0)`, so its order is four. “Retain” means the text already has the necessary restriction; none of these rows asks for an edit.

| Statement | Instances tried | Computed values on the two sides | Result / change |
|---|---|---|---|
| End and Frobenius conventions | `T+T⁻²` at infinity; `α³=α+1` in `𝔽₈` | End image `u⁻¹+u²`; `φ(α)=α⁴=α²+α`, whose square is `α`; arithmetic Frobenius gives `α²` instead | Conventions agree with the reopened suppliers; retain. |
| Fibre boundary and 1.3 sign | Fibre of `0:0→ℤ[0]` | `δ(1)=−1`; the opposite inclusion gives `+1` | Negative convention fixed; retain. |
| 1.1 Near zero | Zero condition; constant nonzero point of `E` | Reduction `0=0`; reduction of constant `P` is `P≠0` | The condition excludes constant nonzero torsion; retain. |
| 1.2 Low-degree sequence | Unit condition on `𝔾_m` | `loc(cT²)=(2,−2)`; kernel `𝔽₃×` has order 2; cokernel of `i↦(i,−i)` is `ℤ` under the sum; `Pic(𝔾_m)=0`, so `H¹=ℤ` | Exactness and quotient match; retain. |
| 1.3 Exactness hypotheses | Global lift; identity on `𝔾_m` with units versus all local points | Global end class and boundary both `0`; local quotient `L×/O×=ℤ`, while global kernels change from `𝔽₃×` to `𝔽₃××T^ℤ` | Local exactness is essential; retained. |
| 1.4 Tensor description | Coefficients in `𝔽₄`; coefficients generating fields of degrees `2^i` | First series has period dividing 2 and a two-term tensor expansion; second has no finite common period and no finite tensor expansion | Periodic field is smaller than all Laurent series; retain. |
| 1.5 Coinvariants and unit Lang | `x=α` in `𝔽₄`, `z=α²`; identity action on `ℤ` as negative control | `φ(z)x=α²=z`; for `φ=id` on `ℤ`, Lang map is `0`, coinvariants `ℤ`, multiplication by 2 misses 1 | Surjectivity hypothesis excludes the wrong model; retain. |
| 1.5 Unit condition | Order-zero units versus all `L×` | Unit valuation is `0`; all points have invariant quotient `ord(L×)=ℤ`, where `2ℤ≠ℤ` | The valuation restriction matters; retain. |
| 1.23 Goodness versus quasi-isomorphism | `Spec 𝔽_q`, coefficients `ℤ` and `ℤ/2` | Integral étale degrees 0,1,2: `ℤ,0,ℚ/ℤ`; Weil degrees: `ℤ,ℤ,0`; comparison fibre has `H²=ℚ`. For `ℤ/2`, both degree-one groups are `ℤ/2` | Unique divisibility is weaker than integral quasi-isomorphism; retain. |
| 1.26 Family and zero row extension | Zero family over `𝔽₂` and `𝔽₃`; zero pairing on nonzero `E×E` | Base section/rational groups `0`; extension sections `T^ℤ` and `{±1}×T^ℤ`, with `T≠1`; zero pairing induces zero dual map, not the elliptic isomorphism | Earlier repair remains correct; retain. |
| 2.6 Rational points | Constant `E`; multiplicative group as negative control | `E(𝕋₃)=E(𝔽₃(T))=E(𝔽₃)` has order 4; `T+1` is nonzero in the function field but is not a Laurent unit | Proper abelian/Néron hypotheses retained. |
| 2.7 Calibration laws | Zero family, point `cT²`; local `1+u` | End values `(2,−2)`, sum `0=height`; Frobenius leaves each order unchanged. `ord(1+u)=0`, whereas `1+u≠1` | Toric law fixes the valuation and permits a nontrivial strip; retain. |
| 2.8 Band and strip | `t(a,b)=a+2b`, `y=(3,4)` | `t(y)=11`; subtracting `(11,0)` gives `(-8,4)` of value 0; strip `ℤ(-2,1)` projects onto `ℤ`; kernel `0` | Exact strip sequence; retain. |
| 2.8 Failed surjectivity | `v=2 id`, `t(a,b)=2a+b` | Strip projects to `2ℤ`, not `ℤ`; element 1 has no lift | Onto valuation cannot be dropped; retained. |
| 2.24 Calibration existence | Constant `E`, torsion global points, frame `cT²` | Height `0`; sum of local orders `2−2=0`; using the same end orientation would give 4 | Normalization agrees with 2.7 and the local-order route; retain. |
| 3.9 Package and quantifiers | Zero package; a pairing value `1/2`; `n=1` | All maps and cohomology zero, `z=0`; no integer equals `1/2`; `frac₁(z)=0` for every integer | Integrality is a separate condition, and the same `z` works for all `n`; retain. |
| 3.10 Frame kernel | Zero family; constant `E` on the whole line | Zero groups on both sides; for the constant elliptic example, everywhere locally trivial group and end kernel are both `0` | Claimed restricted kernel identification; retain. |
| Planned localization, 3.10(b) | `U=𝔾_m`, push-out of `z²=T` through `⟨(0,0)⟩⊂E` | Valuations at 0 and infinity are `1,−1`, both odd; its local class is nonzero of order 2, while Ш of the constant elliptic example is `0` | Full image `L_U` is larger; the text correctly restricts outside `U`. |
| Repaired henselian edge | Field as henselian ring; multiplicative points on `ℤ₃` | Field restriction is the identity; for the DVR the inverse-image sheaf gives `H⁰=ℤ₃×` on both sides, not `𝔽₃×` | Supplier's arbitrary-coefficient formulation is the one used; no change. |
| 3.11 Assembler | Integral value `z=1`, `n=3` | `d` gives `−1/3=2/3` modulo `ℤ`; transported `−d` gives `1/3=frac₃(1)` | Positive transport would fail; negative transport retained. |
| 3.12 Arithmetic instance | Global `T`, and end tuple `(T,1)` | Global orders sum `1−1=0`, so the trace is 0; tuple sum is 1 and trace is `1/n`. Wrong difference on global `T` gives `2/4=1/2` | Height/cup and boundary conventions agree; retain. |
| 4.13 Depth package | Constant `E`, depths 1,2,4; depth 0 negative control | `χ=1`, each local volume `4/3`, total `16/3`. Local indices `4,12,108`; quotient orders `16,144,11664`, equal `(16/3)3^(2j−1)`. At `j=0`, natural subtraction gives nonintegral RHS `16/3` | Eventual, positive-depth claim is necessary; retained. |
| 4.14 Index and cost | `𝔾_m` over `𝔽₃[[u]]`, level 2 | Index `(3−1)3=6`; cost `(2/3)·3²=6` | Nonzero denominator and positive level; retain. |
| 4.14 Strict grid bound | `𝔾_a`, basis `u⁻¹`, gap 1 | At `j=4`, cell and lattice are `u⁵O`, both indices 243. At `j=2`, cell `u²O` has index 9, lattice `u³O` index 27 | `3c<j` excludes the failing case; retained. |
| 4.15 Finite cut | Multiplication by 2 on `ℤ`, `P=0`, `Q=ℤ/2` | `#A′·#Q=1·2=2`; `#D′·#P=2·1=2` | Cut count is correct. |
| 4.15 Geometric cut | Structure sheaf on `ℙ¹/𝔽₃`, `P=𝔽₃`, `Q=0` | `χ=1`, so `3¹·1=3`. Taking `P=0` leaves constants in the kernel and falsely demands `3=1` | Injectivity on the cut kernel excludes that choice; retain. |
| 4.16 Euler characteristic | Constant rank-one Lie bundle; `j=2,4`; rank zero | `3·3³=9·9=81`; `3·3⁷=81·81=6561`; rank-zero identity `1=1` | Exponent and sign correct; retain. |
| 4.17 Volume | Same `E`, `j=2,4` | `(4/3)·3²=12`, `(4/3)·3⁴=108`; squaring gives 144 and 11664 | Local/global normalization agrees with 4.13 and 4.16. |
| 4.18 Geometric multiplication | Formal multiplicative group in characteristic 2 | `[2](1+u)=1+u²`, so the coefficient of `u` is always 0 in its image; `[3]` acts by 1 on the first graded quotient | Characteristic multiplication is excluded from bijectivity, not from killing; retain. |
| 4.19 Near zero and torsion | Constant nonzero torsion point of `E` | Reduction remains `P≠0`; positive-depth local kernel on constant points is `0` | Eventual torsion-free kernel agrees with the example. |
| 4.20 Primary killing | Order 8, `p=ℓ=2`, `N₁=3`, `r=3`; order 4, `p=3`, `ℓ=2`, `N₁=12`, `r=5` | `24x=0`, exponent bound `2³=8`, while `4x≠0`; `2916x=0` gives `4x=0` since `v₂(12)=2` | Both characteristic and other-prime branches work. |
| 4.20 Room inequality | `C=c=1`, `N₁=4`, `m=10000`, `s=100`, `r=96` | `r+N₁=100`; `3<100000000`; `100000001≤2^96=79228162514264337593543950336`; `64·101⁴=6659865664≤2^101` | Quantifier order admits a fixed eventual bound; retain. |
| 4.21 Headline instance | Zero family and constant `E` | Rank zero: quotient order `1=volume·p⁰`, all primary groups zero. Rank one: the same 144 and 11664 at depths 2 and 4 | Both package clauses have compatible controls; no finite-generation assumption added to killing. |
| 4.25 Admissible slack | Constant family, slacks 0 and 1, depth 4 | Both satisfy `3γ<4`; both give local index 108 and quotient order 11664 | Independence in the common deep range; retain. |

Zero rings, `q=1` and noncommutative groups do not satisfy the field or commutative-group hypotheses; they are not silently admitted by these statements. The tangent comparison does include nonreduced test rings: for the multiplicative group over any ring, `(1+aε)(1+bε)=1+(a+b)ε` and scalar `r` sends `a` to `ra`. This matches the reopened general tangent-module supplier. All numerical denominators are positive finite cardinalities or explicitly positive `n`; infinite-index and infinite-finrank junk values are excluded before their numerical interpretation.

### Pinned library and duplication audit

Pins read from the content manifest: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`; Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The declarations below were opened at those pins. Paths beginning `Mathlib/` and `TauCeti/` refer to those libraries.

| Declaration | File and line at the pin | What it supplies, and its limit |
|---|---|---|
| `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq` | `TauCeti/RingTheory/PowerSeries/Matrix/Frobenius.lean`, 128 | Matrix Lang over an algebraically closed characteristic-`p` field, positive Frobenius exponent. The unit case is an application. |
| `TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact` | `TauCeti/AlgebraicGeometry/Cohomology/MayerVietoris.lean`, 124 | Native scheme-module Mayer–Vietoris. |
| `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen` | Same file, 197 | Requires quasi-coherence, the two affine opens, affine intersection and covering hypothesis. |
| `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` | `TauCeti/AlgebraicGeometry/Cohomology/Affine.lean`, 252 | Positive-degree vanishing for a quasi-coherent module on an affine scheme. |
| `AlgebraicGeometry.Scheme.Modules.eulerCharBelow` | `TauCeti/AlgebraicGeometry/Cohomology/EulerCharacteristic.lean`, 114 | Alternating sum of finranks. It does not assert finite dimensionality; 4.15 proves that before interpreting it as χ. |
| `CategoryTheory.Sheaf.H` | `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean`, 60 | Ext-based abelian-sheaf cohomology, without finiteness. |
| `AlgebraicGeometry.Scheme.smallEtaleTopology` | `Mathlib/AlgebraicGeometry/Sites/Etale.lean`, 51 | Small étale topology. |
| `CategoryTheory.GrothendieckTopology.MayerVietorisSquare.sequence_exact`; `Opens.mayerVietorisSquare` | `Mathlib/CategoryTheory/Sites/SheafCohomology/MayerVietoris.lean`, 138; `Mathlib/Topology/Sheaves/MayerVietoris.lean`, 58 | General sequence and two-open square; imported rather than replanned. |
| `IsAlgClosed.exists_root`; `IsAlgClosed.exists_pow_nat_eq` | `Mathlib/FieldTheory/IsAlgClosed/Basic.lean`, 78 and 81 | Polynomial-degree condition and positive power condition are explicit. |
| `AddSubgroup.index` | `Mathlib/GroupTheory/Index.lean`, 56, generated additive declaration | Cardinality of quotient, with infinite index represented by zero. |
| `AddCommGroup.primaryComponent` | `Mathlib/GroupTheory/Torsion.lean`, 450, generated additive declaration | Elements annihilated by a power; the caller supplies primality here. |
| `CategoryTheory.ShortComplex.SnakeInput` | `Mathlib/Algebra/Homology/ShortComplex/SnakeLemma.lean`, 63 | Kernel/cokernel diagram in an abelian category, not the new finite-cut cardinality statement. |
| `LaurentPolynomial`; `LaurentSeries`; `PowerSeries` | `Mathlib/Algebra/Polynomial/Laurent.lean`, 87; `Mathlib/RingTheory/LaurentSeries.lean`, 100; `Mathlib/RingTheory/PowerSeries/Basic.lean`, 56 | AddMonoidAlgebra on integers; Hahn series; one-variable power series. Returning coefficients are an additional condition. |
| `AlgebraicClosure`; `AddCircle` | `Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean`, 127; `Mathlib/Topology/Instances/AddCircle/Defs.lean`, 189 | Algebraic closure; quotient by integer multiples of the period, giving `ℚ/ℤ` for period 1 over `ℚ`. |

The object search covered local conditions, calibration, connected localization, finite cuts, cohomology and Lie volume in the pinned libraries and the available main, open and board roadmaps. The required roadmap search and show tools were used. The closest scopes were opened at their current available heads: NeronModelsAndHeights, pull request 9780, line 926; DivisorClassesOnSurfacesOverFiniteFieldsPartIII, 8864, line 917; PartII, 8589, line 711; DivisorClassesOnSurfacesOverFiniteFields, 8015, line 1964; TwistedBundlesAndHermitianPencilsPartV, 8268, line 1308; TateShafarevichFiniteness on main, line 322. The path in each case is `TauCetiRoadmap/<name>/README.md`. No second copy, dropped cited id or competing change to this roadmap was found.

Overlap check: read NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartV, TateShafarevichFiniteness; Néron models/Lie volumes belong to NeronModelsAndHeights, Ш and window cohomology to DivisorClassesOnSurfacesOverFiniteFieldsPartIII, Picard/tangent comparisons to PartII, and the global BSD predicate/result to DivisorClassesOnSurfacesOverFiniteFields. The twisted-bundle frames concern gerbes and jets, and the main Tate–Shafarevich roadmap concerns number fields. None also owns the torus calibration, arithmetic package or depth package reviewed here.

### Suppliers and direction of supply

The following current texts support the resolved citations. Except for the two explicit board paths, paths are `TauCetiRoadmap/<supplier>/README.md`. Main roadmaps were read on main; new open roadmaps and their additions were read at their available heads.

| Supplier and sections | Evidence and supported use |
|---|---|
| NeronModelsAndHeights §§1.1, 2.2, 2.3, 3.4 | Pull request 9780, head 9bc9937, lines 148–208, 359–450, 620–686 and 742–817: end maps, models, identity components, Lie bundle and volume. Existence and DVR-points clauses are unconditional; quasi-projectivity retains R₀. |
| Its Lie-bundle addition §1.13 | Same pull request, `NeronModelsAndSemistableAbelianVarieties/README.md`, lines 624–646: smooth-group Lie bundles, finite local freeness and arbitrary base change. This resolves the description “A3” used here. |
| AbelianDualityAndLifting §§1.1, 3.6 and Addition 8 | `packages/AbelianDualityAndLifting/design/README.md`, lines 58–75, 130–268, 668–767 and 1211–1225: separated finite-type groups, dual pairs, tangent modules, row extensions and lifting. The trivial row extension is `𝔾_m×Y`; Addition 8 includes nonlocal rings and sections of the Lie bundle. |
| CrystalsAndSyntomicWindows §§1.1(a), 2.3(g) | `packages/CrystalsAndSyntomicWindows/design/README.md`, lines 111–138 and 823–847: returning Laurent series, inverse Frobenius, and natural tangent bases. The `𝔽₈` convention and scalar action agree with this design. |
| DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1, 1.2, 2.3 | Pull request 8864, head f01f9a3, lines 116–199 and 345–387: finite local point sets, sheaf/stalk interfaces, Ш and the outside-window kernel. |
| Its GaloisActionOnEtaleCohomology addition §2.7 | Same head, supplier lines 295–339: Frobenius fibre for torsion coefficients and derived reduction modulo a positive integer, on qcqs finite-field schemes. |
| Its SchemeAndStackFoundations additions §§2.27–2.28 | Same head, supplier lines 6746–6806: henselian inverse-image cohomology and torsion above the non-torsion locus. These provide the repaired edge and RE. |
| Its NeronModelsAndSemistableAbelianVarieties addition §6.16 | Same head, supplier lines 4134–4177: generic restriction and localization on a Dedekind G-ring, including the curve open. It does not already state the connected-component cokernel planned here. |
| RankGapsOnThickCrosses's Godement addition | Pull request 7685, SchemeAndStackFoundations lines 6897–6972: small-étale resolution, acyclicity and strict functoriality. The design cites this by title, distinguishing it from the henselian addition. |
| NeronModelsAndSemistableAbelianVarieties §§1.8, 1.10, 2.1, 6.4b | Main, lines 389–401, 532–544, 616–630 and 3559–3606: abelian mapping property, étale restriction, identity components and number-ring component localization. Layer 6 is an existing receiving layer. |
| SchemeAndStackFoundations §§0.14, 1.15, 2.6, 2.15 | Main, lines 1445 onward, 3495 onward, 5004 onward and 5688 onward: henselian lifting, representable torsors, quasi-coherent cohomology and étale comparisons. |
| ReductiveGroupsPartII §RG2.3.7 | Main, lines 4871–4918: Lang for smooth connected groups and compatible geometric points of pro-algebraic groups. |
| AbelianSchemesAndArithmeticModuli §A0.3(1); PartII §F5.1 | Main, lines 284–300 and 2844–2857: universal functions/rigidity and abelian-variety Lang. |
| ResolutionInPositiveCharacteristic §8.1 | Main, lines 628–645: the named R₀ predicate and implication from resolution, not an assertion that arbitrary resolution is known. This resolves the provenance comparison. |
| Comparison-only SelmerIwasawaCohomology §2.21; ArithmeticGaloisDuality §D7.7 | Main, lines 743 onward and 6254 onward: number-field mapping fibres and dual local conditions, with their own coefficients. |
| Comparison-only GrossZagierAndArithmeticHeights §1.1; HeightsRationalPointsAndObstructions §§0.10, 1.11 | Main, lines 495–509, 290–300 and 805–813: number-field Poincaré normalization, function-field degrees and height kernel. They do not replace the named IsHeight supplier. |

Both planned additions have owners. The connected-localization entry has the general smooth projective curve and dense open, rather than a torus-only statement. Its image and kernel are distinct from the existing generic-localization addition and from the number-ring connected-component statement. The family entry is stated in 1.26, with the more general window construction attributed to TransferToTheTorus. No supplier unit is required to exist already at the design stage.

The dependency command returned:

```text
candidate: FunctionFieldLeadingTermsPartII is not in the merge order yet; checked as if placed after CrystalsAndSyntomicWindows (the intake inserts it when its design is accepted)
depcheck: 161 roadmaps, 1045 edges, 0 problem(s)
```

There was no UPWARD or CYCLE line. The section command returned 62 UNRESOLVED messages, all with reason “no roadmap has that name”, and no CYCLE, HELD, NO-NEEDS or UNSECTIONED message. Its final lines were:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 62 finding(s) against de949094e7db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The following compact transcription records all messages. Each entry `line: section` expands to `UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:<line>: <supplier> §<section>: no roadmap has that name`. Slashes separate individual sections, not ranges.

| Supplier | Exact line: section entries | Count |
|---|---|---|
| AbelianDualityAndLifting | 446: 1.1; 571: 3.6; 659: 3.6; 827: 3.6; 962: 1.1; 1058: 1.1 | 6 |
| AbelianDualityOnTori | 361: 1.5; 571: 1.5/3.9; 616: 1.5/2.8; 660: 1.5/3.9; 713: 2.6; 780: 2.6; 827: 2.14; 828: 3.9 | 11 |
| AbelianDualityOnToriPartII | 828: 3.12 | 1 |
| CrystalsAndSyntomicWindows | 310: 1.1; 906: 2.3; 1059: 2.3 | 3 |
| CrystalsAndSyntomicWindowsPartVI | 172: 1.1; 216: 0.8/1.1; 268: 1.1; 310: 1.1; 360: 1.1; 396: 0.8/1.1; 617: 1.1; 713: 1.1; 905: 1.1; 1112: 1.1 | 12 |
| CrystalsAndSyntomicWindowsPartVII | 173: 1.1; 360: 2.3; 660: 1.1; 751: 1.1; 905: 1.1; 961: 1.1; 962: 2.2; 1058: 1.1/2.2; 1088: 1.1; 1112: 1.1; 1113: 2.3; 1136: 1.1/2.2/2.3; 1162: 2.2; 1211: 1.1/2.3/3.9 | 19 |
| FunctionFieldLeadingTerms | 218: 5.18; 268: 5.17/5.18; 311: 5.17; 398: 5.17; 780: 5.18; 826: 5.18 | 7 |
| NeronModelsAndHeightsPartII | 572: 3.3; 657: 3.3; 714: 3.3 | 3 |

Nine messages are resolved by the two readable board designs listed above. The remaining 53 concern six supplier designs whose current text was unavailable. A lookup's inability to read a board design does not establish that the cited statement is absent. No mathematical absence or passing aggregate section check is inferred from this output.

### Acceptance test and downstream use

There is no `Suggested.lean` deliverable at this design stage. Elaboration, binder inspection and one-tactic probes are **not available (this lane does not elaborate)**. No proof or successful compilation is claimed. The design's acceptance-test paragraph, lines 145–151, identifies the unavailable family/condition/frame carriers and the concrete statements intended for the package file. Names in formal-source locators and plan records identify the source or proposed work, rather than declarations falsely presented as already available in a Lean deliverable. The pinned matrix Lang and scheme Mayer–Vietoris results are explicitly imported inputs.

The following clause checks name the actual providers. The inaccessible suppliers are not thereby recertified.

Downstream use: height calibrations, 6 clauses: family and Poincaré row → 1.26 and AbelianDualityAndLifting §3.6; IsHeight → NeronModelsAndHeightsPartII §3.3; near-zero condition → 1.1; four valuation laws → 2.7/2.24; sum of local orders → 2.24 and the named Néron–Tate addition to HeightsRationalPointsAndObstructions; global row lift → 2.24 with AbelianDualityOnTori §1.5.

Downstream use: arithmetic package, 8 clauses: family and rational-point bijections → 1.26/2.6; height, dual finite generation and condition hypotheses → 3.9(b); goodness → 1.23 and FunctionFieldLeadingTerms §5.18; high-degree vanishing and torsion-free degree zero → 3.11 and AbelianDualityOnTori §3.9; exact sequence → 1.2; Ш → 3.10, the planned connected-localization addition and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3; all characters with divisible kernel → AbelianDualityOnToriPartII §3.12 with Top/RE as specified in 3.12(b); the single integer and every positive `n` → 1.3(c), 2.8, 3.11/3.12.

Downstream use: depth package, 7 clauses: family, tangent basis and deep condition → 1.26, CrystalsAndSyntomicWindows §2.3(g) and CrystalsAndSyntomicWindowsPartVII §1.1; eventual finite-generation assumption → 4.13(b)/4.19; soundness and near zero → 4.18/4.19; torsion-free kernel → 4.19; finite quotient with exact volume → 4.14–4.17; geometric prime-to-p bijectivity → 4.18; every-prime quadratic-depth killing for every admissible slack → 4.20/4.21/4.25. The native route needs the unconditional DVR-points clause of NeronModelsAndHeights §2.2(b)(4).

### Filed text

Filed text: 22 sections compared; departures: none.

The comparison is with the filed text of board issue 45411. The filed Part I §§17–18 follow their statements to FunctionFieldLeadingTerms §§5.17–5.18; the DIV-III sheaf/window citations follow their statements to §§1.2 and 2.3. Conditional formal instances retain that status; native unconditional routes are additional statements. The latest repair changes only the supplier qualifier, not the filed statement.

| Filed section | Design location | Fidelity |
|---|---|---|
| 1 | 1.1 | Reworded; specialization to zero and family retained. |
| 2 | 1.2 | Reworded; complete low-degree sequence and boundary retained. |
| 3 | 1.3 | Reworded; exact pockets/local rows, goodness and signed cup retained. |
| 4 | 1.4 | Reworded; tensor identifications and conditional HS use retained beside 1.23. |
| 5 | 1.5 | Reworded; coinvariants, both unit-Lang clauses and soundness retained. |
| 6 | 2.6 | Reworded; both generic restriction bijections retained. |
| 7 | 2.7 | Reworded; four laws, two class clauses and source instance retained beside 2.24. |
| 8 | 2.8 | Reworded; band, strip, exactness and lifts retained. |
| 9 | 3.9 | Reworded; package, arithmetic class, integrality and quantifier order retained. |
| 10 | 3.10 and planned Néron addition | Reworded; source class and outside-open restriction retained. |
| 11 | 3.11 | Reworded; transport data and negative dual retained. |
| 12 | 3.12(a) | Reworded; five classes and closed-term status retained beside (b). |
| 13 | 4.13 | Reworded; eventual goodness and killing with distinct hypotheses retained. |
| 14 | 4.14 | Reworded; four index clauses and strict bound retained. |
| 15 | 4.15 | Reworded; finite/geometric counts retained; native cohomology inputs cited. |
| 16 | 4.16 | Reworded; positive depth, both slack bounds and finiteness retained. |
| 17 | 4.17 | Reworded; three volume clauses and source Néron-class input retained. |
| 18 | 4.18 | Reworded; distinct hypotheses for soundness and bijectivity retained. |
| 19 | 4.19 | Reworded; near zero and eventual torsion-free kernel retained. |
| 20 | 4.20 | Reworded; every prime, positive natural C, eventual m and square-root exponent retained. |
| 21 | 4.21(a) | Reworded; conditional source package and assembly status retained beside (b). |
| 22 | Provenance | Moved; all five comparisons with the manuscript retained. |

## Beyond the filed text

The design adds 1.23, 1.26, 2.24, 3.10(b), 3.12(b), 4.21(b), 4.25, native library comparisons and negative controls. These supplement the filed statements. The Summary preserves the BSD/Ш end goal and the PartIII → PartIV → TransferToTheTorus supply chain. The current repair adds no mathematical target.

Source independence: 22 passages compared with 3 sources—the fifteen sampled sections, five further sections, provenance and the localization addition; no copied prose, table or figure found. Largest share OAI26lib: 23 of 25 target/provenance/addition attribution blocks, excluding bibliography and supplier references. Its module organization and imports were compared; Heights spans Layers 1–2 and SelmerComplexes spans Layers 1–3. Dependencies 2.8 on 1.3/1.5, 3.12 on 2.8/2.24 and 4.17 on 4.14/4.16 force the relevant order. The organization is independent of a source chapter sequence.

The five further comparisons used 1.1, 1.4, 1.5, 4.15 and 4.17. The formal source has modules/imports rather than a conventional table of contents; the manuscript's contents were also read. Necessary mathematical terms and formulas are shared, without a copied explanatory passage. No formal declaration has been copied into a Lean deliverable. The manifest records the OpenAI collection's Apache licence and Milne's author-hosted text; all three cited works were already recorded. The source authors are OpenAI and J. S. Milne; no matching personal authorship was established with the board contributor.

Research link: The arithmetic and depth packages serve function-field Birch–Swinnerton-Dyer and the Tate conjecture for divisors. OpenAI (2026), OAI26TCD §13, connects heights, cohomology and formal-group calculations to the leading term; Milne (2006), Arithmetic Duality Theorems III §9, supplies the classical localization background. This follows the README's motivation and the opened sources.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these packages. The field is arithmetic geometry; the opened declarations and assembly terms establish their BSD/Tate use. Native cohomology and matrix Lang supply lower rungs. No further unsupported central notion was found.

## Not verifiable

- Lean elaboration, binder checks, one-tactic probes and compilation of the external formal development: **not available (this lane does not elaborate)**. Formal status was checked by reading declarations and terms.
- Current supplier designs unavailable through main, the supplied open-head lookups and board package contents: FunctionFieldLeadingTerms §§5.17–5.18; CrystalsAndSyntomicWindowsPartVI §§0.8, 1.1; CrystalsAndSyntomicWindowsPartVII §§1.1, 2.2, 2.3, 3.9; AbelianDualityOnTori §§1.5, 2.6, 2.8, 2.14, 3.9; AbelianDualityOnToriPartII §§3.9, 3.12; NeronModelsAndHeightsPartII §3.3 and its Néron–Tate addition. Their current transitive contracts could not be recertified. Their package folders exist, but lack the needed design READMEs in the available checkout; this is not evidence that the mathematics has no owner.
- Comparison/ownership-only texts not reopened: CrystalsAndSyntomicWindowsPartIV §3.4, the relevant PartIII scope and TransferToTheTorus Layer 1. No source text in the fifteen-target sample was unavailable, and no new source request was needed.
- Automatic checks set aside as false positives: the nine exact “no roadmap has that name” messages for AbelianDualityAndLifting and CrystalsAndSyntomicWindows above, as assertions of absence; the cited board sections were read. The other 53 remain availability reports, not verified mathematical gaps. No UPWARD or CYCLE result was set aside; the section check is not reported as passing.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "e6d46888e335f00de1fb844ae40dc9b9f8c3986d", "job": "REV-DESIGN-FunctionFieldLeadingTermsPartII~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
