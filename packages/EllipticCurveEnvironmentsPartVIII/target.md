Verdict: part-ii
Name: EllipticCurveEnvironmentsPartVIII
Base: EllipticCurveEnvironments
Owner: none

# Elliptic curve environments, Part VIII: sections on a Cartesian power of the plane by line tests, period operators and descent, the pencil trick on a product, evaluation images and the packing of integral Gram matrices, the comparison of products of test functions, and a difference of shifted values of ζ

Filed as board issue #46817. The filed text (`packages/EllipticCurveEnvironmentsPartVIII/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict and binds the design to
the conventions C1–C10 and the general statements G1–G2 below. The report
(`reports/TARGET-EllipticCurveEnvironmentsPartVIII.md`) records the searches, the check of every filed
locator against the formal library and the manuscript, the check of every filed route, and the consumer
census. Every filed route checks out; no filed statement is false as written.

## Scope

**The family.** Each part of EllipticCurveEnvironments is filed as its own target. As for Parts II–VII, a
later part is a `part-ii` of Part I.

| Part | Roadmap | Where it stands (2026-12-27) | Ids |
| --- | --- | --- | --- |
| I | EllipticCurveEnvironments | roadmap PR #9292 (draft) | 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.14 |
| II | EllipticCurveEnvironmentsPartII | design on the board | 0.17, 1.1–1.6, 2.7, 2.7a, 2.8, 3.9–3.13, 4.14–4.15 |
| III | EllipticCurveEnvironmentsPartIII | design accepted | 1.1, 1.1a, 1.2–1.4, 2.5–2.9, 3.10–3.14, 4.15–4.17 |
| IV | EllipticCurveEnvironmentsPartIV | triaged; DESIGN #46453 | 1.1, 2.2, 2.3, 3.4, 4.5 |
| V | EllipticCurveEnvironmentsPartV | triaged; DESIGN #47801 | 1.1, 1.1a, 2.2, 3.3 |
| VI | EllipticCurveEnvironmentsPartVI | triaged; DESIGN #47825 | 1.1, 2.2, 3.3 |
| VII | EllipticCurveEnvironmentsPartVII | triaged; DESIGN #47832 | 1.1, 2.2, 3.3, 4.4 |
| VIII | this roadmap | #46817 | 1.1–1.3, 2.4–2.6 (C1) |
| IX | EllipticCurveEnvironmentsPartIX | target #46987, available, no file | — |

The filed Scope counts eight parts; a ninth has since been filed. The README does not count the parts and
names later parts without their contents or ids (C8).

**What this part owns.** Classes of complex functions on a finite Cartesian power (ℝ²)^I of the plane,
defined by line tests (every corrected restriction to an integral line is a theta section of Part I
2.5), their calculus, and two applications: the pencil trick on such a power, and the comparison of
products of cells of pencil readings on a finite family of points through integral Gram matrices. It
restates the eleven files of lean/OAI/NumberTheory/RankCircuits/Spectral/Exterior, in two layers. The
dependencies force the order, which is a chain: 1.2 needs 1.1; 1.3 needs 1.1–1.2; 2.4 needs 1.1 and 1.3;
2.5 needs 1.1, 1.3 and 2.4; 2.6 needs 1.1, 2.4 and 2.5. No layer is named after a source's chapter.

1. **Layer 1, sections on a product (filed §§1–3; ids 1.1–1.3).**
   - 1.1: integer tensors v⊗t and contractions ⟨v, x⟩ in an abelian group, with their laws (a); the cut
     of f along a ∈ ℤ^I at x and the space S_I(D, z) of sections of class (D, z), for any integral
     matrix D (b); constants, the subspace property, products and finite products (c); pullback of a
     theta section along a contraction (d); the Remark (C7).
   - 1.2: n-dilated sections (a); the period operators P^D_(a,l) and their laws, commutation for
     symmetric D (b); fixed points (c), (d); preservation of dilated sections (e); **descent** (f), and
     its finite-family form (g) (G2).
   - 1.3: positive definiteness of Q_(D − d·vvᵀ) on ℤ^I (a); the fibre step (b); **the pencil trick on a
     product (headline)** (c).
2. **Layer 2, evaluation, Gram matrices and comparison (filed §§4–6; ids 2.4–2.6).**
   - 2.4: evaluation images B(D, z; x) and their products (a); pullbacks along contractions (b); removal
     of a pencil (c); diagonal classes (d); monotonicity (e); the Gram matrix G(v) = VᵀV (f); **packing
     (headline)** (g); the circuit (h).
   - 2.5: sections without zeros on finitely many points (a); the buffer H(L) and absorption (b);
     positivity (c); axis pairs and the diagonal bound (d); families of tests (e); **the comparison
     (headline)** (f); the diagonal comparison (g); and the comparison for pencil pairs (h) (G1).
   - 2.6: the difference Δ_(v,b) of shifted values of ζ (a); its cell under the axis factors (b); and the
     same for pencil pairs (c) (G1).
