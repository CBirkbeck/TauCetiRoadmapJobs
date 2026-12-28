<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48262#issuecomment-8142766330 -->
Review (codex) of 106b0f4

Verdict: needs_changes

**Source independence:** 23 passages compared with 3 sources (15 sampled sections, six further sections, provenance and the localization addition); no copied prose or reused table/figure found. Largest share OAI26lib: 23 of 25 target/provenance/addition attribution blocks, excluding bibliography and supplier references. Its module organization/imports were compared: independent grouping, with Heights split across Layers 1–2 and SelmerComplexes across Layers 1–3. Dependencies 2.8→1.3/1.5 and 3.12→2.8/2.24 force the arithmetic order; Layer 4 is a separate depth argument, not a transcription of a source chapter sequence.

**Research link:** The arithmetic and depth packages serve function-field Birch–Swinnerton-Dyer and the Tate conjecture for divisors through the chain stated in the README. OpenAI (2026), OAI26TCD §13, connects heights, cohomology and formal-group calculations to that leading term; Milne (2006), Arithmetic Duality Theorems III §9, supplies the classical localization background.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these packages. The field is arithmetic geometry. Source declarations and assembly terms were opened; the README and OAI26TCD §13 identify the BSD/Tate use. Native cohomology and matrix Lang supply lower rungs. No additional unsupported central notion was found.

1. **F01** (P2) The zero family still has a nonzero multiplicative extension in Layer 2.

   The new Check would make an implementer test the wrong degeneration of the calibration construction. In the zero-family Check of 1.26, packages/FunctionFieldLeadingTermsPartII/design/README.md, lines 455–457, “every group of Layer 2 is `0`” is false; packages/FunctionFieldLeadingTermsPartII/design/plan.json, line 410, repeats it. The exact extension 0 → GM → G_E → 0 → 0 gives G_E ≅ GM. For p = 3 its global points are F₃[T,T⁻¹]× ≅ F₃× × Z, containing T ≠ 1, and its arithmetic strip contains 1+u in F₃[[u]]×. The same README already gives the correct value G_E = GM in 2.7's Check, lines 573–576, and the Layer 2 Examples, line 670.

   Replace only the last clause of this Check, in both files, with: “The section and rational-point groups of A and D are zero; the row extension is G_E = GM, with calibration val_v = ord.” On the stated example the four abelian point groups are zero, while val₀(T) = 1 and val∞(T) = −1 sum to the zero height, as required. Keep the zero-family example and its other assertions.

**Summary.** Changes are needed for one false sentence in the new zero-family Check: its multiplicative extension does not vanish. Both previous findings and the previous small correction are repaired; the fifteen sampled targets were checked against their sources, and the 22 filed sections remain carried. There is one P2 finding, no small corrections and no format notes.

## Verified sound

This is a design review of four layers, 25 numbered sections and 41 plan targets. I read the previous findings and repair first, checked the changed material, and used the earlier computed adversarial rows only for unchanged material. I reread the current sampled statements, their source declarations and enclosing hypotheses, the supplier contracts, the plan and the filed text. No design or supplier file was changed; the three source-manifest entries were left intact.

The previous remarks are settled as follows:

| Previous remark | Repaired passage and verification | Status |
|---|---|---|
| F01, missing restriction in the localization synopsis | The plan's addition detail, line 1383, now says “its restriction to the classes trivial outside U is a bijection onto Sha”; README clause (d), lines 1517–1519, retains the restriction. The added torsor example distinguishes this subgroup from the full image. | Repaired. |
| F02, missing family interface | README 1.26, lines 411–446, supplies the dual pair, both generic fibres, marked Néron models and cartesian arrows. It says “Families over a window of any base belong in TransferToTheTorus Layer 1”; the separate plan entry family-over-the-torus-window owns the torus case here. The statement “exactly one morphism a_η … and a_η is a cartesian arrow” is the fibre-product universal property, with the source checked below. Prerequisites now point to 1.26 instead of an unavailable TransferToTheTorus section. | Repaired. R01 concerns a new Check, not the carrier. |
| C01, finite-field points confused with geometric points of the unit schemes | README lines 346–348 now specify “groups of k_p-points of the unit group schemes”. Their inverse limit is k_p[[u]]×; over F₂, a constant α in F₄ outside F₂ separates it from F₂[[u]]×. | Repaired. |

I searched the remaining text for these patterns. The other localization statements distinguish places inside U from its complement; the family references use 1.26; the other unit-Lang constructions use geometric points. The overbroad zero-family sentence occurs in the two places named in R01. The other zero-family examples correctly retain GM when forming a row extension.

The general theory is retained: arbitrary sound conditions, all positive cup moduli, both ends, both dual members of the family, every prime in the killing estimate, and every admissible slack. No computational algorithm, sorry'd data, set_option, machine path, copied source passage, second plan of the base roadmap, or verified supply cycle was found. The characteristic-prime argument is separate from prime-to-p bijectivity. The conditional source instances and the additional native proof routes remain distinguishable.

