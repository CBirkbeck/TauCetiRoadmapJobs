Verdict: part-ii
Name: EllipticCurveEnvironmentsPartIV
Base: EllipticCurveEnvironments
Owner: none

# Elliptic curve environments, Part IV: truncated polynomial rings and their matrices, the field of functions of a theta model compared with the function field of its Weierstrass curve, Green products at every place, Taylor readings and moving jets, and discs with a maximum principle, Cauchy estimates and peeling at every place

Filed as board issue #45498. The filed text (`packages/EllipticCurveEnvironmentsPartIV/filed.md`)
is the specification, and the design reads all of it. This brief records the verdict. It binds the
design to the conventions C1–C10 and the general statement G1 below. The report
(`reports/TARGET-EllipticCurveEnvironmentsPartIV.md`) records the searches, the check of every filed
locator against the formal library, and the consumer census.

## Scope

**The family.** Each part of EllipticCurveEnvironments is filed as its own target. As for Parts II
and III, a later part is a `part-ii` of Part I.

| Part | Roadmap | Board | Subject (filed) | Ids |
| --- | --- | --- | --- | --- |
| I | EllipticCurveEnvironments | #41709; design accepted (`packages/EllipticCurveEnvironments/design/README.md`) | torus, theta data and sections, coordinates, theta models, places, metrized theta models, bases, environments, the existence statement | 1.1–1.3, 2.4–2.7, 3.8–3.10, 4.11–4.14 |
| II | EllipticCurveEnvironmentsPartII | #42588; DESIGN #43332 (triage file) | addition law, regular and elliptic functions, Weierstrass basis, ρ_w and good primes, quadratic functions, metrics, estimates, weights | 1.1–1.6, 2.7, 2.7a, 2.8, 3.9–3.13, 4.14–4.15 |
| III | EllipticCurveEnvironmentsPartIII | #42589; DESIGN #43328 (triage file) | local parameter, sampling, rim and Schwarz lemma, coefficients, jobs, fields, Weierstrass models, local factors | 1.1–1.4, 2.5–2.9, 3.10–3.14, 4.15–4.17 |
| IV | this roadmap | #45498 | below | 1.1, 2.2, 2.3, 3.4, 4.5 (C1) |
| V–VII | EllipticCurveEnvironmentsPartV, …PartVI, …PartVII | #45856–#45858 (targets, no file yet) | later parts; consumers | — |

The Part IV filing lists six parts, and the Part V–VII filings list eight. The README describes Parts
I–III by name and contents. It mentions that later parts exist, without their contents or ids (C7).

**What this part owns.** These are the collection's tools on the field of functions of a theta model,
which only its proof of finiteness of Tate–Shafarevich groups imports. The filed order is forced by
the dependencies:

1. **Layer 1, jets (filed §1, id 1.1).**
   - (a) Jet_n(R) = R[X]/(Xⁿ) over any commutative ring, with the coefficients cf_i and their inverse
     pack, the product formula, lift, subst, the augmentation, lower, extend and swap.
   - (b) The matrix scan(L) of an endomorphism in the reversed basis, toe (upper triangular
     Toeplitz), regular, flatten and flat, with their laws.
   - (c) Matrices thin of width m: closure under products, the rank bounds, and the kernel criterion.
2. **Layer 2, the function field and Green products (filed §§2–3, ids 2.2, 2.3).**
   - FF(E) and its orders, values, regular functions and O_P.
   - The maps aff_(n,P), shift, reflect, pull_d and galois_s, and functions defined over K.
   - x_E, y_E, u = x_E/y_E, the parameters u_P and the pole functions; divisors, fitting and L(D);
     fibre divisors.
   - Generation (e); the classical statements in this carrier (f), stated here (C4).
   - The bridge (B1)–(B4) with Mathlib's and Tau Ceti's function field of W_(a,b) (g).
   - At every place of ℂ: Green products, theta sections realizing divisors, |f(P)|_w = c·g_w(D, P)
     for f with divisor D, and fibres of multiplication.
3. **Layer 3, readings (filed §4, id 3.4).** Readings into ℂ-algebras and their transport; charts,
   Taylor readings, their universal property and the change of parameter; the moving jet mov_n and
   move_n; fields of definition of jets, charts and readings.
4. **Layer 4, discs (filed §5, id 4.5).**
   - Discs at every place, and the ultrametric facts at places over primes.
   - The maximum principle at every place, and the Holds calculus.
   - Coordinates near the origin, and tiny discs.
   - Cauchy estimates (charges, coefficient bounds, moving bounds), and the peeling bound.
5. **A closing subsection (filed "Manuscript").** It compares this part with M2 §24.1, Definition 24.1
   and Lemma 24.3, one line each (C2).

**Boundaries.**

