Verdict: part-ii
Name: QuaternionicHermitianMatricesPartII
Base: QuaternionicHermitianMatrices
Owner: none

## Scope

QuaternionicHermitianMatrices, Part II: Hermitian matrices of finite support over the quaternions,
with their order, congruences, supports, determinants and positive cone.

The base is Part I of the same family. Its board target is `TARGET-QuaternionicHermitianMatrices`
(#45769). That target is filed and claimed, and is being triaged now. It has no design, package or
pull request yet, and it is not in `merge-order/ORDER.txt`. Part I plans the carrier: the matrices
Mat(ι, κ) over ℍ = `Quaternion ℝ` with finitely many nonzero entries, on arbitrary index sets, with
product, adjoint, real trace, partial identities, selection matrices, masks, the trace inner
product, entries in subrings, the complex projection and full rank. This part starts where Part I
stops. It takes Part I §§1–5 by filed section, as the filed paragraph "Taken from Part I" lists
them, and plans none of them again. Of Part I's general form (a real algebra with an involution and
a trace form) it uses nothing. The filed text
(`packages/QuaternionicHermitianMatricesPartII/filed.md`) is the specification. The report
(`reports/TARGET-QuaternionicHermitianMatricesPartII.md`) records the searches.

This roadmap owns general mathematics, all over ℍ:

- **The Hermitian matrices, the form and the order (filed §§1–2).** Herm(ι) is the set of A in
  Mat(ι, ι) with A* = A. The real form is A(x) = tr(x*Ax) on columns of finite support, and the
  Loewner order is A ≤ B when A(x) ≤ B(x) for all x. Also: congruences M*AM, MAM*, A_f and A|s,
  Hermitian parts, Gram matrices M*M and MM*, positive definiteness and positive definiteness on a
  finite s. The trace inner product, continuity, Cauchy–Schwarz for A ≥ 0, antisymmetry and
  closedness of the order, rank-one forms and the bound A ≤ ‖A‖·1. The order is shown to be
  Mathlib's Loewner order of the real endomorphisms x ↦ Ax (`LinearMap.instLoewnerPartialOrder`).
- **Supports and restriction (filed §3).** Entries in a subring. Supports, compression by 1_s, and
  congruence by a coisometry. Restriction to a finite s as a linear isometry that keeps order and
  trace, from the matrices supported on s onto Herm(s). The matrices 1_s, positive definiteness on
  s, and masks A_[s] for arbitrary s. The mixed term X ⋄ Y with the bound (Σ X_i)*(Σ X_i) ≤
  l·Σ X_i*X_i.
- **Inverses and determinants (filed §§4, 5, 7).** The inverse extended by 0 (`Ring.inverse`) on
  Mat(ι, ι), ι finite, with invertible ⟺ full column rank ⟺ full row rank. The definition of the
  Schur complement only: its rules belong to a later family part. The unsigned determinant
  det X = |D(X)|^(1/4), with D(X) the real determinant of x ↦ Xx on Col(ι). Also det⁺, the Gram
  determinant G(X) = det(X*X), and the signed complex determinant det_ℂ X = det π(X). Diagonal
  matrices Δ(d) and diag d. The comparisons: with the Dieudonné determinant of the library (§5(f)),
  with Mathlib's `Matrix.PosSemidef`/`PosDef`/Loewner order for complex entries (§5(g)), and with
  the reduced norm of the central simple real algebra Mat(ι, ι) (§5(h)).
- **The positive cone (filed §6).** Congruence and full rank. The equivalence of the three
  definitions of positive definiteness. Inversion: order reversal and the bounds
  ⟨x, y⟩² ≤ A(x)A⁻¹(y). Lower bounds ε·1 ≤ A. The open cone P with closure {A ≥ 0} and interior
  P = int{A ≥ 0}. Continuity of inversion, the statements on a finite subset s, the Gram
  determinant and full rank, and det⁺ with its rules. The comparison (§6(l)) with the Euclidean
  Jordan algebra Herm_n(ℍ) of EuclideanJordanAlgebras: ≥ 0 is its cone of squares, positive
  definite is its open cone Ω, and det is the absolute value of its spectral determinant.

**Boundaries.** This roadmap does not put a Hermitian matrix in diagonal form. Spectral theory
over ℍ is EuclideanJordanAlgebras §2.3, used only in the comparison §6(l), and no route of
§§1–7 uses eigenvalues. The rules of the Schur complement, coloured Hermitian matrices and widths,
primitive vectors and integral frames, graded ranks and block determinants, and regions and
capacity are left to the later family parts that the filed scope announces; none of them is filed
on the board yet. Not owned here: Schur complements and inertia over fields and commutative rings
(SchurComplementsAndInertia), the Dieudonné determinant (AlgebraicKTheory §2.3 and the library),
the reduced norm (ClassicalArithmeticCompletion §7.10), and the Jordan-algebra theory
(EuclideanJordanAlgebras).

