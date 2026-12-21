# Review of DimensionModulesAndDefinableSubspacesPartII (pull request #7646 at 754ae5c)
**Verdict:** needs changes

**Summary.** Changes are needed because the proof route in §13.2 asserts a substitution criterion that fails for formulas with nonidentity output matrices. Restricting that sentence to box formulas repairs it; the stated theorem already has that restriction. There are two small corrections to the pull-request summary and no format notes. The maintainers have settled scope; no further human decision is requested.

## R01 (P2) — Empty equations do not force a serving substitution to equal the map it serves.

The route to §13.2(a), in `TauCetiRoadmap/DimensionModulesAndDefinableSubspacesPartII/README.md`, line 497, gives an implementer a false criterion: “Without equations, θ serves t exactly when θ = t.” Over ℚ, take a singleton label set, one variable and one free variable in each formula, no equations, output matrices p = (1), p′ = (2), and t = (1). Both stacked matrices are surjective. The substitution θ = (1/2) is label-increasing and serves t because p′θ = 2·(1/2) = 1 = tp, although θ ≠ t. Conversely, θ = t does not serve t, since 2 ≠ 1.

Replace that sentence with: “For box formulas, both output matrices are identities, so θ serves t exactly when θ = t.” The box-formula conclusion in §13.2(a) needs no change.

## C01 — The pull-request summary omits the positive-length hypothesis for change of scalars.

The opening `roadmap-summary` block says “subquotients of any real length become strict calculi over new scalars, and dimension modules when complete”. The construction in §12.3, README line 383, assumes m > 0 and divides the shifted value by m; §12.4 retains that hypothesis. At length zero the family is a singleton in each arity, and the zero normalization cannot give the required value 1 at the arity-one greatest object. Replace “any real length” with “positive real length” in this sentence. The length-zero subquotients of §12.1 remain part of the roadmap.

## C02 — Negative log volumes and the absence of endpoints are already allowed by the cited source.

The `roadmap-summary` block attributes these to the generalizations: “log-volume functions may be negative and are realised without least or greatest subspaces”. LSABC26, `src/New/Foundations/RankModule/LogVolume.lean`, `LogVolume` and `lattice` (source lines 151–169 and 307), already use real values without positivity and construct a valued module without endpoint assumptions. Its `val_mapSup_box`, line 336, gives the realization formula in that setting.

Replace the last sentence of that block's generality paragraph with: “Localisations and positive real subquotient lengths generalise the source; the log-volume realisation retains its allowance for negative values and absence of least or greatest subspaces.”

## Verified sound

The four headline groups in the opening overview are extension and reductions from generators; completion and its universal property; positive-length subquotients and their completeness; log-volume realization and symmetries. The seven theorem declarations cover their statable forms. The docstring identifies the omitted uniqueness statement on the constructed formula completion; the pins do not supply that construction. All 26 elaborated declaration types were compared with the README: no required section binder disappeared.

