Verdict: part-ii
Name: AbelianTorsorPointsPartII
Base: AbelianTorsorPoints
Owner: none

# Points on torsors under ambient abelian varieties, Part II: marking a prime by sections with prescribed binomial jets, the inner patch with its Hensel count, and the majority kit

## Scope

AbelianTorsorPoints has six parts. Each is a separate open target on the board: Part I is
TARGET-AbelianTorsorPoints (#45385, claimed, no triage file yet), and Parts III–VI are #45387–#45390.
This entry is Part II. It continues Part I in the same direction. Part I supplies the packet class
PacketKit with its instance, and the instance of the quantitative Bertini class. Part II uses both
to mark a prime. The new roadmap is "AbelianTorsorPoints, Part II: marking a prime by sections with
prescribed binomial jets, the inner patch with its Hensel count, and the majority kit". It restates
26 files of the collection's Lean development (OAI26lib, lean/OAI/NumberTheory/ShaAV:
Mark/{API, Constants, Lifting, Jet, JetCore, JetAnalytic, Transverse, Columns, Linear, Generic,
Packet, PacketArith, Slope, Good, Inertia, Outer, Target, Proof} and Seed/Inner/{Patch, PatchProof,
Analytic, Contraction, Factor, Majority, MajorityProof, Arithmetic}). I read all 26 at commit
25d68c0. They contain no `sorry`, `admit` or axiom. Every filed line locator points at the
declaration the filing names (report, table T1).

**What this part owns** (filed sections; ids under C1):

- **Layer 1, integral linear algebra and first jets** (§§1–2).
  - §1: the column projector and avoidance, over any field with a nonarchimedean absolute value.
  - §2: slopes of first jets and sharp families.
- **Layer 2, arithmetic and analysis on a polydisc** (§§3–5).
  - §3: coprime exponents with a degree bound, over any valued field extension of finite degree.
  - §4: the Hensel count for near-diagonal systems at a finite world, as the ℂ_p instance of the
    addition (A1).
  - §5: the weighted jet criterion (Patch).
- **Layer 3, jets of forms, rows, good places, packets and the outer tuple** (§§6–10), under NNData.
  - §6: jet(z, k, L, f) and localFn.
  - §7: rows and the factors of the weights.
  - §8: Good, Robust and the constants of a marking.
  - §9: Setup, packet and system.
  - §10: Outer.
- **Layer 4, the four classes of the marking and their terms** (§§11–14).
  - §11: the lifting class Lifting with its instance.
  - §12: the inner patch, Results and PatchKit, with its term (headline).
  - §13: the target of a marking, Success and Target, with its instance (headline).
  - §14: the majority kit MajorityKit with its term (headline).
- **§15** compares with the manuscript M2 (OAI26TSF). It stays a comparison.

**Boundaries (not here).**

- **The general near-diagonal count (A1).** It is an addition to RestrictedPowerSeries Layer 2 (see
  Suppliers). This part proves only its use (§4, "transported by the pad").
- **PacketKit.** The packet class and its instance are Part I §§3(b), 8 (OAI26lib
  Taylor/PacketKit.lean, Taylor/PacketProof.lean). The filing's "Class arguments" paragraph restates
  the class's two fields so the text can be read alone. The design cites Part I §3(b) for the class
  and gives at most a recall, never a second definition (C3).
- **BertiniTheory.** The Bertini class is SmallSectionsOnAmbientAbelianVarieties §12(a). Its
  instance is Part I §16(b) (OAI26lib Polar/Proof.lean). Its grid step, the combinatorial
  Nullstellensatz (Mathlib `MvPolynomial.eq_zero_of_eval_zero_at_prod_finset`), is used there, not
  here.
- **The other class arguments.** NNData, NNTheory, SmoothKit, MetricKit, DiscKit and Pads are owned
  where the filing's "Class arguments" says, with their instances there (Suppliers).
- **Every object listed under "Owned elsewhere".** Projective sets, forms_L, ev, act, Stable,
  Algebraic, Standard, slacks, sup_w, size, peaks, chord_w, weight_w, MetricKit, analytic functions,
  eval, lift, parameters, eval_p, arc_p, Disc, DiscKit, Z(f), transversality, the Hilbert data, words,
  sec and fee, Amb, AutC, pads, padAlg, inertia, worlds, covariance, polydiscs, CoeffBound and
  representation. They are cited by roadmap and section, never re-planned.