**Organisation (binding on the design).** The filed §§1–7 are mathematical sections and form the
layers in the order their dependencies force. The filed text recommends the order: §§1–2, then §3
(independent of §4), then §§4, 5, 7, joined in §6. Two orderings must be fixed:

- the comparison in §1(e) uses §2(c)(i) and antisymmetry from §2(c)(iv), so it goes after §2(c),
  or into §2;
- §5(f) (Dieudonné) needs §7(a), (e), so diagonal matrices come before §5(f), or §5(f) moves after
  §7.

Neither is a cycle: §2(c) needs only the definitions of §1, and §7 needs only §§1–4. The filed §8
("what applies this part") is not a layer. It goes into the design's downstream-consumers and
provenance prose, with the M3 comparisons of §8(c). No consumer cites this part yet, so the ids
are free. Keeping the filed § numbers and clause letters as ids (new clauses take the next free
letter) is recommended, because the later family parts will be filed against them. §5 opens with
"ι is finite" while §5(g) is for any set: the design states (g) with its own hypothesis.

## Final targets

The four filed headlines (filed Scope paragraph), as filed:

- **(H1) Positive definiteness, filed §6(c).** Let ι be finite and A ∈ Herm(ι). The following are
  equivalent: A is positive definite (A(x) > 0 for every column x ≠ 0); A ≥ 0 and A is invertible
  in the ring Mat(ι, ι); A ≥ 0 and det A > 0.
- **(H2) The cone, filed §6(g).** Let ι be finite. In Herm(ι), with the norm of the trace inner
  product (for finite ι, the entrywise topology), the set P of positive definite matrices is open.
  Its closure is {A : A ≥ 0}, and the interior of {A : A ≥ 0} is P.
- **(H3) Congruence, filed §4(g).** Let ι, κ be finite with |ι| = |κ| and A ∈ Herm(ι). Then
  det(X*AX) = det A · G(X) for every X in Mat(ι, κ), and det(XAX*) = det A · G(X) for every X in
  Mat(κ, ι). Here G(X) = det(X*X) is the Gram determinant of the columns of X. For square X both
  equal det A · (det X)². Here det Y = |D(Y)|^(1/4), where D(Y) is the real determinant of
  x ↦ Yx on the columns, a real space of dimension 4 times the number of indices (filed §4(c), (h)).
- **(H4) Complex entries, filed §5(b), (d).** Let ι be finite. If X in Mat(ι, ι) has all entries in
  ℂ ⊂ ℍ, then det X = |det π(X)| and G(X) = |det π(X)|². Here π(X) is X read as a complex matrix and
  det is Mathlib's `Matrix.det`. If W ∈ Herm(ι) has complex entries, det π(W) is real and
  det W = |det π(W)|.

General forms beside the filed ones, for arbitrary index sets:

- **(H1′)** For every set ι, every finite s ⊆ ι and every A ∈ Herm(ι): A is positive definite on s
  exactly when A|s ≥ 0 and det(A|s) > 0. This is filed §3(e)(iii) composed with (H1) for Herm(s).
  (H1) is its case s = ι, for finite ι.
- **(H2′)** For every set ι and finite s ⊆ ι, the matrices that are positive definite on s form an
  open set in Herm(ι) (filed §6(i)(1)). It generalizes the openness clause of (H2).

Comparisons that the design keeps as stated targets (each filed "written here; T1"): the order is
Mathlib's Loewner order of x ↦ Ax (§1(e)); det is the Dieudonné determinant `TauCeti.dieudonneDet`
read by the norm, extended by 0 (§5(f)); for complex entries ≥, positive definiteness and ≤ are
Mathlib's `Matrix.PosSemidef`, `Matrix.PosDef` and `Matrix.instPartialOrder` (§5(g)); D(X) =
Nrd(X)² for the reduced norm (§5(h)); and the Jordan comparison (§6(l)).

The filed generality (ℍ, arbitrary index sets, finite support, finiteness only where said) is the
right one. ℝ and ℂ sit inside ℍ, and real and complex matrices enter as entries in a subring (Part
I §4(d); here §5(c), (g)). The determinant D(X)^(1/4) is specific to the real dimension 4 of ℍ, so no
wider coefficient algebra gives a better statement. One wider form is optional. Under the star
order on ℍ (q ≥ 0 when q is a nonnegative real), A ≥ 0 would be Mathlib's `Matrix.PosSemidef` of
a finite quaternionic matrix, which needs only `Ring`, `PartialOrder` and `StarRing`. Neither
Mathlib nor Tau Ceti has a partial order on ℍ, so the design may state this comparison only by
introducing that order locally, as a definition, not an instance.