In the table, values are for the stated test instances, not claims that finite testing proves the general results. The equations use the README's normalizations.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| Calculus axioms and relative operations | All 16 matrices and 25 subspace pairs in 𝔽₂² | 400 modular identities agree; independent lines: 2 + 0 = 1 + 1 | Dimension satisfies modularity; dimension squared gives 4 ≠ 2 | none |
| Distance, strictness, value shifts | Distinct lines in 𝔽₂²; value shifted by 5·arity | d = 2·2 − 1 − 1 = 2; shifted d = 2·12 − 11 − 11 = 2 | Shift preserves distance | none |
| Products, boxes, empty arity | Field calculus; arities 0, 1, 2 | Empty box dimension 0; diagonal line differs from K × K, dimensions 1 ≠ 2 | Inclusion/projection laws distinguish boxes | none |
| Labelled formulas and formula values | Equation x + y = 0, output x over 𝔽₂ | Stacked rank 2, equation rank 1, output subspace dimension 1 = 2 − 1 | Surjectivity and difference formula agree | none |
| 9.1 isometry and relative value | Identity with shifted values; constant map to greatest object | Identity: differences 1 = 1, distances 1 = 1; constant: 0 ≠ 1 | Value-difference assumption excludes constant map | none |
| 9.2 extension and uniqueness | Products A × A in normalized K²; coordinate swap | Distance of either coordinate line from 0 and K² is 1/2; swap sends Ke₁ to Ke₂ | Nondensity permits distinct extensions | none |
| 9.2 relative-preimage preservation | Reduction modulo π; A = K, t = π, B = 0 | r(A ∩ π⁻¹0) = 0; rA ∩ 0⁻¹rB = k | General reduction need not satisfy extension hypothesis | none |
| 9.3 formula-indexed extension | Trivial calculus; empty labels over a nonzero ring | Trivial distances 0 = 0; empty labels force V = E = ι = ∅ | Density fails in positive arity for empty labels | none |
| 10.1 extended operations and metric | DVR lattices π²O, π⁵O; zero-valued field calculus | d = 2·(−2) − (−2) − (−5) = 3; zero-valued d(0,K) = 0 | Completion identifies zero-distance objects | none |
| 10.1 associativity | Identity matrices; coordinate lines in 𝔽₂²; Z = 0 | (Ke₁ + Ke₂) + 0 = 𝔽₂² = Ke₁ + (Ke₂ + 0) | Both operations have the stated orientation | none |
| 10.2 completion and strictification | Zero-valued field calculus; dyadic sequence | 0 and K become one point; 0, 1/4, 5/16, 21/64 tend to 1/3 | Separation and completion perform different tasks | none |
| 10.3 strict and complete cases | Finite field calculus; zero-valued nonstrict calculus | Finite completion preserves each subspace; zero-valued hom( K,0 ) gains 1 after collapse | Strictness is needed for reflecting hom membership | none |
| 10.4 endpoints and normalization | Dimension calculus; arity-dependent shift c₁ = 0, c₂ = 1 | Arity-one endpoints 0,1; shifted arity-two endpoints 1,3 instead of 0,2 | Endpoints alone do not imply dimension normalization | none |
| 10.5 universal property | Complete finite field calculus; incomplete dyadic target | Identity extension preserves values 0,1; missing dyadic limit would require value 1/3 | Completeness cannot be omitted | none |
| 10.6 measured-system comparison | Normalized field calculus, arity one | δ(0,K) = 1 = d(0,K); both masses 1 | Canonical comparison has unit scale | none |
| 11.1 generator reduction | K to normalized K², A ↦ A × A | Normalized value of K² is 2/2 = 1 = dim K; zero gives 0 = 0 | Generator-value condition fixes normalization | none |
| 11.1 excluded generator choice | Replace V by a line in normalized K² | val₀(V) = 1/2 ≠ 1 = val₀(K) | Hypothesis rejects the wrong reduction | none |
| 11.2 equivariance | Coordinate swap on doubled subspaces | swap(A × A) = A × A = r(A) | Dense formula agreement gives the claimed equality | none |
| 12.1 length and annihilator | ℤ/4 calculus, interval [2M,M], arities 0,1,2 | Family sizes 1,2,5; length 1/2; annihilator 2ℤ | Real length need not be integral | none |
| 12.1 zero-length boundary | Singleton family in every arity | val greatest − val least = 0; annihilator = R | Defined boundary is excluded from normalization | none |
| 12.2 annihilator matrices | ℤ/4 to 2ℤ/4; coefficients 2 and 1 | 2M ⊆ 2M; M ⊄ 2M; lifts 1 and 3 differ by 2 | Entrywise annihilator criterion has correct direction | none |
| 12.3 scalar change and metric | [2M,M], m = 1/2; one and two coordinates | Values (1−1/2)/(1/2)=1, (2−1)/(1/2)=2; distance (1/2)/(1/2)=1 | Positive normalization agrees in both arities | none |
| 12.3 lift independence | Two lifts 1 and 3 modulo 2 | Difference 2 lies in 2ℤ; induced matrix actions on the quotient agree | No ring-homomorphism property of the lift is required | none |
| 12.4 dimension-module completeness | Finite ℤ/4 families; dyadic countercontrol | Normalized quotient dimensions in arity two: 0,1,1,1,2; dyadic limit 1/3 absent | Family completeness supplies the needed limit | none |
| 12.5 exact maps and actions | GL₂(𝔽₂) ≅ S₃ on a bounded field family; lattice translation | Products act as gh; π sends least πⁿO to πⁿ⁺¹O with value −n−1 ≠ −n | Nonabelian action works; nonstabilizing map excluded | none |
| 13.1 (V1)–(V3) | vol = −number of rows; block sizes 1 and 1 | V1: −1 ≤ −1; V2: −2 ≤ −2; V3: −2 = −1−1 | Positivity is not required | none |
| 13.1 row count and label direction | Delete row-count hypothesis; labels 0 < 1 | Empty target would give 0 ≤ −1; reversed identity label map would give 1 ≤ 0 | Both restrictions exclude false inequalities | none |
| 13.1 zero rows and zero ring | Empty output; all matrices over the zero ring | Empty-row volume 0; arity-n volume Cn; C(n+m)=Cn+Cm | Degenerate inputs retain the stated laws | none |
| 13.1 auxiliary comparisons | Surjective triangular block; equal kernels of (1) and (2) over ℚ | Determinant of [[1,u],[0,1]] is 1; both kernels 0; their volumes agree | Right-inverse route has the needed surjectivity | none |
| 13.2(a) proof route, R01 | Empty equations, p=1, p′=2, t=1, θ=1/2 over ℚ | p′θ=1=tp, but θ=1/2≠1=t; θ=t gives 2≠1 | Criterion fails outside box formulas | Restrict sentence to boxes |
| 13.2(b)–(d) formula volumes | Rank of columns labelled 1; two box(1) formulas over 𝔽₂ | Image volume 1; preimage volume 2−1=1; total 2=1+1; box(0)≤box(1): 0≤1 | Modularity and monotonicity agree | none |
| 13.3 calculus of formulas | Distinct equivalent formulas; constant C per row | Distance 0 between distinct presentations; C(E+ι)−CE=Cι | Calculus need not be strict before completion | none |
| 13.4 realization | Diagonal subspace of 𝔽₂²; constant C=−1 | Output (s ∣ 1), labels (1,0,0), has volume 1=dimension diagonal; constant arity-two value −2=−2 | Both positive and negative models agree | none |
| 13.5 symmetry and sign | Weighted-basis volume, labels −2,1; translation by 3 | vol(1,1)=1; shifted volume 4=1+3; U(−2) moves to U(1) | Shift has positive sign | none |
| 13.5 composition and inverse | Translations 2 and 3; inverse −3; constant-volume model | (a+3)+2=a+5; (a+3)−3=a; constant model d=0 | Monoid/group laws and trivial action agree | none |
| Pull-request summary, C01 | Length-zero singleton subquotient | Normalized top value 0/0=0 in Lean, required dimension value 1 | Description needs m>0 | Say positive real length |
| Pull-request generality, C02 | Source LogVolume with C=−1 | Source V1–V3 give −1≤−1 and −2=−1−1 | Negative values already allowed | Correct attribution |

