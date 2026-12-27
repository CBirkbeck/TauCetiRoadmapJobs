# Report — TARGET-SpecializationToCommonQuotients (board issue #45914)

**Verdict: `design`, name SpecializationToCommonQuotients, no base, no owner.** The binding
conventions C1–C10, the addition A1 and the general targets G1–G3 are in
`packages/SpecializationToCommonQuotients/target.md`.

## 1. What I read

- **The filed text.** All of `packages/SpecializationToCommonQuotients/filed.md`: Scope, statuses,
  owned elsewhere, notation, §1(a)–(h), §2(a)–(h), §3(a)–(i), the closing paragraph, why it matters,
  sources.
- **Board issues.** The full board issues of every open target found by a board issue search for
  "SpecializationToCommonQuotients", "SCQ I", "mask lemma", "corrected curve", "toll penalty mask" and
  "wheel still best pinned":
  - #45915, #46087, #46088 (Parts II–IV);
  - #46092, #46310, #46406 (PointInsertionForFlags I, IV, V);
  - #46158, #46374, #46420 (InterpolationByReferenceFlags II, IV, VI);
  - #46287, #46554 (SimultaneousVerticalRestriction II, IV);
  - #47419 (GaugeChangeByExchange).

  I also read #46375, #46491, #47367, #46008, #46490 and #47029, which cite only Parts II–IV
  (counted: "SCQ II/III/IV" and the PartII–IV names, no Part I citation). I read the closed #42334
  (RestrictionToSynchronizedIntervalsPartVIII), whose "toll" is another object.
- **The suppliers.**
  - HyperfiniteLengthCategories I, II, III and V: the accepted designs on the board
    (`packages/<Name>/design/README.md`).
  - InternalWeakCurves and InternalWeakCurvesPartII: their triage files `packages/<Name>/target.md`.
    No design README exists; the design job #43396 is blocked.
  - Read with `roadmaps show` at their heads:
    - RestrictionSpacesOfStations at #9131;
    - RestrictionToSynchronizedIntervals at #9486;
    - RestrictionToSynchronizedIntervalsPartIII at #9483;
    - RestrictionToSynchronizedIntervalsPartVI at #9546;
    - VerticalFluxReductionPartII at #9487;
    - ExtractionOfGaussianFlagsPartV at #9510.
  - On main: GraphConnectivityAndFlows (§4.1) and FiniteDifferenceStabilityAndMethodOfLines (§1.4).
- **The manuscript OAI26BSD** (paper.pdf at 25d68c0, sha256 3f159abc…, fetched through the sources
  service), at every locator the filed text gives.
- **OAI26lib at 25d68c0, through the sources service.** SQ/Penalty.lean (the manifest's key),
  SQ/Uniform, SQ/HPGrid, SQ/HP, SQ/Correction/{Curve, Transfer, Wheel, Pin}, and
  SQ/Sampling/{Bits, Reduced, Principal, Window}. None contains `sorry` or `axiom`. The filed Source
  lines are file lines: the extraction shows them 4 lines later, as for every plain-text source. I
  checked these against the files:
  - Penalty.lean: `toll` :55, `expected` :62, `penalty` :65;
  - HP.lean: `hit` :187;
  - Window.lean: `window` :61;
  - Pin.lean: `Wheel.schedule` :162, `pinned_of_mask` :95;
  - Wheel.lean: `Shiftable` :34, `Wheel` :43;
  - Principal.lean: `principal_full` :55, `unit_full` :103.

## 2. Consolidation (step 0): no merge

- **Parts II–IV are consumers, not overlaps.** Each lists "SpecializationToCommonQuotients (Part I)"
  under owned elsewhere and cites filed ids; none states a clause of Part I. Examples:
  - #45915 cites §1(f), (g), §2(a)–(h)(vi) and §3(d), (e), (g), (i). For instance, "the degree of U on
    the corrected slot bundle … (Part I §2(f)(vi))".
  - #46087 cites §2(c)(ii), §2(h)(iv) and §3(h).
  - #46088 cites §2(c)(i) and "the addition in the Needs line of Part I §2 (to
    GraphConnectivityAndFlows §4.1)".

  Each should be triaged `part-ii` on the part before it.
