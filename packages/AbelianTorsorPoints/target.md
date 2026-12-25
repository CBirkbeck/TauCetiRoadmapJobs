Verdict: design
Name: AbelianTorsorPoints
Base: none
Owner: none

## Scope

AbelianTorsorPoints is Part I of a family of six parts filed together. The family's headlines are the
approximation theorem for points on twists with two prescribed reductions (Part V §15) and one field
and one arena for all switches (Part VI §19(b)). This brief binds the design of Part I to the
conventions C1–C9 and the general statements G1–G2 below. The report
(`packages/AbelianTorsorPoints/reports/TARGET-AbelianTorsorPoints.md`) has the searches.

| Part | Roadmap | Board issue | State on the board |
| --- | --- | --- | --- |
| I | AbelianTorsorPoints | #45385 | this triage |
| II | AbelianTorsorPointsPartII | #45386 | target, available; no triage file |
| III | AbelianTorsorPointsPartIII | #45387 | target, available; no triage file |
| IV | AbelianTorsorPointsPartIV | #45388 | target, available; no triage file |
| V | AbelianTorsorPointsPartV | #45389 | target, available; no triage file |
| VI | AbelianTorsorPointsPartVI | #45390 | target, available; no triage file |

**What this part owns.** Two layers and a closing comparison. It restates the collection's Lean
development, lean/OAI/NumberTheory/ShaAV, folder Taylor (OAI26lib), and keeps the filed section
numbers (C1).
- **Layer 1, graded algebra (§§1–2).** It covers:
  - §1: a preorder "M ≼ N up to a unit" on submodules of a commutative algebra, its rules, and the
    transport lemma for a family closed under a pair rule (V_a^n ≼ V_c^(n+2));
  - §2: homogeneous interpolation over a commutative ring at finitely many points of algebras that
    span in high degree and are separated by forms, with one further test point.
- **Layer 2, packets at a good pad (§§3–8).** It covers:
  - §3: the predicate Fits and the packet class PacketKit, field by field;
  - §4: the ring O_ε, frames, the class Good(X, ε), the integral series, truncations and spans at
    a frame;
  - §5: good pads from a disc of radius 1, and at almost all primes;
  - §6: the origin fills its truncated ring in degree m + J, and linear separators at chordal
    distance 1;
  - §7: the pair identity, and spanning at every frame in degree m + J + 2;
  - §8: the instance of PacketKit (**headline**).
- **The closing comparison** with the manuscript M2 (OAI26TSF): the packet paragraph of filed §17.

**Why `design` and not `part-ii`.**
- It continues no roadmap. AmbientAbelianVarieties I–IV, ArcsAndDiscsOnAmbientAbelianVarieties I–III,
  SmallSectionsOnAmbientAbelianVarieties I–II and LocalDifferentsThroughEmbeddings supply its
  objects: arcs, truncated rings, metric laws, discs, Hilbert data and pads.
- It builds a new subject on them: integral interpolation of weighted jets at several points
  pairwise at chordal distance 1 at one pad. None of the suppliers goes in that direction.
- It is the base of the family: Parts II–VI are filed as AbelianTorsorPointsPartII–VI.

**Not planned here: the quantitative Bertini layer (filed §§9–16) and its comparison (the second
paragraph of filed §17).** This is a change to the filed scope. It follows from the principle that
what another roadmap plans is imported, never planned again (C3).
- Filed §16(b) is the instance of the class BertiniTheory. The class and its instance are owned by
  SmallSectionsOnAmbientAbelianVarieties (board design #43379, triaged; its target file is
  `packages/SmallSectionsOnAmbientAbelianVarieties/target.md`).
  - Its 4.12(a) is the class.
  - Its 4.12(b) is the instance, T1 through 4.12(c), G3 and G4.
  - The Lean has one instance: Polar/Proof.lean `instBertiniTheory`, with the one class argument
    SmoothKit. Both filings name this one declaration.
- Filed §15, avoidance on a residue grid, is the step of SmallSections 4.12(c): pass to the residue
  field of v and use Mathlib `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset`.
- Filed §16(a) is the case k = ℂ, r = g of SmallSections G4, the quantitative Bertini theorem (the
  former (A4) there), for X an ambient abelian variety, with an explicit exponent. The filing says
  this itself ("Relation to the classical statement").
