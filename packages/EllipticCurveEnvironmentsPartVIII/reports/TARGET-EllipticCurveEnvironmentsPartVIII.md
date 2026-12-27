# Triage report: TARGET-EllipticCurveEnvironmentsPartVIII (board issue #46817)

**Verdict:** `part-ii` of EllipticCurveEnvironments, name EllipticCurveEnvironmentsPartVIII. Every
filed route checks out by hand; all 101 filed declaration locators land; all 42 cited library
declarations exist at the pins. No overlap on the board, on main or in open roadmap pull requests.
Two general statements are added beside the filed ones (G1, G2). No text is missing.

## 1. What was read

- The whole filed text (`packages/EllipticCurveEnvironmentsPartVIII/filed.md`).
- The family's briefs on the board: Part I (`packages/EllipticCurveEnvironments/README.md`, the same headings
  and ids as the README at roadmap PR #9292, compared by diff), Part II (`design/README.md`), and the
  briefs of Parts IV–VII. The brief of Part VII is the precedent for format and conventions.
- The suppliers the filing names: SimultaneousTranslatedFlags (`filed.md`, `target.md`) and
  PointInsertionForFlagsPartVI (`filed.md`, `target.md`).
- The full text of board issue #46987 (Part IX), fetched read-only with `gh issue view`, since the brief
  truncates it.

## 2. Verdict and name

- **Why `part-ii`.** The filing calls itself Part VIII of EllipticCurveEnvironments, builds only on Parts I
  and II of that family, and the family's practice since Part II is that each later part is a `part-ii`
  with Base EllipticCurveEnvironments (briefs of Parts II–VII).
