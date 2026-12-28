<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48502#issuecomment-8148688133 -->
Review (codex) of ca8034c

Verdict: needs_changes

**Source independence:** 22 passages compared with 3 sources, including the 15 sampled targets, five additional sections, the localization addition and the manuscript comparison; no copied prose, table or list of examples identified. OAI26lib has the largest share: 23 of 25 explicitly keyed source groups in the README before References plus the addition's one source paragraph (bibliography entries excluded). Its formal module/import organization, rather than a narrative table of contents, was compared: the README splits SelmerComplexes between Layers 1 and 3 and inserts the height construction needed by §3.12; Layer 4 combines local indices with the independent cut/Euler argument. The needed order is witnessed by §2.8→§1.3, §3.12→§2.8/§2.24 and §4.17→§4.14/§4.16. The manuscript's contents (§§2–7 rank theory, §§8–12 geometry, §§13–14 BSD) do not match this four-layer arrangement. No source-order finding.

**Research link:** OpenAI (2026), OAI26TCD §13 and OAI26lib's BirchSwinnertonDyer assembly, use these arithmetic packages, height comparisons and local depth calculations in the function-field BSD/Sha argument. Milne (2006), Arithmetic Duality Theorems III.9, supplies the established connected-Néron cohomology background. This connection was read in the sources and matches the README's stated end goal.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's non-refereed publication status, authorship and fit. The named headline classes and central notions were found there. The field is arithmetic geometry; the BSD connection is explicit in the assembly and §13 of OAI26TCD. Native schemes, Néron models, cohomology and power-series Lang results provide the library connection.

1. **F01** (P1) The height and depth routes rely on supplier sections missing from the reviewed supplier heads.

   The implementer cannot discharge the extension-of-Poincaré-class step or the general congruence-filtration step from the stated contracts. In packages/FunctionFieldLeadingTermsPartII/README.md, lines 614–616 and 635–639, §2.24 invokes HeightsRationalPointsAndObstructions §1.20(a),(e); line 939 invokes NeronModelsAndSemistableAbelianVarieties §2.11 for §4.14. The supplier list repeats both assertions at lines 1459–1462 and 1509–1511. At main 3114d0804d68, TauCetiRoadmap/HeightsRationalPointsAndObstructions/README.md ends Layer 1 with §1.19, line 920, followed by Examples, line 929. TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md ends its numbered Layer 2 units at §2.9, line 898. Neither named section is there. The reviewed HeightsRationalPointsAndObstructions revision in pull request 6810 also has no §1.20; the available Néron additions in pull requests 8864 and 9780 supply localization and the Lie bundle, respectively, not §2.11.

   The package attributes these missing additions to NeronModelsAndHeightsPartII and CrystalsAndSyntomicWindowsPartVII, respectively, but neither supplier text or addition is present at the heads supplied for this review. This finding concerns the missing contracts, not a counterexample to the two mathematical results. Resolve the citations to concrete, available earlier supplier sections; if those additions have not been written, supply them in their owners' layers, with their general hypotheses, and update the citations. If this is an omitted-head problem, making those existing additions available and verifying their clauses suffices; do not duplicate them or weaken §2.24 into an extra hypothesis. The repaired contracts should still cover the zero-family height calculation and the smooth multiplicative-group congruence calculation recorded below.

**Summary.** Changes are needed because the height and congruence-filtration routes cite supplier sections absent from the reviewed supplier heads. The seeded source comparisons, numerical and sign checks, and Lean elaboration passed; several other supplier texts were unavailable, so this is not a certification of the entire supply chain. There is one blocking finding, one small correction about competing supplier numbering, and no format notes.

## C01 — Two different additions currently occupy Néron §6.16.

The second to merge must renumber its addition and its citations. packages/FunctionFieldLeadingTermsPartII/additions/nm-connected-neron-localization-open-curve.md, line 1, and additions.json assign §6.16 to connected Néron localization. Pull request 8864, head f01f9a3, adds a different §6.16, “The localization description over a Dedekind scheme of finite type over ℤ”, in TauCetiRoadmap/NeronModelsAndSemistableAbelianVarieties/README.md, line 4133. The latter is an input to the former, not a duplicate statement: it treats the full model, whereas this package identifies the image and component-group kernel for the connected model. Keep both and follow the actual merge order when assigning the second id.

## Questions for the author

Which available earlier heads carry FunctionFieldLeadingTerms, CrystalsAndSyntomicWindows, CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindowsPartVII, AbelianDualityOnTori, AbelianDualityAndLifting, and NeronModelsAndHeightsPartII? Their cited sections could not be opened in the supplied main checkout, open-roadmap heads, or board-package index. In particular, the family definition is now delegated to FunctionFieldLeadingTerms §1.27, rather than stated locally. I have not treated absence from those supplied materials as proof that these roadmaps exist nowhere.

## Verified sound

The review read all 24 numbered README sections, the conventions, provenance, supplier contracts, all three Lean declarations, the metadata and manifest, and the connected-localization addition. There was no previous package review and no maintainer note. Earlier design reports were consulted only to identify recorded corrections, not adopted as evidence of current supplier contents. No second copy of this roadmap on main was found. The authored package files were not edited.

The generality of the new localization statement is appropriate: an arbitrary dense open of a smooth projective geometrically connected finite-field curve, with an arbitrary abelian variety, including bad reduction. The distinction between places in the open and the missing places is retained. No restriction to good primes, computational algorithm, copied source passage, admitted data definition, `set_option`, or machine path was found in the reviewed deliverable text. The topic and `core = true` agree with number theory.

The source comparisons below concern actual declarations and their hypotheses, not just matching names. OAI26lib was read at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. Its paths in the table are relative to lean/OAI/AlgebraicGeometry/FunctionFieldBSD. “Closed term” records what the source contains; the external development was read, not executed.