- Filed §§9–14 and the addition (A1) are used only by the Lean's route to §16. That route is a second
  proof of a theorem that SmallSections plans. Planning it here would make this roadmap a second
  owner of the quantitative Bertini theorem and of the instance.
- The whole target is not narrower than the SmallSections design, since the packets are not there.
  So it is not merged into that design. Only the overlapping layer leaves.
- The worker should pass filed §§9–16, with (A1), to the design of SmallSectionsOnAmbientAbelianVarieties
  as a note. They are an alternative route for G4's existence step over ℂ and for 4.12(b):
  - first-order motion along derivations of ℂ, in place of generic smoothness of the incidence
    variety (GenericDoublePointInterpolation §2.0);
  - the explicit exponent C = n·(c + n + max(B, 1) + 3) + n + 1.

  Whether to use them is that design's choice. The report records the library search for (A1).

**Not merged.** I compared the target, by object, with every open target and design on the board,
with main and the open roadmap pull requests (index of 2026-12-25), and with the pinned Mathlib and
Tau Ceti. Details are in the report.
- *SmallSectionsOnAmbientAbelianVarieties* (Part I, #43379) overlaps only in the Bertini layer,
  handled above. Its §8 (NNData, JetSurj, GoodJet, NNTheory) and §3 are cited (Suppliers).
- *SmallSectionsOnAmbientAbelianVarietiesPartII* (#43398) plans "weighted packets with certificates"
  (its 3.10, NN/Packet.lean). That is surjectivity of jets at the origin, the source of JetSurj and
  GoodJet. This part takes GoodJet as a hypothesis and transports jets from the origin to every
  frame by the addition law. These are different statements, and this part consumes theirs.
- *SmallSectionsOnAmbientAbelianVarietiesPartIII* (#43397) and *PartIV* (#45363, claimed) state
  ramification tools, sections of small height, fees, rounding and interpolation determinants at
  torsion rows. They have no jets at separated marks and no packet class.
- *AmbientAbelianVarieties* I–IV, *ArcsAndDiscsOnAmbientAbelianVarieties* I–III and
  *LocalDifferentsThroughEmbeddings* own every object under "Owned elsewhere" in the filing. This
  part defines none of them again. *AmbientAbelianVarietiesPartV* (#45362, claimed) states twists,
  descent and Mordell–Weil, and has no packets.
- *AbelianTorsorPointsPartII–VI* are the later parts and consumers (Consumers).
- *EllipticCurveTorsorPoints* I–V and *EllipticCurveEnvironments* I–III work with theta sections
  on elliptic curves. *TorsorPointsAndPairingIncrementsForTateShafarevichClasses* is the top of the
  same argument. Neither plans the objects here.
- On main, jets are prescribed at finitely many points of ℂ (ArithmeticInterpolationDeterminants),
  L² sections with prescribed jets (BallQuotientsAndComplexHyperbolicLattices §9.1) and meromorphic
  sections with prescribed jets (FunctionFieldArithmetic). They are archimedean or analytic
  statements, with no integrality at a pad and no forms on an abelian variety. No section of main
  or of an open pull request names PacketKit, BertiniTheory, the balancing relation or homogeneous
  interpolation with separators.

### Conventions (binding on the design)

- **C1, section ids.** Minor id = filed § number, as the family does:
  - Layer 1 is 1.1–1.2. Layer 2 is 2.3–2.8.
  - The closing comparison becomes section 9 (a closing section, or 2.9). No consumer cites filed
    §17. The ids 9–16 of the filing are not used.
  - Clause letters, and the fields (1)–(2) of §3(b) and (1)–(3) of §4(c), stay as filed. The
    Conventions say once that "§n(x)" is clause (x) of the section whose minor id is n, with a table
    from every filed §k(x) to its place.
  - New items take suffixed ids or G-numbers (G1 = 2.8b, G2 = 2.8c, or G-numbered).
  - Consumers cite §3(b) and §8 (Parts II, IV, V). The ids 3 and 8 must not move.
- **C2, locators.**
  - OAI26lib is cited by file path under lean/OAI/NumberTheory/ShaAV and by declaration name, never
    by line. Every filed line locator of §§1–8 was checked: each lands on the declaration it names
    (report).
  - M2 (OAI26TSF) is cited by printed number and page only. Printed pages equal page positions (the
    running heads were checked). The filed "l." numbers are lines of the manuscript's source text
    and are not used. Final targets, 9, lists the pages.
- **C3, one owner for the Bertini statement.**
  - BertiniTheory, its instance, the residue-grid step and the quantitative Bertini theorem belong to
    SmallSectionsOnAmbientAbelianVarieties 4.12(a)–(c) and G4.
  - This roadmap states none of them, and it does not state the filed §§9–16 or the addition (A1).
  - The README says, in its scope, that the family's Part I has no Bertini layer, and why. Consumers
    cite the instance as SmallSectionsOnAmbientAbelianVarieties 4.12(b) (Polar/Proof.lean
    `instBertiniTheory`), not as "Part I §16(b)".
  - The family's opening scope paragraph, which each part repeats, should say "Part I, packets of
    truncated power series at a good prime, with the instance of the packet class". The later parts'
    triages are told the same (Consumers).
- **C4, statuses.**
  - Definitions: 1.1(a) (the relation), 1.2(a), 2.3(a)–(b), 2.4(b)–(c), and the objects σ_j(a),
    c_j(a, n), V(a, n) of 2.4(d).
  - T1 is every other lettered statement.
  - 2.8 is T1 given its class arguments NNData and MetricKit. Both are closed by terms owned
    elsewhere (C5).
  - The filed status T2 is unused in this part.
- **C5, class arguments and their closures (cited, never restated).**
  - NNData and NNTheory are SmallSectionsOnAmbientAbelianVarieties §8(a), (d). Their instances
    take the one class argument SmoothKit (SmallSectionsOnAmbientAbelianVarietiesPartII §15(b)).
  - MetricKit is AmbientAbelianVarietiesPartIII §6(c); its term is §6(e) there.
  - SmoothKit is AmbientAbelianVarietiesPartIV §3(d); its instance is
    ArcsAndDiscsOnAmbientAbelianVarietiesPartII §19.
  - DiscKit is AmbientAbelianVarietiesPartIV §4(d); its instance is
    ArcsAndDiscsOnAmbientAbelianVarietiesPartIII §14(c).
  - Use in this part: §5(b) uses NNData, NNTheory and DiscKit. §§6(a), 7 and 8 use NNData and
    MetricKit. Good(X, ε) is a hypothesis at one pad, supplied by §5(a) or §5(b).
  - NNData carries data (e, param, J = jetSlack). This part builds no term of it.
- **C6, one carrier for each object.**
  - O_ε is the preimage under the pad of the integers of ℂ_q. The Lean has it as the comap of the
    integers of ℂ_q along the pad (Frame.lean `ball`). The tree's pads take values in Mathlib's
    `PadicComplex` (LocalDifferentsThroughEmbeddings §3 = 2.3, whose triage builds on it). So the
    design takes O_ε as `ValuationSubring.comap` of Mathlib `PadicComplexInt` along the pad, not as
    a new subring.
  - The truncated rings T_n(R), cut, coefficients, monomials and units are those of
    ArcsAndDiscsOnAmbientAbelianVarieties §§10–15.
  - Formal arcs, lift, aff_i, the group of arcs and the addition polynomials are those of
    AmbientAbelianVarietiesPartIV §2 and ArcsAndDiscsOnAmbientAbelianVarietiesPartII §§2, 5, 6, 8.
  - Products and powers of submodules are Mathlib's `Submodule` multiplication on an algebra.
- **C7, arithmetic and universes.**
  - "#M ∸ 1" is truncated subtraction on ℕ, as in the Lean (`Fintype.card M - 1`).
  - The Lean quantifies the finite set of marks M in `Type`. The design states PacketKit
    universe-polymorphically, with the Lean's form as the lowest-universe instance, or keeps `Type`
    and says so.
- **C8, generality.**
  - Layer 1 keeps the filed generality: commutative semirings for §1, commutative rings for §2.
  - 1.2(b) is the algebra form of Mathlib `Ideal.span_pow_eq_map_homogeneousSubmodule`, which is the
    case A = R. The design states it for an R-algebra A and notes it as a candidate for Mathlib.
  - G1 and G2 are final targets beside the filed headline.
  - Everything stays over ℂ with pads, as the family does. No consumer needs another base.
- **C9, comparison only.** M2 is a comparison (section 9), never a route input. The Lean files are
  consulted as text for definitions and routes. Nothing was built.

## Final targets

Statuses follow C4. Locators are into OAI26lib by file under lean/OAI/NumberTheory/ShaAV and by
declaration (C2). The notation is the filing's: X an ambient abelian variety with coordinates ι,
g = g(X); under NNData, e = e(X), J the jet slack, wt the weights (1 at the last index, e elsewhere),
arc_0 = arc_(param X)(0); ε a pad at a prime q, with |·|_ε, size, peaks and chord at its finite world.

**Layer 1: graded algebra** (Taylor/{Balancing, Interpolation}).
- **1.1, balancing.** Let A be a commutative R-algebra (commutative semirings), with submodules M, N.
  - (a) M ≼ N when some unit u of A has uM ⊆ N. It is implied by ⊆, it is reflexive and
    transitive, it is compatible with products and powers, and it carries M = A to N = A. If
    u·f_i·g_j ∈ M for a unit u and all i, j, then span(f)·span(g) ≼ M.
  - (b) Transport. Let (V_a)_(a∈K) be submodules containing 1 such that every pair a, c has some b
    with V_a·V_b ≼ V_c². Then V_a^n ≼ V_c^(n+2) for all a, c and n.

  The route is the filed dyadic induction. (`Below` and its rules `of_le`, `refl`, `trans`, `mul`,
  `pow`, `eq_top`, `span_pair`; the step `dyadic`, private; `transport`; namespace SAV.Packet.)
- **1.2, homogeneous interpolation with separators.** R, A, B are commutative rings, A and B are
  R-algebras, and σ is a set of variables.
  - (a) Spans_R(v, k): every element of A is the value at v of a form of each degree d ≥ k.
    Sep_R(v, w, k): some form of degree k is a unit at v and vanishes at w.
  - (b) x lies in the d-th power of the R-span of the entries of v iff x = f(v) for a form f of
    degree d (C8).
  - (c) For a family of points whose spans satisfy 1.1(b): if V_a^k = A for one a, then
    Spans_R(v_c, k + 2) for every c.
  - (d) Interpolation. Let M be finite, with Spans_R(v_i, k) for all i, Sep_R(v_i, v_j, s) for
    i ≠ j, and k + (#M ∸ 1)·s ≤ d. Then every family (x_i) is the family of values f(v_i) of one
    form f of degree d.
  - (e) The same with one more point w ∈ B^σ: assume Sep_R(v_i, w, t) for all i,
    k + (#M ∸ 1)·s + t ≤ d, and that y is the value at w of some form of degree d. Then f can also be
    chosen with f(w) = y.

  The route is the filed claim for an ideal 𝔍. Check: two coordinate points show that the bound of
  (d) is attained. (`Spans`, `Sep`, `mem_span_power`, `spans_of_transport`, `sep_prod` and
  `interpolate_ideal` (private), `interpolate`, `interpolate_test`.)

**Layer 2: packets at a good pad** (Taylor/{PacketKit, Frame, Good, Origin, Pair, PacketProof}).
- **2.3, the packet class** (definitions).
  - (a) Fits(f, z, i, R, y): for every exponent d of weight ≤ R, the coefficient of T^d in
    f(aff_i(lift z + arc_0)) equals that of y.
  - (b) PacketKit, over NNData, has two fields. The common data are:
    - X Standard and Algebraic;
    - a pad ε at q with slack_X(fin ε) = 1, Disc(param X, fin ε, 1) and GoodJet(X, q);
    - a finite set M, points z_a with a peak at i_a and pairwise chord_ε ≥ 1;
    - m, L ∈ ℕ, and series y_a with |coefficients|_ε ≤ 1.

    The fields are:
    - (1) if m + J + 2 + (#M ∸ 1)(m·e + 1) ≤ L, some form f of degree L with |coefficients|_ε ≤ 1
      has Fits(f, z_a, i_a, m·e, y_a) for all a;
    - (2) moreover, take a point t with a peak at j and chord_ε(z_a, t) ≥ 1, and a series v with
      |coefficients|_ε ≤ 1. If the bound in (1) holds with e + 1 added, f can also be chosen with
      Fits(f, t, j, e, v).

  (`SAV.Packet.Fits`; `SAV.PacketKit`, fields `interpolate`, `mix`.)
- **2.4, frames and good pads.**
  - (a) O_ε (C6) is a subring. An element with |x|_ε ≥ 1 is a unit of O_ε. Series and polynomials
    with integral coefficients descend uniquely to O_ε, keeping homogeneity, and evaluation commutes.
  - (b) A frame (z, i) has a peak at i. Every point is the centre of a frame. val_j = z_j/z_i ∈ O_ε.
    arc(a) = lift z + arc_0.
  - (c) Good(X, ε): slack 1, GoodJet(X, q), and integrality of every coefficient of every
    aff_i(arc a)_j.
  - (d) Under Good: σ_j(a), c_j(a, n) = cut σ_j(a) ∈ T_n(O_ε), and the span V(a, n) ∋ 1. An integral
    form whose value at c(a, n) is cut(y) fits y at (z, i) through weight n.

  (`ball`, `ball_unit`, `pull`, `map_pull`, `map_injective`, `lift_poly`, `coeff_poly`,
  `map_aeval`; `Frame`, `exists_frame`, `Frame.val`, `Frame.arc`; `Good`; `Frame.series`,
  `Frame.coords`, `Frame.span`, `Frame.one_mem_span`, `Frame.fits`.)
- **2.5, good pads.** Under NNData, with X Standard and Algebraic:
  - (a) slack 1, a disc of radius 1 for param X, and GoodJet(X, q) give Good(X, ε), through the
    translated Gauss bound and Cauchy's estimate;
  - (b) under NNTheory and DiscKit, for all but finitely many q, Good(X, ε) holds at every pad at q.

  (Good.lean: `good_of_disc`, `eventually_good`.)
- **2.6, the origin and separators.** Under NNData and Good(X, ε):
  - (a) under MetricKit, with X Standard and Algebraic, and n ≤ m·e: o = (0, lead 0) is a frame and
    V(o, n)^(m+J) = T_n(O_ε);
  - (b) frames a, b with chord_ε ≥ 1 satisfy Sep_(O_ε)(c(a, n), c(b, t), t + 1), by the power of
    one linear form.

  (Origin.lean: `monomial_mem` (private), `Frame.exists_span_top`, `Frame.sep`.)
- **2.7, the pair identity and spanning.** Under NNData, MetricKit and Good(X, ε), with X Standard
  and Algebraic:
  - (a) for frames with z_a = z_c + z_s and z_b = z_c − z_s: V(a, n)·V(b, n) ≼ V(c, n)², through
    the addition polynomials and metric law (7) at slack 1;
  - (b) for every frame z and n ≤ m·e: Spans_(O_ε)(c(z, n), m + J + 2).

  (Pair.lean: `pair` (private), with its steps; `Frame.spans`.)
- **2.8, the instance of the packet class (headline).** Under NNData and MetricKit, PacketKit holds.
  The instance has exactly these two class arguments, which are closed by terms (C5). T1 by
  1.2(d)–(e), 2.4(d), 2.5(a), 2.6(b) and 2.7(b), with the filed degree bookkeeping
  (k = m + J + 2, s = m·e + 1; J + 3 ≤ L for the test point). (PacketProof.lean:
  `SAV.Packet.packetKit`.)
- **9, the closing comparison** (filed §17, first paragraph; OAI26TSF by printed number and page).
  - §2.7 (p. 35): jets through order m at the marks and first jets at a third point, by monomials in
    affine parameters times powers of linear forms, for l ≥ 2(m + 1) + 2.
  - Definition 2.15 (p. 34): orders without weights.
  - The integral addition laws in the proof of Lemma 2.16 (p. 34), and the translated formal disc in
    the proof of Lemma 2.13 (p. 31).
  - Definition 24.1 "Taylor packet" (p. 536) and Lemma 24.3 (p. 537): surjectivity on a torsion
    grid by cohomology. This is the nearest numbered statement and not a counterpart.

  No numbered statement of M2 is proved here. The Bertini paragraph of filed §17 goes with the note
  of C3.

**General forms (final targets beside the filed headline; C8).**
- **G1, packets at every good pad.** Under NNData and MetricKit, let X be Standard and Algebraic and
  ε any pad with Good(X, ε). Then fields (1) and (2) of 2.3(b) hold for all data there, with the
  same degree bounds. The disc hypothesis is replaced by Good, which it implies (2.5(a)).
  - The route is that of 2.8 without its first step. Good(X, ε) is the hypothesis that the route
    actually uses.
  - The filed headline is G1 composed with 2.5(a).
- **G2, packets at almost all primes.** Under NNData, NNTheory, DiscKit and MetricKit, all closed
  by terms, let X be Standard and Algebraic. There is a finite set S of primes such that for every
  q ∉ S and every pad ε at q, fields (1) and (2) hold with no hypothesis at ε besides the peak and
  chord conditions on the marks.
  - The route is 2.5(b) and G1.
  - This is the form that a consumer choosing a prime outside a finite set applies.

## Suppliers

All are on the board as designs or targets and none is on main yet. They are cited by the ids their
triages fix: the family keeps the filed § numbers as minor ids. The merge order must place every one
of them before this roadmap.
- **AmbientAbelianVarieties** (#43359): projective sets, coordinates, lead, forms (Notation, §1);
  ambient abelian varieties, Algebraic (§6).
- **AmbientAbelianVarietiesPartII** (#43358): §4(b), the law data π and A_(i,j), and Standard.
- **AmbientAbelianVarietiesPartIII** (#43370): slacks (§1(a)); size, peaks, wedge and chord, with
  chord ≤ 1 at a finite world (§3(b)); affine coordinates and the wedge identity (§4(a)); MetricLaws,
  with laws (3), (7), (10) of §6(a), slack_X and weight_w (§6(a)–(b), (d)); MetricKit (§6(c)) and
  its term (§6(e)).
- **AmbientAbelianVarietiesPartIV** (#43368): Gauss_w (§1); augmented algebras, lift, aff_i and
  formal arcs (§2, with §2(b)); parameters, arc_p and SmoothKit (§3, §3(d)); Disc, discSlack and
  DiscKit (§4, §4(d)).
- **ArcsAndDiscsOnAmbientAbelianVarieties** (#43380): Cauchy's estimate (§4(c)); truncated rings,
  coefficients, monomials, units and nilpotence, change of coefficients, and indices
  (§§10(b), 12(b), 13(a), (c), 14(b), 15(a)).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartII** (#43381): rules for augmented points (§§1, 2(b));
  pairs p ⊗ q (§5(b)); the group of arcs and lift (§6); π(p, q) and the addition polynomials on arcs
  (§8(a), (c)); the instance of SmoothKit (§19); the translated Gauss bound (§21(b)).
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartIII** (#43382): the instance of DiscKit (§14(c)).
- **SmallSectionsOnAmbientAbelianVarieties** (#43379): NNData, JetSurj, GoodJet and NNTheory
  (§8(a)–(d)): §6(a) uses (b)–(c) with n = m, and §5(b) uses fields (3) and (5) of (d). The instance of
  BertiniTheory (4.12(b)) is cited by the later parts, not by this one (C3).
- **SmallSectionsOnAmbientAbelianVarietiesPartII** (#43398): the instances of NNData and NNTheory
  (§15(b)).
- **LocalDifferentsThroughEmbeddings** (#43302): pads (Notation, §3); worlds, |·|_w and loss_w
  (§10).

**Library declarations cited (checked at the pins).**
- Mathlib `MvPolynomial.homogeneousSubmodule_one_eq_span_X`, `MvPolynomial.homogeneousSubmodule_one_pow`
  and `Submodule.map_pow`, for 1.2(b).
- Mathlib `Ideal.span_pow_eq_map_homogeneousSubmodule` and `Ideal.mem_span_pow_iff_exists_isHomogeneous`:
  the case A = R of 1.2(b) (RingTheory/MvPolynomial/Homogeneous.lean).
- Mathlib `PadicComplexInt` and `ValuationSubring.comap`, for O_ε (C6).
- Mathlib `Submodule` products and powers in an algebra, for 1.1.

**Additions.** The filing asks no supplier for an addition in §§1–8. Its one addition, (A1) to
DiophantineApproximationAndTranscendence §5.4 (derivations with prescribed values on a separating
transcendence basis of any cardinality), serves only filed §10. It leaves with the Bertini layer
(C3). The report records what the libraries have of it.

## Consumers

- **AbelianTorsorPointsPartII** (#45386): the class (§3(b)) and its instance (§8), and the instance
  of BertiniTheory. It cites the Bertini instance as "Part I §16(b)" and must cite
  SmallSectionsOnAmbientAbelianVarieties 4.12(b) instead (C3).
- **AbelianTorsorPointsPartIII** (#45387): only the Bertini instance ("Part I §16(b)"), which it
  must cite as SmallSections 4.12(b). It takes nothing else from this part.
- **AbelianTorsorPointsPartIV** (#45388): PacketKit with its instance (§8).
- **AbelianTorsorPointsPartV** (#45389): the packet class (§3(b)) and its instance (§8), and the
  Bertini instance ("Part I §16(b)", to be cited as SmallSections 4.12(b)).
- **AbelianTorsorPointsPartVI** (#45390): nothing from this part directly.
- **Eventually**, TateShafarevichFiniteness (main; an open pull request revises it) and
  TorsorPointsAndPairingIncrementsForTateShafarevichClasses (merge order).
  - TateShafarevichFiniteness lists the collection's classes SAV.NoSimpleBad and SAV.NoBad as not
    planned there.
  - The filing says the collection's proof of NoSimpleBad takes the family's approximation theorem
    as a class argument. That theorem is Part V's, so this part is a supplier at two removes.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition. It is in the authors' own
  repository openai/math, commit 25d68c0, folder
  preprints/Finiteness-of-Tate-Shafarevich-groups-of-abelian-varieties-over-number-fields-December-19-2026,
  file paper.pdf, under Apache-2.0. It is machine-written and not refereed.
  - Licence class author-page, certified. It is the same key and file as in the family's other
    manifests.
  - Cited by printed number and page: §2.7 (p. 35), Lemma 2.13 (p. 28; its proof pp. 28–31),
    Lemma 2.14 (p. 32), Definition 2.15 and Lemma 2.16 (p. 34), Definition 24.1 (p. 536),
    Lemma 24.3 (p. 537).
  - A comparison only.
- **OAI26lib.** The formal library in the same repository and commit, lean/ (Lean 4, Apache-2.0,
  lean/LICENSE). It is machine-written and not refereed, and was read as text.
  - Licence class author-page, certified.
  - Restated: lean/OAI/NumberTheory/ShaAV/Taylor/{Balancing, Interpolation, PacketKit, Frame, Good,
    Origin, Pair, PacketProof}.lean.
  - Located for C3: Polar/{Bertini, Proof}.lean.
- **Roadmaps of the family** (board designs, cited by id): as under Suppliers.
- **Mathlib** at the pin: as under Suppliers.
- **No book or paper is needed.** Every route of §§1–8 is written in the filing from Mathlib and the
  family's sections. No text is missing, so there is no `needs-references.toml`.

## Risks

- **Suppliers are designs, not roadmaps.** All ten supplier parts are open board designs, with
  none on main and none in the merge order. The design can be written against their triage ids,
  but it cannot be checked against their READMEs or their `Suggested.lean` until they exist. The
  heaviest dependencies are these:
  - the truncated rings (ArcsAndDiscs I §§10–15);
  - the group of formal arcs and the addition polynomials on arcs (ArcsAndDiscs II §§6, 8);
  - the translated Gauss bound (ArcsAndDiscs II §21(b));
  - the metric laws at slack 1 (AmbientAbelianVarietiesPartIII §6).
- **`Suggested.lean` needs the family's carriers.** PacketKit mentions NNData, Standard, Algebraic,
  Disc, GoodJet, peaks, chord, lift and arcs. None is in Mathlib or the pinned Tau Ceti. Until the
  suppliers' Lean exists, the acceptance test can state Layer 1 against Mathlib alone, but Layer 2
  only with the suppliers' definitions. That is a sequencing risk, not a mathematical one.
- **The scope change of C3 must be accepted by the family.** The filing gives this part a second
  headline (the Bertini instance with the Lean's route). This triage moves it out, because
  SmallSectionsOnAmbientAbelianVarieties already owns the instance (4.12(b)) and the theorem behind
  it (G4).
  - If the board prefers the Lean's elementary route, the place for it is the SmallSections design
    (G4's step (i) over ℂ), not this part. The worker's note carries it there.
  - The later parts' triages must cite 4.12(b) for the instance.
- **Class arguments closed by deep terms elsewhere.** 2.8 is T1 given NNData and MetricKit. Their
  closures (SmallSectionsOnAmbientAbelianVarietiesPartII §15(b); AmbientAbelianVarietiesPartIII
  §6(e), T2 there) are owned and proved elsewhere. A failure there does not affect the statements
  here, which keep the classes as arguments.
- **Sources.** The only sources are the authors' own repository (Apache-2.0), read legally through
  the sources service. The manuscript is a comparison only.