## Suppliers

All on main except the base. No addition to any supplier is asked: every comparison is written in
this part.

- **QuaternionicHermitianMatrices (Part I, board target #45769, filed only).** §1 (1.1, 1.2, 1.4,
  1.6, 1.7, §1(a), (c)–(f)), §2(a)–(g) and its Remark (Mat(ι, ι) central simple of degree 2n),
  §3(a), (b), (d)–(i), §4(d)–(h), §5 (5.4, §5(a), (b)), as the filed paragraph "Taken from Part I"
  lists them. Cite by Part I's ids once its design fixes them.
- **EuclideanJordanAlgebras** §0.2 (the model Herm_n(ℍ)), §2.3 (frames, rank and spectral
  theorem), §2.4 (spectral determinant), §3.3 (cone of squares, Ω = int C = {x ≥ εe}) and §6.4
  (Herm_r(ℍ) has rank r, r ≥ 2): for §6(l), and as the comparison named in §6(g). EJA §6.4
  compares C and the Loewner order with Mathlib only for ℝ and ℂ, so the ℍ comparison §6(l) is new
  here.
- **AlgebraicKTheory** §2.3 (A2) (`dieudonne_determinant`, `kOne_divisionRing`, and its Check that
  ℍˣ/[ℍˣ, ℍˣ] ≅ ℝ_{>0} by the norm) and **KTheoryLowDegrees** §8.3 (the squared-norm normalization
  for ℍ: [2] has norm 4): for §5(f).
- **QuaternionicAnalysis** §1.2 (det L_a = ‖a‖⁴): for §7(e).
- **ClassicalArithmeticCompletion** §7.10 (the reduced norm of an Azumaya algebra of rank d² as the
  determinant after every faithfully flat splitting): for §5(h). Mat(ι, ι) is central simple over
  ℝ (Part I §2, Remark), hence Azumaya by Tau Ceti's `IsSimpleRing.isAzumaya`
  (Algebra/CentralSimple/Opposite.lean; a theorem, not an instance).
- **SchurComplementsAndInertia** (Conventions: Mathlib's inverse, 0 off units): for the convention
  of §4(b). A comparison only, since that roadmap works over commutative rings and RCLike fields.
- **GeometryOfNumbersAndQuadraticArithmetic** §2.8 (the side convention h(xa, yb) = conj(a)h(x,y)b):
  prose comparison only.
- **Tau Ceti** (all verified at the pin): `TauCeti.dieudonneDet`,
  `TauCeti.dieudonneDet_transvectionUnit`, `TauCeti.dieudonneDet_diagGL_mulSingle`,
  `TauCeti.hom_ext_of_elementarySubgroup_le_ker`, `TauCeti.elementarySubgroup_le_commutator_of_ne`
  (LinearAlgebra/Matrix/GeneralLinearGroup/DieudonneDeterminant.lean); `Quaternion.det_mul_apply`
  (Analysis/Quaternion/MulMap.lean); Algebra/CentralSimple/BaseChange.lean (simple base change),
  for §5(h).
- **Mathlib** (all verified at the pin): `Quaternion`, `Quaternion.ofComplex`, `Ring.inverse`,
  `IsStablyFiniteRing` (Data/Matrix/Mul; the division-ring instance in
  LinearAlgebra/FiniteDimensional/Basic), `LinearMap.det`, `Matrix.det`,
  `LinearMap.det_restrictScalars` (RingTheory/Norm/Transitivity), `Algebra.norm_complex_eq`
  (RingTheory/Complex), `NormedRing.inverse_continuousAt` (Analysis/Normed/Ring/Units),
  `LinearMap.IsPositive` and `LinearMap.instLoewnerPartialOrder`
  (Analysis/InnerProductSpace/Positive, for any real inner product space, no completeness),
  `LinearMap.BilinForm.apply_sq_le_of_symm` and `LinearMap.BilinForm.apply_apply_same_eq_zero_iff`
  (LinearAlgebra/SesquilinearForm/Basic), `Matrix.PosSemidef` and `Matrix.PosDef` (tested on
  vectors of finite support, any index type; LinearAlgebra/Matrix/PosDef), `Matrix.instPartialOrder`
  (Analysis/Matrix/Order, scope `MatrixOrder`), `Matrix.diagonal`, `Matrix.submatrix`.

## Consumers

No roadmap, open pull request, board package or open board target cites this part by name or by its
objects yet (see the report). The planned consumers are:

- the four later parts of the family that the filed scope announces: coloured Hermitian matrices
  and their widths, primitive vectors, integral frames and the block calculus (which takes the
  Schur complement of §4(b)), graded ranks and block determinants, and regions of Hermitian
  matrices and their capacity. None of them is filed on the board yet;
- per filed §8(b), the roadmaps on sections of line bundles on products of elliptic curves and on
  objects indexed by Hermitian matrices and their volumes. These would use congruence and the order
  (§§1–2), supports (§3), and det, det⁺ and the Gram determinant (§§4, 6). They form the route that
  the filing names towards RankAndOrderOfVanishing. No such target cites this part yet.

## Sources

- **OAI26lib**: the collection's Lean development, `openai/math`, folder
  lean/OAI/NumberTheory/BSD/RADCOM/HMat (Defs, Analysis, Basic, Support, Mask, Cross, Det, DetBasic,
  Complex, Positive, Diag). Read at commit 25d68c0 from the authors' repository (Apache-2.0;
  licence class author-page; certified). The filed line locators match that commit; spot checks
  are in the report. The design cites it by file and declaration name, never by line.
  Machine-written and not refereed: text for definitions and routes only.