The headline targets are existence of height calibrations (2.7, 2.24), the arithmetic package (3.9, 3.12), and the depth package, including arbitrary admissible slack (4.13, 4.21, 4.25). The native pins supply several ingredients, but not these assembled family/frame/calibration/depth interfaces. No Suggested.lean is present at this design stage. Elaboration, the binder probe and the one-tactic probe: **not available (this lane does not elaborate)**. There is consequently no claim of a passing Lean acceptance file and no hypothetical padding finding. The later acceptance file must be assessed on its actual declarations.

The following table records the computed adversarial tests for all sampled sections, the headlines, the changed material and R01. Small models test identities, signs and hypotheses; they are not substitutes for the geometric existence arguments. Groups written as zero have one element.

| Statement | Instances tried | Values computed on the two sides | Result; change |
|---|---|---|---|
| Conventions; fibre sign | p=2, α³=α+1 in F₈; fibre of 0 → Z[0] | φ(α)=α⁴=α²+α and φ(α)²=α; δ(1)=−1, opposite boundary gives +1 | Distinguishes both conventions; no change. |
| 1.1 near zero | Zero point; nonzero constant P of a constant elliptic family | Specializations 0 and P≠0 | First qualifies, second fails; no change. |
| 1.2 low degrees | GM with unit conditions, cT² over F₃ | loc(cT²)=(2,−2); kernel of Z → Z², i↦(i,−i), is 0; cokernel Z; global kernel F₃×; Pic(Gm)=0 | Gives the stated sequence and H¹=Z; no change. |
| 1.3 maps and boundary | Split extension; inclusion of order-zero units into Laurent units | Split δ=0=endPair of a global lift; latter inclusion has cokernel Z rather than 0 | Exactness matters. The nonzero sign test is in the assembler row. |
| 1.4 tensor and Frobenius | Constant α∈F₄; coefficients generating F_(p^(2^i)) for unbounded i | First has period 2; second has no finite period and is absent from L_p ⊗ k_p | Periodic subfield differs from the full Laurent field; no change. |
| 1.4, 1.23 goodness | Spec F_q, constant Z; constant Z/2 | For Z: étale H⁰=Z,H¹=0,H²=Q/Z; Weil H⁰=Z,H¹=Z,H²=0; comparison fibre H²=Q. For Z/2 both H⁰ and H¹ are Z/2 on each side | Mod-n goodness is weaker than integral quasi-isomorphism. |
| 1.5 coinvariants and Lang | F₄, α²=α+1, x=α,z=α²; X=M=Z, φ=id | φ(z)x=α·α=α²=z; on Z, Lang=0, coinvariants Z, multiplication by 2 misses 1 | Hypotheses distinguish the failure. |
| 1.5 polynomial and unit boundaries | a=b=0; nonzero a and b=0; all Laurent units | First equation has only root 0; second has a nonzero root of X^(q−1)=a; order of z/φⁿ(z) is 0, so u cannot occur | a≠0 and order zero are necessary; no change. |
| 1.26 family data | Constant elliptic curve with O(0); same tuple with P=0 | Degree O(0)=1, polarization degree 1; zero class induces the zero map to Pic⁰, not an isomorphism | Duality distinguishes the wrong tuple. Generic arrows are uniquely fixed by the cartesian squares. |
| 1.26 zero family, R01 | A=D=0, p=3 | A(T)=D(T)=A_η(K)=D_η(K)=0, but G_E(T)=F₃××Z; T≠1; strip contains 1+u≠1 | Claimed vanishing of every Layer 2 group fails; R01. |
| 2.6 rational points | E:y²=x³−x over F₃(T) | E(F₃)={O,(0,0),(1,0),(2,0)}, order 4; E(F₃(T)) and torus sections also order 4, since maps P¹→E are constant | Both bijections agree. For GM, T+1∈K× is not a torus unit. |
| 2.7, 2.24 calibration | Zero or constant family; global frame T² | Orders 2 and −2, sum 0=height; using the same end orientation gives 4≠0; Frobenius leaves both orders fixed | Toric normalization, addition and descent agree. |
| 2.8 band and local lift | Z→Z²→Z, t(a,b)=a+2b, y=(3,4) | t(y)=11; y−(11,0)=(-8,4), strip Z(-2,1) surjects onto Z. With v=2id and t=2a+b, strip projects to 2Z and misses 1 | Surjectivity of v is necessary. |
| 3.9 package | Zero frame and groups; alleged height 1/2 | Every map 0→0 is exact, character group 0 and z=0; no z∈Z equals 1/2∈Q | Tests integrality and the degenerate package. |
| 3.10 and localization addition | Constant E/F₃, U=Gm, pushout of z²=T along μ₂≅⟨(0,0)⟩→E | ord₀(T)=1, ord∞(T)=−1, odd; local classes at the omitted ends are nonzero of order 2. Classes arising from (E/μ₂)(O_v) are unramified | Full image L_U is larger than Sha; repaired domain restriction excludes this class. |
| 3.11 assembler | Local order z=1, n=3 | Compact boundary trace −1/3=2/3 in Q/Z; assembled pairing via −d is +1/3 | Negation is necessary; preserves surjectivity and divisible kernel. |
| 3.12 arithmetic instance | Local tuple (T,1); global T with its two embeddings | Orders (1,0) give trace 1/n; orders (1,−1) give trace 0; a difference gives 2/4=1/2 on the global tuple | Calibration and the signed assembler agree. |
| 4.13 depth package | Constant E/F₃, d=1, Lie=O; zero family | χ=1, volume=3(4/3)²=16/3; j=1,2,4 give 16,144,11664; zero family gives volume 1 and order 1 | Eventual qualifier retained. At j=0 natural subtraction gives exponent 0 and noninteger 16/3, so Good cannot be asserted there. |
| 4.14 indices and slack | GM/F₃, level 2; additive grid e=u⁻¹, gap 1 | Unit index 6=(2/3)·9. At j=4 cell=lattice=u⁵; at j=2 cell=u², lattice=u³, indices 9≠27 | 3c<j excludes the false small-depth identification. |
| 4.15(a) cut count | d=2:Z→Z, P=0,Q=Z/2 | ker r=Z maps bijectively to ker s=2Z; A'=0,D'=Z/2; 1·2=2·1 | Correct orientation of the formula. |
| 4.15(b) geometric cut | P¹_κ, O, two affine charts, P=κ,Q=0 | H⁰=κ,H¹=0,χ=1; q·1=q. Taking P=0 would give q=1 and fails injectivity on the discarded tail | Finiteness/vanishing have providers; no change. |
| 4.16 Lie Euler count | Same rank-one constant Lie bundle, p=3,j=2 | 3^χ·3^((2j−1)d)=3·27=81; #Q₀#Q∞=9·9=81 | Exponent and Euler factor agree. |
| 4.17 volume | Constant E/F₃, j=2 and 4 | Local indices 12 and 108; total 144 and 11664; (16/3)·3³=144 and (16/3)·3⁷=11664 | Same normalization as 4.13 and 4.16. |
| 4.18 soundness and bijectivity | Formal GM in characteristic 2 | (1+u)²=1+u² misses the linear term; [3] acts as 1 on the first congruence quotient | Prime-to-p restriction needed for bijectivity; the p-primary killing statement remains separate. |
| 4.19 near zero and torsion-free kernel | Constant nonzero torsion P and zero | Reduction P≠0 excludes P from positive depth; reduction of 0 is 0; constant-family localization kernel is 0 | Finite torsion can be excluded uniformly as the route requires. |
| 4.20 killing and room | Order 8, p=2,N₁=3,r=3; order 4, p=3,N₁=12,r=5 | 24 kills order 8, 4 does not; 2916 kills order 4, v₂(12)=2. C=c=1,N₁=4,m=10000,r=96 gives r+N₁=100=√m and 100000001≤2^96 | Both prime cases and inequality directions hold. |
| 4.21 instance | Zero family; constant E/F₃ at j=2 | Quotient orders 1 and 144; zero family's localization kernel and killed subgroup are 0 | Finite generation belongs to eventual goodness, not to kills. |
| 4.25 admissible slack | Constant E/F₃, j=4, γ=0 or 1 | Both satisfy 3γ<4; both local indices 108 and total 11664 | No change of volume on an admissible tail. |

