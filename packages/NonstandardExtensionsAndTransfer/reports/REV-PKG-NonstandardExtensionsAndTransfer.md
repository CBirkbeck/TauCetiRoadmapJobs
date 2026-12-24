<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44570#issuecomment-8025701174 -->
Review (claude) of 942c40e

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (GN, DGL, ADH), none shared beyond standard terms and what the mathematics forces; largest share GN, 19 of 37 printed-source locators (DGL 15, ADH 3); contents compared with GN and DGL: independent (GN treats the standard part first and overflow after saturation, DGL hyperfinite sets before overflow; here 3.4 precedes 3.5, standard parts come last, and the order is forced by the *Needs:* lines 2.3 → 3.4, 3.5 → 3.6, 4.7 → 4.8 → 4.9, 3.4 and 3.5 → 5.10).

**Research link:** The targets are the ultrapower toolkit (transfer, overspill, saturation, hyperfinite sets, standard part) that Di Nasso, Goldbring and Lupini (2018) use for Ramsey theory and combinatorial number theory, and 0.13 is the convex-valuation setting of Aschenbrenner, van den Dries and van der Hoeven (2017); this rests on the README's sources, read at their locators.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the residue laws of 5.11 with null sets, which the README calls its own and whose analogues are in the OpenAI collection. The other headlines are stated in DGL (arXiv:1709.04076v2, read; Springer LNM 2239, 2019, per the manifest, publisher page not opened) and GN; field: mathematical logic; no author match.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false, vacuous or unsupported statement, no departure from the filed text, no upward or cyclic supply, and `Suggested.lean` elaborates at the pins with `sorry` as its only warning and survives the one-tactic probe on all ten theorems. Every sampled locator in GN, DGL and ADH holds at the printed page, and every cited Mathlib, Tau Ceti and supplier-roadmap item resolves. There are three small corrections and two format notes, none blocking, and one question for the author.

No findings.

## C01 — The Check "Nonempty carriers" of 1.1 exhibits no failure, because for an ultrapower Łoś's theorem holds with an empty carrier as well

A reader takes the Check to say that statement (a) needs nonempty carriers. It does not: if `M_s` is empty and I is nonempty, the carrier `M_s^I/U` is empty too, `∃v_s ψ` is false on both sides, and the set J of indices with a witness is empty, so the choice step is never reached. What needs nonempty carriers is the route, where the one-sorted presentation extends each function off its sorts by a fixed value of the value sort (Conventions, "Many-sorted structures"), and Mathlib's ultraproduct theorem, whose factors may differ. Say that in the Check ("needed by the one-sorted presentation and by Mathlib's theorem for ultraproducts with varying factors; for an ultrapower (a) itself holds with an empty carrier"), or replace it by a Check that can fail.

## C02 — Six hypotheses of `Suggested.lean` are not needed for the statements they stand in

The hypothesis `hX : (hyperfiniteSet U S).Nonempty` of `stdPart_hsum_linear`, `stdPart_hsum_mono`, `stdPart_hsum_sq_le`, `residue_hsum_le_of_null` and `exists_null_of_hsum_mem_nonunits` can be dropped: if `[S]` is empty then `S(i) = ∅` for U-most i, every `hsum U S _` is 0, and the five conclusions read `|0| ≤ C·0` and `st 0 = st a · 0 + st b · 0`; `0 ≤ 0`; `0² ≤ 0·0`; `0 ≤ 0`; and the empty germ of sets for `ν`. Likewise `[Infinite K]` in `nonempty_iInter_of_isGood`: for finite K the hypothesis `hfip` at the set of all indices is the conclusion. They agree with the README's standing assumptions (5.11 takes X nonempty so that a bound C exists; 4.8 takes κ infinite), so nothing is wrong; an implementer may drop them, or a clause in the docstrings may say they are kept to match the README.

## C03 — The first sentence of "Downstream consumers" names HyperfiniteLengthCategories Parts I–VI as citing this roadmap, but the bullets, and the filed texts of those parts, give Parts I, II, III, V and VI

The bullets under the sentence are right (Part I; Parts II, III, V and VI); the filed text of Part IV does not mention this roadmap. Write "Parts I–III, V and VI" in the opening sentence.

## N01 — In §2.3(a), last sentence, "When T ⊆ B with B nonempty" should read "When the T(i) are subsets of a nonempty B" (T is a family of subsets, `[T] ⊆ *B`).