- Source checks: all 15 seeded targets and the other 6 sections read; all 20 target source-attribution paragraphs checked against 7 legal source files at commit 6b1a33c. Source files use declaration locators, not printed pages.
- Source anchors: LSABC26 `Completion.lean`, `ValuedModule.exists_extension_of_denseRange`, `completionHom`, `Premodule.completion`, `toSub`; `GeneratedHom.lean`, `RankModule.exists_reduction`; `Subquotient.lean`, `Subquotient`, `valuedModule`, `rankModule`, `action`; `LogVolume.lean`, `LogVolume`, `PPFormula.hom`, `premodule`, `lattice`, `exists_action`. The additional generality is supplied by the displayed routes and supplier sections, not attributed to stronger source theorems.
- Pinned library checks: `Mathlib/Topology/UniformSpace/Completion.lean` lines 302, 326, 373, 394–407, 430–447, 583–596; `Mathlib/Topology/MetricSpace/Completion.lean` lines 59,153; `Mathlib/Topology/UniformSpace/UniformEmbedding.lean` lines 292,437–503. Completion, density and extension hypotheses were opened and compared.
- Pinned library checks: `Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean` lines 329,347; `Mathlib/Data/Matrix/Basis.lean` line 179; `Mathlib/RingTheory/Ideal/Quotient/Defs.lean` lines 83,111–124; localization definitions, continuous-map extensionality, complete-set lemmas, matrix blocks and actions also opened. Tau Ceti's `TauCeti/Algebra/Module/Submodule/Quotient.lean` supplies ordinary submodule quotients, not the family construction here.
- Lean checks: direct elaboration succeeded with exactly 7 `sorry` warnings; all 26 `#check @name` probes succeeded. None of the 7 targets closed by `rfl`, `simp` or `infer_instance`; library near-matches supply only ingredients, not these headlines.
- Computations: all 400 finite-field modularity cases agreed; ℤ/4 subgroup enumeration gave counts 1,3,15 and interval counts 1,2,5 in arities 0,1,2. The rational counterexample in R01 was also verified by Lean arithmetic.
- Automatic checks: all supplied checks passed, including the targeted build, dependency, section and supplier-gap checks. Independent dependency and section runs passed; outputs are below. No automatic failure was set aside.
- Change audit: this is a new roadmap, with 3 new files and no outside-folder change; `core = true` is present. No fingerprint classification is required. The earlier review stopped at scope and had no mathematical findings to carry forward.