For the defining data, the wrong variants tested above include full rather than periodic Laurent series, arithmetic rather than geometric Frobenius, the opposite fibre sign, zero instead of the Poincaré duality, multiplication by 2 instead of a surjective toric valuation, and a cell identified with a congruence level before its admissible range. The smooth-group convention is separated and of finite type (packages/AbelianDualityAndLifting/design/README.md, lines 57–60); thus 4.14 does not admit an infinite discrete smooth group as a counterexample. Positive depths and finite quotient hypotheses prevent the junk values of natural subtraction, Nat.card and finrank from entering the index and Euler calculations. A field with q=1 is excluded by the field hypotheses.

All fifteen seeded source checks were made against readable text. Formal declarations have names and enclosing binders rather than printed pages or theorem numbers. The following paths are relative to OAI26lib's lean/OAI/AlgebraicGeometry/FunctionFieldBSD at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. Line numbers identify the numbered extraction for this report only.

| Sample | Source opened | Hypotheses and support |
|---|---|---|
| 1.1 | Heights/NearZero.lean, NearZero, lines 19–28 | Both ends; geometric local-condition points; integral extension in the marked Néron model and zero specialization. |
| 1.3 | SelmerComplexes/ConditionMap.lean, Preserves, Exact, boundary, cup_boundary, lines 41–43, 114–177 | Exact pocket and local rows; negative boundary; good frames and nonzero modulus for the cup identity. |
| 1.4 | LaurentSeries/Tensor.lean, pushout_G, finite_coeff_L, pushout_L, lines 84–135; SelmerComplexes/Setup.lean, lines 20–50; Compact.lean, compact_good, lines 27–35; EtaleCohomology/HS.lean, lines 39–79 | Prime p; finite coefficient field for periodic series; qcqs finite-field setup; either Frobenius direction; compact goodness given HS. HS is a class here, not a proved theorem in its definition file. |
| 1.5 | SelmerComplexes/Periodic.lean, coinv, lines 23–30 and proof; UnitLang.lean, artin, solve, unit_lang, lines 23–62, 113–122; UnitSound.lean, units_sound, lines 104–132 | Injectivity and exact returning image; Lang for every positive iterate; q>1, a≠0, nonzero iterate and order-zero units. |
| 1.26 | DualAbelianFamily.lean, Family and aη, dη, aη_comp, dη_comp, Pη, isDual, lines 22–49 | Actual dual pair, two marked models and cartesian arrows. The source supplies the definition and generic-arrow conclusions, not the false zero-family Check. |
| 2.6 | Heights/Rat.lean, mappingA, mappingD, secA, secD, ratA, ratD, lines 21–48; Heights/Mapping.lean | Mapping property and cartesian identifications on both sides of the family. |
| 2.8 | SelmerComplexes/Calibration.lean, Band, strip, lower, ses, exact, local_lifts, lines 26–84, 98–143 | Surjective integer valuation, additivity over the subgroup, and both arithmetic and geometric bands. |
| 2.24 | Heights/CalibrationSpec.lean, lines 24–48; CalibrationProof.lean, locVal, toric, adds, frob, height, calibrate and instance, lines 105–206 | The source instance assumes identity models and rigidity. The additional native existence route is explicitly T2 and uses the resolved height/model suppliers below; it is not falsely attributed as an assumption-free source theorem. |
| 3.10 | SelmerComplexes/Sha.lean, mem_endKer, Condition.sha, lines 23–61 | Identification through the two completed fields and the windows clause of ShaOpen; unconditional native version is separate. |
| 3.11 | SelmerComplexes/Assembler.lean, post, Low.tf, Low.assemble, Condition.assemble, lines 23–100 | Goodness, high vanishing, torsion-free kernel, three bijections and the negative pairing; one integer before every modulus. |
| 3.12 | SelmerComplexes/Proof.lean, instance, lines 38–58; Assembly/BirchSwinnertonDyer.lean, Sel.Arithmetic.functionBSD, lines 323–330 | HeightCalibration, ShaOpen, HS, RigidTheory and Flat.Theory are explicit inputs of the instance, with assembly terms named separately. |
| 4.16 | SelmerFiltrations/Euler.lean, lie_euler, lines 94–108 and preceding construction | Finite basis, j>0, both slack inequalities and finite tangent quotients. The count uses the window of 2j−1 coefficients. |
| 4.19 | SelmerFiltrations/Global.lean, deep_near, eventual_deep_loc, deep_torsFree, lines 26–74 | Positive admissible tail, finite basis and finite generation for the torsion-free conclusion. |
| 4.20 | SelmerFiltrations/SelmerFiltrations.lean, room, kill, killed_end, lines 22–83 | C>0, prime ℓ with ℓ=p allowed, eventual m, and the Néron input. No finite-generation hypothesis in this clause. |
| 4.21 | Same file, instPackageOfNeron, lines 88–96; assembly Depth.Package.functionBSD, lines 402–405 | Conditional source instance retained. Native removal of that class uses only the unconditional DVR-points clause of the supplied model. |