- **The other eight targets that name Part I cite it.**
  - PointInsertionForFlags (#46092): "SCQ I §1(a): resampling". Its §2(a) is "the case of SCQ I §1(a)
    for the sample spaces F and J, with draw(α) = α(i), write(α, j) = α[i ↦ j]". It also cites "The
    grid of SCQ I §1(b)".
  - PointInsertionForFlagsPartIV (#46310) and PartV (#46406): the addition, as "the addition on
    near-minimisers under an exchange inequality with slack that SpecializationToCommonQuotients §2
    (Needs) writes to GraphConnectivityAndFlows §4.1".
  - InterpolationByReferenceFlagsPartII (#46158): §2(g) and the addition.
  - InterpolationByReferenceFlagsPartIV (#46374): §2(g), (h)(ii)–(iv), (vi).
  - InterpolationByReferenceFlagsPartVI (#46420): §2(a), (c).
  - SimultaneousVerticalRestrictionPartII (#46287): §2(a), (c)(v).
  - SimultaneousVerticalRestrictionPartIV (#46554): names Part I only.
  - GaugeChangeByExchange (#47419): §§1(g), 2(b), (f)(iii), (vi).
- **Neighbours by object, not overlaps.**
  - *ExtractionOfGaussianFlagsPartV 2.5–2.7* (#9510). Its 2.5 is a profile lemma for r on ℕˢ × ℕˢ
    with tilts b, m = b + b² and a step inequality, also over a linearly ordered field (2.5(b)). Its
    2.6 is the toggled corner of a 0/1 matrix of maps on V^[2m] → V^[m], and its 2.7 the expected
    rank of a random 0/1 map on a semistable family.
  - The technique is akin to filed §1(c)–(d): a two-index recursion, and toggling one 0/1 entry of
    the row at a step. The statements and objects differ: there, fill, slab and fan, semistability
    and the bound M(Δ − 2η) − 4BΔ; here, the barrier comparison, check maps, responses and residuals,
    and scores of masks. That is a comparison, not a merge.
  - *InternalWeakCurvesPartII §§4–6* (triage file read). The modification by portals over a doubled
    roof adds gains at covers; the correction here subtracts penalties through ports and sensors.
    These are two constructions on weak curves.
  - *PointInsertionForFlags §6* (twists and their penalties) and *InterpolationByReferenceFlagsPartII
    §12* (the resampling penalty pen(P), M1 Definition 7.21) are different penalties.
  - *DESIGN-SlotBundlesOfStations* and *DESIGN-MinimalCostLifts* (target files read) state slot
    bundles and lifts of least cost, and nothing of Part I.

## 3. Is it planned already? Searches by object

`roadmaps grep -i --readme-only` over main and every open roadmap PR:

| Pattern | Result |
| --- | --- |
| `mask lemma` | no match |
| `corrected bundle`, `corrected curve` | no match |
| `nested minimi` | no match |
| `generated multilinearly` | no match |
| `full list` | only unrelated uses (lists of moves, of cases, CM-secant lists) |
| `sum of two units` | RestrictionToSynchronizedIntervalsPartVI §1.4 (a), (a′), which this target cites; HodgeTateLatticesAndLubinTateLogarithms (a remark) |
| `\btoll\b` | ActivationOfProjectedProductsPartIV/V toll(B), a cost of a beacon: another object |
| `discrete maximum principle` | FiniteDifferenceStabilityAndMethodOfLines §1.4 (main), the filed comparison; CotangentLaplacianOfPlanarTriangulations (not treated there) |
| `resampl` | statistics roadmaps and ExtractionOfGaussianFlagsPartV 2.7's route ("resampling x_j", an internal bijection, the same step as filed §1(a) inside a route, not a statement) |
| `exchange inequalit`, `near-minimi[sz]er` | DimensionModulesAndDefinableSubspaces 4.2, PressureLawsAndTaggedPacketsPartXI/XII, RealisationOfMatrixRankFunctionals: other inequalities; Poincare3D: area near-minimisers. None states A1 |

In the libraries:
- Mathlib and Tau Ceti have no full lists, no "bits" construction and nothing internal.
- The algebra of §3(a)–(c) and (i) is there, and I confirmed each name in the pinned sources:
  - `Field.powerBasisOfFiniteOfSeparable` (FieldTheory/PrimitiveElement.lean);
  - `IsArtinianRing.equivPi` (RingTheory/Artinian/Module.lean, reduced Artinian rings);
  - `Ideal.absNorm_span_natCast` (RingTheory/Ideal/Norm/AbsNorm.lean, absNorm ⟨n⟩ = n^rank);
  - `IsDedekindDomain.exists_sup_span_eq` (RingTheory/DedekindDomain/Factorization.lean);
  - `isPrincipalIdealRing_pi_iff` (RingTheory/PrincipalIdealDomain.lean).
- Tau Ceti's `TauCeti.IsSubmodular.isMinOn_sup_inf` and `TauCeti.IsSubmodular.isSublattice_minimizers`
  are in TauCeti/Order/Lattice/Submodular.lean, as filed. Both are exact-minimiser statements, the
  first under `AddLeftMono`/`AddLeftReflectLE`.

**Conclusion: not planned anywhere; `design`.**

## 4. Suppliers: each cited id read at its head

The filed text cites short numbers. The family convention maps a filed §k to the item with minor
id k (RestrictionToSynchronizedIntervals Conventions, "Numbering"). I read the item behind each
citation; the target's C2 gives the table.

- **HyperfiniteLengthCategoriesPartII.**
  - 1.2(d) moderate and tiny; 1.2(e) testable iff |I|ₕ ≼_H 1.
  - 2.6 the residue field; 2.7(d) small types.
  - 3.8(c)–(d) uniform moderate and tiny bounds over testable types; (e) extrema on nonempty testable
    types; (f) legal choice.
  - 4.12(a) light sets. 4.12(b)–(c) residue sums and reindexing. 4.12(d) avg over testable types,
    avg(f∘k) = avg f for legal bijections, and the iterated average over I × J. These are exactly the
    steps of filed §1(a).
  - 4.13(b)–(c) the two-scale telescoping used in filed §2(h)(v) and §3(e).
- **HyperfiniteLengthCategoriesPartIII.**
  - 3.13(c) isomorphisms preserve dim and D.
  - 3.14(b) the leakage laws.
  - 4.17(c) D(ΠU, ΠV) = Σ D(U_i, V_i) and 4.17(e) D(⋁U, W) ≤ Σ D(U_i, W). These are filed §2(d)'s
    and §2(h)(v)'s steps.
- **HyperfiniteLengthCategoriesPartV.**
  - 2.5(c) rewards and penalties (a penalty is f with −f a reward); 2.8(b) the closure rules.
  - 2.10(e) the exact maxima of joint rewards; 3.11(e) integrals over varying domains.
  - 3.14(a) wealth; 3.14(c) full stock; 4.15(b) rich subobjects.
- **InternalWeakCurves** (triage file only). Its C1 recommends 1.1–1.5, 2.6–2.11, 3.12–3.18 and
  4.19–4.21 for filed §§1–21. Its T1 row lists §1(c) as the one-sided sorting for (stop, pass), which
  the toll grading law of filed §1(g) needs. Its C5 already settles "compact" as HLC V §14(c).
- **RestrictionSpacesOfStations (#9131).**
  - §1.1 defines logHouse(x) = log⁺ `NumberField.house`(x) and rowHt. The library's `house` in
    RC/Square/RowHt.lean is this logHouse, hence C4.
  - §1.4 kits; §1.7(a) roofs: scales ⊥ < r < h < G, bar, primes light at r, pays ⊆ primes, exactly
    the filed standing data of §2.
- **RestrictionToSynchronizedIntervals (#9486).**
  - 3.7(a) "C is compact if it has full stock (HyperfiniteLengthCategoriesPartV §3.14(c))".
  - 4.12(a) pocket scales.
  - 2.5 holds tariffs and best points with (order). The statement on monotone minimisers is "§4.5
    Monotone minimizers, a section this roadmap adds at the end of GraphConnectivityAndFlows Layer 4",
    applied at 0.23(c). The filed "RestrictionToSynchronizedIntervals §5 'Monotone minimisers'" is
    therefore misplaced (C3).
- **RestrictionToSynchronizedIntervalsPartIII (#9483).**
  - 1.2(d) inner points and (e) noise: the filed §3(f)(i) route uses them with S = X = U, P_i =
    ρ(a) + ρ(nat i)ρ(b), t_i = ρ(nat i), z = w = ρ(c).
  - 1.6(c) improvement walks.
  - 1.7(d) internal maps from a G-small type into a type of moderate log-cardinality are testable at
    a pocket scale.
- **RestrictionToSynchronizedIntervalsPartVI (#9546).**
  - 1.4(a) in a finite commutative ring with 2 a unit, every element is a sum of two units.
  - 1.4(a′) the semilocal form without residue field 𝔽₂ (used for G2).
  - 1.4(b) lifts modulo N·O_K with logHouse ≤ log n_K + C₀ + log N, exactly the window's bound.
- **VerticalFluxReductionPartII (#9487).** The filed §12 is its 4.12 (tilted potentials and peaks).
  Its addition "§4.5, Tilted maximisers of a supermodular function; invariant minimisers" is, in
  clause (ii), the special case of A1 that the filed text compares. RSI I and VFR II both claim the
  id 4.5 at GraphConnectivityAndFlows (C3).
- **GraphConnectivityAndFlows §4.1 (main).** Submodularity, uncrossing and the sublattice of exact
  minimisers. It has no slack statement.
- **FiniteDifferenceStabilityAndMethodOfLines §1.4 (main).** "Truncation error and the discrete
  maximum principle" for the five-point Laplacian (`le_of_fivePointLaplacian_nonneg`), the filed
  comparison.
- **SlopeLawsAndMaximisersPartII.** A board target, triaged `part-ii`, with no design and no line in
  the merge order: prose only.
- **Cycle check.** I grepped the README or triage file of every supplier above for
  "SpecializationToCommonQuotients": no hit. Placement: after RestrictionToSynchronizedIntervalsPartVI
  (ORDER line 661) and after InternalWeakCurves, which has no line (Risks).

## 5. The addition A1

The filed request (§2 Needs) is: near-minimisers under an exchange inequality with slack give
σ ≤ ε + ε′. I searched by object (section 3) and in the supplier texts. GraphConnectivityAndFlows
§4.1 and RSI I's section state the exact case. VFR II's section clause (ii) states a special case:
g = −w_t, g′ = −w_s, σ = (t − s)(μ(a ⊔ b) − μ(b)), K a linearly ordered field, with the
(ε + ε′)-maximality of join and meet. SlopeLawsAndMaximisersPartII §3(a)–(b) has the same two steps
for its own scores. Mathlib has only the cancellation (`le_of_add_le_add_left`). So the whole
statement is the addition.

The route is correct: (g(a ⊓ b) + g′(a ⊔ b)) + σ ≤ g(a) + g′(b) ≤ (g(a ⊓ b) + g′(a ⊔ b)) + (ε + ε′),
then cancel. The lattice is not used, which the target records. Four other targets cite the
addition, so it is worth a section. Because the id 4.5 is claimed twice, it is cited by title, with
a fallback into 2.2(i).

## 6. Checks of the filed mathematics

I worked through every route. All hold as written. The points worth recording follow.

- **§1(a).** e(i, j) = (write(i, j), draw i) is an involution by the two laws. For
  g(i, j) = f(i, draw i), g∘e = f by the invariance of f under write. So avg_(I×J) f = avg(g∘e) =
  avg g = avg_i f(i, draw i), by HLC II 4.12(d) (bijection and iterated averages).
- **§1(b).** (i): the minimiser lies within 1/2 of x in each of the four cases. (ii): with
  c = (F(first) − F(d))/(1 + pos d), F(d) + c·pos d = F(first) − c, and a minimiser of F + c·pos
  cannot end a step. (iii): (ii) applied to −|F − pos·c|, which is constant along steps.
- **§1(c), the barrier identities, expanded with a = x − θy.**
  - (1 − θ)bP(x, y) + θbQ(x, y) + F = (y + 1)F + (a² − 2θa + 4θ + 6y + S²)r. This is
    bP(x, y + 1) − ((θ − 2)² + 2)r.
  - bP(x + 1, y) + bQ(x, y) = 2yF + (2a² + 5 + 12y + 2S²)r = 2bQ(x + 1, y) − r.
  - bQ(0, y) − bP(0, y) = (2θy + 4)r.
  - xL ≤ (x² + S²)r/2 < bP(x, 0) for L ≤ Sr, r > 0.

  The four cases of the maximum are exhaustive, since every point of D × D is first, or the end of
  a step, in the relevant coordinate. The final estimate is (pos d − θ pos k)² + 6 pos k + S² ≤
  8 pos k, as pos k ≥ S² ≥ 1, together with (θ pos k − pos d)m ≤ L + 1 = Sr ≤ pos(k)·r, as S ≤ S².
  This gives θm − c ≤ F + 9(L + 1)/size.
- **§1(d).**
  - K at k′ is K at k meet a preimage, so the drop is D(K, check⁻¹A) = D(check(K), A).
  - check(r) − check(toggle(d, r)) = ±eval_d, and cols(U, d′) ⊓ ker eval_d = cols(U, d). So the meet
    of the two residuals lies in the residual at d, and the modular law gives the column
    inequality.
  - K at k does not depend on the row at k, so K(d′, k, h) = K(d′, k, flip h).
- **§1(f).**
  - (2) is §1(a) on Hist(I) × I with draw = draw(·, k), write = write(k, ·, ·) and
    f(h, i) = D(response(h), A_i), which write leaves unchanged.
  - (4): the row law follows from score(θ, response) ≤ F and dim response = dim K − dim residual.
  - (5): P_U(d, ·) + pos(·)·cost(U) increases along steps because response ≤ U and cost is monotone,
    and P_U ≤ P_⊤ because cols is monotone.
  - The cases θ ≤ 0 (mask ⊥) and θ ≥ 1 (mask ⊤, using dim U ≤ dim A_i + D(U, A_i)) check.
- **§1(g).**
  - The toll identity: c·dim A + (1 − c)D(A, M) + c·D(M, A) = D(A, M) + c·dim M, since
    D(M, A) − D(A, M) = dim M − dim A.
  - expected(c, A, M) + score(A, 1 − c, M) = avg_i dim A_i.
  - The bound comes from §1(f) at θ = 1 − c. The image and grading laws come from the bound at f(M),
    and at stop(M, N), pass(M, N), with the triangle law and InternalWeakCurves 1.1(c).
- **§2(c)–(f).**
  - cost_α(⊥) = 0, since red(p, ⊥) = ⊥ under soundness.
  - The error terms are tiny at h: dim P^tot ≤ v(r)ⁿ ≤ v(h)^m, and v(G) exceeds every standard power
    of v(h) (RSS 1.7(a)), so 9(dim P^tot + 1)/v(G)² is tiny at h.
  - The pole identity: pole_α,β = vol_α − d_(α×β)(graph f), hence =ₐ_r pole_raw +
    cost_(α×β)(graph f) − cost_α(⊤).
- **§2(g).**
  - After reindexing by φ, each term difference is at most dim P^tot·(ν(j) + 1 − ν(φ j))/res(v)² in
    both cases. In the second case the bound is D(turn_(φj)A, turn_i turn_j A) ≤ dim P^tot.
  - avg ν∘φ = avg ν gives res(v)²·Δcost ≤ dim P^tot.
  - Averages of legal tiny families over the testable sample space are tiny by HLC II 3.8(d).
- **§2(h).**
  - (i): with x = D(M, N), y = D(N, M) and a = dim(M ⊓ N), the linear terms agree. The quadratic
    terms agree because −a² − (a + x + y)² + 2xy = −(a + x)² − (a + y)².
  - (ii), (iii): A1 with K = R_G, and D² tiny ⟹ D tiny.
  - (iv): with res(v)(c − c′) = d + 2·dim N, obj(d, A, K) + (dim K − dim N)² =
    res(v)·expected(c′, orbit A, K) + (dim N)². This holds for every K, and the menu does not depend
    on c′, which is the point. res(v)·error = 9(dim P^tot + 1)/res(v) is tiny at h.
  - (v): B_i = ⋁_(j ≥ i) A_j, with HLC III 4.17(e) and HLC II 4.13(b).
  - (vi): (ii) applied to the pair (j, i) for i < j (A_j ≤ A_i and d_j + 1 ≤ d_i), then (v), then
    best passes along δ.
- **§3(a)–(c).**
  - The integer list: n = (n mod m) + m⌊n/m⌋ with m = 2^(2^k). The powers: the list depends only on
    g, k and d, so both halves use the same list.
  - The field bound e ≤ 2^k comes from 2^e ≤ p^e = #F.
  - The tag colours of (b) work because the induction prescribes, for each upper tag, an element of
    the coordinatewise bits set, and every coordinate value is reached (full lists factorwise).
  - The depth bound of (c) comes from the strict chain (r^(i+1)) ⊊ (r^i) for r^i ≠ 0, since
    1 − rb is a unit.
  - The unit doubling: y + az = (y + vz) + u(z + v·0).
  - G2 follows because nothing in (c) uses more than a principal nilradical. For example 𝔽₄[x]/(x²)
    is covered; 𝔽₂[x]/(x²) × ℤ/9 is not, since 1 is not a sum of two units in 𝔽₂[x]/(x²).
- **§3(f)(ii).** m times the difference of the two merits is at least
  x′(m − j − 2) + E(m² − (j + 2)(m − 1)), which is positive since j ≤ d < m − 2 = 2d + 2. At j = d,
  a numeral n ≤ m^d < 2^(md + 1) has noise 0 by (e).
- **§3(h).** In the second case of shiftability, ν(φ e) + res(v)² = res(v²) ≤ res(steps) ≤ ν(e) + 1.
- **§3(i).** log #R_p = Σ_i [K:ℚ] log N_i ≤ #I·max_i [K:ℚ] log N_i ≤ 2^k log 2. Coprimality at a = 2
  makes every N_i odd, so 2 is a unit. The library's statement (Window.lean, `window`) is the filed
  one, with ∃ p : Surface hiding R_p; G3 records R_p.

**Comparisons with M1, checked against the PDF text.**
- Definition 7.5, formula (7.1), p. 418: OAI26BSD lines 20838–20849.
- Definition 7.6, p. 419: line 20852.
- Proposition 7.7, p. 421: line 20953.
- The deep-cut and balanced-mask paragraphs of its proof, p. 429: lines 21368–21392. These cover
  units at hits, bounded residue representatives in the integral basis, sums of two units with p > 3,
  and the Chinese remainder theorem.
- §7.4.1 and Definition 7.17, p. 435: lines 21699–21708.
- The nested optimal masks paragraph, p. 436: lines 21716–21726. It states joint submodularity in
  node image and mask, and telescoping along a legal list with whole and zero at the ends.

The running heads confirm the printed pages. The filed l.N numbers (l.20000, l.20012,
l.20508–20532, l.20844–20852) match no line of this extraction, so they stay out of the roadmap
(C7).

## 7. Generality (principle 3)

- **G1.** Finite standard forms of the grid comparison (any linearly ordered field) and of the mask
  lemma and penalty bound (finite-dimensional vector spaces). The routes are finite and algebraic,
  the internal statements are their transfer, and they are the statable acceptance test.
  ExtractionOfGaussianFlagsPartV 2.5(b) is a precedent: it states its profile lemma "over a linearly
  ordered field".
- **G2.** Principal nilradical instead of a principal ideal ring, and "no residue field 𝔽₂" instead of
  "2 a unit", through RSI VI 1.4(a′).
- **G3.** The window with R = Π_i O_K/N_i·O_K recorded.

The filed statements all stay final targets as filed.

## 8. Sources

- OAI26BSD and OAI26lib are recorded in `packages/SpecializationToCommonQuotients/sources.toml`,
  each fetched through the service from openai/math at 25d68c0 (licence class author-page, status
  certified). The other OAI26lib files were read through the service into a scratch manifest, so the
  work keeps one key.
- `sources check` gives 0 problems.
- No book or paper is needed. No text is missing, and no `needs-references.toml` was written.

## 9. Why the verdict

The target opens a new roadmap and is not a continuation, so the verdict is `design`. No other open
target or design plans the penalty, the mask lemma, corrected curves, wheels or sampling rings, so
nothing is merged. Twelve targets consume its ids. Nothing on main, in the open PRs or in the pinned
libraries owns it, so it is not a duplicate. The name is unused: it is not on main, not in
`open-pull-requests.md`, not in the merge order, and no other board package has it.

Nothing in the filed text, the issues, the READMEs or the fetched files asked me to act outside the
job.
