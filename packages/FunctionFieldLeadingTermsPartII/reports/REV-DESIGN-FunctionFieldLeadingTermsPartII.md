<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48262#issuecomment-8139550281 -->
Review (codex) of 24ea1ac

Verdict: needs_changes

**Source independence:** 22 passages compared with 3 sources, including the 15 samples, five further numbered passages (1.4, 3.9, 3.10, 4.14, 4.20), the provenance discussion and the planned addition; no copied prose found. Largest share OAI26lib: 22 of 24 source-attribution blocks attached to targets, provenance or the addition (21 numbered-target blocks and one formal-library provenance block; the other two are the paper comparison and Milne addition), excluding conventions, bibliography and supplier cross-references. Its module organization and imports were compared with the roadmap's layers: independent dependency-driven grouping, not a transcription of a table of contents.

**Research link:** The two packages feed the torus and transfer stages of the function-field Birch–Swinnerton-Dyer argument, connected in the README and OpenAI (2026), OAI26TCD §13, to the Tate conjecture for divisors. Milne (2006), Arithmetic Duality Theorems III §9, supplies the classical connected-Néron and Sha localization background.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these packages. They are arithmetic geometry; source class definitions and assembly terms were opened. The README and OAI26TCD §13 connect them to BSD and the Tate conjecture. Native scheme cohomology and matrix Lang provide existing lower rungs; publication objections covered by that decision are not reopened.

1. **F01** (P2) The abelian-scheme case in the plan needs a restriction on the domain.

   The last clause of the addition's `detail` in `packages/FunctionFieldLeadingTermsPartII/design/plan.json`, line 1333, would send an implementer toward a false identification: the entire image of `H¹(U,G)` need not consist of classes trivial outside `U`. The correct restriction is already present in the README's planned addition, clause (d), lines 1457–1459. MilneADT, III, Proposition 9.2 and its proof, printed pp. 295–296, distinguish the local conditions; the full curve case does not remove the missing conditions at points omitted from an open curve.

   Here is an open-curve counterexample. Take `K = F₃(T)`, `U = G_m`, and the constant elliptic curve `E: y² = x³ − x`. Its point `(0,0)` generates a constant subgroup `H ≅ Z/2 ≅ μ₂`. Push the étale `H`-torsor `z² = T` on `U` along `H → E`, obtaining `α ∈ H¹(U,E)`. At `T = 0`, the Kummer class of `T` has odd valuation and is ramified. It cannot come from `E'(K₀)`, where `E' = E/H`: properness extends such a point over the valuation ring, and its inverse image under the constant finite étale isogeny `E → E'` is unramified. The local image of `α` in `H¹(K₀,E)` is therefore nonzero. Thus `α` is in the claimed image but is not trivial outside `U`. Replace only the final clause of `detail` by: “for an abelian scheme over U the map is injective, and its restriction to classes trivial outside U identifies that subgroup with Sha.” This is the README's existing statement; on this example it excludes `α`, as required.

2. **F02** (P1) The family carrier is assigned to a supplier section that is not available.

   Every headline uses a family, but the supplier contract at `packages/FunctionFieldLeadingTermsPartII/design/README.md`, lines 1390–1393, assigns this carrier to `TransferToTheTorus §1.1`; the first explicit prerequisite is at line 170. There is no README containing that section in the permitted main checkout, the supplied open roadmap heads, or the available board package. The available `packages/TransferToTheTorus/target.md`, lines 1–4 and 24–26, records a target awaiting design and the intended subject of its first layer. Its proposed numbering is not a supplier section. This is not a claim that the subject or its filed target does not exist.

   Make the family interface a resolvable earlier supplier contract before relying on it. If it must instead be delivered by this design, plan a separate section with the actual dual-pair, generic-fibre, Néron-model and cartesian-map data, explicitly record its ownership and the corresponding planned addition, and make the citations follow that section. Merely repeating that the supplier “must provide” it does not supply the carrier. Keep the filed family and its ownership; do not substitute a weaker arbitrary tuple. The same availability check is needed for the other unavailable board suppliers listed under Not verifiable before an acceptance can certify their contracts.

**Summary.** Changes are needed: the planned localization statement omits a local-triviality restriction, and a prerequisite family interface has no available supplier section. The fifteen sampled targets agree with the formal source at the stated declarations, subject to the supplier limitations recorded below; the additional proofs are distinguished from instances in that source. There is one small correction and no format notes.

## C01 — Specify geometric points in the inverse-limit description of the unit group.

At `packages/FunctionFieldLeadingTermsPartII/design/README.md`, lines 346–347, “the limit of the units of F_(p^n)[u]/(u^m)” is ambiguous between an algebraic group and its finite-field points. The latter limit is `F_(p^n)[[u]]×`, whereas the preceding Lang argument uses `k_p[[u]]×`. For `p = 2`, `n = 1`, a constant `α ∈ F₄ \ F₂` occurs in the latter and not the former. ReductiveGroupsPartII §RG2.3.7 uses compatible geometric points of the algebraic groups. Write “the inverse limit of the groups of k_p-points of the unit group schemes of F_(p^n)[u]/(u^m).” The matrix-Lang proof immediately before this sentence already has the correct field and needs no change.

## Verified sound

This is a design review. I read the four layers, their Checks, routes, conventions, supplier contracts, the plan, and all 22 numbered sections of the filed text. There was no previous review or maintainer note to reconcile. No design or supplier statement was edited. The existing three source-manifest entries remain unchanged. The dependency and section checks were run; their results and limits appear below.