Further source/wording comparisons were made for 1.23, 2.7, 3.9, 4.13, 4.14 and 4.15. In particular Package.pairing has ∃z followed by ∀n, and Depth.Package separates its finite-generation hypothesis from kills. The source assembly's HeightCalibration.functionBSD, lines 317–321, was also read. Source proofs were inspected as text, not compiled.

MilneADT I, Proposition 3.8, printed pp. 46–47 (lines 1767–1788), supplies the finite-residue-field component calculation using Lang and henselian lifting. II, Lemma 5.5 and (5.5.1), pp. 201–202 (lines 7365–7392), separate the open-curve image from its outside-U kernel and compare henselian fields with completions. III, Proposition 9.2 and proof, pp. 295–296 (lines 10583–10625), give the full-curve connected-model sequence. The proposed general open-curve addition states its component-sequence derivation; it does not claim that Milne literally states its entire open-curve form.

OAI26TCD, Definition 13.5 on printed p. 64, Definition 13.6 and Lemma 13.7 with proof on pp. 65–67, and §§13.3–13.4.1 on pp. 67–70 were compared with the provenance section. The arithmetic-Frobenius Weil complex, integral degree pairing and formal-torsor deformation argument are distinct from this roadmap's mod-n frame and two-ended depth constructions. These are comparison citations, not alternate suppliers of an unstated native interface.

The library pins are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following declarations were opened at those pins. Paths in this table are relative to the library repositories.