3. **The closing comparison (filed "What the manuscript states").** OAI26BSD Lemma 3.24 and its proof,
   Definitions 4.21–4.24, Theorem 4.25, §4.5.6 and §4.5.7, one line each, in the design's own words (C3).
   It is the section "Relation to the manuscript", not a `### k.n` target.

**Boundaries.**

- *Not here, Parts I and II.* Cited by their ids (C2): the torus, z/n, the phase φ, bicharacters (Part I
  1.1–1.3); theta data, σ, ψ_z, ζ, ε, μ, multipliers of degree d, S(d, z) and their calculus, the
  factorisation and "generically" (Part I 2.5–2.7); mildness and ζ-fillings, finite dimension,
  interpolation points and the pencil trick in one variable (Part II 1.2, 1.4, 1.5).
- *Not here, spaces of functions, pencils and readings.* Spaces on a set, pullback p*U, containment ⊑
  up to a nowhere-zero factor, cells, pencils and flips, sections nonzero on finitely many points,
  evaluation images R(d, z; x) and readings are SimultaneousTranslatedFlags 1.1–1.4. The separation of
  variables is PointInsertionForFlagsPartVI 2.5(c).
- *Not here, the uses.* Subproducts with weights, banks of readings on a job, pools of queries and the
  arguments on ranks and zeros (as filed; Part IX holds the first three).
- *Comparisons, never inputs* (C7): Tau Ceti `TauCeti.thetaSections`, `TauCeti.AppellHumbertData`,
  `TauCeti.AppellHumbertData.thetaSpace`, `TauCeti.AppellHumbertData.twistedTranslate`;
  AbelianSchemesAndArithmeticModuli §A5.3 (main); Mathlib `Matrix.gram`; LiftedTorsionGridInterpolation
  §14 (quads on a grid square, below).
- *No identification* of S_I(D, z) with theta functions on (ℂ/Λ_τ)^I is stated or used (as filed; C7).

**Consolidation.** Every open target and design on the board was compared by object (report). None plans
functions on (ℝ²)^I with line tests along integral directions, period operators on them, descent by
averaging and a functional on germs, a pencil trick on a power, the packing of a padded symmetric integral
matrix into a Gram matrix of integral vectors, or the Gram-matrix comparison of products of cells.