The design keeps the general constructions: arbitrary sound conditions, all positive moduli in the cup formula, both ends, every prime in the depth estimate, and the extra target for every admissible slack. It does not restrict to good primes or replace the p-primary estimate by a prime-to-p result. No computational algorithm, copied source passage, sorry'd data, or `set_option` was found in the reviewed design. The formal library is treated as a separate development with explicit class hypotheses, rather than identified silently with native scheme objects.

The headline statements are the arithmetic package (3.9, 3.12 and 3.12(b)), existence of height calibrations (2.7, 2.24), and the depth package (4.13, 4.21, 4.25). Their carriers include the specific frames, family, height and deep-condition constructions; the pins do not already supply this assembled interface. The plan does not use an arbitrary `Prop` in place of a missing construction. `Suggested.lean` is not a deliverable of this design stage. Elaboration, the `#check` binder probe, and the one-tactic probe: **not available (this lane does not elaborate)**. Consequently this report does not claim that a future Lean acceptance file has passed, nor report hypothetical padding as an existing defect.

The following computations test the sampled targets, the headlines, and the remarks. Calculations on simple complexes or split extensions test signs and formulas; they do not purport to prove the geometric existence theorems. `k` denotes an algebraic closure, and quotients are additive except for the indicated unit examples.

| Statement | Instances tried | Computed values on the two sides | Result; change |
|---|---|---|---|
| Conventions; fibre sign | `p=2`, `α³=α+1` in `F₈`; the fibre of `0 → Z[0]` | `φ(α)=α⁴=α²+α`, and `φ(α)²=α`; the negative fibre boundary takes `1` to `−1`, whereas the opposite convention takes it to `1` | The inverse-Frobenius and negative-boundary conventions are distinguishable. |
| 1.1 near zero | Zero point and a nonzero constant point of a constant abelian scheme | Reductions are respectively `0` and `P≠0` | Zero condition qualifies; a condition containing the latter point does not. |
| 1.2 low-degree sequence | `A=G_m`, unit conditions at the two ends; global unit `cT²` over `F₃` | `loc(cT²)=(2,−2)`; kernel of `i↦(i,−i)` is `0`, cokernel is `Z` by the sum; global kernel is `F₃×`, and `Pic(G_m)=0` | Gives `0→F₃×→F₃××Z→Z²→Z→0`; the two orders have opposite signs. |
| 1.3 maps, exact triples and boundary | Split extension with a globally lifted element; units included in all Laurent units | Split lift gives `δ(b)=0` and the global end class `0`; units inclusion has quotient `Z`, so is not onto | Boundary equality is `0=0` in the split case; the nonzero quotient is excluded by the exactness hypothesis. The nonzero sign test is the 3.11 row. |
| 1.4 constant-field extension | Constant `α∈F₄`; coefficients generating `F_(p^(2^i))` for arbitrarily large `i` | First series has return time `2`; second has no common positive return time | Tensor/periodic series include the first, exclude the second; the full Laurent field is a different object. |
| 1.5 periodic coinvariants and units | `p=2`, `α²=α+1`, `x=α`, `z=α²`; and `X=M=Z`, identity endomorphism | `φ(z)x=α·α=α²=z`; on `Z`, `1−φ=0`, coinvariants `Z`, multiplication by `2` misses `1` | Lang calculation works; the nonsurjective Lang map excludes the false coinvariant example. Finite-field-point versus geometric-point ambiguity: C01. |
| 1.23 étale frames | `Spec F_q`, constant `Z` and constant `Z/2` | For `Z`: étale `H⁰=Z,H¹=0,H²=Q/Z`; Weil fibre has `H⁰=Z,H¹=Z,H²=0`. The comparison fibre has `H²=Q`, uniquely divisible. For `Z/2`, both sides have `H⁰=H¹=Z/2` and no higher groups | Goodness is a mod-n comparison, not an integral quasi-isomorphism. |
| 2.6 rational points | Constant `E:y²=x³−x` over `F₃(T)` | `E(F₃)={O,(0,0),(1,0),(2,0)}` has four elements; `E(F₃(T))` and sections over the window also have these four, since a map `P¹→E` is constant | Both section/rational-point maps have image of order `4`. Properness matters: `T+1∈K×` is not a unit on `G_m`. |
| 2.7 calibration | Zero abelian family, its row `G_m`, global point `T²` | Local orders `2,−2`; sum `0`, height `0`; two positive orders would sum to `4` | Tests the toric restriction and the infinity convention. |
| 2.8 band, strip and lifts | Band `Z→Z²→Z`, `t(a,b)=a+2b`; lift `(3,4)` | `t=11`; subtracting `(11,0)` gives `(-8,4)` in the strip, projection `4`. If the toric map is instead multiplication by `2`, the strip projects to `2Z` and misses `1` | The toric normalization `t(vx)=x` is needed for surjective local lifts. |
| 2.24 calibration existence | Constant abelian family and the row at zero; global `T` | Orders `1,−1`; sum `0`, degree/height `0`; Frobenius changes neither order | Consistent with the rigidified model construction. General construction still uses the unavailable height supplier. |
| 3.9 arithmetic package | Zero family and condition; test an alleged height value `1/2` | All groups are zero, exact maps `0→0`, character group `0`, common integer `z=0`. No integer equals `1/2` in `Q` | Package has the right degenerate value and asserts integrality, not merely an equality modulo `Z`. |
| 3.10 and planned localization | Constant `E/F₃`, `U=G_m`, pushed-out torsor `z²=T` | `ord₀(T)=1`, `ord∞(T)=−1`, both odd; local E-torsor images at the omitted ends are nonzero of order `2` | Full image is locally trivial inside `U`, not outside it. R01 restricts the domain. |
| 3.11 assembler | Trace normalized by a local order `z=1`, modulus `3` | Boundary identity gives `d(cup b)=−1/3=2/3` in `Q/Z`; using the assembled dual `−d` gives `1/3` | The minus sign is necessary; negation preserves surjectivity and the kernel. |
| 3.12 instance and trace normalization | Local tuple `(T,1)` and the global tuple `(T,T)` in its two embeddings | Orders respectively `(1,0)` and `(1,−1)`; traces `1/n` and `0`. Using a difference at the ends would give `2/4=1/2` on the global tuple | The stated sum kills global points and gives the package's positive `z/n`. |
| 4.13 good depths and package | Constant `E/F₃`, dimension `1`, `χ(Lie E)=1`; zero-dimensional family | `volume=3·(4/3)²=16/3`. At `j=1,2,4`, predicted orders are `16,144,11664`; the zero family gives `1·p⁰=1` | Consistent with the actual local indices in 4.17. `j=0` would give `16/3`, explaining the eventual-depth qualifier. |
| 4.14 congruence cost and slack | `G_m/F₃`, level `2`; additive coordinate `u⁻¹` and slack `1` | Unit index is `(3−1)·3=6=(2/3)·3²`. For the latter coordinate the lattice is `u^(j+1)`, while the cut is `u^min(j+1,2(j−1))`: at `j=4` both are `u⁵`, at `j=2` they are `u³` and `u²` | Index formula works; the small-depth counterexample is excluded by `3c<j`. |
| 4.15(a) counting with a cut | `d:Z→Z`, `d(x)=2x`, target cut `Z→Z/2` | Lift on the cut kernel is `Z≃2Z`; `#ker(d)=1`, `#coker(d)=2`, `#P=2`, `#Q=1`, hence `1·2=2·1` | Nontrivial cokernel verifies the orientation of the count. |
| 4.15(b) geometric cut | Two standard affine charts of `P¹_κ`, `O`, constant-term cut `P=κ,Q=0` | `H⁰=κ,H¹=0,χ=1`; cardinalities give `q·1=q¹·1` | Dropping injectivity and using `P=0` would assert `q=1`; the cut hypotheses exclude it. |
| 4.16 Euler/window count | Constant rank-one Lie bundle over `P¹_(F₃)`, `j=2` | `p^χ p^((2j−1)d)=3·3³=81`; the two window factors are `3²·3²=81` | Exponent includes the Euler characteristic once. |
| 4.17 volume | Same constant elliptic curve, `j=2` and `j=4` | Each local index is `(4/3)·3^j`, respectively `12` and `108`; products `144` and `11664` equal `(16/3)·3^(2j−1)` | Normalizations agree with 4.13 and 4.16. |
| 4.18 soundness and geometric bijectivity | Formal multiplicative group in characteristic `2` | Squaring `1+u` gives `1+u²` and misses a linear coefficient; multiplication by `3` on the first congruence quotient is multiplication by `1` | Prime-to-p bijectivity has its necessary restriction; smooth lifting extends that quotient computation to the disk. |
| 4.19 near zero and torsion-free kernels | Constant nonzero torsion point and zero point | Nonzero point reduces to itself, so is absent from every positive congruence level; zero reduces to zero | For a constant family the localization kernel is already `0`; finite torsion is excluded uniformly as used by the general argument. |
| 4.20 p-primary and other primes | Element of order `8`, `p=2,N=3,r=3`; order `4`, `p=3,N=12,r=5` | `2³·3=24` kills order `8`, but `2²` does not; `3⁵·12=2916` kills order `4`. With `C=c=1,N=4,m=10000,r=96`, `r+N=100=√m` and `Cm²+c=100000001≤2^96` | Both prime cases and the room inequality have the advertised direction. |
| 4.21 instance | Zero family; constant elliptic family above | Zero family: quotient order `1`, killed subgroup `0`, localization kernel `0`; constant family at `j=2`: quotient order `144` | The assembler has the right values. Its eventual clause uses finite generation; the quantitative killing clause is separately quantified. |
| 4.25 arbitrary admissible slack | Constant elliptic family, `j=4`, slacks `0` and `1` | Both satisfy `3γ<4`; both give local index `108` and total `11664` | The new generalization does not change the volume when the admissibility hypothesis holds. |
| Family interface (R02) | Zero family with both generic fibres zero and identity cartesian squares | Intended dimensions `0,0`, volume `1`, rational-point groups `0`; available supplier section count for the cited `TransferToTheTorus §1.1` is `0` | Mathematics has a model, but the scheduled carrier is missing. A sourced definition, not a `Prop` placeholder, is needed. |

