Verdict: design
Name: FunctionFieldLeadingTerms
Base: none
Owner: none

## Scope

FunctionFieldLeadingTerms is Part I of a four-part roadmap in the function-field family around
DivisorClassesOnSurfacesOverFiniteFields (DIV, roadmap PR #8015). Parts II–IV are the open board
targets TARGET-FunctionFieldLeadingTermsPartII (#45411), PartIII (#45412) and PartIV (#45413). They
hold other mathematics: the Selmer arithmetic of sound conditions and deep conditions (II), window
traces at the characteristic and the probe calculus (III), and Euler products, the sign and the
statement over every base (IV). Each cites this part by its filed `§N(x)` (Consumers), so they are
consumers and are not merged here. No other open target or design plans the theory of this part
(report, §1).

Like its siblings (TransferToTheTorus, AbelianDualityOnTori and CrystalsAndSyntomicWindowsPartVI,
all triaged on this board), it restates statements of the formal library OAI26lib in the shape that
library gives them, each with a route through the tree. Its subject is the incomplete L-function of
an abelian scheme over the torus `𝕋_p = Spec 𝔽_p[T, T⁻¹]`, which runs over the points of the torus
only, in the variable `z = p^(1−s)`. The part covers:
- this L-function as a fraction of polynomials over `ℚ`, with its ghost components and its `ℓ`-adic
  reading at the probes `1 + ℓ^m`;
- the collection's two cells, a functorial two-term form of the finite-coefficient trace formula on
  `𝕋_p`;
- lattice towers and the length of a square of matrices modulo `ℓ^n`;
- the twisted length test, which turns a difference of lengths of twisted fixed points on the
  Selmer frame of a condition into the `ℓ`-adic valuation of the L-function at `1 + ℓ^m`.
Throughout, `ℓ ≠ p`, except where the filing says otherwise.

**What this part owns.** The layers are those filed, named by their mathematics:

- **Layer 1, fractions and the two classes on the torus (filed §§1–5).**
  - §1: the calculus of ghost components, as filed (b): multiplicativity, maps, cross-equality
    against equality of series, and Newton's recurrence. Also (c), uniqueness from ghost components
    in characteristic zero.
  - §2: the determinant fraction `det(1 − X·A)`, with `gh_n = −tr(A^n)`.
  - §3: the lead calculus (non-vanishing, products, inverses, maps, evaluation), the `ℓ`-adic
    reading of a lead at `1 + ℓ^m` (b), and the growth bound (c).
  - §4: descent of rationality along a field map, from ghost components.
  - §5: two classes (as definitions):
    - (a) the class of rationality on the torus;
    - (b) the class of the sign.
- **Layer 2, the two cells (filed §§6–8).**
  - §6: traces modulo `n` and functors with an operator.
  - §7: fixed points of powers of Frobenius, fibre models and compact models, cells for `(p, ℓ)`,
    the bounds and bridge classes, and the class of cells.
  - §8: `𝕋_p(𝔽_(p^r))` as the Frobenius-fixed geometric points.
- **Layer 3, lattices and lengths (filed §§9–11).**
  - §9: lattice towers, sheaf lattices and coordinates.
  - §10: inversion cost and the length of a square.
  - §11: lengths for two cells.
- **Layer 4, the tower of `ℓ^n`-torsion and rationality (filed §§12–15).**
  - §12: readiness and the sheaf lattice of torsion, with its compact and fibre models.
  - §13: fibre traces.
  - §14: the moment identity.
  - §15: rationality on the torus, with the remark (b) comparing with the classical Euler product.
- **Layer 5, the twisted length test (filed §§16–21).**
  - §16: the test.
  - §17: fibre frames, shifts, products and goodness.
  - §18: the wide frame of a condition.
  - §19: the comparison of a Selmer frame with compact cohomology of the `ℓ^n`-torsion.
  - §20: the class of the twisted length test and its instance.
  - §21: the comparison with the manuscript, as prose.
- **The general forms G0–G4** (Final targets).
- **No addition to any roadmap.** The filing asks for none, and none is needed (Suppliers).

**Boundaries.** Each item below is imported by name and id and never planned again. While a
supplier is board-only, use the ids its triage fixed (re-read them at design time).

- *TransferToTheTorus (DESIGN #45527; filed `§1(a)–(f)` = 1.1–1.6).*
  - 1.1: families over the window.
  - 1.2: fractions, with product, inverse, map, cross-equality, the series, the logarithmic
    derivative, the ghost components, evaluation over a field, and leads with their existence and
    uniqueness.
  - 1.3: trace sums and the predicate `IsL` in the variable `z = p^(1−s)`.

  The filed §1(a) says this part "defines" the series, the logarithmic derivative and the ghost
  components (LF/Defs.lean). The TransferToTheTorus triage gave those definitions, and the
  existence and uniqueness of leads, to TransferToTheTorus, which is earlier in the order. So here
  §1(a) and the existence and uniqueness clauses of §3(a) are recalled. §1(b), (c) and the other
  clauses of §3(a) are this part's.
- *NeronModelsAndHeights (DESIGN #45513).* 1.1(a), (b): `G_p`, the torus and its two ends, and
  the window of the line.
- *NeronModelsAndHeightsPartII (DESIGN #45529).*
  - 1.1(a): the Frobenius polynomial of a commutative group over a finite field, and its trace;
  - 1.1(b): the theorem for a group, in six clauses;
  - 1.1(c): the Frobenius-polynomial hypothesis;
  - 1.1(d): its consequences.
- *CrystalsAndSyntomicWindows (DESIGN #45528).* 1.1(a): `k_p`, the geometric rings `G_p^g` and
  `L_p^g`, and `φ`.
- *CrystalsAndSyntomicWindowsPartVI (DESIGN #45610).* 1.1, clause letters kept:
  - (a)–(d): complexes and fibres with their signs, frames and good frames, maps and short exact
    sequences of frames with the two cases of goodness, and the point frame;
  - (e): banks, cospans and pockets, with their complexes;
  - (f): the pockets of a commutative group;
  - (g): conditions and sound conditions;
  - (h): the frame of a condition;
  - (i): the compact frame.
- *AbelianDualityOnTori (DESIGN #45616; filed `§N` = minor id `N`).*
  - 1.1(a)–(c): the geometric torus, pockets and the compact frame, recalled there;
  - 1.2(a): lisse sheaves;
  - 1.3(a)–(d): pulling, tameness for `n`, and the tame class, which is a theorem there (1.3(d));
  - 2.7(b): torsion with supports;
  - G3: the comparison of the compact complex of a pulling pocket with étale compact support, with
    its addition A1 at EtaleCohomologyFoundations §F.2.5.
- *AbelianDualityAndLifting (DESIGN #45481).* 1.1: commutative groups and abelian schemes in the
  library's sense, and Addition 6 (multiplication by an invertible integer on a smooth group is
  étale).
- *DivisorClassesOnSurfacesOverFiniteFieldsPartIII (PR #8864).* 1.2(a)–(c): the étale sheaf `A_s`
  of a commutative group, its sections and stalks, functoriality, and pull-back over a morphism.
- *Prose only.*
  - DIV §10.7(a) (the filed "top §12(a)"). DIV proves it through Kato–Trihan (DIV §5.3), is earlier
    in the order, and cites nothing of this family. The link runs through
    FunctionFieldLeadingTermsPartIV §10.
  - The proof of the class of the sign (FunctionFieldLeadingTermsPartIV §9) is a consumer's.
  - The closed terms in OAI26lib Assembly/BirchSwinnertonDyer.lean.

**Stale filed citations** (each checked; report, §3). The design must use the right column:

| Filed | Use |
|---|---|
| "DIV-III §2(a)": the library's étale site, arrows over a morphism, `H⁰` | Mathlib's small étale site, as DIV-III works; arrows over `f` as in DIV-III 1.2(c) |
| "DIV-III §2(b)": commutative groups, abelian varieties | AbelianDualityAndLifting 1.1 |
| "DIV-III §2(c)": the sheaf of points `A_s` | DIV-III 1.2(a)–(c) |
| "top §12(a)" | DIV §10.7(a), prose only |
| §7 Bounds (iv), `i = 0`: "the vanishing … stated by no section" | EtaleDualityAndPerverseSheaves §0.6(b): `H⁰_c(X, F) = 0` for lcc `F` on a smooth connected affine `X` over a separably closed field |
| §7(e), "the comparison of DAS I §1 (Comparison)" | AbelianDualityOnTori G3 and its A1 |
| "DAS I §§1–3, 7" | AbelianDualityOnTori 1.1–1.3, 2.7 |
| "CSW VI §1(x)" | CrystalsAndSyntomicWindowsPartVI 1.1(x) |
| "NH I §1", "NH II §1(x)", "TransferToTheTorus §1(x)" | the ids under Boundaries |
| "MS l.n" (manuscript lines) | the printed numbers: Theorem 1.2 (p. 2), Definition 13.5 (p. 64), Lemma 13.12 (p. 70). The PDF prints no line numbers |

**What the pinned libraries already state.** Three filed sections are corollaries of Tau Ceti
declarations, and one filed gap is a section on main. The sections keep their ids, because the
consumers cite them, but their routes become citations:

- §1(b). Tau Ceti `PowerSeries.xLogDeriv` is the monoid homomorphism `u ↦ X·u′·u⁻¹` from the units
  of `R⟦X⟧`. With `signedLogDerivCoeff_mul`, `_inv`, `_one` and `_prod`, its coefficients are the
  ghost components. Multiplicativity, inverse, unit and finite products follow at once.
- §1(c). Tau Ceti `PowerSeries.eq_of_X_mul_derivative_eq_mul` (with `[HasUniqueDiv R]`): a series
  is determined by its constant term and its logarithmic derivative.
- §2. Tau Ceti `Matrix.mk_trace_pow_succ_mul_charpolyRev`:
  `(Σ_k tr(A^(k+1)) X^k)·det(1 − XA) = −d/dX det(1 − XA)` over every commutative ring. This is the
  filed identity `gh_n(det A) = −tr(A^n)`. Its source, `Matrix.mul_coeff_charpolyRev_eq_neg_sum`, is
  the one the filing cites, with RepresentationTheory/SchurWeyl §7.8.
- §8. Tau Ceti `AlgEquiv.fromSpecFixedFieldEquiv`, and `RingHom.fromSpecEquivOfRangeEq` for any
  embedding whose image is the fixed field. Together they give `X(F) ≃` Frobenius-fixed `k̄`-points
  for every scheme `X`. Their count is EtaleCohomologyFoundations §F.10.1.
- §7, Bounds (iv) at `i = 0`: EtaleDualityAndPerverseSheaves §0.6(b).

**Organisation and numbering.** The filed layers follow the dependencies:
- fractions before cells;
- lattices before the torsion tower;
- the tower before the test.

Keep them. Filed `§N` becomes the section with minor id `N`, the layer as major, and the clause
letters kept: Layer 1 1.1–1.5, Layer 2 2.6–2.8, Layer 3 3.9–3.11, Layer 4 4.12–4.15, Layer 5
5.16–5.21. So `§20(a)` = 5.20(a) and `§10(b)` = 3.10(b). The siblings cite these filed ids:
- Part II: §§17(b), 18(b)–(d);
- Part III: §§1, 1(b), 2, 3(a)–(c), 5, 10, 10(a), 10(b), 15, 16, 20, 20(a);
- Part IV: §§1(a), 1(b), 5, 5(b), 7, 15, 20;
- TransferToTheTorus and AbelianDualityOnTori: §7, in prose.

The map must survive the design, and the README's Conventions must print it. §§6 and 9–11 are
pure algebra that uses nothing from Layer 1, so the design may move them earlier only if it keeps
the minor ids.

**Statuses as filed.**
- T1: the route is complete from Mathlib, Tau Ceti, the cited sections and earlier sections.
- "Proved in the collection's Lean development": said only of declarations with closed terms, in
  OAI26lib Assembly/BirchSwinnertonDyer.lean.

The library works on its own étale site in universe 0. A statement that the Lean proves something
refers to that object. Nothing in the tree identifies it with Mathlib's site.

## Final targets

Locators are files of OAI26lib at commit 25d68c0, folder lean/OAI/AlgebraicGeometry/FunctionFieldBSD
(LF = LFunctions, CSC = CompactSupportCohomology, ICC = IntegralCellularCohomology,
LC = LeadingCoefficient, SC = SelmerComplexes; ASM = Assembly/BirchSwinnertonDyer.lean). Every filed
file:line locator was read at that commit and is exact (report, §4).

**As filed (the library's shape).**

1. *Rationality on the torus (4.15(a), filed §15(a); ICC/Rational.lean:27 `rational`, :42 the
   instance of `GmRational`; closed term ASM:417–422).*
   - Hypotheses: the tame class (AbelianDualityOnTori 1.3(c)), the class of cells (2.7(e)) and the
     Frobenius-polynomial hypothesis (NeronModelsAndHeightsPartII 1.1(c)).
   - Statement: for every prime `p` and every abelian scheme `A` over `𝕋_p`, some fraction `L` over
     `ℚ` has `IsL(p, A, L)` (TransferToTheTorus 1.3). Hence the class of rationality on the torus
     (1.5(a)) holds.
   - Route: choose `ℓ > p`; take cells, then coordinates (3.9(c)); apply the moment identity (4.14);
     descend along `ℚ → ℚ_ℓ` (1.4(b)).
   - The remark 4.15(b) stays a remark: the Lean compares `L` with no L-function of the tree, and
     G1 below is the theorem behind it.
2. *The class of the twisted length test and its instance (5.20(a), (b); LC/TwistTheory.lean:14–25;
   instance ICC/Twist.lean:86–118; closed term ASM:345–350).*
   - Hypotheses: as in 1.
   - (tame) For primes `ℓ ≠ p`, an abelian scheme `A` over `𝕋_p`, and every condition `D` on `A`
     with `ℓ` bijective on the geometric local groups at both ends: `D`'s frame is tame at `ℓ`.
   - (length) For every fraction `L` over `ℚ` with `IsL(p, A, L)`, for all large `m` and every such
     `D`, `D`'s frame passes the test at `(ℓ, m)` with value `padicValRat_ℓ(L(1 + ℓ^m))`.
3. *The moment identity (4.14; ICC/Moment.lean:78).* Assume the Frobenius-polynomial hypothesis and
   `ℓ ≠ p`. Let `A` be ready at `ℓ`, smooth and geometrically connected, with cells and coordinates
   `Φ_1, Φ_2`. Then for `r > 0`, `gh_r(det(1 − XΦ_1)/det(1 − XΦ_2))` is the trace sum over
   `𝕋_p(𝔽_(p^r))`, read in `ℚ_ℓ`.
4. *Fibre traces (4.13; ICC/Fiber.lean:63).* The trace of `φ^r` on the fibre model at level `n` is
   `t mod ℓ^n`, for one `t ∈ ℤ_ℓ` whose image in `ℚ_ℓ` is `tr(A_x)`.
5. *The two statements of Layer 5 that the siblings use.*
   - 5.18(c), (d): a sound condition on a group with a good compact frame has a good frame, and the
     wide map is bijective on `H^i` of the arithmetic complexes for `i ≥ 2` (SC/Wide.lean:78–91).
   - 5.19: compact cohomology of the `ℓ^n`-torsion of the geometric pocket is isomorphic to
     `H^i(T(D's frame, ℓ^n))`, compatibly with Frobenius, when `ℓ` is bijective on the geometric
     local groups (ICC/Compact.lean:78).
   - Also 5.17(b), goodness of fibres, shifts and products (SC/FrameOps.lean:53–93).
6. *Lengths and lattices (pure algebra).*
   - 3.9(a): the lattice criterion (ICC/Lattice.lean:37);
   - 3.9(c): coordinates and `tr_(ℓ^n)(φ^r) = tr(Φ^r) mod ℓ^n` (ICC/Moment.lean:41–49);
   - 3.10(a): `len_ℓ ker(A mod ℓ^n) = v_ℓ(det A)` at inversion cost `n` (LC/DetSquare.lean:200);
   - 3.10(b): the length of a square (LC/DetSquare.lean:258–279), with no lift of `u, v` assumed;
   - 3.11: lengths for two cells (ICC/Square.lean:93).
7. *The fraction calculus (Layer 1).*
   - 1.1(b), (c) (LF/Ghost.lean:25–138);
   - 1.2 (LF/Det.lean:16–28);
   - 1.3(a)–(c) (LF/Lead.lean:16–103, LF/Padic.lean:30–81);
   - 1.4(a), (b) (LF/Descend.lean:16, 46).
8. *Statements kept as filed, not proved here.*
   - The class of the sign 1.5(b) (LF/Special.lean:21–24). Its instance is FunctionFieldLeadingTermsPartIV
     §9, a consumer. In the Lean it is closed at ASM:412–419 from five classes, among them
     Resolution.Available.
   - The class of cells 2.7(e) (CSC/CellTrace.lean:87–88). The term at ASM:339–347 builds it from
     a skeleton of the curve.
   - The bounds and bridge classes of 2.7 (CSC/Bounds.lean:15–27, CSC/Bridge.lean:29–71), stated as
     the Lean has them, each with its "Known" paragraph.
9. *Definitions with their stated properties:*
   - 1.1(a), 1.5, 2.6, 2.7(a)–(d), 2.8;
   - 4.12 (readiness, the sheaf lattice of torsion, the compact and fibre models; ICC/Kummer.lean:70–118);
   - 5.16 (LC/Tests.lean:26–44).

**General forms (final targets beside the filed ones).**

- **G0, small generalities at no cost.**
  - 1.1(c) holds over every commutative ring in which multiplication by every positive integer is
    injective (Mathlib `HasUniqueDiv`), by Tau Ceti `PowerSeries.eq_of_X_mul_derivative_eq_mul`. A
    domain of characteristic zero is one case.
  - 2.8 holds for every `𝔽_p`-scheme, by `AlgEquiv.fromSpecFixedFieldEquiv`.
  - 3.10 holds over every discrete valuation ring with finite residue field, with `ℓ` replaced by
    a uniformiser (Smith normal form).

  The design states each at that generality and derives the filed form.
- **G1, rationality and `ℓ`-independence on every base.** Let `q = p^e`, `X` a separated scheme of
  finite type over `𝔽_q`, `A` an abelian scheme over `X` of relative dimension `g`, and `ℓ ≠ p`. Put
  `L(X, A, T) = ∏_(x ∈ |X|) det(1 − T^(deg x)·σ_x | V_ℓ A_x̄)^(−1)`, where `σ_x` is the geometric
  Frobenius of `κ(x)` acting on the points.
  - (i) Its coefficients lie in `ℚ` and do not depend on `ℓ`.
  - (ii) Its `n`-th ghost component is the sum, over `x ∈ X(𝔽_(q^n))`, of the trace of the
    geometric Frobenius of `𝔽_(q^n)` on `V_ℓ A_x̄`.
  - (iii) It is the series of a fraction over `ℚ`, equal to
    `∏_i det(1 − Tφ | H^i_c(X_k̄, V_ℓ A))^((−1)^(i+1))`.
  - Route: IG §IG.0.T3 (the rational trace formula for all powers), applied to the normalised system
    `(A[ℓ^n])_n` (EtaleCohomologyFoundations §F.4.1). `A[ℓ^n]` is finite étale of rank `ℓ^(2gn)` by
    AbelianSchemesAndArithmeticModuli §A3.2. Then DeligneWeightsAndPurity §0.10 and
    EtaleCohomologyFoundations §F.4.5. The traces `tr(σ_x^k | V_ℓ A_x̄) = tr(π_(A_x)^(−k))` are
    rational and independent of `ℓ` (WeightsInEtaleCohomology §2.1; AbelianSchemesAndArithmeticModuli
    §A6.11). Newton's recurrence (1.1(b)) puts the coefficients in `ℚ`, and
    PadicDifferentialEquationsAndRigidCohomology §RD.6.24 (1.4(a)) descends the fraction.
  - Consequence: on `𝕋_p`, the class of rationality on the torus (1.5(a)) holds with no class
    hypothesis. Identifying `tr(A_x)` with the trace on `V_ℓ A_x̄` needs NeronModelsAndHeightsPartII
    1.1(b) for abelian varieties over finite fields. That case is a citation of
    AbelianVarietiesOverFiniteFields §1.2 and WeightsInEtaleCohomology §2.1 (NeronModelsAndHeightsPartII
    triage).
  - Why it is new: DIV §4.3(c) treats the complete L-function over a curve, through `j_*V_ℓ`.
    DeligneWeightsAndPurity §1.10 treats constant coefficients (its sentence on coefficient sheaves
    is a remark). No roadmap states G1 (report, §2).
- **G2, the classes of Layers 4–5 with fewer hypotheses.** For abelian schemes, 4.13, 4.14, 4.15(a)
  and 5.20(b) hold without the Frobenius-polynomial hypothesis and without the tame class, so given
  the class of cells alone.
  - The tame class is AbelianDualityOnTori 1.3(d), a theorem there.
  - The fibre `B = A_x` is an abelian variety. Composition with `Spec φ^r` acts on `B(k_p)` as
    `π_B^(−1)` (WeightsInEtaleCohomology §2.1).
  - Its trace on `B(k_p)[ℓ^n] ≅ T_ℓB/ℓ^n` (AbelianSchemesAndArithmeticModuli §A4.1) is the
    reduction of its trace on `T_ℓB` (§A6.11), which is `tr(A_x)` by the citation in G1.
  - Step (1) of 4.13 is AbelianSchemesAndArithmeticModuli §A3.2(1), with no appeal to Addition 6.

  The filed statements, with their hypotheses, stay final targets.
- **G3, the length identity for two-term complexes over `ℤ_ℓ`.** Let `d : P¹ → P²` be a map of finite
  free `ℤ_ℓ`-modules with commuting endomorphisms `F_1, F_2` (`d F_1 = F_2 d`). Put
  `R(T) = det(1 − TF_1)/det(1 − TF_2) ∈ ℚ_ℓ(T)`, and let `H¹_n`, `H²_n` be the kernel and cokernel
  of `d mod ℓ^n` with the induced maps. Then for all large `m`, with `n = m²` and `z = 1 + ℓ^m`:
  `len_ℓ ker(1 − zF | H¹_n) − len_ℓ ker(1 − zF | H²_n) = v_ℓ(R(z))`.
  - Route: 1.3(c), 3.10, 3.11, and the choice of `m` in the filed route of 5.20.
  - This is the algebraic content of 5.20(a)(length), free of sheaves, frames and cells. Part III's
    probe calculus can apply it directly.
- **G4, the étale twisted length test on every open curve.** Let `U` be a smooth geometrically
  connected affine curve over `𝔽_q`, `A` an abelian scheme over `U`, and `ℓ ≠ p`. Then for all large
  `m`, with `n = m²` and `z = 1 + ℓ^m`:
  `len_ℓ ker(1 − z·Frob | H¹_c(U_k̄, A[ℓ^n])) − len_ℓ ker(1 − z·Frob | H²_c(U_k̄, A[ℓ^n])) =
  v_ℓ(L(U, A, z))`, with `L` as in G1.
  - Route: `RΓ_c(U_k̄, T_ℓ A)` is perfect with Frobenius (EtaleCohomologyFoundations §F.4.4, with
    derived reduction modulo `ℓ^n`).
  - Its cohomology vanishes outside degrees 1 and 2: §F.3.0 above degree 2, and
    EtaleDualityAndPerverseSheaves §0.6(b) for `H⁰_c`.
  - Over the principal ideal domain `ℤ_ℓ` it is a two-term complex of finite free modules, and a
    Frobenius lifts to a chain map. G3 applies, and G1 identifies `R` with `L`.
  - On `𝕋_p`, 5.19 and AbelianDualityOnTori G3 identify `H^i(T(D's frame, ℓ^n))` with these groups,
    which gives 5.20(a)(length) without cells.

## Suppliers

On main (each section read):

- RepresentationTheory/SchurWeyl §7.8 (the matrix Newton identities over every commutative ring).
- PadicDifferentialEquationsAndRigidCohomology §RD.6.24 (descent of rationality along a field
  extension).
- InverseGaloisAndArithmeticFundamentalGroups:
  - §IG.0.T2: the finite-coefficient trace formula, the instance behind the class of cells;
  - §IG.0.T3: the rational trace formula, for G1.
- EtaleCohomologyFoundations:
  - §0.7 (localization with supports);
  - §F.2.5 (compact support);
  - §F.3.0 (dimension bound);
  - §F.3 (finiteness);
  - §§F.4.1, F.4.2, F.4.4, F.4.5 (normalised systems, limits, integral perfectness and derived
    reduction, rational realization);
  - §§F.10.1, F.10.2b (fixed points and Frobenius);
  - §F.10.4 (free-torsor equivariant perfectness).
- EtaleDualityAndPerverseSheaves §0.6(b) (`H⁰_c = 0` on a smooth connected affine scheme).
- SchemeAndStackFoundations §2.11 (Kummer sequences, `finite_pushforward_exact`).
- FunctionFieldArithmetic §§5.1, 5.7 (the zeta series and the logarithmic derivative; L-functions of
  local systems with finite coefficients), for 4.15(b).
- DeligneWeightsAndPurity:
  - §0.10 (characteristic series and traces of powers);
  - §1.10 (rational zeta functions), for 4.15(b) and G1.
- AbelianSchemesAndArithmeticModuli:
  - §A3.2 (multiplication maps; `A[n]` finite étale where `n` is invertible);
  - §A4.1 (the integral Tate module);
  - §A6.11 (the characteristic polynomial on the Tate module, integral, independent of `ℓ`, and at
    finite level).
- WeightsInEtaleCohomology §2.1 (geometric Frobenius acts on `V_ℓ A` as `π_A⁻¹`).
- AbelianVarietiesOverFiniteFields §1.2 (points over every finite extension).

Open roadmap pull requests earlier in the merge order (cite at their heads):

- DivisorClassesOnSurfacesOverFiniteFieldsPartIII (#8864, order 537): 1.2(a)–(c).
- DivisorClassesOnSurfacesOverFiniteFields (#8015, order 536): §10.7(a), in prose only; §4.3(c) for
  comparison in G1.
- TwistedBundlesAndHermitianPencils (#7673, order 311): GroupSchemesOverABase §4.10
  (`etale_zsmul_id`) at its head, the field case of AbelianDualityAndLifting's Addition 6, which is
  what 4.13 step (1) uses.
- RankGapsOnThickCrosses (#7685, order 172): its SchemeAndStackFoundations section on Godement
  cochains on the small étale site, through CrystalsAndSyntomicWindowsPartVI 1.1(e).

Board designs earlier in the merge order (not yet roadmap PRs, not yet in ORDER.txt). While they are
board-only, cite their ids bare, without `§`, on Needs and Dependencies lines:

- TransferToTheTorus (#45527): 1.1, 1.2, 1.3.
- NeronModelsAndHeights (#45513): 1.1(a), (b).
- NeronModelsAndHeightsPartII (#45529): 1.1(a)–(d).
- CrystalsAndSyntomicWindows (#45528): 1.1(a).
- CrystalsAndSyntomicWindowsPartVI (#45610): 1.1(a)–(i).
- AbelianDualityAndLifting (#45481): 1.1 with Addition 6.
- AbelianDualityOnTori (#45616): 1.1(a)–(c), 1.2(a), 1.3(a)–(d), 2.7(b), G3.

Merge order: after all of the above; before FunctionFieldLeadingTermsPartII–IV.

Pinned libraries (each checked at the pin):

- Mathlib:
  - `Matrix.charpolyRev` (LinearAlgebra/Matrix/Charpoly/Coeff.lean:290) and `Matrix.eval_charpolyRev` (:327);
  - `Polynomial.rootMultiplicity` and `Polynomial.exists_eq_pow_rootMultiplicity_mul_and_not_dvd`
    (Algebra/Polynomial/Div.lean:555);
  - `Module.Projective.exists_dual_eq_one` (LinearAlgebra/Dual/Lemmas.lean:210);
  - `surjective_of_mkQ_comp_surjective`, in the root namespace (RingTheory/AdicCompletion/Functoriality.lean:446);
  - `AddCommGroup.primaryComponent` (the additive form of GroupTheory/Torsion.lean's `primaryComponent`);
  - `Submodule.smithNormalForm` (LinearAlgebra/FreeModule/PID.lean:507);
  - `AddCommGroup.zmodModule` (Algebra/Module/ZMod.lean:44);
  - `Module.finBasis` (LinearAlgebra/Dimension/Free.lean:343);
  - `LinearMap.trace`, `PowerSeries.invOfUnit`, `PowerSeries.derivative`, `padicValRat`;
  - `nonempty_sections_of_finite_inverse_system` (CategoryTheory/CofilteredSystem.lean:110), for the
    compactness step of 3.9(a);
  - `HasUniqueDiv` (Algebra/Group/Monoid.lean:572).
- Tau Ceti:
  - `Matrix.mul_coeff_charpolyRev_eq_neg_sum` (LinearAlgebra/Matrix/Charpoly/Newton.lean:220), as filed;
  - found here: `Matrix.mk_trace_pow_succ_mul_charpolyRev` (LinearAlgebra/Matrix/Charpoly/Zeta.lean:99);
  - found here: `PowerSeries.xLogDeriv`, `PowerSeries.signedLogDerivCoeff_mul`, `_inv`, `_one`,
    `_prod`, and `PowerSeries.eq_of_X_mul_derivative_eq_mul` (RingTheory/PowerSeries/Derivative.lean);
  - found here: `AlgEquiv.fromSpecFixedFieldEquiv` and `RingHom.fromSpecEquivOfRangeEq`
    (AlgebraicGeometry/RationalPoint/FixedField.lean);
  - found here: `TauCeti.BigWitt.truncatedPowerSeriesEquiv`. It shows the same ghost map on big Witt
    vectors and is cited in a remark only.

Additions. The filing requests none ("this part adds nothing to the tree"). It names four facts as
"stated by no section". Each was searched (report, §2):
- `H⁰_c` vanishing on an affine curve: stated in EtaleDualityAndPerverseSheaves §0.6(b). A citation.
- The comparison of a pulling pocket with `H_c`: planned by AbelianDualityOnTori (G3, with its
  addition A1). A citation.
- Cells functorial and exact in every `A` at once: not stated anywhere. It enters only the instance
  of the class of cells, which this part states and applies, as filed, and does not prove.
- The bridge for every coefficient group and for semilinear maps: not stated anywhere. It enters
  only as a class argument of the Lean's term; it is stated here as a class with its "Known"
  paragraph.

So the last two are not additions unless the design chooses to prove the class of cells (Risks).

## Consumers

- FunctionFieldLeadingTermsPartII (#45411): filed §§17(b), 18(b), 18(c), 18(d).
- FunctionFieldLeadingTermsPartIII (#45412): filed §§1, 1(b), 2, 3(a)–(c), 5, 10, 10(a), 10(b), 15,
  16, 20, 20(a).
- FunctionFieldLeadingTermsPartIV (#45413): filed §§1(a), 1(b), 5, 5(b), 7, 15, 20. It proves the
  class of the sign (its §9).
- AbelianDualityOnTori and TransferToTheTorus name filed §7 (bounds and bridge classes) as
  provenance in prose. Correct: neither may cite it on a Needs line.
- Through FunctionFieldLeadingTermsPartIV §10 the family reaches the formal library's form of DIV
  §10.7(a). That link is prose there.

## Sources

Both are recorded in `packages/FunctionFieldLeadingTerms/sources.toml` and certified; `sources check`
reports no problem.

- **OAI26lib.** OpenAI, the formal library of github.com/openai/math, folder lean/OAI, commit 25d68c0.
  - Apache-2.0, machine-written, not refereed, read as text (author page).
  - Keyed by ICC/Rational.lean. The 29 files of the filed Source lines were read at that commit,
    and every declaration locator of the filing is exact (report, §4).
  - Same key as the family's other manifests.
- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, December 19,
  2026 edition (author page). Cited by printed numbers:
  - §1.2 and Theorem 1.2 (p. 2);
  - Definition 13.5 (p. 64);
  - Lemma 13.12 with its proof (p. 70).

  Same key as the family's other manifests. The filing's "MS l.n" are line numbers of the filer's
  own text, not printed in the PDF, and must not be cited.

No text is missing: the filing cites no book or paper, and every known theorem it uses is cited at
its home in the tree. `needs-references.toml` is not written.

## Risks

- **Stale family citations.** The filing cites a "DIV-III §2" library site, arrows and abelian
  varieties that DIV-III's design does not have.
  - Use the table under Scope.
  - The design must also decide where the functors with an operator, fibre models and compact models
    live. On Mathlib's small étale site, "an arrow over `x`" is a map `A → x_*M`, or `x^*A → M`, as
    in DIV-III 1.2(c).
  - CrystalsAndSyntomicWindowsPartVI must fix the complexes its pockets carry (its own risk).
    Layer 5 inherits that choice.
- **The library's object against the tree's.** The Lean works on its own site in universe 0. Until
  AbelianDualityOnTori G3 is proved, the comparison of frames with étale compact support is only
  stated. So the filed Layer 5 and G4 meet only through that comparison.
- **The class of cells stays a hypothesis.** Its instance needs:
  - IG §IG.0.T2;
  - perfectness of `RΓ_c` (EtaleCohomologyFoundations §§F.3, F.10.4);
  - EtaleDualityAndPerverseSheaves §0.6(b);
  - AbelianDualityOnTori G3;
  - cells functorial and exact in every lisse `A` at once, which no section states. The Lean builds
    them from a skeleton of the curve with finite monodromy and permutation sheaves.

  Planning that instance here would be a large new layer, far above the library. The filing applies
  the class instead, and so should the design. G1 and G4 make the class unnecessary for the
  mathematics: rationality and the length identity follow without it.
- **The sign class is a consumer's theorem.** 1.5(b) is stated here and proved in
  FunctionFieldLeadingTermsPartIV §9. No Needs line here may name Part IV, nor Part II or III.
- **The Frobenius-polynomial hypothesis** (NeronModelsAndHeightsPartII 1.1(c)) is open there in
  general. G2 removes it for abelian schemes. The design should check that NeronModelsAndHeightsPartII
  keeps the abelian-variety case as a statement it can cite.
- **Boundary with TransferToTheTorus.** If this design kept "defined here" for the series, the
  logarithmic derivative and the ghost components, the family would have two owners of the same
  definitions. Recall them from TransferToTheTorus 1.2.
- **Homonyms in the family.** Qualify each at first use:
  - "cells" here (the two cells of 2.7) against CrystalsAndSyntomicWindowsPartVII's congruence cells;
  - "probe" (5.16: the integer `1 + ℓ^m`) against CrystalsAndSyntomicWindowsPartVI's probes and
    Part III's probe pairs;
  - "window" (the torus window of NeronModelsAndHeights) against CrystalsAndSyntomicWindows' windows;
  - "twist".
- **Signs.** 5.17–5.19 rely on CrystalsAndSyntomicWindowsPartVI's fibre with the connecting map
  `y ↦ (0, −y)`. A fibre taken with Mathlib's other sign changes 5.19's isomorphism by a sign. That
  leaves kernels and lengths, and so 5.20, unchanged. The design should still fix the convention
  once, with CrystalsAndSyntomicWindowsPartVI.
- **Acceptance test.** The headlines of Layers 4–5 are about the library's objects: frames, pockets,
  functors with an operator, and the library's abelian schemes, none of which is in the pinned
  libraries. `Suggested.lean` should state headlines that need only simple definitions:
  - the fraction calculus 1.1(b), (c) and 1.2, on Mathlib polynomials and power series (a
    structure of two polynomials with constant term 1);
  - the `ℓ`-adic reading 1.3(b) on `ℚ_[ℓ]`;
  - the descent 1.4(b);
  - the lattice criterion 3.9(a), on an inverse system of finite groups;
  - the length of a square 3.10(b), and G3, on matrices over `ℤ_[ℓ]` and `ZMod (ℓ^n)`;
  - G1 only if its L-function can be defined simply. It needs `V_ℓ` of fibres: probably not, so
    state it through the point-count form of its ghost components.

  No sorry'd data, imports only of the modules used, no `set_option`.
- **Machine-written sources.** OAI26lib and the manuscript are not refereed. The Lean's closed terms
  pass through Resolution.Available (via FFPoly.Available), so "proved in the collection's Lean
  development" there is relative to the library's resolution class. Say so in the statuses.
- **Size.** Five layers, 21 sections, no additions. The heaviest pieces are the frames of Layer 5
  (on CrystalsAndSyntomicWindowsPartVI's carriers) and G1 (through the trace formula of IG §IG.0.T3
  and the realization of `V_ℓ A` as a normalised system). Every general theorem used has a home on
  main or in a family design.
