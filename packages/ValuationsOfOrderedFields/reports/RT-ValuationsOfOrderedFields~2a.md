<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44779#issuecomment-8046031374 -->
Red team round 2 pass a (claude) of 8ed11a7

Verdict: accepted

**Source independence:** 11 passages compared with 2 sources (ADH, OAI26lib), none shared beyond formulas and statements of a dozen words; largest share ADH, 16 of 25 locators; contents compared with ADH: independent (Layer 1 draws on its §2.4 and the Example of §3.5, Layer 2 on §3.5, §3.4 and §3.1, Layer 3 on §3.5, §3.3 and B.7, Layer 4 on §2.4; no layer maps onto a run of its sections, and the order 2.1, 3.2, 3.3 is forced by the needs of 3.2 on 2.1 and of 3.3 on 3.2).

**Research link:** Layers 2–3 are the convex-valuation theory of ordered fields of Aschenbrenner, van den Dries and van der Hoeven (2017), §3.5, which their model theory of transseries rests on; Layer 4 is the scale calculus of the OpenAI formal library (2026) that the filed motivation's arithmetic programme uses. Rests on ADH §3.5 (read) and the README Summary.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for property (S), growth classes and their density (OAI26lib NSA/Scale.lean, NSA/Between.lean, read; unrefereed). Other headlines: ADH, Princeton University Press 2017 (arXiv v7 read). Field: mathematics. No cited author matches the pull request's author. Lowest rung: Mathlib's `ArchimedeanClass`.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding; two format notes, none blocking. This is the second round. Every line of
`packages/ValuationsOfOrderedFields/README.md` and `Suggested.lean`, both supplier units under
`additions/` and their two declarations were read again at this head. The seven remarks of round 1
(none was a finding) are all repaired, and no repair introduced an error. The full pass was then run
again: each statement instantiated on degenerate cases (tables below), every library name opened at
the pins, every cross-roadmap citation opened on main or at the open head, the sources opened at
their locators, and the filed text compared section by section.

Source independence: 11 passages compared with 2 sources (ADH, OAI26lib), none shared beyond formulas and statements of a dozen words; largest share ADH, 16 of 25 locators; contents compared with ADH: independent (Layer 1 draws on its §2.4 and the Example of §3.5, Layer 2 on §3.5, §3.4 and §3.1, Layer 3 on §3.5, §3.3 and B.7, Layer 4 on §2.4; no layer maps onto a run of its sections, and the order 2.1, 3.2, 3.3 is forced by the needs of 3.2 on 2.1 and of 3.3 on 3.2).

Research link: Layers 2–3 are the convex-valuation theory of ordered fields of Aschenbrenner, van den Dries and van der Hoeven (2017), §3.5, which their model theory of transseries rests on; Layer 4 is the scale calculus of the OpenAI formal library (2026) that the filed motivation's arithmetic programme uses. Rests on ADH §3.5 (read) and the README Summary.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets the published-mathematics test for property (S), growth classes and their density (OAI26lib NSA/Scale.lean, NSA/Between.lean, read; unrefereed). Other headlines: ADH, Princeton University Press 2017 (arXiv v7 read). Field: mathematics. No cited author matches the pull request's author. Lowest rung: Mathlib's `ArchimedeanClass`.

## Round 1 remarks, checked at this head

Round 1 had no finding. Its small corrections and format notes, one by one:

| round 1 remark | state | witness at this head |
|---|---|---|
| pass a, C01 and pass b, N01: the `*Needs:*` lines of 2.2 and 3.3 named a whole supplier layer | repaired (applied differently, and the reason holds) | README lines 348–349: "LocalFieldsRamificationPartII §5.1 and LocalFieldsRamificationPartII Layer 5 (its section on overrings and convex subgroups)"; lines 605–607: "QuadraticFormInvariantsPartII §6.1 and QuadraticFormInvariantsPartII Layer 6 (its section on maximal subfields of henselian valuation rings)". The titles are those of `additions.json`. The ids 5.7 and 6.6 stand in the proof routes (lines 319, 584), the Dependencies paragraphs (450–451, 671) and the supplier contracts. The section check passes in this form (output below); the two ids are not on main yet (LocalFieldsRamificationPartII Layer 5 ends at **5.6**, QuadraticFormInvariantsPartII Layer 6 at 6.5). |
| pass a, C02: `exists_growthLT_between` carried a hypothesis implied by the other | repaired | `Suggested.lean` lines 145–147: `(hhg : ¬ GrowthLE h g) : ∃ t : K, ¬ GrowthLE t g ∧ ¬ GrowthLE h t`. Recomputed: with n = 1, `max 2 |g| ≤ max 2 |h|` or the reverse, so ⪯ is total and ¬(h ⪯ g) is [g] < [h]; ¬(t ⪯ g) ∧ ¬(h ⪯ t) is [g] < [t] < [h]. README 4.2(c), lines 742–743, says the same. |
| pass a, N01: Scope cited other roadmaps' sections by a bare sign | repaired | README lines 828–861: each is "<Roadmap> §x" ("NonstandardExtensionsAndTransfer §0.13", "LocalFieldsRamificationPartII §5.7", "MetricUltraproductsOfNormedRings §5.3", …). |
| pass b, C01: README said 2.2(a) and 2.2(b) "together are" the Lean statement | repaired | README lines 311–316: "The order isomorphism of (b), with the formula of O_Δ in (a), is `exists_orderIso_convexSubgroup_convexSubring` … The units and the maximal ideal of O_Δ, its two ends and the formula A ↦ v(A^×) of the inverse are not part of that statement." Docstrings, `Suggested.lean` lines 29–30 and 53–54: "README 2.2(b), with the formula of `O_Δ` of 2.2(a)". |
| pass b, C02: three roadmaps that cannot be opened were spoken of in the present tense | repaired | Summary line 8 "the planned roadmaps on hyperfinite length categories and on global and local registers"; 2.3 line 416 "The planned roadmap ResolutionInPositiveCharacteristicPartIII"; Downstream consumers lines 802, 805, 810 "a planned roadmap". Checked again: the three exist on the board only as filed targets. |
| pass b, N02: 3.1 used 1.1 without listing it | repaired | README line 466: "*Needs:* 1.1; Mathlib `IsRealClosed`, …"; line 669: "3.1 needs 1.1, …". |

No repair introduced an error: the new Lean statement is equivalent to the old one (totality above),
and the reworded sentences were each checked against the statement they describe (Δ trivial gives
e(Δ) = O_fin, Δ = Γ gives K; the membership clause fixes e but states neither the units nor the
inverse formula).

## Format notes

## N01 — One docstring line of `Suggested.lean` is longer than the file's 100-character lines