| sampled target | source opened at its locator | comparison |
|---|---|---|
| 1.1 | Heights/NearZero.lean, `NearZero`, extraction lines 23–28 | Both the base point and its extension to the marked model occur; the reduction is the zero section, not merely an integral point. |
| 1.3 | SelmerComplexes/ConditionMap.lean, `Preserves`, `Exact`, `Exact.ses`, `Exact.boundary`, `Exact.cup_boundary`, lines 41–43, 114–177 | Exactness includes both local rows; boundary has the minus sign; cup comparison uses the three stated goodness hypotheses and nonzero modulus. |
| 1.4 | LaurentSeries/Tensor.lean, `pushout_G`, `finite_coeff`, `pushout_L`, lines 84–135; EtaleCohomology/HS.lean, `Setup`, `Data`, `HS`, lines 39–79 | Finite coefficient fields characterize periodic series. HS is a class in the source, and the README correctly distinguishes that interface from its own §1.23 route. |
| 1.5 | SelmerComplexes/Periodic.lean, `coinv`, lines 23–30; UnitLang.lean, `artin`, `solve`, `unit_lang`; UnitSound.lean, `units_sound`, lines 104–132; Fixed.lean and Units.lean | The Lang hypothesis is present. Nonzero order-zero series, inverse coefficient Frobenius, periodicity and bijectivity for every positive integer agree. |
| 1.23 | EtaleCohomology/HS.lean, `HS`; GaloisActionOnEtaleCohomology, addition §2.7(a) in pull request 8864 | This is expressly a new deduction, not attributed to a source theorem with a closed term. The torsion comparison implies goodness by applying it to the multiplication-by-n fibre. |
| 2.7 | Heights/CalibrationSpec.lean, `Calibration`, `HeightCalibration`, lines 24–48; CalibrationProof.lean, `locVal`, `toric`, `adds`, `frob`, `height`, `calibrate`, `heightCalibration`; CompactSupportDuality/Pic.lean | The valuation is defined on extension points over the geometric local field whose projection lies in the condition. The height equality is a sum of the two orders. The source instance takes identity models and rigidity. The separate native route has R01. |
| 3.9 | SelmerComplexes/Package.lean, `Package`, lines 24–44; Arithmetic.lean, `Arithmetic`, lines 21–27 | All five package clauses, finite generation of dual rational points, soundness, near zero and torsion-free localization kernel are retained. A single integer works for every positive modulus. |
| 3.10 | SelmerComplexes/Sha.lean, `restrict_zero`, `mem_endKer`, `Condition.sha`; TateShafarevich/Spec.lean, `Window.endKer`, `ShaOpen`, lines 33–43; GlobalFunctionFields/LineLocal.lean, `completeEquiv`, `localEquiv`, `localEquiv_generic`, lines 107–124 | The source comparison takes ShaOpen. The independent route uses the subgroup trivial at the missing places. Completion maps match the prescribed two end embeddings. |
| 3.11 | SelmerComplexes/Assembler.lean, `post`, `Low.tf`, `Low.assemble`, `Condition.assemble`, lines 47–100 | The low-degree data are tied to the condition, and the supplied pairing is negated in forming the height-compatible map. No conclusion is smuggled into an arbitrary free predicate. |
| 3.12 | SelmerComplexes/Proof.lean, instance of `Arithmetic`, lines 38–58; Biextensions/Construct.lean, `exists_biext`; Assembly/BirchSwinnertonDyer.lean, `Sel.Arithmetic.functionBSD`, lines 323–330 | Five source class inputs are recorded. The separate unconditional route is explicitly distinguished; its height step remains blocked by R01. |
| 4.13 | SelmerFiltrations/Package.lean, `Good`, `Package`, lines 26–43 | Finite generation belongs to eventual goodness, not to the all-prime killing clause. Natural subtraction in the exponent is preserved. |
| 4.14 | SelmerFiltrations/Index.lean, `finite_cut`, `local_cut`, `level_finite`, `Cost`, `Cost.step`, `Cost.levels`, `Cost.cell`, `cost_base`, lines 20–154; Depth.lean and Grid.lean | Smoothness, finite residue field, positive level, finite rank and the strict depth bound accompany their uses. The comparison of indices is the stated one; the supplier route has R01. |
| 4.15 | SelmerFiltrations/MVCut.lean, `Cut` and `mv_cut`, especially lines 31–42 and 121–155 | Both surjections, the lifting and uniqueness clauses are retained. The cardinality identity and its finite-field cohomological specialization agree. |
| 4.18 | SelmerFiltrations/Sound.lean, `deep_sound`, `deep_geo_bij`, lines 24–90 | Soundness is at sufficient depth; bijectivity of multiplication on the geometric groups is restricted to integers prime to p. |
| 4.21 | SelmerFiltrations/SelmerFiltrations.lean, `instPackageOfNeron`, lines 88–96; Assembly/BirchSwinnertonDyer.lean, `Depth.Package.functionBSD`, lines 402–405 | The source uses its Néron class; the README records that fact and separately uses the unconditional DVR-points clause of NeronModelsAndHeights §2.2(b)(4). |

Additional source checks covered §2.6 against Heights/Rat.lean (`mappingA`, `mappingD`, `secA`, `secD`), §2.8 against SelmerComplexes/Calibration.lean (`Band` and its strip), §4.16 against SelmerFiltrations/Euler.lean (`read_cut`, `lie_euler`, lines 65–108), §4.19 against Global.lean (`deep_near`, `eventual_deep_loc`, `deep_torsFree`, lines 26–74), and §4.20 against SelmerFiltrations.lean (`room`, `kill`, `killed_end`).

The addition's locators were read in MilneADT: I, Proposition 3.8, printed pp. 46–47 (extraction lines 1767–1788); II, Lemma 5.5 and (5.5.1), printed pp. 201–202 (lines 7365–7392); III, Proposition 9.2 and proof, printed pp. 295–296 (lines 10583–10625). The full-curve proposition and the good-reduction-open lemma are not passed off as the entire arbitrary-open statement. The addition supplies the intervening component-sheaf argument and identifies the extra local restriction needed for Sha. The manuscript comparison was checked against OAI26TCD §13.1, Definitions 13.3, 13.5, 13.6, Lemma 13.7 and its proof, and §§13.3–13.4.1, printed pp. 62–70; page numbers are printed numbers, not file-page indices. No locator was marked unverified in the manifest.