All 15 seeded locator checks were made against readable source text at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. For a formal source, the declaration and its enclosing hypotheses are the locator; it has no printed page or theorem number to check. The following are relative to `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/` in OAI26lib. The line numbers below are those of the cached, numbered source text, supplied only to make this report reproducible.

| Sampled target | Opened source locator | What the source actually supplies |
|---|---|---|
| 1.2 | `SelmerComplexes/Sequence.lean`, `globalClass`, `diffMap`, `low`; lines 37–68, 99–144 | Restrictions on H⁰, negative vanishing, the local quotient, and the exact low-degree sequence. |
| 1.3 | `SelmerComplexes/ConditionMap.lean`, `Preserves`, `Exact`, `ses`, `boundary`, `cup_boundary`; lines 41–43, 114–177 | Exactness on both rows and all local groups; the negative connecting sign; goodness and nonzero modulus on the cup identity. |
| 1.5 | `SelmerComplexes/Periodic.lean`, `coinv`, lines 23–30; `UnitLang.lean`, `artin`, `solve`, `unit_lang`, lines 23–24, 48–50, 113–116; `UnitSound.lean`, `units_sound`, from line 104 | Return-time and Lang hypotheses, `q>1`, `a≠0`, positive Frobenius iterate, order-zero units, then soundness. |
| 1.23 | `EtaleCohomology/HS.lean`, `Setup`, `Data`, `HS`, lines 39–79 | A class with qcqs finite-field setup, the stalk comparison and the good/mod-n conclusion. The README correctly presents its proof as an added target using the Frobenius-fibre supplier, not as a theorem proved in this file. |
| 2.6 | `Heights/Rat.lean`, `mappingA`, `mappingD`, `secA`, `secD`, `ratA`, `ratD`, lines 21–48; `Heights/Mapping.lean` | Néron mapping and section identifications for a family; both dual members occur. |
| 2.7 | `Heights/CalibrationSpec.lean`, `Calibration`, `HeightCalibration`, lines 24–48; `CalibrationProof.lean`, `locVal`, `toric`, `adds`, `frob`, `height`, `calibrate`, lines 105–205 | The four calibration laws and the instance with identity-model and rigidity assumptions. No claim of an assumption-free proof in that file is made. |
| 2.8 | `SelmerComplexes/Calibration.lean`, `Band`, `strip`, `lower`, `ses`, `exact`, `local_lifts`, lines 26–69, 98–137 | The normalized homomorphism, strip kernel, exact local conditions, and existence of lifts. |
| 2.24 | `Heights/CalibrationProof.lean`, especially `height`, `calibrate` and the instance, lines 147–205 | Supports the stated construction under its class inputs. The README's discharge of those inputs is a new route whose unavailable height supplier is listed below. |
| 3.11 | `SelmerComplexes/Assembler.lean`, `post`, `Low.tf`, `Low.assemble`, `Condition.assemble`, especially lines 87–97 | Assembles the exact sequence and the pairing with one integer working for every positive n; the sign is the negative compact dual. |
| 3.12 | `SelmerComplexes/Proof.lean`, instance, lines 38–40 | Explicit arguments include HeightCalibration, ShaOpen, HS, RigidTheory and Flat.Theory. The README retains the conditional instance and separately states the proposed discharge. |
| 4.13 | `SelmerFiltrations/Package.lean`, `Good`, `Package`, lines 26–43 | Soundness, near-zero, torsion-free kernel, finite quotient and volume; finite generation belongs to the eventual-good clause, not every clause. |
| 4.15 | `SelmerFiltrations/MVCut.lean`, `Cut`, `Cut.count`, `mv_cut`, lines 31–42, 121–126 | Kernel matching, injection/surjection, and the finite count; the geometric statement has the affine cover and cohomological hypotheses. |
| 4.18 | `SelmerFiltrations/Sound.lean`, `deep_sound`, `deep_geo_bij`, lines 24, 67–69 | Finite grid; the second theorem requires coprimality with p. |
| 4.19 | `SelmerFiltrations/Global.lean`, `deep_near`, `eventual_deep_loc`, `deep_torsFree`, lines 26–27, 52–63 | Near-zero, eventual exclusion of a nonzero global point, and torsion-free kernels using finite generation. |
| 4.21 | `SelmerFiltrations/SelmerFiltrations.lean`, `room`, `kill`, `killed_end`, instance, lines 22–24, 45–48, 63–66, 88 onward | The Néron class is an input of the instance; the room argument also covers the characteristic prime. |