- **OAI26RHE** (M3): OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric
  powers*, December 19, 2026 edition, the same repository, paper.pdf (author-page; certified).
  Definition 6.60 (p. 581), Definition 8.4 (p. 819), Proposition 8.13 (p. 827), Section 9.4
  (pp. 895–897), Definition 9.17 (p. 897). These are used for the comparisons of filed §8(c) only,
  never as route inputs.
- Both are recorded in `packages/QuaternionicHermitianMatricesPartII/sources.toml` (`sources check`:
  0 problems). No book or paper is cited in the filing. The standard facts (Cauchy–Schwarz for
  positive semidefinite forms, the Loewner order, continuity of inversion) are Mathlib's. Nothing
  is missing, and no `needs-references.toml` was written.

## Risks

- **The base is not designed yet.** Part I was claimed for triage at the same time as this job.
  Part II's design depends on Part I's carrier (finite-support matrices, rows and columns, the
  trace inner product, selection matrices, masks, full rank) and on Part I's final ids. The design
  of this part should follow Part I's design. Until then it cites Part I by filed § and keeps every
  Part I object off its own sections. Part I's universe choice (the Lean has index sets in `Type`)
  carries over; a general library prefers arbitrary universes.
- **Suggested.lean has no carrier in the pinned libraries.** Mathlib and Tau Ceti have no
  finite-support matrices over arbitrary index sets, no order or positivity for quaternionic
  matrices (Mathlib's `Matrix.PosSemidef` needs a `PartialOrder ℍ`, which neither library has), and
  no quaternionic matrix determinant. All four headlines are on finite index sets, where Mat(ι, ι)
  is Mathlib's `Matrix ι ι ℍ` (Part I §2(a)). So they can be stated against Mathlib alone, with
  simple local definitions:
  - the form Re(star x ⬝ᵥ A *ᵥ x);
  - ≥ 0 and positive definiteness;
  - det from `LinearMap.det` of the ℝ-linear map x ↦ A *ᵥ x on ι → ℍ (`Matrix.mulVec_smul` with
    `SMulCommClass ℝ ℍ ℍ`);
  - complex entries as the image of `Matrix ι ι ℂ` under `Quaternion.ofComplex`;
  - the cone in `selfAdjoint (Matrix ι ι ℍ)`.

  The design must not try to import Part I's Lean.
- **Comparisons rest on planned theory.** §6(l) rests on EuclideanJordanAlgebras §§2.3, 2.4, 6.4,
  and §5(h) on ClassicalArithmeticCompletion §7.10. These are roadmap targets, not library
  theorems. Both comparisons are "written here", and no other statement's route may depend on them.
  The filed routes respect this: §6(g) uses no eigenvalues.
- **Forward citations inside the filing** (§1(e) → §2(c), §5(f) → §7). These are orderings to fix
  in the design, not cycles.
- **Nearest neighbours, not merged.** GeometryOfPositiveForms (blocked design) has the real cone
  P(n), its affine-invariant distance and order reversal of inversion. EuclideanJordanAlgebras has
  Herm_n(ℍ) as a Jordan algebra. SchurComplementsAndInertia has congruence over commutative rings.
  Each has other objects or another carrier. Where this part's statement specializes one of theirs
  or is specialized by one, the design cites the other by section, in prose.