Supplier citations below resolve to the supplying sections at the open heads, not to recollected numbering. Each row gives the source heading's line in `TauCetiRoadmap/<supplier>/README.md`. The final rows cover additional citations in Checks and ownership/contracts.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.1 | DimensionModulesAndDefinableSubspaces §3.1 | #7645, README line 274 | yes | Lattice and identity relative preimage |
| 9.1 | DimensionModulesAndDefinableSubspaces §4.1 | #7645, README line 389 | yes | Relative value and distance |
| 9.2 | DimensionModulesAndDefinableSubspaces §1.2 | #7645, README line 104 | yes | Pseudometric, contraction and completeness |
| 9.2 | DimensionModulesAndDefinableSubspaces §4.1 | #7645, README line 389 | yes | Relative value and distance |
| 9.2 | DimensionModulesAndDefinableSubspaces §7.1 | #7645, README line 696 | yes | Laxness criterion |
| 9.2 | DimensionModulesAndDefinableSubspaces §7.2 | #7645, README line 719 | yes | Reductions and Lipschitz bound |
| 9.3 | DimensionModulesAndDefinableSubspaces §3.1 | #7645, README line 274 | yes | Lattice and identity relative preimage |
| 9.3 | DimensionModulesAndDefinableSubspaces §4.1 | #7645, README line 389 | yes | Relative value and distance |
| 9.3 | DimensionModulesAndDefinableSubspaces §8.1 | #7645, README line 799 | yes | Formulas and their operations |
| 10.1 | DimensionModulesAndDefinableSubspaces §1.1 | #7645, README line 56 | yes | Calculus axioms and relative-operation rules |
| 10.1 | DimensionModulesAndDefinableSubspaces §1.2 | #7645, README line 104 | yes | Pseudometric, contraction and completeness |
| 10.2 | DimensionModulesAndDefinableSubspaces §1.1 | #7645, README line 56 | yes | Calculus axioms and relative-operation rules |
| 10.2 | DimensionModulesAndDefinableSubspaces §1.2 | #7645, README line 104 | yes | Pseudometric, contraction and completeness |
| 10.2 | DimensionModulesAndDefinableSubspaces §2.1 | #7645, README line 156 | yes | Strictness |
| 10.3 | DimensionModulesAndDefinableSubspaces §3.3 | #7645, README line 315 | yes | Rules for matrix operations |
| 10.3 | DimensionModulesAndDefinableSubspaces §4.1 | #7645, README line 389 | yes | Relative value and distance |
| 10.3 | DimensionModulesAndDefinableSubspaces §7.3 | #7645, README line 739 | yes | Exact maps and actions |
| 10.4 | DimensionModulesAndDefinableSubspaces §1.1 | #7645, README line 56 | yes | Calculus axioms and relative-operation rules |
| 10.4 | DimensionModulesAndDefinableSubspaces §1.3 | #7645, README line 131 | yes | Products |
| 10.4 | DimensionModulesAndDefinableSubspaces §6.1 | #7645, README line 620 | yes | Dimension-module axioms |
| 10.5 | DimensionModulesAndDefinableSubspaces §1.2 | #7645, README line 104 | yes | Pseudometric, contraction and completeness |
| 10.5 | DimensionModulesAndDefinableSubspaces §3.1 | #7645, README line 274 | yes | Lattice and identity relative preimage |
| 10.5 | DimensionModulesAndDefinableSubspaces §4.1 | #7645, README line 389 | yes | Relative value and distance |
| 10.5 | DimensionModulesAndDefinableSubspaces §7.2 | #7645, README line 719 | yes | Reductions and Lipschitz bound |
| 10.6 | DimensionModulesAndDefinableSubspaces §3.4 | #7645, README line 333 | yes | Endpoints from arity one |
| 10.6 | DimensionModulesAndDefinableSubspaces §5.1 | #7645, README line 539 | yes | Associated submodule system |
| 10.6 | DimensionModulesAndDefinableSubspaces §5.2 | #7645, README line 558 | yes | Measured system and completeness |
| 11.1 | DimensionModulesAndDefinableSubspaces §3.2 | #7645, README line 293 | yes | Boxes and their hom criterion |
| 11.1 | DimensionModulesAndDefinableSubspaces §4.6 | #7645, README line 495 | yes | Mass and shifted value formulas |
| 11.1 | DimensionModulesAndDefinableSubspaces §8.2 | #7645, README line 825 | yes | Formula evaluation and value formula |
| 11.1 | DimensionModulesAndDefinableSubspaces §8.3 | #7645, README line 851 | yes | Definable subspaces |
| 11.1 | DimensionModulesAndDefinableSubspaces §8.5 | #7645, README line 894 | yes | Clearing localization denominators |
| 11.2 | DimensionModulesAndDefinableSubspaces §7.2 | #7645, README line 719 | yes | Reductions and Lipschitz bound |
| 11.2 | DimensionModulesAndDefinableSubspaces §7.3 | #7645, README line 739 | yes | Exact maps and actions |
| 11.2 | DimensionModulesAndDefinableSubspaces §8.2 | #7645, README line 825 | yes | Formula evaluation and value formula |
| 11.2 | DimensionModulesAndDefinableSubspaces §8.4 | #7645, README line 873 | yes | Transport of formulas |
| 12.1 | DimensionModulesAndDefinableSubspaces §1.1 | #7645, README line 56 | yes | Calculus axioms and relative-operation rules |
| 12.1 | DimensionModulesAndDefinableSubspaces §2.1 | #7645, README line 156 | yes | Strictness |
| 12.1 | DimensionModulesAndDefinableSubspaces §3.4 | #7645, README line 333 | yes | Endpoints from arity one |
| 12.1 | DimensionModulesAndDefinableSubspaces §4.6 | #7645, README line 495 | yes | Mass and shifted value formulas |
| 12.2 | DimensionModulesAndDefinableSubspaces §1.1 | #7645, README line 56 | yes | Calculus axioms and relative-operation rules |
| 12.2 | DimensionModulesAndDefinableSubspaces §3.3 | #7645, README line 315 | yes | Rules for matrix operations |
| 12.3 | DimensionModulesAndDefinableSubspaces §1.1 | #7645, README line 56 | yes | Calculus axioms and relative-operation rules |
| 12.3 | DimensionModulesAndDefinableSubspaces §2.1 | #7645, README line 156 | yes | Strictness |
| 12.3 | DimensionModulesAndDefinableSubspaces §3.1 | #7645, README line 274 | yes | Lattice and identity relative preimage |
| 12.3 | DimensionModulesAndDefinableSubspaces §4.1 | #7645, README line 389 | yes | Relative value and distance |
| 12.4 | DimensionModulesAndDefinableSubspaces §1.2 | #7645, README line 104 | yes | Pseudometric, contraction and completeness |
| 12.4 | DimensionModulesAndDefinableSubspaces §6.1 | #7645, README line 620 | yes | Dimension-module axioms |
| 12.5 | DimensionModulesAndDefinableSubspaces §7.3 | #7645, README line 739 | yes | Exact maps and actions |
| 13.2 | DimensionModulesAndDefinableSubspaces §8.1 | #7645, README line 799 | yes | Formulas and their operations |
| 13.3 | DimensionModulesAndDefinableSubspaces §1.1 | #7645, README line 56 | yes | Calculus axioms and relative-operation rules |
| 13.3 | DimensionModulesAndDefinableSubspaces §8.1 | #7645, README line 799 | yes | Formulas and their operations |
| 13.4 | DimensionModulesAndDefinableSubspaces §3.2 | #7645, README line 293 | yes | Boxes and their hom criterion |
| 13.4 | DimensionModulesAndDefinableSubspaces §8.1 | #7645, README line 799 | yes | Formulas and their operations |
| 13.5 | DimensionModulesAndDefinableSubspaces §7.3 | #7645, README line 739 | yes | Exact maps and actions |
| 13.5 | DimensionModulesAndDefinableSubspaces §8.1 | #7645, README line 799 | yes | Formulas and their operations |
| 10.6 | ContinuousRankLatticesAndFiltrations §9.3 | #6941, README line 779 | yes | Submodule-system morphisms |
| 10.6 | ContinuousRankLatticesAndFiltrations §10.1 | #6941, README line 833 | yes | Strict complete measured systems |
| 10.6 | ContinuousRankLatticesAndFiltrations §11.6 | #6941, README line 1057 | yes | Completion and universal property |
| 13.1 | RealisationOfMatrixRankFunctionals §1.1 | #7014, README line 65 | yes | Label-increasing matrices |
| 13.2 | RealisationOfMatrixRankFunctionals §1.1 | #7014, README line 65 | yes | Label-increasing matrices |
| Checks and contracts | DimensionModulesAndDefinableSubspaces §5.3 | #7645, README line 582 | yes | Calculus from finite measured system |
| Checks and contracts | DimensionModulesAndDefinableSubspaces §6.2 | #7645, README line 652 | yes | Normalized finite-mass systems |
| 12.4 Check | ContinuousRankLatticesAndFiltrations §12.3 | #6941, README line 1129 | yes | Measured-system subquotients |
| 13.1 Checks | RealisationOfMatrixRankFunctionals §6.1 | #7014, README line 498 | yes | One-sided functionals |
| 13.1 Checks | RealisationOfMatrixRankFunctionals §6.2 | #7014, README line 525 | yes | Diagonal equality |
| Scope | RealisationOfMatrixRankFunctionals §6.6 | #7014, README line 628 | yes | Realization in finite-mass systems |
| 12.4 Check | LatticeSystemsWithRealScalingAndPlaces §3.2 | #7030, README line 300 | yes | Log index |
| 12.4 Check | LatticeSystemsWithRealScalingAndPlaces §4.1 | #7030, README line 371 | yes | Closed systems |
| 12.4 Check | LatticeSystemsWithRealScalingAndPlaces §4.2 | #7030, README line 397 | yes | Prime and trivial scalar conditions |
| 12.4 Check | LatticeSystemsWithRealScalingAndPlaces §9.1 | #7030, README line 761 | yes | Reduction of mass one |
| 12.4 Check | LatticeSystemsWithRealScalingAndPlaces §9.3 | #7030, README line 802 | yes | Coefficient rings of the reduction |
| Scope | LatticeSystemsWithRealScalingAndPlaces §12 | #7030, README line 990 | yes | Places |