Additional checks of source status: OAI26lib `SelmerComplexes/Package.lean`, lines 24–44, really has the common integer followed by `∀ n>0`, and `SelmerComplexes/Arithmetic.lean`, lines 21–27, has finite generation of the dual rational points. `Assembly/BirchSwinnertonDyer.lean` contains the named closed terms for HeightCalibration (317–321), Sel.Arithmetic (323–330), and Depth.Package (402–405). These were read, not compiled. The design's distinction between a source instance, a closed assembly term, and a native proof route is material and is preserved.

MilneADT's three locators were also opened: I, Proposition 3.8, printed pp. 46–47 (finite-residue-field component calculation, including Lang and henselian lifting); II, Lemma 5.5 and (5.5.1), printed pp. 201–202 (localization and passage to completions); III, Proposition 9.2 and its proof, printed pp. 295–296 (connected Néron localization over the full curve). The open-curve addition in the README supplies its own component-sequence derivation and does not falsely label the open-curve statement as the literal proposition in Milne. R01 concerns the inconsistent plan synopsis.

OAI26TCD, Definition 13.5, printed p. 64; Definition 13.6 and Lemma 13.7 with proof, pp. 65–67; and §§13.3–13.4.1, pp. 67–70, were compared with the provenance discussion. The treatment of the Weil fibre, local height terms and the later formal-curve step matches the comparison being made. These are provenance references, not alternative providers for a missing native family or frame.