- **The uses of this part.** Part III reuses the jets and slopes (§§2, 6). Part IV uses the lifting
  class (§11). Part V assembles the approximation theorem from §§11–14.

**Consolidation.** Nothing to merge.

- **The sibling parts.** Parts I, III, IV, V and VI are disjoint filed sections of one roadmap.
  None plans §§1–14 of this part. Parts III–V cite it (Consumers).
- **The family's suppliers.** These are AmbientAbelianVarieties I–V,
  SmallSectionsOnAmbientAbelianVarieties I–IV, ArcsAndDiscsOnAmbientAbelianVarieties I–III,
  LocalDifferentsThroughEmbeddings I–II and EllipticCurveTorsorPoints I–V. I compared them by
  object: Hensel, avoidance, column projector, binomial jets, coprime exponents, degree bound, sharp
  first jets, majority, patch, marking.
  - ArcsAndDiscs II's "square systems" (filed §§13–15) is uniqueness over augmented algebras and the
    Jacobson radical. It is algebra and gives no count on a polydisc.
  - SmallSections III's "ultrametric intermediate value lemma" is a different statement.
  - EllipticCurveTorsorPointsPartV's "avoidance" (Spec/Avoid.lean) is avoidance by fresh torsion
    points.
- **TorsorPointsAndPairingIncrementsForTateShafarevichClasses.** It is on the board, from the same
  manuscript. It owns the reduction of finiteness of Ш to the period bound, not the local marking.
- **The other designs on the board** share no object with this part.

### Conventions (binding on the design)

- **C1, section ids.** Three open targets cite this part by its filed numbers (Consumers). Keep
  them:
  - The filed § number is the minor id, as in the family's other triages
    (AmbientAbelianVarieties C1, SmallSectionsOnAmbientAbelianVarieties C1,
    ArcsAndDiscsOnAmbientAbelianVarietiesPartIII C1). Layer 1 is 1.1–1.2, Layer 2 is 2.3–2.5,
    Layer 3 is 3.6–3.10 and Layer 4 is 4.11–4.14. The comparison with the manuscript keeps the
    number 15, as a closing subsection "Relation to the manuscript", not a `### k.n` target. If a
    check refuses ids that are not contiguous, use 1.1–1.2, 2.1–2.3, 3.1–3.5, 4.1–4.4 and give a
    table.
  - Clause letters stay as filed, and so do the statement numbers (1) and (2) of §11(a). The
    Conventions say once that "§n(x)" is clause (x) of the section whose minor id is n, and carry a
    table from every filed `§k(x)` to its place.
  - New clauses take the next free letter of their section: §8(d) and §13(e) for G2, and §2(d) for
    G3.
  - The addition keeps the name (A1).
- **C2, locators.**
  - OAI26lib is cited by file under lean/OAI/NumberTheory/ShaAV and by declaration name, never by
    line. All filed line locators were checked against the files at 25d68c0; table T1 of the report
    lists them.
  - M2 (OAI26TSF) is cited by printed number and page. Example 2.1 is on p. 16, Lemma 2.14 on p. 32,
    Definition 2.15 on p. 34, and §2.7 on p. 35 (the bound l ≥ 2(m + 1) + 2, the rescaling
    t_i = pY_i, the m^g simple roots, and the passage to q₀ by the Chinese remainder theorem).
    Printed pages equal page positions; the running heads of pp. 16, 32 and 35 were checked.
  - The filed "l.1633–1664", "l.738–742", "l.1486–1528", "l.1577–1580" and "l.1659–1675" are lines
    of the manuscript's LaTeX source. They are not used.
  - In the README, write a source locator as "OAI26TSF Section 2.7", never with a section sign.
    `roadmaps resolve` reads "Name §x" as a roadmap citation.
- **C3, one carrier for each object.**
  - The design introduces no second carrier for any object in the filing's "Owned elsewhere" list,
    nor for the eight imported classes. PacketKit (Part I §3(b)) and BertiniTheory
    (SmallSectionsOnAmbientAbelianVarieties §12(a)) are recalled by citation.
  - The four classes Lifting, PatchKit, Target and MajorityKit are this part's. Their terms are
    §§11(c), 12(c), 13(d) and 14(b).
  - Results (§12(a)), Success (§13(a)), Setup, packet and system (§9(a)), Outer (§10(a)), Good and
    Robust (§8), factor (§7(b)), slope and Sharp (§2), and NearDiagonal (§4) are defined here once.
  - §4's lemma on n-th roots near 1 is (A1)'s lemma, cited from the addition, never proved twice.