Resolved 73 section-use rows above, including every external *Needs:* item. Repeated Check citations to the same sections were also compared; they use the test calculi and normalizations stated there.

Downstream use: completion with universal extension (overview and §10.5), 6 clauses: calculus and distance → DimensionModulesAndDefinableSubspaces §§1.1–1.2; complete strict target → §10.2; dense canonical map preserving operations and values → §§10.1–10.2; formula for maps respecting preimages and differences → §9.1; unique extension → §§9.2 and 10.5; comparison with measured systems → §10.6 and DimensionModulesAndDefinableSubspaces §§5.1–5.2 and ContinuousRankLatticesAndFiltrations §11.6.

Downstream use: positive-length scalar-changed dimension module (overview, §§12.3–12.4), 6 clauses: nonempty operation-closed family → §12.1; arity-one endpoints and positive mass → §§12.1 and 12.3; annihilator ideal → §§12.1–12.2; ring map to the quotient and lift independence → §12.3 and Mathlib `Ideal.Quotient.mk`; strict normalized calculus → §12.3; complete family gives dimension module → §12.4. The Lean signatures explicitly retain strictness, positive mass, the annihilator characterization and the lift equation.

Downstream use: log-volume realization with symmetries (overview and consumer LogVolumesOfLabelledMatricesAndTheirModels), 7 clauses: nonempty preordered labels and (V1)–(V3) → §13.1; formula calculus → §§13.2–13.3 and DimensionModulesAndDefinableSubspaces §8.1; strict complete realization → §13.4(a); increasing generators and boxes → §13.4(b)–(c); matrix volume identity and label-increasing maps → §13.4(d)–(e); exact monoid action and value shift → §13.5; uniqueness on formula images → §§9.3 and 13.5. The consumer's convex-volume specialization adds laws to this input rather than changing it.