Pinned-library audit: the manifest pins are Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. The following declarations were opened; source paths here are relative to the corresponding library repository.

| Library declaration or object | File and line at the pin | Relevant limit of the interface |
|---|---|---|
| `PowerSeries.exists_isUnit_mul_map_iterateFrobenius_eq` | `TauCeti/RingTheory/PowerSeries/Matrix/Frobenius.lean:128` | Algebraically closed field of prime characteristic, nonzero iterate, invertible matrix; its one-by-one specialization gives the stated unit equation. |
| `TauCeti.AlgebraicGeometry.Scheme.Modules.mayerVietorisSequence_exact` | `TauCeti/AlgebraicGeometry/Cohomology/MayerVietoris.lean:124` | Actual sheaf-module cohomology, not the formal source's opaque groups. |
| `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_of_two_le_of_isAffineOpen` | Same file, line 197 | Quasi-coherent module; two affine opens, affine intersection and cover; degree at least 2. |
| `AlgebraicGeometry.Scheme.Modules.subsingleton_cohomology_succ_of_isAffine` | `TauCeti/AlgebraicGeometry/Cohomology/Affine.lean:252` | Affineness and quasi-coherence provide positive-degree vanishing. |
| `TauCeti.AlgebraicGeometry.Scheme.Modules.Cohomology` | `TauCeti/AlgebraicGeometry/Cohomology/Basic.lean:73` | Small Zariski-site cohomology, indexed by natural numbers. |
| `AlgebraicGeometry.Scheme.Modules.eulerCharBelow` | `TauCeti/AlgebraicGeometry/Cohomology/EulerCharacteristic.lean:114` | Integer sum of signed finranks; finite dimensionality and a sufficient truncation are additional hypotheses, supplied by the cut argument. |
| `IsAlgClosed.exists_root`, `IsAlgClosed.exists_pow_nat_eq` | `Mathlib/FieldTheory/IsAlgClosed/Basic.lean:78`, line 81 | Polynomial-root and positive-power existence; nonzero root still needs the argument given in 1.5. |
| `CategoryTheory.Sheaf.H` | `Mathlib/CategoryTheory/Sites/SheafCohomology/Basic.lean:60` | Ext from the constant integers, natural-number degree; not a ready-made integer-graded Selmer frame. |
| Laurent series | `Mathlib/RingTheory/LaurentSeries.lean:100` | Hahn series with integer exponents; periodic coefficients are an additional subfield condition. |
| Subgroup index | `Mathlib/GroupTheory/Index.lean:56` | Cardinality of a quotient, with totalized infinite value zero; the roadmap proves finiteness before using positive index products. |
| Primary component | `Mathlib/GroupTheory/Torsion.lean:450` | Power torsion, with the additive version generated there; primality is a hypothesis of the depth result, not a hidden field of the carrier. |

The duplication search was by objects as well as names: Selmer mapping fibres and local conditions, height calibrations and Poincaré rows, connected Néron localization, congruence indices, and two-open cohomology. The existing matrix Lang and scheme Mayer–Vietoris theorems are cited and specialized, not planned again. The native lower-level objects do not supply the entire package for free. The source's `Package` structure is not a declaration in either pinned library.

The seven closest roadmaps were read at the permitted main or open heads. DivisorClassesOnSurfacesOverFiniteFieldsPartIII, pull request 8864, owns the sheaf of points and Sha over windows (§§1.2, 2.3, README lines 166 and 345–385). Its full-model injection does not duplicate the new connected-model component kernel. DivisorClassesOnSurfacesOverFiniteFieldsPartII, pull request 8589, owns its Picard/tangent comparisons and Jacobian retracts. DivisorClassesOnSurfacesOverFiniteFields, pull request 8015, owns the overarching Sha/BSD statements, including its Kato–Trihan route (§§4.2, 4.4, 5.3, 10.7); it does not supply the two-ended local-condition package. TwistedBundlesAndHermitianPencilsPartIV and PartV, pull requests 8224 and 8268, have different Frobenius-frame and extraction objects. TateShafarevichFiniteness on main treats its number-field Selmer and period bounds. RelativeJacobiansAndIntegralCurveModels on main owns integral curve models and its two-chart applications; the general cohomology theorem remains Tau Ceti's. No second copy of this roadmap on main, removed cited id, or conflicting revision of this roadmap was found.

Overlap check: read DivisorClassesOnSurfacesOverFiniteFieldsPartIII, DivisorClassesOnSurfacesOverFiniteFieldsPartII, TwistedBundlesAndHermitianPencilsPartV, DivisorClassesOnSurfacesOverFiniteFields, TwistedBundlesAndHermitianPencilsPartIV, TateShafarevichFiniteness, RelativeJacobiansAndIntegralCurveModels; Sha/window cohomology belongs to DivisorClassesOnSurfacesOverFiniteFieldsPartIII, Picard/tangent comparisons to PartII, the overarching BSD result to DivisorClassesOnSurfacesOverFiniteFields, and general scheme Mayer–Vietoris to Tau Ceti. No duplicate owner of this design's arithmetic/calibration/depth packages was found among them.

The resolved supplier content includes the following. An open addition is identified by its actual title as the README does; no fictitious section number is required of this design.

