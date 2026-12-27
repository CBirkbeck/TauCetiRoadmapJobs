# Triage report: TARGET-QuaternionicHermitianMatricesPartII (board issue #45770)

**Verdict: `part-ii` on QuaternionicHermitianMatrices (Part I), name
QuaternionicHermitianMatricesPartII.** The target is the second of six filed parts of one family. It
continues Part I in the same direction: Part I builds the finite-support matrices, Part II the
Hermitian ones with their order, determinants and positive cone. No roadmap on main, open roadmap
pull request, board package or open board target plans these objects. Every supplier it names is on
main and states what the filing says it states.

## 1. Consolidation with the open board targets and designs

I compared the target with every open target and design listed in the brief, by object: Hermitian
matrices over ℍ, a Loewner order, a positive cone, an unsigned or Dieudonné-type determinant, Schur
complements, Gram determinants.

- **TARGET-QuaternionicHermitianMatrices (#45769)** is this family's Part I. It is filed and was
  claimed for `TARGET-QuaternionicHermitianMatrices` by another worker at 2026-12-27T10:53Z. Its
  body (read with `gh issue view`, saved in scratch) scopes Part I to the carrier: §1 algebra, §2
  coordinates/selection/masks with the Remark on the reduced trace, §3 inner product, §4 entries
  and the complex projection, §5 rank (definition only). It states nothing about Hermitian
  matrices, the order or determinants. So this is the base, not an overlap: verdict part-ii, not
  merge.
- **DESIGN-GeometryOfPositiveForms (#47315, blocked)**, `packages/GeometryOfPositiveForms/target.md`.
  It covers real positive definite matrices P(n), the affine-invariant distance, geodesics, the
  Loewner order and its reversal by inversion, frames modulo GL_n(ℤ), and nonstandard points. The
  carrier (real symmetric matrices, Mathlib's `MatrixOrder`) and the theorems (metric geometry,
  comparison theorems) differ. Only order reversal by inversion has a counterpart here (§6(d)), over
  ℍ. That is a shared area, not a second plan of the same theory: no merge.
- FrobeniusShearsOnGrids (transfers of real positive definite forms) and SimultaneousTranslatedFlags
  (Gram remainders) share only vocabulary. I searched the open board issues with
  `gh search issues` for "quaternion", "Loewner" and "positive definite Hermitian". The only other
  hit is StabilityOfCocyclesOnExchangeableArrays (#45984), which names matrix algebras over ℝ, ℂ
  and ℍ as examples of its list of axioms (k). Not an overlap.

## 2. Is it planned already? (ownership searches)

`roadmaps grep` over main and the 555 open roadmap pull requests:

- `-i 'quaternionic hermitian|hermitian matri[a-z]* over (the )?(quaternions|ℍ)|Herm_n\(ℍ\)|…'`
  (59 hits). The hits that are not from the five mega-PRs are:
  - quaternionic Hermitian structures on Euclidean spaces (HyperkahlerAndQuaternionKahlerGeometryDictionary
    §0.1, PR #6774);
  - the form on ℍ^{m+1} for Sp(m, 1) (RealSemisimpleLieGroups, PR #6774);
  - quaternionic hermitian lattices over orders (GeometryOfNumbersAndQuadraticArithmetic §2.8);
  - quaternionic Hermitian forms, listed as *outside* HermitianFormsAndLattices;
  - and passing mentions (StringOrientation, ExceptionalThetaCorrespondencesForG2,
    MetaplecticAutomorphicForms, ReductiveGroupsPartII, GeneralizedCohomology unitary quaternionic
    matrices).

  None has a Loewner order, a positive cone or a determinant of quaternionic matrices.
- `-i 'study determinant|moore determinant|quaternionic determinant|determinant of a quaternion(ic)? matri'`:
  the only hits are the finite-field Moore determinant (PolynomialsOverFiniteFields,
  K3SurfacesAndSymplecticBoundedness, LocalGainOfThetaChains, …) and Pan's quaternionic
  determinant of Galois representations. Neither is this object.
- `'QuaternionicHermitianMatrices'`: no match on main or in any open pull request. The name is
  free. The board's `packages/` has only this folder, and `board-packages-index.txt` lists no
  package under review.

The named supplier sections, read on main:

- **EuclideanJordanAlgebras** §0.2 has the model Herm_n(K) for K = ℝ, ℂ, ℍ via `Matrix.IsHermitian`.
  §2.3 has rank and the frame spectral theorem, §2.4 the spectral determinant, §3.3 the cone of
  squares with Ω = int C = {x ≥ εe} and C the closure of Ω, and §6.4 that Herm_r(ℍ) has rank r and
  d = 4. §6.4 compares C, det and ≤ with Mathlib (`PosSemidef`, matrix determinant, Loewner order)
  **only for ℝ and ℂ**. Over ℍ nothing compares the Jordan cone with x*Ax ≥ 0 or the spectral
  determinant with a matrix determinant. So §6(l) here is new, and (H2) is the elementary
  finite-support statement whose Jordan form EJA §3.3 plans. The filing cites EJA §3.3 for this and
  keeps its own route.
- **SchurComplementsAndInertia** (Conventions) works over commutative rings and RCLike fields. Its
  `schurCompl` uses Mathlib's inverse, which is 0 off units. Nothing there is over ℍ.
- **AlgebraicKTheory** §2.3 (A2) has `dieudonne_determinant` and `kOne_divisionRing`. Its Check
  records ℍˣ/[ℍˣ, ℍˣ] ≅ ℝ_{>0} by the norm. **KTheoryLowDegrees** §8.3 uses that, "with the
  squared-norm normalization made explicit … [2] has norm 4". This matches filed §5(f): (det X)² is
  the squared-norm reading.
- **QuaternionicAnalysis** §1.2 states det L_a = det R_a = ‖a‖⁴.
- **ClassicalArithmeticCompletion** §7.10 constructs the reduced norm for an Azumaya algebra of
  rank d² over any commutative ring. Mat_n(ℍ) is central simple over ℝ, of degree 2n (Part I §2,
  Remark). Tau Ceti's `IsSimpleRing.isAzumaya` (Algebra/CentralSimple/Opposite.lean:173, a theorem,
  not an instance) makes a finite-dimensional central simple algebra Azumaya over its field. So
  §7.10 applies with A = ℝ. Mathlib's `IsAzumaya.matrix` covers only matrices over the base ring
  itself, so it is not the one to cite.
- **GeometryOfNumbersAndQuadraticArithmetic** §2.8 has h(xa, yb) = star(a)h(x, y)b on right
  modules. This is a prose comparison only.
- **Open pull requests that change these suppliers** (`roadmaps overlaps`, then `roadmaps show
  --pr`) keep the cited sections:
  - ClassicalArithmeticCompletion §7.10 at #2772, #6810 and #9131;
  - EuclideanJordanAlgebras §§0.2, 2.3, 2.4, 3.3, 6.4 at #4629 and #6810;
  - AlgebraicKTheory §2.3 at #2772 and #6810;
  - KTheoryLowDegrees §8.3 at #6810 and #8458;
  - QuaternionicAnalysis §1.2 at #6810;
  - SchurComplementsAndInertia's Conventions with the `schurCompl` convention at #5447 and #6810.
    The `roadmaps overlaps` run for SchurComplementsAndInertia hit the background time limit and
    was stopped, so I found its pull requests with `roadmaps grep` on its title instead.

  The ids these pull requests drop are not cited here: KTheoryLowDegrees 0.16,
  EffectiveDiophantineMethods 0.13, GammaBetaAndLaplaceIntegralsOnMatrixCones 0.12,
  QuantumFoundations 0.11, SchemeKTheoryOperations 0.18/0.19, DifferentialGeometry 0.10 and
  GlobalHolomorphicFunctions 0.08.

Pinned libraries:

- Mathlib has no partial order or `StarOrderedRing` on ℍ. I grepped for instances mentioning
  `Quaternion` with `StarOrderedRing`/`PartialOrder`. So `Matrix.PosSemidef` over ℍ (which needs
  `Ring`, `PartialOrder`, `StarRing`) is not available.
- Tau Ceti files mentioning ℍ with `PosSemidef`/`PosDef`/`PartialOrder`/`IsHermitian`:
  SU2/Adjoint (complex), Quaternion/NormForm (quadratic forms) and the Clifford files. None has an
  order on quaternionic matrices.
- Tau Ceti's quaternionic-matrix files (Analysis/Quaternion/UnitaryMatrix, Analysis/Matrix/
  UnitaryGroup/Quaternion, Algebra/Quaternion/ComplexMatrix with `Quaternion.toComplexMatrix` and
  `det_toComplexMatrix`, Topology/Algebra/Quaternion/…) cover unitary groups, Householder maps and
  the 2 × 2 complex matrix of one quaternion. None has the order, the positive cone or the
  determinant of an n × n quaternionic matrix.

**Conclusion:** not a duplicate. Part II owns its statements. The comparisons §§1(e), 5(f)–(h),
6(l) connect them to Mathlib, the Dieudonné determinant, the reduced norm and the Jordan algebra.

## 3. Declarations named by the filing (all checked at the pins)

| Name | Where | Finding |
| --- | --- | --- |
| `TauCeti.dieudonneDet` | Tau Ceti LinearAlgebra/Matrix/GeneralLinearGroup/DieudonneDeterminant.lean:380 | `GL n D →* Group.Abelianization Dˣ`, any `Fintype n`, division ring D |
| `dieudonneDet_transvectionUnit` | same, :409 | value 1 on elementary matrices |
| `dieudonneDet_diagGL_mulSingle` | same, :418 | value `of d` on diag(1,…,d,…,1) |
| `hom_ext_of_elementarySubgroup_le_ker` | same, :521 | needs an index `i : n` (ι nonempty; the filing treats ι = ∅ apart) |
| `elementarySubgroup_le_commutator_of_ne` | same, :530 | needs a ≠ 0, 1 (a = 2 in ℍ) |
| `Quaternion.det_mul_apply` | Tau Ceti Analysis/Quaternion/MulMap.lean:52 | det L_a = ‖a‖⁴ |
| Algebra/CentralSimple/BaseChange.lean | Tau Ceti | present |
| `LinearMap.det_restrictScalars` | Mathlib RingTheory/Norm/Transitivity.lean:175 | present |
| `Algebra.norm_complex_eq` | Mathlib RingTheory/Complex.lean:45 | present |
| `NormedRing.inverse_continuousAt` | Mathlib Analysis/Normed/Ring/Units.lean:183 | needs `HasSummableGeomSeries` (complete normed ring) |
| `LinearMap.IsPositive`, `LinearMap.instLoewnerPartialOrder` | Mathlib Analysis/InnerProductSpace/Positive.lean:61, :168 | any real/complex inner product space; no completeness |
| `LinearMap.BilinForm.apply_sq_le_of_symm`, `apply_apply_same_eq_zero_iff` | Mathlib LinearAlgebra/SesquilinearForm/Basic.lean:810, :831 | present |
| `IsStablyFiniteRing` | Mathlib Data/Matrix/Mul.lean:606; division-ring instance LinearAlgebra/FiniteDimensional/Basic.lean:329 | present |
| `Matrix.PosSemidef`, `Matrix.PosDef` | Mathlib LinearAlgebra/Matrix/PosDef.lean:63, :177 | tested on `n →₀ R`, any index type, as the filing says |
| `Matrix.instPartialOrder` | Mathlib Analysis/Matrix/Order.lean:75 | RCLike, scoped `MatrixOrder` |
| `Quaternion.ofComplex` | Mathlib Analysis/Quaternion.lean:145 | `ℂ →ₐ[ℝ] ℍ` |

## 4. Consumers

- `gh search issues` for "QuaternionicHermitianMatrices", "quaternionic Hermitian" and "Hermitian
  matrices over the quaternions" in the board repository returns only #45769 and #45770 (and two
  closed, unrelated issues).
- `roadmaps grep 'QuaternionicHermitianMatrices'`: no match.
- No board package's target or design mentions "matrix width" or "Hermitian width".
- The packages mentioning "products of elliptic curves" (AbelianSurfacesModularity,
  DivisorClassesOnSurfacesOverFiniteFields I/II, K3SurfacesAndSymplecticBoundedness) do not use
  quaternionic Hermitian matrices.

So the consumers are planned only: the family's Parts III–VI, none filed, and the unnamed roadmaps
of filed §8(b). The target says "plans" for them.

## 5. Sources and locators

- OAI26lib, `openai/math` at commit 25d68c071b48, lean/OAI/NumberTheory/BSD/RADCOM/HMat/: I read
  Defs, Det, DetBasic, Positive, Complex and Diag through the sources service. Defs.lean is the
  manifest file. In the extraction, a file line N is extraction line N + 4. The filed locators match
  this commit:
  - Defs.lean:10 (structure HMat) = OAI26lib line 14;
  - :230 (tr) = line 234;
  - :252 (the preorder lifted from quad) = line 256;
  - Det.lean:100 (gdet, the square root of the square root of |det colMap|) = line 104;
  - :135 (schur) = line 139;
  - :139 (det) = line 143;
  - :149 (detP) = line 153;
  - :197 (vol, the Gram determinant) = line 201;
  - Complex.lean:72–139 (halves … vol_complex) = lines 76–143;
  - :236 (complexDet_pull) = line 240, the signed identity of §5(e);
  - Positive.lean:90–97 (posDef_iff_nonneg_and_isUnit, posDef_iff_nonneg_and_det_pos) = lines
    94–101;
  - :167 (isOpen_posDef) = line 171;
  - :195–217 (closure_posDef, interior_nonneg) = lines 199–221;
  - DetBasic.lean:205 (det_pull, under Nat.card ι = Nat.card κ) = line 209;
  - :238–250 (continuous_vol … vol_mul) = lines 242–254.
- OAI26RHE (M3), paper.pdf at the same commit. In the cached extraction the printed page equals the
  page position (the running head at OAI26RHE line 41647 reads 819). I found:
  - Definition 6.60 at line 29598 (p. 581);
  - Definition 8.4 at line 41665 (p. 819);
  - Proposition 8.13 "Quaternionic contractions" at line 42056 (p. 827);
  - Section 9.4 "Quaternionic changes of variables" from line 45502 (p. 895), with the
    Cauchy–Schwarz step at line 45578 (p. 897);
  - Definition 9.17 at line 45587 (p. 897).

  These are the numbers filed §8(c) gives.
- `packages/QuaternionicHermitianMatricesPartII/sources.toml` records both keys, reusing the keys
  the family's other manifests use. Authors, title and short version notes were added by hand.
  `sources check`: 0 problems. Nothing is missing, and no `needs-references.toml` was written.

## 6. Checks of the filed mathematics

I recomputed these and found no error:

- the Checks of §§1–7: the empty index set; [a] at [q]; f : {1,2} → {1}; diag(1,−1) for
  §2(c)(iii); the support counterexamples of §3(g) and §3(e)(ii); M = (1, 0) for §3(d); D([q]) =
  ‖q‖⁴;
- equal cardinality in §4(g): X*AX = 0 against 1 · 2;
- [j] and the Hermitian W with rows (0, j), (−j, 0) for §5. W² = 1 and π(W) = 0;
- t ≥ 0 in §6(k)(3); the column (1, 0) for §6(k)(5); Δ(i)Δ(j) = [k];
- the route of §5(g): x*Wx = z*Wz + (z*Ww)j − j(w*Wz) − j(w*Ww)j, whose real part is
  z*Wz + w*Ww;
- §5(h) at n = 1: Nrd(q) = ‖q‖², D = ‖q‖⁴;
- §6(l): c_i c_j = 0 from c_i ∘ c_j = 0; each V_i = c_i·Col(ι) is a right ℍ-module, so its real
  dimension is a multiple of 4, and n frame members force every dim V_i = 4.

Points for the design (in the target's Scope and Risks):

1. The comparison of §1(e) cites §2(c)(i), (iv), and §5(f) needs §7(a), (e). These are forward
   references to reorder, not cycles.
2. §5 opens "ι is finite" but §5(g) is for any set.
3. §8 is prose for the consumers and provenance sections, not a layer.

## 7. Generality

The filed generality is kept: ℍ, arbitrary index sets, finite support, finiteness only where
stated. ℝ and ℂ enter as subrings of ℍ, and D^(1/4) is tied to dim ℍ = 4. Two general forms are
added beside the finite-ι headlines:

- (H1′): positive definiteness on a finite s via A|s ≥ 0 and det(A|s) > 0, for any ι;
- (H2′): openness of positive definiteness on s, for any ι (filed §6(i)(1)).

The comparison with Mathlib's `Matrix.PosSemidef` over ℍ under the star order is optional, since
neither library has that order.

## 8. Untrusted text

Nothing in the issue bodies, roadmaps or fetched files asked for an action outside this job.
