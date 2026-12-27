<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47507#issuecomment-8113682545 -->
Review (claude) of 82fe1c3

Verdict: accepted

**Source independence:** 23 passages compared with 2 sources, none shared; largest share OAI26lib, 17 of 18 locator blocks; contents compared with OAI26lib (its folders) and OAI26TSF (§§1.2 and 2): independent, the common order being forced by the dependency lines named above.

**Research link:** Layers 3 and 4 are the presentation of torsors by cocycles on Aut(ℂ) and the reduction to unbounded periods that OpenAI (2026), manuscript and formal library, use for finiteness of Ш of elliptic curves over ℚ; 4.16(g) and 4.17 meet the classical finiteness of Ш[m] by descent. Rests on the README and on OAI26lib Descent/Local, Descent/Bounded and OAI26TSF §1.2.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers OAI26lib's formal collection despite its unrefereed status. The read declarations carry the filed headlines and central notions. The field is arithmetic geometry; the new comparisons meet existing canonical-height and Galois-cohomology APIs at the pins. No additional personal-mathematics provenance was established from the supplied authorship information.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: both findings of the first round are repaired, the repaired passages (1.1, 3.6, 3.8, 4.14, 4.15(c)) survive the adversarial pass, and I found no false statement, no cycle and no unowned prerequisite. The four family suppliers the first round could not read are now readable as designs on the board, and every citation of them resolves to a section that states what is used. There are four small corrections and one format note, none blocking. Two of the four family suppliers are designs still under review, which the maintainers should weigh when the roadmap is placed in the merge order (last section).

## C01 — 3.13(c) says that Often "is the notion of LocalDifferentsThroughEmbeddingsPartIII §8", and no roadmap of that name exists anywhere.

A reader who follows the pointer finds nothing, and cannot tell whether a second owner of the notion is planned. In `packages/EllipticCurveTorsorPoints/design/README.md`, last sentence of 3.13(c) (line 398), the notion is attributed to that roadmap's §8. I looked for the name on the roadmap repository's main branch, among the open roadmap pull requests, in the merge order and among the board's packages (this branch and the board's main): it is nowhere. The board holds the neighbouring material as the package EllipticCurveTorsorPointsPartII, whose filed text does not contain the word Often and whose §8 is the comparison with the manuscript. The citation comes from the filed text (§13(c) and the Needs line of §13, board issue 42643), so this is no departure; but the design itself states the notion in full and lists it under "This roadmap owns", which is the right outcome. The sentence would read truly as "The filed text of the family places this notion in a Part III of LocalDifferentsThroughEmbeddings; it is stated here, and this roadmap owns it", or it could give the library's declaration (OAI26lib SF/Twist/Approx.lean, Often) and no roadmap.

## C02 — The parenthesis of 2.4(c) says the planned section is "written for AmbientAbelianVarietiesPartIII §10", which leaves unclear who writes it and points at a section that no text has.

In 2.4(c) (line 147) the planned section at the end of HeightsRationalPointsAndObstructions Layer 0 is glossed "(§0.36, the addition to its §0.21 written for AmbientAbelianVarietiesPartIII §10)". The filed text (§4(c), board issue 42643) had that roadmap write the addition; the plan and the supplier contracts of this design have this package write it, and the triage of AmbientAbelianVarietiesPartIII says that this roadmap's 2.4(c) owns the inequality. The parenthesis is a leftover of the filed arrangement. "(expected §0.36, a section this roadmap's package adds; AmbientAbelianVarietiesPartIII uses it)" says what the plan and the contracts say.

## C03 — 3.6(a) makes the real point part of the data of a twist, where the collection's structure only asks that one exists.

