<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44779#issuecomment-8046429661 -->
Red team round 2 pass b (claude) of 8ed11a7

Verdict: accepted

**Source independence:** 13 passages compared with 2 sources (ten with ADH: the routes of 2.1(a), 2.1(b), 2.2, 3.1, 3.2 (ii) ⇒ (i), 3.3 and 4.1, two docstrings, the route of the unit 6.6 and the unit 5.7; three with OAI26lib), none shared beyond formulas and statements of a dozen words; largest share ADH, 18 of 26 locators; contents compared with ADH (§2.4, §3.1, §3.3, §3.4, §3.5, B.7 against Layers 1–4): independent, no layer maps onto a run of its sections.

**Research link:** Layers 2–3 are the convex valuations of ordered and real closed fields of Aschenbrenner, van den Dries and van der Hoeven (2017, §3.5), on which their model theory of transseries rests; Layer 4 states for every ordered field the scales and their density that the OpenAI formal library (2026) proves for its hyperreal field. Rests on both sources, opened.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for growth classes, property (S) and their density, carried only by OAI26lib (openai/math; NSA/Scale.lean, NSA/Between.lean, NSA/Coefficient.lean opened). Other headlines: ADH, Princeton University Press 2017 (arXiv v7 read; publisher's page not opened). Field: mathematics. No cited author matches the pull request's author. Lowest rung: Mathlib's `ArchimedeanClass`.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding (P1 or P2); two small corrections and one format note, none blocking. All
seven remarks of the first round are repaired at this head and no repair introduced an error. Every
line of `packages/ValuationsOfOrderedFields/README.md` and `Suggested.lean`, the two supplier units
and their declarations were read again; every statement was instantiated on the cases in the tables
below; every ADH locator was opened in the text, three OAI26lib files were opened, every supplier
section was opened on main or at its open head, and the library names were looked up at the pins.
No Lean was run in this pass (read-only): signatures are compared through the elaborated types
recorded for the nine declarations.

Source independence: 13 passages compared with 2 sources (ten with ADH: the routes of 2.1(a), 2.1(b), 2.2, 3.1, 3.2 (ii) ⇒ (i), 3.3 and 4.1, two docstrings, the route of the unit 6.6 and the unit 5.7; three with OAI26lib), none shared beyond formulas and statements of a dozen words; largest share ADH, 18 of 26 locators; contents compared with ADH (§2.4, §3.1, §3.3, §3.4, §3.5, B.7 against Layers 1–4): independent, no layer maps onto a run of its sections.

Research link: Layers 2–3 are the convex valuations of ordered and real closed fields of Aschenbrenner, van den Dries and van der Hoeven (2017, §3.5), on which their model theory of transseries rests; Layer 4 states for every ordered field the scales and their density that the OpenAI formal library (2026) proves for its hyperreal field. Rests on both sources, opened.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for growth classes, property (S) and their density, carried only by OAI26lib (openai/math; NSA/Scale.lean, NSA/Between.lean, NSA/Coefficient.lean opened). Other headlines: ADH, Princeton University Press 2017 (arXiv v7 read; publisher's page not opened). Field: mathematics. No cited author matches the pull request's author. Lowest rung: Mathlib's `ArchimedeanClass`.

## Earlier remarks, one by one

The first round had no finding; its two passes gave four small corrections and three format notes.

| remark | state at this head | witness |
|---|---|---|
| pass a C01 and pass b N01: the `*Needs:*` lines of 2.2 and 3.3 name a whole layer | repaired (in the form pass b proposed) | 2.2: "LocalFieldsRamificationPartII §5.1 and LocalFieldsRamificationPartII Layer 5 (its section on overrings and convex subgroups)"; 3.3: "QuadraticFormInvariantsPartII §6.1 and QuadraticFormInvariantsPartII Layer 6 (its section on maximal subfields of henselian valuation rings)". The titles are those of `additions.json`; the ids §5.7 and §6.6 stand in the routes, the Dependencies paragraphs and the contracts. The section check passes with this form (output below). |
| pass a C02: `exists_growthLT_between` carries an implied hypothesis | repaired | Signature now `HasPropertyS K → ∀ {g h}, ¬GrowthLE h g → ∃ t, ¬GrowthLE t g ∧ ¬GrowthLE h t`. Recomputed: `max 2 |g| ≤ max 2 |h| ^ 1` or the reverse by linearity, so `¬ h ⪯ g` gives `g ⪯ h`; the two dropped conjuncts of the conclusion follow the same way. README 4.2(c) says the same ("written as the failure of h ⪯ g, which is the same as ⪯ is total (4.1(a))"). |
| pass b C01: "(a) and (b) together are" the Lean statement | repaired | README after 2.2(d): "The order isomorphism of (b), with the formula of O_Δ in (a), is `exists_orderIso_convexSubgroup_convexSubring` … The units and the maximal ideal of O_Δ, its two ends and the formula A ↦ v(A^×) of the inverse are not part of that statement." Both docstrings say "README 2.2(b), with the formula of `O_Δ` of 2.2(a)". |
| pass b C02: three roadmaps spoken of as existing | repaired | Summary: "the planned roadmaps on hyperfinite length categories and on global and local registers"; 2.3: "The planned roadmap ResolutionInPositiveCharacteristicPartIII"; Downstream consumers: "a planned roadmap" three times, and the entry of ResolutionInPositiveCharacteristicPartIII now says its scales "are the balls of the natural valuation of 2.3(b), as the comparison in 2.3 says". All three exist on the board as filed targets only (checked); the two consumers' filed texts do cite this roadmap. |
| pass b N02: 3.1 needs 1.1 | repaired | "*Needs:* 1.1; Mathlib `IsRealClosed`, …"; Layer 3 Dependencies: "3.1 needs 1.1, …". |
| pass a N01: bare section signs after a roadmap's name in Scope and ownership | repaired | "RealRootCountingAndIsolation §1.1", "SaturationAndQuantifierElimination §0.1 … SaturationAndQuantifierElimination §0.4", "LocalFieldsRamificationPartII §5.1 … LocalFieldsRamificationPartII §5.7", "MetricUltraproductsOfNormedRings §5.1 … §3.6 … §5.3" each with the name, and "NonstandardExtensionsAndTransfer §0.13". No "(§x)" after another roadmap's name remains. |

No repair introduced a new error: the changed Lean statement was recomputed on the hyperreals
(g = (n), h = (2ⁿ), t = (n^⌈log₂ n⌉)), on ℝ(t) (hypothesis true, (S) false, nothing asserted) and
on g = h (hypothesis false); the reworded sentences were read against the Lean file.

## C01 — The README says the Lean statement of 3.3(b) contains the inequalities ρ(x) − 1 < x < ρ(x) + 1, but the Lean clause asks only for some c ∈ C with c − 1 < x < c + 1

A reader who matches the paragraph after 3.3(e) to `maximal_subfield_isFieldOfRepresentatives`
expects the fourth conjunct to bound x by its own representative. It reads
`∀ x ∈ A, ∃ c ∈ C, c - 1 < x ∧ x < c + 1`, with c not tied to ρ(x): for the hyperreals, A the finite
elements, C = ℝ and x = 0.3, the witness c = 1 satisfies it while ρ(x) = 0.3. The sharper form does
not follow from the six conjuncts: the monotonicity conjunct only gives c − 1 ≤ ρ(x) ≤ c + 1, hence
|x − ρ(x)| < 2. The conjunct as typed is true and is what 3.3(b) states ("A is the convex hull of
C"), and the declaration's own docstring describes it correctly ("for some `c ∈ C`"); only the
README sentence is off. Smallest change, in that paragraph: "that every x ∈ A lies strictly between
c − 1 and c + 1 for some c ∈ C" in place of "the inequalities ρ(x) − 1 < x < ρ(x) + 1". If the
sharper form is wanted in Lean, the conjunct would be
`∀ x c, c ∈ C → x - c ∈ A.nonunits → c - 1 < x ∧ x < c + 1`, which the route proves
(|x − ρ(x)| < 1 by 2.1(c)).

## C02 — Proposition 3.5.7 of ADH stands in the References and is cited nowhere in the text

The References list "Theorem 3.5.4 and Proposition 3.5.7, p. 147"; Theorem 3.5.4 is used in 3.4,
Proposition 3.5.7 in no section. The filed text §6 (board issue 41518) gives it, as Proposition
3.5.7(ii), for the direction "real closed ⇒ intermediate value property" of the statement cited
from RealRootCountingAndIsolation §1.1; I opened it (ADH line 8058: for real closed K the map
x ↦ P(x) has the intermediate value property). The statement itself is carried as the citation of
RealRootCountingAndIsolation §1.1, so nothing is lost but the pointer. Smallest change: in the
Conventions bullet on the intermediate value property, after the sentence on
`Polynomial.exists_root_Ioo`, "(ADH, Proposition 3.5.7(ii), p. 147, for that direction)".

## N01 — One docstring line of `Suggested.lean` is 121 characters long

Line 57 ("subrings of `K`, under inclusion, by the map sending `Δ` to the ring `O_Δ` …") exceeds the
100 columns the rest of the file keeps; rewrap the docstring.

## Running tables

### Declarations of `Suggested.lean` and of the supplier units (no `variable`; every binder in the signature)

| declaration | context (from the elaborated type) | README | instances tried, values on each side | result |
|---|---|---|---|---|
| `exists_orderIso_convexSubgroup_convexSubring` | `K` with `Field`, `LinearOrder`, `IsStrictOrderedRing`; Δ a `TauCeti.ConvexSubgroup` (order-connected subgroup, ordered by inclusion) of `(Multiplicative (ArchimedeanClass K)ᵒᵈ)ˣ` | 2.2(b) with the formula of 2.2(a) | Orientation: `toValuation x ≤ δ` in `Multiplicative (…)ᵒᵈ` is mk x ≥ δ additively; x = 0 has value 0 ≤ δ, so 0 lies in every e Δ. K = ℝ: classes {0, ⊤}, one unit, one Δ, right side all of ℝ, one convex subring. ℝ(t): Δ = ⊥ gives {mk x ≥ 0} = O_fin, Δ = ⊤ gives K; 2 and 2. ℝ(t, w): 3 and 3. The membership clause fixes e | true as typed; equals the README sentence after 2.2(d) |
| `ordConnected_of_henselianLocalRing` | any ordered field, `O : ValuationSubring K`, `[HenselianLocalRing O]` | 3.2(d), (ii) ⇒ (i) | O = K: m = {0}, convex. ℤ_(p) ⊆ ℚ: p ≥ 1 in m, not convex; X² + X + p has residue roots 0, −1 with derivative ±1 and discriminant 1 − 4p < 0, so not henselian. Residue characteristic 2: 2X + 1 is 1 at both residue roots | true |
| `tfae_ordConnected_henselian_isSemireal_isRealClosed` | ordered, `[IsRealClosed K]` | 3.2(a) | O = K: four true. Real algebraic numbers, O over ℤ_(p): p ≥ 1 in m, residue characteristic p, 1 + (p − 1)·1² = 0 so not semireal: four false. O_fin of the real closure of ℚ(t): residue field the real algebraic numbers: four true. `IsSemireal` at the pin is "1 + s ≠ 0 for every sum of squares s", in a field the README's "−1 is not a sum of squares" | true |
| `maximal_subfield_isFieldOfRepresentatives` | ordered, real closed, `hA` convex, `hC : Maximal (· ⊆ A) C` | 3.3(b) | A = K: C = K, `A.nonunits` = {0} (its carrier is {valuation x < 1}, contains 0), six conjuncts hold. Third conjunct: c > c′ would give 0 < c − c′ ≤ (y − c′) − (x − c) ∈ m, so c − c′ ∈ m by convexity of m, against c − c′ a unit. Hyperreals, C = ℝ: ρ = st. Fourth conjunct: see C01 | true; README description of the fourth conjunct is C01 |
| `isRealClosed_germ` | `U : Ultrafilter I`, `[Field K₀] [IsRealClosed K₀]`, no order | 3.4 | Principal U: germs are K₀. ℚ along a nonprincipal U: semireal, no √2. The three fields of `IsRealClosed` at the pin (semireal; x or −x a square; odd `natDegree` has a root) each pass coordinatewise | true |
| `HasPropertyS` | def, `[Field K] [LinearOrder K]`, real body | 4.2 | ℝ, p_n = X − n: each finite part solved by N + 1, no common solution: fails. p_n = −1: premise false | as README |
| `hasPropertyS_germ` | `hU : ∃ n : I → ℕ, Tendsto n U atTop`, K₀ ordered | 4.2(b) | U = pure i₀: n(i₀) ≥ N for all N impossible, `hU` false, and ℝ fails (S): hypothesis needed. Hyperfilter, n = id | true |
| `GrowthLE` | def | 4.1 | `max 2 |h| ^ n` parses as (max 2 |h|) ^ n. n = 0 gives 2 ≤ 1, never. g = 3/2, h = 1/2: 2 ≤ 2¹ both ways. t ⪯ 2 in ℝ(t): t ≤ 2ⁿ never | as README |
| `exists_growthLT_between` | ordered, (S), `¬ GrowthLE h g` | 4.2(c) | Witness t = s_g^(N+1): s_gⁿ < t for n ≤ N, tⁿ = s_g^(n(N+1)) < s_h. Common solution has t > s_g ≥ 2, s_t = t. ℝ(t), g = 2, h = t: nothing between, (S) fails. g = h: hypothesis false | true |
| unit 5.7, `…LocalFieldsRamificationPartII.exists_orderIso_convexSubgroup_overring` | `V : ValuationSubring K`, any field; Δ in `ConvexSubgroup V.ValueGroupˣ`; target `Set.Ici V` | unit text | V = K: one unit, `Set.Ici K` = {K}. ℤ_(p) ⊆ ℚ: Δ = 1 gives {|x| ≤ 1} = ℤ_(p), whole group gives ℚ; even powers of |p| (not convex) also give ℚ. ℚ_p((t)) composite with v(t) = (1, 0), v(p) = (0, 1) as §5.1 has it: units of ℚ_p[[t]] have values (0, k) | true |
| unit 6.6, `…QuadraticFormInvariantsPartII.bijective_residue_iff_maximal` | `[HenselianLocalRing O] [CharZero (ResidueField O)]`, `hC : C ⊆ O` | unit text | O = K, characteristic 0: bijective iff C = K iff maximal. ℚ((t)): C = ℚ, both sides true. ℚ[x] localised at x² − 2: ℚ maximal, not onto ℚ(√2), ring not henselian. 𝔽_p(s)[[t]]: a maximal C ⊇ 𝔽_p(s^p + t) has no element of residue s (y^p = s^p + t impossible, p-th powers being series in t^p) | true; both hypotheses needed |

### README targets

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: order of v | ℝ(t), t above ℝ | |1| ≤ 1·t so mk t ≤ mk 1; t ≤ n·1 never, so mk t < 0; mk(1/t) = −mk t. ADH line 4627 has [a] ≤ [b] iff |a| ≤ n|b|, then reverses | agrees with `ArchimedeanClass.mk_le_mk` | none |
| Conventions: countable incompleteness | principal U; nonprincipal U on ℕ | pure i₀: no n tends to infinity; ℕ: n = id. If A_k ∈ U with ∩A_k ∉ U, n(i) = least k with i ∉ A_k tends to infinity on the complement of ∩A_k | equivalent as stated | none |
| 1.1(a), (b), (c) | ℝ; ℚ(t); real closure of ℚ(t) | Γ = {0}; Γ = ℤ·v(t), t no square; Γ = ℚ·v(t). (c): t ∉ O_fin, so t above 1 in `ValueGroup` (x ≤ y iff x/y ∈ O_fin) while v(t) < 0 | true, order reverses | none |
| 1.2(a), (b) | ℝ(t); ℚ(t) | st(t)·st(1/t) = 0·0 ≠ 1 = st(1), so (b) only on O_fin; on ℚ(t) the image of st is ℚ. `stdPart_eq_zero`: st x = 0 iff mk x ≠ 0, also off O_fin | true | none |
| 2.1(a)–(e) | ℤ ⊆ ℚ; O = K; ℤ_(p); ℝ(t) | [0, 1] ⊄ ℤ; m = {0}, six conditions of (b) hold; π(0) ≤ π(1) ≤ π(p) = 0 forces 1 = 0 in 𝔽_p; b = p/q with deg p > deg q has ct ≤ |b| for a rational 0 < c below half the leading ratio | true, both directions of each equivalence | none |
| 2.2(a)–(d) | Δ = 0; Δ = Γ; ℝ(t, w), Δ = {0} × ℤ; 2ℤ·v(t) in ℝ(t) | O_fin; K; (−1, 0) < (0, −n) in ℤ² lexicographic, k_Δ = ℝ(t̄) with value group ℤ ≅ Δ; the non-convex subgroup gives K and v(K^×) = Γ | true; convexity needed for injectivity | none |
| 2.3(a)–(d) | g = 0; |g| < 2, g ≠ 0; R = 0; y = 0 and x = 0 in (d); finite g in (c) | s = 2, P_0 = O_fin, m_0 = m_fin; v(s_g) = 0 = min(v(g), 0); O(0) = o(0) = {0} = Mathlib's values at ⊤ (the additive forms of `MulArchimedeanClass.closedBallSubgroup_top` and `ballSubgroup_top`), not a ring and v(0) ≠ 0; x ≼_g 0 iff x = 0, x ≺_g 0 never, 0 ≺_g y iff y ≠ 0; closed balls O(2^(−n)) = O_fin ≠ m_fin | true | none |
| 3.1 | ℚ with ℤ_(p); real algebraic numbers over ℤ_(p) | ℤ not divisible; value 1/n of the real n-th root of p, group ℚ | true | none |
| 3.2(b) | f = X² − (2 + t), a = √2 in the real closure of ℚ(t); f(a) = 0 | δ = t/√2; f(a ± eδ): at least |f(a)|/2 and at most −|f(a)|/2; b − a = t/(b + a) < t/(2√2) < t/√2; b = a | true (for e = −1 the sign pattern is the reversed one, covered by −f) | none |
| 3.2(d) | ℚ(s) with s − √2 a positive infinitesimal; ℚ; ℝ(x) with ℝ[x] localised at x | s² − 2 = (s − √2)(s + √2) infinitesimal, π(s)² = 2, no root of X² − 2 in ℚ(s); k = ℚ; k = ℝ and x ≥ 1 in the maximal ideal | the three failures hold | none |
| 3.3(a)–(e) | A = K; ℚ(s) ↪ ℝ((t)); real closure of ℝ(t), r + t; ℚ((t)); real closure of ℚ(t) | C = K; O_fin is the (s² − 2)-adic ring, residue field ℚ(√2), only subfield ℚ; ℚ(r + t) ⊆ O_fin, C′ ≠ ℝ; ℚ maximal, onto k, not real closed; the real algebraic numbers are the only maximal subfield | true | C01 (wording about the Lean) |
| 3.4 | principal U; ℚ | K₀; semireal without √2 | true | none |
| 4.1(a)–(c) | archimedean K; ℝ(t); ℝ(t, w); 3/2 and 1/2; γ ≠ 0 in the surjectivity of (b) | 1, 2, 3 classes; classes of ℤ²: ⊤ ← [2], mk(0, 1) ← [t], mk(1, 0) ← [w], order reversed; both capped at 2; v(y) = −|γ| < 0 forces |y| ≥ 2. (c): OAI26lib NSA/Scale.lean lines 27–28 (the setoid), 50 (below the horizon), 73–75 (representative, 2 at ⊥), 110 (order) | true | none |
| 4.2(a)–(c) | ℝ; ℝ(t); hyperreals with (n), (2ⁿ), (n^⌈log₂ n⌉); H finite; (a_N + b_N)/2 | fails (S); [2] < [t], nothing between; k < ⌈log₂ n⌉ and k⌈log₂ n⌉log₂ n < n for large n; no class below [H]; a_n ≤ a_N < midpoint < b_N ≤ b_n for n ≤ N | true | none |
| unit 5.7 | as in the table above; route recomputed | x ∈ S: unit of S (value in Δ_S) or in m_S ⊆ m_V (value < 1 ∈ Δ_S); δ′⁻¹ ≤ |x| ≤ δ gives |x| ∈ Δ by convexity; 1 < |x| ≤ δ gives |x| ∈ Δ (the coarsening bullet) | true | none |
| unit 6.6 | as above; route recomputed | residue injective on subfields of O; transcendental residue gives C(x) ⊆ O; monic lift of a separable minimal polynomial has a root y ∈ O with the given residue, C[y] a field in O | true | none |

### Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | LocalFieldsRamificationPartII §5.1 | main, `### 5.1 Composed valuations and coarsening chains` | yes: composite V ∘ R, its residue field, U ⊆ V recovered as a composite, exact sequence with convex kernel | |
| 2.2 | LocalFieldsRamificationPartII Layer 5 (its section on overrings and convex subgroups) | main has `## Layer 5: composition and finite height`, last unit the bold label 5.6; the section is the unit 5.7 this package adds (`additions/lfr2-overrings-convex-subgroups.md`); no 5.7 on main or at an open head | yes, in the unit: overrings ↔ convex subgroups, inverse formula, units, maximal ideal, two ends | title as in `additions.json` |
| 3.2 | RealRootCountingAndIsolation §1.1 | main, `### 1.1 The intermediate value property` | yes: real closed iff intermediate value property (form f(a)f(b) < 0); the one ordering, as a prose target | the README notes the change of form |
| 3.3 | RealRootCountingAndIsolation §1.1 | same | yes | |
| 3.3 | QuadraticFormInvariantsPartII §6.1 | main, `### 6.1 Coefficient fields` | yes: section of the residue map for henselian valuation rings of residue characteristic zero; every coefficient field relatively algebraically closed in K | |
| 3.3 | QuadraticFormInvariantsPartII Layer 6 (its section on maximal subfields of henselian valuation rings) | main's Layer 6 ends at `### 6.5`; the section is the unit 6.6 this package adds (`additions/qfi2-maximal-subfields-coefficient-fields.md`); no 6.6 on main or at an open head | yes, in the unit: coefficient field iff maximal subfield; every subfield in one | title as in `additions.json` |
| 4.2 | SaturationAndQuantifierElimination §0.1 | main, `### 0.1 Definition` | yes: for κ ≥ ℵ₀ a finitely satisfiable partial type over fewer than κ parameters is realised | |
| 4.2 | MetricUltraproductsOfNormedRings §5.1 | open head, `### 5.1 A diagonal choice`; directly before this roadmap in the merge order | yes: filter l, n → ∞ along l, nonempty X_i, P_m(i) decreasing in m and nonempty for l-most i | same hypotheses as the route uses |
| unit 5.7 | LocalFieldsRamificationPartII §5.1 | main | yes: the convex kernel of Γ_V → Γ_S | supplier's own section |
| unit 6.6 | QuadraticFormInvariantsPartII 6.1 | main | yes: coefficient fields; its Check has ℚ(s) and ℚ(s + t) in ℚ(s)((t)) | supplier's own section |

Prose comparisons opened as well, each saying what the README says of it:
MetricUltraproductsOfNormedRings Conventions ("Countably incomplete filters"), §3.6 and §5.3 at its
open head; SaturationAndQuantifierElimination §0.4; AxKochenErshov Layer 4 (first item);
NonstandardExtensionsAndTransfer §0.13 and §4.7(c) at its open head;
Completed/RealAlgebraicGeometry Layer 1 ("Polynomial signs over real closed fields");
UniformQuantifierEliminationForRealClosedFields.

### Checks run

Dependency check:

    depcheck: 121 roadmaps, 553 edges, 0 problem(s)

No UPWARD, CYCLE or `moved:` line. The merge order has MetricUltraproductsOfNormedRings,
ValuationsOfOrderedFields, NonstandardExtensionsAndTransfer in this order; the last is named only
as a consumer and in comparisons.

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (#7675 at bab5dad)
    sections: 0 finding(s) against 658204c594ce (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 9 of `Suggested.lean` and 2 of the supplier units, against their recorded
  elaborated types; no binder lost, no `set_option`, no sorry'd data, `theorem` throughout,
  imports by module.
- Headline theorems of the Summary: the convex subrings as the coarsenings (stated); henselian ⇒
  convex in every ordered field and the four equivalent conditions over a real closed field (both
  stated); maximal subfields as fields of representatives (stated; order through the retraction,
  as the module docstring says); real closed ultrapowers, (S) for ultrapowers, density of growth
  classes (all stated). None goes through a stand-in. The existence part 3.3(a) is one application
  of Zorn's lemma and is rightly absent. Padding: none (the pins have no convex subring other than
  the finite elements, no real closedness of germs — Mathlib's file on real closed fields still
  lists the hyperreals as to do —, no overring correspondence, no coefficient-field criterion).
- Targets read: 11 sections with 33 lettered statements and the two unlettered ones of 3.1 and
  3.4, and the 2 supplier units.
- Library names: the names of the needs lines and contracts looked up at the pins, among them
  `ArchimedeanClass.archimedean_of_mk_eq_mk`, `mk_antitoneOn`, `closedBallAddSubgroup` and
  `ballAddSubgroup` (made by `to_additive`; ⊥ at ⊤), `FiniteArchimedeanClass.closedBall` and
  `ball` (submodules over archimedean scalars), `ArchimedeanClass.FiniteElement` (the type of the
  valuation subring of `addValuation`), `stdPart` and its nine lemmas, `IsRealClosed` with its
  two fields and `of_linearOrderedField`, `Filter.Germ.instField`, `instLinearOrder`,
  `instIsStrictOrderedRing`, `coe_pos`, `const_lt_iff`, `ValuationSubring.nonunits`, `mapOfLE`,
  `idealOfLE`, `primeSpectrumOrderEquiv`, `zorn_le_nonempty₀`, `Subfield.mem_iSup_of_directed`;
  Tau Ceti `Polynomial.exists_root_Ioo` (p(a) < 0 < p(b), a < b), `TauCeti.ConvexSubgroup`
  (order-connected subgroup), `closure`, `mem_closure_singleton`, `quotientLinearOrder`,
  `quotientMk_monotone`, `Valuation.coarsenByUnits` (target `WithZero (Γ₀ˣ ⧸ H)`),
  `ValuationSubring.convexKerMapOfLE`, `FirstOrder.Language.IsSaturated`. All present with the
  stated meaning.
- Locators verified: 18 into ADH (§2.4 pp. 83–84 and p. 85; Lemmas 3.1.4, 3.1.5 p. 98; Proposition
  3.3.8, Lemma 3.3.9 p. 117, proof p. 118; §3.4 p. 134; Theorem 3.5.4, Proposition 3.5.7 p. 147;
  Lemmas 3.5.10, 3.5.11 p. 148; the remarks, the Example and Lemma 3.5.14 p. 149; Theorem 3.5.16,
  Corollary 3.5.17 p. 150; Theorem B.7.7 p. 646), printed pages read from the running heads; 3
  files of OAI26lib (NSA/Coefficient.lean, NSA/Scale.lean, NSA/Between.lean), each containing what
  the README says of it.
- Checks tested: 40 of the README and 7 of the units, recomputed; none false, none vacuous. The 8
  worked examples agree with the theorems of their layers.
- Sibling citations checked: 8 on `*Needs:*` lines, 2 of the units, 8 prose comparisons.
- Ownership: searched main and the open heads by object (convex subrings of ordered fields, fields
  of representatives, real closed ultrapowers and hyperreals, property (S), the Lean names). The
  only second statement is NonstandardExtensionsAndTransfer §0.13, later in the merge order, which
  the README records and which names this roadmap as the place of those facts. No declaration
  shares a fully qualified name with another roadmap (`Group.GrowthLE` of GrowthOfGroups is another
  name and object).
- Supplier units: 5.7 is the next free id of LocalFieldsRamificationPartII Layer 5, in the form of
  its last unit (a bold label), in that roadmap's multiplicative notation; 6.6 the next free id of
  QuadraticFormInvariantsPartII Layer 6 (a `###` heading opening "State …", as 6.1 and 6.5 do).
  Neither id is mentioned in its supplier on main. Both are stated at the supplier's generality,
  carry a needs line and their route, no record line and no gap wording, and cite ADH only at
  locators this README's References give.
- Policy: no machine path, pull-request number, process narrative, `lemma` or gap wording in the
  README, the Lean file or the units; the pull request changes only the package folder.
- Fidelity: the filed text §§1–10 (board issue 41518) are carried in 1.1–4.2: §1(b), (c) as
  1.1(a), (b); §6(a) as the citation of RealRootCountingAndIsolation §1.1 in the Conventions and
  3.2(d); §6(b) as 3.1; the real closedness of §10(b) also as 3.4, for every ultrafilter, with the
  filed statement kept in 4.2(b); the addition the filed §8 writes for QuadraticFormInvariantsPartII
  §6.1 is the unit 6.6; the filed citations MetricUltraproductsOfNormedRings §§3(d), 6, 7 follow
  that text to §3.6, its Conventions with §5.1, and §5.3. All statuses (complete routes) are
  carried as targets to prove. The end goal of the filed motivation opens the Summary.

Filed text: 10 sections compared; departures: none

## Not verifiable

- Elaboration of `Suggested.lean` and of the two unit declarations inside their suppliers' files:
  no Lean is run in this pass. Read against the pins, every name they use exists; the unit 5.7
  brings its own import line, and the file of QuadraticFormInvariantsPartII imports Mathlib.
- The Princeton edition of ADH and the publisher's page: page numbers are those of arXiv v7, as
  the README says.
- Four files of OAI26lib (Trop/Defs.lean, Trop/Basic.lean, NSA/StdPart.lean, NSA/Residue.lean)
  were not opened again in this pass; both first-round passes opened them.
- HyperfiniteLengthCategoriesPartII, GlobalAndLocalRegistersPartII and
  ResolutionInPositiveCharacteristicPartIII exist on the board as filed targets only; the
  sentences about them were checked against those filed texts.

## Source issues

- none

## For the human reviewers

- **Scope.** Growth classes, property (S) and their density are carried only by OAI26lib (machine-written, not refereed; `sources.toml` says so); maintainers' decision 1 is applied to them. The other headlines are in ADH (Princeton University Press, 2017).
- **Ownership.** NonstandardExtensionsAndTransfer (open pull request, next in the merge order) states in its §0.13 the facts of 2.1(a)–(d) and 1.2(b) itself and names this roadmap as their place; it does not yet cite this roadmap's sections.
- **Licence.** README 2.3(d) and 4.1(c) describe the relations and scales of OAI26lib (Apache-2.0 per `sources.toml`); no declaration of `Suggested.lean` agrees in name and statement with one of the files opened.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "8ed11a7cd34e78c8173c3a58700740f8587c0d27", "job": "RT-ValuationsOfOrderedFields~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