## N02 — The manifest entry of ADH lists 5.11 under `cited_for`, but 5.11 cites ADH only through §0.13; the README's ADH locators are all in 0.13.

## Questions for the author

- §1.1(e) puts the latest coordinate outermost, and its Check pins that (`x(0) > x(1)` for V-most x when C = {0 < 1}). The package report's own "Doubts about the filed text" says the triage of HyperfiniteLengthCategories paraphrases the other nesting. The two are not interchangeable for infinite C (the reverse of an infinite well-order is not a well-order). I could not find in that consumer's filed text a passage that fixes the direction it uses. Which one does it need? The statement here is as filed and is true as it stands.

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.13(a) convex ⇔ [0,1] ⊆ A; valuation ring | K = ℚ; ℤ_(2) ⊂ ℚ; a ≤ x ≤ b | ℚ: all finite, only convex subring ℚ. ℤ_(2): 1/2 ∈ [0,1] ∖ ℤ_(2), so not convex. t = (x−a)/(b−a) ∈ [0,1], x = a + (b−a)t ∈ A | holds | none |
| 0.13(b) m_A ⊆ (−1,1), convex | A = K; ℤ_(p) | m_K = {0}; p ∈ m, p ≥ 1 contradicts (b), consistent with non-convexity | holds | none |
| 0.13(c) order on k_A | ℝ(t), 0 < t < every real r > 0, x = −t | π(−t) = 0 = π(0); rule of (c): −t ≤ 0 ✓; "π(x) ≥ 0 iff x ≥ 0" would fail at −t | holds; Check discriminates | none |
| 0.13(d), 5.11(f)(4) and its Check | A = finite elements ⊆ A′ = P_N, w = 1/N on {1..N}, point {1} | I(1_{1}) = 1/N: infinitesimal, so null at A; 1/N a unit of P_N, so not null at A′. m_(A′) ⊆ m_A, converse of (4) fails | holds | none |
| 0.13 ring at a scale | \|g\| ≥ 2 | \|x+y\| ≤ 2\|g\|^max ≤ \|g\|^(max+1) uses \|g\| ≥ 2; g finite ⇒ P_g = finite elements since 2^n ≤ \|g\|^n | holds | none |
| 1.1(a) Łoś; one-sorted presentation | infinitely many sorts, U countably incomplete; empty carrier; reduced power of (ℕ, even) along cofinite filter | ultrapower of the disjoint union has elements in no sort (x(i) in sort s_i); the README correctly takes the part cut out by the sort predicates, closed under the extended functions. Empty carrier: (a) still true (C01). Cofinite filter: neither evens nor odds cofinite, (a) fails for "not even" | holds | C01 |
| 1.1(c), (d) | I a point; I′ a point; p = r∘h on a member of U | d bijective, inverse x ↦ x(i₀); [y∘p] = [(y∘r)∘h] so N_p ⊆ N_h | holds | none |
| 1.1(e) and `exists_ultrafilter_wellOrderedProduct` | C = ∅; C = {0<1} with V = {S : W₁-most a₁, W₀-most a₀, (a₀,a₁) ∈ S}; C = ω (limit along tails) | C = ∅: product a point. C = {0<1}, c = 1: both sides "W₁-most a₁, W₀-most a₀, p(a₁,a₀)"; c = 0: both "W₀-most a₀, p(a₀)". W nonprincipal on ℕ: x(0) > x(1) V-most. Route facts (i)–(iii) rechecked at successor and limit c | holds | none |
| 1.2(d) and `const_surjective_nat_iff` | U principal; U nonprincipal on ℕ; ⇐ direction via n(i) = least n with i ∉ S_n | principal: [x] = d(x(i₀)); nonprincipal: [i ↦ i] ≠ *n; if S_n ∈ U with ⋂ ∉ U, {n(i) = k} ⊆ S_kᶜ ∉ U so [n] ∉ d(ℕ) | holds both directions | none |
| 1.2(b), (c), (e) | A finite; S ≠ T on a member of U | finite A: one of k sets {x = a_j} in U, d onto; symmetric-difference witness lies in exactly one of ext[S], ext[T] | holds | none |
| 1.14(a)–(d) | identity of 𝔉; image of the diagonal in *𝔉 | internal = all subsets, hyperfinite = finite, sums finite; not proper. (b): *ι(N) = e(a) forces N = e(m) or contradicts "ι(k) ≠ a" | holds | none |
| 2.3(a)–(e) | U principal; N = [i ↦ i]; infinitesimals | principal: every subset internal, (e) needs countable incompleteness. {0..N} internal, not standard (S would be ℕ, N+1 ∈ *S). sup s of infinitesimals: s > 0, 2ε ≤ s gives s/2 an upper bound | holds | N01 |
| 3.4(a) and `overspill` | U principal, B = ℕ; C = {N : {0..N} ⊆ B} | principal: *ℕ = ℕ, no infinite N, hypothesis `hU` excludes it. C ⊇ ℕ internal ⇒ infinite element | holds | none |
| 3.4(b)–(e) | B ∩ ℕ = ∅; X = *ℕ, F = n on ℕ, 0 elsewhere; U countably complete, X = ℕ, F(n) = n | min B and min B − 1 infinite; external F: finite values, no bound; countably complete: (e) fails, so the standing hypothesis of 3.4 is needed and 5.15 lists (e) under "proper" | holds | none |
| 3.5(a)–(e) | X = ∅; U principal; X = [i ↦ {1..i}] | \|∅\| = 0; principal: hyperfinite = finite; \|X\| = [i ↦ i] infinite; \|{N..M}\| = M − N + 1 | holds | none |
| 3.6(a)–(d) and `hsum` | ∅; g(n) = n², N = 3; n/N on {1..N}; germ-level `rfl` in a scratch file | 0; 1+3+5 = 9 = 3²; average (N+1)/(2N), st = 1/2; `hsum U ↑S ↑F = ↑(fun i => ∑ a ∈ S i, F i a)` by `rfl` | holds | none |
| 4.7(a) and `countable_saturation` | U principal, X_n = {m ≥ n}; A empty; sets {0 < x < 1/n} | principal: FIP, empty intersection, excluded by `hU`; A empty: `hfip 0` false; positive infinitesimal obtained. MetricUltraproductsOfNormedRings §5.1 hypotheses (n → ∞ along U, P_m decreasing, nonempty U-mostly) all supplied | holds | none |
| 4.8, `IsGood`, `nonempty_iInter_of_isGood` | K finite; s = ∅; κ ≤ κ′; nonprincipal U on ℕ, κ = 𝔠 | finite K: conclusion is `hfip univ` (C02); f(∅) = I and the `s.Nonempty` guard make the ∅ case harmless; G_α ↦ g(s) = ⋂ G_α is a multiplicative refinement, so the form equals Keisler's; route: s_i finite since i ∉ J_k for some k. #*ℕ ≤ 𝔠, sets *ℕ ∖ {x}: FIP, empty intersection ⇒ not 𝔠⁺-good | holds | C02 |
| 4.9(a)–(d) | X ≠ ∅ = Y, X_0 = ∅; X = *ℕ, X_0 = ℕ; N_m infinite | no map X → Y, so the added condition is needed (GN's statement lacks it); H = {0..N}; sets {m ≤ N ≤ N_m} have FIP | holds | none |
| 5.10(a)–(d) | [i ↦ 2 + 1/(i+1)]; [i ↦ i]; ε > 0 infinitesimal; U principal, F(n) = −1/(n+1) on ℕ; F(n) = n/N | 2; 0 (Mathlib `stdPart_eq_zero : stdPart x = 0 ↔ mk x ≠ 0`); st ε = st 0 with ε > 0; sup 0 not attained; sup 1 attained at N | holds | none |
| 5.11(a)–(c) and `stdPart_hsum_linear`, `_mono`, `_sq_le` | w = 1, F = 1/N on {1..N}; w = 1/N, F(1) = N; X = ∅; `a • F` and `↑C` in scratch | I(F) = 1 with st F = 0: finite mass needed (`hm`); I(F) = 1 with st F = 0: real bound needed (`hF`); X = ∅: all sums 0 (C02); `↑a • ↑F = ↑(fun i => a i • F i)` and `↑r = Germ.const r` by `rfl` | holds; Lean = README | C02 |
| 5.11(e)–(g), `residue_hsum_le_of_null`, `exists_null_of_hsum_mem_nonunits` | A = ⊤; A = finite elements; c = I(F) = 0 and c > 0; K without square roots | A = ⊤: nonunits = {0}, I(1_N) = 0 forces w = 0 on N, conclusion I(F) ≤ I(G) ✓. c > 0: b = √c ∈ m_A, b·I(1_N) ≤ b², N null, F ≤ b off N. `x ∈ A.nonunits ↔ A.valuation x < 1` by `Iff.rfl`, so nonunits ⊆ A is the maximal ideal. (g) restricts (2)–(3) to fields with square roots: sufficient | holds | none |
| 5.12(a)–(c) | finite X; evens in {1..N}; r ∈ [0,1] | #(A∩X)/#X; ⌊N/2⌋/N within 1/N of 1/2; M = ⌊r\|X\|⌋, M/\|X\| ∈ (r − 1/\|X\|, r] | holds | none |
| 5.15(a)–(d) | trivial extension; ℵ₁-saturated ⇒ proper; internal choice in 𝔐 | trivial: 3.4(a) fails for B = ℕ, ℕ internal, so (b) needs properness; sets {n ≥ m} give an infinite element; internal choice transfers as one sentence of 𝔉 (true by the axiom of choice) | holds | none |

Context and binders: every declaration of `Suggested.lean` carries its binders in its own signature (no `variable`); the sixteen elaborated types were compared with the README statements, none lost a hypothesis.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes, at its open head | yes: countably incomplete ⇔ some n : I → ℕ tends to infinity ⇔ not a `CountableInterFilter`; principal and countable-set cases | also used by the Conventions |
| 4.7 | MetricUltraproductsOfNormedRings §5.1 | yes, at its open head | yes: filter l, n → ∞ along l, nonempty X_i, P_m(i) decreasing and nonempty l-mostly ⇒ a family in every P_m l-mostly | nonempty X_i is met (A ∈ 𝒮 nonempty; in Lean forced by `hfip`) |
| 4.7 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes | the map ν |
| 4.8 | LengthSpacesAndPointedLimitsDictionary §1.7 | yes | yes: a decreasing sequence of members with empty intersection | |
| 5.10 | MetricUltraproductsOfNormedRings §3.1 | yes | yes: a real family bounded U-mostly has exactly one limit along U | |
| 5.10 | MetricUltraproductsOfNormedRings §3.5 | yes | yes: along a countably complete U every family is bounded U-mostly and the norm is attained | gives "tends to 0 ⇒ vanishes U-mostly" |

Compared, outside the *Needs:* lines, and resolved on main: SaturationAndQuantifierElimination §§0.3 and 0.4 (elementary chains; Keisler's theorem with `¬ CountableInterFilter U`), MeasurableCardinalsAndUltrapowers §2.1 and Layer 4; and at its head MetricUltraproductsOfNormedRings §§3.6 and 5.3.

Dependency check: `depcheck: 109 roadmaps, 499 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)` (CYCLE, UNRESOLVED, HELD, NO-NEEDS and UNSECTIONED all clear); it read LengthSpacesAndPointedLimitsDictionary and MetricUltraproductsOfNormedRings at the heads of the open pull requests that add them. Both suppliers stand directly before this roadmap in the merge order.

## Duplication audit

Searched the pinned Mathlib and Tau Ceti by object (many-sorted logic, internal sets, overspill, hyperfinite sets and sums, good ultrafilters, countable saturation of germs, convex valuation subrings, surjectivity of `Germ.const`): nothing found. Tau Ceti's `FirstOrder.Language.IsSaturated` (`TauCeti/ModelTheory/Saturation/Basic.lean`) is saturation for complete one-types of one-sorted structures, another notion, owned by SaturationAndQuantifierElimination. Searched all roadmaps on main and at the open heads for overspill, hyperfinite sums, the internal definition principle, good ultrafilters and convex subrings: no other roadmap states them. The package adds no unit to another roadmap; the one planned statement (convex subrings) is §0.13 of this roadmap, which says where it belongs; ValuationsOfOrderedFields exists only as a filed text on the board, with no README and no place in the merge order, so stating 0.13 here is the rule for a notion needed from a later roadmap.

Overlap check: read MetricUltraproductsOfNormedRings, MeasurableCardinalsAndUltrapowers, SaturationAndQuantifierElimination, TransitiveModelsAndAbsoluteness; nothing shared (Keisler's theorem: SaturationAndQuantifierElimination §0.4, of which §4.7(a) is stated as a case with its own direct route; the ultrapower of the universe and iterated ultrapowers: MeasurableCardinalsAndUltrapowers; metric ultraproducts, the diagonal choice and saturation for norm conditions: MetricUltraproductsOfNormedRings; countable incompleteness: LengthSpacesAndPointedLimitsDictionary §1.7).

## Headline theorems and padding

Headlines of the Summary: Łoś's theorem for many-sorted structures (not statable: no many-sorted first-order logic at the pins, confirmed by search; named in the module docstring with its reason); properness (`const_surjective_nat_iff`) and countable saturation (`countable_saturation`); overspill (`overspill`); standard parts and residues of hyperfinite sums (`stdPart_hsum_linear`, `stdPart_hsum_mono`, `stdPart_hsum_sq_le`, `residue_hsum_le_of_null`, `exists_null_of_hsum_mem_nonunits`). Also stated: `exists_ultrafilter_wellOrderedProduct`, `nonempty_iInter_of_isGood`. One-tactic probe on a scratch copy, all ten theorems, with `rfl`, `simp`, `infer_instance`, `simp` with the six definitions unfolded, `simp_all` and `exact?`: none closes. No padding. All sixteen backticked names the README gives as its own are declared; all six definitions have real bodies; no `set_option`, no sorried data.

## Copyright, licences and scope

Source independence: 14 passages compared with 3 sources (GN, DGL, ADH), none shared beyond standard terms and what the mathematics forces; largest share GN, 19 of 37 printed-source locators (DGL 15, ADH 3); contents compared with GN and DGL: independent (GN treats the standard part first and overflow after saturation, DGL hyperfinite sets before overflow; here 3.4 precedes 3.5, standard parts come last, and the order is forced by the *Needs:* lines 2.3 → 3.4, 3.5 → 3.6, 4.7 → 4.8 → 4.9, 3.4 and 3.5 → 5.10).

Research link: The targets are the ultrapower toolkit (transfer, overspill, saturation, hyperfinite sets, standard part) that Di Nasso, Goldbring and Lupini (2018) use for Ramsey theory and combinatorial number theory, and 0.13 is the convex-valuation setting of Aschenbrenner, van den Dries and van der Hoeven (2017); this rests on the README's sources, read at their locators.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by…") meets the published-mathematics test for the residue laws of 5.11 with null sets, which the README calls its own and whose analogues are in the OpenAI collection. The other headlines are stated in DGL (arXiv:1709.04076v2, read; Springer LNM 2239, 2019, per the manifest, publisher page not opened) and GN; field: mathematical logic; no author match.

## Verified sound

- Elaboration: `lake env lean` on `packages/NonstandardExtensionsAndTransfer/Suggested.lean` from the content repository: ten `declaration uses sorry` warnings and nothing else.
- Sources, sampled sections 0.13, 1.1, 1.2, 1.14, 2.3, 3.4, 3.5, 3.6, 4.7, 4.8, 4.9, 5.10, 5.11, 5.12, 5.15: GN p. 4 after (NS4) (GN line 157), Theorems 1.11, 2.19 (GN line 669, p. 16), §8.1 pp. 47–48 (GN line 2004), Lemmas 8.6–8.7 and Definition 8.8 p. 49, Example 8.9 and Theorem 8.11 p. 50, Definitions 8.14–8.15 and Exercise 8.16 p. 51, Definition 8.17, Exercise 8.19 and Theorem 8.21 p. 52, Definition 8.22, Corollary 8.23, Theorems 8.24–8.27 pp. 53–54, Theorem 8.28 p. 54: all at the stated printed pages and supporting the statements. DGL p. iv (DGL line 116), Definition 2.1 p. 4, Theorem 2.6 p. 5, 2.32–2.37 pp. 11–12, Proposition 2.41 p. 14, 2.44 and 2.46 p. 15, 2.47–2.50 and §5.1 p. 16, 2.51–2.55 p. 17, 2.56–2.60 p. 18, 2.64–2.67 p. 19, 2.72–2.73 p. 20, 2.75 p. 21, 2.80 p. 22, A.12–A.13 p. 110: all at the stated pages (printed page = file page − 9, read on the running heads of pp. 16–18, 21, 22). ADH Lemmas 3.5.10 and 3.5.11 p. 148 (ADH lines 8110, 8118) and the ordered residue field p. 149 (ADH line 8136). OAI26lib `Saturation.lean`: `extend_seq`, `overspill`, `saturation_ipred`, `saturation` present. No locator was flagged by the author as unverified.
- Library declarations opened at the pin: all 16 names of `Mathlib/Algebra/Order/Ring/StandardPart.lean` cited (among them `stdPart`, `stdPart_eq_zero`, `ofArchimedean`, `ofArchimedean_stdPart`, `lt_of_stdPart_lt`), the Germ names of `Mathlib/Order/Filter/Germ/Basic.lean` and `Mathlib/Order/Filter/FilterProduct.lean`, `Hyperreal`, `Hyperreal.stdPart_coe`, `boundedFormula_realize_cast`, `isElementary_of_exists`, `Ultrafilter.map`, `bind`, `of`, `hyperfilter`, `CountableInterFilter`, `ValuationSubring.nonunits`, `Set.OrdConnected`, the Finset lemmas, and Tau Ceti's `aElementary_iSup`, `aElementary_firstOrder_iff`, `Fragment.firstOrder` in the three files named: all exist.
- Wording: the README has no pull-request number, date of process, machine path or hand-off note; `metadata.toml` is `math.LO` with `core = true`, right for logic.
- Downstream use: countable saturation as SimultaneousNearMinimizers cites it (§4.7(a)), 4 clauses: countably incomplete U → Conventions and LengthSpacesAndPointedLimitsDictionary §1.7; internal subsets of one *A → 2.3 and `IsInternal`; finite intersection property on initial segments → statement; common element → `countable_saturation`.
- Downstream use: saturation along good ultrafilters as VerticalFluxReductionPartII cites it (4.8), 4 clauses: κ⁺-good → 4.8 and `IsGood`; countably incomplete → as above; family of at most κ internal sets with the finite intersection property → statement; common element → `nonempty_iInter_of_isGood`.
- Downstream use: residues of hyperfinite weighted sums up to null sets as the HyperfiniteLengthCategories parts cite them (§5.11(e)–(f)), 6 clauses: hyperfinite X and internal maps → 3.5, 2.3, `hyperfiniteSet`, `internalApply`; weighted sum → 3.6, `hsum`; convex subring with maximal ideal and ordered residue field → 0.13, Mathlib `ValuationSubring` with `Set.OrdConnected`; order of residues → §0.13(c); null set → §5.11(f); conclusion → `residue_hsum_le_of_null`, `exists_null_of_hsum_mem_nonunits`. Scratch statements checked by `rfl`: the coercion of a real is `Germ.const`, `a • F` and `w * indicator` act coordinatewise.
- Filed text: 12 sections compared (with Scope, Neighbours, Conventions, Why it matters and Known sources); departures: none. The filed citations of ValuationsOfOrderedFields, a text with no README and no place in the merge order, are carried as Mathlib's declarations and as §0.13 of this roadmap, as the accepted design planned; the filed "MetricUltraproductsOfNormedRings §6" follows that text to where it now stands (its §5.1, and LengthSpacesAndPointedLimitsDictionary §1.7, which it cites itself for countable incompleteness); the last clause of filed §8(b) is in the route and the second Check of 4.8.

## Not verifiable

- OAI26lib files other than `Saturation.lean` (Boot, Hull, Runtime, Internal, StrongSat, Extrema, HMeasure, REval, StdPart): not in the sources cache, so the declarations cited from them were not opened. They are cited as analogues only; no statement or route rests on them.
- The Springer edition of DGL and the Princeton edition of ADH were not compared with the arXiv versions the README cites; the README cites the arXiv numbering, which I read.
- Ownership against open pull requests was checked by search over the roadmap folders at their heads, not by reading each of them.

## Source issues

- **Error** in GN at Theorem 8.21, p. 52: the source says every map from a small subset of an internal set A to an internal set B extends internally; it should also assume B nonempty or A empty; affects a stated result.
- **Misprint** in DGL at Proposition 2.75, proof, p. 21: the source defines the family of finite subsets by a condition that the point lies in the whole set; it should say the point lies in the finite subset; affects the proof.
- **Misprint** in DGL at Theorem 2.46, proof, p. 15: the source writes the defined set with bound variable t but the formula in x; it should use t in the formula; affects nothing.
- **Misprint** in DGL after Example 2.56, p. 18: the source says the interval is determined by N and N; it should say N and M; affects nothing.

## For the human reviewers

- Licence: nine files of the openai/math repository (Apache-2.0, as the README's References state) are cited by declaration name but were not readable here; only `Saturation.lean` was opened (OAI26lib).
- Licence: DGL is recorded in `packages/NonstandardExtensionsAndTransfer/sources.toml` as `operator-local` with its arXiv address; GN is read from its author's page.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "942c40ece69e7de84b75812aa961d9206e2e108e", "job": "REV-PKG-NonstandardExtensionsAndTransfer", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
