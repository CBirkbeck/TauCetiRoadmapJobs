Verdict: design
Name: LiftedTorsionGridInterpolation
Base: none
Owner: none

# Lifted torsion grid interpolation, Part I: values and budgeted filtrations over a nonarchimedean absolute value, integral spans, pull-backs and tensor filtrations, elimination with unit pivots, the quadratic order of a Frobenius trace, and sections with poles on a torsion grid

Filed as board issue #46056. The filed text (`packages/LiftedTorsionGridInterpolation/filed.md`) is the
specification, and the design reads all of it. This brief records the verdict. It binds the design to
the conventions C1–C10 and to the general statement G1 below. The report
(`reports/TARGET-LiftedTorsionGridInterpolation.md`) records the searches, the check of every filed
locator against the formal library and the manuscript, and the consumer census.

## Scope

**The family.** Each part of LiftedTorsionGridInterpolation is filed as its own target. This entry opens
the family: it is a new roadmap (`design`). The later parts will be `part-ii` of it, as in the
EllipticCurveEnvironments family.

| Part | Roadmap | Where it stands (2026-12-27) | Ids |
| --- | --- | --- | --- |
| I | LiftedTorsionGridInterpolation | this target, #46056 | 1.1–1.8, 2.9–2.16 (C1) |
| II | LiftedTorsionGridInterpolationPartII | target #46057, available, no file yet | fixed by its triage |
| III | LiftedTorsionGridInterpolationPartIII | target #46830, available, no file yet | fixed by its triage |

The README describes Parts II and III by name and filed subject only. It gives no ids for them and
plans none of their contents.

**What this part owns.** It restates sixteen files of the collection's formal library
(lean/OAI/NumberTheory/RankCircuits/Crystal), in two layers named by their mathematics. Layer 1 uses no
elliptic curve, and Layer 2 needs Layer 1. Inside Layer 1, 1.2–1.6 build on 1.1 in the filed order;
1.7 needs only 1.1 and 1.8 needs nothing earlier. Their places stay as filed, because the consumers cite
the filed numbers (C1). Inside Layer 2 the order is forced: sheets (2.9), the clean class (2.10),
dictionaries (2.11), then sparse integration (2.12) and the centre and crystal filtrations (2.13), then
bivariate sections (2.14), the bead combination (2.15) and effects (2.16).

1. **Layer 1, values, budgeted filtrations and the Frobenius order (filed §§1–8, ids 1.1–1.8).**
   - 1.1 The value: a nonarchimedean absolute value with an element s of value in (0, 1); the radii r_i,
     the balls B_i (B_0 the valuation ring), congruence at depth i, exactness, and their laws.
   - 1.2 Filtrations of B_0-valued functions with budgets in a canonically ordered commutative monoid;
     the soft filtration at depth n; fractions and packs; hardening.
   - **1.3 Two estimates; (a) powers with one denominator (headline)**, (b) inverses, (c) inverses near 1.
   - 1.4 Integral spans over B_0 and congruence to a span at depth i (Through_i).
   - 1.5 Pull-backs with one common denominator, the tensor filtration on a product, and an adjoined
     function.
   - **1.6 Rows and columns: a matrix with rows and columns in two filtrations lies in their tensor
     filtration (headline).**
   - **1.7 Elimination with unit pivots: integral solutions descend to a subfield and keep their units
     (headline).**
   - 1.8 The quadratic order of a trace t with t² + 1 ≤ 4q, its embedding in ℂ, the laws of its size, and
     density with covering radius 1 + √q; the filed Comparison, and the new last clause (d) (C6).
2. **Layer 2, sheets (filed §§9–16, ids 2.9–2.16).**
   - 2.9 Sheets, poles, baskets, labels and denominators; covers, the spaces Mer_A, mild functions,
     approximately mild functions and peaks.
   - 2.10 The clean class (a definition, a hypothesis wherever it is named) and its consequences (a)–(f),
     among them peeling.
   - 2.11 Keys; **(c) the dictionary (headline)**; (d) one pole, (e) simple poles, (f) separation and
     (g) chopping.
   - **2.12 Sparse integration, (a) two-cluster and (b) three-cluster forms (headline).**
   - 2.13 Centre and crystal filtrations of a pole, samples, the full class (a definition), the
     consequences (c) and the pull-back criteria (d).
   - 2.14 Fibres, quads and tiles on G × G.
   - **2.15 Stones and the bead combination (headline).**
   - 2.16 Effects of maps of the grid; (a), (b), **(c) combination, probe and bead (headline)**, (d).
