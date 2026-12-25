Verdict: part-ii
Name: CrystalsAndSyntomicWindowsPartV
Base: CrystalsAndSyntomicWindows
Owner: none

# Crystals and syntomic windows, Part V: the degree of an isogeny against the determinant of its matrix on the crystal, Frobenius traces read off matrix realisations of the endomorphism ring, and the crystalline trace identity over the punctured line

## Scope

CrystalsAndSyntomicWindows (CSW) is filed as seven board targets, one per part: Part I (#45401)
through Part VII (#45407). This entry (#45405) is Part V. It continues the family in the same
direction and starts where Parts I, III and IV stop. It uses:

- Part I's rings (the weak completion `GW` of `ℤ[T, T⁻¹]` with `rGW` and `σGW`, Witt vectors of a
  finite field, Teichmüller evaluations), its maps on universal vector extensions, and the first
  statement of its Artin–Schreier class;
- Part III's tangent maps of lifted homomorphisms in coordinates;
- Part IV's class of crystal theories, through its fields (C1)–(C4) and the naturality of `P`
  only, never through its construction.

It adds what no other part states. The degree of an isogeny divides the determinant of its matrix
on the crystal over a local lift of a finite field, with the elementary bounds behind it. A
criterion reads the Frobenius trace of an abelian variety over a finite field off any matrix
realisation of its endomorphism ring with that divisibility over a ring whose Frobenius has
fixed ring `ℤ_p`. And the crystalline trace identity: for an abelian scheme over
`𝔾 = Spec 𝔽_p[T, T⁻¹]` with a model over `GW`, `p^d` times the Frobenius trace sum over
`𝔾(𝔽_{p^d})` is the sum over `a ∈ k^×` of the traces of the ordered products of the Verschiebung
matrix at the Teichmüller points of `a, a^p, …, a^(p^(d−1))`. FunctionFieldLeadingTermsPartIII
applies the identity, and FunctionFieldLeadingTermsPartIV lists its class among the inputs of its
assembly (Consumers). The new roadmap is "CrystalsAndSyntomicWindows, Part V: degrees of
isogenies against determinants of their matrices on the crystal, Frobenius traces from matrix
realisations of the endomorphism ring, and the crystalline trace identity over the punctured
line".

Like Parts I–III and AbelianDualityAndLiftingPartII (ADL-II), it restates statements of the
formal library OAI26lib in the shape that library gives them, each with a route through the tree.
The source is 30 files of OAI26lib at commit 25d68c0, listed under Sources. I read all 30. They
contain no `sorry`, `admit` or axiom. Every filed line locator points at the declaration the filing
names (report, §4).

**What this part owns.** Suggested ids: filed `§N` becomes the section with minor id `N`, and the
clause letters stay, so that the consumers' citations ("CSW V §2(e)", "Part V §2(e)") survive:
filed `§1(e)` = 1.1(e), `§2(e)` = 2.2(e). The order the imports force is Layer 1 (1.1) then
Layer 2 (2.2): §2(c) uses §1(e). The design names the layers by their mathematics (for example
"degrees against determinants" and "traces on the crystal") and may split the clauses into
sections, provided the filed ids stay readable in its Conventions.

- **1.1** (filed §1), the degree of an isogeny divides the determinant of its matrix:
  - (a) over a local ring with a reduction `π : R → k` onto a field, `p^(dim_k ker(M mod π))`
    divides `det M`; and `0 < n ≤ p^d` gives `n ∣ p^d` in `R` when `k` has characteristic `p`;
  - (b) a Frobenius-killed kernel: `deg f ≤ p^(dim_k ker Tan f)` over a finite field;
  - (c) a `p`-killed kernel of points over a perfect field has at most `p^(dim_k ker f_vec)`
    elements, given the first statement of the Artin–Schreier class;
  - (d) the small-factor step: an isogeny of abelian varieties with `p ∣ deg f` factors as
    `r ∘ q` with `deg q > 1` and `q` of one of two kinds (T2, given the isogeny class);
  - (e) for a model over a local `π : R → k`, `k` finite, and any comparison at `π`, `deg f`
    divides `det ρ_m(f)` for every isogeny `f ∈ End A`, with the Lean's stronger induction
    statement for `f : A → B`.
- **2.2** (filed §2), the resultant criterion and the trace:
  - (a) `det ρ(F(x)) = Res(χ_ρ(x), F_R)`, a recalled known result (Tau Ceti and Mathlib), no
    route owed;
  - (b) the criterion: `#k · tr G = j(trace ρ(v))` for a ring homomorphism
    `ρ : End G → M_I(R)` with the divisibility of 1.1(e), given the Frobenius-polynomial
    hypothesis, the determinant class and the isogeny class;
  - (c) the fibre trace at a point of a model over `π_W : W(k) → k`;
  - (d) orbit products of a matrix over `GW`, their recursion and `σ_W`-invariance, and their
    realisation by composites of Verschiebung through (C1), (C2), (C4) and the naturality of `P`;
  - (e) the headline: the crystalline trace class holds given the six class arguments of the
    Lean's instance.
- **One addition to a roadmap on main**: AbelianSchemesAndArithmeticModuli (ASAM) §A6.9, beside
  its first polynomial lemma: (i) the one-sided recognition of a monic `p`-adic polynomial by
  integer resultant tests; (ii) its form over a ring with an endomorphism whose fixed ring lies in
  `ι(ℤ_p)`. The filing writes it in the Needs of §1; it is used by 2.2(b) (correction C1).
- **Five general forms** G1–G5 (Final targets), beside the filed statements.

**Boundaries.** Owned elsewhere and cited, not planned again (each was checked at its home;
Suppliers gives the ids):

- AbelianDualityAndLifting (ADL): 1.1 (groups over a ring, points, tangent spaces at the identity,
  dimension, abelian varieties and abelian schemes); 2.3 (isogenies, the degree over a field, the
  class IsogenyTheory of image and degree theorems).
- ADL-II: 1.1(a) (weak completeness, dagger-finite rings, among them a weakly complete ring with a
  reduction onto a finite ring); 1.1(b) (reductions); 1.2(c), (e) (universal vector extensions and
  the existence class (UV), UVExists); 3.5(e) (models over a reduction and the class ModelExists).
- NeronModelsAndHeightsPartII (NMH-II) 1.1(a)–(c): the Frobenius polynomial and its trace, the
  theorem for `G`, and the Frobenius-polynomial hypothesis (class Available); its addition (1)
  and its G1 (the hypothesis holds) are NMH-II's.
- TransferToTheTorus (TTT) 1.3 (filed §1(c)): the trace sum over the points of the torus.
- CSW Part I: 1.1(c), (e), (f)(i), (l); 2.3(b), (e), (f), (g), (h), (i); 3.4 (its headline, of which
  only the injectivity of `ṽ` is used), 3.4(a) (the ingredient on differentials), 3.4(b) (the
  kernel algebra).
- CSW Part III 1.3(d): tangent maps of lifted homomorphisms in coordinates.
- CSW Part IV, filed §4(e) (packages, the Verschiebung matrix `V = P·E`, the naturality of `P`) and
  §4(g) (the class of crystal theories, (C1)–(C4)). Its construction (§4(h)) is not used.
- On main: ASAM §§A3.1, A6.1, A6.10, A6.11; SchemeAndStackFoundations (SSF) §§3.8, 4.1;
  FiniteFlatGroupsAndIntegralPadicHodgeTheory (FFGIPHT) §R07.2.18.
- Comparisons only, as filed: AbelianSchemesAndArithmeticModuliPartII (ASAM-II) §§F1.1, F1.3,
  F2.3; AbelianVarietiesOverFiniteFields (AVFF) §§1.2, 6.2. Found here (C6):
  PadicDifferentialEquationsAndRigidCohomology (PDERC) §§RD.6.23, RD.7.7.
- Not here: the Frobenius polynomial itself, the instance routes of the determinant class and of
  the Frobenius-polynomial hypothesis (which pass through the library's resolution statement), and
  any comparison of the library's crystal with a Dieudonné module or crystalline cohomology.

**Statuses as filed.**

- T1: the route is complete from Mathlib, Tau Ceti, the cited roadmaps with the addition, the
  cited parts and earlier sections. T2: the statement is exact and the route is the Lean's,
  outlined.
- 1.1: (a), (b), (c), (e) T1; (d) T2. The addition: T1.
- 2.2: (a) recalled, no status; (b)–(e) T1, given the named classes.
- "Proved in the collection's Lean development" is said only of the headline: the closed term
  FF/Assembly/BirchSwinnertonDyer.lean:388–396, CrystalTrace.functionBSD, applies the instance to
  the closed terms of the six classes. Those of the determinant class and of the
  Frobenius-polynomial hypothesis take the library's Weil statements, its Gysin sequence and its
  resolution statement in every dimension among their arguments (ASM:130–151; Devissage.lean:145).
  The library works in universe 0.

**Corrections for the design** (each checked; report, §5):

- C1: the addition is filed in the Needs of §1, but only 2.2(b) uses it (2.2(c) and (e) through
  2.2(b)). The design writes it in 2.2's Needs; filed §2's Needs already names ASAM §A6.9.
- C2: the matrix `diag(1 on the Lie block, p on the vector block)` of the Notation is Part I's `E`
  (1.1(l), with `D = diag(p, 1)` and `DE = ED = p`), and Part IV writes (C4) as `V = P·E`. The
  Notation should cite Part I 1.1(l); the filed list of Part I items omits it.
- C3: the dagger-finiteness of `W(k)` in the route of 2.2(c) is a clause of ADL-II 1.1(a) (a ring
  with a reduction at `p` onto a finite ring is dagger-finite); cite that clause, not ADL-II at
  large.
- C4: the Lean's recursion for orbit products multiplies on the right,
  `O(V, n+1, a) = O(V, n, a) · e_(a^(p^n))(V)` (CrystalInstance.lean:217); the filed (d) writes the
  equivalent `O(V, n+1, a) = e_a(V) · σ_W(O(V, n, a))`. Both follow from
  `e_(a^(p^i)) = σ_W^i ∘ e_a`; the definition stays the ordered product (CrystalSpec.lean:33).
- C5: the manuscript is cited by printed number and page: §1.2 (p. 2), Definition 13.5 (p. 64),
  Definition 13.10 (p. 68), (13.2) (p. 69), Lemma 13.12 (p. 70), §13.4.1 (p. 70).
- C6: the paragraph on known results should add two counterparts on main: PDERC §RD.7.7
  (Katz–Messing: crystalline and `ℓ`-adic Frobenius characteristic polynomials of a smooth
  projective variety over a finite field agree) and §RD.6.23 (the rigid Lefschetz trace formula,
  with pointwise Frobenius traces of an overconvergent F-isocrystal). Neither speaks of the
  library's crystal, so both are comparisons, with no Needs edge.

## Final targets

Locators are files and declarations of OAI26lib at commit 25d68c0. FF stands for
lean/OAI/AlgebraicGeometry/FunctionFieldBSD, FP for FF/FrobeniusPolynomials, CR for
FF/CrystallineCohomology, TR for lean/OAI/NumberTheory/Transcendence, and ASM for
FF/Assembly/BirchSwinnertonDyer.lean.

**As filed (the library's shape).**

1. *Degree against determinant (1.1(e); FP/CDegree.lean:129 fieldRep, :137–141 field_div, the
   induction statement detDiv at :91).*
   - Hypotheses: `p` prime; `k` a finite field of characteristic `p`; `π : R → k` a reduction and a
     local homomorphism; `m` a model over `π` of a universal vector extension `U` of `A` over `k`;
     `c` a comparison at the single test `π`, for any family of packages; the isogeny class and the
     Artin–Schreier class; every abelian variety over `k` has a universal vector extension with a
     model over `π`.
   - Conclusion: `ρ_m(f) = c(o, o)(f)` (`o = (id_R, id_k)`) is a ring homomorphism
     `End A → M_Idx(R)`, and `deg f ∣ det ρ_m(f)` in `R` for every isogeny `f ∈ End A`.
   - The induction statement: for an isogeny `f : A → B` of abelian varieties with models `m`, `n`
     over `π` and bijections of a common index set with their index sets, `deg f` divides the
     determinant of the reindexed `c(o_m, o_n)(f)`.
2. *The steps of 1.1:*
   - (a) FP/Corank.lean:19 corank and :100 cast_dvd_power;
   - (b) FP/Height.lean:79 degree_height (with rank_bound :29, kernelTest :57);
   - (c) FP/VecBound.lean:98 vec_bound (with count :26, ker_const :85; CR/Vtil.lean:97, CR/PC.lean:52,
     TR/MixedTate/AV/FieldDescent.lean:26);
   - (d) FP/SmallFactor.lean:110 smallFactor (with factor :29, etale_iff :64;
     TR/Geo/Scheme/FlatRank.lean:217, TR/MixedTate/AV/HomSmooth.lean:82,
     FF/AbelianVarieties/Degree.lean:51).
3. *The criterion (2.2(b); FP/Criterion.lean:78–91 criterion, with det_aux :32, det_matrix :52).*
   - Hypotheses: the Frobenius-polynomial hypothesis, the determinant class and the isogeny class;
     `R` a domain of characteristic 0, `S` a field of characteristic 0, `j : R → S`,
     `ι : ℤ_p → R` and `s : R → R` injective with every `s`-fixed element in `ι(ℤ_p)`; `G` an
     abelian variety over a finite field `k` with `q` elements (`p` need not be the characteristic
     of `k`); `#I = 2 dim G`; `ρ : End G → M_I(R)` a ring homomorphism with `deg f ∣ det ρ(f)` for
     every isogeny `f`; `v ∈ End G` acting as `q·τ_*` on `G(Ω)` for every algebraically closed `Ω`
     over `k` and every `τ` with `τ(x)^q = x`; `χ(ρ(v))` fixed by `s`.
   - Conclusion: `q · tr G = j(trace ρ(v))` in `S`.
4. *The fibre trace (2.2(c); FP/CrystalInstance.lean:85 VCondition, :107 fibreTrace, with padic
   :53, stable :69).* For a group `A` over a ring with universal vector extension and a model over
   some reduction, a comparison `c` at `π_W` (`W = W(k)`, `k` finite of characteristic `p`), a
   point `x` of the model at `π_W`, and `v ∈ End(A_x.r)` with the Verschiebung condition of
   exponent `#k` and `χ(c(x, x)(v))` fixed by `σ_W`: `#k · tr(A_x.r) = trace c(x, x)(v)` in
   `Frac W`, given the six classes.
5. *Orbit products (2.2(d); FP/CrystalSpec.lean:33 orbitProd; FP/CrystalInstance.lean:200
   realize_one, :217–246 orbit_succ, orbit_shift, fixed_orbit, :250 realize).* The recursion, the
   `σ_W`-invariance of `χ(O(V, n, a))` when `a^(p^n) = a`, `c(t_(a^p), t_a)(Verschiebung) = e_a(V_m)`,
   and for `a^(p^n) = b` a `v : A_b → A_a` with the Verschiebung condition of exponent `p^n` and
   `c(t_b, t_a)(v) = O(V_m, n, a)`.
6. *The headline (2.2(e); FP/CrystalSpec.lean:38–46 class CrystalTrace; instance
   FP/CrystalInstance.lean:282 instCrystalTrace; closed term ASM:388–396).*
   - Hypotheses: a crystal theory (Part IV filed §4(g)); `p` prime; `A` a group over `𝔾` with a
     universal vector extension `U`; `m` a model of `U` over `rGW`; `k` a finite field with
     `#k = p^d`.
   - Conclusion, in `Frac W(k)`: `p^d · Σ_(x ∈ 𝔾(k)) tr(A_x) = Σ_(a ∈ k^×) trace O(V_m, d, a)`, with
     `V_m` the Verschiebung matrix of the package of `m` at the identity point of `GW` for `σGW`,
     and the trace sum of TTT 1.3 (FF/LFunctions/L.lean:24).
   - The instance takes six classes: the Frobenius-polynomial hypothesis (Available), the
     determinant class (Determinant), IsogenyTheory, the Artin–Schreier class (AS), ModelExists and
     UVExists. The order of the product matters.
7. *The addition at ASAM §A6.9 (restating FP/Recover.lean:144 recovery and :175–186
   frobenius_recovery, the latter at the weaker hypotheses the filing gives).*
   - (i) `P, Q` monic in `ℚ_p[X]` of one degree with `‖Res(P, F)‖_p ≤ ‖Res(Q, F)‖_p` for every
     `F ∈ ℤ[X]` with `Res(Q, F) ≠ 0`: then `P = Q`.
   - (ii) `R` a nonzero commutative ring in which every nonzero integer is a non-zero-divisor,
     `ι : ℤ_p → R` a ring map, `s` a ring endomorphism of `R` with every fixed element in `ι(ℤ_p)`,
     `P ∈ R[X]` monic and `s`-fixed, `Q ∈ ℚ[X]` monic of the same degree, and whenever
     `Res(Q, F) ≠ 0` it is an integer dividing `Res(P, F)` in `R`. Then the coefficients of `Q`
     lie in `ℚ ∩ ℤ_p`, `P = ι(Q)`, and `j(P) = Q` for every ring map `j` from `R` to a `ℚ`-algebra.
   - Its checks as filed (degree 0; `P = X + p`, `Q = X` against `F = X + p²`; `R = W(k) × W(k)`
     with `s(x, y) = (F(y), x)`, citing FFGIPHT §R07.2.18).

**General forms (final targets beside the filed ones).** The filed statements stay final targets as
filed.

- **G1: 1.1(a) over every local ring.**
  - Statement: let `(R, 𝔪)` be a local ring with residue field `κ` and `M` an `N × N` matrix over
    `R`. Then `det M ∈ 𝔪^(N − rank_κ(M mod 𝔪))`. If `κ` has characteristic `p` and `0 < n ≤ p^d`,
    then `n ∣ p^d` in `R`.
  - The filed (a) is the case `𝔪 = pR`: a reduction `π` onto a field that is a local homomorphism
    makes `R` local with maximal ideal `pR`, and `𝔪^c = p^c R`.
  - Route: Mathlib `Matrix.exists_rank_normal_form` over `κ`; lift the invertible factor to `Z`
    over `R` (its determinant is a unit, `R` being local); the last `N − r` columns of `MZ` lie in
    `𝔪`, so `det(MZ) ∈ 𝔪^(N−r)` by Tau Ceti `Matrix.det_mem_prod_col_ideals`.
- **G2: 1.1(b) over every field of characteristic `p`.**
  - Statement: the filed (b) with "`k` a finite field" replaced by "`k` any field of
    characteristic `p`".
  - Route: steps (1), (3) and (4) as filed; in step (2) take `k`-linear derivations `Λ → k` along
    `ι`, which form the dual of `𝔪/𝔪²`, and in step (3) the map from them to `ker Tan f` is
    `k`-linear and injective, so `dim_k 𝔪/𝔪² ≤ dim_k ker Tan f` without counting. Finiteness and
    perfectness of `k` enter the filed route only through the count of additive derivations.
  - Equality `deg f = p^(dim_k ker Tan f)` also holds (the coordinate ring of a finite group scheme
    killed by Frobenius is a truncated polynomial ring). The design may record it with a source;
    the library needs only the inequality, and no target here asserts equality.
- **G3: 1.1(d) and 1.1(e) over every field of characteristic `p`.**
  - Statement: the filed (d) and (e) with "`k` finite" replaced by "`k` a field of characteristic
    `p`".
  - Route: as filed, with G2 in place of (b) in the second case of (d). Nothing else in (c)–(e)
    uses the finiteness of `k`: (c) takes any field `k` and perfect `K`, the étale case of (d)
    counts points over `Ω`, and (e) uses that `π` is local with residue characteristic `p`.
- **G4: the criterion recovers the whole characteristic polynomial, at the generality of the
  addition (ii).**
  - Statement: in 2.2(b), let `R` be any nonzero commutative ring in which nonzero integers are
    non-zero-divisors, `ι`, `s` any ring maps with `Fix(s) ⊆ ι(ℤ_p)`, and `j : R → S` any ring map
    to a `ℚ`-algebra. Then `j(χ(ρ(v))) = b_G` in `S[X]`, where `b_G = q^(2g) · P_G(X/q)`
    (`g = dim G`, `P_G` the Frobenius polynomial of NMH-II 1.1(a)) is the characteristic
    polynomial of `q·τ_*` on `V_ℓ`. In particular `q · tr G = j(trace ρ(v))` and
    `j(det ρ(v)) = q^g` (`P_G(0) = q^(−g)` by NMH-II 1.1(b)).
  - Route: the filed route, which proves `j(χ(ρ(v))) = b` before comparing subleading
    coefficients, with the addition (ii) in place of the Lean's frobenius_recovery.
- **G5: the trace identity at every Frobenius-compatible point, for characteristic polynomials.**
  - Statement: fix a crystal theory. Let `π : R → k₀` be a reduction, `m` a model over `π` of a
    universal vector extension `U` of rank `n` of a group `A` over `k₀`, and `σ_R` a Frobenius lift
    of `R`; let `V_m` be the Verschiebung matrix of the theory's package of `m` at `(id_R, σ_R)`.
    Let `k` be finite with `q = p^d` elements and `e : R → W(k)` a ring map with
    `σ_W ∘ e = e ∘ σ_R`; it induces `ē : k₀ → k` with `π_W ∘ e = ē ∘ π`. Then, given the six
    classes, `χ(e(V_m · σ_R(V_m) ⋯ σ_R^(d−1)(V_m))) = b_(A_ē)` (the polynomial of G4 for the fibre
    `A_ē`, of dimension `n`), and its trace is `q · tr(A_ē)`.
  - The filed headline is the trace form with `R = GW`, `σ_R = σGW`, `e = e_a`, summed over
    `a ∈ k^×` (the `k`-points of `𝔾`).
  - Route: the filed (d) with `e` in place of `e_a`. (C4) at `W(k)` with `σ_W` and the naturality
    of `P` along `e` give `e(V_m)`; the product is `σ_W`-stable up to cyclic rotation because
    `σ_W^d = id`; then (c) with G4. The two index sets have `2n` elements, so
    `χ(BD) = χ(DB)` (Mathlib `Matrix.charpoly_mul_comm'`).

## Suppliers

On the board, to precede this part in the merge order (none is a roadmap pull request yet):

- **CrystalsAndSyntomicWindows** (Part I, DESIGN #45528; triage file
  `packages/CrystalsAndSyntomicWindows/target.md`, filed `§N` → `k.N` with letters kept):
  - 1.1(c) (`GW`, `rGW`, `σGW`), 1.1(e) (Teichmüller evaluations `e_a`), 1.1(f)(i) (`W(k)`, `σ_W`,
    `π_W`, `p` regular), 1.1(l) (`D`, `E`; C2);
  - 2.3(b) (Frobenius and Verschiebung of fibres), 2.3(e) (maps of universal vector extensions and
    on vector parts), 2.3(f), (g) (dimensions, coordinates, the tangent sequence), 2.3(h), (i)
    (`pc`, `ṽ`);
  - 3.4 (the Artin–Schreier class; only its first statement is used), 3.4(a), 3.4(b).
- **CrystalsAndSyntomicWindowsPartIII** (DESIGN #45550): 1.3(d).
- **CrystalsAndSyntomicWindowsPartIV** (TARGET #45404, claimed, no triage file yet): filed §4(e),
  §4(g). Its triage fixes the ids; the design cites what that triage writes.
- **AbelianDualityAndLifting** (DESIGN #45481): 1.1; 2.3 (with the class IsogenyTheory).
- **AbelianDualityAndLiftingPartII** (DESIGN #45514): 1.1(a) (with the dagger-finite clause of
  C3), 1.1(b), 1.2(c), 1.2(e) (UVExists), 3.5(e) (models, ModelExists).
- **NeronModelsAndHeightsPartII** (DESIGN #45529): 1.1(a)–(c). Its triage names this part among
  its consumers for these clauses and its addition (1).
- **TransferToTheTorus** (DESIGN #45527): 1.3 (filed §1(c)). Its triage names this part as a
  consumer of that section.

On main (each earlier in the merge order than the family):

- **AbelianSchemesAndArithmeticModuli** (order 55): §A3.1 (the kernel of an isogeny is finite
  locally free of rank `deg f`; degree one gives an isomorphism), §A6.1 (the degree), §A6.9 (home
  of the addition; its second lemma is the multiplicative-law form of 2.2(a)), §§A6.10, A6.11 (the
  known form of the determinant class). The open pull requests #5447 and #6719 that touch this
  roadmap keep these headings.
- **SchemeAndStackFoundations**: §3.8 (differentials of a group pulled back from the identity),
  §4.1 (étale iff formally étale), for 1.1(d)(i).
- **FiniteFlatGroupsAndIntegralPadicHodgeTheory** (order 85): §R07.2.18 (`σ`-fixed Witt vectors
  are `ℤ_p`), for 2.2(c) and the addition's check.
- Comparisons only (no Needs edge): ASAM-II (order 187) §§F1.1, F1.3, F2.3; AVFF (order 472)
  §§1.2, 6.2; PDERC (order 145) §§RD.6.23, RD.7.7.

Pinned libraries (each read at the pin):

- Mathlib: `Polynomial.resultant` (with explicit degrees, RingTheory/Polynomial/Resultant/Basic.lean:131),
  `Polynomial.resultant_eq_prod_eval` (:474), `Polynomial.resultant_map_map`,
  `Polynomial.resultant_mul_left`, `Matrix.charpoly_mul_comm'`, `Matrix.exists_rank_normal_form`,
  `Matrix.rank`, `Matrix.det`, `WittVector`, `PadicInt`, `Padic`, `PadicAlgCl`.
- Tau Ceti, as filed (each exists with the filed meaning):
  - `Matrix.rank_map` (TauCeti/LinearAlgebra/Matrix/Rank.lean:339);
  - `TauCeti.formallyEtale_iff_bijective_mapBaseChange` (TauCeti/RingTheory/Kaehler/FormallyEtale.lean:151);
  - `Matrix.det_aeval_eq_resultant` (TauCeti/LinearAlgebra/Matrix/Charpoly/Resultant.lean:95);
  - `TauCeti.WittVector.padicConstants_injective` and `TauCeti.WittVector.frobenius_eq_self_iff`
    (TauCeti/RingTheory/WittVector/PadicConstants.lean:111, 240);
  - `Polynomial.Monic.eq_of_forall_valuation_resultant_eq`
    (TauCeti/NumberTheory/Padics/ResultantRecognition.lean:46), the two-sided `ℤ_p` form = ASAM-II
    §F2.3.
- Tau Ceti, found here: `Matrix.det_mem_prod_col_ideals` (determinant in the product of column
  ideals; route of 1.1(a) and G1); `Polynomial.Monic.eq_of_forall_addVal_resultant_eq`
  (TauCeti/RingTheory/Polynomial/Resultant/Recognition.lean:223, the two-sided form over a discrete
  valuation ring = ASAM-II §F2.2).
- Carriers for `Suggested.lean`: Mathlib `Matrix`, `Ideal`, `IsLocalRing.maximalIdeal`,
  `Polynomial.resultant`, `WittVector`; Tau Ceti `TauCeti.AlgebraicGeometry.AbelianVariety`,
  `TauCeti.AlgebraicGeometry.AbelianVariety.IsIsogeny`, `TauCeti.AlgebraicGeometry.AbelianScheme`,
  `TauCeti.WittVector.padicConstants`, `TauCeti.Dagger.weakCompletion` (for `GW`, as in Part I).

The addition, searched in the libraries, the supplier's own text and all roadmaps (report, §3):

- *Addition at ASAM §A6.9, clauses (i) and (ii).* Not stated anywhere.
  - ASAM §A6.9 has the two-sided form over `ℚ_ℓ`: equality of `‖∏ F(a_i)‖` for every `F ∈ ℤ[T]`.
  - ASAM-II §§F2.2, F2.3 and the two Tau Ceti declarations above have two-sided equalities of
    valuations against monic tests with both resultants nonzero.
  - FFGIPHT §§R07.2.18, R07.2.19 descend a Frobenius-stable characteristic polynomial over `W(k)`
    to `ℤ_p`: the first step of (ii) in the case `R = W(k)`, `s = σ_W`, nothing more.
  - A roadmap-wide search for a one-sided or recognition statement on resultants found nothing.
  - Record (i) and (ii) whole at §A6.9, as filed. A one-sided bound does not follow from the
    two-sided statements, and they do not follow from it either: they test only monic polynomials,
    (i) tests every integer polynomial.

## Consumers

- FunctionFieldLeadingTermsPartIII (#45412): CSW V §2(e), the crystalline trace formula, in its
  input at `p` ("the Teichmüller moments of `V`").
- FunctionFieldLeadingTermsPartIV (#45413): CSW V §2(e), the class CrystalTrace (ASM:388), among
  the classes of its assembly.

Parts VI and VII, AbelianDualityOnTori I–II, FunctionFieldLeadingTerms I–II and NeronModelsAndHeights
I–II do not cite this part. Part IV names Part V only to say that its material is not there. Through
FunctionFieldLeadingTermsPartIV the family reaches DivisorClassesOnSurfacesOverFiniteFields §10.7,
in prose there.

## Sources

- **OAI26lib** (certified, author page; the family's key): OpenAI, the formal library of
  github.com/openai/math, folder lean/OAI at commit 25d68c0, the repository's head on 2026-12-25.
  - Apache-2.0, machine-written and unrefereed, read as text.
  - The 30 files of the manifest's locator were read at that commit through the sources service
    (two after a retry, the first attempt getting HTTP 503). The filed locators all point at the
    declarations named.
  - Cited by file and declaration, unbackticked, as the filed Source lines do.
- **OAI26TCD** (certified, author page; the family's key): OpenAI, *The Tate conjecture for divisors
  in positive characteristic*, December 19, 2026 edition, same repository and commit.
  - Contacts, as filed, by printed number and page (C5): §1.2 (p. 2), Definition 13.5 (p. 64),
    Definition 13.10 (p. 68), (13.2) (p. 69), Lemma 13.12 and §13.4.1 (p. 70).
  - The manuscript has no counterpart of the trace identity, of degree-against-determinant on a
    crystal, or of the criterion; its §13 objects (rational typical curves, `C(G)`) are other
    objects.
- The cited roadmaps carry their own sources for the theorems cited from them: Milne's *Abelian
  varieties* for ASAM §§A6.1, A6.9–A6.11; Faltings–Chai for ASAM §A3.1; Lipnowski–Tsimerman for
  FFGIPHT §R07.2.18; Milne's 1968 article on extensions of abelian varieties over a finite field
  for ASAM-II §§F1.1, F1.3, F2.3; Kedlaya and van der Put for PDERC §RD.6.23, Kedlaya for
  §RD.7.7.
- No book or paper is cited by the filing, and none is needed for the filed statements or for G1,
  G3–G5, whose routes are written. G2's remark on equality would need a classical source on finite
  group schemes of height one if the design states it. No `needs-references.toml`.

## Risks

- **Board-only suppliers.**
  - CSW I, CSW III, ADL, ADL-II, NMH-II and TTT are open designs; CSW IV is a claimed target with
    no triage file.
  - Their section ids are the triage ids (`k.N` with filed letters kept); CSW IV's are the filed
    ones until its triage lands. Until they are roadmap pull requests, citations of them are
    sequencing edges: the section check reports them as unresolved, which is not a defect of this
    part. Re-read them when their designs land.
  - Part V must follow CSW I, III and IV, ADL, ADL-II, NMH-II and TTT in the merge order, and
    precede FunctionFieldLeadingTermsPartIII and Part IV.
- **The addition.** It is a new statement at §A6.9 of a roadmap on main. At the package stage the
  section check applies no addition, so the Needs of 2.2 cite "AbelianSchemesAndArithmeticModuli
  Layer A6 (…, which this roadmap adds)" and keep `§A6.9` in prose. Its route is elementary
  (cofactors, continuity of products over roots in an algebraic closure of `ℚ_p`, induction on the
  degree), written in the filing; the weaker hypotheses of (ii) were checked against the Lean's
  proof (report, §5).
- **Class arguments.** Every statement of 2.2 is conditional on named classes. The headline's
  closed term discharges them, and two of those terms (the determinant class and the
  Frobenius-polynomial hypothesis) pass through the library's resolution statement in every
  dimension. The tree's homes of the known results (ASAM §§A6.1, A6.10, A6.11; NMH-II G1 with its
  addition (1); ADL 2.3; CSW I 3.4; ADL-II 1.2(e), 3.5(e)) need no resolution, but they speak of
  the tree's objects. The library's objects are reached only through DIV-II 1.1's
  identifications, which nothing proves; the statuses must say so, as in Parts I and III.
- **No comparison with Dieudonné theory.** Nothing identifies the library's crystal with the
  contravariant Dieudonné module (ASAM-II §§F1.1, F1.3) or with crystalline cohomology (PDERC
  §RD.7.7). The design keeps them as comparisons and must not cite them as suppliers of 2.2.
- **Acceptance test.** `Suggested.lean` must avoid sorry'd data:
  - G1 and 1.1(a) are statable on Mathlib alone.
  - The addition belongs to ASAM, not here.
  - The matrix half of 2.2(b) is statable on Mathlib: a ring homomorphism into `M_I(R)`, an
    element `v`, and integer resultant tests. So is the orbit algebra of 2.2(d) for any ring map
    `e` intertwining two endomorphisms.
  - The headline quantifies over crystal theories, which are data defined in Part IV with many
    fields. The design must state it over a structure carrying exactly the fields used (the
    Verschiebung matrices and comparisons, with (C1), (C2), (C4) and the naturality of `P` as
    Prop-valued hypotheses), or state G5's fibrewise form. It must say which, and why.
  - Neither Mathlib nor Tau Ceti has a Frobenius polynomial of an abelian variety over a finite
    field; the trace enters as a hypothesis-carried polynomial or through NMH-II's definition.
- **Name clashes.** "Verschiebung condition" here (a condition on a homomorphism of fibres) is not
  Part I's Verschiebung of fibres, and "comparison" here is Part IV's comparison at one test, not
  the syntomic window comparison of Part VI. The design must qualify both.
- **Size.** Two sections with ten clauses and one addition: small. Every theory used has a home
  on main, in Tau Ceti or Mathlib, or in a board part of the family; none lies far above the
  library.