The following computations cover every numbered target as well as the sampled targets and headlines. They test the stated formulas; they do not certify unavailable supplier definitions. In the constant-elliptic rows, E is y²=x³−x over F₃: #E(F₃)=4, its constant Lie bundle on P¹ has Euler characteristic 1, each local volume is 4/3, and the two-end volume is 16/3.

| statement | instances tried | values on the two sides / negative control | result | change |
|---|---|---|---|---|
| Conventions: geometric Frobenius | F₈, α³=α+1, p=2 | arithmetic sends α to α²; geometric sends α to α⁴=α²+α; composing gives α | Distinguishes the inverse convention. | none |
| Conventions: periodic coefficients | coefficients in F₄; coefficients of successively unbounded field degree | first series is fixed by φ²; second has no common positive period, so is outside Lᵍ | Excludes the full Laurent-series field as the returning field. | none |
| 1.1, near zero | zero condition; nonzero constant P on E | extension 0 reduces to 0; constant P reduces to P≠0 | Integrality alone does not imply near zero. | none |
| 1.2, low degrees | unit condition on GM | loc(cTⁱ)=(i,−i), kernel Fₚ×, cokernel Z; H⁰=Fₚ× and H¹=Z since H¹(T,GM)=0 | Exact sequence has the correct end signs. | none |
| 1.3, boundary | fibre differential; quotient with a lift y | boundary representative is (0,−y), hence −δ has representative (0,y) | Matches the minus sign. | none |
| 1.3, exactness hypotheses | 0→GM→GM with identity on groups but units→all local points | map on H⁰ is Fₚ×→Fₚ××Z, not onto, whereas H¹ of the zero condition is 0 | Omitting exactness of local rows would break the conclusion. | none |
| 1.4, base change | constant F₄ coefficients, p=2 | tensor descent gives the series itself; φ² fixes it; (1−a)=−a(1−φ) has the same image | Correct finite-coefficient and Frobenius conventions. | none |
| 1.5(a), coinvariants | X=M=Z with φ=id, but without Lang | coinvariants are Z; multiplication by 2 misses 1 | The stated Lang hypothesis excludes this counterexample. | none |
| 1.5(b,c), native headline | F₄, α²+α+1=0; x=α | z=α² gives φ(z)·x=α·α=α²=z; x/φ(x) has order 0 | Geometric Lang equation has the correct direction. | none |
| 1.5(c), fixed units and junk order | 1+u, 1+αu, 0, u | 1+u is fixed and descends; 1+αu has period 2 but is not fixed; order(0)=0 yet 0 is excluded; order(u)=1 | All three defining tests of geoUnits matter. | none |
| 1.5(c), too large a group | all nonzero Laurent series | valuation gives coinvariants a quotient Z; multiplication by 2 misses order 1 | Replacing units by all points destroys soundness. | none |
| 1.23, good versus quasi-isomorphic | Spec F_q, constant Z | H⁰,H¹,H² are Z,0,Q/Z; Weil groups are Z,Z,0; comparison fibre has H²=Q | Goodness holds, integral quasi-isomorphism does not. | none |
| 1.23, torsion | Spec F_q, Z/m, including m=1 | both complexes have H⁰=H¹=Z/m; at m=1 both are zero | Torsion comparison agrees in both degrees. | none |
| 2.6, rational points | constant E; GM as excluded nonproper analogue | E(F₃(T))=E(F₃), four points; T+1∈Fₚ(T)× but T+1∉Fₚ[T,T⁻¹]× | Proper generic fibres are essential to the asserted global identification. | none |
| 2.7 and 2.24, heights | zero family, row extension | G_E=GM, not 0; h=0; val₀(Tⁱ)=i and val∞(Tⁱ)=−i; their sum is 0 | Correct calibration convention; does not discharge missing extension contract. | R01 |
| 2.8, bands | X=Z, Y=Z², p(a,b)=b, t(a,b)=a+2b | strip=Z·(−2,1), projection onto Z; with v=2id and t=2a+b, strip projects to 2Z | Surjectivity of v rules out the wrong band. | none |
| 3.9, arithmetic package | zero family, zero condition | all cohomology and rational-point terms are 0; Q is trivial; all five clauses read 0=0; frac₁(z)=0 | Boundary case consistent; h=1/2 could not satisfy the common-integer clause. | none |
| 3.10 and supplier 6.16 | E/F₃, U=P¹−{0,∞}, torsor z²=T pushed from E[2] | every component group is 0; class is in H¹(U,E); valuation of T at 0 is 1, hence local class is nonzero; Sha of the constant family is 0 | Image L_U is strictly larger than Sha; outside-U restriction is necessary and present. | none |
| 3.11, assembler sign | integer 1 and n=3 | frac₃(1)=1/3; frac₃(−1)=2/3 in Q/Z | Negating the intermediate pairing is detectable. | none |
| 3.12, calibrated trace | local pair (T,1); global pair (T,T) | sums of end orders are 1 and 1+(−1)=0; traces are 1/n and 0; a difference convention gives 2/n for the global pair | Compatibility uses the sum, and the global point maps to zero. | none |
| 4.13, depth volume | constant E, j=1,2,4; zero family | (16/3)·3¹=16, (16/3)·3³=144, (16/3)·3⁷=11664; rank 0 gives order 1 | Powers and rank-zero convention agree. | none |
| 4.13, zero depth | j=0,d=1 | natural (2j−1)d=0; formula's expression would be 16/3, not a cardinal | Eventual goodness does not assert this bad depth is good. | none |
| 4.14, congruence levels | GM over F₃[[u]], l=1,2 | index 2=(2/3)·3; index 6=(2/3)·3² | Finite residue-field and positive-level formula agree; supplier closure remains open. | R01 |
| 4.14, strict cell depth | additive group, coordinate scaled by u⁻¹, gap 1 | for j≥4, cell=lattice=u^(j+1); at j=2 cell=u² and lattice=u³, indices p² and p³ | The small-depth equality is false and is excluded. | none |
| 4.15(a), cut | multiplication by 2 on Z with finite cokernel | 1·2=2·1 in the cardinal identity | Nontrivial finite cokernel has the correct side. | none |
| 4.15(b), cohomological cut | O on P¹/F_q | H⁰ has q elements, H¹ has 1; a cut with P=F_q,Q=0 gives q·1=q | Euler sign and cardinality factor agree. | none |
| 4.16, Lie Euler formula | constant E, j=2,d=1 | 3¹·3³=81=9·9 | Window has 3 coefficients, not 4. | none |
| 4.17, deep quotient | constant E, j=2 | each local index is 4·3=12; total 144=(16/3)·3³ | The two local factors match the global volume. | none |
| 4.18, prime-to-p bijectivity | principal units, p=2, n=3 and n=2 | cube map has invertible first coefficient 3=1; square sends 1+uˡ to 1+u^(2l), missing 1+uˡ | The prime-to-p restriction is necessary. | none |
| 4.19, near zero and torsion | constant E(F₃), positive depth | all four global points are constant; only 0 reduces to 0, hence localization kernel=0 | Torsion-free kernel is correct; nonzero torsion does not enter a deep disk. | none |
| 4.20, killing | order 4, p=3,N=12,r=5; order 8,p=ℓ=2,N=3,r=3 | 3⁵·12=2916 is divisible by 4, v₂(12)=2; 2³·3=24 kills order 8 | Both equal-characteristic and away-from-p valuation bounds agree. | none |
| 4.20, room | C=1,c=0,n₀=19,m=400,s=20,r=19 | 4·19⁴=521284≤524288=2¹⁹; depth 160000≤2¹⁹ and r+1=20=⌊√400⌋ | The eventual quantifier permits a uniform quadratic-depth bound. | none |
| 4.21 and 4.25 | zero family; constant E with admissible gaps 0 and 1 | zero quotient has order 1; at j=4 each E quotient has order 108, total 11664, for both gaps | Instances and slack independence agree at sufficient depth. | none |