| Declaration | File and line | What it supplies, and what it does not |
|---|---|---|
| PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq | TauCeti/RingTheory/PowerSeries/Matrix/Frobenius.lean:128 | Algebraically closed characteristic-p matrix Lang, nonzero iterate and invertible matrix. The unit case is its 1×1 specialization. |
| TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact | TauCeti/AlgebraicGeometry/Cohomology/MayerVietoris.lean:124 | Native sheaf-module exact sequence, used rather than rebuilt. |
| AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen | Same file:197 | Quasi-coherent module, two affine opens, affine intersection and cover; vanishing in degrees ≥2. |
| AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine | TauCeti/AlgebraicGeometry/Cohomology/Affine.lean:252; variable block:80 | Affine vanishing with quasi-coherence genuinely in scope. |
| TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology | TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73 | Native Zariski sheaf cohomology; no Selmer frame or height data. |
| AlgebraicGeometry.Scheme.Modules.eulerCharBelow | TauCeti/AlgebraicGeometry/Cohomology/EulerCharacteristic.lean:114 | Truncated alternating finrank; no finiteness built into this definition. The cut supplies finiteness here. |
| CategoryTheory.Sheaf.H | Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60 | Ext-defined cohomology, with sheafification/Ext universe instances. |
| AlgebraicGeometry.Scheme.smallEtaleTopology | Mathlib/AlgebraicGeometry/Sites/Etale.lean:51 | Small étale site; no qcqs assumption built into its definition. |
| CategoryTheory.GrothendieckTopology.MayerVietorisSquare.sequence_exact; Opens.mayerVietorisSquare | Mathlib/CategoryTheory/Sites/SheafCohomology/MayerVietoris.lean:138; Mathlib/Topology/Sheaves/MayerVietoris.lean:58 | General exactness and the opens square underlying Tau Ceti's adapter. |
| IsAlgClosed.exists_root; IsAlgClosed.exists_pow_nat_eq | Mathlib/FieldTheory/IsAlgClosed/Basic.lean:78, 81 | Nonconstant polynomial and positive power, respectively. |
| AddSubgroup.index | Mathlib/GroupTheory/Index.lean:56, generated additive declaration | Nat.card of a quotient, with value 0 for infinite index; 4.14 proves a finite nonzero index. |
| AddCommGroup.primaryComponent | Mathlib/GroupTheory/Torsion.lean:450, generated additive declaration | Elements killed by some p-power; primality is supplied in the application. |
| CategoryTheory.ShortComplex.SnakeInput | Mathlib/Algebra/Homology/ShortComplex/SnakeLemma.lean:63 | Kernel/cokernel diagram in an abelian category; not the new finite-cut count. |
| LaurentPolynomial; LaurentSeries; PowerSeries | Mathlib/Algebra/Polynomial/Laurent.lean:87; Mathlib/RingTheory/LaurentSeries.lean:100; Mathlib/RingTheory/PowerSeries/Basic.lean:56 | AddMonoidAlgebra on Z; Hahn series on Z; one-variable multivariate power series. Periodicity is extra data. |
| AlgebraicClosure; AddCircle | Mathlib/FieldTheory/IsAlgClosed/AlgebraicClosure.lean:127; Mathlib/Topology/Instances/AddCircle/Defs.lean:189 | Algebraic closure and quotient by integer multiples of the specified period; period 1 over Q gives Q/Z. |

The ownership search used objects (conditions, calibration, connected localization, finite cuts) as well as names across the pins, board designs, main and open roadmap heads. Matrix Lang and scheme Mayer–Vietoris are cited as existing inputs. The number-field Selmer and localization theories have different bases; the proposed connected-model component kernel is stronger than the open abelian-scheme case already in DivisorClassesOnSurfacesOverFiniteFieldsPartIII.

The closest scopes read were DivisorClassesOnSurfacesOverFiniteFieldsPartIII (pull request 8864, README scope at line 917), PartII (8589, line 711), DivisorClassesOnSurfacesOverFiniteFields (8015, line 1964), TwistedBundlesAndHermitianPencilsPartIV (8224, line 1805), PartV (8268, line 1308), TateShafarevichFiniteness on main (line 321), and RelativeJacobiansAndIntegralCurveModels on main (line 985). The first three own the sheaf/Sha interfaces, Picard comparisons and overarching BSD results respectively. The twisted-bundle parts concern gerbes, jets and compression, with different uses of “frame”. TateShafarevichFiniteness concerns number-field period/Selmer bounds. RelativeJacobiansAndIntegralCurveModels applies the same native Mayer–Vietoris sequence and builds integral models, not these finite-cut or local-condition packages. No second copy, dropped cited id or conflicting revision of this roadmap was found.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, TwistedBundlesAndHermitianPencilsPartV, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartIV, TateShafarevichFiniteness, RelativeJacobiansAndIntegralCurveModels; Sha/window cohomology belongs to PartIII, Picard/tangent comparisons to PartII, the global BSD predicate/result to DivisorClassesOnSurfacesOverFiniteFields, and scheme Mayer–Vietoris to Tau Ceti. None also owns this design's calibration, arithmetic or depth package.

Supplier citations were resolved against the available texts, including the board designs unavailable in the earlier review. Main below means the content checkout; board paths are packages/<name>/design/README.md. Five board designs were read at board main 6a0b444a5907: FunctionFieldLeadingTerms, CrystalsAndSyntomicWindowsPartVI, AbelianDualityOnTori, AbelianDualityOnToriPartII and NeronModelsAndHeightsPartII. CrystalsAndSyntomicWindowsPartVII was read at its board pull request 48210, head 597bf357a7ba25e9fcb79338610777c0377b0cd6. A readable board design is not a claim that its implementation has merged into Tau Ceti.

