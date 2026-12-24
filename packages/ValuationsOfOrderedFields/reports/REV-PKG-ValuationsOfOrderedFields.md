<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44779#issuecomment-8042021581 -->
Review (claude) of f59c3b6

Verdict: accepted

**Source independence:** 19 passages compared with 2 sources, none shared beyond formulas; largest share ADH, 16 of 23 locators; contents compared with ADH: independent (Layers 1 to 4 draw on §2.4, §3.5, §3.4, §3.5, §3.3, B.7, §2.4 in that order, and 2.3 and 4.2 on none).

**Research link:** Headlines 1 and 2 are the convex valuations of real closed fields of Aschenbrenner, van den Dries and van der Hoeven 2017 (Theorem 3.5.16, Proposition 3.3.8, Corollary 3.5.17), groundwork of their model theory of transseries; headline 3 serves the scale arguments of the OpenAI collection named in the README. Rests on ADH as read and on the README.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for density of growth classes under property (S), carried only by the OpenAI collection; the other headlines are in ADH, Ann. of Math. Studies 195, Princeton University Press 2017 (arXiv journal reference read). Field, authorship (no author matches) and fit pass.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: I found no false, vacuous, unowned or overclaimed statement, `Suggested.lean` elaborates with `sorry` as its only warning, both supplier additions elaborate when appended to their suppliers' Lean files, and every filed section is carried. All sixteen locators into the book ADH were read at their pages and support the statements as written. There are two small corrections (two `*Needs:*` lines cite a whole layer where one section is used; two of the four roadmaps listed as building on this one do not cite it) and one format note, none blocking.

## C01 — The `*Needs:*` lines of 2.2 and 3.3 cite a whole layer of the supplier where one section is used

In `packages/ValuationsOfOrderedFields/README.md`, the `*Needs:*` line of 2.2 (line 346) reads "LocalFieldsRamificationPartII §5.1 and LocalFieldsRamificationPartII Layer 5", and that of 3.3 (lines 603–604) reads "QuadraticFormInvariantsPartII §6.1 and QuadraticFormInvariantsPartII Layer 6". What 2.2 uses of Layer 5 is the overring correspondence alone (the unit §5.7 this package adds), and what 3.3 uses of Layer 6 is §6.6 alone; the proof routes (lines 317 and 582), the two `### Dependencies` paragraphs and the supplier contracts all say so by id. Read from the `*Needs:*` lines, 2.2 waits for the Abhyankar inequality and the tame classes under composition (LocalFieldsRamificationPartII §§5.3–5.6), and 3.3 for Jannsen's Hasse principle and the dimension theorem (QuadraticFormInvariantsPartII §§6.2–6.5), none of which they use.

The smallest change, once the two units stand in the suppliers: "LocalFieldsRamificationPartII §§5.1 and 5.7" in 2.2 and "QuadraticFormInvariantsPartII §§6.1 and 6.6" in 3.3.

## C02 — Two of the four roadmaps listed under "Downstream consumers" as building on this one do not cite it