| Supplier opened | Section and evidence | Use supported |
|---|---|---|
| DivisorClassesOnSurfacesOverFiniteFieldsPartIII, pull request 8864 | §§1.1–1.2 and 2.3; `TauCetiRoadmap/DivisorClassesOnSurfacesOverFiniteFieldsPartIII/README.md:166`, 345–385 | Points, Sha and the distinction between conditions inside and outside the window. |
| Its addition to GaloisActionOnEtaleCohomology | §2.7, “The Frobenius fibre sequence over a finite field and rational descent of Picard groups”, README lines 295–339 at that head | Torsion/mod-n Frobenius comparison used in 1.23. |
| Its additions to SchemeAndStackFoundations | §§2.27–2.28, README lines 6746–6806 at that head | Henselian cohomology with the inverse-image sheaf; torsion above the non-torsion locus. These do not assert that every sheaf is determined by a single residue-field group. |
| Its addition to NeronModelsAndSemistableAbelianVarieties | §6.16, README lines 4134–4177 at that head | Localization over a regular one-dimensional Dedekind G-ring of finite type, including the open curves needed here. |
| RankGapsOnThickCrosses, pull request 7685 | “Godement cochains on the small étale site”, added SchemeAndStackFoundations §2.27, README lines 6897–6972 at that head | Functorial resolution, acyclicity and cohomology. Its prospective numeric collision with another addition is avoided by this design's title citation. |
| NeronModelsAndSemistableAbelianVarieties on main | §1.8, README lines 389–405; §§1.10, 2.1; §6.4b, lines 3559–3604 | Abelian schemes are Néron models; existence/base change and identity components. §6.4b is over number rings, so it is a comparison and construction input, not the already-written finite-field addition. |
| ReductiveGroupsPartII on main | §RG2.3.7, README lines 4871–4905 | Lang for smooth connected groups and the compatible-geometric-point proalgebraic form. |
| AbelianSchemesAndArithmeticModuli on main | §A0.3, README lines 284–309 | Rigidity over every base. |
| AbelianSchemesAndArithmeticModuliPartII on main | §F5.1, README lines 2844–2857 | Abelian-variety form of Lang. |
| SchemeAndStackFoundations on main | §§0.14, 1.15, 2.6, 2.15, README lines 1445, 3473, 4982, 5666 | Henselian lifting, representable torsors, affine quasi-coherent vanishing, and the étale-site ingredients. |
| Three readable board designs | `packages/CrystalsAndSyntomicWindows/design/README.md`, §§1.1, 2.3; `packages/AbelianDualityAndLifting/design/README.md`, §§1.1, 3.6; `packages/NeronModelsAndHeights/design/README.md`, §§1.1, 2.2, 2.3, 3.4 | These contain the fields/returning elements/tangent bases, groups/biextensions, and model/Lie/volume clauses cited here. Their absence from the main/open-roadmap resolver is not absence of text. |

The comparison-only references also resolve on main: SelmerIwasawaCohomology §2.21 (README line 743), ArithmeticGaloisDuality §D7.7 (6254), GrossZagierAndArithmeticHeights §1.1 (495), HeightsRationalPointsAndObstructions §§0.10 and 1.11 (290 and 805). Their number-field or polarized-function-field hypotheses explain why they are comparisons rather than substitutes for the native function-field package.

The sole `gaps` entry names NeronModelsAndSemistableAbelianVarieties, the existing Layer 6, and target 3.10 as its consumer. The README actually states the proposed addition under that supplier. It is general over a smooth projective geometrically connected curve and a dense open, not just the two-ended torus. No finding asks the design to write a supplier unit prematurely. The inconsistency within that entry is R01; the fact that the unit has not yet been appended to the supplier is not a defect.

The dependency checker returned exactly:

```text
candidate: FunctionFieldLeadingTermsPartII is not in the merge order yet; checked as if placed after CrystalsAndSyntomicWindows (the intake inserts it when its design is accepted)
depcheck: 179 roadmaps, 1076 edges, 0 problem(s)
```

There was no UPWARD or CYCLE line. This result cannot certify edges to roadmaps the checker cannot resolve. The section check reported 77 UNRESOLVED lines, all with the reason `no roadmap has that name`, and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. To keep the output legible, the table below transcribes every reported citation, grouped only where the same source line produced several messages. Each row expands to the exact output form `UNRESOLVED: TauCetiRoadmap/FunctionFieldLeadingTermsPartII/README.md:<line>: <roadmap> §<id>: no roadmap has that name`. Abbreviations are expanded in the key immediately below; they are not used as supplier citations by the design.