- **C4, statuses.** Keep the filed status words: T1 for every theorem (each restates a declaration
  proved in OAI26lib under the class arguments its section names); "definition" for definitions;
  "comparison" for §15. There is no T2. G2 and G3 are T1 with the routes given below.
- **C5, letters.** Several filed sections use one letter for two objects. Rename inside the
  section, as the EllipticCurveTorsorPointsPartIV triage did (its C3):
  - g is both the dimension g(X) and an automorphism of ℂ, in §§6(f), 9(d)–(e), 11(a) and 13(a),
    (c). There f_1, …, f_g and "g ∈ inertia(ε)" sit in one clause. Write automorphisms as σ, as §1
    already does, and keep g = g(X).
  - In §12's route, chart(t) and coord use t for a point of the polydisc beside the forms t_i. Use
    s or u for the point.
  - In §1(b), t_d (the solution) and T (the surjective map) are distinct objects from the forms t_i
    and the series variables T_i of §§2–14. Say so once.
  - The filing writes ε for a pad, to keep e = e(X). Keep that.
- **C6, direction.** Part II uses Part I §§3(b), 8, 16(b) only. Part I cites no section of Part
  II; its issue names Part II only in the list of parts. Parts III, IV and V cite Part II. None of
  the family's suppliers names AbelianTorsorPoints. (A1) cites only Mathlib and Tau Ceti, so the
  addition closes no cycle.

### Generality (binding on the design)

- **G1. The Hensel count in general form is the filed addition (A1).** §4 is stated at a finite
  world on ℂ. A finite world is exactly a pad ε : ℂ ≅ ℂ_p: in the Lean, World has the cases inf and
  fin, and Contraction.lean's fixed-point step moves to ℂ_p through the pad. (A1) states the count
  over every complete nonarchimedean field K, with separate c_i, separate bounds B₀ and B₁, and maps
  f_i that need not be polynomials. It counts at most ∏ n_i zeros, and exactly ∏ n_i when every
  X^(n_i) − c_i splits. Its clause (iii) is a two-sided equality, sharper than §4(b). The filing
  writes (A1) with its route; keep it as filed.
  - Add to (A1) the restricted-series corollary that its route's last sentence already gives. If
    each h_i is a restricted series at the radii ρ with Gauss norm at most B < min_i |c_i|, the
    hypotheses hold with B₀ = B₁ = B (Tau Ceti `MvPowerSeries.norm_restrictedEval₂_le`,
    `MvPowerSeries.norm_restrictedEval₂_sub_le`).
  - §4(a)–(c) stay as filed. They are the case K = ℂ_p, c_i = c, B₀ = B₁ = B, transported by the
    pad.