| Supplier and sections opened | Evidence and supported use |
|---|---|
| FunctionFieldLeadingTerms §§5.17–5.18 | Board README lines 1171–1240: fibre/shift/product goodness, wide map, sound-condition goodness and wide isomorphism in degrees ≥2. |
| CrystalsAndSyntomicWindows §§1.1, 2.3(g) | Board README lines 111 onward, 2.3: periodic coefficients and tangent bases; the inverse-Frobenius witness agrees. |
| CrystalsAndSyntomicWindowsPartVI §§0.8, 1.1 | Board README lines 156–215, 296–499: signed fibres, goodness, cup, pockets and conditions. The negative boundary and sign-free naturality of cup are compatible. |
| CrystalsAndSyntomicWindowsPartVII §§1.1, 2.2, 2.3, 3.9 | Board README lines 160–345, 380–649, 1077–1105: complete local fields, family tuple, grids, two gaps, congruence matching, smooth lifting, finite projective tangent modules, complete disks, Frobenius descent, Lang, arbitrary admissible slacks. Its family tuple agrees with 1.26. |
| AbelianDualityOnTori §§1.5, 2.6, 2.8, 2.14, 3.9 | Board README lines 344, 457, 575, 621, 666: orders and Pic=0, Splits, extension/pocket sequences, top class, calibrated trace and duality. Trace reads the sum of the two orders. |
| AbelianDualityOnToriPartII §§3.9, 3.12(b) | Board README lines 883–928, 1002–1032: conditional source duality instance and discharge given Top and RE; 3.12(b) of this design names both providers. |
| AbelianDualityAndLifting §§1.1, 3.6 | Board README lines 57–68, 130 onward, 668–726: finite-type groups, dual pairs, tangent modules, realization of biadditive classes and row extensions, including the lifting criterion. |
| NeronModelsAndHeights §§1.1, 2.2, 2.3, 3.4 | Board README lines 131, 326–405, 563 onward, 676–745: line and ends, cartesian models, unconditional DVR-points clause, identity-component clauses and Lie/volume normalization. Quasi-projectivity is not silently discharged by 4.21. |
| NeronModelsAndHeightsPartII §3.3 and Addition (5) | Board README lines 579–635, 1051–1077: IsHeight and rigidified Poincaré rows, including a row at arbitrary y on the other generic fibre; absolute/logarithmic normalization agrees with this design. |
| DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.1, 1.2, 2.3 | Open pull request 8864, head f01f9a3, TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md lines 117, 166, 345–385: finite point sets, sheaves, Sha and the outside-window kernel. |
| Its GaloisActionOnEtaleCohomology addition §2.7 | Same head, supplier README lines 295–339: qcqs finite-field Frobenius fibre for torsion coefficients and derived reduction modulo m; used by 1.23. |
| Its SchemeAndStackFoundations additions §§2.27–2.28 | Same head, supplier README lines 6746–6806: henselian inverse-image cohomology, and torsion above the non-torsion locus. The inverse image is not confused with the sheaf of residue-field points. |
| Its NeronModelsAndSemistableAbelianVarieties addition §6.16 | Same head, supplier README lines 4134–4177: general Dedekind localization including the open curve. It does not already give the connected-component kernel planned here. |
| RankGapsOnThickCrosses, Godement addition | Pull request 7685, SchemeAndStackFoundations README lines 6897–6972: small-étale resolution, acyclicity and strict functoriality. Both it and pull request 8864 add an id 2.27 to that supplier; the second to merge renumbers its addition and citations. This design cites their distinct titles. |
| NeronModelsAndSemistableAbelianVarieties §§1.8, 1.10, 2.1, 6.4b | Main README lines 389, 532, 616, 3559: abelian mapping property, étale restriction, global identity components and number-ring component localization. |
| SchemeAndStackFoundations §§0.14, 1.15, 2.6, 2.15 | Main README lines 1445–1482, 3473, 4982, 5666: henselian lifting, torsor representability, affine vanishing, fields and étale descent. |
| ReductiveGroupsPartII §RG2.3.7 | Main README lines 4871–4915: Lang and compatible geometric points of pro-algebraic groups, exactly the repaired inverse-limit interpretation. |
| AbelianSchemesAndArithmeticModuli §A0.3(1); PartII §F5.1 | Main README lines 284–295 and 2844–2857: universal functions/rigidity and abelian Lang adapter. |
| ResolutionInPositiveCharacteristic §8.1 | Pull request 7690, README lines 628–643: R₀ is a named statement implied by R, not an unconditional theorem. It is mentioned as a source assembly input here. |

The comparison-only references were read separately: SelmerIwasawaCohomology §2.21, ArithmeticGaloisDuality §D7.7, GrossZagierAndArithmeticHeights §1.1, HeightsRationalPointsAndObstructions §§0.10 and 1.11. None replaces a function-field supplier. The homonym comparison with CrystalsAndSyntomicWindowsPartIV §3.4 concerns crystal-model packages, and PartIII's scope concerns jets/tiny points. TransferToTheTorus Layer 1 is now an ownership statement; 1.26 supplies the actual prerequisite.

Both planned additions have owners. The connected localization entry is general over a dense open of an arbitrary smooth projective geometrically connected finite-field curve, belongs to the existing Néron Layer 6, and is listed with its statement and route. The family entry is stated as 1.26 here and names its eventual general owner. Neither is required to be written into a supplier during design. Existing abelian-scheme localization and Néron mapping-property statements are cited, not scheduled again as new general theory.