- *Not here, the objects of Parts I–III.* These are cited by their ids:
  - Part I: theta data, κ, σ, ψ_z, theta sections, regularity and factorisation (2.5–2.7);
    coordinates and the chord law (3.8); curves of type (a, b) and the comparison with Mathlib's
    points, including complex coefficients (3.9(e)–(f)); theta models and the action of AutC (3.10);
    places and metrized theta models (4.11).
  - Part II: elliptic functions on subsets of T² (1.3); ρ_w (2.7); δ_w, N_w, the slack s_w and the
    estimates (4.14); weights (4.15).
  - Part III: the exact scaling ρ_w(nP) = |n|_w·ρ_w(P) (1.1(d)); values between two bounds (1.3(a));
    W_(a,b) (3.10).
- *Not here, points over subfields, δ_w under small translations, loss_w and fixed fields.* These are
  EllipticCurveTorsorPoints 2.2, EllipticCurveTorsorPointsPartIII 2.7(a), and
  LocalDifferentsThroughEmbeddings 1.1(d) and 4.10 (their triage ids, C7).
- *Not here, the classical theory of function fields of Weierstrass curves.* Tau Ceti has the function
  field, places, the point–place dictionary, translation, negation, the multiplication isogenies, the
  action of automorphisms of the base field, genus one, Riemann–Roch in genus one, and principal
  divisors. AlgebraicCurves (§§3.1–3.3, 5.1, 10.2) and EllipticFunctionsLiouvilleTheory (§§2.1, 2.4,
  3.2, 4.2–4.4) plan the classical statements. This part cites them (C3–C5).
- *Not here, the lattice-model comparison.* ModularForms §10D ("Elliptic function fields and lattice
  isogenies") plans, for every lattice Λ, that the Λ-periodic meromorphic functions form the function
  field of E_Λ, that analytic orders are its valuations, and that translation and [N] match. (B1)–(B3)
  are its reading on T² for the lattice Λ_T, through κ (C5). It is cited and not restated.
- *Not here, the basics of R[X]/(Xⁿ) and Hasse–Schmidt derivations.* JetSchemesAndArcSpaces §0.1 owns
  the basis, the truncations and the unit test, and Tau Ceti has the R-algebra map from power series
  (C3). JetSchemesAndArcSpaces §0.2 owns Hasse–Schmidt derivations; mov_n is one (a Compare line).
- *Comparisons, never inputs:*
  - Cauchy's inequalities in one complex variable (Mathlib
    `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`), named by declaration and not by
    the roadmap the filing names (C3);
  - the Gauss norm and Hasse derivatives over ultrametric fields (RestrictedPowerSeries §§1.1,
    2.3–2.4);
  - Cauchy's estimate at every world for power series in coordinates (ArcsAndDiscsOnAmbientAbelianVarieties
    1.4, its triage id for the filed §4);
  - the Schwarz lemma on discs centred at 0 at standard places over primes (Part III 1.3(b)–(c)).
- *Not here, Taylor packets on torsion grids and everything built on them.* Transfers, kits and
  localisation belong to EllipticJetMatrixKits I–II and TorsionGridTransferMatrices I. The archimedean
  kit, pools and matrix kits, from other files of the same Jets folder, belong to
  PreparationAtComplexPlaces. All of these consume this part or are independent of it.