| Line | Reported roadmap and section(s) |
|---|---|
| 170 | CSVI §1.1; NH §1.1; TT §1.1 |
| 171 | CSVII §1.1 |
| 214 | CSVI §0.8; CSVI §1.1 |
| 216 | FF §5.18 |
| 266 | CSVI §1.1; FF §5.17; FF §5.18 |
| 308 | CS §1.1; CSVI §1.1 |
| 309 | FF §5.17 |
| 357 | CSVI §1.1; CSVII §2.3 |
| 358 | AT §1.5 |
| 393 | CSVI §0.8; CSVI §1.1 |
| 395 | FF §5.17 |
| 455 | NH §2.2; TT §1.1 |
| 509 | AL §3.6; TT §1.1 |
| 510 | AT §1.5; AT §3.9; NH §2.3; NHII §3.3 |
| 554 | AT §1.5; AT §2.8 |
| 555 | CSVI §1.1 |
| 595 | NH §2.2; NH §2.3; NHII §3.3 |
| 597 | AL §3.6 |
| 598 | AT §1.5; AT §3.9; CSVII §1.1 |
| 651 | AT §2.6; CSVI §1.1 |
| 652 | NHII §3.3; TT §1.1 |
| 689 | CSVII §1.1; NH §1.1 |
| 717 | AT §2.6; FF §5.18 |
| 763 | FF §5.18 |
| 764 | AL §3.6; AT §2.14 |
| 765 | AT §3.9; ATII §3.12 |
| 842 | CSVI §1.1; CSVII §1.1 |
| 843 | CS §2.3; NH §3.4 |
| 898 | CSVII §1.1 |
| 899 | AL §1.1; CSVII §2.2 |
| 943 | NH §3.4 |
| 995 | AL §1.1; CSVII §1.1; CSVII §2.2 |
| 996 | CS §2.3; NH §3.4 |
| 1024 | CSVII §1.1; NH §2.2; NH §3.4 |
| 1048 | CSVI §1.1; CSVII §1.1; CSVII §2.3 |
| 1071 | CSVII §1.1; CSVII §2.2; CSVII §2.3 |
| 1097 | CSVII §2.2 |
| 1126 | NH §2.2 |
| 1146 | CSVII §1.1; CSVII §2.3; CSVII §3.9 |

Key: CS = CrystalsAndSyntomicWindows; CSVI = CrystalsAndSyntomicWindowsPartVI; CSVII = CrystalsAndSyntomicWindowsPartVII; NH = NeronModelsAndHeights; NHII = NeronModelsAndHeightsPartII; TT = TransferToTheTorus; FF = FunctionFieldLeadingTerms; AT = AbelianDualityOnTori; ATII = AbelianDualityOnToriPartII; AL = AbelianDualityAndLifting.

The final two section-check lines were:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864 at f01f9a3)
sections: 77 finding(s) against a131bb5f3c34 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: arithmetic package, 8 clauses: family and rational points → TransferToTheTorus §1.1 (R02) and 2.6; sound/near-zero/torsion-free hypotheses → 1.1 and 3.9; good frame → 1.23 plus FunctionFieldLeadingTerms §5.18 (unavailable); low-degree exact sequence → 1.2; Sha term → 3.10, 3.10(b), DivisorClassesOnSurfacesOverFiniteFieldsPartIII §2.3 and the planned connected-Néron addition (R01); vanishing and split character dual → AbelianDualityOnTori §3.9 and its PartII §3.12 (unavailable); common integer and all-n cup identity → 2.24, 2.8, 1.3, 3.11; assembly → 3.12. Thus the clauses are named, but this is not an end-to-end certified supplier chain.

Downstream use: height calibration, 5 clauses: dual family and row extension → TransferToTheTorus §1.1 (R02), AbelianDualityAndLifting §3.6; chosen height → NeronModelsAndHeightsPartII §3.3 (unavailable); near-zero domain → 1.1; local additivity/Frobenius/toric laws → 2.7 and 2.24 using identity models; sum equal to the height → 2.24 and the pairing-by-local-orders addition assigned to NeronModelsAndHeightsPartII (unavailable). No replacement by an arbitrary scalar pairing is justified.

Downstream use: depth package, 6 clauses: family and tangent basis → TransferToTheTorus §1.1 (R02), CrystalsAndSyntomicWindows §2.3; actual deep groups → CrystalsAndSyntomicWindowsPartVII §1.1 (unavailable); quotient order → 4.14–4.17; eventual sound/near-zero/torsion-free conditions under finite generation → 4.18–4.19; every-prime quadratic-depth killing → 4.20; arbitrary admissible slack → 4.25 using CrystalsAndSyntomicWindowsPartVII §3.9 (unavailable). In particular the quantitative clause does not silently replace p-primary torsion by prime-to-p torsion.

Filed text: 22 sections compared; departures: R01 in the plan's synopsis of the localization input to filed §10; no departure found in the README's carriage of the 22 sections.

The detailed map is below. Every reference to the filed text in this table is to board issue 45411. “Reworded” includes replacing extraction-line citations by declaration locators, without changing status. Unavailable suppliers prevent certifying all proposed cross-roadmap renumberings; that limitation is recorded separately, rather than treated as proof that a different owner has been substituted.