- **Name.** The suggested name EllipticCurveEnvironmentsPartVIII is free. It is used by no roadmap on main,
  no open roadmap pull request (`roadmaps list` and the brief's index of the 182 open pull requests) and
  no other package on the board.
- **Not `duplicate`, not `merge-into`.** See §5.

## 3. Ids of the suppliers (C2)

Each filed citation was read where it stands.

- **Part I** (board copy = PR #9292 by headings):
  - 1.1(a), (c), (d): the projection, T² infinite, z/n.
  - 1.2: bicharacters.
  - 1.3(b): the phase, with φ(l, l′)² = 1 on ℤ².
  - 2.5: theta data, ψ_z, ζ, ε, μ, multipliers of degree d, S(d, z).
  - 2.6(a)–(c): the calculus. Route (a) gives ε(l + m) = ε(l)ε(m)φ(l, m) and ε(nl) = ε(l)^(n²). Clause
    (b) has the converse for pull-backs by n ≥ 1. Clause (c) has the zeros of ψ_z.
  - 2.7(c): "generically".
  - The filed "Part I §7 (Remark)" has no Remark behind it. The one-variable comparison with
    `TauCeti.thetaSections` is clause 2.7(d), argued there.
- **Part II** (design):
  - 1.2(b): mildness; a mild function with defect 0 is a section.
  - 1.2(c): ζ-fillings are mild with defect n·f when f vanishes at the poles.
  - 1.4(a): finite dimension. 1.4(d): interpolation points for d ≥ 1.
  - 1.5: the pencil trick with 0 < d ≤ e and [w] ≠ [z] when e = d. The filed use has 0 < n²d < Q_D(w),
    which excludes the case e = d.
- **SimultaneousTranslatedFlags** (filed §k = id 1.k, per its brief's C1). In its filed text:
  - §2(a): pullback is a semiring homomorphism.
  - §2(b): the product and finite-product laws of ⊑.
  - §2(c): cell(u) ⊑ V iff some nowhere-zero k has k, ku ∈ V.
  - §3(a): pencils and flips. §3(g): for d ≥ 2, sections without zeros on a finite family.
  - §4(a): R(d, z; x) and products.
  - §4(d): cell(u) ⊑ R(2, z_p; x) and R(2, z_p; x) ⊑ cell(u).
  - §4(f): R(4k, k(z_p + z_q); x) ⊑ (cell(u)·cell(v))^k when [z_q] ≠ [z_p], with no finiteness of X.
  - Its brief renames "multiplier" to "nowhere-zero factor" (its C4). This brief adopts that (C5).
- **PointInsertionForFlagsPartVI** §5(c) = 2.5(c) (its brief): the separation of variables. Its hypothesis
  "N finite with an enumeration and decidable equality" is why the filing leaves decidable equality
  implicit at 2.4(d).
- **On main.**
  - AbelianSchemesAndArithmeticModuli has §A5.3 "The Appell–Humbert theorem and algebraicity" at README
    line 2513.
  - CanonicalModelsAndGonality has §3.7 "Max Noether's theorem" at README line 730.

## 4. The routes, checked by hand

I recomputed every route of 1.1–2.6. Notes on the delicate steps:

- **1.1(d).** With u = ⟨v, x⟩ and n = v·a, the phase of the cut is φ(dn·u, t) = φ(du, nt). The class
  S(dn², n(r + du)) is Part I 2.6(b): first the translate by u, then the pull-back by n ∈ ℤ.
- **1.2(b), composition.** The composite carries an extra factor φ(l, m)^Q against ε(l + m)^Q. This
  needs φ(l, m)^(2Q) = 1, which holds for periods by Part I 1.3(b).
- **1.2(b), commutation.** The two orders differ by φ(l, m)^c against φ(m, l)^c′. Symmetry gives c′ = c,
  and φ(l, m) = φ(m, l) for periods.
- **1.2(d).** I verified cut(f)(l + t) = μ(l, t)^Q·cut(P f)(t). Hence a fixed f has cuts with a
  multiplier of degree Q, and the converse in Part I 2.6(b) applies.
- **1.2(e).** I verified cut(P f; b, x)(nt) = k·cut(f; b, x + a⊗l)(nt)·φ(−λ, t)², with λ = nc·l. The
  factor φ(−λ, ·)² lies in S(0, −λ) and moves the label back.
- **1.2(f).** The averaging step uses composition, the dilated fixed point P_(a,nl)u = u and commutation.
  The identity h = s·Au + t·Av follows from the product law and the fixed points of h, s and t.
- **1.2(f), the functional.** The functional on germs exists: finite sets of moves under inclusion give
  a proper filter, constants inject into the germs, and a linear left inverse exists over ℂ. The limit u
  is n-dilated by linearity in a basis of the finite-dimensional V (Part II 1.4(a)). It is fixed by each
  move because the two sides are eventually equal.
- **1.3(b).** All four steps check: the trivial phase on the fibre, the side tests, and the gluing.
  - Phase on the fibre: (dvvᵀ + D)w = (dn + c)v and ⟨v, y⟩ = 0.
  - Side tests: (Db)·w = (Dw)·b = c(v·b) = 0.
  - Gluing: y(x + a⊗nt) = y + b⊗t with b = na − kw, and Q_D(na) = Q_D(b) + k²Q_D(w).
  - The label and phase identities hold. Part II 1.5 applies with n²d < Q_D(w), and e ≥ 3.
- **1.3(c).** Q_D(w) > 0 forces Dw ≠ 0, hence det D ≠ 0. Cramer then gives Dw = det(D)²·v with
  w = det(D)·cramer(D, v), and v·w > 0 follows.
- **2.4(g), the block lemma.** In the case ξ, η ≥ 1, Euclidean division gives 0 ≤ g₂ ≤ ξ − 1, and the
  floors give −η ≤ h₁ ≤ η.
  - The remainders 2ξ² − g₁² − g₂² and 2η² − h₁² − h₂² are ≥ 0. Four squares fill them in disjoint
    slots, so the cross sum is g₁h₁ + g₂h₂ = m.
  - Summing over ordered pairs, i = j included, gives 2M + diag(4·#I·L_k²). For i = j both formulas
    agree, and M_ii is bounded by L_i².
- **2.4(h).** M = −uuᵀ satisfies the bound, and the two extra slots carry u.
- **2.5(a)–(g).** All check.
  - (b): 4c_i = P_i + 4, so G(v) + 4·Id = (2E + H(L)) − 2D.
  - (c): Q_H(w) = Q_G(w) + 2(u·w)² + 4(w·w).
  - (f), Step 3: the induction base is (d) at m = c. Each step is 2.4(c), with positive definiteness
    from (c) and Q_(D_S) ≥ Q_H.
  - (g): STF 1.3(a) (the flip has label −z_p), 1.4(a) and 1.4(d), then 2.4(b) with r = 0.
- **2.6(b).** All four steps check.
  - Step 1: the combination of ζ-fillings has defect ((v·a) − Σ v_i a_i)·f = 0.
  - Step 2: the cut of f²Δ is g²·Δ(y + a⊗t), and the shifted arguments are (v·a)[t] + P and a_i[t] + Q_i.
  - Step 3: f = ψ_b(⟨v, ·⟩)·∏ψ_b(y_i) lies in S_I(vvᵀ + Id, v⊗b + (b)).
  - Step 4: abs(D_ij) ≤ (abs(v_i) + 1)(abs(v_j) + 1) ≤ L_iL_j.

No filed statement is false as written.

**Hypotheses stronger than the routes need (the general statements of the brief).**

- **G1.** The axis-pair condition z_q = −z_p enters 2.5(d) only to make the label 0. Here is why it can be
  dropped, with a changed label, in 2.5(d), and dropped outright in 2.5(f) and 2.6(b):
  - STF 1.4(f) needs only [z_q] ≠ [z_p], and gives the label m_i(z_p + z_q).
  - 2.5(b) absorbs any change of label when X is finite.
  - So Step 3 of 2.5(f) can start at ρ_∅ = (c_i(z_(p_i) + z_(q_i)))_i, and Step 4 of 2.6(b) can land
    there too.
  - 2.5(g) has X arbitrary and keeps the condition.
- **G2.** The route of 1.2(f) treats each coefficient separately (averaging, product law, functional).
  So it proves descent for any finite family h = Σ_k s_k f_k. The Lean states two terms.

I found nothing else in the filing that is a special case: it is general in the theta data, the finite
index set, the integral matrix and the labels.

## 5. Consolidation and duplication searches

**The board.**
- I compared the target by object with every open target and design the brief lists, reading the
  statements, and the full `filed.md` and `target.md` where the board has them.
- `grep` of all board `filed.md`/`target.md`/README files for "EllipticCurveEnvironmentsPartVIII": only
  Part VII, SimultaneousTranslatedFlags, PointInsertionForFlagsPartVI (each lists this part as a
  consumer or as the restater of the Exterior files) and TateShafarevichFinitenessPartII (calls it
  unrelated).
- `grep` for "Cartesian power", "(ℝ²)^I", "line test": only this filing.
- Two neighbours, not overlaps:
  - **LiftedTorsionGridInterpolation §14** (filed text). "Quads" on G × G: functions on a finite grid
    square, tested on the two coordinate fibres with a cross term k, multiplied and swapped, plus the
    η-defect of a combination. That is two variables on a finite grid with axis tests only, in another
    file (Crystal/Quad). Sections here live on (ℝ²)^I and are tested along every integral direction.
    Neither set of definitions contains the other. At most a Compare line.
  - **EllipticCurveTorsorPointsPartIII.** Pencils and evaluation for Sects(m, n), in one variable. Not
    these objects.
- **Part IX (#46987)** lists "sections on powers of the curve ... and the comparison" as this part's
  material and its own as word banks, pools and readings. It cites this part:
  - §1(a), §4(f), §4(g) (P_i, R₁₀) and §4(h);
  - §5(b) (it writes κ_i for c_i), §5(d), (e), (f), (g);
  - §6(a) (it writes Δ_(v,z)) and §6(b).
  - A consumer.

**Roadmaps (main and open pull requests).** I ran `roadmaps grep -i` on these patterns, with the hit counts
per pattern:

- "Gram matri": 201 hits;
- "four.square|sum_four_squares|four squares": 201;
- "line test|corrected restriction": 30;
- "factor of automorphy|factors of automorphy": 68;
- "pencil trick": 4;
- "sums? of squares of (integral |integer )?linear forms|Mordell.Ko|integral Gram|Gram matrix of
  (integer|integral)": 55.

The hits were read:

- **Four squares.** The four-square theorem is used by ClassicalArithmeticCompletion (Jacobi's count),
  LatticePackingsAndPerfectForms (universality of ℤ⁴), ExpanderGraphs, FaltingsFinitenessAndIsogenyTheorems
  and SchnirelmannDensityAndAdditiveBases. None packs a matrix into a Gram matrix of integral vectors.
- **Integral Gram matrices.** IntegralLattices, OrthogonalTamagawaAndLatticeMass, FactorizationOfPolynomials,
  PELModuli and IntegralRepresentationsOfGeneralLinearGroups have Gram matrices of lattice bases (the
  other direction). Tau Ceti `IntegralLattice.ofGramMatrix` builds a lattice from a Gram matrix. Neither
  is this lemma.
- **Line tests.** No hit concerns functions on a power of the plane.
- **Factors of automorphy.** The hits are AbelianSchemesAndArithmeticModuli (Layer A5),
  AbelianSchemesWithThetaStructuresAndTheirCohomology, ThetaLiftsForDefiniteUnitaryGroups,
  BallQuotientsAndComplexHyperbolicLattices, ComplexKahlerGeometry, ModularCurvesPartII and others. Each
  is holomorphic theta theory on complex tori or symmetric domains: a comparison, never an owner of the
  line-test classes.
- **Pencil trick.** CanonicalModelsAndGonality §3.7 only (Saint-Donat), the general function-field form,
  which Part II 1.5 already names as a comparison.

**Libraries.**
- Tau Ceti: grep for `sum_four_squares`, `vecMulVec`, `Filter.Germ`, `averageMap`. The hits are random
  matrices, representation theory and integral lattices; none is a packing lemma, a line-test class or a
  descent by germs.
- Mathlib has the ingredients (C4) and nothing of the objects: no packing of integer matrices into Gram
  matrices, no functions on a power of the plane defined by theta line tests.

**Duplicate?** No owner was found for any of the objects. **Merge?** No open target or design plans the
same theory.

## 6. Library declarations (all at the pins)

**Mathlib.** For each declaration the filing cites, I read the declaration line in the pinned file:

- *Algebra/Algebra/Operations:* `Submodule.span_mul_span` (443), `Submodule.mul_def` (446),
  `Submodule.mapHom` (678), `Submodule.prod_span` (808).
- *Data/Matrix/Mul:* `dotProduct` (77), `Matrix.vecMulVec` (646), `Matrix.mulVec` (733),
  `Matrix.dotProduct_mulVec` (800), `Matrix.vecMulVec_mulVec` (955).
- *LinearAlgebra/Finsupp/LinearCombination:* `Fintype.linearCombination` (318),
  `Fintype.bilinearCombination` (363).
- *RepresentationTheory/Invariants:* `Representation.averageMap` (129, under
  `[Invertible (Fintype.card G : k)]`), `Representation.isProj_averageMap` (144).
- *Order/Filter/Germ/Basic:* `Filter.Germ` (77), `Filter.Germ.coe_eq` (184).
- *Bases and dimension:* `LinearMap.exists_leftInverse_of_injective` (VectorSpace 240), `Module.finBasis`
  (Dimension/Free 343), `Module.Basis.sum_repr` (Basis/Defs 257).
- *Positivity:* `QuadraticMap.PosDef` (QuadraticForm/Basic 1091). In Matrix/PosDef: `Matrix.PosDef` (177;
  stated with finitely supported vectors, hence C4), `Matrix.posDef_iff_dotProduct_mulVec` (492),
  `Matrix.PosSemidef` (63), `Matrix.posSemidef_iff_dotProduct_mulVec` (312),
  `Matrix.posSemidef_conjTranspose_mul_self` (424).
- *Trivial star on ℤ:* `Int.instTrivialStar` (Star/Basic 408), `Int.instStarOrderedRing` (Order/Star/Int
  41), `Matrix.conjTranspose_eq_transpose_of_trivial` (ConjTranspose 363).
- *Determinants and Cramer:* `Matrix.det` (Determinant/Basic 62), `Matrix.exists_mulVec_eq_zero_iff`
  (ToLinearEquiv 180), `Matrix.cramer` (Adjugate 93), `Matrix.mulVec_cramer` (Adjugate 283).
- *Symmetry:* `Matrix.IsSymm` (Symmetric 36), `Matrix.isSymm_transpose_mul_self` (Symmetric 60).
- *Four squares:* `Nat.sum_four_squares` (SumFourSquares 202).
- *Gram matrices:* `Matrix.gram` (GramMatrix 40), `Matrix.gram_apply` (43), `Matrix.gram_eq_conjTranspose_mul`
  (124).

**Tau Ceti.**
- `TauCeti.thetaSections` (Theta/Sections 55) and `TauCeti.mem_thetaSections_iff` (69).
- `TauCeti.AppellHumbertData` (AppellHumbert/Basic 305), with `thetaSpace` (685) and `mem_thetaSpace_iff`
  (692) in namespace `TauCeti.AppellHumbertData`.
- `TauCeti.AppellHumbertData.twistedTranslate` (Translation 299) and
  `TauCeti.AppellHumbertData.twistedTranslate_twistedTranslate` (338).

## 7. Sources and locators

- **Fetching.**
  - OAI26BSD and OAI26lib were fetched through the sources service as author-page texts (`--authors
    "OpenAI"`). They are recorded in `sources.toml` under the family's keys, with the same file hashes as
    the other parts' manifests.
  - A first fetch of the PDF without the licence class was refused (raw.githubusercontent.com has no
    class). Its automatic `[[missing]]` entry was removed when the author-page fetch succeeded, so there
    is no `needs-references.toml`.
  - The ten Exterior files other than Tensors were fetched into scratch manifests only, so that the
    package keeps one library key.
- **Filed locators of the library.**
  - All 101 filed `EX/File.lean:N` names land at extraction line N + 4 of their file.
  - Witnesses: OAI26lib (Tensors) line 19 `tens`; (Pencil) line 47 `pencil_trick`, line 22 `Deep`;
    (Packing) line 85 `pack`, line 129 `circuit`; (Compare) line 83 `compare`, line 95 `diagonal_compare`;
    (Eta) line 81 `below_defect`; (Descent) line 125 `descent`.
  - Every filed line range ends inside its file.
- **Contents of the eleven files.**
  - None contains sorry, admit, an axiom, native_decide or a copyright line.
  - Their imports outside the folder are Spectral/Pencil (in Sections), Spectral/Separate (in Book),
    EC/Zeta (in Eta) and Mathlib modules (SumFourSquares in Packing), as filed.
- **Hypotheses of the headline declarations, read in the Lean.**
  - `pencil_trick`: `0 < d`, `D.IsSymm`, `Deep D d v`.
  - `pack`: `M.IsSymm`, the entry bound, `[DecidableEq ι]`.
  - `compare`: `[Finite X]`, `[Fintype K]`, the two bounds, `BasisPairs`.
  - `below_defect`: `[Finite X]`, `abs(v i) + 1 ≤ L i`, the nonvanishing.
  - `descent`: `n ≠ 0`, `D.IsSymm`.
  - All agree with the filed statements.
- **The manuscript (printed pages = page positions).**
  - Lemma 3.24 (OAI26BSD line 2114) is on p. 44. The page-44 marker is at line 2099 and the running head
    at line 2100. Its proof starts at line 2129 and continues on p. 45 (marker at line 2151).
  - Definitions 4.21, 4.22, 4.23 and 4.24 (lines 6431, 6453, 6462, 6468) are on p. 131 (running head at
    line 6430).
  - Theorem 4.25 (line 6480) is on p. 132 (running head at line 6479).
  - §4.5.6 starts at line 7299 on p. 148 (running head at line 7276).
  - §4.5.7 starts at line 7470 on p. 152 (running head at line 7469).
  - The items of the filed closing comparison correspond to what these places state (read, not quoted).

## 8. Merge order and consumers

- **Merge order.** ORDER.txt lists:
  - EllipticCurveEnvironments (line 93) and Part II (line 173);
  - RankAndOrderOfVanishing (line 61) and ZerosOfEllipticLFunctions (line 619).
- **Not listed:** SimultaneousTranslatedFlags, PointInsertionForFlagsPartVI, Parts IV–IX.
- **No cycle.**
  - The suppliers' briefs list this part only as a consumer. PointInsertionForFlagsPartVI puts it on its
    never-on-a-Needs-line list.
  - Neither Part I nor Part II cites Part VIII.
- **Consumer census.**
  - Searched the board files (`grep`).
  - Searched open board issues with `gh search issues` for "EllipticCurveEnvironmentsPartVIII" and for
    "Spectral/Exterior": only #46817 and #46987.
  - Searched roadmaps (`roadmaps grep`).
  - The only consumer citing ids is Part IX.
  - RankAndOrderOfVanishing (#7620) and ZerosOfEllipticLFunctions (#7622) are end goals of the programme
    and do not cite this part.

## 9. Untrusted text

Nothing in the filing, the issue of Part IX, the briefs or the fetched files asked for any action. Nothing
suspicious to quote.

## 10. What the design inherits

C1–C10 and G1–G2 of the brief, the supplier table of C2, and the Suggested.lean plan of C10:
- packing, circuit and positivity on Mathlib alone;
- descent and the pencil trick on a product on Part I's `Suggested` module;
- the comparison and the ζ difference once SimultaneousTranslatedFlags' `Suggested` module provides cells,
  ⊑ and pencils, else in the README only.