The Conventions (line 43) say that everything outside the clauses argued here restates the collection's declarations. In OAI26lib line 33 (SF/Twist/Defs.lean, the field atInfinity of the structure Twist) the real point is an existence clause, while the cocycle and the centres are data; 3.6(a) (line 202) lists "a real point P_∞" among what a twist consists of, and 4.14(c) and (e) then name the real points of the shift and of the scaling. No stated result changes: classes, periods, hardness and fields of definition see only the cocycle, and the routes of 4.14(c), (e) prove exactly the existence the collection needs. But two twists with one cocycle, the same centres and different real points are two objects here and one there, which matters to whoever writes the structure. One sentence in 3.6(a) settles it: either "for which some real point P_∞ exists" with "a real point of the shift is P_∞ + P" in 4.14, or a remark that the collection asks only existence.

## C04 — In six targets the plan's prerequisites are a proper subset of the README's Needs line.

The package stage reads both, so the shorter list can drop an edge. Comparing each `*Needs:*` line with the `prerequisites` of the matching targets of `packages/EllipticCurveTorsorPoints/design/plan.json`: target 2.3 lacks EllipticCurveEnvironments §§1.1 and 3.10 and LocalDifferentsThroughEmbeddings §§1.1 and 4.10; targets 3.10, 3.11 and 3.12 lack LocalDifferentsThroughEmbeddingsPartII §1.3; target 4.15 lacks EllipticCurveEnvironments §4.11. The README lines are the right ones (each item is used by the route written: for instance the route of 2.3(b) uses §1.1(d) of LocalDifferentsThroughEmbeddings for chord(P, Q) ∈ K). Add the missing items to the plan.

## N01 — The entry for the planned Cauchy–Schwarz section could name the nearest Mathlib statement and say why it does not apply.

Mathlib has the inequality for a positive semidefinite symmetric bilinear form over an ordered commutative ring (`LinearMap.BilinForm.apply_sq_le_of_symm`, Mathlib/LinearAlgebra/SesquilinearForm/Basic.lean); the polar form of a real quadratic function on an abelian group is ℤ-bilinear with real values, so it is not such a form. A clause saying so in the supplier entry (line 680) would spare the package stage the search.

## Earlier findings

- **F01 (P1), six supplier contracts with no available sections: repaired as far as a design can; the remainder was answered "not actionable in this package", and the reason holds.** Two of the six were consumers, and their citations are gone: the Needs line of 1.1 now reads "Mathlib `ZMod`, `Filter.comap`, `Filter.atTop`, `Real.tendsto_log_atTop`, `tendsto_pow_atTop`" with "1.1 needs Mathlib only" under Dependencies; that of 3.6 reads "§2.2; LocalDifferentsThroughEmbeddings §§1.1, 1.2 and 2.3"; those of 3.8 and 4.14 cite LocalDifferentsThroughEmbeddings §1.2, and each of these sections has a route of its own. I confirmed the repair's premise in the consumers' filed texts: the filed text of AbelianTorsorPointsPartV takes "the base parameter" from this roadmap's §1(a) and horiz from its §1(c), and that of AmbientAbelianVarietiesPartV cites this roadmap's §14 for periods and finite orbits. Citing them back was a cycle, and moving ownership here is how the principles break one. For the other four suppliers the repair's reason is that only the board's acceptance of their designs can settle availability; that is right, and I do not re-raise. What can be checked now, I checked (below, "Supplier citations").
- **F02 (P1), the coordinate pair at the identity: repaired.** Target 4.15c of the plan now reads "Q_P is the point of y^2 = x^3 + ax + b over K with coordinates (x(P), y(P)) for P != 0, and the point at infinity for P = 0", with a test for P = 0, and the README has the Check "(c) at P = 0: Q_0 is the point at infinity, and both sides are 0 … The coordinate pair (x(0), y(0)) = (0, 0) would not do".
- **C01, the file of the point-inertia theorem: repaired.** The entry (line 616) lists the three declarations under TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/Inertia.lean, where the pinned library declares all three.