**Consolidation.** Every open target and design on the board was compared by object (report). None
plans truncated polynomial rings with reversed-order Toeplitz matrices, thin matrices, a field of
functions on T² with orders, readings, moving jets, Green products, or discs with charges and peeling
on a theta model. EllipticJetMatrixKits I (#45532) and II (#45533) and TorsionGridTransferMatrices I
(#45534) take these objects from this part by filed § (census below): they are consumers. No merge,
and no duplicate.

## Corrections and conventions (binding on the design)

- **C1, section ids.** Keep the filed numbering, with the filed § number as the minor id:
  - Layer 1 is 1.1; Layer 2 is 2.2–2.3; Layer 3 is 3.4; Layer 4 is 4.5.
  - Clause letters stay as filed, including (B1)–(B4) inside 2.2(g). The Conventions say once that
    "§n(x)" is clause (x) of the section whose minor id is n, as Part I's README does.
  - Consumers cite §§1(a)–(c), 2(a)–(d), 2(f), 3(a), 3(c)–(d), 4(a)–(d) and 5(a)–(g) (Consumers). No
    filed id or clause letter may move. Anything new is a last clause or a remark, never inserted
    between filed clauses.
  - The closing subsection on the manuscript is not a `### k.n` target.
  - Cite Parts I–III, LocalDifferentsThroughEmbeddings, EllipticCurveTorsorPoints and
    EllipticCurveTorsorPointsPartIII by the ids their designs adopt: Part I's accepted ids, and the
    triage ids of the others listed under Suppliers. If a supplier design renumbers, follow it.
- **C2, citations of the sources.**
  - M2 is OAI26TSF, cited by printed number and page (checked, report): §24.1 and Definition 24.1
    (p. 536), Lemma 24.3 (p. 537). It is used for the closing subsection only.
  - The formal library is OAI26lib (lean/OAI/NumberTheory/ShaFiniteness/Jets at commit 25d68c0),
    cited by path and declaration name and never by line.
  - Every filed "File.lean:N" becomes the declaration the filing names beside it. All 143 filed
    locators were checked against the files (report). The unnamed ones resolve as follows:
    - Principal: `principal` (:83), `exists_div` (:99), `eq_constant` (:118), `HasDiv.proportional`
      (:121), `HasDiv.normalized` (:128), `principal_exists` (:158), `normalized_exists` (:162);
    - RiemannRoch: `Fits.zero_of_degree` (:58), `Fits.zero_of_abel` (:64), `fits_jump_exists` (:68),
      `rr` (:158), the `FiniteDimensional` instance on `space` (:162), `degree_le_finrank` (:173);
    - Fiber: `realizes_fiber` (:53);
    - Moving: `addition` (:157).
  - The hypothesis of filed §5(b) is a tactic file's class with one field, and it is read as Mathlib's
    `IsNonarchimedean` of the absolute value |·|_w. The files RankCircuits/Mist/Absolute.lean and
    RankCircuits/EC/World.lean are named in the Remark only, never cited as a supplier.
  - Lean names in `Suggested.lean` avoid the collection's names (FF, Jet, Disk, Holds, Read, Chart,
    Thin and so on), as Part I's package did. Parts I–III's Lean names are reused (Part I package:
    `ThetaData`, `ThetaModel`, `MetrizedThetaModel`, `ComplexPlace` and their API).
- **C3, the libraries and the tree own these. Cite the declaration, and keep the filed statement as
  its corollary.** Each name was found in the pinned copies (report).
  - §1(a):
    - From Mathlib: `AdjoinRoot.powerBasis'`, `AdjoinRoot.mk_eq_zero`, `AdjoinRoot.lift`,
      `AdjoinRoot.liftHom`/`liftAlgHom`, `AdjoinRoot.algHom_ext`/`ringHom_ext`, `AdjoinRoot.algHomOfDvd`.
    - JetSchemesAndArcSpaces §0.1, at m = n − 1, for the basis 1, ind, …, ind^(n−1), the truncation
      lower and the unit test.
    - From Tau Ceti: `AdjoinRoot.mk_X_pow_eq_mk_iff`, `TauCeti.isNilpotent_root_X_pow` and
      `TauCeti.isLocalRing_adjoinRoot_X_pow`; `PowerSeries.jet`, `PowerSeries.jetConstantCoeff`,
      `PowerSeries.ker_jet`, `PowerSeries.algHomOfDvd_jet` and `PowerSeries.map_jet`.
    - The product formula, extend and swap are stated here.
  - §1(b): regular(p) is Mathlib's `Algebra.leftMulMatrix` for the power basis, and scan is
    `LinearMap.toMatrixAlgEquiv` for that basis, reindexed by i ↦ n − 1 − i. State toe, flatten and
    flat, with their laws, as corollaries.
  - §1(c): Tau Ceti `Matrix.rank_le_iff_exists_eq_mul`, Mathlib `Matrix.rank_mul_le_left` and
    `LinearMap.finrank_range_add_finrank_ker`.
  - §2(a): orders are Mathlib's `meromorphicOrderAt` of the trace.
  - §2(f)–(g), the Tau Ceti declarations the filing names:
    - the dictionary: `WeierstrassCurve.Affine.pointEquivDegreeOnePlace`;
    - translation: `WeierstrassCurve.Affine.translation`, `translation_apply_genericX_some`,
      `translation_apply_genericY_some`, `translation_smul_pointEquivDegreeOnePlace`;
    - negation: `WeierstrassCurve.Affine.negFunctionFieldEquiv`;
    - multiplication: `TauCeti.Isogeny.fieldPullback` of `mulByIntIsogeny`, with
      `psiFunctionField_ne_zero` (hypothesis (n : ℂ) ≠ 0), `map_mulByIntIsogeny_genericPoint` and
      `TauCeti.Isogeny.isEquiv_comap_valuation_pointEquivDegreeOnePlace_iff`;
    - automorphisms: `WeierstrassCurve.functionFieldGaloisAction`;
    - generation and places: `WeierstrassCurve.Affine.CoordinateRing.algHom_injective`,
      `TauCeti.Place.ofPrime_center`, `WeierstrassCurve.Affine.CoordinateRing.eq_pointPlace_of_mem_asIdeal`,
      `TauCeti.Place.degree_eq_one_of_isAlgClosed_of_isFunctionField`;
    - divisors and genus: `TauCeti.Divisor.degree_principal`,
      `WeierstrassCurve.Affine.divisorSum_eq_zero_iff`, `TauCeti.Divisor.dim_eq_degree_of_genus_eq_one`,
      `WeierstrassCurve.Affine.genus_functionField`, `WeierstrassCurve.functionFieldLaurentExpansion`.
  - Two steps the filed route uses without names, now named:
    - "a place at which a function of the coordinate ring has a pole is the place at infinity" is
      Tau Ceti `TauCeti.Place.exists_one_lt_valuation_algebraMap_iff_eq_infinity`;
    - "the reduction of points at a place of degree one" is
      `WeierstrassCurve.Affine.reductionOfDegreeEqOne` with `reductionOfDegreeEqOne_genericPoint`.
  - §5(c) at an archimedean place: Mathlib `Complex.norm_le_of_forall_mem_frontier_norm_le`.
  - **A never-cite roadmap.** The filing cites LinearFormsInLogarithms §§1.1, 1.4: in the route of
    §5(c), and in a Compare line of §5. That name is on the worker's never-cite list
    (`dropped-names.txt`), and the full gate refuses any mention of it in the README or in
    `Suggested.lean`, prose included. So the README never names it. In its place, cite Mathlib's
    `Complex.norm_le_of_forall_mem_frontier_norm_le` (the maximum modulus principle, which is all that
    the route of §5(c) uses) and `Complex.norm_iteratedDeriv_le_of_forall_mem_sphere_norm_le`
    (Cauchy's inequalities in one variable, for the Compare line). Keep the mathematics stated.
- **C4, filed §2(f) is stated in this part, not left as a pointer.**
  - The filing calls these "not statements of this part". But §2(e), §3(c), §5(b) and §5(g) use them,
    and consumers cite them as "§2(f)" (EllipticJetMatrixKits (F1), (F2), (F8)). A route cannot cite
    a statement that no roadmap states, and the collection's Lean is a source, not a supplier.
  - So 2.2(f) states, for FF(E), each listed classical statement:
    - a function regular everywhere is constant;
    - functions with the same divisor are proportional;
    - divisors exist and have degree 0 and sum 0;
    - existence, and normalized uniqueness, of a function with a given divisor of degree 0 and sum 0;
    - the vanishing of L(D), its finite dimension, dim L(D) ≥ deg D, and = deg D when deg D > 0;
    - the existence of f fitting D with exact order at P;
    - the addition formulas.
  - Status T2, restating the Lean's closed terms (C2). Each statement carries a Compare line to its
    home (EllipticFunctionsLiouvilleTheory §§2.1, 2.4, 3.2, 4.3; AlgebraicCurves §§3.2–3.3, 5.1 with
    the Tau Ceti declarations of C3). Each also carries a remark that, given (B1)–(B2), it is that
    statement transported by Φ and π.
  - **No cycle.** The filed route of (g) uses (e) and (f), and (e) uses (f). So (f) must not be
    derived from (g). If the design derives (f) from (g) and the library instead, the route of (g)
    must avoid (e) and (f): generation through EllipticFunctionsLiouvilleTheory §§4.2, 4.4 (or
    ModularForms §10D) transported by κ, and the addition formulas from Part I 3.8(d).
- **C5, the bridge 2.2(g) and ModularForms §10D.**
  - State (B1)–(B4) as filed, as final targets with the filed route (T1, *argued here*; C9). Check each
    library step of the route against the declarations of C3.
  - The lattice form is ModularForms §10D's. Name it in 2.2(g)'s Needs line (the filing already does).
    State nothing of §10D again. The design may route (B1)–(B3) through it instead: κ identifies FF(T)
    with the field of Λ_T-periodic meromorphic functions (EllipticFunctionsLiouvilleTheory §4.4), and
    the curve of §10D for Λ_T is W_(A,B), by Part I 3.8(a) and 3.10(a).
  - W of (g) is Part III's W_(a,b) (3.10). For theta data it is Tau Ceti's
    `PeriodPair.weierstrassCurve` of the period pair of Λ_T, coefficient for coefficient (Remark).
  - π comes from Part I 3.9(e) with 3.10(a). For general theta data (G1) it comes from 3.8(b), (d) and
    3.9(e)–(f) at (A, B) ∈ ℂ².
  - The filed "What each side has" and the differences of conventions become one Remark:
    - parameter x/y here and −x/y in the Laurent expansion;
    - ord_P = ∞ at f = 0 here, and an integer order with value 0 there;
    - the library's instances [W.IsElliptic] and decidable equality.
  - Remark, a consequence of (B3) with [−d]* = ν∘[d]*: for every integer n ≠ 0 and P,
    aff_(n,P)∘Φ = Φ∘[n]*∘τ_(π(P)).
- **C6, Part I's conventions apply.**
  - Every statement holds for every Hamel projection β (Part I Conventions).
  - No definition uses a choice that changes the object:
    - Define aff_(n,P)(f) directly, as the class of Q ↦ u(nQ + P) for a representative u of f.
      Q ↦ nQ + P is finite-to-one, so the class does not depend on u, and the composite is elliptic
      on a cofinite set (Part II 1.3(b)). The Lean's "fixed by choice" is not needed.
    - galois_s and mov_n are determined by their values off finite sets (2.2(a)). A definition through
      their existence statements depends on no choice; say so.
  - "Near the rim" of a disc with centre c is the filter on T² of the sets containing some annulus
    {a < ρ_w(P − c) < r}. Part III 1.3(a)'s rim is the case c = 0, read on ℝ². Use one filter, stated
    with Mathlib's filters; it is proper by Part III 1.3(a) over a prime and by 4.5(c) at archimedean
    places.
- **C7, direction of supply.**
  - Suppliers come earlier in the merge order: Parts I–III; EllipticCurveTorsorPoints (2.2);
    EllipticCurveTorsorPointsPartIII (2.7(a)); LocalDifferentsThroughEmbeddings Part I (1.1(d), 4.10);
    and the roadmaps on main under Suppliers.
  - ORDER.txt lists only Part I (line 93) of this family and none of the other board suppliers. The
    design job places this part after all of them. None of them cites this part: searched, report.
  - No Needs line names a consumer. The filed Scope's "proved in Part V" and its list of Parts V–VI
    become prose without § ids: "a later part of the family proves it".
  - The comparisons of Boundaries stay in Remark or Compare lines.
- **C8, names.** The Conventions record each homonym once and keep the symbols apart inside a section:
  - *place*: a place of ℂ (Part I 4.11(a); LocalDifferentsThroughEmbeddings' "world") versus a place
    of the function field ℂ(W) (Tau Ceti `TauCeti.Place`, in (B2) only). Write "place of ℂ(W)" every
    time.
  - *divisor*: divisors on T² (2.2(d)) versus Tau Ceti's divisors of ℂ(W); *trace* of f at P versus
    the trace tr_W(p) of Part I 4.11(b).
  - *W*: the Weierstrass curve versus the weight W_w(d, z, x) of Part II 4.15.
  - *s*: the slack s_w; s ∈ AutC; the injection s of 1.1(c); the endomorphism s of 1.1(b). *S*: the
    sections S(d, z), the subset S of 2.2(e), and the sum S of a divisor in 4.5(g).
  - *u*: the function x_E/y_E versus a representative u of f. *t*: a chart versus the variable of a
    trace. *D*: a divisor versus a disc (write 𝒟 or "the disc D" consistently). *d*: a degree or a
    multiplier versus a divisor in the route of 4.5(b). *A*: a reading versus a bound.
  - *jet*: Jet_n(R) here, versus jet algebras of JetSchemesAndArcSpaces Layer 1 and Tau Ceti's
    `PowerSeries.jet`.
  - *coeff(f, P)* (4.5(g)) versus coefficients cf_i of jets.
  - The collection's words reading, chart, tail, moving jet, fits, realizes, Holds, charges, tiny,
    thin, peel and shell: each defined at first use.
- **C9, statuses, as filed.**
  - 1.1: T1.
  - 2.2(a)–(e): T2. 2.2(f): T2 (C4). (B1)–(B4): T1, argued here, with the filed route and the C3
    names. The laws galois_1 = id and galois_(st) = galois_s∘galois_t, from Part I 3.10(d): T1,
    argued here.
  - 2.3(a): T1. 2.3(b): T2. 2.3(c)–(d): T1, given (b) and 2.2(f).
  - 3.4(a), (b), (d): T1. 3.4(c): T2.
  - 4.5: T1, except (c) at an archimedean place, which is T2.
  - G1: T1, since the Lean's routes use the theta data alone (report).
- **C10, the acceptance test (`Suggested.lean`).**
  - Headlines, each with `sorry`:
    - 4.5(c), the maximum principle at every place;
    - 4.5(f), the coefficient bound and the moving bound on a tiny disc;
    - 4.5(g), the peeling bound;
    - 2.2(g)(B1)–(B2) in the G1 form;
    - 2.3(c);
    - 1.1(c), the flat rank bound and the kernel criterion.
  - Parts I–III's structures come from their `Suggested` modules (`import
    TauCetiRoadmap.EllipticCurveEnvironments.Suggested`, and those of Parts II and III). Nothing of
    theirs is defined again.
  - FF needs "elliptic on s" (Part II 1.3(b)), which is Part I 2.5's regularity for (0, 0). If Part
    II's module lacks it, define FF from Part I's regularity, not from a copy of Part II's notion.
  - Places of ℂ over primes use `IsNonarchimedean`. No sorry'd data and no `set_option`. Import the
    Mathlib and Tau Ceti modules used, not all of Mathlib.

## Final targets

Each target is as filed (the whole statement is in `filed.md`, at the filed §), at the declarations of
C2. The Lean's are lean/OAI/NumberTheory/ShaFiniteness/Jets.

**Layer 1 (filed §1).**

- **1.1.**
  - (a) Jet_n(R) for every commutative ring R and n ∈ ℕ (the zero ring if n = 0), with all its
    operations and laws as filed, and n ≥ 1 where filed.
  - (b) scan is an R-algebra isomorphism End_R(Jet_n(R)) → M_n(R). toe is an R-algebra map with
    toe(p)_(ij) = cf_(j−i)(p) for i ≤ j and 0 otherwise. Also scan(s)·toe(p) = toe(s(p))·scan(s);
    scan(s) is upper triangular when ind | s(ind), and invertible for an automorphism. flatten is
    multiplicative, and flat is a ring map compatible with extend. Filed Check: n = 2.
  - (c) Thin matrices: closure under products; rank M ≤ m over a field; rank flat(M) ≤ m·k; and the
    kernel criterion (K a field, R a K-algebra, s: V ↪ K^κ with #κ ≤ m + dim V, M·s(v) = 0 ⇒ M thin
    of width m).
  - T1 (C3).

**Layer 2 (filed §§2–3).**

- **2.2.** The field of functions, under G1:
  - (a)–(d): definitions with their listed laws, T2.
  - (e) Generation, T2.
  - (f) The classical statements, stated here, T2 (C4).
  - (g) The bridge, the filed headline of this layer. W is the Weierstrass curve over ℂ with a₄ = a,
    a₆ = b (elliptic), and π: T² → W(ℂ) is the group isomorphism (C5).
    - (B1) There is exactly one ℂ-algebra map Φ: ℂ(W) → FF(E) with Φ(X) = x_E and Φ(Y) = y_E, and it
      is an isomorphism.
    - (B2) ord_P∘Φ is the order at the place of ℂ(W) that `pointEquivDegreeOnePlace` attaches to
      π(P), and every place of ℂ(W) over ℂ is one of these. So divisors, principal divisors and L(D)
      correspond.
    - (B3) Φ∘τ_(π(Q)) = shift_Q∘Φ; Φ∘ν = reflect∘Φ; Φ∘[d]* = pull_d∘Φ for d ≥ 1.
    - (B4) Φ∘γ_s = galois_s∘Φ for s ∈ AutC, and π(s·P) = s(π(P)). Also galois_1 = id and
      galois_(st) = galois_s∘galois_t.
    - T1, argued here (C9).
- **G1 (general statement, principle 3): 2.2 and 3.4(a)–(c) for every theta data.** This is not a new
  id. It is the carrier convention of 2.2.
  - Statement. Let T be theta data (Part I 2.5): any τ, s ≠ 0 and gauge, with no integrality, model or
    metric.
    - FF(T) is defined from the elliptic functions of T on cofinite sets.
    - Orders and values use the chart κ of T. aff, shift, reflect and pull_d are as filed. x_T, y_T,
      u, u_P and the poles are as filed.
    - W_T is the Weierstrass curve over ℂ with a₄ = A(T) and a₆ = B(T) (Part I 3.8). It is elliptic,
      since −16(4A³ + 27B²) = g₂(Λ_T)³ − 27g₃(Λ_T)² ≠ 0 (Part I 2.4(b)). π_T comes from Part I 3.8(b),
      (d) with 3.9(e)–(f).
    - Then 2.2(a)–(f), (B1)–(B3) and 3.4(a)–(c) hold verbatim.
  - For a theta model or a metrized theta model E, FF(E) is FF of its theta data. The filed statements
    are this instance, word for word, so consumers' citations stay valid. Only galois_s, the
    galois_s-clauses of (b)–(c), (B4) and 3.4(d) need a theta model (Part I 3.10(c)).
  - Why it holds. In the collection's Lean, FF, Vanishing, Pullback, XY, RiemannRoch, Moving and the
    non-Green part of Principal use only the theta data of E (`E.T`). Conjugate uses the model's
    action, and the Green statements use δ_w and the weight (report).
  - What it gives the library. By Part I 2.4(d), every short Weierstrass curve over ℂ with
    4A³ + 27B² ≠ 0 is some W_T. So (B1)–(B3) give an analytic model, with orders, translation,
    negation and multiplication, of the function field of every such curve.
  - Its lattice form is ModularForms §10D (C5), cited and not restated.
  - Where 3.4(a)–(c) are stated over theta data, 3.4(d) and Layers 2.3 and 4.5 read them at the theta
    data of E.
- **2.3.** At every place w of ℂ:
  - (a) the Green product g_w(D, P) and its laws, T1;
  - (b) theta sections realizing divisors: products; ψ_z; existence for every nonzero section and
    every effective D with the right sum; fibres of the pull-back of ψ, T2;
  - (c) a function with a given divisor of degree 0 and sum 0 has |f(P)|_w = c·g_w(D, P) off its
    support, and so does every f with divisor D, T1 given (b) and 2.2(f);
  - (d) g_w(fib_d(P), Q) = c·δ_w(dQ − P), T1 given (b).
  - Filed Check: the chordal law of Part II 4.14(d).

**Layer 3 (filed §4).**

- **3.4.**
  - (a) Readings at P into a ℂ-algebra R, their uniqueness into ℂ, the jets they give, and transport,
    T1.
  - (b) Charts, tail, Taylor readings T_(t,n), their universal property, the change of parameter
    (an automorphism of Jet_n(ℂ)), and transport to other points, T1.
  - (c) The moving jet mov_n: FF → Jet_n(FF), a ℂ-algebra map unique off finite sets, with move_n
    and its laws, T2. Compare: a Hasse–Schmidt derivation of order n − 1 (JetSchemesAndArcSpaces §0.2).
  - (d) Fields of definition: K-based functions, jets, charts and readings, covariance of Taylor
    readings under AutC, and the moving jet over K, T1.

**Layer 4 (filed §5).**

- **4.5.** At a place w of ℂ, with s = s_w and ρ = ρ_w:
  - (a) Discs, half discs, recentred discs, and "near the rim" (C6).
  - (b) Over a prime, under the hypothesis `IsNonarchimedean` |·|_w: membership, δ_w constant off the
    disc, and |f(P)|_w ≤ |f(X)|_w near the rim.
  - **(c) The maximum principle (headline).** At every place: if f is regular on D, P ∈ D, and
    |f(X)|_w ≤ B near the rim, then |f(P)|_w ≤ B. Every annulus is nonempty.
  - (d) The Holds calculus, including quotients.
  - (e) Coordinates near the origin, with the powers of s as filed; the law of multiples; tiny discs
    and Holds_D(u_c, r·s¹²).
  - **(f) Cauchy estimates (headline).**
    - Charges, and their change law.
    - The rim criterion: D charges at most loss_w(2)/C.
    - A tiny disc charges at most s¹³/r for u_c.
    - |cf_i(T_(t,n)(f))|_w ≤ A·Cⁱ.
    - On a tiny disc, |cf_i(T_(c,n)(f))|_w ≤ A·(s¹³/r)ⁱ and Holds_(D/2)(cf_i(mov_n f), A·(s¹⁴/r)ⁱ).
  - **(g) Peeling (headline).**
    - Fits.single and the symmetry; coeff(f, P) = (f·u_P)(P) with its laws.
    - |pole_n(P)|_w ≥ 1 near 0.
    - The ratio k with Holds_D(k, s²⁷).
    - The peeling bound: |coeff(f, P)|_w ≤ B·(s⁴⁰/r)ʲ.
  - T1, except (c) at an archimedean place: T2.

**Closing subsection (filed "Manuscript").** M2 §24.1, Definition 24.1 (p. 536) and Lemma 24.3
(p. 537), in the design's own words: the Taylor packets of M2 against this part's Taylor readings in
u_P with the change of parameter. No statement of M2 is cited for 2.2–2.3.

## Suppliers

On main (each section opened and its content checked at the content checkout, report):

- **JetSchemesAndArcSpaces** §0.1 (truncated polynomial rings: basis, truncation, unit test) for 1.1(a).
  §0.2 (Hasse–Schmidt derivations) is a Compare line for 3.4(c).
- **ModularForms** §10D, "Elliptic function fields and lattice isogenies": the lattice-model
  comparison, for 2.2(g) (C5).
- **EllipticFunctionsLiouvilleTheory** §§2.1, 2.4, 3.2, 4.3 for the Compare lines of 2.2(f). §§4.2,
  4.4 (ℂ(℘, ℘′) and the torus) are the alternative route of (B1) (C4, C5).
- **AlgebraicCurves** §§3.1–3.3, 5.1 and 10.2(i), (iii) (genus one; the point–place dictionary) for
  2.2(f)–(g).
- **RestrictedPowerSeries** §§1.1, 2.3–2.4: comparison for 4.5 (the Gauss norm and Hasse
  derivatives over ultrametric fields).
- The filing's other comparison roadmap for 4.5 is never cited (C3). Mathlib's maximum modulus
  principle and one-variable Cauchy inequalities are cited by declaration instead.

On the board (they must precede this part; ids per their triage files, C1):

- **EllipticCurveEnvironments** (Part I, design accepted):
  - 2.5–2.7: theta data, κ, σ, ψ_z, φ, theta sections, regularity, factorisation;
  - 3.8 (with A, B for theta data), 3.9(c)–(f) and 3.10(a), (c)–(d): coordinates, chord law, π,
    theta models and the action;
  - 4.11(a), (c): places and metrized theta models;
  - the β convention.
- **EllipticCurveEnvironmentsPartII** (#42588, DESIGN #43332): 1.3(a)–(c) (regular and elliptic
  functions on subsets); 2.7 (ρ_w and its ultrametric law); 4.14(a)–(e) (δ_w, N_w, s_w, the estimates,
  δ = ρ below 1 over a prime); 4.15(b)–(d) (weights and the factorisation of |f|/W).
- **EllipticCurveEnvironmentsPartIII** (#42589, DESIGN #43328): 1.1(d) (ρ_w(nP) = |n|_w·ρ_w(P));
  1.3(a) (values between two bounds; the rim); 3.10 (W_(a,b)).
- **EllipticCurveTorsorPoints** (DESIGN #43338): 2.2 (points over subfields, E(K)).
- **EllipticCurveTorsorPointsPartIII** (DESIGN #43339): 2.7(a) (δ_w under small translations at a
  finite world), for 4.5(b).
- **LocalDifferentsThroughEmbeddings** Part I (DESIGN #43302): 1.1(d) (z ∈ K iff fixed by the fixer of
  K) and 4.10 (worlds, loss_w and the quasi-triangle inequality).

Mathlib and Tau Ceti (pinned): the declarations of C3, all found (report).

Additions requested of other roadmaps: none. The filing asks for none and none is needed. The bridge
is stated here because its left side, FF(E), is this family's object.

## Consumers

Census from the full issue texts (report). Each consumer cites this part by filed §:

- **EllipticJetMatrixKits** Part I (#45532), "(F1)–(F5), EllipticCurveEnvironmentsPartIV §§1–5":
  - §§1(a)–(c);
  - §§2(a)–(d), 2(f);
  - §§3(a), 3(c)–(d);
  - §§4(a)–(d);
  - §§5(a), 5(c)–(g).
  - Its Needs lines cite §§1–4, §§1–5 and §§1–2, 4–5.
- **EllipticJetMatrixKitsPartII** (#45533), "(F6)–(F8)": §4(b) (the change of parameter); §2(b) (shift
  and exact order 0); §5(d) (Holds under shift); §2(f) with §3(c).
- **TorsionGridTransferMatrices** Part I (#45534): §1(a) (Jet_k, cf_i, con, trunc, the augmentation)
  and §1(b) (flat), "the jets, as taken".
- **EllipticCurveEnvironmentsPartV, PartVI, PartVII** (#45856–#45858) name this part's headlines,
  §5(c), (f), (g), in their family overviews.
- The collection's proof of finiteness of Tate–Shafarevich groups, through these roadmaps
  (TateShafarevichFiniteness, the filing's "Why it matters").

## Sources

- **OAI26TSF** (M2): OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - Read from the authors' repository openai/math at commit 25d68c0, paper.pdf; Apache-2.0,
    author-page, certified (manifest).
  - Locators: §24.1 and Definition 24.1 (p. 536), Lemma 24.3 (p. 537). For the closing subsection
    only.
- **OAI26lib**: the formal library, lean/OAI/NumberTheory/ShaFiniteness/Jets at commit 25d68c0;
  Apache-2.0, author-page, certified.
  - Keyed by Jets/Jet.lean. The 20 further files were read through the service.
  - Cited by path and declaration (C2). None contains `sorry` or an axiom.
- No book or paper is needed. The classical theory comes from the roadmaps and libraries cited, which
  carry their own sources. No text was missing, and no references request was written.

## Risks

- **The bridge is new mathematics on the page.** (B1)–(B4) are in neither the collection's Lean nor
  the library.
  - The filed route is complete from Tau Ceti declarations, all found, with the two unnamed steps
    named (C3). It still has to be written with care: places of ℂ(W) versus places of ℂ (C8); the
    order conventions (C5); and the reduction argument for [d]*.
  - If a step fails, the ModularForms §10D route is the fallback. But §10D is planned, not yet
    proved, so that route is T1 only given §10D.
- **The (e)–(f)–(g) dependency** (C4). Leaving §2(f) as a pointer breaks the routes of §§2(e), 3(c),
  5(b), 5(g) and consumers' citations. Deriving (f) from (g) while (g) uses (e)–(f) is a cycle.
- **Suppliers not yet designed.** Parts II and III, EllipticCurveTorsorPoints I and III, and
  LocalDifferentsThroughEmbeddings I have triage files, not designs. If their designs renumber, the
  ids of C1 and Suppliers must follow.
- **The acceptance test depends on three unfinished `Suggested` modules.** FF needs Part II's
  elliptic functions or Part I's regularity, and the headlines need Parts I–II's metrized theta
  models, places, ρ_w and s_w (C10). If those modules lack a notion, the design chooses headlines
  that avoid it rather than define it twice.
- **A never-cite roadmap in the filed text** (C3). If the README copies the filing's §5(c) route or
  its Compare line word for word, the gate refuses the package. Cite Mathlib's declarations instead.
- **Merge order.** ORDER.txt lists only Part I of the family. This part must come after every board
  supplier above (C7).
- **Machine-written, unrefereed sources.** The Lean was read as text and not built. The filed routes
  are self-contained from Mathlib, Tau Ceti and the cited roadmaps. The report records the spot checks
  of §§1(b), 5(e), 5(f) and 5(g).
