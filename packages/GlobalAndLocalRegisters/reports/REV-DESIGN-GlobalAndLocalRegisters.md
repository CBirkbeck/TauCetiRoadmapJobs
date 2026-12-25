<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45096#issuecomment-8074662718 -->
Review (claude) of 9dcd1be

Verdict: needs_changes

**Source independence:** 28 passages compared with 4 sources (22 locator passages of OAI26TSF, 4 library definitions of OAI26lib read field by field against the README's wording, ECD Remark 4.3, Stacks Tags 09GU, 09GV, 030F, 030M); longest shared run 8 words (a short mathematical phrase, see N01), no sentence shared; largest share OAI26lib, 15 of the 30 per-section locator lines; contents compared with OAI26lib (a library of files, with no table of contents: the sections follow the import order that the dependency lines force) and with §§10.1–10.3 of OAI26TSF: independent.

**Research link:** The delivery class is the collection's formal counterpart of Theorem 10.14 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, and one step of its formal assemblies on zeros and ranks of elliptic L-functions and on finiteness of Ш; README Summary and OAI26TSF §§10.2–10.3.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for OAI26lib (openai/math, commit 25d68c0), which carries all four headlines (ShelfSpace, Reader, Good, Wire, read here). Field: mathematics (cardinal arithmetic, nonstandard analysis, lattices of subobjects). No author of a source matches the roadmap's author.

1. **F01** (P2) The citations of SimultaneousFeasibilityOfPrices on the `*Needs:*` lines and in the Dependencies paragraphs carry no section sign, so the section check does not read them and eight supplier edges are unchecked

   SimultaneousFeasibilityOfPrices is now an open pull request that adds the roadmap, so its sections can be resolved and must be. The design writes them as `SimultaneousFeasibilityOfPrices 1.1`, `SimultaneousFeasibilityOfPrices 1.3`, … in the `*Needs:*` lines of 1.2, 1.3, 1.4, 2.5, 2.6, 3.7, 3.9 and 5.13 (lines 107, 131, 157, 200, 234, 275, 325, 483) and in the five Dependencies paragraphs. Several of those bare ids (1.1, 1.2, 1.3, 1.4) are also ids of this roadmap.

   How I know: the section check on the design reads citations "against the head of the open pull request that adds each" for PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV only, and does not list SimultaneousFeasibilityOfPrices. On a copy of the README in which the `*Needs:*` line of 1.2 gained the nonexistent `SimultaneousFeasibilityOfPrices 9.98`, the check still reported 0 findings; with `SimultaneousFeasibilityOfPrices §1.1` written before it on the same line, the check listed SimultaneousFeasibilityOfPrices among the roadmaps read and reported the bogus id as unresolved, and `§1.1` resolved. So an unsigned id of that roadmap is invisible, and a wrong one would pass.

   The smallest change: write each of these with the sign, `SimultaneousFeasibilityOfPrices §1.1`, `SimultaneousFeasibilityOfPrices §§1.6 and 1.7`, and so on, as the design already does for PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1. I checked by hand that §§1.1–1.7 exist at that head with the subjects the design uses (table under "Verified sound"). The other unsigned suppliers (HyperfiniteLengthCategories and its Parts II, III and V, RestrictionSpacesOfStations) are designs on the board with no pull request yet, so a sign cannot be resolved for them today; they take the sign as soon as each has one.

2. **F02** (P2) The Check "Legality of the condition" of 4.11 fails for an object with ⊤ = ⊥

   The Check (line 411) says that for the condition "p is standard" on ℕˢ the constants "⊤ if c, else ⊥" are not legal. Section 4.11 fixes an arbitrary object V. For an object with num = den (HyperfiniteLengthCategoriesPartIII §3.9(a)–(b): the subobjects are the zones between den and num), Sub V has the single element ⊥ = ⊤, the two "constants" are the constant family ⊥, and a constant family is legal. So for that V the sentence is false, and the case rule does apply to every condition, legal or not.

   The smallest change: add the hypothesis, "for an object V with ⊤ ≠ ⊥ and a condition that is not legal, such as …". With ⊤ ≠ ⊥ the claim holds: a legal such constant would make "c(p) = ⊤" a legal predicate on ℕˢ true at every standard number and at no other, against overspill (HyperfiniteLengthCategories §4.13(c)).

3. **F03** (P2) The Check "Zooms go up" of 5.15 needs the mass of the colour to be moderate at G

   The Check (line 561) takes a colour of positive mass m and says that a register of z with ⌈v(G)/m⌉ slots of that colour has a volume between v(G) and v(G) + m, "moderate at G and not at G′". The grid of an input is the transfer of the grid of an internal frame (2.5), so m is an element of ℝˢ and nothing bounds it. If m is not moderate at G (for instance m = Γ), then ⌈v(G)/m⌉ = 1 and the shape has volume m, not moderate at G: it is not a register of z, and the Check's witness does not exist. If every colour of positive mass is of that kind, every register of z has volume 0 and is a register at every scale, so the conclusion "up would fail" is false there.

   The smallest change: "if the grid has a colour of positive mass m that is moderate at G". Then N·m ∈ [v(G), v(G) + m) with N = ⌈v(G)/m⌉ is moderate at G (v(G) and m are, and moderate elements are closed under sums, HyperfiniteLengthCategoriesPartII §1.2(d)) and at least v(G), which is not moderate at G′ < G (§1.2(c) there), as the Check wants.

**Summary.** The design is a faithful and careful statement of the filed text: all fifteen sections were compared with the collection's library files and with the suppliers as they stand, and every definition and T1 statement agrees with them. Changes are needed on three points, each a one-line repair: the citations of SimultaneousFeasibilityOfPrices on the `*Needs:*` lines carry no section sign, so the section check does not read them although that roadmap is now an open pull request; and two Checks (4.11 and 5.15) assert something that fails in a degenerate case. There are three small corrections and one format note, none blocking.

Source independence: 28 passages compared with 4 sources (22 locator passages of OAI26TSF, 4 library definitions of OAI26lib read field by field against the README's wording, ECD Remark 4.3, Stacks Tags 09GU, 09GV, 030F, 030M); longest shared run 8 words (a short mathematical phrase, see N01), no sentence shared; largest share OAI26lib, 15 of the 30 per-section locator lines; contents compared with OAI26lib (a library of files, with no table of contents: the sections follow the import order that the dependency lines force) and with §§10.1–10.3 of OAI26TSF: independent.

Research link: The delivery class is the collection's formal counterpart of Theorem 10.14 of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, and one step of its formal assemblies on zeros and ranks of elliptic L-functions and on finiteness of Ш; README Summary and OAI26TSF §§10.2–10.3.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the published-mathematics, personal-mathematics and importance tests are met for OAI26lib (openai/math, commit 25d68c0), which carries all four headlines (ShelfSpace, Reader, Good, Wire, read here). Field: mathematics (cardinal arithmetic, nonstandard analysis, lattices of subobjects). No author of a source matches the roadmap's author.

## C01 — The sentence on coordinate matrices is on p. 280 of the manuscript, not p. 281

In the Locators of 3.8 (line 301), "the paragraph after it (p. 281) says that coordinate matrices exhibit moderate concatenations as direct sums". That sentence stands in the paragraph headed "Subobjects of registers and their quotients", directly after Theorem 10.14 and before the page break (OAI26TSF line 13966; page 281 begins at line 13995). Write p. 280.

## C02 — Clause (v) of the planned section states the filed metric case only for the bound 𝔠

The filed text (§1, the addition to DeligneWeightsAndPurity §0.5, board issue 41566) has "(v) A metric space Y with a dense subset D has #Y ≤ (#D)^ℵ₀, so #Y ≤ 𝔠 when #D ≤ 𝔠". The design rightly states the bound for first-countable Hausdorff spaces, and then says "In particular a metric space with a dense subset of at most 𝔠 points has at most 𝔠 points" (line 681 and the plan's entry). The filed inequality for a metric space follows at once, a metric space being first countable and Hausdorff, but a reader looking for the filed clause finds only its consequence. Would the author write "In particular #Y ≤ (#D)^ℵ₀ for every metric space Y with a dense subset D, so #Y ≤ 𝔠 when #D ≤ 𝔠", so that the filed statement stands beside the general one?

## C03 — The filed pointers into the later Parts lost their section numbers

The filed text names where the construction lives: the model of a motor and its rolls in Part II §§14 and 16, the market and the motor in Part IV §10(b)–(c), the delivery in Part V §16(d), and two homonyms (the eye of a layout, Part II §4(b); a ticket of a wire, Part II §10(b), is a card). The design names the Parts without sections (Summary, 5.15, Scope) and drops the remark on cards. These are forward pointers, rightly kept off the `*Needs:*` lines; in prose they can stay as the family's numbers ("the family's §16(d) of GlobalAndLocalRegistersPartV"), as the Conventions already do for §16 of this Part.

## N01 — Two short phrases coincide with the manuscript's wording

"coordinate matrices exhibit moderate concatenations as direct sums" (3.8, 8 words) and "lengths of legal families have internal representatives" (4.12, 7 words) are the manuscript's own words on p. 280. Each is a short mathematical statement and within what a citation may share; a paraphrase would remove the coincidence.

## Verified sound

**Checks run.** Dependency check:

```
candidate: GlobalAndLocalRegisters is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
note: supplier SimultaneousFeasibilityOfPrices of GlobalAndLocalRegisters is not in the merge order; it must be inserted before GlobalAndLocalRegisters
depcheck: 138 roadmaps, 681 edges, 0 problem(s)
```

No UPWARD or CYCLE line. Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448)
sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Its silence on SimultaneousFeasibilityOfPrices is R01. This lane does not elaborate, and a design has no `Suggested.lean`: nothing was elaborated.

**Principles.** No route-specific shortcut (1.1(d) and 2.6(e) are the general forms, the filed clauses beside them); no roadmap re-planned; supply goes one way (all suppliers earlier, consumers named in prose only); no algorithm; no copied passage; no sorry'd data or option, there being no Lean file.

**Sources (all 15 sampled targets).** OAI26TSF, 22 locators read at their place, printed page equal to page position (running heads of pp. 130, 131, 277, 278, 280): §7.3.2 and Definition 7.5 (p. 130); §7.3.3 (p. 131); §10.1.1 (p. 271); Definition 10.4 with the table hypothesis, δ = 1/E_15 and the join (p. 273); §10.2.1 on levels of the cumulative hierarchy and the residue field at E = e_50, and Definition 10.8 (p. 277); Definitions 10.9–10.12 and the raw answer function (p. 278); Definition 10.13, the factor 1 − e_15⁻¹ of the second height inequality, the optional scalar hypothesis, and the opening of §10.2.2 (p. 279); Theorem 10.14 with the paragraphs on subobjects, the e_16-Lipschitz degree, supermodularity and the Base-to-Full functor (p. 280); the five levels of a projection, the acyclic diagram of depth Mid, Definition 10.15 and the observation relation (p. 281); Definition 10.19 (p. 282); Definition 10.20 (p. 283); §10.3 with the local answer function of §7.3.2 (p. 290) and the scales e_17, e_13, e_9 (p. 292). One slip (C01). OAI26lib: the 27 files the README names were read at commit 25d68c0; none contains `sorry`, an `axiom` or `native_decide`; every declaration named in the fifteen Locators paragraphs is in its file; the structures Spine, Reader, Frame, Input, Voice, Schematic, IDC, Readout, Compiler, Catalog, Cold, Hot, Pairing, Mill, Plant, Zoom, Chute, Yield and Delivery agree with the README field by field (hypotheses of each field included: which fields ask fineness, clearness, validity, a mark, d ≥ 0 moderate). ECD Remark 4.3 (p. 20) and Stacks Tags 09GU, 09GV, 030F, 030M are where the manifest says.

**Library declarations opened at the pins.** Mathlib: `Cardinal.beth`, `Cardinal.beth_zero`, `Cardinal.beth_succ` (SetTheory/Cardinal/Aleph.lean); `Cardinal.mk_set`, `Cardinal.cantor`, `Cardinal.mk_le_of_injective`, `Cardinal.mk_le_of_surjective`, `Cardinal.power_le_power_left`, `Cardinal.sum_le_sum` (SetTheory/Cardinal/Order.lean); `Cardinal.mk_nat`, `Cardinal.mk_sigma`, `Cardinal.mk_arrow` (SetTheory/Cardinal/Defs.lean); `Cardinal.add_le_of_le`, `Cardinal.mul_le_of_le` (both with `ℵ₀ ≤ c`), `Cardinal.mk_list_le_max` (SetTheory/Cardinal/Arithmetic.lean); `Cardinal.mk_le_aleph0` (SetTheory/Cardinal/Basic.lean); `Cardinal.continuum_power_aleph0` (SetTheory/Cardinal/Continuum.lean); `Cardinal.mk_real` (Analysis/Real/Cardinality.lean); `Function.graph_injective` (Basic/Rel.lean, into `SetRel α β`); `Function.invFun`, `Function.invFun_eq` (Logic/Function/Basic.lean); `LinearMap.pi`, `LinearMap.proj` (Algebra/Module/Pi.lean), `LinearMap.single` (LinearAlgebra/Pi.lean), `LinearMap.fst`, `snd`, `prod`, `inl`, `inr` (LinearAlgebra/Prod.lean), `LinearMap.id`, `LinearMap.comp` (Algebra/Module/LinearMap/Defs.lean); `mem_closure_iff_seq_limit` (needs `FrechetUrysohnSpace`), `tendsto_nhds_unique` (needs `T2Space`), `PadicComplex`, `UniformSpace.Completion.denseRange_coe`, `continuum_le_cardinal_of_nontriviallyNormedField`, `AlgEquiv.lift_trdeg_eq`, `faithfulSMul_iff_algebraMap_injective`, `IsTranscendenceBasis.lift_cardinalMk_eq_max_lift` (needs `Nonempty ι`, as the plan says), `Algebra.IsAlgebraic.cardinalMk_le_max`. Tau Ceti: `TauCeti.IsAlgClosed.nonempty_algEquiv_of_lift_trdeg_eq` and `TauCeti.IsAlgClosed.exists_ringEquiv_extend` (FieldTheory/IsAlgClosed/Embedding.lean; the second for a countable `K` only), `TauCeti.IsAlgClosed.mem_range_algebraMap_iff_fixed` (a perfect `K` only), `Transcendental.exists_algEquiv_apply_eq_add_one`, `AlgEquiv.restrictNormalHom_surjective_of_isAlgClosed` (FieldTheory/IsAlgClosed/Automorphism.lean), `TauCeti.IntermediateField.isPurelyInseparable_fixedField_top` (FieldTheory/Normal/FixedField.lean), `TauCeti.Padic.cardinalMk_eq_continuum_of_isAlgebraic` (NumberTheory/Padics/Cardinality.lean). All 47 exist with the stated content.

**Supplier citations resolved** (the board designs at the heads of their board pull requests, the open roadmaps at their heads, DeligneWeightsAndPurity on main):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.4 | HyperfiniteLengthCategories §1.1(a) | yes | yes: Alphabet_0 = ℕ, Alphabet_(n+1) the subsets | board design |
| 2.5–5.15 | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.8, 4.9–4.12 | yes | yes: internal types, transfer, ★, Dyn and box (3.6(d)), testable types and probes (3.8(b)), packing (4.12(a)–(c)) | 4.13(c) (overspill) used in R02 |
| 2.5, 2.6, 3.7, 3.9, 5.15 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2 | yes | yes: x ≺_g y is the failure of y ≼_g x; ≤ₐ a preorder compatible with sums; moderate closed under sums and differences; moderate at G gives moderate at G′ ≥ G | |
| 3.7, 3.8, 5.13 | HyperfiniteLengthCategoriesPartII §§2.6, 2.7, 4.10, 4.12 | yes | yes: val has moderate values (2.6(a)); small types internally finite and testable (2.7(d)); hsum =ₐ val of the residue sum, Σ_s c = res(card s)·c (4.12(b)); res(\|I\|ₕ) > 0 (4.12(d)) | |
| 3.8, 4.11, 4.12, 5.13–5.15 | HyperfiniteLengthCategoriesPartIII Conventions, §§1.2, 2.4, 2.6, 2.7, 3.9, 4.15, 4.16 | yes | yes: the coherence identities of 1.2(b) are the fifteen the route of 3.8 proves; a signature is coherent knobs with every G-small arity (1.2(c)); dim U = 0 iff U = ⊥ (2.7(b)); Sub V a bounded modular lattice (3.9(b)) | |
| 1.3–2.6, 3.10, 4.12, 5.13 | HyperfiniteLengthCategoriesPartV §§1.1–1.4, 3.11(b) | yes | yes: tickets in Alphabet_32; singletons fit (1.1(d)); observers with a fullness at a triple (ν, ρ, γ) (1.2(a)); the master oracle has fullness ready (1.3(d)); monotonicity along Good(t, w) when full holds (1.4(d)); evaluation at blank has fullness False (1.2, Checks) | |
| 1.2–5.13 | SimultaneousFeasibilityOfPrices §§1.1–1.7 | yes | yes: scale with J ≤ l, l^32 ≤ L, G^64 ≤ M, 1 ≤ B ≤ l (1.5(a)); Blanket bounds \|cost\| by d·M^20 under Clamp(A, d) (1.7(b)); Cap gives 0 ≤ h ≤ G^3·vol (1.7(f)); Local contains LocalCore (1.3(c)–(d)) | cited without sign: R01 |
| 1.1, 1.2, 3.10 | PressureLawsAndTaggedPackets §§1.4, 1.6 | yes | yes: W(A) a set of maps ℤ → A with ghost_j(x) = x(j); reads, tests, determination, ≤ | open pull request |
| 1.2, 3.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes: clause (o) has transitivity, the sum rule, shifts, exact(d, f) ≤ T iff T determines f at depth d, and closure of additive tests under sums, shifts and pull-backs along additive maps; its Check has the indicator on ℤ/3 | open pull request |
| 4.12, 5.13, 5.14 | RestrictionSpacesOfStations §§2.8(a), 5.17 (5.18(c), 5.19(a) in Checks) | yes | yes: ρ_t = id for t ≤ 0, push, pull; gauges with δ, lip, ht and the grading with rebate; red_p(U × V) = red_p U × red_p V; ht(0) = 0 | board design |
| 1.1 | DeligneWeightsAndPurity §0.5 and the section planned at the end of Layer DWP.0 | §0.5 yes; the section is planned | §0.5(iii) has #ℚ̄_ℓ = 𝔠; the layer ends at §0.19 | planned addition, reviewed below |

Compared only, and resolved: BooleanCircuitsAndBitArithmetic Conventions ("Selectors": sel(a, u, v) = (a ∧ v) ∨ (¬a ∧ u)), §§1.2, 1.3, 3.4; PerfectoidSpaces P6.2; BelyiMaps §10.5; HyperfiniteLengthCategoriesPartIII §1.3.

**The planned addition** (`dwp-cardinality-embeddings-fixed-fields`). Supplier DeligneWeightsAndPurity is on main and has Layer DWP.0, ending at §0.19, with §0.5 on the same subject; the README lists the section under that supplier as one the package adds. (v) is general (first-countable Hausdorff) and true: sequences from D with unique limits inject Y into ℕ → D; D = ∅ forces Y = ∅ (0 ≤ 0); a point has 1 ≤ 1; ℝ ⊇ ℚ attains 𝔠 = ℵ₀^ℵ₀; an indiscrete space of more than 𝔠 points with a dense point gives 1^ℵ₀ = 1 < #Y, so Hausdorff is needed. (vi): the equivalence is the Tau Ceti theorem above with `AlgEquiv.lift_trdeg_eq`; the cardinal clause: a transcendence basis s is nonempty (else #L ≤ max(#K, ℵ₀) < κ) and #L = max(#K, #s, ℵ₀) forces #s = κ; ℚ̄ and the algebraic closure of ℚ(x) (κ = ℵ₀ = max(#K, ℵ₀), degrees 0 and 1) show that > is needed. (vii): for z^q = a ∈ k any g has g(z)^q = z^q; an irreducible (X − z)^m with m = p^e·m′, p ∤ m′, has the coefficient −m′·z^(p^e) ∈ k, so m′ = 1; t^(1/p) over 𝔽_p(t) is fixed and outside k. Not stated already: neither pin has #ℂ_p = 𝔠 or a bound through a dense subset in this form (Tau Ceti has `TauCeti.mk_le_continuum_of_secondCountableTopology`, a different statement); Tau Ceti has (vi) for a countable ring and (vii) for a perfect field, both cited; PerfectoidSpaces P6.2 and BelyiMaps §10.5 are special cases, named as such.

**Adversarial table** (values computed here).

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(b), (d) | κ = ℵ₀; α = ∅; α = Fin 1; β = ∅ | List ∅ has 1 element ≤ κ; List(Fin 1) has ℵ₀ = max(ℵ₀, 1); #(α → ∅) = 0 for α ≠ ∅ and 1 for α = ∅, both ≤ 2^κ; κ + κ = κ·κ = κ | holds | none |
| 1.1(c), (e), (f) | n = 0, 1; ℂ_p; A_inf | ℶ_0 = ℵ₀ = #ℕ; ℶ_1 = 2^ℵ₀ = #ℝ; #A_inf ≤ #(ℤ → ℂ_p) = 𝔠^ℵ₀ = 𝔠, so level 1, and level 2 of (c) follows | holds | none |
| 1.2(c), (e) | Ω = {0,1,2}, f parity; table 0 on renders and 1 elsewhere | fibre map: 0, 2 ↦ {0,2}, 1 ↦ {1}, same partition as f; at a query on the index type Bool with test 0 the table is 1, at its reindexing on Fin 2 (a render of the empty list) it is 0: second clause of Invariant violated | holds; (e) needs Invariant | none |
| 1.3(b) | empty context, test 0; token of volume 0 | Clamp(·, 0) holds, so \|quote\| ≤ 0·M^20 = 0; spend ∈ [0, Γ^3·0] | holds | none |
| 1.4 | level count; a world with card > M | slots 6, codes 7, digests 8, sets of digests 9 ≤ 32; with auxiliaries of level n: n + 3 ≤ 32 iff n ≤ 29; \|{pre(i) : i ∈ w}\| ≤ card w ≤ M | holds | none |
| 2.5(a)–(d) | A = 1; J finite | J ≼ 1 and 1 ≤ A give \|J\| ≤ 2^n·\|A\|, i.e. J ≼ A, against A ≺ J; l ≤ l^32 needs l ≥ 1, and l ≥ J > 1; d = 1/l: l ≤ L moderate, so d is not tiny and res d = 1/res l > 0 | holds | none |
| 2.6(b)–(e) | observer f ↦ f(blank), fullness False; ν ≤ M | for f = 0 on Done and 1 elsewhere, (b) would give 1 ≤ₐ 0 when Done(t, blank) fails; 1/M < v(G)^(−n) from M ≥ Γ > v(G)^n; Good({x}, w) gives card w ≤ ν ≤ M | holds when full holds, as (e) asks | none |
| 3.7, 3.8 | I empty; I = ℕˢ; I = [2] | vol(pi₀) = 0; pi₀ = empty shape, so eval_0∘diag = 0 ≠ id for a ≠ 0; subtotal_{0,1}(x) = x_0 + x_1 = eval_1 + subtotal_{0}, and the rule subtotal_(p+i) = subtotal_p would give codiag = 0 ≠ id after single_0 | holds | none |
| 3.9, 3.10 | nil; ℤ over ℤ/2; indicator of 0 on ℤ/3; wait(·, −1) | count = cap = cost = 0; cast∘code = id, code(1 + 1) = 0 ≠ 2; f(1) = f(2) = 0 but f(1 − 1) = 1, f(1 − 2) = 0; shift by +1 gives depth 1 > 0 | holds | none |
| 4.11 | D = 0; c ≡ true; V with num = den | y(t) = x, no t < 0; (f ⊓ ⊤) ⊔ (g ⊓ ⊥) = f; Sub V = {⊥}, the constants are the legal constant ⊥ | the Check on a non-legal condition fails at V = 0 | R02 |
| 4.12 | Readout(0, W); hot budget | r = constant 0 gives t.eval 0 = 0, res 0 = 0, so Readout iff W(i, 0) for all i; Fast(d, Z) ⇒ Fast(0, Z) ⇒ Fast(e, Z) for e ≥ 0 | holds | none |
| 5.13 | Ω nonempty, f = c; empty register; U = ⊥ | Σ c = res(\|Ω\|ₕ)·c, mean = c; dim U ≤ res 0 = 0 gives U = ⊥; cash: val(−2·lip·ask) ≤ₐ S | consistent | none |
| 5.14 | t = 0; d = 0; stereo(0, 0) | beam has starts 0 and test 0, so its price is 0 at every world (Clamp(·, 0)), and (iv) with (viii) reads 0 =ₐ 0; pull(U, 0, V) = U ⊓ V; red_p(zone x × zone y) = red_p × red_p | consistent | none |
| 5.15 | G′ = G; G′ < G with m = Γ; all masses 0 | identity chute: every clause holds with drop = fold = id; m not moderate: ⌈v(G)/m⌉ = 1, volume m, no register; all masses 0: every register is one at every scale | the Check "Zooms go up" needs m moderate at G | R03 |
| planned (v)–(vii) | see above | see above | holds | C02 (wording) |

**Duplication and ownership.** A search of main and of every open roadmap pull request for price readers, levels of cardinality, qualified tests, depth completeness, compiler pairings, observation zones, the register signature and #ℂ_p found no other statement of them. The four suppliers' scope sections leave these objects to this roadmap by name (HyperfiniteLengthCategoriesPartIII, Downstream consumers). No roadmap on main is re-planned.

Overlap check: read SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPackets (the open roadmaps closest in vocabulary; no roadmap on main and none by results is listed); nothing shared: tables, palettes and the contract are SimultaneousFeasibilityOfPrices', tests and their order PressureLawsAndTaggedPackets' and its Part IV's, and this design cites them.

**Completeness.** Every section has a status, its hypotheses, a locator and a `*Needs:*` line; every layer its Dependencies; the layers are named by their mathematics and the README does not say it follows a source. Order: 1.2 needs 1.1, 1.3 needs 1.2, 1.4 needs 1.1–1.3, 2.5 needs 1.3, 2.6 needs 2.5, 3.7 needs 2.5, 3.10 needs 2.6 and 3.9, 5.13 needs 4.11 and 5.15 needs 4.12; Layer 4 needs nothing of Layers 1–3 and stands where Layer 5 first needs it. 48 Checks read: 46 true and testing something, two false in a degenerate case (R02, R03).

Downstream use: the delivery class (5.15(d), what GlobalAndLocalRegistersPartV constructs), 6 clauses: every input z → 2.5; a yield → 5.15(a), with plant → 5.14, mill → 5.13, gauge → RestrictionSpacesOfStations §5.17(b) at sig(z) → 3.8, compiler pairing → 4.12(f) with A = A of z; every zoom → 5.15(b); a chute between the two mills → 5.15(c).
Downstream use: existence of price readers (1.4), 5 clauses: palette with countable keys → SimultaneousFeasibilityOfPrices §1.6(c) and 1.3(c); auxiliaries of level 6 → 1.1; book with spines → 1.2(b), (d); the contract → SimultaneousFeasibilityOfPrices §1.7(h); a price reader → 1.3(a).
Downstream use: evaluation against good worlds (2.6(d)–(e)), 5 clauses: input → 2.5; observer with a fullness that holds → HyperfiniteLengthCategoriesPartV §1.2(a); ν ≤ M → 2.6(e); bounded internal reader → HyperfiniteLengthCategoriesPartV §1.4(c); good world → 2.6 with 1.3(c).

Filed text: 17 sections compared (the scope and conventions paragraphs and §§1–16, board issue 41566); departures: none. Statuses are as filed (T1 for §§1, 2, 4–8, 3(b), 9(c), 10(i)–(iii), the statement of §11 and §15(b); definitions elsewhere); the end goal of the filed "Why it matters" opens the Summary. C02 and C03 ask for two filed wordings to be visible; both are carried in substance. Beyond the filed text and checked: 1.1(d)–(f), 2.6(e), the first-countable form of (v), the Checks, the table of suppliers' numbering.

## Not verifiable

- The suppliers HyperfiniteLengthCategories (Parts I, II, III, V) and RestrictionSpacesOfStations are designs under review on the board; I read them at the heads of their board pull requests, and they can still change before this roadmap is packaged.
- What the later Parts and the roadmaps listed under "Downstream consumers" use: they are board packages with no design in reach; the list was not checked beyond their existence on the board.
- That SimultaneousNearMinimizers proves ready: its design was not in reach. The library's `Oracle.ready` (EllipticRank/Particle/Ready.lean) was opened and is a closed term.
- Nothing was elaborated: this lane does not elaborate and the design has no Lean file.

## Source issues

- **Gap** in Stacks at Tag 030M (Lemma 27.3 of the chapter Fields): the source says that the fixed field of the automorphism group of a normal extension is the purely inseparable part, with the proof's details omitted; it should give the argument; affects nothing.

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9dcd1bef612738e8dcde496f9d2ab3290dbbd054", "job": "REV-DESIGN-GlobalAndLocalRegisters", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