No row supplies a proof of a general theorem by sampling. The general proof routes were read alongside these tests; the unresolved interfaces are recorded below.

The file packages/FunctionFieldLeadingTermsPartII/Suggested.lean elaborated with `lake env lean` from the pinned content project, with only the expected `sorry` warning. It has two definitions with real bodies and one admitted theorem. The one-tactic probe on that theorem tried `simp`, `rfl` and `infer_instance` on a separate copy; none closed it. The closest library theorem, `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq`, supplies a Lang solution but neither periodic descent nor unique divisibility of returning coinvariants, so it is not a one-lemma proof of the combined target. No padding correction is needed. Explicit `#check @...` of `geomFrob`, `geoUnits` and `unitCondition_sound` retained `p` and `[Fact p.Prime]`; there is no lost standing binder.

The four headlines in the opening are the arithmetic package, height calibration, the depth package, and unit-condition soundness. The last is stated natively, including injective descent, the fixed-point equivalence and both surjectivity and injectivity of multiplication on coinvariants. The other three are named individually in the module docstring with their missing carriers. The pins contain schemes, sheaf cohomology and marked Néron models, but the searches did not find the assembled family/frame/cup/height-calibration/deep-condition carriers. Re-encoding those as free predicates would be a stand-in. I found no additional statable headline omitted from this file; this conclusion does not certify the contents of the seven unavailable supplier Lean files.

Pinned declarations opened: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. File names in the following table are relative to the named library's source root.

| library and file | declaration and line | what it supplies and what it does not |
|---|---|---|
| Mathlib, RingTheory/HahnSeries/Basic.lean | `HahnSeries.map`, 142; `HahnSeries.order`, 358 | Coefficientwise map; order is 0 on the zero series. This is why `geoUnits` separately excludes zero. |
| Mathlib, FieldTheory/Perfect.lean | `frobeniusEquiv`, 120 | p-power automorphism; the target uses its inverse. |
| Mathlib, Dynamics/PeriodicPts/Defs.lean | `Function.periodicPts`, 199 | Existence of a strictly positive period, not a period-zero tautology. |
| Mathlib, FieldTheory/IsAlgClosed/Basic.lean | `IsAlgClosed.exists_root`, 78; `exists_pow_nat_eq`, 81 | Nonconstant polynomial root and positive-degree root extraction; neither asserts periodicity of a series solution. |
| Mathlib, CategoryTheory/Sites/SheafCohomology/Basic.lean | `CategoryTheory.Sheaf.H`, 60 | Ext-based cohomology with the displayed sheafification/Ext instances; no built-in arithmetic Frobenius frame. |
| Mathlib, AlgebraicGeometry/Sites/Etale.lean | `AlgebraicGeometry.Scheme.smallEtaleTopology`, 51 | Native small étale site; no returning-points condition. |
| Mathlib, GroupTheory/Index.lean | `AddSubgroup.index`, additive of definition at 56 | Nat.card of the quotient; infinite index has junk value 0. §4.14 proves finiteness before reading the value as an index. |
| Mathlib, GroupTheory/Torsion.lean | `AddCommGroup.primaryComponent`, additive of definition at 450 | Elements killed by some power; primality is needed for the primary interpretation and is present here. |
| Mathlib, Algebra/Homology/ShortComplex/SnakeLemma.lean | `CategoryTheory.ShortComplex.SnakeInput`, 63 | Exact rows, kernel and cokernel data; not the particular cut construction. |
| Mathlib, CategoryTheory/Sites/SheafCohomology/MayerVietoris.lean | `CategoryTheory.GrothendieckTopology.MayerVietorisSquare.sequence_exact`, 138 | Long exact sequence for an actual Mayer–Vietoris square. |
| Mathlib, Topology/Sheaves/MayerVietoris.lean | `Opens.mayerVietorisSquare`, 58 | Intersection/union square of two opens. |
| Tau Ceti, RingTheory/PowerSeries/Matrix/Frobenius.lean | `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq`, 128 | Invertible matrix Lang equation over an algebraically closed characteristic-p field, with nonzero iterate; distinct from the returning-unit headline. |
| Tau Ceti, AlgebraicGeometry/Cohomology/Basic.lean | `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology`, 73 | Small Zariski cohomology of an underlying abelian sheaf, not a finiteness theorem. |
| Tau Ceti, AlgebraicGeometry/Cohomology/MayerVietoris.lean | `TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact`, 124; `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen`, 197 | Exactness and degree≥2 vanishing require the actual cover, affine intersection and quasi-coherence. §4.15 keeps these. |
| Tau Ceti, AlgebraicGeometry/Cohomology/Affine.lean | `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine`, 252 | Positive-degree affine vanishing for quasi-coherent modules. |
| Tau Ceti, AlgebraicGeometry/Cohomology/EulerCharacteristic.lean | `AlgebraicGeometry.Scheme.Modules.eulerCharBelow`, 114 | Alternating sum of finranks. Finite dimensionality is not part of the definition and must be proved for the counting application. |

