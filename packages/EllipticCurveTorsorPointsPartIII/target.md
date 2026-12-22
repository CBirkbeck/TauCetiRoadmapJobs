Verdict: part-ii
Name: EllipticCurveTorsorPointsPartIII
Base: EllipticCurveTorsorPoints
Owner: none

# Elliptic curve torsor points, Part III: sections of theta bundles on the curve as functions on points, the total height of their zeros, small spanning sections over number fields and root discriminants from sections

Filed as board issue #42645. The design reads the whole filed text in
`packages/EllipticCurveTorsorPointsPartIII/filed.md`. This brief records the verdict and binds the
design to the conventions C1–C6 and the general statements G1–G2 below. The report
(`reports/TARGET-EllipticCurveTorsorPointsPartIII.md`) records the searches, the checks of the filed
statements against the formal library, the manuscript and the pinned libraries, and the consumer
census.

The most important items:
- **G1.** The orbit lemma of filed §10(a), and the evaluation step of §10(b), hold for any action
  of the automorphisms of ℂ fixing a number field K on any set. The collection proves that general
  form a second time for ambient abelian varieties, and the open target
  SmallSectionsOnAmbientAbelianVarietiesPartIII (#42741) restates it as its §8. That target comes
  later in the order of supply (it cites this part and Part IV), so this roadmap owns the general
  form, 2.10a. The filed §10 stays as its instance.
- **G2.** Sects(1, d) away from 0 is the Riemann–Roch space L(d·O) of the Weierstrass curve
  (Tau Ceti states that space). New clause 2.1d, which ties the collection's sections to the
  library's.
- **A1, A2.** The two additions the filing asks of HeightsRationalPointsAndObstructions (§0.24: the
  translation law, the translate form, the distribution relation and the total height of zeros;
  §5.17b: the height of the divisor of a section). Searched by object: neither is stated anywhere.
  Some ingredients are stated and are cited (Suppliers). They are general forms of §4(a)–(c), not
  route inputs: the filed routes do not use them.
- **C3.** The instance of the class of place data (LocalDifferentsThroughEmbeddings §8(b)) becomes a
  theorem there (that triage's G1, its 3.8(g)). §9(c) and §10(b) are therefore T1 once that
  roadmap is written; they keep "the route passes through the instance" as a remark.

| Part | Roadmap | Board issue | State on the board |
| --- | --- | --- | --- |
| I | EllipticCurveTorsorPoints | #42643 | target, claimed; no triage file yet |
| II | EllipticCurveTorsorPointsPartII | #42644 | target, claimed; no triage file yet |
| III | this roadmap | #42645 | this triage |
| IV | EllipticCurveTorsorPointsPartIV | #42646 | target, available |
| V | EllipticCurveTorsorPointsPartV | #42647 | target, available |

**Why `part-ii`.** The filing describes a five-part roadmap whose Part I is EllipticCurveTorsorPoints.
Part III uses Part I's objects (points over subfields §2, the Green function and the chord §3, the
canonical height §4, the slack-clearing integer a_E §5(a), twists §6, fields of definition and
orbits §7). It uses Part II's (representative pads §1(a), rounding and small integers §2(b),
scaling §§3, 6, the root discriminant from a covered spanning family §4(b), covariant functions
§5(a)). Neither Part I nor Part II uses Part III: both name it only in the list of the family's
headlines, and Part II says so ("Nothing here uses Part III, Part IV or Part V"). Parts IV and V and
SmallSectionsOnAmbientAbelianVarietiesPartIII consume it. So this part continues the base in its
own direction of supply. It is not a merge: each part has its own subject and headlines, and the
filer split the material where the dependencies split it.