A scratch elaboration extracted the strict complete realization and its increasing arity-one generators from `LogVolumeFunction.exists_realisation`. It needed an explicit universe level for the action quantified in the unused last conjunct; it needed no additional mathematical hypothesis. The other headline signatures elaborate with the stated scalar, completeness and finiteness hypotheses. The canonical formula-calculus operations needed for the uniqueness clause are still constructions, as the docstring explains.

Dependency-check output:

```text
depcheck: 62 roadmaps, 224 edges, 0 problem(s)
```

Section-check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DimensionModulesAndDefinableSubspaces (#7645 at e84eda9); ContinuousRankLatticesAndFiltrations (#6941 at 6bd1b31); RealisationOfMatrixRankFunctionals (#7014 at dda98bc)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read DimensionModulesAndDefinableSubspaces (#7645), LatticeSystemsAtAPlaceAndIntegralStructures (#7650), LogVolumesOfLabelledMatricesAndTheirModelsPartII (#7647), LogVolumesOfLabelledMatricesAndTheirModels (#7653), and RealisationOfMatrixRankFunctionals (#7014), comprising all names in the three closest-roadmap lists. DimensionModulesAndDefinableSubspaces owns the basic calculus and formulas; this Part II owns their completion, generic subquotients and log-volume realization. RealisationOfMatrixRankFunctionals owns label-increasing matrices and one-sided functionals; the two LogVolumes roadmaps consume the generic realization and own convex specializations and comparisons. LatticeSystemsAtAPlaceAndIntegralStructures owns place-specific rays and windows. ContinuousRankLatticesAndFiltrations owns measured-system completion; §10.6 compares it with this more general calculus construction. Searches of main, the supplied open heads and board packages found no second owner or duplicate folder.

Source independence: 25 passages compared with 1 work, LSABC26, across 7 source files; no copied nonmathematical wording or reused table was found. LSABC26 accounts for all 20 target source-attribution paragraphs. Its repository overview and source-file organization were compared with the layers: extension precedes completion here, while it follows completion in the source file; generators use extension, and log-volume realization and symmetries use both formula calculus and completion. These dependencies (§§11.1, 13.4, 13.5) account for the order; no source chapter arrangement is reproduced.

Research link: LSABC26's README credits Alpöge et al. (2026) and its LogVolume module connects this realization to arithmetic Gaussian geometry. The roadmap's downstream section supplies convex log-volume models. This connection is supported by the source development and the README, not by an independently verified refereed publication.

Scope: in scope by a maintainers' decision — Decision 1 (“Roadmaps whose headline targets and central notions”), as applied by the maintainers' explicit ruling on this pull request, admits this arithmetic Gaussian geometry development. LSABC26 is an unrefereed Lean repository, not a journal publication. Its named authors and owner differ from CBirkbeck. The field is algebra; native matrices, completions and the named calculus supplier provide the starting objects.

## Not verifiable

- none; all required source texts were legally accessible. The source is not refereed, which is covered by the scope ruling rather than treated as missing evidence.

## Source issues

- none

## For the human reviewers

- none