Line 57, in the docstring of `exists_orderIso_convexSubgroup_convexSubring` ("subrings of `K`, under
inclusion, by the map sending `Δ` to the ring `O_Δ` …"), has 121 characters; it grew in the round 1
repair. Break it after "by the map sending `Δ` to the ring `O_Δ`".

## N02 — The References entry of ADH lists Proposition 3.5.7, which no section cites

The entry (README line 974) lists "Theorem 3.5.4 and Proposition 3.5.7, p. 147"; 3.5.4 is cited in
3.4, 3.5.7 nowhere in the text. The filed text cites it for the direction "real closed implies the
intermediate value property". It would fit the Conventions paragraph on that property, after the
sentence on `Polynomial.exists_root_Ioo`; or drop it from the list.

## Tables of the pass

### Declarations of `Suggested.lean` and of the two addition files

All nine declarations of `Suggested.lean` are in `namespace TauCetiRoadmap.ValuationsOfOrderedFields`
with no `variable` line: every binder is in the declaration's own signature. The elaborated types
recorded for this head were compared with the README statements, one by one.

| declaration | context (binders) | instances tried, values on each side | result |
|---|---|---|---|
| `exists_orderIso_convexSubgroup_convexSubring` (2.2(b)) | `K` field, `LinearOrder`, `IsStrictOrderedRing`; Δ a `TauCeti.ConvexSubgroup` of the units of `Multiplicative (ArchimedeanClass K)ᵒᵈ`, ordered through `SetLike`, so by inclusion | Δ = 1: x ∈ e(1) iff v(x) ≤ 1 multiplicatively iff mk x ≥ 0, so e(1) = O_fin. Δ = all: every x ≠ 0 has δ = v(x), and v(0) = 0 ≤ δ, so e = K. K archimedean: one subgroup, one convex subring (K). ℝ(t): 2 subgroups of ℤ, 2 convex rings. ℝ(t, w): 3 and 3. x = 0 lies in every e(Δ). | true; equals README 2.2(b) with the formula of 2.2(a) |
| `ordConnected_of_henselianLocalRing` (3.2(d)) | `K` ordered field, `O : ValuationSubring K`, `[HenselianLocalRing O]` | O = K (a field is henselian): K is order-connected. ℤ_(p) ⊆ ℚ: not convex (p ≥ 1 in m) and not henselian (X² + X + p has the simple residue roots 0, −1; a root pair would give 1 − 4p > 0). ℝ(x) with O the local ring at x = 0: x ≥ 1 in m, so not henselian. Residue characteristic 2: the derivatives of X² + X + a at 0 and −1 are 1 and −1, units. | true |
| `tfae_ordConnected_henselian_isSemireal_isRealClosed` (3.2(a)) | adds `[IsRealClosed K]` | O = K: all four hold. Real algebraic numbers over ℤ_(p): none holds (p ∈ m; residue characteristic p, so −1 is a sum of squares). O_fin of the real closure of ℚ(t): all hold, k = real algebraic numbers. Without real closedness: ℚ(s) with s − √2 infinitesimal has (i) and not (ii); ℚ with O = ℚ has (i) and not (iv); ℝ(x) at x = 0 has (iv) and not (i). | true, hypothesis needed |
| `maximal_subfield_isFieldOfRepresentatives` (3.3(b)) | `K` ordered real closed, `A : ValuationSubring K`, `hA` order-connected, `C : Subfield K`, `hC : Maximal (· ⊆ A) C` | A = K: C = K, `A.nonunits` = {0}, the six parts read: identity bijective; c = x; x ≤ y gives c ≤ c′; x − 1 < x < x + 1; K real closed; K algebraically closed in K. K = real closure of ℝ(t), A = O_fin, C = ℝ: ρ = st, st(x) − 1 < x < st(x) + 1. In part 3, x and y are not assumed in A, but x − c ∈ m ⊆ A and c ∈ A put them there. `∃! c ∈ C, …` elaborates to `∃! c, c ∈ C ∧ …` (uniqueness of c, as intended). ℚ(s) ⊆ ℝ((t)), not real closed: C = ℚ does not map onto ℚ(√2). | true, hypothesis needed |
| `isRealClosed_germ` (3.4) | `U : Ultrafilter I`, `K₀` field, `[IsRealClosed K₀]`, no order | principal U: the germs are K₀. K₀ = ℚ fails the hypothesis and the conclusion (2 and −2 are not squares). I empty: no ultrafilter. The three fields of Mathlib's `IsRealClosed` (semireal, x or −x a square, odd degree roots) are each coordinatewise. | true |
| `HasPropertyS` (def, 4.2) | `K` field, `LinearOrder` | ℝ fails (p_n = X − n). Real body, no sorry. | equals the README definition |
| `hasPropertyS_germ` (4.2(b)) | `U` with `∃ n : I → ℕ, Tendsto n U atTop`; `K₀` ordered field | principal U: no such n, and ℝ fails (S), so the hypothesis is needed. Hyperfilter on ℕ: n = id. Diagonal choice with P_N(i) = {y : p_(n,i)(y) > 0, n ≤ N}, decreasing in N, nonempty for U-most i. | true |
| `GrowthLE` (def, 4.1) | `K` field, `LinearOrder`; `max 2 |g| ≤ max 2 |h| ^ n` parses as (max 2 \|h\|)ⁿ | g = 3/2, h = 1/2: 2 ≤ 2¹ both ways. n = 0: 2 ≤ 1 never holds, harmless. g = t, h = 2 in ℝ(t): t ≤ 2ⁿ for no n. | equals the README definition |
| `exists_growthLT_between` (4.2(c)) | `K` ordered field, `hK : HasPropertyS K`, `hhg : ¬ GrowthLE h g` | g = h: hypothesis false. ℝ(t), g = 2, h = t: (S) fails, nothing asserted, and no t exists. Hyperreals, g = (n), h = (2ⁿ): t = (n^⌈log₂ n⌉) works. Route: t with s_gⁿ < t and tⁿ < s_h for n ≥ 1; t = s_g^(N+1) meets the first N of each. | true |
| `TauCetiRoadmap.LocalFieldsRamificationPartII.exists_orderIso_convexSubgroup_overring` (addition, §5.7) | `K` field, `V : ValuationSubring K`; `e : ConvexSubgroup V.ValueGroupˣ ≃o Set.Ici V` | V = K: one subgroup, one overring. ℤ_(p): two and two. Composite on ℚ_p((t)): three and three, the middle ring ℚ_p[[t]] with unit values (0, k), in the convention v(t) = (1, 0), v(p) = (0, 1) of that roadmap's §5.1. x = 0: `V.valuation 0 = 0 ≤ δ`. | true |
| `TauCetiRoadmap.QuadraticFormInvariantsPartII.bijective_residue_iff_maximal` (addition, §6.6) | `O : ValuationSubring K`, `[HenselianLocalRing O]`, `[CharZero (ResidueField O)]`, `C`, `hC : C ⊆ O`; same binders as that roadmap's `exists_residueSection_of_charZero` | O = K: bijective iff C = K iff maximal. ℚ[[t]]: C = ℚ, both sides hold. Not henselian (ℚ[x] localised at x² − 2): ℚ maximal, not onto ℚ(√2). Characteristic p (𝔽_p(s)[[t]], C ⊇ 𝔽_p(s^p + t)): maximal, s not in the image since p-th powers are series in t^p. | true, both hypotheses needed |

### README targets

| statement | instances tried and values | result | change |
|---|---|---|---|
| Conventions: order of v, value group, countable incompleteness | ℝ(t): \|1\| ≤ t and t ≤ n for no n, so v(t) < v(1) = 0 = v(2) < v(1/t). "n tends to infinity" iff "not closed under countable intersections": sets {n ≥ k} one way; least k with i ∉ A_k the other | true | none |
| 1.1(a) Γ = {0} iff archimedean | ℝ: {0}; ℚ(t): v(t) ≠ 0 | true | none |
| 1.1(b) n-th roots give divisible Γ | ℚ(t): Γ = ℤ·v(t), t not a square; real closure: ℚ·v(t) | true | none |
| 1.1(c) Γ is the value group of O_fin, order reversed | ℝ(t): t ∉ O_fin, class of t above 1 in Mathlib's value group, v(t) < 0 | true | none |
| 1.2(a) O_fin, m_fin convex; O_fin hull of ℚ | \|y\| ≤ \|x\| ≤ n | true | none |
| 1.2(b) st onto ℝ with kernel m_fin | ℝ(t): st(t)·st(1/t) = 0 ≠ 1 = st(1), so only on O_fin; ℚ(t): image ℚ, hypothesis needed. `stdPart_eq_zero` opened: st x = 0 iff mk x ≠ 0, for all x | true | none |
| 2.1(a) convex iff [0,1] ⊆ A iff O_fin ⊆ A | A = K; A = O_fin; ℤ ⊆ ℚ fails all three | true | none |
| 2.1(b) six conditions on a valuation ring | O = K (m = 0): all hold. ℤ_(p): p ∈ m, p ≥ 1, all fail | true | none |
| 2.1(c) \|a\| < \|u\|; chain | O_fin ⊆ K in ℝ(t) | true | none |
| 2.1(d) unique order on k_A; converse | ℤ_(p): π(0) ≤ π(1) ≤ π(p) = 0 forces 1 = 0 in 𝔽_p. ℝ(t): π(1/t) = 0 though 1/t > 0. Uniqueness: classes are distinct, x < y forces π(x) < π(y) | true | none |
| 2.1(e) restriction to subfields | F ⊆ A: nonzero c has 1/c ∈ A | true | none |
| 2.2(a)–(c) O_Δ, the correspondence, v_Δ | Δ = {0}: O_fin; Δ = Γ: K; 2ℤ·v(t) in ℝ(t) (not convex) gives K, so injectivity needs convexity; ℝ(t, w): v(w) = (−1, 0) < n·(0, −1) | true | none |
| 2.2(d) residue field of a coarsening | Δ = {0} × ℤ in ℝ(t, w): k_Δ = ℝ(t̄), value group ℤ = Δ, archimedean residue field ℝ = k_fin | true | none |
| 2.3(a) P_g | g = 0: s = 2, P_0 = O_fin; g = t: K; v(s_g) = min(v(g), 0), also at g = 0 (min(⊤, 0) = 0) | true | none |
| 2.3(b) balls | R = 0: O(0) = o(0) = {0}, Mathlib's `ballSubgroup_top` and `closedBallSubgroup_top` are ⊥; O(t) not a ring (t² ∉ O(t)); O(R) ring iff v(R) = 0, R = 0 excluded since 1 ∉ {0} | true | none |
| 2.3(c) unions and intersections of balls | finite g: closed balls O(2^(−n)) = O_fin, so open balls needed; m\|x\| ≤ 2ᵏ\|x\| ≤ s_gᵏ\|x\| | true | none |
| 2.3(d) four relations | y = 0: x ≼ 0 iff x = 0 = 0·P_g; x ≺ 0 never; x = 0, y ≠ 0: 0 ≺ y and 0 ∈ m_g; 1 ≼_t t⁵ and t⁵ ≼_t 1; t ≼_2 1 fails | true | none |
| 3.1 divisible value groups | ℤ_(p) ⊆ ℚ: ℤ; real algebraic numbers over ℤ_(p): value 1/n at the n-th root of p | true | none |
| 3.2(b) Newton step with bound | f = X² − (2 + t), a = √2: b − a = t/(b + a) < t/(2√2) < t/√2. Signs: f(a ± eδ) ≷ ±\|f(a)\|/2. f(a) = 0: b = a | true | none |
| 3.2(c), (d) | as in the table above; (iii) ⇒ (i) from square roots alone: a − 1 = y², π(y)² = −1 | true | none |
| 3.3(a) Zorn | C₀ = ℚ always exists | true | none |
| 3.3(b), (c), (e) | above; ℚ((t)): C = ℚ maps onto k = ℚ, not real closed; real closure of ℝ(t): ℝ and a maximal C′ ∋ r + t differ | true | none |
| 3.4 | above | true | none |
| 4.1(a) | [g] < [h] iff s_gⁿ < s_h for all n (n = 0: 1 < s_h) | true | none |
| 4.1(b) | ℝ(t, w): [2], [t], [w] to ⊤, mk(0, 1), mk(1, 0), decreasing in Mathlib's order | true | none |
| 4.1(c) | OAI26lib NSA/Scale.lean opened: equivalence "x ≼_y 1 and y ≼_x 1", representative max(2, ·), 2 at the bottom, G ≤ H iff v_G ≼_(v_H) 1, bound "1 ≺_x horizon" | as described | none |
| 4.2(a) | a_n = 0, b_n = 1/(n+1); X − n; midpoint (a_N + b_N)/2 | true | none |
| 4.2(b), (c) | above; H finite: empty set of classes | true | none |
| LocalFieldsRamificationPartII §5.7 (unit) | S = S_(Δ_S): units, or nonunits with \|x\| < 1; units of S_Δ by convexity; even powers of \|p\| give ℚ | true | none |
| QuadraticFormInvariantsPartII §6.6 (unit) | route recomputed: transcendental residue gives C(x) ⊆ O; algebraic residue gives a root y, C[y] a field in O | true | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | LocalFieldsRamificationPartII §5.1 | main, `### 5.1 Composed valuations and coarsening chains` | yes: composites U ⊆ V, residue field of a composite, exact sequence of value groups with convex kernel | |
| 2.2 | LocalFieldsRamificationPartII Layer 5 (its section on overrings and convex subgroups) | main has `## Layer 5: composition and finite height`, last unit `**5.6**`; the section is the unit **5.7** of `additions/lfr2-overrings-convex-subgroups.md` | yes: overrings and convex subgroups, the inverse, the maximal ideal, the units | 5.7 is the next free id; the bold-label form is that of 5.6 |
| 3.2 | RealRootCountingAndIsolation §1.1 | main, `### 1.1 The intermediate value property` | yes: real closed iff intermediate value property (stated with f(a)f(b) < 0, the form with p or −p) | |
| 3.3 | RealRootCountingAndIsolation §1.1 | as above | yes | |
| 3.3 | QuadraticFormInvariantsPartII §6.1 | main, `### 6.1 Coefficient fields` | yes: section of the residue map, coefficient field, algebraically closed in K | |
| 3.3 | QuadraticFormInvariantsPartII Layer 6 (its section on maximal subfields of henselian valuation rings) | main has that layer, last unit `### 6.5`; the section is the unit `### 6.6` of `additions/qfi2-maximal-subfields-coefficient-fields.md` | yes: coefficient field iff maximal subfield, under henselian and residue characteristic zero | 6.6 is the next free id; heading form as 6.5 |
| 4.2 | SaturationAndQuantifierElimination §0.1 | main, `### 0.1 Definition` | yes: for κ ≥ ℵ₀ a finitely satisfiable partial type over fewer than κ parameters is realised | |
| 4.2 | MetricUltraproductsOfNormedRings §5.1 | open head bab5dad, `### 5.1 A diagonal choice` | yes: filter l, n tending to infinity, P_m(i) decreasing and nonempty for l-most i | earlier in the merge order |
| unit 5.7 | its own §5.1 | main | yes: the convex kernel of Γ_V → Γ_S | |
| unit 6.6 | its own 6.1 | main | yes: coefficient fields; the Check on ℚ(s) and ℚ(s + t) is in 6.1's Checks | |

Comparisons, not needs, opened as well: SaturationAndQuantifierElimination §0.4 (Keisler's theorem,
on main); MetricUltraproductsOfNormedRings Conventions ("Countably incomplete filters"), §3.6 and
§5.3 (open head bab5dad); NonstandardExtensionsAndTransfer §0.13 and §4.7(c) (open head 5eb3800);
AxKochenErshov Layer 4, first item (main). Each says what the README says of it.

### Checks of direction and of sections

    depcheck: 118 roadmaps, 540 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line.

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (pull request 7675 at bab5dad)
    sections: 0 finding(s) against e25c69a8b1cb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Read: 150 lines and 9 declarations of `Suggested.lean`; 981 lines of the README, 11 numbered
  sections with 35 lettered or single statements; 2 supplier units with 2 declarations.
- Headline theorems (the three bullets of the Summary and the correspondence of 2.2): all statable
  at the pins and all stated; the module docstring says why the order part of 3.3(b) is stated
  through the retraction. No padding: none of the seven theorems follows from one library lemma
  (Mathlib's file on real closed fields lists the hyperreals as still to do; neither library has a
  convex valuation ring other than the finite elements, an overring correspondence, or the maximal
  subfield statement). No `set_option`, no `lemma`, no sorry'd data, no `True` placeholder.
- Library names: 102 backticked names of the README and the units, each found at the pinned Mathlib
  or Tau Ceti (five through `to_additive`); definitions relied on were opened:
  `HenselianLocalRing` (monic, simple residue root), `IsRealClosed` (three fields),
  `IsRealClosed.of_linearOrderedField`, `ArchimedeanClass.stdPart` (0 off the finite elements),
  `ValuationSubring.nonunits`, `ValuationSubring.primeSpectrumOrderEquiv`,
  `TauCeti.ConvexSubgroup` (a subgroup with order-connected carrier, ordered by inclusion),
  `Valuation.coarsenByUnits`, `ValuationSubring.convexKerMapOfLE`, `Polynomial.exists_root_Ioo`,
  `FirstOrder.Language.IsSaturated`.
- Locators verified in ADH: Lemmas 3.1.4 and 3.1.5; Proposition 3.3.8 and Lemma 3.3.9 with the proof
  on the next page; Lemmas 3.5.10, 3.5.11, 3.5.14; the Example of the standard valuation; Theorem
  3.5.16; Corollary 3.5.17 (10 locators, printed pages as the README gives them). In OAI26lib:
  Trop/Defs.lean, Trop/Basic.lean, NSA/Scale.lean, NSA/Between.lean (4 files).
- Checks tested: 40 in the README and 7 in the units, each recomputed; none is false, vacuous or a
  restatement.
- Sibling citations checked: 8 needs and 7 comparisons (table above).
- Ownership: searched main and the open roadmaps by object (overrings and convex subgroups, maximal
  subfields, real closed ultrapowers, henselian implies convex, growth classes). No second owner.
  GaloisCharacterizationOfPadicallyClosedFields §3.3 on main uses "henselian valuation rings are
  convex for every ordering" inside a route and states no target for it.
  NonstandardExtensionsAndTransfer §0.13 states the facts of 2.1(a)–(d) and 1.2(b) and says they
  belong to this roadmap, as the README's Scope reports. No declaration name of `Suggested.lean` or of
  the units occurs in another roadmap.
- Additions: both entries of the plan have a unit; no gap token and no "must provide" anywhere; each
  unit is general (any valuation subring of any field; any henselian valuation ring of residue
  characteristic zero), sits in the layer whose subject it is, carries the next free id, cites ADH
  only at locators the README's References give, and derives its statement in its route.
- The pull request changes only this package's folder.
- Filed text: 10 sections compared, with the scope paragraph and the end goal; departures: none.
  (Filed §§1–5 are 1.1–2.3; §6(a) is cited from RealRootCountingAndIsolation §1.1 in the
  Conventions and §6(b) is 3.1; §§7–8 are 3.2–3.3; §§9–10 are 4.1–4.2, with the real closedness of
  ultrapowers also stated alone as 3.4. The filed addition to QuadraticFormInvariantsPartII §6.1 is
  the unit 6.6, placed at the end of its layer. The filed citations of
  MetricUltraproductsOfNormedRings follow that text to its present numbering, §§3.6, 5.1 and 5.3.
  The end goal of the filed "Why it matters", board issue 41518, opens the Summary.)

## Beyond the filed text

Unchanged from round 1: 1.1(c), 3.4 as a statement of its own for every ultrafilter and without an
order, the unit LocalFieldsRamificationPartII §5.7 from which 2.2(a)–(b) are derived, and further
Checks. All were checked above.

## Not verifiable

- The Princeton edition of ADH was not opened; the README cites the page numbers printed in
  arXiv v7, and says so.
- No Lean was run in this pass; the comparison of signatures used the elaborated types recorded for
  this head.
- HyperfiniteLengthCategoriesPartII, GlobalAndLocalRegistersPartII and
  ResolutionInPositiveCharacteristicPartIII have no roadmap text to open; the README calls them
  planned.

## Source issues

- none

## For the human reviewers

- **Licence.** README 2.3 defines the four comparison relations and s_g with the mathematical
  content of OAI26lib Trop/Defs.lean and Trop/Basic.lean; no Lean line or name is taken over.
  `sources.toml` records Apache-2.0; I did not open the LICENSE file.
- NonstandardExtensionsAndTransfer (open, later in the merge order) states in its §0.13 the facts
  of README 2.1(a)–(d) and 1.2(b) itself and names this roadmap as their place; it does not yet
  cite these sections.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8ed11a7cd34e78c8173c3a58700740f8587c0d27", "job": "RT-ValuationsOfOrderedFields~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