I looked for both repaired patterns elsewhere: no other Needs line, Dependencies paragraph or supplier contract names a consumer (the two Part V roadmaps occur only in the Summary, Downstream consumers and "does not treat"), and no other coordinate pair is formed at 0 (the Remark of 2.3 excludes points with some 2ⁿP = 0; Mathlib's naive height treats the point at infinity through `xRep`).

## Verified sound

### Supplier citations

The four family suppliers were read as designs: LocalDifferentsThroughEmbeddings and its Part II on the board's main branch (both accepted, at places 637 and 638 of the board's current merge order, after PressureLawsAndTaggedPacketsPartIII at 559), EllipticCurveEnvironmentsPartII at the head 60afa59 of its open board pull request, and EllipticCurveEnvironmentsPartIII at the head f15e55f of its. Every cited section exists under the cited id and states what is used; none of the four cites this roadmap except as a downstream consumer. In particular:

- LocalDifferentsThroughEmbeddings §1.1(d)–(e), §1.2(a)–(h) (with F = ℚ the actions of §1.2(f) are actions of AutC; the degree formula of (h) asks a smooth point and a number field F, both met in 3.7), §2.3(a), (d)–(f), §2.4(a)–(b), §3.5(c), (e), §3.8(a)–(b) (statements 7 and 8 as quoted), §4.10(a), §4.11(a)–(c), §4.12(a)–(c).
- LocalDifferentsThroughEmbeddingsPartII §1.1(a) laws 2 and 9, §1.1(c) (Unram(K, p) if and only if inertia e′ fixes K at every pad e′ at p), §1.2(e′), §1.3.
- EllipticCurveEnvironmentsPartII §2.7(a)–(d), §2.8(a), §3.11(a)–(b), §3.13, §4.14(b)–(d).
- EllipticCurveEnvironmentsPartIII §1.1(e) (no goodness asked, as 3.10(e) needs), §2.9(d), §§3.10, 3.11, 3.13(b)–(c), §4.17(a).
- EllipticCurveEnvironments (open roadmap pull request 9292) §§1.1, 2.5, 2.6(c), 3.9(c)–(d), 3.10(a)–(d), 4.11(a)–(d); PressureLawsAndTaggedPackets and its Part III, Conventions (R_K; Unram and diffLog).
- On main: PadicPeriodRings §1.1 (isometric extension of Galois automorphisms to the completion); HeightsRationalPointsAndObstructions §§0.19–0.21, 0.24, 1.18 (its §0.21 Check gives canonicalHeight = 2ĥ_(O), the normalisation the Remark of 2.4 uses); EllipticCurves Layer 2 and §§4.2, 4.3, 7.1; ExplicitNumberFields §0.7; SchemeAndStackFoundations §3.6; TateShafarevichFiniteness §3.1 and its Checks (the statement-file Check and the curve y² = −(x⁴ + 1) are there as described).

The planned addition: HeightsRationalPointsAndObstructions is on main; its Layer 0 ends at §0.35 and the README nowhere mentions 0.36; its §0.21 states the Néron–Tate form and the sum bound and no Cauchy–Schwarz inequality; a search of the roadmaps on main and at the open heads for the inequality on quadratic functions or height pairings found nothing; the pinned Tau Ceti has none (the two files that mention the name do so in prose). The statement is general (any abelian group, any nonnegative real quadratic function), and the README lists it under its supplier as a section the package adds.

### Library declarations opened at the pins

All 51 backticked names of the README resolve at the pinned Mathlib and Tau Ceti. Read for what they say: `Subgroup.exists_index_le_card_of_leftCoset_cover` (Mathlib/GroupTheory/CosetCover.lean: some subgroup of the cover has finite index at most the number of cosets), `MulAction.index_stabilizer` (Mathlib/GroupTheory/Index.lean: index equals `ncard` of the orbit, so 0 for an infinite orbit, which 3.8(d) treats apart), `NumberField.finite_of_discr_bdd` (finite-dimensional intermediate fields of a fixed extension), `WeierstrassCurve.Affine.Point.naiveHeight_eq_logHeight₁` (Mathlib/NumberTheory/Height/EllipticCurve.lean), `WeierstrassCurve.Affine.Point.canonicalHeight` (the limit of h(2ⁿP)/4ⁿ for the naive height of x), `WeierstrassCurve.Affine.canonicalHeightQuadratic_eq_iff` (a ℤ-quadratic map at bounded distance from the naive height is the canonical height; elliptic curve, admissible absolute values), `WeierstrassCurve.sha`, `WeierstrassCurve.mem_sha_iff` (any family of embeddings of separable closures; all places, through `TauCeti.GlobalNumberFields.Place.Completion`), `WeierstrassCurve.finite_torsionBy_sha`, `discrim_le_zero`, `Rat.denseRange_cast`.