- EllipticCurveEnvironmentsPartIX (#46987) states the word banks and pools and cites this part by filed §
  (§§1(a), 4(f)–(h), 5(b), (d)–(g), 6(a), (b)); it lists the material of this part as outside its own
  scope. A consumer.
- SimultaneousTranslatedFlags (DESIGN #47923) and PointInsertionForFlagsPartVI (DESIGN #48004) are
  suppliers. Their briefs list this part as a consumer and restate none of its files.
- LiftedTorsionGridInterpolation §14 (DESIGN #47867) has "quads" on G × G: functions on a finite grid
  square tested on the two coordinate fibres, with a cross term k, and the defect of a combination of
  η-values. It is another object (two variables, a finite grid, axis tests only; Crystal/Quad, not
  Exterior) and a neighbour: at most a Compare line in 1.1 or 2.6.
- EllipticCurveTorsorPointsPartIII (design) has pencils and evaluations for Sects(m, n) in one variable;
  not this part's objects.

No merge, and no duplicate.

## Corrections and conventions (binding on the design)

- **C1, section ids.**
  - Layer 1 is 1.1–1.3 and Layer 2 is 2.4–2.6, the filed § as the minor id, as in the family. The
    Conventions say once that "§n(x)" is clause (x) of the section whose minor id is n.
  - Clause letters stay as filed. Part IX cites §1(a), §4(f)–(h), §5(b), (d)–(g) and §6(a), (b); no filed
    letter may move. New clauses take the next free letter: 1.2(g) (G2), 2.5(h) and 2.6(c) (G1).
  - The filed "Remark" of §1 stays a remark of 1.1. The closing subsection on the manuscript is not a
    `### k.n` target.
- **C2, supplier ids.** The filed text cites its suppliers in the family's §k numbering. Translate each
  citation once, to the ids of the supplier's current README, design or brief:

  | Filed citation | Id at the supplier | Where the supplier stands |
  | --- | --- | --- |
  | Part I §1(a), (c), (d) | EllipticCurveEnvironments 1.1(a), (c), (d) | roadmap PR #9292 |
  | Part I §§2, 3(b) | 1.2, 1.3(b) | PR #9292 |
  | Part I §5 | 2.5 | PR #9292 |
  | Part I §6(a)–(c); "§6, Route (a)" | 2.6(a)–(c); the route of 2.6(a) | PR #9292 |
  | Part I §7(c) | 2.7(c) | PR #9292 |
  | Part I "§7 (Remark)" | 2.7(d), a clause argued there, not a remark | PR #9292 |
  | Part II §2(b), (c) | EllipticCurveEnvironmentsPartII 1.2(b), (c) | design on the board |
  | Part II §4(a), (d) | 1.4(a), (d) | design on the board |
  | Part II §5 | 1.5 | design on the board |
  | SimultaneousTranslatedFlags §§1, 2(a)–(c) | SimultaneousTranslatedFlags 1.1, 1.2(a)–(c) | DESIGN #47923 |
  | SimultaneousTranslatedFlags §3(a), (g) | 1.3(a), (g) | DESIGN #47923 |
  | SimultaneousTranslatedFlags §4(a), (d), (f) | 1.4(a), (d), (f) | DESIGN #47923 |
  | SimultaneousTranslatedFlags §5(a) (comparison) | 1.5(a) | DESIGN #47923 |
  | PointInsertionForFlagsPartVI §5(c) | PointInsertionForFlagsPartVI 2.5(c) | DESIGN #48004 |

  Two filed citations need care. "Part I §7 (Remark) compares normalisations in one variable" is Part I
  2.7(d), the comparison of S(d, z) with `TauCeti.thetaSections` for d ∈ ℕ. "Part II §5, whose condition
  for equal degrees does not arise" is Part II 1.5 with (d, z) := (n²d, n·r) and (e, w) := (Q_D(w), ⟨w, z⟩):
  0 < n²d < Q_D(w) excludes its case e = d.
- **C3, citations of the sources.**
  - The manuscript is OAI26BSD (the filing's M1), cited by printed number and page, all checked
    (report): Lemma 3.24 p. 44 (proof pp. 44–45); Definitions 4.21–4.24 p. 131; Theorem 4.25 p. 132; §4.5.6
    from p. 148; §4.5.7 from p. 152. For the closing subsection only.
  - The formal library is OAI26lib (lean/OAI/NumberTheory/RankCircuits/Spectral/Exterior at commit
    25d68c0), cited by file and declaration name and never by line. Every filed "EX/File.lean:N" becomes
    the declaration the filing names beside it; all 101 named locators were checked (report). The
    filing's abbreviation EX may stay in Locators lines if the Conventions define it.
  - The filed Mathlib and Tau Ceti "Source" lines carry file line numbers; cite the declarations by name
    only (all 42 exist at the pins, report).
- **C4, what Mathlib already carries.** Define no new object where Mathlib has it:
  - the contraction ⟨v, x⟩ is Mathlib's `Fintype.linearCombination` over ℤ (as filed), and the laws of
    1.1(a) are its linearity together with `Matrix.dotProduct_mulVec` and `Matrix.vecMulVec_mulVec`;
  - the Gram matrix G(v) of 2.4(f) is Vᵀ·V for the integer matrix V with rows v_j; its symmetry and
    positive semidefiniteness are `Matrix.isSymm_transpose_mul_self` and
    `Matrix.posSemidef_conjTranspose_mul_self` with `Matrix.conjTranspose_eq_transpose_of_trivial`;
  - positive definiteness in 1.3(a) is defined as filed ((v·w)²·d < Q_D(w) for every nonzero w ∈ ℤ^I).
    At the pin `Matrix.PosDef` is phrased through finitely supported vectors, so its agreement with 1.3(a)
    for symmetric D is a remark (`Matrix.posDef_iff_dotProduct_mulVec`), not the definition.
- **C5, "multiplier".** Part I 2.5 defines a *multiplier of degree d*, used in the routes of 1.2. The
  filed relation U ⊑ V calls its nowhere-vanishing function a multiplier too. Follow
  SimultaneousTranslatedFlags (its brief, C4): call it a *nowhere-zero factor* and the relation
  *containment up to a factor*, keeping the symbol ⊑.
- **C6, homonyms.** The Conventions record each once and keep the symbols apart inside a section:
  - *b*: integral vectors a, b ∈ ℤ^I (Notation; the route of 1.3(b)) versus the shift point b ∈ ℝ² of
    2.6, versus Part I's coefficient b and auxiliary point b_J. Give the shift point of 2.6 its own
    letter and record that Part IX writes Δ_(v,z) for Δ_(v,b).
  - *Δ_(v,b)* always carries its subscripts; it is neither Part II's discriminant Δ nor
    SimultaneousTranslatedFlags' shifted ζ-value Δ(P).
  - *D, E*: integral matrices versus Part I's derivative D_(d,z), which 2.6 uses through Part II 1.2(c)
    in the same route, and versus the environment E (absent here). The derivative always carries (d, z).
  - *P, Q*: the padding P_i, the period operators P^D_(a,l), and P ∈ T², Q: I → T² in the route of 2.6;
    Q_D(a) the form, and Part I's nome Q. Rename the points of the 2.6 route.
  - *c*: c ∈ ℤ in 1.3(b), the number c_i = #I·L_i² + 1 of 2.5(b) (the Lean's `copies`), the constant c₀
    of 2.6, and Part I's coordinate c(z). Part IX writes κ_i for c_i, which clashes with Part I's chart κ;
    choose a letter free in Parts I–II and STF I and say what Part IX's κ_i is.
  - *e*: the basis vectors e_i versus e = n²d + Q_D(w) in the route of 1.3(b) versus Part I's
    e(w) = exp(2πiw). *L*: the bounds L: I → ℕ versus the functional of the route of 1.2(f) versus Part I's
    logarithmic derivative L(τ, w). Rename the route-only letters.
  - *s, t*: sections s, t ∈ S(d, r) (1.3), sample points s ∈ X, the variable t of a cut, and Part I's
    scale s of theta data. *u*: readings u: X → ℂ, u(x) = ⟨v, x⟩/n and the interpolation points of 1.3(b),
    u ∈ ℤ^I in 2.4(h) and 2.5(c), and Part I's first coordinate u(z). *X*: the sample set versus Part II's
    section X ∈ S(2, 0).
  - *G(v)* versus the grids G_n; *R₁₀* versus R(d, z; x); *B(D, z; x)* versus Part II's coefficient B.
    Part IX cites G(v), R₁₀ and B by these names: keep them, each with one Conventions sentence.
  - *cut* (a corrected restriction to a line) is not Part VII's map cut of a palette nor a cut of an
    additive category. *pencil*: the pencil trick (Part II 1.5 and 1.3 here) versus pencils of
    SimultaneousTranslatedFlags 1.3(a), used in 2.4(c). *test*: a family of tests on x (2.5(e)) is a
    family of pencil readings, not a test on a job (SimultaneousTranslatedFlags 1.5(a)) nor a test
    prime. *period*: l ∈ ℤ². *move*, *buffer*, *padding*, *axis pair*, *dilated*: the collection's words,
    each defined at first use.
- **C7, the Remark of 1.1 and the comparisons.**
  - The Remark compares, and proves nothing: S_I(D, z) is defined by line tests for every integral D.
    It may name Tau Ceti `TauCeti.AppellHumbertData` with `thetaSpace` and `mem_thetaSpace_iff`,
    AbelianSchemesAndArithmeticModuli §A5.3 and Part I 2.7(d) (C2). It must not claim the identification
    with theta functions on (ℂ/Λ_τ)^I; for symmetric D its converse direction would need joint holomorphy
    from holomorphy along lines (a Hartogs-type statement absent from Mathlib), and the filing uses none.
  - 1.2(b) may compare with Tau Ceti `TauCeti.AppellHumbertData.twistedTranslate` and
    `twistedTranslate_twistedTranslate`. The averaging of 1.2(f) may name Mathlib
    `Representation.averageMap` and `Representation.isProj_averageMap` as the model; the route uses the
    finite average directly. 2.4(f) may compare with Mathlib `Matrix.gram` and
    `Matrix.gram_eq_conjTranspose_mul`.
  - LiftedTorsionGridInterpolation §14 is a neighbour (Consolidation); a Compare line at most.
- **C8, direction of supply.**
  - Suppliers come earlier in the merge order: Parts I and II, SimultaneousTranslatedFlags and
    PointInsertionForFlagsPartVI. ORDER.txt lists Part I (line 93) and Part II (line 173), and neither
    SimultaneousTranslatedFlags nor PointInsertionForFlagsPartVI nor this part: the design job places this
    part after those two and before Part IX. None of the suppliers cites this part as a supplier
    (searched, report): the briefs of SimultaneousTranslatedFlags and PointInsertionForFlagsPartVI list it
    as a consumer, and the latter puts it on its never-on-a-Needs-line list.
  - Of the other parts of the family it uses only Parts I and II (as filed). No Needs line names a
    consumer. The filed family overview (headlines of Parts I–V, "proved in Part V §3(d)") becomes prose
    without § ids, as in Parts IV–VII.
- **C9, statuses.**
  - As filed: every lettered item of 1.1–1.3 and 2.4–2.6 is T1; the items restate declarations of the
    files at their locators, proved in the collection's Lean development (no sorry, admit, axiom or
    native_decide in the eleven files; report).
  - G1 (2.5(h), 2.6(c)) and G2 (1.2(g)) are T1, argued here: they have no counterpart in the Lean.
  - The Statuses paragraph says "in the files the Locators lines name" and names the clauses argued here
    as exceptions. The filed conventions on finiteness, enumerations, universes and decidable equality
    stay as filed (decidable equality of I is implicit where diag(·) or the separation of variables
    appears; no count depends on the instance).
- **C10, the acceptance test (`Suggested.lean`).**
  - Statable now with Mathlib alone, each with `sorry`: 2.4(g), the packing (headline), with G(v) as a
    simple definition (Σ_j vecMulVec (v j) (v j), or Vᵀ·V); 2.4(h), the circuit; and 2.5(c), positivity.
  - Statable with Part I's `Suggested` module (`HamelProjection`, `hamelPhase`, `ThetaData`,
    `ThetaData.thetaSectionSpace`, `latticeMultiplier`): 1.3(c), the pencil trick on a product
    (headline), and 1.2(f), descent (with G2), with the cut, S_I(D, z) (a `Submodule ℂ ((I → ℝ × ℝ) → ℂ)`
    with a real body) and the n-dilated predicate as simple definitions; ε(l) is
    `latticeMultiplier β l 0`. Nothing of Part I is defined again.
  - 2.5(f) and 2.6(b) need cells, ⊑, pencils and readings, which are SimultaneousTranslatedFlags 1.2–1.4.
    Import them from its `Suggested` module if its design provides them by the time of this design;
    otherwise do not define them again here: state those headlines in the README only and say why in the
    report.
  - No sorry'd data and no `set_option`. Import the Mathlib modules used, not all of Mathlib. Lean names
    avoid the collection's (`Sec`, `Loose`, `deck`, `book`, `Below`, `pair`, `tens`) where a Mathlib or
    Tau Ceti name would collide.

## Final targets

Each target is as filed (the whole statement is in `filed.md`, at the filed §), at the declarations of C3.
Notation of the filing, after C5–C6: T is theta data (Part I 2.5) with phase φ (Part I 1.3(b)), I a finite
index set, a, v, w ∈ ℤ^I, D, E, M ∈ M_I(ℤ), Q_D(a) = (Da)·a, z, ρ ∈ (ℝ²)^I.

**Layer 1 (filed §§1–3).**

- **1.1.** (a) Tensors (v⊗t)_i = v_i·t and contractions ⟨v, x⟩ = Σ_i v_i·x_i in an abelian group A, with
  the laws as filed. (b) For D ∈ M_I(ℤ), f: (ℝ²)^I → ℂ: the cut cut_D(f; a, x)(t) = f(x + a⊗t)·φ(⟨Da, x⟩, t),
  and f ∈ S_I(D, z) when every cut_D(f; a, x) lies in S(Q_D(a), ⟨a, z⟩ + ⟨Da, x⟩); D need not be symmetric.
  (c) Constants lie in S_I(0, 0); S_I(D, z) is a ℂ-subspace; S_I(D, z)·S_I(E, ρ) ≤ S_I(D + E, z + ρ), and
  finite products add classes. (d) For h ∈ S(d, r), x ↦ h(⟨v, x⟩) lies in S_I(d·vvᵀ, v⊗r). With the Remark
  (C7). (Exterior/Tensors `tens`, `pair`, `pair_tens`, `map_pair`, `outer`; Exterior/Sections `cut`,
  `Sec`, `sec_const`, `space`, `space_mul`, `Sec.prod`, `sec_pull`.) T1.
- **1.2.** For n ∈ ℕ: (a) n-dilated sections of class (D, z) and their closure under scalars and finite
  sums. (b) The period operators P^D_(a,l) f(x) = f(x + a⊗l)·φ(⟨Da, x⟩, l)/ε(l)^(Q_D(a)), with P^D_(a,0) = id,
  the product law, composition for periods, and commutation for symmetric D. (c) Sections are fixed by
  every P^D_(a,l) with l a period, and n-dilated ones by P^D_(a,nl). (d) For n ≠ 0, an n-dilated f fixed by
  every P^D_(a,l) (l a period) lies in S_I(D, z). (e) For symmetric D, P^D_(a,l) keeps n-dilated sections.
  **(f) Descent.** For n ≠ 0, D symmetric, s, t ∈ S_I(E, ρ), h ∈ S_I(E + D, ρ + z) and n-dilated f, g of
  class (D, z) with h = sf + tg, there are u, v ∈ S_I(D, z) with h = su + tv; nothing is assumed on the
  zeros of s, t, and E need not be symmetric. (g) G2, below. (Exterior/Deck `Loose`, `deck`, `deck_mul`,
  `deck_add`, `deck_comm`, `Sec.fixed`, `Loose.fixed`, `Loose.strict`, `Loose.shift`; Exterior/Descent
  `descent`.) T1; (g) argued here.
- **1.3.** (a) Q_(D − d·vvᵀ) is positive definite on ℤ^I when (v·w)²·d < Q_D(w) for every nonzero w ∈ ℤ^I.
  (b) The fibre step, as filed. **(c) The pencil trick on a product (headline).** Let d > 0, r ∈ ℝ²,
  s, t ∈ S(d, r) with no common zero, D symmetric with Q_(D − d·vvᵀ) positive definite on ℤ^I, and
  F ∈ S_I(d·vvᵀ + D, v⊗r + z). Then F(x) = s(⟨v, x⟩)·U(x) + t(⟨v, x⟩)·V(x) for all x ∈ (ℝ²)^I, for some
  U, V ∈ S_I(D, z). (Exterior/Fiber `fiber_trick`; Exterior/Pencil `Deep`, `pencil_trick`.) T1.

**Layer 2 (filed §§4–6).** X is a set and x: X → (ℝ²)^I a family of points.

- **2.4.** (a) B(D, z; x) = x*S_I(D, z), with B(D, z; x)·B(E, ρ; x) ≤ B(D + E, z + ρ; x), 1 ≤ B(0, 0; x) and
  the finite-product law up to a factor. (b) R(d, r; ⟨v, x⟩) ≤ B(d·vvᵀ, v⊗r; x). (c) Removal of a pencil:
  if a pencil p reads u at ⟨v, x⟩ and D is symmetric with Q_(D − 2·vvᵀ) positive definite, then
  B(2·vvᵀ + D, v⊗z_p + z; x) ⊑ cell(u)·B(D, z; x). (d) Diagonal classes: slices, the bound by
  ∏_i R(d_i, z_i; x(i)), and products of one-variable sections. (e) Monotonicity under a section of the
  difference class without zeros on the points. (f) G(v) = Σ_j v_j v_jᵀ = VᵀV, symmetric, with
  v_(ji)² ≤ G(v)_(ii) and Q_(G(v)) ≥ 0. **(g) Packing (headline).** For L: I → ℕ, P_i = 4·#I·L_i² and R₁₀ the
  disjoint union of two slots and two sets of four slots: every symmetric M ∈ M_I(ℤ) with
  |M_(ij)| ≤ L_i·L_j for all i, j has a family v: I × I × R₁₀ → ℤ^I with G(v) = 2M + diag(P). (h) For
  u ∈ ℤ^I with |u_i| ≤ L_i: G(v) + 2·uuᵀ = diag(P) for some v on I × I × R₁₀, and a family v′ on
  {0, 1} ⊔ (I × I × R₁₀) with v′(0) = u and G(v′) = diag(P). (Exterior/Book `book`, `book_mul`,
  `one_le_book`, `book_collect`, `series_le_book`, `book_extend`, `book_diagonal`, `sec_diagonal`,
  `book_mono`; Exterior/Packing `gram`, `gram_sym`, `gram_nonneg`, `gram_bound`, `padding`, `pack`,
  `pack_neg`, `PackSlots`, `circuit`.) T1.
- **2.5.** For L: I → ℕ and P as in 2.4(g): (a) for X, J finite, v: J → ℤ^I and d: I → ℤ with all d_i ≥ 2,
  some f ∈ S_I(G(v) + diag(d), z) has no zero on the points. (b) With c_i = #I·L_i² + 1 and the buffer
  H(L) = diag(4c_i): for X finite and E − D symmetric with |(E − D)_(ij)| ≤ L_i·L_j, B(2D, z; x) ⊑
  B(2E + H(L), ρ; x) for all labels z, ρ. (c) For |u_i| ≤ L_i, Q_(H(L) − 2·uuᵀ) is positive definite.
  (d) Axis pairs (α, β) for x (pencils p, q reading α_i, β_i at x(i), z_q = −z_p, [z_q] ≠ [z_p]) and
  B(diag(4m_i), 0; x) ⊑ ∏_i (cell(α_i)·cell(β_i))^(m_i). (e) Families of tests (v, u) on x. **(f) The
  comparison (headline).** For X, J, K finite, (α, β) axis pairs for x, (v, u) and (w, q) families of tests
  on x indexed by J and K with |G(w)_(ij) − G(v)_(ij)| ≤ L_i·L_j and |w_(ki)| ≤ L_i:
  ∏_(j∈J) cell(u_j) ⊑ (∏_(k∈K) cell(q_k))·∏_(i∈I) (cell(α_i)·cell(β_i))^(c_i); no bound on the rows v_j.
  (g) The diagonal comparison, for any X, when G(v) = diag(m) and each p_j reads u_j while its flip reads
  q_j at ⟨v_j, x⟩. (h) G1, below. (Exterior/Buffer `nonzero_gram`, `copies`, `buffer`, `absorb`,
  `buffer_deep`; Exterior/Compare `BasisPairs`, `seed`, `Tests`, `generate`, `compare`,
  `diagonal_compare`.) T1; (h) argued here.
- **2.6.** (a) Δ_(v,b)(y) = ζ([⟨v, y⟩] + [b]) − Σ_i v_i·ζ([y_i] + [b]) (b ∈ ℝ², renamed under C6). (b) For X
  finite, axis pairs (α, β), c₀ ∈ ℂ and |v_i| + 1 ≤ L_i, if all [⟨v, x_s⟩] + [b] and [(x_s)_i] + [b] are
  nonzero, then cell(s ↦ Δ_(v,b)(x_s) + c₀) ⊑ ∏_i (cell(α_i)·cell(β_i))^(c_i). (c) G1, below.
  (Exterior/Eta `defect`, `sec`, `below_defect`.) T1; (c) argued here.

**General statements (principle 3; final targets beside the filed ones).** The filed statements are at the
generality of the collection's Lean, which is already general in the theta data, the finite index set
and the matrix D (symmetry only where the routes need it). Two hypotheses are stronger than the routes
need; the filed statements stay, word for word, as instances.

- **G1. Pencil pairs in place of axis pairs (2.5(h), 2.6(c)).** Call (α, β) *pencil pairs* for x if for
  every i ∈ I there are pencils p_i, q_i of T reading α_i, β_i at x(i) with [z_(q_i)] ≠ [z_(p_i)], with no
  condition z_(q_i) = −z_(p_i).
  - (i) For every such choice and m: I → ℕ, B(diag(4m_i), (m_i·(z_(p_i) + z_(q_i)))_i; x) ⊑
    ∏_i (cell(α_i)·cell(β_i))^(m_i). Route: 2.4(d) and SimultaneousTranslatedFlags 1.4(f), which needs only
    [z_q] ≠ [z_p], with the finite-product law of its 1.2(b).
  - (ii) The conclusion of 2.5(f) holds for pencil pairs. Route: the filed one, starting the induction
    of its Step 3 at S = ∅ with the label ρ_∅ = (c_i·(z_(p_i) + z_(q_i)))_i by (i) at m = c; Step 2 holds
    for every label (2.5(b)).
  - (iii) The conclusion of 2.6(b) holds for pencil pairs. Route: the filed one, with 2.5(b) in Step 4
    landing in B(H(L), ρ_∅; x), then (i).
  - 2.5(g) keeps axis pairs: X is arbitrary there and no label can be absorbed.
  - Why it matters: the conclusions are statements about two pencils with distinct label classes in
    each coordinate; the equality z_q = −z_p is a feature of the collection's flips, not of the argument.
- **G2. Descent for finite families (1.2(g)).** Let n ≠ 0, D symmetric, K finite, s_k ∈ S_I(E, ρ) and f_k
  n-dilated of class (D, z) for k ∈ K, with h = Σ_k s_k·f_k ∈ S_I(E + D, ρ + z). Then h = Σ_k s_k·u_k for
  some u_k ∈ S_I(D, z). Route: the filed route of 1.2(f) coordinatewise. A family is good for a finite set
  of moves if all its members are n-dilated, fixed by those moves, and satisfy the identity. The averaging
  applies to every member, and the identity survives the product law of 1.2(b). The functional on germs
  gives every u_k. The filed 1.2(f) is the case of two terms.

**Closing subsection (filed "What the manuscript states").** The comparisons with OAI26BSD listed in C3,
one line each, in the design's own words. No statement of the manuscript is a route input.

## Suppliers

On main (opened and checked at the content checkout, report):

- **AbelianSchemesAndArithmeticModuli** §A5.3 (the Appell–Humbert theorem): a comparison for the Remark of
  1.1 only.
- **CanonicalModelsAndGonality** §3.7: named only through Part II 1.5's Compare line (the general
  base-point-free pencil trick); not a Needs item here.
- Mathlib: `Fintype.linearCombination`, `dotProduct`, `Matrix.vecMulVec`, `Matrix.mulVec`,
  `Matrix.dotProduct_mulVec`, `Matrix.vecMulVec_mulVec`, `Submodule.span_mul_span`, `Submodule.mul_def`,
  `Submodule.mapHom`, `Submodule.prod_span`, `Filter.Germ`, `Filter.Germ.coe_eq`,
  `LinearMap.exists_leftInverse_of_injective`, `Module.finBasis`, `Module.Basis.sum_repr`,
  `Matrix.det`, `Matrix.exists_mulVec_eq_zero_iff`, `Matrix.cramer`, `Matrix.mulVec_cramer`,
  `Matrix.IsSymm`, `Matrix.isSymm_transpose_mul_self`, `Matrix.PosSemidef`,
  `Matrix.posSemidef_conjTranspose_mul_self`, `Matrix.posSemidef_iff_dotProduct_mulVec`,
  `Matrix.PosDef`, `Matrix.posDef_iff_dotProduct_mulVec`, `QuadraticMap.PosDef`, `Int.instTrivialStar`,
  `Int.instStarOrderedRing`, `Matrix.conjTranspose_eq_transpose_of_trivial`, `Nat.sum_four_squares`;
  comparisons `Representation.averageMap`, `Representation.isProj_averageMap`, `Matrix.gram`,
  `Matrix.gram_apply`, `Matrix.gram_eq_conjTranspose_mul`. Tau Ceti (comparisons only):
  `TauCeti.thetaSections`, `TauCeti.mem_thetaSections_iff`, `TauCeti.AppellHumbertData`,
  `TauCeti.AppellHumbertData.thetaSpace`, `TauCeti.AppellHumbertData.mem_thetaSpace_iff`,
  `TauCeti.AppellHumbertData.twistedTranslate`, `TauCeti.AppellHumbertData.twistedTranslate_twistedTranslate`.
  All found in the pinned copies (report).

On the board or in roadmap pull requests (they must precede this part; ids per C2):

- **EllipticCurveEnvironments** (Part I, roadmap PR #9292): 1.1(a), (c), (d) (the torus, z/n, T²
  infinite); 1.2, 1.3(b) (bicharacters, the phase, φ(l, m)² = 1 on ℤ²); 2.5 (theta data, ψ_z, ζ, ε, μ,
  multipliers, S(d, z)); 2.6(a)–(c) (the calculus, including the converse for pull-backs by n ≥ 1 and the
  zeros of ψ_z); 2.7(c) (generic properties); 2.7(d) (comparison only); the β convention (every statement
  for every Hamel projection).
- **EllipticCurveEnvironmentsPartII** (design on the board): 1.2(b), (c) (mildness and ζ-fillings, for
  2.6); 1.4(a), (d) (finite dimension, interpolation points); 1.5 (the pencil trick in one variable).
- **SimultaneousTranslatedFlags** (Part I of its roadmap; triaged, DESIGN #47923): 1.1 (spaces on a set);
  1.2(a)–(c) (pullback, ⊑ and its product laws, cells); 1.3(a), (g) (pencils and flips; sections of degree
  ≥ 2 without zeros on a finite family); 1.4(a), (d), (f) (evaluation images, readings, the axis bound);
  1.5(a) (comparison only).
- **PointInsertionForFlagsPartVI** (triaged, DESIGN #48004): 2.5(c) (separation of variables), for
  2.4(d).

Additions requested of other roadmaps: none. The filing asks for none ("It adds no statement to another
roadmap"), and none is needed: every cited statement was read where it stands and states what the route
uses (report).

## Consumers

- **EllipticCurveEnvironmentsPartIX** (target #46987): cites §1(a) (vectors, diag, contractions), §4(f)–(h)
  (G(v), P_i, R₁₀, the circuit), §5(b) (c_i, which it writes κ_i), §5(d)–(g) (axis pairs, families of
  tests, the comparison on fibres, the diagonal comparison), §6(a), (b) (Δ_(v,b), which it writes
  Δ_(v,z)). These letters are binding (C1).
- The programme's end goals, RankAndOrderOfVanishing (#7620) and ZerosOfEllipticLFunctions (#7622): the
  collection's proofs on rank and zeros import these files through Part IX's pools of queries. Neither
  roadmap cites this part; they are not Needs edges.
- No other open target, design, roadmap pull request or main roadmap cites this part or the Exterior
  files (census, report).

## Sources

| Key | Work | Locators used | Where read | Licence class | Status |
| --- | --- | --- | --- | --- | --- |
| OAI26BSD | OpenAI, On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over Q, preprint, Dec. 19, 2026 edition | Lemma 3.24 p. 44 (proof pp. 44–45); Definitions 4.21–4.24 p. 131; Theorem 4.25 p. 132; §4.5.6 (from p. 148); §4.5.7 (from p. 152) | openai/math at 25d68c0, preprints folder, paper.pdf | author-page (Apache-2.0) | certified |
| OAI26lib | OpenAI, formal library, lean/OAI | RankCircuits/Spectral/Exterior: Tensors, Sections, Deck, Descent, Fiber, Pencil, Book, Packing, Buffer, Compare, Eta, by declaration name | openai/math at 25d68c0, lean folder | author-page (Apache-2.0) | certified |

Both are machine-written and unrefereed; both are already the family's keys and are recorded in this
package's `sources.toml` under the same keys. The pinned Mathlib and Tau Ceti are read in place. No text
is missing: there is no `needs-references.toml` request.

## Risks

- **Board-only suppliers.** Part I is a draft roadmap PR; Part II is a design on the board;
  SimultaneousTranslatedFlags and PointInsertionForFlagsPartVI are triaged with designs blocked. The main
  inputs of Layer 2 (⊑, cells, pencils, readings, the separation of variables) live in the last two. Their
  ids follow the family pattern but may move with their designs: the design re-checks each id of C2
  against the supplier's current text. Section checks may report these suppliers as UNRESOLVED; that is
  sequencing, not a defect.
- **The acceptance test.** 2.5(f) and 2.6(b) can be stated in `Suggested.lean` only once
  SimultaneousTranslatedFlags' `Suggested` module exists (C10). The packing, positivity, descent and the
  pencil trick on a product are statable now.
- **No identification with theta functions on a complex torus.** Proving that S_I(D, z) for symmetric D
  is a space of Appell–Humbert theta functions would need joint holomorphy from holomorphy along lines,
  which the libraries lack. The filing neither states nor uses it; a design that claimed it would fail
  (C7).
- **Homonyms.** Many letters carry two or three meanings across Parts I–II, SimultaneousTranslatedFlags
  and this part, some inside one route (C6). A design that keeps them will be refused by review.
- **Machine-written sources.** The manuscript and the Lean are unrefereed. The routes were checked by hand
  here (report), so the README's T1 routes do not depend on trusting the Lean; the manuscript serves
  only the closing comparison.