The dependency command returned:

```text
depcheck: 161 roadmaps, 1054 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NeronModelsAndHeights (#9780 at 9bc9937); DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 0 finding(s) against 3114d0804d68 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the actual outputs, not a substitute for resolving the contracts. No upward edge or cycle was found among the resolved inputs; unavailable suppliers prevent certifying the complete transitive graph. The missing sections in R01 remain missing despite these zero-problem outputs.

The following supplier table records every cross-roadmap item of the numbered sections' Needs paragraphs, followed by the additional prose contracts and the supplier addition. Main means main 3114d0804d68. A row marked unavailable is a limit of this review, not an assertion about an unseen roadmap's mathematics. Titles of upstream additions are resolved to their actual units below.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FunctionFieldLeadingTerms (its section §1.27, clause (a)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.1 | NeronModelsAndHeights §1.1 | PR 9780, 9bc9937 | Yes | §1.1: line 147; §2.2: 358; §2.3: 619; §3.4: 741. Only unconditional clauses used where claimed. |
| 1.1 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (g)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.1 | CrystalsAndSyntomicWindowsPartVII (its sections §1.1, clauses (d) and (g), and §1.10) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.2 | CrystalsAndSyntomicWindowsPartVI (its sections §0.8, clause (a), and §1.1, clauses (h)–(j)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.2 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | PR 8864, f01f9a3 | Yes | §1.1: line 115; §1.2: 165; §2.3: 344; points, sheaves and Sha/window comparison. |
| 1.2 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | PR 7685, §2.28, line 7088 | Yes | Godement cochains, acyclicity and strict functoriality, supplied with RankGapsOnThickCrosses. |
| 1.2 | FunctionFieldLeadingTerms (its section §5.18, clause (b)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.3 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clauses (c), (e) and (j)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.3 | FunctionFieldLeadingTerms (its sections §5.17, clause (b), and §5.18, clauses (b) and (d)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.4 | CrystalsAndSyntomicWindows (its section §1.1, clause (a)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.4 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clauses (e) and (i)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.4 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | PR 8864, f01f9a3 | Yes | §1.1: line 115; §1.2: 165; §2.3: 344; points, sheaves and Sha/window comparison. |
| 1.4 | FunctionFieldLeadingTerms (its section §5.17, clause (b)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.5 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (g)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.5 | CrystalsAndSyntomicWindowsPartVII (its section §2.3, clauses (a) and (b)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.5 | AbelianDualityOnTori (its section §1.5, clause (a)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.5 | ReductiveGroupsPartII §RG2.3.7 | Main, line 4871 | Yes | §RG2.3.7: Lang for smooth connected finite-type groups and the pro-algebraic version. |
| 1.23 | CrystalsAndSyntomicWindowsPartVI (its sections §0.8, clause (c), and §1.1, clauses (a), (e) and (i)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 1.23 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | PR 7685, §2.28, line 7088 | Yes | Godement cochains, acyclicity and strict functoriality, supplied with RankGapsOnThickCrosses. |
| 1.23 | GaloisActionOnEtaleCohomology Layer 2 (its section on the Frobenius fibre sequence over a finite field) | PR 8864, §2.7, line 294 | Yes | Frobenius fibre sequence, clause (a); torsion comparison. |
| 1.23 | FunctionFieldLeadingTerms (its section §5.17, clause (b)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 2.6 | FunctionFieldLeadingTerms (its section §1.27) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 2.6 | NeronModelsAndHeights §2.2 | PR 9780, 9bc9937 | Yes | §1.1: line 147; §2.2: 358; §2.3: 619; §3.4: 741. Only unconditional clauses used where claimed. |
| 2.6 | NeronModelsAndSemistableAbelianVarieties §1.8 | Main, §1.8, line 389 | Yes | An abelian scheme is the marked Néron model of its generic fibre. |
| 2.7 | FunctionFieldLeadingTerms (its section §1.27) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 2.7 | AbelianDualityAndLifting (its section §3.6, clauses (a)–(d)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 2.7 | AbelianDualityOnTori (its sections §1.5, clause (c), and §3.9, clause (a)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 2.7 | NeronModelsAndHeights §2.3 | PR 9780, 9bc9937 | Yes | §1.1: line 147; §2.2: 358; §2.3: 619; §3.4: 741. Only unconditional clauses used where claimed. |
| 2.7 | NeronModelsAndHeightsPartII (its section §3.3, clause (b)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 2.8 | AbelianDualityOnTori (its sections §1.5, clause (a), and §2.8, clause (a)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 2.8 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (g)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 2.24 | NeronModelsAndHeights §§2.2 and 2.3 | PR 9780, 9bc9937 | Yes | §1.1: line 147; §2.2: 358; §2.3: 619; §3.4: 741. Only unconditional clauses used where claimed. |
| 2.24 | NeronModelsAndHeightsPartII (its section §3.3, clause (b)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 2.24 | HeightsRationalPointsAndObstructions Layer 1 (its section on the Néron–Tate pairing over a global function field by Néron models) | No such section at reviewed heads | No | R01: purported §1.20, Layer 1 ends at §1.19 on main. |
| 2.24 | AbelianDualityAndLifting (its section §3.6, clause (d)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 2.24 | AbelianDualityOnTori (its sections §1.5, clauses (b) and (c), and §3.9, clause (a)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 2.24 | CrystalsAndSyntomicWindowsPartVII (its section §1.1, clause (g)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 3.9 | FunctionFieldLeadingTerms (its section §1.27) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 3.9 | CrystalsAndSyntomicWindowsPartVI (its section §1.1) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 3.9 | AbelianDualityOnTori (its section §2.6, clause (b)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 3.9 | NeronModelsAndHeightsPartII (its section §3.3, clause (b)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 3.9 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.2 | PR 8864, f01f9a3 | Yes | §1.1: line 115; §1.2: 165; §2.3: 344; points, sheaves and Sha/window comparison. |
| 3.10 | FunctionFieldLeadingTerms (its section §1.27) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 3.10 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §§1.2 and 2.3 | PR 8864, f01f9a3 | Yes | §1.1: line 115; §1.2: 165; §2.3: 344; points, sheaves and Sha/window comparison. |
| 3.10 | CrystalsAndSyntomicWindowsPartVII (its section §1.1, clause (c)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 3.10 | NeronModelsAndHeights §1.1 | PR 9780, 9bc9937 | Yes | §1.1: line 147; §2.2: 358; §2.3: 619; §3.4: 741. Only unconditional clauses used where claimed. |
| 3.10 | NeronModelsAndSemistableAbelianVarieties Layer 6 (its section on connected Néron localization over an open of a curve over a finite field) | Package addition, §6.16 | Yes | Connected localization; the outside-U restriction is retained. C01 records the id collision. |
| 3.10 | SchemeAndStackFoundations Layer 2 (its section on Godement cochains on the small étale site) | PR 7685, §2.28, line 7088 | Yes | Godement cochains, acyclicity and strict functoriality, supplied with RankGapsOnThickCrosses. |
| 3.11 | FunctionFieldLeadingTerms (its section §5.18, clause (d)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 3.11 | AbelianDualityOnTori (its section §2.6, clause (b)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 3.12 | FunctionFieldLeadingTerms (its section §5.18, clause (c)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 3.12 | AbelianDualityAndLifting (its section §3.6, clause (c)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 3.12 | AbelianSchemesAndArithmeticModuli §A0.3 | Main, line 284 | Yes | §A0.3(1): universally trivial pushforward of O for an abelian scheme, the stated rigidity input. |
| 3.12 | AbelianDualityOnTori (its sections §2.14 and §3.9) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 3.12 | AbelianDualityOnToriPartII (its section §3.12, clause (b)) | PR 9800 | Yes | §3.12(b), line 1113, states the duality class, conditional and unconditional forms separately. |
| 3.12 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 | PR 8864, f01f9a3 | Yes | §1.1: line 115; §1.2: 165; §2.3: 344; points, sheaves and Sha/window comparison. |
| 3.12 | SchemeAndStackFoundations Layer 2 (its section on torsion of cohomology above the non-torsion locus) | PR 8864, §2.28, line 6774 | Yes | Torsion above the non-torsion locus; supplies the stated (RE). Distinct upstream addition from the Godement unit. |
| 4.13 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (g)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.13 | CrystalsAndSyntomicWindowsPartVII (its section §1.1, clause (h)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.13 | CrystalsAndSyntomicWindows (its section §2.3, clause (g)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.13 | NeronModelsAndHeights §3.4 | PR 9780, 9bc9937 | Yes | §1.1: line 147; §2.2: 358; §2.3: 619; §3.4: 741. Only unconditional clauses used where claimed. |
| 4.14 | DivisorClassesOnSurfacesOverFiniteFieldsPartIII §1.1 | PR 8864, f01f9a3 | Yes | §1.1: line 115; §1.2: 165; §2.3: 344; points, sheaves and Sha/window comparison. |
| 4.14 | CrystalsAndSyntomicWindowsPartVII (its sections §1.1, clauses (e) and (f), and §2.2, clauses (b), (c), (e) and (f)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.14 | AbelianDualityAndLifting (its section §1.1, clause (g)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.14 | NeronModelsAndSemistableAbelianVarieties Layer 1 (its section on the Lie bundle of a smooth group scheme) | PR 9780, §1.13 | Yes | Lie bundle finite locally free and compatible with base change; cited as an addition accompanying NeronModelsAndHeights. |
| 4.15 | NeronModelsAndHeights §3.4 | PR 9780, 9bc9937 | Yes | §1.1: line 147; §2.2: 358; §2.3: 619; §3.4: 741. Only unconditional clauses used where claimed. |
| 4.15 | SchemeAndStackFoundations §2.6 | Main, §2.6, line 5004 | Yes | Quasi-coherent affine vanishing, with native declarations cited. |
| 4.16 | FunctionFieldLeadingTerms (its section §1.27) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.16 | CrystalsAndSyntomicWindowsPartVII (its sections §1.1, clauses (a), (f) and (g), and §2.2, clauses (e) and (f)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.16 | AbelianDualityAndLifting (its section §1.1, clause (g)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.16 | NeronModelsAndHeights §3.4 | PR 9780, 9bc9937 | Yes | §1.1: line 147; §2.2: 358; §2.3: 619; §3.4: 741. Only unconditional clauses used where claimed. |
| 4.16 | CrystalsAndSyntomicWindows (its section §2.3, clause (g)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.17 | FunctionFieldLeadingTerms (its section §1.27) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.17 | NeronModelsAndHeights §§2.2 and 3.4 | PR 9780, 9bc9937 | Yes | §1.1: line 147; §2.2: 358; §2.3: 619; §3.4: 741. Only unconditional clauses used where claimed. |
| 4.17 | CrystalsAndSyntomicWindowsPartVII (its section §1.1, clauses (c) and (g)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.18 | FunctionFieldLeadingTerms (its section §1.27) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.18 | CrystalsAndSyntomicWindowsPartVI (its section §1.1, clause (g)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.18 | CrystalsAndSyntomicWindowsPartVII (its sections §1.1 and §2.3, clauses (b)–(e)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.19 | CrystalsAndSyntomicWindowsPartVII (its sections §1.1, §2.2, clause (f), and §2.3, clause (c)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.20 | CrystalsAndSyntomicWindowsPartVII (its section §2.2, clause (f)) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 4.21 | NeronModelsAndHeights §2.2 | PR 9780, 9bc9937 | Yes | §1.1: line 147; §2.2: 358; §2.3: 619; §3.4: 741. Only unconditional clauses used where claimed. |
| 4.25 | CrystalsAndSyntomicWindowsPartVII (its sections §1.1, §2.3 and §3.9) | No supplied head | Not verifiable | See Not verifiable; no assertion of nonexistence. |
| 2.7(c), prose | HeightsRationalPointsAndObstructions §1.20(e) | No such section at reviewed heads | No | R01; function-field local-order pairing cannot be replaced by the cited number-field comparison. |
| 4.14, prose; supplier list | NeronModelsAndSemistableAbelianVarieties §2.11 | No such section at reviewed heads | No | R01; purported congruence-filtration addition attributed to unavailable CrystalsAndSyntomicWindowsPartVII. |
| addition 6.16 | NeronModelsAndSemistableAbelianVarieties §§1.2, 1.8, 1.9, 1.10, 2.1, 2.2, 6.4b | Main, lines 204, 389, 416, 532, 616, 663, 3559 | Yes | Marked models, extension, restriction, global identity model, components and the number-ring analogue. The function-field statement is added here. |
| addition 6.16 | NeronModelsAndSemistableAbelianVarieties Layer 6, localization description over a Dedekind scheme of finite type over ℤ | PR 8864, §6.16, line 4133 | Yes | Full-model localization; different from the connected-model addition. C01. |
| addition 6.16 | ReductiveGroupsPartII §RG2.3.7 | Main, line 4871 | Yes | Connected smooth special-fibre torsors over finite fields are trivial. |
| addition 6.16 | AbelianSchemesAndArithmeticModuliPartII §F5.1 | Main, line 2844 | Yes | Abelian-variety form of Lang; no extra affine hypothesis. |
| addition 6.16 | SchemeAndStackFoundations §§0.14 and 1.15 | Main, lines 1445 and 3495 | Yes | Henselian smooth lifting and representability/triviality criterion for torsors. Smooth groups meet the flat, locally finitely presented hypotheses. |
| addition 6.16 | SchemeAndStackFoundations Layer 2, cohomology of henselian local rings with arbitrary coefficients | PR 8864, §2.27, line 6745 | Yes | Henselian comparison, applied to the actual inverse-image sheaf; not an unsupported identification with arbitrary residue-group cohomology. |

All these locations refer to the named roadmap's README. For example, the PR 8864 GaloisActionOnEtaleCohomology row refers to TauCetiRoadmap/GaloisActionOnEtaleCohomology/README.md at f01f9a3. The additions accompanying the new roadmaps were inspected separately from their suppliers' main versions. Their presence is not evidence that all of their transitive prerequisites have merged. No cited id dropped by another open revision, conflicting change to this roadmap, or duplicate copy on main was found in the reviewed heads. The apparent attribution of this package's §6.16 to PR 8864 is a same-number collision, resolved by C01, not evidence that PR 8864 already supplies connected localization.

Ownership was searched by objects (Selmer frames, returning coinvariants, calibration by local orders, connected localization, congruence cells, and cuts), including open-roadmap search and the pinned libraries. Generic sheaf cohomology, Mayer–Vietoris and power-series Lang results are cited rather than newly claimed. The local arithmetic package, the band construction for a calibration, and the particular depth-volume/killing assembly were not found among the pinned declarations. An unresolved supplier cannot be certified free of overlap merely because its text is unavailable.

Overlap check: read NeronModelsAndHeights, DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, DivisorClassesOnSurfacesOverFiniteFields, and TwistedBundlesAndHermitianPencilsPartV, the union of the three closest-roadmap lists. Néron models, identity models and Lie volumes belong to NeronModelsAndHeights; bases, sheaves of points and the Sha/window comparison belong to DivisorClassesOnSurfacesOverFiniteFieldsPartIII; Picard/retract theory belongs to PartII; the final BSD/Sha assembly belongs to DivisorClassesOnSurfacesOverFiniteFields. This package consumes those objects. The Frobenius-jet and bundle-compression constructions of TwistedBundlesAndHermitianPencilsPartV are distinct from the local Selmer-depth construction. The general connected-localization addition belongs to NeronModelsAndSemistableAbelianVarieties and is not the full-model addition of PR 8864.

Downstream use: height calibration, 6 clauses: family and Poincaré row → FunctionFieldLeadingTerms §1.27 and AbelianDualityAndLifting §3.6 (texts unavailable); IsHeight → NeronModelsAndHeightsPartII §3.3 (unavailable); near-zero hypothesis → §1.1; valuation, toric, additive and Frobenius laws → §§2.7 and 2.24; sum equal to height → §2.24 with HeightsRationalPointsAndObstructions §1.20 (R01); global lifting of a row → §2.24 through the PID Picard-group input of AbelianDualityOnTori §1.5 (unavailable).

Downstream use: arithmetic package, 8 clauses: family and rational points → FunctionFieldLeadingTerms §1.27 (unavailable) and §2.6; height, finite generation, soundness, near zero and torsion-free kernel → §3.9(b); good Selmer frame → §1.23 and FunctionFieldLeadingTerms §5.18 (unavailable); degree bounds and torsion-free H⁰ → §3.11 and AbelianDualityOnTori §3.9 (unavailable); exact sequence → §1.2; Sha comparison → §3.10 and the new connected-localization addition, with DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3; surjection onto all characters with internally divisible kernel → AbelianDualityOnToriPartII §3.12(b), read at PR 9800; one integer witnessing height/cup compatibility for every positive n → §§1.3(c), 2.8, 3.11 and 3.12, with the calibration route blocked by R01.

Downstream use: depth package, 7 clauses: family, finite tangent basis and deep condition → FunctionFieldLeadingTerms §1.27, CrystalsAndSyntomicWindows §2.3(g) and CrystalsAndSyntomicWindowsPartVII §1.1 (unavailable); finite-generation hypothesis only for eventual goodness → §§4.13(b) and 4.19; soundness and near zero → §§4.18–4.19; torsion-free localization kernel → §4.19; finite quotient and exact volume → §§4.14–4.17, whose congruence prerequisite has R01; geometric prime-to-p bijectivity → §4.18; all-prime quadratic-depth killing for every admissible slack → §§4.20–4.21 and 4.25. The resolved Néron input is the unconditional §2.2(b)(4) of NeronModelsAndHeights, not its resolution-dependent quasi-projectivity clause.

These are the statements selected from the README's opening and downstream-consumer paragraphs. Their providers are named clause by clause so the unresolved inputs remain visible; the three lines are not claims that the missing contracts have been verified.

The filed text in board issue 45411 was compared as follows. Numbering below is the filed numbering. The previously corrected open-localization formulation is preserved; the original full-H¹-versus-Sha error has not been restored. A status recording a closed term under named source classes remains distinct from an added native route.

| filed section, board issue 45411 | package location | comparison |
|---|---|---|
| 1 | 1.1 | Reworded; same near-zero data and zero reduction. |
| 2 | 1.2 | Reworded; same low-degree sequence, boundary and source. |
| 3 | 1.3 | Reworded; same local exactness and both signed boundary identities. |
| 4 | 1.4 | Reworded; tensor statements and conditional HS interface retained. |
| 5 | 1.5 | Reworded; Lang, periodic coinvariants and soundness retained; native Lean target added. |
| 6 | 2.6 | Reworded; marked Néron extension and rational-point bijections retained. |
| 7 | 2.7 | Reworded; calibration definition and source instance with its class hypotheses retained. |
| 8 | 2.8 | Reworded; bands, strips and local lifting retained. |
| 9 | 3.9 | Reworded; all five package clauses and arithmetic-class hypotheses retained. |
| 10 | 3.10 | Reworded; conditional source comparison retained; added route uses the corrected outside-U restriction. |
| 11 | 3.11 | Reworded; assembler inputs and sign retained. |
| 12 | 3.12 | Reworded; source instance under its five classes retained beside the added unconditional route. |
| 13 | 4.13 | Reworded; eventual goodness and killing have their different hypotheses. |
| 14 | 4.14 | Reworded; general finite-level and deep-cell index statements retained. |
| 15 | 4.15 | Reworded; abstract cut and cohomological form retained. |
| 16 | 4.16 | Reworded; positive-depth Laurent window and Euler formula retained. |
| 17 | 4.17 | Reworded; full volume constant retained. |
| 18 | 4.18 | Reworded; geometric prime-to-p condition retained. |
| 19 | 4.19 | Reworded; near zero and finite-generation-dependent torsion-free kernel retained. |
| 20 | 4.20 | Reworded; uniform eventual quadratic-depth bound at every prime retained. |
| 21 | 4.21 | Reworded; source Néron-class instance retained beside the native route. |
| 22 | Provenance | Moved; comparison with the manuscript, including Frobenius and height normalizations, retained. |

The generic-family citation in the filed conventions originally names TransferToTheTorus. The design history records a correction supplying the family locally; the package now cites FunctionFieldLeadingTerms §1.27. Its actual text could not be opened, so I cannot certify that this is a transfer of the same statement to its current owner rather than a changed citation. No additional mathematical departure was established. The opening preserves the end goal of BSD and Sha finiteness and the named Part III/Part IV chain.

Filed text: 22 sections compared; departures: none verified.

Source independence: 22 passages compared with 3 sources, including the 15 sampled targets, five additional sections, the localization addition and the manuscript comparison; no copied prose, table or list of examples identified. OAI26lib has the largest share: 23 of 25 explicitly keyed source groups in the README before References plus the addition's one source paragraph (bibliography entries excluded). Its formal module/import organization, rather than a narrative table of contents, was compared: the README splits SelmerComplexes between Layers 1 and 3 and inserts the height construction needed by §3.12; Layer 4 combines local indices with the independent cut/Euler argument. The needed order is witnessed by §2.8→§1.3, §3.12→§2.8/§2.24 and §4.17→§4.14/§4.16. The manuscript's contents (§§2–7 rank theory, §§8–12 geometry, §§13–14 BSD) do not match this four-layer arrangement. No source-order finding.

Research link: OpenAI (2026), OAI26TCD §13 and OAI26lib's BirchSwinnertonDyer assembly, use these arithmetic packages, height comparisons and local depth calculations in the function-field BSD/Sha argument. Milne (2006), Arithmetic Duality Theorems III.9, supplies the established connected-Néron cohomology background. This connection was read in the sources and matches the README's stated end goal.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the OpenAI formal development's non-refereed publication status, authorship and fit. The named headline classes and central notions were found there. The field is arithmetic geometry; the BSD connection is explicit in the assembly and §13 of OAI26TCD. Native schemes, Néron models, cohomology and power-series Lang results provide the library connection.

## Beyond the filed text

The package adds §§1.23, 2.24, 3.10(b), 3.12(b), 4.21(b) and 4.25, the general connected-localization unit, additional negative controls and native library comparisons, and the native unit-condition acceptance theorem. These supplement the filed source-class statements. The family interface formerly stated locally is now a supplier citation; its ownership transfer is among the unavailable checks above.

## Not verifiable

- The seven supplier texts named under Questions for the author, including their Suggested.lean files and the additions attributed to NeronModelsAndHeightsPartII and CrystalsAndSyntomicWindowsPartVII, were unavailable in the supplied materials. Each name was searched in the main roadmap tree, the open-roadmap index and `roadmaps show`, the actual board packages, and the supplied board-package index. The merge order contains the names, but that alone supplies no statement. Thus their precise clauses, cross-supplier convention agreements, potential overlap and transitive dependencies were not verified. R01 is based on opening the two existing main suppliers and their available revisions, not on an assertion that every unavailable roadmap is nonexistent.
- The external OAI Lean development was not built. Closed-term and hypothesis claims were checked by reading the named declarations and assembly applications. This review's passing Lean elaboration is of Suggested.lean against the pinned project only.
- The package's own future pull-request description and merge-order paragraph were not available. The necessary sequencing of the resolved upstream additions is recorded above; I cannot certify that an unpublished description names it.
- No cited source text needed an additional fetch or a missing-reference request. The three manifest works were available legally in the source cache. The principal source's module structure and the manuscript contents were readable.

Automatic checks set aside as false positives: the overlap attribution of connected-localization §6.16 to PR 8864 was set aside as a statement match; that head's §6.16 is the different full-model theorem. Its genuine numbering collision is C01. Earlier name-resolution output for AbelianDualityOnToriPartII is superseded by the inspected PR 9800 head. No gate warning was silently dismissed.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "ca8034c9547d349f4833c8067f3f23bfbbf9bb36", "job": "REV-PKG-FunctionFieldLeadingTermsPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