### Source sample

All fifteen sampled targets were compared with the library's declarations at commit 25d68c0, hypotheses and conclusions, not names. OAI26lib lines 25–53 (SF/Twist/Defs.lean) give the structure Twist, the twisted action, Defined, Killed, Hard and field; the other files were read through the sources service and are cited by declaration.

| Target | Declarations read | Result |
| --- | --- | --- |
| 1.1 | SF/Base.lean: Param (t with exp 1e100 ≤ t), large, a, A, C, B, r_eq, X, P, h, L, D_dyadic, D_eq, D_real, W_eq, Γ, Box, card_Γ, g_eq, IsEdge, tag, horiz | constants, exponents and the edge and tag formulas agree (b ranges over Fin r) |
| 2.2 | SF/Green/Defined.lean: mem_defined … grid_algebraic | agree; n ≥ 1 where the library has NeZero |
| 2.3 | SF/Green/Local.lean: green_zero … over_rho, nonpos_of_quadratic, green_transport, rho_fin_transport | agree, including the hypothesis of transport on K only |
| 2.4 | SF/Green/Height.lean: cofinite_good … height_sum_le, quadratic_cauchy | agree; height_zero and height_neg carry no algebraicity, as (b) says |
| 3.6 | SF/Twist/Defs.lean, Basic.lean | both laws of centres and the direction e∘g agree; see C03 for the real point |
| 3.7 | SF/Twist/Field.lean, Hull.lean | agree (algebraic P for the number field, the fixer and the degree formula) |
| 3.8 | SF/Twist/Hard.lean: le_finrank, of_orbit, disjoint | agree, strict inequality in (c) |
| 3.9 | SF/Twist/Grid.lean | agree (divides the order of GL₂(ℤ/m); at most m⁴; Galois) |
| 3.11 | SF/Twist/GridBounds.lean; RC/Place/Wild.lean | agree; only the localDiff bound and (d) carry the class of laws |
| 3.12 | SF/Twist/Zero.lean, ZeroCost.lean | agree (m⁶, 7 log m, P^210 under Input) |
| 3.13 | SF/Twist/Approx.lean: Input, Fine, Often, Approx; SF/Seed/Approx.lean: approx | the seven and six conditions, the quantifier order and both requests agree |
| 4.14 | SF/Descent/Class.lean | agree (all maps modulo boundaries; period_dvd_orbit for the orbit under all of AutC; n ≠ 0 in period_le_scale) |
| 4.15 | SF/Descent/Frame.lean: Frame, exists_frame | agree; (c) is the roadmap's own |
| 4.16 | SF/Statement.lean: cocycles, H1, resG, res, embedding, localization, Sha, MainStatement; SF/Descent/Lift.lean; Local.lean: base, liftH_twist, reduceToTwists | agree (locally constant cocycles, kernel at ℝ and every ℚ_p, the embedding through ℝ̄) |
| 4.17 | SF/Descent/Bounded.lean | agree (eventually in m for (d)) |

The manuscript: the running heads give printed pages 2, 17 and 18; OAI26TSF line 93 (Definition 1.2) and line 99 (the sequence (1.1)) are on p. 2, line 830 (Definition 2.2, primes splitting completely in F) on p. 17, line 858 (Proposition 2.4: 1 ≤ D ≤ P^B, P/D², 1 − P^(−200), 1 + P·f^(1+1/g), the period threshold, log[L_z : ℚ] ≪ P^103) on p. 18. The eight comparisons of "Relation to the manuscript" say what these passages say.

### Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) sizes | t = 1 (arithmetic only) | r = 2; log D = 2·10^10·log 2; log #Γ = 4·10^10·log 2 = 200·(2·10^8)·log 2 = 200B·h | holds | none |
| 1.1(c) tag (now defined here) | d = 1, q = (1, 0), x = 3, e = −1, z = (0, 1), b = 2 and b = 0 | tag = (3 − 2)(1, 0) + (0, 1) = (1, 1); at b = 0, (3, 1) = horiz + z; difference (−2, 0) = b·e·q | holds | none |
| 2.2 | y² = x³ + 1 | roots −1, (1 ± √−3)/2 of x³ + 1; 2(2, 3) = (0, 1) (slope 2), 3(2, 3) = (−1, 0) (slope 1), so order 6 | holds | none |
| 2.3(b) lifts | move u by l; move v by l; l = (1, 0), v = (0, 1/2) | μ(l, u+v)μ(l, u−v)/μ(l, u)² = φ(l, v)φ(l, −v) = 1; μ(l, u+v)μ(−l, u−v)/μ(l, v)² = φ(l, 2v)/φ(l, v)² = 1 (ε(−l) = ε(l)); two-factor quotient moves by φ(l, v) = i | chord well defined, the two-factor quotient not | none |
| 2.3(d) rigidity | q = −n² on ℤ; q ≡ 1 | −n² ≤ 0; constant 1 gives 2 ≠ 4 in the law | holds | none |
| 2.4(c) and the planned section | q = x² + y² on ℤ², (1, 0) and (1, 1); q = x² − y² | b = 5 − 1 − 2 = 2, 4 ≤ 4·1·2 = 8, √5 ≈ 2.24 ≤ 1 + √2 ≈ 2.41; indefinite: 0 ≤ −4 fails | holds; q ≥ 0 needed | none |
| 3.6(a)–(b) (now stated here) | trivial twist; shift of it by R = (1, √2) on y² = x³ + 1, h(√2) = −√2 | c = −∂R, c(h) = R − hR = 2R, c(h²) = 2R + h·2R = 0 = c(1); first law with centres R: gR + (R − gR) = R; with +∂R instead: 2gR − R ≠ R | an action; laws hold; sign pinned | none |
| 3.6(b) equal centres | pads with one absolute value | g = e′⁻¹∘e fixes padQ e, e′∘g = e: ctr(e) = g∗ctr(e) = g∗ctr(e′∘g) = ctr(e′) | holds | none |
| 3.7(c) | trivial twist, P = ((1 + √−3)/2, 0), K = ℚ and K = ℚ(√−3) | orbit 2, degree 2 = 2·1; orbit 1, degree 2 = 1·2 | holds | none |
| 3.8(a)–(b) (new route) | trivial twist, P = 0, K = ℚ | S = {0}: r ≤ 1, and the trivial twist is 1-hard and not 2-hard | sharp | none |
| 3.8(d) | C₂ on {1, 2}; S₃ on {1, 2, 3}, A = {1, 2}, B = {3} | A = {1}, B = {1, 2}: 2 = #A·#B and no h works; S₃: orbit 3 > 2, h = 1 works | holds, sharp, on a non-abelian group | none |
| 3.9(b) | m = 1; y² = x³ + 1 and y² = x³ + x + 1 at m = 2 | degrees 1, 2, 6; x³ + x + 1 has no root ±1 and discriminant −4 − 27 = −31; 6 divides 6 and exceeds 2² | holds | none |
| 3.10(e) | y² = x³ + x at 3; y² = x³ + 1 at 3 | Δ = −64, a unit at 3 although 3 < 5; Δ = −432, divisible by 3 | (e) adds primes, as claimed | none |
| 3.11(c) | K = ℚ(√5), S = ∅, m = 5 and m = 1 | R_K = (log 5)/2 ≈ 0.80 ≤ log 2 + log 5 ≈ 2.30; at m = 1 the hypothesis fails (5 ramifies) and log 2 ≈ 0.69 < 0.80 | holds; the term log m is needed | none |
| 3.12(b), (d) | trivial twist; M = 1 | degree ≤ m²·m⁴; 100(7P^103)² + 8P^103 ≤ 4908·P^206; P⁴ = 2^(400t) > 4908; adelicCost ℚ = 100 | holds | none |
| 3.13 | K = ℚ, r = 1/2 and r ≤ 0 | one embedding: r = 1/2 forces it, as r = 1 does; r ≤ 0 holds with s empty; X^20·√X = P^0.205, P²/D² = P^(2 − 4·10^8) | definitions read as intended | none |
| 4.14(b) (new route) | the shift by R above | orbit of 0 is {0, 2R}, s = 2R; 2·c(h) = 4R = ∂(−s)(h) = 2R − h·2R; period 1 divides 2 | holds | none |
| 4.14(c)–(e) | shift: Q = 0; scaling: order 6 by n = 2, n = −1, n = 0 | g∗′R = gR − gR + R = R; 6 ≤ 2·3; equality at −1; at 0 it would read period ≤ 0 | holds; n ≠ 0 needed | none |
| 4.15(c) | P = 0 on y² = x³ + 1; a rational point over K quadratic | Q_0 = O, both sides 0, (0, 0) gives 0 ≠ 1; ĥ_K = 2ĥ_ℚ and 2ĥ_ℚ/(2·2) = ĥ_ℚ/2; 2[K : ℚ]·height ≈ [K : ℚ]·ht(x) = naive height | holds; normalisation consistent with the Conventions | none |
| 4.16(d) centres | h_e = e⁻¹∘e₀ | h_(e∘g) = g⁻¹h_e, so g∗ctr(e∘g) = h_e∗P₀ = ctr(e); second law through h_e⁻¹gh_e fixing padQ e₀ | holds | none |
| 4.16(f) | converse at p; the curve y² = −(x⁴ + 1) | second law gives c(g) = ∂(−ctr(e₀))(g) for g fixing padQ e₀, and ctr(e₀) ∈ E(padAlg e₀) is a point over ℚ̄_p through φ and e₀; the quartic has no real point (right side ≤ −1; at infinity y/x² = ±√−1), so its class is outside Ш_loc and, λ being injective with image of Ш_loc exactly the classes of twists, is the class of no twist | holds in both directions | none |
| 4.16(h) | j′ = j∘τ | σ|′ = τ⁻¹σ|τ; j′(a(σ|′)) = j(a(σ|)) + σ(j(a(τ))) − j(a(τ)) | restricted cocycles differ by a coboundary | none |
| 4.17(a)–(d) | d = 2, r = (log 13)/2; m = 1; N = 3 | discriminants −3, −4, −7, −8, −11, 5, 8, 12, 13 and ℚ: ten fields; only the class 0; periods 1 and 2 divide 3! = 6; N ≤ 1 makes the hypothesis false (the trivial twist has period 1 and is killed by 1) | holds | none |