| Filed section | Design location | Result |
|---|---|---|
| 1 | 1.1 | Reworded; near-zero condition retained. |
| 2 | 1.2 | Reworded; low-degree statement and maps retained. |
| 3 | 1.3 | Reworded; both exact rows and negative boundary retained. |
| 4 | 1.4 | Reworded; conditional HS status retained, with extra proof in 1.23. |
| 5 | 1.5 | Reworded; all three parts and hypotheses retained. |
| 6 | 2.6 | Reworded; both members of the dual family retained. |
| 7 | 2.7 | Reworded; the class and the source instance retain their different statuses. |
| 8 | 2.8 | Reworded; band, strip and local lifts retained. |
| 9 | 3.9 | Reworded; common integer precedes the quantifier over n. |
| 10 | 3.10 and 3.10(b) | README carries the local conditions; plan synopsis differs: R01. |
| 11 | 3.11 | Reworded; negative dual and all assembly inputs retained. |
| 12 | 3.12 | Reworded; conditional source instance retained alongside added discharge. |
| 13 | 4.13 | Reworded; finite-generation and every-prime clauses retained. |
| 14 | 4.14 | Reworded; levels, indices and strict slack inequality retained. |
| 15 | 4.15 | Reworded; algebraic and geometric cut statements retained. |
| 16 | 4.16 | Reworded; Lie/Euler/window calculation retained. |
| 17 | 4.17 | Reworded; two-end volume normalization retained. |
| 18 | 4.18 | Reworded; prime-to-p condition retained. |
| 19 | 4.19 | Reworded; eventual point exclusion and finite-generation use retained. |
| 20 | 4.20 | Reworded; p-primary case and quantitative bound retained. |
| 21 | 4.21 | Reworded; source instance and closed-term provenance retained. |
| 22 | Provenance, from README line 1191 | Moved; source assembly and paper comparison remain provenance. |

## Beyond the filed text

The design adds the proof of constant-field frame goodness (1.23), an intrinsic calibration construction (2.24), the unconditional Sha-window comparison (3.10(b)), discharge of the arithmetic instance's named inputs (3.12(b)), the explicit Néron-class discharge accompanying 4.21, and the all-admissible-slack target (4.25). It plans the general connected-Néron localization statement in the earlier supplier. These are additions beside the filed conditional/source-instance statements, not replacements for them. Their mathematical routes were read with the source and supplier limitations above; R01 concerns the plan's inaccurate synopsis of the new localization contract.

Source independence: 22 passages compared with 3 sources, including the 15 samples, five further numbered passages (1.4, 3.9, 3.10, 4.14, 4.20), the provenance discussion and the planned addition; no copied prose found. Largest share OAI26lib: 22 of 24 source-attribution blocks attached to targets, provenance or the addition (21 numbered-target blocks and one formal-library provenance block; the other two are the paper comparison and Milne addition), excluding conventions, bibliography and supplier cross-references. Its module organization and imports were compared with the roadmap's layers: independent dependency-driven grouping, not a transcription of a table of contents.

The order is forced by the uses of the low-degree sequence in condition maps, the calibration in the strip and assembler, and the index/cut/volume calculations in the depth instance. For example 1.2 → 1.3 → 2.8 → 3.12 and 4.14–4.16 → 4.17 → 4.21 are actual needs. The layers combine different source directories; Heights and SelmerComplexes are combined in Layer 2, while the new HS proof is placed with frame goodness. The source repository's README and module layout were readable; it is a formal library, not a book with chapter numbering. OAI26TCD's §§13.2–13.4 were also compared with the provenance, not used as a chapter-by-chapter roadmap. Common formulas and forced technical vocabulary are not counted as copied expression.

Research link: The two packages feed the torus and transfer stages of the function-field Birch–Swinnerton-Dyer argument, connected in the README and OpenAI (2026), OAI26TCD §13, to the Tate conjecture for divisors. Milne (2006), Arithmetic Duality Theorems III §9, supplies the classical connected-Néron and Sha localization background.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal development carrying these packages. They are arithmetic geometry; source class definitions and assembly terms were opened. The README and OAI26TCD §13 connect them to BSD and the Tate conjecture. Native scheme cohomology and matrix Lang provide existing lower rungs; publication objections covered by that decision are not reopened.

## Not verifiable

- No available README/head was supplied for FunctionFieldLeadingTerms, CrystalsAndSyntomicWindowsPartVI, CrystalsAndSyntomicWindowsPartVII, AbelianDualityOnTori, AbelianDualityOnToriPartII, or NeronModelsAndHeightsPartII. Their target material is not evidence that the cited design sections, declared interfaces and additions exist at a current head. I therefore cannot certify their individual section contents, numbering, mutual supply direction, or convention compatibility. TransferToTheTorus is separately actionable as R02, with its available target and missing section identified there.
- In particular, the native discharge of the calibration and duality classes in 2.24 and 3.12(b), and the all-slack adapter in 4.25, is not certified merely because the source's conditional theorems were readable. Source verification and supplier verification are different checks.
- No formal library was compiled. Reading the named source terms establishes their written hypotheses and conclusion, not successful kernel checking of the external repository. No Lean file was elaborated at the pins in this lane.
- No final Suggested.lean exists at this stage to test every sorried theorem, compare actual inferred binders, or audit imports and declared names. Those package checks remain real work for the next stage; no fake substitute theorem should be introduced to satisfy them.
- The identity of the other operator's pull-request author is not supplied, so an author-name comparison for personal mathematics cannot be completed. The visible mathematical sources identify OpenAI and J. S. Milne; the formal-source scope exception is applied only to material actually carried by the OpenAI development.

Automatic checks set aside as false positives: the `no roadmap has that name` messages for CrystalsAndSyntomicWindows, AbelianDualityAndLifting and NeronModelsAndHeights are false as assertions that their mathematical text is unavailable: their board design READMEs were read at the sections listed above. They are still not main/open-roadmap resolutions. No unresolved message for the six unavailable suppliers or TransferToTheTorus was dismissed as a successful citation, and no cycle/upward result was overridden. The declared connected-Néron addition is a planned addition, not an unwritten-gap finding.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "24ea1acb65874d45b20d0b1086240ce8e530b240", "job": "REV-DESIGN-FunctionFieldLeadingTermsPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