**No merge, not a duplicate.** I compared the target with every open target and design on the board,
with main and the open roadmap pull requests (index of 2026-12-22), and with the pinned Mathlib and
Tau Ceti, by object. The report has the detail.
- *EllipticCurveEnvironments* I–III (design #43078; targets #42588, #42589) own theta data, the
  spaces S(d, z), the weight W, the Weierstrass basis, the dimension, the pencil trick, discs, the
  slack, the local parameter, sampling and packing. They have no space of sections as functions on
  points of T², no canonical value fee, no split sections and no heights. They are suppliers.
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (#42741): its §8 is the general form of filed
  §10(a) and of the evaluation step of §10(b). Its own Remark says so. This is the one real overlap.
  It is confined to one section of each target, and the rest of the two targets plan different
  theories (ramification tools on ambient abelian varieties here against sections on an elliptic
  curve). G1 settles the overlap by ownership. It is not a merge.
- *AmbientAbelianVarieties* II–III (#42678, #42679): their canonical metric (M2 Definition 2.9), cube
  law and shift law are objects of ambient abelian varieties in projective space. The shift law (its
  §11) is a recursion of the collection's scalars, not the translation law of Néron functions in A1.
  No overlap.
- *SmallSectionsOnAmbientAbelianVarieties* I–II, *ArcsAndDiscsOnAmbientAbelianVarieties* I–III:
  forms of high degree, Hilbert data and arcs on ambient abelian varieties. No overlap.
- *Tree and libraries.* HeightsRationalPointsAndObstructions §0.24 owns Néron functions and §§5.17a–b
  heights of cycles. Neither states A1 or A2 (Suppliers). Tau Ceti has the global canonical height
  on Weierstrass curves, the Riemann–Roch spaces L(n·O) and the divisor of [n]*. It has no local
  heights. Nothing else in the tree or in the open pull requests states sections of theta bundles
  as functions on points with their canonical values, the distribution relation of elliptic Néron
  functions, or the total height of the zeros of a section.

## Scope

**What this part owns.** Two layers as filed, with the comparison. E is a metrized theta model
throughout, as filed.

1. *Layer 2, sections of theta bundles on the curve* (filed §§1–10):
   - §1: raise and lower, the spaces Sects(m, d) of sections of level m and degree d read as
     functions on T², their algebra, and the canonical value fee_w with its laws;
   - §2: factorisation by zeros, split sections and their uniqueness, and sections with prescribed
     zeros summing to 0;
   - §3: the elementary sections σ_E and x_E, even degrees at good primes, and paired translation;
   - §4: the translate (balance) form of fee, the distribution relation, and the headline: the
     total height of the zeros of a split section is at most the adelic sum of its local bounds,
     with no error term;
   - §5: eigen-sections for translation by G_m, their transport, their span and their fee, the
     lowered Weierstrass monomials, and spanning at an explicit cost (§5(f));
   - §6: avoidance, the pencil and evaluation of products;
   - §7: root location at a finite world;
   - §8: twisted conjugation, untwisting covariance, traces over a number field and descent by
     traces;
   - §9: small sections and the headline SmallSpan over a field containing G_m and the zero of the
     twist;
   - §10: the relative span over an orbit and the headline bound of the root discriminant of the
     field of definition of a point by the values of one spanning family of sections.
2. *Layer 3* (filed §11): the scaling of Green functions, grids at a pad over a good prime, and
   isometries between pads (PadIso, with the transport of green and ρ, and the passage to a
   representative pad).
3. *Comparison with the manuscript* (filed §12), one line per difference.
4. The general statements G1 (2.10a) and G2 (2.1d).

**Boundaries.**
- *Part I* owns green, the chord with its exact quasi-parallelogram law and rigidity, height with its
  laws, a_E, density at a pad, twists with the twisted action, "killed by m", fields of definition
  and twisted orbits. *Part II* owns representative pads, rounding, scaling, the root discriminant
  from a covered spanning family, and covariant functions with their conjugates.
- *EllipticCurveEnvironments* I–III own the objects named above; their Part II owns the pencil trick
  (with its addition to CanonicalModelsAndGonality §3.7) and the dimension of S(d, z).
- *LocalDifferentsThroughEmbeddings* owns Amb, AutC, pads, worlds, loss, field-finite functions,
  asum, winf, adelicCost, the class of place data and its instance (that triage's G1).
- *PressureLawsAndTaggedPackets* (Part I) owns rdLog = R_K = log|disc K|/[K : ℚ].
- *HeightsRationalPointsAndObstructions* owns Néron functions (§0.24) and heights of cycles
  (§§5.17a–b, 5.17g). The additions A1 and A2 go there, written by a package lane, not by this
  design.
- *Not here:* Abel's theorem (EllipticFunctionsLiouvilleTheory §3.2); the proof of the instance of
  the class of place data; the manuscript's statements for abelian varieties of any dimension
  (M2 Lemmas 2.13 and 2.16), which the collection treats in its ambient-abelian-variety files and the
  board in the SmallSections and AmbientAbelianVarieties families.

### Conventions (binding on the design)

- **C1, section ids.** Consumers cite filed ids: Part IV cites §§1–11 throughout (among them §1(a),
  (c), §2(a)–(c), §3(c)–(d), §4(b)–(d), §5(e), §6(a), (c), §7(b)–(c), §8(a)–(b), §9(c), §10(b),
  §11(a)–(e)); Part V cites §4(c), §11, §11(e); SmallSectionsOnAmbientAbelianVarietiesPartIII cites
  §10(a), §11(e). No filed id may move.
  - Use the filed § number as the minor id, as the suppliers' triages do (EllipticCurveEnvironments
    C1, LocalDifferentsThroughEmbeddings C1): Layer 2 is 2.1–2.10 and Layer 3 is 3.11. Clause
    letters stay as filed. The Conventions say once that "§n(x)" is clause (x) of the section whose
    minor id is n.
  - New clauses take suffixed ids: 2.1d (G2), 2.10a (G1).
  - Filed §12 is a closing subsection, "Relation to the manuscript", not a `### k.n` target.
  - Cite the suppliers by the ids their designs adopt. Where a supplier design keeps the filed
    number as the minor id, "EllipticCurveEnvironmentsPartII §15(d)" stays readable as is.
- **C2, citations of the sources.**
  - M2 is OAI26TSF. Cite it by printed number and page, checked against the PDF (report): §2.2
    and Definition 2.7 (p. 20); Definitions 2.9–2.10 and the bound stated after Definition 2.10
    (p. 22); §2.4 and Lemma 2.13 (p. 28); §2.6 (p. 33) and Lemma 2.16 (p. 34). The filing quotes
    "Spanning by sections of small height" as the name of Lemma 2.16, which is right; §2.6 has
    another title. M2 is a comparison only (filed §12 and the Remarks of §§4, 9, 10), never a route
    input.
  - The formal library is OAI26lib. Cite it by path and declaration name, never by line. The filed
    "File.lean:a–b" ranges become names. Every name on a filed Source line was found at commit
    25d68c0 (report), for instance Section/Height.lean `SplitS.sum_height_le` and
    `SplitS.sum_height_le_arch`, Section/Small.lean `SmallS`, `SmallSpan` and
    `smallSpan_of_split_field`, Section/Discriminant.lean `orbit_discr_eval` and `section_discr`.
    The filed "PL/Complete.lean:84" is the instance `placeAPI`, and ":62–80" its field `approx`.
- **C3, statuses.**
  - Keep the filed status words: every theorem of §§1–11 restates a declaration proved in the
    collection's Lean development, and its written route is T1.
  - §9(c), §10(b) and the Lean's route of §11(b) pass through the instance of the class of place
    data (LocalDifferentsThroughEmbeddings §8(b)), whose proof the filing does not state. That
    roadmap's triage makes the instance a theorem (its G1, new 3.8(g)), with a route for each of the
    nine fields. Cite that theorem, and write the statuses as T1. Keep, as a remark, that of the
    class the routes use only the approximation field, through Part II §2(b). If
    LocalDifferentsThroughEmbeddings' design does not state 3.8(g), fall back to the filed wording
    "T1 given the instance".
  - §11(b) is T1 without the instance, by Part II §3(b) through GlobalFields §4.2 (as filed).
  - The additions A1, A2 are not route inputs (filed: "the route does not use the additions"). §4
    names them in a Compare line, not on its Needs line.
- **C4, direction of supply.**
  - Suppliers, all earlier in the order: EllipticCurveTorsorPoints and its Part II;
    EllipticCurveEnvironments I–III; LocalDifferentsThroughEmbeddings (Part I only; this part uses
    no law of local differents); PressureLawsAndTaggedPackets (Part I, open PR #7656); and on main
    HeightsRationalPointsAndObstructions, EllipticFunctionsLiouvilleTheory, EllipticCurves,
    CanonicalModelsAndGonality (through EllipticCurveEnvironmentsPartII §5). BelyiMaps §11.4 is a
    remark only.
  - No Needs line names a consumer. Parts I and II name this part only in the list of headlines.
- **C5, names.** Record each homonym once, at first use:
  - σ: the theta function of EllipticCurveEnvironments, the section σ_E (0 at 0, 1 elsewhere), and
    σ ∈ Arch K in the traces of §8(c);
  - "trace": tr_x f of §8(c), not the field trace or the Frobenius trace of
    EllipticCurveEnvironments §11(b);
  - "split section" (§2(b)), not a split field or a split torus; "split field" in the title of §9
    means a field containing G_m and the zero of the twist;
  - "small section" (§9(a)), not M2's small sections of Lemma 2.16, which are vectors of small log
    house in a lattice;
  - "pencil": the pencil trick of EllipticCurveEnvironmentsPartII §5, not a Lefschetz pencil;
  - fee (the canonical value), and the canonical metric of M2 Definition 2.9 and
    HeightsRationalPointsAndObstructions §0.23, which it is for [m]*O(d·(0)) (G2 and A1 compare).
- **C6, the acceptance test.**
  - Suggested.lean states, with `sorry`: the headlines 2.4(c) and (d), 2.9(c), 2.10(b); the general
    forms 2.10a(i)–(iii) (G1); the comparison 2.1d (G2); and a sample of 2.1(c) (the fee laws) and
    2.2(c) (prescribed zeros).
  - None of the upstream objects is in Mathlib or Tau Ceti. The file restates, as simple
    definitions and structures with their laws as fields and no sorry'd data: a metrized theta model
    with δ_w, N_w and the slack, worlds with their absolute values and loss, field-finite functions,
    asum and winf, green and height, twists with the twisted action, covariance, rdLog and
    adelicCost. It follows the Suggested.lean files of the suppliers' designs where they exist, so
    that the definitions agree.
  - The statements of 2.9(c) and 2.10(b) take no class argument: the collection's declarations
    take none (the instance is global). 2.10(b) keeps the filed instance argument that
    T.field(K, X) is a number field.
  - Add Checks the filing lacks, for instance:
    - Sects(1, 1) = ℂ·σ_E (one weight, 0);
    - f = x_E − c·σ_E² with c ∈ ℚ: its zeros are the ±R with x(R) = c, and 2.4(c) bounds
      2·height(R) by the adelic sum of log max(1, |c|_w) plus the slack terms; the design states
      the exact constant;
    - 2.10(b) with the trivial twist and X = 0 (orbit one point, field K).

### General statements (binding)

- **G1. The orbit lemma for any action (new 2.10a, T1).** Let K ⊆ ℂ be a number field and α a
  set with an action of fixer K, the group of automorphisms of ℂ fixing K pointwise. (An action of
  fixer F with F ⊆ K, as in the ambient-abelian-variety files, restricts to one.) Let x ∈ α be
  defined over some number field: some number field L ⊇ K has g·x = x for every g fixing L. Put
  O = {g·x : g ∈ fixer K} and let M ⊆ ℂ be the fixed field of {g ∈ fixer K : g·x = x}.
  - (i) O is finite, M is a number field containing K, and [M : ℚ] = #O·[K : ℚ]. (The route of
    Part I §7(b)–(c), through LocalDifferentsThroughEmbeddings §2(c)–(d).)
  - (ii) Let S be a set of functions α → ℂ whose restrictions to O span ℂ^O, with f(g·x) = g(f(x))
    for f ∈ S and g ∈ fixer K, and let U ⊆ K span K over ℚ. Then the f(x)·u (f ∈ S, u ∈ U) lie in
    M and span M over ℚ.
  - (iii) If moreover B is a field-finite function on worlds with |f(x)|_w ≤ exp B(w) for every
    f ∈ S and every world w, then rdLog M ≤ 2(asum B + adelicCost K + 1 + log[M : ℚ]). Route:
    (ii) with U the integers of Part II §2(b), then Part II §4(b).
  - Instances: filed §10(a) is (ii) for α = T² with the twisted action, M = T.field(K, X) and O the
    twisted orbit (Part I §7). Filed §10(b) is (iii) for the functions P ↦ (fg)(φ(P)) with 2B in
    place of B. SmallSectionsOnAmbientAbelianVarietiesPartIII §8(a)–(b) is (ii)–(iii) for the
    restricted action.
  - Sources: OAI26lib ShaAV/Seed/Ram/Orbit.lean, `SAV.Action.orbit_span` and
    `SAV.Action.orbit_discr_eval` (the general form), against Section/Relative.lean `orbit_span`
    and Section/Discriminant.lean `orbit_discr_eval` (the elliptic form).
  - Coordination: if Part I's design states §7 for a general action, (i) cites it instead. The
    report records a note for the SmallSections triage: its conventions (iv) and §8 should cite
    2.10a rather than restate it.
- **G2. Sections of level 1 are the Riemann–Roch spaces (new 2.1d, T1).** Let E come from
  y² = x³ + ax + b and d ∈ ℕ. A function f : T² → ℂ lies in Sects(1, d) iff there are coefficients
  c_i, for the weights i of d, with f(P) = Σ_i c_i·x(P)^(a(i))·y(P)^(b(i)) for every P ≠ 0 and
  f(0) as EllipticCurveEnvironmentsPartII §6(a) gives it. Through the identification of T² with the
  complex points of the Weierstrass curve (EllipticCurveEnvironments, new 3.9e of its triage), the
  restrictions to T² ∖ 0 are the evaluations of the Riemann–Roch space L(d·O) over ℂ.
  - Route: raise f = f([u])·σ(u)^d off the lattice and the Weierstrass basis of S(d, 0)
    (EllipticCurveEnvironmentsPartII §6(a)–(b)); then Tau Ceti
    `WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff`
    (L(n·O) is spanned by the x^i with 2i ≤ n and the x^j·y with 2j + 3 ≤ n) and
    `WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity`.
  - With it, fee_w f(P) = |f(P)|_w·δ_w(P)^d for P ≠ 0 is the canonical metric of O(d·(0)) once
    −log δ_w is identified with the Néron function of (0). That identification is Part I's object
    (green and height). If Part I's design states it, §4 gets a Compare line to A1(i)–(iii) through
    it. This triage does not ask Part I for it.
  - It is the bridge from the collection's theta normalisation to the library's function fields.
    The filed §1 stays as filed.

## Final targets

All as filed (whole statements in `filed.md`) at the declarations of OAI26lib named in C2, with
the ids of C1.

**Layer 2 (filed §§1–10).**

- **2.1** Sections as functions on points: (a) Sects(m, d), raise a linear bijection onto
  S(m²d, 0), dim = m²d when m²d > 0; (b) products, powers and pull-back by n; (c) fee_w f(P) =
  |f(P)|_w·green_w(mP)^d = |raise f(x)|_w / W_w(m²d, 0, x) and its laws. **2.1d** (G2). T1.
- **2.2** Factorisation and prescribed zeros: (a) fee_w f = c_w·∏ δ_w(· − R_i), finitely many zeros;
  (b) split sections, uniqueness and proportionality; (c) for every family of m²d points summing to
  0, a nonzero section vanishing exactly there, normalised at a further point. T1.
- **2.3** Elementary sections σ_E, x_E, even degrees at good primes, paired translation. T1.
- **2.4** For f split with zeros R_1, …, R_(m²d) and covariant over alg: (a) balance, fee_w f(P) =
  exp(C_w)·∏ δ_w(P − R_i) with asum C = Σ height(R_i); (b) the distribution relation
  δ_w(kP) = exp(D_w)·∏_(t∈G_k) δ_w(P − t) with asum D = 0; **(c) headline:** if B is field-finite
  and fee_w f(P) ≤ exp(B_w) for every w and P, then Σ_i height(R_i) ≤ asum B; (d) the form with
  fee ≤ 1 at finite worlds and ≤ e^H at archimedean ones, for f covariant over a number field:
  Σ_i height(R_i) ≤ H. T1. (`SplitS.balance`, `delta_distribution`, `SplitS.sum_height_le`,
  `SplitS.sum_height_le_arch`.)
- **2.5** Eigen-sections eig_t (t ∈ G_m): zeros, translation character χ_m, transport, basis of
  Sects(m, 1), fee; lowered Weierstrass monomials, their covariance over ℚ, span and fee; (f)
  spanning at the cost C = 2 log(a_E·max(2, C_geo)). T1.
- **2.6** Avoidance, the pencil (V·Sects(m, n) spans Sects(m, d + n) for a base-point-free V and
  d < n), evaluation of products (#ι + 3 ≤ 2m²d). T1.
- **2.7** Roots near approximate roots at a finite world: (a) the two δ-inequalities, (b) a zero
  within ρ < ρ(Q − P), (c) splitting near separated approximate roots. T1.
- **2.8** Twisted conjugation, untwisting covariance and the fee under twisted conjugation; traces
  tr_x f over a number field and descent by traces. T1.
- **2.9** Small sections and **(c) headline:** there is C (namely 1 + 2 log a_E + 2 log max(2,
  C_geo)) such that for every twist T killed by m ≥ 1, every number field K with twist_g(0) = 0
  for g fixing K and G_m ⊆ E(K), and every H ≥ log[K : ℚ] + adelicCost K + C + 2 log m,
  SmallSpan(T, m, H) holds. T1 (C3). (`smallSpan_of_split_field`.)
- **2.10** (a) The relative span over the twisted orbit; **(b) headline:** for K a number field, T a
  twist, X algebraic with F = T.field(K, X) a number field, φ: T² → T² injective with φ(X)
  algebraic, S spanning Sects(m, d) with 3 ≤ m²d and #O(K, X) ≤ m²d, f(φ(twist_g X)) =
  g(f(φ(X))) for f ∈ S and g fixing K, and fee_w f(φ(X)) ≤ exp(winf H(w)) for f ∈ S and every w:
  rdLog F ≤ 2(2(H + m²d·height(φ(X))) + adelicCost K + 1 + log[F : ℚ]). T1 (C3).
  (`orbit_span`, `orbit_discr_eval`, `section_discr`.) **2.10a** (G1).

**Layer 3 (filed §11).**

- **3.11** (a) green_e(P) = ‖e(z)‖ for some z ∈ K at a pad over a good prime; (b) Green scaling,
  some z ∈ K ∖ 0 with |z|_w ≤ exp(winf(adelicCost K + n·height(P) + Σ_(p∈S) log p)(w))·
  green_w(P)^n; (c)–(d) grids at a pad over a good prime; (e) PadIso and its laws, and the
  passage to a representative pad. T1.

**Relation to the manuscript** (filed §12), with the locators of C2.

The headlines of the filing are 2.4(c), 2.9(c) and 2.10(b). The general forms added beside them are
2.10a and 2.1d. The general forms of 2.4(a)–(c) are the additions A1 and A2 to
HeightsRationalPointsAndObstructions (Suppliers).

## Suppliers

Earlier in the order of supply (board state in brackets):

- **EllipticCurveTorsorPoints** (Part I, base; #42643, claimed): Notation (points over subfields);
  §2; §3(b)–(e); §4(a)–(b); §5(a); §6(a)–(b); §7(b)–(c). Every cited id exists in its filed text.
- **EllipticCurveTorsorPointsPartII** (#42644, claimed): §1(a); §2(b); §3(b); §4(b); §5(a); §6.
- **EllipticCurveEnvironments** (design #43078): Notation (T², [z], the lift); §1 (grids G_n); §3
  (χ_n); §§5–7 (theta data, ψ_z, lead, S(d, z), §6(b)–(c)); §10 (the theta model and the action);
  §11 (metrized theta models, good primes); its new 3.9e for G2.
- **EllipticCurveEnvironmentsPartII** (#42588): §1(b), (d); §4(c); §5; §6(a)–(b); §7(a)–(b), (d);
  §11(a)–(c); §14(a)–(e); §15(b), (d).
- **EllipticCurveEnvironmentsPartIII** (#42589): §1(d), (e), (g); §2(a), (d); §4(b); §8.
- **LocalDifferentsThroughEmbeddings** (design #43302): §1(d); §2(b)–(d); §3(d); §5; §8 (adelicCost,
  the class and its instance, C3); §§10–12 (worlds, loss, field-finite functions, asum, winf,
  §12(c) the product formula).
- **PressureLawsAndTaggedPackets** (Part I, open PR #7656): rdLog = R_K.
- On main: **HeightsRationalPointsAndObstructions** §§0.23–0.24, 5.17a–b, 5.17g (comparison and the
  additions), §1.18 (through EllipticCurveEnvironmentsPartIII §1); **EllipticCurves** §4.2;
  **EllipticFunctionsLiouvilleTheory** §3.2 (Abel's theorem, for §2(c)); **CanonicalModelsAndGonality**
  §3.7 (through EllipticCurveEnvironmentsPartII §5); **BelyiMaps** §11.4 (remark only);
  **GlobalFields** §4.2 (through Part II §3(b), for §11(b)).
- **Mathlib** (pinned, each found): `NumberField.canonicalEmbedding.latticeBasis` (§8(d));
  `Module.Dual.exists_forall_mem_ne_zero_of_forall_exists` (§6(c)); finite-dimensional linear
  algebra.
- **Tau Ceti** (pinned, each found):
  - `WeierstrassCurve.Affine.mem_riemannRochSpace_natCast_zsmul_ofPoint_infinity_iff` and
    `WeierstrassCurve.Affine.dim_natCast_zsmul_ofPoint_infinity` (G2);
  - `TauCeti.Isogeny.divisorPullback_mulByIntIsogeny_ofPoint`: [n]*(T) is the sum of the points
    of the fibre over T, for the divisor identity [k]*(0) = Σ_(t∈E[k]) (t) in A1(ii);
  - `WeierstrassCurve.Affine.Point.canonicalHeight` with `canonicalHeight_nsmul`,
    `canonicalHeight_eq_zero_of_isOfFinAddOrder`, `canonicalHeight_parallelogram_law`, and
    `WeierstrassCurve.Affine.Point.heightO` (the height of the divisor (O), half of it): the
    global height of A1, with HeightsRationalPointsAndObstructions §0.23's Check that the heights
    of O(O) sum to canonicalHeight/2.

**Additions requested** (searched by object in Mathlib, Tau Ceti, main and the open pull requests;
report). Both go to HeightsRationalPointsAndObstructions, which is on main and earlier in the order.
A package lane writes them. Until then this README cites them as "HeightsRationalPointsAndObstructions
§0.24 (the addition of EllipticCurveTorsorPointsPartIII)" and "§5.17b (the same)". They are
comparisons for §4, not route inputs (C3).

| Addition | Already stated (cite) | Recorded as addition |
| --- | --- | --- |
| A1 (T), translation law of Néron functions on an abelian variety | §0.23: uniqueness of the canonical metric, with tensor, dual and homomorphism pull-back laws, and the cube; §0.24: `pullback` (exact for transported metrics, otherwise summably bounded), `add`, `principal`, `neronFunction` | the translate of a Néron function of D is a Néron function of τ_a*D (translation is not a homomorphism, so §0.23 does not give it) |
| A1(i), translate form of the canonical metric of a section of O(N·(0)) on an elliptic curve | §0.24 sums and principal divisors; `neronTateHeight_eq_sum_neronFunction`; Tau Ceti `canonicalHeight_eq_zero_of_isOfFinAddOrder` | the whole statement with Σ_v n_v c_v = Σ_i ĥ(R_i) |
| A1(ii), distribution relation | the divisor identity: Tau Ceti `TauCeti.Isogeny.divisorPullback_mulByIntIsogeny_ofPoint`; §0.24 `pullback` | the identity of Néron functions with Σ_v n_v d_v = 0 |
| A1(iii), total height of the zeros of a section | nowhere | whole statement |
| A2, height of the divisor of a section bounded by its sup norms | §5.17a: `arithmeticIntersection` with the Cartier recursion along a section (the equality); §5.17b: adelic limits and `cycleProbabilityMeasure`, a positive measure of mass one; §5.17g: `canonicalAdelicMetric` and h(A) = 0; TropicalAndBerkovichArithmetic §6.4: the local height recursion with positive measures at a finite place; open PR #3027 adds §5.17a.1 (change of metric, an equality) | the inequality I(M^d, div s) ≤ I(M^(d+1), X) + deg_M(X)·Σ_v n_v·log sup‖s‖_v; source chambertloirthuillier2009 Théorème 1.4 (the divisor formula) |

I checked the filed routes of A1 and A2 and their ℙ¹ Check (log max(|a|, |b|) ≤ log(|a| + |b|)) and
found no error (report). The normalisation of ĥ in A1 must be that of the divisor (0)
(`heightO`, half of `canonicalHeight`). Then A1(iii) is the case X = E, M = O(N·(0)) of A2, with
deg_M(E) = N and I(M, div s) = N·Σ_i ĥ(R_i), as filed.

## Consumers

- **EllipticCurveTorsorPointsPartIV** (#42646): §§1–11, with the ids of C1, among them the three
  headlines §4(c)–(d), §9(c) and §10(b).
- **EllipticCurveTorsorPointsPartV** (#42647): §4(c), §11, §11(e).
- **SmallSectionsOnAmbientAbelianVarietiesPartIII** (#42741): §10(a) (its Remark) and §11(e)
  (representative transport), on its Notation line. With G1 its §8 becomes an instance of 2.10a,
  and its conventions (iv) of 2.10a(i). This is a note for its triage, not a Needs edge here.
- **EllipticCurveTorsorPoints** and **PartII**: name §4(c), §9(c), §10(b) in the family's list of
  headlines only (prose).

## Sources

Recorded in `packages/EllipticCurveTorsorPointsPartIII/sources.toml`. All are readable legally; no
text is missing and no references request was written.
- **OAI26TSF** (M2). OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - From the authors' repository openai/math at commit 25d68c0, file paper.pdf. Class author-page,
    certified, the same key and file as the rest of the family.
  - Locators of C2. Printed pages equal page positions.
  - For §12 and the Remarks of §§4, 9, 10 (comparison only).
- **OAI26lib**. The formal library in the same repository, commit 25d68c0. Class author-page,
  certified; consulted as text, not built.
  - Keyed by ShaFiniteness/Section/Height.lean. The other 17 restated files, Place/Complete.lean
    and ShaAV/Seed/Ram/Orbit.lean were read through the service.
  - Cited by path and declaration name (C2).
- **chambertloirthuillier2009**. A. Chambert-Loir and A. Thuillier, *Mesures de Mahler et
  équidistribution logarithmique*, Ann. Inst. Fourier 59 (2009) (arXiv math/0612556v2),
  Théorème 1.4 (p. 5), the divisor formula. Open repository, certified; the key the
  HeightsRationalPointsAndObstructions manifest on the board uses. For A2 only.

## Risks

- **R1. The base and Part II are not designed yet.** Both are claimed with no triage file. This part
  cites them by filed ids (Suppliers). If their designs renumber, this design follows their tables.
  If Part I's triage generalises §7 to any action, G1(i) cites it (G1).
- **R2. Suppliers in flight.** EllipticCurveEnvironments I–III, LocalDifferentsThroughEmbeddings and
  PressureLawsAndTaggedPackets are designs, targets or an open pull request. The merge order must
  place them, with Parts I–II, before this roadmap. The statuses of C3 depend on
  LocalDifferentsThroughEmbeddings 3.8(g) being written; otherwise the fallback wording applies.
- **R3. Ownership of the general orbit lemma (G1).** The collection proves it twice, and
  SmallSectionsOnAmbientAbelianVarietiesPartIII restates the general form. If that target's triage
  keeps its own §8, the tree would hold the statement twice. The report records the note for it. The
  direction of supply (it cites this part and Part IV) forces the general form here, not there.
- **R4. The acceptance test is large.** No upstream object of the family exists in a library, so
  Suggested.lean restates a metrized theta model, worlds and asum, green and height, twists and
  covariance as simple definitions (C6). It needs nothing above the library, but the design should
  copy the suppliers' Suggested.lean definitions where they exist so that they agree, and keep the
  file to the headlines.
- **R5. The additions.** A1 and A2 are written into HeightsRationalPointsAndObstructions by a package
  lane. A2 over a general integral projective variety with a semipositive adelic metric is the
  costlier statement; if the lane narrows it, A1(iii) still has the direct route by the
  distribution relation, as filed. Nothing in this roadmap waits for them.
- **R6. Machine-written sources.** The manuscript and the Lean are machine-written and unrefereed.
  The Lean was read as text and not built. Every T1 route of the filing is written from the
  suppliers; the triage recomputed the inequalities of the headlines 2.4(c), 2.9(c) and 2.10(b) and
  of §§1(c), 2(a), 4(a)–(b), 5(d), 7(a) (report). The README keeps "proved in the collection's Lean
  development" and adds no status the reading does not support.
- **R7. Normalisations.** height here is −asum log green (Part I). Its comparison with Tau Ceti's
  canonical height (a factor 2 between canonicalHeight and the height of (O)) belongs to Part I. A
  wrong factor there would not change any statement of this part, which uses height only through
  Part I's laws, but it would break the Compare lines to A1.