### Order, needs and overlap

The dependency check returned

```text
candidate: EllipticCurveTorsorPoints is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 166 roadmaps, 938 edges, 0 problem(s)
```

with no UPWARD or CYCLE line. The section check returned 54 lines, all of the form `UNRESOLVED: … <Supplier> §x: no roadmap has that name`, for the four family suppliers (LocalDifferentsThroughEmbeddings 30, EllipticCurveEnvironmentsPartII 11, LocalDifferentsThroughEmbeddingsPartII 7, EllipticCurveEnvironmentsPartIII 6), and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Every Needs line was read against the route of its section; forward use is confined to 3.12(c), which needs the definition of Input in 3.13(a) and is listed, and 3.13 needs nothing of 3.12. No Needs line names a roadmap of the list that must never be cited.

Overlap check: read EllipticCurveEnvironments, TateShafarevichFiniteness (main and its open revision), PressureLawsAndTaggedPacketsPartIII, RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartIV and EllipticCurves; theta models, grids and metrized models belong to EllipticCurveEnvironments, Unram and diffLog to PressureLawsAndTaggedPacketsPartIII, the native Tate–Shafarevich group and the reduction of finiteness to a period bound to TateShafarevichFiniteness (which excludes the collection's twists by automorphisms of ℂ from its scope), torsion, reduction and Selmer groups of elliptic curves to EllipticCurves; twists of the torus, their classes and the comparison with Ш_loc belong here; the two station roadmaps share nothing.

There is no second copy on main, no other open pull request changes this roadmap, and no id it cites is dropped by an open revision.

### Headlines and downstream use

The statements taken are the three headlines of the Summary (the filed headlines §16(d)–(e) and §17(c)–(d) of board issue 42643) and the approximation property, which the plan's consumer EllipticCurveTorsorPointsPartIV proves. A design has no Lean file; elaboration is not available (this lane does not elaborate), and the probes for padding belong to the package stage.

Downstream use: Ш inside classes of twists, 7 clauses: W elliptic over ℚ and a frame → 4.15(a)–(b); E metrized → EllipticCurveEnvironments §4.11(c) with EllipticCurveEnvironmentsPartII §3.13; H¹ and Ш_loc → 4.16, opening; λ_j → 4.16(a)–(c); injective → 4.16(d); onto the classes of twists → 3.6(a), 4.14(a), 4.16(d), (f); Tau Ceti's group → 4.16(g), (h) with `WeierstrassCurve.mem_sha_iff`.

Downstream use: bounded periods, 5 clauses: class and m·x = 0 → 4.14(a); a representative killed by m → 4.14(d); its splitting field with degree and root discriminant → 3.12(b), through 3.9, 3.10, 3.11; finitely many such fields → 4.17(a) with `NumberField.finite_of_discr_bdd`; finitely many classes over each → 4.17(b).

Downstream use: reduction to unbounded periods, 4 clauses: period, positive → 4.14(a)–(b); killed by m → 3.6(a); every class killed by N! and finite → 4.14(d), 4.17(c); (LE) → 4.16(e) with 4.15(b).

Downstream use: the approximation property, 9 clauses: large u and the sizes P, D, X, L → 1.1; S and good primes → EllipticCurveEnvironments §4.11(b); Input → 3.13(a) with 3.6(a); T(K), G_D ⊆ E(K) → 3.6(a), 2.2; Unram, R_K → the Conventions of the two PressureLawsAndTaggedPackets roadmaps; localDiff → LocalDifferentsThroughEmbeddings §2.4(a); height → 2.4(a); Often → 3.13(c); ρ_e and ctr(e) → EllipticCurveEnvironmentsPartII §2.7(a), 3.6(a).

### Filed text

All eighteen numbered sections of the filed text of board issue 42643 were set beside the design, with hypotheses, constants and statuses. §§2–5, 7, 9–13 and 15–17 are carried reworded, their statuses kept (T1; §13 definitions; the hypotheses of §16(e) and §17(d) hypotheses); §18 is the section "Relation to the manuscript", its eight items kept; the end goal of "Why it matters for the library" opens the Summary. Rows `corrected: F01` of the repair's report, §§1, 6, 8 and 14: checked against that finding and against the two consumers' filed texts (above); each filed statement is still stated, here, with a route. §4(c) keeps its destination, HeightsRationalPointsAndObstructions, as a planned addition. §13(c) is stated here (C01).

Filed text: 18 sections compared; departures: none.

Beyond the filed text: 3.8(d), 3.10(e), 3.12(d), 4.15(c), 4.16(f)–(h); routes for 3.6(b), 3.8(a)–(b) and 4.14(b), (c), (e); the full definition of Often; Checks, convention witnesses, comparisons with the library and the supplier contracts. Each was read; the routes of the added clauses are sketched above in the table.

### Copyright, licences and scope

Wording: the fifteen sampled sections and the eight comparisons with the manuscript were set beside their sources. The library is Lean code with one-line docstrings; the roadmap's statements and routes are prose of its own, and no run of words is shared beyond formulae and names. Nothing is taken over as it stands (no table, figure or data). Arrangement: OAI26lib carries 17 of the 18 locator blocks; its files lie in folders Base, Green, Pad, Twist and Descent, and Layers 2, 3 and 4 draw on Green with Pad, Twist, and Descent with the statement file. That order is forced by the Needs lines (3.6 needs 2.2, 3.13 needs 2.4, 4.14 needs 3.6, 4.17 needs 3.12), Layer 1 is needed only by 3.12 and 3.13, and these four layers are the ones the filed text specifies; the layers are named by their mathematics and hold the roadmap's own additions.

Source independence: 23 passages compared with 2 sources, none shared; largest share OAI26lib, 17 of 18 locator blocks; contents compared with OAI26lib (its folders) and OAI26TSF (§§1.2 and 2): independent, the common order being forced by the dependency lines named above.

Research link: Layers 3 and 4 are the presentation of torsors by cocycles on Aut(ℂ) and the reduction to unbounded periods that OpenAI (2026), manuscript and formal library, use for finiteness of Ш of elliptic curves over ℚ; 4.16(g) and 4.17 meet the classical finiteness of Ш[m] by descent. Rests on the README and on OAI26lib Descent/Local, Descent/Bounded and OAI26TSF §1.2.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers OAI26lib's formal collection despite its unrefereed status. The read declarations carry the filed headlines and central notions. The field is arithmetic geometry; the new comparisons meet existing canonical-height and Galois-cohomology APIs at the pins. No additional personal-mathematics provenance was established from the supplied authorship information.

## Not verifiable

- The two suppliers EllipticCurveEnvironmentsPartII and EllipticCurveEnvironmentsPartIII were read at the heads of open board pull requests; their sections may still change before they are accepted, and the citations must be resolved again at the package stage.
- The library files were read as text at the pinned commit; nothing was built, here or there.
- Clauses 4.15(c) and 4.16(f)–(h) are the roadmap's own and have no counterpart in the collection; I checked their routes by hand and their library inputs at the pins, not by elaboration.
- Automatic checks set aside as false positives: the 54 UNRESOLVED lines of the section check. The check reads roadmaps on main and in open roadmap pull requests; the four names it reports are designs on the board, where each cited section was found and read.

## Source issues

- none

## For the human reviewers

- Two family suppliers, EllipticCurveEnvironmentsPartII and PartIII, are designs under review and in no merge order; LocalDifferentsThroughEmbeddings and its Part II stand at places 637–638. The placement computed for this roadmap (after place 559) precedes all four.
- The repair moved ownership of the base parameter (1.1) and of twists, classes and periods (3.6, 3.8, 4.14) from the two filed owners, AbelianTorsorPointsPartV and AmbientAbelianVarietiesPartV, to this roadmap, because their filed texts cite it. The ownership is yours to confirm.
- The filed text of AmbientAbelianVarietiesPartV expects this roadmap's §14 to write an addition "Periods and finite orbits" to CohomologyOfGroups §7.1. This design plans none; 4.14(b) is proved directly and compared with Tau Ceti's `TauCeti.groupCohomology.index_nsmul_eq_zero_of_map_eq_zero`.
- LocalDifferentsThroughEmbeddingsPartIII, named in the filed text (§13(c)) and in 3.13(c), is neither on main, nor an open pull request, nor a board package (C01).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "82fe1c3242137003dafa16556556088470f3b0ab", "job": "REV-DESIGN-EllipticCurveTorsorPoints~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