Downstream use: height calibrations, 6 clauses: family/Poincaré row → 1.26 and AbelianDualityAndLifting §3.6; IsHeight → NeronModelsAndHeightsPartII §3.3; near-zero condition → 1.1; valuation/add/toric/Frobenius laws → 2.7 and 2.24; local-order sum → 2.24 and the supplier's Addition (5); global lift of a row → 2.24 using AbelianDualityOnTori §1.5.

Downstream use: arithmetic package, 8 clauses: family and rational points → 1.26, 2.6; height/finite generation/condition hypotheses → 3.9(b); goodness → 1.23 and FunctionFieldLeadingTerms §5.18; vanishing and torsion-free H⁰ → 3.11 with AbelianDualityOnTori §3.9; exact sequence → 1.2; Sha identification → 3.10 and DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3; onto characters/divisible kernel → AbelianDualityOnToriPartII §3.12 with Top and RE as named in 3.12(b); one integer for every n → 2.8, 1.3(c), 3.11 and 3.12.

Downstream use: depth package, 7 clauses: family/basis/deep condition → 1.26 and CrystalsAndSyntomicWindowsPartVII §1.1; eventual finite-generation hypothesis → 4.13(b), 4.19; sound/near-zero → 4.18–4.19; torsion-free kernel → 4.19; finite quotient and exact volume → 4.14–4.17; geometric prime-to-p bijectivity → 4.18; every-prime quadratic-depth killing and arbitrary admissible slack → 4.20–4.21, 4.25. No clause here requires resolving the source's separate resolution hypothesis.

The dependency check returned:

~~~text
candidate: FunctionFieldLeadingTermsPartII is not in the merge order yet; checked as if placed after CrystalsAndSyntomicWindows (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1076 edges, 0 problem(s)
~~~

There was no UPWARD or CYCLE line. The section check returned 76 UNRESOLVED lines, all with reason “no roadmap has that name”, and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Its final lines were:

~~~text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 76 finding(s) against ef03e9becf27 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
~~~

The table below transcribes that output compactly. Each entry expands to “UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:<line>: <name> §<id>: no roadmap has that name”. The table uses CS=CrystalsAndSyntomicWindows, CSVI/CSVII=its PartVI/PartVII, FF=FunctionFieldLeadingTerms, AD=AbelianDualityAndLifting, AT=AbelianDualityOnTori, ATII=its PartII, NH=NeronModelsAndHeights, NHII=its PartII.

| Line | Reported citations |
|---|---|
| 172 | CSVI 1.1; NH 1.1 |
| 173 | CSVII 1.1 |
| 216 | CSVI 0.8; CSVI 1.1 |
| 218 | FF 5.18 |
| 268 | CSVI 1.1; FF 5.17; FF 5.18 |
| 310 | CS 1.1; CSVI 1.1 |
| 311 | FF 5.17 |
| 360 | CSVI 1.1; CSVII 2.3 |
| 361 | AT 1.5 |
| 396 | CSVI 0.8; CSVI 1.1 |
| 398 | FF 5.17 |
| 446 | AD 1.1; NH 1.1; NH 2.2 |
| 515 | NH 2.2 |
| 568 | AD 3.6; AT 1.5; AT 3.9 |
| 569 | NH 2.3; NHII 3.3 |
| 613 | AT 1.5; AT 2.8 |
| 614 | CSVI 1.1 |
| 654 | NH 2.2; NH 2.3; NHII 3.3 |
| 656 | AD 3.6 |
| 657 | AT 1.5; AT 3.9; CSVII 1.1 |
| 710 | AT 2.6; CSVI 1.1 |
| 711 | NHII 3.3 |
| 748 | CSVII 1.1; NH 1.1 |
| 777 | AT 2.6; FF 5.18 |
| 823 | FF 5.18 |
| 824 | AD 3.6; AT 2.14 |
| 825 | AT 3.9; ATII 3.12 |
| 902 | CSVI 1.1; CSVII 1.1 |
| 903 | CS 2.3; NH 3.4 |
| 958 | CSVII 1.1 |
| 959 | AD 1.1; CSVII 2.2 |
| 1003 | NH 3.4 |
| 1055 | AD 1.1; CSVII 1.1; CSVII 2.2 |
| 1056 | CS 2.3; NH 3.4 |
| 1084 | NH 2.2; NH 3.4 |
| 1085 | CSVII 1.1 |
| 1109 | CSVI 1.1; CSVII 1.1 |
| 1110 | CSVII 2.3 |
| 1133 | CSVII 1.1; CSVII 2.2; CSVII 2.3 |
| 1159 | CSVII 2.2 |
| 1188 | NH 2.2 |
| 1208 | CSVII 1.1; CSVII 2.3; CSVII 3.9 |

These are resolver-availability messages for nine board designs whose relevant text was opened above, not evidence that the cited constructions have no owner. The checker cannot certify their complete transitive implementation order. The new 1.26 has no upward TransferToTheTorus prerequisite; its two suppliers provide precisely the data it uses.

Filed text: 22 sections compared; departures: none.

The section-by-section comparison is to the filed text of board issue 45411. Numbering follows the actual supplier texts: for example the filed Part I §§17–18 are FunctionFieldLeadingTerms §§5.17–5.18; DIV-III's sheaf and windows clauses are now §§1.2 and 2.3; the filed resolution §3 is ResolutionInPositiveCharacteristic §8.1. These follow the same content, not different substitute roadmaps.

| Filed section | Design location | Fidelity |
|---|---|---|
| §1 | 1.1 | Reworded; zero-specialization predicate retained. |
| §2 | 1.2 | Reworded; full sequence and boundary retained. |
| §3 | 1.3(a)–(c) | Reworded; exactness and signed cup identity retained. |
| §4 | 1.4 | Reworded; tensor identifications and conditional HS use retained beside 1.23. |
| §5 | 1.5 | Reworded; coinvariants, Lang and soundness retained; compatible geometric points clarified. |
| §6 | 2.6 | Reworded; both rational-point bijections retained. |
| §7 | 2.7 | Reworded; all calibration laws, two class clauses and conditional source instance retained beside 2.24. |
| §8 | 2.8 | Reworded; bands, strips, exactness and local lifts retained. |
| §9 | 3.9 | Reworded; package and class retain quantifier order and integrality. |
| §10 | 3.10 and planned Néron Layer 6 addition | Reworded; conditional Sha comparison and open-curve local conditions retained; the corrected plan synopsis matches the filed restriction. |
| §11 | 3.11 | Reworded; arbitrary transport bijections and negative dual retained. |
| §12 | 3.12(a) | Reworded; five class inputs and closed-term status retained beside the additional (b). |
| §13 | 4.13 | Reworded; eventual and kills clauses separate; natural subtraction retained. |
| §14 | 4.14 | Reworded; four index clauses and strict slack bound retained. |
| §15 | 4.15 | Reworded; finite cut and geometric count retained; native Mayer–Vietoris/affine vanishing cited. |
| §16 | 4.16 | Reworded; j>0, slack bounds and finite quotient assumptions retained. |
| §17 | 4.17 | Reworded; three volume clauses and source class input retained. |
| §18 | 4.18 | Reworded; soundness and prime-to-p bijectivity retain distinct hypotheses. |
| §19 | 4.19 | Reworded; near-zero and eventual torsion-free statements retained. |
| §20 | 4.20 | Reworded; every prime, C>0, eventual m and square-root exponent retained. |
| §21 | 4.21(a) | Reworded; conditional source package and assembly status retained beside (b). |
| §22 | Provenance | Moved; all five manuscript comparisons retained with printed page/declaration locators. |

Beyond the filed text: 1.23, 2.24, 3.10(b), 3.12(b), 4.21(b), 4.25, the explicit family section 1.26, additional negative controls and library comparisons. These supplement the filed conditional statements rather than replacing them. R01 concerns an added Check. The filed end goal and the PartIII → PartIV → transfer chain are carried in the Summary.

Source independence: 23 passages compared with 3 sources (15 sampled sections, six further sections, provenance and the localization addition); no copied prose or reused table/figure found. Largest share OAI26lib: 23 of 25 target/provenance/addition attribution blocks, excluding bibliography and supplier references. Its module organization/imports were compared: independent grouping, with Heights split across Layers 1–2 and SelmerComplexes across Layers 1–3. Dependencies 2.8→1.3/1.5 and 3.12→2.8/2.24 force the arithmetic order; Layer 4 is a separate depth argument, not a transcription of a source chapter sequence.

The formal source has modules rather than a conventional book contents page. Its named statements and imports were readable. The cited authors are OpenAI and J. S. Milne; no matching author identity was established with the board contributor. The headline source is the OpenAI formal collection, not a refereed article: the maintainers' explicit exception applies to those opened declarations. Milne's second edition is the classical background, not evidence that the new package definitions themselves have been refereed. No Lean declaration was copied into a deliverable.

Research link: The arithmetic and depth packages serve function-field Birch–Swinnerton-Dyer and the Tate conjecture for divisors through the chain stated in the README. OpenAI (2026), OAI26TCD §13, connects heights, cohomology and formal-group calculations to that leading term; Milne (2006), Arithmetic Duality Theorems III §9, supplies the classical localization background.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these packages. The field is arithmetic geometry. Source declarations and assembly terms were opened; the README and OAI26TCD §13 identify the BSD/Tate use. Native cohomology and matrix Lang supply lower rungs. No additional unsupported central notion was found.

## Not verifiable

- Lean elaboration and compilation of the external formal development were not performed: **not available (this lane does not elaborate)**. The source status is checked by reading declarations and their terms, not by executing them.
- The automatic dependency result does not certify a merged implementation or the transitive order of the board-only suppliers. Their cited mathematical statements were readable and checked; the section checker does not index them as content roadmaps.
- Automatic checks set aside as false positives: the 76 exact “no roadmap has that name” messages transcribed above, as claims that the cited mathematical sections are absent. The board paths and heads resolving them are listed above. This does not set aside a mathematical failure, an UPWARD edge or a cycle.
- No sampled source text was unavailable, and no new missing-reference request was needed. No unverified locator was marked by the design. All three cited works already have manifest entries.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "106b0f4e5343955056c7621063fef84274a09b1b", "job": "REV-DESIGN-FunctionFieldLeadingTermsPartII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