The list (lines 797–808) opens "These roadmaps of the same programme build on this one". For HyperfiniteLengthCategoriesPartII and GlobalAndLocalRegistersPartII this is what their filed texts say (they cite this roadmap's sections on convex rings, the ring at a scale, fields of representatives and density). For the other two it is not. NonstandardExtensionsAndTransfer, at its open head, states the facts on convex subrings itself in its §0.13, names this roadmap only as the place they belong, and obtains the polynomial sign conditions in its §4.7(c) from its own saturation of internal sets, not from 4.2(b); its `*Needs:*` lines cite MetricUltraproductsOfNormedRings and LengthSpacesAndPointedLimitsDictionary only. The filed text of ResolutionInPositiveCharacteristicPartIII (its §2 on scales) compares its `O(R) ⊇ o(R)` with LocalFieldsRamificationPartII §§5.1–5.2 and does not mention this roadmap.

A reader takes the list as four dependency edges. The smallest change is in the opening sentence and the two entries: say that the first two build on the sections named, and that the last two are compared with them (2.1 and 1.2(b) are the statements of NonstandardExtensionsAndTransfer §0.13; 2.3(b) identifies the scales of ResolutionInPositiveCharacteristicPartIII with the balls).

## N01 — A locator of the reference list is used nowhere in the layers

The References entry for ADH lists "Proposition 3.5.7, p. 147", and the manifest lists "Proposition 3.5.7(ii)", but no section cites it. The filed text cites it for the direction "real closed implies the intermediate value property"; the bullet of the Conventions on that property would be the place for it.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ValuationsOfOrderedFields/Suggested.lean` from the content repository: seven warnings "declaration uses `sorry`" (lines 61, 77, 86, 100, 117, 132, 144), nothing else. No `set_option`, no sorried data, no `lemma`, no line over 100 characters, a docstring on each of the 9 declarations, imports of Mathlib modules and one Tau Ceti module, all present at the pins. I compared the 9 elaborated signatures with the README statements: each keeps its binders (`IsStrictOrderedRing`, `IsRealClosed`, the ultrafilter hypothesis), and the generality equals the README's (2.2(a)–(b), 3.2(a), 3.2(d), 3.3(b), 3.4, 4.2(b), 4.2(c)). Nothing changed.

**Supplier additions.** Each unit appended to a copy of its supplier's `Suggested.lean` (with its import line): both elaborate with no error. `additions/lfr2-overrings-convex-subgroups.md` is a bold label `**5.7 …**` after the bold label `**5.6**` that ends Layer 5 of LocalFieldsRamificationPartII on main; `additions/qfi2-maximal-subfields-coefficient-fields.md` is a heading `### 6.6` after `### 6.5` of QuadraticFormInvariantsPartII. Neither id occurs in its supplier. Both are in the supplier's style (multiplicative value group `|x| ≤ 1` as in the Conventions of LocalFieldsRamificationPartII; "State `…`" with an inline `*Needs:*` as in QuadraticFormInvariantsPartII Layer 6), at the supplier's generality (any valuation subring of any field; any henselian valuation ring of residue characteristic zero), carry no record line and no gap, and cite ADH only by locators this README gives. Neither statement is in Mathlib, Tau Ceti or another roadmap: Mathlib has `ValuationSubring.primeSpectrumOrderEquiv` (overrings and primes, no convex subgroups), and a search of the roadmaps on main and at the open heads finds convex subrings only in NonstandardExtensionsAndTransfer §0.13, and finds neither the overring correspondence with convex subgroups nor maximal subfields of a valuation ring as coefficient fields anywhere.

**Padding probe.** Each of the seven sorried theorems tried, on a copy, with `simp`, `rfl`, `infer_instance`, `exact?`, `aesop`, `grind` and `tauto`: none closes any of them. No declaration restates a definition, mirrors a Check or treats a boundary case. `GrowthLE (3 : ℚ) 1` is proved with `n = 2`, so `max 2 |h| ^ n` is read as `(max 2 |h|) ^ n`, as the README's `s_hⁿ`.

**Headline theorems** (from the Summary): (1) the four-fold equivalence for valuation rings of ordered real closed fields, and henselian implies convex for every ordered field: `tfae_ordConnected_henselian_isSemireal_isRealClosed`, `ordConnected_of_henselianLocalRing`; (2) maximal subfields of a convex ring are ordered fields of representatives: `maximal_subfield_isFieldOfRepresentatives`; (3) density of growth classes under property (S), (S) for ultrapowers, real closedness of ultrapowers: `exists_growthLT_between`, `hasPropertyS_germ`, `isRealClosed_germ`. The correspondence of 2.2 is stated as well. All statable headlines are stated; none goes through a stand-in.

**Library names.** The 59 Mathlib and Tau Ceti declarations the README and the two units name were opened at the pins with `#check` (among them `ArchimedeanClass.mk_le_mk` with `|b| ≤ n • |a|`, `ArchimedeanClass.mk_antitoneOn` on `Set.Ici 0`, `ArchimedeanClass.mem_ballAddSubgroup_iff` with its hypothesis `c ≠ ⊤`, `ArchimedeanClass.stdPart_eq_zero`, `HenselianLocalRing.TFAE`, `IsRealClosed` with its three fields, `Polynomial.exists_root_Ioo`, `Valuation.coarsenByUnits`, `TauCeti.ConvexSubgroup.mem_closure_singleton`, `ValuationSubring.convexKerMapOfLE`). `ArchimedeanClass.FiniteElement K` unfolds to the valuation subring of `(ArchimedeanClass.addValuation K).toValuation`, as the Conventions say; `0 ∈ A.nonunits` holds (`ValuationSubring.mem_nonunits_iff`), so `x - c ∈ A.nonunits` in 3.3(b) allows `x = c`. Every backticked name the README gives as this roadmap's own (9) is declared in `Suggested.lean`.

**Sources: the sample.** All eleven sampled targets, against ADH (printed page = file page − 18, read from the running heads):

- §2.4, pp. 83–84 (ADH lines 4562, 4610–4627): archimedean classes ordered by `[a] ≤ [b]` iff `|a| ≤ n|b|`, the standard valuation with the reversed order. p. 85 (lines 4698–4717): convex subgroups and cuts, the principal convex subgroup of `g`. Supports 1.1 and 4.1, and the remark that ADH orders the classes the other way.
- Lemmas 3.1.4 and 3.1.5, p. 98 (lines 5296–5306): overrings are valuation rings, convex subgroups and primes. Supports the unit §5.7.
- Proposition 3.3.8 and Lemma 3.3.9, p. 117, proof p. 118 (lines 6494–6516): henselian of equicharacteristic zero, every maximal subfield is a lift, algebraically closed in the field. Supports 3.3 and the unit §6.6.
- §3.4, p. 134 (lines 7424–7445): coarsening by a convex subgroup, its ring, its maximal ideal, the induced valuation with value group Δ. Supports 2.2.
- Theorem 3.5.4, Proposition 3.5.7, p. 147 (lines 8037, 8058); Lemmas 3.5.10 and 3.5.11, p. 148 (lines 8110–8128): as the README says, 3.5.10 has (a) without (iii), and 3.5.11 has the README's (v) in the form `|a| < 1/n`.
- p. 149 (lines 8130–8173): the dominance form of convexity, the ordered residue field, convexity of coarsenings, the Example of the standard valuation with ring conv(ℚ), Lemma 3.5.14 by `X² + X + a`.
- Theorem 3.5.16 and Corollary 3.5.17, p. 150 (lines 8186–8212): divisible value group, real closed iff henselian iff convex; maximal subfield is a lift with `O = conv(C)`.
- Theorem B.7.7, p. 646 (line 33834).

1.2, 2.3 and 4.2 name no book; their routes are complete from the Mathlib declarations and earlier sections, and I followed each. Of OAI26lib I read `NSA/Coefficient.lean`: the maximal subfield of moderate elements by Zorn and the surjectivity by a Newton step with the intermediate value property and degree induction (OAI26lib lines 30–52, 128–180), as 3.3 describes.

**Adversarial pass** (values computed on each side):

| statement | instances | values | result | change |
|---|---|---|---|---|
| Conventions, order of v | ℝ(t), t > ℝ | `|1| ≤ 1·t`, no n with `t ≤ n`: v(t) < 0 = v(2) < v(1/t) = −v(t); ADH: [1] < [t], reversed | agrees with `mk_le_mk` | none |
| 1.1(a),(b) | ℝ; ℚ(t) | Γ = {0}; v(p(t)) = deg p · v(t), Γ ≅ ℤ, t not a square | (a) both ways; (b) needs roots | none |
| 1.1(c) | ℝ(t) | t/1 ∉ O_fin, so class(t) > 1 in Mathlib's group; v(t) < 0 | order reverses; convexity kept | none |
| 1.2(a),(b) | ℝ(t); ℚ(t) | st(p/q) = ratio of leading coefficients or 0; st(t)·st(1/t) = 0 ≠ 1 = st(1); on ℚ(t) image of st is ℚ | (b) needs f and O_fin | none |
| 2.1(a)–(c) | ℤ_(p) ⊆ ℚ; A = K | p ∈ m, p ≥ 1: fails (b)(iii); A = K: m = 0, all six conditions hold | true | none |
| 2.1(d) | O_fin of ℝ(t); ℤ_(p) | 1/t > 0, π(1/t) = 0; π(0) ≤ π(1) ≤ π(p) = π(0) forces π(1) = 0 | unique order; converse true for any linear order | none |
| 2.2(a),(b) and its Lean form | archimedean K; ℝ(t); ℝ(t, w) | unit group trivial, one subgroup, one ring; {0} ↦ O_fin, Γ ↦ K; three subgroups {0}, {0}×ℤ, ℤ² and three rings; 2ℤ·v(t) ↦ K = image of Γ | isomorphism; convexity needed | none |
| 2.2(d) | ℝ(t, w), Δ = {0}×ℤ | k_Δ = ℝ(t̄), natural value group ℤ = Δ; ℝ → k_Δ misses t̄ | true | none |
| 2.3(a) | g = 0; g = 3/2; g = t | s = 2, P = O_fin, m = m_fin; v(s_g) = 0 = min(v(g), 0); P_t = ℝ(t), m_t = 0 | true | none |
| 2.3(b),(c) | R = 0; R = t; finite g | O(0) = o(0) = {0}, not a ring; t² ∉ O(t), 1 ∈ O(t); ⋂ O(2^(−n)) = O_fin ≠ m_fin | ring iff v(R) = 0; open balls needed | none |
| 2.3(d) | y = 0; ℝ(t) | x ≼_g 0 iff x = 0 = 0·P_g; x ≺_g 0 never; 1 ≼_t t⁵ and t⁵ ≼_t 1; t ≼_2 1 fails | true, junk cases included | none |
| 3.1 | ℤ_(p) ⊆ ℚ; real algebraic numbers over ℤ_(p) | Γ = ℤ; value of ⁿ√p is 1/n, Γ = ℚ | hypothesis needed | none |
| 3.2(a) and Lean | O = K; real algebraic numbers over ℤ_(p) | all four hold; p ∈ m with p ≥ 1, residue characteristic p, −1 a sum of squares, not henselian by (d) | all four fail together | none |
| 3.2(b) | f = X² − (2 + t), a = √2 | f(a) = −t, f′(a) = 2√2, b − a = t/(b + a) < t/(2√2) ≤ t/√2 = 2\|f(a)/f′(a)\|; m = 0 gives b = a | bound holds | none |
| 3.2(d) | ℚ(s), s − √2 infinitesimal; ℚ; ℝ(x) with O = {q(0) ≠ 0} | convex, X² − 2 without root; k = ℚ not real closed; k = ℝ real closed, x ∈ m, x ≥ 1 | each of the three implications needs its hypothesis | none |
| 3.2 (ii) ⇒ (i) and Lean | any ordered K | roots r₀ ∈ m, r₁ ∈ −1 + m distinct, (r₀ − r₁)² = 1 − 4a > 0, same for −a: \|a\| < 1/4 | m ⊆ (−1, 1) | none |
| 3.3(b) and Lean | A = K; ℚ(s) ⊆ ℝ((t)); real closure of ℝ(t); ℚ((t)) | C = K, m = 0; only subfield ℚ, residue field ℚ(√2): fails without real closedness; ℝ and C′ ∋ r + t both maximal; ℚ ≅ k not real closed | true; (e) as stated | none |
| 3.4 and Lean | principal U; ℚ | ultrapower = K₀; [y]² = 2 impossible, yet formally real | hypothesis needed, not weakenable | none |
| 4.1(a),(b) | ℝ(t); ℝ(t, w); g = 3/2, h = 1/2 | two classes; three classes, matching ⊤, [(0,1)], [(1,0)] of ℤ²; without the cap 3/2 ≤ (1/2)ⁿ never, with it both have s = 2 | order-reversing bijection | none |
| 4.2(a) | ℝ; cuts | x − n > 0 finitely solvable, not jointly; (a_N + b_N)/2 solves the first N + 1 of each | ℝ fails (S) | none |
| 4.2(b) and Lean | principal U; hyperfilter | no n : I → ℕ tends to ∞ along `pure i₀`, and ℝ fails (S); `id` tends to ∞ along the hyperfilter | hypothesis needed | none |
| 4.2(c) and Lean | ℝ(t); hyperreals | [2] < [t], nothing between, (S) fails; t = s_g^(N+1) solves the first N conditions; (n) < (n^⌈log₂ n⌉) < (2ⁿ) | true | none |
| unit §5.7 and Lean | V = K; ℤ_(p); ℚ_p((t)) composite | one subgroup, one overring; {1} ↦ ℤ_(p), all ↦ ℚ, even powers of \|p\| ↦ ℚ too; {1}, {(0,k)}, all ↦ composite, ℚ_p[[t]], ℚ_p((t)) | true; convexity needed | none |
| unit §6.6 and Lean | ℚ((t)); ℚ[x] localised at x² − 2; 𝔽_p(s)[[t]] | ℚ maximal and onto; ℚ maximal, not onto ℚ(√2); y^p = s^p + t impossible, p-th powers being series in t^p | both hypotheses needed | none |

**Cross-roadmap citations of the `*Needs:*` lines.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | LocalFieldsRamificationPartII §5.1 | yes, on main | yes: composites, the residue field of a composite, the exact sequence with convex kernel | |
| 2.2 | LocalFieldsRamificationPartII Layer 5 (the unit §5.7) | the unit of this package; Layer 5 on main ends at 5.6 | yes: overrings and convex subgroups, explicit inverse, maximal ideal | C01 |
| 3.2 | RealRootCountingAndIsolation §1.1 | yes, on main | yes: real closed iff intermediate value property | |
| 3.3 | RealRootCountingAndIsolation §1.1 | yes, on main | yes | |
| 3.3 | QuadraticFormInvariantsPartII §6.1 | yes, on main | yes: coefficient fields, algebraically closed in K | |
| 3.3 | QuadraticFormInvariantsPartII Layer 6 (the unit §6.6) | the unit of this package; Layer 6 on main ends at 6.5 | yes: maximal iff coefficient field | C01 |
| 4.2 | SaturationAndQuantifierElimination §0.1 | yes, on main | yes: partial types over fewer than κ parameters, κ ≥ ℵ₀ | |
| 4.2 | MetricUltraproductsOfNormedRings §5.1 | yes, at its open head | yes: the diagonal choice for a filter and n → ∞ | |
| unit §5.7 | LocalFieldsRamificationPartII §5.1 | yes | yes: the convex kernel `ValuationSubring.convexKerMapOfLE` | |
| unit §6.6 | QuadraticFormInvariantsPartII 6.1 | yes | yes: the notion of coefficient field | |

The comparisons outside the `*Needs:*` lines were resolved too: MetricUltraproductsOfNormedRings Conventions ("Countably incomplete filters"), §3.6 and §5.3; SaturationAndQuantifierElimination §0.4; AxKochenErshov Layer 4 (first item); NonstandardExtensionsAndTransfer §§0.13 and 4.7(c); UniformQuantifierEliminationForRealClosedFields; Completed/RealAlgebraicGeometry Layer 1 ("Polynomial signs over real closed fields"). Each says what the README says of it.

**Supplier order.** Output of the dependency check: `depcheck: 119 roadmaps, 536 edges, 0 problem(s)`. Output of the section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: MetricUltraproductsOfNormedRings (pull request 7675 at bab5dad)` and `sections: 0 finding(s) against 331c4fa14d88 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Every supplier is on main or earlier in the merge order; NonstandardExtensionsAndTransfer, which is later, appears only in prose comparisons and as a consumer.

**Duplication and ownership.** No section restates a pinned declaration: Layer 1 cites Mathlib's archimedean classes, finite elements and standard part and adds only 1.1(a)–(c) and 1.2(a)–(b); Mathlib's header of its file on real closed fields lists the real closedness of the hyperreals as not done, and `infer_instance` does not find it. Convex subrings of ordered fields appear in one other roadmap, NonstandardExtensionsAndTransfer §0.13, which states them in a section of its own and says they belong to this roadmap. An open roadmap declares `Group.GrowthLE`; the fully qualified names differ. No other open pull request changes this roadmap and none drops an id it cites.

Overlap check: read NonstandardExtensionsAndTransfer, MetricUltraproductsOfNormedRings, AxKochenErshov, LocalFieldsRamificationPartII, QuadraticFormInvariantsPartII; convex subrings of an ordered field and their ordered residue fields: owner ValuationsOfOrderedFields (NonstandardExtensionsAndTransfer §0.13 says so); the diagonal choice and countably incomplete filters: owner MetricUltraproductsOfNormedRings; coefficient fields and composites: owners QuadraticFormInvariantsPartII and LocalFieldsRamificationPartII, cited.

**Downstream use.** Statements taken from the filed "Why it matters" and the consumers' filed texts; written in Lean against the file for the hyperreals (the conjunction of the four clauses below elaborates and is proved from the sorried headlines with no further hypothesis; `isRealClosed_germ (hyperfilter ℕ) ℝ` has type `IsRealClosed ℝ*` and the instances on `ℝ*` agree with those of the germs).

- Downstream use: the residue field at a scale has a field of representatives containing ℝ, 6 clauses: the ring at a scale is a convex ring → 2.3(a); its maximal ideal → 2.3(a); the ordered residue field → 2.1(d); the hyperreals are real closed → 3.4; a maximal subfield containing ℝ exists → 3.3(a); it maps isomorphically and A = C ⊕ m → 3.3(b).
- Downstream use: comparison up to a power of a scale is divisibility in the ring at the scale, 3 clauses: the four relations → 2.3 (definitions); their description by P_g and m_g → 2.3(d); convexity of m_g → 2.1(b).
- Downstream use: between two scales lies a third, 3 clauses: growth classes and their order → 4.1(a); property (S) of the ultrapower → 4.2(b) with MetricUltraproductsOfNormedRings §5.1; density → 4.2(c).

**Filed text.** Filed §1 → 1.1; §2 → 1.2; §3 → 2.1; §4 → 2.2 (route of (a)–(b) through the unit §5.7); §5 → 2.3; §6(a) → Conventions, cited; §6(b) → 3.1 (reworded: no order is assumed, the same fields); §7 → 3.2; §8 → 3.3 (the filed addition to QuadraticFormInvariantsPartII §6.1 is the unit §6.6); §9 → 4.1; §10 → 4.2, with the real closedness of ultrapowers also as 3.4. Every statement, status and citation is carried; the filed citations of MetricUltraproductsOfNormedRings §§3(d), 6 and 7 follow that text to its §3.6, its Conventions with §5.1, and its §5.3. Beyond the filed text: 1.1(c), 3.4 as a section, the two supplier units, the comparisons with NonstandardExtensionsAndTransfer, further Checks.

Filed text: 10 sections compared; departures: none

Source independence: 19 passages compared with 2 sources, none shared beyond formulas; largest share ADH, 16 of 23 locators; contents compared with ADH: independent (Layers 1 to 4 draw on §2.4, §3.5, §3.4, §3.5, §3.3, B.7, §2.4 in that order, and 2.3 and 4.2 on none).

Research link: Headlines 1 and 2 are the convex valuations of real closed fields of Aschenbrenner, van den Dries and van der Hoeven 2017 (Theorem 3.5.16, Proposition 3.3.8, Corollary 3.5.17), groundwork of their model theory of transseries; headline 3 serves the scale arguments of the OpenAI collection named in the README. Rests on ADH as read and on the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for density of growth classes under property (S), carried only by the OpenAI collection; the other headlines are in ADH, Ann. of Math. Studies 195, Princeton University Press 2017 (arXiv journal reference read). Field, authorship (no author matches) and fit pass.

## Not verifiable

- Six of the seven OAI26lib files the README cites (`Trop/Defs.lean`, `Trop/Basic.lean`, `NSA/StdPart.lean`, `NSA/Scale.lean`, `NSA/Residue.lean`, `NSA/Between.lean`): the sources cache holds `NSA/Coefficient.lean` only, and the sources service does not read the others from their host. The comparisons with the collection in 1.2, 2.3, 4.1(c) and 4.2, and the second half of the one in 3.3, were therefore not checked against its text. They are comparisons carried from the filed text; no statement of the roadmap rests on them.
- The Princeton edition of ADH: the roadmap cites the numbers of arXiv v7, which is what I read.
- The READMEs of HyperfiniteLengthCategoriesPartII, GlobalAndLocalRegistersPartII and ResolutionInPositiveCharacteristicPartIII do not exist yet; I read their filed texts.

## Source issues

- none

## For the human reviewers

- Licence: the manifest records OAI26lib with the URL of one file (`NSA/Coefficient.lean`, Apache-2.0 by its version note); the six other cited files of the same commit could not be fetched by the sources service, whose host list does not classify that host.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f59c3b6aa60f41c70e2d475783823c63fd8e09c1", "job": "REV-PKG-ValuationsOfOrderedFields", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
