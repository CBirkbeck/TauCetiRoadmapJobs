Verdict: design
Name: SmallSectionsOnAmbientAbelianVarieties
Base: none
Owner: none

## Scope

SmallSectionsOnAmbientAbelianVarieties is Part I of a three-part family. Parts II and III are the
open targets SmallSectionsOnAmbientAbelianVarietiesPartII (#42740: Hilbert data and weighted jets,
with the instances of the two classes of Hilbert data) and SmallSectionsOnAmbientAbelianVarietiesPartIII
(#42741: ramification tools), triaged on their own. This part restates the collection's Lean
development in lean/OAI/NumberTheory/ShaAV (OAI26lib), folders AG/CI, NN (without its proof file)
and three small files, in four layers. It keeps the filed section numbers.

- **Layer 1, polynomials (§§1–4).** It covers:
  - a determinant that reads off the value of a polynomial at a point (§1);
  - generation in high degree, the headline: a family of forms of degrees at most D whose ideal
    contains a power of every variable generates all forms of degree above N(D ∸ 1), over any
    commutative ring (§2);
  - base-point-free families generate uniformly on a projective set (§3);
  - triangular independence and initial terms of power series (§4).
- **Layer 2, transversality and interpolation (§§5–7).** It covers:
  - transverse families of forms and their tests through charts and formal arcs (§5);
  - strong separators (§6);
  - interpolation at a transverse intersection with its kernel; every projective set has an
    interpolation bound (§7).
- **Layer 3, Hilbert data and the count (§§8–11).** It covers:
  - the classes NNData and NNTheory, field by field, and the comparison of e(X) with the degree
    (§8);
  - growth of the Hilbert function (§9);
  - the lower and upper counts at a transverse intersection (§10);
  - the count e(X)·d^g and the class of transverse intersections with its instance, a headline
    (§11).
- **Layer 4, the Bertini class and three lemmas on forms (§§12–13).** It covers:
  - the class BertiniTheory and the classical statement behind it (§12);
  - the size of forms_d, equivariant bases and words (§13);
  - the closing comparison with the manuscript M2 (filed §14).

The roadmap owns:
- the generation bound for arbitrary families of forms (§2, in the filed generality);
- strong separators, transversality and the interpolation bound on projective sets;
- the two counts and the count e·d^g;
- the classes NNData, NNTheory, the class of transverse intersections and BertiniTheory, as
  statements (definitions);
- the general forms G1–G4 below, among them the quantitative Bertini theorem over a field of
  characteristic 0 (G4, formerly the filed addition (A4)).

**Owned elsewhere and cited, never restated.**
- **Projective sets, forms, I(X), ambient abelian varieties, conjugation, equivariant
  representatives, equations, tangent spaces and linear parameters.** AmbientAbelianVarieties
  (board design #43359). Its ids (its C1) are 1.1–1.5, 2.6–2.8, 3.9–3.10, so filed "§1(a)" is
  1.1(a), "§6(c)" is 2.6(c), "§7(a)–(c)" is 2.7(a)–(c) and "§8(a)–(b)" is 2.8(a)–(b). Its C9
  makes this part's §3 the effective form of its qualitative base-point lemma 1.4(a); that is a
  refinement by a consumer, not a second owner.
- **Points over augmented algebras, eval_ξ, form_(ξ,d), formal arcs, parameters, arc_p(x) and the
  class SmoothKit.** AmbientAbelianVarietiesPartIV §§2–3 (#42680, claimed, not yet triaged); the
  instance of SmoothKit is ArcsAndDiscsOnAmbientAbelianVarietiesPartII §19 (#42718, claimed).
- **Fractions, germs, the rules for dP, dual numbers, velocities and arcs with independent
  velocities.** ArcsAndDiscsOnAmbientAbelianVarietiesPartII §§1(e), 2(c), 10(a), 11(a)–(b),
  20(a)–(b).
- **Subfields of ℂ, AutC, number fields in ℂ and pads.** LocalDifferentsThroughEmbeddings (board
  design #43302): its Notation and its 1.1–1.2 and 2.3 (filed §§1–3; its C1).
- **The instances of NNData and NNTheory.** SmallSectionsOnAmbientAbelianVarietiesPartII §15(b).
- **Hilbert functions and polynomials, the degree of the Hilbert polynomial, the projective
  Nullstellensatz, regular sequences of forms and their Hilbert series.**
  GroebnerEliminationAndBezout §§4.1, 4.3–4.5, 6.1–6.2 (main).
- **The numbers of exponents.** Mathlib `Finset.card_finsuppAntidiag_nat_eq_multichoose` and Tau
  Ceti `Finsupp.card_degree_le_eq_choose`. ArcsAndDiscsOnAmbientAbelianVarieties §15(c) restates
  them; §10 cites the declarations.

**Not merged.** No open target or design plans these objects. The neighbours:
- *SmallSectionsOnAmbientAbelianVarietiesPartII–III* are later parts of this family. They
  consume §§2, 3, 7, 8, 9 and 11 and prove nothing stated here.
- *AmbientAbelianVarieties* I–IV, *ArcsAndDiscsOnAmbientAbelianVarieties* I–III and
  *LocalDifferentsThroughEmbeddings* I–II are suppliers or unrelated parts of the same collection.
- *EllipticCurveTorsorPoints* II–V and *EllipticCurveEnvironments* I–III work with theta
  sections on elliptic curves; their triage files record no overlap with this part.
- On main, MultiplierIdealsOfPairsAndPointSeparation (in the family
  RiemannHypothesisForDirichletLFunctions) §9.13 (Bertini for a birational base-point-free system,
  with a nonzero polynomial of unbounded degree) and §9.13a (division by D sections with simple
  common zeros, and surjective restriction, on a smooth projective variety with nef and big
  twists) are the closest statements. They are sections of line bundles on smooth varieties, for
  generic or étale intersections of exactly D members. They are not forms_m(X) on an arbitrary
  projective set, transverse families of any size, or an explicit bound linear in d. They are
  comparisons for §§7, 11 and 12, not owners.

### Conventions (binding on the design)

- **C1, section ids.** Minor id = filed § number: Layer 1 is 1.1–1.4, Layer 2 is 2.5–2.7,
  Layer 3 is 3.8–3.11, Layer 4 is 4.12–4.13. The comparison with the manuscript keeps the number
  14, as a closing section 14 or as 4.14. Clause letters stay as filed. The Conventions say once
  that "§n(x)" is clause (x) of the section whose minor id is n, with a table from every filed
  §k(x) to its place. Part II cites filed §§2, 3, 7, 8(a), 8(d), 8(e), 9 and 11; Part III cites
  §§2, 3, 7 and 11. New items take suffixed ids (1.2e, 3.11d, 4.12d, …) or are G-numbered.
- **C2, locators.**
  - OAI26lib is cited by file path under lean/OAI/NumberTheory/ShaAV and by declaration name,
    never by line. Every filed line locator was checked and lands on the declaration it names
    (report).
  - M2 (OAI26TSF) is cited by printed number and page only. The filed "l." numbers are lines of
    the manuscript's source text and are not used; the pages are listed under Final targets, 14.
- **C3, one owner for the generation bound.** The filed (A1) asks MultivariateResultantsAndDiscriminants
  §4.4 (open PR #7190) to state "(a)–(c) above, with the route above". That is §2 of this part,
  already stated in full generality (any commutative ring, any family, any σ for (a)). Its route
  cites §1 of this part. Adding it there would plan §2 twice and make a supplier cite its
  consumer. So:
  - §§1–2 are owned here, as filed;
  - the attainment of the bound (X₁^D, …, X_N^D do not generate ∏X_j^(D−1) over a nonzero ring)
    becomes a Check of §2;
  - the one new clause of (A1), the bound Σ_(i≤N)(d_i − 1) with individual degrees, joins (A2)
    as its clause (iii) (Suppliers);
  - MultivariateResultantsAndDiscriminants is a comparison only (Macaulay's formula §4.4,
    regular sequences §1.3), not a supplier.
- **C4, no addition's route may cite this roadmap.** A supplier is earlier in the merge order.
  - (A2)'s general statement and its Koszul–Čech route stay with the addition. Its "elementary
    form" uses §6 and the generation bound of §2, so it stays here as the comparison paragraph
    of 2.7.
  - (A3)'s route uses only SchemeAndStackFoundations §5.3 and regular local rings. Its last
    sentence (the case k = ℂ with §8(e)) is a comparison that stays in 3.11.
  - The filed (A4) cannot go to SchemeAndStackFoundations §4.13. Its route uses the generation
    bound (§2), the tangent test (§5) and GenericDoublePointInterpolation §2.0, and
    SchemeAndStackFoundations is the base of the tree. It becomes this roadmap's own general
    target G4 (Final targets), with SchemeAndStackFoundations §4.13 `bertini_smoothness` and
    MultiplierIdealsOfPairsAndPointSeparation §9.13 as comparisons.
- **C5, statuses.**
  - Definitions: 2.5(a), 2.7(a)–(b), 3.8(a)–(d), 3.11(b), 4.12(a).
  - T1 is every other lettered statement, 3.8(e) and 4.12(c) included.
  - 3.11(c) is T1 given the terms closing its class arguments (Part II §15(b),
    ArcsAndDiscsOnAmbientAbelianVarietiesPartII §19).
  - 4.12(b), the instance of BertiniTheory, is T1 through 4.12(c), G3 and G4. The Lean's own proof
    (Polar/Proof.lean, `instBertiniTheory`) is located and not restated.
  - The filed status T2 is unused.
- **C6, citations instead of restatements.** Where a step is a library declaration, the design
  cites it (Suppliers). Examples: the exponent step of §2(c) and §3 (Tau Ceti
  `TauCeti.exists_homogeneous_coordinate_certificate`), the counts of exponents in §§10–11, and
  the polynomial nonvanishing on a grid in 4.12(c) and 4.13(a).
- **C7, the degree in 3.8(e).** GroebnerEliminationAndBezout lists "degree of a projective
  variety" under not planned. AlgebraicModuliForArithmeticGeometry §1.5 (`hilbertPolynomial`) gives
  "r! times the leading coefficient is the degree" for the sheaf polynomial m ↦ χ(X, O_X(m)). The
  route of 3.8(e) uses the algebraic Hilbert polynomial of I(X). The design must state, or cite,
  the link between the two: for the saturated ideal I(X), dim (S/I(X))_m = h⁰(X, O_X(m)) = χ(O_X(m))
  for all large m. Otherwise 3.8(e) and G2 take g!·(leading coefficient of the algebraic Hilbert
  polynomial) as the definition of deg X (the classical one, Hartshorne I.7), and the link to the
  cycle degree of (A3) becomes a comparison.
- **C8, smoothness of an ambient abelian variety (G3).** 4.12(c) applies G4 to X "smooth",
  and the comparison of 3.11 with (A3) needs X smooth of pure dimension g(X). Both need the
  comparison of a projective set with the reduced closed subscheme X̃ ⊆ ℙ^(#ι−1)_ℂ cut out by I(X).
  The closed points of X̃ are X (AmbientAbelianVarieties (A1)(ii)). The tangent spaces T(x, i) are
  the Zariski tangent spaces (the tangent test by generators, ArcsAndDiscsOnAmbientAbelianVarietiesPartII
  §10(a)). The design states this comparison once, as G3, and does not introduce a second carrier.
- **C9, generality.** G1–G4 are final targets beside the filed ones. Every consumer works over
  ℂ, so the ℂ-forms keep the filed names and ids, as the instances Ω = ℂ.
- **C10, data and universes.** NNData is a class carrying data (e, param, slack). This part
  defines it and builds no term of it: the Lean's instance (`nnData := exists_nnTheory.choose`)
  is Part II's, and Part II must state it as an existence statement, not as a chosen term. `Bound`
  quantifies index types in `Type` and `BertiniTheory` its finite sets T in `Type`. The design
  states them universe-polymorphically, with the collection's forms as the lowest-universe
  instances, or keeps `Type` and says so.

## Final targets

Statuses follow C5. Locators are into OAI26lib by file under lean/OAI/NumberTheory/ShaAV and by
declaration (C2). Notation as filed: forms_d(X), ev, Z(f), 𝔳, a ∸ b, |ι| = #ι.

**Layer 1: polynomials** (AG/CI/{Trace, Macaulay, BaseFree, Triangular}).
- **1.1(a)–(c), a determinant that reads off a value.** Let R be a commutative ring, σ finite,
  x ∈ R^σ, and M a σ × σ matrix over R[X_σ] with Σ_j M_ij(X_j − x_j) = X_i^(n+1) for all i. Let u
  be the coefficient of X^box in det M, where box = (n, …, n). Then:
  - (a) u is a unit, and u = 1 when x = 0;
  - (b) for every p, the coefficient of X^box in p·det M is p(x)·u;
  - (c) if all M_ij ∈ 𝔳^d, p ∈ 𝔳^m and #σ·n < m + d·#σ, then p(x) = 0.

  (Trace: `box`, `adj_mul_expand`, `coeff_box_eq_one`, `coeff_box_isUnit`, `coeff_mul_det`,
  `eval_eq_zero`.)
- **1.2(a)–(d), generation in high degree (headline).** For homogeneous f_i (i ∈ I, any set) in
  R[X_σ], of degrees d_i ≤ D, with N = #σ:
  - (a) for any σ: a homogeneous member of degree m of the ideal (f) is a finite sum of q·f_i with
    q homogeneous of degree m − d_i;
  - (b) if X_j^(n+1) ∈ (f) for every j, every form of degree m > N(D ∸ 1) lies in (f);
  - (c) the same over an algebraically closed field when the f_i have no common zero but 0;
  - (d) for m > N·D in (c), the forms of degree m lie in the k-span of the products q·f_i.

  Check (C3): X₁^D, …, X_N^D do not generate ∏X_j^(D−1). (Macaulay: `hom_induction`,
  `macaulay_mem_of_pow`, `macaulay_mem`, `macaulay`.)
- **1.3(a)–(c), base-point-free families generate uniformly on X.** For a projective set X there
  is c ≥ 1 (one may take |ι|(B + 1) + 1, where B bounds the degrees of finitely many homogeneous
  generators of I(X)) with the following property. For every family f_i ∈ forms_(d_i)(X) without
  common zero on X, every D ≥ 1 with d_i ≤ D and every m ≥ c·D, forms_m(X) lies in the span of the
  products q·f_i with q ∈ forms_(m−d_i)(X). Clause (a) is the form with a fixed generating family;
  (c) is the case of a single degree d. (BaseFree: `Generators`, `baseFree`,
  `exists_baseFree_mixed`, `exists_baseFree`.)
- **1.4(a)–(b), triangular independence and initial terms.** Filed §4 as stated. (Triangular:
  `triangular`, `Initial`, `Initial.of_constant`, `Initial.coeff_eq`, `Initial.mul_linear`.)

**Layer 2: transversality and interpolation** (AG/CI/{Basic, Transverse, Arc, Separator, Theory,
Interpolation, Regularity}).
- **2.5(a)–(e), transverse intersections.** These are:
  - (a) definitions `TransverseAt` and `Transverse`, by the kernel of the differentials of
    representatives on T(x, lead x), and Z(f) = `zeros`;
  - (b) independence of the representatives;
  - (c) any chart k with x_k ≠ 0 may be used;
  - (d)–(e) with the class argument SmoothKit: the test by the linear coefficients of
    form_(ξ,d)(f_i), or of eval_ξ(f_i/coord_k^d), along a formal arc ξ with independent
    velocities.

  (Basic; Transverse: `dPol_congr`, `transverseAt_iff`, `transverseAt_iff_chart`; Arc:
  `transverseAt_iff_form`, `transverseAt_iff_velocity`.)
- **2.6, strong separators.** Let σ be finite, x ∈ ℂ^σ with x_s = 1, J an ideal and d ∈ ℕ. Suppose
  that the differentials at x of the homogeneous members of J of degree ≤ d + 1 vanishing at x
  have no common nonzero kernel vector with v_s = 0. Then some form b of degree #σ·d has b(x) = 1
  and p·b ∈ J for every homogeneous p with p(x) = 0. (Separator: `diff`, `mem_span_diff`,
  `expand_diff`, `separator_of_dual`, `dPol_expansion`, `separator`.)
- **2.7(a)–(d), interpolation with its kernel.**
  - (a) Interp(X, d, f, m): Z(f) is finite, forms_m(X) interpolates every function on Z(f), and
    every member of forms_m(X) vanishing on Z(f) lies in the span of the products q·f_i with
    q ∈ forms_(m−d)(X).
  - (b) Interpolation bound r: for all d > 0 and all transverse families f_i ∈ forms_d(X),
    Interp(X, d, f, m) holds for all m ≥ r·d.
  - (c) **Theorem**: every projective set has an interpolation bound r ≥ 2. No class argument;
    one may take r = c(a + 1) + 2 with a = |ι|(B + 1).
  - (d) The step from a system of separators.

  The filed "elementary form" of (A2) is this section's comparison paragraph (C4). Compare
  MultiplierIdealsOfPairsAndPointSeparation §9.13a. (Theory: `Interp`, `Bound`; Interpolation:
  `multiples`, `Separators`, `Separators.off`, `.finite`, `.surj`, `.free`, `.interp`;
  Regularity: `exists_bound`.)

**Layer 3: Hilbert data and the count** (NN/{Basic, Theory, Growth, Tendsto}, AG/CI/{Lower, Upper,
Count, Theory}, AG/CI.lean).
- **3.8(a)–(e), the two classes of Hilbert data.**
  - (a) `NN.Config`, `NNData`, with `e`, `param`, `wt` (1 on the last index, e(X) elsewhere) and
    `jetSlack`.
  - (b)–(c) `JetSurj` and `GoodJet`, as filed.
  - (d) `NNTheory`, its six fields as filed: the lower and upper Hilbert bounds, parameters
    defined over every field of definition, JetSurj over such a field, GoodJet at almost all
    primes for algebraic X, and detection by formal arcs at regular points for all parameters.
  - (e) Comparison (T1, with C7): under the two classes, the Hilbert polynomial of I(X) has
    degree g and leading coefficient e(X)/g!, so e(X) is the degree. Conversely, the degree
    satisfies (1)–(2) for every large slack.
- **3.9(a)–(c), growth of the Hilbert function.** C(n + a, g)/(n + b)^g → 1/g!. A sandwich
  e·C(n + g, g) ≤ h(n + c), h(n) ≤ e·C(n + c + g, g) gives h(n + a)/(n + b)^g → e/g!. Under the
  classes, dim forms_n(X)/n^g → e(X)/g!. (Growth: `tendsto_shift_choose`,
  `tendsto_of_choose_bounds`; Tendsto: `tendsto_hilbert_shift`, `tendsto_hilbert`.)
- **3.10(a)–(b), the two counts.**
  - (a) Lower, under SmoothKit: #Z(f)·C(n + g, g) ≤ dim forms_(M+nd)(X).
  - (b) Upper, with no class: dim forms_(M+nd)(X) ≤ #Z(f)·C(n + g, g) + μ(g, n)·dim forms_M(X).

  Both are for g functions with Interp(X, d, f, M + kd) for all k. (Lower: `lower`; Upper:
  `upper`.)
- **3.11(a)–(c), the count and the class of transverse intersections (headline).**
  - (a) Under NNData, NNTheory and SmoothKit: g forms of degree d > 0, transverse in degree d, on
    an ambient abelian variety have exactly e(X)·d^g common zeros. The Lean's extra hypothesis,
    arcs with independent velocities at every point, is
    ArcsAndDiscsOnAmbientAbelianVarietiesPartII §20(b).
  - (b) The class `Theory`: the fields bound and card.
  - (c) Its instance, under the three classes.

  Comparison: (A3) at k = ℂ, with 3.8(e) and G3. (Count: `count`; Theory: `Theory`; AG/CI.lean:
  the instance.)

**Layer 4: the Bertini class and three lemmas on forms** (Polar/{Bertini, Size}, AV/Linear,
MX/RI/Words).
- **4.12(a)–(c), the class of the quantitative Bertini statement.**
  - (a) `BertiniTheory`, as filed. For every ambient abelian variety X there is C such that the
    following holds for all d, all finite T, all f_1, …, f_g and u_t in forms_d(X) with the u_t
    without common zero, every ultrametric absolute value v on ℂ, and every finite s ⊂ ℂ of
    v-integral, pairwise v-separated elements with (d + 2)^C < #s. Some a ∈ s^(g×T) makes
    f_j + Σ_t b_(j,t)u_t transverse in degree d for every b with v(b − a) < 1 entrywise.
  - (b) Its instance, T1 by (c) (C5).
  - (c) The deduction of (a) from G4 through the residue field of v and Mathlib's polynomial
    nonvanishing on a grid, for every X, which is smooth by G3.

  (Bertini: `BertiniTheory`; Polar/Proof: `instBertiniTheory`, located.)
- **4.13(a)–(c), three lemmas.**
  - (a) dim forms_d(X) ≤ (d + 1)^|ι|.
  - (b) One basis of a subspace V ⊆ forms_d(X) is equivariant for every g ∈ AutC fixing X and V.
  - (c) Words for exponents, and the expansion of a form in words with coefficients keeping a
    property.

  (Size: `finrank_forms_le`; Linear: `exists_stable_basis`, `exists_forms_basis`; Words:
  `exists_word`, `exists_words`.)
- **14, the closing comparison** (OAI26TSF, by printed number and page). These passages of M2
  are compared with this part:
  - the opening of §2 (Bertini flag with good reduction by spreading out, p. 17);
  - §2.2 (p. 20; the number of points cut by g sections, p. 22);
  - Lemma 2.11 (p. 23, not a counterpart);
  - Lemma 2.13 (p. 28; a reduced intersection of degree (π*L)^g in its proof, p. 30);
  - Lemma 2.14 (p. 32; exceptional loci of degree polynomial in the twist, pp. 32–33);
  - Definition 2.15 and Lemma 2.16 (p. 34; the Koszul complex of g + 1 general members, p. 35);
  - §2.7 (p. 35);
  - Definition 24.1 (p. 536) and Lemma 24.3 (p. 537).

  No numbered statement of M2 is proved by a section here.

**General forms (final targets beside the filed ones; C9).**
- **G1, Layers 1–2 over every field.**
  - §6 (2.6) holds over every field K, for x ∈ K^σ and J ⊆ K[X_σ]: its route uses only linear
    algebra and 1.1.
  - For an algebraically closed field Ω and projective sets over Ω in the sense of
    AmbientAbelianVarieties G1, 1.3, 2.5(a)–(c) and 2.7 hold verbatim, with the same constants.
    The Nullstellensatz enters through 1.2(c) only.
  - The filed statements are the case Ω = ℂ. 2.5(d)–(e) and Layers 3–4 stay over ℂ.
- **G2, the count with the degree, without Hilbert data.** Let X be an ambient abelian variety
  and SmoothKit hold; no NNData or NNTheory is assumed. Then dim X = g(X), and g forms of degree
  d > 0 on X, transverse in degree d, have exactly deg(X)·d^g common zeros, where deg(X) is
  g! times the leading coefficient of the Hilbert polynomial of I(X) (C7).
  - The route is that of 3.11(a): 2.7(c) and 3.10 give H(n)/n^g → #Z/g!.
  - In place of 3.9(c), dim forms_n(X) = P(n) for large n (AmbientAbelianVarieties 1.1(c),
    GroebnerEliminationAndBezout §4.1), and deg P = dim X (GroebnerEliminationAndBezout §4.5).
  - dim X = g(X) comes from G3.
  - With 3.8(e) this gives e(X) = deg(X) under the classes. Since SmoothKit is closed by a term,
    G2 is unconditional.
- **G3, ambient abelian varieties are smooth.** For every ambient abelian variety X, the reduced
  closed subscheme X̃ of ℙ^(#ι−1)_ℂ with homogeneous ideal I(X) is smooth over ℂ of pure dimension
  g(X), and its closed points are X (C8). Two routes; the design fixes one and the status.
  - Route 1: by SmoothKit field (1), dim T(x, i) = g at every point. With the Jacobian criterion
    and one smooth point, from Mathlib `AlgebraicGeometry.Scheme.Hom.dense_smoothLocus_of_perfectField`,
    this gives dim X̃ = g and smoothness everywhere.
  - Route 2: make the group law a morphism of schemes and apply Mathlib
    `AlgebraicGeometry.smooth_of_grpObj` (a geometrically reduced group scheme locally of finite
    type over a field is smooth).
- **G4, the quantitative Bertini theorem (the filed (A4), owned here by C4).** Let k be a field of
  characteristic 0 and X ⊆ ℙ^(N−1)_k a smooth closed subscheme of pure dimension g. There is C,
  depending on X and its embedding only, with the following property. For all d ≥ 0, 0 ≤ r ≤ g,
  forms f_1, …, f_r of degree d, and finite families (u_t) of forms of degree d without common
  zero on X over k̄, there is a nonzero polynomial p over k in the a_(j,t), of total degree at most
  (d + 2)^C, such that p(a) ≠ 0 (a in any extension field) implies that the forms
  f_j + Σ_t a_(j,t)u_t meet transversely on X.
  - The route is the filed (i)–(iii): generic smoothness of the incidence variety
    (GenericDoublePointInterpolation §2.0), the minor criterion with Euler's identity, and 1.2(c)–(d)
    with the explicit degree m = NΔ.
  - Comparisons: SchemeAndStackFoundations §4.13 `bertini_smoothness` (hyperplanes or immersive
    systems, no degree bound); MultiplierIdealsOfPairsAndPointSeparation §9.13 (D members of a
    birational system, no degree bound).

## Suppliers

All on main unless marked; Mathlib and Tau Ceti at the pins of lake-manifest.json.

- **AmbientAbelianVarieties** (board design #43359; must precede this roadmap): Notation; 1.1(a),
  (c); 2.6(a), (c); 2.7(a)–(c); 2.8(a)–(b); its addition (A1)(ii) for G3.
- **AmbientAbelianVarietiesPartIV** (#42680, claimed): §§2–3 (filed ids; follow its design's
  table).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartII** (#42718, claimed): §§1(e), 2(c), 10(a), 11(a)–(b),
  19, 20(a)–(b) (filed ids).
- **LocalDifferentsThroughEmbeddings** (board design #43302): Notation; 1.1–1.2, 2.3 (for 3.8(b)–(d)).
- *Not a supplier:* SmallSectionsOnAmbientAbelianVarietiesPartII §15(b), the term that closes
  NNData and NNTheory, is named in the remark of 3.11(c) only. Part II is a later part and a
  consumer, so no Needs line here may cite it (no cycle).
- **GroebnerEliminationAndBezout**: §4.1 (Hilbert polynomial), §§4.3, 4.5 (its degree and the
  dimension), §4.4 (`projectiveZeroLocus`, projective weak Nullstellensatz).
- **AlgebraicModuliForArithmeticGeometry** §1.5 (`hilbertPolynomial`, `cmRegularity`): 3.8(e), and
  the addition (A2).
- **SchemeAndStackFoundations** §5.3 (`eq_cartier_divisor`, `inter_additive`, `inter_comm`) and
  §5.12 (`bezout_inequality`): the addition (A3); §4.13 is a comparison for G4.
- **GenericDoublePointInterpolation** §2.0 (relative generic smoothness): G4.
- **MultiplierIdealsOfPairsAndPointSeparation** §§9.13, 9.13a: comparisons only.

**Mathlib:**
- `Matrix.adjugate_mul` and `MvPolynomial.mem_pow_idealOfVars_iff'` (1.1);
- `MvPolynomial.vanishingIdeal_zeroLocus_eq_radical` (1.2(c));
- `MvPowerSeries.homogeneousComponent_mul_of_le_order` (1.4(b));
- `isEquivalent_choose` (3.9(a));
- `Nat.sum_range_multichoose` and `Finset.card_finsuppAntidiag_nat_eq_multichoose` (3.10, 3.11);
- `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset` (4.12(c), 4.13(a));
- `AlgebraicGeometry.Scheme.Hom.dense_smoothLocus_of_perfectField` and
  `AlgebraicGeometry.smooth_of_grpObj` (G3).

**Tau Ceti:**
- `TauCeti.exists_homogeneous_coordinate_certificate`: one exponent with every X_j^n in the
  ideal from no common zero, the step of 1.2(c) and 1.3(a);
- `Finsupp.card_degree_le_eq_choose`: the exponents of degree ≤ n number C(n + g, g), in 3.10.

**Addition (A2) to AlgebraicModuliForArithmeticGeometry §1.5** (which defines Castelnuovo–Mumford
regularity of coherent sheaves and has no statement for zero-dimensional intersections). The
statement: let k be a field and J ⊆ S = k[X_1, …, X_N] be generated by forms of degrees
d_1 ≥ … ≥ d_s ≥ 1 whose zero scheme Z ⊆ ℙ^(N−1) is finite or empty, with d_i = 1 for i > s. Then:
- (i) S_m → H⁰(Z, O_Z(m)) is onto for m ≥ Σ_(i≤N−1)(d_i − 1);
- (ii) every form of degree m > Σ_(i≤N)(d_i − 1) vanishing on the scheme Z lies in J;
- (iii) (from the filed (A1), C3) over a commutative ring R, if J contains a power of every
  variable, J contains all forms of degree m > Σ_(i≤N)(d_i − 1).

The route of (i)–(ii) is the filed Koszul–Čech one. The route of (iii) is (ii) with Z = ∅ at
every maximal ideal, then Nakayama on the finitely generated cokernel. The search found:
- GroebnerEliminationAndBezout §§6.1–6.2 give the Hilbert series ∏(1 + X + … + X^(d_i − 1))
  for exactly N forms with finite quotient: the case s = N, Z = ∅ of (ii), over a field. Cite it
  there.
- §6.5 gives the Hilbert function m·n of two coprime ternary forms from degree m + n on.
- MultivariateResultantsAndDiscriminants §4.4 (open PR #7190) has Macaulay's formula for exactly N
  forms.
- Nothing in either library or tree has (i), (ii) for larger families, or (iii).

**Addition (A3) to SchemeAndStackFoundations §5.12** (which states Bézout for two subschemes).
The statement is the filed one: X ⊆ ℙ^n_k closed of pure dimension r with cycle degree e, and
hypersurfaces H_1, …, H_r of degrees d_i with X ∩ H_1 ∩ … ∩ H_r finite. Cutting successively gives
a 0-cycle with positive coefficients i(x), and Σ i(x)[κ(x) : k] = e·∏d_i. The coefficient
i(x) = 1 where O_(X,x) is regular and local equations generate its maximal ideal. The route is
the filed one, through §5.3 only. The search found:
- §5.12's equality for two subschemes is the case r = 1;
- GroebnerEliminationAndBezout §6.3 is the case X = ℙ^n, in the affine chart;
- §6.5 is the case of two plane curves;
- MultiplierIdealsOfPairsAndPointSeparation §9.13's route computes the length (L^D) for D
  sections with finite zero scheme on a smooth variety, inside a proof and not as a target.

## Consumers

- **SmallSectionsOnAmbientAbelianVarietiesPartII** (#42740): §2, §3 (with d = 1 and m = c + 1),
  §7, §8(a), (d), (e), §9, §11; Notation.
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (#42741): the headlines §§2, 3, 7, 11
  (scope).
- Through them, the collection's finiteness of Ш, compared with TateShafarevichFiniteness 2.1.
  No roadmap on main or in an open pull request cites this roadmap.
- Library consumers of the general forms: generation and regularity bounds (1.2, (A2)) for
  effective Nullstellensatz statements; G4 wherever a Bertini statement with a degree bound is
  needed, as in the manuscript's Lemma 2.14.

## Sources

| key | work | locators | where | status |
|---|---|---|---|---|
| OAI26lib | OpenAI, formal library accompanying the OpenAI Math Release preprints, openai/math at commit 25d68c0, lean/OAI/NumberTheory/ShaAV | files and declarations per section (Final targets) | the authors' repository (author-page) | certified |
| OAI26TSF | OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, December 19, 2026 edition (M2) | §2 opening (p. 17); §2.2 (pp. 20–22); Lemmas 2.11 (p. 23), 2.13 (pp. 28, 30), 2.14 (pp. 32–33), 2.16 (pp. 34–35); Definition 2.15 (p. 34); §2.7 (p. 35); Definition 24.1 (p. 536); Lemma 24.3 (p. 537) | the authors' repository (author-page) | certified |

Both are recorded in packages/SmallSectionsOnAmbientAbelianVarieties/sources.toml, with the same
keys as in the family's other manifests. All 28 files named in the filing were read at the same
commit through the sources service: the 23 restated files, the three instance files, VelocityArc
and Taylor/Weight. Every file line locator of the filing lands on the declaration it names. The
23 restated files carry no copyright line (the filing says so). The filed text cites no book or
paper, and its routes are written out. G2's classical definition of the degree (C7) and G3 may
cite open references (the Stacks Project) if the design wants them. No text is missing, and no
request was filed.

## Risks

- **Suppliers not yet designed.** AmbientAbelianVarieties and LocalDifferentsThroughEmbeddings are
  board designs; AmbientAbelianVarietiesPartIV and ArcsAndDiscsOnAmbientAbelianVarietiesPartII
  are claimed targets without a triage file. None is in the merge order. This roadmap must come
  after all four. Their ids may change: cite filed ids and follow each design's table.
  - `Suggested.lean` can state Layer 1 (1.1, 1.2, 1.4, 2.6) against Mathlib alone.
  - Layers 2–4 need the carriers of AmbientAbelianVarieties (projective sets, forms, tangent
    spaces) and AmbientAbelianVarietiesPartIV (SmoothKit, arcs). The design imports their
    `Suggested` modules if they merge first, or defers those headlines.
- **The ownership changes of C3 and C4** depart from the filed text: (A1) is dissolved and (A4)
  becomes G4. If a reviewer insists on the filed homes, two things break:
  MultivariateResultantsAndDiscriminants (#7190) would have to merge first and would cite this
  roadmap's §1 (a cycle), and SchemeAndStackFoundations would cite §§2, 5 (a cycle).
- **C7, the degree.** No section on main identifies the algebraic Hilbert polynomial of a
  saturated ideal with χ(O_X(m)). If the design cannot cite it, 3.8(e) and G2 use the classical
  definition of the degree and lose the link to the cycle degree of (A3), which stays a
  comparison.
- **G3 needs the scheme comparison of projective sets** (closed points, tangent spaces, and for
  route 2 regular maps as morphisms). AmbientAbelianVarieties (A1) gives only the direction from
  schemes to projective sets. Without G3, 4.12(b) and 4.12(c) hold only for those X that are
  shown smooth, and 4.12(b) falls back to the Lean's located proof (status as stated).
- **G4's route is long.** It uses the incidence variety, relative generic smoothness, the minor
  criterion and an explicit Macaulay-type determinant. Its constant C is not explicit in N and B
  beyond 2^(C−N) ≥ N·K^N. The design should give the route in full and check the degree count
  deg p ≤ N·C(m + N − 1, N − 1).
- **(A2) and (A3) are supplier additions** to roadmaps on main. Until their revisions write them,
  they are comparisons only: no T1 route here depends on them.
- **Sources.** None missing. The library is machine-written and not refereed; it is consulted as
  text and nothing is built.