3. **The closing comparison (filed §17).** OAI26BSD §4.10, Definition 4.112, Theorem 4.113 with its
   proof, Example 4.114, and the proof of Theorem 4.121, one line each in the design's own words. It is
   the section "Relation to the manuscript", not a `### k.n` target.

**Boundaries.**

- *Not here: the torus and theta sections.* The torus T², the class map, the lift P̃ (`torusLift`), the
  grids G_n, the Hamel projection and the phase φ, theta data with ψ_z, the coordinates x, y, ζ, the
  spaces S(d, z), their calculus, division and factorisation are EllipticCurveEnvironments 1.1, 1.3,
  2.5–2.7 (C3). ζ-fillings, residue sections and "mild with defect" are EllipticCurveEnvironmentsPartII
  1.2(b), (c).
- *Not here: what holds at a test prime.* That the sheet of a test prime is clean and full, the lifting of
  points, local expansions and the Frobenius data are LiftedTorsionGridInterpolationPartII (filed §§1–5,
  13). Global interpolation and the Frobenius order acting on the grid are
  LiftedTorsionGridInterpolationPartIII. This part names them in prose only (C5).
- *Not here: the other files of the Crystal folder.* FrobeniusShearsOnGrids II–IV (#46788, #46995,
  #47125) restate Crystal/Duet, Wire, Spin, Round, Quilt, Swap, Lift, Hue, Maneuver, Mesh, Sole,
  Occlusion, Wave, Litmus, Seal, Breeze and Whirl. None of them restates a file of this part; Parts III
  and IV of that family cite 1.8(a), (b) (Consumers).
- *A neighbour, not an overlap.* SimultaneousTranslatedFlags (#46270) §8(e) descends linear systems
  with disequations to a number field with bounded heights (Spectral/Descend). That is another
  statement: it has heights and no value, and no units are kept. 1.7 descends integrality and units for
  a nonarchimedean value.
- *Comparisons, never inputs* (C6): EllipticCurves 1.12 and AbelianVarietiesOverFiniteFields 8.3 (for
  1.8); ModularCurves 1.3 (for 2.11(d)); EllipticFunctionsLiouvilleTheory 1.1,
  EllipticCurveEnvironmentsPartII 1.3(c) and EllipticCurveEnvironmentsPartIV 2.2(a), (d) (for 2.9);
  Tau Ceti `TauCeti.QuadraticOrder.numberFieldOrder`, `TauCeti.QuadraticOrder.equivToSubalgebra`,
  `TauCeti.QuadraticOrder.complexOrder` and `TauCeti.QuadraticOrder.equivComplexOrder` (for 1.8).

**Consolidation.** Every open target and design on the board was compared by object (report). None plans
values with budgeted filtrations, fractions and packs, pull-backs with a common denominator, tensor
filtrations with a row-and-column criterion, an elimination lemma with unit pivots, or sheets with poles
on a torsion grid. The filings that name this roadmap (LiftedTorsionGridInterpolation II and III,
FrobeniusShearsOnGrids III and IV) cite it by filed § and are consumers. EllipticJetMatrixKits,
TorsionGridTransferMatrices I, III and V, ArcsAndDiscsOnAmbientAbelianVarietiesPartIV and the
EllipticCurveEnvironmentsPartV report mention the family only to set it apart: they share words
("torsion grid", "budget", "tile"), not objects. EllipticCurveEnvironmentsPartVI names Parts II and III
as its own consumers. No merge, and no duplicate.

## Corrections and conventions (binding on the design)

- **C1, section ids.**
  - Layer 1 is 1.1–1.8 and Layer 2 is 2.9–2.16: the filed § is the minor id, the layer the major id, as
    in the EllipticCurveEnvironments family. The Conventions say once that "§n(x)" in the family's
    numbering is clause (x) of the section whose minor id is n.
  - Clause letters stay as filed. The consumers cite them (Consumers): Part II cites §§1(b), 2(b), (c),
    3(a), (c), 5–8, 9(c), (d), 10, 11(c), 12(a), 13(a)–(c), 14(b)–(d), 15 and 16(a)–(d); Part III cites
    §§1(b), 2(c), (d), 4(a), (b), 5(b), (c), 7, 8, 9(a)–(c), 10(f), 11(e), 13(a), (c)(iii), 14(d), 15 and
    16(c)(ii), (iii); FrobeniusShearsOnGrids III and IV cite §8(a), (b). New material is a last clause or
    a remark only. The one new clause is 1.8(d) (C6).
  - The filed §17 is the section "Relation to the manuscript". Part II's filing cites "Part I §17" twice,
    in its own comparisons; the report records that those citations become that section.
  - Suppliers are cited by the ids their roadmaps adopt. The filed citations translate as follows:
    - EllipticCurveEnvironments (roadmap PR #9292) "§1", "§1(b)", "§3", "§5", "§6(a)–(c)", "§7(a), (b)"
      are 1.1, 1.1(b), 1.3, 2.5, 2.6(a)–(c), 2.7(a), (b). Its "Notation" (up(P) = P̃) is its Conventions,
      `torusLift`.
    - EllipticCurveEnvironmentsPartII (board package PR #47649) "§2", "§2(b)", "§2(c)", "§3(c)" are 1.2,
      1.2(b), 1.2(c), 1.3(c).
    - EllipticCurveEnvironmentsPartIV (DESIGN #46453) "§2(a), (d)" are 2.2(a), (d).
    - EllipticCurves 1.12, AbelianVarietiesOverFiniteFields 8.3, ModularCurves 1.3 and
      EllipticFunctionsLiouvilleTheory 1.1 are cited as filed (on main).
- **C2, citations of the sources.**
  - The manuscript is OAI26BSD (the filing's M1), cited by printed number and page, all checked (report):
    §4.10 p. 272, Definition 4.112 p. 273, Theorem 4.113 and Example 4.114 p. 274, the paragraph "An
    integral basis at the crossing prime" in the proof of Theorem 4.113 p. 275, Theorem 4.121 p. 286 with
    its proof pp. 287–288. It serves only the section "Relation to the manuscript".
  - The formal library is OAI26lib (lean/OAI/NumberTheory/RankCircuits at commit 25d68c0), cited by path
    and declaration name and never by line. Every filed "File.lean:N" becomes the declaration the
    filing names beside it. All 35 numbered locators and every named declaration were checked (report).
    The abbreviations C and EC are the filing's; a Locators line may use them if the Conventions define
    them.
- **C3, the general statement G1 is a final target beside the filed ones** (Final targets). The filed
  statements over ℂ stay, word for word, as its instance, and Layer 2 and the later parts use that
  instance.
- **C4, statuses.** The filed "proved in the collection's Lean development" is true of the declarations
  the Locators lines name. The Lean uses none of Mathlib `IsRingFiltration`, `Submodule.span`, Tau Ceti
  `AbsoluteValue.toValuation`, `Submodule.isClosed_saturation_iff`, `TauCeti.QuadraticOrder` or
  `PeriodPair.IsEllipticFunction`. The only library lemma it shares with the filing is
  `Fintype.exists_ne_map_eq_of_card_lt`. So the following are *argued here*, and the Conventions name
  them as exceptions:
  - B_0 as the integers of `AbsoluteValue.toValuation` (1.1(a));
  - the passage to `IsRingFiltration` (1.2(a));
  - Span as `Submodule.span` (1.4(a));
  - the saturation hypothesis of 1.6 in the form of `Submodule.isClosed_saturation_iff`. The Lean asks
    instead that a·f ∈ S_d whenever f ∈ S_d and a·f is B_0-valued. The two agree because B_0 is a
    valuation ring: for a ∉ B_0, 1/a ∈ B_0;
  - the Comparisons of 1.8, 2.9 and 2.11;
  - the new clause 1.8(d);
  - G1, since the Lean fixes the field ℂ.
- **C5, classes and the direction of supply.** Clean (2.10) and full (2.13(b)) are definitions. Every
  statement that names one holds given it, as a hypothesis. LiftedTorsionGridInterpolationPartII proves
  both for the sheet of a test prime. The strict Hasse inequality t² + 1 ≤ 4q is a hypothesis of the
  data of 1.8(a), discharged by Part III. Parts II and III are later in the merge order. They appear in
  this README in prose only, never on a Needs line, and no route of this part uses them.
- **C6, comparisons in 1.8.**
  - The filed Comparison through `numberFieldOrder` and `equivToSubalgebra` is correct: with c = (δ − t)/2,
    (ω + c)² = (δ − δ²)/4 + δ(ω + c), which was checked.
  - New last clause **1.8(d)** (argued here): the image of cast is Tau Ceti's
    `TauCeti.QuadraticOrder.complexOrder` (t² − 4q). Indeed ρ − `complexGenerator` (δ) = (t − δ)/2 ∈ ℤ,
    and δ = t² − 4q < 0 with δ ≡ t² (mod 4). So cast is an isomorphism onto it, compatible with
    `equivComplexOrder`.
  - The route of 1.8(c) may cite Mathlib `ZSpan.norm_fract_le` for the ℝ-basis (1, ρ) of ℂ: the bound
    is 1 + abs(ρ) = 1 + √q.
  - EllipticCurveEnvironmentsPartIV is a design on the board. It is named only inside the Comparison of
    2.9, never on a Needs line (Risks).
- **C7, the Hamel projection.** Layer 2 inherits EllipticCurveEnvironments' convention: the phase, the
  multiplier and everything built on them depend on a Hamel projection β. Every statement of Layer 2
  holds for every β, and `Suggested.lean` takes β as an explicit argument.
- **C8, carriers.**
  - Budgets are Mathlib `[AddCommMonoid D] [Preorder D] [IsOrderedAddMonoid D] [CanonicallyOrderedAdd D]`,
    exactly the Lean's classes and the filed description.
  - `IsRingFiltration` asks a `PartialOrder` index. The filed passage through the quotient by d ≤ e ≤ d
    (Mathlib `Antisymmetrization`) is therefore needed, and stays.
  - Multisets are Mathlib `Multiset`. The pole sum and the denominator are `Multiset.map` with
    `Multiset.sum` and `Multiset.prod`.
- **C9, words with other meanings.** The design renames or flags each in its Conventions:
  - *S*: a filtration, the theta-section spaces S(d, z), and the finite set S ⊆ I of 1.7;
  - *s*: the small element of the value, against the scale s ≠ 0 of theta data (EllipticCurveEnvironments
    2.5). Rename the first (for example ϖ);
  - *q*: the 1.8 datum, against the frame bicharacter q of EllipticCurveEnvironments 2.5;
  - *t*: the trace of 1.8, points t ∈ G, and the tile t of 2.14(d) and 2.16(c)(ii);
  - *mild*: Mild_A of 2.9(c), against "mild with defect" of EllipticCurveEnvironmentsPartII 1.2(b);
  - *D*: the budget set, the divisor D of the 2.9 Comparison, and D, D′ in 2.16;
  - *L*: the subgroup of a sheet, L ∈ ℕ in 1.3(a), and L(D) of EllipticCurveEnvironmentsPartIV;
  - *u*: the lift u(a), the adjoined function u of 1.5(c), and u ∈ R in 1.7;
  - *x, y*: the coordinate functions, points of ℝ², and the maps x, y : G → G of 2.16;
  - *p*: a value, never a prime;
  - *r*: the radii r_i, and r ∈ ℤ in 2.14–2.16;
  - *budget* against EllipticJetMatrixKits 2.2(c); *tile* against TorsionGridTransferMatrices and
    PreparationAtComplexPlaces 3.3(f).
- **C10, `Suggested.lean`.**
  - It states the headlines (Final targets), with G1's three Layer 1 headlines over a general field and
    their ℂ instances.
  - Layer 2 needs EllipticCurveEnvironments' torus, theta data, ψ_z, x, y, ζ and S(d, z). Its
    Suggested.lean at #9292 declares them (`RealTorus`, `torusProj`, `torusLift`, `HamelProjection`,
    `hamelPhase`, `ThetaData`, `thetaTranslate`, `thetaSectionSpace`, `xCoord`, `yCoord`,
    `periodicZeta`). The design transcribes those it needs, with docstrings naming
    EllipticCurveEnvironments, and imports no roadmap file.
  - No `.choose` appears in the Lean's definitions (checked). The lift u(a) is the canonical P̃.

## Final targets

Notation as filed: p = (v, s) a value, B_i, ≡_i, "unit" = exact of depth 0; S, T filtrations with budgets
D, E; S⁽ⁿ⁾ the soft filtration at depth n; Fr and Pack as in 1.2(c). Each headline restates the declaration
named in its locator (OAI26lib, Crystal/…).

1. **1.3(a), powers with one denominator** (`column`, Crystal/Series). For a value p on ℂ, a set X,
   budgets D, a filtration S on X, n ∈ ℕ, d, e ∈ D and f : X → ℂ: if f ∈ Fr(S⁽ⁿ⁾)_d and f ∈ Fr(S⁽¹⁾)_e,
   then for every L ∈ ℕ one b satisfies Pack(S⁽ⁿ⁾)_(L•e + n•(d + e))(b, f^i) for all i ≤ L.
2. **1.6, rows and columns** (`tensor_of_row_column`, Crystal/Pull). Let X and Y be finite, let S and T be
   filtrations on them, and let d ∈ D and e ∈ E. Suppose S_d is saturated: a·f ∈ S_d whenever f ∈ S_d,
   a ∈ ℂ and a·f is B_0-valued (equivalently, closed for B_0 ∖ {0} in the sense of
   `Submodule.isClosed_saturation_iff`, C4). If every row y ↦ m(x, y) of m : X × Y → ℂ lies in T_e and
   every column x ↦ m(x, y) lies in S_d, then m ∈ (S ⊗ T)_(d,e).
3. **1.7, elimination with unit pivots** (`descend`, Crystal/Descent). Let J and R be finite with
   #J < #R, and let K be a subfield of ℂ. Take s_t ∈ K ∩ B_0 (t ∈ R) with s_t − s_t′ a unit for t ≠ t′,
   S ⊆ I finite, A_ji ∈ K, and x : I → ℂ with Σ_(i∈S) A_ji x_i ∈ B_0 for every j. Then some y : I → K
   has Σ_(i∈S) A_ji y_i ∈ B_0 for every j, and that sum is a unit for every j for which the sum at x is
   a unit.
4. **2.11(c), the dictionary** (`Mild.dictionary`, Crystal/Dictionary). For a clean sheet and a basket A
   with #A < M², every f mild with poles A lies in the B_0-span of the keys of A.
5. **2.12, sparse integration** (`primitive_pair` and `primitive`, Crystal/Primitive). For a clean sheet
   with M a unit, a ∈ A and f : G → B_0:
   - (a) If 4#A < M², A and A + g have no common pole for g ≠ 0, and Δ_g f is approximately mild at
     depth n with poles A + (A + g) for every g, then some c ∈ B_0 makes f − cη_a approximately mild at
     depth n with poles A.
   - (b) If M is prime to 6, 6#A < M², the shifts A + g are pairwise without common pole, and Δ_g f is
     approximately mild at depth n with poles (A − g) + A + (A + g) for every g ≠ 0, the same conclusion
     holds.
6. **2.15, the bead combination** (`bead_combine`, Crystal/Bead). Take a clean and full sheet with G
   finite, poles a, b, c, integers r, m and i, j ∈ ℕ with 2r² + 3 ≤ i and 2m² + 3 ≤ j. Then
   t ↦ bead_c(r t₁ + m t₂) is a fraction of budget (i, j) of the stone of (a, b).
7. **2.16(c), the laws of effects** (`Effect.combine`, `Effect.probe`, `Effect.bead`, Crystal/Effect).
   For a clean and full sheet with G finite, the three clauses (i) combination, (ii) probe and (iii) bead
   hold exactly as filed, with their budget inequalities (6r² + 3 ≤ i, 6m² + 3 ≤ j, i, j < M²; r′m′ + rm =
   0 with the two tile inequalities; 5 < M²).
8. **G1, Layer 1 over every nonarchimedean valued field (new; C3).** Let F be any field, v a
   nonarchimedean absolute value on F, and s ∈ F with 0 < v(s) < 1. Then 1.1–1.7 hold verbatim with F in
   place of ℂ: functions are F-valued, B_0 is the valuation ring of v, and in 1.7 K is any subfield of F.
   This applies in particular to headlines 1–3. The routes are the filed ones, since the Lean uses nothing
   of ℂ in these six files (checked: no complex-specific lemma occurs). The filed statements are the
   case F = ℂ. 1.8 and Layer 2 stay over ℂ.

The definitions that carry these statements are final targets too, as filed: values and balls (1.1);
filtrations, soft filtrations, fractions and packs (1.2); Span and Through_i (1.4); Pull, S ⊗ T and S[u]
(1.5); order data, O, ρ, cast and size (1.8); sheets, poles, baskets, label, den, covers, Mer, Mild, Approx
and Peak (2.9); the clean class (2.10); keys (2.11); shifts and differences (2.12); centre and crystal
filtrations, beads, samples and the full class (2.13); fibres, quads and tiles (2.14); stones (2.15); and
effects (2.16).

## Suppliers

- **Mathlib** (pinned): `AbsoluteValue`, `IsNonarchimedean` (Algebra/Order/Ring/Basic.lean),
  `Valuation.integer`, `Valuation.Integers.isUnit_iff_valuation_eq_one`, `IsFiltration` and
  `IsRingFiltration` (RingTheory/FilteredAlgebra/Basic.lean), `Antisymmetrization`, `CanonicallyOrderedAdd`,
  `IsOrderedAddMonoid`, `Submodule.span`, `Submodule.span_le`, `Submodule.span_mul_span`,
  `Submodule.map_span_le`, `Fintype.exists_ne_map_eq_of_card_lt` (Data/Fintype/Pigeonhole.lean),
  `Subfield`, `QuadraticAlgebra` (Algebra/QuadraticAlgebra/Defs.lean, the structure at the filed line),
  `ZSpan.norm_fract_le` (route of 1.8(c)), `Multiset`. All are present at the pin.
- **Tau Ceti** (pinned): `AbsoluteValue.toValuation` and `AbsoluteValue.mem_toValuation_integer_iff`
  (TauCeti/RingTheory/Valuation/AbsoluteValue.lean); `Submodule.saturation` and
  `Submodule.isClosed_saturation_iff` (TauCeti/Algebra/Module/Submodule/Saturation.lean);
  `TauCeti.QuadraticOrder.equivToSubalgebra` (NumberTheory/QuadraticOrder/Basic.lean),
  `TauCeti.QuadraticOrder.numberFieldOrder` (Field.lean), `TauCeti.QuadraticOrder.complexGenerator`,
  `complexOrder` and `equivComplexOrder` (ComplexEmbedding.lean); `PeriodPair.IsEllipticFunction`
  (TauCeti/Analysis/SpecialFunctions/Elliptic/Function.lean, comparison only). All are present at the pin.
- **EllipticCurveEnvironments** (roadmap PR #9292, draft; earlier in the merge order): 1.1 (torus, grids,
  1.1(b) #G_n = n²), 1.3 (Hamel projection, phase), 2.5 (theta data, ψ_z, x, y, ζ, the chart, S(d, z)),
  2.6(a)–(c) (multipliers, the calculus, zeros of ψ_z), 2.7(a), (b) (division, sections of degree 0 and
  1), and its Conventions (`torusLift`). These are route inputs of Layer 2.
- **EllipticCurveEnvironmentsPartII** (package board PR #47649, accepted; in the merge order before this
  roadmap): 1.2(b), (c) (mild with defect, ζ-fillings and residue sections), a route input of 2.15; 1.3(c)
  (the criterion for ellipticity), for the 2.9 Comparison only.
- **For comparison only, on main:** EllipticCurves 1.12 (the Frobenius relation and the rank dichotomy of
  ℤ[π_q]); AbelianVarietiesOverFiniteFields 8.3 (the Frobenius order ℤ[π, V]; the section stands also at
  the head of PR #6810); ModularCurves 1.3 (the bases 1, x, y, x², xy, x³ for pole order up to six);
  EllipticFunctionsLiouvilleTheory 1.1 (elliptic functions).
- **For comparison only, on the board:** EllipticCurveEnvironmentsPartIV 2.2(a), (d) (the field of
  functions of a theta model, divisors and L(D)), DESIGN #46453.
- **Additions asked of suppliers:** none. The filing asks no supplier for a statement. Every Mathlib and
  Tau Ceti name it gives exists with the meaning it uses (report).

## Consumers

- **LiftedTorsionGridInterpolationPartII** (#46057): it proves the clean and full classes for the sheet
  of a test prime and uses §§1–3, 5–16 throughout (C1 lists the clauses).
- **LiftedTorsionGridInterpolationPartIII** (#46830): global interpolation; it uses §§1, 2, 4, 5, 7–11
  and 13–16, among them the elimination 1.7 and the order 1.8.
- **FrobeniusShearsOnGridsPartIII** (#46995): §4 takes the order data of 1.8(a), (b), and its route
  transfers 1.8(b). **FrobeniusShearsOnGridsPartIV** (#47125): §2 cites 1.8(a).
- **Downstream, through Parts II and III:** ZerosOfEllipticLFunctions (PR #7622) and
  RankAndOrderOfVanishing (PR #7620), the end goals the filing names. Neither mentions this roadmap yet.

## Sources

| Key | Work | Where read | Licence class | Status | Used for |
| --- | --- | --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, preprint, December 19, 2026 edition | openai/math at 25d68c0, preprints/…/paper.pdf | author-page (Apache-2.0) | certified | Relation to the manuscript only |
| OAI26lib | OpenAI, formal library of the same repository, lean/OAI | openai/math at 25d68c0, lean/OAI/NumberTheory/RankCircuits/Crystal (16 files) and EC/Factor, EC/Zeta (located only) | author-page (Apache-2.0) | certified | Locators of 1.1–2.16 |

Both are recorded in `packages/LiftedTorsionGridInterpolation/sources.toml`, under the keys the
EllipticCurveEnvironments manifests use for the same files. No book or paper is cited. No text is
missing, so there is no `needs-references.toml`.

## Risks

- **Suppliers still in review.** EllipticCurveEnvironments is a draft roadmap PR (#9292).
  EllipticCurveEnvironmentsPartII is a package on board PR #47649. A renumbering in either moves the ids
  of C1. Re-check their headings at the design stage.
- **A board-only comparison.** EllipticCurveEnvironmentsPartIV is a blocked design (DESIGN #46453) with no
  roadmap PR. Placed on a Needs line, it would read as an unresolved supplier. Keep it inside the 2.9
  Comparison, by name and id.
- **Forward mentions.** The filing names Parts II and III many times ("Part II §1(d) proves it", "Part III
  discharges"). On a Needs line or as a bare signed citation, a mention would create an edge to a later
  roadmap, which reads as a cycle. Keep them in prose (C5).
- **Transcribing Layer 2's carriers.** The headlines 2.11(c)–2.16(c) need sheets, hence theta data,
  ψ_z, x, y, ζ and S(d, z) in `Suggested.lean`. EllipticCurveEnvironments' Suggested.lean has them, but
  only as a roadmap file. They must be transcribed faithfully (local expressions, changes of frame,
  multiplier law), which is long. The elaboration of these definitions is the main Lean risk of the
  design.
- **Classes that may be vacuous.** Clean and full are hypotheses here. If no sheet satisfies them, the
  Layer 2 statements are vacuous. Only Part II shows they are met, at test primes. The README should say
  so, and the Checks of 2.10 and 2.13 should exhibit what each clause forbids, not a model.
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. Many inequalities of
  the Lean are closed by its tactics; the filing writes them out, and the report spot-checked the budget
  formulas of 1.3(a), 1.6, 2.12 and 2.16(c) against the declarations.
- **The source repository moved.** openai/math's head is two commits past 25d68c0. The family cites
  25d68c0, and so does this roadmap.