- **G2. Any bounded number of marks** (new §8(d) and §13(e), final target 4).
  - Where the restriction sits: the filed Target class and §8(c) allow one mark, or two (the
    manuscript's §2.7 also has one or two). Setup (§9(a)) and the routes of §§9(b)–(d), 10(d) and
    13(c) are stated for any finite ι, through the degree condition
    m + J + 2 + (#ι ∸ 1)(m·e + 1) + (e + 1) ≤ L. So is PacketKit's first field (Part I §3(b)). Only
    §8(c) fixes n ≤ 2.
  - §8(d): for every n there is C_n such that for all m, L with (m + 1)·C_n ≤ L, every prime
    p ≥ (L + 2)^(C_n) and every pad ε at p, the conclusions of §8(c) hold with n in place of 2.
    Route: C_n = J + n·e + n + 4 + B + D, with B and D as in §8(c). Then
    (m + 1)·C_n ≥ m·(1 + (n ∸ 1)·e) + J + e + 3 + (n ∸ 1), which is the degree condition. The
    rest is §8(c)'s route.
  - §13(e) is the statement of Target with "#ι ≤ n and (m + 1)·C_n ≤ L" in place of the two
    regimes. Route: §13(d) verbatim, with §8(d) in place of §8(c).
  - Check: n = 2 is the filed second regime, up to the constant.
  - The filed class Target and its instance §13(d) stay final targets as filed. Part V cites them.
- **G3. First jets over any field with an absolute value** (§2(d)).
  - slope_h and Sharp involve only coefficients. State them for multivariate power series over any
    field F with an absolute value v, with sup_v.
  - The following hold in that generality with the filed routes: §2(a)'s first clause; for v
    nonarchimedean, its second (coefficient) clause and its third; §2(b); and §2(c)'s first
    sentence.
  - The two clauses that evaluate a series at a point stay at finite worlds, through
    ArcsAndDiscsOnAmbientAbelianVarieties §8(d): §2(a)'s "sums to y at x" and §2(c)'s last sentence.
  - The world statements are the instance F = ℂ, v = |·|_w. Part III cites them in that form.
- **Not generalised, and why.**
  - §1 (any field with a nonarchimedean absolute value, any index set D, any set G of
    automorphisms) and §3 (any finite valued extension, K not complete, c not in K) are already
    general.
  - §5 and Layers 3–4 rest on the world forms of ArcsAndDiscsOnAmbientAbelianVarieties §§2–9 and on
    the family's carriers. Their general content enters through (A1).
  - The large-prime hypotheses are not a shortcut but part of the mathematics, as the manuscript's
    split prime is:
    - "all but finitely many p" in Lifting and MajorityKit, and p ≥ (L + 2)^C in Target;
    - the residue grid must exceed the Bertini bound (L + 2)^C (§8(b));
    - |n_i|_ε = 1 needs p > m·e (§13(d));
    - slack_X and discSlack are 1 only off a finite set (§8(a)).

## Final targets

Write `fin ε` for the finite world of a pad ε. Notation is the filing's (its Notation paragraph).

1. **§12(c), the inner patch (headline).** Under NNData, with class arguments MetricKit and
   SmoothKit, PatchKit holds.
   - Setting: X is an ambient abelian variety, Standard and Algebraic, with g = g(X); w is a world
     with |·|_w nonarchimedean; z ∈ X has a peak at k at w; Disc(param, w, 1) and
     slack_X(w) = 1.
   - Data: integers n_i ≥ 1 with |n_i|_w = 1 (i = 1, …, g); c ∈ ℂ with 0 < |c|_w < 1; radii
     ρ_i > 0 with ρ_i^(n_i) = |c|_w; N > 0 with n_i·wt_i ≤ N; L ∈ ℕ; and f_i, t_i ∈ forms_L.
   - Hypotheses:
     - every coefficient of weight ≤ N of jet(z, k, L, t_i) equals that of T_i^(n_i) − c;
     - fee_L(w, f_i, ·) ≤ 1;
     - for some B < |c|_w, fee_L(w, f_i − t_i, z + disc_(param,w)(s)) ≤ B for all i and all
       s ∈ disc_w(ρ).
   - Conclusion: the set {x ∈ Z(f) : chord_w(x, z) < 1} has exactly ∏ n_i elements. Each has
     |eval_param(x − z)_i|_w = ρ_i for every i, and f is transverse in degree L at each. Two of
     them whose coordinates differ by less than ρ_i in every i coincide.
   - Locator: OAI26lib Seed/Inner/Patch.lean (Results, PatchKit) and Seed/Inner/PatchProof.lean
     (patchKit).
2. **§13(d), the target of a marking (headline).** Over NNData, given NNTheory, MetricKit,
   SmoothKit, Pads, DiscKit, BertiniTheory, PacketKit and PatchKit, and given that arc_0 is
   rational over every K over which X is defined, Target holds. The instance is Target with class
   arguments NNData, NNTheory, SmoothKit, MetricKit, DiscKit, PacketKit, BertiniTheory, PatchKit
   and Pads.
   - Target says: for every X that is Standard and Algebraic with g > 0 there is C ∈ ℕ with the
     following property. Take m > 0 and L; a finite ι with (#ι ≤ 1 and m + C ≤ L) or (#ι ≤ 2 and
     (m + 1)·C ≤ L); a prime p ≥ (L + 2)^C; a pad ε at p; K ∈ Amb over which X is defined; and
     marks z : ι → X, each rational over K, with chord_ε(z_a, z_b) = 1 for a ≠ b.
   - Then there are t_1, …, t_g ∈ forms_L, covariant over K, with fee_L(fin ε, t_i, ·) ≤ 1, such
     that every f with f_i ∈ forms_L satisfies Success(X, ε, K, m, L, z, f), provided
     fee_L(fin ε, f_i − t_i, ·) ≤ 1/p everywhere and ≤ p^(−(m·e + 1)) wherever
     chord_ε(·, z_a) ≤ 1/p for some a.
   - Success says three things:
     - f is transverse in degree L;
     - each residue disc of a mark z_a holds exactly e·m^g zeros of f;
     - when K ⊆ padAlg(ε), every zero rational over padAlg(ε) is fixed by every σ ∈ inertia(ε)
       that fixes K and keeps it in Z(f).
   - Locator: OAI26lib Mark/API.lean (Success, Target), Mark/Target.lean (Setup.success, target),
     Mark/Proof.lean (instance).
3. **§14(b), the majority kit (headline).** Over NNData, with class arguments MetricKit, DiscKit,
   NNTheory, PatchKit, Lifting and Pads, MajorityKit holds.
   - Quantifiers: for every X that is Standard and Algebraic with g > 0, for all but finitely many
     primes q, there is C > 0 such that the following holds for every number field K ∈ Amb over
     which X is defined, every pad ε at q and every L ≥ C.
   - There are t_1, …, t_g ∈ sec(1, L) = forms_L, covariant over K, with fee_L(fin ε, t_i, ·) ≤ 1.
   - Every f with f_i ∈ sec(1, L) and fee_L(fin ε, f_i − t_i, ·) ≤ q^(−2) has a zero x ∈ Z(f) with
     e·(L − C)^g·[K : ℚ] ≤ [H : ℚ] for every number field H ∈ Amb that contains K and over which x
     is rational.
   - Locator: OAI26lib Seed/Inner/Majority.lean (MajorityKit) and Seed/Inner/MajorityProof.lean
     (majorityKit).
4. **§13(e), any bounded number of marks (G2).** Under the class arguments of target 2, for every X
   that is Standard and Algebraic with g > 0 and every n ∈ ℕ, there is C_n such that the conclusion
   of Target holds for every finite ι with #ι ≤ n and (m + 1)·C_n ≤ L, every prime
   p ≥ (L + 2)^(C_n), and the rest of the data as in target 2. T1 by §§8(d), 9, 10, 13(c). New; no
   Lean locator. The route is that of Mark/Target.lean (target) with the constant of §8(d).

**Further statements the design must keep exactly** (they are cited, or they carry the general
content):

- **§11(c).** The instance of Lifting, with class arguments NNData, NNTheory, SmoothKit,
  MetricKit, DiscKit and PacketKit (Mark/API.lean Lifting; Mark/Lifting.lean lifting;
  Mark/Proof.lean instance). Parts IV and V cite §11(a) and (c), and Part IV uses statement (2) of
  §11(a).
- **§4(c).** At a finite world, under NearDiagonal(w, n, c, ρ, f, B), the common zeros of the f_i
  in the closed polydisc of radii ρ number exactly ∏ n_i (Seed/Inner/Contraction.lean count).
- **§3(b).** Let K ⊆ H be a field extension of finite degree and v a nonarchimedean absolute value
  on H. Let c ∈ H have 0 < v(c) < 1, with no value of K strictly between v(c) and 1. Let the n_i be
  pairwise coprime, each with v(c) an n_i-th power of a value of H. Then ∏ n_i ≤ [H : K]
  (Seed/Inner/Arithmetic.lean degree_bound).
- **§1(b).** Integral solutions avoiding a bad set (Mark/Linear.lean avoid).

## Suppliers

The family's suppliers are triaged designs on the board only: none is on main, in an open roadmap
pull request, or in ORDER.txt yet. Their triages keep filed § = minor id (C1), so the filed citations
stay valid. The layer prefix of each is given in brackets where the supplier's triage fixes it.

- **AbelianTorsorPoints (Part I; #45385, claimed).**
  - §3(b) [2.3(b)]: PacketKit, two fields.
  - §8 [2.8]: its instance, class arguments NNData and MetricKit.
  - §16(b) [3.16(b)]: the instance of BertiniTheory, class argument SmoothKit.
  - The brackets are predicted from its filed layers: Layer 1 = §§1–2, Layer 2 = §§3–8,
    Layer 3 = §§9–16. Follow its triage when it lands.
- **AmbientAbelianVarieties.**
  - §1 [1.1]: projective sets, x_i, forms_L, ev.
  - §6 [2.6]: ambient abelian varieties, act, Stable, "defined over", rational points, Algebraic.
- **AmbientAbelianVarietiesPartII**, §4(b) [5.4(b)]: Standard.
- **AmbientAbelianVarietiesPartIII.**
  - §1(a) [1.1]: slacks equal 1 off a finite set.
  - §§2–3 [1.2–1.3]: sup_w, size, peaks, aff, chord_w.
  - §6(c)–(e) [2.6]: MetricKit, with term §6(e); weight_w = 1/size_w at slack 1.
  - §9 [2.9]: inertia moves rational points by chord < 1.
- **AmbientAbelianVarietiesPartIV.**
  - §§1–2 [1.1–1.2]: analytic functions, Gauss bounds, infinitesimal points, eval, lift.
  - §3 [1.3]: parameters, eval_p, arc_p; SmoothKit at §3(d).
  - §4(b), (d), (e) [1.4]: Disc, DiscKit, Disc at radius 1 as an isometry.
- **SmallSectionsOnAmbientAbelianVarieties.**
  - §5 [2.5]: Z(f) and transversality in degree L; §5(d)–(e) are the Jacobian test.
  - §8 [3.8]: Hilbert data e, param, J, wt, JetSurj, GoodJet, NNData, NNTheory with its fields
    (3) and (5).
  - §11(a) [3.11(a)]: the count e·d^g. Comparison in §15.
  - §12(a) [4.12(a)]: BertiniTheory.
  - §13(c) [4.13(c)]: words.
- **SmallSectionsOnAmbientAbelianVarietiesPartII**, §15 [4.15]: the instances of NNData and
  NNTheory, class argument SmoothKit.
- **SmallSectionsOnAmbientAbelianVarietiesPartIV** (#45363, claimed), §1: sec(1, L) = forms_L, fee,
  and its ultrametric rule §1(g).
- **ArcsAndDiscsOnAmbientAbelianVarieties.**
  - §2 [1.2]: polydiscs disc_w, cdisc_w; §2(e) is cited.
  - §3 [1.3]: CoeffBound_w.
  - §§4–7 [1.4–1.7]: Cauchy's estimate, uniqueness, limits, representation; §§4(c), 5(b) and 7(d)
    are cited.
  - §8(c)–(d) [1.8]: tails and linearisation at a finite world.
  - §9(b) [1.9]: values and differences on closed polydiscs.
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartII.**
  - §1 [1.1]: evaluation of fractions and homogeneous polynomials.
  - §6 [1.6]: the group law of infinitesimal points.
  - §9(c)–(d) [1.9]: conjugation of arcs.
  - §19 [4.19]: the SmoothKit instance.
  - §20(b), (d) [4.20]: independent velocities; arc_0 rational over a field of definition.
  - §21(c) [5.21]: Taylor series in a translated disc.
- **ArcsAndDiscsOnAmbientAbelianVarietiesPartIII**, §14 [2.14]: the DiscKit instance, class
  arguments SmoothKit and MetricKit.
- **LocalDifferentsThroughEmbeddings.**
  - §1 [1.1]: Amb, AutC, "g fixes K", and fixed fields.
  - §3 [2.3]: pads, padAlg.
  - §4(b) [2.4(b)]: inertia.
  - §10 [4.10]: absolute values at worlds.
  - The definition of a world is EllipticCurveEnvironments 4.11(a), per the LocalDifferents triage.
- **LocalDifferentsThroughEmbeddingsPartII**, §1(a)–(b): the class Pads and its closed term. §14
  uses field (1), the gap element c, and §9(e) uses field (2), inertia moving units by less than 1.
- **EllipticCurveTorsorPointsPartII**, §5(a) [1.5(a)]: covariance over K.
- **Comparisons only** (on main; no edges):
  - DefectOfValuedFields §0.1, e·f ≤ [L : K]. The degree bound §3(b) follows from it, since the
    class of v(z) has order at least N in the quotient of value groups.
  - NewtonPolygons §6.2, the case of a complete discretely valued field.
  - LefschetzPencilsAndVanishingCycles §2.4. The filed description refers to the henselian
    implicit function theorem (Tougeron) inside that section, whose heading is "Ordinary quadratic
    points"; it lifts one approximate zero over a henselian pair, with no count. Cite it by section
    and say which theorem.
  - Tau Ceti `TauCeti.HenselianLocalRing.existsUnique_aeval_eq_zero`, the multivariate Hensel lemma
    for polynomial systems over a henselian local ring, with uniqueness and no count.
- **Mathlib and Tau Ceti** (verified at the pins):
  - Mathlib `ContractingWith.fixedPoint`, `ContractingWith.fixedPoint_unique`,
    `Polynomial.nthRootsFinset`, `Polynomial.separable_X_pow_sub_C`, `AbsoluteValue`,
    `IsNonarchimedean`, `MvPowerSeries`, and `PadicComplex` (ℂ_[p], with its `IsAlgClosed` instance).
  - Tau Ceti `MvPowerSeries.norm_restrictedEval₂_le`, `MvPowerSeries.norm_restrictedEval₂_sub_le`,
    and `TauCeti.norm_pow_sub_pow_le_norm_sub`. The last gives ‖xⁿ − yⁿ‖ ≤ ‖x − y‖ on the unit ball
    of an ultrametric ring: one half of (A1)'s lemma.

**Addition (A1), to RestrictedPowerSeries Layer 2** (on main). The filing places it at §2.4, which
holds Strassmann's bound for one variable, `TauCeti.PowerSeries.IsDistinguished.encard_setOf_evalAt_eq_zero_le`.

- **Placement.** The statement is a count of zeros of perturbed diagonal systems in several
  variables, with the restricted-series case as a corollary (G1). That is within RestrictedPowerSeries'
  ownership: evaluation and the identity principles of Layer 2. Put it in a new section of Layer 2
  next to §2.4, whose id is chosen at the port; 2.5 is free on main and no board package claims it.
  Cite it in Layer form on Needs lines until the port: "RestrictedPowerSeries Layer 2 (its section
  on near-diagonal systems)".
- **Search.** No clause of (A1) is stated anywhere. I searched:
  - every roadmap on main and at the 504 open heads, for near-diagonal systems; multivariable,
    multivariate or several-variable Hensel; Hensel or Newton or contraction near a polydisc, a
    system or a Jacobian over ultrametric fields; and counts of common zeros on a polydisc;
  - Tau Ceti and Mathlib, for n-th roots near 1, the equality |aⁿ − bⁿ| = |a − b| and Hensel
    lemmas.
- **Search results.**
  - The open PRs #5447 and #6810 change RestrictedPowerSeries only by pin bumps; neither drops an
    id.
  - The library has the ≤ half of (A1)'s lemma (`TauCeti.norm_pow_sub_pow_le_norm_sub`), the
    polynomial Hensel lemma with uniqueness, and Strassmann in one variable.
  - It has neither the equality form nor the existence of n-th roots near 1 for |n| = 1.
- **Record the whole statement as the addition, with its route as filed.**

## Consumers

The full filed texts of the open sibling targets were read from their board issues.

- **AbelianTorsorPointsPartIII** (#45387). It cites §2 (slope), §6(a) (jets), §6(c) (the series of
  localFn) and §6(e) (the transversality test).
- **AbelianTorsorPointsPartIV** (#45388). It cites §11 and §11(a), using its statement (2), and the
  instance §11(c).
- **AbelianTorsorPointsPartV** (#45389). It cites §§11(a), (c); 12(b), (c); 13(a), (b), (d); and
  14(a), (b). Its approximation theorem installs the terms of §§12(c) and 14(b), and takes Target
  (§13(b)) and MajorityKit (§14(a)) as class arguments.
- **Indirect consumers.** AbelianTorsorPointsPartVI (#45390) cites no section of this part; its
  "Part II" is LocalDifferentsThroughEmbeddingsPartII. Through Part V, the end goal is
  TateShafarevichFiniteness (on main).
- **No other consumer.** No other board package, open pull request or roadmap on main names
  AbelianTorsorPoints, nor any section of this part. `roadmaps grep` finds no match.

Merge order: after AbelianTorsorPoints and every family supplier listed above, and before
AbelianTorsorPointsPartIII, PartIV and PartV.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, OpenAI Math Release preprint, December 19, 2026 edition. It is not peer reviewed.
  - Location: openai/math at commit 25d68c0, paper.pdf. Apache-2.0; licence class author-page;
    certified.
  - Cited for §15 as a comparison: Example 2.1 (p. 16), Lemma 2.14 (p. 32), Definition 2.15 (p. 34)
    and §2.7 (p. 35).
  - Same key as the family's other manifests.
- **OAI26lib.** The collection's Lean development, openai/math folder lean/OAI, at the same commit,
  read as text. Apache-2.0 (lean/LICENSE); author-page; certified.
  - Restated: the 26 files of Scope.
  - Cited, not restated: Taylor/PacketKit.lean for the class (Part I), Taylor/PacketProof.lean and
    Polar/Proof.lean for the instances (Part I).
  - Cited by file and declaration.
- **Library facts.** These are standard facts with library declarations, not separate sources:
  Banach's fixed-point theorem, the separability of Xⁿ − c, and the ultrametric inequality.
- No book or paper beyond these is needed. Nothing is paywalled, and no text is missing, so there
  is no needs-references request. Both entries are in `packages/AbelianTorsorPointsPartII/sources.toml`
  (`sources check`: 0 problems).

## Risks

- **R1, suppliers on the board only.**
  - The state: every family supplier, and Part I itself, is a triage or a claimed target, with no
    content pull request.
  - The consequence: by the board's present checks, a supplier neither on main nor in a content PR
    is UNRESOLVED on Needs lines, in signed, bare and layer form. The design follows the family's
    practice:
    - cite those suppliers in prose, in the supplier contracts and in each layer's
      `### Dependencies` paragraph, signed;
    - keep on Needs lines only what resolves: RestrictedPowerSeries, the comparison roadmaps, and
      Mathlib and Tau Ceti;
    - say where the lists are in a Conventions bullet.
  - Ids may still move if a supplier's design renumbers despite its C1; follow its table.
- **R2, Suggested.lean.**
  - The carriers are in neither Mathlib nor Tau Ceti: ambient abelian varieties, worlds, pads,
    forms_L, fee, chord, Disc, param, jets and the eight classes. Stating the headlines would
    restate a large tower of definitions or need sorry'd data, which the principles forbid, unless
    the suppliers' acceptance files declare them first.
  - Sign in library terms what needs only Mathlib:
    - §1(a)–(b), for `AbsoluteValue F ℝ` with `IsNonarchimedean`;
    - §3(a)–(b);
    - §4(c), over ℂ_[p] (Mathlib `PadicComplex`), in NearDiagonal form;
    - §2 in G3's generality, over `MvPowerSeries`.
  - Sign the headline classes only if the family's Suggested.lean files, earlier in the order,
    declare their carriers; then follow those definitions.
  - Use no `set_option`. The library's files carry `set_option autoImplicit false`; do not copy it.
- **R3, eight imported classes.**
  - The class arguments come from six roadmaps. Their instances are SmallSections II §15, ArcsAndDiscs
    II §19, AmbientAbelianVarietiesPartIII §6(e), ArcsAndDiscs III §14, LocalDifferents II §1(b),
    and Part I §§8, 16(b).
  - Every one is closed by a term, so no hypothesis of this part is open; but each headline's
    status depends on those instances being accepted. A supplier that weakens an instance, for
    example by adding a class argument, changes the class-argument lists of §§11(c), 12(c), 13(d)
    and 14(b), which must stay as the Lean has them.
- **R4, (A1) is a cross-roadmap addition.** It lands in RestrictedPowerSeries at the port, and its
  id there is chosen then; cite it in Layer form until the port. Its route needs n-th roots near 1
  in a complete field. Neither library has them: the existence step is Mathlib
  `ContractingWith.fixedPoint` on the ball |u − 1| ≤ |a − 1|. Its contraction estimate uses the
  factorisation of uⁿ − vⁿ written in the filing. That estimate is the one new lemma, and the design
  must state it inside (A1), not in §4 (C3).
- **R5, locators.** The filing cites the manuscript by lines of its LaTeX source, which C2 replaces
  by printed numbers and pages. The filing's Lean line numbers are correct at 25d68c0 but are not
  used in the README (C2).
- **R6, fidelity.** The part restates a machine-written, unrefereed Lean development. I checked the
  routes of §§1, 3, 4, 5, 8(c), 11(b), 12(c), 13(c)–(d) and 14(b) line by line, and every filed Check
  (§§1, 3, 4, 5, 7, 8, 9, 11, 12, 14); I found no error. The design keeps each route's inequalities
  written out (C4: T1).
